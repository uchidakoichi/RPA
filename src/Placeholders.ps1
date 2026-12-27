# ---------------------------------------------------------------------------------------------
#  Placeholders  {{1}} {{column}} {{$variable}} {{ROW}} {{ROW+1}} {{TODAY}} {{WAREKI}} ...
#  (same rules as the HTA's placeholderValue / expandPlaceholders)
#
#  Context (hashtable):
#    Row     @{ No = <int>; Data = <string[]> }   the CSV row being processed (No 0 = no CSV)
#    Header  <string[]> or $null                  CSV header
#    Vars    <IDictionary>                        variables
#    Now     <datetime>                           optional, for tests (default: Get-Date)
#    Log     <scriptblock> { param($Message, $Level) }   optional
# ---------------------------------------------------------------------------------------------

$script:FujiPlaceholder = New-Object -TypeName System.Text.RegularExpressions.Regex -ArgumentList @('\{\{([^{}]+)\}\}', [System.Text.RegularExpressions.RegexOptions]::CultureInvariant)
# Characters with a meaning on a command line: an inserted value holding one makes RUN refuse the row
$script:FujiCommandUnsafe = New-Object -TypeName System.Text.RegularExpressions.Regex -ArgumentList @('["&|<>^%\r\n]', [System.Text.RegularExpressions.RegexOptions]::CultureInvariant)
# A RUN that starts PowerShell also refuses PowerShell's own quote, variable, statement and block characters
# (PowerShell reads the curly quotes U+2018-U+201E as quotes too), so a value cannot leave its '...' or end the statement
$script:FujiPowerShellUnsafe = New-Object -TypeName System.Text.RegularExpressions.Regex -ArgumentList @('["&|<>^%\r\n\x27`$;(){}\u2018-\u201E]', [System.Text.RegularExpressions.RegexOptions]::CultureInvariant)
# A value inserted into a file path a step writes: no "..", no drive or stream ":", no root at the start
$script:FujiPathUnsafe = New-Object -TypeName System.Text.RegularExpressions.Regex -ArgumentList @('\.\.|[:\r\n]|^[\\/]', [System.Text.RegularExpressions.RegexOptions]::CultureInvariant)
$script:FujiPowerShellCommand = New-Object -TypeName System.Text.RegularExpressions.Regex -ArgumentList @('\b(powershell|pwsh)\b', ([System.Text.RegularExpressions.RegexOptions]::CultureInvariant -bor [System.Text.RegularExpressions.RegexOptions]::IgnoreCase))

# The characters RUN refuses in inserted values: Command is the RUN text before insertion
function Get-FujiCommandUnsafePattern {
    param([AllowNull()][AllowEmptyString()][string]$Command)
    if (-not [string]::IsNullOrEmpty($Command) -and $script:FujiPowerShellCommand.IsMatch($script:FujiPlaceholder.Replace($Command, ' '))) { return $script:FujiPowerShellUnsafe }
    return $script:FujiCommandUnsafe
}

# RUN of PowerShell: {{ARG:column}} hands the value over in an environment variable. PowerShell reads ${env:...} as one
# text, so no character of the value is code, and the value stays one argument.
$script:FujiCommandArgument = New-Object -TypeName System.Text.RegularExpressions.Regex -ArgumentList @('\{\{\s*ARG:([^{}]+)\}\}', [System.Text.RegularExpressions.RegexOptions]::CultureInvariant)
# What reads a text as a command once more: there a value would be code again
$script:FujiCommandReparse = '(?<![\w-])(?:cmd|powershell|pwsh|cscript|mshta|bash|wsl|forfiles|iex|icm|Invoke-Expression|Invoke-Command)(?:\.exe)?(?![\w-])|(?<![\w-])wscript(?!\.Shell)(?![\w-])|\bcomspec\b|ScriptBlock\]?::Create|\b(?:InvokeScript|ExpandString|SendKeys|SendWait)\b|\.(?:Run|Exec|ShellExecute)\s*\(|\.(?:bat|cmd)(?!\w)'
# forfiles turns 0x26 into "&" before it starts its command
$script:FujiForfilesUnsafe = New-Object -TypeName System.Text.RegularExpressions.Regex -ArgumentList @('0x[0-9a-f]{2}', ([System.Text.RegularExpressions.RegexOptions]::CultureInvariant -bor [System.Text.RegularExpressions.RegexOptions]::IgnoreCase))

# The PowerShell code of a RUN before an {{ARG:...}}, or $null when that is not within -Command
function Get-FujiCommandCode {
    param([AllowEmptyString()][string]$Before)
    $m = [regex]::Match($Before, '^(?<head>.*?\b(?:powershell|pwsh)(?:\.exe)?"?\s(?:.*?\s)?)-c(?:ommand)?\s+"?(?<code>.*)$', [System.Text.RegularExpressions.RegexOptions]'Singleline, IgnoreCase')
    if (-not $m.Success -or $m.Groups['head'].Value -match '\s-f(?:ile)?\s') { return $null }
    return $m.Groups['code'].Value
}

# The quote the end of the code is within: ' or " (\" in the command line), or ''. $( ) in a "..." is code again.
function Get-FujiCommandQuote {
    param([AllowEmptyString()][string]$Code)
    $open = New-Object -TypeName 'System.Collections.Generic.Stack[string]'
    $open.Push('')
    for ($i = 0; $i -lt $Code.Length; $i++) {
        $one = [string]$Code[$i]
        $in = $open.Peek()
        if ($in -eq "'") { if ($one -eq "'") { [void]$open.Pop() }; continue }
        if ($one -eq '`') { $i++; continue }
        if ($one -eq '\' -and $i + 1 -lt $Code.Length -and [string]$Code[$i + 1] -eq '"') {
            $i++
            if ($in -eq '"') { [void]$open.Pop() } else { $open.Push('"') }
        } elseif ($in -eq '"') {
            if ($one -eq '$' -and $i + 1 -lt $Code.Length -and [string]$Code[$i + 1] -eq '(') { $i++; $open.Push('(') }
        } elseif ($one -eq "'" -or $one -eq '(') {
            $open.Push($one)
        } elseif ($one -eq ')' -and $in -eq '(') { [void]$open.Pop() }
    }
    if ($open.Peek() -eq '(') { return '' }
    return $open.Peek()
}

# The code with its texts and closed brackets taken away: what the end of it is within
function Get-FujiCommandOpenCode {
    param([AllowEmptyString()][string]$Code)
    $open = $script:FujiPlaceholder.Replace($Code, 'P') -replace '\\"[^"]*\\"', 'Q' -replace '\x27[^\x27]*\x27', 'Q'
    while ($open -match '\([^()]*\)') { $open = $open -replace '\([^()]*\)', 'Q' }
    return $open
}

# Whether the code may start a program outside PowerShell (& C:\tools\run {{ARG:1}}). That may be a batch file, for which
# cmd reads "&" once more. PowerShell's own parser finds the commands; only when each is known does this say "no".
$script:FujiCommandOwn = '^(?:(?:Add|Clear|Close|Compare|Compress|Convert|ConvertFrom|ConvertTo|Copy|Expand|Export|ForEach|Format|Get|Group|Import|Join|Measure|Move|New|Out|Read|Remove|Rename|Resolve|Select|Set|Sort|Split|Start|Stop|Tee|Test|Wait|Where|Write)-[A-Za-z]+|Invoke-(?:Item|WebRequest|RestMethod)|[%?]|foreach|where)$'
# What New-Object -ComObject may make. The two shells can start a program, so only these members of a line with one are known.
$script:FujiCommandShell = '^(?:CreateShortcut|TargetPath|WorkingDirectory|Description|IconLocation|WindowStyle|Hotkey|Save|SpecialFolders|Popup|AppActivate|NameSpace|ParseName|GetDetailsOf|CopyHere|MoveHere|Items?|Count|Length|Name|FullName|BaseName|Extension|Path|Self|Title|IsFolder|IsLink|Size|Type|ModifyDate|LastWriteTime|CreationTime|Directory|DirectoryName|Parent|Replace|Trim|TrimStart|TrimEnd|Split|Substring|ToString|ToUpper|ToLower|StartsWith|EndsWith|Contains|IndexOf)$'
$script:FujiCommandCom = '^(?:(?:Excel|Word|PowerPoint|Outlook)\.Application|WScript\.Shell|Shell\.Application|Scripting\.\w+|ADODB\.\w+)$'
function Test-FujiCommandOutside {
    param([AllowEmptyString()][string]$Code)
    # a quote without its "\" is taken away before PowerShell reads the line, so what is parsed here would be another text
    if (($Code -replace '^\s*"', '' -replace '"\s*$', '') -match '(?<!\\)"|\\\\"') { return $true }
    # Code is the line with its plain values in it, for one may name a program. One that is not in yet is an unknown word.
    $text = $script:FujiPlaceholder.Replace($script:FujiCommandArgument.Replace(($Code -replace '"\s*$', ''), '$${env:FUJIKYUN_ARG}'), 'fujikyun_value').Replace('\"', '"')
    if ($text -match 'Diagnostics\.Process|\bProcess(?:StartInfo)?\]|Win32_Process|ScheduledTask|Activator|FromProgID|FromCLSID') { return $true }
    $errors = $null
    $ast = [System.Management.Automation.Language.Parser]::ParseInput($text, [ref]$null, [ref]$errors)
    if (@($errors).Count -gt 0) { return $true }
    foreach ($c in $ast.FindAll({ param($n) $n -is [System.Management.Automation.Language.CommandAst] }, $true)) {
        if ($c.InvocationOperator -ne [System.Management.Automation.Language.TokenKind]::Unknown -or [string]$c.GetCommandName() -notmatch $script:FujiCommandOwn) { return $true }
        # Start-Process with a document only
        if ($c.GetCommandName() -eq 'Start-Process' -and $c.Extent.Text -notmatch '^Start-Process\s+(?:-(?:FilePath|LiteralPath)[\s:]+)?(?:\$\{env:FUJIKYUN_ARG\w*\}|"[^"]*"|\x27[^\x27]*\x27)(?:\s+-(?:Verb|WindowStyle)\s+\w+|\s+-Wait)*$') { return $true }
        # ForEach-Object Run ... calls a method by its name
        if ($c.GetCommandName() -match '^(?:ForEach-Object|foreach|%)$') {
            for ($i = 1; $i -lt $c.CommandElements.Count; $i++) {
                $part = $c.CommandElements[$i]
                if ($part -isnot [System.Management.Automation.Language.ScriptBlockExpressionAst] -and -not ($part -is [System.Management.Automation.Language.CommandParameterAst] -and $part.ParameterName -match '^(?:Process|Begin|End)$')) { return $true }
            }
        }
        if ($c.GetCommandName() -eq 'New-Object') {
            $parts = $c.CommandElements
            for ($i = 1; $i -lt $parts.Count; $i++) {
                if ($parts[$i] -is [System.Management.Automation.Language.VariableExpressionAst] -and $parts[$i].Splatted) { return $true }
                # -Com is -ComObject as well
                if ($parts[$i] -isnot [System.Management.Automation.Language.CommandParameterAst] -or -not 'ComObject'.StartsWith($parts[$i].ParameterName, [StringComparison]::OrdinalIgnoreCase)) { continue }
                $made = $parts[$i].Argument
                if ($null -eq $made -and $i + 1 -lt $parts.Count) { $made = $parts[$i + 1] }
                if ($made -isnot [System.Management.Automation.Language.StringConstantExpressionAst] -or $made.Value -notmatch $script:FujiCommandCom) { return $true }
            }
        }
    }
    # .'Run'( ), .$name( ) and .Run.Invoke( ); the arguments of a shortcut go to a program as well.
    # ExpandEnvironmentStrings reads %x% after the check of paths.
    $shell = $text -match '\bShell\.Application|\bWScript\.Shell'
    foreach ($m in $ast.FindAll({ param($n) $n -is [System.Management.Automation.Language.MemberExpressionAst] }, $true)) {
        if ($m.Member -isnot [System.Management.Automation.Language.StringConstantExpressionAst] -or $m.Member.Value -match '^(?:Run|Exec|Shell|ShellExecute|InvokeMember|CallByName|LateCall|LateGet|Arguments|ExpandEnvironment\w+)$') { return $true }
        if ($shell -and -not $m.Static -and $m.Member.Value -notmatch $script:FujiCommandShell) { return $true }
    }
    return $false
}

# SendKeys reads these as keys ("~" is Enter; a tab is one too)
$script:FujiSendKeyUnsafe = New-Object -TypeName System.Text.RegularExpressions.Regex -ArgumentList @('[+^%~(){}\[\]\x00-\x1F\x7F]', [System.Text.RegularExpressions.RegexOptions]::CultureInvariant)
$script:FujiSendKeyControl = New-Object -TypeName System.Text.RegularExpressions.Regex -ArgumentList @('[\x00-\x1F\x7F]', [System.Text.RegularExpressions.RegexOptions]::CultureInvariant)
$script:FujiSendKeyName = '(?<![\\/\w-])(?:SendKeys|SendWait)\b(?![\\/])(?!\.(?:ps1|psm1|vbs|js|wsf|bat|cmd|exe|txt|csv|xls\w?|docx?|pdf)\b)'
# In a script of another language, or in a text, a folder may have the name: a call has a "." before it or its argument after it
$script:FujiSendKeyScript = '(?:\.\s*|\[\W{1,2}|(?:%|ForEach-Object|-MemberName)\s+["\x27]?)(?:SendKeys|SendWait)\b(?![\\/])(?!\.(?:ps1|psm1|vbs|js|wsf|bat|cmd|exe|txt|csv|xls\w?|docx?|pdf)\b)|(?<![\\/\w-])(?:SendKeys|SendWait)(?:\s*\(\s*|\s+)["\x27$]'

# Whether an argument is nothing but texts written there: then only the values in it can be read as keys
function Test-FujiSendKeyText {
    param($Ast)
    foreach ($n in $Ast.FindAll({ param($n) $true }, $true)) {
        if ($n -is [System.Management.Automation.Language.VariableExpressionAst]) { if ($n.VariablePath.UserPath -notmatch '^(?:true|false|null)$') { return $false } }
        elseif ($n -is [System.Management.Automation.Language.BinaryExpressionAst]) { if ([string]$n.Operator -notmatch '^(?:Plus|Multiply|Format|Ireplace|Creplace)$') { return $false } }
        elseif ($n.GetType().Name -notmatch '^(?:StringConstantExpression|ExpandableStringExpression|ConstantExpression|ParenExpression|Pipeline|CommandExpression|ArrayLiteral|ConvertExpression|TypeConstraint)Ast$') { return $false }
    }
    return $true
}

# Whether this is a call of SendKeys
function Test-FujiSendKeyCall {
    param($Ast)
    if ($Ast -isnot [System.Management.Automation.Language.InvokeMemberExpressionAst]) { return $false }
    return ($Ast.Member.Extent.Text -match '^\W?(?:SendKeys|SendWait)\W?$' -or ($Ast.Member.Extent.Text -match '^\W?Send\W?$' -and $Ast.Expression.Extent.Text -match 'SendKeys\]$'))
}

# The text that '...' -replace '[+~\[\]]','{$0}' or '...'.Replace('+','{+}').Replace(...) makes plain characters of, or
# $null when a key may be left or the outcome is changed once more before SendKeys gets it
function Get-FujiSendKeyPlain {
    param($Ast, $Root)
    $steps = @()
    $base = $Ast
    while ($true) {
        if ($base -is [System.Management.Automation.Language.ParenExpressionAst] -and $base.Pipeline -is [System.Management.Automation.Language.PipelineAst] -and $base.Pipeline.PipelineElements.Count -eq 1 -and $base.Pipeline.PipelineElements[0] -is [System.Management.Automation.Language.CommandExpressionAst]) { $base = $base.Pipeline.PipelineElements[0].Expression; continue }
        $with = @()
        $regex = $base -is [System.Management.Automation.Language.BinaryExpressionAst] -and [string]$base.Operator -match '^[IC]replace$'
        if ($regex -and $base.Right -is [System.Management.Automation.Language.ArrayLiteralAst]) { $with = @($base.Right.Elements); $next = $base.Left }
        elseif ($base -is [System.Management.Automation.Language.InvokeMemberExpressionAst] -and -not $base.Static -and $base.Member.Extent.Text -eq 'Replace') { $with = @($base.Arguments); $next = $base.Expression }
        else { break }
        if ($with.Count -ne 2 -or @($with | Where-Object { $_ -isnot [System.Management.Automation.Language.StringConstantExpressionAst] }).Count -gt 0) { return $null }
        $from = $with[0].Value
        # one character at a time only: "[...]", "([...])", "\+" or "~"
        if ($regex -and $from -notmatch '^(?:\[(?!\^)(?:\\[^\w]|[^\]\\\[-])+\]|\(\[(?!\^)(?:\\[^\w]|[^\]\\\[-])+\]\)|\\[^\w]|[^\\\[\](){}.*+?^$|])$') { return $null }
        if (-not $regex -and $from.Length -ne 1) { return $null }
        if ($with[1].Value -notmatch '^\{(?:\$0|\$&|\$1|[^\w$])\}$' -or ($with[1].Value -eq '{$1}' -and $from[0] -ne '(') -or (-not $regex -and $with[1].Value -match '\$')) { return $null }
        $steps = @(, @($regex, $from, $with[1].Value)) + $steps
        $base = $next
    }
    if ($steps.Count -eq 0 -or -not (Test-FujiSendKeyText $base)) { return $null }
    # the others are refused for PowerShell anyway
    foreach ($c in '+', '~', '[', ']') {
        $made = $c
        foreach ($t in $steps) { if ($t[0]) { $made = [regex]::Replace($made, $t[1], $t[2]) } else { $made = $made.Replace($t[1], $t[2]) } }
        if ($made -ne '{' + $c + '}') { return $null }
    }
    $up = $Ast
    while ($up.Parent -is [System.Management.Automation.Language.ParenExpressionAst] -or ($up.Parent -is [System.Management.Automation.Language.PipelineAst] -and $up.Parent.PipelineElements.Count -eq 1) -or $up.Parent -is [System.Management.Automation.Language.CommandExpressionAst] -or ($up.Parent -is [System.Management.Automation.Language.BinaryExpressionAst] -and [string]$up.Parent.Operator -eq 'Plus')) { $up = $up.Parent }
    if (Test-FujiSendKeyCall $up.Parent) { return $base }
    if ($up.Parent -isnot [System.Management.Automation.Language.AssignmentStatementAst] -or [string]$up.Parent.Operator -ne 'Equals' -or $up.Parent.Left -isnot [System.Management.Automation.Language.VariableExpressionAst]) { return $null }
    # $k = ...; then only SendKeys($k)
    $name = $up.Parent.Left.VariablePath.UserPath
    foreach ($v in $Root.FindAll({ param($n) $n -is [System.Management.Automation.Language.VariableExpressionAst] }, $true)) {
        if ($v.VariablePath.UserPath -eq $name -and -not [object]::ReferenceEquals($v, $up.Parent.Left) -and -not (Test-FujiSendKeyCall $v.Parent)) { return $null }
    }
    return $base
}

# The parts of a RUN whose values SendKeys reads: what is within SendKeys( ), or the whole line when that is not certain
# (a variable, a script of another language). Nothing for a line without SendKeys. Done gets the texts whose + ~ [ ] the
# line makes plain characters of: a tab is still a key there.
function Get-FujiSendKeyPart {
    param([AllowEmptyString()][string]$Text, [System.Collections.Generic.List[string]]$Done)
    if ($script:FujiPlaceholder.Replace($Text, ' ') -notmatch $script:FujiSendKeyName) { return @() }
    $code = Get-FujiCommandCode $Text
    if ($null -eq $code) {
        # powershell "..." is -Command as well
        $m = [regex]::Match($Text, '^\s*"?[^"]*\bpowershell(?:\.exe)?"?\s+(?:-(?!f(?:ile)?\b|e(?:nc\w*)?\b)\w+\s+(?:[^\s"-]\S*\s+)?)*"(?<code>(?!\s*-).*)$', [System.Text.RegularExpressions.RegexOptions]'Singleline, IgnoreCase')
        if (-not $m.Success) {
            if ($script:FujiPlaceholder.Replace($Text, ' ') -notmatch $script:FujiSendKeyScript) { return @() }
            # another language: SendKeys "..." with nothing but that text, up to the end of the statement
            if ($Text.Contains([string][char]0x27)) { return @($Text) }
            $call = '(?:SendKeys|SendWait)\s*\(?\s*(?<q>(?>""|"))(?<a>[^"]*)\k<q>\s*(?:\)\s*)?(?=[,:;]|"\s*\)?\s*$|$)'
            if ([regex]::Replace($Text, $call, ' ', 'Singleline, IgnoreCase') -match $script:FujiSendKeyName) { return @($Text) }
            return @([regex]::Matches($Text, $call, 'Singleline, IgnoreCase') | ForEach-Object { $_.Groups['a'].Value })
        }
        $code = $m.Groups['code'].Value
    }
    $head = $Text.Substring(0, $Text.Length - $code.Length)
    # the code ends with its quote; "> C:\log.txt" may follow
    $tail = ''
    if ($head.EndsWith('"')) {
        $m = [regex]::Match($code, '(?<!\\)"')
        if ($m.Success) { $tail = $code.Substring($m.Index); $code = $code.Substring(0, $m.Index) }
        if ($script:FujiPlaceholder.Replace($tail, ' ') -match $script:FujiSendKeyName) { return @($Text) }
    }
    # what is parsed has the length of the code, so the places are the same. A value may be a word or a number (1..{{2}}).
    foreach ($fill in 'P', '1') {
        $read = $script:FujiPlaceholder.Replace($code, [System.Text.RegularExpressions.MatchEvaluator] { param($m) $fill * $m.Length }).Replace('\"', ' "')
        $errors = $null
        $ast = [System.Management.Automation.Language.Parser]::ParseInput($read, [ref]$null, [ref]$errors)
        if (@($errors).Count -eq 0) { break }
    }
    if (@($errors).Count -gt 0) { return @($Text) }
    # values made plain characters are done
    foreach ($n in $ast.FindAll({ param($n) $n -is [System.Management.Automation.Language.BinaryExpressionAst] -or $n -is [System.Management.Automation.Language.InvokeMemberExpressionAst] }, $true)) {
        $base = Get-FujiSendKeyPlain -Ast $n -Root $ast
        if ($null -eq $base) { continue }
        $from = $base.Extent.StartOffset
        $size = $base.Extent.EndOffset - $from
        # nor may a value be what is replaced
        if ($script:FujiPlaceholder.IsMatch($code.Substring($base.Extent.EndOffset, $n.Extent.EndOffset - $base.Extent.EndOffset))) { continue }
        if ($null -ne $Done) { $Done.Add($code.Substring($from, $size)) }
        $code = $code.Substring(0, $from) + $script:FujiPlaceholder.Replace($code.Substring($from, $size), [System.Text.RegularExpressions.MatchEvaluator] { param($m) 'P' * $m.Length }) + $code.Substring($from + $size)
    }
    $whole = $head + $code + $tail
    $parts = @()
    $rest = $read
    foreach ($m in $ast.FindAll({ param($n) $n -is [System.Management.Automation.Language.InvokeMemberExpressionAst] }, $true)) {
        if (-not (Test-FujiSendKeyCall $m)) { continue }
        foreach ($a in @($m.Arguments | Where-Object { $null -ne $_ })) {
            if (-not (Test-FujiSendKeyText $a)) { return @($whole) }
            $parts += $code.Substring($a.Extent.StartOffset, $a.Extent.EndOffset - $a.Extent.StartOffset)
        }
        # only the name of the call: the object before it may be made by another
        $rest = $rest.Remove($m.Member.Extent.StartOffset, $m.Member.Extent.Text.Length).Insert($m.Member.Extent.StartOffset, ' ' * $m.Member.Extent.Text.Length)
    }
    # a path or a title may hold the name, but not where a text is read as code
    $again = $read -match $script:FujiCommandReparse.Replace('|SendKeys|SendWait', '')
    foreach ($t in $ast.FindAll({ param($n) $n -is [System.Management.Automation.Language.StringConstantExpressionAst] -or $n -is [System.Management.Automation.Language.ExpandableStringExpressionAst] }, $true)) {
        $size = $t.Extent.EndOffset - $t.Extent.StartOffset
        if ($again -or $t.Value -match '^\s*(?:SendKeys|SendWait)\s*$' -or $t.Value -match $script:FujiSendKeyScript) { continue }
        if ($t -is [System.Management.Automation.Language.ExpandableStringExpressionAst] -and $t.NestedExpressions.Count -gt 0) { continue }
        $rest = $rest.Remove($t.Extent.StartOffset, $size).Insert($t.Extent.StartOffset, ' ' * $size)
    }
    if (($rest -replace 'SendKeys\]', '') -match $script:FujiSendKeyName) { return @($whole) }
    return $parts
}

# Whether a word of PowerShell begins here ("C:\a={{ARG:1}}" goes on with one)
function Test-FujiCommandWordStart {
    param([AllowEmptyString()][string]$Before)
    return ($Before -match '(?:^|[\s(,=+;"{\[\]]|(?:^|\s)-[A-Za-z]+:)$' -and $Before -notmatch '[\\/][^\s"\x27()]*[,=+;{\[\]]$')
}

# Why {{ARG:...}} cannot be used as the text of a RUN writes it (a key of the texts), or ''
function Get-FujiCommandArgumentError {
    param([AllowNull()][AllowEmptyString()][string]$Text)
    foreach ($m in $script:FujiCommandArgument.Matches([string]$Text)) {
        $before = $Text.Substring(0, $m.Index)
        $code = Get-FujiCommandCode $before
        if ($null -eq $code) { return 'validate.runArgPlace' }
        if ($script:FujiPlaceholder.Replace($Text.Substring($m.Index - $code.Length), ' ') -match $script:FujiCommandReparse) { return 'validate.runArgShell' }
        # '...' keeps ${env:...} as it is written; \"...\" does not
        $quote = Get-FujiCommandQuote $code
        if ($quote -eq "'") { return 'validate.runArgQuote' }
        # Open(C:\a\${env:x}.xlsx) is no expression
        $after = $Text.Substring($m.Index + $m.Length)
        # (nor is $f=${env:x}\a.xlsx: the first word of a statement)
        $open = Get-FujiCommandOpenCode $code
        $first = ([regex]::Match($open, '[^;|{}(\r\n]*$').Value -replace '^\s*(?:\$[\w:.]+\s*\+?=\s*)?', '') -notmatch '\s'
        if ($quote -eq '' -and ($first -or $open -match '\w\([^()]*$') -and ($before -match '[\w\\/:}]$' -or $after -match '^(?:[\w\\/:$]|\{\{)')) { return 'validate.runArgJoin' }
        # ${env:x}.zip would be a property of the text
        if ($quote -eq '' -and (Test-FujiCommandWordStart $before) -and $after -match '^(?:\[|\.(?!\w+\s*\(|Length\b))') { return 'validate.runArgJoin' }
    }
    return ''
}

# A RUN with {{ARG:...}}: Text = what is started, Names = variable -> placeholder of its value,
# Plain = the same with plain placeholders, '{{column}}' where the value is a word of its own (for the checks and the log)
# -Empty: the variables whose value is empty. Windows keeps no empty variable, so '' is written for a word of its own.
function ConvertTo-FujiCommandArgument {
    param([AllowNull()][AllowEmptyString()][string]$Text, [string[]]$Empty = @())
    $run = New-Object -TypeName System.Text.StringBuilder
    $plain = New-Object -TypeName System.Text.StringBuilder
    $names = [ordered]@{}
    $last = 0
    foreach ($m in $script:FujiCommandArgument.Matches([string]$Text)) {
        $between = $Text.Substring($last, $m.Index - $last)
        $before = $Text.Substring(0, $m.Index)
        $last = $m.Index + $m.Length
        $name = 'FUJIKYUN_ARG_' + ($names.Count + 1)
        $value = '{{' + $m.Groups[1].Value.Trim() + '}}'
        $names[$name] = $value
        $code = [string](Get-FujiCommandCode $before)
        $made = '${env:' + $name + '}'
        if ((Test-FujiCommandWordStart $before) -and $Text.Substring($last) -match '^(?:[\s),;+"\x27.}]|$)' -and (Get-FujiCommandQuote $code) -eq '') {
            $value = "'" + $value + "'"
            if ($Empty -contains $name) { $made = "''" }
        }
        [void]$run.Append($between).Append($made)
        [void]$plain.Append($between).Append($value)
    }
    [void]$run.Append($Text.Substring($last))
    [void]$plain.Append($Text.Substring($last))
    return @{ Text = $run.ToString(); Plain = $plain.ToString(); Names = $names }
}

function Write-FujiContextLog {
    param([hashtable]$Context, [string]$Message, [string]$Level = 'info')
    if ($Context -and $Context.ContainsKey('Log') -and $Context.Log) { & $Context.Log $Message $Level }
}

# Value of one placeholder key, or $null when the key means nothing
function Get-FujiPlaceholderValue {
    param([Parameter(Mandatory)][string]$Key, [hashtable]$Context = @{})
    $now = Get-Date
    if ($Context.ContainsKey('Now') -and $Context.Now) { $now = [datetime]$Context.Now }
    $row = @{ No = 0; Data = @() }
    if ($Context.ContainsKey('Row') -and $Context.Row) { $row = $Context.Row }
    $data = @($row.Data)
    if ($Key -match '^[0-9]+$') {
        $col = [int]$Key
        if ($col -ge 1 -and $col -le $data.Count) { return [string]$data[$col - 1] }
        return ''
    }
    # An exact CSV header wins over the built-in names, so a column called "ROW" or "DAY" works
    if ($Context.ContainsKey('Header') -and $Context.Header) {
        $header = @($Context.Header)
        for ($i = 0; $i -lt $header.Count; $i++) {
            if (([string]$header[$i]).Trim() -ceq $Key) {
                if ($i -lt $data.Count) { return [string]$data[$i] }
                return ''
            }
        }
    }
    if ($Key.StartsWith('$')) {
        $name = $Key.Substring(1).Trim()
        if ($Context.ContainsKey('Vars') -and $Context.Vars -and $Context.Vars.Contains($name)) { return [string]$Context.Vars[$name] }
        Write-FujiContextLog -Context $Context -Message (Get-FujiText 'placeholder.emptyVar' $name)
        return ''
    }
    $up = $Key.ToUpperInvariant()
    # up to 9 digits: a longer number is not a row offset (and would not fit an int)
    $m = [regex]::Match($up, '^ROW\s*([+\-])\s*([0-9]{1,9})$')
    if ($m.Success) {
        $delta = [int]$m.Groups[2].Value
        if ($m.Groups[1].Value -eq '-') { $delta = -$delta }
        return [string]([int]$row.No + $delta)
    }
    $inv = [System.Globalization.CultureInfo]::InvariantCulture
    switch -CaseSensitive ($up) {
        'ROW' { return [string]$row.No }
        'TODAY' { return $now.ToString('yyyy/MM/dd', $inv) }
        'TODAY_JP' { return [string]$now.Year + (Get-FujiText 'date.year') + $now.Month + (Get-FujiText 'date.month') + $now.Day + (Get-FujiText 'date.day') }
        'WAREKI' { return (Get-FujiWarekiDate -Date $now) }
        'WAREKI_YEAR' { return (Get-FujiWarekiYear -Date $now) }
        'YYYYMMDD' { return $now.ToString('yyyyMMdd', $inv) }
        'NOW' { return $now.ToString('HH:mm', $inv) }
        'TIMESTAMP' { return $now.ToString('yyyyMMdd_HHmmss', $inv) }
        'YEAR' { return [string]$now.Year }
        'MONTH' { return [string]$now.Month }
        'DAY' { return [string]$now.Day }
    }
    return $null
}

# Unsafe (optional list): collects inserted values that hold command-line characters (for RUN)
function Expand-FujiPlaceholder {
    param(
        [AllowNull()][AllowEmptyString()][string]$Text,
        [hashtable]$Context = @{},
        [System.Collections.Generic.List[string]]$Unsafe = $null,
        [System.Text.RegularExpressions.Regex]$UnsafePattern = $null
    )
    if ($null -eq $UnsafePattern) { $UnsafePattern = $script:FujiCommandUnsafe }
    if ([string]::IsNullOrEmpty($Text)) { return '' }
    $sb = New-Object -TypeName System.Text.StringBuilder
    $last = 0
    foreach ($m in $script:FujiPlaceholder.Matches($Text)) {
        [void]$sb.Append($Text, $last, $m.Index - $last)
        $value = Get-FujiPlaceholderValue -Key $m.Groups[1].Value.Trim() -Context $Context
        if ($null -eq $value) {
            Write-FujiContextLog -Context $Context -Message (Get-FujiText 'placeholder.unknown' $m.Value) -Level 'warn'
            $value = $m.Value
        } elseif ($null -ne $Unsafe -and $UnsafePattern.IsMatch($value)) {
            $short = $value
            if ($short.Length -gt 20) { $short = $short.Substring(0, 20) + [char]0x2026 }
            $Unsafe.Add(('{0}={1}{2}{3}' -f $m.Value, [char]0x300C, $short, [char]0x300D))
        }
        [void]$sb.Append($value)
        $last = $m.Index + $m.Length
    }
    [void]$sb.Append($Text, $last, $Text.Length - $last)
    return $sb.ToString()
}

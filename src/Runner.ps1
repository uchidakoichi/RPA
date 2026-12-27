# ---------------------------------------------------------------------------------------------
#  Runner: runs a macro over the CSV rows (the HTA's runner, same rules)
#  Runs as one plain loop. Everything that touches Windows goes through Io (a hashtable of
#  script blocks), so the rules are tested with a fake Io and the window supplies the real one:
#
#    Log {Message, Level}      Wait {Ms} -> $true when the run was paused and resumed meanwhile;
#                              throws OperationCanceledException(reason) when the run is stopped
#    Activate {Title} -> bool  (exact, then prefix, then suffix title match; never this app)
#    WindowExists {Title} -> bool   SelfHasFocus {} -> bool   FocusSelf {}
#    InputBlocked {Title} -> $true when the window's program runs as administrator and this app does not
#    SendKeys {Keys}   SetClipboard {Text} -> bool   GetClipboard {} -> string
#    ClipboardSeq {} -> number changed by every clipboard write
#    ClipboardReady {Seq} -> $true when the number is no longer Seq, no program has the clipboard open and text is on it
#    Start {CommandLine} -> note   ClickAt {X, Y, Kind}   Screenshot {Path, Full} -> note
#    ClickName {Name, WindowTitle} -> note   ClickImage {Path, Threshold} -> @{ X; Y; Score }
#    Ocr {Settings, Find, Nth} -> text read, or a note of the click
#    Excel {Request} -> cell text   Outlook {Mail} -> 'SEND'|'DISPLAY'|'DRAFT'   OpenUrl {Url}
#    FileExists {Path} -> bool   Now {} -> datetime
#    Confirm {Caption, Message} -> 'continue'|'skip'|'stop'
#    Ask {Caption, Message, Default} -> @{ Choice = 'continue'|'skip'|'stop'; Value }
#    Progress {Text}   Highlight {StepIndex}   Watch {}   Alarm {Message}   Notify {}   EndRun {}
#    Break {Message} -> 'step' (stop again before the next step) | 'run'; throws when stopped
#    SetField {Request} -> 'SET' (value put in) | 'FOCUSED' (the field has the focus: paste)
#    GetField {Request} -> text   ReadTable {Request} -> @{ Header; Rows }   SaveText {Path, Text}
#    AiChat {Body} -> llama-server's answer (ConvertFrom-Json); throws when it cannot ask
#    AiPick {Caption, Message, Options (@{ Value; P }), Initial} -> @{ Choice = 'continue'|'stop'; Value }
#    AiReview {Row} -> writes one line of the AI review list
#    AiTookFocus {} -> $true once after the AI showed a window of its own (choose the folder, copy)
#    AiRecall {Key, Hash} -> what a person checked for this step and text, or $null
#    AiExamples {Key, Source} -> checked examples like Source (@{ text; answer })   AiSpot {} -> bool (spot check this answer)
#    AiRemember {Key, Hash, Answer, Source} -> keeps the answer a person picked in the run (as one checked in the review)
#    GetSecret {Target} -> @{ User; Password; Program; Window } or $null   TypeSecret {Text} (never logged)
#    ForegroundWindow {} -> @{ Title; Program (full .exe path) } of the window in front
#    FocusIsPassword {} -> $true when the focused field is a password field (UI Automation IsPassword)
#    FileOp {Request} -> @(@{ From; To }, ...) (Invoke-FujiFileOperation; throws a message when it cannot)
#
#  Each step returns @{ Action = 'next'|'skipRow'|'error'; Delay; Message; RecordRow; Uncatchable }.
# ---------------------------------------------------------------------------------------------

$script:FujiRunLimits = @{
    PasteSettleMs = 250; ClipboardSettleMs = 150; CopyPollMs = 20; CopyWaitMaxMs = 3000; WindowRetryMax = 3; WindowRetryMs = 1000; CallDepthMax = 10
}
$script:FujiEvidenceFolder = 'evidence'
# After the robot's own keys and clicks, input is the robot's for this long (a value set here)
$script:FujiRobotInputMs = 500

# "Pause when touched": $true when someone pressed a key or a mouse button since the last look.
# State: @{ Mark (the last input tick seen, $null: take the next one as it is); RobotUntil };
# Now and RobotUntil in milliseconds of one clock. Input up to RobotUntil is the robot's own.
# Pressed: { } -> $true when a key or mouse button is down now. New input with nothing pressed is
# the cursor moving (a mouse pushed aside, a desk knocked): it does not pause the run.
function Test-FujiUserInput {
    param([Parameter(Mandatory)][hashtable]$State, [uint32]$LastInput, [long]$Now, [Parameter(Mandatory)][scriptblock]$Pressed)
    if ($null -eq $State.Mark -or $Now -lt $State.RobotUntil) {
        $State.Mark = $LastInput
        return $false
    }
    if ($LastInput -eq [uint32]$State.Mark) { return $false }
    $State.Mark = $LastInput
    return [bool](& $Pressed)
}

function New-FujiStopException {
    param([string]$Reason)
    return (New-Object -TypeName System.OperationCanceledException -ArgumentList $Reason)
}

# ----------------------------------------------------------------- before a run
# The rows to run: @{ Rows; Logs = @(@(message, level)); Error (message for a dialog); Range }.
# No CSV: one test row (No 0). Rows are 1-based; blank rows are skipped; a results / error CSV's
# original row number column keeps {{ROW}} pointing at the original rows.
function Get-FujiRunRow {
    param([AllowEmptyCollection()][object[]]$CsvRows = @(), [string[]]$Header = $null, [AllowEmptyString()][string]$StartText = '', [AllowEmptyString()][string]$EndText = '')
    $logs = New-Object -TypeName 'System.Collections.Generic.List[object]'
    $list = New-Object -TypeName 'System.Collections.Generic.List[object]'
    if ($CsvRows.Count -eq 0) {
        $list.Add(@{ No = 0; Data = [string[]]@() })
        return @{ Rows = $list; Logs = $logs; Error = ''; Range = '' }
    }
    $s = (ConvertTo-FujiHalfWidthDigit -Text ([string]$StartText)).Trim()
    $e = (ConvertTo-FujiHalfWidthDigit -Text ([string]$EndText)).Trim()
    if (($s -ne '' -and $s -notmatch '^[0-9]+$') -or ($e -ne '' -and $e -notmatch '^[0-9]+$')) {
        # Never fall back to "all rows" on a typo: that would enter rows twice
        return @{ Rows = $list; Logs = $logs; Error = (Get-FujiText 'run.rangeBad' $StartText $EndText); Range = '' }
    }
    $start = 1
    if ($s -ne '') { $start = [Math]::Max(1, [int]$s) }
    $end = $CsvRows.Count
    if ($e -ne '') { $end = [Math]::Min($CsvRows.Count, [int]$e) }
    if ($start -gt $end) {
        $logs.Add(@((Get-FujiText 'run.rangeOrder' $start $end), 'warn'))
        return @{ Rows = $list; Logs = $logs; Error = ''; Range = '' }
    }
    $origCol = -1
    if ($null -ne $Header) {
        $marker = Get-FujiText 'editor.csv.resultHeaderName'
        for ($i = 0; $i -lt $Header.Length; $i++) { if ($Header[$i].Trim() -ceq $marker) { $origCol = $i; break } }
    }
    $origUsed = 0
    $blank = 0
    for ($r = $start; $r -le $end; $r++) {
        $data = [string[]]$CsvRows[$r - 1]
        if (Test-FujiBlankRow -Row $data) { $blank++; continue }
        $no = $r
        if ($origCol -ge 0 -and $origCol -lt $data.Length) {
            $t = $data[$origCol].Trim()
            if ($t -match '^[1-9][0-9]*$') { $no = [int]$t; $origUsed++ }
        }
        $list.Add(@{ No = $no; Data = $data })
    }
    if ($origUsed -gt 0) { $logs.Add(@((Get-FujiText 'run.origRowNo'), 'info')) }
    if ($blank -gt 0) { $logs.Add(@((Get-FujiText 'run.blankSkipped' $blank), 'info')) }
    if ($list.Count -eq 0) { $logs.Add(@((Get-FujiText 'run.noRows'), 'warn')) }
    return @{ Rows = $list; Logs = $logs; Error = ''; Range = (Get-FujiText 'run.range' $start $end) }
}

# A run state. Macros: the list CALL_MACRO looks in. Options: Interval (ms), SafeMode.
function New-FujiRun {
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseShouldProcessForStateChangingFunctions', '', Justification = 'Creates an in-memory value only')]
    param(
        [Parameter(Mandatory)][System.Collections.IDictionary]$Macro,
        [Parameter(Mandatory)][AllowEmptyCollection()][System.Collections.IList]$Macros,
        [Parameter(Mandatory)][System.Collections.IList]$Rows,
        [string[]]$Header = $null,
        [Parameter(Mandatory)][hashtable]$Io,
        [int]$Interval = 300,
        [bool]$SafeMode = $false,
        [string]$Directory = '',
        [scriptblock]$ResolvePath = $null,
        [int]$StartAt = -1,
        [int]$EndAt = -1,
        [bool]$Breaks = $true,
        [bool]$Stepping = $false,
        [System.Collections.IDictionary]$Vars = $null
    )
    $steps = New-Object -TypeName 'System.Collections.Generic.List[object]'
    foreach ($s in $Macro.steps) { $steps.Add((Copy-FujiStep -Step $s)) }
    # Values handed over by what started the run (the file or window of a trigger)
    $startVars = [ordered]@{}
    if ($null -ne $Vars) { foreach ($k in $Vars.Keys) { $startVars[[string]$k] = [string]$Vars[$k] } }
    return @{
        Io = $Io; Directory = $Directory; ResolvePath = $ResolvePath; Macro = $Macro; Macros = $Macros; Header = $Header; Rows = $Rows
        Steps = $steps; RootSteps = $steps; CallStack = (New-Object -TypeName 'System.Collections.Generic.List[object]')
        TargetWindow = [string]$Macro.targetWindow; ActiveTitle = [string]$Macro.targetWindow
        RowPos = 0; StepIndex = 0; Interval = [Math]::Max(0, $Interval); SafeMode = $SafeMode
        StartAt = $StartAt; EndAt = $EndAt; Breaks = $Breaks; Stepping = $Stepping
        DoneRows = 0; SkippedRows = 0; Vars = $startVars
        LoopStack = (New-Object -TypeName 'System.Collections.Generic.List[object]')
        TryStack = (New-Object -TypeName 'System.Collections.Generic.List[object]')
        FinalOnly = $false; FinalGroupEnd = -1
        CurrentResult = $null; ErrorRows = (New-Object -TypeName 'System.Collections.Generic.List[object]')
        ResultRows = (New-Object -TypeName 'System.Collections.Generic.List[object]'); ResultColumns = (New-Object -TypeName 'System.Collections.Generic.List[string]')
        Running = $false; Status = ''; StartTime = (Get-Date); Summary = ''
        # time a person spent on the run (confirm, ask, pause, breakpoints), and per step how long it took
        AttendedMs = 0.0; StepTimes = [ordered]@{}; TimingOpen = $null
        # windows watched before every step (the macro's watch rules); the rules acted on whose window is still there
        WatchRules = (Get-FujiWatchRule -Macro $Macro); WatchHit = @{}
    }
}

# ----------------------------------------------------------------- small helpers
function Write-FujiRunLog {
    param([hashtable]$Run, [string]$Message, [string]$Level = 'info')
    & $Run.Io.Log $Message $Level
}

function Wait-FujiRun {
    param([hashtable]$Run, [int]$Ms)
    $resumed = Invoke-FujiRunWait -Run $Run -Ms $Ms
    if ($resumed -eq $true) { Resume-FujiRunTarget -Run $Run }
}

# Io.Wait; when the run was paused meanwhile, the time beyond the wait asked for was a person's
function Invoke-FujiRunWait {
    param([hashtable]$Run, [int]$Ms)
    $Ms = [Math]::Max(0, $Ms)
    $sw = [System.Diagnostics.Stopwatch]::StartNew()
    $resumed = & $Run.Io.Wait $Ms
    if ($resumed -eq $true) { $Run.AttendedMs += [Math]::Max(0.0, $sw.Elapsed.TotalMilliseconds - $Ms) }
    return $resumed
}

# Io calls that wait for a person (confirm, ask, a breakpoint): their time is counted as attended
function Invoke-FujiRunAttended {
    param([hashtable]$Run, [scriptblock]$Call)
    $sw = [System.Diagnostics.Stopwatch]::StartNew()
    try { return (& $Call) } finally { $Run.AttendedMs += $sw.Elapsed.TotalMilliseconds }
}

# ----------------------------------------------------------------- how long each step took
# Started before a step runs, stopped before the next one (so the wait after a step is its own)
function Start-FujiStepTiming {
    param([hashtable]$Run, [System.Collections.IDictionary]$Step)
    Stop-FujiStepTiming -Run $Run
    if (-not (Test-FujiBreakableStep -Step $Step)) { return }
    $name = [string]$Run.Macro.name
    $id = [string]$Run.Macro.id
    if ($Run.CallStack.Count -gt 0) {
        $f = $Run.CallStack[$Run.CallStack.Count - 1]
        $name = [string]$f.Name
        $id = [string]$f.Id
    }
    $label = [string]$Step.label
    if (-not $label) { $label = Get-FujiStepLabel -Cmd $Step.cmd -Value $Step.val }
    $Run.TimingOpen = @{ Key = ($id + '|' + $Run.StepIndex); Macro = $name; MacroId = $id; Index = $Run.StepIndex; Cmd = [string]$Step.cmd; Label = $label; Watch = [System.Diagnostics.Stopwatch]::StartNew() }
}

function Stop-FujiStepTiming {
    param([hashtable]$Run)
    $t = $Run.TimingOpen
    if ($null -eq $t) { return }
    $Run.TimingOpen = $null
    $ms = $t.Watch.Elapsed.TotalMilliseconds
    if (-not $Run.StepTimes.Contains($t.Key)) {
        $Run.StepTimes[$t.Key] = @{ Macro = $t.Macro; MacroId = $t.MacroId; Index = $t.Index; Cmd = $t.Cmd; Label = $t.Label; Count = 0; TotalMs = 0.0; MaxMs = 0.0 }
    }
    $e = $Run.StepTimes[$t.Key]
    $e.Count++
    $e.TotalMs += $ms
    $e.MaxMs = [Math]::Max($e.MaxMs, $ms)
}

# The step times as rows, longest total first: @(@{ Macro; MacroId; Index; Label; Count; TotalMs; MaxMs; Share }, ...)
function Get-FujiStepTimeRow {
    param([Parameter(Mandatory)][hashtable]$Run)
    $all = 0.0
    foreach ($e in $Run.StepTimes.Values) { $all += $e.TotalMs }
    $list = New-Object -TypeName 'System.Collections.Generic.List[object]'
    foreach ($e in $Run.StepTimes.Values) {
        $share = 0.0
        if ($all -gt 0) { $share = 100.0 * $e.TotalMs / $all }
        $list.Add(@{ Macro = $e.Macro; MacroId = $e.MacroId; Index = $e.Index; Cmd = $e.Cmd; Label = $e.Label; Count = $e.Count; TotalMs = $e.TotalMs; MaxMs = $e.MaxMs; Share = $share })
    }
    $sorted = @($list | Sort-Object -Property @{ Expression = { $_.TotalMs }; Descending = $true }, @{ Expression = { $_.Index }; Descending = $false })
    return , $sorted
}

# Tab-separated text of the step times (pasted into Excel as a table), seconds with two decimals
function ConvertTo-FujiStepTimeText {
    param([AllowEmptyCollection()][object[]]$Rows)
    $inv = [System.Globalization.CultureInfo]::InvariantCulture
    $lines = New-Object -TypeName 'System.Collections.Generic.List[string]'
    $lines.Add(((Get-FujiText 'steptime.head') -join "`t"))
    foreach ($r in $Rows) {
        $avg = 0.0
        if ($r.Count -gt 0) { $avg = $r.TotalMs / $r.Count }
        $lines.Add((@((ConvertTo-FujiSafeCsvValue ($r.Macro -replace '[\t\r\n]+', ' ')), [string]($r.Index + 1), (ConvertTo-FujiSafeCsvValue ($r.Label -replace '[\t\r\n]+', ' ')), [string]$r.Count, ($r.TotalMs / 1000.0).ToString('0.00', $inv), ($avg / 1000.0).ToString('0.00', $inv),
                    ($r.MaxMs / 1000.0).ToString('0.00', $inv), $r.Share.ToString('0.0', $inv)) -join "`t"))
    }
    return (($lines.ToArray() -join "`r`n") + "`r`n")
}

# After a pause the user may have clicked elsewhere: give the input target the focus again
function Resume-FujiRunTarget {
    param([hashtable]$Run)
    Write-FujiRunLog $Run (Get-FujiText 'run.resume') 'run'
    if ($Run.ActiveTitle) {
        if (-not (Invoke-FujiActivate -Run $Run -Title $Run.ActiveTitle)) {
            throw (New-FujiRunFailure (Get-FujiText 'run.resumeFailed' $Run.ActiveTitle))
        }
        Wait-FujiRun -Run $Run -Ms 300
    } else {
        Write-FujiRunLog $Run (Get-FujiText 'run.noTargetResume') 'warn'
        Wait-FujiRun -Run $Run -Ms 1500
    }
}

# An error raised from a helper (activation inside a wait ...): turned into a step error
function New-FujiRunFailure {
    param([string]$Message)
    $ex = New-Object -TypeName System.InvalidOperationException -ArgumentList $Message
    $ex.Data['FujiRunFailure'] = $true
    return $ex
}

function Get-FujiRunNext {
    param($Delay = $null)
    return @{ Action = 'next'; Delay = $Delay }
}

function Get-FujiRunError {
    param([string]$Message, [bool]$RecordRow = $true, [bool]$Uncatchable = $false)
    return @{ Action = 'error'; Message = $Message; RecordRow = $RecordRow; Uncatchable = $Uncatchable }
}

function Get-FujiRunRowCaption {
    param([hashtable]$Row)
    if ($Row.No -gt 0) { return (Get-FujiText 'run.rowCaption' $Row.No) }
    return (Get-FujiText 'run.testRun')
}

function Get-FujiRunCurrentRow {
    param([hashtable]$Run)
    if ($Run.RowPos -lt $Run.Rows.Count) { return $Run.Rows[$Run.RowPos] }
    return @{ No = 0; Data = [string[]]@() }
}

function Get-FujiRunContext {
    param([hashtable]$Run)
    return @{
        Row = (Get-FujiRunCurrentRow $Run); Header = $Run.Header; Vars = $Run.Vars; Log = $Run.Io.Log
        FileExists = $Run.Io.FileExists; WindowExists = $Run.Io.WindowExists
    }
}

function Expand-FujiRunText {
    param([hashtable]$Run, [AllowNull()][AllowEmptyString()][string]$Text, [System.Collections.Generic.List[string]]$Unsafe = $null,
        [System.Text.RegularExpressions.Regex]$UnsafePattern = $null)
    return (Expand-FujiPlaceholder -Text $Text -Context (Get-FujiRunContext $Run) -Unsafe $Unsafe -UnsafePattern $UnsafePattern)
}

# WScript-style key codes: {SPACE} and {SPACE n} are not key codes, so they become spaces
function ConvertTo-FujiSendKey {
    param([AllowEmptyString()][string]$Keys)
    return [regex]::Replace([string]$Keys, '\{SPACE(?:\s+([0-9]+))?\}', {
            param($m)
            $n = 1
            if ($m.Groups[1].Success) { $n = [int]$m.Groups[1].Value }
            return (' ' * $n)
        }, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
}

# Text typed as it is with SendKeys: its special characters + ^ % ~ ( ) { } [ ] each in braces
function ConvertTo-FujiSendKeyLiteral {
    param([AllowEmptyString()][string]$Text)
    return [regex]::Replace([string]$Text, '[+^%~(){}\[\]]', { param($m) '{' + $m.Value + '}' })
}

# A one-setting command whose field takes placeholders has its whole value expanded
function Test-FujiExpandValue {
    param([System.Collections.IDictionary]$Def)
    if ($Def.Contains('hideVal') -and $Def['hideVal']) { return $false }
    # No "@(...)" around the list (see Import-FujiEditorCsv)
    $fields = $Def['fields']
    return ($fields.Count -eq 1 -and $fields[0].Contains('placeholders') -and [bool]$fields[0]['placeholders'])
}

function Update-FujiRunProgress {
    param([hashtable]$Run, [string]$Extra = '')
    $row = Get-FujiRunCurrentRow $Run
    $text = Get-FujiText 'run.progress' (Get-FujiText 'run.running') (Get-FujiRunRowCaption $row) ([Math]::Min($Run.RowPos + 1, $Run.Rows.Count)) $Run.Rows.Count
    if ($Run.StepIndex -ge 0 -and $Run.StepIndex -lt $Run.Steps.Count) {
        $text += Get-FujiText 'run.progressStep' ($Run.StepIndex + 1) $Run.Steps.Count $Run.Steps[$Run.StepIndex].cmd
    }
    & $Run.Io.Progress ($text + $Extra)
}

# ----------------------------------------------------------------- results and error rows
function Start-FujiResultRow {
    param([hashtable]$Run, [hashtable]$Row)
    $r = @{ No = $Row.No; Data = [string[]]@($Row.Data); Values = @{}; Status = (Get-FujiText 'run.resultRunning'); Note = ''; Time = (Get-Date -Format 'yyyy/MM/dd HH:mm:ss') }
    $Run.ResultRows.Add($r)
    return $r
}

function Set-FujiRowResult {
    param([hashtable]$Run, [string]$Status, [string]$Note = '')
    $r = $Run.CurrentResult
    if ($null -ne $r -and $r.Status -eq (Get-FujiText 'run.resultRunning')) {
        $r.Status = $Status
        # A note already there (an error caught by "on error") is kept
        if ($Note -and $r.Note) { $r.Note = $r.Note + ' / ' + $Note } elseif ($Note) { $r.Note = $Note }
    }
}

function Add-FujiResultValue {
    param([hashtable]$Run, [string]$Name, [AllowEmptyString()][string]$Value)
    if ($null -eq $Run.CurrentResult) { return }
    if (-not $Run.ResultColumns.Contains($Name)) { $Run.ResultColumns.Add($Name) }
    $Run.CurrentResult.Values[$Name] = $Value
}

function Add-FujiErrorRow {
    param([hashtable]$Run, [string]$Reason)
    if ($Run.RowPos -ge $Run.Rows.Count) { return }
    $row = $Run.Rows[$Run.RowPos]
    # test run without CSV / the skipped last row was already recorded
    if ($row.No -le 0 -or $Run.FinalOnly) { return }
    $Run.ErrorRows.Add(@{ No = $row.No; Data = [string[]]@($row.Data); Reason = $Reason; Time = (Get-Date -Format 'yyyy/MM/dd HH:mm:ss') })
}

# CSV text of the error rows: the original columns, then original row number, error, time.
# Always a heading line, so re-running it with "first line is the header" finds the row numbers.
function ConvertTo-FujiErrorCsv {
    param([Parameter(Mandatory)][hashtable]$Run)
    $max = 0
    foreach ($e in $Run.ErrorRows) { $max = [Math]::Max($max, $e.Data.Length) }
    $header = New-Object -TypeName 'System.Collections.Generic.List[string]'
    if ($null -ne $Run.Header) { foreach ($h in $Run.Header) { $header.Add($h) } }
    $max = [Math]::Max($max, $header.Count)
    while ($header.Count -lt $max) {
        if ($null -ne $Run.Header) { $header.Add('') } else { $header.Add((Get-FujiText 'run.colPrefix' ($header.Count + 1))) }
    }
    $header.Add((Get-FujiText 'run.colOrigNo'))
    $header.Add((Get-FujiText 'run.colError'))
    $header.Add((Get-FujiText 'run.colTime'))
    $rows = New-Object -TypeName 'System.Collections.Generic.List[object]'
    $rows.Add($header.ToArray())
    foreach ($e in $Run.ErrorRows) {
        $cols = New-Object -TypeName 'System.Collections.Generic.List[string]'
        foreach ($v in $e.Data) { $cols.Add($v) }
        while ($cols.Count -lt $max) { $cols.Add('') }
        $cols.Add([string]$e.No)
        $cols.Add((ConvertTo-FujiSafeCsvValue $e.Reason))
        $cols.Add($e.Time)
        $rows.Add($cols.ToArray())
    }
    return (ConvertTo-FujiCsvText -Rows $rows.ToArray())
}

# CSV text of the run results: the original columns, recorded values, result, note, row number, time
function ConvertTo-FujiResultCsv {
    param([Parameter(Mandatory)][hashtable]$Run)
    $max = 0
    if ($null -ne $Run.Header) { $max = $Run.Header.Length }
    foreach ($r in $Run.ResultRows) { $max = [Math]::Max($max, $r.Data.Length) }
    $header = New-Object -TypeName 'System.Collections.Generic.List[string]'
    for ($i = 0; $i -lt $max; $i++) {
        if ($null -ne $Run.Header -and $i -lt $Run.Header.Length) { $header.Add($Run.Header[$i]) } else { $header.Add((Get-FujiText 'run.colPrefix' ($i + 1))) }
    }
    foreach ($c in $Run.ResultColumns) { $header.Add((ConvertTo-FujiSafeCsvValue $c)) }
    foreach ($k in @('run.colResult', 'run.colNote', 'run.colOrigNo', 'run.colStart')) { $header.Add((Get-FujiText $k)) }
    $rows = New-Object -TypeName 'System.Collections.Generic.List[object]'
    $rows.Add($header.ToArray())
    foreach ($r in $Run.ResultRows) {
        $cols = New-Object -TypeName 'System.Collections.Generic.List[string]'
        foreach ($v in $r.Data) { $cols.Add($v) }
        while ($cols.Count -lt $max) { $cols.Add('') }
        foreach ($c in $Run.ResultColumns) { if ($r.Values.ContainsKey($c)) { $cols.Add((ConvertTo-FujiSafeCsvValue ([string]$r.Values[$c]))) } else { $cols.Add('') } }
        $cols.Add($r.Status)
        $cols.Add((ConvertTo-FujiSafeCsvValue $r.Note))
        if ($r.No -gt 0) { $cols.Add([string]$r.No) } else { $cols.Add((Get-FujiText 'run.testRow')) }
        $cols.Add($r.Time)
        $rows.Add($cols.ToArray())
    }
    return (ConvertTo-FujiCsvText -Rows $rows.ToArray())
}

# What the variable panel shows: @( @(title, @(@(name, value), ...)), ... )
function Get-FujiRunWatch {
    param([hashtable]$Run)
    $vars = New-Object -TypeName 'System.Collections.Generic.List[object]'
    foreach ($k in $Run.Vars.Keys) { $vars.Add(@(('$' + $k), [string]$Run.Vars[$k])) }
    $loops = New-Object -TypeName 'System.Collections.Generic.List[object]'
    for ($j = 0; $j -lt $Run.LoopStack.Count; $j++) {
        $f = $Run.LoopStack[$j]
        $text = Get-FujiText 'run.watchIter' $f.Iter
        if ($f.Count -ge 0) { $text = Get-FujiText 'run.watchIterOf' $f.Iter $f.Count }
        $loops.Add(@((Get-FujiText 'run.watchLoop' ($j + 1)), $text))
    }
    $csv = New-Object -TypeName 'System.Collections.Generic.List[object]'
    $row = $Run.Rows[[Math]::Min($Run.RowPos, $Run.Rows.Count - 1)]
    if ($row.No -gt 0) {
        $csv.Add(@('ROW', [string]$row.No))
        for ($i = 0; $i -lt $row.Data.Length -and $i -lt 30; $i++) {
            $name = [string]($i + 1)
            if ($null -ne $Run.Header -and $i -lt $Run.Header.Length -and $Run.Header[$i]) { $name = $Run.Header[$i] }
            $csv.Add(@($name, $row.Data[$i]))
        }
    }
    $out = New-Object -TypeName 'System.Collections.Generic.List[object]'
    $out.Add(@((Get-FujiText 'run.watchVars'), $vars.ToArray()))
    if ($loops.Count -gt 0) { $out.Add(@((Get-FujiText 'run.watchLoops'), $loops.ToArray())) }
    $out.Add(@((Get-FujiText 'run.watchCsv'), $csv.ToArray()))
    return , $out.ToArray()
}

# ----------------------------------------------------------------- windows
function Invoke-FujiActivate {
    param([hashtable]$Run, [string]$Title)
    for ($attempt = 1; $attempt -le $script:FujiRunLimits.WindowRetryMax; $attempt++) {
        if (& $Run.Io.Activate $Title) {
            Assert-FujiInputReaches -Run $Run -Title $Title
            Wait-FujiRun -Run $Run -Ms 250
            return $true
        }
        if ($attempt -lt $script:FujiRunLimits.WindowRetryMax) {
            Write-FujiRunLog $Run (Get-FujiText 'run.searching' $Title $attempt $script:FujiRunLimits.WindowRetryMax) 'warn'
            Wait-FujiRun -Run $Run -Ms $script:FujiRunLimits.WindowRetryMs
        }
    }
    return $false
}

# Windows drops keys and pastes sent to a program run as administrator unless this app runs so too,
# and no error tells: stop instead of going on as if they had arrived
function Assert-FujiInputReaches {
    param([hashtable]$Run, [string]$Title)
    if (& $Run.Io.InputBlocked $Title) { throw (New-FujiRunFailure (Get-FujiText 'run.targetElevated' $Title)) }
}

# Makes sure keystrokes never land in this app itself. Returns $null or an error result.
function Confirm-FujiInputTarget {
    param([hashtable]$Run)
    $self = [bool](& $Run.Io.SelfHasFocus)
    if (-not $self -and -not $Run.SafeMode) { return $null }
    if (-not $Run.ActiveTitle) {
        if ($self) { return (Get-FujiRunError (Get-FujiText 'run.selfInput')) }
        return $null
    }
    if ($self) { Write-FujiRunLog $Run (Get-FujiText 'run.backToTarget' $Run.ActiveTitle) 'warn' }
    if (-not (Invoke-FujiActivate -Run $Run -Title $Run.ActiveTitle)) { return (Get-FujiRunError (Get-FujiText 'run.lostTarget' $Run.ActiveTitle)) }
    return $null
}

# After a dialog this app has the focus: give it back to the input target
function Restore-FujiRunTarget {
    param([hashtable]$Run, [string]$FailKey)
    if ($Run.ActiveTitle) {
        if (-not (Invoke-FujiActivate -Run $Run -Title $Run.ActiveTitle)) { return (Get-FujiRunError (Get-FujiText $FailKey $Run.ActiveTitle)) }
        return (Get-FujiRunNext 300)
    }
    Write-FujiRunLog $Run (Get-FujiText 'run.noTargetResume') 'warn'
    Wait-FujiRun -Run $Run -Ms 1500
    return (Get-FujiRunNext 0)
}

# The clipboard is written right before Ctrl+V (a long pause in between could paste whatever the
# user copied meanwhile). Ctrl+V comes ClipboardSettleMs later: an app sometimes drops a paste sent
# the moment the clipboard changes (Notepad on a city hall PC: 5 of 140, none of 140 with 150 ms).
# The next step waits until the target app has taken the paste.
function Invoke-FujiPaste {
    param([hashtable]$Run, [AllowEmptyString()][string]$Text, [string]$What)
    if ($Text -eq '') {
        Write-FujiRunLog $Run (Get-FujiText 'run.pasteEmpty' $What)
        return (Get-FujiRunNext)
    }
    # after a pause the user may have copied something: the clipboard is written again
    do {
        if (-not (& $Run.Io.SetClipboard $Text)) { return (Get-FujiRunError (Get-FujiText 'run.clipboardFailed')) }
        $resumed = Invoke-FujiRunWait -Run $Run -Ms $script:FujiRunLimits.ClipboardSettleMs
        if ($resumed -eq $true) { Resume-FujiRunTarget -Run $Run }
    } while ($resumed -eq $true)
    & $Run.Io.SendKeys '^v'
    Write-FujiRunLog $Run (Get-FujiText 'run.pasted' $What (Format-FujiShort $Text 30))
    return (Get-FujiRunNext ([Math]::Max($Run.Interval, $script:FujiRunLimits.PasteSettleMs)))
}

# ----------------------------------------------------------------- blocks while running
function Skip-FujiBlockBody {
    param([hashtable]$Run, [string]$Message = '')
    $end = Find-FujiBlockEnd -Steps $Run.Steps -StartIndex $Run.StepIndex
    if ($end -gt $Run.StepIndex) { $Run.StepIndex = $end }
    if ($Message) { Write-FujiRunLog $Run $Message }
}

# Loop / try frames outside the current position are dropped (left by a jump, a skip or BREAK)
function Limit-FujiRunFrame {
    param([hashtable]$Run)
    $i = $Run.StepIndex
    foreach ($name in @('LoopStack', 'TryStack')) {
        $keep = New-Object -TypeName 'System.Collections.Generic.List[object]'
        foreach ($f in $Run[$name]) { if ($i -ge $f.Start -and $i -le $f.End) { $keep.Add($f) } }
        $Run[$name] = $keep
    }
}

# skipFirstOnly: the current row is not the first one, so "first row only" groups are closed
function Find-FujiFinalGroup {
    param([System.Collections.IList]$Steps, [int]$From, [bool]$SkipFirstOnly)
    for ($i = [Math]::Max(0, $From); $i -lt $Steps.Count; $i++) {
        $s = $Steps[$i]
        if (-not (Test-FujiBlockStart $s.cmd)) { continue }
        $when = ''
        if ($s.Contains('when')) { $when = [string]$s['when'] }
        if (($s.Contains('disabled') -and $s['disabled']) -or ($SkipFirstOnly -and $when -eq 'first')) {
            # Never descend into a group that would not run: a "last" group inside it stays skipped
            $end = Find-FujiBlockEnd -Steps $Steps -StartIndex $i
            if ($end -gt $i) { $i = $end }
            continue
        }
        if ($when -eq 'last') { return $i }
    }
    return -1
}

# Back to the caller (end of a called macro, or RETURN). $false at the top level.
function Exit-FujiCall {
    param([hashtable]$Run)
    if ($Run.CallStack.Count -eq 0) { return $false }
    $f = $Run.CallStack[$Run.CallStack.Count - 1]
    $Run.CallStack.RemoveAt($Run.CallStack.Count - 1)
    Write-FujiRunLog $Run (Get-FujiText 'run.returned' $f.Name)
    $Run.Steps = $f.Steps
    $Run.StepIndex = $f.Index
    $Run.LoopStack = $f.LoopStack
    $Run.TryStack = $f.TryStack
    return $true
}

# An error inside "on error" goes to its CATCH section instead of stopping the run. $true when handled.
function Resolve-FujiRunError {
    param([hashtable]$Run, [string]$Message)
    Limit-FujiRunFrame -Run $Run
    while ($Run.TryStack.Count -gt 0 -or $Run.CallStack.Count -gt 0) {
        if ($Run.TryStack.Count -eq 0) {
            # No handler in the called macro: look for one around the CALL_MACRO step in the caller
            [void](Exit-FujiCall -Run $Run)
            Limit-FujiRunFrame -Run $Run
            continue
        }
        $f = $Run.TryStack[$Run.TryStack.Count - 1]
        if ($f.ContainsKey('Kind') -and $f.Kind -eq 'RETRY') {
            $text = $Message -replace ('^' + [char]::ConvertFromUtf32(0x1F6A8) + '\s*'), ''
            if ($f.Attempt -lt $f.Times) {
                $f.Attempt++
                $Run.Vars[(Get-FujiText 'data.retryVar')] = [string]$f.Attempt
                Write-FujiRunLog $Run (Get-FujiText 'run.retrying' $text $f.Attempt $f.Times $f.Wait) 'warn'
                & $Run.Io.Watch
                Wait-FujiRun -Run $Run -Ms $f.Wait
                $Run.StepIndex = $f.Start + 1
                return $true
            }
            Write-FujiRunLog $Run (Get-FujiText 'run.retryGaveUp' $f.Times) 'warn'
            $Run.TryStack.RemoveAt($Run.TryStack.Count - 1)
            continue
        }
        if ($f.CatchIndex -ge 0 -and $Run.StepIndex -gt $f.CatchIndex) {
            # the error happened inside the CATCH section itself: pass it outward
            $Run.TryStack.RemoveAt($Run.TryStack.Count - 1)
            continue
        }
        $text = $Message -replace ('^' + [char]::ConvertFromUtf32(0x1F6A8) + '\s*'), ''
        $Run.Vars[(Get-FujiText 'data.errorVar')] = $text
        $more = ''
        if ($f.CatchIndex -ge 0) { $more = Get-FujiText 'run.caughtToCatch' }
        Write-FujiRunLog $Run (Get-FujiText 'run.caught' $text $more) 'warn'
        if ($f.CatchIndex -ge 0) {
            $Run.StepIndex = $f.CatchIndex + 1
        } else {
            $Run.TryStack.RemoveAt($Run.TryStack.Count - 1)
            $Run.StepIndex = $f.End + 1
        }
        if ($null -ne $Run.CurrentResult) {
            $held = $Run.CurrentResult
            $note = Get-FujiText 'run.caughtNote' $text
            if ($held.Note) { $held.Note = $held.Note + ' / ' + $note } else { $held.Note = $note }
        }
        & $Run.Io.Watch
        return $true
    }
    return $false
}

# ----------------------------------------------------------------- the run
# Runs everything; returns the final status ('done', 'stopped' or 'error')
function Invoke-FujiRun {
    param([Parameter(Mandatory)][hashtable]$Run)
    $Run.Running = $true
    $Run.StartTime = Get-Date
    try {
        if (-not $Run.TargetWindow) {
            Write-FujiRunLog $Run (Get-FujiText 'run.noTarget') 'warn'
            Wait-FujiRun -Run $Run -Ms 3000
        } else {
            Wait-FujiRun -Run $Run -Ms 100
        }
        while ($Run.RowPos -lt $Run.Rows.Count) {
            $ok = Invoke-FujiRunRow -Run $Run
            Stop-FujiStepTiming -Run $Run
            if (-not $ok) { return $Run.Status }
            $Run.RowPos++
            if ($Run.RowPos -lt $Run.Rows.Count) { Wait-FujiRun -Run $Run -Ms ([Math]::Max($Run.Interval, 300)) }
        }
        Write-FujiRunLog $Run (Get-FujiText 'run.allDone') 'ok'
        Complete-FujiRun -Run $Run -Status 'done'
        & $Run.Io.Notify
    } catch [System.OperationCanceledException] {
        if ($Run.Running) {
            $reason = $_.Exception.Message
            Write-FujiRunLog $Run (Get-FujiText 'run.stopped' $reason) 'warn'
            Set-FujiRowResult -Run $Run -Status (Get-FujiText 'run.resultStopped') -Note $reason
            Complete-FujiRun -Run $Run -Status 'stopped'
        }
    } catch {
        # A failure outside a step (the target window lost while resuming from a pause ...)
        if ($Run.Running) {
            $ex = $_.Exception
            $message = $ex.Message
            if (-not $ex.Data.Contains('FujiRunFailure')) { $message = Get-FujiText 'run.unexpected' $message }
            Stop-FujiRunWithError -Run $Run -Result (Get-FujiRunError $message)
        }
    } finally {
        Stop-FujiStepTiming -Run $Run
        if ($Run.Running) { Complete-FujiRun -Run $Run -Status 'error' }
        & $Run.Io.EndRun
    }
    return $Run.Status
}

function Complete-FujiRun {
    param([hashtable]$Run, [string]$Status)
    if (-not $Run.Running) { return }
    $Run.Running = $false
    $Run.Status = $Status
    $key = @{ done = 'run.statusDone'; stopped = 'run.statusStopped'; error = 'run.statusError' }[$Status]
    $sec = [int][Math]::Round(((Get-Date) - $Run.StartTime).TotalSeconds)
    $Run.Summary = Get-FujiText 'run.summary' (Get-FujiText $key) $Run.DoneRows $Run.SkippedRows $Run.ErrorRows.Count $sec
    $level = 'warn'
    if ($Status -eq 'done') { $level = 'ok' }
    Write-FujiRunLog $Run ([string][char]0x25A0 + ' ' + $Run.Summary) $level
    if ($Run.Contains('Ai')) {
        $inv = [System.Globalization.CultureInfo]::InvariantCulture
        $total = ([int]$Run.Ai.Tokens).ToString('N0', $inv)
        $most = ([int]$Run.Ai.Max).ToString('N0', $inv)
        $aiSec = ([double]$Run.Ai.Ms / 1000).ToString('0.0', $inv)
        Write-FujiRunLog $Run (Get-FujiText 'run.aiSummary' $Run.Ai.Asked $Run.Ai.Recalled $total $most $aiSec)
    }
}

# An error that was not caught: stops the run
function Stop-FujiRunWithError {
    param([hashtable]$Run, [hashtable]$Result)
    Write-FujiRunLog $Run $Result.Message 'error'
    Save-FujiErrorShot -Run $Run
    if ($Result.RecordRow) { Add-FujiErrorRow -Run $Run -Reason $Result.Message }
    if ($Run.FinalOnly -and $null -ne $Run.CurrentResult) {
        # The skipped last row already has its status: keep the error visible in its note
        $r = $Run.CurrentResult
        $note = Get-FujiText 'run.finalNote' $Result.Message
        if ($r.Note) { $r.Note = $r.Note + ' / ' + $note } else { $r.Note = $note }
    }
    Set-FujiRowResult -Run $Run -Status (Get-FujiText 'run.resultError') -Note $Result.Message
    Complete-FujiRun -Run $Run -Status 'error'
    # the window first, then the alarm over it (on the screen it may cover everything)
    & $Run.Io.FocusSelf
    & $Run.Io.Alarm $Result.Message
}

# The whole screen at the moment a run stops with an error, kept with the other evidence
function Save-FujiErrorShot {
    param([hashtable]$Run)
    try {
        $now = & $Run.Io.Now
        $row = Get-FujiRunCurrentRow $Run
        $name = Get-FujiSafeFileName (Get-FujiText 'run.errorShotName' $row.No)
        $folder = Join-Path (Join-Path $Run.Directory $script:FujiEvidenceFolder) $now.ToString('yyyyMMdd')
        $path = Join-Path $folder ($name + '_' + $now.ToString('HHmmss') + '.png')
        [void](& $Run.Io.Screenshot $path $true)
        Write-FujiRunLog $Run (Get-FujiText 'run.errorShot' $path) 'warn'
        Add-FujiResultValue -Run $Run -Name (Get-FujiText 'run.errorShotColumn') -Value $path
    } catch {
        # the run is stopping anyway: a failed picture only gets a line in the log
        Write-FujiRunLog $Run (Get-FujiText 'run.errorShotFailed' $_.Exception.Message) 'warn'
    }
}

# Debugging: stop before a step with a breakpoint, or before every step while stepping
function Test-FujiRunBreakAt {
    param([hashtable]$Run, [System.Collections.IDictionary]$Step)
    if (-not $Run.Breaks) { return $false }
    if (-not (Test-FujiBreakableStep -Step $Step)) { return $false }
    return ($Run.Stepping -or ($Step.Contains('breakpoint') -and $Step['breakpoint']))
}

function Invoke-FujiRunBreak {
    param([hashtable]$Run, [System.Collections.IDictionary]$Step)
    $no = $Run.StepIndex + 1
    $where = Get-FujiText 'run.breakWhere' $no
    if ($Run.CallStack.Count -gt 0) { $where = Get-FujiText 'run.breakWhereCalled' $Run.CallStack[$Run.CallStack.Count - 1].Name $no }
    $label = [string]$Step.label
    if (-not $label) { $label = Get-FujiStepLabel -Cmd $Step.cmd -Value $Step.val }
    $key = 'run.breakPoint'
    if ($Run.Stepping) { $key = 'run.breakStep' }
    $message = Get-FujiText $key $where (Format-FujiShort $label 40)
    Write-FujiRunLog $Run $message 'warn'
    & $Run.Io.Watch
    $choice = Invoke-FujiRunAttended -Run $Run -Call { & $Run.Io.Break $message }
    $Run.Stepping = ($choice -eq 'step')
    Resume-FujiRunTarget -Run $Run
}

# One CSV row. $false when the run ended (error) during it.
function Invoke-FujiRunRow {
    param([hashtable]$Run)
    $row = $Run.Rows[$Run.RowPos]
    $Run.StepIndex = 0
    $Run.ActiveTitle = $Run.TargetWindow
    $Run.Steps = $Run.RootSteps
    $Run.CallStack.Clear()
    $Run.LoopStack = New-Object -TypeName 'System.Collections.Generic.List[object]'
    $Run.TryStack = New-Object -TypeName 'System.Collections.Generic.List[object]'
    $Run.FinalOnly = $false
    $Run.CurrentResult = Start-FujiResultRow -Run $Run -Row $row
    Update-FujiRunProgress -Run $Run
    Write-FujiRunLog $Run (Get-FujiText 'run.rowStart' (Get-FujiRunRowCaption $row) ($Run.RowPos + 1) $Run.Rows.Count) 'run'
    if ($Run.RowPos -eq 0 -and $Run.StartAt -gt 0 -and $Run.StartAt -lt $Run.Steps.Count) {
        # "run from here": the first row starts at the chosen step, the rows after it from the top
        $Run.StepIndex = $Run.StartAt
        Write-FujiRunLog $Run (Get-FujiText 'run.startAt' ($Run.StartAt + 1))
    }
    if ($Run.ActiveTitle) {
        if (-not (Invoke-FujiActivate -Run $Run -Title $Run.ActiveTitle)) {
            Stop-FujiRunWithError -Run $Run -Result (Get-FujiRunError (Get-FujiText 'run.targetNotFound' $Run.ActiveTitle $script:FujiRunLimits.WindowRetryMax))
            return $false
        }
        Wait-FujiRun -Run $Run -Ms 150
    }
    while ($true) {
        if ($Run.EndAt -ge 0 -and $Run.CallStack.Count -eq 0 -and -not $Run.FinalOnly -and $Run.StepIndex -gt $Run.EndAt -and $Run.StepIndex -lt $Run.Steps.Count) {
            # "run only this": the chosen step (block) is done
            $Run.StepIndex = $Run.Steps.Count
        }
        if ($Run.FinalOnly -and $Run.CallStack.Count -eq 0 -and $Run.StepIndex -gt $Run.FinalGroupEnd) {
            # Only "last row only" groups run for a skipped last row (FinalGroupEnd is a step of the
            # macro itself: a macro called from the group runs to its own end)
            $g = Find-FujiFinalGroup -Steps $Run.Steps -From $Run.StepIndex -SkipFirstOnly ($Run.RowPos -ne 0)
            if ($g -ge 0) { $Run.StepIndex = $g; $Run.FinalGroupEnd = Find-FujiBlockEnd -Steps $Run.Steps -StartIndex $g } else { $Run.StepIndex = $Run.Steps.Count; $Run.FinalGroupEnd = -1 }
        }
        if ($Run.StepIndex -ge $Run.Steps.Count -and (Exit-FujiCall -Run $Run)) {
            $Run.StepIndex++   # continue after the CALL_MACRO step
            Wait-FujiRun -Run $Run -Ms $Run.Interval
            continue
        }
        if ($Run.StepIndex -ge $Run.Steps.Count) {
            if ($Run.FinalOnly) {
                $Run.FinalOnly = $false
            } else {
                $Run.DoneRows++
                Set-FujiRowResult -Run $Run -Status (Get-FujiText 'run.resultDone')
                Write-FujiRunLog $Run (Get-FujiText 'run.rowDone' (Get-FujiRunRowCaption $row)) 'ok'
            }
            return $true
        }
        Limit-FujiRunFrame -Run $Run
        $highlight = $Run.StepIndex
        if ($Run.CallStack.Count -gt 0) { $highlight = $Run.CallStack[0].Index }
        & $Run.Io.Highlight $highlight
        Update-FujiRunProgress -Run $Run
        & $Run.Io.Watch
        Stop-FujiStepTiming -Run $Run
        $res = Invoke-FujiWatchRule -Run $Run
        if ($null -ne $res -and $res.Action -eq 'called') {
            Wait-FujiRun -Run $Run -Ms $Run.Interval
            continue
        }
        if ($null -eq $res) {
            $current = $Run.Steps[$Run.StepIndex]
            if (Test-FujiRunBreakAt -Run $Run -Step $current) { Invoke-FujiRunBreak -Run $Run -Step $current }
            Start-FujiStepTiming -Run $Run -Step $current
            $res = Invoke-FujiRunStep -Run $Run -Step $current
        }
        switch ($res.Action) {
            'skipRow' {
                if ($Run.FinalOnly) {
                    # A skip inside the final-only pass: the row was already counted and recorded
                    $Run.FinalOnly = $false
                    return $true
                }
                $Run.SkippedRows++
                Set-FujiRowResult -Run $Run -Status (Get-FujiText 'run.resultSkip')
                # a skip inside a called macro ends the whole row: unwind to the top-level macro
                while (Exit-FujiCall -Run $Run) { $null = $Run.StepIndex }
                if ($Run.RowPos -eq $Run.Rows.Count - 1) {
                    # The last row was skipped: still run the "last row only" groups (save / clean-up)
                    $g = Find-FujiFinalGroup -Steps $Run.Steps -From ($Run.StepIndex + 1) -SkipFirstOnly ($Run.RowPos -ne 0)
                    if ($g -ge 0) {
                        $Run.FinalOnly = $true
                        $Run.StepIndex = $g
                        $Run.FinalGroupEnd = Find-FujiBlockEnd -Steps $Run.Steps -StartIndex $g
                        Write-FujiRunLog $Run (Get-FujiText 'run.finalOnly')
                        Wait-FujiRun -Run $Run -Ms $Run.Interval
                        continue
                    }
                }
                return $true
            }
            'error' {
                if (-not $res.Uncatchable -and (Resolve-FujiRunError -Run $Run -Message $res.Message)) {
                    Wait-FujiRun -Run $Run -Ms $Run.Interval
                    continue
                }
                Stop-FujiRunWithError -Run $Run -Result $res
                return $false
            }
            default {
                $Run.StepIndex++
                $delay = $Run.Interval
                if ($null -ne $res.Delay) { $delay = [int]$res.Delay }
                Wait-FujiRun -Run $Run -Ms $delay
            }
        }
    }
}

# ----------------------------------------------------------------- watch rules
# Before every step: a watched window that is there now is dealt with as its rule says. $null to
# run the step as usual, @{ Action = 'called' } when a macro was called for it, or a step result
# (error / skipRow). A window still there after the rule acted on it (key, called macro) stops the
# run instead of acting again and again. Not while a macro called by a rule is running.
function Invoke-FujiWatchRule {
    param([hashtable]$Run)
    if ($Run.WatchRules.Count -eq 0) { return $null }
    foreach ($f in $Run.CallStack) { if ($f.ContainsKey('Watch') -and $f.Watch) { return $null } }
    for ($i = 0; $i -lt $Run.WatchRules.Count; $i++) {
        $r = $Run.WatchRules[$i]
        $title = Expand-FujiRunText -Run $Run -Text ([string]$r.title)
        if (-not $title -or -not [bool](& $Run.Io.WindowExists $title)) { $Run.WatchHit.Remove($i); continue }
        if ($Run.WatchHit.ContainsKey($i)) { return (Get-FujiRunError -Message (Get-FujiText 'run.watchStill' $title) -Uncatchable $true) }
        Write-FujiRunLog $Run (Get-FujiText 'run.watchFound' $title (Get-FujiText ('watch.action.' + $r.action))) 'warn'
        if ($r.key) {
            if (Invoke-FujiActivate -Run $Run -Title $title) {
                Wait-FujiRun -Run $Run -Ms 300
                & $Run.Io.SendKeys (ConvertTo-FujiSendKey ([string]$r.key))
                Write-FujiRunLog $Run (Get-FujiText 'run.pressed' $r.key)
            }
        }
        switch ([string]$r.action) {
            'CONTINUE' {
                $Run.WatchHit[$i] = $true
                Wait-FujiRun -Run $Run -Ms 500
                if ($Run.ActiveTitle) { [void](Invoke-FujiActivate -Run $Run -Title $Run.ActiveTitle) }
                return $null
            }
            'CALL' {
                $target = $null
                foreach ($m in $Run.Macros) { if ($r.macroId -and [string]$m.id -eq $r.macroId) { $target = $m; break } }
                if ($null -eq $target) { foreach ($m in $Run.Macros) { if ($r.macroName -and [string]$m.name -eq $r.macroName) { $target = $m; break } } }
                if ($null -eq $target) { return (Get-FujiRunError (Get-FujiText 'run.callNotFound' ([string]$r.macroName))) }
                if ($Run.CallStack.Count -ge $script:FujiRunLimits.CallDepthMax) { return (Get-FujiRunError (Get-FujiText 'run.callDepth' $script:FujiRunLimits.CallDepthMax)) }
                if (-not (Test-FujiBlockBalanced -Steps $target.steps)) { return (Get-FujiRunError (Get-FujiText 'run.callUnbalanced' $target.name)) }
                $Run.WatchHit[$i] = $true
                # back at the step that was about to run (the runner moves on by one after a call)
                $Run.CallStack.Add(@{ Steps = $Run.Steps; Index = ($Run.StepIndex - 1); LoopStack = $Run.LoopStack; TryStack = $Run.TryStack; Name = [string]$target.name; Id = [string]$target.id; Watch = $true })
                $steps = New-Object -TypeName 'System.Collections.Generic.List[object]'
                foreach ($s in $target.steps) { $steps.Add((Copy-FujiStep -Step $s)) }
                $Run.Steps = $steps
                $Run.LoopStack = New-Object -TypeName 'System.Collections.Generic.List[object]'
                $Run.TryStack = New-Object -TypeName 'System.Collections.Generic.List[object]'
                $Run.StepIndex = 0
                Write-FujiRunLog $Run (Get-FujiText 'run.called' $target.name)
                return @{ Action = 'called' }
            }
            'SKIP' {
                Add-FujiErrorRow -Run $Run -Reason (Get-FujiText 'run.watchSkipReason' $title)
                Set-FujiRowResult -Run $Run -Status (Get-FujiText 'run.resultSkip') -Note (Get-FujiText 'run.watchSkipReason' $title)
                Wait-FujiRun -Run $Run -Ms 500
                return @{ Action = 'skipRow' }
            }
            'ERROR' { return (Get-FujiRunError (Get-FujiText 'run.watchError' $title)) }
        }
        return (Get-FujiRunError -Message (Get-FujiText 'run.watchStop' $title) -Uncatchable $true)
    }
    return $null
}

# RUN: whether a value inserted into the middle of a path ("C:\RPA\{{1}}.bat") leads out of the folder the step
# writes, or takes more files. A value that is an argument of its own ("{{1}}", /LOG:{{1}}) is any path.
# How each program reads its command line is not known here: only what the step writes right before the value counts.
# -Value: the text with the values inserted.
$script:FujiCommandClimb = New-Object -TypeName System.Text.RegularExpressions.Regex -ArgumentList @('(?<=[\\/:])\.\.+(?=[\\/\s"\x27]|$)', [System.Text.RegularExpressions.RegexOptions]::CultureInvariant)
# The text before a quote that wraps a whole command (cmd /c "...", powershell -Command "..."): it quotes no argument
$script:FujiCommandWrap = New-Object -TypeName System.Text.RegularExpressions.Regex -ArgumentList @('^(?=.*\b(?:cmd|powershell|pwsh)\b)(?:.*\s)?(?:/[ck]|-c(?:ommand)?|(?:\S*\\)?(?:powershell|pwsh)(?:\.exe)?)\s*$', ([System.Text.RegularExpressions.RegexOptions]::CultureInvariant -bor [System.Text.RegularExpressions.RegexOptions]::IgnoreCase))
# ... unless it quotes the program only: "C:\my tools\{{1}}.bat", "C:\tool.bat" {{1}} (but not "C:\tool.bat {{1}}")
$script:FujiCommandProgram = '^(?:[^"\s]+"|(?:[A-Za-z]:|\\)(?![^"{]*\.(?:bat|cmd|exe|com|ps1|vbs|js|wsf|py|jar|lnk)\s)[^"]*\{\{|(?:[A-Za-z]:|\\|\{\{)(?![^"]*\.(?:bat|cmd|exe|com|ps1|vbs|js|wsf|py|jar|lnk)\s)[^"]*\.[A-Za-z0-9]{1,5}")'
# PowerShell: within the texts it puts together to one path (Join-Path 'C:\RPA' '{{1}}'), after the first one
$script:FujiCommandJoin = '(?:\bJoin-Path\s|::(?:Combine|Join)\s*\()[^;|)]*[^\s;|)(\x27"]'
# The checks below only add to Test-FujiCommandEscape; they never let through what it stops.
# PowerShell that puts a path together: how is not followed (brackets, variables), only that it does.
# (-join ',' and '/p ' + ... make no path)
$script:FujiCommandJoined = '\bJoin-Path\b|::(?:Combine|Concat)\b|(?:-join|::Join\s*\()\s*(?:\\?["\x27](?:[\\/]|\\?["\x27])|[$(\[])|["\x27]\s*-f\b|-replace\b|\.Replace\s*\(|(?:[\\/]\\?["\x27]|[\w.:})][\\/][^\s"\x27]*\\?["\x27]|[\w})\]])[\s)]*\+'
# The first argument written in a statement: Join-Path '{{1}}' 'b', Copy-Item '{{1}}' ..., (Get-Item (Join-Path '{{1}}' ...
$script:FujiCommandFirst = '^[\s"]*(?:\$\w+\s*=\s*)?[\s(]*(?:[A-Za-z]+-[A-Za-z]+|\[[\w.]+\]::\w+)(?>[\s(]+|[A-Za-z]+-[A-Za-z]+|\[[\w.]+\]::\w+|-(?:Literal)?Path[\s:]+|-(?:Recurse|Force)\b)*\\?["\x27]?$'
# powershell -NoProfile -ExecutionPolicy Bypass -Command "
$script:FujiCommandLauncher = '^\s*"?(?:[^"\s]*\\)?(?:powershell|pwsh)(?:\.exe)?"?(?:\s+-(?!c)\w+(?:\s+(?![A-Za-z]+-[A-Za-z])[^\s"$(\[-][^\s"]*)?)*\s+(?:-c[a-z]*\s+)?"?'
# Built-in commands of cmd that work on files, where a command begins; an option may follow without a space (del/q)
$script:FujiFileCommand = '(?:^|[&|(@]\s*|/[ck]\s*"?|\b(?:do|else)\s+@?|\bif\s+(?:/i\s+)?(?:not\s+)?(?:exist\s+(?:"[^"]*"|\S+)|errorlevel\s+\d+|\S+\s*==\s*\S+)\s+)(?:del|erase|rd|rmdir|copy|xcopy|robocopy|move|ren|rename|type|attrib|replace)(?:\.exe)?[\s/,;=](?>"[^"]*"|\([^()"]*\)|\)(?![\s)]|$)|[^&|)"])*(?:"[^"]*)?$'
$script:FujiFileCmdlet = '(?:^|[\s"&|(;])(?:(?:Remove|Copy|Move|Rename|Clear)-Item|del|erase|rd|rmdir|rm|ri|copy|cp|cpi|move|mv|mi|ren|rni)(?:[\s")]|$)'
# RUN of PowerShell that puts a path together: whether a value may lead out of the folder, or take more files
function Test-FujiCommandJoinEscape {
    param([hashtable]$Run, [string]$Text)
    if ($Text -notmatch $script:FujiCommandJoined) { return $false }
    $root = '^\s*(?:[\\/]|[A-Za-z]:)'
    foreach ($m in $script:FujiPlaceholder.Matches($Text)) {
        $inserted = Expand-FujiRunText -Run $Run -Text $m.Value
        $after = $Text.Substring($m.Index + $m.Length)
        $before = [regex]::Match(($Text.Substring(0, $m.Index) -replace $script:FujiCommandLauncher, ''), '(?:[^;|{}]|\{\{[^{}]*\}\}|\$\{[^{}]*\})*$').Value
        # what is still open before the value: the texts and closed brackets taken away
        $open = $before -replace '\x27[^\x27]*\x27|"[^"]*"', ''
        while ($open -match '\([^()]*\)') { $open = $open -replace '\([^()]*\)', '' }
        # a whole path as the first argument, or only the name taken from a path
        if (($before -match $script:FujiCommandFirst -or ($before -match '\s-(?:Literal)?Path[\s:]+\\?["\x27]?$' -and ($open -replace '\bJoin-Path\s+-Path[\s:]+\\?["\x27]?$', '') -notmatch '\bJoin-Path\b|::(?:Combine|Concat|Join)\b')) -and $after -match '^(?:\\?["\x27]|[\s,)]|$)') { continue }
        if ($inserted -notmatch '(?:^|[\\/:])\s*\.{1,2}\s*$|[*?][^\\/]*$' -and ($before -match '::GetFileName(?:WithoutExtension)?\s*\(\s*\\?["\x27]$' -or $before -match '\bSplit-Path\s+-Leaf\s+(?:-Path\s+)?\\?["\x27]$' -or ($before -match '\bSplit-Path\s+(?:-Path\s+)?\\?["\x27]$' -and $after -match '^\\?["\x27]\s+-Leaf\b'))) { continue }
        if ($before -match '\(\s*Get-(?:Child)?Item\s+(?:-(?:Literal)?Path\s+)?\\?["\x27]$' -and $after -match '^\\?["\x27]\s*\)\.(?:Base)?Name\b') { continue }
        # "." too: two texts may make the ".."
        if ($inserted -match '(?:^|[\\/:])\s*\.\.?\s*(?:[\\/]|$)') { return $true }
        $rest = [regex]::Match($after, '^[^\x27"\s,)]*').Value
        if ($inserted.Trim() -eq '' -and $rest -match '^[\\/]\.\.(?:[\\/]|$)') { return $true }
        # Combine drops the parts before a full path: a later part, within its brackets
        foreach ($call in [regex]::Matches($before, '(?i)::Combine\b')) {
            $inside = $before.Substring($call.Index) -replace '\x27[^\x27]*\x27|"[^"]*"', ''
            if ($inside.Contains(',') -and $inside.Split('(').Count -gt $inside.Split(')').Count) {
                $said = [regex]::Match($before, '[^\x27"\s,(]*$').Value
                if (($said + $inserted + $rest) -match $root -and $said -notmatch $root) { return $true }
                if ($said -match ($root + '$') -and $inserted -match '^\s*[\\/]') { return $true }
            }
        }
        # an argument of its own (Get-ChildItem '{{1}}'), outside the brackets of what joins a path
        if ($before -match '[^\s=+,(]\s+\\?["\x27]$' -and $before -notmatch '-(?:f|join|[ci]?replace)\s+\\?["\x27]$' -and $after -match '^\\?["\x27](?!\s*\)*\s*(?:[+,.]|-(?:join|f|c?replace)\b))' -and $open -notmatch '\bJoin-Path\b|::(?:Combine|Concat|Join)\b') { continue }
        # files the step does not ask for; the result may be used later in the line ($p = Join-Path ...; Remove-Item $p)
        if ($inserted -match '[*?]' -and $inserted -notmatch '^\s*(?:[A-Za-z]:|\\\\[^\\/*?]+\\|(?:https?|ftp)://)' -and $Text -match $script:FujiFileCmdlet -and
            ($before + $m.Value + [regex]::Match($after, '^[^;|]*').Value) -match $script:FujiCommandJoined -and
            $before -notmatch '\b(?:Write-[A-Za-z]+|(?:Add|Set)-Content|Out-File|MessageBox)\b|-(?:Filter|Include|Exclude|c?(?:not)?like|c?(?:not)?match)\b[^;|()]*$|-[ci]?replace\s+\\?["\x27][^"\x27]*$' -and
            $after -notmatch '^\\?["\x27]\)*\s*(?:-[ci]?replace\s*\\?["\x27][^"\x27]*(?:\\[*?]|\[[^\]"\x27]*[*?])|\.Replace\s*\(\s*\\?["\x27][*?]\\?["\x27])') {
            $name = [regex]::Match($before, '[^\\/\x27"\s,(]*$').Value + [regex]::Match($rest, '^[^\\/]*').Value
            if ($name -notmatch '[*?]') { return $true }
        }
    }
    return $false
}

function Test-FujiCommandEscape {
    param([hashtable]$Run, [string]$Text, [string]$Value)
    $quotes = '"'
    $other = '[\s,;=+]["\x27]?(\\|//|/[^\s\\/]+[\\/]|[A-Za-z]:|\.\.(?=[\\/\s"\x27,;=]|$))'     # another path after a separator
    if ($script:FujiPowerShellCommand.IsMatch($Value)) {
        $quotes = '"' + [char]0x27
        if (Test-FujiCommandJoinEscape -Run $Run -Text $Text) { return $true }
        $other = '[\s,;=+]["\x27]?([\\/]|[A-Za-z]:|\.\.(?=[\\/\s"\x27,;=]|$))'
    }
    $cmd = $Value -match '\bcmd\b|%comspec%|^(?:xcopy|robocopy|attrib|replace)(?:\.exe)?[\s/]'
    $said = New-Object -TypeName System.Text.StringBuilder
    $argument = ''     # this argument up to here
    $written = ''      # the same as the step writes it, with x for a value
    $quote = ''        # the quote it is within
    $last = 0
    foreach ($m in $script:FujiPlaceholder.Matches($Text)) {
        [void]$said.Append($Text.Substring($last, $m.Index - $last))
        for ($i = $last; $i -lt $m.Index; $i++) {
            $one = [string]$Text[$i]
            $power = $quotes.Length -gt 1
            if ($power -and $one -eq '\' -and [string]$Text[$i + 1] -eq '"') { continue }     # \" is a quote
            if ($quote -ne '') {
                if ($one -eq $quote) { $quote = '' } else { $argument += $one; $written += $one }
            } elseif ($quotes.Contains($one)) {
                if ($one -eq '"' -and $script:FujiCommandWrap.IsMatch($Text.Substring(0, $i)) -and $Text.Substring($i + 1) -notmatch $script:FujiCommandProgram) { $argument = ''; $written = '' }
                else {
                    # .Open('{{1}}') of PowerShell: the quoted text is an argument of its own
                    # (not the rest of a path: Join-Path, 'C:\RPA\','{{1}}')
                    if ($power -and $i -gt 0 -and '(,=;'.Contains([string]$Text[$i - 1]) -and $argument -notmatch '[\\/],$' -and $Text.Substring(0, $i) -notmatch ($script:FujiCommandJoin + '[^;|)]*$')) { $argument = ''; $written = '' }
                    $quote = $one
                }
            } elseif ([char]::IsWhiteSpace($Text[$i])) {
                if (-not $power -or -not ($Text.Substring(0, $i) -match ('\+\s*$|' + $script:FujiCommandJoin + '[^;|)]*$') -or $Text.Substring($i) -match '^\s*\+')) { $argument = ''; $written = '' }
            }
            else { $argument += $one; $written += $one }
        }
        $last = $m.Index + $m.Length
        $inserted = Expand-FujiRunText -Run $Run -Text $m.Value
        # an argument of its own; an option (/LOG: -o= out=); a web or mail address
        if ($argument -eq '' -or $written -match '^[/-][^\\/]*[=,;(:]$|^[^\\/:]{2,}[:=]$|^[^\\]*(?:(?:https?|ftp)://|mailto:)') { [void]$said.Append($inserted) }
        else {
            [void]$said.Append('x')
            # [IO.Path]::Combine drops the parts before a full path
            if ($Text.Substring(0, $m.Index) -match '::Combine\s*\([^;|)]*[^\s;|)(\x27"][^;|)]*$' -and $inserted -match '^\s*(?:[\\/]|[A-Za-z]:)') { return $true }
            # a word without a "\" is a file name for a command that works on files, else it may be a sentence
            if ($argument -match '\\|^[A-Za-z]:' -or ($written -notmatch '\s' -and $Text.Substring(0, $m.Index) -match '(?:^|[\s"&|(;])(?:(?:del|erase|rd|rmdir|copy|xcopy|robocopy|move|ren|rename|type|attrib|replace|rm|ri|cp|cpi|mv|mi|rni|sc|ac|clc|gc|cat)(?:\.exe)?|(?:Remove|Copy|Move|Rename|Clear|Set|Get)-Item|(?:Set|Add|Clear|Get)-Content|Out-File)\s') -or
                # Remove-Item 'my report_{{1}}'
                ($power -and $quote -ne '' -and $Text.Substring(0, $m.Index) -match '(?:^|[\s"(;|])(?:Remove|Copy|Move|Rename|Clear)-Item\s+(?:-(?:Literal)?Path\s+)?\\?["\x27][^\x27"]*$') -or
                # (0x22 is the quote of forfiles)
                ($cmd -and $Text.Substring(0, $m.Index) -notmatch '0x22$' -and ($written -notmatch '\s' -or $quote -ne '') -and $Text.Substring(0, $m.Index) -match $script:FujiFileCommand)) {
                # the root of the drive, or a server, where the step writes only "C:" or "\"
                if ($argument -match '^(?:[A-Za-z]:|\\)$' -and $inserted -match '^\s*[\\/]') { return $true }
                # (also 'C:\RPA\'+'{{1}}', where the ".." follows a quote)
                if ($inserted -match $other -or $inserted -match '^\s*\.\.(?:[\\/]|\s*$)') { return $true }
                # files the step does not ask for (it may write a wildcard in this name itself)
                $name = [regex]::Match($argument, '[^\\/]*$').Value + [regex]::Match($Text.Substring($last), '^[^\\/"\s]*').Value
                if ($inserted -match '[*?]' -and $name -notmatch '[*?]') { return $true }
            }
        }
        $argument += $inserted
        $written += 'x'
    }
    [void]$said.Append($Text.Substring($last))
    if ($script:FujiCommandClimb.Matches($Value).Count -gt $script:FujiCommandClimb.Matches($said.ToString()).Count) { return $true }
    # "{{1}}\..": a part that names nothing would make the ".." take away a folder of the step
    foreach ($m in [regex]::Matches($Text, '(?<=[\\/])(?:[^\\/"\s{}]|\{\{[^{}]+\}\})+(?=[\\/](?:(?:[^"\s{}]|\{\{[^{}]+\}\})*[\\/])?\.\.(?:[\\/\s"\x27]|$))')) {
        if ($m.Value.Contains('{{') -and (Expand-FujiRunText -Run $Run -Text $m.Value) -match '^\s*(\.?[\\/])*\.?\s*$') { return $true }
    }
    return $false
}

# One step; unexpected failures become errors (a stop always passes through)
function Invoke-FujiRunStep {
    param([hashtable]$Run, [System.Collections.IDictionary]$Step)
    try {
        $res = Invoke-FujiRunCommand -Run $Run -Step $Step
    } catch [System.OperationCanceledException] {
        throw
    } catch {
        $ex = $_.Exception
        if ($ex.Data.Contains('FujiRunFailure')) { return (Get-FujiRunError $ex.Message) }
        return (Get-FujiRunError (Get-FujiText 'run.unexpected' $ex.Message))
    }
    if ($null -eq $res) { return (Get-FujiRunNext) }
    return $res
}

function Invoke-FujiRunCommand {
    param([hashtable]$Run, [System.Collections.IDictionary]$Step)
    $cmd = [string]$Step.cmd
    $def = Get-FujiCommandDef $cmd
    $val = [string]$Step.val
    if ($Step.Contains('disabled') -and $Step['disabled']) {
        if (Test-FujiBlockStart $cmd) {
            $name = [string]$Step.label
            if (-not $name) { $name = Get-FujiStepLabel -Cmd $cmd -Value $val }
            Skip-FujiBlockBody -Run $Run -Message (Get-FujiText 'run.disabledSkip' $name)
        }
        return (Get-FujiRunNext 0)
    }
    $unsafe = $null
    $unsafePattern = $null
    $plain = $val          # RUN: the text for the checks and the log, and the values handed over beside it
    $handed = [ordered]@{}
    if ($cmd -eq 'RUN') {
        if ($script:FujiCommandArgument.IsMatch($val)) {
            $why = Get-FujiCommandArgumentError $val
            if ($why) { return (Get-FujiRunError (Get-FujiText $why)) }
            $made = ConvertTo-FujiCommandArgument $val
            foreach ($name in @($made.Names.Keys)) { $handed[$name] = Expand-FujiRunText -Run $Run -Text $made.Names[$name] }
            $plain = $made.Plain
            $val = (ConvertTo-FujiCommandArgument $val -Empty @($handed.Keys | Where-Object { $handed[$_] -eq '' })).Text
        }
        $unsafe = New-Object -TypeName 'System.Collections.Generic.List[string]'
        $unsafePattern = Get-FujiCommandUnsafePattern -Command $val
    }
    if ($null -ne $def -and (Test-FujiExpandValue $def)) { $val = Expand-FujiRunText -Run $Run -Text $val -Unsafe $unsafe -UnsafePattern $unsafePattern }
    if ($cmd -eq 'RUN' -and -not [object]::ReferenceEquals($unsafePattern, $script:FujiPowerShellUnsafe) -and $script:FujiPowerShellCommand.IsMatch($val)) {
        # PowerShell named by an inserted value (e.g. {{1}} -Command ...): check the values again as for PowerShell
        $unsafe.Clear()
        $unsafePattern = $script:FujiPowerShellUnsafe
        $val = Expand-FujiRunText -Run $Run -Text $plain -Unsafe $unsafe -UnsafePattern $script:FujiPowerShellUnsafe
    }
    $reparse = $false
    if ($handed.Count -gt 0) {
        # a plain value may name what reads the line again, or hide where the code begins
        if ($unsafe.Count -eq 0 -and ($null -eq (Get-FujiCommandCode $val) -or (Get-FujiCommandCode $val) -match $script:FujiCommandReparse)) { $reparse = $true; $unsafe.Add((Format-FujiShort (Expand-FujiRunText -Run $Run -Text $plain) 80)) }
        if ($unsafe.Count -eq 0 -and (Test-FujiCommandOutside (Get-FujiCommandCode $val))) {
            foreach ($name in @($made.Names.Keys)) { [void](Expand-FujiRunText -Run $Run -Text $made.Names[$name] -Unsafe $unsafe -UnsafePattern $script:FujiCommandUnsafe) }
            if ($unsafe.Count -gt 0) { $unsafePattern = $script:FujiCommandUnsafe }
        }
    }
    $made = [regex]::Match($plain, '(?i)\s[/-]c(?=[\s":]|$).*$', [System.Text.RegularExpressions.RegexOptions]::Singleline).Value     # what forfiles starts
    if ($made -eq '') { $made = $plain }
    if ($cmd -eq 'RUN' -and $unsafe.Count -eq 0 -and $val -match '\bforfiles\b') {
        $all = Expand-FujiRunText -Run $Run -Text $made -Unsafe $unsafe -UnsafePattern $script:FujiForfilesUnsafe
        # two values, or a value and the step, may make the 0x26
        if ($unsafe.Count -eq 0 -and $script:FujiForfilesUnsafe.Matches($all).Count -gt $script:FujiForfilesUnsafe.Matches($script:FujiPlaceholder.Replace($made, ' ')).Count) { $unsafe.Add((Format-FujiShort $all 80)) }
    }
    $keys = $false
    if ($cmd -eq 'RUN' -and $unsafe.Count -eq 0) {
        $done = New-Object -TypeName 'System.Collections.Generic.List[string]'
        foreach ($part in @(Get-FujiSendKeyPart -Text $plain -Done $done)) {
            # {{{1}}} with "+" is {+}, a plain character
            foreach ($m in @([regex]::Matches($part, '(?<=\{)' + $script:FujiPlaceholder.ToString() + '(?=\})') | Sort-Object Index -Descending)) {
                $one = Expand-FujiRunText -Run $Run -Text $m.Value
                if ($one.Length -eq 1 -and -not $script:FujiSendKeyControl.IsMatch($one)) { $part = $part.Remove($m.Index, $m.Length) }
            }
            [void](Expand-FujiRunText -Run $Run -Text $part -Unsafe $unsafe -UnsafePattern $script:FujiSendKeyUnsafe)
        }
        foreach ($part in $done) { [void](Expand-FujiRunText -Run $Run -Text $part -Unsafe $unsafe -UnsafePattern $script:FujiSendKeyControl) }
        $keys = $unsafe.Count -gt 0
    }
    $climbs = $false
    $shown = $val
    if ($handed.Count -gt 0) { $shown = Expand-FujiRunText -Run $Run -Text $plain }
    if ($cmd -eq 'RUN' -and $unsafe.Count -eq 0 -and (Test-FujiCommandEscape -Run $Run -Text $plain -Value $shown)) { $climbs = $true; $unsafe.Add((Format-FujiShort $shown 80)) }
    $p = ConvertFrom-FujiStepValue -Cmd $cmd -Value ([string]$Step.val)
    switch ($cmd) {
        'GROUP_START' {
            $when = ''
            if ($Step.Contains('when')) { $when = [string]$Step['when'] }
            if (($when -eq 'first' -and $Run.RowPos -ne 0) -or ($when -eq 'last' -and $Run.RowPos -ne $Run.Rows.Count - 1)) { Skip-FujiBlockBody -Run $Run }
            return (Get-FujiRunNext 0)
        }
        { $_ -in @('COMMENT', 'GROUP_END', 'IF_END') } { return (Get-FujiRunNext 0) }
        'KEY' {
            $err = Confirm-FujiInputTarget -Run $Run
            if ($err) { return $err }
            & $Run.Io.SendKeys (ConvertTo-FujiSendKey $val)
            Write-FujiRunLog $Run (Get-FujiText 'run.key' $val (Get-FujiKeyName $val))
            return (Get-FujiRunNext)
        }
        'TEXT' {
            $err = Confirm-FujiInputTarget -Run $Run
            if ($err) { return $err }
            return (Invoke-FujiPaste -Run $Run -Text $val -What (Get-FujiText 'run.whatText'))
        }
        'CSV' {
            $col = Get-FujiInt -Text $val -Default 0
            $row = Get-FujiRunCurrentRow $Run
            $data = [string[]]@($row.Data)
            if ($row.No -gt 0 -and ($col -lt 1 -or $col -gt $data.Length)) { Write-FujiRunLog $Run (Get-FujiText 'run.csvMissingCol' $col $data.Length) 'warn' }
            $cell = ''
            if ($col -ge 1 -and $col -le $data.Length) { $cell = $data[$col - 1] }
            $err = Confirm-FujiInputTarget -Run $Run
            if ($err) { return $err }
            return (Invoke-FujiPaste -Run $Run -Text $cell -What (Get-FujiText 'run.whatCsv' $col))
        }
        'COPY' {
            $err = Confirm-FujiInputTarget -Run $Run
            if ($err) { return $err }
            $name = $val.Trim()
            # read as soon as the app has put the text there: a fixed wait read too late on a city hall
            # PC (SecureBrowser II: another program held the clipboard open from about 400 ms on,
            # 7 of 20 copies empty; 0 of 20 when read at about 60 ms). Nothing selected: empty after the limit.
            # After a pause the user may have copied something: the copy is made again.
            do {
                [void](& $Run.Io.SetClipboard '')
                $seq = & $Run.Io.ClipboardSeq
                & $Run.Io.SendKeys '^c'
                $resumed = $false
                for ($waited = 0; $waited -lt $script:FujiRunLimits.CopyWaitMaxMs -and -not (& $Run.Io.ClipboardReady $seq); $waited += $script:FujiRunLimits.CopyPollMs) {
                    $resumed = Invoke-FujiRunWait -Run $Run -Ms $script:FujiRunLimits.CopyPollMs
                    if ($resumed -eq $true) { Resume-FujiRunTarget -Run $Run; break }
                }
            } while ($resumed -eq $true)
            $text = ([string](& $Run.Io.GetClipboard)) -replace '(\r\n|\n|\r)+$', ''
            $Run.Vars[$name] = $text
            Add-FujiResultValue -Run $Run -Name $name -Value $text
            if ($text -eq '') { Write-FujiRunLog $Run (Get-FujiText 'run.copyEmpty' $name) 'warn' } else { Write-FujiRunLog $Run (Get-FujiText 'run.copied' $name (Format-FujiShort $text 40)) }
            return (Get-FujiRunNext)
        }
        'WAIT' {
            $ms = [Math]::Max(0, (Get-FujiInt -Text $val -Default 0))
            Write-FujiRunLog $Run (Get-FujiText 'run.wait' $ms)
            return (Get-FujiRunNext $ms)
        }
        'WAIT_FOR' { return (Invoke-FujiWaitFor -Run $Run -Settings $p) }
        'WINDOW_CHECK' { return (Invoke-FujiWindowCheck -Run $Run -Settings $p) }
        'CONFIRM' { return (Invoke-FujiConfirm -Run $Run -Message $val) }
        'SWITCH' {
            if (-not (Invoke-FujiActivate -Run $Run -Title $val)) { return (Get-FujiRunError (Get-FujiText 'run.switchNotFound' $val)) }
            $Run.ActiveTitle = $val
            Write-FujiRunLog $Run (Get-FujiText 'run.switched' $val)
            return (Get-FujiRunNext)
        }
        'RUN' {
            if ($unsafe.Count -gt 0) {
                $whyKey = 'run.runUnsafe'
                if ([object]::ReferenceEquals($unsafePattern, $script:FujiPowerShellUnsafe)) { $whyKey = 'run.runUnsafePs' }
                if ($climbs) { $whyKey = 'run.runClimbs' }
                if ($keys) { $whyKey = 'run.runSendKeys' }
                $why = Get-FujiText $whyKey ($unsafe -join ([string][char]0x3001))
                if ($reparse) { $why = (Get-FujiText 'validate.runArgShell') + ' ' + $unsafe[0] }
                Write-FujiRunLog $Run ([string][char]0x26A0 + ' ' + $why) 'error'
                Add-FujiErrorRow -Run $Run -Reason $why
                Set-FujiRowResult -Run $Run -Status (Get-FujiText 'run.resultSkip') -Note $why
                return @{ Action = 'skipRow' }
            }
            try {
                $note = & $Run.Io.Start $val $handed
            } catch [System.OperationCanceledException] {
                throw
            } catch {
                return (Get-FujiRunError (Get-FujiText 'run.startFailed' $shown $_.Exception.Message))
            }
            Write-FujiRunLog $Run ((Get-FujiText 'run.started' $shown) + [string]$note)
            return (Get-FujiRunNext)
        }
        'CLICK_NAME' {
            $err = Confirm-FujiInputTarget -Run $Run
            if ($err) { return $err }
            Write-FujiRunLog $Run (Get-FujiText 'run.clickNameSearch' $val)
            try { $note = & $Run.Io.ClickName $val $Run.ActiveTitle } catch [System.OperationCanceledException] { throw } catch { return (Get-FujiRunError (Get-FujiText 'run.clickNameFailed' $_.Exception.Message)) }
            Write-FujiRunLog $Run (Get-FujiText 'run.clickName' $val $note)
            return (Get-FujiRunNext)
        }
        'CLICK_POS' {
            $x = Get-FujiInt -Text $p['x'] -Default 0
            $y = Get-FujiInt -Text $p['y'] -Default 0
            $err = Confirm-FujiInputTarget -Run $Run
            if ($err) { return $err }
            try { & $Run.Io.ClickAt $x $y $p['kind'] } catch [System.OperationCanceledException] { throw } catch { return (Get-FujiRunError (Get-FujiText 'run.clickPosFailed' $_.Exception.Message)) }
            Write-FujiRunLog $Run (Get-FujiText 'run.clickPos' $x $y)
            return (Get-FujiRunNext)
        }
        'CLICK_IMG' { return (Invoke-FujiClickImage -Run $Run -Settings $p) }
        { $_ -in @('CLICK_TEXT', 'READ_TEXT') } { return (Invoke-FujiOcrStep -Run $Run -Cmd $cmd -Settings $p) }
        'SCREENSHOT' { return (Invoke-FujiScreenshot -Run $Run -Settings $p) }
        'MAIL' { return (Invoke-FujiMail -Run $Run -Settings $p) }
        { $_ -in @('EXCEL_READ', 'EXCEL_WRITE') } { return (Invoke-FujiExcel -Run $Run -Cmd $cmd -Settings $p) }
        'FILE_OP' { return (Invoke-FujiFileOp -Run $Run -Settings $p) }
        'LOOP_START' { return (Invoke-FujiLoopStart -Run $Run -Settings $p) }
        'LOOP_END' {
            if ($Run.LoopStack.Count -gt 0) {
                $f = $Run.LoopStack[$Run.LoopStack.Count - 1]
                # the next step is LOOP_START, which decides whether to go round again
                if ($f.End -eq $Run.StepIndex) { $Run.StepIndex = $f.Start - 1 }
            }
            return (Get-FujiRunNext 0)
        }
        { $_ -in @('BREAK', 'CONTINUE') } {
            if ($Run.LoopStack.Count -eq 0) {
                Write-FujiRunLog $Run (Get-FujiText 'run.outsideLoop' $def['title']) 'warn'
                return (Get-FujiRunNext 0)
            }
            $f = $Run.LoopStack[$Run.LoopStack.Count - 1]
            if ($cmd -eq 'BREAK') {
                $Run.LoopStack.RemoveAt($Run.LoopStack.Count - 1)
                Write-FujiRunLog $Run (Get-FujiText 'run.break')
                $Run.StepIndex = $f.End
            } else {
                Write-FujiRunLog $Run (Get-FujiText 'run.continue')
                $Run.StepIndex = $f.End - 1
            }
            return (Get-FujiRunNext 0)
        }
        'IF_START' {
            try { $ok = Test-FujiRunCondition -Run $Run -Settings $p } catch [System.OperationCanceledException] { throw } catch { return (Get-FujiRunError (Get-FujiText 'run.ifFailed' $_.Exception.Message)) }
            $answer = Get-FujiText 'run.no'
            if ($ok) { $answer = Get-FujiText 'run.yes' }
            Write-FujiRunLog $Run (Get-FujiText 'run.ifResult' (Get-FujiConditionText $p) $answer)
            if (-not $ok) {
                $else = Find-FujiBlockMiddle -Steps $Run.Steps -StartIndex $Run.StepIndex -Cmd 'ELSE'
                if ($else -ge 0) { $Run.StepIndex = $else } else { $Run.StepIndex = Find-FujiBlockEnd -Steps $Run.Steps -StartIndex $Run.StepIndex }
            }
            return (Get-FujiRunNext 0)
        }
        { $_ -in @('ELSE', 'CATCH') } {
            # reached by finishing the previous section: skip to the end of the block
            $owner = Find-FujiBlockOwner -Steps $Run.Steps -Index $Run.StepIndex
            $end = -1
            if ($owner -ge 0) { $end = Find-FujiBlockEnd -Steps $Run.Steps -StartIndex $owner }
            if ($cmd -eq 'CATCH') {
                $keep = New-Object -TypeName 'System.Collections.Generic.List[object]'
                foreach ($f in $Run.TryStack) { if ($f.Start -ne $owner) { $keep.Add($f) } }
                $Run.TryStack = $keep
            }
            if ($end -ge 0) { $Run.StepIndex = $end }
            return (Get-FujiRunNext 0)
        }
        'TRY_START' {
            $Run.TryStack.Add(@{ Start = $Run.StepIndex; End = (Find-FujiBlockEnd -Steps $Run.Steps -StartIndex $Run.StepIndex); CatchIndex = (Find-FujiBlockMiddle -Steps $Run.Steps -StartIndex $Run.StepIndex -Cmd 'CATCH') })
            return (Get-FujiRunNext 0)
        }
        'TRY_END' {
            $keep = New-Object -TypeName 'System.Collections.Generic.List[object]'
            foreach ($f in $Run.TryStack) { if ($f.End -ne $Run.StepIndex) { $keep.Add($f) } }
            $Run.TryStack = $keep
            return (Get-FujiRunNext 0)
        }
        'RETRY_START' {
            $keep = New-Object -TypeName 'System.Collections.Generic.List[object]'
            foreach ($f in $Run.TryStack) { if ($f.Start -ne $Run.StepIndex) { $keep.Add($f) } }
            $keep.Add(@{ Kind = 'RETRY'; Start = $Run.StepIndex; End = (Find-FujiBlockEnd -Steps $Run.Steps -StartIndex $Run.StepIndex); CatchIndex = -1
                    Attempt = 0; Times = [Math]::Max(1, (Get-FujiInt -Text $p['times'] -Default 3)); Wait = [Math]::Max(0, (Get-FujiInt -Text $p['wait'] -Default 2000)) })
            $Run.TryStack = $keep
            $Run.Vars[(Get-FujiText 'data.retryVar')] = '0'
            return (Get-FujiRunNext 0)
        }
        'RETRY_END' {
            $keep = New-Object -TypeName 'System.Collections.Generic.List[object]'
            foreach ($f in $Run.TryStack) {
                if ($f.End -eq $Run.StepIndex) {
                    if ($f.ContainsKey('Attempt') -and $f.Attempt -gt 0) { Write-FujiRunLog $Run (Get-FujiText 'run.retryDone' $f.Attempt) 'ok' }
                } else {
                    $keep.Add($f)
                }
            }
            $Run.TryStack = $keep
            return (Get-FujiRunNext 0)
        }
        'FIELD_SET' { return (Invoke-FujiFieldSet -Run $Run -Settings $p) }
        'FIELD_GET' { return (Invoke-FujiFieldGet -Run $Run -Settings $p) }
        'TABLE_READ' { return (Invoke-FujiTableRead -Run $Run -Settings $p) }
        'SECRET' { return (Invoke-FujiSecret -Run $Run -Settings $p) }
        'SET_VAR' {
            $value = Expand-FujiRunText -Run $Run -Text $p['value']
            if ($p['mode'] -eq 'CALC') {
                try { $value = Invoke-FujiCalc -Expression $value } catch [System.OperationCanceledException] { throw } catch { return (Get-FujiRunError (Get-FujiText 'run.calcFailed' $value $_.Exception.Message)) }
            }
            $Run.Vars[$p['name'].Trim()] = $value
            Write-FujiRunLog $Run (Get-FujiText 'run.setVar' $p['name'] (Format-FujiShort $value 40))
            & $Run.Io.Watch
            return (Get-FujiRunNext 0)
        }
        'STR_OP' {
            try {
                $result = Invoke-FujiStringOp -Op $p['op'] -Text (Expand-FujiRunText -Run $Run -Text $p['src']) -A (Expand-FujiRunText -Run $Run -Text $p['a']) -B (Expand-FujiRunText -Run $Run -Text $p['b'])
            } catch [System.OperationCanceledException] {
                throw
            } catch {
                return (Get-FujiRunError (Get-FujiText 'run.strOpFailed' (Get-FujiStrOpName $p['op']) $_.Exception.Message))
            }
            $Run.Vars[$p['name'].Trim()] = [string]$result
            Write-FujiRunLog $Run (Get-FujiText 'run.strOp' $p['name'] (Format-FujiShort ([string]$result) 40))
            & $Run.Io.Watch
            return (Get-FujiRunNext 0)
        }
        'ASK' { return (Invoke-FujiAsk -Run $Run -Settings $p) }
        'AI_CHOOSE' { return (Invoke-FujiAiChoose -Run $Run -Settings $p) }
        'AI_EXTRACT' { return (Invoke-FujiAiExtract -Run $Run -Settings $p) }
        'RECORD' {
            $value = Expand-FujiRunText -Run $Run -Text $p['value']
            Add-FujiResultValue -Run $Run -Name $p['name'].Trim() -Value $value
            Write-FujiRunLog $Run (Get-FujiText 'run.record' $p['name'] (Format-FujiShort $value 40))
            return (Get-FujiRunNext 0)
        }
        'CALL_MACRO' { return (Invoke-FujiCallMacro -Run $Run -Settings $p) }
        'RETURN' {
            $Run.StepIndex = $Run.Steps.Count - 1   # the runner then reaches the end of this macro
            Write-FujiRunLog $Run (Get-FujiText 'run.return')
            return (Get-FujiRunNext 0)
        }
    }
    Write-FujiRunLog $Run (Get-FujiText 'run.unknownCommand' $cmd) 'warn'
    return (Get-FujiRunNext 0)
}

# ----------------------------------------------------------------- commands with more to do
function Test-FujiRunCondition {
    param([hashtable]$Run, [System.Collections.IDictionary]$Settings)
    $left = Expand-FujiRunText -Run $Run -Text $Settings['left']
    $right = Expand-FujiRunText -Run $Run -Text $Settings['right']
    return [bool](Test-FujiCondition -Op ([string]$Settings['op']) -Left $left -Right $right -Context (Get-FujiRunContext $Run))
}

function Invoke-FujiWaitFor {
    param([hashtable]$Run, [System.Collections.IDictionary]$Settings)
    $title = Expand-FujiRunText -Run $Run -Text $Settings['title']
    $key = [string]$Settings['key']
    $timeout = [Math]::Max(1, (Get-FujiInt -Text $Settings['timeout'] -Default 30))
    if (-not $title) { return (Get-FujiRunError (Get-FujiText 'run.waitForEmpty')) }
    Write-FujiRunLog $Run (Get-FujiText 'run.waitFor' $title $timeout)
    for ($count = 0; ; $count++) {
        if (& $Run.Io.Activate $title) {
            Assert-FujiInputReaches -Run $Run -Title $title
            Write-FujiRunLog $Run (Get-FujiText 'run.appeared' $title) 'ok'
            if ($key) {
                Wait-FujiRun -Run $Run -Ms 300
                & $Run.Io.SendKeys (ConvertTo-FujiSendKey $key)
                Write-FujiRunLog $Run (Get-FujiText 'run.pressed' $key)
            }
            return (Get-FujiRunNext)
        }
        if ($count + 1 -ge $timeout) { return (Get-FujiRunError (Get-FujiText 'run.timeout' $title $timeout)) }
        Update-FujiRunProgress -Run $Run -Extra (Get-FujiText 'run.waitCount' ($count + 1) $timeout)
        Wait-FujiRun -Run $Run -Ms 1000
    }
}

function Invoke-FujiWindowCheck {
    param([hashtable]$Run, [System.Collections.IDictionary]$Settings)
    $title = Expand-FujiRunText -Run $Run -Text $Settings['title']
    $key = [string]$Settings['key']
    $found = $false
    if ($title) { $found = [bool](& $Run.Io.Activate $title) }
    if (-not $found) {
        Write-FujiRunLog $Run (Get-FujiText 'run.checkNone' $title)
        return (Get-FujiRunNext 0)
    }
    Write-FujiRunLog $Run (Get-FujiText 'run.checkFound' $title) 'warn'
    if ($key) { Assert-FujiInputReaches -Run $Run -Title $title }
    Wait-FujiRun -Run $Run -Ms 300
    if ($key) {
        & $Run.Io.SendKeys (ConvertTo-FujiSendKey $key)
        Write-FujiRunLog $Run (Get-FujiText 'run.pressed' $key)
    }
    switch (Get-FujiCheckMode $Settings['mode']) {
        'CONTINUE' {
            Write-FujiRunLog $Run (Get-FujiText 'run.checkContinue')
            Wait-FujiRun -Run $Run -Ms 500
            return (Get-FujiRunNext)
        }
        'SKIP' {
            Add-FujiErrorRow -Run $Run -Reason (Get-FujiText 'run.checkSkipReason' $title)
            Set-FujiRowResult -Run $Run -Status (Get-FujiText 'run.resultSkip') -Note (Get-FujiText 'run.checkSkipNote' $title)
            Write-FujiRunLog $Run (Get-FujiText 'run.checkSkip') 'warn'
            Wait-FujiRun -Run $Run -Ms 500
            return @{ Action = 'skipRow' }
        }
    }
    return (Get-FujiRunError -Message (Get-FujiText 'run.checkStop' $title) -RecordRow $true -Uncatchable $true)
}

# Human-in-the-loop: the operator continues, skips the row or stops
function Invoke-FujiConfirm {
    param([hashtable]$Run, [string]$Message)
    Update-FujiRunProgress -Run $Run -Extra (Get-FujiText 'run.confirmWait')
    Write-FujiRunLog $Run (Get-FujiText 'run.confirmLog') 'warn'
    $caption = Get-FujiText 'run.confirmTitle' (Get-FujiRunRowCaption (Get-FujiRunCurrentRow $Run))
    $choice = Invoke-FujiRunAttended -Run $Run -Call { & $Run.Io.Confirm $caption $Message }
    if ($choice -eq 'continue') {
        Write-FujiRunLog $Run (Get-FujiText 'run.confirmOk') 'run'
        return (Restore-FujiRunTarget -Run $Run -FailKey 'run.backFailed')
    }
    if ($choice -eq 'skip') {
        Set-FujiRowResult -Run $Run -Status (Get-FujiText 'run.resultSkip') -Note (Get-FujiText 'run.confirmSkipNote')
        Write-FujiRunLog $Run (Get-FujiText 'run.confirmSkip') 'warn'
        return @{ Action = 'skipRow' }
    }
    throw (New-FujiStopException (Get-FujiText 'run.confirmStop'))
}

function Invoke-FujiAsk {
    param([hashtable]$Run, [System.Collections.IDictionary]$Settings)
    $name = $Settings['name'].Trim()
    $message = Expand-FujiRunText -Run $Run -Text $Settings['message']
    $initial = Expand-FujiRunText -Run $Run -Text $Settings['defaultValue']
    Update-FujiRunProgress -Run $Run -Extra (Get-FujiText 'run.askWait')
    Write-FujiRunLog $Run (Get-FujiText 'run.askLog' $name) 'warn'
    $caption = Get-FujiText 'run.askTitle' (Get-FujiRunRowCaption (Get-FujiRunCurrentRow $Run))
    $answer = Invoke-FujiRunAttended -Run $Run -Call { & $Run.Io.Ask $caption $message $initial }
    if ($answer.Choice -eq 'continue') {
        $Run.Vars[$name] = [string]$answer.Value
        Write-FujiRunLog $Run (Get-FujiText 'run.asked' $name (Format-FujiShort ([string]$answer.Value) 40))
        & $Run.Io.Watch
        return (Restore-FujiRunTarget -Run $Run -FailKey 'run.askBackFailed')
    }
    if ($answer.Choice -eq 'skip') {
        Set-FujiRowResult -Run $Run -Status (Get-FujiText 'run.resultSkip') -Note (Get-FujiText 'run.askSkipNote')
        return @{ Action = 'skipRow' }
    }
    throw (New-FujiStopException (Get-FujiText 'run.askStop'))
}

# ----------------------------------------------------------------- AI commands
# One line for the review list (Io.AiReview): where in the run, what was read, what the AI said
# -Checked: a person picked the answer in the run, so the line is written as checked and used already
function Add-FujiRunAiReview {
    param([hashtable]$Run, [string]$Cmd, [string]$Name, [string]$Source, [string]$Answer, [string]$P, [string]$Probs, [string]$Reason, [string]$Kind = '', [string]$Key = '', [string]$Hash = '', [switch]$Checked)
    $row = Get-FujiRunCurrentRow $Run
    $rowNo = ''
    $print = ''
    if ($row.No -gt 0) { $rowNo = [string]$row.No; $print = Get-FujiAiRowPrint -Data ([string[]]$row.Data) -Header $Run.Header }
    $time = (& $Run.Io.Now).ToString('yyyy-MM-dd HH:mm:ss')
    $mark = ''
    if ($Checked) { $mark = $time }
    try {
        & $Run.Io.AiReview ([ordered]@{ time = $time; macro = [string]$Run.Macro.name; step = [string]($Run.StepIndex + 1); row = $rowNo
                command = $Cmd; name = $Name; source = $Source; answer = $Answer; p = $P; probs = $Probs; reason = $Reason
                kind = $Kind; macroId = (Get-FujiRunMacroId $Run); key = $Key; hash = $Hash; done = $mark; rerun = $mark; runMacro = [string]$Run.Macro.id; rowPrint = $print })
    } catch [System.OperationCanceledException] {
        throw
    } catch {
        # the list is only a help for checking later: a run that is told to go on does not stop for it
        Write-FujiRunLog $Run (Get-FujiText 'run.aiReviewFailed' $_.Exception.Message) 'warn'
        return
    }
    if (-not $Checked) { Write-FujiRunLog $Run (Get-FujiText 'run.aiReview' $Name $Reason) 'warn' }
}

# What the AI cost in this run, for the line at the end of the run (how often asked, tokens, time)
function Add-FujiRunAiCount {
    param([hashtable]$Run, [int]$Asked = 0, [int]$Recalled = 0, [int]$Tokens = 0, [long]$Ms = 0)
    if (-not $Run.Contains('Ai')) { $Run['Ai'] = @{ Asked = 0; Recalled = 0; Tokens = 0; Max = 0; Ms = [long]0 } }
    $Run.Ai.Asked += $Asked
    $Run.Ai.Recalled += $Recalled
    $Run.Ai.Tokens += $Tokens
    $Run.Ai.Max = [Math]::Max($Run.Ai.Max, $Tokens)
    $Run.Ai.Ms += $Ms
}

# The macro the run is in now (a called macro while inside CALL_MACRO)
function Get-FujiRunMacroId {
    param([hashtable]$Run)
    if ($Run.CallStack.Count -gt 0) { return [string]$Run.CallStack[$Run.CallStack.Count - 1].Id }
    return [string]$Run.Macro.id
}

# Sends a request; returns @{ Response; Ms; Tokens } or @{ Error = step result }
function Invoke-FujiRunAiChat {
    param([hashtable]$Run, [System.Collections.IDictionary]$Body)
    if ($Body['Truncated']) { Write-FujiRunLog $Run (Get-FujiText 'run.aiCut') 'warn' }
    $Body.Remove('Truncated')
    $Body.Remove('ExamplesUsed')
    $sw = [System.Diagnostics.Stopwatch]::StartNew()
    try {
        $r = & $Run.Io.AiChat $Body
    } catch [System.OperationCanceledException] {
        throw
    } catch {
        return @{ Error = (Get-FujiRunError (Get-FujiText 'run.aiFailed' $_.Exception.Message)) }
    }
    $ms = [long]$sw.ElapsedMilliseconds
    $tokens = Get-FujiAiTokenCount -Response $r
    Add-FujiRunAiCount -Run $Run -Asked 1 -Tokens $tokens -Ms $ms
    # the first AI step may have shown a window (choose the folder, copy): the input goes back to the target
    if (& $Run.Io.AiTookFocus) {
        $back = Restore-FujiRunTarget -Run $Run -FailKey 'run.askBackFailed'
        if ($back.Action -eq 'error') { return @{ Error = $back } }
    }
    return @{ Response = $r; Ms = $ms; Tokens = $tokens }
}

function Format-FujiAiProbability {
    param([double]$P)
    return $P.ToString('0.00', [System.Globalization.CultureInfo]::InvariantCulture)
}

function Invoke-FujiAiChoose {
    param([hashtable]$Run, [System.Collections.IDictionary]$Settings)
    $name = $Settings['name'].Trim()
    $unknown = [string]$Settings['unknown']
    $src = Expand-FujiRunText -Run $Run -Text $Settings['src']
    $options = Read-FujiAiOption -Text $Settings['options']
    $threshold = 0.5
    [void][double]::TryParse(([string]$Settings['threshold']).Trim(), [System.Globalization.NumberStyles]::Float, [System.Globalization.CultureInfo]::InvariantCulture, [ref]$threshold)
    $probName = $name + (Get-FujiText 'run.aiProbSuffix')
    $key = Get-FujiAiStepKey -Cmd 'AI_CHOOSE' -MacroId (Get-FujiRunMacroId $Run) -Settings $Settings
    $hash = Get-FujiAiTextHash -Text $src
    if ($src.Trim() -eq '') {
        $Run.Vars[$name] = $unknown
        $Run.Vars[$probName] = (Format-FujiAiProbability 0)
        Add-FujiRunAiReview -Run $Run -Cmd 'AI_CHOOSE' -Name $name -Source $src -Answer '' -P '' -Probs '' -Reason (Get-FujiText 'run.aiReasonEmpty') -Kind 'empty' -Key $key -Hash $hash
        & $Run.Io.Watch
        return (Get-FujiRunNext 0)
    }
    # a person checked this text before: that answer, without asking the AI (if it is still an option)
    $remembered = & $Run.Io.AiRecall $key $hash
    if ($remembered -is [string] -and @($options | ForEach-Object { $_.Value }) -contains $remembered) {
        $Run.Vars[$name] = $remembered
        $Run.Vars[$probName] = (Format-FujiAiProbability 1)
        Write-FujiRunLog $Run (Get-FujiText 'run.aiRecalled' $name (Format-FujiShort $remembered 40))
        Add-FujiRunAiCount -Run $Run -Recalled 1
        & $Run.Io.Watch
        return (Get-FujiRunNext 0)
    }
    $examples = & $Run.Io.AiExamples $key $src
    $body = New-FujiAiChooseBody -Question (Expand-FujiRunText -Run $Run -Text $Settings['question']) -Options $options -Source $src -Examples $examples
    if ($body['ExamplesUsed'] -gt 0) { Write-FujiRunLog $Run (Get-FujiText 'run.aiExamplesUsed' $body['ExamplesUsed']) }
    $sent = Invoke-FujiRunAiChat -Run $Run -Body $body
    if ($sent.Contains('Error')) { return $sent.Error }
    $c = Read-FujiAiChoice -Response $sent.Response -Options $options
    $pText = Format-FujiAiProbability $c.P
    $probs = (@($c.Probs.Keys | ForEach-Object { $_ + '=' + (Format-FujiAiProbability $c.Probs[$_]) }) -join ';')
    $answered = $c.Covered -ge 0.5 -and $c.Value -ne ''
    $picked = $false
    $value = $c.Value
    if (-not $answered -or ($c.P -lt $threshold -and $Settings['low'] -ne 'USE')) {
        $reason = Get-FujiText 'run.aiReasonLow'
        if (-not $answered) { $reason = Get-FujiText 'run.aiReasonNoLetter' }
        $low = [string]$Settings['low']
        if (-not $answered -and $low -eq 'USE') { $low = 'REVIEW' }
        switch ($low) {
            'ASK' {
                $picks = @(foreach ($o in $options) { @{ Value = $o.Value; P = $c.Probs[$o.Value] } })
                $message = (Expand-FujiRunText -Run $Run -Text $Settings['question']) + "`n`n" + (Format-FujiShort $src 500)
                $caption = Get-FujiText 'run.aiPickTitle' (Get-FujiRunRowCaption (Get-FujiRunCurrentRow $Run))
                Update-FujiRunProgress -Run $Run -Extra (Get-FujiText 'run.aiPickWait')
                $answer = Invoke-FujiRunAttended -Run $Run -Call { & $Run.Io.AiPick $caption $message $picks $c.Value }
                if ($answer.Choice -ne 'continue') { throw (New-FujiStopException (Get-FujiText 'run.aiPickStop')) }
                $value = [string]$answer.Value
                $picked = $true
                # what the person picked is kept as an answer checked in the review: the same text is not asked again
                try {
                    & $Run.Io.AiRemember $key $hash $value $src
                    Write-FujiRunLog $Run (Get-FujiText 'run.aiPicked' $name (Format-FujiShort $value 40))
                } catch [System.OperationCanceledException] {
                    throw
                } catch {
                    Write-FujiRunLog $Run (Get-FujiText 'run.aiRememberFailed' $_.Exception.Message) 'warn'
                }
                Add-FujiRunAiReview -Run $Run -Cmd 'AI_CHOOSE' -Name $name -Source $src -Answer $c.Value -P $pText -Probs $probs -Reason (Get-FujiText 'run.aiReasonAsked') -Kind 'asked' -Key $key -Hash $hash -Checked
            }
            'STOP' { return (Get-FujiRunError (Get-FujiText 'run.aiLowStop' $c.Value $pText)) }
            default {
                $kind = 'low'
                if (-not $answered) { $kind = 'noLetter' }
                Add-FujiRunAiReview -Run $Run -Cmd 'AI_CHOOSE' -Name $name -Source $src -Answer $c.Value -P $pText -Probs $probs -Reason $reason -Kind $kind -Key $key -Hash $hash
                $value = $unknown
            }
        }
    } elseif ($c.P -ge $threshold -and (& $Run.Io.AiSpot)) {
        # a sure answer is used; a few are also put on the list so a person sees how often the AI is right
        Add-FujiRunAiReview -Run $Run -Cmd 'AI_CHOOSE' -Name $name -Source $src -Answer $c.Value -P $pText -Probs $probs -Reason (Get-FujiText 'run.aiReasonSpot') -Kind 'spot' -Key $key -Hash $hash
    }
    $Run.Vars[$name] = $value
    $Run.Vars[$probName] = $pText
    Write-FujiRunLog $Run (Get-FujiText 'run.aiChoose' $name (Format-FujiShort $value 40) $pText $sent.Ms $sent.Tokens)
    & $Run.Io.Watch
    # after the pick window the input goes back to the target window (as ASK)
    if ($picked) { return (Restore-FujiRunTarget -Run $Run -FailKey 'run.askBackFailed') }
    return (Get-FujiRunNext 0)
}

function Invoke-FujiAiExtract {
    param([hashtable]$Run, [System.Collections.IDictionary]$Settings)
    $items = Read-FujiAiItem -Text $Settings['items']
    $src = Expand-FujiRunText -Run $Run -Text $Settings['src']
    if ($src.Trim() -eq '') {
        foreach ($it in $items) { $Run.Vars[$it.Name] = '' }
        Write-FujiRunLog $Run (Get-FujiText 'run.aiExtract' $items.Count 0 0 0) 'warn'
        & $Run.Io.Watch
        return (Get-FujiRunNext 0)
    }
    $key = Get-FujiAiStepKey -Cmd 'AI_EXTRACT' -MacroId (Get-FujiRunMacroId $Run) -Settings $Settings
    $hash = Get-FujiAiTextHash -Text $src
    $remembered = & $Run.Io.AiRecall $key $hash
    if ($remembered -isnot [System.Collections.IDictionary]) { $remembered = [ordered]@{} }
    # every item checked by a person: no AI needed; some checked: the AI fills the others
    $all = $items.Count -gt 0
    foreach ($it in $items) { if (-not $remembered.Contains($it.Name)) { $all = $false } }
    if ($all) {
        foreach ($it in $items) { $Run.Vars[$it.Name] = [string]$remembered[$it.Name] }
        Write-FujiRunLog $Run (Get-FujiText 'run.aiRecalledExtract' ((@($items | ForEach-Object { $_.Name })) -join ', '))
        Add-FujiRunAiCount -Run $Run -Recalled 1
        & $Run.Io.Watch
        return (Get-FujiRunNext 0)
    }
    $body = New-FujiAiExtractBody -Items $items -Note (Expand-FujiRunText -Run $Run -Text $Settings['note']) -Source $src
    $sent = Invoke-FujiRunAiChat -Run $Run -Body $body
    if ($sent.Contains('Error')) { return $sent.Error }
    $answer = $null
    try { $answer = ConvertFrom-FujiJson -Json ([string]$sent.Response.choices[0].message.content) } catch { $answer = $null }
    if ($answer -isnot [System.Collections.IDictionary]) { return (Get-FujiRunError (Get-FujiText 'run.aiBadAnswer')) }
    $filled = 0
    foreach ($it in $items) {
        if ($remembered.Contains($it.Name)) {
            $Run.Vars[$it.Name] = [string]$remembered[$it.Name]
            if ($Run.Vars[$it.Name] -ne '') { $filled++ }
            continue
        }
        $v = ''
        if ($answer.Contains($it.Name) -and $null -ne $answer[$it.Name]) { $v = ([string]$answer[$it.Name]).Trim() }
        if ($v -ne '' -and $Settings['strict'] -ne 'OFF' -and -not (Test-FujiAiInSource -Value $v -Source $src)) {
            Add-FujiRunAiReview -Run $Run -Cmd 'AI_EXTRACT' -Name $it.Name -Source $src -Answer $v -P '' -Probs '' -Reason (Get-FujiText 'run.aiReasonNotInSource') -Kind 'notInSource' -Key $key -Hash $hash
            $v = ''
        }
        if ($v -ne '') { $filled++ }
        $Run.Vars[$it.Name] = $v
    }
    Write-FujiRunLog $Run (Get-FujiText 'run.aiExtract' $items.Count $filled $sent.Ms $sent.Tokens)
    & $Run.Io.Watch
    return (Get-FujiRunNext 0)
}

function Invoke-FujiLoopStart {
    param([hashtable]$Run, [System.Collections.IDictionary]$Settings)
    $frame = $null
    if ($Run.LoopStack.Count -gt 0 -and $Run.LoopStack[$Run.LoopStack.Count - 1].Start -eq $Run.StepIndex) { $frame = $Run.LoopStack[$Run.LoopStack.Count - 1] }
    if ($null -eq $frame) {
        $end = Find-FujiBlockEnd -Steps $Run.Steps -StartIndex $Run.StepIndex
        if ($end -lt 0) { return (Get-FujiRunError (Get-FujiText 'run.loopNoEnd')) }
        $counter = $Settings['counter'].Trim()
        if (-not $counter) { $counter = [string](Get-FujiCommandDef 'LOOP_START')['parseDefaults']['counter'] }
        $frame = @{ Start = $Run.StepIndex; End = $end; Iter = 0; Count = -1; Max = (Get-FujiInt -Text $Settings['max'] -Default 1000); Counter = $counter }
        if ($Settings['mode'] -eq 'COUNT') {
            $countText = (ConvertTo-FujiHalfWidthDigit -Text (Expand-FujiRunText -Run $Run -Text $Settings['count'])).Trim()
            if ($countText -notmatch '^[0-9]+$') { return (Get-FujiRunError (Get-FujiText 'run.loopCountBad' $countText)) }
            $frame.Count = [int]$countText
        }
        $Run.LoopStack.Add($frame)
    }
    try {
        if ($Settings['mode'] -eq 'COUNT') { $go = $frame.Iter -lt $frame.Count } else { $go = Test-FujiRunCondition -Run $Run -Settings $Settings }
    } catch [System.OperationCanceledException] {
        throw
    } catch {
        return (Get-FujiRunError (Get-FujiText 'run.loopCondFailed' $_.Exception.Message))
    }
    if ($go -and $frame.Iter -ge $frame.Max) { return (Get-FujiRunError (Get-FujiText 'run.loopMax' $frame.Max)) }
    if ($go) {
        $frame.Iter++
        $Run.Vars[$frame.Counter] = [string]$frame.Iter
        Write-FujiRunLog $Run (Get-FujiText 'run.loopIter' $frame.Iter)
        return (Get-FujiRunNext 0)
    }
    $Run.LoopStack.RemoveAt($Run.LoopStack.Count - 1)
    Write-FujiRunLog $Run (Get-FujiText 'run.loopDone' $frame.Iter)
    $Run.StepIndex = $frame.End
    return (Get-FujiRunNext 0)
}

function Invoke-FujiCallMacro {
    param([hashtable]$Run, [System.Collections.IDictionary]$Settings)
    $target = $null
    foreach ($m in $Run.Macros) { if ($Settings['id'] -and $m.id -eq $Settings['id']) { $target = $m; break } }
    if ($null -eq $target) { foreach ($m in $Run.Macros) { if ($Settings['name'] -and $m.name -eq $Settings['name']) { $target = $m; break } } }
    if ($null -eq $target) {
        $shown = [string]$Settings['name']
        if (-not $shown) { $shown = [string]$Settings['id'] }
        return (Get-FujiRunError (Get-FujiText 'run.callNotFound' $shown))
    }
    if ($Run.CallStack.Count -ge $script:FujiRunLimits.CallDepthMax) { return (Get-FujiRunError (Get-FujiText 'run.callDepth' $script:FujiRunLimits.CallDepthMax)) }
    if (-not (Test-FujiBlockBalanced -Steps $target.steps)) { return (Get-FujiRunError (Get-FujiText 'run.callUnbalanced' $target.name)) }
    $Run.CallStack.Add(@{ Steps = $Run.Steps; Index = $Run.StepIndex; LoopStack = $Run.LoopStack; TryStack = $Run.TryStack; Name = [string]$target.name; Id = [string]$target.id })
    $steps = New-Object -TypeName 'System.Collections.Generic.List[object]'
    foreach ($s in $target.steps) { $steps.Add((Copy-FujiStep -Step $s)) }
    $Run.Steps = $steps
    $Run.LoopStack = New-Object -TypeName 'System.Collections.Generic.List[object]'
    $Run.TryStack = New-Object -TypeName 'System.Collections.Generic.List[object]'
    Write-FujiRunLog $Run (Get-FujiText 'run.called' $target.name)
    $Run.StepIndex = -1
    return (Get-FujiRunNext 0)
}

function Invoke-FujiClickImage {
    param([hashtable]$Run, [System.Collections.IDictionary]$Settings)
    $path = [string]$Settings['path']
    if ($Run.ResolvePath) { $path = [string](& $Run.ResolvePath $path) }
    $threshold = Get-FujiThreshold $Settings['threshold']
    if ($path -eq '' -or -not (& $Run.Io.FileExists $path)) {
        $shown = $path
        if (-not $shown) { $shown = Get-FujiText 'run.imgNone' }
        return (Get-FujiRunError (Get-FujiText 'run.imgMissing' $shown))
    }
    $err = Confirm-FujiInputTarget -Run $Run
    if ($err) { return $err }
    Write-FujiRunLog $Run (Get-FujiText 'run.imgSearch' (Get-FujiFileName $path) ([Math]::Round($threshold * 100)))
    try { $r = & $Run.Io.ClickImage $path $threshold } catch [System.OperationCanceledException] { throw } catch { return (Get-FujiRunError (Get-FujiText 'run.imgFailed' $_.Exception.Message)) }
    Write-FujiRunLog $Run (Get-FujiText 'run.imgFound' ([Math]::Round([double]$r.Score * 100, 1)) $r.X $r.Y)
    return (Get-FujiRunNext)
}

function Invoke-FujiOcrStep {
    param([hashtable]$Run, [string]$Cmd, [System.Collections.IDictionary]$Settings)
    $isClick = $Cmd -eq 'CLICK_TEXT'
    $find = ''
    if ($isClick -or $Settings['area'] -eq 'WINDOW') {
        $err = Confirm-FujiInputTarget -Run $Run
        if ($err) { return $err }
    }
    $nth = 1
    if ($isClick) {
        $find = Expand-FujiRunText -Run $Run -Text $Settings['text']
        $nth = [Math]::Max(1, (Get-FujiInt -Text $Settings['nth'] -Default 1))
        Write-FujiRunLog $Run (Get-FujiText 'run.ocrFind' $find)
    } else {
        Write-FujiRunLog $Run (Get-FujiText 'run.ocrRead' (Get-FujiOcrAreaText $Settings))
    }
    try { $out = [string](& $Run.Io.Ocr $Settings $find $nth) } catch [System.OperationCanceledException] { throw } catch { return (Get-FujiRunError (Get-FujiText 'run.ocrFailed' $_.Exception.Message)) }
    if ($isClick) {
        Write-FujiRunLog $Run (Get-FujiText 'run.ocrClicked' $find $out)
    } else {
        $text = (($out -replace "`r`n", "`n") -replace "`n+$", '') -replace "`n", "`r`n"
        $Run.Vars[$Settings['name'].Trim()] = $text
        Write-FujiRunLog $Run (Get-FujiText 'run.ocrText' $Settings['name'] (Format-FujiShort $text 60))
        & $Run.Io.Watch
    }
    return (Get-FujiRunNext)
}

function Invoke-FujiScreenshot {
    param([hashtable]$Run, [System.Collections.IDictionary]$Settings)
    $full = $Settings['scope'] -eq 'FULL'
    if (-not $full) {
        $err = Confirm-FujiInputTarget -Run $Run
        if ($err) { return $err }
    }
    $now = & $Run.Io.Now
    $name = Get-FujiSafeFileName (Expand-FujiRunText -Run $Run -Text $Settings['name'])
    if (-not $name) { $name = 'screen' }
    $folder = Join-Path (Join-Path $Run.Directory $script:FujiEvidenceFolder) $now.ToString('yyyyMMdd')
    $path = Join-Path $folder ($name + '_' + $now.ToString('HHmmss') + '.png')
    try { $note = & $Run.Io.Screenshot $path $full } catch [System.OperationCanceledException] { throw } catch { return (Get-FujiRunError (Get-FujiText 'run.shotFailed' $_.Exception.Message)) }
    Write-FujiRunLog $Run (Get-FujiText 'run.shot' $note $path)
    Add-FujiResultValue -Run $Run -Name (Get-FujiText 'run.evidenceColumn') -Value $path
    return (Get-FujiRunNext)
}

# -StepText: as in Split-FujiPathList
function Split-FujiAddress {
    param([AllowEmptyString()][string]$Text, [switch]$StepText)
    $separator = '[;,\uFF1B\u3001\s]+'
    if ($StepText) { $separator += '(?![^{}]*\}\})' }
    return , @([regex]::Split([string]$Text, $separator) | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne '' })
}

# The addresses of a MAIL step, split before the values are inserted. A placeholder alone may be a list;
# a value within an address ("{{1}}@example.jp") adds no other one: no separator, no <...> or [SMTP:...].
# Of "name <address>" only the address is used: a name is never read as an address of its own.
$script:FujiAddressUnsafe = New-Object -TypeName System.Text.RegularExpressions.Regex -ArgumentList @('[;,\uFF1B\u3001\s<>()\[\]:"]', [System.Text.RegularExpressions.RegexOptions]::CultureInvariant)
function Get-FujiMailAddress {
    param([hashtable]$Run, [AllowNull()][AllowEmptyString()][string]$Text)
    $list = New-Object -TypeName 'System.Collections.Generic.List[string]'
    $unsafe = New-Object -TypeName 'System.Collections.Generic.List[string]'
    $blank = New-Object -TypeName 'System.Collections.Generic.List[string]'
    foreach ($part in [regex]::Split([string]$Text, '(?:[;,\uFF1B\u3001\r\n]|(?<=>)\s)(?![^{}]*\}\})')) {
        $named = [regex]::Match($part, '^(?:\{\{[^{}]+\}\}|[^<>@{}])*<([^<>]*)>\s*$')
        $entries = Split-FujiAddress $part -StepText
        if ($named.Success) {
            $entries = @($named.Groups[1].Value.Trim())
            if ((Expand-FujiRunText -Run $Run -Text $entries[0]).Trim() -eq '') {
                # a name without its address: the mail would go to the others only. No name either: nobody
                # ("{{name}}-sama <{{mail}}>": the inserted values say whether there is a name)
                $name = $part -replace '<[^<>]*>\s*$', ''
                $values = @($script:FujiPlaceholder.Matches($name) | ForEach-Object { $_.Value })
                if ($values.Count -gt 0) { $name = $values -join '' }
                if (((Expand-FujiRunText -Run $Run -Text $name) -replace '[\s"]', '') -ne '') { $blank.Add((Format-FujiShort (Expand-FujiRunText -Run $Run -Text $part).Trim() 60)) }
                continue
            }
        }
        foreach ($entry in $entries) {
            if (-not $named.Success -and $entry -match '^\{\{[^{}]+\}\}$') {
                foreach ($a in (Split-FujiAddress (Expand-FujiRunText -Run $Run -Text $entry))) { $list.Add($a) }
                continue
            }
            # spaces around the address are no separator; anything more than the step itself writes came from a value
            $address = (Expand-FujiRunText -Run $Run -Text $entry).Trim()
            if ($address -eq '') { continue }
            if (Test-FujiInsertedMark -Text $address -Written $entry -Pattern $script:FujiAddressUnsafe) { $unsafe.Add((Format-FujiShort $address 60)) } else { $list.Add($address) }
        }
    }
    return @{ List = $list.ToArray(); Unsafe = $unsafe.ToArray(); Blank = $blank.ToArray() }
}

# Whether the text with the values inserted holds more matches of the pattern than the step itself writes
function Test-FujiInsertedMark {
    param([AllowEmptyString()][string]$Text, [AllowEmptyString()][string]$Written, [System.Text.RegularExpressions.Regex]$Pattern)
    return ($Pattern.Matches($Text).Count -gt $Pattern.Matches($script:FujiPlaceholder.Replace($Written, 'x')).Count)
}

# A formula typed in EXCEL_WRITE, with the values inserted: @{ Text; Unsafe }. Within "..." a value stays text
# and within '...' a sheet name (its quotes are doubled); elsewhere it is a number, a cell or a name, so
# it changes neither what the formula calls nor how it is calculated.
# "={{$x}}" writes the formula the macro has put into the variable.
$script:FujiFormulaNumber = '^(?:[0-9]+(?:\.[0-9]*)?|\.[0-9]+)(?:[eE][+-]?[0-9]+)?%?$'
$script:FujiFormulaName = '^(?:(?:[\p{L}_][\p{L}\p{N}_.]*|\x27(?:[^\x27\[\]\\/:*?\r\n]|\x27\x27)+\x27)!)?[\p{L}_$][\p{L}\p{N}_.$]*(?::[\p{L}\p{N}_.$]+)?$'
function Get-FujiFormula {
    param([hashtable]$Run, [string]$Text)
    $unsafe = New-Object -TypeName 'System.Collections.Generic.List[string]'
    $only = [regex]::Match($Text, '^\s*=\s*(\{\{[^{}]+\}\})\s*$')
    if ($only.Success -and (Test-FujiVariablePlaceholder -Run $Run -Text $only.Groups[1].Value)) { return @{ Text = (Expand-FujiRunText -Run $Run -Text $Text); Unsafe = $unsafe.ToArray() } }
    $sb = New-Object -TypeName System.Text.StringBuilder
    $last = 0
    $quote = ''
    $depth = 0       # within [...]: a column of a table or a book
    $escaped = $false
    foreach ($m in $script:FujiPlaceholder.Matches($Text)) {
        $before = $Text.Substring($last, $m.Index - $last)
        [void]$sb.Append($before)
        foreach ($ch in $before.ToCharArray()) {
            $one = [string]$ch
            if ($depth -gt 0) {
                if ($escaped) { $escaped = $false } elseif ($one -eq "'") { $escaped = $true } elseif ($one -eq '[') { $depth++ } elseif ($one -eq ']') { $depth-- }
            } elseif ($quote -eq '' -and $one -eq '[') { $depth = 1 }
            elseif ($one -eq $quote) { $quote = '' } elseif ($quote -eq '' -and ($one -eq '"' -or $one -eq "'")) { $quote = $one }
        }
        $value = Expand-FujiRunText -Run $Run -Text $m.Value
        $next = $m.Index + $m.Length
        if ($depth -gt 0) {
            # "[book.xlsx]Sheet!A1" names a book, "Table[column]" a heading
            $bad = '[\[\]#@\x27\r\n]'
            if ($Text.Substring($next) -match '^[^\[\]]*\](?:[\p{L}\p{N}_.:]|\{\{[^{}]+\}\})*!') { $bad = '[\[\]\\/:*?\x27\r\n]' }
            if ($value -match $bad) { $unsafe.Add((Format-FujiShort $value 40)) } }
        elseif ($quote -eq '"') { $value = $value.Replace('"', '""') }
        elseif ($quote -eq "'") {
            # a sheet or book name; at the start and before a "\" or "[" it may be the folder of the book
            $bad = '[\[\]\\/:*?\r\n]'
            if ($before.EndsWith("'") -and $next -lt $Text.Length -and '\['.Contains([string]$Text[$next])) { $bad = '[\[\]*?\r\n]|^\s*[A-Za-z][A-Za-z0-9+.-]+:' }
            if ($value -match $bad -or $value -match '^\s*\.+\s*$') { $unsafe.Add((Format-FujiShort $value 40)) }
            $value = $value.Replace("'", "''")
        } else {
            $value = $value.Trim()
            if ($value -match '^[+-]?[0-9]{1,3}(,[0-9]{3})+(\.[0-9]+)?%?$') { $value = $value.Replace(',', '') }
            $number = $value
            # a sign after a letter or a digit ("A{{1}}") would be a calculation
            if ($m.Index -gt 0 -and [string]$Text[$m.Index - 1] -notmatch '[\p{L}\p{N}_.$})]') { $number = $value -replace '^[+-]', '' }
            # before a "(" it would be the function the formula calls
            $calls = $Text.Substring($next) -match '^(?:[\p{L}\p{N}_.]|\{\{[^{}]+\}\})*\s*\('
            if ($value -ne '' -and ($calls -or ($number -notmatch $script:FujiFormulaNumber -and $value -notmatch $script:FujiFormulaName))) { $unsafe.Add((Format-FujiShort $value 40)) }
        }
        [void]$sb.Append($value)
        $last = $next
    }
    [void]$sb.Append($Text.Substring($last))
    return @{ Text = $sb.ToString(); Unsafe = $unsafe.ToArray() }
}

# "{{$x}}" that is the variable x (a CSV heading "$x" wins over it)
function Test-FujiVariablePlaceholder {
    param([hashtable]$Run, [string]$Text)
    $key = $Text.Trim('{', '}').Trim()
    return ($key.StartsWith('$') -and @($Run.Header | Where-Object { ([string]$_).Trim() -eq $key }).Count -eq 0)
}

# -StepText: the text as written in the step, where a ";" inside {{...}} (a CSV heading) does not split
function Split-FujiPathList {
    param([AllowEmptyString()][string]$Text, [switch]$StepText)
    $separator = '[;\uFF1B]'
    if ($StepText) { $separator += '(?![^{}]*\}\})' }
    return , @([regex]::Split([string]$Text, $separator) | ForEach-Object { $_.Trim().Trim('"') } | Where-Object { $_ -ne '' })
}

# A path a step names, with the values inserted: @{ Path; Unsafe }. A placeholder alone is any path, and
# one at the start may be where the path begins: "{{folder}}\a.pdf", or a variable as in "{{$base}}_1.pdf"
# (not a CSV column: two columns could make up any path). Any other value only names a file: Unsafe when it
# climbs out with ".." or is a drive, share or root.
function Get-FujiStepPath {
    param([hashtable]$Run, [AllowNull()][AllowEmptyString()][string]$Text)
    $climb = '(?<=^|[\\/]|^[A-Za-z]:)\s*\.\.[. ]*(?=[\\/]|$)'
    $slash = '[\\/](?![^{}]*\}\})'   # not one inside {{...}} (a CSV heading may hold one)
    $entry = ([string]$Text).Trim().Trim('"').Trim()
    $folder = ''
    $rest = $entry
    if ($entry -match '^\{\{[^{}]+\}\}') {
        $first = $Matches[0]
        $value = (Expand-FujiRunText -Run $Run -Text $first).TrimStart().TrimStart('"')
        $after = $entry.Substring($first.Length)
        # (a space at its end is a part of the name in "{{$base}}2026.xlsx", a quote or line end is not)
        if ($after -eq '' -or $after -match '^[\\/]' -or $value -match '"\s*$') { $value = $value.TrimEnd().TrimEnd('"') }
        $value = $value.TrimEnd([char[]]@(13, 10))
        if ($after -eq '') { return @{ Path = $value; Unsafe = $false; Wild = $false } }
        if ($value -ne '' -and ((Test-FujiVariablePlaceholder -Run $Run -Text $first) -or $after -match '^[\\/]')) { $folder = $value; $rest = $after }
    }
    # (quotes and spaces in any order: they do not hide a root)
    $path = ($folder + (Expand-FujiRunText -Run $Run -Text $rest)) -replace '^[\s"]+|[\s"]+$', ''
    $written = $folder + $script:FujiPlaceholder.Replace($rest, 'x')   # what the step itself says
    $bad = [regex]::Matches($path, $climb).Count -gt [regex]::Matches($written, $climb).Count
    $up = [regex]::Match($rest, ('(?s)^(.*)' + $climb))
    if ($up.Success) {
        # "{{1}}\..": a part that names nothing would make the ".." take away a folder of the step
        foreach ($part in [regex]::Split($up.Groups[1].Value, $slash)) { if ($part -match '\{\{' -and (Expand-FujiRunText -Run $Run -Text $part) -match '^[\s.\\/]*$') { $bad = $true } }
    }
    # a root the step does not write; "C:" alone is not yet the root of the drive
    foreach ($root in @('^([\\/]|[A-Za-z]:)', '^[\\/]{2}', '^[A-Za-z]:[\\/]')) { if ($path -match $root -and $written -notmatch $root) { $bad = $true } }
    # "\\{{1}}...": a value may be the name of the server, not a path of its own or a device ("\\?\", "\\.\")
    $server = $null
    if ($folder -eq '' -and $rest -match '^[\\/]{2}') { $server = [regex]::Split($rest.Substring(2), $slash)[0] }
    elseif ($folder -match '^[\\/]{2}[^\\/]*$') { $server = $folder.Substring(2) + [regex]::Split($rest, $slash)[0] }
    if ($server -match '\{\{' -and (Expand-FujiRunText -Run $Run -Text $server) -match '[\\/]|^\s*[?.]?\s*$') { $bad = $true }
    # "{{folder}}\a.pdf" without a folder: not the root of the drive
    if ($folder -eq '' -and $path -match '^[\\/]' -and $entry -match '^\{\{') { $bad = $true }
    # Wild: a value brought a * or ? (FILE_OP would take every file it matches)
    return @{ Path = $path; Unsafe = $bad; Wild = ([regex]::Matches($path, '[*?]').Count -gt [regex]::Matches($script:FujiPlaceholder.Replace($entry, 'x'), '[*?]').Count) }
}

# The attachments of a MAIL step, split before the values are inserted: a ";" in a value never adds
# another file, except in a placeholder alone (the list FILE_OP leaves in a variable)
function Get-FujiAttachment {
    param([hashtable]$Run, [AllowNull()][AllowEmptyString()][string]$Text)
    $paths = New-Object -TypeName 'System.Collections.Generic.List[string]'
    $unsafe = New-Object -TypeName 'System.Collections.Generic.List[string]'
    foreach ($entry in (Split-FujiPathList $Text -StepText)) {
        if ($entry -match '^\{\{[^{}]+\}\}$') {
            foreach ($p in (Split-FujiPathList (Expand-FujiRunText -Run $Run -Text $entry))) { $paths.Add($p) }
            continue
        }
        $r = Get-FujiStepPath -Run $Run -Text $entry
        if ($r.Path -eq '') { continue }
        if ($r.Unsafe) { $unsafe.Add($r.Path) } else { $paths.Add($r.Path) }
    }
    return @{ Paths = $paths.ToArray(); Unsafe = $unsafe.ToArray() }
}

function Invoke-FujiMail {
    param([hashtable]$Run, [System.Collections.IDictionary]$Settings)
    # Only Outlook and mailto: a step from the HTA set to SMTP must not be sent another way
    $method = [string]$Settings['method']
    if ($method -ne '' -and $method -ne 'OUTLOOK' -and $method -ne 'MAILTO') { return (Get-FujiRunError (Get-FujiText 'run.mailMethod' $method)) }
    $m = @{}
    foreach ($k in @('subject', 'body')) { $m[$k] = Expand-FujiRunText -Run $Run -Text $Settings[$k] }
    $files = Get-FujiAttachment -Run $Run -Text $Settings['attach']
    if ($files.Unsafe.Count -gt 0) { return (Get-FujiRunError (Get-FujiText 'run.attachUnsafe' ($files.Unsafe -join ([string][char]0x3001)))) }
    $attachments = $files.Paths
    foreach ($a in $attachments) { if (-not (& $Run.Io.FileExists $a)) { return (Get-FujiRunError (Get-FujiText 'run.attachMissing' $a)) } }
    $toList = Get-FujiMailAddress -Run $Run -Text $Settings['to']
    $ccList = Get-FujiMailAddress -Run $Run -Text $Settings['cc']
    $unsafe = @($toList.Unsafe) + @($ccList.Unsafe)
    $blank = @($toList.Blank) + @($ccList.Blank)
    if ($blank.Count -gt 0) { return (Get-FujiRunError (Get-FujiText 'run.mailBlankAddress' ($blank -join ([string][char]0x3001)))) }
    if ($unsafe.Count -gt 0) { return (Get-FujiRunError (Get-FujiText 'run.mailToUnsafe' ($unsafe -join ([string][char]0x3001)))) }
    $to = $toList.List
    if ($to.Count -eq 0) { return (Get-FujiRunError (Get-FujiText 'run.mailNoTo')) }
    $cc = $ccList.List
    if ($Settings['method'] -eq 'MAILTO') {
        if ($attachments.Count -gt 0) { Write-FujiRunLog $Run (Get-FujiText 'run.mailtoNoAttach') 'warn' }
        $body = $m.body -replace '\r?\n', "`r`n"
        $url = 'mailto:' + (($to | ForEach-Object { [uri]::EscapeDataString($_).Replace('%40', '@') }) -join ',') + '?subject=' + [uri]::EscapeDataString($m.subject) + '&body=' + [uri]::EscapeDataString($body)
        if ($cc.Count -gt 0) { $url += '&cc=' + [uri]::EscapeDataString(($cc -join ',')) }
        try { & $Run.Io.OpenUrl $url } catch [System.OperationCanceledException] { throw } catch { return (Get-FujiRunError (Get-FujiText 'run.mailtoFailed' $_.Exception.Message)) }
        Write-FujiRunLog $Run (Get-FujiText 'run.mailtoOpened' ($to -join ', '))
        return (Get-FujiRunNext 1500)
    }
    $mode = [string]$Settings['mode']
    $mail = @{ To = ($to -join '; '); Cc = ($cc -join '; '); Subject = $m.subject; Body = $m.body; Attachments = $attachments; Mode = $mode }
    try { [void](& $Run.Io.Outlook $mail) } catch [System.OperationCanceledException] { throw } catch { return (Get-FujiRunError (Get-FujiText 'run.mailFailed' $_.Exception.Message)) }
    $column = Get-FujiText 'run.mailColumn'
    if ($mode -eq 'SEND') {
        Write-FujiRunLog $Run (Get-FujiText 'run.mailSent' (Format-FujiShort $m.subject 30) ($to -join ', ')) 'ok'
        Add-FujiResultValue -Run $Run -Name $column -Value (Get-FujiText 'run.mailSentValue')
    } elseif ($mode -eq 'DISPLAY') {
        Write-FujiRunLog $Run (Get-FujiText 'run.mailDisplayed')
        Add-FujiResultValue -Run $Run -Name $column -Value (Get-FujiText 'run.mailDisplayValue')
    } else {
        Write-FujiRunLog $Run (Get-FujiText 'run.mailDraft' (Format-FujiShort $m.subject 30)) 'ok'
        Add-FujiResultValue -Run $Run -Name $column -Value (Get-FujiText 'run.mailDraftValue')
    }
    return (Get-FujiRunNext 500)
}

$script:FujiCellUnsafe = New-Object -TypeName System.Text.RegularExpressions.Regex -ArgumentList @('[:,;!()\[\]\s\uFF1A\uFF0C]', [System.Text.RegularExpressions.RegexOptions]::CultureInvariant)
# Excel without a window: Io keeps one hidden Excel per run, books stay open until the run ends
function Invoke-FujiExcel {
    param([hashtable]$Run, [string]$Cmd, [System.Collections.IDictionary]$Settings)
    $write = $Cmd -eq 'EXCEL_WRITE'
    # a book that is written: the one the step names, not another one an inserted value leads to
    $book = Get-FujiStepPath -Run $Run -Text $Settings['path']
    if ($write -and $book.Unsafe) { return (Get-FujiRunError (Get-FujiText 'run.excelPathUnsafe' $book.Path)) }
    $request = @{
        Write = $write
        Path  = $book.Path
        Sheet = (Expand-FujiRunText -Run $Run -Text $Settings['sheet'])
        Cell  = (Expand-FujiRunText -Run $Run -Text $Settings['cell']).Trim()
        Value = ''
    }
    if ($write) {
        # one cell as the step says: a value does not make it a range or a list of cells
        if (Test-FujiInsertedMark -Text $request.Cell -Written ([string]$Settings['cell']).Trim() -Pattern $script:FujiCellUnsafe) { return (Get-FujiRunError (Get-FujiText 'run.excelCellUnsafe' (Format-FujiShort $request.Cell 40))) }
        # (a value may also be the name of a range: the Io refuses more than one cell)
        $request.Single = ([string]$Settings['cell']).Contains('{{') -and -not $script:FujiCellUnsafe.IsMatch(($script:FujiPlaceholder.Replace(([string]$Settings['cell']).Trim(), 'x') -replace '^.*!', ''))
        # Only a formula typed in the step itself is written as a formula: inserted text (CSV,
        # screen) that looks like one is written as text (Excel does not show the apostrophe)
        if (([string]$Settings['value']).Trim().StartsWith('=')) {
            $formula = Get-FujiFormula -Run $Run -Text ([string]$Settings['value'])
            if ($formula.Unsafe.Count -gt 0) { return (Get-FujiRunError (Get-FujiText 'run.excelFormulaUnsafe' ($formula.Unsafe -join ([string][char]0x3001)))) }
            $request.Value = $formula.Text
        } else {
            $request.Value = ConvertTo-FujiSafeCsvValue (Expand-FujiRunText -Run $Run -Text $Settings['value'])
        }
    }
    try {
        if ($write -and $request.Path -ne '') {
            # the app's own files (the records of the effect report) are never changed
            $full = $request.Path
            if (-not [System.IO.Path]::IsPathRooted($full)) { $full = Join-Path $Run.Directory $full }
            if (Test-FujiAppFile -Path $full -AppDirectory $Run.Directory) { return (Get-FujiRunError (Get-FujiText 'run.fileProtected' $full)) }
        }
        $text = [string](& $Run.Io.Excel $request)
    } catch [System.OperationCanceledException] {
        throw
    } catch {
        $what = Get-FujiText 'run.excelReadWord'
        if ($write) { $what = Get-FujiText 'run.excelWrite' }
        return (Get-FujiRunError (Get-FujiText 'run.excelFailed' $what $_.Exception.Message))
    }
    if ($write) {
        Write-FujiRunLog $Run (Get-FujiText 'run.excelWrote' (Get-FujiFileName $request.Path) $request.Cell (Format-FujiShort $request.Value 30))
    } else {
        $Run.Vars[$Settings['name'].Trim()] = $text
        Write-FujiRunLog $Run (Get-FujiText 'run.excelRead' (Get-FujiFileName $request.Path) $request.Cell (Format-FujiShort $text 40))
        & $Run.Io.Watch
    }
    return (Get-FujiRunNext 0)
}

# Copy, move or rename. A path that is not a full one is in the app's folder.
function Invoke-FujiFileOp {
    param([hashtable]$Run, [System.Collections.IDictionary]$Settings)
    $op = Get-FujiFileOpKind $Settings['op']
    # the files the step names: an inserted value does not lead to another place or take more files
    $from = Get-FujiStepPath -Run $Run -Text $Settings['src']
    $src = $from.Path
    if ($op -eq 'RENAME') { $to = @{ Path = (Expand-FujiRunText -Run $Run -Text $Settings['dest']).Trim().Trim('"'); Unsafe = $false } } else { $to = Get-FujiStepPath -Run $Run -Text $Settings['dest'] }
    $dest = $to.Path
    $what = Get-FujiText ('label.fileOp' + $op)
    if ($src -eq '' -or $dest -eq '') { return (Get-FujiRunError (Get-FujiText 'run.fileEmpty' $what)) }
    if ($from.Unsafe -or $from.Wild) { return (Get-FujiRunError (Get-FujiText 'run.filePathUnsafe' $src)) }
    if ($to.Unsafe) { return (Get-FujiRunError (Get-FujiText 'run.filePathUnsafe' $dest)) }
    if ($op -eq 'RENAME' -and -not (Test-FujiPlainFileName $dest)) { return (Get-FujiRunError (Get-FujiText 'validate.fileNewNameOnly')) }
    if (-not [System.IO.Path]::IsPathRooted($src)) { $src = Join-Path $Run.Directory $src }
    if ($op -ne 'RENAME' -and -not [System.IO.Path]::IsPathRooted($dest)) { $dest = Join-Path $Run.Directory $dest }
    $request = @{ Op = $op; Source = $src; Dest = $dest; Overwrite = ($Settings['overwrite'] -eq 'YES'); AppDirectory = $Run.Directory }
    # the Io may hand the list over as one array object: unrolled here
    try { $done = @(@(& $Run.Io.FileOp $request) | ForEach-Object { $_ }) } catch [System.OperationCanceledException] { throw } catch { return (Get-FujiRunError (Get-FujiText 'run.fileFailed' $what $_.Exception.Message)) }
    $targets = @($done | ForEach-Object { [string]$_.To })
    if ($done.Count -eq 1) { Write-FujiRunLog $Run (Get-FujiText 'run.fileDone' $what $done[0].From $done[0].To) }
    else { Write-FujiRunLog $Run (Get-FujiText 'run.fileDoneMany' $done.Count $what ([System.IO.Path]::GetDirectoryName($targets[0]))) }
    $var = ([string]$Settings['var']).Trim()
    if ($var) {
        # several files: separated by ";" as MAIL attachments take them, so a name with ";" in it
        # would be read as two files there: never put into the list
        foreach ($t in $targets) { if ($t.IndexOfAny([char[]]@(';', [char]0xFF1B)) -ge 0) { return (Get-FujiRunError (Get-FujiText 'run.fileSemicolon' $t)) } }
        $Run.Vars[$var] = $targets -join ';'
        & $Run.Io.Watch
    }
    return (Get-FujiRunNext)
}

# ----------------------------------------------------------------- fields, tables and passwords by UI Automation
function Get-FujiFieldRequest {
    param([hashtable]$Run, [System.Collections.IDictionary]$Settings)
    return @{ Name = ([string]$Settings['name']).Trim(); Nth = [Math]::Max(1, (Get-FujiInt -Text $Settings['nth'] -Default 1)); Window = $Run.ActiveTitle }
}

function Invoke-FujiFieldSet {
    param([hashtable]$Run, [System.Collections.IDictionary]$Settings)
    $err = Confirm-FujiInputTarget -Run $Run
    if ($err) { return $err }
    $request = Get-FujiFieldRequest -Run $Run -Settings $Settings
    $request.Text = Expand-FujiRunText -Run $Run -Text $Settings['text']
    $request.Mode = [string]$Settings['how']
    Write-FujiRunLog $Run (Get-FujiText 'run.fieldSearch' $request.Name)
    try { $how = [string](& $Run.Io.SetField $request) } catch [System.OperationCanceledException] { throw } catch { return (Get-FujiRunError (Get-FujiText 'run.fieldFailed' $request.Name $_.Exception.Message)) }
    if ($how -eq 'FOCUSED') {
        # the field has the focus: replace what it holds
        & $Run.Io.SendKeys '^a'
        if ($request.Text -eq '') {
            & $Run.Io.SendKeys '{DEL}'
            Write-FujiRunLog $Run (Get-FujiText 'run.fieldCleared' $request.Name)
            return (Get-FujiRunNext)
        }
        return (Invoke-FujiPaste -Run $Run -Text $request.Text -What (Get-FujiText 'run.whatField' $request.Name))
    }
    Write-FujiRunLog $Run (Get-FujiText 'run.fieldSet' $request.Name (Format-FujiShort $request.Text 30))
    return (Get-FujiRunNext)
}

function Invoke-FujiFieldGet {
    param([hashtable]$Run, [System.Collections.IDictionary]$Settings)
    $request = Get-FujiFieldRequest -Run $Run -Settings $Settings
    $name = ([string]$Settings['var']).Trim()
    try { $text = [string](& $Run.Io.GetField $request) } catch [System.OperationCanceledException] { throw } catch { return (Get-FujiRunError (Get-FujiText 'run.fieldFailed' $request.Name $_.Exception.Message)) }
    $text = $text -replace '(\r\n|\n|\r)+$', ''
    $Run.Vars[$name] = $text
    Add-FujiResultValue -Run $Run -Name $name -Value $text
    Write-FujiRunLog $Run (Get-FujiText 'run.fieldGot' $request.Name $name (Format-FujiShort $text 40))
    & $Run.Io.Watch
    return (Get-FujiRunNext)
}

function Invoke-FujiTableRead {
    param([hashtable]$Run, [System.Collections.IDictionary]$Settings)
    # Inserted values (CSV, screen) only name a file: they cannot climb out of the folder ("..") or
    # point to another drive or root, and the file is always a .csv (never fujikyun.ps1 and the like)
    $unsafe = New-Object -TypeName 'System.Collections.Generic.List[string]'
    $path = (Expand-FujiPlaceholder -Text $Settings['path'] -Context (Get-FujiRunContext $Run) -Unsafe $unsafe -UnsafePattern $script:FujiPathUnsafe).Trim().Trim('"')
    if ($unsafe.Count -gt 0) { return (Get-FujiRunError (Get-FujiText 'run.tablePathUnsafe' ($unsafe -join ([string][char]0x3001)))) }
    # ".." or a root put together from two values
    if ((Get-FujiStepPath -Run $Run -Text $Settings['path']).Unsafe) { return (Get-FujiRunError (Get-FujiText 'run.tablePathUnsafe' $path)) }
    if (-not $path.EndsWith('.csv', [System.StringComparison]::OrdinalIgnoreCase)) { return (Get-FujiRunError (Get-FujiText 'run.tablePathCsv' $path)) }
    if (-not [System.IO.Path]::IsPathRooted($path)) { $path = Join-Path $Run.Directory $path }
    # the app's own CSV files (the records of the effect report) are never written over
    if (Test-FujiAppFile -Path $path -AppDirectory $Run.Directory) { return (Get-FujiRunError (Get-FujiText 'run.fileProtected' $path)) }
    $request = @{ Name = ([string]$Settings['name']).Trim(); Window = $Run.ActiveTitle }
    Write-FujiRunLog $Run (Get-FujiText 'run.tableSearch')
    try { $table = & $Run.Io.ReadTable $request } catch [System.OperationCanceledException] { throw } catch { return (Get-FujiRunError (Get-FujiText 'run.tableFailed' $_.Exception.Message)) }
    $rows = New-Object -TypeName 'System.Collections.Generic.List[object]'
    # Screen text that looks like a formula is kept as text when the CSV is opened in Excel
    $header = New-Object -TypeName 'System.Collections.Generic.List[string]'
    foreach ($h in $table.Header) { $header.Add((ConvertTo-FujiSafeCsvValue ([string]$h))) }
    if ($header.Count -gt 0) { $rows.Add($header.ToArray()) }
    $count = 0
    foreach ($r in $table.Rows) {
        $cells = New-Object -TypeName 'System.Collections.Generic.List[string]'
        foreach ($c in $r) { $cells.Add((ConvertTo-FujiSafeCsvValue ([string]$c))) }
        $rows.Add($cells.ToArray())
        $count++
    }
    try { & $Run.Io.SaveText $path (ConvertTo-FujiCsvText -Rows $rows.ToArray()) } catch [System.OperationCanceledException] { throw } catch { return (Get-FujiRunError (Get-FujiText 'run.tableSaveFailed' $path $_.Exception.Message)) }
    $var = ([string]$Settings['var']).Trim()
    if ($var) { $Run.Vars[$var] = [string]$count; & $Run.Io.Watch }
    Write-FujiRunLog $Run (Get-FujiText 'run.tableSaved' $count $path) 'ok'
    return (Get-FujiRunNext)
}

function Invoke-FujiSecret {
    param([hashtable]$Run, [System.Collections.IDictionary]$Settings)
    $target = ([string]$Settings['target']).Trim()
    $part = Get-FujiText 'label.secretPassword'
    if ($Settings['part'] -eq 'USER') { $part = Get-FujiText 'label.secretUser' }
    try { $cred = & $Run.Io.GetSecret $target } catch [System.OperationCanceledException] { throw } catch { return (Get-FujiRunError (Get-FujiText 'run.secretFailed' $target $_.Exception.Message)) }
    if ($null -eq $cred) { return (Get-FujiRunError (Get-FujiText 'run.secretMissing' $target)) }
    $value = [string]$cred.Password
    if ($Settings['part'] -eq 'USER') { $value = [string]$cred.User }
    if ($value -eq '') { return (Get-FujiRunError (Get-FujiText 'run.secretEmpty' $target $part)) }
    $err = Confirm-FujiInputTarget -Run $Run
    if ($err) { return $err }
    # Only into the window it was registered for: a macro (an imported one too) cannot type it into
    # Notepad and copy it out. "On error" does not catch this stop.
    if (-not $cred.Window -or -not $cred.Program) { return (Get-FujiRunError -Message (Get-FujiText 'run.secretNoPlace' $target) -Uncatchable $true) }
    $front = & $Run.Io.ForegroundWindow
    if (-not (Test-FujiSecretPlace -Foreground $front -Program $cred.Program -Window $cred.Window)) {
        return (Get-FujiRunError -Message (Get-FujiText 'run.secretWrongPlace' $target ([string]$front.Title) $cred.Window) -Uncatchable $true)
    }
    # The password itself only into a password field (it shows dots and cannot be read back or copied):
    # typed into an ordinary field of the right window, a later step could read it out
    if ($Settings['part'] -ne 'USER' -and -not [bool](& $Run.Io.FocusIsPassword)) {
        return (Get-FujiRunError -Message (Get-FujiText 'run.secretNotPasswordField' $target) -Uncatchable $true)
    }
    & $Run.Io.TypeSecret $value
    Write-FujiRunLog $Run (Get-FujiText 'run.secretTyped' $target $part)
    return (Get-FujiRunNext)
}

# ふじキュン♡のおしごとロボット（保守する人向け）

Windows PowerShell 5.1 ＋ Windows Forms で動く本体です。使う人向けの説明は [docs/src/setup.md](../docs/src/setup.md) にあります。

## 方針

| 項目 | 内容 |
| --- | --- |
| 動かすもの | Windows に最初から入っている **Windows PowerShell 5.1**（インストール不要・exe なし） |
| 起動 | `.bat` をダブルクリック → PowerShell 5.1 を STA モードで起動 |
| 画面 | Windows Forms |
| マクロのデータ | `fujikyun_macros.json`（データ版28） |
| メール | Outlook と mailto（SMTP は使わない） |

### 機能を足したら

使う人に見える機能（コマンド・ボタン・設定）を足したり変えたりしたときは、同じ PR で次もそろえます。

- **チュートリアル**（`docs/src/tutorial.md`）: その機能を試すレッスンか手順を足す・直す。できるだけメモ帳やふじキュンのフォルダの中だけで試せるようにする。
- **テンプレート**（`fujikyun_templates.json`）: その機能を使うお手本を足す。体験用（職場のシステムに触らずに試せるもの）と、仕事で使う形のものを用意する。前からあるテンプレートで、新しい機能を使ったほうが分かりやすく安全になるものは書き直す。テンプレートには見張り（`watch`）も入れられる。
- 足したら `build/Build-FujiTemplateDoc.ps1`（見本CSV・テンプレート解説）、`tests/golden.json` のステップ表示、テストのテンプレート数、README のテンプレート数を直す。
- 操作マニュアル・更新履歴・`fujikyun_ja.json` の版（新しい文言を足したとき）も忘れずに。

### 差し込んだ値の扱い

差し込める欄（`fujikyun_commands.json` の `placeholders`）と、値で対象が広がらないための決まりです。コマンドや欄を足したら、この表も直します。**手順に差し込みだけを書いた欄は、値をそのまま使う**のが共通の決まりです（一覧やフルパスを渡すため。例外は表に書く）。

| コマンド | 欄 | 決まり |
| --- | --- | --- |
| MAIL | to・cc | 差し込む前に区切る。宛先の一部に入る値は、区切りや `<>` `[]` などがあれば止める。`名前 <アドレス>` はアドレスだけ使う（`Get-FujiMailAddress`） |
| MAIL | attach | 差し込む前に区切る。パスは `Get-FujiStepPath`（`..`・ドライブ・共有・ルートを止める） |
| MAIL | subject・body | 文字として使う（mailto は URL 用に変換） |
| EXCEL_WRITE | path | `Get-FujiStepPath`。ふじキュン自身のファイルには書かない |
| EXCEL_WRITE | cell | 値で範囲・複数のセルにしない（差し込みだけの欄も）。範囲の名前は書く前にセルの数で確かめる |
| EXCEL_WRITE | value | 値から式を作らない。手順に書いた式の中では数値・セル番地・名前だけ（`Get-FujiFormula`。`={{$変数}}` だけは変数の式を書く） |
| EXCEL_WRITE・EXCEL_READ | sheet | ブックの中のシートを選ぶだけ |
| EXCEL_READ | path・cell | 読むだけなので制限しない |
| FILE_OP | src・dest | `Get-FujiStepPath`。値の `*` `?` も止める。ふじキュン自身のファイルは触らない。RENAME の dest は名前だけ |
| TABLE_READ | path | 値の `..` `:` 先頭の `\` を止め、`Get-FujiStepPath` でも確かめる。`.csv` だけ。ふじキュン自身のファイルには書かない |
| RUN | path | 値の記号（`Get-FujiCommandUnsafePattern`）と、パスの途中に入る値の `..` `*` `?`・別のパスを止める（`Test-FujiCommandEscape`）。プログラムごとの引数の読み方までは追わない。単独の `{{1}}` は、空白で引数が増えることも含めて値のまま。引用符の無いパスに入る `a.txt b.txt` は、空白のある名前と見分けられないので通る（手順のパスは `"` で囲む）。PowerShell は書き方を追わず、パスをつなぐ書き方（`Join-Path`・`::Combine`・`+`・`-join '\\'`・`-f` など。`$script:FujiCommandJoined`）が行のどこかにあれば、値の `.`・`..` を止める。`..` の入ったフルパスも止まることがある（`..` の無いフルパスは、最初の引数や `GetFileName`・`Split-Path -Leaf` に渡す値なら通る）。この検査（`Test-FujiCommandJoinEscape`）は `Test-FujiCommandEscape` に足すだけで、そちらが止めるものを通すことはしない。`[0-9]` のような角括弧のワイルドカードは見ない（ファイル名によくあるため）。`Split-Path -Leaf`・`GetFileName` で取り出す値がフルパスのワイルドカード（`C:\in\*`）や末尾が `\` のときと、`.Replace('?','_')` のように `*` `?` の片方だけを消すときも、見逃すことがある。`{{ARG:列名}}` は値を環境変数 `FUJIKYUN_ARG_1`… で渡し、行には `${env:FUJIKYUN_ARG_1}` を入れる（`ConvertTo-FujiCommandArgument`。変数は起動の直後に消す）。行のコマンドがどれも PowerShell 自身のものと分かるとき（PowerShell の構文解析でコマンドをすべて取り出し、`$script:FujiCommandOwn` と照らす）だけ、値の記号を見ない（外のプログラムがバッチだと cmd が読み直すため。`Test-FujiCommandOutside`）。手順は使う人が書くものとして信じ、見るのは CSV の値だけ。手順の側で起動をわざと隠した形（リフレクションや文字列の組み立て）までは追わない。`SendKeys` を呼ぶ行（`$script:FujiSendKeyCall`）では、すべての差し込みでキーの記号（`$script:FujiSendKeyUnsafe`）を止める。どの値が SendKeys に届くかは推測しない（見分けようとすると、止めすぎと見逃しを行き来して終わらない）。`[` `]` は文字のまま入るので止めない（VM で SendWait と WScript.Shell を実測、2026-12-27）。名前を組み立てて隠した形や、別のファイルの中の SendKeys は追わない。パスの検査は `'{{列名}}'` と書いたときと同じに行う。PowerShell 5.1 が外の `.exe` に渡し直すときの `"` の扱いまでは守らない。値は 32767 字まで（Windows の環境変数の上限） |
| SCREENSHOT | name | ファイル名に使えない文字を `_` にする（`Get-FujiSafeFileName`） |
| TEXT・FIELD_SET | text | 文字として貼り付ける |
| SWITCH・WAIT_FOR・WINDOW_CHECK・CLICK_TEXT | title・text | 探す文字として使う |
| CONFIRM・ASK・RECORD・SET_VAR・STR_OP・IF_START・LOOP_START | 各欄 | 表示・計算・比較だけ（CSV に書く値は `ConvertTo-FujiSafeCsvValue`） |
| AI_CHOOSE・AI_EXTRACT | src・question・note | この PC の AI に渡す文。答えは選択肢・項目の形だけ受け取る |

### 文字コードの決まり

Windows PowerShell 5.1 は、BOM のない .ps1 を ANSI（Shift_JIS）として読みます（[about_Character_Encoding](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_character_encoding?view=powershell-5.1)）。メモ帳に貼り付けて保存すると BOM なしの UTF-8 になるので、.ps1 の中に日本語があると文字化けして動きません。

- **.ps1 と .bat は英数字（ASCII）だけ** で書きます。
- 画面の文字・メッセージなどの日本語は **UTF-8 の JSON** に分け、文字コードを指定して読み込みます。Shift_JIS で保存された JSON は読み込み時に検出します。

## 事前チェック（`check/`）

ふじキュンが動く端末かを調べるツールです。端末の設定は変えません（クリップボードの文字は元に戻し、キーはこのツール自身の入力欄にだけ送ります）。

1. 次の3つのファイルを、同じフォルダに置きます（GitHub の RAW 表示をメモ帳に貼り付けて保存する場合は、ファイル名をこのとおりにします）。
   - `fujikyun_check.bat`
   - `fujikyun_check.ps1`
   - `fujikyun_check_strings.json`（保存するときの文字コードは **UTF-8**）
2. `fujikyun_check.bat` をダブルクリックします。
3. 結果の画面が出ます。同じ内容が `fujikyun_check_result.txt` に保存されます。

`.bat` は `-ExecutionPolicy Bypass` で起動します。この指定はその1回の起動にだけ効き、端末の設定は変えません。なお、グループポリシーで実行ポリシーが決められている端末では、ポリシーの方が優先されます。

## 試す

作成・編集・保存・▶ 実行・⏺ 記録・⏰ 予定・🩺 環境チェック が使えます。実行中は Esc（ほかの画面にいるときは Esc 長押し）か ⏹ で止まります。
「画像でクリック」は最初に使うときだけ、画像照合の部品を準備（コンパイル）するので数秒かかります。名前・画像・文字（OCR）での検索は別のスレッドで動くので、その間も停止できます。

1. 次の5つのファイルを、**同じフォルダ** に置きます（RAW 表示をメモ帳に貼り付けて保存する場合は、JSON を **UTF-8** で保存します）。
   - `fujikyun.bat`
   - `fujikyun.ps1`
   - `fujikyun_ja.json`
   - `fujikyun_commands.json`
   - `fujikyun_templates.json`
2. `fujikyun.bat` をダブルクリックします。

マクロのファイル（`fujikyun_macros.json`）や見本 CSV（`samples\`）、参照画像（`rpa_images\`）は、このフォルダに作られます。

## フォルダ構成

| パス | 内容 |
| --- | --- |
| `fujikyun.bat` | 起動用。PowerShell 5.1 を STA モード・コンソールなしで起動 |
| `fujikyun.ps1` | アプリ本体（1ファイル）。`build/Build-FujiBundle.ps1` が `build/Main.ps1`・`src`・`gui` から作る。**直接編集しない** |
| `build/Main.ps1` | 起動処理（`fujikyun.ps1` のもと） |
| `build/Build-FujiBundle.ps1` | 保守用: `fujikyun.ps1` を作り直す。`src`・`gui` を変えたら実行（テストが古いままを検出） |
| `tools/build_docs.js` | 保守用: 説明書 `fujikyun_manual.html` と、貼り付けで配る `dist/fujikyun.b64.txt`・`dist/fujikyun-restore.bat`（ひな形は `tools/restore-template.bat`）を作り直す。`fujikyun.ps1` を作り直したあと・JSON や説明書を変えたあとに実行（テストが古いままを検出） |
| `check/` | 事前チェックツール |
| `src/*.ps1` | 画面のない中核部分（英数字だけ） |
| `gui/*.ps1` | Windows Forms の画面（英数字だけ） |
| `fujikyun_ja.json` | 日本語リソース（メッセージ・画面の文言） |
| `fujikyun_commands.json` | コマンド定義（表示名・説明・入力欄・パレット・キー一覧など） |
| `fujikyun_templates.json` | 内蔵テンプレート（元データ）。直したら `build/Build-FujiTemplateDoc.ps1` で `samples/*.csv` と `docs/src/templates.md` を作り直す（文言は `build/template_doc_ja.json`） |
| `tests/Invoke-FujiTest.ps1` | テスト。Windows では `tests\run_tests.bat`、Mac などでは `pwsh -File tests/Invoke-FujiTest.ps1`。画面のファイルは構文だけ確認 |
| `tests/golden.json` | テストの期待値（入力と正しい出力の組）。移植のときに元の実装から作り、確認済みの値だけを使う。正しい値が元の実装と違うものは `PS_EXPECT` に書く。今後はこのファイルを直接直す |
| `PSScriptAnalyzerSettings.psd1` | 保守用: 静的解析の設定（5.1 と 7 の構文互換を確認） |

### src の中身

| ファイル | 内容 |
| --- | --- |
| `Text.ps1` | 日本語リソースの読み込み（UTF-8 を厳密に読む） |
| `Version.ps1` | アプリのバージョン（出した日付 年.月.日）。タイトルバーと環境チェックに出る。変えた `fujikyun.ps1` を配るたびに上げ、`docs/src/changes.md`（更新履歴）にその版の変更を書く |
| `Log.ps1` | ログのファイル（`fujikyun_logs\fujikyun_log_日付.txt`）への書き込みと、30日より古いものの削除 |
| `Instance.ps1` | 同じフォルダで2つ開かないためのロック（フォルダごとの名前付きミューテックス） |
| `Json.ps1` | JSON の読み書き（5.1 と 7 で同じ結果。決まった書式で書く） |
| `Files.ps1` | 文字コードの判定（CSV）、壊れにくい保存、ファイルのコピー・移動・名前の変更（FILE_OP） |
| `Csv.ps1` | CSV の読み書き |
| `Values.ps1` | 数値（decimal で正確に）・和暦（明治〜令和）・日付・計算・文字加工・条件 |
| `Placeholders.ps1` | 差し込み |
| `Commands.ps1` | コマンドの設定の読み書き・入力チェック・自動ラベル |
| `Data.ps1` | マクロファイルの整形、ブロック構造（グループ・繰り返しなど） |
| `Runner.ps1` | 実行の決まり（行の進め方・グループ・繰り返し・もし〜なら・エラー時の処理・呼び出し・各コマンド・実行結果とエラー行のCSV）。画面や Windows への操作は Io（関数の表）を通すので、偽の Io でテストできる |
| `Schedule.ps1` | 予定の決まり（いつ実行するか・次の予定、トリガー: キーの書き方・新しく届いたファイル・開いたウィンドウ）と、端末ごとの設定ファイル `fujikyun_settings.json` |
| `Recording.ps1` | 記録した操作をコマンドに変える決まり |
| `Vision.ps1` | 画像照合（初回だけコンパイルする小さな C#）と、OCR の結果から文字を探す処理 |
| `Native.ps1` | Windows API の宣言（C# のコンパイルなし）と、ウィンドウ名の照合 |
| `Credential.ps1` | Windows の資格情報マネージャー（汎用資格情報）の読み書き。CredReadW などを Native.ps1 と同じ方法で宣言し、CREDENTIALW をオフセットで読み書きする |
| `Check.ps1` | 実行前チェック（設定の不足・呼び出し先・画像・変数・CSV の列と見出し・この PC に無いファイル） |
| `Effect.ps1` | 効果測定: 実行の記録（`fujikyun_runs.csv`）、編集時間（`fujikyun_edits.csv`）、手作業の時間・時間単価（設定ファイルの `effect`）、マクロ・月ごとの集計 |
| `Docs.ps1` | アプリから開く説明書（`fujikyun_manual.html`、全ページで1ファイル）の場所探しと、ページと見出し（#page-…/…）へ飛ぶための転送ページ。コマンドごとの説明の位置は `fujikyun_commands.json` の `doc` |
| `Editor.ps1` | 編集の操作（起動時の読み込み・一時ファイル・保存・元に戻す・追加・移動・削除・複製・無効化・折りたたみ・取込・書出・テンプレート・CSV の読み込み）。画面から呼ぶだけで、テストできる |

### gui の中身

| ファイル | 内容 |
| --- | --- |
| `Common.ps1` | フォント・色・ログ・確認や入力の小さなダイアログ |
| `MainForm.ps1` | メイン画面（マクロ・CSV・パレット・ステップ一覧・ログ、キー操作、ドラッグでの並べ替え） |
| `Vision.ps1` | 画像でクリック・文字認識（OCR）・名前でクリック（UI Automation）。重い処理は別の runspace で動かし、クリックは元のスレッドで行う |
| `Uia.ps1` | 欄に入力・欄の値を読む・表を読む（UI Automation。欄は名前・ID・すぐ左か上の見出しで探す）、［🎯 部品を指す］［🔍 見つかるか試す］、部品を囲む赤い枠 |
| `Credential.ps1` | SECRET の［🔑 登録・変更］ダイアログ（パスワードは画面・ログに出さない） |
| `Watch.ps1` | ［👁 見張り］（マクロごとの見張りの一覧と編集。実行中の動きは `src/Runner.ps1` の `Invoke-FujiWatchRule`） |
| `Check.ps1` | ［✅ チェック］の一覧と、▶ 実行の前の確認（予定・きっかけではログに残すだけ） |
| `Effect.ps1` | ［📈 効果］の画面、実行後の記録、エラーの知らせを確認するまでの時間、［⏱ 時間］（ステップごとの時間） |
| `Docs.ps1` | ［📖 説明書］メニュー、F1、各ダイアログの［📖 説明］ボタン |
| `RunUi.ps1` | 実行ボタンなどの部品と、実行の Io の Windows 版（ウィンドウの前面化・キー送信・クリップボード・クリック・撮影・Excel・Outlook） |
| `Schedule.ps1` | ⏰ 予定の一覧・追加、開いている間の時刻確認とトリガー（キー・ファイル・ウィンドウ）の見張り、Windows のタスク登録（ScheduledTasks モジュール）、タスクからの起動（`-AutoRun`） |
| `Recorder.ps1` | ⏺ 記録（初回だけコンパイルする C# が、別の runspace でキー・マウス・前面のウィンドウを読む。この画面の操作は記録しない） |
| `Diagnostics.ps1` | 🩺 環境チェック |
| `StepDialog.ps1` | ステップ編集ダイアログ（`fujikyun_commands.json` の入力欄から組み立てる。マウス位置・範囲・参照画像の取得） |

### Windows（PowerShell 5.1）でテストする

リポジトリをまるごと（`check`・`docs`・`dist` を除く）同じ構成で置いて、`tests\run_tests.bat` を実行します（JSON は UTF-8 で保存）。

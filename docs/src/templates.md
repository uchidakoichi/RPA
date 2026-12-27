# テンプレート解説

> このファイルは `build/Build-FujiTemplateDoc.ps1` で `fujikyun_templates.json` から自動生成しています。直接編集せず、JSON を直してから再生成してください。

ふじキュン♡のおしごとロボットには **387 種類** のテンプレート（お手本マクロ）が入っています。画面上部の **［📚 テンプレート］** から選んで **［✨ 作る］** を押すと、マクロが追加され、見本CSVが `samples` フォルダに用意されて自動で読み込まれます。

- 見本CSVの人名・番号・URL・メールアドレスはすべて **架空** です。
- 画面のボタン名・ウィンドウ名・TAB の回数は職場のシステムごとに違います。各テンプレートの「準備」「カスタマイズのポイント」を読んで合わせてください。
- 基幹系システムや庶務事務システムのテンプレートは、メニュー名・ボタン名・欄の並びを **架空の例** で書いています（自治体ごとに画面が違うため）。最初は確認ポイント（✋）で入力欄を手でクリックする半自動で動き、慣れたら無効化されている座標クリック（CLICK_POS）や読み取りグループを有効化して完全自動にできます。
- ［📚 テンプレート］の **［🔍 探す］** に「PDF」「コピー」「メール」のようなことばを入れると、やりたいことに近いテンプレートだけを出せます。ブラウザで読む版（fujikyun_manual.html）では、このページの上の検索欄でも探せます。
- はじめて動かすときは、実行欄の **開始行・終了行を両方 1** にして 1 件だけ試しましょう。

## 一覧

| 分類 | テンプレート | レベル | 見本CSV |
| --- | --- | --- | --- |
| 入門・Windows | [はじめての1本：メモ帳にCSVを入力](#basic-notepad) | 初級 | `samples/01_basic_meibo.csv` |
| 入門・Windows | [差し込み文章の量産（メモ帳）](#letters-notepad) | 初級 | `samples/02_letters.csv` |
| 入門・Windows | [ページを順番に開いて画面を証跡保存](#evidence-browser) | 初級 | `samples/03_urls.csv` |
| 入門・Windows | [朝の始業準備：いつものアプリ・フォルダ・ページをまとめて開く](#win-morning) | 初級 | `samples/68_morning.csv` |
| 入門・Windows | [いまの画面を日時入りの名前で保存（ワンボタン証跡）](#win-screenshot-now) | 初級 | `samples/69_screenshot_now.csv` |
| 入門・Windows | [メモ帳に書いて、名前を付けて保存する（保存ダイアログの基本）](#win-notepad-save) | 初級 | `samples/70_notepad_save.csv` |
| 入門・Windows | [仕事終わり：作業フォルダをバックアップしてから画面をロック](#win-lock-after) | 中級 | `samples/71_lock_after.csv` |
| 入門・Windows | [パスワードを書かずにログインする（資格情報マネージャー）](#win-secret-login) | 初級 | `samples/160_secret_login.csv` |
| 入門・Windows | [練習：ファイルのコピー・名前の変更・移動を体験する](#fileop-practice) | 初級 | `samples/382_fileop_practice.csv` |
| 入門・Windows | [見張り：いつ出るか分からない画面を自動で閉じて続ける（メモ帳で体験）](#watch-notepad-demo) | 中級 | `samples/384_watch_demo.csv` |
| ファイル・フォルダ操作 | [一覧どおりにファイルをコピーする](#file-copy-list) | 初級 | `samples/72_file_copy.csv` |
| ファイル・フォルダ操作 | [ファイルを年度・種類ごとのフォルダへ振り分ける](#file-move-sort) | 中級 | `samples/73_move_sort.csv` |
| ファイル・フォルダ操作 | [年度・月・種類のフォルダ構成をまとめて作る](#file-make-tree) | 初級 | `samples/74_make_tree.csv` |
| ファイル・フォルダ操作 | [ファイル名の先頭に今日の日付を付ける](#file-date-prefix) | 初級 | `samples/75_date_prefix.csv` |
| ファイル・フォルダ操作 | [様式ファイルを人数分コピーして、名前を付けて配る](#file-copy-form) | 初級 | `samples/76_copy_form.csv` |
| ファイル・フォルダ操作 | [提出物がそろっているかを一覧で確認する](#file-check-submitted) | 初級 | `samples/77_check_submitted.csv` |
| ファイル・フォルダ操作 | [ファイルが届くまで待ってから処理する](#file-wait-arrival) | 中級 | `samples/78_wait_arrival.csv` |
| ファイル・フォルダ操作 | [フォルダのファイル名一覧を Excel に貼る](#file-list-to-excel) | 初級 | `samples/79_list_to_excel.csv` |
| ファイル・フォルダ操作 | [ファイル名に語句を含むファイルを探して一覧にする](#file-search-name) | 初級 | `samples/80_search_name.csv` |
| ファイル・フォルダ操作 | [フォルダを ZIP にまとめる（送付・保管用）](#file-zip) | 中級 | `samples/81_zip.csv` |
| ファイル・フォルダ操作 | [届いた ZIP をまとめて展開する](#file-unzip) | 中級 | `samples/82_unzip.csv` |
| ファイル・フォルダ操作 | [大事なフォルダを日付付きでバックアップする](#file-backup-folders) | 初級 | `samples/83_backup.csv` |
| ファイル・フォルダ操作 | [古いファイルを保管フォルダへ移す（日数を指定）](#file-archive-old) | 中級 | `samples/84_archive_old.csv` |
| ファイル・フォルダ操作 | [フォルダの CSV を1つのファイルにつなげる](#file-merge-csv) | 中級 | `samples/85_merge_csv.csv` |
| ファイル・フォルダ操作 | [フォルダにファイルが届いたら、自動で日付のフォルダへ移す](#file-on-arrival) | 中級 | `samples/162_on_arrival.csv` |
| ファイル・フォルダ操作 | [届いたPDFをまとめて送付用フォルダにコピーし、添付したメールの下書きを作る](#fileop-collect-mail) | 中級 | `samples/383_collect_mail.csv` |
| Excel | [Excelの台帳に1行ずつ転記](#excel-ledger) | 初級 | `samples/04_excel_ledger.csv` |
| Excel | [Excelの申請書様式に転記して1件ずつ別名保存](#excel-form-save) | 中級 | `samples/05_excel_form.csv` |
| Excel | [たくさんのExcelファイルから同じセルの値を集める](#excel-collect) | 中級 | `samples/06_excel_collect.csv` |
| Excel | [Excelの表を読みながら別の画面へ転記（CSV不要）](#excel-to-system) | 上級 | `samples/07_excel_rows.csv` |
| Excel | [CSV ファイルを Excel のブック（.xlsx）にする](#excel-csv-to-xlsx) | 中級 | `samples/86_csv_to_xlsx.csv` |
| Excel | [Excel の表を CSV（UTF-8）で保存し直す](#excel-to-csv) | 中級 | `samples/87_excel_to_csv.csv` |
| Excel | [Excel の台帳で番号を検索して、横のセルの値を記録する](#excel-find-copy) | 中級 | `samples/88_excel_find.csv` |
| Excel | [システムの画面から写した値を Excel の台帳へ書き戻す](#excel-write-back) | 中級 | `samples/89_write_back.csv` |
| Excel | [台帳の必須項目に空欄がないかチェックする](#excel-check-blank) | 中級 | `samples/90_check_blank.csv` |
| Excel | [各課のブックの合計セルを集めて、集計表に書く](#excel-sum-books) | 中級 | `samples/91_sum_books.csv` |
| Excel | [Excel の日付の列を和暦にして、となりの列に書く](#excel-wareki-column) | 中級 | `samples/92_wareki_column.csv` |
| Excel | [ブックを開いて「すべて更新」して保存する（毎朝の集計）](#excel-refresh-save) | 初級 | `samples/93_refresh_save.csv` |
| Excel | [名簿の全角・半角と空白をそろえて、きれいな名簿にする](#excel-clean-roster) | 初級 | `samples/265_excel-clean-roster.csv` |
| Excel | [出席日数から出席率を計算して、一覧に書く](#excel-attendance-rate) | 初級 | `samples/266_excel-attendance-rate.csv` |
| Excel | [金額の合計を計算して、集計表の合計と合っているか確かめる](#excel-sum-check) | 初級 | `samples/267_sum_check.csv` |
| Word | [Wordで通知文を1件ずつ作成して保存](#word-notice) | 初級 | `samples/08_word_notice.csv` |
| Word | [Wordの雛形の《差し込み枠》を置換して保存](#word-replace) | 中級 | `samples/09_word_replace.csv` |
| Word | [Word の表に CSV を1行ずつ流し込む（Tab で次のセルへ）](#word-table-fill) | 初級 | `samples/94_word_table.csv` |
| Word | [Word の文書に必要な語句が入っているかを確かめる](#word-check-words) | 中級 | `samples/95_word_check.csv` |
| Word | [会議録の雛形に、会議名・日時・出席者を入れて保存する](#word-minutes) | 中級 | `samples/96_word_minutes.csv` |
| Word | [書類の送付状を、送り先ごとに作る](#word-cover-letter) | 初級 | `samples/260_word-cover-letter.csv` |
| Word | [お礼状を、相手の名前と行事名を差し込んで作る](#word-thanks-letter) | 初級 | `samples/261_word-thanks-letter.csv` |
| Word | [委嘱状・任命書を、1人ずつ作る](#word-appointment-letter) | 中級 | `samples/262_word-appointment-letter.csv` |
| Word | [表彰状・感謝状を、1人ずつ作る](#word-award) | 初級 | `samples/263_word-award.csv` |
| Word | [会議の開催通知を、出席者ごとに作る](#word-meeting-invite) | 初級 | `samples/264_word-meeting-invite.csv` |
| PowerPoint | [CSV の1行を1枚のスライドにする（タイトル＋本文）](#ppt-slides-from-csv) | 中級 | `samples/97_ppt_slides.csv` |
| PowerPoint | [スライドの言葉をまとめて置き換える（置換リスト）](#ppt-replace-words) | 初級 | `samples/98_ppt_replace.csv` |
| PowerPoint | [修了証・表彰状を人数分作る（雛形の《氏名》を置換）](#ppt-certificate) | 中級 | `samples/99_certificate.csv` |
| PowerPoint | [PowerPoint のファイルをまとめて PDF にする](#ppt-to-pdf) | 中級 | `samples/100_ppt_pdf.csv` |
| PowerPoint | [スライドを1枚ずつ PNG 画像にする（掲示・ホームページ用）](#ppt-to-images) | 中級 | `samples/101_ppt_images.csv` |
| PowerPoint | [スライドショーを自動で送り続ける（窓口のお知らせ表示）](#ppt-kiosk) | 初級 | `samples/102_ppt_kiosk.csv` |
| PowerPoint | [PowerPoint のファイルをまとめて印刷する](#ppt-print) | 中級 | `samples/103_ppt_print.csv` |
| PDF・印刷 | [一覧のファイルをまとめて印刷する](#print-files) | 初級 | `samples/104_print_files.csv` |
| PDF・印刷 | [Word の文書をまとめて PDF にする](#word-to-pdf) | 中級 | `samples/105_word_pdf.csv` |
| PDF・印刷 | [Excel のブックをまとめて PDF にする](#excel-to-pdf) | 中級 | `samples/106_excel_pdf.csv` |
| PDF・印刷 | [PDF ができたらメールに添付して下書きする](#pdf-then-mail) | 上級 | `samples/107_pdf_mail.csv` |
| PDF・印刷 | [Excel のブックを、シートと部数を指定して印刷する](#excel-print-sheet) | 中級 | `samples/125_excel_print.csv` |
| PDF・印刷 | [Excel の帳票（様式）に1行ずつ書き込んで、そのつど印刷する](#excel-form-print) | 中級 | `samples/271_form_print.csv` |
| ブラウザ・Web | [Web のフォームに1件ずつ入力する（Tab で項目を移動）](#web-form-input) | 中級 | `samples/108_web_form.csv` |
| ブラウザ・Web | [Web ページの文字をまるごと写して、必要な値だけ取り出す](#web-page-value) | 中級 | `samples/109_web_value.csv` |
| ブラウザ・Web | [ページを定期的に読み直して、文字が出たら知らせる](#web-watch-text) | 中級 | `samples/110_web_watch.csv` |
| ブラウザ・Web | [URL の一覧からファイルを順にダウンロードする](#web-download-list) | 初級 | `samples/111_download.csv` |
| ブラウザ・Web | [キーワードを順に検索して、結果の画面を保存する](#web-search-shot) | 初級 | `samples/112_search_shot.csv` |
| ブラウザ・Web | [業務システムのログイン画面を開いて、利用者IDまで入れておく](#web-login-prepare) | 中級 | `samples/113_login_prepare.csv` |
| メール・Outlook | [宛先ごとに添付ファイル付きのメールを下書きする（Outlook）](#mail-attach-each) | 中級 | `samples/66_mail_attach.csv` |
| メール・Outlook | [処理が終わったら、件数をメールで報告する](#mail-report) | 中級 | `samples/67_mail_report.csv` |
| メール・Outlook | [宛先ごとに名前を差し込んだお知らせメールを下書きする](#mail-notice-each) | 初級 | `samples/114_mail_notice.csv` |
| メール・Outlook | [期限が7日以内の人にだけ、督促メールを下書きする](#mail-deadline-remind) | 中級 | `samples/115_mail_remind.csv` |
| メール・Outlook | [添付するファイルがある人にだけ、メールを下書きする](#mail-attach-if-exists) | 中級 | `samples/116_mail_attach_if.csv` |
| メール・Outlook | [毎週の定型報告メールを、日付入りで下書きする](#mail-weekly-report) | 初級 | `samples/117_weekly_report.csv` |
| メール・Outlook | [Outlook がない PC で、メールアプリに宛先と件名を入れて開く](#mail-mailto) | 初級 | `samples/118_mailto.csv` |
| メール・Outlook | [会議・行事の出欠を、相手ごとにメールで問い合わせる](#mail-attendance-ask) | 初級 | `samples/268_mail-attendance-ask.csv` |
| メール・Outlook | [書類の提出をお願いするメールを、相手ごとに下書き](#mail-document-request) | 初級 | `samples/269_mail-document-request.csv` |
| メール・Outlook | [年末年始・連休中の連絡先のお知らせを、関係先へ下書き](#mail-holiday-contact) | 初級 | `samples/270_mail-holiday-contact.csv` |
| メール・Outlook | [行事のあと、参加者へお礼とアンケートのお願いを下書き](#mail-thanks-after-event) | 初級 | `samples/272_thanks_event.csv` |
| 発見！便利ワザ | [CSVの名前でフォルダを一括作成](#trick-folders) | 初級 | `samples/20_folders.csv` |
| 発見！便利ワザ | [ファイル名を一覧どおりに一括変更](#trick-rename) | 中級 | `samples/21_rename.csv` |
| 発見！便利ワザ | [電卓で検算して結果を記録](#trick-calc) | 中級 | `samples/22_calc.csv` |
| 発見！便利ワザ | [一定間隔で画面を記録（定点観測）](#trick-interval) | 初級 | `samples/23_interval.csv` |
| 発見！便利ワザ | [今日の日付・和暦・連番など「自動で入る値」を一覧で見る](#trick-placeholders) | 初級 | `samples/124_placeholders.csv` |
| 発見！便利ワザ | [画面の一覧表を、丸ごとCSVに保存する](#trick-table-csv) | 初級 | `samples/159_table_csv.csv` |
| 変数・繰り返し・分岐 | [全角・半角や桁数がバラバラな番号をそろえてから入力](#ctl-normalize) | 初級 | `samples/55_ctl_normalize.csv` |
| 変数・繰り返し・分岐 | [受付日から期限日を計算して、和暦で通知文に差し込む](#ctl-dates) | 初級 | `samples/56_ctl_dates.csv` |
| 変数・繰り返し・分岐 | [金額で分岐：10万円以上だけ人が確認してから入力](#ctl-if-amount) | 中級 | `samples/57_ctl_if_amount.csv` |
| 変数・繰り返し・分岐 | [ページ送りしながら全ページを撮影（回数を決めた繰り返し）](#ctl-pages) | 中級 | `samples/58_ctl_pages.csv` |
| 変数・繰り返し・分岐 | [Excelのブックを開かずに、A列を最後まで読む（繰り返しを抜ける）](#ctl-excel-list) | 中級 | `samples/59_ctl_excel_list.csv` |
| 変数・繰り返し・分岐 | [エラーが出ても止めずに記録して次の行へ（エラー時の処理）](#ctl-try) | 中級 | `samples/60_ctl_try.csv` |
| 変数・繰り返し・分岐 | [実行のはじめに処理日と担当者を聞いて、全行に使う](#ctl-ask) | 初級 | `samples/61_ctl_ask.csv` |
| 変数・繰り返し・分岐 | [備考から電話番号と郵便番号を取り出して、Excel台帳に書き込む](#ctl-regex-excel) | 上級 | `samples/62_ctl_regex_excel.csv` |
| 変数・繰り返し・分岐 | [Excelの表を空白の行まで下にたどって合計する（条件のあいだの繰り返し）](#ctl-while-excel) | 上級 | `samples/63_ctl_while_excel.csv` |
| 変数・繰り返し・分岐 | [「済」の行を飛ばして、残りだけ処理する](#ctl-skip-done) | 初級 | `samples/119_skip_done.csv` |
| 変数・繰り返し・分岐 | [うまくいかないときは3回までやり直す](#ctl-retry) | 中級 | `samples/120_retry.csv` |
| 変数・繰り返し・分岐 | [税抜金額から消費税と税込金額を計算して入力する](#ctl-tax-calc) | 初級 | `samples/121_tax_calc.csv` |
| 変数・繰り返し・分岐 | [氏名を姓と名に分けて、別々の欄に入力する](#ctl-split-name) | 初級 | `samples/122_split_name.csv` |
| 変数・繰り返し・分岐 | [ときどき失敗する所を「うまくいくまでやり直す」で囲む](#ctl-retry-block) | 初級 | `samples/161_retry_block.csv` |
| 文字認識（OCR） | [コピーできない照会画面の値を、文字認識で読み取って記録](#ocr-read-values) | 中級 | `samples/64_ocr_read.csv` |
| 文字認識（OCR） | [名前のないボタンを、ボタンの文字で探して押す](#ocr-click-button) | 初級 | `samples/65_ocr_click.csv` |
| 文字認識（OCR） | [画面に「完了」の文字が出るまで、文字認識で待つ](#ocr-wait-done) | 中級 | `samples/123_ocr_wait.csv` |
| 文字認識（OCR） | [検索結果の一覧から、名前の文字を探して開く](#ocr-click-name-in-list) | 中級 | `samples/126_ocr_click_list.csv` |
| 文字認識（OCR） | [登録のあと画面に出た文字を読んで、成功か失敗かを記録](#ocr-check-message) | 中級 | `samples/127_ocr_check_message.csv` |
| AI（判断・抜き出し） | [思わぬ画面が出たら AI に判断させる](#ai-unexpected-window) | 中級 | `samples/ai_unexpected_window.csv` |
| AI（判断・抜き出し） | [問い合わせを担当ごとに仕分け、氏名と電話番号を抜き出す](#ai-sort-inquiry) | 中級 | `samples/ai_sort_inquiry.csv` |
| 職場の共通事務 | [電話メモを、担当者あてのメールで回す](#common-phone-memo) | 初級 | `samples/163_common-phone-memo.csv` |
| 職場の共通事務 | [来庁者・来客の受付簿を Excel に書く](#common-visitor-log) | 初級 | `samples/164_common-visitor-log.csv` |
| 職場の共通事務 | [打合せの記録（議事録）を雛形から作る](#common-minutes) | 初級 | `samples/165_common-minutes.csv` |
| 職場の共通事務 | [提出物の締切が近い人に、お知らせメールを下書き](#common-submit-remind) | 初級 | `samples/166_common-submit-remind.csv` |
| 職場の共通事務 | [年度・月・種類のフォルダを、係の共有フォルダにまとめて作る](#common-year-folders) | 初級 | `samples/167_common-year-folders.csv` |
| 職場の共通事務 | [各課から届いた調査票（Excel）の回答を、1つの一覧に集める](#common-survey-sum) | 中級 | `samples/168_common-survey-sum.csv` |
| 職場の共通事務 | [回覧の依頼メールを、資料を添付して順に下書き](#common-circulate) | 初級 | `samples/169_common-circulate.csv` |
| 職場の共通事務 | [職員の年次休暇の残り日数を照会して一覧にする](#common-leave-check) | 初級 | `samples/170_common-leave-check.csv` |
| 職場の共通事務 | [時間外勤務の命令簿を、まとめて入力する](#common-overtime-entry) | 中級 | `samples/171_common-overtime-entry.csv` |
| 職場の共通事務 | [備品（パソコン・カメラ等）の貸出簿をつける](#common-equipment-loan) | 初級 | `samples/172_common-equipment-loan.csv` |
| 職場の共通事務 | [郵便番号から住所を確かめる（Webの郵便番号検索）](#common-address-confirm) | 初級 | `samples/173_common-address-confirm.csv` |
| 消防局・消防署 | [立入検査（査察）の結果を予防業務システムに入力](#fire-inspection-entry) | 中級 | `samples/174_fire-inspection-entry.csv` |
| 消防局・消防署 | [立入検査の結果通知書を、雛形から1件ずつ作る](#fire-inspection-notice) | 初級 | `samples/175_fire-inspection-notice.csv` |
| 消防局・消防署 | [消防用設備等の点検結果報告を、受付簿システムに入力](#fire-equipment-report) | 中級 | `samples/176_fire-equipment-report.csv` |
| 消防局・消防署 | [防火対象物の台帳を照会して、防火管理者と前回の検査日を一覧にする](#fire-object-lookup) | 初級 | `samples/177_fire-object-lookup.csv` |
| 消防局・消防署 | [各署の救急出動件数（Excel）を集めて、月報の一覧にする](#fire-ems-monthly) | 中級 | `samples/178_fire-ems-monthly.csv` |
| 消防局・消防署 | [消火栓・防火水槽の点検結果を台帳に書く](#fire-hydrant-check) | 初級 | `samples/179_fire-hydrant-check.csv` |
| 消防局・消防署 | [訓練の日程を、参加する署所・団にメールで知らせる](#fire-drill-notice) | 初級 | `samples/180_fire-drill-notice.csv` |
| 消防局・消防署 | [消防団員の名簿（入退団・役職）を Excel に書き足す](#fire-brigade-roster) | 初級 | `samples/181_fire-brigade-roster.csv` |
| 消防局・消防署 | [防火管理講習・救命講習の修了証を、受講者ごとに作る](#fire-course-certificate) | 初級 | `samples/182_fire-course-certificate.csv` |
| 消防局・消防署 | [危険物施設の届出（変更・廃止）を受付入力](#fire-hazmat-entry) | 中級 | `samples/183_fire-hazmat-entry.csv` |
| 消防局・消防署 | [当直・勤務表の PDF を、係員それぞれにメールで配る](#fire-duty-roster) | 初級 | `samples/184_fire-duty-roster.csv` |
| 消防局・消防署 | [AED の設置場所台帳を照会して、電極パッドの使用期限を確かめる](#fire-aed-lookup) | 初級 | `samples/185_fire-aed-lookup.csv` |
| 保育園・こども園 | [保護者へのお知らせを、クラスごとに名前を差し込んでメールで下書き](#nursery-notice-mail) | 初級 | `samples/186_nursery-notice-mail.csv` |
| 保育園・こども園 | [各クラスの出欠表（Excel）から、月の出席日数を集める](#nursery-attendance-sum) | 初級 | `samples/187_nursery-attendance-sum.csv` |
| 保育園・こども園 | [延長保育の利用回数から利用料を計算して、台帳に書く](#nursery-extended-fee) | 中級 | `samples/188_nursery-extended-fee.csv` |
| 保育園・こども園 | [健康診断（内科・歯科）の結果のお知らせを、1人ずつ作る](#nursery-health-result) | 初級 | `samples/189_nursery-health-result.csv` |
| 保育園・こども園 | [入園（利用）申込書の内容を、保育システムに受付入力](#nursery-application-entry) | 中級 | `samples/190_nursery-application-entry.csv` |
| 保育園・こども園 | [保育料（利用者負担額）を照会して、一覧にする](#nursery-fee-lookup) | 初級 | `samples/191_nursery-fee-lookup.csv` |
| 保育園・こども園 | [今月の献立表（PDF）を、保護者へメールで配る](#nursery-menu-mail) | 初級 | `samples/192_nursery-menu-mail.csv` |
| 保育園・こども園 | [行事の出欠の返事を、出欠表に書き込む](#nursery-event-reply) | 初級 | `samples/193_nursery-event-reply.csv` |
| 保育園・こども園 | [行事の写真を整理するフォルダを、行事・クラスごとに作る](#nursery-photo-folders) | 初級 | `samples/194_nursery-photo-folders.csv` |
| 保育園・こども園 | [職員の勤務シフト表を、それぞれにメールで配る](#nursery-shift-mail) | 初級 | `samples/195_nursery-shift-mail.csv` |
| 保育園・こども園 | [避難訓練の記録を、年間の記録表に書く](#nursery-drill-record) | 初級 | `samples/196_nursery-drill-record.csv` |
| 保育園・こども園 | [保護者の提出書類（就労証明など）の締切が近い人にお知らせ](#nursery-document-remind) | 初級 | `samples/197_nursery-document-remind.csv` |
| 小学校（先生の校務） | [テストの点数を、成績の一覧表（Excel）に書き込む](#teacher-test-scores) | 初級 | `samples/246_teacher-test-scores.csv` |
| 小学校（先生の校務） | [学級通信を、雛形に今月の予定と一言を差し込んで作る](#teacher-class-letter) | 初級 | `samples/247_teacher-class-letter.csv` |
| 小学校（先生の校務） | [児童の名札・机のネームカードを、1人ずつ作る](#teacher-name-tags) | 初級 | `samples/248_teacher-name-tags.csv` |
| 小学校（先生の校務） | [個人面談の日時を、保護者ごとにメールで知らせる](#teacher-interview-schedule) | 初級 | `samples/249_teacher-interview-schedule.csv` |
| 小学校（先生の校務） | [欠席・遅刻の連絡を、出欠の記録表に書く](#teacher-absence-log) | 初級 | `samples/250_teacher-absence-log.csv` |
| 小学校（先生の校務） | [各クラスの体力テストの記録（Excel）を、学年の一覧に集める](#teacher-fitness-sum) | 中級 | `samples/251_teacher-fitness-sum.csv` |
| 小学校（先生の校務） | [宿題・提出物を出していない児童を、一覧から見つける](#teacher-homework-check) | 初級 | `samples/252_homework.csv` |
| 小学校（先生の校務） | [児童の作品（写真・データ）を入れるフォルダを、1人ずつ作る](#teacher-work-folders) | 初級 | `samples/253_teacher-work-folders.csv` |
| 小学校（先生の校務） | [学年だより（PDF）を、保護者へメールで配る](#teacher-grade-letter) | 初級 | `samples/254_teacher-grade-letter.csv` |
| 小学校（先生の校務） | [朝の健康観察の結果を、記録表に書く](#teacher-health-check) | 初級 | `samples/255_teacher-health-check.csv` |
| 小学校（先生の校務） | [校外学習のしおりの表紙・班の名簿を、班ごとに作る](#teacher-field-trip-list) | 初級 | `samples/256_teacher-field-trip-list.csv` |
| 小学校（先生の校務） | [職員会議の資料と連絡を、先生方にメールで回す](#teacher-staff-notice) | 初級 | `samples/257_teacher-staff-notice.csv` |
| 小学校（先生の校務） | [お便りの返事（出欠票など）がまだの家庭へ、お知らせを下書き](#teacher-reply-remind) | 初級 | `samples/258_teacher-reply-remind.csv` |
| 小学校（先生の校務） | [読書カードの冊数（Excel）を、クラスごとに集める](#teacher-reading-count) | 初級 | `samples/259_teacher-reading-count.csv` |
| 学校・教育委員会 | [就学援助の申請を、システムに受付入力](#school-aid-entry) | 中級 | `samples/220_school-aid-entry.csv` |
| 学校・教育委員会 | [各学校から届いた調査の回答（Excel）を、1つの一覧に集める](#school-survey-sum) | 初級 | `samples/221_school-survey-sum.csv` |
| 学校・教育委員会 | [教職員研修の案内を、学校ごとにメールで下書き](#school-teacher-training) | 初級 | `samples/222_school-teacher-training.csv` |
| 学校・教育委員会 | [転入学の通知書を、1件ずつ作る](#school-transfer-notice) | 初級 | `samples/223_school-transfer-notice.csv` |
| 学校・教育委員会 | [学校施設の修繕の依頼を、修繕台帳に書く](#school-facility-repair) | 初級 | `samples/224_school-facility-repair.csv` |
| 学校・教育委員会 | [給食の献立表（PDF）を、学校ごとに配る](#school-lunch-allergy) | 初級 | `samples/225_school-lunch-allergy.csv` |
| 学校・教育委員会 | [学齢簿を照会して、就学する学校を確かめる](#school-student-lookup) | 初級 | `samples/226_school-student-lookup.csv` |
| 学校・教育委員会 | [学校徴収金の未納がある家庭に、お知らせを下書き](#school-fee-remind) | 初級 | `samples/227_school-fee-remind.csv` |
| 学校・教育委員会 | [学年・クラスごとの共有フォルダを、年度はじめにまとめて作る](#school-class-folders) | 初級 | `samples/228_school-class-folders.csv` |
| 学校・教育委員会 | [児童生徒の端末（タブレット）の貸出・修理の記録をつける](#school-ict-loan) | 初級 | `samples/229_school-ict-loan.csv` |
| 市民病院（事務） | [予約の一覧を照会して、来院予定の日時と診療科を確かめる](#hosp-appointment-check) | 初級 | `samples/198_hosp-appointment-check.csv` |
| 市民病院（事務） | [紹介状の返書（お返事）が遅れている医療機関の一覧から、催促を下書き](#hosp-referral-reply) | 初級 | `samples/199_hosp-referral-reply.csv` |
| 市民病院（事務） | [各病棟の日報（Excel）から、在院患者数・入退院数を集める](#hosp-ward-stats) | 中級 | `samples/200_hosp-ward-stats.csv` |
| 市民病院（事務） | [物品（消耗品）の請求を、請求台帳にまとめて書く](#hosp-supply-request) | 初級 | `samples/201_hosp-supply-request.csv` |
| 市民病院（事務） | [院内研修（感染対策・医療安全など）の案内を、部署ごとに下書き](#hosp-training-notice) | 初級 | `samples/202_hosp-training-notice.csv` |
| 市民病院（事務） | [院内研修の出席者を、受講記録の台帳に書く](#hosp-training-attend) | 初級 | `samples/203_hosp-training-attend.csv` |
| 市民病院（事務） | [患者満足度アンケートの集計表（Excel）から、項目の点数を集める](#hosp-survey-sum) | 初級 | `samples/204_hosp-survey-sum.csv` |
| 市民病院（事務） | [健診（人間ドック）の予約申込を、予約システムに入力](#hosp-reception-entry) | 中級 | `samples/205_hosp-reception-entry.csv` |
| 市民病院（事務） | [健診の受診案内（予約日・持ち物）を、1人ずつ作る](#hosp-checkup-guide) | 初級 | `samples/206_hosp-checkup-guide.csv` |
| 市民病院（事務） | [会計（医事）システムで、未収金の残高を照会する](#hosp-bill-check) | 初級 | `samples/207_hosp-bill-check.csv` |
| 市民病院（事務） | [当直・日直の担当表を、月の台帳に書く](#hosp-night-duty) | 初級 | `samples/208_hosp-night-duty.csv` |
| 市民病院（事務） | [委員会の開催通知と資料を、委員それぞれにメールで送る](#hosp-committee-notice) | 初級 | `samples/209_hosp-committee-notice.csv` |
| 保健センター・健康づくり | [予防接種の実施報告（医療機関から届いた分）を、健康管理システムに入力](#health-vaccine-entry) | 中級 | `samples/210_health-vaccine-entry.csv` |
| 保健センター・健康づくり | [乳幼児健診の個別のご案内を、1人ずつ作る](#health-checkup-notice) | 初級 | `samples/211_health-checkup-notice.csv` |
| 保健センター・健康づくり | [予防接種の履歴を照会して、まだの接種を確かめる](#health-vaccine-history) | 初級 | `samples/212_health-vaccine-history.csv` |
| 保健センター・健康づくり | [がん検診の申込を、検診の予約枠に入力](#health-cancer-booking) | 中級 | `samples/213_health-cancer-booking.csv` |
| 保健センター・健康づくり | [健康相談・電話相談の記録を、相談記録簿に書く](#health-consult-log) | 初級 | `samples/214_health-consult-log.csv` |
| 保健センター・健康づくり | [健康教室・講座の参加者へ、前日のお知らせメールを下書き](#health-class-notice) | 初級 | `samples/215_health-class-notice.csv` |
| 保健センター・健康づくり | [地区ごとの健診受診者数（Excel）を集めて、受診率の一覧にする](#health-checkup-rate) | 中級 | `samples/216_health-checkup-rate.csv` |
| 保健センター・健康づくり | [母子健康手帳の交付記録を、システムに入力](#health-maternal-entry) | 中級 | `samples/217_health-maternal-entry.csv` |
| 保健センター・健康づくり | [健診の結果、要精密検査の人で受診の報告がまだの人に、お知らせを下書き](#health-recall) | 初級 | `samples/218_health-recall.csv` |
| 保健センター・健康づくり | [訪問記録・相談記録を入れるフォルダを、年度・月・地区ごとに作る](#health-visit-folders) | 初級 | `samples/219_health-visit-folders.csv` |
| 上下水道 | [水道の使用開始（開栓）の申込を、料金システムに入力](#water-open-entry) | 中級 | `samples/230_water-open-entry.csv` |
| 上下水道 | [水道の使用中止（閉栓）の申込を、料金システムに入力](#water-close-entry) | 中級 | `samples/231_water-close-entry.csv` |
| 上下水道 | [水道料金・使用水量を照会して、問い合わせに備える](#water-bill-lookup) | 初級 | `samples/232_water-bill-lookup.csv` |
| 上下水道 | [検針の結果（指針）を、手入力が必要な分だけ入力](#water-meter-entry) | 中級 | `samples/233_water-meter-entry.csv` |
| 上下水道 | [漏水の通報・修繕の記録を、修繕台帳に書く](#water-leak-log) | 初級 | `samples/234_water-leak-log.csv` |
| 上下水道 | [給水装置工事の申請状況を照会する](#water-work-lookup) | 初級 | `samples/235_water-work-lookup.csv` |
| 上下水道 | [漏水の可能性のお知らせを、使用水量が増えた家庭ごとに作る](#water-leak-notice) | 初級 | `samples/236_water-leak-notice.csv` |
| 上下水道 | [断水・工事のお知らせを、地区の自治会長にメールで下書き](#water-suspension-notice) | 初級 | `samples/237_water-suspension-notice.csv` |
| 図書館・公民館・施設 | [公共施設の利用申込を、施設予約システムに入力](#facility-booking-entry) | 中級 | `samples/238_facility-booking-entry.csv` |
| 図書館・公民館・施設 | [返却期限を過ぎた本の利用者へ、お知らせメールを下書き](#library-overdue-mail) | 初級 | `samples/239_library-overdue-mail.csv` |
| 図書館・公民館・施設 | [リクエストされた本の所蔵と貸出状況を照会する](#library-book-lookup) | 初級 | `samples/240_library-book-lookup.csv` |
| 図書館・公民館・施設 | [公民館講座の申込を、受講者名簿に書く](#community-course-entry) | 初級 | `samples/241_community-course-entry.csv` |
| 図書館・公民館・施設 | [各施設の月の利用実績（Excel）を集めて、一覧にする](#facility-usage-sum) | 初級 | `samples/242_facility-usage-sum.csv` |
| 図書館・公民館・施設 | [施設の利用が近い団体へ、前日の確認メールを下書き](#facility-booking-confirm) | 初級 | `samples/243_facility-booking-confirm.csv` |
| 図書館・公民館・施設 | [施設の忘れ物・落とし物を、記録簿に書く](#facility-lost-found) | 初級 | `samples/244_facility-lost-found.csv` |
| 図書館・公民館・施設 | [施設の使用許可書を、申込ごとに作る](#facility-permit) | 初級 | `samples/245_facility-permit.csv` |
| 文書起案システム | [起案文書を一括作成して一時保存（確認つき）](#kian-draft) | 中級 | `samples/10_kian.csv` |
| 文書起案システム | [文書番号で検索して決裁状況の画面を保存](#kian-evidence) | 初級 | `samples/11_doc_numbers.csv` |
| 文書起案システム | [件名で文書を検索して、文書番号を一覧にする](#kian-search-subject) | 初級 | `samples/128_kian_search.csv` |
| 文書起案システム | [一時保存した起案文書に、添付ファイルを付ける](#kian-attach) | 中級 | `samples/129_kian_attach.csv` |
| 文書起案システム | [決裁が止まっている文書を見つけて、催促メールを下書きする](#kian-remind) | 上級 | `samples/130_kian_remind.csv` |
| 文書起案システム | [文書番号ごとに、いまの決裁者と決裁状況を一覧にする](#kian-status-list) | 初級 | `samples/273_kian_status.csv` |
| 文書起案システム | [届いた文書（収受）をまとめて登録して、収受番号を記録する](#kian-receive) | 中級 | `samples/274_kian_receive.csv` |
| 文書起案システム | [施行（発送）の記録をまとめて登録する](#kian-send) | 中級 | `samples/275_kian_send.csv` |
| 文書起案システム | [年度末に、完結した文書の保存期間と保存箱をまとめて登録する](#kian-hozon) | 中級 | `samples/276_kian_hozon.csv` |
| 文書起案システム | [保存期間が満了する文書を照会して、廃棄してよいかの一覧を作る](#kian-haiki-check) | 中級 | `samples/277_kian_haiki.csv` |
| 文書起案システム | [議案・報告の件名をそろえて、まとめて起案する（一時保存まで）](#kian-gian) | 中級 | `samples/278_kian_gian.csv` |
| 財務会計システム | [支出伝票の一括入力＋伝票番号の記録](#zaimu-voucher) | 上級 | `samples/12_shishutsu.csv` |
| 財務会計システム | [予算残額を科目ごとに照会して画面を保存](#zaimu-budget) | 初級 | `samples/13_yosan.csv` |
| 財務会計システム | [債権者（支払先）コードの登録チェック](#zaimu-payee-check) | 中級 | `samples/14_saiken.csv` |
| 財務会計システム | [調定（収入）伝票の一括入力＋調定番号の記録](#zaimu-chotei) | 中級 | `samples/131_zaimu_chotei.csv` |
| 財務会計システム | [伝票番号で支払状況を照会して、支払日を記録](#zaimu-pay-status) | 初級 | `samples/132_zaimu_pay.csv` |
| 財務会計システム | [支出負担行為（執行伺）をまとめて入力して、負担行為番号を記録する](#zaimu-shikko-ukagai) | 上級 | `samples/279_zaimu_futan.csv` |
| 財務会計システム | [概算払・前渡金の精算伝票を入力する](#zaimu-gaisan-seisan) | 上級 | `samples/280_zaimu_seisan.csv` |
| 財務会計システム | [予算の流用・充用の伺いをまとめて入力する](#zaimu-ryuyo) | 上級 | `samples/281_zaimu_ryuyo.csv` |
| 財務会計システム | [科目ごとに予算額・執行済額・残額を照会して、執行率の表を作る](#zaimu-budget-rate) | 中級 | `samples/282_zaimu_rate.csv` |
| 財務会計システム | [新しい債権者（支払先）と振込口座をまとめて登録する](#zaimu-saiken-toroku) | 中級 | `samples/283_zaimu_saiken_new.csv` |
| 財務会計システム | [調定番号ごとに収入済額と未収額を照会する](#zaimu-shuno-check) | 中級 | `samples/284_zaimu_shuno.csv` |
| 財務会計システム | [支払いの済んだ相手先へ、支払いのお知らせメールを下書きする](#zaimu-pay-notice) | 初級 | `samples/285_zaimu_paymail.csv` |
| グループウェア | [スケジュールの一括登録](#gw-schedule) | 中級 | `samples/15_schedule.csv` |
| グループウェア | [掲示板・お知らせの定型投稿（日付は自動）](#gw-board) | 初級 | `samples/16_board.csv` |
| グループウェア | [定型メールを宛先ごとに下書き保存](#gw-mail-draft) | 中級 | `samples/17_mail.csv` |
| グループウェア | [会議室・公用車の予約をまとめて登録](#gw-facility) | 中級 | `samples/133_gw_facility.csv` |
| グループウェア | [アドレス帳で職員を検索して、メールアドレスと所属を一覧にする](#gw-address-lookup) | 初級 | `samples/134_gw_address.csv` |
| グループウェア | [ToDo（やること）を担当者ごとにまとめて登録する](#gw-todo) | 初級 | `samples/286_gw_todo.csv` |
| グループウェア | [アンケート（照会）の回答を、所属ごとにまとめて入力する](#gw-shuukei) | 中級 | `samples/287_gw_answer.csv` |
| グループウェア | [回覧板（電子回覧）を、決まったメンバーへまとめて出す](#gw-circular) | 初級 | `samples/288_gw_circular.csv` |
| グループウェア | [職員の在席・予定をまとめて照会して、きょうの所在一覧を作る](#gw-zaiseki) | 初級 | `samples/289_gw_zaiseki.csv` |
| グループウェア | [照会の回答期限が近い所属へ、催促メールを下書きする](#gw-deadline-remind) | 初級 | `samples/290_gw_remind.csv` |
| 福祉システム（GPRIME等） | [宛名番号で検索して申請内容を入力・登録](#gprime-input) | 上級 | `samples/18_gprime.csv` |
| 福祉システム（GPRIME等） | [受給者の照会画面を連続で撮影（点検用）](#gprime-view) | 初級 | `samples/19_gprime_view.csv` |
| 福祉システム（GPRIME等） | [受給者証の有効期限を照会して、期限が近い人に印を付ける](#gprime-expiry) | 中級 | `samples/135_gprime_expiry.csv` |
| 福祉システム（GPRIME等） | [住所・振込口座の変更届を一括入力](#gprime-change) | 中級 | `samples/136_gprime_change.csv` |
| 福祉システム（GPRIME等） | [決定通知書を1人ずつ印刷する](#gprime-print-notice) | 初級 | `samples/137_gprime_print.csv` |
| 福祉システム（GPRIME等） | [障害福祉サービスの支給申請を、まとめて受付入力する](#gprime-shogai-shinsei) | 中級 | `samples/291_gprime_shogai.csv` |
| 福祉システム（GPRIME等） | [障害者手帳の等級と再認定の時期を照会する](#gprime-techo) | 初級 | `samples/292_gprime_techo.csv` |
| 福祉システム（GPRIME等） | [補装具・日常生活用具の給付決定をまとめて入力する](#gprime-hosogu) | 中級 | `samples/293_gprime_hosogu.csv` |
| 福祉システム（GPRIME等） | [児童扶養手当の受給者の、支給停止と現況届の提出状況を照会する](#gprime-jidou-fuyou) | 中級 | `samples/294_gprime_jifu.csv` |
| 福祉システム（GPRIME等） | [特別児童扶養手当などの認定結果をまとめて入力する](#gprime-kenkou-shinsa) | 中級 | `samples/295_gprime_nintei.csv` |
| 福祉システム（GPRIME等） | [受給者証の番号と有効期間を照会して、交付の一覧を作る](#gprime-jukyusha-list) | 初級 | `samples/296_gprime_list.csv` |
| 福祉システム（GPRIME等） | [支給決定の面談（聞き取り）の日程案内を、1人ずつ作る](#gprime-hearing-notice) | 初級 | `samples/297_gprime_hearing.csv` |
| 生活保護システム | [面接相談の記録をまとめて入力する](#seiho-soudan) | 中級 | `samples/356_seiho_soudan.csv` |
| 生活保護システム | [毎月の収入申告（就労収入・年金）をまとめて入力する](#seiho-shuunyu) | 中級 | `samples/357_seiho_shuunyu.csv` |
| 生活保護システム | [家庭訪問の記録（ケース記録）をまとめて入力する](#seiho-kiroku) | 初級 | `samples/358_seiho_kiroku.csv` |
| 生活保護システム | [ケースごとの訪問の格付けと、前回の訪問日を照会する](#seiho-houmon-plan) | 初級 | `samples/359_seiho_plan.csv` |
| 生活保護システム | [医療券・調剤券をまとめて発行する](#seiho-iryou-ken) | 中級 | `samples/360_seiho_iryouken.csv` |
| 生活保護システム | [ケースごとの保護費の月額と、扶助の内訳を照会する](#seiho-hogohi) | 初級 | `samples/361_seiho_hogohi.csv` |
| 基幹系：国保 | [被保険者の資格状況を連続照会して記録](#kikan-kokuho-shikaku) | 初級 | `samples/24_kokuho_shikaku.csv` |
| 基幹系：国保 | [高額療養費の支給申請を一括入力](#kikan-kokuho-kogaku) | 中級 | `samples/25_kokuho_kogaku.csv` |
| 基幹系：国保 | [国保税（料）の試算を連続で行い、税額を一覧化](#kikan-kokuho-shisan) | 中級 | `samples/26_kokuho_shisan.csv` |
| 基幹系：国保 | [資格の取得・喪失（異動）届を一括入力](#kikan-kokuho-ido) | 中級 | `samples/138_kokuho_ido.csv` |
| 基幹系：国保 | [限度額適用認定の申請を入力して、証の番号を記録](#kikan-kokuho-gendo) | 中級 | `samples/139_kokuho_gendo.csv` |
| 基幹系：国保 | [出産育児一時金・葬祭費の支給申請をまとめて入力する](#kikan-kokuho-kozan) | 中級 | `samples/298_kokuho_kozan.csv` |
| 基幹系：国保 | [国保税（料）の減免申請を入力して、減免額を記録する](#kikan-kokuho-gemmen) | 上級 | `samples/299_kokuho_gemmen.csv` |
| 基幹系：国保 | [国保の加入期間と、年間に払った税額を照会する（年末調整・確定申告の問い合わせ用）](#kikan-kokuho-koujo) | 初級 | `samples/300_kokuho_koujo.csv` |
| 基幹系：国保 | [療養費（はり・きゅう、補装具など）の支給申請を入力する](#kikan-kokuho-ryouyouhi) | 中級 | `samples/301_kokuho_ryouyou.csv` |
| 基幹系：国保 | [特定健診の受診券番号と受診の有無を照会する](#kikan-kokuho-tokutei) | 初級 | `samples/302_kokuho_tokutei.csv` |
| 基幹系：介護保険 | [要介護認定申請の受付入力](#kikan-kaigo-nintei) | 中級 | `samples/27_kaigo_nintei.csv` |
| 基幹系：介護保険 | [認定の有効期間を照会して更新案内リストを作る](#kikan-kaigo-yuko) | 初級 | `samples/28_kaigo_yuko.csv` |
| 基幹系：介護保険 | [負担限度額認定の更新申請を一括入力](#kikan-kaigo-futan) | 中級 | `samples/29_kaigo_futan.csv` |
| 基幹系：介護保険 | [介護保険料の所得段階と年額を照会して記録](#kikan-kaigo-hokenryo) | 初級 | `samples/140_kaigo_hokenryo.csv` |
| 基幹系：介護保険 | [居宅サービス計画作成依頼の届出を一括登録](#kikan-kaigo-careplan) | 中級 | `samples/141_kaigo_careplan.csv` |
| 基幹系：介護保険 | [住所地特例の施設入所・退所の届出をまとめて入力する](#kikan-kaigo-jusho) | 中級 | `samples/303_kaigo_jusho.csv` |
| 基幹系：介護保険 | [高額介護サービス費の支給申請をまとめて入力する](#kikan-kaigo-kogaku) | 中級 | `samples/304_kaigo_kogaku.csv` |
| 基幹系：介護保険 | [月ごとの介護サービスの利用状況（給付実績）を照会する](#kikan-kaigo-kyufu) | 初級 | `samples/305_kaigo_kyufu.csv` |
| 基幹系：介護保険 | [認定調査の日程と調査員をまとめて登録する](#kikan-kaigo-chosa) | 中級 | `samples/306_kaigo_chosa.csv` |
| 基幹系：介護保険 | [主治医意見書の依頼日と届いた日を照会して、催促の対象を洗い出す](#kikan-kaigo-iken) | 中級 | `samples/307_kaigo_iken.csv` |
| 基幹系：税務 | [住民税申告書の入力（所得・控除）](#kikan-zeimu-shinkoku) | 上級 | `samples/30_zeimu_shinkoku.csv` |
| 基幹系：税務 | [課税（所得）証明の発行前照会と画面控え](#kikan-zeimu-shomei) | 初級 | `samples/31_zeimu_shomei.csv` |
| 基幹系：税務 | [特別徴収から普通徴収への異動届を一括入力](#kikan-zeimu-tokucho) | 中級 | `samples/32_zeimu_tokucho.csv` |
| 基幹系：税務 | [固定資産税の名寄せを照会して、課税標準額と税額を記録](#kikan-zeimu-kotei) | 初級 | `samples/142_zeimu_kotei.csv` |
| 基幹系：税務 | [軽自動車税の廃車・名義変更の申告を一括入力](#kikan-zeimu-keiji) | 中級 | `samples/143_zeimu_keiji.csv` |
| 基幹系：税務 | [給与支払報告書（紙で届いたもの）をまとめて入力する](#kikan-zeimu-kyuyo) | 中級 | `samples/308_zeimu_kyuyo.csv` |
| 基幹系：税務 | [住民税の税額と課税・非課税の区分を照会する](#kikan-zeimu-kazei) | 初級 | `samples/309_zeimu_kazei.csv` |
| 基幹系：税務 | [家屋の新築・滅失をまとめて入力する（固定資産税）](#kikan-zeimu-kotei-ido) | 上級 | `samples/310_zeimu_kaoku.csv` |
| 基幹系：税務 | [土地の評価額と課税標準額を照会して、評価証明の控えを作る](#kikan-zeimu-hyoka) | 中級 | `samples/311_zeimu_hyoka.csv` |
| 基幹系：税務 | [法人市民税の申告書をまとめて入力する](#kikan-zeimu-hojin) | 中級 | `samples/312_zeimu_hojin.csv` |
| 基幹系：税務 | [納税管理人の届出をまとめて登録する](#kikan-zeimu-nouzei-kanri) | 中級 | `samples/313_zeimu_kanrinin.csv` |
| 基幹系：住民情報（宛名） | [返戻郵便の宛先を照会して現住所を記録](#kikan-atena-henrei) | 初級 | `samples/33_atena_henrei.csv` |
| 基幹系：住民情報（宛名） | [送付先（宛名）の一括登録](#kikan-atena-sofusaki) | 中級 | `samples/34_atena_sofusaki.csv` |
| 基幹系：住民情報（宛名） | [氏名カナと生年月日で検索して、宛名番号を調べる](#kikan-atena-kana) | 初級 | `samples/144_atena_kana.csv` |
| 基幹系：住民情報（宛名） | [宛名番号から郵便番号・住所・氏名を読み取って、送付用の住所録を作る](#kikan-atena-address-book) | 初級 | `samples/145_atena_address.csv` |
| 基幹系：住民情報（宛名） | [電話番号などの連絡先をまとめて更新する](#kikan-atena-renraku) | 中級 | `samples/146_atena_renraku.csv` |
| 基幹系：住民情報（宛名） | [支援措置（DV等）の対象者に、交付制限の印をまとめて付ける](#kikan-atena-dv) | 上級 | `samples/314_atena_dv.csv` |
| 基幹系：住民情報（宛名） | [宛名番号から、送付停止・送付先の設定があるかを照会する](#kikan-atena-jyogai) | 初級 | `samples/315_atena_teishi.csv` |
| 基幹系：住民情報（宛名） | [還付・給付の振込口座（公金受取口座以外）をまとめて登録する](#kikan-atena-kouza) | 中級 | `samples/316_atena_kouza.csv` |
| 基幹系：住民情報（宛名） | [法人の宛名（所在地・代表者）を照会する](#kikan-atena-houjin) | 初級 | `samples/317_atena_houjin.csv` |
| 基幹系：住民基本台帳 | [給付対象者の住民登録状況（転出・死亡）をまとめて確認](#kikan-juki-joukyou) | 中級 | `samples/35_juki_joukyou.csv` |
| 基幹系：住民基本台帳 | [住民票の写し等の交付記録を一括入力](#kikan-juki-koufu) | 中級 | `samples/36_juki_koufu.csv` |
| 基幹系：住民基本台帳 | [世帯の人数と世帯主を照会して、給付の世帯一覧を作る](#kikan-juki-setai) | 初級 | `samples/147_juki_setai.csv` |
| 基幹系：住民基本台帳 | [住所と生年月日が届出と一致するかを照会して確かめる](#kikan-juki-honnin) | 中級 | `samples/148_juki_honnin.csv` |
| 基幹系：住民基本台帳 | [転居届の受付内容を入力して、確認のあと登録](#kikan-juki-tenkyo) | 上級 | `samples/149_juki_tenkyo.csv` |
| 基幹系：住民基本台帳 | [転入届の受付内容を入力して、確認のあと登録する](#kikan-juki-tennyu) | 上級 | `samples/318_juki_tennyu.csv` |
| 基幹系：住民基本台帳 | [転出届（郵送・オンライン）の受付内容を入力する](#kikan-juki-tenshutsu) | 中級 | `samples/319_juki_tenshutsu.csv` |
| 基幹系：住民基本台帳 | [戸籍の附票の記載と住民票が一致しているかを照会する](#kikan-juki-kosekifuhyo) | 中級 | `samples/320_juki_fuhyo.csv` |
| 基幹系：住民基本台帳 | [実態調査の対象者の住民票の状態と最後の届出を照会する](#kikan-juki-jitsutai) | 中級 | `samples/321_juki_jitsutai.csv` |
| 基幹系：住民基本台帳 | [印鑑登録の申請をまとめて入力して、登録番号を記録する](#kikan-juki-inkan) | 中級 | `samples/322_juki_inkan.csv` |
| 基幹系：収納管理 | [納付状況を照会して未納額を記録](#kikan-shuno-joukyou) | 初級 | `samples/37_shuno_joukyou.csv` |
| 基幹系：収納管理 | [手入力が必要な入金の消込登録](#kikan-shuno-keshikomi) | 中級 | `samples/38_shuno_keshikomi.csv` |
| 基幹系：収納管理 | [口座振替依頼書の一括登録](#kikan-shuno-kofuri) | 中級 | `samples/39_shuno_kofuri.csv` |
| 基幹系：収納管理 | [過誤納金（還付）の対象を照会して、還付額と口座の有無を記録](#kikan-shuno-kanpu) | 初級 | `samples/150_shuno_kanpu.csv` |
| 基幹系：収納管理 | [納付書を1件ずつ再発行して印刷する](#kikan-shuno-saihakko) | 中級 | `samples/151_shuno_saihakko.csv` |
| 基幹系：収納管理 | [納税証明の発行前に、税目ごとの納付状況と未納の有無を照会する](#kikan-shuno-nouzei-shomei) | 初級 | `samples/323_shuno_shomei.csv` |
| 基幹系：収納管理 | [過誤納金の充当をまとめて登録する](#kikan-shuno-jutou) | 上級 | `samples/324_shuno_jutou.csv` |
| 基幹系：収納管理 | [口座振替の開始・停止の結果（金融機関からの返送）を入力する](#kikan-shuno-kofuri-kaishi) | 中級 | `samples/325_shuno_kofuri_kekka.csv` |
| 基幹系：収納管理 | [口座振替ができなかった方の、税目と振替日を照会する](#kikan-shuno-furikae-funou) | 初級 | `samples/326_shuno_funou.csv` |
| 基幹系：収納管理 | [入金日ごとの入金件数と金額を照会して、日計表と照らし合わせる](#kikan-shuno-kobetsu-nyukin) | 初級 | `samples/327_shuno_nyukin.csv` |
| 基幹系：滞納管理 | [交渉（折衝）経過記録の一括登録](#kikan-tainou-kousho) | 中級 | `samples/40_tainou_kousho.csv` |
| 基幹系：滞納管理 | [分納誓約の登録と誓約番号の記録](#kikan-tainou-bunno) | 上級 | `samples/41_tainou_bunno.csv` |
| 基幹系：滞納管理 | [財産調査の照会文書を Word で一括作成](#kikan-tainou-zaisan) | 中級 | `samples/42_tainou_zaisan.csv` |
| 基幹系：滞納管理 | [滞納額と最後の交渉日を照会して、催告の対象を洗い出す](#kikan-tainou-list) | 初級 | `samples/152_tainou_list.csv` |
| 基幹系：滞納管理 | [金融機関からの預金調査の回答を一括入力](#kikan-tainou-yokin) | 中級 | `samples/153_tainou_yokin.csv` |
| 基幹系：滞納管理 | [差押えの執行の記録を入力する（確認つき）](#kikan-tainou-sashiosae) | 上級 | `samples/328_tainou_sashiosae.csv` |
| 基幹系：滞納管理 | [催告書を送った記録をまとめて付ける](#kikan-tainou-saikoku) | 中級 | `samples/329_tainou_saikoku.csv` |
| 基幹系：滞納管理 | [時効が近い滞納を照会して、時効の日と滞納額を記録する](#kikan-tainou-jikou) | 中級 | `samples/330_tainou_jikou.csv` |
| 基幹系：滞納管理 | [執行停止の決議をまとめて入力する](#kikan-tainou-teishi) | 上級 | `samples/331_tainou_teishi.csv` |
| 基幹系：滞納管理 | [分納誓約どおりに払われているかを照会して、遅れている方を洗い出す](#kikan-tainou-bunno-check) | 初級 | `samples/332_tainou_bunno_check.csv` |
| 基幹系：子ども・子育て | [児童手当の認定請求（出生・転入）をまとめて入力する](#kikan-kodomo-jidouteate) | 中級 | `samples/340_kodomo_jidou.csv` |
| 基幹系：子ども・子育て | [児童手当の受給者の、支給額と次の支払月を照会する](#kikan-kodomo-jidou-check) | 初級 | `samples/341_kodomo_jidou_check.csv` |
| 基幹系：子ども・子育て | [こども医療費の受給資格をまとめて登録して、受給者証の番号を記録する](#kikan-kodomo-iryou) | 中級 | `samples/342_kodomo_iryou.csv` |
| 基幹系：子ども・子育て | [こども医療費の払い戻し（償還払い）の申請を入力する](#kikan-kodomo-iryou-shokan) | 中級 | `samples/343_kodomo_shokan.csv` |
| 基幹系：子ども・子育て | [保育所の入所申込みを入力して、利用調整の点数を記録する](#kikan-kodomo-hoiku-moushikomi) | 上級 | `samples/344_kodomo_hoiku.csv` |
| 基幹系：子ども・子育て | [乳幼児健診の受診状況を照会して、未受診の子を洗い出す](#kikan-kodomo-kenshin) | 初級 | `samples/345_kodomo_kenshin.csv` |
| 基幹系：後期高齢者医療 | [後期高齢者医療の資格取得（75歳到達・転入）の届出を入力する](#kikan-kouki-shikaku) | 中級 | `samples/346_kouki_shikaku.csv` |
| 基幹系：後期高齢者医療 | [後期高齢者医療の保険料額と徴収の方法を照会する](#kikan-kouki-hokenryo) | 初級 | `samples/347_kouki_hokenryo.csv` |
| 基幹系：後期高齢者医療 | [後期高齢者医療の葬祭費の申請を入力する](#kikan-kouki-sousai) | 中級 | `samples/348_kouki_sousai.csv` |
| 基幹系：後期高齢者医療 | [負担区分（限度額の区分）と、交付した証の状況を照会する](#kikan-kouki-gendo) | 初級 | `samples/349_kouki_gendo.csv` |
| 基幹系：後期高齢者医療 | [75歳の誕生日が近い方へ、資格の案内状を出す準備をする（メール下書き）](#kikan-kouki-touta) | 初級 | `samples/350_kouki_touta.csv` |
| 基幹系：国民年金 | [国民年金の資格取得（20歳・退職）の届出を入力する](#kikan-nenkin-shikaku) | 中級 | `samples/351_nenkin_shikaku.csv` |
| 基幹系：国民年金 | [国民年金保険料の免除・納付猶予の申請を入力する](#kikan-nenkin-menjo) | 中級 | `samples/352_nenkin_menjo.csv` |
| 基幹系：国民年金 | [学生納付特例の申請を入力する](#kikan-nenkin-gakusei) | 初級 | `samples/353_nenkin_gakusei.csv` |
| 基幹系：国民年金 | [国民年金の資格の種別と、免除の状況を照会する](#kikan-nenkin-check) | 初級 | `samples/354_nenkin_check.csv` |
| 基幹系：国民年金 | [年金の請求書を受け付けた記録を、受付台帳に書く](#kikan-nenkin-kyufu-log) | 初級 | `samples/355_nenkin_log.csv` |
| 基幹系：横断活用 | [1人ずつ国保・介護・収納を横断照会して一覧にする](#kikan-cross-check) | 上級 | `samples/43_kikan_cross.csv` |
| 基幹系：横断活用 | [住民登録と課税状況を照会して、給付金の対象かを判定する](#kikan-cross-kyufu) | 上級 | `samples/154_cross_kyufu.csv` |
| 基幹系：横断活用 | [おくやみ窓口：亡くなった方の各業務の状況をまとめて照会](#kikan-cross-okuyami) | 上級 | `samples/155_cross_okuyami.csv` |
| 基幹系：横断活用 | [照会した値を、元の Excel 台帳の同じ行へ書き戻す](#kikan-cross-excel) | 中級 | `samples/156_cross_excel.csv` |
| 基幹系：横断活用 | [基幹系で調べた住所を、福祉システムの画面へ転記する](#kikan-cross-transfer) | 上級 | `samples/157_cross_transfer.csv` |
| 基幹系：横断活用 | [座標合わせなし：欄の名前で照会して、値を名前で読み取る](#kikan-field-lookup) | 初級 | `samples/158_field_lookup.csv` |
| 基幹系：横断活用 | [転出する方の、各業務の手続き残り（国保・介護・税・児童手当）をまとめて照会する](#kikan-cross-tenshutsu) | 中級 | `samples/333_cross_tenshutsu.csv` |
| 基幹系：横断活用 | [生活に困っている方の支援につなぐため、税・国保・水道の滞納をまとめて照会する](#kikan-cross-hinkon) | 上級 | `samples/334_cross_hinkon.csv` |
| 基幹系：横断活用 | [災害のあと、被災した世帯の世帯員と課税状況をまとめて照会する](#kikan-cross-saigai) | 中級 | `samples/335_cross_saigai.csv` |
| 基幹系：横断活用 | [見張りつき照会：お知らせ・該当なし・セッション切れがいつ出ても対処する](#watch-kikan-guard) | 上級 | `samples/385_kikan_guard.csv` |
| 庶務事務システム | [年次休暇の申請を一括入力](#shomu-nenkyu) | 初級 | `samples/44_shomu_nenkyu.csv` |
| 庶務事務システム | [時間外勤務の事前申請を一括入力](#shomu-chokin) | 中級 | `samples/45_shomu_chokin.csv` |
| 庶務事務システム | [打刻漏れ（出退勤時刻）の修正申請を一括入力](#shomu-dakoku) | 中級 | `samples/46_shomu_dakoku.csv` |
| 庶務事務システム | [職員ごとの休暇残日数・時間外勤務時間を照会して一覧化](#shomu-zan) | 初級 | `samples/47_shomu_zan.csv` |
| 庶務事務システム | [時間外勤務の実績報告を一括入力](#shomu-jisseki) | 中級 | `samples/48_shomu_jisseki.csv` |
| 庶務事務システム | [夏季休暇などの特別休暇を申請](#shomu-tokkyu) | 初級 | `samples/49_shomu_tokkyu.csv` |
| 庶務事務システム | [週休日の振替を申請](#shomu-furikae) | 中級 | `samples/50_shomu_furikae.csv` |
| 庶務事務システム | [出張（旅行命令）を申請](#shomu-ryoko) | 中級 | `samples/51_shomu_ryoko.csv` |
| 庶務事務システム | [時間外勤務時間の月累計・年累計を職員ごとに確認](#shomu-chokin-check) | 中級 | `samples/52_shomu_chokin_check.csv` |
| 庶務事務システム | [出勤簿（月の勤務実績）を職員ごとに画面保存](#shomu-shukkinbo) | 初級 | `samples/53_shomu_shukkinbo.csv` |
| 庶務事務システム | [承認待ちの申請を1件ずつ確認して承認](#shomu-shonin) | 上級 | `samples/54_shomu_shonin.csv` |
| 庶務事務システム | [通勤手当の届出（経路・距離）を入力する](#shomu-tsukin) | 中級 | `samples/336_shomu_tsukin.csv` |
| 庶務事務システム | [扶養手当の届出（扶養親族の追加・削除）を入力する](#shomu-fuyou) | 中級 | `samples/337_shomu_fuyou.csv` |
| 庶務事務システム | [研修の受講申込みを、職員ごとにまとめて登録する](#shomu-kenshu) | 初級 | `samples/338_shomu_kenshu.csv` |
| 庶務事務システム | [出張の旅費の精算状況を、旅行命令の番号ごとに照会する](#shomu-ryohi-check) | 初級 | `samples/339_shomu_ryohi.csv` |
| 人事給与システム | [人事異動（所属・職）の発令をまとめて入力する](#jinji-ido) | 中級 | `samples/377_jinji_ido.csv` |
| 人事給与システム | [職員ごとの給料表・級・号給を照会して一覧にする](#jinji-kyuyo-check) | 初級 | `samples/378_jinji_kyuyo.csv` |
| 人事給与システム | [会計年度任用職員の任用（勤務条件）をまとめて登録する](#jinji-kaikei-nendo) | 中級 | `samples/379_jinji_kaikei.csv` |
| 人事給与システム | [年末調整の申告（保険料控除など）をまとめて入力する](#jinji-nenmatsu) | 中級 | `samples/380_jinji_nenmatsu.csv` |
| 人事給与システム | [職員ごとの時間外勤務手当の単価と、今月の支給額を照会する](#jinji-chokin-tanka) | 初級 | `samples/381_jinji_tanka.csv` |
| 契約・入札システム | [入札の案件（工事・委託）をまとめて登録する](#keiyaku-anken) | 中級 | `samples/372_keiyaku_anken.csv` |
| 契約・入札システム | [入札の結果（落札者・落札額）をまとめて入力する](#keiyaku-kekka) | 中級 | `samples/373_keiyaku_kekka.csv` |
| 契約・入札システム | [業者の入札参加資格（等級・有効期限）を照会する](#keiyaku-shikaku) | 初級 | `samples/374_keiyaku_shikaku.csv` |
| 契約・入札システム | [契約の変更（金額・工期）をまとめて入力する](#keiyaku-henkou) | 上級 | `samples/375_keiyaku_henkou.csv` |
| 契約・入札システム | [工期・履行期限が近い契約の、担当課へ確認メールを下書きする](#keiyaku-kouki-remind) | 初級 | `samples/376_keiyaku_remind.csv` |
| 戸籍システム | [出生届の内容を入力して、確認のあと仮登録する](#koseki-shussei) | 上級 | `samples/362_koseki_shussei.csv` |
| 戸籍システム | [届出の受付番号ごとに、処理の状況（審査・記載・送付）を照会する](#koseki-uketsuke-check) | 初級 | `samples/363_koseki_check.csv` |
| 戸籍システム | [戸籍証明の郵送請求を受け付けた記録を、台帳に書く](#koseki-shomei-log) | 初級 | `samples/364_koseki_log.csv` |
| 戸籍システム | [死亡届の内容を入力して、確認のあと仮登録する](#koseki-shibou) | 上級 | `samples/365_koseki_shibou.csv` |
| 戸籍システム | [戸籍の附票の記載と、住民票の住所が合っているかを照会する](#koseki-fuhyo-tsuchi) | 中級 | `samples/366_koseki_fuhyo.csv` |
| 選挙システム | [選挙人名簿に載っているか（登録の状況）を照会する](#senkyo-meibo) | 初級 | `samples/367_senkyo_meibo.csv` |
| 選挙システム | [期日前投票の受付をまとめて入力する](#senkyo-kijitsumae) | 中級 | `samples/368_senkyo_kijitsumae.csv` |
| 選挙システム | [不在者投票の請求を入力して、用紙の発送を記録する](#senkyo-fuzai) | 中級 | `samples/369_senkyo_fuzai.csv` |
| 選挙システム | [投票所の事務従事者へ、従事の案内メールを下書きする](#senkyo-jimu-jyuji) | 初級 | `samples/370_senkyo_jyuji.csv` |
| 選挙システム | [投票所ごとの投票者数を、時刻別の速報表に書く](#senkyo-sokuhou) | 初級 | `samples/371_senkyo_sokuhou.csv` |

## 入門・Windows

<a id="basic-notepad"></a>

### はじめての1本：メモ帳にCSVを入力（初級）

メモ帳を自動で開いて、CSVの「氏名・フリガナ・電話番号」を1行ずつ入力します。RPAの基本「開く→切り替える→貼り付ける→キーを押す」が全部入っています。

- **こんな時に:** まず動きを見てみたいとき。ここで流れをつかめば、ほかのテンプレートも読めるようになります。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/01_basic_meibo.csv`（列: `氏名`・`フリガナ`・`電話番号`）

**準備**

- 特になし（メモ帳は自動で開きます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `はじめての1本！メモ帳を自動で開いて、CSVを1行ずつ入力するよ。▶実行を押して見ていてね` |  |
| 2 | `GROUP_START` グループ | `準備（最初の1行だけ）` | 最初の1行だけ |
| 3 | `RUN` アプリ起動 | `notepad.exe` |  |
| 4 | `WAIT` 待機 | `2000` |  |
| 5 | `GROUP_END` グループ終了 |  |  |
| 6 | `SWITCH` ウィンドウ切替 | `メモ帳` |  |
| 7 | `GROUP_START` グループ | `1行ぶんの入力` |  |
| 8 | `CSV` CSV列を貼付 | `1` |  |
| 9 | `KEY` キー送信 | `{TAB}` |  |
| 10 | `CSV` CSV列を貼付 | `2` |  |
| 11 | `KEY` キー送信 | `{TAB}` |  |
| 12 | `CSV` CSV列を貼付 | `3` |  |
| 13 | `KEY` キー送信 | `{ENTER}` |  |
| 14 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- CSVの列を増やしたら、CSVブロックとTABブロックを追加します
- 区切りをカンマにしたいときは KEY {TAB} を TEXT「,」に変えます

**応用・発見のヒント**

- メモ帳の代わりに社内システムの入力画面に向ければ、そのまま入力ロボットになります

**見本CSV（先頭3行）**

| 氏名 | フリガナ | 電話番号 |
| --- | --- | --- |
| 見本 太郎 | ミホン タロウ | 000-0000-0001 |
| 試験 花子 | シケン ハナコ | 000-0000-0002 |
| 練習 一郎 | レンシュウ イチロウ | 000-0000-0003 |

<a id="letters-notepad"></a>

### 差し込み文章の量産（メモ帳）（初級）

「{{氏名}} 様」のような差し込み文字を使って、1人1通のお知らせ文を一気に作ります。今日の日付（和暦）も自動で入ります。

- **こんな時に:** 受付番号の案内、日程のお知らせなど、名前と数字だけが違う文章をたくさん作るとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/02_letters.csv`（列: `氏名`・`イベント名`・`受付番号`・`会場`）

**準備**

- 特になし（メモ帳は自動で開きます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `TEXTの中の {{氏名}} などに、CSVの同じ名前の列の値が入るよ（差し込み）` |  |
| 2 | `GROUP_START` グループ | `準備（最初の1行だけ）` | 最初の1行だけ |
| 3 | `RUN` アプリ起動 | `notepad.exe` |  |
| 4 | `WAIT` 待機 | `2000` |  |
| 5 | `GROUP_END` グループ終了 |  |  |
| 6 | `SWITCH` ウィンドウ切替 | `メモ帳` |  |
| 7 | `TEXT` 文字列貼付 | `{{氏名}} 様⏎⏎{{WAREKI}}⏎⏎このたびは「{{イベント名}}」にお申し込みいただき、ありがとうございます。⏎受付番号は {{受付番号}} です。当日は {{会場}} へお越しください。⏎⏎------------------------------------------------------------⏎` |  |

**カスタマイズのポイント**

- TEXTブロックの文章を自由に書き換えます。{{列名}} の部分にCSVの値が入ります
- 文章の中に {{WAREKI}}（令和の日付）や {{TODAY_JP}}（西暦の日付）も使えます

**応用・発見のヒント**

- メモ帳の代わりにメールの本文欄やグループウェアの投稿欄に向けても使えます
- 最後にSCREENSHOTを足すと、作った文章の控えを画像で残せます

**見本CSV（先頭3行）**

| 氏名 | イベント名 | 受付番号 | 会場 |
| --- | --- | --- | --- |
| 見本 太郎 | 市民健康講座 | A-001 | 第1会議室 |
| 試験 花子 | 市民健康講座 | A-002 | 第1会議室 |
| 練習 一郎 | 子育て相談会 | B-001 | 多目的ホール |

<a id="evidence-browser"></a>

### ページを順番に開いて画面を証跡保存（初級）

CSVに並べたURL（社内ポータルやシステムの照会ページ）を1つずつEdgeで開き、画面をPNGで保存します。

- **こんな時に:** 毎月の点検で「このページがこう表示されていた」という証跡（エビデンス）を残すとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/03_urls.csv`（列: `ページ名`・`URL`）

**準備**

- Microsoft Edge が使えること
- CSVのURLを、自分の職場のページに書き換えること（見本のURLは架空です）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見本のURLは架空だよ。CSVを自分の職場のページに書き換えてね` |  |
| 2 | `RUN` アプリ起動 | `msedge "{{URL}}"` |  |
| 3 | `WAIT` 待機 | `4000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `Edge` |  |
| 5 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「{{ページ名}}」（ウィンドウ）` |  |
| 6 | `KEY` キー送信 | `^w` |  |
| 7 | `WAIT` 待機 | `800` |  |

**カスタマイズのポイント**

- 読み込みが遅いページは WAIT を 4000→8000 などに増やします
- 画面全体を撮りたいときは SCREENSHOT の範囲を「画面全体」にします

**応用・発見のヒント**

- 保存先は ふじキュンのフォルダ\evidence\日付\ です。月ごとにフォルダを分けて保管すると監査対応がラクになります

**見本CSV（先頭3行）**

| ページ名 | URL |
| --- | --- |
| お知らせ一覧 | http://portal.example/info |
| 庁内掲示板 | http://portal.example/board |
| 施設予約状況 | http://portal.example/facility |

<a id="win-morning"></a>

### 朝の始業準備：いつものアプリ・フォルダ・ページをまとめて開く（初級）

CSVに並べたフォルダ・ファイル・Webページを、上から順に開きます（エクスプローラーに渡すので、URLは既定のブラウザ、ファイルはいつものアプリで開きます）。毎朝の「あれを開いて、これを開いて」がボタン1つになります。

- **こんな時に:** 出勤してすぐ、毎日同じ画面をいくつも開いているとき。⏰ 予定 で始業時刻に自動実行するのもおすすめです。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/68_morning.csv`（列: `種類`・`開くもの`・`メモ`）

**準備**

- CSVの「開くもの」を自分のアプリ・フォルダ・URLに書き換える（見本のURLは架空です）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `CSVの「開くもの」を上から順に開くよ。フォルダ・ファイル・URLなんでもOK` |  |
| 2 | `RUN` アプリ起動 | `explorer "{{開くもの}}"` |  |
| 3 | `WAIT` 待機 | `2500` |  |

**カスタマイズのポイント**

- 開く間隔は WAIT（2500＝2.5秒）で変えます
- 開くものを増やすときは、CSVに行を足すだけです
- アプリ（outlook.exe など）も開きたいときは、RUN をもう1つ足してアプリ名を直接書きます

**応用・発見のヒント**

- ⏰ 予定 に登録すると、PCの電源を入れてログインしたころに全部そろっています

**見本CSV（先頭3行）**

| 種類 | 開くもの | メモ |
| --- | --- | --- |
| フォルダ | C:\RPA作業 | 作業フォルダ |
| ページ | https://intra.example.jp/ | 庁内ポータル（架空） |
| ファイル | C:\RPA作業\台帳.xlsx | 毎日使う台帳 |

<a id="win-screenshot-now"></a>

### いまの画面を日時入りの名前で保存（ワンボタン証跡）（初級）

3秒待ってから、前に出ているウィンドウを「証跡_日時」の名前で画像保存します。待っている間に撮りたい画面を前に出してください。

- **こんな時に:** 操作の記録・問い合わせ用の画面控え・作業の証跡を、手早く残したいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/69_screenshot_now.csv`（列: `メモ`）

**準備**

- 特になし（画像はマクロのフォルダの rpa_screenshots に保存されます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `▶ を押したら3秒以内に、撮りたい画面を前に出してね` |  |
| 2 | `WAIT` 待機 | `3000` |  |
| 3 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「証跡_{{TIMESTAMP}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 画面全体を撮りたいときは SCREENSHOT の範囲を「画面全体」にします
- 待ち時間は WAIT（3000＝3秒）です

**応用・発見のヒント**

- CSVの行を増やすと、その回数だけ撮影します（WAIT を長くすると定点観測になります）

**見本CSV（先頭3行）**

| メモ |
| --- |
| 1行＝1枚撮ります |

<a id="win-notepad-save"></a>

### メモ帳に書いて、名前を付けて保存する（保存ダイアログの基本）（初級）

メモ帳を開いてCSVの内容を書き、「名前を付けて保存」の画面が出るのを待ってからファイル名を入れて保存します。保存ダイアログの扱いは、どのアプリでも同じ流れです。

- **こんな時に:** 「保存ダイアログが出るまで待つ」「同じ名前があったら上書きする」の基本を覚えたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/70_notepad_save.csv`（列: `件名`・`本文`）

**準備**

- 保存先フォルダ C:\RPA作業\メモ を作っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `notepad.exe` |  |
| 2 | `WAIT` 待機 | `2000` |  |
| 3 | `SWITCH` ウィンドウ切替 | `メモ帳` |  |
| 4 | `TEXT` 文字列貼付 | `{{本文}}` |  |
| 5 | `GROUP_START` グループ | `名前を付けて保存` |  |
| 6 | `KEY` キー送信 | `^s` |  |
| 7 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 8 | `TEXT` 文字列貼付 | `C:\RPA作業\メモ\{{件名}}.txt` |  |
| 9 | `KEY` キー送信 | `{ENTER}` |  |
| 10 | `WAIT` 待機 | `1500` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 12 | `GROUP_END` グループ終了 |  |  |
| 13 | `KEY` キー送信 | `^w` |  |
| 14 | `WAIT` 待機 | `800` |  |

**カスタマイズのポイント**

- 保存先と名前は TEXT の C:\RPA作業\メモ\{{件名}}.txt を変えます
- 上書きしたくないときは WINDOW_CHECK の押すキーを %n（いいえ）にします

**応用・発見のヒント**

- Word・Excel でも Ctrl+S／F12 → WAIT_FOR「名前を付けて保存」→ 名前 → Enter の流れは同じです

**見本CSV（先頭3行）**

| 件名 | 本文 |
| --- | --- |
| 見本の議事メモ | 本日の打合せで決まったこと：見本の内容 |
| 試験の作業メモ | あとで確認すること：見本の内容 |

<a id="win-lock-after"></a>

### 仕事終わり：作業フォルダをバックアップしてから画面をロック（中級）

作業フォルダを日付付きのフォルダへコピー（robocopy）し、終わったら Windows の画面をロックします。帰る前のボタン1つにどうぞ。

- **こんな時に:** 退庁前にバックアップを取る習慣をつけたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/71_lock_after.csv`（列: `元フォルダ`・`保存先`）

**準備**

- CSVの「元フォルダ」「保存先」を自分の場所に書き換える（保存先はネットワークドライブや外付けでも可）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `元フォルダを「保存先\今日の日付」へまるごとコピーしてから、画面をロックするよ` |  |
| 2 | `RUN` アプリ起動 | `cmd /c robocopy "{{元フォルダ}}" "{{保存先}}\{{YYYYMMDD}}" /E /R:1 /W:1` |  |
| 3 | `WAIT` 待機 | `20000` |  |
| 4 | `GROUP_START` グループ | `画面をロック（最後の1行だけ）` | 最後の1行だけ |
| 5 | `RUN` アプリ起動 | `rundll32.exe user32.dll,LockWorkStation` |  |
| 6 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- ロックしたくないときは、最後の RUN を無効化します
- コピーに時間がかかるときは WAIT（20000＝20秒）を長くします

**応用・発見のヒント**

- ⏰ 予定 で毎日17時半に動かせば、押し忘れもありません

**見本CSV（先頭3行）**

| 元フォルダ | 保存先 |
| --- | --- |
| C:\RPA作業 | D:\バックアップ |

<a id="win-secret-login"></a>

### パスワードを書かずにログインする（資格情報マネージャー）（初級）

ユーザー名とパスワードを Windows の資格情報マネージャーに登録しておき、ログイン画面に打ち込みます。マクロにもCSVにもパスワードを書かず、ログや実行結果にも残りません。

- **こんな時に:** 毎朝のシステムへのログインを自動にしたいけれど、パスワードをファイルに書きたくないとき。
- **対象ウィンドウ:** `ログイン`
- **見本CSV:** `samples/160_secret_login.csv`（列: `メモ`）

**準備**

- ログイン画面を開いておく（対象ウィンドウを、ログイン画面のタイトルに合わせる）
- 「パスワードを入力」のステップを開き、［🔑 登録・変更］でユーザー名とパスワードを登録する（登録名は見本の「業務システム」のままでもOK）。同じ画面の［🎯 画面を指す］でログイン画面を指して、入れてよい画面を決める（ほかの画面には入力しません）
- 欄の名前「ユーザーID」「パスワード」とボタン名「ログイン」を、［🎯 部品を指す］で自分の画面に合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `パスワードは Windows の資格情報マネージャーから入れるよ。最初に［🔑 登録・変更］で登録してね` |  |
| 2 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「ユーザーID」を選んで空にする` |  |
| 3 | `SECRET` パスワードを入力 | `🔑 「業務システム」のユーザー名を入力` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「パスワード」を選んで空にする` |  |
| 5 | `SECRET` パスワードを入力 | `🔑 「業務システム」のパスワードを入力` |  |
| 6 | `CLICK_NAME` 名前でクリック | `ログイン` |  |
| 7 | `WAIT` 待機 | `3000` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→緊急停止` |  |

**カスタマイズのポイント**

- ユーザー名の欄とパスワードの欄は、「欄に入力（名前で）」の文字を空にして欄を選ぶだけにし、そのあと「パスワードを入力」で打ち込みます
- 日本語入力（IME）がオンだと打ち込めないので、オフにしておきます

**応用・発見のヒント**

- ⏰ 予定 で始業時刻に動かすと、出勤したときにはログインが済んでいます
- パスワードを変えたら、［🔑 登録・変更］で登録し直すだけです（マクロは直しません）

**見本CSV（先頭3行）**

| メモ |
| --- |
| 1回だけ実行します |

<a id="fileop-practice"></a>

### 練習：ファイルのコピー・名前の変更・移動を体験する（初級）

ふじキュンのフォルダの中だけで、🗂 ファイルをコピー・移動・名前変更 を試します。見本CSVを「練習_ファイル操作」フォルダに人数分コピーし、「済_受付番号_氏名」に名前を変えて、最後の行でまとめて「済み」フォルダへ移します。

- **こんな時に:** ファイルの整理を自動にする前に、コピー・名前の変更・移動の動きと、ログ・実行結果CSVでの確かめ方を体験したいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/382_fileop_practice.csv`（列: `受付番号`・`氏名`）

**準備**

- 特になし（ふじキュンのフォルダの中に「練習_ファイル操作」フォルダを作って試します）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `ふじキュンのフォルダの中だけで試せるよ。コピー → 名前の変更 → まとめて移動 の順に動くよ` |  |
| 2 | `FILE_OP` ファイルをコピー・移動・名前変更 | `🗂 382_fileop_practice.csv をコピー → 練習_ファイル操作\{{YYYYMMDD}}\受…` |  |
| 3 | `FILE_OP` ファイルをコピー・移動・名前変更 | `🗂 受付_{{受付番号}}.csv を名前変更 → 済_{{受付番号}}_{{氏名}}.csv` |  |
| 4 | `RECORD` 結果に記録する | `🧾 結果の「できたファイル」に {{$できたファイル}}` |  |
| 5 | `GROUP_START` グループ | `まとめて移す（最後の1行だけ）` | 最後の1行だけ |
| 6 | `FILE_OP` ファイルをコピー・移動・名前変更 | `🗂 済_*.csv を移動 → 練習_ファイル操作\済み\{{YYYYMMDD}…` |  |
| 7 | `RECORD` 結果に記録する | `🧾 結果の「移したファイル」に {{$移したファイル}}` |  |
| 8 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 元のファイル・行き先を C:\ から始まるパスに書き換えれば、そのまま本番のファイル整理になります（C:\ などから始まらないパスは、ふじキュンのフォルダの中として扱います）
- 何度でも試せるように、行き先に同じ名前があるときは「上書きする」にしています。本番では「エラーにする（上書きしない）」がおすすめです

**応用・発見のヒント**

- 実行が終わったら、ふじキュンのフォルダの「練習_ファイル操作」をエクスプローラーで開いて、できたファイルを見てみましょう
- 最後の移動は「済_*.csv」のように * を使って、合うファイルをまとめて動かしています。移したファイルは変数 $移したファイル に「;」区切りで入るので、MAIL の添付にそのまま使えます

**見本CSV（先頭3行）**

| 受付番号 | 氏名 |
| --- | --- |
| 1001 | 見本 太郎 |
| 1002 | 試験 花子 |
| 1003 | 練習 一郎 |

<a id="watch-notepad-demo"></a>

### 見張り：いつ出るか分からない画面を自動で閉じて続ける（メモ帳で体験）（中級）

マクロの段の［👁 見張り］を体験します。2行目でわざと「名前を付けて保存」の画面を出すと、見張りがそれを見つけて Esc で閉じ、そのまま入力を続けます。

- **こんな時に:** 「お知らせ」や「接続が切れました」のように、いつ出るか分からない画面への備え方を、職場のシステムに触らずに試したいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/384_watch_demo.csv`（列: `メモ`）

**準備**

- 特になし（メモ帳は自動で開きます）
- マクロを作ったら、マクロの段の［👁 見張り（1）］を開いて、決めてある見張りを見てみましょう

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `2行目でわざと「名前を付けて保存」の画面を出すよ。見張りが Esc で閉じて、そのまま続けるのを見ていてね` |  |
| 2 | `GROUP_START` グループ | `準備（最初の1行だけ）` | 最初の1行だけ |
| 3 | `RUN` アプリ起動 | `notepad.exe` |  |
| 4 | `WAIT` 待機 | `2000` |  |
| 5 | `GROUP_END` グループ終了 |  |  |
| 6 | `SWITCH` ウィンドウ切替 | `メモ帳` |  |
| 7 | `CSV` CSV列を貼付 | `1` |  |
| 8 | `KEY` キー送信 | `{ENTER}` |  |
| 9 | `IF_START` もし〜なら | `❓ もし 「{{ROW}}」が「2」と等しい なら` |  |
| 10 | `COMMENT` コメント | `Ctrl+S で保存の画面をわざと出すよ（本当は、いつ出るか分からない画面のつもり）` |  |
| 11 | `KEY` キー送信 | `^s` |  |
| 12 | `WAIT` 待機 | `2000` |  |
| 13 | `IF_END` もし〜ならここまで |  |  |

**見張り**（マクロの段の［👁 見張り］に入ります。実行中、ステップの前に毎回このウィンドウが出ていないかを見ます）

| ウィンドウのタイトル | 出たら押すキー | そのあとの動き |
| --- | --- | --- |
| `名前を付けて保存` | `{ESC}` | キーを押して、そのまま続ける |

**カスタマイズのポイント**

- 見張るウィンドウは［👁 見張り］で変えます。職場のシステムなら「接続が切れました」「お知らせ」など、ときどき出る画面のタイトルの一部を入れます
- 出たときの動きは「止める」「エラーにする」「この行を打ち切って次の行へ」「キーを押して、そのまま続ける」「マクロを呼び出してから続ける」から選べます

**応用・発見のヒント**

- WINDOW_CHECK（ウィンドウ検知）は置いた場所で1回だけ調べますが、見張りはステップの前に毎回調べます。どこで出るか決まっている画面は WINDOW_CHECK、いつ出るか分からない画面は見張り、と使い分けます
- ログに「👁」の行が出るので、見張りが働いたことをあとから確かめられます

**見本CSV（先頭3行）**

| メモ |
| --- |
| 1行目：ふつうに入力するよ |
| 2行目：このあと保存の画面がわざと出るよ |
| 3行目：見張りが閉じてくれたので、続きを入力できたよ |

## ファイル・フォルダ操作

<a id="file-copy-list"></a>

### 一覧どおりにファイルをコピーする（初級）

CSVの「ファイル名」を、元のフォルダから送り先のフォルダへ1つずつコピーします（🗂 ファイルをコピー・移動・名前変更）。送り先に同じ名前があるときはコピーせず、結果に「既にある」と残します。

- **こんな時に:** 提出用・共有用のフォルダへ、必要なファイルだけを選んで集めたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/72_file_copy.csv`（列: `ファイル名`・`元フォルダ`・`送り先`）

**準備**

- CSVの「元フォルダ」「送り先」を自分の場所に書き換える（送り先のフォルダが無ければ作ります）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `IF_START` もし〜なら | `❓ もし 「{{送り先}}\{{ファイル名}}」というファイルがある なら` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 既にある（コピーしない）` |  |
| 3 | `ELSE` そうでなければ |  |  |
| 4 | `FILE_OP` ファイルをコピー・移動・名前変更 | `🗂 {{ファイル名}} をコピー → {{送り先}}\` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に コピーした` |  |
| 6 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 上書きしてよいときは、もし〜なら を外して、🗂 の「行き先に同じ名前のファイルがあるとき」を「上書きする」にします

**応用・発見のヒント**

- エクスプローラーでファイルを選んで「パスのコピー」→ Excel に貼ると、一覧づくりが速いです

**見本CSV（先頭3行）**

| ファイル名 | 元フォルダ | 送り先 |
| --- | --- | --- |
| 見本_申請書.pdf | C:\RPA作業\スキャン | C:\RPA作業\提出 |
| 試験_申請書.pdf | C:\RPA作業\スキャン | C:\RPA作業\提出 |

<a id="file-move-sort"></a>

### ファイルを年度・種類ごとのフォルダへ振り分ける（中級）

CSVの「振り分け先」のフォルダへ、ファイルを移動します（🗂 ファイルをコピー・移動・名前変更。フォルダが無ければ作ります）。たまったダウンロードやスキャンの整理に。

- **こんな時に:** 1つのフォルダにたまったファイルを、年度別・課別・種類別に片付けたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/73_move_sort.csv`（列: `ファイル名`・`元フォルダ`・`振り分け先`）

**準備**

- 念のため、元のフォルダのコピー（バックアップ）を取っておく
- CSVの「元フォルダ」「振り分け先」を書き換える

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `IF_START` もし〜なら | `❓ もし 「{{振り分け先}}\{{ファイル名}}」というファイルがある なら` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 振り分け先に同じ名前がある（移動しない）` |  |
| 3 | `ELSE` そうでなければ |  |  |
| 4 | `FILE_OP` ファイルをコピー・移動・名前変更 | `🗂 {{ファイル名}} を移動 → {{振り分け先}}\` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 移動した` |  |
| 6 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- コピーにしたいときは、🗂 の「すること」を「コピーする」にします

**応用・発見のヒント**

- ファイル名の一覧は「フォルダのファイル名一覧をExcelに貼る」テンプレートで作れます

**見本CSV（先頭3行）**

| ファイル名 | 元フォルダ | 振り分け先 |
| --- | --- | --- |
| R07_見本報告.xlsx | C:\RPA作業\受信 | C:\RPA作業\保管\令和7年度 |
| R08_試験報告.xlsx | C:\RPA作業\受信 | C:\RPA作業\保管\令和8年度 |

<a id="file-make-tree"></a>

### 年度・月・種類のフォルダ構成をまとめて作る（初級）

「年度\月\種類」の深いフォルダを、途中のフォルダごとまとめて作ります。年度はじめのフォルダ準備が一瞬で終わります。

- **こんな時に:** 毎年同じ構成のフォルダ（4月〜3月 × 書類の種類）を作っているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/74_make_tree.csv`（列: `年度`・`月`・`種類`）

**準備**

- 作成先 C:\RPA作業\文書 を自分の場所に書き換える

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `cmd /c if not exist "C:\RPA作業\文書\{{年度}}\{{月}}月\{{種類}}" mkdir "C:\RPA作業\文書\{{年度}}\{{月}}月\{{種類}}"` |  |
| 2 | `WAIT` 待機 | `400` |  |

**カスタマイズのポイント**

- CSVの行を増やせば、いくつでも作れます（Excelで月と種類を並べてからCSVで保存すると楽です）

**応用・発見のヒント**

- すでにあるフォルダは、そのまま残ります（中身は消えません）

**見本CSV（先頭3行）**

| 年度 | 月 | 種類 |
| --- | --- | --- |
| 令和8年度 | 04 | 申請書 |
| 令和8年度 | 04 | 決裁 |
| 令和8年度 | 05 | 申請書 |

<a id="file-date-prefix"></a>

### ファイル名の先頭に今日の日付を付ける（初級）

一覧のファイル名の前に「20261015_」のような日付を付けます（🗂 ファイルをコピー・移動・名前変更 の「名前を変える」）。版の管理や提出日の記録に。

- **こんな時に:** 同じ名前のファイルを日付で区別して残したいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/75_date_prefix.csv`（列: `ファイル名`）

**準備**

- 対象フォルダ C:\RPA作業\提出 を自分の場所に書き換える
- 念のためバックアップを取っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `IF_START` もし〜なら | `❓ もし 「C:\RPA作業\提出\{{ファイル名}…」というファイルがない なら` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「結果」に ファイルがない` |  |
| 3 | `ELSE` そうでなければ |  |  |
| 4 | `FILE_OP` ファイルをコピー・移動・名前変更 | `🗂 {{ファイル名}} を名前変更 → {{YYYYMMDD}}_{{ファイル名}}` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に {{YYYYMMDD}}_{{ファイル名}}` |  |
| 6 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 日付の形は {{YYYYMMDD}} の部分です（{{TIMESTAMP}} にすると時刻まで付きます）

**応用・発見のヒント**

- 「ファイル名を一覧どおりに一括変更」と組み合わせると、もっと自由に名前を付けられます

**見本CSV（先頭3行）**

| ファイル名 |
| --- |
| 見本_報告書.docx |
| 試験_集計表.xlsx |

<a id="file-copy-form"></a>

### 様式ファイルを人数分コピーして、名前を付けて配る（初級）

1つの様式（Excel・Word など）を、CSVの氏名ごとに「氏名_様式名」でコピーします（🗂 ファイルをコピー・移動・名前変更）。同じ名前がすでにあれば上書きせず飛ばします。

- **こんな時に:** 照会・調査で、職員ごと・課ごとに記入用ファイルを配りたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/76_copy_form.csv`（列: `氏名`）

**準備**

- 様式 C:\RPA作業\様式\調査票.xlsx を用意する（配布先フォルダ C:\RPA作業\配布 は無ければ作ります）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `IF_START` もし〜なら | `❓ もし 「C:\RPA作業\配布\{{氏名}}_調…」というファイルがある なら` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 既にある（飛ばした）` |  |
| 3 | `ELSE` そうでなければ |  |  |
| 4 | `FILE_OP` ファイルをコピー・移動・名前変更 | `🗂 調査票.xlsx をコピー → C:\RPA作業\配布\{{氏名}}_調査票.x…` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 作成` |  |
| 6 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 様式のパスは 🗂 の「元のファイル」、名前の付け方は「行き先」の {{氏名}}_調査票.xlsx の部分です

**応用・発見のヒント**

- コピーしたファイルを「宛先ごとに添付ファイル付きのメールを下書き」テンプレートで配れば、配布まで自動です

**見本CSV（先頭3行）**

| 氏名 |
| --- |
| 見本 太郎 |
| 試験 花子 |
| 練習 一郎 |

<a id="file-check-submitted"></a>

### 提出物がそろっているかを一覧で確認する（初級）

CSVの「提出者」ごとに、決まった名前のファイルがフォルダにあるかを調べ、実行結果CSVに「提出済み／未提出」を残します。画面は操作しません。

- **こんな時に:** 照会・調査の回答がそろったかを、フォルダを目で追わずに確認したいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/77_check_submitted.csv`（列: `課名`・`担当者`）

**準備**

- 回答の集まるフォルダ C:\RPA作業\回答 を自分の場所に書き換える
- ファイル名のルール（見本は「課名_回答.xlsx」）を決めておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `IF_START` もし〜なら | `❓ もし 「C:\RPA作業\回答\{{課名}}_回…」というファイルがある なら` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「状況」に 提出済み` |  |
| 3 | `ELSE` そうでなければ |  |  |
| 4 | `RECORD` 結果に記録する | `🧾 結果の「状況」に 未提出` |  |
| 5 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- ファイル名のルールは、もし〜なら の調べる値 C:\RPA作業\回答\{{課名}}_回答.xlsx の部分です

**応用・発見のヒント**

- 未提出の行だけ「督促メール」を作るようにすれば、催促まで自動になります（「期限が近い人にだけ督促メール」も参考に）

**見本CSV（先頭3行）**

| 課名 | 担当者 |
| --- | --- |
| 総務課 | 見本 太郎 |
| 財政課 | 試験 花子 |
| 税務課 | 練習 一郎 |

<a id="file-wait-arrival"></a>

### ファイルが届くまで待ってから処理する（中級）

決まった場所にファイルができるまで（最大10分）待ち、届いたら開きます。システムが出力するCSVや、他の人が置くファイルを待つときに。

- **こんな時に:** 「出力ボタンを押してからファイルができるまで」の時間が毎回違うとき。決まった秒数で待つより確実です。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/78_wait_arrival.csv`（列: `待つファイル`）

**準備**

- 待つファイルのパスをCSVに書く

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `ファイルができるまで、5秒おきに確かめるよ（最大10分）` |  |
| 2 | `LOOP_START` 繰り返し | `🔁 「{{待つファイル}}」というファイルがない あいだくり返す` |  |
| 3 | `WAIT` 待機 | `5000` |  |
| 4 | `LOOP_END` 繰り返しここまで |  |  |
| 5 | `IF_START` もし〜なら | `❓ もし 「{{待つファイル}}」というファイルがある なら` |  |
| 6 | `GROUP_START` グループ | `届いた` |  |
| 7 | `RUN` アプリ起動 | `"{{待つファイル}}"` |  |
| 8 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 届いた（{{NOW}}）` |  |
| 9 | `GROUP_END` グループ終了 |  |  |
| 10 | `ELSE` そうでなければ |  |  |
| 11 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 10分待っても届かなかった` |  |
| 12 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 最長の待ち時間は「繰り返し」の上限（120回 × 5秒 ＝ 10分）です
- 届いたあとの処理は「届いた」グループの中に書きます

**応用・発見のヒント**

- 夜間に ⏰ 予定 で動かし、朝までに届いたファイルを処理する使い方もできます

**見本CSV（先頭3行）**

| 待つファイル |
| --- |
| C:\RPA作業\出力\{{YYYYMMDD}}_一覧.csv |

<a id="file-list-to-excel"></a>

### フォルダのファイル名一覧を Excel に貼る（初級）

フォルダの中のファイル名を（dir コマンドで）クリップボードに写し、Excel の新しいブックに貼り付けます。名前の一覧づくりや、他のテンプレートのCSVづくりに。

- **こんな時に:** 「このフォルダに何があるか」を一覧にしたいとき。ファイル名の一括変更・コピーのCSVを作るときの下準備にも。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/79_list_to_excel.csv`（列: `フォルダ`）

**準備**

- CSVの「フォルダ」を自分の場所に書き換える
- Excelが入っていること

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `cmd /c dir /b /o:n "{{フォルダ}}" \| clip` |  |
| 2 | `WAIT` 待機 | `1500` |  |
| 3 | `RUN` アプリ起動 | `excel.exe` |  |
| 4 | `WAIT` 待機 | `6000` |  |
| 5 | `SWITCH` ウィンドウ切替 | `Excel` |  |
| 6 | `KEY` キー送信 | `{ESC}` |  |
| 7 | `WAIT` 待機 | `1000` |  |
| 8 | `KEY` キー送信 | `^n` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `KEY` キー送信 | `^v` |  |
| 11 | `WAIT` 待機 | `800` |  |

**カスタマイズのポイント**

- サブフォルダの中も含めたいときは dir に /s を足します（フルパスになります）

**応用・発見のヒント**

- 貼ったあとに「名前を付けて保存」で CSV（UTF-8）にすれば、そのまま他のテンプレートのCSVになります

**見本CSV（先頭3行）**

| フォルダ |
| --- |
| C:\RPA作業\スキャン |

<a id="file-search-name"></a>

### ファイル名に語句を含むファイルを探して一覧にする（初級）

フォルダの中（サブフォルダも含む）から、名前に語句を含むファイルを探し、場所の一覧をテキストに書き出してメモ帳で開きます。

- **こんな時に:** 「あのファイル、どこに保存したっけ」を、共有フォルダからまとめて探したいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/80_search_name.csv`（列: `探す場所`・`語句`）

**準備**

- CSVの「探す場所」と「語句」を書き換える
- 一覧の保存先 C:\RPA作業\検索結果 を作っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `SET_VAR` 変数に値を入れる | `📦 $一覧ファイル ← C:\RPA作業\検索結果\{{語句}}_{{TIMESTA…` |  |
| 2 | `RUN` アプリ起動 | `cmd /c dir /s /b "{{探す場所}}\*{{語句}}*" > "{{$一覧ファイル}}"` |  |
| 3 | `WAIT` 待機 | `3000` |  |
| 4 | `RUN` アプリ起動 | `notepad.exe "{{$一覧ファイル}}"` |  |
| 5 | `WAIT` 待機 | `1500` |  |

**カスタマイズのポイント**

- 拡張子でしぼるときは *{{語句}}* を *{{語句}}*.xlsx にします

**応用・発見のヒント**

- 語句を複数行にすれば、まとめて探して語句ごとの一覧ができます

**見本CSV（先頭3行）**

| 探す場所 | 語句 |
| --- | --- |
| C:\RPA作業 | 見本 |

<a id="file-zip"></a>

### フォルダを ZIP にまとめる（送付・保管用）（中級）

CSVのフォルダを1つずつ ZIP ファイルに圧縮します（PowerShell の Compress-Archive）。できあがるまで待ってから次へ進みます。

- **こんな時に:** 提出用・保管用に、フォルダをまとめて圧縮したいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/81_zip.csv`（列: `フォルダ`・`ZIP名`）

**準備**

- CSVの「フォルダ」と、保存先 C:\RPA作業\ZIP を用意する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `powershell -NoProfile -WindowStyle Hidden -Command "Compress-Archive -Path \"{{ARG:フォルダ}}\*\" -DestinationPath \"C:\RPA作業\ZIP\{{ARG:ZIP名}}.zip\" -Force"` |  |
| 2 | `LOOP_START` 繰り返し | `🔁 「C:\RPA作業\ZIP\{{ZIP名}…」というファイルがない あいだくり返す` |  |
| 3 | `WAIT` 待機 | `1000` |  |
| 4 | `LOOP_END` 繰り返しここまで |  |  |
| 5 | `WAIT` 待機 | `1000` |  |
| 6 | `IF_START` もし〜なら | `❓ もし 「C:\RPA作業\ZIP\{{ZIP名}…」というファイルがある なら` |  |
| 7 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 作成` |  |
| 8 | `ELSE` そうでなければ |  |  |
| 9 | `RECORD` 結果に記録する | `🧾 結果の「結果」に できなかった` |  |
| 10 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 同じ名前の ZIP は上書きされます（-Force）。残したいときは ZIP名に {{TIMESTAMP}} を足します

**応用・発見のヒント**

- できた ZIP を「宛先ごとに添付ファイル付きのメールを下書き」で送れます（パスワード付きにはなりません）

**見本CSV（先頭3行）**

| フォルダ | ZIP名 |
| --- | --- |
| C:\RPA作業\提出\総務課 | 総務課_提出 |
| C:\RPA作業\提出\財政課 | 財政課_提出 |

<a id="file-unzip"></a>

### 届いた ZIP をまとめて展開する（中級）

CSVの ZIP ファイルを、ZIPと同じ名前のフォルダへ1つずつ展開します（PowerShell の Expand-Archive）。

- **こんな時に:** 各課から届いた ZIP を、1つずつ右クリックして展開する手間を省きたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/82_unzip.csv`（列: `ZIP名`）

**準備**

- ZIP の置き場所 C:\RPA作業\受信 と、展開先 C:\RPA作業\展開 を用意する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `powershell -NoProfile -WindowStyle Hidden -Command "Expand-Archive -Path \"C:\RPA作業\受信\{{ARG:ZIP名}}.zip\" -DestinationPath \"C:\RPA作業\展開\{{ARG:ZIP名}}\" -Force"` |  |
| 2 | `WAIT` 待機 | `5000` |  |

**カスタマイズのポイント**

- パスワード付き ZIP は展開できません

**応用・発見のヒント**

- ファイル名の一覧は「フォルダのファイル名一覧をExcelに貼る」で作れます

**見本CSV（先頭3行）**

| ZIP名 |
| --- |
| 総務課_提出 |
| 財政課_提出 |

<a id="file-backup-folders"></a>

### 大事なフォルダを日付付きでバックアップする（初級）

CSVのフォルダを、保存先の「今日の日付」フォルダへまるごとコピーします（robocopy）。同じ日に何度実行しても、変わったファイルだけがコピーされます。

- **こんな時に:** 共有フォルダの作業データを、毎日・毎週バックアップしたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/83_backup.csv`（列: `元フォルダ`・`保存先`）

**準備**

- CSVの「元フォルダ」「保存先」を書き換える

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `cmd /c robocopy "{{元フォルダ}}" "{{保存先}}\{{YYYYMMDD}}" /E /R:1 /W:1` |  |
| 2 | `WAIT` 待機 | `15000` |  |

**カスタマイズのポイント**

- コピーに時間がかかるときは WAIT を長くします
- 日付ではなく1か所に上書きしたいときは \{{YYYYMMDD}} を消します

**応用・発見のヒント**

- ⏰ 予定 で毎週金曜に動かせば、バックアップの取り忘れがなくなります

**見本CSV（先頭3行）**

| 元フォルダ | 保存先 |
| --- | --- |
| C:\RPA作業\台帳 | D:\バックアップ\台帳 |
| C:\RPA作業\文書 | D:\バックアップ\文書 |

<a id="file-archive-old"></a>

### 古いファイルを保管フォルダへ移す（日数を指定）（中級）

指定した日数より前に更新されたファイルを、保管フォルダへ移します（forfiles コマンド）。消さずに移すので、あとから戻せます。

- **こんな時に:** 受信フォルダ・ダウンロードフォルダに古いファイルがたまっているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/84_archive_old.csv`（列: `対象フォルダ`・`保管フォルダ`・`日数`）

**準備**

- CSVの「対象フォルダ」「保管フォルダ」「日数」を書き換える
- 保管フォルダを作っておく
- 念のためバックアップを取っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `対象フォルダの、日数より前のファイルだけを保管フォルダへ移すよ` |  |
| 2 | `RUN` アプリ起動 | `forfiles /p "{{対象フォルダ}}" /d "-{{日数}}" /c "cmd /c if @isdir==FALSE move @path 0x22{{保管フォルダ}}0x22"` |  |
| 3 | `WAIT` 待機 | `5000` |  |

**カスタマイズのポイント**

- サブフォルダの中も対象にするときは forfiles に /s を足します

**応用・発見のヒント**

- ⏰ 予定 で月はじめに動かすと、フォルダがいつも片付いた状態になります

**見本CSV（先頭3行）**

| 対象フォルダ | 保管フォルダ | 日数 |
| --- | --- | --- |
| C:\RPA作業\受信 | C:\RPA作業\保管 | 30 |

<a id="file-merge-csv"></a>

### フォルダの CSV を1つのファイルにつなげる（中級）

フォルダの中の CSV をすべて、順番につなげて1つのファイルにします（copy /b）。各課から届いた同じ形式の集計を1つにまとめるときに。

- **こんな時に:** 同じ列の CSV がたくさんあり、Excel で1つずつ開いて貼り合わせているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/85_merge_csv.csv`（列: `集めるフォルダ`・`まとめ先`）

**準備**

- まとめる CSV だけを C:\RPA作業\集計 に集める（文字コードと列をそろえておく）
- まとめ先 C:\RPA作業\まとめ を作っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `cmd /c copy /b "{{集めるフォルダ}}\*.csv" "{{まとめ先}}\{{YYYYMMDD}}_まとめ.csv"` |  |
| 2 | `WAIT` 待機 | `3000` |  |
| 3 | `RUN` アプリ起動 | `explorer "{{まとめ先}}"` |  |
| 4 | `WAIT` 待機 | `1500` |  |

**カスタマイズのポイント**

- 見出し行もファイルの数だけ入るので、まとめたあと Excel のフィルターで見出しの行を消します

**応用・発見のヒント**

- まとめた CSV を「CSV ファイルを Excel のブックにする」で .xlsx にすると扱いやすくなります

**見本CSV（先頭3行）**

| 集めるフォルダ | まとめ先 |
| --- | --- |
| C:\RPA作業\集計 | C:\RPA作業\まとめ |

<a id="file-on-arrival"></a>

### フォルダにファイルが届いたら、自動で日付のフォルダへ移す（中級）

［⏰ 予定］の「フォルダにファイルが届いたとき」と組み合わせて使います。届いたファイル（{{$きっかけのファイル}}）を、今日の日付のフォルダへ移します。人がボタンを押さなくても動きます。

- **こんな時に:** スキャナーや他課から届くファイルを、届いたそばから整理したいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/162_on_arrival.csv`（列: `メモ`）

**準備**

- ［⏰ 予定］で、きっかけ「フォルダにファイルが届いたとき」・見張るフォルダ（例 C:\RPA作業\受信）・ファイル名（例 *.pdf）を決めて、このマクロを登録する
- ふじキュンを開いたままにしておく（開いているあいだだけ見張ります）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `IF_START` もし〜なら | `❓ もし 「{{$きっかけのファイル}}」が空っぽ なら` |  |
| 2 | `COMMENT` コメント | `（試し実行）きっかけのファイルがないので何もしないよ` |  |
| 3 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 試し実行` |  |
| 4 | `ELSE` そうでなければ |  |  |
| 5 | `FILE_OP` ファイルをコピー・移動・名前変更 | `🗂 {{$きっかけのファイル}} を移動 → C:\RPA作業\保管\{{YYYYMMDD}}…` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 移した: {{$移した先}}` |  |
| 7 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 移す先は 🗂 の「行き先」の C:\RPA作業\保管\{{YYYYMMDD}}\ を変えます（フォルダが無ければ作ります）
- 届いた CSV・Excel のデータを入力したいときは、予定の「届いたファイルをそのままデータにして実行する」をオンにします

**応用・発見のヒント**

- 試すときは、変数の {{$きっかけのファイル}} が空なので、メモの行を確かめるだけにしてね（実際は予定から動きます）

**見本CSV（先頭3行）**

| メモ |
| --- |
| 予定から1回ずつ動きます |

<a id="fileop-collect-mail"></a>

### 届いたPDFをまとめて送付用フォルダにコピーし、添付したメールの下書きを作る（中級）

受信フォルダの PDF を * でまとめて今日の日付の送付用フォルダへコピーし（🗂 ファイルをコピー・移動・名前変更）、コピーしたファイルをすべて添付したメールの下書きを Outlook に作ります。

- **こんな時に:** スキャンした書類や他課から届いた帳票を、毎日まとめて決まった相手に送っているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/383_collect_mail.csv`（列: `宛先`・`件名`）

**準備**

- 受信フォルダ C:\RPA作業\受信 と送付用フォルダ C:\RPA作業\送付 を自分の場所に書き換える（送付用フォルダは無ければ作ります）
- CSVの「宛先」「件名」を書き換える
- Outlook を使える PC で試す

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `FILE_OP` ファイルをコピー・移動・名前変更 | `🗂 *.pdf をコピー → C:\RPA作業\送付\{{YYYYMMDD}}…` |  |
| 2 | `MAIL` メールを作る・送る | `✉ {{宛先}} へ「{{件名}}（{{TODAY}}）」（Outlookの下書きに保存）` |  |
| 3 | `RECORD` 結果に記録する | `🧾 結果の「添付したファイル」に {{$添付}}` |  |

**カスタマイズのポイント**

- 送るファイルの種類は「元のファイル」の *.pdf の部分です（例: *.xlsx、申請書_*.pdf）
- 送ったあとの PDF を受信フォルダから消したいときは、「コピーする」を「移動する」にします
- 下書きを確かめずに送りたいときは、メールの「Outlook のとき」を「すぐに送信する」にします（最初は下書きで試してください）

**応用・発見のヒント**

- コピーしたファイルは変数 $添付 に「;」区切りで入り、メールの添付欄の {{$添付}} でそのまま全部添付されます
- PDF が1つも無いときは、コピーのところで止まります。［⏰ 予定］の「フォルダにファイルが届いたとき」と組み合わせると、届いたときだけ動かせます

**見本CSV（先頭3行）**

| 宛先 | 件名 |
| --- | --- |
| mihon@example.jp | 本日受付分の送付 |

## Excel

<a id="excel-ledger"></a>

### Excelの台帳に1行ずつ転記（初級）

開いているExcelの台帳に、CSVの内容を「A列の○行目」から順に転記します。ジャンプ（Ctrl+G）で書き込む行を毎回指定するので、途中で止めても行がずれません。

- **こんな時に:** 決まった書式の台帳・集計表（色や罫線つき）に、システムから出したデータを写すとき。
- **対象ウィンドウ:** `Excel`
- **見本CSV:** `samples/04_excel_ledger.csv`（列: `受付日`・`氏名`・`区分`・`金額`）

**準備**

- 転記先のExcelブックを開き、1行目に見出しがある状態にしておく
- 対象ウィンドウ「Excel」はタイトル末尾の「- Excel」に合わせています

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `Excelで転記先のブックを開いてから▶実行してね。1行目が見出しの想定だよ` |  |
| 2 | `GROUP_START` グループ | `書き込む行へジャンプ` |  |
| 3 | `KEY` キー送信 | `^g` |  |
| 4 | `WAIT` 待機 | `600` |  |
| 5 | `TEXT` 文字列貼付 | `A{{ROW+1}}` |  |
| 6 | `KEY` キー送信 | `{ENTER}` |  |
| 7 | `WAIT` 待機 | `300` |  |
| 8 | `GROUP_END` グループ終了 |  |  |
| 9 | `GROUP_START` グループ | `1行ぶん転記` |  |
| 10 | `CSV` CSV列を貼付 | `1` |  |
| 11 | `KEY` キー送信 | `{TAB}` |  |
| 12 | `CSV` CSV列を貼付 | `2` |  |
| 13 | `KEY` キー送信 | `{TAB}` |  |
| 14 | `CSV` CSV列を貼付 | `3` |  |
| 15 | `KEY` キー送信 | `{TAB}` |  |
| 16 | `CSV` CSV列を貼付 | `4` |  |
| 17 | `KEY` キー送信 | `{ENTER}` |  |
| 18 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 2行目以外から書き始めたいときは TEXT「A{{ROW+1}}」の +1 を変えます（例: 5行目からなら +4）
- 転記先の列が離れているときは KEY {TAB} を {TAB 2} などにします

**応用・発見のヒント**

- CSVの行番号 {{ROW}} を使ってセル番地を作るのがポイント。どの業務でも使える小ワザです

**見本CSV（先頭3行）**

| 受付日 | 氏名 | 区分 | 金額 |
| --- | --- | --- | --- |
| 2026/10/01 | 見本 太郎 | 新規 | 12000 |
| 2026/10/01 | 試験 花子 | 更新 | 8000 |
| 2026/10/02 | 練習 一郎 | 新規 | 15000 |

<a id="excel-form-save"></a>

### Excelの申請書様式に転記して1件ずつ別名保存（中級）

1枚ものの申請書（様式）の決まったセルにCSVの値を入れ、「申請番号_氏名.xlsx」の名前で1件ずつ保存します。

- **こんな時に:** 同じ様式を人数分つくるとき（交付決定通知の控え、調書、チェックシートなど）。
- **対象ウィンドウ:** `Excel`
- **見本CSV:** `samples/05_excel_form.csv`（列: `申請番号`・`氏名`・`住所`・`申請日`・`金額`）

**準備**

- 様式のブックを開いておく
- 保存先フォルダ C:\RPA作業\出力 を作っておく（無ければ「CSVの名前でフォルダを一括作成」テンプレートでも作れます）
- 様式のどのセルに何を入れるかを確認し、TEXT「C4」などのセル番地を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `様式のセル番地（C4・C5…）を自分の様式に合わせて変えてね` |  |
| 2 | `GROUP_START` グループ | `申請番号 → C4` |  |
| 3 | `KEY` キー送信 | `^g` |  |
| 4 | `WAIT` 待機 | `500` |  |
| 5 | `TEXT` 文字列貼付 | `C4` |  |
| 6 | `KEY` キー送信 | `{ENTER}` |  |
| 7 | `WAIT` 待機 | `300` |  |
| 8 | `CSV` CSV列を貼付 | `1` |  |
| 9 | `KEY` キー送信 | `{ENTER}` |  |
| 10 | `GROUP_END` グループ終了 |  |  |
| 11 | `GROUP_START` グループ | `氏名 → C5` |  |
| 12 | `KEY` キー送信 | `^g` |  |
| 13 | `WAIT` 待機 | `500` |  |
| 14 | `TEXT` 文字列貼付 | `C5` |  |
| 15 | `KEY` キー送信 | `{ENTER}` |  |
| 16 | `WAIT` 待機 | `300` |  |
| 17 | `CSV` CSV列を貼付 | `2` |  |
| 18 | `KEY` キー送信 | `{ENTER}` |  |
| 19 | `GROUP_END` グループ終了 |  |  |
| 20 | `GROUP_START` グループ | `住所 → C6` |  |
| 21 | `KEY` キー送信 | `^g` |  |
| 22 | `WAIT` 待機 | `500` |  |
| 23 | `TEXT` 文字列貼付 | `C6` |  |
| 24 | `KEY` キー送信 | `{ENTER}` |  |
| 25 | `WAIT` 待機 | `300` |  |
| 26 | `CSV` CSV列を貼付 | `3` |  |
| 27 | `KEY` キー送信 | `{ENTER}` |  |
| 28 | `GROUP_END` グループ終了 |  |  |
| 29 | `GROUP_START` グループ | `申請日 → F4 ／ 金額 → F5` |  |
| 30 | `KEY` キー送信 | `^g` |  |
| 31 | `WAIT` 待機 | `500` |  |
| 32 | `TEXT` 文字列貼付 | `F4` |  |
| 33 | `KEY` キー送信 | `{ENTER}` |  |
| 34 | `WAIT` 待機 | `300` |  |
| 35 | `CSV` CSV列を貼付 | `4` |  |
| 36 | `KEY` キー送信 | `{ENTER}` |  |
| 37 | `CSV` CSV列を貼付 | `5` |  |
| 38 | `KEY` キー送信 | `{ENTER}` |  |
| 39 | `GROUP_END` グループ終了 |  |  |
| 40 | `GROUP_START` グループ | `別名で保存` |  |
| 41 | `KEY` キー送信 | `{F12}` |  |
| 42 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大10秒待つ` |  |
| 43 | `TEXT` 文字列貼付 | `C:\RPA作業\出力\{{申請番号}}_{{氏名}}.xlsx` |  |
| 44 | `KEY` キー送信 | `{ENTER}` |  |
| 45 | `WAIT` 待機 | `1500` |  |
| 46 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 47 | `WAIT` 待機 | `1000` |  |
| 48 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- セル番地は「ジャンプ先」グループのTEXTで指定しています。様式に合わせて変えてください
- 上書き確認が出る環境向けに WINDOW_CHECK「名前を付けて保存の確認」を入れています。出ない環境では何もしません

**応用・発見のヒント**

- 最後に KEY ^p（印刷）を足すと「転記→保存→印刷」まで自動化できます（印刷画面の操作は環境に合わせて調整）

**見本CSV（先頭3行）**

| 申請番号 | 氏名 | 住所 | 申請日 | 金額 |
| --- | --- | --- | --- | --- |
| R08-0001 | 見本 太郎 | 見本市中央1-1-1 | 2026/10/01 | 50000 |
| R08-0002 | 試験 花子 | 見本市東町2-2-2 | 2026/10/02 | 30000 |
| R08-0003 | 練習 一郎 | 見本市西町3-3-3 | 2026/10/05 | 45000 |

<a id="excel-collect"></a>

### たくさんのExcelファイルから同じセルの値を集める（中級）

各課から集めた調査票（同じ様式のExcel）を1つずつ開き、決まったセル（例: D10の合計）をコピーして記録、閉じる…を繰り返します。結果は［↓ 実行結果CSV］で一覧になります。

- **こんな時に:** 照会・調査の回答集計。何十ファイルも開いてコピペする作業がなくなります。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/06_excel_collect.csv`（列: `ブック名`・`ファイルパス`）

**準備**

- CSVに「ブック名（拡張子なし）」と「ファイルパス」を並べる（dir /b などで一覧を作ると速い）
- 集めたいセル番地を確認する（見本は D10）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `ファイルを開く→セルの値をコピーして記録→閉じる、を繰り返すよ。結果は［↓ 実行結果CSV］で見てね` |  |
| 2 | `RUN` アプリ起動 | `"{{ファイルパス}}"` |  |
| 3 | `WAIT_FOR` ウィンドウ出現待ち | `「{{ブック名}}」を最大30秒待つ` |  |
| 4 | `WAIT` 待機 | `1500` |  |
| 5 | `GROUP_START` グループ | `値を読む（D10 → 合計）` |  |
| 6 | `KEY` キー送信 | `^g` |  |
| 7 | `WAIT` 待機 | `500` |  |
| 8 | `TEXT` 文字列貼付 | `D10` |  |
| 9 | `KEY` キー送信 | `{ENTER}` |  |
| 10 | `WAIT` 待機 | `300` |  |
| 11 | `COPY` コピーして変数へ | `合計` |  |
| 12 | `KEY` キー送信 | `{ESC}` |  |
| 13 | `GROUP_END` グループ終了 |  |  |
| 14 | `KEY` キー送信 | `^w` |  |
| 15 | `WAIT` 待機 | `1000` |  |
| 16 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Excel」が出たらn→そのまま続行` |  |
| 17 | `WAIT` 待機 | `800` |  |

**カスタマイズのポイント**

- セルを増やしたいときは「値を読む」グループを複製して、セル番地と項目名を変えます
- ファイルが保護ビューで開く場合は、信頼できる場所に置くか、先に保護ビューを解除する手順を足します

**応用・発見のヒント**

- COPYで記録した値は結果CSVの列になります。「提出された値の一覧表」がそのまま完成します

**見本CSV（先頭3行）**

| ブック名 | ファイルパス |
| --- | --- |
| 調査票_総務課 | C:\RPA作業\調査票\調査票_総務課.xlsx |
| 調査票_福祉課 | C:\RPA作業\調査票\調査票_福祉課.xlsx |
| 調査票_財政課 | C:\RPA作業\調査票\調査票_財政課.xlsx |

<a id="excel-to-system"></a>

### Excelの表を読みながら別の画面へ転記（CSV不要）（上級）

CSVを作らずに、開いているExcelの表から直接値をコピーして、別のアプリ（見本はメモ帳）へ貼り付けます。CSVには「読む行番号」だけを書きます。

- **こんな時に:** CSVに書き出すのが面倒なExcel台帳を、そのままシステムへ入力したいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/07_excel_rows.csv`（列: `行番号`）

**準備**

- 読み取り元のExcel（A列=氏名、B列=金額 の想定）を開いておく
- 貼り付け先のアプリ（見本はメモ帳）を開いておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `Excelの A{{行番号}}・B{{行番号}} を読んで、メモ帳に貼り付けるよ` |  |
| 2 | `SWITCH` ウィンドウ切替 | `Excel` |  |
| 3 | `GROUP_START` グループ | `Excelから読む` |  |
| 4 | `KEY` キー送信 | `^g` |  |
| 5 | `WAIT` 待機 | `500` |  |
| 6 | `TEXT` 文字列貼付 | `A{{行番号}}` |  |
| 7 | `KEY` キー送信 | `{ENTER}` |  |
| 8 | `WAIT` 待機 | `300` |  |
| 9 | `COPY` コピーして変数へ | `氏名` |  |
| 10 | `KEY` キー送信 | `{ESC}` |  |
| 11 | `KEY` キー送信 | `^g` |  |
| 12 | `WAIT` 待機 | `500` |  |
| 13 | `TEXT` 文字列貼付 | `B{{行番号}}` |  |
| 14 | `KEY` キー送信 | `{ENTER}` |  |
| 15 | `WAIT` 待機 | `300` |  |
| 16 | `COPY` コピーして変数へ | `金額` |  |
| 17 | `KEY` キー送信 | `{ESC}` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `SWITCH` ウィンドウ切替 | `メモ帳` |  |
| 20 | `GROUP_START` グループ | `貼り付け先へ書く` |  |
| 21 | `TEXT` 文字列貼付 | `{{$氏名}}` |  |
| 22 | `KEY` キー送信 | `{TAB}` |  |
| 23 | `TEXT` 文字列貼付 | `{{$金額}}` |  |
| 24 | `KEY` キー送信 | `{ENTER}` |  |
| 25 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 貼り付け先を社内システムにするときは SWITCH「メモ帳」をシステムのタイトルに変えます
- 読む列を増やすときは「読む」グループのセル番地とCOPYを増やし、貼り付け側で {{$項目名}} を使います

**応用・発見のヒント**

- {{$項目名}} を使うと「コピーした値を別の画面に貼る」がどこでもできます
- CSVの行番号列を 2〜200 にすれば200行ぶん処理できます

**見本CSV（先頭3行）**

| 行番号 |
| --- |
| 2 |
| 3 |
| 4 |

<a id="excel-csv-to-xlsx"></a>

### CSV ファイルを Excel のブック（.xlsx）にする（中級）

CSVを画面に出さずに Excel で開き、.xlsx 形式で保存し直します（Excel を PowerShell から動かします）。できあがるまで待ってから次へ進みます。

- **こんな時に:** システムから出力した CSV を、毎回 Excel で開いて「名前を付けて保存」しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/86_csv_to_xlsx.csv`（列: `元のCSV`・`保存先`）

**準備**

- Excel が入っていること
- CSVの「元のCSV」「保存先」を書き換える

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `powershell -NoProfile -WindowStyle Hidden -Command "$x=New-Object -ComObject Excel.Application; $x.DisplayAlerts=$false; $b=$x.Workbooks.Open({{ARG:元のCSV}}); $b.SaveAs({{ARG:保存先}},51); $b.Close($false); $x.Quit()"` |  |
| 2 | `LOOP_START` 繰り返し | `🔁 「{{保存先}}」というファイルがない あいだくり返す` |  |
| 3 | `WAIT` 待機 | `1000` |  |
| 4 | `LOOP_END` 繰り返しここまで |  |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に {{保存先}}` |  |

**カスタマイズのポイント**

- 保存先に同じ名前があると上書きされます

**応用・発見のヒント**

- 「フォルダの CSV を1つのファイルにつなげる」のあとに使うと、集計の下準備が全部自動になります

**見本CSV（先頭3行）**

| 元のCSV | 保存先 |
| --- | --- |
| C:\RPA作業\出力\一覧.csv | C:\RPA作業\出力\一覧.xlsx |

<a id="excel-to-csv"></a>

### Excel の表を CSV（UTF-8）で保存し直す（中級）

ブックの1枚目のシートを、画面に出さずに CSV（UTF-8）で保存します。ふじキュンや他のシステムに読み込ませる CSV を作るときに。

- **こんな時に:** Excel で作った名簿を、テンプレートの CSV として使いたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/87_excel_to_csv.csv`（列: `ブック`・`保存先`）

**準備**

- Excel 2016 以降（CSV UTF-8 で保存できる版）が入っていること
- ブックは閉じておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `powershell -NoProfile -WindowStyle Hidden -Command "$x=New-Object -ComObject Excel.Application; $x.DisplayAlerts=$false; $b=$x.Workbooks.Open({{ARG:ブック}},0,$true); $b.Worksheets.Item(1).Activate(); $b.SaveAs({{ARG:保存先}},62); $b.Close($false); $x.Quit()"` |  |
| 2 | `LOOP_START` 繰り返し | `🔁 「{{保存先}}」というファイルがない あいだくり返す` |  |
| 3 | `WAIT` 待機 | `1000` |  |
| 4 | `LOOP_END` 繰り返しここまで |  |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に {{保存先}}` |  |

**カスタマイズのポイント**

- 2枚目以降のシートにしたいときは Worksheets.Item(1) の数字を変えます

**応用・発見のヒント**

- 保存した CSV は、そのまま ▶ 実行 の CSV に指定できます

**見本CSV（先頭3行）**

| ブック | 保存先 |
| --- | --- |
| C:\RPA作業\名簿.xlsx | C:\RPA作業\名簿.csv |

<a id="excel-find-copy"></a>

### Excel の台帳で番号を検索して、横のセルの値を記録する（中級）

開いている台帳で Ctrl+F の検索を使って番号のセルへ移り、右どなりのセルの値をコピーして記録します。照会作業の下調べに。

- **こんな時に:** 台帳から番号に対応する氏名・金額などを、1件ずつ探して転記しているとき。
- **対象ウィンドウ:** `台帳`
- **見本CSV:** `samples/88_excel_find.csv`（列: `番号`）

**準備**

- 台帳のブックを Excel で開いておく（ウィンドウ名に「台帳」が入っていること）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `SWITCH` ウィンドウ切替 | `台帳` |  |
| 2 | `KEY` キー送信 | `^{HOME}` |  |
| 3 | `KEY` キー送信 | `^f` |  |
| 4 | `WAIT_FOR` ウィンドウ出現待ち | `「検索と置換」を最大10秒待つ` |  |
| 5 | `TEXT` 文字列貼付 | `{{番号}}` |  |
| 6 | `KEY` キー送信 | `{ENTER}` |  |
| 7 | `WAIT` 待機 | `800` |  |
| 8 | `KEY` キー送信 | `{ESC}` |  |
| 9 | `WAIT` 待機 | `300` |  |
| 10 | `KEY` キー送信 | `{RIGHT}` |  |
| 11 | `COPY` コピーして変数へ | `値` |  |
| 12 | `RECORD` 結果に記録する | `🧾 結果の「番号」に {{番号}}` |  |

**カスタマイズのポイント**

- 右へ何列ずれるかは KEY {RIGHT} の数で変えます
- 検索が見つからないと、元のセルの値をコピーします（結果を確かめてね）

**応用・発見のヒント**

- 画面を使わない「Excelのセルを読む」で済む場合は、そちらのほうが速くて確実です

**見本CSV（先頭3行）**

| 番号 |
| --- |
| R08-0001 |
| R08-0002 |

<a id="excel-write-back"></a>

### システムの画面から写した値を Excel の台帳へ書き戻す（中級）

照会画面で番号を検索し、表示された値をコピーして、画面を使わずに台帳ブックの同じ行へ書き込みます。

- **こんな時に:** 「システムで調べて Excel に書く」を行ったり来たりしているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/89_write_back.csv`（列: `番号`）

**準備**

- 照会画面を開き、番号の入力欄にカーソルを置いておく
- 書き込む台帳ブックは閉じておく（開いていると書き込めません）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `KEY` キー送信 | `^a` |  |
| 2 | `TEXT` 文字列貼付 | `{{番号}}` |  |
| 3 | `KEY` キー送信 | `{ENTER}` |  |
| 4 | `WAIT` 待機 | `2500` |  |
| 5 | `CLICK_NAME` 名前でクリック | `結果` |  |
| 6 | `WAIT` 待機 | `300` |  |
| 7 | `COPY` コピーして変数へ | `照会結果` |  |
| 8 | `EXCEL_WRITE` Excelのセルに書く | `🖊 台帳.xlsx の D{{ROW+1}} に {{$照会結果}} を書く` |  |
| 9 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「照会_{{番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- コピーする場所は CLICK_NAME（項目名）や CLICK_POS で合わせます
- 書き込む列は EXCEL_WRITE のセル番地 D{{ROW+1}} の D を変えます

**応用・発見のヒント**

- 書き込みのたびに保存されるので、途中で止めても続きから再開できます

**見本CSV（先頭3行）**

| 番号 |
| --- |
| R08-0001 |
| R08-0002 |
| R08-0003 |

<a id="excel-check-blank"></a>

### 台帳の必須項目に空欄がないかチェックする（中級）

画面を使わずに台帳を1行目から読み、氏名・住所・電話番号のどれかが空の行を見つけて記録します。空の「番号」が出たら終わります。

- **こんな時に:** 提出前・取込前に、入力漏れがないかを確かめたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/90_check_blank.csv`（列: `ブック`）

**準備**

- 台帳 C:\RPA作業\台帳.xlsx（A列＝番号、B列＝氏名、C列＝住所、D列＝電話番号、1行目は見出し）を用意する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `SET_VAR` 変数に値を入れる | `📦 $空欄 ← 0` |  |
| 2 | `LOOP_START` 繰り返し | `🔁 5000 回くり返す` |  |
| 3 | `SET_VAR` 変数に値を入れる | `📦 $行番号 ← {{$行}}+1（計算）` |  |
| 4 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の A{{$行番号}} を読む → $番号` |  |
| 5 | `IF_START` もし〜なら | `❓ もし 「{{$番号}}」が空っぽ なら` |  |
| 6 | `BREAK` 繰り返しを抜ける |  |  |
| 7 | `IF_END` もし〜ならここまで |  |  |
| 8 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の B{{$行番号}} を読む → $氏名` |  |
| 9 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C{{$行番号}} を読む → $住所` |  |
| 10 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の D{{$行番号}} を読む → $電話` |  |
| 11 | `SET_VAR` 変数に値を入れる | `📦 $抜け ← {{$氏名}}／{{$住所}}／{{$電話}}` |  |
| 12 | `IF_START` もし〜なら | `❓ もし 「{{$抜け}}」が「^／\|／／\|／$」の正規表現に一致する なら` |  |
| 13 | `RECORD` 結果に記録する | `🧾 結果の「空欄のある番号」に {{$番号}}（{{$行番号}}行目）` |  |
| 14 | `SET_VAR` 変数に値を入れる | `📦 $空欄 ← {{$空欄}}+1（計算）` |  |
| 15 | `IF_END` もし〜ならここまで |  |  |
| 16 | `LOOP_END` 繰り返しここまで |  |  |
| 17 | `RECORD` 結果に記録する | `🧾 結果の「空欄のある行の数」に {{$空欄}}` |  |

**カスタマイズのポイント**

- 調べる列は「Excelのセルを読む」のセル番地を変えます
- 列を増やすときは、読む・調べるの組を足します

**応用・発見のヒント**

- 空欄の行を「もし〜なら」で見つけたら、メールで担当者に知らせることもできます

**見本CSV（先頭3行）**

| ブック |
| --- |
| C:\RPA作業\台帳.xlsx |

<a id="excel-sum-books"></a>

### 各課のブックの合計セルを集めて、集計表に書く（中級）

各課のブックの決まったセル（見本は D20）を画面を使わずに読み、集計ブックの課ごとの行に書き込みます。最後に総合計も書きます。

- **こんな時に:** 同じ様式で集めた調査票・報告書の数字を、1つの表にまとめたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/91_sum_books.csv`（列: `課名`・`ブック`・`書く行`）

**準備**

- CSVに課名・ブックのパス・集計表に書く行を並べる
- 集計ブック C:\RPA作業\集計表.xlsx を作って閉じておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `準備：合計を0にする（最初の1行だけ）` | 最初の1行だけ |
| 2 | `SET_VAR` 変数に値を入れる | `📦 $総合計 ← 0` |  |
| 3 | `GROUP_END` グループ終了 |  |  |
| 4 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の D20 を読む → $値` |  |
| 5 | `STR_OP` 文字を加工する | `✂ $値 ← {{$値}} をカンマを消す` |  |
| 6 | `EXCEL_WRITE` Excelのセルに書く | `🖊 集計表.xlsx の A{{書く行}} に {{課名}} を書く` |  |
| 7 | `EXCEL_WRITE` Excelのセルに書く | `🖊 集計表.xlsx の B{{書く行}} に {{$値}} を書く` |  |
| 8 | `SET_VAR` 変数に値を入れる | `📦 $総合計 ← {{$総合計}}+{{$値}}（計算）` |  |
| 9 | `GROUP_START` グループ | `総合計を書く（最後の1行だけ）` | 最後の1行だけ |
| 10 | `EXCEL_WRITE` Excelのセルに書く | `🖊 集計表.xlsx の B1 に {{$総合計}} を書く` |  |
| 11 | `RECORD` 結果に記録する | `🧾 結果の「総合計」に {{$総合計}}` |  |
| 12 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 読むセルは「Excelのセルを読む」の D20、書く列は「Excelのセルに書く」の B です

**応用・発見のヒント**

- 「たくさんのExcelファイルから同じセルの値を集める」は画面で開くやり方です。こちらは画面を使わないぶん速いです

**見本CSV（先頭3行）**

| 課名 | ブック | 書く行 |
| --- | --- | --- |
| 総務課 | C:\RPA作業\回答\総務課_回答.xlsx | 2 |
| 財政課 | C:\RPA作業\回答\財政課_回答.xlsx | 3 |
| 税務課 | C:\RPA作業\回答\税務課_回答.xlsx | 4 |

<a id="excel-wareki-column"></a>

### Excel の日付の列を和暦にして、となりの列に書く（中級）

画面を使わずに、B列の日付（2026/10/01 など）を1行ずつ読んで「令和8年10月1日」の形にし、C列に書き込みます。空の行で終わります。

- **こんな時に:** 通知文・名簿の日付を和暦に直したいとき（Excel の表示形式では済まないとき）。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/92_wareki_column.csv`（列: `ブック`）

**準備**

- ブック（1行目は見出し、B列に日付）を閉じておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `LOOP_START` 繰り返し | `🔁 5000 回くり返す` |  |
| 2 | `SET_VAR` 変数に値を入れる | `📦 $行番号 ← {{$行}}+1（計算）` |  |
| 3 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の B{{$行番号}} を読む → $日付` |  |
| 4 | `IF_START` もし〜なら | `❓ もし 「{{$日付}}」が空っぽ なら` |  |
| 5 | `BREAK` 繰り返しを抜ける |  |  |
| 6 | `IF_END` もし〜ならここまで |  |  |
| 7 | `STR_OP` 文字を加工する | `✂ $和暦 ← {{$日付}} を日付を和暦にする（令和8年10月1日）` |  |
| 8 | `EXCEL_WRITE` Excelのセルに書く | `🖊 {{ブック}} の C{{$行番号}} に {{$和暦}} を書く` |  |
| 9 | `LOOP_END` 繰り返しここまで |  |  |
| 10 | `RECORD` 結果に記録する | `🧾 結果の「書いた行数」に {{$行}}` |  |

**カスタマイズのポイント**

- 読む列は B、書く列は C です（セル番地を変えます）

**応用・発見のヒント**

- 「文字を加工する」の日付の計算（DATE_ADD）を足せば、期限日の列も作れます

**見本CSV（先頭3行）**

| ブック |
| --- |
| C:\RPA作業\名簿.xlsx |

<a id="excel-refresh-save"></a>

### ブックを開いて「すべて更新」して保存する（毎朝の集計）（初級）

外部データやクエリを使うブックを開き、Ctrl+Alt+F5（すべて更新）をして保存・終了します。⏰ 予定 で朝いちばんに動かすと、出勤したときには最新です。

- **こんな時に:** データの取り込みや更新ボタンを、毎朝手で押しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/93_refresh_save.csv`（列: `ブック`・`ウィンドウ名`）

**準備**

- 更新するブックのパスとウィンドウ名をCSVに書く

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `"{{ブック}}"` |  |
| 2 | `WAIT_FOR` ウィンドウ出現待ち | `「{{ウィンドウ名}}」を最大60秒待つ` |  |
| 3 | `WAIT` 待機 | `2000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `{{ウィンドウ名}}` |  |
| 5 | `KEY` キー送信 | `^%{F5}` |  |
| 6 | `WAIT` 待機 | `20000` |  |
| 7 | `KEY` キー送信 | `^s` |  |
| 8 | `WAIT` 待機 | `2000` |  |
| 9 | `KEY` キー送信 | `%{F4}` |  |
| 10 | `WAIT` 待機 | `1500` |  |

**カスタマイズのポイント**

- 更新に時間がかかるときは WAIT（20000＝20秒）を長くします

**応用・発見のヒント**

- 更新したあとに「Excel のブックを PDF にする」をつなげれば、配布用の PDF まで自動です

**見本CSV（先頭3行）**

| ブック | ウィンドウ名 |
| --- | --- |
| C:\RPA作業\日次集計.xlsx | 日次集計 |

<a id="excel-clean-roster"></a>

### 名簿の全角・半角と空白をそろえて、きれいな名簿にする（初級）

名簿の名前の前後の空白を消し、電話番号の全角数字を半角にそろえてから、新しい名簿のブックに書き込みます。

- **こんな時に:** 人によって書き方がばらばらの名簿を、そろえてから使いたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/265_excel-clean-roster.csv`（列: `氏名`・`電話番号`）

**準備**

- 台帳ブック C:\RPA作業\名簿_整形.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `STR_OP` 文字を加工する | `✂ $氏名 ← {{氏名}} を前後の空白（全角も）を消す` |  |
| 2 | `STR_OP` 文字を加工する | `✂ $電話 ← {{電話番号}} を全角の英数字・記号を半角にする` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 名簿_整形.xlsx の A{{ROW+1}} に {{$氏名}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 名簿_整形.xlsx の B{{ROW+1}} に {{$電話}} を書く` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます
- そろえ方は「文字を加工する」で変えます（全角→半角、前後の空白を消す など）

**応用・発見のヒント**

- 台帳を共有フォルダに置くと、係のみんなで同じ記録を見られます

**見本CSV（先頭3行）**

| 氏名 | 電話番号 |
| --- | --- |
|  見本　太郎  | ０００－００００－０００１ |
| 試験 花子 | 000-0000-0002 |

<a id="excel-attendance-rate"></a>

### 出席日数から出席率を計算して、一覧に書く（初級）

出席日数と開催日数から出席率（%・小数第1位まで）を計算し、一覧のブックに書き込みます。

- **こんな時に:** 講座・研修・訓練の出席率を、1人ずつ計算しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/266_excel-attendance-rate.csv`（列: `氏名`・`出席日数`・`開催日数`）

**準備**

- 台帳ブック C:\RPA作業\出席率.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `SET_VAR` 変数に値を入れる | `📦 $出席率 ← {{出席日数}}*1000/{{開催日数}}（計算）` |  |
| 2 | `STR_OP` 文字を加工する | `✂ $出席率 ← {{$出席率}} を区切って取り出す` |  |
| 3 | `SET_VAR` 変数に値を入れる | `📦 $出席率 ← {{$出席率}}/10（計算）` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 出席率.xlsx の A{{ROW+1}} に {{氏名}} を書く` |  |
| 5 | `EXCEL_WRITE` Excelのセルに書く | `🖊 出席率.xlsx の B{{ROW+1}} に {{出席日数}} を書く` |  |
| 6 | `EXCEL_WRITE` Excelのセルに書く | `🖊 出席率.xlsx の C{{ROW+1}} に {{開催日数}} を書く` |  |
| 7 | `EXCEL_WRITE` Excelのセルに書く | `🖊 出席率.xlsx の D{{ROW+1}} に {{$出席率}} を書く` |  |
| 8 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます
- 小数の桁は「変数に値を入れる（計算）」の式（×1000 ÷10）で変えます

**応用・発見のヒント**

- 台帳を共有フォルダに置くと、係のみんなで同じ記録を見られます

**見本CSV（先頭3行）**

| 氏名 | 出席日数 | 開催日数 |
| --- | --- | --- |
| 見本 太郎 | 9 | 10 |
| 試験 花子 | 7 | 10 |

<a id="excel-sum-check"></a>

### 金額の合計を計算して、集計表の合計と合っているか確かめる（初級）

CSVの金額を1行ずつ足していき、最後の行で集計表（Excel）の合計のセルと比べて、合っているかを記録します。

- **こんな時に:** 手で作った集計表の合計が、元の明細と合っているか検算したいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/267_sum_check.csv`（列: `明細`・`金額`）

**準備**

- 集計表のブックと、合計のセル（見本は C20）を確かめる
- 集計表のブックは閉じておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `はじめに合計を0にする（最初の1行だけ）` | 最初の1行だけ |
| 2 | `SET_VAR` 変数に値を入れる | `📦 $合計 ← 0` |  |
| 3 | `GROUP_END` グループ終了 |  |  |
| 4 | `STR_OP` 文字を加工する | `✂ $金額 ← {{金額}} をカンマを消す` |  |
| 5 | `SET_VAR` 変数に値を入れる | `📦 $合計 ← {{$合計}}+{{$金額}}（計算）` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「ここまでの合計」に {{$合計}}` |  |
| 7 | `GROUP_START` グループ | `最後に集計表と比べる（最後の1行だけ）` | 最後の1行だけ |
| 8 | `EXCEL_READ` Excelのセルを読む | `📗 集計表.xlsx の C20 を読む → $集計表の合計` |  |
| 9 | `STR_OP` 文字を加工する | `✂ $集計表の合計 ← {{$集計表の合計}} をカンマを消す` |  |
| 10 | `IF_START` もし〜なら | `❓ もし 「{{$合計}}」が「{{$集計表の合計}}」と等しい なら` |  |
| 11 | `RECORD` 結果に記録する | `🧾 結果の「検算」に 合っている` |  |
| 12 | `ELSE` そうでなければ |  |  |
| 13 | `RECORD` 結果に記録する | `🧾 結果の「検算」に 合わない（集計表 {{$集計表の合計}}）` |  |
| 14 | `IF_END` もし〜ならここまで |  |  |
| 15 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 比べるセルは「Excelのセルを読む」のセル番地で変えます

**応用・発見のヒント**

- 合わないときは、明細と集計表のどちらが違うのか、行ごとの金額の実行結果CSVで見比べられます

**見本CSV（先頭3行）**

| 明細 | 金額 |
| --- | --- |
| 消耗品 | 12,000 |
| 印刷代 | 8,500 |
| 郵送料 | 3,200 |

## Word

<a id="word-notice"></a>

### Wordで通知文を1件ずつ作成して保存（初級）

Wordの新規文書に、差し込み入りの通知文を貼り付けて「宛名様_通知.docx」で保存し、閉じます。これを人数分くり返します。

- **こんな時に:** 差し込み印刷の設定をせずに、人数分の文書ファイルを作りたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/08_word_notice.csv`（列: `宛名`・`件名`・`金額`・`期限`）

**準備**

- 保存先フォルダ C:\RPA作業\通知文 を作っておく
- Wordが入っていること（最初の1行でWordを起動します）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `準備：Wordを起動（最初の1行だけ）` | 最初の1行だけ |
| 2 | `RUN` アプリ起動 | `winword.exe` |  |
| 3 | `WAIT` 待機 | `6000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 5 | `KEY` キー送信 | `{ESC}` |  |
| 6 | `WAIT` 待機 | `1500` |  |
| 7 | `GROUP_END` グループ終了 |  |  |
| 8 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 9 | `KEY` キー送信 | `^n` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `TEXT` 文字列貼付 | `{{WAREKI}}⏎⏎{{宛名}} 様⏎⏎{{件名}}⏎⏎金額：{{金額}}⏎期限：{{期限}}⏎⏎ご不明な点は担当までお問い合わせください。⏎` |  |
| 12 | `WAIT` 待機 | `500` |  |
| 13 | `GROUP_START` グループ | `保存して閉じる` |  |
| 14 | `KEY` キー送信 | `{F12}` |  |
| 15 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 16 | `TEXT` 文字列貼付 | `C:\RPA作業\通知文\{{宛名}}様_通知.docx` |  |
| 17 | `KEY` キー送信 | `{ENTER}` |  |
| 18 | `WAIT` 待機 | `2000` |  |
| 19 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 20 | `KEY` キー送信 | `^w` |  |
| 21 | `WAIT` 待機 | `1500` |  |
| 22 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- TEXTの文章を自分の通知文に書き換えます
- 書式（フォント・余白）を整えたいときは「Wordの雛形の《差し込み枠》を置換」テンプレートを使います

**応用・発見のヒント**

- 保存名に {{TIMESTAMP}} を入れると同じ宛名でも上書きされません

**見本CSV（先頭3行）**

| 宛名 | 件名 | 金額 | 期限 |
| --- | --- | --- | --- |
| 見本 太郎 | 手数料のお知らせ | 1,200円 | 2026年10月31日 |
| 試験 花子 | 手数料のお知らせ | 2,400円 | 2026年10月31日 |
| 練習 一郎 | 書類提出のお願い | ― | 2026年11月15日 |

<a id="word-replace"></a>

### Wordの雛形の《差し込み枠》を置換して保存（中級）

書式を整えた雛形（.dotx）から新しい文書を作り、《氏名》《住所》《金額》の目印を置換（Ctrl+H）でCSVの値に置き換えて保存します。

- **こんな時に:** レイアウトの決まった通知書・証明書を、書式を崩さずに人数分つくるとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/09_word_replace.csv`（列: `氏名`・`住所`・`金額`）

**準備**

- Wordで雛形を作り、差し込む場所に《氏名》《住所》《金額》と書いておく
- 雛形を「Wordテンプレート（*.dotx）」形式で C:\RPA作業\雛形\通知雛形.dotx に保存する（.dotx を開くと新しい文書ができるので雛形が汚れません）
- 保存先フォルダ C:\RPA作業\通知文 を作っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `雛形 C:\RPA作業\雛形\通知雛形.dotx を用意してね（準備はテンプレートの説明を見てね）` |  |
| 2 | `RUN` アプリ起動 | `"C:\RPA作業\雛形\通知雛形.dotx"` |  |
| 3 | `WAIT` 待機 | `5000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 5 | `GROUP_START` グループ | `《氏名》を置換` |  |
| 6 | `KEY` キー送信 | `^h` |  |
| 7 | `WAIT` 待機 | `1000` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `《氏名》` |  |
| 10 | `KEY` キー送信 | `%i` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{氏名}}` |  |
| 13 | `KEY` キー送信 | `%a` |  |
| 14 | `WAIT` 待機 | `1000` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 16 | `KEY` キー送信 | `{ESC}` |  |
| 17 | `WAIT` 待機 | `500` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_START` グループ | `《住所》を置換` |  |
| 20 | `KEY` キー送信 | `^h` |  |
| 21 | `WAIT` 待機 | `1000` |  |
| 22 | `KEY` キー送信 | `^a` |  |
| 23 | `TEXT` 文字列貼付 | `《住所》` |  |
| 24 | `KEY` キー送信 | `%i` |  |
| 25 | `KEY` キー送信 | `^a` |  |
| 26 | `TEXT` 文字列貼付 | `{{住所}}` |  |
| 27 | `KEY` キー送信 | `%a` |  |
| 28 | `WAIT` 待機 | `1000` |  |
| 29 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 30 | `KEY` キー送信 | `{ESC}` |  |
| 31 | `WAIT` 待機 | `500` |  |
| 32 | `GROUP_END` グループ終了 |  |  |
| 33 | `GROUP_START` グループ | `《金額》を置換` |  |
| 34 | `KEY` キー送信 | `^h` |  |
| 35 | `WAIT` 待機 | `1000` |  |
| 36 | `KEY` キー送信 | `^a` |  |
| 37 | `TEXT` 文字列貼付 | `《金額》` |  |
| 38 | `KEY` キー送信 | `%i` |  |
| 39 | `KEY` キー送信 | `^a` |  |
| 40 | `TEXT` 文字列貼付 | `{{金額}}` |  |
| 41 | `KEY` キー送信 | `%a` |  |
| 42 | `WAIT` 待機 | `1000` |  |
| 43 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 44 | `KEY` キー送信 | `{ESC}` |  |
| 45 | `WAIT` 待機 | `500` |  |
| 46 | `GROUP_END` グループ終了 |  |  |
| 47 | `GROUP_START` グループ | `保存して閉じる` |  |
| 48 | `KEY` キー送信 | `{F12}` |  |
| 49 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 50 | `TEXT` 文字列貼付 | `C:\RPA作業\通知文\{{氏名}}様_通知書.docx` |  |
| 51 | `KEY` キー送信 | `{ENTER}` |  |
| 52 | `WAIT` 待機 | `2000` |  |
| 53 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 54 | `KEY` キー送信 | `^w` |  |
| 55 | `WAIT` 待機 | `1500` |  |
| 56 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 置換ダイアログの「置換後の文字列」(Alt+I)・「すべて置換」(Alt+A) は日本語版Wordの表記です。版によって違うときは、ダイアログの下線付き文字に合わせて KEY を変えます
- 差し込み枠を増やすときは「《氏名》を置換」グループを複製して目印と列名を変えます

**応用・発見のヒント**

- 置換はWordだけでなく、メモ帳（Ctrl+H）や多くのエディタでも同じ考え方で使えます

**見本CSV（先頭3行）**

| 氏名 | 住所 | 金額 |
| --- | --- | --- |
| 見本 太郎 | 見本市中央1-1-1 | 12,000円 |
| 試験 花子 | 見本市東町2-2-2 | 8,000円 |
| 練習 一郎 | 見本市西町3-3-3 | 15,000円 |

<a id="word-table-fill"></a>

### Word の表に CSV を1行ずつ流し込む（Tab で次のセルへ）（初級）

Word の表の最初のセルから、CSVの値を Tab で次のセルへ進みながら入力します。表の最後のセルで Tab を押すと、Word が行を足してくれます。

- **こんな時に:** 名簿・一覧表を Word の様式で作るとき。
- **対象ウィンドウ:** `Word`
- **見本CSV:** `samples/94_word_table.csv`（列: `番号`・`氏名`・`所属`・`備考`）

**準備**

- 表のある Word 文書を開き、表のいちばん左上の入力セルにカーソルを置いておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `準備：Word を前に出す（最初の1行だけ）` | 最初の1行だけ |
| 2 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `表のいちばん左上の入力セルにカーソルを置いたら［▶ 続行］` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `CSV` CSV列を貼付 | `1` |  |
| 6 | `KEY` キー送信 | `{TAB}` |  |
| 7 | `CSV` CSV列を貼付 | `2` |  |
| 8 | `KEY` キー送信 | `{TAB}` |  |
| 9 | `CSV` CSV列を貼付 | `3` |  |
| 10 | `KEY` キー送信 | `{TAB}` |  |
| 11 | `CSV` CSV列を貼付 | `4` |  |
| 12 | `KEY` キー送信 | `{TAB}` |  |

**カスタマイズのポイント**

- 列の数に合わせて、CSV と KEY {TAB} の組を増やしたり減らしたりします

**応用・発見のヒント**

- 最後に「Word の文書をまとめて PDF にする」で PDF にすれば、配布資料が完成します

**見本CSV（先頭3行）**

| 番号 | 氏名 | 所属 | 備考 |
| --- | --- | --- | --- |
| 1 | 見本 太郎 | 総務課 |  |
| 2 | 試験 花子 | 財政課 | 代理出席 |
| 3 | 練習 一郎 | 税務課 |  |

<a id="word-check-words"></a>

### Word の文書に必要な語句が入っているかを確かめる（中級）

文書を開いて本文をまるごとコピーし、決まった語句（見本は「問い合わせ先」）が入っているかを調べて記録します。文書は保存せずに閉じます。

- **こんな時に:** 通知文・起案文の点検で、記載漏れがないか一通り見たいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/95_word_check.csv`（列: `文書`・`ウィンドウ名`・`語句`）

**準備**

- CSVに文書のパス・ウィンドウ名・調べる語句を書く

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `"{{文書}}"` |  |
| 2 | `WAIT_FOR` ウィンドウ出現待ち | `「{{ウィンドウ名}}」を最大30秒待つ` |  |
| 3 | `WAIT` 待機 | `1500` |  |
| 4 | `SWITCH` ウィンドウ切替 | `{{ウィンドウ名}}` |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `COPY` コピーして変数へ | `本文` |  |
| 7 | `KEY` キー送信 | `^{HOME}` |  |
| 8 | `IF_START` もし〜なら | `❓ もし 「{{$本文}}」が「{{語句}}」を含む なら` |  |
| 9 | `RECORD` 結果に記録する | `🧾 結果の「点検」に OK` |  |
| 10 | `ELSE` そうでなければ |  |  |
| 11 | `RECORD` 結果に記録する | `🧾 結果の「点検」に 「{{語句}}」がない` |  |
| 12 | `IF_END` もし〜ならここまで |  |  |
| 13 | `KEY` キー送信 | `^w` |  |
| 14 | `WAIT` 待機 | `1000` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらn→そのまま続行` |  |

**カスタマイズのポイント**

- 語句を増やすときは、もし〜なら と記録の組を足します

**応用・発見のヒント**

- 「正規表現に一致する」にすれば「令和○年○月○日」の形があるか、なども調べられます

**見本CSV（先頭3行）**

| 文書 | ウィンドウ名 | 語句 |
| --- | --- | --- |
| C:\RPA作業\通知文\見本太郎様_通知.docx | 見本太郎様_通知 | 問い合わせ先 |

<a id="word-minutes"></a>

### 会議録の雛形に、会議名・日時・出席者を入れて保存する（中級）

実行のはじめに会議名・日時・出席者を聞き、雛形の《会議名》《日時》《出席者》を置き換えて、会議名入りの名前で保存します。

- **こんな時に:** 毎回同じ形の会議録・打合せ記録を作るとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/96_word_minutes.csv`（列: `メモ`）

**準備**

- 雛形 C:\RPA作業\雛形\会議録.dotx を用意する（本文に《会議名》《日時》《出席者》を書いておく）
- 保存先 C:\RPA作業\会議録 を作っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `ASK` 値を入力してもらう | `✍ 入力してもらう → $会議名` |  |
| 2 | `ASK` 値を入力してもらう | `✍ 入力してもらう → $日時` |  |
| 3 | `ASK` 値を入力してもらう | `✍ 入力してもらう → $出席者` |  |
| 4 | `RUN` アプリ起動 | `"C:\RPA作業\雛形\会議録.dotx"` |  |
| 5 | `WAIT` 待機 | `5000` |  |
| 6 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 7 | `GROUP_START` グループ | `《会議名》を置換` |  |
| 8 | `KEY` キー送信 | `^h` |  |
| 9 | `WAIT` 待機 | `1000` |  |
| 10 | `KEY` キー送信 | `^a` |  |
| 11 | `TEXT` 文字列貼付 | `《会議名》` |  |
| 12 | `KEY` キー送信 | `%i` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `TEXT` 文字列貼付 | `{{$会議名}}` |  |
| 15 | `KEY` キー送信 | `%a` |  |
| 16 | `WAIT` 待機 | `1000` |  |
| 17 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 18 | `KEY` キー送信 | `{ESC}` |  |
| 19 | `WAIT` 待機 | `500` |  |
| 20 | `GROUP_END` グループ終了 |  |  |
| 21 | `GROUP_START` グループ | `《日時》を置換` |  |
| 22 | `KEY` キー送信 | `^h` |  |
| 23 | `WAIT` 待機 | `1000` |  |
| 24 | `KEY` キー送信 | `^a` |  |
| 25 | `TEXT` 文字列貼付 | `《日時》` |  |
| 26 | `KEY` キー送信 | `%i` |  |
| 27 | `KEY` キー送信 | `^a` |  |
| 28 | `TEXT` 文字列貼付 | `{{$日時}}` |  |
| 29 | `KEY` キー送信 | `%a` |  |
| 30 | `WAIT` 待機 | `1000` |  |
| 31 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 32 | `KEY` キー送信 | `{ESC}` |  |
| 33 | `WAIT` 待機 | `500` |  |
| 34 | `GROUP_END` グループ終了 |  |  |
| 35 | `GROUP_START` グループ | `《出席者》を置換` |  |
| 36 | `KEY` キー送信 | `^h` |  |
| 37 | `WAIT` 待機 | `1000` |  |
| 38 | `KEY` キー送信 | `^a` |  |
| 39 | `TEXT` 文字列貼付 | `《出席者》` |  |
| 40 | `KEY` キー送信 | `%i` |  |
| 41 | `KEY` キー送信 | `^a` |  |
| 42 | `TEXT` 文字列貼付 | `{{$出席者}}` |  |
| 43 | `KEY` キー送信 | `%a` |  |
| 44 | `WAIT` 待機 | `1000` |  |
| 45 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 46 | `KEY` キー送信 | `{ESC}` |  |
| 47 | `WAIT` 待機 | `500` |  |
| 48 | `GROUP_END` グループ終了 |  |  |
| 49 | `GROUP_START` グループ | `保存` |  |
| 50 | `KEY` キー送信 | `{F12}` |  |
| 51 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 52 | `TEXT` 文字列貼付 | `C:\RPA作業\会議録\{{YYYYMMDD}}_{{$会議名}}.docx` |  |
| 53 | `KEY` キー送信 | `{ENTER}` |  |
| 54 | `WAIT` 待機 | `2000` |  |
| 55 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 56 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 置き換える枠を増やすときは、置換のグループをコピーして枠の名前を変えます

**応用・発見のヒント**

- CSVに会議を並べれば、年間の会議録の下書きをまとめて作れます

**見本CSV（先頭3行）**

| メモ |
| --- |
| 1行＝1回作ります |

<a id="word-cover-letter"></a>

### 書類の送付状を、送り先ごとに作る（初級）

送り先の名前・担当者・送る書類・枚数を、送付状の雛形に差し込んで保存します。

- **こんな時に:** 郵送やFAXで書類を送るたびに、送付状を書き換えているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/260_word-cover-letter.csv`（列: `送り先`・`担当者`・`書類`・`枚数`）

**準備**

- Wordで雛形を作り、差し込む場所に 《送り先》・《担当者》・《書類》・《枚数》 と書いておく
- 雛形を「Wordテンプレート（*.dotx）」形式で C:\RPA作業\雛形\送付状.dotx に保存する（開くたびに新しい文書になるので、雛形が汚れません）
- 保存先フォルダ C:\RPA作業\送付状 を作っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `雛形 C:\RPA作業\雛形\送付状.dotx を用意してね（差し込む所に 《送り先》・《担当者》・《書類》・《枚数》 と書いておく）` |  |
| 2 | `RUN` アプリ起動 | `"C:\RPA作業\雛形\送付状.dotx"` |  |
| 3 | `WAIT` 待機 | `5000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 5 | `GROUP_START` グループ | `《送り先》を置換` |  |
| 6 | `KEY` キー送信 | `^h` |  |
| 7 | `WAIT` 待機 | `1000` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `《送り先》` |  |
| 10 | `KEY` キー送信 | `%i` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{送り先}}` |  |
| 13 | `KEY` キー送信 | `%a` |  |
| 14 | `WAIT` 待機 | `1000` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 16 | `KEY` キー送信 | `{ESC}` |  |
| 17 | `WAIT` 待機 | `500` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_START` グループ | `《担当者》を置換` |  |
| 20 | `KEY` キー送信 | `^h` |  |
| 21 | `WAIT` 待機 | `1000` |  |
| 22 | `KEY` キー送信 | `^a` |  |
| 23 | `TEXT` 文字列貼付 | `《担当者》` |  |
| 24 | `KEY` キー送信 | `%i` |  |
| 25 | `KEY` キー送信 | `^a` |  |
| 26 | `TEXT` 文字列貼付 | `{{担当者}}` |  |
| 27 | `KEY` キー送信 | `%a` |  |
| 28 | `WAIT` 待機 | `1000` |  |
| 29 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 30 | `KEY` キー送信 | `{ESC}` |  |
| 31 | `WAIT` 待機 | `500` |  |
| 32 | `GROUP_END` グループ終了 |  |  |
| 33 | `GROUP_START` グループ | `《書類》を置換` |  |
| 34 | `KEY` キー送信 | `^h` |  |
| 35 | `WAIT` 待機 | `1000` |  |
| 36 | `KEY` キー送信 | `^a` |  |
| 37 | `TEXT` 文字列貼付 | `《書類》` |  |
| 38 | `KEY` キー送信 | `%i` |  |
| 39 | `KEY` キー送信 | `^a` |  |
| 40 | `TEXT` 文字列貼付 | `{{書類}}` |  |
| 41 | `KEY` キー送信 | `%a` |  |
| 42 | `WAIT` 待機 | `1000` |  |
| 43 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 44 | `KEY` キー送信 | `{ESC}` |  |
| 45 | `WAIT` 待機 | `500` |  |
| 46 | `GROUP_END` グループ終了 |  |  |
| 47 | `GROUP_START` グループ | `《枚数》を置換` |  |
| 48 | `KEY` キー送信 | `^h` |  |
| 49 | `WAIT` 待機 | `1000` |  |
| 50 | `KEY` キー送信 | `^a` |  |
| 51 | `TEXT` 文字列貼付 | `《枚数》` |  |
| 52 | `KEY` キー送信 | `%i` |  |
| 53 | `KEY` キー送信 | `^a` |  |
| 54 | `TEXT` 文字列貼付 | `{{枚数}}` |  |
| 55 | `KEY` キー送信 | `%a` |  |
| 56 | `WAIT` 待機 | `1000` |  |
| 57 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 58 | `KEY` キー送信 | `{ESC}` |  |
| 59 | `WAIT` 待機 | `500` |  |
| 60 | `GROUP_END` グループ終了 |  |  |
| 61 | `GROUP_START` グループ | `保存して閉じる` |  |
| 62 | `KEY` キー送信 | `{F12}` |  |
| 63 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 64 | `TEXT` 文字列貼付 | `C:\RPA作業\送付状\送付状_{{送り先}}.docx` |  |
| 65 | `KEY` キー送信 | `{ENTER}` |  |
| 66 | `WAIT` 待機 | `2000` |  |
| 67 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 68 | `KEY` キー送信 | `^w` |  |
| 69 | `WAIT` 待機 | `1500` |  |
| 70 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 差し込む所を増やすときは「《…》を置換」のグループを複製して、《…》とCSVの列名を変えます
- 保存先とファイル名は「保存して閉じる」の TEXT で変えます

**応用・発見のヒント**

- 「Word の文書をまとめて PDF にする」と組み合わせると、PDF でそろえられます

**見本CSV（先頭3行）**

| 送り先 | 担当者 | 書類 | 枚数 |
| --- | --- | --- | --- |
| 見本商事株式会社 | 見本 太郎 | 見積書 | 2 |
| 試験市 総務課 | 試験 花子 | 回答書 | 1 |

<a id="word-thanks-letter"></a>

### お礼状を、相手の名前と行事名を差し込んで作る（初級）

相手の名前・行事名・お世話になった内容を、お礼状の雛形に差し込んで保存します。

- **こんな時に:** 講師の先生・協力してくれた団体・寄付をくれた方へ、お礼状を出すとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/261_word-thanks-letter.csv`（列: `相手`・`行事`・`内容`）

**準備**

- Wordで雛形を作り、差し込む場所に 《相手》・《行事》・《内容》 と書いておく
- 雛形を「Wordテンプレート（*.dotx）」形式で C:\RPA作業\雛形\お礼状.dotx に保存する（開くたびに新しい文書になるので、雛形が汚れません）
- 保存先フォルダ C:\RPA作業\お礼状 を作っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `雛形 C:\RPA作業\雛形\お礼状.dotx を用意してね（差し込む所に 《相手》・《行事》・《内容》 と書いておく）` |  |
| 2 | `RUN` アプリ起動 | `"C:\RPA作業\雛形\お礼状.dotx"` |  |
| 3 | `WAIT` 待機 | `5000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 5 | `GROUP_START` グループ | `《相手》を置換` |  |
| 6 | `KEY` キー送信 | `^h` |  |
| 7 | `WAIT` 待機 | `1000` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `《相手》` |  |
| 10 | `KEY` キー送信 | `%i` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{相手}}` |  |
| 13 | `KEY` キー送信 | `%a` |  |
| 14 | `WAIT` 待機 | `1000` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 16 | `KEY` キー送信 | `{ESC}` |  |
| 17 | `WAIT` 待機 | `500` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_START` グループ | `《行事》を置換` |  |
| 20 | `KEY` キー送信 | `^h` |  |
| 21 | `WAIT` 待機 | `1000` |  |
| 22 | `KEY` キー送信 | `^a` |  |
| 23 | `TEXT` 文字列貼付 | `《行事》` |  |
| 24 | `KEY` キー送信 | `%i` |  |
| 25 | `KEY` キー送信 | `^a` |  |
| 26 | `TEXT` 文字列貼付 | `{{行事}}` |  |
| 27 | `KEY` キー送信 | `%a` |  |
| 28 | `WAIT` 待機 | `1000` |  |
| 29 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 30 | `KEY` キー送信 | `{ESC}` |  |
| 31 | `WAIT` 待機 | `500` |  |
| 32 | `GROUP_END` グループ終了 |  |  |
| 33 | `GROUP_START` グループ | `《内容》を置換` |  |
| 34 | `KEY` キー送信 | `^h` |  |
| 35 | `WAIT` 待機 | `1000` |  |
| 36 | `KEY` キー送信 | `^a` |  |
| 37 | `TEXT` 文字列貼付 | `《内容》` |  |
| 38 | `KEY` キー送信 | `%i` |  |
| 39 | `KEY` キー送信 | `^a` |  |
| 40 | `TEXT` 文字列貼付 | `{{内容}}` |  |
| 41 | `KEY` キー送信 | `%a` |  |
| 42 | `WAIT` 待機 | `1000` |  |
| 43 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 44 | `KEY` キー送信 | `{ESC}` |  |
| 45 | `WAIT` 待機 | `500` |  |
| 46 | `GROUP_END` グループ終了 |  |  |
| 47 | `GROUP_START` グループ | `保存して閉じる` |  |
| 48 | `KEY` キー送信 | `{F12}` |  |
| 49 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 50 | `TEXT` 文字列貼付 | `C:\RPA作業\お礼状\お礼状_{{ROW}}.docx` |  |
| 51 | `KEY` キー送信 | `{ENTER}` |  |
| 52 | `WAIT` 待機 | `2000` |  |
| 53 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 54 | `KEY` キー送信 | `^w` |  |
| 55 | `WAIT` 待機 | `1500` |  |
| 56 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 差し込む所を増やすときは「《…》を置換」のグループを複製して、《…》とCSVの列名を変えます
- 保存先とファイル名は「保存して閉じる」の TEXT で変えます

**応用・発見のヒント**

- 「Word の文書をまとめて PDF にする」と組み合わせると、PDF でそろえられます

**見本CSV（先頭3行）**

| 相手 | 行事 | 内容 |
| --- | --- | --- |
| 見本 太郎 様 | 防災講演会 | ご講演をいただき |
| 試験商店会 様 | 夏祭り | 会場の準備にご協力いただき |

<a id="word-appointment-letter"></a>

### 委嘱状・任命書を、1人ずつ作る（中級）

氏名・役職・任期を、委嘱状の雛形に差し込んで保存します。

- **こんな時に:** 委員・推進員・指導員などの委嘱状を、まとめて作るとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/262_word-appointment-letter.csv`（列: `氏名`・`役職`・`任期の始め`・`任期の終わり`）

**準備**

- Wordで雛形を作り、差し込む場所に 《氏名》・《役職》・《任期の始め》・《任期の終わり》 と書いておく
- 雛形を「Wordテンプレート（*.dotx）」形式で C:\RPA作業\雛形\委嘱状.dotx に保存する（開くたびに新しい文書になるので、雛形が汚れません）
- 保存先フォルダ C:\RPA作業\委嘱状 を作っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `雛形 C:\RPA作業\雛形\委嘱状.dotx を用意してね（差し込む所に 《氏名》・《役職》・《任期の始め》・《任期の終わり》 と書いておく）` |  |
| 2 | `RUN` アプリ起動 | `"C:\RPA作業\雛形\委嘱状.dotx"` |  |
| 3 | `WAIT` 待機 | `5000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 5 | `GROUP_START` グループ | `《氏名》を置換` |  |
| 6 | `KEY` キー送信 | `^h` |  |
| 7 | `WAIT` 待機 | `1000` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `《氏名》` |  |
| 10 | `KEY` キー送信 | `%i` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{氏名}}` |  |
| 13 | `KEY` キー送信 | `%a` |  |
| 14 | `WAIT` 待機 | `1000` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 16 | `KEY` キー送信 | `{ESC}` |  |
| 17 | `WAIT` 待機 | `500` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_START` グループ | `《役職》を置換` |  |
| 20 | `KEY` キー送信 | `^h` |  |
| 21 | `WAIT` 待機 | `1000` |  |
| 22 | `KEY` キー送信 | `^a` |  |
| 23 | `TEXT` 文字列貼付 | `《役職》` |  |
| 24 | `KEY` キー送信 | `%i` |  |
| 25 | `KEY` キー送信 | `^a` |  |
| 26 | `TEXT` 文字列貼付 | `{{役職}}` |  |
| 27 | `KEY` キー送信 | `%a` |  |
| 28 | `WAIT` 待機 | `1000` |  |
| 29 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 30 | `KEY` キー送信 | `{ESC}` |  |
| 31 | `WAIT` 待機 | `500` |  |
| 32 | `GROUP_END` グループ終了 |  |  |
| 33 | `GROUP_START` グループ | `《任期の始め》を置換` |  |
| 34 | `KEY` キー送信 | `^h` |  |
| 35 | `WAIT` 待機 | `1000` |  |
| 36 | `KEY` キー送信 | `^a` |  |
| 37 | `TEXT` 文字列貼付 | `《任期の始め》` |  |
| 38 | `KEY` キー送信 | `%i` |  |
| 39 | `KEY` キー送信 | `^a` |  |
| 40 | `TEXT` 文字列貼付 | `{{任期の始め}}` |  |
| 41 | `KEY` キー送信 | `%a` |  |
| 42 | `WAIT` 待機 | `1000` |  |
| 43 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 44 | `KEY` キー送信 | `{ESC}` |  |
| 45 | `WAIT` 待機 | `500` |  |
| 46 | `GROUP_END` グループ終了 |  |  |
| 47 | `GROUP_START` グループ | `《任期の終わり》を置換` |  |
| 48 | `KEY` キー送信 | `^h` |  |
| 49 | `WAIT` 待機 | `1000` |  |
| 50 | `KEY` キー送信 | `^a` |  |
| 51 | `TEXT` 文字列貼付 | `《任期の終わり》` |  |
| 52 | `KEY` キー送信 | `%i` |  |
| 53 | `KEY` キー送信 | `^a` |  |
| 54 | `TEXT` 文字列貼付 | `{{任期の終わり}}` |  |
| 55 | `KEY` キー送信 | `%a` |  |
| 56 | `WAIT` 待機 | `1000` |  |
| 57 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 58 | `KEY` キー送信 | `{ESC}` |  |
| 59 | `WAIT` 待機 | `500` |  |
| 60 | `GROUP_END` グループ終了 |  |  |
| 61 | `GROUP_START` グループ | `保存して閉じる` |  |
| 62 | `KEY` キー送信 | `{F12}` |  |
| 63 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 64 | `TEXT` 文字列貼付 | `C:\RPA作業\委嘱状\委嘱状_{{氏名}}.docx` |  |
| 65 | `KEY` キー送信 | `{ENTER}` |  |
| 66 | `WAIT` 待機 | `2000` |  |
| 67 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 68 | `KEY` キー送信 | `^w` |  |
| 69 | `WAIT` 待機 | `1500` |  |
| 70 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 差し込む所を増やすときは「《…》を置換」のグループを複製して、《…》とCSVの列名を変えます
- 保存先とファイル名は「保存して閉じる」の TEXT で変えます

**応用・発見のヒント**

- 「Word の文書をまとめて PDF にする」と組み合わせると、PDF でそろえられます

**見本CSV（先頭3行）**

| 氏名 | 役職 | 任期の始め | 任期の終わり |
| --- | --- | --- | --- |
| 見本 太郎 | 地域安全推進員 | 2026/04/01 | 2028/03/31 |
| 試験 花子 | 健康づくり推進員 | 2026/04/01 | 2028/03/31 |

<a id="word-award"></a>

### 表彰状・感謝状を、1人ずつ作る（初級）

氏名・表彰の理由・日付を、表彰状の雛形に差し込んで保存します。

- **こんな時に:** 大会の入賞者・永年勤続・善行の表彰状を、まとめて作るとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/263_word-award.csv`（列: `氏名`・`理由`・`日付`）

**準備**

- Wordで雛形を作り、差し込む場所に 《氏名》・《理由》・《日付》 と書いておく
- 雛形を「Wordテンプレート（*.dotx）」形式で C:\RPA作業\雛形\表彰状.dotx に保存する（開くたびに新しい文書になるので、雛形が汚れません）
- 保存先フォルダ C:\RPA作業\表彰状 を作っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `雛形 C:\RPA作業\雛形\表彰状.dotx を用意してね（差し込む所に 《氏名》・《理由》・《日付》 と書いておく）` |  |
| 2 | `RUN` アプリ起動 | `"C:\RPA作業\雛形\表彰状.dotx"` |  |
| 3 | `WAIT` 待機 | `5000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 5 | `GROUP_START` グループ | `《氏名》を置換` |  |
| 6 | `KEY` キー送信 | `^h` |  |
| 7 | `WAIT` 待機 | `1000` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `《氏名》` |  |
| 10 | `KEY` キー送信 | `%i` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{氏名}}` |  |
| 13 | `KEY` キー送信 | `%a` |  |
| 14 | `WAIT` 待機 | `1000` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 16 | `KEY` キー送信 | `{ESC}` |  |
| 17 | `WAIT` 待機 | `500` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_START` グループ | `《理由》を置換` |  |
| 20 | `KEY` キー送信 | `^h` |  |
| 21 | `WAIT` 待機 | `1000` |  |
| 22 | `KEY` キー送信 | `^a` |  |
| 23 | `TEXT` 文字列貼付 | `《理由》` |  |
| 24 | `KEY` キー送信 | `%i` |  |
| 25 | `KEY` キー送信 | `^a` |  |
| 26 | `TEXT` 文字列貼付 | `{{理由}}` |  |
| 27 | `KEY` キー送信 | `%a` |  |
| 28 | `WAIT` 待機 | `1000` |  |
| 29 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 30 | `KEY` キー送信 | `{ESC}` |  |
| 31 | `WAIT` 待機 | `500` |  |
| 32 | `GROUP_END` グループ終了 |  |  |
| 33 | `GROUP_START` グループ | `《日付》を置換` |  |
| 34 | `KEY` キー送信 | `^h` |  |
| 35 | `WAIT` 待機 | `1000` |  |
| 36 | `KEY` キー送信 | `^a` |  |
| 37 | `TEXT` 文字列貼付 | `《日付》` |  |
| 38 | `KEY` キー送信 | `%i` |  |
| 39 | `KEY` キー送信 | `^a` |  |
| 40 | `TEXT` 文字列貼付 | `{{日付}}` |  |
| 41 | `KEY` キー送信 | `%a` |  |
| 42 | `WAIT` 待機 | `1000` |  |
| 43 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 44 | `KEY` キー送信 | `{ESC}` |  |
| 45 | `WAIT` 待機 | `500` |  |
| 46 | `GROUP_END` グループ終了 |  |  |
| 47 | `GROUP_START` グループ | `保存して閉じる` |  |
| 48 | `KEY` キー送信 | `{F12}` |  |
| 49 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 50 | `TEXT` 文字列貼付 | `C:\RPA作業\表彰状\表彰状_{{氏名}}.docx` |  |
| 51 | `KEY` キー送信 | `{ENTER}` |  |
| 52 | `WAIT` 待機 | `2000` |  |
| 53 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 54 | `KEY` キー送信 | `^w` |  |
| 55 | `WAIT` 待機 | `1500` |  |
| 56 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 差し込む所を増やすときは「《…》を置換」のグループを複製して、《…》とCSVの列名を変えます
- 保存先とファイル名は「保存して閉じる」の TEXT で変えます

**応用・発見のヒント**

- 「Word の文書をまとめて PDF にする」と組み合わせると、PDF でそろえられます

**見本CSV（先頭3行）**

| 氏名 | 理由 | 日付 |
| --- | --- | --- |
| 見本 太郎 | 作品展において優秀な成績を収めました | 令和8年11月3日 |
| 試験 花子 | 多年にわたり地域の美化に尽くされました | 令和8年11月3日 |

<a id="word-meeting-invite"></a>

### 会議の開催通知を、出席者ごとに作る（初級）

出席者の所属と名前・会議名・日時・場所を、開催通知の雛形に差し込んで保存します。

- **こんな時に:** 審議会・委員会・連絡会の開催通知を、委員ごとに郵送するとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/264_word-meeting-invite.csv`（列: `所属`・`氏名`・`会議名`・`日時`・`場所`）

**準備**

- Wordで雛形を作り、差し込む場所に 《所属》・《氏名》・《会議名》・《日時》・《場所》 と書いておく
- 雛形を「Wordテンプレート（*.dotx）」形式で C:\RPA作業\雛形\開催通知.dotx に保存する（開くたびに新しい文書になるので、雛形が汚れません）
- 保存先フォルダ C:\RPA作業\開催通知 を作っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `雛形 C:\RPA作業\雛形\開催通知.dotx を用意してね（差し込む所に 《所属》・《氏名》・《会議名》・《日時》・《場所》 と書いておく）` |  |
| 2 | `RUN` アプリ起動 | `"C:\RPA作業\雛形\開催通知.dotx"` |  |
| 3 | `WAIT` 待機 | `5000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 5 | `GROUP_START` グループ | `《所属》を置換` |  |
| 6 | `KEY` キー送信 | `^h` |  |
| 7 | `WAIT` 待機 | `1000` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `《所属》` |  |
| 10 | `KEY` キー送信 | `%i` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{所属}}` |  |
| 13 | `KEY` キー送信 | `%a` |  |
| 14 | `WAIT` 待機 | `1000` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 16 | `KEY` キー送信 | `{ESC}` |  |
| 17 | `WAIT` 待機 | `500` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_START` グループ | `《氏名》を置換` |  |
| 20 | `KEY` キー送信 | `^h` |  |
| 21 | `WAIT` 待機 | `1000` |  |
| 22 | `KEY` キー送信 | `^a` |  |
| 23 | `TEXT` 文字列貼付 | `《氏名》` |  |
| 24 | `KEY` キー送信 | `%i` |  |
| 25 | `KEY` キー送信 | `^a` |  |
| 26 | `TEXT` 文字列貼付 | `{{氏名}}` |  |
| 27 | `KEY` キー送信 | `%a` |  |
| 28 | `WAIT` 待機 | `1000` |  |
| 29 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 30 | `KEY` キー送信 | `{ESC}` |  |
| 31 | `WAIT` 待機 | `500` |  |
| 32 | `GROUP_END` グループ終了 |  |  |
| 33 | `GROUP_START` グループ | `《会議名》を置換` |  |
| 34 | `KEY` キー送信 | `^h` |  |
| 35 | `WAIT` 待機 | `1000` |  |
| 36 | `KEY` キー送信 | `^a` |  |
| 37 | `TEXT` 文字列貼付 | `《会議名》` |  |
| 38 | `KEY` キー送信 | `%i` |  |
| 39 | `KEY` キー送信 | `^a` |  |
| 40 | `TEXT` 文字列貼付 | `{{会議名}}` |  |
| 41 | `KEY` キー送信 | `%a` |  |
| 42 | `WAIT` 待機 | `1000` |  |
| 43 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 44 | `KEY` キー送信 | `{ESC}` |  |
| 45 | `WAIT` 待機 | `500` |  |
| 46 | `GROUP_END` グループ終了 |  |  |
| 47 | `GROUP_START` グループ | `《日時》を置換` |  |
| 48 | `KEY` キー送信 | `^h` |  |
| 49 | `WAIT` 待機 | `1000` |  |
| 50 | `KEY` キー送信 | `^a` |  |
| 51 | `TEXT` 文字列貼付 | `《日時》` |  |
| 52 | `KEY` キー送信 | `%i` |  |
| 53 | `KEY` キー送信 | `^a` |  |
| 54 | `TEXT` 文字列貼付 | `{{日時}}` |  |
| 55 | `KEY` キー送信 | `%a` |  |
| 56 | `WAIT` 待機 | `1000` |  |
| 57 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 58 | `KEY` キー送信 | `{ESC}` |  |
| 59 | `WAIT` 待機 | `500` |  |
| 60 | `GROUP_END` グループ終了 |  |  |
| 61 | `GROUP_START` グループ | `《場所》を置換` |  |
| 62 | `KEY` キー送信 | `^h` |  |
| 63 | `WAIT` 待機 | `1000` |  |
| 64 | `KEY` キー送信 | `^a` |  |
| 65 | `TEXT` 文字列貼付 | `《場所》` |  |
| 66 | `KEY` キー送信 | `%i` |  |
| 67 | `KEY` キー送信 | `^a` |  |
| 68 | `TEXT` 文字列貼付 | `{{場所}}` |  |
| 69 | `KEY` キー送信 | `%a` |  |
| 70 | `WAIT` 待機 | `1000` |  |
| 71 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 72 | `KEY` キー送信 | `{ESC}` |  |
| 73 | `WAIT` 待機 | `500` |  |
| 74 | `GROUP_END` グループ終了 |  |  |
| 75 | `GROUP_START` グループ | `保存して閉じる` |  |
| 76 | `KEY` キー送信 | `{F12}` |  |
| 77 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 78 | `TEXT` 文字列貼付 | `C:\RPA作業\開催通知\{{所属}}_{{氏名}}.docx` |  |
| 79 | `KEY` キー送信 | `{ENTER}` |  |
| 80 | `WAIT` 待機 | `2000` |  |
| 81 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 82 | `KEY` キー送信 | `^w` |  |
| 83 | `WAIT` 待機 | `1500` |  |
| 84 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 差し込む所を増やすときは「《…》を置換」のグループを複製して、《…》とCSVの列名を変えます
- 保存先とファイル名は「保存して閉じる」の TEXT で変えます

**応用・発見のヒント**

- 「Word の文書をまとめて PDF にする」と組み合わせると、PDF でそろえられます

**見本CSV（先頭3行）**

| 所属 | 氏名 | 会議名 | 日時 | 場所 |
| --- | --- | --- | --- | --- |
| 見本町内会 | 見本 太郎 | 地域福祉推進会議 | 2026/11/20 14:00 | 市役所 第1会議室 |
| 試験婦人会 | 試験 花子 | 地域福祉推進会議 | 2026/11/20 14:00 | 市役所 第1会議室 |

## PowerPoint

<a id="ppt-slides-from-csv"></a>

### CSV の1行を1枚のスライドにする（タイトル＋本文）（中級）

PowerPoint を起動して新しいプレゼンテーションを作り、CSVの1行ごとにスライドを足して、タイトルと本文を入れます。最後に名前を付けて保存します。

- **こんな時に:** 説明会・研修の資料の下書きを、Excel の一覧から一気に作りたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/97_ppt_slides.csv`（列: `タイトル`・`本文`）

**準備**

- PowerPoint が入っていること
- 保存先フォルダ C:\RPA作業\資料 を作っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `準備：PowerPoint を起動して表紙を作る（最初の1行だけ）` | 最初の1行だけ |
| 2 | `RUN` アプリ起動 | `powerpnt.exe` |  |
| 3 | `WAIT` 待機 | `7000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `PowerPoint` |  |
| 5 | `KEY` キー送信 | `{ESC}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `KEY` キー送信 | `^{ENTER}` |  |
| 8 | `TEXT` 文字列貼付 | `説明資料（{{TODAY_JP}}）` |  |
| 9 | `KEY` キー送信 | `{ESC}` |  |
| 10 | `WAIT` 待機 | `300` |  |
| 11 | `GROUP_END` グループ終了 |  |  |
| 12 | `SWITCH` ウィンドウ切替 | `PowerPoint` |  |
| 13 | `KEY` キー送信 | `^m` |  |
| 14 | `WAIT` 待機 | `1000` |  |
| 15 | `KEY` キー送信 | `^{ENTER}` |  |
| 16 | `TEXT` 文字列貼付 | `{{タイトル}}` |  |
| 17 | `KEY` キー送信 | `^{ENTER}` |  |
| 18 | `TEXT` 文字列貼付 | `{{本文}}` |  |
| 19 | `KEY` キー送信 | `{ESC}` |  |
| 20 | `KEY` キー送信 | `{ESC}` |  |
| 21 | `WAIT` 待機 | `300` |  |
| 22 | `GROUP_START` グループ | `保存（最後の1行だけ）` | 最後の1行だけ |
| 23 | `KEY` キー送信 | `{F12}` |  |
| 24 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 25 | `TEXT` 文字列貼付 | `C:\RPA作業\資料\説明資料_{{YYYYMMDD}}.pptx` |  |
| 26 | `KEY` キー送信 | `{ENTER}` |  |
| 27 | `WAIT` 待機 | `2000` |  |
| 28 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 29 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 本文の改行は、スライドの箇条書きの行になります（CSVのセルの中で改行してね）
- 1枚目は表紙です。表紙の文言は最初のグループの TEXT を変えます

**応用・発見のヒント**

- できたら「デザイン」タブでテーマを選ぶだけで、見栄えのよい資料になります
- うまくタイトル枠に入らないときは、Ctrl+M のあとに CLICK_POS でタイトル枠をクリックするように変えます

**見本CSV（先頭3行）**

| タイトル | 本文 |
| --- | --- |
| 目的 | 事務の手間を減らす⏎入力ミスをなくす |
| 進め方 | 対象の業務を選ぶ⏎テンプレートで試す⏎本番の画面で動かす |
| スケジュール | 10月：試行⏎11月：本番 |

<a id="ppt-replace-words"></a>

### スライドの言葉をまとめて置き換える（置換リスト）（初級）

開いているプレゼンテーションで、CSVの「前」の言葉を「後」の言葉に、置換の画面（Ctrl+H）を使って全スライドまとめて置き換えます。

- **こんな時に:** 年度・課名・担当者名などの古い表記を、資料全体で直したいとき。
- **対象ウィンドウ:** `PowerPoint`
- **見本CSV:** `samples/98_ppt_replace.csv`（列: `前`・`後`）

**準備**

- 置き換えるプレゼンテーションを PowerPoint で開いておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `SWITCH` ウィンドウ切替 | `PowerPoint` |  |
| 2 | `KEY` キー送信 | `^h` |  |
| 3 | `WAIT_FOR` ウィンドウ出現待ち | `「置換」を最大10秒待つ` |  |
| 4 | `KEY` キー送信 | `^a` |  |
| 5 | `TEXT` 文字列貼付 | `{{前}}` |  |
| 6 | `KEY` キー送信 | `%p` |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `TEXT` 文字列貼付 | `{{後}}` |  |
| 9 | `KEY` キー送信 | `%a` |  |
| 10 | `WAIT` 待機 | `1500` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft PowerPoint」が出たらEnterキー→そのまま続行` |  |
| 12 | `WAIT` 待機 | `300` |  |
| 13 | `KEY` キー送信 | `{ESC}` |  |
| 14 | `WAIT` 待機 | `500` |  |

**カスタマイズのポイント**

- 置き換えたくない場所まで変わらないよう、「前」の言葉はなるべく長めに書きます

**応用・発見のヒント**

- Word・Excel でも Ctrl+H の置換は同じ流れで使えます

**見本CSV（先頭3行）**

| 前 | 後 |
| --- | --- |
| 令和7年度 | 令和8年度 |
| 見本課 | 試験課 |
| 内線1234 | 内線5678 |

<a id="ppt-certificate"></a>

### 修了証・表彰状を人数分作る（雛形の《氏名》を置換）（中級）

雛形のスライドを開いて《氏名》《日付》を置き換え、「修了証_氏名.pptx」で保存して閉じます。これを人数分くり返します。

- **こんな時に:** 研修の修了証・表彰状・名札など、名前だけ違うスライドをたくさん作るとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/99_certificate.csv`（列: `氏名`・`日付`）

**準備**

- 雛形 C:\RPA作業\雛形\修了証.pptx を用意する（《氏名》《日付》と書いておく）
- 保存先 C:\RPA作業\修了証 を作っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `"C:\RPA作業\雛形\修了証.pptx"` |  |
| 2 | `WAIT_FOR` ウィンドウ出現待ち | `「修了証」を最大30秒待つ` |  |
| 3 | `WAIT` 待機 | `2000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `修了証` |  |
| 5 | `GROUP_START` グループ | `《氏名》を置換` |  |
| 6 | `KEY` キー送信 | `^h` |  |
| 7 | `WAIT_FOR` ウィンドウ出現待ち | `「置換」を最大10秒待つ` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `《氏名》` |  |
| 10 | `KEY` キー送信 | `%p` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{氏名}}` |  |
| 13 | `KEY` キー送信 | `%a` |  |
| 14 | `WAIT` 待機 | `1500` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft PowerPoint」が出たらEnterキー→そのまま続行` |  |
| 16 | `WAIT` 待機 | `300` |  |
| 17 | `KEY` キー送信 | `{ESC}` |  |
| 18 | `WAIT` 待機 | `500` |  |
| 19 | `GROUP_END` グループ終了 |  |  |
| 20 | `GROUP_START` グループ | `《日付》を置換` |  |
| 21 | `KEY` キー送信 | `^h` |  |
| 22 | `WAIT_FOR` ウィンドウ出現待ち | `「置換」を最大10秒待つ` |  |
| 23 | `KEY` キー送信 | `^a` |  |
| 24 | `TEXT` 文字列貼付 | `《日付》` |  |
| 25 | `KEY` キー送信 | `%p` |  |
| 26 | `KEY` キー送信 | `^a` |  |
| 27 | `TEXT` 文字列貼付 | `{{日付}}` |  |
| 28 | `KEY` キー送信 | `%a` |  |
| 29 | `WAIT` 待機 | `1500` |  |
| 30 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft PowerPoint」が出たらEnterキー→そのまま続行` |  |
| 31 | `WAIT` 待機 | `300` |  |
| 32 | `KEY` キー送信 | `{ESC}` |  |
| 33 | `WAIT` 待機 | `500` |  |
| 34 | `GROUP_END` グループ終了 |  |  |
| 35 | `GROUP_START` グループ | `別名で保存して閉じる` |  |
| 36 | `KEY` キー送信 | `{F12}` |  |
| 37 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 38 | `TEXT` 文字列貼付 | `C:\RPA作業\修了証\修了証_{{氏名}}.pptx` |  |
| 39 | `KEY` キー送信 | `{ENTER}` |  |
| 40 | `WAIT` 待機 | `2000` |  |
| 41 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 42 | `KEY` キー送信 | `^w` |  |
| 43 | `WAIT` 待機 | `1500` |  |
| 44 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 置き換える枠を増やすときは、置換のグループをコピーして枠の名前を変えます

**応用・発見のヒント**

- 保存したあとに「PowerPoint のファイルをまとめて PDF にする」を使うと、印刷・配布用の PDF もそろいます

**見本CSV（先頭3行）**

| 氏名 | 日付 |
| --- | --- |
| 見本 太郎 | 令和8年10月1日 |
| 試験 花子 | 令和8年10月1日 |

<a id="ppt-to-pdf"></a>

### PowerPoint のファイルをまとめて PDF にする（中級）

CSVのプレゼンテーションを画面に出さずに開き、PDF で保存します（PowerPoint を PowerShell から動かします）。できあがるまで待ってから次へ進みます。

- **こんな時に:** 会議資料・配布資料を、1つずつ開いて PDF 保存しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/100_ppt_pdf.csv`（列: `ファイル`・`PDF`）

**準備**

- PowerPoint が入っていること
- CSVの「ファイル」「PDF」を書き換える
- PowerPoint は閉じておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `powershell -NoProfile -WindowStyle Hidden -Command "$p=New-Object -ComObject PowerPoint.Application; $s=$p.Presentations.Open({{ARG:ファイル}},-1,0,0); $s.SaveAs({{ARG:PDF}},32); $s.Close(); $p.Quit()"` |  |
| 2 | `LOOP_START` 繰り返し | `🔁 「{{PDF}}」というファイルがない あいだくり返す` |  |
| 3 | `WAIT` 待機 | `1000` |  |
| 4 | `LOOP_END` 繰り返しここまで |  |  |
| 5 | `WAIT` 待機 | `1000` |  |
| 6 | `IF_START` もし〜なら | `❓ もし 「{{PDF}}」というファイルがある なら` |  |
| 7 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 作成` |  |
| 8 | `ELSE` そうでなければ |  |  |
| 9 | `RECORD` 結果に記録する | `🧾 結果の「結果」に できなかった` |  |
| 10 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- PDF の保存先は CSV の「PDF」列です

**応用・発見のヒント**

- できた PDF を「PDF ができたらメールに添付して下書きする」で送れます

**見本CSV（先頭3行）**

| ファイル | PDF |
| --- | --- |
| C:\RPA作業\資料\説明資料.pptx | C:\RPA作業\PDF\説明資料.pdf |

<a id="ppt-to-images"></a>

### スライドを1枚ずつ PNG 画像にする（掲示・ホームページ用）（中級）

プレゼンテーションの全スライドを、フォルダに PNG 画像で書き出します。デジタルサイネージ・ホームページ・SNS 用の画像づくりに。

- **こんな時に:** スライドを画像にして、庁内掲示板やホームページに載せたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/101_ppt_images.csv`（列: `ファイル`・`書き出し先`）

**準備**

- PowerPoint が入っていること
- 書き出し先のフォルダを作っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `powershell -NoProfile -WindowStyle Hidden -Command "$p=New-Object -ComObject PowerPoint.Application; $s=$p.Presentations.Open({{ARG:ファイル}},-1,0,0); $s.Export({{ARG:書き出し先}},'png',1920,1080); $s.Close(); $p.Quit()"` |  |
| 2 | `WAIT` 待機 | `15000` |  |
| 3 | `RUN` アプリ起動 | `explorer "{{書き出し先}}"` |  |
| 4 | `WAIT` 待機 | `1500` |  |

**カスタマイズのポイント**

- 画像の幅は Export の 1920（ピクセル）を変えます

**応用・発見のヒント**

- 「スライドショーを自動で送り続ける」と組み合わせれば、窓口のお知らせ画面になります

**見本CSV（先頭3行）**

| ファイル | 書き出し先 |
| --- | --- |
| C:\RPA作業\資料\お知らせ.pptx | C:\RPA作業\画像\お知らせ |

<a id="ppt-kiosk"></a>

### スライドショーを自動で送り続ける（窓口のお知らせ表示）（初級）

プレゼンテーションを開いてスライドショーを始め、決めた秒数ごとに次のスライドへ進めます。最後まで行ったら最初に戻ってくり返します。

- **こんな時に:** 窓口・ロビーのモニターに、お知らせを流し続けたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/102_ppt_kiosk.csv`（列: `ファイル`・`ウィンドウ名`・`枚数`）

**準備**

- 表示するプレゼンテーションのパスとウィンドウ名をCSVに書く

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `"{{ファイル}}"` |  |
| 2 | `WAIT_FOR` ウィンドウ出現待ち | `「{{ウィンドウ名}}」を最大30秒待つ` |  |
| 3 | `WAIT` 待機 | `2000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `{{ウィンドウ名}}` |  |
| 5 | `KEY` キー送信 | `{F5}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `LOOP_START` 繰り返し | `🔁 100 回くり返す` |  |
| 8 | `LOOP_START` 繰り返し | `🔁 {{枚数}} 回くり返す` |  |
| 9 | `WAIT` 待機 | `10000` |  |
| 10 | `KEY` キー送信 | `{RIGHT}` |  |
| 11 | `LOOP_END` 繰り返しここまで |  |  |
| 12 | `KEY` キー送信 | `{HOME}` |  |
| 13 | `LOOP_END` 繰り返しここまで |  |  |

**カスタマイズのポイント**

- 切り替えの間隔は WAIT（10000＝10秒）、くり返す回数は「繰り返し」の回数です
- 止めるときは Esc を長押しします

**応用・発見のヒント**

- PowerPoint の「画面切り替え」タブで自動切り替えを設定しても同じことができます。ふじキュンなら途中で別の処理もはさめます

**見本CSV（先頭3行）**

| ファイル | ウィンドウ名 | 枚数 |
| --- | --- | --- |
| C:\RPA作業\資料\お知らせ.pptx | お知らせ | 5 |

<a id="ppt-print"></a>

### PowerPoint のファイルをまとめて印刷する（中級）

CSVのプレゼンテーションを画面に出さずに開き、いつものプリンターで印刷します（印刷が終わってから閉じます）。

- **こんな時に:** 会議の前に、たくさんの資料を1つずつ開いて印刷しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/103_ppt_print.csv`（列: `ファイル`）

**準備**

- PowerPoint が入っていること
- いつも使うプリンター（既定のプリンター）を確認しておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `powershell -NoProfile -WindowStyle Hidden -Command "$p=New-Object -ComObject PowerPoint.Application; $s=$p.Presentations.Open({{ARG:ファイル}},-1,0,0); $s.PrintOptions.PrintInBackground=0; $s.PrintOut(); $s.Close(); $p.Quit()"` |  |
| 2 | `WAIT` 待機 | `15000` |  |

**カスタマイズのポイント**

- 配布資料（1枚に複数スライド）にしたいときは、PowerPoint で一度その設定で印刷して保存しておきます

**応用・発見のヒント**

- Word・Excel・PDF などは「一覧のファイルをまとめて印刷する」が使えます

**見本CSV（先頭3行）**

| ファイル |
| --- |
| C:\RPA作業\資料\説明資料.pptx |
| C:\RPA作業\資料\お知らせ.pptx |

## PDF・印刷

<a id="print-files"></a>

### 一覧のファイルをまとめて印刷する（初級）

CSVのファイルを1つずつ、いつものアプリの「印刷」で、いつものプリンターへ送ります（Windows の右クリック →［印刷］と同じです）。

- **こんな時に:** Word・Excel・PDF など、たくさんのファイルを順番に印刷したいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/104_print_files.csv`（列: `ファイル`）

**準備**

- いつも使うプリンター（既定のプリンター）を確認しておく
- PDF は、印刷に対応したアプリ（Acrobat Reader など）が既定のときに印刷できます

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `IF_START` もし〜なら | `❓ もし 「{{ファイル}}」というファイルがない なら` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「結果」に ファイルがない` |  |
| 3 | `ELSE` そうでなければ |  |  |
| 4 | `RUN` アプリ起動 | `powershell -NoProfile -WindowStyle Hidden -Command "Start-Process -FilePath {{ARG:ファイル}} -Verb Print"` |  |
| 5 | `WAIT` 待機 | `8000` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 印刷へ送った` |  |
| 7 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- ファイルが大きいときは WAIT（8000＝8秒）を長くします

**応用・発見のヒント**

- 「フォルダのファイル名一覧を Excel に貼る」で一覧を作ると、CSVづくりが楽です

**見本CSV（先頭3行）**

| ファイル |
| --- |
| C:\RPA作業\通知文\見本太郎様_通知.docx |
| C:\RPA作業\台帳.xlsx |

<a id="word-to-pdf"></a>

### Word の文書をまとめて PDF にする（中級）

CSVの Word 文書を画面に出さずに開き、PDF で保存します（Word を PowerShell から動かします）。できあがるまで待ってから次へ進みます。

- **こんな時に:** 通知文・報告書を、1つずつ開いて PDF 保存しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/105_word_pdf.csv`（列: `文書`・`PDF`）

**準備**

- Word が入っていること
- PDF の保存先フォルダを作っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `powershell -NoProfile -WindowStyle Hidden -Command "$w=New-Object -ComObject Word.Application; $d=$w.Documents.Open({{ARG:文書}},$false,$true); $d.SaveAs2({{ARG:PDF}},17); $d.Close($false); $w.Quit()"` |  |
| 2 | `LOOP_START` 繰り返し | `🔁 「{{PDF}}」というファイルがない あいだくり返す` |  |
| 3 | `WAIT` 待機 | `1000` |  |
| 4 | `LOOP_END` 繰り返しここまで |  |  |
| 5 | `WAIT` 待機 | `1000` |  |
| 6 | `IF_START` もし〜なら | `❓ もし 「{{PDF}}」というファイルがある なら` |  |
| 7 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 作成` |  |
| 8 | `ELSE` そうでなければ |  |  |
| 9 | `RECORD` 結果に記録する | `🧾 結果の「結果」に できなかった` |  |
| 10 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 保存先は CSV の「PDF」列です

**応用・発見のヒント**

- 「Wordで通知文を1件ずつ作成して保存」のあとに使えば、PDF の通知文が人数分そろいます

**見本CSV（先頭3行）**

| 文書 | PDF |
| --- | --- |
| C:\RPA作業\通知文\見本太郎様_通知.docx | C:\RPA作業\PDF\見本太郎様_通知.pdf |
| C:\RPA作業\通知文\試験花子様_通知.docx | C:\RPA作業\PDF\試験花子様_通知.pdf |

<a id="excel-to-pdf"></a>

### Excel のブックをまとめて PDF にする（中級）

CSVのブックを画面に出さずに開き、PDF で書き出します（Excel を PowerShell から動かします）。印刷範囲の設定がそのまま使われます。

- **こんな時に:** 集計表・申請書の控えを、1つずつ開いて PDF にしているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/106_excel_pdf.csv`（列: `ブック`・`PDF`）

**準備**

- Excel が入っていること
- 各ブックの印刷範囲・ページ設定を確認しておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `powershell -NoProfile -WindowStyle Hidden -Command "$x=New-Object -ComObject Excel.Application; $x.DisplayAlerts=$false; $b=$x.Workbooks.Open({{ARG:ブック}},0,$true); $b.ExportAsFixedFormat(0,{{ARG:PDF}}); $b.Close($false); $x.Quit()"` |  |
| 2 | `LOOP_START` 繰り返し | `🔁 「{{PDF}}」というファイルがない あいだくり返す` |  |
| 3 | `WAIT` 待機 | `1000` |  |
| 4 | `LOOP_END` 繰り返しここまで |  |  |
| 5 | `WAIT` 待機 | `1000` |  |
| 6 | `IF_START` もし〜なら | `❓ もし 「{{PDF}}」というファイルがある なら` |  |
| 7 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 作成` |  |
| 8 | `ELSE` そうでなければ |  |  |
| 9 | `RECORD` 結果に記録する | `🧾 結果の「結果」に できなかった` |  |
| 10 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 保存先は CSV の「PDF」列です

**応用・発見のヒント**

- 「Excelの申請書様式に転記して1件ずつ別名保存」のあとに使えば、PDF の申請書がそろいます

**見本CSV（先頭3行）**

| ブック | PDF |
| --- | --- |
| C:\RPA作業\出力\R08-0001_見本 太郎.xlsx | C:\RPA作業\PDF\R08-0001.pdf |

<a id="pdf-then-mail"></a>

### PDF ができたらメールに添付して下書きする（上級）

Word の文書を PDF にし、できあがるのを待ってから、その PDF を添付したメールを宛先ごとに Outlook の下書きに入れます。

- **こんな時に:** 通知文を PDF にしてメールで送る、をまとめて準備したいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/107_pdf_mail.csv`（列: `氏名`・`メールアドレス`・`文書`）

**準備**

- Word と Outlook が使える PC で使う
- PDF の保存先 C:\RPA作業\PDF を作っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `SET_VAR` 変数に値を入れる | `📦 $PDF ← C:\RPA作業\PDF\{{氏名}}_通知.pdf` |  |
| 2 | `RUN` アプリ起動 | `powershell -NoProfile -WindowStyle Hidden -Command "$w=New-Object -ComObject Word.Application; $d=$w.Documents.Open({{ARG:文書}},$false,$true); $d.SaveAs2({{ARG:$PDF}},17); $d.Close($false); $w.Quit()"` |  |
| 3 | `LOOP_START` 繰り返し | `🔁 「{{$PDF}}」というファイルがない あいだくり返す` |  |
| 4 | `WAIT` 待機 | `1000` |  |
| 5 | `LOOP_END` 繰り返しここまで |  |  |
| 6 | `WAIT` 待機 | `1000` |  |
| 7 | `IF_START` もし〜なら | `❓ もし 「{{$PDF}}」というファイルがある なら` |  |
| 8 | `MAIL` メールを作る・送る | `✉ {{メールアドレス}} へ「【通知】{{氏名}} 様」（Outlookの下書きに保存）` |  |
| 9 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きに入れた` |  |
| 10 | `ELSE` そうでなければ |  |  |
| 11 | `RECORD` 結果に記録する | `🧾 結果の「結果」に PDF ができなかった` |  |
| 12 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- メールの文面は MAIL の件名・本文を書き換えます
- 送信まで自動にしたいときは、下書きで十分に確かめてから「すぐに送信する」にします

**応用・発見のヒント**

- Excel のときは「Excel のブックをまとめて PDF にする」の RUN と入れ替えます

**見本CSV（先頭3行）**

| 氏名 | メールアドレス | 文書 |
| --- | --- | --- |
| 見本 太郎 | mihon.taro@example.jp | C:\RPA作業\通知文\見本太郎様_通知.docx |

<a id="excel-print-sheet"></a>

### Excel のブックを、シートと部数を指定して印刷する（中級）

CSVの「ブック」を画面に出さずに開き、指定した「シート」を「部数」だけ既定のプリンターで印刷します（Excel を PowerShell から動かします）。

- **こんな時に:** 会議資料・配布用の名簿など、決まったシートを決まった部数だけ毎回印刷しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/125_excel_print.csv`（列: `ブック`・`シート`・`部数`）

**準備**

- Excel が入っていること
- 各シートの印刷範囲・ページ設定を確認しておく
- 既定のプリンターを確認しておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `既定のプリンターに送るよ。最初は部数を1にして試してね` |  |
| 2 | `RUN` アプリ起動 | `powershell -NoProfile -WindowStyle Hidden -Command "$x=New-Object -ComObject Excel.Application; $x.DisplayAlerts=$false; $b=$x.Workbooks.Open({{ARG:ブック}},0,$true); $b.Worksheets.Item({{ARG:シート}}).PrintOut([Type]::Missing,[Type]::Missing,[int]{{ARG:部数}}); $b.Close($false); $x.Quit()"` |  |
| 3 | `WAIT` 待機 | `10000` |  |
| 4 | `RECORD` 結果に記録する | `🧾 結果の「結果」に {{シート}} を {{部数}} 部、印刷に送った` |  |

**カスタマイズのポイント**

- シートは名前でも番号（1、2…）でも指定できます。番号のときは RUN の {{ARG:シート}} を [int]{{ARG:シート}} に書き換えます
- 印刷が終わるまでの待ち時間は WAIT（10000＝10秒）です。RUN は印刷の終わりを待たないので、枚数が多いときは長くします

**応用・発見のヒント**

- 用紙の向きや余白は、ブックのページ設定がそのまま使われます。まず1部だけで試しましょう

**見本CSV（先頭3行）**

| ブック | シート | 部数 |
| --- | --- | --- |
| C:\RPA作業\会議資料.xlsx | 配布用 | 10 |
| C:\RPA作業\名簿.xlsx | 名簿 | 2 |

<a id="excel-form-print"></a>

### Excel の帳票（様式）に1行ずつ書き込んで、そのつど印刷する（中級）

名簿の1行ぶんを、Excel の帳票のブックの決まったセルに書き込み、そのシートを1部印刷します。全員分の帳票が順に印刷されます。

- **こんな時に:** 受講票・受付票・領収書の控えなど、1人1枚の帳票を印刷しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/271_form_print.csv`（列: `氏名`・`講座`・`受講番号`）

**準備**

- 帳票のブック（見本は C:\RPA作業\帳票.xlsx）の、名前などを入れるセルを確かめる
- 帳票のブックは閉じておく
- 既定のプリンターを確かめる。最初は1行だけで試す

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_WRITE` Excelのセルに書く | `🖊 帳票.xlsx の C3 に {{氏名}} を書く` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 帳票.xlsx の C4 に {{講座}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 帳票.xlsx の C5 に {{受講番号}} を書く` |  |
| 4 | `COMMENT` コメント | `書いたら、別の Excel で1部印刷するよ（実行中のブックは、行が終わるたびに保存されているよ）` |  |
| 5 | `RUN` アプリ起動 | `powershell -NoProfile -WindowStyle Hidden -Command "$x=New-Object -ComObject Excel.Application; $x.DisplayAlerts=$false; $b=$x.Workbooks.Open('C:\RPA作業\帳票.xlsx',0,$true); $b.Worksheets.Item(1).PrintOut(); $b.Close($false); $x.Quit()"` |  |
| 6 | `WAIT` 待機 | `8000` |  |
| 7 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 印刷に送った` |  |

**カスタマイズのポイント**

- 書き込むセルは「Excelのセルに書く」のセル番地で変えます
- 印刷が終わるまでの待ち時間は WAIT（8000＝8秒）です

**応用・発見のヒント**

- 印刷の代わりに PDF にしたいときは「Excel のブックをまとめて PDF にする」と組み合わせます

**見本CSV（先頭3行）**

| 氏名 | 講座 | 受講番号 |
| --- | --- | --- |
| 見本 太郎 | はじめての書道 | 001 |
| 試験 花子 | はじめての書道 | 002 |

## ブラウザ・Web

<a id="web-form-input"></a>

### Web のフォームに1件ずつ入力する（Tab で項目を移動）（中級）

Edge で入力フォームのページを開き、最初の項目をクリックしてから、CSVの値を Tab で次の項目へ進みながら入力し、送信の前に人が確認します。

- **こんな時に:** 電子申請・アンケート・庁内の Web システムに、同じ形の入力をくり返すとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/108_web_form.csv`（列: `URL`・`氏名`・`メール`・`内容`）

**準備**

- Microsoft Edge が使えること
- CSVの URL を自分の職場のページに書き換える（見本は架空です）
- 最初の項目の名前（見本は「氏名」）を確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `msedge "{{URL}}"` |  |
| 2 | `WAIT` 待機 | `4000` |  |
| 3 | `SWITCH` ウィンドウ切替 | `Edge` |  |
| 4 | `CLICK_NAME` 名前でクリック | `氏名` |  |
| 5 | `WAIT` 待機 | `300` |  |
| 6 | `TEXT` 文字列貼付 | `{{氏名}}` |  |
| 7 | `KEY` キー送信 | `{TAB}` |  |
| 8 | `TEXT` 文字列貼付 | `{{メール}}` |  |
| 9 | `KEY` キー送信 | `{TAB}` |  |
| 10 | `TEXT` 文字列貼付 | `{{内容}}` |  |
| 11 | `CONFIRM` 確認ポイント（人が確認） | `{{氏名}} さんの入力内容を確かめて、送信ボタンを押したら［▶ 続行］` |  |
| 12 | `KEY` キー送信 | `^w` |  |
| 13 | `WAIT` 待機 | `800` |  |

**カスタマイズのポイント**

- 最初の項目の場所は CLICK_NAME（項目名）で指定しています。うまくいかないときは CLICK_POS に替えます
- 項目の数に合わせて TEXT と KEY {TAB} の組を増やします

**応用・発見のヒント**

- 慣れたら CONFIRM を外し、送信ボタンを CLICK_NAME で押せば完全自動になります（最初は必ず確認つきで）

**見本CSV（先頭3行）**

| URL | 氏名 | メール | 内容 |
| --- | --- | --- | --- |
| https://form.example.jp/entry | 見本 太郎 | mihon.taro@example.jp | 説明会に参加します |

<a id="web-page-value"></a>

### Web ページの文字をまるごと写して、必要な値だけ取り出す（中級）

ページを開いて Ctrl+A → Ctrl+C で文字を全部コピーし、正規表現で「○○件」のような値だけを取り出して記録します。

- **こんな時に:** Web の検索結果・集計ページの数字を、毎日 Excel に写しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/109_web_value.csv`（列: `URL`・`項目`）

**準備**

- Microsoft Edge が使えること
- CSVの URL を書き換える（見本は架空です）
- 取り出したい値のまわりの文字（見本は「件」）を確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `msedge "{{URL}}"` |  |
| 2 | `WAIT` 待機 | `5000` |  |
| 3 | `SWITCH` ウィンドウ切替 | `Edge` |  |
| 4 | `KEY` キー送信 | `^a` |  |
| 5 | `COPY` コピーして変数へ | `ページ` |  |
| 6 | `STR_OP` 文字を加工する | `✂ $件数 ← {{$ページ}} を正規表現で取り出す` |  |
| 7 | `RECORD` 結果に記録する | `🧾 結果の「件数」に {{$件数}}` |  |
| 8 | `KEY` キー送信 | `^w` |  |
| 9 | `WAIT` 待機 | `800` |  |

**カスタマイズのポイント**

- 取り出し方は「文字を加工する」のパターン A（見本は ([0-9,]+)\s*件）で決まります

**応用・発見のヒント**

- ⏰ 予定 で毎朝動かし、値を「Excelのセルに書く」で台帳に残すと、推移の記録が自動になります

**見本CSV（先頭3行）**

| URL | 項目 |
| --- | --- |
| https://stat.example.jp/today | 本日の受付件数 |

<a id="web-watch-text"></a>

### ページを定期的に読み直して、文字が出たら知らせる（中級）

決めた間隔でページを再読み込み（F5）し、文字をまるごと写して、目当ての言葉（見本は「受付開始」）が出たら知らせて止まります。

- **こんな時に:** 受付開始・更新のお知らせ・処理完了の表示を、画面の前で待ち続けたくないとき。
- **対象ウィンドウ:** `Edge`
- **見本CSV:** `samples/110_web_watch.csv`（列: `言葉`）

**準備**

- 見張るページを Edge で開いておく（ウィンドウ名に「Edge」が入ります）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `SWITCH` ウィンドウ切替 | `Edge` |  |
| 2 | `LOOP_START` 繰り返し | `🔁 120 回くり返す` |  |
| 3 | `KEY` キー送信 | `{F5}` |  |
| 4 | `WAIT` 待機 | `5000` |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `COPY` コピーして変数へ | `ページ` |  |
| 7 | `KEY` キー送信 | `{ESC}` |  |
| 8 | `IF_START` もし〜なら | `❓ もし 「{{$ページ}}」が「{{言葉}}」を含む なら` |  |
| 9 | `CONFIRM` 確認ポイント（人が確認） | `「{{言葉}}」が出たよ！（{{NOW}}）` |  |
| 10 | `BREAK` 繰り返しを抜ける |  |  |
| 11 | `IF_END` もし〜ならここまで |  |  |
| 12 | `WAIT` 待機 | `60000` |  |
| 13 | `LOOP_END` 繰り返しここまで |  |  |

**カスタマイズのポイント**

- 間隔は WAIT（60000＝1分）、見張る長さは「繰り返し」の上限（120回＝約2時間）です
- 知らせ方は CONFIRM です。メールで知らせたいときは MAIL に替えます

**応用・発見のヒント**

- ページの文字が増えすぎるときは、Ctrl+A の代わりに READ_TEXT（文字認識）で決まった範囲だけ読むこともできます

**見本CSV（先頭3行）**

| 言葉 |
| --- |
| 受付開始 |

<a id="web-download-list"></a>

### URL の一覧からファイルを順にダウンロードする（初級）

CSVの URL を1つずつ Edge で開き、ダウンロードが始まるのを待ちます。様式・資料の一括入手に。

- **こんな時に:** 国・県のページから、様式や資料をいくつもダウンロードするとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/111_download.csv`（列: `URL`・`メモ`）

**準備**

- Microsoft Edge が使えること
- Edge の設定で「ダウンロード時の動作を毎回確認する」をオフにしておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `msedge "{{URL}}"` |  |
| 2 | `WAIT` 待機 | `5000` |  |

**カスタマイズのポイント**

- ファイルが大きいときは WAIT（5000＝5秒）を長くします

**応用・発見のヒント**

- ダウンロードしたあと「ファイルを年度・種類ごとのフォルダへ振り分ける」で整理できます

**見本CSV（先頭3行）**

| URL | メモ |
| --- | --- |
| https://www.example.jp/files/youshiki1.xlsx | 様式1（架空） |
| https://www.example.jp/files/youshiki2.docx | 様式2（架空） |

<a id="web-search-shot"></a>

### キーワードを順に検索して、結果の画面を保存する（初級）

CSVのキーワードごとに Edge で検索し、結果の画面を画像で保存して閉じます。調べものの記録や証跡に。

- **こんな時に:** 事業者名・制度名などを、1つずつ検索して確認しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/112_search_shot.csv`（列: `キーワード`）

**準備**

- Microsoft Edge が使えること

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `msedge "https://www.bing.com/search?q={{キーワード}}"` |  |
| 2 | `WAIT` 待機 | `4000` |  |
| 3 | `SWITCH` ウィンドウ切替 | `Edge` |  |
| 4 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「検索_{{キーワード}}」（ウィンドウ）` |  |
| 5 | `KEY` キー送信 | `^w` |  |
| 6 | `WAIT` 待機 | `800` |  |

**カスタマイズのポイント**

- 検索サイトは RUN の URL（見本は Bing）を変えます。庁内の検索ページにも使えます

**応用・発見のヒント**

- 画面全体を撮りたいときは SCREENSHOT の範囲を「画面全体」にします

**見本CSV（先頭3行）**

| キーワード |
| --- |
| 見本市 子育て支援 |
| 見本市 防災マップ |

<a id="web-login-prepare"></a>

### 業務システムのログイン画面を開いて、利用者IDまで入れておく（中級）

Edge でシステムのログインページを開き、利用者IDの欄に ID を入れて、パスワードの欄にカーソルを移して止まります（パスワードは人が入れます）。

- **こんな時に:** 毎朝・何度も同じシステムにログインしているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/113_login_prepare.csv`（列: `URL`・`利用者ID`）

**準備**

- CSVの URL と利用者ID を書き換える（見本は架空です）
- IDの欄の名前（見本は「利用者ID」）を確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `RUN` アプリ起動 | `msedge "{{URL}}"` |  |
| 2 | `WAIT` 待機 | `5000` |  |
| 3 | `SWITCH` ウィンドウ切替 | `Edge` |  |
| 4 | `CLICK_NAME` 名前でクリック | `利用者ID` |  |
| 5 | `WAIT` 待機 | `300` |  |
| 6 | `KEY` キー送信 | `^a` |  |
| 7 | `TEXT` 文字列貼付 | `{{利用者ID}}` |  |
| 8 | `KEY` キー送信 | `{TAB}` |  |
| 9 | `COMMENT` コメント | `ここで止めるよ。パスワードは自分で入れてね` |  |

**カスタマイズのポイント**

- パスワードはマクロに書かないでください（ファイルを見た人に知られてしまいます）

**応用・発見のヒント**

- 「朝の始業準備」とつなげれば、出勤後の準備がボタン1つになります

**見本CSV（先頭3行）**

| URL | 利用者ID |
| --- | --- |
| https://system.example.jp/login | U0001 |

## メール・Outlook

<a id="mail-attach-each"></a>

### 宛先ごとに添付ファイル付きのメールを下書きする（Outlook）（中級）

CSVの宛先ごとに、本人あてのファイル（例: 氏名.pdf）を添付したメールを作り、Outlook の下書きに保存します。送信はしないので、最後に人が見直して送れます。

- **こんな時に:** 通知書・調査票・案内文などを、相手ごとに別のファイルで送るとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/66_mail_attach.csv`（列: `氏名`・`メールアドレス`・`締切`）

**準備**

- Outlook が使える PC で使う（［🩺 環境チェック］で確認）
- 添付するファイルを C:\RPA作業\送付 に「氏名.pdf」の名前で用意しておく（見本のファイル名です）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `MAIL` メールを作る・送る | `✉ {{メールアドレス}} へ「【ご案内】調査票の送付について（{{締切…」（Outlookの下書きに保存）` |  |

**カスタマイズのポイント**

- 送り方を「メールサーバーから直接送信」や「メールアプリを開くだけ」に変えられます
- すぐ送信したいときは「Outlook のとき」を「すぐに送信する」にしますが、まずは下書きで中身を確認してください

**応用・発見のヒント**

- 「Wordで通知文を1件ずつ作成して保存」と組み合わせると、文書作成からメールの下書きまで一気に終わります

**見本CSV（先頭3行）**

| 氏名 | メールアドレス | 締切 |
| --- | --- | --- |
| 見本 太郎 | mihon.taro@example.jp | 10月20日 |
| 試験 花子 | shiken.hanako@example.jp | 10月27日 |

<a id="mail-report"></a>

### 処理が終わったら、件数をメールで報告する（中級）

1行ごとの処理（見本はメモ帳への入力）をしながら件数を数え、最後の1行のあとで「何件処理したか」を書いたメールを作ります。スケジュールで夜間に動かしたときの結果報告に便利です。

- **こんな時に:** ⏰ 予定で自動実行したロボットの結果を、翌朝メールで確認したいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/67_mail_report.csv`（列: `氏名`）

**準備**

- Outlook が使える PC で使う（または送り方をメールアプリ（mailto）に変える）
- 宛先を自分のアドレスに変える

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `準備：メモ帳を開いて件数を0にする（最初の1行だけ）` | 最初の1行だけ |
| 2 | `RUN` アプリ起動 | `notepad.exe` |  |
| 3 | `WAIT` 待機 | `2000` |  |
| 4 | `SET_VAR` 変数に値を入れる | `📦 $件数 ← 0` |  |
| 5 | `GROUP_END` グループ終了 |  |  |
| 6 | `SWITCH` ウィンドウ切替 | `メモ帳` |  |
| 7 | `TEXT` 文字列貼付 | `{{氏名}}⏎` |  |
| 8 | `SET_VAR` 変数に値を入れる | `📦 $件数 ← {{$件数}}+1（計算）` |  |
| 9 | `GROUP_START` グループ | `報告メール（最後の1行だけ）` | 最後の1行だけ |
| 10 | `MAIL` メールを作る・送る | `✉ jibun@example.jp へ「【RPA】処理完了の報告（{{TODAY…」（Outlookの下書きに保存）` |  |
| 11 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 報告メールは「最後の1行だけ」グループの中にあります
- エラーがあった行も知らせたいときは「エラー時の処理」で件数を別に数えます

**応用・発見のヒント**

- ⏰ 予定 と組み合わせると「夜中に処理 → 朝メールで結果を確認」という完全な無人運転になります

**見本CSV（先頭3行）**

| 氏名 |
| --- |
| 見本 太郎 |
| 試験 花子 |
| 練習 一郎 |

<a id="mail-notice-each"></a>

### 宛先ごとに名前を差し込んだお知らせメールを下書きする（初級）

CSVの宛先ごとに、氏名・日時を差し込んだ案内メールを Outlook の下書きに入れます。中身を確かめてから、人が送信します。

- **こんな時に:** 説明会・会議の案内を、一人ずつ名前を入れて送りたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/114_mail_notice.csv`（列: `氏名`・`メールアドレス`・`日時`・`会場`）

**準備**

- Outlook が使える PC で使う

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `MAIL` メールを作る・送る | `✉ {{メールアドレス}} へ「【ご案内】説明会のお知らせ（{{日時}}…」（Outlookの下書きに保存）` |  |

**カスタマイズのポイント**

- 件名・本文は MAIL の中を書き換えます（{{列名}} で CSV の値を差し込めます）

**応用・発見のヒント**

- 確かめて問題がなければ、送り方を「すぐに送信する」にすると送信まで自動です

**見本CSV（先頭3行）**

| 氏名 | メールアドレス | 日時 | 会場 |
| --- | --- | --- | --- |
| 見本 太郎 | mihon.taro@example.jp | 10月20日 14時 | 第1会議室 |
| 試験 花子 | shiken.hanako@example.jp | 10月20日 14時 | 第1会議室 |

<a id="mail-deadline-remind"></a>

### 期限が7日以内の人にだけ、督促メールを下書きする（中級）

CSVの「期限」と今日の日付をくらべ、期限まで7日以内でまだ「済」でない人にだけ、督促のメールを下書きします。

- **こんな時に:** 提出期限の近い人だけに、もれなく声をかけたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/115_mail_remind.csv`（列: `氏名`・`メールアドレス`・`期限`・`状況`）

**準備**

- Outlook が使える PC で使う
- 期限は 2026/10/20 の形で書く

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `STR_OP` 文字を加工する | `✂ $締め日 ← {{TODAY}} を日付に A 日を足す（マイナスで引く・2026/10/15 形式になる）` |  |
| 2 | `STR_OP` 文字を加工する | `✂ $締め日 ← {{$締め日}} を置換` |  |
| 3 | `STR_OP` 文字を加工する | `✂ $期限の数 ← {{期限}} を置換` |  |
| 4 | `IF_START` もし〜なら | `❓ もし 「{{状況}}」が「済」と等しい なら` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 提出済み` |  |
| 6 | `ELSE` そうでなければ |  |  |
| 7 | `IF_START` もし〜なら | `❓ もし 「{{$期限の数}}」が「{{$締め日}}」以下 なら` |  |
| 8 | `MAIL` メールを作る・送る | `✉ {{メールアドレス}} へ「【ご確認】提出期限（{{期限}}）が近づ…」（Outlookの下書きに保存）` |  |
| 9 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 督促を下書き` |  |
| 10 | `ELSE` そうでなければ |  |  |
| 11 | `RECORD` 結果に記録する | `🧾 結果の「結果」に まだ期限に余裕あり` |  |
| 12 | `IF_END` もし〜ならここまで |  |  |
| 13 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 何日前から知らせるかは「文字を加工する」の日付の計算（7）で変えます

**応用・発見のヒント**

- ⏰ 予定 で毎朝動かせば、督促の出し忘れがなくなります

**見本CSV（先頭3行）**

| 氏名 | メールアドレス | 期限 | 状況 |
| --- | --- | --- | --- |
| 見本 太郎 | mihon.taro@example.jp | 2026/10/20 |  |
| 試験 花子 | shiken.hanako@example.jp | 2026/10/20 | 済 |
| 練習 一郎 | renshu.ichiro@example.jp | 2026/12/01 |  |

<a id="mail-attach-if-exists"></a>

### 添付するファイルがある人にだけ、メールを下書きする（中級）

宛先ごとに、添付するファイルがあるかを先に確かめ、あれば添付してメールを下書きします。ない人は実行結果に「ファイルなし」と残します。

- **こんな時に:** 通知書・回答書を、できた人から順にメールで送りたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/116_mail_attach_if.csv`（列: `氏名`・`メールアドレス`）

**準備**

- Outlook が使える PC で使う
- 添付ファイルの置き場所 C:\RPA作業\PDF を確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `IF_START` もし〜なら | `❓ もし 「C:\RPA作業\PDF\{{氏名}}_…」というファイルがある なら` |  |
| 2 | `MAIL` メールを作る・送る | `✉ {{メールアドレス}} へ「【送付】通知書（{{氏名}} 様）」（Outlookの下書きに保存）` |  |
| 3 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きに入れた` |  |
| 4 | `ELSE` そうでなければ |  |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に ファイルなし` |  |
| 6 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- ファイル名のルールは C:\RPA作業\PDF\{{氏名}}_通知.pdf の部分です

**応用・発見のヒント**

- 「PDF ができたらメールに添付して下書きする」は、PDF づくりからまとめて行います

**見本CSV（先頭3行）**

| 氏名 | メールアドレス |
| --- | --- |
| 見本 太郎 | mihon.taro@example.jp |
| 試験 花子 | shiken.hanako@example.jp |

<a id="mail-weekly-report"></a>

### 毎週の定型報告メールを、日付入りで下書きする（初級）

件名に今日の日付を入れた定型の報告メールを、Outlook の下書きに入れます。⏰ 予定 で毎週決まった曜日に動かすと、書き出しの手間がなくなります。

- **こんな時に:** 週報・日報など、形の決まったメールを毎回ゼロから書いているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/117_weekly_report.csv`（列: `宛先`・`CC`）

**準備**

- Outlook が使える PC で使う
- 宛先を自分の職場のアドレスに書き換える

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `ASK` 値を入力してもらう | `✍ 入力してもらう → $今週のこと` |  |
| 2 | `MAIL` メールを作る・送る | `✉ {{宛先}} へ「【週報】{{TODAY_JP}}」（Outlookの下書きに保存）` |  |

**カスタマイズのポイント**

- 本文の決まり文句は MAIL の本文を書き換えます

**応用・発見のヒント**

- 「ASK（実行のはじめに聞く）」で今週のトピックを聞いて差し込むと、さらに書く量が減ります

**見本CSV（先頭3行）**

| 宛先 | CC |
| --- | --- |
| kakaricho@example.jp | kachou@example.jp |

<a id="mail-mailto"></a>

### Outlook がない PC で、メールアプリに宛先と件名を入れて開く（初級）

メールアプリ（mailto）を開いて、宛先・件名・本文が入った作成画面を出します。送信は人が押します（添付はできません）。

- **こんな時に:** Outlook 以外のメールソフト・Web メールを使っている PC で、定型メールを作りたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/118_mailto.csv`（列: `氏名`・`メールアドレス`）

**準備**

- 既定のメールアプリが設定されていること

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `MAIL` メールを作る・送る | `✉ {{メールアドレス}} へ「【ご連絡】{{氏名}} 様」（メールアプリで作成）` |  |
| 2 | `WAIT` 待機 | `3000` |  |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `{{氏名}} さんのメールを確かめて送信したら［▶ 続行］` |  |

**カスタマイズのポイント**

- 開くまでの待ち時間は WAIT（3000＝3秒）です

**応用・発見のヒント**

- Outlook がある PC なら「宛先ごとに名前を差し込んだお知らせメールを下書きする」のほうが楽です

**見本CSV（先頭3行）**

| 氏名 | メールアドレス |
| --- | --- |
| 見本 太郎 | mihon.taro@example.jp |

<a id="mail-attendance-ask"></a>

### 会議・行事の出欠を、相手ごとにメールで問い合わせる（初級）

会議や行事の名前・日時・返事の期限を差し込んで、出欠の問い合わせメールを下書きします。

- **こんな時に:** 外部の委員や関係団体に、出欠を聞いているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/268_mail-attendance-ask.csv`（列: `相手`・`メール`・`行事`・`日時`・`返事の期限`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【出欠のご確認】{{行事}}（{{日時}…」（Outlookの下書きに保存）` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- まず自分あてのアドレスで試して、届くメールの見た目を確かめましょう

**見本CSV（先頭3行）**

| 相手 | メール | 行事 | 日時 | 返事の期限 |
| --- | --- | --- | --- | --- |
| 見本 太郎 様 | mihon@example.jp | 地域連絡会 | 2026/11/20 14:00 | 2026/11/10 |
| 試験 花子 様 | shiken@example.jp | 地域連絡会 | 2026/11/20 14:00 | 2026/11/10 |

<a id="mail-document-request"></a>

### 書類の提出をお願いするメールを、相手ごとに下書き（初級）

必要な書類の名前・提出先・期限を差し込んで、提出のお願いのメールを下書きします。

- **こんな時に:** 補助金の実績報告・名簿・調査票などの提出をお願いするとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/269_mail-document-request.csv`（列: `相手`・`メール`・`書類`・`期限`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【ご提出のお願い】{{書類}}（{{期限…」（Outlookの下書きに保存）` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- まず自分あてのアドレスで試して、届くメールの見た目を確かめましょう

**見本CSV（先頭3行）**

| 相手 | メール | 書類 | 期限 |
| --- | --- | --- | --- |
| 見本町内会 様 | chonaikai@example.jp | 活動報告書 | 2026/11/30 |
| 試験サークル 様 | circle@example.jp | 会員名簿 | 2026/11/30 |

<a id="mail-holiday-contact"></a>

### 年末年始・連休中の連絡先のお知らせを、関係先へ下書き（初級）

休みの期間と、その間の緊急の連絡先を差し込んで、関係先ごとにお知らせのメールを下書きします。

- **こんな時に:** 年末年始やゴールデンウィークの前に、取引先や関係団体へ連絡するとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/270_mail-holiday-contact.csv`（列: `相手`・`メール`・`休みの期間`・`緊急の連絡先`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【お知らせ】休業期間（{{休みの期間}}…」（Outlookの下書きに保存）` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- まず自分あてのアドレスで試して、届くメールの見た目を確かめましょう

**見本CSV（先頭3行）**

| 相手 | メール | 休みの期間 | 緊急の連絡先 |
| --- | --- | --- | --- |
| 見本商事 様 | mihon@example.jp | 12/29〜1/3 | 000-0000-0001（当番） |
| 試験設備 様 | shiken@example.jp | 12/29〜1/3 | 000-0000-0001（当番） |

<a id="mail-thanks-after-event"></a>

### 行事のあと、参加者へお礼とアンケートのお願いを下書き（初級）

参加者ごとに名前を差し込んで、お礼とアンケート（URL）のお願いのメールを下書きします。

- **こんな時に:** 講座・説明会・イベントのあとに、参加者へお礼を送るとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/272_thanks_event.csv`（列: `氏名`・`メール`・`行事`）

**準備**

- Outlook が使える PC で使う
- アンケートのURLを本文の見本（https://example.jp/...）から書き換える

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【お礼】{{行事}}へのご参加ありがとう…」（Outlookの下書きに保存）` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |

**カスタマイズのポイント**

- 本文は「メールを作る・送る」の本文で変えます

**応用・発見のヒント**

- 参加しなかった人には、「もし〜なら」で別の文面（資料の送付など）に分けられます

**見本CSV（先頭3行）**

| 氏名 | メール | 行事 |
| --- | --- | --- |
| 見本 太郎 | sanka1@example.jp | 防災講演会 |
| 試験 花子 | sanka2@example.jp | 防災講演会 |

## 発見！便利ワザ

<a id="trick-folders"></a>

### CSVの名前でフォルダを一括作成（初級）

画面操作をせず、Windowsのコマンド（mkdir）を RUN で呼び出して、CSVに書いた名前のフォルダを一気に作ります。「2026年度\01_申請書」のような階層もOK。

- **こんな時に:** 年度替わりのフォルダ準備、案件ごと・利用者ごとのフォルダ作成。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/20_folders.csv`（列: `フォルダ名`）

**準備**

- 作成先 C:\RPA作業 を自分の場所に書き換える（ネットワークドライブも可）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `画面は操作しないよ。RUNでWindowsのコマンドを呼ぶだけ！` |  |
| 2 | `RUN` アプリ起動 | `cmd /c mkdir "C:\RPA作業\{{フォルダ名}}"` |  |
| 3 | `WAIT` 待機 | `500` |  |

**カスタマイズのポイント**

- 作成先は RUN の中の C:\RPA作業\ の部分です

**応用・発見のヒント**

- RUN は「アプリ起動」だけでなく、Windowsのコマンドを何でも呼べます。ファイルのコピー（copy）や名前変更（ren）にも応用できます
- 黒い画面が一瞬出ますが正常です

**見本CSV（先頭3行）**

| フォルダ名 |
| --- |
| 2026年度\01_申請書 |
| 2026年度\02_決定通知 |
| 2026年度\03_照会回答 |

<a id="trick-rename"></a>

### ファイル名を一覧どおりに一括変更（中級）

「変更前」「変更後」の2列のCSVどおりに、ファイル名をまとめて変えます（🗂 ファイルをコピー・移動・名前変更 の「名前を変える」）。スキャンした書類に氏名を付けるときなどに便利です。

- **こんな時に:** スキャナーが付けた連番ファイル名を、意味のある名前に付け替えるとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/21_rename.csv`（列: `変更前`・`変更後`）

**準備**

- 対象フォルダ C:\RPA作業\スキャン を自分の場所に書き換える
- 念のため、フォルダのコピー（バックアップ）を取っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `念のためフォルダのバックアップを取ってから実行してね` |  |
| 2 | `FILE_OP` ファイルをコピー・移動・名前変更 | `🗂 {{変更前}} を名前変更 → {{変更後}}` |  |
| 3 | `RECORD` 結果に記録する | `🧾 結果の「結果」に {{変更後}}` |  |

**カスタマイズのポイント**

- フォルダは 🗂 の「元のファイル」の C:\RPA作業\スキャン\ の部分です
- 変更後の名前には「\」を含められません（同じフォルダ内での名前変更です）
- 変更後の名前のファイルがすでにあると、上書きせずにエラーで止まります

**応用・発見のヒント**

- エクスプローラーで対象ファイルを選んで「パスのコピー」→Excelに貼る→CSV化、とすると一覧づくりが速いです

**見本CSV（先頭3行）**

| 変更前 | 変更後 |
| --- | --- |
| scan0001.pdf | 見本太郎_申請書.pdf |
| scan0002.pdf | 試験花子_申請書.pdf |
| scan0003.pdf | 練習一郎_申請書.pdf |

<a id="trick-calc"></a>

### 電卓で検算して結果を記録（中級）

Windowsの電卓に「単価×数量」を入力し、答えをコピーして記録します。結果CSVで「台帳の金額」と「電卓の答え」を並べると、計算ミスが一目で見つかります。

- **こんな時に:** 手計算・手入力された台帳の金額が正しいかの点検。見本データには1件だけ間違いが入っています。探してみてください。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/22_calc.csv`（列: `品名`・`単価`・`数量`・`台帳の金額`）

**準備**

- 特になし（最初の1行で電卓を起動します）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `準備：電卓を起動（最初の1行だけ）` | 最初の1行だけ |
| 2 | `RUN` アプリ起動 | `calc.exe` |  |
| 3 | `WAIT` 待機 | `3000` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `SWITCH` ウィンドウ切替 | `電卓` |  |
| 6 | `KEY` キー送信 | `{ESC}` |  |
| 7 | `TEXT` 文字列貼付 | `{{単価}}` |  |
| 8 | `KEY` キー送信 | `*` |  |
| 9 | `TEXT` 文字列貼付 | `{{数量}}` |  |
| 10 | `KEY` キー送信 | `{ENTER}` |  |
| 11 | `WAIT` 待機 | `300` |  |
| 12 | `COPY` コピーして変数へ | `電卓の答え` |  |

**カスタマイズのポイント**

- 足し算なら KEY「*」を KEY「{+}」に変えます（SendKeys では + は {+} と書きます）

**応用・発見のヒント**

- COPY は「画面の答えを持ち帰る」機能。電卓に限らず、システムの計算結果の記録にも使えます

**見本CSV（先頭3行）**

| 品名 | 単価 | 数量 | 台帳の金額 |
| --- | --- | --- | --- |
| コピー用紙A4 | 550 | 20 | 11000 |
| ボールペン | 110 | 36 | 3960 |
| クリアファイル | 33 | 150 | 4590 |

<a id="trick-interval"></a>

### 一定間隔で画面を記録（定点観測）（初級）

CSVの行数ぶん「待つ→画面全体を撮る」を繰り返します。CSVの行数＝繰り返し回数として使うワザです。

- **こんな時に:** 夜間バッチや大量処理の進み具合を、席を外している間も記録しておきたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/23_interval.csv`（列: `回`）

**準備**

- 特になし

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `CSVの行数ぶん繰り返すよ（見本は5回・10秒おき）` |  |
| 2 | `WAIT` 待機 | `10000` |  |
| 3 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「定点_{{ROW}}_{{NOW}}」（全体）` |  |

**カスタマイズのポイント**

- 間隔は WAIT の値です（見本は10秒。1分なら60000）
- 回数はCSVの行数です。10回なら10行にします

**応用・発見のヒント**

- 「CSVの行数＝回数」の考え方で、CSVがいらない作業も何回でも繰り返せます

**見本CSV（先頭3行）**

| 回 |
| --- |
| 1 |
| 2 |
| 3 |

<a id="trick-placeholders"></a>

### 今日の日付・和暦・連番など「自動で入る値」を一覧で見る（初級）

{{TODAY}}・{{WAREKI}}・{{ROW}} など、どこにでも書ける「自動で入る値」と、日付の計算（30日後・和暦）の結果をメモ帳に書き出します。どんな値になるかを目で見て覚えられます。

- **こんな時に:** ファイル名や件名に日付・連番を入れたいけれど、どの書き方で何が入るのか分からないとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/124_placeholders.csv`（列: `メモ`）

**準備**

- 特になし（メモ帳は自動で開きます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `準備：メモ帳を開く（最初の1行だけ）` | 最初の1行だけ |
| 2 | `RUN` アプリ起動 | `notepad.exe` |  |
| 3 | `WAIT` 待機 | `2000` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `STR_OP` 文字を加工する | `✂ $30日後 ← {{TODAY}} を日付に A 日を足す（マイナスで引く・2026/10/15 形式になる）` |  |
| 6 | `STR_OP` 文字を加工する | `✂ $30日後の和暦 ← {{$30日後}} を日付を和暦にする（令和8年10月1日）` |  |
| 7 | `SWITCH` ウィンドウ切替 | `メモ帳` |  |
| 8 | `TEXT` 文字列貼付 | `■ {{ROW}}行目（{{メモ}}）⏎TODAY＝{{TODAY}}　TODAY_JP＝{{TODAY_JP}}⏎WAREKI＝{{WAREKI}}　WAREKI_YEAR＝{{WAREKI_YEAR}}⏎YYYYMMDD＝{{YYYYMMDD}}　TIMESTAMP＝{{TIMESTAMP}}　NOW＝{{NOW}}⏎YEAR＝{{YEAR}}　MONTH＝{{MONTH}}　DAY＝{{DAY}}　ROW+1＝{{ROW+1}}⏎30日後＝{{$30日後}}（{{$30日後の和暦}}）⏎⏎` |  |

**カスタマイズのポイント**

- 日数は「文字を加工する」の日付の足し算（30）で変えます。マイナスにすると○日前になります

**応用・発見のヒント**

- ここで見た書き方は、TEXT・ファイル名・メールの件名・SCREENSHOT の名前など、ほとんどの欄で使えます

**見本CSV（先頭3行）**

| メモ |
| --- |
| 1行目 |
| 2行目 |

<a id="trick-table-csv"></a>

### 画面の一覧表を、丸ごとCSVに保存する（初級）

前に出ている画面の一覧表（検索結果・照会結果など）を、見出しと一緒にCSVファイルに保存します。一覧を手で写したり、1件ずつコピーしたりする手間がなくなります。

- **こんな時に:** システムの検索結果を Excel で集計したいけれど、CSV に出力する機能がないとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/159_table_csv.csv`（列: `メモ`）

**準備**

- 一覧表が表示された画面を前に出しておく
- 表の名前は空のままでOK（いちばん大きい表を読みます）。表が2つ以上あるときは、編集画面の［🎯 部品を指す］で表を指します

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `▶ を押したら3秒以内に、一覧表の画面を前に出してね` |  |
| 2 | `WAIT` 待機 | `3000` |  |
| 3 | `TABLE_READ` 表を読み取ってCSVに保存 | `📋 いちばん大きい表を読み取って 一覧_{{TIMESTAMP}}.csv に保存` |  |
| 4 | `RECORD` 結果に記録する | `🧾 結果の「件数」に {{$件数}}` |  |

**カスタマイズのポイント**

- 保存先は TABLE_READ のパス（見本は ふじキュンのフォルダの 一覧_日付.csv）で変えます
- 保存したCSVは、そのまま別のマクロのCSVとして読み込めます

**応用・発見のヒント**

- 画面に表示されている行だけを読む表もあります。件数（{{$件数}}）と画面の件数を見比べて、足りなければ表をスクロールして2回に分けます

**見本CSV（先頭3行）**

| メモ |
| --- |
| 1回だけ実行します |

## 変数・繰り返し・分岐

<a id="ctl-normalize"></a>

### 全角・半角や桁数がバラバラな番号をそろえてから入力（初級）

「１２３」「45」のような番号を半角7桁（0000123）に、氏名の空白を全角1つに、電話番号を半角のハイフン区切りに整えてから入力します。メモ帳で動きを確かめられます。

- **こんな時に:** 手入力のExcelや他課からもらったデータは、全角半角や桁数がそろっていないことがよくあります。システムに入れる前に整えると、検索で「該当なし」になりません。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/55_ctl_normalize.csv`（列: `宛名番号`・`氏名`・`電話番号`）

**準備**

- 特になし（メモ帳は自動で開きます）。動きを確かめたら、SWITCH と入力の部分を自分のシステムに合わせます

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `準備：メモ帳を開く（最初の1行だけ）` | 最初の1行だけ |
| 2 | `RUN` アプリ起動 | `notepad.exe` |  |
| 3 | `WAIT` 待機 | `2000` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `SWITCH` ウィンドウ切替 | `メモ帳` |  |
| 6 | `GROUP_START` グループ | `番号を半角7桁にそろえる` |  |
| 7 | `STR_OP` 文字を加工する | `✂ $番号半角 ← {{宛名番号}} を全角の英数字・記号を半角にする` |  |
| 8 | `STR_OP` 文字を加工する | `✂ $番号7桁 ← {{$番号半角}} をゼロ埋め` |  |
| 9 | `GROUP_END` グループ終了 |  |  |
| 10 | `GROUP_START` グループ | `氏名の空白を全角1つにそろえる` |  |
| 11 | `STR_OP` 文字を加工する | `✂ $氏名 ← {{氏名}} を正規表現で置換` |  |
| 12 | `GROUP_END` グループ終了 |  |  |
| 13 | `GROUP_START` グループ | `電話番号を半角・ハイフン区切りにそろえる` |  |
| 14 | `STR_OP` 文字を加工する | `✂ $電話 ← {{電話番号}} を全角の英数字・記号を半角にする` |  |
| 15 | `STR_OP` 文字を加工する | `✂ $電話 ← {{$電話}} を正規表現で置換` |  |
| 16 | `GROUP_END` グループ終了 |  |  |
| 17 | `TEXT` 文字列貼付 | `{{$番号7桁}}` |  |
| 18 | `KEY` キー送信 | `{TAB}` |  |
| 19 | `TEXT` 文字列貼付 | `{{$氏名}}` |  |
| 20 | `KEY` キー送信 | `{TAB}` |  |
| 21 | `TEXT` 文字列貼付 | `{{$電話}}` |  |
| 22 | `KEY` キー送信 | `{ENTER}` |  |
| 23 | `RECORD` 結果に記録する | `🧾 結果の「整えた宛名番号」に {{$番号7桁}}` |  |

**カスタマイズのポイント**

- 桁数は「ゼロ埋め」の設定A（7）を変えます
- 整えた値は {{$番号7桁}} {{$氏名}} {{$電話}} で、TEXT や CSV の代わりにどこでも使えます

**応用・発見のヒント**

- 「文字を加工する」は、置換・切り出し・和暦変換など14種類。データの前処理をExcelでやらなくてよくなります
- 整えた値を RECORD で実行結果CSVに残せば、整形済みデータの一覧も同時にできます

**見本CSV（先頭3行）**

| 宛名番号 | 氏名 | 電話番号 |
| --- | --- | --- |
| １２３ | 見本  太郎 | ０９０－０１２３－４５６７ |
| 45 | 試験　 花子 | 090-0000-1111 |
| 0006789 | 練習　一郎 | 03 1234 5678 |

<a id="ctl-dates"></a>

### 受付日から期限日を計算して、和暦で通知文に差し込む（初級）

受付日（2026/10/01・2026-10-03・令和8年10月5日 などバラバラでもOK）から14日後の期限日を計算し、どちらも和暦にして通知文を作ります。

- **こんな時に:** 「受付から○日以内」の期限を、人が暦を見て数えている作業。数え間違いがなくなります。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/56_ctl_dates.csv`（列: `氏名`・`受付日`）

**準備**

- 特になし（メモ帳は自動で開きます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `準備：メモ帳を開く（最初の1行だけ）` | 最初の1行だけ |
| 2 | `RUN` アプリ起動 | `notepad.exe` |  |
| 3 | `WAIT` 待機 | `2000` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `SWITCH` ウィンドウ切替 | `メモ帳` |  |
| 6 | `STR_OP` 文字を加工する | `✂ $期限日 ← {{受付日}} を日付に A 日を足す（マイナスで引く・2026/10/15 形式になる）` |  |
| 7 | `STR_OP` 文字を加工する | `✂ $受付日和暦 ← {{受付日}} を日付を和暦にする（令和8年10月1日）` |  |
| 8 | `STR_OP` 文字を加工する | `✂ $期限日和暦 ← {{$期限日}} を日付を和暦にする（令和8年10月1日）` |  |
| 9 | `TEXT` 文字列貼付 | `{{氏名}} 様⏎受付日：{{$受付日和暦}}⏎提出期限：{{$期限日和暦}}（受付から14日後）⏎----------⏎` |  |
| 10 | `RECORD` 結果に記録する | `🧾 結果の「期限日」に {{$期限日}}` |  |

**カスタマイズのポイント**

- 日数は「日付にA日を足す」の設定A（14）を変えます。マイナスにすると前の日になります
- 通知文は TEXT の中身です

**応用・発見のヒント**

- 期限日を EXCEL_WRITE で台帳に書き込めば、期限管理表が自動で埋まります
- 「もし〜なら」と組み合わせて、期限日が今日より前の人だけ催告する、といった使い方もできます

**見本CSV（先頭3行）**

| 氏名 | 受付日 |
| --- | --- |
| 見本 太郎 | 2026/10/01 |
| 試験 花子 | 2026-10-03 |
| 練習 一郎 | 令和8年10月5日 |

<a id="ctl-if-amount"></a>

### 金額で分岐：10万円以上だけ人が確認してから入力（中級）

「もし〜なら／そうでなければ」で、金額が10万円以上の行だけ確認ポイントで止まり、それ以外はそのまま進みます。判定結果は実行結果CSVにも残します。

- **こんな時に:** 全件を目で確認するのは大変だけど、高額なものだけは確認したい、というとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/57_ctl_if_amount.csv`（列: `申請番号`・`金額`）

**準備**

- 特になし（メモ帳は自動で開きます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `準備：メモ帳を開く（最初の1行だけ）` | 最初の1行だけ |
| 2 | `RUN` アプリ起動 | `notepad.exe` |  |
| 3 | `WAIT` 待機 | `2000` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `SWITCH` ウィンドウ切替 | `メモ帳` |  |
| 6 | `IF_START` もし〜なら | `❓ もし 「{{金額}}」が「100000」以上 なら` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `{{申請番号}} は {{金額}} 円です。高額なので内容を確認してね。OKなら［▶ 続行］` |  |
| 8 | `SET_VAR` 変数に値を入れる | `📦 $区分 ← 高額（確認済み）` |  |
| 9 | `ELSE` そうでなければ |  |  |
| 10 | `SET_VAR` 変数に値を入れる | `📦 $区分 ← 通常` |  |
| 11 | `IF_END` もし〜ならここまで |  |  |
| 12 | `TEXT` 文字列貼付 | `{{申請番号}}` |  |
| 13 | `KEY` キー送信 | `{TAB}` |  |
| 14 | `TEXT` 文字列貼付 | `{{金額}}` |  |
| 15 | `KEY` キー送信 | `{TAB}` |  |
| 16 | `TEXT` 文字列貼付 | `{{$区分}}` |  |
| 17 | `KEY` キー送信 | `{ENTER}` |  |
| 18 | `RECORD` 結果に記録する | `🧾 結果の「区分」に {{$区分}}` |  |

**カスタマイズのポイント**

- 基準の金額は「もし〜なら」の くらべる相手（100000）を変えます
- 「１５０，０００」のような全角・カンマ付きの数も、数としてくらべます

**応用・発見のヒント**

- 条件には「含む」「正規表現に一致」「ウィンドウがある」「ファイルがある」なども使えます
- WINDOW_CHECK（ウィンドウ検知）は「画面が出たら」、もし〜なら は「値が〜なら」と使い分けます

**見本CSV（先頭3行）**

| 申請番号 | 金額 |
| --- | --- |
| A-001 | 120000 |
| A-002 | 50000 |
| A-003 | １５０，０００ |

<a id="ctl-pages"></a>

### ページ送りしながら全ページを撮影（回数を決めた繰り返し）（中級）

画面を先頭に戻してから「撮影 → PageDown」をページ数だけくり返し、全ページを画像で残します。ページ数はCSVで文書ごとに変えられます。

- **こんな時に:** PDFや照会画面の複数ページを証跡として残すとき、印刷できない画面を控えておくとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/58_ctl_pages.csv`（列: `ウィンドウ名`・`文書名`・`ページ数`）

**準備**

- 撮影したい文書や画面を開いておく
- CSVの「ウィンドウ名」をタイトルの先頭か末尾に合わせる（🔍一覧）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `SWITCH` ウィンドウ切替 | `{{ウィンドウ名}}` |  |
| 2 | `KEY` キー送信 | `^{HOME}` |  |
| 3 | `WAIT` 待機 | `800` |  |
| 4 | `LOOP_START` 繰り返し | `🔁 {{ページ数}} 回くり返す` |  |
| 5 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「{{文書名}}_p{{$ページ}}」（ウィンドウ）` |  |
| 6 | `KEY` キー送信 | `{PGDN}` |  |
| 7 | `WAIT` 待機 | `800` |  |
| 8 | `LOOP_END` 繰り返しここまで |  |  |

**カスタマイズのポイント**

- 1ページずつ進むキーが違う画面では KEY {PGDN} を {DOWN 30} などに変えます

**応用・発見のヒント**

- 何回目かは {{$ページ}} で使えるので、ファイル名が「報告書_p1」「報告書_p2」…と自動で付きます
- 回数が分からないときは「条件のあいだくり返す」と「繰り返しを抜ける」を使います

**見本CSV（先頭3行）**

| ウィンドウ名 | 文書名 | ページ数 |
| --- | --- | --- |
| 見本の報告書 | 報告書 | 5 |
| 見本の会議録 | 会議録 | 3 |

<a id="ctl-excel-list"></a>

### Excelのブックを開かずに、A列を最後まで読む（繰り返しを抜ける）（中級）

画面を使わずにブックのA列を1行目から読み、空のセルが出たら「繰り返しを抜ける」で終わります。読んだ件数と値の一覧を実行結果CSVに残します。

- **こんな時に:** 台帳の件数を数える、名簿を読んで別のシステムに入力する前の確認など。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/59_ctl_excel_list.csv`（列: `ブックのパス`・`シート`）

**準備**

- ブックのパスをCSVに書く（見本は C:\RPA作業\台帳.xlsx）
- ブックは閉じておく（開いていても読めますが、書き込みはできません）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `SET_VAR` 変数に値を入れる | `📦 $一覧 ← ` |  |
| 2 | `LOOP_START` 繰り返し | `🔁 1000 回くり返す` |  |
| 3 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブックのパス}} の A{{$行}} を読む → $値` |  |
| 4 | `IF_START` もし〜なら | `❓ もし 「{{$値}}」が空っぽ なら` |  |
| 5 | `BREAK` 繰り返しを抜ける |  |  |
| 6 | `IF_END` もし〜ならここまで |  |  |
| 7 | `SET_VAR` 変数に値を入れる | `📦 $一覧 ← {{$一覧}}{{$値}}／` |  |
| 8 | `LOOP_END` 繰り返しここまで |  |  |
| 9 | `SET_VAR` 変数に値を入れる | `📦 $件数 ← {{$行}}-1（計算）` |  |
| 10 | `RECORD` 結果に記録する | `🧾 結果の「件数」に {{$件数}}` |  |
| 11 | `RECORD` 結果に記録する | `🧾 結果の「一覧」に {{$一覧}}` |  |

**カスタマイズのポイント**

- 読む列は「Excelのセルを読む」のセル番地 A{{$行}} の A を変えます
- 上限は「繰り返し」の回数（1000）です

**応用・発見のヒント**

- 読んだ値で「もし〜なら」を使えば、条件に合う行だけ処理するロボットになります
- EXCEL_WRITE と組み合わせれば、読んだ値を加工して別の列に書き戻せます

**見本CSV（先頭3行）**

| ブックのパス | シート |
| --- | --- |
| C:\RPA作業\台帳.xlsx | 1 |

<a id="ctl-try"></a>

### エラーが出ても止めずに記録して次の行へ（エラー時の処理）（中級）

「エラー時の処理」の中でエラーが起きたら、止めずに「エラーのとき」へ進み、エラーの内容と画面を記録して次の行に進みます。見本CSVの2行目はわざと存在しない画面にしてあります。

- **こんな時に:** 100件のうち数件だけエラーになる処理で、途中で止まらずに最後まで流し、エラーの行だけ後でまとめて直したいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/60_ctl_try.csv`（列: `ウィンドウ名`・`内容`）

**準備**

- 特になし（メモ帳は自動で開きます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `準備：メモ帳を開く（最初の1行だけ）` | 最初の1行だけ |
| 2 | `RUN` アプリ起動 | `notepad.exe` |  |
| 3 | `WAIT` 待機 | `2000` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `TRY_START` エラー時の処理 | `🧯 切り替えて入力（エラーなら記録して次へ）` |  |
| 6 | `SWITCH` ウィンドウ切替 | `{{ウィンドウ名}}` |  |
| 7 | `TEXT` 文字列貼付 | `{{内容}}⏎` |  |
| 8 | `RECORD` 結果に記録する | `🧾 結果の「結果」に OK` |  |
| 9 | `CATCH` エラーのとき |  |  |
| 10 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 失敗：{{$エラー内容}}` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「エラー_{{ROW}}」（全体）` |  |
| 12 | `TRY_END` エラー時の処理ここまで |  |  |

**カスタマイズのポイント**

- 「エラー時の処理」の中に、止めたくない処理（登録ボタンのクリックなど）を入れます
- WINDOW_CHECK の STOP（緊急停止）と ⏹ 停止は受け止めないので、本当に止めたい異常はちゃんと止まります

**応用・発見のヒント**

- 実行結果CSVの「結果」列でフィルターすれば、失敗した行だけの一覧になります
- 「エラーのとき」に KEY {ESC} や CLICK_NAME「閉じる」を入れて、エラー画面を閉じてから次へ進むのが実用的です

**見本CSV（先頭3行）**

| ウィンドウ名 | 内容 |
| --- | --- |
| メモ帳 | 1行目のデータ |
| 存在しない画面 | 2行目のデータ |
| メモ帳 | 3行目のデータ |

<a id="ctl-ask"></a>

### 実行のはじめに処理日と担当者を聞いて、全行に使う（初級）

最初の1行目のときだけ入力欄を出して、処理日と担当者を聞きます。入力した値は変数に入るので、全部の行で使えます。

- **こんな時に:** 処理日や担当者名など、実行するたびに変わるけれどCSVに書くほどでもない値。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/61_ctl_ask.csv`（列: `氏名`）

**準備**

- 特になし（メモ帳は自動で開きます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `準備：メモ帳を開いて、処理日と担当者を聞く（最初の1行だけ）` | 最初の1行だけ |
| 2 | `RUN` アプリ起動 | `notepad.exe` |  |
| 3 | `WAIT` 待機 | `2000` |  |
| 4 | `ASK` 値を入力してもらう | `✍ 入力してもらう → $処理日` |  |
| 5 | `ASK` 値を入力してもらう | `✍ 入力してもらう → $担当者` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `SWITCH` ウィンドウ切替 | `メモ帳` |  |
| 8 | `TEXT` 文字列貼付 | `{{氏名}}` |  |
| 9 | `KEY` キー送信 | `{TAB}` |  |
| 10 | `TEXT` 文字列貼付 | `処理日 {{$処理日}}` |  |
| 11 | `KEY` キー送信 | `{TAB}` |  |
| 12 | `TEXT` 文字列貼付 | `担当 {{$担当者}}` |  |
| 13 | `KEY` キー送信 | `{ENTER}` |  |

**カスタマイズのポイント**

- 聞きたい項目を増やすときは「値を入力してもらう」を複製して変数名を変えます

**応用・発見のヒント**

- 最初から入っている値に {{TODAY}} を入れておけば、たいていはそのまま［続行］するだけです
- パスワードなどの秘密の値は、入力してもらう方式でも画面やログに残るので使わないでください

**見本CSV（先頭3行）**

| 氏名 |
| --- |
| 見本 太郎 |
| 試験 花子 |

<a id="ctl-regex-excel"></a>

### 備考から電話番号と郵便番号を取り出して、Excel台帳に書き込む（上級）

自由に書かれた備考欄から、正規表現で電話番号と郵便番号だけを取り出し、Excel台帳の右の列に書き込みます。画面操作はしないので、ほかの作業をしながらでも動きます。

- **こんな時に:** 申請書の自由記述や、システムから出したメモ欄に埋もれた連絡先を整理するとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/62_ctl_regex_excel.csv`（列: `氏名`・`備考`）

**準備**

- 書き込み先のブック C:\RPA作業\台帳.xlsx を用意して閉じておく（1行目は見出し、データは2行目から）
- Excelが入っているPCで使う

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `STR_OP` 文字を加工する | `✂ $電話 ← {{備考}} を正規表現で取り出す` |  |
| 2 | `STR_OP` 文字を加工する | `✂ $郵便番号 ← {{備考}} を正規表現で取り出す` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 台帳.xlsx の C{{ROW+1}} に {{$電話}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 台帳.xlsx の D{{ROW+1}} に {{$郵便番号}} を書く` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「電話」に {{$電話}}` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「郵便番号」に {{$郵便番号}}` |  |

**カスタマイズのポイント**

- 書き込む列は「Excelのセルに書く」のセル番地 C{{ROW+1}}・D{{ROW+1}} を変えます
- 取り出したい形が違うときは、正規表現（パターンA）を変えます

**応用・発見のヒント**

- 正規表現の例：メールアドレス [\w.+-]+@[\w.-]+ ／ 8桁の数字 \d{8} ／ 「様」の前の名前 (\S+)様（設定Bに1）
- 見つからなかったときは空になるので、「もし〜なら」で空かどうかを見て印を付けられます

**見本CSV（先頭3行）**

| 氏名 | 備考 |
| --- | --- |
| 見本 太郎 | 日中の連絡先は090-0000-1234。〒000-0001 見本市中央1-1-1 |
| 試験 花子 | 自宅 03-0000-5678 （〒000-0002） |
| 練習 一郎 | 連絡先なし |

<a id="ctl-while-excel"></a>

### Excelの表を空白の行まで下にたどって合計する（条件のあいだの繰り返し）（上級）

開いているExcelで、選んだセルから下へ1つずつ値をコピーし、空のセルが来るまで合計と件数を数えます。「条件のあいだくり返す」と「計算して入れる」の見本です。

- **こんな時に:** 画面上の一覧を上から順に処理していく、という RPA でいちばんよくある形の練習。
- **対象ウィンドウ:** `Excel`
- **見本CSV:** `samples/63_ctl_while_excel.csv`（列: `メモ`）

**準備**

- Excelで、合計したい列の先頭のデータ（見出しの下）を選んでおく
- 数字だけの列で試す

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `SET_VAR` 変数に値を入れる | `📦 $合計 ← 0` |  |
| 2 | `SET_VAR` 変数に値を入れる | `📦 $値 ← 開始` |  |
| 3 | `LOOP_START` 繰り返し | `🔁 「{{$値}}」が空っぽでない あいだくり返す` |  |
| 4 | `COPY` コピーして変数へ | `値` |  |
| 5 | `KEY` キー送信 | `{ESC}` |  |
| 6 | `IF_START` もし〜なら | `❓ もし 「{{$値}}」が空っぽでない なら` |  |
| 7 | `SET_VAR` 変数に値を入れる | `📦 $合計 ← {{$合計}}+{{$値}}（計算）` |  |
| 8 | `SET_VAR` 変数に値を入れる | `📦 $件数 ← {{$回数}}` |  |
| 9 | `IF_END` もし〜ならここまで |  |  |
| 10 | `KEY` キー送信 | `{DOWN}` |  |
| 11 | `LOOP_END` 繰り返しここまで |  |  |
| 12 | `RECORD` 結果に記録する | `🧾 結果の「件数」に {{$件数}}` |  |
| 13 | `RECORD` 結果に記録する | `🧾 結果の「合計」に {{$合計}}` |  |

**カスタマイズのポイント**

- 横にたどるときは KEY {DOWN} を {RIGHT} に変えます
- 合計の代わりに、値ごとにシステムへ入力する手順を入れれば「一覧を最後まで処理するロボット」になります

**応用・発見のヒント**

- COPY で読んだ値は {{$値}} という変数にも入ります
- 上限回数（500）を超えると、終わらない繰り返しとして自動で止まります

**見本CSV（先頭3行）**

| メモ |
| --- |
| この見本は1回だけ実行します（CSVの1行＝1回） |

<a id="ctl-skip-done"></a>

### 「済」の行を飛ばして、残りだけ処理する（初級）

CSVの「状況」が「済」の行は何もせずに飛ばし、それ以外の行だけ入力します。途中で止まったときの再開や、追加分だけの処理に。

- **こんな時に:** 同じ CSV を何回かに分けて処理するとき・処理済みの行に印を付けて管理しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/119_skip_done.csv`（列: `氏名`・`状況`）

**準備**

- 特になし（メモ帳は自動で開きます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `準備：メモ帳を開く（最初の1行だけ）` | 最初の1行だけ |
| 2 | `RUN` アプリ起動 | `notepad.exe` |  |
| 3 | `WAIT` 待機 | `2000` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `IF_START` もし〜なら | `❓ もし 「{{状況}}」が「済」と等しい なら` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 飛ばした` |  |
| 7 | `ELSE` そうでなければ |  |  |
| 8 | `SWITCH` ウィンドウ切替 | `メモ帳` |  |
| 9 | `TEXT` 文字列貼付 | `{{氏名}}⏎` |  |
| 10 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 入力した` |  |
| 11 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 飛ばす条件は「もし〜なら」で変えます（例: 「を含む」「が空っぽでない」）

**応用・発見のヒント**

- 処理した行の実行結果CSVを Excel で開き、「済」を CSV に写せば、次回は残りだけ動きます

**見本CSV（先頭3行）**

| 氏名 | 状況 |
| --- | --- |
| 見本 太郎 | 済 |
| 試験 花子 |  |
| 練習 一郎 |  |

<a id="ctl-retry"></a>

### うまくいかないときは3回までやり直す（中級）

「エラー時の処理」の中で処理を試し、うまくいったら繰り返しを抜けます。エラーになったら少し待って、3回までやり直します。

- **こんな時に:** システムの反応が遅く、ときどき画面が出る前に操作してしまうとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/120_retry.csv`（列: `内容`）

**準備**

- 特になし（見本は、メモ帳が開いていないとエラーになる SWITCH で試します）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `SET_VAR` 変数に値を入れる | `📦 $結果 ← 3回とも失敗` |  |
| 2 | `LOOP_START` 繰り返し | `🔁 3 回くり返す` |  |
| 3 | `TRY_START` エラー時の処理 | `🧯 メモ帳に入力してみる` |  |
| 4 | `SWITCH` ウィンドウ切替 | `メモ帳` |  |
| 5 | `TEXT` 文字列貼付 | `{{内容}}⏎` |  |
| 6 | `SET_VAR` 変数に値を入れる | `📦 $結果 ← {{$試行}}回目で成功` |  |
| 7 | `BREAK` 繰り返しを抜ける |  |  |
| 8 | `CATCH` エラーのとき |  |  |
| 9 | `RUN` アプリ起動 | `notepad.exe` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `TRY_END` エラー時の処理ここまで |  |  |
| 12 | `LOOP_END` 繰り返しここまで |  |  |
| 13 | `RECORD` 結果に記録する | `🧾 結果の「結果」に {{$結果}}` |  |

**カスタマイズのポイント**

- やり直す回数は「繰り返し」の回数、待つ時間は CATCH のあとの WAIT です

**応用・発見のヒント**

- 3回とも失敗した行は、実行結果CSVの「結果」で分かります

**見本CSV（先頭3行）**

| 内容 |
| --- |
| 見本の入力1 |
| 見本の入力2 |

<a id="ctl-tax-calc"></a>

### 税抜金額から消費税と税込金額を計算して入力する（初級）

CSVの税抜金額から、消費税（10％・1円未満切り捨て）と税込金額を計算し、3桁区切りにしてメモ帳に入力します。

- **こんな時に:** 伝票・見積の入力で、電卓をたたいて税込金額を出しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/121_tax_calc.csv`（列: `品名`・`税抜金額`）

**準備**

- 特になし（メモ帳は自動で開きます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `準備：メモ帳を開く（最初の1行だけ）` | 最初の1行だけ |
| 2 | `RUN` アプリ起動 | `notepad.exe` |  |
| 3 | `WAIT` 待機 | `2000` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `SET_VAR` 変数に値を入れる | `📦 $消費税 ← {{税抜金額}}*0.1（計算）` |  |
| 6 | `STR_OP` 文字を加工する | `✂ $消費税 ← {{$消費税}} を区切って取り出す` |  |
| 7 | `SET_VAR` 変数に値を入れる | `📦 $税込 ← {{税抜金額}}+{{$消費税}}（計算）` |  |
| 8 | `STR_OP` 文字を加工する | `✂ $税込表示 ← {{$税込}} を数字に3桁区切りのカンマを付ける` |  |
| 9 | `STR_OP` 文字を加工する | `✂ $税表示 ← {{$消費税}} を数字に3桁区切りのカンマを付ける` |  |
| 10 | `SWITCH` ウィンドウ切替 | `メモ帳` |  |
| 11 | `TEXT` 文字列貼付 | `{{品名}}　税抜 {{税抜金額}} 円／消費税 {{$税表示}} 円／税込 {{$税込表示}} 円⏎` |  |
| 12 | `RECORD` 結果に記録する | `🧾 結果の「税込」に {{$税込}}` |  |

**カスタマイズのポイント**

- 税率は「変数に値を入れる」の 0.1 を変えます（軽減税率なら 0.08）
- 切り捨ては「文字を加工する」の切り出しで小数点より前だけ取り出しています

**応用・発見のヒント**

- 計算した値を「Excelのセルに書く」で台帳に残せば、検算表にもなります

**見本CSV（先頭3行）**

| 品名 | 税抜金額 |
| --- | --- |
| 見本の消耗品 | 12345 |
| 試験の備品 | 98000 |

<a id="ctl-split-name"></a>

### 氏名を姓と名に分けて、別々の欄に入力する（初級）

「見本 太郎」のような氏名を、空白で区切って姓と名に分け、別々の欄に入力します。全角の空白も半角にそろえてから分けます。

- **こんな時に:** 名簿は「氏名」1列なのに、システムの入力欄が「姓」「名」に分かれているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/122_split_name.csv`（列: `氏名`）

**準備**

- 特になし（メモ帳は自動で開きます。本番では入力欄にカーソルを置いて使います）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `準備：メモ帳を開く（最初の1行だけ）` | 最初の1行だけ |
| 2 | `RUN` アプリ起動 | `notepad.exe` |  |
| 3 | `WAIT` 待機 | `2000` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `STR_OP` 文字を加工する | `✂ $氏名 ← {{氏名}} を置換` |  |
| 6 | `STR_OP` 文字を加工する | `✂ $氏名 ← {{$氏名}} を前後の空白（全角も）を消す` |  |
| 7 | `STR_OP` 文字を加工する | `✂ $姓 ← {{$氏名}} を区切って取り出す` |  |
| 8 | `STR_OP` 文字を加工する | `✂ $名 ← {{$氏名}} を区切って取り出す` |  |
| 9 | `SWITCH` ウィンドウ切替 | `メモ帳` |  |
| 10 | `TEXT` 文字列貼付 | `{{$姓}}` |  |
| 11 | `KEY` キー送信 | `{TAB}` |  |
| 12 | `TEXT` 文字列貼付 | `{{$名}}` |  |
| 13 | `KEY` キー送信 | `{ENTER}` |  |

**カスタマイズのポイント**

- 区切りの文字は「文字を加工する」の区切り文字（半角の空白）で変えます

**応用・発見のヒント**

- フリガナも同じやり方で「セイ」「メイ」に分けられます

**見本CSV（先頭3行）**

| 氏名 |
| --- |
| 見本 太郎 |
| 試験　花子 |
| 練習 一郎 |

<a id="ctl-retry-block"></a>

### ときどき失敗する所を「うまくいくまでやり直す」で囲む（初級）

画面の反応が遅くてときどき失敗する操作を「うまくいくまでやり直す」で囲みます。エラーになったら2秒待って、3回までやり直します。「エラー時の処理」と「繰り返し」を組み合わせるより、ずっとかんたんです。

- **こんな時に:** 検索しても結果がすぐ出ず、ときどき「見つからない」で止まってしまうとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/161_retry_block.csv`（列: `内容`）

**準備**

- 特になし（メモ帳は自動で開きます。開くのが遅くて SWITCH が失敗しても、2秒待ってやり直します）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `準備：メモ帳を開く（最初の1行だけ）` | 最初の1行だけ |
| 2 | `RUN` アプリ起動 | `notepad.exe` |  |
| 3 | `GROUP_END` グループ終了 |  |  |
| 4 | `RETRY_START` うまくいくまでやり直す | `🔂 うまくいくまでやり直す（最大3回・2秒あけて）` |  |
| 5 | `SWITCH` ウィンドウ切替 | `メモ帳` |  |
| 6 | `TEXT` 文字列貼付 | `{{内容}}⏎` |  |
| 7 | `RETRY_END` やり直しここまで |  |  |
| 8 | `RECORD` 結果に記録する | `🧾 結果の「やり直し回数」に {{$やり直し回数}}` |  |

**カスタマイズのポイント**

- やり直す回数と待つ時間は「うまくいくまでやり直す」の設定で変えます
- 何回目のやり直しかは {{$やり直し回数}} で使えます（0 ＝ 1回目でうまくいった）

**応用・発見のヒント**

- 3回やり直してもだめなときは、いつものエラーとして止まり、エラーの画面が evidence に保存されます

**見本CSV（先頭3行）**

| 内容 |
| --- |
| 見本の入力1 |
| 見本の入力2 |

## 文字認識（OCR）

<a id="ocr-read-values"></a>

### コピーできない照会画面の値を、文字認識で読み取って記録（中級）

番号で照会したあと、画面の文字を文字認識（OCR）で読み取り、正規表現で金額だけを取り出して実行結果CSVに残します。文字をコピーできない画面（Citrix・画像・PDF表示など）でも値を集められます。

- **こんな時に:** 画面の文字を選択・コピーできないシステムからの値の書き写し。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/64_ocr_read.csv`（列: `照会番号`）

**準備**

- 照会画面を開き、番号の入力欄にカーソルを置いておく
- Windows の文字認識に日本語が入っているか［🩺 環境チェック］で確認する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `KEY` キー送信 | `^a` |  |
| 2 | `TEXT` 文字列貼付 | `{{照会番号}}` |  |
| 3 | `KEY` キー送信 | `{ENTER}` |  |
| 4 | `WAIT` 待機 | `2500` |  |
| 5 | `READ_TEXT` 文字を読み取る（OCR） | `🔤 前面のウィンドウ の文字を読む → $画面の文字` |  |
| 6 | `STR_OP` 文字を加工する | `✂ $金額 ← {{$画面の文字}} を正規表現で取り出す` |  |
| 7 | `RECORD` 結果に記録する | `🧾 結果の「金額」に {{$金額}}` |  |
| 8 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「照会_{{照会番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読み取る範囲を「範囲を指定」にして📍で金額の欄だけを囲むと、ずっと正確になります
- 取り出す形は「文字を加工する」の正規表現（パターンA）で変えます

**応用・発見のヒント**

- 読み取った全文は {{$画面の文字}} に入っているので、RECORD で丸ごと残して後で確認することもできます
- 文字認識は数字の 0 と O、1 と l を間違えることがあります。大事な値は確認ポイントで目で見て確かめましょう

**見本CSV（先頭3行）**

| 照会番号 |
| --- |
| R08-0001 |
| R08-0002 |

<a id="ocr-click-button"></a>

### 名前のないボタンを、ボタンの文字で探して押す（初級）

名前でクリック（CLICK_NAME）が効かない独自画面でも、ボタンに「登録」と書いてあれば、文字認識で場所を探して押せます。座標クリックと違って、ボタンの位置が変わっても大丈夫です。

- **こんな時に:** CLICK_NAME で「見つからない」と言われる画面、Citrix やリモートデスクトップの中の画面。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/65_ocr_click.csv`（列: `メモ`）

**準備**

- ボタンがある画面を前に出しておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `押したいボタンがある画面を前に出してから▶実行してね` |  |
| 2 | `CLICK_TEXT` 文字でクリック（OCR） | `🔎 「登録」を前面のウィンドウから探してクリック` |  |
| 3 | `WAIT` 待機 | `1500` |  |
| 4 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「確認」が出たらEnterキー→そのまま続行` |  |

**カスタマイズのポイント**

- 探す文字を、画面に表示されている文字に合わせます（短すぎる文字は別の場所に当たりやすいので2文字以上がおすすめ）
- 同じ文字が画面に複数あるときは「何番目」を変えるか、範囲を指定します

**応用・発見のヒント**

- CLICK_NAME（名前）→ CLICK_TEXT（文字）→ CLICK_IMG（画像）→ CLICK_POS（座標）の順に試すと、たいていの画面は押せます

**見本CSV（先頭3行）**

| メモ |
| --- |
| CSVの1行＝1回実行します |

<a id="ocr-wait-done"></a>

### 画面に「完了」の文字が出るまで、文字認識で待つ（中級）

前に出ているウィンドウの文字を5秒おきに文字認識で読み、「完了」が出たら次へ進みます。ウィンドウ名が変わらない処理中の画面を待つときに。

- **こんな時に:** バッチ処理・出力処理の終わりが、画面の文字でしか分からないとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/123_ocr_wait.csv`（列: `言葉`）

**準備**

- 待つ画面を前に出しておく
- Windows の文字認識に日本語が入っているか［🩺 環境チェック］で確認する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `SET_VAR` 変数に値を入れる | `📦 $結果 ← 時間切れ` |  |
| 2 | `LOOP_START` 繰り返し | `🔁 60 回くり返す` |  |
| 3 | `READ_TEXT` 文字を読み取る（OCR） | `🔤 前面のウィンドウ の文字を読む → $画面の文字` |  |
| 4 | `IF_START` もし〜なら | `❓ もし 「{{$画面の文字}}」が「{{言葉}}」を含む なら` |  |
| 5 | `SET_VAR` 変数に値を入れる | `📦 $結果 ← {{$回数}}回目で「{{言葉}}」が出た` |  |
| 6 | `BREAK` 繰り返しを抜ける |  |  |
| 7 | `IF_END` もし〜ならここまで |  |  |
| 8 | `WAIT` 待機 | `5000` |  |
| 9 | `LOOP_END` 繰り返しここまで |  |  |
| 10 | `RECORD` 結果に記録する | `🧾 結果の「結果」に {{$結果}}` |  |

**カスタマイズのポイント**

- 待つ言葉は「もし〜なら」の「完了」を変えます
- 最長の待ち時間は「繰り返し」の上限（60回 × 5秒 ＝ 5分）です

**応用・発見のヒント**

- ウィンドウ名が変わる画面なら、WAIT_FOR（ウィンドウが出るまで待つ）のほうが速くて確実です

**見本CSV（先頭3行）**

| 言葉 |
| --- |
| 完了 |

<a id="ocr-click-name-in-list"></a>

### 検索結果の一覧から、名前の文字を探して開く（中級）

検索結果の一覧に並んだ文字を文字認識で読み、CSVの「氏名」と同じ文字の所をクリックして Enter で開きます。行の位置が毎回変わる一覧でも、座標を合わせずに選べます。

- **こんな時に:** 同じ名字の人が何人も出る一覧で、目で探してダブルクリックしているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/126_ocr_click_list.csv`（列: `氏名`）

**準備**

- 一覧が表示された画面を前に出しておく
- Windows の文字認識に日本語が入っているか［🩺 環境チェック］で確認する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `一覧の画面を前に出してから▶実行してね` |  |
| 2 | `CLICK_TEXT` 文字でクリック（OCR） | `🔎 「{{氏名}}」を前面のウィンドウから探してクリック` |  |
| 3 | `WAIT` 待機 | `500` |  |
| 4 | `KEY` キー送信 | `{ENTER}` |  |
| 5 | `WAIT` 待機 | `2500` |  |
| 6 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「一覧から開いた_{{氏名}}」（ウィンドウ）` |  |
| 7 | `KEY` キー送信 | `{ESC}` |  |
| 8 | `WAIT` 待機 | `1500` |  |

**カスタマイズのポイント**

- 同じ文字が2つ以上あるときは CLICK_TEXT の「何番目」を変えます
- 開くキーが Enter でないときは KEY を {F4} などに変えます

**応用・発見のヒント**

- 見つからなかった行はエラーになり、エラー行CSVに残ります。名前の表記ゆれ（髙と高など）を見直すきっかけになります
- カナで並ぶ一覧なら、CSVの列もカナにすると見つかりやすくなります

**見本CSV（先頭3行）**

| 氏名 |
| --- |
| 見本 太郎 |
| 試験 花子 |

<a id="ocr-check-message"></a>

### 登録のあと画面に出た文字を読んで、成功か失敗かを記録（中級）

登録ボタンを押したあと、画面の文字を文字認識で読みます。「正常」「完了」の文字があれば成功、なければ「要確認」として画面を保存します。エラーが別ウィンドウで出ず、画面の中に赤字で出るシステム向けです。

- **こんな時に:** エラーが画面の中に表示されるため、WINDOW_CHECK では検知できないとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/127_ocr_check_message.csv`（列: `番号`・`内容`）

**準備**

- 入力する画面を開き、最初の入力欄にカーソルを置いておく
- 成功のときに画面に出る言葉（「正常に登録しました」など）を確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `KEY` キー送信 | `^a` |  |
| 2 | `TEXT` 文字列貼付 | `{{番号}}` |  |
| 3 | `KEY` キー送信 | `{TAB}` |  |
| 4 | `KEY` キー送信 | `^a` |  |
| 5 | `TEXT` 文字列貼付 | `{{内容}}` |  |
| 6 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 7 | `WAIT` 待機 | `2500` |  |
| 8 | `READ_TEXT` 文字を読み取る（OCR） | `🔤 前面のウィンドウ の文字を読む → $画面の文字` |  |
| 9 | `IF_START` もし〜なら | `❓ もし 「{{$画面の文字}}」が「正常に\|完了」の正規表現に一致する なら` |  |
| 10 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 成功` |  |
| 11 | `ELSE` そうでなければ |  |  |
| 12 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 要確認` |  |
| 13 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「要確認_{{番号}}」（ウィンドウ）` |  |
| 14 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 成功の言葉は「もし〜なら」の右側（正常に）で変えます
- 読む範囲を「範囲を指定」にして📍でメッセージ欄だけを囲むと、ずっと正確で速くなります

**応用・発見のヒント**

- 「要確認」の行は画面の画像と一緒に残るので、まとめて見直せます

**見本CSV（先頭3行）**

| 番号 | 内容 |
| --- | --- |
| R08-0001 | 見本の内容 |
| R08-0002 | 試験の内容 |

## AI（判断・抜き出し）

<a id="ai-unexpected-window"></a>

### 思わぬ画面が出たら AI に判断させる（中級）

予定していない画面が出たとき、画面の文字を読み取って、AI に「続ける・とばす・待つ・人に聞く・止める」から選ばせます。AI の自信が低いときは、止めて人に選んでもらいます。

- **こんな時に:** 検索結果が無い・混雑中・完了のお知らせなど、いつ出るか分からない画面への対応を、1つずつ IF で書き分けずに済ませたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/ai_unexpected_window.csv`（列: `番号`）

**準備**

- 共有ドライブに AI を置き（説明書「AI を使う準備」）、🤖 AI の設定で置き場所を選んでおく
- 画面の文字が読めること（文字を読み取る〔OCR〕を使います）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `思わぬ画面が出たら、画面の文字を AI に読ませて、どうするかを選ばせるよ。消す・送るなどの操作は AI に任せずに人が確かめてね` |  |
| 2 | `READ_TEXT` 文字を読み取る（OCR） | `🔤 前面のウィンドウ の文字を読む → $画面の文字` |  |
| 3 | `AI_CHOOSE` AIに選んでもらう | `🤖 AIが選ぶ → $行動` |  |
| 4 | `IF_START` もし〜なら | `❓ もし 「{{$行動}}」が「続ける」と等しい なら` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `IF_END` もし〜ならここまで |  |  |
| 7 | `IF_START` もし〜なら | `❓ もし 「{{$行動}}」が「待つ」と等しい なら` |  |
| 8 | `WAIT` 待機 | `3000` |  |
| 9 | `IF_END` もし〜ならここまで |  |  |
| 10 | `IF_START` もし〜なら | `❓ もし 「{{$行動}}」が「人に聞く」と等しい なら` |  |
| 11 | `CONFIRM` 確認ポイント（人が確認） | `AI は「人に聞く」を選んだよ（確率 {{$行動_確率}}）。画面を確かめて、続けてよければ［▶ 続行］を押してね` |  |
| 12 | `IF_END` もし〜ならここまで |  |  |
| 13 | `IF_START` もし〜なら | `❓ もし 「{{$行動}}」が「止める」と等しい なら` |  |
| 14 | `CONFIRM` 確認ポイント（人が確認） | `AI は「止める」を選んだよ（確率 {{$行動_確率}}）。画面を確かめて、続けてよければ［▶ 続行］を押してね` |  |
| 15 | `IF_END` もし〜ならここまで |  |  |
| 16 | `RECORD` 結果に記録する | `🧾 結果の「AIの判断」に {{$行動}}（{{$行動_確率}}）` |  |

**カスタマイズのポイント**

- 選択肢の説明を、あなたの業務の画面に合わせて書きかえると当たりやすくなります
- 「とばす」のときにこの行をとばしたいときは、IF の中に「確認ポイント」を入れて［この行をスキップ］を選ぶか、「エラー時の処理」と組み合わせます

**応用・発見のヒント**

- 「見張り」（いつ出るか分からない画面に対処する）と組み合わせると、出たときだけ AI に聞けます
- 選んだ答えと確率を「結果に記録する」で残すと、あとで当たり具合を見直せます

**見本CSV（先頭3行）**

| 番号 |
| --- |
| 1 |
| 2 |

<a id="ai-sort-inquiry"></a>

### 問い合わせを担当ごとに仕分け、氏名と電話番号を抜き出す（中級）

CSV の問い合わせの文を AI が読み、担当（住民票・住民税・児童手当・国民健康保険・ごみ・その他）を選び、氏名と電話番号を抜き出して、実行結果CSVに記録します。

- **こんな時に:** メールやフォームで受けた問い合わせを、担当ごとに振り分ける前の下ごしらえ。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/ai_sort_inquiry.csv`（列: `受付番号`・`問い合わせ`）

**準備**

- 共有ドライブに AI を置き（説明書「AI を使う準備」）、🤖 AI の設定で置き場所を選んでおく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `問い合わせの文を AI が読んで、担当を選び、氏名と電話番号を抜き出すよ。結果は実行結果CSVに入るよ` |  |
| 2 | `AI_CHOOSE` AIに選んでもらう | `🤖 AIが選ぶ → $担当` |  |
| 3 | `AI_EXTRACT` AIに抜き出してもらう | `🔎 AIが抜き出す → 氏名, 電話番号` |  |
| 4 | `RECORD` 結果に記録する | `🧾 結果の「担当」に {{$担当}}` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「確率」に {{$担当_確率}}` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「氏名」に {{$氏名}}` |  |
| 7 | `RECORD` 結果に記録する | `🧾 結果の「電話番号」に {{$電話番号}}` |  |

**カスタマイズのポイント**

- 担当の選択肢を、あなたの課の係に書きかえます（「値: 説明」で説明を足すと当たりやすくなります）
- 自信が低い行は「不明」になり、fujikyun_logs の ai_review_日付.csv に残ります。あとでまとめて見直してね

**応用・発見のヒント**

- 担当ごとに「ファイルをコピー・移動」で振り分けたり、メールの下書きを作ったりできます

**見本CSV（先頭3行）**

| 受付番号 | 問い合わせ |
| --- | --- |
| 1 | 引っ越したので住所の変更をしたいです。見本太郎、電話は000-0000-0001です。 |
| 2 | 粗大ごみの出し方を教えてください。試験花子（000-0000-0002） |
| 3 | 児童手当の振込日はいつですか。練習一郎 000-0000-0003 |

## 職場の共通事務

<a id="common-phone-memo"></a>

### 電話メモを、担当者あてのメールで回す（初級）

受けた電話の内容（相手・用件・折り返し先）をCSVにためておき、担当者ごとにメールの下書きを作ります。机に貼った付せんがなくなる心配がありません。

- **こんな時に:** 窓口や係の代表電話で、不在の人あての電話をよく受けるとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/163_common-phone-memo.csv`（列: `担当者のメール`・`相手`・`用件`・`折り返し先`・`受けた時刻`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `MAIL` メールを作る・送る | `✉ {{担当者のメール}} へ「【電話メモ】{{相手}}（{{受けた時刻…」（Outlookの下書きに保存）` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- CSVを Excel の表にしておき、受けたらすぐ1行足す運用にすると、夕方まとめて回せます

**見本CSV（先頭3行）**

| 担当者のメール | 相手 | 用件 | 折り返し先 | 受けた時刻 |
| --- | --- | --- | --- | --- |
| kakari1@example.jp | 見本商事 山田様 | 見積の件 | 000-0000-0001 | 10:15 |
| kakari2@example.jp | 試験市 総務課 | 照会の回答期限 | 000-0000-0002 | 13:40 |

<a id="common-visitor-log"></a>

### 来庁者・来客の受付簿を Excel に書く（初級）

受付で聞いた来庁者の名前・用件・担当課を、Excel の受付簿に日時つきで書き込みます。手書きの受付簿を転記する手間がなくなります。

- **こんな時に:** 受付簿を紙で書いて、あとで Excel に打ち直しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/164_common-visitor-log.csv`（列: `氏名`・`用件`・`担当課`）

**準備**

- 台帳ブック C:\RPA作業\受付簿.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_WRITE` Excelのセルに書く | `🖊 受付簿.xlsx の A{{ROW+1}} に {{TODAY}} {{NOW}} を書く` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 受付簿.xlsx の B{{ROW+1}} に {{氏名}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 受付簿.xlsx の C{{ROW+1}} に {{用件}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 受付簿.xlsx の D{{ROW+1}} に {{担当課}} を書く` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます

**応用・発見のヒント**

- 「ASK（値を入力してもらう）」で氏名を聞くようにすると、CSVなしで1件ずつ受付できます

**見本CSV（先頭3行）**

| 氏名 | 用件 | 担当課 |
| --- | --- | --- |
| 見本 太郎 | 会議の打合せ | 総務課 |
| 試験 花子 | 書類の提出 | 企画課 |

<a id="common-minutes"></a>

### 打合せの記録（議事録）を雛形から作る（初級）

会議名・日時・出席者・決まったことを、Word の議事録の雛形に差し込んで保存します。毎回同じ書式で記録が残ります。

- **こんな時に:** 係内の打合せや定例会議の記録を、いつも同じ書式で残したいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/165_common-minutes.csv`（列: `会議名`・`日時`・`場所`・`出席者`・`決まったこと`）

**準備**

- Wordで雛形を作り、差し込む場所に 《会議名》・《日時》・《場所》・《出席者》・《決まったこと》 と書いておく
- 雛形を「Wordテンプレート（*.dotx）」形式で C:\RPA作業\雛形\議事録.dotx に保存する（開くたびに新しい文書になるので、雛形が汚れません）
- 保存先フォルダ C:\RPA作業\議事録 を作っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `雛形 C:\RPA作業\雛形\議事録.dotx を用意してね（差し込む所に 《会議名》・《日時》・《場所》・《出席者》・《決まったこと》 と書いておく）` |  |
| 2 | `RUN` アプリ起動 | `"C:\RPA作業\雛形\議事録.dotx"` |  |
| 3 | `WAIT` 待機 | `5000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 5 | `GROUP_START` グループ | `《会議名》を置換` |  |
| 6 | `KEY` キー送信 | `^h` |  |
| 7 | `WAIT` 待機 | `1000` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `《会議名》` |  |
| 10 | `KEY` キー送信 | `%i` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{会議名}}` |  |
| 13 | `KEY` キー送信 | `%a` |  |
| 14 | `WAIT` 待機 | `1000` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 16 | `KEY` キー送信 | `{ESC}` |  |
| 17 | `WAIT` 待機 | `500` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_START` グループ | `《日時》を置換` |  |
| 20 | `KEY` キー送信 | `^h` |  |
| 21 | `WAIT` 待機 | `1000` |  |
| 22 | `KEY` キー送信 | `^a` |  |
| 23 | `TEXT` 文字列貼付 | `《日時》` |  |
| 24 | `KEY` キー送信 | `%i` |  |
| 25 | `KEY` キー送信 | `^a` |  |
| 26 | `TEXT` 文字列貼付 | `{{日時}}` |  |
| 27 | `KEY` キー送信 | `%a` |  |
| 28 | `WAIT` 待機 | `1000` |  |
| 29 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 30 | `KEY` キー送信 | `{ESC}` |  |
| 31 | `WAIT` 待機 | `500` |  |
| 32 | `GROUP_END` グループ終了 |  |  |
| 33 | `GROUP_START` グループ | `《場所》を置換` |  |
| 34 | `KEY` キー送信 | `^h` |  |
| 35 | `WAIT` 待機 | `1000` |  |
| 36 | `KEY` キー送信 | `^a` |  |
| 37 | `TEXT` 文字列貼付 | `《場所》` |  |
| 38 | `KEY` キー送信 | `%i` |  |
| 39 | `KEY` キー送信 | `^a` |  |
| 40 | `TEXT` 文字列貼付 | `{{場所}}` |  |
| 41 | `KEY` キー送信 | `%a` |  |
| 42 | `WAIT` 待機 | `1000` |  |
| 43 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 44 | `KEY` キー送信 | `{ESC}` |  |
| 45 | `WAIT` 待機 | `500` |  |
| 46 | `GROUP_END` グループ終了 |  |  |
| 47 | `GROUP_START` グループ | `《出席者》を置換` |  |
| 48 | `KEY` キー送信 | `^h` |  |
| 49 | `WAIT` 待機 | `1000` |  |
| 50 | `KEY` キー送信 | `^a` |  |
| 51 | `TEXT` 文字列貼付 | `《出席者》` |  |
| 52 | `KEY` キー送信 | `%i` |  |
| 53 | `KEY` キー送信 | `^a` |  |
| 54 | `TEXT` 文字列貼付 | `{{出席者}}` |  |
| 55 | `KEY` キー送信 | `%a` |  |
| 56 | `WAIT` 待機 | `1000` |  |
| 57 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 58 | `KEY` キー送信 | `{ESC}` |  |
| 59 | `WAIT` 待機 | `500` |  |
| 60 | `GROUP_END` グループ終了 |  |  |
| 61 | `GROUP_START` グループ | `《決まったこと》を置換` |  |
| 62 | `KEY` キー送信 | `^h` |  |
| 63 | `WAIT` 待機 | `1000` |  |
| 64 | `KEY` キー送信 | `^a` |  |
| 65 | `TEXT` 文字列貼付 | `《決まったこと》` |  |
| 66 | `KEY` キー送信 | `%i` |  |
| 67 | `KEY` キー送信 | `^a` |  |
| 68 | `TEXT` 文字列貼付 | `{{決まったこと}}` |  |
| 69 | `KEY` キー送信 | `%a` |  |
| 70 | `WAIT` 待機 | `1000` |  |
| 71 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 72 | `KEY` キー送信 | `{ESC}` |  |
| 73 | `WAIT` 待機 | `500` |  |
| 74 | `GROUP_END` グループ終了 |  |  |
| 75 | `GROUP_START` グループ | `保存して閉じる` |  |
| 76 | `KEY` キー送信 | `{F12}` |  |
| 77 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 78 | `TEXT` 文字列貼付 | `C:\RPA作業\議事録\{{会議名}}_{{ROW}}.docx` |  |
| 79 | `KEY` キー送信 | `{ENTER}` |  |
| 80 | `WAIT` 待機 | `2000` |  |
| 81 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 82 | `KEY` キー送信 | `^w` |  |
| 83 | `WAIT` 待機 | `1500` |  |
| 84 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 差し込む所を増やすときは「《…》を置換」のグループを複製して、《…》とCSVの列名を変えます
- 保存先とファイル名は「保存して閉じる」の TEXT で変えます

**応用・発見のヒント**

- 「Word の文書をまとめて PDF にする」と組み合わせると、PDF でそろえられます

**見本CSV（先頭3行）**

| 会議名 | 日時 | 場所 | 出席者 | 決まったこと |
| --- | --- | --- | --- | --- |
| 係内打合せ | 2026/10/20 10:00 | 第1会議室 | 見本・試験・練習 | 次回は11月に実施する |
| 定例会議 | 2026/10/27 14:00 | 大会議室 | 各係長 | 資料の締切を1週間早める |

<a id="common-submit-remind"></a>

### 提出物の締切が近い人に、お知らせメールを下書き（初級）

提出物の一覧から、締切が5日以内でまだ「済」になっていない人にだけ、お知らせのメールを下書きします。

- **こんな時に:** 研修の報告書・調査の回答・申請書類など、職員からの提出物を取りまとめているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/166_common-submit-remind.csv`（列: `氏名`・`メール`・`提出物`・`締切`・`状況`）

**準備**

- Outlook が使える PC で使う
- 日付は 2026/10/20 の形で書く

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `STR_OP` 文字を加工する | `✂ $締め日 ← {{TODAY}} を日付に A 日を足す（マイナスで引く・2026/10/15 形式になる）` |  |
| 2 | `STR_OP` 文字を加工する | `✂ $締め日 ← {{$締め日}} を置換` |  |
| 3 | `STR_OP` 文字を加工する | `✂ $日付の数 ← {{締切}} を置換` |  |
| 4 | `IF_START` もし〜なら | `❓ もし 「{{状況}}」が「済」と等しい なら` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 済み` |  |
| 6 | `ELSE` そうでなければ |  |  |
| 7 | `IF_START` もし〜なら | `❓ もし 「{{$日付の数}}」が「{{$締め日}}」以下 なら` |  |
| 8 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【お知らせ】{{提出物}}の締切（{{締…」（Outlookの下書きに保存）` |  |
| 9 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 案内を下書き` |  |
| 10 | `ELSE` そうでなければ |  |  |
| 11 | `RECORD` 結果に記録する | `🧾 結果の「結果」に まだ先` |  |
| 12 | `IF_END` もし〜ならここまで |  |  |
| 13 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 何日前から案内するかは、最初の「文字を加工する」の日数（5）で変えます
- 文面は「メールを作る・送る」の件名・本文で変えます

**応用・発見のヒント**

- ⏰ 予定 で毎朝動かすと、案内の出し忘れがなくなります

**見本CSV（先頭3行）**

| 氏名 | メール | 提出物 | 締切 | 状況 |
| --- | --- | --- | --- | --- |
| 見本 太郎 | mihon@example.jp | 研修報告書 | 2026/10/20 |  |
| 試験 花子 | shiken@example.jp | 研修報告書 | 2026/10/20 | 済 |

<a id="common-year-folders"></a>

### 年度・月・種類のフォルダを、係の共有フォルダにまとめて作る（初級）

CSVに書いた「年度」「月」「種類」の組み合わせで、共有フォルダの中に整理用のフォルダを一度に作ります。

- **こんな時に:** 年度はじめに、毎年同じフォルダ構成を手で作っているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/167_common-year-folders.csv`（列: `年度`・`月`・`種類`）

**準備**

- CSVの値を自分の職場のものに書き換える（見本はすべて架空です）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `フォルダは C:\RPA作業\共有\{{年度}}\{{月}}\{{種類}} の形で作るよ。途中のフォルダもまとめて作るよ` |  |
| 2 | `RUN` アプリ起動 | `cmd /c if not exist "C:\RPA作業\共有\{{年度}}\{{月}}\{{種類}}" mkdir "C:\RPA作業\共有\{{年度}}\{{月}}\{{種類}}"` |  |
| 3 | `WAIT` 待機 | `500` |  |
| 4 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 作った（あれば何もしない）` |  |

**カスタマイズのポイント**

- フォルダの場所と形は RUN の C:\RPA作業\共有\{{年度}}\{{月}}\{{種類}} の部分で変えます

**応用・発見のヒント**

- 年度はじめに1回動かすだけで、1年分のフォルダがそろいます

**見本CSV（先頭3行）**

| 年度 | 月 | 種類 |
| --- | --- | --- |
| 令和8年度 | 04月 | 起案文書 |
| 令和8年度 | 04月 | 会議資料 |
| 令和8年度 | 05月 | 起案文書 |

<a id="common-survey-sum"></a>

### 各課から届いた調査票（Excel）の回答を、1つの一覧に集める（中級）

各課から届いた同じ様式の調査票（Excel）を開いて、決まったセルの回答を読み取り、1行ずつ一覧にします。

- **こんな時に:** 照会や調査の回答を、ファイルを1つずつ開いて写しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/168_common-survey-sum.csv`（列: `課名`・`ブック`・`シート`）

**準備**

- CSVの「ブック」に、集める Excel ファイルのパスを並べる（見本のパスは架空です）
- 「シート」には、読むシートの名前か番号（1＝1枚目）を書く
- Excel が入っている PC で使う

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C5 を読む → $回答者` |  |
| 2 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C7 を読む → $件数` |  |
| 3 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C9 を読む → $意見` |  |
| 4 | `RECORD` 結果に記録する | `🧾 結果の「回答者」に {{$回答者}}` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「件数」に {{$件数}}` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「意見」に {{$意見}}` |  |

**カスタマイズのポイント**

- 読むセルは「Excelのセルを読む」のセル番地で変えます。増やすときは複製します

**応用・発見のヒント**

- 回答の届いたファイルを「フォルダのファイル名一覧をExcelに貼る」で並べると、CSVづくりが速いです

**見本CSV（先頭3行）**

| 課名 | ブック | シート |
| --- | --- | --- |
| 総務課 | C:\RPA作業\回答\総務課.xlsx | 1 |
| 企画課 | C:\RPA作業\回答\企画課.xlsx | 1 |

<a id="common-circulate"></a>

### 回覧の依頼メールを、資料を添付して順に下書き（初級）

回覧する資料（PDFなど）を添付して、回覧先ごとに「確認したら次の人へ」の依頼メールを下書きします。

- **こんな時に:** 紙の回覧をやめて、メールで順に回したいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/169_common-circulate.csv`（列: `宛先`・`氏名`・`次の人`・`資料`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `IF_START` もし〜なら | `❓ もし 「{{資料}}」というファイルがある なら` |  |
| 2 | `MAIL` メールを作る・送る | `✉ {{宛先}} へ「【回覧】研修の案内」（Outlookの下書きに保存）` |  |
| 3 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |
| 4 | `ELSE` そうでなければ |  |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 添付ファイルがない` |  |
| 6 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- まず自分あてのアドレスで試して、届くメールの見た目を確かめましょう

**見本CSV（先頭3行）**

| 宛先 | 氏名 | 次の人 | 資料 |
| --- | --- | --- | --- |
| kakari1@example.jp | 見本 太郎 | 試験 花子 | C:\RPA作業\回覧\研修案内.pdf |
| kakari2@example.jp | 試験 花子 | （最後） | C:\RPA作業\回覧\研修案内.pdf |

<a id="common-leave-check"></a>

### 職員の年次休暇の残り日数を照会して一覧にする（初級）

職員番号で庶務事務（勤怠）システムを照会し、年次休暇の残り日数を読み取って一覧にします。

- **こんな時に:** 年度末に、取得が少ない職員へ声をかける準備をするとき。
- **対象ウィンドウ:** `庶務事務`
- **見本CSV:** `samples/170_common-leave-check.csv`（列: `職員番号`・`氏名`）

**準備**

- 対象ウィンドウ「庶務事務」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `休暇照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「職員番号」に「{{職員番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「残日数」の値を読む → $残日数` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「取得日数」の値を読む → $取得日数` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「職員の年次休暇の_{{職員番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 職員番号 | 氏名 |
| --- | --- |
| A0001 | 見本 太郎 |
| A0002 | 試験 花子 |

<a id="common-overtime-entry"></a>

### 時間外勤務の命令簿を、まとめて入力する（中級）

係でまとめた時間外勤務の予定（日付・時間・内容）を、庶務事務システムの命令の画面に入力します。登録の前に確認ポイントで止まります。

- **こんな時に:** 係長が係員の時間外勤務を、まとめて入力しているとき。
- **対象ウィンドウ:** `庶務事務`
- **見本CSV:** `samples/171_common-overtime-entry.csv`（列: `職員番号`・`日付`・`開始`・`終了`・`内容`）

**準備**

- 対象ウィンドウ「庶務事務」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `時間外勤務命令` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「職員番号」に「{{職員番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「日付」に「{{日付}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「開始」に「{{開始}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「終了」に「{{終了}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「内容」に「{{内容}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `{{職員番号}}：{{日付}} {{開始}}〜{{終了}}（{{内容}}）で合っているか確認してね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「時間外勤務の命令_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 職員番号 | 日付 | 開始 | 終了 | 内容 |
| --- | --- | --- | --- | --- |
| A0001 | 2026/10/20 | 17:30 | 19:00 | 資料作成 |
| A0002 | 2026/10/21 | 17:30 | 18:30 | 窓口の後片付け |

<a id="common-equipment-loan"></a>

### 備品（パソコン・カメラ等）の貸出簿をつける（初級）

貸し出した備品・借りた人・返す予定日を、Excel の貸出簿に書き込みます。

- **こんな時に:** 共用のノートパソコン・カメラ・プロジェクターなどを貸し出しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/172_common-equipment-loan.csv`（列: `備品`・`借りた人`・`返す予定日`）

**準備**

- 台帳ブック C:\RPA作業\貸出簿.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_WRITE` Excelのセルに書く | `🖊 貸出簿.xlsx の A{{ROW+1}} に {{TODAY}} を書く` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 貸出簿.xlsx の B{{ROW+1}} に {{備品}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 貸出簿.xlsx の C{{ROW+1}} に {{借りた人}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 貸出簿.xlsx の D{{ROW+1}} に {{返す予定日}} を書く` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます

**応用・発見のヒント**

- 返す予定日を過ぎた人には「提出物の締切が近い人に、お知らせメールを下書き」と同じ考え方で連絡できます

**見本CSV（先頭3行）**

| 備品 | 借りた人 | 返す予定日 |
| --- | --- | --- |
| ノートPC 1号 | 見本 太郎 | 2026/10/22 |
| デジタルカメラ | 試験 花子 | 2026/10/25 |

<a id="common-address-confirm"></a>

### 郵便番号から住所を確かめる（Webの郵便番号検索）（初級）

Webの郵便番号検索の画面で、郵便番号を入れて検索し、出てきた住所を読み取ります。名簿の住所の確かめに使えます。

- **こんな時に:** 申込書に書かれた郵便番号と住所が合っているか、まとめて確かめたいとき。
- **対象ウィンドウ:** `郵便番号`
- **見本CSV:** `samples/173_common-address-confirm.csv`（列: `郵便番号`・`氏名`）

**準備**

- 対象ウィンドウ「郵便番号」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる
- ブラウザで郵便番号検索のページを開いておく（使ってよいページかは、職場のルールを確かめてね）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「郵便番号」に「{{郵便番号}}」を入れる` |  |
| 3 | `KEY` キー送信 | `{ENTER}` |  |
| 4 | `WAIT` 待機 | `2000` |  |
| 5 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 6 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 7 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「住所」の値を読む → $住所` |  |
| 8 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「郵便番号から住所_{{郵便番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 郵便番号 | 氏名 |
| --- | --- |
| 0000001 | 見本 太郎 |
| 0000002 | 試験 花子 |

## 消防局・消防署

<a id="fire-inspection-entry"></a>

### 立入検査（査察）の結果を予防業務システムに入力（中級）

立入検査をした防火対象物ごとに、検査日・検査員・指摘事項の有無・指摘内容を入力して登録します。

- **こんな時に:** 検査が続いた週に、紙の検査記録をまとめてシステムへ入力するとき。
- **対象ウィンドウ:** `予防業務`
- **見本CSV:** `samples/174_fire-inspection-entry.csv`（列: `対象物番号`・`検査日`・`検査員`・`指摘の有無`・`指摘内容`）

**準備**

- 対象ウィンドウ「予防業務」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる
- 119番通報の受付・出動指令のシステムには使わないでください（事務作業向けのテンプレートです）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `立入検査結果` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「対象物番号」に「{{対象物番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「検査日」に「{{検査日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「検査員」に「{{検査員}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「指摘の有無」に「{{指摘の有無}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「指摘内容」に「{{指摘内容}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `{{対象物番号}}：{{検査日}}・指摘{{指摘の有無}}（{{指摘内容}}）で合っているか、検査記録と見比べてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「立入検査（査察）_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 対象物番号 | 検査日 | 検査員 | 指摘の有無 | 指摘内容 |
| --- | --- | --- | --- | --- |
| F-000101 | 2026/10/14 | 見本 太郎 | あり | 消火器の点検期限切れ |
| F-000102 | 2026/10/14 | 見本 太郎 | なし |  |

<a id="fire-inspection-notice"></a>

### 立入検査の結果通知書を、雛形から1件ずつ作る（初級）

対象物の名前・所在地・指摘事項・改修の期限を、通知書の雛形に差し込んで保存します。

- **こんな時に:** 指摘事項があった対象物へ、結果を通知する文書をまとめて作るとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/175_fire-inspection-notice.csv`（列: `対象物名`・`所在地`・`指摘事項`・`改修期限`）

**準備**

- Wordで雛形を作り、差し込む場所に 《対象物名》・《所在地》・《指摘事項》・《改修期限》 と書いておく
- 雛形を「Wordテンプレート（*.dotx）」形式で C:\RPA作業\雛形\立入検査結果通知.dotx に保存する（開くたびに新しい文書になるので、雛形が汚れません）
- 保存先フォルダ C:\RPA作業\通知書 を作っておく
- 119番通報の受付・出動指令のシステムには使わないでください（事務作業向けのテンプレートです）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `雛形 C:\RPA作業\雛形\立入検査結果通知.dotx を用意してね（差し込む所に 《対象物名》・《所在地》・《指摘事項》・《改修期限》 と書いておく）` |  |
| 2 | `RUN` アプリ起動 | `"C:\RPA作業\雛形\立入検査結果通知.dotx"` |  |
| 3 | `WAIT` 待機 | `5000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 5 | `GROUP_START` グループ | `《対象物名》を置換` |  |
| 6 | `KEY` キー送信 | `^h` |  |
| 7 | `WAIT` 待機 | `1000` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `《対象物名》` |  |
| 10 | `KEY` キー送信 | `%i` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{対象物名}}` |  |
| 13 | `KEY` キー送信 | `%a` |  |
| 14 | `WAIT` 待機 | `1000` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 16 | `KEY` キー送信 | `{ESC}` |  |
| 17 | `WAIT` 待機 | `500` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_START` グループ | `《所在地》を置換` |  |
| 20 | `KEY` キー送信 | `^h` |  |
| 21 | `WAIT` 待機 | `1000` |  |
| 22 | `KEY` キー送信 | `^a` |  |
| 23 | `TEXT` 文字列貼付 | `《所在地》` |  |
| 24 | `KEY` キー送信 | `%i` |  |
| 25 | `KEY` キー送信 | `^a` |  |
| 26 | `TEXT` 文字列貼付 | `{{所在地}}` |  |
| 27 | `KEY` キー送信 | `%a` |  |
| 28 | `WAIT` 待機 | `1000` |  |
| 29 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 30 | `KEY` キー送信 | `{ESC}` |  |
| 31 | `WAIT` 待機 | `500` |  |
| 32 | `GROUP_END` グループ終了 |  |  |
| 33 | `GROUP_START` グループ | `《指摘事項》を置換` |  |
| 34 | `KEY` キー送信 | `^h` |  |
| 35 | `WAIT` 待機 | `1000` |  |
| 36 | `KEY` キー送信 | `^a` |  |
| 37 | `TEXT` 文字列貼付 | `《指摘事項》` |  |
| 38 | `KEY` キー送信 | `%i` |  |
| 39 | `KEY` キー送信 | `^a` |  |
| 40 | `TEXT` 文字列貼付 | `{{指摘事項}}` |  |
| 41 | `KEY` キー送信 | `%a` |  |
| 42 | `WAIT` 待機 | `1000` |  |
| 43 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 44 | `KEY` キー送信 | `{ESC}` |  |
| 45 | `WAIT` 待機 | `500` |  |
| 46 | `GROUP_END` グループ終了 |  |  |
| 47 | `GROUP_START` グループ | `《改修期限》を置換` |  |
| 48 | `KEY` キー送信 | `^h` |  |
| 49 | `WAIT` 待機 | `1000` |  |
| 50 | `KEY` キー送信 | `^a` |  |
| 51 | `TEXT` 文字列貼付 | `《改修期限》` |  |
| 52 | `KEY` キー送信 | `%i` |  |
| 53 | `KEY` キー送信 | `^a` |  |
| 54 | `TEXT` 文字列貼付 | `{{改修期限}}` |  |
| 55 | `KEY` キー送信 | `%a` |  |
| 56 | `WAIT` 待機 | `1000` |  |
| 57 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 58 | `KEY` キー送信 | `{ESC}` |  |
| 59 | `WAIT` 待機 | `500` |  |
| 60 | `GROUP_END` グループ終了 |  |  |
| 61 | `GROUP_START` グループ | `保存して閉じる` |  |
| 62 | `KEY` キー送信 | `{F12}` |  |
| 63 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 64 | `TEXT` 文字列貼付 | `C:\RPA作業\通知書\{{対象物名}}_結果通知.docx` |  |
| 65 | `KEY` キー送信 | `{ENTER}` |  |
| 66 | `WAIT` 待機 | `2000` |  |
| 67 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 68 | `KEY` キー送信 | `^w` |  |
| 69 | `WAIT` 待機 | `1500` |  |
| 70 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 差し込む所を増やすときは「《…》を置換」のグループを複製して、《…》とCSVの列名を変えます
- 保存先とファイル名は「保存して閉じる」の TEXT で変えます

**応用・発見のヒント**

- 「Word の文書をまとめて PDF にする」と組み合わせると、PDF でそろえられます

**見本CSV（先頭3行）**

| 対象物名 | 所在地 | 指摘事項 | 改修期限 |
| --- | --- | --- | --- |
| 見本ビル | 見本市中央1-2-3 | 消火器の点検期限切れ | 2026/11/30 |
| 試験ストア | 見本市東町4-5-6 | 誘導灯の不点灯 | 2026/11/15 |

<a id="fire-equipment-report"></a>

### 消防用設備等の点検結果報告を、受付簿システムに入力（中級）

届いた点検結果報告書の内容（対象物・点検日・点検業者・不備の有無）を入力して登録し、受付番号を読み取ります。

- **こんな時に:** 点検報告が集中する時期に、受付の入力を手早く済ませたいとき。
- **対象ウィンドウ:** `予防業務`
- **見本CSV:** `samples/176_fire-equipment-report.csv`（列: `対象物番号`・`点検日`・`点検業者`・`不備の有無`）

**準備**

- 対象ウィンドウ「予防業務」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる
- 119番通報の受付・出動指令のシステムには使わないでください（事務作業向けのテンプレートです）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `点検結果報告` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「対象物番号」に「{{対象物番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「点検日」に「{{点検日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「点検業者」に「{{点検業者}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「不備の有無」に「{{不備の有無}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `{{対象物番号}}：点検日 {{点検日}}・不備{{不備の有無}}で合っているか確認してね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `WAIT` 待機 | `1000` |  |
| 12 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「受付番号」の値を読む → $受付番号` |  |
| 13 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「消防用設備等の点_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 対象物番号 | 点検日 | 点検業者 | 不備の有無 |
| --- | --- | --- | --- |
| F-000201 | 2026/10/01 | 見本防災株式会社 | なし |
| F-000202 | 2026/10/03 | 試験設備株式会社 | あり |

<a id="fire-object-lookup"></a>

### 防火対象物の台帳を照会して、防火管理者と前回の検査日を一覧にする（初級）

対象物番号で台帳を照会し、防火管理者・用途・前回の立入検査日を読み取ります。見るだけのロボットです。

- **こんな時に:** 今月の立入検査の予定を立てる前に、対象物の情報をまとめて確かめたいとき。
- **対象ウィンドウ:** `予防業務`
- **見本CSV:** `samples/177_fire-object-lookup.csv`（列: `対象物番号`）

**準備**

- 対象ウィンドウ「予防業務」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる
- 119番通報の受付・出動指令のシステムには使わないでください（事務作業向けのテンプレートです）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `防火対象物照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「対象物番号」に「{{対象物番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「防火管理者」の値を読む → $防火管理者` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「用途」の値を読む → $用途` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「前回検査日」の値を読む → $前回検査日` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「防火対象物の台帳_{{対象物番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 対象物番号 |
| --- |
| F-000101 |
| F-000102 |
| F-000103 |

<a id="fire-ems-monthly"></a>

### 各署の救急出動件数（Excel）を集めて、月報の一覧にする（中級）

各署から届いた月ごとの救急出動件数のブックを開き、出動件数・搬送人員・不搬送件数を読み取って1つの一覧にします。

- **こんな時に:** 月報や議会資料のために、各署の数字を集めているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/178_fire-ems-monthly.csv`（列: `署名`・`ブック`・`シート`）

**準備**

- CSVの「ブック」に、集める Excel ファイルのパスを並べる（見本のパスは架空です）
- 「シート」には、読むシートの名前か番号（1＝1枚目）を書く
- Excel が入っている PC で使う
- 119番通報の受付・出動指令のシステムには使わないでください（事務作業向けのテンプレートです）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C4 を読む → $出動件数` |  |
| 2 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C5 を読む → $搬送人員` |  |
| 3 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C6 を読む → $不搬送件数` |  |
| 4 | `RECORD` 結果に記録する | `🧾 結果の「出動件数」に {{$出動件数}}` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「搬送人員」に {{$搬送人員}}` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「不搬送件数」に {{$不搬送件数}}` |  |

**カスタマイズのポイント**

- 読むセルは「Excelのセルを読む」のセル番地で変えます。増やすときは複製します

**応用・発見のヒント**

- ［↓ 実行結果CSV］に、ブックごとの値が1行ずつ並ぶので、そのまま集計表になります

**見本CSV（先頭3行）**

| 署名 | ブック | シート |
| --- | --- | --- |
| 中央署 | C:\RPA作業\月報\中央署_10月.xlsx | 1 |
| 東署 | C:\RPA作業\月報\東署_10月.xlsx | 1 |

<a id="fire-hydrant-check"></a>

### 消火栓・防火水槽の点検結果を台帳に書く（初級）

点検した消火栓・防火水槽の番号・点検日・結果・メモを、Excel の点検台帳に書き込みます。

- **こんな時に:** 地区ごとに点検した結果を、あとで台帳にまとめているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/179_fire-hydrant-check.csv`（列: `番号`・`点検日`・`結果`・`メモ`）

**準備**

- 台帳ブック C:\RPA作業\消火栓点検台帳.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_WRITE` Excelのセルに書く | `🖊 消火栓点検台帳.xlsx の A{{ROW+1}} に {{番号}} を書く` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 消火栓点検台帳.xlsx の B{{ROW+1}} に {{点検日}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 消火栓点検台帳.xlsx の C{{ROW+1}} に {{結果}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 消火栓点検台帳.xlsx の D{{ROW+1}} に {{メモ}} を書く` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます

**応用・発見のヒント**

- 「要修理」だけを結果CSVで絞り込めば、修理を頼む一覧になります

**見本CSV（先頭3行）**

| 番号 | 点検日 | 結果 | メモ |
| --- | --- | --- | --- |
| H-0101 | 2026/10/10 | 良 |  |
| H-0102 | 2026/10/10 | 要修理 | ふたの破損 |
| W-0201 | 2026/10/11 | 良 |  |

<a id="fire-drill-notice"></a>

### 訓練の日程を、参加する署所・団にメールで知らせる（初級）

訓練の名前・日時・場所・持ち物を、参加する署所・分団ごとに差し込んで、案内メールを下書きします。

- **こんな時に:** 合同訓練や消防団の訓練の案内を、相手ごとに送っているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/180_fire-drill-notice.csv`（列: `宛先`・`署所名`・`訓練名`・`日時`・`場所`・`持ち物`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `MAIL` メールを作る・送る | `✉ {{宛先}} へ「【訓練のご案内】{{訓練名}}（{{日時…」（Outlookの下書きに保存）` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- まず自分あてのアドレスで試して、届くメールの見た目を確かめましょう

**見本CSV（先頭3行）**

| 宛先 | 署所名 | 訓練名 | 日時 | 場所 | 持ち物 |
| --- | --- | --- | --- | --- | --- |
| chuo@example.jp | 中央署 | 総合訓練 | 2026/11/05 9:00 | 訓練場 | 活動服・ヘルメット |
| dan1@example.jp | 第1分団 | 総合訓練 | 2026/11/05 9:00 | 訓練場 | 活動服 |

<a id="fire-brigade-roster"></a>

### 消防団員の名簿（入退団・役職）を Excel に書き足す（初級）

入団・退団・役職の変更をCSVにまとめておき、団員名簿のブックに日付つきで書き足します。

- **こんな時に:** 分団から届く入退団の届を、名簿に反映しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/181_fire-brigade-roster.csv`（列: `分団`・`氏名`・`異動`・`役職`・`異動日`）

**準備**

- 台帳ブック C:\RPA作業\消防団員名簿_異動.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_WRITE` Excelのセルに書く | `🖊 消防団員名簿_異動.xlsx の A{{ROW+1}} に {{異動日}} を書く` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 消防団員名簿_異動.xlsx の B{{ROW+1}} に {{分団}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 消防団員名簿_異動.xlsx の C{{ROW+1}} に {{氏名}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 消防団員名簿_異動.xlsx の D{{ROW+1}} に {{異動}} を書く` |  |
| 5 | `EXCEL_WRITE` Excelのセルに書く | `🖊 消防団員名簿_異動.xlsx の E{{ROW+1}} に {{役職}} を書く` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます

**応用・発見のヒント**

- 台帳を共有フォルダに置くと、係のみんなで同じ記録を見られます

**見本CSV（先頭3行）**

| 分団 | 氏名 | 異動 | 役職 | 異動日 |
| --- | --- | --- | --- | --- |
| 第1分団 | 見本 太郎 | 入団 | 団員 | 2026/10/01 |
| 第2分団 | 試験 次郎 | 役職変更 | 班長 | 2026/10/01 |

<a id="fire-course-certificate"></a>

### 防火管理講習・救命講習の修了証を、受講者ごとに作る（初級）

受講者の氏名・講習名・修了日・修了証番号を、修了証の雛形に差し込んで保存します。

- **こんな時に:** 講習の受講者が多く、修了証を1枚ずつ作っているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/182_fire-course-certificate.csv`（列: `氏名`・`講習名`・`修了日`・`修了証番号`）

**準備**

- Wordで雛形を作り、差し込む場所に 《氏名》・《講習名》・《修了日》・《修了証番号》 と書いておく
- 雛形を「Wordテンプレート（*.dotx）」形式で C:\RPA作業\雛形\修了証.dotx に保存する（開くたびに新しい文書になるので、雛形が汚れません）
- 保存先フォルダ C:\RPA作業\修了証 を作っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `雛形 C:\RPA作業\雛形\修了証.dotx を用意してね（差し込む所に 《氏名》・《講習名》・《修了日》・《修了証番号》 と書いておく）` |  |
| 2 | `RUN` アプリ起動 | `"C:\RPA作業\雛形\修了証.dotx"` |  |
| 3 | `WAIT` 待機 | `5000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 5 | `GROUP_START` グループ | `《氏名》を置換` |  |
| 6 | `KEY` キー送信 | `^h` |  |
| 7 | `WAIT` 待機 | `1000` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `《氏名》` |  |
| 10 | `KEY` キー送信 | `%i` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{氏名}}` |  |
| 13 | `KEY` キー送信 | `%a` |  |
| 14 | `WAIT` 待機 | `1000` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 16 | `KEY` キー送信 | `{ESC}` |  |
| 17 | `WAIT` 待機 | `500` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_START` グループ | `《講習名》を置換` |  |
| 20 | `KEY` キー送信 | `^h` |  |
| 21 | `WAIT` 待機 | `1000` |  |
| 22 | `KEY` キー送信 | `^a` |  |
| 23 | `TEXT` 文字列貼付 | `《講習名》` |  |
| 24 | `KEY` キー送信 | `%i` |  |
| 25 | `KEY` キー送信 | `^a` |  |
| 26 | `TEXT` 文字列貼付 | `{{講習名}}` |  |
| 27 | `KEY` キー送信 | `%a` |  |
| 28 | `WAIT` 待機 | `1000` |  |
| 29 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 30 | `KEY` キー送信 | `{ESC}` |  |
| 31 | `WAIT` 待機 | `500` |  |
| 32 | `GROUP_END` グループ終了 |  |  |
| 33 | `GROUP_START` グループ | `《修了日》を置換` |  |
| 34 | `KEY` キー送信 | `^h` |  |
| 35 | `WAIT` 待機 | `1000` |  |
| 36 | `KEY` キー送信 | `^a` |  |
| 37 | `TEXT` 文字列貼付 | `《修了日》` |  |
| 38 | `KEY` キー送信 | `%i` |  |
| 39 | `KEY` キー送信 | `^a` |  |
| 40 | `TEXT` 文字列貼付 | `{{修了日}}` |  |
| 41 | `KEY` キー送信 | `%a` |  |
| 42 | `WAIT` 待機 | `1000` |  |
| 43 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 44 | `KEY` キー送信 | `{ESC}` |  |
| 45 | `WAIT` 待機 | `500` |  |
| 46 | `GROUP_END` グループ終了 |  |  |
| 47 | `GROUP_START` グループ | `《修了証番号》を置換` |  |
| 48 | `KEY` キー送信 | `^h` |  |
| 49 | `WAIT` 待機 | `1000` |  |
| 50 | `KEY` キー送信 | `^a` |  |
| 51 | `TEXT` 文字列貼付 | `《修了証番号》` |  |
| 52 | `KEY` キー送信 | `%i` |  |
| 53 | `KEY` キー送信 | `^a` |  |
| 54 | `TEXT` 文字列貼付 | `{{修了証番号}}` |  |
| 55 | `KEY` キー送信 | `%a` |  |
| 56 | `WAIT` 待機 | `1000` |  |
| 57 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 58 | `KEY` キー送信 | `{ESC}` |  |
| 59 | `WAIT` 待機 | `500` |  |
| 60 | `GROUP_END` グループ終了 |  |  |
| 61 | `GROUP_START` グループ | `保存して閉じる` |  |
| 62 | `KEY` キー送信 | `{F12}` |  |
| 63 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 64 | `TEXT` 文字列貼付 | `C:\RPA作業\修了証\{{修了証番号}}_{{氏名}}.docx` |  |
| 65 | `KEY` キー送信 | `{ENTER}` |  |
| 66 | `WAIT` 待機 | `2000` |  |
| 67 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 68 | `KEY` キー送信 | `^w` |  |
| 69 | `WAIT` 待機 | `1500` |  |
| 70 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 差し込む所を増やすときは「《…》を置換」のグループを複製して、《…》とCSVの列名を変えます
- 保存先とファイル名は「保存して閉じる」の TEXT で変えます

**応用・発見のヒント**

- PowerPoint の「修了証（賞状）を名前を差し込んで1枚ずつ作る」も使えます

**見本CSV（先頭3行）**

| 氏名 | 講習名 | 修了日 | 修了証番号 |
| --- | --- | --- | --- |
| 見本 太郎 | 普通救命講習 | 2026/10/18 | K-2026-0101 |
| 試験 花子 | 普通救命講習 | 2026/10/18 | K-2026-0102 |

<a id="fire-hazmat-entry"></a>

### 危険物施設の届出（変更・廃止）を受付入力（中級）

危険物施設の届出の種類・施設番号・届出日・内容を、予防業務システムに入力して登録します。

- **こんな時に:** 危険物の届出の受付を、窓口が空いた時間にまとめて入力するとき。
- **対象ウィンドウ:** `予防業務`
- **見本CSV:** `samples/183_fire-hazmat-entry.csv`（列: `施設番号`・`届出の種類`・`届出日`・`内容`）

**準備**

- 対象ウィンドウ「予防業務」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる
- 119番通報の受付・出動指令のシステムには使わないでください（事務作業向けのテンプレートです）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `危険物届出受付` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「施設番号」に「{{施設番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「届出の種類」に「{{届出の種類}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「届出日」に「{{届出日}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「内容」に「{{内容}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `{{施設番号}}：{{届出の種類}}（{{届出日}}）で合っているか、届出書と見比べてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「危険物施設の届出_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 施設番号 | 届出の種類 | 届出日 | 内容 |
| --- | --- | --- | --- |
| D-000301 | 品名等変更 | 2026/10/08 | 灯油から軽油へ |
| D-000302 | 廃止 | 2026/10/09 | タンクの撤去 |

<a id="fire-duty-roster"></a>

### 当直・勤務表の PDF を、係員それぞれにメールで配る（初級）

作った勤務表（PDF）を添付して、係員ごとにメールの下書きを作ります。添付ファイルがない人は飛ばして記録します。

- **こんな時に:** 毎月の勤務表を、1人ずつメールで配っているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/184_fire-duty-roster.csv`（列: `氏名`・`メール`・`勤務表`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `IF_START` もし〜なら | `❓ もし 「{{勤務表}}」というファイルがある なら` |  |
| 2 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【勤務表】11月分」（Outlookの下書きに保存）` |  |
| 3 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |
| 4 | `ELSE` そうでなければ |  |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 添付ファイルがない` |  |
| 6 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- まず自分あてのアドレスで試して、届くメールの見た目を確かめましょう

**見本CSV（先頭3行）**

| 氏名 | メール | 勤務表 |
| --- | --- | --- |
| 見本 太郎 | mihon@example.jp | C:\RPA作業\勤務表\11月_見本.pdf |
| 試験 花子 | shiken@example.jp | C:\RPA作業\勤務表\11月_試験.pdf |

<a id="fire-aed-lookup"></a>

### AED の設置場所台帳を照会して、電極パッドの使用期限を確かめる（初級）

設置番号で台帳を照会し、設置場所・電極パッドとバッテリーの使用期限を読み取ります。

- **こんな時に:** AED の消耗品の交換時期が近い施設を、まとめて洗い出したいとき。
- **対象ウィンドウ:** `AED台帳`
- **見本CSV:** `samples/185_fire-aed-lookup.csv`（列: `設置番号`）

**準備**

- 対象ウィンドウ「AED台帳」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる
- 119番通報の受付・出動指令のシステムには使わないでください（事務作業向けのテンプレートです）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「設置番号」に「{{設置番号}}」を入れる` |  |
| 3 | `KEY` キー送信 | `{ENTER}` |  |
| 4 | `WAIT` 待機 | `2000` |  |
| 5 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 6 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 7 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「設置場所」の値を読む → $設置場所` |  |
| 8 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「パッド期限」の値を読む → $パッド期限` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「バッテリー期限」の値を読む → $バッテリー期限` |  |
| 10 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「AED の設置場_{{設置番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 設置番号 |
| --- |
| AED-001 |
| AED-002 |

## 保育園・こども園

<a id="nursery-notice-mail"></a>

### 保護者へのお知らせを、クラスごとに名前を差し込んでメールで下書き（初級）

園児の名前・クラス・保護者のメールアドレスの一覧から、行事やお知らせのメールを1人ずつ下書きします。

- **こんな時に:** 遠足・懇談会・持ち物のお知らせを、保護者へメールで送っているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/186_nursery-notice-mail.csv`（列: `園児名`・`クラス`・`保護者名`・`メール`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）
- 子どもや保護者の情報を扱うので、見本CSV（架空）で動きを確かめてから、職場で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【{{クラス}}】遠足のお知らせ」（Outlookの下書きに保存）` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- まず自分あてのアドレスで試して、届くメールの見た目を確かめましょう

**見本CSV（先頭3行）**

| 園児名 | クラス | 保護者名 | メール |
| --- | --- | --- | --- |
| みほん たろう | ひよこ組 | 見本 花子 | hogosha1@example.jp |
| しけん さくら | うさぎ組 | 試験 一郎 | hogosha2@example.jp |

<a id="nursery-attendance-sum"></a>

### 各クラスの出欠表（Excel）から、月の出席日数を集める（初級）

クラスごとの出欠表のブックを開き、出席日数・欠席日数・延長保育の回数のセルを読み取って、1つの一覧にします。

- **こんな時に:** 月末に、各クラスの出欠を集計して園長や市へ報告するとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/187_nursery-attendance-sum.csv`（列: `クラス`・`ブック`・`シート`）

**準備**

- CSVの「ブック」に、集める Excel ファイルのパスを並べる（見本のパスは架空です）
- 「シート」には、読むシートの名前か番号（1＝1枚目）を書く
- Excel が入っている PC で使う
- 子どもや保護者の情報を扱うので、見本CSV（架空）で動きを確かめてから、職場で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C3 を読む → $出席延べ日数` |  |
| 2 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C4 を読む → $欠席延べ日数` |  |
| 3 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C5 を読む → $延長保育回数` |  |
| 4 | `RECORD` 結果に記録する | `🧾 結果の「出席延べ日数」に {{$出席延べ日数}}` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「欠席延べ日数」に {{$欠席延べ日数}}` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「延長保育回数」に {{$延長保育回数}}` |  |

**カスタマイズのポイント**

- 読むセルは「Excelのセルを読む」のセル番地で変えます。増やすときは複製します

**応用・発見のヒント**

- ［↓ 実行結果CSV］に、ブックごとの値が1行ずつ並ぶので、そのまま集計表になります

**見本CSV（先頭3行）**

| クラス | ブック | シート |
| --- | --- | --- |
| ひよこ組 | C:\RPA作業\出欠\ひよこ組_10月.xlsx | 集計 |
| うさぎ組 | C:\RPA作業\出欠\うさぎ組_10月.xlsx | 集計 |

<a id="nursery-extended-fee"></a>

### 延長保育の利用回数から利用料を計算して、台帳に書く（中級）

園児ごとの延長保育の利用回数に1回あたりの料金を掛けて利用料を計算し、3桁区切りで台帳に書き込みます。

- **こんな時に:** 月末に、延長保育の利用料を電卓で計算しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/188_nursery-extended-fee.csv`（列: `園児名`・`クラス`・`利用回数`・`1回の料金`）

**準備**

- 台帳ブック C:\RPA作業\延長保育料.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく
- 子どもや保護者の情報を扱うので、見本CSV（架空）で動きを確かめてから、職場で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `SET_VAR` 変数に値を入れる | `📦 $利用料 ← {{利用回数}}*{{1回の料金}}（計算）` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 延長保育料.xlsx の A{{ROW+1}} に {{園児名}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 延長保育料.xlsx の B{{ROW+1}} に {{クラス}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 延長保育料.xlsx の C{{ROW+1}} に {{利用回数}} を書く` |  |
| 5 | `EXCEL_WRITE` Excelのセルに書く | `🖊 延長保育料.xlsx の D{{ROW+1}} に {{$利用料}} を書く` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます
- 料金の計算は「変数に値を入れる（計算）」の式で変えます

**応用・発見のヒント**

- 計算した利用料を「保護者へのお知らせ」のメール本文に差し込むこともできます

**見本CSV（先頭3行）**

| 園児名 | クラス | 利用回数 | 1回の料金 |
| --- | --- | --- | --- |
| みほん たろう | ひよこ組 | 6 | 200 |
| しけん さくら | うさぎ組 | 12 | 200 |

<a id="nursery-health-result"></a>

### 健康診断（内科・歯科）の結果のお知らせを、1人ずつ作る（初級）

園児の名前・クラス・健診の種類・結果・受診のおすすめを、お知らせの雛形に差し込んで保存します。

- **こんな時に:** 園の健康診断のあと、結果のお知らせを保護者へ配るとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/189_nursery-health-result.csv`（列: `園児名`・`クラス`・`健診`・`結果`・`おすすめ`）

**準備**

- Wordで雛形を作り、差し込む場所に 《園児名》・《クラス》・《健診》・《結果》・《おすすめ》 と書いておく
- 雛形を「Wordテンプレート（*.dotx）」形式で C:\RPA作業\雛形\健診結果のお知らせ.dotx に保存する（開くたびに新しい文書になるので、雛形が汚れません）
- 保存先フォルダ C:\RPA作業\健診結果 を作っておく
- 子どもや保護者の情報を扱うので、見本CSV（架空）で動きを確かめてから、職場で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `雛形 C:\RPA作業\雛形\健診結果のお知らせ.dotx を用意してね（差し込む所に 《園児名》・《クラス》・《健診》・《結果》・《おすすめ》 と書いておく）` |  |
| 2 | `RUN` アプリ起動 | `"C:\RPA作業\雛形\健診結果のお知らせ.dotx"` |  |
| 3 | `WAIT` 待機 | `5000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 5 | `GROUP_START` グループ | `《園児名》を置換` |  |
| 6 | `KEY` キー送信 | `^h` |  |
| 7 | `WAIT` 待機 | `1000` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `《園児名》` |  |
| 10 | `KEY` キー送信 | `%i` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{園児名}}` |  |
| 13 | `KEY` キー送信 | `%a` |  |
| 14 | `WAIT` 待機 | `1000` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 16 | `KEY` キー送信 | `{ESC}` |  |
| 17 | `WAIT` 待機 | `500` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_START` グループ | `《クラス》を置換` |  |
| 20 | `KEY` キー送信 | `^h` |  |
| 21 | `WAIT` 待機 | `1000` |  |
| 22 | `KEY` キー送信 | `^a` |  |
| 23 | `TEXT` 文字列貼付 | `《クラス》` |  |
| 24 | `KEY` キー送信 | `%i` |  |
| 25 | `KEY` キー送信 | `^a` |  |
| 26 | `TEXT` 文字列貼付 | `{{クラス}}` |  |
| 27 | `KEY` キー送信 | `%a` |  |
| 28 | `WAIT` 待機 | `1000` |  |
| 29 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 30 | `KEY` キー送信 | `{ESC}` |  |
| 31 | `WAIT` 待機 | `500` |  |
| 32 | `GROUP_END` グループ終了 |  |  |
| 33 | `GROUP_START` グループ | `《健診》を置換` |  |
| 34 | `KEY` キー送信 | `^h` |  |
| 35 | `WAIT` 待機 | `1000` |  |
| 36 | `KEY` キー送信 | `^a` |  |
| 37 | `TEXT` 文字列貼付 | `《健診》` |  |
| 38 | `KEY` キー送信 | `%i` |  |
| 39 | `KEY` キー送信 | `^a` |  |
| 40 | `TEXT` 文字列貼付 | `{{健診}}` |  |
| 41 | `KEY` キー送信 | `%a` |  |
| 42 | `WAIT` 待機 | `1000` |  |
| 43 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 44 | `KEY` キー送信 | `{ESC}` |  |
| 45 | `WAIT` 待機 | `500` |  |
| 46 | `GROUP_END` グループ終了 |  |  |
| 47 | `GROUP_START` グループ | `《結果》を置換` |  |
| 48 | `KEY` キー送信 | `^h` |  |
| 49 | `WAIT` 待機 | `1000` |  |
| 50 | `KEY` キー送信 | `^a` |  |
| 51 | `TEXT` 文字列貼付 | `《結果》` |  |
| 52 | `KEY` キー送信 | `%i` |  |
| 53 | `KEY` キー送信 | `^a` |  |
| 54 | `TEXT` 文字列貼付 | `{{結果}}` |  |
| 55 | `KEY` キー送信 | `%a` |  |
| 56 | `WAIT` 待機 | `1000` |  |
| 57 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 58 | `KEY` キー送信 | `{ESC}` |  |
| 59 | `WAIT` 待機 | `500` |  |
| 60 | `GROUP_END` グループ終了 |  |  |
| 61 | `GROUP_START` グループ | `《おすすめ》を置換` |  |
| 62 | `KEY` キー送信 | `^h` |  |
| 63 | `WAIT` 待機 | `1000` |  |
| 64 | `KEY` キー送信 | `^a` |  |
| 65 | `TEXT` 文字列貼付 | `《おすすめ》` |  |
| 66 | `KEY` キー送信 | `%i` |  |
| 67 | `KEY` キー送信 | `^a` |  |
| 68 | `TEXT` 文字列貼付 | `{{おすすめ}}` |  |
| 69 | `KEY` キー送信 | `%a` |  |
| 70 | `WAIT` 待機 | `1000` |  |
| 71 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 72 | `KEY` キー送信 | `{ESC}` |  |
| 73 | `WAIT` 待機 | `500` |  |
| 74 | `GROUP_END` グループ終了 |  |  |
| 75 | `GROUP_START` グループ | `保存して閉じる` |  |
| 76 | `KEY` キー送信 | `{F12}` |  |
| 77 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 78 | `TEXT` 文字列貼付 | `C:\RPA作業\健診結果\{{クラス}}_{{園児名}}.docx` |  |
| 79 | `KEY` キー送信 | `{ENTER}` |  |
| 80 | `WAIT` 待機 | `2000` |  |
| 81 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 82 | `KEY` キー送信 | `^w` |  |
| 83 | `WAIT` 待機 | `1500` |  |
| 84 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 差し込む所を増やすときは「《…》を置換」のグループを複製して、《…》とCSVの列名を変えます
- 保存先とファイル名は「保存して閉じる」の TEXT で変えます

**応用・発見のヒント**

- 「Word の文書をまとめて PDF にする」と組み合わせると、PDF でそろえられます

**見本CSV（先頭3行）**

| 園児名 | クラス | 健診 | 結果 | おすすめ |
| --- | --- | --- | --- | --- |
| みほん たろう | ひよこ組 | 歯科健診 | 異常なし | 特になし |
| しけん さくら | うさぎ組 | 歯科健診 | むし歯の疑い | 歯科医院での受診をおすすめします |

<a id="nursery-application-entry"></a>

### 入園（利用）申込書の内容を、保育システムに受付入力（中級）

申込書の内容（申込日・児童の氏名・生年月日・希望する園・希望の月）を入力して登録し、受付番号を読み取ります。

- **こんな時に:** 入園申込の時期に、たくさんの申込書を入力するとき。
- **対象ウィンドウ:** `保育システム`
- **見本CSV:** `samples/190_nursery-application-entry.csv`（列: `申込日`・`児童氏名`・`生年月日`・`第1希望`・`希望月`）

**準備**

- 対象ウィンドウ「保育システム」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる
- 子どもや保護者の情報を扱うので、見本CSV（架空）で動きを確かめてから、職場で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `利用申込受付` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「申込日」に「{{申込日}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「児童氏名」に「{{児童氏名}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「生年月日」に「{{生年月日}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「第1希望」に「{{第1希望}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「希望月」に「{{希望月}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `{{児童氏名}}（{{生年月日}}）・第1希望 {{第1希望}}・{{希望月}} で合っているか、申込書と見比べてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `WAIT` 待機 | `1000` |  |
| 13 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「受付番号」の値を読む → $受付番号` |  |
| 14 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「入園（利用）申込_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 申込日 | 児童氏名 | 生年月日 | 第1希望 | 希望月 |
| --- | --- | --- | --- | --- |
| 2026/10/15 | みほん たろう | 2024/05/10 | さくら保育園 | 2027/04 |
| 2026/10/15 | しけん はな | 2023/12/01 | ひまわりこども園 | 2027/04 |

<a id="nursery-fee-lookup"></a>

### 保育料（利用者負担額）を照会して、一覧にする（初級）

児童番号で保育システムを照会し、保育料の階層と月額を読み取ります。見るだけのロボットです。

- **こんな時に:** 保護者からの問い合わせに備えて、クラスの保育料をまとめて確かめたいとき。
- **対象ウィンドウ:** `保育システム`
- **見本CSV:** `samples/191_nursery-fee-lookup.csv`（列: `児童番号`・`児童氏名`）

**準備**

- 対象ウィンドウ「保育システム」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる
- 子どもや保護者の情報を扱うので、見本CSV（架空）で動きを確かめてから、職場で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `保育料照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「児童番号」に「{{児童番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「階層」の値を読む → $階層` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「月額」の値を読む → $月額` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「保育料（利用者負_{{児童番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 児童番号 | 児童氏名 |
| --- | --- |
| C00001 | みほん たろう |
| C00002 | しけん さくら |

<a id="nursery-menu-mail"></a>

### 今月の献立表（PDF）を、保護者へメールで配る（初級）

献立表の PDF を添付して、保護者ごとにメールの下書きを作ります。

- **こんな時に:** 献立表や園だよりを、紙ではなくメールで配りたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/192_nursery-menu-mail.csv`（列: `保護者名`・`メール`・`献立表`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）
- 子どもや保護者の情報を扱うので、見本CSV（架空）で動きを確かめてから、職場で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `IF_START` もし〜なら | `❓ もし 「{{献立表}}」というファイルがある なら` |  |
| 2 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【献立表】11月分」（Outlookの下書きに保存）` |  |
| 3 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |
| 4 | `ELSE` そうでなければ |  |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 添付ファイルがない` |  |
| 6 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- まず自分あてのアドレスで試して、届くメールの見た目を確かめましょう

**見本CSV（先頭3行）**

| 保護者名 | メール | 献立表 |
| --- | --- | --- |
| 見本 花子 | hogosha1@example.jp | C:\RPA作業\配布\11月_献立表.pdf |
| 試験 一郎 | hogosha2@example.jp | C:\RPA作業\配布\11月_献立表.pdf |

<a id="nursery-event-reply"></a>

### 行事の出欠の返事を、出欠表に書き込む（初級）

保護者から返ってきた行事の出欠（参加・不参加・人数）を、出欠表のブックに書き込みます。

- **こんな時に:** 運動会・発表会・懇談会の出欠を取りまとめているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/193_nursery-event-reply.csv`（列: `園児名`・`クラス`・`出欠`・`参加人数`）

**準備**

- 台帳ブック C:\RPA作業\行事出欠表.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく
- 子どもや保護者の情報を扱うので、見本CSV（架空）で動きを確かめてから、職場で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_WRITE` Excelのセルに書く | `🖊 行事出欠表.xlsx の A{{ROW+1}} に {{クラス}} を書く` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 行事出欠表.xlsx の B{{ROW+1}} に {{園児名}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 行事出欠表.xlsx の C{{ROW+1}} に {{出欠}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 行事出欠表.xlsx の D{{ROW+1}} に {{参加人数}} を書く` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます

**応用・発見のヒント**

- 台帳を共有フォルダに置くと、係のみんなで同じ記録を見られます

**見本CSV（先頭3行）**

| 園児名 | クラス | 出欠 | 参加人数 |
| --- | --- | --- | --- |
| みほん たろう | ひよこ組 | 参加 | 2 |
| しけん さくら | うさぎ組 | 不参加 | 0 |

<a id="nursery-photo-folders"></a>

### 行事の写真を整理するフォルダを、行事・クラスごとに作る（初級）

行事の名前とクラスの組み合わせで、写真を入れるフォルダを一度に作ります。

- **こんな時に:** 撮った写真がカメラのフォルダにたまって、整理が追いつかないとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/194_nursery-photo-folders.csv`（列: `年度`・`行事`・`クラス`）

**準備**

- CSVの値を自分の職場のものに書き換える（見本はすべて架空です）
- 子どもや保護者の情報を扱うので、見本CSV（架空）で動きを確かめてから、職場で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `フォルダは C:\RPA作業\写真\{{年度}}\{{行事}}\{{クラス}} の形で作るよ。途中のフォルダもまとめて作るよ` |  |
| 2 | `RUN` アプリ起動 | `cmd /c if not exist "C:\RPA作業\写真\{{年度}}\{{行事}}\{{クラス}}" mkdir "C:\RPA作業\写真\{{年度}}\{{行事}}\{{クラス}}"` |  |
| 3 | `WAIT` 待機 | `500` |  |
| 4 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 作った（あれば何もしない）` |  |

**カスタマイズのポイント**

- フォルダの場所と形は RUN の C:\RPA作業\写真\{{年度}}\{{行事}}\{{クラス}} の部分で変えます

**応用・発見のヒント**

- 写真の移動は「ファイルを年度・種類ごとのフォルダへ振り分ける」でできます

**見本CSV（先頭3行）**

| 年度 | 行事 | クラス |
| --- | --- | --- |
| 令和8年度 | 運動会 | ひよこ組 |
| 令和8年度 | 運動会 | うさぎ組 |
| 令和8年度 | 発表会 | ひよこ組 |

<a id="nursery-shift-mail"></a>

### 職員の勤務シフト表を、それぞれにメールで配る（初級）

職員ごとのシフト表（PDF・Excel）を添付して、メールの下書きを作ります。

- **こんな時に:** 早番・遅番のシフト表を、毎月配っているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/195_nursery-shift-mail.csv`（列: `職員名`・`メール`・`シフト表`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `IF_START` もし〜なら | `❓ もし 「{{シフト表}}」というファイルがある なら` |  |
| 2 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【シフト表】11月分」（Outlookの下書きに保存）` |  |
| 3 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |
| 4 | `ELSE` そうでなければ |  |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 添付ファイルがない` |  |
| 6 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- まず自分あてのアドレスで試して、届くメールの見た目を確かめましょう

**見本CSV（先頭3行）**

| 職員名 | メール | シフト表 |
| --- | --- | --- |
| 見本 先生 | staff1@example.jp | C:\RPA作業\シフト\11月_見本.pdf |
| 試験 先生 | staff2@example.jp | C:\RPA作業\シフト\11月_試験.pdf |

<a id="nursery-drill-record"></a>

### 避難訓練の記録を、年間の記録表に書く（初級）

避難訓練の日時・想定（火災・地震など）・避難にかかった時間・反省点を、記録表のブックに書き込みます。

- **こんな時に:** 毎月の避難訓練の記録を、年間の記録表にまとめているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/196_nursery-drill-record.csv`（列: `実施日`・`想定`・`避難時間（分）`・`反省点`）

**準備**

- 台帳ブック C:\RPA作業\避難訓練記録.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_WRITE` Excelのセルに書く | `🖊 避難訓練記録.xlsx の A{{ROW+1}} に {{実施日}} を書く` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 避難訓練記録.xlsx の B{{ROW+1}} に {{想定}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 避難訓練記録.xlsx の C{{ROW+1}} に {{避難時間（分）}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 避難訓練記録.xlsx の D{{ROW+1}} に {{反省点}} を書く` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます

**応用・発見のヒント**

- 台帳を共有フォルダに置くと、係のみんなで同じ記録を見られます

**見本CSV（先頭3行）**

| 実施日 | 想定 | 避難時間（分） | 反省点 |
| --- | --- | --- | --- |
| 2026/10/09 | 地震 | 3 | 0歳児の避難車の準備に時間がかかった |
| 2026/11/12 | 火災（給食室） | 2 |  |

<a id="nursery-document-remind"></a>

### 保護者の提出書類（就労証明など）の締切が近い人にお知らせ（初級）

提出書類の一覧から、締切が7日以内でまだ「済」になっていない家庭に、お知らせのメールを下書きします。

- **こんな時に:** 就労証明書・家庭状況票・現況届などの提出を取りまとめているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/197_nursery-document-remind.csv`（列: `保護者名`・`メール`・`書類`・`締切`・`状況`）

**準備**

- Outlook が使える PC で使う
- 日付は 2026/10/20 の形で書く
- 子どもや保護者の情報を扱うので、見本CSV（架空）で動きを確かめてから、職場で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `STR_OP` 文字を加工する | `✂ $締め日 ← {{TODAY}} を日付に A 日を足す（マイナスで引く・2026/10/15 形式になる）` |  |
| 2 | `STR_OP` 文字を加工する | `✂ $締め日 ← {{$締め日}} を置換` |  |
| 3 | `STR_OP` 文字を加工する | `✂ $日付の数 ← {{締切}} を置換` |  |
| 4 | `IF_START` もし〜なら | `❓ もし 「{{状況}}」が「済」と等しい なら` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 済み` |  |
| 6 | `ELSE` そうでなければ |  |  |
| 7 | `IF_START` もし〜なら | `❓ もし 「{{$日付の数}}」が「{{$締め日}}」以下 なら` |  |
| 8 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【ご提出のお願い】{{書類}}（{{締切…」（Outlookの下書きに保存）` |  |
| 9 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 案内を下書き` |  |
| 10 | `ELSE` そうでなければ |  |  |
| 11 | `RECORD` 結果に記録する | `🧾 結果の「結果」に まだ先` |  |
| 12 | `IF_END` もし〜ならここまで |  |  |
| 13 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 何日前から案内するかは、最初の「文字を加工する」の日数（7）で変えます
- 文面は「メールを作る・送る」の件名・本文で変えます

**応用・発見のヒント**

- ⏰ 予定 で毎朝動かすと、案内の出し忘れがなくなります

**見本CSV（先頭3行）**

| 保護者名 | メール | 書類 | 締切 | 状況 |
| --- | --- | --- | --- | --- |
| 見本 花子 | hogosha1@example.jp | 就労証明書 | 2026/10/31 |  |
| 試験 一郎 | hogosha2@example.jp | 就労証明書 | 2026/10/31 | 済 |

## 小学校（先生の校務）

<a id="teacher-test-scores"></a>

### テストの点数を、成績の一覧表（Excel）に書き込む（初級）

児童ごとのテストの点数を、成績一覧のブックの決まった列に書き込みます。テストを返すたびに打ち込む手間が減ります。

- **こんな時に:** 単元テストの点数を、成績の一覧表に転記しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/246_teacher-test-scores.csv`（列: `出席番号`・`氏名`・`国語`・`算数`）

**準備**

- 台帳ブック C:\RPA作業\成績\3年1組_成績一覧.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく
- 児童の情報を扱うので、見本CSV（架空）で動きを確かめてから、学校で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_WRITE` Excelのセルに書く | `🖊 3年1組_成績一覧.xlsx の A{{ROW+1}} に {{出席番号}} を書く` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 3年1組_成績一覧.xlsx の B{{ROW+1}} に {{氏名}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 3年1組_成績一覧.xlsx の C{{ROW+1}} に {{国語}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 3年1組_成績一覧.xlsx の D{{ROW+1}} に {{算数}} を書く` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます
- 単元ごとに列を変えるときは、セル番地の英字（C・D）を変えます

**応用・発見のヒント**

- 点数の平均や順位は、成績一覧のブックの式（AVERAGE など）で出すと安心です

**見本CSV（先頭3行）**

| 出席番号 | 氏名 | 国語 | 算数 |
| --- | --- | --- | --- |
| 1 | みほん たろう | 85 | 92 |
| 2 | しけん はなこ | 78 | 88 |
| 3 | れんしゅう いちろう | 95 | 70 |

<a id="teacher-class-letter"></a>

### 学級通信を、雛形に今月の予定と一言を差し込んで作る（初級）

学級通信の雛形に、号数・発行日・今月の予定・担任からの一言を差し込んで保存します。毎月同じ形で出せます。

- **こんな時に:** 毎月の学級通信の、決まった部分を作る手間を減らしたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/247_teacher-class-letter.csv`（列: `号数`・`発行日`・`今月の予定`・`担任の一言`）

**準備**

- Wordで雛形を作り、差し込む場所に 《号数》・《発行日》・《今月の予定》・《担任の一言》 と書いておく
- 雛形を「Wordテンプレート（*.dotx）」形式で C:\RPA作業\雛形\学級通信.dotx に保存する（開くたびに新しい文書になるので、雛形が汚れません）
- 保存先フォルダ C:\RPA作業\学級通信 を作っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `雛形 C:\RPA作業\雛形\学級通信.dotx を用意してね（差し込む所に 《号数》・《発行日》・《今月の予定》・《担任の一言》 と書いておく）` |  |
| 2 | `RUN` アプリ起動 | `"C:\RPA作業\雛形\学級通信.dotx"` |  |
| 3 | `WAIT` 待機 | `5000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 5 | `GROUP_START` グループ | `《号数》を置換` |  |
| 6 | `KEY` キー送信 | `^h` |  |
| 7 | `WAIT` 待機 | `1000` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `《号数》` |  |
| 10 | `KEY` キー送信 | `%i` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{号数}}` |  |
| 13 | `KEY` キー送信 | `%a` |  |
| 14 | `WAIT` 待機 | `1000` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 16 | `KEY` キー送信 | `{ESC}` |  |
| 17 | `WAIT` 待機 | `500` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_START` グループ | `《発行日》を置換` |  |
| 20 | `KEY` キー送信 | `^h` |  |
| 21 | `WAIT` 待機 | `1000` |  |
| 22 | `KEY` キー送信 | `^a` |  |
| 23 | `TEXT` 文字列貼付 | `《発行日》` |  |
| 24 | `KEY` キー送信 | `%i` |  |
| 25 | `KEY` キー送信 | `^a` |  |
| 26 | `TEXT` 文字列貼付 | `{{発行日}}` |  |
| 27 | `KEY` キー送信 | `%a` |  |
| 28 | `WAIT` 待機 | `1000` |  |
| 29 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 30 | `KEY` キー送信 | `{ESC}` |  |
| 31 | `WAIT` 待機 | `500` |  |
| 32 | `GROUP_END` グループ終了 |  |  |
| 33 | `GROUP_START` グループ | `《今月の予定》を置換` |  |
| 34 | `KEY` キー送信 | `^h` |  |
| 35 | `WAIT` 待機 | `1000` |  |
| 36 | `KEY` キー送信 | `^a` |  |
| 37 | `TEXT` 文字列貼付 | `《今月の予定》` |  |
| 38 | `KEY` キー送信 | `%i` |  |
| 39 | `KEY` キー送信 | `^a` |  |
| 40 | `TEXT` 文字列貼付 | `{{今月の予定}}` |  |
| 41 | `KEY` キー送信 | `%a` |  |
| 42 | `WAIT` 待機 | `1000` |  |
| 43 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 44 | `KEY` キー送信 | `{ESC}` |  |
| 45 | `WAIT` 待機 | `500` |  |
| 46 | `GROUP_END` グループ終了 |  |  |
| 47 | `GROUP_START` グループ | `《担任の一言》を置換` |  |
| 48 | `KEY` キー送信 | `^h` |  |
| 49 | `WAIT` 待機 | `1000` |  |
| 50 | `KEY` キー送信 | `^a` |  |
| 51 | `TEXT` 文字列貼付 | `《担任の一言》` |  |
| 52 | `KEY` キー送信 | `%i` |  |
| 53 | `KEY` キー送信 | `^a` |  |
| 54 | `TEXT` 文字列貼付 | `{{担任の一言}}` |  |
| 55 | `KEY` キー送信 | `%a` |  |
| 56 | `WAIT` 待機 | `1000` |  |
| 57 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 58 | `KEY` キー送信 | `{ESC}` |  |
| 59 | `WAIT` 待機 | `500` |  |
| 60 | `GROUP_END` グループ終了 |  |  |
| 61 | `GROUP_START` グループ | `保存して閉じる` |  |
| 62 | `KEY` キー送信 | `{F12}` |  |
| 63 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 64 | `TEXT` 文字列貼付 | `C:\RPA作業\学級通信\学級通信_{{号数}}.docx` |  |
| 65 | `KEY` キー送信 | `{ENTER}` |  |
| 66 | `WAIT` 待機 | `2000` |  |
| 67 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 68 | `KEY` キー送信 | `^w` |  |
| 69 | `WAIT` 待機 | `1500` |  |
| 70 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 差し込む所を増やすときは「《…》を置換」のグループを複製して、《…》とCSVの列名を変えます
- 保存先とファイル名は「保存して閉じる」の TEXT で変えます

**応用・発見のヒント**

- 写真やイラストは雛形に入れておけば、毎月そのまま使えます

**見本CSV（先頭3行）**

| 号数 | 発行日 | 今月の予定 | 担任の一言 |
| --- | --- | --- | --- |
| 第7号 | 2026/11/02 | 11/10 遠足、11/20 授業参観 | 朝晩が寒くなりました。上着を持たせてください。 |

<a id="teacher-name-tags"></a>

### 児童の名札・机のネームカードを、1人ずつ作る（初級）

名簿の名前とふりがな・出席番号を、名札の雛形に差し込んで保存します。

- **こんな時に:** 年度はじめや席替えで、名札やネームカードを作るとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/248_teacher-name-tags.csv`（列: `出席番号`・`氏名`・`ふりがな`）

**準備**

- Wordで雛形を作り、差し込む場所に 《出席番号》・《氏名》・《ふりがな》 と書いておく
- 雛形を「Wordテンプレート（*.dotx）」形式で C:\RPA作業\雛形\名札.dotx に保存する（開くたびに新しい文書になるので、雛形が汚れません）
- 保存先フォルダ C:\RPA作業\名札 を作っておく
- 児童の情報を扱うので、見本CSV（架空）で動きを確かめてから、学校で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `雛形 C:\RPA作業\雛形\名札.dotx を用意してね（差し込む所に 《出席番号》・《氏名》・《ふりがな》 と書いておく）` |  |
| 2 | `RUN` アプリ起動 | `"C:\RPA作業\雛形\名札.dotx"` |  |
| 3 | `WAIT` 待機 | `5000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 5 | `GROUP_START` グループ | `《出席番号》を置換` |  |
| 6 | `KEY` キー送信 | `^h` |  |
| 7 | `WAIT` 待機 | `1000` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `《出席番号》` |  |
| 10 | `KEY` キー送信 | `%i` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{出席番号}}` |  |
| 13 | `KEY` キー送信 | `%a` |  |
| 14 | `WAIT` 待機 | `1000` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 16 | `KEY` キー送信 | `{ESC}` |  |
| 17 | `WAIT` 待機 | `500` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_START` グループ | `《氏名》を置換` |  |
| 20 | `KEY` キー送信 | `^h` |  |
| 21 | `WAIT` 待機 | `1000` |  |
| 22 | `KEY` キー送信 | `^a` |  |
| 23 | `TEXT` 文字列貼付 | `《氏名》` |  |
| 24 | `KEY` キー送信 | `%i` |  |
| 25 | `KEY` キー送信 | `^a` |  |
| 26 | `TEXT` 文字列貼付 | `{{氏名}}` |  |
| 27 | `KEY` キー送信 | `%a` |  |
| 28 | `WAIT` 待機 | `1000` |  |
| 29 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 30 | `KEY` キー送信 | `{ESC}` |  |
| 31 | `WAIT` 待機 | `500` |  |
| 32 | `GROUP_END` グループ終了 |  |  |
| 33 | `GROUP_START` グループ | `《ふりがな》を置換` |  |
| 34 | `KEY` キー送信 | `^h` |  |
| 35 | `WAIT` 待機 | `1000` |  |
| 36 | `KEY` キー送信 | `^a` |  |
| 37 | `TEXT` 文字列貼付 | `《ふりがな》` |  |
| 38 | `KEY` キー送信 | `%i` |  |
| 39 | `KEY` キー送信 | `^a` |  |
| 40 | `TEXT` 文字列貼付 | `{{ふりがな}}` |  |
| 41 | `KEY` キー送信 | `%a` |  |
| 42 | `WAIT` 待機 | `1000` |  |
| 43 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 44 | `KEY` キー送信 | `{ESC}` |  |
| 45 | `WAIT` 待機 | `500` |  |
| 46 | `GROUP_END` グループ終了 |  |  |
| 47 | `GROUP_START` グループ | `保存して閉じる` |  |
| 48 | `KEY` キー送信 | `{F12}` |  |
| 49 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 50 | `TEXT` 文字列貼付 | `C:\RPA作業\名札\{{出席番号}}_{{氏名}}.docx` |  |
| 51 | `KEY` キー送信 | `{ENTER}` |  |
| 52 | `WAIT` 待機 | `2000` |  |
| 53 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 54 | `KEY` キー送信 | `^w` |  |
| 55 | `WAIT` 待機 | `1500` |  |
| 56 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 差し込む所を増やすときは「《…》を置換」のグループを複製して、《…》とCSVの列名を変えます
- 保存先とファイル名は「保存して閉じる」の TEXT で変えます

**応用・発見のヒント**

- 「Word の文書をまとめて PDF にする」と組み合わせると、PDF でそろえられます

**見本CSV（先頭3行）**

| 出席番号 | 氏名 | ふりがな |
| --- | --- | --- |
| 1 | 見本 太郎 | みほん たろう |
| 2 | 試験 花子 | しけん はなこ |

<a id="teacher-interview-schedule"></a>

### 個人面談の日時を、保護者ごとにメールで知らせる（初級）

面談の日時と場所を保護者ごとに差し込んで、お知らせのメールを下書きします。

- **こんな時に:** 個人面談・家庭訪問の日程が決まったあと、保護者へ連絡するとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/249_teacher-interview-schedule.csv`（列: `保護者名`・`児童名`・`メール`・`日時`・`場所`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）
- 児童の情報を扱うので、見本CSV（架空）で動きを確かめてから、学校で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【個人面談】{{児童名}}さんの面談の日…」（Outlookの下書きに保存）` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- まず自分あてのアドレスで試して、届くメールの見た目を確かめましょう

**見本CSV（先頭3行）**

| 保護者名 | 児童名 | メール | 日時 | 場所 |
| --- | --- | --- | --- | --- |
| 見本 一郎 | みほん たろう | hogo1@example.jp | 2026/12/02 15:00 | 3年1組の教室 |
| 試験 花子 | しけん はなこ | hogo2@example.jp | 2026/12/02 15:20 | 3年1組の教室 |

<a id="teacher-absence-log"></a>

### 欠席・遅刻の連絡を、出欠の記録表に書く（初級）

朝に受けた欠席・遅刻の連絡（日付・児童・理由）を、出欠の記録表に書き込みます。

- **こんな時に:** 欠席の連絡を受けたメモを、あとで出席簿にまとめているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/250_teacher-absence-log.csv`（列: `日付`・`出席番号`・`氏名`・`区分`・`理由`）

**準備**

- 台帳ブック C:\RPA作業\出欠記録.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく
- 児童の情報を扱うので、見本CSV（架空）で動きを確かめてから、学校で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_WRITE` Excelのセルに書く | `🖊 出欠記録.xlsx の A{{ROW+1}} に {{日付}} を書く` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 出欠記録.xlsx の B{{ROW+1}} に {{出席番号}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 出欠記録.xlsx の C{{ROW+1}} に {{氏名}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 出欠記録.xlsx の D{{ROW+1}} に {{区分}} を書く` |  |
| 5 | `EXCEL_WRITE` Excelのセルに書く | `🖊 出欠記録.xlsx の E{{ROW+1}} に {{理由}} を書く` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます

**応用・発見のヒント**

- 台帳を共有フォルダに置くと、係のみんなで同じ記録を見られます

**見本CSV（先頭3行）**

| 日付 | 出席番号 | 氏名 | 区分 | 理由 |
| --- | --- | --- | --- | --- |
| 2026/10/15 | 3 | れんしゅう いちろう | 欠席 | 発熱 |
| 2026/10/15 | 5 | みほん じろう | 遅刻 | 通院 |

<a id="teacher-fitness-sum"></a>

### 各クラスの体力テストの記録（Excel）を、学年の一覧に集める（中級）

クラスごとの記録ブックを開き、種目の平均のセルを読み取って、学年の一覧にします。

- **こんな時に:** 体力テストの結果を、学年でまとめるとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/251_teacher-fitness-sum.csv`（列: `クラス`・`ブック`・`シート`）

**準備**

- CSVの「ブック」に、集める Excel ファイルのパスを並べる（見本のパスは架空です）
- 「シート」には、読むシートの名前か番号（1＝1枚目）を書く
- Excel が入っている PC で使う

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C3 を読む → $50m走` |  |
| 2 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C4 を読む → $ソフトボール投げ` |  |
| 3 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C5 を読む → $反復横とび` |  |
| 4 | `RECORD` 結果に記録する | `🧾 結果の「50m走」に {{$50m走}}` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「ソフトボール投げ」に {{$ソフトボール投げ}}` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「反復横とび」に {{$反復横とび}}` |  |

**カスタマイズのポイント**

- 読むセルは「Excelのセルを読む」のセル番地で変えます。増やすときは複製します

**応用・発見のヒント**

- ［↓ 実行結果CSV］に、ブックごとの値が1行ずつ並ぶので、そのまま集計表になります

**見本CSV（先頭3行）**

| クラス | ブック | シート |
| --- | --- | --- |
| 3年1組 | C:\RPA作業\体力テスト\3-1.xlsx | 平均 |
| 3年2組 | C:\RPA作業\体力テスト\3-2.xlsx | 平均 |

<a id="teacher-homework-check"></a>

### 宿題・提出物を出していない児童を、一覧から見つける（初級）

提出の一覧で「提出」の列が空の児童だけを「未提出」と記録します。実行結果CSVを開けば、声をかける児童がすぐ分かります。

- **こんな時に:** 音読カード・プリント・お便りの返事など、提出物の確認をしているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/252_homework.csv`（列: `出席番号`・`氏名`・`提出物`・`提出`）

**準備**

- 児童の情報を扱うので、見本CSV（架空）で動きを確かめてから、学校で決められた端末とフォルダで使ってね
- CSVの「提出」の列に、出した児童は「○」を書いておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `IF_START` もし〜なら | `❓ もし 「{{提出}}」が空っぽ なら` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 未提出` |  |
| 3 | `ELSE` そうでなければ |  |  |
| 4 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 提出済み` |  |
| 5 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 「出した」の書き方が違うとき（例: 済）は、「もし〜なら」の条件を変えます

**応用・発見のヒント**

- 未提出の家庭へのお知らせは「提出物の締切が近い人に、お知らせメールを下書き」が使えます

**見本CSV（先頭3行）**

| 出席番号 | 氏名 | 提出物 | 提出 |
| --- | --- | --- | --- |
| 1 | みほん たろう | 音読カード | ○ |
| 2 | しけん はなこ | 音読カード |  |
| 3 | れんしゅう いちろう | 音読カード | ○ |

<a id="teacher-work-folders"></a>

### 児童の作品（写真・データ）を入れるフォルダを、1人ずつ作る（初級）

出席番号と名前で、作品の写真やデータを入れるフォルダを一度に作ります。

- **こんな時に:** 図工の作品の写真や、タブレットで作った作品を、児童ごとに残したいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/253_teacher-work-folders.csv`（列: `年度`・`学年組`・`出席番号`・`氏名`）

**準備**

- CSVの値を自分の職場のものに書き換える（見本はすべて架空です）
- 児童の情報を扱うので、見本CSV（架空）で動きを確かめてから、学校で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `フォルダは C:\RPA作業\作品\{{年度}}\{{学年組}}\{{出席番号}}_{{氏名}} の形で作るよ。途中のフォルダもまとめて作るよ` |  |
| 2 | `RUN` アプリ起動 | `cmd /c if not exist "C:\RPA作業\作品\{{年度}}\{{学年組}}\{{出席番号}}_{{氏名}}" mkdir "C:\RPA作業\作品\{{年度}}\{{学年組}}\{{出席番号}}_{{氏名}}"` |  |
| 3 | `WAIT` 待機 | `500` |  |
| 4 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 作った（あれば何もしない）` |  |

**カスタマイズのポイント**

- フォルダの場所と形は RUN の C:\RPA作業\作品\{{年度}}\{{学年組}}\{{出席番号}}_{{氏名}} の部分で変えます

**応用・発見のヒント**

- 卒業や進級のときに、フォルダごと渡したり残したりしやすくなります

**見本CSV（先頭3行）**

| 年度 | 学年組 | 出席番号 | 氏名 |
| --- | --- | --- | --- |
| 令和8年度 | 3年1組 | 01 | みほん たろう |
| 令和8年度 | 3年1組 | 02 | しけん はなこ |

<a id="teacher-grade-letter"></a>

### 学年だより（PDF）を、保護者へメールで配る（初級）

学年だよりの PDF を添付して、保護者ごとにメールの下書きを作ります。

- **こんな時に:** 学年だより・学校だよりを、メールでも配りたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/254_teacher-grade-letter.csv`（列: `保護者名`・`メール`・`たより`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）
- 児童の情報を扱うので、見本CSV（架空）で動きを確かめてから、学校で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `IF_START` もし〜なら | `❓ もし 「{{たより}}」というファイルがある なら` |  |
| 2 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【3年】学年だより 11月号」（Outlookの下書きに保存）` |  |
| 3 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |
| 4 | `ELSE` そうでなければ |  |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 添付ファイルがない` |  |
| 6 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- まず自分あてのアドレスで試して、届くメールの見た目を確かめましょう

**見本CSV（先頭3行）**

| 保護者名 | メール | たより |
| --- | --- | --- |
| 見本 一郎 | hogo1@example.jp | C:\RPA作業\たより\3年_11月.pdf |
| 試験 花子 | hogo2@example.jp | C:\RPA作業\たより\3年_11月.pdf |

<a id="teacher-health-check"></a>

### 朝の健康観察の結果を、記録表に書く（初級）

健康観察で気になった児童の様子（体温・症状・対応）を、日付つきで記録表に書き込みます。

- **こんな時に:** 朝の健康観察の結果を、保健室へ報告する前にまとめるとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/255_teacher-health-check.csv`（列: `出席番号`・`氏名`・`体温`・`様子`・`対応`）

**準備**

- 台帳ブック C:\RPA作業\健康観察記録.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく
- 児童の情報を扱うので、見本CSV（架空）で動きを確かめてから、学校で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_WRITE` Excelのセルに書く | `🖊 健康観察記録.xlsx の A{{ROW+1}} に {{TODAY}} を書く` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 健康観察記録.xlsx の B{{ROW+1}} に {{出席番号}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 健康観察記録.xlsx の C{{ROW+1}} に {{氏名}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 健康観察記録.xlsx の D{{ROW+1}} に {{体温}} を書く` |  |
| 5 | `EXCEL_WRITE` Excelのセルに書く | `🖊 健康観察記録.xlsx の E{{ROW+1}} に {{様子}} を書く` |  |
| 6 | `EXCEL_WRITE` Excelのセルに書く | `🖊 健康観察記録.xlsx の F{{ROW+1}} に {{対応}} を書く` |  |
| 7 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます

**応用・発見のヒント**

- 台帳を共有フォルダに置くと、係のみんなで同じ記録を見られます

**見本CSV（先頭3行）**

| 出席番号 | 氏名 | 体温 | 様子 | 対応 |
| --- | --- | --- | --- | --- |
| 4 | みほん さくら | 37.4 | せき | 保健室で様子をみる |
| 7 | しけん じろう | 36.8 | 腹痛 | 保護者へ連絡 |

<a id="teacher-field-trip-list"></a>

### 校外学習のしおりの表紙・班の名簿を、班ごとに作る（初級）

班の名前・班長・班員・集合時刻を、しおりの雛形に差し込んで保存します。

- **こんな時に:** 遠足・社会科見学・宿泊学習のしおりを、班ごとに作るとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/256_teacher-field-trip-list.csv`（列: `班`・`班長`・`班員`・`集合時刻`）

**準備**

- Wordで雛形を作り、差し込む場所に 《班》・《班長》・《班員》・《集合時刻》 と書いておく
- 雛形を「Wordテンプレート（*.dotx）」形式で C:\RPA作業\雛形\校外学習しおり.dotx に保存する（開くたびに新しい文書になるので、雛形が汚れません）
- 保存先フォルダ C:\RPA作業\しおり を作っておく
- 児童の情報を扱うので、見本CSV（架空）で動きを確かめてから、学校で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `雛形 C:\RPA作業\雛形\校外学習しおり.dotx を用意してね（差し込む所に 《班》・《班長》・《班員》・《集合時刻》 と書いておく）` |  |
| 2 | `RUN` アプリ起動 | `"C:\RPA作業\雛形\校外学習しおり.dotx"` |  |
| 3 | `WAIT` 待機 | `5000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 5 | `GROUP_START` グループ | `《班》を置換` |  |
| 6 | `KEY` キー送信 | `^h` |  |
| 7 | `WAIT` 待機 | `1000` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `《班》` |  |
| 10 | `KEY` キー送信 | `%i` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{班}}` |  |
| 13 | `KEY` キー送信 | `%a` |  |
| 14 | `WAIT` 待機 | `1000` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 16 | `KEY` キー送信 | `{ESC}` |  |
| 17 | `WAIT` 待機 | `500` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_START` グループ | `《班長》を置換` |  |
| 20 | `KEY` キー送信 | `^h` |  |
| 21 | `WAIT` 待機 | `1000` |  |
| 22 | `KEY` キー送信 | `^a` |  |
| 23 | `TEXT` 文字列貼付 | `《班長》` |  |
| 24 | `KEY` キー送信 | `%i` |  |
| 25 | `KEY` キー送信 | `^a` |  |
| 26 | `TEXT` 文字列貼付 | `{{班長}}` |  |
| 27 | `KEY` キー送信 | `%a` |  |
| 28 | `WAIT` 待機 | `1000` |  |
| 29 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 30 | `KEY` キー送信 | `{ESC}` |  |
| 31 | `WAIT` 待機 | `500` |  |
| 32 | `GROUP_END` グループ終了 |  |  |
| 33 | `GROUP_START` グループ | `《班員》を置換` |  |
| 34 | `KEY` キー送信 | `^h` |  |
| 35 | `WAIT` 待機 | `1000` |  |
| 36 | `KEY` キー送信 | `^a` |  |
| 37 | `TEXT` 文字列貼付 | `《班員》` |  |
| 38 | `KEY` キー送信 | `%i` |  |
| 39 | `KEY` キー送信 | `^a` |  |
| 40 | `TEXT` 文字列貼付 | `{{班員}}` |  |
| 41 | `KEY` キー送信 | `%a` |  |
| 42 | `WAIT` 待機 | `1000` |  |
| 43 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 44 | `KEY` キー送信 | `{ESC}` |  |
| 45 | `WAIT` 待機 | `500` |  |
| 46 | `GROUP_END` グループ終了 |  |  |
| 47 | `GROUP_START` グループ | `《集合時刻》を置換` |  |
| 48 | `KEY` キー送信 | `^h` |  |
| 49 | `WAIT` 待機 | `1000` |  |
| 50 | `KEY` キー送信 | `^a` |  |
| 51 | `TEXT` 文字列貼付 | `《集合時刻》` |  |
| 52 | `KEY` キー送信 | `%i` |  |
| 53 | `KEY` キー送信 | `^a` |  |
| 54 | `TEXT` 文字列貼付 | `{{集合時刻}}` |  |
| 55 | `KEY` キー送信 | `%a` |  |
| 56 | `WAIT` 待機 | `1000` |  |
| 57 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 58 | `KEY` キー送信 | `{ESC}` |  |
| 59 | `WAIT` 待機 | `500` |  |
| 60 | `GROUP_END` グループ終了 |  |  |
| 61 | `GROUP_START` グループ | `保存して閉じる` |  |
| 62 | `KEY` キー送信 | `{F12}` |  |
| 63 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 64 | `TEXT` 文字列貼付 | `C:\RPA作業\しおり\しおり_{{班}}.docx` |  |
| 65 | `KEY` キー送信 | `{ENTER}` |  |
| 66 | `WAIT` 待機 | `2000` |  |
| 67 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 68 | `KEY` キー送信 | `^w` |  |
| 69 | `WAIT` 待機 | `1500` |  |
| 70 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 差し込む所を増やすときは「《…》を置換」のグループを複製して、《…》とCSVの列名を変えます
- 保存先とファイル名は「保存して閉じる」の TEXT で変えます

**応用・発見のヒント**

- 「Word の文書をまとめて PDF にする」と組み合わせると、PDF でそろえられます

**見本CSV（先頭3行）**

| 班 | 班長 | 班員 | 集合時刻 |
| --- | --- | --- | --- |
| 1班 | みほん たろう | しけん はなこ・れんしゅう いちろう | 8:10 |
| 2班 | みほん さくら | しけん じろう・れんしゅう はるか | 8:10 |

<a id="teacher-staff-notice"></a>

### 職員会議の資料と連絡を、先生方にメールで回す（初級）

会議の日時と資料（PDF）を添付して、先生ごとにメールの下書きを作ります。

- **こんな時に:** 学年会・職員会議の資料を、事前に配りたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/257_teacher-staff-notice.csv`（列: `氏名`・`メール`・`会議`・`日時`・`資料`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `IF_START` もし〜なら | `❓ もし 「{{資料}}」というファイルがある なら` |  |
| 2 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【資料】{{会議}}（{{日時}}）」（Outlookの下書きに保存）` |  |
| 3 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |
| 4 | `ELSE` そうでなければ |  |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 添付ファイルがない` |  |
| 6 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- まず自分あてのアドレスで試して、届くメールの見た目を確かめましょう

**見本CSV（先頭3行）**

| 氏名 | メール | 会議 | 日時 | 資料 |
| --- | --- | --- | --- | --- |
| 見本 先生 | sensei1@example.jp | 職員会議 | 2026/11/04 15:45 | C:\RPA作業\会議\職員会議_1104.pdf |
| 試験 先生 | sensei2@example.jp | 職員会議 | 2026/11/04 15:45 | C:\RPA作業\会議\職員会議_1104.pdf |

<a id="teacher-reply-remind"></a>

### お便りの返事（出欠票など）がまだの家庭へ、お知らせを下書き（初級）

お便りの返事の一覧から、締切が3日以内でまだ「済」になっていない家庭へ、お知らせのメールを下書きします。

- **こんな時に:** 参観・懇談会の出欠票などの返事を集めているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/258_teacher-reply-remind.csv`（列: `保護者名`・`メール`・`お便り`・`締切`・`状況`）

**準備**

- Outlook が使える PC で使う
- 日付は 2026/10/20 の形で書く
- 児童の情報を扱うので、見本CSV（架空）で動きを確かめてから、学校で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `STR_OP` 文字を加工する | `✂ $締め日 ← {{TODAY}} を日付に A 日を足す（マイナスで引く・2026/10/15 形式になる）` |  |
| 2 | `STR_OP` 文字を加工する | `✂ $締め日 ← {{$締め日}} を置換` |  |
| 3 | `STR_OP` 文字を加工する | `✂ $日付の数 ← {{締切}} を置換` |  |
| 4 | `IF_START` もし〜なら | `❓ もし 「{{状況}}」が「済」と等しい なら` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 済み` |  |
| 6 | `ELSE` そうでなければ |  |  |
| 7 | `IF_START` もし〜なら | `❓ もし 「{{$日付の数}}」が「{{$締め日}}」以下 なら` |  |
| 8 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【お願い】{{お便り}}の提出（{{締切…」（Outlookの下書きに保存）` |  |
| 9 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 案内を下書き` |  |
| 10 | `ELSE` そうでなければ |  |  |
| 11 | `RECORD` 結果に記録する | `🧾 結果の「結果」に まだ先` |  |
| 12 | `IF_END` もし〜ならここまで |  |  |
| 13 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 何日前から案内するかは、最初の「文字を加工する」の日数（3）で変えます
- 文面は「メールを作る・送る」の件名・本文で変えます

**応用・発見のヒント**

- ⏰ 予定 で毎朝動かすと、案内の出し忘れがなくなります

**見本CSV（先頭3行）**

| 保護者名 | メール | お便り | 締切 | 状況 |
| --- | --- | --- | --- | --- |
| 見本 一郎 | hogo1@example.jp | 授業参観の出欠票 | 2026/11/13 |  |
| 試験 花子 | hogo2@example.jp | 授業参観の出欠票 | 2026/11/13 | 済 |

<a id="teacher-reading-count"></a>

### 読書カードの冊数（Excel）を、クラスごとに集める（初級）

クラスごとの読書記録のブックを開き、読んだ冊数の合計と平均のセルを読み取って一覧にします。

- **こんな時に:** 読書週間の結果を、学年や図書委員会でまとめるとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/259_teacher-reading-count.csv`（列: `クラス`・`ブック`・`シート`）

**準備**

- CSVの「ブック」に、集める Excel ファイルのパスを並べる（見本のパスは架空です）
- 「シート」には、読むシートの名前か番号（1＝1枚目）を書く
- Excel が入っている PC で使う

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C3 を読む → $合計冊数` |  |
| 2 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C4 を読む → $1人平均` |  |
| 3 | `RECORD` 結果に記録する | `🧾 結果の「合計冊数」に {{$合計冊数}}` |  |
| 4 | `RECORD` 結果に記録する | `🧾 結果の「1人平均」に {{$1人平均}}` |  |

**カスタマイズのポイント**

- 読むセルは「Excelのセルを読む」のセル番地で変えます。増やすときは複製します

**応用・発見のヒント**

- ［↓ 実行結果CSV］に、ブックごとの値が1行ずつ並ぶので、そのまま集計表になります

**見本CSV（先頭3行）**

| クラス | ブック | シート |
| --- | --- | --- |
| 3年1組 | C:\RPA作業\読書\3-1.xlsx | 集計 |
| 3年2組 | C:\RPA作業\読書\3-2.xlsx | 集計 |

## 学校・教育委員会

<a id="school-aid-entry"></a>

### 就学援助の申請を、システムに受付入力（中級）

申請日・世帯主・児童生徒の氏名・学校・学年を入力して登録し、受付番号を読み取ります。

- **こんな時に:** 新年度の就学援助の申請を、まとめて受付入力するとき。
- **対象ウィンドウ:** `学務システム`
- **見本CSV:** `samples/220_school-aid-entry.csv`（列: `申請日`・`世帯主`・`児童生徒名`・`学校`・`学年`）

**準備**

- 対象ウィンドウ「学務システム」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる
- 児童・生徒・保護者の情報を扱うので、見本CSV（架空）で動きを確かめてから、決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `就学援助受付` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「申請日」に「{{申請日}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「世帯主」に「{{世帯主}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「児童生徒名」に「{{児童生徒名}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「学校」に「{{学校}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「学年」に「{{学年}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `{{児童生徒名}}（{{学校}} {{学年}}年）・世帯主 {{世帯主}} で合っているか、申請書と見比べてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `WAIT` 待機 | `1000` |  |
| 13 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「受付番号」の値を読む → $受付番号` |  |
| 14 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「就学援助の申請を_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 申請日 | 世帯主 | 児童生徒名 | 学校 | 学年 |
| --- | --- | --- | --- | --- |
| 2026/04/10 | 見本 一郎 | みほん たろう | 見本小学校 | 3 |
| 2026/04/10 | 試験 花子 | しけん じろう | 見本中学校 | 1 |

<a id="school-survey-sum"></a>

### 各学校から届いた調査の回答（Excel）を、1つの一覧に集める（初級）

学校ごとの回答ブックを開き、決まったセルの回答を読み取って、学校ごとに1行の一覧にします。

- **こんな時に:** 教育委員会から学校へ出した調査の回答を、取りまとめるとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/221_school-survey-sum.csv`（列: `学校`・`ブック`・`シート`）

**準備**

- CSVの「ブック」に、集める Excel ファイルのパスを並べる（見本のパスは架空です）
- 「シート」には、読むシートの名前か番号（1＝1枚目）を書く
- Excel が入っている PC で使う

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C4 を読む → $児童生徒数` |  |
| 2 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C5 を読む → $回答` |  |
| 3 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C6 を読む → $担当者` |  |
| 4 | `RECORD` 結果に記録する | `🧾 結果の「児童生徒数」に {{$児童生徒数}}` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「回答」に {{$回答}}` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「担当者」に {{$担当者}}` |  |

**カスタマイズのポイント**

- 読むセルは「Excelのセルを読む」のセル番地で変えます。増やすときは複製します

**応用・発見のヒント**

- ［↓ 実行結果CSV］に、ブックごとの値が1行ずつ並ぶので、そのまま集計表になります

**見本CSV（先頭3行）**

| 学校 | ブック | シート |
| --- | --- | --- |
| 見本小学校 | C:\RPA作業\調査回答\見本小.xlsx | 回答 |
| 見本中学校 | C:\RPA作業\調査回答\見本中.xlsx | 回答 |

<a id="school-teacher-training"></a>

### 教職員研修の案内を、学校ごとにメールで下書き（初級）

研修名・日時・会場・対象を差し込んで、学校ごとに案内メールを下書きします。

- **こんな時に:** 教育センターの研修の案内を、各学校へ送っているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/222_school-teacher-training.csv`（列: `学校`・`宛先`・`研修名`・`日時`・`会場`・`対象`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `MAIL` メールを作る・送る | `✉ {{宛先}} へ「【研修のご案内】{{研修名}}」（Outlookの下書きに保存）` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- まず自分あてのアドレスで試して、届くメールの見た目を確かめましょう

**見本CSV（先頭3行）**

| 学校 | 宛先 | 研修名 | 日時 | 会場 | 対象 |
| --- | --- | --- | --- | --- | --- |
| 見本小学校 | mihon-es@example.jp | ICT活用研修 | 2026/11/11 15:30 | 教育センター | 各校1名 |
| 見本中学校 | mihon-jh@example.jp | ICT活用研修 | 2026/11/11 15:30 | 教育センター | 各校1名 |

<a id="school-transfer-notice"></a>

### 転入学の通知書を、1件ずつ作る（初級）

児童生徒の氏名・転入の日・学校・学年を、通知書の雛形に差し込んで保存します。

- **こんな時に:** 転入の手続きをした家庭と学校へ、通知書を出すとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/223_school-transfer-notice.csv`（列: `保護者名`・`児童生徒名`・`転入日`・`学校`・`学年`）

**準備**

- Wordで雛形を作り、差し込む場所に 《保護者名》・《児童生徒名》・《転入日》・《学校》・《学年》 と書いておく
- 雛形を「Wordテンプレート（*.dotx）」形式で C:\RPA作業\雛形\転入学通知書.dotx に保存する（開くたびに新しい文書になるので、雛形が汚れません）
- 保存先フォルダ C:\RPA作業\通知書 を作っておく
- 児童・生徒・保護者の情報を扱うので、見本CSV（架空）で動きを確かめてから、決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `雛形 C:\RPA作業\雛形\転入学通知書.dotx を用意してね（差し込む所に 《保護者名》・《児童生徒名》・《転入日》・《学校》・《学年》 と書いておく）` |  |
| 2 | `RUN` アプリ起動 | `"C:\RPA作業\雛形\転入学通知書.dotx"` |  |
| 3 | `WAIT` 待機 | `5000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 5 | `GROUP_START` グループ | `《保護者名》を置換` |  |
| 6 | `KEY` キー送信 | `^h` |  |
| 7 | `WAIT` 待機 | `1000` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `《保護者名》` |  |
| 10 | `KEY` キー送信 | `%i` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{保護者名}}` |  |
| 13 | `KEY` キー送信 | `%a` |  |
| 14 | `WAIT` 待機 | `1000` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 16 | `KEY` キー送信 | `{ESC}` |  |
| 17 | `WAIT` 待機 | `500` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_START` グループ | `《児童生徒名》を置換` |  |
| 20 | `KEY` キー送信 | `^h` |  |
| 21 | `WAIT` 待機 | `1000` |  |
| 22 | `KEY` キー送信 | `^a` |  |
| 23 | `TEXT` 文字列貼付 | `《児童生徒名》` |  |
| 24 | `KEY` キー送信 | `%i` |  |
| 25 | `KEY` キー送信 | `^a` |  |
| 26 | `TEXT` 文字列貼付 | `{{児童生徒名}}` |  |
| 27 | `KEY` キー送信 | `%a` |  |
| 28 | `WAIT` 待機 | `1000` |  |
| 29 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 30 | `KEY` キー送信 | `{ESC}` |  |
| 31 | `WAIT` 待機 | `500` |  |
| 32 | `GROUP_END` グループ終了 |  |  |
| 33 | `GROUP_START` グループ | `《転入日》を置換` |  |
| 34 | `KEY` キー送信 | `^h` |  |
| 35 | `WAIT` 待機 | `1000` |  |
| 36 | `KEY` キー送信 | `^a` |  |
| 37 | `TEXT` 文字列貼付 | `《転入日》` |  |
| 38 | `KEY` キー送信 | `%i` |  |
| 39 | `KEY` キー送信 | `^a` |  |
| 40 | `TEXT` 文字列貼付 | `{{転入日}}` |  |
| 41 | `KEY` キー送信 | `%a` |  |
| 42 | `WAIT` 待機 | `1000` |  |
| 43 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 44 | `KEY` キー送信 | `{ESC}` |  |
| 45 | `WAIT` 待機 | `500` |  |
| 46 | `GROUP_END` グループ終了 |  |  |
| 47 | `GROUP_START` グループ | `《学校》を置換` |  |
| 48 | `KEY` キー送信 | `^h` |  |
| 49 | `WAIT` 待機 | `1000` |  |
| 50 | `KEY` キー送信 | `^a` |  |
| 51 | `TEXT` 文字列貼付 | `《学校》` |  |
| 52 | `KEY` キー送信 | `%i` |  |
| 53 | `KEY` キー送信 | `^a` |  |
| 54 | `TEXT` 文字列貼付 | `{{学校}}` |  |
| 55 | `KEY` キー送信 | `%a` |  |
| 56 | `WAIT` 待機 | `1000` |  |
| 57 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 58 | `KEY` キー送信 | `{ESC}` |  |
| 59 | `WAIT` 待機 | `500` |  |
| 60 | `GROUP_END` グループ終了 |  |  |
| 61 | `GROUP_START` グループ | `《学年》を置換` |  |
| 62 | `KEY` キー送信 | `^h` |  |
| 63 | `WAIT` 待機 | `1000` |  |
| 64 | `KEY` キー送信 | `^a` |  |
| 65 | `TEXT` 文字列貼付 | `《学年》` |  |
| 66 | `KEY` キー送信 | `%i` |  |
| 67 | `KEY` キー送信 | `^a` |  |
| 68 | `TEXT` 文字列貼付 | `{{学年}}` |  |
| 69 | `KEY` キー送信 | `%a` |  |
| 70 | `WAIT` 待機 | `1000` |  |
| 71 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 72 | `KEY` キー送信 | `{ESC}` |  |
| 73 | `WAIT` 待機 | `500` |  |
| 74 | `GROUP_END` グループ終了 |  |  |
| 75 | `GROUP_START` グループ | `保存して閉じる` |  |
| 76 | `KEY` キー送信 | `{F12}` |  |
| 77 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 78 | `TEXT` 文字列貼付 | `C:\RPA作業\通知書\転入_{{児童生徒名}}.docx` |  |
| 79 | `KEY` キー送信 | `{ENTER}` |  |
| 80 | `WAIT` 待機 | `2000` |  |
| 81 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 82 | `KEY` キー送信 | `^w` |  |
| 83 | `WAIT` 待機 | `1500` |  |
| 84 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 差し込む所を増やすときは「《…》を置換」のグループを複製して、《…》とCSVの列名を変えます
- 保存先とファイル名は「保存して閉じる」の TEXT で変えます

**応用・発見のヒント**

- 「Word の文書をまとめて PDF にする」と組み合わせると、PDF でそろえられます

**見本CSV（先頭3行）**

| 保護者名 | 児童生徒名 | 転入日 | 学校 | 学年 |
| --- | --- | --- | --- | --- |
| 見本 一郎 | みほん たろう | 2026/10/20 | 見本小学校 | 2 |
| 試験 花子 | しけん じろう | 2026/10/21 | 見本中学校 | 1 |

<a id="school-facility-repair"></a>

### 学校施設の修繕の依頼を、修繕台帳に書く（初級）

学校から届いた修繕の依頼（場所・内容・急ぎかどうか）を、修繕台帳のブックに書き込みます。

- **こんな時に:** 各学校の修繕依頼を受けて、業者の手配の順番を決めているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/224_school-facility-repair.csv`（列: `学校`・`場所`・`内容`・`急ぎ`）

**準備**

- 台帳ブック C:\RPA作業\学校修繕台帳.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_WRITE` Excelのセルに書く | `🖊 学校修繕台帳.xlsx の A{{ROW+1}} に {{TODAY}} を書く` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 学校修繕台帳.xlsx の B{{ROW+1}} に {{学校}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 学校修繕台帳.xlsx の C{{ROW+1}} に {{場所}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 学校修繕台帳.xlsx の D{{ROW+1}} に {{内容}} を書く` |  |
| 5 | `EXCEL_WRITE` Excelのセルに書く | `🖊 学校修繕台帳.xlsx の E{{ROW+1}} に {{急ぎ}} を書く` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます

**応用・発見のヒント**

- 台帳を共有フォルダに置くと、係のみんなで同じ記録を見られます

**見本CSV（先頭3行）**

| 学校 | 場所 | 内容 | 急ぎ |
| --- | --- | --- | --- |
| 見本小学校 | 体育館 | 照明の不点灯 | はい |
| 見本中学校 | 2階トイレ | 水漏れ | はい |
| 見本小学校 | 校庭 | フェンスの破れ | いいえ |

<a id="school-lunch-allergy"></a>

### 給食の献立表（PDF）を、学校ごとに配る（初級）

翌月の献立表と、アレルギー対応の詳細献立表（PDF）を添付して、学校ごとにメールの下書きを作ります。

- **こんな時に:** 給食センターから各学校へ、献立表を配っているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/225_school-lunch-allergy.csv`（列: `学校`・`宛先`・`献立表`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `IF_START` もし〜なら | `❓ もし 「{{献立表}}」というファイルがある なら` |  |
| 2 | `MAIL` メールを作る・送る | `✉ {{宛先}} へ「【給食】11月の献立表」（Outlookの下書きに保存）` |  |
| 3 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |
| 4 | `ELSE` そうでなければ |  |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 添付ファイルがない` |  |
| 6 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- まず自分あてのアドレスで試して、届くメールの見た目を確かめましょう

**見本CSV（先頭3行）**

| 学校 | 宛先 | 献立表 |
| --- | --- | --- |
| 見本小学校 | mihon-es@example.jp | C:\RPA作業\給食\11月_献立表.pdf |
| 見本中学校 | mihon-jh@example.jp | C:\RPA作業\給食\11月_献立表.pdf |

<a id="school-student-lookup"></a>

### 学齢簿を照会して、就学する学校を確かめる（初級）

宛名番号で学務システムを照会し、指定された学校と学年を読み取ります。見るだけのロボットです。

- **こんな時に:** 入学通知を出す前や、問い合わせに答える前に、まとめて確かめたいとき。
- **対象ウィンドウ:** `学務システム`
- **見本CSV:** `samples/226_school-student-lookup.csv`（列: `宛名番号`・`児童名`）

**準備**

- 対象ウィンドウ「学務システム」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる
- 児童・生徒・保護者の情報を扱うので、見本CSV（架空）で動きを確かめてから、決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `学齢簿照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「指定校」の値を読む → $指定校` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「学年」の値を読む → $学年` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「学齢簿を照会して_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 宛名番号 | 児童名 |
| --- | --- |
| 1000011 | みほん たろう |
| 1000012 | しけん じろう |

<a id="school-fee-remind"></a>

### 学校徴収金の未納がある家庭に、お知らせを下書き（初級）

徴収金の一覧から、納期限が5日以内でまだ「済」になっていない家庭に、お知らせのメールを下書きします。

- **こんな時に:** 教材費・給食費などの集金の取りまとめをしているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/227_school-fee-remind.csv`（列: `保護者名`・`メール`・`費目`・`金額`・`納期限`・`状況`）

**準備**

- Outlook が使える PC で使う
- 日付は 2026/10/20 の形で書く
- 児童・生徒・保護者の情報を扱うので、見本CSV（架空）で動きを確かめてから、決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `STR_OP` 文字を加工する | `✂ $締め日 ← {{TODAY}} を日付に A 日を足す（マイナスで引く・2026/10/15 形式になる）` |  |
| 2 | `STR_OP` 文字を加工する | `✂ $締め日 ← {{$締め日}} を置換` |  |
| 3 | `STR_OP` 文字を加工する | `✂ $日付の数 ← {{納期限}} を置換` |  |
| 4 | `IF_START` もし〜なら | `❓ もし 「{{状況}}」が「済」と等しい なら` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 済み` |  |
| 6 | `ELSE` そうでなければ |  |  |
| 7 | `IF_START` もし〜なら | `❓ もし 「{{$日付の数}}」が「{{$締め日}}」以下 なら` |  |
| 8 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【お知らせ】{{費目}}の納期限（{{納…」（Outlookの下書きに保存）` |  |
| 9 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 案内を下書き` |  |
| 10 | `ELSE` そうでなければ |  |  |
| 11 | `RECORD` 結果に記録する | `🧾 結果の「結果」に まだ先` |  |
| 12 | `IF_END` もし〜ならここまで |  |  |
| 13 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 何日前から案内するかは、最初の「文字を加工する」の日数（5）で変えます
- 文面は「メールを作る・送る」の件名・本文で変えます

**応用・発見のヒント**

- ⏰ 予定 で毎朝動かすと、案内の出し忘れがなくなります

**見本CSV（先頭3行）**

| 保護者名 | メール | 費目 | 金額 | 納期限 | 状況 |
| --- | --- | --- | --- | --- | --- |
| 見本 一郎 | hogo1@example.jp | 教材費 | 3,500円 | 2026/10/31 |  |
| 試験 花子 | hogo2@example.jp | 教材費 | 3,500円 | 2026/10/31 | 済 |

<a id="school-class-folders"></a>

### 学年・クラスごとの共有フォルダを、年度はじめにまとめて作る（初級）

年度・学年・クラスの組み合わせで、資料を入れる共有フォルダを一度に作ります。

- **こんな時に:** 新年度の準備で、学年・クラスのフォルダを毎年作っているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/228_school-class-folders.csv`（列: `年度`・`学年`・`クラス`）

**準備**

- CSVの値を自分の職場のものに書き換える（見本はすべて架空です）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `フォルダは C:\RPA作業\学校共有\{{年度}}\{{学年}}\{{クラス}} の形で作るよ。途中のフォルダもまとめて作るよ` |  |
| 2 | `RUN` アプリ起動 | `cmd /c if not exist "C:\RPA作業\学校共有\{{年度}}\{{学年}}\{{クラス}}" mkdir "C:\RPA作業\学校共有\{{年度}}\{{学年}}\{{クラス}}"` |  |
| 3 | `WAIT` 待機 | `500` |  |
| 4 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 作った（あれば何もしない）` |  |

**カスタマイズのポイント**

- フォルダの場所と形は RUN の C:\RPA作業\学校共有\{{年度}}\{{学年}}\{{クラス}} の部分で変えます

**応用・発見のヒント**

- 年度はじめに1回動かすだけで、1年分のフォルダがそろいます

**見本CSV（先頭3行）**

| 年度 | 学年 | クラス |
| --- | --- | --- |
| 令和8年度 | 1年 | 1組 |
| 令和8年度 | 1年 | 2組 |
| 令和8年度 | 2年 | 1組 |

<a id="school-ict-loan"></a>

### 児童生徒の端末（タブレット）の貸出・修理の記録をつける（初級）

端末の番号・使う児童生徒・貸出か修理か・日付を、端末の管理台帳に書き込みます。

- **こんな時に:** 1人1台端末の故障・交換・貸出を管理しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/229_school-ict-loan.csv`（列: `端末番号`・`学校`・`学年組`・`区分`・`メモ`）

**準備**

- 台帳ブック C:\RPA作業\端末管理台帳.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_WRITE` Excelのセルに書く | `🖊 端末管理台帳.xlsx の A{{ROW+1}} に {{TODAY}} を書く` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 端末管理台帳.xlsx の B{{ROW+1}} に {{端末番号}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 端末管理台帳.xlsx の C{{ROW+1}} に {{学校}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 端末管理台帳.xlsx の D{{ROW+1}} に {{学年組}} を書く` |  |
| 5 | `EXCEL_WRITE` Excelのセルに書く | `🖊 端末管理台帳.xlsx の E{{ROW+1}} に {{区分}} を書く` |  |
| 6 | `EXCEL_WRITE` Excelのセルに書く | `🖊 端末管理台帳.xlsx の F{{ROW+1}} に {{メモ}} を書く` |  |
| 7 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます

**応用・発見のヒント**

- 台帳を共有フォルダに置くと、係のみんなで同じ記録を見られます

**見本CSV（先頭3行）**

| 端末番号 | 学校 | 学年組 | 区分 | メモ |
| --- | --- | --- | --- | --- |
| T-0101 | 見本小学校 | 3年1組 | 修理 | 画面割れ |
| T-0102 | 見本小学校 | 3年1組 | 代替機の貸出 | T-0101 の修理中 |

## 市民病院（事務）

<a id="hosp-appointment-check"></a>

### 予約の一覧を照会して、来院予定の日時と診療科を確かめる（初級）

患者番号で予約システムを照会し、次回の予約日・時刻・診療科を読み取ります。見るだけのロボットです。

- **こんな時に:** 予約の変更や確認の電話の前に、まとめて予約状況を確かめたいとき。
- **対象ウィンドウ:** `予約システム`
- **見本CSV:** `samples/198_hosp-appointment-check.csv`（列: `患者番号`）

**準備**

- 対象ウィンドウ「予約システム」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる
- 診療録（カルテ）・処方・検査の指示など、医療行為にかかわる入力には使わないでください（事務作業向けのテンプレートです）
- 患者さんの情報を扱うので、見本CSV（架空）で動きを確かめてから、病院で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `予約照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「患者番号」に「{{患者番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「予約日」の値を読む → $予約日` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「予約時刻」の値を読む → $予約時刻` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「診療科」の値を読む → $診療科` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「予約の一覧を照会_{{患者番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 患者番号 |
| --- |
| P0000001 |
| P0000002 |

<a id="hosp-referral-reply"></a>

### 紹介状の返書（お返事）が遅れている医療機関の一覧から、催促を下書き（初級）

紹介状を受けた日と返書の期限から、期限が近いのにまだ「済」になっていないものだけ、担当医の秘書あてにお知らせを下書きします。

- **こんな時に:** 地域医療連携室で、紹介状の返書の管理をしているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/199_hosp-referral-reply.csv`（列: `紹介元`・`担当医`・`連絡先メール`・`返書期限`・`状況`）

**準備**

- Outlook が使える PC で使う
- 日付は 2026/10/20 の形で書く
- 診療録（カルテ）・処方・検査の指示など、医療行為にかかわる入力には使わないでください（事務作業向けのテンプレートです）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `STR_OP` 文字を加工する | `✂ $締め日 ← {{TODAY}} を日付に A 日を足す（マイナスで引く・2026/10/15 形式になる）` |  |
| 2 | `STR_OP` 文字を加工する | `✂ $締め日 ← {{$締め日}} を置換` |  |
| 3 | `STR_OP` 文字を加工する | `✂ $日付の数 ← {{返書期限}} を置換` |  |
| 4 | `IF_START` もし〜なら | `❓ もし 「{{状況}}」が「済」と等しい なら` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 済み` |  |
| 6 | `ELSE` そうでなければ |  |  |
| 7 | `IF_START` もし〜なら | `❓ もし 「{{$日付の数}}」が「{{$締め日}}」以下 なら` |  |
| 8 | `MAIL` メールを作る・送る | `✉ {{連絡先メール}} へ「【返書のお願い】{{紹介元}} 様への返…」（Outlookの下書きに保存）` |  |
| 9 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 案内を下書き` |  |
| 10 | `ELSE` そうでなければ |  |  |
| 11 | `RECORD` 結果に記録する | `🧾 結果の「結果」に まだ先` |  |
| 12 | `IF_END` もし〜ならここまで |  |  |
| 13 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 何日前から案内するかは、最初の「文字を加工する」の日数（3）で変えます
- 文面は「メールを作る・送る」の件名・本文で変えます

**応用・発見のヒント**

- ⏰ 予定 で毎朝動かすと、案内の出し忘れがなくなります

**見本CSV（先頭3行）**

| 紹介元 | 担当医 | 連絡先メール | 返書期限 | 状況 |
| --- | --- | --- | --- | --- |
| 見本クリニック | 見本医師 | hisho1@example.jp | 2026/10/25 |  |
| 試験医院 | 試験医師 | hisho2@example.jp | 2026/10/25 | 済 |

<a id="hosp-ward-stats"></a>

### 各病棟の日報（Excel）から、在院患者数・入退院数を集める（中級）

病棟ごとの日報のブックを開き、在院患者数・入院数・退院数のセルを読み取って、1つの一覧にします。

- **こんな時に:** 経営会議や月報のために、病棟の数字を集めているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/200_hosp-ward-stats.csv`（列: `病棟`・`ブック`・`シート`）

**準備**

- CSVの「ブック」に、集める Excel ファイルのパスを並べる（見本のパスは架空です）
- 「シート」には、読むシートの名前か番号（1＝1枚目）を書く
- Excel が入っている PC で使う
- 診療録（カルテ）・処方・検査の指示など、医療行為にかかわる入力には使わないでください（事務作業向けのテンプレートです）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C3 を読む → $在院患者数` |  |
| 2 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C4 を読む → $入院数` |  |
| 3 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C5 を読む → $退院数` |  |
| 4 | `RECORD` 結果に記録する | `🧾 結果の「在院患者数」に {{$在院患者数}}` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「入院数」に {{$入院数}}` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「退院数」に {{$退院数}}` |  |

**カスタマイズのポイント**

- 読むセルは「Excelのセルを読む」のセル番地で変えます。増やすときは複製します

**応用・発見のヒント**

- ［↓ 実行結果CSV］に、ブックごとの値が1行ずつ並ぶので、そのまま集計表になります

**見本CSV（先頭3行）**

| 病棟 | ブック | シート |
| --- | --- | --- |
| 3階東 | C:\RPA作業\日報\3東_1015.xlsx | 1 |
| 4階西 | C:\RPA作業\日報\4西_1015.xlsx | 1 |

<a id="hosp-supply-request"></a>

### 物品（消耗品）の請求を、請求台帳にまとめて書く（初級）

各部署から届いた物品の請求（品名・数量・部署・希望日）を、請求台帳のブックに書き込みます。

- **こんな時に:** 用度・物品管理の係で、紙の請求伝票を台帳に転記しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/201_hosp-supply-request.csv`（列: `部署`・`品名`・`数量`・`希望日`）

**準備**

- 台帳ブック C:\RPA作業\物品請求台帳.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく
- 医薬品の発注には使わないでください（決められた手順・システムで行ってください）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_WRITE` Excelのセルに書く | `🖊 物品請求台帳.xlsx の A{{ROW+1}} に {{TODAY}} を書く` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 物品請求台帳.xlsx の B{{ROW+1}} に {{部署}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 物品請求台帳.xlsx の C{{ROW+1}} に {{品名}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 物品請求台帳.xlsx の D{{ROW+1}} に {{数量}} を書く` |  |
| 5 | `EXCEL_WRITE` Excelのセルに書く | `🖊 物品請求台帳.xlsx の E{{ROW+1}} に {{希望日}} を書く` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます

**応用・発見のヒント**

- 台帳を共有フォルダに置くと、係のみんなで同じ記録を見られます

**見本CSV（先頭3行）**

| 部署 | 品名 | 数量 | 希望日 |
| --- | --- | --- | --- |
| 3階東 | 手袋（M） | 10箱 | 2026/10/20 |
| 外来 | コピー用紙 A4 | 5箱 | 2026/10/21 |

<a id="hosp-training-notice"></a>

### 院内研修（感染対策・医療安全など）の案内を、部署ごとに下書き（初級）

研修名・日時・会場・対象を、部署ごとに差し込んで案内メールを下書きします。

- **こんな時に:** 全職員が受ける院内研修の案内を、部署ごとに送っているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/202_hosp-training-notice.csv`（列: `部署`・`宛先`・`研修名`・`日時`・`会場`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `MAIL` メールを作る・送る | `✉ {{宛先}} へ「【院内研修】{{研修名}}（{{日時}}…」（Outlookの下書きに保存）` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- まず自分あてのアドレスで試して、届くメールの見た目を確かめましょう

**見本CSV（先頭3行）**

| 部署 | 宛先 | 研修名 | 日時 | 会場 |
| --- | --- | --- | --- | --- |
| 3階東 | ward3e@example.jp | 感染対策研修 | 2026/11/12 17:30 | 講堂 |
| 外来 | opd@example.jp | 感染対策研修 | 2026/11/12 17:30 | 講堂 |

<a id="hosp-training-attend"></a>

### 院内研修の出席者を、受講記録の台帳に書く（初級）

研修の受講者（職員番号・氏名・部署）を、受講記録のブックに研修名・日付つきで書き込みます。

- **こんな時に:** 研修の出席簿を、職員ごとの受講記録に反映するとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/203_hosp-training-attend.csv`（列: `職員番号`・`氏名`・`部署`・`研修名`・`受講日`）

**準備**

- 台帳ブック C:\RPA作業\研修受講記録.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_WRITE` Excelのセルに書く | `🖊 研修受講記録.xlsx の A{{ROW+1}} に {{受講日}} を書く` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 研修受講記録.xlsx の B{{ROW+1}} に {{研修名}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 研修受講記録.xlsx の C{{ROW+1}} に {{職員番号}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 研修受講記録.xlsx の D{{ROW+1}} に {{氏名}} を書く` |  |
| 5 | `EXCEL_WRITE` Excelのセルに書く | `🖊 研修受講記録.xlsx の E{{ROW+1}} に {{部署}} を書く` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます

**応用・発見のヒント**

- 台帳を共有フォルダに置くと、係のみんなで同じ記録を見られます

**見本CSV（先頭3行）**

| 職員番号 | 氏名 | 部署 | 研修名 | 受講日 |
| --- | --- | --- | --- | --- |
| N0001 | 見本 花子 | 3階東 | 感染対策研修 | 2026/11/12 |
| N0002 | 試験 太郎 | 外来 | 感染対策研修 | 2026/11/12 |

<a id="hosp-survey-sum"></a>

### 患者満足度アンケートの集計表（Excel）から、項目の点数を集める（初級）

部署ごとのアンケート集計表のブックを開き、満足度の平均点や回答数のセルを読み取って、1つの一覧にします。

- **こんな時に:** 年に一度の患者満足度調査の結果を、部署ごとに比べたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/204_hosp-survey-sum.csv`（列: `部署`・`ブック`・`シート`）

**準備**

- CSVの「ブック」に、集める Excel ファイルのパスを並べる（見本のパスは架空です）
- 「シート」には、読むシートの名前か番号（1＝1枚目）を書く
- Excel が入っている PC で使う

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C3 を読む → $回答数` |  |
| 2 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C4 を読む → $総合満足度` |  |
| 3 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C5 を読む → $待ち時間の満足度` |  |
| 4 | `RECORD` 結果に記録する | `🧾 結果の「回答数」に {{$回答数}}` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「総合満足度」に {{$総合満足度}}` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「待ち時間の満足度」に {{$待ち時間の満足度}}` |  |

**カスタマイズのポイント**

- 読むセルは「Excelのセルを読む」のセル番地で変えます。増やすときは複製します

**応用・発見のヒント**

- ［↓ 実行結果CSV］に、ブックごとの値が1行ずつ並ぶので、そのまま集計表になります

**見本CSV（先頭3行）**

| 部署 | ブック | シート |
| --- | --- | --- |
| 外来 | C:\RPA作業\アンケート\外来.xlsx | 集計 |
| 3階東 | C:\RPA作業\アンケート\3東.xlsx | 集計 |

<a id="hosp-reception-entry"></a>

### 健診（人間ドック）の予約申込を、予約システムに入力（中級）

申込書の内容（氏名・生年月日・希望日・コース）を予約システムに入力して登録し、予約番号を読み取ります。

- **こんな時に:** 企業や個人からの健診の申込を、まとめて予約に入れるとき。
- **対象ウィンドウ:** `予約システム`
- **見本CSV:** `samples/205_hosp-reception-entry.csv`（列: `氏名`・`生年月日`・`希望日`・`コース`）

**準備**

- 対象ウィンドウ「予約システム」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる
- 診療録（カルテ）・処方・検査の指示など、医療行為にかかわる入力には使わないでください（事務作業向けのテンプレートです）
- 患者さんの情報を扱うので、見本CSV（架空）で動きを確かめてから、病院で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `健診予約` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「氏名」に「{{氏名}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「生年月日」に「{{生年月日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「希望日」に「{{希望日}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「コース」に「{{コース}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `{{氏名}}（{{生年月日}}）・{{希望日}}・{{コース}} で合っているか、申込書と見比べてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `WAIT` 待機 | `1000` |  |
| 12 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「予約番号」の値を読む → $予約番号` |  |
| 13 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「健診（人間ドック_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 氏名 | 生年月日 | 希望日 | コース |
| --- | --- | --- | --- |
| 見本 太郎 | 1975/04/01 | 2026/11/20 | 日帰りドック |
| 試験 花子 | 1980/06/15 | 2026/11/21 | 基本健診 |

<a id="hosp-checkup-guide"></a>

### 健診の受診案内（予約日・持ち物）を、1人ずつ作る（初級）

予約した人の氏名・予約日・受付時刻・コース・持ち物を、案内文の雛形に差し込んで保存します。

- **こんな時に:** 健診の予約が決まった人に、受診の案内を郵送するとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/206_hosp-checkup-guide.csv`（列: `氏名`・`予約日`・`受付時刻`・`コース`・`持ち物`）

**準備**

- Wordで雛形を作り、差し込む場所に 《氏名》・《予約日》・《受付時刻》・《コース》・《持ち物》 と書いておく
- 雛形を「Wordテンプレート（*.dotx）」形式で C:\RPA作業\雛形\健診案内.dotx に保存する（開くたびに新しい文書になるので、雛形が汚れません）
- 保存先フォルダ C:\RPA作業\健診案内 を作っておく
- 患者さんの情報を扱うので、見本CSV（架空）で動きを確かめてから、病院で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `雛形 C:\RPA作業\雛形\健診案内.dotx を用意してね（差し込む所に 《氏名》・《予約日》・《受付時刻》・《コース》・《持ち物》 と書いておく）` |  |
| 2 | `RUN` アプリ起動 | `"C:\RPA作業\雛形\健診案内.dotx"` |  |
| 3 | `WAIT` 待機 | `5000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 5 | `GROUP_START` グループ | `《氏名》を置換` |  |
| 6 | `KEY` キー送信 | `^h` |  |
| 7 | `WAIT` 待機 | `1000` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `《氏名》` |  |
| 10 | `KEY` キー送信 | `%i` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{氏名}}` |  |
| 13 | `KEY` キー送信 | `%a` |  |
| 14 | `WAIT` 待機 | `1000` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 16 | `KEY` キー送信 | `{ESC}` |  |
| 17 | `WAIT` 待機 | `500` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_START` グループ | `《予約日》を置換` |  |
| 20 | `KEY` キー送信 | `^h` |  |
| 21 | `WAIT` 待機 | `1000` |  |
| 22 | `KEY` キー送信 | `^a` |  |
| 23 | `TEXT` 文字列貼付 | `《予約日》` |  |
| 24 | `KEY` キー送信 | `%i` |  |
| 25 | `KEY` キー送信 | `^a` |  |
| 26 | `TEXT` 文字列貼付 | `{{予約日}}` |  |
| 27 | `KEY` キー送信 | `%a` |  |
| 28 | `WAIT` 待機 | `1000` |  |
| 29 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 30 | `KEY` キー送信 | `{ESC}` |  |
| 31 | `WAIT` 待機 | `500` |  |
| 32 | `GROUP_END` グループ終了 |  |  |
| 33 | `GROUP_START` グループ | `《受付時刻》を置換` |  |
| 34 | `KEY` キー送信 | `^h` |  |
| 35 | `WAIT` 待機 | `1000` |  |
| 36 | `KEY` キー送信 | `^a` |  |
| 37 | `TEXT` 文字列貼付 | `《受付時刻》` |  |
| 38 | `KEY` キー送信 | `%i` |  |
| 39 | `KEY` キー送信 | `^a` |  |
| 40 | `TEXT` 文字列貼付 | `{{受付時刻}}` |  |
| 41 | `KEY` キー送信 | `%a` |  |
| 42 | `WAIT` 待機 | `1000` |  |
| 43 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 44 | `KEY` キー送信 | `{ESC}` |  |
| 45 | `WAIT` 待機 | `500` |  |
| 46 | `GROUP_END` グループ終了 |  |  |
| 47 | `GROUP_START` グループ | `《コース》を置換` |  |
| 48 | `KEY` キー送信 | `^h` |  |
| 49 | `WAIT` 待機 | `1000` |  |
| 50 | `KEY` キー送信 | `^a` |  |
| 51 | `TEXT` 文字列貼付 | `《コース》` |  |
| 52 | `KEY` キー送信 | `%i` |  |
| 53 | `KEY` キー送信 | `^a` |  |
| 54 | `TEXT` 文字列貼付 | `{{コース}}` |  |
| 55 | `KEY` キー送信 | `%a` |  |
| 56 | `WAIT` 待機 | `1000` |  |
| 57 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 58 | `KEY` キー送信 | `{ESC}` |  |
| 59 | `WAIT` 待機 | `500` |  |
| 60 | `GROUP_END` グループ終了 |  |  |
| 61 | `GROUP_START` グループ | `《持ち物》を置換` |  |
| 62 | `KEY` キー送信 | `^h` |  |
| 63 | `WAIT` 待機 | `1000` |  |
| 64 | `KEY` キー送信 | `^a` |  |
| 65 | `TEXT` 文字列貼付 | `《持ち物》` |  |
| 66 | `KEY` キー送信 | `%i` |  |
| 67 | `KEY` キー送信 | `^a` |  |
| 68 | `TEXT` 文字列貼付 | `{{持ち物}}` |  |
| 69 | `KEY` キー送信 | `%a` |  |
| 70 | `WAIT` 待機 | `1000` |  |
| 71 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 72 | `KEY` キー送信 | `{ESC}` |  |
| 73 | `WAIT` 待機 | `500` |  |
| 74 | `GROUP_END` グループ終了 |  |  |
| 75 | `GROUP_START` グループ | `保存して閉じる` |  |
| 76 | `KEY` キー送信 | `{F12}` |  |
| 77 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 78 | `TEXT` 文字列貼付 | `C:\RPA作業\健診案内\{{ROW}}_{{氏名}}.docx` |  |
| 79 | `KEY` キー送信 | `{ENTER}` |  |
| 80 | `WAIT` 待機 | `2000` |  |
| 81 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 82 | `KEY` キー送信 | `^w` |  |
| 83 | `WAIT` 待機 | `1500` |  |
| 84 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 差し込む所を増やすときは「《…》を置換」のグループを複製して、《…》とCSVの列名を変えます
- 保存先とファイル名は「保存して閉じる」の TEXT で変えます

**応用・発見のヒント**

- 「Word の文書をまとめて PDF にする」と組み合わせると、PDF でそろえられます

**見本CSV（先頭3行）**

| 氏名 | 予約日 | 受付時刻 | コース | 持ち物 |
| --- | --- | --- | --- | --- |
| 見本 太郎 | 2026/11/20 | 8:30 | 日帰りドック | 保険証・問診票・検便 |
| 試験 花子 | 2026/11/21 | 9:00 | 基本健診 | 保険証・問診票 |

<a id="hosp-bill-check"></a>

### 会計（医事）システムで、未収金の残高を照会する（初級）

患者番号で医事会計システムを照会し、未収金の残高と最後の入金日を読み取ります。見るだけのロボットです。

- **こんな時に:** 未収金の督促の前に、残高をまとめて確かめたいとき。
- **対象ウィンドウ:** `医事会計`
- **見本CSV:** `samples/207_hosp-bill-check.csv`（列: `患者番号`）

**準備**

- 対象ウィンドウ「医事会計」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる
- 診療録（カルテ）・処方・検査の指示など、医療行為にかかわる入力には使わないでください（事務作業向けのテンプレートです）
- 患者さんの情報を扱うので、見本CSV（架空）で動きを確かめてから、病院で決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `未収金照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「患者番号」に「{{患者番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「未収金残高」の値を読む → $未収金残高` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「最終入金日」の値を読む → $最終入金日` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「会計（医事）シス_{{患者番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 患者番号 |
| --- |
| P0000001 |
| P0000003 |

<a id="hosp-night-duty"></a>

### 当直・日直の担当表を、月の台帳に書く（初級）

日付ごとの当直医・日直の担当者を、担当表のブックに書き込みます。

- **こんな時に:** 医局や事務当直の担当表を、毎月作っているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/208_hosp-night-duty.csv`（列: `日付`・`曜日`・`当直`・`日直`）

**準備**

- 台帳ブック C:\RPA作業\当直表_11月.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_WRITE` Excelのセルに書く | `🖊 当直表_11月.xlsx の A{{ROW+1}} に {{日付}} を書く` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 当直表_11月.xlsx の B{{ROW+1}} に {{曜日}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 当直表_11月.xlsx の C{{ROW+1}} に {{当直}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 当直表_11月.xlsx の D{{ROW+1}} に {{日直}} を書く` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます

**応用・発見のヒント**

- 台帳を共有フォルダに置くと、係のみんなで同じ記録を見られます

**見本CSV（先頭3行）**

| 日付 | 曜日 | 当直 | 日直 |
| --- | --- | --- | --- |
| 2026/11/01 | 日 | 見本医師 | 試験医師 |
| 2026/11/02 | 月 | 練習医師 |  |

<a id="hosp-committee-notice"></a>

### 委員会の開催通知と資料を、委員それぞれにメールで送る（初級）

委員会の名前・日時・会場と、資料（PDF）を添付して、委員ごとにメールの下書きを作ります。

- **こんな時に:** 医療安全・感染対策・薬事などの委員会を毎月開いているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/209_hosp-committee-notice.csv`（列: `委員名`・`メール`・`委員会`・`日時`・`会場`・`資料`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `IF_START` もし〜なら | `❓ もし 「{{資料}}」というファイルがある なら` |  |
| 2 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【開催通知】{{委員会}}（{{日時}}…」（Outlookの下書きに保存）` |  |
| 3 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |
| 4 | `ELSE` そうでなければ |  |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 添付ファイルがない` |  |
| 6 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- まず自分あてのアドレスで試して、届くメールの見た目を確かめましょう

**見本CSV（先頭3行）**

| 委員名 | メール | 委員会 | 日時 | 会場 | 資料 |
| --- | --- | --- | --- | --- | --- |
| 見本 委員 | iin1@example.jp | 医療安全委員会 | 2026/11/09 16:00 | 第2会議室 | C:\RPA作業\委員会\医療安全_11月.pdf |
| 試験 委員 | iin2@example.jp | 医療安全委員会 | 2026/11/09 16:00 | 第2会議室 | C:\RPA作業\委員会\医療安全_11月.pdf |

## 保健センター・健康づくり

<a id="health-vaccine-entry"></a>

### 予防接種の実施報告（医療機関から届いた分）を、健康管理システムに入力（中級）

接種日・ワクチンの種類・回数・医療機関・ロット番号を、対象者ごとに入力して登録します。

- **こんな時に:** 医療機関から届いた予診票の控えを、まとめてシステムに入力するとき。
- **対象ウィンドウ:** `健康管理`
- **見本CSV:** `samples/210_health-vaccine-entry.csv`（列: `宛名番号`・`接種日`・`ワクチン`・`回数`・`医療機関`・`ロット番号`）

**準備**

- 対象ウィンドウ「健康管理」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる
- 住民の健康情報を扱うので、見本CSV（架空）で動きを確かめてから、決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `予防接種実施入力` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「接種日」に「{{接種日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「ワクチン」に「{{ワクチン}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「回数」に「{{回数}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「医療機関」に「{{医療機関}}」を入れる` |  |
| 8 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「ロット番号」に「{{ロット番号}}」を入れる` |  |
| 9 | `CONFIRM` 確認ポイント（人が確認） | `{{宛名番号}}：{{ワクチン}} {{回数}}（{{接種日}}・{{医療機関}}）で合っているか、予診票と見比べてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 10 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 11 | `WAIT` 待機 | `2000` |  |
| 12 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 13 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「予防接種の実施報_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 宛名番号 | 接種日 | ワクチン | 回数 | 医療機関 | ロット番号 |
| --- | --- | --- | --- | --- | --- |
| 1000001 | 2026/10/10 | 四種混合 | 1回目 | 見本小児科 | AB123 |
| 1000002 | 2026/10/11 | MR | 2期 | 試験医院 | CD456 |

<a id="health-checkup-notice"></a>

### 乳幼児健診の個別のご案内を、1人ずつ作る（初級）

お子さんの名前・健診の種類・日時・会場を、案内の雛形に差し込んで保存します。

- **こんな時に:** 1歳6か月児健診・3歳児健診などの案内を、対象の家庭ごとに作るとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/211_health-checkup-notice.csv`（列: `保護者名`・`児童名`・`健診`・`日時`・`会場`）

**準備**

- Wordで雛形を作り、差し込む場所に 《保護者名》・《児童名》・《健診》・《日時》・《会場》 と書いておく
- 雛形を「Wordテンプレート（*.dotx）」形式で C:\RPA作業\雛形\健診のご案内.dotx に保存する（開くたびに新しい文書になるので、雛形が汚れません）
- 保存先フォルダ C:\RPA作業\健診案内 を作っておく
- 住民の健康情報を扱うので、見本CSV（架空）で動きを確かめてから、決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `雛形 C:\RPA作業\雛形\健診のご案内.dotx を用意してね（差し込む所に 《保護者名》・《児童名》・《健診》・《日時》・《会場》 と書いておく）` |  |
| 2 | `RUN` アプリ起動 | `"C:\RPA作業\雛形\健診のご案内.dotx"` |  |
| 3 | `WAIT` 待機 | `5000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 5 | `GROUP_START` グループ | `《保護者名》を置換` |  |
| 6 | `KEY` キー送信 | `^h` |  |
| 7 | `WAIT` 待機 | `1000` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `《保護者名》` |  |
| 10 | `KEY` キー送信 | `%i` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{保護者名}}` |  |
| 13 | `KEY` キー送信 | `%a` |  |
| 14 | `WAIT` 待機 | `1000` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 16 | `KEY` キー送信 | `{ESC}` |  |
| 17 | `WAIT` 待機 | `500` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_START` グループ | `《児童名》を置換` |  |
| 20 | `KEY` キー送信 | `^h` |  |
| 21 | `WAIT` 待機 | `1000` |  |
| 22 | `KEY` キー送信 | `^a` |  |
| 23 | `TEXT` 文字列貼付 | `《児童名》` |  |
| 24 | `KEY` キー送信 | `%i` |  |
| 25 | `KEY` キー送信 | `^a` |  |
| 26 | `TEXT` 文字列貼付 | `{{児童名}}` |  |
| 27 | `KEY` キー送信 | `%a` |  |
| 28 | `WAIT` 待機 | `1000` |  |
| 29 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 30 | `KEY` キー送信 | `{ESC}` |  |
| 31 | `WAIT` 待機 | `500` |  |
| 32 | `GROUP_END` グループ終了 |  |  |
| 33 | `GROUP_START` グループ | `《健診》を置換` |  |
| 34 | `KEY` キー送信 | `^h` |  |
| 35 | `WAIT` 待機 | `1000` |  |
| 36 | `KEY` キー送信 | `^a` |  |
| 37 | `TEXT` 文字列貼付 | `《健診》` |  |
| 38 | `KEY` キー送信 | `%i` |  |
| 39 | `KEY` キー送信 | `^a` |  |
| 40 | `TEXT` 文字列貼付 | `{{健診}}` |  |
| 41 | `KEY` キー送信 | `%a` |  |
| 42 | `WAIT` 待機 | `1000` |  |
| 43 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 44 | `KEY` キー送信 | `{ESC}` |  |
| 45 | `WAIT` 待機 | `500` |  |
| 46 | `GROUP_END` グループ終了 |  |  |
| 47 | `GROUP_START` グループ | `《日時》を置換` |  |
| 48 | `KEY` キー送信 | `^h` |  |
| 49 | `WAIT` 待機 | `1000` |  |
| 50 | `KEY` キー送信 | `^a` |  |
| 51 | `TEXT` 文字列貼付 | `《日時》` |  |
| 52 | `KEY` キー送信 | `%i` |  |
| 53 | `KEY` キー送信 | `^a` |  |
| 54 | `TEXT` 文字列貼付 | `{{日時}}` |  |
| 55 | `KEY` キー送信 | `%a` |  |
| 56 | `WAIT` 待機 | `1000` |  |
| 57 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 58 | `KEY` キー送信 | `{ESC}` |  |
| 59 | `WAIT` 待機 | `500` |  |
| 60 | `GROUP_END` グループ終了 |  |  |
| 61 | `GROUP_START` グループ | `《会場》を置換` |  |
| 62 | `KEY` キー送信 | `^h` |  |
| 63 | `WAIT` 待機 | `1000` |  |
| 64 | `KEY` キー送信 | `^a` |  |
| 65 | `TEXT` 文字列貼付 | `《会場》` |  |
| 66 | `KEY` キー送信 | `%i` |  |
| 67 | `KEY` キー送信 | `^a` |  |
| 68 | `TEXT` 文字列貼付 | `{{会場}}` |  |
| 69 | `KEY` キー送信 | `%a` |  |
| 70 | `WAIT` 待機 | `1000` |  |
| 71 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 72 | `KEY` キー送信 | `{ESC}` |  |
| 73 | `WAIT` 待機 | `500` |  |
| 74 | `GROUP_END` グループ終了 |  |  |
| 75 | `GROUP_START` グループ | `保存して閉じる` |  |
| 76 | `KEY` キー送信 | `{F12}` |  |
| 77 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 78 | `TEXT` 文字列貼付 | `C:\RPA作業\健診案内\{{健診}}_{{児童名}}.docx` |  |
| 79 | `KEY` キー送信 | `{ENTER}` |  |
| 80 | `WAIT` 待機 | `2000` |  |
| 81 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 82 | `KEY` キー送信 | `^w` |  |
| 83 | `WAIT` 待機 | `1500` |  |
| 84 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 差し込む所を増やすときは「《…》を置換」のグループを複製して、《…》とCSVの列名を変えます
- 保存先とファイル名は「保存して閉じる」の TEXT で変えます

**応用・発見のヒント**

- 「Word の文書をまとめて PDF にする」と組み合わせると、PDF でそろえられます

**見本CSV（先頭3行）**

| 保護者名 | 児童名 | 健診 | 日時 | 会場 |
| --- | --- | --- | --- | --- |
| 見本 花子 | みほん たろう | 1歳6か月児健診 | 2026/11/18 13:00 | 保健センター |
| 試験 一郎 | しけん さくら | 3歳児健診 | 2026/11/25 13:00 | 保健センター |

<a id="health-vaccine-history"></a>

### 予防接種の履歴を照会して、まだの接種を確かめる（初級）

宛名番号で健康管理システムを照会し、接種済みの回数と最後の接種日を読み取ります。見るだけのロボットです。

- **こんな時に:** 接種の勧奨（お知らせ）を出す前に、対象者の接種状況をまとめて確かめたいとき。
- **対象ウィンドウ:** `健康管理`
- **見本CSV:** `samples/212_health-vaccine-history.csv`（列: `宛名番号`・`児童名`）

**準備**

- 対象ウィンドウ「健康管理」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる
- 住民の健康情報を扱うので、見本CSV（架空）で動きを確かめてから、決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `予防接種履歴` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「接種済み回数」の値を読む → $接種済み回数` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「最終接種日」の値を読む → $最終接種日` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「予防接種の履歴を_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 宛名番号 | 児童名 |
| --- | --- |
| 1000001 | みほん たろう |
| 1000002 | しけん さくら |

<a id="health-cancer-booking"></a>

### がん検診の申込を、検診の予約枠に入力（中級）

申込者の氏名・宛名番号・検診の種類・希望日を入力して予約し、受付番号を読み取ります。

- **こんな時に:** 電話やはがきで受けたがん検診の申込を、まとめて予約に入れるとき。
- **対象ウィンドウ:** `健康管理`
- **見本CSV:** `samples/213_health-cancer-booking.csv`（列: `宛名番号`・`氏名`・`検診`・`希望日`）

**準備**

- 対象ウィンドウ「健康管理」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる
- 住民の健康情報を扱うので、見本CSV（架空）で動きを確かめてから、決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `検診予約` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「氏名」に「{{氏名}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「検診」に「{{検診}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「希望日」に「{{希望日}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `{{氏名}}：{{検診}}（{{希望日}}）で合っているか確認してね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `WAIT` 待機 | `1000` |  |
| 12 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「受付番号」の値を読む → $受付番号` |  |
| 13 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「がん検診の申込を_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 宛名番号 | 氏名 | 検診 | 希望日 |
| --- | --- | --- | --- |
| 1000003 | 練習 一郎 | 胃がん検診 | 2026/11/06 |
| 1000004 | 見本 花子 | 乳がん検診 | 2026/11/13 |

<a id="health-consult-log"></a>

### 健康相談・電話相談の記録を、相談記録簿に書く（初級）

相談日・相談の方法・内容の分類・対応した保健師・次の対応を、相談記録簿のブックに書き込みます。

- **こんな時に:** 電話相談のメモを、あとで記録簿にまとめているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/214_health-consult-log.csv`（列: `相談日`・`方法`・`分類`・`対応者`・`次の対応`）

**準備**

- 台帳ブック C:\RPA作業\相談記録簿.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく
- 住民の健康情報を扱うので、見本CSV（架空）で動きを確かめてから、決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_WRITE` Excelのセルに書く | `🖊 相談記録簿.xlsx の A{{ROW+1}} に {{相談日}} を書く` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 相談記録簿.xlsx の B{{ROW+1}} に {{方法}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 相談記録簿.xlsx の C{{ROW+1}} に {{分類}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 相談記録簿.xlsx の D{{ROW+1}} に {{対応者}} を書く` |  |
| 5 | `EXCEL_WRITE` Excelのセルに書く | `🖊 相談記録簿.xlsx の E{{ROW+1}} に {{次の対応}} を書く` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます

**応用・発見のヒント**

- 相談者の名前は書かずに分類だけ残すなど、記録簿に書く項目は職場のルールに合わせてね

**見本CSV（先頭3行）**

| 相談日 | 方法 | 分類 | 対応者 | 次の対応 |
| --- | --- | --- | --- | --- |
| 2026/10/14 | 電話 | 育児 | 見本保健師 | 訪問を予定 |
| 2026/10/14 | 来所 | 栄養 | 試験栄養士 | なし |

<a id="health-class-notice"></a>

### 健康教室・講座の参加者へ、前日のお知らせメールを下書き（初級）

講座の名前・日時・会場・持ち物を差し込んで、申込者ごとにお知らせのメールを下書きします。

- **こんな時に:** 料理教室・運動教室・パパママ教室などの参加者へ、前日に連絡しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/215_health-class-notice.csv`（列: `氏名`・`メール`・`講座`・`日時`・`会場`・`持ち物`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【明日です】{{講座}}のご案内」（Outlookの下書きに保存）` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- まず自分あてのアドレスで試して、届くメールの見た目を確かめましょう

**見本CSV（先頭3行）**

| 氏名 | メール | 講座 | 日時 | 会場 | 持ち物 |
| --- | --- | --- | --- | --- | --- |
| 見本 花子 | sanka1@example.jp | 運動教室 | 2026/11/02 10:00 | 保健センター 多目的室 | 運動しやすい服・タオル・飲み物 |
| 試験 一郎 | sanka2@example.jp | 運動教室 | 2026/11/02 10:00 | 保健センター 多目的室 | 運動しやすい服・タオル・飲み物 |

<a id="health-checkup-rate"></a>

### 地区ごとの健診受診者数（Excel）を集めて、受診率の一覧にする（中級）

地区ごとの集計表のブックを開き、対象者数・受診者数・受診率のセルを読み取って、1つの一覧にします。

- **こんな時に:** 特定健診・がん検診の受診率を、地区ごとに比べたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/216_health-checkup-rate.csv`（列: `地区`・`ブック`・`シート`）

**準備**

- CSVの「ブック」に、集める Excel ファイルのパスを並べる（見本のパスは架空です）
- 「シート」には、読むシートの名前か番号（1＝1枚目）を書く
- Excel が入っている PC で使う

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C3 を読む → $対象者数` |  |
| 2 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C4 を読む → $受診者数` |  |
| 3 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C5 を読む → $受診率` |  |
| 4 | `RECORD` 結果に記録する | `🧾 結果の「対象者数」に {{$対象者数}}` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「受診者数」に {{$受診者数}}` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「受診率」に {{$受診率}}` |  |

**カスタマイズのポイント**

- 読むセルは「Excelのセルを読む」のセル番地で変えます。増やすときは複製します

**応用・発見のヒント**

- ［↓ 実行結果CSV］に、ブックごとの値が1行ずつ並ぶので、そのまま集計表になります

**見本CSV（先頭3行）**

| 地区 | ブック | シート |
| --- | --- | --- |
| 中央地区 | C:\RPA作業\受診率\中央.xlsx | 1 |
| 東地区 | C:\RPA作業\受診率\東.xlsx | 1 |

<a id="health-maternal-entry"></a>

### 母子健康手帳の交付記録を、システムに入力（中級）

交付日・妊婦さんの宛名番号・出産予定日・面談した保健師を入力して登録します。

- **こんな時に:** 妊娠届の受付が続いた日に、交付の記録をまとめて入力するとき。
- **対象ウィンドウ:** `健康管理`
- **見本CSV:** `samples/217_health-maternal-entry.csv`（列: `宛名番号`・`交付日`・`出産予定日`・`面談者`）

**準備**

- 対象ウィンドウ「健康管理」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる
- 住民の健康情報を扱うので、見本CSV（架空）で動きを確かめてから、決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `母子手帳交付` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「交付日」に「{{交付日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「出産予定日」に「{{出産予定日}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「面談者」に「{{面談者}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `{{宛名番号}}：交付日 {{交付日}}・出産予定日 {{出産予定日}} で合っているか、妊娠届と見比べてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「母子健康手帳の交_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 宛名番号 | 交付日 | 出産予定日 | 面談者 |
| --- | --- | --- | --- |
| 1000005 | 2026/10/14 | 2027/05/20 | 見本保健師 |
| 1000006 | 2026/10/14 | 2027/06/02 | 試験保健師 |

<a id="health-recall"></a>

### 健診の結果、要精密検査の人で受診の報告がまだの人に、お知らせを下書き（初級）

要精密検査の一覧から、報告の期限が10日以内でまだ「済」になっていない人に、受診をおすすめするメールを下書きします。

- **こんな時に:** 精密検査の受診状況を追いかけて、受診をおすすめしているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/218_health-recall.csv`（列: `氏名`・`メール`・`検診`・`報告期限`・`状況`）

**準備**

- Outlook が使える PC で使う
- 日付は 2026/10/20 の形で書く
- 住民の健康情報を扱うので、見本CSV（架空）で動きを確かめてから、決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `STR_OP` 文字を加工する | `✂ $締め日 ← {{TODAY}} を日付に A 日を足す（マイナスで引く・2026/10/15 形式になる）` |  |
| 2 | `STR_OP` 文字を加工する | `✂ $締め日 ← {{$締め日}} を置換` |  |
| 3 | `STR_OP` 文字を加工する | `✂ $日付の数 ← {{報告期限}} を置換` |  |
| 4 | `IF_START` もし〜なら | `❓ もし 「{{状況}}」が「済」と等しい なら` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 済み` |  |
| 6 | `ELSE` そうでなければ |  |  |
| 7 | `IF_START` もし〜なら | `❓ もし 「{{$日付の数}}」が「{{$締め日}}」以下 なら` |  |
| 8 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【保健センター】精密検査の受診のおすすめ」（Outlookの下書きに保存）` |  |
| 9 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 案内を下書き` |  |
| 10 | `ELSE` そうでなければ |  |  |
| 11 | `RECORD` 結果に記録する | `🧾 結果の「結果」に まだ先` |  |
| 12 | `IF_END` もし〜ならここまで |  |  |
| 13 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 何日前から案内するかは、最初の「文字を加工する」の日数（10）で変えます
- 文面は「メールを作る・送る」の件名・本文で変えます

**応用・発見のヒント**

- ⏰ 予定 で毎朝動かすと、案内の出し忘れがなくなります

**見本CSV（先頭3行）**

| 氏名 | メール | 検診 | 報告期限 | 状況 |
| --- | --- | --- | --- | --- |
| 見本 太郎 | jumin1@example.jp | 大腸がん検診 | 2026/11/30 |  |
| 試験 花子 | jumin2@example.jp | 胃がん検診 | 2026/11/30 | 済 |

<a id="health-visit-folders"></a>

### 訪問記録・相談記録を入れるフォルダを、年度・月・地区ごとに作る（初級）

年度・月・地区の組み合わせで、記録を入れるフォルダを一度に作ります。

- **こんな時に:** 家庭訪問や相談の記録ファイルを、地区ごとに整理したいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/219_health-visit-folders.csv`（列: `年度`・`月`・`地区`）

**準備**

- CSVの値を自分の職場のものに書き換える（見本はすべて架空です）
- 住民の健康情報を扱うので、見本CSV（架空）で動きを確かめてから、決められた端末とフォルダで使ってね

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `フォルダは C:\RPA作業\訪問記録\{{年度}}\{{月}}\{{地区}} の形で作るよ。途中のフォルダもまとめて作るよ` |  |
| 2 | `RUN` アプリ起動 | `cmd /c if not exist "C:\RPA作業\訪問記録\{{年度}}\{{月}}\{{地区}}" mkdir "C:\RPA作業\訪問記録\{{年度}}\{{月}}\{{地区}}"` |  |
| 3 | `WAIT` 待機 | `500` |  |
| 4 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 作った（あれば何もしない）` |  |

**カスタマイズのポイント**

- フォルダの場所と形は RUN の C:\RPA作業\訪問記録\{{年度}}\{{月}}\{{地区}} の部分で変えます

**応用・発見のヒント**

- 年度はじめに1回動かすだけで、1年分のフォルダがそろいます

**見本CSV（先頭3行）**

| 年度 | 月 | 地区 |
| --- | --- | --- |
| 令和8年度 | 10月 | 中央地区 |
| 令和8年度 | 10月 | 東地区 |
| 令和8年度 | 11月 | 中央地区 |

## 上下水道

<a id="water-open-entry"></a>

### 水道の使用開始（開栓）の申込を、料金システムに入力（中級）

申込日・お客さま番号・使用者の氏名・開始日・連絡先を入力して登録します。

- **こんな時に:** 引っ越しの時期に、開栓の申込が電話やWebでたくさん届いたとき。
- **対象ウィンドウ:** `料金システム`
- **見本CSV:** `samples/230_water-open-entry.csv`（列: `お客さま番号`・`申込日`・`使用者`・`開始日`・`連絡先`）

**準備**

- 対象ウィンドウ「料金システム」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `使用開始受付` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「お客さま番号」に「{{お客さま番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「申込日」に「{{申込日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「使用者」に「{{使用者}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「開始日」に「{{開始日}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「連絡先」に「{{連絡先}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `{{お客さま番号}}：{{使用者}} さん・開始日 {{開始日}} で合っているか確認してね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「水道の使用開始（_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| お客さま番号 | 申込日 | 使用者 | 開始日 | 連絡先 |
| --- | --- | --- | --- | --- |
| W00010001 | 2026/03/20 | 見本 太郎 | 2026/03/28 | 000-0000-0001 |
| W00010002 | 2026/03/20 | 試験 花子 | 2026/04/01 | 000-0000-0002 |

<a id="water-close-entry"></a>

### 水道の使用中止（閉栓）の申込を、料金システムに入力（中級）

お客さま番号・中止日・精算の方法・転居先を入力して登録します。

- **こんな時に:** 引っ越しの時期に、閉栓の申込をまとめて入力するとき。
- **対象ウィンドウ:** `料金システム`
- **見本CSV:** `samples/231_water-close-entry.csv`（列: `お客さま番号`・`中止日`・`精算方法`・`転居先`）

**準備**

- 対象ウィンドウ「料金システム」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `使用中止受付` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「お客さま番号」に「{{お客さま番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「中止日」に「{{中止日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「精算方法」に「{{精算方法}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「転居先」に「{{転居先}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `{{お客さま番号}}：中止日 {{中止日}}・精算 {{精算方法}} で合っているか確認してね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「水道の使用中止（_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| お客さま番号 | 中止日 | 精算方法 | 転居先 |
| --- | --- | --- | --- |
| W00010003 | 2026/03/31 | 口座 | 見本市西町1-1 |
| W00010004 | 2026/03/31 | 現地精算 | 試験県試験市 |

<a id="water-bill-lookup"></a>

### 水道料金・使用水量を照会して、問い合わせに備える（初級）

お客さま番号で料金システムを照会し、前回の使用水量・請求額・納付状況を読み取ります。見るだけのロボットです。

- **こんな時に:** 「今月の料金が高い」という問い合わせの前に、使用水量の動きをまとめて確かめたいとき。
- **対象ウィンドウ:** `料金システム`
- **見本CSV:** `samples/232_water-bill-lookup.csv`（列: `お客さま番号`）

**準備**

- 対象ウィンドウ「料金システム」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `料金照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「お客さま番号」に「{{お客さま番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「使用水量」の値を読む → $使用水量` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「請求額」の値を読む → $請求額` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「納付状況」の値を読む → $納付状況` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「水道料金・使用水_{{お客さま番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 使用水量が前回より大きく増えている家庭は、漏水の可能性があるのでお知らせできます

**見本CSV（先頭3行）**

| お客さま番号 |
| --- |
| W00010001 |
| W00010002 |

<a id="water-meter-entry"></a>

### 検針の結果（指針）を、手入力が必要な分だけ入力（中級）

検針で読んだ指針（メーターの数字）と検針日を、お客さまごとに入力して登録します。

- **こんな時に:** 検針の端末から取り込めなかった分を、手で入力するとき。
- **対象ウィンドウ:** `料金システム`
- **見本CSV:** `samples/233_water-meter-entry.csv`（列: `お客さま番号`・`検針日`・`指針`）

**準備**

- 対象ウィンドウ「料金システム」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `指針入力` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「お客さま番号」に「{{お客さま番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「検針日」に「{{検針日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「指針」に「{{指針}}」を入れる` |  |
| 6 | `CONFIRM` 確認ポイント（人が確認） | `{{お客さま番号}}：指針 {{指針}}（{{検針日}}）で合っているか、検針票と見比べてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 7 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 8 | `WAIT` 待機 | `2000` |  |
| 9 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 10 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「検針の結果（指針_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| お客さま番号 | 検針日 | 指針 |
| --- | --- | --- |
| W00010005 | 2026/10/10 | 1234 |
| W00010006 | 2026/10/10 | 0567 |

<a id="water-leak-log"></a>

### 漏水の通報・修繕の記録を、修繕台帳に書く（初級）

通報日・場所・状況・対応した業者・修繕日を、漏水修繕の台帳に書き込みます。

- **こんな時に:** 道路や宅地内の漏水の通報と修繕を、台帳で管理しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/234_water-leak-log.csv`（列: `通報日`・`場所`・`状況`・`業者`・`修繕日`）

**準備**

- 台帳ブック C:\RPA作業\漏水修繕台帳.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_WRITE` Excelのセルに書く | `🖊 漏水修繕台帳.xlsx の A{{ROW+1}} に {{通報日}} を書く` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 漏水修繕台帳.xlsx の B{{ROW+1}} に {{場所}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 漏水修繕台帳.xlsx の C{{ROW+1}} に {{状況}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 漏水修繕台帳.xlsx の D{{ROW+1}} に {{業者}} を書く` |  |
| 5 | `EXCEL_WRITE` Excelのセルに書く | `🖊 漏水修繕台帳.xlsx の E{{ROW+1}} に {{修繕日}} を書く` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます

**応用・発見のヒント**

- 台帳を共有フォルダに置くと、係のみんなで同じ記録を見られます

**見本CSV（先頭3行）**

| 通報日 | 場所 | 状況 | 業者 | 修繕日 |
| --- | --- | --- | --- | --- |
| 2026/10/12 | 見本市中央2丁目 交差点付近 | 道路の水たまり | 見本設備 | 2026/10/12 |
| 2026/10/13 | 見本市東町5丁目 | メーター付近の漏水 | 試験工業 | 2026/10/14 |

<a id="water-work-lookup"></a>

### 給水装置工事の申請状況を照会する（初級）

申請番号で工事の受付システムを照会し、審査の状況と竣工検査の予定日を読み取ります。見るだけのロボットです。

- **こんな時に:** 指定工事店からの問い合わせに、まとめて答えたいとき。
- **対象ウィンドウ:** `工事受付`
- **見本CSV:** `samples/235_water-work-lookup.csv`（列: `申請番号`・`工事店`）

**準備**

- 対象ウィンドウ「工事受付」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `工事申請照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「申請番号」に「{{申請番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「審査状況」の値を読む → $審査状況` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「竣工検査予定日」の値を読む → $竣工検査予定日` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「給水装置工事の申_{{申請番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 申請番号 | 工事店 |
| --- | --- |
| K-2026-0101 | 見本設備 |
| K-2026-0102 | 試験工業 |

<a id="water-leak-notice"></a>

### 漏水の可能性のお知らせを、使用水量が増えた家庭ごとに作る（初級）

お客さまの名前・住所・前回と今回の使用水量を、お知らせの雛形に差し込んで保存します。

- **こんな時に:** 使用水量が急に増えた家庭へ、漏水の点検をおすすめするとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/236_water-leak-notice.csv`（列: `使用者`・`住所`・`前回水量`・`今回水量`）

**準備**

- Wordで雛形を作り、差し込む場所に 《使用者》・《住所》・《前回水量》・《今回水量》 と書いておく
- 雛形を「Wordテンプレート（*.dotx）」形式で C:\RPA作業\雛形\漏水のお知らせ.dotx に保存する（開くたびに新しい文書になるので、雛形が汚れません）
- 保存先フォルダ C:\RPA作業\お知らせ を作っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `雛形 C:\RPA作業\雛形\漏水のお知らせ.dotx を用意してね（差し込む所に 《使用者》・《住所》・《前回水量》・《今回水量》 と書いておく）` |  |
| 2 | `RUN` アプリ起動 | `"C:\RPA作業\雛形\漏水のお知らせ.dotx"` |  |
| 3 | `WAIT` 待機 | `5000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 5 | `GROUP_START` グループ | `《使用者》を置換` |  |
| 6 | `KEY` キー送信 | `^h` |  |
| 7 | `WAIT` 待機 | `1000` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `《使用者》` |  |
| 10 | `KEY` キー送信 | `%i` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{使用者}}` |  |
| 13 | `KEY` キー送信 | `%a` |  |
| 14 | `WAIT` 待機 | `1000` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 16 | `KEY` キー送信 | `{ESC}` |  |
| 17 | `WAIT` 待機 | `500` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_START` グループ | `《住所》を置換` |  |
| 20 | `KEY` キー送信 | `^h` |  |
| 21 | `WAIT` 待機 | `1000` |  |
| 22 | `KEY` キー送信 | `^a` |  |
| 23 | `TEXT` 文字列貼付 | `《住所》` |  |
| 24 | `KEY` キー送信 | `%i` |  |
| 25 | `KEY` キー送信 | `^a` |  |
| 26 | `TEXT` 文字列貼付 | `{{住所}}` |  |
| 27 | `KEY` キー送信 | `%a` |  |
| 28 | `WAIT` 待機 | `1000` |  |
| 29 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 30 | `KEY` キー送信 | `{ESC}` |  |
| 31 | `WAIT` 待機 | `500` |  |
| 32 | `GROUP_END` グループ終了 |  |  |
| 33 | `GROUP_START` グループ | `《前回水量》を置換` |  |
| 34 | `KEY` キー送信 | `^h` |  |
| 35 | `WAIT` 待機 | `1000` |  |
| 36 | `KEY` キー送信 | `^a` |  |
| 37 | `TEXT` 文字列貼付 | `《前回水量》` |  |
| 38 | `KEY` キー送信 | `%i` |  |
| 39 | `KEY` キー送信 | `^a` |  |
| 40 | `TEXT` 文字列貼付 | `{{前回水量}}` |  |
| 41 | `KEY` キー送信 | `%a` |  |
| 42 | `WAIT` 待機 | `1000` |  |
| 43 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 44 | `KEY` キー送信 | `{ESC}` |  |
| 45 | `WAIT` 待機 | `500` |  |
| 46 | `GROUP_END` グループ終了 |  |  |
| 47 | `GROUP_START` グループ | `《今回水量》を置換` |  |
| 48 | `KEY` キー送信 | `^h` |  |
| 49 | `WAIT` 待機 | `1000` |  |
| 50 | `KEY` キー送信 | `^a` |  |
| 51 | `TEXT` 文字列貼付 | `《今回水量》` |  |
| 52 | `KEY` キー送信 | `%i` |  |
| 53 | `KEY` キー送信 | `^a` |  |
| 54 | `TEXT` 文字列貼付 | `{{今回水量}}` |  |
| 55 | `KEY` キー送信 | `%a` |  |
| 56 | `WAIT` 待機 | `1000` |  |
| 57 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 58 | `KEY` キー送信 | `{ESC}` |  |
| 59 | `WAIT` 待機 | `500` |  |
| 60 | `GROUP_END` グループ終了 |  |  |
| 61 | `GROUP_START` グループ | `保存して閉じる` |  |
| 62 | `KEY` キー送信 | `{F12}` |  |
| 63 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 64 | `TEXT` 文字列貼付 | `C:\RPA作業\お知らせ\漏水_{{使用者}}.docx` |  |
| 65 | `KEY` キー送信 | `{ENTER}` |  |
| 66 | `WAIT` 待機 | `2000` |  |
| 67 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 68 | `KEY` キー送信 | `^w` |  |
| 69 | `WAIT` 待機 | `1500` |  |
| 70 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 差し込む所を増やすときは「《…》を置換」のグループを複製して、《…》とCSVの列名を変えます
- 保存先とファイル名は「保存して閉じる」の TEXT で変えます

**応用・発見のヒント**

- 「Word の文書をまとめて PDF にする」と組み合わせると、PDF でそろえられます

**見本CSV（先頭3行）**

| 使用者 | 住所 | 前回水量 | 今回水量 |
| --- | --- | --- | --- |
| 見本 太郎 | 見本市中央1-2-3 | 18 | 45 |
| 試験 花子 | 見本市東町4-5-6 | 20 | 52 |

<a id="water-suspension-notice"></a>

### 断水・工事のお知らせを、地区の自治会長にメールで下書き（初級）

工事の場所・日時・断水の時間を差し込んで、地区ごとの自治会長あてにお知らせのメールを下書きします。

- **こんな時に:** 配水管の工事で断水するときに、地区へ連絡しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/237_water-suspension-notice.csv`（列: `地区`・`自治会長`・`メール`・`工事日`・`断水時間`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【お知らせ】{{地区}}の断水（{{工事…」（Outlookの下書きに保存）` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- まず自分あてのアドレスで試して、届くメールの見た目を確かめましょう

**見本CSV（先頭3行）**

| 地区 | 自治会長 | メール | 工事日 | 断水時間 |
| --- | --- | --- | --- | --- |
| 中央2丁目 | 見本 一郎 | jichikai1@example.jp | 2026/11/10 | 9:00〜15:00 |
| 東町5丁目 | 試験 次郎 | jichikai2@example.jp | 2026/11/11 | 9:00〜12:00 |

## 図書館・公民館・施設

<a id="facility-booking-entry"></a>

### 公共施設の利用申込を、施設予約システムに入力（中級）

施設・部屋・利用日・時間・団体名・人数を入力して予約し、予約番号を読み取ります。

- **こんな時に:** 窓口や電話で受けた施設の利用申込を、まとめて予約に入れるとき。
- **対象ウィンドウ:** `施設予約`
- **見本CSV:** `samples/238_facility-booking-entry.csv`（列: `施設`・`部屋`・`利用日`・`時間`・`団体名`・`人数`）

**準備**

- 対象ウィンドウ「施設予約」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `利用申込` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「施設」に「{{施設}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「部屋」に「{{部屋}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「利用日」に「{{利用日}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「時間」に「{{時間}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「団体名」に「{{団体名}}」を入れる` |  |
| 8 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「人数」に「{{人数}}」を入れる` |  |
| 9 | `CONFIRM` 確認ポイント（人が確認） | `{{施設}} {{部屋}}：{{利用日}} {{時間}}（{{団体名}}）で合っているか、申込書と見比べてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 10 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 11 | `WAIT` 待機 | `2000` |  |
| 12 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 13 | `WAIT` 待機 | `1000` |  |
| 14 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「予約番号」の値を読む → $予約番号` |  |
| 15 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「公共施設の利用申_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 施設 | 部屋 | 利用日 | 時間 | 団体名 | 人数 |
| --- | --- | --- | --- | --- | --- |
| 中央公民館 | 講座室1 | 2026/11/08 | 13:00-16:00 | 見本サークル | 15 |
| 市民センター | 和室 | 2026/11/09 | 9:00-12:00 | 試験の会 | 8 |

<a id="library-overdue-mail"></a>

### 返却期限を過ぎた本の利用者へ、お知らせメールを下書き（初級）

延滞の一覧から、利用者ごとに本のタイトルと返却期限を差し込んで、お知らせのメールを下書きします。

- **こんな時に:** 図書館で、延滞している利用者へ連絡しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/239_library-overdue-mail.csv`（列: `利用者名`・`メール`・`書名`・`返却期限`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【図書館】返却のお願い」（Outlookの下書きに保存）` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- まず自分あてのアドレスで試して、届くメールの見た目を確かめましょう

**見本CSV（先頭3行）**

| 利用者名 | メール | 書名 | 返却期限 |
| --- | --- | --- | --- |
| 見本 太郎 | riyo1@example.jp | みほんのほん | 2026/10/10 |
| 試験 花子 | riyo2@example.jp | しけんの図鑑 | 2026/10/12 |

<a id="library-book-lookup"></a>

### リクエストされた本の所蔵と貸出状況を照会する（初級）

ISBN（または書名）で図書館システムを照会し、所蔵の有無と貸出の状況・予約の人数を読み取ります。見るだけのロボットです。

- **こんな時に:** 購入の希望（リクエスト）を受けたとき、所蔵があるかまとめて確かめたいとき。
- **対象ウィンドウ:** `図書館システム`
- **見本CSV:** `samples/240_library-book-lookup.csv`（列: `ISBN`・`書名`）

**準備**

- 対象ウィンドウ「図書館システム」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `資料検索` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「ISBN」に「{{ISBN}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「所蔵」の値を読む → $所蔵` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「貸出状況」の値を読む → $貸出状況` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「予約人数」の値を読む → $予約人数` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「リクエストされた_{{ISBN}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| ISBN | 書名 |
| --- | --- |
| 9780000000001 | みほんのほん |
| 9780000000002 | しけんの図鑑 |

<a id="community-course-entry"></a>

### 公民館講座の申込を、受講者名簿に書く（初級）

申込者の氏名・講座名・連絡先・申込日を、講座ごとの受講者名簿に書き込みます。

- **こんな時に:** 講座の申込を電話や窓口で受けて、名簿にまとめているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/241_community-course-entry.csv`（列: `講座`・`氏名`・`連絡先`）

**準備**

- 台帳ブック C:\RPA作業\講座受講者名簿.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_WRITE` Excelのセルに書く | `🖊 講座受講者名簿.xlsx の A{{ROW+1}} に {{TODAY}} を書く` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 講座受講者名簿.xlsx の B{{ROW+1}} に {{講座}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 講座受講者名簿.xlsx の C{{ROW+1}} に {{氏名}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 講座受講者名簿.xlsx の D{{ROW+1}} に {{連絡先}} を書く` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます

**応用・発見のヒント**

- 定員を超えたら、「もし〜なら」で行数を数えて「キャンセル待ち」と記録することもできます

**見本CSV（先頭3行）**

| 講座 | 氏名 | 連絡先 |
| --- | --- | --- |
| はじめての書道 | 見本 太郎 | 000-0000-0001 |
| はじめての書道 | 試験 花子 | 000-0000-0002 |
| スマホ教室 | 練習 一郎 | 000-0000-0003 |

<a id="facility-usage-sum"></a>

### 各施設の月の利用実績（Excel）を集めて、一覧にする（初級）

施設ごとの利用実績のブックを開き、利用件数・利用人数・稼働率のセルを読み取って、1つの一覧にします。

- **こんな時に:** 指定管理者から届いた月報の数字を、まとめて比べたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/242_facility-usage-sum.csv`（列: `施設`・`ブック`・`シート`）

**準備**

- CSVの「ブック」に、集める Excel ファイルのパスを並べる（見本のパスは架空です）
- 「シート」には、読むシートの名前か番号（1＝1枚目）を書く
- Excel が入っている PC で使う

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C3 を読む → $利用件数` |  |
| 2 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C4 を読む → $利用人数` |  |
| 3 | `EXCEL_READ` Excelのセルを読む | `📗 {{ブック}} の C5 を読む → $稼働率` |  |
| 4 | `RECORD` 結果に記録する | `🧾 結果の「利用件数」に {{$利用件数}}` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「利用人数」に {{$利用人数}}` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「稼働率」に {{$稼働率}}` |  |

**カスタマイズのポイント**

- 読むセルは「Excelのセルを読む」のセル番地で変えます。増やすときは複製します

**応用・発見のヒント**

- ［↓ 実行結果CSV］に、ブックごとの値が1行ずつ並ぶので、そのまま集計表になります

**見本CSV（先頭3行）**

| 施設 | ブック | シート |
| --- | --- | --- |
| 中央公民館 | C:\RPA作業\月報\中央公民館_10月.xlsx | 1 |
| 市民センター | C:\RPA作業\月報\市民センター_10月.xlsx | 1 |

<a id="facility-booking-confirm"></a>

### 施設の利用が近い団体へ、前日の確認メールを下書き（初級）

予約の一覧から、団体ごとに部屋・日時・鍵の受け取り方を差し込んで、確認のメールを下書きします。

- **こんな時に:** 利用の前日に、予約した団体へ確認の連絡をしているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/243_facility-booking-confirm.csv`（列: `団体名`・`メール`・`施設`・`部屋`・`利用日`・`時間`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【ご利用の確認】{{施設}} {{部屋}…」（Outlookの下書きに保存）` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- まず自分あてのアドレスで試して、届くメールの見た目を確かめましょう

**見本CSV（先頭3行）**

| 団体名 | メール | 施設 | 部屋 | 利用日 | 時間 |
| --- | --- | --- | --- | --- | --- |
| 見本サークル | dantai1@example.jp | 中央公民館 | 講座室1 | 2026/11/08 | 13:00-16:00 |
| 試験の会 | dantai2@example.jp | 市民センター | 和室 | 2026/11/09 | 9:00-12:00 |

<a id="facility-lost-found"></a>

### 施設の忘れ物・落とし物を、記録簿に書く（初級）

見つけた日・場所・品物・保管場所を、忘れ物の記録簿に書き込みます。

- **こんな時に:** 公民館・図書館・体育館などで、忘れ物の問い合わせに答えられるようにしたいとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/244_facility-lost-found.csv`（列: `見つけた日`・`場所`・`品物`・`保管場所`）

**準備**

- 台帳ブック C:\RPA作業\忘れ物記録簿.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_WRITE` Excelのセルに書く | `🖊 忘れ物記録簿.xlsx の A{{ROW+1}} に {{見つけた日}} を書く` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 忘れ物記録簿.xlsx の B{{ROW+1}} に {{場所}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 忘れ物記録簿.xlsx の C{{ROW+1}} に {{品物}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 忘れ物記録簿.xlsx の D{{ROW+1}} に {{保管場所}} を書く` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます

**応用・発見のヒント**

- 台帳を共有フォルダに置くと、係のみんなで同じ記録を見られます

**見本CSV（先頭3行）**

| 見つけた日 | 場所 | 品物 | 保管場所 |
| --- | --- | --- | --- |
| 2026/10/14 | 講座室1 | 黒い傘 | 受付の棚 |
| 2026/10/14 | 和室 | ハンカチ（青） | 受付の引き出し |

<a id="facility-permit"></a>

### 施設の使用許可書を、申込ごとに作る（初級）

団体名・施設・部屋・利用日時・使用料を、使用許可書の雛形に差し込んで保存します。

- **こんな時に:** 施設の使用許可書を、申込ごとに1枚ずつ作っているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/245_facility-permit.csv`（列: `団体名`・`施設`・`部屋`・`利用日時`・`使用料`）

**準備**

- Wordで雛形を作り、差し込む場所に 《団体名》・《施設》・《部屋》・《利用日時》・《使用料》 と書いておく
- 雛形を「Wordテンプレート（*.dotx）」形式で C:\RPA作業\雛形\使用許可書.dotx に保存する（開くたびに新しい文書になるので、雛形が汚れません）
- 保存先フォルダ C:\RPA作業\許可書 を作っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `雛形 C:\RPA作業\雛形\使用許可書.dotx を用意してね（差し込む所に 《団体名》・《施設》・《部屋》・《利用日時》・《使用料》 と書いておく）` |  |
| 2 | `RUN` アプリ起動 | `"C:\RPA作業\雛形\使用許可書.dotx"` |  |
| 3 | `WAIT` 待機 | `5000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 5 | `GROUP_START` グループ | `《団体名》を置換` |  |
| 6 | `KEY` キー送信 | `^h` |  |
| 7 | `WAIT` 待機 | `1000` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `《団体名》` |  |
| 10 | `KEY` キー送信 | `%i` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{団体名}}` |  |
| 13 | `KEY` キー送信 | `%a` |  |
| 14 | `WAIT` 待機 | `1000` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 16 | `KEY` キー送信 | `{ESC}` |  |
| 17 | `WAIT` 待機 | `500` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_START` グループ | `《施設》を置換` |  |
| 20 | `KEY` キー送信 | `^h` |  |
| 21 | `WAIT` 待機 | `1000` |  |
| 22 | `KEY` キー送信 | `^a` |  |
| 23 | `TEXT` 文字列貼付 | `《施設》` |  |
| 24 | `KEY` キー送信 | `%i` |  |
| 25 | `KEY` キー送信 | `^a` |  |
| 26 | `TEXT` 文字列貼付 | `{{施設}}` |  |
| 27 | `KEY` キー送信 | `%a` |  |
| 28 | `WAIT` 待機 | `1000` |  |
| 29 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 30 | `KEY` キー送信 | `{ESC}` |  |
| 31 | `WAIT` 待機 | `500` |  |
| 32 | `GROUP_END` グループ終了 |  |  |
| 33 | `GROUP_START` グループ | `《部屋》を置換` |  |
| 34 | `KEY` キー送信 | `^h` |  |
| 35 | `WAIT` 待機 | `1000` |  |
| 36 | `KEY` キー送信 | `^a` |  |
| 37 | `TEXT` 文字列貼付 | `《部屋》` |  |
| 38 | `KEY` キー送信 | `%i` |  |
| 39 | `KEY` キー送信 | `^a` |  |
| 40 | `TEXT` 文字列貼付 | `{{部屋}}` |  |
| 41 | `KEY` キー送信 | `%a` |  |
| 42 | `WAIT` 待機 | `1000` |  |
| 43 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 44 | `KEY` キー送信 | `{ESC}` |  |
| 45 | `WAIT` 待機 | `500` |  |
| 46 | `GROUP_END` グループ終了 |  |  |
| 47 | `GROUP_START` グループ | `《利用日時》を置換` |  |
| 48 | `KEY` キー送信 | `^h` |  |
| 49 | `WAIT` 待機 | `1000` |  |
| 50 | `KEY` キー送信 | `^a` |  |
| 51 | `TEXT` 文字列貼付 | `《利用日時》` |  |
| 52 | `KEY` キー送信 | `%i` |  |
| 53 | `KEY` キー送信 | `^a` |  |
| 54 | `TEXT` 文字列貼付 | `{{利用日時}}` |  |
| 55 | `KEY` キー送信 | `%a` |  |
| 56 | `WAIT` 待機 | `1000` |  |
| 57 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 58 | `KEY` キー送信 | `{ESC}` |  |
| 59 | `WAIT` 待機 | `500` |  |
| 60 | `GROUP_END` グループ終了 |  |  |
| 61 | `GROUP_START` グループ | `《使用料》を置換` |  |
| 62 | `KEY` キー送信 | `^h` |  |
| 63 | `WAIT` 待機 | `1000` |  |
| 64 | `KEY` キー送信 | `^a` |  |
| 65 | `TEXT` 文字列貼付 | `《使用料》` |  |
| 66 | `KEY` キー送信 | `%i` |  |
| 67 | `KEY` キー送信 | `^a` |  |
| 68 | `TEXT` 文字列貼付 | `{{使用料}}` |  |
| 69 | `KEY` キー送信 | `%a` |  |
| 70 | `WAIT` 待機 | `1000` |  |
| 71 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 72 | `KEY` キー送信 | `{ESC}` |  |
| 73 | `WAIT` 待機 | `500` |  |
| 74 | `GROUP_END` グループ終了 |  |  |
| 75 | `GROUP_START` グループ | `保存して閉じる` |  |
| 76 | `KEY` キー送信 | `{F12}` |  |
| 77 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 78 | `TEXT` 文字列貼付 | `C:\RPA作業\許可書\{{ROW}}_{{団体名}}.docx` |  |
| 79 | `KEY` キー送信 | `{ENTER}` |  |
| 80 | `WAIT` 待機 | `2000` |  |
| 81 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 82 | `KEY` キー送信 | `^w` |  |
| 83 | `WAIT` 待機 | `1500` |  |
| 84 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 差し込む所を増やすときは「《…》を置換」のグループを複製して、《…》とCSVの列名を変えます
- 保存先とファイル名は「保存して閉じる」の TEXT で変えます

**応用・発見のヒント**

- 「Word の文書をまとめて PDF にする」と組み合わせると、PDF でそろえられます

**見本CSV（先頭3行）**

| 団体名 | 施設 | 部屋 | 利用日時 | 使用料 |
| --- | --- | --- | --- | --- |
| 見本サークル | 中央公民館 | 講座室1 | 2026/11/08 13:00-16:00 | 1,200円 |
| 試験の会 | 市民センター | 和室 | 2026/11/09 9:00-12:00 | 900円 |

## 文書起案システム

<a id="kian-draft"></a>

### 起案文書を一括作成して一時保存（確認つき）（中級）

文書起案システムの新規起案画面で、件名・本文・文書分類などを入力し、人が確認してから「一時保存」します。起案（決裁に回す）ボタンは押しません。

- **こんな時に:** 定例の通知・照会文書を何件もまとめて起案するとき。最後の起案ボタンは人が押すので安心です。
- **対象ウィンドウ:** `文書管理`
- **見本CSV:** `samples/10_kian.csv`（列: `件名`・`本文`・`文書分類`・`保存期間`）

**準備**

- 対象ウィンドウをシステムの画面タイトルに合わせる（🔍一覧 で選べます）
- 「新規起案」「一時保存」ボタンの表示名を、自分のシステムの表記に合わせる
- 件名欄から TAB で本文・分類…と移動できるか、手で確認しておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `対象ウィンドウ名とボタン名（新規起案・一時保存）を自分のシステムに合わせてね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `新規起案` |  |
| 3 | `WAIT` 待機 | `3000` |  |
| 4 | `GROUP_START` グループ | `件名欄にカーソルを置く` |  |
| 5 | `CLICK_POS` 座標でクリック | `座標(400, 250)をクリック` | 無効（調整してから有効化） |
| 6 | `CONFIRM` 確認ポイント（人が確認） | `件名の入力欄をクリックしてから［▶ 続行］を押してね。⏎（件名：{{件名}}）` |  |
| 7 | `GROUP_END` グループ終了 |  |  |
| 8 | `GROUP_START` グループ | `入力` |  |
| 9 | `KEY` キー送信 | `^a` |  |
| 10 | `TEXT` 文字列貼付 | `{{件名}}` |  |
| 11 | `KEY` キー送信 | `{TAB}` |  |
| 12 | `TEXT` 文字列貼付 | `{{本文}}` |  |
| 13 | `KEY` キー送信 | `{TAB}` |  |
| 14 | `TEXT` 文字列貼付 | `{{文書分類}}` |  |
| 15 | `KEY` キー送信 | `{TAB}` |  |
| 16 | `TEXT` 文字列貼付 | `{{保存期間}}` |  |
| 17 | `GROUP_END` グループ終了 |  |  |
| 18 | `CONFIRM` 確認ポイント（人が確認） | `入力内容を確認してね。OKなら［▶ 続行］で「一時保存」するよ。⏎件名：{{件名}}` |  |
| 19 | `CLICK_NAME` 名前でクリック | `一時保存` |  |
| 20 | `WAIT` 待機 | `2000` |  |
| 21 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 22 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「起案_{{ROW}}_{{件名}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は「件名欄をクリック」の確認ポイント（CONFIRM）で手動クリックします。慣れたら無効化されている CLICK_POS を📍座標取得で合わせて有効化し、CONFIRMを無効化すると完全自動になります（⊘ 無効化 ボタン）
- TABの回数が違う欄は KEY {TAB 2} などに変えます

**応用・発見のヒント**

- 件名に {{WAREKI_YEAR}} や {{ROW}} を入れると、年度や連番つきの件名を自動で作れます

**見本CSV（先頭3行）**

| 件名 | 本文 | 文書分類 | 保存期間 |
| --- | --- | --- | --- |
| 令和8年度 研修会の開催について（通知） | 標記について、下記のとおり開催しますので通知します。⏎⏎記⏎1 日時 令和8年11月10日 午後2時から⏎2 場所 第1会議室 | 通知 | 5年 |
| 令和8年度 施設点検結果の報告について | 標記について、別添のとおり報告します。 | 報告 | 5年 |
| 各課の備品調査について（照会） | 標記について、別紙様式により11月20日までに回答願います。 | 照会 | 1年 |

<a id="kian-evidence"></a>

### 文書番号で検索して決裁状況の画面を保存（初級）

文書番号を1件ずつ検索欄に入れて検索し、結果の画面をPNGで保存します。入力はしない「見るだけ」のロボットなので安心して試せます。

- **こんな時に:** 決裁が終わったかの点検、監査用の画面記録、引き継ぎ資料づくり。
- **対象ウィンドウ:** `文書管理`
- **見本CSV:** `samples/11_doc_numbers.csv`（列: `文書番号`）

**準備**

- 文書検索の画面を開き、文書番号の欄にカーソルを置いておく
- 検索後も文書番号欄にカーソルが残るシステム向けです（残らない場合はCONFIRMかCLICK_POSを足します）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `文書番号の欄にカーソルを置いてから▶実行してね` |  |
| 2 | `KEY` キー送信 | `^a` |  |
| 3 | `TEXT` 文字列貼付 | `{{文書番号}}` |  |
| 4 | `KEY` キー送信 | `{ENTER}` |  |
| 5 | `WAIT` 待機 | `3000` |  |
| 6 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当」が出たらEnterキー→行スキップ` |  |
| 7 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「決裁状況_{{文書番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 検索に時間がかかるときは WAIT を増やします
- 検索ボタンがEnterで押せない場合は KEY {ENTER} を CLICK_NAME「検索」に変えます

**応用・発見のヒント**

- 照会だけのロボットは失敗しても害がないので、RPAの練習台に最適です

**見本CSV（先頭3行）**

| 文書番号 |
| --- |
| 総第1001号 |
| 総第1002号 |
| 福第2001号 |

<a id="kian-search-subject"></a>

### 件名で文書を検索して、文書番号を一覧にする（初級）

件名（の一部）で文書を検索し、見つかった文書の文書番号を読み取って画面を保存します。見るだけのロボットです。

- **こんな時に:** 「去年のあの通知、文書番号は何番だった？」をまとめて調べるとき。例規・前例の確認に。
- **対象ウィンドウ:** `文書管理`
- **見本CSV:** `samples/128_kian_search.csv`（列: `件名`）

**準備**

- 対象ウィンドウ「文書管理」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名は架空の例。自分のシステムの表記に合わせる
- 文書検索の画面を開いておく
- 読み取りグループ「文書番号」を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `件名検索欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `件名の検索欄をクリックしてから［▶ 続行］を押してね（{{件名}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `TEXT` 文字列貼付 | `{{件名}}` |  |
| 7 | `KEY` キー送信 | `{ENTER}` |  |
| 8 | `WAIT` 待機 | `2000` |  |
| 9 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `GROUP_START` グループ | `「文書番号」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 12 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `COPY` コピーして変数へ | `文書番号` |  |
| 15 | `GROUP_END` グループ終了 |  |  |
| 16 | `GROUP_START` グループ | `「起案日」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 17 | `CLICK_POS` 座標でクリック | `座標(600, 280)をクリック` |  |
| 18 | `KEY` キー送信 | `^a` |  |
| 19 | `COPY` コピーして変数へ | `起案日` |  |
| 20 | `GROUP_END` グループ終了 |  |  |
| 21 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「件名検索_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 件名に年度（令和7年度）を入れて検索すると、前年度の同じ文書をまとめて見つけられます

**見本CSV（先頭3行）**

| 件名 |
| --- |
| 研修会の開催について |
| 施設点検結果の報告 |

<a id="kian-attach"></a>

### 一時保存した起案文書に、添付ファイルを付ける（中級）

文書番号で起案文書を開き、［添付］から「開く」画面にファイルのパスを入れて添付し、一時保存します。PDF や Excel の別添をまとめて付けたいときに。

- **こんな時に:** 起案は作ったけれど、別添資料を1件ずつ添付する作業が残っているとき。
- **対象ウィンドウ:** `文書管理`
- **見本CSV:** `samples/129_kian_attach.csv`（列: `文書番号`・`添付ファイル`）

**準備**

- 対象ウィンドウ「文書管理」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名は架空の例。自分のシステムの表記に合わせる
- 文書検索の画面を開いておく
- 添付するファイルの場所を CSV に書く（見本のパスは架空です）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `文書番号欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `文書番号の検索欄をクリックしてから［▶ 続行］を押してね（{{文書番号}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `TEXT` 文字列貼付 | `{{文書番号}}` |  |
| 7 | `KEY` キー送信 | `{ENTER}` |  |
| 8 | `WAIT` 待機 | `2000` |  |
| 9 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `CLICK_NAME` 名前でクリック | `添付` |  |
| 12 | `WAIT_FOR` ウィンドウ出現待ち | `「開く」を最大15秒待つ` |  |
| 13 | `TEXT` 文字列貼付 | `{{添付ファイル}}` |  |
| 14 | `KEY` キー送信 | `{ENTER}` |  |
| 15 | `WAIT` 待機 | `3000` |  |
| 16 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 17 | `CONFIRM` 確認ポイント（人が確認） | `{{文書番号}} に添付できたか確認してね。OKなら［▶ 続行］で一時保存するよ` |  |
| 18 | `CLICK_NAME` 名前でクリック | `一時保存` |  |
| 19 | `WAIT` 待機 | `2000` |  |
| 20 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「添付_{{文書番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- ファイルを選ぶ画面の題名が「開く」でないときは、WAIT_FOR のタイトルを合わせます

**応用・発見のヒント**

- 「Word の文書をまとめて PDF にする」で作った PDF を、そのまま添付できます

**見本CSV（先頭3行）**

| 文書番号 | 添付ファイル |
| --- | --- |
| 総第1001号 | C:\RPA作業\PDF\別添1_開催要項.pdf |
| 総第1002号 | C:\RPA作業\PDF\別添_点検結果.pdf |

<a id="kian-remind"></a>

### 決裁が止まっている文書を見つけて、催促メールを下書きする（上級）

文書番号ごとに決裁状況を照会し、「決裁中」のままなら、いま止まっている人あての催促メールを Outlook の下書きに入れます。送信は人が確かめてから行います。

- **こんな時に:** 起案した文書の決裁がどこで止まっているか、毎週まとめて確かめたいとき。
- **対象ウィンドウ:** `文書管理`
- **見本CSV:** `samples/130_kian_remind.csv`（列: `文書番号`・`件名`・`決裁者のメール`）

**準備**

- 対象ウィンドウ「文書管理」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名は架空の例。自分のシステムの表記に合わせる
- 文書検索の画面を開いておく
- 読み取りグループ「決裁状況」「決裁待ちの人」を📍で合わせて有効化する
- Outlook が使える PC で使う

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `SET_VAR` 変数に値を入れる | `📦 $決裁状況 ← ` |  |
| 2 | `SET_VAR` 変数に値を入れる | `📦 $決裁待ちの人 ← ` |  |
| 3 | `GROUP_START` グループ | `文書番号欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `文書番号の検索欄をクリックしてから［▶ 続行］を押してね（{{文書番号}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `TEXT` 文字列貼付 | `{{文書番号}}` |  |
| 9 | `KEY` キー送信 | `{ENTER}` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 12 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 13 | `GROUP_START` グループ | `「決裁状況」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 14 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 15 | `KEY` キー送信 | `^a` |  |
| 16 | `COPY` コピーして変数へ | `決裁状況` |  |
| 17 | `GROUP_END` グループ終了 |  |  |
| 18 | `GROUP_START` グループ | `「決裁待ちの人」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 19 | `CLICK_POS` 座標でクリック | `座標(600, 280)をクリック` |  |
| 20 | `KEY` キー送信 | `^a` |  |
| 21 | `COPY` コピーして変数へ | `決裁待ちの人` |  |
| 22 | `GROUP_END` グループ終了 |  |  |
| 23 | `IF_START` もし〜なら | `❓ もし 「{{$決裁状況}}」が「決裁中」を含む なら` |  |
| 24 | `MAIL` メールを作る・送る | `✉ {{決裁者のメール}} へ「【ご確認のお願い】{{文書番号}} {{…」（Outlookの下書きに保存）` |  |
| 25 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 催促を下書きした` |  |
| 26 | `ELSE` そうでなければ |  |  |
| 27 | `RECORD` 結果に記録する | `🧾 結果の「結果」に {{$決裁状況}}` |  |
| 28 | `IF_END` もし〜ならここまで |  |  |
| 29 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「決裁状況_{{文書番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 「決裁中」の言葉は、自分のシステムの表示（「回付中」「承認待ち」など）に合わせます

**応用・発見のヒント**

- ⏰ 予定 で毎週月曜の朝に動かすと、催促の下書きが自動でそろいます

**見本CSV（先頭3行）**

| 文書番号 | 件名 | 決裁者のメール |
| --- | --- | --- |
| 総第1001号 | 研修会の開催について | kakaricho@example.jp |
| 総第1002号 | 施設点検結果の報告について | kachou@example.jp |

<a id="kian-status-list"></a>

### 文書番号ごとに、いまの決裁者と決裁状況を一覧にする（初級）

文書番号で検索し、「決裁状況」「現在の決裁者」「起案日」の欄を読んで結果CSVに並べます。

- **こんな時に:** 係で起案した文書がいまどこで止まっているかを、毎週まとめて確かめたいとき。
- **対象ウィンドウ:** `文書管理`
- **見本CSV:** `samples/273_kian_status.csv`（列: `文書番号`）

**準備**

- 対象ウィンドウ「文書管理」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `文書検索` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「文書番号」に「{{文書番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「決裁状況」の値を読む → $決裁状況` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「現在の決裁者」の値を読む → $現在の決裁者` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「起案日」の値を読む → $起案日` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「文書番号ごとに、_{{文書番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 文書番号 |
| --- |
| 試験総第101号 |
| 試験総第102号 |
| 試験総第103号 |

<a id="kian-receive"></a>

### 届いた文書（収受）をまとめて登録して、収受番号を記録する（中級）

郵送やメールで届いた文書の発信者・件名・受付日・担当係を入力し、確認のあと登録して、表示された収受番号を記録します。

- **こんな時に:** 他の機関や事業者から届いた通知・照会を、朝まとめて収受登録するとき。
- **対象ウィンドウ:** `文書管理`
- **見本CSV:** `samples/274_kian_receive.csv`（列: `受付日`・`発信者`・`件名`・`担当係`）

**準備**

- 対象ウィンドウ「文書管理」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `収受登録` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「受付日」に「{{受付日}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「発信者」に「{{発信者}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「件名」に「{{件名}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「担当係」に「{{担当係}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `収受の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `WAIT` 待機 | `1000` |  |
| 12 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「収受番号」の値を読む → $収受番号` |  |
| 13 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「届いた文書（収受_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 受付日 | 発信者 | 件名 | 担当係 |
| --- | --- | --- | --- |
| 2026/10/15 | 見本県 総務部 | 令和8年度 事務調査について（照会） | 庶務係 |
| 2026/10/15 | 試験商事株式会社 | 契約内容変更のお知らせ | 契約係 |

<a id="kian-send"></a>

### 施行（発送）の記録をまとめて登録する（中級）

決裁が終わった文書の文書番号・施行日・送付先・送付方法を入力し、確認のあと施行済みとして登録します。

- **こんな時に:** 決裁後の文書を発送したあと、施行の記録をまとめて付けるとき。
- **対象ウィンドウ:** `文書管理`
- **見本CSV:** `samples/275_kian_send.csv`（列: `文書番号`・`施行日`・`送付先`・`送付方法`）

**準備**

- 対象ウィンドウ「文書管理」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `施行登録` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「文書番号」に「{{文書番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「施行日」に「{{施行日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「送付先」に「{{送付先}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「送付方法」に「{{送付方法}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `施行の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「施行（発送）の記_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 文書番号 | 施行日 | 送付先 | 送付方法 |
| --- | --- | --- | --- |
| 試験総第101号 | 2026/10/16 | 見本県 総務部 | 郵送 |
| 試験総第102号 | 2026/10/16 | 試験町 企画課 | 電子メール |

<a id="kian-hozon"></a>

### 年度末に、完結した文書の保存期間と保存箱をまとめて登録する（中級）

文書番号ごとに保存期間・保存箱番号・保存場所を入力して登録します。

- **こんな時に:** 年度末の文書整理で、完結文書を書庫に移す前に登録するとき。
- **対象ウィンドウ:** `文書管理`
- **見本CSV:** `samples/276_kian_hozon.csv`（列: `文書番号`・`保存期間`・`保存箱番号`・`保存場所`）

**準備**

- 対象ウィンドウ「文書管理」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `文書保存` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「文書番号」に「{{文書番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「保存期間」に「{{保存期間}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「保存箱番号」に「{{保存箱番号}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「保存場所」に「{{保存場所}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `保存の内容を確かめてね⏎OKなら［▶ 続行］で「更新」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `更新` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「年度末に、完結し_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 文書番号 | 保存期間 | 保存箱番号 | 保存場所 |
| --- | --- | --- | --- |
| 試験総第101号 | 5年 | 2026-総-01 | 第2書庫 |
| 試験総第150号 | 10年 | 2026-総-02 | 第2書庫 |

<a id="kian-haiki-check"></a>

### 保存期間が満了する文書を照会して、廃棄してよいかの一覧を作る（中級）

文書番号で照会し、「保存期間満了日」「延長の有無」「歴史公文書の区分」を読んで記録します。

- **こんな時に:** 廃棄の協議の前に、満了する文書の状態をまとめて確かめるとき。
- **対象ウィンドウ:** `文書管理`
- **見本CSV:** `samples/277_kian_haiki.csv`（列: `文書番号`）

**準備**

- 対象ウィンドウ「文書管理」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `文書検索` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「文書番号」に「{{文書番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「保存期間満了日」の値を読む → $満了日` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「延長」の値を読む → $延長` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「歴史公文書」の値を読む → $歴史公文書` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「保存期間が満了す_{{文書番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開いて「歴史公文書」の列で並べ替えると、移管の候補がすぐ分かります

**見本CSV（先頭3行）**

| 文書番号 |
| --- |
| 試験総第21号 |
| 試験総第22号 |

<a id="kian-gian"></a>

### 議案・報告の件名をそろえて、まとめて起案する（一時保存まで）（中級）

件名・本文・文書分類・決裁ルートの区分を入力し、登録はせずに一時保存します。決裁ルートは画面で人が確かめます。

- **こんな時に:** 議会の議案・報告や、定例の補正予算の起案を、毎回同じ形で作るとき。
- **対象ウィンドウ:** `文書管理`
- **見本CSV:** `samples/278_kian_gian.csv`（列: `件名`・`本文`・`文書分類`・`ルート区分`）

**準備**

- 対象ウィンドウ「文書管理」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `起案作成` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「件名」に「{{件名}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「本文」に「{{本文}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「文書分類」に「{{文書分類}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「ルート区分」に「{{ルート区分}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `件名と本文を確かめてね（決裁ルートは自分で選んでから続行）⏎OKなら［▶ 続行］で「一時保存」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `一時保存` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「議案・報告の件名_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 件名 | 本文 | 文書分類 | ルート区分 |
| --- | --- | --- | --- |
| 令和8年度 試験市一般会計補正予算（第3号）について | 標記について、別紙のとおり提出してよろしいか伺います。 | 議会 | 市長決裁 |
| 試験市手数料条例の一部改正について | 標記について、別紙のとおり提出してよろしいか伺います。 | 例規 | 市長決裁 |

## 財務会計システム

<a id="zaimu-voucher"></a>

### 支出伝票の一括入力＋伝票番号の記録（上級）

伝票日付・予算科目・債権者・金額・摘要を入力し、人の確認のあと登録します。エラーが出た行は飛ばして記録し、登録後に表示される伝票番号をコピーして結果CSVに残します。

- **こんな時に:** 毎月の定例支払（委託料・使用料など）の伝票をまとめて起票するとき。
- **対象ウィンドウ:** `財務会計`
- **見本CSV:** `samples/12_shishutsu.csv`（列: `伝票日付`・`予算科目コード`・`債権者コード`・`金額`・`摘要`）

**準備**

- 伝票入力画面を開き、対象ウィンドウをシステムのタイトルに合わせる
- 伝票日付の欄から TAB で各欄に移れる順番を、手で確認しておく
- 伝票番号がどの欄に表示されるかを確認し、無効化されている CLICK_POS の座標を📍で合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `伝票入力画面を開いて、伝票日付の欄にカーソルを置いてから▶実行してね` |  |
| 2 | `GROUP_START` グループ | `伝票の入力` |  |
| 3 | `KEY` キー送信 | `^a` |  |
| 4 | `CSV` CSV列を貼付 | `1` |  |
| 5 | `KEY` キー送信 | `{TAB}` |  |
| 6 | `KEY` キー送信 | `^a` |  |
| 7 | `CSV` CSV列を貼付 | `2` |  |
| 8 | `KEY` キー送信 | `{TAB}` |  |
| 9 | `WAIT` 待機 | `800` |  |
| 10 | `KEY` キー送信 | `^a` |  |
| 11 | `CSV` CSV列を貼付 | `3` |  |
| 12 | `KEY` キー送信 | `{TAB}` |  |
| 13 | `WAIT` 待機 | `800` |  |
| 14 | `KEY` キー送信 | `^a` |  |
| 15 | `CSV` CSV列を貼付 | `4` |  |
| 16 | `KEY` キー送信 | `{TAB}` |  |
| 17 | `KEY` キー送信 | `^a` |  |
| 18 | `CSV` CSV列を貼付 | `5` |  |
| 19 | `GROUP_END` グループ終了 |  |  |
| 20 | `CONFIRM` 確認ポイント（人が確認） | `金額 {{金額}} 円・科目 {{予算科目コード}} で合っているか確認してね。⏎OKなら［▶ 続行］で登録するよ` |  |
| 21 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 22 | `WAIT` 待機 | `2000` |  |
| 23 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 24 | `WAIT_FOR` ウィンドウ出現待ち | `「確認」を最大15秒待つ → Enterキー` |  |
| 25 | `WAIT` 待機 | `1500` |  |
| 26 | `GROUP_START` グループ | `伝票番号を記録（座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 27 | `CLICK_POS` 座標でクリック | `座標(600, 180)をクリック` |  |
| 28 | `KEY` キー送信 | `^a` |  |
| 29 | `COPY` コピーして変数へ | `伝票番号` |  |
| 30 | `GROUP_END` グループ終了 |  |  |
| 31 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「支出伝票_{{ROW}}_{{債権者コー…」（ウィンドウ）` |  |
| 32 | `CLICK_NAME` 名前でクリック | `新規` |  |
| 33 | `WAIT` 待機 | `2000` |  |

**カスタマイズのポイント**

- 登録前の CONFIRM は、何件か試して問題なければ無効化（⊘）すると連続実行できます
- エラーの表示が別ウィンドウで出るシステムは WINDOW_CHECK「エラー」で検知できます。画面内に赤字で出るタイプは SCREENSHOT で証跡を残して、あとで確認します

**応用・発見のヒント**

- 結果CSVの「伝票番号」列と元データを並べれば、そのまま起票台帳になります
- 金額の合計を Excel で検算すると入力ミスの発見に役立ちます

**見本CSV（先頭3行）**

| 伝票日付 | 予算科目コード | 債権者コード | 金額 | 摘要 |
| --- | --- | --- | --- | --- |
| 2026/10/10 | 01-02-03-13 | 100001 | 55000 | 10月分 庁舎清掃委託料 |
| 2026/10/10 | 01-02-03-14 | 100002 | 13200 | 10月分 複合機使用料 |
| 2026/10/10 | 03-01-01-11 | 100003 | 4400 | 10月分 消耗品購入費 |

<a id="zaimu-budget"></a>

### 予算残額を科目ごとに照会して画面を保存（初級）

予算科目コードを1件ずつ照会し、結果画面をPNGで保存します。入力・登録はしないので安全です。

- **こんな時に:** 月末の予算執行状況の確認、補正予算の検討資料づくり。
- **対象ウィンドウ:** `財務会計`
- **見本CSV:** `samples/13_yosan.csv`（列: `予算科目コード`・`科目名`）

**準備**

- 予算照会の画面を開いておく
- 最初は確認ポイント（CONFIRM）で科目コード欄を手でクリックします

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `科目コード欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `予算科目コードの欄をクリックしてから［▶ 続行］を押してね（{{科目名}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `CSV` CSV列を貼付 | `1` |  |
| 7 | `KEY` キー送信 | `{ENTER}` |  |
| 8 | `WAIT` 待機 | `3000` |  |
| 9 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「予算照会_{{予算科目コード}}_{{科…」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 科目コード欄の座標を📍で取って CLICK_POS を有効化し、CONFIRM を無効化すると完全自動になります

**応用・発見のヒント**

- 撮った画像は evidence\日付\ にまとまるので、そのまま決裁の添付資料にできます

**見本CSV（先頭3行）**

| 予算科目コード | 科目名 |
| --- | --- |
| 01-02-03-13 | 委託料 |
| 01-02-03-14 | 使用料及び賃借料 |
| 03-01-01-11 | 需用費 |

<a id="zaimu-payee-check"></a>

### 債権者（支払先）コードの登録チェック（中級）

債権者コードを1件ずつ照会し、「該当なし」が出たコードを自動で飛ばして記録します。実行結果CSVの「スキップ」がそのまま未登録コードの一覧になります。

- **こんな時に:** 支払前に、支払先が債権者マスタに登録済みかをまとめて確かめたいとき。
- **対象ウィンドウ:** `財務会計`
- **見本CSV:** `samples/14_saiken.csv`（列: `債権者コード`・`債権者名`）

**準備**

- 債権者照会の画面を開き、コード欄にカーソルを置いておく
- 該当なしのときに出るメッセージのタイトル（「該当なし」「エラー」など）を確認して WINDOW_CHECK を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `結果CSVで「スキップ」になった行が、該当なし（未登録）のコードだよ` |  |
| 2 | `KEY` キー送信 | `^a` |  |
| 3 | `CSV` CSV列を貼付 | `1` |  |
| 4 | `KEY` キー送信 | `{ENTER}` |  |
| 5 | `WAIT` 待機 | `2000` |  |
| 6 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 8 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「債権者_{{債権者コード}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 該当なしのメッセージが別ウィンドウで出ないシステムでは、代わりに SCREENSHOT を撮ってあとで目視確認します

**応用・発見のヒント**

- IFのSKIPは「エラーで止めずに記録だけする」使い方ができます。チェック業務全般に応用できます

**見本CSV（先頭3行）**

| 債権者コード | 債権者名 |
| --- | --- |
| 100001 | 見本ビルメンテナンス株式会社 |
| 100002 | 試験リース株式会社 |
| 999999 | 未登録のはずの業者 |

<a id="zaimu-chotei"></a>

### 調定（収入）伝票の一括入力＋調定番号の記録（中級）

調定日・歳入科目・納入義務者・金額・摘要を入力し、人の確認のあと登録します。登録後に表示される調定番号を読み取って結果CSVに残します。

- **こんな時に:** 使用料・負担金など、毎月決まった収入の調定をまとめて起票するとき。
- **対象ウィンドウ:** `財務会計`
- **見本CSV:** `samples/131_zaimu_chotei.csv`（列: `調定日`・`歳入科目コード`・`納入義務者`・`金額`・`摘要`）

**準備**

- 対象ウィンドウ「財務会計」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 読み取りグループ「調定番号」を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `調定入力` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `調定日欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `調定日の欄をクリックしてから［▶ 続行］を押してね（{{納入義務者}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `TEXT` 文字列貼付 | `{{調定日}}` |  |
| 9 | `KEY` キー送信 | `{TAB}` |  |
| 10 | `KEY` キー送信 | `^a` |  |
| 11 | `TEXT` 文字列貼付 | `{{歳入科目コード}}` |  |
| 12 | `WAIT` 待機 | `800` |  |
| 13 | `KEY` キー送信 | `{TAB}` |  |
| 14 | `KEY` キー送信 | `^a` |  |
| 15 | `TEXT` 文字列貼付 | `{{納入義務者}}` |  |
| 16 | `KEY` キー送信 | `{TAB}` |  |
| 17 | `KEY` キー送信 | `^a` |  |
| 18 | `TEXT` 文字列貼付 | `{{金額}}` |  |
| 19 | `KEY` キー送信 | `{TAB}` |  |
| 20 | `KEY` キー送信 | `^a` |  |
| 21 | `TEXT` 文字列貼付 | `{{摘要}}` |  |
| 22 | `CONFIRM` 確認ポイント（人が確認） | `{{納入義務者}}・{{金額}} 円・科目 {{歳入科目コード}} で合っているか確認してね。OKなら［▶ 続行］で登録するよ` |  |
| 23 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 24 | `WAIT` 待機 | `2000` |  |
| 25 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 26 | `WAIT_FOR` ウィンドウ出現待ち | `「確認」を最大15秒待つ → Enterキー` |  |
| 27 | `WAIT` 待機 | `1500` |  |
| 28 | `GROUP_START` グループ | `「調定番号」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 29 | `CLICK_POS` 座標でクリック | `座標(600, 180)をクリック` |  |
| 30 | `KEY` キー送信 | `^a` |  |
| 31 | `COPY` コピーして変数へ | `調定番号` |  |
| 32 | `GROUP_END` グループ終了 |  |  |
| 33 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「調定_{{ROW}}_{{納入義務者}}」（ウィンドウ）` |  |
| 34 | `CLICK_NAME` 名前でクリック | `新規` |  |
| 35 | `WAIT` 待機 | `2000` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 結果CSVの調定番号と納入義務者を使って、Word テンプレートで納入通知の送付文を作れます

**見本CSV（先頭3行）**

| 調定日 | 歳入科目コード | 納入義務者 | 金額 | 摘要 |
| --- | --- | --- | --- | --- |
| 2026/10/10 | 14-01-01-01 | 見本商事株式会社 | 33000 | 10月分 行政財産使用料 |
| 2026/10/10 | 14-01-01-02 | 試験工業株式会社 | 12000 | 10月分 自動販売機設置使用料 |

<a id="zaimu-pay-status"></a>

### 伝票番号で支払状況を照会して、支払日を記録（初級）

伝票番号を1件ずつ照会し、支払状況と支払日を読み取って画面を保存します。見るだけのロボットです。

- **こんな時に:** 「あの請求、もう払われた？」という業者からの問い合わせに、まとめて答えたいとき。
- **対象ウィンドウ:** `財務会計`
- **見本CSV:** `samples/132_zaimu_pay.csv`（列: `伝票番号`・`債権者`）

**準備**

- 対象ウィンドウ「財務会計」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 伝票照会の画面を開いておく
- 読み取りグループ「支払状況」「支払日」を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `伝票番号欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `伝票番号の欄をクリックしてから［▶ 続行］を押してね（{{伝票番号}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `TEXT` 文字列貼付 | `{{伝票番号}}` |  |
| 7 | `KEY` キー送信 | `{ENTER}` |  |
| 8 | `WAIT` 待機 | `2000` |  |
| 9 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `GROUP_START` グループ | `「支払状況」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 12 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `COPY` コピーして変数へ | `支払状況` |  |
| 15 | `GROUP_END` グループ終了 |  |  |
| 16 | `GROUP_START` グループ | `「支払日」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 17 | `CLICK_POS` 座標でクリック | `座標(600, 280)をクリック` |  |
| 18 | `KEY` キー送信 | `^a` |  |
| 19 | `COPY` コピーして変数へ | `支払日` |  |
| 20 | `GROUP_END` グループ終了 |  |  |
| 21 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「支払状況_{{伝票番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 「支出伝票の一括入力＋伝票番号の記録」の結果CSVを、そのままこのロボットの CSV に使えます

**見本CSV（先頭3行）**

| 伝票番号 | 債権者 |
| --- | --- |
| S08-000101 | 見本商事株式会社 |
| S08-000102 | 試験工業株式会社 |

<a id="zaimu-shikko-ukagai"></a>

### 支出負担行為（執行伺）をまとめて入力して、負担行為番号を記録する（上級）

予算科目・件名・相手方・予定額・契約方法を入力し、確認のあと登録して、負担行為番号を読み取ります。

- **こんな時に:** 年度初めの単価契約や、毎月の定例の物品購入の負担行為を、まとめて起こすとき。
- **対象ウィンドウ:** `財務会計`
- **見本CSV:** `samples/279_zaimu_futan.csv`（列: `予算科目コード`・`件名`・`相手方コード`・`予定額`・`契約方法`）

**準備**

- 対象ウィンドウ「財務会計」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `支出負担行為` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「予算科目コード」に「{{予算科目コード}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「件名」に「{{件名}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「相手方コード」に「{{相手方コード}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「予定額」に「{{予定額}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「契約方法」に「{{契約方法}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `負担行為の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `WAIT` 待機 | `1000` |  |
| 13 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「負担行為番号」の値を読む → $負担行為番号` |  |
| 14 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「支出負担行為（執_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 予算科目コード | 件名 | 相手方コード | 予定額 | 契約方法 |
| --- | --- | --- | --- | --- |
| 01-02-01-11 | コピー用紙の購入 | 100011 | 33000 | 随意契約 |
| 01-02-01-12 | 公用車の燃料費（10月分） | 100012 | 48000 | 単価契約 |

<a id="zaimu-gaisan-seisan"></a>

### 概算払・前渡金の精算伝票を入力する（上級）

元の伝票番号・精算日・精算額・戻入額を入力して、確認のあと精算伝票を登録します。

- **こんな時に:** 研修や行事の前渡金・概算払を、終わったあとにまとめて精算するとき。
- **対象ウィンドウ:** `財務会計`
- **見本CSV:** `samples/280_zaimu_seisan.csv`（列: `元の伝票番号`・`精算日`・`精算額`・`戻入額`）

**準備**

- 対象ウィンドウ「財務会計」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `精算伝票` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「元の伝票番号」に「{{元の伝票番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「精算日」に「{{精算日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「精算額」に「{{精算額}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「戻入額」に「{{戻入額}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `精算額と戻入額を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `WAIT` 待機 | `1000` |  |
| 12 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「伝票番号」の値を読む → $精算伝票番号` |  |
| 13 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「概算払・前渡金の_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 元の伝票番号 | 精算日 | 精算額 | 戻入額 |
| --- | --- | --- | --- |
| 2026-0001234 | 2026/10/20 | 18500 | 1500 |
| 2026-0001240 | 2026/10/20 | 42000 | 0 |

<a id="zaimu-ryuyo"></a>

### 予算の流用・充用の伺いをまとめて入力する（上級）

流用元と流用先の科目・金額・理由を入力して、確認のあと登録します。

- **こんな時に:** 年度後半に、節の間で予算を融通する伺いを何件も起こすとき。
- **対象ウィンドウ:** `財務会計`
- **見本CSV:** `samples/281_zaimu_ryuyo.csv`（列: `流用元の科目`・`流用先の科目`・`金額`・`理由`）

**準備**

- 対象ウィンドウ「財務会計」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `予算流用` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「流用元科目」に「{{流用元の科目}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「流用先科目」に「{{流用先の科目}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「金額」に「{{金額}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「理由」に「{{理由}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `科目と金額を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「予算の流用・充用_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 流用元の科目 | 流用先の科目 | 金額 | 理由 |
| --- | --- | --- | --- |
| 01-02-01-11 | 01-02-01-13 | 50000 | 修繕箇所の増加による |
| 03-01-02-08 | 03-01-02-11 | 20000 | 消耗品の不足による |

<a id="zaimu-budget-rate"></a>

### 科目ごとに予算額・執行済額・残額を照会して、執行率の表を作る（中級）

予算科目コードで照会し、「予算現額」「執行済額」「残額」を読み取って記録します。

- **こんな時に:** 四半期ごとの執行状況の報告や、補正予算を考える前の確認に。
- **対象ウィンドウ:** `財務会計`
- **見本CSV:** `samples/282_zaimu_rate.csv`（列: `予算科目コード`・`科目名`）

**準備**

- 対象ウィンドウ「財務会計」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `予算照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「予算科目コード」に「{{予算科目コード}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「予算現額」の値を読む → $予算現額` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「執行済額」の値を読む → $執行済額` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「残額」の値を読む → $残額` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「科目ごとに予算額_{{予算科目コード}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開いて「執行済額÷予算現額」を計算すると、執行率の表になります

**見本CSV（先頭3行）**

| 予算科目コード | 科目名 |
| --- | --- |
| 01-02-01-11 | 消耗品費 |
| 01-02-01-12 | 燃料費 |
| 01-02-01-13 | 修繕料 |

<a id="zaimu-saiken-toroku"></a>

### 新しい債権者（支払先）と振込口座をまとめて登録する（中級）

債権者の名前・カナ・住所・金融機関・口座を入力し、確認のあと登録して、債権者コードを記録します。

- **こんな時に:** 講師謝礼や補助金の支払先が新しく増えたとき。
- **対象ウィンドウ:** `財務会計`
- **見本CSV:** `samples/283_zaimu_saiken_new.csv`（列: `名前`・`カナ`・`住所`・`金融機関コード`・`支店コード`・`口座番号`）

**準備**

- 対象ウィンドウ「財務会計」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる
- 口座の情報は、本人から出された書類と照らし合わせたものだけを CSV に入れる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `債権者登録` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「名前」に「{{名前}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「カナ」に「{{カナ}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「住所」に「{{住所}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「金融機関コード」に「{{金融機関コード}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「支店コード」に「{{支店コード}}」を入れる` |  |
| 8 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「口座番号」に「{{口座番号}}」を入れる` |  |
| 9 | `CONFIRM` 確認ポイント（人が確認） | `口座番号は特に念入りに確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 10 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 11 | `WAIT` 待機 | `2000` |  |
| 12 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 13 | `WAIT` 待機 | `1000` |  |
| 14 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「債権者コード」の値を読む → $債権者コード` |  |
| 15 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「新しい債権者（支_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 名前 | カナ | 住所 | 金融機関コード | 支店コード | 口座番号 |
| --- | --- | --- | --- | --- | --- |
| 見本 太郎 | ミホン タロウ | 試験市本町1-1 | 0000 | 001 | 0000001 |
| 試験商店 | シケンシヨウテン | 試験市中町2-2 | 0000 | 002 | 0000002 |

<a id="zaimu-shuno-check"></a>

### 調定番号ごとに収入済額と未収額を照会する（中級）

調定番号で照会して、「調定額」「収入済額」「未収額」を記録します。

- **こんな時に:** 使用料や負担金が入金されたかを、月末にまとめて確かめるとき。
- **対象ウィンドウ:** `財務会計`
- **見本CSV:** `samples/284_zaimu_shuno.csv`（列: `調定番号`）

**準備**

- 対象ウィンドウ「財務会計」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `調定照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「調定番号」に「{{調定番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「調定額」の値を読む → $調定額` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「収入済額」の値を読む → $収入済額` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「未収額」の値を読む → $未収額` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「調定番号ごとに収_{{調定番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 調定番号 |
| --- |
| 2026-C-000101 |
| 2026-C-000102 |

<a id="zaimu-pay-notice"></a>

### 支払いの済んだ相手先へ、支払いのお知らせメールを下書きする（初級）

支払日・金額・件名を差し込んで、相手先ごとに支払いのお知らせメールを下書きします。

- **こんな時に:** 講師や委託先から「いつ振り込まれるか」と聞かれることが多いとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/285_zaimu_paymail.csv`（列: `相手先`・`メール`・`件名`・`金額`・`支払日`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【試験市】お支払いのお知らせ（{{件名}…」（Outlookの下書きに保存）` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- まず自分あてのアドレスで試して、届くメールの見た目を確かめましょう

**見本CSV（先頭3行）**

| 相手先 | メール | 件名 | 金額 | 支払日 |
| --- | --- | --- | --- | --- |
| 見本 太郎 様 | mihon@example.jp | 防災講演会 講師謝礼 | 20000 | 2026/10/25 |
| 試験商事株式会社 御中 | shiken@example.jp | 10月分 清掃委託料 | 55000 | 2026/10/25 |

## グループウェア

<a id="gw-schedule"></a>

### スケジュールの一括登録（中級）

会議や行事の予定を、日付・時刻・件名・場所・メモの順に入力して登録します。

- **こんな時に:** 年間行事予定や定例会議をまとめてグループウェアに入れるとき。
- **対象ウィンドウ:** `グループウェア`
- **見本CSV:** `samples/15_schedule.csv`（列: `日付`・`開始`・`終了`・`件名`・`場所`・`メモ`）

**準備**

- グループウェアの予定登録画面の開き方（ボタン名）を確認し、CLICK_NAME「予定を登録」を合わせる
- 日付欄から TAB で各欄に移れる順番を、手で確認しておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `予定を登録` |  |
| 2 | `WAIT` 待機 | `3000` |  |
| 3 | `GROUP_START` グループ | `日付欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(400, 220)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `日付の入力欄をクリックしてから［▶ 続行］を押してね（{{日付}} {{件名}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `GROUP_START` グループ | `入力` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `{{日付}}` |  |
| 10 | `KEY` キー送信 | `{TAB}` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{開始}}` |  |
| 13 | `KEY` キー送信 | `{TAB}` |  |
| 14 | `KEY` キー送信 | `^a` |  |
| 15 | `TEXT` 文字列貼付 | `{{終了}}` |  |
| 16 | `KEY` キー送信 | `{TAB}` |  |
| 17 | `TEXT` 文字列貼付 | `{{件名}}` |  |
| 18 | `KEY` キー送信 | `{TAB}` |  |
| 19 | `TEXT` 文字列貼付 | `{{場所}}` |  |
| 20 | `KEY` キー送信 | `{TAB}` |  |
| 21 | `TEXT` 文字列貼付 | `{{メモ}}` |  |
| 22 | `GROUP_END` グループ終了 |  |  |
| 23 | `CLICK_NAME` 名前でクリック | `登録する` |  |
| 24 | `WAIT` 待機 | `2500` |  |
| 25 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |

**カスタマイズのポイント**

- 時刻がプルダウンのシステムでは、TEXTの代わりに KEY で数字を打つか、{DOWN} で選びます
- 繰り返し予定は、CSVに同じ行を日付違いで並べるのが簡単です

**応用・発見のヒント**

- 年度初めに「年間予定表（Excel）→CSV保存→このロボット」で、手入力ゼロになります

**見本CSV（先頭3行）**

| 日付 | 開始 | 終了 | 件名 | 場所 | メモ |
| --- | --- | --- | --- | --- | --- |
| 2026/10/05 | 10:00 | 11:00 | 課内定例会議 | 第1会議室 | 資料は前日までに共有 |
| 2026/10/12 | 10:00 | 11:00 | 課内定例会議 | 第1会議室 |  |
| 2026/10/15 | 14:00 | 16:00 | 防災訓練 | 本庁舎全体 | 避難経路を確認 |

<a id="gw-board"></a>

### 掲示板・お知らせの定型投稿（日付は自動）（初級）

タイトルと本文をCSVから読み、今日の日付（和暦）を入れて掲示板に投稿する直前まで進めます。投稿ボタンは確認のあと押します。

- **こんな時に:** 毎週・毎月の定型のお知らせ（会議室の予約状況、当番表など）。
- **対象ウィンドウ:** `グループウェア`
- **見本CSV:** `samples/16_board.csv`（列: `タイトル`・`本文`）

**準備**

- 掲示板の一覧画面を開いておく
- 「新規投稿」「投稿」ボタンの表示名を確認して、CLICK_NAME を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `新規投稿` |  |
| 2 | `WAIT` 待機 | `3000` |  |
| 3 | `GROUP_START` グループ | `タイトル欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(400, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `タイトルの入力欄をクリックしてから［▶ 続行］を押してね（{{タイトル}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `TEXT` 文字列貼付 | `{{タイトル}}` |  |
| 9 | `KEY` キー送信 | `{TAB}` |  |
| 10 | `TEXT` 文字列貼付 | `{{本文}}⏎⏎（{{WAREKI}} 掲載）` |  |
| 11 | `CONFIRM` 確認ポイント（人が確認） | `内容を確認してね。OKなら［▶ 続行］で投稿するよ。⏎{{タイトル}}` |  |
| 12 | `CLICK_NAME` 名前でクリック | `投稿` |  |
| 13 | `WAIT` 待機 | `2500` |  |

**カスタマイズのポイント**

- 最初は確認ポイントでタイトル欄を手でクリックします。慣れたら無効化されている CLICK_POS を📍で合わせて有効化し、CONFIRM を無効化します
- 投稿ボタンの名前（「投稿」「書き込む」など）に CLICK_NAME を合わせます

**応用・発見のヒント**

- CSVを1行だけにして、毎週同じ内容を投稿する「定型ボタン」として使うのもおすすめです

**見本CSV（先頭3行）**

| タイトル | 本文 |
| --- | --- |
| 【お知らせ】庁舎内の一斉清掃について | 下記のとおり一斉清掃を行います。⏎日時：10月第3金曜日 午後4時から⏎ご協力をお願いします。 |
| 【お知らせ】会議室の予約方法の変更 | 11月から会議室の予約は施設予約画面で行ってください。 |

<a id="gw-mail-draft"></a>

### 定型メールを宛先ごとに下書き保存（中級）

宛先・件名・本文（差し込み入り）を入力して「下書き保存」までを行います。送信はしないので、最後に人が見直して送れます。

- **こんな時に:** 照会文・督促・日程調整など、宛先ごとに少しずつ違うメールをたくさん作るとき。
- **対象ウィンドウ:** `グループウェア`
- **見本CSV:** `samples/17_mail.csv`（列: `宛先`・`氏名`・`締切`）

**準備**

- メールの新規作成ボタンの名前を確認し、CLICK_NAME「メール作成」を合わせる
- 宛先欄にカーソルが来ることを確認する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `メール作成` |  |
| 2 | `WAIT` 待機 | `3000` |  |
| 3 | `TEXT` 文字列貼付 | `{{宛先}}` |  |
| 4 | `KEY` キー送信 | `{TAB}` |  |
| 5 | `TEXT` 文字列貼付 | `【ご依頼】調査票のご提出について（{{締切}}締切）` |  |
| 6 | `KEY` キー送信 | `{TAB}` |  |
| 7 | `TEXT` 文字列貼付 | `{{氏名}} 様⏎⏎お疲れさまです。⏎先日ご案内した調査票について、{{締切}}までにご提出をお願いします。⏎⏎（{{WAREKI}} 送信）` |  |
| 8 | `CLICK_NAME` 名前でクリック | `下書き保存` |  |
| 9 | `WAIT` 待機 | `2000` |  |

**カスタマイズのポイント**

- 宛先欄が入力補完（候補表示）するシステムでは、宛先の後に WAIT と KEY {ENTER} を足します

**応用・発見のヒント**

- 送信まで自動にせず「下書き」で止めるのが事故を防ぐコツです

**見本CSV（先頭3行）**

| 宛先 | 氏名 | 締切 |
| --- | --- | --- |
| mihon.taro@example.jp | 見本 太郎 | 10月20日 |
| shiken.hanako@example.jp | 試験 花子 | 10月20日 |
| renshu.ichiro@example.jp | 練習 一郎 | 10月27日 |

<a id="gw-facility"></a>

### 会議室・公用車の予約をまとめて登録（中級）

施設予約の画面で、施設名・日付・開始と終了の時刻・用件を入力して予約します。同じ時間がすでに埋まっていたら（「重複」の画面が出たら）飛ばして記録します。

- **こんな時に:** 年間の定例会議や、研修の会場をまとめて押さえたいとき。
- **対象ウィンドウ:** `グループウェア`
- **見本CSV:** `samples/133_gw_facility.csv`（列: `施設名`・`日付`・`開始`・`終了`・`用件`）

**準備**

- 対象ウィンドウ「グループウェア」を、🔍一覧で実際の画面タイトルに合わせる
- ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 施設予約の画面を開いておく
- 「新規予約」「登録」ボタンの表示名を確認して CLICK_NAME を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `新規予約` |  |
| 2 | `WAIT` 待機 | `3000` |  |
| 3 | `GROUP_START` グループ | `施設名欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 180)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `施設名の欄をクリックしてから［▶ 続行］を押してね（{{施設名}} {{日付}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `TEXT` 文字列貼付 | `{{施設名}}` |  |
| 9 | `KEY` キー送信 | `{TAB}` |  |
| 10 | `KEY` キー送信 | `^a` |  |
| 11 | `TEXT` 文字列貼付 | `{{日付}}` |  |
| 12 | `KEY` キー送信 | `{TAB}` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `TEXT` 文字列貼付 | `{{開始}}` |  |
| 15 | `KEY` キー送信 | `{TAB}` |  |
| 16 | `KEY` キー送信 | `^a` |  |
| 17 | `TEXT` 文字列貼付 | `{{終了}}` |  |
| 18 | `KEY` キー送信 | `{TAB}` |  |
| 19 | `KEY` キー送信 | `^a` |  |
| 20 | `TEXT` 文字列貼付 | `{{用件}}` |  |
| 21 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 22 | `WAIT` 待機 | `2500` |  |
| 23 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「重複」が出たらEnterキー→行スキップ` |  |
| 24 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 25 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 予約した` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 重複したときに出る画面の題名を、WINDOW_CHECK「重複」のタイトルに合わせます

**応用・発見のヒント**

- 飛ばされた行（重複）はエラー行CSVに残るので、別の部屋や時間で取り直せます

**見本CSV（先頭3行）**

| 施設名 | 日付 | 開始 | 終了 | 用件 |
| --- | --- | --- | --- | --- |
| 第1会議室 | 2026/11/10 | 14:00 | 16:00 | 研修会 |
| 公用車1号 | 2026/11/12 | 09:00 | 12:00 | 現地調査 |
| 第2会議室 | 2026/11/17 | 10:00 | 11:30 | 係内打合せ |

<a id="gw-address-lookup"></a>

### アドレス帳で職員を検索して、メールアドレスと所属を一覧にする（初級）

氏名でアドレス帳（職員名簿）を検索し、メールアドレスと所属を読み取ります。見るだけのロボットです。

- **こんな時に:** 会議の出席者や研修の受講者に連絡するため、何十人分ものアドレスを調べるとき。
- **対象ウィンドウ:** `グループウェア`
- **見本CSV:** `samples/134_gw_address.csv`（列: `氏名`）

**準備**

- 対象ウィンドウ「グループウェア」を、🔍一覧で実際の画面タイトルに合わせる
- ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- アドレス帳の検索画面を開いておく
- 読み取りグループ「メールアドレス」「所属」を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `氏名検索欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `氏名の検索欄をクリックしてから［▶ 続行］を押してね（{{氏名}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `TEXT` 文字列貼付 | `{{氏名}}` |  |
| 7 | `KEY` キー送信 | `{ENTER}` |  |
| 8 | `WAIT` 待機 | `2000` |  |
| 9 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `GROUP_START` グループ | `「メールアドレス」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 12 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `COPY` コピーして変数へ | `メールアドレス` |  |
| 15 | `GROUP_END` グループ終了 |  |  |
| 16 | `GROUP_START` グループ | `「所属」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 17 | `CLICK_POS` 座標でクリック | `座標(600, 280)をクリック` |  |
| 18 | `KEY` キー送信 | `^a` |  |
| 19 | `COPY` コピーして変数へ | `所属` |  |
| 20 | `GROUP_END` グループ終了 |  |  |
| 21 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「アドレス帳_{{氏名}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 結果CSVを「宛先ごとに名前を差し込んだお知らせメールを下書きする」の CSV にすれば、そのままお知らせを作れます

**見本CSV（先頭3行）**

| 氏名 |
| --- |
| 見本 太郎 |
| 試験 花子 |
| 練習 一郎 |

<a id="gw-todo"></a>

### ToDo（やること）を担当者ごとにまとめて登録する（初級）

件名・期限・担当者・メモを入力して、ToDo を登録します。

- **こんな時に:** 行事の準備や年度末の作業を、係のみんなに割り振るとき。
- **対象ウィンドウ:** `グループウェア`
- **見本CSV:** `samples/286_gw_todo.csv`（列: `件名`・`期限`・`担当者`・`メモ`）

**準備**

- 対象ウィンドウ「グループウェア」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `ToDo` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「件名」に「{{件名}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「期限」に「{{期限}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「担当者」に「{{担当者}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「メモ」に「{{メモ}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「ToDo（やるこ_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 件名 | 期限 | 担当者 | メモ |
| --- | --- | --- | --- |
| 会場の予約 | 2026/11/01 | 見本 太郎 | 第1会議室 |
| 案内文の送付 | 2026/11/05 | 試験 花子 | 委員15名 |

<a id="gw-shuukei"></a>

### アンケート（照会）の回答を、所属ごとにまとめて入力する（中級）

紙やメールで届いた回答を、所属・回答者・回答内容の順にグループウェアの照会フォームへ入力します。

- **こんな時に:** 全庁照会の回答を、とりまとめ担当が代わりに入力するとき。
- **対象ウィンドウ:** `グループウェア`
- **見本CSV:** `samples/287_gw_answer.csv`（列: `所属`・`回答者`・`回答`）

**準備**

- 対象ウィンドウ「グループウェア」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `照会・アンケート` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「所属」に「{{所属}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「回答者」に「{{回答者}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「回答」に「{{回答}}」を入れる` |  |
| 6 | `CONFIRM` 確認ポイント（人が確認） | `回答の内容を確かめてね⏎OKなら［▶ 続行］で「回答する」を押すよ` |  |
| 7 | `CLICK_NAME` 名前でクリック | `回答する` |  |
| 8 | `WAIT` 待機 | `2000` |  |
| 9 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 10 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「アンケート（照会_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 所属 | 回答者 | 回答 |
| --- | --- | --- |
| 総務課 | 見本 太郎 | 該当なし |
| 市民課 | 試験 花子 | 2件あり（別紙のとおり） |

<a id="gw-circular"></a>

### 回覧板（電子回覧）を、決まったメンバーへまとめて出す（初級）

件名・本文・回覧先グループを入力して、電子回覧を出します。

- **こんな時に:** 研修の案内や通知を、毎月同じグループに回すとき。
- **対象ウィンドウ:** `グループウェア`
- **見本CSV:** `samples/288_gw_circular.csv`（列: `件名`・`本文`・`回覧先`）

**準備**

- 対象ウィンドウ「グループウェア」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `回覧板` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「件名」に「{{件名}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「本文」に「{{本文}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「回覧先」に「{{回覧先}}」を入れる` |  |
| 6 | `CONFIRM` 確認ポイント（人が確認） | `回覧の内容を確かめてね⏎OKなら［▶ 続行］で「回覧する」を押すよ` |  |
| 7 | `CLICK_NAME` 名前でクリック | `回覧する` |  |
| 8 | `WAIT` 待機 | `2000` |  |
| 9 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 10 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「回覧板（電子回覧_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 件名 | 本文 | 回覧先 |
| --- | --- | --- |
| 11月の研修のご案内 | 別添のとおり、11月の研修を行います。 | 課内全員 |
| 防災訓練の実施について | 11/20 に庁舎の防災訓練を行います。 | 庁内全課長 |

<a id="gw-zaiseki"></a>

### 職員の在席・予定をまとめて照会して、きょうの所在一覧を作る（初級）

職員の名前で検索して、「在席状況」「きょうの予定」「戻り予定」を読み取って記録します。

- **こんな時に:** 窓口の電話を受けるときや、課長に今日の所在を報告するとき。
- **対象ウィンドウ:** `グループウェア`
- **見本CSV:** `samples/289_gw_zaiseki.csv`（列: `氏名`）

**準備**

- 対象ウィンドウ「グループウェア」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `在席確認` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「氏名」に「{{氏名}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「在席状況」の値を読む → $在席状況` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「きょうの予定」の値を読む → $きょうの予定` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「戻り予定」の値を読む → $戻り予定` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「職員の在席・予定_{{氏名}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 氏名 |
| --- |
| 見本 太郎 |
| 試験 花子 |

<a id="gw-deadline-remind"></a>

### 照会の回答期限が近い所属へ、催促メールを下書きする（初級）

回答期限が3日以内で、まだ回答していない所属に、催促メールを下書きします。

- **こんな時に:** 全庁照会のとりまとめで、未回答の所属に声をかけるとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/290_gw_remind.csv`（列: `所属`・`担当者のメール`・`照会名`・`回答期限`・`回答`）

**準備**

- Outlook が使える PC で使う
- 日付は 2026/10/20 の形で書く

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `STR_OP` 文字を加工する | `✂ $締め日 ← {{TODAY}} を日付に A 日を足す（マイナスで引く・2026/10/15 形式になる）` |  |
| 2 | `STR_OP` 文字を加工する | `✂ $締め日 ← {{$締め日}} を置換` |  |
| 3 | `STR_OP` 文字を加工する | `✂ $日付の数 ← {{回答期限}} を置換` |  |
| 4 | `IF_START` もし〜なら | `❓ もし 「{{回答}}」が「済」と等しい なら` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 済み` |  |
| 6 | `ELSE` そうでなければ |  |  |
| 7 | `IF_START` もし〜なら | `❓ もし 「{{$日付の数}}」が「{{$締め日}}」以下 なら` |  |
| 8 | `MAIL` メールを作る・送る | `✉ {{担当者のメール}} へ「【ご確認】「{{照会名}}」の回答期限（…」（Outlookの下書きに保存）` |  |
| 9 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 案内を下書き` |  |
| 10 | `ELSE` そうでなければ |  |  |
| 11 | `RECORD` 結果に記録する | `🧾 結果の「結果」に まだ先` |  |
| 12 | `IF_END` もし〜ならここまで |  |  |
| 13 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 何日前から案内するかは、最初の「文字を加工する」の日数（3）で変えます
- 文面は「メールを作る・送る」の件名・本文で変えます

**応用・発見のヒント**

- ⏰ 予定 で毎朝動かすと、案内の出し忘れがなくなります

**見本CSV（先頭3行）**

| 所属 | 担当者のメール | 照会名 | 回答期限 | 回答 |
| --- | --- | --- | --- | --- |
| 総務課 | soumu@example.jp | 事務調査 | 2026/10/20 | 済 |
| 市民課 | shimin@example.jp | 事務調査 | 2026/10/20 |  |

## 福祉システム（GPRIME等）

<a id="gprime-input"></a>

### 宛名番号で検索して申請内容を入力・登録（上級）

宛名番号で対象者を検索し、見つからなければ飛ばして記録、見つかれば申請日・区分などを入力して登録します。登録後の確認ダイアログも自動で閉じます。

- **こんな時に:** 申請書の受付データ（CSV）を、福祉システムへ連続入力するとき。本ツールの本来の目的です。
- **対象ウィンドウ:** `GPRIME`
- **見本CSV:** `samples/18_gprime.csv`（列: `宛名番号`・`申請日`・`申請区分`・`認定区分`・`備考`）

**準備**

- システムの検索画面を開き、宛名番号欄にカーソルを置いておく
- 対象ウィンドウ名をシステムのタイトルに合わせる（🔍一覧）
- 検索後に入力欄までTABを何回押すか（見本は3回）を手で数えておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `宛名番号の欄にカーソルを置いてから▶実行してね。まずは1件だけで試そう` |  |
| 2 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→緊急停止` |  |
| 3 | `GROUP_START` グループ | `検索` |  |
| 4 | `KEY` キー送信 | `^a` |  |
| 5 | `CSV` CSV列を貼付 | `1` |  |
| 6 | `KEY` キー送信 | `{ENTER}` |  |
| 7 | `WAIT` 待機 | `2000` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 9 | `GROUP_END` グループ終了 |  |  |
| 10 | `GROUP_START` グループ | `申請内容の入力` |  |
| 11 | `KEY` キー送信 | `{TAB 3}` |  |
| 12 | `KEY` キー送信 | `^a` |  |
| 13 | `CSV` CSV列を貼付 | `2` |  |
| 14 | `KEY` キー送信 | `{TAB}` |  |
| 15 | `KEY` キー送信 | `^a` |  |
| 16 | `CSV` CSV列を貼付 | `3` |  |
| 17 | `KEY` キー送信 | `{TAB}` |  |
| 18 | `KEY` キー送信 | `^a` |  |
| 19 | `CSV` CSV列を貼付 | `4` |  |
| 20 | `KEY` キー送信 | `{TAB}` |  |
| 21 | `KEY` キー送信 | `^a` |  |
| 22 | `CSV` CSV列を貼付 | `5` |  |
| 23 | `GROUP_END` グループ終了 |  |  |
| 24 | `GROUP_START` グループ | `登録` |  |
| 25 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 26 | `WAIT_FOR` ウィンドウ出現待ち | `「確認」を最大15秒待つ → Enterキー` |  |
| 27 | `WAIT` 待機 | `1500` |  |
| 28 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 29 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「登録_{{宛名番号}}」（ウィンドウ）` |  |
| 30 | `CLICK_NAME` 名前でクリック | `戻る` |  |
| 31 | `WAIT` 待機 | `2000` |  |
| 32 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- WINDOW_CHECK「該当なし」「エラー」のタイトルは、実際に出るメッセージの題名に合わせます
- 「戻る」ボタンの名前や、検索画面に戻るキー（F3等）はシステムに合わせます

**応用・発見のヒント**

- 最初は開始行・終了行を同じ番号にして1件だけ試し、画面の動きを確かめてから全件流しましょう
- エラー行はCSV保存して、直したあとに再実行できます

**見本CSV（先頭3行）**

| 宛名番号 | 申請日 | 申請区分 | 認定区分 | 備考 |
| --- | --- | --- | --- | --- |
| 0000001 | 2026/10/01 | 新規 | 1 |  |
| 0000002 | 2026/10/01 | 更新 | 2 | 書類後日提出 |
| 9999999 | 2026/10/02 | 新規 | 1 | 存在しない番号の見本 |

<a id="gprime-view"></a>

### 受給者の照会画面を連続で撮影（点検用）（初級）

宛名番号を1件ずつ照会して、画面をPNGで保存します。見るだけなので、システムに慣れていなくても安心して動かせます。

- **こんな時に:** 年次の資格点検、ケース記録の確認、監査前の画面控え。
- **対象ウィンドウ:** `GPRIME`
- **見本CSV:** `samples/19_gprime_view.csv`（列: `宛名番号`）

**準備**

- 照会画面を開き、宛名番号欄にカーソルを置いておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `KEY` キー送信 | `^a` |  |
| 2 | `CSV` CSV列を貼付 | `1` |  |
| 3 | `KEY` キー送信 | `{ENTER}` |  |
| 4 | `WAIT` 待機 | `2500` |  |
| 5 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 6 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「照会_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 照会結果の画面が別タブにある場合は、SCREENSHOT の前に KEY（タブ移動）を足します

**応用・発見のヒント**

- 点検で気になった行だけ CSV に残して再実行、という使い方もできます

**見本CSV（先頭3行）**

| 宛名番号 |
| --- |
| 0000001 |
| 0000002 |
| 0000003 |

<a id="gprime-expiry"></a>

### 受給者証の有効期限を照会して、期限が近い人に印を付ける（中級）

受給者番号で照会して有効期限を読み取り、CSVの「基準日」までに切れる人を「更新案内が必要」と記録します。更新案内の送付リストづくりに。

- **こんな時に:** 手当・医療証・サービスの受給者証の更新時期に、対象者を洗い出すとき。
- **対象ウィンドウ:** `GPRIME`
- **見本CSV:** `samples/135_gprime_expiry.csv`（列: `受給者番号`・`氏名カナ`・`基準日`）

**準備**

- 対象ウィンドウ「GPRIME」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 受給者照会の画面を開いておく
- 読み取りグループ「有効期限」を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `SET_VAR` 変数に値を入れる | `📦 $有効期限 ← ` |  |
| 2 | `GROUP_START` グループ | `受給者番号欄にカーソルを置く` |  |
| 3 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 4 | `CONFIRM` 確認ポイント（人が確認） | `受給者番号の欄をクリックしてから［▶ 続行］を押してね（{{氏名カナ}}）` |  |
| 5 | `GROUP_END` グループ終了 |  |  |
| 6 | `KEY` キー送信 | `^a` |  |
| 7 | `TEXT` 文字列貼付 | `{{受給者番号}}` |  |
| 8 | `KEY` キー送信 | `{ENTER}` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `GROUP_START` グループ | `「有効期限」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 13 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 14 | `KEY` キー送信 | `^a` |  |
| 15 | `COPY` コピーして変数へ | `有効期限` |  |
| 16 | `GROUP_END` グループ終了 |  |  |
| 17 | `STR_OP` 文字を加工する | `✂ $有効期限 ← {{$有効期限}} を前後の空白（全角も）を消す` |  |
| 18 | `IF_START` もし〜なら | `❓ もし 「{{$有効期限}}」が空っぽ なら` |  |
| 19 | `RECORD` 結果に記録する | `🧾 結果の「判定」に 期限を読み取れなかった` |  |
| 20 | `ELSE` そうでなければ |  |  |
| 21 | `IF_START` もし〜なら | `❓ もし 「{{$有効期限}}」が「{{基準日}}」以下 なら` |  |
| 22 | `RECORD` 結果に記録する | `🧾 結果の「判定」に 更新案内が必要` |  |
| 23 | `ELSE` そうでなければ |  |  |
| 24 | `RECORD` 結果に記録する | `🧾 結果の「判定」に まだ先` |  |
| 25 | `IF_END` もし〜ならここまで |  |  |
| 26 | `IF_END` もし〜ならここまで |  |  |
| 27 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「有効期限_{{受給者番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 比べるのは「2026/12/31」の形の日付どうしです。画面が和暦で表示される場合は、CSVの基準日も同じ書き方にするか、目で確かめる運用にします

**応用・発見のヒント**

- 結果CSVを「判定」で絞り込めば、そのまま更新案内の宛名リストになります

**見本CSV（先頭3行）**

| 受給者番号 | 氏名カナ | 基準日 |
| --- | --- | --- |
| 0000001 | ミホン タロウ | 2026/12/31 |
| 0000002 | シケン ハナコ | 2026/12/31 |

<a id="gprime-change"></a>

### 住所・振込口座の変更届を一括入力（中級）

受給者番号で検索し、変更日・変更区分（住所／口座）・変更後の内容を入力して登録します。登録前に届出書と見比べる確認ポイントつきです。

- **こんな時に:** 年度替わりや転居の多い時期に、変更届がまとめて届いたとき。
- **対象ウィンドウ:** `GPRIME`
- **見本CSV:** `samples/136_gprime_change.csv`（列: `受給者番号`・`変更日`・`変更区分`・`変更後の内容`）

**準備**

- 対象ウィンドウ「GPRIME」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 検索画面を開き、［変更］ボタンの表示名を確認して CLICK_NAME を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `受給者番号欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `受給者番号の欄をクリックしてから［▶ 続行］を押してね（{{受給者番号}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `TEXT` 文字列貼付 | `{{受給者番号}}` |  |
| 7 | `KEY` キー送信 | `{ENTER}` |  |
| 8 | `WAIT` 待機 | `2000` |  |
| 9 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `CLICK_NAME` 名前でクリック | `変更` |  |
| 12 | `WAIT` 待機 | `2500` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `TEXT` 文字列貼付 | `{{変更日}}` |  |
| 15 | `KEY` キー送信 | `{TAB}` |  |
| 16 | `KEY` キー送信 | `^a` |  |
| 17 | `TEXT` 文字列貼付 | `{{変更区分}}` |  |
| 18 | `KEY` キー送信 | `{TAB}` |  |
| 19 | `KEY` キー送信 | `^a` |  |
| 20 | `TEXT` 文字列貼付 | `{{変更後の内容}}` |  |
| 21 | `CONFIRM` 確認ポイント（人が確認） | `{{変更区分}}の変更：「{{変更後の内容}}」で合っているか、届出書と見比べてね。OKなら［▶ 続行］で登録するよ` |  |
| 22 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 23 | `WAIT` 待機 | `2000` |  |
| 24 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 25 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「変更届_{{受給者番号}}」（ウィンドウ）` |  |
| 26 | `CLICK_NAME` 名前でクリック | `戻る` |  |
| 27 | `WAIT` 待機 | `2000` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 口座の変更で、金融機関・支店・口座番号の欄が分かれているときは、CSV に列を足して TAB と TEXT を増やします

**応用・発見のヒント**

- 結果CSVに残る日時と画面の画像は、変更処理の記録（決裁の添付）にも使えます

**見本CSV（先頭3行）**

| 受給者番号 | 変更日 | 変更区分 | 変更後の内容 |
| --- | --- | --- | --- |
| 0000001 | 2026/10/01 | 住所 | 見本市中央1-2-3 |
| 0000002 | 2026/10/05 | 口座 | 見本銀行 本店 普通 1234567 |

<a id="gprime-print-notice"></a>

### 決定通知書を1人ずつ印刷する（初級）

受給者番号で照会し、［通知書印刷］を押して、印刷の画面が出たら Enter で印刷します。印刷できた人を結果CSVに残します。

- **こんな時に:** 一括印刷の機能がない画面で、通知書を1枚ずつ印刷しているとき。
- **対象ウィンドウ:** `GPRIME`
- **見本CSV:** `samples/137_gprime_print.csv`（列: `受給者番号`・`氏名カナ`）

**準備**

- 対象ウィンドウ「GPRIME」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 照会画面を開いておく
- 印刷ボタンの表示名と、出てくる印刷画面の題名（見本は「印刷」）を確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `受給者番号欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `受給者番号の欄をクリックしてから［▶ 続行］を押してね（{{氏名カナ}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `TEXT` 文字列貼付 | `{{受給者番号}}` |  |
| 7 | `KEY` キー送信 | `{ENTER}` |  |
| 8 | `WAIT` 待機 | `2000` |  |
| 9 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `CLICK_NAME` 名前でクリック | `通知書印刷` |  |
| 12 | `WAIT_FOR` ウィンドウ出現待ち | `「印刷」を最大20秒待つ → Enterキー` |  |
| 13 | `WAIT` 待機 | `3000` |  |
| 14 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 15 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 印刷した` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 印刷画面が出ずにすぐ印刷されるシステムは、WAIT_FOR「印刷」を無効化します

**応用・発見のヒント**

- 最初の1件は実際の紙を見て、向き・用紙・プリンターが合っているか確かめましょう

**見本CSV（先頭3行）**

| 受給者番号 | 氏名カナ |
| --- | --- |
| 0000001 | ミホン タロウ |
| 0000002 | シケン ハナコ |

<a id="gprime-shogai-shinsei"></a>

### 障害福祉サービスの支給申請を、まとめて受付入力する（中級）

受給者番号・申請日・サービスの種類・希望する量を入力して、受付として登録します。

- **こんな時に:** 更新の時期に、居宅介護や就労継続支援の支給申請がまとめて届いたとき。
- **対象ウィンドウ:** `GPRIME`
- **見本CSV:** `samples/291_gprime_shogai.csv`（列: `受給者番号`・`申請日`・`サービス種類`・`希望量`）

**準備**

- 対象ウィンドウ「GPRIME」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `支給申請受付` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「受給者番号」に「{{受給者番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「申請日」に「{{申請日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「サービス種類」に「{{サービス種類}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「希望量」に「{{希望量}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `申請の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「障害福祉サービス_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 受給者番号 | 申請日 | サービス種類 | 希望量 |
| --- | --- | --- | --- |
| 0000000101 | 2026/10/15 | 居宅介護 | 月20時間 |
| 0000000102 | 2026/10/15 | 就労継続支援B型 | 月22日 |

<a id="gprime-techo"></a>

### 障害者手帳の等級と再認定の時期を照会する（初級）

手帳番号で照会して、「障害の種別」「等級」「再認定年月」を読み取って記録します。

- **こんな時に:** 再認定の時期が近い方へ、案内を出す前の確認に。
- **対象ウィンドウ:** `GPRIME`
- **見本CSV:** `samples/292_gprime_techo.csv`（列: `手帳番号`）

**準備**

- 対象ウィンドウ「GPRIME」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `手帳照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「手帳番号」に「{{手帳番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「障害種別」の値を読む → $障害種別` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「等級」の値を読む → $等級` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「再認定年月」の値を読む → $再認定年月` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「障害者手帳の等級_{{手帳番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 手帳番号 |
| --- |
| 身-000101 |
| 療-000102 |
| 精-000103 |

<a id="gprime-hosogu"></a>

### 補装具・日常生活用具の給付決定をまとめて入力する（中級）

受給者番号・品目・業者コード・基準額・自己負担額を入力して、給付の決定を登録します。

- **こんな時に:** 車いす・補聴器・ストーマ用具などの給付決定を、まとめて入力するとき。
- **対象ウィンドウ:** `GPRIME`
- **見本CSV:** `samples/293_gprime_hosogu.csv`（列: `受給者番号`・`品目`・`業者コード`・`基準額`・`自己負担額`）

**準備**

- 対象ウィンドウ「GPRIME」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `給付決定` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「受給者番号」に「{{受給者番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「品目」に「{{品目}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「業者コード」に「{{業者コード}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「基準額」に「{{基準額}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「自己負担額」に「{{自己負担額}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `品目と金額を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「補装具・日常生活_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 受給者番号 | 品目 | 業者コード | 基準額 | 自己負担額 |
| --- | --- | --- | --- | --- |
| 0000000101 | 車いす（普通型） | 2001 | 100000 | 10000 |
| 0000000104 | ストーマ装具（消化器系） | 2002 | 8858 | 0 |

<a id="gprime-jidou-fuyou"></a>

### 児童扶養手当の受給者の、支給停止と現況届の提出状況を照会する（中級）

受給者番号で照会して、「支給区分」「現況届」「支給停止の有無」を読み取ります。

- **こんな時に:** 8月の現況届の時期に、まだ出していない方を洗い出すとき。
- **対象ウィンドウ:** `GPRIME`
- **見本CSV:** `samples/294_gprime_jifu.csv`（列: `受給者番号`）

**準備**

- 対象ウィンドウ「GPRIME」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `受給者照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「受給者番号」に「{{受給者番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「支給区分」の値を読む → $支給区分` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「現況届」の値を読む → $現況届` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「支給停止」の値を読む → $支給停止` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「児童扶養手当の受_{{受給者番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 受給者番号 |
| --- |
| J-0000101 |
| J-0000102 |

<a id="gprime-kenkou-shinsa"></a>

### 特別児童扶養手当などの認定結果をまとめて入力する（中級）

受給者番号・認定日・等級・支給開始月を入力して、認定の結果を登録します。

- **こんな時に:** 県から認定の結果が届き、まとめて入力するとき。
- **対象ウィンドウ:** `GPRIME`
- **見本CSV:** `samples/295_gprime_nintei.csv`（列: `受給者番号`・`認定日`・`等級`・`支給開始月`）

**準備**

- 対象ウィンドウ「GPRIME」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `認定結果入力` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「受給者番号」に「{{受給者番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「認定日」に「{{認定日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「等級」に「{{等級}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「支給開始月」に「{{支給開始月}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `認定の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「特別児童扶養手当_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 受給者番号 | 認定日 | 等級 | 支給開始月 |
| --- | --- | --- | --- |
| T-0000101 | 2026/10/10 | 1級 | 2026/11 |
| T-0000102 | 2026/10/10 | 2級 | 2026/11 |

<a id="gprime-jukyusha-list"></a>

### 受給者証の番号と有効期間を照会して、交付の一覧を作る（初級）

受給者番号で照会し、「受給者証番号」「有効期間の始め」「有効期間の終わり」を記録します。

- **こんな時に:** 受給者証を発送するときの、発送一覧と照らし合わせるのに。
- **対象ウィンドウ:** `GPRIME`
- **見本CSV:** `samples/296_gprime_list.csv`（列: `受給者番号`）

**準備**

- 対象ウィンドウ「GPRIME」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `受給者照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「受給者番号」に「{{受給者番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「受給者証番号」の値を読む → $受給者証番号` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「有効期間開始」の値を読む → $有効期間開始` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「有効期間終了」の値を読む → $有効期間終了` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「受給者証の番号と_{{受給者番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 受給者番号 |
| --- |
| 0000000101 |
| 0000000102 |

<a id="gprime-hearing-notice"></a>

### 支給決定の面談（聞き取り）の日程案内を、1人ずつ作る（初級）

氏名・面談の日時・場所・持ち物を、案内文の雛形に差し込んで保存します。

- **こんな時に:** 更新の聞き取り調査の日程を、対象の方に郵送で知らせるとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/297_gprime_hearing.csv`（列: `氏名`・`日時`・`場所`・`持ち物`）

**準備**

- Wordで雛形を作り、差し込む場所に 《氏名》・《日時》・《場所》・《持ち物》 と書いておく
- 雛形を「Wordテンプレート（*.dotx）」形式で C:\RPA作業\雛形\面談案内.dotx に保存する（開くたびに新しい文書になるので、雛形が汚れません）
- 保存先フォルダ C:\RPA作業\面談案内 を作っておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `雛形 C:\RPA作業\雛形\面談案内.dotx を用意してね（差し込む所に 《氏名》・《日時》・《場所》・《持ち物》 と書いておく）` |  |
| 2 | `RUN` アプリ起動 | `"C:\RPA作業\雛形\面談案内.dotx"` |  |
| 3 | `WAIT` 待機 | `5000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 5 | `GROUP_START` グループ | `《氏名》を置換` |  |
| 6 | `KEY` キー送信 | `^h` |  |
| 7 | `WAIT` 待機 | `1000` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `《氏名》` |  |
| 10 | `KEY` キー送信 | `%i` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{氏名}}` |  |
| 13 | `KEY` キー送信 | `%a` |  |
| 14 | `WAIT` 待機 | `1000` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 16 | `KEY` キー送信 | `{ESC}` |  |
| 17 | `WAIT` 待機 | `500` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_START` グループ | `《日時》を置換` |  |
| 20 | `KEY` キー送信 | `^h` |  |
| 21 | `WAIT` 待機 | `1000` |  |
| 22 | `KEY` キー送信 | `^a` |  |
| 23 | `TEXT` 文字列貼付 | `《日時》` |  |
| 24 | `KEY` キー送信 | `%i` |  |
| 25 | `KEY` キー送信 | `^a` |  |
| 26 | `TEXT` 文字列貼付 | `{{日時}}` |  |
| 27 | `KEY` キー送信 | `%a` |  |
| 28 | `WAIT` 待機 | `1000` |  |
| 29 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 30 | `KEY` キー送信 | `{ESC}` |  |
| 31 | `WAIT` 待機 | `500` |  |
| 32 | `GROUP_END` グループ終了 |  |  |
| 33 | `GROUP_START` グループ | `《場所》を置換` |  |
| 34 | `KEY` キー送信 | `^h` |  |
| 35 | `WAIT` 待機 | `1000` |  |
| 36 | `KEY` キー送信 | `^a` |  |
| 37 | `TEXT` 文字列貼付 | `《場所》` |  |
| 38 | `KEY` キー送信 | `%i` |  |
| 39 | `KEY` キー送信 | `^a` |  |
| 40 | `TEXT` 文字列貼付 | `{{場所}}` |  |
| 41 | `KEY` キー送信 | `%a` |  |
| 42 | `WAIT` 待機 | `1000` |  |
| 43 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 44 | `KEY` キー送信 | `{ESC}` |  |
| 45 | `WAIT` 待機 | `500` |  |
| 46 | `GROUP_END` グループ終了 |  |  |
| 47 | `GROUP_START` グループ | `《持ち物》を置換` |  |
| 48 | `KEY` キー送信 | `^h` |  |
| 49 | `WAIT` 待機 | `1000` |  |
| 50 | `KEY` キー送信 | `^a` |  |
| 51 | `TEXT` 文字列貼付 | `《持ち物》` |  |
| 52 | `KEY` キー送信 | `%i` |  |
| 53 | `KEY` キー送信 | `^a` |  |
| 54 | `TEXT` 文字列貼付 | `{{持ち物}}` |  |
| 55 | `KEY` キー送信 | `%a` |  |
| 56 | `WAIT` 待機 | `1000` |  |
| 57 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「Microsoft Word」が出たらEnterキー→そのまま続行` |  |
| 58 | `KEY` キー送信 | `{ESC}` |  |
| 59 | `WAIT` 待機 | `500` |  |
| 60 | `GROUP_END` グループ終了 |  |  |
| 61 | `GROUP_START` グループ | `保存して閉じる` |  |
| 62 | `KEY` キー送信 | `{F12}` |  |
| 63 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 64 | `TEXT` 文字列貼付 | `C:\RPA作業\面談案内\面談案内_{{氏名}}.docx` |  |
| 65 | `KEY` キー送信 | `{ENTER}` |  |
| 66 | `WAIT` 待機 | `2000` |  |
| 67 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 68 | `KEY` キー送信 | `^w` |  |
| 69 | `WAIT` 待機 | `1500` |  |
| 70 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 差し込む所を増やすときは「《…》を置換」のグループを複製して、《…》とCSVの列名を変えます
- 保存先とファイル名は「保存して閉じる」の TEXT で変えます

**応用・発見のヒント**

- 「Word の文書をまとめて PDF にする」と組み合わせると、PDF でそろえられます

**見本CSV（先頭3行）**

| 氏名 | 日時 | 場所 | 持ち物 |
| --- | --- | --- | --- |
| 見本 太郎 | 2026/11/10 10:00 | 市役所 2階 相談室 | 受給者証・印鑑 |
| 試験 花子 | 2026/11/10 13:30 | ご自宅へ伺います | 受給者証 |

## 生活保護システム

<a id="seiho-soudan"></a>

### 面接相談の記録をまとめて入力する（中級）

相談日・相談者・世帯の人数・相談の内容・対応の結果を入力して、面接相談の記録を登録します。

- **こんな時に:** 窓口で受けた相談の記録を、その日のうちにまとめて入力するとき。
- **対象ウィンドウ:** `生活保護`
- **見本CSV:** `samples/356_seiho_soudan.csv`（列: `相談日`・`相談者`・`世帯人数`・`内容`・`結果`）

**準備**

- 対象ウィンドウ「生活保護」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `面接相談` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「相談日」に「{{相談日}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「相談者」に「{{相談者}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「世帯人数」に「{{世帯人数}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「相談内容」に「{{内容}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「対応結果」に「{{結果}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `相談の記録を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「面接相談の記録を_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 相談日 | 相談者 | 世帯人数 | 内容 | 結果 |
| --- | --- | --- | --- | --- |
| 2026/10/15 | 見本 太郎 | 1 | 失業して家賃が払えない | 申請受付 |
| 2026/10/15 | 試験 花子 | 2 | 医療費の相談 | 他法他施策を案内 |

<a id="seiho-shuunyu"></a>

### 毎月の収入申告（就労収入・年金）をまとめて入力する（中級）

ケース番号・対象月・収入の種類・収入額・必要経費を入力して、収入の認定を登録します。

- **こんな時に:** 毎月届く給与明細や収入申告書を、ケースごとに入力するとき。
- **対象ウィンドウ:** `生活保護`
- **見本CSV:** `samples/357_seiho_shuunyu.csv`（列: `ケース番号`・`対象月`・`収入の種類`・`収入額`・`必要経費`）

**準備**

- 対象ウィンドウ「生活保護」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `収入認定` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「ケース番号」に「{{ケース番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「対象月」に「{{対象月}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「収入種類」に「{{収入の種類}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「収入額」に「{{収入額}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「必要経費」に「{{必要経費}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `収入額を、申告書と照らし合わせてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「毎月の収入申告（_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| ケース番号 | 対象月 | 収入の種類 | 収入額 | 必要経費 |
| --- | --- | --- | --- | --- |
| S-0101 | 2026/09 | 就労収入 | 85000 | 3000 |
| S-0102 | 2026/09 | 年金 | 64000 | 0 |

<a id="seiho-kiroku"></a>

### 家庭訪問の記録（ケース記録）をまとめて入力する（初級）

ケース番号・訪問日・訪問の種類・記録の内容を入力して、ケース記録を登録します。

- **こんな時に:** 1日に何件も訪問したあと、記録をまとめて入力するとき。
- **対象ウィンドウ:** `生活保護`
- **見本CSV:** `samples/358_seiho_kiroku.csv`（列: `ケース番号`・`訪問日`・`種類`・`記録`）

**準備**

- 対象ウィンドウ「生活保護」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `ケース記録` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「ケース番号」に「{{ケース番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「訪問日」に「{{訪問日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「訪問種類」に「{{種類}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「記録内容」に「{{記録}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `ケース記録を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「家庭訪問の記録（_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| ケース番号 | 訪問日 | 種類 | 記録 |
| --- | --- | --- | --- |
| S-0101 | 2026/10/14 | 定期訪問 | 体調は安定。求職活動を続けている。 |
| S-0102 | 2026/10/14 | 臨時訪問 | 入院の予定あり。医療要否意見書を依頼。 |

<a id="seiho-houmon-plan"></a>

### ケースごとの訪問の格付けと、前回の訪問日を照会する（初級）

ケース番号で照会して、「訪問格付け」「前回の訪問日」「次の訪問予定」を記録します。

- **こんな時に:** 月の訪問計画を立てる前に、訪問が遅れているケースを確かめるとき。
- **対象ウィンドウ:** `生活保護`
- **見本CSV:** `samples/359_seiho_plan.csv`（列: `ケース番号`）

**準備**

- 対象ウィンドウ「生活保護」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `ケース照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「ケース番号」に「{{ケース番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「格付け」の値を読む → $格付け` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「前回訪問日」の値を読む → $前回訪問日` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「次回予定」の値を読む → $次回予定` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「ケースごとの訪問_{{ケース番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| ケース番号 |
| --- |
| S-0101 |
| S-0102 |

<a id="seiho-iryou-ken"></a>

### 医療券・調剤券をまとめて発行する（中級）

ケース番号・医療機関・診療の月・入院か外来かを入力して、医療券を発行します。

- **こんな時に:** 医療要否意見書が戻ってきて、医療券を発行するとき。
- **対象ウィンドウ:** `生活保護`
- **見本CSV:** `samples/360_seiho_iryouken.csv`（列: `ケース番号`・`医療機関`・`診療月`・`区分`）

**準備**

- 対象ウィンドウ「生活保護」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `医療券発行` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「ケース番号」に「{{ケース番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「医療機関」に「{{医療機関}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「診療月」に「{{診療月}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「入院外来」に「{{区分}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `発行の内容を確かめてね⏎OKなら［▶ 続行］で「発行」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `発行` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「医療券・調剤券を_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| ケース番号 | 医療機関 | 診療月 | 区分 |
| --- | --- | --- | --- |
| S-0101 | 試験市民病院 | 2026/10 | 外来 |
| S-0102 | 見本クリニック | 2026/10 | 入院 |

<a id="seiho-hogohi"></a>

### ケースごとの保護費の月額と、扶助の内訳を照会する（初級）

ケース番号で照会して、「生活扶助」「住宅扶助」「支給額の合計」を記録します。

- **こんな時に:** 基準の改定や、世帯の変更のあとに支給額を確かめるとき。
- **対象ウィンドウ:** `生活保護`
- **見本CSV:** `samples/361_seiho_hogohi.csv`（列: `ケース番号`）

**準備**

- 対象ウィンドウ「生活保護」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `保護費照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「ケース番号」に「{{ケース番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「生活扶助」の値を読む → $生活扶助` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「住宅扶助」の値を読む → $住宅扶助` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「支給額合計」の値を読む → $支給額` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「ケースごとの保護_{{ケース番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| ケース番号 |
| --- |
| S-0101 |
| S-0102 |

## 基幹系：国保

<a id="kikan-kokuho-shikaku"></a>

### 被保険者の資格状況を連続照会して記録（初級）

被保険者記号番号を1件ずつ資格照会し、画面を証跡として保存します。読み取りグループを有効化すると「資格状態」「資格喪失日」も実行結果CSVに一覧で残せます。入力・登録はしない見るだけのロボットです。

- **こんな時に:** 国保の資格点検、他制度への加入確認、保険証（資格確認書）の発行前チェック。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/24_kokuho_shikaku.csv`（列: `被保険者記号番号`・`氏名カナ`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 資格照会の画面を開いておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `資格照会の画面を開いてから▶実行してね。見るだけのロボットだよ` |  |
| 2 | `GROUP_START` グループ | `被保険者番号欄にカーソルを置く` |  |
| 3 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 4 | `CONFIRM` 確認ポイント（人が確認） | `被保険者記号番号の入力欄をクリックしてから［▶ 続行］を押してね（{{氏名カナ}}）` |  |
| 5 | `GROUP_END` グループ終了 |  |  |
| 6 | `KEY` キー送信 | `^a` |  |
| 7 | `CSV` CSV列を貼付 | `1` |  |
| 8 | `KEY` キー送信 | `{ENTER}` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `GROUP_START` グループ | `「資格状態」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 13 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 14 | `KEY` キー送信 | `^a` |  |
| 15 | `COPY` コピーして変数へ | `資格状態` |  |
| 16 | `GROUP_END` グループ終了 |  |  |
| 17 | `GROUP_START` グループ | `「資格喪失日」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 18 | `CLICK_POS` 座標でクリック | `座標(600, 280)をクリック` |  |
| 19 | `KEY` キー送信 | `^a` |  |
| 20 | `COPY` コピーして変数へ | `資格喪失日` |  |
| 21 | `GROUP_END` グループ終了 |  |  |
| 22 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「国保資格_{{被保険者記号番号}}」（ウィンドウ）` |  |
| 23 | `CLICK_NAME` 名前でクリック | `戻る` | 無効（調整してから有効化） |
| 24 | `WAIT` 待機 | `1500` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 照会後に検索画面へ戻るボタンがある場合は、無効化されている CLICK_NAME「戻る」をボタン名に合わせて有効化します

**応用・発見のヒント**

- 結果CSVを Excel で「資格状態」でフィルターすれば、喪失者だけの一覧がすぐできます
- 照会だけのロボットは失敗しても害がないので、基幹系システムで RPA を始める最初の1本に最適です

**見本CSV（先頭3行）**

| 被保険者記号番号 | 氏名カナ |
| --- | --- |
| 0000001 | ミホン タロウ |
| 0000002 | シケン ハナコ |
| 9999999 | ソンザイシナイ バンゴウ |

<a id="kikan-kokuho-kogaku"></a>

### 高額療養費の支給申請を一括入力（中級）

受け付けた高額療養費の申請書（診療年月・医療機関・自己負担額・申請日）を、確認ポイントをはさみながら1件ずつ入力して登録します。登録後の受付番号も読み取れます。

- **こんな時に:** 月初にまとまって届く申請書の入力。紙の申請書を Excel に打ち込んで CSV 保存してから流すと、入力ミスの確認も Excel 側でできます。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/25_kokuho_kogaku.csv`（列: `被保険者記号番号`・`診療年月`・`医療機関名`・`自己負担額`・`申請日`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 高額療養費の申請入力画面の開き方（ボタン名）を確認し、CLICK_NAME「新規申請」を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `新規申請` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `被保険者番号欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `被保険者記号番号の欄をクリックしてから［▶ 続行］を押してね（{{被保険者記号番号}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `GROUP_START` グループ | `申請内容の入力` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `CSV` CSV列を貼付 | `1` |  |
| 10 | `KEY` キー送信 | `{TAB}` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{診療年月}}` |  |
| 13 | `KEY` キー送信 | `{TAB}` |  |
| 14 | `KEY` キー送信 | `^a` |  |
| 15 | `TEXT` 文字列貼付 | `{{医療機関名}}` |  |
| 16 | `KEY` キー送信 | `{TAB}` |  |
| 17 | `KEY` キー送信 | `^a` |  |
| 18 | `CSV` CSV列を貼付 | `4` |  |
| 19 | `KEY` キー送信 | `{TAB}` |  |
| 20 | `KEY` キー送信 | `^a` |  |
| 21 | `TEXT` 文字列貼付 | `{{申請日}}` |  |
| 22 | `GROUP_END` グループ終了 |  |  |
| 23 | `CONFIRM` 確認ポイント（人が確認） | `診療年月 {{診療年月}}・自己負担額 {{自己負担額}} 円で合っているか確認してね。OKなら［▶ 続行］で登録するよ` |  |
| 24 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 25 | `WAIT` 待機 | `2000` |  |
| 26 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 27 | `WAIT_FOR` ウィンドウ出現待ち | `「確認」を最大15秒待つ → Enterキー` |  |
| 28 | `WAIT` 待機 | `1500` |  |
| 29 | `GROUP_START` グループ | `「受付番号」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 30 | `CLICK_POS` 座標でクリック | `座標(600, 180)をクリック` |  |
| 31 | `KEY` キー送信 | `^a` |  |
| 32 | `COPY` コピーして変数へ | `受付番号` |  |
| 33 | `GROUP_END` グループ終了 |  |  |
| 34 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「高額療養費_{{被保険者記号番号}}_{…」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 金額欄が「円」区切りの入力を受け付けない場合は、CSVの金額をカンマなしの数字にします

**応用・発見のヒント**

- 登録前の確認ポイントに {{自己負担額}} を表示しているので、紙の申請書と見比べながら進められます
- 結果CSVの「受付番号」を受付簿にそのまま貼り付ければ、受付簿づくりも同時に終わります

**見本CSV（先頭3行）**

| 被保険者記号番号 | 診療年月 | 医療機関名 | 自己負担額 | 申請日 |
| --- | --- | --- | --- | --- |
| 0000001 | 令和8年7月 | 見本市民病院 | 98000 | 2026/10/01 |
| 0000002 | 令和8年7月 | 試験クリニック | 57600 | 2026/10/01 |
| 0000003 | 令和8年8月 | 練習整形外科 | 80100 | 2026/10/02 |

<a id="kikan-kokuho-shisan"></a>

### 国保税（料）の試算を連続で行い、税額を一覧化（中級）

世帯人数・所得などの条件を試算画面に入れて計算し、年税額を読み取ります。条件を変えたパターンをCSVに並べれば、比較表が自動でできあがります。

- **こんな時に:** 窓口や電話での「国保税はいくらになる？」への事前準備、税率改定の影響試算、説明資料づくり。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/26_kokuho_shisan.csv`（列: `パターン`・`世帯人数`・`総所得金額`・`介護分対象人数`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 国保税（料）の試算画面を開いておく
- 読み取りグループ「年税額」を📍で合わせて有効化する（これが一覧の答えになります）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `世帯人数欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `世帯人数の入力欄をクリックしてから［▶ 続行］を押してね（{{パターン}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `TEXT` 文字列貼付 | `{{世帯人数}}` |  |
| 7 | `KEY` キー送信 | `{TAB}` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `{{総所得金額}}` |  |
| 10 | `KEY` キー送信 | `{TAB}` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{介護分対象人数}}` |  |
| 13 | `CLICK_NAME` 名前でクリック | `計算` |  |
| 14 | `WAIT` 待機 | `1500` |  |
| 15 | `GROUP_START` グループ | `「年税額」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 16 | `CLICK_POS` 座標でクリック | `座標(600, 300)をクリック` |  |
| 17 | `KEY` キー送信 | `^a` |  |
| 18 | `COPY` コピーして変数へ | `年税額` |  |
| 19 | `GROUP_END` グループ終了 |  |  |
| 20 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「国保試算_{{ROW}}_{{パターン}…」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 試算画面の入力項目が違う場合は、CSVの列とTEXTを増減します

**応用・発見のヒント**

- 「所得を10万円刻みで並べたCSV」を流すと、所得と税額の早見表ができます
- 試算ボタンを押すだけで登録しないので、本番データに影響しません

**見本CSV（先頭3行）**

| パターン | 世帯人数 | 総所得金額 | 介護分対象人数 |
| --- | --- | --- | --- |
| 単身・所得100万 | 1 | 1000000 | 0 |
| 単身・所得200万 | 1 | 2000000 | 0 |
| 夫婦・所得300万 | 2 | 3000000 | 1 |

<a id="kikan-kokuho-ido"></a>

### 資格の取得・喪失（異動）届を一括入力（中級）

宛名番号で対象者を開き、異動区分（取得・喪失）・異動日・届出日・事由を入力して登録します。登録前に届出書と見比べる確認ポイントつきです。

- **こんな時に:** 社会保険の加入・脱退にともなう国保の異動届が、月初にまとまって届くとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/138_kokuho_ido.csv`（列: `宛名番号`・`異動区分`・`異動日`・`届出日`・`事由`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 国保の資格異動の画面の開き方を確認し、CLICK_NAME「資格異動」を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `資格異動` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{宛名番号}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `TEXT` 文字列貼付 | `{{宛名番号}}` |  |
| 9 | `KEY` キー送信 | `{ENTER}` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 12 | `KEY` キー送信 | `{TAB}` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `TEXT` 文字列貼付 | `{{異動区分}}` |  |
| 15 | `KEY` キー送信 | `{TAB}` |  |
| 16 | `KEY` キー送信 | `^a` |  |
| 17 | `TEXT` 文字列貼付 | `{{異動日}}` |  |
| 18 | `KEY` キー送信 | `{TAB}` |  |
| 19 | `KEY` キー送信 | `^a` |  |
| 20 | `TEXT` 文字列貼付 | `{{届出日}}` |  |
| 21 | `KEY` キー送信 | `{TAB}` |  |
| 22 | `KEY` キー送信 | `^a` |  |
| 23 | `TEXT` 文字列貼付 | `{{事由}}` |  |
| 24 | `CONFIRM` 確認ポイント（人が確認） | `{{異動区分}}（{{事由}}）・異動日 {{異動日}} で合っているか、届出書と見比べてね。OKなら［▶ 続行］で登録するよ` |  |
| 25 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 26 | `WAIT` 待機 | `2000` |  |
| 27 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 28 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「国保異動_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 結果CSVの日時と画面の画像は、異動処理の点検（ダブルチェック）にそのまま使えます

**見本CSV（先頭3行）**

| 宛名番号 | 異動区分 | 異動日 | 届出日 | 事由 |
| --- | --- | --- | --- | --- |
| 1000001 | 取得 | 2026/09/30 | 2026/10/05 | 社会保険離脱 |
| 1000002 | 喪失 | 2026/10/01 | 2026/10/06 | 社会保険加入 |

<a id="kikan-kokuho-gendo"></a>

### 限度額適用認定の申請を入力して、証の番号を記録（中級）

限度額適用認定の申請（申請日・適用開始日・所得区分）を入力して登録し、交付される認定証の番号を読み取って結果CSVに残します。

- **こんな時に:** 入院の予定がある人の申請を、窓口や郵送でまとめて受け付けたとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/139_kokuho_gendo.csv`（列: `宛名番号`・`申請日`・`適用開始日`・`所得区分`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 限度額適用認定の申請画面の開き方を確認し、CLICK_NAME「限度額認定」を合わせる
- 読み取りグループ「認定証番号」を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `限度額認定` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{宛名番号}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `TEXT` 文字列貼付 | `{{宛名番号}}` |  |
| 9 | `KEY` キー送信 | `{TAB}` |  |
| 10 | `KEY` キー送信 | `^a` |  |
| 11 | `TEXT` 文字列貼付 | `{{申請日}}` |  |
| 12 | `KEY` キー送信 | `{TAB}` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `TEXT` 文字列貼付 | `{{適用開始日}}` |  |
| 15 | `KEY` キー送信 | `{TAB}` |  |
| 16 | `KEY` キー送信 | `^a` |  |
| 17 | `TEXT` 文字列貼付 | `{{所得区分}}` |  |
| 18 | `CONFIRM` 確認ポイント（人が確認） | `{{所得区分}}・適用開始 {{適用開始日}} で合っているか確認してね。OKなら［▶ 続行］で登録するよ` |  |
| 19 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 20 | `WAIT` 待機 | `2000` |  |
| 21 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 22 | `WAIT_FOR` ウィンドウ出現待ち | `「確認」を最大15秒待つ → Enterキー` |  |
| 23 | `WAIT` 待機 | `1500` |  |
| 24 | `GROUP_START` グループ | `「認定証番号」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 25 | `CLICK_POS` 座標でクリック | `座標(600, 180)をクリック` |  |
| 26 | `KEY` キー送信 | `^a` |  |
| 27 | `COPY` コピーして変数へ | `認定証番号` |  |
| 28 | `GROUP_END` グループ終了 |  |  |
| 29 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「限度額認定_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 結果CSVの認定証番号を使って、Word テンプレートで送付文を作れます

**見本CSV（先頭3行）**

| 宛名番号 | 申請日 | 適用開始日 | 所得区分 |
| --- | --- | --- | --- |
| 1000001 | 2026/10/07 | 2026/10/01 | 区分ウ |
| 1000003 | 2026/10/08 | 2026/10/01 | 区分エ |

<a id="kikan-kokuho-kozan"></a>

### 出産育児一時金・葬祭費の支給申請をまとめて入力する（中級）

被保険者記号番号・申請の種類・事由の日・申請者・振込先を入力して、支給申請を登録します。

- **こんな時に:** 出産や葬祭の申請が窓口でまとめて受け付けられたとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/298_kokuho_kozan.csv`（列: `被保険者記号番号`・`種類`・`事由の日`・`申請者`・`振込先口座`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `給付申請` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「被保険者記号番号」に「{{被保険者記号番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「給付の種類」に「{{種類}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「事由発生日」に「{{事由の日}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「申請者」に「{{申請者}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「振込先」に「{{振込先口座}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `申請の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「出産育児一時金・_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 被保険者記号番号 | 種類 | 事由の日 | 申請者 | 振込先口座 |
| --- | --- | --- | --- | --- |
| 試-0000101 | 出産育児一時金 | 2026/10/01 | 見本 花子 | 0000-001-0000001 |
| 試-0000102 | 葬祭費 | 2026/10/05 | 試験 太郎 | 0000-002-0000002 |

<a id="kikan-kokuho-gemmen"></a>

### 国保税（料）の減免申請を入力して、減免額を記録する（上級）

宛名番号・申請日・減免の事由・前年と今年の見込み所得を入力し、登録後に表示される減免額を読み取ります。

- **こんな時に:** 失業・災害・収入の急な減少で、国保税の減免を受け付けたとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/299_kokuho_gemmen.csv`（列: `宛名番号`・`申請日`・`事由`・`前年所得`・`見込み所得`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `減免申請` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「申請日」に「{{申請日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「減免事由」に「{{事由}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「前年所得」に「{{前年所得}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「見込所得」に「{{見込み所得}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `減免の事由と金額を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `WAIT` 待機 | `1000` |  |
| 13 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「減免額」の値を読む → $減免額` |  |
| 14 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「国保税（料）の減_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 宛名番号 | 申請日 | 事由 | 前年所得 | 見込み所得 |
| --- | --- | --- | --- | --- |
| 000000000101 | 2026/10/15 | 失業 | 3200000 | 900000 |
| 000000000102 | 2026/10/15 | 事業の休止 | 2500000 | 600000 |

<a id="kikan-kokuho-koujo"></a>

### 国保の加入期間と、年間に払った税額を照会する（年末調整・確定申告の問い合わせ用）（初級）

宛名番号と年で照会し、「加入期間」「年間の納付額」を読み取って記録します。

- **こんな時に:** 年末調整や確定申告の時期に、社会保険料控除の金額を聞かれたとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/300_kokuho_koujo.csv`（列: `宛名番号`・`年`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `納付額照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「加入期間」の値を読む → $加入期間` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「年間納付額」の値を読む → $年間納付額` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「国保の加入期間と_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 宛名番号 | 年 |
| --- | --- |
| 000000000101 | 2025 |
| 000000000103 | 2025 |

<a id="kikan-kokuho-ryouyouhi"></a>

### 療養費（はり・きゅう、補装具など）の支給申請を入力する（中級）

被保険者記号番号・療養の種類・施術期間・費用の額を入力して、療養費の申請を登録します。

- **こんな時に:** 療養費の申請書が窓口や郵送で届いたとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/301_kokuho_ryouyou.csv`（列: `被保険者記号番号`・`療養の種類`・`期間の始め`・`期間の終わり`・`費用の額`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `療養費申請` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「被保険者記号番号」に「{{被保険者記号番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「療養の種類」に「{{療養の種類}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「期間開始」に「{{期間の始め}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「期間終了」に「{{期間の終わり}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「費用額」に「{{費用の額}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `療養費の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「療養費（はり・き_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 被保険者記号番号 | 療養の種類 | 期間の始め | 期間の終わり | 費用の額 |
| --- | --- | --- | --- | --- |
| 試-0000101 | はり・きゅう | 2026/09/01 | 2026/09/30 | 12000 |
| 試-0000104 | 治療用装具 | 2026/09/10 | 2026/09/10 | 38000 |

<a id="kikan-kokuho-tokutei"></a>

### 特定健診の受診券番号と受診の有無を照会する（初級）

被保険者記号番号で照会し、「受診券番号」「受診日」「受診機関」を記録します。

- **こんな時に:** 健診を受けていない方に、受診をすすめる案内を出す前に。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/302_kokuho_tokutei.csv`（列: `被保険者記号番号`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `特定健診` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「被保険者記号番号」に「{{被保険者記号番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「受診券番号」の値を読む → $受診券番号` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「受診日」の値を読む → $受診日` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「受診機関」の値を読む → $受診機関` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「特定健診の受診券_{{被保険者記号番号}…」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 被保険者記号番号 |
| --- |
| 試-0000101 |
| 試-0000102 |

## 基幹系：介護保険

<a id="kikan-kaigo-nintei"></a>

### 要介護認定申請の受付入力（中級）

新規・更新・区分変更の認定申請を、申請日・申請区分・主治医・医療機関の順に入力して受付登録します。登録前に人の確認をはさみます。

- **こんな時に:** 窓口・郵送でまとまって届いた認定申請書の入力。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/27_kaigo_nintei.csv`（列: `被保険者番号`・`申請日`・`申請区分`・`主治医`・`医療機関`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 認定申請の受付画面の開き方を確認し、CLICK_NAME「申請受付」を合わせる
- 申請区分がプルダウンの場合は、TEXT ではなく KEY（{DOWN} など）で選ぶよう直す

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `申請受付` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `被保険者番号欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `被保険者番号の欄をクリックしてから［▶ 続行］を押してね（{{被保険者番号}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `GROUP_START` グループ | `申請内容の入力` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `CSV` CSV列を貼付 | `1` |  |
| 10 | `KEY` キー送信 | `{TAB}` |  |
| 11 | `KEY` キー送信 | `^a` |  |
| 12 | `TEXT` 文字列貼付 | `{{申請日}}` |  |
| 13 | `KEY` キー送信 | `{TAB}` |  |
| 14 | `TEXT` 文字列貼付 | `{{申請区分}}` |  |
| 15 | `KEY` キー送信 | `{TAB}` |  |
| 16 | `KEY` キー送信 | `^a` |  |
| 17 | `TEXT` 文字列貼付 | `{{主治医}}` |  |
| 18 | `KEY` キー送信 | `{TAB}` |  |
| 19 | `KEY` キー送信 | `^a` |  |
| 20 | `TEXT` 文字列貼付 | `{{医療機関}}` |  |
| 21 | `GROUP_END` グループ終了 |  |  |
| 22 | `CONFIRM` 確認ポイント（人が確認） | `申請区分「{{申請区分}}」・主治医「{{主治医}}」で合っているか確認してね。OKなら［▶ 続行］で受付するよ` |  |
| 23 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 24 | `WAIT` 待機 | `2000` |  |
| 25 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 26 | `WAIT_FOR` ウィンドウ出現待ち | `「確認」を最大15秒待つ → Enterキー` |  |
| 27 | `WAIT` 待機 | `1500` |  |
| 28 | `GROUP_START` グループ | `「申請受付番号」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 29 | `CLICK_POS` 座標でクリック | `座標(600, 180)をクリック` |  |
| 30 | `KEY` キー送信 | `^a` |  |
| 31 | `COPY` コピーして変数へ | `申請受付番号` |  |
| 32 | `GROUP_END` グループ終了 |  |  |
| 33 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「認定申請_{{被保険者番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 申請区分ごとにCSVを分けて流すと、確認ポイントでの見落としが減ります
- 受付番号を読み取れば、調査員の割り振り表の元データになります

**見本CSV（先頭3行）**

| 被保険者番号 | 申請日 | 申請区分 | 主治医 | 医療機関 |
| --- | --- | --- | --- | --- |
| 0000101 | 2026/10/01 | 新規 | 見本 一郎 | 見本市民病院 |
| 0000102 | 2026/10/01 | 更新 | 試験 次郎 | 試験クリニック |
| 0000103 | 2026/10/02 | 区分変更 | 練習 三郎 | 練習内科医院 |

<a id="kikan-kaigo-yuko"></a>

### 認定の有効期間を照会して更新案内リストを作る（初級）

被保険者番号を1件ずつ照会し、要介護度と有効期間の終了日を読み取ります。結果CSVを終了日で並べ替えれば、更新申請の案内を出す相手の一覧になります。

- **こんな時に:** 更新勧奨の対象者抽出、ケアマネからの問い合わせ対応の準備。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/28_kaigo_yuko.csv`（列: `被保険者番号`・`氏名カナ`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 認定情報の照会画面を開いておく
- 読み取りグループ「要介護度」「有効期間終了日」を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `被保険者番号欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `被保険者番号の入力欄をクリックしてから［▶ 続行］を押してね（{{氏名カナ}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `CSV` CSV列を貼付 | `1` |  |
| 7 | `KEY` キー送信 | `{ENTER}` |  |
| 8 | `WAIT` 待機 | `2000` |  |
| 9 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `GROUP_START` グループ | `「要介護度」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 12 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `COPY` コピーして変数へ | `要介護度` |  |
| 15 | `GROUP_END` グループ終了 |  |  |
| 16 | `GROUP_START` グループ | `「有効期間終了日」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 17 | `CLICK_POS` 座標でクリック | `座標(600, 280)をクリック` |  |
| 18 | `KEY` キー送信 | `^a` |  |
| 19 | `COPY` コピーして変数へ | `有効期間終了日` |  |
| 20 | `GROUP_END` グループ終了 |  |  |
| 21 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「認定照会_{{被保険者番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 結果CSVを Excel で開き、有効期間終了日が60日以内の行だけをフィルターすれば、そのまま案内文の差し込み元になります（Word テンプレートと組み合わせ）

**見本CSV（先頭3行）**

| 被保険者番号 | 氏名カナ |
| --- | --- |
| 0000101 | ミホン タロウ |
| 0000102 | シケン ハナコ |
| 0000103 | レンシュウ イチロウ |

<a id="kikan-kaigo-futan"></a>

### 負担限度額認定の更新申請を一括入力（中級）

毎年夏に集中する負担限度額認定（食費・居住費の軽減）の更新申請を、申請日・預貯金額・認定段階の順に入力して登録します。

- **こんな時に:** 更新時期の大量入力。預貯金額の確認が要るので、登録前の確認ポイントで通帳の写しと見比べられるようにしています。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/29_kaigo_futan.csv`（列: `被保険者番号`・`申請日`・`預貯金額`・`認定段階`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 負担限度額認定の申請入力画面の開き方を確認し、CLICK_NAME「新規申請」を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `新規申請` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `被保険者番号欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `被保険者番号の欄をクリックしてから［▶ 続行］を押してね（{{被保険者番号}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `CSV` CSV列を貼付 | `1` |  |
| 9 | `KEY` キー送信 | `{TAB}` |  |
| 10 | `KEY` キー送信 | `^a` |  |
| 11 | `TEXT` 文字列貼付 | `{{申請日}}` |  |
| 12 | `KEY` キー送信 | `{TAB}` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `TEXT` 文字列貼付 | `{{預貯金額}}` |  |
| 15 | `KEY` キー送信 | `{TAB}` |  |
| 16 | `TEXT` 文字列貼付 | `{{認定段階}}` |  |
| 17 | `CONFIRM` 確認ポイント（人が確認） | `預貯金額 {{預貯金額}} 円・{{認定段階}} で合っているか、添付書類と見比べてね。OKなら［▶ 続行］で登録するよ` |  |
| 18 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 19 | `WAIT` 待機 | `2000` |  |
| 20 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 21 | `WAIT_FOR` ウィンドウ出現待ち | `「確認」を最大15秒待つ → Enterキー` |  |
| 22 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「負担限度額_{{被保険者番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 認定段階がプルダウンの場合は KEY で選ぶよう直します

**応用・発見のヒント**

- 決定通知の発送準備まで一気に進めたいときは、登録後の SCREENSHOT を決定一覧の代わりに使えます

**見本CSV（先頭3行）**

| 被保険者番号 | 申請日 | 預貯金額 | 認定段階 |
| --- | --- | --- | --- |
| 0000101 | 2026/07/01 | 450000 | 第2段階 |
| 0000102 | 2026/07/01 | 1200000 | 第3段階① |
| 0000103 | 2026/07/02 | 300000 | 第1段階 |

<a id="kikan-kaigo-hokenryo"></a>

### 介護保険料の所得段階と年額を照会して記録（初級）

宛名番号で介護保険料を照会し、所得段階・年額・徴収方法を読み取って画面を保存します。見るだけのロボットです。

- **こんな時に:** 保険料の問い合わせへの回答準備や、減免の相談前の確認に。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/140_kaigo_hokenryo.csv`（列: `宛名番号`・`氏名カナ`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 保険料の照会画面を開いておく
- 読み取りグループ「所得段階」「年額」「徴収方法」を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{氏名カナ}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `TEXT` 文字列貼付 | `{{宛名番号}}` |  |
| 7 | `KEY` キー送信 | `{ENTER}` |  |
| 8 | `WAIT` 待機 | `2000` |  |
| 9 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `GROUP_START` グループ | `「所得段階」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 12 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `COPY` コピーして変数へ | `所得段階` |  |
| 15 | `GROUP_END` グループ終了 |  |  |
| 16 | `GROUP_START` グループ | `「年額」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 17 | `CLICK_POS` 座標でクリック | `座標(600, 280)をクリック` |  |
| 18 | `KEY` キー送信 | `^a` |  |
| 19 | `COPY` コピーして変数へ | `年額` |  |
| 20 | `GROUP_END` グループ終了 |  |  |
| 21 | `GROUP_START` グループ | `「徴収方法」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 22 | `CLICK_POS` 座標でクリック | `座標(600, 310)をクリック` |  |
| 23 | `KEY` キー送信 | `^a` |  |
| 24 | `COPY` コピーして変数へ | `徴収方法` |  |
| 25 | `GROUP_END` グループ終了 |  |  |
| 26 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「介護保険料_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 結果CSVを所得段階で並べ替えると、段階ごとの人数がすぐ分かります

**見本CSV（先頭3行）**

| 宛名番号 | 氏名カナ |
| --- | --- |
| 1000001 | ミホン タロウ |
| 1000002 | シケン ハナコ |

<a id="kikan-kaigo-careplan"></a>

### 居宅サービス計画作成依頼の届出を一括登録（中級）

ケアマネジャーの事業所から届いた「居宅サービス計画作成依頼届出書」の内容（届出日・事業所番号・計画の開始日）を、被保険者ごとに登録します。

- **こんな時に:** 事業所の変更や新規の依頼届が、月末にまとめて届いたとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/141_kaigo_careplan.csv`（列: `被保険者番号`・`届出日`・`事業所番号`・`計画開始日`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 届出の登録画面の開き方を確認し、CLICK_NAME「計画作成依頼」を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `計画作成依頼` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `被保険者番号欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `被保険者番号の欄をクリックしてから［▶ 続行］を押してね（{{被保険者番号}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `TEXT` 文字列貼付 | `{{被保険者番号}}` |  |
| 9 | `KEY` キー送信 | `{ENTER}` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 12 | `KEY` キー送信 | `{TAB}` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `TEXT` 文字列貼付 | `{{届出日}}` |  |
| 15 | `KEY` キー送信 | `{TAB}` |  |
| 16 | `KEY` キー送信 | `^a` |  |
| 17 | `TEXT` 文字列貼付 | `{{事業所番号}}` |  |
| 18 | `WAIT` 待機 | `800` |  |
| 19 | `KEY` キー送信 | `{TAB}` |  |
| 20 | `KEY` キー送信 | `^a` |  |
| 21 | `TEXT` 文字列貼付 | `{{計画開始日}}` |  |
| 22 | `CONFIRM` 確認ポイント（人が確認） | `事業所番号 {{事業所番号}}・開始 {{計画開始日}} で合っているか、届出書と見比べてね。OKなら［▶ 続行］で登録するよ` |  |
| 23 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 24 | `WAIT` 待機 | `2000` |  |
| 25 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 26 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「計画作成依頼_{{被保険者番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 事業所番号の打ち間違いはエラーで止まるので、エラー行CSVで見直せます

**見本CSV（先頭3行）**

| 被保険者番号 | 届出日 | 事業所番号 | 計画開始日 |
| --- | --- | --- | --- |
| 0000000001 | 2026/10/01 | 1234567890 | 2026/10/01 |
| 0000000002 | 2026/10/02 | 1234567891 | 2026/11/01 |

<a id="kikan-kaigo-jusho"></a>

### 住所地特例の施設入所・退所の届出をまとめて入力する（中級）

被保険者番号・届出の種類・施設名・入所（退所）日を入力して登録します。

- **こんな時に:** 他の市町村の施設に入所した方の、住所地特例の届出を受けたとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/303_kaigo_jusho.csv`（列: `被保険者番号`・`種類`・`施設名`・`日付`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `住所地特例` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「被保険者番号」に「{{被保険者番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「届出種類」に「{{種類}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「施設名」に「{{施設名}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「異動日」に「{{日付}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `届出の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「住所地特例の施設_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 被保険者番号 | 種類 | 施設名 | 日付 |
| --- | --- | --- | --- |
| 0000000101 | 入所 | 見本ケアホーム | 2026/10/01 |
| 0000000102 | 退所 | 試験の里 | 2026/10/10 |

<a id="kikan-kaigo-kogaku"></a>

### 高額介護サービス費の支給申請をまとめて入力する（中級）

被保険者番号・サービス年月・申請日・振込先を入力して、支給申請を登録します。

- **こんな時に:** 初めて高額介護サービス費の対象になった方から、申請書が届いたとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/304_kaigo_kogaku.csv`（列: `被保険者番号`・`サービス年月`・`申請日`・`振込先口座`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `高額介護` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「被保険者番号」に「{{被保険者番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「サービス年月」に「{{サービス年月}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「申請日」に「{{申請日}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「振込先」に「{{振込先口座}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `申請の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「高額介護サービス_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 被保険者番号 | サービス年月 | 申請日 | 振込先口座 |
| --- | --- | --- | --- |
| 0000000101 | 2026/08 | 2026/10/15 | 0000-001-0000001 |
| 0000000103 | 2026/08 | 2026/10/15 | 0000-003-0000003 |

<a id="kikan-kaigo-kyufu"></a>

### 月ごとの介護サービスの利用状況（給付実績）を照会する（初級）

被保険者番号とサービス年月で照会し、「利用したサービス」「単位数」「利用者負担額」を記録します。

- **こんな時に:** 家族やケアマネジャーから、利用状況を聞かれたときの確認に。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/305_kaigo_kyufu.csv`（列: `被保険者番号`・`サービス年月`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `給付実績照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「被保険者番号」に「{{被保険者番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「サービス種類」の値を読む → $サービス` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「単位数」の値を読む → $単位数` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「利用者負担額」の値を読む → $利用者負担額` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「月ごとの介護サー_{{被保険者番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 被保険者番号 | サービス年月 |
| --- | --- |
| 0000000101 | 2026/08 |
| 0000000102 | 2026/08 |

<a id="kikan-kaigo-chosa"></a>

### 認定調査の日程と調査員をまとめて登録する（中級）

被保険者番号・調査日・時刻・調査員・調査の場所を入力して、調査の予定を登録します。

- **こんな時に:** 申請を受け付けたあと、認定調査の日程を割り振るとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/306_kaigo_chosa.csv`（列: `被保険者番号`・`調査日`・`時刻`・`調査員`・`場所`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `認定調査` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「被保険者番号」に「{{被保険者番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「調査日」に「{{調査日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「調査時刻」に「{{時刻}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「調査員」に「{{調査員}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「調査場所」に「{{場所}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `調査の予定を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「認定調査の日程と_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 被保険者番号 | 調査日 | 時刻 | 調査員 | 場所 |
| --- | --- | --- | --- | --- |
| 0000000101 | 2026/10/22 | 10:00 | 見本 太郎 | 自宅 |
| 0000000105 | 2026/10/22 | 14:00 | 試験 花子 | 見本病院 |

<a id="kikan-kaigo-iken"></a>

### 主治医意見書の依頼日と届いた日を照会して、催促の対象を洗い出す（中級）

被保険者番号で照会し、「意見書の依頼日」「受理日」「医療機関」を読み取って記録します。

- **こんな時に:** 認定審査会の前に、意見書がまだ届いていない方を確かめるとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/307_kaigo_iken.csv`（列: `被保険者番号`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `意見書管理` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「被保険者番号」に「{{被保険者番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「依頼日」の値を読む → $依頼日` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「受理日」の値を読む → $受理日` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「医療機関」の値を読む → $医療機関` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「主治医意見書の依_{{被保険者番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVの「受理日」が空の行が、催促の対象です。「メールの下書き」系のテンプレートと組み合わせられます

**見本CSV（先頭3行）**

| 被保険者番号 |
| --- |
| 0000000101 |
| 0000000105 |

## 基幹系：税務

<a id="kikan-zeimu-shinkoku"></a>

### 住民税申告書の入力（所得・控除）（上級）

住民税の申告書を、宛名番号で呼び出して給与収入・公的年金・各種控除の順に入力し、計算結果を確認してから登録します。

- **こんな時に:** 申告期の大量入力。CSVは申告書の内容を Excel に打ち込んで作ります（Excel で合計チェックをしてから流すと安全）。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/30_zeimu_shinkoku.csv`（列: `宛名番号`・`給与収入`・`公的年金等収入`・`社会保険料控除`・`生命保険料控除`・`医療費控除`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 申告入力の画面を開き、宛名番号の欄から始める
- 控除欄の並びとTABの回数を手で確認し、KEY {TAB} の回数を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{宛名番号}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `CSV` CSV列を貼付 | `1` |  |
| 7 | `KEY` キー送信 | `{ENTER}` |  |
| 8 | `WAIT` 待機 | `2000` |  |
| 9 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `GROUP_START` グループ | `収入の入力` |  |
| 12 | `KEY` キー送信 | `{TAB 2}` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `CSV` CSV列を貼付 | `2` |  |
| 15 | `KEY` キー送信 | `{TAB}` |  |
| 16 | `KEY` キー送信 | `^a` |  |
| 17 | `CSV` CSV列を貼付 | `3` |  |
| 18 | `KEY` キー送信 | `{TAB}` |  |
| 19 | `GROUP_END` グループ終了 |  |  |
| 20 | `GROUP_START` グループ | `控除の入力` |  |
| 21 | `KEY` キー送信 | `^a` |  |
| 22 | `CSV` CSV列を貼付 | `4` |  |
| 23 | `KEY` キー送信 | `{TAB}` |  |
| 24 | `KEY` キー送信 | `^a` |  |
| 25 | `CSV` CSV列を貼付 | `5` |  |
| 26 | `KEY` キー送信 | `{TAB}` |  |
| 27 | `KEY` キー送信 | `^a` |  |
| 28 | `CSV` CSV列を貼付 | `6` |  |
| 29 | `GROUP_END` グループ終了 |  |  |
| 30 | `CLICK_NAME` 名前でクリック | `計算` |  |
| 31 | `WAIT` 待機 | `1500` |  |
| 32 | `GROUP_START` グループ | `「所得割額」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 33 | `CLICK_POS` 座標でクリック | `座標(600, 320)をクリック` |  |
| 34 | `KEY` キー送信 | `^a` |  |
| 35 | `COPY` コピーして変数へ | `所得割額` |  |
| 36 | `GROUP_END` グループ終了 |  |  |
| 37 | `CONFIRM` 確認ポイント（人が確認） | `計算結果を申告書と見比べてね（給与 {{給与収入}}・年金 {{公的年金等収入}}）。OKなら［▶ 続行］で登録するよ` |  |
| 38 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 39 | `WAIT` 待機 | `2000` |  |
| 40 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 41 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「住民税申告_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 控除の種類を増やすときは、CSVに列を足し「控除の入力」グループに KEY ^a・TEXT・KEY {TAB} を追加します

**応用・発見のヒント**

- 読み取りグループ「所得割額」を有効化すると、結果CSVで申告書の手計算と照合できます
- 医療費控除だけ・寄附金控除だけ、のように控除ごとにマクロを分けると画面遷移が単純になります

**見本CSV（先頭3行）**

| 宛名番号 | 給与収入 | 公的年金等収入 | 社会保険料控除 | 生命保険料控除 | 医療費控除 |
| --- | --- | --- | --- | --- | --- |
| 1000001 | 3500000 | 0 | 480000 | 40000 | 0 |
| 1000002 | 0 | 1800000 | 120000 | 0 | 150000 |
| 1000003 | 2400000 | 600000 | 350000 | 28000 | 0 |

<a id="kikan-zeimu-shomei"></a>

### 課税（所得）証明の発行前照会と画面控え（初級）

宛名番号と年度で課税情報を照会し、画面を証跡として保存します。証明書の発行前の内容確認や、郵送請求のまとめ処理の準備に使える見るだけのロボットです。

- **こんな時に:** 郵送請求の一括確認、他課からの課税照会（同意書あり）への回答準備。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/31_zeimu_shomei.csv`（列: `宛名番号`・`年度`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 課税照会の画面を開き、宛名番号の欄にカーソルを置いておく
- 宛名番号の次に年度の欄がある想定です（違う場合は TAB の回数を合わせる）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{宛名番号}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `CSV` CSV列を貼付 | `1` |  |
| 7 | `KEY` キー送信 | `{TAB}` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `{{年度}}` |  |
| 10 | `KEY` キー送信 | `{ENTER}` |  |
| 11 | `WAIT` 待機 | `2000` |  |
| 12 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 13 | `GROUP_START` グループ | `「合計所得金額」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 14 | `CLICK_POS` 座標でクリック | `座標(600, 260)をクリック` |  |
| 15 | `KEY` キー送信 | `^a` |  |
| 16 | `COPY` コピーして変数へ | `合計所得金額` |  |
| 17 | `GROUP_END` グループ終了 |  |  |
| 18 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「課税照会_{{宛名番号}}_{{年度}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 読み取りグループ「合計所得金額」を有効化すると、照会結果を一覧表にして回答書に貼れます

**見本CSV（先頭3行）**

| 宛名番号 | 年度 |
| --- | --- |
| 1000001 | 令和8年度 |
| 1000002 | 令和8年度 |
| 1000003 | 令和7年度 |

<a id="kikan-zeimu-tokucho"></a>

### 特別徴収から普通徴収への異動届を一括入力（中級）

事業所から届く給与所得者異動届出書（退職などで特別徴収をやめる届）を、宛名番号・特別徴収義務者番号・異動年月日・異動事由の順に入力します。

- **こんな時に:** 年度途中に毎月まとまって届く異動届の入力。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/32_zeimu_tokucho.csv`（列: `宛名番号`・`特別徴収義務者番号`・`異動年月日`・`異動事由`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 異動届の入力画面の開き方を確認し、CLICK_NAME「異動届入力」を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `異動届入力` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{宛名番号}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `CSV` CSV列を貼付 | `1` |  |
| 9 | `KEY` キー送信 | `{TAB}` |  |
| 10 | `KEY` キー送信 | `^a` |  |
| 11 | `CSV` CSV列を貼付 | `2` |  |
| 12 | `KEY` キー送信 | `{TAB}` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `TEXT` 文字列貼付 | `{{異動年月日}}` |  |
| 15 | `KEY` キー送信 | `{TAB}` |  |
| 16 | `TEXT` 文字列貼付 | `{{異動事由}}` |  |
| 17 | `CONFIRM` 確認ポイント（人が確認） | `異動年月日 {{異動年月日}}・事由「{{異動事由}}」で合っているか確認してね。OKなら［▶ 続行］で登録するよ` |  |
| 18 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 19 | `WAIT` 待機 | `2000` |  |
| 20 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 21 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「異動届_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 一括徴収の申出がある届は、別のCSVに分けて「徴収方法」の入力を足したマクロで流すと安全です

**応用・発見のヒント**

- 届出書を受け付けた日にCSVに追記しておけば、月末に一気に流すだけになります

**見本CSV（先頭3行）**

| 宛名番号 | 特別徴収義務者番号 | 異動年月日 | 異動事由 |
| --- | --- | --- | --- |
| 1000001 | 50000001 | 2026/09/30 | 退職 |
| 1000002 | 50000002 | 2026/09/15 | 転勤 |
| 1000003 | 50000001 | 2026/10/10 | 退職 |

<a id="kikan-zeimu-kotei"></a>

### 固定資産税の名寄せを照会して、課税標準額と税額を記録（初級）

宛名番号で固定資産の名寄せ（課税台帳）を照会し、課税標準額と税額を読み取って画面を保存します。見るだけのロボットです。

- **こんな時に:** 評価証明・名寄せ帳の発行前の確認や、問い合わせへの回答準備に。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/142_zeimu_kotei.csv`（列: `宛名番号`・`年度`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 名寄せの照会画面を開いておく
- 年度の欄があれば、CSV の「年度」を入れる TAB の回数を合わせる
- 読み取りグループ「課税標準額」「税額」を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{宛名番号}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `TEXT` 文字列貼付 | `{{宛名番号}}` |  |
| 7 | `KEY` キー送信 | `{TAB}` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `{{年度}}` |  |
| 10 | `KEY` キー送信 | `{ENTER}` |  |
| 11 | `WAIT` 待機 | `2500` |  |
| 12 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 13 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 14 | `GROUP_START` グループ | `「課税標準額」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 15 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 16 | `KEY` キー送信 | `^a` |  |
| 17 | `COPY` コピーして変数へ | `課税標準額` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_START` グループ | `「税額」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 20 | `CLICK_POS` 座標でクリック | `座標(600, 280)をクリック` |  |
| 21 | `KEY` キー送信 | `^a` |  |
| 22 | `COPY` コピーして変数へ | `税額` |  |
| 23 | `GROUP_END` グループ終了 |  |  |
| 24 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「名寄せ_{{宛名番号}}_{{年度}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 結果CSVの税額を合計して、課税資料の合計と突き合わせれば検算になります

**見本CSV（先頭3行）**

| 宛名番号 | 年度 |
| --- | --- |
| 1000001 | 令和8年度 |
| 1000002 | 令和8年度 |

<a id="kikan-zeimu-keiji"></a>

### 軽自動車税の廃車・名義変更の申告を一括入力（中級）

標識番号（ナンバー）で車両を開き、異動区分（廃車・名義変更）・異動日・新しい所有者の宛名番号を入力して登録します。

- **こんな時に:** 年度末（3月）に廃車・名義変更の申告がまとめて届くとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/143_zeimu_keiji.csv`（列: `標識番号`・`異動区分`・`異動日`・`新所有者の宛名番号`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 軽自動車の異動の画面の開き方を確認し、CLICK_NAME「車両異動」を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `車両異動` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `標識番号欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `標識番号の欄をクリックしてから［▶ 続行］を押してね（{{標識番号}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `TEXT` 文字列貼付 | `{{標識番号}}` |  |
| 9 | `KEY` キー送信 | `{ENTER}` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 12 | `KEY` キー送信 | `{TAB}` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `TEXT` 文字列貼付 | `{{異動区分}}` |  |
| 15 | `KEY` キー送信 | `{TAB}` |  |
| 16 | `KEY` キー送信 | `^a` |  |
| 17 | `TEXT` 文字列貼付 | `{{異動日}}` |  |
| 18 | `KEY` キー送信 | `{TAB}` |  |
| 19 | `KEY` キー送信 | `^a` |  |
| 20 | `TEXT` 文字列貼付 | `{{新所有者の宛名番号}}` |  |
| 21 | `CONFIRM` 確認ポイント（人が確認） | `{{標識番号}}：{{異動区分}}・{{異動日}} で合っているか、申告書と見比べてね。OKなら［▶ 続行］で登録するよ` |  |
| 22 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 23 | `WAIT` 待機 | `2000` |  |
| 24 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 25 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「軽自動車_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 4月1日の時点の所有者に課税されるので、3月中の異動は登録の日付に気をつけましょう（確認ポイントで見比べます）

**見本CSV（先頭3行）**

| 標識番号 | 異動区分 | 異動日 | 新所有者の宛名番号 |
| --- | --- | --- | --- |
| 見本市 あ 1234 | 廃車 | 2026/03/25 |  |
| 見本市 い 5678 | 名義変更 | 2026/03/27 | 1000002 |

<a id="kikan-zeimu-kyuyo"></a>

### 給与支払報告書（紙で届いたもの）をまとめて入力する（中級）

特別徴収義務者番号・宛名番号・支払金額・社会保険料・源泉徴収税額を入力して登録します。

- **こんな時に:** 1月の給与支払報告書の受付で、紙で届いた分を入力するとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/308_zeimu_kyuyo.csv`（列: `特別徴収義務者番号`・`宛名番号`・`支払金額`・`社会保険料`・`源泉徴収税額`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `給与支払報告` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「特別徴収義務者番号」に「{{特別徴収義務者番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「支払金額」に「{{支払金額}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「社会保険料等」に「{{社会保険料}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「源泉徴収税額」に「{{源泉徴収税額}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `金額を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「給与支払報告書（_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 特別徴収義務者番号 | 宛名番号 | 支払金額 | 社会保険料 | 源泉徴収税額 |
| --- | --- | --- | --- | --- |
| T000101 | 000000000101 | 4200000 | 620000 | 98000 |
| T000101 | 000000000102 | 3600000 | 530000 | 72000 |

<a id="kikan-zeimu-kazei"></a>

### 住民税の税額と課税・非課税の区分を照会する（初級）

宛名番号と年度で照会して、「課税区分」「所得割額」「均等割額」を記録します。

- **こんな時に:** 給付金や減免の判定で、課税か非課税かをまとめて確かめるとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/309_zeimu_kazei.csv`（列: `宛名番号`・`年度`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `課税照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「課税区分」の値を読む → $課税区分` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「所得割額」の値を読む → $所得割額` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「均等割額」の値を読む → $均等割額` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「住民税の税額と課_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 宛名番号 | 年度 |
| --- | --- |
| 000000000101 | 2026 |
| 000000000102 | 2026 |

<a id="kikan-zeimu-kotei-ido"></a>

### 家屋の新築・滅失をまとめて入力する（固定資産税）（上級）

家屋番号・異動の種類・異動日・所在地・床面積を入力して、家屋の異動を登録します。

- **こんな時に:** 法務局からの登記の通知や、現地調査の結果をまとめて入力するとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/310_zeimu_kaoku.csv`（列: `家屋番号`・`異動の種類`・`異動日`・`所在地`・`床面積`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `家屋異動` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「家屋番号」に「{{家屋番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「異動種類」に「{{異動の種類}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「異動日」に「{{異動日}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「所在地」に「{{所在地}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「床面積」に「{{床面積}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `家屋の異動を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「家屋の新築・滅失_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 家屋番号 | 異動の種類 | 異動日 | 所在地 | 床面積 |
| --- | --- | --- | --- | --- |
| 101-1 | 新築 | 2026/07/01 | 試験市本町1-1 | 105.5 |
| 202-3 | 滅失 | 2026/08/15 | 試験市中町2-3 | 86.2 |

<a id="kikan-zeimu-hyoka"></a>

### 土地の評価額と課税標準額を照会して、評価証明の控えを作る（中級）

地番で照会して、「地目」「地積」「評価額」「課税標準額」を記録します。

- **こんな時に:** 評価証明の申請が多いときや、相続の問い合わせへの回答に。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/311_zeimu_hyoka.csv`（列: `地番`・`年度`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `土地評価照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「地番」に「{{地番}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「地目」の値を読む → $地目` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「地積」の値を読む → $地積` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「評価額」の値を読む → $評価額` |  |
| 12 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「課税標準額」の値を読む → $課税標準額` |  |
| 13 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「土地の評価額と課_{{地番}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 地番 | 年度 |
| --- | --- |
| 本町一丁目101番1 | 2026 |
| 中町二丁目202番3 | 2026 |

<a id="kikan-zeimu-hojin"></a>

### 法人市民税の申告書をまとめて入力する（中級）

法人番号・事業年度・従業者数・法人税割の課税標準・均等割の月数を入力して登録します。

- **こんな時に:** 法人市民税の申告書が郵送でまとめて届いたとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/312_zeimu_hojin.csv`（列: `法人番号`・`事業年度の終わり`・`従業者数`・`法人税額`・`均等割月数`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `法人申告` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「法人番号」に「{{法人番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「事業年度終了日」に「{{事業年度の終わり}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「従業者数」に「{{従業者数}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「法人税額」に「{{法人税額}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「均等割月数」に「{{均等割月数}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `申告の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「法人市民税の申告_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 法人番号 | 事業年度の終わり | 従業者数 | 法人税額 | 均等割月数 |
| --- | --- | --- | --- | --- |
| 0000000000101 | 2026/03/31 | 12 | 1500000 | 12 |
| 0000000000102 | 2026/06/30 | 3 | 0 | 12 |

<a id="kikan-zeimu-nouzei-kanri"></a>

### 納税管理人の届出をまとめて登録する（中級）

宛名番号・納税管理人の氏名・住所・電話を入力して、納税管理人を登録します。

- **こんな時に:** 市外・国外に転出した方の、納税管理人の届出を受けたとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/313_zeimu_kanrinin.csv`（列: `宛名番号`・`管理人の氏名`・`管理人の住所`・`電話番号`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `納税管理人` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「納税管理人氏名」に「{{管理人の氏名}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「納税管理人住所」に「{{管理人の住所}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「電話番号」に「{{電話番号}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `届出の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「納税管理人の届出_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 宛名番号 | 管理人の氏名 | 管理人の住所 | 電話番号 |
| --- | --- | --- | --- |
| 000000000105 | 見本 太郎 | 試験市本町1-1 | 000-0000-0001 |
| 000000000106 | 試験 花子 | 試験市中町2-2 | 000-0000-0002 |

## 基幹系：住民情報（宛名）

<a id="kikan-atena-henrei"></a>

### 返戻郵便の宛先を照会して現住所を記録（初級）

あて所不明で戻ってきた郵便の宛名番号を1件ずつ照会し、現在の住所を読み取ります。結果CSVで「返戻時の住所」と「現住所」を並べると、転居している人がすぐ分かります。

- **こんな時に:** 通知書・納付書の返戻処理、再送付先の確認。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/33_atena_henrei.csv`（列: `宛名番号`・`返戻時の住所`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 宛名（住民情報）の照会画面を開いておく
- 読み取りグループ「現住所」を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `宛名番号の入力欄をクリックしてから［▶ 続行］を押してね（{{宛名番号}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `CSV` CSV列を貼付 | `1` |  |
| 7 | `KEY` キー送信 | `{ENTER}` |  |
| 8 | `WAIT` 待機 | `2000` |  |
| 9 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `GROUP_START` グループ | `「現住所」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 12 | `CLICK_POS` 座標でクリック | `座標(600, 260)をクリック` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `COPY` コピーして変数へ | `現住所` |  |
| 15 | `GROUP_END` グループ終了 |  |  |
| 16 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「返戻確認_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 現住所が返戻時と同じ人は「居所不明」、違う人は「再送付」と、Excel で一発で振り分けられます

**見本CSV（先頭3行）**

| 宛名番号 | 返戻時の住所 |
| --- | --- |
| 1000001 | 見本市中央1-1-1 |
| 1000002 | 見本市東町2-2-2 |
| 1000003 | 見本市西町3-3-3 |

<a id="kikan-atena-sofusaki"></a>

### 送付先（宛名）の一括登録（中級）

施設入所者や代理人あての送付先を、郵便番号・住所・宛名・適用開始日の順に登録します。

- **こんな時に:** 介護施設への入所に伴う送付先の変更届、成年後見人の送付先登録など。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/34_atena_sofusaki.csv`（列: `宛名番号`・`送付先郵便番号`・`送付先住所`・`送付先氏名`・`適用開始日`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 送付先登録の画面の開き方を確認し、CLICK_NAME「送付先登録」を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `送付先登録` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{宛名番号}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `CSV` CSV列を貼付 | `1` |  |
| 9 | `KEY` キー送信 | `{TAB}` |  |
| 10 | `KEY` キー送信 | `^a` |  |
| 11 | `TEXT` 文字列貼付 | `{{送付先郵便番号}}` |  |
| 12 | `KEY` キー送信 | `{TAB}` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `TEXT` 文字列貼付 | `{{送付先住所}}` |  |
| 15 | `KEY` キー送信 | `{TAB}` |  |
| 16 | `KEY` キー送信 | `^a` |  |
| 17 | `TEXT` 文字列貼付 | `{{送付先氏名}}` |  |
| 18 | `KEY` キー送信 | `{TAB}` |  |
| 19 | `KEY` キー送信 | `^a` |  |
| 20 | `TEXT` 文字列貼付 | `{{適用開始日}}` |  |
| 21 | `CONFIRM` 確認ポイント（人が確認） | `送付先「{{送付先氏名}}」{{送付先住所}} で合っているか確認してね。OKなら［▶ 続行］で登録するよ` |  |
| 22 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 23 | `WAIT` 待機 | `2000` |  |
| 24 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 25 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「送付先_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 住所欄が郵便番号から自動入力される画面では、郵便番号のあとに WAIT と KEY {TAB} を増やして番地だけを TEXT で入れます

**応用・発見のヒント**

- 税・国保・介護で送付先が別管理の場合は、同じCSVで業務ごとにマクロを流すだけで揃えられます

**見本CSV（先頭3行）**

| 宛名番号 | 送付先郵便番号 | 送付先住所 | 送付先氏名 | 適用開始日 |
| --- | --- | --- | --- | --- |
| 1000001 | 000-0001 | 見本市北町1-2-3 見本ホーム | 見本ホーム 気付 見本 太郎 | 2026/10/01 |
| 1000002 | 000-0002 | 見本市南町4-5-6 | 成年後見人 試験 次郎 | 2026/10/01 |

<a id="kikan-atena-kana"></a>

### 氏名カナと生年月日で検索して、宛名番号を調べる（初級）

氏名カナと生年月日で宛名を検索し、見つかった人の宛名番号と住所を読み取ります。宛名番号が分からない名簿に番号を付けるときに。

- **こんな時に:** 他課や外部から届いた名簿（氏名と生年月日だけ）を、システムで処理できる形にしたいとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/144_atena_kana.csv`（列: `氏名カナ`・`生年月日`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 宛名検索の画面を開いておく
- 読み取りグループ「宛名番号」「住所」を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `氏名カナ欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `氏名カナの検索欄をクリックしてから［▶ 続行］を押してね（{{氏名カナ}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `TEXT` 文字列貼付 | `{{氏名カナ}}` |  |
| 7 | `KEY` キー送信 | `{TAB}` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `{{生年月日}}` |  |
| 10 | `KEY` キー送信 | `{ENTER}` |  |
| 11 | `WAIT` 待機 | `2500` |  |
| 12 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 13 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 14 | `GROUP_START` グループ | `「宛名番号」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 15 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 16 | `KEY` キー送信 | `^a` |  |
| 17 | `COPY` コピーして変数へ | `宛名番号` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_START` グループ | `「住所」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 20 | `CLICK_POS` 座標でクリック | `座標(600, 280)をクリック` |  |
| 21 | `KEY` キー送信 | `^a` |  |
| 22 | `COPY` コピーして変数へ | `住所` |  |
| 23 | `GROUP_END` グループ終了 |  |  |
| 24 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「宛名検索_{{ROW}}_{{氏名カナ}…」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 同じ名前・生年月日で2人以上出たときは、画面の画像で見分けてください（結果は先頭の人の値になります）
- 結果CSVの宛名番号を使えば、ほかの照会ロボットにそのまま流せます

**見本CSV（先頭3行）**

| 氏名カナ | 生年月日 |
| --- | --- |
| ミホン タロウ | 1980/04/01 |
| シケン ハナコ | 1975/12/24 |

<a id="kikan-atena-address-book"></a>

### 宛名番号から郵便番号・住所・氏名を読み取って、送付用の住所録を作る（初級）

宛名番号ごとに宛名を照会し、郵便番号・住所・氏名を読み取ります。結果CSVがそのまま差し込み印刷用の住所録になります。

- **こんな時に:** 通知や案内を送るため、宛名番号の一覧から宛名ラベル・封筒の住所録を作りたいとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/145_atena_address.csv`（列: `宛名番号`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 宛名照会の画面を開いておく
- 読み取りグループ「郵便番号」「住所」「氏名」を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{宛名番号}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `TEXT` 文字列貼付 | `{{宛名番号}}` |  |
| 7 | `KEY` キー送信 | `{ENTER}` |  |
| 8 | `WAIT` 待機 | `2000` |  |
| 9 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `GROUP_START` グループ | `「郵便番号」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 12 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `COPY` コピーして変数へ | `郵便番号` |  |
| 15 | `GROUP_END` グループ終了 |  |  |
| 16 | `GROUP_START` グループ | `「住所」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 17 | `CLICK_POS` 座標でクリック | `座標(600, 280)をクリック` |  |
| 18 | `KEY` キー送信 | `^a` |  |
| 19 | `COPY` コピーして変数へ | `住所` |  |
| 20 | `GROUP_END` グループ終了 |  |  |
| 21 | `GROUP_START` グループ | `「氏名」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 22 | `CLICK_POS` 座標でクリック | `座標(600, 310)をクリック` |  |
| 23 | `KEY` キー送信 | `^a` |  |
| 24 | `COPY` コピーして変数へ | `氏名` |  |
| 25 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 結果CSVを Word の差し込み印刷のデータに使えば、宛名ラベルが一度に作れます
- 送付先（宛名とは別の送り先）が登録されている人は、送付先の欄を読むように📍を合わせ直します

**見本CSV（先頭3行）**

| 宛名番号 |
| --- |
| 1000001 |
| 1000002 |
| 1000003 |

<a id="kikan-atena-renraku"></a>

### 電話番号などの連絡先をまとめて更新する（中級）

宛名番号で対象者を開き、電話番号・連絡先メモを新しい内容に書き換えて登録します。登録前に、いまの値と見比べる確認ポイントつきです。

- **こんな時に:** 申請書に書かれた新しい連絡先を、まとめてシステムに反映したいとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/146_atena_renraku.csv`（列: `宛名番号`・`電話番号`・`連絡先メモ`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 連絡先の変更画面の開き方を確認し、CLICK_NAME「連絡先」を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{宛名番号}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `TEXT` 文字列貼付 | `{{宛名番号}}` |  |
| 7 | `KEY` キー送信 | `{ENTER}` |  |
| 8 | `WAIT` 待機 | `2000` |  |
| 9 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `CLICK_NAME` 名前でクリック | `連絡先` |  |
| 12 | `WAIT` 待機 | `2000` |  |
| 13 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「連絡先_変更前_{{宛名番号}}」（ウィンドウ）` |  |
| 14 | `KEY` キー送信 | `^a` |  |
| 15 | `TEXT` 文字列貼付 | `{{電話番号}}` |  |
| 16 | `KEY` キー送信 | `{TAB}` |  |
| 17 | `KEY` キー送信 | `^a` |  |
| 18 | `TEXT` 文字列貼付 | `{{連絡先メモ}}` |  |
| 19 | `CONFIRM` 確認ポイント（人が確認） | `電話番号 {{電話番号}} で合っているか確認してね。OKなら［▶ 続行］で登録するよ` |  |
| 20 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 21 | `WAIT` 待機 | `2000` |  |
| 22 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 23 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「連絡先_変更後_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 書き換える前の画面も SCREENSHOT で残しておくと、間違えたときに元に戻せます

**見本CSV（先頭3行）**

| 宛名番号 | 電話番号 | 連絡先メモ |
| --- | --- | --- |
| 1000001 | 090-0000-0001 | 日中は携帯へ |
| 1000002 | 0000-00-0002 |  |

<a id="kikan-atena-dv"></a>

### 支援措置（DV等）の対象者に、交付制限の印をまとめて付ける（上級）

宛名番号・支援措置の開始日・終了日・申出の区分を入力して、交付制限を登録します。登録の前に必ず人が確かめます。

- **こんな時に:** 支援措置の申出を受け付けて、関係する業務へ制限をかけるとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/314_atena_dv.csv`（列: `宛名番号`・`開始日`・`終了日`・`区分`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる
- この CSV は扱いに特に注意が必要です。作業が終わったら CSV と結果CSV・画面の控えを決められた場所に移すか消す

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `支援措置` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「措置開始日」に「{{開始日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「措置終了日」に「{{終了日}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「申出区分」に「{{区分}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `対象者と期間を、申出書と1件ずつ照らし合わせてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「支援措置（DV等_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 宛名番号 | 開始日 | 終了日 | 区分 |
| --- | --- | --- | --- |
| 000000000107 | 2026/10/15 | 2027/10/14 | DV |

<a id="kikan-atena-jyogai"></a>

### 宛名番号から、送付停止・送付先の設定があるかを照会する（初級）

宛名番号で照会して、「送付停止」「送付先の設定」「代理人」を読み取ります。

- **こんな時に:** 通知を一斉に送る前に、送ってはいけない方や送付先が別の方を確かめるとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/315_atena_teishi.csv`（列: `宛名番号`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `宛名照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「送付停止」の値を読む → $送付停止` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「送付先設定」の値を読む → $送付先設定` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「代理人」の値を読む → $代理人` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「宛名番号から、送_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 宛名番号 |
| --- |
| 000000000101 |
| 000000000102 |

<a id="kikan-atena-kouza"></a>

### 還付・給付の振込口座（公金受取口座以外）をまとめて登録する（中級）

宛名番号・金融機関コード・支店コード・口座種別・口座番号・名義カナを入力して登録します。

- **こんな時に:** 給付金の申請書で届いた口座を、宛名の口座情報に登録するとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/316_atena_kouza.csv`（列: `宛名番号`・`金融機関コード`・`支店コード`・`種別`・`口座番号`・`名義カナ`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `口座登録` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「金融機関コード」に「{{金融機関コード}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「支店コード」に「{{支店コード}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「口座種別」に「{{種別}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「口座番号」に「{{口座番号}}」を入れる` |  |
| 8 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「口座名義カナ」に「{{名義カナ}}」を入れる` |  |
| 9 | `CONFIRM` 確認ポイント（人が確認） | `口座番号と名義を念入りに確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 10 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 11 | `WAIT` 待機 | `2000` |  |
| 12 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 13 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「還付・給付の振込_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 宛名番号 | 金融機関コード | 支店コード | 種別 | 口座番号 | 名義カナ |
| --- | --- | --- | --- | --- | --- |
| 000000000101 | 0000 | 001 | 普通 | 0000001 | ミホン タロウ |
| 000000000102 | 0000 | 002 | 普通 | 0000002 | シケン ハナコ |

<a id="kikan-atena-houjin"></a>

### 法人の宛名（所在地・代表者）を照会する（初級）

法人の宛名番号で照会して、「法人名」「所在地」「代表者」を記録します。

- **こんな時に:** 法人あての通知を出す前や、問い合わせの確認に。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/317_atena_houjin.csv`（列: `宛名番号`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `宛名照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「法人名」の値を読む → $法人名` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「所在地」の値を読む → $所在地` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「代表者」の値を読む → $代表者` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「法人の宛名（所在_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 宛名番号 |
| --- |
| 90000000101 |
| 90000000102 |

## 基幹系：住民基本台帳

<a id="kikan-juki-joukyou"></a>

### 給付対象者の住民登録状況（転出・死亡）をまとめて確認（中級）

給付金や手当の対象者リストを1件ずつ照会し、住民の状態（住民・転出・死亡など）を読み取ります。該当なしは自動で飛ばして記録するので、結果CSVがそのまま支給前チェック表になります。

- **こんな時に:** 給付金・手当の支給前の資格確認、名簿の生存・在住確認。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/35_juki_joukyou.csv`（列: `宛名番号`・`氏名カナ`・`給付区分`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 住民記録の照会画面を開いておく
- 読み取りグループ「住民状態」「異動日」を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `宛名番号の入力欄をクリックしてから［▶ 続行］を押してね（{{氏名カナ}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `CSV` CSV列を貼付 | `1` |  |
| 7 | `KEY` キー送信 | `{ENTER}` |  |
| 8 | `WAIT` 待機 | `2000` |  |
| 9 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `GROUP_START` グループ | `「住民状態」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 12 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `COPY` コピーして変数へ | `住民状態` |  |
| 15 | `GROUP_END` グループ終了 |  |  |
| 16 | `GROUP_START` グループ | `「異動日」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 17 | `CLICK_POS` 座標でクリック | `座標(600, 280)をクリック` |  |
| 18 | `KEY` キー送信 | `^a` |  |
| 19 | `COPY` コピーして変数へ | `異動日` |  |
| 20 | `GROUP_END` グループ終了 |  |  |
| 21 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「住民状態_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 結果CSVを「住民状態」でフィルターすれば、支給を止めるべき人（転出・死亡）がすぐ分かります
- 「該当なし」でスキップされた行は宛名番号の誤りの可能性があるので、エラー行CSVで見直せます

**見本CSV（先頭3行）**

| 宛名番号 | 氏名カナ | 給付区分 |
| --- | --- | --- |
| 1000001 | ミホン タロウ | A給付 |
| 1000002 | シケン ハナコ | A給付 |
| 9999999 | ソンザイシナイ バンゴウ | B給付 |

<a id="kikan-juki-koufu"></a>

### 住民票の写し等の交付記録を一括入力（中級）

郵送請求などでまとめて受け付けた住民票の写し・記載事項証明の交付記録を、請求日・請求者区分・対象者・通数・手数料の順に入力します。

- **こんな時に:** 郵送請求の処理記録、交付簿の電子化。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/36_juki_koufu.csv`（列: `請求日`・`請求者区分`・`宛名番号`・`通数`・`手数料`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 交付記録の入力画面の開き方を確認し、CLICK_NAME「交付記録」を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `交付記録` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `請求日欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `請求日の欄をクリックしてから［▶ 続行］を押してね（{{宛名番号}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `TEXT` 文字列貼付 | `{{請求日}}` |  |
| 9 | `KEY` キー送信 | `{TAB}` |  |
| 10 | `TEXT` 文字列貼付 | `{{請求者区分}}` |  |
| 11 | `KEY` キー送信 | `{TAB}` |  |
| 12 | `KEY` キー送信 | `^a` |  |
| 13 | `CSV` CSV列を貼付 | `3` |  |
| 14 | `KEY` キー送信 | `{TAB}` |  |
| 15 | `KEY` キー送信 | `^a` |  |
| 16 | `CSV` CSV列を貼付 | `4` |  |
| 17 | `KEY` キー送信 | `{TAB}` |  |
| 18 | `KEY` キー送信 | `^a` |  |
| 19 | `CSV` CSV列を貼付 | `5` |  |
| 20 | `CONFIRM` 確認ポイント（人が確認） | `請求者区分「{{請求者区分}}」・{{通数}}通・{{手数料}}円で合っているか確認してね。OKなら［▶ 続行］で登録するよ` |  |
| 21 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 22 | `WAIT` 待機 | `2000` |  |
| 23 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 結果CSVの手数料列を合計すれば、定額小為替の受領額とのつき合わせがすぐできます

**見本CSV（先頭3行）**

| 請求日 | 請求者区分 | 宛名番号 | 通数 | 手数料 |
| --- | --- | --- | --- | --- |
| 2026/10/01 | 本人 | 1000001 | 1 | 300 |
| 2026/10/01 | 代理人 | 1000002 | 2 | 600 |
| 2026/10/02 | 第三者 | 1000003 | 1 | 300 |

<a id="kikan-juki-setai"></a>

### 世帯の人数と世帯主を照会して、給付の世帯一覧を作る（初級）

宛名番号で世帯を照会し、世帯主の氏名と世帯の人数を読み取ります。世帯単位で支給する給付金の対象一覧づくりに。

- **こんな時に:** 世帯単位の給付金・手当で、世帯主と世帯員数を確かめたいとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/147_juki_setai.csv`（列: `宛名番号`・`氏名カナ`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 世帯照会の画面を開いておく
- 読み取りグループ「世帯主」「世帯人数」を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{氏名カナ}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `TEXT` 文字列貼付 | `{{宛名番号}}` |  |
| 7 | `KEY` キー送信 | `{ENTER}` |  |
| 8 | `WAIT` 待機 | `2000` |  |
| 9 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `GROUP_START` グループ | `「世帯主」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 12 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `COPY` コピーして変数へ | `世帯主` |  |
| 15 | `GROUP_END` グループ終了 |  |  |
| 16 | `GROUP_START` グループ | `「世帯人数」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 17 | `CLICK_POS` 座標でクリック | `座標(600, 280)をクリック` |  |
| 18 | `KEY` キー送信 | `^a` |  |
| 19 | `COPY` コピーして変数へ | `世帯人数` |  |
| 20 | `GROUP_END` グループ終了 |  |  |
| 21 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「世帯_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 同じ世帯の人が CSV に何人もいるときは、結果CSVの世帯主で重複を見つけられます

**見本CSV（先頭3行）**

| 宛名番号 | 氏名カナ |
| --- | --- |
| 1000001 | ミホン タロウ |
| 1000002 | シケン ハナコ |

<a id="kikan-juki-honnin"></a>

### 住所と生年月日が届出と一致するかを照会して確かめる（中級）

宛名番号で住民記録を照会し、住所と生年月日を読み取って、CSV（申請書の記載）と同じかを比べます。違った人は「不一致」として画面を保存します。

- **こんな時に:** 申請書の記載が住民記録と合っているか、交付・支給の前にまとめて確かめたいとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/148_juki_honnin.csv`（列: `宛名番号`・`住所`・`生年月日`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 住民記録の照会画面を開いておく
- 読み取りグループ「住所」「生年月日」を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `SET_VAR` 変数に値を入れる | `📦 $住所 ← ` |  |
| 2 | `SET_VAR` 変数に値を入れる | `📦 $生年月日 ← ` |  |
| 3 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{宛名番号}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `TEXT` 文字列貼付 | `{{宛名番号}}` |  |
| 9 | `KEY` キー送信 | `{ENTER}` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 12 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 13 | `GROUP_START` グループ | `「住所」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 14 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 15 | `KEY` キー送信 | `^a` |  |
| 16 | `COPY` コピーして変数へ | `住所` |  |
| 17 | `GROUP_END` グループ終了 |  |  |
| 18 | `GROUP_START` グループ | `「生年月日」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 19 | `CLICK_POS` 座標でクリック | `座標(600, 280)をクリック` |  |
| 20 | `KEY` キー送信 | `^a` |  |
| 21 | `COPY` コピーして変数へ | `生年月日` |  |
| 22 | `GROUP_END` グループ終了 |  |  |
| 23 | `STR_OP` 文字を加工する | `✂ $画面の住所 ← {{$住所}} を全角の英数字・記号を半角にする` |  |
| 24 | `STR_OP` 文字を加工する | `✂ $画面の住所 ← {{$画面の住所}} を前後の空白（全角も）を消す` |  |
| 25 | `STR_OP` 文字を加工する | `✂ $届出の住所 ← {{住所}} を全角の英数字・記号を半角にする` |  |
| 26 | `STR_OP` 文字を加工する | `✂ $届出の住所 ← {{$届出の住所}} を前後の空白（全角も）を消す` |  |
| 27 | `STR_OP` 文字を加工する | `✂ $画面の生年月日 ← {{$生年月日}} を前後の空白（全角も）を消す` |  |
| 28 | `IF_START` もし〜なら | `❓ もし 「{{$画面の住所}}」が「{{$届出の住所}}」と等しい なら` |  |
| 29 | `IF_START` もし〜なら | `❓ もし 「{{$画面の生年月日}}」が「{{生年月日}}」と等しい なら` |  |
| 30 | `RECORD` 結果に記録する | `🧾 結果の「判定」に 一致` |  |
| 31 | `ELSE` そうでなければ |  |  |
| 32 | `RECORD` 結果に記録する | `🧾 結果の「判定」に 生年月日が不一致` |  |
| 33 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「不一致_{{宛名番号}}」（ウィンドウ）` |  |
| 34 | `IF_END` もし〜ならここまで |  |  |
| 35 | `ELSE` そうでなければ |  |  |
| 36 | `RECORD` 結果に記録する | `🧾 結果の「判定」に 住所が不一致` |  |
| 37 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「不一致_{{宛名番号}}」（ウィンドウ）` |  |
| 38 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 比べる前に全角・半角と前後の空白をそろえています（文字を加工する）。番地の書き方（1-2-3 と 1丁目2番3号）の違いは不一致になるので、画面の画像で確かめます

**応用・発見のヒント**

- 不一致の行だけを見直せばよいので、全件を目で見比べる手間が減ります

**見本CSV（先頭3行）**

| 宛名番号 | 住所 | 生年月日 |
| --- | --- | --- |
| 1000001 | 見本市中央1-2-3 | 1980/04/01 |
| 1000002 | 見本市東町4-5-6 | 1975/12/24 |

<a id="kikan-juki-tenkyo"></a>

### 転居届の受付内容を入力して、確認のあと登録（上級）

届出日・異動日・新しい住所・届出人を入力し、届出書と見比べてから登録します。登録のあと、異動の画面を証跡として保存します。

- **こんな時に:** 転居届が集中する3〜4月に、受付済みの届出の入力を分担したいとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/149_juki_tenkyo.csv`（列: `宛名番号`・`届出日`・`異動日`・`新住所`・`届出人`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 住民異動（転居）の画面の開き方を確認し、CLICK_NAME「転居」を合わせる
- 住所の入力が「町名コード＋番地」に分かれている画面では、CSV の列と TAB の回数を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `転居` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{宛名番号}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `TEXT` 文字列貼付 | `{{宛名番号}}` |  |
| 9 | `KEY` キー送信 | `{ENTER}` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 12 | `KEY` キー送信 | `{TAB}` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `TEXT` 文字列貼付 | `{{届出日}}` |  |
| 15 | `KEY` キー送信 | `{TAB}` |  |
| 16 | `KEY` キー送信 | `^a` |  |
| 17 | `TEXT` 文字列貼付 | `{{異動日}}` |  |
| 18 | `KEY` キー送信 | `{TAB}` |  |
| 19 | `KEY` キー送信 | `^a` |  |
| 20 | `TEXT` 文字列貼付 | `{{新住所}}` |  |
| 21 | `KEY` キー送信 | `{TAB}` |  |
| 22 | `KEY` キー送信 | `^a` |  |
| 23 | `TEXT` 文字列貼付 | `{{届出人}}` |  |
| 24 | `CONFIRM` 確認ポイント（人が確認） | `新住所「{{新住所}}」・異動日 {{異動日}} で合っているか、届出書と見比べてね。OKなら［▶ 続行］で登録するよ` |  |
| 25 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 26 | `WAIT` 待機 | `2000` |  |
| 27 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 28 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「転居_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 住民記録の登録は必ず確認ポイントで目で見て確かめてください。慣れても、この確認ポイントは外さない運用をおすすめします

**応用・発見のヒント**

- 登録後の画面の画像は、入力者と確認者のダブルチェックに使えます

**見本CSV（先頭3行）**

| 宛名番号 | 届出日 | 異動日 | 新住所 | 届出人 |
| --- | --- | --- | --- | --- |
| 1000001 | 2026/10/05 | 2026/10/01 | 見本市中央2-3-4 | 本人 |
| 1000002 | 2026/10/06 | 2026/10/03 | 見本市西町7-8-9 | 世帯主 |

<a id="kikan-juki-tennyu"></a>

### 転入届の受付内容を入力して、確認のあと登録する（上級）

転入者の氏名・生年月日・前住所・新住所・異動日・世帯主を入力し、人の確認のあと登録します。

- **こんな時に:** 年度末・年度初めの転入が多い時期に、届書の入力を手早くしたいとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/318_juki_tennyu.csv`（列: `氏名`・`生年月日`・`前住所`・`新住所`・`異動日`・`世帯主`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `転入届` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「氏名」に「{{氏名}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「生年月日」に「{{生年月日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「前住所」に「{{前住所}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「新住所」に「{{新住所}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「異動日」に「{{異動日}}」を入れる` |  |
| 8 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「世帯主」に「{{世帯主}}」を入れる` |  |
| 9 | `CONFIRM` 確認ポイント（人が確認） | `届書と1件ずつ照らし合わせてね（転出証明書の内容も確認）⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 10 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 11 | `WAIT` 待機 | `2000` |  |
| 12 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 13 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「転入届の受付内容_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 氏名 | 生年月日 | 前住所 | 新住所 | 異動日 | 世帯主 |
| --- | --- | --- | --- | --- | --- |
| 見本 太郎 | 1990/04/01 | 見本県見本市1-1 | 試験市本町1-1 | 2026/04/01 | 見本 太郎 |
| 試験 花子 | 1995/05/05 | 見本県見本市2-2 | 試験市中町2-2 | 2026/04/02 | 試験 花子 |

<a id="kikan-juki-tenshutsu"></a>

### 転出届（郵送・オンライン）の受付内容を入力する（中級）

宛名番号・転出予定日・転出先の住所・届出の方法を入力して、転出を登録します。

- **こんな時に:** 郵送やマイナポータルからの転出届が、まとめて届いたとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/319_juki_tenshutsu.csv`（列: `宛名番号`・`転出予定日`・`転出先`・`届出の方法`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `転出届` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「転出予定日」に「{{転出予定日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「転出先住所」に「{{転出先}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「届出方法」に「{{届出の方法}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `転出の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「転出届（郵送・オ_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 宛名番号 | 転出予定日 | 転出先 | 届出の方法 |
| --- | --- | --- | --- |
| 000000000101 | 2026/10/31 | 見本県見本市3-3 | 郵送 |
| 000000000104 | 2026/11/02 | 見本県見本町4-4 | オンライン |

<a id="kikan-juki-kosekifuhyo"></a>

### 戸籍の附票の記載と住民票が一致しているかを照会する（中級）

宛名番号で照会して、「住民票の住所」「附票の住所」「本籍」を読み取り、並べて確かめられるようにします。

- **こんな時に:** 他の市町村からの附票の通知を処理する前の確認に。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/320_juki_fuhyo.csv`（列: `宛名番号`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `住民票照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「住所」の値を読む → $住民票の住所` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「附票住所」の値を読む → $附票の住所` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「本籍」の値を読む → $本籍` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「戸籍の附票の記載_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 宛名番号 |
| --- |
| 000000000101 |
| 000000000102 |

<a id="kikan-juki-jitsutai"></a>

### 実態調査の対象者の住民票の状態と最後の届出を照会する（中級）

宛名番号で照会して、「住民票の状態」「最後の異動日」「最後の異動の種類」を記録します。

- **こんな時に:** 郵便が戻ってくる方などの、居住の実態調査を始める前の確認に。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/321_juki_jitsutai.csv`（列: `宛名番号`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `住民票照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「状態」の値を読む → $状態` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「最終異動日」の値を読む → $最終異動日` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「最終異動事由」の値を読む → $最終異動事由` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「実態調査の対象者_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 宛名番号 |
| --- |
| 000000000101 |
| 000000000108 |

<a id="kikan-juki-inkan"></a>

### 印鑑登録の申請をまとめて入力して、登録番号を記録する（中級）

宛名番号・申請日・印影の確認方法を入力して登録し、表示された印鑑登録番号を読み取ります。

- **こんな時に:** 印鑑登録の申請が多い日に、受付のあとの入力をまとめて行うとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/322_juki_inkan.csv`（列: `宛名番号`・`申請日`・`確認方法`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `印鑑登録` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「申請日」に「{{申請日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「確認方法」に「{{確認方法}}」を入れる` |  |
| 6 | `CONFIRM` 確認ポイント（人が確認） | `申請の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 7 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 8 | `WAIT` 待機 | `2000` |  |
| 9 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 10 | `WAIT` 待機 | `1000` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「登録番号」の値を読む → $印鑑登録番号` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「印鑑登録の申請を_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 宛名番号 | 申請日 | 確認方法 |
| --- | --- | --- |
| 000000000101 | 2026/10/15 | 本人確認書類 |
| 000000000102 | 2026/10/15 | 照会書（回答書） |

## 基幹系：収納管理

<a id="kikan-shuno-joukyou"></a>

### 納付状況を照会して未納額を記録（初級）

宛名番号と税目で納付状況を照会し、未納額を読み取って画面を保存します。見るだけのロボットです。

- **こんな時に:** 証明書発行前の完納確認、窓口相談の事前準備、他課からの納付状況照会。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/37_shuno_joukyou.csv`（列: `宛名番号`・`税目`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 収納状況の照会画面を開いておく
- 読み取りグループ「未納額」を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `宛名番号の入力欄をクリックしてから［▶ 続行］を押してね（{{宛名番号}} {{税目}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `CSV` CSV列を貼付 | `1` |  |
| 7 | `KEY` キー送信 | `{TAB}` |  |
| 8 | `TEXT` 文字列貼付 | `{{税目}}` |  |
| 9 | `KEY` キー送信 | `{ENTER}` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 12 | `GROUP_START` グループ | `「未納額」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 13 | `CLICK_POS` 座標でクリック | `座標(600, 300)をクリック` |  |
| 14 | `KEY` キー送信 | `^a` |  |
| 15 | `COPY` コピーして変数へ | `未納額` |  |
| 16 | `GROUP_END` グループ終了 |  |  |
| 17 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「納付状況_{{宛名番号}}_{{税目}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 結果CSVの「未納額」が0の行だけを選べば、完納証明の対象者リストになります

**見本CSV（先頭3行）**

| 宛名番号 | 税目 |
| --- | --- |
| 1000001 | 市県民税 |
| 1000002 | 固定資産税 |
| 1000003 | 国民健康保険税 |

<a id="kikan-shuno-keshikomi"></a>

### 手入力が必要な入金の消込登録（中級）

窓口の手書き領収や、データ連携できなかった入金を、通知書番号・納付日・納付額・納付場所の順に入力して消し込みます。登録前に金額を確認します。

- **こんな時に:** 取り込みエラーになった入金データの手消込、出張窓口の領収分の入力。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/38_shuno_keshikomi.csv`（列: `通知書番号`・`納付日`・`納付額`・`納付場所`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 入金（消込）入力の画面の開き方を確認し、CLICK_NAME「入金入力」を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `入金入力` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `通知書番号欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `通知書番号の欄をクリックしてから［▶ 続行］を押してね（{{通知書番号}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `CSV` CSV列を貼付 | `1` |  |
| 9 | `KEY` キー送信 | `{TAB}` |  |
| 10 | `KEY` キー送信 | `^a` |  |
| 11 | `TEXT` 文字列貼付 | `{{納付日}}` |  |
| 12 | `KEY` キー送信 | `{TAB}` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `CSV` CSV列を貼付 | `3` |  |
| 15 | `KEY` キー送信 | `{TAB}` |  |
| 16 | `TEXT` 文字列貼付 | `{{納付場所}}` |  |
| 17 | `CONFIRM` 確認ポイント（人が確認） | `通知書番号 {{通知書番号}}・納付額 {{納付額}} 円で合っているか、領収書と見比べてね。OKなら［▶ 続行］で登録するよ` |  |
| 18 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 19 | `WAIT` 待機 | `2000` |  |
| 20 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 21 | `WAIT_FOR` ウィンドウ出現待ち | `「確認」を最大15秒待つ → Enterキー` |  |
| 22 | `WAIT` 待機 | `1500` |  |
| 23 | `GROUP_START` グループ | `「入金番号」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 24 | `CLICK_POS` 座標でクリック | `座標(600, 180)をクリック` |  |
| 25 | `KEY` キー送信 | `^a` |  |
| 26 | `COPY` コピーして変数へ | `入金番号` |  |
| 27 | `GROUP_END` グループ終了 |  |  |
| 28 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「消込_{{通知書番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 過誤納が出たときのメッセージ題名を WINDOW_CHECK に足すと、そこで止まって確認できます（モード STOP）

**応用・発見のヒント**

- 結果CSVの「入金番号」と元の領収書番号を並べれば、照合表がそのまま残ります

**見本CSV（先頭3行）**

| 通知書番号 | 納付日 | 納付額 | 納付場所 |
| --- | --- | --- | --- |
| 2026000001 | 2026/09/30 | 12300 | 本庁窓口 |
| 2026000002 | 2026/09/30 | 45600 | 支所窓口 |
| 2026000003 | 2026/10/01 | 7800 | 出張窓口 |

<a id="kikan-shuno-kofuri"></a>

### 口座振替依頼書の一括登録（中級）

口座振替の申込を、税目・金融機関コード・支店コード・口座種別・口座番号・開始期の順に登録します。口座番号の打ち間違いを防ぐため、登録前に確認ポイントで依頼書と見比べます。

- **こんな時に:** 金融機関から戻ってくる口座振替依頼書の入力。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/39_shuno_kofuri.csv`（列: `宛名番号`・`税目`・`金融機関コード`・`支店コード`・`口座種別`・`口座番号`・`開始期`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 口座振替の登録画面の開き方を確認し、CLICK_NAME「口座登録」を合わせる
- 見本CSVの口座番号は架空です

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `口座登録` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{宛名番号}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `CSV` CSV列を貼付 | `1` |  |
| 9 | `KEY` キー送信 | `{TAB}` |  |
| 10 | `TEXT` 文字列貼付 | `{{税目}}` |  |
| 11 | `KEY` キー送信 | `{TAB}` |  |
| 12 | `KEY` キー送信 | `^a` |  |
| 13 | `CSV` CSV列を貼付 | `3` |  |
| 14 | `KEY` キー送信 | `{TAB}` |  |
| 15 | `KEY` キー送信 | `^a` |  |
| 16 | `CSV` CSV列を貼付 | `4` |  |
| 17 | `KEY` キー送信 | `{TAB}` |  |
| 18 | `TEXT` 文字列貼付 | `{{口座種別}}` |  |
| 19 | `KEY` キー送信 | `{TAB}` |  |
| 20 | `KEY` キー送信 | `^a` |  |
| 21 | `CSV` CSV列を貼付 | `6` |  |
| 22 | `KEY` キー送信 | `{TAB}` |  |
| 23 | `TEXT` 文字列貼付 | `{{開始期}}` |  |
| 24 | `CONFIRM` 確認ポイント（人が確認） | `{{税目}}：金融機関 {{金融機関コード}}-{{支店コード}} {{口座種別}} {{口座番号}} で合っているか、依頼書と見比べてね。OKなら［▶ 続行］で登録するよ` |  |
| 25 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 26 | `WAIT` 待機 | `2000` |  |
| 27 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 28 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「口座振替_{{宛名番号}}_{{税目}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 同じ人が複数の税目を口座振替にする場合は、税目ごとに行を分けたCSVにすると1回で終わります

**見本CSV（先頭3行）**

| 宛名番号 | 税目 | 金融機関コード | 支店コード | 口座種別 | 口座番号 | 開始期 |
| --- | --- | --- | --- | --- | --- | --- |
| 1000001 | 市県民税 | 0000 | 001 | 普通 | 0000001 | 令和8年度第3期 |
| 1000001 | 固定資産税 | 0000 | 001 | 普通 | 0000001 | 令和8年度第3期 |
| 1000002 | 国民健康保険税 | 0000 | 002 | 当座 | 0000002 | 令和8年度第4期 |

<a id="kikan-shuno-kanpu"></a>

### 過誤納金（還付）の対象を照会して、還付額と口座の有無を記録（初級）

宛名番号ごとに過誤納の状況を照会し、還付額と口座登録の有無を読み取ります。還付通知の準備リストになります。

- **こんな時に:** 更正・二重納付で還付が出た人を、まとめて確認したいとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/150_shuno_kanpu.csv`（列: `宛名番号`・`税目`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 過誤納の照会画面を開いておく
- 読み取りグループ「還付額」「口座登録」を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{宛名番号}} {{税目}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `TEXT` 文字列貼付 | `{{宛名番号}}` |  |
| 7 | `KEY` キー送信 | `{TAB}` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `{{税目}}` |  |
| 10 | `KEY` キー送信 | `{ENTER}` |  |
| 11 | `WAIT` 待機 | `2000` |  |
| 12 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 13 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 14 | `GROUP_START` グループ | `「還付額」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 15 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 16 | `KEY` キー送信 | `^a` |  |
| 17 | `COPY` コピーして変数へ | `還付額` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_START` グループ | `「口座登録」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 20 | `CLICK_POS` 座標でクリック | `座標(600, 280)をクリック` |  |
| 21 | `KEY` キー送信 | `^a` |  |
| 22 | `COPY` コピーして変数へ | `口座登録` |  |
| 23 | `GROUP_END` グループ終了 |  |  |
| 24 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「過誤納_{{宛名番号}}_{{税目}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 口座登録が「なし」の人には請求書を同封する、といった振り分けが結果CSVでできます

**見本CSV（先頭3行）**

| 宛名番号 | 税目 |
| --- | --- |
| 1000001 | 市県民税 |
| 1000002 | 国民健康保険税 |

<a id="kikan-shuno-saihakko"></a>

### 納付書を1件ずつ再発行して印刷する（中級）

宛名番号・税目・期別を指定して納付書の再発行画面を開き、［再発行］を押して印刷します。印刷画面が出たら Enter で印刷します。

- **こんな時に:** 「納付書をなくした」「期限が過ぎた」という再発行の依頼がたまったとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/151_shuno_saihakko.csv`（列: `宛名番号`・`税目`・`期別`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 納付書再発行の画面の開き方を確認し、CLICK_NAME「納付書再発行」を合わせる
- 印刷画面の題名（見本は「印刷」）を確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `納付書再発行` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{宛名番号}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `TEXT` 文字列貼付 | `{{宛名番号}}` |  |
| 9 | `KEY` キー送信 | `{TAB}` |  |
| 10 | `KEY` キー送信 | `^a` |  |
| 11 | `TEXT` 文字列貼付 | `{{税目}}` |  |
| 12 | `KEY` キー送信 | `{TAB}` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `TEXT` 文字列貼付 | `{{期別}}` |  |
| 15 | `KEY` キー送信 | `{ENTER}` |  |
| 16 | `WAIT` 待機 | `2000` |  |
| 17 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 18 | `CONFIRM` 確認ポイント（人が確認） | `{{税目}} {{期別}} の金額と納期限を確かめてね。OKなら［▶ 続行］で再発行するよ` |  |
| 19 | `CLICK_NAME` 名前でクリック | `再発行` |  |
| 20 | `WAIT_FOR` ウィンドウ出現待ち | `「印刷」を最大20秒待つ → Enterキー` |  |
| 21 | `WAIT` 待機 | `3000` |  |
| 22 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 23 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 再発行した` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 納期限を過ぎた分は延滞金の計算が要る場合があります。最初は確認ポイントで画面を見て判断しましょう

**見本CSV（先頭3行）**

| 宛名番号 | 税目 | 期別 |
| --- | --- | --- |
| 1000001 | 市県民税 | 3期 |
| 1000002 | 固定資産税 | 2期 |

<a id="kikan-shuno-nouzei-shomei"></a>

### 納税証明の発行前に、税目ごとの納付状況と未納の有無を照会する（初級）

宛名番号と年度で照会して、「課税額」「納付済額」「未納額」を読み取り、画面の控えを残します。

- **こんな時に:** 入札参加資格や融資の申請で、納税証明の請求がまとめて来たとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/323_shuno_shomei.csv`（列: `宛名番号`・`年度`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `納付状況照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「課税額」の値を読む → $課税額` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「納付済額」の値を読む → $納付済額` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「未納額」の値を読む → $未納額` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「納税証明の発行前_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 宛名番号 | 年度 |
| --- | --- |
| 000000000101 | 2026 |
| 90000000101 | 2026 |

<a id="kikan-shuno-jutou"></a>

### 過誤納金の充当をまとめて登録する（上級）

宛名番号・充当元の税目と年度・充当先の税目と期別・金額を入力し、確認のあと充当を登録します。

- **こんな時に:** 還付になった税を、未納になっている別の税に充てるとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/324_shuno_jutou.csv`（列: `宛名番号`・`充当元`・`充当先`・`金額`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `充当` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「充当元」に「{{充当元}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「充当先」に「{{充当先}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「充当額」に「{{金額}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `充当の内容を確かめてね（取り消しにくい処理です）⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「過誤納金の充当を_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 宛名番号 | 充当元 | 充当先 | 金額 |
| --- | --- | --- | --- |
| 000000000101 | 2025 住民税 | 2026 固定資産税 第3期 | 12000 |
| 000000000103 | 2025 国保税 | 2026 国保税 第4期 | 8000 |

<a id="kikan-shuno-kofuri-kaishi"></a>

### 口座振替の開始・停止の結果（金融機関からの返送）を入力する（中級）

宛名番号・税目・結果（開始・不備）・不備の理由を入力して、口座振替の状態を登録します。

- **こんな時に:** 金融機関から口座振替依頼書の結果が戻ってきたとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/325_shuno_kofuri_kekka.csv`（列: `宛名番号`・`税目`・`結果`・`不備の理由`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `口座振替結果` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「税目」に「{{税目}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「結果」に「{{結果}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「不備理由」に「{{不備の理由}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `結果を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「口座振替の開始・_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 宛名番号 | 税目 | 結果 | 不備の理由 |
| --- | --- | --- | --- |
| 000000000101 | 固定資産税 | 開始 |  |
| 000000000102 | 国保税 | 不備 | 届出印の相違 |

<a id="kikan-shuno-furikae-funou"></a>

### 口座振替ができなかった方の、税目と振替日を照会する（初級）

宛名番号で照会し、「振替不能の税目」「振替日」「不能の理由」を記録します。

- **こんな時に:** 振替できなかった方へ、納付書を送る前の確認に。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/326_shuno_funou.csv`（列: `宛名番号`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `振替不能照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「税目」の値を読む → $税目` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「振替日」の値を読む → $振替日` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「不能理由」の値を読む → $不能理由` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「口座振替ができな_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 宛名番号 |
| --- |
| 000000000101 |
| 000000000104 |

<a id="kikan-shuno-kobetsu-nyukin"></a>

### 入金日ごとの入金件数と金額を照会して、日計表と照らし合わせる（初級）

入金日で照会して、「件数」「金額」「金融機関の数」を読み取ります。

- **こんな時に:** 毎日の入金データの取り込みのあと、銀行の日計表と合っているかを確かめるとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/327_shuno_nyukin.csv`（列: `入金日`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `入金照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「入金日」に「{{入金日}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「件数」の値を読む → $件数` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「入金額」の値を読む → $入金額` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「金融機関数」の値を読む → $金融機関数` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「入金日ごとの入金_{{入金日}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 入金日 |
| --- |
| 2026/10/14 |
| 2026/10/15 |

## 基幹系：滞納管理

<a id="kikan-tainou-kousho"></a>

### 交渉（折衝）経過記録の一括登録（中級）

電話・窓口・臨戸での交渉内容を、交渉日・方法・相手・内容・次回予定の順に経過記録へ登録します。記録の末尾に入力日（和暦）を自動で付けます。

- **こんな時に:** 外勤のあとにまとめて行う折衝記録の入力。メモを Excel に書いておけば、帰庁後は流すだけです。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/40_tainou_kousho.csv`（列: `滞納者番号`・`交渉日`・`方法`・`相手`・`内容`・`次回予定`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 滞納者の経過記録画面の開き方を確認し、CLICK_NAME「経過記録追加」を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `経過記録追加` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `滞納者番号欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `滞納者番号（または交渉日）の欄をクリックしてから［▶ 続行］を押してね（{{滞納者番号}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `CSV` CSV列を貼付 | `1` |  |
| 9 | `KEY` キー送信 | `{TAB}` |  |
| 10 | `KEY` キー送信 | `^a` |  |
| 11 | `TEXT` 文字列貼付 | `{{交渉日}}` |  |
| 12 | `KEY` キー送信 | `{TAB}` |  |
| 13 | `TEXT` 文字列貼付 | `{{方法}}` |  |
| 14 | `KEY` キー送信 | `{TAB}` |  |
| 15 | `TEXT` 文字列貼付 | `{{相手}}` |  |
| 16 | `KEY` キー送信 | `{TAB}` |  |
| 17 | `TEXT` 文字列貼付 | `{{内容}}（{{WAREKI}} 入力）` |  |
| 18 | `KEY` キー送信 | `{TAB}` |  |
| 19 | `KEY` キー送信 | `^a` |  |
| 20 | `TEXT` 文字列貼付 | `{{次回予定}}` |  |
| 21 | `CONFIRM` 確認ポイント（人が確認） | `{{滞納者番号}}：{{方法}}・{{相手}} の記録で合っているか確認してね。OKなら［▶ 続行］で登録するよ` |  |
| 22 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 23 | `WAIT` 待機 | `2000` |  |
| 24 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 内容欄が複数行の場合、CSVのセル内改行もそのまま貼り付けられます

**応用・発見のヒント**

- 「次回予定」を結果CSVで日付順に並べれば、そのまま翌週の訪問・電話予定表になります

**見本CSV（先頭3行）**

| 滞納者番号 | 交渉日 | 方法 | 相手 | 内容 | 次回予定 |
| --- | --- | --- | --- | --- | --- |
| T000001 | 2026/10/01 | 電話 | 本人 | 分納の相談あり。収入資料の提出を依頼。 | 2026/10/15 |
| T000002 | 2026/10/01 | 臨戸 | 配偶者 | 不在のため差置き。連絡を依頼。 | 2026/10/08 |
| T000003 | 2026/10/02 | 窓口 | 本人 | 一部納付あり。残額は月末に納付予定。 | 2026/10/31 |

<a id="kikan-tainou-bunno"></a>

### 分納誓約の登録と誓約番号の記録（上級）

分納誓約書の内容（誓約日・月額・初回納付日・回数）を登録し、作られた誓約番号を読み取って記録します。登録前に誓約書と見比べる確認ポイントつきです。

- **こんな時に:** 分納相談が集中する時期（年度末・賞与時期）の誓約登録。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/41_tainou_bunno.csv`（列: `滞納者番号`・`誓約日`・`月額`・`初回納付日`・`回数`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 分納誓約の登録画面の開き方を確認し、CLICK_NAME「分納誓約」を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `分納誓約` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `滞納者番号欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `滞納者番号の欄をクリックしてから［▶ 続行］を押してね（{{滞納者番号}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `CSV` CSV列を貼付 | `1` |  |
| 9 | `KEY` キー送信 | `{TAB}` |  |
| 10 | `KEY` キー送信 | `^a` |  |
| 11 | `TEXT` 文字列貼付 | `{{誓約日}}` |  |
| 12 | `KEY` キー送信 | `{TAB}` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `CSV` CSV列を貼付 | `3` |  |
| 15 | `KEY` キー送信 | `{TAB}` |  |
| 16 | `KEY` キー送信 | `^a` |  |
| 17 | `TEXT` 文字列貼付 | `{{初回納付日}}` |  |
| 18 | `KEY` キー送信 | `{TAB}` |  |
| 19 | `KEY` キー送信 | `^a` |  |
| 20 | `CSV` CSV列を貼付 | `5` |  |
| 21 | `CONFIRM` 確認ポイント（人が確認） | `月額 {{月額}} 円 × {{回数}} 回・初回 {{初回納付日}} で合っているか、誓約書と見比べてね。OKなら［▶ 続行］で登録するよ` |  |
| 22 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 23 | `WAIT` 待機 | `2000` |  |
| 24 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 25 | `WAIT_FOR` ウィンドウ出現待ち | `「確認」を最大15秒待つ → Enterキー` |  |
| 26 | `WAIT` 待機 | `1500` |  |
| 27 | `GROUP_START` グループ | `「誓約番号」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 28 | `CLICK_POS` 座標でクリック | `座標(600, 180)をクリック` |  |
| 29 | `KEY` キー送信 | `^a` |  |
| 30 | `COPY` コピーして変数へ | `誓約番号` |  |
| 31 | `GROUP_END` グループ終了 |  |  |
| 32 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「分納誓約_{{滞納者番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 納付計画が自動計算される画面では、計算ボタンの CLICK_NAME と WAIT を登録の前に足します

**応用・発見のヒント**

- 結果CSVの「誓約番号」と初回納付日を使って、Word テンプレートで納付書送付の案内文を作れます

**見本CSV（先頭3行）**

| 滞納者番号 | 誓約日 | 月額 | 初回納付日 | 回数 |
| --- | --- | --- | --- | --- |
| T000001 | 2026/10/15 | 10000 | 2026/10/31 | 12 |
| T000003 | 2026/10/20 | 20000 | 2026/11/30 | 6 |

<a id="kikan-tainou-zaisan"></a>

### 財産調査の照会文書を Word で一括作成（中級）

滞納者ごとに、金融機関あての預貯金照会文を Word で作って「滞納者番号_金融機関名.docx」で保存します。基幹系システムから出した対象者一覧（CSV）とWordを組み合わせる、システムをまたいだ使い方の見本です。

- **こんな時に:** 財産調査の照会文書を何十通も作るとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/42_tainou_zaisan.csv`（列: `滞納者番号`・`滞納者氏名`・`生年月日`・`住所`・`金融機関名`・`支店名`）

**準備**

- 保存先フォルダ C:\RPA作業\財産調査 を作っておく
- Wordが入っていること（最初の1行でWordを起動します）
- 照会文の文面は自分の自治体の様式に合わせて書き換える

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `準備：Wordを起動（最初の1行だけ）` | 最初の1行だけ |
| 2 | `RUN` アプリ起動 | `winword.exe` |  |
| 3 | `WAIT` 待機 | `6000` |  |
| 4 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 5 | `KEY` キー送信 | `{ESC}` |  |
| 6 | `WAIT` 待機 | `1500` |  |
| 7 | `GROUP_END` グループ終了 |  |  |
| 8 | `SWITCH` ウィンドウ切替 | `Word` |  |
| 9 | `KEY` キー送信 | `^n` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `TEXT` 文字列貼付 | `{{WAREKI}}⏎⏎{{金融機関名}} {{支店名}} 御中⏎⏎預貯金等の照会について⏎⏎地方税法の規定に基づき、下記の者の預貯金等の状況について照会します。⏎⏎氏名：{{滞納者氏名}}⏎生年月日：{{生年月日}}⏎住所：{{住所}}⏎` |  |
| 12 | `WAIT` 待機 | `500` |  |
| 13 | `GROUP_START` グループ | `保存して閉じる` |  |
| 14 | `KEY` キー送信 | `{F12}` |  |
| 15 | `WAIT_FOR` ウィンドウ出現待ち | `「名前を付けて保存」を最大15秒待つ` |  |
| 16 | `TEXT` 文字列貼付 | `C:\RPA作業\財産調査\{{滞納者番号}}_{{金融機関名}}.docx` |  |
| 17 | `KEY` キー送信 | `{ENTER}` |  |
| 18 | `WAIT` 待機 | `2000` |  |
| 19 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「名前を付けて保存の確認」が出たらはい (Alt+Y)→そのまま続行` |  |
| 20 | `KEY` キー送信 | `^w` |  |
| 21 | `WAIT` 待機 | `1500` |  |
| 22 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 文面は TEXT の中身です。{{列名}} にCSVの値が入ります
- 書式を整えたいときは「Wordの雛形の《差し込み枠》を置換して保存」テンプレートの方式に切り替えます

**応用・発見のヒント**

- 基幹系システムの一覧画面からCSVを出力できれば、抽出→文書作成までが1回の操作になります
- 同じ滞納者に複数の金融機関がある場合は、金融機関ごとに行を分けるだけです

**見本CSV（先頭3行）**

| 滞納者番号 | 滞納者氏名 | 生年月日 | 住所 | 金融機関名 | 支店名 |
| --- | --- | --- | --- | --- | --- |
| T000001 | 見本 太郎 | 昭和50年1月1日 | 見本市中央1-1-1 | 見本銀行 | 本店 |
| T000001 | 見本 太郎 | 昭和50年1月1日 | 見本市中央1-1-1 | 試験信用金庫 | 駅前支店 |
| T000002 | 試験 花子 | 昭和60年2月2日 | 見本市東町2-2-2 | 見本銀行 | 東町支店 |

<a id="kikan-tainou-list"></a>

### 滞納額と最後の交渉日を照会して、催告の対象を洗い出す（初級）

滞納者番号ごとに滞納の状況を照会し、滞納額の合計と最後の交渉（折衝）日を読み取ります。催告書を送る順番を決める資料になります。

- **こんな時に:** 催告の時期に、誰から当たるかを決めるための一覧を作りたいとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/152_tainou_list.csv`（列: `滞納者番号`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 滞納状況の照会画面を開いておく
- 読み取りグループ「滞納額」「最終交渉日」を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `滞納者番号欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `滞納者番号の欄をクリックしてから［▶ 続行］を押してね（{{滞納者番号}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `TEXT` 文字列貼付 | `{{滞納者番号}}` |  |
| 7 | `KEY` キー送信 | `{ENTER}` |  |
| 8 | `WAIT` 待機 | `2000` |  |
| 9 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `GROUP_START` グループ | `「滞納額」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 12 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `COPY` コピーして変数へ | `滞納額` |  |
| 15 | `GROUP_END` グループ終了 |  |  |
| 16 | `GROUP_START` グループ | `「最終交渉日」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 17 | `CLICK_POS` 座標でクリック | `座標(600, 280)をクリック` |  |
| 18 | `KEY` キー送信 | `^a` |  |
| 19 | `COPY` コピーして変数へ | `最終交渉日` |  |
| 20 | `GROUP_END` グループ終了 |  |  |
| 21 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「滞納状況_{{滞納者番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 結果CSVを滞納額の大きい順・最終交渉日の古い順に並べれば、優先して当たる人が分かります

**見本CSV（先頭3行）**

| 滞納者番号 |
| --- |
| T000001 |
| T000002 |
| T000003 |

<a id="kikan-tainou-yokin"></a>

### 金融機関からの預金調査の回答を一括入力（中級）

金融機関から返ってきた預金調査の回答（金融機関・支店・種目・残高・回答日）を、滞納者ごとの財産調査の画面に登録します。

- **こんな時に:** 財産調査の回答書が何十通も返ってきて、入力が追いつかないとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/153_tainou_yokin.csv`（列: `滞納者番号`・`金融機関`・`支店`・`種目`・`残高`・`回答日`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 財産調査（預金）の登録画面の開き方を確認し、CLICK_NAME「預金調査回答」を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `預金調査回答` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `滞納者番号欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `滞納者番号の欄をクリックしてから［▶ 続行］を押してね（{{滞納者番号}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `TEXT` 文字列貼付 | `{{滞納者番号}}` |  |
| 9 | `KEY` キー送信 | `{ENTER}` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 12 | `KEY` キー送信 | `{TAB}` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `TEXT` 文字列貼付 | `{{金融機関}}` |  |
| 15 | `KEY` キー送信 | `{TAB}` |  |
| 16 | `KEY` キー送信 | `^a` |  |
| 17 | `TEXT` 文字列貼付 | `{{支店}}` |  |
| 18 | `KEY` キー送信 | `{TAB}` |  |
| 19 | `KEY` キー送信 | `^a` |  |
| 20 | `TEXT` 文字列貼付 | `{{種目}}` |  |
| 21 | `KEY` キー送信 | `{TAB}` |  |
| 22 | `KEY` キー送信 | `^a` |  |
| 23 | `TEXT` 文字列貼付 | `{{残高}}` |  |
| 24 | `KEY` キー送信 | `{TAB}` |  |
| 25 | `KEY` キー送信 | `^a` |  |
| 26 | `TEXT` 文字列貼付 | `{{回答日}}` |  |
| 27 | `CONFIRM` 確認ポイント（人が確認） | `{{金融機関}} {{支店}}・残高 {{残高}} 円で合っているか、回答書と見比べてね。OKなら［▶ 続行］で登録するよ` |  |
| 28 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 29 | `WAIT` 待機 | `2000` |  |
| 30 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 31 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「預金調査_{{滞納者番号}}_{{ROW…」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 残高が0円の回答も「該当なし」として登録しておくと、調査済みであることが記録に残ります

**見本CSV（先頭3行）**

| 滞納者番号 | 金融機関 | 支店 | 種目 | 残高 | 回答日 |
| --- | --- | --- | --- | --- | --- |
| T000001 | 見本銀行 | 本店 | 普通 | 123456 | 2026/10/09 |
| T000002 | 試験信用金庫 | 東支店 | 普通 | 0 | 2026/10/09 |

<a id="kikan-tainou-sashiosae"></a>

### 差押えの執行の記録を入力する（確認つき）（上級）

滞納者番号・差押えの日・財産の種類・差押えた財産・金額を入力し、確認のあと登録します。

- **こんな時に:** 預金や給与の差押えを行ったあと、執行の記録をまとめて付けるとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/328_tainou_sashiosae.csv`（列: `滞納者番号`・`差押日`・`財産の種類`・`財産`・`金額`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `差押` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「滞納者番号」に「{{滞納者番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「差押日」に「{{差押日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「財産種類」に「{{財産の種類}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「財産」に「{{財産}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「差押金額」に「{{金額}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `差押えの記録を、調書と照らし合わせてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「差押えの執行の記_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 滞納者番号 | 差押日 | 財産の種類 | 財産 | 金額 |
| --- | --- | --- | --- | --- |
| D-000101 | 2026/10/15 | 預金 | 見本銀行 本店 普通 | 150000 |
| D-000102 | 2026/10/15 | 給与 | 試験商事株式会社 | 30000 |

<a id="kikan-tainou-saikoku"></a>

### 催告書を送った記録をまとめて付ける（中級）

滞納者番号・催告の日・催告の種類・納付の期限を入力して、催告の記録を登録します。

- **こんな時に:** 一斉催告を発送したあと、催告の経過をまとめて付けるとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/329_tainou_saikoku.csv`（列: `滞納者番号`・`催告日`・`種類`・`納付期限`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `催告` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「滞納者番号」に「{{滞納者番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「催告日」に「{{催告日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「催告種類」に「{{種類}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「納付期限」に「{{納付期限}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `催告の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「催告書を送った記_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 滞納者番号 | 催告日 | 種類 | 納付期限 |
| --- | --- | --- | --- |
| D-000101 | 2026/10/15 | 一斉催告 | 2026/10/31 |
| D-000103 | 2026/10/15 | 差押予告 | 2026/10/25 |

<a id="kikan-tainou-jikou"></a>

### 時効が近い滞納を照会して、時効の日と滞納額を記録する（中級）

滞納者番号で照会し、「最も古い期別」「時効の日」「滞納額」を読み取ります。

- **こんな時に:** 年度末に、時効の中断や執行停止を検討する対象を洗い出すとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/330_tainou_jikou.csv`（列: `滞納者番号`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `滞納照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「滞納者番号」に「{{滞納者番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「最古期別」の値を読む → $最も古い期別` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「時効日」の値を読む → $時効の日` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「滞納額」の値を読む → $滞納額` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「時効が近い滞納を_{{滞納者番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 滞納者番号 |
| --- |
| D-000101 |
| D-000104 |

<a id="kikan-tainou-teishi"></a>

### 執行停止の決議をまとめて入力する（上級）

滞納者番号・停止の日・停止の理由・調査の内容を入力し、確認のあと登録します。

- **こんな時に:** 財産がない・生活が苦しいなどの理由で、執行停止を決めたものを入力するとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/331_tainou_teishi.csv`（列: `滞納者番号`・`停止日`・`理由`・`調査の内容`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `執行停止` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「滞納者番号」に「{{滞納者番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「停止日」に「{{停止日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「停止理由」に「{{理由}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「調査内容」に「{{調査の内容}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `決議の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「執行停止の決議を_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 滞納者番号 | 停止日 | 理由 | 調査の内容 |
| --- | --- | --- | --- |
| D-000104 | 2026/10/15 | 無財産 | 預金・給与・不動産の調査で財産なし |
| D-000105 | 2026/10/15 | 生活困窮 | 生活保護の受給を確認 |

<a id="kikan-tainou-bunno-check"></a>

### 分納誓約どおりに払われているかを照会して、遅れている方を洗い出す（初級）

滞納者番号で照会し、「誓約の月額」「最後の納付日」「遅れている回数」を記録します。

- **こんな時に:** 毎月、分納の約束が守られているかを確かめるとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/332_tainou_bunno_check.csv`（列: `滞納者番号`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `分納管理` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「滞納者番号」に「{{滞納者番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「誓約月額」の値を読む → $誓約の月額` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「最終納付日」の値を読む → $最後の納付日` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「遅延回数」の値を読む → $遅れている回数` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「分納誓約どおりに_{{滞納者番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 滞納者番号 |
| --- |
| D-000101 |
| D-000102 |

## 基幹系：子ども・子育て

<a id="kikan-kodomo-jidouteate"></a>

### 児童手当の認定請求（出生・転入）をまとめて入力する（中級）

請求者の宛名番号・対象の児童・請求日・支給開始月・振込口座を入力して、認定請求を登録します。

- **こんな時に:** 出生や転入で、児童手当の請求がまとめて届いたとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/340_kodomo_jidou.csv`（列: `請求者の宛名番号`・`児童の宛名番号`・`請求日`・`支給開始月`・`振込口座`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `児童手当 認定請求` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「請求者宛名番号」に「{{請求者の宛名番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「児童宛名番号」に「{{児童の宛名番号}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「請求日」に「{{請求日}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「支給開始月」に「{{支給開始月}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「振込口座」に「{{振込口座}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `請求の内容を確かめてね（15日特例に当たるかも確認）⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「児童手当の認定請_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 請求者の宛名番号 | 児童の宛名番号 | 請求日 | 支給開始月 | 振込口座 |
| --- | --- | --- | --- | --- |
| 000000000101 | 000000000109 | 2026/10/05 | 2026/11 | 0000-001-0000001 |
| 000000000102 | 000000000110 | 2026/10/06 | 2026/11 | 0000-002-0000002 |

<a id="kikan-kodomo-jidou-check"></a>

### 児童手当の受給者の、支給額と次の支払月を照会する（初級）

受給者の宛名番号で照会して、「対象児童数」「月額」「次の支払月」を記録します。

- **こんな時に:** 受給者からの「いくら・いつ振り込まれるか」の問い合わせにまとめて答えるとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/341_kodomo_jidou_check.csv`（列: `宛名番号`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `児童手当 照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「対象児童数」の値を読む → $対象児童数` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「月額」の値を読む → $月額` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「次回支払月」の値を読む → $次の支払月` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「児童手当の受給者_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 宛名番号 |
| --- |
| 000000000101 |
| 000000000102 |

<a id="kikan-kodomo-iryou"></a>

### こども医療費の受給資格をまとめて登録して、受給者証の番号を記録する（中級）

児童の宛名番号・保険の種類・保険者番号・資格の開始日を入力して登録し、受給者番号を読み取ります。

- **こんな時に:** 出生や転入で、こども医療費の申請を受けたとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/342_kodomo_iryou.csv`（列: `児童の宛名番号`・`保険の種類`・`保険者番号`・`開始日`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `こども医療 資格登録` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{児童の宛名番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「保険種類」に「{{保険の種類}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「保険者番号」に「{{保険者番号}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「資格開始日」に「{{開始日}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `資格の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `WAIT` 待機 | `1000` |  |
| 12 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「受給者番号」の値を読む → $受給者番号` |  |
| 13 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「こども医療費の受_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 児童の宛名番号 | 保険の種類 | 保険者番号 | 開始日 |
| --- | --- | --- | --- |
| 000000000109 | 協会けんぽ | 01000000 | 2026/10/01 |
| 000000000110 | 国保 | 00000000 | 2026/10/06 |

<a id="kikan-kodomo-iryou-shokan"></a>

### こども医療費の払い戻し（償還払い）の申請を入力する（中級）

受給者番号・診療年月・医療機関・保険診療の額・払い戻しの額を入力して登録します。

- **こんな時に:** 県外の病院を受診したなどで、払い戻しの申請が届いたとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/343_kodomo_shokan.csv`（列: `受給者番号`・`診療年月`・`医療機関`・`保険診療の額`・`払い戻しの額`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `償還払申請` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「受給者番号」に「{{受給者番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「診療年月」に「{{診療年月}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「医療機関」に「{{医療機関}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「保険診療額」に「{{保険診療の額}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「償還額」に「{{払い戻しの額}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `申請の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「こども医療費の払_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 受給者番号 | 診療年月 | 医療機関 | 保険診療の額 | 払い戻しの額 |
| --- | --- | --- | --- | --- |
| C-0000101 | 2026/08 | 見本県立病院 | 6000 | 1800 |
| C-0000102 | 2026/09 | 試験こどもクリニック | 3000 | 900 |

<a id="kikan-kodomo-hoiku-moushikomi"></a>

### 保育所の入所申込みを入力して、利用調整の点数を記録する（上級）

児童の宛名番号・希望の施設（第1〜第3）・入所希望月・保護者の就労の状況を入力して登録し、計算された指数（点数）を読み取ります。

- **こんな時に:** 4月入所の一斉申込みで、申込書を入力するとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/344_kodomo_hoiku.csv`（列: `児童の宛名番号`・`第1希望`・`第2希望`・`第3希望`・`希望月`・`就労の状況`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `入所申込` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{児童の宛名番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「第1希望」に「{{第1希望}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「第2希望」に「{{第2希望}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「第3希望」に「{{第3希望}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「入所希望月」に「{{希望月}}」を入れる` |  |
| 8 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「就労状況」に「{{就労の状況}}」を入れる` |  |
| 9 | `CONFIRM` 確認ポイント（人が確認） | `申込書と照らし合わせてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 10 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 11 | `WAIT` 待機 | `2000` |  |
| 12 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 13 | `WAIT` 待機 | `1000` |  |
| 14 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「指数」の値を読む → $指数` |  |
| 15 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「保育所の入所申込_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 児童の宛名番号 | 第1希望 | 第2希望 | 第3希望 | 希望月 | 就労の状況 |
| --- | --- | --- | --- | --- | --- |
| 000000000109 | 見本保育園 | 試験こども園 | 本町保育所 | 2027/04 | 月160時間以上 |
| 000000000110 | 試験こども園 | 見本保育園 |  | 2027/04 | 月120時間以上 |

<a id="kikan-kodomo-kenshin"></a>

### 乳幼児健診の受診状況を照会して、未受診の子を洗い出す（初級）

児童の宛名番号で照会して、「4か月児」「1歳6か月児」「3歳児」の健診の受診日を記録します。

- **こんな時に:** 健診を受けていない子の家庭に、連絡や訪問をする前に。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/345_kodomo_kenshin.csv`（列: `宛名番号`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `母子保健 照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「4か月児健診」の値を読む → $4か月` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「1歳6か月児健診」の値を読む → $1歳6か月` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「3歳児健診」の値を読む → $3歳` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「乳幼児健診の受診_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 宛名番号 |
| --- |
| 000000000109 |
| 000000000110 |

## 基幹系：後期高齢者医療

<a id="kikan-kouki-shikaku"></a>

### 後期高齢者医療の資格取得（75歳到達・転入）の届出を入力する（中級）

宛名番号・取得の事由・取得日・届出日を入力して、資格の取得を登録します。

- **こんな時に:** 75歳になる方や、転入した方の資格の届出を受けたとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/346_kouki_shikaku.csv`（列: `宛名番号`・`事由`・`取得日`・`届出日`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `資格取得` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「取得事由」に「{{事由}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「資格取得日」に「{{取得日}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「届出日」に「{{届出日}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `届出の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「後期高齢者医療の_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 宛名番号 | 事由 | 取得日 | 届出日 |
| --- | --- | --- | --- |
| 000000000105 | 年齢到達 | 2026/11/01 | 2026/10/15 |
| 000000000106 | 転入 | 2026/10/10 | 2026/10/12 |

<a id="kikan-kouki-hokenryo"></a>

### 後期高齢者医療の保険料額と徴収の方法を照会する（初級）

宛名番号で照会して、「年間保険料」「徴収方法（特別・普通）」「負担割合」を記録します。

- **こんな時に:** 保険料の通知を送ったあとの、問い合わせへの回答に。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/347_kouki_hokenryo.csv`（列: `宛名番号`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `保険料照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「年間保険料」の値を読む → $年間保険料` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「徴収方法」の値を読む → $徴収方法` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「負担割合」の値を読む → $負担割合` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「後期高齢者医療の_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 宛名番号 |
| --- |
| 000000000105 |
| 000000000106 |

<a id="kikan-kouki-sousai"></a>

### 後期高齢者医療の葬祭費の申請を入力する（中級）

被保険者番号・亡くなった日・申請者・続柄・振込口座を入力して登録します。

- **こんな時に:** おくやみ窓口で受け付けた葬祭費の申請を、まとめて入力するとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/348_kouki_sousai.csv`（列: `被保険者番号`・`死亡日`・`申請者`・`続柄`・`振込口座`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `葬祭費申請` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「被保険者番号」に「{{被保険者番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「死亡日」に「{{死亡日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「申請者」に「{{申請者}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「続柄」に「{{続柄}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「振込先」に「{{振込口座}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `申請の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「後期高齢者医療の_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 被保険者番号 | 死亡日 | 申請者 | 続柄 | 振込口座 |
| --- | --- | --- | --- | --- |
| K0000101 | 2026/10/01 | 見本 太郎 | 長男 | 0000-001-0000001 |

<a id="kikan-kouki-gendo"></a>

### 負担区分（限度額の区分）と、交付した証の状況を照会する（初級）

被保険者番号で照会して、「所得区分」「限度区分」「資格確認書の交付日」を記録します。

- **こんな時に:** 入院する方から、限度額のことで問い合わせが来たとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/349_kouki_gendo.csv`（列: `被保険者番号`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `被保険者照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「被保険者番号」に「{{被保険者番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「所得区分」の値を読む → $所得区分` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「限度区分」の値を読む → $限度区分` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「交付日」の値を読む → $交付日` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「負担区分（限度額_{{被保険者番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 被保険者番号 |
| --- |
| K0000101 |
| K0000102 |

<a id="kikan-kouki-touta"></a>

### 75歳の誕生日が近い方へ、資格の案内状を出す準備をする（メール下書き）（初級）

75歳の誕生日が30日以内の方について、担当者へ「案内状の発送準備」のメールを下書きします。

- **こんな時に:** 月ごとに、後期高齢者医療へ移る方の案内を準備するとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/350_kouki_touta.csv`（列: `宛名番号`・`氏名`・`75歳の誕生日`・`担当のメール`）

**準備**

- Outlook が使える PC で使う
- 日付は 2026/10/20 の形で書く

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `STR_OP` 文字を加工する | `✂ $締め日 ← {{TODAY}} を日付に A 日を足す（マイナスで引く・2026/10/15 形式になる）` |  |
| 2 | `STR_OP` 文字を加工する | `✂ $締め日 ← {{$締め日}} を置換` |  |
| 3 | `STR_OP` 文字を加工する | `✂ $日付の数 ← {{75歳の誕生日}} を置換` |  |
| 4 | `IF_START` もし〜なら | `❓ もし 「{{$日付の数}}」が「{{$締め日}}」以下 なら` |  |
| 5 | `MAIL` メールを作る・送る | `✉ {{担当のメール}} へ「【発送準備】{{氏名}} さん（{{75…」（Outlookの下書きに保存）` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 案内を下書き` |  |
| 7 | `ELSE` そうでなければ |  |  |
| 8 | `RECORD` 結果に記録する | `🧾 結果の「結果」に まだ先` |  |
| 9 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 何日前から案内するかは、最初の「文字を加工する」の日数（30）で変えます
- 文面は「メールを作る・送る」の件名・本文で変えます

**応用・発見のヒント**

- ⏰ 予定 で毎朝動かすと、案内の出し忘れがなくなります

**見本CSV（先頭3行）**

| 宛名番号 | 氏名 | 75歳の誕生日 | 担当のメール |
| --- | --- | --- | --- |
| 000000000105 | 見本 太郎 | 2026/11/01 | kouki@example.jp |
| 000000000107 | 試験 花子 | 2027/02/01 | kouki@example.jp |

## 基幹系：国民年金

<a id="kikan-nenkin-shikaku"></a>

### 国民年金の資格取得（20歳・退職）の届出を入力する（中級）

宛名番号・基礎年金番号・取得の事由・取得日を入力して、資格の届出を登録します。

- **こんな時に:** 会社を辞めた方や、20歳になった方の届出を受けたとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/351_nenkin_shikaku.csv`（列: `宛名番号`・`基礎年金番号`・`事由`・`取得日`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `国年 資格届` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「基礎年金番号」に「{{基礎年金番号}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「取得事由」に「{{事由}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「資格取得日」に「{{取得日}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `届出の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「国民年金の資格取_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 宛名番号 | 基礎年金番号 | 事由 | 取得日 |
| --- | --- | --- | --- |
| 000000000101 | 0000-000101 | 退職 | 2026/09/30 |
| 000000000102 | 0000-000102 | 20歳到達 | 2026/10/01 |

<a id="kikan-nenkin-menjo"></a>

### 国民年金保険料の免除・納付猶予の申請を入力する（中級）

宛名番号・申請の種類・対象の期間・申請の理由を入力して、申請を登録します。

- **こんな時に:** 失業や収入の減少で、保険料の免除の申請を受けたとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/352_nenkin_menjo.csv`（列: `宛名番号`・`種類`・`期間の始め`・`期間の終わり`・`理由`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `免除申請` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「申請種類」に「{{種類}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「期間開始」に「{{期間の始め}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「期間終了」に「{{期間の終わり}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「申請理由」に「{{理由}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `申請の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「国民年金保険料の_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 宛名番号 | 種類 | 期間の始め | 期間の終わり | 理由 |
| --- | --- | --- | --- | --- |
| 000000000101 | 全額免除 | 2026/07 | 2027/06 | 失業 |
| 000000000104 | 納付猶予 | 2026/07 | 2027/06 | 所得が少ない |

<a id="kikan-nenkin-gakusei"></a>

### 学生納付特例の申請を入力する（初級）

宛名番号・学校の名前・在学の期間・対象の年度を入力して、学生納付特例の申請を登録します。

- **こんな時に:** 4月に、学生の方から納付特例の申請がまとめて届いたとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/353_nenkin_gakusei.csv`（列: `宛名番号`・`学校名`・`在学期間`・`年度`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `学生納付特例` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「学校名」に「{{学校名}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「在学期間」に「{{在学期間}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「対象年度」に「{{年度}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `申請の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「学生納付特例の申_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 宛名番号 | 学校名 | 在学期間 | 年度 |
| --- | --- | --- | --- |
| 000000000102 | 見本大学 | 2026/04〜2028/03 | 2026 |
| 000000000111 | 試験専門学校 | 2026/04〜2027/03 | 2026 |

<a id="kikan-nenkin-check"></a>

### 国民年金の資格の種別と、免除の状況を照会する（初級）

宛名番号で照会して、「被保険者の種別」「資格取得日」「免除の状況」を記録します。

- **こんな時に:** 窓口で、年金の手続きが必要かをまとめて確かめるとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/354_nenkin_check.csv`（列: `宛名番号`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `国年 照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「種別」の値を読む → $種別` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「資格取得日」の値を読む → $資格取得日` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「免除状況」の値を読む → $免除状況` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「国民年金の資格の_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 宛名番号 |
| --- |
| 000000000101 |
| 000000000102 |

<a id="kikan-nenkin-kyufu-log"></a>

### 年金の請求書を受け付けた記録を、受付台帳に書く（初級）

受付日・氏名・請求の種類・年金事務所へ送った日を、受付台帳のブックに書き込みます。

- **こんな時に:** 障害基礎年金や遺族基礎年金の請求書を受け付けて、年金事務所へ送る記録を付けるとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/355_nenkin_log.csv`（列: `受付日`・`氏名`・`請求の種類`・`送付日`）

**準備**

- 台帳ブック C:\RPA作業\年金受付台帳.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_WRITE` Excelのセルに書く | `🖊 年金受付台帳.xlsx の A{{ROW+1}} に {{受付日}} を書く` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 年金受付台帳.xlsx の B{{ROW+1}} に {{氏名}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 年金受付台帳.xlsx の C{{ROW+1}} に {{請求の種類}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 年金受付台帳.xlsx の D{{ROW+1}} に {{送付日}} を書く` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます

**応用・発見のヒント**

- 台帳を共有フォルダに置くと、係のみんなで同じ記録を見られます

**見本CSV（先頭3行）**

| 受付日 | 氏名 | 請求の種類 | 送付日 |
| --- | --- | --- | --- |
| 2026/10/15 | 見本 太郎 | 障害基礎年金 | 2026/10/16 |
| 2026/10/15 | 試験 花子 | 遺族基礎年金 | 2026/10/16 |

## 基幹系：横断活用

<a id="kikan-cross-check"></a>

### 1人ずつ国保・介護・収納を横断照会して一覧にする（上級）

宛名番号ごとに、国保の資格照会 → 介護の認定照会 → 収納の納付状況照会を順に開いて、それぞれ画面を保存し、読み取った値を1行にまとめます。業務をまたいだ「名寄せ」表が自動でできあがります。

- **こんな時に:** 総合相談・生活困窮者支援の事前把握、窓口での「この人は他に何か手続きが要る？」の確認。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/43_kikan_cross.csv`（列: `宛名番号`・`氏名カナ`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 各業務の照会画面を開くメニュー名（CLICK_NAME「国保資格照会」など）を自分の画面に合わせる
- 照会のあと、メニューに戻るボタン名（CLICK_NAME「メニューへ戻る」）を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `1人ぶんで3つの業務を順に照会するよ。メニュー名は自分の画面に合わせてね` |  |
| 2 | `GROUP_START` グループ | `国保：資格照会` |  |
| 3 | `CLICK_NAME` 名前でクリック | `国保資格照会` |  |
| 4 | `WAIT` 待機 | `2500` |  |
| 5 | `GROUP_START` グループ | `番号欄にカーソルを置く` |  |
| 6 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `国保の照会画面で宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{氏名カナ}}）` |  |
| 8 | `GROUP_END` グループ終了 |  |  |
| 9 | `KEY` キー送信 | `^a` |  |
| 10 | `CSV` CSV列を貼付 | `1` |  |
| 11 | `KEY` キー送信 | `{ENTER}` |  |
| 12 | `WAIT` 待機 | `2000` |  |
| 13 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→そのまま続行` |  |
| 14 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 15 | `GROUP_START` グループ | `「国保資格」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 16 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 17 | `KEY` キー送信 | `^a` |  |
| 18 | `COPY` コピーして変数へ | `国保資格` |  |
| 19 | `GROUP_END` グループ終了 |  |  |
| 20 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「横断_{{宛名番号}}_国保」（ウィンドウ）` |  |
| 21 | `CLICK_NAME` 名前でクリック | `メニューへ戻る` |  |
| 22 | `WAIT` 待機 | `2000` |  |
| 23 | `GROUP_END` グループ終了 |  |  |
| 24 | `GROUP_START` グループ | `介護：認定照会` |  |
| 25 | `CLICK_NAME` 名前でクリック | `介護認定照会` |  |
| 26 | `WAIT` 待機 | `2500` |  |
| 27 | `GROUP_START` グループ | `番号欄にカーソルを置く` |  |
| 28 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 29 | `CONFIRM` 確認ポイント（人が確認） | `介護の照会画面で番号の欄をクリックしてから［▶ 続行］を押してね（{{氏名カナ}}）` |  |
| 30 | `GROUP_END` グループ終了 |  |  |
| 31 | `KEY` キー送信 | `^a` |  |
| 32 | `CSV` CSV列を貼付 | `1` |  |
| 33 | `KEY` キー送信 | `{ENTER}` |  |
| 34 | `WAIT` 待機 | `2000` |  |
| 35 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→そのまま続行` |  |
| 36 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 37 | `GROUP_START` グループ | `「要介護度」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 38 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 39 | `KEY` キー送信 | `^a` |  |
| 40 | `COPY` コピーして変数へ | `要介護度` |  |
| 41 | `GROUP_END` グループ終了 |  |  |
| 42 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「横断_{{宛名番号}}_介護」（ウィンドウ）` |  |
| 43 | `CLICK_NAME` 名前でクリック | `メニューへ戻る` |  |
| 44 | `WAIT` 待機 | `2000` |  |
| 45 | `GROUP_END` グループ終了 |  |  |
| 46 | `GROUP_START` グループ | `収納：納付状況照会` |  |
| 47 | `CLICK_NAME` 名前でクリック | `納付状況照会` |  |
| 48 | `WAIT` 待機 | `2500` |  |
| 49 | `GROUP_START` グループ | `番号欄にカーソルを置く` |  |
| 50 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 51 | `CONFIRM` 確認ポイント（人が確認） | `収納の照会画面で宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{氏名カナ}}）` |  |
| 52 | `GROUP_END` グループ終了 |  |  |
| 53 | `KEY` キー送信 | `^a` |  |
| 54 | `CSV` CSV列を貼付 | `1` |  |
| 55 | `KEY` キー送信 | `{ENTER}` |  |
| 56 | `WAIT` 待機 | `2000` |  |
| 57 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→そのまま続行` |  |
| 58 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 59 | `GROUP_START` グループ | `「未納額」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 60 | `CLICK_POS` 座標でクリック | `座標(600, 300)をクリック` |  |
| 61 | `KEY` キー送信 | `^a` |  |
| 62 | `COPY` コピーして変数へ | `未納額` |  |
| 63 | `GROUP_END` グループ終了 |  |  |
| 64 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「横断_{{宛名番号}}_収納」（ウィンドウ）` |  |
| 65 | `CLICK_NAME` 名前でクリック | `メニューへ戻る` |  |
| 66 | `WAIT` 待機 | `2000` |  |
| 67 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 業務を増やすときは、1つの業務のグループを複製してメニュー名・読み取り項目を変えます
- 「該当なし」が出ても（例：国保に未加入）その人の行は止めずに次の業務へ進みます（WINDOW_CHECK のモード CONTINUE）。該当なしの業務の読み取り値は空欄か前の画面の値になるので、画面の証跡と合わせて確認してください

**応用・発見のヒント**

- 読み取った値は同じ行の実行結果CSVに横並びになるので、Excelで開けば1人1行の総合一覧になります
- 照会だけなので、まずは自分の担当外の業務を見る「予習ロボット」として使うのもおすすめです

**見本CSV（先頭3行）**

| 宛名番号 | 氏名カナ |
| --- | --- |
| 1000001 | ミホン タロウ |
| 1000002 | シケン ハナコ |

<a id="kikan-cross-kyufu"></a>

### 住民登録と課税状況を照会して、給付金の対象かを判定する（上級）

1人ずつ、住民記録で住民状態を、税務で課税区分を照会し、「住民」で「非課税」なら「対象の見込み」と記録します。住民税非課税世帯向けの給付の事前確認に。

- **こんな時に:** 非課税世帯向けの給付金などで、対象者の確認を何百件もするとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/154_cross_kyufu.csv`（列: `宛名番号`・`氏名カナ`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 「住民記録照会」「課税状況照会」のメニュー名を自分の画面に合わせる
- 照会のあと、メニューに戻るボタン名（CLICK_NAME「メニューへ戻る」）を合わせる
- 読み取りグループ「住民状態」「課税区分」を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `SET_VAR` 変数に値を入れる | `📦 $住民状態 ← ` |  |
| 2 | `SET_VAR` 変数に値を入れる | `📦 $課税区分 ← ` |  |
| 3 | `GROUP_START` グループ | `住民記録` |  |
| 4 | `CLICK_NAME` 名前でクリック | `住民記録照会` |  |
| 5 | `WAIT` 待機 | `2500` |  |
| 6 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 7 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `住民記録の画面で宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{氏名カナ}}）` |  |
| 9 | `GROUP_END` グループ終了 |  |  |
| 10 | `KEY` キー送信 | `^a` |  |
| 11 | `TEXT` 文字列貼付 | `{{宛名番号}}` |  |
| 12 | `KEY` キー送信 | `{ENTER}` |  |
| 13 | `WAIT` 待機 | `2000` |  |
| 14 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→そのまま続行` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 16 | `GROUP_START` グループ | `「住民状態」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 17 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 18 | `KEY` キー送信 | `^a` |  |
| 19 | `COPY` コピーして変数へ | `住民状態` |  |
| 20 | `GROUP_END` グループ終了 |  |  |
| 21 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「{{宛名番号}}_住民記録照会」（ウィンドウ）` |  |
| 22 | `CLICK_NAME` 名前でクリック | `メニューへ戻る` |  |
| 23 | `WAIT` 待機 | `2000` |  |
| 24 | `GROUP_END` グループ終了 |  |  |
| 25 | `GROUP_START` グループ | `課税状況` |  |
| 26 | `CLICK_NAME` 名前でクリック | `課税状況照会` |  |
| 27 | `WAIT` 待機 | `2500` |  |
| 28 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 29 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 30 | `CONFIRM` 確認ポイント（人が確認） | `課税状況の画面で宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{氏名カナ}}）` |  |
| 31 | `GROUP_END` グループ終了 |  |  |
| 32 | `KEY` キー送信 | `^a` |  |
| 33 | `TEXT` 文字列貼付 | `{{宛名番号}}` |  |
| 34 | `KEY` キー送信 | `{ENTER}` |  |
| 35 | `WAIT` 待機 | `2000` |  |
| 36 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→そのまま続行` |  |
| 37 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 38 | `GROUP_START` グループ | `「課税区分」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 39 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 40 | `KEY` キー送信 | `^a` |  |
| 41 | `COPY` コピーして変数へ | `課税区分` |  |
| 42 | `GROUP_END` グループ終了 |  |  |
| 43 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「{{宛名番号}}_課税状況照会」（ウィンドウ）` |  |
| 44 | `CLICK_NAME` 名前でクリック | `メニューへ戻る` |  |
| 45 | `WAIT` 待機 | `2000` |  |
| 46 | `GROUP_END` グループ終了 |  |  |
| 47 | `IF_START` もし〜なら | `❓ もし 「{{$住民状態}}」が「住民」を含む なら` |  |
| 48 | `IF_START` もし〜なら | `❓ もし 「{{$課税区分}}」が「非課税」を含む なら` |  |
| 49 | `RECORD` 結果に記録する | `🧾 結果の「判定」に 対象の見込み` |  |
| 50 | `ELSE` そうでなければ |  |  |
| 51 | `RECORD` 結果に記録する | `🧾 結果の「判定」に 課税のため対象外の見込み` |  |
| 52 | `IF_END` もし〜ならここまで |  |  |
| 53 | `ELSE` そうでなければ |  |  |
| 54 | `RECORD` 結果に記録する | `🧾 結果の「判定」に 住民でない（転出・死亡など）` |  |
| 55 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 判定の言葉（住民・非課税）は、自分のシステムの表示に合わせて「もし〜なら」の右側を変えます

**応用・発見のヒント**

- 判定はあくまで見込みです。最終の判断は、結果CSVと画面の画像を見て人が行ってください
- 世帯単位の給付なら「世帯の人数と世帯主を照会して、給付の世帯一覧を作る」と組み合わせます

**見本CSV（先頭3行）**

| 宛名番号 | 氏名カナ |
| --- | --- |
| 1000001 | ミホン タロウ |
| 1000002 | シケン ハナコ |

<a id="kikan-cross-okuyami"></a>

### おくやみ窓口：亡くなった方の各業務の状況をまとめて照会（上級）

亡くなった方の宛名番号で、国保の資格・介護の認定・税の未納を順に照会して画面を保存し、読み取った値を1行にまとめます。ご遺族に案内する手続きの一覧づくりに。

- **こんな時に:** おくやみ窓口（死亡後の手続きの総合窓口）で、どの手続きが必要かを事前に洗い出すとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/155_cross_okuyami.csv`（列: `宛名番号`・`氏名カナ`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 各業務の照会画面を開くメニュー名（CLICK_NAME「国保資格照会」など）を自分の画面に合わせる
- 照会のあと、メニューに戻るボタン名（CLICK_NAME「メニューへ戻る」）を合わせる
- 読み取りグループ（国保資格・要介護度・未納額）を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `照会だけのロボットだよ。メニュー名は自分の画面に合わせてね` |  |
| 2 | `SET_VAR` 変数に値を入れる | `📦 $国保資格 ← ` |  |
| 3 | `SET_VAR` 変数に値を入れる | `📦 $要介護度 ← ` |  |
| 4 | `SET_VAR` 変数に値を入れる | `📦 $未納額 ← ` |  |
| 5 | `GROUP_START` グループ | `国保` |  |
| 6 | `CLICK_NAME` 名前でクリック | `国保資格照会` |  |
| 7 | `WAIT` 待機 | `2500` |  |
| 8 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 9 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 10 | `CONFIRM` 確認ポイント（人が確認） | `国保の画面で宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{氏名カナ}}）` |  |
| 11 | `GROUP_END` グループ終了 |  |  |
| 12 | `KEY` キー送信 | `^a` |  |
| 13 | `TEXT` 文字列貼付 | `{{宛名番号}}` |  |
| 14 | `KEY` キー送信 | `{ENTER}` |  |
| 15 | `WAIT` 待機 | `2000` |  |
| 16 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→そのまま続行` |  |
| 17 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 18 | `GROUP_START` グループ | `「国保資格」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 19 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 20 | `KEY` キー送信 | `^a` |  |
| 21 | `COPY` コピーして変数へ | `国保資格` |  |
| 22 | `GROUP_END` グループ終了 |  |  |
| 23 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「{{宛名番号}}_国保資格照会」（ウィンドウ）` |  |
| 24 | `CLICK_NAME` 名前でクリック | `メニューへ戻る` |  |
| 25 | `WAIT` 待機 | `2000` |  |
| 26 | `GROUP_END` グループ終了 |  |  |
| 27 | `GROUP_START` グループ | `介護` |  |
| 28 | `CLICK_NAME` 名前でクリック | `介護認定照会` |  |
| 29 | `WAIT` 待機 | `2500` |  |
| 30 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 31 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 32 | `CONFIRM` 確認ポイント（人が確認） | `介護の画面で宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{氏名カナ}}）` |  |
| 33 | `GROUP_END` グループ終了 |  |  |
| 34 | `KEY` キー送信 | `^a` |  |
| 35 | `TEXT` 文字列貼付 | `{{宛名番号}}` |  |
| 36 | `KEY` キー送信 | `{ENTER}` |  |
| 37 | `WAIT` 待機 | `2000` |  |
| 38 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→そのまま続行` |  |
| 39 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 40 | `GROUP_START` グループ | `「要介護度」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 41 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 42 | `KEY` キー送信 | `^a` |  |
| 43 | `COPY` コピーして変数へ | `要介護度` |  |
| 44 | `GROUP_END` グループ終了 |  |  |
| 45 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「{{宛名番号}}_介護認定照会」（ウィンドウ）` |  |
| 46 | `CLICK_NAME` 名前でクリック | `メニューへ戻る` |  |
| 47 | `WAIT` 待機 | `2000` |  |
| 48 | `GROUP_END` グループ終了 |  |  |
| 49 | `GROUP_START` グループ | `収納` |  |
| 50 | `CLICK_NAME` 名前でクリック | `納付状況照会` |  |
| 51 | `WAIT` 待機 | `2500` |  |
| 52 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 53 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 54 | `CONFIRM` 確認ポイント（人が確認） | `収納の画面で宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{氏名カナ}}）` |  |
| 55 | `GROUP_END` グループ終了 |  |  |
| 56 | `KEY` キー送信 | `^a` |  |
| 57 | `TEXT` 文字列貼付 | `{{宛名番号}}` |  |
| 58 | `KEY` キー送信 | `{ENTER}` |  |
| 59 | `WAIT` 待機 | `2000` |  |
| 60 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→そのまま続行` |  |
| 61 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 62 | `GROUP_START` グループ | `「未納額」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 63 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 64 | `KEY` キー送信 | `^a` |  |
| 65 | `COPY` コピーして変数へ | `未納額` |  |
| 66 | `GROUP_END` グループ終了 |  |  |
| 67 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「{{宛名番号}}_納付状況照会」（ウィンドウ）` |  |
| 68 | `CLICK_NAME` 名前でクリック | `メニューへ戻る` |  |
| 69 | `WAIT` 待機 | `2000` |  |
| 70 | `GROUP_END` グループ終了 |  |  |
| 71 | `SET_VAR` 変数に値を入れる | `📦 $案内 ← ` |  |
| 72 | `IF_START` もし〜なら | `❓ もし 「{{$国保資格}}」が空っぽでない なら` |  |
| 73 | `SET_VAR` 変数に値を入れる | `📦 $案内 ← {{$案内}}国保の資格喪失・葬祭費／` |  |
| 74 | `IF_END` もし〜ならここまで |  |  |
| 75 | `IF_START` もし〜なら | `❓ もし 「{{$要介護度}}」が空っぽでない なら` |  |
| 76 | `SET_VAR` 変数に値を入れる | `📦 $案内 ← {{$案内}}介護保険の資格喪失／` |  |
| 77 | `IF_END` もし〜ならここまで |  |  |
| 78 | `IF_START` もし〜なら | `❓ もし 「{{$未納額}}」が「0」より大きい なら` |  |
| 79 | `SET_VAR` 変数に値を入れる | `📦 $案内 ← {{$案内}}未納分の納付（相続人）／` |  |
| 80 | `IF_END` もし〜ならここまで |  |  |
| 81 | `RECORD` 結果に記録する | `🧾 結果の「案内する手続き」に {{$案内}}` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 「該当なし」が出ても（例：国保に未加入）止めずに次の業務へ進みます（WINDOW_CHECK のモード CONTINUE）
- 業務を増やすときは、1つの業務のグループを複製してメニュー名・読み取り項目を変えます
- 案内に載せる条件（読み取った値が空でない・未納額が0より大きい）は、自分の画面の表示に合わせて「もし〜なら」で変えます（例: 国保資格が「喪失」なら案内しない）

**応用・発見のヒント**

- 結果CSVを Word の差し込みに使えば、ご遺族向けの「必要な手続きの一覧」を作れます

**見本CSV（先頭3行）**

| 宛名番号 | 氏名カナ |
| --- | --- |
| 1000001 | ミホン タロウ |

<a id="kikan-cross-excel"></a>

### 照会した値を、元の Excel 台帳の同じ行へ書き戻す（中級）

台帳の宛名番号で住民状態と未納額を照会し、読み取った値を台帳ブックの C 列・D 列（同じ行）へ書き込みます。結果CSVを貼り直す手間がなくなります。

- **こんな時に:** 「基幹系で調べて Excel の台帳に書く」を、行ったり来たりしているとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/156_cross_excel.csv`（列: `宛名番号`・`氏名カナ`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 住民記録と納付状況の照会のメニュー名を自分の画面に合わせる
- 照会のあと、メニューに戻るボタン名（CLICK_NAME「メニューへ戻る」）を合わせる
- 読み取りグループ「住民状態」「未納額」を📍で合わせて有効化する
- 台帳ブック（見本は C:\RPA作業\台帳.xlsx）は閉じておく（開いていると書き込めません）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `SET_VAR` 変数に値を入れる | `📦 $住民状態 ← ` |  |
| 2 | `SET_VAR` 変数に値を入れる | `📦 $未納額 ← ` |  |
| 3 | `GROUP_START` グループ | `住民記録` |  |
| 4 | `CLICK_NAME` 名前でクリック | `住民記録照会` |  |
| 5 | `WAIT` 待機 | `2500` |  |
| 6 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 7 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `住民記録の画面で宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{氏名カナ}}）` |  |
| 9 | `GROUP_END` グループ終了 |  |  |
| 10 | `KEY` キー送信 | `^a` |  |
| 11 | `TEXT` 文字列貼付 | `{{宛名番号}}` |  |
| 12 | `KEY` キー送信 | `{ENTER}` |  |
| 13 | `WAIT` 待機 | `2000` |  |
| 14 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→そのまま続行` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 16 | `GROUP_START` グループ | `「住民状態」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 17 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 18 | `KEY` キー送信 | `^a` |  |
| 19 | `COPY` コピーして変数へ | `住民状態` |  |
| 20 | `GROUP_END` グループ終了 |  |  |
| 21 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「{{宛名番号}}_住民記録照会」（ウィンドウ）` |  |
| 22 | `CLICK_NAME` 名前でクリック | `メニューへ戻る` |  |
| 23 | `WAIT` 待機 | `2000` |  |
| 24 | `GROUP_END` グループ終了 |  |  |
| 25 | `GROUP_START` グループ | `収納` |  |
| 26 | `CLICK_NAME` 名前でクリック | `納付状況照会` |  |
| 27 | `WAIT` 待機 | `2500` |  |
| 28 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 29 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 30 | `CONFIRM` 確認ポイント（人が確認） | `収納の画面で宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{氏名カナ}}）` |  |
| 31 | `GROUP_END` グループ終了 |  |  |
| 32 | `KEY` キー送信 | `^a` |  |
| 33 | `TEXT` 文字列貼付 | `{{宛名番号}}` |  |
| 34 | `KEY` キー送信 | `{ENTER}` |  |
| 35 | `WAIT` 待機 | `2000` |  |
| 36 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→そのまま続行` |  |
| 37 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 38 | `GROUP_START` グループ | `「未納額」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 39 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 40 | `KEY` キー送信 | `^a` |  |
| 41 | `COPY` コピーして変数へ | `未納額` |  |
| 42 | `GROUP_END` グループ終了 |  |  |
| 43 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「{{宛名番号}}_納付状況照会」（ウィンドウ）` |  |
| 44 | `CLICK_NAME` 名前でクリック | `メニューへ戻る` |  |
| 45 | `WAIT` 待機 | `2000` |  |
| 46 | `GROUP_END` グループ終了 |  |  |
| 47 | `EXCEL_WRITE` Excelのセルに書く | `🖊 台帳.xlsx の C{{ROW+1}} に {{$住民状態}} を書く` |  |
| 48 | `EXCEL_WRITE` Excelのセルに書く | `🖊 台帳.xlsx の D{{ROW+1}} に {{$未納額}} を書く` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 書き込む列は EXCEL_WRITE のセル番地 C{{ROW+1}} の C を変えます（1行目は見出しなので ROW+1 にしています）

**応用・発見のヒント**

- 台帳から CSV を作るときは、Excel の「名前を付けて保存」で CSV UTF-8 を選びます
- 書き込みのたびに保存されるので、途中で止めても続きから再開できます

**見本CSV（先頭3行）**

| 宛名番号 | 氏名カナ |
| --- | --- |
| 1000001 | ミホン タロウ |
| 1000002 | シケン ハナコ |

<a id="kikan-cross-transfer"></a>

### 基幹系で調べた住所を、福祉システムの画面へ転記する（上級）

基幹系で宛名番号から住所を読み取り、福祉システム（GPRIME）に切り替えて、受給者の住所欄に入力します。2つのシステムを行き来する転記をまとめて行います。

- **こんな時に:** 住所が変わった受給者の情報を、基幹系から福祉システムへ手で写しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/157_cross_transfer.csv`（列: `宛名番号`・`受給者番号`）

**準備**

- 対象ウィンドウ「基幹系」「GPRIME」を、🔍一覧で実際の画面タイトルに合わせる（SWITCH の2か所）
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 基幹系は宛名照会、福祉システムは住所変更の画面を開いておく
- 読み取りグループ「住所」を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `SET_VAR` 変数に値を入れる | `📦 $住所 ← ` |  |
| 2 | `GROUP_START` グループ | `基幹系：住所を読み取る` |  |
| 3 | `SWITCH` ウィンドウ切替 | `基幹系` |  |
| 4 | `GROUP_START` グループ | `宛名番号欄にカーソルを置く` |  |
| 5 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 6 | `CONFIRM` 確認ポイント（人が確認） | `基幹系の宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{宛名番号}}）` |  |
| 7 | `GROUP_END` グループ終了 |  |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `{{宛名番号}}` |  |
| 10 | `KEY` キー送信 | `{ENTER}` |  |
| 11 | `WAIT` 待機 | `2000` |  |
| 12 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 13 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 14 | `GROUP_START` グループ | `「住所」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 15 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 16 | `KEY` キー送信 | `^a` |  |
| 17 | `COPY` コピーして変数へ | `住所` |  |
| 18 | `GROUP_END` グループ終了 |  |  |
| 19 | `GROUP_END` グループ終了 |  |  |
| 20 | `GROUP_START` グループ | `福祉システム：住所を入力` |  |
| 21 | `SWITCH` ウィンドウ切替 | `GPRIME` |  |
| 22 | `GROUP_START` グループ | `受給者番号欄にカーソルを置く` |  |
| 23 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 24 | `CONFIRM` 確認ポイント（人が確認） | `福祉システムの受給者番号の欄をクリックしてから［▶ 続行］を押してね（{{受給者番号}}）` |  |
| 25 | `GROUP_END` グループ終了 |  |  |
| 26 | `KEY` キー送信 | `^a` |  |
| 27 | `TEXT` 文字列貼付 | `{{受給者番号}}` |  |
| 28 | `KEY` キー送信 | `{ENTER}` |  |
| 29 | `WAIT` 待機 | `2000` |  |
| 30 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 31 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 32 | `KEY` キー送信 | `{TAB 2}` |  |
| 33 | `KEY` キー送信 | `^a` |  |
| 34 | `TEXT` 文字列貼付 | `{{$住所}}` |  |
| 35 | `CONFIRM` 確認ポイント（人が確認） | `住所「{{$住所}}」で合っているか確認してね。OKなら［▶ 続行］で登録するよ` |  |
| 36 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 37 | `WAIT` 待機 | `2000` |  |
| 38 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 39 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「転記_{{受給者番号}}」（ウィンドウ）` |  |
| 40 | `GROUP_END` グループ終了 |  |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 福祉システムで住所の欄まで TAB で移る回数（見本は2回）を合わせます

**応用・発見のヒント**

- 読み取った住所は登録の前の確認ポイントに出るので、写し間違いがないか目で確かめられます

**見本CSV（先頭3行）**

| 宛名番号 | 受給者番号 |
| --- | --- |
| 1000001 | 0000001 |
| 1000002 | 0000002 |

<a id="kikan-field-lookup"></a>

### 座標合わせなし：欄の名前で照会して、値を名前で読み取る（初級）

「宛名番号」の欄を名前で探して番号を入れ、照会したあと「住所」「電話番号」の欄を名前で読み取ります。座標（📍）もTABの回数も合わせなくてよい、いちばん作りやすい照会ロボットです。

- **こんな時に:** 照会画面の値を一覧にしたいけれど、座標合わせが大変だったとき。画面の配置が変わっても動きます。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/158_field_lookup.csv`（列: `宛名番号`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- 照会画面を開いておく
- 各ステップの編集画面で［🎯 部品を指す］を押し、欄を指して名前を合わせる（見本の「宛名番号」「住所」「電話番号」は架空の名前です）
- ［🔍 見つかるか試す］で、赤い枠が正しい欄を囲むか確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `欄は名前で探すよ。［🎯 部品を指す］で欄の名前を合わせてね` |  |
| 2 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 3 | `KEY` キー送信 | `{ENTER}` |  |
| 4 | `WAIT` 待機 | `2000` |  |
| 5 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 6 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「住所」の値を読む → $住所` |  |
| 7 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「電話番号」の値を読む → $電話番号` |  |
| 8 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「照会_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読み取る欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会）に変えます

**応用・発見のヒント**

- 読み取った値は実行結果CSVの列になるので、Excel で開けばそのまま一覧表です
- 最初は［⏯ 1ステップずつ］（F10）で実行して、1つずつ確かめると安心です

**見本CSV（先頭3行）**

| 宛名番号 |
| --- |
| 1000001 |
| 1000002 |

<a id="kikan-cross-tenshutsu"></a>

### 転出する方の、各業務の手続き残り（国保・介護・税・児童手当）をまとめて照会する（中級）

宛名番号で、国保の資格・介護の認定・未納の税・児童手当の受給を順に照会して、手続きの残りを一覧にします。

- **こんな時に:** 転出の窓口で、ほかの課の手続きが必要かを一度に確かめたいとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/333_cross_tenshutsu.csv`（列: `宛名番号`・`氏名カナ`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `総合照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「国保資格」の値を読む → $国保` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「介護認定」の値を読む → $介護` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「未納額」の値を読む → $未納` |  |
| 12 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「児童手当」の値を読む → $児童手当` |  |
| 13 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「転出する方の、各_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます
- 業務ごとに画面が分かれているシステムでは、「名前でクリック」で業務のメニューを開いてから読み取るように、ステップを足します

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 宛名番号 | 氏名カナ |
| --- | --- |
| 000000000101 | ミホン タロウ |
| 000000000102 | シケン ハナコ |

<a id="kikan-cross-hinkon"></a>

### 生活に困っている方の支援につなぐため、税・国保・水道の滞納をまとめて照会する（上級）

宛名番号で、住民税・国保税・水道料金の未納額を照会して、相談につなぐための一覧にします。

- **こんな時に:** 生活困窮者の自立相談で、本人の同意を得て各課の状況を確かめるとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/334_cross_hinkon.csv`（列: `宛名番号`・`氏名カナ`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる
- 本人の同意書がある方だけを CSV に入れる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `総合照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「住民税未納」の値を読む → $住民税` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「国保税未納」の値を読む → $国保税` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「水道未納」の値を読む → $水道` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「生活に困っている_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 宛名番号 | 氏名カナ |
| --- | --- |
| 000000000101 | ミホン タロウ |

<a id="kikan-cross-saigai"></a>

### 災害のあと、被災した世帯の世帯員と課税状況をまとめて照会する（中級）

宛名番号で照会して、「世帯の人数」「世帯主」「課税区分」を読み取り、支援金や減免の一覧を作ります。

- **こんな時に:** 罹災証明の発行や、被災者への支援を始めるとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/335_cross_saigai.csv`（列: `宛名番号`・`被害の程度`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `総合照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「世帯人数」の値を読む → $世帯人数` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「世帯主」の値を読む → $世帯主` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「課税区分」の値を読む → $課税区分` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「災害のあと、被災_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 宛名番号 | 被害の程度 |
| --- | --- |
| 000000000101 | 半壊 |
| 000000000103 | 全壊 |

<a id="watch-kikan-guard"></a>

### 見張りつき照会：お知らせ・該当なし・セッション切れがいつ出ても対処する（上級）

宛名番号で照会して画面を保存する一括処理に、3つの見張りを付けています。「お知らせ」は閉じて続け、「該当者がいません」はその行を打ち切って次の行へ、「セッション」（有効期限切れ）はアラームを鳴らして止めます。

- **こんな時に:** 件数の多い照会・入力で、ときどき出るお知らせや、時間がたつと出るセッション切れの画面で止まってしまうとき。
- **対象ウィンドウ:** `基幹系`
- **見本CSV:** `samples/385_kikan_guard.csv`（列: `宛名番号`・`氏名カナ`）

**準備**

- 対象ウィンドウ「基幹系」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・ボタン名は架空の例。自分の画面の表記に合わせる
- マクロの段の［👁 見張り（3）］で、見張るウィンドウのタイトルを自分のシステムの表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見張りが3つ付いているよ（［👁 見張り（3）］）。お知らせ・該当なし・セッション切れが、どのステップのあとに出ても対処するよ` |  |
| 2 | `CLICK_NAME` 名前でクリック | `宛名照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `GROUP_START` グループ | `番号欄にカーソルを置く` |  |
| 5 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 6 | `CONFIRM` 確認ポイント（人が確認） | `照会画面で宛名番号の欄をクリックしてから［▶ 続行］を押してね（{{氏名カナ}}）` |  |
| 7 | `GROUP_END` グループ終了 |  |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `CSV` CSV列を貼付 | `1` |  |
| 10 | `KEY` キー送信 | `{ENTER}` |  |
| 11 | `WAIT` 待機 | `2000` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「照会_{{宛名番号}}」（ウィンドウ）` |  |
| 13 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 照会した` |  |
| 14 | `CLICK_NAME` 名前でクリック | `メニューへ戻る` |  |
| 15 | `WAIT` 待機 | `2000` |  |

**見張り**（マクロの段の［👁 見張り］に入ります。実行中、ステップの前に毎回このウィンドウが出ていないかを見ます）

| ウィンドウのタイトル | 出たら押すキー | そのあとの動き |
| --- | --- | --- |
| `お知らせ` | `{ENTER}` | キーを押して、そのまま続ける |
| `該当者がいません` | `{ENTER}` | この行を打ち切って次の行へ |
| `セッション` | `{ENTER}` | 止める（アラーム＋緊急停止） |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で番号の欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化し、確認ポイントを無効化すると完全自動になります
- セッション切れのときにログインし直して続けたいときは、ログインの手順を別のマクロにして、見張りの動きを「マクロを呼び出してから続ける」にします
- 「該当者がいません」で打ち切った行は、［↓ エラー行をCSV保存］でまとめて確かめられます

**応用・発見のヒント**

- 見張りはステップの前に毎回調べるので、どのステップのあとに出ても対処できます。本当に必要なものだけにすると、速さへの影響が少なくなります
- 見張りはマクロと一緒に保存され、［📤 書出］で同僚に渡すときも一緒に渡ります

**見本CSV（先頭3行）**

| 宛名番号 | 氏名カナ |
| --- | --- |
| 1000001 | ミホン タロウ |
| 1000002 | シケン ハナコ |
| 1000003 | レンシュウ イチロウ |

## 庶務事務システム

<a id="shomu-nenkyu"></a>

### 年次休暇の申請を一括入力（初級）

取得日・区分（全日／午前／午後／時間）・時間数・理由をCSVに並べて、休暇申請を1件ずつ入力します。申請ボタンの前に確認ポイントがあります。

- **こんな時に:** 夏休みの前や年度末に、まとめて休暇を申請するとき。
- **対象ウィンドウ:** `庶務事務`
- **見本CSV:** `samples/44_shomu_nenkyu.csv`（列: `取得日`・`区分`・`時間数`・`理由`）

**準備**

- 対象ウィンドウ「庶務事務」を、🔍一覧で実際の画面タイトルに合わせる（ブラウザで使うシステムなら Edge のタブのタイトル）
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 休暇申請の画面の開き方を確認し、CLICK_NAME「休暇申請」を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `休暇申請` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `取得日欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `取得日の入力欄をクリックしてから［▶ 続行］を押してね（{{取得日}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `TEXT` 文字列貼付 | `{{取得日}}` |  |
| 9 | `KEY` キー送信 | `{TAB}` |  |
| 10 | `TEXT` 文字列貼付 | `{{区分}}` |  |
| 11 | `KEY` キー送信 | `{TAB}` |  |
| 12 | `KEY` キー送信 | `^a` |  |
| 13 | `TEXT` 文字列貼付 | `{{時間数}}` |  |
| 14 | `KEY` キー送信 | `{TAB}` |  |
| 15 | `KEY` キー送信 | `^a` |  |
| 16 | `TEXT` 文字列貼付 | `{{理由}}` |  |
| 17 | `CONFIRM` 確認ポイント（人が確認） | `{{取得日}}（{{区分}}）の休暇申請で合っているか確認してね。OKなら［▶ 続行］で申請するよ` |  |
| 18 | `CLICK_NAME` 名前でクリック | `申請` |  |
| 19 | `WAIT` 待機 | `2000` |  |
| 20 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 21 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「休暇申請_{{取得日}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 区分がプルダウンの場合は、TEXT ではなく KEY（{DOWN} など）で選ぶよう直します
- 時間休でないときは時間数を空欄にすると、貼り付けを飛ばします

**応用・発見のヒント**

- 課の休暇計画表（Excel）をCSVで保存すれば、そのまま申請データになります

**見本CSV（先頭3行）**

| 取得日 | 区分 | 時間数 | 理由 |
| --- | --- | --- | --- |
| 2026/10/09 | 全日 |  | 私用のため |
| 2026/10/16 | 午前 |  | 通院のため |
| 2026/10/23 | 時間 | 2 | 家族の用事のため |

<a id="shomu-chokin"></a>

### 時間外勤務の事前申請を一括入力（中級）

日付・開始時刻・終了時刻・業務内容をCSVから入力して、時間外勤務（命令）の申請を出します。

- **こんな時に:** 繁忙期に、決まった曜日の時間外勤務をまとめて事前申請するとき。
- **対象ウィンドウ:** `庶務事務`
- **見本CSV:** `samples/45_shomu_chokin.csv`（列: `日付`・`開始時刻`・`終了時刻`・`業務内容`）

**準備**

- 対象ウィンドウ「庶務事務」を、🔍一覧で実際の画面タイトルに合わせる（ブラウザで使うシステムなら Edge のタブのタイトル）
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 時間外勤務申請の画面の開き方を確認し、CLICK_NAME「時間外勤務申請」を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `時間外勤務申請` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `日付欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `日付の入力欄をクリックしてから［▶ 続行］を押してね（{{日付}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `TEXT` 文字列貼付 | `{{日付}}` |  |
| 9 | `KEY` キー送信 | `{TAB}` |  |
| 10 | `KEY` キー送信 | `^a` |  |
| 11 | `TEXT` 文字列貼付 | `{{開始時刻}}` |  |
| 12 | `KEY` キー送信 | `{TAB}` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `TEXT` 文字列貼付 | `{{終了時刻}}` |  |
| 15 | `KEY` キー送信 | `{TAB}` |  |
| 16 | `KEY` キー送信 | `^a` |  |
| 17 | `TEXT` 文字列貼付 | `{{業務内容}}` |  |
| 18 | `CONFIRM` 確認ポイント（人が確認） | `{{日付}} {{開始時刻}}〜{{終了時刻}} で合っているか確認してね。OKなら［▶ 続行］で申請するよ` |  |
| 19 | `CLICK_NAME` 名前でクリック | `申請` |  |
| 20 | `WAIT` 待機 | `2000` |  |
| 21 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 22 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「時間外申請_{{日付}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 時刻が「時」「分」の別々の欄なら、CSVの列を分けて TEXT と KEY {TAB} を増やします

**応用・発見のヒント**

- 業務内容に {{日付}} や {{ROW}} を差し込むと、件名に通し番号が付けられます

**見本CSV（先頭3行）**

| 日付 | 開始時刻 | 終了時刻 | 業務内容 |
| --- | --- | --- | --- |
| 2026/10/05 | 17:15 | 19:15 | 申請書類の審査 |
| 2026/10/07 | 17:15 | 18:45 | 支払データの作成 |
| 2026/10/12 | 17:15 | 20:00 | 決算資料の作成 |

<a id="shomu-dakoku"></a>

### 打刻漏れ（出退勤時刻）の修正申請を一括入力（中級）

打刻を忘れた日の出勤・退勤時刻と理由を入力して、勤務時間の修正申請を出します。

- **こんな時に:** 出張や研修で打刻できなかった日が何日もあるとき。
- **対象ウィンドウ:** `庶務事務`
- **見本CSV:** `samples/46_shomu_dakoku.csv`（列: `日付`・`出勤時刻`・`退勤時刻`・`理由`）

**準備**

- 対象ウィンドウ「庶務事務」を、🔍一覧で実際の画面タイトルに合わせる（ブラウザで使うシステムなら Edge のタブのタイトル）
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 勤務時間修正（打刻修正）の画面の開き方を確認し、CLICK_NAME「打刻修正申請」を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `打刻修正申請` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `日付欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `日付の入力欄をクリックしてから［▶ 続行］を押してね（{{日付}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `TEXT` 文字列貼付 | `{{日付}}` |  |
| 9 | `KEY` キー送信 | `{TAB}` |  |
| 10 | `KEY` キー送信 | `^a` |  |
| 11 | `TEXT` 文字列貼付 | `{{出勤時刻}}` |  |
| 12 | `KEY` キー送信 | `{TAB}` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `TEXT` 文字列貼付 | `{{退勤時刻}}` |  |
| 15 | `KEY` キー送信 | `{TAB}` |  |
| 16 | `KEY` キー送信 | `^a` |  |
| 17 | `TEXT` 文字列貼付 | `{{理由}}` |  |
| 18 | `CONFIRM` 確認ポイント（人が確認） | `{{日付}} 出勤 {{出勤時刻}}・退勤 {{退勤時刻}} で合っているか確認してね。OKなら［▶ 続行］で申請するよ` |  |
| 19 | `CLICK_NAME` 名前でクリック | `申請` |  |
| 20 | `WAIT` 待機 | `2000` |  |
| 21 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 出張の予定表から日付と時刻をCSVにすれば、出張から戻った日にまとめて申請できます

**見本CSV（先頭3行）**

| 日付 | 出勤時刻 | 退勤時刻 | 理由 |
| --- | --- | --- | --- |
| 2026/10/01 | 8:30 | 17:15 | 出張のため打刻できず |
| 2026/10/02 | 8:30 | 17:15 | 研修のため打刻できず |

<a id="shomu-zan"></a>

### 職員ごとの休暇残日数・時間外勤務時間を照会して一覧化（初級）

庶務担当向け。職員番号を1件ずつ照会し、年休の残日数と当月の時間外勤務時間を読み取って、画面を保存します。見るだけのロボットです。

- **こんな時に:** 年休の取得促進、時間外勤務が多い職員の把握、課内の勤務状況の点検。
- **対象ウィンドウ:** `庶務事務`
- **見本CSV:** `samples/47_shomu_zan.csv`（列: `職員番号`・`氏名`）

**準備**

- 対象ウィンドウ「庶務事務」を、🔍一覧で実際の画面タイトルに合わせる（ブラウザで使うシステムなら Edge のタブのタイトル）
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 職員の勤務状況を照会する画面を開いておく
- 読み取りグループ「年休残日数」「時間外勤務時間」を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `職員番号欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `職員番号の入力欄をクリックしてから［▶ 続行］を押してね（{{氏名}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `CSV` CSV列を貼付 | `1` |  |
| 7 | `KEY` キー送信 | `{ENTER}` |  |
| 8 | `WAIT` 待機 | `2000` |  |
| 9 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `GROUP_START` グループ | `「年休残日数」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 12 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `COPY` コピーして変数へ | `年休残日数` |  |
| 15 | `GROUP_END` グループ終了 |  |  |
| 16 | `GROUP_START` グループ | `「時間外勤務時間」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 17 | `CLICK_POS` 座標でクリック | `座標(600, 280)をクリック` |  |
| 18 | `KEY` キー送信 | `^a` |  |
| 19 | `COPY` コピーして変数へ | `時間外勤務時間` |  |
| 20 | `GROUP_END` グループ終了 |  |  |
| 21 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「勤務状況_{{職員番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 結果CSVを Excel で並べ替えれば、残日数の少ない人・時間外の多い人がすぐ分かります

**見本CSV（先頭3行）**

| 職員番号 | 氏名 |
| --- | --- |
| E0001 | 見本 太郎 |
| E0002 | 試験 花子 |
| E0003 | 練習 一郎 |

<a id="shomu-jisseki"></a>

### 時間外勤務の実績報告を一括入力（中級）

事前申請した時間外勤務を日付で探して開き、実際の開始・終了時刻と休憩時間を入力して実績を報告します。

- **こんな時に:** 月末にまとめて実績報告をするとき。事前申請の時刻と実績が違った日だけCSVに並べてもOKです。
- **対象ウィンドウ:** `庶務事務`
- **見本CSV:** `samples/48_shomu_jisseki.csv`（列: `日付`・`実績開始`・`実績終了`・`休憩時間（分）`・`備考`）

**準備**

- 対象ウィンドウ「庶務事務」を、🔍一覧で実際の画面タイトルに合わせる（ブラウザで使うシステムなら Edge のタブのタイトル）
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 実績報告の画面の開き方を確認し、CLICK_NAME「実績報告」「実績入力」を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `実績報告` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `日付の検索欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `時間外勤務の一覧で、日付の検索欄をクリックしてから［▶ 続行］を押してね（{{日付}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `TEXT` 文字列貼付 | `{{日付}}` |  |
| 9 | `KEY` キー送信 | `{ENTER}` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 12 | `CLICK_NAME` 名前でクリック | `実績入力` |  |
| 13 | `WAIT` 待機 | `2000` |  |
| 14 | `GROUP_START` グループ | `実績開始欄にカーソルを置く` |  |
| 15 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 16 | `CONFIRM` 確認ポイント（人が確認） | `実績の開始時刻の欄をクリックしてから［▶ 続行］を押してね（{{日付}}）` |  |
| 17 | `GROUP_END` グループ終了 |  |  |
| 18 | `KEY` キー送信 | `^a` |  |
| 19 | `TEXT` 文字列貼付 | `{{実績開始}}` |  |
| 20 | `KEY` キー送信 | `{TAB}` |  |
| 21 | `KEY` キー送信 | `^a` |  |
| 22 | `TEXT` 文字列貼付 | `{{実績終了}}` |  |
| 23 | `KEY` キー送信 | `{TAB}` |  |
| 24 | `KEY` キー送信 | `^a` |  |
| 25 | `TEXT` 文字列貼付 | `{{休憩時間（分）}}` |  |
| 26 | `KEY` キー送信 | `{TAB}` |  |
| 27 | `KEY` キー送信 | `^a` |  |
| 28 | `TEXT` 文字列貼付 | `{{備考}}` |  |
| 29 | `CONFIRM` 確認ポイント（人が確認） | `{{日付}} 実績 {{実績開始}}〜{{実績終了}}（休憩 {{休憩時間（分）}} 分）で合っているか確認してね。OKなら［▶ 続行］で報告するよ` |  |
| 30 | `CLICK_NAME` 名前でクリック | `報告` |  |
| 31 | `WAIT` 待機 | `2000` |  |
| 32 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 33 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「時間外実績_{{日付}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 申請の一覧が表で表示されるシステムでは、検索のかわりに CLICK_POS で行を選ぶ方法もあります

**応用・発見のヒント**

- パソコンのログオン・ログオフ時刻の記録などから実績を作れば、手入力の時刻の誤りも減らせます

**見本CSV（先頭3行）**

| 日付 | 実績開始 | 実績終了 | 休憩時間（分） | 備考 |
| --- | --- | --- | --- | --- |
| 2026/10/05 | 17:15 | 19:45 | 0 | 審査件数が多かったため延長 |
| 2026/10/07 | 17:15 | 18:30 | 0 |  |
| 2026/10/12 | 17:15 | 20:30 | 15 | 決算資料の修正対応 |

<a id="shomu-tokkyu"></a>

### 夏季休暇などの特別休暇を申請（初級）

夏季休暇・結婚休暇・ボランティア休暇などの特別休暇を、取得日・休暇の種類・理由の順に入力して申請します。

- **こんな時に:** 夏季休暇を数日に分けて取るとき、まとめて申請しておきたいとき。
- **対象ウィンドウ:** `庶務事務`
- **見本CSV:** `samples/49_shomu_tokkyu.csv`（列: `取得日`・`休暇の種類`・`理由`）

**準備**

- 対象ウィンドウ「庶務事務」を、🔍一覧で実際の画面タイトルに合わせる（ブラウザで使うシステムなら Edge のタブのタイトル）
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 特別休暇の申請画面の開き方を確認し、CLICK_NAME「特別休暇申請」を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `特別休暇申請` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `取得日欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `取得日の入力欄をクリックしてから［▶ 続行］を押してね（{{取得日}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `TEXT` 文字列貼付 | `{{取得日}}` |  |
| 9 | `KEY` キー送信 | `{TAB}` |  |
| 10 | `TEXT` 文字列貼付 | `{{休暇の種類}}` |  |
| 11 | `KEY` キー送信 | `{TAB}` |  |
| 12 | `KEY` キー送信 | `^a` |  |
| 13 | `TEXT` 文字列貼付 | `{{理由}}` |  |
| 14 | `CONFIRM` 確認ポイント（人が確認） | `{{取得日}} の{{休暇の種類}}で合っているか確認してね。OKなら［▶ 続行］で申請するよ` |  |
| 15 | `CLICK_NAME` 名前でクリック | `申請` |  |
| 16 | `WAIT` 待機 | `2000` |  |
| 17 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 18 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「特別休暇_{{取得日}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 休暇の種類がプルダウンの場合は、TEXT ではなく KEY（{DOWN} など）で選ぶよう直します

**応用・発見のヒント**

- 年次休暇のテンプレートと同じCSVの形にしておくと、休暇計画表から両方まとめて作れます

**見本CSV（先頭3行）**

| 取得日 | 休暇の種類 | 理由 |
| --- | --- | --- |
| 2026/08/12 | 夏季休暇 | 夏季休暇のため |
| 2026/08/13 | 夏季休暇 | 夏季休暇のため |
| 2026/08/14 | 夏季休暇 | 夏季休暇のため |

<a id="shomu-furikae"></a>

### 週休日の振替を申請（中級）

土日のイベント出勤などで週休日に勤務する日と、その代わりに休む日（振替先）をセットで申請します。

- **こんな時に:** 選挙事務・イベント・防災訓練などで土日出勤が続くとき。
- **対象ウィンドウ:** `庶務事務`
- **見本CSV:** `samples/50_shomu_furikae.csv`（列: `勤務する日`・`振替先の日`・`理由`）

**準備**

- 対象ウィンドウ「庶務事務」を、🔍一覧で実際の画面タイトルに合わせる（ブラウザで使うシステムなら Edge のタブのタイトル）
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 週休日の振替申請の画面の開き方を確認し、CLICK_NAME「週休日振替」を合わせる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `週休日振替` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `勤務する日の欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `勤務する日の入力欄をクリックしてから［▶ 続行］を押してね（{{勤務する日}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `TEXT` 文字列貼付 | `{{勤務する日}}` |  |
| 9 | `KEY` キー送信 | `{TAB}` |  |
| 10 | `KEY` キー送信 | `^a` |  |
| 11 | `TEXT` 文字列貼付 | `{{振替先の日}}` |  |
| 12 | `KEY` キー送信 | `{TAB}` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `TEXT` 文字列貼付 | `{{理由}}` |  |
| 15 | `CONFIRM` 確認ポイント（人が確認） | `{{勤務する日}} に勤務して {{振替先の日}} に休む、で合っているか確認してね。OKなら［▶ 続行］で申請するよ` |  |
| 16 | `CLICK_NAME` 名前でクリック | `申請` |  |
| 17 | `WAIT` 待機 | `2000` |  |
| 18 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 19 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「週休日振替_{{勤務する日}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 振替先の日を {{勤務する日}} から何日後、のように自分で決めておくと、CSV作りが Excel の数式だけで済みます

**見本CSV（先頭3行）**

| 勤務する日 | 振替先の日 | 理由 |
| --- | --- | --- |
| 2026/10/18 | 2026/10/20 | 市民まつり運営のため |
| 2026/10/25 | 2026/10/27 | 防災訓練のため |

<a id="shomu-ryoko"></a>

### 出張（旅行命令）を申請（中級）

出発日・帰着日・用務先・用務内容・交通手段を入力して、出張（旅行命令）の申請を出します。

- **こんな時に:** 研修や会議の出張が続くとき、年間の予定が決まっている定例の出張をまとめて申請するとき。
- **対象ウィンドウ:** `庶務事務`
- **見本CSV:** `samples/51_shomu_ryoko.csv`（列: `出発日`・`帰着日`・`用務先`・`用務内容`・`交通手段`）

**準備**

- 対象ウィンドウ「庶務事務」を、🔍一覧で実際の画面タイトルに合わせる（ブラウザで使うシステムなら Edge のタブのタイトル）
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 旅行命令（出張）申請の画面の開き方を確認し、CLICK_NAME「出張申請」を合わせる
- 旅費の計算画面が続くシステムでは、計算と確認の手順を足す

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `出張申請` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `出発日欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `出発日の入力欄をクリックしてから［▶ 続行］を押してね（{{用務先}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `TEXT` 文字列貼付 | `{{出発日}}` |  |
| 9 | `KEY` キー送信 | `{TAB}` |  |
| 10 | `KEY` キー送信 | `^a` |  |
| 11 | `TEXT` 文字列貼付 | `{{帰着日}}` |  |
| 12 | `KEY` キー送信 | `{TAB}` |  |
| 13 | `KEY` キー送信 | `^a` |  |
| 14 | `TEXT` 文字列貼付 | `{{用務先}}` |  |
| 15 | `KEY` キー送信 | `{TAB}` |  |
| 16 | `KEY` キー送信 | `^a` |  |
| 17 | `TEXT` 文字列貼付 | `{{用務内容}}` |  |
| 18 | `KEY` キー送信 | `{TAB}` |  |
| 19 | `TEXT` 文字列貼付 | `{{交通手段}}` |  |
| 20 | `CONFIRM` 確認ポイント（人が確認） | `{{出発日}}〜{{帰着日}} {{用務先}}（{{用務内容}}）で合っているか確認してね。OKなら［▶ 続行］で申請するよ` |  |
| 21 | `CLICK_NAME` 名前でクリック | `申請` |  |
| 22 | `WAIT` 待機 | `2000` |  |
| 23 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 24 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「出張申請_{{出発日}}_{{用務先}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 日帰りの出張だけなら、帰着日の列に出発日と同じ日付を入れておきます

**応用・発見のヒント**

- 研修の案内メールから日付と会場をCSVに写すだけで、申請までが一続きになります

**見本CSV（先頭3行）**

| 出発日 | 帰着日 | 用務先 | 用務内容 | 交通手段 |
| --- | --- | --- | --- | --- |
| 2026/10/14 | 2026/10/14 | 見本県庁 | 担当者会議への出席 | 電車 |
| 2026/11/05 | 2026/11/06 | 見本市研修センター | 実務研修の受講 | 電車 |

<a id="shomu-chokin-check"></a>

### 時間外勤務時間の月累計・年累計を職員ごとに確認（中級）

庶務担当・管理職向け。職員番号と対象月で照会し、その月の時間外勤務時間と年間の累計を読み取ります。結果CSVを Excel で開けば、所属の目安を超えそうな人がすぐ分かります。

- **こんな時に:** 毎月の時間外勤務の点検、働き方の見直しの資料づくり。
- **対象ウィンドウ:** `庶務事務`
- **見本CSV:** `samples/52_shomu_chokin_check.csv`（列: `職員番号`・`氏名`・`対象月`）

**準備**

- 対象ウィンドウ「庶務事務」を、🔍一覧で実際の画面タイトルに合わせる（ブラウザで使うシステムなら Edge のタブのタイトル）
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 時間外勤務の集計（照会）画面を開いておく
- 読み取りグループ「月の時間外勤務時間」「年の累計」を📍で合わせて有効化する

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `職員番号欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `職員番号の入力欄をクリックしてから［▶ 続行］を押してね（{{氏名}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `CSV` CSV列を貼付 | `1` |  |
| 7 | `KEY` キー送信 | `{TAB}` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `{{対象月}}` |  |
| 10 | `KEY` キー送信 | `{ENTER}` |  |
| 11 | `WAIT` 待機 | `2000` |  |
| 12 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 13 | `GROUP_START` グループ | `「月の時間外勤務時間」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 14 | `CLICK_POS` 座標でクリック | `座標(600, 250)をクリック` |  |
| 15 | `KEY` キー送信 | `^a` |  |
| 16 | `COPY` コピーして変数へ | `月の時間外勤務時間` |  |
| 17 | `GROUP_END` グループ終了 |  |  |
| 18 | `GROUP_START` グループ | `「年の累計」を読み取る（📍で座標を合わせてから有効化）` | 無効（調整してから有効化） |
| 19 | `CLICK_POS` 座標でクリック | `座標(600, 280)をクリック` |  |
| 20 | `KEY` キー送信 | `^a` |  |
| 21 | `COPY` コピーして変数へ | `年の累計` |  |
| 22 | `GROUP_END` グループ終了 |  |  |
| 23 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「時間外集計_{{対象月}}_{{職員番号…」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- Excel の条件付き書式で、所属で決めた目安の時間を超えたセルに色を付ければ、そのまま点検表になります
- 毎月同じCSV（対象月だけ変える）を流せば、月ごとの推移表が作れます

**見本CSV（先頭3行）**

| 職員番号 | 氏名 | 対象月 |
| --- | --- | --- |
| E0001 | 見本 太郎 | 2026/09 |
| E0002 | 試験 花子 | 2026/09 |
| E0003 | 練習 一郎 | 2026/09 |

<a id="shomu-shukkinbo"></a>

### 出勤簿（月の勤務実績）を職員ごとに画面保存（初級）

庶務担当向け。職員ごとに月の勤務実績（出勤簿）を表示して、画面をPNGで保存します。見るだけのロボットです。

- **こんな時に:** 月末の出勤簿の点検、監査への提出資料、紙の出勤簿の代わりの控え。
- **対象ウィンドウ:** `庶務事務`
- **見本CSV:** `samples/53_shomu_shukkinbo.csv`（列: `職員番号`・`氏名`・`対象月`）

**準備**

- 対象ウィンドウ「庶務事務」を、🔍一覧で実際の画面タイトルに合わせる（ブラウザで使うシステムなら Edge のタブのタイトル）
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 出勤簿（勤務実績）の照会画面を開いておく
- 1か月分が1画面に収まらない場合は、ブラウザの表示倍率を下げるか、範囲を「画面全体」にする

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `GROUP_START` グループ | `職員番号欄にカーソルを置く` |  |
| 2 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 3 | `CONFIRM` 確認ポイント（人が確認） | `職員番号の入力欄をクリックしてから［▶ 続行］を押してね（{{氏名}}）` |  |
| 4 | `GROUP_END` グループ終了 |  |  |
| 5 | `KEY` キー送信 | `^a` |  |
| 6 | `CSV` CSV列を貼付 | `1` |  |
| 7 | `KEY` キー送信 | `{TAB}` |  |
| 8 | `KEY` キー送信 | `^a` |  |
| 9 | `TEXT` 文字列貼付 | `{{対象月}}` |  |
| 10 | `KEY` キー送信 | `{ENTER}` |  |
| 11 | `WAIT` 待機 | `2500` |  |
| 12 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 13 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「出勤簿_{{対象月}}_{{職員番号}}…」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります

**応用・発見のヒント**

- 保存先は evidence\日付\ です。ファイル名に対象月と氏名が入るので、フォルダを開くだけで一覧になります

**見本CSV（先頭3行）**

| 職員番号 | 氏名 | 対象月 |
| --- | --- | --- |
| E0001 | 見本 太郎 | 2026/09 |
| E0002 | 試験 花子 | 2026/09 |
| E0003 | 練習 一郎 | 2026/09 |

<a id="shomu-shonin"></a>

### 承認待ちの申請を1件ずつ確認して承認（上級）

管理職向け。申請番号で申請を開き、確認ポイントで内容を見てから承認します。承認しない申請は［⏭ この行をスキップ］で飛ばせば、結果CSVに「スキップ」として残ります。

- **こんな時に:** 休暇・時間外勤務・出張などの承認がたまったとき。1件ずつ画面を開く手間をなくし、判断だけに集中できます。
- **対象ウィンドウ:** `庶務事務`
- **見本CSV:** `samples/54_shomu_shonin.csv`（列: `申請番号`・`申請者`・`申請種類`）

**準備**

- 対象ウィンドウ「庶務事務」を、🔍一覧で実際の画面タイトルに合わせる（ブラウザで使うシステムなら Edge のタブのタイトル）
- メニュー名・ボタン名・欄の並び（TABの回数）は架空の例。自分の画面の表記に合わせる
- 最初は開始行・終了行を「1」にして1件だけ試す
- 承認待ち一覧の画面の開き方を確認し、CLICK_NAME「承認待ち一覧」「承認」を合わせる
- 承認待ちの申請番号の一覧をCSVにする（一覧画面からCSV出力できるシステムならそれを使う）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `承認待ち一覧` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `GROUP_START` グループ | `申請番号の検索欄にカーソルを置く` |  |
| 4 | `CLICK_POS` 座標でクリック | `座標(300, 200)をクリック` | 無効（調整してから有効化） |
| 5 | `CONFIRM` 確認ポイント（人が確認） | `申請番号の検索欄をクリックしてから［▶ 続行］を押してね（{{申請番号}}）` |  |
| 6 | `GROUP_END` グループ終了 |  |  |
| 7 | `KEY` キー送信 | `^a` |  |
| 8 | `CSV` CSV列を貼付 | `1` |  |
| 9 | `KEY` キー送信 | `{ENTER}` |  |
| 10 | `WAIT` 待機 | `2500` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 12 | `CONFIRM` 確認ポイント（人が確認） | `{{申請者}}さんの{{申請種類}}（{{申請番号}}）の内容を画面で確認してね。⏎承認してよければ［▶ 続行］、承認しないなら［⏭ この行をスキップ］を押してね` |  |
| 13 | `CLICK_NAME` 名前でクリック | `承認` |  |
| 14 | `WAIT` 待機 | `1500` |  |
| 15 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「確認」が出たらEnterキー→そのまま続行` |  |
| 16 | `WAIT` 待機 | `1500` |  |
| 17 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 18 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「承認_{{申請番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 最初は確認ポイント（✋）で入力欄を手でクリックします。慣れたら、無効化されている CLICK_POS を📍で合わせて有効化（⊘ 無効化 ボタン）し、確認ポイントを無効化すると完全自動になります
- 「〜を読み取る」グループは、📍で読み取りたい欄の座標を合わせてからグループごと有効化します。読み取った値は［↓ 実行結果CSV］の列になります
- 確認ポイントは無効化しないでください。承認の判断は必ず人が行う作りです

**応用・発見のヒント**

- 結果CSVで「スキップ」になった申請だけが、差し戻しや問い合わせが必要な申請の一覧になります

**見本CSV（先頭3行）**

| 申請番号 | 申請者 | 申請種類 |
| --- | --- | --- |
| A2026-0101 | 見本 太郎 | 年次休暇 |
| A2026-0102 | 試験 花子 | 時間外勤務 |
| A2026-0103 | 練習 一郎 | 出張 |

<a id="shomu-tsukin"></a>

### 通勤手当の届出（経路・距離）を入力する（中級）

届出の理由・通勤の方法・経路・片道の距離・定期代を入力して、通勤届を出します。

- **こんな時に:** 転居や異動で、通勤の経路が変わったとき。
- **対象ウィンドウ:** `庶務事務`
- **見本CSV:** `samples/336_shomu_tsukin.csv`（列: `理由`・`方法`・`経路`・`片道の距離`・`1か月の定期代`）

**準備**

- 対象ウィンドウ「庶務事務」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `通勤届` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「届出理由」に「{{理由}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「通勤方法」に「{{方法}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「経路」に「{{経路}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「片道距離」に「{{片道の距離}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「定期代」に「{{1か月の定期代}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `届出の内容を確かめてね⏎OKなら［▶ 続行］で「申請」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `申請` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「通勤手当の届出（_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 理由 | 方法 | 経路 | 片道の距離 | 1か月の定期代 |
| --- | --- | --- | --- | --- |
| 転居 | 交通機関 | 試験駅〜見本駅 | 12.5 | 9800 |
| 異動 | 自動車 | 自宅〜試験市第2庁舎 | 8.0 | 0 |

<a id="shomu-fuyou"></a>

### 扶養手当の届出（扶養親族の追加・削除）を入力する（中級）

扶養親族の氏名・続柄・生年月日・届出の理由・事実の発生日を入力して届け出ます。

- **こんな時に:** 子どもが生まれた・就職したなどで、扶養親族が変わったとき。
- **対象ウィンドウ:** `庶務事務`
- **見本CSV:** `samples/337_shomu_fuyou.csv`（列: `氏名`・`続柄`・`生年月日`・`理由`・`発生日`）

**準備**

- 対象ウィンドウ「庶務事務」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `扶養届` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「氏名」に「{{氏名}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「続柄」に「{{続柄}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「生年月日」に「{{生年月日}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「届出理由」に「{{理由}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「事実発生日」に「{{発生日}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `届出の内容を確かめてね⏎OKなら［▶ 続行］で「申請」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `申請` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「扶養手当の届出（_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 氏名 | 続柄 | 生年月日 | 理由 | 発生日 |
| --- | --- | --- | --- | --- |
| 見本 一郎 | 子 | 2026/09/01 | 出生 | 2026/09/01 |
| 見本 花子 | 配偶者 | 1992/06/06 | 就職 | 2026/10/01 |

<a id="shomu-kenshu"></a>

### 研修の受講申込みを、職員ごとにまとめて登録する（初級）

研修の名前・日付・受講者・職員番号を入力して、受講を申し込みます。

- **こんな時に:** 課内の受講者を取りまとめて、人事課の研修に申し込むとき。
- **対象ウィンドウ:** `庶務事務`
- **見本CSV:** `samples/338_shomu_kenshu.csv`（列: `研修名`・`日付`・`受講者`・`職員番号`）

**準備**

- 対象ウィンドウ「庶務事務」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `研修申込` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「研修名」に「{{研修名}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「研修日」に「{{日付}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「受講者」に「{{受講者}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「職員番号」に「{{職員番号}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `申込みの内容を確かめてね⏎OKなら［▶ 続行］で「申込」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `申込` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「研修の受講申込み_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 研修名 | 日付 | 受講者 | 職員番号 |
| --- | --- | --- | --- |
| 接遇研修 | 2026/11/12 | 見本 太郎 | 100101 |
| 情報セキュリティ研修 | 2026/11/19 | 試験 花子 | 100102 |

<a id="shomu-ryohi-check"></a>

### 出張の旅費の精算状況を、旅行命令の番号ごとに照会する（初級）

旅行命令番号で照会して、「精算の状態」「旅費の額」「支払日」を記録します。

- **こんな時に:** 出張のあとに旅費の精算が終わったかを、月末にまとめて確かめるとき。
- **対象ウィンドウ:** `庶務事務`
- **見本CSV:** `samples/339_shomu_ryohi.csv`（列: `旅行命令番号`）

**準備**

- 対象ウィンドウ「庶務事務」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `旅費照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「旅行命令番号」に「{{旅行命令番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「精算状態」の値を読む → $精算状態` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「旅費額」の値を読む → $旅費額` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「支払日」の値を読む → $支払日` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「出張の旅費の精算_{{旅行命令番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 旅行命令番号 |
| --- |
| R2026-0101 |
| R2026-0102 |

## 人事給与システム

<a id="jinji-ido"></a>

### 人事異動（所属・職）の発令をまとめて入力する（中級）

職員番号・発令日・新しい所属・新しい職・異動の区分を入力して、異動を登録します。

- **こんな時に:** 4月の定期異動で、発令の内容をまとめて入力するとき。
- **対象ウィンドウ:** `人事給与`
- **見本CSV:** `samples/377_jinji_ido.csv`（列: `職員番号`・`発令日`・`新所属`・`新しい職`・`区分`）

**準備**

- 対象ウィンドウ「人事給与」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `異動入力` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「職員番号」に「{{職員番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「発令日」に「{{発令日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「所属」に「{{新所属}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「職」に「{{新しい職}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「異動区分」に「{{区分}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `発令の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「人事異動（所属・_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 職員番号 | 発令日 | 新所属 | 新しい職 | 区分 |
| --- | --- | --- | --- | --- |
| 100101 | 2027/04/01 | 市民課 | 主査 | 異動 |
| 100102 | 2027/04/01 | 税務課 | 主任 | 昇任 |

<a id="jinji-kyuyo-check"></a>

### 職員ごとの給料表・級・号給を照会して一覧にする（初級）

職員番号で照会して、「給料表」「級」「号給」「給料月額」を記録します。

- **こんな時に:** 昇給の処理のあとに、正しく反映されたかを確かめるとき。
- **対象ウィンドウ:** `人事給与`
- **見本CSV:** `samples/378_jinji_kyuyo.csv`（列: `職員番号`）

**準備**

- 対象ウィンドウ「人事給与」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `給与照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「職員番号」に「{{職員番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「給料表」の値を読む → $給料表` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「級」の値を読む → $級` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「号給」の値を読む → $号給` |  |
| 12 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「給料月額」の値を読む → $給料月額` |  |
| 13 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「職員ごとの給料表_{{職員番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 職員番号 |
| --- |
| 100101 |
| 100102 |

<a id="jinji-kaikei-nendo"></a>

### 会計年度任用職員の任用（勤務条件）をまとめて登録する（中級）

氏名・所属・任用期間・週の勤務時間・時給を入力して、任用を登録します。

- **こんな時に:** 年度初めに、会計年度任用職員の任用をまとめて入力するとき。
- **対象ウィンドウ:** `人事給与`
- **見本CSV:** `samples/379_jinji_kaikei.csv`（列: `氏名`・`所属`・`任用の始め`・`任用の終わり`・`週の勤務時間`・`時給`）

**準備**

- 対象ウィンドウ「人事給与」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `任用登録` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「氏名」に「{{氏名}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「所属」に「{{所属}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「任用開始」に「{{任用の始め}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「任用終了」に「{{任用の終わり}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「週勤務時間」に「{{週の勤務時間}}」を入れる` |  |
| 8 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「時給」に「{{時給}}」を入れる` |  |
| 9 | `CONFIRM` 確認ポイント（人が確認） | `任用の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 10 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 11 | `WAIT` 待機 | `2000` |  |
| 12 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 13 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「会計年度任用職員_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 氏名 | 所属 | 任用の始め | 任用の終わり | 週の勤務時間 | 時給 |
| --- | --- | --- | --- | --- | --- |
| 見本 花子 | 市民課 | 2027/04/01 | 2028/03/31 | 29 | 1150 |
| 試験 太郎 | 保育課 | 2027/04/01 | 2028/03/31 | 30 | 1200 |

<a id="jinji-nenmatsu"></a>

### 年末調整の申告（保険料控除など）をまとめて入力する（中級）

職員番号・生命保険料・地震保険料・小規模企業共済等の掛金を入力して、年末調整の申告を登録します。

- **こんな時に:** 紙で集めた年末調整の申告書を、まとめて入力するとき。
- **対象ウィンドウ:** `人事給与`
- **見本CSV:** `samples/380_jinji_nenmatsu.csv`（列: `職員番号`・`生命保険料`・`地震保険料`・`共済掛金`）

**準備**

- 対象ウィンドウ「人事給与」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `年末調整` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「職員番号」に「{{職員番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「生命保険料」に「{{生命保険料}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「地震保険料」に「{{地震保険料}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「共済掛金」に「{{共済掛金}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `金額を、申告書と照らし合わせてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「年末調整の申告（_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 職員番号 | 生命保険料 | 地震保険料 | 共済掛金 |
| --- | --- | --- | --- |
| 100101 | 80000 | 15000 | 0 |
| 100102 | 120000 | 0 | 24000 |

<a id="jinji-chokin-tanka"></a>

### 職員ごとの時間外勤務手当の単価と、今月の支給額を照会する（初級）

職員番号で照会して、「時間外の単価」「今月の時間数」「支給額」を記録します。

- **こんな時に:** 時間外勤務手当の支給額を、課の予算と照らし合わせるとき。
- **対象ウィンドウ:** `人事給与`
- **見本CSV:** `samples/381_jinji_tanka.csv`（列: `職員番号`）

**準備**

- 対象ウィンドウ「人事給与」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `手当照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「職員番号」に「{{職員番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「時間外単価」の値を読む → $単価` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「時間外時間数」の値を読む → $時間数` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「時間外支給額」の値を読む → $支給額` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「職員ごとの時間外_{{職員番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 職員番号 |
| --- |
| 100101 |
| 100102 |

## 契約・入札システム

<a id="keiyaku-anken"></a>

### 入札の案件（工事・委託）をまとめて登録する（中級）

案件の名前・種類・予定価格・入札日・参加の条件を入力して、入札案件を登録します。

- **こんな時に:** 年度初めや補正のあとに、入札にかける案件をまとめて登録するとき。
- **対象ウィンドウ:** `契約管理`
- **見本CSV:** `samples/372_keiyaku_anken.csv`（列: `案件名`・`種類`・`予定価格`・`入札日`・`参加条件`）

**準備**

- 対象ウィンドウ「契約管理」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `案件登録` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「案件名」に「{{案件名}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「案件種類」に「{{種類}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「予定価格」に「{{予定価格}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「入札日」に「{{入札日}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「参加条件」に「{{参加条件}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `案件の内容を確かめてね（予定価格は特に念入りに）⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `WAIT` 待機 | `1000` |  |
| 13 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「案件番号」の値を読む → $案件番号` |  |
| 14 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「入札の案件（工事_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 案件名 | 種類 | 予定価格 | 入札日 | 参加条件 |
| --- | --- | --- | --- | --- |
| 試験市道 本町線 舗装補修工事 | 工事 | 12000000 | 2026/11/10 | 舗装 A等級 |
| 試験市庁舎 清掃業務委託 | 委託 | 6600000 | 2026/11/12 | 建物清掃 |

<a id="keiyaku-kekka"></a>

### 入札の結果（落札者・落札額）をまとめて入力する（中級）

案件番号・落札者・落札額・入札者の数を入力して、入札の結果を登録します。

- **こんな時に:** 開札のあと、結果を公表する前に入力するとき。
- **対象ウィンドウ:** `契約管理`
- **見本CSV:** `samples/373_keiyaku_kekka.csv`（列: `案件番号`・`落札者`・`落札額`・`入札者数`）

**準備**

- 対象ウィンドウ「契約管理」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `入札結果` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「案件番号」に「{{案件番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「落札者」に「{{落札者}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「落札額」に「{{落札額}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「入札者数」に「{{入札者数}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `結果を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「入札の結果（落札_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 案件番号 | 落札者 | 落札額 | 入札者数 |
| --- | --- | --- | --- |
| K2026-0101 | 見本建設株式会社 | 11500000 | 5 |
| K2026-0102 | 試験ビルサービス | 6200000 | 3 |

<a id="keiyaku-shikaku"></a>

### 業者の入札参加資格（等級・有効期限）を照会する（初級）

業者番号で照会して、「業種」「等級」「資格の有効期限」を記録します。

- **こんな時に:** 指名する業者を選ぶ前や、資格の更新の時期に確かめるとき。
- **対象ウィンドウ:** `契約管理`
- **見本CSV:** `samples/374_keiyaku_shikaku.csv`（列: `業者番号`）

**準備**

- 対象ウィンドウ「契約管理」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `業者照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「業者番号」に「{{業者番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「業種」の値を読む → $業種` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「等級」の値を読む → $等級` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「有効期限」の値を読む → $有効期限` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「業者の入札参加資_{{業者番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 業者番号 |
| --- |
| G0101 |
| G0102 |

<a id="keiyaku-henkou"></a>

### 契約の変更（金額・工期）をまとめて入力する（上級）

契約番号・変更の日・変更後の金額・変更後の工期・理由を入力し、確認のあと登録します。

- **こんな時に:** 設計変更や工期の延長で、契約を変更するとき。
- **対象ウィンドウ:** `契約管理`
- **見本CSV:** `samples/375_keiyaku_henkou.csv`（列: `契約番号`・`変更日`・`変更後の金額`・`変更後の工期`・`理由`）

**準備**

- 対象ウィンドウ「契約管理」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `契約変更` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「契約番号」に「{{契約番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「変更日」に「{{変更日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「変更後金額」に「{{変更後の金額}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「変更後工期」に「{{変更後の工期}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「変更理由」に「{{理由}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `変更の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「契約の変更（金額_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 契約番号 | 変更日 | 変更後の金額 | 変更後の工期 | 理由 |
| --- | --- | --- | --- | --- |
| C2026-0101 | 2026/12/01 | 12100000 | 2027/02/28 | 舗装面積の増加 |
| C2026-0105 | 2026/12/01 | 6600000 | 2027/03/31 | 工期の延長のみ |

<a id="keiyaku-kouki-remind"></a>

### 工期・履行期限が近い契約の、担当課へ確認メールを下書きする（初級）

工期の終わりが14日以内で、まだ完了していない契約について、担当課へ確認のメールを下書きします。

- **こんな時に:** 工期の終わりが近い契約で、検査や延長の手続きを忘れないように。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/376_keiyaku_remind.csv`（列: `契約番号`・`件名`・`工期の終わり`・`担当課のメール`・`完了`）

**準備**

- Outlook が使える PC で使う
- 日付は 2026/10/20 の形で書く

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `STR_OP` 文字を加工する | `✂ $締め日 ← {{TODAY}} を日付に A 日を足す（マイナスで引く・2026/10/15 形式になる）` |  |
| 2 | `STR_OP` 文字を加工する | `✂ $締め日 ← {{$締め日}} を置換` |  |
| 3 | `STR_OP` 文字を加工する | `✂ $日付の数 ← {{工期の終わり}} を置換` |  |
| 4 | `IF_START` もし〜なら | `❓ もし 「{{完了}}」が「済」と等しい なら` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 済み` |  |
| 6 | `ELSE` そうでなければ |  |  |
| 7 | `IF_START` もし〜なら | `❓ もし 「{{$日付の数}}」が「{{$締め日}}」以下 なら` |  |
| 8 | `MAIL` メールを作る・送る | `✉ {{担当課のメール}} へ「【確認】{{件名}}（工期の終わり {{…」（Outlookの下書きに保存）` |  |
| 9 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 案内を下書き` |  |
| 10 | `ELSE` そうでなければ |  |  |
| 11 | `RECORD` 結果に記録する | `🧾 結果の「結果」に まだ先` |  |
| 12 | `IF_END` もし〜ならここまで |  |  |
| 13 | `IF_END` もし〜ならここまで |  |  |

**カスタマイズのポイント**

- 何日前から案内するかは、最初の「文字を加工する」の日数（14）で変えます
- 文面は「メールを作る・送る」の件名・本文で変えます

**応用・発見のヒント**

- ⏰ 予定 で毎朝動かすと、案内の出し忘れがなくなります

**見本CSV（先頭3行）**

| 契約番号 | 件名 | 工期の終わり | 担当課のメール | 完了 |
| --- | --- | --- | --- | --- |
| C2026-0101 | 本町線 舗装補修工事 | 2026/10/25 | doboku@example.jp |  |
| C2026-0102 | 庁舎 清掃業務委託 | 2027/03/31 | kanzai@example.jp |  |

## 戸籍システム

<a id="koseki-shussei"></a>

### 出生届の内容を入力して、確認のあと仮登録する（上級）

子の氏名・生年月日・父母の氏名・本籍・届出人を入力し、人が届書と照らし合わせたあとで仮登録します。

- **こんな時に:** 出生届が多い日に、受付のあとの入力をまとめて行うとき。
- **対象ウィンドウ:** `戸籍`
- **見本CSV:** `samples/362_koseki_shussei.csv`（列: `子の氏名`・`生年月日`・`父`・`母`・`本籍`・`届出人`）

**準備**

- 対象ウィンドウ「戸籍」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `出生届` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「子の氏名」に「{{子の氏名}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「出生日」に「{{生年月日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「父の氏名」に「{{父}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「母の氏名」に「{{母}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「本籍」に「{{本籍}}」を入れる` |  |
| 8 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「届出人」に「{{届出人}}」を入れる` |  |
| 9 | `CONFIRM` 確認ポイント（人が確認） | `届書と1文字ずつ照らし合わせてね（漢字の字形も確認）⏎OKなら［▶ 続行］で「仮登録」を押すよ` |  |
| 10 | `CLICK_NAME` 名前でクリック | `仮登録` |  |
| 11 | `WAIT` 待機 | `2000` |  |
| 12 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 13 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「出生届の内容を入_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 子の氏名 | 生年月日 | 父 | 母 | 本籍 | 届出人 |
| --- | --- | --- | --- | --- | --- |
| 見本 一郎 | 2026/10/01 | 見本 太郎 | 見本 花子 | 試験市本町1番地 | 父 |

<a id="koseki-uketsuke-check"></a>

### 届出の受付番号ごとに、処理の状況（審査・記載・送付）を照会する（初級）

受付番号で照会して、「届出の種類」「処理の状況」「本籍地への送付日」を記録します。

- **こんな時に:** 本籍地が他の市町村の届出が、送付まで済んでいるかを確かめるとき。
- **対象ウィンドウ:** `戸籍`
- **見本CSV:** `samples/363_koseki_check.csv`（列: `受付番号`）

**準備**

- 対象ウィンドウ「戸籍」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `受付照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「受付番号」に「{{受付番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「届出種類」の値を読む → $届出種類` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「処理状況」の値を読む → $処理状況` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「送付日」の値を読む → $送付日` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「届出の受付番号ご_{{受付番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 受付番号 |
| --- |
| 2026-0101 |
| 2026-0102 |

<a id="koseki-shomei-log"></a>

### 戸籍証明の郵送請求を受け付けた記録を、台帳に書く（初級）

受付日・請求者・証明の種類・通数・手数料（定額小為替）を、郵送請求の台帳に書き込みます。

- **こんな時に:** 郵送で届く戸籍謄本などの請求を、毎日記録するとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/364_koseki_log.csv`（列: `受付日`・`請求者`・`証明の種類`・`通数`・`手数料`）

**準備**

- 台帳ブック C:\RPA作業\戸籍郵送請求台帳.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_WRITE` Excelのセルに書く | `🖊 戸籍郵送請求台帳.xlsx の A{{ROW+1}} に {{受付日}} を書く` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 戸籍郵送請求台帳.xlsx の B{{ROW+1}} に {{請求者}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 戸籍郵送請求台帳.xlsx の C{{ROW+1}} に {{証明の種類}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 戸籍郵送請求台帳.xlsx の D{{ROW+1}} に {{通数}} を書く` |  |
| 5 | `EXCEL_WRITE` Excelのセルに書く | `🖊 戸籍郵送請求台帳.xlsx の E{{ROW+1}} に {{手数料}} を書く` |  |
| 6 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます

**応用・発見のヒント**

- 台帳を共有フォルダに置くと、係のみんなで同じ記録を見られます

**見本CSV（先頭3行）**

| 受付日 | 請求者 | 証明の種類 | 通数 | 手数料 |
| --- | --- | --- | --- | --- |
| 2026/10/15 | 見本 太郎 | 戸籍全部事項証明 | 1 | 450 |
| 2026/10/15 | 試験 花子 | 除籍全部事項証明 | 2 | 1500 |

<a id="koseki-shibou"></a>

### 死亡届の内容を入力して、確認のあと仮登録する（上級）

亡くなった方の氏名・本籍・死亡日時・死亡の場所・届出人を入力し、確認のあと仮登録します。

- **こんな時に:** 死亡届の受付のあと、入力と火葬許可の準備をまとめて行うとき。
- **対象ウィンドウ:** `戸籍`
- **見本CSV:** `samples/365_koseki_shibou.csv`（列: `氏名`・`本籍`・`死亡日時`・`死亡の場所`・`届出人`）

**準備**

- 対象ウィンドウ「戸籍」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `死亡届` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「氏名」に「{{氏名}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「本籍」に「{{本籍}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「死亡日時」に「{{死亡日時}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「死亡場所」に「{{死亡の場所}}」を入れる` |  |
| 7 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「届出人」に「{{届出人}}」を入れる` |  |
| 8 | `CONFIRM` 確認ポイント（人が確認） | `届書と照らし合わせてね（死亡診断書の内容も確認）⏎OKなら［▶ 続行］で「仮登録」を押すよ` |  |
| 9 | `CLICK_NAME` 名前でクリック | `仮登録` |  |
| 10 | `WAIT` 待機 | `2000` |  |
| 11 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「死亡届の内容を入_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 氏名 | 本籍 | 死亡日時 | 死亡の場所 | 届出人 |
| --- | --- | --- | --- | --- |
| 見本 次郎 | 試験市本町1番地 | 2026/10/14 05:30 | 試験市民病院 | 長男 見本 太郎 |

<a id="koseki-fuhyo-tsuchi"></a>

### 戸籍の附票の記載と、住民票の住所が合っているかを照会する（中級）

本籍と筆頭者で照会して、「附票の住所」「住所を定めた日」を読み取り、住民票と比べられるようにします。

- **こんな時に:** 住所地の市町村から届いた通知を処理する前の確認に。
- **対象ウィンドウ:** `戸籍`
- **見本CSV:** `samples/366_koseki_fuhyo.csv`（列: `本籍`・`筆頭者`）

**準備**

- 対象ウィンドウ「戸籍」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `附票照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「本籍」に「{{本籍}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「附票住所」の値を読む → $附票の住所` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「住定日」の値を読む → $住所を定めた日` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「戸籍の附票の記載_{{本籍}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 本籍 | 筆頭者 |
| --- | --- |
| 試験市本町1番地 | 見本 太郎 |
| 試験市中町2番地 | 試験 花子 |

## 選挙システム

<a id="senkyo-meibo"></a>

### 選挙人名簿に載っているか（登録の状況）を照会する（初級）

宛名番号で照会して、「登録の状態」「投票区」「名簿の番号」を記録します。

- **こんな時に:** 転入・転出のあとで、投票できるかの問い合わせにまとめて答えるとき。
- **対象ウィンドウ:** `選挙`
- **見本CSV:** `samples/367_senkyo_meibo.csv`（列: `宛名番号`）

**準備**

- 対象ウィンドウ「選挙」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `COMMENT` コメント | `見るだけ（照会）のロボットだよ。登録や変更はしないから安心して試してね` |  |
| 2 | `CLICK_NAME` 名前でクリック | `名簿照会` |  |
| 3 | `WAIT` 待機 | `2500` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 5 | `KEY` キー送信 | `{ENTER}` |  |
| 6 | `WAIT` 待機 | `2000` |  |
| 7 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「該当なし」が出たらEnterキー→行スキップ` |  |
| 8 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 9 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「登録状態」の値を読む → $登録状態` |  |
| 10 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「投票区」の値を読む → $投票区` |  |
| 11 | `FIELD_GET` 欄の値を読む（名前で） | `🔎 欄「名簿番号」の値を読む → $名簿番号` |  |
| 12 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「選挙人名簿に載っ_{{宛名番号}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 読む欄を増やすときは「欄の値を読む（名前で）」を複製して、欄の名前と変数名を変えます。読んだ値は［↓ 実行結果CSV］の列になります
- 照会ボタンが Enter で押せないときは、KEY {ENTER} を「名前でクリック」（照会・検索）に変えます

**応用・発見のヒント**

- 結果CSVを Excel で開けば、そのまま確認用の一覧表になります

**見本CSV（先頭3行）**

| 宛名番号 |
| --- |
| 000000000101 |
| 000000000102 |

<a id="senkyo-kijitsumae"></a>

### 期日前投票の受付をまとめて入力する（中級）

入場券の番号・投票した日・投票所・事由を入力して、期日前投票の受付を登録します。

- **こんな時に:** 紙で受け付けた期日前投票の記録を、あとで入力するとき。
- **対象ウィンドウ:** `選挙`
- **見本CSV:** `samples/368_senkyo_kijitsumae.csv`（列: `入場券番号`・`投票日`・`投票所`・`事由`）

**準備**

- 対象ウィンドウ「選挙」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `期日前受付` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「入場券番号」に「{{入場券番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「投票日」に「{{投票日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「投票所」に「{{投票所}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「事由」に「{{事由}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `受付の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「期日前投票の受付_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 入場券番号 | 投票日 | 投票所 | 事由 |
| --- | --- | --- | --- |
| 0101-00001 | 2026/10/20 | 市役所 | 仕事 |
| 0102-00002 | 2026/10/20 | 本町公民館 | 旅行 |

<a id="senkyo-fuzai"></a>

### 不在者投票の請求を入力して、用紙の発送を記録する（中級）

宛名番号・請求日・送付先（病院・施設・滞在先）・発送日を入力して登録します。

- **こんな時に:** 入院中の方や、出張先・施設からの不在者投票の請求を受けたとき。
- **対象ウィンドウ:** `選挙`
- **見本CSV:** `samples/369_senkyo_fuzai.csv`（列: `宛名番号`・`請求日`・`送付先`・`発送日`）

**準備**

- 対象ウィンドウ「選挙」を、🔍一覧で実際の画面タイトルに合わせる
- メニュー名・欄の名前・ボタン名は架空の例です。各ステップの編集画面で［🎯 部品を指す］を押し、自分の画面の欄やボタンを指して合わせる（［🔍 見つかるか試す］で赤い枠が正しい所を囲むか確かめられます）
- 最初は開始行・終了行を「1」にして1件だけ、［⏯ 1ステップずつ］（F10）で動きを確かめる

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `CLICK_NAME` 名前でクリック | `不在者投票` |  |
| 2 | `WAIT` 待機 | `2500` |  |
| 3 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「宛名番号」に「{{宛名番号}}」を入れる` |  |
| 4 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「請求日」に「{{請求日}}」を入れる` |  |
| 5 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「送付先」に「{{送付先}}」を入れる` |  |
| 6 | `FIELD_SET` 欄に入力（名前で） | `🧩 欄「発送日」に「{{発送日}}」を入れる` |  |
| 7 | `CONFIRM` 確認ポイント（人が確認） | `請求の内容を確かめてね⏎OKなら［▶ 続行］で「登録」を押すよ` |  |
| 8 | `CLICK_NAME` 名前でクリック | `登録` |  |
| 9 | `WAIT` 待機 | `2000` |  |
| 10 | `WINDOW_CHECK` ウィンドウ検知（異常時） | `もし「エラー」が出たらEnterキー→行スキップ` |  |
| 11 | `SCREENSHOT` 画面を撮影して保存 | `画面を撮影「不在者投票の請求_{{ROW}}」（ウィンドウ）` |  |

**カスタマイズのポイント**

- 確認ポイント（✋）は、何件か試して問題がなければ ⊘ 無効化 すると、連続で入力できます。取り消しにくい登録の前は、外さない運用もおすすめです
- 入力する欄を増やすときは「欄に入力（名前で）」を複製して、欄の名前とCSVの列名を変えます

**応用・発見のヒント**

- エラーで飛ばした行は［↓ エラー行をCSV保存］で見直して、直したら再実行できます

**見本CSV（先頭3行）**

| 宛名番号 | 請求日 | 送付先 | 発送日 |
| --- | --- | --- | --- |
| 000000000101 | 2026/10/12 | 試験市民病院 | 2026/10/13 |
| 000000000103 | 2026/10/12 | 見本県見本市（出張先） | 2026/10/13 |

<a id="senkyo-jimu-jyuji"></a>

### 投票所の事務従事者へ、従事の案内メールを下書きする（初級）

従事する投票所・集合時刻・持ち物を差し込んで、従事者ごとに案内メールを下書きします。

- **こんな時に:** 選挙のたびに、投票所の事務従事者へ同じ案内を出しているとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/370_senkyo_jyuji.csv`（列: `氏名`・`メール`・`投票所`・`集合時刻`）

**準備**

- Outlook が使える PC で使う（下書きに入るので、送る前に確かめられます）

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `MAIL` メールを作る・送る | `✉ {{メール}} へ「【選挙】投票所の事務従事のご案内（{{投…」（Outlookの下書きに保存）` |  |
| 2 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 下書きした` |  |

**カスタマイズのポイント**

- 件名・本文は「メールを作る・送る」の設定で変えます。{{列名}} で CSV の値を差し込めます
- 確かめてから送りたいときは下書きのまま、慣れたら送り方を「作成画面を表示」に変えます

**応用・発見のヒント**

- まず自分あてのアドレスで試して、届くメールの見た目を確かめましょう

**見本CSV（先頭3行）**

| 氏名 | メール | 投票所 | 集合時刻 |
| --- | --- | --- | --- |
| 見本 太郎 | mihon@example.jp | 第1投票所（本町公民館） | 6:20 |
| 試験 花子 | shiken@example.jp | 第2投票所（中町小学校） | 6:20 |

<a id="senkyo-sokuhou"></a>

### 投票所ごとの投票者数を、時刻別の速報表に書く（初級）

投票所・時刻・男女別の投票者数を、速報のブックに書き込みます。

- **こんな時に:** 投票日に、時刻ごとの投票者数を集めて速報を出すとき。
- **対象ウィンドウ:** なし（マクロの中で RUN・SWITCH して切り替えます）
- **見本CSV:** `samples/371_senkyo_sokuhou.csv`（列: `投票所`・`時刻`・`男`・`女`）

**準備**

- 台帳ブック C:\RPA作業\投票速報.xlsx を用意し、1行目に見出しを書いておく（2行目からCSVの1行目のデータが入ります）
- 書き込むあいだは、台帳ブックを閉じておく

**ステップ**

| # | コマンド | 設定 | 補足 |
| --- | --- | --- | --- |
| 1 | `EXCEL_WRITE` Excelのセルに書く | `🖊 投票速報.xlsx の A{{ROW+1}} に {{投票所}} を書く` |  |
| 2 | `EXCEL_WRITE` Excelのセルに書く | `🖊 投票速報.xlsx の B{{ROW+1}} に {{時刻}} を書く` |  |
| 3 | `EXCEL_WRITE` Excelのセルに書く | `🖊 投票速報.xlsx の C{{ROW+1}} に {{男}} を書く` |  |
| 4 | `EXCEL_WRITE` Excelのセルに書く | `🖊 投票速報.xlsx の D{{ROW+1}} に {{女}} を書く` |  |
| 5 | `RECORD` 結果に記録する | `🧾 結果の「結果」に 台帳に書いた` |  |

**カスタマイズのポイント**

- 書き込む列は EXCEL_WRITE のセル番地（A{{ROW+1}} など）の英字で変えます
- 書き込むたびに保存されるので、途中で止めても続きから再開できます

**応用・発見のヒント**

- 台帳を共有フォルダに置くと、係のみんなで同じ記録を見られます

**見本CSV（先頭3行）**

| 投票所 | 時刻 | 男 | 女 |
| --- | --- | --- | --- |
| 第1投票所 | 11:00 | 320 | 355 |
| 第2投票所 | 11:00 | 210 | 248 |

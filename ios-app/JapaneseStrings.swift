import Foundation

/// Japanese translations (same rules as `spanishStrings`). Uses Apple's ja
/// wording for Settings paths and "tap", 失効 for "revoke", and omits "you"
/// where natural (no お客様/あなた unless needed).

let japaneseStrings: [String: String] = [

    // MARK: - Shared

    "Expiry date": "有効期限",
    "%@（已过期）": "%@（期限切れ）",
    "%@（今天到期）": "%@（本日期限切れ）",
    "%@（剩 %d 天）": "%@（残り %d 日）",
    "Signed date": "署名日",
    "Bundle ID": "Bundle ID",
    "Not enough free space on this iPhone to download this IPA — it needs %@, but only %@ is free. Free some space and try again.":
        "この iPhone の空き容量が足りず、この IPA をダウンロードできません。%@ 必要ですが、空きは %@ しかありません。空き容量を増やしてからもう一度お試しください。",
    "Free space: %@": "空き容量：%@",
    "Apple ID":
        "Apple ID",
    "Cancel": "キャンセル",
    "Copy": "コピー",
    "Copy logs": "ログをコピー",
    "Email": "メールアドレス",
    "No unsigned IPA in the library.":
        "ライブラリに未署名の IPA がありません。",
    "Once the install starts, tap the Install button at the bottom to see progress.":
        "インストールが始まったら、下部に表示される「インストール」ボタンをタップして進捗を確認できます。",
    "Password": "パスワード",
    "Install": "インストール",
    // U-UI (0.9.102): new tab bar / source + file list redesign.
    "Apps": "アプリ",
    "Pick an IPA to install with your Apple ID.":
        "Apple ID でインストールする IPA を選択してください。",
    "Signing method":
        "署名方法",
    "Sources": "ソース",
    "AppStore": "AppStore",
    "企业证书":
        "企業証明書",
    "用 Apple ID 安装":
        "Apple ID でインストール",
    "软件源": "ソフトウェアソース",
    "文件列表": "ファイル一覧",
    "筛选": "絞り込む",
    "正在刷新数据中…": "データを更新中…",
    "最后更新：%@": "最終更新：%@",
    "应用文件夹库": "アプリフォルダライブラリ",
    "应用 - %@": "アプリ - %@",
    "No downloaded IPAs. Ones you install from a source or a file are cached here.": "ダウンロード済みの IPA はありません。ソースやファイルからインストールしたものはここにキャッシュされます。",
    "%d 个 IPA · %@": "%d 個の IPA · %@",
    "清空全部": "すべて削除",
    "清空全部 %d 个下载？": "%d 件のダウンロードをすべて削除しますか？",
    "还没有文件。点上面「导入文件」放 IPA 进来，或在源页面下载后这里会出现。": "ファイルはまだありません。上の「ファイルを読み込む」から IPA を入れるか、ソースページからダウンロードするとここに表示されます。",
    "文件库里还没有没签过的 IPA。去文件页导入一个，或者去设置里的企业证书页点「从文件导入」。": "ライブラリに未署名の IPA はまだありません。ファイルページから読み込むか、設定のエンタープライズ証明書ページで「ファイルから読み込む」をタップしてください。",
    "先去设置里的企业证书页，把证书、描述文件和密码备齐。": "まず設定のエンタープライズ証明書ページで、証明書・プロファイル・パスワードをそろえてください。",
    "还没有已签名的 IPA。用设置里企业证书页的「仅签名」签好就会存到这里，随时能装、能分享。": "署名済みの IPA はまだありません。設定のエンタープライズ証明書ページで「署名のみ」を使って署名するとここに保存され、いつでもインストール・共有できます。",
    "Installing": "インストール中",
    "Installed": "インストール済み",
    "Install history": "インストール履歴",
    "No installs yet.": "まだインストールがありません。",
    "Something went wrong": "問題が発生しました",
    "an app by Frizzle": "Frizzle 制作のアプリ",
    "device": "デバイス",

    // MARK: - Welcome

    "I have accepted the": "同意します：",
    "Start": "開始",

    // Pre-iOS 27: the pairing file has to be imported

    "You'll need a pairing file": "ペアリングファイルが必要です",
    "Free Apple ID limits": "無料 Apple ID の制限",
    "A free Apple ID signs apps for 7 days, with at most 3 apps, 10 App IDs a week, and 3 devices. Enterprise certificates don't have these limits.": "無料の Apple ID で署名したアプリは 7 日間のみ有効で、最大 3 個のアプリ、週 10 個の App ID、3 台のデバイスまでです。エンタープライズ証明書にはこれらの制限はありません。",
    "This iPhone runs iOS %@. Only iOS %@ can pair with itself, so you'll have to make a pairing file on a computer — with jitterbugpair or pymobiledevice3 — and import it in the app. SideInstaller walks you through it.":
        "この iPhone は iOS %@ で動作しています。自分自身とペアリングできるのは iOS %@ 以降のみのため、パソコンで jitterbugpair または pymobiledevice3 を使ってペアリングファイルを作成し、アプリにインポートする必要があります。手順は SideInstaller が案内します。",

    // iOS 27 runs on this iPhone: recommended at setup

    "Update to iOS %@": "iOS %@ にアップデート",
    "This iPhone can run iOS %@, where SideInstaller works without a computer: the iPhone pairs with itself, so there's no pairing file to make. Update in Settings › General › Software Update.":
        "この iPhone は iOS %@ にアップデートできます。アップデートすると iPhone が自分自身とペアリングするため、SideInstaller をパソコンなしで使え、ペアリングファイルを作成する必要もありません。「設定 › 一般 › ソフトウェア・アップデート」からアップデートしてください。",
    "OK": "OK",

    // MARK: - Account setup & Settings › Account

    "Sign in with your Apple ID": "Apple ID でサインイン",
    "Don't worry, these are stored locally":
        "ご安心ください。これらの情報は端末内にのみ保存されます",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in.":
        "この iPhone のキーチェーンに保存され、サインイン時にのみ Apple に送信されます。",
    "Continue": "続ける",
    "Set this up later": "あとで設定する",
    "Add Apple ID": "Apple ID を追加",
    "Edit Apple ID": "Apple ID を編集",
    "Save": "保存",
    "Enter the password again to save this Apple ID.": "この Apple ID を保存するには、パスワードをもう一度入力してください。",
    "Account": "アカウント",
    "In use": "使用中",
    "Edit": "編集",
    "Remove": "削除",
    "No Apple ID saved yet. Add one and SideInstaller will use it for every sign-in.":
        "保存された Apple ID はまだありません。追加すると、SideInstaller はサインインのたびにそれを使用します。",
    "Remove this Apple ID?": "この Apple ID を削除しますか？",
    "“%@” and its saved password will be deleted from this iPhone. Nothing changes on your Apple account.":
        "「%@」と保存されているパスワードがこの iPhone から削除されます。Apple アカウント自体には影響ありません。",
    "This iPhone's keychain refused to store the password (error %d), so it's kept only until SideInstaller quits.":
        "この iPhone のキーチェーンがパスワードの保存を拒否したため（エラー %d）、SideInstaller を終了するまでの間だけ保持されます。",
    "No Apple ID saved. Add one in Settings › Account.": "保存された Apple ID がありません。「設定 › アカウント」で追加してください。",

    "Add your Apple ID": "Apple ID を追加",
    "Open Settings with the gear at the top right.": "右上の歯車アイコンから設定を開きます。",
    "Under Account, tap “Add Apple ID” and enter your email and password.":
        "「アカウント」で「Apple ID を追加」をタップし、メールアドレスとパスワードを入力します。",

    // MARK: - Tabs, Tools menu & two-factor prompt

    "Tools": "ツール",

    // MARK: - Tabs & two-factor prompt

    "Pairing": "ペアリング",
    "Certificates": "証明書",
    "Two-Factor Code": "二段階認証コード",
    "6-digit code": "6 桁のコード",
    "Enter the code Apple just sent to your trusted device.":
        "信頼できるデバイスに Apple から送信されたコードを入力してください。",
    "Enter the code Apple texted to %@.":
        "Apple が SMS で %@ に送信したコードを入力してください。",
    "Enter the code Apple texted to your phone.":
        "Apple が SMS でお使いの電話に送信したコードを入力してください。",
    "Apple is calling %@. Enter the code you hear.":
        "Apple が %@ に電話をかけています。聞こえたコードを入力してください。",
    "Apple is calling your phone. Enter the code you hear.":
        "Apple がお使いの電話に電話をかけています。聞こえたコードを入力してください。",
    "Choose how Apple should send your verification code.":
        "Apple から確認コードを受け取る方法を選んでください。",
    "Choose How to Get a Code":
        "コードの受け取り方法",
    "Verify":
        "確認",
    "Didn't get it?":
        "届きませんか？",
    "Send a new code to my devices":
        "デバイスに新しいコードを送信",
    "Text me a new code":
        "SMS で新しいコードを受け取る",
    "Call me again":
        "もう一度電話を受ける",
    "Send a code to my Apple devices":
        "Apple デバイスにコードを送信",
    "Text %@":
        "%@ に SMS を送信",
    "Call %@":
        "%@ に電話",
    "Checking the code…":
        "コードを確認しています…",
    "Requesting a new code…":
        "新しいコードをリクエストしています…",
    "Sending a code to your devices…":
        "デバイスにコードを送信しています…",
    "Texting a code to %@…":
        "%@ に SMS でコードを送信しています…",
    "Calling %@…":
        "%@ に電話をかけています…",

    // MARK: - Install tab

    "Tunnel connected": "トンネル接続済み",
    "Tunnel off": "トンネル未接続",
    "Update available": "アップデートがあります",
    "SideInstaller %@ is still being published — try again later.": "SideInstaller %@ はまだ公開中です — しばらくしてからもう一度お試しください。",
    "SideInstaller %@ is available — you're on %@.":
        "SideInstaller %@ が公開されています（現在お使いのバージョン：%@）。",
    "Get the latest version": "最新バージョンを取得",
    "Release": "チャンネル",
    "Reinstall": "再インストール",
    "Install %@": "%@ をインストール",
    "Custom .ipa": "カスタム .ipa",
    "Import .ipa": ".ipa をインポート",
    "Importing…": "インポート中…",
    "Replace": "置き換え",
    "or": "または",
    "Paste a download link": "ダウンロードリンクを貼り付け",
    "SideInstaller recognizes this as %@ and sets it up just like its own download.":
        "SideInstaller はこれを %@ と認識し、自分でダウンロードした場合と同じように設定します。",
    "Downloading… %d%%": "ダウンロード中… %d%%",
    "Downloading": "ダウンロード中",
    "Queued": "待機中",
    "iOS %@ required": "iOS %@ が必要です",
    "This iPhone runs iOS %@, which SideInstaller can't install on. Update to iOS %@ or later in Settings › General › Software Update.":
        "この iPhone は iOS %@ で動作しており、SideInstaller ではインストールできません。「設定 › 一般 › ソフトウェア・アップデート」から iOS %@ 以降に更新してください。",
    "Pairing code": "ペアリングコード",
    "Type this into the prompt in Settings.":
        "この番号を「設定」のダイアログに入力してください。",
    "Install stopped": "インストールが停止しました",
    "Close": "閉じる",
    "Yes": "はい",
    "No": "いいえ",
    "Closing this popup will end the process. Are you sure?":
        "このポップアップを閉じると処理が終了します。よろしいですか？",
    "Cancel the install?": "インストールをキャンセルしますか？",
    "%@ is installed. Finish the trust step above to open it.":
        "%@ はインストールされています。上記の信頼手順を完了すると開けます。",
    "%@ is installed. Finish the trust step below to open it.":
        "%@ はインストールされています。下記の信頼手順を完了すると開けます。",
    "Success: last steps": "完了：最後の手順",
    "Action needed": "対応が必要です",
    "Step %@ of %@": "手順 %@／%@",
    "Show all steps": "すべての手順を表示",
    "Show fewer steps": "手順を折りたたむ",

    // MARK: - LocalDevVPN

    "Connect LocalDevVPN to scan and install. The write runs over its tunnel.":
        "スキャンとインストールを行うには LocalDevVPN を接続してください。書き込みはこのトンネル経由で行われます。",
    "Connect LocalDevVPN. Spoofing runs over its tunnel, like everything else here.":
        "LocalDevVPN を接続してください。位置情報の偽装も、ここでの他の処理と同様にこのトンネル経由で行われます。",
    "LocalDevVPN isn't connected. Connect it, then try again.": "LocalDevVPN が接続されていません。接続してから再度お試しください。",
    "No loopback VPN is connected, and automatic tunnel start is off. Turn on “Start LocalDevVPN when needed” in Settings, then tap Install again.": "ループバック VPN に接続されておらず、トンネルの自動起動がオフです。設定で「必要なときに LocalDevVPN を起動」をオンにしてから、もう一度インストールをタップしてください。",
    "Connect LocalDevVPN": "LocalDevVPN を接続",
    "Install LocalDevVPN from the App Store and open it.": "App Store から LocalDevVPN をインストールして開いてください。",
    "If GitHub is blocked where you are, use a VPN that can proxy your traffic too: iOS runs one VPN at a time, so a local-only tunnel leaves nothing to download SideStore through.":
        "お住まいの地域で GitHub がブロックされている場合は、通信もプロキシできる VPN を使用してください。iOS では一度に 1 つの VPN しか動作しないため、ローカル通信専用のトンネルだけでは SideStore をダウンロードする経路がなくなってしまいます。",

    // MARK: - Install steps

    "Connect the VPN": "VPN を接続",
    "Get pairing file": "ペアリングファイルを取得",
    "Open the device link": "デバイスへの接続を開く",
    "Sign in to Apple ID": "Apple ID でサインイン",
    "Download %@": "%@ をダウンロード",
    "Use your imported IPA": "インポート済みの IPA を使用",
    "Use a custom .ipa instead": "カスタム .ipa を使う",
    "Pick an .ipa to install.": "インストールする .ipa を選択してください。",
    "Signed with the Apple ID and installed as it is, without a pairing file.": "Apple ID で署名し、ペアリングファイルなしでそのままインストールします。",
    "Open %@.": "%@ を開きます。",
    "Sign the app": "アプリに署名",
    "Finish setup": "設定を完了",

    // MARK: - Pairing tab

    "Pairing file ready": "ペアリングファイルの準備ができました",
    "No pairing file": "ペアリングファイルがありません",
    "Pairing file": "ペアリングファイル",
    "Pairing file is being generated. Wait for it to finish, then try again.": "ペアリングファイルを生成中です。完了するまで待ってから、もう一度お試しください。",
    "Pairing…": "ペアリング中…",
    "Regenerate": "再生成",
    "Generate pairing file": "ペアリングファイルを生成",
    "Export pairing file": "ペアリングファイルを書き出す",
    "Pair in Settings": "「設定」でペアリング",
    "Install into an app": "アプリにインストール",
    "Scanning": "スキャン中",
    "Rescan apps": "アプリを再スキャン",
    "Scan installed apps": "インストール済みアプリをスキャン",
    "%d supported app installed": "対応アプリが %d 個インストールされています",
    "%d supported apps installed": "対応アプリが %d 個インストールされています",
    "No supported apps found": "対応アプリが見つかりません",
    "Install an app like SideStore, StikDebug, or Feather first, then rescan.":
        "先に SideStore、StikDebug、Feather などのアプリをインストールしてから、再度スキャンしてください。",
    "Install pairing": "ペアリングをインストール",
    "Pairing file ready. You can export it or install it into an app below.":
        "ペアリングファイルの準備ができました。書き出すか、以下のアプリにインストールできます。",
    "Pairing file installed into %@.": "ペアリングファイルを %@ にインストールしました。",
    "Install pairing into all apps": "ペアリングをすべてのアプリにインストール",
    "Installing into all apps": "すべてのアプリにインストール中",
    "Pairing file installed into all %d apps.": "ペアリングファイルを %d 個のアプリすべてにインストールしました。",
    "Couldn't write into %@.": "%@ に書き込めませんでした。",
    "The %@ record isn't a plist dictionary.": "%@ レコードは plist 辞書ではありません。",

    // Importing a pairing file (required below iOS 27, under Advanced from 27)

    "Import pairing file": "ペアリングファイルをインポート",
    "How do I make one?": "作成方法は？",
    "(Optional)": "（任意）",
    "imported pairing file": "インポート済みのペアリングファイル",
    "No pairing file yet — tap “Import pairing file” first.": "まだペアリングファイルがありません。先に「ペアリングファイルをインポート」をタップしてください。",
    "Pairing file missing — import it first.": "ペアリングファイルがありません。先にインポートしてください。",
    "%@ isn't a pairing file. Pick the file your computer made — a .mobiledevicepairing or .plist holding this iPhone's pair record.":
        "%@ はペアリングファイルではありません。パソコンで作成した、この iPhone のペアリング情報を含む .mobiledevicepairing または .plist ファイルを選択してください。",
    "%@ isn't installed on this iPhone, so there's nowhere to import the certificate.":
        "%@ はこの iPhone にインストールされていないため、証明書をインポートできません。",
    "iOS %@ can't create its own pairing file — that needs iOS %@. Import one made on a computer under “Pairing file”, then try again.":
        "iOS %@ は自分自身のペアリングファイルを作成できません。それには iOS %@ 以降が必要です。「ペアリングファイル」からパソコンで作成したファイルをインポートしてから、再度お試しください。",

    // MARK: - Pairing service status

    "connected": "接続済み",
    "failed: %@": "失敗：%@",
    "Pairing is already in progress.": "ペアリングは既に進行中です。",
    "Local Network permission is off. Enable it in Settings › SideInstaller › Local Network, then try again.":
        "ローカルネットワークの許可がオフになっています。「設定 › SideInstaller › ローカルネットワーク」で有効にしてから、再度お試しください。",
    "Pairing produced an empty file. Make sure you approved the pairing request, then try again.":
        "ペアリングの結果、空のファイルが生成されました。ペアリングの要求を承認したことを確認してから、再度お試しください。",

    // MARK: - Certificates tab

    "Revoke this certificate?": "この証明書を失効させますか？",
    "Revoke": "失効させる",
    "Revoking": "失効処理中",
    "“%@” will be revoked. Apps already signed with it will stop launching on every device. This can't be undone.":
        "「%@」が失効します。この証明書で署名済みのアプリは、すべてのデバイスで起動できなくなります。この操作は取り消せません。",
    "Apps signed with this certificate:\n%@": "この証明書で署名されたアプリ：\n%@",
    "Refreshing": "更新中",
    "Signing in": "サインイン中",
    "Refresh": "更新",
    "Load certificates": "証明書を読み込む",
    "%d certificate(s)": "証明書 %d 件",
    "No certificates": "証明書がありません",
    "This Apple ID has no development certificates to revoke.":
        "この Apple ID には失効させる開発用証明書がありません。",
    "Expired": "期限切れ",
    "Expires %@": "%@ に期限切れ",
    "Unnamed certificate": "名前のない証明書",
    "This certificate has no serial number, so it can't be revoked.":
        "この証明書にはシリアル番号がないため、失効させることができません。",

    // Export: the certificate SideInstaller signs with, as a .p12
    "Import to %@": "%@ にインポート",
    "Exporting": "書き出し中",

    // MARK: - SideStore's certificate (sidestore://certificate)

    "Use SideStore's certificate": "SideStore の証明書を使う",
    "Checking the certificate": "証明書を確認中",
    "SideStore opens and sends back its certificate. SideInstaller then signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideStore が開き、証明書を送り返します。その後は SideInstaller もその証明書で署名するので、無料の Apple ID でもどちらのアプリも相手の証明書を失効させる必要がなくなります。",
    "Apple won't issue a second signing certificate for this Apple ID. If SideStore made the one it has, SideInstaller can sign with that one too, and nothing is revoked. Revoking it lets the install continue as well — but it can't be undone.":
        "Apple はこの Apple ID に 2 つ目の署名用証明書を発行しません。既存の証明書を SideStore が作成した場合は、SideInstaller もその証明書で署名でき、何も失効しません。失効させてもインストールを続行できますが、この操作は取り消せません。",
    "If SideStore made it, tap “Use SideStore's certificate” above: SideInstaller signs with that one too, and nothing is revoked.":
        "SideStore が作成した証明書なら、上の「SideStore の証明書を使う」をタップしてください。SideInstaller もその証明書で署名し、何も失効しません。",
    "SideInstaller signs with “%@” from now on. Nothing was revoked, so the apps already signed with it keep working.":
        "今後 SideInstaller は「%@」で署名します。何も失効していないため、この証明書で署名済みのアプリはそのまま使えます。",
    "SideInstaller already signs with “%@”.": "SideInstaller はすでに「%@」で署名しています。",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (SideStore may be signed in with a different one). Nothing was changed.":
        "この証明書はこの Apple ID のものではありません。失効しているか、別の Apple ID のものです（SideStore が別の Apple ID でサインインしている可能性があります）。何も変更されていません。",
    "Couldn't use that certificate: %@": "その証明書を使用できませんでした：%@",
    "SideStore isn't installed on this iPhone, so there's no certificate to get from it.":
        "この iPhone には SideStore がインストールされていないため、証明書を取得できません。",
    "Inside LiveContainer, SideStore can't send its certificate back to SideInstaller, and LiveContainer doesn't hold one yet. In LiveContainer's Settings, tap “Import Certificate From SideStore” (sign in to SideStore first if it has no certificate), then try again here.":
        "LiveContainer 内では SideStore が証明書を SideInstaller に送り返せず、LiveContainer もまだ証明書を持っていません。LiveContainer の「Settings」で「Import Certificate From SideStore」をタップし（SideStore に証明書がない場合は先に SideStore にサインインしてください）、ここでもう一度お試しください。",
    "The certificate LiveContainer holds for SideStore isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed. If SideStore has made a new one since, tap “Refresh Certificate from SideStore” in LiveContainer's Settings, then try again here.":
        "LiveContainer が SideStore 用に保持している証明書はこの Apple ID のものではありません。失効しているか、別の Apple ID のものです。何も変更されていません。その後 SideStore が新しい証明書を作成した場合は、LiveContainer の「Settings」で「Refresh Certificate from SideStore」をタップしてから、ここでもう一度お試しください。",
    "SideInstaller takes SideStore's certificate from LiveContainer and signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideInstaller は LiveContainer から SideStore の証明書を取得し、その証明書でも署名するので、無料の Apple ID でもどちらのアプリも相手の証明書を失効させる必要がなくなります。",
    "Sign with this certificate?": "この証明書で署名しますか？",
    "A link sent SideInstaller a signing certificate. Only use it if you asked for one: SideInstaller will sign apps with it from now on, in place of its own. It's used only if it's one of your Apple ID's certificates.":
        "リンクから SideInstaller に署名用証明書が送られてきました。自分で要求した場合のみ使ってください。今後 SideInstaller は自身の証明書の代わりにこの証明書でアプリに署名します。あなたの Apple ID の証明書である場合にのみ使用されます。",
    "Use it": "使う",
    "That link was meant to carry a signing certificate, but what it holds can't be read.":
        "このリンクには署名用証明書が含まれているはずですが、内容を読み取れません。",

    // MARK: - Location tab

    "Location spoofing": "位置情報の偽装",
    "Not simulating": "偽装していません",
    "Simulated": "位置情報を偽装中",
    "Pick a place": "場所を選択",
    "Search for a place": "場所を検索",
    "Nothing found for “%@”.": "「%@」の検索結果はありませんでした。",
    "Set location": "位置情報を設定",
    "Setting": "設定中",
    "Reset to real location": "実際の位置情報に戻す",
    "Location set to %@.": "位置情報を %@ に設定しました。",
    "Location reset. The device is using its own again.": "位置情報をリセットしました。デバイスは再び本来の位置情報を使用します。",
    "That isn't a valid coordinate.": "有効な座標ではありません。",
    "Location session closed — set it up again.": "位置情報のセッションが終了しました。もう一度設定してください。",
    "Downloading %@ failed (HTTP %d).": "%@ のダウンロードに失敗しました（HTTP %d）。",
    "Couldn't build the download URL for %@.": "%@ のダウンロード URL を作成できませんでした。",
    "Couldn't build the certificate link.": "証明書のリンクを作成できませんでした。",

    // Location › saved places and GPX routes.
    "Saved places": "保存した場所",
    "Save this place": "この場所を保存",
    "Rename": "名前を変更",
    "Rename place": "場所の名前を変更",
    "Updated the saved place with that name.": "同じ名前の保存済み場所を更新しました。",
    "This developer disk image doesn't support this iPhone — it has no build for this model. Wait for a newer disk image.": "この開発者ディスクイメージはこの iPhone に対応していません。このモデルのビルドが含まれていません。新しいディスクイメージをお待ちください。",
    "Name": "名前",
    "Show on map": "地図で表示",
    "Tap Save under the map to keep the spot under the pin. Tapping a saved place sets it straight away.":
        "地図の下の「保存」をタップすると、ピンの位置を保存できます。保存した場所をタップすると、すぐにその位置に設定されます。",
    "Play a GPX route": "GPX ルートを再生",
    "Import GPX file": "GPX ファイルを読み込む",
    "Couldn't read %@ as a GPX file.": "%@ を GPX ファイルとして読み込めませんでした。",
    "Couldn't read %@ as a route. Import a GPX, KML or GeoJSON file, or one with a latitude and longitude on each line.":
        "%@ をルートとして読み込めませんでした。GPX、KML、GeoJSON ファイル、または各行に緯度と経度があるファイルを読み込んでください。",
    "%@ has no track, route or waypoints in it.": "%@ にはトラック、ルート、ウェイポイントがありません。",
    "As recorded": "記録どおり",
    "Walk": "徒歩",
    "Cycle": "自転車",
    "Drive": "車",
    "Speed": "速度",
    "Play route": "ルートを再生",
    "Playing route · %d%%": "ルートを再生中 · %d%%",
    "Stop here": "ここで停止",
    "%@ of %@": "%@ / %@",
    "Route finished. The device stays at its last point.": "ルートが終了しました。デバイスは最後の地点にとどまります。",
    "Route stopped. The device stays where it got to.": "ルートを停止しました。デバイスは到達した地点にとどまります。",
    "Route playback stopped: %@": "ルートの再生が停止しました: %@",
    // Location › planned routes (OpenStreetMap).
    "Add stop": "経由地を追加",
    "Add as stop": "経由地として追加",
    "Plan a route": "ルートを計画",
    "Travel by": "移動手段",
    "Goes along each street at its speed limit, from OpenStreetMap. A street without one mapped gets the usual limit for its kind of road.":
        "OpenStreetMap の制限速度で各道路を走ります。制限速度が登録されていない道路では、その種類の道路の一般的な制限速度を使います。",
    "Rides streets and paths a bike can take, at a cycling pace.": "自転車で通れる道路や小道を、自転車のペースで進みます。",
    "Walks streets and paths at a walking pace.": "道路や小道を、歩くペースで進みます。",
    "Start where the device is": "デバイスの現在地から出発",
    "Move the map so the pin is on a place, then tap Add stop. Add as many as you like: the route goes to each in order.":
        "ピンが場所の上に来るように地図を動かして、「経由地を追加」をタップします。いくつでも追加でき、ルートは順番にそれぞれを通ります。",
    "The device's location": "デバイスの位置",
    "Stop %d": "経由地 %d",
    "Clear stops": "経由地を消去",
    "Move up": "上へ移動",
    "Move down": "下へ移動",
    "Find route": "ルートを検索",
    "Finding route": "ルートを検索中",
    "Add one more stop to plan a route.": "ルートを計画するには、経由地をもう 1 つ追加してください。",
    "Routes from OpenStreetMap, © OpenStreetMap contributors":
        "ルートは OpenStreetMap から、© OpenStreetMap 協力者",
    "Speed limits are mapped for all of it.": "全区間で制限速度が登録されています。",
    "Speed limits are mapped for %d%% of it; the rest is estimated.":
        "%d%% の区間で制限速度が登録されています。残りは推定です。",
    "Average %@": "平均 %@",
    "Speed limit %@": "制限速度 %@",
    "No speed limit · going %@": "速度無制限 · %@ で走行中",
    "No limit mapped · going %@": "制限速度の登録なし · %@ で走行中",
    "Going %@": "%@ で移動中",
    "No street name": "名前のない道路",
    "Estimated speed limit %@": "推定制限速度 %@",
    "No speed limit": "速度無制限",
    "No route found between these stops. Move them onto roads or paths, or travel another way.":
        "これらの経由地を結ぶルートが見つかりません。経由地を道路や小道の上に動かすか、別の移動手段を試してください。",
    "A stop is too far from any road or path. Move it closer and try again.":
        "経由地のひとつが道路や小道から遠すぎます。近くに動かしてもう一度お試しください。",
    "Too many stops for the route server. Take some out and try again.":
        "経由地が多すぎてルートサーバで処理できません。いくつか削除してもう一度お試しください。",
    "That route is too long for the route server. Make it shorter, or split it up.":
        "このルートはルートサーバには長すぎます。短くするか、分割してください。",
    "The route server is busy. Try again in a minute.": "ルートサーバが混み合っています。1 分ほどしてからもう一度お試しください。",

    // MARK: - Entitlements tab

    "Entitlements": "エンタイトルメント",
    "Load apps": "アプリを読み込む",
    "%d App ID": "App ID %d 件",
    "%d App IDs": "App ID %d 件",
    "No App IDs": "App ID がありません",
    "This Apple ID hasn't registered any apps yet. Install something with SideInstaller first, then come back.":
        "この Apple ID にはまだ登録されたアプリがありません。先に SideInstaller で何かインストールしてから戻ってきてください。",
    "Memory and performance": "メモリとパフォーマンス",
    "Other free capabilities": "その他の無料機能",
    "Beta": "ベータ",
    "Recommended": "推奨",
    "Select all": "すべて選択",
    "None": "選択解除",
    "Enable %d selected": "選択した %d 項目を有効化",
    "Asking Apple": "Apple に問い合わせ中",
    "%d of %d enabled": "%d／%d 件が有効",
    "Install the app again for these to take effect.": "これらの変更を反映するには、アプリを再インストールしてください。",

    // MARK: - Sideloaded apps tab

    "Sideloaded apps": "サイドロード済みアプリ",
    "Reading the device": "デバイスを読み取り中",

    // Refresh all: signing the installed apps again.
    "iOS %@ isn't supported — SideInstaller needs iOS %@ or later.":
        "iOS %@ はサポートされていません。SideInstaller には iOS %@ 以降が必要です。",
    "An install is already running. Wait for it to finish, then refresh.":
        "インストールがすでに実行中です。終わるまで待ってから更新してください。",
    "A refresh is already running. Wait for it to finish, then try again.":
        "更新がすでに実行中です。完了するまで待ってから、もう一度お試しください。",
    "A signing is already running. Wait for it to finish, then try again.":
        "署名がすでに実行中です。終わるまで待ってから、もう一度お試しください。",
    "Still reading the device. Try again in a moment.":
        "デバイスを読み取り中です。しばらくしてからもう一度お試しください。",
    "Load failed. Showing the last loaded list.":
        "読み込みに失敗しました。前回読み込んだ一覧を表示しています。",
    "Skipped: this app stopped being refreshable after the run started. Its IPA may have been deleted.":
        "スキップ：実行開始後に更新できなくなりました。IPA が削除された可能性があります。",
    "Skipped: this app has no team on its signing profile, so it can't be refreshed.":
        "スキップ：この App の署名プロファイルにチームがなく、更新できません。",
    "Revoked, but the certificate list couldn't be refreshed. The list may be out of date until you reload it.":
        "取り消しましたが、証明書一覧を更新できませんでした。再読み込みするまで古い内容の可能性があります。",

    "Imported, but the certificate list couldn't be refreshed. The list may be out of date until you reload it.":
        "インポートしましたが、証明書一覧を更新できませんでした。再読み込みするまで古い内容の可能性があります。",
    "Skipped: refresh stopped.":
        "スキップ：更新を停止しました。",
    "The pairing wasn't handed over in the newer format. SideStore may ask for the pairing file.":
        "ペアリングを新しい形式で渡せませんでした。SideStore が初回起動時にペアリングファイルを求める場合があります。",
    "The signing certificate wasn't handed over. SideStore may ask to resign itself on first sign-in.":
        "署名証明書を渡せませんでした。SideStore が初回サインイン時に再署名を求める場合があります。",
    "Cellular Install (OTA)":
        "モバイル通信でインストール（OTA）",
    "Pairing Install":
        "ペアリングでインストール",
    "Upload these two files to R2, then install: %@ and %@. Upload via the WebDAV bridge https://r2-webdav.wozofa.workers.dev or the R2 console; .plist as text/xml, .ipa as application/octet-stream. After uploading, tap “Uploaded, Start Install”.":
        "この 2 つのファイルを R2 にアップロードしてからインストールします：%@ と %@。WebDAV ブリッジ https://r2-webdav.wozofa.workers.dev または R2 コンソールからアップロードしてください。.plist は text/xml、.ipa は application/octet-stream です。アップロード後、「アップロード済み、インストール開始」をタップしてください。",
    "Uploaded, Start Install":
        "アップロード済み、インストール開始",
    "After installing, the first launch will say “Untrusted Enterprise Developer”: go to Settings → General → VPN & Device Management to trust the certificate, tap “Allow and Restart”, then open the app again.":
        "インストール後、初回起動時に「信頼されていないエンタープライズデベロッパ」と表示されます。「設定 → 一般 → VPN とデバイス管理」で証明書を信頼し、「許可して再起動」をタップしてから、もう一度アプリを開いてください。",
    "Cellular install couldn't open the system installer: check the R2 links, or use pairing install instead.":
        "モバイル通信インストールでシステムインストーラーを開けませんでした。R2 のリンクを確認するか、ペアリングでインストールしてください。",
    "SideStore's anisette settings weren't set. If its sign-in fails with -80046, turn off On-device Anisette and Auto Rotation and pick “SideStore (New)”.":
        "SideStore の anisette 設定を書き込めませんでした。サインインが -80046 で失敗する場合は、デバイス上の Anisette と自動ローテーションをオフにして「SideStore (New)」を選んでください。",
    "Last refresh (its notification couldn't be delivered): %@":
        "前回の更新（通知を配信できませんでした）：%@",
    "Getting ready": "準備中",
    "Stopping after this app": "このアプリの後で停止します",
    "Refreshing %@": "%@ を更新中",
    "Refreshed. Its seven days start again now.": "更新しました。7日間が今から数え直されます。",
    "Nothing was refreshed.": "何も更新されませんでした。",
    "Refreshed %d of %d apps.": "%d／%d 個のアプリを更新しました。",
    "Refresh all apps?": "すべてのアプリを更新しますか？",
    "Refresh all": "すべて更新",
    "Renew this app": "このアプリを更新",
    "%d app can be signed again from an IPA already on this iPhone.":
        "この iPhone にある IPA から %d 個のアプリを署名し直せます。",
    "%d apps can be signed again from IPAs already on this iPhone.":
        "この iPhone にある IPA から %d 個のアプリを署名し直せます。",
    "Reload": "再読み込み",
    "Waiting": "待機中",
    "In progress": "実行中",
    "Failed": "失敗",
    "%d app here has no IPA in SideInstaller, so it can't be refreshed from this page. Refresh it in whatever installed it, or import its .ipa first.":
        "ここにある %d 個のアプリは SideInstaller に IPA がないため、このページからは更新できません。インストール元のアプリで更新するか、先に .ipa を読み込んでください。",
    "%d apps here have no IPA in SideInstaller, so they can't be refreshed from this page. Refresh them in whatever installed them, or import their .ipa first.":
        "ここにある %d 個のアプリは SideInstaller に IPA がないため、このページからは更新できません。インストール元のアプリで更新するか、先に .ipa を読み込んでください。",
    "%d app": "アプリ %d 個",
    "%d apps": "アプリ %d 個",
    "%d app needs refreshing": "%d 個のアプリに更新が必要です",
    "%d apps need refreshing": "%d 個のアプリに更新が必要です",
    "No sideloaded apps": "サイドロード済みアプリがありません",
    "Nothing on this device was installed with a provisioning profile. App Store apps don't expire, so they aren't listed here.":
        "このデバイスにはプロビジョニングプロファイルでインストールされたアプリがありません。App Store のアプリは期限切れにならないため、ここには表示されません。",
    "No apps were read. Tap Reload to read this iPhone again; pair it and turn on Developer Mode first if nothing shows.":
        "アプリを読み取れませんでした。「再読み込み」をタップしてこの iPhone をもう一度読み込んでください。何も表示されない場合は、先にこの iPhone をペアリングしてデベロッパモードをオンにしてください。",
    "No matching apps.": "一致するアプリがありません。",
    "No matching profile": "一致するプロファイルがありません",
    "Expires today": "本日期限切れ",
    "Expires tomorrow": "明日期限切れ",
    "Expires in %d days — %@": "あと %d 日で期限切れ — %@",
    "Expired %@": "%@ に期限切れ",
    "Unused profiles": "未使用のプロファイル",
    "Issued to App IDs no installed app is running on.":
        "インストール済みのアプリが使用していない App ID に発行されたものです。",
    "Older profiles": "古いプロファイル",
    "App ID": "App ID",
    "Version": "バージョン",
    "Profile name": "プロファイル名",
    "Team": "チーム",
    "Team ID": "チーム ID",
    "Issued": "発行日時",
    "Profile UUID": "プロファイル UUID",
    "Capabilities": "機能",
    "Wildcard App ID — it covers any bundle id under it, and can't carry app-specific capabilities.":
        "ワイルドカード App ID：配下のあらゆるバンドル ID をカバーするため、アプリ固有の機能を持たせることはできません。",
    "The device has no provisioning profile for this App ID. The app may already have stopped launching — install it again to fix that.":
        "デバイスにこの App ID 用のプロビジョニングプロファイルがありません。アプリが既に起動できなくなっている可能性があります。再インストールすれば解決します。",

    // MARK: - Side by Side, step by step

    "Needs LocalDevVPN on their iPhone": "相手の iPhone に LocalDevVPN が必要",
    "Couldn't download %@: %@": "%@ をダウンロードできませんでした：%@",
    "Couldn't find %@ in Downloads. Download it again first.": "ダウンロードに %@ が見つかりません。まずもう一度ダウンロードしてください。",
    "The IPA for %@ in Downloads is a different clone. Its bundle ID doesn't match this history entry. Download this clone's IPA first.": "ダウンロードにある %@ の IPA は別のクローンです。バンドル ID がこの履歴と一致しません。まずこのクローンの IPA をダウンロードしてください。",
    "Their iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. They need to delete one, then you can try again.":
        "相手の iPhone には、無料 Apple ID で署名されたアプリがすでに 3 つあります（期限切れのものも含む）。これが iOS の上限です。1 つ削除してもらってから、もう一度お試しください。",
    "%@ is on their iPhone, but its pairing file couldn't be added (%@). Run Side by Side again, or import a pairing file in %@.":
        "%@ は相手の iPhone に入りましたが、ペアリングファイルを追加できませんでした（%@）。Side by Side をもう一度実行するか、%@ でペアリングファイルを読み込んでください。",
    "Get started": "はじめる",
    "What should go on their iPhone?": "相手の iPhone に何を入れますか？",
    "Pick one. You can come back for another one later.": "1 つ選んでください。あとで戻って別のものも入れられます。",
    "Which Apple ID signs it?": "どの Apple ID で署名しますか？",
    "The app is signed with it, and needs it again every 7 days to keep opening. Use the iPhone owner's.":
        "アプリはこの Apple ID で署名され、開き続けるには 7 日ごとに再びこの Apple ID が必要です。iPhone の持ち主のものを使ってください。",
    "Their Apple ID": "相手の Apple ID",
    "Recommended: they keep their apps signed with it.": "おすすめ：相手がこれでアプリの署名を保てます。",
    "My Apple ID": "自分の Apple ID",
    "Only if you'll keep their apps signed yourself: they won't have this Apple ID's password.":
        "相手のアプリの署名を自分で保ち続ける場合だけ：相手はこの Apple ID のパスワードを知りません。",
    "Used for this install only, and never saved.": "今回のインストールにだけ使い、保存しません。",
    "Apple may send a code to their devices, so keep their iPhone close.":
        "Apple から相手のデバイスにコードが送られることがあります。相手の iPhone を近くに置いてください。",
    "Get their iPhone ready": "相手の iPhone を準備",
    "Do this on their iPhone, then start.": "相手の iPhone で次のことを済ませてから開始してください。",
    "Connect their iPhone to the same Wi-Fi network as this one.":
        "相手の iPhone をこの iPhone と同じ Wi-Fi ネットワークに接続します。",
    "Turn on Developer Mode under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "「設定 › プライバシーとセキュリティ › デベロッパモード」でデベロッパモードをオンにし、再起動後に確認します。",
    "Unlock their iPhone and keep it next to this one.": "相手の iPhone のロックを解除し、この iPhone のそばに置きます。",
    "Installing %@ on their iPhone": "%@ を相手の iPhone にインストール中",
    "Waiting for their iPhone…": "相手の iPhone を待っています…",
    "Looking for their iPhone…": "相手の iPhone を探しています…",
    "Handing over the pairing file…": "ペアリングファイルを渡しています…",
    "Change details": "内容を変更",
    "%@ is on their iPhone": "%@ を相手の iPhone に入れました",
    "Finish on their iPhone": "相手の iPhone で仕上げ",
    "This iPhone no longer keeps a pairing with theirs.":
        "この iPhone は相手の iPhone とのペアリングをもう保持していません。",
    "Install another app": "別のアプリをインストール",
    "Get LocalDevVPN from the App Store and connect it: SideStore works through it.":
        "App Store から LocalDevVPN を入手して接続します。SideStore はそれを通じて動作します。",
    "Open SideStore and sign in with the same Apple ID. Its pairing file is already in place.":
        "SideStore を開き、同じ Apple ID でサインインします。ペアリングファイルはすでに入っています。",
    "Open LiveContainer, go to its Settings tab, and tap “Import Certificate From SideStore”.":
        "LiveContainer を開き、「Settings」タブで「Import Certificate From SideStore」をタップします。",

    // MARK: - Settings

    "Settings": "設定",
    "Done": "完了",
    "Language": "言語",
    "App language": "アプリの言語",
    "Sounds": "サウンド",
    "Sound effects": "効果音",
    "Auto": "自動",
    // The Tunnel section: starting LocalDevVPN from here.
    "Tunnel": "トンネル",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic — the device just isn't listening on its pairing port. That port only opens while Developer Mode is on, and iOS asks for it again after every restart: turn it on under Settings › Privacy & Security › Developer Mode, then try again. If it's already on, pair this iPhone again under “Pairing file”.":
        "%@:%d で接続が拒否されました。トンネルは通っていて、デバイスがペアリング用のポートで待ち受けていないだけです。このポートはデベロッパモードが有効なときだけ開き、再起動のたびに iOS が確認を求めます。「設定 › プライバシーとセキュリティ › デベロッパモード」で有効にしてから、もう一度お試しください。すでに有効な場合は、「ペアリングファイル」からこの iPhone をペアリングし直してください。",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port: Developer Mode is off. Turn it on under Settings › Privacy & Security › Developer Mode (the iPhone restarts), then try again.":
        "%@:%d で接続が拒否されました。トンネルは通っていますが、デベロッパモードがオフのため、この iPhone がペアリング用のポートで待ち受けていません。「設定 › プライバシーとセキュリティ › デベロッパモード」でオンにしてから（iPhone が再起動します）、もう一度お試しください。",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port, although Developer Mode is on. Pair this iPhone again under “Pairing file”, then try again. If it still fails, restart the iPhone.":
        "%@:%d で接続が拒否されました。トンネルは通っていますが、デベロッパモードがオンなのに、この iPhone がペアリング用のポートで待ち受けていません。「ペアリングファイル」からこの iPhone をペアリングし直してから、もう一度お試しください。それでも失敗する場合は、iPhone を再起動してください。",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. Check that LocalDevVPN is the VPN that's on and that Developer Mode is on (Settings › Privacy & Security › Developer Mode), then try again. If it still fails, restart the iPhone.":
        "%@:%d で接続は受け付けられましたが、この iPhone のペアリング用のポートとして応答せず、ほかのポートにも応答するものはありませんでした。オンになっている VPN が LocalDevVPN であることと、デベロッパモードがオンであること（設定 › プライバシーとセキュリティ › デベロッパモード）を確認してから、もう一度お試しください。それでも失敗する場合は、iPhone を再起動してください。",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Turn on Airplane Mode, keep LocalDevVPN connected, then try again.":
        "この iPhone はモバイルデータ通信を使っています。その間 iOS はペアリング用のポートを閉じているため、%@:%d が接続を拒否しました。機内モードをオンにし、LocalDevVPN は接続したままで、もう一度お試しください。",
    "Start LocalDevVPN when needed": "必要なときに LocalDevVPN を開始",
    "Start LocalDevVPN now": "今すぐ LocalDevVPN を開始",
    "LocalDevVPN isn't installed. Get it from the App Store, and this can start it for you.":
        "LocalDevVPN がインストールされていません。App Store から入手すると、SideInstaller が起動できるようになります。",
    "When on, operations that need the tunnel try the built-in tunnel first and start LocalDevVPN when needed. When off, LocalDevVPN is never started automatically; the built-in tunnel still starts on demand, and the manual pill switch is unaffected.":
        "オンの場合、トンネルが必要な操作はまず内蔵トンネルを試し、必要に応じて LocalDevVPN を起動します。オフの場合、LocalDevVPN は自動起動しません。内蔵トンネルは引き続き必要時に起動し、手動の pill スイッチには影響しません。",

    "imported": "インポート済み",
    "Downloaded %@": "%@ にダウンロード",
    "Added %@": "%@ に追加",
    "Delete": "削除",
    "Couldn't delete %@: %@": "%@ を削除できませんでした：%@",
    "Server": "サーバー",
    "Custom…": "カスタム…",
    "Server URL": "サーバー URL",
    "Anisette Server": "Anisette サーバー",
    "Starts with %@": "%@ から開始",
    "Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let SideInstaller try the others when one fails.":
        "「設定 › Anisette サーバー」で選んだサーバーだけを試しました。そこで「自動」を選ぶと、1 つが失敗したときに SideInstaller が他のサーバーも試します。",
    "Device IP": "デバイス IP",
    "Advanced": "詳細設定",
    "Clear": "消去",
    "Clear install history?": "インストール履歴を消去しますか？",
    "Activity Log (%d)": "アクティビティログ（%d）",
    "没有匹配的日志。": "一致するログがありません。",
    "Verbose logging": "詳細ログ",
    "Adds the messages exchanged with iOS to the log, for tracking down a connection problem. Leave it off otherwise, as they quickly fill the log.":
        "iOS とやり取りするメッセージをログに追加し、接続の問題を調べられるようにします。すぐにログがいっぱいになるため、それ以外のときはオフにしておいてください。",

    // Settings › Developer Mode: AMFI requests over the device link.
    "Developer Mode": "デベロッパモード",
    "Developer disk image": "開発者ディスクイメージ",
    "Downloaded": "ダウンロード済み",
    "Not downloaded": "未ダウンロード",
    "Re-download": "再ダウンロード",
    "Show Developer Mode in Settings": "設定にデベロッパモードを表示",
    "Turn on Developer Mode": "デベロッパモードをオンにする",
    "Asking this iPhone…": "この iPhone に問い合わせ中…",
    "Turn on Developer Mode?": "デベロッパモードをオンにしますか？",
    "Turn On and Restart": "オンにして再起動",
    "This iPhone restarts right away. Once you unlock it, tap Turn On in the alert that appears. iOS allows this only while the iPhone has no passcode.":
        "この iPhone はすぐに再起動します。ロックを解除したら、表示される通知で「オンにする」をタップしてください。iOS がこれを許可するのは、iPhone にパスコードが設定されていない場合だけです。",
    "Developer Mode is already on.": "デベロッパモードはすでにオンです。",
    "Developer Mode now shows under Settings › Privacy & Security, near the bottom. Turn it on there, and iOS restarts to finish.":
        "デベロッパモードが「設定 › プライバシーとセキュリティ」の下のほうに表示されるようになりました。そこでオンにすると、iOS が再起動して完了します。",
    "Developer Mode is set to turn on, and this iPhone restarts now. Once you unlock it, tap Turn On.":
        "デベロッパモードがオンになるよう設定しました。この iPhone は今から再起動します。ロックを解除したら「オンにする」をタップしてください。",
    "An install is already running. Wait for it to finish, then try again.":
        "インストールがすでに実行中です。終わるまで待ってから、もう一度お試しください。",
    "An import is already running. Wait for it to finish, then try again.": "すでにインポートが実行中です。完了するまで待ってから、もう一度お試しください。",
    "%@ will be signed again with the Apple ID that signed it and installed over the copy on this device. It keeps its data, and its seven days start over.": "%@ は、署名した Apple ID で再度署名され、このデバイス上のコピーに上書きインストールされます。データは保持され、7 日間が最初から数え直されます。",
    "%d apps will be signed again, each with the Apple ID that signed it, and installed over the copies on this device. They keep their data, and their seven days start over.": "%d 個の App は、それぞれ署名した Apple ID で再度署名され、このデバイス上のコピーに上書きインストールされます。データは保持され、7 日間が最初から数え直されます。",
    "%d app here is signed under a team that matches no saved Apple ID, so it is left out. Switch to the Apple ID that signed it and sign in once, then reload, and it will join the list. Enterprise-signed apps stay excluded.": "ここの %d 個の App は、保存済みの Apple ID に一致するチームで署名されていないため、対象外です。署名した Apple ID に切り替えて一度サインインし、再読み込みするとリストに加わります。エンタープライズ署名の App は対象外のままです。",
    "%d apps here are signed under teams that match no saved Apple ID, so they are left out. Switch to the Apple ID that signed them and sign in once, then reload, and they will join the list. Enterprise-signed apps stay excluded.": "ここの %d 個の App は、保存済みの Apple ID に一致するチームで署名されていないため、対象外です。署名した Apple ID に切り替えて一度サインインし、再読み込みするとリストに加わります。エンタープライズ署名の App は対象外のままです。",
    "These apps were signed under %d Apple IDs, so each group is signed with its own Apple ID.": "これらの App は %d 個の Apple ID で署名されているため、各グループはそれぞれの Apple ID で署名されます。",
    "Couldn't sign in as %@ (%@). Switch to that account and refresh again.": "%@（%@）としてサインインできませんでした。そのアカウントに切り替えて、もう一度更新してください。",
    "Skipped: no saved Apple ID matches this app's team (%@). Switch to that account and refresh again.": "スキップ：この App のチーム（%@）に一致する保存済みの Apple ID がありません。そのアカウントに切り替えて、もう一度更新してください。",
    "Skipped: signed in as %@, but this app's team is %@. Switch to that account and refresh again.": "スキップ：%@ としてサインインしていますが、この App のチームは %@ です。そのアカウントに切り替えて、もう一度更新してください。",
    "Refreshing %@ as %@": "%@ を %@ として更新中",
    "Invalid device IP": "デバイス IP が無効です",
    "The address was invalid, reset to 10.7.0.1.": "アドレスが無効だったため、10.7.0.1 にリセットしました。",
    "Bundle Identifier": "バンドル ID",
    "rpath": "rpath",
    "iOS turns Developer Mode on from here only while this iPhone has no passcode. Tap “Show Developer Mode in Settings” and turn it on there instead.":
        "ここからデベロッパモードをオンにできるのは、この iPhone にパスコードが設定されていない場合だけです。「設定にデベロッパモードを表示」をタップして、そこでオンにしてください。",
    "This iPhone didn't take the Developer Mode request: %@":
        "この iPhone はデベロッパモードの要求を受け付けませんでした：%@",

    // MARK: - Release channels & downloads

    "Stable": "安定版",
    "Nightly": "Nightly",

    // Version picker (Advanced)

    "%@ version": "%@ のバージョン",
    "Latest": "最新",
    "Latest (%@)": "最新（%@）",
    "Couldn't load the other versions: %@": "他のバージョンを読み込めませんでした：%@",
    "Try again": "再試行",
    // 0.9.185: P0-2 error popup, P0-4 quota row, P0-5 capabilities ok, P0-6 log errors.
    "查看日志": "ログを表示",
    "免费名额：已装 %d/3": "無料枠：%d/3 インストール済み",
    "App ID：已用 %d/%d": "App ID：%d/%d 使用中",
    "免费证书都支持": "無料証明書ですべて対応",
    "错误 (%d)": "エラー (%d)",
    "Retry failed items": "失敗した項目を再試行",
    // 0.9.186: P1-1 preflight checklist + P1-2 account/team picker, P1-3 cert groups, P1-4 refresh next step, P1-5 background 2FA notice.
    "安装前检查": "インストール前の確認",
    "去设置": "設定を開く",
    "去连 LocalDevVPN": "LocalDevVPN に接続",
    "签名账号": "署名アカウント",
    "换团队": "チームを変更",
    "首次登录时选择": "初回サインイン時に選択",
    "当前签名账号": "現在の署名アカウント",
    "点一下切换签名账号": "タップして署名アカウントを切り替え",
    "续签需要验证码": "更新には確認コードが必要です",
    "自动续签需要输入 Apple ID 验证码。打开 SideInstaller 输入验证码，续签会继续。": "自動更新には Apple ID の確認コードが必要です。SideInstaller を開いてコードを入力すると、更新が続行されます。",
    "重新登录": "再サインイン",
    "去证书页看": "証明書ページを見る",

    "couldn't find the IPA in the %@ %@ release":
        "%@ チャンネルの %@ リリースに IPA が見つかりませんでした",
    "%@ has no %@ release right now": "%@ には現在 %@ リリースがありません",
    "bad asset URL": "ダウンロードリソースの URL が不正です",
    "GitHub is rate-limiting this network — it isn't blocked, and the limit clears itself. Try again %@.":
        "このネットワークからのアクセスが GitHub によりレート制限されています。ブロックされているわけではなく、制限は自動的に解除されます。%@ 後に再度お試しください。",
    "GitHub isn't serving %@ right now — the repository has been taken down, moved or made private, so there's nothing to download. Nothing is wrong with this iPhone or its network.":
        "GitHub は現在 %@ を提供していません。リポジトリが削除、移動、または非公開にされたため、ダウンロードできるものがありません。この iPhone やネットワークに問題はありません。",
    "couldn't reach GitHub: %@": "GitHub に接続できませんでした：%@",
    "GitHub's answer wasn't release information (%@) — something on this network may have replaced it.":
        "GitHub の応答がリリース情報ではありませんでした（%@）。このネットワーク上の何かが内容を置き換えている可能性があります。",
    "what downloaded as %@ isn't an IPA — something on this network returned a page instead, or the transfer stopped partway.":
        "%@ としてダウンロードされたものは IPA ではありません。このネットワーク上の何かがページを返したか、転送が途中で中断された可能性があります。",
    "that link answered HTTP %d — it isn't a direct download, or it needs a sign-in.":
        "そのリンクの応答は HTTP %d でした。直接ダウンロードできるリンクではないか、サインインが必要です。",
    "GitHub has no build of %@'s %@ branch to download right now.":
        "GitHub には今、ダウンロードできる %1$@ の %2$@ ブランチのビルドがありません。",
    "couldn't download %@ through nightly.link, which passes on GitHub's builds: %@":
        "GitHub のビルドを中継する nightly.link 経由で %@ をダウンロードできませんでした: %@",
    "the %@ build that arrived isn't the file GitHub recorded, so it isn't installed. Try again later.":
        "届いた %@ のビルドは GitHub が記録したファイルではないため、インストールしません。しばらくしてからもう一度お試しください。",

    // MARK: - Engine failures

    "Two-factor verification was cancelled.": "二段階認証がキャンセルされました。",
    "Incorrect Apple ID or password. Check your Apple Account email and password, then try again.":
        "Apple ID またはパスワードが正しくありません。Apple アカウントのメールアドレスとパスワードを確認してから、再度お試しください。",
    "Apple ID sign-in failed on %@. Error: %@":
        "%@ での Apple ID サインインに失敗しました。エラー：%@",
    "Apple ID sign-in failed on %@. Error via %@: %@":
        "%@ での Apple ID サインインに失敗しました。%@ 経由のエラー：%@",
    "Apple's sign-in server refused the request (HTTP 503). It isn't your password or the anisette server, so trying more servers won't help. Try again later, or update SideInstaller.":
        "Apple のサインインサーバーがリクエストを拒否しました（HTTP 503）。パスワードや anisette サーバーの問題ではないため、別のサーバーを試しても解決しません。しばらくしてから再度お試しいただくか、SideInstaller をアップデートしてください。",
    "“%@” makes its anisette data with Apple's Android library, and Apple now refuses to finish signing in through those servers (error -80046), after your password and code. In Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "「%@」は Apple の Android ライブラリで anisette データを作成しており、Apple は現在、パスワードとコードの入力後にこれらのサーバー経由のサインインの完了を拒否しています（エラー -80046）。「設定 › Anisette サーバー」で「自動」または「SideStore (New)」などの Mac サーバーを選んでください。",
    "Apple refused to finish signing in (error -80046), even through a Mac anisette server, the kind it still accepted. Try again later, or check for a SideInstaller update.":
        "Apple がサインインの完了を拒否しました（エラー -80046）。これまで受け付けていた Mac の anisette サーバーを経由しても同じでした。しばらくしてから再度お試しいただくか、SideInstaller のアップデートを確認してください。",
    "Apple refused to finish signing in through “%@” (error -80046). It now only accepts sign-ins through anisette servers on its macOS library: in Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "Apple が「%@」経由のサインインの完了を拒否しました（エラー -80046）。現在は macOS ライブラリを使う anisette サーバー経由のサインインしか受け付けません。「設定 › Anisette サーバー」で「自動」または「SideStore (New)」などの Mac サーバーを選んでください。",
    "Apple won't send a code by text or call to this sign-in, so it was sent to your Apple devices.":
        "Apple はこのサインインに SMS や電話でコードを送らないため、Apple デバイスに送信しました。",
    "Apple didn't confirm sending a code to your Apple devices. If one arrived, enter it; if not, try another way.":
        "Apple は Apple デバイスへのコード送信を確認しませんでした。コードが届いた場合は入力し、届いていない場合は別の方法をお試しください。",
    "SideInstaller can't reach Apple's sign-in server (gsa.apple.com), though this iPhone has an internet connection. Something is blocking it: a firewall, a DNS filter or ad blocker, Screen Time content restrictions, or another VPN app. Turn it off or try another network, then try again.":
        "この iPhone はインターネットに接続されていますが、SideInstaller は Apple のサインインサーバー（gsa.apple.com）に接続できません。ファイアウォール、DNS フィルタや広告ブロッカー、スクリーンタイムのコンテンツ制限、または別の VPN App が接続を妨げています。それをオフにするか別のネットワークを試してから、もう一度お試しください。",
    "SideInstaller can't reach Apple: Cellular Data is turned off for it. Turn SideInstaller on in Settings › Cellular, or join a Wi-Fi network with internet access, then try again.":
        "SideInstaller が Apple に接続できません。この App のモバイルデータ通信がオフになっています。「設定 › モバイル通信」で SideInstaller をオンにするか、インターネットに接続できる Wi-Fi に接続してから、もう一度お試しください。",
    "SideInstaller can't reach Apple: iOS isn't letting it use Wi-Fi. In Settings › Apps › SideInstaller › Wireless Data, choose WLAN & Cellular Data, then try again.":
        "SideInstaller が Apple に接続できません。iOS がこの App の Wi-Fi 使用を許可していません。「設定 › アプリ › SideInstaller › ワイヤレスデータ」で「WLAN とモバイルデータ通信」を選んでから、もう一度お試しください。",
    "SideInstaller can't reach Apple: a VPN set to carry all traffic is disconnected, so iOS is holding traffic back. Reconnect it, or turn off its kill switch or Connect On Demand, then try again.":
        "SideInstaller が Apple に接続できません。すべての通信を経由させる設定の VPN が切断されているため、iOS が通信を止めています。その VPN を再接続するか、キルスイッチやオンデマンド接続をオフにしてから、もう一度お試しください。",
    "SideInstaller can't reach Apple: this iPhone has no internet connection. Connect to Wi-Fi or turn on cellular data, then try again.":
        "SideInstaller が Apple に接続できません。この iPhone はインターネットに接続されていません。Wi-Fi に接続するかモバイルデータ通信をオンにしてから、もう一度お試しください。",
    "Apple is temporarily limiting sign-ins for this Apple ID or network (HTTP 429). Trying other servers won't help, and every attempt can extend the wait, so leave it a while before signing in again.":
        "Apple がこの Apple ID またはネットワークからのサインインを一時的に制限しています（HTTP 429）。別のサーバーを試しても解決せず、試すたびに待ち時間が延びる可能性があるため、しばらく時間をおいてから再度サインインしてください。",
    "If you're sure the password is right, Apple may be limiting sign-in attempts: wait a while before trying again.":
        "パスワードが正しいことが確かな場合は、Apple がサインインの試行を制限している可能性があります。しばらく時間をおいてから再度お試しください。",
    "Apple has locked this Apple Account for security reasons (error -20209), so every sign-in fails until it's unlocked. Reset its password at iforgot.apple.com, then sign in again with the new password.":
        "セキュリティ上の理由により、Apple はこの Apple アカウントをロックしました（エラー -20209）。ロックが解除されるまで、サインインはすべて失敗します。iforgot.apple.com でパスワードをリセットしてから、新しいパスワードでもう一度サインインしてください。",
    "the anisette server": "anisette サーバー",
    "all %d anisette servers": "%d 個すべての anisette サーバー",
    "%d anisette servers (%d skipped)": "%d 個の anisette サーバー（%d 個はスキップ）",
    "Not signed in.": "サインインしていません。",
    "No SideStore IPA downloaded.": "SideStore の IPA がダウンロードされていません。",
    "Signing failed: %@": "署名に失敗しました：%@",
    "No signed bundle to install.": "インストールできる署名済みのバンドルがありません。",
    "Device link dropped — reconnect.":
        "デバイスとの接続が切断されました。再接続してください。",
    "Pairing didn't finish — no pairing file yet.":
        "ペアリングが完了していません。まだペアリングファイルがありません。",
    "Pairing file missing — pairing must run first.":
        "ペアリングファイルがありません。先にペアリングを行う必要があります。",
    "Pairing file missing — generate it first.":
        "ペアリングファイルがありません。先に生成してください。",
    "No pairing file yet — tap “Generate pairing file” first.":
        "まだペアリングファイルがありません。先に「ペアリングファイルを生成」をタップしてください。",
    "%@ isn't installed yet — install must run first.":
        "%@ はまだインストールされていません。先にインストールを行う必要があります。",
    "%@ isn't a valid IPA — the download it came from probably returned an error page, or the copy stopped partway. Replace it and tap Install again.":
        "%@ は有効な IPA ではありません。ダウンロード元がエラーページを返したか、コピーが途中で中断された可能性があります。差し替えてから、もう一度「インストール」をタップしてください。",
    "%@ isn't an IPA. Pick the .ipa file itself — if it looks right, the download may have saved an error page instead, or stopped partway.":
        "%@ は IPA ではありません。.ipa ファイル自体を選択してください。問題なさそうに見える場合は、ダウンロード時にエラーページが保存されたか、途中で中断された可能性があります。",
    "No IPA imported yet. Tap “Import .ipa” and pick one.":
        "まだ IPA がインポートされていません。「.ipa をインポート」をタップして選択してください。",
    "No IPA on this iPhone":
        "この iPhone に対応する IPA がありません",
    "Couldn't import %@: %@": "%@ をインポートできませんでした：%@",
    "That isn't a link SideInstaller can download. Paste the whole https:// address the .ipa downloads from.":
        "SideInstaller がダウンロードできるリンクではありません。.ipa のダウンロード元となる https:// で始まる完全なアドレスを貼り付けてください。",
    "That link didn't return an IPA. It has to download the file itself — a page that only links to the .ipa, or one that asks you to sign in first, arrives here as a web page.":
        "そのリンクは IPA を返しませんでした。ファイル自体を直接ダウンロードできるリンクである必要があります。.ipa へのリンクを掲載しているだけのページや、先にサインインを求めるページは、ここでは単なる Web ページとして扱われます。",
    "Couldn't download that link: %@": "そのリンクをダウンロードできませんでした：%@",
    "there's nothing to download for a custom IPA — import one first":
        "カスタム IPA にはダウンロードする内容がありません。先にインポートしてください",
    "your app": "お使いのアプリ",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists, or that a request for one is still pending (error 7460). SideInstaller couldn't reuse the certificate that's already there, so it stopped instead of replacing it. See the steps above.":
        "Apple はこの Apple ID に署名用証明書を発行しません。既に証明書が存在するか、発行のリクエストが処理中であると報告されています（エラー 7460）。SideInstaller は既存の証明書を再利用できなかったため、それを置き換えずに処理を停止しました。上記の手順をご覧ください。",
    " (UDID %@)": "（UDID %@）",
    "Couldn't register this iPhone%@ with your Apple ID's developer team, so Apple won't issue a provisioning profile. %@ — see the steps above.":
        "この iPhone%@ を Apple ID の Developer チームに登録できなかったため、Apple はプロビジョニングプロファイルを発行しません。%@ — 上記の手順をご覧ください。",
    "Connect to Wi-Fi": "Wi-Fi に接続",
    "Open Settings › Wi-Fi and join a network.": "「設定 › Wi-Fi」を開き、ネットワークに接続してください。",
    "Then come back here — this continues automatically.": "その後こちらに戻ってください。続きは自動的に進みます。",
    "Tap Connect so the toggle turns on.": "「Connect」をタップしてスイッチをオンにしてください。",
    "Get LocalDevVPN": "LocalDevVPN を入手",
    "Import an .ipa first": "先に .ipa をインポートしてください",
    "Tap “Import .ipa” above and pick the file — it can live anywhere the Files app can reach, including iCloud Drive or a USB drive.":
        "上の「.ipa をインポート」をタップしてファイルを選択してください。iCloud Drive や USB ドライブなど、「ファイル」アプリからアクセスできる場所であればどこでも構いません。",
    "Or paste a direct download link under that button, and SideInstaller fetches the .ipa itself.":
        "または、そのボタンの下にダウンロードリンクを直接貼り付ければ、SideInstaller が自動的に .ipa を取得します。",
    "Or open the Files app, press and hold the .ipa, tap Share, and pick SideInstaller — that hands the file over without the picker.":
        "または「ファイル」アプリを開き、.ipa を長押しして「共有」をタップし、SideInstaller を選択してください。ファイル選択画面を経由せずに渡せます。",
    "Or copy it into Files › On My iPhone › SideInstaller, where SideInstaller also finds it.":
        "あるいは「ファイル › このiPhone内 › SideInstaller」にコピーしておいても、SideInstaller が見つけられます。",
    "This is the way in where GitHub is blocked: fetch the IPA on any device, bring it over, and install it here.":
        "GitHub がブロックされている環境では、この方法が有効です。別のデバイスで IPA を取得し、こちらに持ってきてインストールしてください。",
    "Bring the .ipa yourself": ".ipa を自分で用意する",
    "%@ can't be downloaded while its GitHub repository is offline. The other apps still install as usual.":
        "GitHub リポジトリがオフラインの間、%@ はダウンロードできません。ほかのアプリは通常どおりインストールできます。",
    "To install it anyway, get its .ipa from somewhere you trust, name it %@, and copy it into Files › On My iPhone › SideInstaller.":
        "それでもインストールするには、信頼できる入手先から .ipa を入手し、名前を %@ にして「ファイル › このiPhone内 › SideInstaller」にコピーしてください。",
    "Then tap Install again — SideInstaller uses your file instead of downloading one.":
        "その後、もう一度「インストール」をタップしてください。SideInstaller はダウンロードの代わりにそのファイルを使います。",
    "If you reach GitHub through a VPN or proxy app, turn off LocalDevVPN and turn that one on: iOS runs only one VPN at a time.":
        "VPN やプロキシのアプリで GitHub に接続している場合は、LocalDevVPN をオフにしてそのアプリをオンにしてください。iOS では一度に 1 つの VPN しか動作しません。",
    "Tap “Get the .ipa” below and save the file, or download it on another device and bring it over.":
        "下の「.ipa を入手」をタップしてファイルを保存するか、別のデバイスでダウンロードしてこちらに移してください。",
    "Back in SideInstaller, pick Custom .ipa under Install, tap “Import .ipa” and choose the file. SideInstaller recognizes %@ and sets it up just like its own download.":
        "SideInstaller に戻り、「インストール」で「カスタム .ipa」を選んでから「.ipa をインポート」をタップし、ファイルを選択してください。SideInstaller は %@ を認識し、自分でダウンロードした場合と同じように設定します。",
    "Turn LocalDevVPN back on, then tap Install.":
        "LocalDevVPN をもう一度オンにしてから、「インストール」をタップしてください。",
    "Get the .ipa": ".ipa を入手",
    "Pair this iPhone in Settings": "「設定」でこの iPhone をペアリング",
    "Open the Settings app, then go to Privacy & Security › Developer Mode.":
        "「設定」アプリを開き、「プライバシーとセキュリティ › デベロッパモード」に進んでください。",
    "Tap “Pair with SideInstaller”.": "「SideInstaller とペアリング」をタップしてください。",
    "Enter your iPhone’s passcode if it asks for it.": "パスコードの入力を求められた場合は、iPhone のパスコードを入力してください。",
    "Come back to SideInstaller, read the code it shows you, then type that same code into the prompt in Settings.":
        "SideInstaller に戻り、表示されているコードを確認したら、同じコードを「設定」のダイアログに入力してください。",
    "Type the code that appears at the top of the screen into the prompt in Settings. If none appears, come back to SideInstaller to read it.":
        "画面上部に表示されるコードを「設定」のダイアログに入力してください。表示されない場合は、SideInstaller に戻ってコードを確認してください。",
    "Allow notifications when SideInstaller asks: that's how the pairing code reaches you in Settings.":
        "SideInstaller から求められたら通知を許可してください。ペアリングコードは通知で「設定」の上に表示されます。",

    // The pairing Live Activity
    "Privacy & Security › Developer Mode › Pair with SideInstaller":
        "プライバシーとセキュリティ › デベロッパモード › SideInstaller とペアリング",
    "Paired": "ペアリング完了",
    "Tap to return to SideInstaller.": "タップして SideInstaller に戻ります。",

    // The install's progress outside the app
    "Installing %@": "%@ をインストール中",
    "Paused": "一時停止中",
    "Ignore this version": "このバージョンを無視",
    "已忽略的更新": "無視したアップデート",
    "没有已忽略的更新。": "無視したアップデートはありません。",
    "所有已忽略的版本都将重新提示更新。": "無視したすべてのバージョンが再びアップデートを提示します。",
    "Pause": "一時停止",
    "Pause all": "すべて一時停止",
    "Resume": "再開",
    "Resume all": "すべて再開",
    "Open": "開く",
    "Open SideInstaller to finish the install.":
        "インストールを完了するには SideInstaller を開いてください。",
    "Check the App IDs it needs, then tap Install.":
        "必要な App ID を確認してから「インストール」をタップしてください。",
    "Tap Trust": "「信頼」をタップ",
    "Unlock this iPhone and tap Trust when it asks.":
        "この iPhone のロックを解除し、確認されたら「信頼」をタップしてください。",

    "A signing certificate already exists": "既に署名用証明書が存在します",
    "Apple returned error 7460: this Apple ID already has an iOS development certificate, or a request for one is still pending.":
        "Apple からエラー 7460 が返されました。この Apple ID には既に iOS 開発用証明書が存在するか、発行のリクエストが処理中です。",
    "SideInstaller couldn't reuse it. That happens when the certificate was issued somewhere else — AltStore, SideStore, Sideloadly or Xcode on another device — so the private key it needs isn't on this iPhone.":
        "SideInstaller はその証明書を再利用できませんでした。これは、証明書が他の場所（別のデバイスの AltStore、SideStore、Sideloadly、Xcode など）で発行された場合に起こります。必要な秘密鍵がこの iPhone にないためです。",
    "Use “Revoke and retry” above, or open Certificates in the Tools tab, tap “Load certificates”, and revoke it there.":
        "上の「失効させて再試行」を使うか、「ツール」タブの「証明書」を開いて「証明書を読み込む」をタップし、そこで失効させてください。",
    "Revoking is permanent: every app already signed with that certificate stops launching, on every device.":
        "証明書の失効は取り消せません。その証明書で署名済みのすべてのアプリが、すべてのデバイスで起動できなくなります。",
    "Alternatively, sign in with a different (or spare) Apple ID above, then tap Install again.":
        "または、上で別の（もしくは予備の）Apple ID でサインインしてから、もう一度「インストール」をタップしてください。",

    // MARK: - Guide cards

    // Guide: reset a locked Apple Account

    "Reset your Apple Account password": "Apple アカウントのパスワードをリセット",
    "Apple has locked this Apple Account for security reasons, often after too many sign-in attempts. Every sign-in fails until it's unlocked, so tapping Install again won't help yet.":
        "セキュリティ上の理由により、Apple はこの Apple アカウントをロックしました。多くの場合、サインインの試行回数が多すぎたことが原因です。ロックが解除されるまでサインインはすべて失敗するため、今「インストール」をもう一度タップしても解決しません。",
    "Open iForgot, enter this Apple Account's email, and follow Apple's steps to unlock it and reset its password.":
        "iForgot を開き、この Apple アカウントのメールアドレスを入力して、Apple の手順に従ってロックを解除し、パスワードをリセットしてください。",
    "Back in SideInstaller, open Settings › Account, swipe left on this Apple ID, tap Edit, and enter the new password.":
        "SideInstaller に戻り、「設定 › アカウント」を開いて、この Apple ID を左にスワイプし、「編集」をタップして新しいパスワードを入力してください。",
    "Then tap Install again.": "その後、もう一度「インストール」をタップしてください。",
    "Open iForgot": "iForgot を開く",
    "Apple won't let this Apple Account use developer services because of its owner's age (error 1102). Sign in with an adult's Apple Account instead.":
        "所有者の年齢を理由に、Apple はこの Apple アカウントでのデベロッパサービスの利用を許可していません（エラー 1102）。代わりに成人の Apple アカウントでサインインしてください。",
    "This Apple ID has no App IDs left (error 9120). A free Apple ID can register 10 a week, and each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "この Apple ID には使える App ID が残っていません（エラー 9120）。無料の Apple ID で登録できるのは週に 10 個までで、それぞれ 7 日間カウントされます。いくつか期限切れになるのを待つか、別の Apple ID でサインインしてください。",
    "This iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. Delete one of them, then try again.":
        "この iPhone には、無料の Apple ID で署名されたアプリがすでに iOS の上限である 3 つあります（期限切れのものも含みます）。いずれかを削除してから、もう一度お試しください。",
    "This Apple Account can't sign apps": "この Apple アカウントではアプリに署名できません",
    "Apple only lets adults use the developer services SideInstaller signs apps with, and it reports that this Apple Account belongs to someone younger (error 1102).":
        "SideInstaller がアプリの署名に使うデベロッパサービスを Apple は成人にしか許可しておらず、この Apple アカウントは未成年のものだと報告しています（エラー 1102）。",
    "Sign in with an adult's Apple Account instead: open Settings › Account and add it there.":
        "代わりに成人の Apple アカウントでサインインしてください：「設定 › アカウント」を開いて追加します。",
    "Apple won't let this Apple Account use developer services until its email address is verified (error 2160). Verify it at account.apple.com, then try again.":
        "メールアドレスの確認が済むまで、Apple はこの Apple アカウントでのデベロッパサービスの利用を許可しません（エラー 2160）。account.apple.com で確認してから、もう一度お試しください。",
    "Verify your Apple Account's email":
        "Apple アカウントのメールアドレスを確認",
    "Apple won't let this Apple Account sign apps until its email address is verified (error 2160). Signing in again or through another anisette server won't change that.":
        "メールアドレスの確認が済むまで、Apple はこの Apple アカウントでのアプリへの署名を許可しません（エラー 2160）。サインインし直しても、別の anisette サーバーを使っても変わりません。",
    "Sign in at account.apple.com with this Apple Account and verify its email address when Apple asks. Apple sends the code or link to that address, so check its spam folder too.":
        "この Apple アカウントで account.apple.com にサインインし、Apple に求められたらメールアドレスを確認してください。確認コードまたはリンクはそのアドレスに届くので、迷惑メールフォルダも確認してください。",
    "Open Apple Account":
        "Apple アカウントを開く",
    "No App IDs left this week": "今週使える App ID がありません",
    "They can't be deleted sooner. Wait until some expire, then tap Install again.":
        "期限前に削除することはできません。いくつか期限切れになったら、もう一度「インストール」をタップしてください。",
    "Or sign in with a different (or spare) Apple ID in Settings › Account, then tap Install again.":
        "または、「設定 › アカウント」で別の（もしくは予備の）Apple ID でサインインしてから、もう一度「インストール」をタップしてください。",
    "Three sideloaded apps already": "サイドロード済みアプリがすでに 3 つあります",
    "iOS allows three apps signed with a free Apple ID on an iPhone at a time, and it refused a fourth.":
        "iOS では、無料の Apple ID で署名されたアプリは 1 台の iPhone に同時に 3 つまでしかインストールできず、4 つ目が拒否されました。",
    "Expired apps count too. Delete one you no longer need from the Home Screen.":
        "期限切れのアプリも数に含まれます。不要になったアプリをホーム画面から削除してください。",

    // Guide: import a pairing file

    "Import a pairing file": "ペアリングファイルをインポート",
    "iOS %@ is the first version an iPhone can pair with itself on. On this one the pairing file has to be made on a computer.":
        "iOS %@ は、iPhone が自分自身とペアリングできるようになった最初のバージョンです。それ以前のバージョンでは、ペアリングファイルをパソコンで作成する必要があります。",
    "On a Mac, Windows PC or Linux box, plug this iPhone in, trust the computer, and run jitterbugpair (or “pymobiledevice3 lockdown pair”).":
        "Mac、Windows パソコン、または Linux マシンにこの iPhone を接続し、そのコンピュータを信頼したうえで、jitterbugpair（または「pymobiledevice3 lockdown pair」）を実行してください。",
    "Send the file it writes — a .mobiledevicepairing or .plist — to this iPhone, by AirDrop, iCloud Drive or a cable.":
        "生成されたファイル（.mobiledevicepairing または .plist）を、AirDrop、iCloud Drive、またはケーブルでこの iPhone に転送してください。",
    "Come back here, tap “Import pairing file”, and pick it. Everything after that works as it does on iOS %@.":
        "こちらに戻り、「ペアリングファイルをインポート」をタップして選択してください。それ以降の流れは iOS %@ と同じです。",
    "Get jitterbugpair": "jitterbugpair を入手",

    // MARK: - Revoke-and-retry (Apple error 7460)

    "Click “Save to file…” and send the file to this iPhone, by AirDrop, iCloud Drive or a cable. A pairing file exported from iLoader works too.":
        "「Save to file…」をクリックし、そのファイルを AirDrop、iCloud Drive、またはケーブルでこの iPhone に転送してください。iLoader から書き出したペアリングファイルも使えます。",
    "Come back here, tap “Replace” on the Pairing file card, and pick it.":
        "こちらに戻り、「ペアリングファイル」カードの「置き換え」をタップして、そのファイルを選択してください。",
    "Get idevice_pair": "idevice_pair を入手",
    "Make a remote pairing file": "「Remote pairing」ファイルを作成",
    "On a Mac, Windows PC or Linux box, open idevice_pair, plug this iPhone in, and tap Trust if it asks. Pick it, choose “Remote pairing”, click “Create”, and keep this iPhone unlocked until it's done.":
        "Mac、Windows パソコン、または Linux マシンで idevice_pair を開き、この iPhone を接続して、求められたら「信頼」をタップしてください。この iPhone を選び、「Remote pairing」を選んで「Create」をクリックし、完了するまで iPhone のロックを解除したままにしてください。",
    "The pairing file you imported is a lockdown one. Since iOS 26.4, this iPhone hangs up on those when they come through LocalDevVPN, so it can't connect, and a new one of the same kind won't either.":
        "インポートしたペアリングファイルは lockdown 形式です。iOS 26.4 以降、この iPhone は LocalDevVPN を経由する lockdown 形式のファイルを切断するため、このファイルでは接続できず、同じ形式で作り直しても同じです。",
    "A certificate already exists": "既に証明書が存在します",
    "Apple won't issue a second signing certificate for this Apple ID. Revoking the one it already has lets the install continue — but it can't be undone.":
        "Apple はこの Apple ID に 2 つ目の署名用証明書を発行しません。既存の証明書を失効させればインストールを続行できますが、この操作は取り消せません。",
    "Loading certificates": "証明書を読み込み中",
    "Revoke and retry": "失効させて再試行",
    "Which certificate should be revoked?": "どの証明書を失効させますか？",
    "Apple reports a certificate on this Apple ID, but none came back in the list. It may be a request that's still pending — wait a few minutes and tap Install again.":
        "Apple はこの Apple ID に証明書があると報告していますが、一覧には表示されませんでした。発行リクエストがまだ処理中の可能性があります。数分待ってから、もう一度「インストール」をタップしてください。",
    "Every app already signed with the certificate you pick will stop launching, on every device — including apps installed by AltStore, SideStore, or a computer. This can't be undone. The install retries straight afterwards.":
        "選択した証明書で署名済みのすべてのアプリが、AltStore、SideStore、パソコンでインストールしたものも含め、すべてのデバイスで起動できなくなります。この操作は取り消せません。失効後、インストールは自動的に再試行されます。",
    " (expired)": "（期限切れ）",

    "Couldn't register this device": "このデバイスを登録できませんでした",
    "Your Apple ID has hit its limit of registered devices. Free accounts can only register a handful of devices per year and can't remove old ones until the year resets.":
        "この Apple ID は登録デバイス数の上限に達しています。無料アカウントでは年間に登録できるデバイス数がわずかで、年が切り替わるまで古いデバイスを削除することもできません。",
    "Easiest fix: put a different (or spare) Apple ID in the fields above, then tap Install again.":
        "最も簡単な解決方法は、上の入力欄に別の（もしくは予備の）Apple ID を入力し、もう一度「インストール」をタップすることです。",
    "SideInstaller couldn't add this iPhone to your Apple ID's developer team automatically. Tapping Install again often works — Apple's developer service is sometimes briefly unavailable.":
        "SideInstaller はこの iPhone を Apple ID の Developer チームに自動で追加できませんでした。もう一度「インストール」をタップすると成功することがよくあります。Apple の開発者向けサービスが一時的に利用できないことがあるためです。",
    "If it keeps failing, add the device by hand. Its UDID is:":
        "それでも失敗する場合は、手動でデバイスを追加してください。UDID は次のとおりです：",
    "Paste that into the “Register a Device” form in the Apple Developer portal (this requires a paid Apple Developer account), then tap Install again.":
        "それを Apple Developer サイトの「Register a Device」フォームに貼り付けてください（有料の Apple Developer アカウントが必要です）。その後、もう一度「インストール」をタップしてください。",
    "Open device list": "デバイス一覧を開く",

    "Last step: trust %@": "最後の手順：%@ を信頼",
    "Open Settings › General › VPN & Device Management.":
        "「設定 › 一般 › VPN とデバイス管理」を開いてください。",
    "Tap your Apple ID under “Developer App”, then tap Trust.":
        "「デベロッパ App」の下にある自分の Apple ID をタップし、「信頼」をタップしてください。",
    "Open %@ from your Home Screen — you're done.":
        "ホーム画面から %@ を開けば完了です。",

    "Import the certificate into LiveContainer": "証明書を LiveContainer にインポート",
    "Open LiveContainer from your Home Screen.": "ホーム画面から LiveContainer を開いてください。",
    "Tap the Settings tab.": "「Settings」タブをタップしてください。",
    "Tap “Import Certificate From SideStore”.":
        "「Import Certificate From SideStore」をタップしてください。",
    "Wrong device IP": "デバイス IP が正しくありません",
    "The address in Settings › Advanced › Device IP is one this iPhone already holds, so there's nothing at the other end to connect to.":
        "「設定 › 詳細設定 › デバイス IP」に入力されているアドレスは、この iPhone が既に持っているものです。そのため、接続先が存在しません。",
    "Set it back to 10.7.0.1, the default. In LocalDevVPN that's the value under Settings › Device IP — not the address on its main screen, which is the tunnel's own end.":
        "初期値の 10.7.0.1 に戻してください。LocalDevVPN では、これは「Settings › Device IP」にある値です。メイン画面に表示されているアドレス（トンネル自身の端点）とは異なります。",
    "If you changed LocalDevVPN's addresses, copy its Device IP here — including the /32, if it shows one.":
        "LocalDevVPN のアドレスを変更している場合は、その Device IP をここにコピーしてください。末尾に /32 が付いていれば、そのまま含めて構いません。",
    "iOS refused the connection to %@ on this iPhone, before anything was sent. It does that for this iPhone's own addresses, like the “Connected to” address on LocalDevVPN's main screen. Device IP, in Settings › Advanced, has to be the address under LocalDevVPN's Settings › Device IP: 10.7.0.1 by default. If it already is, turn LocalDevVPN off and on again, then try again.":
        "iOS がこの iPhone 上で %@ への接続を拒否しました（何も送信されていません）。iOS は、LocalDevVPN のメイン画面に「… に接続しました」と表示されるアドレスのような、この iPhone 自身のアドレスへの接続を拒否します。「設定 › 詳細設定 › デバイス IP」は、LocalDevVPN の「Settings › Device IP」にあるアドレス（初期値は 10.7.0.1）でなければなりません。既にそうなっている場合は、LocalDevVPN をオフにしてからオンに戻し、もう一度お試しください。",
    "This iPhone hung up on the connection as soon as it opened. From iOS 26.4 on it does that to lockdown pairing files, like this one, when they come through LocalDevVPN. Pair this iPhone with itself instead: tap “Regenerate” under Tools › Pairing, or tap Install, which pairs it first.":
        "この iPhone は、接続が開いた直後に切断しました。iOS 26.4 以降、LocalDevVPN を経由する lockdown 形式のペアリングファイル（このファイルなど）はこのように切断されます。代わりにこの iPhone を自分自身とペアリングしてください。「ツール › ペアリング」で「再生成」をタップするか、「インストール」をタップすると最初にペアリングが行われます。",
    "This iPhone hung up on the connection as soon as it opened. Since iOS 26.4 it does that to lockdown pairing files, like this one, when they come through LocalDevVPN, so a new one of the same kind won't help. A remote pairing file still works: on a computer, open idevice_pair, choose “Remote pairing”, click “Create”, then “Save to file…”, and import the file under “Pairing file”.":
        "この iPhone は、接続が開いた直後に切断しました。iOS 26.4 以降、LocalDevVPN を経由する lockdown 形式のペアリングファイル（このファイルなど）はこのように切断されるため、同じ形式のファイルを作り直しても解決しません。「Remote pairing」形式のペアリングファイルなら今でも使えます。パソコンで idevice_pair を開き、「Remote pairing」を選んで「Create」、続けて「Save to file…」をクリックし、そのファイルを「ペアリングファイル」からインポートしてください。",
    "This iPhone hung up on the connection: from iOS 26.4 on, it does that to lockdown pairing files like this one when they come through LocalDevVPN. See the steps above.":
        "この iPhone が接続を切断しました。iOS 26.4 以降、LocalDevVPN を経由する lockdown 形式のペアリングファイル（このファイルなど）はこのように切断されます。上記の手順をご覧ください。",

    // MARK: - Side by Side tool

    // The tool's name is left in English everywhere, as SideStore's is.
    "Pairing this iPhone needs it: SideInstaller advertises itself on the local network for Settings to find.":
        "この iPhone のペアリングには Wi-Fi が必要です。SideInstaller は「設定」アプリから見つけてもらうために、ローカルネットワーク上で自身をアドバタイズします。",
    "Side by Side": "Side by Side",
    "Set up someone else's iPhone": "他の人の iPhone をセットアップ",
    "Same Wi-Fi network": "同じ Wi-Fi ネットワーク",
    "The iPhone that paired was this one. Pair from their iPhone's Settings instead. To install on this iPhone, use the Install tab.":
        "ペアリングしたのはこの iPhone でした。相手の iPhone の「設定」からペアリングしてください。この iPhone にインストールするには「インストール」タブを使用してください。",
    "Wi-Fi is off. Both iPhones have to be on the same Wi-Fi network for this to work.":
        "Wi-Fi がオフになっています。この機能を使うには、両方の iPhone が同じ Wi-Fi ネットワークに接続されている必要があります。",
    "Pair with their iPhone": "相手の iPhone とペアリング",
    "No pair record for their iPhone.": "相手の iPhone のペアリングレコードがありません。",
    "The link to their iPhone dropped. Start again.": "相手の iPhone との接続が切断されました。最初からやり直してください。",
    "Apple ID to sign with": "署名に使用する Apple ID",
    "Enter the Apple ID to sign with, and its password.": "署名に使用する Apple ID とそのパスワードを入力してください。",
    "Clear their details": "入力した情報を消去",
    "This iPhone is still paired with theirs. Clearing forgets it.":
        "この iPhone はまだ相手の iPhone とペアリングされています。消去するとこのペアリングも削除されます。",
    "Couldn't download the latest SideInstaller release: %@": "SideInstaller の最新リリースをダウンロードできませんでした：%@",
    "The release download wasn't an IPA. GitHub may be returning an error page, so try again in a minute.":
        "ダウンロードされたファイルが IPA ではありませんでした。GitHub がエラーページを返している可能性があります。しばらくしてからもう一度お試しください。",
    "No SideInstaller IPA downloaded.": "SideInstaller の IPA がダウンロードされていません。",
    "Start the install": "インストールを開始",
    "Install on their iPhone": "相手の iPhone にインストール",
    "%d%% downloaded": "%d%% ダウンロード済み",
    "%@ downloaded": "%@ ダウンロード済み",
    "%d%% uploaded": "%d%% アップロード済み",
    "Apple wouldn't register their iPhone with this Apple ID's developer team, so it won't issue a provisioning profile. %@":
        "Apple がこの Apple ID の開発者チームに相手の iPhone を登録できなかったため、プロビジョニングプロファイルが発行されません。%@",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). One has to be revoked first. Use the Certificates tool if this is the Apple ID saved in Settings › Account, or developer.apple.com signed in as it otherwise.":
        "Apple がこの Apple ID の署名証明書を発行しません。すでに証明書が存在すると報告されています（エラー 7460）。まず既存の証明書を失効させる必要があります。「設定」>「アカウント」に保存されている Apple ID の場合は「証明書」ツールで、それ以外の場合は developer.apple.com にその Apple ID でサインインして失効させてください。",
    "Waiting for them to pair in Settings…":
        "相手が「設定」でペアリングするのを待っています…",
    "Waiting for them to enter the code…":
        "相手がコードを入力するのを待っています…",
    "Pair their iPhone in Settings":
        "「設定」で相手の iPhone をペアリング",
    "Their iPhone won't ask by itself. Pairing starts from its Settings.":
        "相手の iPhone には何も表示されません。ペアリングはその iPhone の「設定」から始めます。",
    "On their iPhone, open Settings › Privacy & Security › Developer Mode.":
        "相手の iPhone で「設定 › プライバシーとセキュリティ › デベロッパモード」を開いてください。",
    "Tap “Pair with %@”.":
        "「%@ とペアリング」をタップしてください。",
    "Enter their iPhone’s passcode if it asks for it.":
        "パスコードの入力を求められた場合は、相手の iPhone のパスコードを入力してください。",
    "Type the code that appears here into the prompt on their iPhone.":
        "ここに表示されるコードを、相手の iPhone のダイアログに入力してください。",
    "Type this into the prompt on their iPhone.":
        "この番号を相手の iPhone のダイアログに入力してください。",
    "SideInstaller is already waiting for an iPhone to pair with it, from the Install tab, the Pairing page, or an earlier attempt here. Finish that pairing, or close and reopen SideInstaller, then try again.":
        "SideInstaller はすでに iPhone とのペアリングを待っています（「インストール」タブ、「ペアリング」画面、またはここでの前回の試行によるもの）。そのペアリングを完了するか、SideInstaller を閉じて開き直してから、もう一度お試しください。",
    "Pairing with their iPhone didn't finish: %@":
        "相手の iPhone とのペアリングが完了しませんでした：%@",
    "Their iPhone at %@ refused the connection. It only accepts one while Developer Mode is on, and iOS asks to confirm Developer Mode again after every restart: on their iPhone, turn it on under Settings › Privacy & Security › Developer Mode, then try again.":
        "%@ の相手の iPhone が接続を拒否しました。デベロッパモードが有効なときだけ接続を受け付け、再起動のたびに iOS が確認を求めます。相手の iPhone で「設定 › プライバシーとセキュリティ › デベロッパモード」を有効にしてから、もう一度お試しください。",
    "Couldn't reach their iPhone at %@. Check that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "%@ の相手の iPhone に接続できませんでした。両方の iPhone が同じ Wi-Fi ネットワークに接続されていること、この iPhone の「設定」で SideInstaller のローカルネットワークがオンになっていることを確認してください。ゲストネットワークや公共のネットワークでは、デバイス同士の通信が遮断されることがよくあります。",
    "On their iPhone: Settings › General › VPN & Device Management.":
        "相手の iPhone で「設定」>「一般」>「VPN とデバイス管理」を開きます。",
    "Tap the Apple ID under “Developer App”, then tap Trust.":
        "「デベロッパ App」の下にある Apple ID をタップし、「信頼」をタップします。",

    // MARK: - About

    "About": "このアプリについて",
    "Version %@ (%@)": "バージョン %@（%@）",
    "SideInstaller installs SideStore and LiveContainer straight onto your iPhone, with no PC involved.":
        "SideInstaller は、パソコンを使わずに SideStore と LiveContainer を iPhone に直接インストールします。",
    "Checking for updates…": "アップデートを確認中…",
    "Checking for updates… Tap again to cancel.": "アップデートを確認中…もう一度タップするとキャンセルします。",
    "Still connecting to GitHub… Tap again to cancel.": "GitHub に接続中…もう一度タップするとキャンセルします。",
    "You're up to date.": "最新バージョンです。",
    "Couldn't check for updates. Check your connection and try again.":
        "アップデートを確認できませんでした。接続を確認して、もう一度お試しください。",

    "Links": "リンク",
    "Source code": "ソースコード",
    "Support the project": "プロジェクトを支援",
    "Crypto": "暗号資産",
    "Donation wallets for Bitcoin, Ethereum and Solana.":
        "Bitcoin・Ethereum・Solana の寄付用ウォレット。",
    "Crypto donations": "暗号資産での寄付",
    "Donations are entirely optional. They don't buy anything, unlock any feature or get you anything in return; they're just a way to say thanks if SideInstaller has helped you.":
        "寄付は完全に任意です。何かを購入したり、機能が解放されたり、見返りがあったりするものではありません。SideInstaller が役に立ったときに感謝を伝えるための手段です。",
    "Coin": "通貨",
    "Network: %@": "ネットワーク：%@",
    "QR code for the %@ address": "%@ アドレスの QR コード",
    "Copied": "コピーしました",
    "Send each coin only on the network shown. Crypto sent on another network can't be recovered.":
        "各通貨は表示されたネットワークでのみ送金してください。別のネットワークで送金した暗号資産は取り戻せません。",

    "Special thanks": "特別な感謝",
    "For idevice, the library SideInstaller talks to your iPhone through. None of this exists without it.":
        "idevice に感謝します。SideInstaller はこのライブラリを通じて iPhone と通信しています。これがなければ何も成り立ちません。",
    "For the support, and for spotting the bugs that got fixed because of it.":
        "これまでのご支援と、そのおかげで発見・修正できたバグに感謝します。",
    "For the Japanese translation.": "日本語への翻訳に感謝します。",
    "For the Korean translation.": "韓国語への翻訳に感謝します。",
    "For the Turkish translation.": "トルコ語への翻訳に感謝します。",

    "Built with": "使用しているオープンソース",
    "The open source work this app is built on:": "このアプリの基盤となっているオープンソースの成果：",
    "Pairing, the tunnel and the install itself. By jkcoxson, MIT.":
        "ペアリング、トンネル、インストール本体。jkcoxson 開発、MIT ライセンス。",
    "Apple ID sign in, certificates and signing on the device. By nab138, MIT.":
        "Apple ID サインイン、証明書、デバイス上での署名。nab138 開発、MIT ライセンス。",
    "The code signer isideload uses for each app. By Dadoum, LGPL-2.1.":
        "isideload が各アプリの署名に使うコード署名ツール。Dadoum 開発、LGPL-2.1 ライセンス。",
    "The sideloading app this installs for you.":
        "このアプリがインストールするサイドロード用アプリです。",
    "Runs sideloaded apps without spending an app slot on each one.":
        "アプリごとにスロットを消費することなく、サイドロードしたアプリを実行します。",
    "The developer disk image location spoofing mounts. Mirrored by doronz88.":
        "位置情報の偽装に使用する Developer Disk Image をマウントします。doronz88 によりミラーされています。",

    "Terms": "利用規約",

    // MARK: - Madeira

    "%@ needs iOS %d or later. This iPhone runs iOS %@.": "%@ には iOS %d 以降が必要です。この iPhone は iOS %@ です。",
    "%@ needs iOS %@ or later. This iPhone runs iOS %@.": "%@ には iOS %@ 以降が必要です。この iPhone は iOS %@ です。",
    "Minimum iOS": "最小 iOS",
    "SHA-256": "SHA-256",
    "Show all": "すべて表示",
    "Open Madeira from your Home Screen.": "ホーム画面から Madeira を開いてください。",
    "In its setup, under “Set up JIT”, pick “In-app with pairing file”: SideInstaller already put the file there, so tap “Continue”.":
        "初期設定の「Set up JIT」で「In-app with pairing file」を選んでください。ファイルは SideInstaller がすでに入れてあるので、「Continue」をタップします。",
    "In its setup, under “Set up JIT”, pick how this iPhone gets JIT.":
        "初期設定の「Set up JIT」で、この iPhone で JIT を使う方法を選んでください。",
    "Madeira renews its own signing from now on, when it's open and LocalDevVPN is connected. SideInstaller gave it a sign-in for that: a token for Apple's developer service, not your password. Madeira can forget it under Settings › Signing.":
        "今後は、Madeira を開いていて LocalDevVPN が接続されているときに、Madeira が自分で署名を更新します。そのために SideInstaller がサインイン情報を渡しました。Apple の開発者サービス用のトークンで、パスワードではありません。Madeira の Settings › Signing で削除できます。",
    "Its signing lasts 7 days. Before they run out, refresh it here under Tools › Sideloaded apps.":
        "署名の有効期間は7日間です。期限が切れる前に、このアプリの「ツール › サイドロード済みアプリ」で更新してください。",
    "This pairing file has no RPPairing record, the only kind %@ reads.":
        "このペアリングファイルには、%@ が読み取れる唯一の形式である RPPairing レコードがありません。",
    "Runs Windows PC games on your iPhone. By Will Faust, GPL-3.0.":
        "Windows 向け PC ゲームを iPhone で動かします。Will Faust 開発、GPL-3.0 ライセンス。",

    // MARK: - App ID cost

    "App IDs for this app": "このアプリの App ID",
    "Cost": "使用数",
    "Left now": "現在の残り",
    "Left after": "インストール後",
    "New App IDs": "新しい App ID",
    "This Apple ID doesn't have enough App IDs left: this app needs %d, and %d are left. Each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "この Apple ID には App ID が足りません。このアプリには %d 個必要ですが、残りは %d 個です。それぞれ 7 日間カウントされるので、期限切れを待つか、別の Apple ID でサインインしてください。",
    "The next one frees up on %@.": "次の 1 個は %@ に空きます。",
    "Your Apple ID already has every App ID this app needs, so installing it uses none.":
        "このアプリに必要な App ID はすべて Apple ID に登録済みなので、インストールしても消費しません。",
    "Signing registers one App ID for the app, and its extensions share it. It counts for 7 days.":
        "署名すると、アプリに App ID が 1 個登録され、拡張機能もそれを共有します。7 日間カウントされます。",
    "This Apple ID can register %d a week.": "この Apple ID で登録できるのは週に %d 個までです。",

    // MARK: - Links (sideinstaller://install, sideinstaller://pairingFile)

    "Install from a link?": "リンクからインストールしますか？",
    "Download and install": "ダウンロードしてインストール",
    "SideInstaller will download this .ipa, then sign it with your Apple ID and install it. Only go ahead if you trust where the link came from.":
        "SideInstaller はこの .ipa をダウンロードし、あなたの Apple ID で署名してインストールします。リンクの出どころを信頼できる場合のみ続けてください。",
    "It replaces %@, the custom .ipa you have now.": "現在のカスタム .ipa（%@）は置き換えられます。",
    "Use SideStore's pairing file?": "SideStore のペアリングファイルを使いますか？",
    "Import this pairing file?": "このペアリングファイルをインポートしますか？",
    "Import": "インポート",
    "SideStore sent back the pairing file it has. SideInstaller will connect to this iPhone with it.":
        "SideStore が保持しているペアリングファイルを送り返しました。SideInstaller はこれを使ってこの iPhone に接続します。",
    "A link sent SideInstaller a pairing file. Only import it if you asked for one: SideInstaller will connect to this iPhone with it.":
        "リンクから SideInstaller にペアリングファイルが送られてきました。自分で要求した場合のみインポートしてください。SideInstaller はこれを使ってこの iPhone に接続します。",
    "It replaces %@.": "%@ は置き換えられます。",
    "It replaces the pairing file in use now.": "現在使用中のペアリングファイルは置き換えられます。",
    "Get it from SideStore": "SideStore から取得",
    "SideStore opens and sends back the pairing file it has.": "SideStore が開き、保持しているペアリングファイルを送り返します。",
    "SideStore isn't installed on this iPhone, so there's no pairing file to get from it.":
        "この iPhone には SideStore がインストールされていないため、ペアリングファイルを取得できません。",
    "SideInstaller takes the pairing file LiveContainer's built-in SideStore has.":
        "LiveContainer 内蔵の SideStore が保持しているペアリングファイルを、SideInstaller が読み込みます。",
    "This is the pairing file LiveContainer's built-in SideStore has. SideInstaller will connect to this iPhone with it.":
        "これは LiveContainer 内蔵の SideStore が保持しているペアリングファイルです。SideInstaller はこれを使ってこの iPhone に接続します。",
    "In LiveContainer's Multitask Mode, SideInstaller can't open the built-in SideStore's files. Open SideInstaller in LiveContainer without Multitask Mode, then try again, or tap “Import pairing file” and pick the file your computer made.":
        "LiveContainer のマルチタスクモードでは、SideInstaller は内蔵の SideStore のファイルを開けません。マルチタスクモードを使わずに LiveContainer で SideInstaller を開いてからもう一度試すか、「ペアリングファイルをインポート」をタップしてパソコンで作成したファイルを選択してください。",
    "Inside LiveContainer, SideStore can't send its pairing file back to SideInstaller, and LiveContainer's built-in SideStore has none that SideInstaller can use. Tap “Import pairing file” and pick the file your computer made, or import one into SideStore first, then try again here.":
        "LiveContainer の中では、SideStore はペアリングファイルを SideInstaller に送り返せません。また、LiveContainer 内蔵の SideStore には SideInstaller が使えるペアリングファイルがありません。「ペアリングファイルをインポート」をタップしてパソコンで作成したファイルを選択するか、先に SideStore にペアリングファイルをインポートしてから、ここでもう一度試してください。",
    "That install link has no .ipa in it. It needs ?url= followed by the https:// address the .ipa downloads from.":
        "このインストールリンクには .ipa が含まれていません。?url= の後に .ipa のダウンロード元の https:// アドレスが必要です。",
    "That link was meant to carry a pairing file, but what it holds can't be read.":
        "このリンクにはペアリングファイルが含まれているはずですが、内容を読み取れません。",
    "That link carries a file, but it isn't a pairing file.": "このリンクにはファイルが含まれていますが、ペアリングファイルではありません。",

    // MARK: - Report a problem

    "Report a problem": "問題を報告",
    "Report this problem": "この問題を報告",
    "Opens a GitHub issue with this app's details, its log and crash logs.":
        "アプリの情報、ログ、クラッシュログを添えて GitHub に Issue を作成します。",
    "What happened?": "何が起きましたか？",
    "What were you doing, and what went wrong?": "何をしていて、何がうまくいきませんでしたか？",
    "Say what you tapped, what you expected and what happened instead. English is best, but any language is fine.":
        "何をタップしたか、何が起きると思ったか、実際に何が起きたかを書いてください。英語が望ましいですが、どの言語でも構いません。",
    "Included": "含まれる内容",
    "Device": "デバイス",
    "App": "アプリ",
    "Stopped at": "停止したステップ",
    "not connected": "未接続",
    "none": "なし",
    "made on this iPhone": "この iPhone で作成",
    "Runs inside LiveContainer": "LiveContainer 内で実行",
    "on": "オン",
    "off": "オフ",
    "unknown": "不明",
    "yes": "はい",
    "no": "いいえ",
    "latest": "最新",
    "custom server": "カスタムサーバー",
    "Auto, starts with %@": "自動、%@ から開始",
    "Error": "エラー",
    "Activity log": "アクティビティログ",
    "%d lines": "%d 行",
    "Your Apple ID, device name, serial numbers and keys are taken out of the log first.":
        "Apple ID、デバイス名、シリアル番号、キーは先にログから取り除かれます。",
    "Crash logs": "クラッシュログ",
    "Looking for crash logs …": "クラッシュログを探しています …",
    "Look for crash logs on this iPhone": "この iPhone のクラッシュログを探す",
    "Look again": "もう一度探す",
    "No crash logs from SideStore, LiveContainer or Madeira in the last %d days.":
        "過去 %d 日間に SideStore、LiveContainer、Madeira のクラッシュログはありません。",
    "iOS hands SideInstaller its own crashes the next time it opens. Crash logs from SideStore, LiveContainer and Madeira are read from this iPhone through LocalDevVPN.":
        "SideInstaller 自身のクラッシュは、次に開いたときに iOS から渡されます。SideStore、LiveContainer、Madeira のクラッシュログは LocalDevVPN 経由でこの iPhone から読み取ります。",
    "Open a GitHub issue": "GitHub で Issue を作成",
    "Share": "共有",
    "Share the report": "レポートを共有",
    "Preview the report": "レポートをプレビュー",
    "Report": "レポート",
    "The issue opens filled in. When the log is too long for that, SideInstaller copies it for you to paste at the end of the issue. The whole report is also saved in %@.":
        "Issue は入力済みの状態で開きます。ログが長すぎて入力しきれないときは SideInstaller がログをコピーするので、Issue の末尾に貼り付けてください。レポート全体は %@ にも保存されます。",
    "Files › On My iPhone": "「ファイル」›「この iPhone 内」",
    "Copy the full log": "ログ全体をコピー",
    "Paste the log into the issue": "ログを Issue に貼り付けてください",
    "Open GitHub": "GitHub を開く",
    "The full log is too long to fill in, so SideInstaller copied it. On GitHub, tap the end of the text, choose Paste, then submit the issue.":
        "ログ全体が長すぎて自動で入力できないため、SideInstaller がコピーしました。GitHub でテキストの末尾をタップし、「ペースト」を選んでから Issue を送信してください。",
    "Describe the problem above first.": "先に上で問題を説明してください。",
    "Couldn't save the report: %@": "レポートを保存できませんでした：%@",

    // MARK: - Official download check

    "Did you download SideInstaller from sideinstaller.net?":
        "SideInstaller を sideinstaller.net からダウンロードしましたか？",
    "SideInstaller is open source, so anyone can publish a modified copy that steals the Apple ID typed into it. Only sideinstaller.net is official.":
        "SideInstaller はオープンソースのため、入力された Apple ID を盗むように改変したコピーを誰でも公開できます。公式は sideinstaller.net だけです。",
    "Yes, from sideinstaller.net":
        "はい、sideinstaller.net から",
    "No, or I'm not sure":
        "いいえ、またはわからない",
    "Don't sign in with this copy":
        "このコピーではサインインしないでください",
    "Copies from anywhere other than sideinstaller.net are unofficial and may have been changed to steal your Apple ID. Delete this one and install SideInstaller from sideinstaller.net, then sign in there.":
        "sideinstaller.net 以外から入手したコピーは非公式で、Apple ID を盗むように改変されている可能性があります。このコピーを削除し、sideinstaller.net から SideInstaller をインストールしてからサインインしてください。",
    "Open sideinstaller.net":
        "sideinstaller.net を開く",
    "Back":
        "戻る",
    "I understand the risks":
        "リスクを理解しました",
    "Use an unofficial copy?":
        "非公式のコピーを使用しますか？",
    "If this copy was changed, it can send your Apple ID and password to someone else. Continue only if you trust where it came from.":
        "このコピーが改変されている場合、Apple ID とパスワードが第三者に送信される可能性があります。入手元を信頼できる場合のみ続行してください。",

    // MARK: - Side by Side: their address, and the pairing file SideInstaller gets

    "Couldn't reach their iPhone at %@. Check the address (Settings › Wi-Fi › ⓘ on their iPhone), that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "%@ の相手の iPhone に接続できませんでした。アドレス（相手の iPhone の「設定」>「Wi-Fi」> ⓘ）、両方の iPhone が同じ Wi-Fi ネットワークに接続されていること、この iPhone の「設定」で SideInstaller のローカルネットワークがオンになっていることを確認してください。ゲストネットワークや公共のネットワークでは、デバイス同士の通信が遮断されることがよくあります。",
    "Their iPhone": "相手の iPhone",
    "They tapped “Don't Trust” on their iPhone. Start again, and have them tap Trust.":
        "相手が iPhone で「信頼しない」をタップしました。最初からやり直し、「信頼」をタップしてもらってください。",
    "Pairs from its Settings": "相手の「設定」からペアリング",
    "Waiting for them to tap Trust…": "相手が「信頼」をタップするのを待っています…",
    "Tap Trust on their iPhone": "相手の iPhone で「信頼」をタップ",
    "On their iPhone: Settings › Wi-Fi › ⓘ next to the network, then “IP Address”.":
        "相手の iPhone で「設定」>「Wi-Fi」>ネットワーク横の ⓘ >「IP アドレス」の順に開きます。",
    "Unlock their iPhone, then tap Trust in the prompt that comes up.":
        "相手の iPhone のロックを解除し、表示される確認で「信頼」をタップしてください。",
    "This iPhone is %@, so theirs will look similar.": "この iPhone は %@ です。相手のアドレスもこれに近い形になります。",
    "“%@” isn't an IPv4 address. It should look like 192.168.1.42.":
        "「%@」は IPv4 アドレスではありません。192.168.1.42 のような形式で入力してください。",
    "Do you have the device's IP?": "相手のデバイスの IP アドレスはわかりますか？",
    "Optional": "任意",
    "SideInstaller asks their iPhone to pair directly. Needed below iOS 27.":
        "SideInstaller が相手の iPhone に直接ペアリングを求めます。iOS 27 より前では必要です。",
    "Their iPhone pairs from its own Settings, which needs iOS 27.":
        "相手の iPhone が自分の「設定」からペアリングします。iOS 27 が必要です。",
    "IP address": "IP アドレス",
    "Their iPhone runs iOS %@. From iOS 26.4 on, SideInstaller can't use the pairing their iPhone gives over Wi-Fi, so it needs a pairing file made on a computer.":
        "相手の iPhone は iOS %@ です。iOS 26.4 以降では、相手の iPhone が Wi-Fi 経由で渡すペアリングを SideInstaller は使えないため、コンピュータで作ったペアリングファイルが必要です。",
    "Get LocalDevVPN from the App Store and connect it: SideInstaller works through it.":
        "App Store から LocalDevVPN を入手して接続します。SideInstaller はそれを通じて動作します。",
    "Open SideInstaller. Its pairing file is already in place.": "SideInstaller を開きます。ペアリングファイルはすでに入っています。",
    "Open SideInstaller and import a pairing file made on a computer.":
        "SideInstaller を開き、コンピュータで作ったペアリングファイルを読み込みます。",
    "%@ is an address this iPhone already holds. Side by Side installs onto someone else's iPhone, so use theirs. To install on this one, use the Install tab.":
        "%@ はこの iPhone 自身のアドレスです。Side by Side は他の人の iPhone にインストールするための機能なので、相手のアドレスを入力してください。この iPhone にインストールするには「インストール」タブを使用してください。",
    "Their iPhone runs iOS %@. From iOS 26.4 on, %@ can't use the pairing their iPhone gives over Wi-Fi. iOS 27 pairs from its own Settings instead, which works: update their iPhone, then try again and answer No when asked for its IP.":
        "相手の iPhone は iOS %@ です。iOS 26.4 以降では、相手の iPhone が Wi-Fi 経由で渡すペアリングを %@ は使えません。iOS 27 なら自分の「設定」からペアリングするので動作します。相手の iPhone をアップデートしてからもう一度お試しください。IP を聞かれたら「いいえ」を選びます。",

    // MARK: - AltStore

    "couldn't reach %@: %@":
        "%@ に接続できませんでした：%@",
    "%@ answered HTTP %d":
        "%@ が HTTP %d を返しました",
    "%@'s list of apps couldn't be read (%@). Something on this network may have replaced it.":
        "%@ のアプリ一覧を読み取れませんでした（%@）。このネットワーク上の何かが内容を置き換えている可能性があります。",
    "the %@ that arrived isn't the file %@ lists, so it isn't installed. Try again later.":
        "届いた %@ は %@ に記載されたファイルではないため、インストールしません。しばらくしてからもう一度お試しください。",
    "%@ lists no version of %@ that runs on iOS %@.":
        "%@ には、%@ の iOS %@ 対応バージョンがありません。",
    "Open AltStore from your Home Screen and sign in with your Apple ID.":
        "ホーム画面から AltStore を開き、お使いの Apple ID でサインインします。",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings. Its pairing file is already in place, so the setup skips pairing.":
        "パソコンなしでアプリをインストール・更新するには、AltStore の設定で「Set up Remote AltServer」をタップします。ペアリングファイルはすでに入っているので、設定ではペアリングが省かれます。",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings and follow its steps.":
        "パソコンなしでアプリをインストール・更新するには、AltStore の設定で「Set up Remote AltServer」をタップし、表示される手順に従ってください。",
    "Open AltStore and sign in with the same Apple ID.":
        "AltStore を開き、同じ Apple ID でサインインします。",

    // MARK: - LAN transfer (browser page)

    "File not found": "ファイルが見つかりません",
    "Invalid path": "パスが正しくありません",
    "Couldn't parse the upload": "アップロードを解析できませんでした",
    "No such page": "そのページはありません",
    "Download": "ダウンロード",
    "Download complete": "ダウンロード完了",
    "%@ downloaded. You can install it from the Downloads page.": "%@ をダウンロードしました。ダウンロードページからインストールできます。",
    "Delete this file?": "このファイルを削除しますか？",
    "This directory is empty": "（ディレクトリは空です）",
    "SideInstaller LAN Transfer": "SideInstaller ローカル転送",
    "SideInstaller File Transfer": "SideInstaller ファイル転送",
    "Upload": "アップロード",
    "File": "ファイル",
    "Size": "サイズ",
    "Add": "追加",
    "Add Source": "ソースを追加",
    "Anyone on your LAN can access it without a password. Turn it off when done.": "LAN内の誰でもパスワードなしでアクセスできます。使い終わったらオフにしてください。",
    "Appearance": "外観",
    "Apple ID sign-in failed on %@. Last error: %@": "%@ で Apple ID へのサインインに失敗しました。最後のエラー：%@",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). Revoke it under Tools › Certificates, then refresh again.": "Apple はこの Apple ID に署名証明書を発行しません。既に存在すると報告されています（エラー 7460）。ツール › 証明書で取り消してから、再度更新してください。",
    "Auto Refresh": "自動更新",
    "Built-in tunnel interface": "内蔵トンネルのインターフェイス",
    "Built-in tunnel: interface 10.7.1.1/32 and peer 10.7.0.1/32 by default. Address changes take effect the next time the tunnel connects.": "内蔵トンネル：既定ではインターフェイス 10.7.1.1/32、ピア 10.7.0.1/32。アドレスの変更は次回トンネル接続時に反映されます。",
    "Certificate password:": "証明書のパスワード：",
    "Couldn't reach the device at %@:%d at all. The loopback VPN is most likely off, or Device IP isn't the address it carries: in LocalDevVPN that's the one under Settings › Device IP (10.7.0.1 by default), not the “Connected to” address on its main screen. First check that the phone and the computer are on the same Wi-Fi (the local tunnel needs a local network).": "%@:%d のデバイスにまったく到達できませんでした。ループバック VPN がオフになっているか、デバイス IP がそのアドレスではない可能性が高いです。LocalDevVPN では、メイン画面の「接続先」アドレスではなく、設定 › デバイス IP のアドレス（既定では 10.7.0.1）です。まず電話とコンピュータが同じ Wi-Fi にあるか確認してください（ローカルトンネルにはローカルネットワークが必要です）。",
    "Dark": "ダーク",
    "Every app and app extension SideInstaller signs needs an App ID. A free Apple ID can register 10 a week, and each one counts for 7 days.": "SideInstaller が署名するすべてのアプリと App 拡張機能には App ID が必要です。無料の Apple ID は週に 10 個まで登録でき、それぞれ 7 日間有効です。",
    "Export certificate (p12)": "証明書を書き出す（p12）",
    "Follow System": "システムに従う",
    "Import failed": "インポートに失敗しました",
    "Light": "ライト",
    "Loading…": "読み込み中…",
    "Location is not set to “Always”, so only silent audio is keeping the app alive — renewal from the lock screen may be suspended. Set Location to “Always” in Settings.": "位置情報が「常に」に設定されていないため、無音オーディオだけがアプリを生かしています。ロック画面からの更新が中断される場合があります。設定で位置情報を「常に」にしてください。",
    "No IPA imported.": "IPA がインポートされていません。",
    "No sources yet. Tap + to add one.": "ソースがまだありません。+ をタップして追加してください。",
    "Refresh apps automatically in background": "バックグラウンドでアプリを自動更新",
    "SideInstaller stays alive in the background (silent audio + location) and checks every 30 minutes. Apps whose signing expires within 3 days are re-signed automatically. Location access must be set to “Always” and the tunnel must stay connected (the built-in tunnel is enough). The system also wakes the app in the background from time to time to run a check — don't swipe it away from the app switcher.": "SideInstaller はバックグラウンドで動作し続け（無音オーディオ＋位置情報）、30 分ごとにチェックします。署名の有効期限が 3 日以内のアプリは自動的に再署名されます。位置情報へのアクセスは「常に」に設定し、トンネルを接続したままにしてください（内蔵トンネルで十分です）。システムは時々アプリをバックグラウンドで起こしてチェックを実行します。App スイッチャーから閉じないでください。",
    "Skipped: not signed by the team you're signed in as, so a certificate-signed app is never re-signed here.": "スキップ：サインイン中のチームによって署名されていないため、証明書で署名されたアプリはここでは再署名されません。",
    "Source URL": "ソース URL",
    "That isn't a usable source link.": "使用できるソースのリンクではありません。",
    "The built-in tunnel couldn't start. See the log for the reason, then try again.": "内蔵トンネルを開始できませんでした。理由はログを確認してから、もう一度お試しください。",
    "Transfer files to Documents over LAN": "LAN 経由で Documents にファイルを転送",
    "Tunnel peer (device IP)": "トンネルピア（デバイス IP）",
    "Tunnel standby": "トンネル待機中",
    "WebDAV failed to start": "WebDAV の起動に失敗しました",
    "WebDAV file service": "WebDAV ファイルサービス",
    "Wi-Fi not connected": "Wi-Fi に接続されていません",
    "导出描述文件": "プロビジョニングプロファイルを書き出す",
    "导出后可在 LiveContainer 里导入同一张证书，不用再找原文件；密码不一起导出，导入时再填一次。": "書き出し後、元のファイルを探さなくても同じ証明書を LiveContainer にインポートできます。パスワードは一緒に書き出されないため、インポート時に再度入力してください。",
    "名字不能以. 开头": "名前は「.」で始めることはできません",
    // SIDE-35 (0.9.124): new keys.
    "Modified edition": "改変版",
    "Archive": "アーカイブ",
    "%@ (extracted)": "%@（展開済み）",
    "Source is too large": "ソースが大きすぎます",
    "Folders can't be deleted": "フォルダは削除できません",
    // SIDE-36 (0.9.125): new keys.
    "Couldn't read this source": "このソースを読み取れませんでした",
    "Listing certificates failed: %@": "証明書の一覧の取得に失敗しました：%@",
    "Revoke failed: %@": "失効に失敗しました：%@",
    "Couldn't parse p12 export result.": "p12 書き出し結果を解析できませんでした。",
    "Export failed: %@": "書き出しに失敗しました：%@",
    "Listing App IDs failed: %@": "App ID の一覧の取得に失敗しました：%@",
    "Enabling entitlements failed: %@": "エンタイトルメントの有効化に失敗しました：%@",
    "Waiting for this install to finish…": "このインストールの終了を待っています…",
    "This file is being installed. Wait until it finishes.": "このファイルはインストール中です。終わるまで待ってください。",
    "The device answered on the RSD port at %@, then the tunnel port it opened was unreachable on that same address — dropped or refused, across %@. The device is there; what's in front of it is forwarding some ports and not others. The tunnel opens on a fresh high port every attempt, so a rule-based proxy that forwards the RSD port alone can never cover it. Use a loopback VPN that blanket-forwards every port on the RSD subnet. Re-pairing won't help — the pairing is fine.": "デバイスは %@ の RSD ポートに応答しましたが、そのデバイスが開いたトンネルポートは同じアドレスで到達できませんでした——破棄または拒否され、%@ すべてで試しました。デバイスはそこにあります。手前にあるものは一部のポートだけを転送し、他は転送していません。トンネルは試行のたびに新しい高位ポートで開くため、RSD ポートだけを転送するルールベースのプロキシでは決してカバーできません。RSD サブネットのすべてのポートを転送するループバック VPN を使ってください。再ペアリングしても無駄です——ペアリング自体は問題ありません。",
    "The tunnel port never answered and never refused on any address (%@) — the connection is being swallowed rather than rejected. That's usually a VPN or firewall dropping traffic on the RSD subnet. Check the VPN is still up, then try again.": "トンネルポートはどのアドレス（%@）でも応答も拒否もありませんでした——接続は拒否されるのではなく、飲み込まれています。通常は VPN またはファイアウォールが RSD サブネットのトラフィックを破棄しています。VPN がまだ接続されていることを確認して、もう一度試してください。",
    "Something accepted the tunnel connection but failed the encrypted handshake on top of it. Either another process holds that port, or this pairing file's key no longer matches the device. Pair again, and if that doesn't take, restart the loopback VPN.": "何かがトンネル接続を受け入れましたが、その上の暗号化ハンドシェイクに失敗しました。別のプロセスがそのポートを占有しているか、このペアリングファイルのキーがデバイスと一致しなくなっています。もう一度ペアリングし、それでもダメならループバック VPN を再起動してください。",
    "The device rejected this pairing file: it's for a different device, or the pairing was revoked (a reset, a restore, or Developer Mode being turned off). Pair with this iPhone again to get a fresh file.": "デバイスはこのペアリングファイルを拒否しました。別のデバイスのものか、ペアリングが取り消されています（リセット、復元、またはデベロッパモードがオフになった）。この iPhone でもう一度ペアリングして、新しいファイルを取得してください。",
    "The tunnel didn't come up, and the failure didn't match any known cause. The raw error is in the log.": "トンネルが確立せず、失敗の原因も既知のものに当てはまりませんでした。元のエラーはログにあります。",
    "Diagnostics: remote pairing advertisement: %@; Developer Mode: %@.": "診断：リモートペアリング広告：%@；デベロッパモード：%@。",
    "No anisette servers are configured.": "anisette サーバーが設定されていません。",
    "Sign-in failed.": "サインインに失敗しました。",
    "This folder can't be renamed or moved.": "このフォルダは名前を変更したり移動したりできません。",
    "This file is being signed. Wait until it finishes.": "このファイルは署名中です。終わるまで待ってください。",
    "This file is being renewed. Wait until it finishes.": "このファイルは更新中です。終わるまで待ってください。",
    "This only clears the list. Installed apps are not affected.": "一覧だけが消去されます。インストール済みの App には影響しません。",
    "empty account config": "アカウント設定が空です",
    "%d files, first %@: %@": "%d 個のファイル、最初は %@：%@",
    "%d 个文件": "%d 個のファイル",
    "%@ isn't listed": "%@ は一覧にありません",
    "the data couldn't be read": "データを読み取れませんでした",
    "Couldn't reach this iPhone. Check the connection and try again.": "この iPhone に接続できません。接続を確認してから、もう一度お試しください。",
    "the connection to this iPhone failed": "この iPhone への接続に失敗しました。",

    // MARK: - SIDE-43+44 (0.9.132)
    "This Apple ID has no development team. Sign in at developer.apple.com once to create one, then try again.": "この Apple ID には開発チームがありません。developer.apple.com に一度サインインしてチームを作成してから、もう一度お試しください。",
    "That certificate belongs to another Apple ID, or it was revoked.": "その証明書は別の Apple ID のものか、失効しています。",
    "That App ID is no longer on this team.": "その App ID はこのチームにありません。",
    "That file isn't a certificate archive (.p12). Check the file and try again.": "そのファイルは証明書アーカイブ（.p12）ではありません。ファイルを確認してからもう一度お試しください。",
    "There's no signing certificate on this Apple ID yet. Install an app first — that's what creates it.": "この Apple ID にはまだ署名証明書がありません。まず App をインストールしてください。インストール時に作成されます。",
    "Check the network connection and try again.": "ネットワーク接続を確認してからもう一度お試しください。",
    "Apple didn't accept the sign-in. Check the Apple ID and password, then try again.": "Apple がサインインを受け付けませんでした。Apple ID とパスワードを確認してからもう一度お試しください。",
    "Sign-ins are being limited right now. Wait a few minutes and try again.": "現在サインインが制限されています。数分待ってからもう一度お試しください。",
    "Apple's service didn't answer. Try again in a bit.": "Apple のサービスが応答しませんでした。しばらくしてからもう一度お試しください。",
    "This iPhone is out of storage space. Free some space and try again.": "この iPhone の空き容量がありません。空き容量を確保してからもう一度お試しください。",
    "A file this step needed is missing. Check the file library and try again.": "この手順に必要なファイルが見つかりません。ファイルライブラリを確認してからもう一度お試しください。",
    "Something went wrong. Check the activity log and try again.": "問題が発生しました。アクティビティログを確認してからもう一度お試しください。",
    "Couldn't read the certificate list.": "証明書リストを読み取れませんでした。",
    "Couldn't read what the import did.": "インポート結果を読み取れませんでした。",
    "Couldn't read the App ID list.": "App ID リストを読み取れませんでした。",
    "Couldn't read Apple's reply.": "Apple からの応答を読み取れませんでした。",
    "瘦身改包解压失败。": "スリム化のための解凍に失敗しました。",
    "瘦身改包压包失败。": "スリム化のための圧縮に失敗しました。",
    "Pairing file for another iPhone": "別の iPhone のペアリングファイル",
    "This pairing file belongs to another iPhone (UDID %@). The iPhone connected now is %@.": "このペアリングファイルは別の iPhone のものです（UDID %@）。現在接続中の iPhone は %@ です。",
    "The route server couldn't plan this route.": "ルートサーバーがこのルートを計画できませんでした。",
    "Their iPhone connected but stopped responding before asking for a code. Try pairing again.": "相手の iPhone は接続されましたが、コードを求める前に応答しなくなりました。もう一度ペアリングしてください。",
    "The pairing code wasn't entered in time. Pair again and enter the code when it appears.": "ペアリングコードが時間内に入力されませんでした。もう一度ペアリングし、コードが表示されたら入力してください。",
    "Their iPhone rejected this pairing file: it's for a different device, or the pairing was revoked (a reset, a restore, or Developer Mode being turned off). Pair with their iPhone again to get a fresh file.":
        "相手の iPhone がこのペアリングファイルを拒否しました。別のデバイスのものか、ペアリングが無効になっています（リセット、復元、またはデベロッパモードがオフになったため）。相手の iPhone ともう一度ペアリングして、新しいファイルを取得してください。",
    "Their iPhone answered, but the tunnel port it opened couldn't be reached — something between the two iPhones is forwarding some ports and not others. Check both iPhones are on the same Wi-Fi network (not a guest network), and that Local Network is on for SideInstaller in this iPhone's Settings. Re-pairing won't help — the pairing is fine.":
        "相手の iPhone は応答しましたが、開いたトンネルのポートに届きませんでした。2 台の iPhone の間にある何かが、一部のポートだけを通しています。両方の iPhone が同じ Wi-Fi ネットワーク（ゲストネットワーク以外）に接続されていること、この iPhone の「設定」で SideInstaller のローカルネットワークがオンになっていることを確認してください。もう一度ペアリングしても意味がありません。ペアリング自体は問題ありません。",
    "Their iPhone never answered the tunnel port and never refused it — the connection is being swallowed rather than rejected. That's usually the Wi-Fi network or a firewall dropping traffic on the way. Check both iPhones are on the same Wi-Fi network, then try again.":
        "相手の iPhone はトンネルのポートに応答も拒否もしませんでした。接続は拒否されるのではなく、途中で消えています。通常、Wi-Fi ネットワークやファイアウォールが途中で通信を捨てています。両方の iPhone が同じ Wi-Fi ネットワークに接続されていることを確認してから、もう一度お試しください。",
    "Something accepted the tunnel connection but the encrypted handshake on top of it failed. Either another process holds that port, or this pairing file's key no longer matches their iPhone. Pair again.":
        "何かがトンネル接続を受け付けましたが、その上の暗号化ハンドシェイクが失敗しました。別のプロセスがそのポートを占有しているか、このペアリングファイルのキーが相手の iPhone と合わなくなっています。もう一度ペアリングしてください。",
    "GitHub answered HTTP %d":
        "GitHub から HTTP %d が返されました",
    "The code was incorrect. Try again.":
        "コードが間違っていました。もう一度お試しください。",
    "A code was already sent and is still valid. Enter it.":
        "コードはすでに送信済みで、まだ有効です。入力してください。",
    "That way isn't available. Choose another way.":
        "その方法は利用できません。別の方法を選んでください。",
    "That didn't work. Try another way.":
        "うまくいきませんでした。別の方法をお試しください。",
    // MARK: - Developer team

    "Free · %@": "無料 · %@",
    "Paid · %@": "有料 · %@",
    "This Apple Account is on %d developer teams. Pick the one that signs.":
        "この Apple アカウントは %d 個の開発者チームに所属しています。署名に使うチームを選んでください。",
    "Which Team?": "どのチーム？",
    "Signed this copy of SideInstaller": "この SideInstaller に署名したチーム",
    "A free team's apps last 7 days; a paid team's last a year.": "無料チームで署名したアプリは7日間、有料チームで署名したアプリは1年間使えます。",
    "An app installed with another team isn't replaced: signing it with this one installs a second copy.":
        "別のチームでインストールしたアプリは置き換えられません。このチームで署名すると、2つ目のコピーがインストールされます。",
    "SideInstaller remembers the pick for this Apple ID. To pick again, open Settings › Account, swipe the Apple ID left and tap Team.":
        "SideInstaller はこの Apple ID で選んだチームを記憶します。選び直すには、「設定 › アカウント」を開いて、その Apple ID を左にスワイプし、「チーム」をタップしてください。",
    "No developer team was picked, so the sign-in stopped.": "開発者チームが選ばれなかったため、サインインを中止しました。",
    "Your Apple Account is on more than one developer team. Open SideInstaller and pick the one that signs.":
        "Apple アカウントが複数の開発者チームに所属しています。SideInstaller を開いて、署名に使うチームを選んでください。",
    "Pick the team again?": "チームを選び直しますか？",
    "Pick Again": "選び直す",
    "The next sign-in with “%@” asks which developer team signs.": "次回「%@」でサインインするときに、署名に使う開発者チームを確認します。",
    // Shortcuts actions (ShortcutsSupport.swift and the *Shortcuts.swift files).
    "%@ can't be refreshed: SideInstaller has no IPA to sign it again from. Refresh it in whatever installed it, or import its .ipa into SideInstaller first.":
        "%@ を更新できません。SideInstaller に署名し直すための IPA がありません。インストール元のアプリで更新するか、先にその .ipa を SideInstaller に読み込んでください。",
    "%@ is installed.":
        "%@ をインストールしました。",
    "Apple is asking you to finish signing in. Continue in SideInstaller to answer it.":
        "Apple がサインインの完了を求めています。SideInstaller で続けて応答してください。",
    "LocalDevVPN is connected.":
        "LocalDevVPN は接続されています。",
    "LocalDevVPN isn't connected. Connect it before this action runs: Shortcuts' Set VPN action can, or turn on “Start LocalDevVPN when needed” in SideInstaller's Settings.":
        "LocalDevVPN が接続されていません。このアクションの実行前に接続してください。ショートカットの VPN アクションで接続できます。または、SideInstaller の設定で「必要なときに LocalDevVPN を開始」をオンにしてください。",
    "LocalDevVPN isn't connected. Continue in SideInstaller to connect it.":
        "LocalDevVPN が接続されていません。接続するには SideInstaller で続けてください。",
    "No route is playing.":
        "再生中のルートはありません。",
    "Open SideInstaller and accept its terms first.":
        "先に SideInstaller を開いて、利用規約に同意してください。",
    "Pick where the route starts, or set a location first.":
        "ルートの出発地点を選ぶか、先に位置情報を設定してください。",
    "Route started: %@, about %@.":
        "ルートを開始しました: %@、約 %@。",
    "That place has no coordinates. Pick it on the map, or type its address.":
        "その場所には座標がありません。地図で選ぶか、住所を入力してください。",
    "The install didn't start. Open SideInstaller to see why.":
        "インストールが開始されませんでした。SideInstaller を開いて理由を確認してください。",

    // MARK: - Sources

    "Suggested":
        "おすすめ",

    "Paste the link of a SideStore or AltStore source, or of a .json source file. Its apps, their updates and release notes show here.":
        "SideStore または AltStore のソース、または .json ソースファイルのリンクを貼り付けてください。アプリ、アップデート、リリースノートがここに表示されます。",
    "Add a source":
        "ソースを追加",
    "Updates":
        "アップデート",
    "Update":
        "アップデート",
    "Your sources":
        "追加したソース",
    "Check for updates":
        "アップデートを確認",
    "Copy link":
        "リンクをコピー",
    "Source options":
        "ソースのオプション",
    "What's new":
        "新機能",
    "Version history":
        "バージョン履歴",
    "This version has no release notes.":
        "このバージョンにはリリースノートがありません。",
    "%d update":
        "%d 件のアップデート",
    "%d updates":
        "%d 件のアップデート",
    "%d updates · Total size: %@": "%d 件のアップデート · 合計サイズ：%@",
    "%d 个可更新": "%d 件のアップデートあり",
    "全部更新进行中，等它跑完再批量安装。": "すべて更新中です。終わるまで待ってから一括インストールしてください。",
    "全部更新进行中，等它跑完再重装。": "すべて更新中です。終わるまで待ってから再インストールしてください。",
    "全部更新进行中，等它跑完再重试。": "すべて更新中です。終わるまで待ってから再試行してください。",
    "全部更新进行中，等它跑完再续签。": "すべて更新中です。終わるまで待ってから再署名してください。",
    "An update-all batch is running. Wait for it to finish, then try again.":
        "すべて更新中です。終わるまで待ってから再試行してください。",
    "全部更新进行中，等它跑完再更新。": "すべて更新中です。終わるまで待ってから更新してください。",
    "上次刷新失败：%@": "前回の更新に失敗しました：%@",
    "已停止更新：成功 %d 个，剩余 %d 个未更新。": "更新を停止しました：成功 %d 件、未更新 %d 件。",
    "%d source":
        "%d 件のソース",
    "%d sources":
        "%d 件のソース",
    "Update to %@":
        "%@ にアップデート",
    "Update now": "今すぐ更新",
    "Install %@ %@?":
        "%@ %@ をインストールしますか？",
    "Version %@ · from %@":
        "バージョン %@ · %@ から",
    "%@ installed · %@ available":
        "%@ をインストール済み · %@ が利用可能",
    "%@ installed · up to date":
        "%@ をインストール済み · 最新",
    "That source is already added.":
        "そのソースは追加済みです。",
    "The source answered with HTTP %d.":
        "ソースが HTTP %d を返しました。",
    "Couldn't reach the source: %@":
        "ソースに接続できませんでした：%@",
    "That isn't a source link. Paste the whole https:// address of the source.":
        "ソースのリンクではありません。ソースの https:// アドレスを丸ごと貼り付けてください。",
    "That link didn't return a source. It has to be the source's JSON file itself.":
        "そのリンクはソースを返しませんでした。ソースの JSON ファイルそのものを指定してください。",
    "Downloads the IPA from the source, then signs it with your Apple ID and installs it, as a custom .ipa would be.":
        "ソースから IPA をダウンロードし、あなたの Apple ID で署名してインストールします。カスタム .ipa と同じです。",
    "This version is older than the newest one. It's installed over the copy on this iPhone, which may not open data a newer version saved.":
        "このバージョンは最新より古いものです。この iPhone のアプリに上書きでインストールされ、新しいバージョンが保存したデータを開けない場合があります。",
    "This version is older than the one on this iPhone (%@). Installed over it, it may not open data the newer version saved.":
        "このバージョンは、この iPhone にあるもの（%@）より古いものです。上書きでインストールすると、新しいバージョンが保存したデータを開けない場合があります。",

    // MARK: - JIT

    "%@ has the JIT memory it asked for, so SideInstaller let go of it. JIT stays on until it quits.":
        "%@ は要求した JIT メモリを受け取ったため、SideInstaller はデタッチしました。アプリを終了するまで JIT は有効なままです。",
    "%@ of JIT memory prepared": "JIT メモリ %@ を準備済み",
    "%d app can use JIT": "JIT を使えるアプリ %d 個",
    "%d apps can use JIT": "JIT を使えるアプリ %d 個",
    "Attach and detach": "アタッチしてデタッチ",
    "Attaching the debugger": "デバッガをアタッチ中",
    "Auto: %@": "自動: %@",
    "Connecting to this iPhone's debugger": "この iPhone のデバッガに接続中",
    "Couldn't open %@ under the debugger: %@": "%@ をデバッガで開けませんでした: %@",
    "Couldn't reach the debugger on this iPhone: %@": "この iPhone のデバッガに接続できませんでした: %@",
    "Enable JIT": "JIT を有効にする",
    "Continue JIT for %@": "%@ で JIT を続ける",
    "JIT is on for %@ until it quits.": "%@ の JIT は終了するまで有効です。",
    "JIT is on. SideInstaller stays attached while %@ runs: keep SideInstaller in the background, since closing it ends JIT.":
        "JIT は有効です。%@ の実行中は SideInstaller がアタッチしたままになります。SideInstaller を閉じると JIT が終わるため、バックグラウンドに残しておいてください。",
    "JIT needs Developer Mode. Turn it on under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "JIT にはデベロッパモードが必要です。「設定 › プライバシーとセキュリティ › デベロッパモード」でオンにし、再起動後に確認します。",
    "JIT on for %@": "%@ の JIT は有効",
    "Legacy": "レガシー",
    "No app on this iPhone is signed for development, which a debugger needs. Install the app with SideStore or SideInstaller, which sign apps that way, then load the apps again.":
        "この iPhone には開発用に署名されたアプリがありません。デバッガにはそれが必要です。その方法で署名する SideStore か SideInstaller でアプリをインストールしてから、もう一度アプリを読み込んでください。",
    "No apps can use JIT": "JIT を使えるアプリはありません",
    "Opening %@": "%@ を開いています",
    "Quit %@": "%@ を終了",
    "The debugger couldn't attach to %@ (%@). Install it again with SideStore or SideInstaller, which sign apps so a debugger can attach.":
        "デバッガは %@ にアタッチできませんでした（%@）。デバッガがアタッチできるように署名する SideStore か SideInstaller で再インストールしてください。",
    "The debugger lost %@ (%@). Open it with JIT again.": "デバッガが %@ を見失いました（%@）。もう一度 JIT で開いてください。",
    "Universal": "ユニバーサル",

    // MARK: - Batch install, history empty state & clear-downloads failures (0.9.151)

    "安装所选": "選択したものをインストール",
    "正在安装第 %d/%d 个：%@": "%d/%d 個目をインストール中：%@",
    "批量安装完成：%d 个已安装。": "一括インストール完了：%d 個インストール済み。",
    "批量安装完成：成功 %d 个，失败 %d 个。失败：%@": "一括インストール完了：成功 %d 個、失敗 %d 個。失敗：%@",
    "等 %d 个": "他 %d 個",
    "其中 %d 个不是 IPA，已跳过。": "うち %d 個は IPA ではないためスキップしました。",
    "已有安装在进行，先等当前安装完成再批量安装。": "すでにインストールが進行中です。終わるまで待ってから一括インストールしてください。",
    "已有安装在进行，先等当前安装完成再试。": "すでにインストールが進行中です。終わるまで待ってからもう一度お試しください。",
    "正在签名，等它跑完再批量安装。": "署名中です。終わるまで待ってから一括インストールしてください。",
    "Installed apps will be listed here.": "インストールした App はここに表示されます。",
    "以下 %d 个删除失败：%@": "次の %d 個を削除できませんでした：%@",

    // MARK: - F1 source toggle, F2 source export/import & F3 download rename (0.9.152)

    "Enabled": "有効",
    "Names can't be empty, contain /, or start with .": "名前は空にできず、/ を含めたり . で始めたりできません",
    "Export sources": "ソースをエクスポート",
    "Import sources": "ソースをインポート",
    "The clipboard has no source list to import.": "クリップボードにインポートできるソース一覧がありません。",
    "Imported %d, already added %d, failed %d.": "%d 件インポート、%d 件は追加済み、%d 件失敗しました。",

    // MARK: - F3 update-all, F4 batch move & F5 log export (0.9.154)

    "全部更新": "すべて更新",
    "正在更新第 %d/%d 个：%@": "%d/%d 個目を更新中：%@",
    "正在读取已装 App…": "インストール済み App を読み取り中…",
    "全部更新完成：%d 个已更新。": "すべて更新完了：%d 個更新済み。",
    "全部更新完成：成功 %d 个，失败 %d 个。失败：%@": "すべて更新完了：成功 %d 個、失敗 %d 個。失敗：%@",
    "移动": "移動",
    "已移动 %d 个。": "%d 個移動しました。",
    "已移动 %d 个，失败 %d 个。失败：%@": "%d 個移動、%d 個失敗。失敗：%@",
    "导出日志": "ログを書き出す",

    // MARK: - F-C download speed/ETA & F-G Wi-Fi only downloads (0.9.156)

    "%@/s": "%@/s",
    "%@ left": "残り %@",
    "Download over cellular?": "モバイルデータ通信でダウンロードしますか？",
    "Size: %@": "サイズ：%@",
    "Size unknown": "サイズ不明",
    "You're on cellular data. This download will use your mobile data.": "モバイルデータ通信中です。このダウンロードはモバイルデータを使用します。",
    "Wi-Fi only downloads": "Wi-Fiのみでダウンロード",
    "When on, a download over cellular data asks first, so a large IPA doesn't use your mobile data.": "オンにすると、モバイルデータ通信でのダウンロードは最初に確認を求めるため、大きなIPAがモバイルデータを使用することはありません。",
    "Downloads": "ダウンロード",

    // MARK: - F-3 enterprise certificate expiry notice (0.9.157)

    "Enterprise certificate expiring": "企業証明書の有効期限が近づいています",
    "The enterprise certificate expires on %@. Re-import it in time.": "企業証明書は %@ に期限切れとなります。お早めに再インポートしてください。",
    "The enterprise provisioning profile expires on %@. Re-import it in time.": "企業のプロビジョニングプロファイルは %@ に期限切れとなります。お早めに再インポートしてください。",

    // MARK: - 0.9.159: delete after install, downgrade check, dev-cert notice

    "Delete the IPA after installing": "インストール後に IPA を削除",
    "Automatically clean up old versions after installing": "インストール後に古いバージョンを自動的に削除",
    "Deletes the source IPA after a successful install. Files used for renewal are kept.": "インストール成功後に元の IPA を削除します。更新に使うファイルは残ります。",
    "After a successful install, older versions of the same app are deleted automatically. Renewal sources are kept.": "インストールが成功すると、同じアプリの古いバージョンが自動的に削除されます。更新用のソースは保持されます。",
    "Install an older version?": "古いバージョンをインストールしますか？",
    "Installed: %@ · This IPA: %@": "インストール済み: %@ · この IPA: %@",
    "Couldn't read their iPhone's iOS version. Reconnect and try again — installing without it could put an app their iPhone can't run on it.": "相手の iPhone の iOS バージョンを読み取れませんでした。再接続してもう一度お試しください。バージョンが分からないままインストールすると、相手の iPhone で動かないアプリが入るおそれがあります。",
    "Development certificate expiring": "開発用証明書の有効期限が近づいています",
    "The development certificate \"%@\" expires on %@. Renew it in time, or installs will fail.": "開発用証明書「%@」は %@ に期限切れとなります。早めに更新してください。更新しないとインストールが失敗します。",
    "This IPA asks for %@, which a free Apple ID certificate can't provide. Those features will silently stop working after install.": "この IPA は %@ を要求していますが、無料の Apple ID 証明書では提供できません。これらの機能はインストール後に通知なく動作しなくなります。",
    "Before you install": "インストールの前に",
    "Reinstall all": "すべて再インストール",
    "Reinstall all finished: %d succeeded, %d failed, %d skipped.": "すべて再インストール完了：成功 %d 件、失敗 %d 件、スキップ %d 件。",
    "Failed: %@": "失敗：%@",
    "Still getting ready. Try again in a moment.": "準備中です。しばらくしてからもう一度お試しください。",

    // MARK: - 0.9.161: uninstall, clean up old versions, last-checked, partial pairing write

    "Uninstall": "アンインストール",
    "Uninstall %@?": "%@ をアンインストールしますか？",
    "This removes %@ from this iPhone, including its data.": "%@ をこの iPhone から削除します。データも含みます。",
    "SideInstaller can't uninstall itself.": "SideInstaller は自分自身をアンインストールできません。",
    "Clean up old versions": "古いバージョンを整理",
    "Clean up %d old versions?": "%d 件の古いバージョンを整理しますか？",
    "Only the newest version of each app is kept. Deleted files can't be recovered.": "各アプリの最新バージョンのみ残します。削除したファイルは復元できません。",
    "Cleaned up %d old versions.": "%d 件の古いバージョンを整理しました。",
    "Failed to delete %d files: %@": "%d 件のファイルの削除に失敗しました: %@",
    "%d renewal source files were skipped.": "%d 件の更新元ファイルがスキップされました。",
    "Including %d signed IPAs installed via enterprise install.": "うち %d 件の署名済み IPA をエンタープライズインストールでインストールしました。",
    "The source will be removed, along with its cached data and last checked time.": "ソースが削除され、キャッシュデータと最終チェック時刻も一緒に消去されます。",
    "No old versions to clean up.": "整理する古いバージョンはありません。",
    "%d files skipped (in use or needed for renewal).": "%d 件のファイルをスキップしました（使用中または更新に必要）。",
    "%d files couldn't be deleted: %@": "%d 件のファイルを削除できませんでした：%@",
    "上次巡检：%@": "前回の巡回：%@",
    "Checked just now": "たった今確認",
    "Checked %d minutes ago": "%d 分前に確認",
    "Checked %d hours ago": "%d 時間前に確認",
    "Checked %d days ago": "%d 日前に確認",
    "Pairing file installed into %@, but couldn't be written into %@.": "ペアリングファイルを %@ にインストールしましたが、%@ には書き込めませんでした。",

    // 0.9.164
    "Loop route": "ルートを繰り返し再生",
    "Newer than installed %@": "インストール済み %@ より新しい",
    "Older than installed %@": "インストール済み %@ より古い",
    "Same as installed %@": "インストール済み %@ と同じ",
    "Show in Downloads": "ダウンロードで表示",
    "Timed out waiting for the install slot — the download was discarded. Try again.": "インストール枠の待機がタイムアウトしました — ダウンロード済みファイルは削除されました。もう一度お試しください。",
    "Still installing — check the Install page for progress.": "インストールは続行中です — 進捗はインストール画面で確認してください。",
    "Installing — tap to cancel": "インストール中 — タップでキャンセル",

    // 0.9.166
    "All": "すべて",
    "Succeeded": "成功",
    "Restore real location when done": "終了時に実際の位置に戻す",
    "移动“%@”？": "\"%@\"を移動しますか？",
    "This is the IPA on the Install tab. Moving it empties that slot — install it from its new folder instead.": "これは「インストール」タブの IPA です。移動するとその枠が空になります。新しいフォルダからインストールしてください。",
    "Move": "移動",
    "其中 %d 个因拒绝降级而跳过。": "そのうち %d 件はダウングレードを拒否したためスキップされました。",

    // 0.9.167
    "Folder": "フォルダ",
    "Export history": "履歴をエクスポート",
    "No files match the current filter.": "現在のフィルターに一致するファイルがありません。",

    // 0.9.174
    "Retry all": "すべて再試行",
    "Skip": "スキップ",
    "Clear all": "すべて消去",
    "Clear all failed downloads?": "失敗したダウンロードをすべて消去しますか？",
    "全部更新进行中，等它跑完再安装。": "すべて更新中です。終わるまで待ってからインストールしてください。",
    "其中 %d 个已跳过。": "うち %d 件をスキップしました。",

    // 0.9.178
    "从未巡检": "未実施",
    "上次自动续签：%@": "前回の自動更新：%@",

    // 0.9.179
    "Choose how to sign": "署名方法を選択",
    "Enterprise signing keeps the Bundle ID unchanged.": "企業証明書での署名は Bundle ID を変更しません。",
    "Apple ID signing changes the Bundle ID to “original ID.team ID”, so it installs as a second icon.": "Apple ID での署名は Bundle ID を「元の ID.チーム ID」に変更するため、2 つ目のアイコンとしてインストールされます。",
    "Update to %@ · %@": "%@ · %@ にアップデート",

    // 0.9.182
    "从未自动续签": "自動更新したことがない",
    "粘贴": "貼り付け",
    "Recent links": "最近のリンク",
    "Clear recent links": "最近のリンクを消去",
    "Copy Bundle ID": "Bundle ID をコピー",

    // 0.9.187: Files page search placeholder + others/system file groups.
    "搜索文件名 / App 名 / Bundle ID": "ファイル名 / App 名 / Bundle ID で検索",
    "系统文件": "システムファイル",
    "其他文件": "その他のファイル",

    // MARK: - Mobile Data Mode (beta)

    "Next, SideInstaller signs in to Apple, downloads the app and has Apple sign it, which needs the internet.":
        "次に SideInstaller は Apple にサインインし、App をダウンロードして Apple に署名してもらいます。これにはインターネットが必要です。",
    "Next, SideInstaller signs in to Apple, which needs the internet.":
        "次に SideInstaller は Apple にサインインします。これにはインターネットが必要です。",
    "Next, Apple signs the app, which needs the internet.":
        "次に Apple が App に署名します。これにはインターネットが必要です。",
    "Next, SideInstaller downloads the developer disk image, which needs the internet.":
        "次に SideInstaller は Developer Disk Image をダウンロードします。これにはインターネットが必要です。",
    "Next, Apple signs the developer disk image for this iPhone, which needs the internet.":
        "次に Apple がこの iPhone 用の Developer Disk Image に署名します。これにはインターネットが必要です。",
    "Try Mobile Data Mode?":
        "モバイルデータモードを試しますか？",
    "This iPhone is on mobile data, not Wi-Fi, and iOS doesn't accept new connections from LocalDevVPN then.":
        "この iPhone は Wi-Fi ではなくモバイルデータ通信を使っています。その間 iOS は LocalDevVPN からの新しい接続を受け付けません。",
    "Mobile Data Mode works around that with Airplane Mode: you turn it on while SideInstaller connects, and off again when SideInstaller needs the internet. SideInstaller tells you when.":
        "モバイルデータモードは機内モードを使ってこれを回避します。SideInstaller が接続する間は機内モードをオンにし、SideInstaller がインターネットを必要とするときにオフに戻します。タイミングは SideInstaller が知らせます。",
    "Wi-Fi is the stable way, and the safer one. To use it, turn on Wi-Fi and try again.":
        "Wi-Fi が安定した方法で、より安全です。そちらを使うには、Wi-Fi をオンにしてもう一度お試しください。",
    "Try Mobile Data Mode":
        "モバイルデータモードを試す",
    "Use Wi-Fi Instead":
        "Wi-Fi を使う",
    "Turn on Airplane Mode":
        "機内モードをオンにする",
    "The connection SideInstaller kept has closed, so it needs a new one.":
        "SideInstaller が保っていた接続が閉じたため、新しい接続が必要です。",
    "Open Control Center: swipe down from the top-right corner of the screen.":
        "コントロールセンターを開きます：画面の右上隅から下にスワイプします。",
    "Tap Airplane Mode to turn it on. Leave Wi-Fi off and LocalDevVPN connected.":
        "機内モードをタップしてオンにします。Wi-Fi はオフのまま、LocalDevVPN は接続したままにしてください。",
    "Come back to SideInstaller. It carries on by itself.":
        "SideInstaller に戻ります。あとは自動で続きます。",
    "Then pair this iPhone with SideInstaller in Settings, as usual.":
        "そのあと、いつもどおり設定でこの iPhone を SideInstaller とペアリングします。",
    "Connecting in Airplane Mode":
        "機内モードで接続中",
    "Keep Airplane Mode on until SideInstaller asks you to turn it off.":
        "SideInstaller がオフにするよう知らせるまで、機内モードはオンのままにしてください。",
    "Turn off Airplane Mode":
        "機内モードをオフにする",
    "SideInstaller is connected, and keeps its connection once mobile data is back.":
        "SideInstaller は接続済みで、モバイルデータ通信が戻っても接続を保ちます。",
    "Open Control Center again.":
        "もう一度コントロールセンターを開きます。",
    "Tap Airplane Mode to turn it off.":
        "機内モードをタップしてオフにします。",
    "Come back to SideInstaller. It carries on once mobile data is back.":
        "SideInstaller に戻ります。モバイルデータ通信が戻ると続きます。",
    "You can turn off Airplane Mode":
        "機内モードをオフにできます",
    "SideInstaller is done with Airplane Mode for now, and keeps its connection for what you do next. Turn Airplane Mode off whenever you like.":
        "SideInstaller は今のところ機内モードを必要とせず、次の操作のために接続を保ちます。機内モードはいつでもオフにしてかまいません。",
    "Waiting for Airplane Mode…":
        "機内モードを待っています…",
    "Airplane Mode is on, but LocalDevVPN isn't connected. Open it and connect it again.":
        "機内モードはオンですが、LocalDevVPN が接続されていません。LocalDevVPN を開いて、もう一度接続してください。",
    "Waiting for mobile data…":
        "モバイルデータ通信を待っています…",
    // 0.9.195: cellular-install dial wait / pre-sign link check.
    "Waiting for the device pairing port…":
        "デバイスのペアリングポートを待っています…",
    "Install failed — see the steps below.":
        "インストールに失敗しました — 下の手順を参照してください。",
    "The device link dropped before signing, and re-dialling it failed (%@). Signing didn't start.":
        "署名前にデバイス接続が切れ、再ダイヤルに失敗しました（%@）。署名は開始されていません。",
    "This iPhone is on mobile data. Continue in SideInstaller to use Mobile Data Mode.":
        "この iPhone はモバイルデータ通信を使っています。SideInstaller で続けて、モバイルデータモードを使ってください。",
    "Mobile data":
        "モバイルデータ通信",
    "Mobile Data Mode":
        "モバイルデータモード",
    "Import a GPX, KML or GeoJSON file, or a list of coordinates, and the device moves along it at the speed you pick. When it ends, the device stays at its last point, unless restoring the real location when done is on.":
        "GPX、KML、GeoJSON ファイル、または座標のリストをインポートすると、デバイスが選択した速度でそのルートを移動します。終了時は最後の地点に留まります。ただし、完了時に実際の位置に戻す設定がオンの場合は除きます。",
    "Refresh location service": "位置情報サービスを更新",
    "Refreshing… %ds": "更新中…%d秒",
    "Location refresh timed out — the session may have closed. Try again.": "位置情報の更新がタイムアウトしました。セッションが切れた可能性があります。もう一度お試しください。",
    "No simulated location to refresh yet — set one first.": "更新するシミュレーション位置がまだありません。先に設定してください。",
    // 0.9.197: self-update exit note + landed/failed report; duplicate
    // cleanup now groups by bundle ID (duplicates vs old versions).
    "The app will quit once while updating — that's normal. Reopen it afterwards and you'll be on the new version.": "アップデート中にアプリが一度終了しますが、正常な動作です。あとでもう一度開けば新しいバージョンになっています。",
    "Updated to %@ — you're on the latest version.": "%@ に更新しました — 最新バージョンです。",
    "Self-update to %@ didn't finish — tap Check for updates to try again.": "%@ への自己更新が完了しませんでした — 「アップデートを確認」をタップして再試行してください。",
    "Found %d duplicate groups and %d old-version groups. %d old copies will be deleted. The newest version in each group is kept. This can't be undone.": "重複グループが %d 件、古いバージョンのグループが %d 件見つかりました。%d 件の古いコピーが削除されます。各グループでは最新バージョンが残ります。この操作は取り消せません。",
    "Clean up old copies (%d)": "古いコピーを整理（%d）",
    "Cleaned up %d old copies.": "%d 件の古いコピーを整理しました。",
    "Clean up duplicates & old versions": "重複と古いバージョンを整理",

    // MARK: - 0.9.201

    "Signing settings": "Signing settings",
    "App name": "App name",
    "Icon": "Icon",
    "Manage certificates": "Manage certificates",
    "Deactivated": "Deactivated",
    "Deactivate": "Deactivate",
    "Deactivate %@?": "Deactivate %@?",
    "Restore": "Restore",
    "Delete backup": "Delete backup",
    "Its data will be backed up first, then the app is removed to free its slot.": "Its data will be backed up first, then the app is removed to free its slot.",
    "The IPA for this app is no longer in the file library.": "The IPA for this app is no longer in the file library.",
    "Import failed.": "Import failed.",
    "Install failed.": "Install failed.",
    "The backup is deleted and the app's data can't be recovered.": "The backup is deleted and the app's data can't be recovered.",
    "Apple returned a provisioning profile that is already expired.": "Apple returned a provisioning profile that is already expired.",
    "Profile fetch failed: %@": "Profile fetch failed: %@",
    "Replacing %@'s profile as %@": "Replacing %@'s profile as %@",
    "Replacing %@'s profile": "Replacing %@'s profile",
    "Retry failed (%d)": "Retry failed (%d)",
    "Renewal source: %@": "Renewal source: %@",
    "正在等隧道接通…": "正在等隧道接通…",
    "已接通": "已接通",
    "已安装，未接通": "已安装，未接通",
    "未安装": "未安装",
    "重新探测": "重新探测",
    "上次探测": "上次探测",
    "Not modified": "Not modified",
    "Modified": "Modified",
    "Blue": "Blue",
    "Purple": "Purple",
    "Teal": "Teal",
    "Green": "Green",
    "Orange": "Orange",
    "Network": "Network",
    "Signing": "Signing",
    "Device status": "Device status",
    "Not imported": "Not imported",
    "Auto pairing": "Auto pairing",
    "Built-in tunnel not started": "Built-in tunnel not started",
    "LocalDevVPN not connected": "LocalDevVPN not connected",
    "Not signed in": "Not signed in",
]


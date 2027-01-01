import Foundation

/// Japanese translations (same rules as `spanishStrings`). Uses Apple's ja
/// wording for Settings paths and "tap", 失効 for "revoke", and omits "you"
/// where natural (no お客様/あなた unless needed).

let japaneseStrings: [String: String] = [

    // MARK: - Shared

    "Cancel": "キャンセル",
    "Copy": "コピー",
    "Copy logs": "ログをコピー",
    "Email": "メールアドレス",
    "Password": "パスワード",
    "Install": "インストール",
    "Installing": "インストール中",
    "Cancelling": "キャンセル中",
    "Installed": "インストール済み",
    "Something went wrong": "問題が発生しました",
    "an app by Frizzle": "Frizzle 制作のアプリ",
    "device": "デバイス",

    // MARK: - Welcome

    "I have accepted the": "同意します：",
    "Start": "開始",

    // Pre-iOS 27: the pairing file has to be imported

    "You'll need a pairing file": "ペアリングファイルが必要です",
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
    "The Apple ID can't be changed while an app is being installed or refreshed.":
        "アプリのインストール中や更新中は、Apple ID を変更できません。",
    "Edit": "編集",
    "Remove": "削除",
    "No Apple ID saved yet. Add one and SideInstaller will use it for every sign-in.":
        "保存された Apple ID はまだありません。追加すると、SideInstaller はサインインのたびにそれを使用します。",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in. Swipe a row to edit its password or remove it.":
        "この iPhone のキーチェーンに保存され、サインイン時にのみ Apple に送信されます。行を左にスワイプするとパスワードの編集や削除ができます。",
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
    "Submit": "送信",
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

    "Update available": "アップデートがあります",
    "SideInstaller %@ is available — you're on %@.":
        "SideInstaller %@ が公開されています（現在お使いのバージョン：%@）。",
    "Get the latest version": "最新バージョンを取得",

    // Release notes (About, the update banner's "What's new")

    "Release notes": "リリースノート",
    "What changed in each version, from GitHub.": "各バージョンの変更内容（GitHub から）。",
    "New": "新着",
    "No notes for this version.": "このバージョンのノートはありません。",
    "View on GitHub": "GitHub で見る",
    "Open on GitHub": "GitHub で開く",
    "Couldn't load the release notes. Check your connection and try again.":
        "リリースノートを読み込めませんでした。接続を確認してもう一度お試しください。",
    "GitHub is limiting requests from this network. Try again in a few minutes.":
        "GitHub がこのネットワークからのリクエストを制限しています。数分後にもう一度お試しください。",

    "From the website": "Web サイトから",
    "Sign it with your Apple ID": "Apple ID で署名",
    "Install it in LiveContainer": "LiveContainer にインストール",
    "LiveContainer isn't installed on this iPhone.": "この iPhone には LiveContainer がインストールされていません。",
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
    "Downloading… %@": "ダウンロード中… %@",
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
    "Success: last steps": "完了：最後の手順",
    "Action needed": "対応が必要です",
    "Step %@ of %@": "手順 %@／%@",
    "Show all steps": "すべての手順を表示",
    "Show fewer steps": "手順を折りたたむ",

    // MARK: - LocalDevVPN

    "LocalDevVPN isn't connected. Connect it, then try again.": "LocalDevVPN が接続されていません。接続してから再度お試しください。",

    // MARK: - Install steps

    "Check the connection": "接続を確認",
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
    "Couldn't write into %@. The pairing file went into %@.":
        "%@ に書き込めませんでした。ペアリングファイルは %@ にインストールしました。",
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
    "iOS %@ can't create its own pairing file — that needs iOS %@. Import one made on a computer under “Pairing file”, then try again.":
        "iOS %@ は自分自身のペアリングファイルを作成できません。それには iOS %@ 以降が必要です。「ペアリングファイル」からパソコンで作成したファイルをインポートしてから、再度お試しください。",

    // MARK: - Pairing service status

    "not paired": "未ペアリング",
    "connected": "接続済み",
    "requesting Local Network…": "ローカルネットワークの許可を要求中…",
    "Local Network denied": "ローカルネットワークの許可が拒否されました",
    "waiting for device…": "デバイスを待機中…",
    "advertising — open Settings › Privacy & Security › Developer Mode":
        "アドバタイズ中 —「設定 › プライバシーとセキュリティ › デベロッパモード」を開いてください",
    "enter PIN %@ in Settings": "「設定」で PIN コード %@ を入力してください",
    "paired: %@ (%dB)": "ペアリング済み：%@（%d バイト）",
    "failed: empty pairing file": "失敗：ペアリングファイルが空です",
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
    "This certificate has no serial number, so it can't be exported.":
        "この証明書にはシリアル番号がないため、書き出せません。",
    "Only the certificate SideInstaller signs with can be exported: the private key of any other stays on the device that asked Apple for it.":
        "書き出せるのは SideInstaller が署名に使っている証明書だけです。ほかの証明書の秘密鍵は、それを Apple に要求したデバイスにしかありません。",
    "Couldn't export the certificate: %@": "証明書を書き出せませんでした: %@",
    "Export certificate": "証明書を書き出す",
    "Password (optional)": "パスワード（任意）",
    "Export": "書き出す",
    "Exporting": "書き出し中",
    "Saves this certificate and its private key as a .p12 file, for another signing app or a computer to sign with. Choose a password, which you'll need to import the file, or leave it empty: signing apps import it without one, but a Mac won't. Keep the file to yourself.":
        "この証明書と秘密鍵を .p12 ファイルとして保存し、ほかの署名アプリやコンピュータで署名に使えるようにします。パスワードを決めると、ファイルを読み込むときに必要になります。空欄のままでも署名アプリは読み込めますが、Mac では読み込めません。ファイルは誰にも渡さないでください。",
    "SideInstaller can export only the certificate it signs with, and none of these is it: a certificate's private key stays on the device that asked Apple for it.":
        "SideInstaller が書き出せるのは署名に使っている証明書だけですが、この中にはありません。証明書の秘密鍵は、それを Apple に要求したデバイスにしかありません。",
    "SideInstaller signs with this one": "SideInstaller はこの証明書で署名します",
    "SideInstaller itself is signed with this one": "SideInstaller 自体がこの証明書で署名されています",

    // MARK: - SideStore's certificate (sidestore://certificate)

    "Use SideStore's certificate": "SideStore の証明書を使う",
    "Checking the certificate": "証明書を確認中",
    "SideStore opens and sends back its certificate. SideInstaller then signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideStore が開き、証明書を送り返します。その後は SideInstaller もその証明書で署名するので、無料の Apple ID でもどちらのアプリも相手の証明書を失効させる必要がなくなります。",
    "Apple won't issue a second signing certificate for this Apple ID. If you're signed in to SideStore with it, SideInstaller can sign with SideStore's certificate too, and nothing is revoked. Otherwise, revoke the one it has: the install then continues, but it can't be undone.":
        "Apple はこの Apple ID に 2 つ目の署名用証明書を発行しません。この Apple ID で SideStore にサインインしている場合は、SideInstaller も SideStore の証明書で署名でき、何も失効しません。サインインしていない場合は、既存の証明書を失効させてください。インストールを続行できますが、この操作は取り消せません。",
    "If you're signed in to SideStore with this Apple ID, tap “Use SideStore's certificate” above: SideInstaller signs with that one too, and nothing is revoked.":
        "この Apple ID で SideStore にサインインしている場合は、上の「SideStore の証明書を使う」をタップしてください。SideInstaller もその証明書で署名し、何も失効しません。",
    "SideInstaller signs with “%@” from now on. Nothing was revoked, so the apps already signed with it keep working.":
        "今後 SideInstaller は「%@」で署名します。何も失効していないため、この証明書で署名済みのアプリはそのまま使えます。",
    "SideInstaller already signs with “%@”.": "SideInstaller はすでに「%@」で署名しています。",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (SideStore may be signed in with a different one). Nothing was changed.":
        "この証明書はこの Apple ID のものではありません。失効しているか、別の Apple ID のものです（SideStore が別の Apple ID でサインインしている可能性があります）。何も変更されていません。",
    "The certificate siboot left isn't one of this Apple ID's: it has been revoked, or siboot signed in with another Apple ID. Nothing was changed.":
        "siboot が残した証明書はこの Apple ID のものではありません。失効しているか、siboot が別の Apple ID でサインインしました。何も変更されていません。",
    "The certificate siboot left couldn't be opened with the password it left. Nothing was changed. Install SideInstaller again with siboot to sign with the same certificate.":
        "siboot が残した証明書を、一緒に残されたパスワードで開けませんでした。何も変更されていません。同じ証明書で署名するには、siboot で SideInstaller をもう一度インストールしてください。",
    "Couldn't use that certificate: %@": "その証明書を使用できませんでした：%@",
    "SideStore isn't installed on this iPhone, so there's no certificate to get from it.":
        "この iPhone には SideStore がインストールされていないため、証明書を取得できません。",
    "SideStore didn't send its certificate. If you haven't signed in to SideStore yet, it has none: sign in there with this Apple ID, then try again.":
        "SideStore から証明書が送られてきませんでした。SideStore にまだサインインしていない場合、SideStore に証明書はありません。この Apple ID で SideStore にサインインしてから、もう一度お試しください。",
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
    "Downloading the developer disk image… %d%%": "Developer Disk Image をダウンロード中… %d%%",
    "Setting": "設定中",
    "Reset to real location": "実際の位置情報に戻す",
    "Some apps can tell": "偽装に気づくアプリもあります",
    "iOS marks a location set this way as simulated, and any app that asks can see that. Attendance apps, banks and some games may refuse it. SideInstaller can't hide the mark: to use one of them, reset to the real location first, then open it again.":
        "この方法で設定した位置情報には、iOS がシミュレートされたものという印を付け、確認したアプリはそれを知ることができます。勤怠アプリ、銀行アプリ、一部のゲームでは拒否されることがあります。SideInstaller はこの印を隠せません。これらのアプリを使うには、先に実際の位置情報に戻してから、アプリを開き直してください。",
    "Location set to %@.": "位置情報を %@ に設定しました。",
    "Location reset. The device is using its own again.": "位置情報をリセットしました。デバイスは再び本来の位置情報を使用します。",
    "That isn't a valid coordinate.": "有効な座標ではありません。",
    "Location session closed — set it up again.": "位置情報のセッションが終了しました。もう一度設定してください。",
    "Downloading %@ failed (HTTP %d).": "%@ のダウンロードに失敗しました（HTTP %d）。",
    "Couldn't build the download URL for %@.": "%@ のダウンロード URL を作成できませんでした。",

    // Location › saved places and GPX routes.
    "Saved places": "保存した場所",
    "Save this place": "この場所を保存",
    "Rename this place": "この場所の名前を変更",
    "Rename": "名前を変更",
    "Name": "名前",
    "Show on map": "地図で表示",
    "Tap Save under the map to keep the spot under the pin. Tapping a saved place sets it straight away.":
        "地図の下の「保存」をタップすると、ピンの位置を保存できます。保存した場所をタップすると、すぐにその位置に設定されます。",
    "Play a GPX route": "GPX ルートを再生",
    "Import a GPX, KML or GeoJSON file, or a list of coordinates, and the device moves along it at the speed you pick, then stays at its last point.":
        "GPX、KML、GeoJSON ファイルや座標のリストを読み込むと、デバイスが選んだ速度でルートに沿って移動し、最後の地点で止まります。",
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
    "Route paused · %d%%": "ルートを一時停止中 · %d%%",
    "Pause": "一時停止",
    "Resume": "再開",
    "At the end": "終点に着いたら",
    "Stay there": "その場にとどまる",
    "Start again": "最初から繰り返す",
    "Go back to the real location": "実際の位置情報に戻す",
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
    "The route server couldn't plan this route (%@).": "ルートサーバがこのルートを計画できませんでした（%@）。",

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
    "Value|None": "なし",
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
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). Under Tools › Certificates, use SideStore's certificate or revoke that one, then refresh again.":
        "Apple はこの Apple ID に署名証明書を発行しません。すでに存在すると報告されています（エラー 7460）。「ツール › 証明書」で SideStore の証明書を使うか、その証明書を失効させてから、もう一度更新してください。",
    "An install is already running. Wait for it to finish, then refresh.":
        "インストールがすでに実行中です。終わるまで待ってから更新してください。",
    "Getting ready": "準備中",
    "Stopping after this app": "このアプリの後で停止します",
    "Refreshing %@": "%@ を更新中",
    "Signed by team %@, not the one you're signed in as — refreshing it here would install a second copy.":
        "チーム %@ で署名されています。ログイン中のチームとは違うため、ここで更新すると2つ目のコピーがインストールされます。",
    "Refreshed. Its seven days start again now.": "更新しました。7日間が今から数え直されます。",
    "Nothing was refreshed.": "何も更新されませんでした。",
    "Refreshed %d of %d apps.": "%d／%d 個のアプリを更新しました。",
    "Refresh all apps?": "すべてのアプリを更新しますか？",
    "Refresh all": "すべて更新",
    "My apps|Refresh": "更新",
    "%@ will be signed again with your Apple ID and installed over the copy on this device. It keeps its data, and its seven days start over.":
        "%@ をあなたの Apple ID で署名し直し、この端末にあるコピーに上書きインストールします。データはそのまま残り、7日間が数え直されます。",
    "%d apps will be signed again with your Apple ID and installed over the copies on this device. They keep their data, and their seven days start over.":
        "%d 個のアプリをあなたの Apple ID で署名し直し、この端末にあるコピーに上書きインストールします。データはそのまま残り、7日間が数え直されます。",
    "%@ will get a new provisioning profile from Apple, so its seven days start over. If that isn't enough, it's signed and installed again. It keeps its data.":
        "%@ は Apple から新しいプロビジョニングプロファイルを受け取り、7日間が数え直されます。それで足りない場合は、署名してインストールし直します。データはそのまま残ります。",
    "%d apps will get new provisioning profiles from Apple, so their seven days start over. Where that isn't enough, the app is signed and installed again. They keep their data.":
        "%d 個のアプリが Apple から新しいプロビジョニングプロファイルを受け取り、7日間が数え直されます。それで足りないアプリは、署名してインストールし直します。データはそのまま残ります。",
    "%@ will be signed again with your certificate and installed over the copy on this device. It keeps its data.":
        "%@ を自分の証明書で署名し直し、この端末にあるコピーに上書きインストールします。データはそのまま残ります。",
    "%d apps will be signed again with your certificate and installed over the copies on this device. They keep their data.":
        "%d 個のアプリを自分の証明書で署名し直し、この端末にあるコピーに上書きインストールします。データはそのまま残ります。",
    "%d app can be refreshed from this page.":
        "このページから %d 個のアプリを更新できます。",
    "%d apps can be refreshed from this page.":
        "このページから %d 個のアプリを更新できます。",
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
    "No matching profile": "一致するプロファイルがありません",
    "Expires today": "本日期限切れ",
    "Expires tomorrow": "明日期限切れ",
    "Expires in %d days — %@": "あと %d 日で期限切れ — %@",
    "Expired %@": "%@ に期限切れ",
    "Unused profiles": "未使用のプロファイル",
    "Issued to App IDs no installed app is running on, by whichever app or service signed them. iOS keeps each until it runs out.":
        "インストール済みのアプリが使用していない App ID に、署名したアプリやサービスが発行したものです。iOS は期限が切れるまでそれぞれを残します。",
    "Older profiles": "古いプロファイル",
    "Bundle identifier": "バンドル識別子",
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

    "Couldn't download %@: %@": "%@ をダウンロードできませんでした：%@",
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
    "Open SideStore and sign in with the same Apple ID. Its pairing file is already in place.":
        "SideStore を開き、同じ Apple ID でサインインします。ペアリングファイルはすでに入っています。",
    "Open LiveContainer, go to its Settings tab, and tap “Import Certificate From SideStore”.":
        "LiveContainer を開き、「Settings」タブで「Import Certificate From SideStore」をタップします。",

    // MARK: - Settings

    "Settings": "設定",
    "Done": "完了",
    "Language": "言語",
    "App language": "アプリの言語",
    "Main color": "メインカラー",
    "Secondary color": "サブカラー",
    "Cards, popups and quiet buttons use a dark shade of it.": "カード、ポップアップ、控えめなボタンに、この色の暗い色調が使われます。",
    "Custom": "カスタム",
    "Hex code": "16進コード",
    "Blue": "ブルー",
    "Purple": "パープル",
    "Pink": "ピンク",
    "Red": "レッド",
    "Orange": "オレンジ",
    "Yellow": "イエロー",
    "Green": "グリーン",
    "Teal": "ティール",
    "Sounds": "サウンド",
    "Sound effects": "効果音",
    "Auto": "自動",
    // The Tunnel section: starting LocalDevVPN from here.
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic — the device just isn't listening on its pairing port. That port only opens while Developer Mode is on, and iOS asks for it again after every restart: turn it on under Settings › Privacy & Security › Developer Mode, then try again. If it's already on, pair this iPhone again under “Pairing file”.":
        "%@:%d で接続が拒否されました。トンネルは通っていて、デバイスがペアリング用のポートで待ち受けていないだけです。このポートはデベロッパモードが有効なときだけ開き、再起動のたびに iOS が確認を求めます。「設定 › プライバシーとセキュリティ › デベロッパモード」で有効にしてから、もう一度お試しください。すでに有効な場合は、「ペアリングファイル」からこの iPhone をペアリングし直してください。",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port: Developer Mode is off. Turn it on under Settings › Privacy & Security › Developer Mode (the iPhone restarts), then try again.":
        "%@:%d で接続が拒否されました。トンネルは通っていますが、デベロッパモードがオフのため、この iPhone がペアリング用のポートで待ち受けていません。「設定 › プライバシーとセキュリティ › デベロッパモード」でオンにしてから（iPhone が再起動します）、もう一度お試しください。",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port, although Developer Mode is on. Pair this iPhone again under “Pairing file”, then try again. If it still fails, restart the iPhone.":
        "%@:%d で接続が拒否されました。トンネルは通っていますが、デベロッパモードがオンなのに、この iPhone がペアリング用のポートで待ち受けていません。「ペアリングファイル」からこの iPhone をペアリングし直してから、もう一度お試しください。それでも失敗する場合は、iPhone を再起動してください。",
    "Start LocalDevVPN when needed": "必要なときに LocalDevVPN を開始",
    "Start LocalDevVPN now": "今すぐ LocalDevVPN を開始",

    "Downloaded IPAs": "ダウンロード済みの IPA",
    "%@ used": "%@ を使用中",
    "imported": "インポート済み",
    "No downloaded IPAs. Ones you install from the Install tab are cached here.":
        "ダウンロード済みの IPA はありません。「インストール」タブからインストールしたものがここにキャッシュされます。",
    "Downloaded %@": "%@ にダウンロード",
    "Added %@": "%@ に追加",
    "Delete this download?": "このダウンロードを削除しますか？",
    "Delete": "削除",
    "“%@” (%@) will be removed. You can download it again any time from the Install tab.":
        "「%@」（%@）が削除されます。「インストール」タブからいつでも再ダウンロードできます。",
    "“%@” (%@) will be removed. SideInstaller can still refresh an app installed from it with a new provisioning profile, but can't sign the app again without this file.":
        "「%@」（%@）が削除されます。このファイルからインストールしたアプリは、新しいプロビジョニングプロファイルで引き続き更新できますが、このファイルがないと署名し直すことはできません。",
    "Couldn't delete %@: %@": "%@ を削除できませんでした：%@",
    "Server": "サーバー",
    "Custom…": "カスタム…",
    "Server URL": "サーバー URL",
    "Anisette Server": "Anisette サーバー",
    "Starts with %@": "%@ から開始",
    "Auto starts with the server that signed in last, then tries the others, the ones most likely to work first.":
        "「自動」では、前回サインインできたサーバーから始め、次に他のサーバーを成功しやすい順に試します。",
    "Only this server is tried. If it fails, so does sign-in: choose Auto to have SideInstaller try the others.":
        "このサーバーだけを試します。失敗するとサインインも失敗します。「自動」を選ぶと、SideInstaller が他のサーバーも試します。",
    "Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let SideInstaller try the others when one fails.":
        "「設定 › Anisette サーバー」で選んだサーバーだけを試しました。そこで「自動」を選ぶと、1 つが失敗したときに SideInstaller が他のサーバーも試します。",
    "Apple refused the sign-in before checking your password (error -29004, “possible environment mismatch”). It isn't about your Apple ID or your password: Apple didn't accept the device details the anisette server sent. Try again later, pick another server in Settings › Anisette Server, or check for a SideInstaller update.":
        "Apple はパスワードを確認する前にサインインを拒否しました（エラー -29004、「possible environment mismatch」）。Apple ID やパスワードの問題ではありません。Anisette サーバーが送ったデバイス情報を Apple が受け付けませんでした。しばらくしてからもう一度試すか、「設定 › Anisette サーバー」で別のサーバーを選ぶか、SideInstaller のアップデートを確認してください。",
    "Device IP": "デバイス IP",
    "Advanced": "詳細設定",
    "Refresh with profiles only": "プロファイルのみで更新",
    "A refresh installs only a new provisioning profile, which saves space and time. When the new profile can't replace the old one, the app is signed and installed again as usual.":
        "更新時に新しいプロビジョニングプロファイルだけをインストールするので、容量と時間を節約できます。新しいプロファイルが古いものの代わりにならない場合は、通常どおりアプリを署名してインストールし直します。",
    "Refresh links run without asking": "更新リンクを確認なしで実行",
    "A sideinstaller://refresh link then starts Refresh all as soon as it's opened, so a Shortcuts automation can run it with nobody there. Links that install or import something still ask first.":
        "オンにすると、sideinstaller://refresh リンクは開かれた時点で「すべて更新」を開始するので、ショートカットのオートメーションから無人で実行できます。何かをインストールまたは読み込むリンクは、これまでどおり先に確認します。",
    "A link asked SideInstaller to refresh every app it can, as Refresh all does. The apps keep their data. To let these links run without asking, for an automation, turn on Settings › Advanced › Refresh links run without asking.":
        "リンクが SideInstaller に、更新できるすべてのアプリを「すべて更新」と同じように更新するよう求めています。アプリのデータは保持されます。オートメーション用にこのリンクを確認なしで実行するには、「設定 › 詳細設定 › 更新リンクを確認なしで実行」をオンにしてください。",
    "Clear": "消去",
    "Activity Log (%d)": "アクティビティログ（%d）",
    "Verbose logging": "詳細ログ",
    "Adds the messages exchanged with iOS to the log, for tracking down a connection problem. Leave it off otherwise, as they quickly fill the log.":
        "iOS とやり取りするメッセージをログに追加し、接続の問題を調べられるようにします。すぐにログがいっぱいになるため、それ以外のときはオフにしておいてください。",

    // Settings › Developer Mode: AMFI requests over the device link.
    "Developer Mode": "デベロッパモード",
    "Show Developer Mode in Settings": "設定にデベロッパモードを表示",
    "Turn on Developer Mode": "デベロッパモードをオンにする",
    "Asking this iPhone…": "この iPhone に問い合わせ中…",
    "Both need a link to this iPhone that already works: LocalDevVPN plus a pairing file, such as one imported on iOS 17.4 to 26. On iOS 27 the link itself needs Developer Mode, so they can't bring back a missing option there.":
        "どちらも、この iPhone への接続がすでに使えることが前提です。LocalDevVPN とペアリングファイル（iOS 17.4〜26 でインポートしたものなど）が必要です。iOS 27 では接続そのものにデベロッパモードが必要なため、消えた項目を元に戻すことはできません。",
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

    "couldn't find the IPA in the %@ %@ release":
        "%@ チャンネルの %@ リリースに IPA が見つかりませんでした",
    "%@ has no %@ release right now": "%@ には現在 %@ リリースがありません",
    "bad asset URL": "ダウンロードリソースの URL が不正です",
    "GitHub is rate-limiting this network — it isn't blocked, and the limit clears itself. Try again %@.":
        "このネットワークからのアクセスが GitHub によりレート制限されています。ブロックされているわけではなく、制限は自動的に解除されます。%@ 後に再度お試しください。",
    "GitHub answered HTTP %d%@": "GitHub の応答：HTTP %d%@",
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
    "Apple turned this sign-in down before checking the password (error -20970). Check that the Apple ID's email address has no typo. If it's right, the cause is most likely on Apple's side: a new password or more attempts won't help, and too many attempts can lock the account. Try again later.":
        "Apple はパスワードを確認する前にこのサインインを拒否しました（エラー -20970）。Apple ID のメールアドレスに入力ミスがないか確認してください。正しい場合、原因は Apple 側にある可能性が高く、パスワードを変更したり何度も試したりしても解決しません。試行回数が多すぎるとアカウントがロックされることがあります。しばらくしてから再度お試しください。",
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
    "SideInstaller lost the connection to Apple while signing the app. Nothing is wrong with the app or your Apple ID: check the internet connection, then try again. On mobile data, Wi-Fi is more reliable.":
        "アプリの署名中に Apple との接続が切れました。アプリにも Apple ID にも問題はありません。インターネット接続を確認して、もう一度お試しください。モバイルデータ通信より Wi-Fi のほうが安定します。",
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
    "Then come back here — this continues automatically.": "その後こちらに戻ってください。続きは自動的に進みます。",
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
    "Tap “Get the .ipa” below and save the file, or download it on another device and bring it over.":
        "下の「.ipa を入手」をタップしてファイルを保存するか、別のデバイスでダウンロードしてこちらに移してください。",
    "Back in SideInstaller, pick Custom .ipa under Install, tap “Import .ipa” and choose the file. SideInstaller recognizes %@ and sets it up just like its own download.":
        "SideInstaller に戻り、「インストール」で「カスタム .ipa」を選んでから「.ipa をインポート」をタップし、ファイルを選択してください。SideInstaller は %@ を認識し、自分でダウンロードした場合と同じように設定します。",
    "Get the .ipa": ".ipa を入手",
    "That code didn't match": "コードが一致しません",
    "Tap “Pair with SideInstaller” again for a new code.":
        "もう一度「SideInstaller とペアリング」をタップすると、新しいコードが表示されます。",
    "In Settings, tap “Pair with SideInstaller” again.":
        "「設定」で、もう一度「SideInstaller とペアリング」をタップしてください。",
    "Type the new 6-digit code SideInstaller shows you. It isn’t your iPhone’s passcode, and the old code no longer works.":
        "SideInstaller に表示される新しい 6 桁のコードを入力してください。iPhone のパスコードではありません。前のコードは使えなくなっています。",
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
    "Every app SideInstaller signs needs an App ID, which its extensions share. A free Apple ID can register 10 a week, and each one counts for 7 days.":
        "SideInstaller が署名するアプリには、それぞれ App ID が必要です（拡張機能はアプリの App ID を共有します）。無料の Apple ID で登録できるのは週に 10 個までで、それぞれ 7 日間カウントされます。",
    "They can't be deleted sooner. Wait until some expire, then tap Install again.":
        "期限前に削除することはできません。いくつか期限切れになったら、もう一度「インストール」をタップしてください。",
    "Or sign in with a different (or spare) Apple ID in Settings › Account, then tap Install again.":
        "または、「設定 › アカウント」で別の（もしくは予備の）Apple ID でサインインしてから、もう一度「インストール」をタップしてください。",
    "Three sideloaded apps already": "サイドロード済みアプリがすでに 3 つあります",
    "iOS allows three apps signed with a free Apple ID on an iPhone at a time, and it refused a fourth.":
        "iOS では、無料の Apple ID で署名されたアプリは 1 台の iPhone に同時に 3 つまでしかインストールできず、4 つ目が拒否されました。",
    "Expired apps count too. Delete one you no longer need from the Home Screen.":
        "期限切れのアプリも数に含まれます。不要になったアプリをホーム画面から削除してください。",
    "Not on the Home Screen? Tools › Sideloaded apps lists them all. Delete it from the App Library, or in Settings › General › iPhone Storage.":
        "ホーム画面にない場合は、ツール › サイドロード済みアプリですべて確認できます。アプリライブラリ、または設定 › 一般 › iPhoneストレージから削除してください。",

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
    "Get idevice_pair": "idevice_pair を入手",
    "Make a remote pairing file": "「Remote pairing」ファイルを作成",
    "Come back here, tap “Replace” on the Pairing file card, and pick it.":
        "こちらに戻り、「ペアリングファイル」カードの「置き換え」をタップして、そのファイルを選択してください。",
    "On a Mac, Windows PC or Linux box, open idevice_pair, plug this iPhone in, and tap Trust if it asks. Pick it, choose “Remote pairing”, click “Create”, and keep this iPhone unlocked until it's done.":
        "Mac、Windows パソコン、または Linux マシンで idevice_pair を開き、この iPhone を接続して、求められたら「信頼」をタップしてください。この iPhone を選び、「Remote pairing」を選んで「Create」をクリックし、完了するまで iPhone のロックを解除したままにしてください。",
    "Click “Save to file…” and send the file to this iPhone, by AirDrop, iCloud Drive or a cable. A pairing file exported from iLoader works too.":
        "「Save to file…」をクリックし、そのファイルを AirDrop、iCloud Drive、またはケーブルでこの iPhone に転送してください。iLoader から書き出したペアリングファイルも使えます。",

    // MARK: - Revoke-and-retry (Apple error 7460)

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
    " (signed SideInstaller)": "（SideInstaller の署名に使用）",
    "Revoking the certificate SideInstaller itself is signed with stops it from opening too, until it's installed again.":
        "SideInstaller 自体の署名に使われている証明書を失効させると、再インストールするまで SideInstaller も開けなくなります。",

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
    "If you changed LocalDevVPN's addresses, copy its Device IP here — including the /32, if it shows one.":
        "LocalDevVPN のアドレスを変更している場合は、その Device IP をここにコピーしてください。末尾に /32 が付いていれば、そのまま含めて構いません。",

    // MARK: - Side by Side tool

    // The tool's name is left in English everywhere, as SideStore's is.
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
    "The link to their iPhone didn't come up: %@":
        "相手の iPhone との接続を確立できませんでした：%@",
    "On their iPhone: Settings › General › VPN & Device Management.":
        "相手の iPhone で「設定」>「一般」>「VPN とデバイス管理」を開きます。",
    "Tap the Apple ID under “Developer App”, then tap Trust.":
        "「デベロッパ App」の下にある Apple ID をタップし、「信頼」をタップします。",

    // MARK: - About

    "About": "このアプリについて",
    "Version %@ (%@)": "バージョン %@（%@）",
    "SideInstaller installs SideStore and LiveContainer straight onto your iPhone, with no PC involved.":
        "SideInstaller は、パソコンを使わずに SideStore と LiveContainer を iPhone に直接インストールします。",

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

    "Developers": "開発者",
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

    "Where to get it": "入手先について",
    "Only the builds on the official install page and repository are mine. Anyone can fork the source, add a credential stealer and ship it under the same name and icon — so don't trust your Apple ID to a copy from anywhere else.":
        "公式のインストールページとリポジトリにあるビルドのみが本物です。誰でもソースコードを fork し、認証情報を盗むコードを仕込んで、同じ名前とアイコンで配布することができます。そのため、他所から入手したコピーに Apple ID を入力しないでください。",
    "Install page": "インストールページ",
    "Terms": "利用規約",

    // MARK: - Madeira

    "%@ needs iOS %@ or later. This iPhone runs iOS %@.":
        "%@ には iOS %@ 以降が必要です。この iPhone は iOS %@ です。",
    "%@ needs iOS %@ or later. Their iPhone runs iOS %@.":
        "%@ には iOS %@ 以降が必要です。相手の iPhone は iOS %@ です。",
    "Open Madeira from your Home Screen.": "ホーム画面から Madeira を開いてください。",
    "In its setup, under “Set up JIT”, pick “In-app with pairing file”: SideInstaller already put the file there, so tap “Continue”.":
        "初期設定の「Set up JIT」で「In-app with pairing file」を選んでください。ファイルは SideInstaller がすでに入れてあるので、「Continue」をタップします。",
    "In its setup, under “Set up JIT”, pick how this iPhone gets JIT.":
        "初期設定の「Set up JIT」で、この iPhone で JIT を使う方法を選んでください。",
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
    "Open a GitHub issue": "GitHub で Issue を作成",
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
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Install it again from the Install tab, with that IPA or a newer one. It keeps its data.":
        "%@ は今回、署名し直す必要がありますが、インストールに使った IPA が SideInstaller にありません。「インストール」タブで、その IPA か新しい IPA を使ってもう一度インストールしてください。データはそのまま残ります。",
    "%@ is installed.":
        "%@ をインストールしました。",
    "Apple is asking you to finish signing in. Continue in SideInstaller to answer it.":
        "Apple がサインインの完了を求めています。SideInstaller で続けて応答してください。",
    "LocalDevVPN is connected.":
        "LocalDevVPN は接続されています。",
    "LocalDevVPN isn't connected. Continue in SideInstaller to connect it.":
        "LocalDevVPN が接続されていません。接続するには SideInstaller で続けてください。",
    "No route is playing.":
        "再生中のルートはありません。",
    "Open SideInstaller and accept its terms first.":
        "先に SideInstaller を開いて、利用規約に同意してください。",
    "Hand over SideInstaller's pairing file? Whoever holds it can install apps on this iPhone, read their data and debug them. Only continue if you trust where it's going.":
        "SideInstaller のペアリングファイルを渡しますか？これを持つ人は、この iPhone に App をインストールし、そのデータを読み取り、デバッグできます。渡す先を信頼できる場合のみ続けてください。",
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

    "Sources":
        "ソース",
    "Add a source":
        "ソースを追加",
    "Add":
        "追加",
    "Apps":
        "アプリ",
    "Updates":
        "アップデート",
    "Update":
        "アップデート",
    "Your sources":
        "追加したソース",
    "All sources":
        "すべてのソース",
    "Check for updates":
        "アップデートを確認",
    "Copy link":
        "リンクをコピー",
    "Source options":
        "ソースのオプション",
    "Loading…":
        "読み込み中…",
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
    "%d source":
        "%d 件のソース",
    "%d sources":
        "%d 件のソース",
    "Update to %@":
        "%@ にアップデート",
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
    "Search by name or bundle ID": "名前またはバンドル ID で検索",
    "Attach and detach": "アタッチしてデタッチ",
    "Attaching the debugger": "デバッガをアタッチ中",
    "Auto: %@": "自動: %@",
    "Connecting to this iPhone's debugger": "この iPhone のデバッガに接続中",
    "Couldn't open %@ under the debugger: %@": "%@ をデバッガで開けませんでした: %@",
    "Couldn't reach the debugger on this iPhone: %@": "この iPhone のデバッガに接続できませんでした: %@",
    "Enable JIT": "JIT を有効にする",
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
    "Waiting for mobile data…":
        "モバイルデータ通信を待っています…",
    "This iPhone is on mobile data. Continue in SideInstaller to use Mobile Data Mode.":
        "この iPhone はモバイルデータ通信を使っています。SideInstaller で続けて、モバイルデータモードを使ってください。",
    "Mobile data":
        "モバイルデータ通信",
    "Mobile Data Mode":
        "モバイルデータモード",

    // My apps: the apps SideInstaller installed.
    "My apps":
        "マイアプリ",
    "No apps yet":
        "まだアプリがありません",
    "Apps SideInstaller installs show up here, with how long they have left.":
        "SideInstaller でインストールしたアプリが、残りの期間とともにここに表示されます。",
    "Its IPA is gone. Install it again to refresh it.":
        "IPA が残っていません。更新するには、もう一度インストールしてください。",

    // MARK: - Connecting: this iPhone by itself, and the backup connection for when that fails
    "iOS refused the connection to %@ on this iPhone, before anything was sent. It does that for this iPhone's own addresses, like the tunnel's own end. Device IP, in Settings › Backup connection, has to be the tunnel's other end: 10.7.0.1, the default. If it already is, turn Loopback off and on again, then try again.":
        "iOS がこの iPhone 上で %@ への接続を拒否しました（何も送信されていません）。iOS は、トンネルのこの iPhone 側の端点のような、この iPhone 自身のアドレスへの接続を拒否します。「設定 › 予備の接続 › デバイス IP」は、トンネルの向こう側の端点である初期値の 10.7.0.1 でなければなりません。既にそうなっている場合は、Loopback をオフにしてからオンに戻し、もう一度お試しください。",
    "This iPhone hung up on the connection as soon as it opened. From iOS 26.4 on it does that to lockdown pairing files, like this one. Pair this iPhone with itself instead: tap “Regenerate” under Tools › Pairing, or tap Install, which pairs it first.":
        "この iPhone は、接続が開いた直後に切断しました。iOS 26.4 以降、lockdown 形式のペアリングファイル（このファイルなど）はこのように切断されます。代わりにこの iPhone を自分自身とペアリングしてください。「ツール › ペアリング」で「再生成」をタップするか、「インストール」をタップすると最初にペアリングが行われます。",
    "This iPhone hung up on the connection as soon as it opened. Since iOS 26.4 it does that to lockdown pairing files, like this one, so a new one of the same kind won't help. A remote pairing file still works: on a computer, open idevice_pair, choose “Remote pairing”, click “Create”, then “Save to file…”, and import the file under “Pairing file”.":
        "この iPhone は、接続が開いた直後に切断しました。iOS 26.4 以降、lockdown 形式のペアリングファイル（このファイルなど）はこのように切断されるため、同じ形式のファイルを作り直しても解決しません。「Remote pairing」形式のペアリングファイルなら今でも使えます。パソコンで idevice_pair を開き、「Remote pairing」を選んで「Create」、続けて「Save to file…」をクリックし、そのファイルを「ペアリングファイル」からインポートしてください。",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, or turn on Airplane Mode with %@ connected, then try again.":
        "この iPhone はモバイルデータ通信を使っています。その間 iOS はペアリング用のポートを閉じているため、%@:%d が接続を拒否しました。Wi-Fi に接続するか、%@ を接続したまま機内モードをオンにして、もう一度お試しください。",
    "LocalDevVPN isn't installed, and it's gone from the App Store. Use Loopback in WireGuard instead: SideInstaller's Settings show how, under Backup connection.":
        "LocalDevVPN がインストールされておらず、App Store からも削除されています。代わりに WireGuard の Loopback を使ってください。方法は SideInstaller の設定の「予備の接続」で確認できます。",
    "This iPhone hung up on the connection: from iOS 26.4 on, it does that to lockdown pairing files like this one. See the steps above.":
        "この iPhone が接続を切断しました。iOS 26.4 以降、lockdown 形式のペアリングファイル（このファイルなど）はこのように切断されます。上記の手順をご覧ください。",
    "Device IP is %@, one of this iPhone's own addresses, and iOS won't let an app connect to those. In Settings › Backup connection, set Device IP back to 10.7.0.1, the default: the tunnel's other end, not its own.":
        "デバイス IP が %@ になっています。これはこの iPhone 自身のアドレスの一つで、iOS はアプリがそこへ接続することを許可しません。「設定 › 予備の接続 › デバイス IP」を初期値の 10.7.0.1 に戻してください。これはトンネルの向こう側の端点で、この iPhone 側の端点ではありません。",
    "Join Wi-Fi": "Wi-Fi に接続",
    "SideInstaller connects to this iPhone over Wi-Fi. In the Settings app, open Wi-Fi and join a network.":
        "SideInstaller は Wi-Fi を通じてこの iPhone に接続します。「設定」アプリで「Wi-Fi」を開き、ネットワークに接続してください。",
    "No Wi-Fi around? In the Settings app, open Personal Hotspot and turn on “Allow Others to Join”. Nobody has to join it.":
        "Wi-Fi がない場合は、「設定」アプリで「インターネット共有」を開き、「ほかの人の接続を許可」をオンにします。実際に誰かが接続する必要はありません。",
    "Couldn't connect to this iPhone": "この iPhone に接続できませんでした",
    "Add Loopback to it from SideInstaller: Settings › Backup connection.":
        "SideInstaller から Loopback を追加します：設定 › 予備の接続。",
    "The address in Settings › Backup connection › Device IP is one this iPhone already holds, so there's nothing at the other end to connect to.":
        "「設定 › 予備の接続 › デバイス IP」に入力されているアドレスは、この iPhone が既に持っているものです。そのため、接続先が存在しません。",
    "If you reach GitHub through a VPN or proxy app, turn it on, then tap Install again.":
        "VPN やプロキシのアプリで GitHub に接続している場合は、そのアプリをオンにしてから、もう一度「インストール」をタップしてください。",
    "Then tap Install.": "その後、「インストール」をタップしてください。",
    "From iOS 26.4 on it has to be a remote pairing file: this iPhone hangs up on apps that use a lockdown one, like jitterbugpair's.":
        "iOS 26.4 以降は「Remote pairing」形式のファイルが必要です。jitterbugpair で作るような lockdown 形式のファイルを使うアプリは、この iPhone に切断されます。",
    "The pairing file you imported is a lockdown one. Since iOS 26.4, this iPhone hangs up on apps that use those, so it can't connect, and a new one of the same kind won't either.":
        "インポートしたペアリングファイルは lockdown 形式です。iOS 26.4 以降、この iPhone は lockdown 形式のファイルを使うアプリを切断するため、このファイルでは接続できず、同じ形式で作り直しても同じです。",
    "WireGuard is on, but nothing comes back through it. Turn on the tunnel named Loopback in it, then try again.":
        "WireGuard はオンですが、何も返ってきません。WireGuard で「Loopback」という名前のトンネルをオンにして、もう一度お試しください。",
    "Turn on Loopback": "Loopback をオンにする",
    "Set up Loopback": "Loopback を設定",
    "Loopback is off": "Loopback はオフ",
    "Wi-Fi off": "Wi-Fi はオフ",
    "iOS only lets SideInstaller connect to this iPhone through a loopback VPN. You set it up once.":
        "iOS では、SideInstaller はループバック VPN を通してのみこの iPhone に接続できます。設定は一度だけです。",
    "Loopback isn't on. Turn it on in WireGuard, then try again. If you haven't set it up yet, SideInstaller's Settings show how, under Backup connection.":
        "Loopback がオンになっていません。WireGuard でオンにしてから、もう一度お試しください。まだ設定していない場合は、SideInstaller の設定の「予備の接続」に手順があります。",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, then try again.":
        "SideInstaller は Wi-Fi 経由でこの iPhone に接続します。ネットワークに接続してから、もう一度お試しください。",
    "SideInstaller connects to this iPhone over Wi-Fi, with Loopback on. With a lockdown pairing file made on a computer, it needs no VPN.":
        "SideInstaller は、Loopback をオンにした状態で、Wi-Fi 経由でこの iPhone に接続します。コンピュータで作成した lockdown ペアリングファイルがあれば、VPN は不要です。",
    "Ready": "準備完了",
    "Backup connection on": "予備の接続がオン",
    "No Wi-Fi or hotspot": "Wi-Fi もインターネット共有もオフ",
    "Couldn't connect": "接続できませんでした",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, or turn on Personal Hotspot, then try again.":
        "SideInstaller は Wi-Fi を通じてこの iPhone に接続します。ネットワークに接続するか、インターネット共有をオンにして、もう一度お試しください。",
    "Try the other network first: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot.":
        "まず、もう一方のネットワークをお試しください。Wi-Fi をお使いならインターネット共有、インターネット共有をお使いなら Wi-Fi です。",
    "SideInstaller couldn't connect to this iPhone. Try the other network: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot. If that doesn't work either, set up the backup connection: it's in SideInstaller's Settings, under Backup connection.":
        "SideInstaller はこの iPhone に接続できませんでした。もう一方のネットワークをお試しください。Wi-Fi をお使いならインターネット共有、インターネット共有をお使いなら Wi-Fi です。それでもうまくいかない場合は、SideInstaller の設定にある「予備の接続」を設定してください。",
    "SideInstaller connects to this iPhone over Wi-Fi. No Wi-Fi around? Turn on Personal Hotspot instead: nobody has to join it.":
        "SideInstaller は Wi-Fi を通じてこの iPhone に接続します。Wi-Fi がない場合は、代わりにインターネット共有をオンにしてください。実際に誰かが接続する必要はありません。",
    "Use the backup connection": "予備の接続を使う",
    "Still not connecting? Use the backup connection:": "まだ接続できない場合は、予備の接続を使います：",
    "You only need this when SideInstaller can't connect to this iPhone by itself.":
        "必要になるのは、SideInstaller が自力でこの iPhone に接続できないときだけです。",
    "Loopback is a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "Loopback は、無料の WireGuard アプリでオンにする VPN です。この iPhone の中だけで動作し、運ぶのは SideInstaller の接続だけで、インターネットの通信は通りません。",
    "It goes through Loopback, a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "無料の WireGuard アプリでオンにする VPN「Loopback」を通ります。この iPhone の中だけで動作し、運ぶのは SideInstaller の接続だけで、インターネットの通信は通りません。",
    "Loopback works only on Wi-Fi, and only while SideInstaller is open.":
        "Loopback が動作するのは、Wi-Fi に接続していて、SideInstaller が開いている間だけです。",
    "iOS runs one VPN at a time, so turning on Loopback turns off any other.":
        "iOS では一度に 1 つの VPN しか動作しないため、Loopback をオンにすると他の VPN はオフになります。",
    "Backup connection": "予備の接続",
    "This iPhone is on mobile data, and iOS doesn't accept new connections over %@ then.":
        "この iPhone はモバイルデータ通信を使っています。その間 iOS は %@ 経由の新しい接続を受け付けません。",
    "Wi-Fi or Personal Hotspot is simpler: with either on, SideInstaller connects by itself. Turn one on and try again.":
        "Wi-Fi かインターネット共有のほうが簡単です。どちらかがオンなら、SideInstaller は自力で接続します。どちらかをオンにして、もう一度お試しください。",
    "Use Wi-Fi or Hotspot Instead": "Wi-Fi かインターネット共有を使う",
    "Tap Airplane Mode to turn it on. Leave Wi-Fi off and %@ connected.":
        "機内モードをタップしてオンにします。Wi-Fi はオフのまま、%@ は接続したままにしてください。",
    "Airplane Mode is on, but %@ isn't connected. Connect it again.":
        "機内モードはオンですが、%@ が接続されていません。もう一度接続してください。",
    "Connection": "接続",
    "Backup app": "予備の接続のアプリ",
    "This iPhone": "この iPhone",
    "SideInstaller connects to this iPhone by itself, over Wi-Fi or Personal Hotspot. The backup connection is only for when that doesn't work.":
        "SideInstaller は、Wi-Fi またはインターネット共有を通じて自力でこの iPhone に接続します。予備の接続は、それがうまくいかないときのためのものです。",
    "For where Apple is only reached through another VPN: iOS runs one VPN at a time. An install over the backup connection then waits while you switch to your VPN for the Apple sign-in, the download and the signing, and again while you switch back to Loopback to install.":
        "別の VPN を通さないと Apple に接続できない地域向けです。iOS では一度に 1 つの VPN しか動作しません。オンにすると、予備の接続でのインストールは Apple へのサインイン、ダウンロード、署名のためにご自身の VPN に切り替えるまで待機し、その後インストールのために Loopback に戻すまでもう一度待機します。",
    "Where the backup connection finds this iPhone. Leave it at 10.7.0.1 unless you changed LocalDevVPN's addresses.":
        "予備の接続がこの iPhone を見つけるためのアドレスです。LocalDevVPN のアドレスを変更していなければ、10.7.0.1 のままにしてください。",
    "Started only when SideInstaller can't connect to this iPhone by itself.":
        "SideInstaller が自力でこの iPhone に接続できないときだけ開始します。",
    "Needs Wi-Fi on their iPhone": "相手の iPhone に Wi-Fi が必要",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback: SideInstaller connects through it.":
        "App Store から WireGuard を入手し、sideinstaller.net/loopback から Loopback を追加します。SideInstaller はそれを通じて接続します。",
    "Keep their iPhone on Wi-Fi: SideInstaller works over it.":
        "相手の iPhone は Wi-Fi に接続したままにしてください。SideInstaller は Wi-Fi を通じて動作します。",

    // MARK: - Loopback: WireGuard, in place of LocalDevVPN
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, then try again: WireGuard stops in Airplane Mode, so it can't loop the connection back on mobile data.":
        "この iPhone はモバイルデータ通信を使っています。その間 iOS はペアリング用のポートを閉じているため、%@:%d が接続を拒否しました。Wi-Fi に接続してから、もう一度お試しください。WireGuard は機内モードでは停止するため、モバイルデータ通信中は接続を折り返せません。",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. Check that Loopback is the VPN that's on and that Developer Mode is on (Settings › Privacy & Security › Developer Mode), then try again. If it still fails, restart the iPhone.":
        "%@:%d で接続は受け付けられましたが、この iPhone のペアリング用のポートとして応答せず、ほかのポートにも応答するものはありませんでした。オンになっている VPN が Loopback であることと、デベロッパモードがオンであること（設定 › プライバシーとセキュリティ › デベロッパモード）を確認してから、もう一度お試しください。それでも失敗する場合は、iPhone を再起動してください。",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. The iPhone's pairing service isn't answering. Close any other pairing or sideloading app, tap “Regenerate” under Tools › Pairing to pair this iPhone again, then try again. If it still fails, restart the iPhone and check that Loopback is the VPN that's on.":
        "%@:%d で接続は受け付けられましたが、この iPhone のペアリング用のポートとして応答せず、ほかのポートにも応答するものはありませんでした。iPhone のペアリングサービスが応答していません。ほかのペアリングアプリやサイドロードアプリを閉じ、「ツール › ペアリング」で「再生成」をタップしてこの iPhone をもう一度ペアリングしてから、お試しください。それでも失敗する場合は、iPhone を再起動し、オンになっている VPN が Loopback であることを確認してください。",
    "Get WireGuard from the App Store.": "App Store から WireGuard を入手します。",
    "Turn on Loopback in it. Then come back here — this continues automatically.":
        "そのアプリで Loopback をオンにします。その後こちらに戻ってください。続きは自動的に進みます。",
    "Close the other app": "もう一方のアプリを閉じる",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't.":
        "WireGuard はオンですが、別のアプリ（SideStore か siboot）が応答しているため、SideInstaller は応答できません。",
    "Swipe that app away in the App Switcher.": "Appスイッチャーで、そのアプリを上にスワイプして閉じてください。",
    "Set it back to 10.7.0.1, the default: the tunnel's other end, which Loopback hands back to this iPhone. The tunnel's own end is the address the VPN app shows as this iPhone's.":
        "初期値の 10.7.0.1 に戻してください。これはトンネルの向こう側の端点で、Loopback がこの iPhone に折り返します。トンネル自身の端点は、VPN アプリがこの iPhone のアドレスとして表示するアドレスです。",
    "If you reach GitHub through a VPN or proxy app, turn off Loopback and turn that one on: iOS runs only one VPN at a time.":
        "VPN やプロキシのアプリで GitHub に接続している場合は、Loopback をオフにしてそのアプリをオンにしてください。iOS では一度に 1 つの VPN しか動作しません。",
    "Turn Loopback back on, then tap Install.": "Loopback をもう一度オンにしてから、「インストール」をタップしてください。",
    "Madeira renews its own signing from now on, when it's open and Loopback is connected. SideInstaller gave it a sign-in for that: a token for Apple's developer service, not your password. Madeira can forget it under Settings › Signing.":
        "今後は、Madeira を開いていて Loopback が接続されているときに、Madeira が自分で署名を更新します。そのために SideInstaller がサインイン情報を渡しました。Apple の開発者サービス用のトークンで、パスワードではありません。Madeira の Settings › Signing で削除できます。",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't. Close that app: swipe it away in the App Switcher. Then try again.":
        "WireGuard はオンですが、別のアプリ（SideStore か siboot）が応答しているため、SideInstaller は応答できません。そのアプリを閉じてください。Appスイッチャーで上にスワイプします。その後、もう一度お試しください。",
    "Tap Share Loopback.conf, pick WireGuard, and allow the VPN configuration.":
        "「Loopback.conf を共有」をタップして WireGuard を選び、VPN 構成の追加を許可します。",
    "Turn on Loopback in WireGuard, then come back here.":
        "WireGuard で Loopback をオンにしてから、こちらに戻ってください。",
    "Share Loopback.conf": "Loopback.conf を共有",
    "Still have LocalDevVPN? Connecting it works too.": "まだ LocalDevVPN がありますか？それを接続しても使えます。",
    "iOS hands SideInstaller its own crashes the next time it opens. Crash logs from SideStore, LiveContainer and Madeira are read from this iPhone.":
        "SideInstaller 自身のクラッシュは、次に開いたときに iOS から渡されます。SideStore、LiveContainer、Madeira のクラッシュログはこの iPhone から読み取ります。",
    "LocalDevVPN didn't open, so it isn't installed. It's gone from the App Store: use Loopback in WireGuard instead.":
        "LocalDevVPN が開かなかったので、インストールされていません。LocalDevVPN は App Store から削除されました。代わりに WireGuard で Loopback を使ってください。",
    "Off": "オフ",
    "On": "オン",
    "On · %@": "オン · %@",
    "Needs Loopback on their iPhone": "相手の iPhone に Loopback が必要",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback. In SideStore's settings, turn on EMProxy (WireGuard) Server: SideStore works through it.":
        "App Store から WireGuard を入手し、sideinstaller.net/loopback から Loopback を追加します。SideStore の設定で「EMProxy (WireGuard) Server」をオンにします。SideStore はそれを通じて動作します。",

    // MARK: - Customize: tweaks and entitlements
    "Customize %@":
        "%@ をカスタマイズ",
    "Change its name, icon or identifier, inject tweaks or add entitlements before it's signed.":
        "署名の前に名前、アイコン、識別子を変更したり、tweak を注入したり、エンタイトルメントを追加したりできます。",
    "Installs and refreshes are signed with your changes. Open it and tap Reset to go back to the build as published.":
        "インストールと更新は変更内容で署名されます。開いて「リセット」をタップすると、公開されたままのビルドに戻ります。",
    "%@ has no room left for another library to load.": "%@ には別のライブラリを読み込む余地がありません。",
    "%@ has no tweak library in it.": "%@ に tweak ライブラリが含まれていません。",
    "%@ isn't a .deb, .dylib or .framework.": "%@ は .deb、.dylib、.framework のいずれでもありません。",
    "%@ isn't a list of entitlements.": "%@ はエンタイトルメントの一覧ではありません。",
    "%@ isn't built for this iPhone (arm64).": "%@ はこの iPhone（arm64）用にビルドされていません。",
    "%d items": "%d 項目",
    "1 item": "1 項目",
    "%d keys": "%d 個のキー",
    "1 key": "1 個のキー",
    "A .deb, .dylib or .framework. Its libraries are copied into the app, which loads them when it opens. Tweaks that hook with Substrate get ElleKit added, which can hook only a few functions on an iPhone that isn't jailbroken.":
        ".deb、.dylib、.framework のいずれか。中のライブラリが App にコピーされ、App の起動時に読み込まれます。Substrate でフックする tweak には ElleKit が追加されますが、脱獄していない iPhone ではごく一部の関数しかフックできません。",
    "Add a tweak": "tweak を追加",
    "Brings %d more libraries": "ほかに %d 個のライブラリを含む",
    "Brings 1 more library": "ほかに 1 個のライブラリを含む",
    "Changed": "変更済み",
    "Choose an entitlements file": "エンタイトルメントファイルを選択",
    "Choose another file": "別のファイルを選択",
    "Couldn't unpack %@: %@": "%@ を展開できませんでした：%@",
    "From a file": "ファイルから",
    "Hooks with Substrate, so ElleKit is added": "Substrate でフックするため、ElleKit を追加します",
    "In this file": "このファイルの内容",
    "Inject into extensions too": "拡張機能にも注入",
    "Its entitlements are signed in on top of the ones your provisioning profile gives, replacing any with the same name. The App ID and team always come from the profile. One the profile doesn't allow stops the app installing, and a free Apple ID allows few.":
        "このファイルのエンタイトルメントは、プロビジョニングプロファイルのものに上乗せして署名され、同じ名前のものは置き換えられます。App ID とチームは常にプロファイルのものです。プロファイルが許可しないものがあると App はインストールできず、無料の Apple アカウントで許可されるものはわずかです。",
    "Loads %@": "%@ を読み込む",
    "Needs %@, which no tweak here adds, so the app may not open.":
        "%@ が必要ですが、ここにある tweak はどれも追加しないため、App が開かない可能性があります。",
    "Reading…": "読み込み中…",
    "SideInstaller's copy of ElleKit is missing, so a tweak that needs Substrate can't be added.":
        "SideInstaller 内蔵の ElleKit が見つからないため、Substrate が必要な tweak は追加できません。",
    "Signed with the Apple ID as you customized it, without a pairing file.":
        "カスタマイズした内容で Apple アカウントで署名し、ペアリングファイルなしでインストールします。",
    "Tweaks": "tweak",
    "Widgets, share sheets and the app's other extensions load the tweaks as well.":
        "ウィジェット、共有シート、その他の App の拡張機能も tweak を読み込みます。",

    // MARK: - Customize (custom .ipa)

    "%d of %d": "%d / %d",
    "%d system libraries aren't shown.": "システムライブラリ %d 件は表示されていません。",
    "A new identifier installs a separate copy of the app, with its own data, and takes one of your Apple ID's App IDs.":
        "新しい識別子にすると、独自のデータを持つ別のアプリとしてインストールされ、Apple ID の App ID を 1 つ使います。",
    "A new name is written over the app's translated names as well, which the Home Screen shows first.":
        "新しい名前はアプリの各言語の名前にも上書きされます。ホーム画面ではそちらが優先して表示されるためです。",
    "Alternate icons": "代替アイコン",
    "App features": "アプリの機能",
    "Appearance": "外観",
    "Change icon": "アイコンを変更",
    "Choose from Files": "“ファイル”から選択",
    "Choose from Photos": "“写真”から選択",
    "Couldn't change %@ before signing: %@": "署名前に %@ を変更できませんでした: %@",
    "Couldn't save the changes": "変更を保存できませんでした",
    "Couldn't unpack %@ to change it: %@": "変更のために %@ を展開できませんでした: %@",
    "Customization": "カスタマイズ",
    "Customize": "カスタマイズ",
    "Dark": "ダーク",
    "Default": "デフォルト",
    "Default (%@)": "デフォルト（%@）",
    "Document browser": "ドキュメントブラウザ",
    "Existing dylibs": "既存の dylib",
    "Experiments": "実験的機能",
    "Frameworks": "フレームワーク",
    "Frameworks & PlugIns": "フレームワークとプラグイン",
    "Game Mode": "ゲームモード",
    "General": "一般",
    "Hidden": "非表示",
    "Identifier": "識別子",
    "Install as it is": "そのままインストール",
    "Lasts 7 days": "7 日間有効",
    "Lasts a year": "1 年間有効",
    "Light": "ライト",
    "Links meant for the app stop opening it.": "アプリ宛てのリンクでアプリが開かなくなります。",
    "Liquid Glass": "Liquid Glass",
    "Minimum iOS": "最低 iOS バージョン",
    "Modify": "変更",
    "No Apple ID": "Apple ID なし",
    "Off keeps the look from before iOS 26. On makes the app report the iOS 26 SDK, so iOS draws it with Liquid Glass; not every app copes.":
        "オフにすると iOS 26 より前の外観のままになります。オンにするとアプリが iOS 26 SDK を名乗り、iOS が Liquid Glass で描画します。対応できないアプリもあります。",
    "PlugIns": "プラグイン",
    "ProMotion (120 Hz)": "ProMotion（120 Hz）",
    "Properties": "プロパティ",
    "Removal": "削除",
    "Remove URL schemes": "URL スキームを削除",
    "Rename translations too": "翻訳名も変更",
    "Reset": "リセット",
    "Show its files in Files": "“ファイル”にファイルを表示",
    "SideInstaller can't read this IPA's app, so there's nothing to change. It can still try to install it as it is.":
        "SideInstaller はこの IPA のアプリを読み取れないため、変更できる項目はありません。そのままインストールを試すことはできます。",
    "Signing": "署名",
    "Signing adds your team ID to the end, as with every app SideInstaller installs.":
        "署名時に、SideInstaller がインストールするすべてのアプリと同様、末尾にチーム ID が付きます。",
    "Signing adds your team ID, so it installs as %@.": "署名時にチーム ID が付くため、%@ としてインストールされます。",
    "The app has no Info.plist to change.": "このアプリには変更できる Info.plist がありません。",
    "The app loads nothing of its own.": "このアプリは独自のライブラリを読み込んでいません。",
    "This app has no frameworks or extensions.": "このアプリにはフレームワークも拡張機能もありません。",
    "Turn one off and the app stops loading it: that's how to take out a tweak injected into it. Turning off one the app needs keeps it from opening.":
        "オフにするとアプリはそれを読み込まなくなります。注入された tweak はこうして取り除けます。アプリに必要なものをオフにすると開かなくなります。",
    "Turn one off to leave it out of the app. Widgets, share sheets and other extensions can go without harm; an app won't open without a framework it needs.":
        "オフにするとアプリから取り除かれます。ウィジェットや共有シートなどの拡張機能は問題なく外せますが、必要なフレームワークがないとアプリは開きません。",
    "Unknown": "不明",
    "Use the app's own icon": "アプリ本来のアイコンを使用",
    "Use the app's own: %@": "元の値を使用: %@",
    "iPad full screen": "iPad でフルスクリーン",

    // MARK: - Signing with an imported certificate

    "Development": "開発",
    "Ad Hoc": "Ad Hoc",
    "Enterprise": "エンタープライズ",
    "This provisioning profile wasn't made for this certificate. Use the profile that lists it.":
        "このプロビジョニングプロファイルはこの証明書用に作られたものではありません。この証明書を含むプロファイルを使ってください。",
    "This is an App Store profile: iOS takes apps signed with it only from the App Store or TestFlight. Use a development, ad hoc or enterprise profile.":
        "これは App Store 用のプロファイルです。これで署名したアプリは App Store または TestFlight からしかインストールできません。開発用、Ad Hoc、またはエンタープライズのプロファイルを使ってください。",
    "This provisioning profile isn't for iOS.": "このプロビジョニングプロファイルは iOS 用ではありません。",
    "This provisioning profile has expired.": "このプロビジョニングプロファイルは期限切れです。",
    "This certificate has expired.": "この証明書は期限切れです。",
    "SideInstaller can't tell who issued this certificate, so iOS wouldn't trust apps signed with it. Export the .p12 again with its issuer included.":
        "SideInstaller はこの証明書の発行元を特定できないため、iOS はこれで署名したアプリを信頼しません。発行元の証明書を含めて .p12 を書き出し直してください。",
    "That password doesn't open the .p12 file.": "このパスワードでは .p12 ファイルを開けません。",
    "Couldn't read the files: %@": "ファイルを読み込めませんでした：%@",
    "Couldn't save the certificate: %@": "証明書を保存できませんでした：%@",
    "The certificate “%@” can't be read anymore. Import it again under Settings › Signing.":
        "証明書「%@」を読み込めなくなりました。「設定 › 署名」でもう一度インポートしてください。",
    "Import Certificate": "証明書をインポート",
    "Remove this certificate?": "この証明書を削除しますか？",
    "“%@” and its provisioning profile will be deleted from this iPhone. Apps already signed with it keep working until it runs out.":
        "「%@」とそのプロビジョニングプロファイルがこの iPhone から削除されます。すでにこれで署名したアプリは、期限が切れるまで使えます。",
    "Apple ID": "Apple ID",
    "This iPhone isn't in its provisioning profile.": "この iPhone はプロビジョニングプロファイルに含まれていません。",
    "Until %@": "%@ まで",
    "Certificate": "証明書",
    "Provisioning profile": "プロビジョニングプロファイル",
    "Choose Files": "ファイルを選択",
    "The .p12's password, if it has one. It's kept in this iPhone's keychain.":
        ".p12 のパスワード（ある場合）。この iPhone のキーチェーンに保存されます。",
    "Use your certificate": "自分の証明書を使用",
    "The saved password no longer opens your certificate. Import it again under Settings › Signing.":
        "保存されたパスワードでは証明書を開けなくなりました。「設定 › 署名」でもう一度インポートしてください。",
    "Your provisioning profile “%@” doesn't list this iPhone (%@). Add the iPhone to it in your developer account, then download the profile again and import it under Settings › Signing.":
        "プロビジョニングプロファイル「%@」にこの iPhone（%@）が含まれていません。デベロッパアカウントでこの iPhone をプロファイルに追加し、プロファイルをダウンロードし直して「設定 › 署名」でインポートしてください。",
    "“%@” has run out. Import a new certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "「%@」の期限が切れました。「設定 › 署名」で新しい証明書とプロファイルをインポートするか、そこで Apple ID を選んでください。",
    "SideStore can't be signed with your certificate: its profile has no SideStore app group, and SideStore won't start without one. Pick your Apple ID under Settings › Signing, then install SideStore again.":
        "SideStore は自分の証明書では署名できません。プロファイルに SideStore の App Group がなく、それがないと SideStore は起動しません。「設定 › 署名」で Apple ID を選んでから、SideStore をもう一度インストールしてください。",
    "Couldn't import the certificate from that link: %@": "そのリンクから証明書をインポートできませんでした：%@",
    "Its signing lasts until %@, when your certificate or profile runs out.": "署名は %@ まで有効です。その日に証明書かプロファイルの期限が切れます。",
    "Tap “%@” under “Enterprise App”, then tap Trust.": "「エンタープライズ App」の下にある「%@」をタップし、「信頼」をタップしてください。",
    "Next: set up %@": "次の手順：%@ の設定",
    "Signs with your certificate “%@”": "自分の証明書「%@」で署名",
    "A link sent SideInstaller a certificate and its provisioning profile. Only import them if you asked for them: Install and refreshes will sign with them in place of your Apple ID. You can switch back under Settings › Signing.":
        "リンクから SideInstaller に証明書とそのプロビジョニングプロファイルが送られてきました。自分で要求した場合のみインポートしてください。今後のインストールと更新は Apple ID の代わりにこれらで署名されます。「設定 › 署名」で元に戻せます。",
    "Refreshed.": "更新しました。",
    "Signed with your certificate, it installs as %@.": "自分の証明書で署名すると、%@ としてインストールされます。",
    "A new identifier installs a separate copy of the app, with its own data.":
        "新しい識別子にすると、独自のデータを持つ別のアプリとしてインストールされます。",
    "That link was meant to carry a certificate and its provisioning profile, but what it holds can't be read.":
        "このリンクには証明書とそのプロビジョニングプロファイルが含まれているはずですが、内容を読み取れません。",
    "Couldn't get your certificate from sideinstaller.net: %@": "sideinstaller.net から証明書を取得できませんでした：%@",
    "Couldn't reach sideinstaller.net: %@": "sideinstaller.net に接続できませんでした：%@",
    "Downloading your certificate from sideinstaller.net…": "sideinstaller.net から証明書をダウンロードしています…",
    "Getting your certificate": "証明書を取得中",
    "Pick the .p12 and the .mobileprovision, together or one at a time, or the .zip they came in.":
        ".p12 と .mobileprovision を一緒に、または 1 つずつ選ぶか、それらが入っていた .zip を選んでください。",
    "That .zip doesn't hold a .p12 and a .mobileprovision.": "この .zip には .p12 と .mobileprovision が入っていません。",
    "That link was meant to bring your certificate from sideinstaller.net, but its order number can't be read.":
        "このリンクは sideinstaller.net の証明書を届けるためのものですが、注文番号を読み取れません。",
    "There's no order at that link. Open it again from the email Stripe sent you.":
        "このリンクに対応する注文はありません。Stripe から届いたメールからもう一度開いてください。",
    "This order couldn't be finished. You'll get the certificate or a full refund: ask on the Discord with the email you paid with.":
        "この注文は完了できませんでした。証明書か全額返金のどちらかをお届けします。支払いに使ったメールアドレスで Discord にお問い合わせください。",
    "This order has no certificate to download yet.": "この注文にはまだダウンロードできる証明書がありません。",
    "This order hasn't been paid for, so it has no certificate.": "この注文は支払いが済んでいないため、証明書はありません。",
    "This order was refunded, so it has no certificate.": "この注文は返金済みのため、証明書はありません。",
    "This order's payment is disputed, so its certificate can't be downloaded.":
        "この注文の支払いは異議申し立て中のため、証明書をダウンロードできません。",
    "Use your sideinstaller.net certificate?": "sideinstaller.net の証明書を使いますか？",
    "Your certificate from sideinstaller.net is ready. Once it's imported, Install and refreshes sign with it in place of your Apple ID. You can switch back under Settings › Signing.":
        "sideinstaller.net の証明書の準備ができました。インポートすると、インストールと更新は Apple ID の代わりにこの証明書で署名されます。「設定 › 署名」で元に戻せます。",
    "Your certificate is still being made. Open the link again in a minute.": "証明書はまだ作成中です。1 分ほどしてからもう一度リンクを開いてください。",
    "sideinstaller.net couldn't hand over the certificate just now. Try again in a few minutes.":
        "sideinstaller.net は今は証明書を渡せませんでした。数分後にもう一度お試しください。",

    // MARK: - Re-signing SideInstaller itself
    "Copy SideInstaller": "SideInstaller をコピー",
    "Couldn't remove the old copy: %@. Delete it from the Home Screen instead.":
        "古いコピーを削除できませんでした：%@。代わりにホーム画面から削除してください。",
    "Couldn't take in the certificate the old SideInstaller handed over: %@. Import it under Settings › Signing.":
        "古い SideInstaller から渡された証明書を取り込めませんでした：%@。「設定 › 署名」で読み込んでください。",
    "First trust it: open Settings › General › VPN & Device Management, tap “%@” under “Enterprise App”, then tap Trust.":
        "まず信頼してください：「設定 › 一般 › VPN とデバイス管理」を開き、「エンタープライズ App」の下にある「%@」をタップし、「信頼」をタップします。",
    "Hand over your certificate": "証明書を引き継ぐ",
    "Install the new SideInstaller": "新しい SideInstaller をインストール",
    "It already has your certificate and pairing file, and offers to remove this copy, which stops opening in a few days.":
        "証明書とペアリングファイルはすでに入っていて、このコピーの削除を勧めます。このコピーは数日後に開かなくなります。",
    "It's signed with a free Apple ID's 7-day certificate. Re-sign it with “%@” and it lasts until %@. It installs as a new copy, with your certificate and pairing file.":
        "無料の Apple ID の 7 日間証明書で署名されています。「%@」で署名し直すと %@ まで使えます。証明書とペアリングファイルを持った新しいコピーとしてインストールされます。",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy, on a free Apple ID's 7 days, can go: removing it deletes its data too.":
        "「%@」で %@ まで署名されていて、証明書とペアリングファイルも入っています。無料の Apple ID の 7 日間で動く古いコピーは削除できます。削除するとそのデータも消えます。",
    "Keep it for now": "今は残す",
    "Next: switch to the new SideInstaller": "次の手順：新しい SideInstaller に切り替え",
    "Open the new SideInstaller. Both copies are on your Home Screen now: the new one is on its last page, or in the App Library.":
        "新しい SideInstaller を開いてください。今はホーム画面に両方のコピーがあります。新しい方は最後のページか App ライブラリにあります。",
    "Re-sign SideInstaller": "SideInstaller を署名し直す",
    "Re-sign again": "もう一度署名し直す",
    "Re-signing SideInstaller": "SideInstaller を署名し直しています",
    "Remove the old copy": "古いコピーを削除",
    "SideInstaller needs a pairing file to remove the old copy. Import one, or delete the old copy from the Home Screen.":
        "古いコピーを削除するにはペアリングファイルが必要です。読み込むか、ホーム画面から古いコピーを削除してください。",
    "SideInstaller stops opening in %d days": "SideInstaller はあと %d 日で開かなくなります",
    "SideInstaller stops opening tomorrow": "SideInstaller は明日開かなくなります",
    "Switch to the new SideInstaller": "新しい SideInstaller に切り替え",
    "The SideInstaller signed with “%@” is installed beside this one. Open it: it's on your Home Screen's last page, or in the App Library, and offers to remove this copy.":
        "「%@」で署名された SideInstaller がこのコピーの横にインストールされています。ホーム画面の最後のページか App ライブラリにあるので開いてください。このコピーの削除を勧めます。",
    "This is your new SideInstaller": "これが新しい SideInstaller です",
    "Sign it with your certificate": "証明書で署名",
    "Unpack the new version": "新しいバージョンを展開",
    "It already has your certificate and pairing file, and offers to remove this copy.":
        "証明書とペアリングファイルはすでに入っていて、このコピーの削除を勧めます。",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy can go: removing it deletes its data too.":
        "「%@」で %@ まで署名されていて、証明書とペアリングファイルも入っています。古いコピーは削除できます。削除するとそのデータも消えます。",
    // Certificates › Import Certificate (a .p12 from another device)
    "Exported this Apple ID's certificate on another iPhone or iPad? Import the .p12 file and SideInstaller signs with it here too, so on a free Apple ID neither device has to revoke the other's.":
        "この Apple ID の証明書を別の iPhone や iPad で書き出しましたか？その .p12 ファイルを読み込むと、SideInstaller はここでも同じ証明書で署名するので、無料の Apple ID でもどちらのデバイスも相手の証明書を失効させる必要がなくなります。",
    "The password chosen when the certificate was exported. Leave it empty if there was none.":
        "証明書を書き出したときに決めたパスワード。設定しなかった場合は空欄のままにしてください。",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed.":
        "この証明書はこの Apple ID のものではありません。失効しているか、別の Apple ID のものです。何も変更されていません。",
    "That file couldn't be opened: the password is wrong, or it isn't a .p12 certificate. Nothing was changed.":
        "このファイルを開けませんでした。パスワードが間違っているか、.p12 証明書ではありません。何も変更されていません。",
    "Choose File": "ファイルを選択",
    "Check for loopback even without a VPN": "VPN がなくてもループバックが使えるか確認",
    "Traffic goes through your local network. Enable this only on a network you control. Networks with the same interface and subnet share this setting.": "通信はローカルネットワークを経由します。自分で管理しているネットワークでのみ有効にしてください。インターフェイスとサブネットが同じネットワークには同じ設定が適用されます。",
    "Pause to switch VPNs":
        "VPN を切り替えるために一時停止",
    "Switch to your VPN":
        "ご自身の VPN に切り替える",
    "SideInstaller has what it needs from this iPhone for now. Next it signs in to Apple, downloads the app and has Apple sign it.":
        "この iPhone から必要なものは、ひとまず取得できました。次に Apple にサインインし、アプリをダウンロードして、Apple に署名してもらいます。",
    "Turn on the VPN you reach Apple with. iOS turns Loopback off by itself.":
        "Apple への接続に使っている VPN をオンにしてください。Loopback は iOS が自動的にオフにします。",
    "Come back here and tap Continue.": "ここに戻って「続ける」をタップしてください。",
    "Come back here and tap Continue. SideInstaller asks for Loopback again when it's time to install.":
        "ここに戻って「続ける」をタップしてください。インストールの段階になると、SideInstaller がもう一度 Loopback を求めます。",
    "Turn on your own VPN, then open SideInstaller and tap Continue.":
        "ご自身の VPN をオンにしてから、SideInstaller を開いて「続ける」をタップしてください。",

    // MARK: - Settings › Anisette Server › Client config

    "That isn't an anisette client config. SideStore, siboot and SideInstaller export one as a .json file.":
        "これは anisette クライアント設定ではありません。SideStore、siboot、SideInstaller は .json ファイルとして書き出します。",
    "no anisette servers configured": "anisette サーバーが設定されていません",
    "The anisette server didn't say: %@": "anisette サーバーから回答がありませんでした：%@",
    "Client": "クライアント",
    "Client info": "クライアント情報",
    "User agent": "User agent",
    "Device ID": "デバイス ID",
    "Made by SideInstaller": "SideInstaller が作成",
    "Local user ID": "ローカルユーザー ID",
    "Serial number": "シリアル番号",
    "Not sent": "送信しない",
    "The server's": "サーバーの値",
    "Routing info": "ルーティング情報",
    "Locale and Xcode": "言語・地域と Xcode",
    "Locale": "言語・地域",
    "Time zone": "時間帯",
    "Xcode version": "Xcode のバージョン",
    "Client config": "クライアント設定",
    "Reset the client config?": "クライアント設定をリセットしますか？",
    "SideInstaller goes back to its own values.": "SideInstaller は独自の値に戻ります。",
    "Use the server's": "サーバーの設定を使う",
    "What SideInstaller tells Apple about the device it signs in from. An empty field is SideInstaller's own value; with others, Apple may refuse the sign-in. The file is the one SideStore and siboot use.":
        "サインイン元のデバイスについて SideInstaller が Apple に伝える内容です。空欄は SideInstaller 独自の値になります。ほかの値では、Apple がサインインを拒否することがあります。ファイルは SideStore と siboot が使うものと同じです。",
    "Apple refuses “<macOS;…>”. Write “<Mac OS X;…>”.": "Apple は「<macOS;…>」を拒否します。「<Mac OS X;…>」と書いてください。",
    "Discard changes": "変更を破棄",
    "The client config can't be changed while an app is being installed or refreshed.":
        "App のインストール中や更新中は、クライアント設定を変更できません。",
    "%@ can't be that: only plain letters, digits and signs, on one line.":
        "%@ には設定できません：使えるのは 1 行の通常の英字、数字、記号だけです。",
    "Saved. Apple takes this for another device, so SideInstaller signs in again and may ask you for a code.":
        "保存しました。Apple には別のデバイスと見なされるため、SideInstaller はサインインし直し、コードを求めることがあります。",
    "Saved.": "保存しました。",
    "That's what %@ says. Save to use it.": "%@ の値です。使うには保存してください。",
    "Read %@. Save to use it.": "%@ を読み込みました。使うには保存してください。",

    // MARK: - Developer portal

    "Deleting %d of %d": "%d/%d を削除中",
    "Apple kept %d of %d: %@": "Apple が %d/%d 個を残しました：%@",
    "Saved. %@ gets its app groups once it's signed and installed again.":
        "保存しました。%@ は、署名してインストールし直すとアプリグループを使えます。",
    "Apple sent no provisioning profile.": "Apple からプロビジョニングプロファイルが届きませんでした。",
    "Developer portal": "デベロッパポータル",
    "Load": "読み込む",
    "Refused": "拒否",
    "App IDs": "App ID",
    "Provisioning profiles": "プロビジョニングプロファイル",
    "App groups": "アプリグループ",
    "Devices": "デバイス",
    "Search by name or identifier": "名前または識別子で検索",
    "Apple refused this list: %@": "Apple がこのリストを拒否しました：%@",
    "Delete all": "すべて削除",
    "Each app signed for your team has one, by its bundle ID.": "チーム用に署名されたアプリごとに、バンドル ID で 1 つずつあります。",
    "A free Apple ID gets 10 in 7 days, and each expires after 7 days.":
        "無料の Apple ID では 7 日間に 10 個まで登録でき、それぞれ 7 日で期限が切れます。",
    "%d left now.": "残り %d 個です。",
    "What lets an app run on your team's devices. SideInstaller gets the one an app needs as it installs or refreshes it.":
        "アプリをチームのデバイスで動かすためのものです。SideInstaller は、インストールや更新のときに必要なものを取得します。",
    "Apps in the same group share files. Which ones an app may use is set on its App ID.":
        "同じグループのアプリはファイルを共有します。アプリが使えるグループは、その App ID で設定します。",
    "Apps signed for your team run on these.": "チーム用に署名されたアプリは、これらのデバイスで動きます。",
    "Register an App ID": "App ID を登録",
    "Add an app group": "アプリグループを追加",
    "Register a device": "デバイスを登録",
    "Nothing here yet.": "まだ何もありません。",
    "Save the file": "ファイルを保存",
    "Copy the identifier": "識別子をコピー",
    "Disabled": "無効",
    "Copy the UDID": "UDID をコピー",
    "Options": "オプション",
    "Delete this App ID?": "この App ID を削除しますか？",
    "Delete this profile?": "このプロファイルを削除しますか？",
    "Delete all %d profiles?": "%d 個のプロファイルをすべて削除しますか？",
    "Delete this app group?": "このアプリグループを削除しますか？",
    "Remove this device?": "このデバイスを削除しますか？",
    "Its provisioning profiles go with it.": "プロビジョニングプロファイルも一緒に削除されます。",
    "It doesn't give back one of your 10: “%@” stays taken until %@, and an app that uses it can't be refreshed until then.":
        "10 個の枠は戻りません。「%@」は %@ まで使用中のままで、それまではこれを使うアプリを更新できません。",
    "“%@” goes from Apple's portal. Installed apps keep opening until they expire.":
        "「%@」は Apple のポータルから消えます。インストール済みのアプリは期限が切れるまで開けます。",
    "Those made by hand too. Installed apps keep opening until they expire, and Apple makes a new profile at the next install or refresh.":
        "手動で作成したものも含まれます。インストール済みのアプリは期限が切れるまで開け、次のインストールか更新のときに Apple が新しいプロファイルを作ります。",
    "Apps that share files through “%@” can't once they're signed again.":
        "「%@」でファイルを共有しているアプリは、署名し直すと共有できなくなります。",
    "Profiles made for “%@” stop counting for it. Apple may keep it in the list as disabled, and on a paid team it still takes its place this membership year.":
        "「%@」用に作られたプロファイルは、このデバイスでは無効になります。Apple がリストに無効として残すことがあり、有料チームでは今のメンバーシップ年度の枠を使ったままになります。",
    "Kind": "種類",
    "iPhone, iPad or Apple Watch": "iPhone、iPad、または Apple Watch",
    "The bundle ID the app is signed with.": "アプリの署名に使うバンドル ID です。",
    "The identifier apps use for the group. It starts with “group.”.": "アプリがグループに使う識別子です。「group.」で始まります。",
    "The device's UDID, as a computer shows it in Finder or iTunes.":
        "コンピュータの Finder または iTunes に表示されるデバイスの UDID です。",
    "A bundle ID looks like com.example.app: letters, digits, dots and hyphens.":
        "バンドル ID は com.example.app のような形です：英字、数字、ピリオド、ハイフンが使えます。",
    "An app group's identifier starts with “group.”, like group.com.example.app.":
        "アプリグループの識別子は、group.com.example.app のように「group.」で始まります。",
    "That isn't a UDID: 40 letters and digits, or 8, a hyphen and 16.":
        "これは UDID ではありません：40 文字の英数字、または 8 文字、ハイフン、16 文字です。",
    "Bundle ID": "バンドル ID",
    "Expires": "有効期限",
    "Save profile": "プロファイルを保存",
    "None on.": "有効なものはありません。",
    "Add capabilities": "機能を追加",
    "It has app groups on. Apple tells which only in its profile.":
        "アプリグループが有効です。どのグループかは、Apple がプロファイルの中でだけ示します。",
    "Read its app groups": "アプリグループを読み込む",
    "Your team's app groups aren't loaded.": "チームのアプリグループが読み込まれていません。",
    "Your team has no app groups yet. Add one under App groups.": "チームにはまだアプリグループがありません。「アプリグループ」で追加してください。",
    "Saving puts these in place of the ones it has.": "保存すると、今のグループがこれらに置き換わります。",

    // MARK: - Client config and the daily refresh

    "You set the client config by hand, and Apple may not take it. Reset it in Settings › Anisette Server › Client config.":
        "クライアント設定を手動で変更しているため、Apple が受け付けないことがあります。「設定 › Anisette サーバー › クライアント設定」でリセットしてください。",
    "Refresh every day": "毎日更新する",
    "In the Shortcuts app, make a new shortcut.": "「ショートカット」アプリで、新規ショートカットを作ります。",
    "Add “Set VPN”, and have it connect to Loopback.": "「VPNを設定」を追加し、Loopback に接続するようにします。",
    "Add SideInstaller's “Refresh All Apps”, then “Show Notification” with its result.":
        "SideInstaller の「Refresh All Apps」を追加し、続けて「通知を表示」を追加してその結果を使います。",
    "Under Automation, add “Time of Day”: Daily and Run Immediately. Then pick the shortcut.":
        "「オートメーション」で「時刻」を追加し、「毎日」と「すぐに実行」を選びます。そのあと、このショートカットを選びます。",
    "Open Shortcuts": "「ショートカット」を開く",

    // MARK: - JIT in LiveContainer, and from Shortcuts

    "LiveContainer doesn't have %@ any more, or hides or locks it. Load the apps again.":
        "LiveContainer に %@ がないか、非表示またはロックされています。もう一度アプリを読み込んでください。",
    "%@ isn't on this iPhone, or isn't signed so that a debugger can attach to it.":
        "%@ はこの iPhone にないか、デバッガが接続できる形で署名されていません。",
    "%@ quit before JIT was on.": "JIT が有効になる前に %@ が終了しました。",
    "JIT is on for %@ already. Quit it, then try again.": "%@ の JIT はすでに有効です。終了してから、もう一度お試しください。",
    "JIT is being turned on for another app. Try again when it's done.":
        "別のアプリの JIT を有効にしています。終わってから、もう一度お試しください。",
    "In LiveContainer": "LiveContainer 内",
    "LiveContainer's apps couldn't be read: %@": "LiveContainer のアプリを読み込めませんでした：%@",
    "No apps to list. Hidden and locked apps, and those LiveContainer shares with its copies, aren't shown.":
        "表示できるアプリがありません。非表示やロック中のアプリ、LiveContainer がコピーと共有しているアプリは表示されません。",
    "Each opens straight in LiveContainer, with JIT on.": "それぞれ JIT を有効にして、LiveContainer で直接開きます。",

    // MARK: - My apps and Settings

    "Refresh them every day with Shortcuts": "ショートカットで毎日更新する",
    "Set by hand": "手動で設定",

    // MARK: - Sources: beta builds and screenshots

    "This is a build from before a release, so it may be unstable. It's installed over the copy on this iPhone, which keeps its data.":
        "リリース前のビルドなので、不安定な場合があります。この iPhone にあるコピーに上書きでインストールされ、データは残ります。",
    "Beta builds": "ベータ版ビルド",
    "Builds from before a release. They may be unstable.": "リリース前のビルドです。不安定な場合があります。",
    "Screenshots": "スクリーンショット",

    // MARK: - App IDs: taking over a free one, and one for each extension

    "Use one that's free": "空いているものを使う",
    "Or use one that's free": "または空いているものを使う",
    "These App IDs belong to apps that are gone. The app you pick one for is installed under its bundle ID, and its updates and refreshes keep it.":
        "これらは、もうないアプリの App ID です。選んだアプリはそのバンドル ID でインストールされ、アップデートや更新のあとも変わりません。",
    "Its extensions get an App ID each, so signing registers %d. Each counts for 7 days.":
        "機能拡張ごとに App ID を割り当てるため、署名で %d個登録されます。それぞれ7日間カウントされます。",
    "An App ID for each extension": "機能拡張ごとに App ID を割り当てる",
    "An App ID for its extension takes one more of yours. Only for an app that's refused without it.":
        "機能拡張用の App ID で、あなたの App ID をもう 1 個使います。これがないと拒否されるアプリ専用です。",
    "An App ID for each extension takes %d more of yours. Only for an app that's refused without them.":
        "機能拡張ごとの App ID で、あなたの App ID をあと%d個使います。これがないと拒否されるアプリ専用です。",
    "Used by %@": "%@ が使用中",
    "Free: no app uses it": "空き：使っているアプリなし",
    "Used by": "使用中のアプリ",
    "No app on this iPhone": "この iPhone にはなし",
    "%@ has an extension signed with the app's own profile, and it was refused that way.":
        "%@ には、アプリ自身のプロファイルで署名された機能拡張が 1 つあり、そのままでは拒否されました。",
    "%@ has %d extensions signed with the app's own profile, and it was refused that way.":
        "%@ には、アプリ自身のプロファイルで署名された機能拡張が%d個あり、そのままでは拒否されました。",
    "Its extensions were refused": "機能拡張が拒否されました",
    "With an App ID of its own it may work: that takes one more of your App IDs. Or leave it out under Customize.":
        "専用の App ID を割り当てると動くかもしれません。あなたの App ID をもう 1 個使います。または「カスタマイズ」で外してください。",
    "With an App ID each they may work: that takes %d more of your App IDs. Or leave extensions out under Customize.":
        "それぞれに App ID を割り当てると動くかもしれません。あなたの App ID をあと%d個使います。または「カスタマイズ」で機能拡張を外してください。",
    "Give each an App ID": "それぞれに App ID を割り当てる",

    // MARK: - Deleting an app, signing it again and updating all

    "An install is already running. Wait for it to finish, then update.":
        "インストールがすでに進行中です。終わるのを待ってから、アップデートしてください。",
    "An install is already running. Wait for it to finish, then delete the app.":
        "インストールがすでに進行中です。終わるのを待ってから、アプリを削除してください。",
    "Nothing was updated.": "アップデートしたものはありません。",
    "Downloading %@": "%@ をダウンロード中",
    "Updating %@": "%@ をアップデート中",
    "Updated %d of %d apps.": "%2$d個中%1$d個のアプリをアップデートしました。",
    "Updated %@.": "%@ をアップデートしました。",
    "The app and its data are deleted from this iPhone.": "アプリとそのデータがこの iPhone から削除されます。",
    "Your apps are being refreshed. Wait for that to finish, then try again.":
        "アプリを更新中です。終わるのを待ってから、もう一度お試しください。",
    "What the source has for %@ isn't an IPA.": "ソースにある %@ のファイルは IPA ではありません。",
    "The source has another app there now (%@).": "ソースのその場所には、別のアプリ（%@）があります。",
    "SideInstaller doesn't have its IPA any more.": "その IPA はもう SideInstaller にありません。",
    "Update %@?": "%@ をアップデートしますか？",
    "Update %d apps?": "%d個のアプリをアップデートしますか？",
    "Update all": "すべてアップデート",
    "They're downloaded from their sources, signed and installed over the copies on this iPhone, which keep their data.":
        "ソースからダウンロードし、署名して、この iPhone のアプリに上書きインストールします。データはそのまま残ります。",

    // MARK: - Apple Watch

    "Tap Trust on your Apple Watch": "Apple Watch で「信頼」をタップ",
    "Installing on your Apple Watch": "Apple Watch にインストール中",
    "Not on the Watch yet": "まだ Watch にありません",
    "Your Apple Watch asks whether to trust SideInstaller, this one time. Keep it unlocked and close to your iPhone.":
        "今回だけ、SideInstaller を信頼するかどうかを Apple Watch がたずねます。ロックを解除したまま、iPhone の近くに置いてください。",
    "Skip the Apple Watch app": "Apple Watch アプリをスキップ",
    "Install on Apple Watch": "Apple Watch にインストール",
    "Its Apple Watch app goes to the Watch paired with this iPhone, and needs App IDs of its own.":
        "Apple Watch アプリは、この iPhone とペアリングした Watch に入ります。専用の App ID が必要です。",
    "Install its Apple Watch app": "Apple Watch アプリをインストール",
    "Its Apple Watch app was left out: no paired Apple Watch was found.":
        "Apple Watch アプリは外されました：ペアリングした Apple Watch が見つかりません。",
    "Its Apple Watch app doesn't run on this Watch.": "Apple Watch アプリはこの Watch では動きません。",
    "Its Apple Watch app wasn't installed. Unlock the Watch, keep it close and refresh the app to try again.":
        "Apple Watch アプリはインストールされませんでした。Watch のロックを解除して近くに置き、アプリを更新してもう一度お試しください。",
    "Its Apple Watch app wasn't refreshed: %@": "Apple Watch アプリを更新できませんでした：%@",

    // MARK: - Apple TV

    "That Apple TV isn't paired any more.": "その Apple TV はもうペアリングされていません。",
    "Join Wi-Fi first: the Apple TV has to be on the same network as this iPhone.":
        "先に Wi-Fi に接続してください。Apple TV はこの iPhone と同じネットワークにある必要があります。",
    "Connecting to %@": "%@ に接続中",
    "%@ no longer accepts SideInstaller's pairing. Pair it again.":
        "%@ は SideInstaller のペアリングを受け付けなくなりました。もう一度ペアリングしてください。",
    "%@ doesn't answer. Turn it on, on the same Wi-Fi as this iPhone, then try again.":
        "%@ が応答しません。この iPhone と同じ Wi-Fi で電源を入れてから、もう一度お試しください。",
    "Looking for an Apple TV": "Apple TV を探しています",
    "SideInstaller found no Apple TV that's ready to pair. On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices and stay on that page, then try again. If it's open already, check that Local Network is on for SideInstaller in this iPhone's Settings.":
        "ペアリングできる Apple TV が見つかりませんでした。Apple TV で「設定 › リモコンとデバイス › Remote アプリとデバイス」を開き、そのページのままもう一度お試しください。すでに開いている場合は、この iPhone の「設定」で SideInstaller の「ローカルネットワーク」がオンになっているか確認してください。",
    "Paired with %@, but it doesn't answer yet. Try to install an app in a moment.":
        "%@ とペアリングしましたが、まだ応答がありません。少し待ってからアプリをインストールしてみてください。",
    "The Apple TV wants a pause after so many tries. Pair again in %d seconds.":
        "試行回数が多いため、Apple TV が待つよう求めています。%d秒後にもう一度ペアリングしてください。",
    "The Apple TV didn't finish pairing. Open its Remote App and Devices page again, then try again.":
        "Apple TV がペアリングを完了しませんでした。「Remote アプリとデバイス」のページを開き直してから、もう一度お試しください。",
    "That wasn't the code. Open the Remote App and Devices page on the Apple TV again, then try again.":
        "コードが違います。Apple TV で「Remote アプリとデバイス」のページを開き直してから、もう一度お試しください。",
    "Paired with %@.": "%@ とペアリングしました。",
    "Turn on Developer Mode there too: Settings › Privacy & Security › Developer Mode.":
        "Apple TV でもデベロッパモードをオンにしてください：「設定 › プライバシーとセキュリティ › デベロッパモード」。",
    "Signing %@": "%@ に署名中",
    "This Apple TV already has three apps signed with a free Apple ID, the most tvOS allows, counting expired ones. Delete one of them, then try again.":
        "この Apple TV には、無料の Apple ID で署名したアプリがすでに 3 つあります。期限切れも含めて、tvOS で許可される上限です。1 つ削除してから、もう一度お試しください。",
    "%@ isn't an Apple TV app.": "%@ は Apple TV 用アプリではありません。",
    "SideInstaller can't read that IPA any more. Import it again.":
        "SideInstaller はその IPA を読み込めなくなりました。もう一度インポートしてください。",
    "%@ needs tvOS %@ or later, and this Apple TV runs tvOS %@.":
        "%@ には tvOS %@ 以降が必要ですが、この Apple TV は tvOS %@ です。",
    "Signing in to Apple": "Apple にサインイン中",
    "%@ is on %@.": "%@ を %@ に入れました。",
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Import it and install it again.":
        "今回は %@ に署名し直す必要がありますが、インストールに使った IPA が SideInstaller にありません。IPA をインポートして、もう一度インストールしてください。",
    "SideInstaller hasn't installed an app on an Apple TV yet, so there's nothing to refresh.":
        "SideInstaller は Apple TV にまだアプリをインストールしていないので、更新するものはありません。",
    "Deleting %@": "%@ を削除中",
    "Forget %@?": "%@ の登録を解除しますか？",
    "Forget": "解除",
    "To install apps there again, pair it again.": "またアプリを入れるには、もう一度ペアリングしてください。",
    "SideInstaller can't refresh its apps any more: each stops opening once its days run out.":
        "SideInstaller はそのアプリを更新できなくなります。日数が切れたアプリから順に開けなくなります。",
    "Stopping after this step": "この手順のあとで停止します",
    "That wasn't the code. Type the new one the Apple TV shows.":
        "コードが違います。Apple TV に表示されている新しいコードを入力してください。",
    "Type the code the Apple TV shows.": "Apple TV に表示されているコードを入力してください。",
    "Code": "コード",
    "Pair": "ペアリング",
    "Which Apple TV?": "どの Apple TV ですか？",
    "Pair another Apple TV": "別の Apple TV をペアリング",
    "Pair your Apple TV": "Apple TV をペアリング",
    "Connect the Apple TV and this iPhone to the same network.":
        "Apple TV とこの iPhone を同じネットワークに接続します。",
    "On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices, and stay on that page.":
        "Apple TV で「設定 › リモコンとデバイス › Remote アプリとデバイス」を開き、そのページのままにします。",
    "Tap Pair here, then type the code the Apple TV shows.":
        "ここで「ペアリング」をタップし、Apple TV に表示されているコードを入力します。",
    "Apps made for Apple TV are signed with your Apple ID, as on this iPhone, and last 7 days on a free one.":
        "Apple TV 用のアプリは、この iPhone と同じようにあなたの Apple ID で署名され、無料の Apple ID では7日間使えます。",
    "SideInstaller hasn't put an app there yet.": "SideInstaller はまだアプリを入れていません。",
    "Install an app": "アプリをインストール",
    "Install on %@": "%@ にインストール",
    "Only apps made for Apple TV (tvOS) run there. They use your Apple ID's App IDs, too.":
        "動くのは Apple TV（tvOS）用のアプリだけです。Apple ID の App ID も使います。",
    "Installed on": "インストール先",
    "Sign again": "もう一度署名",
    "Delete app": "アプリを削除",
    "Delete %@?": "%@ を削除しますか？",
    "The app and its data are deleted from the Apple TV.": "アプリとそのデータが Apple TV から削除されます。",
    "On Apple TV": "Apple TV 上",
    "Minimum tvOS": "最低 tvOS",
    "SideInstaller is busy with your Apple TV. Wait for it to finish, then try again.":
        "SideInstaller は Apple TV の処理中です。終わるのを待ってから、もう一度お試しください。",
    "Apple wouldn't register the Apple TV (%@).": "Apple がこの Apple TV を登録しませんでした（%@）。",
    "%@ is an Apple TV app. Install it from Tools › Apple TV.":
        "%@ は Apple TV 用アプリです。「ツール › Apple TV」からインストールしてください。",

    // MARK: - LiveContainer: its copies, and installing into it

    "It takes no App ID there, and isn't one of a free Apple ID's 3 apps.":
        "LiveContainer の中では App ID を使わず、無料の Apple ID の 3 つのアプリにも数えられません。",
    "Install as": "インストールする名前",
    "LiveContainer2 and 3 open the apps you convert to shared apps in LiveContainer, so two of those can be open at once. Install LiveContainer itself first. Each copy counts as one of the three apps a free Apple ID allows.":
        "LiveContainer2 と 3 は、LiveContainer で共有アプリに変換したアプリを開くので、2 つを同時に開いておけます。先に LiveContainer 本体をインストールしてください。コピーはそれぞれ、無料の Apple ID で許可される 3 つのアプリの 1 つに数えられます。",
    "Install LiveContainer with this Apple ID first: its copies share its apps.":
        "先にこの Apple ID で LiveContainer をインストールしてください。コピーは LiveContainer のアプリを共有します。",
    "SideInstaller makes copies of LiveContainer with an Apple ID only. Pick yours under Settings › Signing.":
        "SideInstaller が LiveContainer のコピーを作れるのは Apple ID を使うときだけです。「設定 › 署名」で自分の Apple ID を選んでください。",
    "Opening LiveContainer": "LiveContainer を開いています",
    "LiveContainer has %@ and installs it now.": "LiveContainer が %@ を受け取り、インストール中です。",
    "Waiting for LiveContainer to ask for %@": "LiveContainer が %@ を要求するのを待っています",
    "LiveContainer is getting %@": "LiveContainer が %@ を受信中",
    "LiveContainer stopped reading the app. Try again.":
        "LiveContainer がアプリの読み込みを止めました。もう一度お試しください。",
    "LiveContainer didn't ask for the app. Open it, close what runs in it, then try again.":
        "LiveContainer がアプリを要求しませんでした。LiveContainer を開き、中で動いているものを閉じてから、もう一度お試しください。",

    // MARK: - Links that add a source

    "Add this source?": "このソースを追加しますか？",
    "Its apps, their updates and its news show under Sources. Only add a source you trust: anyone can publish one.":
        "そのアプリ、アップデート、ニュースが「ソース」に表示されます。ソースは誰でも公開できるので、信頼できるものだけを追加してください。",
    "That link has no source in it. It needs ?url= followed by the https:// address of the source.":
        "そのリンクにはソースがありません。?url= に続けて、ソースの https:// アドレスが必要です。",
    "That link names no app. It needs ?app= followed by the app's bundle ID.":
        "そのリンクにはアプリの指定がありません。?app= に続けて、アプリのバンドル ID が必要です。",

    // MARK: - Sources: news, and their links in and out

    "There's no source link in it.": "ソースのリンクが含まれていません。",
    "Added %d sources.": "%d個のソースを追加しました。",
    "Added 1 source.": "1 個のソースを追加しました。",
    "You already had %d of them.": "そのうち%d個はすでにあります。",
    "You already had 1 of them.": "そのうち 1 個はすでにあります。",
    "%d more": "ほか%d個",
    "Not added: %@": "追加できなかったもの：%@",
    "News": "ニュース",
    "Show all %d": "%d件すべてを表示",
    "Copy the links": "リンクをコピー",
    "Save as a file": "ファイルとして保存",
    "Import sources": "ソースをインポート",
    "Copy a link that adds it": "このソースを追加するリンクをコピー",
    "Read this source": "このソースを読み込む",
    "Show its news": "ニュースを表示",
    "Paste the links of sources, one under the other, or choose a file with them.":
        "ソースのリンクを 1 行に 1 つずつペーストするか、リンクの入ったファイルを選んでください。",
    "Choose a file": "ファイルを選ぶ",
    "Show %@": "%@ を表示",
    "Read more": "続きを読む",

    // MARK: - JIT: own scripts and Home Screen icons

    "%@ stopped: %@": "%@ が停止しました：%@",
    "In Settings, tap Profile Downloaded, then Install. After that, the icon for %@ is on the Home Screen.":
        "「設定」で「プロファイルがダウンロードされました」をタップし、「インストール」をタップします。すると %@ のアイコンがホーム画面に表示されます。",
    "Safari didn't take the profile. Try again, and tap Allow when Safari asks.":
        "Safari がプロファイルを受け取りませんでした。もう一度試し、Safari にきかれたら「許可」をタップしてください。",
    "LiveContainer's script": "LiveContainer のスクリプト",
    "%@ isn't a script SideInstaller can keep: a .js file up to 512 KB.":
        "%@ は SideInstaller に保存できるスクリプトではありません。512 KB までの .js ファイルにしてください。",
    "%@ isn't a script that can run: %@": "%@ は実行できるスクリプトではありません：%@",
    "Add to the Home Screen": "ホーム画面に追加",
    "Open Safari": "Safari を開く",
    "An icon that opens %@ with JIT, through SideInstaller. Safari asks about a profile: tap Allow, then Done. Then, in Settings, tap Profile Downloaded and Install.":
        "SideInstaller を通して %@ を JIT で開くアイコンです。Safari がプロファイルについてたずねたら「許可」、次に「完了」をタップします。そのあと「設定」で「プロファイルがダウンロードされました」と「インストール」をタップします。",
    "Remove %@?": "%@ を削除しますか？",
    "Apps that use it go back to Auto.": "これを使っているアプリは「自動」に戻ります。",
    "Home Screen icon": "ホーム画面のアイコン",
    "Your own scripts": "自分のスクリプト",
    "JIT scripts made for StikDebug (.js). Pick one in the menu under an app's name.":
        "StikDebug 用に作られた JIT スクリプト（.js）です。アプリ名の下のメニューで選びます。",
    "Import a script": "スクリプトをインポート",
    "With JIT on, as soon as this iPhone's debugger is ready.":
        "JIT をオンにすると、この iPhone のデバッガの準備ができしだい開きます。",

    // MARK: - Mobile Data Mode with Clash Mi

    "No Wi-Fi around? With the free app Clash Mi in place of WireGuard it works on mobile data too: SideInstaller's Settings show how, under Backup connection.":
        "近くに Wi-Fi がありませんか？WireGuard の代わりに無料アプリの Clash Mi を使うと、モバイルデータでも動きます。方法は SideInstaller の「設定」の「予備の接続」にあります。",
    "Use mobile data": "モバイルデータを使う",
    "On mobile data": "モバイルデータ通信中",
    "On mobile data, SideInstaller connects with Mobile Data Mode, which needs a VPN that keeps going in Airplane Mode. WireGuard pauses then; the free app Clash Mi doesn't.":
        "モバイルデータでは、SideInstaller はモバイルデータモードで接続します。これには機内モードでも動き続ける VPN が必要です。WireGuard はそこで一時停止しますが、無料アプリの Clash Mi は止まりません。",
    "Get Clash Mi from the App Store.": "App Store で Clash Mi を入手します。",
    "Tap Add to Clash Mi, then Add there.": "「Clash Mi に追加」をタップし、Clash Mi で「追加」をタップします。",
    "In Clash Mi, pick the profile SideInstaller and connect. Then come back here.":
        "Clash Mi で SideInstaller のプロファイルを選んで接続します。そのあと、ここに戻ってください。",
    "Add to Clash Mi": "Clash Mi に追加",
    "Waiting for Clash Mi to add the profile…": "Clash Mi がプロファイルを追加するのを待っています…",
    "It works on Wi-Fi too. Unlike WireGuard's, this VPN carries all of this iPhone's traffic, which goes on as it is.":
        "Wi-Fi でも使えます。WireGuard の VPN と違い、この iPhone の通信がすべてこの VPN を通りますが、通信はそのまま流れます。",
    "Clash Mi has the profile. Pick SideInstaller in it and connect.":
        "Clash Mi にプロファイルがあります。Clash Mi で SideInstaller を選んで接続してください。",
    "Clash Mi isn't installed on this iPhone.": "Clash Mi はこの iPhone にインストールされていません。",
    "Clash Mi didn't add the profile. Tap Add to Clash Mi, then Add there.":
        "Clash Mi がプロファイルを追加しませんでした。「Clash Mi に追加」をタップし、Clash Mi で「追加」をタップしてください。",

    // MARK: - Proxy

    "Proxy": "プロキシ",
    "The proxy can't be reached. Check its address and port.": "プロキシに接続できません。アドレスとポートを確認してください。",
    "That isn't a proxy of this kind.": "この種類のプロキシではありません。",
    "The proxy refused the user name or password.": "プロキシがユーザ名またはパスワードを拒否しました。",
    "The proxy answers, but the internet can't be reached through it.":
        "プロキシは応答しますが、そこからインターネットに接続できません。",
    "The proxy didn't answer in time.": "プロキシが時間内に応答しませんでした。",
    "The proxy is connected.": "プロキシに接続しました。",
    "The proxy is connected, but %@ doesn't answer through it.": "プロキシに接続しましたが、%@ がプロキシ経由で応答しません。",
    "Use the proxy": "プロキシを使う",
    "For a network that blocks Apple or GitHub. Signing in, the sources and downloads go through it; installing on this iPhone doesn't.":
        "Apple や GitHub を遮断するネットワーク用です。サインイン、ソース、ダウンロードがプロキシを通ります。この iPhone へのインストールは通りません。",
    "Address and port": "アドレスとポート",
    "User name, if it has one": "ユーザ名（ある場合）",
    "Password (unchanged)": "パスワード（変更なし）",
    "Password, if it has one": "パスワード（ある場合）",
    "Connect": "接続",
    "Connecting…": "接続中…",
    "Type its address and port, such as proxy.example.com:8080.":
        "アドレスとポートを入力してください（例：proxy.example.com:8080）。",
    "Remove the proxy": "プロキシを削除",

    // MARK: - About

    "Where taking over App IDs, Apple TV, the Apple Watch and more come from. By barismd, MIT.":
        "App ID の再利用、Apple TV、Apple Watch などの元になったプロジェクト。barismd 作、MIT。",
    "How an app gets to the Apple Watch through the iPhone. By AdminZachary, MIT.":
        "iPhone を通してアプリを Apple Watch に入れる方法。AdminZachary 作、MIT。",

    // MARK: - Certificates iOS refuses, and SideInstaller updating itself

    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. Under Tools › Certificates, revoke the one SideInstaller signs with, then try again: it gets a new one.":
        "このアプリの署名に使った証明書は有効ではないと iOS が報告しています。失効したか、期限が切れています。「ツール › 証明書」で SideInstaller が署名に使う証明書を失効させてから、もう一度お試しください。新しい証明書を取得します。",
    "iOS says your certificate “%@” is no longer valid: it was revoked or has run out. Import another one under Settings › Signing, or pick your Apple ID there.":
        "証明書「%@」は有効ではないと iOS が報告しています。失効したか、期限が切れています。「設定 › 署名」で別の証明書をインポートするか、そこで Apple ID を選んでください。",
    "This app's provisioning profile is banned (0xe8008024), so the device won't install it. Signing it again probably won't help: sign in with another Apple ID.":
        "このアプリのプロビジョニングプロファイルは禁止されているため（0xe8008024）、デバイスにインストールできません。署名し直してもおそらく解決しません。別の Apple ID でサインインしてください。",
    "Your provisioning profile “%@” is banned (0xe8008024), so iOS won't install apps signed with it. Import another certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "プロビジョニングプロファイル「%@」は禁止されているため（0xe8008024）、これで署名したアプリは iOS にインストールできません。「設定 › 署名」で別の証明書とプロファイルをインポートするか、そこで Apple ID を選んでください。",
    "iOS refused your certificate":
        "iOS が証明書を拒否しました",
    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. If this iPhone's date is wrong, set it right and tap Install again. Otherwise revoke the certificate: SideInstaller gets a new one and the install continues. It can't be undone.":
        "このアプリの署名に使った証明書は有効ではないと iOS が報告しています。失効したか、期限が切れています。この iPhone の日付が間違っている場合は、正しく直してからもう一度「インストール」をタップしてください。そうでなければ証明書を失効させてください。SideInstaller が新しい証明書を取得し、インストールを続けます。この操作は取り消せません。",
    "SideInstaller closes when the new version is in place. That's iOS replacing it, not a crash: open it again from the Home Screen.":
        "新しいバージョンに置き換わると SideInstaller は閉じます。iOS が入れ替えているだけで、クラッシュではありません。ホーム画面からもう一度開いてください。",
    "Open it again in a moment.":
        "まもなく開き直せます。",
    "This is the new SideInstaller, version %@. iOS closed the old one to put it in place.":
        "新しい SideInstaller、バージョン %@ です。iOS が入れ替えのために古いほうを閉じました。",
]

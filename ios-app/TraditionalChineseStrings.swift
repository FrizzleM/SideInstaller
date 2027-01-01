import Foundation

/// Traditional Chinese translations (same rules as `spanishStrings`).

let traditionalChineseStrings: [String: String] = [

    // MARK: - Shared

    "Cancel": "取消",
    "Copy": "拷貝",
    "Copy logs": "拷貝日誌",
    "Email": "電子郵件",
    "Password": "密碼",
    "Install": "安裝",
    "Installing": "正在安裝",
    "Cancelling": "正在取消",
    "Installed": "已安裝",
    "Something went wrong": "出了點問題",
    "an app by Frizzle": "由 Frizzle 打造的 App",
    "device": "裝置",

    // MARK: - Welcome

    "I have accepted the": "我已接受",
    "Start": "開始",

    // Pre-iOS 27: the pairing file has to be imported

    "You'll need a pairing file": "你需要一個配對檔案",
    "This iPhone runs iOS %@. Only iOS %@ can pair with itself, so you'll have to make a pairing file on a computer — with jitterbugpair or pymobiledevice3 — and import it in the app. SideInstaller walks you through it.":
        "本機執行 iOS %@。只有 iOS %@ 能與自身配對，因此你需要在電腦上用 jitterbugpair 或 pymobiledevice3 產生配對檔案，再匯入到 App 中。SideInstaller 會逐步引導你。",

    // iOS 27 runs on this iPhone: recommended at setup

    "Update to iOS %@": "更新到 iOS %@",
    "This iPhone can run iOS %@, where SideInstaller works without a computer: the iPhone pairs with itself, so there's no pairing file to make. Update in Settings › General › Software Update.":
        "此 iPhone 可以執行 iOS %@。在該版本上，SideInstaller 無需電腦即可使用：iPhone 會與自身配對，因此無需產生配對檔案。請在「設定 › 一般 › 軟體更新」中更新。",
    "OK": "好",

    // MARK: - Account setup & Settings › Account

    "Sign in with your Apple ID": "使用你的 Apple ID 登入",
    "Don't worry, these are stored locally": "別擔心，這些資訊只儲存在本機",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in.":
        "儲存在本機的鑰匙圈中，僅在登入時傳送給 Apple。",
    "Continue": "繼續",
    "Set this up later": "稍後設定",
    "Add Apple ID": "加入 Apple ID",
    "Edit Apple ID": "編輯 Apple ID",
    "Save": "儲存",
    "Enter the password again to save this Apple ID.": "請再次輸入密碼以儲存此 Apple ID。",
    "Account": "帳號",
    "In use": "使用中",
    "The Apple ID can't be changed while an app is being installed or refreshed.":
        "正在安裝或續簽 App 時，無法更改 Apple ID。",
    "Edit": "編輯",
    "Remove": "移除",
    "No Apple ID saved yet. Add one and SideInstaller will use it for every sign-in.":
        "尚未儲存 Apple ID。加入一個後，SideInstaller 每次登入都會使用它。",
    "Remove this Apple ID?": "移除此 Apple ID？",
    "“%@” and its saved password will be deleted from this iPhone. Nothing changes on your Apple account.":
        "「%@」及其儲存的密碼將從本機刪除。你的 Apple 帳號不會有任何變化。",
    "This iPhone's keychain refused to store the password (error %d), so it's kept only until SideInstaller quits.":
        "本機鑰匙圈拒絕儲存該密碼（錯誤 %d），因此密碼只會保留到 SideInstaller 退出為止。",
    "No Apple ID saved. Add one in Settings › Account.": "尚未儲存 Apple ID。請在「設定 › 帳號」中加入一個。",

    "Add your Apple ID": "加入你的 Apple ID",
    "Open Settings with the gear at the top right.": "點一下右上角的齒輪打開設定。",
    "Under Account, tap “Add Apple ID” and enter your email and password.":
        "在「帳號」一節中點一下「加入 Apple ID」，然後輸入你的電子郵件和密碼。",

    // MARK: - Tabs, Tools menu & two-factor prompt

    "Tools": "工具",

    // MARK: - Tabs & two-factor prompt

    "Pairing": "配對",
    "Certificates": "憑證",
    "Two-Factor Code": "雙重認證驗證碼",
    "6-digit code": "6 位驗證碼",
    "Enter the code Apple just sent to your trusted device.": "請輸入 Apple 剛剛傳送到你受信任裝置的驗證碼。",
    "Enter the code Apple texted to %@.": "輸入 Apple 透過簡訊傳送到 %@ 的驗證碼。",
    "Enter the code Apple texted to your phone.": "輸入 Apple 透過簡訊傳送到你手機的驗證碼。",
    "Apple is calling %@. Enter the code you hear.": "Apple 正在撥打 %@。請輸入你聽到的驗證碼。",
    "Apple is calling your phone. Enter the code you hear.": "Apple 正在撥打你的電話。請輸入你聽到的驗證碼。",
    "Choose how Apple should send your verification code.": "選擇 Apple 傳送驗證碼的方式。",
    "Choose How to Get a Code": "選擇取得驗證碼的方式",
    "Verify": "驗證",
    "Didn't get it?": "沒有收到？",
    "Send a new code to my devices": "向我的裝置傳送新驗證碼",
    "Text me a new code": "透過簡訊給我傳送新驗證碼",
    "Call me again": "再次給我打電話",
    "Send a code to my Apple devices": "向我的 Apple 裝置傳送驗證碼",
    "Text %@": "發簡訊到 %@",
    "Call %@": "撥打 %@",
    "Checking the code…": "正在驗證驗證碼…",
    "Requesting a new code…": "正在請求新驗證碼…",
    "Sending a code to your devices…": "正在向你的裝置傳送驗證碼…",
    "Texting a code to %@…": "正在透過簡訊將驗證碼傳送到 %@…",
    "Calling %@…": "正在撥打 %@…",

    // MARK: - Install tab

    "Update available": "有可用更新",
    "SideInstaller %@ is available — you're on %@.": "SideInstaller %@ 已推出 —— 你目前使用的是 %@。",
    "Get the latest version": "取得最新版本",

    // Release notes (About, the update banner's "What's new")

    "Release notes": "版本附註",
    "What changed in each version, from GitHub.": "來自 GitHub 的各版本更新內容。",
    "New": "新版本",
    "No notes for this version.": "此版本沒有說明。",
    "View on GitHub": "在 GitHub 上檢視",
    "Open on GitHub": "在 GitHub 上開啟",
    "Couldn't load the release notes. Check your connection and try again.": "無法載入版本附註。請檢查網路連線後重試。",
    "GitHub is limiting requests from this network. Try again in a few minutes.":
        "GitHub 正在限制來自此網路的請求。請幾分鐘後重試。",

    "From the website": "從網站安裝",
    "Sign it with your Apple ID": "用你的 Apple ID 簽署",
    "Install it in LiveContainer": "安裝到 LiveContainer",
    "LiveContainer isn't installed on this iPhone.": "這台 iPhone 上沒有安裝 LiveContainer。",
    "Release": "發行管道",
    "Reinstall": "重新安裝",
    "Install %@": "安裝 %@",
    "Custom .ipa": "自訂 .ipa",
    "Import .ipa": "匯入 .ipa",
    "Importing…": "正在匯入…",
    "Replace": "更換",
    "or": "或",
    "Paste a download link": "貼上下載連結",
    "SideInstaller recognizes this as %@ and sets it up just like its own download.":
        "SideInstaller 識別出這是 %@，會像它自己下載的版本一樣完成設定。",
    "Downloading… %d%%": "正在下載… %d%%",
    "Downloading… %@": "正在下載… %@",
    "iOS %@ required": "需要 iOS %@",
    "This iPhone runs iOS %@, which SideInstaller can't install on. Update to iOS %@ or later in Settings › General › Software Update.":
        "此 iPhone 執行的是 iOS %@，SideInstaller 無法在該版本上安裝。請在「設定 › 一般 › 軟體更新」中更新到 iOS %@ 或以上版本。",
    "Pairing code": "配對碼",
    "Type this into the prompt in Settings.": "將它輸入到「設定」中的提示框內。",
    "Install stopped": "安裝已停止",
    "Close": "關閉",
    "Yes": "是",
    "No": "否",
    "Closing this popup will end the process. Are you sure?": "關閉此彈出視窗將終止目前流程。確定要關閉嗎？",
    "Cancel the install?": "要取消安裝嗎？",
    "Success: last steps": "成功：最後幾步",
    "Action needed": "需要操作",
    "Step %@ of %@": "第 %@ 步，共 %@ 步",
    "Show all steps": "顯示所有步驟",
    "Show fewer steps": "收起步驟",

    // MARK: - LocalDevVPN

    "LocalDevVPN isn't connected. Connect it, then try again.": "LocalDevVPN 未連線。請先連接，然後重試。",

    // MARK: - Install steps

    "Check the connection": "檢查連線",
    "Get pairing file": "取得配對檔案",
    "Open the device link": "開啟裝置連線",
    "Sign in to Apple ID": "登入 Apple ID",
    "Download %@": "下載 %@",
    "Use your imported IPA": "使用已匯入的 IPA",
    "Use a custom .ipa instead": "改用自訂 .ipa",
    "Pick an .ipa to install.": "請選擇要安裝的 .ipa。",
    "Signed with the Apple ID and installed as it is, without a pairing file.":
        "用該 Apple ID 簽署後原樣安裝，不附帶配對檔案。",
    "Open %@.": "開啟 %@。",
    "Sign the app": "為 App 簽署",
    "Finish setup": "完成設定",

    // MARK: - Pairing tab

    "Pairing file ready": "配對檔案已就緒",
    "No pairing file": "沒有配對檔案",
    "Pairing file": "配對檔案",
    "Pairing…": "正在配對…",
    "Regenerate": "重新產生",
    "Generate pairing file": "產生配對檔案",
    "Export pairing file": "匯出配對檔案",
    "Pair in Settings": "在「設定」中配對",
    "Install into an app": "安裝到 App",
    "Scanning": "正在掃描",
    "Rescan apps": "重新掃描 App",
    "Scan installed apps": "掃描已安裝的 App",
    "%d supported app installed": "已安裝 %d 個支援的 App",
    "%d supported apps installed": "已安裝 %d 個支援的 App",
    "No supported apps found": "未找到支援的 App",
    "Install an app like SideStore, StikDebug, or Feather first, then rescan.":
        "請先安裝 SideStore、StikDebug 或 Feather 之類的 App，然後重新掃描。",
    "Install pairing": "安裝配對檔案",
    "Pairing file ready. You can export it or install it into an app below.":
        "配對檔案已就緒。你可以匯出，或安裝到下面的某個 App 中。",
    "Pairing file installed into %@.": "配對檔案已安裝到 %@。",
    "Install pairing into all apps": "將配對檔案安裝到所有 App",
    "Installing into all apps": "正在安裝到所有 App",
    "Pairing file installed into all %d apps.": "配對檔案已安裝到全部 %d 個 App。",
    "Couldn't write into %@.": "無法寫入 %@。",
    "Couldn't write into %@. The pairing file went into %@.": "無法寫入 %@。配對檔案已安裝到 %@。",
    "The %@ record isn't a plist dictionary.": "%@ 記錄不是 plist 字典。",

    // Importing a pairing file (required below iOS 27, under Advanced from 27)

    "Import pairing file": "匯入配對檔案",
    "How do I make one?": "怎麼產生？",
    "(Optional)": "（可選）",
    "imported pairing file": "已匯入配對檔案",
    "No pairing file yet — tap “Import pairing file” first.": "還沒有配對檔案 — 請先點一下「匯入配對檔案」。",
    "Pairing file missing — import it first.": "缺少配對檔案 — 請先匯入。",
    "%@ isn't a pairing file. Pick the file your computer made — a .mobiledevicepairing or .plist holding this iPhone's pair record.":
        "%@ 不是配對檔案。請選擇電腦產生的檔案 — 包含本機配對記錄的 .mobiledevicepairing 或 .plist。",
    "iOS %@ can't create its own pairing file — that needs iOS %@. Import one made on a computer under “Pairing file”, then try again.":
        "iOS %@ 無法自行產生配對檔案，那需要 iOS %@。請在「配對檔案」中匯入一個在電腦上產生的檔案，然後重試。",

    // MARK: - Pairing service status

    "not paired": "未配對",
    "connected": "已連線",
    "requesting Local Network…": "正在請求區域網路權限…",
    "Local Network denied": "區域網路權限被拒絕",
    "waiting for device…": "正在等待裝置…",
    "advertising — open Settings › Privacy & Security › Developer Mode":
        "正在廣播 —— 開啟「設定 › 隱私權與安全性 › 開發者模式」",
    "enter PIN %@ in Settings": "在「設定」中輸入 PIN 碼 %@",
    "paired: %@ (%dB)": "已配對：%@（%d B）",
    "failed: empty pairing file": "失敗：配對檔案為空",
    "failed: %@": "失敗：%@",
    "Pairing is already in progress.": "配對已在進行中。",
    "Local Network permission is off. Enable it in Settings › SideInstaller › Local Network, then try again.":
        "區域網路權限已關閉。請在「設定 › SideInstaller › 區域網路」中開啟，然後重試。",
    "Pairing produced an empty file. Make sure you approved the pairing request, then try again.":
        "配對產生了一個空檔案。請確認你已同意配對請求，然後重試。",

    // MARK: - Certificates tab

    "Revoke this certificate?": "撤銷此憑證？",
    "Revoke": "撤銷",
    "Revoking": "正在撤銷",
    "“%@” will be revoked. Apps already signed with it will stop launching on every device. This can't be undone.":
        "「%@」將被撤銷。已用它簽署的 App 將無法在任何裝置上啟動。此操作無法復原。",
    "Refreshing": "正在重新整理",
    "Signing in": "正在登入",
    "Refresh": "重新整理",
    "Load certificates": "載入憑證",
    "%d certificate(s)": "%d 個憑證",
    "No certificates": "沒有憑證",
    "This Apple ID has no development certificates to revoke.": "此 Apple ID 沒有可撤銷的開發憑證。",
    "Expired": "已過期",
    "Expires %@": "%@ 到期",
    "Unnamed certificate": "未命名的憑證",
    "This certificate has no serial number, so it can't be revoked.": "此憑證沒有序號，因此無法撤銷。",

    // Export: the certificate SideInstaller signs with, as a .p12
    "This certificate has no serial number, so it can't be exported.": "此憑證沒有序號，因此無法匯出。",
    "Only the certificate SideInstaller signs with can be exported: the private key of any other stays on the device that asked Apple for it.":
        "只能匯出 SideInstaller 用來簽署的憑證：其他憑證的私密金鑰只儲存在向 Apple 申請它的裝置上。",
    "Couldn't export the certificate: %@": "無法匯出憑證：%@",
    "Export certificate": "匯出憑證",
    "Password (optional)": "密碼（可選）",
    "Export": "匯出",
    "Exporting": "正在匯出",
    "Saves this certificate and its private key as a .p12 file, for another signing app or a computer to sign with. Choose a password, which you'll need to import the file, or leave it empty: signing apps import it without one, but a Mac won't. Keep the file to yourself.":
        "將此憑證及其私密金鑰存為 .p12 檔案，供其他簽署 App 或電腦簽署使用。可以為它設定密碼（匯入檔案時需要輸入），也可以留空：簽署 App 無需密碼即可匯入，但 Mac 不行。請勿將檔案交給他人。",
    "SideInstaller can export only the certificate it signs with, and none of these is it: a certificate's private key stays on the device that asked Apple for it.":
        "SideInstaller 只能匯出它用來簽署的憑證，而這裡沒有：憑證的私密金鑰只儲存在向 Apple 申請它的裝置上。",
    "SideInstaller signs with this one": "SideInstaller 用此憑證簽署",
    "SideInstaller itself is signed with this one": "SideInstaller 本身由此憑證簽署",

    // MARK: - SideStore's certificate (sidestore://certificate)

    "Use SideStore's certificate": "使用 SideStore 的憑證",
    "Checking the certificate": "正在檢查憑證",
    "SideStore opens and sends back its certificate. SideInstaller then signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideStore 會開啟並傳回它的憑證。之後 SideInstaller 也用它簽署，這樣在免費 Apple ID 上兩個 App 都不必撤銷對方的憑證。",
    "Apple won't issue a second signing certificate for this Apple ID. If you're signed in to SideStore with it, SideInstaller can sign with SideStore's certificate too, and nothing is revoked. Otherwise, revoke the one it has: the install then continues, but it can't be undone.":
        "Apple 不會為此 Apple ID 簽發第二個簽署憑證。如果你已用此 Apple ID 登入 SideStore，SideInstaller 也可以用 SideStore 的憑證簽署，無需撤銷任何憑證。否則，請撤銷已有的那個：安裝會繼續，但此操作無法撤回。",
    "If you're signed in to SideStore with this Apple ID, tap “Use SideStore's certificate” above: SideInstaller signs with that one too, and nothing is revoked.":
        "如果你已用此 Apple ID 登入 SideStore，請點一下上方的「使用 SideStore 的憑證」：SideInstaller 也會用它簽署，不會撤銷任何憑證。",
    "SideInstaller signs with “%@” from now on. Nothing was revoked, so the apps already signed with it keep working.":
        "從現在起 SideInstaller 使用「%@」簽署。沒有撤銷任何憑證，因此已用它簽署的 App 會繼續正常執行。",
    "SideInstaller already signs with “%@”.": "SideInstaller 已經在使用「%@」簽署。",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (SideStore may be signed in with a different one). Nothing was changed.":
        "該憑證不屬於此 Apple ID：它已被撤銷，或屬於另一個 Apple ID（SideStore 可能登入了其他 Apple ID）。未做任何更改。",
    "The certificate siboot left isn't one of this Apple ID's: it has been revoked, or siboot signed in with another Apple ID. Nothing was changed.":
        "siboot 留下的憑證不屬於此 Apple ID：它已被撤銷，或 siboot 登入的是另一個 Apple ID。未做任何更改。",
    "The certificate siboot left couldn't be opened with the password it left. Nothing was changed. Install SideInstaller again with siboot to sign with the same certificate.":
        "無法用 siboot 一同留下的密碼開啟它留下的憑證。未做任何更改。要用同一憑證簽署，請用 siboot 重新安裝 SideInstaller。",
    "Couldn't use that certificate: %@": "無法使用該憑證：%@",
    "SideStore isn't installed on this iPhone, so there's no certificate to get from it.":
        "這台 iPhone 上沒有安裝 SideStore，因此無法從中取得憑證。",
    "SideStore didn't send its certificate. If you haven't signed in to SideStore yet, it has none: sign in there with this Apple ID, then try again.":
        "SideStore 沒有發來它的憑證。如果你還沒有登入 SideStore，它就沒有憑證：請先在 SideStore 中用此 Apple ID 登入，然後重試。",
    "Inside LiveContainer, SideStore can't send its certificate back to SideInstaller, and LiveContainer doesn't hold one yet. In LiveContainer's Settings, tap “Import Certificate From SideStore” (sign in to SideStore first if it has no certificate), then try again here.":
        "在 LiveContainer 中，SideStore 無法把憑證傳回 SideInstaller，而 LiveContainer 裡也還沒有憑證。請在 LiveContainer 的 Settings 中點一下「Import Certificate From SideStore」（如果 SideStore 還沒有憑證，請先登入 SideStore），然後回到這裡重試。",
    "The certificate LiveContainer holds for SideStore isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed. If SideStore has made a new one since, tap “Refresh Certificate from SideStore” in LiveContainer's Settings, then try again here.":
        "LiveContainer 為 SideStore 儲存的憑證不屬於此 Apple ID：它已被撤銷，或屬於另一個 Apple ID。未做任何更改。如果 SideStore 之後產生了新憑證，請在 LiveContainer 的 Settings 中點一下「Refresh Certificate from SideStore」，然後回到這裡重試。",
    "SideInstaller takes SideStore's certificate from LiveContainer and signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideInstaller 會從 LiveContainer 取得 SideStore 的憑證，並也用它簽署，這樣在免費 Apple ID 上兩個 App 都不必撤銷對方的憑證。",
    "Sign with this certificate?": "使用此憑證簽署？",
    "A link sent SideInstaller a signing certificate. Only use it if you asked for one: SideInstaller will sign apps with it from now on, in place of its own. It's used only if it's one of your Apple ID's certificates.":
        "某個連結向 SideInstaller 傳送了簽署憑證。只有在你主動請求時才使用：從現在起 SideInstaller 將用它代替自己的憑證為 App 簽署。只有當它是你 Apple ID 的憑證時才會被使用。",
    "Use it": "使用",
    "That link was meant to carry a signing certificate, but what it holds can't be read.":
        "該連結本應包含簽署憑證，但其內容無法讀取。",

    // MARK: - Location tab

    "Location spoofing": "位置模擬",
    "Not simulating": "未模擬",
    "Simulated": "模擬位置",
    "Pick a place": "選擇地點",
    "Search for a place": "搜尋地點",
    "Nothing found for “%@”.": "找不到「%@」的結果。",
    "Set location": "設定位置",
    "Downloading the developer disk image… %d%%": "正在下載開發者磁碟映像檔… %d%%",
    "Setting": "正在設定",
    "Reset to real location": "恢復真實位置",
    "Some apps can tell": "有些 App 能識別",
    "iOS marks a location set this way as simulated, and any app that asks can see that. Attendance apps, banks and some games may refuse it. SideInstaller can't hide the mark: to use one of them, reset to the real location first, then open it again.":
        "iOS 會把這樣設定的位置標記為模擬位置，任何查詢的 App 都能看到。考勤 App、銀行 App 和部分遊戲可能會拒絕它。SideInstaller 無法隱藏這個標記：要使用這類 App，請先恢復真實位置，再重新開啟 App。",
    "Location set to %@.": "位置已設為 %@。",
    "Location reset. The device is using its own again.": "位置已恢復。裝置重新使用自己的位置。",
    "That isn't a valid coordinate.": "該座標無效。",
    "Location session closed — set it up again.": "位置工作階段已關閉 — 請重新設定。",
    "Downloading %@ failed (HTTP %d).": "下載 %@ 失敗（HTTP %d）。",
    "Couldn't build the download URL for %@.": "無法為 %@ 建立下載連結。",

    // Location › saved places and GPX routes.
    "Saved places": "已儲存的地點",
    "Save this place": "儲存此地點",
    "Rename this place": "重新命名此地點",
    "Rename": "重新命名",
    "Name": "名稱",
    "Show on map": "在地圖上顯示",
    "Tap Save under the map to keep the spot under the pin. Tapping a saved place sets it straight away.":
        "點一下地圖下方的「儲存」即可保留圖釘下的位置。點一下已儲存的地點會立即設定該位置。",
    "Play a GPX route": "播放 GPX 路線",
    "Import a GPX, KML or GeoJSON file, or a list of coordinates, and the device moves along it at the speed you pick, then stays at its last point.":
        "匯入 GPX、KML 或 GeoJSON 檔案，或一份座標列表後，裝置會按你選擇的速度沿路線移動，結束後停在最後一個點。",
    "Import GPX file": "匯入 GPX 檔案",
    "Couldn't read %@ as a GPX file.": "無法將 %@ 讀取為 GPX 檔案。",
    "Couldn't read %@ as a route. Import a GPX, KML or GeoJSON file, or one with a latitude and longitude on each line.":
        "無法將 %@ 讀取為路線。請匯入 GPX、KML 或 GeoJSON 檔案，或每行包含一個緯度和經度的檔案。",
    "%@ has no track, route or waypoints in it.": "%@ 中沒有軌跡、路線或航點。",
    "As recorded": "按記錄時間",
    "Walk": "步行",
    "Cycle": "騎車",
    "Drive": "開車",
    "Speed": "速度",
    "Play route": "播放路線",
    "Playing route · %d%%": "正在播放路線 · %d%%",
    "Route paused · %d%%": "路線已暫停 · %d%%",
    "Pause": "暫停",
    "Resume": "繼續",
    "At the end": "到達終點後",
    "Stay there": "停留在終點",
    "Start again": "從頭再來",
    "Go back to the real location": "恢復真實位置",
    "Stop here": "停在此處",
    "%@ of %@": "%@ / %@",
    "Route finished. The device stays at its last point.": "路線已結束。裝置停留在最後一個點。",
    "Route stopped. The device stays where it got to.": "路線已停止。裝置停留在目前所到位置。",
    "Route playback stopped: %@": "路線播放已停止：%@",
    // Location › planned routes (OpenStreetMap).
    "Add stop": "加入停靠點",
    "Add as stop": "加入為停靠點",
    "Plan a route": "規劃路線",
    "Travel by": "交通方式",
    "Goes along each street at its speed limit, from OpenStreetMap. A street without one mapped gets the usual limit for its kind of road.":
        "按 OpenStreetMap 中每條街道的速限行駛。未標註速限的街道採用該類道路的常見速限。",
    "Rides streets and paths a bike can take, at a cycling pace.": "沿腳踏車可通行的街道和小路，以騎車速度前進。",
    "Walks streets and paths at a walking pace.": "沿街道和小路，以步行速度前進。",
    "Start where the device is": "從裝置所在位置出發",
    "Move the map so the pin is on a place, then tap Add stop. Add as many as you like: the route goes to each in order.":
        "移動地圖，讓圖釘落在某個地點上，然後點一下「加入停靠點」。想加多少個都可以：路線會按順序經過每一個。",
    "The device's location": "裝置位置",
    "Stop %d": "停靠點 %d",
    "Clear stops": "清除停靠點",
    "Move up": "上移",
    "Move down": "下移",
    "Find route": "尋找路線",
    "Finding route": "正在尋找路線",
    "Add one more stop to plan a route.": "再加入一個停靠點即可規劃路線。",
    "Routes from OpenStreetMap, © OpenStreetMap contributors":
        "路線來自 OpenStreetMap，© OpenStreetMap 貢獻者",
    "Speed limits are mapped for all of it.": "全程均已標註速限。",
    "Speed limits are mapped for %d%% of it; the rest is estimated.": "%d%% 的路段已標註速限，其餘為估算值。",
    "Average %@": "平均 %@",
    "Speed limit %@": "速限 %@",
    "No speed limit · going %@": "不速限 · 目前 %@",
    "No limit mapped · going %@": "未標註速限 · 目前 %@",
    "Going %@": "目前 %@",
    "No street name": "無名道路",
    "Estimated speed limit %@": "估算速限 %@",
    "No speed limit": "不速限",
    "No route found between these stops. Move them onto roads or paths, or travel another way.":
        "未找到這些停靠點之間的路線。請將它們移到道路或小路上，或換一種交通方式。",
    "A stop is too far from any road or path. Move it closer and try again.":
        "有一個停靠點離道路或小路太遠。請將它移近一些後重試。",
    "Too many stops for the route server. Take some out and try again.":
        "停靠點太多，路線伺服器無法處理。請刪除一些後重試。",
    "That route is too long for the route server. Make it shorter, or split it up.":
        "這條路線對路線伺服器來說太長了。請縮短或分段。",
    "The route server is busy. Try again in a minute.": "路線伺服器繁忙。請一分鐘後重試。",
    "The route server couldn't plan this route (%@).": "路線伺服器無法規劃這條路線（%@）。",

    // MARK: - Entitlements tab

    "Entitlements": "權限",
    "Load apps": "載入 App",
    "%d App ID": "%d 個 App ID",
    "%d App IDs": "%d 個 App ID",
    "No App IDs": "沒有 App ID",
    "This Apple ID hasn't registered any apps yet. Install something with SideInstaller first, then come back.":
        "此 Apple ID 還沒有註冊任何 App。請先用 SideInstaller 安裝一個，然後再回來。",
    "Memory and performance": "記憶體與效能",
    "Other free capabilities": "其他免費能力",
    "Beta": "測試版",
    "Recommended": "推薦",
    "Select all": "全選",
    "None": "取消全選",
    "Value|None": "無",
    "Enable %d selected": "啟用所選的 %d 項",
    "Asking Apple": "正在詢問 Apple",
    "%d of %d enabled": "已啟用 %d/%d",
    "Install the app again for these to take effect.": "重新安裝 App 後這些權限才會生效。",

    // MARK: - Sideloaded apps tab

    "Sideloaded apps": "側載 App",
    "Reading the device": "正在讀取裝置",

    // Refresh all: signing the installed apps again.
    "iOS %@ isn't supported — SideInstaller needs iOS %@ or later.":
        "不支援 iOS %@：SideInstaller 需要 iOS %@ 或以上版本。",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). Under Tools › Certificates, use SideStore's certificate or revoke that one, then refresh again.":
        "Apple 不會為此 Apple ID 簽發簽署憑證：它報告已經存在一個（錯誤 7460）。請在「工具 › 憑證」中使用 SideStore 的憑證或撤銷該憑證，然後重新續簽。",
    "An install is already running. Wait for it to finish, then refresh.": "已有安裝正在進行。請等它完成後再續簽。",
    "Getting ready": "正在準備",
    "Stopping after this app": "將在這個 App 之後停止",
    "Refreshing %@": "正在續簽 %@",
    "Signed by team %@, not the one you're signed in as — refreshing it here would install a second copy.":
        "由團隊 %@ 簽署，與你登入的團隊不同：在這裡續簽會另外安裝一個副本。",
    "Refreshed. Its seven days start again now.": "已續簽。七天從現在重新開始。",
    "Nothing was refreshed.": "沒有續簽任何 App。",
    "Refreshed %d of %d apps.": "已續簽 %d 個 App，共 %d 個。",
    "Refresh all apps?": "續簽所有 App？",
    "Refresh all": "全部續簽",
    "My apps|Refresh": "續簽",
    "%@ will be signed again with your Apple ID and installed over the copy on this device. It keeps its data, and its seven days start over.":
        "%@ 將用你的 Apple ID 重新簽署，並覆蓋安裝到本裝置上的副本。資料會保留，七天重新開始計算。",
    "%d apps will be signed again with your Apple ID and installed over the copies on this device. They keep their data, and their seven days start over.":
        "%d 個 App 將用你的 Apple ID 重新簽署，並覆蓋安裝到本裝置上的副本。資料會保留，七天重新開始計算。",
    "%@ will get a new provisioning profile from Apple, so its seven days start over. If that isn't enough, it's signed and installed again. It keeps its data.":
        "%@ 將從 Apple 取得新的描述檔，七天重新開始計算。如果這樣還不夠，會重新簽署並安裝。資料會保留。",
    "%d apps will get new provisioning profiles from Apple, so their seven days start over. Where that isn't enough, the app is signed and installed again. They keep their data.":
        "%d 個 App 將從 Apple 取得新的描述檔，七天重新開始計算。如果某個 App 這樣還不夠，會重新簽署並安裝。資料會保留。",
    "%@ will be signed again with your certificate and installed over the copy on this device. It keeps its data.":
        "%@ 將用你的憑證重新簽署，並覆蓋安裝到本裝置上的副本。資料會保留。",
    "%d apps will be signed again with your certificate and installed over the copies on this device. They keep their data.":
        "%d 個 App 將用你的憑證重新簽署，並覆蓋安裝到本裝置上的副本。資料會保留。",
    "%d app can be refreshed from this page.": "有 %d 個 App 可以從本頁續簽。",
    "%d apps can be refreshed from this page.": "有 %d 個 App 可以從本頁續簽。",
    "Reload": "重新載入",
    "Waiting": "等待中",
    "In progress": "進行中",
    "Failed": "失敗",
    "%d app here has no IPA in SideInstaller, so it can't be refreshed from this page. Refresh it in whatever installed it, or import its .ipa first.":
        "這裡有 %d 個 App 在 SideInstaller 中沒有對應的 IPA，因此無法從本頁續簽。請在安裝它的 App 裡續簽，或先匯入它的 .ipa。",
    "%d apps here have no IPA in SideInstaller, so they can't be refreshed from this page. Refresh them in whatever installed them, or import their .ipa first.":
        "這裡有 %d 個 App 在 SideInstaller 中沒有對應的 IPA，因此無法從本頁續簽。請在安裝它們的 App 裡續簽，或先匯入它們的 .ipa。",
    "%d app": "%d 個 App",
    "%d apps": "%d 個 App",
    "%d app needs refreshing": "%d 個 App 需要續簽",
    "%d apps need refreshing": "%d 個 App 需要續簽",
    "No sideloaded apps": "沒有側載 App",
    "Nothing on this device was installed with a provisioning profile. App Store apps don't expire, so they aren't listed here.":
        "這台裝置上沒有任何 App 是用描述檔安裝的。App Store 的 App 不會過期，因此不會列在這裡。",
    "No matching profile": "沒有符合的描述檔",
    "Expires today": "今天過期",
    "Expires tomorrow": "明天過期",
    "Expires in %d days — %@": "%d 天後過期 — %@",
    "Expired %@": "已於 %@ 過期",
    "Unused profiles": "未使用的描述檔",
    "Issued to App IDs no installed app is running on, by whichever app or service signed them. iOS keeps each until it runs out.":
        "簽發給了沒有任何已安裝 App 在使用的 App ID，由當時簽署的 App 或服務簽發。iOS 會保留每個描述檔直到其到期。",
    "Older profiles": "較舊的描述檔",
    "Bundle identifier": "套裝識別碼",
    "App ID": "App ID",
    "Version": "版本",
    "Profile name": "描述檔名稱",
    "Team": "團隊",
    "Team ID": "團隊 ID",
    "Issued": "簽發時間",
    "Profile UUID": "描述檔 UUID",
    "Capabilities": "功能",
    "Wildcard App ID — it covers any bundle id under it, and can't carry app-specific capabilities.":
        "萬用字元 App ID：它涵蓋其下的任意 bundle id，因此無法攜帶針對單個 App 的功能。",
    "The device has no provisioning profile for this App ID. The app may already have stopped launching — install it again to fix that.":
        "裝置上沒有這個 App ID 的描述檔。該 App 可能已經無法啟動——重新安裝一次即可解決。",

    // MARK: - Side by Side tool

    // The tool's name is left in English everywhere, as SideStore's is.
    "Side by Side": "Side by Side",
    "Pair with their iPhone": "與對方的 iPhone 配對",
    "Install on their iPhone": "安裝到對方的 iPhone",
    "The iPhone that paired was this one. Pair from their iPhone's Settings instead. To install on this iPhone, use the Install tab.":
        "完成配對的是這台 iPhone。請在對方 iPhone 的「設定」中配對。要安裝到這台 iPhone，請使用「安裝」標籤頁。",
    "Enter the Apple ID to sign with, and its password.": "請輸入用於簽署的 Apple ID 及其密碼。",
    "Wi-Fi is off. Both iPhones have to be on the same Wi-Fi network for this to work.":
        "Wi-Fi 已關閉。兩台 iPhone 必須連接同一個 Wi-Fi 網路才能使用。",
    "The release download wasn't an IPA. GitHub may be returning an error page, so try again in a minute.":
        "下載到的發行版本不是 IPA 檔案。GitHub 可能傳回了錯誤頁面，請過一分鐘再試。",
    "Couldn't download the latest SideInstaller release: %@": "無法下載最新的 SideInstaller 發行版本：%@",
    "No SideInstaller IPA downloaded.": "尚未下載 SideInstaller 的 IPA。",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). One has to be revoked first. Use the Certificates tool if this is the Apple ID saved in Settings › Account, or developer.apple.com signed in as it otherwise.":
        "Apple 不會為此 Apple ID 簽發簽署憑證：它報告已經存在一個（錯誤 7460）。必須先撤銷一個：如果這就是「設定 › 帳號」中儲存的 Apple ID，可用「憑證」工具；否則請用該帳號登入 developer.apple.com 撤銷。",
    "Apple wouldn't register their iPhone with this Apple ID's developer team, so it won't issue a provisioning profile. %@":
        "Apple 未能將對方的 iPhone 註冊到此 Apple ID 的開發團隊，因此不會簽發描述檔。%@",
    "No pair record for their iPhone.": "沒有對方 iPhone 的配對記錄。",
    "The link to their iPhone dropped. Start again.": "與對方 iPhone 的連線已斷開，請重新開始。",
    "Set up someone else's iPhone": "為別人的 iPhone 完成設定",
    "Same Wi-Fi network": "同一個 Wi-Fi 網路",
    "Apple ID to sign with": "用於簽署的 Apple ID",
    "Waiting for them to pair in Settings…": "等待對方在「設定」中配對…",
    "Waiting for them to enter the code…": "等待對方輸入驗證碼…",
    "Pair their iPhone in Settings": "在「設定」中配對對方的 iPhone",
    "Their iPhone won't ask by itself. Pairing starts from its Settings.":
        "對方的 iPhone 不會自己彈出提示，配對要從它的設定開始。",
    "On their iPhone, open Settings › Privacy & Security › Developer Mode.":
        "在對方的 iPhone 上，開啟「設定 › 隱私權與安全性 › 開發者模式」。",
    "Tap “Pair with %@”.": "點一下「與 %@ 配對」。",
    "Enter their iPhone’s passcode if it asks for it.": "如果系統要求，請輸入對方 iPhone 的密碼。",
    "Type the code that appears here into the prompt on their iPhone.":
        "把這裡顯示的驗證碼輸入到對方 iPhone 上的提示框內。",
    "Type this into the prompt on their iPhone.": "將它輸入到對方 iPhone 上的提示框內。",
    "SideInstaller is already waiting for an iPhone to pair with it, from the Install tab, the Pairing page, or an earlier attempt here. Finish that pairing, or close and reopen SideInstaller, then try again.":
        "SideInstaller 已在等待某台 iPhone 與它配對，來自「安裝」標籤頁、「配對」頁面，或這裡之前的一次嘗試。請先完成那次配對，或關閉後重新開啟 SideInstaller，然後重試。",
    "Pairing with their iPhone didn't finish: %@": "與對方 iPhone 的配對未完成：%@",
    "Their iPhone at %@ refused the connection. It only accepts one while Developer Mode is on, and iOS asks to confirm Developer Mode again after every restart: on their iPhone, turn it on under Settings › Privacy & Security › Developer Mode, then try again.":
        "對方位於 %@ 的 iPhone 拒絕了連線。只有開啟開發者模式時它才接受連線，而且每次重新開機後 iOS 都會要求再次確認：請在對方 iPhone 的「設定 › 隱私權與安全性 › 開發者模式」中開啟它，然後重試。",
    "Couldn't reach their iPhone at %@. Check that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "無法連接到位於 %@ 的對方 iPhone。請確認兩台 iPhone 連接的是同一個 Wi-Fi 網路，並確認已在這台 iPhone 的「設定」中為 SideInstaller 開啟區域網路。訪客網路和公共網路通常會阻止裝置之間互相連接。",
    "The link to their iPhone didn't come up: %@": "未能建立與對方 iPhone 的連線：%@",
    "%d%% downloaded": "已下載 %d%%",
    "%d%% uploaded": "已上傳 %d%%",
    "Start the install": "開始安裝",
    "Clear their details": "清除對方的資訊",
    "This iPhone is still paired with theirs. Clearing forgets it.":
        "這台 iPhone 仍與對方的 iPhone 配對。清除後會忘記這次配對。",
    "On their iPhone: Settings › General › VPN & Device Management.":
        "在對方的 iPhone 上：「設定 › 一般 › VPN 與裝置管理」。",
    "Tap the Apple ID under “Developer App”, then tap Trust.":
        "在「開發者 App」下點一下該 Apple ID，然後點一下「信任」。",

    // MARK: - Side by Side, step by step

    "Couldn't download %@: %@": "無法下載 %@：%@",
    "Their iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. They need to delete one, then you can try again.":
        "對方的 iPhone 上已有三個用免費 Apple ID 簽署的 App（已過期的也算），這是 iOS 允許的上限。請對方先刪除一個，然後再試。",
    "%@ is on their iPhone, but its pairing file couldn't be added (%@). Run Side by Side again, or import a pairing file in %@.":
        "%@ 已在對方的 iPhone 上，但無法放入它的配對檔案（%@）。請再執行一次 Side by Side，或在 %@ 中匯入配對檔案。",
    "Get started": "開始",
    "What should go on their iPhone?": "要在對方的 iPhone 上安裝什麼？",
    "Pick one. You can come back for another one later.": "選擇一個。之後可以回來再裝另一個。",
    "Which Apple ID signs it?": "用哪個 Apple ID 簽署？",
    "The app is signed with it, and needs it again every 7 days to keep opening. Use the iPhone owner's.":
        "App 會用這個 Apple ID 簽署，並且每 7 天需要再次用它才能繼續開啟。請使用 iPhone 機主的 Apple ID。",
    "Their Apple ID": "對方的 Apple ID",
    "Recommended: they keep their apps signed with it.": "推薦：對方可以用它讓自己的 App 保持簽署。",
    "My Apple ID": "我的 Apple ID",
    "Only if you'll keep their apps signed yourself: they won't have this Apple ID's password.":
        "僅當你會親自為對方的 App 續簽時才選：對方不會有這個 Apple ID 的密碼。",
    "Used for this install only, and never saved.": "只用於這次安裝，絕不儲存。",
    "Apple may send a code to their devices, so keep their iPhone close.":
        "Apple 可能會向對方的裝置傳送驗證碼，請把對方的 iPhone 放在身邊。",
    "Get their iPhone ready": "準備好對方的 iPhone",
    "Do this on their iPhone, then start.": "在對方的 iPhone 上完成以下步驟，然後開始。",
    "Connect their iPhone to the same Wi-Fi network as this one.":
        "將對方的 iPhone 連接到與這台 iPhone 相同的 Wi-Fi 網路。",
    "Turn on Developer Mode under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "在「設定 › 隱私權與安全性 › 開發者模式」中開啟開發者模式，並在重新開機後確認。",
    "Unlock their iPhone and keep it next to this one.": "解鎖對方的 iPhone，並放在這台 iPhone 旁邊。",
    "Installing %@ on their iPhone": "正在將 %@ 安裝到對方的 iPhone",
    "Waiting for their iPhone…": "正在等待對方的 iPhone…",
    "Looking for their iPhone…": "正在尋找對方的 iPhone…",
    "Handing over the pairing file…": "正在交付配對檔案…",
    "Change details": "更改資訊",
    "%@ is on their iPhone": "%@ 已安裝到對方的 iPhone",
    "Finish on their iPhone": "在對方的 iPhone 上完成",
    "This iPhone no longer keeps a pairing with theirs.": "這台 iPhone 不再保留與對方 iPhone 的配對。",
    "Install another app": "安裝另一個 App",
    "Open SideStore and sign in with the same Apple ID. Its pairing file is already in place.":
        "開啟 SideStore，用同一個 Apple ID 登入。它的配對檔案已經放好了。",
    "Open LiveContainer, go to its Settings tab, and tap “Import Certificate From SideStore”.":
        "開啟 LiveContainer，進入它的 Settings 標籤頁，點一下「Import Certificate From SideStore」。",

    // MARK: - Settings

    "Settings": "設定",
    "Done": "完成",
    "Language": "語言",
    "App language": "App 語言",
    "Main color": "主色",
    "Secondary color": "輔助色",
    "Cards, popups and quiet buttons use a dark shade of it.": "卡片、彈出視窗和次要按鈕會使用它的深色調。",
    "Custom": "自訂",
    "Hex code": "十六進位色碼",
    "Blue": "藍色",
    "Purple": "紫色",
    "Pink": "粉紅色",
    "Red": "紅色",
    "Orange": "橙色",
    "Yellow": "黃色",
    "Green": "綠色",
    "Teal": "藍綠色",
    "Sounds": "聲音",
    "Sound effects": "音效",
    "Auto": "自動",
    // The Tunnel section: starting LocalDevVPN from here.
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic — the device just isn't listening on its pairing port. That port only opens while Developer Mode is on, and iOS asks for it again after every restart: turn it on under Settings › Privacy & Security › Developer Mode, then try again. If it's already on, pair this iPhone again under “Pairing file”.":
        "%@:%d 上有東西拒絕了連線，說明通道是通的，只是裝置沒有在它的配對連接埠上監聽。該連接埠只有在開啟開發者模式時才會開啟，而且每次重新開機後 iOS 都會再次要求確認：請在「設定 › 隱私權與安全性 › 開發者模式」中開啟它，然後重試。如果已經開啟，請在「配對檔案」中重新配對這台 iPhone。",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port: Developer Mode is off. Turn it on under Settings › Privacy & Security › Developer Mode (the iPhone restarts), then try again.":
        "%@:%d 上有東西拒絕了連線，說明通道是通的，但這台 iPhone 沒有在配對連接埠上監聽：開發者模式已關閉。請在「設定 › 隱私權與安全性 › 開發者模式」中開啟它（iPhone 會重新開機），然後重試。",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port, although Developer Mode is on. Pair this iPhone again under “Pairing file”, then try again. If it still fails, restart the iPhone.":
        "%@:%d 上有東西拒絕了連線，說明通道是通的，但儘管開發者模式已開啟，這台 iPhone 仍沒有在配對連接埠上監聽。請在「配對檔案」中重新配對這台 iPhone，然後重試。如果仍然失敗，請重新開機 iPhone。",
    "Start LocalDevVPN when needed": "需要時開啟 LocalDevVPN",
    "Start LocalDevVPN now": "立即啟動 LocalDevVPN",

    "Downloaded IPAs": "已下載的 IPA",
    "%@ used": "已用 %@",
    "imported": "已匯入",
    "No downloaded IPAs. Ones you install from the Install tab are cached here.":
        "還沒有已下載的 IPA。你從「安裝」標籤頁安裝的 IPA 會快取在這裡。",
    "Downloaded %@": "下載於 %@",
    "Added %@": "加入於 %@",
    "Delete this download?": "刪除此下載項目？",
    "Delete": "刪除",
    "“%@” (%@) will be removed. You can download it again any time from the Install tab.":
        "「%@」（%@）將被移除。你隨時可以從「安裝」標籤頁重新下載。",
    "“%@” (%@) will be removed. SideInstaller can still refresh an app installed from it with a new provisioning profile, but can't sign the app again without this file.":
        "「%@」（%@）將被移除。SideInstaller 仍可用新的描述檔為由它安裝的 App 續簽，但沒有這個檔案就無法重新簽署。",
    "Couldn't delete %@: %@": "無法刪除 %@：%@",
    "Server": "伺服器",
    "Custom…": "自訂…",
    "Server URL": "伺服器 URL",
    "Anisette Server": "Anisette 伺服器",
    "Starts with %@": "從 %@ 開始",
    "Auto starts with the server that signed in last, then tries the others, the ones most likely to work first.":
        "「自動」會先使用上次成功登入的伺服器，然後按成功可能性從高到低嘗試其他伺服器。",
    "Only this server is tried. If it fails, so does sign-in: choose Auto to have SideInstaller try the others.":
        "只會嘗試這個伺服器。它失敗時登入也會失敗：選擇「自動」，讓 SideInstaller 嘗試其他伺服器。",
    "Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let SideInstaller try the others when one fails.":
        "只嘗試了在「設定 › Anisette 伺服器」中選擇的伺服器。在那裡選擇「自動」，SideInstaller 就會在一個伺服器失敗時嘗試其他伺服器。",
    "Apple refused the sign-in before checking your password (error -29004, “possible environment mismatch”). It isn't about your Apple ID or your password: Apple didn't accept the device details the anisette server sent. Try again later, pick another server in Settings › Anisette Server, or check for a SideInstaller update.":
        "Apple 在檢查密碼之前就拒絕了登入（錯誤 -29004，「possible environment mismatch」）。這與你的 Apple ID 或密碼無關：Apple 沒有接受 anisette 伺服器傳送的裝置資訊。請稍後再試，在「設定 › Anisette 伺服器」中換一個伺服器，或檢查 SideInstaller 是否有更新。",
    "Device IP": "裝置 IP",
    "Advanced": "進階",
    "Refresh with profiles only": "僅用描述檔續簽",
    "A refresh installs only a new provisioning profile, which saves space and time. When the new profile can't replace the old one, the app is signed and installed again as usual.":
        "續簽時只安裝新的描述檔，省空間也省時間。新描述檔無法替代舊的時，會照常重新簽署並安裝 App。",
    "Refresh links run without asking": "續簽連結無需詢問即可執行",
    "A sideinstaller://refresh link then starts Refresh all as soon as it's opened, so a Shortcuts automation can run it with nobody there. Links that install or import something still ask first.":
        "開啟後，sideinstaller://refresh 連結一打開就會開始「全部續簽」，這樣捷徑的自動化可以在無人操作時執行它。安裝或匯入內容的連結仍會先詢問。",
    "A link asked SideInstaller to refresh every app it can, as Refresh all does. The apps keep their data. To let these links run without asking, for an automation, turn on Settings › Advanced › Refresh links run without asking.":
        "有連結要求 SideInstaller 續簽所有可以續簽的 App，和「全部續簽」一樣。App 會保留資料。若要讓這類連結無需詢問即可執行（用於自動化），請開啟「設定 › 進階 › 續簽連結無需詢問即可執行」。",
    "Clear": "清除",
    "Activity Log (%d)": "活動日誌（%d）",
    "Verbose logging": "詳細日誌",
    "Adds the messages exchanged with iOS to the log, for tracking down a connection problem. Leave it off otherwise, as they quickly fill the log.":
        "將與 iOS 往來的訊息寫入日誌，用於排查連線問題。其他時候請保持關閉，因為這些訊息很快就會佔滿日誌。",

    // Settings › Developer Mode: AMFI requests over the device link.
    "Developer Mode": "開發者模式",
    "Show Developer Mode in Settings": "在設定中顯示開發者模式",
    "Turn on Developer Mode": "開啟開發者模式",
    "Asking this iPhone…": "正在詢問這台 iPhone…",
    "Turn on Developer Mode?": "要開啟開發者模式嗎？",
    "Turn On and Restart": "開啟並重新開機",
    "This iPhone restarts right away. Once you unlock it, tap Turn On in the alert that appears. iOS allows this only while the iPhone has no passcode.":
        "這台 iPhone 會立即重新開機。解鎖後，在彈出的提示中點一下「開啟」。只有在 iPhone 未設定密碼時，iOS 才允許這樣做。",
    "Developer Mode is already on.": "開發者模式已經開啟。",
    "Developer Mode now shows under Settings › Privacy & Security, near the bottom. Turn it on there, and iOS restarts to finish.":
        "開發者模式現在顯示在「設定 › 隱私權與安全性」的底部附近。在那裡開啟它，iOS 會重新開機以完成設定。",
    "Developer Mode is set to turn on, and this iPhone restarts now. Once you unlock it, tap Turn On.":
        "開發者模式即將開啟，這台 iPhone 現在會重新開機。解鎖後，點一下「開啟」。",
    "An install is already running. Wait for it to finish, then try again.": "已有安裝正在進行。請等它完成後再試一次。",
    "iOS turns Developer Mode on from here only while this iPhone has no passcode. Tap “Show Developer Mode in Settings” and turn it on there instead.":
        "只有在這台 iPhone 未設定密碼時，iOS 才能從這裡開啟開發者模式。請點一下「在設定中顯示開發者模式」，然後在設定裡開啟它。",
    "This iPhone didn't take the Developer Mode request: %@": "這台 iPhone 沒有接受開發者模式請求：%@",

    // MARK: - Release channels & downloads

    "Stable": "穩定版",
    "Nightly": "Nightly",

    // Version picker (Advanced)

    "%@ version": "%@ 版本",
    "Latest": "最新",
    "Latest (%@)": "最新（%@）",
    "Couldn't load the other versions: %@": "無法載入其他版本：%@",
    "Try again": "重試",

    "couldn't find the IPA in the %@ %@ release": "在 %@ 管道的 %@ 發行版本中找不到 IPA 檔案",
    "%@ has no %@ release right now": "%@ 目前沒有任何 %@ 發行版本",
    "bad asset URL": "下載資源的 URL 無效",
    "GitHub is rate-limiting this network — it isn't blocked, and the limit clears itself. Try again %@.":
        "GitHub 正在限制此網路的請求頻率 —— 它沒有被封鎖，限制會自動解除。請在%@重試。",
    "GitHub answered HTTP %d%@": "GitHub 傳回了 HTTP %d%@",
    "GitHub isn't serving %@ right now — the repository has been taken down, moved or made private, so there's nothing to download. Nothing is wrong with this iPhone or its network.":
        "GitHub 目前無法提供 %@ —— 該儲存庫已被下架、遷移或設為私有，因此沒有可下載的內容。這台 iPhone 及其網路沒有任何問題。",
    "couldn't reach GitHub: %@": "無法連接到 GitHub：%@",
    "GitHub's answer wasn't release information (%@) — something on this network may have replaced it.":
        "GitHub 的回應不是發行版本資訊（%@）—— 此網路上的某個環節可能取代了它。",
    "what downloaded as %@ isn't an IPA — something on this network returned a page instead, or the transfer stopped partway.":
        "以 %@ 為名下載到的檔案不是 IPA —— 此網路上的某個環節可能傳回了一個網頁，或者傳輸中斷了。",
    "that link answered HTTP %d — it isn't a direct download, or it needs a sign-in.":
        "該連結傳回 HTTP %d — 它不是直接下載連結，或者需要登入。",
    "GitHub has no build of %@'s %@ branch to download right now.":
        "GitHub 目前沒有 %@ 的 %@ 分支建置版本可供下載。",
    "couldn't download %@ through nightly.link, which passes on GitHub's builds: %@":
        "無法透過 nightly.link（轉交 GitHub 建置版本的服務）下載 %@：%@",
    "the %@ build that arrived isn't the file GitHub recorded, so it isn't installed. Try again later.":
        "收到的 %@ 建置版本不是 GitHub 記錄的檔案，因此不會安裝。請稍後重試。",

    // MARK: - Engine failures

    "Two-factor verification was cancelled.": "雙重認證驗證已取消。",
    "Incorrect Apple ID or password. Check your Apple Account email and password, then try again.":
        "Apple ID 或密碼不正確。請檢查你的 Apple 帳號電子郵件和密碼，然後重試。",
    "Apple ID sign-in failed on %@. Error: %@": "在 %@ 上登入 Apple ID 失敗。錯誤：%@",
    "Apple ID sign-in failed on %@. Error via %@: %@": "在 %@ 上登入 Apple ID 失敗。經由 %@ 的錯誤：%@",
    "Apple's sign-in server refused the request (HTTP 503). It isn't your password or the anisette server, so trying more servers won't help. Try again later, or update SideInstaller.":
        "Apple 登入伺服器拒絕了請求（HTTP 503）。這不是你的密碼或 anisette 伺服器的問題，換用其他伺服器也無濟於事。請稍後重試，或更新 SideInstaller。",
    "“%@” makes its anisette data with Apple's Android library, and Apple now refuses to finish signing in through those servers (error -80046), after your password and code. In Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "「%@」使用 Apple 的 Android 程式庫產生 anisette 資料，而 Apple 現在會在你輸入密碼和驗證碼之後，拒絕完成透過這類伺服器的登入（錯誤 -80046）。請在「設定 › Anisette 伺服器」中選擇「自動」，或選擇 Mac 伺服器，例如「SideStore (New)」。",
    "Apple refused to finish signing in (error -80046), even through a Mac anisette server, the kind it still accepted. Try again later, or check for a SideInstaller update.":
        "Apple 拒絕完成登入（錯誤 -80046），即使透過的是它此前仍接受的 Mac anisette 伺服器。請稍後重試，或檢查 SideInstaller 是否有更新。",
    "Apple refused to finish signing in through “%@” (error -80046). It now only accepts sign-ins through anisette servers on its macOS library: in Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "Apple 拒絕完成透過「%@」的登入（錯誤 -80046）。它現在只接受透過使用其 macOS 程式庫的 anisette 伺服器登入：請在「設定 › Anisette 伺服器」中選擇「自動」，或選擇 Mac 伺服器，例如「SideStore (New)」。",
    "Apple won't send a code by text or call to this sign-in, so it was sent to your Apple devices.":
        "Apple 不會為此次登入透過簡訊或電話傳送驗證碼，因此已將驗證碼傳送到你的 Apple 裝置。",
    "Apple didn't confirm sending a code to your Apple devices. If one arrived, enter it; if not, try another way.":
        "Apple 未確認已向你的 Apple 裝置傳送驗證碼。如果收到了，請輸入；如果沒有，請換一種方式。",
    "SideInstaller can't reach Apple's sign-in server (gsa.apple.com), though this iPhone has an internet connection. Something is blocking it: a firewall, a DNS filter or ad blocker, Screen Time content restrictions, or another VPN app. Turn it off or try another network, then try again.":
        "SideInstaller 無法連線 Apple 登入伺服器（gsa.apple.com），但這台 iPhone 已連上網際網路。有東西在攔截它：防火牆、DNS 過濾或廣告攔截工具、螢幕使用時間的內容限制，或其他 VPN App。請將其關閉或換一個網路，然後重試。",
    "SideInstaller can't reach Apple: Cellular Data is turned off for it. Turn SideInstaller on in Settings › Cellular, or join a Wi-Fi network with internet access, then try again.":
        "SideInstaller 無法連線 Apple：它的行動數據已被關閉。請在「設定 › 行動服務」中開啟 SideInstaller，或連接可以上網的 Wi-Fi，然後重試。",
    "SideInstaller can't reach Apple: iOS isn't letting it use Wi-Fi. In Settings › Apps › SideInstaller › Wireless Data, choose WLAN & Cellular Data, then try again.":
        "SideInstaller 無法連線 Apple：iOS 不允許它使用 Wi-Fi。請在「設定 › App › SideInstaller › 無線資料」中選擇「WLAN 與行動數據」，然後重試。",
    "SideInstaller can't reach Apple: a VPN set to carry all traffic is disconnected, so iOS is holding traffic back. Reconnect it, or turn off its kill switch or Connect On Demand, then try again.":
        "SideInstaller 無法連線 Apple：一個設為承載所有流量的 VPN 已斷開，因此 iOS 暫停了網路流量。請重新連線它，或關閉它的斷網保護（kill switch）或隨選連線，然後重試。",
    "SideInstaller can't reach Apple: this iPhone has no internet connection. Connect to Wi-Fi or turn on cellular data, then try again.":
        "SideInstaller 無法連線 Apple：這台 iPhone 沒有連上網際網路。請連接 Wi-Fi 或開啟行動數據，然後重試。",
    "Apple is temporarily limiting sign-ins for this Apple ID or network (HTTP 429). Trying other servers won't help, and every attempt can extend the wait, so leave it a while before signing in again.":
        "Apple 正在暫時限制此 Apple ID 或此網路的登入（HTTP 429）。換用其他伺服器無濟於事，每次嘗試還可能延長等待時間，請過一段時間再登入。",
    "Apple turned this sign-in down before checking the password (error -20970). Check that the Apple ID's email address has no typo. If it's right, the cause is most likely on Apple's side: a new password or more attempts won't help, and too many attempts can lock the account. Try again later.":
        "Apple 在檢查密碼之前就拒絕了這次登入（錯誤 -20970）。請檢查 Apple ID 的電子郵件地址有沒有輸錯。如果沒有輸錯，原因很可能在 Apple 那邊：更改密碼或反覆嘗試都沒有用，而且嘗試次數過多可能會導致帳號被鎖定。請稍後再試。",
    "If you're sure the password is right, Apple may be limiting sign-in attempts: wait a while before trying again.":
        "如果你確定密碼正確，可能是 Apple 正在限制登入嘗試：請過一段時間再試。",
    "Apple has locked this Apple Account for security reasons (error -20209), so every sign-in fails until it's unlocked. Reset its password at iforgot.apple.com, then sign in again with the new password.":
        "出於安全原因，Apple 已鎖定此 Apple 帳號（錯誤 -20209），在解鎖之前每次登入都會失敗。請在 iforgot.apple.com 重設其密碼，然後用新密碼重新登入。",
    "the anisette server": "anisette 伺服器",
    "all %d anisette servers": "全部 %d 個 anisette 伺服器",
    "%d anisette servers (%d skipped)": "%d 個 anisette 伺服器（跳過 %d 個）",
    "Not signed in.": "尚未登入。",
    "No SideStore IPA downloaded.": "尚未下載 SideStore 的 IPA。",
    "Signing failed: %@": "簽署失敗：%@",
    "SideInstaller lost the connection to Apple while signing the app. Nothing is wrong with the app or your Apple ID: check the internet connection, then try again. On mobile data, Wi-Fi is more reliable.":
        "SideInstaller 在簽署 App 時與 Apple 的連線中斷。App 和你的 Apple ID 都沒有問題：請檢查網路連線後重試。使用行動數據時，Wi-Fi 更穩定。",
    "No signed bundle to install.": "沒有可安裝的已簽署套件。",
    "Device link dropped — reconnect.": "與裝置的連線已斷開 —— 請重新連線。",
    "Pairing didn't finish — no pairing file yet.": "配對未完成 —— 還沒有配對檔案。",
    "Pairing file missing — pairing must run first.": "缺少配對檔案 —— 必須先進行配對。",
    "Pairing file missing — generate it first.": "缺少配對檔案 —— 請先產生。",
    "No pairing file yet — tap “Generate pairing file” first.": "還沒有配對檔案 —— 請先點一下「產生配對檔案」。",
    "%@ isn't installed yet — install must run first.": "%@ 尚未安裝 —— 必須先進行安裝。",
    "%@ isn't a valid IPA — the download it came from probably returned an error page, or the copy stopped partway. Replace it and tap Install again.":
        "%@ 不是有效的 IPA —— 多半是下載時傳回了錯誤頁面，或者拷貝中途中斷。請換一個檔案，然後再點一下「安裝」。",
    "%@ isn't an IPA. Pick the .ipa file itself — if it looks right, the download may have saved an error page instead, or stopped partway.":
        "%@ 不是 IPA。請選擇 .ipa 檔案本身；如果看起來沒錯，可能是下載時儲存的是錯誤頁面，或者中途中斷了。",
    "No IPA imported yet. Tap “Import .ipa” and pick one.": "還沒有匯入任何 IPA。請點一下「匯入 .ipa」並選擇一個檔案。",
    "Couldn't import %@: %@": "無法匯入 %@：%@",
    "That isn't a link SideInstaller can download. Paste the whole https:// address the .ipa downloads from.":
        "SideInstaller 無法下載該連結。請貼上 .ipa 的完整 https:// 下載網址。",
    "That link didn't return an IPA. It has to download the file itself — a page that only links to the .ipa, or one that asks you to sign in first, arrives here as a web page.":
        "該連結傳回的不是 IPA。它必須直接下載檔案——只是指向 .ipa 的網頁，或先要求登入的網頁，到這裡都只是一個網頁。",
    "Couldn't download that link: %@": "無法下載該連結：%@",
    "there's nothing to download for a custom IPA — import one first":
        "自訂 IPA 沒有可下載的內容 —— 請先匯入一個檔案",
    "your app": "你的 App",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists, or that a request for one is still pending (error 7460). SideInstaller couldn't reuse the certificate that's already there, so it stopped instead of replacing it. See the steps above.":
        "Apple 不會為此 Apple ID 簽發簽署憑證：它報告已經存在一個憑證，或者仍有一個申請在處理中（錯誤 7460）。SideInstaller 無法重複使用已有的憑證，因此停止了操作，而不是取代它。請參見上面的步驟。",
    " (UDID %@)": " (UDID %@)",
    "Couldn't register this iPhone%@ with your Apple ID's developer team, so Apple won't issue a provisioning profile. %@ — see the steps above.":
        "無法將此 iPhone%@ 註冊到你 Apple ID 的開發者團隊，因此 Apple 不會簽發描述檔。%@ —— 請參見上面的步驟。",
    "Then come back here — this continues automatically.": "然後回到這裡 —— 接下來會自動繼續。",
    "Import an .ipa first": "請先匯入一個 .ipa",
    "Tap “Import .ipa” above and pick the file — it can live anywhere the Files app can reach, including iCloud Drive or a USB drive.":
        "點一下上方的「匯入 .ipa」並選擇檔案 —— 檔案可以放在「檔案」App 能存取的任何位置，包括 iCloud 雲碟或隨身碟。",
    "Or paste a direct download link under that button, and SideInstaller fetches the .ipa itself.":
        "或者在該按鈕下方貼上直接下載連結，SideInstaller 會自己把 .ipa 取回來。",
    "Or open the Files app, press and hold the .ipa, tap Share, and pick SideInstaller — that hands the file over without the picker.":
        "或者開啟「檔案」App，長按該 .ipa，點一下「分享」並選擇 SideInstaller——這樣檔案不經過選擇器就能交過來。",
    "Or copy it into Files › On My iPhone › SideInstaller, where SideInstaller also finds it.":
        "也可以把它拷貝到「檔案 › 我的 iPhone › SideInstaller」，SideInstaller 同樣能找到。",
    "This is the way in where GitHub is blocked: fetch the IPA on any device, bring it over, and install it here.":
        "在 GitHub 被封鎖的地區，這就是可行的辦法：在任何裝置上取得 IPA，帶過來，然後在這裡安裝。",
    "Bring the .ipa yourself": "自行提供 .ipa",
    "%@ can't be downloaded while its GitHub repository is offline. The other apps still install as usual.":
        "%@ 的 GitHub 儲存庫停用期間無法下載。其他 App 仍可照常安裝。",
    "To install it anyway, get its .ipa from somewhere you trust, name it %@, and copy it into Files › On My iPhone › SideInstaller.":
        "如果仍想安裝，請從你信任的來源取得它的 .ipa，命名為 %@，然後拷貝到「檔案 › 我的 iPhone › SideInstaller」。",
    "Then tap Install again — SideInstaller uses your file instead of downloading one.":
        "然後再點一下「安裝」—— SideInstaller 會使用你的檔案，而不再下載。",
    "Tap “Get the .ipa” below and save the file, or download it on another device and bring it over.":
        "點一下下方的「取得 .ipa」並儲存檔案，或者在另一台裝置上下載後再傳到這台 iPhone。",
    "Back in SideInstaller, pick Custom .ipa under Install, tap “Import .ipa” and choose the file. SideInstaller recognizes %@ and sets it up just like its own download.":
        "回到 SideInstaller，在「安裝」下選擇「自訂 .ipa」，點一下「匯入 .ipa」並選取該檔案。SideInstaller 會識別出 %@，並像它自己下載的版本一樣完成設定。",
    "Get the .ipa": "取得 .ipa",
    "That code didn't match": "驗證碼不符",
    "Tap “Pair with SideInstaller” again for a new code.": "再點一下「與 SideInstaller 配對」以取得新的驗證碼。",
    "In Settings, tap “Pair with SideInstaller” again.": "在「設定」中，再點一下「與 SideInstaller 配對」。",
    "Type the new 6-digit code SideInstaller shows you. It isn’t your iPhone’s passcode, and the old code no longer works.":
        "輸入 SideInstaller 顯示的新 6 位驗證碼。它不是你的 iPhone 密碼，舊的驗證碼已失效。",
    "Pair this iPhone in Settings": "在「設定」中配對此 iPhone",
    "Open the Settings app, then go to Privacy & Security › Developer Mode.":
        "開啟「設定」App，然後進入「隱私權與安全性 › 開發者模式」。",
    "Tap “Pair with SideInstaller”.": "點一下「與 SideInstaller 配對」。",
    "Enter your iPhone’s passcode if it asks for it.": "如果系統要求，請輸入你的 iPhone 密碼。",
    "Come back to SideInstaller, read the code it shows you, then type that same code into the prompt in Settings.":
        "回到 SideInstaller，檢視它顯示給你的驗證碼，然後把相同的驗證碼輸入到「設定」中的提示框內。",
    "Type the code that appears at the top of the screen into the prompt in Settings. If none appears, come back to SideInstaller to read it.":
        "將螢幕頂部顯示的驗證碼輸入到「設定」中的提示框內。如果沒有顯示，請回到 SideInstaller 檢視。",
    "Allow notifications when SideInstaller asks: that's how the pairing code reaches you in Settings.":
        "當 SideInstaller 詢問時，請允許通知：配對碼會透過通知顯示在「設定」中。",

    // The pairing Live Activity
    "Privacy & Security › Developer Mode › Pair with SideInstaller":
        "隱私權與安全性 › 開發者模式 › 與 SideInstaller 配對",
    "Paired": "已配對",
    "Tap to return to SideInstaller.": "點一下以返回 SideInstaller。",

    // The install's progress outside the app
    "Installing %@": "正在安裝 %@",
    "Paused": "已暫停",
    "Open SideInstaller to finish the install.": "開啟 SideInstaller 以完成安裝。",
    "Check the App IDs it needs, then tap Install.": "檢視所需的 App ID，然後點一下「安裝」。",
    "Tap Trust": "點一下「信任」",
    "Unlock this iPhone and tap Trust when it asks.": "解鎖此 iPhone，並在詢問時點一下「信任」。",

    "A signing certificate already exists": "已存在簽署憑證",
    "Apple returned error 7460: this Apple ID already has an iOS development certificate, or a request for one is still pending.":
        "Apple 傳回錯誤 7460：此 Apple ID 已有一個 iOS 開發憑證，或者有一個申請仍在處理中。",
    "SideInstaller couldn't reuse it. That happens when the certificate was issued somewhere else — AltStore, SideStore, Sideloadly or Xcode on another device — so the private key it needs isn't on this iPhone.":
        "SideInstaller 無法重複使用它。當憑證是在別處簽發時就會這樣——另一台裝置上的 AltStore、SideStore、Sideloadly 或 Xcode——所需的私密金鑰並不在這台 iPhone 上。",
    "Use “Revoke and retry” above, or open Certificates in the Tools tab, tap “Load certificates”, and revoke it there.":
        "使用上方的「撤銷並重試」，或在「工具」標籤頁中開啟「憑證」，點一下「載入憑證」，在那裡撤銷它。",
    "Revoking is permanent: every app already signed with that certificate stops launching, on every device.":
        "撤銷後無法復原：所有已用該憑證簽署的 App 都將無法啟動，在所有裝置上都是如此。",
    "Alternatively, sign in with a different (or spare) Apple ID above, then tap Install again.":
        "或者，在上面用另一個（或備用的）Apple ID 登入，然後再點一下「安裝」。",

    // MARK: - Guide cards

    // Guide: reset a locked Apple Account

    "Reset your Apple Account password": "重設你的 Apple 帳號密碼",
    "Apple has locked this Apple Account for security reasons, often after too many sign-in attempts. Every sign-in fails until it's unlocked, so tapping Install again won't help yet.":
        "出於安全原因，Apple 已鎖定此 Apple 帳號，通常是因為登入嘗試次數過多。在解鎖之前每次登入都會失敗，所以現在再點一下「安裝」也沒有用。",
    "Open iForgot, enter this Apple Account's email, and follow Apple's steps to unlock it and reset its password.":
        "開啟 iForgot，輸入此 Apple 帳號的電子郵件，然後按照 Apple 的步驟解鎖並重設密碼。",
    "Back in SideInstaller, open Settings › Account, swipe left on this Apple ID, tap Edit, and enter the new password.":
        "回到 SideInstaller，開啟「設定 › 帳號」，在此 Apple ID 上向左滑動，點一下「編輯」，然後輸入新密碼。",
    "Then tap Install again.": "然後再點一下「安裝」。",
    "Open iForgot": "開啟 iForgot",
    "Apple won't let this Apple Account use developer services because of its owner's age (error 1102). Sign in with an adult's Apple Account instead.":
        "由於帳號持有人的年齡，Apple 不允許此 Apple 帳號使用開發者服務（錯誤 1102）。請改用成年人的 Apple 帳號登入。",
    "This Apple ID has no App IDs left (error 9120). A free Apple ID can register 10 a week, and each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "此 Apple ID 已沒有可用的 App ID（錯誤 9120）。免費 Apple ID 每週可註冊 10 個，每個會佔用 7 天，所以請等一些過期，或用另一個 Apple ID 登入。",
    "This iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. Delete one of them, then try again.":
        "此 iPhone 上已有三個用免費 Apple ID 簽署的 App，這是 iOS 允許的上限，已過期的也算在內。刪除其中一個後再試一次。",
    "This Apple Account can't sign apps": "此 Apple 帳號無法簽署 App",
    "Apple only lets adults use the developer services SideInstaller signs apps with, and it reports that this Apple Account belongs to someone younger (error 1102).":
        "Apple 只允許成年人使用 SideInstaller 用來簽署 App 的開發者服務，而它顯示此 Apple 帳號屬於未成年人（錯誤 1102）。",
    "Sign in with an adult's Apple Account instead: open Settings › Account and add it there.":
        "請改用成年人的 Apple 帳號登入：開啟「設定 › 帳號」並在那裡加入。",
    "Apple won't let this Apple Account use developer services until its email address is verified (error 2160). Verify it at account.apple.com, then try again.":
        "在電子郵件地址通過驗證之前，Apple 不允許此 Apple 帳號使用開發者服務（錯誤 2160）。請在 account.apple.com 驗證後再試。",
    "Verify your Apple Account's email": "驗證你的 Apple 帳號電子郵件",
    "Apple won't let this Apple Account sign apps until its email address is verified (error 2160). Signing in again or through another anisette server won't change that.":
        "在電子郵件地址通過驗證之前，Apple 不允許此 Apple 帳號簽署 App（錯誤 2160）。重新登入或換用其他 anisette 伺服器都無法改變這一點。",
    "Sign in at account.apple.com with this Apple Account and verify its email address when Apple asks. Apple sends the code or link to that address, so check its spam folder too.":
        "用此 Apple 帳號登入 account.apple.com，並在 Apple 提示時驗證電子郵件地址。Apple 會把驗證碼或連結傳送到該地址，也請檢查垃圾郵件檔案夾。",
    "Open Apple Account": "開啟 Apple 帳號",
    "No App IDs left this week": "本週已沒有可用的 App ID",
    "Every app SideInstaller signs needs an App ID, which its extensions share. A free Apple ID can register 10 a week, and each one counts for 7 days.":
        "SideInstaller 簽署的每個 App 都需要一個 App ID，其延伸功能共用這個 App ID。免費 Apple ID 每週可註冊 10 個，每個會佔用 7 天。",
    "They can't be deleted sooner. Wait until some expire, then tap Install again.":
        "它們無法提前刪除。等一些過期後，再點一下「安裝」。",
    "Or sign in with a different (or spare) Apple ID in Settings › Account, then tap Install again.":
        "或者在「設定 › 帳號」中用另一個（或備用的）Apple ID 登入，然後再點一下「安裝」。",
    "Three sideloaded apps already": "已有三個側載 App",
    "iOS allows three apps signed with a free Apple ID on an iPhone at a time, and it refused a fourth.":
        "iOS 只允許一台 iPhone 同時安裝三個用免費 Apple ID 簽署的 App，因此拒絕了第四個。",
    "Expired apps count too. Delete one you no longer need from the Home Screen.":
        "已過期的 App 也算在內。從主畫面刪除一個不再需要的 App。",
    "Not on the Home Screen? Tools › Sideloaded apps lists them all. Delete it from the App Library, or in Settings › General › iPhone Storage.":
        "不在主畫面上？「工具 › 側載 App」會列出全部。從 App 資料庫刪除，或在「設定 › 一般 › iPhone 儲存空間」中刪除。",

    // Guide: import a pairing file

    "Import a pairing file": "匯入配對檔案",
    "iOS %@ is the first version an iPhone can pair with itself on. On this one the pairing file has to be made on a computer.":
        "iOS %@ 是 iPhone 能與自身配對的第一個版本。在本機上，配對檔案必須在電腦上產生。",
    "On a Mac, Windows PC or Linux box, plug this iPhone in, trust the computer, and run jitterbugpair (or “pymobiledevice3 lockdown pair”).":
        "在 Mac、Windows 電腦或 Linux 上接上本機，選擇信任該電腦，然後執行 jitterbugpair（或「pymobiledevice3 lockdown pair」）。",
    "Send the file it writes — a .mobiledevicepairing or .plist — to this iPhone, by AirDrop, iCloud Drive or a cable.":
        "透過 AirDrop、iCloud 雲碟或傳輸線，把產生的檔案（.mobiledevicepairing 或 .plist）傳到本機。",
    "Come back here, tap “Import pairing file”, and pick it. Everything after that works as it does on iOS %@.":
        "回到這裡，點一下「匯入配對檔案」並選中它。之後的步驟與 iOS %@ 上完全一致。",
    "Get jitterbugpair": "取得 jitterbugpair",
    "Get idevice_pair": "取得 idevice_pair",
    "Make a remote pairing file": "產生「Remote pairing」配對檔案",
    "Come back here, tap “Replace” on the Pairing file card, and pick it.":
        "回到這裡，在「配對檔案」卡片上點一下「更換」，然後選中它。",
    "On a Mac, Windows PC or Linux box, open idevice_pair, plug this iPhone in, and tap Trust if it asks. Pick it, choose “Remote pairing”, click “Create”, and keep this iPhone unlocked until it's done.":
        "在 Mac、Windows 電腦或 Linux 上開啟 idevice_pair，接上本機，如有提示就點一下「信任」。選中本機，選擇「Remote pairing」，按一下「Create」，在完成前保持本機解鎖。",
    "Click “Save to file…” and send the file to this iPhone, by AirDrop, iCloud Drive or a cable. A pairing file exported from iLoader works too.":
        "按一下「Save to file…」，再透過 AirDrop、iCloud 雲碟或傳輸線把檔案傳到本機。從 iLoader 匯出的配對檔案也可以用。",

    // MARK: - Revoke-and-retry (Apple error 7460)

    "A certificate already exists": "已存在憑證",
    "Apple won't issue a second signing certificate for this Apple ID. Revoking the one it already has lets the install continue — but it can't be undone.":
        "Apple 不會為此 Apple ID 簽發第二個簽署憑證。撤銷已有的那個可以讓安裝繼續——但此操作無法撤回。",
    "Loading certificates": "正在載入憑證",
    "Revoke and retry": "撤銷並重試",
    "Which certificate should be revoked?": "要撤銷哪個憑證？",
    "Apple reports a certificate on this Apple ID, but none came back in the list. It may be a request that's still pending — wait a few minutes and tap Install again.":
        "Apple 報告此 Apple ID 上有憑證，但傳回的列表是空的。可能是仍在處理中的申請——請等幾分鐘後再點一下「安裝」。",
    "Every app already signed with the certificate you pick will stop launching, on every device — including apps installed by AltStore, SideStore, or a computer. This can't be undone. The install retries straight afterwards.":
        "所有已用你選擇的憑證簽署的 App 都將無法啟動，在所有裝置上都是如此——包括透過 AltStore、SideStore 或電腦安裝的 App。此操作無法撤回。安裝會緊接著重試。",
    " (expired)": "（已過期）",
    " (signed SideInstaller)": "（SideInstaller 由它簽署）",
    "Revoking the certificate SideInstaller itself is signed with stops it from opening too, until it's installed again.":
        "撤銷 SideInstaller 自身所用的簽署憑證後，SideInstaller 也將無法開啟，直到重新安裝。",

    "Couldn't register this device": "無法註冊此裝置",
    "Your Apple ID has hit its limit of registered devices. Free accounts can only register a handful of devices per year and can't remove old ones until the year resets.":
        "你的 Apple ID 已達到註冊裝置數量的上限。免費帳號每年只能註冊少量裝置，並且在年度重置之前無法移除舊裝置。",
    "Easiest fix: put a different (or spare) Apple ID in the fields above, then tap Install again.":
        "最簡單的解決辦法：在上面的輸入框中填入另一個（或備用的）Apple ID，然後再點一下「安裝」。",
    "SideInstaller couldn't add this iPhone to your Apple ID's developer team automatically. Tapping Install again often works — Apple's developer service is sometimes briefly unavailable.":
        "SideInstaller 無法自動將此 iPhone 加入你 Apple ID 的開發者團隊。再點一下「安裝」通常就能成功 —— Apple 的開發者服務有時會暫時無法使用。",
    "If it keeps failing, add the device by hand. Its UDID is:": "如果一直失敗，請手動加入該裝置。它的 UDID 是：",
    "Paste that into the “Register a Device” form in the Apple Developer portal (this requires a paid Apple Developer account), then tap Install again.":
        "把它貼上到 Apple Developer 入口網站中的「Register a Device」表單裡（這需要付費的 Apple Developer 帳號），然後再點一下「安裝」。",
    "Open device list": "開啟裝置列表",

    "Last step: trust %@": "最後一步：信任 %@",
    "Open Settings › General › VPN & Device Management.": "開啟「設定 › 一般 › VPN 與裝置管理」。",
    "Tap your Apple ID under “Developer App”, then tap Trust.":
        "在「開發者 App」下點一下你的 Apple ID，然後點一下「信任」。",
    "Open %@ from your Home Screen — you're done.": "從主畫面開啟 %@ —— 就大功告成了。",

    "Import the certificate into LiveContainer": "將憑證匯入 LiveContainer",
    "Open LiveContainer from your Home Screen.": "從主畫面開啟 LiveContainer。",
    "Tap the Settings tab.": "點一下 Settings 標籤頁。",
    "Tap “Import Certificate From SideStore”.": "點一下「Import Certificate From SideStore」。",
    "Wrong device IP": "裝置 IP 有誤",
    "If you changed LocalDevVPN's addresses, copy its Device IP here — including the /32, if it shows one.":
        "若你改過 LocalDevVPN 的位址，請把它的 Device IP 拷貝到這裡——如果末尾帶 /32，一併保留即可。",

    // MARK: - About

    "About": "關於",
    "Version %@ (%@)": "版本 %@ (%@)",
    "SideInstaller installs SideStore and LiveContainer straight onto your iPhone, with no PC involved.":
        "SideInstaller 直接把 SideStore 和 LiveContainer 裝到你的 iPhone 上，全程不需要電腦。",

    "Links": "連結",
    "Source code": "原始碼",
    "Support the project": "支持這個專案",
    "Crypto": "加密貨幣",
    "Donation wallets for Bitcoin, Ethereum and Solana.": "比特幣、以太坊和 Solana 的捐贈錢包。",
    "Crypto donations": "加密貨幣捐贈",
    "Donations are entirely optional. They don't buy anything, unlock any feature or get you anything in return; they're just a way to say thanks if SideInstaller has helped you.":
        "捐贈完全自願。捐贈不會購買任何東西，不會解鎖任何功能，也不會帶來任何回報；這只是在 SideInstaller 幫到你時表達感謝的一種方式。",
    "Coin": "幣種",
    "Network: %@": "網路：%@",
    "QR code for the %@ address": "%@ 地址的 QR Code",
    "Copied": "已拷貝",
    "Send each coin only on the network shown. Crypto sent on another network can't be recovered.":
        "每種幣請只透過所示網路傳送。透過其他網路傳送的加密貨幣將無法找回。",

    "Developers": "開發者",
    "Special thanks": "特別感謝",
    "For idevice, the library SideInstaller talks to your iPhone through. None of this exists without it.":
        "感謝 idevice——SideInstaller 正是透過這個程式庫與你的 iPhone 通訊的。沒有它，這一切都不會存在。",
    "For the support, and for spotting the bugs that got fixed because of it.":
        "感謝一路以來的支援，以及發現了那些因此得到修復的問題。",
    "For the Japanese translation.": "感謝提供日語翻譯。",
    "For the Korean translation.": "感謝提供韓語翻譯。",
    "For the Turkish translation.": "感謝提供土耳其語翻譯。",

    "Built with": "基於以下專案",
    "The open source work this app is built on:": "這個 App 所依賴的開放原始碼成果：",
    "Pairing, the tunnel and the install itself. By jkcoxson, MIT.":
        "配對、通道以及安裝本身，由 jkcoxson 開發，MIT 授權。",
    "Apple ID sign in, certificates and signing on the device. By nab138, MIT.":
        "Apple ID 登入、憑證與本機簽署，由 nab138 開發，MIT 授權。",
    "The code signer isideload uses for each app. By Dadoum, LGPL-2.1.":
        "isideload 用來為每個 App 簽署的程式碼簽署工具，由 Dadoum 開發，LGPL-2.1 授權。",
    "The sideloading app this installs for you.": "本 App 為你安裝的側載 App。",
    "Runs sideloaded apps without spending an app slot on each one.": "執行側載 App，而不必為每個 App 佔用一個名額。",
    "The developer disk image location spoofing mounts. Mirrored by doronz88.":
        "位置模擬所掛載的開發者磁碟映像檔，由 doronz88 提供鏡像。",


    // MARK: - Madeira

    "%@ needs iOS %@ or later. This iPhone runs iOS %@.":
        "%@ 需要 iOS %@ 或以上版本。這台 iPhone 執行的是 iOS %@。",
    "%@ needs iOS %@ or later. Their iPhone runs iOS %@.":
        "%@ 需要 iOS %@ 或以上版本。對方的 iPhone 執行的是 iOS %@。",
    "Open Madeira from your Home Screen.": "從主畫面開啟 Madeira。",
    "In its setup, under “Set up JIT”, pick “In-app with pairing file”: SideInstaller already put the file there, so tap “Continue”.":
        "在它的設定流程中，在「Set up JIT」下選擇「In-app with pairing file」：SideInstaller 已經把檔案放進去了，點一下「Continue」即可。",
    "In its setup, under “Set up JIT”, pick how this iPhone gets JIT.":
        "在它的設定流程中，在「Set up JIT」下選擇這台 iPhone 獲得 JIT 的方式。",
    "Its signing lasts 7 days. Before they run out, refresh it here under Tools › Sideloaded apps.":
        "它的簽署有效期為 7 天。到期前，請在這裡的「工具 › 側載 App」中續簽。",
    "This pairing file has no RPPairing record, the only kind %@ reads.":
        "這個配對檔案沒有 RPPairing 記錄，而 %@ 只讀取這一種。",
    "Runs Windows PC games on your iPhone. By Will Faust, GPL-3.0.":
        "在你的 iPhone 上執行 Windows 電腦遊戲，由 Will Faust 開發，GPL-3.0 授權。",

    // MARK: - App ID cost

    "App IDs for this app": "此 App 所需的 App ID",
    "Cost": "消耗",
    "Left now": "目前剩餘",
    "Left after": "安裝後剩餘",
    "New App IDs": "新 App ID",
    "This Apple ID doesn't have enough App IDs left: this app needs %d, and %d are left. Each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "此 Apple ID 剩餘的 App ID 不夠：此 App 需要 %d 個，只剩 %d 個。每個會佔用 7 天，請等一些過期，或改用其他 Apple ID 登入。",
    "The next one frees up on %@.": "下一個將於 %@ 釋放。",
    "Your Apple ID already has every App ID this app needs, so installing it uses none.":
        "你的 Apple ID 已擁有此 App 需要的所有 App ID，安裝它不會消耗任何 App ID。",
    "Signing registers one App ID for the app, and its extensions share it. It counts for 7 days.":
        "簽署時只為 App 註冊一個 App ID，其延伸功能共用它。它會佔用 7 天。",
    "This Apple ID can register %d a week.": "此 Apple ID 每週可註冊 %d 個。",

    // MARK: - Links (sideinstaller://install, sideinstaller://pairingFile)

    "Install from a link?": "從連結安裝？",
    "Download and install": "下載並安裝",
    "SideInstaller will download this .ipa, then sign it with your Apple ID and install it. Only go ahead if you trust where the link came from.":
        "SideInstaller 將下載此 .ipa，用你的 Apple ID 簽署後安裝。只有在你信任該連結來源時才繼續。",
    "It replaces %@, the custom .ipa you have now.": "它會取代你目前的自訂 .ipa %@。",
    "Use SideStore's pairing file?": "使用 SideStore 的配對檔案？",
    "Import this pairing file?": "匯入此配對檔案？",
    "Import": "匯入",
    "SideStore sent back the pairing file it has. SideInstaller will connect to this iPhone with it.":
        "SideStore 已傳回它現有的配對檔案。SideInstaller 將用它連接這台 iPhone。",
    "A link sent SideInstaller a pairing file. Only import it if you asked for one: SideInstaller will connect to this iPhone with it.":
        "某個連結向 SideInstaller 傳送了配對檔案。只有在你主動請求時才匯入：SideInstaller 將用它連接這台 iPhone。",
    "It replaces %@.": "它會取代 %@。",
    "It replaces the pairing file in use now.": "它會取代目前使用的配對檔案。",
    "Get it from SideStore": "從 SideStore 取得",
    "SideStore opens and sends back the pairing file it has.": "SideStore 會開啟並傳回它現有的配對檔案。",
    "SideStore isn't installed on this iPhone, so there's no pairing file to get from it.":
        "這台 iPhone 上沒有安裝 SideStore，因此無法從中取得配對檔案。",
    "SideInstaller takes the pairing file LiveContainer's built-in SideStore has.":
        "SideInstaller 會讀取 LiveContainer 內建 SideStore 現有的配對檔案。",
    "This is the pairing file LiveContainer's built-in SideStore has. SideInstaller will connect to this iPhone with it.":
        "這是 LiveContainer 內建 SideStore 現有的配對檔案。SideInstaller 將用它連接這台 iPhone。",
    "In LiveContainer's Multitask Mode, SideInstaller can't open the built-in SideStore's files. Open SideInstaller in LiveContainer without Multitask Mode, then try again, or tap “Import pairing file” and pick the file your computer made.":
        "在 LiveContainer 的多工模式下，SideInstaller 無法開啟內建 SideStore 的檔案。請在 LiveContainer 中不使用多工模式開啟 SideInstaller，然後重試；或者點一下「匯入配對檔案」，選擇電腦產生的檔案。",
    "Inside LiveContainer, SideStore can't send its pairing file back to SideInstaller, and LiveContainer's built-in SideStore has none that SideInstaller can use. Tap “Import pairing file” and pick the file your computer made, or import one into SideStore first, then try again here.":
        "在 LiveContainer 中，SideStore 無法把配對檔案傳回給 SideInstaller，而 LiveContainer 內建的 SideStore 也沒有 SideInstaller 能用的配對檔案。請點一下「匯入配對檔案」，選擇電腦產生的檔案；或者先把配對檔案匯入 SideStore，然後回到這裡重試。",
    "That install link has no .ipa in it. It needs ?url= followed by the https:// address the .ipa downloads from.":
        "該安裝連結中沒有 .ipa。它需要 ?url= 後跟下載 .ipa 的 https:// 網址。",
    "That link was meant to carry a pairing file, but what it holds can't be read.":
        "該連結本應包含配對檔案，但其內容無法讀取。",
    "That link carries a file, but it isn't a pairing file.": "該連結包含一個檔案，但不是配對檔案。",

    // MARK: - Report a problem

    "Report a problem": "報告問題",
    "Report this problem": "報告此問題",
    "Opens a GitHub issue with this app's details, its log and crash logs.":
        "在 GitHub 上新建 Issue，附帶本 App 的詳細資訊、日誌和當機日誌。",
    "What happened?": "發生了什麼？",
    "What were you doing, and what went wrong?": "你當時在做什麼，出了什麼問題？",
    "Say what you tapped, what you expected and what happened instead. English is best, but any language is fine.":
        "請說明你點了什麼、預期會發生什麼、實際發生了什麼。最好用英文，但任何語言都可以。",
    "Included": "包含內容",
    "Device": "裝置",
    "App": "App",
    "Stopped at": "停止於",
    "not connected": "未連線",
    "none": "無",
    "made on this iPhone": "在此 iPhone 上產生",
    "Runs inside LiveContainer": "在 LiveContainer 中執行",
    "on": "已開啟",
    "off": "已關閉",
    "unknown": "未知",
    "yes": "是",
    "no": "否",
    "latest": "最新",
    "custom server": "自訂伺服器",
    "Auto, starts with %@": "自動，從 %@ 開始",
    "Error": "錯誤",
    "Activity log": "活動日誌",
    "%d lines": "%d 行",
    "Your Apple ID, device name, serial numbers and keys are taken out of the log first.":
        "Apple ID、裝置名稱、序號和金鑰會先從日誌中移除。",
    "Crash logs": "當機日誌",
    "Looking for crash logs …": "正在尋找當機日誌 …",
    "Look for crash logs on this iPhone": "在此 iPhone 上尋找當機日誌",
    "Look again": "重新尋找",
    "No crash logs from SideStore, LiveContainer or Madeira in the last %d days.":
        "最近 %d 天內沒有 SideStore、LiveContainer 或 Madeira 的當機日誌。",
    "Open a GitHub issue": "在 GitHub 上新建 Issue",
    "Share the report": "分享報告",
    "Preview the report": "預覽報告",
    "Report": "報告",
    "The issue opens filled in. When the log is too long for that, SideInstaller copies it for you to paste at the end of the issue. The whole report is also saved in %@.":
        "Issue 會自動填好。如果日誌太長、無法自動填入，SideInstaller 會把它拷貝下來，供你貼上到 Issue 末尾。完整報告也儲存在 %@。",
    "Files › On My iPhone": "「檔案」› 我的 iPhone",
    "Copy the full log": "拷貝完整日誌",
    "Paste the log into the issue": "把日誌貼上到 Issue 中",
    "Open GitHub": "開啟 GitHub",
    "The full log is too long to fill in, so SideInstaller copied it. On GitHub, tap the end of the text, choose Paste, then submit the issue.":
        "完整日誌太長，無法自動填入，所以 SideInstaller 已將其拷貝。在 GitHub 上點一下文字末尾，選擇「貼上」，然後提交 Issue。",
    "Describe the problem above first.": "請先在上方描述問題。",
    "Couldn't save the report: %@": "無法儲存報告：%@",

    // MARK: - Official download check

    "Did you download SideInstaller from sideinstaller.net?":
        "你是從 sideinstaller.net 下載的 SideInstaller 嗎？",
    "SideInstaller is open source, so anyone can publish a modified copy that steals the Apple ID typed into it. Only sideinstaller.net is official.":
        "SideInstaller 是開放原始碼的，任何人都可以發布經過修改、會竊取所輸入 Apple ID 的副本。只有 sideinstaller.net 是官方來源。",
    "Yes, from sideinstaller.net": "是，來自 sideinstaller.net",
    "No, or I'm not sure": "不是，或不確定",
    "Don't sign in with this copy": "請勿用此副本登入",
    "Copies from anywhere other than sideinstaller.net are unofficial and may have been changed to steal your Apple ID. Delete this one and install SideInstaller from sideinstaller.net, then sign in there.":
        "來自 sideinstaller.net 以外的副本均非官方，可能已被修改以竊取你的 Apple ID。請刪除此副本，從 sideinstaller.net 安裝 SideInstaller，然後在那裡登入。",
    "Open sideinstaller.net": "開啟 sideinstaller.net",
    "Back": "返回",
    "I understand the risks": "我了解風險",
    "Use an unofficial copy?": "使用非官方副本？",
    "If this copy was changed, it can send your Apple ID and password to someone else. Continue only if you trust where it came from.":
        "如果此副本被修改過，它可能會把你的 Apple ID 和密碼傳送給他人。只有在你信任其來源時才繼續。",

    // MARK: - Side by Side: their address, and the pairing file SideInstaller gets

    "Couldn't reach their iPhone at %@. Check the address (Settings › Wi-Fi › ⓘ on their iPhone), that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "無法連接到位於 %@ 的對方 iPhone。請檢查位址（在對方 iPhone 的「設定 › Wi-Fi › ⓘ」中），確認兩台 iPhone 連接的是同一個 Wi-Fi 網路，並確認已在這台 iPhone 的「設定」中為 SideInstaller 開啟區域網路。訪客網路和公共網路通常會阻止裝置之間互相連接。",
    "Their iPhone": "對方的 iPhone",
    "They tapped “Don't Trust” on their iPhone. Start again, and have them tap Trust.":
        "對方在 iPhone 上點了「不信任」。請重新開始，並讓對方點一下「信任」。",
    "Pairs from its Settings": "在其設定中配對",
    "Waiting for them to tap Trust…": "等待對方點一下「信任」…",
    "Tap Trust on their iPhone": "在對方的 iPhone 上點一下「信任」",
    "On their iPhone: Settings › Wi-Fi › ⓘ next to the network, then “IP Address”.":
        "在對方的 iPhone 上：「設定 › Wi-Fi › 網路旁的 ⓘ」，然後檢視「IP 位址」。",
    "Unlock their iPhone, then tap Trust in the prompt that comes up.":
        "解鎖對方的 iPhone，然後在彈出的提示中點一下「信任」。",
    "This iPhone is %@, so theirs will look similar.": "這台 iPhone 是 %@，對方的位址會與之相近。",
    "“%@” isn't an IPv4 address. It should look like 192.168.1.42.":
        "「%@」不是 IPv4 位址。它應該形如 192.168.1.42。",
    "Do you have the device's IP?": "你知道對方裝置的 IP 位址嗎？",
    "Optional": "可選",
    "SideInstaller asks their iPhone to pair directly. Needed below iOS 27.":
        "SideInstaller 直接請求對方的 iPhone 配對。iOS 27 以下需要這樣做。",
    "Their iPhone pairs from its own Settings, which needs iOS 27.":
        "對方的 iPhone 在自己的「設定」中配對，這需要 iOS 27。",
    "IP address": "IP 位址",
    "Their iPhone runs iOS %@. From iOS 26.4 on, SideInstaller can't use the pairing their iPhone gives over Wi-Fi, so it needs a pairing file made on a computer.":
        "對方的 iPhone 執行 iOS %@。從 iOS 26.4 起，SideInstaller 無法使用對方 iPhone 透過 Wi-Fi 給出的配對，所以需要用電腦製作的配對檔案。",
    "Open SideInstaller. Its pairing file is already in place.": "開啟 SideInstaller。它的配對檔案已經放好了。",
    "Open SideInstaller and import a pairing file made on a computer.":
        "開啟 SideInstaller，匯入用電腦製作的配對檔案。",
    "%@ is an address this iPhone already holds. Side by Side installs onto someone else's iPhone, so use theirs. To install on this one, use the Install tab.":
        "%@ 是這台 iPhone 自己的位址。Side by Side 用於安裝到別人的 iPhone 上，請填對方的位址。要安裝到這台裝置，請使用「安裝」標籤頁。",
    "Their iPhone runs iOS %@. From iOS 26.4 on, %@ can't use the pairing their iPhone gives over Wi-Fi. iOS 27 pairs from its own Settings instead, which works: update their iPhone, then try again and answer No when asked for its IP.":
        "對方的 iPhone 執行 iOS %@。從 iOS 26.4 起，%@ 無法使用對方 iPhone 透過 Wi-Fi 給出的配對。iOS 27 改為在自己的設定中配對，這樣可行：請先更新對方的 iPhone，再重試，並在詢問 IP 時選擇「否」。",

    // MARK: - AltStore

    "couldn't reach %@: %@": "無法連接到 %@：%@",
    "%@ answered HTTP %d": "%@ 傳回了 HTTP %d",
    "%@'s list of apps couldn't be read (%@). Something on this network may have replaced it.":
        "無法讀取 %@ 的 App 列表（%@）。此網路上的某個環節可能取代了它。",
    "the %@ that arrived isn't the file %@ lists, so it isn't installed. Try again later.":
        "收到的 %@ 不是 %@ 列出的檔案，因此不會安裝。請稍後重試。",
    "%@ lists no version of %@ that runs on iOS %@.": "%@ 沒有列出 %@ 可在 iOS %@ 上執行的版本。",
    "Open AltStore from your Home Screen and sign in with your Apple ID.":
        "從主畫面開啟 AltStore，並用你的 Apple ID 登入。",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings. Its pairing file is already in place, so the setup skips pairing.":
        "如需在沒有電腦的情況下安裝和續簽 App，請在 AltStore 的設定中點一下「Set up Remote AltServer」。它的配對檔案已經放好了，所以設定時會跳過配對。",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings and follow its steps.":
        "如需在沒有電腦的情況下安裝和續簽 App，請在 AltStore 的設定中點一下「Set up Remote AltServer」，然後按步驟操作。",
    "Open AltStore and sign in with the same Apple ID.": "開啟 AltStore，用同一個 Apple ID 登入。",

    // MARK: - Developer team

    "Free · %@": "免費 · %@",
    "Paid · %@": "付費 · %@",
    "This Apple Account is on %d developer teams. Pick the one that signs.":
        "此 Apple 帳號屬於 %d 個開發團隊。請選擇用來簽署的團隊。",
    "Which Team?": "哪個團隊？",
    "Signed this copy of SideInstaller": "簽署了這份 SideInstaller",
    "A free team's apps last 7 days; a paid team's last a year.": "免費團隊簽署的 App 可用 7 天；付費團隊簽署的可用一年。",
    "An app installed with another team isn't replaced: signing it with this one installs a second copy.":
        "用其他團隊安裝的 App 不會被取代：用此團隊簽署會另外安裝一個副本。",
    "SideInstaller remembers the pick for this Apple ID. To pick again, open Settings › Account, swipe the Apple ID left and tap Team.":
        "SideInstaller 會為此 Apple ID 記住這個選擇。如需重新選擇，請開啟「設定 › 帳號」，在該 Apple ID 上向左滑動，然後點一下「團隊」。",
    "No developer team was picked, so the sign-in stopped.": "未選擇開發團隊，因此登入已停止。",
    "Your Apple Account is on more than one developer team. Open SideInstaller and pick the one that signs.":
        "你的 Apple 帳號屬於多個開發團隊。請開啟 SideInstaller，選擇用來簽署的團隊。",
    "Pick the team again?": "重新選擇團隊？",
    "Pick Again": "重新選擇",
    "The next sign-in with “%@” asks which developer team signs.": "下次用「%@」登入時，會詢問用哪個開發團隊簽署。",
    // Shortcuts actions (ShortcutsSupport.swift and the *Shortcuts.swift files).
    "%@ can't be refreshed: SideInstaller has no IPA to sign it again from. Refresh it in whatever installed it, or import its .ipa into SideInstaller first.":
        "無法續簽 %@：SideInstaller 沒有可用來重新簽署的 IPA。請在安裝它的 App 裡續簽，或先將它的 .ipa 匯入 SideInstaller。",
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Install it again from the Install tab, with that IPA or a newer one. It keeps its data.":
        "%@ 這次需要重新簽署，但 SideInstaller 沒有安裝它時所用的 IPA。請在「安裝」標籤頁用那個 IPA 或更新的 IPA 重新安裝。資料會保留。",
    "%@ is installed.": "%@ 已安裝。",
    "Apple is asking you to finish signing in. Continue in SideInstaller to answer it.":
        "Apple 要求你完成登入。請在 SideInstaller 中繼續操作。",
    "LocalDevVPN is connected.": "LocalDevVPN 已連線。",
    "LocalDevVPN isn't connected. Continue in SideInstaller to connect it.":
        "LocalDevVPN 未連線。請在 SideInstaller 中繼續以連接它。",
    "No route is playing.": "沒有正在播放的路線。",
    "Open SideInstaller and accept its terms first.": "請先開啟 SideInstaller 並接受其條款。",
    "Hand over SideInstaller's pairing file? Whoever holds it can install apps on this iPhone, read their data and debug them. Only continue if you trust where it's going.":
        "要交出 SideInstaller 的配對檔案嗎？持有它的人可以在這台 iPhone 上安裝 App、讀取 App 的資料並除錯它們。只有在你信任它的去向時才繼續。",
    "Pick where the route starts, or set a location first.": "請選擇路線的起點，或先設定一個位置。",
    "Route started: %@, about %@.": "路線已開始：%@，約 %@。",
    "That place has no coordinates. Pick it on the map, or type its address.":
        "該地點沒有座標。請在地圖上選擇，或輸入它的地址。",
    "The install didn't start. Open SideInstaller to see why.": "安裝沒有開始。請開啟 SideInstaller 檢視原因。",

    // MARK: - Sources

    "Suggested": "推薦",

    "Paste the link of a SideStore or AltStore source, or of a .json source file. Its apps, their updates and release notes show here.":
        "貼上 SideStore 或 AltStore 來源的連結，或 .json 來源檔案的連結。它的 App、更新和版本附註會顯示在這裡。",

    "Sources": "來源",
    "Add a source": "加入來源",
    "Add": "加入",
    "Apps": "App",
    "Updates": "更新",
    "Update": "更新",
    "Your sources": "你的來源",
    "All sources": "所有來源",
    "Check for updates": "檢查更新",
    "Copy link": "拷貝連結",
    "Source options": "來源選項",
    "Loading…": "正在載入…",
    "What's new": "新功能",
    "Version history": "版本歷史",
    "This version has no release notes.": "此版本沒有版本附註。",
    "%d update": "%d 個更新",
    "%d updates": "%d 個更新",
    "%d source": "%d 個來源",
    "%d sources": "%d 個來源",
    "Update to %@": "更新到 %@",
    "Install %@ %@?": "安裝 %@ %@？",
    "Version %@ · from %@": "版本 %@ · 來自 %@",
    "%@ installed · %@ available": "已安裝 %@ · 可用 %@",
    "%@ installed · up to date": "已安裝 %@ · 已是最新",
    "That source is already added.": "該來源已加入。",
    "The source answered with HTTP %d.": "來源傳回了 HTTP %d。",
    "Couldn't reach the source: %@": "無法連上該來源：%@",
    "That isn't a source link. Paste the whole https:// address of the source.":
        "這不是來源連結。請貼上來源的完整 https:// 網址。",
    "That link didn't return a source. It has to be the source's JSON file itself.":
        "該連結未傳回來源。它必須是來源的 JSON 檔案本身。",
    "Downloads the IPA from the source, then signs it with your Apple ID and installs it, as a custom .ipa would be.":
        "從來源下載 IPA，然後用你的 Apple 帳號簽署並安裝，與自訂 .ipa 相同。",
    "This version is older than the newest one. It's installed over the copy on this iPhone, which may not open data a newer version saved.":
        "此版本比最新版本舊。它會覆蓋安裝在此 iPhone 上的副本，可能無法開啟較新版本儲存的資料。",
    "This version is older than the one on this iPhone (%@). Installed over it, it may not open data the newer version saved.":
        "此版本比此 iPhone 上的版本（%@）舊。覆蓋安裝後，它可能無法開啟較新版本儲存的資料。",

    // MARK: - JIT

    "%@ has the JIT memory it asked for, so SideInstaller let go of it. JIT stays on until it quits.":
        "%@ 已拿到所需的 JIT 記憶體，因此 SideInstaller 已與它分離。JIT 會保持開啟，直到它退出。",
    "%@ of JIT memory prepared": "已準備 %@ JIT 記憶體",
    "%d app can use JIT": "%d 個 App 可使用 JIT",
    "%d apps can use JIT": "%d 個 App 可使用 JIT",
    "Search by name or bundle ID": "按名稱或 bundle id 搜尋",
    "Attach and detach": "附加後分離",
    "Attaching the debugger": "正在附加除錯器",
    "Auto: %@": "自動：%@",
    "Connecting to this iPhone's debugger": "正在連線此 iPhone 的除錯器",
    "Couldn't open %@ under the debugger: %@": "無法在除錯器下開啟 %@：%@",
    "Couldn't reach the debugger on this iPhone: %@": "無法連線此 iPhone 的除錯器：%@",
    "Enable JIT": "啟用 JIT",
    "JIT is on for %@ until it quits.": "%@ 的 JIT 已開啟，直到它退出。",
    "JIT is on. SideInstaller stays attached while %@ runs: keep SideInstaller in the background, since closing it ends JIT.":
        "JIT 已開啟。%@ 執行期間，SideInstaller 會保持附加：請讓 SideInstaller 留在背景，關閉它會結束 JIT。",
    "JIT needs Developer Mode. Turn it on under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "JIT 需要開發者模式。在「設定 › 隱私權與安全性 › 開發者模式」中開啟它，並在重新開機後確認。",
    "JIT on for %@": "%@ 的 JIT 已開啟",
    "Legacy": "舊版",
    "No app on this iPhone is signed for development, which a debugger needs. Install the app with SideStore or SideInstaller, which sign apps that way, then load the apps again.":
        "此 iPhone 上沒有以開發方式簽署的 App，而除錯器需要這種簽署。請用 SideStore 或 SideInstaller 安裝該 App（它們都這樣簽署），然後重新載入 App。",
    "No apps can use JIT": "沒有可使用 JIT 的 App",
    "Opening %@": "正在開啟 %@",
    "Quit %@": "退出 %@",
    "The debugger couldn't attach to %@ (%@). Install it again with SideStore or SideInstaller, which sign apps so a debugger can attach.":
        "除錯器無法附加到 %@（%@）。請用 SideStore 或 SideInstaller 重新安裝它，它們簽署的 App 可以被除錯器附加。",
    "The debugger lost %@ (%@). Open it with JIT again.": "除錯器與 %@ 斷開了（%@）。請再次用 JIT 開啟它。",
    "Universal": "通用",

    // MARK: - Mobile Data Mode (beta)

    "Next, SideInstaller signs in to Apple, downloads the app and has Apple sign it, which needs the internet.":
        "接下來，SideInstaller 要登入 Apple、下載 App 並讓 Apple 簽署，這些都需要網路連線。",
    "Next, SideInstaller signs in to Apple, which needs the internet.":
        "接下來，SideInstaller 要登入 Apple，這需要網路連線。",
    "Next, Apple signs the app, which needs the internet.": "接下來要由 Apple 為 App 簽署，這需要網路連線。",
    "Next, SideInstaller downloads the developer disk image, which needs the internet.":
        "接下來，SideInstaller 要下載開發者磁碟映像檔，這需要網路連線。",
    "Next, Apple signs the developer disk image for this iPhone, which needs the internet.":
        "接下來要由 Apple 為這台 iPhone 簽署開發者磁碟映像檔，這需要網路連線。",
    "Try Mobile Data Mode?": "試試行動數據模式？",
    "Mobile Data Mode works around that with Airplane Mode: you turn it on while SideInstaller connects, and off again when SideInstaller needs the internet. SideInstaller tells you when.":
        "行動數據模式藉助飛航模式繞過這個限制：SideInstaller 連接時開啟飛航模式，需要網路連線時再關閉。SideInstaller 會告訴你什麼時候操作。",
    "Wi-Fi is the stable way, and the safer one. To use it, turn on Wi-Fi and try again.":
        "Wi-Fi 是穩定的方式，也更安全。要使用它，請開啟 Wi-Fi 後重試。",
    "Try Mobile Data Mode": "試用行動數據模式",
    "Use Wi-Fi Instead": "改用 Wi-Fi",
    "Turn on Airplane Mode": "開啟飛航模式",
    "The connection SideInstaller kept has closed, so it needs a new one.":
        "SideInstaller 保留的連線已關閉，需要建立新的連線。",
    "Open Control Center: swipe down from the top-right corner of the screen.":
        "開啟控制中心：從螢幕右上角向下滑動。",
    "Come back to SideInstaller. It carries on by itself.": "回到 SideInstaller，它會自行繼續。",
    "Then pair this iPhone with SideInstaller in Settings, as usual.":
        "然後像平常一樣，在設定中將這台 iPhone 與 SideInstaller 配對。",
    "Connecting in Airplane Mode": "正在飛航模式下連接",
    "Keep Airplane Mode on until SideInstaller asks you to turn it off.":
        "保持飛航模式開啟，直到 SideInstaller 提示你關閉。",
    "Turn off Airplane Mode": "關閉飛航模式",
    "SideInstaller is connected, and keeps its connection once mobile data is back.":
        "SideInstaller 已連線，行動數據恢復後也會保持連線。",
    "Open Control Center again.": "再次開啟控制中心。",
    "Tap Airplane Mode to turn it off.": "點一下飛航模式將它關閉。",
    "Come back to SideInstaller. It carries on once mobile data is back.":
        "回到 SideInstaller，行動數據恢復後它會繼續。",
    "You can turn off Airplane Mode": "可以關閉飛航模式了",
    "SideInstaller is done with Airplane Mode for now, and keeps its connection for what you do next. Turn Airplane Mode off whenever you like.":
        "SideInstaller 目前不再需要飛航模式，並會為你接下來的操作保持連線。你可以隨時關閉飛航模式。",
    "Waiting for Airplane Mode…": "正在等待飛航模式…",
    "Waiting for mobile data…": "正在等待行動數據…",
    "This iPhone is on mobile data. Continue in SideInstaller to use Mobile Data Mode.":
        "這台 iPhone 正在使用行動數據。在 SideInstaller 中繼續以使用行動數據模式。",
    "Mobile data": "行動數據",
    "Mobile Data Mode": "行動數據模式",

    // My apps: the apps SideInstaller installed.
    "My apps": "我的 App",
    "No apps yet": "還沒有 App",
    "Apps SideInstaller installs show up here, with how long they have left.":
        "SideInstaller 安裝的 App 會顯示在這裡，並註明剩餘時間。",
    "Its IPA is gone. Install it again to refresh it.": "它的 IPA 已不在了。重新安裝後才能續簽。",

    // MARK: - Connecting: this iPhone by itself, and the backup connection for when that fails
    "iOS refused the connection to %@ on this iPhone, before anything was sent. It does that for this iPhone's own addresses, like the tunnel's own end. Device IP, in Settings › Backup connection, has to be the tunnel's other end: 10.7.0.1, the default. If it already is, turn Loopback off and on again, then try again.":
        "iOS 在本機上拒絕了到 %@ 的連線，還沒有發出任何資料。iOS 會拒絕連接本機自己的位址，比如通道在本機這一端的位址。「設定 › 備用連線」中的裝置 IP 必須是通道的另一端：預設值 10.7.0.1。如果已經是了，請把 Loopback 關掉再開啟，然後重試。",
    "This iPhone hung up on the connection as soon as it opened. From iOS 26.4 on it does that to lockdown pairing files, like this one. Pair this iPhone with itself instead: tap “Regenerate” under Tools › Pairing, or tap Install, which pairs it first.":
        "這台 iPhone 在連線剛建立時就把它斷開了。從 iOS 26.4 起，使用 lockdown 配對檔案（比如這個）的連線都會被這樣斷開。請改為讓這台 iPhone 與自身配對：在「工具 › 配對」中點一下「重新產生」，或者點一下「安裝」，它會先完成配對。",
    "This iPhone hung up on the connection as soon as it opened. Since iOS 26.4 it does that to lockdown pairing files, like this one, so a new one of the same kind won't help. A remote pairing file still works: on a computer, open idevice_pair, choose “Remote pairing”, click “Create”, then “Save to file…”, and import the file under “Pairing file”.":
        "這台 iPhone 在連線剛建立時就把它斷開了。從 iOS 26.4 起，使用 lockdown 配對檔案（比如這個）的連線都會被這樣斷開，所以重新產生一個同類檔案也沒用。「Remote pairing」配對檔案仍然可用：在電腦上開啟 idevice_pair，選擇「Remote pairing」，按一下「Create」，再按一下「Save to file…」，然後在「配對檔案」中匯入這個檔案。",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, or turn on Airplane Mode with %@ connected, then try again.":
        "這台 iPhone 正在使用行動數據，此時 iOS 會關閉它的配對連接埠，所以 %@:%d 拒絕了連線。請連接 Wi-Fi，或者在 %@ 已連線時開啟飛航模式，然後重試。",
    "LocalDevVPN isn't installed, and it's gone from the App Store. Use Loopback in WireGuard instead: SideInstaller's Settings show how, under Backup connection.":
        "未安裝 LocalDevVPN，而且它已從 App Store 下架。請改用 WireGuard 中的 Loopback：SideInstaller 設定的「備用連線」裡有說明。",
    "This iPhone hung up on the connection: from iOS 26.4 on, it does that to lockdown pairing files like this one. See the steps above.":
        "這台 iPhone 中斷了連線：從 iOS 26.4 起，使用 lockdown 配對檔案（比如這個）的連線都會被這樣斷開。請參見上面的步驟。",
    "Device IP is %@, one of this iPhone's own addresses, and iOS won't let an app connect to those. In Settings › Backup connection, set Device IP back to 10.7.0.1, the default: the tunnel's other end, not its own.":
        "裝置 IP 填的是 %@，這是本機自己的位址之一，iOS 不允許 App 連接到這類位址。請在「設定 › 備用連線」中，把裝置 IP 改回預設值 10.7.0.1：通道的另一端，而不是本機這一端。",
    "Join Wi-Fi": "連接 Wi-Fi",
    "SideInstaller connects to this iPhone over Wi-Fi. In the Settings app, open Wi-Fi and join a network.":
        "SideInstaller 透過 Wi-Fi 連接這台 iPhone。請在「設定」App 中開啟「Wi-Fi」，加入一個網路。",
    "No Wi-Fi around? In the Settings app, open Personal Hotspot and turn on “Allow Others to Join”. Nobody has to join it.":
        "附近沒有 Wi-Fi？在「設定」App 中開啟「個人熱點」，再開啟「允許其他人加入」。不需要有人真的加入。",
    "Couldn't connect to this iPhone": "無法連線這台 iPhone",
    "Add Loopback to it from SideInstaller: Settings › Backup connection.":
        "從 SideInstaller 把 Loopback 加進去：「設定 › 備用連線」。",
    "The address in Settings › Backup connection › Device IP is one this iPhone already holds, so there's nothing at the other end to connect to.":
        "「設定 › 備用連線 › 裝置 IP」中填的位址是本機已有的位址，另一端沒有可連接的對象。",
    "If you reach GitHub through a VPN or proxy app, turn it on, then tap Install again.":
        "如果你需要透過 VPN 或代理 App 才能連上 GitHub，請開啟它，然後再點一下「安裝」。",
    "Then tap Install.": "然後點一下「安裝」。",
    "From iOS 26.4 on it has to be a remote pairing file: this iPhone hangs up on apps that use a lockdown one, like jitterbugpair's.":
        "從 iOS 26.4 起，必須使用「Remote pairing」配對檔案：App 使用 lockdown 配對檔案（例如 jitterbugpair 產生的）時，這台 iPhone 會中斷連線。",
    "The pairing file you imported is a lockdown one. Since iOS 26.4, this iPhone hangs up on apps that use those, so it can't connect, and a new one of the same kind won't either.":
        "你匯入的配對檔案是 lockdown 類型。從 iOS 26.4 起，App 使用這類檔案時，這台 iPhone 會中斷連線，所以它無法連線，重新產生一個同類檔案也一樣。",
    "WireGuard is on, but nothing comes back through it. Turn on the tunnel named Loopback in it, then try again.":
        "WireGuard 已開啟，但沒有任何資料從它傳回來。請在其中開啟名為 Loopback 的通道，然後重試。",
    "Turn on Loopback": "開啟 Loopback",
    "Set up Loopback": "設定 Loopback",
    "Loopback is off": "Loopback 已關閉",
    "Wi-Fi off": "Wi-Fi 已關閉",
    "iOS only lets SideInstaller connect to this iPhone through a loopback VPN. You set it up once.":
        "iOS 只允許 SideInstaller 透過 loopback VPN 連接這台 iPhone。只需設定一次。",
    "Loopback isn't on. Turn it on in WireGuard, then try again. If you haven't set it up yet, SideInstaller's Settings show how, under Backup connection.":
        "Loopback 沒有開啟。請在 WireGuard 中開啟它，然後重試。如果還沒有設定，SideInstaller 設定中的「備用連線」會說明方法。",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, then try again.":
        "SideInstaller 透過 Wi-Fi 連接這台 iPhone。請加入一個網路，然後重試。",
    "SideInstaller connects to this iPhone over Wi-Fi, with Loopback on. With a lockdown pairing file made on a computer, it needs no VPN.":
        "SideInstaller 透過 Wi-Fi 連接這台 iPhone，並需要開啟 Loopback。如果使用在電腦上製作的 lockdown 配對檔案，則不需要 VPN。",
    "Ready": "就緒",
    "Backup connection on": "備用連線已開啟",
    "No Wi-Fi or hotspot": "沒有 Wi-Fi 或熱點",
    "Couldn't connect": "無法連線",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, or turn on Personal Hotspot, then try again.":
        "SideInstaller 透過 Wi-Fi 連接這台 iPhone。請加入一個網路，或開啟個人熱點，然後重試。",
    "Try the other network first: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot.":
        "請先試試另一種網路：如果正在使用 Wi-Fi，就改用個人熱點；如果正在使用個人熱點，就改用 Wi-Fi。",
    "SideInstaller couldn't connect to this iPhone. Try the other network: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot. If that doesn't work either, set up the backup connection: it's in SideInstaller's Settings, under Backup connection.":
        "SideInstaller 無法連線這台 iPhone。請試試另一種網路：如果正在使用 Wi-Fi，就改用個人熱點；如果正在使用個人熱點，就改用 Wi-Fi。如果還是不行，請設定備用連線：在 SideInstaller 設定的「備用連線」中。",
    "SideInstaller connects to this iPhone over Wi-Fi. No Wi-Fi around? Turn on Personal Hotspot instead: nobody has to join it.":
        "SideInstaller 透過 Wi-Fi 連接這台 iPhone。附近沒有 Wi-Fi？改為開啟個人熱點即可：不需要有人加入。",
    "Use the backup connection": "使用備用連線",
    "Still not connecting? Use the backup connection:": "還是連接不上？請使用備用連線：",
    "You only need this when SideInstaller can't connect to this iPhone by itself.":
        "只有當 SideInstaller 無法自行連接這台 iPhone 時，你才需要它。",
    "Loopback is a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "Loopback 是你在免費的 WireGuard App 中開啟的一個 VPN。它只在這台 iPhone 上執行，只傳輸 SideInstaller 的連線，你的上網流量不會經過它。",
    "It goes through Loopback, a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "它透過 Loopback 連接，這是你在免費的 WireGuard App 中開啟的一個 VPN。它只在這台 iPhone 上執行，只傳輸 SideInstaller 的連線，你的上網流量不會經過它。",
    "Loopback works only on Wi-Fi, and only while SideInstaller is open.":
        "Loopback 只能在 Wi-Fi 下工作，而且只在 SideInstaller 開啟時有效。",
    "iOS runs one VPN at a time, so turning on Loopback turns off any other.":
        "iOS 一次只能執行一個 VPN，所以開啟 Loopback 會關閉其他 VPN。",
    "Backup connection": "備用連線",
    "This iPhone is on mobile data, and iOS doesn't accept new connections over %@ then.":
        "這台 iPhone 正在使用行動數據，此時 iOS 不接受透過 %@ 的新連線。",
    "Wi-Fi or Personal Hotspot is simpler: with either on, SideInstaller connects by itself. Turn one on and try again.":
        "使用 Wi-Fi 或個人熱點更簡單：開啟其中一個，SideInstaller 就會自行連接。請開啟一個，然後重試。",
    "Use Wi-Fi or Hotspot Instead": "改用 Wi-Fi 或熱點",
    "Tap Airplane Mode to turn it on. Leave Wi-Fi off and %@ connected.":
        "點一下飛航模式將它開啟。保持 Wi-Fi 關閉，%@ 保持連線。",
    "Airplane Mode is on, but %@ isn't connected. Connect it again.": "飛航模式已開啟，但 %@ 沒有連線。請重新連線它。",
    "Connection": "連接",
    "Backup app": "備用連線所用的 App",
    "This iPhone": "這台 iPhone",
    "SideInstaller connects to this iPhone by itself, over Wi-Fi or Personal Hotspot. The backup connection is only for when that doesn't work.":
        "SideInstaller 會透過 Wi-Fi 或個人熱點自行連接這台 iPhone。只有這種方式不起作用時，才需要備用連線。",
    "For where Apple is only reached through another VPN: iOS runs one VPN at a time. An install over the backup connection then waits while you switch to your VPN for the Apple sign-in, the download and the signing, and again while you switch back to Loopback to install.":
        "適用於只能透過其他 VPN 連上 Apple 的地區：iOS 一次只能執行一個 VPN。開啟後，透過備用連線進行的安裝會先等你切換到自己的 VPN，以完成 Apple 登入、下載和簽署，然後再等你切換回 Loopback 進行安裝。",
    "Where the backup connection finds this iPhone. Leave it at 10.7.0.1 unless you changed LocalDevVPN's addresses.":
        "備用連線用來找到這台 iPhone 的位址。除非你改過 LocalDevVPN 的位址，否則請保留 10.7.0.1。",
    "Started only when SideInstaller can't connect to this iPhone by itself.":
        "只有當 SideInstaller 無法自行連接這台 iPhone 時才會啟動。",
    "Needs Wi-Fi on their iPhone": "對方的 iPhone 需要連接 Wi-Fi",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback: SideInstaller connects through it.":
        "從 App Store 取得 WireGuard，並從 sideinstaller.net/loopback 加入 Loopback：SideInstaller 透過它連接。",
    "Keep their iPhone on Wi-Fi: SideInstaller works over it.":
        "讓對方的 iPhone 保持連上 Wi-Fi：SideInstaller 透過它工作。",

    // MARK: - Loopback: WireGuard, in place of LocalDevVPN
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, then try again: WireGuard stops in Airplane Mode, so it can't loop the connection back on mobile data.":
        "這台 iPhone 正在使用行動數據，此時 iOS 會關閉它的配對連接埠，所以 %@:%d 拒絕了連線。請連接 Wi-Fi，然後重試：WireGuard 在飛航模式下會停止，所以使用行動數據時它無法把連線交還回來。",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. Check that Loopback is the VPN that's on and that Developer Mode is on (Settings › Privacy & Security › Developer Mode), then try again. If it still fails, restart the iPhone.":
        "%@:%d 上有東西接受了連線，但沒有像這台 iPhone 的配對連接埠那樣回應，其他連接埠也沒有。請確認目前開啟的 VPN 是 Loopback，並且開發者模式已開啟（「設定 › 隱私權與安全性 › 開發者模式」），然後重試。如果仍然失敗，請重新開機 iPhone。",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. The iPhone's pairing service isn't answering. Close any other pairing or sideloading app, tap “Regenerate” under Tools › Pairing to pair this iPhone again, then try again. If it still fails, restart the iPhone and check that Loopback is the VPN that's on.":
        "%@:%d 上有東西接受了連線，但沒有像這台 iPhone 的配對連接埠那樣回應，其他連接埠也沒有。iPhone 的配對服務沒有回應。請關閉其他配對或側載 App，在「工具 › 配對」中點一下「重新產生」讓這台 iPhone 重新配對，然後重試。如果仍然失敗，請重新開機 iPhone，並確認目前開啟的 VPN 是 Loopback。",
    "Get WireGuard from the App Store.": "從 App Store 取得 WireGuard。",
    "Turn on Loopback in it. Then come back here — this continues automatically.":
        "在該 App 中開啟 Loopback。然後回到這裡 —— 接下來會自動繼續。",
    "Close the other app": "關閉另一個 App",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't.":
        "WireGuard 已開啟，但另一個 App（SideStore 或 siboot）在回應它，所以 SideInstaller 無法回應。",
    "Swipe that app away in the App Switcher.": "在 App 切換器中把那個 App 向上滑動關閉。",
    "Set it back to 10.7.0.1, the default: the tunnel's other end, which Loopback hands back to this iPhone. The tunnel's own end is the address the VPN app shows as this iPhone's.":
        "改回預設值 10.7.0.1：通道的另一端，Loopback 會把發往它的連線交還給這台 iPhone。通道自己的一端是 VPN App 顯示為本機位址的那個位址。",
    "If you reach GitHub through a VPN or proxy app, turn off Loopback and turn that one on: iOS runs only one VPN at a time.":
        "如果你需要透過 VPN 或代理 App 才能連上 GitHub，請關閉 Loopback，再開啟那個 App：iOS 一次只能執行一個 VPN。",
    "Turn Loopback back on, then tap Install.": "重新開啟 Loopback，然後點一下「安裝」。",
    "Madeira renews its own signing from now on, when it's open and Loopback is connected. SideInstaller gave it a sign-in for that: a token for Apple's developer service, not your password. Madeira can forget it under Settings › Signing.":
        "從現在起，只要 Madeira 處於開啟狀態且 Loopback 已連線，它就會自行續簽。為此 SideInstaller 給了它一組登入資訊：用於 Apple 開發者服務的權杖，而不是你的密碼。可以在 Madeira 的 Settings › Signing 中將其移除。",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't. Close that app: swipe it away in the App Switcher. Then try again.":
        "WireGuard 已開啟，但另一個 App（SideStore 或 siboot）在回應它，所以 SideInstaller 無法回應。請關閉那個 App：在 App 切換器中把它向上滑動關閉。然後重試。",
    "Tap Share Loopback.conf, pick WireGuard, and allow the VPN configuration.":
        "點一下「分享 Loopback.conf」，選擇 WireGuard，然後允許加入 VPN 設定。",
    "Turn on Loopback in WireGuard, then come back here.": "在 WireGuard 中開啟 Loopback，然後回到這裡。",
    "Share Loopback.conf": "分享 Loopback.conf",
    "Still have LocalDevVPN? Connecting it works too.": "還裝著 LocalDevVPN？連接它也可以。",
    "iOS hands SideInstaller its own crashes the next time it opens. Crash logs from SideStore, LiveContainer and Madeira are read from this iPhone.":
        "SideInstaller 自身的當機會在下次開啟時由 iOS 交給它。SideStore、LiveContainer 和 Madeira 的當機日誌從此 iPhone 讀取。",
    "LocalDevVPN didn't open, so it isn't installed. It's gone from the App Store: use Loopback in WireGuard instead.":
        "LocalDevVPN 沒有開啟，說明它沒有安裝。它已從 App Store 下架：請改用 WireGuard 中的 Loopback。",
    "Off": "關閉",
    "On": "開啟",
    "On · %@": "開啟 · %@",
    "Needs Loopback on their iPhone": "對方的 iPhone 需要 Loopback",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback. In SideStore's settings, turn on EMProxy (WireGuard) Server: SideStore works through it.":
        "從 App Store 取得 WireGuard，並從 sideinstaller.net/loopback 加入 Loopback。在 SideStore 的設定中開啟「EMProxy (WireGuard) Server」：SideStore 要透過它工作。",

    // MARK: - Customize: tweaks and entitlements
    "Customize %@": "自訂 %@",
    "Change its name, icon or identifier, inject tweaks or add entitlements before it's signed.":
        "在簽署前更改其名稱、圖像或識別碼，注入外掛或加入權限。",
    "Installs and refreshes are signed with your changes. Open it and tap Reset to go back to the build as published.":
        "安裝和重新整理都會使用你的更改簽署。開啟後點一下「重置」即可恢復為發布的版本。",
    "%@ has no room left for another library to load.": "%@ 已沒有空間再載入一個程式庫。",
    "%@ has no tweak library in it.": "%@ 中沒有外掛程式庫。",
    "%@ isn't a .deb, .dylib or .framework.": "%@ 不是 .deb、.dylib 或 .framework 檔案。",
    "%@ isn't a list of entitlements.": "%@ 不是權限列表。",
    "%@ isn't built for this iPhone (arm64).": "%@ 不是為這台 iPhone（arm64）編譯的。",
    "%d items": "%d 項",
    "1 item": "1 項",
    "%d keys": "%d 個鍵",
    "1 key": "1 個鍵",
    "A .deb, .dylib or .framework. Its libraries are copied into the app, which loads them when it opens. Tweaks that hook with Substrate get ElleKit added, which can hook only a few functions on an iPhone that isn't jailbroken.":
        ".deb、.dylib 或 .framework。其中的程式庫會被拷貝到 App 中，App 開啟時載入它們。使用 Substrate 進行 Hook 的外掛會加入 ElleKit，但在未越獄的 iPhone 上它只能 Hook 少數函式。",
    "Add a tweak": "加入外掛",
    "Brings %d more libraries": "另帶 %d 個程式庫",
    "Brings 1 more library": "另帶 1 個程式庫",
    "Changed": "已更改",
    "Choose an entitlements file": "選擇權限檔案",
    "Choose another file": "選擇其他檔案",
    "Couldn't unpack %@: %@": "無法解開 %@：%@",
    "From a file": "來自檔案",
    "Hooks with Substrate, so ElleKit is added": "使用 Substrate 進行 Hook，因此會加入 ElleKit",
    "In this file": "此檔案中",
    "Inject into extensions too": "同時注入延伸功能",
    "Its entitlements are signed in on top of the ones your provisioning profile gives, replacing any with the same name. The App ID and team always come from the profile. One the profile doesn't allow stops the app installing, and a free Apple ID allows few.":
        "其中的權限會加到描述檔提供的權限上一起簽入，同名的會被取代。App ID 和團隊始終來自描述檔。描述檔不允許的權限會導致 App 無法安裝，而免費 Apple 帳號允許的權限很少。",
    "Loads %@": "載入 %@",
    "Needs %@, which no tweak here adds, so the app may not open.": "需要 %@，但這裡沒有外掛提供它，App 可能無法開啟。",
    "Reading…": "正在讀取…",
    "SideInstaller's copy of ElleKit is missing, so a tweak that needs Substrate can't be added.":
        "SideInstaller 自帶的 ElleKit 缺失，無法加入需要 Substrate 的外掛。",
    "Signed with the Apple ID as you customized it, without a pairing file.":
        "按你的自訂設定用 Apple 帳號簽署，不帶配對檔案。",
    "Tweaks": "外掛",
    "Widgets, share sheets and the app's other extensions load the tweaks as well.":
        "小工具、分享表單和 App 的其他延伸功能也會載入這些外掛。",

    // MARK: - Customize (custom .ipa)

    "%d of %d": "%d / %d",
    "%d system libraries aren't shown.": "未顯示 %d 個系統程式庫。",
    "A new identifier installs a separate copy of the app, with its own data, and takes one of your Apple ID's App IDs.":
        "新的識別碼會安裝一份獨立的 App 副本，擁有自己的資料，並佔用你的 Apple ID 的一個 App ID。",
    "A new name is written over the app's translated names as well, which the Home Screen shows first.":
        "新名稱也會覆蓋 App 的各語言名稱，主畫面會優先顯示這些名稱。",
    "Alternate icons": "備用圖像",
    "App features": "App 功能",
    "Appearance": "外觀",
    "Change icon": "更改圖像",
    "Choose from Files": "從「檔案」中選取",
    "Choose from Photos": "從「照片」中選取",
    "Couldn't change %@ before signing: %@": "簽署前無法修改 %@：%@",
    "Couldn't save the changes": "無法儲存更改",
    "Couldn't unpack %@ to change it: %@": "無法解開 %@ 以進行修改：%@",
    "Customization": "自訂",
    "Customize": "自訂",
    "Dark": "深色",
    "Default": "預設",
    "Default (%@)": "預設（%@）",
    "Document browser": "文件瀏覽器",
    "Existing dylibs": "現有 dylib",
    "Experiments": "實驗性",
    "Frameworks": "框架",
    "Frameworks & PlugIns": "框架和外掛",
    "Game Mode": "遊戲模式",
    "General": "一般",
    "Hidden": "已隱藏",
    "Identifier": "識別碼",
    "Install as it is": "按原樣安裝",
    "Lasts 7 days": "有效期 7 天",
    "Lasts a year": "有效期一年",
    "Light": "淺色",
    "Links meant for the app stop opening it.": "指向該 App 的連結將不再開啟它。",
    "Liquid Glass": "Liquid Glass",
    "Minimum iOS": "最低 iOS 版本",
    "Modify": "修改",
    "No Apple ID": "沒有 Apple ID",
    "Off keeps the look from before iOS 26. On makes the app report the iOS 26 SDK, so iOS draws it with Liquid Glass; not every app copes.":
        "「關」保留 iOS 26 之前的外觀。「開」讓 App 報告 iOS 26 SDK，使 iOS 以 Liquid Glass 繪製它；並非所有 App 都能適應。",
    "PlugIns": "外掛",
    "ProMotion (120 Hz)": "ProMotion（120 Hz）",
    "Properties": "屬性",
    "Removal": "移除",
    "Remove URL schemes": "移除 URL Scheme",
    "Rename translations too": "同時重新命名翻譯",
    "Reset": "還原",
    "Show its files in Files": "在「檔案」中顯示其檔案",
    "SideInstaller can't read this IPA's app, so there's nothing to change. It can still try to install it as it is.":
        "SideInstaller 無法讀取此 IPA 中的 App，因此沒有可修改的內容。它仍可嘗試按原樣安裝。",
    "Signing": "簽署",
    "Signing adds your team ID to the end, as with every app SideInstaller installs.":
        "簽署時會在末尾加上你的團隊 ID，SideInstaller 安裝的每個 App 都是如此。",
    "Signing adds your team ID, so it installs as %@.": "簽署時會加上你的團隊 ID，因此它將以 %@ 安裝。",
    "The app has no Info.plist to change.": "該 App 沒有可修改的 Info.plist。",
    "The app loads nothing of its own.": "該 App 沒有載入任何自帶的程式庫。",
    "This app has no frameworks or extensions.": "此 App 沒有框架或延伸功能。",
    "Turn one off and the app stops loading it: that's how to take out a tweak injected into it. Turning off one the app needs keeps it from opening.":
        "關閉某項後，App 將不再載入它：這就是移除注入外掛的方法。關閉 App 必需的項會導致它無法開啟。",
    "Turn one off to leave it out of the app. Widgets, share sheets and other extensions can go without harm; an app won't open without a framework it needs.":
        "關閉某項即可將其從 App 中移除。小工具、分享表單等延伸功能可以放心移除；缺少必需框架的 App 將無法開啟。",
    "Unknown": "未知",
    "Use the app's own icon": "使用 App 自帶的圖像",
    "Use the app's own: %@": "使用原始值：%@",
    "iPad full screen": "iPad 全螢幕",

    // MARK: - Signing with an imported certificate

    "Development": "開發",
    "Ad Hoc": "Ad Hoc",
    "Enterprise": "企業",
    "This provisioning profile wasn't made for this certificate. Use the profile that lists it.":
        "此描述檔不是為這個憑證產生的。請使用列有該憑證的描述檔。",
    "This is an App Store profile: iOS takes apps signed with it only from the App Store or TestFlight. Use a development, ad hoc or enterprise profile.":
        "這是 App Store 描述檔：用它簽署的 App 只能透過 App Store 或 TestFlight 安裝。請使用開發、Ad Hoc 或企業描述檔。",
    "This provisioning profile isn't for iOS.": "此描述檔不適用於 iOS。",
    "This provisioning profile has expired.": "此描述檔已過期。",
    "This certificate has expired.": "此憑證已過期。",
    "SideInstaller can't tell who issued this certificate, so iOS wouldn't trust apps signed with it. Export the .p12 again with its issuer included.":
        "SideInstaller 無法確定此憑證的簽發者，因此 iOS 不會信任用它簽署的 App。請重新匯出 .p12，並包含簽發者的憑證。",
    "That password doesn't open the .p12 file.": "該密碼無法開啟此 .p12 檔案。",
    "Couldn't read the files: %@": "無法讀取檔案：%@",
    "Couldn't save the certificate: %@": "無法儲存憑證：%@",
    "The certificate “%@” can't be read anymore. Import it again under Settings › Signing.":
        "憑證「%@」已無法讀取。請在「設定 › 簽署」中重新匯入。",
    "Import Certificate": "匯入憑證",
    "Remove this certificate?": "移除此憑證？",
    "“%@” and its provisioning profile will be deleted from this iPhone. Apps already signed with it keep working until it runs out.":
        "「%@」及其描述檔將從本機刪除。已用它簽署的 App 在到期前仍可使用。",
    "Apple ID": "Apple ID",
    "This iPhone isn't in its provisioning profile.": "這台 iPhone 不在它的描述檔中。",
    "Until %@": "有效期至 %@",
    "Certificate": "憑證",
    "Provisioning profile": "描述檔",
    "Choose Files": "選擇檔案",
    "The .p12's password, if it has one. It's kept in this iPhone's keychain.":
        ".p12 的密碼（如有）。它儲存在本機的鑰匙圈中。",
    "Use your certificate": "使用你的憑證",
    "The saved password no longer opens your certificate. Import it again under Settings › Signing.":
        "已儲存的密碼無法再開啟你的憑證。請在「設定 › 簽署」中重新匯入。",
    "Your provisioning profile “%@” doesn't list this iPhone (%@). Add the iPhone to it in your developer account, then download the profile again and import it under Settings › Signing.":
        "你的描述檔「%@」中沒有這台 iPhone（%@）。請在開發者帳號中將這台 iPhone 加入該描述檔，然後重新下載描述檔，並在「設定 › 簽署」中匯入。",
    "“%@” has run out. Import a new certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "「%@」已到期。請在「設定 › 簽署」中匯入新的憑證和描述檔，或在那裡改用你的 Apple ID。",
    "SideStore can't be signed with your certificate: its profile has no SideStore app group, and SideStore won't start without one. Pick your Apple ID under Settings › Signing, then install SideStore again.":
        "SideStore 無法用你的憑證簽署：它的描述檔沒有 SideStore 的 App Group，而 SideStore 沒有它就無法啟動。請在「設定 › 簽署」中選擇你的 Apple ID，然後重新安裝 SideStore。",
    "Couldn't import the certificate from that link: %@": "無法從該連結匯入憑證：%@",
    "Its signing lasts until %@, when your certificate or profile runs out.":
        "它的簽署有效期至 %@，屆時你的憑證或描述檔將到期。",
    "Tap “%@” under “Enterprise App”, then tap Trust.": "在「企業級 App」下點一下「%@」，然後點一下「信任」。",
    "Next: set up %@": "下一步：設定 %@",
    "Signs with your certificate “%@”": "使用你的憑證「%@」簽署",
    "A link sent SideInstaller a certificate and its provisioning profile. Only import them if you asked for them: Install and refreshes will sign with them in place of your Apple ID. You can switch back under Settings › Signing.":
        "某個連結向 SideInstaller 傳送了憑證及其描述檔。只有在你主動請求時才匯入：之後安裝和續簽將用它們代替你的 Apple ID 簽署。你可以在「設定 › 簽署」中切換回來。",
    "Refreshed.": "已續簽。",
    "Signed with your certificate, it installs as %@.": "用你的憑證簽署後，它將以 %@ 安裝。",
    "A new identifier installs a separate copy of the app, with its own data.":
        "新的識別碼會安裝一份獨立的 App 副本，擁有自己的資料。",
    "That link was meant to carry a certificate and its provisioning profile, but what it holds can't be read.":
        "該連結本應包含憑證及其描述檔，但其內容無法讀取。",
    "Couldn't get your certificate from sideinstaller.net: %@": "無法從 sideinstaller.net 取得你的憑證：%@",
    "Couldn't reach sideinstaller.net: %@": "無法連線 sideinstaller.net：%@",
    "Downloading your certificate from sideinstaller.net…": "正在從 sideinstaller.net 下載你的憑證…",
    "Getting your certificate": "正在取得你的憑證",
    "Pick the .p12 and the .mobileprovision, together or one at a time, or the .zip they came in.":
        "選擇 .p12 和 .mobileprovision（可以一起選，也可以分別選），或者選擇裝有它們的 .zip。",
    "That .zip doesn't hold a .p12 and a .mobileprovision.": "該 .zip 中沒有 .p12 和 .mobileprovision。",
    "That link was meant to bring your certificate from sideinstaller.net, but its order number can't be read.":
        "該連結本應從 sideinstaller.net 帶來你的憑證，但無法讀取其中的訂單號。",
    "There's no order at that link. Open it again from the email Stripe sent you.":
        "該連結沒有對應的訂單。請從 Stripe 發給你的郵件中再次開啟。",
    "This order couldn't be finished. You'll get the certificate or a full refund: ask on the Discord with the email you paid with.":
        "此訂單未能完成。你將收到憑證或全額退款：請用付款時的電子郵件在 Discord 上詢問。",
    "This order has no certificate to download yet.": "此訂單暫時沒有可下載的憑證。",
    "This order hasn't been paid for, so it has no certificate.": "此訂單尚未付款，因此沒有憑證。",
    "This order was refunded, so it has no certificate.": "此訂單已退款，因此沒有憑證。",
    "This order's payment is disputed, so its certificate can't be downloaded.":
        "此訂單的付款存在爭議，因此無法下載其憑證。",
    "Use your sideinstaller.net certificate?": "使用你的 sideinstaller.net 憑證？",
    "Your certificate from sideinstaller.net is ready. Once it's imported, Install and refreshes sign with it in place of your Apple ID. You can switch back under Settings › Signing.":
        "你在 sideinstaller.net 購買的憑證已準備好。匯入後，安裝和續簽將用它代替你的 Apple ID 簽署。你可以在「設定 › 簽署」中切換回來。",
    "Your certificate is still being made. Open the link again in a minute.":
        "你的憑證仍在產生中。請一分鐘後再次開啟該連結。",
    "sideinstaller.net couldn't hand over the certificate just now. Try again in a few minutes.":
        "sideinstaller.net 暫時無法提供憑證。請幾分鐘後再試。",

    // MARK: - Re-signing SideInstaller itself
    "Copy SideInstaller": "拷貝 SideInstaller",
    "Couldn't remove the old copy: %@. Delete it from the Home Screen instead.":
        "無法移除舊副本：%@。請改為從主畫面刪除它。",
    "Couldn't take in the certificate the old SideInstaller handed over: %@. Import it under Settings › Signing.":
        "無法接收舊 SideInstaller 交來的憑證：%@。請在「設定 › 簽署」中匯入。",
    "First trust it: open Settings › General › VPN & Device Management, tap “%@” under “Enterprise App”, then tap Trust.":
        "先信任它：開啟「設定 › 一般 › VPN 與裝置管理」，在「企業級 App」下點一下「%@」，然後點一下「信任」。",
    "Hand over your certificate": "交接你的憑證",
    "Install the new SideInstaller": "安裝新的 SideInstaller",
    "It already has your certificate and pairing file, and offers to remove this copy, which stops opening in a few days.":
        "它已帶有你的憑證和配對檔案，並會提出移除這個副本（這個副本幾天後將無法開啟）。",
    "It's signed with a free Apple ID's 7-day certificate. Re-sign it with “%@” and it lasts until %@. It installs as a new copy, with your certificate and pairing file.":
        "它由免費 Apple ID 的 7 天憑證簽署。用「%@」重新簽署後，可用到 %@。它會作為新副本安裝，並帶上你的憑證和配對檔案。",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy, on a free Apple ID's 7 days, can go: removing it deletes its data too.":
        "它由「%@」簽署，有效期至 %@，並已帶有你的憑證和配對檔案。舊副本使用的是免費 Apple ID 的 7 天簽署，可以移除：移除時其資料也會被刪除。",
    "Keep it for now": "暫時保留",
    "Next: switch to the new SideInstaller": "下一步：切換到新的 SideInstaller",
    "Open the new SideInstaller. Both copies are on your Home Screen now: the new one is on its last page, or in the App Library.":
        "開啟新的 SideInstaller。兩個副本現在都在主畫面上：新的在最後一頁，或在 App 資料庫中。",
    "Re-sign SideInstaller": "重新簽署 SideInstaller",
    "Re-sign again": "再次重新簽署",
    "Re-signing SideInstaller": "正在重新簽署 SideInstaller",
    "Remove the old copy": "移除舊副本",
    "SideInstaller needs a pairing file to remove the old copy. Import one, or delete the old copy from the Home Screen.":
        "SideInstaller 需要配對檔案才能移除舊副本。請匯入一個，或從主畫面刪除舊副本。",
    "SideInstaller stops opening in %d days": "SideInstaller 將在 %d 天後無法開啟",
    "SideInstaller stops opening tomorrow": "SideInstaller 明天將無法開啟",
    "Switch to the new SideInstaller": "切換到新的 SideInstaller",
    "The SideInstaller signed with “%@” is installed beside this one. Open it: it's on your Home Screen's last page, or in the App Library, and offers to remove this copy.":
        "由「%@」簽署的 SideInstaller 已安裝在這個副本旁邊。開啟它：它在主畫面的最後一頁或 App 資料庫中，並會提出移除這個副本。",
    "This is your new SideInstaller": "這是你的新 SideInstaller",
    "Sign it with your certificate": "用你的憑證簽署",
    "Unpack the new version": "解開新版本",
    "It already has your certificate and pairing file, and offers to remove this copy.":
        "它已帶有你的憑證和配對檔案，並會提出移除這個副本。",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy can go: removing it deletes its data too.":
        "它由「%@」簽署，有效期至 %@，並已帶有你的憑證和配對檔案。舊副本可以移除：移除時其資料也會被刪除。",
    // Certificates › Import Certificate (a .p12 from another device)
    "Exported this Apple ID's certificate on another iPhone or iPad? Import the .p12 file and SideInstaller signs with it here too, so on a free Apple ID neither device has to revoke the other's.":
        "在另一台 iPhone 或 iPad 上匯出了此 Apple ID 的憑證？匯入該 .p12 檔案，SideInstaller 在這裡也用它簽署，這樣在免費 Apple ID 上兩台裝置都不必撤銷對方的憑證。",
    "The password chosen when the certificate was exported. Leave it empty if there was none.":
        "匯出憑證時設定的密碼。如果當時沒有設定，請留空。",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed.":
        "該憑證不屬於此 Apple ID：它已被撤銷，或屬於另一個 Apple ID。未做任何更改。",
    "That file couldn't be opened: the password is wrong, or it isn't a .p12 certificate. Nothing was changed.":
        "無法開啟該檔案：密碼錯誤，或它不是 .p12 憑證。未做任何更改。",
    "Choose File": "選擇檔案",
    "Check for loopback even without a VPN": "沒有 VPN 時也檢查 Loopback 是否可用",
    "Traffic goes through your local network. Enable this only on a network you control. Networks with the same interface and subnet share this setting.":
        "連線流量會經過區域網路。請只在你管理的網路上開啟此選項。網路介面和子網路相同的網路會共用此設定。",
    "Pause to switch VPNs": "暫停以切換 VPN",
    "Switch to your VPN": "切換到你的 VPN",
    "SideInstaller has what it needs from this iPhone for now. Next it signs in to Apple, downloads the app and has Apple sign it.":
        "SideInstaller 暫時已從此 iPhone 取得所需的資訊。接下來它會登入 Apple、下載 App 並讓 Apple 為其簽署。",
    "Turn on the VPN you reach Apple with. iOS turns Loopback off by itself.":
        "開啟你用來連上 Apple 的 VPN。iOS 會自動關閉 Loopback。",
    "Come back here and tap Continue.": "回到這裡並點一下「繼續」。",
    "Come back here and tap Continue. SideInstaller asks for Loopback again when it's time to install.":
        "回到這裡並點一下「繼續」。到安裝時，SideInstaller 會再次要求開啟 Loopback。",
    "Turn on your own VPN, then open SideInstaller and tap Continue.":
        "開啟你自己的 VPN，然後開啟 SideInstaller 並點一下「繼續」。",

    // MARK: - Settings › Anisette Server › Client config

    "That isn't an anisette client config. SideStore, siboot and SideInstaller export one as a .json file.":
        "這不是 anisette 用戶端設定。SideStore、siboot 和 SideInstaller 會把它匯出為 .json 檔案。",
    "no anisette servers configured": "未設定 anisette 伺服器",
    "The anisette server didn't say: %@": "anisette 伺服器沒有說明：%@",
    "Client": "用戶端",
    "Client info": "用戶端資訊",
    "User agent": "User agent",
    "Device ID": "裝置 ID",
    "Made by SideInstaller": "由 SideInstaller 產生",
    "Local user ID": "本地使用者 ID",
    "Serial number": "序號",
    "Not sent": "不傳送",
    "The server's": "伺服器的值",
    "Routing info": "路由資訊",
    "Locale and Xcode": "語言地區與 Xcode",
    "Locale": "語言地區",
    "Time zone": "時區",
    "Xcode version": "Xcode 版本",
    "Client config": "用戶端設定",
    "Reset the client config?": "還原用戶端設定？",
    "SideInstaller goes back to its own values.": "SideInstaller 會改回自己的值。",
    "Use the server's": "使用伺服器的設定",
    "What SideInstaller tells Apple about the device it signs in from. An empty field is SideInstaller's own value; with others, Apple may refuse the sign-in. The file is the one SideStore and siboot use.":
        "SideInstaller 登入時向 Apple 說明的裝置資訊。留空即使用 SideInstaller 自己的值；填寫其他值時，Apple 可能會拒絕登入。檔案與 SideStore 和 siboot 使用的相同。",
    "Apple refuses “<macOS;…>”. Write “<Mac OS X;…>”.": "Apple 會拒絕「<macOS;…>」。請寫成「<Mac OS X;…>」。",
    "Discard changes": "放棄更改",
    "The client config can't be changed while an app is being installed or refreshed.":
        "正在安裝或續簽 App 時無法更改用戶端設定。",
    "%@ can't be that: only plain letters, digits and signs, on one line.":
        "%@ 不能這樣填寫：只能使用一行普通的字母、數字和符號。",
    "Saved. Apple takes this for another device, so SideInstaller signs in again and may ask you for a code.":
        "已儲存。對 Apple 來說這是另一台裝置，因此 SideInstaller 會重新登入，並可能要求你輸入驗證碼。",
    "Saved.": "已儲存。",
    "That's what %@ says. Save to use it.": "這是 %@ 給出的設定。儲存後生效。",
    "Read %@. Save to use it.": "已讀取 %@。儲存後生效。",

    // MARK: - Developer portal

    "Deleting %d of %d": "正在刪除第 %d 個，共 %d 個",
    "Apple kept %d of %d: %@": "Apple 保留了 %d 個，共 %d 個：%@",
    "Saved. %@ gets its app groups once it's signed and installed again.":
        "已儲存。%@ 重新簽署並安裝後才會獲得它的 App 群組。",
    "Apple sent no provisioning profile.": "Apple 沒有傳回描述檔。",
    "Developer portal": "開發者入口網站",
    "Load": "載入",
    "Refused": "已拒絕",
    "App IDs": "App ID",
    "Provisioning profiles": "描述檔",
    "App groups": "App 群組",
    "Devices": "裝置",
    "Search by name or identifier": "按名稱或識別碼搜尋",
    "Apple refused this list: %@": "Apple 拒絕了此列表：%@",
    "Delete all": "全部刪除",
    "Each app signed for your team has one, by its bundle ID.":
        "為你的團隊簽署的每個 App 都有一個，以其 bundle id 區分。",
    "A free Apple ID gets 10 in 7 days, and each expires after 7 days.":
        "免費 Apple ID 每 7 天可註冊 10 個，每個在 7 天後過期。",
    "%d left now.": "現在還剩 %d 個。",
    "What lets an app run on your team's devices. SideInstaller gets the one an app needs as it installs or refreshes it.":
        "它讓 App 能在你團隊的裝置上執行。SideInstaller 會在安裝或續簽 App 時取得所需的描述檔。",
    "Apps in the same group share files. Which ones an app may use is set on its App ID.":
        "同一群組中的 App 可以分享檔案。App 能使用哪些群組，在它的 App ID 上設定。",
    "Apps signed for your team run on these.": "為你的團隊簽署的 App 可在這些裝置上執行。",
    "Register an App ID": "註冊 App ID",
    "Add an app group": "加入 App 群組",
    "Register a device": "註冊裝置",
    "Nothing here yet.": "這裡還沒有內容。",
    "Save the file": "儲存檔案",
    "Copy the identifier": "拷貝識別碼",
    "Disabled": "已停用",
    "Copy the UDID": "拷貝 UDID",
    "Options": "選項",
    "Delete this App ID?": "刪除此 App ID？",
    "Delete this profile?": "刪除此描述檔？",
    "Delete all %d profiles?": "刪除全部 %d 個描述檔？",
    "Delete this app group?": "刪除此 App 群組？",
    "Remove this device?": "移除此裝置？",
    "Its provisioning profiles go with it.": "它的描述檔會一併刪除。",
    "It doesn't give back one of your 10: “%@” stays taken until %@, and an app that uses it can't be refreshed until then.":
        "這不會歸還你 10 個名額中的一個：「%@」會一直被佔用到 %@，在此之前，使用它的 App 無法續簽。",
    "“%@” goes from Apple's portal. Installed apps keep opening until they expire.":
        "「%@」會從 Apple 的入口網站中移除。已安裝的 App 在過期前仍可開啟。",
    "Those made by hand too. Installed apps keep opening until they expire, and Apple makes a new profile at the next install or refresh.":
        "手動建立的也包括在內。已安裝的 App 在過期前仍可開啟，Apple 會在下次安裝或續簽時建立新的描述檔。",
    "Apps that share files through “%@” can't once they're signed again.":
        "透過「%@」分享檔案的 App 在重新簽署後將無法再分享。",
    "Profiles made for “%@” stop counting for it. Apple may keep it in the list as disabled, and on a paid team it still takes its place this membership year.":
        "為「%@」製作的描述檔將不再對它有效。Apple 可能會將它以停用狀態保留在列表中；在付費團隊中，它在本會員年度內仍佔用名額。",
    "Kind": "類型",
    "iPhone, iPad or Apple Watch": "iPhone、iPad 或 Apple Watch",
    "The bundle ID the app is signed with.": "App 簽署所用的 bundle id。",
    "The identifier apps use for the group. It starts with “group.”.": "App 用於該群組的識別碼，以「group.」開頭。",
    "The device's UDID, as a computer shows it in Finder or iTunes.":
        "裝置的 UDID，即電腦在「Finder」或 iTunes 中顯示的那個。",
    "A bundle ID looks like com.example.app: letters, digits, dots and hyphens.":
        "bundle id 的格式類似 com.example.app：只含字母、數字、點和連字元。",
    "An app group's identifier starts with “group.”, like group.com.example.app.":
        "App 群組的識別碼以「group.」開頭，例如 group.com.example.app。",
    "That isn't a UDID: 40 letters and digits, or 8, a hyphen and 16.":
        "這不是 UDID：應為 40 個字母和數字，或 8 個、一個連字元再加 16 個。",
    "Bundle ID": "套裝識別碼",
    "Expires": "過期時間",
    "Save profile": "儲存描述檔",
    "None on.": "未啟用任何功能。",
    "Add capabilities": "加入功能",
    "It has app groups on. Apple tells which only in its profile.":
        "它啟用了 App 群組。具體是哪些，Apple 只在它的描述檔中說明。",
    "Read its app groups": "讀取它的 App 群組",
    "Your team's app groups aren't loaded.": "尚未載入你團隊的 App 群組。",
    "Your team has no app groups yet. Add one under App groups.": "你的團隊還沒有 App 群組。請在「App 群組」中加入一個。",
    "Saving puts these in place of the ones it has.": "儲存後，這些會取代它現有的群組。",

    // MARK: - Client config and the daily refresh

    "You set the client config by hand, and Apple may not take it. Reset it in Settings › Anisette Server › Client config.":
        "你手動設定了用戶端設定，Apple 可能不接受它。請在「設定 › Anisette 伺服器 › 用戶端設定」中還原。",
    "Refresh every day": "每天續簽",
    "In the Shortcuts app, make a new shortcut.": "在「捷徑」App 中新建一個捷徑。",
    "Add “Set VPN”, and have it connect to Loopback.": "加入「設定VPN」，讓它連接到 Loopback。",
    "Add SideInstaller's “Refresh All Apps”, then “Show Notification” with its result.":
        "加入 SideInstaller 的「Refresh All Apps」，再加入「顯示通知」並使用其結果。",
    "Under Automation, add “Time of Day”: Daily and Run Immediately. Then pick the shortcut.":
        "在「自動化」中加入「特定時間」：選「每天」和「立即執行」，然後選擇該捷徑。",
    "Open Shortcuts": "開啟「捷徑」",

    // MARK: - JIT in LiveContainer, and from Shortcuts

    "LiveContainer doesn't have %@ any more, or hides or locks it. Load the apps again.":
        "LiveContainer 中已沒有 %@，或者它被隱藏或鎖定了。請重新載入 App。",
    "%@ isn't on this iPhone, or isn't signed so that a debugger can attach to it.":
        "%@ 不在此 iPhone 上，或者其簽署方式不允許除錯器附加。",
    "%@ quit before JIT was on.": "%@ 在 JIT 開啟之前就退出了。",
    "JIT is on for %@ already. Quit it, then try again.": "%@ 的 JIT 已經開啟。請先退出它，然後重試。",
    "JIT is being turned on for another app. Try again when it's done.":
        "正在為另一個 App 開啟 JIT。完成後請重試。",
    "In LiveContainer": "在 LiveContainer 中",
    "LiveContainer's apps couldn't be read: %@": "無法讀取 LiveContainer 中的 App：%@",
    "No apps to list. Hidden and locked apps, and those LiveContainer shares with its copies, aren't shown.":
        "沒有可列出的 App。隱藏和鎖定的 App，以及 LiveContainer 與其副本分享的 App 不會顯示。",
    "Each opens straight in LiveContainer, with JIT on.": "每個 App 都會直接在 LiveContainer 中開啟，並開啟 JIT。",

    // MARK: - My apps and Settings

    "Refresh them every day with Shortcuts": "用「捷徑」每天續簽",
    "Set by hand": "手動設定",

    // MARK: - Sources: beta builds and screenshots

    "This is a build from before a release, so it may be unstable. It's installed over the copy on this iPhone, which keeps its data.":
        "這是正式發布前的建置版本，可能不穩定。它會覆蓋安裝到此 iPhone 上的副本，並保留其資料。",
    "Beta builds": "測試版",
    "Builds from before a release. They may be unstable.": "正式發布前的建置版本，可能不穩定。",
    "Screenshots": "截圖",

    // MARK: - App IDs: taking over a free one, and one for each extension

    "Use one that's free": "使用一個空閒的",
    "Or use one that's free": "或使用一個空閒的",
    "These App IDs belong to apps that are gone. The app you pick one for is installed under its bundle ID, and its updates and refreshes keep it.":
        "這些 App ID 屬於已不存在的 App。你為其選擇的 App 會以該 bundle id 安裝，之後的更新和續簽都會保留它。",
    "Its extensions get an App ID each, so signing registers %d. Each counts for 7 days.":
        "每個延伸功能都會獲得一個 App ID，因此簽署時會註冊 %d 個。每個會佔用 7 天。",
    "An App ID for each extension": "每個延伸功能一個 App ID",
    "An App ID for its extension takes one more of yours. Only for an app that's refused without it.":
        "為它的延伸功能分配 App ID 會多佔用你的一個。僅適用於沒有它就會被拒絕的 App。",
    "An App ID for each extension takes %d more of yours. Only for an app that's refused without them.":
        "為每個延伸功能分配 App ID 會多佔用你的 %d 個。僅適用於沒有它們就會被拒絕的 App。",
    "Used by %@": "%@ 正在使用",
    "Free: no app uses it": "空閒：沒有 App 使用",
    "Used by": "使用者",
    "No app on this iPhone": "這台 iPhone 上沒有 App 使用",
    "%@ has an extension signed with the app's own profile, and it was refused that way.":
        "%@ 有一個用 App 自身描述檔簽署的延伸功能，因此被拒絕了。",
    "%@ has %d extensions signed with the app's own profile, and it was refused that way.":
        "%@ 有 %d 個用 App 自身描述檔簽署的延伸功能，因此被拒絕了。",
    "Its extensions were refused": "它的延伸功能被拒絕了",
    "With an App ID of its own it may work: that takes one more of your App IDs. Or leave it out under Customize.":
        "給它單獨的 App ID 或許就能用：會多佔用你的一個 App ID。也可以在「自訂」中去掉它。",
    "With an App ID each they may work: that takes %d more of your App IDs. Or leave extensions out under Customize.":
        "給每個延伸功能一個 App ID 或許就能用：會多佔用你的 %d 個 App ID。也可以在「自訂」中去掉延伸功能。",
    "Give each an App ID": "給每個延伸功能一個 App ID",

    // MARK: - Deleting an app, signing it again and updating all

    "An install is already running. Wait for it to finish, then update.": "已有安裝正在進行。請等它完成後再更新。",
    "An install is already running. Wait for it to finish, then delete the app.":
        "已有安裝正在進行。請等它完成後再刪除此 App。",
    "Nothing was updated.": "沒有更新任何內容。",
    "Downloading %@": "正在下載 %@",
    "Updating %@": "正在更新 %@",
    "Updated %d of %d apps.": "已更新 %2$d 個 App 中的 %1$d 個。",
    "Updated %@.": "已更新 %@。",
    "The app and its data are deleted from this iPhone.": "該 App 及其資料將從這台 iPhone 上刪除。",
    "Your apps are being refreshed. Wait for that to finish, then try again.":
        "正在續簽你的 App。請等它完成後重試。",
    "What the source has for %@ isn't an IPA.": "來源中 %@ 對應的檔案不是 IPA。",
    "The source has another app there now (%@).": "來源在那裡現在提供的是另一個 App（%@）。",
    "SideInstaller doesn't have its IPA any more.": "SideInstaller 已沒有它的 IPA。",
    "Update %@?": "更新 %@？",
    "Update %d apps?": "更新 %d 個 App？",
    "Update all": "全部更新",
    "They're downloaded from their sources, signed and installed over the copies on this iPhone, which keep their data.":
        "會從各自的來源下載、簽署，並覆蓋安裝這台 iPhone 上的 App，資料會保留。",

    // MARK: - Apple Watch

    "Tap Trust on your Apple Watch": "請在 Apple Watch 上點一下「信任」",
    "Installing on your Apple Watch": "正在安裝到 Apple Watch",
    "Not on the Watch yet": "尚未裝到 Watch",
    "Your Apple Watch asks whether to trust SideInstaller, this one time. Keep it unlocked and close to your iPhone.":
        "Apple Watch 會詢問是否信任 SideInstaller，僅此一次。請讓它保持解鎖並靠近 iPhone。",
    "Skip the Apple Watch app": "跳過 Apple Watch App",
    "Install on Apple Watch": "安裝到 Apple Watch",
    "Its Apple Watch app goes to the Watch paired with this iPhone, and needs App IDs of its own.":
        "它的 Apple Watch App 會裝到與這台 iPhone 配對的 Watch 上，並需要自己的 App ID。",
    "Install its Apple Watch app": "安裝它的 Apple Watch App",
    "Its Apple Watch app was left out: no paired Apple Watch was found.":
        "已去掉它的 Apple Watch App：沒有找到已配對的 Apple Watch。",
    "Its Apple Watch app doesn't run on this Watch.": "它的 Apple Watch App 無法在這台 Watch 上執行。",
    "Its Apple Watch app wasn't installed. Unlock the Watch, keep it close and refresh the app to try again.":
        "它的 Apple Watch App 沒有安裝。請解鎖 Watch 並將其放在附近，然後續簽此 App 以重試。",
    "Its Apple Watch app wasn't refreshed: %@": "它的 Apple Watch App 沒有續簽：%@",

    // MARK: - Apple TV

    "That Apple TV isn't paired any more.": "該 Apple TV 已不再配對。",
    "Join Wi-Fi first: the Apple TV has to be on the same network as this iPhone.":
        "請先加入 Wi-Fi：Apple TV 必須與這台 iPhone 在同一網路中。",
    "Connecting to %@": "正在連線 %@",
    "%@ no longer accepts SideInstaller's pairing. Pair it again.":
        "%@ 不再接受 SideInstaller 的配對。請重新配對。",
    "%@ doesn't answer. Turn it on, on the same Wi-Fi as this iPhone, then try again.":
        "%@ 沒有回應。請將它開啟，並與這台 iPhone 連接同一 Wi-Fi，然後重試。",
    "Looking for an Apple TV": "正在尋找 Apple TV",
    "SideInstaller found no Apple TV that's ready to pair. On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices and stay on that page, then try again. If it's open already, check that Local Network is on for SideInstaller in this iPhone's Settings.":
        "SideInstaller 沒有找到可以配對的 Apple TV。請在 Apple TV 上開啟「設定 › 遙控器與裝置 › Remote App 與裝置」，停留在該頁面，然後重試。如果已經開啟，請檢查這台 iPhone 的「設定」中 SideInstaller 的「區域網路」是否已開啟。",
    "Paired with %@, but it doesn't answer yet. Try to install an app in a moment.":
        "已與 %@ 配對，但它還沒有回應。請稍後試著安裝一個 App。",
    "The Apple TV wants a pause after so many tries. Pair again in %d seconds.":
        "嘗試次數太多，Apple TV 要求暫停。請在 %d 秒後重新配對。",
    "The Apple TV didn't finish pairing. Open its Remote App and Devices page again, then try again.":
        "Apple TV 沒有完成配對。請重新開啟它的「Remote App 與裝置」頁面，然後重試。",
    "That wasn't the code. Open the Remote App and Devices page on the Apple TV again, then try again.":
        "代碼不對。請在 Apple TV 上重新開啟「Remote App 與裝置」頁面，然後重試。",
    "Paired with %@.": "已與 %@ 配對。",
    "Turn on Developer Mode there too: Settings › Privacy & Security › Developer Mode.":
        "也請在那裡開啟開發者模式：「設定 › 隱私權與安全性 › 開發者模式」。",
    "Signing %@": "正在簽署 %@",
    "This Apple TV already has three apps signed with a free Apple ID, the most tvOS allows, counting expired ones. Delete one of them, then try again.":
        "這台 Apple TV 上已有三個用免費 Apple ID 簽署的 App，這是 tvOS 允許的上限，已過期的也算在內。請刪除其中一個，然後重試。",
    "%@ isn't an Apple TV app.": "%@ 不是 Apple TV App。",
    "SideInstaller can't read that IPA any more. Import it again.":
        "SideInstaller 已無法讀取該 IPA。請重新匯入。",
    "%@ needs tvOS %@ or later, and this Apple TV runs tvOS %@.":
        "%@ 需要 tvOS %@ 或以上版本，而這台 Apple TV 執行的是 tvOS %@。",
    "Signing in to Apple": "正在登入 Apple",
    "%@ is on %@.": "%@ 已裝到 %@。",
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Import it and install it again.":
        "這次需要重新簽署 %@，但 SideInstaller 沒有安裝它時所用的 IPA。請匯入該 IPA 並重新安裝。",
    "SideInstaller hasn't installed an app on an Apple TV yet, so there's nothing to refresh.":
        "SideInstaller 還沒有在 Apple TV 上安裝過 App，因此沒有可續簽的內容。",
    "Deleting %@": "正在刪除 %@",
    "Forget %@?": "忘記 %@？",
    "Forget": "忘記",
    "To install apps there again, pair it again.": "要再次在那裡安裝 App，請重新配對。",
    "SideInstaller can't refresh its apps any more: each stops opening once its days run out.":
        "SideInstaller 將無法再續簽它的 App：每個 App 在天數用完後就無法開啟。",
    "Stopping after this step": "將在此步驟後停止",
    "That wasn't the code. Type the new one the Apple TV shows.": "代碼不對。請輸入 Apple TV 顯示的新代碼。",
    "Type the code the Apple TV shows.": "請輸入 Apple TV 顯示的代碼。",
    "Code": "代碼",
    "Pair": "配對",
    "Which Apple TV?": "選擇哪台 Apple TV？",
    "Pair another Apple TV": "配對另一台 Apple TV",
    "Pair your Apple TV": "配對你的 Apple TV",
    "Connect the Apple TV and this iPhone to the same network.": "將 Apple TV 和這台 iPhone 連接到同一網路。",
    "On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices, and stay on that page.":
        "在 Apple TV 上開啟「設定 › 遙控器與裝置 › Remote App 與裝置」，並停留在該頁面。",
    "Tap Pair here, then type the code the Apple TV shows.": "在此處點一下「配對」，然後輸入 Apple TV 顯示的代碼。",
    "Apps made for Apple TV are signed with your Apple ID, as on this iPhone, and last 7 days on a free one.":
        "為 Apple TV 製作的 App 會用你的 Apple ID 簽署，與這台 iPhone 上一樣；使用免費 Apple ID 時有效期為 7 天。",
    "SideInstaller hasn't put an app there yet.": "SideInstaller 還沒有在那裡安裝過 App。",
    "Install an app": "安裝 App",
    "Install on %@": "安裝到 %@",
    "Only apps made for Apple TV (tvOS) run there. They use your Apple ID's App IDs, too.":
        "那裡只能執行為 Apple TV（tvOS）製作的 App。它們也會佔用你 Apple ID 的 App ID。",
    "Installed on": "安裝位置",
    "Sign again": "重新簽署",
    "Delete app": "刪除 App",
    "Delete %@?": "刪除 %@？",
    "The app and its data are deleted from the Apple TV.": "該 App 及其資料將從 Apple TV 上刪除。",
    "On Apple TV": "在 Apple TV 上",
    "Minimum tvOS": "最低 tvOS",
    "SideInstaller is busy with your Apple TV. Wait for it to finish, then try again.":
        "SideInstaller 正在處理你的 Apple TV。請等它完成後重試。",
    "Apple wouldn't register the Apple TV (%@).": "Apple 未註冊這台 Apple TV（%@）。",
    "%@ is an Apple TV app. Install it from Tools › Apple TV.":
        "%@ 是 Apple TV App。請從「工具 › Apple TV」安裝。",

    // MARK: - LiveContainer: its copies, and installing into it

    "It takes no App ID there, and isn't one of a free Apple ID's 3 apps.":
        "它在那裡不佔用 App ID，也不計入免費 Apple ID 的 3 個 App。",
    "Install as": "安裝為",
    "LiveContainer2 and 3 open the apps you convert to shared apps in LiveContainer, so two of those can be open at once. Install LiveContainer itself first. Each copy counts as one of the three apps a free Apple ID allows.":
        "LiveContainer2 和 3 可開啟你在 LiveContainer 中轉換為分享 App 的 App，因此可以同時開啟兩個。請先安裝 LiveContainer 本體。每個副本都計入免費 Apple ID 允許的三個 App。",
    "Install LiveContainer with this Apple ID first: its copies share its apps.":
        "請先用這個 Apple ID 安裝 LiveContainer：它的副本與它分享 App。",
    "SideInstaller makes copies of LiveContainer with an Apple ID only. Pick yours under Settings › Signing.":
        "SideInstaller 只能用 Apple ID 製作 LiveContainer 的副本。請在「設定 › 簽署」中選擇你的 Apple ID。",
    "Opening LiveContainer": "正在開啟 LiveContainer",
    "LiveContainer has %@ and installs it now.": "LiveContainer 已收到 %@，正在安裝。",
    "Waiting for LiveContainer to ask for %@": "正在等待 LiveContainer 請求 %@",
    "LiveContainer is getting %@": "LiveContainer 正在接收 %@",
    "LiveContainer stopped reading the app. Try again.": "LiveContainer 停止了讀取此 App。請重試。",
    "LiveContainer didn't ask for the app. Open it, close what runs in it, then try again.":
        "LiveContainer 沒有請求此 App。請開啟它，關閉其中正在執行的內容，然後重試。",

    // MARK: - Links that add a source

    "Add this source?": "加入這個來源？",
    "Its apps, their updates and its news show under Sources. Only add a source you trust: anyone can publish one.":
        "它的 App、更新和新聞會顯示在「來源」中。任何人都可以發布來源，請只加入你信任的來源。",
    "That link has no source in it. It needs ?url= followed by the https:// address of the source.":
        "該連結中沒有來源。它需要 ?url=，後面接來源的 https:// 網址。",
    "That link names no app. It needs ?app= followed by the app's bundle ID.":
        "該連結沒有指明 App。它需要 ?app=，後面接 App 的 bundle id。",

    // MARK: - Sources: news, and their links in and out

    "There's no source link in it.": "其中沒有來源連結。",
    "Added %d sources.": "已加入 %d 個來源。",
    "Added 1 source.": "已加入 1 個來源。",
    "You already had %d of them.": "其中 %d 個你已經有了。",
    "You already had 1 of them.": "其中 1 個你已經有了。",
    "%d more": "另外 %d 個",
    "Not added: %@": "未加入：%@",
    "News": "新聞",
    "Show all %d": "顯示全部 %d 條",
    "Copy the links": "拷貝連結",
    "Save as a file": "儲存為檔案",
    "Import sources": "匯入來源",
    "Copy a link that adds it": "拷貝可加入它的連結",
    "Read this source": "讀取這個來源",
    "Show its news": "顯示它的新聞",
    "Paste the links of sources, one under the other, or choose a file with them.":
        "貼上來源的連結，每行一個，或選取包含連結的檔案。",
    "Choose a file": "選取檔案",
    "Show %@": "顯示 %@",
    "Read more": "閱讀更多",

    // MARK: - JIT: own scripts and Home Screen icons

    "%@ stopped: %@": "%@ 已停止：%@",
    "In Settings, tap Profile Downloaded, then Install. After that, the icon for %@ is on the Home Screen.":
        "在「設定」中點一下「已下載描述檔」，然後點一下「安裝」。之後，%@ 的圖像會出現在主畫面上。",
    "Safari didn't take the profile. Try again, and tap Allow when Safari asks.":
        "Safari 沒有接收描述檔。請重試，並在 Safari 詢問時點一下「允許」。",
    "LiveContainer's script": "LiveContainer 的腳本",
    "%@ isn't a script SideInstaller can keep: a .js file up to 512 KB.":
        "%@ 不是 SideInstaller 能儲存的腳本：需為不超過 512 KB 的 .js 檔案。",
    "%@ isn't a script that can run: %@": "%@ 不是可以執行的腳本：%@",
    "Add to the Home Screen": "加入主畫面",
    "Open Safari": "開啟 Safari",
    "An icon that opens %@ with JIT, through SideInstaller. Safari asks about a profile: tap Allow, then Done. Then, in Settings, tap Profile Downloaded and Install.":
        "一個透過 SideInstaller 以 JIT 開啟 %@ 的圖像。Safari 會詢問描述檔：點一下「允許」，再點一下「完成」。然後在「設定」中點一下「已下載描述檔」和「安裝」。",
    "Remove %@?": "移除 %@？",
    "Apps that use it go back to Auto.": "使用它的 App 會恢復為「自動」。",
    "Home Screen icon": "主畫面圖像",
    "Your own scripts": "你自己的腳本",
    "JIT scripts made for StikDebug (.js). Pick one in the menu under an app's name.":
        "為 StikDebug 製作的 JIT 腳本（.js）。在 App 名稱下方的選單中選擇。",
    "Import a script": "匯入腳本",
    "With JIT on, as soon as this iPhone's debugger is ready.": "開啟 JIT 後，這台 iPhone 的除錯器一準備好就會開啟。",

    // MARK: - Mobile Data Mode with Clash Mi

    "No Wi-Fi around? With the free app Clash Mi in place of WireGuard it works on mobile data too: SideInstaller's Settings show how, under Backup connection.":
        "附近沒有 Wi-Fi？用免費 App Clash Mi 代替 WireGuard，就能在行動數據下使用：方法見 SideInstaller 的「設定」中的「備用連線」。",
    "Use mobile data": "使用行動數據",
    "On mobile data": "正在使用行動數據",
    "On mobile data, SideInstaller connects with Mobile Data Mode, which needs a VPN that keeps going in Airplane Mode. WireGuard pauses then; the free app Clash Mi doesn't.":
        "在行動數據下，SideInstaller 透過行動數據模式連接，這需要一個在飛航模式下仍保持執行的 VPN。WireGuard 此時會暫停；免費 App Clash Mi 則不會。",
    "Get Clash Mi from the App Store.": "從 App Store 取得 Clash Mi。",
    "Tap Add to Clash Mi, then Add there.": "點一下「加入 Clash Mi」，然後在其中點一下「加入」。",
    "In Clash Mi, pick the profile SideInstaller and connect. Then come back here.":
        "在 Clash Mi 中選擇描述檔 SideInstaller 並連接。然後回到這裡。",
    "Add to Clash Mi": "加入 Clash Mi",
    "Waiting for Clash Mi to add the profile…": "正在等待 Clash Mi 加入描述檔…",
    "It works on Wi-Fi too. Unlike WireGuard's, this VPN carries all of this iPhone's traffic, which goes on as it is.":
        "在 Wi-Fi 下也能用。與 WireGuard 的不同，這個 VPN 會承載這台 iPhone 的所有流量，流量仍照常傳輸。",
    "Clash Mi has the profile. Pick SideInstaller in it and connect.":
        "Clash Mi 已有該描述檔。請在其中選擇 SideInstaller 並連接。",
    "Clash Mi isn't installed on this iPhone.": "這台 iPhone 上沒有安裝 Clash Mi。",
    "Clash Mi didn't add the profile. Tap Add to Clash Mi, then Add there.":
        "Clash Mi 沒有加入描述檔。請點一下「加入 Clash Mi」，然後在其中點一下「加入」。",

    // MARK: - Proxy

    "Proxy": "代理伺服器",
    "The proxy can't be reached. Check its address and port.": "無法連線代理伺服器。請檢查位址和連接埠。",
    "That isn't a proxy of this kind.": "這不是此類型的代理伺服器。",
    "The proxy refused the user name or password.": "代理伺服器拒絕了使用者名稱或密碼。",
    "The proxy answers, but the internet can't be reached through it.": "代理伺服器有回應，但無法透過它連上網際網路。",
    "The proxy didn't answer in time.": "代理伺服器沒有及時回應。",
    "The proxy is connected.": "代理伺服器已連線。",
    "The proxy is connected, but %@ doesn't answer through it.": "代理伺服器已連線，但 %@ 無法透過它回應。",
    "Use the proxy": "使用代理伺服器",
    "For a network that blocks Apple or GitHub. Signing in, the sources and downloads go through it; installing on this iPhone doesn't.":
        "用於封鎖 Apple 或 GitHub 的網路。登入、來源和下載會經過代理伺服器；安裝到這台 iPhone 則不會。",
    "Address and port": "位址和連接埠",
    "User name, if it has one": "使用者名稱（如有）",
    "Password (unchanged)": "密碼（未更改）",
    "Password, if it has one": "密碼（如有）",
    "Connect": "連接",
    "Connecting…": "正在連線…",
    "Type its address and port, such as proxy.example.com:8080.":
        "輸入位址和連接埠，例如 proxy.example.com:8080。",
    "Remove the proxy": "移除代理伺服器",

    // MARK: - About

    "Where taking over App IDs, Apple TV, the Apple Watch and more come from. By barismd, MIT.":
        "重複使用 App ID、Apple TV、Apple Watch 等功能的來源。barismd 開發，MIT。",
    "How an app gets to the Apple Watch through the iPhone. By AdminZachary, MIT.":
        "App 透過 iPhone 裝到 Apple Watch 的方法。AdminZachary 開發，MIT。",

    // MARK: - Certificates iOS refuses, and SideInstaller updating itself

    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. Under Tools › Certificates, revoke the one SideInstaller signs with, then try again: it gets a new one.":
        "iOS 表示用來簽署此 App 的憑證已不再有效：它已被撤銷或已到期。請在「工具 › 憑證」中撤銷 SideInstaller 用來簽署的憑證，然後重試：它會取得新的憑證。",
    "iOS says your certificate “%@” is no longer valid: it was revoked or has run out. Import another one under Settings › Signing, or pick your Apple ID there.":
        "iOS 表示你的憑證「%@」已不再有效：它已被撤銷或已到期。請在「設定 › 簽署」中匯入另一個憑證，或在那裡改用你的 Apple ID。",
    "This app's provisioning profile is banned (0xe8008024), so the device won't install it. Signing it again probably won't help: sign in with another Apple ID.":
        "此 App 的描述檔已被封鎖（0xe8008024），因此裝置不會安裝它。重新簽署多半也沒有用：請用另一個 Apple ID 登入。",
    "Your provisioning profile “%@” is banned (0xe8008024), so iOS won't install apps signed with it. Import another certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "你的描述檔「%@」已被封鎖（0xe8008024），因此 iOS 不會安裝用它簽署的 App。請在「設定 › 簽署」中匯入另一個憑證和描述檔，或在那裡改用你的 Apple ID。",
    "iOS refused your certificate":
        "iOS 拒絕了你的憑證",
    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. If this iPhone's date is wrong, set it right and tap Install again. Otherwise revoke the certificate: SideInstaller gets a new one and the install continues. It can't be undone.":
        "iOS 表示用來簽署此 App 的憑證已不再有效：它已被撤銷或已到期。如果這部 iPhone 的日期不對，請調正後再點一下「安裝」。否則請撤銷該憑證：SideInstaller 會取得新的憑證並繼續安裝。此操作無法還原。",
    "SideInstaller closes when the new version is in place. That's iOS replacing it, not a crash: open it again from the Home Screen.":
        "新版本就位後，SideInstaller 會關閉。這是 iOS 在替換它，不是當機：請從主畫面重新打開。",
    "Open it again in a moment.":
        "請稍後重新打開。",
    "This is the new SideInstaller, version %@. iOS closed the old one to put it in place.":
        "這是新的 SideInstaller，版本 %@。iOS 關閉了舊版本，以便換上新版本。",
]

import Foundation

/// Simplified Chinese translations (same rules as `spanishStrings`). Uses Apple's
/// zh-Hans wording for Settings paths and "tap", full-width punctuation, 吊销 for
/// "revoke", and 你 for "you".

let chineseStrings: [String: String] = [

    // MARK: - Shared

    "Expiry date": "到期日",
    "%@（已过期）": "%@（已过期）",
    "%@（今天到期）": "%@（今天到期）",
    "%@（剩 %d 天）": "%@（剩 %d 天）",
    "Signed date": "签名日期",
    "Bundle ID": "Bundle ID",
    "Not enough free space on this iPhone to download this IPA — it needs %@, but only %@ is free. Free some space and try again.":
        "这台 iPhone 剩余空间不足，下载这个 IPA 需要 %@，但只剩 %@。清理一些空间后再试。",
    "Free space: %@": "剩余空间：%@",
    "Apple ID":
        "Apple ID",
    "Cancel": "取消",
    "Copy": "复制",
    "Copy logs": "复制日志",
    "Email": "电子邮件",
    "No unsigned IPA in the library.":
        "文件库里没有未签名 IPA。",
    "Once the install starts, tap the Install button at the bottom to see progress.":
        "安装开始后，点底部出现的“安装”按钮看进度。",
    "Password": "密码",
    "Install": "安装",
    // U-UI (0.9.102): new tab bar / source + file list redesign.
    "Apps": "应用",
    "Pick an IPA to install with your Apple ID.":
        "选一个 IPA，用 Apple ID 安装。",
    "Signing method":
        "签名方式",
    "Sources": "源",
    "AppStore": "AppStore",
    "企业证书":
        "企业证书",
    "用 Apple ID 安装":
        "用 Apple ID 安装",
    "软件源": "软件源",
    "文件列表": "文件列表",
    "筛选": "筛选",
    "正在刷新数据中…": "正在刷新数据中…",
    "最后更新：%@": "最后更新：%@",
    "应用文件夹库": "应用文件夹库",
    "应用 - %@": "应用 - %@",
    "No downloaded IPAs. Ones you install from a source or a file are cached here.": "还没有下载的 IPA。从源或文件安装的会缓存在这里。",
    "%d 个 IPA · %@": "%d 个 IPA · %@",
    "清空全部": "清空全部",
    "清空全部 %d 个下载？": "清空全部 %d 个下载？",
    "还没有文件。点上面「导入文件」放 IPA 进来，或在源页面下载后这里会出现。": "还没有文件。点上面「导入文件」放 IPA 进来，或在源页面下载后这里会出现。",
    "文件库里还没有没签过的 IPA。去文件页导入一个，或者去设置里的企业证书页点「从文件导入」。": "文件库里还没有没签过的 IPA。去文件页导入一个，或者去设置里的企业证书页点「从文件导入」。",
    "先去设置里的企业证书页，把证书、描述文件和密码备齐。": "先去设置里的企业证书页，把证书、描述文件和密码备齐。",
    "还没有已签名的 IPA。用设置里企业证书页的「仅签名」签好就会存到这里，随时能装、能分享。": "还没有已签名的 IPA。用设置里企业证书页的「仅签名」签好就会存到这里，随时能装、能分享。",
    "Installing": "正在安装",
    "Installed": "已安装",
    "Install history": "安装历史",
    "No installs yet.": "暂无安装记录。",
    "Something went wrong": "出了点问题",
    "an app by Frizzle": "由 Frizzle 打造的应用",
    "device": "设备",

    // MARK: - Welcome

    "I have accepted the": "我已接受",
    "Start": "开始",

    // Pre-iOS 27: the pairing file has to be imported

    "You'll need a pairing file": "你需要一个配对文件",
    "Free Apple ID limits": "免费 Apple ID 限制",
    "A free Apple ID signs apps for 7 days, with at most 3 apps, 10 App IDs a week, and 3 devices. Enterprise certificates don't have these limits.": "免费 Apple ID 签的 App 只有 7 天有效期，最多装 3 个 App，每周 10 个 App ID，最多 3 台设备。企业证书不受这些限制。",
    "This iPhone runs iOS %@. Only iOS %@ can pair with itself, so you'll have to make a pairing file on a computer — with jitterbugpair or pymobiledevice3 — and import it in the app. SideInstaller walks you through it.":
        "本机运行 iOS %@。只有 iOS %@ 能与自身配对，因此你需要在电脑上用 jitterbugpair 或 pymobiledevice3 生成配对文件，再导入到 App 中。SideInstaller 会逐步引导你。",

    // iOS 27 runs on this iPhone: recommended at setup

    "Update to iOS %@": "更新到 iOS %@",
    "This iPhone can run iOS %@, where SideInstaller works without a computer: the iPhone pairs with itself, so there's no pairing file to make. Update in Settings › General › Software Update.":
        "此 iPhone 可以运行 iOS %@。在该版本上，SideInstaller 无需电脑即可使用：iPhone 会与自身配对，因此无需生成配对文件。请在 设置 › 通用 › 软件更新 中更新。",
    "OK": "好",

    // MARK: - Account setup & Settings › Account

    "Sign in with your Apple ID": "使用你的 Apple ID 登录",
    "Don't worry, these are stored locally":
        "别担心，这些信息只保存在本机",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in.":
        "保存在本机的钥匙串中，仅在登录时发送给 Apple。",
    "Continue": "继续",
    "Set this up later": "稍后设置",
    "Add Apple ID": "添加 Apple ID",
    "Edit Apple ID": "编辑 Apple ID",
    "Save": "存储",
    "Enter the password again to save this Apple ID.": "请再次输入密码以保存此 Apple ID。",
    "Account": "账户",
    "In use": "使用中",
    "Edit": "编辑",
    "Remove": "移除",
    "No Apple ID saved yet. Add one and SideInstaller will use it for every sign-in.":
        "尚未保存 Apple ID。添加一个后，SideInstaller 每次登录都会使用它。",
    "Remove this Apple ID?": "移除此 Apple ID？",
    "“%@” and its saved password will be deleted from this iPhone. Nothing changes on your Apple account.":
        "“%@”及其保存的密码将从本机删除。你的 Apple 账户不会有任何变化。",
    "This iPhone's keychain refused to store the password (error %d), so it's kept only until SideInstaller quits.":
        "本机钥匙串拒绝保存该密码（错误 %d），因此密码只会保留到 SideInstaller 退出为止。",
    "No Apple ID saved. Add one in Settings › Account.": "尚未保存 Apple ID。请在“设置 › 账户”中添加一个。",

    "Add your Apple ID": "添加你的 Apple ID",
    "Open Settings with the gear at the top right.": "点按右上角的齿轮打开设置。",
    "Under Account, tap “Add Apple ID” and enter your email and password.":
        "在“账户”一节中点按“添加 Apple ID”，然后输入你的电子邮件和密码。",

    // MARK: - Tabs, Tools menu & two-factor prompt

    "Tools": "工具",

    // MARK: - Tabs & two-factor prompt

    "Pairing": "配对",
    "Certificates": "证书",
    "Two-Factor Code": "双重认证验证码",
    "6-digit code": "6 位验证码",
    "Enter the code Apple just sent to your trusted device.":
        "请输入 Apple 刚刚发送到你受信任设备的验证码。",
    "Enter the code Apple texted to %@.":
        "输入 Apple 通过短信发送到 %@ 的验证码。",
    "Enter the code Apple texted to your phone.":
        "输入 Apple 通过短信发送到你手机的验证码。",
    "Apple is calling %@. Enter the code you hear.":
        "Apple 正在拨打 %@。请输入你听到的验证码。",
    "Apple is calling your phone. Enter the code you hear.":
        "Apple 正在拨打你的电话。请输入你听到的验证码。",
    "Choose how Apple should send your verification code.":
        "选择 Apple 发送验证码的方式。",
    "Choose How to Get a Code":
        "选择获取验证码的方式",
    "Verify":
        "验证",
    "Didn't get it?":
        "没有收到？",
    "Send a new code to my devices":
        "向我的设备发送新验证码",
    "Text me a new code":
        "通过短信给我发送新验证码",
    "Call me again":
        "再次给我打电话",
    "Send a code to my Apple devices":
        "向我的 Apple 设备发送验证码",
    "Text %@":
        "发短信到 %@",
    "Call %@":
        "拨打 %@",
    "Checking the code…":
        "正在验证验证码…",
    "Requesting a new code…":
        "正在请求新验证码…",
    "Sending a code to your devices…":
        "正在向你的设备发送验证码…",
    "Texting a code to %@…":
        "正在通过短信将验证码发送到 %@…",
    "Calling %@…":
        "正在拨打 %@…",

    // MARK: - Install tab

    "Tunnel connected": "隧道已连接",
    "Tunnel off": "隧道已关闭",
    "Tunnel standby": "隧道待启动",
    "Update available": "有可用更新",
    "SideInstaller %@ is still being published — try again later.": "SideInstaller %@ 还在发布中，稍后再试。",
    "SideInstaller %@ is available — you're on %@.":
        "SideInstaller %@ 已发布 —— 你当前使用的是 %@。",
    "Get the latest version": "获取最新版本",
    "Release": "渠道",
    "Reinstall": "重新安装",
    "Install %@": "安装 %@",
    "Custom .ipa": "自定义 .ipa",
    "Import .ipa": "导入 .ipa",
    "Importing…": "正在导入…",
    "Replace": "更换",
    "or": "或",
    "Paste a download link": "粘贴下载链接",
    "SideInstaller recognizes this as %@ and sets it up just like its own download.":
        "SideInstaller 识别出这是 %@，会像它自己下载的版本一样完成设置。",
    "Downloading… %d%%": "正在下载… %d%%",
    "Downloading": "正在下载",
    "Queued": "排队中",
    "iOS %@ required": "需要 iOS %@",
    "This iPhone runs iOS %@, which SideInstaller can't install on. Update to iOS %@ or later in Settings › General › Software Update.":
        "此 iPhone 运行的是 iOS %@，SideInstaller 无法在该版本上安装。请在 设置 › 通用 › 软件更新 中更新到 iOS %@ 或更高版本。",
    "Pairing code": "配对码",
    "Type this into the prompt in Settings.":
        "将它输入到 设置 中的提示框内。",
    "Install stopped": "安装已停止",
    "Close": "关闭",
    "Yes": "是",
    "No": "否",
    "Closing this popup will end the process. Are you sure?":
        "关闭此弹窗将终止当前流程。确定要关闭吗？",
    "Cancel the install?": "要取消安装吗？",
    "%@ is installed. Finish the trust step above to open it.":
        "%@ 已安装。完成上面的信任步骤即可打开。",
    "%@ is installed. Finish the trust step below to open it.":
        "%@ 已安装。完成下面的信任步骤即可打开。",
    "Success: last steps": "成功：最后几步",
    "Action needed": "需要操作",
    "Step %@ of %@": "第 %@ 步，共 %@ 步",
    "Show all steps": "显示所有步骤",
    "Show fewer steps": "收起步骤",

    // MARK: - LocalDevVPN

    "Connect LocalDevVPN to scan and install. The write runs over its tunnel.":
        "连接 LocalDevVPN 以扫描和安装。写入走它的隧道。",
    "Connect LocalDevVPN. Spoofing runs over its tunnel, like everything else here.":
        "连接 LocalDevVPN。和这里的其他功能一样，模拟也走它的隧道。",
    "LocalDevVPN isn't connected. Connect it, then try again.": "LocalDevVPN 未连接。请先连接，然后重试。",
    "No loopback VPN is connected, and automatic tunnel start is off. Turn on “Start LocalDevVPN when needed” in Settings, then tap Install again.": "没有连接回环 VPN，且自动启动隧道已关闭。请在设置里打开“需要时启动 LocalDevVPN”，然后再点安装。",
    "Connect LocalDevVPN": "连接 LocalDevVPN",
    "Install LocalDevVPN from the App Store and open it.": "从 App Store 安装 LocalDevVPN 并打开它。",
    "If GitHub is blocked where you are, use a VPN that can proxy your traffic too: iOS runs one VPN at a time, so a local-only tunnel leaves nothing to download SideStore through.":
        "如果你所在的地区无法访问 GitHub，请使用同时能代理流量的 VPN：iOS 一次只能运行一个 VPN，仅限本地的隧道会让 SideStore 无法下载。",

    // MARK: - Install steps

    "Connect the VPN": "连接 VPN",
    "Get pairing file": "获取配对文件",
    "Open the device link": "打开设备连接",
    "Sign in to Apple ID": "登录 Apple ID",
    "Download %@": "下载 %@",
    "Use your imported IPA": "使用已导入的 IPA",
    "Use a custom .ipa instead": "改用自定义 .ipa",
    "Pick an .ipa to install.": "请选择要安装的 .ipa。",
    "Signed with the Apple ID and installed as it is, without a pairing file.": "用该 Apple ID 签名后原样安装，不附带配对文件。",
    "Open %@.": "打开 %@。",
    "Sign the app": "为应用签名",
    "Finish setup": "完成设置",

    // MARK: - Pairing tab

    "Pairing file ready": "配对文件已就绪",
    "No pairing file": "没有配对文件",
    "Pairing file": "配对文件",
    "Pairing file is being generated. Wait for it to finish, then try again.": "正在生成配对文件，请等它完成再试。",
    "Pairing…": "正在配对…",
    "Regenerate": "重新生成",
    "Generate pairing file": "生成配对文件",
    "Export pairing file": "导出配对文件",
    "Pair in Settings": "在 设置 中配对",
    "Install into an app": "安装到应用",
    "Scanning": "正在扫描",
    "Rescan apps": "重新扫描应用",
    "Scan installed apps": "扫描已安装的应用",
    "%d supported app installed": "已安装 %d 个受支持的应用",
    "%d supported apps installed": "已安装 %d 个受支持的应用",
    "No supported apps found": "未找到受支持的应用",
    "Install an app like SideStore, StikDebug, or Feather first, then rescan.":
        "请先安装 SideStore、StikDebug 或 Feather 之类的应用，然后重新扫描。",
    "Install pairing": "安装配对文件",
    "Pairing file ready. You can export it or install it into an app below.":
        "配对文件已就绪。你可以导出，或安装到下面的某个应用中。",
    "Pairing file installed into %@.": "配对文件已安装到 %@。",
    "Install pairing into all apps": "将配对文件安装到所有应用",
    "Installing into all apps": "正在安装到所有应用",
    "Pairing file installed into all %d apps.": "配对文件已安装到全部 %d 个应用。",
    "Couldn't write into %@.": "无法写入 %@。",
    "The %@ record isn't a plist dictionary.": "%@ 记录不是 plist 字典。",

    // Importing a pairing file (required below iOS 27, under Advanced from 27)

    "Import pairing file": "导入配对文件",
    "How do I make one?": "怎么生成？",
    "(Optional)": "（可选）",
    "imported pairing file": "已导入配对文件",
    "No pairing file yet — tap “Import pairing file” first.": "还没有配对文件 — 请先点按“导入配对文件”。",
    "Pairing file missing — import it first.": "缺少配对文件 — 请先导入。",
    "%@ isn't a pairing file. Pick the file your computer made — a .mobiledevicepairing or .plist holding this iPhone's pair record.":
        "%@ 不是配对文件。请选择电脑生成的文件 — 包含本机配对记录的 .mobiledevicepairing 或 .plist。",
    "%@ isn't installed on this iPhone, so there's nowhere to import the certificate.":
        "%@ 未安装在这台 iPhone 上，证书无法导入。",
    "iOS %@ can't create its own pairing file — that needs iOS %@. Import one made on a computer under “Pairing file”, then try again.":
        "iOS %@ 无法自行生成配对文件，那需要 iOS %@。请在“配对文件”中导入一个在电脑上生成的文件，然后重试。",

    // MARK: - Pairing service status

    "connected": "已连接",
    "failed: %@": "失败：%@",
    "Pairing is already in progress.": "配对已在进行中。",
    "Local Network permission is off. Enable it in Settings › SideInstaller › Local Network, then try again.":
        "本地网络权限已关闭。请在 设置 › SideInstaller › 本地网络 中开启，然后重试。",
    "Pairing produced an empty file. Make sure you approved the pairing request, then try again.":
        "配对生成了一个空文件。请确认你已同意配对请求，然后重试。",

    // MARK: - Certificates tab

    "Revoke this certificate?": "吊销此证书？",
    "Revoke": "吊销",
    "Revoking": "正在吊销",
    "“%@” will be revoked. Apps already signed with it will stop launching on every device. This can't be undone.":
        "“%@”将被吊销。已用它签名的应用将无法在任何设备上启动。此操作无法撤销。",
    "Apps signed with this certificate:\n%@": "用该证书签名的已装 App：\n%@",
    "Refreshing": "正在刷新",
    "Signing in": "正在登录",
    "Refresh": "刷新",
    "Load certificates": "加载证书",
    "%d certificate(s)": "%d 个证书",
    "No certificates": "没有证书",
    "This Apple ID has no development certificates to revoke.":
        "此 Apple ID 没有可吊销的开发证书。",
    "Expired": "已过期",
    "Expires %@": "%@ 到期",
    "Unnamed certificate": "未命名的证书",
    "This certificate has no serial number, so it can't be revoked.":
        "此证书没有序列号，因此无法吊销。",

    // Export: the certificate SideInstaller signs with, as a .p12
    "Import to %@": "导入到 %@",
    "Exporting": "正在导出",

    // MARK: - SideStore's certificate (sidestore://certificate)

    "Use SideStore's certificate": "使用 SideStore 的证书",
    "Checking the certificate": "正在检查证书",
    "SideStore opens and sends back its certificate. SideInstaller then signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideStore 会打开并发回它的证书。之后 SideInstaller 也用它签名，这样在免费 Apple ID 上两个 App 都不必吊销对方的证书。",
    "Apple won't issue a second signing certificate for this Apple ID. If SideStore made the one it has, SideInstaller can sign with that one too, and nothing is revoked. Revoking it lets the install continue as well — but it can't be undone.":
        "Apple 不会为此 Apple ID 签发第二个签名证书。如果已有的证书是 SideStore 创建的，SideInstaller 也可以用它签名，无需吊销任何证书。吊销它同样可以让安装继续——但此操作无法撤回。",
    "If SideStore made it, tap “Use SideStore's certificate” above: SideInstaller signs with that one too, and nothing is revoked.":
        "如果它是 SideStore 创建的，请点按上方的“使用 SideStore 的证书”：SideInstaller 也会用它签名，不会吊销任何证书。",
    "SideInstaller signs with “%@” from now on. Nothing was revoked, so the apps already signed with it keep working.":
        "从现在起 SideInstaller 使用“%@”签名。没有吊销任何证书，因此已用它签名的 App 会继续正常运行。",
    "SideInstaller already signs with “%@”.": "SideInstaller 已经在使用“%@”签名。",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (SideStore may be signed in with a different one). Nothing was changed.":
        "该证书不属于此 Apple ID：它已被吊销，或属于另一个 Apple ID（SideStore 可能登录了其他 Apple ID）。未做任何更改。",
    "Couldn't use that certificate: %@": "无法使用该证书：%@",
    "SideStore isn't installed on this iPhone, so there's no certificate to get from it.":
        "这台 iPhone 上没有安装 SideStore，因此无法从中获取证书。",
    "Inside LiveContainer, SideStore can't send its certificate back to SideInstaller, and LiveContainer doesn't hold one yet. In LiveContainer's Settings, tap “Import Certificate From SideStore” (sign in to SideStore first if it has no certificate), then try again here.":
        "在 LiveContainer 中，SideStore 无法把证书发回 SideInstaller，而 LiveContainer 里也还没有证书。请在 LiveContainer 的 Settings 中轻点“Import Certificate From SideStore”（如果 SideStore 还没有证书，请先登录 SideStore），然后回到这里重试。",
    "The certificate LiveContainer holds for SideStore isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed. If SideStore has made a new one since, tap “Refresh Certificate from SideStore” in LiveContainer's Settings, then try again here.":
        "LiveContainer 为 SideStore 保存的证书不属于此 Apple ID：它已被吊销，或属于另一个 Apple ID。未做任何更改。如果 SideStore 之后生成了新证书，请在 LiveContainer 的 Settings 中轻点“Refresh Certificate from SideStore”，然后回到这里重试。",
    "SideInstaller takes SideStore's certificate from LiveContainer and signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideInstaller 会从 LiveContainer 取得 SideStore 的证书，并也用它签名，这样在免费 Apple ID 上两个 App 都不必吊销对方的证书。",
    "Sign with this certificate?": "使用此证书签名？",
    "A link sent SideInstaller a signing certificate. Only use it if you asked for one: SideInstaller will sign apps with it from now on, in place of its own. It's used only if it's one of your Apple ID's certificates.":
        "某个链接向 SideInstaller 发送了签名证书。只有在你主动请求时才使用：从现在起 SideInstaller 将用它代替自己的证书为 App 签名。只有当它是你 Apple ID 的证书时才会被使用。",
    "Use it": "使用",
    "That link was meant to carry a signing certificate, but what it holds can't be read.":
        "该链接本应包含签名证书，但其内容无法读取。",

    // MARK: - Location tab

    "Location spoofing": "位置模拟",
    "Not simulating": "未模拟",
    "Simulated": "模拟位置",
    "Pick a place": "选择地点",
    "Search for a place": "搜索地点",
    "Nothing found for “%@”.": "找不到“%@”的结果。",
    "Set location": "设置位置",
    "Setting": "正在设置",
    "Reset to real location": "恢复真实位置",
    "Location set to %@.": "位置已设为 %@。",
    "Location reset. The device is using its own again.": "位置已恢复。设备重新使用自己的位置。",
    "That isn't a valid coordinate.": "该坐标无效。",
    "Location session closed — set it up again.": "位置会话已关闭 — 请重新设置。",
    "Downloading %@ failed (HTTP %d).": "下载 %@ 失败（HTTP %d）。",
    "Couldn't build the download URL for %@.": "无法为 %@ 构建下载链接。",
    "Couldn't build the certificate link.": "无法构建证书链接。",

    // Location › saved places and GPX routes.
    "Saved places": "已存储的地点",
    "Save this place": "存储此地点",
    "Rename": "重命名",
    "Rename place": "重命名地点",
    "Updated the saved place with that name.": "已更新同名地点。",
    "This developer disk image doesn't support this iPhone — it has no build for this model. Wait for a newer disk image.": "此开发者磁盘映像不支持这台 iPhone——其中没有适配本机型的构建。请等待新版磁盘映像。",
    "Name": "名称",
    "Show on map": "在地图上显示",
    "Tap Save under the map to keep the spot under the pin. Tapping a saved place sets it straight away.":
        "轻点地图下方的“存储”即可保留图钉下的位置。轻点已存储的地点会立即设置该位置。",
    "Play a GPX route": "播放 GPX 路线",
    "Import GPX file": "导入 GPX 文件",
    "Couldn't read %@ as a GPX file.": "无法将 %@ 读取为 GPX 文件。",
    "Couldn't read %@ as a route. Import a GPX, KML or GeoJSON file, or one with a latitude and longitude on each line.":
        "无法将 %@ 读取为路线。请导入 GPX、KML 或 GeoJSON 文件，或每行包含一个纬度和经度的文件。",
    "%@ has no track, route or waypoints in it.": "%@ 中没有轨迹、路线或航点。",
    "As recorded": "按记录时间",
    "Walk": "步行",
    "Cycle": "骑行",
    "Drive": "驾车",
    "Speed": "速度",
    "Play route": "播放路线",
    "Playing route · %d%%": "正在播放路线 · %d%%",
    "Stop here": "停在此处",
    "%@ of %@": "%@ / %@",
    "Route finished. The device stays at its last point.": "路线已结束。设备停留在最后一个点。",
    "Route stopped. The device stays where it got to.": "路线已停止。设备停留在当前所到位置。",
    "Route playback stopped: %@": "路线播放已停止：%@",
    // Location › planned routes (OpenStreetMap).
    "Add stop": "添加停靠点",
    "Add as stop": "添加为停靠点",
    "Plan a route": "规划路线",
    "Travel by": "出行方式",
    "Goes along each street at its speed limit, from OpenStreetMap. A street without one mapped gets the usual limit for its kind of road.":
        "按 OpenStreetMap 中每条街道的限速行驶。未标注限速的街道采用该类道路的常见限速。",
    "Rides streets and paths a bike can take, at a cycling pace.": "沿自行车可通行的街道和小路，以骑行速度前进。",
    "Walks streets and paths at a walking pace.": "沿街道和小路，以步行速度前进。",
    "Start where the device is": "从设备所在位置出发",
    "Move the map so the pin is on a place, then tap Add stop. Add as many as you like: the route goes to each in order.":
        "移动地图，让图钉落在某个地点上，然后轻点“添加停靠点”。想加多少个都可以：路线会按顺序经过每一个。",
    "The device's location": "设备位置",
    "Stop %d": "停靠点 %d",
    "Clear stops": "清除停靠点",
    "Move up": "上移",
    "Move down": "下移",
    "Find route": "查找路线",
    "Finding route": "正在查找路线",
    "Add one more stop to plan a route.": "再添加一个停靠点即可规划路线。",
    "Routes from OpenStreetMap, © OpenStreetMap contributors":
        "路线来自 OpenStreetMap，© OpenStreetMap 贡献者",
    "Speed limits are mapped for all of it.": "全程均已标注限速。",
    "Speed limits are mapped for %d%% of it; the rest is estimated.": "%d%% 的路段已标注限速，其余为估算值。",
    "Average %@": "平均 %@",
    "Speed limit %@": "限速 %@",
    "No speed limit · going %@": "不限速 · 当前 %@",
    "No limit mapped · going %@": "未标注限速 · 当前 %@",
    "Going %@": "当前 %@",
    "No street name": "无名道路",
    "Estimated speed limit %@": "估算限速 %@",
    "No speed limit": "不限速",
    "No route found between these stops. Move them onto roads or paths, or travel another way.":
        "未找到这些停靠点之间的路线。请将它们移到道路或小路上，或换一种出行方式。",
    "A stop is too far from any road or path. Move it closer and try again.":
        "有一个停靠点离道路或小路太远。请将它移近一些后重试。",
    "Too many stops for the route server. Take some out and try again.":
        "停靠点太多，路线服务器无法处理。请删除一些后重试。",
    "That route is too long for the route server. Make it shorter, or split it up.":
        "这条路线对路线服务器来说太长了。请缩短或分段。",
    "The route server is busy. Try again in a minute.": "路线服务器繁忙。请一分钟后重试。",

    // MARK: - Entitlements tab

    "Entitlements": "权限",
    "Load apps": "加载应用",
    "%d App ID": "%d 个 App ID",
    "%d App IDs": "%d 个 App ID",
    "No App IDs": "没有 App ID",
    "This Apple ID hasn't registered any apps yet. Install something with SideInstaller first, then come back.":
        "此 Apple ID 还没有注册任何应用。请先用 SideInstaller 安装一个，然后再回来。",
    "Memory and performance": "内存与性能",
    "Other free capabilities": "其他免费能力",
    "Beta": "测试版",
    "Recommended": "推荐",
    "Select all": "全选",
    "None": "全不选",
    "Enable %d selected": "启用所选的 %d 项",
    "Asking Apple": "正在询问 Apple",
    "%d of %d enabled": "已启用 %d/%d",
    "Install the app again for these to take effect.": "重新安装应用后这些权限才会生效。",

    // MARK: - Sideloaded apps tab

    "Sideloaded apps": "侧载应用",
    "Reading the device": "正在读取设备",

    // Refresh all: signing the installed apps again.
    "iOS %@ isn't supported — SideInstaller needs iOS %@ or later.":
        "不支持 iOS %@：SideInstaller 需要 iOS %@ 或更高版本。",
    "An install is already running. Wait for it to finish, then refresh.":
        "已有安装正在进行。请等它完成后再续签。",
    "A refresh is already running. Wait for it to finish, then try again.":
        "续签正在进行，等它跑完再试。",
    "A signing is already running. Wait for it to finish, then try again.":
        "正在签名，等它跑完再试。",
    "Still reading the device. Try again in a moment.":
        "正在读取设备，稍后再试。",
    "Load failed. Showing the last loaded list.":
        "加载失败，显示的是上次的结果。",
    "Skipped: this app stopped being refreshable after the run started. Its IPA may have been deleted.":
        "已跳过：续签开始后找不到了，IPA 可能已被删除。",
    "Skipped: this app has no team on its signing profile, so it can't be refreshed.":
        "已跳过：这个 App 的签名描述文件里没有团队号，无法续签。",
    "Skipped: no saved Apple ID matches this app's team (%@). Switch to that account and refresh again.":
        "已跳过：没有已保存的 Apple ID 对应这个 App 的团队（%@）。请切换到那个账号再续签。",
    "Couldn't sign in as %@ (%@). Switch to that account and refresh again.":
        "没能以 %@ 登录（%@）。请切换到那个账号再续签。",
    "Skipped: signed in as %@, but this app's team is %@. Switch to that account and refresh again.":
        "已跳过：已登录 %@，但这个 App 的团队是 %@。请切换到那个账号再续签。",
    "Refreshing %@ as %@":
        "正在续签 %@（以 %@ 的身份）",
    "%@ will be signed again with the Apple ID that signed it and installed over the copy on this device. It keeps its data, and its seven days start over.":
        "%@ 将用当初给它签名的 Apple ID 重新签名，并覆盖安装到这台设备上的副本。数据会保留，七天从头算。",
    "%d apps will be signed again, each with the Apple ID that signed it, and installed over the copies on this device. They keep their data, and their seven days start over.":
        "%d 个应用将分别用当初给它们签名的 Apple ID 重新签名，并覆盖安装到这台设备上的副本。数据会保留，七天从头算。",
    "These apps were signed under %d Apple IDs, so each group is signed with its own Apple ID.":
        "这些应用是在 %d 个 Apple ID 下签名的，所以每组用各自的 Apple ID 签。",
    "%d app here is signed under a team that matches no saved Apple ID, so it is left out. Switch to the Apple ID that signed it and sign in once, then reload, and it will join the list. Enterprise-signed apps stay excluded.":
        "这里有 %d 个应用是在没有对应已保存 Apple ID 的团队下签名的，所以不在列表里。请切换到当初给它签名的 Apple ID 登录一次，再重新加载，它就会加入列表。企业签名的应用始终不在内。",
    "%d apps here are signed under teams that match no saved Apple ID, so they are left out. Switch to the Apple ID that signed them and sign in once, then reload, and they will join the list. Enterprise-signed apps stay excluded.":
        "这里有 %d 个应用是在没有对应已保存 Apple ID 的团队下签名的，所以不在列表里。请切换到当初给它们签名的 Apple ID 登录一次，再重新加载，它们就会加入列表。企业签名的应用始终不在内。",
    "Revoked, but the certificate list couldn't be refreshed. The list may be out of date until you reload it.":
        "已吊销，但证书列表刷新失败，重新加载前可能显示旧的。",

    "Imported, but the certificate list couldn't be refreshed. The list may be out of date until you reload it.":
        "已导入，但证书列表刷新失败，重新加载前可能显示旧的。",
    "Skipped: refresh stopped.":
        "已跳过：续签已停止。",
    "The pairing wasn't handed over in the newer format. SideStore may ask for the pairing file.":
        "配对文件没能以新格式交过去，SideStore 首次打开时可能会索要配对文件。",
    "The signing certificate wasn't handed over. SideStore may ask to resign itself on first sign-in.":
        "签名证书没交过去，SideStore 首次登录时可能要求重新签名。",
    "Cellular Install (OTA)":
        "流量安装（OTA）",
    "Pairing Install":
        "配对安装",
    "Upload these two files to R2, then install: %@ and %@. Upload via the WebDAV bridge https://r2-webdav.wozofa.workers.dev or the R2 console; .plist as text/xml, .ipa as application/octet-stream. After uploading, tap “Uploaded, Start Install”.":
        "把这两个文件传到 R2 再安装：%@ 和 %@。经 WebDAV 桥 https://r2-webdav.wozofa.workers.dev 或 R2 控制台上传；.plist 用 text/xml，.ipa 用 application/octet-stream。传完点“已上传，开始安装”。",
    "Uploaded, Start Install":
        "已上传，开始安装",
    "After installing, the first launch will say “Untrusted Enterprise Developer”: go to Settings → General → VPN & Device Management to trust the certificate, tap “Allow and Restart”, then open the app again.":
        "装完首次打开会提示“不受信任的企业级开发者”：去“设置 → 通用 → VPN 与设备管理”信任证书，点“允许并重新启动”后再打开。",
    "Cellular install couldn't open the system installer: check the R2 links, or use pairing install instead.":
        "流量安装没能拉起系统安装：请检查 R2 链接，或改用配对安装。",
    "SideStore's anisette settings weren't set. If its sign-in fails with -80046, turn off On-device Anisette and Auto Rotation and pick “SideStore (New)”.":
        "SideStore 的 anisette 设置没能写进去。如果它登录时报 -80046，请关掉本机 Anisette 与自动轮换，并选择“SideStore (New)”。",
    "Last refresh (its notification couldn't be delivered): %@":
        "上次续签（通知没发出去）：%@",
    "Getting ready": "正在准备",
    "Stopping after this app": "将在这个应用之后停止",
    "Refreshing %@": "正在续签 %@",
    "Skipped: not signed by the team you're signed in as, so a certificate-signed app is never re-signed here.":
        "已跳过：不是你登录团队签的，证书签的应用不在这里续签。",
    "Refreshed. Its seven days start again now.": "已续签。七天从现在重新开始。",
    "Nothing was refreshed.": "没有续签任何应用。",
    "Refreshed %d of %d apps.": "已续签 %d 个应用，共 %d 个。",
    "Refresh all apps?": "续签所有应用？",
    "Refresh all": "全部续签",
    "Renew this app": "续签此应用",
    "%d app can be signed again from an IPA already on this iPhone.":
        "有 %d 个应用可以用这台 iPhone 上已有的 IPA 重新签名。",
    "%d apps can be signed again from IPAs already on this iPhone.":
        "有 %d 个应用可以用这台 iPhone 上已有的 IPA 重新签名。",
    "Reload": "重新读取",
    "Waiting": "等待中",
    "In progress": "进行中",
    "Failed": "失败",
    "%d app here has no IPA in SideInstaller, so it can't be refreshed from this page. Refresh it in whatever installed it, or import its .ipa first.":
        "这里有 %d 个应用在 SideInstaller 中没有对应的 IPA，因此无法从本页续签。请在安装它的应用里续签，或先导入它的 .ipa。",
    "%d apps here have no IPA in SideInstaller, so they can't be refreshed from this page. Refresh them in whatever installed them, or import their .ipa first.":
        "这里有 %d 个应用在 SideInstaller 中没有对应的 IPA，因此无法从本页续签。请在安装它们的应用里续签，或先导入它们的 .ipa。",
    "%d app": "%d 个应用",
    "%d apps": "%d 个应用",
    "%d app needs refreshing": "%d 个应用需要续签",
    "%d apps need refreshing": "%d 个应用需要续签",
    "No sideloaded apps": "没有侧载应用",
    "Nothing on this device was installed with a provisioning profile. App Store apps don't expire, so they aren't listed here.":
        "这台设备上没有任何应用是用描述文件安装的。App Store 的应用不会过期，因此不会列在这里。",
    "No apps were read. Tap Reload to read this iPhone again; pair it and turn on Developer Mode first if nothing shows.":
        "未读到已装 App。点“重新读取”再读一次；如果一直为空，请先配对本机并开启开发者模式。",
    "No matching apps.": "没有匹配的应用。",
    "No matching profile": "没有匹配的描述文件",
    "Expires today": "今天过期",
    "Expires tomorrow": "明天过期",
    "Expires in %d days — %@": "%d 天后过期 — %@",
    "Expired %@": "已于 %@ 过期",
    "Unused profiles": "未使用的描述文件",
    "Issued to App IDs no installed app is running on.":
        "签发给了没有任何已安装应用在使用的 App ID。",
    "Older profiles": "较旧的描述文件",
    "Bundle Identifier": "Bundle 标识符",
    "App ID": "App ID",
    "Version": "版本",
    "Profile name": "描述文件名称",
    "Team": "团队",
    "Team ID": "团队 ID",
    "Issued": "签发时间",
    "Profile UUID": "描述文件 UUID",
    "Capabilities": "功能",
    "Wildcard App ID — it covers any bundle id under it, and can't carry app-specific capabilities.":
        "通配符 App ID：它涵盖其下的任意 bundle id，因此无法携带针对单个应用的功能。",
    "The device has no provisioning profile for this App ID. The app may already have stopped launching — install it again to fix that.":
        "设备上没有这个 App ID 的描述文件。该应用可能已经无法启动——重新安装一次即可解决。",

    // MARK: - Side by Side tool

    // The tool's name is left in English everywhere, as SideStore's is.
    "Side by Side": "Side by Side",
    "Pair with their iPhone": "与对方的 iPhone 配对",
    "Install on their iPhone": "安装到对方的 iPhone",
    "The iPhone that paired was this one. Pair from their iPhone's Settings instead. To install on this iPhone, use the Install tab.":
        "完成配对的是这台 iPhone。请在对方 iPhone 的“设置”中配对。要安装到这台 iPhone，请使用“安装”标签页。",
    "Enter the Apple ID to sign with, and its password.": "请输入用于签名的 Apple ID 及其密码。",
    "Wi-Fi is off. Both iPhones have to be on the same Wi-Fi network for this to work.":
        "无线局域网已关闭。两台 iPhone 必须连接同一个 Wi-Fi 网络才能使用。",
    "The release download wasn't an IPA. GitHub may be returning an error page, so try again in a minute.":
        "下载到的发行版不是 IPA 文件。GitHub 可能返回了错误页面，请过一分钟再试。",
    "Couldn't download the latest SideInstaller release: %@":
        "无法下载最新的 SideInstaller 发行版：%@",
    "No SideInstaller IPA downloaded.": "尚未下载 SideInstaller 的 IPA。",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). One has to be revoked first. Use the Certificates tool if this is the Apple ID saved in Settings › Account, or developer.apple.com signed in as it otherwise.":
        "Apple 不会为此 Apple ID 签发签名证书：它报告已经存在一个（错误 7460）。必须先吊销一个：如果这就是“设置 › 账户”中保存的 Apple ID，可用“证书”工具；否则请用该账户登录 developer.apple.com 吊销。",
    "Apple wouldn't register their iPhone with this Apple ID's developer team, so it won't issue a provisioning profile. %@":
        "Apple 未能将对方的 iPhone 注册到此 Apple ID 的开发团队，因此不会签发描述文件。%@",
    "No pair record for their iPhone.": "没有对方 iPhone 的配对记录。",
    "The link to their iPhone dropped. Start again.": "与对方 iPhone 的连接已断开，请重新开始。",
    "Set up someone else's iPhone": "为别人的 iPhone 完成设置",
    "Same Wi-Fi network": "同一个 Wi-Fi 网络",
    "Apple ID to sign with": "用于签名的 Apple ID",
    "Waiting for them to pair in Settings…":
        "等待对方在 设置 中配对…",
    "Waiting for them to enter the code…":
        "等待对方输入验证码…",
    "Pair their iPhone in Settings":
        "在 设置 中配对对方的 iPhone",
    "Their iPhone won't ask by itself. Pairing starts from its Settings.":
        "对方的 iPhone 不会自己弹出提示，配对要从它的 设置 开始。",
    "On their iPhone, open Settings › Privacy & Security › Developer Mode.":
        "在对方的 iPhone 上，打开 设置 › 隐私与安全性 › 开发者模式。",
    "Tap “Pair with %@”.":
        "轻点“与 %@ 配对”。",
    "Enter their iPhone’s passcode if it asks for it.":
        "如果系统要求，请输入对方 iPhone 的密码。",
    "Type the code that appears here into the prompt on their iPhone.":
        "把这里显示的验证码输入到对方 iPhone 上的提示框内。",
    "Type this into the prompt on their iPhone.":
        "将它输入到对方 iPhone 上的提示框内。",
    "SideInstaller is already waiting for an iPhone to pair with it, from the Install tab, the Pairing page, or an earlier attempt here. Finish that pairing, or close and reopen SideInstaller, then try again.":
        "SideInstaller 已在等待某台 iPhone 与它配对，来自“安装”标签页、“配对”页面，或这里之前的一次尝试。请先完成那次配对，或关闭后重新打开 SideInstaller，然后重试。",
    "Pairing with their iPhone didn't finish: %@":
        "与对方 iPhone 的配对未完成：%@",
    "Their iPhone at %@ refused the connection. It only accepts one while Developer Mode is on, and iOS asks to confirm Developer Mode again after every restart: on their iPhone, turn it on under Settings › Privacy & Security › Developer Mode, then try again.":
        "对方位于 %@ 的 iPhone 拒绝了连接。只有开启开发者模式时它才接受连接，而且每次重启后 iOS 都会要求再次确认：请在对方 iPhone 的 设置 › 隐私与安全性 › 开发者模式 中打开它，然后重试。",
    "Couldn't reach their iPhone at %@. Check that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "无法连接到位于 %@ 的对方 iPhone。请确认两台 iPhone 连接的是同一个 Wi-Fi 网络，并确认已在这台 iPhone 的 设置 中为 SideInstaller 打开本地网络。访客网络和公共网络通常会阻止设备之间互相连接。",
    "%d%% downloaded": "已下载 %d%%",
    "%@ downloaded": "已下载 %@",
    "%d%% uploaded": "已上传 %d%%",
    "Start the install": "开始安装",
    "Clear their details": "清除对方的信息",
    "This iPhone is still paired with theirs. Clearing forgets it.":
        "这台 iPhone 仍与对方的 iPhone 配对。清除后会忘记这次配对。",
    "On their iPhone: Settings › General › VPN & Device Management.":
        "在对方的 iPhone 上：设置 › 通用 › VPN 与设备管理。",
    "Tap the Apple ID under “Developer App”, then tap Trust.":
        "在“开发者 App”下轻点该 Apple ID，然后轻点“信任”。",

    // MARK: - Side by Side, step by step

    "Needs LocalDevVPN on their iPhone": "对方的 iPhone 需要 LocalDevVPN",
    "Couldn't download %@: %@": "无法下载 %@：%@",
    "Couldn't find %@ in Downloads. Download it again first.": "在“下载”里找不到 %@。请先重新下载它。",
    "The IPA for %@ in Downloads is a different clone. Its bundle ID doesn't match this history entry. Download this clone's IPA first.": "“下载”里 %@ 的 IPA 是另一个分身，它的 Bundle ID 与这条历史记录不符。请先下载这个分身的 IPA。",
    "Their iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. They need to delete one, then you can try again.":
        "对方的 iPhone 上已有三个用免费 Apple ID 签名的 App（已过期的也算），这是 iOS 允许的上限。请对方先删除一个，然后再试。",
    "%@ is on their iPhone, but its pairing file couldn't be added (%@). Run Side by Side again, or import a pairing file in %@.":
        "%@ 已在对方的 iPhone 上，但无法放入它的配对文件（%@）。请再运行一次 Side by Side，或在 %@ 中导入配对文件。",
    "Get started": "开始",
    "What should go on their iPhone?": "要在对方的 iPhone 上安装什么？",
    "Pick one. You can come back for another one later.": "选择一个。之后可以回来再装另一个。",
    "Which Apple ID signs it?": "用哪个 Apple ID 签名？",
    "The app is signed with it, and needs it again every 7 days to keep opening. Use the iPhone owner's.":
        "App 会用这个 Apple ID 签名，并且每 7 天需要再次用它才能继续打开。请使用 iPhone 机主的 Apple ID。",
    "Their Apple ID": "对方的 Apple ID",
    "Recommended: they keep their apps signed with it.": "推荐：对方可以用它让自己的 App 保持签名。",
    "My Apple ID": "我的 Apple ID",
    "Only if you'll keep their apps signed yourself: they won't have this Apple ID's password.":
        "仅当你会亲自为对方的 App 续签时才选：对方不会有这个 Apple ID 的密码。",
    "Used for this install only, and never saved.": "只用于这次安装，绝不保存。",
    "Apple may send a code to their devices, so keep their iPhone close.":
        "Apple 可能会向对方的设备发送验证码，请把对方的 iPhone 放在身边。",
    "Get their iPhone ready": "准备好对方的 iPhone",
    "Do this on their iPhone, then start.": "在对方的 iPhone 上完成以下步骤，然后开始。",
    "Connect their iPhone to the same Wi-Fi network as this one.":
        "将对方的 iPhone 连接到与这台 iPhone 相同的 Wi-Fi 网络。",
    "Turn on Developer Mode under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "在 设置 › 隐私与安全性 › 开发者模式 中打开开发者模式，并在重启后确认。",
    "Unlock their iPhone and keep it next to this one.": "解锁对方的 iPhone，并放在这台 iPhone 旁边。",
    "Installing %@ on their iPhone": "正在将 %@ 安装到对方的 iPhone",
    "Waiting for their iPhone…": "正在等待对方的 iPhone…",
    "Looking for their iPhone…": "正在查找对方的 iPhone…",
    "Handing over the pairing file…": "正在交付配对文件…",
    "Change details": "更改信息",
    "%@ is on their iPhone": "%@ 已安装到对方的 iPhone",
    "Finish on their iPhone": "在对方的 iPhone 上完成",
    "This iPhone no longer keeps a pairing with theirs.": "这台 iPhone 不再保留与对方 iPhone 的配对。",
    "Install another app": "安装另一个 App",
    "Get LocalDevVPN from the App Store and connect it: SideStore works through it.":
        "从 App Store 获取 LocalDevVPN 并连接：SideStore 要通过它工作。",
    "Open SideStore and sign in with the same Apple ID. Its pairing file is already in place.":
        "打开 SideStore，用同一个 Apple ID 登录。它的配对文件已经放好了。",
    "Open LiveContainer, go to its Settings tab, and tap “Import Certificate From SideStore”.":
        "打开 LiveContainer，进入它的 Settings 标签页，轻点“Import Certificate From SideStore”。",

    // MARK: - Settings

    "Settings": "设置",
    "Done": "完成",
    "Language": "语言",
    "App language": "应用语言",
    "Sounds": "声音",
    "Sound effects": "音效",
    "Auto": "自动",
    // The Tunnel section: starting LocalDevVPN from here.
    "Tunnel": "隧道",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic — the device just isn't listening on its pairing port. That port only opens while Developer Mode is on, and iOS asks for it again after every restart: turn it on under Settings › Privacy & Security › Developer Mode, then try again. If it's already on, pair this iPhone again under “Pairing file”.":
        "%@:%d 上有东西拒绝了连接，说明隧道是通的，只是设备没有在它的配对端口上监听。该端口只有在开启开发者模式时才会打开，而且每次重启后 iOS 都会再次要求确认：请在 设置 › 隐私与安全性 › 开发者模式 中打开它，然后重试。如果已经打开，请在“配对文件”中重新配对这台 iPhone。",
    "Couldn't reach the device at %@:%d at all. The loopback VPN is most likely off, or Device IP isn't the address it carries: in LocalDevVPN that's the one under Settings › Device IP (10.7.0.1 by default), not the “Connected to” address on its main screen. First check that the phone and the computer are on the same Wi-Fi (the local tunnel needs a local network).":
        "完全连不上 %@:%d 上的设备。回环 VPN 很可能没开，或者设备 IP 不是它承载的地址：在 LocalDevVPN 里，那是“设置 › Device IP”里的地址（默认 10.7.0.1），而不是主界面上“Connected to”后面的地址。先确认手机和电脑在同一 WiFi（本地隧道要局域网）。",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port: Developer Mode is off. Turn it on under Settings › Privacy & Security › Developer Mode (the iPhone restarts), then try again.":
        "%@:%d 上有东西拒绝了连接，说明隧道是通的，但这台 iPhone 没有在配对端口上监听：开发者模式已关闭。请在 设置 › 隐私与安全性 › 开发者模式 中打开它（iPhone 会重启），然后重试。",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port, although Developer Mode is on. Pair this iPhone again under “Pairing file”, then try again. If it still fails, restart the iPhone.":
        "%@:%d 上有东西拒绝了连接，说明隧道是通的，但尽管开发者模式已打开，这台 iPhone 仍没有在配对端口上监听。请在“配对文件”中重新配对这台 iPhone，然后重试。如果仍然失败，请重启 iPhone。",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. Check that LocalDevVPN is the VPN that's on and that Developer Mode is on (Settings › Privacy & Security › Developer Mode), then try again. If it still fails, restart the iPhone.":
        "%@:%d 上有东西接受了连接，但没有像这台 iPhone 的配对端口那样应答，其他端口也没有。请确认当前打开的 VPN 是 LocalDevVPN，并且开发者模式已打开（设置 › 隐私与安全性 › 开发者模式），然后重试。如果仍然失败，请重启 iPhone。",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Turn on Airplane Mode, keep LocalDevVPN connected, then try again.":
        "这台 iPhone 正在使用蜂窝数据，此时 iOS 会关闭它的配对端口，所以 %@:%d 拒绝了连接。请打开飞行模式，保持 LocalDevVPN 连接，然后重试。",
    "Start LocalDevVPN when needed": "需要时打开 LocalDevVPN",
    "Start LocalDevVPN now": "立即启动 LocalDevVPN",
    "LocalDevVPN isn't installed. Get it from the App Store, and this can start it for you.":
        "未安装 LocalDevVPN。请从 App Store 获取，SideInstaller 就能为你启动它。",

    "imported": "已导入",
    "Downloaded %@": "下载于 %@",
    "Added %@": "添加于 %@",
    "Delete": "删除",
    "Couldn't delete %@: %@": "无法删除 %@：%@",
    "Server": "服务器",
    "Custom…": "自定义…",
    "Server URL": "服务器 URL",
    "Anisette Server": "Anisette 服务器",
    "Starts with %@": "从 %@ 开始",
    "Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let SideInstaller try the others when one fails.":
        "只尝试了在“设置 › Anisette 服务器”中选择的服务器。在那里选择“自动”，SideInstaller 就会在一个服务器失败时尝试其他服务器。",
    "Device IP": "设备 IP",
    "Advanced": "高级",
    "Clear": "清除",
    "Clear install history?": "清空安装历史？",
    "Activity Log (%d)": "活动日志（%d）",
    "没有匹配的日志。": "没有匹配的日志。",
    "Verbose logging": "详细日志",
    "Adds the messages exchanged with iOS to the log, for tracking down a connection problem. Leave it off otherwise, as they quickly fill the log.":
        "将与 iOS 往来的消息写入日志，用于排查连接问题。其他时候请保持关闭，因为这些消息很快就会占满日志。",

    // Settings › Developer Mode: AMFI requests over the device link.
    "Developer Mode": "开发者模式",
    "Developer disk image": "开发者磁盘映像",
    "Downloaded": "已下载",
    "Not downloaded": "未下载",
    "Re-download": "重新下载",
    "Show Developer Mode in Settings": "在设置中显示开发者模式",
    "Turn on Developer Mode": "打开开发者模式",
    "Asking this iPhone…": "正在询问这台 iPhone…",
    "Turn on Developer Mode?": "要打开开发者模式吗？",
    "Turn On and Restart": "打开并重新启动",
    "This iPhone restarts right away. Once you unlock it, tap Turn On in the alert that appears. iOS allows this only while the iPhone has no passcode.":
        "这台 iPhone 会立即重新启动。解锁后，在弹出的提示中点按“打开”。只有在 iPhone 未设置密码时，iOS 才允许这样做。",
    "Developer Mode is already on.": "开发者模式已经打开。",
    "Developer Mode now shows under Settings › Privacy & Security, near the bottom. Turn it on there, and iOS restarts to finish.":
        "开发者模式现在显示在 设置 › 隐私与安全性 的底部附近。在那里打开它，iOS 会重新启动以完成设置。",
    "Developer Mode is set to turn on, and this iPhone restarts now. Once you unlock it, tap Turn On.":
        "开发者模式即将打开，这台 iPhone 现在会重新启动。解锁后，点按“打开”。",
    "An install is already running. Wait for it to finish, then try again.": "已有安装正在进行。请等它完成后再试一次。",
    "An import is already running. Wait for it to finish, then try again.": "已有导入正在进行。请等它完成后再试一次。",
    "iOS turns Developer Mode on from here only while this iPhone has no passcode. Tap “Show Developer Mode in Settings” and turn it on there instead.":
        "只有在这台 iPhone 未设置密码时，iOS 才能从这里打开开发者模式。请点按“在设置中显示开发者模式”，然后在设置里打开它。",
    "This iPhone didn't take the Developer Mode request: %@": "这台 iPhone 没有接受开发者模式请求：%@",

    // MARK: - Release channels & downloads

    "Stable": "稳定版",
    "Nightly": "Nightly",

    // Version picker (Advanced)

    "%@ version": "%@ 版本",
    "Latest": "最新",
    "Latest (%@)": "最新（%@）",
    "Couldn't load the other versions: %@": "无法加载其他版本：%@",
    "Try again": "重试",
    // 0.9.185: P0-2 error popup, P0-4 quota row, P0-5 capabilities ok, P0-6 log errors.
    "查看日志": "查看日志",
    "免费名额：已装 %d/3": "免费名额：已装 %d/3",
    "App ID：已用 %d/%d": "App ID：已用 %d/%d",
    "免费证书都支持": "免费证书都支持",
    "错误 (%d)": "错误 (%d)",
    "Retry failed items": "重试失败项",
    // 0.9.186: P1-1 preflight checklist + P1-2 account/team picker, P1-3 cert groups, P1-4 refresh next step, P1-5 background 2FA notice.
    "安装前检查": "安装前检查",
    "去设置": "去设置",
    "去连 LocalDevVPN": "去连 LocalDevVPN",
    "签名账号": "签名账号",
    "换团队": "换团队",
    "首次登录时选择": "首次登录时选择",
    "当前签名账号": "当前签名账号",
    "点一下切换签名账号": "点一下切换签名账号",
    "续签需要验证码": "续签需要验证码",
    "自动续签需要输入 Apple ID 验证码。打开 SideInstaller 输入验证码，续签会继续。": "自动续签需要输入 Apple ID 验证码。打开 SideInstaller 输入验证码，续签会继续。",
    "重新登录": "重新登录",
    "去证书页看": "去证书页看",

    "couldn't find the IPA in the %@ %@ release":
        "在 %@ 渠道的 %@ 发行版中找不到 IPA 文件",
    "%@ has no %@ release right now": "%@ 目前没有任何 %@ 发行版",
    "bad asset URL": "下载资源的 URL 无效",
    "GitHub is rate-limiting this network — it isn't blocked, and the limit clears itself. Try again %@.":
        "GitHub 正在限制此网络的请求频率 —— 它没有被屏蔽，限制会自动解除。请在%@重试。",
    "GitHub isn't serving %@ right now — the repository has been taken down, moved or made private, so there's nothing to download. Nothing is wrong with this iPhone or its network.":
        "GitHub 目前无法提供 %@ —— 该代码仓库已被下架、迁移或设为私有，因此没有可下载的内容。这台 iPhone 及其网络没有任何问题。",
    "couldn't reach GitHub: %@": "无法连接到 GitHub：%@",
    "GitHub's answer wasn't release information (%@) — something on this network may have replaced it.":
        "GitHub 的响应不是发行版信息（%@）—— 此网络上的某个环节可能替换了它。",
    "what downloaded as %@ isn't an IPA — something on this network returned a page instead, or the transfer stopped partway.":
        "以 %@ 为名下载到的文件不是 IPA —— 此网络上的某个环节可能返回了一个网页，或者传输中断了。",
    "that link answered HTTP %d — it isn't a direct download, or it needs a sign-in.":
        "该链接返回 HTTP %d — 它不是直接下载链接，或者需要登录。",
    "GitHub has no build of %@'s %@ branch to download right now.":
        "GitHub 目前没有 %1$@ 的 %2$@ 分支构建版本可供下载。",
    "couldn't download %@ through nightly.link, which passes on GitHub's builds: %@":
        "无法通过 nightly.link（转交 GitHub 构建版本的服务）下载 %@：%@",
    "the %@ build that arrived isn't the file GitHub recorded, so it isn't installed. Try again later.":
        "收到的 %@ 构建版本不是 GitHub 记录的文件，因此不会安装。请稍后重试。",

    // MARK: - Engine failures

    "Two-factor verification was cancelled.": "双重认证验证已取消。",
    "Incorrect Apple ID or password. Check your Apple Account email and password, then try again.":
        "Apple ID 或密码不正确。请检查你的 Apple 账户电子邮件和密码，然后重试。",
    "Apple ID sign-in failed on %@. Error: %@":
        "在 %@ 上登录 Apple ID 失败。错误：%@",
    "Apple ID sign-in failed on %@. Error via %@: %@":
        "在 %@ 上登录 Apple ID 失败。经由 %@ 的错误：%@",
    "Apple's sign-in server refused the request (HTTP 503). It isn't your password or the anisette server, so trying more servers won't help. Try again later, or update SideInstaller.":
        "Apple 登录服务器拒绝了请求（HTTP 503）。这不是你的密码或 anisette 服务器的问题，换用其他服务器也无济于事。请稍后重试，或更新 SideInstaller。",
    "“%@” makes its anisette data with Apple's Android library, and Apple now refuses to finish signing in through those servers (error -80046), after your password and code. In Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "“%@”使用 Apple 的 Android 库生成 anisette 数据，而 Apple 现在会在你输入密码和验证码之后，拒绝完成通过这类服务器的登录（错误 -80046）。请在“设置 › Anisette 服务器”中选择“自动”，或选择 Mac 服务器，例如“SideStore (New)”。",
    "Apple refused to finish signing in (error -80046), even through a Mac anisette server, the kind it still accepted. Try again later, or check for a SideInstaller update.":
        "Apple 拒绝完成登录（错误 -80046），即使通过的是它此前仍接受的 Mac anisette 服务器。请稍后重试，或检查 SideInstaller 是否有更新。",
    "Apple refused to finish signing in through “%@” (error -80046). It now only accepts sign-ins through anisette servers on its macOS library: in Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "Apple 拒绝完成通过“%@”的登录（错误 -80046）。它现在只接受通过使用其 macOS 库的 anisette 服务器登录：请在“设置 › Anisette 服务器”中选择“自动”，或选择 Mac 服务器，例如“SideStore (New)”。",
    "Apple won't send a code by text or call to this sign-in, so it was sent to your Apple devices.":
        "Apple 不会为此次登录通过短信或电话发送验证码，因此已将验证码发送到你的 Apple 设备。",
    "Apple didn't confirm sending a code to your Apple devices. If one arrived, enter it; if not, try another way.":
        "Apple 未确认已向你的 Apple 设备发送验证码。如果收到了，请输入；如果没有，请换一种方式。",
    "SideInstaller can't reach Apple's sign-in server (gsa.apple.com), though this iPhone has an internet connection. Something is blocking it: a firewall, a DNS filter or ad blocker, Screen Time content restrictions, or another VPN app. Turn it off or try another network, then try again.":
        "SideInstaller 无法连接 Apple 登录服务器（gsa.apple.com），但这台 iPhone 已连接互联网。有东西在拦截它：防火墙、DNS 过滤或广告拦截工具、屏幕使用时间的内容限制，或其他 VPN App。请将其关闭或换一个网络，然后重试。",
    "SideInstaller can't reach Apple: Cellular Data is turned off for it. Turn SideInstaller on in Settings › Cellular, or join a Wi-Fi network with internet access, then try again.":
        "SideInstaller 无法连接 Apple：它的蜂窝数据已被关闭。请在 设置 › 蜂窝网络 中打开 SideInstaller，或连接可以上网的无线局域网，然后重试。",
    "SideInstaller can't reach Apple: iOS isn't letting it use Wi-Fi. In Settings › Apps › SideInstaller › Wireless Data, choose WLAN & Cellular Data, then try again.":
        "SideInstaller 无法连接 Apple：iOS 不允许它使用无线局域网。请在 设置 › App › SideInstaller › 无线数据 中选择“无线局域网与蜂窝网络”，然后重试。",
    "SideInstaller can't reach Apple: a VPN set to carry all traffic is disconnected, so iOS is holding traffic back. Reconnect it, or turn off its kill switch or Connect On Demand, then try again.":
        "SideInstaller 无法连接 Apple：一个设为承载所有流量的 VPN 已断开，因此 iOS 暂停了网络流量。请重新连接它，或关闭它的断网保护（kill switch）或按需连接，然后重试。",
    "SideInstaller can't reach Apple: this iPhone has no internet connection. Connect to Wi-Fi or turn on cellular data, then try again.":
        "SideInstaller 无法连接 Apple：这台 iPhone 没有连接互联网。请连接无线局域网或打开蜂窝数据，然后重试。",
    "Apple is temporarily limiting sign-ins for this Apple ID or network (HTTP 429). Trying other servers won't help, and every attempt can extend the wait, so leave it a while before signing in again.":
        "Apple 正在暂时限制此 Apple ID 或此网络的登录（HTTP 429）。换用其他服务器无济于事，每次尝试还可能延长等待时间，请过一段时间再登录。",
    "If you're sure the password is right, Apple may be limiting sign-in attempts: wait a while before trying again.":
        "如果你确定密码正确，可能是 Apple 正在限制登录尝试：请过一段时间再试。",
    "Apple has locked this Apple Account for security reasons (error -20209), so every sign-in fails until it's unlocked. Reset its password at iforgot.apple.com, then sign in again with the new password.":
        "出于安全原因，Apple 已锁定此 Apple 账户（错误 -20209），在解锁之前每次登录都会失败。请在 iforgot.apple.com 重设其密码，然后用新密码重新登录。",
    "the anisette server": "anisette 服务器",
    "all %d anisette servers": "全部 %d 个 anisette 服务器",
    "%d anisette servers (%d skipped)": "%d 个 anisette 服务器（跳过 %d 个）",
    "Not signed in.": "尚未登录。",
    "No SideStore IPA downloaded.": "尚未下载 SideStore 的 IPA。",
    "Signing failed: %@": "签名失败：%@",
    "No signed bundle to install.": "没有可安装的已签名程序包。",
    "Device link dropped — reconnect.":
        "与设备的连接已断开 —— 请重新连接。",
    "Pairing didn't finish — no pairing file yet.":
        "配对未完成 —— 还没有配对文件。",
    "Pairing file missing — pairing must run first.":
        "缺少配对文件 —— 必须先进行配对。",
    "Pairing file missing — generate it first.":
        "缺少配对文件 —— 请先生成。",
    "No pairing file yet — tap “Generate pairing file” first.":
        "还没有配对文件 —— 请先轻点“生成配对文件”。",
    "%@ isn't installed yet — install must run first.":
        "%@ 尚未安装 —— 必须先进行安装。",
    "%@ isn't a valid IPA — the download it came from probably returned an error page, or the copy stopped partway. Replace it and tap Install again.":
        "%@ 不是有效的 IPA —— 多半是下载时返回了一个错误页面，或者复制中途中断。请替换它，然后再次轻点“安装”。",
    "%@ isn't an IPA. Pick the .ipa file itself — if it looks right, the download may have saved an error page instead, or stopped partway.":
        "%@ 不是 IPA。请选择 .ipa 文件本身；如果看起来没错，可能是下载时保存的是错误页面，或者中途中断了。",
    "No IPA imported yet. Tap “Import .ipa” and pick one.":
        "还没有导入任何 IPA。请轻点“导入 .ipa”并选择一个文件。",
    "No IPA on this iPhone":
        "这台 iPhone 上没有对应的 IPA",
    "Couldn't import %@: %@": "无法导入 %@：%@",
    "That isn't a link SideInstaller can download. Paste the whole https:// address the .ipa downloads from.":
        "SideInstaller 无法下载该链接。请粘贴 .ipa 的完整 https:// 下载地址。",
    "That link didn't return an IPA. It has to download the file itself — a page that only links to the .ipa, or one that asks you to sign in first, arrives here as a web page.":
        "该链接返回的不是 IPA。它必须直接下载文件——只是指向 .ipa 的网页，或先要求登录的网页，到这里都只是一个网页。",
    "Couldn't download that link: %@": "无法下载该链接：%@",
    "there's nothing to download for a custom IPA — import one first":
        "自定义 IPA 没有可下载的内容 —— 请先导入一个文件",
    "your app": "你的应用",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists, or that a request for one is still pending (error 7460). SideInstaller couldn't reuse the certificate that's already there, so it stopped instead of replacing it. See the steps above.":
        "Apple 不会为此 Apple ID 签发签名证书：它报告已经存在一个证书，或者仍有一个申请在处理中（错误 7460）。SideInstaller 无法复用已有的证书，因此停止了操作，而不是替换它。请参见上面的步骤。",
    " (UDID %@)": " (UDID %@)",
    "Couldn't register this iPhone%@ with your Apple ID's developer team, so Apple won't issue a provisioning profile. %@ — see the steps above.":
        "无法将此 iPhone%@ 注册到你 Apple ID 的开发者团队，因此 Apple 不会签发描述文件。%@ —— 请参见上面的步骤。",
    "Connect to Wi-Fi": "连接 Wi-Fi",
    "Open Settings › Wi-Fi and join a network.": "打开 设置 › Wi-Fi 并加入一个网络。",
    "Then come back here — this continues automatically.": "然后回到这里 —— 接下来会自动继续。",
    "Tap Connect so the toggle turns on.": "轻点 Connect，让开关打开。",
    "Get LocalDevVPN": "获取 LocalDevVPN",
    "Import an .ipa first": "请先导入一个 .ipa",
    "Tap “Import .ipa” above and pick the file — it can live anywhere the Files app can reach, including iCloud Drive or a USB drive.":
        "轻点上方的“导入 .ipa”并选择文件 —— 文件可以放在“文件”App 能访问的任何位置，包括 iCloud 云盘或 U 盘。",
    "Or paste a direct download link under that button, and SideInstaller fetches the .ipa itself.":
        "或者在该按钮下方粘贴直接下载链接，SideInstaller 会自己把 .ipa 取回来。",
    "Or open the Files app, press and hold the .ipa, tap Share, and pick SideInstaller — that hands the file over without the picker.":
        "或者打开“文件”App，长按该 .ipa，点按“共享”并选择 SideInstaller——这样文件不经过选择器就能交过来。",
    "Or copy it into Files › On My iPhone › SideInstaller, where SideInstaller also finds it.":
        "也可以把它复制到 文件 › 我的 iPhone › SideInstaller，SideInstaller 同样能找到。",
    "This is the way in where GitHub is blocked: fetch the IPA on any device, bring it over, and install it here.":
        "在 GitHub 被封锁的地区，这就是可行的办法：在任何设备上取得 IPA，带过来，然后在这里安装。",
    "Bring the .ipa yourself": "自行提供 .ipa",
    "%@ can't be downloaded while its GitHub repository is offline. The other apps still install as usual.":
        "%@ 的 GitHub 代码仓库下线期间无法下载。其他 App 仍可照常安装。",
    "To install it anyway, get its .ipa from somewhere you trust, name it %@, and copy it into Files › On My iPhone › SideInstaller.":
        "如果仍想安装，请从你信任的来源取得它的 .ipa，命名为 %@，然后复制到 文件 › 我的 iPhone › SideInstaller。",
    "Then tap Install again — SideInstaller uses your file instead of downloading one.":
        "然后再次轻点“安装”—— SideInstaller 会使用你的文件，而不再下载。",
    "If you reach GitHub through a VPN or proxy app, turn off LocalDevVPN and turn that one on: iOS runs only one VPN at a time.":
        "如果你需要通过 VPN 或代理 App 才能访问 GitHub，请关闭 LocalDevVPN，再打开那个 App：iOS 一次只能运行一个 VPN。",
    "Tap “Get the .ipa” below and save the file, or download it on another device and bring it over.":
        "轻点下方的“获取 .ipa”并保存文件，或者在另一台设备上下载后再传到这台 iPhone。",
    "Back in SideInstaller, pick Custom .ipa under Install, tap “Import .ipa” and choose the file. SideInstaller recognizes %@ and sets it up just like its own download.":
        "回到 SideInstaller，在“安装”下选择“自定义 .ipa”，轻点“导入 .ipa”并选取该文件。SideInstaller 会识别出 %@，并像它自己下载的版本一样完成设置。",
    "Turn LocalDevVPN back on, then tap Install.": "重新打开 LocalDevVPN，然后轻点“安装”。",
    "Get the .ipa": "获取 .ipa",
    "Pair this iPhone in Settings": "在 设置 中配对此 iPhone",
    "Open the Settings app, then go to Privacy & Security › Developer Mode.":
        "打开 设置 应用，然后进入 隐私与安全性 › 开发者模式。",
    "Tap “Pair with SideInstaller”.": "轻点“与 SideInstaller 配对”。",
    "Enter your iPhone’s passcode if it asks for it.": "如果系统要求，请输入你的 iPhone 密码。",
    "Come back to SideInstaller, read the code it shows you, then type that same code into the prompt in Settings.":
        "回到 SideInstaller，查看它显示给你的验证码，然后把相同的验证码输入到 设置 中的提示框内。",
    "Type the code that appears at the top of the screen into the prompt in Settings. If none appears, come back to SideInstaller to read it.":
        "将屏幕顶部显示的验证码输入到 设置 中的提示框内。如果没有显示，请回到 SideInstaller 查看。",
    "Allow notifications when SideInstaller asks: that's how the pairing code reaches you in Settings.":
        "当 SideInstaller 询问时，请允许通知：配对码会通过通知显示在 设置 中。",

    // The pairing Live Activity
    "Privacy & Security › Developer Mode › Pair with SideInstaller":
        "隐私与安全性 › 开发者模式 › 与 SideInstaller 配对",
    "Paired": "已配对",
    "Tap to return to SideInstaller.": "轻点以返回 SideInstaller。",

    // The install's progress outside the app
    "Installing %@": "正在安装 %@",
    "Paused": "已暂停",
    "Ignore this version": "忽略此版本",
    "已忽略的更新": "已忽略的更新",
    "没有已忽略的更新。": "没有已忽略的更新。",
    "所有已忽略的版本都将重新提示更新。": "所有已忽略的版本都将重新提示更新。",
    "Pause": "暂停",
    "Pause all": "全部暂停",
    "Resume": "继续",
    "Resume all": "全部继续",
    "Open": "打开",
    "Open SideInstaller to finish the install.":
        "打开 SideInstaller 以完成安装。",
    "Check the App IDs it needs, then tap Install.":
        "查看所需的 App ID，然后轻点“安装”。",
    "Tap Trust": "轻点“信任”",
    "Unlock this iPhone and tap Trust when it asks.":
        "解锁此 iPhone，并在询问时轻点“信任”。",

    "A signing certificate already exists": "已存在签名证书",
    "Apple returned error 7460: this Apple ID already has an iOS development certificate, or a request for one is still pending.":
        "Apple 返回错误 7460：此 Apple ID 已有一个 iOS 开发证书，或者有一个申请仍在处理中。",
    "SideInstaller couldn't reuse it. That happens when the certificate was issued somewhere else — AltStore, SideStore, Sideloadly or Xcode on another device — so the private key it needs isn't on this iPhone.":
        "SideInstaller 无法复用它。当证书是在别处签发时就会这样——另一台设备上的 AltStore、SideStore、Sideloadly 或 Xcode——所需的私钥并不在这台 iPhone 上。",
    "Use “Revoke and retry” above, or open Certificates in the Tools tab, tap “Load certificates”, and revoke it there.":
        "使用上方的“吊销并重试”，或在“工具”标签页中打开“证书”，点按“加载证书”，在那里吊销它。",
    "Revoking is permanent: every app already signed with that certificate stops launching, on every device.":
        "吊销不可撤回：所有已用该证书签名的 App 都将无法启动，在所有设备上都是如此。",
    "Alternatively, sign in with a different (or spare) Apple ID above, then tap Install again.":
        "或者，在上面用另一个（或备用的）Apple ID 登录，然后再次轻点“安装”。",

    // MARK: - Guide cards

    // Guide: reset a locked Apple Account

    "Reset your Apple Account password": "重设你的 Apple 账户密码",
    "Apple has locked this Apple Account for security reasons, often after too many sign-in attempts. Every sign-in fails until it's unlocked, so tapping Install again won't help yet.":
        "出于安全原因，Apple 已锁定此 Apple 账户，通常是因为登录尝试次数过多。在解锁之前每次登录都会失败，所以现在再次轻点“安装”也没有用。",
    "Open iForgot, enter this Apple Account's email, and follow Apple's steps to unlock it and reset its password.":
        "打开 iForgot，输入此 Apple 账户的电子邮件，然后按照 Apple 的步骤解锁并重设密码。",
    "Back in SideInstaller, open Settings › Account, swipe left on this Apple ID, tap Edit, and enter the new password.":
        "回到 SideInstaller，打开“设置 › 账户”，在此 Apple ID 上向左轻扫，轻点“编辑”，然后输入新密码。",
    "Then tap Install again.": "然后再次轻点“安装”。",
    "Open iForgot": "打开 iForgot",
    "Apple won't let this Apple Account use developer services because of its owner's age (error 1102). Sign in with an adult's Apple Account instead.":
        "由于账户持有人的年龄，Apple 不允许此 Apple 账户使用开发者服务（错误 1102）。请改用成年人的 Apple 账户登录。",
    "This Apple ID has no App IDs left (error 9120). A free Apple ID can register 10 a week, and each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "此 Apple ID 已没有可用的 App ID（错误 9120）。免费 Apple ID 每周可注册 10 个，每个会占用 7 天，所以请等一些过期，或用另一个 Apple ID 登录。",
    "This iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. Delete one of them, then try again.":
        "此 iPhone 上已有三个用免费 Apple ID 签名的 App，这是 iOS 允许的上限，已过期的也算在内。删除其中一个后再试一次。",
    "This Apple Account can't sign apps": "此 Apple 账户无法签名 App",
    "Apple only lets adults use the developer services SideInstaller signs apps with, and it reports that this Apple Account belongs to someone younger (error 1102).":
        "Apple 只允许成年人使用 SideInstaller 用来签名 App 的开发者服务，而它显示此 Apple 账户属于未成年人（错误 1102）。",
    "Sign in with an adult's Apple Account instead: open Settings › Account and add it there.":
        "请改用成年人的 Apple 账户登录：打开“设置 › 账户”并在那里添加。",
    "Apple won't let this Apple Account use developer services until its email address is verified (error 2160). Verify it at account.apple.com, then try again.":
        "在电子邮件地址通过验证之前，Apple 不允许此 Apple 账户使用开发者服务（错误 2160）。请在 account.apple.com 验证后再试。",
    "Verify your Apple Account's email":
        "验证你的 Apple 账户电子邮件",
    "Apple won't let this Apple Account sign apps until its email address is verified (error 2160). Signing in again or through another anisette server won't change that.":
        "在电子邮件地址通过验证之前，Apple 不允许此 Apple 账户签名 App（错误 2160）。重新登录或换用其他 anisette 服务器都无法改变这一点。",
    "Sign in at account.apple.com with this Apple Account and verify its email address when Apple asks. Apple sends the code or link to that address, so check its spam folder too.":
        "用此 Apple 账户登录 account.apple.com，并在 Apple 提示时验证电子邮件地址。Apple 会把验证码或链接发送到该地址，也请检查垃圾邮件文件夹。",
    "Open Apple Account":
        "打开 Apple 账户",
    "No App IDs left this week": "本周已没有可用的 App ID",
    "They can't be deleted sooner. Wait until some expire, then tap Install again.":
        "它们无法提前删除。等一些过期后，再次轻点“安装”。",
    "Or sign in with a different (or spare) Apple ID in Settings › Account, then tap Install again.":
        "或者在“设置 › 账户”中用另一个（或备用的）Apple ID 登录，然后再次轻点“安装”。",
    "Three sideloaded apps already": "已有三个侧载应用",
    "iOS allows three apps signed with a free Apple ID on an iPhone at a time, and it refused a fourth.":
        "iOS 只允许一台 iPhone 同时安装三个用免费 Apple ID 签名的 App，因此拒绝了第四个。",
    "Expired apps count too. Delete one you no longer need from the Home Screen.":
        "已过期的 App 也算在内。从主屏幕删除一个不再需要的 App。",

    // Guide: import a pairing file

    "Import a pairing file": "导入配对文件",
    "iOS %@ is the first version an iPhone can pair with itself on. On this one the pairing file has to be made on a computer.":
        "iOS %@ 是 iPhone 能与自身配对的第一个版本。在本机上，配对文件必须在电脑上生成。",
    "On a Mac, Windows PC or Linux box, plug this iPhone in, trust the computer, and run jitterbugpair (or “pymobiledevice3 lockdown pair”).":
        "在 Mac、Windows 电脑或 Linux 上插上本机，选择信任该电脑，然后运行 jitterbugpair（或“pymobiledevice3 lockdown pair”）。",
    "Send the file it writes — a .mobiledevicepairing or .plist — to this iPhone, by AirDrop, iCloud Drive or a cable.":
        "通过隔空投送、iCloud 云盘或数据线，把生成的文件（.mobiledevicepairing 或 .plist）传到本机。",
    "Come back here, tap “Import pairing file”, and pick it. Everything after that works as it does on iOS %@.":
        "回到这里，点按“导入配对文件”并选中它。之后的步骤与 iOS %@ 上完全一致。",
    "Get jitterbugpair": "获取 jitterbugpair",

    // MARK: - Revoke-and-retry (Apple error 7460)

    "Click “Save to file…” and send the file to this iPhone, by AirDrop, iCloud Drive or a cable. A pairing file exported from iLoader works too.":
        "点击“Save to file…”，再通过隔空投送、iCloud 云盘或数据线把文件传到本机。从 iLoader 导出的配对文件也可以用。",
    "Come back here, tap “Replace” on the Pairing file card, and pick it.":
        "回到这里，在“配对文件”卡片上轻点“更换”，然后选中它。",
    "Get idevice_pair": "获取 idevice_pair",
    "Make a remote pairing file": "生成“Remote pairing”配对文件",
    "On a Mac, Windows PC or Linux box, open idevice_pair, plug this iPhone in, and tap Trust if it asks. Pick it, choose “Remote pairing”, click “Create”, and keep this iPhone unlocked until it's done.":
        "在 Mac、Windows 电脑或 Linux 上打开 idevice_pair，插上本机，如有提示就轻点“信任”。选中本机，选择“Remote pairing”，点击“Create”，在完成前保持本机解锁。",
    "The pairing file you imported is a lockdown one. Since iOS 26.4, this iPhone hangs up on those when they come through LocalDevVPN, so it can't connect, and a new one of the same kind won't either.":
        "你导入的配对文件是 lockdown 类型。从 iOS 26.4 起，这类文件通过 LocalDevVPN 连接时，这台 iPhone 会断开连接，所以它无法连接，重新生成一个同类文件也一样。",
    "A certificate already exists": "已存在证书",
    "Apple won't issue a second signing certificate for this Apple ID. Revoking the one it already has lets the install continue — but it can't be undone.":
        "Apple 不会为此 Apple ID 签发第二个签名证书。吊销已有的那个可以让安装继续——但此操作无法撤回。",
    "Loading certificates": "正在加载证书",
    "Revoke and retry": "吊销并重试",
    "Which certificate should be revoked?": "要吊销哪个证书？",
    "Apple reports a certificate on this Apple ID, but none came back in the list. It may be a request that's still pending — wait a few minutes and tap Install again.":
        "Apple 报告此 Apple ID 上有证书，但列表返回为空。可能是仍在处理中的申请——请等几分钟后再次点按“安装”。",
    "Every app already signed with the certificate you pick will stop launching, on every device — including apps installed by AltStore, SideStore, or a computer. This can't be undone. The install retries straight afterwards.":
        "所有已用你选择的证书签名的 App 都将无法启动，在所有设备上都是如此——包括通过 AltStore、SideStore 或电脑安装的 App。此操作无法撤回。安装会紧接着重试。",
    " (expired)": "（已过期）",

    "Couldn't register this device": "无法注册此设备",
    "Your Apple ID has hit its limit of registered devices. Free accounts can only register a handful of devices per year and can't remove old ones until the year resets.":
        "你的 Apple ID 已达到注册设备数量的上限。免费账户每年只能注册少量设备，并且在年度重置之前无法移除旧设备。",
    "Easiest fix: put a different (or spare) Apple ID in the fields above, then tap Install again.":
        "最简单的解决办法：在上面的输入框中填入另一个（或备用的）Apple ID，然后再次轻点“安装”。",
    "SideInstaller couldn't add this iPhone to your Apple ID's developer team automatically. Tapping Install again often works — Apple's developer service is sometimes briefly unavailable.":
        "SideInstaller 无法自动将此 iPhone 添加到你 Apple ID 的开发者团队。再次轻点“安装”通常就能成功 —— Apple 的开发者服务有时会短暂不可用。",
    "If it keeps failing, add the device by hand. Its UDID is:":
        "如果一直失败，请手动添加该设备。它的 UDID 是：",
    "Paste that into the “Register a Device” form in the Apple Developer portal (this requires a paid Apple Developer account), then tap Install again.":
        "把它粘贴到 Apple Developer 门户中的“Register a Device”表单里（这需要付费的 Apple Developer 账户），然后再次轻点“安装”。",
    "Open device list": "打开设备列表",

    "Last step: trust %@": "最后一步：信任 %@",
    "Open Settings › General › VPN & Device Management.":
        "打开 设置 › 通用 › VPN 与设备管理。",
    "Tap your Apple ID under “Developer App”, then tap Trust.":
        "在“开发者 App”下轻点你的 Apple ID，然后轻点“信任”。",
    "Open %@ from your Home Screen — you're done.":
        "从主屏幕打开 %@ —— 就大功告成了。",

    "Import the certificate into LiveContainer": "将证书导入 LiveContainer",
    "Open LiveContainer from your Home Screen.": "从主屏幕打开 LiveContainer。",
    "Tap the Settings tab.": "轻点 Settings 标签页。",
    "Tap “Import Certificate From SideStore”.":
        "轻点“Import Certificate From SideStore”。",
    "Wrong device IP": "设备 IP 有误",
    "Invalid device IP": "设备 IP 无效",
    "The address was invalid, reset to 10.7.0.1.": "地址无效，已重置为 10.7.0.1。",
    "The address in Settings › Advanced › Device IP is one this iPhone already holds, so there's nothing at the other end to connect to.":
        "“设置 › 高级 › 设备 IP”中填的地址是本机已有的地址，另一端没有可连接的对象。",
    "Set it back to 10.7.0.1, the default. In LocalDevVPN that's the value under Settings › Device IP — not the address on its main screen, which is the tunnel's own end.":
        "改回默认值 10.7.0.1。在 LocalDevVPN 中，它是“设置 › Device IP”里的值，而不是主界面上显示的地址——那是隧道自己的一端。",
    "If you changed LocalDevVPN's addresses, copy its Device IP here — including the /32, if it shows one.":
        "若你改过 LocalDevVPN 的地址，请把它的 Device IP 复制到这里——如果末尾带 /32，一并保留即可。",
    "iOS refused the connection to %@ on this iPhone, before anything was sent. It does that for this iPhone's own addresses, like the “Connected to” address on LocalDevVPN's main screen. Device IP, in Settings › Advanced, has to be the address under LocalDevVPN's Settings › Device IP: 10.7.0.1 by default. If it already is, turn LocalDevVPN off and on again, then try again.":
        "iOS 在本机上拒绝了到 %@ 的连接，还没有发出任何数据。iOS 会拒绝连接本机自己的地址，比如 LocalDevVPN 主界面上“Connected to”（或“已連接至”）后面的那个地址。“设置 › 高级”中的设备 IP 必须是 LocalDevVPN“设置 › Device IP”里的地址（默认是 10.7.0.1）。如果已经是了，请把 LocalDevVPN 关掉再打开，然后重试。",
    "This iPhone hung up on the connection as soon as it opened. From iOS 26.4 on it does that to lockdown pairing files, like this one, when they come through LocalDevVPN. Pair this iPhone with itself instead: tap “Regenerate” under Tools › Pairing, or tap Install, which pairs it first.":
        "这台 iPhone 在连接刚建立时就把它断开了。从 iOS 26.4 起，通过 LocalDevVPN 连接的 lockdown 配对文件（比如这个）都会被这样断开。请改为让这台 iPhone 与自身配对：在 工具 › 配对 中轻点“重新生成”，或者轻点“安装”，它会先完成配对。",
    "This iPhone hung up on the connection as soon as it opened. Since iOS 26.4 it does that to lockdown pairing files, like this one, when they come through LocalDevVPN, so a new one of the same kind won't help. A remote pairing file still works: on a computer, open idevice_pair, choose “Remote pairing”, click “Create”, then “Save to file…”, and import the file under “Pairing file”.":
        "这台 iPhone 在连接刚建立时就把它断开了。从 iOS 26.4 起，通过 LocalDevVPN 连接的 lockdown 配对文件（比如这个）都会被这样断开，所以重新生成一个同类文件也没用。“Remote pairing”配对文件仍然可用：在电脑上打开 idevice_pair，选择“Remote pairing”，点击“Create”，再点击“Save to file…”，然后在“配对文件”中导入这个文件。",
    "This iPhone hung up on the connection: from iOS 26.4 on, it does that to lockdown pairing files like this one when they come through LocalDevVPN. See the steps above.":
        "这台 iPhone 断开了连接：从 iOS 26.4 起，通过 LocalDevVPN 连接的 lockdown 配对文件（比如这个）都会被这样断开。请参见上面的步骤。",

    // MARK: - About

    "Pairing this iPhone needs it: SideInstaller advertises itself on the local network for Settings to find.":
        "配对这台 iPhone 需要它：SideInstaller 会在本地网络上广播自己，供“设置”发现。",
    "About": "关于",
    "Version %@ (%@)": "版本 %@ (%@)",
    "SideInstaller installs SideStore and LiveContainer straight onto your iPhone, with no PC involved.":
        "SideInstaller 直接把 SideStore 和 LiveContainer 装到你的 iPhone 上，全程不需要电脑。",
    "Checking for updates…": "正在检查更新…",
    "Checking for updates… Tap again to cancel.": "正在检查更新…再点一次取消。",
    "Still connecting to GitHub… Tap again to cancel.": "仍在连接 GitHub…再点一次取消。",
    "You're up to date.": "已是最新版本。",
    "Couldn't check for updates. Check your connection and try again.": "无法检查更新。请检查网络连接后重试。",

    "Links": "链接",
    "Source code": "源代码",
    "Support the project": "支持这个项目",
    "Crypto": "加密货币",
    "Donation wallets for Bitcoin, Ethereum and Solana.": "比特币、以太坊和 Solana 的捐赠钱包。",
    "Crypto donations": "加密货币捐赠",
    "Donations are entirely optional. They don't buy anything, unlock any feature or get you anything in return; they're just a way to say thanks if SideInstaller has helped you.":
        "捐赠完全自愿。捐赠不会购买任何东西，不会解锁任何功能，也不会带来任何回报；这只是在 SideInstaller 帮到你时表达感谢的一种方式。",
    "Coin": "币种",
    "Network: %@": "网络：%@",
    "QR code for the %@ address": "%@ 地址的二维码",
    "Copied": "已复制",
    "Send each coin only on the network shown. Crypto sent on another network can't be recovered.":
        "每种币请只通过所示网络发送。通过其他网络发送的加密货币将无法找回。",

    "Special thanks": "特别感谢",
    "For idevice, the library SideInstaller talks to your iPhone through. None of this exists without it.":
        "感谢 idevice——SideInstaller 正是通过这个库与你的 iPhone 通信的。没有它，这一切都不会存在。",
    "For the support, and for spotting the bugs that got fixed because of it.":
        "感谢一路以来的支持，以及发现了那些因此得到修复的问题。",
    "For the Japanese translation.": "感谢提供日语翻译。",
    "For the Korean translation.": "感谢提供韩语翻译。",
    "For the Turkish translation.": "感谢提供土耳其语翻译。",

    "Built with": "基于以下项目",
    "The open source work this app is built on:": "这个应用所依赖的开源成果：",
    "Pairing, the tunnel and the install itself. By jkcoxson, MIT.":
        "配对、隧道以及安装本身，由 jkcoxson 开发，MIT 许可证。",
    "Apple ID sign in, certificates and signing on the device. By nab138, MIT.":
        "Apple ID 登录、证书与本机签名，由 nab138 开发，MIT 许可证。",
    "The code signer isideload uses for each app. By Dadoum, LGPL-2.1.":
        "isideload 用来为每个 App 签名的代码签名工具，由 Dadoum 开发，LGPL-2.1 许可证。",
    "The sideloading app this installs for you.":
        "本应用为你安装的侧载应用。",
    "Runs sideloaded apps without spending an app slot on each one.":
        "运行侧载应用，而不必为每个应用占用一个名额。",
    "The developer disk image location spoofing mounts. Mirrored by doronz88.":
        "位置模拟所挂载的开发者磁盘映像，由 doronz88 镜像存放。",

    "Terms": "条款",

    // MARK: - Madeira

    "%@ needs iOS %d or later. This iPhone runs iOS %@.": "%@ 需要 iOS %d 或更高版本。这台 iPhone 运行的是 iOS %@。",
    "%@ needs iOS %@ or later. This iPhone runs iOS %@.": "%@ 需要 iOS %@ 或更高版本。这台 iPhone 运行的是 iOS %@。",
    "Minimum iOS": "最低 iOS",
    "SHA-256": "SHA-256",
    "Show all": "显示全部",
    "Open Madeira from your Home Screen.": "从主屏幕打开 Madeira。",
    "In its setup, under “Set up JIT”, pick “In-app with pairing file”: SideInstaller already put the file there, so tap “Continue”.":
        "在它的设置流程中，在“Set up JIT”下选择“In-app with pairing file”：SideInstaller 已经把文件放进去了，轻点“Continue”即可。",
    "In its setup, under “Set up JIT”, pick how this iPhone gets JIT.":
        "在它的设置流程中，在“Set up JIT”下选择这台 iPhone 获得 JIT 的方式。",
    "Madeira renews its own signing from now on, when it's open and LocalDevVPN is connected. SideInstaller gave it a sign-in for that: a token for Apple's developer service, not your password. Madeira can forget it under Settings › Signing.":
        "从现在起，只要 Madeira 处于打开状态且 LocalDevVPN 已连接，它就会自行续签。为此 SideInstaller 给了它一个登录凭据：用于 Apple 开发者服务的令牌，而不是你的密码。可以在 Madeira 的 Settings › Signing 中将其移除。",
    "Its signing lasts 7 days. Before they run out, refresh it here under Tools › Sideloaded apps.":
        "它的签名有效期为 7 天。到期前，请在这里的“工具 › 侧载应用”中续签。",
    "This pairing file has no RPPairing record, the only kind %@ reads.":
        "这个配对文件没有 RPPairing 记录，而 %@ 只读取这一种。",
    "Runs Windows PC games on your iPhone. By Will Faust, GPL-3.0.":
        "在你的 iPhone 上运行 Windows 电脑游戏，由 Will Faust 开发，GPL-3.0 许可证。",

    // MARK: - App ID cost

    "App IDs for this app": "此 App 所需的 App ID",
    "Cost": "消耗",
    "Left now": "当前剩余",
    "Left after": "安装后剩余",
    "New App IDs": "新 App ID",
    "This Apple ID doesn't have enough App IDs left: this app needs %d, and %d are left. Each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "此 Apple ID 剩余的 App ID 不够：此 App 需要 %d 个，只剩 %d 个。每个会占用 7 天，请等一些过期，或改用其他 Apple ID 登录。",
    "The next one frees up on %@.": "下一个将于 %@ 释放。",
    "Your Apple ID already has every App ID this app needs, so installing it uses none.":
        "你的 Apple ID 已拥有此 App 需要的所有 App ID，安装它不会消耗任何 App ID。",
    "Signing registers one App ID for the app, and its extensions share it. It counts for 7 days.":
        "签名时只为 App 注册一个 App ID，其扩展共用它。它会占用 7 天。",
    "This Apple ID can register %d a week.": "此 Apple ID 每周可注册 %d 个。",

    // MARK: - Links (sideinstaller://install, sideinstaller://pairingFile)

    "Install from a link?": "从链接安装？",
    "Download and install": "下载并安装",
    "SideInstaller will download this .ipa, then sign it with your Apple ID and install it. Only go ahead if you trust where the link came from.":
        "SideInstaller 将下载此 .ipa，用你的 Apple ID 签名后安装。只有在你信任该链接来源时才继续。",
    "It replaces %@, the custom .ipa you have now.": "它会替换你当前的自定义 .ipa %@。",
    "Use SideStore's pairing file?": "使用 SideStore 的配对文件？",
    "Import this pairing file?": "导入此配对文件？",
    "Import": "导入",
    "SideStore sent back the pairing file it has. SideInstaller will connect to this iPhone with it.":
        "SideStore 已发回它现有的配对文件。SideInstaller 将用它连接这台 iPhone。",
    "A link sent SideInstaller a pairing file. Only import it if you asked for one: SideInstaller will connect to this iPhone with it.":
        "某个链接向 SideInstaller 发送了配对文件。只有在你主动请求时才导入：SideInstaller 将用它连接这台 iPhone。",
    "It replaces %@.": "它会替换 %@。",
    "It replaces the pairing file in use now.": "它会替换当前使用的配对文件。",
    "Get it from SideStore": "从 SideStore 获取",
    "SideStore opens and sends back the pairing file it has.": "SideStore 会打开并发回它现有的配对文件。",
    "SideStore isn't installed on this iPhone, so there's no pairing file to get from it.":
        "这台 iPhone 上没有安装 SideStore，因此无法从中获取配对文件。",
    "SideInstaller takes the pairing file LiveContainer's built-in SideStore has.":
        "SideInstaller 会读取 LiveContainer 内置 SideStore 现有的配对文件。",
    "This is the pairing file LiveContainer's built-in SideStore has. SideInstaller will connect to this iPhone with it.":
        "这是 LiveContainer 内置 SideStore 现有的配对文件。SideInstaller 将用它连接这台 iPhone。",
    "In LiveContainer's Multitask Mode, SideInstaller can't open the built-in SideStore's files. Open SideInstaller in LiveContainer without Multitask Mode, then try again, or tap “Import pairing file” and pick the file your computer made.":
        "在 LiveContainer 的多任务模式下，SideInstaller 无法打开内置 SideStore 的文件。请在 LiveContainer 中不使用多任务模式打开 SideInstaller，然后重试；或者点按“导入配对文件”，选择电脑生成的文件。",
    "Inside LiveContainer, SideStore can't send its pairing file back to SideInstaller, and LiveContainer's built-in SideStore has none that SideInstaller can use. Tap “Import pairing file” and pick the file your computer made, or import one into SideStore first, then try again here.":
        "在 LiveContainer 中，SideStore 无法把配对文件发回给 SideInstaller，而 LiveContainer 内置的 SideStore 也没有 SideInstaller 能用的配对文件。请点按“导入配对文件”，选择电脑生成的文件；或者先把配对文件导入 SideStore，然后回到这里重试。",
    "That install link has no .ipa in it. It needs ?url= followed by the https:// address the .ipa downloads from.":
        "该安装链接中没有 .ipa。它需要 ?url= 后跟下载 .ipa 的 https:// 地址。",
    "That link was meant to carry a pairing file, but what it holds can't be read.": "该链接本应包含配对文件，但其内容无法读取。",
    "That link carries a file, but it isn't a pairing file.": "该链接包含一个文件，但不是配对文件。",

    // MARK: - Report a problem

    "Report a problem": "报告问题",
    "Report this problem": "报告此问题",
    "Opens a GitHub issue with this app's details, its log and crash logs.":
        "在 GitHub 上新建 Issue，附带本应用的详细信息、日志和崩溃日志。",
    "What happened?": "发生了什么？",
    "What were you doing, and what went wrong?": "你当时在做什么，出了什么问题？",
    "Say what you tapped, what you expected and what happened instead. English is best, but any language is fine.":
        "请说明你点了什么、预期会发生什么、实际发生了什么。最好用英文，但任何语言都可以。",
    "Included": "包含内容",
    "Device": "设备",
    "App": "应用",
    "Stopped at": "停止于",
    "not connected": "未连接",
    "none": "无",
    "made on this iPhone": "在此 iPhone 上生成",
    "Runs inside LiveContainer": "在 LiveContainer 中运行",
    "on": "已开启",
    "off": "已关闭",
    "unknown": "未知",
    "yes": "是",
    "no": "否",
    "latest": "最新",
    "custom server": "自定义服务器",
    "Auto, starts with %@": "自动，从 %@ 开始",
    "Error": "错误",
    "Activity log": "活动日志",
    "%d lines": "%d 行",
    "Your Apple ID, device name, serial numbers and keys are taken out of the log first.":
        "Apple ID、设备名称、序列号和密钥会先从日志中移除。",
    "Crash logs": "崩溃日志",
    "Looking for crash logs …": "正在查找崩溃日志 …",
    "Look for crash logs on this iPhone": "在此 iPhone 上查找崩溃日志",
    "Look again": "重新查找",
    "No crash logs from SideStore, LiveContainer or Madeira in the last %d days.":
        "最近 %d 天内没有 SideStore、LiveContainer 或 Madeira 的崩溃日志。",
    "iOS hands SideInstaller its own crashes the next time it opens. Crash logs from SideStore, LiveContainer and Madeira are read from this iPhone through LocalDevVPN.":
        "SideInstaller 自身的崩溃会在下次打开时由 iOS 交给它。SideStore、LiveContainer 和 Madeira 的崩溃日志通过 LocalDevVPN 从此 iPhone 读取。",
    "Open a GitHub issue": "在 GitHub 上新建 Issue",
    "Share": "分享",
    "Share the report": "分享报告",
    "Preview the report": "预览报告",
    "Report": "报告",
    "The issue opens filled in. When the log is too long for that, SideInstaller copies it for you to paste at the end of the issue. The whole report is also saved in %@.":
        "Issue 会自动填好。如果日志太长、无法自动填入，SideInstaller 会把它复制下来，供你粘贴到 Issue 末尾。完整报告也保存在 %@。",
    "Files › On My iPhone": "“文件” › 我的 iPhone",
    "Copy the full log": "复制完整日志",
    "Paste the log into the issue": "把日志粘贴到 Issue 中",
    "Open GitHub": "打开 GitHub",
    "The full log is too long to fill in, so SideInstaller copied it. On GitHub, tap the end of the text, choose Paste, then submit the issue.":
        "完整日志太长，无法自动填入，所以 SideInstaller 已将其复制。在 GitHub 上轻点文本末尾，选择“粘贴”，然后提交 Issue。",
    "Describe the problem above first.": "请先在上方描述问题。",
    "Couldn't save the report: %@": "无法保存报告：%@",

    // MARK: - Official download check

    "Did you download SideInstaller from sideinstaller.net?":
        "你是从 sideinstaller.net 下载的 SideInstaller 吗？",
    "SideInstaller is open source, so anyone can publish a modified copy that steals the Apple ID typed into it. Only sideinstaller.net is official.":
        "SideInstaller 是开源的，任何人都可以发布经过修改、会窃取所输入 Apple ID 的副本。只有 sideinstaller.net 是官方来源。",
    "Yes, from sideinstaller.net":
        "是，来自 sideinstaller.net",
    "No, or I'm not sure":
        "不是，或不确定",
    "Don't sign in with this copy":
        "请勿用此副本登录",
    "Copies from anywhere other than sideinstaller.net are unofficial and may have been changed to steal your Apple ID. Delete this one and install SideInstaller from sideinstaller.net, then sign in there.":
        "来自 sideinstaller.net 以外的副本均非官方，可能已被修改以窃取你的 Apple ID。请删除此副本，从 sideinstaller.net 安装 SideInstaller，然后在那里登录。",
    "Open sideinstaller.net":
        "打开 sideinstaller.net",
    "Back":
        "返回",
    "I understand the risks":
        "我了解风险",
    "Use an unofficial copy?":
        "使用非官方副本？",
    "If this copy was changed, it can send your Apple ID and password to someone else. Continue only if you trust where it came from.":
        "如果此副本被修改过，它可能会把你的 Apple ID 和密码发送给他人。只有在你信任其来源时才继续。",

    // MARK: - 补漏（设置页 / 外观 / 应用源：原表缺失，L() 回落英文）

    "rpath": "rpath",
    "Appearance": "外观",
    "Follow System": "跟随系统",
    "Light": "浅色",
    "Dark": "深色",
    "Built-in tunnel interface": "内置隧道接口",
    "Tunnel peer (device IP)": "隧道对端（设备 IP）",
    "Built-in tunnel: interface 10.7.1.1/32 and peer 10.7.0.1/32 by default. Address changes take effect the next time the tunnel connects.":
        "内置隧道默认接口 10.7.1.1/32、对端 10.7.0.1/32，地址改动下次隧道连接时生效。",
    "When on, operations that need the tunnel try the built-in tunnel first and start LocalDevVPN when needed. When off, LocalDevVPN is never started automatically; the built-in tunnel still starts on demand, and the manual pill switch is unaffected.":
        "开启时，需要隧道的操作先试内置隧道，再按需启动 LocalDevVPN。关闭时，LocalDevVPN 不会自动启动；内置隧道仍按需启动，手动 pill 开关不受影响。",
    "Refresh apps automatically in background": "后台自动续签应用",
    "Auto Refresh": "自动续签",
    "SideInstaller stays alive in the background (silent audio + location) and checks every 30 minutes. Apps whose signing expires within 3 days are re-signed automatically. Location access must be set to “Always” and the tunnel must stay connected (the built-in tunnel is enough). The system also wakes the app in the background from time to time to run a check — don't swipe it away from the app switcher.":
        "SideInstaller 在后台保持存活（无声音频 + 定位），每 30 分钟检查一次，签名 3 天内到期的应用会自动续签。定位权限须设为“始终”，隧道须保持连接（内置隧道即可）。系统也会不时在后台唤醒应用检查一次，不要在应用切换器里把它划掉。",
    "Location is not set to “Always”, so only silent audio is keeping the app alive — renewal from the lock screen may be suspended. Set Location to “Always” in Settings.":
        "定位没设成“始终”，现在只有无声音频在撑着后台，锁屏续签可能被挂起。去设置里把定位改成“始终”。",
    "导出描述文件": "导出描述文件",
    "导出后可在 LiveContainer 里导入同一张证书，不用再找原文件；密码不一起导出，导入时再填一次。": "导出后可在 LiveContainer 里导入同一张证书，不用再找原文件；密码不一起导出，导入时再填一次。",
    "No sources yet. Tap + to add one.": "还没有应用源，点 + 添加一个。",
    "Add Source": "添加应用源",
    "Source URL": "应用源地址",
    "Add": "添加",
    "That isn't a usable source link.": "这不是可用的应用源链接。",
    "Loading…": "正在加载…",
    "Import failed": "导入失败",
    "Export certificate (p12)": "导出证书（p12）",
    "Certificate password:": "证书密码：",
    "No IPA imported.": "没有导入 IPA。",
    "The built-in tunnel couldn't start. See the log for the reason, then try again.":
        "内置隧道没能启动，请看日志找原因，然后重试。",
    "Apple ID sign-in failed on %@. Last error: %@":
        "Apple ID 在 %@ 上登录失败。最近的错误：%@",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). Revoke it under Tools › Certificates, then refresh again.":
        "Apple 不会给这个 Apple ID 再发签名证书：它说已经有一个（错误 7460）。请在“工具 › 证书”里吊销它，然后再刷新。",
    "Every app and app extension SideInstaller signs needs an App ID. A free Apple ID can register 10 a week, and each one counts for 7 days.":
        "SideInstaller 签名的每个 App 和扩展都需要一个 App ID。免费 Apple ID 每周可注册 10 个，每个会占用 7 天。",
    // MARK: - Side by Side: their address, and the pairing file SideInstaller gets

    "Couldn't reach their iPhone at %@. Check the address (Settings › Wi-Fi › ⓘ on their iPhone), that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "无法连接到位于 %@ 的对方 iPhone。请检查地址（在对方 iPhone 的 设置 › 无线局域网 › ⓘ 中），确认两台 iPhone 连接的是同一个 Wi-Fi 网络，并确认已在这台 iPhone 的 设置 中为 SideInstaller 打开本地网络。访客网络和公共网络通常会阻止设备之间互相连接。",
    "Their iPhone": "对方的 iPhone",
    "They tapped “Don't Trust” on their iPhone. Start again, and have them tap Trust.":
        "对方在 iPhone 上轻点了“不信任”。请重新开始，并让对方轻点“信任”。",
    "Pairs from its Settings": "在其设置中配对",
    "Waiting for them to tap Trust…": "等待对方轻点“信任”…",
    "Tap Trust on their iPhone": "在对方的 iPhone 上轻点“信任”",
    "On their iPhone: Settings › Wi-Fi › ⓘ next to the network, then “IP Address”.":
        "在对方的 iPhone 上：设置 › 无线局域网 › 网络旁的 ⓘ，然后查看“IP 地址”。",
    // MARK: - WebDAV (0.9.88)

    "WebDAV file service": "WebDAV 文件服务",
    "Transfer files to Documents over LAN": "局域网传文件到 Documents",
    "Anyone on your LAN can access it without a password. Turn it off when done.": "局域网内无密码可访问，传完请关闭",
    "Wi-Fi not connected": "未连接 Wi-Fi",
    "WebDAV failed to start": "WebDAV 启动失败",

    "Unlock their iPhone, then tap Trust in the prompt that comes up.": "解锁对方的 iPhone，然后在弹出的提示中轻点“信任”。",
    "This iPhone is %@, so theirs will look similar.": "这台 iPhone 是 %@，对方的地址会与之相近。",
    "“%@” isn't an IPv4 address. It should look like 192.168.1.42.": "“%@”不是 IPv4 地址。它应该形如 192.168.1.42。",
    "Do you have the device's IP?": "你知道对方设备的 IP 地址吗？",
    "Optional": "可选",
    "SideInstaller asks their iPhone to pair directly. Needed below iOS 27.":
        "SideInstaller 直接请求对方的 iPhone 配对。iOS 27 以下需要这样做。",
    "Their iPhone pairs from its own Settings, which needs iOS 27.": "对方的 iPhone 在自己的 设置 中配对，这需要 iOS 27。",
    "IP address": "IP 地址",
    "Their iPhone runs iOS %@. From iOS 26.4 on, SideInstaller can't use the pairing their iPhone gives over Wi-Fi, so it needs a pairing file made on a computer.":
        "对方的 iPhone 运行 iOS %@。从 iOS 26.4 起，SideInstaller 无法使用对方 iPhone 通过 Wi-Fi 给出的配对，所以需要用电脑制作的配对文件。",
    "Get LocalDevVPN from the App Store and connect it: SideInstaller works through it.":
        "从 App Store 获取 LocalDevVPN 并连接：SideInstaller 要通过它工作。",
    "Open SideInstaller. Its pairing file is already in place.": "打开 SideInstaller。它的配对文件已经放好了。",
    "Open SideInstaller and import a pairing file made on a computer.": "打开 SideInstaller，导入用电脑制作的配对文件。",
    "%@ is an address this iPhone already holds. Side by Side installs onto someone else's iPhone, so use theirs. To install on this one, use the Install tab.":
        "%@ 是这台 iPhone 自己的地址。Side by Side 用于安装到别人的 iPhone 上，请填对方的地址。要安装到这台设备，请使用“安装”标签页。",
    "Their iPhone runs iOS %@. From iOS 26.4 on, %@ can't use the pairing their iPhone gives over Wi-Fi. iOS 27 pairs from its own Settings instead, which works: update their iPhone, then try again and answer No when asked for its IP.":
        "对方的 iPhone 运行 iOS %@。从 iOS 26.4 起，%@ 无法使用对方 iPhone 通过 Wi-Fi 给出的配对。iOS 27 改为在自己的设置中配对，这样可行：请先更新对方的 iPhone，再重试，并在询问 IP 时选择“否”。",

    // MARK: - AltStore

    "couldn't reach %@: %@":
        "无法连接到 %@：%@",
    "%@ answered HTTP %d":
        "%@ 返回了 HTTP %d",
    "%@'s list of apps couldn't be read (%@). Something on this network may have replaced it.":
        "无法读取 %@ 的应用列表（%@）。此网络上的某个环节可能替换了它。",
    "the %@ that arrived isn't the file %@ lists, so it isn't installed. Try again later.":
        "收到的 %@ 不是 %@ 列出的文件，因此不会安装。请稍后重试。",
    "%@ lists no version of %@ that runs on iOS %@.":
        "%@ 没有列出 %@ 可在 iOS %@ 上运行的版本。",
    "Open AltStore from your Home Screen and sign in with your Apple ID.":
        "从主屏幕打开 AltStore，并用你的 Apple ID 登录。",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings. Its pairing file is already in place, so the setup skips pairing.":
        "如需在没有电脑的情况下安装和续签应用，请在 AltStore 的设置中轻点“Set up Remote AltServer”。它的配对文件已经放好了，所以设置时会跳过配对。",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings and follow its steps.":
        "如需在没有电脑的情况下安装和续签应用，请在 AltStore 的设置中轻点“Set up Remote AltServer”，然后按步骤操作。",
    "Open AltStore and sign in with the same Apple ID.":
        "打开 AltStore，用同一个 Apple ID 登录。",

    // MARK: - LAN transfer (browser page)

    "File not found": "文件不存在",
    "Invalid path": "路径不对",
    "Couldn't parse the upload": "上传解析失败",
    "No such page": "没有这个页面",
    "Download": "下载",
    "Download complete": "下载完成",
    "%@ downloaded. You can install it from the Downloads page.": "%@ 已下载完成，可在下载页安装。",
    "Delete this file?": "删掉这个文件？",
    "This directory is empty": "（目录是空的）",
    "SideInstaller LAN Transfer": "SideInstaller 局域网传输",
    "SideInstaller File Transfer": "SideInstaller 文件传输",
    "Upload": "上传",
    "File": "文件",
    "Size": "大小",
    "名字不能以. 开头": "名字不能以. 开头",
    // SIDE-35 (0.9.124): new keys.
    "Modified edition": "修改版",
    "Archive": "压缩包",
    "%@ (extracted)": "%@（已解压）",
    "Source is too large": "源文件过大",
    "Folders can't be deleted": "文件夹不能删除",
    // SIDE-36 (0.9.125): new keys.
    "Couldn't read this source": "无法读取这个源",
    "Listing certificates failed: %@": "列出证书失败：%@",
    "Revoke failed: %@": "吊销失败：%@",
    "Couldn't parse p12 export result.": "无法解析 p12 导出结果。",
    "Export failed: %@": "导出失败：%@",
    "Listing App IDs failed: %@": "列出 App ID 失败：%@",
    "Enabling entitlements failed: %@": "启用权限失败：%@",
    "Waiting for this install to finish…": "正在等本次安装收尾…",
    "This file is being installed. Wait until it finishes.": "正在安装这个文件，等安装结束再操作。",
    "The device answered on the RSD port at %@, then the tunnel port it opened was unreachable on that same address — dropped or refused, across %@. The device is there; what's in front of it is forwarding some ports and not others. The tunnel opens on a fresh high port every attempt, so a rule-based proxy that forwards the RSD port alone can never cover it. Use a loopback VPN that blanket-forwards every port on the RSD subnet. Re-pairing won't help — the pairing is fine.": "设备在 %@ 的 RSD 端口上有应答，但它打开的隧道端口在同一地址上不可达——被丢弃或被拒绝，%@ 都试过了。设备就在那儿；挡在前面的是只转发部分端口的转发规则。隧道每次尝试都会在一个新的高位端口上打开，所以只转发 RSD 端口的按规则代理永远盖不住它。请用对 RSD 子网所有端口全量转发的回环 VPN。重新配对没有用——配对本身没问题。",
    "The tunnel port never answered and never refused on any address (%@) — the connection is being swallowed rather than rejected. That's usually a VPN or firewall dropping traffic on the RSD subnet. Check the VPN is still up, then try again.": "隧道端口在任何地址（%@）上既无应答也无拒绝——连接是被吞掉了，而不是被拒绝。这通常是 VPN 或防火墙在 RSD 子网上丢包。请确认 VPN 还连着，然后再试一次。",
    "Something accepted the tunnel connection but failed the encrypted handshake on top of it. Either another process holds that port, or this pairing file's key no longer matches the device. Pair again, and if that doesn't take, restart the loopback VPN.": "有东西接受了隧道连接，但上层的加密握手失败了。要么是另一个进程占着这个端口，要么是这份配对文件的密钥与设备不再匹配。请重新配对，如果还不行，重启回环 VPN。",
    "The device rejected this pairing file: it's for a different device, or the pairing was revoked (a reset, a restore, or Developer Mode being turned off). Pair with this iPhone again to get a fresh file.": "设备拒绝了这份配对文件：它是别的设备的，或者配对已被撤销（还原、恢复出厂，或开发者模式被关掉）。请用这台 iPhone 重新配对，拿到一份新的文件。",
    "The tunnel didn't come up, and the failure didn't match any known cause. The raw error is in the log.": "隧道没起来，失败原因也不在已知之列。原始错误在日志里。",
    "Diagnostics: remote pairing advertisement: %@; Developer Mode: %@.": "诊断：远端配对广播：%@；开发者模式：%@。",
    "No anisette servers are configured.": "没有配置 anisette 服务器。",
    "Sign-in failed.": "登录失败。",
    "This folder can't be renamed or moved.": "这个文件夹不能改名或移动。",
    "This file is being signed. Wait until it finishes.": "正在签名这个文件，等签名结束再操作。",
    "This file is being renewed. Wait until it finishes.": "正在续签这个文件，等续签结束再操作。",
    "This only clears the list. Installed apps are not affected.": "只清空列表，已安装的 App 不受影响。",
    "empty account config": "账号配置为空",
    "%d files, first %@: %@": "%d 个文件，首个 %@：%@",
    "%d 个文件": "%d 个文件",
    "%@ isn't listed": "%@ 未列出",
    "the data couldn't be read": "数据无法读取",
    "Couldn't reach this iPhone. Check the connection and try again.": "连不上这台 iPhone，检查连接后重试。",
    "the connection to this iPhone failed": "与这台 iPhone 的连接失败了。",

    // MARK: - SIDE-43+44 (0.9.132)
    "This Apple ID has no development team. Sign in at developer.apple.com once to create one, then try again.": "该 Apple ID 下没有开发团队。先到 developer.apple.com 登录一次创建团队，再试一次。",
    "That certificate belongs to another Apple ID, or it was revoked.": "该证书属于另一个 Apple ID，或已被吊销。",
    "That App ID is no longer on this team.": "该 App ID 已不在这个团队下了。",
    "That file isn't a certificate archive (.p12). Check the file and try again.": "该文件不是证书存档（.p12）。检查文件后重试。",
    "There's no signing certificate on this Apple ID yet. Install an app first — that's what creates it.": "这个 Apple ID 下还没有签名证书。先安装一个 App——安装时会创建证书。",
    "Check the network connection and try again.": "检查网络连接后重试。",
    "Apple didn't accept the sign-in. Check the Apple ID and password, then try again.": "Apple 未接受此次登录。检查 Apple ID 和密码后重试。",
    "Sign-ins are being limited right now. Wait a few minutes and try again.": "登录目前被限流。等几分钟再试。",
    "Apple's service didn't answer. Try again in a bit.": "Apple 服务暂时没有响应。过一会儿再试。",
    "This iPhone is out of storage space. Free some space and try again.": "这台 iPhone 存储空间已满。清理一些空间后重试。",
    "A file this step needed is missing. Check the file library and try again.": "这一步需要的文件找不到了。检查文件库后重试。",
    "Something went wrong. Check the activity log and try again.": "出了点问题。查看活动日志后重试。",
    "Couldn't read the certificate list.": "无法读取证书列表。",
    "Couldn't read what the import did.": "无法读取导入结果。",
    "Couldn't read the App ID list.": "无法读取 App ID 列表。",
    "Couldn't read Apple's reply.": "无法读取 Apple 的回复。",
    "瘦身改包解压失败。": "瘦身改包解压失败。",
    "瘦身改包压包失败。": "瘦身改包压包失败。",
    "Pairing file for another iPhone": "配对文件属于另一台 iPhone",
    "This pairing file belongs to another iPhone (UDID %@). The iPhone connected now is %@.": "该配对文件属于另一台 iPhone（UDID %@）。当前连接的 iPhone 是 %@。",
    "The route server couldn't plan this route.": "路线服务器规划不出这条路线。",
    "Their iPhone connected but stopped responding before asking for a code. Try pairing again.": "对方 iPhone 连上了，但一直没弹出配对码。重新配对一次。",
    "The pairing code wasn't entered in time. Pair again and enter the code when it appears.": "配对码没在规定时间内输入。重新配对，看到码就尽快输入。",
    "Their iPhone rejected this pairing file: it's for a different device, or the pairing was revoked (a reset, a restore, or Developer Mode being turned off). Pair with their iPhone again to get a fresh file.":
        "对方 iPhone 拒了这个配对文件：它属于另一台设备，或配对已被吊销（还原、恢复出厂，或开发模式被关掉）。与对方 iPhone 重新配对一次，拿个新文件。",
    "Their iPhone answered, but the tunnel port it opened couldn't be reached — something between the two iPhones is forwarding some ports and not others. Check both iPhones are on the same Wi-Fi network (not a guest network), and that Local Network is on for SideInstaller in this iPhone's Settings. Re-pairing won't help — the pairing is fine.":
        "对方 iPhone 有响应，但它打开的隧道端口够不着——两台手机之间有东西只放行部分端口。检查两台 iPhone 是否在同一个 Wi-Fi 网络（不要用访客网络），并确认本机设置里已给 SideInstaller 开本地网络。重新配对没用——配对本身没问题。",
    "Their iPhone never answered the tunnel port and never refused it — the connection is being swallowed rather than rejected. That's usually the Wi-Fi network or a firewall dropping traffic on the way. Check both iPhones are on the same Wi-Fi network, then try again.":
        "对方 iPhone 既不响应也不拒绝隧道端口——连接被吞掉了，不是被拒绝。通常是 Wi-Fi 网络或防火墙在半路丢了流量。检查两台 iPhone 是否在同一个 Wi-Fi 网络，然后重试。",
    "Something accepted the tunnel connection but the encrypted handshake on top of it failed. Either another process holds that port, or this pairing file's key no longer matches their iPhone. Pair again.":
        "有东西接了隧道连接，但上层的加密握手失败了。要么是别的进程占了这个端口，要么是配对文件的密钥与对方 iPhone 不匹配了。重新配对一次。",
    "GitHub answered HTTP %d":
        "GitHub 返回了 HTTP %d",
    "The code was incorrect. Try again.":
        "验证码错了，再试一次。",
    "A code was already sent and is still valid. Enter it.":
        "验证码已经发出、还在有效期内，直接输入它。",
    "That way isn't available. Choose another way.":
        "这个方式不可用，换个方式。",
    "That didn't work. Try another way.":
        "没成，换个方式试试。",
    // MARK: - Developer team

    "Free · %@": "免费 · %@",
    "Paid · %@": "付费 · %@",
    "This Apple Account is on %d developer teams. Pick the one that signs.":
        "此 Apple 账户属于 %d 个开发团队。请选择用来签名的团队。",
    "Which Team?": "哪个团队？",
    "Signed this copy of SideInstaller": "签名了这份 SideInstaller",
    "A free team's apps last 7 days; a paid team's last a year.": "免费团队签名的应用可用 7 天；付费团队签名的可用一年。",
    "An app installed with another team isn't replaced: signing it with this one installs a second copy.":
        "用其他团队安装的应用不会被替换：用此团队签名会另外安装一个副本。",
    "SideInstaller remembers the pick for this Apple ID. To pick again, open Settings › Account, swipe the Apple ID left and tap Team.":
        "SideInstaller 会为此 Apple ID 记住这个选择。如需重新选择，请打开“设置 › 账户”，在该 Apple ID 上向左轻扫，然后轻点“团队”。",
    "No developer team was picked, so the sign-in stopped.": "未选择开发团队，因此登录已停止。",
    "Your Apple Account is on more than one developer team. Open SideInstaller and pick the one that signs.":
        "你的 Apple 账户属于多个开发团队。请打开 SideInstaller，选择用来签名的团队。",
    "Pick the team again?": "重新选择团队？",
    "Pick Again": "重新选择",
    "The next sign-in with “%@” asks which developer team signs.": "下次用“%@”登录时，会询问用哪个开发团队签名。",
    // Shortcuts actions (ShortcutsSupport.swift and the *Shortcuts.swift files).
    "%@ can't be refreshed: SideInstaller has no IPA to sign it again from. Refresh it in whatever installed it, or import its .ipa into SideInstaller first.":
        "无法续签 %@：SideInstaller 没有可用来重新签名的 IPA。请在安装它的应用里续签，或先将它的 .ipa 导入 SideInstaller。",
    "%@ is installed.":
        "%@ 已安装。",
    "Apple is asking you to finish signing in. Continue in SideInstaller to answer it.":
        "Apple 要求你完成登录。请在 SideInstaller 中继续操作。",
    "LocalDevVPN is connected.":
        "LocalDevVPN 已连接。",
    "LocalDevVPN isn't connected. Connect it before this action runs: Shortcuts' Set VPN action can, or turn on “Start LocalDevVPN when needed” in SideInstaller's Settings.":
        "LocalDevVPN 未连接。请在此操作运行前连接它：“快捷指令”的 VPN 操作可以做到；也可以在 SideInstaller 的设置中打开“需要时打开 LocalDevVPN”。",
    "LocalDevVPN isn't connected. Continue in SideInstaller to connect it.":
        "LocalDevVPN 未连接。请在 SideInstaller 中继续以连接它。",
    "No route is playing.":
        "没有正在播放的路线。",
    "Open SideInstaller and accept its terms first.":
        "请先打开 SideInstaller 并接受其条款。",
    "Pick where the route starts, or set a location first.":
        "请选择路线的起点，或先设置一个位置。",
    "Route started: %@, about %@.":
        "路线已开始：%@，约 %@。",
    "That place has no coordinates. Pick it on the map, or type its address.":
        "该地点没有坐标。请在地图上选择，或输入它的地址。",
    "The install didn't start. Open SideInstaller to see why.":
        "安装没有开始。请打开 SideInstaller 查看原因。",

    // MARK: - Sources

    "Suggested":
        "推荐",

    "Paste the link of a SideStore or AltStore source, or of a .json source file. Its apps, their updates and release notes show here.":
        "粘贴 SideStore 或 AltStore 源的链接，或 .json 源文件的链接。它的应用、更新和发布说明会显示在这里。",
    "Add a source":
        "添加源",
    "Updates":
        "更新",
    "Update":
        "更新",
    "Your sources":
        "你的源",
    "Check for updates":
        "检查更新",
    "Copy link":
        "拷贝链接",
    "Source options":
        "源选项",
    "What's new":
        "新功能",
    "Version history":
        "版本历史",
    "This version has no release notes.":
        "此版本没有发布说明。",
    "%d update":
        "%d 个更新",
    "%d updates":
        "%d 个更新",
    "%d updates · Total size: %@": "%d 个更新 · 总大小：%@",
    "%d 个可更新": "%d 个可更新",
    "全部更新进行中，等它跑完再批量安装。": "全部更新进行中，等它跑完再批量安装。",
    "全部更新进行中，等它跑完再重装。": "全部更新进行中，等它跑完再重装。",
    "全部更新进行中，等它跑完再重试。": "全部更新进行中，等它跑完再重试。",
    "全部更新进行中，等它跑完再续签。": "全部更新进行中，等它跑完再续签。",
    "An update-all batch is running. Wait for it to finish, then try again.":
        "全部更新进行中，等它跑完再试。",
    "全部更新进行中，等它跑完再更新。": "全部更新进行中，等它跑完再更新。",
    "上次刷新失败：%@": "上次刷新失败：%@",
    "已停止更新：成功 %d 个，剩余 %d 个未更新。": "已停止更新：成功 %d 个，剩余 %d 个未更新。",
    "%d source":
        "%d 个源",
    "%d sources":
        "%d 个源",
    "Update to %@":
        "更新到 %@",
    "Update now": "立即更新",
    "Install %@ %@?":
        "安装 %@ %@？",
    "Version %@ · from %@":
        "版本 %@ · 来自 %@",
    "%@ installed · %@ available":
        "已安装 %@ · 可用 %@",
    "%@ installed · up to date":
        "已安装 %@ · 已是最新",
    "That source is already added.":
        "该源已添加。",
    "The source answered with HTTP %d.":
        "源返回了 HTTP %d。",
    "Couldn't reach the source: %@":
        "无法访问该源：%@",
    "That isn't a source link. Paste the whole https:// address of the source.":
        "这不是源链接。请粘贴源的完整 https:// 地址。",
    "That link didn't return a source. It has to be the source's JSON file itself.":
        "该链接未返回源。它必须是源的 JSON 文件本身。",
    "Downloads the IPA from the source, then signs it with your Apple ID and installs it, as a custom .ipa would be.":
        "从源下载 IPA，然后用你的 Apple 账户签名并安装，与自定义 .ipa 相同。",
    "This version is older than the newest one. It's installed over the copy on this iPhone, which may not open data a newer version saved.":
        "此版本比最新版本旧。它会覆盖安装在此 iPhone 上的副本，可能无法打开较新版本保存的数据。",
    "This version is older than the one on this iPhone (%@). Installed over it, it may not open data the newer version saved.":
        "此版本比此 iPhone 上的版本（%@）旧。覆盖安装后，它可能无法打开较新版本保存的数据。",

    // MARK: - JIT

    "%@ has the JIT memory it asked for, so SideInstaller let go of it. JIT stays on until it quits.":
        "%@ 已拿到所需的 JIT 内存，因此 SideInstaller 已与它分离。JIT 会保持开启，直到它退出。",
    "%@ of JIT memory prepared": "已准备 %@ JIT 内存",
    "%d app can use JIT": "%d 个应用可使用 JIT",
    "%d apps can use JIT": "%d 个应用可使用 JIT",
    "Attach and detach": "附加后分离",
    "Attaching the debugger": "正在附加调试器",
    "Auto: %@": "自动：%@",
    "Connecting to this iPhone's debugger": "正在连接此 iPhone 的调试器",
    "Couldn't open %@ under the debugger: %@": "无法在调试器下打开 %@：%@",
    "Couldn't reach the debugger on this iPhone: %@": "无法连接此 iPhone 的调试器：%@",
    "Enable JIT": "启用 JIT",
    "Continue JIT for %@": "继续为 %@ 开 JIT",
    "JIT is on for %@ until it quits.": "%@ 的 JIT 已开启，直到它退出。",
    "JIT is on. SideInstaller stays attached while %@ runs: keep SideInstaller in the background, since closing it ends JIT.":
        "JIT 已开启。%@ 运行期间，SideInstaller 会保持附加：请让 SideInstaller 留在后台，关闭它会结束 JIT。",
    "JIT needs Developer Mode. Turn it on under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "JIT 需要开发者模式。在 设置 › 隐私与安全性 › 开发者模式 中打开它，并在重启后确认。",
    "JIT on for %@": "%@ 的 JIT 已开启",
    "Legacy": "旧版",
    "No app on this iPhone is signed for development, which a debugger needs. Install the app with SideStore or SideInstaller, which sign apps that way, then load the apps again.":
        "此 iPhone 上没有以开发方式签名的应用，而调试器需要这种签名。请用 SideStore 或 SideInstaller 安装该应用（它们都这样签名），然后重新加载应用。",
    "No apps can use JIT": "没有可使用 JIT 的应用",
    "Opening %@": "正在打开 %@",
    "Quit %@": "退出 %@",
    "The debugger couldn't attach to %@ (%@). Install it again with SideStore or SideInstaller, which sign apps so a debugger can attach.":
        "调试器无法附加到 %@（%@）。请用 SideStore 或 SideInstaller 重新安装它，它们签名的应用可以被调试器附加。",
    "The debugger lost %@ (%@). Open it with JIT again.": "调试器与 %@ 断开了（%@）。请再次用 JIT 打开它。",
    "Universal": "通用",

    // MARK: - Batch install, history empty state & clear-downloads failures (0.9.151)

    "安装所选": "安装所选",
    "正在安装第 %d/%d 个：%@": "正在安装第 %d/%d 个：%@",
    "批量安装完成：%d 个已安装。": "批量安装完成：%d 个已安装。",
    "批量安装完成：成功 %d 个，失败 %d 个。失败：%@": "批量安装完成：成功 %d 个，失败 %d 个。失败：%@",
    "等 %d 个": "等 %d 个",
    "其中 %d 个不是 IPA，已跳过。": "其中 %d 个不是 IPA，已跳过。",
    "已有安装在进行，先等当前安装完成再批量安装。": "已有安装在进行，先等当前安装完成再批量安装。",
    "已有安装在进行，先等当前安装完成再试。": "已有安装在进行，先等当前安装完成再试。",
    "正在签名，等它跑完再批量安装。": "正在签名，等它跑完再批量安装。",
    "Installed apps will be listed here.": "装好的 App 会记在这里。",
    "以下 %d 个删除失败：%@": "以下 %d 个删除失败：%@",

    // MARK: - F1 source toggle, F2 source export/import & F3 download rename (0.9.152)

    "Enabled": "启用",
    "Names can't be empty, contain /, or start with .": "名字不能为空，不能包含 /，也不能以 . 开头",
    "Export sources": "导出源列表",
    "Import sources": "导入源列表",
    "The clipboard has no source list to import.": "剪贴板里没有可导入的源列表。",
    "Imported %d, already added %d, failed %d.": "已导入 %d 个，已添加过 %d 个，失败 %d 个。",

    // MARK: - F3 update-all, F4 batch move & F5 log export (0.9.154)

    "全部更新": "全部更新",
    "正在更新第 %d/%d 个：%@": "正在更新第 %d/%d 个：%@",
    "正在读取已装 App…": "正在读取已装 App…",
    "全部更新完成：%d 个已更新。": "全部更新完成：%d 个已更新。",
    "全部更新完成：成功 %d 个，失败 %d 个。失败：%@": "全部更新完成：成功 %d 个，失败 %d 个。失败：%@",
    "移动": "移动",
    "已移动 %d 个。": "已移动 %d 个。",
    "已移动 %d 个，失败 %d 个。失败：%@": "已移动 %d 个，失败 %d 个。失败：%@",
    "导出日志": "导出日志",

    // MARK: - F-C download speed/ETA & F-G Wi-Fi only downloads (0.9.156)

    "%@/s": "%@/s",
    "%@ left": "还剩 %@",
    "Download over cellular?": "用蜂窝数据下载？",
    "Size: %@": "大小：%@",
    "Size unknown": "大小未知",
    "You're on cellular data. This download will use your mobile data.": "你正在使用蜂窝数据，此下载将消耗你的移动流量。",
    "Wi-Fi only downloads": "仅 Wi-Fi 下载",
    "When on, a download over cellular data asks first, so a large IPA doesn't use your mobile data.": "开启后，蜂窝数据下载会先询问，这样大的 IPA 就不会消耗你的移动流量。",
    "Downloads": "下载",

    // MARK: - F-3 enterprise certificate expiry notice (0.9.157)

    "Enterprise certificate expiring": "企业证书即将到期",
    "The enterprise certificate expires on %@. Re-import it in time.": "企业证书将于 %@ 到期，请及时重新导入。",
    "The enterprise provisioning profile expires on %@. Re-import it in time.": "企业描述文件将于 %@ 到期，请及时重新导入。",

    // MARK: - 0.9.159: delete after install, downgrade check, dev-cert notice

    "Delete the IPA after installing": "安装后删除 IPA",
    "Automatically clean up old versions after installing": "安装成功后自动清理旧版本",
    "Deletes the source IPA after a successful install. Files used for renewal are kept.": "安装成功后删除源 IPA。用于续签的文件会保留。",
    "After a successful install, older versions of the same app are deleted automatically. Renewal sources are kept.": "安装成功后，同一 App 的旧版本会自动删除。续签源文件会保留。",
    "Install an older version?": "安装旧版本？",
    "Installed: %@ · This IPA: %@": "已装：%@ · 此 IPA：%@",
    "Couldn't read their iPhone's iOS version. Reconnect and try again — installing without it could put an app their iPhone can't run on it.": "读取不到对方 iPhone 的 iOS 版本。请重新连接再试——不知道版本就安装，可能会装上对方 iPhone 跑不了的应用。",
    "Development certificate expiring": "开发证书即将到期",
    "The development certificate \"%@\" expires on %@. Renew it in time, or installs will fail.": "开发证书“%@”将于 %@ 到期。请及时更新，否则安装会失败。",
    "This IPA asks for %@, which a free Apple ID certificate can't provide. Those features will silently stop working after install.": "这个 IPA 要求 %@，免费 Apple ID 证书提供不了这些能力，装完这些功能会静默失效。",
    "Before you install": "安装前提醒",
    "Reinstall all": "全部重装",
    "Reinstall all finished: %d succeeded, %d failed, %d skipped.": "全部重装完成：成功 %d 个，失败 %d 个，跳过 %d 个。",
    "Failed: %@": "失败：%@",
    "Still getting ready. Try again in a moment.": "正在准备，稍后再试。",

    // MARK: - 0.9.161: uninstall, clean up old versions, last-checked, partial pairing write

    "Uninstall": "卸载",
    "Uninstall %@?": "卸载 %@？",
    "This removes %@ from this iPhone, including its data.": "这会从这台 iPhone 上删除 %@，包括它的数据。",
    "SideInstaller can't uninstall itself.": "SideInstaller 不能卸载自己。",
    "Clean up old versions": "清理旧版本",
    "Clean up %d old versions?": "清理 %d 个旧版本？",
    "Only the newest version of each app is kept. Deleted files can't be recovered.": "每个 App 只保留最新版本。删掉的文件无法恢复。",
    "Cleaned up %d old versions.": "已清理 %d 个旧版本。",
    "Failed to delete %d files: %@": "有 %d 个文件删除失败：%@",
    "%d renewal source files were skipped.": "其中 %d 个续签用的文件已跳过。",
    "Including %d signed IPAs installed via enterprise install.": "其中 %d 个已签名包通过企业安装完成。",
    "The source will be removed, along with its cached data and last checked time.": "将删除该源，同时清除它的缓存与上次检查时间。",
    "No old versions to clean up.": "没有可清理的旧版本。",
    "%d files skipped (in use or needed for renewal).": "%d 个文件已跳过（正在使用或续签需要）。",
    "%d files couldn't be deleted: %@": "%d 个文件删不掉：%@",
    "上次巡检：%@": "上次巡检：%@",
    "Checked just now": "刚刚检查过",
    "Checked %d minutes ago": "%d 分钟前检查过",
    "Checked %d hours ago": "%d 小时前检查过",
    "Checked %d days ago": "%d 天前检查过",
    "Pairing file installed into %@, but couldn't be written into %@.": "配对文件已写入 %@，但没能写入 %@。",

    // 0.9.164
    "Loop route": "循环播放路线",
    "Newer than installed %@": "比已装的 %@ 更新",
    "Older than installed %@": "比已装的 %@ 更旧",
    "Same as installed %@": "与已装的 %@ 相同",
    "Show in Downloads": "在下载里查看",
    "Timed out waiting for the install slot — the download was discarded. Try again.": "等待安装位超时，已下载的文件已删除，请再试一次。",
    "Still installing — check the Install page for progress.": "仍在安装——去安装页查看进度。",
    "Installing — tap to cancel": "正在安装——点按可取消",

    // 0.9.166
    "All": "全部",
    "Succeeded": "成功",
    "Restore real location when done": "结束时恢复真实位置",
    "移动“%@”？": "移动“%@”？",
    "This is the IPA on the Install tab. Moving it empties that slot — install it from its new folder instead.": "这是安装页上的 IPA。移走后那个槽位就空了——请从它所在的新文件夹安装。",
    "Move": "移动",
    "其中 %d 个因拒绝降级而跳过。": "其中 %d 个因拒绝降级而跳过。",

    // 0.9.167
    "Folder": "文件夹",
    "Export history": "导出历史",
    "No files match the current filter.": "没有符合筛选的文件。",

    // 0.9.174
    "Retry all": "全部重试",
    "Skip": "跳过",
    "Clear all": "全部清除",
    "Clear all failed downloads?": "清除全部失败的下载？",
    "全部更新进行中，等它跑完再安装。": "全部更新进行中，等它跑完再安装。",
    "其中 %d 个已跳过。": "其中 %d 个已跳过。",

    // 0.9.178
    "从未巡检": "从未巡检",
    "上次自动续签：%@": "上次自动续签：%@",

    // 0.9.179
    "Choose how to sign": "选择签名方式",
    "Enterprise signing keeps the Bundle ID unchanged.": "企业证书签名不改 Bundle ID。",
    "Apple ID signing changes the Bundle ID to “original ID.team ID”, so it installs as a second icon.": "Apple ID 签名会把 Bundle ID 改成“原 ID.团队号”，装出第二个图标。",
    "Update to %@ · %@": "更新到 %@ · %@",

    // 0.9.182
    "从未自动续签": "从未自动续签",
    "粘贴": "粘贴",
    "Recent links": "最近链接",
    "Clear recent links": "清除最近链接",
    "Copy Bundle ID": "复制 Bundle ID",

    // 0.9.187: Files page search placeholder + others/system file groups.
    "搜索文件名 / App 名 / Bundle ID": "搜索文件名 / App 名 / Bundle ID",
    "系统文件": "系统文件",
    "其他文件": "其他文件",

    // MARK: - Mobile Data Mode (beta)

    "Next, SideInstaller signs in to Apple, downloads the app and has Apple sign it, which needs the internet.":
        "接下来，SideInstaller 要登录 Apple、下载 App 并让 Apple 签名，这些都需要联网。",
    "Next, SideInstaller signs in to Apple, which needs the internet.":
        "接下来，SideInstaller 要登录 Apple，这需要联网。",
    "Next, Apple signs the app, which needs the internet.":
        "接下来要由 Apple 为 App 签名，这需要联网。",
    "Next, SideInstaller downloads the developer disk image, which needs the internet.":
        "接下来，SideInstaller 要下载开发者磁盘映像，这需要联网。",
    "Next, Apple signs the developer disk image for this iPhone, which needs the internet.":
        "接下来要由 Apple 为这台 iPhone 签名开发者磁盘映像，这需要联网。",
    "Try Mobile Data Mode?":
        "试试蜂窝数据模式？",
    "This iPhone is on mobile data, not Wi-Fi, and iOS doesn't accept new connections from LocalDevVPN then.":
        "这台 iPhone 正在使用蜂窝数据而不是 Wi-Fi，此时 iOS 不接受来自 LocalDevVPN 的新连接。",
    "Mobile Data Mode works around that with Airplane Mode: you turn it on while SideInstaller connects, and off again when SideInstaller needs the internet. SideInstaller tells you when.":
        "蜂窝数据模式借助飞行模式绕过这个限制：SideInstaller 连接时打开飞行模式，需要联网时再关闭。SideInstaller 会告诉你什么时候操作。",
    "Wi-Fi is the stable way, and the safer one. To use it, turn on Wi-Fi and try again.":
        "Wi-Fi 是稳定的方式，也更安全。要使用它，请打开 Wi-Fi 后重试。",
    "Try Mobile Data Mode":
        "试用蜂窝数据模式",
    "Use Wi-Fi Instead":
        "改用 Wi-Fi",
    "Turn on Airplane Mode":
        "打开飞行模式",
    "The connection SideInstaller kept has closed, so it needs a new one.":
        "SideInstaller 保留的连接已关闭，需要建立新的连接。",
    "Open Control Center: swipe down from the top-right corner of the screen.":
        "打开控制中心：从屏幕右上角向下轻扫。",
    "Tap Airplane Mode to turn it on. Leave Wi-Fi off and LocalDevVPN connected.":
        "轻点飞行模式将它打开。保持 Wi-Fi 关闭，LocalDevVPN 保持连接。",
    "Come back to SideInstaller. It carries on by itself.":
        "回到 SideInstaller，它会自行继续。",
    "Then pair this iPhone with SideInstaller in Settings, as usual.":
        "然后像平常一样，在设置中将这台 iPhone 与 SideInstaller 配对。",
    "Connecting in Airplane Mode":
        "正在飞行模式下连接",
    "Keep Airplane Mode on until SideInstaller asks you to turn it off.":
        "保持飞行模式打开，直到 SideInstaller 提示你关闭。",
    "Turn off Airplane Mode":
        "关闭飞行模式",
    "SideInstaller is connected, and keeps its connection once mobile data is back.":
        "SideInstaller 已连接，蜂窝数据恢复后也会保持连接。",
    "Open Control Center again.":
        "再次打开控制中心。",
    "Tap Airplane Mode to turn it off.":
        "轻点飞行模式将它关闭。",
    "Come back to SideInstaller. It carries on once mobile data is back.":
        "回到 SideInstaller，蜂窝数据恢复后它会继续。",
    "You can turn off Airplane Mode":
        "可以关闭飞行模式了",
    "SideInstaller is done with Airplane Mode for now, and keeps its connection for what you do next. Turn Airplane Mode off whenever you like.":
        "SideInstaller 目前不再需要飞行模式，并会为你接下来的操作保持连接。你可以随时关闭飞行模式。",
    "Waiting for Airplane Mode…":
        "正在等待飞行模式…",
    "Airplane Mode is on, but LocalDevVPN isn't connected. Open it and connect it again.":
        "飞行模式已打开，但 LocalDevVPN 没有连接。请打开它并重新连接。",
    "Waiting for mobile data…":
        "正在等待蜂窝数据…",
    // 0.9.195: cellular-install dial wait / pre-sign link check.
    "Waiting for the device pairing port…":
        "正在等设备配对端口…",
    "Install failed — see the steps below.":
        "安装失败，见下方步骤",
    "The device link dropped before signing, and re-dialling it failed (%@). Signing didn't start.":
        "设备连接在签名前断了，重新拨号失败（%@）。签名尚未开始。",
    "This iPhone is on mobile data. Continue in SideInstaller to use Mobile Data Mode.":
        "这台 iPhone 正在使用蜂窝数据。在 SideInstaller 中继续以使用蜂窝数据模式。",
    "Mobile data":
        "蜂窝数据",
    "Mobile Data Mode":
        "蜂窝数据模式",
    "Import a GPX, KML or GeoJSON file, or a list of coordinates, and the device moves along it at the speed you pick. When it ends, the device stays at its last point, unless restoring the real location when done is on.":
        "导入 GPX、KML 或 GeoJSON 文件，或一份坐标列表，设备就会按你选的速度沿路线移动。走完后停在最后一个点，除非你开了完成后恢复真实位置。",
    "Refresh location service": "刷新定位服务",
    "Refreshing… %ds": "正在刷新…%d秒",
    "Location refresh timed out — the session may have closed. Try again.": "刷新定位超时，会话可能已断开，请重试。",
    "No simulated location to refresh yet — set one first.": "还没有可刷新的模拟位置，请先设置一个。",
    // 0.9.197: self-update exit note + landed/failed report; duplicate
    // cleanup now groups by bundle ID (duplicates vs old versions).
    "The app will quit once while updating — that's normal. Reopen it afterwards and you'll be on the new version.": "更新时会退出一次，属正常，装完重新打开就是新版。",
    "Updated to %@ — you're on the latest version.": "已更新到 %@，现在就是最新版。",
    "Self-update to %@ didn't finish — tap Check for updates to try again.": "自更新到 %@ 没完成，点“检查更新”再试一次。",
    "Found %d duplicate groups and %d old-version groups. %d old copies will be deleted. The newest version in each group is kept. This can't be undone.": "发现 %d 组重复包和 %d 组旧版本，共 %d 个旧包将被删除，每组保留最新版本，此操作无法撤销。",
    "Clean up old copies (%d)": "清理旧包（%d）",
    "Cleaned up %d old copies.": "已清理 %d 个旧包。",
    "Clean up duplicates & old versions": "清理重复与旧版本",

    // MARK: - 0.9.201

    "Signing settings": "签名设置",
    "App name": "App 名字",
    "Icon": "图标",
    "Manage certificates": "管理证书",
    "Deactivated": "已停用",
    "Deactivate": "停用",
    "Deactivate %@?": "停用 %@？",
    "Restore": "恢复",
    "Delete backup": "删除备份",
    "Its data will be backed up first, then the app is removed to free its slot.": "先备份它的数据，再卸载以腾出位置。",
    "The IPA for this app is no longer in the file library.": "这个 App 的 IPA 已不在文件库里。",
    "Import failed.": "导入失败。",
    "Install failed.": "安装失败。",
    "The backup is deleted and the app's data can't be recovered.": "备份删掉后，这个 App 的数据就找不回来了。",
    "Apple returned a provisioning profile that is already expired.": "苹果返回的描述文件已经过期了。",
    "Profile fetch failed: %@": "拉取描述文件失败：%@",
    "Replacing %@'s profile as %@": "正在以 %@ 的身份更换 %@ 的描述文件",
    "Replacing %@'s profile": "正在更换 %@ 的描述文件",
    "Retry failed (%d)": "仅重试失败的 %d 个",
    "Renewal source: %@": "续签源：%@",
    "正在等隧道接通…": "正在等隧道接通…",
    "已接通": "已接通",
    "已安装，未接通": "已安装，未接通",
    "未安装": "未安装",
    "重新探测": "重新探测",
    "上次探测": "上次探测",
    "Not modified": "未修改",
    "Modified": "已修改",
    "Blue": "蓝色",
    "Purple": "紫色",
    "Teal": "青色",
    "Green": "绿色",
    "Orange": "橙色",
    "Network": "网络",
    "Signing": "签名",
    "Device status": "设备状态",
    "Not imported": "未导入",
    "Auto pairing": "自动配对",
    "Built-in tunnel not started": "内置隧道未启动",
    "LocalDevVPN not connected": "LocalDevVPN 未接通",
    "Not signed in": "未登录",
]


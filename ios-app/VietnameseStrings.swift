import Foundation

/// Vietnamese translations (same rules as `spanishStrings`). The Install tab is
/// "Cài ứng dụng" because "Cài đặt" means Settings. Nouns don't inflect for
/// number, so singular and plural app-count strings are the same.

let vietnameseStrings: [String: String] = [

    // MARK: - Shared

    "Cancel": "Hủy",
    "Copy": "Sao chép",
    "Copy logs": "Sao chép nhật ký",
    "Email": "Email",
    "Password": "Mật khẩu",
    "Install": "Cài ứng dụng",
    "Installing": "Đang cài đặt",
    "Cancelling": "Đang hủy",
    "Installed": "Đã cài đặt",
    "Something went wrong": "Đã xảy ra lỗi",
    "an app by Frizzle": "một ứng dụng của Frizzle",
    "device": "thiết bị",

    // MARK: - Welcome

    "I have accepted the": "Tôi đã chấp nhận",
    "Start": "Bắt đầu",

    // Pre-iOS 27: the pairing file has to be imported

    "You'll need a pairing file": "Bạn sẽ cần một tệp ghép nối",
    "This iPhone runs iOS %@. Only iOS %@ can pair with itself, so you'll have to make a pairing file on a computer — with jitterbugpair or pymobiledevice3 — and import it in the app. SideInstaller walks you through it.":
        "iPhone này chạy iOS %@. Chỉ iOS %@ mới tự ghép nối được, nên bạn phải tạo tệp ghép nối trên máy tính — bằng jitterbugpair hoặc pymobiledevice3 — rồi nhập vào ứng dụng. SideInstaller sẽ hướng dẫn bạn từng bước.",

    // iOS 27 runs on this iPhone: recommended at setup

    "Update to iOS %@": "Cập nhật lên iOS %@",
    "This iPhone can run iOS %@, where SideInstaller works without a computer: the iPhone pairs with itself, so there's no pairing file to make. Update in Settings › General › Software Update.":
        "iPhone này có thể chạy iOS %@. Trên phiên bản đó, SideInstaller hoạt động mà không cần máy tính: iPhone tự ghép nối, nên không phải tạo tệp ghép nối. Cập nhật trong Cài đặt › Cài đặt chung › Cập nhật phần mềm.",
    "OK": "OK",

    // MARK: - Account setup & Settings › Account

    "Sign in with your Apple ID": "Đăng nhập bằng Apple ID của bạn",
    "Don't worry, these are stored locally":
        "Đừng lo, những thông tin này chỉ được lưu trên máy",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in.":
        "Được lưu trong keychain của iPhone này và chỉ gửi cho Apple khi đăng nhập.",
    "Continue": "Tiếp tục",
    "Set this up later": "Thiết lập sau",
    "Add Apple ID": "Thêm Apple ID",
    "Edit Apple ID": "Sửa Apple ID",
    "Save": "Lưu",
    "Enter the password again to save this Apple ID.": "Nhập lại mật khẩu để lưu Apple ID này.",
    "Account": "Tài khoản",
    "In use": "Đang dùng",
    "The Apple ID can't be changed while an app is being installed or refreshed.":
        "Không thể đổi Apple ID khi đang cài đặt hoặc gia hạn ứng dụng.",
    "Edit": "Sửa",
    "Remove": "Xóa",
    "No Apple ID saved yet. Add one and SideInstaller will use it for every sign-in.":
        "Chưa lưu Apple ID nào. Thêm một tài khoản và SideInstaller sẽ dùng nó cho mọi lần đăng nhập.",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in. Swipe a row to edit its password or remove it.":
        "Được lưu trong keychain của iPhone này và chỉ gửi cho Apple khi đăng nhập. Vuốt một hàng để sửa mật khẩu hoặc xóa.",
    "Remove this Apple ID?": "Xóa Apple ID này?",
    "“%@” and its saved password will be deleted from this iPhone. Nothing changes on your Apple account.":
        "“%@” và mật khẩu đã lưu sẽ bị xóa khỏi iPhone này. Tài khoản Apple của bạn không thay đổi.",
    "This iPhone's keychain refused to store the password (error %d), so it's kept only until SideInstaller quits.":
        "Keychain của iPhone này từ chối lưu mật khẩu (lỗi %d), nên mật khẩu chỉ được giữ đến khi thoát SideInstaller.",
    "No Apple ID saved. Add one in Settings › Account.":
        "Chưa lưu Apple ID nào. Hãy thêm một tài khoản trong Cài đặt › Tài khoản.",

    "Add your Apple ID": "Thêm Apple ID của bạn",
    "Open Settings with the gear at the top right.":
        "Mở Cài đặt bằng biểu tượng bánh răng ở góc trên bên phải.",
    "Under Account, tap “Add Apple ID” and enter your email and password.":
        "Trong mục Tài khoản, chạm “Thêm Apple ID” rồi nhập email và mật khẩu của bạn.",

    // MARK: - Tabs, Tools menu & two-factor prompt

    "Tools": "Công cụ",

    // MARK: - Tabs & two-factor prompt

    "Pairing": "Ghép nối",
    "Certificates": "Chứng chỉ",
    "Two-Factor Code": "Mã xác minh",
    "6-digit code": "Mã gồm 6 chữ số",
    "Submit": "Gửi",
    "Enter the code Apple just sent to your trusted device.":
        "Nhập mã mà Apple vừa gửi đến thiết bị tin cậy của bạn.",
    "Enter the code Apple texted to %@.":
        "Nhập mã Apple đã nhắn tin đến %@.",
    "Enter the code Apple texted to your phone.":
        "Nhập mã Apple đã nhắn tin đến điện thoại của bạn.",
    "Apple is calling %@. Enter the code you hear.":
        "Apple đang gọi đến %@. Hãy nhập mã bạn nghe được.",
    "Apple is calling your phone. Enter the code you hear.":
        "Apple đang gọi đến điện thoại của bạn. Hãy nhập mã bạn nghe được.",
    "Choose how Apple should send your verification code.":
        "Chọn cách Apple gửi mã xác minh cho bạn.",
    "Choose How to Get a Code":
        "Chọn cách nhận mã",
    "Verify":
        "Xác minh",
    "Didn't get it?":
        "Không nhận được?",
    "Send a new code to my devices":
        "Gửi mã mới đến thiết bị của tôi",
    "Text me a new code":
        "Nhắn tin cho tôi mã mới",
    "Call me again":
        "Gọi lại cho tôi",
    "Send a code to my Apple devices":
        "Gửi mã đến thiết bị Apple của tôi",
    "Text %@":
        "Nhắn tin đến %@",
    "Call %@":
        "Gọi %@",
    "Checking the code…":
        "Đang kiểm tra mã…",
    "Requesting a new code…":
        "Đang yêu cầu mã mới…",
    "Sending a code to your devices…":
        "Đang gửi mã đến thiết bị của bạn…",
    "Texting a code to %@…":
        "Đang nhắn mã đến %@…",
    "Calling %@…":
        "Đang gọi %@…",

    // MARK: - Install tab

    "Update available": "Đã có bản cập nhật",
    "SideInstaller %@ is available — you're on %@.":
        "Đã có SideInstaller %@ — bạn đang dùng bản %@.",
    "Get the latest version": "Tải phiên bản mới nhất",

    // Release notes (About, the update banner's "What's new")

    "Release notes": "Ghi chú phát hành",
    "What changed in each version, from GitHub.": "Những thay đổi trong từng phiên bản, lấy từ GitHub.",
    "New": "Mới",
    "No notes for this version.": "Không có ghi chú cho phiên bản này.",
    "View on GitHub": "Xem trên GitHub",
    "Open on GitHub": "Mở trên GitHub",
    "Couldn't load the release notes. Check your connection and try again.":
        "Không thể tải ghi chú phát hành. Hãy kiểm tra kết nối và thử lại.",
    "GitHub is limiting requests from this network. Try again in a few minutes.":
        "GitHub đang giới hạn yêu cầu từ mạng này. Hãy thử lại sau vài phút.",

    "From the website": "Từ trang web",
    "Sign it with your Apple ID": "Ký bằng Apple ID của bạn",
    "Install it in LiveContainer": "Cài vào LiveContainer",
    "LiveContainer isn't installed on this iPhone.": "LiveContainer chưa được cài trên iPhone này.",
    "Release": "Kênh",
    "Reinstall": "Cài đặt lại",
    "Install %@": "Cài đặt %@",
    "Custom .ipa": "IPA tùy chọn",
    "Import .ipa": "Nhập .ipa",
    "Importing…": "Đang nhập…",
    "Replace": "Thay",
    "or": "hoặc",
    "Paste a download link": "Dán liên kết tải xuống",
    "SideInstaller recognizes this as %@ and sets it up just like its own download.":
        "SideInstaller nhận ra đây là %@ và thiết lập nó y như bản tự tải về.",
    "Downloading… %d%%": "Đang tải… %d%%",
    "Downloading… %@": "Đang tải… %@",
    "iOS %@ required": "Yêu cầu iOS %@",
    "This iPhone runs iOS %@, which SideInstaller can't install on. Update to iOS %@ or later in Settings › General › Software Update.":
        "iPhone này đang chạy iOS %@, SideInstaller không thể cài đặt trên phiên bản đó. Cập nhật lên iOS %@ trở lên trong Cài đặt › Cài đặt chung › Cập nhật phần mềm.",
    "Pairing code": "Mã ghép nối",
    "Type this into the prompt in Settings.":
        "Nhập mã này vào hộp thoại trong Cài đặt.",
    "Install stopped": "Đã dừng cài đặt",
    "Close": "Đóng",
    "Yes": "Có",
    "No": "Không",
    "Closing this popup will end the process. Are you sure?":
        "Đóng cửa sổ này sẽ dừng quá trình. Bạn có chắc không?",
    "Cancel the install?": "Hủy cài đặt?",
    "Success: last steps": "Thành công: các bước cuối",
    "Action needed": "Cần thao tác",
    "Step %@ of %@": "Bước %@ trên %@",
    "Show all steps": "Hiện tất cả các bước",
    "Show fewer steps": "Ẩn bớt các bước",

    // MARK: - LocalDevVPN

    "LocalDevVPN isn't connected. Connect it, then try again.":
        "LocalDevVPN chưa được kết nối. Hãy kết nối rồi thử lại.",

    // MARK: - Install steps

    "Check the connection": "Kiểm tra kết nối",
    "Get pairing file": "Lấy tệp ghép nối",
    "Open the device link": "Mở liên kết tới thiết bị",
    "Sign in to Apple ID": "Đăng nhập Apple ID",
    "Download %@": "Tải %@",
    "Use your imported IPA": "Dùng IPA đã nhập",
    "Use a custom .ipa instead": "Dùng tệp .ipa tùy chỉnh",
    "Pick an .ipa to install.": "Hãy chọn tệp .ipa cần cài.",
    "Signed with the Apple ID and installed as it is, without a pairing file.": "Được ký bằng Apple ID và cài nguyên trạng, không kèm tệp ghép nối.",
    "Open %@.": "Mở %@.",
    "Sign the app": "Ký ứng dụng",
    "Finish setup": "Hoàn tất thiết lập",

    // MARK: - Pairing tab

    "Pairing file ready": "Tệp ghép nối đã sẵn sàng",
    "No pairing file": "Chưa có tệp ghép nối",
    "Pairing file": "Tệp ghép nối",
    "Pairing…": "Đang ghép nối…",
    "Regenerate": "Tạo lại",
    "Generate pairing file": "Tạo tệp ghép nối",
    "Export pairing file": "Xuất tệp ghép nối",
    "Pair in Settings": "Ghép nối trong Cài đặt",
    "Install into an app": "Cài vào một ứng dụng",
    "Scanning": "Đang quét",
    "Rescan apps": "Quét lại ứng dụng",
    "Scan installed apps": "Quét ứng dụng đã cài",
    "%d supported app installed": "Đã cài %d ứng dụng được hỗ trợ",
    "%d supported apps installed": "Đã cài %d ứng dụng được hỗ trợ",
    "No supported apps found": "Không tìm thấy ứng dụng được hỗ trợ",
    "Install an app like SideStore, StikDebug, or Feather first, then rescan.":
        "Cài trước một ứng dụng như SideStore, StikDebug hoặc Feather, rồi quét lại.",
    "Install pairing": "Cài tệp ghép nối",
    "Pairing file ready. You can export it or install it into an app below.":
        "Tệp ghép nối đã sẵn sàng. Bạn có thể xuất tệp hoặc cài vào một ứng dụng bên dưới.",
    "Pairing file installed into %@.": "Đã cài tệp ghép nối vào %@.",
    "Install pairing into all apps": "Cài tệp ghép nối vào tất cả ứng dụng",
    "Installing into all apps": "Đang cài vào tất cả ứng dụng",
    "Pairing file installed into all %d apps.": "Đã cài tệp ghép nối vào cả %d ứng dụng.",
    "Couldn't write into %@.": "Không thể ghi vào %@.",
    "Couldn't write into %@. The pairing file went into %@.":
        "Không thể ghi vào %@. Đã cài tệp ghép nối vào %@.",
    "The %@ record isn't a plist dictionary.": "Bản ghi %@ không phải là từ điển plist.",

    // Importing a pairing file (required below iOS 27, under Advanced from 27)

    "Import pairing file": "Nhập tệp ghép nối",
    "How do I make one?": "Tạo nó như thế nào?",
    "(Optional)": "(Không bắt buộc)",
    "imported pairing file": "đã nhập tệp ghép nối",
    "No pairing file yet — tap “Import pairing file” first.":
        "Chưa có tệp ghép nối — hãy chạm “Nhập tệp ghép nối” trước.",
    "Pairing file missing — import it first.": "Thiếu tệp ghép nối — hãy nhập trước.",
    "%@ isn't a pairing file. Pick the file your computer made — a .mobiledevicepairing or .plist holding this iPhone's pair record.":
        "%@ không phải tệp ghép nối. Hãy chọn tệp máy tính đã tạo — một .mobiledevicepairing hoặc .plist chứa bản ghi ghép nối của iPhone này.",
    "iOS %@ can't create its own pairing file — that needs iOS %@. Import one made on a computer under “Pairing file”, then try again.":
        "iOS %@ không thể tự tạo tệp ghép nối — việc đó cần iOS %@. Hãy nhập một tệp tạo trên máy tính trong mục “Tệp ghép nối” rồi thử lại.",

    // MARK: - Pairing service status

    "not paired": "chưa ghép nối",
    "connected": "đã kết nối",
    "requesting Local Network…": "đang xin quyền Mạng cục bộ…",
    "Local Network denied": "quyền Mạng cục bộ bị từ chối",
    "waiting for device…": "đang chờ thiết bị…",
    "advertising — open Settings › Privacy & Security › Developer Mode":
        "đang phát tín hiệu — mở Cài đặt › Quyền riêng tư & Bảo mật › Chế độ nhà phát triển",
    "enter PIN %@ in Settings": "nhập mã PIN %@ trong Cài đặt",
    "paired: %@ (%dB)": "đã ghép nối: %@ (%d B)",
    "failed: empty pairing file": "lỗi: tệp ghép nối rỗng",
    "failed: %@": "lỗi: %@",
    "Pairing is already in progress.": "Quá trình ghép nối đang diễn ra.",
    "Local Network permission is off. Enable it in Settings › SideInstaller › Local Network, then try again.":
        "Quyền Mạng cục bộ đang tắt. Bật quyền này trong Cài đặt › SideInstaller › Mạng cục bộ rồi thử lại.",
    "Pairing produced an empty file. Make sure you approved the pairing request, then try again.":
        "Quá trình ghép nối tạo ra một tệp rỗng. Kiểm tra xem bạn đã chấp nhận yêu cầu ghép nối chưa, rồi thử lại.",

    // MARK: - Certificates tab

    "Revoke this certificate?": "Thu hồi chứng chỉ này?",
    "Revoke": "Thu hồi",
    "Revoking": "Đang thu hồi",
    "“%@” will be revoked. Apps already signed with it will stop launching on every device. This can't be undone.":
        "“%@” sẽ bị thu hồi. Các ứng dụng đã ký bằng chứng chỉ này sẽ không mở được trên mọi thiết bị. Không thể hoàn tác.",
    "Refreshing": "Đang làm mới",
    "Signing in": "Đang đăng nhập",
    "Refresh": "Làm mới",
    "Load certificates": "Tải danh sách chứng chỉ",
    "%d certificate(s)": "%d chứng chỉ",
    "No certificates": "Không có chứng chỉ",
    "This Apple ID has no development certificates to revoke.":
        "Apple ID này không có chứng chỉ phát triển nào để thu hồi.",
    "Expired": "Đã hết hạn",
    "Expires %@": "Hết hạn ngày %@",
    "Unnamed certificate": "Chứng chỉ không có tên",
    "This certificate has no serial number, so it can't be revoked.":
        "Chứng chỉ này không có số sê-ri nên không thể thu hồi.",

    // Export: the certificate SideInstaller signs with, as a .p12
    "This certificate has no serial number, so it can't be exported.":
        "Chứng chỉ này không có số sê-ri nên không thể xuất.",
    "Only the certificate SideInstaller signs with can be exported: the private key of any other stays on the device that asked Apple for it.":
        "Chỉ có thể xuất chứng chỉ mà SideInstaller dùng để ký: khóa riêng của mọi chứng chỉ khác nằm trên thiết bị đã yêu cầu nó từ Apple.",
    "Couldn't export the certificate: %@": "Không thể xuất chứng chỉ: %@",
    "Export certificate": "Xuất chứng chỉ",
    "Password (optional)": "Mật khẩu (không bắt buộc)",
    "Export": "Xuất",
    "Exporting": "Đang xuất",
    "Saves this certificate and its private key as a .p12 file, for another signing app or a computer to sign with. Choose a password, which you'll need to import the file, or leave it empty: signing apps import it without one, but a Mac won't. Keep the file to yourself.":
        "Lưu chứng chỉ này và khóa riêng của nó thành tệp .p12, để một ứng dụng ký khác hoặc máy tính ký bằng nó. Hãy chọn mật khẩu (bạn sẽ cần nó để nhập tệp) hoặc để trống: các ứng dụng ký nhập được tệp không có mật khẩu, nhưng máy Mac thì không. Đừng đưa tệp cho ai.",
    "SideInstaller can export only the certificate it signs with, and none of these is it: a certificate's private key stays on the device that asked Apple for it.":
        "SideInstaller chỉ có thể xuất chứng chỉ mà nó dùng để ký, và không chứng chỉ nào ở đây là nó: khóa riêng của một chứng chỉ nằm trên thiết bị đã yêu cầu nó từ Apple.",
    "SideInstaller signs with this one": "SideInstaller ký bằng chứng chỉ này",
    "SideInstaller itself is signed with this one": "Chính SideInstaller được ký bằng chứng chỉ này",

    // MARK: - SideStore's certificate (sidestore://certificate)

    "Use SideStore's certificate": "Dùng chứng chỉ của SideStore",
    "Checking the certificate": "Đang kiểm tra chứng chỉ",
    "SideStore opens and sends back its certificate. SideInstaller then signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideStore sẽ mở ra và gửi lại chứng chỉ của nó. Sau đó SideInstaller cũng ký bằng chứng chỉ này, nên với Apple ID miễn phí, không ứng dụng nào phải thu hồi chứng chỉ của ứng dụng kia.",
    "Apple won't issue a second signing certificate for this Apple ID. If you're signed in to SideStore with it, SideInstaller can sign with SideStore's certificate too, and nothing is revoked. Otherwise, revoke the one it has: the install then continues, but it can't be undone.":
        "Apple sẽ không cấp chứng chỉ ký thứ hai cho Apple ID này. Nếu bạn đã đăng nhập SideStore bằng Apple ID này, SideInstaller cũng có thể ký bằng chứng chỉ của SideStore mà không thu hồi gì cả. Nếu chưa, hãy thu hồi chứng chỉ sẵn có: quá trình cài đặt sẽ tiếp tục, nhưng không thể hoàn tác.",
    "If you're signed in to SideStore with this Apple ID, tap “Use SideStore's certificate” above: SideInstaller signs with that one too, and nothing is revoked.":
        "Nếu bạn đã đăng nhập SideStore bằng Apple ID này, hãy chạm “Dùng chứng chỉ của SideStore” ở trên: SideInstaller cũng ký bằng chứng chỉ đó, và không có gì bị thu hồi.",
    "SideInstaller signs with “%@” from now on. Nothing was revoked, so the apps already signed with it keep working.":
        "Từ giờ SideInstaller ký bằng “%@”. Không có gì bị thu hồi, nên các ứng dụng đã được ký bằng chứng chỉ này vẫn hoạt động.",
    "SideInstaller already signs with “%@”.": "SideInstaller đã ký bằng “%@” rồi.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (SideStore may be signed in with a different one). Nothing was changed.":
        "Chứng chỉ đó không thuộc Apple ID này: nó đã bị thu hồi, hoặc thuộc một Apple ID khác (có thể SideStore đang đăng nhập bằng Apple ID khác). Không có gì bị thay đổi.",
    "The certificate siboot left isn't one of this Apple ID's: it has been revoked, or siboot signed in with another Apple ID. Nothing was changed.":
        "Chứng chỉ siboot để lại không thuộc Apple ID này: nó đã bị thu hồi, hoặc siboot đã đăng nhập bằng một Apple ID khác. Không có gì bị thay đổi.",
    "The certificate siboot left couldn't be opened with the password it left. Nothing was changed. Install SideInstaller again with siboot to sign with the same certificate.":
        "Không mở được chứng chỉ siboot để lại bằng mật khẩu nó để lại kèm theo. Không có gì bị thay đổi. Hãy cài lại SideInstaller bằng siboot để ký bằng cùng chứng chỉ đó.",
    "Couldn't use that certificate: %@": "Không thể dùng chứng chỉ đó: %@",
    "SideStore isn't installed on this iPhone, so there's no certificate to get from it.":
        "SideStore chưa được cài trên iPhone này, nên không có chứng chỉ nào để lấy.",
    "SideStore didn't send its certificate. If you haven't signed in to SideStore yet, it has none: sign in there with this Apple ID, then try again.":
        "SideStore không gửi chứng chỉ của nó. Nếu bạn chưa đăng nhập SideStore thì nó chưa có chứng chỉ nào: hãy đăng nhập tại đó bằng Apple ID này, rồi thử lại.",
    "Inside LiveContainer, SideStore can't send its certificate back to SideInstaller, and LiveContainer doesn't hold one yet. In LiveContainer's Settings, tap “Import Certificate From SideStore” (sign in to SideStore first if it has no certificate), then try again here.":
        "Trong LiveContainer, SideStore không thể gửi lại chứng chỉ cho SideInstaller, và LiveContainer cũng chưa có chứng chỉ nào. Trong Settings của LiveContainer, chạm vào “Import Certificate From SideStore” (hãy đăng nhập SideStore trước nếu nó chưa có chứng chỉ), rồi thử lại tại đây.",
    "The certificate LiveContainer holds for SideStore isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed. If SideStore has made a new one since, tap “Refresh Certificate from SideStore” in LiveContainer's Settings, then try again here.":
        "Chứng chỉ mà LiveContainer giữ cho SideStore không thuộc Apple ID này: nó đã bị thu hồi, hoặc thuộc một Apple ID khác. Không có gì bị thay đổi. Nếu từ đó SideStore đã tạo chứng chỉ mới, hãy chạm vào “Refresh Certificate from SideStore” trong Settings của LiveContainer, rồi thử lại tại đây.",
    "SideInstaller takes SideStore's certificate from LiveContainer and signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideInstaller lấy chứng chỉ của SideStore từ LiveContainer và cũng ký bằng chứng chỉ này, nên với Apple ID miễn phí, không ứng dụng nào phải thu hồi chứng chỉ của ứng dụng kia.",
    "Sign with this certificate?": "Ký bằng chứng chỉ này?",
    "A link sent SideInstaller a signing certificate. Only use it if you asked for one: SideInstaller will sign apps with it from now on, in place of its own. It's used only if it's one of your Apple ID's certificates.":
        "Một liên kết đã gửi cho SideInstaller một chứng chỉ ký. Chỉ dùng nếu chính bạn đã yêu cầu: từ giờ SideInstaller sẽ ký ứng dụng bằng chứng chỉ này thay cho chứng chỉ của nó. Chứng chỉ chỉ được dùng nếu là một trong các chứng chỉ của Apple ID của bạn.",
    "Use it": "Dùng",
    "That link was meant to carry a signing certificate, but what it holds can't be read.":
        "Liên kết đó lẽ ra chứa một chứng chỉ ký, nhưng không đọc được nội dung.",

    // MARK: - Location tab

    "Location spoofing": "Giả lập vị trí",
    "Not simulating": "Không mô phỏng",
    "Simulated": "Đã mô phỏng",
    "Pick a place": "Chọn một nơi",
    "Search for a place": "Tìm một địa điểm",
    "Nothing found for “%@”.": "Không tìm thấy kết quả cho “%@”.",
    "Set location": "Đặt vị trí",
    "Downloading the developer disk image… %d%%": "Đang tải ảnh đĩa nhà phát triển… %d%%",
    "Setting": "Đang đặt",
    "Reset to real location": "Trở lại vị trí thật",
    "Some apps can tell": "Một số ứng dụng nhận ra",
    "iOS marks a location set this way as simulated, and any app that asks can see that. Attendance apps, banks and some games may refuse it. SideInstaller can't hide the mark: to use one of them, reset to the real location first, then open it again.":
        "iOS đánh dấu vị trí được đặt theo cách này là mô phỏng, và mọi ứng dụng kiểm tra đều thấy được. Ứng dụng chấm công, ngân hàng và một số trò chơi có thể từ chối vị trí đó. SideInstaller không thể ẩn dấu này: để dùng một trong số đó, hãy trở lại vị trí thật trước rồi mở lại ứng dụng.",
    "Location set to %@.": "Đã đặt vị trí thành %@.",
    "Location reset. The device is using its own again.":
        "Đã đặt lại vị trí. Thiết bị dùng lại vị trí của chính nó.",
    "That isn't a valid coordinate.": "Tọa độ đó không hợp lệ.",
    "Location session closed — set it up again.": "Phiên vị trí đã đóng — hãy thiết lập lại.",
    "Downloading %@ failed (HTTP %d).": "Tải %@ thất bại (HTTP %d).",
    "Couldn't build the download URL for %@.": "Không thể tạo URL tải cho %@.",

    // Location › saved places and GPX routes.
    "Saved places": "Địa điểm đã lưu",
    "Save this place": "Lưu địa điểm này",
    "Rename this place": "Đổi tên địa điểm này",
    "Rename": "Đổi tên",
    "Name": "Tên",
    "Show on map": "Xem trên bản đồ",
    "Tap Save under the map to keep the spot under the pin. Tapping a saved place sets it straight away.":
        "Chạm Lưu bên dưới bản đồ để giữ lại điểm dưới ghim. Chạm vào một địa điểm đã lưu để đặt ngay.",
    "Play a GPX route": "Phát lộ trình GPX",
    "Import a GPX, KML or GeoJSON file, or a list of coordinates, and the device moves along it at the speed you pick, then stays at its last point.":
        "Nhập tệp GPX, KML hoặc GeoJSON, hoặc một danh sách tọa độ, và thiết bị sẽ di chuyển theo nó với tốc độ bạn chọn, rồi dừng ở điểm cuối.",
    "Import GPX file": "Nhập tệp GPX",
    "Couldn't read %@ as a GPX file.": "Không thể đọc %@ dưới dạng tệp GPX.",
    "Couldn't read %@ as a route. Import a GPX, KML or GeoJSON file, or one with a latitude and longitude on each line.":
        "Không thể đọc %@ dưới dạng tuyến đường. Hãy nhập tệp GPX, KML hoặc GeoJSON, hoặc tệp có vĩ độ và kinh độ trên mỗi dòng.",
    "%@ has no track, route or waypoints in it.": "%@ không có track, route hay waypoint nào.",
    "As recorded": "Như đã ghi",
    "Walk": "Đi bộ",
    "Cycle": "Đạp xe",
    "Drive": "Lái xe",
    "Speed": "Tốc độ",
    "Play route": "Phát lộ trình",
    "Playing route · %d%%": "Đang phát lộ trình · %d%%",
    "Route paused · %d%%": "Đã tạm dừng lộ trình · %d%%",
    "Pause": "Tạm dừng",
    "Resume": "Tiếp tục",
    "At the end": "Khi đến cuối",
    "Stay there": "Ở lại đó",
    "Start again": "Bắt đầu lại",
    "Go back to the real location": "Trở lại vị trí thật",
    "Stop here": "Dừng tại đây",
    "%@ of %@": "%@ / %@",
    "Route finished. The device stays at its last point.":
        "Đã hết lộ trình. Thiết bị ở lại điểm cuối.",
    "Route stopped. The device stays where it got to.":
        "Đã dừng lộ trình. Thiết bị ở lại vị trí đã đến.",
    "Route playback stopped: %@": "Đã dừng phát lộ trình: %@",
    // Location › planned routes (OpenStreetMap).
    "Add stop": "Thêm điểm dừng",
    "Add as stop": "Thêm làm điểm dừng",
    "Plan a route": "Lập lộ trình",
    "Travel by": "Phương tiện",
    "Goes along each street at its speed limit, from OpenStreetMap. A street without one mapped gets the usual limit for its kind of road.":
        "Đi trên mỗi con đường đúng giới hạn tốc độ của nó, theo OpenStreetMap. Đường chưa có giới hạn trên bản đồ sẽ dùng giới hạn thường gặp của loại đường đó.",
    "Rides streets and paths a bike can take, at a cycling pace.":
        "Đi trên các đường phố và lối đi mà xe đạp đi được, với tốc độ đạp xe.",
    "Walks streets and paths at a walking pace.":
        "Đi trên các đường phố và lối đi, với tốc độ đi bộ.",
    "Start where the device is": "Bắt đầu từ vị trí của thiết bị",
    "Move the map so the pin is on a place, then tap Add stop. Add as many as you like: the route goes to each in order.":
        "Di chuyển bản đồ để ghim nằm trên một địa điểm, rồi chạm Thêm điểm dừng. Thêm bao nhiêu cũng được: lộ trình sẽ đi qua từng điểm theo thứ tự.",
    "The device's location": "Vị trí của thiết bị",
    "Stop %d": "Điểm dừng %d",
    "Clear stops": "Xóa các điểm dừng",
    "Move up": "Chuyển lên",
    "Move down": "Chuyển xuống",
    "Find route": "Tìm lộ trình",
    "Finding route": "Đang tìm lộ trình",
    "Add one more stop to plan a route.": "Thêm một điểm dừng nữa để lập lộ trình.",
    "Routes from OpenStreetMap, © OpenStreetMap contributors":
        "Lộ trình từ OpenStreetMap, © những người đóng góp OpenStreetMap",
    "Speed limits are mapped for all of it.":
        "Toàn bộ lộ trình đều có giới hạn tốc độ trên bản đồ.",
    "Speed limits are mapped for %d%% of it; the rest is estimated.":
        "%d%% lộ trình có giới hạn tốc độ trên bản đồ; phần còn lại là ước tính.",
    "Average %@": "Trung bình %@",
    "Speed limit %@": "Giới hạn tốc độ %@",
    "No speed limit · going %@": "Không giới hạn tốc độ · đang đi %@",
    "No limit mapped · going %@": "Chưa có giới hạn trên bản đồ · đang đi %@",
    "Going %@": "Đang đi %@",
    "No street name": "Đường không tên",
    "Estimated speed limit %@": "Giới hạn tốc độ ước tính %@",
    "No speed limit": "Không giới hạn tốc độ",
    "No route found between these stops. Move them onto roads or paths, or travel another way.":
        "Không tìm thấy lộ trình giữa các điểm dừng này. Hãy dời chúng lên đường hoặc lối đi, hoặc chọn phương tiện khác.",
    "A stop is too far from any road or path. Move it closer and try again.":
        "Một điểm dừng ở quá xa mọi con đường hoặc lối đi. Hãy dời nó lại gần hơn rồi thử lại.",
    "Too many stops for the route server. Take some out and try again.":
        "Quá nhiều điểm dừng cho máy chủ lộ trình. Hãy bớt vài điểm rồi thử lại.",
    "That route is too long for the route server. Make it shorter, or split it up.":
        "Lộ trình này quá dài cho máy chủ lộ trình. Hãy rút ngắn hoặc chia nhỏ nó.",
    "The route server is busy. Try again in a minute.":
        "Máy chủ lộ trình đang bận. Hãy thử lại sau một phút.",
    "The route server couldn't plan this route (%@).":
        "Máy chủ lộ trình không lập được lộ trình này (%@).",

    // MARK: - Entitlements tab

    "Entitlements": "Quyền",
    "Load apps": "Tải danh sách ứng dụng",
    "%d App ID": "%d App ID",
    "%d App IDs": "%d App ID",
    "No App IDs": "Không có App ID",
    "This Apple ID hasn't registered any apps yet. Install something with SideInstaller first, then come back.":
        "Apple ID này chưa đăng ký ứng dụng nào. Hãy cài một ứng dụng bằng SideInstaller rồi quay lại.",
    "Memory and performance": "Bộ nhớ và hiệu năng",
    "Other free capabilities": "Các khả năng miễn phí khác",
    "Beta": "Beta",
    "Recommended": "Khuyến nghị",
    "Select all": "Chọn tất cả",
    "None": "Không chọn",
    "Value|None": "Không có",
    "Enable %d selected": "Bật %d mục đã chọn",
    "Asking Apple": "Đang hỏi Apple",
    "%d of %d enabled": "Đã bật %d trong %d",
    "Install the app again for these to take effect.":
        "Cài lại ứng dụng để các quyền có hiệu lực.",

    // MARK: - Sideloaded apps tab

    "Sideloaded apps": "Ứng dụng sideload",
    "Reading the device": "Đang đọc thiết bị",

    // Refresh all: signing the installed apps again.
    "iOS %@ isn't supported — SideInstaller needs iOS %@ or later.":
        "iOS %@ không được hỗ trợ — SideInstaller cần iOS %@ trở lên.",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). Under Tools › Certificates, use SideStore's certificate or revoke that one, then refresh again.":
        "Apple không cấp chứng chỉ ký cho Apple ID này: nó báo rằng đã có một chứng chỉ (lỗi 7460). Trong Công cụ › Chứng chỉ, hãy dùng chứng chỉ của SideStore hoặc thu hồi chứng chỉ đó, rồi gia hạn lại.",
    "An install is already running. Wait for it to finish, then refresh.":
        "Đang có một lượt cài đặt chạy. Hãy đợi xong rồi gia hạn.",
    "Getting ready": "Đang chuẩn bị",
    "Stopping after this app": "Sẽ dừng sau ứng dụng này",
    "Refreshing %@": "Đang gia hạn %@",
    "Signed by team %@, not the one you're signed in as — refreshing it here would install a second copy.":
        "Được ký bởi nhóm %@, không phải nhóm bạn đang đăng nhập — gia hạn ở đây sẽ cài thêm một bản thứ hai.",
    "Refreshed. Its seven days start again now.":
        "Đã gia hạn. Bảy ngày bắt đầu lại từ bây giờ.",
    "Nothing was refreshed.": "Không có ứng dụng nào được gia hạn.",
    "Refreshed %d of %d apps.": "Đã gia hạn %d trong %d ứng dụng.",
    "Refresh all apps?": "Gia hạn tất cả ứng dụng?",
    "Refresh all": "Gia hạn tất cả",
    "My apps|Refresh": "Gia hạn",
    "%@ will be signed again with your Apple ID and installed over the copy on this device. It keeps its data, and its seven days start over.":
        "%@ sẽ được ký lại bằng Apple ID của bạn và cài đè lên bản đang có trên thiết bị này. Ứng dụng giữ nguyên dữ liệu, và bảy ngày bắt đầu lại.",
    "%d apps will be signed again with your Apple ID and installed over the copies on this device. They keep their data, and their seven days start over.":
        "%d ứng dụng sẽ được ký lại bằng Apple ID của bạn và cài đè lên các bản đang có trên thiết bị này. Chúng giữ nguyên dữ liệu, và bảy ngày bắt đầu lại.",
    "%@ will get a new provisioning profile from Apple, so its seven days start over. If that isn't enough, it's signed and installed again. It keeps its data.":
        "%@ sẽ nhận một hồ sơ cấp phép mới từ Apple, và bảy ngày bắt đầu lại. Nếu chưa đủ, ứng dụng sẽ được ký và cài đặt lại. Ứng dụng giữ nguyên dữ liệu.",
    "%d apps will get new provisioning profiles from Apple, so their seven days start over. Where that isn't enough, the app is signed and installed again. They keep their data.":
        "%d ứng dụng sẽ nhận hồ sơ cấp phép mới từ Apple, và bảy ngày bắt đầu lại. Ứng dụng nào chưa đủ sẽ được ký và cài đặt lại. Chúng giữ nguyên dữ liệu.",
    "%@ will be signed again with your certificate and installed over the copy on this device. It keeps its data.":
        "%@ sẽ được ký lại bằng chứng chỉ của bạn và cài đè lên bản đang có trên thiết bị này. Ứng dụng giữ nguyên dữ liệu.",
    "%d apps will be signed again with your certificate and installed over the copies on this device. They keep their data.":
        "%d ứng dụng sẽ được ký lại bằng chứng chỉ của bạn và cài đè lên các bản đang có trên thiết bị này. Chúng giữ nguyên dữ liệu.",
    "%d app can be refreshed from this page.":
        "%d ứng dụng có thể được gia hạn từ trang này.",
    "%d apps can be refreshed from this page.":
        "%d ứng dụng có thể được gia hạn từ trang này.",
    "Reload": "Tải lại",
    "Waiting": "Đang chờ",
    "In progress": "Đang chạy",
    "Failed": "Thất bại",
    "%d app here has no IPA in SideInstaller, so it can't be refreshed from this page. Refresh it in whatever installed it, or import its .ipa first.":
        "%d ứng dụng ở đây không có tệp IPA trong SideInstaller nên không thể gia hạn từ trang này. Hãy gia hạn trong ứng dụng đã cài nó, hoặc nhập tệp .ipa của nó trước.",
    "%d apps here have no IPA in SideInstaller, so they can't be refreshed from this page. Refresh them in whatever installed them, or import their .ipa first.":
        "%d ứng dụng ở đây không có tệp IPA trong SideInstaller nên không thể gia hạn từ trang này. Hãy gia hạn trong ứng dụng đã cài chúng, hoặc nhập các tệp .ipa của chúng trước.",
    "%d app": "%d ứng dụng",
    "%d apps": "%d ứng dụng",
    "%d app needs refreshing": "%d ứng dụng cần gia hạn",
    "%d apps need refreshing": "%d ứng dụng cần gia hạn",
    "No sideloaded apps": "Không có ứng dụng sideload nào",
    "Nothing on this device was installed with a provisioning profile. App Store apps don't expire, so they aren't listed here.":
        "Không có gì trên thiết bị này được cài bằng hồ sơ cấp phép. Ứng dụng từ App Store không hết hạn nên không xuất hiện ở đây.",
    "No matching profile": "Không có hồ sơ nào khớp",
    "Expires today": "Hết hạn hôm nay",
    "Expires tomorrow": "Hết hạn ngày mai",
    "Expires in %d days — %@": "Hết hạn sau %d ngày — %@",
    "Expired %@": "Đã hết hạn ngày %@",
    "Unused profiles": "Hồ sơ không dùng đến",
    "Issued to App IDs no installed app is running on, by whichever app or service signed them. iOS keeps each until it runs out.":
        "Được cấp cho các App ID mà không ứng dụng nào đã cài đang chạy trên đó, bởi ứng dụng hoặc dịch vụ đã ký chúng. iOS giữ từng hồ sơ cho đến khi hết hạn.",
    "Older profiles": "Hồ sơ cũ hơn",
    "Bundle identifier": "Định danh bundle",
    "App ID": "App ID",
    "Version": "Phiên bản",
    "Profile name": "Tên hồ sơ",
    "Team": "Nhóm",
    "Team ID": "ID nhóm",
    "Issued": "Ngày cấp",
    "Profile UUID": "UUID hồ sơ",
    "Capabilities": "Khả năng",
    "Wildcard App ID — it covers any bundle id under it, and can't carry app-specific capabilities.":
        "App ID ký tự đại diện — nó bao trùm mọi bundle id bên dưới nên không mang được khả năng riêng của từng ứng dụng.",
    "The device has no provisioning profile for this App ID. The app may already have stopped launching — install it again to fix that.":
        "Thiết bị không có hồ sơ cấp phép cho App ID này. Ứng dụng có thể đã không mở được nữa — hãy cài lại để khắc phục.",

    // MARK: - Side by Side tool

    // The tool's name is left in English everywhere, as SideStore's is.
    "Side by Side": "Side by Side",
    "Pair with their iPhone": "Ghép nối với iPhone của họ",
    "Install on their iPhone": "Cài lên iPhone của họ",
    "The iPhone that paired was this one. Pair from their iPhone's Settings instead. To install on this iPhone, use the Install tab.":
        "iPhone vừa ghép nối là chính máy này. Hãy ghép nối từ Cài đặt trên iPhone của họ. Để cài lên iPhone này, hãy dùng tab Cài ứng dụng.",
    "Enter the Apple ID to sign with, and its password.":
        "Nhập Apple ID dùng để ký và mật khẩu của nó.",
    "Wi-Fi is off. Both iPhones have to be on the same Wi-Fi network for this to work.":
        "Wi-Fi đang tắt. Cả hai iPhone phải cùng một mạng Wi-Fi thì mới hoạt động.",
    "The release download wasn't an IPA. GitHub may be returning an error page, so try again in a minute.":
        "Bản tải về không phải là tệp IPA. Có thể GitHub đang trả về trang lỗi, hãy thử lại sau một phút.",
    "Couldn't download the latest SideInstaller release: %@":
        "Không tải được bản phát hành SideInstaller mới nhất: %@",
    "No SideInstaller IPA downloaded.": "Chưa tải IPA của SideInstaller.",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). One has to be revoked first. Use the Certificates tool if this is the Apple ID saved in Settings › Account, or developer.apple.com signed in as it otherwise.":
        "Apple không cấp chứng chỉ ký cho Apple ID này: nó báo rằng đã có một chứng chỉ (lỗi 7460). Phải thu hồi bớt một chứng chỉ trước: bằng công cụ Chứng chỉ nếu đây là Apple ID đã lưu trong Cài đặt › Tài khoản, còn không thì vào developer.apple.com và đăng nhập bằng tài khoản đó.",
    "Apple wouldn't register their iPhone with this Apple ID's developer team, so it won't issue a provisioning profile. %@":
        "Apple không đăng ký được iPhone của họ với nhóm nhà phát triển của Apple ID này, nên sẽ không cấp hồ sơ provisioning. %@",
    "No pair record for their iPhone.": "Không có bản ghi ghép nối cho iPhone của họ.",
    "The link to their iPhone dropped. Start again.":
        "Kết nối tới iPhone của họ đã rớt. Hãy bắt đầu lại.",
    "Set up someone else's iPhone": "Thiết lập iPhone cho người khác",
    "Same Wi-Fi network": "Cùng một mạng Wi-Fi",
    "Apple ID to sign with": "Apple ID dùng để ký",
    "Waiting for them to pair in Settings…":
        "Đang đợi họ ghép nối trong Cài đặt…",
    "Waiting for them to enter the code…":
        "Đang đợi họ nhập mã…",
    "Pair their iPhone in Settings":
        "Ghép nối iPhone của họ trong Cài đặt",
    "Their iPhone won't ask by itself. Pairing starts from its Settings.":
        "iPhone của họ sẽ không tự hỏi. Việc ghép nối bắt đầu từ Cài đặt của máy.",
    "On their iPhone, open Settings › Privacy & Security › Developer Mode.":
        "Trên iPhone của họ, mở Cài đặt › Quyền riêng tư & Bảo mật › Chế độ nhà phát triển.",
    "Tap “Pair with %@”.":
        "Chạm vào “Ghép nối với %@”.",
    "Enter their iPhone’s passcode if it asks for it.":
        "Nhập mật mã iPhone của họ nếu được hỏi.",
    "Type the code that appears here into the prompt on their iPhone.":
        "Nhập mã hiển thị tại đây vào hộp thoại trên iPhone của họ.",
    "Type this into the prompt on their iPhone.":
        "Nhập mã này vào hộp thoại trên iPhone của họ.",
    "SideInstaller is already waiting for an iPhone to pair with it, from the Install tab, the Pairing page, or an earlier attempt here. Finish that pairing, or close and reopen SideInstaller, then try again.":
        "SideInstaller đang đợi một iPhone ghép nối với nó, từ thẻ Cài ứng dụng, trang Ghép nối, hoặc một lần thử trước ở đây. Hãy hoàn tất lần ghép nối đó, hoặc đóng rồi mở lại SideInstaller, sau đó thử lại.",
    "Pairing with their iPhone didn't finish: %@":
        "Ghép nối với iPhone của họ chưa hoàn tất: %@",
    "Their iPhone at %@ refused the connection. It only accepts one while Developer Mode is on, and iOS asks to confirm Developer Mode again after every restart: on their iPhone, turn it on under Settings › Privacy & Security › Developer Mode, then try again.":
        "iPhone của họ ở %@ đã từ chối kết nối. Máy chỉ chấp nhận khi bật Chế độ nhà phát triển, và iOS yêu cầu xác nhận lại sau mỗi lần khởi động lại: trên iPhone của họ, hãy bật trong Cài đặt › Quyền riêng tư & Bảo mật › Chế độ nhà phát triển rồi thử lại.",
    "Couldn't reach their iPhone at %@. Check that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "Không kết nối được tới iPhone của họ ở %@. Hãy kiểm tra xem hai iPhone có cùng một mạng Wi-Fi không, và Mạng cục bộ đã được bật cho SideInstaller trong Cài đặt của iPhone này chưa. Mạng khách và mạng công cộng thường ngăn các thiết bị kết nối với nhau.",
    "The link to their iPhone didn't come up: %@":
        "Không mở được kết nối tới iPhone của họ: %@",
    "%d%% downloaded": "Đã tải %d%%",
    "%d%% uploaded": "Đã tải lên %d%%",
    "Start the install": "Bắt đầu cài đặt",
    "Clear their details": "Xóa thông tin của họ",
    "This iPhone is still paired with theirs. Clearing forgets it.":
        "iPhone này vẫn đang ghép nối với iPhone của họ. Xóa sẽ bỏ ghép nối đó.",
    "On their iPhone: Settings › General › VPN & Device Management.":
        "Trên iPhone của họ: Cài đặt › Cài đặt chung › VPN & Quản lý thiết bị.",
    "Tap the Apple ID under “Developer App”, then tap Trust.":
        "Chạm vào Apple ID trong mục “Ứng dụng nhà phát triển”, rồi chạm vào Tin cậy.",

    // MARK: - Side by Side, step by step

    "Couldn't download %@: %@": "Không tải được %@: %@",
    "Their iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. They need to delete one, then you can try again.":
        "iPhone của họ đã có ba ứng dụng được ký bằng Apple ID miễn phí, mức tối đa iOS cho phép, tính cả ứng dụng đã hết hạn. Họ cần xóa một ứng dụng, rồi bạn có thể thử lại.",
    "%@ is on their iPhone, but its pairing file couldn't be added (%@). Run Side by Side again, or import a pairing file in %@.":
        "%@ đã có trên iPhone của họ, nhưng không thêm được tệp ghép nối (%@). Hãy chạy lại Side by Side, hoặc nhập tệp ghép nối trong %@.",
    "Get started": "Bắt đầu thôi",
    "What should go on their iPhone?": "Cài gì lên iPhone của họ?",
    "Pick one. You can come back for another one later.":
        "Chọn một. Bạn có thể quay lại cài thêm sau.",
    "Which Apple ID signs it?": "Apple ID nào sẽ ký?",
    "The app is signed with it, and needs it again every 7 days to keep opening. Use the iPhone owner's.":
        "Ứng dụng được ký bằng Apple ID này, và cứ 7 ngày lại cần nó để tiếp tục mở được. Hãy dùng Apple ID của chủ iPhone.",
    "Their Apple ID": "Apple ID của họ",
    "Recommended: they keep their apps signed with it.":
        "Khuyến nghị: họ dùng nó để giữ ứng dụng luôn được ký.",
    "My Apple ID": "Apple ID của tôi",
    "Only if you'll keep their apps signed yourself: they won't have this Apple ID's password.":
        "Chỉ chọn nếu chính bạn sẽ giữ ứng dụng của họ luôn được ký: họ sẽ không có mật khẩu của Apple ID này.",
    "Used for this install only, and never saved.":
        "Chỉ dùng cho lần cài này, và không bao giờ được lưu.",
    "Apple may send a code to their devices, so keep their iPhone close.":
        "Apple có thể gửi mã đến thiết bị của họ, vì vậy hãy để iPhone của họ ở gần.",
    "Get their iPhone ready": "Chuẩn bị iPhone của họ",
    "Do this on their iPhone, then start.": "Làm những việc này trên iPhone của họ, rồi bắt đầu.",
    "Connect their iPhone to the same Wi-Fi network as this one.":
        "Kết nối iPhone của họ với cùng mạng Wi-Fi như iPhone này.",
    "Turn on Developer Mode under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "Bật Chế độ nhà phát triển trong Cài đặt › Quyền riêng tư & Bảo mật › Chế độ nhà phát triển, và xác nhận sau khi khởi động lại.",
    "Unlock their iPhone and keep it next to this one.":
        "Mở khóa iPhone của họ và để nó cạnh iPhone này.",
    "Installing %@ on their iPhone": "Đang cài %@ lên iPhone của họ",
    "Waiting for their iPhone…": "Đang chờ iPhone của họ…",
    "Looking for their iPhone…": "Đang tìm iPhone của họ…",
    "Handing over the pairing file…": "Đang chuyển tệp ghép nối…",
    "Change details": "Đổi thông tin",
    "%@ is on their iPhone": "%@ đã có trên iPhone của họ",
    "Finish on their iPhone": "Hoàn tất trên iPhone của họ",
    "This iPhone no longer keeps a pairing with theirs.":
        "iPhone này không còn giữ phần ghép nối với iPhone của họ.",
    "Install another app": "Cài ứng dụng khác",
    "Open SideStore and sign in with the same Apple ID. Its pairing file is already in place.":
        "Mở SideStore và đăng nhập bằng cùng Apple ID đó. Tệp ghép nối đã có sẵn trong đó.",
    "Open LiveContainer, go to its Settings tab, and tap “Import Certificate From SideStore”.":
        "Mở LiveContainer, vào tab Settings, rồi chạm “Import Certificate From SideStore”.",

    // MARK: - Settings

    "Settings": "Cài đặt",
    "Done": "Xong",
    "Language": "Ngôn ngữ",
    "App language": "Ngôn ngữ ứng dụng",
    "Main color": "Màu chính",
    "Secondary color": "Màu phụ",
    "Cards, popups and quiet buttons use a dark shade of it.": "Thẻ, cửa sổ bật lên và các nút phụ dùng sắc thái tối của màu này.",
    "Custom": "Tùy chỉnh",
    "Hex code": "Mã hex",
    "Blue": "Xanh dương",
    "Purple": "Tím",
    "Pink": "Hồng",
    "Red": "Đỏ",
    "Orange": "Cam",
    "Yellow": "Vàng",
    "Green": "Xanh lá",
    "Teal": "Xanh mòng két",
    "Sounds": "Âm thanh",
    "Sound effects": "Hiệu ứng âm thanh",
    "Auto": "Tự động",
    // The Tunnel section: starting LocalDevVPN from here.
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic — the device just isn't listening on its pairing port. That port only opens while Developer Mode is on, and iOS asks for it again after every restart: turn it on under Settings › Privacy & Security › Developer Mode, then try again. If it's already on, pair this iPhone again under “Pairing file”.":
        "Có thứ gì đó ở %@:%d đã từ chối kết nối, nghĩa là đường hầm vẫn thông — chỉ là thiết bị không lắng nghe trên cổng ghép nối của nó. Cổng đó chỉ mở khi bật Chế độ nhà phát triển, và iOS hỏi lại sau mỗi lần khởi động lại: hãy bật trong Cài đặt › Quyền riêng tư & Bảo mật › Chế độ nhà phát triển rồi thử lại. Nếu đã bật, hãy ghép nối lại iPhone này trong “Tệp ghép nối”.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port: Developer Mode is off. Turn it on under Settings › Privacy & Security › Developer Mode (the iPhone restarts), then try again.":
        "Có thứ gì đó ở %@:%d đã từ chối kết nối, nghĩa là đường hầm vẫn thông, nhưng iPhone này không lắng nghe trên cổng ghép nối: Chế độ nhà phát triển đang tắt. Hãy bật trong Cài đặt › Quyền riêng tư & Bảo mật › Chế độ nhà phát triển (iPhone sẽ khởi động lại) rồi thử lại.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port, although Developer Mode is on. Pair this iPhone again under “Pairing file”, then try again. If it still fails, restart the iPhone.":
        "Có thứ gì đó ở %@:%d đã từ chối kết nối, nghĩa là đường hầm vẫn thông, nhưng iPhone này không lắng nghe trên cổng ghép nối dù Chế độ nhà phát triển đang bật. Hãy ghép nối lại iPhone này trong “Tệp ghép nối” rồi thử lại. Nếu vẫn lỗi, hãy khởi động lại iPhone.",
    "Start LocalDevVPN when needed": "Khởi động LocalDevVPN khi cần",
    "Start LocalDevVPN now": "Khởi động LocalDevVPN ngay",

    "Downloaded IPAs": "Tệp IPA đã tải",
    "%@ used": "Đã dùng %@",
    "imported": "đã nhập",
    "No downloaded IPAs. Ones you install from the Install tab are cached here.":
        "Chưa có tệp IPA nào được tải. Những tệp bạn cài từ tab Cài ứng dụng sẽ được lưu ở đây.",
    "Downloaded %@": "Đã tải vào %@",
    "Added %@": "Đã thêm %@",
    "Delete this download?": "Xóa bản tải này?",
    "Delete": "Xóa",
    "“%@” (%@) will be removed. You can download it again any time from the Install tab.":
        "“%@” (%@) sẽ bị xóa. Bạn có thể tải lại bất cứ lúc nào từ tab Cài ứng dụng.",
    "“%@” (%@) will be removed. SideInstaller can still refresh an app installed from it with a new provisioning profile, but can't sign the app again without this file.":
        "“%@” (%@) sẽ bị xóa. SideInstaller vẫn có thể gia hạn ứng dụng được cài từ tệp này bằng hồ sơ cấp phép mới, nhưng không thể ký lại ứng dụng nếu thiếu tệp này.",
    "Couldn't delete %@: %@": "Không thể xóa %@: %@",
    "Server": "Máy chủ",
    "Custom…": "Tùy chỉnh…",
    "Server URL": "URL máy chủ",
    "Anisette Server": "Máy chủ Anisette",
    "Starts with %@": "Bắt đầu với %@",
    "Auto starts with the server that signed in last, then tries the others, the ones most likely to work first.":
        "Chế độ Tự động bắt đầu với máy chủ đã đăng nhập thành công gần nhất, sau đó thử các máy chủ khác, ưu tiên những máy chủ có khả năng hoạt động cao nhất.",
    "Only this server is tried. If it fails, so does sign-in: choose Auto to have SideInstaller try the others.":
        "Chỉ máy chủ này được thử. Nếu nó lỗi, đăng nhập cũng thất bại: chọn Tự động để SideInstaller thử các máy chủ khác.",
    "Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let SideInstaller try the others when one fails.":
        "Chỉ máy chủ đã chọn trong Cài đặt › Máy chủ Anisette được thử. Chọn Tự động ở đó để SideInstaller thử các máy chủ khác khi một máy chủ lỗi.",
    "Apple refused the sign-in before checking your password (error -29004, “possible environment mismatch”). It isn't about your Apple ID or your password: Apple didn't accept the device details the anisette server sent. Try again later, pick another server in Settings › Anisette Server, or check for a SideInstaller update.":
        "Apple đã từ chối đăng nhập trước khi kiểm tra mật khẩu của bạn (lỗi -29004, “possible environment mismatch”). Vấn đề không nằm ở Apple ID hay mật khẩu của bạn: Apple không chấp nhận thông tin thiết bị mà máy chủ Anisette gửi. Hãy thử lại sau, chọn máy chủ khác trong Cài đặt › Máy chủ Anisette, hoặc kiểm tra bản cập nhật SideInstaller.",
    "Device IP": "IP thiết bị",
    "Advanced": "Nâng cao",
    "Refresh with profiles only": "Chỉ gia hạn bằng hồ sơ",
    "A refresh installs only a new provisioning profile, which saves space and time. When the new profile can't replace the old one, the app is signed and installed again as usual.":
        "Việc gia hạn chỉ cài một hồ sơ cấp phép mới, giúp tiết kiệm dung lượng và thời gian. Khi hồ sơ mới không thể thay cho hồ sơ cũ, ứng dụng sẽ được ký và cài đặt lại như thường lệ.",
    "Refresh links run without asking": "Liên kết gia hạn chạy mà không hỏi",
    "A sideinstaller://refresh link then starts Refresh all as soon as it's opened, so a Shortcuts automation can run it with nobody there. Links that install or import something still ask first.":
        "Khi bật, liên kết sideinstaller://refresh sẽ bắt đầu Gia hạn tất cả ngay khi được mở, để một tự động hóa của Phím tắt có thể chạy nó mà không cần ai thao tác. Các liên kết cài đặt hoặc nhập nội dung vẫn hỏi trước.",
    "A link asked SideInstaller to refresh every app it can, as Refresh all does. The apps keep their data. To let these links run without asking, for an automation, turn on Settings › Advanced › Refresh links run without asking.":
        "Một liên kết đã yêu cầu SideInstaller gia hạn mọi ứng dụng có thể gia hạn, như Gia hạn tất cả. Các ứng dụng vẫn giữ dữ liệu. Để các liên kết này chạy mà không hỏi, cho một tự động hóa, hãy bật Cài đặt › Nâng cao › Liên kết gia hạn chạy mà không hỏi.",
    "Clear": "Xóa hết",
    "Activity Log (%d)": "Nhật ký hoạt động (%d)",
    "Verbose logging": "Nhật ký chi tiết",
    "Adds the messages exchanged with iOS to the log, for tracking down a connection problem. Leave it off otherwise, as they quickly fill the log.":
        "Thêm các thông điệp trao đổi với iOS vào nhật ký, để tìm ra sự cố kết nối. Những lúc khác hãy để tắt, vì chúng nhanh chóng làm đầy nhật ký.",

    // Settings › Developer Mode: AMFI requests over the device link.
    "Developer Mode": "Chế độ nhà phát triển",
    "Show Developer Mode in Settings": "Hiện Chế độ nhà phát triển trong Cài đặt",
    "Turn on Developer Mode": "Bật Chế độ nhà phát triển",
    "Asking this iPhone…": "Đang hỏi iPhone này…",
    "Both need a link to this iPhone that already works: LocalDevVPN plus a pairing file, such as one imported on iOS 17.4 to 26. On iOS 27 the link itself needs Developer Mode, so they can't bring back a missing option there.":
        "Cả hai đều cần một kết nối tới iPhone này đã hoạt động sẵn: LocalDevVPN cùng một tệp ghép nối, chẳng hạn tệp được nhập trên iOS 17.4 đến 26. Trên iOS 27, chính kết nối đó cần Chế độ nhà phát triển, nên chúng không thể khôi phục tùy chọn đã biến mất.",
    "Turn on Developer Mode?": "Bật Chế độ nhà phát triển?",
    "Turn On and Restart": "Bật và khởi động lại",
    "This iPhone restarts right away. Once you unlock it, tap Turn On in the alert that appears. iOS allows this only while the iPhone has no passcode.":
        "iPhone này sẽ khởi động lại ngay. Sau khi mở khóa, hãy chạm Bật trong cảnh báo hiện ra. iOS chỉ cho phép việc này khi iPhone không có mật mã.",
    "Developer Mode is already on.": "Chế độ nhà phát triển đã bật sẵn.",
    "Developer Mode now shows under Settings › Privacy & Security, near the bottom. Turn it on there, and iOS restarts to finish.":
        "Chế độ nhà phát triển giờ đã hiện trong Cài đặt › Quyền riêng tư & Bảo mật, gần cuối danh sách. Hãy bật nó ở đó, iOS sẽ khởi động lại để hoàn tất.",
    "Developer Mode is set to turn on, and this iPhone restarts now. Once you unlock it, tap Turn On.":
        "Chế độ nhà phát triển sẽ được bật và iPhone này khởi động lại ngay bây giờ. Sau khi mở khóa, hãy chạm Bật.",
    "An install is already running. Wait for it to finish, then try again.":
        "Đang có một lượt cài đặt chạy. Hãy đợi xong rồi thử lại.",
    "iOS turns Developer Mode on from here only while this iPhone has no passcode. Tap “Show Developer Mode in Settings” and turn it on there instead.":
        "iOS chỉ bật Chế độ nhà phát triển từ đây khi iPhone này không có mật mã. Hãy chạm “Hiện Chế độ nhà phát triển trong Cài đặt” rồi bật nó ở đó.",
    "This iPhone didn't take the Developer Mode request: %@":
        "iPhone này không nhận yêu cầu về Chế độ nhà phát triển: %@",

    // MARK: - Release channels & downloads

    "Stable": "Ổn định",
    "Nightly": "Nightly",

    // Version picker (Advanced)

    "%@ version": "Phiên bản %@",
    "Latest": "Mới nhất",
    "Latest (%@)": "Mới nhất (%@)",
    "Couldn't load the other versions: %@": "Không thể tải các phiên bản khác: %@",
    "Try again": "Thử lại",

    "couldn't find the IPA in the %@ %@ release":
        "không tìm thấy tệp IPA trong bản phát hành %@ của %@",
    "%@ has no %@ release right now": "%@ hiện không có bản phát hành %@ nào",
    "bad asset URL": "URL tệp tải không hợp lệ",
    "GitHub is rate-limiting this network — it isn't blocked, and the limit clears itself. Try again %@.":
        "GitHub đang giới hạn số yêu cầu từ mạng này — GitHub không bị chặn, và giới hạn sẽ tự hết. Hãy thử lại %@.",
    "GitHub answered HTTP %d%@": "GitHub đã trả về HTTP %d%@",
    "GitHub isn't serving %@ right now — the repository has been taken down, moved or made private, so there's nothing to download. Nothing is wrong with this iPhone or its network.":
        "GitHub hiện không cung cấp %@ — kho mã đã bị gỡ, chuyển đi hoặc chuyển thành riêng tư nên không có gì để tải. iPhone này và mạng của nó không có vấn đề gì.",
    "couldn't reach GitHub: %@": "không kết nối được tới GitHub: %@",
    "GitHub's answer wasn't release information (%@) — something on this network may have replaced it.":
        "phản hồi của GitHub không phải là thông tin bản phát hành (%@) — có thể thứ gì đó trên mạng này đã thay thế nó.",
    "what downloaded as %@ isn't an IPA — something on this network returned a page instead, or the transfer stopped partway.":
        "tệp tải về dưới tên %@ không phải là IPA — có thể thứ gì đó trên mạng này đã trả về một trang web, hoặc quá trình tải bị gián đoạn.",
    "that link answered HTTP %d — it isn't a direct download, or it needs a sign-in.":
        "liên kết đó trả về HTTP %d — không phải liên kết tải trực tiếp, hoặc cần đăng nhập.",
    "GitHub has no build of %@'s %@ branch to download right now.":
        "Hiện GitHub không có bản dựng nào của nhánh %2$@ thuộc %1$@ để tải xuống.",
    "couldn't download %@ through nightly.link, which passes on GitHub's builds: %@":
        "không thể tải %@ qua nightly.link, dịch vụ chuyển tiếp các bản dựng của GitHub: %@",
    "the %@ build that arrived isn't the file GitHub recorded, so it isn't installed. Try again later.":
        "bản dựng %@ nhận được không phải là tệp GitHub đã ghi nhận, nên sẽ không được cài đặt. Hãy thử lại sau.",

    // MARK: - Engine failures

    "Two-factor verification was cancelled.": "Đã hủy xác minh hai yếu tố.",
    "Incorrect Apple ID or password. Check your Apple Account email and password, then try again.":
        "Apple ID hoặc mật khẩu không đúng. Hãy kiểm tra lại email và mật khẩu Apple Account của bạn rồi thử lại.",
    "Apple ID sign-in failed on %@. Error: %@":
        "Đăng nhập Apple ID thất bại trên %@. Lỗi: %@",
    "Apple ID sign-in failed on %@. Error via %@: %@":
        "Đăng nhập Apple ID thất bại trên %@. Lỗi qua %@: %@",
    "Apple's sign-in server refused the request (HTTP 503). It isn't your password or the anisette server, so trying more servers won't help. Try again later, or update SideInstaller.":
        "Máy chủ đăng nhập của Apple đã từ chối yêu cầu (HTTP 503). Lỗi không phải do mật khẩu hay máy chủ anisette, nên thử thêm máy chủ khác cũng không giúp được. Hãy thử lại sau hoặc cập nhật SideInstaller.",
    "“%@” makes its anisette data with Apple's Android library, and Apple now refuses to finish signing in through those servers (error -80046), after your password and code. In Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "“%@” tạo dữ liệu anisette bằng thư viện Android của Apple, và giờ Apple từ chối hoàn tất đăng nhập qua các máy chủ đó (lỗi -80046), sau khi bạn nhập mật khẩu và mã. Trong Cài đặt › Máy chủ Anisette, hãy chọn Tự động hoặc một máy chủ Mac như “SideStore (New)”.",
    "Apple refused to finish signing in (error -80046), even through a Mac anisette server, the kind it still accepted. Try again later, or check for a SideInstaller update.":
        "Apple đã từ chối hoàn tất đăng nhập (lỗi -80046), kể cả qua máy chủ anisette Mac, loại mà Apple vẫn chấp nhận. Hãy thử lại sau hoặc kiểm tra bản cập nhật SideInstaller.",
    "Apple refused to finish signing in through “%@” (error -80046). It now only accepts sign-ins through anisette servers on its macOS library: in Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "Apple đã từ chối hoàn tất đăng nhập qua “%@” (lỗi -80046). Giờ Apple chỉ chấp nhận đăng nhập qua các máy chủ anisette dùng thư viện macOS của Apple: trong Cài đặt › Máy chủ Anisette, hãy chọn Tự động hoặc một máy chủ Mac như “SideStore (New)”.",
    "Apple won't send a code by text or call to this sign-in, so it was sent to your Apple devices.":
        "Apple không gửi mã qua tin nhắn hoặc cuộc gọi cho lần đăng nhập này, nên mã đã được gửi đến thiết bị Apple của bạn.",
    "Apple didn't confirm sending a code to your Apple devices. If one arrived, enter it; if not, try another way.":
        "Apple chưa xác nhận đã gửi mã đến thiết bị Apple của bạn. Nếu đã nhận được mã, hãy nhập; nếu chưa, hãy thử cách khác.",
    "SideInstaller can't reach Apple's sign-in server (gsa.apple.com), though this iPhone has an internet connection. Something is blocking it: a firewall, a DNS filter or ad blocker, Screen Time content restrictions, or another VPN app. Turn it off or try another network, then try again.":
        "SideInstaller không kết nối được tới máy chủ đăng nhập của Apple (gsa.apple.com), dù iPhone này vẫn có kết nối internet. Có thứ gì đó đang chặn nó: tường lửa, bộ lọc DNS hoặc trình chặn quảng cáo, giới hạn nội dung trong Thời gian sử dụng, hoặc một ứng dụng VPN khác. Hãy tắt nó hoặc thử mạng khác, rồi thử lại.",
    "SideInstaller can't reach Apple: Cellular Data is turned off for it. Turn SideInstaller on in Settings › Cellular, or join a Wi-Fi network with internet access, then try again.":
        "SideInstaller không kết nối được tới Apple: Dữ liệu di động đang bị tắt cho ứng dụng này. Hãy bật SideInstaller trong Cài đặt › Di động, hoặc kết nối Wi-Fi có internet, rồi thử lại.",
    "SideInstaller can't reach Apple: iOS isn't letting it use Wi-Fi. In Settings › Apps › SideInstaller › Wireless Data, choose WLAN & Cellular Data, then try again.":
        "SideInstaller không kết nối được tới Apple: iOS không cho phép nó dùng Wi-Fi. Vào Cài đặt › Ứng dụng › SideInstaller › Dữ liệu không dây, chọn WLAN & Dữ liệu di động, rồi thử lại.",
    "SideInstaller can't reach Apple: a VPN set to carry all traffic is disconnected, so iOS is holding traffic back. Reconnect it, or turn off its kill switch or Connect On Demand, then try again.":
        "SideInstaller không kết nối được tới Apple: một VPN được đặt để chuyển toàn bộ lưu lượng đang bị ngắt kết nối, nên iOS đang giữ lại lưu lượng. Hãy kết nối lại, hoặc tắt kill switch hay Kết nối theo yêu cầu của nó, rồi thử lại.",
    "SideInstaller can't reach Apple: this iPhone has no internet connection. Connect to Wi-Fi or turn on cellular data, then try again.":
        "SideInstaller không kết nối được tới Apple: iPhone này không có kết nối internet. Hãy kết nối Wi-Fi hoặc bật dữ liệu di động, rồi thử lại.",
    "Apple is temporarily limiting sign-ins for this Apple ID or network (HTTP 429). Trying other servers won't help, and every attempt can extend the wait, so leave it a while before signing in again.":
        "Apple đang tạm thời giới hạn việc đăng nhập cho Apple ID hoặc mạng này (HTTP 429). Thử máy chủ khác cũng không giúp được, và mỗi lần thử có thể kéo dài thời gian chờ, nên hãy đợi một lúc rồi mới đăng nhập lại.",
    "Apple turned this sign-in down before checking the password (error -20970). Check that the Apple ID's email address has no typo. If it's right, the cause is most likely on Apple's side: a new password or more attempts won't help, and too many attempts can lock the account. Try again later.":
        "Apple đã từ chối lần đăng nhập này trước khi kiểm tra mật khẩu (lỗi -20970). Hãy kiểm tra xem địa chỉ email của Apple ID có bị gõ sai không. Nếu địa chỉ đúng, nguyên nhân rất có thể nằm ở phía Apple: đổi mật khẩu hay thử thêm nhiều lần cũng không có tác dụng, và thử quá nhiều lần có thể khiến tài khoản bị khóa. Hãy thử lại sau.",
    "If you're sure the password is right, Apple may be limiting sign-in attempts: wait a while before trying again.":
        "Nếu bạn chắc chắn mật khẩu đúng, có thể Apple đang giới hạn số lần đăng nhập: hãy đợi một lúc rồi thử lại.",
    "Apple has locked this Apple Account for security reasons (error -20209), so every sign-in fails until it's unlocked. Reset its password at iforgot.apple.com, then sign in again with the new password.":
        "Apple đã khóa Apple Account này vì lý do bảo mật (lỗi -20209), nên mọi lần đăng nhập đều thất bại cho đến khi tài khoản được mở khóa. Hãy đặt lại mật khẩu tại iforgot.apple.com, rồi đăng nhập lại bằng mật khẩu mới.",
    "the anisette server": "máy chủ anisette",
    "all %d anisette servers": "tất cả %d máy chủ anisette",
    "%d anisette servers (%d skipped)": "%d máy chủ anisette (bỏ qua %d)",
    "Not signed in.": "Chưa đăng nhập.",
    "No SideStore IPA downloaded.": "Chưa tải tệp IPA của SideStore.",
    "Signing failed: %@": "Ký ứng dụng thất bại: %@",
    "SideInstaller lost the connection to Apple while signing the app. Nothing is wrong with the app or your Apple ID: check the internet connection, then try again. On mobile data, Wi-Fi is more reliable.":
        "SideInstaller mất kết nối với Apple khi đang ký ứng dụng. Ứng dụng và Apple ID của bạn không có vấn đề gì: hãy kiểm tra kết nối internet rồi thử lại. Khi dùng dữ liệu di động, Wi-Fi ổn định hơn.",
    "No signed bundle to install.": "Không có gói đã ký nào để cài đặt.",
    "Device link dropped — reconnect.":
        "Mất liên kết với thiết bị — hãy kết nối lại.",
    "Pairing didn't finish — no pairing file yet.":
        "Ghép nối chưa hoàn tất — vẫn chưa có tệp ghép nối.",
    "Pairing file missing — pairing must run first.":
        "Thiếu tệp ghép nối — phải ghép nối trước.",
    "Pairing file missing — generate it first.":
        "Thiếu tệp ghép nối — hãy tạo tệp trước.",
    "No pairing file yet — tap “Generate pairing file” first.":
        "Vẫn chưa có tệp ghép nối — hãy chạm vào “Tạo tệp ghép nối” trước.",
    "%@ isn't installed yet — install must run first.":
        "%@ chưa được cài đặt — phải cài đặt trước.",
    "%@ isn't a valid IPA — the download it came from probably returned an error page, or the copy stopped partway. Replace it and tap Install again.":
        "%@ không phải là một IPA hợp lệ — có thể lượt tải về đã trả về một trang lỗi, hoặc việc sao chép bị dừng giữa chừng. Hãy thay tệp rồi chạm Cài đặt lại.",
    "%@ isn't an IPA. Pick the .ipa file itself — if it looks right, the download may have saved an error page instead, or stopped partway.":
        "%@ không phải là IPA. Hãy chọn đúng tệp .ipa — nếu trông vẫn đúng thì có thể lượt tải đã lưu một trang lỗi, hoặc dừng giữa chừng.",
    "No IPA imported yet. Tap “Import .ipa” and pick one.":
        "Chưa nhập IPA nào. Hãy chạm “Nhập .ipa” và chọn một tệp.",
    "Couldn't import %@: %@": "Không thể nhập %@: %@",
    "That isn't a link SideInstaller can download. Paste the whole https:// address the .ipa downloads from.":
        "SideInstaller không tải được liên kết đó. Hãy dán đầy đủ địa chỉ https:// mà tệp .ipa được tải về.",
    "That link didn't return an IPA. It has to download the file itself — a page that only links to the .ipa, or one that asks you to sign in first, arrives here as a web page.":
        "Liên kết đó không trả về IPA. Nó phải tải thẳng tệp về — một trang chỉ dẫn tới tệp .ipa, hoặc bắt đăng nhập trước, sẽ về đây dưới dạng trang web.",
    "Couldn't download that link: %@": "Không tải được liên kết đó: %@",
    "there's nothing to download for a custom IPA — import one first":
        "không có gì để tải cho IPA tùy chọn — hãy nhập một tệp trước",
    "your app": "ứng dụng của bạn",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists, or that a request for one is still pending (error 7460). SideInstaller couldn't reuse the certificate that's already there, so it stopped instead of replacing it. See the steps above.":
        "Apple sẽ không cấp chứng chỉ ký cho Apple ID này: Apple báo rằng đã có một chứng chỉ, hoặc một yêu cầu vẫn đang chờ xử lý (lỗi 7460). SideInstaller không dùng lại được chứng chỉ sẵn có nên đã dừng lại thay vì thay thế nó. Xem các bước ở trên.",
    " (UDID %@)": " (UDID %@)",
    "Couldn't register this iPhone%@ with your Apple ID's developer team, so Apple won't issue a provisioning profile. %@ — see the steps above.":
        "Không thể đăng ký iPhone này%@ vào nhóm phát triển của Apple ID, nên Apple sẽ không cấp hồ sơ cấp phép. %@ — xem các bước ở trên.",
    "Then come back here — this continues automatically.":
        "Sau đó quay lại đây: quá trình sẽ tự tiếp tục.",
    "Import an .ipa first": "Hãy nhập một .ipa trước",
    "Tap “Import .ipa” above and pick the file — it can live anywhere the Files app can reach, including iCloud Drive or a USB drive.":
        "Chạm “Nhập .ipa” ở trên và chọn tệp — tệp có thể nằm ở bất kỳ đâu mà app Tệp truy cập được, kể cả iCloud Drive hay ổ USB.",
    "Or paste a direct download link under that button, and SideInstaller fetches the .ipa itself.":
        "Hoặc dán liên kết tải trực tiếp ngay dưới nút đó, SideInstaller sẽ tự tải tệp .ipa về.",
    "Or open the Files app, press and hold the .ipa, tap Share, and pick SideInstaller — that hands the file over without the picker.":
        "Hoặc mở ứng dụng Tệp, chạm giữ tệp .ipa, chọn Chia sẻ rồi chọn SideInstaller — tệp sẽ được chuyển sang mà không cần trình chọn tệp.",
    "Or copy it into Files › On My iPhone › SideInstaller, where SideInstaller also finds it.":
        "Hoặc chép tệp vào Tệp › Trên iPhone của tôi › SideInstaller — SideInstaller cũng tìm thấy ở đó.",
    "This is the way in where GitHub is blocked: fetch the IPA on any device, bring it over, and install it here.":
        "Đây là lối đi ở những nơi GitHub bị chặn: tải IPA trên bất kỳ thiết bị nào, mang sang đây rồi cài đặt.",
    "Bring the .ipa yourself": "Tự mang tệp .ipa đến",
    "%@ can't be downloaded while its GitHub repository is offline. The other apps still install as usual.":
        "Không thể tải %@ khi kho mã của nó trên GitHub đang ngoại tuyến. Các ứng dụng khác vẫn cài được như bình thường.",
    "To install it anyway, get its .ipa from somewhere you trust, name it %@, and copy it into Files › On My iPhone › SideInstaller.":
        "Để vẫn cài được, hãy lấy tệp .ipa của nó từ một nguồn bạn tin cậy, đặt tên là %@ rồi chép vào Tệp › Trên iPhone của tôi › SideInstaller.",
    "Then tap Install again — SideInstaller uses your file instead of downloading one.":
        "Sau đó chạm vào Cài ứng dụng lần nữa — SideInstaller sẽ dùng tệp của bạn thay vì tải về.",
    "Tap “Get the .ipa” below and save the file, or download it on another device and bring it over.":
        "Chạm vào “Lấy tệp .ipa” bên dưới và lưu tệp, hoặc tải tệp trên thiết bị khác rồi chuyển sang đây.",
    "Back in SideInstaller, pick Custom .ipa under Install, tap “Import .ipa” and choose the file. SideInstaller recognizes %@ and sets it up just like its own download.":
        "Quay lại SideInstaller, chọn IPA tùy chọn trong mục Cài ứng dụng, chạm vào “Nhập .ipa” rồi chọn tệp. SideInstaller nhận ra %@ và thiết lập nó y như bản tự tải về.",
    "Get the .ipa": "Lấy tệp .ipa",
    "That code didn't match": "Mã không khớp",
    "Tap “Pair with SideInstaller” again for a new code.":
        "Chạm lại vào “Ghép nối với SideInstaller” để nhận mã mới.",
    "In Settings, tap “Pair with SideInstaller” again.":
        "Trong Cài đặt, chạm lại vào “Ghép nối với SideInstaller”.",
    "Type the new 6-digit code SideInstaller shows you. It isn’t your iPhone’s passcode, and the old code no longer works.":
        "Nhập mã mới gồm 6 chữ số mà SideInstaller hiển thị. Đó không phải mật mã iPhone của bạn, và mã cũ không còn dùng được.",
    "Pair this iPhone in Settings": "Ghép nối iPhone này trong Cài đặt",
    "Open the Settings app, then go to Privacy & Security › Developer Mode.":
        "Mở ứng dụng Cài đặt, rồi vào Quyền riêng tư & Bảo mật › Chế độ nhà phát triển.",
    "Tap “Pair with SideInstaller”.": "Chạm vào “Ghép nối với SideInstaller”.",
    "Enter your iPhone’s passcode if it asks for it.": "Nhập mật mã iPhone của bạn nếu được hỏi.",
    "Come back to SideInstaller, read the code it shows you, then type that same code into the prompt in Settings.":
        "Quay lại SideInstaller, xem mã mà ứng dụng hiển thị, rồi nhập đúng mã đó vào hộp thoại trong Cài đặt.",
    "Type the code that appears at the top of the screen into the prompt in Settings. If none appears, come back to SideInstaller to read it.":
        "Nhập mã hiện ở đầu màn hình vào hộp thoại trong Cài đặt. Nếu không thấy mã, hãy quay lại SideInstaller để xem.",
    "Allow notifications when SideInstaller asks: that's how the pairing code reaches you in Settings.":
        "Hãy cho phép thông báo khi SideInstaller hỏi: mã ghép nối sẽ đến với bạn trong Cài đặt bằng cách đó.",

    // The pairing Live Activity
    "Privacy & Security › Developer Mode › Pair with SideInstaller":
        "Quyền riêng tư & Bảo mật › Chế độ nhà phát triển › Ghép nối với SideInstaller",
    "Paired": "Đã ghép nối",
    "Tap to return to SideInstaller.": "Chạm để quay lại SideInstaller.",

    // The install's progress outside the app
    "Installing %@": "Đang cài đặt %@",
    "Paused": "Đã tạm dừng",
    "Open SideInstaller to finish the install.":
        "Mở SideInstaller để hoàn tất cài đặt.",
    "Check the App IDs it needs, then tap Install.":
        "Kiểm tra các App ID cần dùng, rồi chạm vào Cài ứng dụng.",
    "Tap Trust": "Chạm vào Tin cậy",
    "Unlock this iPhone and tap Trust when it asks.":
        "Mở khóa iPhone này và chạm vào Tin cậy khi được hỏi.",

    "A signing certificate already exists": "Đã có một chứng chỉ ký",
    "Apple returned error 7460: this Apple ID already has an iOS development certificate, or a request for one is still pending.":
        "Apple trả về lỗi 7460: Apple ID này đã có chứng chỉ phát triển iOS, hoặc một yêu cầu vẫn đang chờ xử lý.",
    "SideInstaller couldn't reuse it. That happens when the certificate was issued somewhere else — AltStore, SideStore, Sideloadly or Xcode on another device — so the private key it needs isn't on this iPhone.":
        "SideInstaller không dùng lại được chứng chỉ đó. Điều này xảy ra khi chứng chỉ được cấp ở nơi khác — AltStore, SideStore, Sideloadly hoặc Xcode trên một thiết bị khác — nên khoá riêng tư cần thiết không có trên iPhone này.",
    "Use “Revoke and retry” above, or open Certificates in the Tools tab, tap “Load certificates”, and revoke it there.":
        "Dùng “Thu hồi và thử lại” ở trên, hoặc mở Chứng chỉ trong thẻ Công cụ, chạm “Tải danh sách chứng chỉ” rồi thu hồi ở đó.",
    "Revoking is permanent: every app already signed with that certificate stops launching, on every device.":
        "Thu hồi là vĩnh viễn: mọi ứng dụng đã ký bằng chứng chỉ đó sẽ không mở được nữa, trên mọi thiết bị.",
    "Alternatively, sign in with a different (or spare) Apple ID above, then tap Install again.":
        "Hoặc đăng nhập bằng một Apple ID khác (hoặc tài khoản dự phòng) ở trên, rồi chạm vào Cài đặt lần nữa.",

    // MARK: - Guide cards

    // Guide: reset a locked Apple Account

    "Reset your Apple Account password": "Đặt lại mật khẩu Apple Account",
    "Apple has locked this Apple Account for security reasons, often after too many sign-in attempts. Every sign-in fails until it's unlocked, so tapping Install again won't help yet.":
        "Apple đã khóa Apple Account này vì lý do bảo mật, thường là sau quá nhiều lần thử đăng nhập. Mọi lần đăng nhập đều thất bại cho đến khi tài khoản được mở khóa, nên lúc này chạm vào Cài ứng dụng lần nữa chưa có tác dụng.",
    "Open iForgot, enter this Apple Account's email, and follow Apple's steps to unlock it and reset its password.":
        "Mở iForgot, nhập email của Apple Account này và làm theo các bước của Apple để mở khóa và đặt lại mật khẩu.",
    "Back in SideInstaller, open Settings › Account, swipe left on this Apple ID, tap Edit, and enter the new password.":
        "Quay lại SideInstaller, mở Cài đặt › Tài khoản, vuốt sang trái trên Apple ID này, chạm vào Sửa rồi nhập mật khẩu mới.",
    "Then tap Install again.": "Sau đó chạm vào Cài ứng dụng lần nữa.",
    "Open iForgot": "Mở iForgot",
    "Apple won't let this Apple Account use developer services because of its owner's age (error 1102). Sign in with an adult's Apple Account instead.":
        "Apple không cho Apple Account này dùng dịch vụ dành cho nhà phát triển vì tuổi của chủ tài khoản (lỗi 1102). Hãy đăng nhập bằng Apple Account của một người lớn.",
    "This Apple ID has no App IDs left (error 9120). A free Apple ID can register 10 a week, and each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "Apple ID này đã hết App ID (lỗi 9120). Apple ID miễn phí chỉ đăng ký được 10 App ID mỗi tuần, và mỗi App ID được tính trong 7 ngày, nên hãy đợi một số hết hạn hoặc đăng nhập bằng Apple ID khác.",
    "This iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. Delete one of them, then try again.":
        "iPhone này đã có ba ứng dụng ký bằng Apple ID miễn phí, mức tối đa iOS cho phép, kể cả ứng dụng đã hết hạn. Hãy xóa một ứng dụng rồi thử lại.",
    "This Apple Account can't sign apps":
        "Apple Account này không thể ký ứng dụng",
    "Apple only lets adults use the developer services SideInstaller signs apps with, and it reports that this Apple Account belongs to someone younger (error 1102).":
        "Apple chỉ cho người lớn dùng dịch vụ dành cho nhà phát triển mà SideInstaller dùng để ký ứng dụng, và Apple cho biết Apple Account này thuộc về người chưa đủ tuổi (lỗi 1102).",
    "Sign in with an adult's Apple Account instead: open Settings › Account and add it there.":
        "Hãy đăng nhập bằng Apple Account của một người lớn: mở Cài đặt › Tài khoản và thêm tài khoản đó vào.",
    "Apple won't let this Apple Account use developer services until its email address is verified (error 2160). Verify it at account.apple.com, then try again.":
        "Apple không cho Apple Account này dùng dịch vụ dành cho nhà phát triển cho đến khi địa chỉ email của tài khoản được xác minh (lỗi 2160). Hãy xác minh tại account.apple.com rồi thử lại.",
    "Verify your Apple Account's email":
        "Xác minh email của Apple Account",
    "Apple won't let this Apple Account sign apps until its email address is verified (error 2160). Signing in again or through another anisette server won't change that.":
        "Apple không cho Apple Account này ký ứng dụng cho đến khi địa chỉ email của tài khoản được xác minh (lỗi 2160). Đăng nhập lại hay dùng máy chủ anisette khác cũng không thay đổi được điều đó.",
    "Sign in at account.apple.com with this Apple Account and verify its email address when Apple asks. Apple sends the code or link to that address, so check its spam folder too.":
        "Đăng nhập account.apple.com bằng Apple Account này và xác minh địa chỉ email khi Apple yêu cầu. Apple gửi mã hoặc liên kết đến địa chỉ đó, nên hãy kiểm tra cả thư mục thư rác.",
    "Open Apple Account":
        "Mở Apple Account",
    "No App IDs left this week": "Đã hết App ID trong tuần này",
    "Every app SideInstaller signs needs an App ID, which its extensions share. A free Apple ID can register 10 a week, and each one counts for 7 days.":
        "Mỗi ứng dụng mà SideInstaller ký đều cần một App ID, và các tiện ích mở rộng của nó dùng chung App ID đó. Apple ID miễn phí chỉ đăng ký được 10 App ID mỗi tuần, và mỗi App ID được tính trong 7 ngày.",
    "They can't be deleted sooner. Wait until some expire, then tap Install again.":
        "Không thể xóa chúng sớm hơn. Hãy đợi một số hết hạn, rồi chạm vào Cài ứng dụng lần nữa.",
    "Or sign in with a different (or spare) Apple ID in Settings › Account, then tap Install again.":
        "Hoặc đăng nhập bằng một Apple ID khác (hoặc tài khoản dự phòng) trong Cài đặt › Tài khoản, rồi chạm vào Cài ứng dụng lần nữa.",
    "Three sideloaded apps already": "Đã có ba ứng dụng sideload",
    "iOS allows three apps signed with a free Apple ID on an iPhone at a time, and it refused a fourth.":
        "iOS chỉ cho phép ba ứng dụng ký bằng Apple ID miễn phí trên một iPhone cùng lúc, và đã từ chối ứng dụng thứ tư.",
    "Expired apps count too. Delete one you no longer need from the Home Screen.":
        "Ứng dụng đã hết hạn cũng được tính. Hãy xóa một ứng dụng bạn không cần nữa khỏi Màn hình chính.",
    "Not on the Home Screen? Tools › Sideloaded apps lists them all. Delete it from the App Library, or in Settings › General › iPhone Storage.":
        "Không có trên Màn hình chính? Công cụ › Ứng dụng sideload liệt kê tất cả. Hãy xóa nó trong Thư viện ứng dụng, hoặc trong Cài đặt › Cài đặt chung › Dung lượng iPhone.",

    // Guide: import a pairing file

    "Import a pairing file": "Nhập một tệp ghép nối",
    "iOS %@ is the first version an iPhone can pair with itself on. On this one the pairing file has to be made on a computer.":
        "iOS %@ là phiên bản đầu tiên mà iPhone có thể tự ghép nối. Trên máy này, tệp ghép nối phải được tạo trên máy tính.",
    "On a Mac, Windows PC or Linux box, plug this iPhone in, trust the computer, and run jitterbugpair (or “pymobiledevice3 lockdown pair”).":
        "Trên Mac, PC Windows hoặc Linux, cắm iPhone này vào, tin cậy máy tính rồi chạy jitterbugpair (hoặc “pymobiledevice3 lockdown pair”).",
    "Send the file it writes — a .mobiledevicepairing or .plist — to this iPhone, by AirDrop, iCloud Drive or a cable.":
        "Gửi tệp thu được — một .mobiledevicepairing hoặc .plist — sang iPhone này bằng AirDrop, iCloud Drive hoặc cáp.",
    "Come back here, tap “Import pairing file”, and pick it. Everything after that works as it does on iOS %@.":
        "Quay lại đây, chạm “Nhập tệp ghép nối” và chọn tệp. Sau đó mọi thứ hoạt động giống như trên iOS %@.",
    "Get jitterbugpair": "Tải jitterbugpair",
    "Get idevice_pair": "Tải idevice_pair",
    "Make a remote pairing file": "Tạo một tệp “Remote pairing”",
    "Come back here, tap “Replace” on the Pairing file card, and pick it.":
        "Quay lại đây, chạm “Thay” trên thẻ “Tệp ghép nối” và chọn tệp đó.",
    "On a Mac, Windows PC or Linux box, open idevice_pair, plug this iPhone in, and tap Trust if it asks. Pick it, choose “Remote pairing”, click “Create”, and keep this iPhone unlocked until it's done.":
        "Trên Mac, PC Windows hoặc Linux, mở idevice_pair, cắm iPhone này vào và chạm Tin cậy nếu được hỏi. Chọn iPhone này, chọn “Remote pairing”, bấm “Create” và giữ iPhone này ở trạng thái mở khóa cho đến khi xong.",
    "Click “Save to file…” and send the file to this iPhone, by AirDrop, iCloud Drive or a cable. A pairing file exported from iLoader works too.":
        "Bấm “Save to file…” rồi gửi tệp sang iPhone này bằng AirDrop, iCloud Drive hoặc cáp. Tệp ghép nối xuất từ iLoader cũng dùng được.",

    // MARK: - Revoke-and-retry (Apple error 7460)

    "A certificate already exists": "Đã có một chứng chỉ",
    "Apple won't issue a second signing certificate for this Apple ID. Revoking the one it already has lets the install continue — but it can't be undone.":
        "Apple sẽ không cấp chứng chỉ ký thứ hai cho Apple ID này. Thu hồi chứng chỉ sẵn có sẽ giúp quá trình cài đặt tiếp tục — nhưng không thể hoàn tác.",
    "Loading certificates": "Đang tải chứng chỉ",
    "Revoke and retry": "Thu hồi và thử lại",
    "Which certificate should be revoked?": "Bạn muốn thu hồi chứng chỉ nào?",
    "Apple reports a certificate on this Apple ID, but none came back in the list. It may be a request that's still pending — wait a few minutes and tap Install again.":
        "Apple báo rằng Apple ID này có chứng chỉ, nhưng danh sách trả về lại trống. Có thể đó là một yêu cầu vẫn đang chờ xử lý — hãy đợi vài phút rồi chạm Cài đặt lại.",
    "Every app already signed with the certificate you pick will stop launching, on every device — including apps installed by AltStore, SideStore, or a computer. This can't be undone. The install retries straight afterwards.":
        "Mọi ứng dụng đã ký bằng chứng chỉ bạn chọn sẽ không mở được nữa, trên mọi thiết bị — kể cả ứng dụng cài bằng AltStore, SideStore hoặc từ máy tính. Không thể hoàn tác. Quá trình cài đặt sẽ thử lại ngay sau đó.",
    " (expired)": " (đã hết hạn)",
    " (signed SideInstaller)": " (đã ký SideInstaller)",
    "Revoking the certificate SideInstaller itself is signed with stops it from opening too, until it's installed again.":
        "Thu hồi chứng chỉ đã dùng để ký chính SideInstaller sẽ khiến SideInstaller cũng không mở được nữa, cho đến khi được cài lại.",

    "Couldn't register this device": "Không thể đăng ký thiết bị này",
    "Your Apple ID has hit its limit of registered devices. Free accounts can only register a handful of devices per year and can't remove old ones until the year resets.":
        "Apple ID của bạn đã đạt giới hạn số thiết bị đăng ký. Tài khoản miễn phí chỉ đăng ký được một số ít thiết bị mỗi năm và không thể gỡ thiết bị cũ cho đến khi năm đăng ký được đặt lại.",
    "Easiest fix: put a different (or spare) Apple ID in the fields above, then tap Install again.":
        "Cách đơn giản nhất: điền một Apple ID khác (hoặc tài khoản dự phòng) vào các ô ở trên, rồi chạm vào Cài đặt lần nữa.",
    "SideInstaller couldn't add this iPhone to your Apple ID's developer team automatically. Tapping Install again often works — Apple's developer service is sometimes briefly unavailable.":
        "SideInstaller không thể tự động thêm iPhone này vào nhóm phát triển của Apple ID. Chạm vào Cài đặt lần nữa thường sẽ được — dịch vụ nhà phát triển của Apple đôi khi tạm thời không hoạt động.",
    "If it keeps failing, add the device by hand. Its UDID is:":
        "Nếu vẫn lỗi, hãy thêm thiết bị thủ công. UDID của thiết bị là:",
    "Paste that into the “Register a Device” form in the Apple Developer portal (this requires a paid Apple Developer account), then tap Install again.":
        "Dán mã đó vào biểu mẫu “Register a Device” trên cổng Apple Developer (việc này cần tài khoản Apple Developer trả phí), rồi chạm vào Cài đặt lần nữa.",
    "Open device list": "Mở danh sách thiết bị",

    "Last step: trust %@": "Bước cuối: tin cậy %@",
    "Open Settings › General › VPN & Device Management.":
        "Mở Cài đặt › Cài đặt chung › VPN & Quản lý thiết bị.",
    "Tap your Apple ID under “Developer App”, then tap Trust.":
        "Chạm vào Apple ID của bạn trong mục “Ứng dụng nhà phát triển”, rồi chạm vào Tin cậy.",
    "Open %@ from your Home Screen — you're done.":
        "Mở %@ từ Màn hình chính — vậy là xong.",

    "Import the certificate into LiveContainer": "Nhập chứng chỉ vào LiveContainer",
    "Open LiveContainer from your Home Screen.": "Mở LiveContainer từ Màn hình chính.",
    "Tap the Settings tab.": "Chạm vào tab Settings.",
    "Tap “Import Certificate From SideStore”.":
        "Chạm vào “Import Certificate From SideStore”.",
    "Wrong device IP": "Sai IP thiết bị",
    "If you changed LocalDevVPN's addresses, copy its Device IP here — including the /32, if it shows one.":
        "Nếu bạn đã đổi địa chỉ của LocalDevVPN, hãy sao chép Device IP của nó vào đây — kể cả phần /32, nếu có hiển thị.",

    // MARK: - About

    "About": "Giới thiệu",
    "Version %@ (%@)": "Phiên bản %@ (%@)",
    "SideInstaller installs SideStore and LiveContainer straight onto your iPhone, with no PC involved.":
        "SideInstaller cài SideStore và LiveContainer thẳng vào iPhone của bạn, không cần đến máy tính.",

    "Links": "Liên kết",
    "Source code": "Mã nguồn",
    "Support the project": "Ủng hộ dự án",
    "Crypto": "Tiền mã hóa",
    "Donation wallets for Bitcoin, Ethereum and Solana.":
        "Ví nhận ủng hộ cho Bitcoin, Ethereum và Solana.",
    "Crypto donations": "Ủng hộ bằng tiền mã hóa",
    "Donations are entirely optional. They don't buy anything, unlock any feature or get you anything in return; they're just a way to say thanks if SideInstaller has helped you.":
        "Việc ủng hộ hoàn toàn là tự nguyện. Khoản ủng hộ không dùng để mua gì, không mở khóa tính năng nào và bạn không nhận lại gì cả; đó chỉ là một cách để cảm ơn nếu SideInstaller đã giúp ích cho bạn.",
    "Coin": "Đồng tiền",
    "Network: %@": "Mạng: %@",
    "QR code for the %@ address": "Mã QR của địa chỉ %@",
    "Copied": "Đã sao chép",
    "Send each coin only on the network shown. Crypto sent on another network can't be recovered.":
        "Chỉ gửi mỗi đồng tiền qua đúng mạng được ghi. Tiền mã hóa gửi qua mạng khác sẽ không thể khôi phục.",

    "Developers": "Nhà phát triển",
    "Special thanks": "Lời cảm ơn đặc biệt",
    "For idevice, the library SideInstaller talks to your iPhone through. None of this exists without it.":
        "Vì idevice, thư viện mà SideInstaller dùng để giao tiếp với iPhone của bạn. Không có nó thì mọi thứ này đều không tồn tại.",
    "For the support, and for spotting the bugs that got fixed because of it.":
        "Vì đã hỗ trợ và phát hiện những lỗi sau đó được sửa.",
    "For the Japanese translation.": "Vì bản dịch tiếng Nhật.",
    "For the Korean translation.": "Vì bản dịch tiếng Hàn.",
    "For the Turkish translation.": "Vì bản dịch tiếng Thổ Nhĩ Kỳ.",

    "Built with": "Được xây dựng với",
    "The open source work this app is built on:":
        "Những dự án mã nguồn mở mà ứng dụng này dựa trên:",
    "Pairing, the tunnel and the install itself. By jkcoxson, MIT.":
        "Ghép nối, đường hầm và chính việc cài đặt. Của jkcoxson, giấy phép MIT.",
    "Apple ID sign in, certificates and signing on the device. By nab138, MIT.":
        "Đăng nhập Apple ID, chứng chỉ và ký ngay trên máy. Của nab138, giấy phép MIT.",
    "The code signer isideload uses for each app. By Dadoum, LGPL-2.1.":
        "Công cụ ký mã mà isideload dùng cho từng ứng dụng. Của Dadoum, giấy phép LGPL-2.1.",
    "The sideloading app this installs for you.":
        "Ứng dụng sideload mà ứng dụng này cài giúp bạn.",
    "Runs sideloaded apps without spending an app slot on each one.":
        "Chạy các ứng dụng sideload mà không tốn một suất ứng dụng cho mỗi cái.",
    "The developer disk image location spoofing mounts. Mirrored by doronz88.":
        "Ảnh đĩa nhà phát triển mà chức năng giả lập vị trí gắn kết. Được doronz88 lưu bản sao.",

    "Where to get it": "Nơi tải ứng dụng",
    "Only the builds on the official install page and repository are mine. Anyone can fork the source, add a credential stealer and ship it under the same name and icon — so don't trust your Apple ID to a copy from anywhere else.":
        "Chỉ những bản dựng trên trang cài đặt và kho mã chính thức mới là của tôi. Bất kỳ ai cũng có thể fork mã nguồn, thêm mã đánh cắp thông tin đăng nhập rồi phát hành với cùng tên và biểu tượng — vì vậy đừng giao Apple ID của bạn cho một bản sao lấy từ nơi khác.",
    "Install page": "Trang cài đặt",
    "Terms": "Điều khoản",

    // MARK: - Madeira

    "%@ needs iOS %@ or later. This iPhone runs iOS %@.":
        "%@ cần iOS %@ trở lên. iPhone này đang chạy iOS %@.",
    "%@ needs iOS %@ or later. Their iPhone runs iOS %@.":
        "%@ cần iOS %@ trở lên. iPhone của họ đang chạy iOS %@.",
    "Open Madeira from your Home Screen.": "Mở Madeira từ Màn hình chính.",
    "In its setup, under “Set up JIT”, pick “In-app with pairing file”: SideInstaller already put the file there, so tap “Continue”.":
        "Trong phần thiết lập của nó, ở mục “Set up JIT”, chọn “In-app with pairing file”: SideInstaller đã đặt sẵn tệp ở đó, nên hãy chạm vào “Continue”.",
    "In its setup, under “Set up JIT”, pick how this iPhone gets JIT.":
        "Trong phần thiết lập của nó, ở mục “Set up JIT”, chọn cách iPhone này có JIT.",
    "Its signing lasts 7 days. Before they run out, refresh it here under Tools › Sideloaded apps.":
        "Chữ ký của nó có hiệu lực 7 ngày. Trước khi hết hạn, hãy gia hạn tại đây trong Công cụ › Ứng dụng sideload.",
    "This pairing file has no RPPairing record, the only kind %@ reads.":
        "Tệp ghép nối này không có bản ghi RPPairing, loại duy nhất mà %@ đọc được.",
    "Runs Windows PC games on your iPhone. By Will Faust, GPL-3.0.":
        "Chạy game PC Windows trên iPhone của bạn. Của Will Faust, giấy phép GPL-3.0.",

    // MARK: - App ID cost

    "App IDs for this app": "App ID cho ứng dụng này",
    "Cost": "Cần dùng",
    "Left now": "Còn lại",
    "Left after": "Còn sau đó",
    "New App IDs": "App ID mới",
    "This Apple ID doesn't have enough App IDs left: this app needs %d, and %d are left. Each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "Apple ID này không còn đủ App ID: ứng dụng này cần %d, nhưng chỉ còn %d. Mỗi App ID được tính trong 7 ngày, nên hãy chờ vài App ID hết hạn hoặc đăng nhập bằng Apple ID khác.",
    "The next one frees up on %@.": "App ID tiếp theo được giải phóng vào %@.",
    "Your Apple ID already has every App ID this app needs, so installing it uses none.":
        "Apple ID của bạn đã có mọi App ID mà ứng dụng này cần, nên cài nó không tốn App ID nào.",
    "Signing registers one App ID for the app, and its extensions share it. It counts for 7 days.":
        "Khi ký, chỉ một App ID được đăng ký cho ứng dụng, và các tiện ích mở rộng của nó dùng chung App ID này. App ID đó được tính trong 7 ngày.",
    "This Apple ID can register %d a week.":
        "Apple ID này đăng ký được %d App ID mỗi tuần.",

    // MARK: - Links (sideinstaller://install, sideinstaller://pairingFile)

    "Install from a link?": "Cài đặt từ liên kết?",
    "Download and install": "Tải xuống và cài đặt",
    "SideInstaller will download this .ipa, then sign it with your Apple ID and install it. Only go ahead if you trust where the link came from.":
        "SideInstaller sẽ tải .ipa này xuống, ký bằng Apple ID của bạn rồi cài đặt. Chỉ tiếp tục nếu bạn tin nguồn của liên kết.",
    "It replaces %@, the custom .ipa you have now.": "Nó sẽ thay %@, IPA tùy chọn bạn đang có.",
    "Use SideStore's pairing file?": "Dùng tệp ghép nối của SideStore?",
    "Import this pairing file?": "Nhập tệp ghép nối này?",
    "Import": "Nhập",
    "SideStore sent back the pairing file it has. SideInstaller will connect to this iPhone with it.":
        "SideStore đã gửi lại tệp ghép nối nó đang có. SideInstaller sẽ dùng tệp này để kết nối với iPhone này.",
    "A link sent SideInstaller a pairing file. Only import it if you asked for one: SideInstaller will connect to this iPhone with it.":
        "Một liên kết đã gửi cho SideInstaller một tệp ghép nối. Chỉ nhập nếu chính bạn đã yêu cầu: SideInstaller sẽ dùng tệp này để kết nối với iPhone này.",
    "It replaces %@.": "Nó sẽ thay %@.",
    "It replaces the pairing file in use now.": "Nó sẽ thay tệp ghép nối đang dùng.",
    "Get it from SideStore": "Lấy từ SideStore",
    "SideStore opens and sends back the pairing file it has.":
        "SideStore sẽ mở ra và gửi lại tệp ghép nối nó đang có.",
    "SideStore isn't installed on this iPhone, so there's no pairing file to get from it.":
        "SideStore chưa được cài trên iPhone này, nên không có tệp ghép nối nào để lấy.",
    "SideInstaller takes the pairing file LiveContainer's built-in SideStore has.":
        "SideInstaller sẽ lấy tệp ghép nối mà SideStore tích hợp trong LiveContainer đang có.",
    "This is the pairing file LiveContainer's built-in SideStore has. SideInstaller will connect to this iPhone with it.":
        "Đây là tệp ghép nối mà SideStore tích hợp trong LiveContainer đang có. SideInstaller sẽ dùng tệp này để kết nối với iPhone này.",
    "In LiveContainer's Multitask Mode, SideInstaller can't open the built-in SideStore's files. Open SideInstaller in LiveContainer without Multitask Mode, then try again, or tap “Import pairing file” and pick the file your computer made.":
        "Trong Chế độ Đa nhiệm của LiveContainer, SideInstaller không mở được các tệp của SideStore tích hợp. Hãy mở SideInstaller trong LiveContainer mà không dùng Chế độ Đa nhiệm rồi thử lại, hoặc chạm “Nhập tệp ghép nối” và chọn tệp máy tính đã tạo.",
    "Inside LiveContainer, SideStore can't send its pairing file back to SideInstaller, and LiveContainer's built-in SideStore has none that SideInstaller can use. Tap “Import pairing file” and pick the file your computer made, or import one into SideStore first, then try again here.":
        "Trong LiveContainer, SideStore không gửi lại được tệp ghép nối cho SideInstaller, và SideStore tích hợp trong LiveContainer cũng không có tệp nào SideInstaller dùng được. Hãy chạm “Nhập tệp ghép nối” và chọn tệp máy tính đã tạo, hoặc nhập một tệp vào SideStore trước, rồi quay lại đây thử lại.",
    "That install link has no .ipa in it. It needs ?url= followed by the https:// address the .ipa downloads from.":
        "Liên kết cài đặt đó không chứa .ipa nào. Nó cần ?url= theo sau là địa chỉ https:// để tải .ipa.",
    "That link was meant to carry a pairing file, but what it holds can't be read.":
        "Liên kết đó lẽ ra chứa một tệp ghép nối, nhưng không đọc được nội dung.",
    "That link carries a file, but it isn't a pairing file.":
        "Liên kết đó có chứa một tệp, nhưng không phải tệp ghép nối.",

    // MARK: - Report a problem

    "Report a problem": "Báo cáo sự cố",
    "Report this problem": "Báo cáo sự cố này",
    "Opens a GitHub issue with this app's details, its log and crash logs.":
        "Mở một issue trên GitHub kèm thông tin ứng dụng, nhật ký và nhật ký sự cố.",
    "What happened?": "Đã xảy ra chuyện gì?",
    "What were you doing, and what went wrong?": "Bạn đang làm gì, và điều gì đã bị lỗi?",
    "Say what you tapped, what you expected and what happened instead. English is best, but any language is fine.":
        "Hãy kể bạn đã nhấn gì, bạn mong đợi điều gì và điều gì đã xảy ra. Tiếng Anh là tốt nhất, nhưng ngôn ngữ nào cũng được.",
    "Included": "Đính kèm",
    "Device": "Thiết bị",
    "App": "Ứng dụng",
    "Stopped at": "Dừng ở",
    "not connected": "chưa kết nối",
    "none": "không có",
    "made on this iPhone": "tạo trên iPhone này",
    "Runs inside LiveContainer": "Chạy bên trong LiveContainer",
    "on": "bật",
    "off": "tắt",
    "unknown": "không rõ",
    "yes": "có",
    "no": "không",
    "latest": "mới nhất",
    "custom server": "máy chủ tùy chỉnh",
    "Auto, starts with %@": "Tự động, bắt đầu với %@",
    "Error": "Lỗi",
    "Activity log": "Nhật ký hoạt động",
    "%d lines": "%d dòng",
    "Your Apple ID, device name, serial numbers and keys are taken out of the log first.":
        "Apple ID, tên thiết bị, số sê-ri và khóa được xóa khỏi nhật ký trước.",
    "Crash logs": "Nhật ký sự cố",
    "Looking for crash logs …": "Đang tìm nhật ký sự cố …",
    "Look for crash logs on this iPhone": "Tìm nhật ký sự cố trên iPhone này",
    "Look again": "Tìm lại",
    "No crash logs from SideStore, LiveContainer or Madeira in the last %d days.":
        "Không có nhật ký sự cố nào của SideStore, LiveContainer hoặc Madeira trong %d ngày qua.",
    "Open a GitHub issue": "Mở issue trên GitHub",
    "Share the report": "Chia sẻ báo cáo",
    "Preview the report": "Xem trước báo cáo",
    "Report": "Báo cáo",
    "The issue opens filled in. When the log is too long for that, SideInstaller copies it for you to paste at the end of the issue. The whole report is also saved in %@.":
        "Issue mở ra với nội dung đã điền sẵn. Khi nhật ký quá dài để điền, SideInstaller sẽ sao chép nó để bạn dán vào cuối issue. Toàn bộ báo cáo cũng được lưu trong %@.",
    "Files › On My iPhone": "Tệp › Trên iPhone của tôi",
    "Copy the full log": "Sao chép toàn bộ nhật ký",
    "Paste the log into the issue": "Dán nhật ký vào issue",
    "Open GitHub": "Mở GitHub",
    "The full log is too long to fill in, so SideInstaller copied it. On GitHub, tap the end of the text, choose Paste, then submit the issue.":
        "Nhật ký đầy đủ quá dài để điền sẵn, nên SideInstaller đã sao chép nó. Trên GitHub, chạm vào cuối văn bản, chọn Dán, rồi gửi issue.",
    "Describe the problem above first.": "Hãy mô tả sự cố ở trên trước.",
    "Couldn't save the report: %@": "Không thể lưu báo cáo: %@",

    // MARK: - Official download check

    "Did you download SideInstaller from sideinstaller.net?":
        "Bạn đã tải SideInstaller từ sideinstaller.net phải không?",
    "SideInstaller is open source, so anyone can publish a modified copy that steals the Apple ID typed into it. Only sideinstaller.net is official.":
        "SideInstaller là mã nguồn mở, nên bất kỳ ai cũng có thể phát hành một bản đã chỉnh sửa để đánh cắp Apple ID được nhập vào. Chỉ sideinstaller.net là chính thức.",
    "Yes, from sideinstaller.net":
        "Có, từ sideinstaller.net",
    "No, or I'm not sure":
        "Không, hoặc tôi không chắc",
    "Don't sign in with this copy":
        "Đừng đăng nhập bằng bản này",
    "Copies from anywhere other than sideinstaller.net are unofficial and may have been changed to steal your Apple ID. Delete this one and install SideInstaller from sideinstaller.net, then sign in there.":
        "Các bản tải từ nơi khác ngoài sideinstaller.net không chính thức và có thể đã bị chỉnh sửa để đánh cắp Apple ID của bạn. Hãy xoá bản này, cài SideInstaller từ sideinstaller.net rồi đăng nhập ở đó.",
    "Open sideinstaller.net":
        "Mở sideinstaller.net",
    "Back":
        "Quay lại",
    "I understand the risks":
        "Tôi hiểu các rủi ro",
    "Use an unofficial copy?":
        "Dùng bản không chính thức?",
    "If this copy was changed, it can send your Apple ID and password to someone else. Continue only if you trust where it came from.":
        "Nếu bản này đã bị chỉnh sửa, nó có thể gửi Apple ID và mật khẩu của bạn cho người khác. Chỉ tiếp tục nếu bạn tin tưởng nguồn tải.",

    // MARK: - Side by Side: their address, and the pairing file SideInstaller gets

    "Couldn't reach their iPhone at %@. Check the address (Settings › Wi-Fi › ⓘ on their iPhone), that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "Không kết nối được tới iPhone của họ ở %@. Hãy kiểm tra địa chỉ (Cài đặt › Wi-Fi › ⓘ trên iPhone của họ), hai iPhone có cùng một mạng Wi-Fi không, và Mạng cục bộ đã được bật cho SideInstaller trong Cài đặt của iPhone này chưa. Mạng khách và mạng công cộng thường ngăn các thiết bị kết nối với nhau.",
    "Their iPhone": "iPhone của họ",
    "They tapped “Don't Trust” on their iPhone. Start again, and have them tap Trust.":
        "Họ đã chạm “Không tin cậy” trên iPhone của họ. Hãy bắt đầu lại và nhờ họ chạm Tin cậy.",
    "Pairs from its Settings": "Ghép nối từ Cài đặt",
    "Waiting for them to tap Trust…": "Đang đợi họ chạm Tin cậy…",
    "Tap Trust on their iPhone": "Chạm Tin cậy trên iPhone của họ",
    "On their iPhone: Settings › Wi-Fi › ⓘ next to the network, then “IP Address”.":
        "Trên iPhone của họ: Cài đặt › Wi-Fi › ⓘ cạnh tên mạng, rồi xem “Địa chỉ IP”.",
    "Unlock their iPhone, then tap Trust in the prompt that comes up.":
        "Mở khóa iPhone của họ, rồi chạm Tin cậy trong lời nhắc hiện ra.",
    "This iPhone is %@, so theirs will look similar.": "iPhone này là %@, nên địa chỉ của họ sẽ tương tự.",
    "“%@” isn't an IPv4 address. It should look like 192.168.1.42.":
        "“%@” không phải là địa chỉ IPv4. Nó phải có dạng 192.168.1.42.",
    "Do you have the device's IP?": "Bạn có địa chỉ IP của thiết bị không?",
    "Optional": "Không bắt buộc",
    "SideInstaller asks their iPhone to pair directly. Needed below iOS 27.":
        "SideInstaller yêu cầu iPhone của họ ghép nối trực tiếp. Cần thiết với iOS dưới 27.",
    "Their iPhone pairs from its own Settings, which needs iOS 27.":
        "iPhone của họ tự ghép nối từ Cài đặt của máy, việc này cần iOS 27.",
    "IP address": "Địa chỉ IP",
    "Their iPhone runs iOS %@. From iOS 26.4 on, SideInstaller can't use the pairing their iPhone gives over Wi-Fi, so it needs a pairing file made on a computer.":
        "iPhone của họ đang chạy iOS %@. Từ iOS 26.4 trở đi, SideInstaller không dùng được kiểu ghép nối mà iPhone của họ cấp qua Wi-Fi, nên cần tệp ghép nối tạo trên máy tính.",
    "Open SideInstaller. Its pairing file is already in place.":
        "Mở SideInstaller. Tệp ghép nối đã có sẵn trong đó.",
    "Open SideInstaller and import a pairing file made on a computer.":
        "Mở SideInstaller và nhập tệp ghép nối tạo trên máy tính.",
    "%@ is an address this iPhone already holds. Side by Side installs onto someone else's iPhone, so use theirs. To install on this one, use the Install tab.":
        "%@ là địa chỉ mà chính chiếc iPhone này đang dùng. Side by Side cài lên iPhone của người khác, nên hãy dùng địa chỉ của họ. Để cài lên máy này, hãy dùng tab Cài ứng dụng.",
    "Their iPhone runs iOS %@. From iOS 26.4 on, %@ can't use the pairing their iPhone gives over Wi-Fi. iOS 27 pairs from its own Settings instead, which works: update their iPhone, then try again and answer No when asked for its IP.":
        "iPhone của họ đang chạy iOS %@. Từ iOS 26.4 trở đi, %@ không dùng được kiểu ghép nối mà iPhone của họ cấp qua Wi-Fi. iOS 27 thì ghép nối từ Cài đặt của chính nó, cách này hoạt động: hãy cập nhật iPhone của họ, rồi thử lại và chọn Không khi được hỏi địa chỉ IP.",

    // MARK: - AltStore

    "couldn't reach %@: %@":
        "không kết nối được tới %@: %@",
    "%@ answered HTTP %d":
        "%@ phản hồi HTTP %d",
    "%@'s list of apps couldn't be read (%@). Something on this network may have replaced it.":
        "không đọc được danh sách ứng dụng của %@ (%@). Có thể thứ gì đó trên mạng này đã thay thế nó.",
    "the %@ that arrived isn't the file %@ lists, so it isn't installed. Try again later.":
        "%@ nhận được không phải là tệp mà %@ liệt kê, nên sẽ không được cài đặt. Hãy thử lại sau.",
    "%@ lists no version of %@ that runs on iOS %@.":
        "%@ không có phiên bản %@ nào chạy được trên iOS %@.",
    "Open AltStore from your Home Screen and sign in with your Apple ID.":
        "Mở AltStore từ Màn hình chính và đăng nhập bằng Apple ID của bạn.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings. Its pairing file is already in place, so the setup skips pairing.":
        "Để cài đặt và gia hạn ứng dụng mà không cần máy tính, chạm vào “Set up Remote AltServer” trong phần Cài đặt của AltStore. Tệp ghép nối đã có sẵn, nên quá trình thiết lập sẽ bỏ qua bước ghép nối.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings and follow its steps.":
        "Để cài đặt và gia hạn ứng dụng mà không cần máy tính, chạm vào “Set up Remote AltServer” trong phần Cài đặt của AltStore và làm theo các bước.",
    "Open AltStore and sign in with the same Apple ID.":
        "Mở AltStore và đăng nhập bằng cùng Apple ID đó.",

    // MARK: - Developer team

    "Free · %@": "Miễn phí · %@",
    "Paid · %@": "Trả phí · %@",
    "This Apple Account is on %d developer teams. Pick the one that signs.":
        "Apple Account này thuộc %d nhóm nhà phát triển. Hãy chọn nhóm dùng để ký.",
    "Which Team?": "Nhóm nào?",
    "Signed this copy of SideInstaller": "Đã ký bản SideInstaller này",
    "A free team's apps last 7 days; a paid team's last a year.":
        "Ứng dụng do nhóm miễn phí ký dùng được 7 ngày; do nhóm trả phí ký dùng được một năm.",
    "An app installed with another team isn't replaced: signing it with this one installs a second copy.":
        "Ứng dụng đã cài bằng nhóm khác sẽ không bị thay thế: ký bằng nhóm này sẽ cài thêm một bản thứ hai.",
    "SideInstaller remembers the pick for this Apple ID. To pick again, open Settings › Account, swipe the Apple ID left and tap Team.":
        "SideInstaller sẽ nhớ lựa chọn này cho Apple ID. Để chọn lại, mở Cài đặt › Tài khoản, vuốt sang trái trên Apple ID đó rồi chạm vào Nhóm.",
    "No developer team was picked, so the sign-in stopped.":
        "Chưa chọn nhóm nhà phát triển nào nên đã dừng đăng nhập.",
    "Your Apple Account is on more than one developer team. Open SideInstaller and pick the one that signs.":
        "Apple Account của bạn thuộc nhiều nhóm nhà phát triển. Hãy mở SideInstaller và chọn nhóm dùng để ký.",
    "Pick the team again?": "Chọn lại nhóm?",
    "Pick Again": "Chọn lại",
    "The next sign-in with “%@” asks which developer team signs.":
        "Lần đăng nhập tiếp theo bằng “%@” sẽ hỏi ký bằng nhóm nhà phát triển nào.",
    // Shortcuts actions (ShortcutsSupport.swift and the *Shortcuts.swift files).
    "%@ can't be refreshed: SideInstaller has no IPA to sign it again from. Refresh it in whatever installed it, or import its .ipa into SideInstaller first.":
        "Không thể gia hạn %@: SideInstaller không có tệp IPA để ký lại. Hãy gia hạn trong ứng dụng đã cài nó, hoặc nhập tệp .ipa của nó vào SideInstaller trước.",
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Install it again from the Install tab, with that IPA or a newer one. It keeps its data.":
        "Lần này %@ phải được ký lại, nhưng SideInstaller không có tệp IPA đã dùng để cài ứng dụng. Hãy cài lại từ tab Cài ứng dụng, bằng tệp IPA đó hoặc một tệp mới hơn. Ứng dụng giữ nguyên dữ liệu.",
    "%@ is installed.":
        "%@ đã được cài đặt.",
    "Apple is asking you to finish signing in. Continue in SideInstaller to answer it.":
        "Apple đang yêu cầu bạn hoàn tất đăng nhập. Hãy tiếp tục trong SideInstaller để trả lời.",
    "LocalDevVPN is connected.":
        "LocalDevVPN đã được kết nối.",
    "LocalDevVPN isn't connected. Continue in SideInstaller to connect it.":
        "LocalDevVPN chưa được kết nối. Hãy tiếp tục trong SideInstaller để kết nối.",
    "No route is playing.":
        "Không có lộ trình nào đang phát.",
    "Open SideInstaller and accept its terms first.":
        "Hãy mở SideInstaller và chấp nhận điều khoản của ứng dụng trước.",
    "Hand over SideInstaller's pairing file? Whoever holds it can install apps on this iPhone, read their data and debug them. Only continue if you trust where it's going.":
        "Giao tệp ghép nối của SideInstaller? Ai giữ tệp này có thể cài ứng dụng lên iPhone này, đọc dữ liệu của chúng và gỡ lỗi chúng. Chỉ tiếp tục nếu bạn tin nơi nhận tệp.",
    "Pick where the route starts, or set a location first.":
        "Hãy chọn nơi lộ trình bắt đầu, hoặc đặt một vị trí trước.",
    "Route started: %@, about %@.":
        "Đã bắt đầu lộ trình: %@, khoảng %@.",
    "That place has no coordinates. Pick it on the map, or type its address.":
        "Địa điểm đó không có tọa độ. Hãy chọn trên bản đồ hoặc nhập địa chỉ.",
    "The install didn't start. Open SideInstaller to see why.":
        "Việc cài đặt chưa bắt đầu. Hãy mở SideInstaller để xem lý do.",

    // MARK: - Sources

    "Suggested":
        "Gợi ý",

    "Paste the link of a SideStore or AltStore source, or of a .json source file. Its apps, their updates and release notes show here.":
        "Dán liên kết của một nguồn SideStore hoặc AltStore, hoặc của một tệp nguồn .json. Ứng dụng, bản cập nhật và ghi chú phát hành của nguồn sẽ hiện ở đây.",

    "Sources":
        "Nguồn",
    "Add a source":
        "Thêm nguồn",
    "Add":
        "Thêm",
    "Apps":
        "Ứng dụng",
    "Updates":
        "Cập nhật",
    "Update":
        "Cập nhật",
    "Your sources":
        "Nguồn của bạn",
    "All sources":
        "Tất cả các nguồn",
    "Check for updates":
        "Kiểm tra cập nhật",
    "Copy link":
        "Sao chép liên kết",
    "Source options":
        "Tùy chọn nguồn",
    "Loading…":
        "Đang tải…",
    "What's new":
        "Có gì mới",
    "Version history":
        "Lịch sử phiên bản",
    "This version has no release notes.":
        "Phiên bản này không có ghi chú phát hành.",
    "%d update":
        "%d bản cập nhật",
    "%d updates":
        "%d bản cập nhật",
    "%d source":
        "%d nguồn",
    "%d sources":
        "%d nguồn",
    "Update to %@":
        "Cập nhật lên %@",
    "Install %@ %@?":
        "Cài %@ %@?",
    "Version %@ · from %@":
        "Phiên bản %@ · từ %@",
    "%@ installed · %@ available":
        "Đã cài %@ · có %@",
    "%@ installed · up to date":
        "Đã cài %@ · mới nhất",
    "That source is already added.":
        "Nguồn đó đã được thêm.",
    "The source answered with HTTP %d.":
        "Nguồn trả về HTTP %d.",
    "Couldn't reach the source: %@":
        "Không thể kết nối tới nguồn: %@",
    "That isn't a source link. Paste the whole https:// address of the source.":
        "Đó không phải liên kết nguồn. Hãy dán toàn bộ địa chỉ https:// của nguồn.",
    "That link didn't return a source. It has to be the source's JSON file itself.":
        "Liên kết đó không trả về nguồn. Nó phải là chính tệp JSON của nguồn.",
    "Downloads the IPA from the source, then signs it with your Apple ID and installs it, as a custom .ipa would be.":
        "Tải IPA từ nguồn, rồi ký bằng Apple ID của bạn và cài đặt, giống như một .ipa tùy chỉnh.",
    "This version is older than the newest one. It's installed over the copy on this iPhone, which may not open data a newer version saved.":
        "Phiên bản này cũ hơn bản mới nhất. Nó được cài đè lên bản trên iPhone này và có thể không mở được dữ liệu mà phiên bản mới hơn đã lưu.",
    "This version is older than the one on this iPhone (%@). Installed over it, it may not open data the newer version saved.":
        "Phiên bản này cũ hơn bản trên iPhone này (%@). Khi cài đè lên, nó có thể không mở được dữ liệu mà phiên bản mới hơn đã lưu.",

    // MARK: - JIT

    "%@ has the JIT memory it asked for, so SideInstaller let go of it. JIT stays on until it quits.":
        "%@ đã có bộ nhớ JIT mà nó yêu cầu, nên SideInstaller đã tách khỏi nó. JIT vẫn bật cho đến khi ứng dụng thoát.",
    "%@ of JIT memory prepared": "Đã chuẩn bị %@ bộ nhớ JIT",
    "%d app can use JIT": "%d ứng dụng có thể dùng JIT",
    "%d apps can use JIT": "%d ứng dụng có thể dùng JIT",
    "Search by name or bundle ID": "Tìm theo tên hoặc bundle id",
    "Attach and detach": "Gắn rồi tách",
    "Attaching the debugger": "Đang gắn trình gỡ lỗi",
    "Auto: %@": "Tự động: %@",
    "Connecting to this iPhone's debugger": "Đang kết nối tới trình gỡ lỗi của iPhone này",
    "Couldn't open %@ under the debugger: %@": "Không thể mở %@ dưới trình gỡ lỗi: %@",
    "Couldn't reach the debugger on this iPhone: %@":
        "Không thể kết nối tới trình gỡ lỗi trên iPhone này: %@",
    "Enable JIT": "Bật JIT",
    "JIT is on for %@ until it quits.": "JIT đã bật cho %@ cho đến khi ứng dụng thoát.",
    "JIT is on. SideInstaller stays attached while %@ runs: keep SideInstaller in the background, since closing it ends JIT.":
        "JIT đã bật. SideInstaller vẫn gắn vào trong khi %@ chạy: hãy để SideInstaller chạy nền, vì đóng nó sẽ kết thúc JIT.",
    "JIT needs Developer Mode. Turn it on under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "JIT cần Chế độ nhà phát triển. Hãy bật trong Cài đặt › Quyền riêng tư & Bảo mật › Chế độ nhà phát triển, và xác nhận sau khi khởi động lại.",
    "JIT on for %@": "JIT đang bật cho %@",
    "Legacy": "Cũ",
    "No app on this iPhone is signed for development, which a debugger needs. Install the app with SideStore or SideInstaller, which sign apps that way, then load the apps again.":
        "Không có ứng dụng nào trên iPhone này được ký để phát triển, điều mà trình gỡ lỗi cần. Hãy cài ứng dụng bằng SideStore hoặc SideInstaller, vốn ký ứng dụng theo cách đó, rồi tải lại danh sách ứng dụng.",
    "No apps can use JIT": "Không có ứng dụng nào dùng được JIT",
    "Opening %@": "Đang mở %@",
    "Quit %@": "Thoát %@",
    "The debugger couldn't attach to %@ (%@). Install it again with SideStore or SideInstaller, which sign apps so a debugger can attach.":
        "Trình gỡ lỗi không gắn được vào %@ (%@). Hãy cài lại nó bằng SideStore hoặc SideInstaller, vốn ký ứng dụng để trình gỡ lỗi gắn vào được.",
    "The debugger lost %@ (%@). Open it with JIT again.":
        "Trình gỡ lỗi đã mất kết nối với %@ (%@). Hãy mở lại nó bằng JIT.",
    "Universal": "Phổ quát",

    // MARK: - Mobile Data Mode (beta)

    "Next, SideInstaller signs in to Apple, downloads the app and has Apple sign it, which needs the internet.":
        "Tiếp theo, SideInstaller đăng nhập Apple, tải ứng dụng về và nhờ Apple ký nó, việc này cần internet.",
    "Next, SideInstaller signs in to Apple, which needs the internet.":
        "Tiếp theo, SideInstaller đăng nhập Apple, việc này cần internet.",
    "Next, Apple signs the app, which needs the internet.":
        "Tiếp theo, Apple ký ứng dụng, việc này cần internet.",
    "Next, SideInstaller downloads the developer disk image, which needs the internet.":
        "Tiếp theo, SideInstaller tải ảnh đĩa nhà phát triển về, việc này cần internet.",
    "Next, Apple signs the developer disk image for this iPhone, which needs the internet.":
        "Tiếp theo, Apple ký ảnh đĩa nhà phát triển cho iPhone này, việc này cần internet.",
    "Try Mobile Data Mode?":
        "Thử Chế độ dữ liệu di động?",
    "Mobile Data Mode works around that with Airplane Mode: you turn it on while SideInstaller connects, and off again when SideInstaller needs the internet. SideInstaller tells you when.":
        "Chế độ dữ liệu di động vượt qua điều đó bằng Chế độ máy bay: bạn bật nó khi SideInstaller kết nối và tắt lại khi SideInstaller cần internet. SideInstaller sẽ báo cho bạn khi nào.",
    "Wi-Fi is the stable way, and the safer one. To use it, turn on Wi-Fi and try again.":
        "Wi-Fi là cách ổn định, và an toàn hơn. Để dùng nó, hãy bật Wi-Fi rồi thử lại.",
    "Try Mobile Data Mode":
        "Thử Chế độ dữ liệu di động",
    "Use Wi-Fi Instead":
        "Dùng Wi-Fi",
    "Turn on Airplane Mode":
        "Bật Chế độ máy bay",
    "The connection SideInstaller kept has closed, so it needs a new one.":
        "Kết nối SideInstaller giữ lại đã đóng, nên cần một kết nối mới.",
    "Open Control Center: swipe down from the top-right corner of the screen.":
        "Mở Trung tâm điều khiển: vuốt xuống từ góc trên cùng bên phải màn hình.",
    "Come back to SideInstaller. It carries on by itself.":
        "Quay lại SideInstaller. Nó sẽ tự tiếp tục.",
    "Then pair this iPhone with SideInstaller in Settings, as usual.":
        "Sau đó ghép nối iPhone này với SideInstaller trong Cài đặt như thường lệ.",
    "Connecting in Airplane Mode":
        "Đang kết nối ở Chế độ máy bay",
    "Keep Airplane Mode on until SideInstaller asks you to turn it off.":
        "Giữ Chế độ máy bay bật cho đến khi SideInstaller bảo bạn tắt.",
    "Turn off Airplane Mode":
        "Tắt Chế độ máy bay",
    "SideInstaller is connected, and keeps its connection once mobile data is back.":
        "SideInstaller đã kết nối, và vẫn giữ kết nối khi dữ liệu di động trở lại.",
    "Open Control Center again.":
        "Mở lại Trung tâm điều khiển.",
    "Tap Airplane Mode to turn it off.":
        "Chạm vào Chế độ máy bay để tắt.",
    "Come back to SideInstaller. It carries on once mobile data is back.":
        "Quay lại SideInstaller. Nó sẽ tiếp tục khi dữ liệu di động trở lại.",
    "You can turn off Airplane Mode":
        "Bạn có thể tắt Chế độ máy bay",
    "SideInstaller is done with Airplane Mode for now, and keeps its connection for what you do next. Turn Airplane Mode off whenever you like.":
        "Hiện SideInstaller không cần Chế độ máy bay nữa, và vẫn giữ kết nối cho việc bạn làm tiếp theo. Tắt Chế độ máy bay bất cứ lúc nào bạn muốn.",
    "Waiting for Airplane Mode…":
        "Đang chờ Chế độ máy bay…",
    "Waiting for mobile data…":
        "Đang chờ dữ liệu di động…",
    "This iPhone is on mobile data. Continue in SideInstaller to use Mobile Data Mode.":
        "iPhone này đang dùng dữ liệu di động. Hãy tiếp tục trong SideInstaller để dùng Chế độ dữ liệu di động.",
    "Mobile data":
        "Dữ liệu di động",
    "Mobile Data Mode":
        "Chế độ dữ liệu di động",

    // My apps: the apps SideInstaller installed.
    "My apps":
        "Ứng dụng của tôi",
    "No apps yet":
        "Chưa có ứng dụng nào",
    "Apps SideInstaller installs show up here, with how long they have left.":
        "Các ứng dụng do SideInstaller cài đặt sẽ hiện ở đây, kèm thời gian còn lại.",
    "Its IPA is gone. Install it again to refresh it.":
        "Tệp IPA của ứng dụng này không còn nữa. Hãy cài lại để gia hạn.",

    // MARK: - Connecting: this iPhone by itself, and the backup connection for when that fails
    "iOS refused the connection to %@ on this iPhone, before anything was sent. It does that for this iPhone's own addresses, like the tunnel's own end. Device IP, in Settings › Backup connection, has to be the tunnel's other end: 10.7.0.1, the default. If it already is, turn Loopback off and on again, then try again.":
        "iOS đã từ chối kết nối tới %@ ngay trên iPhone này, trước khi bất cứ thứ gì được gửi đi. iOS làm vậy với các địa chỉ của chính iPhone này, như đầu đường hầm phía iPhone. IP thiết bị, trong Cài đặt › Kết nối dự phòng, phải là đầu bên kia của đường hầm: 10.7.0.1, giá trị mặc định. Nếu đã đúng như vậy, hãy tắt rồi bật lại Loopback, sau đó thử lại.",
    "This iPhone hung up on the connection as soon as it opened. From iOS 26.4 on it does that to lockdown pairing files, like this one. Pair this iPhone with itself instead: tap “Regenerate” under Tools › Pairing, or tap Install, which pairs it first.":
        "iPhone này đã ngắt kết nối ngay khi nó vừa mở. Từ iOS 26.4, nó làm vậy với các tệp ghép nối lockdown, như tệp này. Thay vào đó, hãy ghép nối iPhone này với chính nó: chạm “Tạo lại” trong Công cụ › Ghép nối, hoặc chạm Cài ứng dụng, thao tác này sẽ ghép nối trước.",
    "This iPhone hung up on the connection as soon as it opened. Since iOS 26.4 it does that to lockdown pairing files, like this one, so a new one of the same kind won't help. A remote pairing file still works: on a computer, open idevice_pair, choose “Remote pairing”, click “Create”, then “Save to file…”, and import the file under “Pairing file”.":
        "iPhone này đã ngắt kết nối ngay khi nó vừa mở. Từ iOS 26.4, nó làm vậy với các tệp ghép nối lockdown, như tệp này, nên tạo một tệp mới cùng loại cũng không giúp được gì. Tệp ghép nối “Remote pairing” vẫn dùng được: trên máy tính, mở idevice_pair, chọn “Remote pairing”, bấm “Create”, rồi “Save to file…”, và nhập tệp đó trong “Tệp ghép nối”.",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, or turn on Airplane Mode with %@ connected, then try again.":
        "iPhone này đang dùng dữ liệu di động, và khi đó iOS đóng cổng ghép nối của nó, nên %@:%d đã từ chối kết nối. Hãy kết nối Wi-Fi, hoặc bật Chế độ máy bay khi %@ đang kết nối, rồi thử lại.",
    "LocalDevVPN isn't installed, and it's gone from the App Store. Use Loopback in WireGuard instead: SideInstaller's Settings show how, under Backup connection.":
        "Chưa cài LocalDevVPN, và nó đã bị gỡ khỏi App Store. Thay vào đó, hãy dùng Loopback trong WireGuard: phần Cài đặt của SideInstaller hướng dẫn cách làm, trong Kết nối dự phòng.",
    "This iPhone hung up on the connection: from iOS 26.4 on, it does that to lockdown pairing files like this one. See the steps above.":
        "iPhone này đã ngắt kết nối: từ iOS 26.4, nó làm vậy với các tệp ghép nối lockdown như tệp này. Xem các bước ở trên.",
    "Device IP is %@, one of this iPhone's own addresses, and iOS won't let an app connect to those. In Settings › Backup connection, set Device IP back to 10.7.0.1, the default: the tunnel's other end, not its own.":
        "IP thiết bị đang là %@, một trong các địa chỉ của chính iPhone này, và iOS không cho ứng dụng kết nối tới các địa chỉ đó. Trong Cài đặt › Kết nối dự phòng, hãy đặt lại IP thiết bị thành 10.7.0.1, giá trị mặc định: đầu bên kia của đường hầm, không phải đầu của chính iPhone này.",
    "Join Wi-Fi": "Kết nối Wi-Fi",
    "SideInstaller connects to this iPhone over Wi-Fi. In the Settings app, open Wi-Fi and join a network.":
        "SideInstaller kết nối với iPhone này qua Wi-Fi. Trong ứng dụng Cài đặt, mở Wi-Fi và kết nối vào một mạng.",
    "No Wi-Fi around? In the Settings app, open Personal Hotspot and turn on “Allow Others to Join”. Nobody has to join it.":
        "Không có Wi-Fi? Trong ứng dụng Cài đặt, mở Điểm truy cập cá nhân và bật “Cho phép người khác kết nối”. Không cần ai kết nối vào cả.",
    "Couldn't connect to this iPhone": "Không thể kết nối với iPhone này",
    "Add Loopback to it from SideInstaller: Settings › Backup connection.":
        "Thêm Loopback vào đó từ SideInstaller: Cài đặt › Kết nối dự phòng.",
    "The address in Settings › Backup connection › Device IP is one this iPhone already holds, so there's nothing at the other end to connect to.":
        "Địa chỉ trong Cài đặt › Kết nối dự phòng › IP thiết bị là địa chỉ mà iPhone này đã có, nên không có gì ở đầu bên kia để kết nối.",
    "If you reach GitHub through a VPN or proxy app, turn it on, then tap Install again.":
        "Nếu bạn vào GitHub qua một ứng dụng VPN hoặc proxy, hãy bật ứng dụng đó, rồi chạm lại vào Cài ứng dụng.",
    "Then tap Install.": "Sau đó chạm vào Cài ứng dụng.",
    "From iOS 26.4 on it has to be a remote pairing file: this iPhone hangs up on apps that use a lockdown one, like jitterbugpair's.":
        "Từ iOS 26.4, đó phải là tệp “Remote pairing”: iPhone này ngắt kết nối với các ứng dụng dùng tệp lockdown, như tệp của jitterbugpair.",
    "The pairing file you imported is a lockdown one. Since iOS 26.4, this iPhone hangs up on apps that use those, so it can't connect, and a new one of the same kind won't either.":
        "Tệp ghép nối bạn đã nhập là loại lockdown. Từ iOS 26.4, iPhone này ngắt kết nối với các ứng dụng dùng loại tệp đó, nên tệp này không kết nối được, và một tệp mới cùng loại cũng vậy.",
    "WireGuard is on, but nothing comes back through it. Turn on the tunnel named Loopback in it, then try again.":
        "WireGuard đang bật, nhưng không có gì quay lại qua nó. Hãy bật đường hầm tên Loopback trong đó, rồi thử lại.",
    "Turn on Loopback": "Bật Loopback",
    "Set up Loopback": "Thiết lập Loopback",
    "Loopback is off": "Loopback đang tắt",
    "Wi-Fi off": "Wi-Fi đang tắt",
    "iOS only lets SideInstaller connect to this iPhone through a loopback VPN. You set it up once.":
        "iOS chỉ cho SideInstaller kết nối với iPhone này qua một VPN loopback. Bạn chỉ cần thiết lập một lần.",
    "Loopback isn't on. Turn it on in WireGuard, then try again. If you haven't set it up yet, SideInstaller's Settings show how, under Backup connection.":
        "Loopback chưa bật. Hãy bật nó trong WireGuard rồi thử lại. Nếu bạn chưa thiết lập, phần Cài đặt của SideInstaller có hướng dẫn, trong mục Kết nối dự phòng.",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, then try again.":
        "SideInstaller kết nối với iPhone này qua Wi-Fi. Hãy tham gia một mạng rồi thử lại.",
    "SideInstaller connects to this iPhone over Wi-Fi, with Loopback on. With a lockdown pairing file made on a computer, it needs no VPN.":
        "SideInstaller kết nối với iPhone này qua Wi-Fi, khi Loopback đang bật. Với tệp ghép nối lockdown tạo trên máy tính, ứng dụng không cần VPN.",
    "Ready": "Sẵn sàng",
    "Backup connection on": "Kết nối dự phòng đang bật",
    "No Wi-Fi or hotspot": "Không có Wi-Fi hay điểm truy cập",
    "Couldn't connect": "Không thể kết nối",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, or turn on Personal Hotspot, then try again.":
        "SideInstaller kết nối với iPhone này qua Wi-Fi. Hãy kết nối vào một mạng, hoặc bật Điểm truy cập cá nhân, rồi thử lại.",
    "Try the other network first: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot.":
        "Hãy thử mạng còn lại trước: Điểm truy cập cá nhân nếu bạn đang dùng Wi-Fi, hoặc Wi-Fi nếu bạn đang dùng Điểm truy cập cá nhân.",
    "SideInstaller couldn't connect to this iPhone. Try the other network: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot. If that doesn't work either, set up the backup connection: it's in SideInstaller's Settings, under Backup connection.":
        "SideInstaller không thể kết nối với iPhone này. Hãy thử mạng còn lại: Điểm truy cập cá nhân nếu bạn đang dùng Wi-Fi, hoặc Wi-Fi nếu bạn đang dùng Điểm truy cập cá nhân. Nếu vẫn không được, hãy thiết lập kết nối dự phòng: trong Cài đặt của SideInstaller, mục Kết nối dự phòng.",
    "SideInstaller connects to this iPhone over Wi-Fi. No Wi-Fi around? Turn on Personal Hotspot instead: nobody has to join it.":
        "SideInstaller kết nối với iPhone này qua Wi-Fi. Không có Wi-Fi? Hãy bật Điểm truy cập cá nhân: không cần ai kết nối vào cả.",
    "Use the backup connection": "Dùng kết nối dự phòng",
    "Still not connecting? Use the backup connection:":
        "Vẫn chưa kết nối được? Hãy dùng kết nối dự phòng:",
    "You only need this when SideInstaller can't connect to this iPhone by itself.":
        "Bạn chỉ cần đến nó khi SideInstaller không thể tự kết nối với iPhone này.",
    "Loopback is a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "Loopback là một VPN bạn bật trong ứng dụng WireGuard miễn phí. Nó chỉ nằm trên iPhone này và chỉ truyền kết nối của SideInstaller, không truyền lưu lượng internet của bạn.",
    "It goes through Loopback, a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "Kết nối này đi qua Loopback, một VPN bạn bật trong ứng dụng WireGuard miễn phí. Nó chỉ nằm trên iPhone này và chỉ truyền kết nối của SideInstaller, không truyền lưu lượng internet của bạn.",
    "Loopback works only on Wi-Fi, and only while SideInstaller is open.":
        "Loopback chỉ hoạt động khi có Wi-Fi, và chỉ khi SideInstaller đang mở.",
    "iOS runs one VPN at a time, so turning on Loopback turns off any other.":
        "iOS chỉ chạy một VPN tại một thời điểm, nên bật Loopback sẽ tắt mọi VPN khác.",
    "Backup connection": "Kết nối dự phòng",
    "This iPhone is on mobile data, and iOS doesn't accept new connections over %@ then.":
        "iPhone này đang dùng dữ liệu di động, và khi đó iOS không nhận kết nối mới qua %@.",
    "Wi-Fi or Personal Hotspot is simpler: with either on, SideInstaller connects by itself. Turn one on and try again.":
        "Dùng Wi-Fi hoặc Điểm truy cập cá nhân sẽ đơn giản hơn: khi bật một trong hai, SideInstaller tự kết nối. Hãy bật một cái rồi thử lại.",
    "Use Wi-Fi or Hotspot Instead": "Dùng Wi-Fi hoặc điểm truy cập",
    "Tap Airplane Mode to turn it on. Leave Wi-Fi off and %@ connected.":
        "Chạm vào Chế độ máy bay để bật. Để Wi-Fi tắt và %@ vẫn kết nối.",
    "Airplane Mode is on, but %@ isn't connected. Connect it again.":
        "Chế độ máy bay đã bật, nhưng %@ chưa kết nối. Hãy kết nối lại.",
    "Connection": "Kết nối",
    "Backup app": "Ứng dụng dự phòng",
    "This iPhone": "iPhone này",
    "SideInstaller connects to this iPhone by itself, over Wi-Fi or Personal Hotspot. The backup connection is only for when that doesn't work.":
        "SideInstaller tự kết nối với iPhone này, qua Wi-Fi hoặc Điểm truy cập cá nhân. Kết nối dự phòng chỉ dành cho khi cách đó không hoạt động.",
    "For where Apple is only reached through another VPN: iOS runs one VPN at a time. An install over the backup connection then waits while you switch to your VPN for the Apple sign-in, the download and the signing, and again while you switch back to Loopback to install.":
        "Dành cho nơi chỉ truy cập được Apple qua một VPN khác: iOS chỉ chạy một VPN tại một thời điểm. Khi đó, lần cài đặt qua kết nối dự phòng sẽ chờ bạn chuyển sang VPN của mình để đăng nhập Apple, tải về và ký, rồi chờ lần nữa để bạn chuyển lại Loopback và cài đặt.",
    "Where the backup connection finds this iPhone. Leave it at 10.7.0.1 unless you changed LocalDevVPN's addresses.":
        "Nơi kết nối dự phòng tìm thấy iPhone này. Hãy để nguyên 10.7.0.1, trừ khi bạn đã đổi các địa chỉ của LocalDevVPN.",
    "Started only when SideInstaller can't connect to this iPhone by itself.":
        "Chỉ khởi động khi SideInstaller không thể tự kết nối với iPhone này.",
    "Needs Wi-Fi on their iPhone": "Cần Wi-Fi trên iPhone của họ",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback: SideInstaller connects through it.":
        "Tải WireGuard từ App Store và thêm Loopback từ sideinstaller.net/loopback: SideInstaller kết nối thông qua nó.",
    "Keep their iPhone on Wi-Fi: SideInstaller works over it.":
        "Hãy để iPhone của họ kết nối Wi-Fi: SideInstaller hoạt động qua đó.",

    // MARK: - Loopback: WireGuard, in place of LocalDevVPN
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, then try again: WireGuard stops in Airplane Mode, so it can't loop the connection back on mobile data.":
        "iPhone này đang dùng dữ liệu di động, và khi đó iOS đóng cổng ghép nối của nó, nên %@:%d đã từ chối kết nối. Hãy kết nối Wi-Fi rồi thử lại: WireGuard dừng trong Chế độ máy bay, nên khi dùng dữ liệu di động nó không trả kết nối về được.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. Check that Loopback is the VPN that's on and that Developer Mode is on (Settings › Privacy & Security › Developer Mode), then try again. If it still fails, restart the iPhone.":
        "Có thứ gì đó ở %@:%d đã nhận kết nối nhưng không trả lời như cổng ghép nối của iPhone này, và cũng không có cổng nào khác trả lời như vậy. Hãy kiểm tra rằng VPN đang bật là Loopback và Chế độ nhà phát triển đang bật (Cài đặt › Quyền riêng tư & Bảo mật › Chế độ nhà phát triển) rồi thử lại. Nếu vẫn lỗi, hãy khởi động lại iPhone.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. The iPhone's pairing service isn't answering. Close any other pairing or sideloading app, tap “Regenerate” under Tools › Pairing to pair this iPhone again, then try again. If it still fails, restart the iPhone and check that Loopback is the VPN that's on.":
        "Có thứ gì đó ở %@:%d đã nhận kết nối nhưng không trả lời như cổng ghép nối của iPhone này, và cũng không có cổng nào khác trả lời như vậy. Dịch vụ ghép nối của iPhone không phản hồi. Hãy đóng mọi ứng dụng ghép nối hoặc sideload khác, chạm “Tạo lại” trong Công cụ › Ghép nối để ghép nối lại iPhone này, rồi thử lại. Nếu vẫn lỗi, hãy khởi động lại iPhone và kiểm tra rằng VPN đang bật là Loopback.",
    "Get WireGuard from the App Store.": "Tải WireGuard từ App Store.",
    "Turn on Loopback in it. Then come back here — this continues automatically.":
        "Bật Loopback trong ứng dụng đó. Sau đó quay lại đây: quá trình sẽ tự tiếp tục.",
    "Close the other app": "Đóng ứng dụng kia",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't.":
        "WireGuard đang bật, nhưng một ứng dụng khác (SideStore hoặc siboot) đang trả lời nó, nên SideInstaller không thể.",
    "Swipe that app away in the App Switcher.":
        "Vuốt ứng dụng đó lên để đóng trong Bộ chuyển đổi ứng dụng.",
    "Set it back to 10.7.0.1, the default: the tunnel's other end, which Loopback hands back to this iPhone. The tunnel's own end is the address the VPN app shows as this iPhone's.":
        "Đặt lại thành 10.7.0.1, giá trị mặc định: đầu bên kia của đường hầm, mà Loopback trả lại cho iPhone này. Đầu của chính đường hầm là địa chỉ mà ứng dụng VPN hiển thị là của iPhone này.",
    "If you reach GitHub through a VPN or proxy app, turn off Loopback and turn that one on: iOS runs only one VPN at a time.":
        "Nếu bạn vào GitHub qua một ứng dụng VPN hoặc proxy, hãy tắt Loopback rồi bật ứng dụng đó: iOS chỉ chạy một VPN tại một thời điểm.",
    "Turn Loopback back on, then tap Install.": "Bật lại Loopback, rồi chạm vào Cài ứng dụng.",
    "Madeira renews its own signing from now on, when it's open and Loopback is connected. SideInstaller gave it a sign-in for that: a token for Apple's developer service, not your password. Madeira can forget it under Settings › Signing.":
        "Từ giờ Madeira tự gia hạn chữ ký của mình, khi nó đang mở và Loopback đang kết nối. SideInstaller đã cấp cho nó một phiên đăng nhập để làm việc đó: một token cho dịch vụ nhà phát triển của Apple, không phải mật khẩu của bạn. Madeira có thể xoá nó trong Settings › Signing.",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't. Close that app: swipe it away in the App Switcher. Then try again.":
        "WireGuard đang bật, nhưng một ứng dụng khác (SideStore hoặc siboot) đang trả lời nó, nên SideInstaller không thể. Hãy đóng ứng dụng đó: vuốt nó lên trong Bộ chuyển đổi ứng dụng. Rồi thử lại.",
    "Tap Share Loopback.conf, pick WireGuard, and allow the VPN configuration.":
        "Chạm Chia sẻ Loopback.conf, chọn WireGuard, rồi cho phép cấu hình VPN.",
    "Turn on Loopback in WireGuard, then come back here.":
        "Bật Loopback trong WireGuard, rồi quay lại đây.",
    "Share Loopback.conf": "Chia sẻ Loopback.conf",
    "Still have LocalDevVPN? Connecting it works too.":
        "Vẫn còn LocalDevVPN? Kết nối nó cũng được.",
    "iOS hands SideInstaller its own crashes the next time it opens. Crash logs from SideStore, LiveContainer and Madeira are read from this iPhone.":
        "iOS chuyển các sự cố của chính SideInstaller cho ứng dụng vào lần mở tiếp theo. Nhật ký sự cố của SideStore, LiveContainer và Madeira được đọc từ iPhone này.",
    "LocalDevVPN didn't open, so it isn't installed. It's gone from the App Store: use Loopback in WireGuard instead.":
        "LocalDevVPN không mở được, nên nó chưa được cài. Nó đã bị gỡ khỏi App Store: hãy dùng Loopback trong WireGuard thay thế.",
    "Off": "Tắt",
    "On": "Bật",
    "On · %@": "Bật · %@",
    "Needs Loopback on their iPhone": "Cần Loopback trên iPhone của họ",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback. In SideStore's settings, turn on EMProxy (WireGuard) Server: SideStore works through it.":
        "Tải WireGuard từ App Store và thêm Loopback từ sideinstaller.net/loopback. Trong cài đặt của SideStore, hãy bật EMProxy (WireGuard) Server: SideStore hoạt động thông qua nó.",

    // MARK: - Customize: tweaks and entitlements
    "Customize %@":
        "Tùy chỉnh %@",
    "Change its name, icon or identifier, inject tweaks or add entitlements before it's signed.":
        "Đổi tên, biểu tượng hoặc mã định danh, tiêm tweak hoặc thêm quyền trước khi ký.",
    "Installs and refreshes are signed with your changes. Open it and tap Reset to go back to the build as published.":
        "Các lần cài đặt và làm mới đều được ký với thay đổi của bạn. Mở ra và chạm Đặt lại để quay về bản đã phát hành.",
    "%@ has no room left for another library to load.": "%@ không còn chỗ để nạp thêm thư viện.",
    "%@ has no tweak library in it.": "%@ không có thư viện tweak nào.",
    "%@ isn't a .deb, .dylib or .framework.": "%@ không phải tệp .deb, .dylib hay .framework.",
    "%@ isn't a list of entitlements.": "%@ không phải danh sách quyền.",
    "%@ isn't built for this iPhone (arm64).": "%@ không được biên dịch cho iPhone này (arm64).",
    "%d items": "%d mục",
    "1 item": "1 mục",
    "%d keys": "%d khóa",
    "1 key": "1 khóa",
    "A .deb, .dylib or .framework. Its libraries are copied into the app, which loads them when it opens. Tweaks that hook with Substrate get ElleKit added, which can hook only a few functions on an iPhone that isn't jailbroken.":
        "Một tệp .deb, .dylib hoặc .framework. Các thư viện trong đó được sao chép vào ứng dụng và được nạp khi ứng dụng mở. Tweak hook bằng Substrate sẽ được thêm ElleKit, nhưng trên iPhone chưa jailbreak, ElleKit chỉ hook được một số ít hàm.",
    "Add a tweak": "Thêm tweak",
    "Brings %d more libraries": "Kèm thêm %d thư viện",
    "Brings 1 more library": "Kèm thêm 1 thư viện",
    "Changed": "Đã thay đổi",
    "Choose an entitlements file": "Chọn tệp quyền",
    "Choose another file": "Chọn tệp khác",
    "Couldn't unpack %@: %@": "Không thể giải nén %@: %@",
    "From a file": "Từ một tệp",
    "Hooks with Substrate, so ElleKit is added": "Hook bằng Substrate nên ElleKit sẽ được thêm vào",
    "In this file": "Trong tệp này",
    "Inject into extensions too": "Tiêm cả vào tiện ích mở rộng",
    "Its entitlements are signed in on top of the ones your provisioning profile gives, replacing any with the same name. The App ID and team always come from the profile. One the profile doesn't allow stops the app installing, and a free Apple ID allows few.":
        "Các quyền trong tệp được ký chồng lên các quyền mà hồ sơ cấp phép cho, thay thế quyền trùng tên. App ID và nhóm luôn lấy từ hồ sơ. Một quyền hồ sơ không cho phép sẽ khiến ứng dụng không cài được, và ID Apple miễn phí chỉ cho phép rất ít quyền.",
    "Loads %@": "Nạp %@",
    "Needs %@, which no tweak here adds, so the app may not open.":
        "Cần %@ nhưng không tweak nào ở đây thêm nó, nên ứng dụng có thể không mở được.",
    "Reading…": "Đang đọc…",
    "SideInstaller's copy of ElleKit is missing, so a tweak that needs Substrate can't be added.":
        "Thiếu bản ElleKit của SideInstaller nên không thể thêm tweak cần Substrate.",
    "Signed with the Apple ID as you customized it, without a pairing file.":
        "Được ký bằng ID Apple theo cách bạn đã tùy chỉnh, không kèm tệp ghép đôi.",
    "Tweaks": "Tweak",
    "Widgets, share sheets and the app's other extensions load the tweaks as well.":
        "Tiện ích, bảng chia sẻ và các tiện ích mở rộng khác của ứng dụng cũng nạp các tweak.",

    // MARK: - Customize (custom .ipa)

    "%d of %d": "%d / %d",
    "%d system libraries aren't shown.": "%d thư viện hệ thống không được hiển thị.",
    "A new identifier installs a separate copy of the app, with its own data, and takes one of your Apple ID's App IDs.":
        "Mã định danh mới sẽ cài một bản sao riêng của ứng dụng, với dữ liệu riêng, và dùng một App ID của Apple ID của bạn.",
    "A new name is written over the app's translated names as well, which the Home Screen shows first.":
        "Tên mới cũng ghi đè lên các tên đã dịch của ứng dụng, là tên Màn hình chính hiển thị trước.",
    "Alternate icons": "Biểu tượng thay thế",
    "App features": "Tính năng ứng dụng",
    "Appearance": "Giao diện",
    "Change icon": "Đổi biểu tượng",
    "Choose from Files": "Chọn từ Tệp",
    "Choose from Photos": "Chọn từ Ảnh",
    "Couldn't change %@ before signing: %@": "Không thể thay đổi %@ trước khi ký: %@",
    "Couldn't save the changes": "Không thể lưu thay đổi",
    "Couldn't unpack %@ to change it: %@": "Không thể giải nén %@ để thay đổi: %@",
    "Customization": "Tùy chỉnh",
    "Customize": "Tùy chỉnh",
    "Dark": "Tối",
    "Default": "Mặc định",
    "Default (%@)": "Mặc định (%@)",
    "Document browser": "Trình duyệt tài liệu",
    "Existing dylibs": "Dylib hiện có",
    "Experiments": "Thử nghiệm",
    "Frameworks": "Framework",
    "Frameworks & PlugIns": "Framework và PlugIn",
    "Game Mode": "Chế độ Trò chơi",
    "General": "Chung",
    "Hidden": "Đã ẩn",
    "Identifier": "Mã định danh",
    "Install as it is": "Cài nguyên trạng",
    "Lasts 7 days": "Dùng được 7 ngày",
    "Lasts a year": "Dùng được một năm",
    "Light": "Sáng",
    "Links meant for the app stop opening it.":
        "Các liên kết dành cho ứng dụng sẽ không mở nó nữa.",
    "Liquid Glass": "Liquid Glass",
    "Minimum iOS": "iOS tối thiểu",
    "Modify": "Sửa đổi",
    "No Apple ID": "Không có Apple ID",
    "Off keeps the look from before iOS 26. On makes the app report the iOS 26 SDK, so iOS draws it with Liquid Glass; not every app copes.":
        "Tắt giữ giao diện từ trước iOS 26. Bật khiến ứng dụng báo SDK iOS 26, để iOS vẽ nó bằng Liquid Glass; không phải ứng dụng nào cũng chịu được.",
    "PlugIns": "PlugIn",
    "ProMotion (120 Hz)": "ProMotion (120 Hz)",
    "Properties": "Thuộc tính",
    "Removal": "Gỡ bỏ",
    "Remove URL schemes": "Gỡ lược đồ URL",
    "Rename translations too": "Đổi tên cả bản dịch",
    "Reset": "Đặt lại",
    "Show its files in Files": "Hiện tệp của nó trong Tệp",
    "SideInstaller can't read this IPA's app, so there's nothing to change. It can still try to install it as it is.":
        "SideInstaller không đọc được ứng dụng trong IPA này, nên không có gì để thay đổi. Bạn vẫn có thể thử cài nó nguyên trạng.",
    "Signing": "Ký",
    "Signing adds your team ID to the end, as with every app SideInstaller installs.":
        "Khi ký, ID nhóm của bạn được thêm vào cuối, như với mọi ứng dụng SideInstaller cài.",
    "Signing adds your team ID, so it installs as %@.":
        "Khi ký, ID nhóm của bạn được thêm vào, nên nó sẽ được cài với tên %@.",
    "The app has no Info.plist to change.": "Ứng dụng không có Info.plist để thay đổi.",
    "The app loads nothing of its own.": "Ứng dụng không tải gì của riêng nó.",
    "This app has no frameworks or extensions.":
        "Ứng dụng này không có framework hay tiện ích mở rộng nào.",
    "Turn one off and the app stops loading it: that's how to take out a tweak injected into it. Turning off one the app needs keeps it from opening.":
        "Tắt một mục thì ứng dụng không tải nó nữa: đó là cách gỡ một tweak đã được chèn vào. Tắt mục mà ứng dụng cần sẽ khiến nó không mở được.",
    "Turn one off to leave it out of the app. Widgets, share sheets and other extensions can go without harm; an app won't open without a framework it needs.":
        "Tắt một mục để bỏ nó khỏi ứng dụng. Widget, bảng chia sẻ và các tiện ích mở rộng khác có thể bỏ mà không sao; ứng dụng sẽ không mở nếu thiếu framework nó cần.",
    "Unknown": "Không rõ",
    "Use the app's own icon": "Dùng biểu tượng gốc của ứng dụng",
    "Use the app's own: %@": "Dùng giá trị gốc: %@",
    "iPad full screen": "Toàn màn hình trên iPad",

    // MARK: - Signing with an imported certificate

    "Development": "Phát triển",
    "Ad Hoc": "Ad Hoc",
    "Enterprise": "Doanh nghiệp",
    "This provisioning profile wasn't made for this certificate. Use the profile that lists it.":
        "Hồ sơ cấp phép này không được tạo cho chứng chỉ này. Hãy dùng hồ sơ có chứa chứng chỉ đó.",
    "This is an App Store profile: iOS takes apps signed with it only from the App Store or TestFlight. Use a development, ad hoc or enterprise profile.":
        "Đây là hồ sơ App Store: iOS chỉ chấp nhận ứng dụng được ký bằng hồ sơ này khi cài từ App Store hoặc TestFlight. Hãy dùng hồ sơ phát triển, ad hoc hoặc doanh nghiệp.",
    "This provisioning profile isn't for iOS.": "Hồ sơ cấp phép này không dành cho iOS.",
    "This provisioning profile has expired.": "Hồ sơ cấp phép này đã hết hạn.",
    "This certificate has expired.": "Chứng chỉ này đã hết hạn.",
    "SideInstaller can't tell who issued this certificate, so iOS wouldn't trust apps signed with it. Export the .p12 again with its issuer included.":
        "SideInstaller không xác định được ai đã cấp chứng chỉ này, nên iOS sẽ không tin cậy các ứng dụng được ký bằng nó. Hãy xuất lại tệp .p12 kèm cả chứng chỉ của bên cấp.",
    "That password doesn't open the .p12 file.": "Mật khẩu đó không mở được tệp .p12.",
    "Couldn't read the files: %@": "Không thể đọc các tệp: %@",
    "Couldn't save the certificate: %@": "Không thể lưu chứng chỉ: %@",
    "The certificate “%@” can't be read anymore. Import it again under Settings › Signing.":
        "Không còn đọc được chứng chỉ “%@”. Hãy nhập lại trong Cài đặt › Ký.",
    "Import Certificate": "Nhập chứng chỉ",
    "Remove this certificate?": "Xóa chứng chỉ này?",
    "“%@” and its provisioning profile will be deleted from this iPhone. Apps already signed with it keep working until it runs out.":
        "“%@” và hồ sơ cấp phép của nó sẽ bị xóa khỏi iPhone này. Các ứng dụng đã được ký bằng nó vẫn hoạt động cho đến khi hết hạn.",
    "Apple ID": "Apple ID",
    "This iPhone isn't in its provisioning profile.": "iPhone này không có trong hồ sơ cấp phép.",
    "Until %@": "Đến %@",
    "Certificate": "Chứng chỉ",
    "Provisioning profile": "Hồ sơ cấp phép",
    "Choose Files": "Chọn tệp",
    "The .p12's password, if it has one. It's kept in this iPhone's keychain.":
        "Mật khẩu của tệp .p12, nếu có. Mật khẩu được lưu trong keychain của iPhone này.",
    "Use your certificate": "Dùng chứng chỉ của bạn",
    "The saved password no longer opens your certificate. Import it again under Settings › Signing.":
        "Mật khẩu đã lưu không còn mở được chứng chỉ của bạn. Hãy nhập lại trong Cài đặt › Ký.",
    "Your provisioning profile “%@” doesn't list this iPhone (%@). Add the iPhone to it in your developer account, then download the profile again and import it under Settings › Signing.":
        "Hồ sơ cấp phép “%@” của bạn không có iPhone này (%@). Hãy thêm iPhone vào hồ sơ trong tài khoản nhà phát triển, rồi tải lại hồ sơ và nhập trong Cài đặt › Ký.",
    "“%@” has run out. Import a new certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "“%@” đã hết hạn. Hãy nhập chứng chỉ và hồ sơ mới trong Cài đặt › Ký, hoặc chọn Apple ID của bạn ở đó.",
    "SideStore can't be signed with your certificate: its profile has no SideStore app group, and SideStore won't start without one. Pick your Apple ID under Settings › Signing, then install SideStore again.":
        "Không thể ký SideStore bằng chứng chỉ của bạn: hồ sơ của chứng chỉ không có nhóm ứng dụng SideStore, và SideStore sẽ không khởi động nếu thiếu nhóm đó. Hãy chọn Apple ID của bạn trong Cài đặt › Ký, rồi cài lại SideStore.",
    "Couldn't import the certificate from that link: %@": "Không thể nhập chứng chỉ từ liên kết đó: %@",
    "Its signing lasts until %@, when your certificate or profile runs out.":
        "Chữ ký của nó có hiệu lực đến %@, khi chứng chỉ hoặc hồ sơ của bạn hết hạn.",
    "Tap “%@” under “Enterprise App”, then tap Trust.":
        "Chạm vào “%@” trong mục “Ứng dụng doanh nghiệp”, rồi chạm vào Tin cậy.",
    "Next: set up %@": "Tiếp theo: thiết lập %@",
    "Signs with your certificate “%@”": "Ký bằng chứng chỉ của bạn “%@”",
    "A link sent SideInstaller a certificate and its provisioning profile. Only import them if you asked for them: Install and refreshes will sign with them in place of your Apple ID. You can switch back under Settings › Signing.":
        "Một liên kết đã gửi cho SideInstaller một chứng chỉ và hồ sơ cấp phép của nó. Chỉ nhập nếu chính bạn đã yêu cầu: việc cài đặt và gia hạn sẽ ký bằng chúng thay cho Apple ID của bạn. Bạn có thể chuyển lại trong Cài đặt › Ký.",
    "Refreshed.": "Đã gia hạn.",
    "Signed with your certificate, it installs as %@.": "Khi ký bằng chứng chỉ của bạn, nó sẽ được cài với tên %@.",
    "A new identifier installs a separate copy of the app, with its own data.":
        "Mã định danh mới sẽ cài một bản sao riêng của ứng dụng, với dữ liệu riêng.",
    "That link was meant to carry a certificate and its provisioning profile, but what it holds can't be read.":
        "Liên kết đó lẽ ra chứa một chứng chỉ và hồ sơ cấp phép của nó, nhưng không đọc được nội dung.",
    "Couldn't get your certificate from sideinstaller.net: %@":
        "Không thể lấy chứng chỉ của bạn từ sideinstaller.net: %@",
    "Couldn't reach sideinstaller.net: %@": "Không thể kết nối sideinstaller.net: %@",
    "Downloading your certificate from sideinstaller.net…": "Đang tải chứng chỉ của bạn từ sideinstaller.net…",
    "Getting your certificate": "Đang lấy chứng chỉ của bạn",
    "Pick the .p12 and the .mobileprovision, together or one at a time, or the .zip they came in.":
        "Chọn tệp .p12 và .mobileprovision, cùng lúc hoặc lần lượt từng tệp, hoặc tệp .zip chứa chúng.",
    "That .zip doesn't hold a .p12 and a .mobileprovision.": "Tệp .zip đó không chứa tệp .p12 và .mobileprovision.",
    "That link was meant to bring your certificate from sideinstaller.net, but its order number can't be read.":
        "Liên kết đó lẽ ra mang chứng chỉ của bạn từ sideinstaller.net, nhưng không đọc được mã đơn hàng.",
    "There's no order at that link. Open it again from the email Stripe sent you.":
        "Không có đơn hàng nào ở liên kết đó. Hãy mở lại từ email Stripe đã gửi cho bạn.",
    "This order couldn't be finished. You'll get the certificate or a full refund: ask on the Discord with the email you paid with.":
        "Không thể hoàn tất đơn hàng này. Bạn sẽ nhận được chứng chỉ hoặc được hoàn tiền đầy đủ: hãy hỏi trên Discord bằng email bạn đã dùng để thanh toán.",
    "This order has no certificate to download yet.": "Đơn hàng này chưa có chứng chỉ để tải xuống.",
    "This order hasn't been paid for, so it has no certificate.":
        "Đơn hàng này chưa được thanh toán nên không có chứng chỉ.",
    "This order was refunded, so it has no certificate.": "Đơn hàng này đã được hoàn tiền nên không có chứng chỉ.",
    "This order's payment is disputed, so its certificate can't be downloaded.":
        "Khoản thanh toán của đơn hàng này đang bị khiếu nại nên không thể tải chứng chỉ.",
    "Use your sideinstaller.net certificate?": "Dùng chứng chỉ sideinstaller.net của bạn?",
    "Your certificate from sideinstaller.net is ready. Once it's imported, Install and refreshes sign with it in place of your Apple ID. You can switch back under Settings › Signing.":
        "Chứng chỉ của bạn từ sideinstaller.net đã sẵn sàng. Sau khi nhập, việc cài đặt và gia hạn sẽ ký bằng chứng chỉ này thay cho Apple ID của bạn. Bạn có thể chuyển lại trong Cài đặt › Ký.",
    "Your certificate is still being made. Open the link again in a minute.":
        "Chứng chỉ của bạn vẫn đang được tạo. Hãy mở lại liên kết sau một phút.",
    "sideinstaller.net couldn't hand over the certificate just now. Try again in a few minutes.":
        "sideinstaller.net hiện chưa thể cung cấp chứng chỉ. Hãy thử lại sau vài phút.",

    // MARK: - Re-signing SideInstaller itself
    "Copy SideInstaller": "Sao chép SideInstaller",
    "Couldn't remove the old copy: %@. Delete it from the Home Screen instead.":
        "Không thể gỡ bản cũ: %@. Hãy xóa nó từ Màn hình chính.",
    "Couldn't take in the certificate the old SideInstaller handed over: %@. Import it under Settings › Signing.":
        "Không thể nhận chứng chỉ mà SideInstaller cũ chuyển sang: %@. Hãy nhập nó trong Cài đặt › Ký.",
    "First trust it: open Settings › General › VPN & Device Management, tap “%@” under “Enterprise App”, then tap Trust.":
        "Trước hết hãy tin cậy nó: mở Cài đặt › Cài đặt chung › VPN & Quản lý thiết bị, chạm vào “%@” trong mục “Ứng dụng doanh nghiệp”, rồi chạm vào Tin cậy.",
    "Hand over your certificate": "Chuyển chứng chỉ của bạn",
    "Install the new SideInstaller": "Cài SideInstaller mới",
    "It already has your certificate and pairing file, and offers to remove this copy, which stops opening in a few days.":
        "Bản mới đã có chứng chỉ và tệp ghép đôi của bạn, và sẽ đề nghị gỡ bản này, vốn sẽ không mở được sau vài ngày.",
    "It's signed with a free Apple ID's 7-day certificate. Re-sign it with “%@” and it lasts until %@. It installs as a new copy, with your certificate and pairing file.":
        "Ứng dụng đang được ký bằng chứng chỉ 7 ngày của một Apple ID miễn phí. Ký lại bằng “%@” thì dùng được đến %@. Nó được cài thành một bản mới, kèm chứng chỉ và tệp ghép đôi của bạn.",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy, on a free Apple ID's 7 days, can go: removing it deletes its data too.":
        "Bản này được ký bằng “%@” đến %@, và đã có chứng chỉ cùng tệp ghép đôi của bạn. Bản cũ, chạy bằng 7 ngày của Apple ID miễn phí, có thể gỡ đi: gỡ nó cũng xóa dữ liệu của nó.",
    "Keep it for now": "Tạm giữ lại",
    "Next: switch to the new SideInstaller": "Tiếp theo: chuyển sang SideInstaller mới",
    "Open the new SideInstaller. Both copies are on your Home Screen now: the new one is on its last page, or in the App Library.":
        "Mở SideInstaller mới. Giờ cả hai bản đều ở Màn hình chính: bản mới ở trang cuối, hoặc trong Thư viện ứng dụng.",
    "Re-sign SideInstaller": "Ký lại SideInstaller",
    "Re-sign again": "Ký lại",
    "Re-signing SideInstaller": "Đang ký lại SideInstaller",
    "Remove the old copy": "Gỡ bản cũ",
    "SideInstaller needs a pairing file to remove the old copy. Import one, or delete the old copy from the Home Screen.":
        "SideInstaller cần tệp ghép đôi để gỡ bản cũ. Hãy nhập một tệp, hoặc xóa bản cũ từ Màn hình chính.",
    "SideInstaller stops opening in %d days": "SideInstaller sẽ không mở được sau %d ngày",
    "SideInstaller stops opening tomorrow": "SideInstaller sẽ không mở được từ ngày mai",
    "Switch to the new SideInstaller": "Chuyển sang SideInstaller mới",
    "The SideInstaller signed with “%@” is installed beside this one. Open it: it's on your Home Screen's last page, or in the App Library, and offers to remove this copy.":
        "SideInstaller được ký bằng “%@” đã được cài bên cạnh bản này. Hãy mở nó: nó ở trang cuối của Màn hình chính, hoặc trong Thư viện ứng dụng, và sẽ đề nghị gỡ bản này.",
    "This is your new SideInstaller": "Đây là SideInstaller mới của bạn",
    "Sign it with your certificate": "Ký bằng chứng chỉ của bạn",
    "Unpack the new version": "Giải nén phiên bản mới",
    "It already has your certificate and pairing file, and offers to remove this copy.":
        "Bản mới đã có chứng chỉ và tệp ghép đôi của bạn, và sẽ đề nghị gỡ bản này.",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy can go: removing it deletes its data too.":
        "Bản này được ký bằng “%@” đến %@, và đã có chứng chỉ cùng tệp ghép đôi của bạn. Bản cũ có thể gỡ đi: gỡ nó cũng xóa dữ liệu của nó.",
    // Certificates › Import Certificate (a .p12 from another device)
    "Exported this Apple ID's certificate on another iPhone or iPad? Import the .p12 file and SideInstaller signs with it here too, so on a free Apple ID neither device has to revoke the other's.":
        "Bạn đã xuất chứng chỉ của Apple ID này trên một iPhone hoặc iPad khác? Hãy nhập tệp .p12 và SideInstaller cũng ký bằng chứng chỉ đó ở đây, nên với Apple ID miễn phí, không thiết bị nào phải thu hồi chứng chỉ của thiết bị kia.",
    "The password chosen when the certificate was exported. Leave it empty if there was none.":
        "Mật khẩu đã chọn khi xuất chứng chỉ. Để trống nếu không có mật khẩu.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed.":
        "Chứng chỉ đó không thuộc Apple ID này: nó đã bị thu hồi, hoặc thuộc một Apple ID khác. Không có gì bị thay đổi.",
    "That file couldn't be opened: the password is wrong, or it isn't a .p12 certificate. Nothing was changed.":
        "Không mở được tệp đó: mật khẩu sai, hoặc đó không phải chứng chỉ .p12. Không có gì bị thay đổi.",
    "Choose File": "Chọn tệp",
    "Check for loopback even without a VPN": "Kiểm tra xem loopback có hoạt động khi không dùng VPN",
    "Traffic goes through your local network. Enable this only on a network you control. Networks with the same interface and subnet share this setting.": "Lưu lượng đi qua mạng cục bộ của bạn. Chỉ bật tùy chọn này trên mạng do bạn quản lý. Các mạng có cùng giao diện và mạng con sẽ dùng chung cài đặt này.",
    "Pause to switch VPNs":
        "Tạm dừng để đổi VPN",
    "Switch to your VPN":
        "Chuyển sang VPN của bạn",
    "SideInstaller has what it needs from this iPhone for now. Next it signs in to Apple, downloads the app and has Apple sign it.":
        "SideInstaller tạm thời đã có những gì cần từ iPhone này. Tiếp theo, nó đăng nhập Apple, tải ứng dụng về và nhờ Apple ký.",
    "Turn on the VPN you reach Apple with. iOS turns Loopback off by itself.":
        "Bật VPN bạn dùng để truy cập Apple. iOS sẽ tự tắt Loopback.",
    "Come back here and tap Continue.": "Quay lại đây và chạm vào Tiếp tục.",
    "Come back here and tap Continue. SideInstaller asks for Loopback again when it's time to install.":
        "Quay lại đây và chạm vào Tiếp tục. SideInstaller sẽ yêu cầu Loopback lần nữa khi đến lúc cài đặt.",
    "Turn on your own VPN, then open SideInstaller and tap Continue.":
        "Bật VPN của bạn, rồi mở SideInstaller và chạm vào Tiếp tục.",

    // MARK: - Settings › Anisette Server › Client config

    "That isn't an anisette client config. SideStore, siboot and SideInstaller export one as a .json file.":
        "Đó không phải là cấu hình máy khách anisette. SideStore, siboot và SideInstaller xuất cấu hình dưới dạng tệp .json.",
    "no anisette servers configured": "chưa cấu hình máy chủ anisette nào",
    "The anisette server didn't say: %@": "Máy chủ anisette không cho biết: %@",
    "Client": "Máy khách",
    "Client info": "Thông tin máy khách",
    "User agent": "User agent",
    "Device ID": "ID thiết bị",
    "Made by SideInstaller": "Do SideInstaller tạo",
    "Local user ID": "ID người dùng cục bộ",
    "Serial number": "Số sê-ri",
    "Not sent": "Không gửi",
    "The server's": "Của máy chủ",
    "Routing info": "Thông tin định tuyến",
    "Locale and Xcode": "Ngôn ngữ và Xcode",
    "Locale": "Ngôn ngữ",
    "Time zone": "Múi giờ",
    "Xcode version": "Phiên bản Xcode",
    "Client config": "Cấu hình máy khách",
    "Reset the client config?": "Đặt lại cấu hình máy khách?",
    "SideInstaller goes back to its own values.": "SideInstaller sẽ dùng lại các giá trị của mình.",
    "Use the server's": "Dùng cấu hình của máy chủ",
    "What SideInstaller tells Apple about the device it signs in from. An empty field is SideInstaller's own value; with others, Apple may refuse the sign-in. The file is the one SideStore and siboot use.":
        "Những gì SideInstaller cho Apple biết về thiết bị mà nó đăng nhập. Ô trống là giá trị của SideInstaller; với giá trị khác, Apple có thể từ chối đăng nhập. Tệp này là tệp mà SideStore và siboot dùng.",
    "Apple refuses “<macOS;…>”. Write “<Mac OS X;…>”.":
        "Apple từ chối “<macOS;…>”. Hãy viết “<Mac OS X;…>”.",
    "Discard changes": "Bỏ các thay đổi",
    "The client config can't be changed while an app is being installed or refreshed.":
        "Không thể đổi cấu hình máy khách khi đang cài đặt hoặc gia hạn một ứng dụng.",
    "%@ can't be that: only plain letters, digits and signs, on one line.":
        "%@ không thể như vậy: chỉ dùng chữ cái thường, chữ số và ký hiệu, trên một dòng.",
    "Saved. Apple takes this for another device, so SideInstaller signs in again and may ask you for a code.":
        "Đã lưu. Apple coi đây là một thiết bị khác, nên SideInstaller sẽ đăng nhập lại và có thể hỏi mã.",
    "Saved.": "Đã lưu.",
    "That's what %@ says. Save to use it.": "Đó là những gì %@ cho biết. Lưu để dùng.",
    "Read %@. Save to use it.": "Đã đọc %@. Lưu để dùng.",

    // MARK: - Developer portal

    "Deleting %d of %d": "Đang xóa %d trên %d",
    "Apple kept %d of %d: %@": "Apple giữ lại %d trên %d: %@",
    "Saved. %@ gets its app groups once it's signed and installed again.":
        "Đã lưu. %@ sẽ có các nhóm ứng dụng khi được ký và cài đặt lại.",
    "Apple sent no provisioning profile.": "Apple không gửi hồ sơ cấp phép nào.",
    "Developer portal": "Cổng nhà phát triển",
    "Load": "Tải",
    "Refused": "Bị từ chối",
    "App IDs": "App ID",
    "Provisioning profiles": "Hồ sơ cấp phép",
    "App groups": "Nhóm ứng dụng",
    "Devices": "Thiết bị",
    "Search by name or identifier": "Tìm theo tên hoặc mã định danh",
    "Apple refused this list: %@": "Apple đã từ chối danh sách này: %@",
    "Delete all": "Xóa tất cả",
    "Each app signed for your team has one, by its bundle ID.":
        "Mỗi ứng dụng được ký cho nhóm của bạn có một App ID, theo bundle id của nó.",
    "A free Apple ID gets 10 in 7 days, and each expires after 7 days.":
        "Apple ID miễn phí có 10 App ID trong 7 ngày, và mỗi cái hết hạn sau 7 ngày.",
    "%d left now.": "Hiện còn %d.",
    "What lets an app run on your team's devices. SideInstaller gets the one an app needs as it installs or refreshes it.":
        "Thứ cho phép ứng dụng chạy trên các thiết bị của nhóm bạn. SideInstaller lấy hồ sơ mà ứng dụng cần khi cài đặt hoặc gia hạn.",
    "Apps in the same group share files. Which ones an app may use is set on its App ID.":
        "Các ứng dụng trong cùng một nhóm chia sẻ tệp. Ứng dụng được dùng nhóm nào thì đặt trên App ID của nó.",
    "Apps signed for your team run on these.":
        "Ứng dụng được ký cho nhóm của bạn chạy trên các thiết bị này.",
    "Register an App ID": "Đăng ký App ID",
    "Add an app group": "Thêm nhóm ứng dụng",
    "Register a device": "Đăng ký thiết bị",
    "Nothing here yet.": "Chưa có gì ở đây.",
    "Save the file": "Lưu tệp",
    "Copy the identifier": "Sao chép mã định danh",
    "Disabled": "Đã tắt",
    "Copy the UDID": "Sao chép UDID",
    "Options": "Tùy chọn",
    "Delete this App ID?": "Xóa App ID này?",
    "Delete this profile?": "Xóa hồ sơ này?",
    "Delete all %d profiles?": "Xóa cả %d hồ sơ?",
    "Delete this app group?": "Xóa nhóm ứng dụng này?",
    "Remove this device?": "Gỡ thiết bị này?",
    "Its provisioning profiles go with it.": "Các hồ sơ cấp phép của nó cũng bị xóa.",
    "It doesn't give back one of your 10: “%@” stays taken until %@, and an app that uses it can't be refreshed until then.":
        "Việc này không trả lại một trong 10 lượt của bạn: “%@” vẫn bị chiếm đến %@, và đến lúc đó ứng dụng dùng nó không thể gia hạn.",
    "“%@” goes from Apple's portal. Installed apps keep opening until they expire.":
        "“%@” sẽ biến mất khỏi cổng của Apple. Ứng dụng đã cài vẫn mở được cho đến khi hết hạn.",
    "Those made by hand too. Installed apps keep opening until they expire, and Apple makes a new profile at the next install or refresh.":
        "Kể cả những hồ sơ tạo thủ công. Ứng dụng đã cài vẫn mở được cho đến khi hết hạn, và Apple sẽ tạo hồ sơ mới ở lần cài đặt hoặc gia hạn tiếp theo.",
    "Apps that share files through “%@” can't once they're signed again.":
        "Các ứng dụng chia sẻ tệp qua “%@” sẽ không chia sẻ được nữa khi được ký lại.",
    "Profiles made for “%@” stop counting for it. Apple may keep it in the list as disabled, and on a paid team it still takes its place this membership year.":
        "Các hồ sơ tạo cho “%@” không còn hiệu lực với nó. Apple có thể vẫn giữ nó trong danh sách ở trạng thái đã tắt, và với nhóm trả phí, nó vẫn chiếm chỗ trong năm thành viên này.",
    "Kind": "Loại",
    "iPhone, iPad or Apple Watch": "iPhone, iPad hoặc Apple Watch",
    "The bundle ID the app is signed with.": "Bundle id dùng để ký ứng dụng.",
    "The identifier apps use for the group. It starts with “group.”.":
        "Mã định danh mà ứng dụng dùng cho nhóm. Nó bắt đầu bằng “group.”.",
    "The device's UDID, as a computer shows it in Finder or iTunes.":
        "UDID của thiết bị, như máy tính hiển thị trong Finder hoặc iTunes.",
    "A bundle ID looks like com.example.app: letters, digits, dots and hyphens.":
        "Bundle id có dạng com.example.app: chữ cái, chữ số, dấu chấm và dấu gạch nối.",
    "An app group's identifier starts with “group.”, like group.com.example.app.":
        "Mã định danh của nhóm ứng dụng bắt đầu bằng “group.”, như group.com.example.app.",
    "That isn't a UDID: 40 letters and digits, or 8, a hyphen and 16.":
        "Đó không phải là UDID: cần 40 chữ cái và chữ số, hoặc 8, một dấu gạch nối và 16.",
    "Bundle ID": "Bundle id",
    "Expires": "Hết hạn",
    "Save profile": "Lưu hồ sơ",
    "None on.": "Chưa bật khả năng nào.",
    "Add capabilities": "Thêm khả năng",
    "It has app groups on. Apple tells which only in its profile.":
        "App ID này đã bật nhóm ứng dụng. Apple chỉ cho biết là nhóm nào trong hồ sơ của nó.",
    "Read its app groups": "Đọc các nhóm ứng dụng của nó",
    "Your team's app groups aren't loaded.": "Chưa tải các nhóm ứng dụng của nhóm bạn.",
    "Your team has no app groups yet. Add one under App groups.":
        "Nhóm của bạn chưa có nhóm ứng dụng nào. Hãy thêm trong Nhóm ứng dụng.",
    "Saving puts these in place of the ones it has.":
        "Khi lưu, các nhóm này thay cho những nhóm nó đang có.",

    // MARK: - Client config and the daily refresh

    "You set the client config by hand, and Apple may not take it. Reset it in Settings › Anisette Server › Client config.":
        "Bạn đã đặt cấu hình máy khách thủ công, và Apple có thể không chấp nhận. Hãy đặt lại trong Cài đặt › Máy chủ Anisette › Cấu hình máy khách.",
    "Refresh every day": "Gia hạn hàng ngày",
    "In the Shortcuts app, make a new shortcut.": "Trong ứng dụng Phím tắt, tạo một phím tắt mới.",
    "Add “Set VPN”, and have it connect to Loopback.": "Thêm “Đặt VPN” và cho nó kết nối với Loopback.",
    "Add SideInstaller's “Refresh All Apps”, then “Show Notification” with its result.":
        "Thêm “Refresh All Apps” của SideInstaller, rồi thêm “Hiển thị thông báo” với kết quả của nó.",
    "Under Automation, add “Time of Day”: Daily and Run Immediately. Then pick the shortcut.":
        "Trong Tự động hóa, thêm “Thời gian trong ngày”: Hàng ngày và Chạy ngay lập tức. Sau đó chọn phím tắt.",
    "Open Shortcuts": "Mở Phím tắt",

    // MARK: - JIT in LiveContainer, and from Shortcuts

    "LiveContainer doesn't have %@ any more, or hides or locks it. Load the apps again.":
        "LiveContainer không còn %@, hoặc đã ẩn hay khóa nó. Hãy tải lại danh sách ứng dụng.",
    "%@ isn't on this iPhone, or isn't signed so that a debugger can attach to it.":
        "%@ không có trên iPhone này, hoặc không được ký theo cách cho phép trình gỡ lỗi kết nối.",
    "%@ quit before JIT was on.": "%@ đã thoát trước khi JIT được bật.",
    "JIT is on for %@ already. Quit it, then try again.":
        "JIT đã bật cho %@ rồi. Hãy thoát ứng dụng rồi thử lại.",
    "JIT is being turned on for another app. Try again when it's done.":
        "Đang bật JIT cho một ứng dụng khác. Hãy thử lại khi xong.",
    "In LiveContainer": "Trong LiveContainer",
    "LiveContainer's apps couldn't be read: %@": "Không đọc được các ứng dụng của LiveContainer: %@",
    "No apps to list. Hidden and locked apps, and those LiveContainer shares with its copies, aren't shown.":
        "Không có ứng dụng nào để hiển thị. Ứng dụng bị ẩn hoặc khóa, và ứng dụng LiveContainer chia sẻ với các bản sao của nó, không xuất hiện.",
    "Each opens straight in LiveContainer, with JIT on.":
        "Mỗi ứng dụng mở thẳng trong LiveContainer, với JIT đã bật.",

    // MARK: - My apps and Settings

    "Refresh them every day with Shortcuts": "Gia hạn hàng ngày bằng Phím tắt",
    "Set by hand": "Đã đặt thủ công",

    // MARK: - Sources: beta builds and screenshots

    "This is a build from before a release, so it may be unstable. It's installed over the copy on this iPhone, which keeps its data.":
        "Đây là bản dựng trước khi phát hành nên có thể không ổn định. Nó được cài đè lên bản trên iPhone này và giữ nguyên dữ liệu.",
    "Beta builds": "Bản dựng beta",
    "Builds from before a release. They may be unstable.":
        "Bản dựng trước khi phát hành. Có thể không ổn định.",
    "Screenshots": "Ảnh chụp màn hình",

    // MARK: - App IDs: taking over a free one, and one for each extension

    "Use one that's free": "Dùng một App ID còn trống",
    "Or use one that's free": "Hoặc dùng một App ID còn trống",
    "These App IDs belong to apps that are gone. The app you pick one for is installed under its bundle ID, and its updates and refreshes keep it.":
        "Các App ID này thuộc về những ứng dụng không còn nữa. Ứng dụng bạn chọn cho nó sẽ được cài với bundle id đó, và các lần cập nhật, gia hạn sẽ giữ nguyên.",
    "Its extensions get an App ID each, so signing registers %d. Each counts for 7 days.":
        "Mỗi phần mở rộng của nó nhận một App ID, nên khi ký sẽ đăng ký %d. Mỗi cái được tính trong 7 ngày.",
    "An App ID for each extension": "Một App ID cho mỗi phần mở rộng",
    "An App ID for its extension takes one more of yours. Only for an app that's refused without it.":
        "Một App ID cho phần mở rộng của nó sẽ dùng thêm một App ID của bạn. Chỉ dành cho ứng dụng bị từ chối nếu không có.",
    "An App ID for each extension takes %d more of yours. Only for an app that's refused without them.":
        "Một App ID cho mỗi phần mở rộng sẽ dùng thêm %d App ID của bạn. Chỉ dành cho ứng dụng bị từ chối nếu không có.",
    "Used by %@": "%@ đang dùng",
    "Free: no app uses it": "Còn trống: không ứng dụng nào dùng",
    "Used by": "Được dùng bởi",
    "No app on this iPhone": "Không ứng dụng nào trên iPhone này",
    "%@ has an extension signed with the app's own profile, and it was refused that way.":
        "%@ có một phần mở rộng ký bằng hồ sơ của chính ứng dụng, và đã bị từ chối như vậy.",
    "%@ has %d extensions signed with the app's own profile, and it was refused that way.":
        "%@ có %d phần mở rộng ký bằng hồ sơ của chính ứng dụng, và đã bị từ chối như vậy.",
    "Its extensions were refused": "Các phần mở rộng của nó bị từ chối",
    "With an App ID of its own it may work: that takes one more of your App IDs. Or leave it out under Customize.":
        "Với App ID riêng, nó có thể hoạt động: việc này dùng thêm một App ID của bạn. Hoặc bỏ nó ra trong Tùy chỉnh.",
    "With an App ID each they may work: that takes %d more of your App IDs. Or leave extensions out under Customize.":
        "Với mỗi phần một App ID, chúng có thể hoạt động: việc này dùng thêm %d App ID của bạn. Hoặc bỏ bớt phần mở rộng trong Tùy chỉnh.",
    "Give each an App ID": "Cấp cho mỗi phần một App ID",

    // MARK: - Deleting an app, signing it again and updating all

    "An install is already running. Wait for it to finish, then update.":
        "Đang có một lượt cài đặt. Hãy đợi xong rồi cập nhật.",
    "An install is already running. Wait for it to finish, then delete the app.":
        "Đang có một lượt cài đặt. Hãy đợi xong rồi xóa ứng dụng.",
    "Nothing was updated.": "Không có gì được cập nhật.",
    "Downloading %@": "Đang tải %@",
    "Updating %@": "Đang cập nhật %@",
    "Updated %d of %d apps.": "Đã cập nhật %d trên %d ứng dụng.",
    "Updated %@.": "Đã cập nhật %@.",
    "The app and its data are deleted from this iPhone.":
        "Ứng dụng và dữ liệu của nó sẽ bị xóa khỏi iPhone này.",
    "Your apps are being refreshed. Wait for that to finish, then try again.":
        "Các ứng dụng của bạn đang được gia hạn. Hãy đợi xong rồi thử lại.",
    "What the source has for %@ isn't an IPA.": "Thứ mà nguồn có cho %@ không phải là IPA.",
    "The source has another app there now (%@).": "Nguồn giờ có một ứng dụng khác ở đó (%@).",
    "SideInstaller doesn't have its IPA any more.": "SideInstaller không còn IPA của nó nữa.",
    "Update %@?": "Cập nhật %@?",
    "Update %d apps?": "Cập nhật %d ứng dụng?",
    "Update all": "Cập nhật tất cả",
    "They're downloaded from their sources, signed and installed over the copies on this iPhone, which keep their data.":
        "Chúng được tải từ nguồn, ký và cài đè lên các bản trên iPhone này; dữ liệu vẫn được giữ.",

    // MARK: - Apple Watch

    "Tap Trust on your Apple Watch": "Chạm Tin cậy trên Apple Watch của bạn",
    "Installing on your Apple Watch": "Đang cài trên Apple Watch của bạn",
    "Not on the Watch yet": "Chưa có trên Watch",
    "Your Apple Watch asks whether to trust SideInstaller, this one time. Keep it unlocked and close to your iPhone.":
        "Apple Watch của bạn hỏi có tin cậy SideInstaller không, chỉ một lần này. Hãy để nó mở khóa và ở gần iPhone.",
    "Skip the Apple Watch app": "Bỏ qua ứng dụng Apple Watch",
    "Install on Apple Watch": "Cài trên Apple Watch",
    "Its Apple Watch app goes to the Watch paired with this iPhone, and needs App IDs of its own.":
        "Ứng dụng Apple Watch của nó được đưa lên Watch ghép nối với iPhone này, và cần App ID riêng.",
    "Install its Apple Watch app": "Cài ứng dụng Apple Watch của nó",
    "Its Apple Watch app was left out: no paired Apple Watch was found.":
        "Ứng dụng Apple Watch của nó đã bị bỏ ra: không tìm thấy Apple Watch nào được ghép nối.",
    "Its Apple Watch app doesn't run on this Watch.":
        "Ứng dụng Apple Watch của nó không chạy trên Watch này.",
    "Its Apple Watch app wasn't installed. Unlock the Watch, keep it close and refresh the app to try again.":
        "Ứng dụng Apple Watch của nó chưa được cài. Mở khóa Watch, để nó ở gần và gia hạn ứng dụng để thử lại.",
    "Its Apple Watch app wasn't refreshed: %@": "Ứng dụng Apple Watch của nó chưa được gia hạn: %@",

    // MARK: - Apple TV

    "That Apple TV isn't paired any more.": "Apple TV đó không còn được ghép nối nữa.",
    "Join Wi-Fi first: the Apple TV has to be on the same network as this iPhone.":
        "Hãy vào Wi-Fi trước: Apple TV phải ở cùng mạng với iPhone này.",
    "Connecting to %@": "Đang kết nối tới %@",
    "%@ no longer accepts SideInstaller's pairing. Pair it again.":
        "%@ không còn chấp nhận ghép nối của SideInstaller nữa. Hãy ghép nối lại.",
    "%@ doesn't answer. Turn it on, on the same Wi-Fi as this iPhone, then try again.":
        "%@ không trả lời. Hãy bật nó lên, trên cùng Wi-Fi với iPhone này, rồi thử lại.",
    "Looking for an Apple TV": "Đang tìm Apple TV",
    "SideInstaller found no Apple TV that's ready to pair. On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices and stay on that page, then try again. If it's open already, check that Local Network is on for SideInstaller in this iPhone's Settings.":
        "SideInstaller không tìm thấy Apple TV nào sẵn sàng ghép nối. Trên Apple TV, mở Cài đặt › Điều khiển từ xa và thiết bị › Ứng dụng Remote và thiết bị, ở nguyên trang đó rồi thử lại. Nếu trang đã mở, hãy kiểm tra Mạng cục bộ đã bật cho SideInstaller trong Cài đặt của iPhone này.",
    "Paired with %@, but it doesn't answer yet. Try to install an app in a moment.":
        "Đã ghép nối với %@, nhưng nó chưa trả lời. Lát nữa hãy thử cài một ứng dụng.",
    "The Apple TV wants a pause after so many tries. Pair again in %d seconds.":
        "Apple TV muốn nghỉ sau quá nhiều lần thử. Ghép nối lại sau %d giây.",
    "The Apple TV didn't finish pairing. Open its Remote App and Devices page again, then try again.":
        "Apple TV chưa hoàn tất ghép nối. Mở lại trang Ứng dụng Remote và thiết bị của nó, rồi thử lại.",
    "That wasn't the code. Open the Remote App and Devices page on the Apple TV again, then try again.":
        "Mã đó không đúng. Mở lại trang Ứng dụng Remote và thiết bị trên Apple TV, rồi thử lại.",
    "Paired with %@.": "Đã ghép nối với %@.",
    "Turn on Developer Mode there too: Settings › Privacy & Security › Developer Mode.":
        "Bật cả Chế độ nhà phát triển ở đó: Cài đặt › Quyền riêng tư và bảo mật › Chế độ nhà phát triển.",
    "Signing %@": "Đang ký %@",
    "This Apple TV already has three apps signed with a free Apple ID, the most tvOS allows, counting expired ones. Delete one of them, then try again.":
        "Apple TV này đã có ba ứng dụng ký bằng Apple ID miễn phí, mức tối đa tvOS cho phép, tính cả ứng dụng hết hạn. Hãy xóa một ứng dụng rồi thử lại.",
    "%@ isn't an Apple TV app.": "%@ không phải là ứng dụng Apple TV.",
    "SideInstaller can't read that IPA any more. Import it again.":
        "SideInstaller không đọc được IPA đó nữa. Hãy nhập lại.",
    "%@ needs tvOS %@ or later, and this Apple TV runs tvOS %@.":
        "%@ cần tvOS %@ trở lên, còn Apple TV này chạy tvOS %@.",
    "Signing in to Apple": "Đang đăng nhập vào Apple",
    "%@ is on %@.": "%@ đã có trên %@.",
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Import it and install it again.":
        "Lần này %@ phải được ký lại, và SideInstaller không có IPA đã dùng để cài nó. Hãy nhập IPA rồi cài lại.",
    "SideInstaller hasn't installed an app on an Apple TV yet, so there's nothing to refresh.":
        "SideInstaller chưa cài ứng dụng nào trên Apple TV, nên không có gì để gia hạn.",
    "Deleting %@": "Đang xóa %@",
    "Forget %@?": "Quên %@?",
    "Forget": "Quên",
    "To install apps there again, pair it again.": "Để cài lại ứng dụng ở đó, hãy ghép nối lại.",
    "SideInstaller can't refresh its apps any more: each stops opening once its days run out.":
        "SideInstaller không thể gia hạn ứng dụng của nó nữa: mỗi ứng dụng sẽ không mở được khi hết ngày.",
    "Stopping after this step": "Sẽ dừng sau bước này",
    "That wasn't the code. Type the new one the Apple TV shows.":
        "Mã đó không đúng. Nhập mã mới mà Apple TV hiển thị.",
    "Type the code the Apple TV shows.": "Nhập mã mà Apple TV hiển thị.",
    "Code": "Mã",
    "Pair": "Ghép nối",
    "Which Apple TV?": "Apple TV nào?",
    "Pair another Apple TV": "Ghép nối Apple TV khác",
    "Pair your Apple TV": "Ghép nối Apple TV của bạn",
    "Connect the Apple TV and this iPhone to the same network.":
        "Kết nối Apple TV và iPhone này vào cùng một mạng.",
    "On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices, and stay on that page.":
        "Trên Apple TV, mở Cài đặt › Điều khiển từ xa và thiết bị › Ứng dụng Remote và thiết bị, rồi ở nguyên trang đó.",
    "Tap Pair here, then type the code the Apple TV shows.":
        "Chạm Ghép nối ở đây, rồi nhập mã mà Apple TV hiển thị.",
    "Apps made for Apple TV are signed with your Apple ID, as on this iPhone, and last 7 days on a free one.":
        "Ứng dụng dành cho Apple TV được ký bằng Apple ID của bạn, như trên iPhone này, và dùng được 7 ngày với tài khoản miễn phí.",
    "SideInstaller hasn't put an app there yet.": "SideInstaller chưa đưa ứng dụng nào lên đó.",
    "Install an app": "Cài một ứng dụng",
    "Install on %@": "Cài trên %@",
    "Only apps made for Apple TV (tvOS) run there. They use your Apple ID's App IDs, too.":
        "Ở đó chỉ chạy được ứng dụng dành cho Apple TV (tvOS). Chúng cũng dùng App ID của Apple ID của bạn.",
    "Installed on": "Đã cài trên",
    "Sign again": "Ký lại",
    "Delete app": "Xóa ứng dụng",
    "Delete %@?": "Xóa %@?",
    "The app and its data are deleted from the Apple TV.":
        "Ứng dụng và dữ liệu của nó sẽ bị xóa khỏi Apple TV.",
    "On Apple TV": "Trên Apple TV",
    "Minimum tvOS": "tvOS tối thiểu",
    "SideInstaller is busy with your Apple TV. Wait for it to finish, then try again.":
        "SideInstaller đang bận với Apple TV của bạn. Hãy đợi xong rồi thử lại.",
    "Apple wouldn't register the Apple TV (%@).": "Apple không đăng ký Apple TV (%@).",
    "%@ is an Apple TV app. Install it from Tools › Apple TV.":
        "%@ là ứng dụng Apple TV. Hãy cài từ Công cụ › Apple TV.",

    // MARK: - LiveContainer: its copies, and installing into it

    "It takes no App ID there, and isn't one of a free Apple ID's 3 apps.":
        "Ở đó nó không dùng App ID nào, và không tính vào 3 ứng dụng của Apple ID miễn phí.",
    "Install as": "Cài thành",
    "LiveContainer2 and 3 open the apps you convert to shared apps in LiveContainer, so two of those can be open at once. Install LiveContainer itself first. Each copy counts as one of the three apps a free Apple ID allows.":
        "LiveContainer2 và 3 mở các ứng dụng bạn chuyển thành ứng dụng dùng chung trong LiveContainer, nên có thể mở hai ứng dụng cùng lúc. Hãy cài chính LiveContainer trước. Mỗi bản sao tính là một trong ba ứng dụng mà Apple ID miễn phí cho phép.",
    "Install LiveContainer with this Apple ID first: its copies share its apps.":
        "Hãy cài LiveContainer bằng Apple ID này trước: các bản sao dùng chung ứng dụng của nó.",
    "SideInstaller makes copies of LiveContainer with an Apple ID only. Pick yours under Settings › Signing.":
        "SideInstaller chỉ tạo bản sao LiveContainer bằng Apple ID. Hãy chọn Apple ID của bạn trong Cài đặt › Ký.",
    "Opening LiveContainer": "Đang mở LiveContainer",
    "LiveContainer has %@ and installs it now.": "LiveContainer đã có %@ và đang cài đặt.",
    "Waiting for LiveContainer to ask for %@": "Đang chờ LiveContainer yêu cầu %@",
    "LiveContainer is getting %@": "LiveContainer đang nhận %@",
    "LiveContainer stopped reading the app. Try again.":
        "LiveContainer đã ngừng đọc ứng dụng. Hãy thử lại.",
    "LiveContainer didn't ask for the app. Open it, close what runs in it, then try again.":
        "LiveContainer không yêu cầu ứng dụng. Hãy mở nó, đóng những gì đang chạy trong đó, rồi thử lại.",

    // MARK: - Links that add a source

    "Add this source?": "Thêm nguồn này?",
    "Its apps, their updates and its news show under Sources. Only add a source you trust: anyone can publish one.":
        "Ứng dụng, bản cập nhật và tin tức của nó sẽ hiện trong Nguồn. Chỉ thêm nguồn bạn tin tưởng: ai cũng có thể đăng một nguồn.",
    "That link has no source in it. It needs ?url= followed by the https:// address of the source.":
        "Liên kết đó không có nguồn nào. Nó cần ?url= theo sau là địa chỉ https:// của nguồn.",
    "That link names no app. It needs ?app= followed by the app's bundle ID.":
        "Liên kết đó không nêu ứng dụng nào. Nó cần ?app= theo sau là bundle id của ứng dụng.",

    // MARK: - Sources: news, and their links in and out

    "There's no source link in it.": "Không có liên kết nguồn nào trong đó.",
    "Added %d sources.": "Đã thêm %d nguồn.",
    "Added 1 source.": "Đã thêm 1 nguồn.",
    "You already had %d of them.": "Bạn đã có sẵn %d nguồn trong số đó.",
    "You already had 1 of them.": "Bạn đã có sẵn 1 nguồn trong số đó.",
    "%d more": "thêm %d nữa",
    "Not added: %@": "Chưa thêm: %@",
    "News": "Tin tức",
    "Show all %d": "Hiện tất cả %d",
    "Copy the links": "Sao chép các liên kết",
    "Save as a file": "Lưu thành tệp",
    "Import sources": "Nhập nguồn",
    "Copy a link that adds it": "Sao chép liên kết để thêm nguồn này",
    "Read this source": "Đọc nguồn này",
    "Show its news": "Hiện tin tức của nguồn này",
    "Paste the links of sources, one under the other, or choose a file with them.":
        "Dán liên kết của các nguồn, mỗi dòng một liên kết, hoặc chọn tệp chứa chúng.",
    "Choose a file": "Chọn một tệp",
    "Show %@": "Hiện %@",
    "Read more": "Đọc thêm",

    // MARK: - JIT: own scripts and Home Screen icons

    "%@ stopped: %@": "%@ đã dừng: %@",
    "In Settings, tap Profile Downloaded, then Install. After that, the icon for %@ is on the Home Screen.":
        "Trong Cài đặt, chạm Đã tải về hồ sơ, rồi Cài đặt. Sau đó, biểu tượng của %@ sẽ có trên Màn hình chính.",
    "Safari didn't take the profile. Try again, and tap Allow when Safari asks.":
        "Safari chưa nhận hồ sơ. Hãy thử lại, và chạm Cho phép khi Safari hỏi.",
    "LiveContainer's script": "Script của LiveContainer",
    "%@ isn't a script SideInstaller can keep: a .js file up to 512 KB.":
        "SideInstaller không thể giữ script %@: phải là tệp .js tối đa 512 KB.",
    "%@ isn't a script that can run: %@": "%@ không phải là script chạy được: %@",
    "Add to the Home Screen": "Thêm vào Màn hình chính",
    "Open Safari": "Mở Safari",
    "An icon that opens %@ with JIT, through SideInstaller. Safari asks about a profile: tap Allow, then Done. Then, in Settings, tap Profile Downloaded and Install.":
        "Một biểu tượng mở %@ với JIT, qua SideInstaller. Safari hỏi về một hồ sơ: chạm Cho phép, rồi Xong. Sau đó, trong Cài đặt, chạm Đã tải về hồ sơ và Cài đặt.",
    "Remove %@?": "Gỡ %@?",
    "Apps that use it go back to Auto.": "Các ứng dụng đang dùng nó sẽ trở về Tự động.",
    "Home Screen icon": "Biểu tượng trên Màn hình chính",
    "Your own scripts": "Script của riêng bạn",
    "JIT scripts made for StikDebug (.js). Pick one in the menu under an app's name.":
        "Script JIT dành cho StikDebug (.js). Chọn một script trong menu dưới tên ứng dụng.",
    "Import a script": "Nhập script",
    "With JIT on, as soon as this iPhone's debugger is ready.":
        "Khi JIT đang bật, ngay khi trình gỡ lỗi của iPhone này sẵn sàng.",

    // MARK: - Mobile Data Mode with Clash Mi

    "No Wi-Fi around? With the free app Clash Mi in place of WireGuard it works on mobile data too: SideInstaller's Settings show how, under Backup connection.":
        "Không có Wi-Fi quanh đây? Với ứng dụng miễn phí Clash Mi thay cho WireGuard, cách này chạy được cả trên dữ liệu di động: xem cách làm trong Cài đặt của SideInstaller, mục Kết nối dự phòng.",
    "Use mobile data": "Dùng dữ liệu di động",
    "On mobile data": "Đang dùng dữ liệu di động",
    "On mobile data, SideInstaller connects with Mobile Data Mode, which needs a VPN that keeps going in Airplane Mode. WireGuard pauses then; the free app Clash Mi doesn't.":
        "Khi dùng dữ liệu di động, SideInstaller kết nối bằng Chế độ dữ liệu di động, vốn cần một VPN vẫn chạy khi bật Chế độ máy bay. Lúc đó WireGuard tạm dừng; ứng dụng miễn phí Clash Mi thì không.",
    "Get Clash Mi from the App Store.": "Tải Clash Mi từ App Store.",
    "Tap Add to Clash Mi, then Add there.": "Chạm Thêm vào Clash Mi, rồi chạm Thêm trong đó.",
    "In Clash Mi, pick the profile SideInstaller and connect. Then come back here.":
        "Trong Clash Mi, chọn hồ sơ SideInstaller và kết nối. Sau đó quay lại đây.",
    "Add to Clash Mi": "Thêm vào Clash Mi",
    "Waiting for Clash Mi to add the profile…": "Đang chờ Clash Mi thêm hồ sơ…",
    "It works on Wi-Fi too. Unlike WireGuard's, this VPN carries all of this iPhone's traffic, which goes on as it is.":
        "Cũng dùng được trên Wi-Fi. Khác với VPN của WireGuard, VPN này mang toàn bộ lưu lượng của iPhone này, và lưu lượng vẫn đi như bình thường.",
    "Clash Mi has the profile. Pick SideInstaller in it and connect.":
        "Clash Mi đã có hồ sơ. Chọn SideInstaller trong đó và kết nối.",
    "Clash Mi isn't installed on this iPhone.": "Clash Mi chưa được cài trên iPhone này.",
    "Clash Mi didn't add the profile. Tap Add to Clash Mi, then Add there.":
        "Clash Mi chưa thêm hồ sơ. Chạm Thêm vào Clash Mi, rồi chạm Thêm trong đó.",

    // MARK: - Proxy

    "Proxy": "Proxy",
    "The proxy can't be reached. Check its address and port.":
        "Không kết nối được tới proxy. Hãy kiểm tra địa chỉ và cổng.",
    "That isn't a proxy of this kind.": "Đó không phải là proxy loại này.",
    "The proxy refused the user name or password.":
        "Proxy đã từ chối tên người dùng hoặc mật khẩu.",
    "The proxy answers, but the internet can't be reached through it.":
        "Proxy có trả lời, nhưng không vào được internet qua nó.",
    "The proxy didn't answer in time.": "Proxy không trả lời kịp.",
    "The proxy is connected.": "Proxy đã kết nối.",
    "The proxy is connected, but %@ doesn't answer through it.":
        "Proxy đã kết nối, nhưng %@ không trả lời qua nó.",
    "Use the proxy": "Dùng proxy",
    "For a network that blocks Apple or GitHub. Signing in, the sources and downloads go through it; installing on this iPhone doesn't.":
        "Dành cho mạng chặn Apple hoặc GitHub. Việc đăng nhập, nguồn và tải về đi qua proxy; việc cài trên iPhone này thì không.",
    "Address and port": "Địa chỉ và cổng",
    "User name, if it has one": "Tên người dùng, nếu có",
    "Password (unchanged)": "Mật khẩu (không đổi)",
    "Password, if it has one": "Mật khẩu, nếu có",
    "Connect": "Kết nối",
    "Connecting…": "Đang kết nối…",
    "Type its address and port, such as proxy.example.com:8080.":
        "Nhập địa chỉ và cổng, ví dụ proxy.example.com:8080.",
    "Remove the proxy": "Gỡ proxy",

    // MARK: - About

    "Where taking over App IDs, Apple TV, the Apple Watch and more come from. By barismd, MIT.":
        "Nguồn gốc của việc dùng lại App ID, Apple TV, Apple Watch và nhiều thứ khác. Của barismd, MIT.",
    "How an app gets to the Apple Watch through the iPhone. By AdminZachary, MIT.":
        "Cách một ứng dụng đến Apple Watch qua iPhone. Của AdminZachary, MIT.",

    // MARK: - Certificates iOS refuses, and SideInstaller updating itself

    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. Under Tools › Certificates, revoke the one SideInstaller signs with, then try again: it gets a new one.":
        "iOS cho biết chứng chỉ đã ký ứng dụng này không còn hợp lệ: nó đã bị thu hồi hoặc hết hạn. Trong Công cụ › Chứng chỉ, hãy thu hồi chứng chỉ mà SideInstaller dùng để ký rồi thử lại: nó sẽ nhận chứng chỉ mới.",
    "iOS says your certificate “%@” is no longer valid: it was revoked or has run out. Import another one under Settings › Signing, or pick your Apple ID there.":
        "iOS cho biết chứng chỉ “%@” của bạn không còn hợp lệ: nó đã bị thu hồi hoặc hết hạn. Hãy nhập chứng chỉ khác trong Cài đặt › Ký, hoặc chọn Apple ID của bạn ở đó.",
    "This app's provisioning profile is banned (0xe8008024), so the device won't install it. Signing it again probably won't help: sign in with another Apple ID.":
        "Hồ sơ cấp phép của ứng dụng này bị cấm (0xe8008024), nên thiết bị sẽ không cài ứng dụng. Ký lại có lẽ cũng không được: hãy đăng nhập bằng Apple ID khác.",
    "Your provisioning profile “%@” is banned (0xe8008024), so iOS won't install apps signed with it. Import another certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "Hồ sơ cấp phép “%@” của bạn bị cấm (0xe8008024), nên iOS sẽ không cài các ứng dụng được ký bằng hồ sơ này. Hãy nhập chứng chỉ và hồ sơ khác trong Cài đặt › Ký, hoặc chọn Apple ID của bạn ở đó.",
    "iOS refused your certificate":
        "iOS đã từ chối chứng chỉ của bạn",
    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. If this iPhone's date is wrong, set it right and tap Install again. Otherwise revoke the certificate: SideInstaller gets a new one and the install continues. It can't be undone.":
        "iOS cho biết chứng chỉ đã ký ứng dụng này không còn hợp lệ: nó đã bị thu hồi hoặc hết hạn. Nếu ngày trên iPhone này sai, hãy chỉnh lại rồi chạm vào Cài ứng dụng lần nữa. Nếu không, hãy thu hồi chứng chỉ: SideInstaller nhận chứng chỉ mới và tiếp tục cài đặt. Không thể hoàn tác.",
    "SideInstaller closes when the new version is in place. That's iOS replacing it, not a crash: open it again from the Home Screen.":
        "SideInstaller sẽ đóng khi phiên bản mới đã vào chỗ. Đó là iOS đang thay thế nó, không phải lỗi: hãy mở lại từ Màn hình chính.",
    "Open it again in a moment.":
        "Mở lại sau giây lát.",
    "This is the new SideInstaller, version %@. iOS closed the old one to put it in place.":
        "Đây là SideInstaller mới, phiên bản %@. iOS đã đóng bản cũ để đặt nó vào chỗ.",
]

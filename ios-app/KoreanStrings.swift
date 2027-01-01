import Foundation

/// Korean translations (same rules as `spanishStrings`). Uses Apple's ko wording
/// for Settings paths and "tap" (탭하세요), 폐기 for "revoke", and formal 합쇼체
/// (~습니다/~합니까) for statements and questions, ~하세요 for instructions.
/// Product and third-party UI names stay in English.

let koreanStrings: [String: String] = [

    // MARK: - Shared

    "Cancel": "취소",
    "Copy": "복사",
    "Copy logs": "로그 복사",
    "Email": "이메일",
    "Password": "암호",
    "Install": "설치",
    "Installing": "설치 중",
    "Cancelling": "취소 중",
    "Installed": "설치됨",
    "Something went wrong": "문제가 발생했습니다",
    "an app by Frizzle": "by Frizzle",
    "device": "기기",

    // MARK: - Welcome

    "I have accepted the": "다음에 동의합니다:",
    "Start": "시작",

    // Pre-iOS 27: the pairing file has to be imported

    "You'll need a pairing file": "페어링 파일이 필요합니다",
    "This iPhone runs iOS %@. Only iOS %@ can pair with itself, so you'll have to make a pairing file on a computer — with jitterbugpair or pymobiledevice3 — and import it in the app. SideInstaller walks you through it.":
        "이 iPhone의 iOS 버전은 %@입니다. 자기 자신과 페어링할 수 있는 것은 iOS %@ 이상뿐이라서, 컴퓨터에서 jitterbugpair나 pymobiledevice3로 페어링 파일을 만들어 앱으로 가져와야 합니다. 방법은 SideInstaller가 안내해 드립니다.",

    // iOS 27 runs on this iPhone: recommended at setup

    "Update to iOS %@": "iOS %@로 업데이트하세요",
    "This iPhone can run iOS %@, where SideInstaller works without a computer: the iPhone pairs with itself, so there's no pairing file to make. Update in Settings › General › Software Update.":
        "이 iPhone은 iOS %@ 업데이트를 받을 수 있습니다. 업데이트하면 iPhone이 자기 자신과 페어링하므로 컴퓨터 없이 SideInstaller를 사용할 수 있고, 페어링 파일을 만들 필요도 없습니다. 설정 › 일반 › 소프트웨어 업데이트에서 업데이트하세요.",
    "OK": "확인",

    // MARK: - Account setup & Settings › Account

    "Sign in with your Apple ID": "Apple ID로 로그인",
    "Don't worry, these are stored locally":
        "걱정 마세요, 이 정보는 기기 안에만 저장됩니다",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in.":
        "이 iPhone의 키체인에 저장되며, 로그인할 때 Apple에만 전송됩니다.",
    "Continue": "계속",
    "Set this up later": "나중에 설정",
    "Add Apple ID": "Apple ID 추가",
    "Edit Apple ID": "Apple ID 편집",
    "Save": "저장",
    "Enter the password again to save this Apple ID.": "이 Apple ID를 저장하려면 암호를 다시 입력하세요.",
    "Account": "계정",
    "In use": "사용 중",
    "The Apple ID can't be changed while an app is being installed or refreshed.":
        "앱을 설치하거나 갱신하는 동안에는 Apple ID를 변경할 수 없습니다.",
    "Edit": "편집",
    "Remove": "삭제",
    "No Apple ID saved yet. Add one and SideInstaller will use it for every sign-in.":
        "저장된 Apple ID가 없습니다. 하나 추가하면 SideInstaller가 로그인할 때마다 사용합니다.",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in. Swipe a row to edit its password or remove it.":
        "이 iPhone의 키체인에 저장되며, 로그인할 때 Apple에만 전송됩니다. 행을 살짝 밀면 암호를 수정하거나 삭제할 수 있습니다.",
    "Remove this Apple ID?": "이 Apple ID를 삭제하시겠습니까?",
    "“%@” and its saved password will be deleted from this iPhone. Nothing changes on your Apple account.":
        "“%@” 및 저장된 암호가 이 iPhone에서 삭제됩니다. Apple 계정에는 아무 영향이 없습니다.",
    "This iPhone's keychain refused to store the password (error %d), so it's kept only until SideInstaller quits.":
        "이 iPhone의 키체인이 암호 저장을 거부했습니다(오류 %d). SideInstaller를 종료하기 전까지만 보관됩니다.",
    "No Apple ID saved. Add one in Settings › Account.": "저장된 Apple ID가 없습니다. 설정 › 계정에서 추가하세요.",

    "Add your Apple ID": "Apple ID 추가하기",
    "Open Settings with the gear at the top right.": "오른쪽 위의 톱니바퀴를 탭해 설정을 여세요.",
    "Under Account, tap “Add Apple ID” and enter your email and password.":
        "계정 아래에서 “Apple ID 추가”를 탭하고 이메일과 암호를 입력하세요.",

    // MARK: - Tabs, Tools menu & two-factor prompt

    "Tools": "도구",

    // MARK: - Tabs & two-factor prompt

    "Pairing": "페어링",
    "Certificates": "인증서",
    "Two-Factor Code": "2단계 인증 코드",
    "6-digit code": "6자리 코드",
    "Submit": "제출",
    "Enter the code Apple just sent to your trusted device.":
        "Apple이 방금 신뢰할 수 있는 기기로 보낸 코드를 입력하세요.",
    "Enter the code Apple texted to %@.":
        "Apple이 %@(으)로 보낸 문자 메시지의 코드를 입력하세요.",
    "Enter the code Apple texted to your phone.":
        "Apple이 휴대폰으로 보낸 문자 메시지의 코드를 입력하세요.",
    "Apple is calling %@. Enter the code you hear.":
        "Apple이 %@(으)로 전화를 걸고 있습니다. 들리는 코드를 입력하세요.",
    "Apple is calling your phone. Enter the code you hear.":
        "Apple이 휴대폰으로 전화를 걸고 있습니다. 들리는 코드를 입력하세요.",
    "Choose how Apple should send your verification code.":
        "Apple이 인증 코드를 보낼 방법을 선택하세요.",
    "Choose How to Get a Code":
        "코드 받는 방법 선택",
    "Verify":
        "확인",
    "Didn't get it?":
        "코드를 받지 못하셨습니까?",
    "Send a new code to my devices":
        "내 기기로 새 코드 보내기",
    "Text me a new code":
        "새 코드를 문자로 받기",
    "Call me again":
        "다시 전화 받기",
    "Send a code to my Apple devices":
        "내 Apple 기기로 코드 보내기",
    "Text %@":
        "%@(으)로 문자 받기",
    "Call %@":
        "%@(으)로 전화 받기",
    "Checking the code…":
        "코드를 확인하는 중…",
    "Requesting a new code…":
        "새 코드를 요청하는 중…",
    "Sending a code to your devices…":
        "기기로 코드를 보내는 중…",
    "Texting a code to %@…":
        "%@(으)로 문자 코드를 보내는 중…",
    "Calling %@…":
        "%@(으)로 전화를 거는 중…",

    // MARK: - Install tab

    "Update available": "업데이트 가능",
    "SideInstaller %@ is available — you're on %@.":
        "SideInstaller %@ 버전을 사용할 수 있습니다. 현재 버전은 %@입니다.",
    "Get the latest version": "최신 버전 받기",

    // Release notes (About, the update banner's "What's new")

    "Release notes": "릴리스 노트",
    "What changed in each version, from GitHub.": "GitHub에서 가져온 버전별 변경 사항.",
    "New": "새 버전",
    "No notes for this version.": "이 버전에 대한 노트가 없습니다.",
    "View on GitHub": "GitHub에서 보기",
    "Open on GitHub": "GitHub에서 열기",
    "Couldn't load the release notes. Check your connection and try again.":
        "릴리스 노트를 불러올 수 없습니다. 연결을 확인하고 다시 시도하세요.",
    "GitHub is limiting requests from this network. Try again in a few minutes.":
        "GitHub가 이 네트워크의 요청을 제한하고 있습니다. 몇 분 후에 다시 시도하세요.",

    "From the website": "웹사이트에서 받기",
    "Sign it with your Apple ID": "내 Apple ID로 서명",
    "Install it in LiveContainer": "LiveContainer에 설치",
    "LiveContainer isn't installed on this iPhone.": "이 iPhone에 LiveContainer가 설치되어 있지 않습니다.",
    "Release": "릴리즈 채널",
    "Reinstall": "다시 설치",
    "Install %@": "%@ 설치",
    "Custom .ipa": "사용자 지정 .ipa",
    "Import .ipa": ".ipa 가져오기",
    "Importing…": "가져오는 중…",
    "Replace": "교체",
    "or": "또는",
    "Paste a download link": "다운로드 링크 붙여넣기",
    "SideInstaller recognizes this as %@ and sets it up just like its own download.":
        "SideInstaller가 이 파일을 %@(으)로 인식하여 직접 다운로드한 경우와 똑같이 설정합니다.",
    "Downloading… %d%%": "다운로드 중… %d%%",
    "Downloading… %@": "다운로드 중… %@",
    "iOS %@ required": "iOS %@ 필요",
    "This iPhone runs iOS %@, which SideInstaller can't install on. Update to iOS %@ or later in Settings › General › Software Update.":
        "이 iPhone의 iOS 버전은 %@이므로 SideInstaller로 설치할 수 없습니다. 설정 › 일반 › 소프트웨어 업데이트에서 iOS %@ 이상으로 업데이트하세요.",
    "Pairing code": "페어링 코드",
    "Type this into the prompt in Settings.":
        "설정의 입력창에 이 코드를 입력하세요.",
    "Install stopped": "설치 중단됨",
    "Close": "닫기",
    "Yes": "예",
    "No": "아니요",
    "Closing this popup will end the process. Are you sure?":
        "이 팝업을 닫으면 작업이 종료됩니다. 계속하시겠습니까?",
    "Cancel the install?": "설치를 취소하시겠습니까?",
    "Success: last steps": "설치 완료: 마지막 단계",
    "Action needed": "직접 진행 필요",
    "Step %@ of %@": "%@/%@단계",
    "Show all steps": "전체 과정 펼치기",
    "Show fewer steps": "과정 접기",

    // MARK: - LocalDevVPN

    "LocalDevVPN isn't connected. Connect it, then try again.": "LocalDevVPN이 연결되어 있지 않습니다. 연결한 뒤 다시 시도하세요.",

    // MARK: - Install steps

    "Check the connection": "연결 확인",
    "Get pairing file": "페어링 파일 준비",
    "Open the device link": "기기와 연결",
    "Sign in to Apple ID": "Apple ID로 로그인",
    "Download %@": "%@ 다운로드",
    "Use your imported IPA": "가져온 IPA 사용",
    "Use a custom .ipa instead": "대신 사용자 지정 .ipa 사용",
    "Pick an .ipa to install.": "설치할 .ipa 파일을 선택하세요.",
    "Signed with the Apple ID and installed as it is, without a pairing file.": "Apple ID로 서명해 페어링 파일 없이 그대로 설치합니다.",
    "Open %@.": "%@ 앱을 여세요.",
    "Sign the app": "앱 서명",
    "Finish setup": "설정 마무리",

    // MARK: - Pairing tab

    "Pairing file ready": "페어링 파일 준비됨",
    "No pairing file": "페어링 파일 없음",
    "Pairing file": "페어링 파일",
    "Pairing…": "페어링 중…",
    "Regenerate": "다시 생성",
    "Generate pairing file": "페어링 파일 생성",
    "Export pairing file": "페어링 파일 내보내기",
    "Pair in Settings": "설정에서 페어링",
    "Install into an app": "앱에 페어링 파일 넣기",
    "Scanning": "검색 중",
    "Rescan apps": "앱 다시 검색",
    "Scan installed apps": "설치된 앱 검색",
    "%d supported app installed": "지원되는 앱 %d개 설치됨",
    "%d supported apps installed": "지원되는 앱 %d개 설치됨",
    "No supported apps found": "지원되는 앱을 찾을 수 없습니다",
    "Install an app like SideStore, StikDebug, or Feather first, then rescan.":
        "SideStore, StikDebug, Feather 같은 앱을 먼저 설치한 뒤 다시 검색해 주세요.",
    "Install pairing": "페어링 파일 넣기",
    "Pairing file ready. You can export it or install it into an app below.":
        "페어링 파일이 준비되었습니다. 내보내거나 아래의 앱에 넣을 수 있습니다.",
    "Pairing file installed into %@.": "%@에 페어링 파일을 넣었습니다.",
    "Install pairing into all apps": "모든 앱에 페어링 파일 넣기",
    "Installing into all apps": "모든 앱에 넣는 중…",
    "Pairing file installed into all %d apps.": "앱 %d개 모두에 페어링 파일을 넣었습니다.",
    "Couldn't write into %@.": "%@에 파일을 쓰지 못했습니다.",
    "Couldn't write into %@. The pairing file went into %@.":
        "%@에 파일을 쓰지 못했습니다. %@에는 페어링 파일을 넣었습니다.",
    "The %@ record isn't a plist dictionary.": "%@ 레코드가 plist 딕셔너리가 아닙니다.",

    // Importing a pairing file (required below iOS 27, under Advanced from 27)

    "Import pairing file": "페어링 파일 가져오기",
    "How do I make one?": "페어링 파일 만드는 방법",
    "(Optional)": "(선택 사항)",
    "imported pairing file": "가져온 페어링 파일",
    "No pairing file yet — tap “Import pairing file” first.": "아직 페어링 파일이 없습니다. 먼저 “페어링 파일 가져오기”를 탭하세요.",
    "Pairing file missing — import it first.": "페어링 파일이 없습니다. 먼저 가져오세요.",
    "%@ isn't a pairing file. Pick the file your computer made — a .mobiledevicepairing or .plist holding this iPhone's pair record.":
        "%@ 파일은 페어링 파일이 아닙니다. 컴퓨터에서 만든 파일, 즉 이 iPhone의 페어 레코드가 들어 있는 .mobiledevicepairing 또는 .plist 파일을 선택하세요.",
    "iOS %@ can't create its own pairing file — that needs iOS %@. Import one made on a computer under “Pairing file”, then try again.":
        "iOS %@에서는 자체 페어링 파일을 만들 수 없습니다. iOS %@ 이상이 필요합니다. “페어링 파일”에서 컴퓨터로 만든 파일을 가져온 뒤 다시 시도하세요.",

    // MARK: - Pairing service status

    "not paired": "페어링 안 됨",
    "connected": "연결됨",
    "requesting Local Network…": "로컬 네트워크 권한 요청 중…",
    "Local Network denied": "로컬 네트워크 권한 거부됨",
    "waiting for device…": "기기를 기다리는 중…",
    "advertising — open Settings › Privacy & Security › Developer Mode":
        "로컬 네트워크에 알리는 중 — 설정 › 개인정보 보호 및 보안 › 개발자 모드를 여세요",
    "enter PIN %@ in Settings": "설정에서 PIN %@ 입력",
    "paired: %@ (%dB)": "페어링됨: %@ (%dB)",
    "failed: empty pairing file": "실패: 페어링 파일이 비어 있음",
    "failed: %@": "실패: %@",
    "Pairing is already in progress.": "이미 페어링이 진행 중입니다.",
    "Local Network permission is off. Enable it in Settings › SideInstaller › Local Network, then try again.":
        "로컬 네트워크 권한이 꺼져 있습니다. 설정 › SideInstaller › 로컬 네트워크에서 켠 뒤 다시 시도하세요.",
    "Pairing produced an empty file. Make sure you approved the pairing request, then try again.":
        "페어링 결과 파일이 비어 있습니다. 페어링 요청을 승인했는지 확인한 뒤 다시 시도하세요.",

    // MARK: - Certificates tab

    "Revoke this certificate?": "이 인증서를 폐기하시겠습니까?",
    "Revoke": "폐기",
    "Revoking": "폐기 중",
    "“%@” will be revoked. Apps already signed with it will stop launching on every device. This can't be undone.":
        "“%@” 인증서가 폐기됩니다. 이 인증서로 서명된 앱은 모든 기기에서 실행되지 않게 됩니다. 이 작업은 되돌릴 수 없습니다.",
    "Refreshing": "새로 고치는 중",
    "Signing in": "로그인 중",
    "Refresh": "새로 고침",
    "Load certificates": "인증서 불러오기",
    "%d certificate(s)": "인증서 %d개",
    "No certificates": "인증서 없음",
    "This Apple ID has no development certificates to revoke.":
        "이 Apple ID에는 폐기할 개발용 인증서가 없습니다.",
    "Expired": "만료됨",
    "Expires %@": "%@에 만료",
    "Unnamed certificate": "이름 없는 인증서",
    "This certificate has no serial number, so it can't be revoked.":
        "이 인증서에는 일련번호가 없어서 폐기할 수 없습니다.",

    // Export: the certificate SideInstaller signs with, as a .p12
    "This certificate has no serial number, so it can't be exported.":
        "이 인증서에는 일련번호가 없어서 내보낼 수 없습니다.",
    "Only the certificate SideInstaller signs with can be exported: the private key of any other stays on the device that asked Apple for it.":
        "SideInstaller가 서명에 사용하는 인증서만 내보낼 수 있습니다. 다른 인증서의 개인 키는 Apple에 인증서를 요청한 기기에만 남아 있습니다.",
    "Couldn't export the certificate: %@": "인증서를 내보내지 못했습니다: %@",
    "Export certificate": "인증서 내보내기",
    "Password (optional)": "암호(선택)",
    "Export": "내보내기",
    "Exporting": "내보내는 중",
    "Saves this certificate and its private key as a .p12 file, for another signing app or a computer to sign with. Choose a password, which you'll need to import the file, or leave it empty: signing apps import it without one, but a Mac won't. Keep the file to yourself.":
        "이 인증서와 개인 키를 .p12 파일로 저장합니다. 다른 서명 앱이나 컴퓨터에서 서명할 때 사용할 수 있습니다. 암호를 정하면 파일을 가져올 때 필요합니다. 비워 두어도 서명 앱은 가져올 수 있지만 Mac은 가져올 수 없습니다. 파일은 본인만 보관하세요.",
    "SideInstaller can export only the certificate it signs with, and none of these is it: a certificate's private key stays on the device that asked Apple for it.":
        "SideInstaller는 서명에 사용하는 인증서만 내보낼 수 있는데, 이 목록에는 해당하는 인증서가 없습니다. 인증서의 개인 키는 Apple에 인증서를 요청한 기기에만 남아 있기 때문입니다.",
    "SideInstaller signs with this one": "SideInstaller가 이 인증서로 서명합니다",
    "SideInstaller itself is signed with this one": "SideInstaller 자체가 이 인증서로 서명되었습니다",

    // MARK: - SideStore's certificate (sidestore://certificate)

    "Use SideStore's certificate": "SideStore의 인증서 사용",
    "Checking the certificate": "인증서 확인 중",
    "SideStore opens and sends back its certificate. SideInstaller then signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideStore가 열리고 자신의 인증서를 돌려보냅니다. 그러면 SideInstaller도 같은 인증서로 서명하므로, 무료 Apple ID에서도 두 앱이 서로의 인증서를 폐기할 필요가 없습니다.",
    "Apple won't issue a second signing certificate for this Apple ID. If you're signed in to SideStore with it, SideInstaller can sign with SideStore's certificate too, and nothing is revoked. Otherwise, revoke the one it has: the install then continues, but it can't be undone.":
        "Apple은 이 Apple ID에 서명 인증서를 2개 발급하지 않습니다. 이 Apple ID로 SideStore에 로그인되어 있다면 SideInstaller도 SideStore의 인증서로 서명할 수 있으며, 아무것도 폐기되지 않습니다. 그렇지 않다면 이미 있는 인증서를 폐기하세요. 설치를 계속할 수 있지만, 이 작업은 되돌릴 수 없습니다.",
    "If you're signed in to SideStore with this Apple ID, tap “Use SideStore's certificate” above: SideInstaller signs with that one too, and nothing is revoked.":
        "이 Apple ID로 SideStore에 로그인되어 있다면 위의 “SideStore의 인증서 사용”을 탭하세요. SideInstaller도 그 인증서로 서명하며, 아무것도 폐기되지 않습니다.",
    "SideInstaller signs with “%@” from now on. Nothing was revoked, so the apps already signed with it keep working.":
        "이제부터 SideInstaller는 “%@” 인증서로 서명합니다. 폐기된 것은 없으므로 이 인증서로 이미 서명한 앱은 계속 작동합니다.",
    "SideInstaller already signs with “%@”.": "SideInstaller는 이미 “%@” 인증서로 서명하고 있습니다.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (SideStore may be signed in with a different one). Nothing was changed.":
        "이 Apple ID의 인증서가 아닙니다. 이미 폐기되었거나 다른 Apple ID의 인증서입니다(SideStore에 다른 Apple ID로 로그인되어 있을 수 있습니다). 변경된 것은 없습니다.",
    "The certificate siboot left isn't one of this Apple ID's: it has been revoked, or siboot signed in with another Apple ID. Nothing was changed.":
        "siboot가 남긴 인증서는 이 Apple ID의 인증서가 아닙니다. 이미 폐기되었거나 siboot에서 다른 Apple ID로 로그인했습니다. 변경된 것은 없습니다.",
    "The certificate siboot left couldn't be opened with the password it left. Nothing was changed. Install SideInstaller again with siboot to sign with the same certificate.":
        "siboot가 남긴 인증서를 함께 남긴 암호로 열 수 없었습니다. 변경된 것은 없습니다. 같은 인증서로 서명하려면 siboot로 SideInstaller를 다시 설치하세요.",
    "Couldn't use that certificate: %@": "해당 인증서를 사용하지 못했습니다: %@",
    "SideStore isn't installed on this iPhone, so there's no certificate to get from it.":
        "이 iPhone에 SideStore가 설치되어 있지 않아서 가져올 인증서가 없습니다.",
    "SideStore didn't send its certificate. If you haven't signed in to SideStore yet, it has none: sign in there with this Apple ID, then try again.":
        "SideStore가 인증서를 보내지 않았습니다. 아직 SideStore에 로그인하지 않았다면 SideStore에는 인증서가 없습니다. 이 Apple ID로 SideStore에 로그인한 다음 다시 시도하세요.",
    "Inside LiveContainer, SideStore can't send its certificate back to SideInstaller, and LiveContainer doesn't hold one yet. In LiveContainer's Settings, tap “Import Certificate From SideStore” (sign in to SideStore first if it has no certificate), then try again here.":
        "LiveContainer 안에서는 SideStore가 인증서를 SideInstaller로 돌려보낼 수 없고, LiveContainer에도 아직 인증서가 없습니다. LiveContainer의 설정에서 “Import Certificate From SideStore”를 탭한 다음(SideStore에 인증서가 없다면 먼저 SideStore에 로그인하세요) 여기서 다시 시도하세요.",
    "The certificate LiveContainer holds for SideStore isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed. If SideStore has made a new one since, tap “Refresh Certificate from SideStore” in LiveContainer's Settings, then try again here.":
        "LiveContainer가 SideStore용으로 보관한 인증서는 이 Apple ID의 인증서가 아닙니다. 이미 폐기되었거나 다른 Apple ID의 인증서입니다. 변경된 것은 없습니다. 그 사이 SideStore가 새 인증서를 만들었다면 LiveContainer의 설정에서 “Refresh Certificate from SideStore”를 탭한 다음 여기서 다시 시도하세요.",
    "SideInstaller takes SideStore's certificate from LiveContainer and signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideInstaller가 LiveContainer에서 SideStore의 인증서를 가져와 같은 인증서로 서명하므로, 무료 Apple ID에서도 두 앱이 서로의 인증서를 폐기할 필요가 없습니다.",
    "Sign with this certificate?": "이 인증서로 서명하시겠습니까?",
    "A link sent SideInstaller a signing certificate. Only use it if you asked for one: SideInstaller will sign apps with it from now on, in place of its own. It's used only if it's one of your Apple ID's certificates.":
        "링크를 통해 SideInstaller에 서명 인증서가 전달되었습니다. 직접 요청한 경우에만 사용하세요. 사용하면 SideInstaller가 자체 인증서 대신 이 인증서로 앱에 서명합니다. 내 Apple ID의 인증서 중 하나인 경우에만 사용됩니다.",
    "Use it": "사용",
    "That link was meant to carry a signing certificate, but what it holds can't be read.":
        "이 링크는 서명 인증서를 전달하려는 것이었지만, 담긴 내용을 읽을 수 없습니다.",

    // MARK: - Location tab

    "Location spoofing": "위치 변경",
    "Not simulating": "시뮬레이션 안 함",
    "Simulated": "시뮬레이션 중",
    "Pick a place": "장소 선택",
    "Search for a place": "장소 검색",
    "Nothing found for “%@”.": "“%@”에 대한 검색 결과가 없습니다.",
    "Set location": "위치 설정",
    "Downloading the developer disk image… %d%%": "개발자 디스크 이미지 다운로드 중… %d%%",
    "Setting": "설정 중",
    "Reset to real location": "실제 위치로 되돌리기",
    "Some apps can tell": "일부 앱은 알아챕니다",
    "iOS marks a location set this way as simulated, and any app that asks can see that. Attendance apps, banks and some games may refuse it. SideInstaller can't hide the mark: to use one of them, reset to the real location first, then open it again.":
        "iOS는 이렇게 설정한 위치를 시뮬레이션된 위치로 표시하며, 확인하는 앱은 모두 이를 알 수 있습니다. 근태 관리 앱, 은행 앱, 일부 게임은 이 위치를 거부할 수 있습니다. SideInstaller는 이 표시를 숨길 수 없습니다. 이런 앱을 사용하려면 먼저 실제 위치로 되돌린 다음 앱을 다시 여세요.",
    "Location set to %@.": "위치를 %@(으)로 설정했습니다.",
    "Location reset. The device is using its own again.": "위치를 초기화했습니다. 기기가 다시 실제 위치를 사용합니다.",
    "That isn't a valid coordinate.": "올바른 좌표가 아닙니다.",
    "Location session closed — set it up again.": "위치 세션이 종료되었습니다. 다시 설정하세요.",
    "Downloading %@ failed (HTTP %d).": "%@ 다운로드에 실패했습니다(HTTP %d).",
    "Couldn't build the download URL for %@.": "%@의 다운로드 URL을 만들지 못했습니다.",

    // Location › saved places and GPX routes.
    "Saved places": "저장된 장소",
    "Save this place": "이 장소 저장",
    "Rename this place": "이 장소 이름 변경",
    "Rename": "이름 변경",
    "Name": "이름",
    "Show on map": "지도에 표시",
    "Tap Save under the map to keep the spot under the pin. Tapping a saved place sets it straight away.":
        "지도 아래의 저장을 탭하면 핀이 가리키는 위치를 저장합니다. 저장된 장소를 탭하면 바로 그 위치로 설정됩니다.",
    "Play a GPX route": "GPX 경로 재생",
    "Import a GPX, KML or GeoJSON file, or a list of coordinates, and the device moves along it at the speed you pick, then stays at its last point.":
        "GPX, KML, GeoJSON 파일이나 좌표 목록을 가져오면 기기가 선택한 속도로 그 경로를 따라 이동하고, 마지막 지점에 머뭅니다.",
    "Import GPX file": "GPX 파일 가져오기",
    "Couldn't read %@ as a GPX file.": "%@ 파일을 GPX 파일로 읽지 못했습니다.",
    "Couldn't read %@ as a route. Import a GPX, KML or GeoJSON file, or one with a latitude and longitude on each line.":
        "%@ 파일을 경로로 읽지 못했습니다. GPX, KML, GeoJSON 파일이나 줄마다 위도와 경도가 있는 파일을 가져오세요.",
    "%@ has no track, route or waypoints in it.": "%@ 파일에 트랙, 경로, 웨이포인트가 없습니다.",
    "As recorded": "기록된 대로",
    "Walk": "도보",
    "Cycle": "자전거",
    "Drive": "자동차",
    "Speed": "속도",
    "Play route": "경로 재생",
    "Playing route · %d%%": "경로 재생 중 · %d%%",
    "Route paused · %d%%": "경로 일시 중지됨 · %d%%",
    "Pause": "일시 중지",
    "Resume": "계속",
    "At the end": "끝에 도달하면",
    "Stay there": "그 자리에 머물기",
    "Start again": "처음부터 다시",
    "Go back to the real location": "실제 위치로 되돌리기",
    "Stop here": "여기서 중지",
    "%@ of %@": "%@ / %@",
    "Route finished. The device stays at its last point.": "경로가 끝났습니다. 기기는 마지막 지점에 머뭅니다.",
    "Route stopped. The device stays where it got to.": "경로를 중지했습니다. 기기는 도달한 지점에 머뭅니다.",
    "Route playback stopped: %@": "경로 재생이 중지되었습니다: %@",
    // Location › planned routes (OpenStreetMap).
    "Add stop": "경유지 추가",
    "Add as stop": "경유지로 추가",
    "Plan a route": "경로 계획",
    "Travel by": "이동 수단",
    "Goes along each street at its speed limit, from OpenStreetMap. A street without one mapped gets the usual limit for its kind of road.":
        "OpenStreetMap의 제한 속도에 따라 각 도로를 이동합니다. 제한 속도가 등록되지 않은 도로는 해당 도로 종류의 일반적인 제한 속도를 적용합니다.",
    "Rides streets and paths a bike can take, at a cycling pace.": "자전거로 갈 수 있는 도로와 길을 자전거 속도로 이동합니다.",
    "Walks streets and paths at a walking pace.": "도로와 길을 걷는 속도로 이동합니다.",
    "Start where the device is": "기기가 있는 위치에서 시작",
    "Move the map so the pin is on a place, then tap Add stop. Add as many as you like: the route goes to each in order.":
        "핀이 원하는 장소에 오도록 지도를 움직인 뒤 “경유지 추가”를 탭하세요. 원하는 만큼 추가할 수 있으며, 경로는 추가한 순서대로 각 경유지를 지납니다.",
    "The device's location": "기기의 위치",
    "Stop %d": "경유지 %d",
    "Clear stops": "경유지 지우기",
    "Move up": "위로 이동",
    "Move down": "아래로 이동",
    "Find route": "경로 찾기",
    "Finding route": "경로를 찾는 중",
    "Add one more stop to plan a route.": "경로를 계획하려면 경유지를 하나 더 추가하세요.",
    "Routes from OpenStreetMap, © OpenStreetMap contributors":
        "경로 출처: OpenStreetMap, © OpenStreetMap 기여자",
    "Speed limits are mapped for all of it.": "전 구간의 제한 속도가 등록되어 있습니다.",
    "Speed limits are mapped for %d%% of it; the rest is estimated.":
        "구간의 %d%%에 제한 속도가 등록되어 있으며, 나머지는 추정한 값입니다.",
    "Average %@": "평균 %@",
    "Speed limit %@": "제한 속도 %@",
    "No speed limit · going %@": "제한 속도 없음 · 이동 속도 %@",
    "No limit mapped · going %@": "제한 속도 미등록 · 이동 속도 %@",
    "Going %@": "이동 속도 %@",
    "No street name": "도로명 없음",
    "Estimated speed limit %@": "추정 제한 속도 %@",
    "No speed limit": "제한 속도 없음",
    "No route found between these stops. Move them onto roads or paths, or travel another way.":
        "이 경유지들 사이의 경로를 찾지 못했습니다. 경유지를 도로나 길 위로 옮기거나 다른 이동 수단을 선택하세요.",
    "A stop is too far from any road or path. Move it closer and try again.":
        "경유지가 도로나 길에서 너무 멀리 떨어져 있습니다. 더 가까이 옮긴 뒤 다시 시도하세요.",
    "Too many stops for the route server. Take some out and try again.":
        "경로 서버에서 처리하기에 경유지가 너무 많습니다. 일부를 삭제한 뒤 다시 시도하세요.",
    "That route is too long for the route server. Make it shorter, or split it up.":
        "경로 서버에서 처리하기에 경로가 너무 깁니다. 경로를 줄이거나 나누어 주세요.",
    "The route server is busy. Try again in a minute.": "경로 서버가 바쁩니다. 잠시 후 다시 시도하세요.",
    "The route server couldn't plan this route (%@).": "경로 서버가 이 경로를 계획하지 못했습니다(%@).",

    // MARK: - Entitlements tab

    "Entitlements": "Entitlements",
    "Load apps": "앱 불러오기",
    "%d App ID": "App ID %d개",
    "%d App IDs": "App ID %d개",
    "No App IDs": "App ID 없음",
    "This Apple ID hasn't registered any apps yet. Install something with SideInstaller first, then come back.":
        "이 Apple ID로 등록된 앱이 아직 없습니다. 먼저 SideInstaller로 앱을 설치한 뒤 다시 확인하세요.",
    "Memory and performance": "메모리 및 성능",
    "Other free capabilities": "기타 무료 기능",
    "Beta": "베타",
    "Recommended": "추천",
    "Select all": "모두 선택",
    "None": "선택 해제",
    "Value|None": "없음",
    "Enable %d selected": "선택한 %d개 활성화",
    "Asking Apple": "Apple에 요청하는 중",
    "%d of %d enabled": "%d/%d 활성화됨",
    "Install the app again for these to take effect.": "적용하려면 앱을 다시 설치하세요.",

    // MARK: - Sideloaded apps tab

    "Sideloaded apps": "사이드로드한 앱",
    "Reading the device": "기기를 읽는 중",

    // Refresh all: signing the installed apps again.
    "iOS %@ isn't supported — SideInstaller needs iOS %@ or later.":
        "iOS %@ 버전은 지원되지 않습니다. SideInstaller는 iOS %@ 이상이 필요합니다.",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). Under Tools › Certificates, use SideStore's certificate or revoke that one, then refresh again.":
        "Apple이 이 Apple ID에 서명 인증서를 발급하지 않습니다. 이미 인증서가 있다고 응답했습니다(오류 7460). 도구 › 인증서에서 SideStore의 인증서를 사용하거나 기존 인증서를 폐기한 뒤 다시 갱신하세요.",
    "An install is already running. Wait for it to finish, then refresh.":
        "이미 설치가 진행 중입니다. 끝날 때까지 기다린 뒤 다시 갱신하세요.",
    "Getting ready": "준비 중",
    "Stopping after this app": "이 앱까지 진행하고 중단하는 중",
    "Refreshing %@": "%@ 갱신 중",
    "Signed by team %@, not the one you're signed in as — refreshing it here would install a second copy.":
        "지금 로그인한 팀이 아닌 %@ 팀이 서명한 앱입니다. 여기서 갱신하면 사본이 하나 더 설치됩니다.",
    "Refreshed. Its seven days start again now.": "갱신했습니다. 7일이 지금부터 다시 시작됩니다.",
    "Nothing was refreshed.": "갱신된 앱이 없습니다.",
    "Refreshed %d of %d apps.": "앱 %d개를 갱신했습니다(전체 %d개).",
    "Refresh all apps?": "모든 앱을 갱신하시겠습니까?",
    "Refresh all": "모두 갱신",
    "My apps|Refresh": "갱신",
    "%@ will be signed again with your Apple ID and installed over the copy on this device. It keeps its data, and its seven days start over.":
        "%@ 앱을 Apple ID로 다시 서명해 이 기기에 있는 앱 위에 설치합니다. 데이터는 그대로 유지되고, 7일이 다시 시작됩니다.",
    "%d apps will be signed again with your Apple ID and installed over the copies on this device. They keep their data, and their seven days start over.":
        "앱 %d개를 Apple ID로 다시 서명해 이 기기에 있는 앱 위에 설치합니다. 데이터는 그대로 유지되고, 7일이 다시 시작됩니다.",
    "%@ will get a new provisioning profile from Apple, so its seven days start over. If that isn't enough, it's signed and installed again. It keeps its data.":
        "%@ 앱이 Apple에서 새 프로비저닝 프로파일을 받아 7일이 다시 시작됩니다. 그것으로 부족하면 앱을 다시 서명하고 설치합니다. 데이터는 그대로 유지됩니다.",
    "%d apps will get new provisioning profiles from Apple, so their seven days start over. Where that isn't enough, the app is signed and installed again. They keep their data.":
        "앱 %d개가 Apple에서 새 프로비저닝 프로파일을 받아 7일이 다시 시작됩니다. 그것으로 부족한 앱은 다시 서명하고 설치합니다. 데이터는 그대로 유지됩니다.",
    "%@ will be signed again with your certificate and installed over the copy on this device. It keeps its data.":
        "%@ 앱을 내 인증서로 다시 서명해 이 기기에 있는 앱 위에 설치합니다. 데이터는 그대로 유지됩니다.",
    "%d apps will be signed again with your certificate and installed over the copies on this device. They keep their data.":
        "앱 %d개를 내 인증서로 다시 서명해 이 기기에 있는 앱 위에 설치합니다. 데이터는 그대로 유지됩니다.",
    "%d app can be refreshed from this page.":
        "이 화면에서 앱 %d개를 갱신할 수 있습니다.",
    "%d apps can be refreshed from this page.":
        "이 화면에서 앱 %d개를 갱신할 수 있습니다.",
    "Reload": "다시 불러오기",
    "Waiting": "대기 중",
    "In progress": "진행 중",
    "Failed": "실패",
    "%d app here has no IPA in SideInstaller, so it can't be refreshed from this page. Refresh it in whatever installed it, or import its .ipa first.":
        "이 목록의 앱 %d개는 SideInstaller에 IPA가 없어 이 화면에서 갱신할 수 없습니다. 해당 앱을 설치한 도구에서 갱신하거나, 먼저 .ipa를 가져오세요.",
    "%d apps here have no IPA in SideInstaller, so they can't be refreshed from this page. Refresh them in whatever installed them, or import their .ipa first.":
        "이 목록의 앱 %d개는 SideInstaller에 IPA가 없어 이 화면에서 갱신할 수 없습니다. 해당 앱을 설치한 도구에서 갱신하거나, 먼저 .ipa를 가져오세요.",
    "%d app": "앱 %d개",
    "%d apps": "앱 %d개",
    "%d app needs refreshing": "앱 %d개 갱신 필요",
    "%d apps need refreshing": "앱 %d개 갱신 필요",
    "No sideloaded apps": "사이드로드한 앱 없음",
    "Nothing on this device was installed with a provisioning profile. App Store apps don't expire, so they aren't listed here.":
        "이 기기에서 프로비저닝 프로파일로 설치된 앱이 없습니다. App Store 앱은 만료되지 않으므로 여기에 표시되지 않습니다.",
    "No matching profile": "일치하는 프로파일 없음",
    "Expires today": "오늘 만료",
    "Expires tomorrow": "내일 만료",
    "Expires in %d days — %@": "%d일 후 만료 — %@",
    "Expired %@": "%@에 만료됨",
    "Unused profiles": "사용하지 않는 프로파일",
    "Issued to App IDs no installed app is running on, by whichever app or service signed them. iOS keeps each until it runs out.":
        "설치된 어떤 앱도 사용하지 않는 App ID에, 서명한 앱이나 서비스가 발급한 프로파일입니다. iOS는 만료될 때까지 각각 보관합니다.",
    "Older profiles": "이전 프로파일",
    "Bundle identifier": "번들 ID",
    "App ID": "App ID",
    "Version": "버전",
    "Profile name": "프로파일 이름",
    "Team": "팀",
    "Team ID": "팀 ID",
    "Issued": "발급일",
    "Profile UUID": "프로파일 UUID",
    "Capabilities": "기능",
    "Wildcard App ID — it covers any bundle id under it, and can't carry app-specific capabilities.":
        "와일드카드 App ID — 그 아래의 모든 번들 ID에 적용되며, 앱별 기능(Capabilities)은 포함할 수 없습니다.",
    "The device has no provisioning profile for this App ID. The app may already have stopped launching — install it again to fix that.":
        "이 App ID에 대한 프로비저닝 프로파일이 기기에 없습니다. 앱이 이미 실행되지 않을 수 있습니다. 다시 설치하면 해결됩니다.",

    // MARK: - Side by Side, step by step

    "Couldn't download %@: %@": "%@을(를) 다운로드할 수 없습니다: %@",
    "Their iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. They need to delete one, then you can try again.":
        "상대방 iPhone에는 이미 무료 Apple ID로 서명된 앱이 3개 있습니다. 만료된 앱을 포함해 iOS가 허용하는 최대치입니다. 상대방이 하나를 삭제한 뒤 다시 시도하세요.",
    "%@ is on their iPhone, but its pairing file couldn't be added (%@). Run Side by Side again, or import a pairing file in %@.":
        "%@은(는) 상대방 iPhone에 설치되었지만 페어링 파일을 넣지 못했습니다(%@). Side by Side를 다시 실행하거나 %@에서 페어링 파일을 가져오세요.",
    "Get started": "시작하기",
    "What should go on their iPhone?": "상대방 iPhone에 무엇을 설치할까요?",
    "Pick one. You can come back for another one later.": "하나를 고르세요. 나중에 돌아와 다른 것도 설치할 수 있습니다.",
    "Which Apple ID signs it?": "어떤 Apple ID로 서명할까요?",
    "The app is signed with it, and needs it again every 7 days to keep opening. Use the iPhone owner's.":
        "앱은 이 Apple ID로 서명되며, 계속 열리려면 7일마다 다시 필요합니다. iPhone 소유자의 Apple ID를 쓰세요.",
    "Their Apple ID": "상대방 Apple ID",
    "Recommended: they keep their apps signed with it.": "추천: 상대방이 이 계정으로 앱 서명을 유지합니다.",
    "My Apple ID": "내 Apple ID",
    "Only if you'll keep their apps signed yourself: they won't have this Apple ID's password.":
        "상대방 앱의 서명을 직접 유지할 때만 선택하세요. 상대방은 이 Apple ID의 암호를 모릅니다.",
    "Used for this install only, and never saved.": "이번 설치에만 쓰고 저장하지 않습니다.",
    "Apple may send a code to their devices, so keep their iPhone close.":
        "Apple이 상대방 기기로 코드를 보낼 수 있으니 상대방 iPhone을 가까이 두세요.",
    "Get their iPhone ready": "상대방 iPhone 준비",
    "Do this on their iPhone, then start.": "상대방 iPhone에서 다음을 마친 뒤 시작하세요.",
    "Connect their iPhone to the same Wi-Fi network as this one.":
        "상대방 iPhone을 이 iPhone과 같은 Wi-Fi 네트워크에 연결하세요.",
    "Turn on Developer Mode under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "설정 › 개인정보 보호 및 보안 › 개발자 모드에서 개발자 모드를 켜고, 재시동 후 확인하세요.",
    "Unlock their iPhone and keep it next to this one.": "상대방 iPhone의 잠금을 해제하고 이 iPhone 옆에 두세요.",
    "Installing %@ on their iPhone": "상대방 iPhone에 %@ 설치 중",
    "Waiting for their iPhone…": "상대방 iPhone을 기다리는 중…",
    "Looking for their iPhone…": "상대방 iPhone을 찾는 중…",
    "Handing over the pairing file…": "페어링 파일 전달 중…",
    "Change details": "정보 변경",
    "%@ is on their iPhone": "%@이(가) 상대방 iPhone에 설치됨",
    "Finish on their iPhone": "상대방 iPhone에서 마무리",
    "This iPhone no longer keeps a pairing with theirs.":
        "이 iPhone은 더 이상 상대방 iPhone과의 페어링을 보관하지 않습니다.",
    "Install another app": "다른 앱 설치",
    "Open SideStore and sign in with the same Apple ID. Its pairing file is already in place.":
        "SideStore를 열고 같은 Apple ID로 로그인하세요. 페어링 파일은 이미 들어 있습니다.",
    "Open LiveContainer, go to its Settings tab, and tap “Import Certificate From SideStore”.":
        "LiveContainer를 열고 Settings 탭에서 “Import Certificate From SideStore”를 탭하세요.",

    // MARK: - Settings

    "Settings": "설정",
    "Done": "완료",
    "Language": "언어",
    "App language": "앱 언어",
    "Main color": "기본 색상",
    "Secondary color": "보조 색상",
    "Cards, popups and quiet buttons use a dark shade of it.": "카드, 팝업, 보조 버튼에 이 색상의 어두운 색조가 사용됩니다.",
    "Custom": "직접 지정",
    "Hex code": "16진수 코드",
    "Blue": "파란색",
    "Purple": "보라색",
    "Pink": "분홍색",
    "Red": "빨간색",
    "Orange": "주황색",
    "Yellow": "노란색",
    "Green": "초록색",
    "Teal": "청록색",
    "Sounds": "사운드",
    "Sound effects": "효과음",
    "Auto": "자동",
    // The Tunnel section: starting LocalDevVPN from here.
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic — the device just isn't listening on its pairing port. That port only opens while Developer Mode is on, and iOS asks for it again after every restart: turn it on under Settings › Privacy & Security › Developer Mode, then try again. If it's already on, pair this iPhone again under “Pairing file”.":
        "%@:%d에서 연결을 거부했습니다. 터널은 트래픽을 전달하고 있지만, 기기가 페어링 포트를 열고 있지 않다는 뜻입니다. 이 포트는 개발자 모드가 켜져 있을 때만 열리고, iOS는 재시동할 때마다 다시 켜라고 요청합니다. 설정 › 개인정보 보호 및 보안 › 개발자 모드를 켠 뒤 다시 시도하세요. 이미 켜져 있다면 “페어링 파일”에서 이 iPhone을 다시 페어링하세요.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port: Developer Mode is off. Turn it on under Settings › Privacy & Security › Developer Mode (the iPhone restarts), then try again.":
        "%@:%d에서 연결을 거부했습니다. 터널은 트래픽을 전달하고 있지만, 개발자 모드가 꺼져 있어 이 iPhone이 페어링 포트를 열고 있지 않습니다. 설정 › 개인정보 보호 및 보안 › 개발자 모드를 켠 뒤(iPhone이 재시동됩니다) 다시 시도하세요.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port, although Developer Mode is on. Pair this iPhone again under “Pairing file”, then try again. If it still fails, restart the iPhone.":
        "%@:%d에서 연결을 거부했습니다. 터널은 트래픽을 전달하고 있지만, 개발자 모드가 켜져 있는데도 이 iPhone이 페어링 포트를 열고 있지 않습니다. “페어링 파일”에서 이 iPhone을 다시 페어링한 뒤 다시 시도하세요. 그래도 실패하면 iPhone을 재시동하세요.",
    "Start LocalDevVPN when needed": "필요할 때 LocalDevVPN 시작",
    "Start LocalDevVPN now": "지금 LocalDevVPN 시작",

    "Downloaded IPAs": "다운로드한 IPA",
    "%@ used": "%@ 사용 중",
    "imported": "가져옴",
    "No downloaded IPAs. Ones you install from the Install tab are cached here.":
        "다운로드한 IPA가 없습니다. 설치 탭에서 설치한 IPA가 여기에 보관됩니다.",
    "Downloaded %@": "%@ 다운로드됨",
    "Added %@": "%@ 추가됨",
    "Delete this download?": "이 다운로드를 삭제하시겠습니까?",
    "Delete": "삭제",
    "“%@” (%@) will be removed. You can download it again any time from the Install tab.":
        "“%@”(%@) 파일이 삭제됩니다. 설치 탭에서 언제든 다시 다운로드할 수 있습니다.",
    "“%@” (%@) will be removed. SideInstaller can still refresh an app installed from it with a new provisioning profile, but can't sign the app again without this file.":
        "“%@”(%@) 파일이 삭제됩니다. 이 파일로 설치한 앱은 새 프로비저닝 프로파일로 계속 갱신할 수 있지만, 이 파일이 없으면 다시 서명할 수 없습니다.",
    "Couldn't delete %@: %@": "%@ 파일을 삭제하지 못했습니다: %@",
    "Server": "서버",
    "Custom…": "직접 입력…",
    "Server URL": "서버 URL",
    "Anisette Server": "Anisette 서버",
    "Starts with %@": "%@부터 시작",
    "Auto starts with the server that signed in last, then tries the others, the ones most likely to work first.":
        "자동은 마지막으로 로그인에 성공한 서버부터 시작해서, 작동할 가능성이 높은 순서대로 나머지 서버를 시도합니다.",
    "Only this server is tried. If it fails, so does sign-in: choose Auto to have SideInstaller try the others.":
        "이 서버만 시도합니다. 실패하면 로그인도 실패하므로, 자동을 선택해 SideInstaller가 다른 서버를 시도하게 하세요.",
    "Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let SideInstaller try the others when one fails.":
        "설정 › Anisette 서버에서 선택한 서버만 시도했습니다. 그곳에서 자동을 선택하면 실패했을 때 SideInstaller가 다른 서버를 시도합니다.",
    "Apple refused the sign-in before checking your password (error -29004, “possible environment mismatch”). It isn't about your Apple ID or your password: Apple didn't accept the device details the anisette server sent. Try again later, pick another server in Settings › Anisette Server, or check for a SideInstaller update.":
        "Apple이 암호를 확인하기 전에 로그인을 거부했습니다(오류 -29004, “possible environment mismatch”). Apple ID나 암호 문제가 아닙니다. Anisette 서버가 보낸 기기 정보를 Apple이 받아들이지 않았습니다. 나중에 다시 시도하거나, 설정 › Anisette 서버에서 다른 서버를 선택하거나, SideInstaller 업데이트를 확인하세요.",
    "Device IP": "기기 IP",
    "Advanced": "고급",
    "Refresh with profiles only": "프로파일만으로 갱신",
    "A refresh installs only a new provisioning profile, which saves space and time. When the new profile can't replace the old one, the app is signed and installed again as usual.":
        "갱신할 때 새 프로비저닝 프로파일만 설치하므로 공간과 시간이 절약됩니다. 새 프로파일이 기존 프로파일을 대신할 수 없으면 평소처럼 앱을 다시 서명하고 설치합니다.",
    "Refresh links run without asking": "갱신 링크를 묻지 않고 실행",
    "A sideinstaller://refresh link then starts Refresh all as soon as it's opened, so a Shortcuts automation can run it with nobody there. Links that install or import something still ask first.":
        "켜면 sideinstaller://refresh 링크가 열리는 즉시 모두 갱신을 시작하므로, 단축어 자동화가 아무도 없을 때에도 실행할 수 있습니다. 무언가를 설치하거나 가져오는 링크는 계속 먼저 묻습니다.",
    "A link asked SideInstaller to refresh every app it can, as Refresh all does. The apps keep their data. To let these links run without asking, for an automation, turn on Settings › Advanced › Refresh links run without asking.":
        "링크가 SideInstaller에 갱신할 수 있는 모든 앱을 모두 갱신처럼 갱신하도록 요청했습니다. 앱의 데이터는 유지됩니다. 자동화를 위해 이 링크를 묻지 않고 실행하려면 설정 › 고급 › 갱신 링크를 묻지 않고 실행을 켜세요.",
    "Clear": "지우기",
    "Activity Log (%d)": "활동 로그 (%d)",
    "Verbose logging": "상세 로그",
    "Adds the messages exchanged with iOS to the log, for tracking down a connection problem. Leave it off otherwise, as they quickly fill the log.":
        "iOS와 주고받는 메시지를 로그에 추가해 연결 문제를 찾을 수 있게 합니다. 로그가 금방 가득 차므로 그 밖에는 꺼 두세요.",

    // Settings › Developer Mode: AMFI requests over the device link.
    "Developer Mode": "개발자 모드",
    "Show Developer Mode in Settings": "설정에서 개발자 모드 표시",
    "Turn on Developer Mode": "개발자 모드 켜기",
    "Asking this iPhone…": "이 iPhone에 요청하는 중…",
    "Both need a link to this iPhone that already works: LocalDevVPN plus a pairing file, such as one imported on iOS 17.4 to 26. On iOS 27 the link itself needs Developer Mode, so they can't bring back a missing option there.":
        "두 방법 모두 이미 작동하는 이 iPhone과의 연결이 필요합니다. LocalDevVPN과, iOS 17.4~26에서 가져온 것과 같은 페어링 파일이 있어야 합니다. iOS 27에서는 연결 자체에 개발자 모드가 필요하므로, 사라진 옵션을 이 방법으로 되살릴 수 없습니다.",
    "Turn on Developer Mode?": "개발자 모드를 켜시겠습니까?",
    "Turn On and Restart": "켜고 재시동",
    "This iPhone restarts right away. Once you unlock it, tap Turn On in the alert that appears. iOS allows this only while the iPhone has no passcode.":
        "이 iPhone이 바로 재시동됩니다. 잠금을 해제하면 표시되는 알림에서 “켜기”를 탭하세요. iOS는 iPhone에 암호가 설정되어 있지 않을 때만 이 방법을 허용합니다.",
    "Developer Mode is already on.": "개발자 모드가 이미 켜져 있습니다.",
    "Developer Mode now shows under Settings › Privacy & Security, near the bottom. Turn it on there, and iOS restarts to finish.":
        "이제 설정 › 개인정보 보호 및 보안의 아래쪽에 개발자 모드가 표시됩니다. 그곳에서 켜면 iOS가 재시동되어 완료됩니다.",
    "Developer Mode is set to turn on, and this iPhone restarts now. Once you unlock it, tap Turn On.":
        "개발자 모드가 켜지도록 설정되었으며, 이 iPhone이 지금 재시동됩니다. 잠금을 해제한 뒤 “켜기”를 탭하세요.",
    "An install is already running. Wait for it to finish, then try again.":
        "이미 설치가 진행 중입니다. 끝날 때까지 기다린 뒤 다시 시도하세요.",
    "iOS turns Developer Mode on from here only while this iPhone has no passcode. Tap “Show Developer Mode in Settings” and turn it on there instead.":
        "iOS는 iPhone에 암호가 없을 때만 여기에서 개발자 모드를 켤 수 있습니다. 대신 “설정에서 개발자 모드 표시”를 탭하고 설정에서 켜세요.",
    "This iPhone didn't take the Developer Mode request: %@":
        "이 iPhone이 개발자 모드 요청을 받아들이지 않았습니다: %@",

    // MARK: - Release channels & downloads

    "Stable": "Stable",
    "Nightly": "Nightly",

    // Version picker (Advanced)

    "%@ version": "%@ 버전",
    "Latest": "최신",
    "Latest (%@)": "최신 (%@)",
    "Couldn't load the other versions: %@": "다른 버전을 불러오지 못했습니다: %@",
    "Try again": "다시 시도",

    "couldn't find the IPA in the %@ %@ release":
        "%@ %@ 릴리즈에서 IPA를 찾을 수 없습니다",
    "%@ has no %@ release right now": "%@에는 지금 %@ 릴리즈가 없습니다",
    "bad asset URL": "잘못된 에셋 URL",
    "GitHub is rate-limiting this network — it isn't blocked, and the limit clears itself. Try again %@.":
        "이 네트워크에서 GitHub이 요청 횟수를 제한하고 있습니다. 차단된 것은 아니며 제한은 저절로 풀립니다. %@에 다시 시도하세요.",
    "GitHub answered HTTP %d%@": "GitHub이 HTTP %d로 응답했습니다%@",
    "GitHub isn't serving %@ right now — the repository has been taken down, moved or made private, so there's nothing to download. Nothing is wrong with this iPhone or its network.":
        "지금 GitHub이 %@을(를) 제공하지 않습니다. 저장소가 삭제되었거나 이전되었거나 비공개로 바뀌어서 내려받을 파일이 없습니다. 이 iPhone이나 네트워크에는 문제가 없습니다.",
    "couldn't reach GitHub: %@": "GitHub에 연결할 수 없습니다: %@",
    "GitHub's answer wasn't release information (%@) — something on this network may have replaced it.":
        "GitHub의 응답이 릴리즈 정보가 아닙니다(%@). 이 네트워크의 무언가가 응답을 바꿨을 수 있습니다.",
    "what downloaded as %@ isn't an IPA — something on this network returned a page instead, or the transfer stopped partway.":
        "%@(으)로 다운로드된 파일은 IPA가 아닙니다. 이 네트워크가 대신 웹 페이지를 돌려줬거나 전송이 중간에 끊겼을 수 있습니다.",
    "that link answered HTTP %d — it isn't a direct download, or it needs a sign-in.":
        "그 링크가 HTTP %d로 응답했습니다. 직접 다운로드 링크가 아니거나 로그인이 필요합니다.",
    "GitHub has no build of %@'s %@ branch to download right now.":
        "지금 GitHub에는 다운로드할 수 있는 %1$@의 %2$@ 브랜치 빌드가 없습니다.",
    "couldn't download %@ through nightly.link, which passes on GitHub's builds: %@":
        "GitHub 빌드를 전달하는 nightly.link를 통해 %@을(를) 다운로드하지 못했습니다: %@",
    "the %@ build that arrived isn't the file GitHub recorded, so it isn't installed. Try again later.":
        "받은 %@ 빌드가 GitHub에 기록된 파일이 아니라서 설치하지 않습니다. 나중에 다시 시도하세요.",

    // MARK: - Engine failures

    "Two-factor verification was cancelled.": "2단계 인증이 취소되었습니다.",
    "Incorrect Apple ID or password. Check your Apple Account email and password, then try again.":
        "Apple ID 또는 암호가 올바르지 않습니다. Apple 계정의 이메일과 암호를 확인한 뒤 다시 시도하세요.",
    "Apple ID sign-in failed on %@. Error: %@":
        "%@에서 Apple ID 로그인에 실패했습니다. 오류: %@",
    "Apple ID sign-in failed on %@. Error via %@: %@":
        "%@에서 Apple ID 로그인에 실패했습니다. %@ 경유 오류: %@",
    "Apple's sign-in server refused the request (HTTP 503). It isn't your password or the anisette server, so trying more servers won't help. Try again later, or update SideInstaller.":
        "Apple 로그인 서버가 요청을 거부했습니다(HTTP 503). 암호나 Anisette 서버 문제가 아니므로 다른 서버를 시도해도 소용없습니다. 나중에 다시 시도하거나 SideInstaller를 업데이트하세요.",
    "“%@” makes its anisette data with Apple's Android library, and Apple now refuses to finish signing in through those servers (error -80046), after your password and code. In Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "“%@”은(는) Apple의 Android 라이브러리로 anisette 데이터를 만들며, 이제 Apple은 암호와 코드를 입력한 뒤 이러한 서버를 통한 로그인 완료를 거부합니다(오류 -80046). 설정 › Anisette 서버에서 자동 또는 “SideStore (New)” 같은 Mac 서버를 선택하세요.",
    "Apple refused to finish signing in (error -80046), even through a Mac anisette server, the kind it still accepted. Try again later, or check for a SideInstaller update.":
        "Apple이 로그인 완료를 거부했습니다(오류 -80046). 지금까지 허용하던 Mac anisette 서버를 통해서도 마찬가지였습니다. 나중에 다시 시도하거나 SideInstaller 업데이트가 있는지 확인하세요.",
    "Apple refused to finish signing in through “%@” (error -80046). It now only accepts sign-ins through anisette servers on its macOS library: in Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "Apple이 “%@”을(를) 통한 로그인 완료를 거부했습니다(오류 -80046). 이제 Apple은 macOS 라이브러리를 사용하는 anisette 서버를 통한 로그인만 허용합니다. 설정 › Anisette 서버에서 자동 또는 “SideStore (New)” 같은 Mac 서버를 선택하세요.",
    "Apple won't send a code by text or call to this sign-in, so it was sent to your Apple devices.":
        "Apple이 이 로그인에는 문자나 전화로 코드를 보내지 않으므로, 코드를 Apple 기기로 보냈습니다.",
    "Apple didn't confirm sending a code to your Apple devices. If one arrived, enter it; if not, try another way.":
        "Apple이 Apple 기기로 코드를 보냈는지 확인해 주지 않았습니다. 코드를 받았다면 입력하고, 받지 못했다면 다른 방법을 시도하세요.",
    "SideInstaller can't reach Apple's sign-in server (gsa.apple.com), though this iPhone has an internet connection. Something is blocking it: a firewall, a DNS filter or ad blocker, Screen Time content restrictions, or another VPN app. Turn it off or try another network, then try again.":
        "이 iPhone이 인터넷에 연결되어 있는데도 SideInstaller가 Apple 로그인 서버(gsa.apple.com)에 연결할 수 없습니다. 방화벽, DNS 필터나 광고 차단기, 스크린 타임 콘텐츠 제한, 다른 VPN 앱 등이 접속을 막고 있습니다. 해당 기능을 끄거나 다른 네트워크를 사용한 뒤 다시 시도하세요.",
    "SideInstaller can't reach Apple: Cellular Data is turned off for it. Turn SideInstaller on in Settings › Cellular, or join a Wi-Fi network with internet access, then try again.":
        "SideInstaller가 Apple에 연결할 수 없습니다. SideInstaller의 셀룰러 데이터가 꺼져 있습니다. 설정 › 셀룰러에서 SideInstaller를 켜거나, 인터넷이 되는 Wi-Fi에 연결한 뒤 다시 시도하세요.",
    "SideInstaller can't reach Apple: iOS isn't letting it use Wi-Fi. In Settings › Apps › SideInstaller › Wireless Data, choose WLAN & Cellular Data, then try again.":
        "SideInstaller가 Apple에 연결할 수 없습니다. iOS가 Wi-Fi 사용을 허용하지 않고 있습니다. 설정 › 앱 › SideInstaller › 무선 데이터에서 “WLAN 및 셀룰러 데이터”를 선택한 뒤 다시 시도하세요.",
    "SideInstaller can't reach Apple: a VPN set to carry all traffic is disconnected, so iOS is holding traffic back. Reconnect it, or turn off its kill switch or Connect On Demand, then try again.":
        "SideInstaller가 Apple에 연결할 수 없습니다. 모든 트래픽을 전달하도록 설정된 VPN의 연결이 끊겨서 iOS가 트래픽을 막고 있습니다. VPN을 다시 연결하거나 킬 스위치 또는 주문형 연결을 끈 뒤 다시 시도하세요.",
    "SideInstaller can't reach Apple: this iPhone has no internet connection. Connect to Wi-Fi or turn on cellular data, then try again.":
        "SideInstaller가 Apple에 연결할 수 없습니다. 이 iPhone이 인터넷에 연결되어 있지 않습니다. Wi-Fi에 연결하거나 셀룰러 데이터를 켠 뒤 다시 시도하세요.",
    "Apple is temporarily limiting sign-ins for this Apple ID or network (HTTP 429). Trying other servers won't help, and every attempt can extend the wait, so leave it a while before signing in again.":
        "이 Apple ID 또는 네트워크의 로그인을 Apple이 일시적으로 제한하고 있습니다(HTTP 429). 다른 서버를 시도해도 소용없고, 시도할 때마다 대기 시간이 늘어날 수 있으니 한동안 기다렸다가 다시 로그인하세요.",
    "Apple turned this sign-in down before checking the password (error -20970). Check that the Apple ID's email address has no typo. If it's right, the cause is most likely on Apple's side: a new password or more attempts won't help, and too many attempts can lock the account. Try again later.":
        "Apple이 암호를 확인하기 전에 이 로그인을 거부했습니다(오류 -20970). Apple ID의 이메일 주소에 오타가 없는지 확인하세요. 주소가 맞다면 원인은 Apple 쪽에 있을 가능성이 높습니다. 암호를 바꾸거나 여러 번 시도해도 소용이 없으며, 너무 많이 시도하면 계정이 잠길 수 있습니다. 나중에 다시 시도하세요.",
    "If you're sure the password is right, Apple may be limiting sign-in attempts: wait a while before trying again.":
        "암호가 확실히 맞다면, Apple이 로그인 시도를 제한하고 있을 수 있습니다. 잠시 기다린 뒤 다시 시도하세요.",
    "Apple has locked this Apple Account for security reasons (error -20209), so every sign-in fails until it's unlocked. Reset its password at iforgot.apple.com, then sign in again with the new password.":
        "보안상의 이유로 Apple이 이 Apple 계정을 잠갔습니다(오류 -20209). 잠금이 풀릴 때까지 모든 로그인이 실패합니다. iforgot.apple.com에서 암호를 재설정한 뒤 새 암호로 다시 로그인하세요.",
    "the anisette server": "Anisette 서버",
    "all %d anisette servers": "Anisette 서버 %d개 전부",
    "%d anisette servers (%d skipped)": "Anisette 서버 %d개(%d개 건너뜀)",
    "Not signed in.": "로그인되어 있지 않습니다.",
    "No SideStore IPA downloaded.": "다운로드한 SideStore IPA가 없습니다.",
    "Signing failed: %@": "서명 실패: %@",
    "SideInstaller lost the connection to Apple while signing the app. Nothing is wrong with the app or your Apple ID: check the internet connection, then try again. On mobile data, Wi-Fi is more reliable.":
        "앱에 서명하는 동안 Apple과의 연결이 끊겼습니다. 앱이나 Apple ID에는 문제가 없습니다. 인터넷 연결을 확인한 뒤 다시 시도하세요. 셀룰러 데이터보다 Wi-Fi가 더 안정적입니다.",
    "No signed bundle to install.": "설치할 서명된 번들이 없습니다.",
    "Device link dropped — reconnect.":
        "기기와의 연결이 끊어졌습니다. 다시 연결하세요.",
    "Pairing didn't finish — no pairing file yet.":
        "페어링이 끝나지 않았습니다. 아직 페어링 파일이 없습니다.",
    "Pairing file missing — pairing must run first.":
        "페어링 파일이 없습니다. 먼저 페어링을 진행해야 합니다.",
    "Pairing file missing — generate it first.":
        "페어링 파일이 없습니다. 먼저 생성하세요.",
    "No pairing file yet — tap “Generate pairing file” first.":
        "아직 페어링 파일이 없습니다. 먼저 “페어링 파일 생성”을 탭하세요.",
    "%@ isn't installed yet — install must run first.":
        "%@ 앱이 아직 설치되지 않았습니다. 먼저 설치를 진행해야 합니다.",
    "%@ isn't a valid IPA — the download it came from probably returned an error page, or the copy stopped partway. Replace it and tap Install again.":
        "%@ 파일은 올바른 IPA가 아닙니다. 받아온 다운로드가 오류 페이지를 돌려줬거나 복사가 중간에 멈췄을 수 있습니다. 파일을 교체한 뒤 설치를 다시 탭하세요.",
    "%@ isn't an IPA. Pick the .ipa file itself — if it looks right, the download may have saved an error page instead, or stopped partway.":
        "%@ 파일은 IPA가 아닙니다. .ipa 파일 자체를 선택하세요. 올바른 파일 같다면 다운로드가 오류 페이지를 저장했거나 중간에 멈췄을 수 있습니다.",
    "No IPA imported yet. Tap “Import .ipa” and pick one.":
        "가져온 IPA가 아직 없습니다. “.ipa 가져오기”를 탭하고 파일을 선택하세요.",
    "Couldn't import %@: %@": "%@ 파일을 가져오지 못했습니다: %@",
    "That isn't a link SideInstaller can download. Paste the whole https:// address the .ipa downloads from.":
        "SideInstaller가 다운로드할 수 있는 링크가 아닙니다. .ipa를 내려받는 https:// 주소 전체를 붙여넣으세요.",
    "That link didn't return an IPA. It has to download the file itself — a page that only links to the .ipa, or one that asks you to sign in first, arrives here as a web page.":
        "그 링크가 IPA를 돌려주지 않았습니다. 파일 자체를 내려받는 링크여야 합니다. .ipa로 연결만 해 주는 페이지나 먼저 로그인을 요구하는 페이지는 웹 페이지로 전달됩니다.",
    "Couldn't download that link: %@": "그 링크를 다운로드하지 못했습니다: %@",
    "there's nothing to download for a custom IPA — import one first":
        "사용자 지정 IPA는 내려받을 항목이 없습니다. 먼저 IPA를 가져오세요.",
    "your app": "내 앱",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists, or that a request for one is still pending (error 7460). SideInstaller couldn't reuse the certificate that's already there, so it stopped instead of replacing it. See the steps above.":
        "이 Apple ID로는 서명 인증서를 발급받을 수 없습니다. Apple이 이미 인증서가 있거나 발급 요청이 아직 처리 중이라고 응답했습니다(오류 7460). SideInstaller는 기존 인증서를 재사용하지 못했고, 교체하는 대신 작업을 중단했습니다. 위의 안내를 참고하세요.",
    " (UDID %@)": " (UDID %@)",
    "Couldn't register this iPhone%@ with your Apple ID's developer team, so Apple won't issue a provisioning profile. %@ — see the steps above.":
        "이 기기%@를 Apple ID의 개발자 팀에 등록하지 못해서 Apple이 프로비저닝 프로파일을 발급하지 않습니다. %@ — 위의 단계를 참고하세요.",
    "Then come back here — this continues automatically.": "그런 다음 여기로 돌아오세요. 자동으로 이어집니다.",
    "Import an .ipa first": "먼저 .ipa 가져오기",
    "Tap “Import .ipa” above and pick the file — it can live anywhere the Files app can reach, including iCloud Drive or a USB drive.":
        "위의 “.ipa 가져오기”를 탭하고 파일을 선택하세요. 파일 앱에서 접근할 수 있는 곳이면 iCloud Drive나 USB 드라이브에 있어도 됩니다.",
    "Or paste a direct download link under that button, and SideInstaller fetches the .ipa itself.":
        "또는 그 버튼 아래에 다운로드 링크를 붙여넣으면 SideInstaller가 .ipa를 직접 받아옵니다.",
    "Or open the Files app, press and hold the .ipa, tap Share, and pick SideInstaller — that hands the file over without the picker.":
        "또는 파일 앱에서 .ipa를 길게 누르고 공유를 탭한 뒤 SideInstaller를 선택하세요. 선택 창 없이 파일이 바로 전달됩니다.",
    "Or copy it into Files › On My iPhone › SideInstaller, where SideInstaller also finds it.":
        "또는 파일 › 나의 iPhone › SideInstaller에 복사해 두세요. SideInstaller가 그곳의 파일도 찾습니다.",
    "This is the way in where GitHub is blocked: fetch the IPA on any device, bring it over, and install it here.":
        "GitHub이 차단된 곳에서는 이 방법을 쓰세요. 다른 기기에서 IPA를 받아 옮겨 와서 여기서 설치하면 됩니다.",
    "Bring the .ipa yourself": ".ipa를 직접 준비하세요",
    "%@ can't be downloaded while its GitHub repository is offline. The other apps still install as usual.":
        "GitHub 저장소가 오프라인이라 %@ 앱은 다운로드할 수 없습니다. 다른 앱은 평소처럼 설치할 수 있습니다.",
    "To install it anyway, get its .ipa from somewhere you trust, name it %@, and copy it into Files › On My iPhone › SideInstaller.":
        "그래도 설치하려면 신뢰할 수 있는 곳에서 .ipa를 구해 이름을 %@(으)로 바꾸고, 파일 › 나의 iPhone › SideInstaller에 복사하세요.",
    "Then tap Install again — SideInstaller uses your file instead of downloading one.":
        "그런 다음 설치를 다시 탭하세요. SideInstaller가 다운로드하는 대신 그 파일을 사용합니다.",
    "Tap “Get the .ipa” below and save the file, or download it on another device and bring it over.":
        "아래의 “.ipa 받기”를 탭하고 파일을 저장하거나, 다른 기기에서 다운로드한 다음 이쪽으로 옮기세요.",
    "Back in SideInstaller, pick Custom .ipa under Install, tap “Import .ipa” and choose the file. SideInstaller recognizes %@ and sets it up just like its own download.":
        "SideInstaller로 돌아와 설치에서 “사용자 지정 .ipa”를 선택하고 “.ipa 가져오기”를 탭한 다음 파일을 고르세요. SideInstaller가 %@을(를) 인식하여 직접 다운로드한 경우와 똑같이 설정합니다.",
    "Get the .ipa": ".ipa 받기",
    "That code didn't match": "코드가 일치하지 않습니다",
    "Tap “Pair with SideInstaller” again for a new code.":
        "“SideInstaller와 페어링”을 다시 탭하면 새 코드가 나타납니다.",
    "In Settings, tap “Pair with SideInstaller” again.": "설정에서 “SideInstaller와 페어링”을 다시 탭하세요.",
    "Type the new 6-digit code SideInstaller shows you. It isn’t your iPhone’s passcode, and the old code no longer works.":
        "SideInstaller에 표시되는 새 6자리 코드를 입력하세요. iPhone 암호가 아니며, 이전 코드는 더 이상 사용할 수 없습니다.",
    "Pair this iPhone in Settings": "설정에서 이 iPhone 페어링",
    "Open the Settings app, then go to Privacy & Security › Developer Mode.":
        "설정 앱을 열고 개인정보 보호 및 보안 › 개발자 모드로 이동하세요.",
    "Tap “Pair with SideInstaller”.": "“SideInstaller와 페어링”을 탭하세요.",
    "Enter your iPhone’s passcode if it asks for it.": "iPhone 암호를 요청하면 입력하세요.",
    "Come back to SideInstaller, read the code it shows you, then type that same code into the prompt in Settings.":
        "SideInstaller로 돌아와 표시되는 코드를 확인한 뒤, 설정의 입력창에 같은 코드를 입력하세요.",
    "Type the code that appears at the top of the screen into the prompt in Settings. If none appears, come back to SideInstaller to read it.":
        "화면 맨 위에 나타나는 코드를 설정의 입력창에 입력하세요. 코드가 보이지 않으면 SideInstaller로 돌아와 확인하세요.",
    "Allow notifications when SideInstaller asks: that's how the pairing code reaches you in Settings.":
        "SideInstaller가 알림 허용을 요청하면 허용하세요. 그래야 설정에서 페어링 코드를 받을 수 있습니다.",

    // The pairing Live Activity
    "Privacy & Security › Developer Mode › Pair with SideInstaller":
        "개인정보 보호 및 보안 › 개발자 모드 › SideInstaller와 페어링",
    "Paired": "페어링됨",
    "Tap to return to SideInstaller.": "탭하면 SideInstaller로 돌아갑니다.",

    // The install's progress outside the app
    "Installing %@": "%@ 설치 중",
    "Paused": "일시 중지됨",
    "Open SideInstaller to finish the install.":
        "SideInstaller를 열어 설치를 마치세요.",
    "Check the App IDs it needs, then tap Install.":
        "필요한 App ID를 확인한 뒤 설치를 탭하세요.",
    "Tap Trust": "신뢰 탭",
    "Unlock this iPhone and tap Trust when it asks.":
        "이 iPhone의 잠금을 해제하고, 요청이 표시되면 신뢰를 탭하세요.",

    "A signing certificate already exists": "서명 인증서가 이미 있습니다",
    "Apple returned error 7460: this Apple ID already has an iOS development certificate, or a request for one is still pending.":
        "Apple이 오류 7460으로 응답했습니다. 이 Apple ID에 iOS 개발용 인증서가 이미 있거나, 발급 요청이 아직 처리 중입니다.",
    "SideInstaller couldn't reuse it. That happens when the certificate was issued somewhere else — AltStore, SideStore, Sideloadly or Xcode on another device — so the private key it needs isn't on this iPhone.":
        "SideInstaller가 그 인증서를 재사용하지 못했습니다. AltStore, SideStore, Sideloadly, 또는 다른 기기의 Xcode처럼 다른 곳에서 발급된 인증서라서, 필요한 개인 키가 이 iPhone에 없을 때 생기는 문제입니다.",
    "Use “Revoke and retry” above, or open Certificates in the Tools tab, tap “Load certificates”, and revoke it there.":
        "위의 “폐기 후 재시도”를 사용하거나, 도구 탭의 인증서를 열어 “인증서 불러오기”를 탭한 뒤 거기서 폐기하세요.",
    "Revoking is permanent: every app already signed with that certificate stops launching, on every device.":
        "폐기는 되돌릴 수 없습니다. 그 인증서로 서명된 모든 앱이 모든 기기에서 실행되지 않게 됩니다.",
    "Alternatively, sign in with a different (or spare) Apple ID above, then tap Install again.":
        "또는 위에서 다른(또는 여분의) Apple ID로 로그인한 뒤 설치를 다시 탭하세요.",

    // MARK: - Guide cards

    // Guide: reset a locked Apple Account

    "Reset your Apple Account password": "Apple 계정 암호 재설정",
    "Apple has locked this Apple Account for security reasons, often after too many sign-in attempts. Every sign-in fails until it's unlocked, so tapping Install again won't help yet.":
        "보안상의 이유로 Apple이 이 Apple 계정을 잠갔습니다. 로그인 시도가 너무 많았을 때 흔히 생깁니다. 잠금이 풀릴 때까지 모든 로그인이 실패하므로, 지금은 설치를 다시 탭해도 소용없습니다.",
    "Open iForgot, enter this Apple Account's email, and follow Apple's steps to unlock it and reset its password.":
        "iForgot을 열어 이 Apple 계정의 이메일을 입력하고, Apple의 안내에 따라 잠금을 풀고 암호를 재설정하세요.",
    "Back in SideInstaller, open Settings › Account, swipe left on this Apple ID, tap Edit, and enter the new password.":
        "SideInstaller로 돌아와 설정 › 계정에서 이 Apple ID를 왼쪽으로 밀고, 편집을 탭한 뒤 새 암호를 입력하세요.",
    "Then tap Install again.": "그런 다음 설치를 다시 탭하세요.",
    "Open iForgot": "iForgot 열기",
    "Apple won't let this Apple Account use developer services because of its owner's age (error 1102). Sign in with an adult's Apple Account instead.":
        "계정 소유자의 나이 때문에 Apple이 이 Apple 계정의 개발자 서비스 사용을 허용하지 않습니다(오류 1102). 성인의 Apple 계정으로 로그인하세요.",
    "This Apple ID has no App IDs left (error 9120). A free Apple ID can register 10 a week, and each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "이 Apple ID에는 남은 App ID가 없습니다(오류 9120). 무료 Apple ID는 일주일에 10개를 등록할 수 있고, 각각 7일 동안 집계됩니다. 일부가 만료될 때까지 기다리거나 다른 Apple ID로 로그인하세요.",
    "This iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. Delete one of them, then try again.":
        "이 iPhone에는 무료 Apple ID로 서명한 앱이 이미 세 개 있습니다. 만료된 앱을 포함해 iOS가 허용하는 최대 개수입니다. 하나를 삭제한 뒤 다시 시도하세요.",
    "This Apple Account can't sign apps": "이 Apple 계정으로는 앱에 서명할 수 없습니다",
    "Apple only lets adults use the developer services SideInstaller signs apps with, and it reports that this Apple Account belongs to someone younger (error 1102).":
        "SideInstaller가 앱 서명에 쓰는 개발자 서비스는 Apple이 성인에게만 허용합니다. 이 Apple 계정은 미성년자의 계정으로 확인되었습니다(오류 1102).",
    "Sign in with an adult's Apple Account instead: open Settings › Account and add it there.":
        "성인의 Apple 계정으로 로그인하세요. 설정 › 계정을 열어 거기에 추가하면 됩니다.",
    "Apple won't let this Apple Account use developer services until its email address is verified (error 2160). Verify it at account.apple.com, then try again.":
        "이메일 주소를 인증하기 전까지 Apple이 이 Apple 계정의 개발자 서비스 사용을 허용하지 않습니다(오류 2160). account.apple.com에서 인증한 뒤 다시 시도하세요.",
    "Verify your Apple Account's email":
        "Apple 계정 이메일 인증",
    "Apple won't let this Apple Account sign apps until its email address is verified (error 2160). Signing in again or through another anisette server won't change that.":
        "이메일 주소를 인증하기 전까지 Apple이 이 Apple 계정으로 앱을 서명하도록 허용하지 않습니다(오류 2160). 다시 로그인하거나 다른 Anisette 서버를 써도 달라지지 않습니다.",
    "Sign in at account.apple.com with this Apple Account and verify its email address when Apple asks. Apple sends the code or link to that address, so check its spam folder too.":
        "이 Apple 계정으로 account.apple.com에 로그인해 Apple이 요청하면 이메일 주소를 인증하세요. 코드나 링크는 그 주소로 전송되니 스팸 메일함도 확인하세요.",
    "Open Apple Account":
        "Apple 계정 열기",
    "No App IDs left this week": "이번 주에는 남은 App ID가 없습니다",
    "Every app SideInstaller signs needs an App ID, which its extensions share. A free Apple ID can register 10 a week, and each one counts for 7 days.":
        "SideInstaller가 서명하는 모든 앱에는 App ID가 필요하며, 앱의 확장 기능은 이 App ID를 함께 사용합니다. 무료 Apple ID는 일주일에 10개를 등록할 수 있고, 등록한 App ID는 각각 7일 동안 개수에 포함됩니다.",
    "They can't be deleted sooner. Wait until some expire, then tap Install again.":
        "그보다 일찍 삭제할 수는 없습니다. 일부가 만료될 때까지 기다린 뒤 설치를 다시 탭하세요.",
    "Or sign in with a different (or spare) Apple ID in Settings › Account, then tap Install again.":
        "또는 설정 › 계정에서 다른(또는 여분의) Apple ID로 로그인한 뒤 설치를 다시 탭하세요.",
    "Three sideloaded apps already": "이미 사이드로드한 앱이 3개입니다",
    "iOS allows three apps signed with a free Apple ID on an iPhone at a time, and it refused a fourth.":
        "iOS는 무료 Apple ID로 서명한 앱을 iPhone 한 대에 3개까지만 허용하며, 네 번째 앱은 거부했습니다.",
    "Expired apps count too. Delete one you no longer need from the Home Screen.":
        "만료된 앱도 개수에 포함됩니다. 홈 화면에서 필요 없는 앱 하나를 삭제하세요.",
    "Not on the Home Screen? Tools › Sideloaded apps lists them all. Delete it from the App Library, or in Settings › General › iPhone Storage.":
        "홈 화면에 없나요? 도구 › 사이드로드한 앱에 모두 표시됩니다. 앱 보관함이나 설정 › 일반 › iPhone 저장 공간에서 삭제하세요.",

    // Guide: import a pairing file

    "Import a pairing file": "페어링 파일 가져오기",
    "iOS %@ is the first version an iPhone can pair with itself on. On this one the pairing file has to be made on a computer.":
        "iOS %@은(는) iPhone이 스스로와 페어링할 수 있는 첫 번째 버전입니다. 이 버전에서는 페어링 파일을 컴퓨터에서 만들어야 합니다.",
    "On a Mac, Windows PC or Linux box, plug this iPhone in, trust the computer, and run jitterbugpair (or “pymobiledevice3 lockdown pair”).":
        "Mac, Windows PC 또는 Linux에서 이 iPhone을 연결하고 컴퓨터를 신뢰한 뒤 jitterbugpair(또는 “pymobiledevice3 lockdown pair”)를 실행하세요.",
    "Send the file it writes — a .mobiledevicepairing or .plist — to this iPhone, by AirDrop, iCloud Drive or a cable.":
        "생성된 파일(.mobiledevicepairing 또는 .plist)을 AirDrop, iCloud Drive 또는 케이블로 이 iPhone에 보내세요.",
    "Come back here, tap “Import pairing file”, and pick it. Everything after that works as it does on iOS %@.":
        "여기로 돌아와 “페어링 파일 가져오기”를 탭하고 그 파일을 선택하세요. 이후는 iOS %@에서와 똑같이 작동합니다.",
    "Get jitterbugpair": "jitterbugpair 받기",
    "Get idevice_pair": "idevice_pair 받기",
    "Make a remote pairing file": "원격 페어링 파일 만들기",
    "Come back here, tap “Replace” on the Pairing file card, and pick it.":
        "여기로 돌아와 페어링 파일 카드에서 “교체”를 탭하고 해당 파일을 선택하세요.",
    "On a Mac, Windows PC or Linux box, open idevice_pair, plug this iPhone in, and tap Trust if it asks. Pick it, choose “Remote pairing”, click “Create”, and keep this iPhone unlocked until it's done.":
        "Mac, Windows PC 또는 Linux 컴퓨터에서 idevice_pair를 열고 이 iPhone을 연결한 뒤, 요청이 표시되면 신뢰를 탭하세요. 목록에서 이 iPhone을 선택하고 “Remote pairing”을 고른 다음 “Create”를 클릭하세요. 완료될 때까지 iPhone의 잠금을 해제한 상태로 두세요.",
    "Click “Save to file…” and send the file to this iPhone, by AirDrop, iCloud Drive or a cable. A pairing file exported from iLoader works too.":
        "“Save to file…”을 클릭하고, 파일을 AirDrop, iCloud Drive 또는 케이블로 이 iPhone에 보내세요. iLoader에서 내보낸 페어링 파일도 사용할 수 있습니다.",

    // MARK: - Revoke-and-retry (Apple error 7460)

    "A certificate already exists": "인증서가 이미 있습니다",
    "Apple won't issue a second signing certificate for this Apple ID. Revoking the one it already has lets the install continue — but it can't be undone.":
        "Apple은 이 Apple ID에 서명 인증서를 2개 발급하지 않습니다. 이미 있는 인증서를 폐기하면 설치를 계속할 수 있지만, 이 작업은 되돌릴 수 없습니다.",
    "Loading certificates": "인증서 불러오는 중",
    "Revoke and retry": "폐기 후 재시도",
    "Which certificate should be revoked?": "어떤 인증서를 폐기하시겠습니까?",
    "Apple reports a certificate on this Apple ID, but none came back in the list. It may be a request that's still pending — wait a few minutes and tap Install again.":
        "Apple은 이 Apple ID에 인증서가 있다고 응답했지만 목록에는 나오지 않았습니다. 아직 처리 중인 요청일 수 있으니 몇 분 기다린 뒤 설치를 다시 탭하세요.",
    "Every app already signed with the certificate you pick will stop launching, on every device — including apps installed by AltStore, SideStore, or a computer. This can't be undone. The install retries straight afterwards.":
        "선택한 인증서로 서명된 모든 앱이 모든 기기에서 실행되지 않게 됩니다. AltStore, SideStore 또는 컴퓨터로 설치한 앱도 포함됩니다. 되돌릴 수 없습니다. 설치는 곧바로 다시 시도됩니다.",
    " (expired)": " (만료됨)",
    " (signed SideInstaller)": " (SideInstaller 서명에 사용됨)",
    "Revoking the certificate SideInstaller itself is signed with stops it from opening too, until it's installed again.":
        "SideInstaller 자체가 서명된 인증서를 폐기하면 다시 설치할 때까지 SideInstaller도 열리지 않습니다.",

    "Couldn't register this device": "이 기기를 등록하지 못했습니다",
    "Your Apple ID has hit its limit of registered devices. Free accounts can only register a handful of devices per year and can't remove old ones until the year resets.":
        "Apple ID가 등록 가능한 기기 수 한도에 도달했습니다. 무료 계정은 1년에 몇 대만 등록할 수 있고, 연도가 바뀌기 전에는 이전 기기를 제거할 수 없습니다.",
    "Easiest fix: put a different (or spare) Apple ID in the fields above, then tap Install again.":
        "가장 쉬운 해결 방법: 위의 입력란에 다른(또는 여분의) Apple ID를 입력한 뒤 설치를 다시 탭하세요.",
    "SideInstaller couldn't add this iPhone to your Apple ID's developer team automatically. Tapping Install again often works — Apple's developer service is sometimes briefly unavailable.":
        "SideInstaller가 이 iPhone을 Apple ID의 개발자 팀에 자동으로 추가하지 못했습니다. 설치를 다시 탭하면 해결되는 경우가 많습니다. Apple의 개발자 서비스가 잠시 응답하지 않을 때가 있습니다.",
    "If it keeps failing, add the device by hand. Its UDID is:":
        "계속 실패하면 기기를 직접 추가하세요. 이 기기의 UDID는 다음과 같습니다:",
    "Paste that into the “Register a Device” form in the Apple Developer portal (this requires a paid Apple Developer account), then tap Install again.":
        "Apple Developer 포털의 “Register a Device” 양식에 이 UDID를 붙여넣은 뒤(유료 Apple Developer 계정이 필요합니다) 설치를 다시 탭하세요.",
    "Open device list": "기기 목록 열기",

    "Last step: trust %@": "마지막 단계: %@ 신뢰하기",
    "Open Settings › General › VPN & Device Management.":
        "설정 › 일반 › VPN 및 기기 관리를 여세요.",
    "Tap your Apple ID under “Developer App”, then tap Trust.":
        "“개발자 앱” 아래의 Apple ID를 탭한 뒤 신뢰를 탭하세요.",
    "Open %@ from your Home Screen — you're done.":
        "홈 화면에서 %@ 앱을 여세요. 모두 끝났습니다.",

    "Import the certificate into LiveContainer": "LiveContainer로 인증서 가져오기",
    "Open LiveContainer from your Home Screen.": "홈 화면에서 LiveContainer를 여세요.",
    "Tap the Settings tab.": "설정 탭으로 이동하세요.",
    "Tap “Import Certificate From SideStore”.":
        "“Import Certificate From SideStore”를 탭하세요.",
    "Wrong device IP": "기기 IP가 올바르지 않습니다",
    "If you changed LocalDevVPN's addresses, copy its Device IP here — including the /32, if it shows one.":
        "LocalDevVPN의 주소를 변경했다면 그 기기 IP를 여기에 복사하세요. /32가 표시된다면 그것도 포함하세요.",

    // MARK: - Side by Side tool

    // The tool's name is left in English everywhere, as SideStore's is.
    "Side by Side": "Side by Side",
    "Set up someone else's iPhone": "다른 사람의 iPhone 설정해 주기",
    "Same Wi-Fi network": "같은 Wi-Fi 네트워크",
    "The iPhone that paired was this one. Pair from their iPhone's Settings instead. To install on this iPhone, use the Install tab.":
        "페어링된 기기는 이 iPhone이었습니다. 대신 상대방 iPhone의 설정에서 페어링하세요. 이 iPhone에 설치하려면 설치 탭을 사용하세요.",
    "Wi-Fi is off. Both iPhones have to be on the same Wi-Fi network for this to work.":
        "Wi-Fi가 꺼져 있습니다. 이 기능을 쓰려면 두 iPhone이 같은 Wi-Fi 네트워크에 있어야 합니다.",
    "Pair with their iPhone": "상대방 iPhone과 페어링",
    "No pair record for their iPhone.": "상대방 iPhone의 페어 레코드가 없습니다.",
    "The link to their iPhone dropped. Start again.": "상대방 iPhone과의 연결이 끊어졌습니다. 처음부터 다시 시작하세요.",
    "Apple ID to sign with": "서명에 사용할 Apple ID",
    "Enter the Apple ID to sign with, and its password.": "서명에 사용할 Apple ID와 암호를 입력하세요.",
    "Clear their details": "상대방 정보 지우기",
    "This iPhone is still paired with theirs. Clearing forgets it.":
        "이 iPhone은 아직 상대방 iPhone과 페어링되어 있습니다. 지우면 해당 정보가 삭제됩니다.",
    "Couldn't download the latest SideInstaller release: %@": "최신 SideInstaller 릴리즈를 다운로드하지 못했습니다: %@",
    "The release download wasn't an IPA. GitHub may be returning an error page, so try again in a minute.":
        "다운로드한 릴리즈가 IPA가 아닙니다. GitHub이 오류 페이지를 돌려줬을 수 있으니 잠시 후 다시 시도하세요.",
    "No SideInstaller IPA downloaded.": "다운로드한 SideInstaller IPA가 없습니다.",
    "Start the install": "설치 시작",
    "Install on their iPhone": "상대방 iPhone에 설치",
    "%d%% downloaded": "%d%% 다운로드됨",
    "%d%% uploaded": "%d%% 업로드됨",
    "Apple wouldn't register their iPhone with this Apple ID's developer team, so it won't issue a provisioning profile. %@":
        "Apple이 상대방 iPhone을 이 Apple ID의 개발자 팀에 등록해 주지 않아서 프로비저닝 프로파일을 발급하지 않습니다. %@",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). One has to be revoked first. Use the Certificates tool if this is the Apple ID saved in Settings › Account, or developer.apple.com signed in as it otherwise.":
        "이 Apple ID로는 서명 인증서를 발급받을 수 없습니다. Apple이 이미 인증서가 있다고 응답했습니다(오류 7460). 먼저 인증서 하나를 폐기해야 합니다. 설정 › 계정에 저장된 Apple ID라면 인증서 도구에서, 그렇지 않다면 해당 Apple ID로 developer.apple.com에 로그인해 폐기하세요.",
    "Waiting for them to pair in Settings…":
        "상대방이 설정에서 페어링하기를 기다리는 중…",
    "Waiting for them to enter the code…":
        "상대방이 코드를 입력하기를 기다리는 중…",
    "Pair their iPhone in Settings":
        "설정에서 상대방 iPhone 페어링",
    "Their iPhone won't ask by itself. Pairing starts from its Settings.":
        "상대방 iPhone은 스스로 요청하지 않습니다. 페어링은 그 iPhone의 설정에서 시작됩니다.",
    "On their iPhone, open Settings › Privacy & Security › Developer Mode.":
        "상대방 iPhone에서 설정 › 개인정보 보호 및 보안 › 개발자 모드를 여세요.",
    "Tap “Pair with %@”.":
        "“%@ 페어링”을 탭하세요.",
    "Enter their iPhone’s passcode if it asks for it.":
        "암호를 요청하면 상대방이 직접 입력하게 하세요.",
    "Type the code that appears here into the prompt on their iPhone.":
        "여기에 나타나는 코드를 상대방 iPhone의 입력창에 입력하세요.",
    "Type this into the prompt on their iPhone.":
        "이 코드를 상대방 iPhone의 입력창에 입력하세요.",
    "SideInstaller is already waiting for an iPhone to pair with it, from the Install tab, the Pairing page, or an earlier attempt here. Finish that pairing, or close and reopen SideInstaller, then try again.":
        "SideInstaller가 이미 페어링할 iPhone을 기다리고 있습니다. 설치 탭, 페어링 화면 또는 이전 시도에서 시작된 것입니다. 그 페어링을 마치거나 SideInstaller를 닫았다가 다시 연 뒤 시도하세요.",
    "Pairing with their iPhone didn't finish: %@":
        "상대방 iPhone과의 페어링이 끝나지 않았습니다: %@",
    "Their iPhone at %@ refused the connection. It only accepts one while Developer Mode is on, and iOS asks to confirm Developer Mode again after every restart: on their iPhone, turn it on under Settings › Privacy & Security › Developer Mode, then try again.":
        "%@에 있는 상대방 iPhone이 연결을 거부했습니다. 개발자 모드가 켜져 있을 때만 연결을 받으며, iOS는 재시동할 때마다 개발자 모드를 다시 확인하라고 요청합니다. 상대방 iPhone에서 설정 › 개인정보 보호 및 보안 › 개발자 모드를 켠 뒤 다시 시도하세요.",
    "Couldn't reach their iPhone at %@. Check that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "%@에 있는 상대방 iPhone에 연결할 수 없습니다. 두 iPhone이 같은 Wi-Fi 네트워크에 있는지, 이 iPhone의 설정에서 SideInstaller의 로컬 네트워크가 켜져 있는지 확인하세요. 게스트 네트워크나 공용 네트워크는 기기끼리 연결되지 않는 경우가 많습니다.",
    "The link to their iPhone didn't come up: %@":
        "상대방 iPhone과의 연결이 만들어지지 않았습니다: %@",
    "On their iPhone: Settings › General › VPN & Device Management.":
        "상대방 iPhone에서: 설정 › 일반 › VPN 및 기기 관리.",
    "Tap the Apple ID under “Developer App”, then tap Trust.":
        "“개발자 앱” 아래의 Apple ID를 탭한 뒤 신뢰를 탭하세요.",

    // MARK: - About

    "About": "정보",
    "Version %@ (%@)": "버전 %@ (%@)",
    "SideInstaller installs SideStore and LiveContainer straight onto your iPhone, with no PC involved.":
        "SideInstaller는 PC 없이 SideStore와 LiveContainer를 iPhone에 바로 설치해 줍니다.",

    "Links": "링크",
    "Source code": "소스 코드",
    "Support the project": "프로젝트 후원",
    "Crypto": "암호화폐",
    "Donation wallets for Bitcoin, Ethereum and Solana.":
        "Bitcoin, Ethereum, Solana 기부 지갑입니다.",
    "Crypto donations": "암호화폐 기부",
    "Donations are entirely optional. They don't buy anything, unlock any feature or get you anything in return; they're just a way to say thanks if SideInstaller has helped you.":
        "기부는 전적으로 자발적입니다. 기부한다고 기능이 추가로 열리거나 보상이 주어지지는 않으며, SideInstaller가 도움이 되었다면 고마움을 전하는 방법일 뿐입니다.",
    "Coin": "코인",
    "Network: %@": "네트워크: %@",
    "QR code for the %@ address": "%@ 주소의 QR 코드",
    "Copied": "복사됨",
    "Send each coin only on the network shown. Crypto sent on another network can't be recovered.":
        "각 코인은 표시된 네트워크로만 보내세요. 다른 네트워크로 보낸 암호화폐는 복구할 수 없습니다.",

    "Developers": "개발자",
    "Special thanks": "특별한 감사",
    "For idevice, the library SideInstaller talks to your iPhone through. None of this exists without it.":
        "SideInstaller가 iPhone과 통신하는 데 쓰는 라이브러리 idevice에 감사드립니다. 이게 없었다면 이 앱도 없었을 것입니다.",
    "For the support, and for spotting the bugs that got fixed because of it.":
        "응원해 주시고, 버그를 찾아내 고칠 수 있게 도와주셔서 감사합니다.",
    "For the Japanese translation.": "일본어 번역에 감사드립니다.",
    "For the Korean translation.": "한국어 번역에 감사드립니다.",
    "For the Turkish translation.": "터키어 번역에 감사드립니다.",

    "Built with": "사용된 오픈 소스",
    "The open source work this app is built on:": "이 앱의 기반이 된 오픈 소스 작업물입니다:",
    "Pairing, the tunnel and the install itself. By jkcoxson, MIT.":
        "페어링, 터널, 설치 자체를 담당합니다. jkcoxson 개발, MIT 라이선스.",
    "Apple ID sign in, certificates and signing on the device. By nab138, MIT.":
        "Apple ID 로그인, 인증서, 기기에서의 서명을 담당합니다. nab138 개발, MIT 라이선스.",
    "The code signer isideload uses for each app. By Dadoum, LGPL-2.1.":
        "isideload가 각 앱에 사용하는 코드 서명 도구입니다. Dadoum 개발, LGPL-2.1 라이선스.",
    "The sideloading app this installs for you.":
        "SideInstaller가 대신 설치해 주는 사이드로딩 앱입니다.",
    "Runs sideloaded apps without spending an app slot on each one.":
        "앱마다 앱 슬롯을 쓰지 않고 사이드로드한 앱을 실행합니다.",
    "The developer disk image location spoofing mounts. Mirrored by doronz88.":
        "위치 변경 도구가 마운트하는 개발자 디스크 이미지입니다. doronz88이 미러링했습니다.",

    "Where to get it": "받을 수 있는 곳",
    "Only the builds on the official install page and repository are mine. Anyone can fork the source, add a credential stealer and ship it under the same name and icon — so don't trust your Apple ID to a copy from anywhere else.":
        "공식 설치 페이지와 저장소의 빌드만 제가 만든 것입니다. 누구나 소스를 포크해 자격 증명 탈취 코드를 넣고 같은 이름과 아이콘으로 배포할 수 있으니, 다른 곳의 사본에는 Apple ID를 맡기지 마세요.",
    "Install page": "설치 페이지",
    "Terms": "약관",

    // MARK: - Madeira

    "%@ needs iOS %@ or later. This iPhone runs iOS %@.":
        "%@ 앱은 iOS %@ 이상이 필요합니다. 이 iPhone의 iOS 버전은 %@입니다.",
    "%@ needs iOS %@ or later. Their iPhone runs iOS %@.":
        "%@ 앱은 iOS %@ 이상이 필요합니다. 상대방 iPhone의 iOS 버전은 %@입니다.",
    "Open Madeira from your Home Screen.": "홈 화면에서 Madeira를 여세요.",
    "In its setup, under “Set up JIT”, pick “In-app with pairing file”: SideInstaller already put the file there, so tap “Continue”.":
        "설정 화면의 “Set up JIT”에서 “In-app with pairing file”을 선택하세요. SideInstaller가 이미 파일을 넣어 두었으니 “Continue”를 탭하면 됩니다.",
    "In its setup, under “Set up JIT”, pick how this iPhone gets JIT.":
        "설정 화면의 “Set up JIT”에서 이 iPhone이 JIT를 얻는 방법을 선택하세요.",
    "Its signing lasts 7 days. Before they run out, refresh it here under Tools › Sideloaded apps.":
        "서명은 7일 동안 유지됩니다. 만료되기 전에 도구 › 사이드로드한 앱에서 갱신하세요.",
    "This pairing file has no RPPairing record, the only kind %@ reads.":
        "이 페어링 파일에는 %@이(가) 읽는 유일한 형식인 RPPairing 레코드가 없습니다.",
    "Runs Windows PC games on your iPhone. By Will Faust, GPL-3.0.":
        "Windows PC 게임을 iPhone에서 실행합니다. Will Faust 개발, GPL-3.0 라이선스.",

    // MARK: - App ID cost

    "App IDs for this app": "이 앱의 App ID",
    "Cost": "소모",
    "Left now": "현재 남음",
    "Left after": "설치 후 남음",
    "New App IDs": "새 App ID",
    "This Apple ID doesn't have enough App IDs left: this app needs %d, and %d are left. Each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "이 Apple ID에 남은 App ID가 부족합니다. 이 앱에는 %d개가 필요한데 %d개가 남아 있습니다. 각 App ID는 7일 동안 개수에 포함되므로, 일부가 만료될 때까지 기다리거나 다른 Apple ID로 로그인하세요.",
    "The next one frees up on %@.": "다음 App ID는 %@에 사용 가능해집니다.",
    "Your Apple ID already has every App ID this app needs, so installing it uses none.":
        "이 Apple ID에는 이 앱에 필요한 App ID가 모두 이미 있으므로, 설치해도 추가로 소모되지 않습니다.",
    "Signing registers one App ID for the app, and its extensions share it. It counts for 7 days.":
        "서명하면 앱에 App ID가 하나 등록되며 앱의 확장 기능이 이를 함께 사용합니다. 이 App ID는 7일 동안 개수에 포함됩니다.",
    "This Apple ID can register %d a week.": "이 Apple ID는 일주일에 %d개를 등록할 수 있습니다.",

    // MARK: - Links (sideinstaller://install, sideinstaller://pairingFile)

    "Install from a link?": "링크에서 설치하시겠습니까?",
    "Download and install": "다운로드 및 설치",
    "SideInstaller will download this .ipa, then sign it with your Apple ID and install it. Only go ahead if you trust where the link came from.":
        "SideInstaller가 이 .ipa를 다운로드한 뒤 Apple ID로 서명하여 설치합니다. 링크의 출처를 신뢰하는 경우에만 진행하세요.",
    "It replaces %@, the custom .ipa you have now.": "현재 사용 중인 사용자 지정 .ipa인 %@ 파일을 대체합니다.",
    "Use SideStore's pairing file?": "SideStore의 페어링 파일을 사용하시겠습니까?",
    "Import this pairing file?": "이 페어링 파일을 가져오시겠습니까?",
    "Import": "가져오기",
    "SideStore sent back the pairing file it has. SideInstaller will connect to this iPhone with it.":
        "SideStore가 보유한 페어링 파일을 돌려보냈습니다. SideInstaller가 이 파일로 이 iPhone에 연결합니다.",
    "A link sent SideInstaller a pairing file. Only import it if you asked for one: SideInstaller will connect to this iPhone with it.":
        "링크를 통해 SideInstaller에 페어링 파일이 전달되었습니다. 직접 요청한 경우에만 가져오세요. SideInstaller가 이 파일로 이 iPhone에 연결합니다.",
    "It replaces %@.": "%@ 파일을 대체합니다.",
    "It replaces the pairing file in use now.": "현재 사용 중인 페어링 파일을 대체합니다.",
    "Get it from SideStore": "SideStore에서 가져오기",
    "SideStore opens and sends back the pairing file it has.": "SideStore가 열리고 보유한 페어링 파일을 돌려보냅니다.",
    "SideStore isn't installed on this iPhone, so there's no pairing file to get from it.":
        "이 iPhone에 SideStore가 설치되어 있지 않아서 가져올 페어링 파일이 없습니다.",
    "SideInstaller takes the pairing file LiveContainer's built-in SideStore has.":
        "SideInstaller가 LiveContainer 내장 SideStore가 보유한 페어링 파일을 가져옵니다.",
    "This is the pairing file LiveContainer's built-in SideStore has. SideInstaller will connect to this iPhone with it.":
        "LiveContainer 내장 SideStore가 보유한 페어링 파일입니다. SideInstaller가 이 파일로 이 iPhone에 연결합니다.",
    "In LiveContainer's Multitask Mode, SideInstaller can't open the built-in SideStore's files. Open SideInstaller in LiveContainer without Multitask Mode, then try again, or tap “Import pairing file” and pick the file your computer made.":
        "LiveContainer의 멀티태스킹 모드에서는 SideInstaller가 내장 SideStore의 파일을 열 수 없습니다. 멀티태스킹 모드를 쓰지 않고 LiveContainer에서 SideInstaller를 연 다음 다시 시도하거나, “페어링 파일 가져오기”를 탭하고 컴퓨터에서 만든 파일을 선택하세요.",
    "Inside LiveContainer, SideStore can't send its pairing file back to SideInstaller, and LiveContainer's built-in SideStore has none that SideInstaller can use. Tap “Import pairing file” and pick the file your computer made, or import one into SideStore first, then try again here.":
        "LiveContainer 안에서는 SideStore가 페어링 파일을 SideInstaller로 돌려보낼 수 없고, LiveContainer 내장 SideStore에도 SideInstaller가 쓸 수 있는 페어링 파일이 없습니다. “페어링 파일 가져오기”를 탭하고 컴퓨터에서 만든 파일을 선택하거나, 먼저 SideStore에 페어링 파일을 가져온 다음 여기서 다시 시도하세요.",
    "That install link has no .ipa in it. It needs ?url= followed by the https:// address the .ipa downloads from.":
        "이 설치 링크에는 .ipa가 없습니다. ?url= 뒤에 .ipa를 내려받을 https:// 주소가 있어야 합니다.",
    "That link was meant to carry a pairing file, but what it holds can't be read.":
        "이 링크는 페어링 파일을 전달하려는 것이었지만, 담긴 내용을 읽을 수 없습니다.",
    "That link carries a file, but it isn't a pairing file.": "이 링크에는 파일이 있지만 페어링 파일이 아닙니다.",

    // MARK: - Report a problem

    "Report a problem": "문제 신고",
    "Report this problem": "이 문제 신고",
    "Opens a GitHub issue with this app's details, its log and crash logs.":
        "이 앱의 정보, 로그, 충돌 로그가 담긴 GitHub 이슈를 엽니다.",
    "What happened?": "어떤 일이 있었습니까?",
    "What were you doing, and what went wrong?": "무엇을 하고 있었고, 어떤 문제가 생겼습니까?",
    "Say what you tapped, what you expected and what happened instead. English is best, but any language is fine.":
        "무엇을 탭했는지, 무엇을 기대했는지, 실제로 어떤 일이 일어났는지 적어 주세요. 영어가 가장 좋지만 어떤 언어든 괜찮습니다.",
    "Included": "포함된 정보",
    "Device": "기기",
    "App": "앱",
    "Stopped at": "중단된 단계",
    "not connected": "연결되지 않음",
    "none": "없음",
    "made on this iPhone": "이 iPhone에서 생성",
    "Runs inside LiveContainer": "LiveContainer 안에서 실행",
    "on": "켬",
    "off": "끔",
    "unknown": "알 수 없음",
    "yes": "예",
    "no": "아니요",
    "latest": "최신",
    "custom server": "사용자 지정 서버",
    "Auto, starts with %@": "자동, %@부터 시작",
    "Error": "오류",
    "Activity log": "활동 로그",
    "%d lines": "%d줄",
    "Your Apple ID, device name, serial numbers and keys are taken out of the log first.":
        "Apple ID, 기기 이름, 일련번호, 키는 로그에서 먼저 제거됩니다.",
    "Crash logs": "충돌 로그",
    "Looking for crash logs …": "충돌 로그를 찾는 중 …",
    "Look for crash logs on this iPhone": "이 iPhone에서 충돌 로그 찾기",
    "Look again": "다시 찾기",
    "No crash logs from SideStore, LiveContainer or Madeira in the last %d days.":
        "최근 %d일 동안 SideStore, LiveContainer, Madeira의 충돌 로그가 없습니다.",
    "Open a GitHub issue": "GitHub 이슈 열기",
    "Share the report": "보고서 공유",
    "Preview the report": "보고서 미리 보기",
    "Report": "보고서",
    "The issue opens filled in. When the log is too long for that, SideInstaller copies it for you to paste at the end of the issue. The whole report is also saved in %@.":
        "이슈는 내용이 채워진 채로 열립니다. 로그가 너무 길어 채울 수 없으면 SideInstaller가 로그를 복사해 두니 이슈 끝에 붙여 넣으세요. 전체 보고서는 %@에도 저장됩니다.",
    "Files › On My iPhone": "파일 › 나의 iPhone",
    "Copy the full log": "전체 로그 복사",
    "Paste the log into the issue": "로그를 이슈에 붙여 넣으세요",
    "Open GitHub": "GitHub 열기",
    "The full log is too long to fill in, so SideInstaller copied it. On GitHub, tap the end of the text, choose Paste, then submit the issue.":
        "전체 로그가 너무 길어 자동으로 채울 수 없어서 SideInstaller가 복사해 두었습니다. GitHub에서 텍스트 끝을 탭하고 붙여넣기를 선택한 뒤 이슈를 제출하세요.",
    "Describe the problem above first.": "먼저 위에 문제를 설명해 주세요.",
    "Couldn't save the report: %@": "보고서를 저장하지 못했습니다: %@",

    // MARK: - Official download check

    "Did you download SideInstaller from sideinstaller.net?":
        "sideinstaller.net에서 SideInstaller를 받으셨습니까?",
    "SideInstaller is open source, so anyone can publish a modified copy that steals the Apple ID typed into it. Only sideinstaller.net is official.":
        "SideInstaller는 오픈 소스이므로 누구나 입력한 Apple ID를 훔치도록 수정한 복사본을 배포할 수 있습니다. 공식 사이트는 sideinstaller.net뿐입니다.",
    "Yes, from sideinstaller.net":
        "예, sideinstaller.net에서 받았습니다",
    "No, or I'm not sure":
        "아니요, 또는 잘 모르겠습니다",
    "Don't sign in with this copy":
        "이 복사본으로 로그인하지 마세요",
    "Copies from anywhere other than sideinstaller.net are unofficial and may have been changed to steal your Apple ID. Delete this one and install SideInstaller from sideinstaller.net, then sign in there.":
        "sideinstaller.net이 아닌 곳에서 받은 복사본은 비공식이며 Apple ID를 훔치도록 변경되었을 수 있습니다. 이 앱을 삭제하고 sideinstaller.net에서 SideInstaller를 설치한 뒤 그곳에서 로그인하세요.",
    "Open sideinstaller.net":
        "sideinstaller.net 열기",
    "Back":
        "뒤로",
    "I understand the risks":
        "위험을 이해했습니다",
    "Use an unofficial copy?":
        "비공식 복사본을 사용하시겠습니까?",
    "If this copy was changed, it can send your Apple ID and password to someone else. Continue only if you trust where it came from.":
        "이 복사본이 변경되었다면 Apple ID와 암호를 다른 사람에게 보낼 수 있습니다. 출처를 신뢰하는 경우에만 계속하세요.",

    // MARK: - Side by Side: their address, and the pairing file SideInstaller gets

    "Couldn't reach their iPhone at %@. Check the address (Settings › Wi-Fi › ⓘ on their iPhone), that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "%@에 있는 상대방 iPhone에 연결할 수 없습니다. 주소(상대방 iPhone의 설정 › Wi-Fi › ⓘ)가 맞는지, 두 iPhone이 같은 Wi-Fi 네트워크에 있는지, 이 iPhone의 설정에서 SideInstaller의 로컬 네트워크가 켜져 있는지 확인하세요. 게스트 네트워크나 공용 네트워크는 기기끼리 연결되지 않는 경우가 많습니다.",
    "Their iPhone": "상대방 iPhone",
    "They tapped “Don't Trust” on their iPhone. Start again, and have them tap Trust.":
        "상대방이 iPhone에서 “신뢰 안 함”을 탭했습니다. 처음부터 다시 시작하고, 신뢰를 탭하도록 해 주세요.",
    "Pairs from its Settings": "설정에서 페어링",
    "Waiting for them to tap Trust…": "상대방이 신뢰를 탭하기를 기다리는 중…",
    "Tap Trust on their iPhone": "상대방 iPhone에서 신뢰를 탭하세요",
    "On their iPhone: Settings › Wi-Fi › ⓘ next to the network, then “IP Address”.":
        "상대방 iPhone에서: 설정 › Wi-Fi › 네트워크 옆 ⓘ를 탭한 뒤 “IP 주소”를 확인하세요.",
    "Unlock their iPhone, then tap Trust in the prompt that comes up.":
        "상대방 iPhone의 잠금을 해제한 뒤 나타나는 메시지에서 신뢰를 탭하세요.",
    "This iPhone is %@, so theirs will look similar.": "이 iPhone의 주소는 %@입니다. 상대방 주소도 이와 비슷한 형태입니다.",
    "“%@” isn't an IPv4 address. It should look like 192.168.1.42.":
        "“%@” 값은 IPv4 주소가 아닙니다. 192.168.1.42 같은 형태여야 합니다.",
    "Do you have the device's IP?": "기기의 IP 주소를 알고 있나요?",
    "Optional": "선택 사항",
    "SideInstaller asks their iPhone to pair directly. Needed below iOS 27.":
        "SideInstaller가 상대방 iPhone에 직접 페어링을 요청합니다. iOS 27 미만에서는 필요합니다.",
    "Their iPhone pairs from its own Settings, which needs iOS 27.":
        "상대방 iPhone이 자체 설정에서 페어링하며, iOS 27이 필요합니다.",
    "IP address": "IP 주소",
    "Their iPhone runs iOS %@. From iOS 26.4 on, SideInstaller can't use the pairing their iPhone gives over Wi-Fi, so it needs a pairing file made on a computer.":
        "상대방 iPhone은 iOS %@입니다. iOS 26.4부터는 상대방 iPhone이 Wi-Fi로 주는 페어링을 SideInstaller에서 쓸 수 없으므로, 컴퓨터로 만든 페어링 파일이 필요합니다.",
    "Open SideInstaller. Its pairing file is already in place.": "SideInstaller를 여세요. 페어링 파일은 이미 들어 있습니다.",
    "Open SideInstaller and import a pairing file made on a computer.":
        "SideInstaller를 열고 컴퓨터로 만든 페어링 파일을 가져오세요.",
    "%@ is an address this iPhone already holds. Side by Side installs onto someone else's iPhone, so use theirs. To install on this one, use the Install tab.":
        "%@ 주소는 이 iPhone이 이미 가지고 있는 주소입니다. Side by Side는 다른 사람의 iPhone에 설치하는 기능이니 상대방 주소를 입력하세요. 이 iPhone에 설치하려면 설치 탭을 사용하세요.",
    "Their iPhone runs iOS %@. From iOS 26.4 on, %@ can't use the pairing their iPhone gives over Wi-Fi. iOS 27 pairs from its own Settings instead, which works: update their iPhone, then try again and answer No when asked for its IP.":
        "상대방 iPhone은 iOS %@입니다. iOS 26.4부터는 상대방 iPhone이 Wi-Fi로 주는 페어링을 %@에서 쓸 수 없습니다. iOS 27은 대신 자체 설정에서 페어링하며, 이 방법은 작동합니다. 상대방 iPhone을 업데이트한 뒤 다시 시도하고, IP를 물으면 아니요를 선택하세요.",

    // MARK: - AltStore

    "couldn't reach %@: %@":
        "%@에 연결할 수 없습니다: %@",
    "%@ answered HTTP %d":
        "%@ 서버가 HTTP %d로 응답했습니다",
    "%@'s list of apps couldn't be read (%@). Something on this network may have replaced it.":
        "%@의 앱 목록을 읽을 수 없습니다(%@). 이 네트워크의 무언가가 목록을 바꿨을 수 있습니다.",
    "the %@ that arrived isn't the file %@ lists, so it isn't installed. Try again later.":
        "받은 %@ 파일이 %@ 목록의 파일과 달라 설치하지 않습니다. 나중에 다시 시도하세요.",
    "%@ lists no version of %@ that runs on iOS %@.":
        "%@에는 %@의 iOS %@ 지원 버전이 없습니다.",
    "Open AltStore from your Home Screen and sign in with your Apple ID.":
        "홈 화면에서 AltStore를 열고 Apple ID로 로그인하세요.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings. Its pairing file is already in place, so the setup skips pairing.":
        "컴퓨터 없이 앱을 설치하고 갱신하려면 AltStore 설정에서 “Set up Remote AltServer”를 탭하세요. 페어링 파일이 이미 들어 있어 설정 과정에서 페어링을 건너뜁니다.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings and follow its steps.":
        "컴퓨터 없이 앱을 설치하고 갱신하려면 AltStore 설정에서 “Set up Remote AltServer”를 탭하고 안내를 따르세요.",
    "Open AltStore and sign in with the same Apple ID.":
        "AltStore를 열고 같은 Apple ID로 로그인하세요.",

    // MARK: - Developer team

    "Free · %@": "무료 · %@",
    "Paid · %@": "유료 · %@",
    "This Apple Account is on %d developer teams. Pick the one that signs.":
        "이 Apple 계정은 %d개의 개발자 팀에 속해 있습니다. 서명할 팀을 고르세요.",
    "Which Team?": "어느 팀?",
    "Signed this copy of SideInstaller": "이 SideInstaller를 서명한 팀",
    "A free team's apps last 7 days; a paid team's last a year.":
        "무료 팀이 서명한 앱은 7일, 유료 팀이 서명한 앱은 1년 동안 쓸 수 있습니다.",
    "An app installed with another team isn't replaced: signing it with this one installs a second copy.":
        "다른 팀으로 설치한 앱은 대체되지 않습니다. 이 팀으로 서명하면 사본이 하나 더 설치됩니다.",
    "SideInstaller remembers the pick for this Apple ID. To pick again, open Settings › Account, swipe the Apple ID left and tap Team.":
        "SideInstaller가 이 Apple ID에서 고른 팀을 기억합니다. 다시 고르려면 설정 › 계정에서 해당 Apple ID를 왼쪽으로 밀고 팀을 탭하세요.",
    "No developer team was picked, so the sign-in stopped.": "개발자 팀을 고르지 않아 로그인을 중단했습니다.",
    "Your Apple Account is on more than one developer team. Open SideInstaller and pick the one that signs.":
        "Apple 계정이 여러 개발자 팀에 속해 있습니다. SideInstaller를 열고 서명할 팀을 고르세요.",
    "Pick the team again?": "팀을 다시 고를까요?",
    "Pick Again": "다시 고르기",
    "The next sign-in with “%@” asks which developer team signs.": "다음에 “%@”(으)로 로그인할 때 서명할 개발자 팀을 묻습니다.",
    // Shortcuts actions (ShortcutsSupport.swift and the *Shortcuts.swift files).
    "%@ can't be refreshed: SideInstaller has no IPA to sign it again from. Refresh it in whatever installed it, or import its .ipa into SideInstaller first.":
        "%@을(를) 갱신할 수 없습니다. SideInstaller에 다시 서명할 IPA가 없습니다. 설치한 도구에서 갱신하거나, 먼저 해당 .ipa를 SideInstaller로 가져오세요.",
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Install it again from the Install tab, with that IPA or a newer one. It keeps its data.":
        "%@ 앱은 이번에 다시 서명해야 하는데, SideInstaller에 설치할 때 쓴 IPA가 없습니다. 설치 탭에서 그 IPA나 더 새로운 IPA로 다시 설치하세요. 데이터는 그대로 유지됩니다.",
    "%@ is installed.":
        "%@ 앱이 설치되었습니다.",
    "Apple is asking you to finish signing in. Continue in SideInstaller to answer it.":
        "Apple이 로그인을 마치도록 요청하고 있습니다. SideInstaller에서 계속하여 응답하세요.",
    "LocalDevVPN is connected.":
        "LocalDevVPN이 연결되어 있습니다.",
    "LocalDevVPN isn't connected. Continue in SideInstaller to connect it.":
        "LocalDevVPN이 연결되어 있지 않습니다. 연결하려면 SideInstaller에서 계속하세요.",
    "No route is playing.":
        "재생 중인 경로가 없습니다.",
    "Open SideInstaller and accept its terms first.":
        "먼저 SideInstaller를 열고 약관에 동의하세요.",
    "Hand over SideInstaller's pairing file? Whoever holds it can install apps on this iPhone, read their data and debug them. Only continue if you trust where it's going.":
        "SideInstaller의 페어링 파일을 넘겨줄까요? 이 파일을 가진 사람은 이 iPhone에 앱을 설치하고, 앱 데이터를 읽고, 디버깅할 수 있습니다. 파일이 가는 곳을 신뢰할 때만 계속하세요.",
    "Pick where the route starts, or set a location first.":
        "경로의 출발 지점을 고르거나, 먼저 위치를 설정하세요.",
    "Route started: %@, about %@.":
        "경로를 시작했습니다: %@, 약 %@.",
    "That place has no coordinates. Pick it on the map, or type its address.":
        "그 장소에는 좌표가 없습니다. 지도에서 고르거나 주소를 입력하세요.",
    "The install didn't start. Open SideInstaller to see why.":
        "설치가 시작되지 않았습니다. SideInstaller를 열어 이유를 확인하세요.",

    // MARK: - Sources

    "Suggested":
        "추천",

    "Paste the link of a SideStore or AltStore source, or of a .json source file. Its apps, their updates and release notes show here.":
        "SideStore 또는 AltStore 소스, 또는 .json 소스 파일의 링크를 붙여 넣으세요. 앱, 업데이트, 릴리스 노트가 여기에 표시됩니다.",

    "Sources":
        "소스",
    "Add a source":
        "소스 추가",
    "Add":
        "추가",
    "Apps":
        "앱",
    "Updates":
        "업데이트",
    "Update":
        "업데이트",
    "Your sources":
        "내 소스",
    "All sources":
        "모든 소스",
    "Check for updates":
        "업데이트 확인",
    "Copy link":
        "링크 복사",
    "Source options":
        "소스 옵션",
    "Loading…":
        "불러오는 중…",
    "What's new":
        "새로운 기능",
    "Version history":
        "버전 기록",
    "This version has no release notes.":
        "이 버전에는 릴리스 노트가 없습니다.",
    "%d update":
        "업데이트 %d개",
    "%d updates":
        "업데이트 %d개",
    "%d source":
        "소스 %d개",
    "%d sources":
        "소스 %d개",
    "Update to %@":
        "%@(으)로 업데이트",
    "Install %@ %@?":
        "%@ %@을(를) 설치하시겠습니까?",
    "Version %@ · from %@":
        "버전 %@ · 출처: %@",
    "%@ installed · %@ available":
        "%@ 설치됨 · %@ 사용 가능",
    "%@ installed · up to date":
        "%@ 설치됨 · 최신 버전",
    "That source is already added.":
        "이미 추가된 소스입니다.",
    "The source answered with HTTP %d.":
        "소스가 HTTP %d(으)로 응답했습니다.",
    "Couldn't reach the source: %@":
        "소스에 연결할 수 없습니다: %@",
    "That isn't a source link. Paste the whole https:// address of the source.":
        "소스 링크가 아닙니다. 소스의 https:// 주소 전체를 붙여 넣으세요.",
    "That link didn't return a source. It has to be the source's JSON file itself.":
        "그 링크는 소스를 반환하지 않았습니다. 소스의 JSON 파일 자체여야 합니다.",
    "Downloads the IPA from the source, then signs it with your Apple ID and installs it, as a custom .ipa would be.":
        "소스에서 IPA를 다운로드한 다음 사용자의 Apple ID로 서명하고 설치합니다. 사용자 지정 .ipa와 같습니다.",
    "This version is older than the newest one. It's installed over the copy on this iPhone, which may not open data a newer version saved.":
        "이 버전은 최신 버전보다 오래되었습니다. 이 iPhone의 앱 위에 설치되며, 최신 버전이 저장한 데이터를 열지 못할 수 있습니다.",
    "This version is older than the one on this iPhone (%@). Installed over it, it may not open data the newer version saved.":
        "이 버전은 이 iPhone에 있는 버전(%@)보다 오래되었습니다. 그 위에 설치하면 최신 버전이 저장한 데이터를 열지 못할 수 있습니다.",

    // MARK: - JIT

    "%@ has the JIT memory it asked for, so SideInstaller let go of it. JIT stays on until it quits.":
        "요청한 JIT 메모리를 %@에 준비했으므로 SideInstaller가 분리되었습니다. 앱을 종료할 때까지 JIT가 켜져 있습니다.",
    "%@ of JIT memory prepared": "JIT 메모리 %@ 준비됨",
    "%d app can use JIT": "JIT를 쓸 수 있는 앱 %d개",
    "%d apps can use JIT": "JIT를 쓸 수 있는 앱 %d개",
    "Search by name or bundle ID": "이름 또는 번들 ID로 검색",
    "Attach and detach": "연결 후 분리",
    "Attaching the debugger": "디버거 연결 중",
    "Auto: %@": "자동: %@",
    "Connecting to this iPhone's debugger": "이 iPhone의 디버거에 연결 중",
    "Couldn't open %@ under the debugger: %@": "디버거로 %@ 앱을 열 수 없습니다: %@",
    "Couldn't reach the debugger on this iPhone: %@": "이 iPhone의 디버거에 연결할 수 없습니다: %@",
    "Enable JIT": "JIT 켜기",
    "JIT is on for %@ until it quits.": "%@ 앱은 종료할 때까지 JIT가 켜져 있습니다.",
    "JIT is on. SideInstaller stays attached while %@ runs: keep SideInstaller in the background, since closing it ends JIT.":
        "JIT가 켜졌습니다. %@ 앱이 실행되는 동안 SideInstaller가 연결된 상태를 유지합니다. SideInstaller를 닫으면 JIT가 끝나므로 백그라운드에 두세요.",
    "JIT needs Developer Mode. Turn it on under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "JIT에는 개발자 모드가 필요합니다. 설정 › 개인정보 보호 및 보안 › 개발자 모드에서 켜고, 재시동 후 확인하세요.",
    "JIT on for %@": "%@ 앱 JIT 켜짐",
    "Legacy": "레거시",
    "No app on this iPhone is signed for development, which a debugger needs. Install the app with SideStore or SideInstaller, which sign apps that way, then load the apps again.":
        "이 iPhone에는 개발용으로 서명된 앱이 없습니다. 디버거에는 이런 서명이 필요합니다. 그렇게 서명하는 SideStore나 SideInstaller로 앱을 설치한 뒤 앱을 다시 불러오세요.",
    "No apps can use JIT": "JIT를 쓸 수 있는 앱이 없습니다",
    "Opening %@": "%@ 앱 여는 중",
    "Quit %@": "%@ 앱 종료",
    "The debugger couldn't attach to %@ (%@). Install it again with SideStore or SideInstaller, which sign apps so a debugger can attach.":
        "디버거가 %@ 앱에 연결하지 못했습니다(%@). 디버거가 연결할 수 있게 서명하는 SideStore나 SideInstaller로 다시 설치하세요.",
    "The debugger lost %@ (%@). Open it with JIT again.": "디버거가 %@ 앱과의 연결을 잃었습니다(%@). JIT로 다시 여세요.",
    "Universal": "유니버설",

    // MARK: - Mobile Data Mode (beta)

    "Next, SideInstaller signs in to Apple, downloads the app and has Apple sign it, which needs the internet.":
        "다음으로 SideInstaller가 Apple에 로그인하고, 앱을 다운로드하고, Apple에서 서명을 받습니다. 여기에는 인터넷이 필요합니다.",
    "Next, SideInstaller signs in to Apple, which needs the internet.":
        "다음으로 SideInstaller가 Apple에 로그인합니다. 여기에는 인터넷이 필요합니다.",
    "Next, Apple signs the app, which needs the internet.":
        "다음으로 Apple이 앱에 서명합니다. 여기에는 인터넷이 필요합니다.",
    "Next, SideInstaller downloads the developer disk image, which needs the internet.":
        "다음으로 SideInstaller가 개발자 디스크 이미지를 다운로드합니다. 여기에는 인터넷이 필요합니다.",
    "Next, Apple signs the developer disk image for this iPhone, which needs the internet.":
        "다음으로 Apple이 이 iPhone용 개발자 디스크 이미지에 서명합니다. 여기에는 인터넷이 필요합니다.",
    "Try Mobile Data Mode?":
        "모바일 데이터 모드를 사용해 볼까요?",
    "Mobile Data Mode works around that with Airplane Mode: you turn it on while SideInstaller connects, and off again when SideInstaller needs the internet. SideInstaller tells you when.":
        "모바일 데이터 모드는 에어플레인 모드로 이를 우회합니다. SideInstaller가 연결하는 동안 에어플레인 모드를 켜고, SideInstaller에 인터넷이 필요할 때 다시 끕니다. 언제 해야 하는지는 SideInstaller가 알려 줍니다.",
    "Wi-Fi is the stable way, and the safer one. To use it, turn on Wi-Fi and try again.":
        "Wi-Fi가 안정적인 방법이며 더 안전합니다. Wi-Fi를 사용하려면 Wi-Fi를 켜고 다시 시도하세요.",
    "Try Mobile Data Mode":
        "모바일 데이터 모드 사용해 보기",
    "Use Wi-Fi Instead":
        "Wi-Fi 사용",
    "Turn on Airplane Mode":
        "에어플레인 모드 켜기",
    "The connection SideInstaller kept has closed, so it needs a new one.":
        "SideInstaller가 유지하던 연결이 닫혀서 새 연결이 필요합니다.",
    "Open Control Center: swipe down from the top-right corner of the screen.":
        "제어 센터를 엽니다: 화면 오른쪽 상단 모서리에서 아래로 쓸어내립니다.",
    "Come back to SideInstaller. It carries on by itself.":
        "SideInstaller로 돌아옵니다. 나머지는 알아서 진행됩니다.",
    "Then pair this iPhone with SideInstaller in Settings, as usual.":
        "그런 다음 평소처럼 설정에서 이 iPhone을 SideInstaller와 페어링합니다.",
    "Connecting in Airplane Mode":
        "에어플레인 모드에서 연결 중",
    "Keep Airplane Mode on until SideInstaller asks you to turn it off.":
        "SideInstaller가 끄라고 할 때까지 에어플레인 모드를 켠 채로 두세요.",
    "Turn off Airplane Mode":
        "에어플레인 모드 끄기",
    "SideInstaller is connected, and keeps its connection once mobile data is back.":
        "SideInstaller가 연결되었으며, 모바일 데이터가 돌아와도 연결을 유지합니다.",
    "Open Control Center again.":
        "제어 센터를 다시 엽니다.",
    "Tap Airplane Mode to turn it off.":
        "에어플레인 모드를 탭하여 끕니다.",
    "Come back to SideInstaller. It carries on once mobile data is back.":
        "SideInstaller로 돌아옵니다. 모바일 데이터가 돌아오면 계속 진행됩니다.",
    "You can turn off Airplane Mode":
        "에어플레인 모드를 꺼도 됩니다",
    "SideInstaller is done with Airplane Mode for now, and keeps its connection for what you do next. Turn Airplane Mode off whenever you like.":
        "SideInstaller는 지금은 에어플레인 모드가 더 필요하지 않으며, 다음 작업을 위해 연결을 유지합니다. 원할 때 에어플레인 모드를 끄세요.",
    "Waiting for Airplane Mode…":
        "에어플레인 모드를 기다리는 중…",
    "Waiting for mobile data…":
        "모바일 데이터를 기다리는 중…",
    "This iPhone is on mobile data. Continue in SideInstaller to use Mobile Data Mode.":
        "이 iPhone은 모바일 데이터를 사용 중입니다. 모바일 데이터 모드를 사용하려면 SideInstaller에서 계속하세요.",
    "Mobile data":
        "모바일 데이터",
    "Mobile Data Mode":
        "모바일 데이터 모드",

    // My apps: the apps SideInstaller installed.
    "My apps":
        "내 앱",
    "No apps yet":
        "아직 앱이 없습니다",
    "Apps SideInstaller installs show up here, with how long they have left.":
        "SideInstaller로 설치한 앱이 남은 기간과 함께 여기에 표시됩니다.",
    "Its IPA is gone. Install it again to refresh it.":
        "IPA가 남아 있지 않습니다. 갱신하려면 다시 설치하세요.",

    // MARK: - Connecting: this iPhone by itself, and the backup connection for when that fails
    "iOS refused the connection to %@ on this iPhone, before anything was sent. It does that for this iPhone's own addresses, like the tunnel's own end. Device IP, in Settings › Backup connection, has to be the tunnel's other end: 10.7.0.1, the default. If it already is, turn Loopback off and on again, then try again.":
        "iOS가 이 iPhone에서 %@ 주소로 향하는 연결을 아무 데이터도 보내기 전에 거부했습니다. 터널의 이 기기 쪽 끝처럼 이 iPhone 자체의 주소에는 이렇게 동작합니다. 설정 › 예비 연결의 기기 IP는 터널의 반대쪽 끝인 기본값 10.7.0.1이어야 합니다. 이미 그렇게 설정되어 있다면 Loopback을 껐다 켠 뒤 다시 시도하세요.",
    "This iPhone hung up on the connection as soon as it opened. From iOS 26.4 on it does that to lockdown pairing files, like this one. Pair this iPhone with itself instead: tap “Regenerate” under Tools › Pairing, or tap Install, which pairs it first.":
        "이 iPhone이 연결이 열리자마자 끊었습니다. iOS 26.4부터는 이 파일 같은 lockdown 방식 페어링 파일을 쓰면 이렇게 동작합니다. 대신 이 iPhone을 자기 자신과 페어링하세요. 도구 › 페어링에서 “다시 생성”을 탭하거나, 먼저 페어링을 진행하는 설치를 탭하세요.",
    "This iPhone hung up on the connection as soon as it opened. Since iOS 26.4 it does that to lockdown pairing files, like this one, so a new one of the same kind won't help. A remote pairing file still works: on a computer, open idevice_pair, choose “Remote pairing”, click “Create”, then “Save to file…”, and import the file under “Pairing file”.":
        "이 iPhone이 연결이 열리자마자 끊었습니다. iOS 26.4부터는 이 파일 같은 lockdown 방식 페어링 파일을 쓰면 이렇게 동작하므로, 같은 방식으로 새로 만들어도 소용없습니다. 원격 페어링 파일은 계속 사용할 수 있습니다. 컴퓨터에서 idevice_pair를 열고 “Remote pairing”을 선택한 뒤 “Create”를 클릭하고 “Save to file…”을 클릭하세요. 그런 다음 “페어링 파일”에서 그 파일을 가져오세요.",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, or turn on Airplane Mode with %@ connected, then try again.":
        "이 iPhone은 모바일 데이터를 사용 중이며, 이때 iOS는 페어링 포트를 닫아 두기 때문에 %@:%d이(가) 연결을 거부했습니다. Wi-Fi에 연결하거나, %@을 연결한 채로 에어플레인 모드를 켠 뒤 다시 시도하세요.",
    "LocalDevVPN isn't installed, and it's gone from the App Store. Use Loopback in WireGuard instead: SideInstaller's Settings show how, under Backup connection.":
        "LocalDevVPN이 설치되어 있지 않고, App Store에서도 내려갔습니다. 대신 WireGuard에서 Loopback을 사용하세요. 방법은 SideInstaller 설정의 예비 연결에서 볼 수 있습니다.",
    "This iPhone hung up on the connection: from iOS 26.4 on, it does that to lockdown pairing files like this one. See the steps above.":
        "이 iPhone이 연결을 끊었습니다. iOS 26.4부터는 이 파일 같은 lockdown 방식 페어링 파일을 쓰면 이렇게 동작합니다. 위의 단계를 참고하세요.",
    "Device IP is %@, one of this iPhone's own addresses, and iOS won't let an app connect to those. In Settings › Backup connection, set Device IP back to 10.7.0.1, the default: the tunnel's other end, not its own.":
        "기기 IP가 %@인데, 이는 이 iPhone 자체의 주소 중 하나이며 iOS는 앱이 이런 주소에 연결하는 것을 허용하지 않습니다. 설정 › 예비 연결에서 기기 IP를 기본값인 10.7.0.1로 되돌리세요. 터널의 이 기기 쪽 끝이 아니라 반대쪽 끝입니다.",
    "Join Wi-Fi": "Wi-Fi에 연결",
    "SideInstaller connects to this iPhone over Wi-Fi. In the Settings app, open Wi-Fi and join a network.":
        "SideInstaller는 Wi-Fi를 통해 이 iPhone에 연결합니다. 설정 앱에서 Wi-Fi를 열고 네트워크에 연결하세요.",
    "No Wi-Fi around? In the Settings app, open Personal Hotspot and turn on “Allow Others to Join”. Nobody has to join it.":
        "주변에 Wi-Fi가 없나요? 설정 앱에서 개인용 핫스팟을 열고 “다른 사람의 연결 허용”을 켜세요. 실제로 누가 연결할 필요는 없습니다.",
    "Couldn't connect to this iPhone": "이 iPhone에 연결할 수 없음",
    "Add Loopback to it from SideInstaller: Settings › Backup connection.":
        "SideInstaller에서 Loopback을 추가하세요: 설정 › 예비 연결.",
    "The address in Settings › Backup connection › Device IP is one this iPhone already holds, so there's nothing at the other end to connect to.":
        "설정 › 예비 연결 › 기기 IP의 주소는 이 iPhone이 이미 가지고 있는 주소라서, 반대편에 연결할 대상이 없습니다.",
    "If you reach GitHub through a VPN or proxy app, turn it on, then tap Install again.":
        "VPN이나 프록시 앱을 통해 GitHub에 접속한다면 그 앱을 켠 다음 설치를 다시 탭하세요.",
    "Then tap Install.": "그런 다음 설치를 탭하세요.",
    "From iOS 26.4 on it has to be a remote pairing file: this iPhone hangs up on apps that use a lockdown one, like jitterbugpair's.":
        "iOS 26.4부터는 원격 페어링 파일이어야 합니다. 이 iPhone은 jitterbugpair가 만든 것 같은 lockdown 방식 파일을 쓰는 앱의 연결을 끊습니다.",
    "The pairing file you imported is a lockdown one. Since iOS 26.4, this iPhone hangs up on apps that use those, so it can't connect, and a new one of the same kind won't either.":
        "가져온 페어링 파일은 lockdown 방식입니다. iOS 26.4부터 이 iPhone은 이런 파일을 쓰는 앱의 연결을 끊으므로 연결할 수 없으며, 같은 방식으로 새로 만들어도 마찬가지입니다.",
    "WireGuard is on, but nothing comes back through it. Turn on the tunnel named Loopback in it, then try again.":
        "WireGuard는 켜져 있지만 아무것도 돌아오지 않습니다. WireGuard에서 Loopback이라는 이름의 터널을 켠 뒤 다시 시도하세요.",
    "Turn on Loopback": "Loopback 켜기",
    "Set up Loopback": "Loopback 설정",
    "Loopback is off": "Loopback 꺼짐",
    "Wi-Fi off": "Wi-Fi 꺼짐",
    "iOS only lets SideInstaller connect to this iPhone through a loopback VPN. You set it up once.":
        "iOS에서는 SideInstaller가 루프백 VPN을 통해서만 이 iPhone에 연결할 수 있습니다. 설정은 한 번만 하면 됩니다.",
    "Loopback isn't on. Turn it on in WireGuard, then try again. If you haven't set it up yet, SideInstaller's Settings show how, under Backup connection.":
        "Loopback이 켜져 있지 않습니다. WireGuard에서 켠 뒤 다시 시도하세요. 아직 설정하지 않았다면 SideInstaller 설정의 ‘예비 연결’에 방법이 나와 있습니다.",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, then try again.":
        "SideInstaller는 Wi-Fi로 이 iPhone에 연결합니다. 네트워크에 연결한 뒤 다시 시도하세요.",
    "SideInstaller connects to this iPhone over Wi-Fi, with Loopback on. With a lockdown pairing file made on a computer, it needs no VPN.":
        "SideInstaller는 Loopback을 켠 상태에서 Wi-Fi로 이 iPhone에 연결합니다. 컴퓨터에서 만든 lockdown 페어링 파일이 있으면 VPN이 필요 없습니다.",
    "Ready": "준비됨",
    "Backup connection on": "예비 연결 켜짐",
    "No Wi-Fi or hotspot": "Wi-Fi 또는 핫스팟 없음",
    "Couldn't connect": "연결할 수 없음",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, or turn on Personal Hotspot, then try again.":
        "SideInstaller는 Wi-Fi를 통해 이 iPhone에 연결합니다. 네트워크에 연결하거나 개인용 핫스팟을 켠 뒤 다시 시도하세요.",
    "Try the other network first: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot.":
        "먼저 다른 네트워크를 써 보세요. Wi-Fi를 쓰고 있다면 개인용 핫스팟을, 개인용 핫스팟을 쓰고 있다면 Wi-Fi를 사용하세요.",
    "SideInstaller couldn't connect to this iPhone. Try the other network: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot. If that doesn't work either, set up the backup connection: it's in SideInstaller's Settings, under Backup connection.":
        "SideInstaller가 이 iPhone에 연결하지 못했습니다. 다른 네트워크를 써 보세요. Wi-Fi를 쓰고 있다면 개인용 핫스팟을, 개인용 핫스팟을 쓰고 있다면 Wi-Fi를 사용하세요. 그래도 안 되면 예비 연결을 설정하세요. SideInstaller 설정의 예비 연결에 있습니다.",
    "SideInstaller connects to this iPhone over Wi-Fi. No Wi-Fi around? Turn on Personal Hotspot instead: nobody has to join it.":
        "SideInstaller는 Wi-Fi를 통해 이 iPhone에 연결합니다. 주변에 Wi-Fi가 없나요? 대신 개인용 핫스팟을 켜세요. 실제로 누가 연결할 필요는 없습니다.",
    "Use the backup connection": "예비 연결 사용",
    "Still not connecting? Use the backup connection:": "아직 연결되지 않나요? 예비 연결을 사용하세요:",
    "You only need this when SideInstaller can't connect to this iPhone by itself.":
        "SideInstaller가 스스로 이 iPhone에 연결하지 못할 때만 필요합니다.",
    "Loopback is a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "Loopback은 무료 WireGuard 앱에서 켜는 VPN입니다. 이 iPhone 안에서만 작동하고 SideInstaller의 연결만 전달하며, 인터넷 트래픽은 지나가지 않습니다.",
    "It goes through Loopback, a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "무료 WireGuard 앱에서 켜는 VPN인 Loopback을 통해 연결합니다. 이 iPhone 안에서만 작동하고 SideInstaller의 연결만 전달하며, 인터넷 트래픽은 지나가지 않습니다.",
    "Loopback works only on Wi-Fi, and only while SideInstaller is open.":
        "Loopback은 Wi-Fi에서만, 그리고 SideInstaller가 열려 있는 동안에만 작동합니다.",
    "iOS runs one VPN at a time, so turning on Loopback turns off any other.":
        "iOS는 한 번에 VPN을 하나만 실행하므로, Loopback을 켜면 다른 VPN은 꺼집니다.",
    "Backup connection": "예비 연결",
    "This iPhone is on mobile data, and iOS doesn't accept new connections over %@ then.":
        "이 iPhone은 모바일 데이터를 사용 중이며, 이때 iOS는 %@을 통한 새 연결을 받지 않습니다.",
    "Wi-Fi or Personal Hotspot is simpler: with either on, SideInstaller connects by itself. Turn one on and try again.":
        "Wi-Fi나 개인용 핫스팟이 더 간단합니다. 둘 중 하나가 켜져 있으면 SideInstaller가 스스로 연결합니다. 하나를 켜고 다시 시도하세요.",
    "Use Wi-Fi or Hotspot Instead": "Wi-Fi 또는 핫스팟 사용",
    "Tap Airplane Mode to turn it on. Leave Wi-Fi off and %@ connected.":
        "에어플레인 모드를 탭하여 켭니다. Wi-Fi는 끈 채로, %@은 연결된 채로 둡니다.",
    "Airplane Mode is on, but %@ isn't connected. Connect it again.":
        "에어플레인 모드는 켜졌지만 %@이 연결되어 있지 않습니다. 다시 연결하세요.",
    "Connection": "연결",
    "Backup app": "예비 연결 앱",
    "This iPhone": "이 iPhone",
    "SideInstaller connects to this iPhone by itself, over Wi-Fi or Personal Hotspot. The backup connection is only for when that doesn't work.":
        "SideInstaller는 Wi-Fi나 개인용 핫스팟을 통해 스스로 이 iPhone에 연결합니다. 예비 연결은 그 방법이 되지 않을 때만 필요합니다.",
    "For where Apple is only reached through another VPN: iOS runs one VPN at a time. An install over the backup connection then waits while you switch to your VPN for the Apple sign-in, the download and the signing, and again while you switch back to Loopback to install.":
        "다른 VPN을 통해서만 Apple에 연결할 수 있는 지역을 위한 설정입니다. iOS는 한 번에 VPN을 하나만 실행합니다. 켜 두면 예비 연결로 하는 설치는 Apple 로그인, 다운로드, 서명을 위해 사용자의 VPN으로 전환할 때까지 기다리고, 설치를 위해 Loopback으로 다시 전환할 때까지 한 번 더 기다립니다.",
    "Where the backup connection finds this iPhone. Leave it at 10.7.0.1 unless you changed LocalDevVPN's addresses.":
        "예비 연결이 이 iPhone을 찾는 주소입니다. LocalDevVPN의 주소를 바꾸지 않았다면 10.7.0.1로 두세요.",
    "Started only when SideInstaller can't connect to this iPhone by itself.":
        "SideInstaller가 스스로 이 iPhone에 연결하지 못할 때만 시작됩니다.",
    "Needs Wi-Fi on their iPhone": "상대방 iPhone에 Wi-Fi 필요",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback: SideInstaller connects through it.":
        "App Store에서 WireGuard를 받고 sideinstaller.net/loopback에서 Loopback을 추가하세요. SideInstaller는 이를 통해 연결합니다.",
    "Keep their iPhone on Wi-Fi: SideInstaller works over it.":
        "상대방 iPhone을 Wi-Fi에 연결해 두세요. SideInstaller는 Wi-Fi를 통해 작동합니다.",

    // MARK: - Loopback: WireGuard, in place of LocalDevVPN
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, then try again: WireGuard stops in Airplane Mode, so it can't loop the connection back on mobile data.":
        "이 iPhone은 모바일 데이터를 사용 중이며, 이때 iOS는 페어링 포트를 닫아 두기 때문에 %@:%d이(가) 연결을 거부했습니다. Wi-Fi에 연결한 뒤 다시 시도하세요. WireGuard는 에어플레인 모드에서 멈추므로, 모바일 데이터에서는 연결을 되돌려 보낼 수 없습니다.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. Check that Loopback is the VPN that's on and that Developer Mode is on (Settings › Privacy & Security › Developer Mode), then try again. If it still fails, restart the iPhone.":
        "%@:%d에서 연결을 받았지만 이 iPhone의 페어링 포트로 응답하지 않았고, 다른 포트도 그렇게 응답하지 않았습니다. 켜져 있는 VPN이 Loopback인지, 개발자 모드가 켜져 있는지(설정 › 개인정보 보호 및 보안 › 개발자 모드) 확인한 뒤 다시 시도하세요. 그래도 실패하면 iPhone을 재시동하세요.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. The iPhone's pairing service isn't answering. Close any other pairing or sideloading app, tap “Regenerate” under Tools › Pairing to pair this iPhone again, then try again. If it still fails, restart the iPhone and check that Loopback is the VPN that's on.":
        "%@:%d에서 연결을 받았지만 이 iPhone의 페어링 포트로 응답하지 않았고, 다른 포트도 그렇게 응답하지 않았습니다. iPhone의 페어링 서비스가 응답하지 않습니다. 다른 페어링 앱이나 사이드로드 앱을 닫고, 도구 › 페어링에서 “다시 생성”을 탭해 이 iPhone을 다시 페어링한 뒤 다시 시도하세요. 그래도 실패하면 iPhone을 재시동하고 켜져 있는 VPN이 Loopback인지 확인하세요.",
    "Get WireGuard from the App Store.": "App Store에서 WireGuard를 받으세요.",
    "Turn on Loopback in it. Then come back here — this continues automatically.":
        "그 앱에서 Loopback을 켜세요. 그런 다음 여기로 돌아오세요. 자동으로 이어집니다.",
    "Close the other app": "다른 앱 닫기",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't.":
        "WireGuard가 켜져 있지만 다른 앱(SideStore 또는 siboot)이 응답하고 있어서 SideInstaller가 응답할 수 없습니다.",
    "Swipe that app away in the App Switcher.": "앱 전환기에서 그 앱을 위로 쓸어 넘겨 닫으세요.",
    "Set it back to 10.7.0.1, the default: the tunnel's other end, which Loopback hands back to this iPhone. The tunnel's own end is the address the VPN app shows as this iPhone's.":
        "기본값인 10.7.0.1로 되돌리세요. 이는 터널의 반대쪽 끝으로, Loopback이 이 iPhone으로 되돌려 보냅니다. 터널의 이 기기 쪽 끝은 VPN 앱이 이 iPhone의 주소로 표시하는 주소입니다.",
    "If you reach GitHub through a VPN or proxy app, turn off Loopback and turn that one on: iOS runs only one VPN at a time.":
        "VPN이나 프록시 앱을 통해 GitHub에 접속한다면 Loopback을 끄고 그 앱을 켜세요. iOS는 한 번에 VPN을 하나만 실행합니다.",
    "Turn Loopback back on, then tap Install.": "Loopback을 다시 켠 다음 설치를 탭하세요.",
    "Madeira renews its own signing from now on, when it's open and Loopback is connected. SideInstaller gave it a sign-in for that: a token for Apple's developer service, not your password. Madeira can forget it under Settings › Signing.":
        "이제부터 Madeira는 앱이 열려 있고 Loopback이 연결되어 있을 때 스스로 서명을 갱신합니다. 이를 위해 SideInstaller가 로그인 정보를 전달했습니다. 암호가 아니라 Apple 개발자 서비스용 토큰입니다. Madeira의 설정 › Signing에서 삭제할 수 있습니다.",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't. Close that app: swipe it away in the App Switcher. Then try again.":
        "WireGuard가 켜져 있지만 다른 앱(SideStore 또는 siboot)이 응답하고 있어서 SideInstaller가 응답할 수 없습니다. 그 앱을 닫으세요. 앱 전환기에서 위로 쓸어 넘기면 됩니다. 그런 다음 다시 시도하세요.",
    "Tap Share Loopback.conf, pick WireGuard, and allow the VPN configuration.":
        "“Loopback.conf 공유”를 탭하고 WireGuard를 고른 다음 VPN 구성을 허용하세요.",
    "Turn on Loopback in WireGuard, then come back here.": "WireGuard에서 Loopback을 켠 다음 여기로 돌아오세요.",
    "Share Loopback.conf": "Loopback.conf 공유",
    "Still have LocalDevVPN? Connecting it works too.": "아직 LocalDevVPN이 있나요? 그것을 연결해도 됩니다.",
    "iOS hands SideInstaller its own crashes the next time it opens. Crash logs from SideStore, LiveContainer and Madeira are read from this iPhone.":
        "SideInstaller 자체의 충돌 정보는 iOS가 다음에 앱을 열 때 전달해 줍니다. SideStore, LiveContainer, Madeira의 충돌 로그는 이 iPhone에서 읽어 옵니다.",
    "LocalDevVPN didn't open, so it isn't installed. It's gone from the App Store: use Loopback in WireGuard instead.":
        "LocalDevVPN이 열리지 않았으므로 설치되어 있지 않습니다. LocalDevVPN은 App Store에서 내려갔습니다. 대신 WireGuard에서 Loopback을 사용하세요.",
    "Off": "끔",
    "On": "켬",
    "On · %@": "켬 · %@",
    "Needs Loopback on their iPhone": "상대방 iPhone에 Loopback 필요",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback. In SideStore's settings, turn on EMProxy (WireGuard) Server: SideStore works through it.":
        "App Store에서 WireGuard를 받고 sideinstaller.net/loopback에서 Loopback을 추가하세요. SideStore 설정에서 “EMProxy (WireGuard) Server”를 켜세요. SideStore는 이를 통해 작동합니다.",

    // MARK: - Customize: tweaks and entitlements
    "Customize %@":
        "%@ 사용자화",
    "Change its name, icon or identifier, inject tweaks or add entitlements before it's signed.":
        "서명하기 전에 이름, 아이콘, 식별자를 바꾸거나 트윅을 주입하거나 권한을 추가합니다.",
    "Installs and refreshes are signed with your changes. Open it and tap Reset to go back to the build as published.":
        "설치와 새로 고침은 변경 사항으로 서명됩니다. 열어서 재설정을 탭하면 배포된 빌드로 돌아갑니다.",
    "%@ has no room left for another library to load.": "%@에는 다른 라이브러리를 로드할 공간이 더 이상 없습니다.",
    "%@ has no tweak library in it.": "%@에 트윅 라이브러리가 없습니다.",
    "%@ isn't a .deb, .dylib or .framework.": "%@은(는) .deb, .dylib, .framework 파일이 아닙니다.",
    "%@ isn't a list of entitlements.": "%@은(는) 권한 목록이 아닙니다.",
    "%@ isn't built for this iPhone (arm64).": "%@은(는) 이 iPhone(arm64)용으로 빌드되지 않았습니다.",
    "%d items": "%d개 항목",
    "1 item": "1개 항목",
    "%d keys": "%d개 키",
    "1 key": "1개 키",
    "A .deb, .dylib or .framework. Its libraries are copied into the app, which loads them when it opens. Tweaks that hook with Substrate get ElleKit added, which can hook only a few functions on an iPhone that isn't jailbroken.":
        ".deb, .dylib 또는 .framework. 안의 라이브러리가 앱에 복사되고, 앱이 열릴 때 로드됩니다. Substrate로 후킹하는 트윅에는 ElleKit이 추가되는데, 탈옥하지 않은 iPhone에서는 일부 함수만 후킹할 수 있습니다.",
    "Add a tweak": "트윅 추가",
    "Brings %d more libraries": "라이브러리 %d개 추가 포함",
    "Brings 1 more library": "라이브러리 1개 추가 포함",
    "Changed": "변경됨",
    "Choose an entitlements file": "권한 파일 선택",
    "Choose another file": "다른 파일 선택",
    "Couldn't unpack %@: %@": "%@의 압축을 풀 수 없음: %@",
    "From a file": "파일에서",
    "Hooks with Substrate, so ElleKit is added": "Substrate로 후킹하므로 ElleKit이 추가됩니다",
    "In this file": "이 파일의 내용",
    "Inject into extensions too": "확장 프로그램에도 주입",
    "Its entitlements are signed in on top of the ones your provisioning profile gives, replacing any with the same name. The App ID and team always come from the profile. One the profile doesn't allow stops the app installing, and a free Apple ID allows few.":
        "이 파일의 권한은 프로비저닝 프로필이 주는 권한 위에 서명되며, 이름이 같은 권한은 대체됩니다. App ID와 팀은 항상 프로필에서 가져옵니다. 프로필이 허용하지 않는 권한이 있으면 앱이 설치되지 않으며, 무료 Apple 계정은 허용하는 권한이 적습니다.",
    "Loads %@": "%@ 로드",
    "Needs %@, which no tweak here adds, so the app may not open.":
        "%@이(가) 필요하지만 여기 있는 트윅 중 이를 추가하는 것이 없어 앱이 열리지 않을 수 있습니다.",
    "Reading…": "읽는 중…",
    "SideInstaller's copy of ElleKit is missing, so a tweak that needs Substrate can't be added.":
        "SideInstaller에 포함된 ElleKit이 없어 Substrate가 필요한 트윅을 추가할 수 없습니다.",
    "Signed with the Apple ID as you customized it, without a pairing file.":
        "사용자화한 대로 Apple 계정으로 서명하며, 페어링 파일은 없습니다.",
    "Tweaks": "트윅",
    "Widgets, share sheets and the app's other extensions load the tweaks as well.":
        "위젯, 공유 시트 및 앱의 다른 확장 프로그램도 트윅을 로드합니다.",

    // MARK: - Customize (custom .ipa)

    "%d of %d": "%d / %d",
    "%d system libraries aren't shown.": "시스템 라이브러리 %d개는 표시되지 않습니다.",
    "A new identifier installs a separate copy of the app, with its own data, and takes one of your Apple ID's App IDs.":
        "새 식별자를 쓰면 자체 데이터를 가진 별도의 앱 사본이 설치되며, Apple ID의 App ID를 하나 사용합니다.",
    "A new name is written over the app's translated names as well, which the Home Screen shows first.":
        "새 이름은 앱의 번역된 이름에도 덮어쓰여집니다. 홈 화면은 번역된 이름을 먼저 표시하기 때문입니다.",
    "Alternate icons": "대체 아이콘",
    "App features": "앱 기능",
    "Appearance": "모양",
    "Change icon": "아이콘 변경",
    "Choose from Files": "파일에서 선택",
    "Choose from Photos": "사진에서 선택",
    "Couldn't change %@ before signing: %@": "서명 전에 %@을(를) 변경할 수 없습니다: %@",
    "Couldn't save the changes": "변경 사항을 저장할 수 없습니다",
    "Couldn't unpack %@ to change it: %@": "변경하기 위해 %@의 압축을 풀 수 없습니다: %@",
    "Customization": "사용자화",
    "Customize": "사용자화",
    "Dark": "다크",
    "Default": "기본값",
    "Default (%@)": "기본값(%@)",
    "Document browser": "문서 브라우저",
    "Existing dylibs": "기존 dylib",
    "Experiments": "실험 기능",
    "Frameworks": "프레임워크",
    "Frameworks & PlugIns": "프레임워크 및 플러그인",
    "Game Mode": "게임 모드",
    "General": "일반",
    "Hidden": "숨겨짐",
    "Identifier": "식별자",
    "Install as it is": "그대로 설치",
    "Lasts 7 days": "7일 동안 유효",
    "Lasts a year": "1년 동안 유효",
    "Light": "라이트",
    "Links meant for the app stop opening it.": "앱으로 향하는 링크가 더 이상 앱을 열지 않습니다.",
    "Liquid Glass": "Liquid Glass",
    "Minimum iOS": "최소 iOS",
    "Modify": "수정",
    "No Apple ID": "Apple ID 없음",
    "Off keeps the look from before iOS 26. On makes the app report the iOS 26 SDK, so iOS draws it with Liquid Glass; not every app copes.":
        "끔은 iOS 26 이전 모습을 유지합니다. 켬은 앱이 iOS 26 SDK를 보고하게 해 iOS가 Liquid Glass로 그립니다. 모든 앱이 견디지는 못합니다.",
    "PlugIns": "플러그인",
    "ProMotion (120 Hz)": "ProMotion(120Hz)",
    "Properties": "속성",
    "Removal": "제거",
    "Remove URL schemes": "URL 스킴 제거",
    "Rename translations too": "번역된 이름도 변경",
    "Reset": "재설정",
    "Show its files in Files": "파일 앱에 파일 표시",
    "SideInstaller can't read this IPA's app, so there's nothing to change. It can still try to install it as it is.":
        "SideInstaller가 이 IPA의 앱을 읽을 수 없어 변경할 항목이 없습니다. 그래도 그대로 설치를 시도할 수는 있습니다.",
    "Signing": "서명",
    "Signing adds your team ID to the end, as with every app SideInstaller installs.":
        "서명할 때 SideInstaller가 설치하는 모든 앱처럼 끝에 팀 ID가 붙습니다.",
    "Signing adds your team ID, so it installs as %@.": "서명할 때 팀 ID가 붙으므로 %@(으)로 설치됩니다.",
    "The app has no Info.plist to change.": "이 앱에는 변경할 Info.plist가 없습니다.",
    "The app loads nothing of its own.": "이 앱은 자체 라이브러리를 불러오지 않습니다.",
    "This app has no frameworks or extensions.": "이 앱에는 프레임워크나 확장 프로그램이 없습니다.",
    "Turn one off and the app stops loading it: that's how to take out a tweak injected into it. Turning off one the app needs keeps it from opening.":
        "끄면 앱이 더 이상 불러오지 않습니다. 주입된 트윅은 이렇게 제거합니다. 앱에 필요한 항목을 끄면 앱이 열리지 않습니다.",
    "Turn one off to leave it out of the app. Widgets, share sheets and other extensions can go without harm; an app won't open without a framework it needs.":
        "끄면 앱에서 빠집니다. 위젯, 공유 시트 등 확장 프로그램은 빼도 문제없지만, 필요한 프레임워크가 없으면 앱이 열리지 않습니다.",
    "Unknown": "알 수 없음",
    "Use the app's own icon": "앱 원래 아이콘 사용",
    "Use the app's own: %@": "원래 값 사용: %@",
    "iPad full screen": "iPad 전체 화면",

    // MARK: - Signing with an imported certificate

    "Development": "개발",
    "Ad Hoc": "Ad Hoc",
    "Enterprise": "엔터프라이즈",
    "This provisioning profile wasn't made for this certificate. Use the profile that lists it.":
        "이 프로비저닝 프로파일은 이 인증서용으로 만들어지지 않았습니다. 이 인증서가 포함된 프로파일을 사용하세요.",
    "This is an App Store profile: iOS takes apps signed with it only from the App Store or TestFlight. Use a development, ad hoc or enterprise profile.":
        "App Store 프로파일입니다. 이 프로파일로 서명한 앱은 App Store나 TestFlight를 통해서만 설치할 수 있습니다. 개발, Ad Hoc 또는 엔터프라이즈 프로파일을 사용하세요.",
    "This provisioning profile isn't for iOS.": "이 프로비저닝 프로파일은 iOS용이 아닙니다.",
    "This provisioning profile has expired.": "이 프로비저닝 프로파일은 만료되었습니다.",
    "This certificate has expired.": "이 인증서는 만료되었습니다.",
    "SideInstaller can't tell who issued this certificate, so iOS wouldn't trust apps signed with it. Export the .p12 again with its issuer included.":
        "SideInstaller가 이 인증서의 발급자를 알 수 없어, iOS가 이 인증서로 서명한 앱을 신뢰하지 않습니다. 발급자를 포함해 .p12를 다시 내보내세요.",
    "That password doesn't open the .p12 file.": "이 암호로는 .p12 파일을 열 수 없습니다.",
    "Couldn't read the files: %@": "파일을 읽지 못했습니다: %@",
    "Couldn't save the certificate: %@": "인증서를 저장하지 못했습니다: %@",
    "The certificate “%@” can't be read anymore. Import it again under Settings › Signing.":
        "인증서 “%@”을(를) 더 이상 읽을 수 없습니다. 설정 › 서명에서 다시 가져오세요.",
    "Import Certificate": "인증서 가져오기",
    "Remove this certificate?": "이 인증서를 삭제하시겠습니까?",
    "“%@” and its provisioning profile will be deleted from this iPhone. Apps already signed with it keep working until it runs out.":
        "“%@” 및 프로비저닝 프로파일이 이 iPhone에서 삭제됩니다. 이미 이 인증서로 서명한 앱은 만료될 때까지 계속 작동합니다.",
    "Apple ID": "Apple ID",
    "This iPhone isn't in its provisioning profile.": "이 iPhone이 프로비저닝 프로파일에 없습니다.",
    "Until %@": "%@까지",
    "Certificate": "인증서",
    "Provisioning profile": "프로비저닝 프로파일",
    "Choose Files": "파일 선택",
    "The .p12's password, if it has one. It's kept in this iPhone's keychain.":
        ".p12의 암호(있는 경우). 이 iPhone의 키체인에 보관됩니다.",
    "Use your certificate": "내 인증서 사용",
    "The saved password no longer opens your certificate. Import it again under Settings › Signing.":
        "저장된 암호로 더 이상 인증서를 열 수 없습니다. 설정 › 서명에서 다시 가져오세요.",
    "Your provisioning profile “%@” doesn't list this iPhone (%@). Add the iPhone to it in your developer account, then download the profile again and import it under Settings › Signing.":
        "프로비저닝 프로파일 “%@”에 이 iPhone(%@)이 없습니다. 개발자 계정에서 이 iPhone을 프로파일에 추가한 뒤, 프로파일을 다시 다운로드해 설정 › 서명에서 가져오세요.",
    "“%@” has run out. Import a new certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "“%@”이(가) 만료되었습니다. 설정 › 서명에서 새 인증서와 프로파일을 가져오거나, 그곳에서 Apple ID를 선택하세요.",
    "SideStore can't be signed with your certificate: its profile has no SideStore app group, and SideStore won't start without one. Pick your Apple ID under Settings › Signing, then install SideStore again.":
        "SideStore는 내 인증서로 서명할 수 없습니다. 프로파일에 SideStore 앱 그룹이 없고, 앱 그룹 없이는 SideStore가 시작되지 않습니다. 설정 › 서명에서 Apple ID를 선택한 뒤 SideStore를 다시 설치하세요.",
    "Couldn't import the certificate from that link: %@": "이 링크에서 인증서를 가져오지 못했습니다: %@",
    "Its signing lasts until %@, when your certificate or profile runs out.": "서명은 인증서나 프로파일이 만료되는 %@까지 유지됩니다.",
    "Tap “%@” under “Enterprise App”, then tap Trust.": "“엔터프라이즈 앱” 아래의 “%@”을(를) 탭한 뒤 신뢰를 탭하세요.",
    "Next: set up %@": "다음 단계: %@ 설정",
    "Signs with your certificate “%@”": "내 인증서 “%@”(으)로 서명",
    "A link sent SideInstaller a certificate and its provisioning profile. Only import them if you asked for them: Install and refreshes will sign with them in place of your Apple ID. You can switch back under Settings › Signing.":
        "링크를 통해 SideInstaller에 인증서와 프로비저닝 프로파일이 전달되었습니다. 직접 요청한 경우에만 가져오세요. 이후 설치와 갱신은 Apple ID 대신 이것으로 서명합니다. 설정 › 서명에서 다시 바꿀 수 있습니다.",
    "Refreshed.": "갱신했습니다.",
    "Signed with your certificate, it installs as %@.": "내 인증서로 서명하면 %@(으)로 설치됩니다.",
    "A new identifier installs a separate copy of the app, with its own data.":
        "새 식별자를 쓰면 자체 데이터를 가진 별도의 앱 사본이 설치됩니다.",
    "That link was meant to carry a certificate and its provisioning profile, but what it holds can't be read.":
        "이 링크는 인증서와 프로비저닝 프로파일을 전달하려는 것이었지만, 담긴 내용을 읽을 수 없습니다.",
    "Couldn't get your certificate from sideinstaller.net: %@": "sideinstaller.net에서 인증서를 가져오지 못했습니다: %@",
    "Couldn't reach sideinstaller.net: %@": "sideinstaller.net에 연결할 수 없습니다: %@",
    "Downloading your certificate from sideinstaller.net…": "sideinstaller.net에서 인증서를 다운로드하는 중…",
    "Getting your certificate": "인증서 가져오는 중",
    "Pick the .p12 and the .mobileprovision, together or one at a time, or the .zip they came in.":
        ".p12와 .mobileprovision을 함께 또는 하나씩 선택하거나, 둘이 들어 있던 .zip을 선택하세요.",
    "That .zip doesn't hold a .p12 and a .mobileprovision.": "이 .zip에는 .p12와 .mobileprovision이 없습니다.",
    "That link was meant to bring your certificate from sideinstaller.net, but its order number can't be read.":
        "이 링크는 sideinstaller.net의 인증서를 전달하려는 것이었지만, 주문 번호를 읽을 수 없습니다.",
    "There's no order at that link. Open it again from the email Stripe sent you.":
        "이 링크에 해당하는 주문이 없습니다. Stripe에서 보낸 이메일에서 다시 여세요.",
    "This order couldn't be finished. You'll get the certificate or a full refund: ask on the Discord with the email you paid with.":
        "이 주문을 완료하지 못했습니다. 인증서 또는 전액 환불을 받게 됩니다. 결제한 이메일로 Discord에 문의하세요.",
    "This order has no certificate to download yet.": "이 주문에는 아직 다운로드할 인증서가 없습니다.",
    "This order hasn't been paid for, so it has no certificate.": "이 주문은 결제되지 않아 인증서가 없습니다.",
    "This order was refunded, so it has no certificate.": "이 주문은 환불되어 인증서가 없습니다.",
    "This order's payment is disputed, so its certificate can't be downloaded.":
        "이 주문의 결제에 이의가 제기되어 인증서를 다운로드할 수 없습니다.",
    "Use your sideinstaller.net certificate?": "sideinstaller.net 인증서를 사용하시겠습니까?",
    "Your certificate from sideinstaller.net is ready. Once it's imported, Install and refreshes sign with it in place of your Apple ID. You can switch back under Settings › Signing.":
        "sideinstaller.net에서 구입한 인증서가 준비되었습니다. 가져오면 설치와 갱신이 Apple ID 대신 이 인증서로 서명합니다. 설정 › 서명에서 다시 바꿀 수 있습니다.",
    "Your certificate is still being made. Open the link again in a minute.": "인증서를 아직 만드는 중입니다. 1분 뒤에 링크를 다시 여세요.",
    "sideinstaller.net couldn't hand over the certificate just now. Try again in a few minutes.":
        "sideinstaller.net에서 지금은 인증서를 전달하지 못했습니다. 몇 분 뒤에 다시 시도하세요.",

    // MARK: - Re-signing SideInstaller itself
    "Copy SideInstaller": "SideInstaller 복사",
    "Couldn't remove the old copy: %@. Delete it from the Home Screen instead.":
        "이전 사본을 제거하지 못했습니다: %@. 대신 홈 화면에서 삭제하세요.",
    "Couldn't take in the certificate the old SideInstaller handed over: %@. Import it under Settings › Signing.":
        "이전 SideInstaller가 넘겨준 인증서를 가져오지 못했습니다: %@. 설정 › 서명에서 가져오세요.",
    "First trust it: open Settings › General › VPN & Device Management, tap “%@” under “Enterprise App”, then tap Trust.":
        "먼저 신뢰하세요: 설정 › 일반 › VPN 및 기기 관리를 열고 “엔터프라이즈 앱” 아래의 “%@”을(를) 탭한 뒤 신뢰를 탭하세요.",
    "Hand over your certificate": "인증서 넘겨주기",
    "Install the new SideInstaller": "새 SideInstaller 설치",
    "It already has your certificate and pairing file, and offers to remove this copy, which stops opening in a few days.":
        "인증서와 페어링 파일이 이미 들어 있으며, 며칠 뒤 열리지 않게 될 이 사본을 제거하도록 안내합니다.",
    "It's signed with a free Apple ID's 7-day certificate. Re-sign it with “%@” and it lasts until %@. It installs as a new copy, with your certificate and pairing file.":
        "무료 Apple ID의 7일 인증서로 서명되어 있습니다. “%@”(으)로 다시 서명하면 %@까지 사용할 수 있습니다. 인증서와 페어링 파일을 가진 새 사본으로 설치됩니다.",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy, on a free Apple ID's 7 days, can go: removing it deletes its data too.":
        "“%@”(으)로 %@까지 서명되어 있으며, 인증서와 페어링 파일도 들어 있습니다. 무료 Apple ID의 7일로 동작하는 이전 사본은 지워도 됩니다. 제거하면 그 데이터도 삭제됩니다.",
    "Keep it for now": "지금은 유지",
    "Next: switch to the new SideInstaller": "다음 단계: 새 SideInstaller로 전환",
    "Open the new SideInstaller. Both copies are on your Home Screen now: the new one is on its last page, or in the App Library.":
        "새 SideInstaller를 여세요. 이제 홈 화면에 두 사본이 모두 있습니다. 새 사본은 마지막 페이지나 앱 보관함에 있습니다.",
    "Re-sign SideInstaller": "SideInstaller 다시 서명",
    "Re-sign again": "다시 서명",
    "Re-signing SideInstaller": "SideInstaller 다시 서명 중",
    "Remove the old copy": "이전 사본 제거",
    "SideInstaller needs a pairing file to remove the old copy. Import one, or delete the old copy from the Home Screen.":
        "이전 사본을 제거하려면 페어링 파일이 필요합니다. 하나를 가져오거나 홈 화면에서 이전 사본을 삭제하세요.",
    "SideInstaller stops opening in %d days": "SideInstaller가 %d일 후 열리지 않게 됩니다",
    "SideInstaller stops opening tomorrow": "SideInstaller가 내일 열리지 않게 됩니다",
    "Switch to the new SideInstaller": "새 SideInstaller로 전환",
    "The SideInstaller signed with “%@” is installed beside this one. Open it: it's on your Home Screen's last page, or in the App Library, and offers to remove this copy.":
        "“%@”(으)로 서명된 SideInstaller가 이 사본 옆에 설치되었습니다. 홈 화면의 마지막 페이지나 앱 보관함에서 열어 주세요. 이 사본을 제거하도록 안내합니다.",
    "This is your new SideInstaller": "새 SideInstaller입니다",
    "Sign it with your certificate": "인증서로 서명",
    "Unpack the new version": "새 버전 풀기",
    "It already has your certificate and pairing file, and offers to remove this copy.":
        "인증서와 페어링 파일이 이미 들어 있으며, 이 사본을 제거하도록 안내합니다.",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy can go: removing it deletes its data too.":
        "“%@”(으)로 %@까지 서명되어 있으며, 인증서와 페어링 파일도 들어 있습니다. 이전 사본은 지워도 됩니다. 제거하면 그 데이터도 삭제됩니다.",
    // Certificates › Import Certificate (a .p12 from another device)
    "Exported this Apple ID's certificate on another iPhone or iPad? Import the .p12 file and SideInstaller signs with it here too, so on a free Apple ID neither device has to revoke the other's.":
        "이 Apple ID의 인증서를 다른 iPhone이나 iPad에서 내보냈나요? 그 .p12 파일을 가져오면 SideInstaller가 여기서도 같은 인증서로 서명하므로, 무료 Apple ID에서도 두 기기가 서로의 인증서를 폐기할 필요가 없습니다.",
    "The password chosen when the certificate was exported. Leave it empty if there was none.":
        "인증서를 내보낼 때 정한 암호입니다. 암호가 없었다면 비워 두세요.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed.":
        "이 Apple ID의 인증서가 아닙니다. 이미 폐기되었거나 다른 Apple ID의 인증서입니다. 변경된 것은 없습니다.",
    "That file couldn't be opened: the password is wrong, or it isn't a .p12 certificate. Nothing was changed.":
        "파일을 열 수 없었습니다. 암호가 틀렸거나 .p12 인증서가 아닙니다. 변경된 것은 없습니다.",
    "Choose File": "파일 선택",
    "Check for loopback even without a VPN": "VPN 없이도 루프백 사용 가능 여부 확인",
    "Traffic goes through your local network. Enable this only on a network you control. Networks with the same interface and subnet share this setting.": "트래픽이 로컬 네트워크를 거칩니다. 직접 관리하는 네트워크에서만 켜세요. 인터페이스와 서브넷이 같은 네트워크에는 동일한 설정이 적용됩니다.",
    "Pause to switch VPNs":
        "VPN 전환을 위해 일시 정지",
    "Switch to your VPN":
        "사용자의 VPN으로 전환",
    "SideInstaller has what it needs from this iPhone for now. Next it signs in to Apple, downloads the app and has Apple sign it.":
        "SideInstaller가 이 iPhone에서 필요한 것을 일단 모두 받았습니다. 이제 Apple에 로그인하고, 앱을 다운로드한 뒤 Apple의 서명을 받습니다.",
    "Turn on the VPN you reach Apple with. iOS turns Loopback off by itself.":
        "Apple에 연결할 때 쓰는 VPN을 켜세요. Loopback은 iOS가 알아서 끕니다.",
    "Come back here and tap Continue.": "여기로 돌아와 계속을 탭하세요.",
    "Come back here and tap Continue. SideInstaller asks for Loopback again when it's time to install.":
        "여기로 돌아와 계속을 탭하세요. 설치할 차례가 되면 SideInstaller가 Loopback을 다시 요청합니다.",
    "Turn on your own VPN, then open SideInstaller and tap Continue.":
        "사용자의 VPN을 켠 다음 SideInstaller를 열고 계속을 탭하세요.",

    // MARK: - Settings › Anisette Server › Client config

    "That isn't an anisette client config. SideStore, siboot and SideInstaller export one as a .json file.":
        "anisette 클라이언트 구성이 아닙니다. SideStore, siboot, SideInstaller는 .json 파일로 내보냅니다.",
    "no anisette servers configured": "설정된 anisette 서버가 없습니다",
    "The anisette server didn't say: %@": "anisette 서버가 알려 주지 않았습니다: %@",
    "Client": "클라이언트",
    "Client info": "클라이언트 정보",
    "User agent": "User agent",
    "Device ID": "기기 ID",
    "Made by SideInstaller": "SideInstaller가 만듦",
    "Local user ID": "로컬 사용자 ID",
    "Serial number": "일련번호",
    "Not sent": "보내지 않음",
    "The server's": "서버의 값",
    "Routing info": "라우팅 정보",
    "Locale and Xcode": "언어 및 지역과 Xcode",
    "Locale": "언어 및 지역",
    "Time zone": "시간대",
    "Xcode version": "Xcode 버전",
    "Client config": "클라이언트 구성",
    "Reset the client config?": "클라이언트 구성을 재설정할까요?",
    "SideInstaller goes back to its own values.": "SideInstaller가 자체 값으로 돌아갑니다.",
    "Use the server's": "서버의 구성 사용",
    "What SideInstaller tells Apple about the device it signs in from. An empty field is SideInstaller's own value; with others, Apple may refuse the sign-in. The file is the one SideStore and siboot use.":
        "SideInstaller가 로그인하는 기기에 대해 Apple에 알리는 내용입니다. 빈칸에는 SideInstaller의 값이 쓰이며, 다른 값이면 Apple이 로그인을 거부할 수 있습니다. 파일은 SideStore와 siboot가 쓰는 것과 같습니다.",
    "Apple refuses “<macOS;…>”. Write “<Mac OS X;…>”.": "Apple은 “<macOS;…>”를 거부합니다. “<Mac OS X;…>”로 쓰세요.",
    "Discard changes": "변경 사항 버리기",
    "The client config can't be changed while an app is being installed or refreshed.":
        "앱을 설치하거나 갱신하는 동안에는 클라이언트 구성을 바꿀 수 없습니다.",
    "%@ can't be that: only plain letters, digits and signs, on one line.":
        "%@에는 쓸 수 없는 값입니다. 한 줄로 된 일반 영문자, 숫자, 기호만 쓸 수 있습니다.",
    "Saved. Apple takes this for another device, so SideInstaller signs in again and may ask you for a code.":
        "저장했습니다. Apple은 이를 다른 기기로 보므로 SideInstaller가 다시 로그인하며 코드를 요청할 수 있습니다.",
    "Saved.": "저장했습니다.",
    "That's what %@ says. Save to use it.": "%@의 구성입니다. 쓰려면 저장하세요.",
    "Read %@. Save to use it.": "%@ 파일을 읽었습니다. 쓰려면 저장하세요.",

    // MARK: - Developer portal

    "Deleting %d of %d": "%d/%d 삭제 중",
    "Apple kept %d of %d: %@": "Apple이 %d/%d개를 남겨 두었습니다: %@",
    "Saved. %@ gets its app groups once it's signed and installed again.":
        "저장했습니다. %@ 앱은 다시 서명하고 설치하면 앱 그룹을 갖게 됩니다.",
    "Apple sent no provisioning profile.": "Apple이 프로비저닝 프로파일을 보내지 않았습니다.",
    "Developer portal": "개발자 포털",
    "Load": "불러오기",
    "Refused": "거부됨",
    "App IDs": "App ID",
    "Provisioning profiles": "프로비저닝 프로파일",
    "App groups": "앱 그룹",
    "Devices": "기기",
    "Search by name or identifier": "이름 또는 식별자로 검색",
    "Apple refused this list: %@": "Apple이 이 목록을 거부했습니다: %@",
    "Delete all": "모두 삭제",
    "Each app signed for your team has one, by its bundle ID.": "팀용으로 서명한 앱마다 번들 ID별로 하나씩 있습니다.",
    "A free Apple ID gets 10 in 7 days, and each expires after 7 days.":
        "무료 Apple ID는 7일에 10개까지 등록할 수 있고, 각각 7일 후 만료됩니다.",
    "%d left now.": "지금 %d개 남았습니다.",
    "What lets an app run on your team's devices. SideInstaller gets the one an app needs as it installs or refreshes it.":
        "앱이 팀의 기기에서 실행되게 해 주는 파일입니다. SideInstaller는 앱을 설치하거나 갱신할 때 필요한 것을 받습니다.",
    "Apps in the same group share files. Which ones an app may use is set on its App ID.":
        "같은 그룹의 앱은 파일을 공유합니다. 앱이 어떤 그룹을 쓸 수 있는지는 App ID에서 정합니다.",
    "Apps signed for your team run on these.": "팀용으로 서명한 앱은 이 기기들에서 실행됩니다.",
    "Register an App ID": "App ID 등록",
    "Add an app group": "앱 그룹 추가",
    "Register a device": "기기 등록",
    "Nothing here yet.": "아직 아무것도 없습니다.",
    "Save the file": "파일 저장",
    "Copy the identifier": "식별자 복사",
    "Disabled": "비활성화됨",
    "Copy the UDID": "UDID 복사",
    "Options": "옵션",
    "Delete this App ID?": "이 App ID를 삭제할까요?",
    "Delete this profile?": "이 프로파일을 삭제할까요?",
    "Delete all %d profiles?": "프로파일 %d개를 모두 삭제할까요?",
    "Delete this app group?": "이 앱 그룹을 삭제할까요?",
    "Remove this device?": "이 기기를 제거할까요?",
    "Its provisioning profiles go with it.": "프로비저닝 프로파일도 함께 삭제됩니다.",
    "It doesn't give back one of your 10: “%@” stays taken until %@, and an app that uses it can't be refreshed until then.":
        "10개 중 하나를 돌려받지는 않습니다. “%@”은(는) %@까지 계속 사용 중으로 남으며, 그때까지 이를 쓰는 앱은 갱신할 수 없습니다.",
    "“%@” goes from Apple's portal. Installed apps keep opening until they expire.":
        "“%@”이(가) Apple 포털에서 사라집니다. 설치된 앱은 만료될 때까지 계속 열립니다.",
    "Those made by hand too. Installed apps keep opening until they expire, and Apple makes a new profile at the next install or refresh.":
        "직접 만든 것도 포함됩니다. 설치된 앱은 만료될 때까지 계속 열리며, 다음 설치나 갱신 때 Apple이 새 프로파일을 만듭니다.",
    "Apps that share files through “%@” can't once they're signed again.":
        "“%@”을(를) 통해 파일을 공유하는 앱은 다시 서명하면 더 이상 공유할 수 없습니다.",
    "Profiles made for “%@” stop counting for it. Apple may keep it in the list as disabled, and on a paid team it still takes its place this membership year.":
        "“%@”용으로 만든 프로파일은 더 이상 이 기기에 유효하지 않습니다. Apple이 목록에 비활성 상태로 남겨 둘 수 있으며, 유료 팀에서는 이번 멤버십 연도 동안 자리를 계속 차지합니다.",
    "Kind": "종류",
    "iPhone, iPad or Apple Watch": "iPhone, iPad 또는 Apple Watch",
    "The bundle ID the app is signed with.": "앱을 서명할 때 쓰는 번들 ID입니다.",
    "The identifier apps use for the group. It starts with “group.”.": "앱이 그룹에 쓰는 식별자입니다. “group.”으로 시작합니다.",
    "The device's UDID, as a computer shows it in Finder or iTunes.":
        "컴퓨터의 Finder나 iTunes에 표시되는 기기의 UDID입니다.",
    "A bundle ID looks like com.example.app: letters, digits, dots and hyphens.":
        "번들 ID는 com.example.app 같은 형식입니다: 영문자, 숫자, 마침표, 하이픈.",
    "An app group's identifier starts with “group.”, like group.com.example.app.":
        "앱 그룹의 식별자는 group.com.example.app처럼 “group.”으로 시작합니다.",
    "That isn't a UDID: 40 letters and digits, or 8, a hyphen and 16.":
        "UDID가 아닙니다: 영문자와 숫자 40자, 또는 8자, 하이픈, 16자여야 합니다.",
    "Bundle ID": "번들 ID",
    "Expires": "만료",
    "Save profile": "프로파일 저장",
    "None on.": "켜진 것이 없습니다.",
    "Add capabilities": "기능 추가",
    "It has app groups on. Apple tells which only in its profile.":
        "앱 그룹이 켜져 있습니다. 어떤 그룹인지는 Apple이 프로파일에서만 알려 줍니다.",
    "Read its app groups": "앱 그룹 읽기",
    "Your team's app groups aren't loaded.": "팀의 앱 그룹을 불러오지 않았습니다.",
    "Your team has no app groups yet. Add one under App groups.": "팀에 아직 앱 그룹이 없습니다. 앱 그룹에서 추가하세요.",
    "Saving puts these in place of the ones it has.": "저장하면 지금 있는 그룹 대신 이 그룹이 들어갑니다.",

    // MARK: - Client config and the daily refresh

    "You set the client config by hand, and Apple may not take it. Reset it in Settings › Anisette Server › Client config.":
        "클라이언트 구성을 직접 설정했기 때문에 Apple이 받아들이지 않을 수 있습니다. 설정 › Anisette 서버 › 클라이언트 구성에서 재설정하세요.",
    "Refresh every day": "매일 갱신하기",
    "In the Shortcuts app, make a new shortcut.": "단축어 앱에서 새로운 단축어를 만드세요.",
    "Add “Set VPN”, and have it connect to Loopback.": "“VPN 설정”을 추가하고 Loopback에 연결하도록 하세요.",
    "Add SideInstaller's “Refresh All Apps”, then “Show Notification” with its result.":
        "SideInstaller의 “Refresh All Apps”를 추가한 다음, “시스템 알림 보기”를 추가해 그 결과를 쓰세요.",
    "Under Automation, add “Time of Day”: Daily and Run Immediately. Then pick the shortcut.":
        "자동화에서 “특정 시간”을 추가하고 매일과 즉시 실행을 선택하세요. 그런 다음 이 단축어를 고르세요.",
    "Open Shortcuts": "단축어 열기",

    // MARK: - JIT in LiveContainer, and from Shortcuts

    "LiveContainer doesn't have %@ any more, or hides or locks it. Load the apps again.":
        "LiveContainer에 %@ 앱이 더 이상 없거나, 가려지거나 잠겨 있습니다. 앱을 다시 불러오세요.",
    "%@ isn't on this iPhone, or isn't signed so that a debugger can attach to it.":
        "%@ 앱이 이 iPhone에 없거나, 디버거가 연결할 수 있도록 서명되지 않았습니다.",
    "%@ quit before JIT was on.": "JIT가 켜지기 전에 %@ 앱이 종료되었습니다.",
    "JIT is on for %@ already. Quit it, then try again.": "%@ 앱의 JIT가 이미 켜져 있습니다. 앱을 종료한 뒤 다시 시도하세요.",
    "JIT is being turned on for another app. Try again when it's done.": "다른 앱의 JIT를 켜는 중입니다. 끝나면 다시 시도하세요.",
    "In LiveContainer": "LiveContainer 안",
    "LiveContainer's apps couldn't be read: %@": "LiveContainer의 앱을 읽지 못했습니다: %@",
    "No apps to list. Hidden and locked apps, and those LiveContainer shares with its copies, aren't shown.":
        "표시할 앱이 없습니다. 가려지거나 잠긴 앱과 LiveContainer가 복사본과 공유하는 앱은 표시되지 않습니다.",
    "Each opens straight in LiveContainer, with JIT on.": "각 앱은 JIT가 켜진 채 LiveContainer에서 바로 열립니다.",

    // MARK: - My apps and Settings

    "Refresh them every day with Shortcuts": "단축어로 매일 갱신하기",
    "Set by hand": "직접 설정함",

    // MARK: - Sources: beta builds and screenshots

    "This is a build from before a release, so it may be unstable. It's installed over the copy on this iPhone, which keeps its data.":
        "출시 전 빌드라 불안정할 수 있습니다. 이 iPhone에 있는 앱 위에 설치되며 데이터는 유지됩니다.",
    "Beta builds": "베타 빌드",
    "Builds from before a release. They may be unstable.": "출시 전 빌드입니다. 불안정할 수 있습니다.",
    "Screenshots": "스크린샷",

    // MARK: - App IDs: taking over a free one, and one for each extension

    "Use one that's free": "비어 있는 App ID 사용",
    "Or use one that's free": "또는 비어 있는 App ID 사용",
    "These App IDs belong to apps that are gone. The app you pick one for is installed under its bundle ID, and its updates and refreshes keep it.":
        "이 App ID들은 지금은 없는 앱의 것입니다. 하나를 골라 준 앱은 그 번들 ID로 설치되고, 업데이트하거나 갱신해도 그대로 유지됩니다.",
    "Its extensions get an App ID each, so signing registers %d. Each counts for 7 days.":
        "확장 프로그램마다 App ID를 하나씩 받으므로 서명할 때 %d개가 등록됩니다. 각각 7일 동안 개수에 포함됩니다.",
    "An App ID for each extension": "확장 프로그램마다 App ID 하나씩",
    "An App ID for its extension takes one more of yours. Only for an app that's refused without it.":
        "확장 프로그램에 App ID를 주면 App ID를 하나 더 씁니다. 그것이 없으면 거부되는 앱에만 쓰세요.",
    "An App ID for each extension takes %d more of yours. Only for an app that's refused without them.":
        "확장 프로그램마다 App ID를 주면 App ID를 %d개 더 씁니다. 그것이 없으면 거부되는 앱에만 쓰세요.",
    "Used by %@": "%@ 앱이 사용 중",
    "Free: no app uses it": "비어 있음: 사용하는 앱 없음",
    "Used by": "사용하는 앱",
    "No app on this iPhone": "이 iPhone에는 없음",
    "%@ has an extension signed with the app's own profile, and it was refused that way.":
        "%@에는 앱 자체의 프로파일로 서명한 확장 프로그램이 하나 있으며, 그 상태로는 거부되었습니다.",
    "%@ has %d extensions signed with the app's own profile, and it was refused that way.":
        "%@에는 앱 자체의 프로파일로 서명한 확장 프로그램이 %d개 있으며, 그 상태로는 거부되었습니다.",
    "Its extensions were refused": "확장 프로그램이 거부됨",
    "With an App ID of its own it may work: that takes one more of your App IDs. Or leave it out under Customize.":
        "자체 App ID를 주면 작동할 수도 있습니다. App ID를 하나 더 씁니다. 아니면 사용자화에서 빼세요.",
    "With an App ID each they may work: that takes %d more of your App IDs. Or leave extensions out under Customize.":
        "각각 App ID를 주면 작동할 수도 있습니다. App ID를 %d개 더 씁니다. 아니면 사용자화에서 확장 프로그램을 빼세요.",
    "Give each an App ID": "각각 App ID 주기",

    // MARK: - Deleting an app, signing it again and updating all

    "An install is already running. Wait for it to finish, then update.":
        "이미 설치가 진행 중입니다. 끝날 때까지 기다린 다음 업데이트하세요.",
    "An install is already running. Wait for it to finish, then delete the app.":
        "이미 설치가 진행 중입니다. 끝날 때까지 기다린 다음 앱을 삭제하세요.",
    "Nothing was updated.": "업데이트한 앱이 없습니다.",
    "Downloading %@": "%@ 다운로드 중",
    "Updating %@": "%@ 업데이트 중",
    "Updated %d of %d apps.": "앱 %2$d개 중 %1$d개를 업데이트했습니다.",
    "Updated %@.": "%@ 앱을 업데이트했습니다.",
    "The app and its data are deleted from this iPhone.": "앱과 데이터가 이 iPhone에서 삭제됩니다.",
    "Your apps are being refreshed. Wait for that to finish, then try again.":
        "앱을 갱신하는 중입니다. 끝날 때까지 기다린 다음 다시 시도하세요.",
    "What the source has for %@ isn't an IPA.": "소스에 있는 %@ 파일은 IPA가 아닙니다.",
    "The source has another app there now (%@).": "소스의 그 자리에는 이제 다른 앱이 있습니다(%@).",
    "SideInstaller doesn't have its IPA any more.": "SideInstaller에 그 앱의 IPA가 더 이상 없습니다.",
    "Update %@?": "%@ 앱을 업데이트할까요?",
    "Update %d apps?": "앱 %d개를 업데이트할까요?",
    "Update all": "모두 업데이트",
    "They're downloaded from their sources, signed and installed over the copies on this iPhone, which keep their data.":
        "소스에서 다운로드하고 서명하여 이 iPhone의 앱 위에 설치합니다. 데이터는 그대로 유지됩니다.",

    // MARK: - Apple Watch

    "Tap Trust on your Apple Watch": "Apple Watch에서 신뢰를 탭하세요",
    "Installing on your Apple Watch": "Apple Watch에 설치 중",
    "Not on the Watch yet": "아직 Watch에 없음",
    "Your Apple Watch asks whether to trust SideInstaller, this one time. Keep it unlocked and close to your iPhone.":
        "이번 한 번만 Apple Watch에서 SideInstaller를 신뢰할지 묻습니다. 잠금을 해제한 채 iPhone 가까이에 두세요.",
    "Skip the Apple Watch app": "Apple Watch 앱 건너뛰기",
    "Install on Apple Watch": "Apple Watch에 설치",
    "Its Apple Watch app goes to the Watch paired with this iPhone, and needs App IDs of its own.":
        "Apple Watch 앱은 이 iPhone과 페어링된 Watch에 설치되며, 자체 App ID가 필요합니다.",
    "Install its Apple Watch app": "Apple Watch 앱 설치",
    "Its Apple Watch app was left out: no paired Apple Watch was found.":
        "Apple Watch 앱을 뺐습니다. 페어링된 Apple Watch를 찾지 못했습니다.",
    "Its Apple Watch app doesn't run on this Watch.": "Apple Watch 앱이 이 Watch에서 실행되지 않습니다.",
    "Its Apple Watch app wasn't installed. Unlock the Watch, keep it close and refresh the app to try again.":
        "Apple Watch 앱을 설치하지 못했습니다. Watch의 잠금을 해제하고 가까이 둔 다음, 앱을 갱신하여 다시 시도하세요.",
    "Its Apple Watch app wasn't refreshed: %@": "Apple Watch 앱을 갱신하지 못했습니다: %@",

    // MARK: - Apple TV

    "That Apple TV isn't paired any more.": "그 Apple TV는 더 이상 페어링되어 있지 않습니다.",
    "Join Wi-Fi first: the Apple TV has to be on the same network as this iPhone.":
        "먼저 Wi-Fi에 연결하세요. Apple TV가 이 iPhone과 같은 네트워크에 있어야 합니다.",
    "Connecting to %@": "%@에 연결 중",
    "%@ no longer accepts SideInstaller's pairing. Pair it again.":
        "%@에서 SideInstaller의 페어링을 더 이상 받아들이지 않습니다. 다시 페어링하세요.",
    "%@ doesn't answer. Turn it on, on the same Wi-Fi as this iPhone, then try again.":
        "%@에서 응답이 없습니다. 이 iPhone과 같은 Wi-Fi에서 켠 다음 다시 시도하세요.",
    "Looking for an Apple TV": "Apple TV를 찾는 중",
    "SideInstaller found no Apple TV that's ready to pair. On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices and stay on that page, then try again. If it's open already, check that Local Network is on for SideInstaller in this iPhone's Settings.":
        "SideInstaller가 페어링할 준비가 된 Apple TV를 찾지 못했습니다. Apple TV에서 설정 › 리모컨 및 기기 › Remote 앱 및 기기를 열고 그 페이지에 머문 다음 다시 시도하세요. 이미 열려 있다면 이 iPhone의 설정에서 SideInstaller의 로컬 네트워크가 켜져 있는지 확인하세요.",
    "Paired with %@, but it doesn't answer yet. Try to install an app in a moment.":
        "%@와(과) 페어링했지만 아직 응답이 없습니다. 잠시 후 앱을 설치해 보세요.",
    "The Apple TV wants a pause after so many tries. Pair again in %d seconds.":
        "시도가 너무 많아 Apple TV가 잠시 기다리라고 합니다. %d초 후에 다시 페어링하세요.",
    "The Apple TV didn't finish pairing. Open its Remote App and Devices page again, then try again.":
        "Apple TV가 페어링을 마치지 못했습니다. Remote 앱 및 기기 페이지를 다시 연 다음 다시 시도하세요.",
    "That wasn't the code. Open the Remote App and Devices page on the Apple TV again, then try again.":
        "코드가 맞지 않습니다. Apple TV에서 Remote 앱 및 기기 페이지를 다시 연 다음 다시 시도하세요.",
    "Paired with %@.": "%@와(과) 페어링했습니다.",
    "Turn on Developer Mode there too: Settings › Privacy & Security › Developer Mode.":
        "Apple TV에서도 개발자 모드를 켜세요: 설정 › 개인정보 보호 및 보안 › 개발자 모드.",
    "Signing %@": "%@ 서명 중",
    "This Apple TV already has three apps signed with a free Apple ID, the most tvOS allows, counting expired ones. Delete one of them, then try again.":
        "이 Apple TV에는 무료 Apple ID로 서명한 앱이 이미 3개 있습니다. 만료된 앱을 포함해 tvOS가 허용하는 최대 개수입니다. 하나를 삭제한 다음 다시 시도하세요.",
    "%@ isn't an Apple TV app.": "%@은(는) Apple TV 앱이 아닙니다.",
    "SideInstaller can't read that IPA any more. Import it again.":
        "SideInstaller가 그 IPA를 더 이상 읽을 수 없습니다. 다시 가져오세요.",
    "%@ needs tvOS %@ or later, and this Apple TV runs tvOS %@.":
        "%@에는 tvOS %@ 이상이 필요한데, 이 Apple TV의 버전은 tvOS %@입니다.",
    "Signing in to Apple": "Apple에 로그인하는 중",
    "%@ is on %@.": "%@ 앱을 %@에 설치했습니다.",
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Import it and install it again.":
        "이번에는 %@ 앱을 다시 서명해야 하는데, 설치할 때 쓴 IPA가 SideInstaller에 없습니다. IPA를 가져와서 다시 설치하세요.",
    "SideInstaller hasn't installed an app on an Apple TV yet, so there's nothing to refresh.":
        "SideInstaller가 아직 Apple TV에 앱을 설치하지 않아서 갱신할 것이 없습니다.",
    "Deleting %@": "%@ 삭제 중",
    "Forget %@?": "%@을(를) 지울까요?",
    "Forget": "지우기",
    "To install apps there again, pair it again.": "그곳에 앱을 다시 설치하려면 다시 페어링하세요.",
    "SideInstaller can't refresh its apps any more: each stops opening once its days run out.":
        "SideInstaller가 더 이상 그 앱들을 갱신할 수 없습니다. 각 앱은 남은 날이 끝나면 열리지 않습니다.",
    "Stopping after this step": "이 단계가 끝나면 중지합니다",
    "That wasn't the code. Type the new one the Apple TV shows.":
        "코드가 맞지 않습니다. Apple TV에 표시된 새 코드를 입력하세요.",
    "Type the code the Apple TV shows.": "Apple TV에 표시된 코드를 입력하세요.",
    "Code": "코드",
    "Pair": "페어링",
    "Which Apple TV?": "어느 Apple TV인가요?",
    "Pair another Apple TV": "다른 Apple TV 페어링",
    "Pair your Apple TV": "Apple TV 페어링",
    "Connect the Apple TV and this iPhone to the same network.":
        "Apple TV와 이 iPhone을 같은 네트워크에 연결하세요.",
    "On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices, and stay on that page.":
        "Apple TV에서 설정 › 리모컨 및 기기 › Remote 앱 및 기기를 열고 그 페이지에 머무르세요.",
    "Tap Pair here, then type the code the Apple TV shows.":
        "여기서 페어링을 탭한 다음 Apple TV에 표시된 코드를 입력하세요.",
    "Apps made for Apple TV are signed with your Apple ID, as on this iPhone, and last 7 days on a free one.":
        "Apple TV용 앱은 이 iPhone에서처럼 사용자의 Apple ID로 서명되며, 무료 Apple ID에서는 7일 동안 쓸 수 있습니다.",
    "SideInstaller hasn't put an app there yet.": "SideInstaller가 아직 그곳에 앱을 넣지 않았습니다.",
    "Install an app": "앱 설치",
    "Install on %@": "%@에 설치",
    "Only apps made for Apple TV (tvOS) run there. They use your Apple ID's App IDs, too.":
        "그곳에서는 Apple TV(tvOS)용 앱만 실행됩니다. 이 앱들도 사용자의 Apple ID에 있는 App ID를 씁니다.",
    "Installed on": "설치된 기기",
    "Sign again": "다시 서명",
    "Delete app": "앱 삭제",
    "Delete %@?": "%@을(를) 삭제할까요?",
    "The app and its data are deleted from the Apple TV.": "앱과 데이터가 Apple TV에서 삭제됩니다.",
    "On Apple TV": "Apple TV에 있는 앱",
    "Minimum tvOS": "최소 tvOS",
    "SideInstaller is busy with your Apple TV. Wait for it to finish, then try again.":
        "SideInstaller가 Apple TV 작업을 하고 있습니다. 끝날 때까지 기다린 다음 다시 시도하세요.",
    "Apple wouldn't register the Apple TV (%@).": "Apple이 Apple TV를 등록하지 않았습니다(%@).",
    "%@ is an Apple TV app. Install it from Tools › Apple TV.":
        "%@은(는) Apple TV 앱입니다. 도구 › Apple TV에서 설치하세요.",

    // MARK: - LiveContainer: its copies, and installing into it

    "It takes no App ID there, and isn't one of a free Apple ID's 3 apps.":
        "그 안에서는 App ID를 쓰지 않으며, 무료 Apple ID의 앱 3개에도 포함되지 않습니다.",
    "Install as": "설치할 이름",
    "LiveContainer2 and 3 open the apps you convert to shared apps in LiveContainer, so two of those can be open at once. Install LiveContainer itself first. Each copy counts as one of the three apps a free Apple ID allows.":
        "LiveContainer2와 3은 LiveContainer에서 공유 앱으로 변환한 앱을 열어 주므로 두 앱을 동시에 열어 둘 수 있습니다. 먼저 LiveContainer를 설치하세요. 사본은 각각 무료 Apple ID가 허용하는 앱 3개 중 하나로 계산됩니다.",
    "Install LiveContainer with this Apple ID first: its copies share its apps.":
        "먼저 이 Apple ID로 LiveContainer를 설치하세요. 사본은 LiveContainer의 앱을 함께 씁니다.",
    "SideInstaller makes copies of LiveContainer with an Apple ID only. Pick yours under Settings › Signing.":
        "SideInstaller는 Apple ID를 쓸 때만 LiveContainer 사본을 만들 수 있습니다. 설정 › 서명에서 사용자의 Apple ID를 선택하세요.",
    "Opening LiveContainer": "LiveContainer 여는 중",
    "LiveContainer has %@ and installs it now.": "LiveContainer가 %@을(를) 받아 지금 설치하고 있습니다.",
    "Waiting for LiveContainer to ask for %@": "LiveContainer가 %@을(를) 요청하기를 기다리는 중",
    "LiveContainer is getting %@": "LiveContainer가 %@을(를) 받는 중",
    "LiveContainer stopped reading the app. Try again.": "LiveContainer가 앱 읽기를 멈췄습니다. 다시 시도하세요.",
    "LiveContainer didn't ask for the app. Open it, close what runs in it, then try again.":
        "LiveContainer가 앱을 요청하지 않았습니다. LiveContainer를 열고 안에서 실행 중인 것을 닫은 다음 다시 시도하세요.",

    // MARK: - Links that add a source

    "Add this source?": "이 소스를 추가할까요?",
    "Its apps, their updates and its news show under Sources. Only add a source you trust: anyone can publish one.":
        "앱과 업데이트, 소식이 소스에 표시됩니다. 소스는 누구나 공개할 수 있으니 신뢰하는 소스만 추가하세요.",
    "That link has no source in it. It needs ?url= followed by the https:// address of the source.":
        "그 링크에는 소스가 없습니다. ?url= 뒤에 소스의 https:// 주소가 와야 합니다.",
    "That link names no app. It needs ?app= followed by the app's bundle ID.":
        "그 링크에는 앱이 지정되어 있지 않습니다. ?app= 뒤에 앱의 번들 ID가 와야 합니다.",

    // MARK: - Sources: news, and their links in and out

    "There's no source link in it.": "소스 링크가 들어 있지 않습니다.",
    "Added %d sources.": "소스 %d개를 추가했습니다.",
    "Added 1 source.": "소스 1개를 추가했습니다.",
    "You already had %d of them.": "그중 %d개는 이미 있습니다.",
    "You already had 1 of them.": "그중 1개는 이미 있습니다.",
    "%d more": "외 %d개",
    "Not added: %@": "추가하지 못함: %@",
    "News": "소식",
    "Show all %d": "%d개 모두 보기",
    "Copy the links": "링크 복사",
    "Save as a file": "파일로 저장",
    "Import sources": "소스 가져오기",
    "Copy a link that adds it": "이 소스를 추가하는 링크 복사",
    "Read this source": "이 소스 읽기",
    "Show its news": "이 소스의 소식 보기",
    "Paste the links of sources, one under the other, or choose a file with them.":
        "소스 링크를 한 줄에 하나씩 붙여넣거나, 링크가 담긴 파일을 선택하세요.",
    "Choose a file": "파일 선택",
    "Show %@": "%@ 보기",
    "Read more": "더 읽기",

    // MARK: - JIT: own scripts and Home Screen icons

    "%@ stopped: %@": "%@ 중지됨: %@",
    "In Settings, tap Profile Downloaded, then Install. After that, the icon for %@ is on the Home Screen.":
        "설정에서 프로파일이 다운로드됨을 탭한 다음 설치를 탭하세요. 그러면 %@ 아이콘이 홈 화면에 생깁니다.",
    "Safari didn't take the profile. Try again, and tap Allow when Safari asks.":
        "Safari가 프로파일을 받지 못했습니다. 다시 시도하고, Safari가 물으면 허용을 탭하세요.",
    "LiveContainer's script": "LiveContainer의 스크립트",
    "%@ isn't a script SideInstaller can keep: a .js file up to 512 KB.":
        "%@은(는) SideInstaller에 보관할 수 있는 스크립트가 아닙니다. 512KB 이하의 .js 파일이어야 합니다.",
    "%@ isn't a script that can run: %@": "%@은(는) 실행할 수 있는 스크립트가 아닙니다: %@",
    "Add to the Home Screen": "홈 화면에 추가",
    "Open Safari": "Safari 열기",
    "An icon that opens %@ with JIT, through SideInstaller. Safari asks about a profile: tap Allow, then Done. Then, in Settings, tap Profile Downloaded and Install.":
        "SideInstaller를 거쳐 %@ 앱을 JIT로 여는 아이콘입니다. Safari가 프로파일에 대해 물으면 허용을 탭한 다음 완료를 탭하세요. 그런 다음 설정에서 프로파일이 다운로드됨과 설치를 탭하세요.",
    "Remove %@?": "%@을(를) 제거할까요?",
    "Apps that use it go back to Auto.": "이 스크립트를 쓰는 앱은 자동으로 돌아갑니다.",
    "Home Screen icon": "홈 화면 아이콘",
    "Your own scripts": "내 스크립트",
    "JIT scripts made for StikDebug (.js). Pick one in the menu under an app's name.":
        "StikDebug용으로 만든 JIT 스크립트(.js)입니다. 앱 이름 아래 메뉴에서 하나를 고르세요.",
    "Import a script": "스크립트 가져오기",
    "With JIT on, as soon as this iPhone's debugger is ready.":
        "JIT를 켜면 이 iPhone의 디버거가 준비되는 대로 열립니다.",

    // MARK: - Mobile Data Mode with Clash Mi

    "No Wi-Fi around? With the free app Clash Mi in place of WireGuard it works on mobile data too: SideInstaller's Settings show how, under Backup connection.":
        "주변에 Wi-Fi가 없나요? WireGuard 대신 무료 앱 Clash Mi를 쓰면 모바일 데이터에서도 됩니다. 방법은 SideInstaller 설정의 예비 연결에 있습니다.",
    "Use mobile data": "모바일 데이터 사용",
    "On mobile data": "모바일 데이터 사용 중",
    "On mobile data, SideInstaller connects with Mobile Data Mode, which needs a VPN that keeps going in Airplane Mode. WireGuard pauses then; the free app Clash Mi doesn't.":
        "모바일 데이터에서는 SideInstaller가 모바일 데이터 모드로 연결하며, 이때 에어플레인 모드에서도 계속 작동하는 VPN이 필요합니다. WireGuard는 그때 멈추지만 무료 앱 Clash Mi는 멈추지 않습니다.",
    "Get Clash Mi from the App Store.": "App Store에서 Clash Mi를 받으세요.",
    "Tap Add to Clash Mi, then Add there.": "Clash Mi에 추가를 탭한 다음 거기서 추가를 탭하세요.",
    "In Clash Mi, pick the profile SideInstaller and connect. Then come back here.":
        "Clash Mi에서 SideInstaller 프로파일을 고르고 연결하세요. 그런 다음 여기로 돌아오세요.",
    "Add to Clash Mi": "Clash Mi에 추가",
    "Waiting for Clash Mi to add the profile…": "Clash Mi가 프로파일을 추가하기를 기다리는 중…",
    "It works on Wi-Fi too. Unlike WireGuard's, this VPN carries all of this iPhone's traffic, which goes on as it is.":
        "Wi-Fi에서도 됩니다. WireGuard의 VPN과 달리 이 VPN은 이 iPhone의 모든 트래픽을 지나가게 하지만, 트래픽은 그대로 전달됩니다.",
    "Clash Mi has the profile. Pick SideInstaller in it and connect.":
        "Clash Mi에 프로파일이 있습니다. 거기서 SideInstaller를 고르고 연결하세요.",
    "Clash Mi isn't installed on this iPhone.": "이 iPhone에 Clash Mi가 설치되어 있지 않습니다.",
    "Clash Mi didn't add the profile. Tap Add to Clash Mi, then Add there.":
        "Clash Mi가 프로파일을 추가하지 않았습니다. Clash Mi에 추가를 탭한 다음 거기서 추가를 탭하세요.",

    // MARK: - Proxy

    "Proxy": "프록시",
    "The proxy can't be reached. Check its address and port.": "프록시에 연결할 수 없습니다. 주소와 포트를 확인하세요.",
    "That isn't a proxy of this kind.": "이 종류의 프록시가 아닙니다.",
    "The proxy refused the user name or password.": "프록시가 사용자 이름 또는 암호를 거부했습니다.",
    "The proxy answers, but the internet can't be reached through it.":
        "프록시는 응답하지만, 프록시를 통해 인터넷에 연결할 수 없습니다.",
    "The proxy didn't answer in time.": "프록시가 제때 응답하지 않았습니다.",
    "The proxy is connected.": "프록시가 연결되었습니다.",
    "The proxy is connected, but %@ doesn't answer through it.":
        "프록시는 연결되었지만, 프록시를 통해 %@에서 응답이 없습니다.",
    "Use the proxy": "프록시 사용",
    "For a network that blocks Apple or GitHub. Signing in, the sources and downloads go through it; installing on this iPhone doesn't.":
        "Apple이나 GitHub를 차단하는 네트워크용입니다. 로그인, 소스, 다운로드는 프록시를 거치지만 이 iPhone에 설치하는 것은 거치지 않습니다.",
    "Address and port": "주소와 포트",
    "User name, if it has one": "사용자 이름(있는 경우)",
    "Password (unchanged)": "암호(변경 없음)",
    "Password, if it has one": "암호(있는 경우)",
    "Connect": "연결",
    "Connecting…": "연결 중…",
    "Type its address and port, such as proxy.example.com:8080.":
        "주소와 포트를 입력하세요. 예: proxy.example.com:8080",
    "Remove the proxy": "프록시 제거",

    // MARK: - About

    "Where taking over App IDs, Apple TV, the Apple Watch and more come from. By barismd, MIT.":
        "App ID 재사용, Apple TV, Apple Watch 등의 출처입니다. barismd 제작, MIT.",
    "How an app gets to the Apple Watch through the iPhone. By AdminZachary, MIT.":
        "iPhone을 거쳐 앱을 Apple Watch에 넣는 방법입니다. AdminZachary 제작, MIT.",

    // MARK: - Certificates iOS refuses, and SideInstaller updating itself

    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. Under Tools › Certificates, revoke the one SideInstaller signs with, then try again: it gets a new one.":
        "iOS에 따르면 이 앱에 서명한 인증서가 더 이상 유효하지 않습니다. 폐기되었거나 만료되었습니다. 도구 › 인증서에서 SideInstaller가 서명에 쓰는 인증서를 폐기한 뒤 다시 시도하세요. 새 인증서를 받습니다.",
    "iOS says your certificate “%@” is no longer valid: it was revoked or has run out. Import another one under Settings › Signing, or pick your Apple ID there.":
        "iOS에 따르면 인증서 “%@”이(가) 더 이상 유효하지 않습니다. 폐기되었거나 만료되었습니다. 설정 › 서명에서 다른 인증서를 가져오거나, 그곳에서 Apple ID를 선택하세요.",
    "This app's provisioning profile is banned (0xe8008024), so the device won't install it. Signing it again probably won't help: sign in with another Apple ID.":
        "이 앱의 프로비저닝 프로파일이 차단되어(0xe8008024) 기기에 설치할 수 없습니다. 다시 서명해도 소용없을 가능성이 큽니다. 다른 Apple ID로 로그인하세요.",
    "Your provisioning profile “%@” is banned (0xe8008024), so iOS won't install apps signed with it. Import another certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "프로비저닝 프로파일 “%@”이(가) 차단되어(0xe8008024) 이 프로파일로 서명한 앱은 iOS에 설치할 수 없습니다. 설정 › 서명에서 다른 인증서와 프로파일을 가져오거나, 그곳에서 Apple ID를 선택하세요.",
    "iOS refused your certificate":
        "iOS가 인증서를 거부했습니다",
    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. If this iPhone's date is wrong, set it right and tap Install again. Otherwise revoke the certificate: SideInstaller gets a new one and the install continues. It can't be undone.":
        "iOS에 따르면 이 앱에 서명한 인증서가 더 이상 유효하지 않습니다. 폐기되었거나 만료되었습니다. 이 iPhone의 날짜가 잘못되었다면 바로잡고 설치를 다시 탭하세요. 그렇지 않으면 인증서를 폐기하세요. SideInstaller가 새 인증서를 받아 설치를 계속합니다. 되돌릴 수 없습니다.",
    "SideInstaller closes when the new version is in place. That's iOS replacing it, not a crash: open it again from the Home Screen.":
        "새 버전이 자리 잡으면 SideInstaller가 닫힙니다. iOS가 교체하는 것이지 충돌이 아닙니다. 홈 화면에서 다시 여세요.",
    "Open it again in a moment.":
        "잠시 후 다시 여세요.",
    "This is the new SideInstaller, version %@. iOS closed the old one to put it in place.":
        "새 SideInstaller, 버전 %@입니다. iOS가 교체하려고 이전 앱을 닫았습니다.",
]

import Foundation

/// Turkish translations, keyed by the English string passed to `L(_:)`. Missing
/// keys fall back to English. Keep `%@`/`%d` placeholders, and leave product and
/// third-party UI names in English.

let turkishStrings: [String: String] = [

    // MARK: - Shared

    "Cancel": "İptal",
    "Copy": "Kopyala",
    "Copy logs": "Günlükleri kopyala",
    "Email": "E-posta",
    "Password": "Parola",
    "Install": "Yükle",
    "Installing": "Yükleniyor",
    "Cancelling": "İptal ediliyor",
    "Installed": "Yüklendi",
    "Something went wrong": "Bir şeyler ters gitti",
    "an app by Frizzle": "Frizzle tarafından bir uygulama",
    "device": "cihaz",

    // MARK: - Welcome

    "I have accepted the": "Kabul ettim:",
    "Start": "Başla",
    // Pre-iOS 27: the pairing file has to be imported

    "You'll need a pairing file": "Bir eşleme dosyasına ihtiyacın olacak",
    "This iPhone runs iOS %@. Only iOS %@ can pair with itself, so you'll have to make a pairing file on a computer — with jitterbugpair or pymobiledevice3 — and import it in the app. SideInstaller walks you through it.":
        "Bu iPhone iOS %@ çalıştırıyor. Yalnızca iOS %@ kendi kendine eşlenebilir, bu yüzden bilgisayarda — jitterbugpair veya pymobiledevice3 ile — bir eşleme dosyası oluşturup uygulamaya içe aktarman gerekir. SideInstaller adım adım gösterir.",

    // iOS 27 runs on this iPhone: recommended at setup

    "Update to iOS %@": "iOS %@ sürümüne güncelle",
    "This iPhone can run iOS %@, where SideInstaller works without a computer: the iPhone pairs with itself, so there's no pairing file to make. Update in Settings › General › Software Update.":
        "Bu iPhone iOS %@ çalıştırabilir; bu sürümde SideInstaller bilgisayarsız çalışır: iPhone kendi kendine eşlenir, böylece eşleme dosyası oluşturman gerekmez. Ayarlar › Genel › Yazılım Güncelleme'den güncelle.",
    "OK": "Tamam",

    // MARK: - Account setup & Settings › Account

    "Sign in with your Apple ID": "Apple kimliğinle oturum aç",
    "Don't worry, these are stored locally": "Merak etme, bunlar yalnızca bu cihazda saklanır",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in.":
        "Bu iPhone'un anahtar zincirinde saklanır ve yalnızca oturum açılırken Apple'a gönderilir.",
    "Continue": "Devam et",
    "Set this up later": "Bunu daha sonra ayarla",
    "Add Apple ID": "Apple kimliği ekle",
    "Edit Apple ID": "Apple kimliğini düzenle",
    "Save": "Kaydet",
    "Enter the password again to save this Apple ID.": "Bu Apple kimliğini kaydetmek için parolayı yeniden gir.",
    "Account": "Hesap",
    "In use": "Kullanımda",
    "The Apple ID can't be changed while an app is being installed or refreshed.":
        "Bir uygulama yüklenirken veya yenilenirken Apple kimliği değiştirilemez.",
    "Edit": "Düzenle",
    "Remove": "Kaldır",
    "No Apple ID saved yet. Add one and SideInstaller will use it for every sign-in.":
        "Henüz kayıtlı Apple kimliği yok. Bir tane ekle; SideInstaller her oturum açışında onu kullanır.",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in. Swipe a row to edit its password or remove it.":
        "Bu iPhone'un anahtar zincirinde saklanır ve yalnızca oturum açılırken Apple'a gönderilir. Parolasını düzenlemek veya silmek için bir satırı kaydır.",
    "Remove this Apple ID?": "Bu Apple kimliği kaldırılsın mı?",
    "“%@” and its saved password will be deleted from this iPhone. Nothing changes on your Apple account.":
        "“%@” ve kayıtlı parolası bu iPhone'dan silinecek. Apple hesabında bir şey değişmez.",
    "This iPhone's keychain refused to store the password (error %d), so it's kept only until SideInstaller quits.":
        "Bu iPhone'un anahtar zinciri parolayı saklamayı reddetti (hata %d), bu yüzden yalnızca SideInstaller kapanana kadar tutulur.",
    "No Apple ID saved. Add one in Settings › Account.":
        "Kayıtlı Apple kimliği yok. Ayarlar › Hesap bölümünden bir tane ekle.",
    "Add your Apple ID": "Apple kimliğini ekle",
    "Open Settings with the gear at the top right.": "Sağ üstteki dişli ile Ayarlar'ı aç.",
    "Under Account, tap “Add Apple ID” and enter your email and password.":
        "Hesap altında “Apple kimliği ekle”ye dokun ve e-posta ile parolanı gir.",

    // MARK: - Tabs, Tools menu & two-factor prompt

    "Tools": "Araçlar",

    // MARK: - Tabs & two-factor prompt

    "Pairing": "Eşleme",
    "Certificates": "Sertifikalar",
    "Two-Factor Code": "İki adımlı doğrulama kodu",
    "6-digit code": "6 haneli kod",
    "Submit": "Gönder",
    "Enter the code Apple just sent to your trusted device.": "Apple'ın az önce güvenilir cihazına gönderdiği kodu gir.",
    "Enter the code Apple texted to %@.": "Apple'ın %@ numarasına gönderdiği kodu gir.",
    "Enter the code Apple texted to your phone.": "Apple'ın telefonuna mesajla gönderdiği kodu gir.",
    "Apple is calling %@. Enter the code you hear.": "Apple %@ numarasını arıyor. Duyduğun kodu gir.",
    "Apple is calling your phone. Enter the code you hear.": "Apple telefonunu arıyor. Duyduğun kodu gir.",
    "Choose how Apple should send your verification code.": "Apple'ın doğrulama kodunu nasıl göndereceğini seç.",
    "Choose How to Get a Code": "Kodu nasıl alacağını seç",
    "Verify": "Doğrula",
    "Didn't get it?": "Gelmedi mi?",
    "Send a new code to my devices": "Cihazlarıma yeni kod gönder",
    "Text me a new code": "Bana yeni kod kısa mesajla gönder",
    "Call me again": "Beni yeniden ara",
    "Send a code to my Apple devices": "Apple cihazlarıma kod gönder",
    "Text %@": "%@ numarasına mesaj gönder",
    "Call %@": "%@ numarasını ara",
    "Checking the code…": "Kod kontrol ediliyor…",
    "Requesting a new code…": "Yeni kod isteniyor…",
    "Sending a code to your devices…": "Cihazlarına kod gönderiliyor…",
    "Texting a code to %@…": "%@ numarasına kod mesajı gönderiliyor…",
    "Calling %@…": "%@ aranıyor…",

    // MARK: - Install tab

    "Update available": "Güncelleme mevcut",
    "SideInstaller %@ is available — you're on %@.": "SideInstaller %@ mevcut — sen %@ sürümündesin.",
    "Get the latest version": "En son sürümü al",

    // Release notes (About, the update banner's "What's new")

    "Release notes": "Sürüm notları",
    "What changed in each version, from GitHub.": "GitHub'dan, her sürümde nelerin değiştiği.",
    "New": "Yeni",
    "No notes for this version.": "Bu sürüm için not yok.",
    "View on GitHub": "GitHub'da görüntüle",
    "Open on GitHub": "GitHub'da aç",
    "Couldn't load the release notes. Check your connection and try again.":
        "Sürüm notları yüklenemedi. Bağlantını kontrol edip tekrar dene.",
    "GitHub is limiting requests from this network. Try again in a few minutes.":
        "GitHub bu ağdan gelen istekleri sınırlıyor. Birkaç dakika sonra tekrar dene.",

    "From the website": "Web sitesinden",
    "Sign it with your Apple ID": "Apple kimliğinle imzala",
    "Install it in LiveContainer": "LiveContainer'a yükle",
    "LiveContainer isn't installed on this iPhone.": "Bu iPhone'da LiveContainer yüklü değil.",
    "Release": "Sürüm",
    "Reinstall": "Yeniden yükle",
    "Install %@": "%@ yükle",
    "Custom .ipa": "Özel .ipa",
    "Import .ipa": ".ipa içe aktar",
    "Importing…": "İçe aktarılıyor…",
    "Replace": "Değiştir",
    "or": "veya",
    "Paste a download link": "Bir indirme bağlantısı yapıştır",
    "SideInstaller recognizes this as %@ and sets it up just like its own download.":
        "SideInstaller bunu %@ olarak tanır ve kendi indirmesi gibi kurar.",
    "Downloading… %d%%": "İndiriliyor… %%%d",
    "Downloading… %@": "İndiriliyor… %@",
    "iOS %@ required": "iOS %@ gerekli",
    "This iPhone runs iOS %@, which SideInstaller can't install on. Update to iOS %@ or later in Settings › General › Software Update.":
        "Bu iPhone iOS %@ çalıştırıyor; SideInstaller buna yükleme yapamaz. Ayarlar › Genel › Yazılım Güncelleme'den iOS %@ veya sonrasına güncelle.",
    "Pairing code": "Eşleme kodu",
    "Type this into the prompt in Settings.": "Bunu Ayarlar'daki istem alanına yaz.",
    "Install stopped": "Yükleme durdu",
    "Close": "Kapat",
    "Yes": "Evet",
    "No": "Hayır",
    "Closing this popup will end the process. Are you sure?": "Bu pencereyi kapatmak işlemi sonlandırır. Emin misin?",
    "Cancel the install?": "Yükleme iptal edilsin mi?",
    "Success: last steps": "Başarılı: son adımlar",
    "Action needed": "İşlem gerekli",
    "Step %@ of %@": "Adım %@ / %@",
    "Show all steps": "Tüm adımları göster",
    "Show fewer steps": "Daha az adım göster",

    // MARK: - LocalDevVPN

    "LocalDevVPN isn't connected. Connect it, then try again.": "LocalDevVPN bağlı değil. Bağlan, sonra yeniden dene.",

    // MARK: - Install steps

    "Check the connection": "Bağlantıyı denetle",
    "Get pairing file": "Eşleme dosyasını al",
    "Open the device link": "Cihaz bağlantısını aç",
    "Sign in to Apple ID": "Apple kimliği ile oturum aç",
    "Download %@": "%@ indir",
    "Use your imported IPA": "İçe aktardığın IPA'yı kullan",
    "Use a custom .ipa instead": "Bunun yerine özel bir .ipa kullan",
    "Pick an .ipa to install.": "Yüklenecek .ipa dosyasını seç.",
    "Signed with the Apple ID and installed as it is, without a pairing file.": "Apple kimliğiyle imzalanır ve eşleme dosyası olmadan olduğu gibi yüklenir.",
    "Open %@.": "%@ uygulamasını aç.",
    "Sign the app": "Uygulamayı imzala",
    "Finish setup": "Kurulumu bitir",

    // MARK: - Pairing tab

    "Pairing file ready": "Eşleme dosyası hazır",
    "No pairing file": "Eşleme dosyası yok",
    "Pairing file": "Eşleme dosyası",
    "Pairing…": "Eşleniyor…",
    "Regenerate": "Yeniden oluştur",
    "Generate pairing file": "Eşleme dosyası oluştur",
    "Export pairing file": "Eşleme dosyasını dışa aktar",
    "Pair in Settings": "Ayarlar'da eşle",
    "Install into an app": "Bir uygulamaya yükle",
    "Scanning": "Taranıyor",
    "Rescan apps": "Uygulamaları yeniden tara",
    "Scan installed apps": "Yüklü uygulamaları tara",
    "%d supported app installed": "%d desteklenen uygulama yüklü",
    "%d supported apps installed": "%d desteklenen uygulama yüklü",
    "No supported apps found": "Desteklenen uygulama bulunamadı",
    "Install an app like SideStore, StikDebug, or Feather first, then rescan.":
        "Önce SideStore, StikDebug veya Feather gibi bir uygulama yükle, sonra yeniden tara.",
    "Install pairing": "Eşlemeyi yükle",
    "Pairing file ready. You can export it or install it into an app below.":
        "Eşleme dosyası hazır. Aşağıdan dışa aktarabilir veya bir uygulamaya yükleyebilirsin.",
    "Pairing file installed into %@.": "Eşleme dosyası %@ içine yüklendi.",
    "Install pairing into all apps": "Eşlemeyi tüm uygulamalara yükle",
    "Installing into all apps": "Tüm uygulamalara yükleniyor",
    "Pairing file installed into all %d apps.": "Eşleme dosyası tüm %d uygulamaya yüklendi.",
    "Couldn't write into %@.": "%@ içine yazılamadı.",
    "Couldn't write into %@. The pairing file went into %@.":
        "%@ içine yazılamadı. Eşleme dosyası %@ içine yüklendi.",
    "The %@ record isn't a plist dictionary.": "%@ kaydı bir plist sözlüğü değil.",
    // Importing a pairing file (required below iOS 27, under Advanced from 27)

    "Import pairing file": "Eşleme dosyasını içe aktar",
    "How do I make one?": "Nasıl oluştururum?",
    "(Optional)": "(İsteğe bağlı)",
    "imported pairing file": "içe aktarılmış eşleme dosyası",
    "No pairing file yet — tap “Import pairing file” first.":
        "Henüz eşleme dosyası yok — önce “Eşleme dosyasını içe aktar”a dokun.",
    "Pairing file missing — import it first.": "Eşleme dosyası eksik — önce içe aktar.",
    "%@ isn't a pairing file. Pick the file your computer made — a .mobiledevicepairing or .plist holding this iPhone's pair record.":
        "%@ bir eşleme dosyası değil. Bilgisayarının oluşturduğu dosyayı seç — bu iPhone'un eşleme kaydını tutan .mobiledevicepairing veya .plist.",
    "iOS %@ can't create its own pairing file — that needs iOS %@. Import one made on a computer under “Pairing file”, then try again.":
        "iOS %@ kendi eşleme dosyasını oluşturamaz — bunun için iOS %@ gerekir. “Eşleme dosyası” altında bilgisayarda yapılmış birini içe aktar, sonra yeniden dene.",

    // MARK: - Pairing service status

    "not paired": "eşlenmedi",
    "connected": "bağlı",
    "requesting Local Network…": "Yerel Ağ izni isteniyor…",
    "Local Network denied": "Yerel Ağ reddedildi",
    "waiting for device…": "cihaz bekleniyor…",
    "advertising — open Settings › Privacy & Security › Developer Mode":
        "duyuruluyor — Ayarlar › Gizlilik ve Güvenlik › Geliştirici Modu'nu aç",
    "enter PIN %@ in Settings": "Ayarlar'da PIN %@ gir",
    "paired: %@ (%dB)": "eşlendi: %@ (%dB)",
    "failed: empty pairing file": "başarısız: boş eşleme dosyası",
    "failed: %@": "başarısız: %@",
    "Pairing is already in progress.": "Eşleme zaten sürüyor.",
    "Local Network permission is off. Enable it in Settings › SideInstaller › Local Network, then try again.":
        "Yerel Ağ izni kapalı. Ayarlar › SideInstaller › Yerel Ağ'dan aç, sonra yeniden dene.",
    "Pairing produced an empty file. Make sure you approved the pairing request, then try again.":
        "Eşleme boş bir dosya üretti. Eşleme isteğini onayladığından emin ol, sonra yeniden dene.",

    // MARK: - Certificates tab

    "Revoke this certificate?": "Bu sertifika iptal edilsin mi?",
    "Revoke": "İptal et",
    "Revoking": "İptal ediliyor",
    "“%@” will be revoked. Apps already signed with it will stop launching on every device. This can't be undone.":
        "“%@” iptal edilecek. Bununla imzalanmış uygulamalar her cihazda açılmayı bırakır. Bu geri alınamaz.",
    "Refreshing": "Yenileniyor",
    "Signing in": "Oturum açılıyor",
    "Refresh": "Yenile",
    "Load certificates": "Sertifikaları yükle",
    "%d certificate(s)": "%d sertifika",
    "No certificates": "Sertifika yok",
    "This Apple ID has no development certificates to revoke.":
        "Bu Apple kimliğinin iptal edilecek geliştirici sertifikası yok.",
    "Expired": "Süresi dolmuş",
    "Expires %@": "Bitiş %@",
    "Unnamed certificate": "Adsız sertifika",
    "This certificate has no serial number, so it can't be revoked.":
        "Bu sertifikanın seri numarası yok, bu yüzden iptal edilemez.",
    // Export: the certificate SideInstaller signs with, as a .p12

    "This certificate has no serial number, so it can't be exported.":
        "Bu sertifikanın seri numarası yok, bu yüzden dışa aktarılamaz.",
    "Only the certificate SideInstaller signs with can be exported: the private key of any other stays on the device that asked Apple for it.":
        "Yalnızca SideInstaller'ın imzaladığı sertifika dışa aktarılabilir: diğerlerinin özel anahtarı, Apple'dan onu isteyen cihazda kalır.",
    "Couldn't export the certificate: %@": "Sertifika dışa aktarılamadı: %@",
    "Export certificate": "Sertifikayı dışa aktar",
    "Password (optional)": "Parola (isteğe bağlı)",
    "Export": "Dışa aktar",
    "Exporting": "Dışa aktarılıyor",
    "Saves this certificate and its private key as a .p12 file, for another signing app or a computer to sign with. Choose a password, which you'll need to import the file, or leave it empty: signing apps import it without one, but a Mac won't. Keep the file to yourself.":
        "Bu sertifikayı ve özel anahtarını .p12 dosyası olarak kaydeder; başka bir imzalama uygulaması veya bilgisayar bununla imzalayabilir. Dosyayı içe aktarmak için gerekecek bir parola seç veya boş bırak: imzalama uygulamaları parolasız içe aktarır, Mac ise aktarmaz. Dosyayı kendine sakla.",
    "SideInstaller can export only the certificate it signs with, and none of these is it: a certificate's private key stays on the device that asked Apple for it.":
        "SideInstaller yalnızca imzaladığı sertifikayı dışa aktarabilir ve bunların hiçbiri o değil: bir sertifikanın özel anahtarı, Apple'dan onu isteyen cihazda kalır.",
    "SideInstaller signs with this one": "SideInstaller bununla imzalıyor",
    "SideInstaller itself is signed with this one": "SideInstaller'ın kendisi bununla imzalanmış",

    // MARK: - SideStore's certificate (sidestore://certificate)

    "Use SideStore's certificate": "SideStore'un sertifikasını kullan",
    "Checking the certificate": "Sertifika kontrol ediliyor",
    "SideStore opens and sends back its certificate. SideInstaller then signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideStore açılır ve sertifikasını geri gönderir. SideInstaller da onunla imzalar; böylece ücretsiz bir Apple kimliğinde iki uygulama birbirinin sertifikasını iptal etmek zorunda kalmaz.",
    "Apple won't issue a second signing certificate for this Apple ID. If you're signed in to SideStore with it, SideInstaller can sign with SideStore's certificate too, and nothing is revoked. Otherwise, revoke the one it has: the install then continues, but it can't be undone.":
        "Apple bu Apple kimliği için ikinci bir imzalama sertifikası vermez. SideStore'da bu Apple kimliğiyle oturum açtıysan SideInstaller de SideStore'un sertifikasıyla imzalayabilir ve hiçbir şey iptal edilmez. Açmadıysan zaten olanı iptal et: yükleme sürer, ama bu geri alınamaz.",
    "If you're signed in to SideStore with this Apple ID, tap “Use SideStore's certificate” above: SideInstaller signs with that one too, and nothing is revoked.":
        "SideStore'da bu Apple kimliğiyle oturum açtıysan yukarıda “SideStore'un sertifikasını kullan”a dokun: SideInstaller de onunla imzalar ve hiçbir şey iptal edilmez.",
    "SideInstaller signs with “%@” from now on. Nothing was revoked, so the apps already signed with it keep working.":
        "SideInstaller bundan sonra “%@” ile imzalıyor. Hiçbir şey iptal edilmedi, bu yüzden zaten bununla imzalanmış uygulamalar çalışmaya devam eder.",
    "SideInstaller already signs with “%@”.": "SideInstaller zaten “%@” ile imzalıyor.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (SideStore may be signed in with a different one). Nothing was changed.":
        "Bu sertifika bu Apple kimliğine ait değil: iptal edilmiş veya başka bir Apple kimliğine ait (SideStore farklı bir hesapla oturum açmış olabilir). Hiçbir şey değişmedi.",
    "The certificate siboot left isn't one of this Apple ID's: it has been revoked, or siboot signed in with another Apple ID. Nothing was changed.":
        "siboot'un bıraktığı sertifika bu Apple kimliğine ait değil: iptal edilmiş veya siboot başka bir Apple kimliğiyle oturum açmış. Hiçbir şey değişmedi.",
    "The certificate siboot left couldn't be opened with the password it left. Nothing was changed. Install SideInstaller again with siboot to sign with the same certificate.":
        "siboot'un bıraktığı sertifika, onunla bıraktığı parolayla açılamadı. Hiçbir şey değişmedi. Aynı sertifikayla imzalamak için SideInstaller'ı siboot ile yeniden yükle.",
    "Couldn't use that certificate: %@": "Bu sertifika kullanılamadı: %@",
    "SideStore isn't installed on this iPhone, so there's no certificate to get from it.":
        "Bu iPhone'da SideStore yüklü değil, bu yüzden ondan alınacak sertifika yok.",
    "SideStore didn't send its certificate. If you haven't signed in to SideStore yet, it has none: sign in there with this Apple ID, then try again.":
        "SideStore sertifikasını göndermedi. SideStore'da henüz oturum açmadıysan sertifikası yoktur: orada bu Apple kimliğiyle oturum aç, sonra yeniden dene.",
    "Inside LiveContainer, SideStore can't send its certificate back to SideInstaller, and LiveContainer doesn't hold one yet. In LiveContainer's Settings, tap “Import Certificate From SideStore” (sign in to SideStore first if it has no certificate), then try again here.":
        "LiveContainer içinde SideStore sertifikasını SideInstaller'a geri gönderemez ve LiveContainer henüz bir tane tutmuyor. LiveContainer'ın Ayarlar sekmesinde “Sertifikayı SideStore'dan içe aktar”a dokun (sertifikası yoksa önce SideStore'da oturum aç), sonra burada yeniden dene.",
    "The certificate LiveContainer holds for SideStore isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed. If SideStore has made a new one since, tap “Refresh Certificate from SideStore” in LiveContainer's Settings, then try again here.":
        "LiveContainer'ın SideStore için tuttuğu sertifika bu Apple kimliğine ait değil: iptal edilmiş veya başka bir Apple kimliğine ait. Hiçbir şey değiştirilmedi. SideStore o zamandan beri yeni bir tane oluşturduysa LiveContainer'ın Ayarlar sekmesinde “Sertifikayı SideStore'dan yenile”ye dokun, sonra burada yeniden dene.",
    "SideInstaller takes SideStore's certificate from LiveContainer and signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideInstaller, SideStore'un sertifikasını LiveContainer'dan alır ve onunla da imzalar; böylece ücretsiz bir Apple kimliğinde iki uygulama birbirininkini iptal etmek zorunda kalmaz.",
    "Sign with this certificate?": "Bu sertifika ile imzalansın mı?",
    "A link sent SideInstaller a signing certificate. Only use it if you asked for one: SideInstaller will sign apps with it from now on, in place of its own. It's used only if it's one of your Apple ID's certificates.":
        "Bir bağlantı SideInstaller'a bir imzalama sertifikası gönderdi. Yalnızca sen istediysen kullan: SideInstaller bundan sonra kendi sertifikası yerine bununla uygulamaları imzalayacak. Yalnızca Apple kimliğinin sertifikalarından biri ise kullanılır.",
    "Use it": "Kullan",
    "That link was meant to carry a signing certificate, but what it holds can't be read.":
        "Bu bağlantı bir imzalama sertifikası taşıyacaktı, ancak içeriği okunamıyor.",

    // MARK: - Location tab

    "Location spoofing": "Konum taklidi",
    "Not simulating": "Simüle edilmiyor",
    "Simulated": "Simüle edildi",
    "Pick a place": "Bir yer seç",
    "Search for a place": "Yer ara",
    "Nothing found for “%@”.": "“%@” için bir şey bulunamadı.",
    "Set location": "Konumu ayarla",
    "Downloading the developer disk image… %d%%": "Geliştirici disk görüntüsü indiriliyor… %%%d",
    "Setting": "Ayarlanıyor",
    "Reset to real location": "Gerçek konuma sıfırla",
    "Some apps can tell": "Bazı uygulamalar anlar",
    "iOS marks a location set this way as simulated, and any app that asks can see that. Attendance apps, banks and some games may refuse it. SideInstaller can't hide the mark: to use one of them, reset to the real location first, then open it again.":
        "iOS bu şekilde ayarlanan konumu simüle edilmiş olarak işaretler ve bunu soran her uygulama görebilir. Mesai takip uygulamaları, bankalar ve bazı oyunlar bu konumu reddedebilir. SideInstaller bu işareti gizleyemez: bunlardan birini kullanmak için önce gerçek konuma sıfırla, sonra uygulamayı yeniden aç.",
    "Location set to %@.": "Konum %@ olarak ayarlandı.",
    "Location reset. The device is using its own again.": "Konum sıfırlandı. Cihaz yine kendi konumunu kullanıyor.",
    "That isn't a valid coordinate.": "Bu geçerli bir koordinat değil.",
    "Location session closed — set it up again.": "Konum oturumu kapandı — yeniden ayarla.",
    "Downloading %@ failed (HTTP %d).": "%@ indirme başarısız (HTTP %d).",
    "Couldn't build the download URL for %@.": "%@ için indirme adresi oluşturulamadı.",
    // Location › saved places and GPX routes.

    "Saved places": "Kayıtlı yerler",
    "Save this place": "Bu yeri kaydet",
    "Rename this place": "Bu yeri yeniden adlandır",
    "Rename": "Yeniden adlandır",
    "Name": "Ad",
    "Show on map": "Haritada göster",
    "Tap Save under the map to keep the spot under the pin. Tapping a saved place sets it straight away.":
        "İğnenin altındaki yeri saklamak için haritanın altındaki Kaydet'e dokun. Kayıtlı bir yere dokunmak hemen uygular.",
    "Play a GPX route": "GPX rotası oynat",
    "Import a GPX, KML or GeoJSON file, or a list of coordinates, and the device moves along it at the speed you pick, then stays at its last point.":
        "GPX, KML veya GeoJSON dosyası ya da bir koordinat listesi içe aktar; cihaz seçtiğin hızda rota boyunca hareket eder, sonra son noktada kalır.",
    "Import GPX file": "GPX dosyasını içe aktar",
    "Couldn't read %@ as a GPX file.": "%@ bir GPX dosyası olarak okunamadı.",
    "Couldn't read %@ as a route. Import a GPX, KML or GeoJSON file, or one with a latitude and longitude on each line.":
        "%@ bir rota olarak okunamadı. GPX, KML veya GeoJSON dosyası ya da her satırında bir enlem ve boylam olan bir dosya içe aktar.",
    "%@ has no track, route or waypoints in it.": "%@ içinde iz, rota veya yol noktası yok.",
    "As recorded": "Kayıtlı hızda",
    "Walk": "Yürüme",
    "Cycle": "Bisiklet",
    "Drive": "Araba",
    "Speed": "Hız",
    "Play route": "Rotayı oynat",
    "Playing route · %d%%": "Rota oynatılıyor · %%%d",
    "Route paused · %d%%": "Rota duraklatıldı · %%%d",
    "Pause": "Duraklat",
    "Resume": "Sürdür",
    "At the end": "Sonunda",
    "Stay there": "Orada kal",
    "Start again": "Baştan başla",
    "Go back to the real location": "Gerçek konuma dön",
    "Stop here": "Burada dur",
    "%@ of %@": "%@ / %@",
    "Route finished. The device stays at its last point.": "Rota bitti. Cihaz son noktada kalır.",
    "Route stopped. The device stays where it got to.": "Rota durduruldu. Cihaz ulaştığı yerde kalır.",
    "Route playback stopped: %@": "Rota oynatma durdu: %@",
    // Location › planned routes (OpenStreetMap).

    "Add stop": "Durak ekle",
    "Add as stop": "Durak olarak ekle",
    "Plan a route": "Rota planla",
    "Travel by": "Ulaşım",
    "Goes along each street at its speed limit, from OpenStreetMap. A street without one mapped gets the usual limit for its kind of road.":
        "OpenStreetMap'ten her caddede hız sınırında ilerler. Haritalanmamış bir cadde, yol türünün olağan sınırını alır.",
    "Rides streets and paths a bike can take, at a cycling pace.":
        "Bisikletin gidebileceği cadde ve yollarda bisiklet temposunda ilerler.",
    "Walks streets and paths at a walking pace.": "Cadde ve yollarda yürüme temposunda ilerler.",
    "Start where the device is": "Cihazın olduğu yerden başla",
    "Move the map so the pin is on a place, then tap Add stop. Add as many as you like: the route goes to each in order.":
        "İğne bir yerin üstüne gelsin diye haritayı kaydır, sonra Durak ekle'ye dokun. İstediğin kadar ekle: rota sırayla her birine gider.",
    "The device's location": "Cihazın konumu",
    "Stop %d": "Durak %d",
    "Clear stops": "Durakları temizle",
    "Move up": "Yukarı taşı",
    "Move down": "Aşağı taşı",
    "Find route": "Rota bul",
    "Finding route": "Rota bulunuyor",
    "Add one more stop to plan a route.": "Rota planlamak için bir durak daha ekle.",
    "Routes from OpenStreetMap, © OpenStreetMap contributors":
        "Rotalar OpenStreetMap'ten, © OpenStreetMap katkıda bulunanlar",
    "Speed limits are mapped for all of it.": "Hız sınırlarının tümü haritalanmış.",
    "Speed limits are mapped for %d%% of it; the rest is estimated.":
        "Hız sınırlarının %%%d kadarı haritalanmış; geri kalanı tahmini.",
    "Average %@": "Ortalama %@",
    "Speed limit %@": "Hız sınırı %@",
    "No speed limit · going %@": "Hız sınırı yok · %@ ile gidiliyor",
    "No limit mapped · going %@": "Haritalanmış sınır yok · %@ ile gidiliyor",
    "Going %@": "%@ ile gidiliyor",
    "No street name": "Sokak adı yok",
    "Estimated speed limit %@": "Tahmini hız sınırı %@",
    "No speed limit": "Hız sınırı yok",
    "No route found between these stops. Move them onto roads or paths, or travel another way.":
        "Bu duraklar arasında rota bulunamadı. Onları yol veya patikaya taşı veya başka bir ulaşım seç.",
    "A stop is too far from any road or path. Move it closer and try again.":
        "Bir durak herhangi bir yol veya patikadan çok uzak. Daha yakına taşı ve yeniden dene.",
    "Too many stops for the route server. Take some out and try again.":
        "Rota sunucusu için çok fazla durak. Bazılarını çıkar ve yeniden dene.",
    "That route is too long for the route server. Make it shorter, or split it up.":
        "Bu rota rota sunucusu için çok uzun. Kısalt veya böl.",
    "The route server is busy. Try again in a minute.": "Rota sunucusu meşgul. Bir dakika sonra yeniden dene.",
    "The route server couldn't plan this route (%@).": "Rota sunucusu bu rotayı planlayamadı (%@).",

    // MARK: - Entitlements tab

    "Entitlements": "Yetkiler",
    "Load apps": "Uygulamaları yükle",
    "%d App ID": "%d App ID",
    "%d App IDs": "%d App ID",
    "No App IDs": "App ID yok",
    "This Apple ID hasn't registered any apps yet. Install something with SideInstaller first, then come back.":
        "Bu Apple kimliği henüz hiç uygulama kaydetmemiş. Önce SideInstaller ile bir şey yükle, sonra dön.",
    "Memory and performance": "Bellek ve performans",
    "Other free capabilities": "Diğer ücretsiz yetenekler",
    "Beta": "Beta",
    "Recommended": "Önerilen",
    "Select all": "Tümünü seç",
    "None": "Hiçbiri",
    "Value|None": "Yok",
    "Enable %d selected": "Seçilenleri etkinleştir (%d)",
    "Asking Apple": "Apple'a soruluyor",
    "%d of %d enabled": "%d / %d etkin",
    "Install the app again for these to take effect.": "Bunların geçerli olması için uygulamayı yeniden yükle.",

    // MARK: - Sideloaded apps tab

    "Sideloaded apps": "Yan yüklenen uygulamalar",
    "Reading the device": "Cihaz okunuyor",
    // Refresh all: signing the installed apps again.

    "iOS %@ isn't supported — SideInstaller needs iOS %@ or later.":
        "iOS %@ desteklenmiyor — SideInstaller iOS %@ veya sonrasını ister.",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). Under Tools › Certificates, use SideStore's certificate or revoke that one, then refresh again.":
        "Apple bu Apple kimliği için imzalama sertifikası vermiyor: zaten bir tane olduğunu bildiriyor (hata 7460). Araçlar › Sertifikalar altında SideStore'un sertifikasını kullan veya onu iptal et, sonra yeniden yenile.",
    "An install is already running. Wait for it to finish, then refresh.":
        "Bir yükleme zaten sürüyor. Bitmesini bekle, sonra yenile.",
    "Getting ready": "Hazırlanıyor",
    "Stopping after this app": "Bu uygulamadan sonra duruluyor",
    "Refreshing %@": "%@ yenileniyor",
    "Signed by team %@, not the one you're signed in as — refreshing it here would install a second copy.":
        "%@ ekibi tarafından imzalanmış, oturum açtığın ekip değil — burada yenilemek ikinci bir kopya yükler.",
    "Refreshed. Its seven days start again now.": "Yenilendi. Yedi günü şimdi yeniden başlar.",
    "Nothing was refreshed.": "Hiçbir şey yenilenmedi.",
    "Refreshed %d of %d apps.": "%d / %d uygulama yenilendi.",
    "Refresh all apps?": "Tüm uygulamalar yenilensin mi?",
    "Refresh all": "Tümünü yenile",
    "My apps|Refresh": "Yenile",
    "%@ will be signed again with your Apple ID and installed over the copy on this device. It keeps its data, and its seven days start over.":
        "%@ Apple kimliğinle yeniden imzalanıp bu cihazdaki kopyanın üzerine yüklenecek. Verileri korunur ve yedi günü yeniden başlar.",
    "%d apps will be signed again with your Apple ID and installed over the copies on this device. They keep their data, and their seven days start over.":
        "%d uygulama Apple kimliğinle yeniden imzalanıp bu cihazdaki kopyaların üzerine yüklenecek. Verileri korunur ve yedi günleri yeniden başlar.",
    "%@ will get a new provisioning profile from Apple, so its seven days start over. If that isn't enough, it's signed and installed again. It keeps its data.":
        "%@ Apple'dan yeni bir sağlama profili alacak ve yedi günü yeniden başlayacak. Bu yetmezse yeniden imzalanıp yüklenir. Verileri korunur.",
    "%d apps will get new provisioning profiles from Apple, so their seven days start over. Where that isn't enough, the app is signed and installed again. They keep their data.":
        "%d uygulama Apple'dan yeni sağlama profilleri alacak ve yedi günleri yeniden başlayacak. Bunun yetmediği uygulama yeniden imzalanıp yüklenir. Verileri korunur.",
    "%@ will be signed again with your certificate and installed over the copy on this device. It keeps its data.":
        "%@ sertifikanla yeniden imzalanıp bu cihazdaki kopyanın üzerine yüklenecek. Verileri korunur.",
    "%d apps will be signed again with your certificate and installed over the copies on this device. They keep their data.":
        "%d uygulama sertifikanla yeniden imzalanıp bu cihazdaki kopyaların üzerine yüklenecek. Verileri korunur.",
    "%d app can be refreshed from this page.":
        "%d uygulama bu sayfadan yenilenebilir.",
    "%d apps can be refreshed from this page.":
        "%d uygulama bu sayfadan yenilenebilir.",
    "Reload": "Yeniden yükle",
    "Waiting": "Bekliyor",
    "In progress": "Devam ediyor",
    "Failed": "Başarısız",
    "%d app here has no IPA in SideInstaller, so it can't be refreshed from this page. Refresh it in whatever installed it, or import its .ipa first.":
        "Buradaki %d uygulamanın SideInstaller'da IPA'sı yok, bu yüzden bu sayfadan yenilenemez. Onu yükleyen uygulamada yenile veya önce .ipa dosyasını içe aktar.",
    "%d apps here have no IPA in SideInstaller, so they can't be refreshed from this page. Refresh them in whatever installed them, or import their .ipa first.":
        "Buradaki %d uygulamanın SideInstaller'da IPA'sı yok, bu yüzden bu sayfadan yenilenemez. Onları yükleyen uygulamada yenile veya önce .ipa dosyalarını içe aktar.",
    "%d app": "%d uygulama",
    "%d apps": "%d uygulama",
    "%d app needs refreshing": "%d uygulamanın yenilenmesi gerekiyor",
    "%d apps need refreshing": "%d uygulamanın yenilenmesi gerekiyor",
    "No sideloaded apps": "Yan yüklenen uygulama yok",
    "Nothing on this device was installed with a provisioning profile. App Store apps don't expire, so they aren't listed here.":
        "Bu cihazda hiçbir şey sağlama profiliyle yüklenmemiş. App Store uygulamalarının süresi dolmaz, bu yüzden burada listelenmezler.",
    "No matching profile": "Eşleşen profil yok",
    "Expires today": "Bugün doluyor",
    "Expires tomorrow": "Yarın doluyor",
    "Expires in %d days — %@": "%d gün içinde doluyor — %@",
    "Expired %@": "Süresi doldu %@",
    "Unused profiles": "Kullanılmayan profiller",
    "Issued to App IDs no installed app is running on, by whichever app or service signed them. iOS keeps each until it runs out.":
        "Yüklü hiçbir uygulamanın çalışmadığı App ID'lere, onları imzalayan uygulama ya da hizmet tarafından verilmiş. iOS her birini süresi dolana kadar tutar.",
    "Older profiles": "Eski profiller",
    "Bundle identifier": "Paket tanımlayıcı",
    "App ID": "App ID",
    "Version": "Sürüm",
    "Profile name": "Profil adı",
    "Team": "Ekip",
    "Team ID": "Ekip kimliği",
    "Issued": "Verildi",
    "Profile UUID": "Profil UUID'si",
    "Capabilities": "Yetenekler",
    "Wildcard App ID — it covers any bundle id under it, and can't carry app-specific capabilities.":
        "Joker App ID — altındaki herhangi bir paket kimliğini kapsar ve uygulamaya özel yetenekler taşıyamaz.",
    "The device has no provisioning profile for this App ID. The app may already have stopped launching — install it again to fix that.":
        "Cihazda bu App ID için sağlama profili yok. Uygulama zaten açılmayı bırakmış olabilir — düzeltmek için yeniden yükle.",

    // MARK: - Side by Side tool

    // The tool's name is left in English everywhere, as SideStore's is.

    "Side by Side": "Side by Side",
    "Pair with their iPhone": "Diğer iPhone ile eşle",
    "Sign in to their Apple ID": "iPhone sahibinin Apple kimliğiyle oturum aç",
    "Download SideInstaller": "SideInstaller'ı indir",
    "Install on their iPhone": "Diğer iPhone'a yükle",
    "The iPhone that paired was this one. Pair from their iPhone's Settings instead. To install on this iPhone, use the Install tab.":
        "Eşlenen iPhone bu iPhone'du. Bunun yerine diğer iPhone'un Ayarlar'ından eşle. Bu iPhone'a yüklemek için Yükle sekmesini kullan.",
    "Enter the Apple ID to sign with, and its password.": "İmzalamak için Apple kimliğini ve parolasını gir.",
    "Wi-Fi is off. Both iPhones have to be on the same Wi-Fi network for this to work.":
        "Wi-Fi kapalı. Bunun çalışması için her iki iPhone'un da aynı Wi-Fi ağında olması gerekir.",
    "The release download wasn't an IPA. GitHub may be returning an error page, so try again in a minute.":
        "İndirilen sürüm bir IPA değildi. GitHub bir hata sayfası döndürüyor olabilir, bir dakika sonra yeniden dene.",
    "Couldn't download the latest SideInstaller release: %@": "En son SideInstaller sürümü indirilemedi: %@",
    "No SideInstaller IPA downloaded.": "SideInstaller IPA indirilmedi.",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). One has to be revoked first. Use the Certificates tool if this is the Apple ID saved in Settings › Account, or developer.apple.com signed in as it otherwise.":
        "Apple bu Apple kimliği için imzalama sertifikası vermiyor: zaten bir tane olduğunu bildiriyor (hata 7460). Önce birinin iptal edilmesi gerekir. Bu Ayarlar › Hesap'ta kayıtlı Apple kimliğiyse Sertifikalar aracıyla; değilse developer.apple.com'da o hesapla oturum açarak.",
    "Apple wouldn't register their iPhone with this Apple ID's developer team, so it won't issue a provisioning profile. %@":
        "Apple diğer iPhone'u bu Apple kimliğinin geliştirici ekibine kaydetmedi, bu yüzden sağlama profili vermiyor. %@",
    "No pair record for their iPhone.": "Diğer iPhone için eşleme kaydı yok.",
    "The link to their iPhone dropped. Start again.": "Diğer iPhone ile bağlantı koptu. Yeniden başla.",
    "Set up someone else's iPhone": "Başkasının iPhone'unu kur",
    "Same Wi-Fi network": "Aynı Wi-Fi ağı",
    "Their iPhone needs iOS %@ — SideInstaller pairs itself once it's installed, and nothing older can.":
        "Diğer iPhone'da iOS %@ gerekir — SideInstaller yüklendikten sonra kendini eşler, daha eski bir sürüm bunu yapamaz.",
    "Apple ID to sign with": "İmzalamak için Apple kimliği",
    "Tip: Use the iPhone/iPad owner's Apple account credentials": "İpucu: iPhone/iPad sahibinin Apple hesap bilgilerini kullan",
    "Use my saved Apple ID instead": "Bunun yerine kayıtlı Apple kimliğimi kullan",
    "Steps": "Adımlar",
    "Waiting for them to pair in Settings…": "Diğer iPhone'un Ayarlar'da eşlenmesi bekleniyor…",
    "Waiting for them to enter the code…": "Diğer iPhone'da kodun girilmesi bekleniyor…",
    "Pair their iPhone in Settings": "Diğer iPhone'u Ayarlar'da eşle",
    "Their iPhone won't ask by itself. Pairing starts from its Settings.":
        "Diğer iPhone kendiliğinden sormaz. Eşleme onun Ayarlar'ından başlar.",
    "On their iPhone, open Settings › Privacy & Security › Developer Mode.":
        "Diğer iPhone'da Ayarlar › Gizlilik ve Güvenlik › Geliştirici Modu'nu aç.",
    "Tap “Pair with %@”.": "“%@ ile eşle”ye dokun.",
    "Enter their iPhone’s passcode if it asks for it.": "Sorarsa diğer iPhone'un parolasını gir.",
    "Type the code that appears here into the prompt on their iPhone.":
        "Burada görünen kodu diğer iPhone'daki istem alanına yaz.",
    "Type this into the prompt on their iPhone.": "Bunu diğer iPhone'daki istem alanına yaz.",
    "SideInstaller is already waiting for an iPhone to pair with it, from the Install tab, the Pairing page, or an earlier attempt here. Finish that pairing, or close and reopen SideInstaller, then try again.":
        "SideInstaller zaten bir iPhone'un eşlenmesini bekliyor: Yükle sekmesinden, Eşleme sayfasından veya buradaki önceki bir denemeden. O eşlemeyi bitir veya SideInstaller'ı kapatıp aç, sonra yeniden dene.",
    "Pairing with their iPhone didn't finish: %@": "Diğer iPhone ile eşleme tamamlanmadı: %@",
    "Their iPhone at %@ refused the connection. It only accepts one while Developer Mode is on, and iOS asks to confirm Developer Mode again after every restart: on their iPhone, turn it on under Settings › Privacy & Security › Developer Mode, then try again.":
        "%@ adresindeki diğer iPhone bağlantıyı reddetti. Yalnızca Geliştirici Modu açıkken bağlantı kabul eder ve iOS her yeniden başlatmadan sonra Geliştirici Modu'nu yeniden onaylatır: diğer iPhone'da Ayarlar › Gizlilik ve Güvenlik › Geliştirici Modu'ndan aç, sonra yeniden dene.",
    "Couldn't reach their iPhone at %@. Check that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "Diğer iPhone'a %@ adresinden ulaşılamadı. İki iPhone'un aynı Wi-Fi ağında olduğunu ve bu iPhone'un Ayarlar'ında SideInstaller için Yerel Ağ'ın açık olduğunu kontrol et. Misafir ve genel ağlar cihazların birbirine ulaşmasını sıkça engeller.",
    "The link to their iPhone didn't come up: %@": "Diğer iPhone ile bağlantı kurulamadı: %@",
    "%d%% downloaded": "%%%d indirildi",
    "%d%% uploaded": "%%%d yüklendi",
    "Start the install": "Yüklemeyi başlat",
    "Install again": "Yeniden yükle",
    "Clear their details": "Diğer iPhone'un bilgilerini temizle",
    "This iPhone is still paired with theirs. Clearing forgets it.":
        "Bu iPhone hâlâ diğer iPhone ile eşli. Temizlersen bu eşleme unutulur.",
    "Last step: they trust %@": "Son adım: diğer iPhone'da %@ için güven",
    "On their iPhone: Settings › General › VPN & Device Management.":
        "Diğer iPhone'da: Ayarlar › Genel › VPN ve Aygıt Yönetimi.",
    "Tap the Apple ID under “Developer App”, then tap Trust.":
        "“Geliştirici Uygulaması” altındaki Apple kimliğine dokun, sonra Güven'e dokun.",

    // MARK: - Side by Side, step by step

    "Couldn't download %@: %@": "%@ indirilemedi: %@",
    "Their iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. They need to delete one, then you can try again.":
        "Diğer iPhone'da ücretsiz Apple kimliğiyle imzalanmış üç uygulama var — iOS'un izin verdiği en fazla, süresi dolmuşlar dahil. Birinin silinmesi gerekiyor, sonra yeniden deneyebilirsin.",
    "%@ is on their iPhone, but its pairing file couldn't be added (%@). Run Side by Side again, or import a pairing file in %@.":
        "%@ diğer iPhone'da, ancak eşleme dosyası eklenemedi (%@). Side by Side'ı yeniden çalıştır veya %@ içinde bir eşleme dosyasını içe aktar.",
    "Get started": "Başla",
    "What should go on their iPhone?": "Diğer iPhone'a ne yüklensin?",
    "Pick one. You can come back for another one later.":
        "Birini seç. Başka biri için sonra geri gelebilirsin.",
    "Which Apple ID signs it?": "Hangi Apple kimliği imzalasın?",
    "The app is signed with it, and needs it again every 7 days to keep opening. Use the iPhone owner's.":
        "Uygulama bununla imzalanır ve açılmaya devam etmesi için her 7 günde bir yeniden gerekir. iPhone sahibininkini kullan.",
    "Their Apple ID": "iPhone sahibinin Apple kimliği",
    "Recommended: they keep their apps signed with it.":
        "Önerilen: iPhone sahibi uygulamalarını bununla imzalı tutar.",
    "My Apple ID": "Benim Apple kimliğim",
    "Only if you'll keep their apps signed yourself: they won't have this Apple ID's password.":
        "Yalnızca uygulamalarını sen imzalı tutacaksan: iPhone sahibi bu Apple kimliğinin parolasını bilmeyecek.",
    "Used for this install only, and never saved.":
        "Yalnızca bu yükleme için kullanılır ve hiç kaydedilmez.",
    "Apple may send a code to their devices, so keep their iPhone close.":
        "Apple, iPhone sahibinin cihazlarına bir kod gönderebilir, bu yüzden diğer iPhone'u yanında tut.",
    "Get their iPhone ready": "Diğer iPhone'u hazırla",
    "Do this on their iPhone, then start.": "Bunu diğer iPhone'da yap, sonra başla.",
    "Connect their iPhone to the same Wi-Fi network as this one.":
        "Diğer iPhone'u bununla aynı Wi-Fi ağına bağla.",
    "Turn on Developer Mode under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "Ayarlar › Gizlilik ve Güvenlik › Geliştirici Modu'ndan Geliştirici Modu'nu aç ve yeniden başlatmadan sonra onayla.",
    "Unlock their iPhone and keep it next to this one.":
        "Diğer iPhone'un kilidini aç ve onu bu iPhone'un yanında tut.",
    "Installing %@ on their iPhone": "%@ diğer iPhone'a yükleniyor",
    "Waiting for their iPhone…": "Diğer iPhone bekleniyor…",
    "Looking for their iPhone…": "Diğer iPhone aranıyor…",
    "Handing over the pairing file…": "Eşleme dosyası aktarılıyor…",
    "Change details": "Ayrıntıları değiştir",
    "%@ is on their iPhone": "%@ diğer iPhone'da",
    "Finish on their iPhone": "Diğer iPhone'da bitir",
    "This iPhone no longer keeps a pairing with theirs.":
        "Bu iPhone artık diğer iPhone ile eşleme tutmuyor.",
    "Install another app": "Başka bir uygulama yükle",
    "Open SideStore and sign in with the same Apple ID. Its pairing file is already in place.":
        "SideStore'u aç ve aynı Apple kimliğiyle oturum aç. Eşleme dosyası zaten yerinde.",
    "Open LiveContainer, go to its Settings tab, and tap “Import Certificate From SideStore”.":
        "LiveContainer'ı aç, Ayarlar sekmesine git ve “Sertifikayı SideStore'dan içe aktar”a dokun.",

    // MARK: - Settings

    "Settings": "Ayarlar",
    "Done": "Tamam",
    "Language": "Dil",
    "App language": "Uygulama dili",
    "Main color": "Ana renk",
    "Secondary color": "İkincil renk",
    "Cards, popups and quiet buttons use a dark shade of it.": "Kartlar, açılır pencereler ve ikincil düğmeler bu rengin koyu bir tonunu kullanır.",
    "Custom": "Özel",
    "Hex code": "Onaltılık kod",
    "Blue": "Mavi",
    "Purple": "Mor",
    "Pink": "Pembe",
    "Red": "Kırmızı",
    "Orange": "Turuncu",
    "Yellow": "Sarı",
    "Green": "Yeşil",
    "Teal": "Turkuaz",
    "Sounds": "Sesler",
    "Sound effects": "Ses efektleri",
    "Auto": "Otomatik",
    // The Tunnel section: starting LocalDevVPN from here.

    "Something at %@:%d refused the connection, so the tunnel is carrying traffic — the device just isn't listening on its pairing port. That port only opens while Developer Mode is on, and iOS asks for it again after every restart: turn it on under Settings › Privacy & Security › Developer Mode, then try again. If it's already on, pair this iPhone again under “Pairing file”.":
        "%@:%d adresindeki bir şey bağlantıyı reddetti; tünel trafik taşıyor — cihaz yalnızca eşleme bağlantı noktasında dinlemiyor. Bu bağlantı noktası yalnızca Geliştirici Modu açıkken açılır ve iOS her yeniden başlatmadan sonra yeniden ister: Ayarlar › Gizlilik ve Güvenlik › Geliştirici Modu'ndan aç, sonra yeniden dene. Zaten açıksa “Eşleme dosyası” altında bu iPhone'u yeniden eşle.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port: Developer Mode is off. Turn it on under Settings › Privacy & Security › Developer Mode (the iPhone restarts), then try again.":
        "%@:%d adresindeki bir şey bağlantıyı reddetti; yani tünel trafik taşıyor, ama bu iPhone eşleme bağlantı noktasını dinlemiyor: Geliştirici Modu kapalı. Ayarlar › Gizlilik ve Güvenlik › Geliştirici Modu'ndan aç (iPhone yeniden başlar), sonra yeniden dene.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port, although Developer Mode is on. Pair this iPhone again under “Pairing file”, then try again. If it still fails, restart the iPhone.":
        "%@:%d adresindeki bir şey bağlantıyı reddetti; yani tünel trafik taşıyor, ama Geliştirici Modu açık olduğu hâlde bu iPhone eşleme bağlantı noktasını dinlemiyor. “Eşleme dosyası” altında bu iPhone'u yeniden eşle, sonra yeniden dene. Yine olmazsa iPhone'u yeniden başlat.",
    "Start LocalDevVPN when needed": "Gerektiğinde LocalDevVPN'i başlat",
    "Start LocalDevVPN now": "LocalDevVPN'i şimdi başlat",
    "Downloaded IPAs": "İndirilen IPA'lar",
    "%@ used": "%@ kullanıldı",
    "imported": "içe aktarıldı",
    "No downloaded IPAs. Ones you install from the Install tab are cached here.":
        "İndirilmiş IPA yok. Yükle sekmesinden yüklediklerin burada önbelleğe alınır.",
    "Downloaded %@": "İndirildi: %@",
    "Added %@": "Eklendi: %@",
    "Delete this download?": "Bu indirme silinsin mi?",
    "Delete": "Sil",
    "“%@” (%@) will be removed. You can download it again any time from the Install tab.":
        "“%@” (%@) kaldırılacak. Yükle sekmesinden istediğin zaman yeniden indirebilirsin.",
    "“%@” (%@) will be removed. SideInstaller can still refresh an app installed from it with a new provisioning profile, but can't sign the app again without this file.":
        "“%@” (%@) kaldırılacak. SideInstaller bu dosyadan yüklenen bir uygulamayı yeni bir sağlama profiliyle yenilemeye devam edebilir, ama bu dosya olmadan onu yeniden imzalayamaz.",
    "Couldn't delete %@: %@": "%@ silinemedi: %@",
    "Server": "Sunucu",
    "Custom…": "Özel…",
    "Server URL": "Sunucu URL",
    "Anisette Server": "Anisette sunucusu",
    "Starts with %@": "%@ ile başlar",
    "Auto starts with the server that signed in last, then tries the others, the ones most likely to work first.":
        "Otomatik, en son oturum açılan sunucuyla başlar, sonra diğerlerini dener; önce çalışması en olası olanları dener.",
    "Only this server is tried. If it fails, so does sign-in: choose Auto to have SideInstaller try the others.":
        "Yalnızca bu sunucu denenir. Başarısız olursa oturum açma da başarısız olur: diğerlerini denemesi için Otomatik'i seç.",
    "Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let SideInstaller try the others when one fails.":
        "Yalnızca Ayarlar › Anisette sunucusu'nda seçilen sunucu denendi. Biri başarısız olunca SideInstaller'ın diğerlerini denemesi için orada Otomatik'i seç.",
    "Apple refused the sign-in before checking your password (error -29004, “possible environment mismatch”). It isn't about your Apple ID or your password: Apple didn't accept the device details the anisette server sent. Try again later, pick another server in Settings › Anisette Server, or check for a SideInstaller update.":
        "Apple, parolanı denetlemeden önce girişi reddetti (hata -29004, “possible environment mismatch”). Sorun Apple ID'nde ya da parolanda değil: Apple, anisette sunucusunun gönderdiği cihaz bilgilerini kabul etmedi. Daha sonra yeniden dene, Ayarlar › Anisette sunucusu'nda başka bir sunucu seç ya da SideInstaller güncellemesi olup olmadığına bak.",
    "Device IP": "Cihaz IP",
    "Advanced": "Gelişmiş",
    "Refresh with profiles only": "Yalnızca profillerle yenile",
    "A refresh installs only a new provisioning profile, which saves space and time. When the new profile can't replace the old one, the app is signed and installed again as usual.":
        "Yenileme yalnızca yeni bir sağlama profili yükler; bu da yerden ve zamandan tasarruf sağlar. Yeni profil eskisinin yerini alamıyorsa uygulama her zamanki gibi yeniden imzalanıp yüklenir.",
    "Refresh links run without asking": "Yenileme bağlantıları sormadan çalışsın",
    "A sideinstaller://refresh link then starts Refresh all as soon as it's opened, so a Shortcuts automation can run it with nobody there. Links that install or import something still ask first.":
        "Açıkken bir sideinstaller://refresh bağlantısı açılır açılmaz Tümünü yenile'yi başlatır; böylece bir Kestirmeler otomasyonu onu başında kimse yokken çalıştırabilir. Bir şey yükleyen veya içe aktaran bağlantılar yine önce sorar.",
    "A link asked SideInstaller to refresh every app it can, as Refresh all does. The apps keep their data. To let these links run without asking, for an automation, turn on Settings › Advanced › Refresh links run without asking.":
        "Bir bağlantı, SideInstaller'dan yenileyebildiği tüm uygulamaları Tümünü yenile gibi yenilemesini istedi. Uygulamalar verilerini korur. Bu bağlantıların bir otomasyon için sormadan çalışması için Ayarlar › Gelişmiş › Yenileme bağlantıları sormadan çalışsın seçeneğini aç.",
    "Clear": "Temizle",
    "Activity Log (%d)": "Etkinlik günlüğü (%d)",
    "Verbose logging": "Ayrıntılı günlük",
    "Adds the messages exchanged with iOS to the log, for tracking down a connection problem. Leave it off otherwise, as they quickly fill the log.":
        "Bir bağlantı sorununu bulmak için iOS ile alınıp verilen mesajları günlüğe ekler. Günlüğü hızla doldurdukları için diğer zamanlarda kapalı bırak.",
    // Settings › Developer Mode: AMFI requests over the device link.

    "Developer Mode": "Geliştirici Modu",
    "Show Developer Mode in Settings": "Ayarlar'da Geliştirici Modu'nu göster",
    "Turn on Developer Mode": "Geliştirici Modu'nu aç",
    "Asking this iPhone…": "Bu iPhone'a soruluyor…",
    "Both need a link to this iPhone that already works: LocalDevVPN plus a pairing file, such as one imported on iOS 17.4 to 26. On iOS 27 the link itself needs Developer Mode, so they can't bring back a missing option there.":
        "İkisi de bu iPhone'a zaten çalışan bir bağlantı ister: LocalDevVPN artı bir eşleme dosyası (örneğin iOS 17.4–26'da içe aktarılmış biri). iOS 27'de bağlantının kendisi Geliştirici Modu ister; bu yüzden orada eksik bir seçeneği geri getiremezler.",
    "Turn on Developer Mode?": "Geliştirici Modu açılsın mı?",
    "Turn On and Restart": "Aç ve yeniden başlat",
    "This iPhone restarts right away. Once you unlock it, tap Turn On in the alert that appears. iOS allows this only while the iPhone has no passcode.":
        "Bu iPhone hemen yeniden başlar. Kilit açtıktan sonra görünen uyarıda Aç'a dokun. iOS bunu yalnızca iPhone'da parola yokken izin verir.",
    "Developer Mode is already on.": "Geliştirici Modu zaten açık.",
    "Developer Mode now shows under Settings › Privacy & Security, near the bottom. Turn it on there, and iOS restarts to finish.":
        "Geliştirici Modu artık Ayarlar › Gizlilik ve Güvenlik'te, altlara doğru görünür. Oradan aç; bitirmek için iOS yeniden başlar.",
    "Developer Mode is set to turn on, and this iPhone restarts now. Once you unlock it, tap Turn On.":
        "Geliştirici Modu açılmaya ayarlandı ve bu iPhone şimdi yeniden başlıyor. Kilidi açınca Aç'a dokun.",
    "An install is already running. Wait for it to finish, then try again.":
        "Bir yükleme zaten sürüyor. Bitmesini bekle, sonra yeniden dene.",
    "iOS turns Developer Mode on from here only while this iPhone has no passcode. Tap “Show Developer Mode in Settings” and turn it on there instead.":
        "iOS, Geliştirici Modu'nu buradan yalnızca bu iPhone'da parola yokken açar. Bunun yerine “Ayarlar'da Geliştirici Modu'nu göster”e dokunup oradan aç.",
    "This iPhone didn't take the Developer Mode request: %@": "Bu iPhone Geliştirici Modu isteğini kabul etmedi: %@",

    // MARK: - Release channels & downloads

    "Stable": "Kararlı",
    "Nightly": "Gecelik",
    // Version picker (Advanced)

    "%@ version": "%@ sürümü",
    "Latest": "En son",
    "Latest (%@)": "En son (%@)",
    "Couldn't load the other versions: %@": "Diğer sürümler yüklenemedi: %@",
    "Try again": "Yeniden dene",
    "couldn't find the IPA in the %@ %@ release": "%@ %@ sürümünde IPA bulunamadı",
    "%@ has no %@ release right now": "%@ için şu anda %@ sürüm yok",
    "bad asset URL": "geçersiz varlık adresi",
    "GitHub is rate-limiting this network — it isn't blocked, and the limit clears itself. Try again %@.":
        "GitHub bu ağa hız sınırı uyguluyor — engellenmiş değil ve sınır kendiliğinden kalkar. %@ yeniden dene.",
    "GitHub answered HTTP %d%@": "GitHub HTTP %d%@ yanıtladı",
    "GitHub isn't serving %@ right now — the repository has been taken down, moved or made private, so there's nothing to download. Nothing is wrong with this iPhone or its network.":
        "GitHub şu anda %@ deposunu sunmuyor — depo kaldırılmış, taşınmış veya gizli yapılmış, bu yüzden indirilecek bir şey yok. Bu iPhone'da veya ağında bir sorun yok.",
    "couldn't reach GitHub: %@": "GitHub'a ulaşılamadı: %@",
    "GitHub's answer wasn't release information (%@) — something on this network may have replaced it.":
        "GitHub'ın yanıtı sürüm bilgisi değildi (%@) — bu ağdaki bir şey onu değiştirmiş olabilir.",
    "what downloaded as %@ isn't an IPA — something on this network returned a page instead, or the transfer stopped partway.":
        "%@ olarak inen şey bir IPA değil — bu ağda bir sayfa döndü veya aktarım yarıda kaldı.",
    "that link answered HTTP %d — it isn't a direct download, or it needs a sign-in.":
        "bu bağlantı HTTP %d yanıtı verdi — doğrudan indirme değil ya da oturum açmayı gerektiriyor.",
    "GitHub has no build of %@'s %@ branch to download right now.":
        "GitHub'da şu an %@ dalının %@ derlemesi indirilecek durumda değil.",
    "couldn't download %@ through nightly.link, which passes on GitHub's builds: %@":
        "GitHub derlemelerini ileten nightly.link üzerinden %@ indirilemedi: %@",
    "the %@ build that arrived isn't the file GitHub recorded, so it isn't installed. Try again later.":
        "Gelen %@ derlemesi GitHub'ın kaydettiği dosya değil, bu yüzden yüklenmedi. Daha sonra yeniden dene.",

    // MARK: - Engine failures

    "Two-factor verification was cancelled.": "İki adımlı doğrulama iptal edildi.",
    "Incorrect Apple ID or password. Check your Apple Account email and password, then try again.":
        "Yanlış Apple kimliği veya parola. Apple Hesabı e-posta ve parolanı kontrol et, sonra yeniden dene.",
    "Apple ID sign-in failed on %@. Error: %@": "%@ üzerinde Apple kimliği oturum açma başarısız. Hata: %@",
    "Apple ID sign-in failed on %@. Error via %@: %@":
        "%@ üzerinde Apple kimliği oturum açma başarısız. %@ üzerinden hata: %@",
    "Apple's sign-in server refused the request (HTTP 503). It isn't your password or the anisette server, so trying more servers won't help. Try again later, or update SideInstaller.":
        "Apple'ın oturum açma sunucusu isteği reddetti (HTTP 503). Parolan veya anisette sunucusu değil; daha fazla sunucu denemek yardımcı olmaz. Daha sonra yeniden dene veya SideInstaller'ı güncelle.",
    "“%@” makes its anisette data with Apple's Android library, and Apple now refuses to finish signing in through those servers (error -80046), after your password and code. In Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "“%@” anisette verisini Apple'ın Android kütüphanesiyle üretir ve Apple artık bu sunucular üzerinden oturum açmayı tamamlamayı reddediyor (hata -80046), parola ve kodundan sonra. Ayarlar › Anisette sunucusu'nda Otomatik veya “SideStore (New)” gibi bir Mac sunucusu seç.",
    "Apple refused to finish signing in (error -80046), even through a Mac anisette server, the kind it still accepted. Try again later, or check for a SideInstaller update.":
        "Apple oturum açmayı tamamlamayı reddetti (hata -80046), hâlâ kabul ettiği türden bir Mac anisette sunucusu üzerinden bile. Daha sonra yeniden dene veya SideInstaller güncellemesi kontrol et.",
    "Apple refused to finish signing in through “%@” (error -80046). It now only accepts sign-ins through anisette servers on its macOS library: in Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "Apple, “%@” üzerinden oturum açmayı tamamlamayı reddetti (hata -80046). Artık yalnızca macOS kütüphanesindeki anisette sunucuları üzerinden oturum açmayı kabul ediyor: Ayarlar › Anisette sunucusu'nda Otomatik veya “SideStore (New)” gibi bir Mac sunucusu seç.",
    "Apple won't send a code by text or call to this sign-in, so it was sent to your Apple devices.":
        "Apple bu oturum açma için kodu mesaj veya aramayla göndermiyor; bu yüzden Apple cihazlarına gönderildi.",
    "Apple didn't confirm sending a code to your Apple devices. If one arrived, enter it; if not, try another way.":
        "Apple, Apple cihazlarına kod gönderdiğini doğrulamadı. Biri geldiyse gir; gelmediyse başka bir yol dene.",
    "SideInstaller can't reach Apple's sign-in server (gsa.apple.com), though this iPhone has an internet connection. Something is blocking it: a firewall, a DNS filter or ad blocker, Screen Time content restrictions, or another VPN app. Turn it off or try another network, then try again.":
        "Bu iPhone internete bağlı olsa da SideInstaller Apple'ın oturum açma sunucusuna (gsa.apple.com) ulaşamıyor. Bir şey engelliyor: güvenlik duvarı, DNS filtresi veya reklam engelleyici, Ekran Süresi içerik kısıtlamaları veya başka bir VPN uygulaması. Kapat veya başka ağ dene, sonra yeniden dene.",
    "SideInstaller can't reach Apple: Cellular Data is turned off for it. Turn SideInstaller on in Settings › Cellular, or join a Wi-Fi network with internet access, then try again.":
        "SideInstaller Apple'a ulaşamıyor: Hücresel Veri kapalı. Ayarlar › Hücresel'de SideInstaller'ı aç veya interneti olan bir Wi-Fi ağına bağlan, sonra yeniden dene.",
    "SideInstaller can't reach Apple: iOS isn't letting it use Wi-Fi. In Settings › Apps › SideInstaller › Wireless Data, choose WLAN & Cellular Data, then try again.":
        "SideInstaller Apple'a ulaşamıyor: iOS Wi-Fi kullanmasına izin vermiyor. Ayarlar › Uygulamalar › SideInstaller › Kablosuz Veri'de WLAN ve Hücresel Veri'yi seç, sonra yeniden dene.",
    "SideInstaller can't reach Apple: a VPN set to carry all traffic is disconnected, so iOS is holding traffic back. Reconnect it, or turn off its kill switch or Connect On Demand, then try again.":
        "SideInstaller Apple'a ulaşamıyor: tüm trafiği taşıyan bir VPN bağlantısı kesik; iOS trafiği tutuyor. Yeniden bağlan veya kill switch / İstek Üzerine Bağlan'ı kapat, sonra yeniden dene.",
    "SideInstaller can't reach Apple: this iPhone has no internet connection. Connect to Wi-Fi or turn on cellular data, then try again.":
        "SideInstaller Apple'a ulaşamıyor: bu iPhone'un internet bağlantısı yok. Wi-Fi'ye bağlan veya hücresel veriyi aç, sonra yeniden dene.",
    "Apple is temporarily limiting sign-ins for this Apple ID or network (HTTP 429). Trying other servers won't help, and every attempt can extend the wait, so leave it a while before signing in again.":
        "Apple bu Apple kimliği veya ağ için oturum açmaları geçici olarak sınırlıyor (HTTP 429). Diğer sunucuları denemek yardımcı olmaz ve her deneme beklemeyi uzatabilir; yeniden oturum açmadan önce bir süre bekle.",
    "Apple turned this sign-in down before checking the password (error -20970). Check that the Apple ID's email address has no typo. If it's right, the cause is most likely on Apple's side: a new password or more attempts won't help, and too many attempts can lock the account. Try again later.":
        "Apple bu oturum açma isteğini parolayı kontrol etmeden reddetti (hata -20970). Apple kimliğinin e-posta adresinde yazım hatası olmadığını kontrol et. Adres doğruysa sorun büyük olasılıkla Apple tarafında: parolayı değiştirmek veya tekrar tekrar denemek işe yaramaz, çok fazla deneme de hesabı kilitleyebilir. Daha sonra yeniden dene.",
    "If you're sure the password is right, Apple may be limiting sign-in attempts: wait a while before trying again.":
        "Parolanın doğru olduğundan eminsen Apple oturum açma denemelerini sınırlıyor olabilir: yeniden denemeden önce bir süre bekle.",
    "Apple has locked this Apple Account for security reasons (error -20209), so every sign-in fails until it's unlocked. Reset its password at iforgot.apple.com, then sign in again with the new password.":
        "Apple güvenlik nedeniyle bu Apple Hesabını kilitledi (hata -20209); kilit açılana kadar her oturum açma başarısız olur. Parolasını iforgot.apple.com'da sıfırla, sonra yeni parolayla yeniden oturum aç.",
    "the anisette server": "anisette sunucusu",
    "all %d anisette servers": "tüm %d anisette sunucusu",
    "%d anisette servers (%d skipped)": "%d anisette sunucusu (%d atlandı)",
    "Not signed in.": "Oturum açılmadı.",
    "No SideStore IPA downloaded.": "SideStore IPA indirilmedi.",
    "Signing failed: %@": "İmzalama başarısız: %@",
    "SideInstaller lost the connection to Apple while signing the app. Nothing is wrong with the app or your Apple ID: check the internet connection, then try again. On mobile data, Wi-Fi is more reliable.":
        "SideInstaller, uygulamayı imzalarken Apple ile bağlantıyı kaybetti. Uygulamada ya da Apple ID'nde sorun yok: internet bağlantısını denetle, sonra yeniden dene. Mobil veride Wi-Fi daha güvenilirdir.",
    "No signed bundle to install.": "Yüklenecek imzalı paket yok.",
    "Device link dropped — reconnect.": "Cihaz bağlantısı koptu — yeniden bağlan.",
    "Pairing didn't finish — no pairing file yet.": "Eşleme bitmedi — henüz eşleme dosyası yok.",
    "Pairing file missing — pairing must run first.": "Eşleme dosyası eksik — önce eşleme yapılmalı.",
    "Pairing file missing — generate it first.": "Eşleme dosyası eksik — önce oluştur.",
    "No pairing file yet — tap “Generate pairing file” first.":
        "Henüz eşleme dosyası yok — önce “Eşleme dosyası oluştur”a dokun.",
    "%@ isn't installed yet — install must run first.": "%@ henüz yüklü değil — önce yükleme çalışmalı.",
    "%@ isn't a valid IPA — the download it came from probably returned an error page, or the copy stopped partway. Replace it and tap Install again.":
        "%@ geçerli bir IPA değil — indiği kaynak muhtemelen hata sayfası döndü veya kopya yarıda kaldı. Değiştir ve Yükle'ye yeniden dokun.",
    "%@ isn't an IPA. Pick the .ipa file itself — if it looks right, the download may have saved an error page instead, or stopped partway.":
        "%@ bir IPA değil. .ipa dosyasının kendisini seç — doğru görünüyorsa indirme hata sayfası kaydetmiş veya yarıda kalmış olabilir.",
    "No IPA imported yet. Tap “Import .ipa” and pick one.":
        "Henüz IPA içe aktarılmadı. “.ipa içe aktar”a dokun ve bir tane seç.",
    "Couldn't import %@: %@": "%@ içe aktarılamadı: %@",
    "That isn't a link SideInstaller can download. Paste the whole https:// address the .ipa downloads from.":
        "Bu, SideInstaller'ın indirebileceği bir bağlantı değil. .ipa'nın indirildiği tam https:// adresini yapıştır.",
    "That link didn't return an IPA. It has to download the file itself — a page that only links to the .ipa, or one that asks you to sign in first, arrives here as a web page.":
        "Bu bağlantı bir IPA döndürmedi. Dosyanın kendisini indirmesi gerekir — yalnızca .ipa'ya bağlantı veren ya da önce oturum açmanı isteyen bir sayfa buraya web sayfası olarak gelir.",
    "Couldn't download that link: %@": "Bu bağlantı indirilemedi: %@",
    "there's nothing to download for a custom IPA — import one first":
        "özel IPA için indirilecek bir şey yok — önce bir tane içe aktar",
    "your app": "uygulaman",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists, or that a request for one is still pending (error 7460). SideInstaller couldn't reuse the certificate that's already there, so it stopped instead of replacing it. See the steps above.":
        "Apple bu Apple kimliği için imzalama sertifikası vermiyor: zaten bir tane olduğunu veya isteğin hâlâ beklemede olduğunu bildiriyor (hata 7460). SideInstaller oradaki sertifikayı yeniden kullanamadı, bu yüzden değiştirmek yerine durdu. Yukarıdaki adımlara bak.",
    " (UDID %@)": " (UDID %@)",
    "Couldn't register this iPhone%@ with your Apple ID's developer team, so Apple won't issue a provisioning profile. %@ — see the steps above.":
        "Bu iPhone%@ Apple kimliğinin geliştirici ekibine kaydedilemedi; Apple sağlama profili vermiyor. %@ — yukarıdaki adımlara bak.",
    "Then come back here — this continues automatically.": "Sonra buraya dön — bu otomatik devam eder.",
    "Import an .ipa first": "Önce bir .ipa içe aktar",
    "Tap “Import .ipa” above and pick the file — it can live anywhere the Files app can reach, including iCloud Drive or a USB drive.":
        "Yukarıda “.ipa içe aktar”a dokun ve dosyayı seç — Dosyalar uygulamasının erişebildiği her yerde olabilir; iCloud Drive veya USB sürücü dahil.",
    "Or paste a direct download link under that button, and SideInstaller fetches the .ipa itself.":
        "Veya o düğmenin altında doğrudan indirme bağlantısı yapıştır; SideInstaller .ipa'yı kendisi alır.",
    "Or open the Files app, press and hold the .ipa, tap Share, and pick SideInstaller — that hands the file over without the picker.":
        "Veya Dosyalar uygulamasını aç, .ipa'ya basılı tut, Paylaş'a dokun ve SideInstaller'ı seç — seçici olmadan dosyayı iletir.",
    "Or copy it into Files › On My iPhone › SideInstaller, where SideInstaller also finds it.":
        "Veya Dosyalar › iPhone'umda › SideInstaller'a kopyala; SideInstaller orada da bulur.",
    "This is the way in where GitHub is blocked: fetch the IPA on any device, bring it over, and install it here.":
        "GitHub'ın engellendiği yerlerde yol bu: IPA'yı herhangi bir cihazda indir, buraya getir ve buradan yükle.",
    "Bring the .ipa yourself": ".ipa'yı kendin getir",
    "%@ can't be downloaded while its GitHub repository is offline. The other apps still install as usual.":
        "%@, GitHub deposu çevrimdışıyken indirilemez. Diğer uygulamalar her zamanki gibi yüklenir.",
    "To install it anyway, get its .ipa from somewhere you trust, name it %@, and copy it into Files › On My iPhone › SideInstaller.":
        "Yine de yüklemek için .ipa'sını güvendiğin bir yerden al, adını %@ koy ve Dosyalar › iPhone'umda › SideInstaller'a kopyala.",
    "Then tap Install again — SideInstaller uses your file instead of downloading one.":
        "Sonra Yükle'ye yeniden dokun — SideInstaller indirmek yerine senin dosyanı kullanır.",
    "Tap “Get the .ipa” below and save the file, or download it on another device and bring it over.":
        "Aşağıda “.ipa'yı al”a dokunup dosyayı kaydet veya başka cihazda indirip buraya getir.",
    "Back in SideInstaller, pick Custom .ipa under Install, tap “Import .ipa” and choose the file. SideInstaller recognizes %@ and sets it up just like its own download.":
        "SideInstaller'a dön, Yükle altında Özel .ipa'yı seç, “.ipa içe aktar”a dokun ve dosyayı seç. SideInstaller %@ olarak tanır ve kendi indirmesi gibi kurar.",
    "Get the .ipa": ".ipa'yı al",
    "That code didn't match": "Kod eşleşmedi",
    "Tap “Pair with SideInstaller” again for a new code.":
        "Yeni bir kod için “SideInstaller ile eşle”ye yeniden dokun.",
    "In Settings, tap “Pair with SideInstaller” again.":
        "Ayarlar'da “SideInstaller ile eşle”ye yeniden dokun.",
    "Type the new 6-digit code SideInstaller shows you. It isn’t your iPhone’s passcode, and the old code no longer works.":
        "SideInstaller'ın gösterdiği 6 haneli yeni kodu yaz. Bu, iPhone'unun parolası değildir ve eski kod artık geçersizdir.",
    "Pair this iPhone in Settings": "Bu iPhone'u Ayarlar'da eşle",
    "Open the Settings app, then go to Privacy & Security › Developer Mode.":
        "Ayarlar uygulamasını aç, sonra Gizlilik ve Güvenlik › Geliştirici Modu'na git.",
    "Tap “Pair with SideInstaller”.": "“SideInstaller ile eşle”ye dokun.",
    "Enter your iPhone’s passcode if it asks for it.": "Sorarsa iPhone'unun parolasını gir.",
    "Come back to SideInstaller, read the code it shows you, then type that same code into the prompt in Settings.":
        "SideInstaller'a dön, gösterdiği kodu oku, sonra aynı kodu Ayarlar'daki istem alanına yaz.",
    "Type the code that appears at the top of the screen into the prompt in Settings. If none appears, come back to SideInstaller to read it.":
        "Ekranın üstünde görünen kodu Ayarlar'daki istem alanına yaz. Hiçbiri görünmezse okumak için SideInstaller'a dön.",
    "Allow notifications when SideInstaller asks: that's how the pairing code reaches you in Settings.":
        "SideInstaller istediğinde bildirimlere izin ver: eşleme kodunun Ayarlar'da sana ulaşması böyle olur.",
    // The pairing Live Activity

    "Privacy & Security › Developer Mode › Pair with SideInstaller":
        "Gizlilik ve Güvenlik › Geliştirici Modu › SideInstaller ile eşle",
    "Paired": "Eşlendi",
    "Tap to return to SideInstaller.": "SideInstaller'a dönmek için dokun.",
    // The install's progress outside the app

    "Installing %@": "%@ yükleniyor",
    "Paused": "Duraklatıldı",
    "Open SideInstaller to finish the install.": "Yüklemeyi bitirmek için SideInstaller'ı aç.",
    "Check the App IDs it needs, then tap Install.": "İhtiyacı olan App ID'leri kontrol et, sonra Yükle'ye dokun.",
    "Tap Trust": "Güven'e dokun",
    "Unlock this iPhone and tap Trust when it asks.": "Bu iPhone'un kilidini aç ve sorduğunda Güven'e dokun.",
    "A signing certificate already exists": "Bir imzalama sertifikası zaten var",
    "Apple returned error 7460: this Apple ID already has an iOS development certificate, or a request for one is still pending.":
        "Apple hata 7460 döndürdü: bu Apple kimliğinde zaten bir iOS geliştirici sertifikası var veya isteği hâlâ beklemede.",
    "SideInstaller couldn't reuse it. That happens when the certificate was issued somewhere else — AltStore, SideStore, Sideloadly or Xcode on another device — so the private key it needs isn't on this iPhone.":
        "SideInstaller onu yeniden kullanamadı. Sertifika başka yerde verildiğinde olur — AltStore, SideStore, Sideloadly veya başka cihazdaki Xcode — bu yüzden gereken özel anahtar bu iPhone'da değil.",
    "Use “Revoke and retry” above, or open Certificates in the Tools tab, tap “Load certificates”, and revoke it there.":
        "Yukarıda “İptal et ve yeniden dene”yi kullan veya Araçlar sekmesinde Sertifikalar'ı aç, “Sertifikaları yükle”ye dokun ve oradan iptal et.",
    "Revoking is permanent: every app already signed with that certificate stops launching, on every device.":
        "İptal kalıcıdır: o sertifikayla imzalanmış her uygulama, her cihazda açılmayı bırakır.",
    "Alternatively, sign in with a different (or spare) Apple ID above, then tap Install again.":
        "Alternatif olarak yukarıda farklı (veya yedek) bir Apple kimliğiyle oturum aç, sonra Yükle'ye yeniden dokun.",

    // MARK: - Guide cards

    // Guide: reset a locked Apple Account

    "Reset your Apple Account password": "Apple Hesabı parolanı sıfırla",
    "Apple has locked this Apple Account for security reasons, often after too many sign-in attempts. Every sign-in fails until it's unlocked, so tapping Install again won't help yet.":
        "Apple güvenlik nedeniyle bu Apple Hesabını kilitledi; genellikle çok fazla oturum açma denemesinden sonra. Kilit açılana kadar her oturum açma başarısız olur; şimdilik Yükle'ye yeniden dokunmak yardımcı olmaz.",
    "Open iForgot, enter this Apple Account's email, and follow Apple's steps to unlock it and reset its password.":
        "iForgot'u aç, bu Apple Hesabının e-postasını gir ve kilidi açıp parolayı sıfırlamak için Apple'ın adımlarını izle.",
    "Back in SideInstaller, open Settings › Account, swipe left on this Apple ID, tap Edit, and enter the new password.":
        "SideInstaller'a dön, Ayarlar › Hesap'ı aç, bu Apple kimliğinde sola kaydır, Düzenle'ye dokun ve yeni parolayı gir.",
    "Then tap Install again.": "Sonra Yükle'ye yeniden dokun.",
    "Open iForgot": "iForgot'u aç",
    "Apple won't let this Apple Account use developer services because of its owner's age (error 1102). Sign in with an adult's Apple Account instead.":
        "Apple, hesap sahibinin yaşı nedeniyle bu Apple Hesabının geliştirici hizmetlerini kullanmasına izin vermiyor (hata 1102). Bunun yerine bir yetişkinin Apple Hesabıyla oturum aç.",
    "This Apple ID has no App IDs left (error 9120). A free Apple ID can register 10 a week, and each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "Bu Apple kimliğinde App ID kalmadı (hata 9120). Ücretsiz bir Apple kimliği haftada 10 tane kaydedebilir ve her biri 7 gün sayılır; bazılarının süresinin dolmasını bekle veya başka Apple kimliğiyle oturum aç.",
    "This iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. Delete one of them, then try again.":
        "Bu iPhone'da ücretsiz Apple kimliğiyle imzalanmış üç uygulama var — iOS'un izin verdiği en fazla, süresi dolmuşlar dahil. Birini sil, sonra yeniden dene.",
    "This Apple Account can't sign apps": "Bu Apple Hesabı uygulama imzalayamaz",
    "Apple only lets adults use the developer services SideInstaller signs apps with, and it reports that this Apple Account belongs to someone younger (error 1102).":
        "Apple, SideInstaller'ın uygulamaları imzaladığı geliştirici hizmetlerini yalnızca yetişkinlere açar ve bu Apple Hesabının daha genç birine ait olduğunu bildiriyor (hata 1102).",
    "Sign in with an adult's Apple Account instead: open Settings › Account and add it there.":
        "Bunun yerine bir yetişkinin Apple Hesabıyla oturum aç: Ayarlar › Hesap'ı aç ve oraya ekle.",
    "Apple won't let this Apple Account use developer services until its email address is verified (error 2160). Verify it at account.apple.com, then try again.":
        "Apple, e-posta adresi doğrulanana kadar bu Apple Hesabının geliştirici hizmetlerini kullanmasına izin vermiyor (hata 2160). account.apple.com'da doğrula, sonra yeniden dene.",
    "Verify your Apple Account's email": "Apple Hesabının e-postasını doğrula",
    "Apple won't let this Apple Account sign apps until its email address is verified (error 2160). Signing in again or through another anisette server won't change that.":
        "Apple, e-posta adresi doğrulanana kadar bu Apple Hesabının uygulama imzalamasına izin vermiyor (hata 2160). Yeniden oturum açmak veya başka anisette sunucusu kullanmak bunu değiştirmez.",
    "Sign in at account.apple.com with this Apple Account and verify its email address when Apple asks. Apple sends the code or link to that address, so check its spam folder too.":
        "account.apple.com'da bu Apple Hesabıyla oturum aç ve Apple istediğinde e-posta adresini doğrula. Apple kodu veya bağlantıyı o adrese gönderir; spam klasörünü de kontrol et.",
    "Open Apple Account": "Apple Hesabını aç",
    "No App IDs left this week": "Bu hafta App ID kalmadı",
    "Every app SideInstaller signs needs an App ID, which its extensions share. A free Apple ID can register 10 a week, and each one counts for 7 days.":
        "SideInstaller'ın imzaladığı her uygulama bir App ID ister; uzantıları da onu paylaşır. Ücretsiz Apple kimliği haftada 10 tane kaydedebilir ve her biri 7 gün sayılır.",
    "They can't be deleted sooner. Wait until some expire, then tap Install again.":
        "Daha erken silinemezler. Bazılarının süresi dolana kadar bekle, sonra Yükle'ye yeniden dokun.",
    "Or sign in with a different (or spare) Apple ID in Settings › Account, then tap Install again.":
        "Veya Ayarlar › Hesap'ta farklı (veya yedek) bir Apple kimliğiyle oturum aç, sonra Yükle'ye yeniden dokun.",
    "Three sideloaded apps already": "Zaten üç yan yüklenmiş uygulama var",
    "iOS allows three apps signed with a free Apple ID on an iPhone at a time, and it refused a fourth.":
        "iOS bir iPhone'da ücretsiz Apple kimliğiyle imzalanmış en fazla üç uygulamaya izin verir ve dördüncüyü reddetti.",
    "Expired apps count too. Delete one you no longer need from the Home Screen.":
        "Süresi dolmuş uygulamalar da sayılır. Artık ihtiyacın olmayan birini Ana Ekran'dan sil.",
    "Not on the Home Screen? Tools › Sideloaded apps lists them all. Delete it from the App Library, or in Settings › General › iPhone Storage.":
        "Ana Ekran'da yok mu? Araçlar › Yan yüklenen uygulamalar hepsini listeler. Uygulama Arşivi'nden ya da Ayarlar › Genel › iPhone Saklama Alanı'ndan sil.",
    // Guide: import a pairing file

    "Import a pairing file": "Bir eşleme dosyası içe aktar",
    "iOS %@ is the first version an iPhone can pair with itself on. On this one the pairing file has to be made on a computer.":
        "iOS %@, bir iPhone'un kendi kendine eşlenebildiği ilk sürüm. Bu iPhone'da eşleme dosyasının bir bilgisayarda oluşturulması gerekir.",
    "On a Mac, Windows PC or Linux box, plug this iPhone in, trust the computer, and run jitterbugpair (or “pymobiledevice3 lockdown pair”).":
        "Mac, Windows PC veya Linux bilgisayarda bu iPhone'u bağla, bilgisayara güven ve jitterbugpair (veya “pymobiledevice3 lockdown pair”) çalıştır.",
    "Send the file it writes — a .mobiledevicepairing or .plist — to this iPhone, by AirDrop, iCloud Drive or a cable.":
        "Oluşturduğu dosyayı — bir .mobiledevicepairing veya .plist — AirDrop, iCloud Drive ya da kabloyla bu iPhone'a gönder.",
    "Come back here, tap “Import pairing file”, and pick it. Everything after that works as it does on iOS %@.":
        "Buraya dön, “Eşleme dosyasını içe aktar”a dokun ve dosyayı seç. Ondan sonrası iOS %@ üzerindeki gibi çalışır.",
    "Get jitterbugpair": "jitterbugpair al",
    "Get idevice_pair": "idevice_pair al",
    "Make a remote pairing file": "Uzaktan eşleme dosyası oluştur",
    "Come back here, tap “Replace” on the Pairing file card, and pick it.":
        "Buraya dön, Eşleme dosyası kartında “Değiştir”e dokun ve dosyayı seç.",
    "On a Mac, Windows PC or Linux box, open idevice_pair, plug this iPhone in, and tap Trust if it asks. Pick it, choose “Remote pairing”, click “Create”, and keep this iPhone unlocked until it's done.":
        "Mac, Windows PC veya Linux bilgisayarda idevice_pair'i aç, bu iPhone'u bağla ve isterse Güven'e dokun. Seç, “Remote pairing”i seç, “Create”e tıkla ve bitene kadar bu iPhone'un kilidini açık tut.",
    "Click “Save to file…” and send the file to this iPhone, by AirDrop, iCloud Drive or a cable. A pairing file exported from iLoader works too.":
        "“Save to file…”e tıkla ve dosyayı AirDrop, iCloud Drive veya kabloyla bu iPhone'a gönder. iLoader'dan dışa aktarılmış eşleme dosyası da çalışır.",

    // MARK: - Revoke-and-retry (Apple error 7460)

    "A certificate already exists": "Bir sertifika zaten var",
    "Apple won't issue a second signing certificate for this Apple ID. Revoking the one it already has lets the install continue — but it can't be undone.":
        "Apple bu Apple kimliği için ikinci bir imzalama sertifikası vermez. Zaten olanı iptal etmek yüklemenin sürmesini sağlar — ama geri alınamaz.",
    "Loading certificates": "Sertifikalar yükleniyor",
    "Revoke and retry": "İptal et ve yeniden dene",
    "Which certificate should be revoked?": "Hangi sertifika iptal edilsin?",
    "Apple reports a certificate on this Apple ID, but none came back in the list. It may be a request that's still pending — wait a few minutes and tap Install again.":
        "Apple bu Apple kimliğinde bir sertifika olduğunu bildiriyor ama listede hiçbiri gelmedi. Hâlâ beklemede olan bir istek olabilir — birkaç dakika bekle ve Yükle'ye yeniden dokun.",
    "Every app already signed with the certificate you pick will stop launching, on every device — including apps installed by AltStore, SideStore, or a computer. This can't be undone. The install retries straight afterwards.":
        "Seçtiğin sertifikayla imzalanmış her uygulama, her cihazda açılmayı bırakır — AltStore, SideStore veya bilgisayarla yüklenenler dahil. Bu geri alınamaz. Yükleme hemen ardından yeniden dener.",
    " (expired)": " (süresi dolmuş)",
    " (signed SideInstaller)": " (SideInstaller'ı imzaladı)",
    "Revoking the certificate SideInstaller itself is signed with stops it from opening too, until it's installed again.":
        "SideInstaller'ın kendisinin imzalandığı sertifikayı iptal etmek, yeniden yüklenene kadar onun da açılmasını engeller.",
    "Couldn't register this device": "Bu cihaz kaydedilemedi",
    "Your Apple ID has hit its limit of registered devices. Free accounts can only register a handful of devices per year and can't remove old ones until the year resets.":
        "Apple kimliğin kayıtlı cihaz sınırına ulaştı. Ücretsiz hesaplar yılda yalnızca birkaç cihaz kaydedebilir ve yıl sıfırlanana kadar eskileri kaldıramaz.",
    "Easiest fix: put a different (or spare) Apple ID in the fields above, then tap Install again.":
        "En kolay çözüm: yukarıdaki alanlara farklı (veya yedek) bir Apple kimliği yaz, sonra Yükle'ye yeniden dokun.",
    "SideInstaller couldn't add this iPhone to your Apple ID's developer team automatically. Tapping Install again often works — Apple's developer service is sometimes briefly unavailable.":
        "SideInstaller bu iPhone'u Apple kimliğinin geliştirici ekibine otomatik ekleyemedi. Yükle'ye yeniden dokunmak sıkça işe yarar — Apple'ın geliştirici hizmeti bazen kısa süre kullanılamaz.",
    "If it keeps failing, add the device by hand. Its UDID is:": "Hata sürerse cihazı elle ekle. UDID'si:",
    "Paste that into the “Register a Device” form in the Apple Developer portal (this requires a paid Apple Developer account), then tap Install again.":
        "Bunu Apple Developer portalındaki “Register a Device” formuna yapıştır (ücretli Apple Developer hesabı gerekir), sonra Yükle'ye yeniden dokun.",
    "Open device list": "Cihaz listesini aç",
    "Last step: trust %@": "Son adım: %@ için güven",
    "Open Settings › General › VPN & Device Management.": "Ayarlar › Genel › VPN ve Aygıt Yönetimi'ni aç.",
    "Tap your Apple ID under “Developer App”, then tap Trust.":
        "“Geliştirici Uygulaması” altındaki Apple kimliğine dokun, sonra Güven'e dokun.",
    "Open %@ from your Home Screen — you're done.": "%@ artık Ana Ekran'da — oradan aç, hepsi bu.",
    "Import the certificate into LiveContainer": "Sertifikayı LiveContainer'a içe aktar",
    "Open LiveContainer from your Home Screen.": "LiveContainer'ı Ana Ekran'dan aç.",
    "Tap the Settings tab.": "Ayarlar sekmesine dokun.",
    "Tap “Import Certificate From SideStore”.": "“Sertifikayı SideStore'dan içe aktar”a dokun.",
    "Wrong device IP": "Yanlış cihaz IP'si",
    "If you changed LocalDevVPN's addresses, copy its Device IP here — including the /32, if it shows one.":
        "LocalDevVPN adreslerini değiştirdiysen, Cihaz IP'sini buraya kopyala — /32 gösteriyorsa onu da ekle.",

    // MARK: - About

    "About": "Hakkında",
    "Version %@ (%@)": "Sürüm %@ (%@)",
    "SideInstaller installs SideStore and LiveContainer straight onto your iPhone, with no PC involved.":
        "SideInstaller, bilgisayar olmadan SideStore ve LiveContainer'ı doğrudan iPhone'una yükler.",
    "Links": "Bağlantılar",
    "Source code": "Kaynak kodu",
    "Support the project": "Projeyi destekle",
    "Crypto": "Kripto",
    "Donation wallets for Bitcoin, Ethereum and Solana.": "Bitcoin, Ethereum ve Solana bağış cüzdanları.",
    "Crypto donations": "Kripto bağışları",
    "Donations are entirely optional. They don't buy anything, unlock any feature or get you anything in return; they're just a way to say thanks if SideInstaller has helped you.":
        "Bağışlar tamamen isteğe bağlıdır. Bir şey satın almaz, özellik açmaz veya karşılığında bir şey vermez; SideInstaller yardımcı olduysa teşekkür etmenin bir yoludur.",
    "Coin": "Kripto para",
    "Network: %@": "Ağ: %@",
    "QR code for the %@ address": "%@ adresi için QR kodu",
    "Copied": "Kopyalandı",
    "Send each coin only on the network shown. Crypto sent on another network can't be recovered.":
        "Her kripto parayı yalnızca gösterilen ağda gönder. Başka bir ağda gönderilen kripto para geri alınamaz.",
    "Developers": "Geliştiriciler",
    "Special thanks": "Özel teşekkürler",
    "For idevice, the library SideInstaller talks to your iPhone through. None of this exists without it.":
        "idevice için — SideInstaller'ın iPhone'unla konuştuğu kütüphane. O olmadan bunların hiçbiri olmazdı.",
    "For the support, and for spotting the bugs that got fixed because of it.":
        "Destek için ve sayesinde düzeltilen hataları bulduğu için.",
    "For the Japanese translation.": "Japonca çeviri için.",
    "For the Korean translation.": "Korece çeviri için.",
    "For the Turkish translation.": "Türkçe çeviri için.",
    "Built with": "Bunlarla yapıldı",
    "The open source work this app is built on:": "Bu uygulamanın üzerine kurulduğu açık kaynak çalışmalar:",
    "Pairing, the tunnel and the install itself. By jkcoxson, MIT.":
        "Eşleme, tünel ve yüklemenin kendisi. jkcoxson, MIT.",
    "Apple ID sign in, certificates and signing on the device. By nab138, MIT.":
        "Apple kimliği oturum açma, sertifikalar ve cihazda imzalama. nab138, MIT.",
    "The code signer isideload uses for each app. By Dadoum, LGPL-2.1.":
        "isideload’un her uygulama için kullandığı kod imzalayıcı. Dadoum, LGPL-2.1.",
    "The sideloading app this installs for you.": "Senin için yüklediği yan yükleme uygulaması.",
    "Runs sideloaded apps without spending an app slot on each one.":
        "Yan yüklenen uygulamaları her biri için uygulama yuvası harcamadan çalıştırır.",
    "The developer disk image location spoofing mounts. Mirrored by doronz88.":
        "Geliştirici disk görüntüsü konum taklidi bağlama noktaları. doronz88 tarafından yansıtıldı.",
    "Where to get it": "Nereden alınır",
    "Only the builds on the official install page and repository are mine. Anyone can fork the source, add a credential stealer and ship it under the same name and icon — so don't trust your Apple ID to a copy from anywhere else.":
        "Yalnızca resmi yükleme sayfası ve depodaki derlemeler bana aittir. Herkes kaynağı çatallayıp kimlik bilgisi çalan bir şey ekleyip aynı ad ve simgeyle yayınlayabilir — bu yüzden Apple kimliğini başka yerden gelen bir kopyaya emanet etme.",
    "Install page": "Yükleme sayfası",
    "Terms": "Koşullar",

    // MARK: - Madeira

    "%@ needs iOS %@ or later. This iPhone runs iOS %@.":
        "%@ için iOS %@ veya sonrası gerekir. Bu iPhone iOS %@ çalıştırıyor.",
    "%@ needs iOS %@ or later. Their iPhone runs iOS %@.":
        "%@ için iOS %@ veya sonrası gerekir. Diğer iPhone iOS %@ çalıştırıyor.",
    "Open Madeira from your Home Screen.": "Madeira'yı Ana Ekran'dan aç.",
    "In its setup, under “Set up JIT”, pick “In-app with pairing file”: SideInstaller already put the file there, so tap “Continue”.":
        "Kurulumunda “Set up JIT” altında “In-app with pairing file” seç: SideInstaller dosyayı zaten oraya koydu, “Continue”e dokun.",
    "In its setup, under “Set up JIT”, pick how this iPhone gets JIT.":
        "Kurulumunda “Set up JIT” altında bu iPhone'un JIT'i nasıl alacağını seç.",
    "Its signing lasts 7 days. Before they run out, refresh it here under Tools › Sideloaded apps.":
        "İmzası 7 gün geçerli. Süre dolmadan burada, Araçlar › Yan yüklenen uygulamalar altında yenile.",
    "This pairing file has no RPPairing record, the only kind %@ reads.":
        "Bu eşleme dosyasında RPPairing kaydı yok; %@ yalnızca bu türü okur.",
    "Runs Windows PC games on your iPhone. By Will Faust, GPL-3.0.":
        "Windows PC oyunlarını iPhone'unda çalıştırır. Will Faust, GPL-3.0.",

    // MARK: - App ID cost

    "App IDs for this app": "Bu uygulama için App ID'ler",
    "Cost": "Maliyet",
    "Left now": "Şu an kalan",
    "Left after": "Sonra kalan",
    "New App IDs": "Yeni App ID'ler",
    "This Apple ID doesn't have enough App IDs left: this app needs %d, and %d are left. Each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "Bu Apple kimliğinde yeterli App ID kalmadı: bu uygulama %d ister, %d kaldı. Her biri 7 gün sayılır; bazılarının süresinin dolmasını bekle veya başka Apple kimliğiyle oturum aç.",
    "The next one frees up on %@.": "Bir sonraki %@ tarihinde boşalır.",
    "Your Apple ID already has every App ID this app needs, so installing it uses none.":
        "Apple kimliğin bu uygulamanın istediği tüm App ID'lere zaten sahip; yüklemek hiçbirini kullanmaz.",
    "Signing registers one App ID for the app, and its extensions share it. It counts for 7 days.":
        "İmzalama uygulama için bir App ID kaydeder; uzantıları da onu paylaşır. 7 gün sayılır.",
    "This Apple ID can register %d a week.": "Bu Apple kimliği haftada %d tane kaydedebilir.",

    // MARK: - Links (sideinstaller://install, sideinstaller://pairingFile)

    "Install from a link?": "Bağlantıdan yüklensin mi?",
    "Download and install": "İndir ve yükle",
    "SideInstaller will download this .ipa, then sign it with your Apple ID and install it. Only go ahead if you trust where the link came from.":
        "SideInstaller bu .ipa'yı indirir, Apple kimliğinle imzalar ve yükler. Yalnızca bağlantının geldiği yere güveniyorsan devam et.",
    "It replaces %@, the custom .ipa you have now.": "Şu anki özel .ipa'nın (%@) yerine geçer.",
    "Use SideStore's pairing file?": "SideStore'un eşleme dosyası kullanılsın mı?",
    "Import this pairing file?": "Bu eşleme dosyası içe aktarılsın mı?",
    "Import": "İçe aktar",
    "SideStore sent back the pairing file it has. SideInstaller will connect to this iPhone with it.":
        "SideStore elindeki eşleme dosyasını geri gönderdi. SideInstaller bu iPhone'a onunla bağlanacak.",
    "A link sent SideInstaller a pairing file. Only import it if you asked for one: SideInstaller will connect to this iPhone with it.":
        "Bir bağlantı SideInstaller'a eşleme dosyası gönderdi. Yalnızca sen istediysen içe aktar: SideInstaller bu iPhone'a onunla bağlanacak.",
    "It replaces %@.": "%@ yerine geçer.",
    "It replaces the pairing file in use now.": "Şu an kullanılan eşleme dosyasının yerine geçer.",
    "Get it from SideStore": "SideStore'dan al",
    "SideStore opens and sends back the pairing file it has.": "SideStore açılır ve elindeki eşleme dosyasını geri gönderir.",
    "SideStore isn't installed on this iPhone, so there's no pairing file to get from it.":
        "Bu iPhone'da SideStore yüklü değil, bu yüzden ondan alınacak eşleme dosyası yok.",
    "SideInstaller takes the pairing file LiveContainer's built-in SideStore has.":
        "SideInstaller, LiveContainer'ın yerleşik SideStore'undaki eşleme dosyasını alır.",
    "This is the pairing file LiveContainer's built-in SideStore has. SideInstaller will connect to this iPhone with it.":
        "Bu, LiveContainer'ın yerleşik SideStore'undaki eşleme dosyası. SideInstaller bu iPhone'a onunla bağlanacak.",
    "In LiveContainer's Multitask Mode, SideInstaller can't open the built-in SideStore's files. Open SideInstaller in LiveContainer without Multitask Mode, then try again, or tap “Import pairing file” and pick the file your computer made.":
        "LiveContainer'ın Çoklu Görev Modu'nda SideInstaller yerleşik SideStore dosyalarını açamaz. SideInstaller'ı LiveContainer'da Çoklu Görev Modu olmadan açıp yeniden dene, veya “Eşleme dosyasını içe aktar”a dokunup bilgisayarının oluşturduğu dosyayı seç.",
    "Inside LiveContainer, SideStore can't send its pairing file back to SideInstaller, and LiveContainer's built-in SideStore has none that SideInstaller can use. Tap “Import pairing file” and pick the file your computer made, or import one into SideStore first, then try again here.":
        "LiveContainer içinde SideStore eşleme dosyasını SideInstaller'a geri gönderemez ve LiveContainer'ın yerleşik SideStore'unda SideInstaller'ın kullanabileceği bir dosya yok. “Eşleme dosyasını içe aktar”a dokunup bilgisayarının oluşturduğu dosyayı seç, veya önce SideStore'a bir tane içe aktarıp burada yeniden dene.",
    "That install link has no .ipa in it. It needs ?url= followed by the https:// address the .ipa downloads from.":
        "Bu yükleme bağlantısında .ipa yok. ?url= ve ardından .ipa'nın indirildiği https:// adresi gerekir.",
    "That link was meant to carry a pairing file, but what it holds can't be read.":
        "Bu bağlantı bir eşleme dosyası taşıyacaktı, ancak içeriği okunamıyor.",
    "That link carries a file, but it isn't a pairing file.": "Bu bağlantı bir dosya taşıyor, ancak eşleme dosyası değil.",

    // MARK: - Report a problem

    "Report a problem": "Sorun bildir",
    "Report this problem": "Bu sorunu bildir",
    "Opens a GitHub issue with this app's details, its log and crash logs.":
        "Bu uygulamanın ayrıntıları, günlüğü ve çökme günlükleriyle bir GitHub sorunu açar.",
    "What happened?": "Ne oldu?",
    "What were you doing, and what went wrong?": "Ne yapıyordun ve ne ters gitti?",
    "Say what you tapped, what you expected and what happened instead. English is best, but any language is fine.":
        "Neye dokunduğunu, ne beklediğini ve bunun yerine ne olduğunu yaz. En iyisi İngilizce, ama her dil olur.",
    "Included": "Dahil",
    "Device": "Cihaz",
    "App": "Uygulama",
    "Stopped at": "Durduğu yer",
    "not connected": "bağlı değil",
    "none": "yok",
    "made on this iPhone": "bu iPhone'da oluşturuldu",
    "Runs inside LiveContainer": "LiveContainer içinde çalışır",
    "on": "açık",
    "off": "kapalı",
    "unknown": "bilinmiyor",
    "yes": "evet",
    "no": "hayır",
    "latest": "en son",
    "custom server": "özel sunucu",
    "Auto, starts with %@": "Otomatik, %@ ile başlar",
    "Error": "Hata",
    "Activity log": "Etkinlik günlüğü",
    "%d lines": "%d satır",
    "Your Apple ID, device name, serial numbers and keys are taken out of the log first.":
        "Apple kimliğin, cihaz adı, seri numaraları ve anahtarlar önce günlükten çıkarılır.",
    "Crash logs": "Çökme günlükleri",
    "Looking for crash logs …": "Çökme günlükleri aranıyor …",
    "Look for crash logs on this iPhone": "Bu iPhone'da çökme günlüklerini ara",
    "Look again": "Yeniden ara",
    "No crash logs from SideStore, LiveContainer or Madeira in the last %d days.":
        "Son %d günde SideStore, LiveContainer veya Madeira'dan çökme günlüğü yok.",
    "Open a GitHub issue": "GitHub sorunu aç",
    "Share the report": "Raporu paylaş",
    "Preview the report": "Raporu önizle",
    "Report": "Rapor",
    "The issue opens filled in. When the log is too long for that, SideInstaller copies it for you to paste at the end of the issue. The whole report is also saved in %@.":
        "Sorun doldurulmuş olarak açılır. Günlük bunun için çok uzunsa SideInstaller, sorunun sonuna yapıştırman için kopyalar. Tüm rapor ayrıca %@ konumuna kaydedilir.",
    "Files › On My iPhone": "Dosyalar › iPhone'umda",
    "Copy the full log": "Tam günlüğü kopyala",
    "Paste the log into the issue": "Günlüğü soruna yapıştır",
    "Open GitHub": "GitHub'ı aç",
    "The full log is too long to fill in, so SideInstaller copied it. On GitHub, tap the end of the text, choose Paste, then submit the issue.":
        "Tam günlük doldurulamayacak kadar uzun, bu yüzden SideInstaller kopyaladı. GitHub'da metnin sonuna dokun, Yapıştır'ı seç, sonra sorunu gönder.",
    "Describe the problem above first.": "Önce yukarıda sorunu açıkla.",
    "Couldn't save the report: %@": "Rapor kaydedilemedi: %@",

    // MARK: - Official download check

    "Did you download SideInstaller from sideinstaller.net?": "SideInstaller'ı sideinstaller.net'ten mi indirdin?",
    "SideInstaller is open source, so anyone can publish a modified copy that steals the Apple ID typed into it. Only sideinstaller.net is official.":
        "SideInstaller açık kaynaklıdır, bu yüzden herkes içine yazılan Apple kimliğini çalan değiştirilmiş bir kopya yayınlayabilir. Yalnızca sideinstaller.net resmidir.",
    "Yes, from sideinstaller.net": "Evet, sideinstaller.net'ten",
    "No, or I'm not sure": "Hayır veya emin değilim",
    "Don't sign in with this copy": "Bu kopya ile oturum açma",
    "Copies from anywhere other than sideinstaller.net are unofficial and may have been changed to steal your Apple ID. Delete this one and install SideInstaller from sideinstaller.net, then sign in there.":
        "sideinstaller.net dışındaki her yerden gelen kopyalar resmi değildir ve Apple kimliğini çalmak için değiştirilmiş olabilir. Bunu sil, SideInstaller'ı sideinstaller.net'ten yükle ve orada oturum aç.",
    "Open sideinstaller.net": "sideinstaller.net'i aç",
    "Back": "Geri",
    "I understand the risks": "Riskleri anlıyorum",
    "Use an unofficial copy?": "Resmi olmayan bir kopya kullanılsın mı?",
    "If this copy was changed, it can send your Apple ID and password to someone else. Continue only if you trust where it came from.":
        "Bu kopya değiştirildiyse Apple kimliğini ve parolanı başkasına gönderebilir. Yalnızca geldiği yere güveniyorsan devam et.",

    // MARK: - Side by Side: their address, and the pairing file SideInstaller gets

    "Couldn't reach their iPhone at %@. Check the address (Settings › Wi-Fi › ⓘ on their iPhone), that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "Diğer iPhone'a %@ adresinden ulaşılamadı. Adresi (diğer iPhone'da Ayarlar › Wi-Fi › ⓘ), iki iPhone'un aynı Wi-Fi ağında olduğunu ve bu iPhone'un Ayarlar'ında SideInstaller için Yerel Ağ'ın açık olduğunu kontrol et. Misafir ve genel ağlar cihazların birbirine ulaşmasını sıkça engeller.",
    "Their iPhone": "Diğer iPhone",
    "They tapped “Don't Trust” on their iPhone. Start again, and have them tap Trust.":
        "Diğer iPhone'da “Güvenme”ye dokunuldu. Yeniden başla ve bu kez Güven'e dokunulmasını iste.",
    "Pairs from its Settings": "Kendi Ayarlar'ından eşlenir",
    "Waiting for them to tap Trust…": "Diğer iPhone'da Güven'e dokunulması bekleniyor…",
    "Tap Trust on their iPhone": "Diğer iPhone'da Güven'e dokun",
    "On their iPhone: Settings › Wi-Fi › ⓘ next to the network, then “IP Address”.":
        "Diğer iPhone'da: Ayarlar › Wi-Fi › ağın yanındaki ⓘ, sonra “IP Adresi”.",
    "Unlock their iPhone, then tap Trust in the prompt that comes up.":
        "Diğer iPhone'un kilidini aç, sonra çıkan istemde Güven'e dokun.",
    "This iPhone is %@, so theirs will look similar.":
        "Bu iPhone'un adresi %@; diğerininki de buna benzer olur.",
    "“%@” isn't an IPv4 address. It should look like 192.168.1.42.":
        "“%@” bir IPv4 adresi değil. 192.168.1.42 gibi görünmeli.",
    "Do you have the device's IP?": "Cihazın IP adresini biliyor musun?",
    "Optional": "İsteğe bağlı",
    "SideInstaller asks their iPhone to pair directly. Needed below iOS 27.":
        "SideInstaller diğer iPhone'dan doğrudan eşlenmesini ister. iOS 27'nin altında gerekir.",
    "Their iPhone pairs from its own Settings, which needs iOS 27.":
        "Diğer iPhone kendi Ayarlar'ından eşlenir, bunun için iOS 27 gerekir.",
    "IP address": "IP adresi",
    "Their iPhone runs iOS %@. From iOS 26.4 on, SideInstaller can't use the pairing their iPhone gives over Wi-Fi, so it needs a pairing file made on a computer.":
        "Diğer iPhone iOS %@ kullanıyor. iOS 26.4'ten itibaren SideInstaller, diğer iPhone'un Wi-Fi üzerinden verdiği eşlemeyi kullanamaz, bu yüzden bilgisayarda yapılmış bir eşleme dosyası gerekir.",
    "Open SideInstaller. Its pairing file is already in place.":
        "SideInstaller'ı aç. Eşleme dosyası zaten yerinde.",
    "Open SideInstaller and import a pairing file made on a computer.":
        "SideInstaller'ı aç ve bilgisayarda yapılmış bir eşleme dosyasını içe aktar.",
    "%@ is an address this iPhone already holds. Side by Side installs onto someone else's iPhone, so use theirs. To install on this one, use the Install tab.":
        "%@ bu iPhone'un zaten sahip olduğu bir adres. Side by Side başkasının iPhone'una yükler, o yüzden onunkini kullan. Buna yüklemek için Yükle sekmesini kullan.",
    "Their iPhone runs iOS %@. From iOS 26.4 on, %@ can't use the pairing their iPhone gives over Wi-Fi. iOS 27 pairs from its own Settings instead, which works: update their iPhone, then try again and answer No when asked for its IP.":
        "Diğer iPhone iOS %@ kullanıyor. iOS 26.4'ten itibaren %@, diğer iPhone'un Wi-Fi üzerinden verdiği eşlemeyi kullanamaz. iOS 27 bunun yerine kendi Ayarlar'ından eşlenir ve bu çalışır: diğer iPhone'u güncelle, sonra yeniden dene ve IP'si sorulduğunda Hayır'ı seç.",

    // MARK: - AltStore

    "couldn't reach %@: %@":
        "%@ adresine ulaşılamadı: %@",
    "%@ answered HTTP %d":
        "%@ HTTP %d yanıtı verdi",
    "%@'s list of apps couldn't be read (%@). Something on this network may have replaced it.":
        "%@ uygulama listesi okunamadı (%@). Bu ağdaki bir şey onu değiştirmiş olabilir.",
    "the %@ that arrived isn't the file %@ lists, so it isn't installed. Try again later.":
        "Gelen %@, %@ listesindeki dosya değil, bu yüzden yüklenmedi. Daha sonra yeniden dene.",
    "%@ lists no version of %@ that runs on iOS %@.":
        "%@ listesinde %@ için iOS %@ ile uyumlu bir sürüm yok.",
    "Open AltStore from your Home Screen and sign in with your Apple ID.":
        "AltStore'u Ana Ekran'dan aç ve Apple ID'nle giriş yap.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings. Its pairing file is already in place, so the setup skips pairing.":
        "Bilgisayarsız uygulama yüklemek ve yenilemek için AltStore'un Ayarlar'ında “Set up Remote AltServer”a dokun. Eşleme dosyası zaten yerinde, bu yüzden kurulum eşleme adımını atlar.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings and follow its steps.":
        "Bilgisayarsız uygulama yüklemek ve yenilemek için AltStore'un Ayarlar'ında “Set up Remote AltServer”a dokun ve adımları izle.",
    "Open AltStore and sign in with the same Apple ID.":
        "AltStore'u aç ve aynı Apple ID ile giriş yap.",

    // MARK: - Developer team

    "Free · %@": "Ücretsiz · %@",
    "Paid · %@": "Ücretli · %@",
    "This Apple Account is on %d developer teams. Pick the one that signs.":
        "Bu Apple Hesabı %d geliştirici ekibinde. İmzalayacak ekibi seç.",
    "Which Team?": "Hangi ekip?",
    "Signed this copy of SideInstaller": "Bu SideInstaller kopyasını imzaladı",
    "A free team's apps last 7 days; a paid team's last a year.":
        "Ücretsiz bir ekibin uygulamaları 7 gün, ücretli bir ekibinkiler bir yıl geçerlidir.",
    "An app installed with another team isn't replaced: signing it with this one installs a second copy.":
        "Başka bir ekiple yüklenen uygulama değiştirilmez: onu bu ekiple imzalamak ikinci bir kopya yükler.",
    "SideInstaller remembers the pick for this Apple ID. To pick again, open Settings › Account, swipe the Apple ID left and tap Team.":
        "SideInstaller bu Apple kimliği için seçimi hatırlar. Yeniden seçmek için Ayarlar › Hesap'ı aç, Apple kimliğinde sola kaydır ve Ekip'e dokun.",
    "No developer team was picked, so the sign-in stopped.":
        "Hiçbir geliştirici ekibi seçilmedi, bu yüzden oturum açma durduruldu.",
    "Your Apple Account is on more than one developer team. Open SideInstaller and pick the one that signs.":
        "Apple Hesabın birden fazla geliştirici ekibinde. SideInstaller'ı aç ve imzalayacak ekibi seç.",
    "Pick the team again?": "Ekip yeniden seçilsin mi?",
    "Pick Again": "Yeniden seç",
    "The next sign-in with “%@” asks which developer team signs.":
        "“%@” ile bir sonraki oturum açmada hangi geliştirici ekibinin imzalayacağı sorulur.",
    // Shortcuts actions (ShortcutsSupport.swift and the *Shortcuts.swift files).
    "%@ can't be refreshed: SideInstaller has no IPA to sign it again from. Refresh it in whatever installed it, or import its .ipa into SideInstaller first.":
        "%@ yenilenemiyor: SideInstaller'da onu yeniden imzalayacak IPA yok. Onu yükleyen uygulamada yenile ya da önce .ipa dosyasını SideInstaller'a aktar.",
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Install it again from the Install tab, with that IPA or a newer one. It keeps its data.":
        "%@ bu kez yeniden imzalanmalı, ama SideInstaller'da onun yüklendiği IPA yok. Yükle sekmesinden o IPA'yla ya da daha yeni bir IPA'yla yeniden yükle. Verileri korunur.",
    "%@ is installed.":
        "%@ yüklendi.",
    "Apple is asking you to finish signing in. Continue in SideInstaller to answer it.":
        "Apple oturum açmayı bitirmeni istiyor. Yanıtlamak için SideInstaller'da devam et.",
    "LocalDevVPN is connected.":
        "LocalDevVPN bağlı.",
    "LocalDevVPN isn't connected. Continue in SideInstaller to connect it.":
        "LocalDevVPN bağlı değil. Bağlamak için SideInstaller'da devam et.",
    "No route is playing.":
        "Oynatılan bir rota yok.",
    "Open SideInstaller and accept its terms first.":
        "Önce SideInstaller'ı aç ve koşullarını kabul et.",
    "Hand over SideInstaller's pairing file? Whoever holds it can install apps on this iPhone, read their data and debug them. Only continue if you trust where it's going.":
        "SideInstaller'ın eşleme dosyası verilsin mi? Onu elinde tutan kişi bu iPhone'a uygulama yükleyebilir, verilerini okuyabilir ve hata ayıklayabilir. Yalnızca gideceği yere güveniyorsan devam et.",
    "Pick where the route starts, or set a location first.":
        "Rotanın nereden başlayacağını seç ya da önce bir konum ayarla.",
    "Route started: %@, about %@.":
        "Rota başladı: %@, yaklaşık %@.",
    "That place has no coordinates. Pick it on the map, or type its address.":
        "Bu yerin koordinatları yok. Haritada seç ya da adresini yaz.",
    "The install didn't start. Open SideInstaller to see why.":
        "Yükleme başlamadı. Nedenini görmek için SideInstaller'ı aç.",

    // MARK: - Sources

    "Suggested":
        "Önerilen",

    "Paste the link of a SideStore or AltStore source, or of a .json source file. Its apps, their updates and release notes show here.":
        "Bir SideStore veya AltStore kaynağının ya da bir .json kaynak dosyasının bağlantısını yapıştırın. Uygulamaları, güncellemeleri ve sürüm notları burada görünür.",

    "Sources":
        "Kaynaklar",
    "Add a source":
        "Kaynak ekle",
    "Add":
        "Ekle",
    "Apps":
        "Uygulamalar",
    "Updates":
        "Güncellemeler",
    "Update":
        "Güncelle",
    "Your sources":
        "Kaynakların",
    "All sources":
        "Tüm kaynaklar",
    "Check for updates":
        "Güncellemeleri denetle",
    "Copy link":
        "Bağlantıyı kopyala",
    "Source options":
        "Kaynak seçenekleri",
    "Loading…":
        "Yükleniyor…",
    "What's new":
        "Yenilikler",
    "Version history":
        "Sürüm geçmişi",
    "This version has no release notes.":
        "Bu sürümün sürüm notu yok.",
    "%d update":
        "%d güncelleme",
    "%d updates":
        "%d güncelleme",
    "%d source":
        "%d kaynak",
    "%d sources":
        "%d kaynak",
    "Update to %@":
        "%@ sürümüne güncelle",
    "Install %@ %@?":
        "%@ %@ yüklensin mi?",
    "Version %@ · from %@":
        "Sürüm %@ · kaynak: %@",
    "%@ installed · %@ available":
        "%@ yüklü · %@ mevcut",
    "%@ installed · up to date":
        "%@ yüklü · güncel",
    "That source is already added.":
        "Bu kaynak zaten eklendi.",
    "The source answered with HTTP %d.":
        "Kaynak HTTP %d ile yanıt verdi.",
    "Couldn't reach the source: %@":
        "Kaynağa ulaşılamadı: %@",
    "That isn't a source link. Paste the whole https:// address of the source.":
        "Bu bir kaynak bağlantısı değil. Kaynağın https:// adresinin tamamını yapıştırın.",
    "That link didn't return a source. It has to be the source's JSON file itself.":
        "Bu bağlantı bir kaynak döndürmedi. Kaynağın JSON dosyasının kendisi olmalı.",
    "Downloads the IPA from the source, then signs it with your Apple ID and installs it, as a custom .ipa would be.":
        "IPA'yı kaynaktan indirir, ardından Apple Kimliğinizle imzalayıp yükler; özel bir .ipa gibi.",
    "This version is older than the newest one. It's installed over the copy on this iPhone, which may not open data a newer version saved.":
        "Bu sürüm en yenisinden daha eski. Bu iPhone'daki kopyanın üzerine yüklenir ve daha yeni bir sürümün kaydettiği verileri açamayabilir.",
    "This version is older than the one on this iPhone (%@). Installed over it, it may not open data the newer version saved.":
        "Bu sürüm, bu iPhone'daki sürümden (%@) daha eski. Üzerine yüklendiğinde, daha yeni sürümün kaydettiği verileri açamayabilir.",

    // MARK: - JIT

    "%@ has the JIT memory it asked for, so SideInstaller let go of it. JIT stays on until it quits.":
        "%@ istediği JIT belleğini aldı, bu yüzden SideInstaller ondan ayrıldı. JIT, uygulama kapanana kadar açık kalır.",
    "%@ of JIT memory prepared": "%@ JIT belleği hazırlandı",
    "%d app can use JIT": "%d uygulama JIT kullanabilir",
    "%d apps can use JIT": "%d uygulama JIT kullanabilir",
    "Search by name or bundle ID": "Ada veya paket kimliğine göre ara",
    "Attach and detach": "Bağlan ve ayrıl",
    "Attaching the debugger": "Hata ayıklayıcı bağlanıyor",
    "Auto: %@": "Otomatik: %@",
    "Connecting to this iPhone's debugger": "Bu iPhone'un hata ayıklayıcısına bağlanılıyor",
    "Couldn't open %@ under the debugger: %@": "%@ hata ayıklayıcıyla açılamadı: %@",
    "Couldn't reach the debugger on this iPhone: %@":
        "Bu iPhone'un hata ayıklayıcısına ulaşılamadı: %@",
    "Enable JIT": "JIT'i etkinleştir",
    "JIT is on for %@ until it quits.": "%@ için JIT, uygulama kapanana kadar açık.",
    "JIT is on. SideInstaller stays attached while %@ runs: keep SideInstaller in the background, since closing it ends JIT.":
        "JIT açık. %@ çalışırken SideInstaller bağlı kalır: SideInstaller'ı arka planda bırak, çünkü kapatmak JIT'i sonlandırır.",
    "JIT needs Developer Mode. Turn it on under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "JIT için Geliştirici Modu gerekir. Ayarlar › Gizlilik ve Güvenlik › Geliştirici Modu'ndan aç ve yeniden başlatmadan sonra onayla.",
    "JIT on for %@": "%@ için JIT açık",
    "Legacy": "Eski",
    "No app on this iPhone is signed for development, which a debugger needs. Install the app with SideStore or SideInstaller, which sign apps that way, then load the apps again.":
        "Bu iPhone'da geliştirme için imzalanmış bir uygulama yok, oysa hata ayıklayıcı buna ihtiyaç duyar. Uygulamayı bu şekilde imzalayan SideStore veya SideInstaller ile yükle, ardından uygulamaları yeniden yükle.",
    "No apps can use JIT": "JIT kullanabilen uygulama yok",
    "Opening %@": "%@ açılıyor",
    "Quit %@": "%@ uygulamasından çık",
    "The debugger couldn't attach to %@ (%@). Install it again with SideStore or SideInstaller, which sign apps so a debugger can attach.":
        "Hata ayıklayıcı %@ uygulamasına bağlanamadı (%@). Uygulamaları hata ayıklayıcının bağlanabileceği şekilde imzalayan SideStore veya SideInstaller ile onu yeniden yükle.",
    "The debugger lost %@ (%@). Open it with JIT again.":
        "Hata ayıklayıcı %@ ile bağlantıyı kaybetti (%@). Onu yeniden JIT ile aç.",
    "Universal": "Evrensel",

    // MARK: - Mobile Data Mode (beta)

    "Next, SideInstaller signs in to Apple, downloads the app and has Apple sign it, which needs the internet.":
        "Sırada SideInstaller'ın Apple'da oturum açması, uygulamayı indirmesi ve Apple'a imzalatması var; bunun için internet gerekir.",
    "Next, SideInstaller signs in to Apple, which needs the internet.":
        "Sırada SideInstaller'ın Apple'da oturum açması var; bunun için internet gerekir.",
    "Next, Apple signs the app, which needs the internet.":
        "Sırada Apple'ın uygulamayı imzalaması var; bunun için internet gerekir.",
    "Next, SideInstaller downloads the developer disk image, which needs the internet.":
        "Sırada SideInstaller'ın geliştirici disk görüntüsünü indirmesi var; bunun için internet gerekir.",
    "Next, Apple signs the developer disk image for this iPhone, which needs the internet.":
        "Sırada Apple'ın geliştirici disk görüntüsünü bu iPhone için imzalaması var; bunun için internet gerekir.",
    "Try Mobile Data Mode?":
        "Mobil Veri Modu denensin mi?",
    "Mobile Data Mode works around that with Airplane Mode: you turn it on while SideInstaller connects, and off again when SideInstaller needs the internet. SideInstaller tells you when.":
        "Mobil Veri Modu bunu Uçak Modu ile aşar: SideInstaller bağlanırken Uçak Modu'nu açarsın, SideInstaller'ın internete ihtiyacı olunca yeniden kapatırsın. Ne zaman olduğunu SideInstaller söyler.",
    "Wi-Fi is the stable way, and the safer one. To use it, turn on Wi-Fi and try again.":
        "Wi-Fi kararlı yoldur ve daha güvenlidir. Onu kullanmak için Wi-Fi'ı aç ve yeniden dene.",
    "Try Mobile Data Mode":
        "Mobil Veri Modu'nu dene",
    "Use Wi-Fi Instead":
        "Wi-Fi kullan",
    "Turn on Airplane Mode":
        "Uçak Modu'nu aç",
    "The connection SideInstaller kept has closed, so it needs a new one.":
        "SideInstaller'ın açık tuttuğu bağlantı kapandı, bu yüzden yeni bir bağlantı gerekiyor.",
    "Open Control Center: swipe down from the top-right corner of the screen.":
        "Denetim Merkezi'ni aç: ekranın sağ üst köşesinden aşağı kaydır.",
    "Come back to SideInstaller. It carries on by itself.":
        "SideInstaller'a geri dön. Kendiliğinden devam eder.",
    "Then pair this iPhone with SideInstaller in Settings, as usual.":
        "Ardından bu iPhone'u her zamanki gibi Ayarlar'da SideInstaller ile eşle.",
    "Connecting in Airplane Mode":
        "Uçak Modu'nda bağlanıyor",
    "Keep Airplane Mode on until SideInstaller asks you to turn it off.":
        "SideInstaller kapatmanı isteyene kadar Uçak Modu'nu açık tut.",
    "Turn off Airplane Mode":
        "Uçak Modu'nu kapat",
    "SideInstaller is connected, and keeps its connection once mobile data is back.":
        "SideInstaller bağlandı ve mobil veri geri geldiğinde de bağlantısını korur.",
    "Open Control Center again.":
        "Denetim Merkezi'ni yeniden aç.",
    "Tap Airplane Mode to turn it off.":
        "Kapatmak için Uçak Modu'na dokun.",
    "Come back to SideInstaller. It carries on once mobile data is back.":
        "SideInstaller'a geri dön. Mobil veri gelince devam eder.",
    "You can turn off Airplane Mode":
        "Uçak Modu'nu kapatabilirsin",
    "SideInstaller is done with Airplane Mode for now, and keeps its connection for what you do next. Turn Airplane Mode off whenever you like.":
        "SideInstaller'ın şimdilik Uçak Modu'na ihtiyacı kalmadı ve sonraki işlerin için bağlantısını koruyor. Uçak Modu'nu istediğin zaman kapat.",
    "Waiting for Airplane Mode…":
        "Uçak Modu bekleniyor…",
    "Waiting for mobile data…":
        "Mobil veri bekleniyor…",
    "This iPhone is on mobile data. Continue in SideInstaller to use Mobile Data Mode.":
        "Bu iPhone mobil veri kullanıyor. Mobil Veri Modu'nu kullanmak için SideInstaller'da devam et.",
    "Mobile data":
        "Mobil veri",
    "Mobile Data Mode":
        "Mobil Veri Modu",

    // My apps: the apps SideInstaller installed.
    "My apps":
        "Uygulamalarım",
    "No apps yet":
        "Henüz uygulama yok",
    "Apps SideInstaller installs show up here, with how long they have left.":
        "SideInstaller'ın yüklediği uygulamalar kalan süreleriyle birlikte burada görünür.",
    "Its IPA is gone. Install it again to refresh it.":
        "IPA'sı artık yok. Yenilemek için yeniden yükle.",

    // MARK: - Connecting: this iPhone by itself, and the backup connection for when that fails
    "iOS refused the connection to %@ on this iPhone, before anything was sent. It does that for this iPhone's own addresses, like the tunnel's own end. Device IP, in Settings › Backup connection, has to be the tunnel's other end: 10.7.0.1, the default. If it already is, turn Loopback off and on again, then try again.":
        "iOS, bu iPhone'da %@ adresine bağlantıyı bir şey gönderilmeden reddetti. Bunu bu iPhone'un kendi adresleri için yapar; örneğin tünelin kendi ucu. Ayarlar › Yedek bağlantı'daki Cihaz IP, tünelin öbür ucu olmalı: varsayılan 10.7.0.1. Zaten öyleyse Loopback'i kapatıp aç, sonra yeniden dene.",
    "This iPhone hung up on the connection as soon as it opened. From iOS 26.4 on it does that to lockdown pairing files, like this one. Pair this iPhone with itself instead: tap “Regenerate” under Tools › Pairing, or tap Install, which pairs it first.":
        "Bu iPhone bağlantıyı açılır açılmaz kesti. iOS 26.4'ten itibaren, bunun gibi lockdown eşleme dosyalarında bunu yapar. Bunun yerine bu iPhone'u kendisiyle eşle: Araçlar › Eşleme altında “Yeniden oluştur”a dokun ya da önce eşlemeyi yapan Yükle'ye dokun.",
    "This iPhone hung up on the connection as soon as it opened. Since iOS 26.4 it does that to lockdown pairing files, like this one, so a new one of the same kind won't help. A remote pairing file still works: on a computer, open idevice_pair, choose “Remote pairing”, click “Create”, then “Save to file…”, and import the file under “Pairing file”.":
        "Bu iPhone bağlantıyı açılır açılmaz kesti. iOS 26.4'ten beri lockdown eşleme dosyalarında (bunun gibi) bunu yapar; aynı türden yenisi yardımcı olmaz. Uzaktan eşleme dosyası hâlâ çalışır: bilgisayarda idevice_pair'i aç, “Remote pairing” seç, “Create” sonra “Save to file…”e tıkla ve dosyayı “Eşleme dosyası” altında içe aktar.",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, or turn on Airplane Mode with %@ connected, then try again.":
        "Bu iPhone mobil veri kullanıyor ve iOS bu durumda eşleme bağlantı noktasını kapalı tutuyor, bu yüzden %@:%d bağlantıyı reddetti. Wi-Fi'a bağlan ya da %@ bağlıyken Uçak Modu'nu aç, sonra yeniden dene.",
    "LocalDevVPN isn't installed, and it's gone from the App Store. Use Loopback in WireGuard instead: SideInstaller's Settings show how, under Backup connection.":
        "LocalDevVPN yüklü değil ve App Store'dan kaldırıldı. Bunun yerine WireGuard'da Loopback'i kullan: SideInstaller'ın Ayarlar'ı, Yedek bağlantı altında nasıl yapılacağını gösterir.",
    "This iPhone hung up on the connection: from iOS 26.4 on, it does that to lockdown pairing files like this one. See the steps above.":
        "Bu iPhone bağlantıyı kesti: iOS 26.4'ten itibaren, bunun gibi lockdown eşleme dosyalarında bunu yapar. Yukarıdaki adımlara bak.",
    "Device IP is %@, one of this iPhone's own addresses, and iOS won't let an app connect to those. In Settings › Backup connection, set Device IP back to 10.7.0.1, the default: the tunnel's other end, not its own.":
        "Cihaz IP %@ — bu iPhone'un kendi adreslerinden biri ve iOS bir uygulamanın bunlara bağlanmasına izin vermez. Ayarlar › Yedek bağlantı'da Cihaz IP'yi varsayılan 10.7.0.1 değerine geri al: tünelin kendi ucu değil, öbür ucu.",
    "Join Wi-Fi": "Wi-Fi'a bağlan",
    "SideInstaller connects to this iPhone over Wi-Fi. In the Settings app, open Wi-Fi and join a network.":
        "SideInstaller bu iPhone'a Wi-Fi üzerinden bağlanır. Ayarlar uygulamasında Wi-Fi'ı aç ve bir ağa katıl.",
    "No Wi-Fi around? In the Settings app, open Personal Hotspot and turn on “Allow Others to Join”. Nobody has to join it.":
        "Yakında Wi-Fi yok mu? Ayarlar uygulamasında Kişisel Erişim Noktası'nı aç ve “Diğerleri Katılabilsin”i etkinleştir. Kimsenin katılması gerekmez.",
    "Couldn't connect to this iPhone": "Bu iPhone'a bağlanılamadı",
    "Add Loopback to it from SideInstaller: Settings › Backup connection.":
        "SideInstaller'dan ona Loopback'i ekle: Ayarlar › Yedek bağlantı.",
    "The address in Settings › Backup connection › Device IP is one this iPhone already holds, so there's nothing at the other end to connect to.":
        "Ayarlar › Yedek bağlantı › Cihaz IP'deki adres bu iPhone'un zaten sahip olduğu bir adres; diğer uçta bağlanacak bir şey yok.",
    "If you reach GitHub through a VPN or proxy app, turn it on, then tap Install again.":
        "GitHub'a bir VPN veya proxy uygulamasıyla ulaşıyorsan onu aç, sonra yeniden Yükle'ye dokun.",
    "Then tap Install.": "Sonra Yükle'ye dokun.",
    "From iOS 26.4 on it has to be a remote pairing file: this iPhone hangs up on apps that use a lockdown one, like jitterbugpair's.":
        "iOS 26.4'ten itibaren uzaktan eşleme dosyası olmalı: bu iPhone, jitterbugpair'inki gibi bir lockdown dosyası kullanan uygulamaların bağlantısını keser.",
    "The pairing file you imported is a lockdown one. Since iOS 26.4, this iPhone hangs up on apps that use those, so it can't connect, and a new one of the same kind won't either.":
        "İçe aktardığın eşleme dosyası bir lockdown dosyası. iOS 26.4'ten beri bu iPhone, bu tür dosyaları kullanan uygulamaların bağlantısını keser; bağlanamaz ve aynı türden yenisi de işe yaramaz.",
    "WireGuard is on, but nothing comes back through it. Turn on the tunnel named Loopback in it, then try again.":
        "WireGuard açık ama oradan hiçbir şey geri gelmiyor. İçindeki Loopback adlı tüneli aç, sonra yeniden dene.",
    "Turn on Loopback": "Loopback'i aç",
    "Set up Loopback": "Loopback'i kur",
    "Loopback is off": "Loopback kapalı",
    "Wi-Fi off": "Wi-Fi kapalı",
    "iOS only lets SideInstaller connect to this iPhone through a loopback VPN. You set it up once.":
        "iOS, SideInstaller'ın bu iPhone'a yalnızca bir geri döngü VPN'i üzerinden bağlanmasına izin verir. Bunu bir kez kurarsın.",
    "Loopback isn't on. Turn it on in WireGuard, then try again. If you haven't set it up yet, SideInstaller's Settings show how, under Backup connection.":
        "Loopback açık değil. WireGuard'da aç, sonra yeniden dene. Henüz kurmadıysan SideInstaller'ın Ayarlar'ında, Yedek bağlantı altında nasıl yapılacağı gösterilir.",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, then try again.":
        "SideInstaller bu iPhone'a Wi-Fi üzerinden bağlanır. Bir ağa katıl, sonra yeniden dene.",
    "SideInstaller connects to this iPhone over Wi-Fi, with Loopback on. With a lockdown pairing file made on a computer, it needs no VPN.":
        "SideInstaller bu iPhone'a, Loopback açıkken Wi-Fi üzerinden bağlanır. Bilgisayarda oluşturulmuş bir lockdown eşleme dosyasıyla VPN gerekmez.",
    "Ready": "Hazır",
    "Backup connection on": "Yedek bağlantı açık",
    "No Wi-Fi or hotspot": "Wi-Fi veya erişim noktası yok",
    "Couldn't connect": "Bağlanılamadı",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, or turn on Personal Hotspot, then try again.":
        "SideInstaller bu iPhone'a Wi-Fi üzerinden bağlanır. Bir ağa katıl ya da Kişisel Erişim Noktası'nı aç, sonra yeniden dene.",
    "Try the other network first: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot.":
        "Önce diğer ağı dene: Wi-Fi'daysan Kişisel Erişim Noktası'nı, Kişisel Erişim Noktası'ndaysan Wi-Fi'ı.",
    "SideInstaller couldn't connect to this iPhone. Try the other network: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot. If that doesn't work either, set up the backup connection: it's in SideInstaller's Settings, under Backup connection.":
        "SideInstaller bu iPhone'a bağlanamadı. Diğer ağı dene: Wi-Fi'daysan Kişisel Erişim Noktası'nı, Kişisel Erişim Noktası'ndaysan Wi-Fi'ı. O da olmazsa yedek bağlantıyı kur: SideInstaller'ın Ayarlar'ında, Yedek bağlantı altında.",
    "SideInstaller connects to this iPhone over Wi-Fi. No Wi-Fi around? Turn on Personal Hotspot instead: nobody has to join it.":
        "SideInstaller bu iPhone'a Wi-Fi üzerinden bağlanır. Yakında Wi-Fi yok mu? Bunun yerine Kişisel Erişim Noktası'nı aç: kimsenin katılması gerekmez.",
    "Use the backup connection": "Yedek bağlantıyı kullan",
    "Still not connecting? Use the backup connection:":
        "Hâlâ bağlanmıyor mu? Yedek bağlantıyı kullan:",
    "You only need this when SideInstaller can't connect to this iPhone by itself.":
        "Buna yalnızca SideInstaller bu iPhone'a kendi başına bağlanamadığında ihtiyacın olur.",
    "Loopback is a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "Loopback, ücretsiz WireGuard uygulamasında açtığın bir VPN'dir. Bu iPhone'da kalır ve internet trafiğini değil, yalnızca SideInstaller'ın bağlantısını taşır.",
    "It goes through Loopback, a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "Ücretsiz WireGuard uygulamasında açtığın bir VPN olan Loopback üzerinden geçer. Bu iPhone'da kalır ve internet trafiğini değil, yalnızca SideInstaller'ın bağlantısını taşır.",
    "Loopback works only on Wi-Fi, and only while SideInstaller is open.":
        "Loopback yalnızca Wi-Fi'da ve yalnızca SideInstaller açıkken çalışır.",
    "iOS runs one VPN at a time, so turning on Loopback turns off any other.":
        "iOS aynı anda tek VPN çalıştırır, bu yüzden Loopback'i açmak diğer VPN'leri kapatır.",
    "Backup connection": "Yedek bağlantı",
    "This iPhone is on mobile data, and iOS doesn't accept new connections over %@ then.":
        "Bu iPhone mobil veri kullanıyor ve iOS bu durumda %@ üzerinden yeni bağlantı kabul etmiyor.",
    "Wi-Fi or Personal Hotspot is simpler: with either on, SideInstaller connects by itself. Turn one on and try again.":
        "Wi-Fi veya Kişisel Erişim Noktası daha kolay: biri açıkken SideInstaller kendi başına bağlanır. Birini aç ve yeniden dene.",
    "Use Wi-Fi or Hotspot Instead": "Wi-Fi veya erişim noktası kullan",
    "Tap Airplane Mode to turn it on. Leave Wi-Fi off and %@ connected.":
        "Açmak için Uçak Modu'na dokun. Wi-Fi'ı kapalı, %@'i bağlı bırak.",
    "Airplane Mode is on, but %@ isn't connected. Connect it again.":
        "Uçak Modu açık ama %@ bağlı değil. Yeniden bağla.",
    "Connection": "Bağlantı",
    "Backup app": "Yedek uygulama",
    "This iPhone": "Bu iPhone",
    "SideInstaller connects to this iPhone by itself, over Wi-Fi or Personal Hotspot. The backup connection is only for when that doesn't work.":
        "SideInstaller bu iPhone'a Wi-Fi veya Kişisel Erişim Noktası üzerinden kendi başına bağlanır. Yedek bağlantı yalnızca bu işe yaramadığında gerekir.",
    "For where Apple is only reached through another VPN: iOS runs one VPN at a time. An install over the backup connection then waits while you switch to your VPN for the Apple sign-in, the download and the signing, and again while you switch back to Loopback to install.":
        "Apple'a yalnızca başka bir VPN üzerinden ulaşılabilen yerler için: iOS aynı anda tek VPN çalıştırır. Yedek bağlantı üzerinden yapılan bir yükleme; Apple oturumu, indirme ve imzalama için kendi VPN'ine geçmeni, ardından yüklemek için Loopback'e dönmeni bekler.",
    "Where the backup connection finds this iPhone. Leave it at 10.7.0.1 unless you changed LocalDevVPN's addresses.":
        "Yedek bağlantının bu iPhone'u bulduğu adres. LocalDevVPN'in adreslerini değiştirmediysen 10.7.0.1 olarak bırak.",
    "Started only when SideInstaller can't connect to this iPhone by itself.":
        "Yalnızca SideInstaller bu iPhone'a kendi başına bağlanamadığında başlatılır.",
    "Needs Wi-Fi on their iPhone": "Onların iPhone'unda Wi-Fi gerekir",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback: SideInstaller connects through it.":
        "App Store'dan WireGuard'ı indir ve sideinstaller.net/loopback'ten Loopback'i ekle: SideInstaller onun üzerinden bağlanır.",
    "Keep their iPhone on Wi-Fi: SideInstaller works over it.":
        "Onların iPhone'unu Wi-Fi'da tut: SideInstaller onun üzerinden çalışır.",

    // MARK: - Loopback: WireGuard, in place of LocalDevVPN
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, then try again: WireGuard stops in Airplane Mode, so it can't loop the connection back on mobile data.":
        "Bu iPhone mobil veri kullanıyor ve iOS bu durumda eşleme bağlantı noktasını kapalı tutuyor, bu yüzden %@:%d bağlantıyı reddetti. Wi-Fi'a bağlan, sonra yeniden dene: WireGuard Uçak Modu'nda durur, bu yüzden mobil veride bağlantıyı geri döndüremez.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. Check that Loopback is the VPN that's on and that Developer Mode is on (Settings › Privacy & Security › Developer Mode), then try again. If it still fails, restart the iPhone.":
        "%@:%d adresindeki bir şey bağlantıyı kabul etti ama bu iPhone'un eşleme bağlantı noktası gibi yanıt vermedi, başka hiçbir bağlantı noktası da öyle yanıt vermedi. Açık olan VPN'in Loopback olduğunu ve Geliştirici Modu'nun açık olduğunu (Ayarlar › Gizlilik ve Güvenlik › Geliştirici Modu) denetle, sonra yeniden dene. Yine olmazsa iPhone'u yeniden başlat.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. The iPhone's pairing service isn't answering. Close any other pairing or sideloading app, tap “Regenerate” under Tools › Pairing to pair this iPhone again, then try again. If it still fails, restart the iPhone and check that Loopback is the VPN that's on.":
        "%@:%d adresindeki bir şey bağlantıyı kabul etti ama bu iPhone'un eşleme bağlantı noktası gibi yanıt vermedi, başka hiçbir bağlantı noktası da öyle yanıt vermedi. iPhone'un eşleme servisi yanıt vermiyor. Başka eşleme ya da yan yükleme uygulamalarını kapat, bu iPhone'u yeniden eşlemek için Araçlar › Eşleme altında “Yeniden oluştur”a dokun, sonra yeniden dene. Yine olmazsa iPhone'u yeniden başlat ve açık olan VPN'in Loopback olduğunu denetle.",
    "Get WireGuard from the App Store.": "App Store'dan WireGuard'ı indir.",
    "Turn on Loopback in it. Then come back here — this continues automatically.":
        "Orada Loopback'i aç. Sonra buraya dön — bu otomatik devam eder.",
    "Close the other app": "Diğer uygulamayı kapat",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't.":
        "WireGuard açık ama ona başka bir uygulama (SideStore ya da siboot) yanıt veriyor, bu yüzden SideInstaller veremiyor.",
    "Swipe that app away in the App Switcher.":
        "Uygulama değiştiricide o uygulamayı yukarı kaydırarak kapat.",
    "Set it back to 10.7.0.1, the default: the tunnel's other end, which Loopback hands back to this iPhone. The tunnel's own end is the address the VPN app shows as this iPhone's.":
        "Varsayılan 10.7.0.1 değerine geri al: tünelin öbür ucu; Loopback onu bu iPhone'a geri verir. Tünelin kendi ucu, VPN uygulamasının bu iPhone'un adresi olarak gösterdiği adrestir.",
    "If you reach GitHub through a VPN or proxy app, turn off Loopback and turn that one on: iOS runs only one VPN at a time.":
        "GitHub'a bir VPN veya proxy uygulamasıyla ulaşıyorsan Loopback'i kapat ve onu aç: iOS aynı anda yalnızca bir VPN çalıştırır.",
    "Turn Loopback back on, then tap Install.": "Loopback'i yeniden aç, sonra Yükle'ye dokun.",
    "Madeira renews its own signing from now on, when it's open and Loopback is connected. SideInstaller gave it a sign-in for that: a token for Apple's developer service, not your password. Madeira can forget it under Settings › Signing.":
        "Madeira bundan sonra kendi imzasını yeniler; açıkken ve Loopback bağlıyken. SideInstaller bunun için bir oturum verdi: Apple'ın geliştirici hizmeti için jeton, parolan değil. Madeira Ayarlar › İmzalama altında bunu unutabilir.",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't. Close that app: swipe it away in the App Switcher. Then try again.":
        "WireGuard açık ama ona başka bir uygulama (SideStore ya da siboot) yanıt veriyor, bu yüzden SideInstaller veremiyor. O uygulamayı kapat: uygulama değiştiricide yukarı kaydır. Sonra yeniden dene.",
    "Tap Share Loopback.conf, pick WireGuard, and allow the VPN configuration.":
        "Loopback.conf'u paylaş'a dokun, WireGuard'ı seç ve VPN yapılandırmasına izin ver.",
    "Turn on Loopback in WireGuard, then come back here.":
        "WireGuard'da Loopback'i aç, sonra buraya dön.",
    "Share Loopback.conf": "Loopback.conf'u paylaş",
    "Still have LocalDevVPN? Connecting it works too.":
        "LocalDevVPN hâlâ sende mi? Onu bağlamak da işe yarar.",
    "iOS hands SideInstaller its own crashes the next time it opens. Crash logs from SideStore, LiveContainer and Madeira are read from this iPhone.":
        "iOS, SideInstaller'ın kendi çökmelerini bir sonraki açılışta iletir. SideStore, LiveContainer ve Madeira çökme günlükleri bu iPhone'dan okunur.",
    "LocalDevVPN didn't open, so it isn't installed. It's gone from the App Store: use Loopback in WireGuard instead.":
        "LocalDevVPN açılmadı, yani yüklü değil. App Store'dan kaldırıldı: bunun yerine WireGuard'da Loopback'i kullan.",
    "Off": "Kapalı",
    "On": "Açık",
    "On · %@": "Açık · %@",
    "Needs Loopback on their iPhone": "Onların iPhone'unda Loopback gerekir",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback. In SideStore's settings, turn on EMProxy (WireGuard) Server: SideStore works through it.":
        "App Store'dan WireGuard'ı indir ve sideinstaller.net/loopback'ten Loopback'i ekle. SideStore'un ayarlarında EMProxy (WireGuard) Server'ı aç: SideStore onun üzerinden çalışır.",

    // MARK: - Customize: tweaks and entitlements
    "Customize %@":
        "%@ uygulamasını özelleştir",
    "Change its name, icon or identifier, inject tweaks or add entitlements before it's signed.":
        "İmzalanmadan önce adını, simgesini veya kimliğini değiştir, tweak enjekte et ya da yetki ekle.",
    "Installs and refreshes are signed with your changes. Open it and tap Reset to go back to the build as published.":
        "Yüklemeler ve yenilemeler değişikliklerinle imzalanır. Yayımlandığı hâline dönmek için aç ve Sıfırla'ya dokun.",
    "%@ has no room left for another library to load.":
        "%@ içinde yüklenecek başka bir kütüphane için yer kalmadı.",
    "%@ has no tweak library in it.": "%@ içinde tweak kütüphanesi yok.",
    "%@ isn't a .deb, .dylib or .framework.": "%@ bir .deb, .dylib veya .framework değil.",
    "%@ isn't a list of entitlements.": "%@ bir yetki listesi değil.",
    "%@ isn't built for this iPhone (arm64).": "%@ bu iPhone (arm64) için derlenmemiş.",
    "%d items": "%d öğe",
    "1 item": "1 öğe",
    "%d keys": "%d anahtar",
    "1 key": "1 anahtar",
    "A .deb, .dylib or .framework. Its libraries are copied into the app, which loads them when it opens. Tweaks that hook with Substrate get ElleKit added, which can hook only a few functions on an iPhone that isn't jailbroken.":
        "Bir .deb, .dylib veya .framework. İçindeki kütüphaneler uygulamaya kopyalanır ve uygulama açılırken yüklenir. Substrate ile hook yapan tweak'lere ElleKit eklenir; jailbreak'siz bir iPhone'da ElleKit yalnızca birkaç fonksiyona hook yapabilir.",
    "Add a tweak": "Tweak ekle",
    "Brings %d more libraries": "%d kütüphane daha getiriyor",
    "Brings 1 more library": "1 kütüphane daha getiriyor",
    "Changed": "Değiştirildi",
    "Choose an entitlements file": "Yetki dosyası seç",
    "Choose another file": "Başka bir dosya seç",
    "Couldn't unpack %@: %@": "%@ açılamadı: %@",
    "From a file": "Dosyadan",
    "Hooks with Substrate, so ElleKit is added":
        "Substrate ile hook yapıyor, bu yüzden ElleKit ekleniyor",
    "In this file": "Bu dosyada",
    "Inject into extensions too": "Uzantılara da enjekte et",
    "Its entitlements are signed in on top of the ones your provisioning profile gives, replacing any with the same name. The App ID and team always come from the profile. One the profile doesn't allow stops the app installing, and a free Apple ID allows few.":
        "Dosyadaki yetkiler, hazırlama profilinin verdiklerinin üzerine imzalanır ve aynı adı taşıyanların yerini alır. App ID ve ekip her zaman profilden gelir. Profilin izin vermediği bir yetki uygulamanın yüklenmesini engeller; ücretsiz bir Apple Kimliği çok azına izin verir.",
    "Loads %@": "%@ yükler",
    "Needs %@, which no tweak here adds, so the app may not open.":
        "%@ gerekiyor ama buradaki hiçbir tweak bunu eklemiyor, bu yüzden uygulama açılmayabilir.",
    "Reading…": "Okunuyor…",
    "SideInstaller's copy of ElleKit is missing, so a tweak that needs Substrate can't be added.":
        "SideInstaller'ın ElleKit kopyası eksik, bu yüzden Substrate gerektiren bir tweak eklenemiyor.",
    "Signed with the Apple ID as you customized it, without a pairing file.":
        "Özelleştirdiğin hâliyle Apple Kimliği ile imzalanır, eşleştirme dosyası olmadan.",
    "Tweaks": "Tweak'ler",
    "Widgets, share sheets and the app's other extensions load the tweaks as well.":
        "Widget'lar, paylaşım menüleri ve uygulamanın diğer uzantıları da tweak'leri yükler.",

    // MARK: - Customize (custom .ipa)

    "%d of %d": "%d / %d",
    "%d system libraries aren't shown.": "%d sistem kitaplığı gösterilmiyor.",
    "A new identifier installs a separate copy of the app, with its own data, and takes one of your Apple ID's App IDs.":
        "Yeni bir tanımlayıcı, uygulamanın kendi verileriyle ayrı bir kopyasını yükler ve Apple kimliğinin App ID'lerinden birini kullanır.",
    "A new name is written over the app's translated names as well, which the Home Screen shows first.":
        "Yeni ad, uygulamanın çevrilmiş adlarının da üzerine yazılır; Ana Ekran önce onları gösterir.",
    "Alternate icons": "Alternatif simgeler",
    "App features": "Uygulama özellikleri",
    "Appearance": "Görünüm",
    "Change icon": "Simgeyi değiştir",
    "Choose from Files": "Dosyalar'dan seç",
    "Choose from Photos": "Fotoğraflar'dan seç",
    "Couldn't change %@ before signing: %@": "%@ imzalamadan önce değiştirilemedi: %@",
    "Couldn't save the changes": "Değişiklikler kaydedilemedi",
    "Couldn't unpack %@ to change it: %@": "%@ değiştirmek için açılamadı: %@",
    "Customization": "Özelleştirme",
    "Customize": "Özelleştir",
    "Dark": "Koyu",
    "Default": "Varsayılan",
    "Default (%@)": "Varsayılan (%@)",
    "Document browser": "Belge tarayıcısı",
    "Existing dylibs": "Mevcut dylib'ler",
    "Experiments": "Deneysel",
    "Frameworks": "Framework'ler",
    "Frameworks & PlugIns": "Framework'ler ve PlugIn'ler",
    "Game Mode": "Oyun Modu",
    "General": "Genel",
    "Hidden": "Gizli",
    "Identifier": "Tanımlayıcı",
    "Install as it is": "Olduğu gibi yükle",
    "Lasts 7 days": "7 gün geçerli",
    "Lasts a year": "Bir yıl geçerli",
    "Light": "Açık",
    "Links meant for the app stop opening it.": "Uygulamaya giden bağlantılar artık onu açmaz.",
    "Liquid Glass": "Liquid Glass",
    "Minimum iOS": "En düşük iOS",
    "Modify": "Değiştir",
    "No Apple ID": "Apple kimliği yok",
    "Off keeps the look from before iOS 26. On makes the app report the iOS 26 SDK, so iOS draws it with Liquid Glass; not every app copes.":
        "Kapalı, iOS 26 öncesi görünümü korur. Açık, uygulamanın iOS 26 SDK'sını bildirmesini sağlar, böylece iOS onu Liquid Glass ile çizer; her uygulama bunu kaldıramaz.",
    "PlugIns": "PlugIn'ler",
    "ProMotion (120 Hz)": "ProMotion (120 Hz)",
    "Properties": "Özellikler",
    "Removal": "Kaldırma",
    "Remove URL schemes": "URL şemalarını kaldır",
    "Rename translations too": "Çevirileri de yeniden adlandır",
    "Reset": "Sıfırla",
    "Show its files in Files": "Dosyalarını Dosyalar'da göster",
    "SideInstaller can't read this IPA's app, so there's nothing to change. It can still try to install it as it is.":
        "SideInstaller bu IPA'daki uygulamayı okuyamıyor, bu yüzden değiştirilecek bir şey yok. Yine de olduğu gibi yüklemeyi deneyebilir.",
    "Signing": "İmzalama",
    "Signing adds your team ID to the end, as with every app SideInstaller installs.":
        "İmzalama, SideInstaller'ın yüklediği her uygulamada olduğu gibi sona ekip kimliğini ekler.",
    "Signing adds your team ID, so it installs as %@.":
        "İmzalama ekip kimliğini ekler, bu yüzden %@ olarak yüklenir.",
    "The app has no Info.plist to change.": "Uygulamada değiştirilecek bir Info.plist yok.",
    "The app loads nothing of its own.": "Uygulama kendine ait hiçbir şey yüklemiyor.",
    "This app has no frameworks or extensions.": "Bu uygulamada framework ya da uzantı yok.",
    "Turn one off and the app stops loading it: that's how to take out a tweak injected into it. Turning off one the app needs keeps it from opening.":
        "Birini kapatırsan uygulama onu artık yüklemez: enjekte edilmiş bir tweak böyle çıkarılır. Uygulamanın ihtiyaç duyduğu birini kapatmak açılmasını engeller.",
    "Turn one off to leave it out of the app. Widgets, share sheets and other extensions can go without harm; an app won't open without a framework it needs.":
        "Birini kapatırsan uygulamanın dışında kalır. Widget'lar, paylaşım menüleri ve diğer uzantılar sorunsuz çıkarılabilir; uygulama ihtiyaç duyduğu bir framework olmadan açılmaz.",
    "Unknown": "Bilinmiyor",
    "Use the app's own icon": "Uygulamanın kendi simgesini kullan",
    "Use the app's own: %@": "Orijinalini kullan: %@",
    "iPad full screen": "iPad'de tam ekran",

    // MARK: - Signing with an imported certificate

    "Development": "Geliştirme",
    "Ad Hoc": "Ad Hoc",
    "Enterprise": "Kurumsal",
    "This provisioning profile wasn't made for this certificate. Use the profile that lists it.":
        "Bu sağlama profili bu sertifika için oluşturulmamış. Sertifikayı içeren profili kullan.",
    "This is an App Store profile: iOS takes apps signed with it only from the App Store or TestFlight. Use a development, ad hoc or enterprise profile.":
        "Bu bir App Store profili: iOS bununla imzalanan uygulamaları yalnızca App Store'dan veya TestFlight'tan kabul eder. Geliştirme, ad hoc ya da kurumsal bir profil kullan.",
    "This provisioning profile isn't for iOS.": "Bu sağlama profili iOS için değil.",
    "This provisioning profile has expired.": "Bu sağlama profilinin süresi doldu.",
    "This certificate has expired.": "Bu sertifikanın süresi doldu.",
    "SideInstaller can't tell who issued this certificate, so iOS wouldn't trust apps signed with it. Export the .p12 again with its issuer included.":
        "SideInstaller bu sertifikayı kimin verdiğini anlayamıyor, bu yüzden iOS bununla imzalanan uygulamalara güvenmez. .p12 dosyasını, sertifikayı vereni de içerecek şekilde yeniden dışa aktar.",
    "That password doesn't open the .p12 file.": "Bu parola .p12 dosyasını açmıyor.",
    "Couldn't read the files: %@": "Dosyalar okunamadı: %@",
    "Couldn't save the certificate: %@": "Sertifika kaydedilemedi: %@",
    "The certificate “%@” can't be read anymore. Import it again under Settings › Signing.":
        "“%@” sertifikası artık okunamıyor. Ayarlar › İmzalama bölümünden yeniden içe aktar.",
    "Import Certificate": "Sertifikayı İçe Aktar",
    "Remove this certificate?": "Bu sertifika kaldırılsın mı?",
    "“%@” and its provisioning profile will be deleted from this iPhone. Apps already signed with it keep working until it runs out.":
        "“%@” ve sağlama profili bu iPhone'dan silinecek. Bununla imzalanmış uygulamalar süresi dolana kadar çalışmaya devam eder.",
    "Apple ID": "Apple kimliği",
    "This iPhone isn't in its provisioning profile.": "Bu iPhone sağlama profilinde yok.",
    "Until %@": "%@ tarihine kadar",
    "Certificate": "Sertifika",
    "Provisioning profile": "Sağlama profili",
    "Choose Files": "Dosyaları Seç",
    "The .p12's password, if it has one. It's kept in this iPhone's keychain.":
        "Varsa .p12 dosyasının parolası. Bu iPhone'un anahtar zincirinde saklanır.",
    "Use your certificate": "Sertifikanı kullan",
    "The saved password no longer opens your certificate. Import it again under Settings › Signing.":
        "Kayıtlı parola artık sertifikanı açmıyor. Ayarlar › İmzalama bölümünden yeniden içe aktar.",
    "Your provisioning profile “%@” doesn't list this iPhone (%@). Add the iPhone to it in your developer account, then download the profile again and import it under Settings › Signing.":
        "“%@” sağlama profilin bu iPhone'u (%@) içermiyor. Geliştirici hesabında iPhone'u profile ekle, ardından profili yeniden indir ve Ayarlar › İmzalama bölümünden içe aktar.",
    "“%@” has run out. Import a new certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "“%@” süresi doldu. Ayarlar › İmzalama bölümünden yeni bir sertifika ve profil içe aktar ya da orada Apple kimliğini seç.",
    "SideStore can't be signed with your certificate: its profile has no SideStore app group, and SideStore won't start without one. Pick your Apple ID under Settings › Signing, then install SideStore again.":
        "SideStore sertifikanla imzalanamıyor: profilinde SideStore uygulama grubu yok ve SideStore bu olmadan açılmıyor. Ayarlar › İmzalama bölümünden Apple kimliğini seç, sonra SideStore'u yeniden yükle.",
    "Couldn't import the certificate from that link: %@": "Bu bağlantıdaki sertifika içe aktarılamadı: %@",
    "Its signing lasts until %@, when your certificate or profile runs out.":
        "İmzası, sertifikanın veya profilin süresinin dolduğu %@ tarihine kadar geçerli.",
    "Tap “%@” under “Enterprise App”, then tap Trust.":
        "“Kurumsal Uygulama” altındaki “%@” ögesine dokun, sonra Güven'e dokun.",
    "Next: set up %@": "Sıradaki: %@ kurulumu",
    "Signs with your certificate “%@”": "“%@” sertifikanla imzalar",
    "A link sent SideInstaller a certificate and its provisioning profile. Only import them if you asked for them: Install and refreshes will sign with them in place of your Apple ID. You can switch back under Settings › Signing.":
        "Bir bağlantı SideInstaller'a bir sertifika ve sağlama profilini gönderdi. Yalnızca sen istediysen içe aktar: Yükleme ve yenilemeler bundan sonra Apple kimliğin yerine bunlarla imzalayacak. Ayarlar › İmzalama bölümünden geri dönebilirsin.",
    "Refreshed.": "Yenilendi.",
    "Signed with your certificate, it installs as %@.": "Sertifikanla imzalandığında %@ olarak yüklenir.",
    "A new identifier installs a separate copy of the app, with its own data.":
        "Yeni bir tanımlayıcı, uygulamanın kendi verileriyle ayrı bir kopyasını yükler.",
    "That link was meant to carry a certificate and its provisioning profile, but what it holds can't be read.":
        "Bu bağlantı bir sertifika ve sağlama profilini taşıyacaktı, ancak içeriği okunamıyor.",
    "Couldn't get your certificate from sideinstaller.net: %@": "Sertifikan sideinstaller.net'ten alınamadı: %@",
    "Couldn't reach sideinstaller.net: %@": "sideinstaller.net'e ulaşılamadı: %@",
    "Downloading your certificate from sideinstaller.net…": "Sertifikan sideinstaller.net'ten indiriliyor…",
    "Getting your certificate": "Sertifikan alınıyor",
    "Pick the .p12 and the .mobileprovision, together or one at a time, or the .zip they came in.":
        ".p12 ve .mobileprovision dosyalarını birlikte ya da tek tek seç veya geldikleri .zip dosyasını seç.",
    "That .zip doesn't hold a .p12 and a .mobileprovision.": "Bu .zip dosyasında .p12 ve .mobileprovision yok.",
    "That link was meant to bring your certificate from sideinstaller.net, but its order number can't be read.":
        "Bu bağlantı sertifikanı sideinstaller.net'ten getirecekti, ancak sipariş numarası okunamıyor.",
    "There's no order at that link. Open it again from the email Stripe sent you.":
        "Bu bağlantıda bir sipariş yok. Stripe'ın gönderdiği e-postadan yeniden aç.",
    "This order couldn't be finished. You'll get the certificate or a full refund: ask on the Discord with the email you paid with.":
        "Bu sipariş tamamlanamadı. Sertifikayı ya da tam iade alacaksın: ödeme yaptığın e-postayla Discord'da sor.",
    "This order has no certificate to download yet.": "Bu siparişin henüz indirilecek bir sertifikası yok.",
    "This order hasn't been paid for, so it has no certificate.":
        "Bu siparişin ödemesi yapılmadı, bu yüzden sertifikası yok.",
    "This order was refunded, so it has no certificate.": "Bu sipariş iade edildi, bu yüzden sertifikası yok.",
    "This order's payment is disputed, so its certificate can't be downloaded.":
        "Bu siparişin ödemesine itiraz edildi, bu yüzden sertifikası indirilemez.",
    "Use your sideinstaller.net certificate?": "sideinstaller.net sertifikan kullanılsın mı?",
    "Your certificate from sideinstaller.net is ready. Once it's imported, Install and refreshes sign with it in place of your Apple ID. You can switch back under Settings › Signing.":
        "sideinstaller.net sertifikan hazır. İçe aktarıldıktan sonra yükleme ve yenilemeler Apple kimliğin yerine bununla imzalar. Ayarlar › İmzalama bölümünden geri dönebilirsin.",
    "Your certificate is still being made. Open the link again in a minute.":
        "Sertifikan hâlâ hazırlanıyor. Bağlantıyı bir dakika sonra yeniden aç.",
    "sideinstaller.net couldn't hand over the certificate just now. Try again in a few minutes.":
        "sideinstaller.net şu anda sertifikayı veremedi. Birkaç dakika sonra yeniden dene.",

    // MARK: - Re-signing SideInstaller itself
    "Copy SideInstaller": "SideInstaller'ı kopyala",
    "Couldn't remove the old copy: %@. Delete it from the Home Screen instead.":
        "Eski kopya kaldırılamadı: %@. Bunun yerine Ana Ekran'dan sil.",
    "Couldn't take in the certificate the old SideInstaller handed over: %@. Import it under Settings › Signing.":
        "Eski SideInstaller'ın devrettiği sertifika alınamadı: %@. Ayarlar › İmzalama'dan içe aktar.",
    "First trust it: open Settings › General › VPN & Device Management, tap “%@” under “Enterprise App”, then tap Trust.":
        "Önce ona güven: Ayarlar › Genel › VPN ve Aygıt Yönetimi'ni aç, “Kurumsal Uygulama” altındaki “%@” ögesine dokun, sonra Güven'e dokun.",
    "Hand over your certificate": "Sertifikanı devret",
    "Install the new SideInstaller": "Yeni SideInstaller'ı yükle",
    "It already has your certificate and pairing file, and offers to remove this copy, which stops opening in a few days.":
        "Sertifikan ve eşleştirme dosyan zaten onda; birkaç gün içinde açılmayı bırakacak bu kopyayı kaldırmayı da önerir.",
    "It's signed with a free Apple ID's 7-day certificate. Re-sign it with “%@” and it lasts until %@. It installs as a new copy, with your certificate and pairing file.":
        "Ücretsiz bir Apple kimliğinin 7 günlük sertifikasıyla imzalı. “%@” ile yeniden imzalarsan %@ tarihine kadar dayanır. Sertifikan ve eşleştirme dosyanla birlikte yeni bir kopya olarak yüklenir.",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy, on a free Apple ID's 7 days, can go: removing it deletes its data too.":
        "%@ ile %@ tarihine kadar imzalı; sertifikan ve eşleştirme dosyan da onda. Ücretsiz bir Apple kimliğinin 7 gününde çalışan eski kopya gidebilir: kaldırmak verilerini de siler.",
    "Keep it for now": "Şimdilik kalsın",
    "Next: switch to the new SideInstaller": "Sonraki adım: yeni SideInstaller'a geç",
    "Open the new SideInstaller. Both copies are on your Home Screen now: the new one is on its last page, or in the App Library.":
        "Yeni SideInstaller'ı aç. İki kopya da şu anda Ana Ekran'da: yenisi son sayfada ya da Uygulama Arşivi'nde.",
    "Re-sign SideInstaller": "SideInstaller'ı yeniden imzala",
    "Re-sign again": "Yeniden imzala",
    "Re-signing SideInstaller": "SideInstaller yeniden imzalanıyor",
    "Remove the old copy": "Eski kopyayı kaldır",
    "SideInstaller needs a pairing file to remove the old copy. Import one, or delete the old copy from the Home Screen.":
        "SideInstaller'ın eski kopyayı kaldırmak için bir eşleştirme dosyasına ihtiyacı var. Bir tane içe aktar ya da eski kopyayı Ana Ekran'dan sil.",
    "SideInstaller stops opening in %d days": "SideInstaller %d gün sonra açılmayacak",
    "SideInstaller stops opening tomorrow": "SideInstaller yarın açılmayacak",
    "Switch to the new SideInstaller": "Yeni SideInstaller'a geç",
    "The SideInstaller signed with “%@” is installed beside this one. Open it: it's on your Home Screen's last page, or in the App Library, and offers to remove this copy.":
        "“%@” ile imzalı SideInstaller bunun yanına yüklendi. Onu aç: Ana Ekran'ın son sayfasında ya da Uygulama Arşivi'nde; bu kopyayı kaldırmayı önerir.",
    "This is your new SideInstaller": "Bu senin yeni SideInstaller'ın",
    "Sign it with your certificate": "Sertifikanla imzala",
    "Unpack the new version": "Yeni sürümü aç",
    "It already has your certificate and pairing file, and offers to remove this copy.":
        "Sertifikan ve eşleştirme dosyan zaten onda; bu kopyayı kaldırmayı da önerir.",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy can go: removing it deletes its data too.":
        "“%@” ile %@ tarihine kadar imzalı; sertifikan ve eşleştirme dosyan da onda. Eski kopya gidebilir: kaldırmak verilerini de siler.",
    // Certificates › Import Certificate (a .p12 from another device)
    "Exported this Apple ID's certificate on another iPhone or iPad? Import the .p12 file and SideInstaller signs with it here too, so on a free Apple ID neither device has to revoke the other's.":
        "Bu Apple kimliğinin sertifikasını başka bir iPhone veya iPad'de dışa mı aktardın? .p12 dosyasını içe aktar, SideInstaller burada da onunla imzalar; böylece ücretsiz bir Apple kimliğinde iki cihaz birbirinin sertifikasını iptal etmek zorunda kalmaz.",
    "The password chosen when the certificate was exported. Leave it empty if there was none.":
        "Sertifika dışa aktarılırken seçilen parola. Parola yoksa boş bırak.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed.":
        "Bu sertifika bu Apple kimliğine ait değil: iptal edilmiş veya başka bir Apple kimliğine ait. Hiçbir şey değişmedi.",
    "That file couldn't be opened: the password is wrong, or it isn't a .p12 certificate. Nothing was changed.":
        "Bu dosya açılamadı: parola yanlış veya dosya bir .p12 sertifikası değil. Hiçbir şey değişmedi.",
    "Choose File": "Dosya Seç",
    "Check for loopback even without a VPN": "VPN olmadan da geri döngünün çalışıp çalışmadığını denetle",
    "Traffic goes through your local network. Enable this only on a network you control. Networks with the same interface and subnet share this setting.": "Trafik yerel ağınız üzerinden geçer. Bu seçeneği yalnızca sizin yönettiğiniz bir ağda açın. Aynı arayüzü ve alt ağı kullanan ağlar bu ayarı paylaşır.",
    "Pause to switch VPNs":
        "VPN değiştirmek için duraklat",
    "Switch to your VPN":
        "Kendi VPN'ine geç",
    "SideInstaller has what it needs from this iPhone for now. Next it signs in to Apple, downloads the app and has Apple sign it.":
        "SideInstaller şimdilik bu iPhone'dan ihtiyacı olanı aldı. Şimdi Apple'da oturum açacak, uygulamayı indirecek ve Apple'a imzalatacak.",
    "Turn on the VPN you reach Apple with. iOS turns Loopback off by itself.":
        "Apple'a ulaşmak için kullandığın VPN'i aç. iOS, Loopback'i kendiliğinden kapatır.",
    "Come back here and tap Continue.": "Buraya dön ve Devam et'e dokun.",
    "Come back here and tap Continue. SideInstaller asks for Loopback again when it's time to install.":
        "Buraya dön ve Devam et'e dokun. Yükleme zamanı geldiğinde SideInstaller yeniden Loopback'i ister.",
    "Turn on your own VPN, then open SideInstaller and tap Continue.":
        "Kendi VPN'ini aç, sonra SideInstaller'ı açıp Devam et'e dokun.",

    // MARK: - Settings › Anisette Server › Client config

    "That isn't an anisette client config. SideStore, siboot and SideInstaller export one as a .json file.":
        "Bu bir anisette istemci yapılandırması değil. SideStore, siboot ve SideInstaller bunu .json dosyası olarak dışa aktarır.",
    "no anisette servers configured": "yapılandırılmış anisette sunucusu yok",
    "The anisette server didn't say: %@": "Anisette sunucusu söylemedi: %@",
    "Client": "İstemci",
    "Client info": "İstemci bilgisi",
    "User agent": "User agent",
    "Device ID": "Cihaz kimliği",
    "Made by SideInstaller": "SideInstaller oluşturur",
    "Local user ID": "Yerel kullanıcı kimliği",
    "Serial number": "Seri numarası",
    "Not sent": "Gönderilmez",
    "The server's": "Sunucununki",
    "Routing info": "Yönlendirme bilgisi",
    "Locale and Xcode": "Dil ve Xcode",
    "Locale": "Dil",
    "Time zone": "Saat dilimi",
    "Xcode version": "Xcode sürümü",
    "Client config": "İstemci yapılandırması",
    "Reset the client config?": "İstemci yapılandırması sıfırlansın mı?",
    "SideInstaller goes back to its own values.": "SideInstaller kendi değerlerine döner.",
    "Use the server's": "Sunucununkini kullan",
    "What SideInstaller tells Apple about the device it signs in from. An empty field is SideInstaller's own value; with others, Apple may refuse the sign-in. The file is the one SideStore and siboot use.":
        "SideInstaller'ın giriş yaptığı cihaz hakkında Apple'a söyledikleri. Boş alanda SideInstaller'ın kendi değeri kullanılır; başka değerlerle Apple girişi reddedebilir. Dosya, SideStore ve siboot'un kullandığı dosyadır.",
    "Apple refuses “<macOS;…>”. Write “<Mac OS X;…>”.":
        "Apple “<macOS;…>” değerini reddediyor. “<Mac OS X;…>” yaz.",
    "Discard changes": "Değişiklikleri at",
    "The client config can't be changed while an app is being installed or refreshed.":
        "Bir uygulama yüklenirken veya yenilenirken istemci yapılandırması değiştirilemez.",
    "%@ can't be that: only plain letters, digits and signs, on one line.":
        "%@ bu olamaz: tek satırda yalnızca düz harfler, rakamlar ve işaretler.",
    "Saved. Apple takes this for another device, so SideInstaller signs in again and may ask you for a code.":
        "Kaydedildi. Apple bunu başka bir cihaz sayar, bu yüzden SideInstaller yeniden giriş yapar ve senden kod isteyebilir.",
    "Saved.": "Kaydedildi.",
    "That's what %@ says. Save to use it.": "%@ böyle söylüyor. Kullanmak için kaydet.",
    "Read %@. Save to use it.": "%@ okundu. Kullanmak için kaydet.",

    // MARK: - Developer portal

    "Deleting %d of %d": "Siliniyor: %d / %d",
    "Apple kept %d of %d: %@": "Apple %d / %d tanesini tuttu: %@",
    "Saved. %@ gets its app groups once it's signed and installed again.":
        "Kaydedildi. %@, yeniden imzalanıp yüklendiğinde uygulama gruplarını alacak.",
    "Apple sent no provisioning profile.": "Apple sağlama profili göndermedi.",
    "Developer portal": "Geliştirici portalı",
    "Load": "Yükle",
    "Refused": "Reddedildi",
    "App IDs": "App ID'ler",
    "Provisioning profiles": "Sağlama profilleri",
    "App groups": "Uygulama grupları",
    "Devices": "Cihazlar",
    "Search by name or identifier": "Ada veya tanımlayıcıya göre ara",
    "Apple refused this list: %@": "Apple bu listeyi reddetti: %@",
    "Delete all": "Tümünü sil",
    "Each app signed for your team has one, by its bundle ID.":
        "Ekibin için imzalanan her uygulamanın, paket kimliğine göre bir tane App ID'si vardır.",
    "A free Apple ID gets 10 in 7 days, and each expires after 7 days.":
        "Ücretsiz bir Apple kimliği 7 günde 10 tane alır ve her birinin süresi 7 gün sonra dolar.",
    "%d left now.": "Şu anda %d tane kaldı.",
    "What lets an app run on your team's devices. SideInstaller gets the one an app needs as it installs or refreshes it.":
        "Bir uygulamanın ekibinin cihazlarında çalışmasını sağlar. SideInstaller, bir uygulamanın ihtiyaç duyduğu profili onu yüklerken veya yenilerken alır.",
    "Apps in the same group share files. Which ones an app may use is set on its App ID.":
        "Aynı gruptaki uygulamalar dosya paylaşır. Bir uygulamanın hangilerini kullanabileceği App ID'sinde ayarlanır.",
    "Apps signed for your team run on these.": "Ekibin için imzalanan uygulamalar bunlarda çalışır.",
    "Register an App ID": "App ID kaydet",
    "Add an app group": "Uygulama grubu ekle",
    "Register a device": "Cihaz kaydet",
    "Nothing here yet.": "Burada henüz bir şey yok.",
    "Save the file": "Dosyayı kaydet",
    "Copy the identifier": "Tanımlayıcıyı kopyala",
    "Disabled": "Devre dışı",
    "Copy the UDID": "UDID'yi kopyala",
    "Options": "Seçenekler",
    "Delete this App ID?": "Bu App ID silinsin mi?",
    "Delete this profile?": "Bu profil silinsin mi?",
    "Delete all %d profiles?": "%d profilin tümü silinsin mi?",
    "Delete this app group?": "Bu uygulama grubu silinsin mi?",
    "Remove this device?": "Bu cihaz kaldırılsın mı?",
    "Its provisioning profiles go with it.": "Sağlama profilleri de onunla birlikte silinir.",
    "It doesn't give back one of your 10: “%@” stays taken until %@, and an app that uses it can't be refreshed until then.":
        "10 hakkından birini geri vermez: “%@”, %@ tarihine kadar dolu kalır ve onu kullanan bir uygulama o zamana kadar yenilenemez.",
    "“%@” goes from Apple's portal. Installed apps keep opening until they expire.":
        "“%@” Apple'ın portalından kalkar. Yüklü uygulamalar süreleri dolana kadar açılmaya devam eder.",
    "Those made by hand too. Installed apps keep opening until they expire, and Apple makes a new profile at the next install or refresh.":
        "Elle yapılanlar da dahil. Yüklü uygulamalar süreleri dolana kadar açılmaya devam eder ve Apple bir sonraki yükleme veya yenilemede yeni bir profil oluşturur.",
    "Apps that share files through “%@” can't once they're signed again.":
        "“%@” üzerinden dosya paylaşan uygulamalar yeniden imzalandıklarında bunu yapamaz.",
    "Profiles made for “%@” stop counting for it. Apple may keep it in the list as disabled, and on a paid team it still takes its place this membership year.":
        "“%@” için yapılan profiller artık onun için geçerli olmaz. Apple onu listede devre dışı olarak tutabilir ve ücretli bir ekipte bu üyelik yılı boyunca yerini kaplamaya devam eder.",
    "Kind": "Tür",
    "iPhone, iPad or Apple Watch": "iPhone, iPad veya Apple Watch",
    "The bundle ID the app is signed with.": "Uygulamanın imzalandığı paket kimliği.",
    "The identifier apps use for the group. It starts with “group.”.":
        "Uygulamaların grup için kullandığı tanımlayıcı. “group.” ile başlar.",
    "The device's UDID, as a computer shows it in Finder or iTunes.":
        "Bilgisayarın Finder'da veya iTunes'da gösterdiği cihaz UDID'si.",
    "A bundle ID looks like com.example.app: letters, digits, dots and hyphens.":
        "Paket kimliği com.example.app gibi görünür: harfler, rakamlar, noktalar ve kısa çizgiler.",
    "An app group's identifier starts with “group.”, like group.com.example.app.":
        "Uygulama grubu tanımlayıcısı, group.com.example.app gibi “group.” ile başlar.",
    "That isn't a UDID: 40 letters and digits, or 8, a hyphen and 16.":
        "Bu bir UDID değil: 40 harf ve rakam ya da 8, bir kısa çizgi ve 16 olmalı.",
    "Bundle ID": "Paket kimliği",
    "Expires": "Sona erme",
    "Save profile": "Profili kaydet",
    "None on.": "Açık olan yok.",
    "Add capabilities": "Yetenek ekle",
    "It has app groups on. Apple tells which only in its profile.":
        "Uygulama grupları açık. Apple hangileri olduğunu yalnızca profilinde söyler.",
    "Read its app groups": "Uygulama gruplarını oku",
    "Your team's app groups aren't loaded.": "Ekibinin uygulama grupları yüklü değil.",
    "Your team has no app groups yet. Add one under App groups.":
        "Ekibinin henüz uygulama grubu yok. Uygulama grupları bölümünden bir tane ekle.",
    "Saving puts these in place of the ones it has.": "Kaydettiğinde bunlar elindekilerin yerini alır.",

    // MARK: - Client config and the daily refresh

    "You set the client config by hand, and Apple may not take it. Reset it in Settings › Anisette Server › Client config.":
        "İstemci yapılandırmasını elle ayarladın ve Apple bunu kabul etmeyebilir. Ayarlar › Anisette sunucusu › İstemci yapılandırması bölümünden sıfırla.",
    "Refresh every day": "Her gün yenile",
    "In the Shortcuts app, make a new shortcut.": "Kestirmeler uygulamasında yeni bir kestirme oluştur.",
    "Add “Set VPN”, and have it connect to Loopback.":
        "“VPN’i Ayarla” ekle ve Loopback'e bağlanmasını sağla.",
    "Add SideInstaller's “Refresh All Apps”, then “Show Notification” with its result.":
        "SideInstaller'ın “Refresh All Apps” eylemini, ardından sonucuyla “Bildirimi Göster” eylemini ekle.",
    "Under Automation, add “Time of Day”: Daily and Run Immediately. Then pick the shortcut.":
        "Otomasyon bölümünde “Günün belirli bir saati” ekle: Her gün ve Hemen Çalıştır. Sonra kestirmeyi seç.",
    "Open Shortcuts": "Kestirmeler'i aç",

    // MARK: - JIT in LiveContainer, and from Shortcuts

    "LiveContainer doesn't have %@ any more, or hides or locks it. Load the apps again.":
        "%@ artık LiveContainer'da yok ya da gizli veya kilitli. Uygulamaları yeniden yükle.",
    "%@ isn't on this iPhone, or isn't signed so that a debugger can attach to it.":
        "%@ bu iPhone'da yok ya da hata ayıklayıcının bağlanabileceği şekilde imzalanmamış.",
    "%@ quit before JIT was on.": "%@, JIT açılmadan kapandı.",
    "JIT is on for %@ already. Quit it, then try again.":
        "%@ için JIT zaten açık. Uygulamayı kapat, sonra yeniden dene.",
    "JIT is being turned on for another app. Try again when it's done.":
        "JIT başka bir uygulama için açılıyor. Bitince yeniden dene.",
    "In LiveContainer": "LiveContainer'da",
    "LiveContainer's apps couldn't be read: %@": "LiveContainer'ın uygulamaları okunamadı: %@",
    "No apps to list. Hidden and locked apps, and those LiveContainer shares with its copies, aren't shown.":
        "Listelenecek uygulama yok. Gizli ve kilitli uygulamalar ile LiveContainer'ın kopyalarıyla paylaştığı uygulamalar gösterilmez.",
    "Each opens straight in LiveContainer, with JIT on.":
        "Her biri JIT açık olarak doğrudan LiveContainer'da açılır.",

    // MARK: - My apps and Settings

    "Refresh them every day with Shortcuts": "Kestirmeler ile her gün yenile",
    "Set by hand": "Elle ayarlandı",

    // MARK: - Sources: beta builds and screenshots

    "This is a build from before a release, so it may be unstable. It's installed over the copy on this iPhone, which keeps its data.":
        "Bu, sürümden önceki bir derlemedir, bu yüzden kararsız olabilir. Bu iPhone'daki kopyanın üzerine yüklenir ve onun verileri korunur.",
    "Beta builds": "Beta derlemeleri",
    "Builds from before a release. They may be unstable.":
        "Sürümden önceki derlemeler. Kararsız olabilirler.",
    "Screenshots": "Ekran görüntüleri",

    // MARK: - App IDs: taking over a free one, and one for each extension

    "Use one that's free": "Boşta olan birini kullan",
    "Or use one that's free": "Ya da boşta olan birini kullan",
    "These App IDs belong to apps that are gone. The app you pick one for is installed under its bundle ID, and its updates and refreshes keep it.":
        "Bu App ID'ler artık olmayan uygulamalara ait. Birini seçtiğin uygulama onun paket kimliğiyle yüklenir; güncellemeleri ve yenilemeleri de onu korur.",
    "Its extensions get an App ID each, so signing registers %d. Each counts for 7 days.":
        "Uzantılarının her biri bir App ID alır, bu yüzden imzalama %d App ID kaydeder. Her biri 7 gün sayılır.",
    "An App ID for each extension": "Her uzantı için bir App ID",
    "An App ID for its extension takes one more of yours. Only for an app that's refused without it.":
        "Uzantısı için bir App ID, seninkilerden bir tane daha kullanır. Yalnızca onsuz reddedilen bir uygulama için.",
    "An App ID for each extension takes %d more of yours. Only for an app that's refused without them.":
        "Her uzantı için bir App ID, seninkilerden %d tane daha kullanır. Yalnızca onlarsız reddedilen bir uygulama için.",
    "Used by %@": "Kullanan: %@",
    "Free: no app uses it": "Boşta: hiçbir uygulama kullanmıyor",
    "Used by": "Kullanan",
    "No app on this iPhone": "Bu iPhone'da hiçbir uygulama",
    "%@ has an extension signed with the app's own profile, and it was refused that way.":
        "%@ uygulamasının kendi profiliyle imzalanmış bir uzantısı var ve bu hâliyle reddedildi.",
    "%@ has %d extensions signed with the app's own profile, and it was refused that way.":
        "%@ uygulamasının kendi profiliyle imzalanmış %d uzantısı var ve bu hâliyle reddedildi.",
    "Its extensions were refused": "Uzantıları reddedildi",
    "With an App ID of its own it may work: that takes one more of your App IDs. Or leave it out under Customize.":
        "Kendi App ID'siyle çalışabilir: App ID'lerinden bir tane daha kullanır. Ya da Özelleştir'de dışarıda bırak.",
    "With an App ID each they may work: that takes %d more of your App IDs. Or leave extensions out under Customize.":
        "Her birine bir App ID ile çalışabilirler: App ID'lerinden %d tane daha kullanır. Ya da Özelleştir'de bazı uzantıları dışarıda bırak.",
    "Give each an App ID": "Her birine bir App ID ver",

    // MARK: - Deleting an app, signing it again and updating all

    "An install is already running. Wait for it to finish, then update.":
        "Zaten bir yükleme sürüyor. Bitmesini bekle, sonra güncelle.",
    "An install is already running. Wait for it to finish, then delete the app.":
        "Zaten bir yükleme sürüyor. Bitmesini bekle, sonra uygulamayı sil.",
    "Nothing was updated.": "Hiçbir şey güncellenmedi.",
    "Downloading %@": "%@ indiriliyor",
    "Updating %@": "%@ güncelleniyor",
    "Updated %d of %d apps.": "%2$d uygulamadan %1$d tanesi güncellendi.",
    "Updated %@.": "Güncellendi: %@.",
    "The app and its data are deleted from this iPhone.":
        "Uygulama ve verileri bu iPhone'dan silinir.",
    "Your apps are being refreshed. Wait for that to finish, then try again.":
        "Uygulamaların yenileniyor. Bitmesini bekle, sonra yeniden dene.",
    "What the source has for %@ isn't an IPA.": "Kaynağın %@ için sunduğu dosya bir IPA değil.",
    "The source has another app there now (%@).":
        "Kaynakta orada artık başka bir uygulama var (%@).",
    "SideInstaller doesn't have its IPA any more.": "IPA'sı artık SideInstaller uygulamasında yok.",
    "Update %@?": "%@ güncellensin mi?",
    "Update %d apps?": "%d uygulama güncellensin mi?",
    "Update all": "Tümünü güncelle",
    "They're downloaded from their sources, signed and installed over the copies on this iPhone, which keep their data.":
        "Kaynaklarından indirilir, imzalanır ve bu iPhone'daki kopyaların üzerine yüklenir; kopyalar verilerini korur.",

    // MARK: - Apple Watch

    "Tap Trust on your Apple Watch": "Apple Watch'unda Güven'e dokun",
    "Installing on your Apple Watch": "Apple Watch'una yükleniyor",
    "Not on the Watch yet": "Henüz Watch'ta değil",
    "Your Apple Watch asks whether to trust SideInstaller, this one time. Keep it unlocked and close to your iPhone.":
        "Apple Watch'un yalnızca bu seferlik SideInstaller'a güvenilip güvenilmeyeceğini soruyor. Kilidini açık tut ve iPhone'una yakın olsun.",
    "Skip the Apple Watch app": "Apple Watch uygulamasını atla",
    "Install on Apple Watch": "Apple Watch'a yükle",
    "Its Apple Watch app goes to the Watch paired with this iPhone, and needs App IDs of its own.":
        "Apple Watch uygulaması bu iPhone'la eşli Watch'a gider ve kendi App ID'lerine ihtiyaç duyar.",
    "Install its Apple Watch app": "Apple Watch uygulamasını yükle",
    "Its Apple Watch app was left out: no paired Apple Watch was found.":
        "Apple Watch uygulaması dışarıda bırakıldı: eşli bir Apple Watch bulunamadı.",
    "Its Apple Watch app doesn't run on this Watch.":
        "Apple Watch uygulaması bu Watch'ta çalışmıyor.",
    "Its Apple Watch app wasn't installed. Unlock the Watch, keep it close and refresh the app to try again.":
        "Apple Watch uygulaması yüklenmedi. Watch'un kilidini aç, yakında tut ve yeniden denemek için uygulamayı yenile.",
    "Its Apple Watch app wasn't refreshed: %@": "Apple Watch uygulaması yenilenmedi: %@",

    // MARK: - Apple TV

    "That Apple TV isn't paired any more.": "O Apple TV artık eşli değil.",
    "Join Wi-Fi first: the Apple TV has to be on the same network as this iPhone.":
        "Önce Wi-Fi'a bağlan: Apple TV bu iPhone'la aynı ağda olmalı.",
    "Connecting to %@": "Bağlanılıyor: %@",
    "%@ no longer accepts SideInstaller's pairing. Pair it again.":
        "%@, SideInstaller eşlemesini artık kabul etmiyor. Yeniden eşle.",
    "%@ doesn't answer. Turn it on, on the same Wi-Fi as this iPhone, then try again.":
        "%@ yanıt vermiyor. Bu iPhone'la aynı Wi-Fi'da aç, sonra yeniden dene.",
    "Looking for an Apple TV": "Apple TV aranıyor",
    "SideInstaller found no Apple TV that's ready to pair. On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices and stay on that page, then try again. If it's open already, check that Local Network is on for SideInstaller in this iPhone's Settings.":
        "SideInstaller eşlemeye hazır bir Apple TV bulamadı. Apple TV'de Ayarlar › Kumandalar ve Aygıtlar › Remote Uygulaması ve Aygıtlar'ı aç, o sayfada kal ve yeniden dene. Zaten açıksa bu iPhone'un Ayarlar'ında SideInstaller için Yerel Ağ'ın açık olduğuna bak.",
    "Paired with %@, but it doesn't answer yet. Try to install an app in a moment.":
        "%@ ile eşlendi ama henüz yanıt vermiyor. Birazdan bir uygulama yüklemeyi dene.",
    "The Apple TV wants a pause after so many tries. Pair again in %d seconds.":
        "Apple TV bu kadar denemeden sonra ara istiyor. %d saniye sonra yeniden eşle.",
    "The Apple TV didn't finish pairing. Open its Remote App and Devices page again, then try again.":
        "Apple TV eşlemeyi tamamlamadı. Remote Uygulaması ve Aygıtlar sayfasını yeniden aç, sonra tekrar dene.",
    "That wasn't the code. Open the Remote App and Devices page on the Apple TV again, then try again.":
        "Kod bu değildi. Apple TV'de Remote Uygulaması ve Aygıtlar sayfasını yeniden aç, sonra tekrar dene.",
    "Paired with %@.": "%@ ile eşlendi.",
    "Turn on Developer Mode there too: Settings › Privacy & Security › Developer Mode.":
        "Geliştirici Modu'nu orada da aç: Ayarlar › Gizlilik ve Güvenlik › Geliştirici Modu.",
    "Signing %@": "%@ imzalanıyor",
    "This Apple TV already has three apps signed with a free Apple ID, the most tvOS allows, counting expired ones. Delete one of them, then try again.":
        "Bu Apple TV'de ücretsiz Apple kimliğiyle imzalanmış üç uygulama zaten var; süresi dolanlarla birlikte tvOS en fazla bu kadarına izin verir. Birini sil, sonra yeniden dene.",
    "%@ isn't an Apple TV app.": "%@ bir Apple TV uygulaması değil.",
    "SideInstaller can't read that IPA any more. Import it again.":
        "SideInstaller o IPA'yı artık okuyamıyor. Yeniden içe aktar.",
    "%@ needs tvOS %@ or later, and this Apple TV runs tvOS %@.":
        "%@ için tvOS %@ veya sonrası gerekiyor, bu Apple TV ise tvOS %@ çalıştırıyor.",
    "Signing in to Apple": "Apple'da oturum açılıyor",
    "%@ is on %@.": "%@ artık burada: %@.",
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Import it and install it again.":
        "%@ bu sefer yeniden imzalanmalı ve yüklendiği IPA SideInstaller uygulamasında yok. IPA'yı içe aktar ve yeniden yükle.",
    "SideInstaller hasn't installed an app on an Apple TV yet, so there's nothing to refresh.":
        "SideInstaller henüz bir Apple TV'ye uygulama yüklemedi, bu yüzden yenilenecek bir şey yok.",
    "Deleting %@": "%@ siliniyor",
    "Forget %@?": "%@ unutulsun mu?",
    "Forget": "Unut",
    "To install apps there again, pair it again.":
        "Oraya yeniden uygulama yüklemek için tekrar eşle.",
    "SideInstaller can't refresh its apps any more: each stops opening once its days run out.":
        "SideInstaller artık uygulamalarını yenileyemez: her biri günleri bitince açılmaz olur.",
    "Stopping after this step": "Bu adımdan sonra duracak",
    "That wasn't the code. Type the new one the Apple TV shows.":
        "Kod bu değildi. Apple TV'nin gösterdiği yeni kodu yaz.",
    "Type the code the Apple TV shows.": "Apple TV'nin gösterdiği kodu yaz.",
    "Code": "Kod",
    "Pair": "Eşle",
    "Which Apple TV?": "Hangi Apple TV?",
    "Pair another Apple TV": "Başka bir Apple TV eşle",
    "Pair your Apple TV": "Apple TV'ni eşle",
    "Connect the Apple TV and this iPhone to the same network.":
        "Apple TV'yi ve bu iPhone'u aynı ağa bağla.",
    "On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices, and stay on that page.":
        "Apple TV'de Ayarlar › Kumandalar ve Aygıtlar › Remote Uygulaması ve Aygıtlar'ı aç ve o sayfada kal.",
    "Tap Pair here, then type the code the Apple TV shows.":
        "Burada Eşle'ye dokun, sonra Apple TV'nin gösterdiği kodu yaz.",
    "Apps made for Apple TV are signed with your Apple ID, as on this iPhone, and last 7 days on a free one.":
        "Apple TV için yapılan uygulamalar bu iPhone'daki gibi Apple kimliğinle imzalanır ve ücretsiz bir kimlikle 7 gün çalışır.",
    "SideInstaller hasn't put an app there yet.": "SideInstaller oraya henüz bir uygulama koymadı.",
    "Install an app": "Uygulama yükle",
    "Install on %@": "Yükle: %@",
    "Only apps made for Apple TV (tvOS) run there. They use your Apple ID's App IDs, too.":
        "Orada yalnızca Apple TV (tvOS) için yapılan uygulamalar çalışır. Onlar da Apple kimliğinin App ID'lerini kullanır.",
    "Installed on": "Yüklü olduğu yer",
    "Sign again": "Yeniden imzala",
    "Delete app": "Uygulamayı sil",
    "Delete %@?": "%@ silinsin mi?",
    "The app and its data are deleted from the Apple TV.":
        "Uygulama ve verileri Apple TV'den silinir.",
    "On Apple TV": "Apple TV'de",
    "Minimum tvOS": "En düşük tvOS",
    "SideInstaller is busy with your Apple TV. Wait for it to finish, then try again.":
        "SideInstaller Apple TV'nle meşgul. Bitmesini bekle, sonra yeniden dene.",
    "Apple wouldn't register the Apple TV (%@).": "Apple, Apple TV'yi kaydetmedi (%@).",
    "%@ is an Apple TV app. Install it from Tools › Apple TV.":
        "%@ bir Apple TV uygulaması. Araçlar › Apple TV'den yükle.",

    // MARK: - LiveContainer: its copies, and installing into it

    "It takes no App ID there, and isn't one of a free Apple ID's 3 apps.":
        "Orada App ID kullanmaz ve ücretsiz bir Apple kimliğinin 3 uygulamasından sayılmaz.",
    "Install as": "Şu olarak yükle",
    "LiveContainer2 and 3 open the apps you convert to shared apps in LiveContainer, so two of those can be open at once. Install LiveContainer itself first. Each copy counts as one of the three apps a free Apple ID allows.":
        "LiveContainer2 ve 3, LiveContainer'da paylaşılan uygulamaya dönüştürdüğün uygulamaları açar; böylece ikisi aynı anda açık olabilir. Önce LiveContainer'ın kendisini yükle. Her kopya, ücretsiz bir Apple kimliğinin izin verdiği üç uygulamadan biri sayılır.",
    "Install LiveContainer with this Apple ID first: its copies share its apps.":
        "Önce LiveContainer'ı bu Apple kimliğiyle yükle: kopyaları onun uygulamalarını paylaşır.",
    "SideInstaller makes copies of LiveContainer with an Apple ID only. Pick yours under Settings › Signing.":
        "SideInstaller LiveContainer kopyalarını yalnızca Apple kimliğiyle yapar. Seninkini Ayarlar › İmzalama'da seç.",
    "Opening LiveContainer": "LiveContainer açılıyor",
    "LiveContainer has %@ and installs it now.": "%@ LiveContainer'da ve şimdi yükleniyor.",
    "Waiting for LiveContainer to ask for %@": "LiveContainer'ın istemesi bekleniyor: %@",
    "LiveContainer is getting %@": "LiveContainer alıyor: %@",
    "LiveContainer stopped reading the app. Try again.":
        "LiveContainer uygulamayı okumayı bıraktı. Yeniden dene.",
    "LiveContainer didn't ask for the app. Open it, close what runs in it, then try again.":
        "LiveContainer uygulamayı istemedi. Onu aç, içinde çalışanı kapat, sonra yeniden dene.",

    // MARK: - Links that add a source

    "Add this source?": "Bu kaynak eklensin mi?",
    "Its apps, their updates and its news show under Sources. Only add a source you trust: anyone can publish one.":
        "Uygulamaları, güncellemeleri ve haberleri Kaynaklar'da görünür. Yalnızca güvendiğin bir kaynağı ekle: herkes bir kaynak yayınlayabilir.",
    "That link has no source in it. It needs ?url= followed by the https:// address of the source.":
        "O bağlantıda kaynak yok. ?url= ve ardından kaynağın https:// adresi gerekiyor.",
    "That link names no app. It needs ?app= followed by the app's bundle ID.":
        "O bağlantı bir uygulama belirtmiyor. ?app= ve ardından uygulamanın paket kimliği gerekiyor.",

    // MARK: - Sources: news, and their links in and out

    "There's no source link in it.": "İçinde kaynak bağlantısı yok.",
    "Added %d sources.": "%d kaynak eklendi.",
    "Added 1 source.": "1 kaynak eklendi.",
    "You already had %d of them.": "%d tanesi zaten sende vardı.",
    "You already had 1 of them.": "1 tanesi zaten sende vardı.",
    "%d more": "%d tane daha",
    "Not added: %@": "Eklenmeyenler: %@",
    "News": "Haberler",
    "Show all %d": "Tümünü göster (%d)",
    "Copy the links": "Bağlantıları kopyala",
    "Save as a file": "Dosya olarak kaydet",
    "Import sources": "Kaynakları içe aktar",
    "Copy a link that adds it": "Onu ekleyen bir bağlantı kopyala",
    "Read this source": "Bu kaynağı oku",
    "Show its news": "Haberlerini göster",
    "Paste the links of sources, one under the other, or choose a file with them.":
        "Kaynakların bağlantılarını alt alta yapıştır ya da içinde bulundukları dosyayı seç.",
    "Choose a file": "Dosya seç",
    "Show %@": "%@ göster",
    "Read more": "Devamını oku",

    // MARK: - JIT: own scripts and Home Screen icons

    "%@ stopped: %@": "%@ durdu: %@",
    "In Settings, tap Profile Downloaded, then Install. After that, the icon for %@ is on the Home Screen.":
        "Ayarlar'da Profil İndirildi'ye, sonra Yükle'ye dokun. Ardından %@ simgesi Ana Ekran'da olur.",
    "Safari didn't take the profile. Try again, and tap Allow when Safari asks.":
        "Safari profili almadı. Yeniden dene ve Safari sorunca İzin Ver'e dokun.",
    "LiveContainer's script": "LiveContainer'ın betiği",
    "%@ isn't a script SideInstaller can keep: a .js file up to 512 KB.":
        "%@, SideInstaller'ın saklayabileceği bir betik değil: en fazla 512 KB'lık bir .js dosyası olmalı.",
    "%@ isn't a script that can run: %@": "%@ çalışabilecek bir betik değil: %@",
    "Add to the Home Screen": "Ana Ekran'a ekle",
    "Open Safari": "Safari'yi aç",
    "An icon that opens %@ with JIT, through SideInstaller. Safari asks about a profile: tap Allow, then Done. Then, in Settings, tap Profile Downloaded and Install.":
        "SideInstaller üzerinden %@ uygulamasını JIT ile açan bir simge. Safari bir profil sorar: İzin Ver'e, sonra Bitti'ye dokun. Ardından Ayarlar'da Profil İndirildi'ye ve Yükle'ye dokun.",
    "Remove %@?": "%@ kaldırılsın mı?",
    "Apps that use it go back to Auto.": "Onu kullanan uygulamalar Otomatik'e döner.",
    "Home Screen icon": "Ana Ekran simgesi",
    "Your own scripts": "Kendi betiklerin",
    "JIT scripts made for StikDebug (.js). Pick one in the menu under an app's name.":
        "StikDebug için yapılmış JIT betikleri (.js). Bir uygulamanın adının altındaki menüden birini seç.",
    "Import a script": "Betik içe aktar",
    "With JIT on, as soon as this iPhone's debugger is ready.":
        "JIT açıkken, bu iPhone'un hata ayıklayıcısı hazır olur olmaz.",

    // MARK: - Mobile Data Mode with Clash Mi

    "No Wi-Fi around? With the free app Clash Mi in place of WireGuard it works on mobile data too: SideInstaller's Settings show how, under Backup connection.":
        "Yakında Wi-Fi yok mu? WireGuard yerine ücretsiz Clash Mi uygulamasıyla mobil veride de çalışır: nasıl yapılacağı SideInstaller Ayarlar'ında, Yedek bağlantı'da.",
    "Use mobile data": "Mobil veri kullan",
    "On mobile data": "Mobil veride",
    "On mobile data, SideInstaller connects with Mobile Data Mode, which needs a VPN that keeps going in Airplane Mode. WireGuard pauses then; the free app Clash Mi doesn't.":
        "Mobil veride SideInstaller Mobil Veri Modu ile bağlanır; bu da Uçak Modu'nda çalışmayı sürdüren bir VPN ister. WireGuard o sırada duraklar; ücretsiz Clash Mi uygulaması duraklamaz.",
    "Get Clash Mi from the App Store.": "Clash Mi'yi App Store'dan al.",
    "Tap Add to Clash Mi, then Add there.": "Clash Mi'ye ekle'ye, sonra orada Ekle'ye dokun.",
    "In Clash Mi, pick the profile SideInstaller and connect. Then come back here.":
        "Clash Mi'de SideInstaller profilini seç ve bağlan. Sonra buraya dön.",
    "Add to Clash Mi": "Clash Mi'ye ekle",
    "Waiting for Clash Mi to add the profile…": "Clash Mi'nin profili eklemesi bekleniyor…",
    "It works on Wi-Fi too. Unlike WireGuard's, this VPN carries all of this iPhone's traffic, which goes on as it is.":
        "Wi-Fi'da da çalışır. WireGuard'ınkinden farklı olarak bu VPN, iPhone'unun tüm trafiğini taşır; trafik olduğu gibi yoluna devam eder.",
    "Clash Mi has the profile. Pick SideInstaller in it and connect.":
        "Profil Clash Mi'de. Orada SideInstaller profilini seç ve bağlan.",
    "Clash Mi isn't installed on this iPhone.": "Clash Mi bu iPhone'da yüklü değil.",
    "Clash Mi didn't add the profile. Tap Add to Clash Mi, then Add there.":
        "Clash Mi profili eklemedi. Clash Mi'ye ekle'ye, sonra orada Ekle'ye dokun.",

    // MARK: - Proxy

    "Proxy": "Proxy",
    "The proxy can't be reached. Check its address and port.":
        "Proxy'ye ulaşılamıyor. Adresini ve portunu kontrol et.",
    "That isn't a proxy of this kind.": "Bu, o türden bir proxy değil.",
    "The proxy refused the user name or password.": "Proxy kullanıcı adını veya parolayı reddetti.",
    "The proxy answers, but the internet can't be reached through it.":
        "Proxy yanıt veriyor ama onun üzerinden internete ulaşılamıyor.",
    "The proxy didn't answer in time.": "Proxy zamanında yanıt vermedi.",
    "The proxy is connected.": "Proxy bağlı.",
    "The proxy is connected, but %@ doesn't answer through it.":
        "Proxy bağlı ama %@ onun üzerinden yanıt vermiyor.",
    "Use the proxy": "Proxy'yi kullan",
    "For a network that blocks Apple or GitHub. Signing in, the sources and downloads go through it; installing on this iPhone doesn't.":
        "Apple'ı veya GitHub'ı engelleyen bir ağ için. Giriş, kaynaklar ve indirmeler onun üzerinden geçer; bu iPhone'a yükleme geçmez.",
    "Address and port": "Adres ve port",
    "User name, if it has one": "Varsa kullanıcı adı",
    "Password (unchanged)": "Parola (değişmedi)",
    "Password, if it has one": "Varsa parola",
    "Connect": "Bağlan",
    "Connecting…": "Bağlanılıyor…",
    "Type its address and port, such as proxy.example.com:8080.":
        "Adresini ve portunu yaz, örneğin proxy.example.com:8080.",
    "Remove the proxy": "Proxy'yi kaldır",

    // MARK: - About

    "Where taking over App IDs, Apple TV, the Apple Watch and more come from. By barismd, MIT.":
        "App ID'leri yeniden kullanma, Apple TV, Apple Watch ve daha fazlası buradan geliyor. barismd yaptı, MIT.",
    "How an app gets to the Apple Watch through the iPhone. By AdminZachary, MIT.":
        "Bir uygulamanın iPhone üzerinden Apple Watch'a nasıl gittiği. AdminZachary yaptı, MIT.",

    // MARK: - Certificates iOS refuses, and SideInstaller updating itself

    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. Under Tools › Certificates, revoke the one SideInstaller signs with, then try again: it gets a new one.":
        "iOS, bu uygulamayı imzalayan sertifikanın artık geçerli olmadığını söylüyor: iptal edilmiş ya da süresi dolmuş. Araçlar › Sertifikalar altında SideInstaller'ın imzaladığı sertifikayı iptal et, sonra yeniden dene: yenisini alır.",
    "iOS says your certificate “%@” is no longer valid: it was revoked or has run out. Import another one under Settings › Signing, or pick your Apple ID there.":
        "iOS, “%@” sertifikanın artık geçerli olmadığını söylüyor: iptal edilmiş ya da süresi dolmuş. Ayarlar › İmzalama bölümünden başka bir sertifika içe aktar ya da orada Apple kimliğini seç.",
    "This app's provisioning profile is banned (0xe8008024), so the device won't install it. Signing it again probably won't help: sign in with another Apple ID.":
        "Bu uygulamanın sağlama profili yasaklanmış (0xe8008024), bu yüzden aygıt onu yüklemez. Yeniden imzalamak büyük olasılıkla işe yaramaz: başka bir Apple kimliğiyle oturum aç.",
    "Your provisioning profile “%@” is banned (0xe8008024), so iOS won't install apps signed with it. Import another certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "“%@” sağlama profilin yasaklanmış (0xe8008024), bu yüzden iOS onunla imzalanan uygulamaları yüklemez. Ayarlar › İmzalama bölümünden başka bir sertifika ve profil içe aktar ya da orada Apple kimliğini seç.",
    "iOS refused your certificate":
        "iOS sertifikanı reddetti",
    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. If this iPhone's date is wrong, set it right and tap Install again. Otherwise revoke the certificate: SideInstaller gets a new one and the install continues. It can't be undone.":
        "iOS, bu uygulamayı imzalayan sertifikanın artık geçerli olmadığını söylüyor: iptal edilmiş ya da süresi dolmuş. Bu iPhone'un tarihi yanlışsa düzelt ve Yükle'ye yeniden dokun. Değilse sertifikayı iptal et: SideInstaller yenisini alır ve yükleme sürer. Bu geri alınamaz.",
    "SideInstaller closes when the new version is in place. That's iOS replacing it, not a crash: open it again from the Home Screen.":
        "Yeni sürüm yerine geçince SideInstaller kapanır. Bu bir çökme değil, iOS onu değiştiriyor: Ana Ekran'dan yeniden aç.",
    "Open it again in a moment.":
        "Birazdan yeniden aç.",
    "This is the new SideInstaller, version %@. iOS closed the old one to put it in place.":
        "Bu yeni SideInstaller, sürüm %@. iOS onu yerine koymak için eskisini kapattı.",
]

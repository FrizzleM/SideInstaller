import Foundation

/// Arabic translations (same rules as `spanishStrings`).

let arabicStrings: [String: String] = [

    // MARK: - Shared

    "Cancel": "إلغاء",
    "Copy": "نسخ",
    "Copy logs": "نسخ السجل",
    "Email": "البريد الإلكتروني",
    "Password": "كلمة السر",
    "Install": "تثبيت",
    "Installing": "جارٍ التثبيت",
    "Cancelling": "جارٍ الإلغاء",
    "Installed": "مثبّت",
    "Something went wrong": "حدث خطأ ما",
    "an app by Frizzle": "تطبيق من Frizzle",
    "device": "الجهاز",

    // MARK: - Welcome

    "I have accepted the": "أوافق على",
    "Start": "البدء",

    // Pre-iOS 27: the pairing file has to be imported

    "You'll need a pairing file": "ستحتاج إلى ملف إقران",
    "This iPhone runs iOS %@. Only iOS %@ can pair with itself, so you'll have to make a pairing file on a computer — with jitterbugpair or pymobiledevice3 — and import it in the app. SideInstaller walks you through it.":
        "يعمل iPhone هذا بنظام iOS %@. وحده iOS %@ يستطيع الإقران بنفسه، لذلك عليك إنشاء ملف إقران على كمبيوتر باستخدام jitterbugpair أو pymobiledevice3، واستيراده في التطبيق. يرشدك SideInstaller إلى ذلك.",

    // iOS 27 runs on this iPhone: recommended at setup

    "Update to iOS %@": "التحديث إلى iOS %@",
    "This iPhone can run iOS %@, where SideInstaller works without a computer: the iPhone pairs with itself, so there's no pairing file to make. Update in Settings › General › Software Update.":
        "يمكن لـ iPhone هذا تشغيل iOS %@، حيث يعمل SideInstaller بدون كمبيوتر: يُقرن iPhone بنفسه، فلا حاجة إلى إنشاء ملف إقران. حدّث من الإعدادات › عام › تحديث البرامج.",
    "OK": "موافق",

    // MARK: - Account setup & Settings › Account

    "Sign in with your Apple ID": "سجّل الدخول بـ Apple ID الخاص بك",
    "Don't worry, these are stored locally": "لا تقلق، تُحفظ هذه البيانات على iPhone فقط",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in.":
        "محفوظة في سلسلة المفاتيح على iPhone هذا، ولا تُرسل إلا إلى Apple عند تسجيل الدخول.",
    "Continue": "متابعة",
    "Set this up later": "الإعداد لاحقًا",
    "Add Apple ID": "إضافة Apple ID",
    "Edit Apple ID": "تعديل Apple ID",
    "Save": "حفظ",
    "Enter the password again to save this Apple ID.": "أدخل كلمة السر مرة أخرى لحفظ Apple ID هذا.",
    "Account": "الحساب",
    "In use": "قيد الاستخدام",
    "The Apple ID can't be changed while an app is being installed or refreshed.":
        "لا يمكن تغيير Apple ID أثناء تثبيت تطبيق أو تجديده.",
    "Edit": "تعديل",
    "Remove": "إزالة",
    "No Apple ID saved yet. Add one and SideInstaller will use it for every sign-in.":
        "لا يوجد Apple ID محفوظ بعد. أضف واحدًا وسيستخدمه SideInstaller في كل تسجيل دخول.",
    "Remove this Apple ID?": "هل تريد إزالة Apple ID هذا؟",
    "“%@” and its saved password will be deleted from this iPhone. Nothing changes on your Apple account.":
        "سيُحذف “%@” وكلمة السر المحفوظة من iPhone هذا. لا يتغيّر شيء في حساب Apple الخاص بك.",
    "This iPhone's keychain refused to store the password (error %d), so it's kept only until SideInstaller quits.":
        "رفضت سلسلة المفاتيح على iPhone هذا تخزين كلمة السر (الخطأ %d)، لذلك يُحتفظ بها فقط حتى إغلاق SideInstaller.",
    "No Apple ID saved. Add one in Settings › Account.":
        "لا يوجد Apple ID محفوظ. أضف واحدًا في الإعدادات › الحساب.",

    "Add your Apple ID": "أضف Apple ID الخاص بك",
    "Open Settings with the gear at the top right.": "افتح الإعدادات من الترس في الأعلى.",
    "Under Account, tap “Add Apple ID” and enter your email and password.":
        "ضمن “الحساب”، اضغط على “إضافة Apple ID” وأدخل بريدك الإلكتروني وكلمة السر.",

    // MARK: - Tabs, Tools menu & two-factor prompt

    "Tools": "الأدوات",

    // MARK: - Tabs & two-factor prompt

    "Pairing": "الإقران",
    "Certificates": "الشهادات",
    "Two-Factor Code": "رمز التحقق بخطوتين",
    "6-digit code": "رمز من 6 أرقام",
    "Enter the code Apple just sent to your trusted device.":
        "أدخل الرمز الذي أرسلته Apple للتو إلى جهازك الموثوق.",
    "Enter the code Apple texted to %@.": "أدخل الرمز الذي أرسلته Apple في رسالة إلى %@.",
    "Enter the code Apple texted to your phone.":
        "أدخل الرمز الذي أرسلته Apple في رسالة إلى هاتفك.",
    "Apple is calling %@. Enter the code you hear.": "تتصل Apple بـ %@. أدخل الرمز الذي تسمعه.",
    "Apple is calling your phone. Enter the code you hear.":
        "تتصل Apple بهاتفك. أدخل الرمز الذي تسمعه.",
    "Choose how Apple should send your verification code.": "اختر كيف ترسل Apple إليك رمز التحقق.",
    "Choose How to Get a Code": "اختر كيفية الحصول على رمز",
    "Verify": "تحقق",
    "Didn't get it?": "لم يصلك؟",
    "Send a new code to my devices": "إرسال رمز جديد إلى أجهزتي",
    "Text me a new code": "إرسال رمز جديد إليّ برسالة",
    "Call me again": "الاتصال بي مرة أخرى",
    "Send a code to my Apple devices": "إرسال رمز إلى أجهزة Apple الخاصة بي",
    "Text %@": "رسالة إلى %@",
    "Call %@": "مكالمة إلى %@",
    "Checking the code…": "جارٍ التحقق من الرمز…",
    "Requesting a new code…": "جارٍ طلب رمز جديد…",
    "Sending a code to your devices…": "جارٍ إرسال رمز إلى أجهزتك…",
    "Texting a code to %@…": "جارٍ إرسال رمز في رسالة إلى %@…",
    "Calling %@…": "جارٍ الاتصال بـ %@…",

    // MARK: - Install tab

    "Update available": "يتوفر تحديث",
    "SideInstaller %@ is available — you're on %@.": "يتوفر SideInstaller %@، ولديك %@.",
    "Get the latest version": "الحصول على أحدث إصدار",

    // Release notes (About, the update banner's "What's new")

    "Release notes": "ملاحظات الإصدار",
    "What changed in each version, from GitHub.": "ما تغيّر في كل إصدار، من GitHub.",
    "New": "جديد",
    "No notes for this version.": "لا توجد ملاحظات لهذا الإصدار.",
    "View on GitHub": "العرض على GitHub",
    "Open on GitHub": "الفتح على GitHub",
    "Couldn't load the release notes. Check your connection and try again.":
        "تعذّر تحميل ملاحظات الإصدار. تحقق من الاتصال وأعد المحاولة.",
    "GitHub is limiting requests from this network. Try again in a few minutes.":
        "يحدّ GitHub من الطلبات الواردة من هذه الشبكة. أعد المحاولة بعد بضع دقائق.",

    "From the website": "من موقع الويب",
    "Sign it with your Apple ID": "التوقيع بـ Apple ID الخاص بك",
    "Install it in LiveContainer": "التثبيت في LiveContainer",
    "LiveContainer isn't installed on this iPhone.": "‏LiveContainer غير مثبّت على iPhone هذا.",
    "Release": "القناة",
    "Reinstall": "إعادة التثبيت",
    "Install %@": "تثبيت %@",
    "Custom .ipa": "‏‎.ipa مخصص",
    "Import .ipa": "استيراد ‎.ipa",
    "Importing…": "جارٍ الاستيراد…",
    "Replace": "استبدال",
    "or": "أو",
    "Paste a download link": "لصق رابط تنزيل",
    "SideInstaller recognizes this as %@ and sets it up just like its own download.":
        "يتعرّف SideInstaller على هذا على أنه %@ ويُعدّه كما لو نزّله بنفسه.",
    "Downloading… %d%%": "جارٍ التنزيل… %d%%",
    "Downloading… %@": "جارٍ التنزيل… %@",
    "iOS %@ required": "يلزم iOS %@",
    "This iPhone runs iOS %@, which SideInstaller can't install on. Update to iOS %@ or later in Settings › General › Software Update.":
        "يعمل iPhone هذا بنظام iOS %@ الذي لا يستطيع SideInstaller التثبيت عليه. حدّث إلى iOS %@ أو أحدث من الإعدادات › عام › تحديث البرامج.",
    "Pairing code": "رمز الإقران",
    "Type this into the prompt in Settings.": "اكتب هذا في النافذة التي تظهر في الإعدادات.",
    "Install stopped": "توقف التثبيت",
    "Close": "إغلاق",
    "Yes": "نعم",
    "No": "لا",
    "Closing this popup will end the process. Are you sure?":
        "إغلاق هذه النافذة ينهي العملية. هل أنت متأكد؟",
    "Cancel the install?": "هل تريد إلغاء التثبيت؟",
    "Success: last steps": "نجاح: الخطوات الأخيرة",
    "Action needed": "مطلوب إجراء",
    "Step %@ of %@": "الخطوة %@ من %@",
    "Show all steps": "إظهار كل الخطوات",
    "Show fewer steps": "إظهار خطوات أقل",

    // MARK: - LocalDevVPN

    "LocalDevVPN isn't connected. Connect it, then try again.":
        "‏LocalDevVPN غير متصل. وصّله ثم أعد المحاولة.",

    // MARK: - Install steps

    "Check the connection": "التحقق من الاتصال",
    "Get pairing file": "الحصول على ملف الإقران",
    "Open the device link": "فتح الاتصال بالجهاز",
    "Sign in to Apple ID": "تسجيل الدخول بـ Apple ID",
    "Download %@": "تنزيل %@",
    "Use your imported IPA": "استخدام ملف IPA المستورد",
    "Use a custom .ipa instead": "استخدام ‎.ipa مخصص بدلًا منه",
    "Pick an .ipa to install.": "اختر ملف ‎.ipa لتثبيته.",
    "Signed with the Apple ID and installed as it is, without a pairing file.":
        "يُوقَّع بـ Apple ID ويُثبَّت كما هو، بدون ملف إقران.",
    "Open %@.": "افتح %@.",
    "Sign the app": "توقيع التطبيق",
    "Finish setup": "إكمال الإعداد",

    // MARK: - Pairing tab

    "Pairing file ready": "ملف الإقران جاهز",
    "No pairing file": "لا يوجد ملف إقران",
    "Pairing file": "ملف الإقران",
    "Pairing…": "جارٍ الإقران…",
    "Regenerate": "إعادة الإنشاء",
    "Generate pairing file": "إنشاء ملف الإقران",
    "Export pairing file": "تصدير ملف الإقران",
    "Pair in Settings": "الإقران في الإعدادات",
    "Install into an app": "الوضع في تطبيق",
    "Scanning": "جارٍ البحث",
    "Rescan apps": "إعادة البحث عن التطبيقات",
    "Scan installed apps": "البحث عن التطبيقات المثبّتة",
    "%d supported app installed": "التطبيقات المدعومة المثبّتة: %d",
    "%d supported apps installed": "التطبيقات المدعومة المثبّتة: %d",
    "No supported apps found": "لم يُعثر على تطبيقات مدعومة",
    "Install an app like SideStore, StikDebug, or Feather first, then rescan.":
        "ثبّت أولًا تطبيقًا مثل SideStore أو StikDebug أو Feather، ثم أعد البحث.",
    "Install pairing": "وضع ملف الإقران",
    "Pairing file ready. You can export it or install it into an app below.":
        "ملف الإقران جاهز. يمكنك تصديره أو وضعه في تطبيق أدناه.",
    "Pairing file installed into %@.": "تم وضع ملف الإقران في %@.",
    "Install pairing into all apps": "وضع ملف الإقران في كل التطبيقات",
    "Installing into all apps": "جارٍ الوضع في كل التطبيقات",
    "Pairing file installed into all %d apps.": "تم وضع ملف الإقران في كل التطبيقات (%d).",
    "Couldn't write into %@.": "تعذّرت الكتابة في %@.",
    "Couldn't write into %@. The pairing file went into %@.":
        "تعذّرت الكتابة في %@. وُضع ملف الإقران في %@.",
    "The %@ record isn't a plist dictionary.": "السجل %@ ليس قاموس plist.",

    // Importing a pairing file (required below iOS 27, under Advanced from 27)

    "Import pairing file": "استيراد ملف الإقران",
    "How do I make one?": "كيف أنشئ واحدًا؟",
    "(Optional)": "(اختياري)",
    "imported pairing file": "ملف إقران مستورد",
    "No pairing file yet — tap “Import pairing file” first.":
        "لا يوجد ملف إقران بعد. اضغط على “استيراد ملف الإقران” أولًا.",
    "Pairing file missing — import it first.": "ملف الإقران غير موجود. استورده أولًا.",
    "%@ isn't a pairing file. Pick the file your computer made — a .mobiledevicepairing or .plist holding this iPhone's pair record.":
        "‏%@ ليس ملف إقران. اختر الملف الذي أنشأه الكمبيوتر: ملف ‎.mobiledevicepairing أو ‎.plist يحمل سجل إقران iPhone هذا.",
    "iOS %@ can't create its own pairing file — that needs iOS %@. Import one made on a computer under “Pairing file”, then try again.":
        "لا يستطيع iOS %@ إنشاء ملف الإقران الخاص به؛ يتطلب ذلك iOS %@. استورد ملفًا أُنشئ على كمبيوتر ضمن “ملف الإقران”، ثم أعد المحاولة.",

    // MARK: - Pairing service status

    "not paired": "غير مقترن",
    "connected": "متصل",
    "requesting Local Network…": "جارٍ طلب الشبكة المحلية…",
    "Local Network denied": "رُفضت الشبكة المحلية",
    "waiting for device…": "في انتظار الجهاز…",
    "advertising — open Settings › Privacy & Security › Developer Mode":
        "ظاهر الآن — افتح الإعدادات › الخصوصية والأمن › نمط المطور",
    "enter PIN %@ in Settings": "أدخل رمز PIN ‏%@ في الإعدادات",
    "paired: %@ (%dB)": "تم الإقران: %@ (%dB)",
    "failed: empty pairing file": "فشل: ملف إقران فارغ",
    "failed: %@": "فشل: %@",
    "Pairing is already in progress.": "الإقران قيد التنفيذ بالفعل.",
    "Local Network permission is off. Enable it in Settings › SideInstaller › Local Network, then try again.":
        "إذن الشبكة المحلية متوقف. شغّله في الإعدادات › SideInstaller › الشبكة المحلية، ثم أعد المحاولة.",
    "Pairing produced an empty file. Make sure you approved the pairing request, then try again.":
        "أنتج الإقران ملفًا فارغًا. تأكد من أنك وافقت على طلب الإقران، ثم أعد المحاولة.",

    // MARK: - Certificates tab

    "Revoke this certificate?": "هل تريد إبطال هذه الشهادة؟",
    "Revoke": "إبطال",
    "Revoking": "جارٍ الإبطال",
    "“%@” will be revoked. Apps already signed with it will stop launching on every device. This can't be undone.":
        "ستُبطَل الشهادة “%@”. ستتوقف التطبيقات الموقّعة بها عن الفتح على كل الأجهزة. لا يمكن التراجع عن ذلك.",
    "Refreshing": "جارٍ التحديث",
    "Signing in": "جارٍ تسجيل الدخول",
    "Refresh": "تحديث",
    "Load certificates": "تحميل الشهادات",
    "%d certificate(s)": "الشهادات: %d",
    "No certificates": "لا توجد شهادات",
    "This Apple ID has no development certificates to revoke.":
        "ليس لدى Apple ID هذا شهادات تطوير لإبطالها.",
    "Expired": "منتهية",
    "Expires %@": "ينتهي في %@",
    "Unnamed certificate": "شهادة بلا اسم",
    "This certificate has no serial number, so it can't be revoked.":
        "ليس لهذه الشهادة رقم تسلسلي، لذلك لا يمكن إبطالها.",

    // Export: the certificate SideInstaller signs with, as a .p12
    "This certificate has no serial number, so it can't be exported.":
        "ليس لهذه الشهادة رقم تسلسلي، لذلك لا يمكن تصديرها.",
    "Only the certificate SideInstaller signs with can be exported: the private key of any other stays on the device that asked Apple for it.":
        "لا يمكن تصدير سوى الشهادة التي يوقّع بها SideInstaller: يبقى المفتاح الخاص لأي شهادة أخرى على الجهاز الذي طلبها من Apple.",
    "Couldn't export the certificate: %@": "تعذّر تصدير الشهادة: %@",
    "Export certificate": "تصدير الشهادة",
    "Password (optional)": "كلمة السر (اختيارية)",
    "Export": "تصدير",
    "Exporting": "جارٍ التصدير",
    "Saves this certificate and its private key as a .p12 file, for another signing app or a computer to sign with. Choose a password, which you'll need to import the file, or leave it empty: signing apps import it without one, but a Mac won't. Keep the file to yourself.":
        "يحفظ هذه الشهادة ومفتاحها الخاص كملف ‎.p12، ليوقّع بها تطبيق آخر أو كمبيوتر. اختر كلمة سر ستحتاج إليها لاستيراد الملف، أو اتركها فارغة: تستورده تطبيقات التوقيع بدونها، لكن Mac لا يفعل ذلك. احتفظ بالملف لنفسك.",
    "SideInstaller can export only the certificate it signs with, and none of these is it: a certificate's private key stays on the device that asked Apple for it.":
        "لا يستطيع SideInstaller تصدير سوى الشهادة التي يوقّع بها، وليست بين هذه: يبقى المفتاح الخاص للشهادة على الجهاز الذي طلبها من Apple.",
    "SideInstaller signs with this one": "يوقّع SideInstaller بهذه الشهادة",
    "SideInstaller itself is signed with this one": "‏SideInstaller نفسه موقّع بهذه الشهادة",

    // MARK: - SideStore's certificate (sidestore://certificate)

    "Use SideStore's certificate": "استخدام شهادة SideStore",
    "Checking the certificate": "جارٍ التحقق من الشهادة",
    "SideStore opens and sends back its certificate. SideInstaller then signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "يُفتح SideStore ويرسل شهادته. ثم يوقّع SideInstaller بها أيضًا، فلا يحتاج أي من التطبيقين إلى إبطال شهادة الآخر مع Apple ID مجاني.",
    "Apple won't issue a second signing certificate for this Apple ID. If you're signed in to SideStore with it, SideInstaller can sign with SideStore's certificate too, and nothing is revoked. Otherwise, revoke the one it has: the install then continues, but it can't be undone.":
        "لا تصدر Apple شهادة توقيع ثانية لـ Apple ID هذا. إذا كنت قد سجّلت الدخول به إلى SideStore، يمكن لـ SideInstaller التوقيع بشهادة SideStore أيضًا دون إبطال أي شيء. وإلا فأبطل الشهادة الموجودة: يستمر التثبيت بعدها، لكن لا يمكن التراجع عن ذلك.",
    "If you're signed in to SideStore with this Apple ID, tap “Use SideStore's certificate” above: SideInstaller signs with that one too, and nothing is revoked.":
        "إذا كنت قد سجّلت الدخول إلى SideStore بـ Apple ID هذا، فاضغط على “استخدام شهادة SideStore” أعلاه: يوقّع SideInstaller بتلك الشهادة أيضًا، ولا يُبطل أي شيء.",
    "SideInstaller signs with “%@” from now on. Nothing was revoked, so the apps already signed with it keep working.":
        "يوقّع SideInstaller بالشهادة “%@” من الآن فصاعدًا. لم يُبطل أي شيء، لذلك تستمر التطبيقات الموقّعة بها في العمل.",
    "SideInstaller already signs with “%@”.": "يوقّع SideInstaller بالشهادة “%@” بالفعل.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (SideStore may be signed in with a different one). Nothing was changed.":
        "تلك الشهادة ليست من شهادات Apple ID هذا: إما أنها أُبطلت أو أنها تخص Apple ID آخر (ربما سُجّل الدخول إلى SideStore بحساب مختلف). لم يتغيّر شيء.",
    "The certificate siboot left isn't one of this Apple ID's: it has been revoked, or siboot signed in with another Apple ID. Nothing was changed.":
        "الشهادة التي تركها siboot ليست من شهادات Apple ID هذا: إما أنها أُبطلت أو أن siboot سجّل الدخول بـ Apple ID آخر. لم يتغيّر شيء.",
    "The certificate siboot left couldn't be opened with the password it left. Nothing was changed. Install SideInstaller again with siboot to sign with the same certificate.":
        "تعذّر فتح الشهادة التي تركها siboot بكلمة السر التي تركها. لم يتغيّر شيء. ثبّت SideInstaller من جديد باستخدام siboot للتوقيع بالشهادة نفسها.",
    "Couldn't use that certificate: %@": "تعذّر استخدام تلك الشهادة: %@",
    "SideStore isn't installed on this iPhone, so there's no certificate to get from it.":
        "‏SideStore غير مثبّت على iPhone هذا، لذلك لا توجد شهادة لأخذها منه.",
    "SideStore didn't send its certificate. If you haven't signed in to SideStore yet, it has none: sign in there with this Apple ID, then try again.":
        "لم يرسل SideStore شهادته. إذا لم تسجّل الدخول إلى SideStore بعد فليست لديه شهادة: سجّل الدخول هناك بـ Apple ID هذا، ثم أعد المحاولة.",
    "Inside LiveContainer, SideStore can't send its certificate back to SideInstaller, and LiveContainer doesn't hold one yet. In LiveContainer's Settings, tap “Import Certificate From SideStore” (sign in to SideStore first if it has no certificate), then try again here.":
        "داخل LiveContainer لا يستطيع SideStore إرسال شهادته إلى SideInstaller، وليست لدى LiveContainer شهادة بعد. في إعدادات LiveContainer، اضغط على “Import Certificate From SideStore” (سجّل الدخول إلى SideStore أولًا إن لم تكن لديه شهادة)، ثم أعد المحاولة هنا.",
    "The certificate LiveContainer holds for SideStore isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed. If SideStore has made a new one since, tap “Refresh Certificate from SideStore” in LiveContainer's Settings, then try again here.":
        "الشهادة التي يحتفظ بها LiveContainer لتطبيق SideStore ليست من شهادات Apple ID هذا: إما أنها أُبطلت أو أنها تخص Apple ID آخر. لم يتغيّر شيء. إذا أنشأ SideStore شهادة جديدة منذ ذلك الحين، فاضغط على “Refresh Certificate from SideStore” في إعدادات LiveContainer، ثم أعد المحاولة هنا.",
    "SideInstaller takes SideStore's certificate from LiveContainer and signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "يأخذ SideInstaller شهادة SideStore من LiveContainer ويوقّع بها أيضًا، فلا يحتاج أي من التطبيقين إلى إبطال شهادة الآخر مع Apple ID مجاني.",
    "Sign with this certificate?": "هل تريد التوقيع بهذه الشهادة؟",
    "A link sent SideInstaller a signing certificate. Only use it if you asked for one: SideInstaller will sign apps with it from now on, in place of its own. It's used only if it's one of your Apple ID's certificates.":
        "أرسل رابطٌ إلى SideInstaller شهادة توقيع. لا تستخدمها إلا إذا طلبتها: سيوقّع SideInstaller التطبيقات بها من الآن فصاعدًا بدلًا من شهادته. ولا تُستخدم إلا إذا كانت من شهادات Apple ID الخاص بك.",
    "Use it": "استخدامها",
    "That link was meant to carry a signing certificate, but what it holds can't be read.":
        "كان يُفترض أن يحمل ذلك الرابط شهادة توقيع، لكن لا يمكن قراءة ما فيه.",

    // MARK: - Location tab

    "Location spoofing": "محاكاة الموقع",
    "Not simulating": "لا توجد محاكاة",
    "Simulated": "محاكاة",
    "Pick a place": "اختر مكانًا",
    "Search for a place": "البحث عن مكان",
    "Nothing found for “%@”.": "لم يُعثر على شيء لـ “%@”.",
    "Set location": "تعيين الموقع",
    "Downloading the developer disk image… %d%%": "جارٍ تنزيل صورة قرص المطور… %d%%",
    "Setting": "جارٍ التعيين",
    "Reset to real location": "إعادة التعيين إلى الموقع الحقيقي",
    "Some apps can tell": "بعض التطبيقات تكتشف ذلك",
    "iOS marks a location set this way as simulated, and any app that asks can see that. Attendance apps, banks and some games may refuse it. SideInstaller can't hide the mark: to use one of them, reset to the real location first, then open it again.":
        "يضع iOS على الموقع المعيّن بهذه الطريقة علامة تدل على أنه محاكى، ويمكن لأي تطبيق يسأل عن ذلك رؤيتها. قد ترفضه تطبيقات الحضور والبنوك وبعض الألعاب. لا يستطيع SideInstaller إخفاء العلامة: لاستخدام أحدها، أعد التعيين إلى الموقع الحقيقي أولًا، ثم افتحه من جديد.",
    "Location set to %@.": "تم تعيين الموقع إلى %@.",
    "Location reset. The device is using its own again.":
        "أُعيد تعيين الموقع. يستخدم الجهاز موقعه الحقيقي مجددًا.",
    "That isn't a valid coordinate.": "هذه ليست إحداثيات صالحة.",
    "Location session closed — set it up again.": "أُغلقت جلسة الموقع. أعدّها من جديد.",
    "Downloading %@ failed (HTTP %d).": "فشل تنزيل %@ ‏(HTTP %d).",
    "Couldn't build the download URL for %@.": "تعذّر تكوين رابط تنزيل %@.",

    // Location › saved places and GPX routes.
    "Saved places": "الأماكن المحفوظة",
    "Save this place": "حفظ هذا المكان",
    "Rename this place": "تغيير اسم هذا المكان",
    "Rename": "تغيير الاسم",
    "Name": "الاسم",
    "Show on map": "الإظهار على الخريطة",
    "Tap Save under the map to keep the spot under the pin. Tapping a saved place sets it straight away.":
        "اضغط على “حفظ” تحت الخريطة للاحتفاظ بالمكان الموجود تحت الدبوس. الضغط على مكان محفوظ يعيّنه فورًا.",
    "Play a GPX route": "تشغيل مسار GPX",
    "Import a GPX, KML or GeoJSON file, or a list of coordinates, and the device moves along it at the speed you pick, then stays at its last point.":
        "استورد ملف GPX أو KML أو GeoJSON أو قائمة إحداثيات، ليتحرك الجهاز عليها بالسرعة التي تختارها ثم يبقى عند النقطة الأخيرة.",
    "Import GPX file": "استيراد ملف GPX",
    "Couldn't read %@ as a GPX file.": "تعذّرت قراءة %@ كملف GPX.",
    "Couldn't read %@ as a route. Import a GPX, KML or GeoJSON file, or one with a latitude and longitude on each line.":
        "تعذّرت قراءة %@ كمسار. استورد ملف GPX أو KML أو GeoJSON، أو ملفًا فيه خط العرض وخط الطول في كل سطر.",
    "%@ has no track, route or waypoints in it.":
        "لا يحتوي %@ على مسار مسجّل أو طريق أو نقاط طريق.",
    "As recorded": "كما سُجّل",
    "Walk": "سيرًا على الأقدام",
    "Cycle": "بالدراجة",
    "Drive": "بالسيارة",
    "Speed": "السرعة",
    "Play route": "تشغيل المسار",
    "Playing route · %d%%": "جارٍ تشغيل المسار · ‏%d%%",
    "Route paused · %d%%": "المسار متوقف مؤقتًا · ‏%d%%",
    "Pause": "إيقاف مؤقت",
    "Resume": "استئناف",
    "At the end": "في النهاية",
    "Stay there": "البقاء هناك",
    "Start again": "البدء من جديد",
    "Go back to the real location": "العودة إلى الموقع الحقيقي",
    "Stop here": "التوقف هنا",
    "%@ of %@": "‏%@ من %@",
    "Route finished. The device stays at its last point.":
        "انتهى المسار. يبقى الجهاز عند النقطة الأخيرة.",
    "Route stopped. The device stays where it got to.": "توقف المسار. يبقى الجهاز حيث وصل.",
    "Route playback stopped: %@": "توقف تشغيل المسار: %@",
    // Location › planned routes (OpenStreetMap).
    "Add stop": "إضافة محطة",
    "Add as stop": "إضافة كمحطة",
    "Plan a route": "تخطيط مسار",
    "Travel by": "طريقة التنقل",
    "Goes along each street at its speed limit, from OpenStreetMap. A street without one mapped gets the usual limit for its kind of road.":
        "يسير في كل شارع بحد السرعة المسجّل في OpenStreetMap. والشارع الذي لا حد مسجّل له يأخذ الحد المعتاد لنوعه.",
    "Rides streets and paths a bike can take, at a cycling pace.":
        "يسلك الشوارع والممرات المتاحة للدراجات بسرعة الدراجة.",
    "Walks streets and paths at a walking pace.": "يسلك الشوارع والممرات بسرعة المشي.",
    "Start where the device is": "البدء من مكان الجهاز",
    "Move the map so the pin is on a place, then tap Add stop. Add as many as you like: the route goes to each in order.":
        "حرّك الخريطة حتى يصبح الدبوس على مكان ما، ثم اضغط على “إضافة محطة”. أضف قدر ما تشاء: يمر المسار بها بالترتيب.",
    "The device's location": "موقع الجهاز",
    "Stop %d": "المحطة %d",
    "Clear stops": "مسح المحطات",
    "Move up": "تحريك لأعلى",
    "Move down": "تحريك لأسفل",
    "Find route": "البحث عن مسار",
    "Finding route": "جارٍ البحث عن مسار",
    "Add one more stop to plan a route.": "أضف محطة أخرى لتخطيط مسار.",
    "Routes from OpenStreetMap, © OpenStreetMap contributors":
        "المسارات من OpenStreetMap، © المساهمون في OpenStreetMap",
    "Speed limits are mapped for all of it.": "حدود السرعة مسجّلة للمسار كله.",
    "Speed limits are mapped for %d%% of it; the rest is estimated.":
        "حدود السرعة مسجّلة لـ %d%% منه؛ والباقي تقديري.",
    "Average %@": "المتوسط %@",
    "Speed limit %@": "حد السرعة %@",
    "No speed limit · going %@": "بلا حد للسرعة · الآن %@",
    "No limit mapped · going %@": "حد السرعة غير مسجّل · الآن %@",
    "Going %@": "الآن %@",
    "No street name": "شارع بلا اسم",
    "Estimated speed limit %@": "حد السرعة التقديري %@",
    "No speed limit": "بلا حد للسرعة",
    "No route found between these stops. Move them onto roads or paths, or travel another way.":
        "لم يُعثر على مسار بين هذه المحطات. انقلها إلى طرق أو ممرات، أو اختر طريقة تنقل أخرى.",
    "A stop is too far from any road or path. Move it closer and try again.":
        "إحدى المحطات بعيدة جدًا عن أي طريق أو ممر. قرّبها وأعد المحاولة.",
    "Too many stops for the route server. Take some out and try again.":
        "عدد المحطات أكبر مما يقبله خادم المسارات. أزل بعضها وأعد المحاولة.",
    "That route is too long for the route server. Make it shorter, or split it up.":
        "ذلك المسار أطول مما يقبله خادم المسارات. قصّره أو قسّمه.",
    "The route server is busy. Try again in a minute.":
        "خادم المسارات مشغول. أعد المحاولة بعد دقيقة.",
    "The route server couldn't plan this route (%@).":
        "تعذّر على خادم المسارات تخطيط هذا المسار (%@).",

    // MARK: - Entitlements tab

    "Entitlements": "الصلاحيات",
    "Load apps": "تحميل التطبيقات",
    "%d App ID": "معرّفات App ID: ‏%d",
    "%d App IDs": "معرّفات App ID: ‏%d",
    "No App IDs": "لا توجد معرّفات App ID",
    "This Apple ID hasn't registered any apps yet. Install something with SideInstaller first, then come back.":
        "لم يسجّل Apple ID هذا أي تطبيقات بعد. ثبّت شيئًا باستخدام SideInstaller أولًا، ثم ارجع.",
    "Memory and performance": "الذاكرة والأداء",
    "Other free capabilities": "إمكانات مجانية أخرى",
    "Beta": "تجريبي",
    "Recommended": "موصى به",
    "Select all": "تحديد الكل",
    "None": "بلا",
    "Value|None": "لا يوجد",
    "Enable %d selected": "تفعيل المحدد (%d)",
    "Asking Apple": "جارٍ سؤال Apple",
    "%d of %d enabled": "المفعّل: %d من %d",
    "Install the app again for these to take effect.": "ثبّت التطبيق من جديد لتصبح هذه سارية.",

    // MARK: - Sideloaded apps tab

    "Sideloaded apps": "التطبيقات المحمّلة جانبيًا",
    "Reading the device": "جارٍ قراءة الجهاز",

    // Refresh all: signing the installed apps again.
    "iOS %@ isn't supported — SideInstaller needs iOS %@ or later.":
        "‏iOS %@ غير مدعوم: يحتاج SideInstaller إلى iOS %@ أو أحدث.",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). Under Tools › Certificates, use SideStore's certificate or revoke that one, then refresh again.":
        "لا تصدر Apple شهادة توقيع لـ Apple ID هذا: تفيد بأن هناك شهادة موجودة بالفعل (الخطأ 7460). ضمن الأدوات › الشهادات، استخدم شهادة SideStore أو أبطل تلك الشهادة، ثم جدّد مرة أخرى.",
    "An install is already running. Wait for it to finish, then refresh.":
        "هناك تثبيت قيد التنفيذ بالفعل. انتظر حتى ينتهي، ثم جدّد.",
    "Getting ready": "جارٍ التحضير",
    "Stopping after this app": "سيتوقف بعد هذا التطبيق",
    "Refreshing %@": "جارٍ تجديد %@",
    "Signed by team %@, not the one you're signed in as — refreshing it here would install a second copy.":
        "موقّع من الفريق %@، وليس الفريق الذي سجّلت الدخول به. تجديده هنا سيثبّت نسخة ثانية.",
    "Refreshed. Its seven days start again now.": "تم التجديد. تبدأ أيامه السبعة من جديد الآن.",
    "Nothing was refreshed.": "لم يُجدَّد أي شيء.",
    "Refreshed %d of %d apps.": "تم تجديد %d من %d من التطبيقات.",
    "Refresh all apps?": "هل تريد تجديد كل التطبيقات؟",
    "Refresh all": "تجديد الكل",
    "My apps|Refresh": "تجديد",
    "%@ will be signed again with your Apple ID and installed over the copy on this device. It keeps its data, and its seven days start over.":
        "سيُوقَّع %@ من جديد بـ Apple ID الخاص بك ويُثبَّت فوق النسخة الموجودة على هذا الجهاز. ويحتفظ ببياناته، وتبدأ أيامه السبعة من جديد.",
    "%d apps will be signed again with your Apple ID and installed over the copies on this device. They keep their data, and their seven days start over.":
        "ستُوقَّع التطبيقات (%d) من جديد بـ Apple ID الخاص بك وتُثبَّت فوق النسخ الموجودة على هذا الجهاز. وتحتفظ ببياناتها، وتبدأ أيامها السبعة من جديد.",
    "%@ will get a new provisioning profile from Apple, so its seven days start over. If that isn't enough, it's signed and installed again. It keeps its data.":
        "سيحصل %@ على ملف تزويد جديد من Apple، فتبدأ أيامه السبعة من جديد. وإن لم يكفِ ذلك، يُوقَّع ويُثبَّت مرة أخرى. ويحتفظ ببياناته.",
    "%d apps will get new provisioning profiles from Apple, so their seven days start over. Where that isn't enough, the app is signed and installed again. They keep their data.":
        "ستحصل التطبيقات (%d) على ملفات تزويد جديدة من Apple، فتبدأ أيامها السبعة من جديد. وحيث لا يكفي ذلك، يُوقَّع التطبيق ويُثبَّت مرة أخرى. وتحتفظ ببياناتها.",
    "%@ will be signed again with your certificate and installed over the copy on this device. It keeps its data.":
        "سيُوقَّع %@ من جديد بشهادتك ويُثبَّت فوق النسخة الموجودة على هذا الجهاز. ويحتفظ ببياناته.",
    "%d apps will be signed again with your certificate and installed over the copies on this device. They keep their data.":
        "ستُوقَّع التطبيقات (%d) من جديد بشهادتك وتُثبَّت فوق النسخ الموجودة على هذا الجهاز. وتحتفظ ببياناتها.",
    "%d app can be refreshed from this page.": "تطبيقات يمكن تجديدها من هذه الصفحة: %d.",
    "%d apps can be refreshed from this page.": "تطبيقات يمكن تجديدها من هذه الصفحة: %d.",
    "Reload": "إعادة التحميل",
    "Waiting": "في الانتظار",
    "In progress": "قيد التنفيذ",
    "Failed": "فشل",
    "%d app here has no IPA in SideInstaller, so it can't be refreshed from this page. Refresh it in whatever installed it, or import its .ipa first.":
        "تطبيقات هنا بلا ملف IPA في SideInstaller: ‏%d، لذلك لا يمكن تجديدها من هذه الصفحة. جدّد التطبيق من الأداة التي ثبّتته، أو استورد ملف ‎.ipa الخاص به أولًا.",
    "%d apps here have no IPA in SideInstaller, so they can't be refreshed from this page. Refresh them in whatever installed them, or import their .ipa first.":
        "تطبيقات هنا بلا ملف IPA في SideInstaller: ‏%d، لذلك لا يمكن تجديدها من هذه الصفحة. جدّدها من الأداة التي ثبّتتها، أو استورد ملفات ‎.ipa الخاصة بها أولًا.",
    "%d app": "التطبيقات: %d",
    "%d apps": "التطبيقات: %d",
    "%d app needs refreshing": "تطبيقات تحتاج إلى تجديد: %d",
    "%d apps need refreshing": "تطبيقات تحتاج إلى تجديد: %d",
    "No sideloaded apps": "لا توجد تطبيقات محمّلة جانبيًا",
    "Nothing on this device was installed with a provisioning profile. App Store apps don't expire, so they aren't listed here.":
        "لا يوجد على هذا الجهاز ما ثُبّت بملف تزويد. تطبيقات App Store لا تنتهي صلاحيتها، لذلك لا تظهر هنا.",
    "No matching profile": "لا يوجد ملف تزويد مطابق",
    "Expires today": "ينتهي اليوم",
    "Expires tomorrow": "ينتهي غدًا",
    "Expires in %d days — %@": "ينتهي خلال %d أيام — %@",
    "Expired %@": "انتهى في %@",
    "Unused profiles": "ملفات تزويد غير مستخدمة",
    "Issued to App IDs no installed app is running on, by whichever app or service signed them. iOS keeps each until it runs out.":
        "صادرة لمعرّفات App ID لا يعمل بها أي تطبيق مثبّت، عن أي تطبيق أو خدمة وقّعتها. يحتفظ iOS بكل منها حتى تنتهي صلاحيته.",
    "Older profiles": "ملفات تزويد أقدم",
    "Bundle identifier": "معرّف الحزمة",
    "App ID": "App ID",
    "Version": "الإصدار",
    "Profile name": "اسم ملف التزويد",
    "Team": "الفريق",
    "Team ID": "معرّف الفريق",
    "Issued": "تاريخ الإصدار",
    "Profile UUID": "‏UUID لملف التزويد",
    "Capabilities": "الإمكانات",
    "Wildcard App ID — it covers any bundle id under it, and can't carry app-specific capabilities.":
        "‏App ID عام (بعلامة نجمية): يشمل أي معرّف حزمة يندرج تحته، ولا يمكنه حمل إمكانات خاصة بتطبيق معين.",
    "The device has no provisioning profile for this App ID. The app may already have stopped launching — install it again to fix that.":
        "ليس على الجهاز ملف تزويد لمعرّف App ID هذا. ربما لم يعد التطبيق يفتح. ثبّته من جديد لإصلاح ذلك.",

    // MARK: - Side by Side tool

    // The tool's name is left in English everywhere, as SideStore's is.
    "Side by Side": "Side by Side",
    "Pair with their iPhone": "الإقران مع iPhone الآخر",
    "Install on their iPhone": "التثبيت على iPhone الآخر",
    "The iPhone that paired was this one. Pair from their iPhone's Settings instead. To install on this iPhone, use the Install tab.":
        "الجهاز الذي أُقرن هو iPhone هذا. أجرِ الإقران من إعدادات iPhone الآخر بدلًا من ذلك. للتثبيت على iPhone هذا، استخدم لسان “تثبيت”.",
    "Enter the Apple ID to sign with, and its password.":
        "أدخل Apple ID الذي سيوقّع وكلمة السر الخاصة به.",
    "Wi-Fi is off. Both iPhones have to be on the same Wi-Fi network for this to work.":
        "‏Wi-Fi متوقفة. يجب أن يكون جهازا iPhone على شبكة Wi-Fi نفسها لينجح ذلك.",
    "The release download wasn't an IPA. GitHub may be returning an error page, so try again in a minute.":
        "الإصدار الذي نُزّل ليس ملف IPA. ربما يعيد GitHub صفحة خطأ، فأعد المحاولة بعد دقيقة.",
    "Couldn't download the latest SideInstaller release: %@":
        "تعذّر تنزيل أحدث إصدار من SideInstaller: ‏%@",
    "No SideInstaller IPA downloaded.": "لم يُنزَّل ملف IPA لـ SideInstaller.",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). One has to be revoked first. Use the Certificates tool if this is the Apple ID saved in Settings › Account, or developer.apple.com signed in as it otherwise.":
        "لا تصدر Apple شهادة توقيع لـ Apple ID هذا: تفيد بأن هناك شهادة موجودة بالفعل (الخطأ 7460). يجب إبطال واحدة أولًا. استخدم أداة الشهادات إذا كان هذا هو Apple ID المحفوظ في الإعدادات › الحساب، وإلا فسجّل الدخول به في developer.apple.com.",
    "Apple wouldn't register their iPhone with this Apple ID's developer team, so it won't issue a provisioning profile. %@":
        "لم تسجّل Apple جهاز iPhone الآخر لدى فريق المطورين الخاص بـ Apple ID هذا، لذلك لن تصدر ملف تزويد. %@",
    "No pair record for their iPhone.": "لا يوجد سجل إقران لـ iPhone الآخر.",
    "The link to their iPhone dropped. Start again.":
        "انقطع الاتصال مع iPhone الآخر. ابدأ من جديد.",
    "Set up someone else's iPhone": "إعداد iPhone شخص آخر",
    "Same Wi-Fi network": "شبكة Wi-Fi نفسها",
    "Apple ID to sign with": "‏Apple ID للتوقيع",
    "Waiting for them to pair in Settings…": "في انتظار الإقران من الإعدادات…",
    "Waiting for them to enter the code…": "في انتظار إدخال الرمز…",
    "Pair their iPhone in Settings": "أجرِ الإقران من إعدادات iPhone الآخر",
    "Their iPhone won't ask by itself. Pairing starts from its Settings.":
        "لن يسأل iPhone الآخر من تلقاء نفسه. يبدأ الإقران من إعداداته.",
    "On their iPhone, open Settings › Privacy & Security › Developer Mode.":
        "على iPhone الآخر، افتح الإعدادات › الخصوصية والأمن › نمط المطور.",
    "Tap “Pair with %@”.": "اضغط على “إقران مع %@”.",
    "Enter their iPhone’s passcode if it asks for it.": "أدخل رمز دخول iPhone الآخر إذا طُلب.",
    "Type the code that appears here into the prompt on their iPhone.":
        "اكتب الرمز الذي يظهر هنا في النافذة على iPhone الآخر.",
    "Type this into the prompt on their iPhone.": "اكتب هذا في النافذة على iPhone الآخر.",
    "SideInstaller is already waiting for an iPhone to pair with it, from the Install tab, the Pairing page, or an earlier attempt here. Finish that pairing, or close and reopen SideInstaller, then try again.":
        "ينتظر SideInstaller بالفعل iPhone لإقرانه، من لسان “تثبيت” أو صفحة الإقران أو محاولة سابقة هنا. أكمل ذلك الإقران، أو أغلق SideInstaller وافتحه من جديد، ثم أعد المحاولة.",
    "Pairing with their iPhone didn't finish: %@": "لم يكتمل الإقران مع iPhone الآخر: %@",
    "Their iPhone at %@ refused the connection. It only accepts one while Developer Mode is on, and iOS asks to confirm Developer Mode again after every restart: on their iPhone, turn it on under Settings › Privacy & Security › Developer Mode, then try again.":
        "رفض iPhone الآخر على %@ الاتصال. لا يقبله إلا عندما يكون نمط المطور قيد التشغيل، ويطلب iOS تأكيده مجددًا بعد كل إعادة تشغيل: على iPhone الآخر، شغّله من الإعدادات › الخصوصية والأمن › نمط المطور، ثم أعد المحاولة.",
    "Couldn't reach their iPhone at %@. Check that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "تعذّر الوصول إلى iPhone الآخر على %@. تحقق من أن الجهازين على شبكة Wi-Fi نفسها، ومن أن الشبكة المحلية مفعّلة لـ SideInstaller في إعدادات iPhone هذا. كثيرًا ما تمنع شبكات الضيوف والشبكات العامة الأجهزة من الوصول بعضها إلى بعض.",
    "The link to their iPhone didn't come up: %@": "لم يُنشأ الاتصال مع iPhone الآخر: %@",
    "%d%% downloaded": "تم تنزيل %d%%",
    "%d%% uploaded": "تم رفع %d%%",
    "Start the install": "بدء التثبيت",
    "Clear their details": "مسح بيانات iPhone الآخر",
    "This iPhone is still paired with theirs. Clearing forgets it.":
        "ما زال iPhone هذا مقترنًا مع iPhone الآخر. المسح ينسيه ذلك.",
    "On their iPhone: Settings › General › VPN & Device Management.":
        "على iPhone الآخر: الإعدادات › عام › VPN وإدارة الجهاز.",
    "Tap the Apple ID under “Developer App”, then tap Trust.":
        "اضغط على Apple ID ضمن “تطبيق المطور”، ثم اضغط على “ثقة”.",

    // MARK: - Side by Side, step by step

    "Couldn't download %@: %@": "تعذّر تنزيل %@: %@",
    "Their iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. They need to delete one, then you can try again.":
        "على iPhone الآخر ثلاثة تطبيقات موقّعة بـ Apple ID مجاني، وهو أقصى ما يسمح به iOS، بما فيها المنتهية. يجب حذف واحد منها، ثم يمكنك إعادة المحاولة.",
    "%@ is on their iPhone, but its pairing file couldn't be added (%@). Run Side by Side again, or import a pairing file in %@.":
        "أصبح %@ على iPhone الآخر، لكن تعذّرت إضافة ملف الإقران (%@). شغّل Side by Side مرة أخرى، أو استورد ملف إقران في %@.",
    "Get started": "ابدأ",
    "What should go on their iPhone?": "ما الذي تريد وضعه على iPhone الآخر؟",
    "Pick one. You can come back for another one later.":
        "اختر واحدًا. يمكنك العودة لاحقًا لتطبيق آخر.",
    "Which Apple ID signs it?": "ما Apple ID الذي سيوقّعه؟",
    "The app is signed with it, and needs it again every 7 days to keep opening. Use the iPhone owner's.":
        "يُوقَّع التطبيق به، ويحتاج إليه من جديد كل 7 أيام ليستمر في الفتح. استخدم Apple ID الخاص بصاحب iPhone.",
    "Their Apple ID": "‏Apple ID الخاص بصاحب الجهاز",
    "Recommended: they keep their apps signed with it.":
        "موصى به: يمكنه عندها تجديد توقيع تطبيقاته بنفسه.",
    "My Apple ID": "‏Apple ID الخاص بي",
    "Only if you'll keep their apps signed yourself: they won't have this Apple ID's password.":
        "فقط إذا كنت ستجدّد توقيع التطبيقات بنفسك: لن تكون كلمة سر Apple ID هذا لدى صاحب الجهاز.",
    "Used for this install only, and never saved.": "يُستخدم لهذا التثبيت فقط، ولا يُحفظ أبدًا.",
    "Apple may send a code to their devices, so keep their iPhone close.":
        "قد ترسل Apple رمزًا إلى أجهزة صاحب iPhone، فأبقِ iPhone الآخر قريبًا.",
    "Get their iPhone ready": "جهّز iPhone الآخر",
    "Do this on their iPhone, then start.": "نفّذ هذا على iPhone الآخر، ثم ابدأ.",
    "Connect their iPhone to the same Wi-Fi network as this one.":
        "صِل iPhone الآخر بشبكة Wi-Fi نفسها التي عليها هذا الجهاز.",
    "Turn on Developer Mode under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "شغّل نمط المطور من الإعدادات › الخصوصية والأمن › نمط المطور، وأكّده بعد إعادة التشغيل.",
    "Unlock their iPhone and keep it next to this one.": "افتح قفل iPhone الآخر وأبقِه بجانب هذا.",
    "Installing %@ on their iPhone": "جارٍ تثبيت %@ على iPhone الآخر",
    "Waiting for their iPhone…": "في انتظار iPhone الآخر…",
    "Looking for their iPhone…": "جارٍ البحث عن iPhone الآخر…",
    "Handing over the pairing file…": "جارٍ تسليم ملف الإقران…",
    "Change details": "تغيير التفاصيل",
    "%@ is on their iPhone": "أصبح %@ على iPhone الآخر",
    "Finish on their iPhone": "أكمل على iPhone الآخر",
    "This iPhone no longer keeps a pairing with theirs.":
        "لم يعد iPhone هذا يحتفظ بإقران مع iPhone الآخر.",
    "Install another app": "تثبيت تطبيق آخر",
    "Open SideStore and sign in with the same Apple ID. Its pairing file is already in place.":
        "افتح SideStore وسجّل الدخول بـ Apple ID نفسه. ملف الإقران موجود بالفعل.",
    "Open LiveContainer, go to its Settings tab, and tap “Import Certificate From SideStore”.":
        "افتح LiveContainer وانتقل إلى لسان Settings واضغط على “Import Certificate From SideStore”.",

    // MARK: - Settings

    "Settings": "الإعدادات",
    "Done": "تم",
    "Language": "اللغة",
    "App language": "لغة التطبيق",
    "Main color": "اللون الأساسي",
    "Secondary color": "اللون الثانوي",
    "Cards, popups and quiet buttons use a dark shade of it.":
        "تستخدم البطاقات والنوافذ المنبثقة والأزرار الهادئة درجة داكنة منه.",
    "Custom": "مخصص",
    "Hex code": "رمز Hex",
    "Blue": "أزرق",
    "Purple": "بنفسجي",
    "Pink": "وردي",
    "Red": "أحمر",
    "Orange": "برتقالي",
    "Yellow": "أصفر",
    "Green": "أخضر",
    "Teal": "أزرق مخضر",
    "Sounds": "الأصوات",
    "Sound effects": "المؤثرات الصوتية",
    "Auto": "تلقائي",
    // The Tunnel section: starting LocalDevVPN from here.
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic — the device just isn't listening on its pairing port. That port only opens while Developer Mode is on, and iOS asks for it again after every restart: turn it on under Settings › Privacy & Security › Developer Mode, then try again. If it's already on, pair this iPhone again under “Pairing file”.":
        "رفض شيء ما على %@:%d الاتصال، أي أن النفق ينقل البيانات، لكن الجهاز لا يستمع على منفذ الإقران. لا يُفتح هذا المنفذ إلا عندما يكون نمط المطور قيد التشغيل، ويطلبه iOS مجددًا بعد كل إعادة تشغيل: شغّله من الإعدادات › الخصوصية والأمن › نمط المطور، ثم أعد المحاولة. إذا كان قيد التشغيل بالفعل، فأقرن iPhone هذا من جديد ضمن “ملف الإقران”.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port: Developer Mode is off. Turn it on under Settings › Privacy & Security › Developer Mode (the iPhone restarts), then try again.":
        "رفض شيء ما على %@:%d الاتصال، أي أن النفق ينقل البيانات، لكن iPhone هذا لا يستمع على منفذ الإقران: نمط المطور متوقف. شغّله من الإعدادات › الخصوصية والأمن › نمط المطور (يُعاد تشغيل iPhone)، ثم أعد المحاولة.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port, although Developer Mode is on. Pair this iPhone again under “Pairing file”, then try again. If it still fails, restart the iPhone.":
        "رفض شيء ما على %@:%d الاتصال، أي أن النفق ينقل البيانات، لكن iPhone هذا لا يستمع على منفذ الإقران مع أن نمط المطور قيد التشغيل. أقرن iPhone هذا من جديد ضمن “ملف الإقران”، ثم أعد المحاولة. إذا استمر الفشل، فأعد تشغيل iPhone.",
    "Start LocalDevVPN when needed": "تشغيل LocalDevVPN عند الحاجة",
    "Start LocalDevVPN now": "تشغيل LocalDevVPN الآن",

    "Downloaded IPAs": "ملفات IPA المنزّلة",
    "%@ used": "المساحة المستخدمة: %@",
    "imported": "مستورد",
    "No downloaded IPAs. Ones you install from the Install tab are cached here.":
        "لا توجد ملفات IPA منزّلة. تُحفظ هنا الملفات التي تثبّتها من لسان “تثبيت”.",
    "Downloaded %@": "نُزّل %@",
    "Added %@": "أُضيف %@",
    "Delete this download?": "هل تريد حذف هذا التنزيل؟",
    "Delete": "حذف",
    "“%@” (%@) will be removed. You can download it again any time from the Install tab.":
        "سيُزال “%@” ‏(%@). يمكنك تنزيله مرة أخرى في أي وقت من لسان “تثبيت”.",
    "“%@” (%@) will be removed. SideInstaller can still refresh an app installed from it with a new provisioning profile, but can't sign the app again without this file.":
        "سيُزال “%@” ‏(%@). يظل بإمكان SideInstaller تجديد تطبيق ثُبّت منه بملف تزويد جديد، لكنه لا يستطيع توقيع التطبيق من جديد بدون هذا الملف.",
    "Couldn't delete %@: %@": "تعذّر حذف %@: %@",
    "Server": "الخادم",
    "Custom…": "مخصص…",
    "Server URL": "رابط الخادم",
    "Anisette Server": "خادم Anisette",
    "Starts with %@": "يبدأ بـ %@",
    "Auto starts with the server that signed in last, then tries the others, the ones most likely to work first.":
        "يبدأ “تلقائي” بالخادم الذي نجح به آخر تسجيل دخول، ثم يجرّب الخوادم الأخرى، بدءًا بالأرجح نجاحًا.",
    "Only this server is tried. If it fails, so does sign-in: choose Auto to have SideInstaller try the others.":
        "يُجرّب هذا الخادم فقط. إذا فشل، فشل تسجيل الدخول: اختر “تلقائي” ليجرّب SideInstaller الخوادم الأخرى.",
    "Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let SideInstaller try the others when one fails.":
        "جُرّب فقط الخادم المختار في الإعدادات › خادم Anisette. اختر “تلقائي” هناك ليجرّب SideInstaller الخوادم الأخرى عندما يفشل أحدها.",
    "Apple refused the sign-in before checking your password (error -29004, “possible environment mismatch”). It isn't about your Apple ID or your password: Apple didn't accept the device details the anisette server sent. Try again later, pick another server in Settings › Anisette Server, or check for a SideInstaller update.":
        "رفضت Apple تسجيل الدخول قبل التحقق من كلمة السر (الخطأ ‎-29004، “possible environment mismatch”). لا علاقة لذلك بـ Apple ID أو بكلمة السر: لم تقبل Apple تفاصيل الجهاز التي أرسلها خادم anisette. أعد المحاولة لاحقًا، أو اختر خادمًا آخر في الإعدادات › خادم Anisette، أو تحقق من وجود تحديث لـ SideInstaller.",
    "Device IP": "عنوان IP للجهاز",
    "Advanced": "متقدم",
    "Refresh with profiles only": "التجديد بملفات التزويد فقط",
    "A refresh installs only a new provisioning profile, which saves space and time. When the new profile can't replace the old one, the app is signed and installed again as usual.":
        "لا يثبّت التجديد سوى ملف تزويد جديد، ما يوفّر المساحة والوقت. وعندما لا يمكن للملف الجديد أن يحل محل القديم، يُوقَّع التطبيق ويُثبَّت من جديد كالمعتاد.",
    "Refresh links run without asking": "تشغيل روابط التجديد دون سؤال",
    "A sideinstaller://refresh link then starts Refresh all as soon as it's opened, so a Shortcuts automation can run it with nobody there. Links that install or import something still ask first.":
        "عندها يبدأ رابط sideinstaller://refresh “تجديد الكل” فور فتحه، فيمكن لأتمتة في تطبيق الاختصارات تشغيله دون وجود أحد. أما الروابط التي تثبّت شيئًا أو تستورده فتظل تسأل أولًا.",
    "A link asked SideInstaller to refresh every app it can, as Refresh all does. The apps keep their data. To let these links run without asking, for an automation, turn on Settings › Advanced › Refresh links run without asking.":
        "طلب رابط من SideInstaller تجديد كل التطبيقات التي يمكنه تجديدها، كما يفعل “تجديد الكل”. تحتفظ التطبيقات ببياناتها. للسماح لهذه الروابط بالعمل دون سؤال، من أجل أتمتة، فعّل الإعدادات › متقدم › تشغيل روابط التجديد دون سؤال.",
    "Clear": "مسح",
    "Activity Log (%d)": "سجل النشاط (%d)",
    "Verbose logging": "سجل مفصّل",
    "Adds the messages exchanged with iOS to the log, for tracking down a connection problem. Leave it off otherwise, as they quickly fill the log.":
        "يضيف إلى السجل الرسائل المتبادلة مع iOS لتتبّع مشكلة في الاتصال. اتركه متوقفًا فيما عدا ذلك، لأنها تملأ السجل بسرعة.",

    // Settings › Developer Mode: AMFI requests over the device link.
    "Developer Mode": "نمط المطور",
    "Show Developer Mode in Settings": "إظهار نمط المطور في الإعدادات",
    "Turn on Developer Mode": "تشغيل نمط المطور",
    "Asking this iPhone…": "جارٍ سؤال iPhone هذا…",
    "Turn on Developer Mode?": "هل تريد تشغيل نمط المطور؟",
    "Turn On and Restart": "تشغيل وإعادة تشغيل الجهاز",
    "This iPhone restarts right away. Once you unlock it, tap Turn On in the alert that appears. iOS allows this only while the iPhone has no passcode.":
        "سيُعاد تشغيل iPhone هذا فورًا. بعد فتح قفله، اضغط على “تشغيل” في التنبيه الذي يظهر. لا يسمح iOS بذلك إلا إذا لم يكن لـ iPhone رمز دخول.",
    "Developer Mode is already on.": "نمط المطور قيد التشغيل بالفعل.",
    "Developer Mode now shows under Settings › Privacy & Security, near the bottom. Turn it on there, and iOS restarts to finish.":
        "يظهر نمط المطور الآن في الإعدادات › الخصوصية والأمن، قرب أسفل الصفحة. شغّله هناك، وسيُعاد تشغيل iOS لإكمال ذلك.",
    "Developer Mode is set to turn on, and this iPhone restarts now. Once you unlock it, tap Turn On.":
        "سيُشغَّل نمط المطور، ويُعاد تشغيل iPhone هذا الآن. بعد فتح قفله، اضغط على “تشغيل”.",
    "An install is already running. Wait for it to finish, then try again.":
        "هناك تثبيت قيد التنفيذ بالفعل. انتظر حتى ينتهي، ثم أعد المحاولة.",
    "iOS turns Developer Mode on from here only while this iPhone has no passcode. Tap “Show Developer Mode in Settings” and turn it on there instead.":
        "لا يشغّل iOS نمط المطور من هنا إلا إذا لم يكن لـ iPhone هذا رمز دخول. اضغط على “إظهار نمط المطور في الإعدادات” وشغّله هناك.",
    "This iPhone didn't take the Developer Mode request: %@":
        "لم يقبل iPhone هذا طلب نمط المطور: %@",

    // MARK: - Release channels & downloads

    "Stable": "مستقر",
    "Nightly": "Nightly",

    // Version picker (Advanced)

    "%@ version": "إصدار %@",
    "Latest": "الأحدث",
    "Latest (%@)": "الأحدث (%@)",
    "Couldn't load the other versions: %@": "تعذّر تحميل الإصدارات الأخرى: %@",
    "Try again": "إعادة المحاولة",

    "couldn't find the IPA in the %@ %@ release": "تعذّر العثور على ملف IPA في إصدار %@ ‏%@",
    "%@ has no %@ release right now": "ليس لدى %@ إصدار %@ الآن",
    "bad asset URL": "رابط الملف غير صالح",
    "GitHub is rate-limiting this network — it isn't blocked, and the limit clears itself. Try again %@.":
        "يحدّ GitHub من عدد الطلبات من هذه الشبكة. ليست محجوبة، ويزول الحد من تلقاء نفسه. أعد المحاولة %@.",
    "GitHub answered HTTP %d%@": "أجاب GitHub بـ HTTP %d%@",
    "GitHub isn't serving %@ right now — the repository has been taken down, moved or made private, so there's nothing to download. Nothing is wrong with this iPhone or its network.":
        "لا يوفّر GitHub ‏%@ الآن: أُزيل المستودع أو نُقل أو جُعل خاصًا، لذلك لا يوجد ما يمكن تنزيله. لا مشكلة في iPhone هذا أو في شبكته.",
    "couldn't reach GitHub: %@": "تعذّر الوصول إلى GitHub: ‏%@",
    "GitHub's answer wasn't release information (%@) — something on this network may have replaced it.":
        "لم يكن رد GitHub معلومات إصدار (%@)؛ ربما استبدله شيء ما على هذه الشبكة.",
    "what downloaded as %@ isn't an IPA — something on this network returned a page instead, or the transfer stopped partway.":
        "ما نُزّل باسم %@ ليس ملف IPA: أعاد شيء ما على هذه الشبكة صفحة بدلًا منه، أو توقف النقل في منتصفه.",
    "that link answered HTTP %d — it isn't a direct download, or it needs a sign-in.":
        "أجاب ذلك الرابط بـ HTTP %d: ليس تنزيلًا مباشرًا، أو يحتاج إلى تسجيل دخول.",
    "GitHub has no build of %@'s %@ branch to download right now.":
        "ليس لدى GitHub الآن نسخة من الفرع %2$@ لـ %1$@ لتنزيلها.",
    "couldn't download %@ through nightly.link, which passes on GitHub's builds: %@":
        "تعذّر تنزيل %@ عبر nightly.link الذي ينقل نسخ GitHub: ‏%@",
    "the %@ build that arrived isn't the file GitHub recorded, so it isn't installed. Try again later.":
        "نسخة %@ التي وصلت ليست الملف الذي سجّله GitHub، لذلك لا تُثبَّت. أعد المحاولة لاحقًا.",

    // MARK: - Engine failures

    "Two-factor verification was cancelled.": "أُلغي التحقق بخطوتين.",
    "Incorrect Apple ID or password. Check your Apple Account email and password, then try again.":
        "‏Apple ID أو كلمة السر غير صحيحة. تحقق من البريد الإلكتروني وكلمة السر لحساب Apple، ثم أعد المحاولة.",
    "Apple ID sign-in failed on %@. Error: %@": "فشل تسجيل الدخول بـ Apple ID عبر %@. الخطأ: %@",
    "Apple ID sign-in failed on %@. Error via %@: %@":
        "فشل تسجيل الدخول بـ Apple ID عبر %@. الخطأ عبر %@: %@",
    "Apple's sign-in server refused the request (HTTP 503). It isn't your password or the anisette server, so trying more servers won't help. Try again later, or update SideInstaller.":
        "رفض خادم تسجيل الدخول لدى Apple الطلب (HTTP 503). ليست المشكلة في كلمة السر أو في خادم anisette، لذلك لن تفيد تجربة خوادم أخرى. أعد المحاولة لاحقًا، أو حدّث SideInstaller.",
    "“%@” makes its anisette data with Apple's Android library, and Apple now refuses to finish signing in through those servers (error -80046), after your password and code. In Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "ينشئ “%@” بيانات anisette بمكتبة Apple لنظام Android، ولم تعد Apple تكمل تسجيل الدخول عبر تلك الخوادم (الخطأ ‎-80046)، حتى بعد كلمة السر والرمز. في الإعدادات › خادم Anisette، اختر “تلقائي” أو خادمًا يعمل على Mac مثل “SideStore (New)”.",
    "Apple refused to finish signing in (error -80046), even through a Mac anisette server, the kind it still accepted. Try again later, or check for a SideInstaller update.":
        "رفضت Apple إكمال تسجيل الدخول (الخطأ ‎-80046)، حتى عبر خادم anisette يعمل على Mac، وهو النوع الذي كانت لا تزال تقبله. أعد المحاولة لاحقًا، أو تحقق من وجود تحديث لـ SideInstaller.",
    "Apple refused to finish signing in through “%@” (error -80046). It now only accepts sign-ins through anisette servers on its macOS library: in Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "رفضت Apple إكمال تسجيل الدخول عبر “%@” (الخطأ ‎-80046). لم تعد تقبل تسجيل الدخول إلا عبر خوادم anisette التي تستخدم مكتبة macOS الخاصة بها: في الإعدادات › خادم Anisette، اختر “تلقائي” أو خادمًا يعمل على Mac مثل “SideStore (New)”.",
    "Apple won't send a code by text or call to this sign-in, so it was sent to your Apple devices.":
        "لا ترسل Apple رمزًا برسالة أو مكالمة لتسجيل الدخول هذا، لذلك أُرسل إلى أجهزة Apple الخاصة بك.",
    "Apple didn't confirm sending a code to your Apple devices. If one arrived, enter it; if not, try another way.":
        "لم تؤكد Apple إرسال رمز إلى أجهزة Apple الخاصة بك. إذا وصلك رمز فأدخله؛ وإلا فجرّب طريقة أخرى.",
    "SideInstaller can't reach Apple's sign-in server (gsa.apple.com), though this iPhone has an internet connection. Something is blocking it: a firewall, a DNS filter or ad blocker, Screen Time content restrictions, or another VPN app. Turn it off or try another network, then try again.":
        "لا يستطيع SideInstaller الوصول إلى خادم تسجيل الدخول لدى Apple ‏(gsa.apple.com)، مع أن iPhone هذا متصل بالإنترنت. هناك ما يحجبه: جدار حماية، أو مرشّح DNS أو مانع إعلانات، أو قيود المحتوى في مدة استخدام الجهاز، أو تطبيق VPN آخر. أوقفه أو جرّب شبكة أخرى، ثم أعد المحاولة.",
    "SideInstaller can't reach Apple: Cellular Data is turned off for it. Turn SideInstaller on in Settings › Cellular, or join a Wi-Fi network with internet access, then try again.":
        "لا يستطيع SideInstaller الوصول إلى Apple: البيانات الخلوية متوقفة له. شغّل SideInstaller في الإعدادات › الشبكة الخلوية، أو اتصل بشبكة Wi-Fi متصلة بالإنترنت، ثم أعد المحاولة.",
    "SideInstaller can't reach Apple: iOS isn't letting it use Wi-Fi. In Settings › Apps › SideInstaller › Wireless Data, choose WLAN & Cellular Data, then try again.":
        "لا يستطيع SideInstaller الوصول إلى Apple: لا يسمح له iOS باستخدام Wi-Fi. في الإعدادات › التطبيقات › SideInstaller › البيانات اللاسلكية، اختر “WLAN والبيانات الخلوية”، ثم أعد المحاولة.",
    "SideInstaller can't reach Apple: a VPN set to carry all traffic is disconnected, so iOS is holding traffic back. Reconnect it, or turn off its kill switch or Connect On Demand, then try again.":
        "لا يستطيع SideInstaller الوصول إلى Apple: هناك VPN مضبوط على نقل كل حركة البيانات لكنه غير متصل، لذلك يحجز iOS البيانات. أعد توصيله، أو أوقف خاصية منع الاتصال بدونه أو الاتصال عند الطلب، ثم أعد المحاولة.",
    "SideInstaller can't reach Apple: this iPhone has no internet connection. Connect to Wi-Fi or turn on cellular data, then try again.":
        "لا يستطيع SideInstaller الوصول إلى Apple: لا يوجد اتصال بالإنترنت على iPhone هذا. اتصل بشبكة Wi-Fi أو شغّل البيانات الخلوية، ثم أعد المحاولة.",
    "Apple is temporarily limiting sign-ins for this Apple ID or network (HTTP 429). Trying other servers won't help, and every attempt can extend the wait, so leave it a while before signing in again.":
        "تحدّ Apple مؤقتًا من تسجيل الدخول لـ Apple ID هذا أو لهذه الشبكة (HTTP 429). لن يفيد تجربة خوادم أخرى، وقد تطيل كل محاولة مدة الانتظار، فانتظر فترة قبل تسجيل الدخول مجددًا.",
    "Apple turned this sign-in down before checking the password (error -20970). Check that the Apple ID's email address has no typo. If it's right, the cause is most likely on Apple's side: a new password or more attempts won't help, and too many attempts can lock the account. Try again later.":
        "رفضت Apple تسجيل الدخول هذا قبل التحقق من كلمة السر (الخطأ ‎-20970). تأكد من عدم وجود خطأ إملائي في البريد الإلكتروني لـ Apple ID. إذا كان صحيحًا، فالسبب على الأرجح من جهة Apple: لن تفيد كلمة سر جديدة ولا محاولات أخرى، وقد تؤدي كثرة المحاولات إلى قفل الحساب. أعد المحاولة لاحقًا.",
    "If you're sure the password is right, Apple may be limiting sign-in attempts: wait a while before trying again.":
        "إذا كنت متأكدًا من كلمة السر، فربما تحدّ Apple من محاولات تسجيل الدخول: انتظر قليلًا قبل المحاولة مجددًا.",
    "Apple has locked this Apple Account for security reasons (error -20209), so every sign-in fails until it's unlocked. Reset its password at iforgot.apple.com, then sign in again with the new password.":
        "قفلت Apple حساب Apple هذا لأسباب أمنية (الخطأ ‎-20209)، لذلك يفشل كل تسجيل دخول حتى يُفتح قفله. أعد تعيين كلمة السر في iforgot.apple.com، ثم سجّل الدخول بكلمة السر الجديدة.",
    "the anisette server": "خادم anisette",
    "all %d anisette servers": "كل خوادم anisette ‏(%d)",
    "%d anisette servers (%d skipped)": "خوادم anisette: ‏%d (تم تخطي %d)",
    "Not signed in.": "لم يتم تسجيل الدخول.",
    "No SideStore IPA downloaded.": "لم يُنزَّل ملف IPA لـ SideStore.",
    "Signing failed: %@": "فشل التوقيع: %@",
    "SideInstaller lost the connection to Apple while signing the app. Nothing is wrong with the app or your Apple ID: check the internet connection, then try again. On mobile data, Wi-Fi is more reliable.":
        "فقد SideInstaller الاتصال بـ Apple أثناء توقيع التطبيق. لا مشكلة في التطبيق ولا في Apple ID: تحقق من اتصال الإنترنت، ثم أعد المحاولة. Wi-Fi أكثر موثوقية من البيانات الخلوية.",
    "No signed bundle to install.": "لا توجد حزمة موقّعة للتثبيت.",
    "Device link dropped — reconnect.": "انقطع الاتصال بالجهاز. أعد الاتصال.",
    "Pairing didn't finish — no pairing file yet.": "لم يكتمل الإقران، ولا يوجد ملف إقران بعد.",
    "Pairing file missing — pairing must run first.":
        "ملف الإقران غير موجود؛ يجب إجراء الإقران أولًا.",
    "Pairing file missing — generate it first.": "ملف الإقران غير موجود. أنشئه أولًا.",
    "No pairing file yet — tap “Generate pairing file” first.":
        "لا يوجد ملف إقران بعد. اضغط على “إنشاء ملف الإقران” أولًا.",
    "%@ isn't installed yet — install must run first.":
        "لم يُثبَّت %@ بعد؛ يجب إجراء التثبيت أولًا.",
    "%@ isn't a valid IPA — the download it came from probably returned an error page, or the copy stopped partway. Replace it and tap Install again.":
        "‏%@ ليس ملف IPA صالحًا. ربما أعاد التنزيل صفحة خطأ، أو توقف النسخ في منتصفه. استبدله واضغط على “تثبيت” مرة أخرى.",
    "%@ isn't an IPA. Pick the .ipa file itself — if it looks right, the download may have saved an error page instead, or stopped partway.":
        "‏%@ ليس ملف IPA. اختر ملف ‎.ipa نفسه. إذا بدا صحيحًا، فربما حفظ التنزيل صفحة خطأ بدلًا منه أو توقف في منتصفه.",
    "No IPA imported yet. Tap “Import .ipa” and pick one.":
        "لم يُستورد أي ملف IPA بعد. اضغط على “استيراد ‎.ipa” واختر واحدًا.",
    "Couldn't import %@: %@": "تعذّر استيراد %@: %@",
    "That isn't a link SideInstaller can download. Paste the whole https:// address the .ipa downloads from.":
        "لا يستطيع SideInstaller التنزيل من ذلك الرابط. ألصق عنوان https://‎ الكامل الذي يُنزَّل منه ملف ‎.ipa.",
    "That link didn't return an IPA. It has to download the file itself — a page that only links to the .ipa, or one that asks you to sign in first, arrives here as a web page.":
        "لم يُعِد ذلك الرابط ملف IPA. يجب أن ينزّل الملف نفسه: الصفحة التي تشير فقط إلى ملف ‎.ipa، أو التي تطلب تسجيل الدخول أولًا، تصل إلى هنا كصفحة ويب.",
    "Couldn't download that link: %@": "تعذّر التنزيل من ذلك الرابط: %@",
    "there's nothing to download for a custom IPA — import one first":
        "لا يوجد ما يمكن تنزيله لملف IPA مخصص؛ استورد واحدًا أولًا",
    "your app": "تطبيقك",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists, or that a request for one is still pending (error 7460). SideInstaller couldn't reuse the certificate that's already there, so it stopped instead of replacing it. See the steps above.":
        "لا تصدر Apple شهادة توقيع لـ Apple ID هذا: تفيد بأن هناك شهادة موجودة بالفعل، أو أن طلبًا لواحدة ما زال قيد المعالجة (الخطأ 7460). تعذّر على SideInstaller إعادة استخدام الشهادة الموجودة، فتوقف بدلًا من استبدالها. راجع الخطوات أعلاه.",
    " (UDID %@)": " ‏(UDID ‏%@)",
    "Couldn't register this iPhone%@ with your Apple ID's developer team, so Apple won't issue a provisioning profile. %@ — see the steps above.":
        "تعذّر تسجيل iPhone هذا%@ لدى فريق المطورين الخاص بـ Apple ID لديك، لذلك لن تصدر Apple ملف تزويد. %@. راجع الخطوات أعلاه.",
    "Then come back here — this continues automatically.": "ثم ارجع إلى هنا، ويستمر ذلك تلقائيًا.",
    "Import an .ipa first": "استورد ملف ‎.ipa أولًا",
    "Tap “Import .ipa” above and pick the file — it can live anywhere the Files app can reach, including iCloud Drive or a USB drive.":
        "اضغط على “استيراد ‎.ipa” أعلاه واختر الملف. يمكن أن يكون في أي مكان يصل إليه تطبيق الملفات، بما في ذلك iCloud Drive أو محرك USB.",
    "Or paste a direct download link under that button, and SideInstaller fetches the .ipa itself.":
        "أو ألصق رابط تنزيل مباشرًا تحت ذلك الزر، ويجلب SideInstaller ملف ‎.ipa بنفسه.",
    "Or open the Files app, press and hold the .ipa, tap Share, and pick SideInstaller — that hands the file over without the picker.":
        "أو افتح تطبيق الملفات، واضغط مطولًا على ملف ‎.ipa، ثم اضغط على “مشاركة” واختر SideInstaller. هكذا يُسلَّم الملف دون نافذة الاختيار.",
    "Or copy it into Files › On My iPhone › SideInstaller, where SideInstaller also finds it.":
        "أو انسخه إلى الملفات › على iPhone › SideInstaller، حيث يعثر عليه SideInstaller أيضًا.",
    "This is the way in where GitHub is blocked: fetch the IPA on any device, bring it over, and install it here.":
        "هذه هي الطريقة حيث يكون GitHub محجوبًا: نزّل ملف IPA على أي جهاز، وانقله، وثبّته هنا.",
    "Bring the .ipa yourself": "أحضر ملف ‎.ipa بنفسك",
    "%@ can't be downloaded while its GitHub repository is offline. The other apps still install as usual.":
        "لا يمكن تنزيل %@ ما دام مستودعه على GitHub غير متاح. تُثبَّت التطبيقات الأخرى كالمعتاد.",
    "To install it anyway, get its .ipa from somewhere you trust, name it %@, and copy it into Files › On My iPhone › SideInstaller.":
        "لتثبيته رغم ذلك، احصل على ملف ‎.ipa الخاص به من مكان تثق به، وسمّه %@، وانسخه إلى الملفات › على iPhone › SideInstaller.",
    "Then tap Install again — SideInstaller uses your file instead of downloading one.":
        "ثم اضغط على “تثبيت” مرة أخرى: يستخدم SideInstaller ملفك بدلًا من تنزيل ملف.",
    "Tap “Get the .ipa” below and save the file, or download it on another device and bring it over.":
        "اضغط على “الحصول على ‎.ipa” أدناه واحفظ الملف، أو نزّله على جهاز آخر وانقله.",
    "Back in SideInstaller, pick Custom .ipa under Install, tap “Import .ipa” and choose the file. SideInstaller recognizes %@ and sets it up just like its own download.":
        "بعد العودة إلى SideInstaller، اختر “‎.ipa مخصص” ضمن “تثبيت”، واضغط على “استيراد ‎.ipa” واختر الملف. يتعرّف SideInstaller على %@ ويُعدّه كما لو نزّله بنفسه.",
    "Get the .ipa": "الحصول على ‎.ipa",
    "That code didn't match": "لم يتطابق ذلك الرمز",
    "Tap “Pair with SideInstaller” again for a new code.":
        "اضغط على “إقران مع SideInstaller” مرة أخرى للحصول على رمز جديد.",
    "In Settings, tap “Pair with SideInstaller” again.":
        "في الإعدادات، اضغط على “إقران مع SideInstaller” مرة أخرى.",
    "Type the new 6-digit code SideInstaller shows you. It isn’t your iPhone’s passcode, and the old code no longer works.":
        "اكتب الرمز الجديد المكوّن من 6 أرقام الذي يعرضه لك SideInstaller. ليس رمز دخول iPhone، ولم يعد الرمز القديم يعمل.",
    "Pair this iPhone in Settings": "أقرن iPhone هذا في الإعدادات",
    "Open the Settings app, then go to Privacy & Security › Developer Mode.":
        "افتح تطبيق الإعدادات، ثم انتقل إلى الخصوصية والأمن › نمط المطور.",
    "Tap “Pair with SideInstaller”.": "اضغط على “إقران مع SideInstaller”.",
    "Enter your iPhone’s passcode if it asks for it.": "أدخل رمز دخول iPhone إذا طُلب منك.",
    "Come back to SideInstaller, read the code it shows you, then type that same code into the prompt in Settings.":
        "ارجع إلى SideInstaller واقرأ الرمز الذي يعرضه لك، ثم اكتب الرمز نفسه في النافذة الموجودة في الإعدادات.",
    "Type the code that appears at the top of the screen into the prompt in Settings. If none appears, come back to SideInstaller to read it.":
        "اكتب الرمز الذي يظهر أعلى الشاشة في النافذة الموجودة في الإعدادات. إذا لم يظهر أي رمز، فارجع إلى SideInstaller لقراءته.",
    "Allow notifications when SideInstaller asks: that's how the pairing code reaches you in Settings.":
        "اسمح بالإشعارات عندما يطلبها SideInstaller: هكذا يصلك رمز الإقران وأنت في الإعدادات.",

    // The pairing Live Activity
    "Privacy & Security › Developer Mode › Pair with SideInstaller":
        "الخصوصية والأمن › نمط المطور › إقران مع SideInstaller",
    "Paired": "مقترن",
    "Tap to return to SideInstaller.": "اضغط للعودة إلى SideInstaller.",

    // The install's progress outside the app
    "Installing %@": "جارٍ تثبيت %@",
    "Paused": "متوقف مؤقتًا",
    "Open SideInstaller to finish the install.": "افتح SideInstaller لإكمال التثبيت.",
    "Check the App IDs it needs, then tap Install.":
        "اطّلع على معرّفات App ID التي يحتاج إليها، ثم اضغط على “تثبيت”.",
    "Tap Trust": "اضغط على “ثقة”",
    "Unlock this iPhone and tap Trust when it asks.":
        "افتح قفل iPhone هذا واضغط على “ثقة” عندما يسألك.",

    "A signing certificate already exists": "توجد شهادة توقيع بالفعل",
    "Apple returned error 7460: this Apple ID already has an iOS development certificate, or a request for one is still pending.":
        "أعادت Apple الخطأ 7460: لدى Apple ID هذا شهادة تطوير لنظام iOS بالفعل، أو أن طلبًا لواحدة ما زال قيد المعالجة.",
    "SideInstaller couldn't reuse it. That happens when the certificate was issued somewhere else — AltStore, SideStore, Sideloadly or Xcode on another device — so the private key it needs isn't on this iPhone.":
        "تعذّر على SideInstaller إعادة استخدامها. يحدث ذلك عندما تصدر الشهادة في مكان آخر، مثل AltStore أو SideStore أو Sideloadly أو Xcode على جهاز آخر، فلا يكون مفتاحها الخاص على iPhone هذا.",
    "Use “Revoke and retry” above, or open Certificates in the Tools tab, tap “Load certificates”, and revoke it there.":
        "استخدم “الإبطال وإعادة المحاولة” أعلاه، أو افتح “الشهادات” في لسان “الأدوات”، واضغط على “تحميل الشهادات”، وأبطلها هناك.",
    "Revoking is permanent: every app already signed with that certificate stops launching, on every device.":
        "الإبطال نهائي: يتوقف كل تطبيق موقّع بتلك الشهادة عن الفتح على كل الأجهزة.",
    "Alternatively, sign in with a different (or spare) Apple ID above, then tap Install again.":
        "أو سجّل الدخول أعلاه بـ Apple ID مختلف (أو احتياطي)، ثم اضغط على “تثبيت” مرة أخرى.",

    // MARK: - Guide cards

    // Guide: reset a locked Apple Account

    "Reset your Apple Account password": "إعادة تعيين كلمة السر لحساب Apple",
    "Apple has locked this Apple Account for security reasons, often after too many sign-in attempts. Every sign-in fails until it's unlocked, so tapping Install again won't help yet.":
        "قفلت Apple حساب Apple هذا لأسباب أمنية، وغالبًا ما يحدث ذلك بعد محاولات كثيرة لتسجيل الدخول. يفشل كل تسجيل دخول حتى يُفتح قفله، لذلك لن يفيد الضغط على “تثبيت” مرة أخرى الآن.",
    "Open iForgot, enter this Apple Account's email, and follow Apple's steps to unlock it and reset its password.":
        "افتح iForgot وأدخل البريد الإلكتروني لحساب Apple هذا، ثم اتبع خطوات Apple لفتح قفله وإعادة تعيين كلمة السر.",
    "Back in SideInstaller, open Settings › Account, swipe left on this Apple ID, tap Edit, and enter the new password.":
        "بعد العودة إلى SideInstaller، افتح الإعدادات › الحساب، واسحب إلى اليسار على Apple ID هذا، واضغط على “تعديل”، وأدخل كلمة السر الجديدة.",
    "Then tap Install again.": "ثم اضغط على “تثبيت” مرة أخرى.",
    "Open iForgot": "فتح iForgot",
    "Apple won't let this Apple Account use developer services because of its owner's age (error 1102). Sign in with an adult's Apple Account instead.":
        "لا تسمح Apple لحساب Apple هذا باستخدام خدمات المطورين بسبب عمر صاحبه (الخطأ 1102). سجّل الدخول بحساب Apple لشخص بالغ بدلًا منه.",
    "This Apple ID has no App IDs left (error 9120). A free Apple ID can register 10 a week, and each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "لم تبقَ لدى Apple ID هذا معرّفات App ID ‏(الخطأ 9120). يمكن لـ Apple ID المجاني تسجيل 10 في الأسبوع، ويُحسب كل منها لمدة 7 أيام، فانتظر حتى ينتهي بعضها أو سجّل الدخول بـ Apple ID آخر.",
    "This iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. Delete one of them, then try again.":
        "على iPhone هذا ثلاثة تطبيقات موقّعة بـ Apple ID مجاني، وهو أقصى ما يسمح به iOS، بما فيها المنتهية. احذف واحدًا منها، ثم أعد المحاولة.",
    "This Apple Account can't sign apps": "لا يستطيع حساب Apple هذا توقيع التطبيقات",
    "Apple only lets adults use the developer services SideInstaller signs apps with, and it reports that this Apple Account belongs to someone younger (error 1102).":
        "لا تسمح Apple إلا للبالغين باستخدام خدمات المطورين التي يوقّع بها SideInstaller التطبيقات، وتفيد بأن حساب Apple هذا يخص شخصًا أصغر سنًا (الخطأ 1102).",
    "Sign in with an adult's Apple Account instead: open Settings › Account and add it there.":
        "سجّل الدخول بحساب Apple لشخص بالغ بدلًا منه: افتح الإعدادات › الحساب وأضفه هناك.",
    "Apple won't let this Apple Account use developer services until its email address is verified (error 2160). Verify it at account.apple.com, then try again.":
        "لا تسمح Apple لحساب Apple هذا باستخدام خدمات المطورين حتى يُثبت عنوان بريده الإلكتروني (الخطأ 2160). أثبته في account.apple.com، ثم أعد المحاولة.",
    "Verify your Apple Account's email": "أثبت البريد الإلكتروني لحساب Apple",
    "Apple won't let this Apple Account sign apps until its email address is verified (error 2160). Signing in again or through another anisette server won't change that.":
        "لا تسمح Apple لحساب Apple هذا بتوقيع التطبيقات حتى يُثبت عنوان بريده الإلكتروني (الخطأ 2160). لن يغيّر ذلك تسجيل الدخول من جديد أو استخدام خادم anisette آخر.",
    "Sign in at account.apple.com with this Apple Account and verify its email address when Apple asks. Apple sends the code or link to that address, so check its spam folder too.":
        "سجّل الدخول في account.apple.com بحساب Apple هذا وأثبت عنوان بريده الإلكتروني عندما تطلب Apple ذلك. ترسل Apple الرمز أو الرابط إلى ذلك العنوان، فتحقق من مجلد البريد غير الهام أيضًا.",
    "Open Apple Account": "فتح حساب Apple",
    "No App IDs left this week": "لم تبقَ معرّفات App ID هذا الأسبوع",
    "Every app SideInstaller signs needs an App ID, which its extensions share. A free Apple ID can register 10 a week, and each one counts for 7 days.":
        "يحتاج كل تطبيق يوقّعه SideInstaller إلى App ID تتشاركه امتداداته. يمكن لـ Apple ID المجاني تسجيل 10 في الأسبوع، ويُحسب كل منها لمدة 7 أيام.",
    "They can't be deleted sooner. Wait until some expire, then tap Install again.":
        "لا يمكن حذفها قبل ذلك. انتظر حتى ينتهي بعضها، ثم اضغط على “تثبيت” مرة أخرى.",
    "Or sign in with a different (or spare) Apple ID in Settings › Account, then tap Install again.":
        "أو سجّل الدخول بـ Apple ID مختلف (أو احتياطي) في الإعدادات › الحساب، ثم اضغط على “تثبيت” مرة أخرى.",
    "Three sideloaded apps already": "توجد ثلاثة تطبيقات محمّلة جانبيًا بالفعل",
    "iOS allows three apps signed with a free Apple ID on an iPhone at a time, and it refused a fourth.":
        "يسمح iOS بثلاثة تطبيقات موقّعة بـ Apple ID مجاني على iPhone في الوقت نفسه، وقد رفض تطبيقًا رابعًا.",
    "Expired apps count too. Delete one you no longer need from the Home Screen.":
        "تُحسب التطبيقات المنتهية أيضًا. احذف من الشاشة الرئيسية تطبيقًا لم تعد بحاجة إليه.",
    "Not on the Home Screen? Tools › Sideloaded apps lists them all. Delete it from the App Library, or in Settings › General › iPhone Storage.":
        "ليس على الشاشة الرئيسية؟ تجدها كلها في الأدوات › التطبيقات المحمّلة جانبيًا. احذفه من مكتبة التطبيقات، أو من الإعدادات › عام › سعة تخزين iPhone.",

    // Guide: import a pairing file

    "Import a pairing file": "استورد ملف إقران",
    "iOS %@ is the first version an iPhone can pair with itself on. On this one the pairing file has to be made on a computer.":
        "‏iOS %@ هو أول إصدار يستطيع فيه iPhone الإقران بنفسه. على هذا الجهاز يجب إنشاء ملف الإقران على كمبيوتر.",
    "On a Mac, Windows PC or Linux box, plug this iPhone in, trust the computer, and run jitterbugpair (or “pymobiledevice3 lockdown pair”).":
        "على كمبيوتر Mac أو Windows أو Linux، وصّل iPhone هذا، وثق بالكمبيوتر، وشغّل jitterbugpair (أو “pymobiledevice3 lockdown pair”).",
    "Send the file it writes — a .mobiledevicepairing or .plist — to this iPhone, by AirDrop, iCloud Drive or a cable.":
        "أرسل الملف الذي ينشئه، وهو ‎.mobiledevicepairing أو ‎.plist، إلى iPhone هذا عبر AirDrop أو iCloud Drive أو كبل.",
    "Come back here, tap “Import pairing file”, and pick it. Everything after that works as it does on iOS %@.":
        "ارجع إلى هنا واضغط على “استيراد ملف الإقران” واختره. بعد ذلك يعمل كل شيء كما على iOS %@.",
    "Get jitterbugpair": "الحصول على jitterbugpair",
    "Get idevice_pair": "الحصول على idevice_pair",
    "Make a remote pairing file": "أنشئ ملف إقران عن بُعد",
    "Come back here, tap “Replace” on the Pairing file card, and pick it.":
        "ارجع إلى هنا واضغط على “استبدال” في بطاقة ملف الإقران واختره.",
    "On a Mac, Windows PC or Linux box, open idevice_pair, plug this iPhone in, and tap Trust if it asks. Pick it, choose “Remote pairing”, click “Create”, and keep this iPhone unlocked until it's done.":
        "على كمبيوتر Mac أو Windows أو Linux، افتح idevice_pair ووصّل iPhone هذا واضغط على “ثقة” إذا سألك. اختره، ثم اختر “Remote pairing” وانقر على “Create”، وأبقِ iPhone هذا مفتوح القفل حتى ينتهي.",
    "Click “Save to file…” and send the file to this iPhone, by AirDrop, iCloud Drive or a cable. A pairing file exported from iLoader works too.":
        "انقر على “Save to file…” وأرسل الملف إلى iPhone هذا عبر AirDrop أو iCloud Drive أو كبل. يعمل أيضًا ملف إقران مصدّر من iLoader.",

    // MARK: - Revoke-and-retry (Apple error 7460)

    "A certificate already exists": "توجد شهادة بالفعل",
    "Apple won't issue a second signing certificate for this Apple ID. Revoking the one it already has lets the install continue — but it can't be undone.":
        "لا تصدر Apple شهادة توقيع ثانية لـ Apple ID هذا. إبطال الشهادة الموجودة يسمح للتثبيت بالاستمرار، لكن لا يمكن التراجع عن ذلك.",
    "Loading certificates": "جارٍ تحميل الشهادات",
    "Revoke and retry": "الإبطال وإعادة المحاولة",
    "Which certificate should be revoked?": "أي شهادة تريد إبطالها؟",
    "Apple reports a certificate on this Apple ID, but none came back in the list. It may be a request that's still pending — wait a few minutes and tap Install again.":
        "تفيد Apple بوجود شهادة لدى Apple ID هذا، لكن القائمة عادت فارغة. ربما يكون الطلب قيد المعالجة. انتظر بضع دقائق واضغط على “تثبيت” مرة أخرى.",
    "Every app already signed with the certificate you pick will stop launching, on every device — including apps installed by AltStore, SideStore, or a computer. This can't be undone. The install retries straight afterwards.":
        "كل تطبيق موقّع بالشهادة التي تختارها سيتوقف عن الفتح على كل الأجهزة، بما في ذلك التطبيقات المثبّتة بواسطة AltStore أو SideStore أو كمبيوتر. لا يمكن التراجع عن ذلك. يُعاد التثبيت بعدها مباشرةً.",
    " (expired)": " (منتهية)",
    " (signed SideInstaller)": " (وُقّع بها SideInstaller)",
    "Revoking the certificate SideInstaller itself is signed with stops it from opening too, until it's installed again.":
        "إبطال الشهادة التي وُقّع بها SideInstaller نفسه يمنعه من الفتح أيضًا حتى يُثبَّت من جديد.",

    "Couldn't register this device": "تعذّر تسجيل هذا الجهاز",
    "Your Apple ID has hit its limit of registered devices. Free accounts can only register a handful of devices per year and can't remove old ones until the year resets.":
        "بلغ Apple ID الخاص بك الحد الأقصى للأجهزة المسجّلة. لا تستطيع الحسابات المجانية تسجيل سوى عدد قليل من الأجهزة في السنة، ولا يمكنها إزالة القديمة حتى تبدأ سنة جديدة.",
    "Easiest fix: put a different (or spare) Apple ID in the fields above, then tap Install again.":
        "أسهل حل: ضع Apple ID مختلفًا (أو احتياطيًا) في الحقول أعلاه، ثم اضغط على “تثبيت” مرة أخرى.",
    "SideInstaller couldn't add this iPhone to your Apple ID's developer team automatically. Tapping Install again often works — Apple's developer service is sometimes briefly unavailable.":
        "تعذّر على SideInstaller إضافة iPhone هذا تلقائيًا إلى فريق المطورين الخاص بـ Apple ID لديك. غالبًا ما يفيد الضغط على “تثبيت” مرة أخرى: أحيانًا لا تتوفر خدمة المطورين لدى Apple لفترة قصيرة.",
    "If it keeps failing, add the device by hand. Its UDID is:":
        "إذا استمر الفشل، فأضف الجهاز يدويًا. معرّف UDID الخاص به هو:",
    "Paste that into the “Register a Device” form in the Apple Developer portal (this requires a paid Apple Developer account), then tap Install again.":
        "ألصقه في نموذج “Register a Device” في بوابة Apple Developer (يتطلب ذلك حساب Apple Developer مدفوعًا)، ثم اضغط على “تثبيت” مرة أخرى.",
    "Open device list": "فتح قائمة الأجهزة",

    "Last step: trust %@": "الخطوة الأخيرة: الوثوق بـ %@",
    "Open Settings › General › VPN & Device Management.":
        "افتح الإعدادات › عام › VPN وإدارة الجهاز.",
    "Tap your Apple ID under “Developer App”, then tap Trust.":
        "اضغط على Apple ID الخاص بك ضمن “تطبيق المطور”، ثم اضغط على “ثقة”.",
    "Open %@ from your Home Screen — you're done.": "افتح %@ من الشاشة الرئيسية، وانتهى الأمر.",

    "Import the certificate into LiveContainer": "استورد الشهادة إلى LiveContainer",
    "Open LiveContainer from your Home Screen.": "افتح LiveContainer من الشاشة الرئيسية.",
    "Tap the Settings tab.": "اضغط على لسان Settings.",
    "Tap “Import Certificate From SideStore”.": "اضغط على “Import Certificate From SideStore”.",
    "Wrong device IP": "عنوان IP للجهاز غير صحيح",
    "If you changed LocalDevVPN's addresses, copy its Device IP here — including the /32, if it shows one.":
        "إذا غيّرت عناوين LocalDevVPN، فانسخ عنوان IP للجهاز منه إلى هنا، بما في ذلك ‎/32 إن كان ظاهرًا.",

    // MARK: - About

    "About": "حول",
    "Version %@ (%@)": "الإصدار %@ (%@)",
    "SideInstaller installs SideStore and LiveContainer straight onto your iPhone, with no PC involved.":
        "يثبّت SideInstaller تطبيقي SideStore وLiveContainer مباشرةً على iPhone، بدون كمبيوتر.",

    "Links": "روابط",
    "Source code": "الكود المصدري",
    "Support the project": "دعم المشروع",
    "Crypto": "العملات الرقمية",
    "Donation wallets for Bitcoin, Ethereum and Solana.":
        "محافظ للتبرع بعملات Bitcoin وEthereum وSolana.",
    "Crypto donations": "التبرع بالعملات الرقمية",
    "Donations are entirely optional. They don't buy anything, unlock any feature or get you anything in return; they're just a way to say thanks if SideInstaller has helped you.":
        "التبرع اختياري تمامًا. لا يشتري شيئًا ولا يفتح أي ميزة ولا تحصل على مقابل له؛ إنه مجرد طريقة لقول شكرًا إذا ساعدك SideInstaller.",
    "Coin": "العملة",
    "Network: %@": "الشبكة: %@",
    "QR code for the %@ address": "رمز QR لعنوان %@",
    "Copied": "تم النسخ",
    "Send each coin only on the network shown. Crypto sent on another network can't be recovered.":
        "أرسل كل عملة على الشبكة المعروضة فقط. العملات المرسلة على شبكة أخرى لا يمكن استردادها.",

    "Developers": "المطوّرون",
    "Special thanks": "شكر خاص",
    "For idevice, the library SideInstaller talks to your iPhone through. None of this exists without it.":
        "على idevice، المكتبة التي يتواصل SideInstaller من خلالها مع iPhone. لولاها لما وُجد أي من هذا.",
    "For the support, and for spotting the bugs that got fixed because of it.":
        "على الدعم، وعلى اكتشاف الأخطاء التي أُصلحت بفضل ذلك.",
    "For the Japanese translation.": "على الترجمة اليابانية.",
    "For the Korean translation.": "على الترجمة الكورية.",
    "For the Turkish translation.": "على الترجمة التركية.",

    "Built with": "بُني باستخدام",
    "The open source work this app is built on:":
        "المشاريع مفتوحة المصدر التي بُني عليها هذا التطبيق:",
    "Pairing, the tunnel and the install itself. By jkcoxson, MIT.":
        "الإقران والنفق والتثبيت نفسه. من jkcoxson، برخصة MIT.",
    "Apple ID sign in, certificates and signing on the device. By nab138, MIT.":
        "تسجيل الدخول باستخدام Apple ID والشهادات والتوقيع على الجهاز. من nab138، برخصة MIT.",
    "The code signer isideload uses for each app. By Dadoum, LGPL-2.1.":
        "أداة التوقيع التي يستخدمها isideload لكل تطبيق. من Dadoum، برخصة LGPL-2.1.",
    "The sideloading app this installs for you.": "تطبيق التحميل الجانبي الذي يُثبَّت لك.",
    "Runs sideloaded apps without spending an app slot on each one.":
        "يشغّل التطبيقات المحمّلة جانبيًا دون أن يأخذ كل منها مكان تطبيق.",
    "The developer disk image location spoofing mounts. Mirrored by doronz88.":
        "صورة قرص المطور اللازمة لمحاكاة الموقع. نسخة مستضافة لدى doronz88.",


    // MARK: - Madeira

    "%@ needs iOS %@ or later. This iPhone runs iOS %@.":
        "يحتاج %@ إلى iOS %@ أو أحدث. ويعمل iPhone هذا بنظام iOS %@.",
    "%@ needs iOS %@ or later. Their iPhone runs iOS %@.":
        "يحتاج %@ إلى iOS %@ أو أحدث. ويعمل iPhone الآخر بنظام iOS %@.",
    "Open Madeira from your Home Screen.": "افتح Madeira من الشاشة الرئيسية.",
    "In its setup, under “Set up JIT”, pick “In-app with pairing file”: SideInstaller already put the file there, so tap “Continue”.":
        "أثناء إعداده، ضمن “Set up JIT”، اختر “In-app with pairing file”: وضع SideInstaller الملف هناك بالفعل، فاضغط على “Continue”.",
    "In its setup, under “Set up JIT”, pick how this iPhone gets JIT.":
        "أثناء إعداده، ضمن “Set up JIT”، اختر كيف يحصل iPhone هذا على JIT.",
    "Its signing lasts 7 days. Before they run out, refresh it here under Tools › Sideloaded apps.":
        "يستمر توقيعه 7 أيام. قبل أن تنتهي، جدّده هنا من الأدوات › التطبيقات المحمّلة جانبيًا.",
    "This pairing file has no RPPairing record, the only kind %@ reads.":
        "ليس في ملف الإقران هذا سجل RPPairing، وهو النوع الوحيد الذي يقرؤه %@.",
    "Runs Windows PC games on your iPhone. By Will Faust, GPL-3.0.":
        "يشغّل ألعاب Windows على iPhone. من Will Faust، برخصة GPL-3.0.",

    // MARK: - App ID cost

    "App IDs for this app": "معرّفات App ID لهذا التطبيق",
    "Cost": "التكلفة",
    "Left now": "المتبقي الآن",
    "Left after": "المتبقي بعدها",
    "New App IDs": "معرّفات App ID جديدة",
    "This Apple ID doesn't have enough App IDs left: this app needs %d, and %d are left. Each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "ليس لدى Apple ID هذا عدد كافٍ من معرّفات App ID: يحتاج هذا التطبيق إلى %d، والمتبقي %d. يُحسب كل منها لمدة 7 أيام، فانتظر حتى ينتهي بعضها أو سجّل الدخول بـ Apple ID آخر.",
    "The next one frees up on %@.": "يتاح التالي في %@.",
    "Your Apple ID already has every App ID this app needs, so installing it uses none.":
        "لدى Apple ID الخاص بك كل معرّفات App ID التي يحتاج إليها هذا التطبيق، لذلك لا يأخذ تثبيته أيًا منها.",
    "Signing registers one App ID for the app, and its extensions share it. It counts for 7 days.":
        "يسجّل التوقيع App ID واحدًا للتطبيق وتتشاركه امتداداته. ويُحسب لمدة 7 أيام.",
    "This Apple ID can register %d a week.": "يمكن لـ Apple ID هذا تسجيل %d في الأسبوع.",

    // MARK: - Links (sideinstaller://install, sideinstaller://pairingFile)

    "Install from a link?": "هل تريد التثبيت من رابط؟",
    "Download and install": "تنزيل وتثبيت",
    "SideInstaller will download this .ipa, then sign it with your Apple ID and install it. Only go ahead if you trust where the link came from.":
        "سينزّل SideInstaller ملف ‎.ipa هذا، ثم يوقّعه بـ Apple ID الخاص بك ويثبّته. لا تتابع إلا إذا كنت تثق بمصدر الرابط.",
    "It replaces %@, the custom .ipa you have now.":
        "يحل محل %@، ملف ‎.ipa المخصص الموجود لديك الآن.",
    "Use SideStore's pairing file?": "هل تريد استخدام ملف إقران SideStore؟",
    "Import this pairing file?": "هل تريد استيراد ملف الإقران هذا؟",
    "Import": "استيراد",
    "SideStore sent back the pairing file it has. SideInstaller will connect to this iPhone with it.":
        "أرسل SideStore ملف الإقران الموجود لديه. سيتصل SideInstaller بـ iPhone هذا باستخدامه.",
    "A link sent SideInstaller a pairing file. Only import it if you asked for one: SideInstaller will connect to this iPhone with it.":
        "أرسل رابطٌ إلى SideInstaller ملف إقران. لا تستورده إلا إذا طلبته: سيتصل SideInstaller بـ iPhone هذا باستخدامه.",
    "It replaces %@.": "يحل محل %@.",
    "It replaces the pairing file in use now.": "يحل محل ملف الإقران المستخدم الآن.",
    "Get it from SideStore": "الحصول عليه من SideStore",
    "SideStore opens and sends back the pairing file it has.":
        "يُفتح SideStore ويرسل ملف الإقران الموجود لديه.",
    "SideStore isn't installed on this iPhone, so there's no pairing file to get from it.":
        "‏SideStore غير مثبّت على iPhone هذا، لذلك لا يوجد ملف إقران لأخذه منه.",
    "SideInstaller takes the pairing file LiveContainer's built-in SideStore has.":
        "يأخذ SideInstaller ملف الإقران الموجود لدى SideStore المدمج في LiveContainer.",
    "This is the pairing file LiveContainer's built-in SideStore has. SideInstaller will connect to this iPhone with it.":
        "هذا هو ملف الإقران الموجود لدى SideStore المدمج في LiveContainer. سيتصل SideInstaller بـ iPhone هذا باستخدامه.",
    "In LiveContainer's Multitask Mode, SideInstaller can't open the built-in SideStore's files. Open SideInstaller in LiveContainer without Multitask Mode, then try again, or tap “Import pairing file” and pick the file your computer made.":
        "في نمط تعدد المهام في LiveContainer لا يستطيع SideInstaller فتح ملفات SideStore المدمج. افتح SideInstaller في LiveContainer بدون هذا النمط ثم أعد المحاولة، أو اضغط على “استيراد ملف الإقران” واختر الملف الذي أنشأه الكمبيوتر.",
    "Inside LiveContainer, SideStore can't send its pairing file back to SideInstaller, and LiveContainer's built-in SideStore has none that SideInstaller can use. Tap “Import pairing file” and pick the file your computer made, or import one into SideStore first, then try again here.":
        "داخل LiveContainer لا يستطيع SideStore إرسال ملف الإقران إلى SideInstaller، وليس لدى SideStore المدمج في LiveContainer ملف يمكن لـ SideInstaller استخدامه. اضغط على “استيراد ملف الإقران” واختر الملف الذي أنشأه الكمبيوتر، أو استورد ملفًا في SideStore أولًا، ثم أعد المحاولة هنا.",
    "That install link has no .ipa in it. It needs ?url= followed by the https:// address the .ipa downloads from.":
        "لا يتضمن رابط التثبيت ذاك ملف ‎.ipa. يحتاج إلى ‎?url=‎ متبوعًا بعنوان https://‎ الذي يُنزَّل منه ملف ‎.ipa.",
    "That link was meant to carry a pairing file, but what it holds can't be read.":
        "كان يُفترض أن يحمل ذلك الرابط ملف إقران، لكن لا يمكن قراءة ما فيه.",
    "That link carries a file, but it isn't a pairing file.":
        "يحمل ذلك الرابط ملفًا، لكنه ليس ملف إقران.",

    // MARK: - Report a problem

    "Report a problem": "الإبلاغ عن مشكلة",
    "Report this problem": "الإبلاغ عن هذه المشكلة",
    "Opens a GitHub issue with this app's details, its log and crash logs.":
        "يفتح بلاغًا على GitHub يضم تفاصيل هذا التطبيق وسجله وسجلات الأعطال.",
    "What happened?": "ماذا حدث؟",
    "What were you doing, and what went wrong?": "ماذا كنت تفعل، وما الذي حدث خطأ؟",
    "Say what you tapped, what you expected and what happened instead. English is best, but any language is fine.":
        "اذكر ما ضغطت عليه وما توقعته وما حدث بدلًا منه. الإنجليزية هي الأفضل، لكن أي لغة مناسبة.",
    "Included": "مرفق",
    "Device": "الجهاز",
    "App": "التطبيق",
    "Stopped at": "توقف عند",
    "not connected": "غير متصل",
    "none": "لا يوجد",
    "made on this iPhone": "أُنشئ على iPhone هذا",
    "Runs inside LiveContainer": "يعمل داخل LiveContainer",
    "on": "قيد التشغيل",
    "off": "متوقف",
    "unknown": "غير معروف",
    "yes": "نعم",
    "no": "لا",
    "latest": "الأحدث",
    "custom server": "خادم مخصص",
    "Auto, starts with %@": "تلقائي، يبدأ بـ %@",
    "Error": "الخطأ",
    "Activity log": "سجل النشاط",
    "%d lines": "الأسطر: %d",
    "Your Apple ID, device name, serial numbers and keys are taken out of the log first.":
        "يُزال أولًا من السجل Apple ID الخاص بك واسم الجهاز والأرقام التسلسلية والمفاتيح.",
    "Crash logs": "سجلات الأعطال",
    "Looking for crash logs …": "جارٍ البحث عن سجلات الأعطال …",
    "Look for crash logs on this iPhone": "البحث عن سجلات الأعطال على iPhone هذا",
    "Look again": "البحث مرة أخرى",
    "No crash logs from SideStore, LiveContainer or Madeira in the last %d days.":
        "لا توجد سجلات أعطال من SideStore أو LiveContainer أو Madeira في آخر %d أيام.",
    "Open a GitHub issue": "فتح بلاغ على GitHub",
    "Share the report": "مشاركة التقرير",
    "Preview the report": "معاينة التقرير",
    "Report": "التقرير",
    "The issue opens filled in. When the log is too long for that, SideInstaller copies it for you to paste at the end of the issue. The whole report is also saved in %@.":
        "يُفتح البلاغ معبّأً. وعندما يكون السجل أطول من ذلك، ينسخه SideInstaller لتلصقه في نهاية البلاغ. ويُحفظ التقرير كاملًا أيضًا في %@.",
    "Files › On My iPhone": "الملفات › على iPhone",
    "Copy the full log": "نسخ السجل الكامل",
    "Paste the log into the issue": "ألصق السجل في البلاغ",
    "Open GitHub": "فتح GitHub",
    "The full log is too long to fill in, so SideInstaller copied it. On GitHub, tap the end of the text, choose Paste, then submit the issue.":
        "السجل الكامل أطول من أن يُملأ تلقائيًا، لذلك نسخه SideInstaller. على GitHub، اضغط عند نهاية النص، واختر “لصق”، ثم أرسل البلاغ.",
    "Describe the problem above first.": "صِف المشكلة أعلاه أولًا.",
    "Couldn't save the report: %@": "تعذّر حفظ التقرير: %@",

    // MARK: - Official download check

    "Did you download SideInstaller from sideinstaller.net?":
        "هل نزّلت SideInstaller من sideinstaller.net؟",
    "SideInstaller is open source, so anyone can publish a modified copy that steals the Apple ID typed into it. Only sideinstaller.net is official.":
        "‏SideInstaller مفتوح المصدر، لذلك يمكن لأي شخص نشر نسخة معدّلة تسرق Apple ID الذي يُكتب فيها. الموقع الرسمي الوحيد هو sideinstaller.net.",
    "Yes, from sideinstaller.net": "نعم، من sideinstaller.net",
    "No, or I'm not sure": "لا، أو لست متأكدًا",
    "Don't sign in with this copy": "لا تسجّل الدخول بهذه النسخة",
    "Copies from anywhere other than sideinstaller.net are unofficial and may have been changed to steal your Apple ID. Delete this one and install SideInstaller from sideinstaller.net, then sign in there.":
        "النسخ من أي مكان غير sideinstaller.net ليست رسمية وربما عُدّلت لسرقة Apple ID الخاص بك. احذف هذه النسخة وثبّت SideInstaller من sideinstaller.net، ثم سجّل الدخول هناك.",
    "Open sideinstaller.net": "فتح sideinstaller.net",
    "Back": "رجوع",
    "I understand the risks": "أفهم المخاطر",
    "Use an unofficial copy?": "هل تريد استخدام نسخة غير رسمية؟",
    "If this copy was changed, it can send your Apple ID and password to someone else. Continue only if you trust where it came from.":
        "إذا كانت هذه النسخة معدّلة، فقد ترسل Apple ID وكلمة السر إلى شخص آخر. تابع فقط إذا كنت تثق بمصدرها.",

    // MARK: - Side by Side: their address, and the pairing file SideInstaller gets

    "Couldn't reach their iPhone at %@. Check the address (Settings › Wi-Fi › ⓘ on their iPhone), that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "تعذّر الوصول إلى iPhone الآخر على %@. تحقق من العنوان (الإعدادات › Wi-Fi › ⓘ على iPhone الآخر)، ومن أن الجهازين على شبكة Wi-Fi نفسها، ومن أن الشبكة المحلية مفعّلة لـ SideInstaller في إعدادات iPhone هذا. كثيرًا ما تمنع شبكات الضيوف والشبكات العامة الأجهزة من الوصول بعضها إلى بعض.",
    "Their iPhone": "‏iPhone الآخر",
    "They tapped “Don't Trust” on their iPhone. Start again, and have them tap Trust.":
        "ضُغط على “عدم الثقة” على iPhone الآخر. ابدأ من جديد، واطلب من صاحبه الضغط على “ثقة”.",
    "Pairs from its Settings": "يجري الإقران من إعداداته",
    "Waiting for them to tap Trust…": "في انتظار الضغط على “ثقة”…",
    "Tap Trust on their iPhone": "اضغط على “ثقة” على iPhone الآخر",
    "On their iPhone: Settings › Wi-Fi › ⓘ next to the network, then “IP Address”.":
        "على iPhone الآخر: الإعدادات › Wi-Fi › ⓘ بجانب الشبكة، ثم “عنوان IP”.",
    "Unlock their iPhone, then tap Trust in the prompt that comes up.":
        "افتح قفل iPhone الآخر، ثم اضغط على “ثقة” في النافذة التي تظهر.",
    "This iPhone is %@, so theirs will look similar.":
        "عنوان iPhone هذا هو %@، لذلك سيكون عنوان الآخر مشابهًا.",
    "“%@” isn't an IPv4 address. It should look like 192.168.1.42.":
        "‏“%@” ليس عنوان IPv4. يجب أن يشبه 192.168.1.42.",
    "Do you have the device's IP?": "هل لديك عنوان IP للجهاز؟",
    "Optional": "اختياري",
    "SideInstaller asks their iPhone to pair directly. Needed below iOS 27.":
        "يطلب SideInstaller الإقران من iPhone الآخر مباشرةً. يلزم في الإصدارات الأقدم من iOS 27.",
    "Their iPhone pairs from its own Settings, which needs iOS 27.":
        "يجري الإقران من إعدادات iPhone الآخر، ويتطلب ذلك iOS 27.",
    "IP address": "عنوان IP",
    "Their iPhone runs iOS %@. From iOS 26.4 on, SideInstaller can't use the pairing their iPhone gives over Wi-Fi, so it needs a pairing file made on a computer.":
        "يعمل iPhone الآخر بنظام iOS %@. منذ iOS 26.4 لا يستطيع SideInstaller استخدام الإقران الذي يعطيه ذلك الجهاز عبر Wi-Fi، لذلك يحتاج إلى ملف إقران أُنشئ على كمبيوتر.",
    "Open SideInstaller. Its pairing file is already in place.":
        "افتح SideInstaller. ملف الإقران موجود بالفعل.",
    "Open SideInstaller and import a pairing file made on a computer.":
        "افتح SideInstaller واستورد ملف إقران أُنشئ على كمبيوتر.",
    "%@ is an address this iPhone already holds. Side by Side installs onto someone else's iPhone, so use theirs. To install on this one, use the Install tab.":
        "‏%@ عنوان يملكه iPhone هذا بالفعل. يثبّت Side by Side على iPhone شخص آخر، فاستخدم عنوان ذلك الجهاز. للتثبيت على هذا الجهاز، استخدم لسان “تثبيت”.",
    "Their iPhone runs iOS %@. From iOS 26.4 on, %@ can't use the pairing their iPhone gives over Wi-Fi. iOS 27 pairs from its own Settings instead, which works: update their iPhone, then try again and answer No when asked for its IP.":
        "يعمل iPhone الآخر بنظام iOS %@. منذ iOS 26.4 لا يستطيع %@ استخدام الإقران الذي يعطيه ذلك الجهاز عبر Wi-Fi. في iOS 27 يجري الإقران من إعدادات الجهاز نفسه، وهذا يعمل: حدّث iPhone الآخر، ثم أعد المحاولة وأجب “لا” عند السؤال عن عنوان IP.",

    // MARK: - AltStore

    "couldn't reach %@: %@": "تعذّر الوصول إلى %@: %@",
    "%@ answered HTTP %d": "أجاب %@ بـ HTTP %d",
    "%@'s list of apps couldn't be read (%@). Something on this network may have replaced it.":
        "تعذّرت قراءة قائمة تطبيقات %@ ‏(%@). ربما استبدلها شيء ما على هذه الشبكة.",
    "the %@ that arrived isn't the file %@ lists, so it isn't installed. Try again later.":
        "‏%@ الذي وصل ليس الملف المذكور في قائمة %@، لذلك لا يُثبَّت. أعد المحاولة لاحقًا.",
    "%@ lists no version of %@ that runs on iOS %@.": "لا يذكر %@ أي إصدار من %@ يعمل على iOS %@.",
    "Open AltStore from your Home Screen and sign in with your Apple ID.":
        "افتح AltStore من الشاشة الرئيسية وسجّل الدخول بـ Apple ID الخاص بك.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings. Its pairing file is already in place, so the setup skips pairing.":
        "لتثبيت التطبيقات وتجديدها بدون كمبيوتر، اضغط على “Set up Remote AltServer” في إعدادات AltStore. ملف الإقران موجود بالفعل، لذلك يتخطى الإعداد الإقران.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings and follow its steps.":
        "لتثبيت التطبيقات وتجديدها بدون كمبيوتر، اضغط على “Set up Remote AltServer” في إعدادات AltStore واتبع خطواته.",
    "Open AltStore and sign in with the same Apple ID.":
        "افتح AltStore وسجّل الدخول بـ Apple ID نفسه.",

    // MARK: - Developer team

    "Free · %@": "مجاني · %@",
    "Paid · %@": "مدفوع · %@",
    "This Apple Account is on %d developer teams. Pick the one that signs.":
        "حساب Apple هذا ضمن %d من فرق المطورين. اختر الفريق الذي يوقّع.",
    "Which Team?": "أي فريق؟",
    "Signed this copy of SideInstaller": "وقّع هذه النسخة من SideInstaller",
    "A free team's apps last 7 days; a paid team's last a year.":
        "تعمل تطبيقات الفريق المجاني 7 أيام؛ وتعمل تطبيقات الفريق المدفوع سنة.",
    "An app installed with another team isn't replaced: signing it with this one installs a second copy.":
        "لا يُستبدل تطبيق مثبّت بفريق آخر: توقيعه بهذا الفريق يثبّت نسخة ثانية.",
    "SideInstaller remembers the pick for this Apple ID. To pick again, open Settings › Account, swipe the Apple ID left and tap Team.":
        "يتذكر SideInstaller اختيارك لـ Apple ID هذا. للاختيار من جديد، افتح الإعدادات › الحساب، واسحب Apple ID إلى اليسار، واضغط على “الفريق”.",
    "No developer team was picked, so the sign-in stopped.":
        "لم يُختر أي فريق مطورين، لذلك توقف تسجيل الدخول.",
    "Your Apple Account is on more than one developer team. Open SideInstaller and pick the one that signs.":
        "حساب Apple الخاص بك ضمن أكثر من فريق مطورين. افتح SideInstaller واختر الفريق الذي يوقّع.",
    "Pick the team again?": "هل تريد اختيار الفريق من جديد؟",
    "Pick Again": "الاختيار من جديد",
    "The next sign-in with “%@” asks which developer team signs.":
        "عند تسجيل الدخول التالي بـ “%@” سيُسأل عن فريق المطورين الذي يوقّع.",
    // Shortcuts actions (ShortcutsSupport.swift and the *Shortcuts.swift files).
    "%@ can't be refreshed: SideInstaller has no IPA to sign it again from. Refresh it in whatever installed it, or import its .ipa into SideInstaller first.":
        "لا يمكن تجديد %@: ليس لدى SideInstaller ملف IPA ليوقّعه من جديد. جدّده من الأداة التي ثبّتته، أو استورد ملف ‎.ipa الخاص به في SideInstaller أولًا.",
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Install it again from the Install tab, with that IPA or a newer one. It keeps its data.":
        "يجب توقيع %@ من جديد هذه المرة، وليس لدى SideInstaller ملف IPA الذي ثُبّت منه. ثبّته مرة أخرى من لسان “تثبيت” بملف IPA ذاك أو بأحدث منه. ويحتفظ ببياناته.",
    "%@ is installed.": "تم تثبيت %@.",
    "Apple is asking you to finish signing in. Continue in SideInstaller to answer it.":
        "تطلب منك Apple إكمال تسجيل الدخول. تابع في SideInstaller للرد عليها.",
    "LocalDevVPN is connected.": "‏LocalDevVPN متصل.",
    "LocalDevVPN isn't connected. Continue in SideInstaller to connect it.":
        "‏LocalDevVPN غير متصل. تابع في SideInstaller لتوصيله.",
    "No route is playing.": "لا يوجد مسار قيد التشغيل.",
    "Open SideInstaller and accept its terms first.": "افتح SideInstaller ووافق على شروطه أولًا.",
    "Hand over SideInstaller's pairing file? Whoever holds it can install apps on this iPhone, read their data and debug them. Only continue if you trust where it's going.":
        "هل تريد تسليم ملف إقران SideInstaller؟ من يملكه يستطيع تثبيت التطبيقات على iPhone هذا وقراءة بياناتها وتصحيح أخطائها. لا تتابع إلا إذا كنت تثق بالوجهة.",
    "Pick where the route starts, or set a location first.":
        "اختر أين يبدأ المسار، أو عيّن موقعًا أولًا.",
    "Route started: %@, about %@.": "بدأ المسار: %@، حوالي %@.",
    "That place has no coordinates. Pick it on the map, or type its address.":
        "ليست لذلك المكان إحداثيات. اختره على الخريطة أو اكتب عنوانه.",
    "The install didn't start. Open SideInstaller to see why.":
        "لم يبدأ التثبيت. افتح SideInstaller لمعرفة السبب.",

    // MARK: - Sources

    "Suggested": "مقترحة",

    "Paste the link of a SideStore or AltStore source, or of a .json source file. Its apps, their updates and release notes show here.":
        "ألصق رابط مصدر SideStore أو AltStore، أو رابط ملف مصدر ‎.json. تظهر هنا تطبيقاته وتحديثاتها وملاحظات إصداراتها.",

    "Sources": "المصادر",
    "Add a source": "إضافة مصدر",
    "Add": "إضافة",
    "Apps": "التطبيقات",
    "Updates": "التحديثات",
    "Update": "تحديث",
    "Your sources": "مصادرك",
    "All sources": "كل المصادر",
    "Check for updates": "البحث عن تحديثات",
    "Copy link": "نسخ الرابط",
    "Source options": "خيارات المصدر",
    "Loading…": "جارٍ التحميل…",
    "What's new": "ما الجديد",
    "Version history": "سجل الإصدارات",
    "This version has no release notes.": "لا توجد ملاحظات لهذا الإصدار.",
    "%d update": "التحديثات: %d",
    "%d updates": "التحديثات: %d",
    "%d source": "المصادر: %d",
    "%d sources": "المصادر: %d",
    "Update to %@": "التحديث إلى %@",
    "Install %@ %@?": "هل تريد تثبيت %@ ‏%@؟",
    "Version %@ · from %@": "الإصدار %@ · من %@",
    "%@ installed · %@ available": "المثبّت %@ · المتوفر %@",
    "%@ installed · up to date": "المثبّت %@ · محدَّث",
    "That source is already added.": "أُضيف ذلك المصدر بالفعل.",
    "The source answered with HTTP %d.": "أجاب المصدر بـ HTTP %d.",
    "Couldn't reach the source: %@": "تعذّر الوصول إلى المصدر: %@",
    "That isn't a source link. Paste the whole https:// address of the source.":
        "هذا ليس رابط مصدر. ألصق عنوان https://‎ الكامل للمصدر.",
    "That link didn't return a source. It has to be the source's JSON file itself.":
        "لم يُعِد ذلك الرابط مصدرًا. يجب أن يكون ملف JSON الخاص بالمصدر نفسه.",
    "Downloads the IPA from the source, then signs it with your Apple ID and installs it, as a custom .ipa would be.":
        "ينزّل ملف IPA من المصدر، ثم يوقّعه بـ Apple ID الخاص بك ويثبّته كأي ملف ‎.ipa مخصص.",
    "This version is older than the newest one. It's installed over the copy on this iPhone, which may not open data a newer version saved.":
        "هذا الإصدار أقدم من الأحدث. يُثبَّت فوق النسخة الموجودة على iPhone هذا، وقد لا يفتح البيانات التي حفظها إصدار أحدث.",
    "This version is older than the one on this iPhone (%@). Installed over it, it may not open data the newer version saved.":
        "هذا الإصدار أقدم من الموجود على iPhone هذا (%@). إذا ثُبّت فوقه، فقد لا يفتح البيانات التي حفظها الإصدار الأحدث.",

    // MARK: - JIT

    "%@ has the JIT memory it asked for, so SideInstaller let go of it. JIT stays on until it quits.":
        "حصل %@ على ذاكرة JIT التي طلبها، لذلك تركه SideInstaller. يبقى JIT قيد التشغيل حتى يُغلق.",
    "%@ of JIT memory prepared": "تم تجهيز %@ من ذاكرة JIT",
    "%d app can use JIT": "تطبيقات يمكنها استخدام JIT: ‏%d",
    "%d apps can use JIT": "تطبيقات يمكنها استخدام JIT: ‏%d",
    "Search by name or bundle ID": "البحث بالاسم أو معرّف الحزمة",
    "Attach and detach": "ربط ثم فصل",
    "Attaching the debugger": "جارٍ ربط المصحّح",
    "Auto: %@": "تلقائي: %@",
    "Connecting to this iPhone's debugger": "جارٍ الاتصال بالمصحّح على iPhone هذا",
    "Couldn't open %@ under the debugger: %@": "تعذّر فتح %@ تحت المصحّح: %@",
    "Couldn't reach the debugger on this iPhone: %@": "تعذّر الوصول إلى المصحّح على iPhone هذا: %@",
    "Enable JIT": "تشغيل JIT",
    "JIT is on for %@ until it quits.": "‏JIT قيد التشغيل لـ %@ حتى يُغلق.",
    "JIT is on. SideInstaller stays attached while %@ runs: keep SideInstaller in the background, since closing it ends JIT.":
        "‏JIT قيد التشغيل. يبقى SideInstaller مرتبطًا أثناء عمل %@: أبقِ SideInstaller في الخلفية، لأن إغلاقه ينهي JIT.",
    "JIT needs Developer Mode. Turn it on under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "يحتاج JIT إلى نمط المطور. شغّله من الإعدادات › الخصوصية والأمن › نمط المطور، وأكّده بعد إعادة التشغيل.",
    "JIT on for %@": "‏JIT قيد التشغيل لـ %@",
    "Legacy": "قديم",
    "No app on this iPhone is signed for development, which a debugger needs. Install the app with SideStore or SideInstaller, which sign apps that way, then load the apps again.":
        "لا يوجد على iPhone هذا تطبيق موقّع للتطوير، وهو ما يحتاج إليه المصحّح. ثبّت التطبيق باستخدام SideStore أو SideInstaller، فهما يوقّعان التطبيقات بهذه الطريقة، ثم حمّل التطبيقات من جديد.",
    "No apps can use JIT": "لا يوجد تطبيق يمكنه استخدام JIT",
    "Opening %@": "جارٍ فتح %@",
    "Quit %@": "أغلق %@",
    "The debugger couldn't attach to %@ (%@). Install it again with SideStore or SideInstaller, which sign apps so a debugger can attach.":
        "تعذّر على المصحّح الارتباط بـ %@ ‏(%@). ثبّته من جديد باستخدام SideStore أو SideInstaller، فهما يوقّعان التطبيقات بحيث يمكن للمصحّح الارتباط بها.",
    "The debugger lost %@ (%@). Open it with JIT again.":
        "فقد المصحّح %@ ‏(%@). افتحه مع JIT مرة أخرى.",
    "Universal": "عام",

    // MARK: - Mobile Data Mode (beta)

    "Next, SideInstaller signs in to Apple, downloads the app and has Apple sign it, which needs the internet.":
        "بعد ذلك يسجّل SideInstaller الدخول إلى Apple وينزّل التطبيق ويحصل على توقيع Apple له، ويحتاج ذلك إلى الإنترنت.",
    "Next, SideInstaller signs in to Apple, which needs the internet.":
        "بعد ذلك يسجّل SideInstaller الدخول إلى Apple، ويحتاج ذلك إلى الإنترنت.",
    "Next, Apple signs the app, which needs the internet.":
        "بعد ذلك توقّع Apple التطبيق، ويحتاج ذلك إلى الإنترنت.",
    "Next, SideInstaller downloads the developer disk image, which needs the internet.":
        "بعد ذلك ينزّل SideInstaller صورة قرص المطور، ويحتاج ذلك إلى الإنترنت.",
    "Next, Apple signs the developer disk image for this iPhone, which needs the internet.":
        "بعد ذلك توقّع Apple صورة قرص المطور لـ iPhone هذا، ويحتاج ذلك إلى الإنترنت.",
    "Try Mobile Data Mode?": "هل تريد تجربة نمط البيانات الخلوية؟",
    "Mobile Data Mode works around that with Airplane Mode: you turn it on while SideInstaller connects, and off again when SideInstaller needs the internet. SideInstaller tells you when.":
        "يلتف نمط البيانات الخلوية على ذلك بنمط الطيران: تشغّله بينما يتصل SideInstaller، وتوقفه عندما يحتاج SideInstaller إلى الإنترنت. يخبرك SideInstaller متى تفعل ذلك.",
    "Wi-Fi is the stable way, and the safer one. To use it, turn on Wi-Fi and try again.":
        "‏Wi-Fi هي الطريقة المستقرة والأكثر أمانًا. لاستخدامها، شغّل Wi-Fi وأعد المحاولة.",
    "Try Mobile Data Mode": "تجربة نمط البيانات الخلوية",
    "Use Wi-Fi Instead": "استخدام Wi-Fi بدلًا من ذلك",
    "Turn on Airplane Mode": "شغّل نمط الطيران",
    "The connection SideInstaller kept has closed, so it needs a new one.":
        "أُغلق الاتصال الذي كان SideInstaller يحتفظ به، لذلك يحتاج إلى اتصال جديد.",
    "Open Control Center: swipe down from the top-right corner of the screen.":
        "افتح مركز التحكم: اسحب لأسفل من أعلى يمين الشاشة.",
    "Come back to SideInstaller. It carries on by itself.":
        "ارجع إلى SideInstaller. يتابع العمل من تلقاء نفسه.",
    "Then pair this iPhone with SideInstaller in Settings, as usual.":
        "ثم أقرن iPhone هذا مع SideInstaller في الإعدادات كالمعتاد.",
    "Connecting in Airplane Mode": "جارٍ الاتصال في نمط الطيران",
    "Keep Airplane Mode on until SideInstaller asks you to turn it off.":
        "أبقِ نمط الطيران قيد التشغيل حتى يطلب منك SideInstaller إيقافه.",
    "Turn off Airplane Mode": "أوقف نمط الطيران",
    "SideInstaller is connected, and keeps its connection once mobile data is back.":
        "‏SideInstaller متصل، ويحتفظ باتصاله بعد عودة البيانات الخلوية.",
    "Open Control Center again.": "افتح مركز التحكم مرة أخرى.",
    "Tap Airplane Mode to turn it off.": "اضغط على نمط الطيران لإيقافه.",
    "Come back to SideInstaller. It carries on once mobile data is back.":
        "ارجع إلى SideInstaller. يتابع العمل بعد عودة البيانات الخلوية.",
    "You can turn off Airplane Mode": "يمكنك إيقاف نمط الطيران",
    "SideInstaller is done with Airplane Mode for now, and keeps its connection for what you do next. Turn Airplane Mode off whenever you like.":
        "لم يعد SideInstaller بحاجة إلى نمط الطيران الآن، ويحتفظ باتصاله لما ستفعله بعد ذلك. أوقف نمط الطيران متى شئت.",
    "Waiting for Airplane Mode…": "في انتظار نمط الطيران…",
    "Waiting for mobile data…": "في انتظار البيانات الخلوية…",
    "This iPhone is on mobile data. Continue in SideInstaller to use Mobile Data Mode.":
        "يستخدم iPhone هذا البيانات الخلوية. تابع في SideInstaller لاستخدام نمط البيانات الخلوية.",
    "Mobile data": "البيانات الخلوية",
    "Mobile Data Mode": "نمط البيانات الخلوية",

    // My apps: the apps SideInstaller installed.
    "My apps": "تطبيقاتي",
    "No apps yet": "لا توجد تطبيقات بعد",
    "Apps SideInstaller installs show up here, with how long they have left.":
        "تظهر هنا التطبيقات التي يثبّتها SideInstaller، مع المدة المتبقية لكل منها.",
    "Its IPA is gone. Install it again to refresh it.":
        "لم يعد ملف IPA الخاص به موجودًا. ثبّته من جديد لتجديده.",

    // MARK: - Connecting: this iPhone by itself, and the backup connection for when that fails
    "iOS refused the connection to %@ on this iPhone, before anything was sent. It does that for this iPhone's own addresses, like the tunnel's own end. Device IP, in Settings › Backup connection, has to be the tunnel's other end: 10.7.0.1, the default. If it already is, turn Loopback off and on again, then try again.":
        "رفض iOS الاتصال بـ %@ على iPhone هذا قبل إرسال أي شيء. يفعل ذلك مع عناوين iPhone هذا نفسه، مثل طرف النفق الخاص به. يجب أن يكون عنوان IP للجهاز، في الإعدادات › الاتصال الاحتياطي، هو الطرف الآخر من النفق: 10.7.0.1، وهو الافتراضي. إذا كان كذلك بالفعل، فأوقف Loopback ثم شغّله، وأعد المحاولة.",
    "This iPhone hung up on the connection as soon as it opened. From iOS 26.4 on it does that to lockdown pairing files, like this one. Pair this iPhone with itself instead: tap “Regenerate” under Tools › Pairing, or tap Install, which pairs it first.":
        "قطع iPhone هذا الاتصال فور فتحه. منذ iOS 26.4 يفعل ذلك مع ملفات إقران lockdown، مثل هذا الملف. أقرن iPhone هذا بنفسه بدلًا من ذلك: اضغط على “إعادة الإنشاء” ضمن الأدوات › الإقران، أو اضغط على “تثبيت” الذي يُجري الإقران أولًا.",
    "This iPhone hung up on the connection as soon as it opened. Since iOS 26.4 it does that to lockdown pairing files, like this one, so a new one of the same kind won't help. A remote pairing file still works: on a computer, open idevice_pair, choose “Remote pairing”, click “Create”, then “Save to file…”, and import the file under “Pairing file”.":
        "قطع iPhone هذا الاتصال فور فتحه. منذ iOS 26.4 يفعل ذلك مع ملفات إقران lockdown، مثل هذا الملف، لذلك لن يفيد ملف جديد من النوع نفسه. ما زال ملف الإقران عن بُعد يعمل: على كمبيوتر، افتح idevice_pair واختر “Remote pairing” وانقر على “Create” ثم “Save to file…”، واستورد الملف ضمن “ملف الإقران”.",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, or turn on Airplane Mode with %@ connected, then try again.":
        "يستخدم iPhone هذا البيانات الخلوية، وعندها يُبقي iOS منفذ الإقران مغلقًا، لذلك رفض %@:%d الاتصال. اتصل بشبكة Wi-Fi، أو شغّل نمط الطيران مع بقاء %@ متصلًا، ثم أعد المحاولة.",
    "LocalDevVPN isn't installed, and it's gone from the App Store. Use Loopback in WireGuard instead: SideInstaller's Settings show how, under Backup connection.":
        "‏LocalDevVPN غير مثبّت، ولم يعد موجودًا في App Store. استخدم Loopback في WireGuard بدلًا منه: توضح إعدادات SideInstaller الطريقة ضمن الاتصال الاحتياطي.",
    "This iPhone hung up on the connection: from iOS 26.4 on, it does that to lockdown pairing files like this one. See the steps above.":
        "قطع iPhone هذا الاتصال: منذ iOS 26.4 يفعل ذلك مع ملفات إقران lockdown مثل هذا الملف. راجع الخطوات أعلاه.",
    "Device IP is %@, one of this iPhone's own addresses, and iOS won't let an app connect to those. In Settings › Backup connection, set Device IP back to 10.7.0.1, the default: the tunnel's other end, not its own.":
        "عنوان IP للجهاز هو %@، وهو أحد عناوين iPhone هذا نفسه، ولا يسمح iOS لأي تطبيق بالاتصال بها. في الإعدادات › الاتصال الاحتياطي، أعده إلى 10.7.0.1، وهو الافتراضي: الطرف الآخر من النفق، وليس طرفه الخاص.",
    "Join Wi-Fi": "الاتصال بشبكة Wi-Fi",
    "SideInstaller connects to this iPhone over Wi-Fi. In the Settings app, open Wi-Fi and join a network.":
        "يتصل SideInstaller بـ iPhone هذا عبر Wi-Fi. في تطبيق الإعدادات، افتح Wi-Fi واتصل بشبكة.",
    "No Wi-Fi around? In the Settings app, open Personal Hotspot and turn on “Allow Others to Join”. Nobody has to join it.":
        "لا توجد شبكة Wi-Fi قريبة؟ في تطبيق الإعدادات، افتح “نقطة الاتصال الشخصية” وشغّل “السماح للآخرين بالانضمام”. لا يلزم أن ينضم أحد إليها.",
    "Couldn't connect to this iPhone": "تعذّر الاتصال بـ iPhone هذا",
    "Add Loopback to it from SideInstaller: Settings › Backup connection.":
        "أضف Loopback إليه من SideInstaller: الإعدادات › الاتصال الاحتياطي.",
    "The address in Settings › Backup connection › Device IP is one this iPhone already holds, so there's nothing at the other end to connect to.":
        "العنوان في الإعدادات › الاتصال الاحتياطي › عنوان IP للجهاز هو عنوان يملكه iPhone هذا بالفعل، لذلك لا يوجد في الطرف الآخر ما يمكن الاتصال به.",
    "If you reach GitHub through a VPN or proxy app, turn it on, then tap Install again.":
        "إذا كنت تصل إلى GitHub عبر تطبيق VPN أو بروكسي، فشغّله ثم اضغط على “تثبيت” مرة أخرى.",
    "Then tap Install.": "ثم اضغط على “تثبيت”.",
    "From iOS 26.4 on it has to be a remote pairing file: this iPhone hangs up on apps that use a lockdown one, like jitterbugpair's.":
        "منذ iOS 26.4 يجب أن يكون ملف إقران عن بُعد: يقطع iPhone هذا الاتصال مع التطبيقات التي تستخدم ملف lockdown، مثل ملف jitterbugpair.",
    "The pairing file you imported is a lockdown one. Since iOS 26.4, this iPhone hangs up on apps that use those, so it can't connect, and a new one of the same kind won't either.":
        "ملف الإقران الذي استوردته من نوع lockdown. منذ iOS 26.4 يقطع iPhone هذا الاتصال مع التطبيقات التي تستخدم هذه الملفات، فلا يمكنه الاتصال، ولن يفيد ملف جديد من النوع نفسه.",
    "WireGuard is on, but nothing comes back through it. Turn on the tunnel named Loopback in it, then try again.":
        "‏WireGuard قيد التشغيل، لكن لا يعود شيء من خلاله. شغّل فيه النفق المسمى Loopback، ثم أعد المحاولة.",
    "Turn on Loopback": "تشغيل Loopback",
    "Set up Loopback": "إعداد Loopback",
    "Loopback is off": "‏Loopback متوقف",
    "Wi-Fi off": "‏Wi-Fi متوقف",
    "iOS only lets SideInstaller connect to this iPhone through a loopback VPN. You set it up once.":
        "لا يسمح iOS لـ SideInstaller بالاتصال بـ iPhone هذا إلا عبر VPN يعيد الاتصال إلى الجهاز نفسه. تعدّه مرة واحدة.",
    "Loopback isn't on. Turn it on in WireGuard, then try again. If you haven't set it up yet, SideInstaller's Settings show how, under Backup connection.":
        "‏Loopback ليس قيد التشغيل. شغّله في WireGuard، ثم أعد المحاولة. إذا لم تعدّه بعد، توضح إعدادات SideInstaller الطريقة ضمن الاتصال الاحتياطي.",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, then try again.":
        "يتصل SideInstaller بـ iPhone هذا عبر Wi-Fi. اتصل بشبكة، ثم أعد المحاولة.",
    "SideInstaller connects to this iPhone over Wi-Fi, with Loopback on. With a lockdown pairing file made on a computer, it needs no VPN.":
        "يتصل SideInstaller بـ iPhone هذا عبر Wi-Fi مع تشغيل Loopback. مع ملف إقران lockdown أُنشئ على كمبيوتر، لا يحتاج إلى VPN.",
    "Ready": "جاهز",
    "Backup connection on": "الاتصال الاحتياطي قيد التشغيل",
    "No Wi-Fi or hotspot": "لا توجد شبكة Wi-Fi أو نقطة اتصال",
    "Couldn't connect": "تعذّر الاتصال",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, or turn on Personal Hotspot, then try again.":
        "يتصل SideInstaller بـ iPhone هذا عبر Wi-Fi. اتصل بشبكة، أو شغّل نقطة الاتصال الشخصية، ثم أعد المحاولة.",
    "Try the other network first: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot.":
        "جرّب الشبكة الأخرى أولًا: نقطة الاتصال الشخصية إذا كنت على Wi-Fi، أو Wi-Fi إذا كنت تستخدم نقطة الاتصال الشخصية.",
    "SideInstaller couldn't connect to this iPhone. Try the other network: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot. If that doesn't work either, set up the backup connection: it's in SideInstaller's Settings, under Backup connection.":
        "تعذّر على SideInstaller الاتصال بـ iPhone هذا. جرّب الشبكة الأخرى: نقطة الاتصال الشخصية إذا كنت على Wi-Fi، أو Wi-Fi إذا كنت تستخدم نقطة الاتصال الشخصية. إذا لم يفد ذلك أيضًا، فأعدّ الاتصال الاحتياطي: تجده في إعدادات SideInstaller ضمن الاتصال الاحتياطي.",
    "SideInstaller connects to this iPhone over Wi-Fi. No Wi-Fi around? Turn on Personal Hotspot instead: nobody has to join it.":
        "يتصل SideInstaller بـ iPhone هذا عبر Wi-Fi. لا توجد شبكة Wi-Fi قريبة؟ شغّل نقطة الاتصال الشخصية بدلًا منها: لا يلزم أن ينضم أحد إليها.",
    "Use the backup connection": "استخدام الاتصال الاحتياطي",
    "Still not connecting? Use the backup connection:":
        "ما زال الاتصال متعذرًا؟ استخدم الاتصال الاحتياطي:",
    "You only need this when SideInstaller can't connect to this iPhone by itself.":
        "لا تحتاج إلى هذا إلا عندما لا يستطيع SideInstaller الاتصال بـ iPhone هذا بنفسه.",
    "Loopback is a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "‏Loopback هو VPN تشغّله في تطبيق WireGuard المجاني. يبقى داخل iPhone هذا ولا ينقل إلا اتصال SideInstaller، وليس بيانات الإنترنت الخاصة بك.",
    "It goes through Loopback, a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "يمر عبر Loopback، وهو VPN تشغّله في تطبيق WireGuard المجاني. يبقى داخل iPhone هذا ولا ينقل إلا اتصال SideInstaller، وليس بيانات الإنترنت الخاصة بك.",
    "Loopback works only on Wi-Fi, and only while SideInstaller is open.":
        "لا يعمل Loopback إلا على Wi-Fi، وفقط ما دام SideInstaller مفتوحًا.",
    "iOS runs one VPN at a time, so turning on Loopback turns off any other.":
        "لا يشغّل iOS إلا VPN واحدًا في كل مرة، لذلك يوقف تشغيل Loopback أي VPN آخر.",
    "Backup connection": "الاتصال الاحتياطي",
    "This iPhone is on mobile data, and iOS doesn't accept new connections over %@ then.":
        "يستخدم iPhone هذا البيانات الخلوية، وعندها لا يقبل iOS اتصالات جديدة عبر %@.",
    "Wi-Fi or Personal Hotspot is simpler: with either on, SideInstaller connects by itself. Turn one on and try again.":
        "استخدام Wi-Fi أو نقطة الاتصال الشخصية أبسط: عند تشغيل أي منهما يتصل SideInstaller بنفسه. شغّل واحدة وأعد المحاولة.",
    "Use Wi-Fi or Hotspot Instead": "استخدام Wi-Fi أو نقطة الاتصال بدلًا من ذلك",
    "Tap Airplane Mode to turn it on. Leave Wi-Fi off and %@ connected.":
        "اضغط على نمط الطيران لتشغيله. اترك Wi-Fi متوقفة و%@ متصلًا.",
    "Airplane Mode is on, but %@ isn't connected. Connect it again.":
        "نمط الطيران قيد التشغيل، لكن %@ غير متصل. وصّله مرة أخرى.",
    "Connection": "الاتصال",
    "Backup app": "تطبيق الاتصال الاحتياطي",
    "This iPhone": "‏iPhone هذا",
    "SideInstaller connects to this iPhone by itself, over Wi-Fi or Personal Hotspot. The backup connection is only for when that doesn't work.":
        "يتصل SideInstaller بـ iPhone هذا بنفسه، عبر Wi-Fi أو نقطة الاتصال الشخصية. الاتصال الاحتياطي مخصص فقط للحالات التي لا ينجح فيها ذلك.",
    "For where Apple is only reached through another VPN: iOS runs one VPN at a time. An install over the backup connection then waits while you switch to your VPN for the Apple sign-in, the download and the signing, and again while you switch back to Loopback to install.":
        "للأماكن التي لا يمكن فيها الوصول إلى Apple إلا عبر VPN آخر: لا يشغّل iOS إلا VPN واحدًا في كل مرة. عندها ينتظر التثبيت عبر الاتصال الاحتياطي بينما تنتقل إلى VPN الخاص بك لتسجيل الدخول إلى Apple والتنزيل والتوقيع، ثم مرة أخرى بينما تعود إلى Loopback للتثبيت.",
    "Where the backup connection finds this iPhone. Leave it at 10.7.0.1 unless you changed LocalDevVPN's addresses.":
        "حيث يجد الاتصال الاحتياطي iPhone هذا. اتركه 10.7.0.1 إلا إذا غيّرت عناوين LocalDevVPN.",
    "Started only when SideInstaller can't connect to this iPhone by itself.":
        "يُشغَّل فقط عندما لا يستطيع SideInstaller الاتصال بـ iPhone هذا بنفسه.",
    "Needs Wi-Fi on their iPhone": "يحتاج إلى Wi-Fi على جهاز iPhone الآخر",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback: SideInstaller connects through it.":
        "احصل على WireGuard من App Store وأضف Loopback من sideinstaller.net/loopback: يتصل SideInstaller من خلاله.",
    "Keep their iPhone on Wi-Fi: SideInstaller works over it.":
        "أبقِ iPhone الآخر على Wi-Fi: يعمل SideInstaller عبرها.",

    // MARK: - Loopback: WireGuard, in place of LocalDevVPN
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, then try again: WireGuard stops in Airplane Mode, so it can't loop the connection back on mobile data.":
        "يستخدم iPhone هذا البيانات الخلوية، وعندها يُبقي iOS منفذ الإقران مغلقًا، لذلك رفض %@:%d الاتصال. اتصل بشبكة Wi-Fi ثم أعد المحاولة: يتوقف WireGuard في نمط الطيران، فلا يستطيع إعادة توجيه الاتصال على البيانات الخلوية.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. Check that Loopback is the VPN that's on and that Developer Mode is on (Settings › Privacy & Security › Developer Mode), then try again. If it still fails, restart the iPhone.":
        "قبل شيء ما على %@:%d الاتصال لكنه لم يستجب كمنفذ إقران iPhone هذا، ولم يستجب أي منفذ آخر كذلك. تأكد من أن Loopback هو VPN المشغّل وأن نمط المطور قيد التشغيل (الإعدادات › الخصوصية والأمن › نمط المطور)، ثم أعد المحاولة. إذا استمر الفشل، فأعد تشغيل iPhone.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. The iPhone's pairing service isn't answering. Close any other pairing or sideloading app, tap “Regenerate” under Tools › Pairing to pair this iPhone again, then try again. If it still fails, restart the iPhone and check that Loopback is the VPN that's on.":
        "قبل شيء ما على %@:%d الاتصال لكنه لم يستجب كمنفذ إقران iPhone هذا، ولم يستجب أي منفذ آخر كذلك. خدمة الإقران في iPhone لا تستجيب. أغلق أي تطبيق آخر للإقران أو التحميل الجانبي، واضغط على “إعادة الإنشاء” ضمن الأدوات › الإقران لإقران iPhone هذا من جديد، ثم أعد المحاولة. إذا استمر الفشل، فأعد تشغيل iPhone وتأكد من أن Loopback هو VPN المشغّل.",
    "Get WireGuard from the App Store.": "احصل على WireGuard من App Store.",
    "Turn on Loopback in it. Then come back here — this continues automatically.":
        "شغّل Loopback فيه. ثم ارجع إلى هنا، ويستمر ذلك تلقائيًا.",
    "Close the other app": "أغلق التطبيق الآخر",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't.":
        "‏WireGuard قيد التشغيل، لكن تطبيقًا آخر يستجيب له (SideStore أو siboot)، لذلك لا يستطيع SideInstaller ذلك.",
    "Swipe that app away in the App Switcher.": "اسحب ذلك التطبيق بعيدًا في مبدّل التطبيقات.",
    "Set it back to 10.7.0.1, the default: the tunnel's other end, which Loopback hands back to this iPhone. The tunnel's own end is the address the VPN app shows as this iPhone's.":
        "أعده إلى 10.7.0.1، وهو الافتراضي: الطرف الآخر من النفق الذي يعيده Loopback إلى iPhone هذا. أما طرف النفق الخاص فهو العنوان الذي يعرضه تطبيق VPN على أنه عنوان iPhone هذا.",
    "If you reach GitHub through a VPN or proxy app, turn off Loopback and turn that one on: iOS runs only one VPN at a time.":
        "إذا كنت تصل إلى GitHub عبر تطبيق VPN أو بروكسي، فأوقف Loopback وشغّل ذلك التطبيق: لا يشغّل iOS إلا VPN واحدًا في كل مرة.",
    "Turn Loopback back on, then tap Install.": "شغّل Loopback من جديد، ثم اضغط على “تثبيت”.",
    "Madeira renews its own signing from now on, when it's open and Loopback is connected. SideInstaller gave it a sign-in for that: a token for Apple's developer service, not your password. Madeira can forget it under Settings › Signing.":
        "يجدّد Madeira توقيعه بنفسه من الآن فصاعدًا، عندما يكون مفتوحًا وLoopback متصلًا. أعطاه SideInstaller لذلك بيانات تسجيل دخول: رمزًا مميزًا لخدمة المطورين لدى Apple، وليس كلمة السر. يمكنك جعل Madeira ينساها من Settings › Signing.",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't. Close that app: swipe it away in the App Switcher. Then try again.":
        "‏WireGuard قيد التشغيل، لكن تطبيقًا آخر يستجيب له (SideStore أو siboot)، لذلك لا يستطيع SideInstaller ذلك. أغلق ذلك التطبيق: اسحبه بعيدًا في مبدّل التطبيقات. ثم أعد المحاولة.",
    "Tap Share Loopback.conf, pick WireGuard, and allow the VPN configuration.":
        "اضغط على “مشاركة Loopback.conf” واختر WireGuard واسمح بإعداد VPN.",
    "Turn on Loopback in WireGuard, then come back here.":
        "شغّل Loopback في WireGuard، ثم ارجع إلى هنا.",
    "Share Loopback.conf": "مشاركة Loopback.conf",
    "Still have LocalDevVPN? Connecting it works too.":
        "ما زال لديك LocalDevVPN؟ يمكنك توصيله أيضًا.",
    "iOS hands SideInstaller its own crashes the next time it opens. Crash logs from SideStore, LiveContainer and Madeira are read from this iPhone.":
        "يسلّم iOS إلى SideInstaller سجلات أعطاله عند فتحه في المرة التالية. وتُقرأ سجلات أعطال SideStore وLiveContainer وMadeira من iPhone هذا.",
    "LocalDevVPN didn't open, so it isn't installed. It's gone from the App Store: use Loopback in WireGuard instead.":
        "لم يُفتح LocalDevVPN، أي أنه غير مثبّت. لم يعد موجودًا في App Store: استخدم Loopback في WireGuard بدلًا منه.",
    "Off": "إيقاف",
    "On": "تشغيل",
    "On · %@": "قيد التشغيل · %@",
    "Needs Loopback on their iPhone": "يحتاج إلى Loopback على جهاز iPhone الآخر",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback. In SideStore's settings, turn on EMProxy (WireGuard) Server: SideStore works through it.":
        "احصل على WireGuard من App Store وأضف Loopback من sideinstaller.net/loopback. في إعدادات SideStore، شغّل EMProxy (WireGuard) Server: يعمل SideStore من خلاله.",

    // MARK: - Customize: tweaks and entitlements
    "Customize %@": "تخصيص %@",
    "Change its name, icon or identifier, inject tweaks or add entitlements before it's signed.":
        "غيّر اسمه أو أيقونته أو معرّفه، أو أدخل تعديلات، أو أضف صلاحيات قبل توقيعه.",
    "Installs and refreshes are signed with your changes. Open it and tap Reset to go back to the build as published.":
        "تُوقَّع عمليات التثبيت والتجديد بتغييراتك. افتحه واضغط على “إعادة تعيين” للعودة إلى النسخة كما نُشرت.",
    "%@ has no room left for another library to load.": "لم يبقَ في %@ مكان لتحميل مكتبة أخرى.",
    "%@ has no tweak library in it.": "لا توجد في %@ مكتبة تعديل.",
    "%@ isn't a .deb, .dylib or .framework.": "‏%@ ليس ملف ‎.deb أو ‎.dylib أو ‎.framework.",
    "%@ isn't a list of entitlements.": "‏%@ ليس قائمة صلاحيات.",
    "%@ isn't built for this iPhone (arm64).": "‏%@ ليس مبنيًا لـ iPhone هذا (arm64).",
    "%d items": "العناصر: %d",
    "1 item": "عنصر واحد",
    "%d keys": "المفاتيح: %d",
    "1 key": "مفتاح واحد",
    "A .deb, .dylib or .framework. Its libraries are copied into the app, which loads them when it opens. Tweaks that hook with Substrate get ElleKit added, which can hook only a few functions on an iPhone that isn't jailbroken.":
        "ملف ‎.deb أو ‎.dylib أو ‎.framework. تُنسخ مكتباته إلى التطبيق الذي يحمّلها عند فتحه. التعديلات التي تعمل عبر Substrate يُضاف إليها ElleKit، الذي لا يستطيع اعتراض سوى القليل من الدوال على iPhone غير مكسور الحماية.",
    "Add a tweak": "إضافة تعديل",
    "Brings %d more libraries": "المكتبات الإضافية التي يجلبها: %d",
    "Brings 1 more library": "يجلب مكتبة واحدة إضافية",
    "Changed": "تم التغيير",
    "Choose an entitlements file": "اختيار ملف صلاحيات",
    "Choose another file": "اختيار ملف آخر",
    "Couldn't unpack %@: %@": "تعذّر فك ضغط %@: %@",
    "From a file": "من ملف",
    "Hooks with Substrate, so ElleKit is added": "يعمل عبر Substrate، لذلك يُضاف ElleKit",
    "In this file": "في هذا الملف",
    "Inject into extensions too": "إدخالها في الامتدادات أيضًا",
    "Its entitlements are signed in on top of the ones your provisioning profile gives, replacing any with the same name. The App ID and team always come from the profile. One the profile doesn't allow stops the app installing, and a free Apple ID allows few.":
        "تُضاف صلاحياته عند التوقيع إلى ما يمنحه ملف التزويد، وتحل محل أي صلاحية بالاسم نفسه. يأتي App ID والفريق دائمًا من ملف التزويد. الصلاحية التي لا يسمح بها ملف التزويد تمنع تثبيت التطبيق، وApple ID المجاني لا يسمح إلا بالقليل.",
    "Loads %@": "يحمّل %@",
    "Needs %@, which no tweak here adds, so the app may not open.":
        "يحتاج إلى %@، ولا يضيفه أي تعديل هنا، لذلك قد لا يفتح التطبيق.",
    "Reading…": "جارٍ القراءة…",
    "SideInstaller's copy of ElleKit is missing, so a tweak that needs Substrate can't be added.":
        "نسخة ElleKit الخاصة بـ SideInstaller مفقودة، لذلك لا يمكن إضافة تعديل يحتاج إلى Substrate.",
    "Signed with the Apple ID as you customized it, without a pairing file.":
        "يُوقَّع بـ Apple ID كما خصّصته، بدون ملف إقران.",
    "Tweaks": "التعديلات",
    "Widgets, share sheets and the app's other extensions load the tweaks as well.":
        "تحمّل الأدوات وصفحات المشاركة وبقية امتدادات التطبيق هذه التعديلات أيضًا.",

    // MARK: - Customize (custom .ipa)

    "%d of %d": "‏%d من %d",
    "%d system libraries aren't shown.": "مكتبات النظام غير المعروضة: %d.",
    "A new identifier installs a separate copy of the app, with its own data, and takes one of your Apple ID's App IDs.":
        "المعرّف الجديد يثبّت نسخة منفصلة من التطبيق ببياناتها الخاصة، ويأخذ أحد معرّفات App ID لدى Apple ID الخاص بك.",
    "A new name is written over the app's translated names as well, which the Home Screen shows first.":
        "يُكتب الاسم الجديد أيضًا فوق أسماء التطبيق المترجمة التي تعرضها الشاشة الرئيسية أولًا.",
    "Alternate icons": "أيقونات بديلة",
    "App features": "ميزات التطبيق",
    "Appearance": "المظهر",
    "Change icon": "تغيير الأيقونة",
    "Choose from Files": "اختيار من الملفات",
    "Choose from Photos": "اختيار من الصور",
    "Couldn't change %@ before signing: %@": "تعذّر تغيير %@ قبل التوقيع: %@",
    "Couldn't save the changes": "تعذّر حفظ التغييرات",
    "Couldn't unpack %@ to change it: %@": "تعذّر فك ضغط %@ لتغييره: %@",
    "Customization": "التخصيص",
    "Customize": "تخصيص",
    "Dark": "داكن",
    "Default": "افتراضي",
    "Default (%@)": "افتراضي (%@)",
    "Document browser": "متصفح المستندات",
    "Existing dylibs": "ملفات dylib الموجودة",
    "Experiments": "تجارب",
    "Frameworks": "الأطر",
    "Frameworks & PlugIns": "الأطر والمكوّنات الإضافية",
    "Game Mode": "نمط الألعاب",
    "General": "عام",
    "Hidden": "مخفي",
    "Identifier": "المعرّف",
    "Install as it is": "التثبيت كما هو",
    "Lasts 7 days": "يعمل 7 أيام",
    "Lasts a year": "يعمل سنة",
    "Light": "فاتح",
    "Links meant for the app stop opening it.": "الروابط المخصصة للتطبيق لن تفتحه بعد ذلك.",
    "Liquid Glass": "Liquid Glass",
    "Minimum iOS": "الحد الأدنى من iOS",
    "Modify": "تعديل",
    "No Apple ID": "بلا Apple ID",
    "Off keeps the look from before iOS 26. On makes the app report the iOS 26 SDK, so iOS draws it with Liquid Glass; not every app copes.":
        "“إيقاف” يُبقي المظهر الذي كان قبل iOS 26. و“تشغيل” يجعل التطبيق يعلن أنه مبني بحزمة iOS 26 فيرسمه iOS بمظهر Liquid Glass؛ ولا تتحمّل كل التطبيقات ذلك.",
    "PlugIns": "المكوّنات الإضافية",
    "ProMotion (120 Hz)": "‏ProMotion ‏(120 هرتز)",
    "Properties": "الخصائص",
    "Removal": "إزالة",
    "Remove URL schemes": "إزالة مخططات URL",
    "Rename translations too": "تغيير الأسماء المترجمة أيضًا",
    "Reset": "إعادة تعيين",
    "Show its files in Files": "إظهار ملفاته في تطبيق الملفات",
    "SideInstaller can't read this IPA's app, so there's nothing to change. It can still try to install it as it is.":
        "لا يستطيع SideInstaller قراءة التطبيق في ملف IPA هذا، لذلك لا يوجد ما يمكن تغييره. يمكن مع ذلك محاولة تثبيته كما هو.",
    "Signing": "التوقيع",
    "Signing adds your team ID to the end, as with every app SideInstaller installs.":
        "يضيف التوقيع معرّف فريقك في النهاية، كما في كل تطبيق يثبّته SideInstaller.",
    "Signing adds your team ID, so it installs as %@.":
        "يضيف التوقيع معرّف فريقك، لذلك يُثبَّت باسم %@.",
    "The app has no Info.plist to change.": "ليس في التطبيق ملف Info.plist لتغييره.",
    "The app loads nothing of its own.": "لا يحمّل التطبيق مكتبات خاصة به.",
    "This app has no frameworks or extensions.": "ليس في هذا التطبيق أطر أو امتدادات.",
    "Turn one off and the app stops loading it: that's how to take out a tweak injected into it. Turning off one the app needs keeps it from opening.":
        "أوقف مكتبة وسيتوقف التطبيق عن تحميلها: هكذا يُزال تعديل أُدخل فيه. إيقاف مكتبة يحتاج إليها التطبيق يمنعه من الفتح.",
    "Turn one off to leave it out of the app. Widgets, share sheets and other extensions can go without harm; an app won't open without a framework it needs.":
        "أوقف أيًا منها لاستبعاده من التطبيق. يمكن الاستغناء عن الأدوات وصفحات المشاركة وغيرها من الامتدادات دون ضرر؛ لكن التطبيق لن يفتح بدون إطار يحتاج إليه.",
    "Unknown": "غير معروف",
    "Use the app's own icon": "استخدام أيقونة التطبيق",
    "Use the app's own: %@": "استخدام ما في التطبيق: %@",
    "iPad full screen": "ملء شاشة iPad",

    // MARK: - Signing with an imported certificate

    "Development": "تطوير",
    "Ad Hoc": "Ad Hoc",
    "Enterprise": "مؤسسة",
    "This provisioning profile wasn't made for this certificate. Use the profile that lists it.":
        "ملف التزويد هذا لم يُنشأ لهذه الشهادة. استخدم ملف التزويد الذي يتضمنها.",
    "This is an App Store profile: iOS takes apps signed with it only from the App Store or TestFlight. Use a development, ad hoc or enterprise profile.":
        "هذا ملف تزويد لـ App Store: لا يقبل iOS التطبيقات الموقّعة به إلا من App Store أو TestFlight. استخدم ملف تزويد من نوع التطوير أو Ad Hoc أو المؤسسة.",
    "This provisioning profile isn't for iOS.": "ملف التزويد هذا ليس لنظام iOS.",
    "This provisioning profile has expired.": "انتهت صلاحية ملف التزويد هذا.",
    "This certificate has expired.": "انتهت صلاحية هذه الشهادة.",
    "SideInstaller can't tell who issued this certificate, so iOS wouldn't trust apps signed with it. Export the .p12 again with its issuer included.":
        "لا يستطيع SideInstaller معرفة من أصدر هذه الشهادة، لذلك لن يثق iOS بالتطبيقات الموقّعة بها. صدّر ملف ‎.p12 من جديد مع تضمين جهة الإصدار.",
    "That password doesn't open the .p12 file.": "لا تفتح كلمة السر تلك ملف ‎.p12.",
    "Couldn't read the files: %@": "تعذّرت قراءة الملفات: %@",
    "Couldn't save the certificate: %@": "تعذّر حفظ الشهادة: %@",
    "The certificate “%@” can't be read anymore. Import it again under Settings › Signing.":
        "لم تعد قراءة الشهادة “%@” ممكنة. استوردها من جديد في الإعدادات › التوقيع.",
    "Import Certificate": "استيراد شهادة",
    "Remove this certificate?": "هل تريد إزالة هذه الشهادة؟",
    "“%@” and its provisioning profile will be deleted from this iPhone. Apps already signed with it keep working until it runs out.":
        "سيُحذف “%@” وملف التزويد الخاص به من iPhone هذا. تستمر التطبيقات الموقّعة به في العمل حتى تنتهي صلاحيته.",
    "Apple ID": "Apple ID",
    "This iPhone isn't in its provisioning profile.": "‏iPhone هذا ليس ضمن ملف التزويد الخاص بها.",
    "Until %@": "حتى %@",
    "Certificate": "الشهادة",
    "Provisioning profile": "ملف التزويد",
    "Choose Files": "اختيار الملفات",
    "The .p12's password, if it has one. It's kept in this iPhone's keychain.":
        "كلمة سر ملف ‎.p12 إن وُجدت. تُحفظ في سلسلة المفاتيح على iPhone هذا.",
    "Use your certificate": "استخدام شهادتك",
    "The saved password no longer opens your certificate. Import it again under Settings › Signing.":
        "لم تعد كلمة السر المحفوظة تفتح شهادتك. استوردها من جديد في الإعدادات › التوقيع.",
    "Your provisioning profile “%@” doesn't list this iPhone (%@). Add the iPhone to it in your developer account, then download the profile again and import it under Settings › Signing.":
        "لا يشمل ملف التزويد “%@” الخاص بك iPhone هذا (%@). أضف iPhone إليه في حساب المطور، ثم نزّل ملف التزويد من جديد واستورده في الإعدادات › التوقيع.",
    "“%@” has run out. Import a new certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "انتهت صلاحية “%@”. استورد شهادة وملف تزويد جديدين في الإعدادات › التوقيع، أو اختر Apple ID الخاص بك هناك.",
    "SideStore can't be signed with your certificate: its profile has no SideStore app group, and SideStore won't start without one. Pick your Apple ID under Settings › Signing, then install SideStore again.":
        "لا يمكن توقيع SideStore بشهادتك: ليست في ملف التزويد الخاص بها مجموعة تطبيقات SideStore، ولن يبدأ SideStore بدونها. اختر Apple ID الخاص بك في الإعدادات › التوقيع، ثم ثبّت SideStore من جديد.",
    "Couldn't import the certificate from that link: %@": "تعذّر استيراد الشهادة من ذلك الرابط: %@",
    "Its signing lasts until %@, when your certificate or profile runs out.":
        "يستمر توقيعه حتى %@، عندما تنتهي شهادتك أو ملف التزويد.",
    "Tap “%@” under “Enterprise App”, then tap Trust.":
        "اضغط على “%@” ضمن “تطبيق المؤسسة”، ثم اضغط على “ثقة”.",
    "Next: set up %@": "التالي: إعداد %@",
    "Signs with your certificate “%@”": "يوقّع بشهادتك “%@”",
    "A link sent SideInstaller a certificate and its provisioning profile. Only import them if you asked for them: Install and refreshes will sign with them in place of your Apple ID. You can switch back under Settings › Signing.":
        "أرسل رابطٌ إلى SideInstaller شهادة وملف التزويد الخاص بها. لا تستوردهما إلا إذا طلبتهما: سيوقّع التثبيت والتجديد بهما بدلًا من Apple ID الخاص بك. يمكنك التراجع من الإعدادات › التوقيع.",
    "Refreshed.": "تم التجديد.",
    "Signed with your certificate, it installs as %@.": "عند توقيعه بشهادتك، يُثبَّت باسم %@.",
    "A new identifier installs a separate copy of the app, with its own data.":
        "المعرّف الجديد يثبّت نسخة منفصلة من التطبيق ببياناتها الخاصة.",
    "That link was meant to carry a certificate and its provisioning profile, but what it holds can't be read.":
        "كان يُفترض أن يحمل ذلك الرابط شهادة وملف التزويد الخاص بها، لكن لا يمكن قراءة ما فيه.",
    "Couldn't get your certificate from sideinstaller.net: %@":
        "تعذّر الحصول على شهادتك من sideinstaller.net: ‏%@",
    "Couldn't reach sideinstaller.net: %@": "تعذّر الوصول إلى sideinstaller.net: ‏%@",
    "Downloading your certificate from sideinstaller.net…":
        "جارٍ تنزيل شهادتك من sideinstaller.net…",
    "Getting your certificate": "جارٍ الحصول على شهادتك",
    "Pick the .p12 and the .mobileprovision, together or one at a time, or the .zip they came in.":
        "اختر ملفي ‎.p12 و‎.mobileprovision، معًا أو كلًا على حدة، أو ملف ‎.zip الذي وصلا فيه.",
    "That .zip doesn't hold a .p12 and a .mobileprovision.":
        "لا يحتوي ملف ‎.zip ذاك على ملفي ‎.p12 و‎.mobileprovision.",
    "That link was meant to bring your certificate from sideinstaller.net, but its order number can't be read.":
        "كان يُفترض أن يجلب ذلك الرابط شهادتك من sideinstaller.net، لكن لا يمكن قراءة رقم الطلب.",
    "There's no order at that link. Open it again from the email Stripe sent you.":
        "لا يوجد طلب على ذلك الرابط. افتحه مرة أخرى من الرسالة التي أرسلها إليك Stripe.",
    "This order couldn't be finished. You'll get the certificate or a full refund: ask on the Discord with the email you paid with.":
        "تعذّر إكمال هذا الطلب. ستحصل على الشهادة أو على كامل المبلغ: اسأل على Discord مع ذكر البريد الإلكتروني الذي دفعت به.",
    "This order has no certificate to download yet.": "ليست لهذا الطلب شهادة لتنزيلها بعد.",
    "This order hasn't been paid for, so it has no certificate.":
        "لم يُدفع ثمن هذا الطلب، لذلك ليست له شهادة.",
    "This order was refunded, so it has no certificate.": "رُدّ ثمن هذا الطلب، لذلك ليست له شهادة.",
    "This order's payment is disputed, so its certificate can't be downloaded.":
        "هناك نزاع على دفعة هذا الطلب، لذلك لا يمكن تنزيل شهادته.",
    "Use your sideinstaller.net certificate?": "هل تريد استخدام شهادتك من sideinstaller.net؟",
    "Your certificate from sideinstaller.net is ready. Once it's imported, Install and refreshes sign with it in place of your Apple ID. You can switch back under Settings › Signing.":
        "شهادتك من sideinstaller.net جاهزة. بعد استيرادها، يوقّع التثبيت والتجديد بها بدلًا من Apple ID الخاص بك. يمكنك التراجع من الإعدادات › التوقيع.",
    "Your certificate is still being made. Open the link again in a minute.":
        "ما زالت شهادتك قيد الإنشاء. افتح الرابط مرة أخرى بعد دقيقة.",
    "sideinstaller.net couldn't hand over the certificate just now. Try again in a few minutes.":
        "تعذّر على sideinstaller.net تسليم الشهادة الآن. أعد المحاولة بعد بضع دقائق.",

    // MARK: - Re-signing SideInstaller itself
    "Copy SideInstaller": "نسخ SideInstaller",
    "Couldn't remove the old copy: %@. Delete it from the Home Screen instead.":
        "تعذّرت إزالة النسخة القديمة: %@. احذفها من الشاشة الرئيسية بدلًا من ذلك.",
    "Couldn't take in the certificate the old SideInstaller handed over: %@. Import it under Settings › Signing.":
        "تعذّر استلام الشهادة التي سلّمها SideInstaller القديم: %@. استوردها في الإعدادات › التوقيع.",
    "First trust it: open Settings › General › VPN & Device Management, tap “%@” under “Enterprise App”, then tap Trust.":
        "ثق به أولًا: افتح الإعدادات › عام › VPN وإدارة الجهاز، واضغط على “%@” ضمن “تطبيق المؤسسة”، ثم اضغط على “ثقة”.",
    "Hand over your certificate": "تسليم شهادتك",
    "Install the new SideInstaller": "تثبيت SideInstaller الجديد",
    "It already has your certificate and pairing file, and offers to remove this copy, which stops opening in a few days.":
        "لديه شهادتك وملف الإقران بالفعل، ويعرض عليك إزالة هذه النسخة التي ستتوقف عن الفتح خلال بضعة أيام.",
    "It's signed with a free Apple ID's 7-day certificate. Re-sign it with “%@” and it lasts until %@. It installs as a new copy, with your certificate and pairing file.":
        "إنه موقّع بشهادة Apple ID مجاني مدتها 7 أيام. وقّعه من جديد بالشهادة “%@” ليعمل حتى %@. يُثبَّت كنسخة جديدة، مع شهادتك وملف الإقران.",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy, on a free Apple ID's 7 days, can go: removing it deletes its data too.":
        "إنه موقّع بالشهادة “%@” حتى %@، ولديه شهادتك وملف الإقران. يمكن الاستغناء عن النسخة القديمة ذات أيام Apple ID المجاني السبعة: إزالتها تحذف بياناتها أيضًا.",
    "Keep it for now": "الاحتفاظ بها الآن",
    "Next: switch to the new SideInstaller": "التالي: انتقل إلى SideInstaller الجديد",
    "Open the new SideInstaller. Both copies are on your Home Screen now: the new one is on its last page, or in the App Library.":
        "افتح SideInstaller الجديد. النسختان على الشاشة الرئيسية الآن: الجديدة في صفحتها الأخيرة، أو في مكتبة التطبيقات.",
    "Re-sign SideInstaller": "توقيع SideInstaller من جديد",
    "Re-sign again": "التوقيع مرة أخرى",
    "Re-signing SideInstaller": "جارٍ توقيع SideInstaller من جديد",
    "Remove the old copy": "إزالة النسخة القديمة",
    "SideInstaller needs a pairing file to remove the old copy. Import one, or delete the old copy from the Home Screen.":
        "يحتاج SideInstaller إلى ملف إقران لإزالة النسخة القديمة. استورد واحدًا، أو احذف النسخة القديمة من الشاشة الرئيسية.",
    "SideInstaller stops opening in %d days": "يتوقف SideInstaller عن الفتح خلال %d أيام",
    "SideInstaller stops opening tomorrow": "يتوقف SideInstaller عن الفتح غدًا",
    "Switch to the new SideInstaller": "الانتقال إلى SideInstaller الجديد",
    "The SideInstaller signed with “%@” is installed beside this one. Open it: it's on your Home Screen's last page, or in the App Library, and offers to remove this copy.":
        "تم تثبيت SideInstaller الموقّع بالشهادة “%@” بجانب هذا. افتحه: ستجده في آخر صفحة من الشاشة الرئيسية أو في مكتبة التطبيقات، وسيعرض عليك إزالة هذه النسخة.",
    "This is your new SideInstaller": "هذا هو SideInstaller الجديد",
    "Sign it with your certificate": "التوقيع بشهادتك",
    "Unpack the new version": "فك ضغط الإصدار الجديد",
    "It already has your certificate and pairing file, and offers to remove this copy.":
        "لديه شهادتك وملف الإقران بالفعل، ويعرض عليك إزالة هذه النسخة.",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy can go: removing it deletes its data too.":
        "إنه موقّع بالشهادة “%@” حتى %@، ولديه شهادتك وملف الإقران. يمكن الاستغناء عن النسخة القديمة: إزالتها تحذف بياناتها أيضًا.",
    // Certificates › Import Certificate (a .p12 from another device)
    "Exported this Apple ID's certificate on another iPhone or iPad? Import the .p12 file and SideInstaller signs with it here too, so on a free Apple ID neither device has to revoke the other's.":
        "هل صدّرت شهادة Apple ID هذا على iPhone أو iPad آخر؟ استورد ملف ‎.p12 ليوقّع SideInstaller بها هنا أيضًا، فلا يحتاج أي من الجهازين إلى إبطال شهادة الآخر مع Apple ID مجاني.",
    "The password chosen when the certificate was exported. Leave it empty if there was none.":
        "كلمة السر التي اختيرت عند تصدير الشهادة. اتركها فارغة إن لم تكن هناك كلمة سر.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed.":
        "تلك الشهادة ليست من شهادات Apple ID هذا: إما أنها أُبطلت أو أنها تخص Apple ID آخر. لم يتغيّر شيء.",
    "That file couldn't be opened: the password is wrong, or it isn't a .p12 certificate. Nothing was changed.":
        "تعذّر فتح ذلك الملف: كلمة السر خاطئة، أو أنه ليس شهادة ‎.p12. لم يتغيّر شيء.",
    "Choose File": "اختيار ملف",
    "Check for loopback even without a VPN": "التحقق من loopback حتى بدون VPN",
    "Traffic goes through your local network. Enable this only on a network you control. Networks with the same interface and subnet share this setting.":
        "تمر البيانات عبر شبكتك المحلية. فعّل هذا فقط على شبكة تديرها بنفسك. الشبكات التي لها الواجهة نفسها والشبكة الفرعية نفسها تشترك في هذا الإعداد.",
    "Pause to switch VPNs": "التوقف مؤقتًا لتبديل VPN",
    "Switch to your VPN": "انتقل إلى VPN الخاص بك",
    "SideInstaller has what it needs from this iPhone for now. Next it signs in to Apple, downloads the app and has Apple sign it.":
        "لدى SideInstaller الآن ما يحتاج إليه من iPhone هذا. بعد ذلك يسجّل الدخول إلى Apple وينزّل التطبيق ويحصل على توقيع Apple له.",
    "Turn on the VPN you reach Apple with. iOS turns Loopback off by itself.":
        "شغّل VPN الذي تصل به إلى Apple. يوقف iOS ‏Loopback من تلقاء نفسه.",
    "Come back here and tap Continue.": "ارجع إلى هنا واضغط على “متابعة”.",
    "Come back here and tap Continue. SideInstaller asks for Loopback again when it's time to install.":
        "ارجع إلى هنا واضغط على “متابعة”. يطلب SideInstaller تشغيل Loopback مجددًا عندما يحين وقت التثبيت.",
    "Turn on your own VPN, then open SideInstaller and tap Continue.":
        "شغّل VPN الخاص بك، ثم افتح SideInstaller واضغط على “متابعة”.",

    // MARK: - Settings › Anisette Server › Client config

    "That isn't an anisette client config. SideStore, siboot and SideInstaller export one as a .json file.":
        "هذا ليس إعداد عميل anisette. يصدّره SideStore وsiboot وSideInstaller كملف ‎.json.",
    "no anisette servers configured": "لم يتم إعداد أي خادم anisette",
    "The anisette server didn't say: %@": "لم يذكر خادم anisette ما يلي: %@",
    "Client": "العميل",
    "Client info": "معلومات العميل",
    "User agent": "User agent",
    "Device ID": "معرّف الجهاز",
    "Made by SideInstaller": "من إنشاء SideInstaller",
    "Local user ID": "معرّف المستخدم المحلي",
    "Serial number": "الرقم التسلسلي",
    "Not sent": "لا يُرسل",
    "The server's": "من الخادم",
    "Routing info": "معلومات التوجيه",
    "Locale and Xcode": "اللغة والمنطقة وXcode",
    "Locale": "اللغة والمنطقة",
    "Time zone": "المنطقة الزمنية",
    "Xcode version": "إصدار Xcode",
    "Client config": "إعداد العميل",
    "Reset the client config?": "هل تريد إعادة تعيين إعداد العميل؟",
    "SideInstaller goes back to its own values.": "يعود SideInstaller إلى قيمه الخاصة.",
    "Use the server's": "استخدام قيم الخادم",
    "What SideInstaller tells Apple about the device it signs in from. An empty field is SideInstaller's own value; with others, Apple may refuse the sign-in. The file is the one SideStore and siboot use.":
        "ما يخبر SideInstaller به Apple عن الجهاز الذي يسجّل الدخول منه. الحقل الفارغ يعني قيمة SideInstaller الخاصة؛ ومع قيم أخرى قد ترفض Apple تسجيل الدخول. الملف هو نفسه الذي يستخدمه SideStore وsiboot.",
    "Apple refuses “<macOS;…>”. Write “<Mac OS X;…>”.":
        "ترفض Apple “<macOS;…>”. اكتب “<Mac OS X;…>”.",
    "Discard changes": "تجاهل التغييرات",
    "The client config can't be changed while an app is being installed or refreshed.":
        "لا يمكن تغيير إعداد العميل أثناء تثبيت تطبيق أو تجديده.",
    "%@ can't be that: only plain letters, digits and signs, on one line.":
        "لا يمكن أن تكون قيمة %@ هكذا: حروف لاتينية وأرقام ورموز عادية فقط، في سطر واحد.",
    "Saved. Apple takes this for another device, so SideInstaller signs in again and may ask you for a code.":
        "تم الحفظ. تعتبر Apple هذا جهازًا آخر، لذلك يسجّل SideInstaller الدخول من جديد وقد يطلب منك رمزًا.",
    "Saved.": "تم الحفظ.",
    "That's what %@ says. Save to use it.": "هذا ما يقوله %@. احفظ لاستخدامه.",
    "Read %@. Save to use it.": "تمت قراءة %@. احفظ لاستخدامه.",

    // MARK: - Developer portal

    "Deleting %d of %d": "جارٍ حذف %d من %d",
    "Apple kept %d of %d: %@": "احتفظت Apple بـ %d من %d: %@",
    "Saved. %@ gets its app groups once it's signed and installed again.":
        "تم الحفظ. يحصل %@ على مجموعات التطبيقات الخاصة به بعد توقيعه وتثبيته من جديد.",
    "Apple sent no provisioning profile.": "لم ترسل Apple ملف تزويد.",
    "Developer portal": "بوابة المطورين",
    "Load": "تحميل",
    "Refused": "مرفوض",
    "App IDs": "معرّفات App ID",
    "Provisioning profiles": "ملفات التزويد",
    "App groups": "مجموعات التطبيقات",
    "Devices": "الأجهزة",
    "Search by name or identifier": "البحث بالاسم أو المعرّف",
    "Apple refused this list: %@": "رفضت Apple هذه القائمة: %@",
    "Delete all": "حذف الكل",
    "Each app signed for your team has one, by its bundle ID.":
        "لكل تطبيق موقّع لفريقك واحد منها، بحسب معرّف الحزمة.",
    "A free Apple ID gets 10 in 7 days, and each expires after 7 days.":
        "يحصل Apple ID المجاني على 10 خلال 7 أيام، وينتهي كل منها بعد 7 أيام.",
    "%d left now.": "المتبقي الآن: %d.",
    "What lets an app run on your team's devices. SideInstaller gets the one an app needs as it installs or refreshes it.":
        "ما يسمح للتطبيق بالعمل على أجهزة فريقك. يحصل SideInstaller على الملف الذي يحتاج إليه التطبيق عند تثبيته أو تجديده.",
    "Apps in the same group share files. Which ones an app may use is set on its App ID.":
        "تتشارك التطبيقات في المجموعة نفسها الملفات. وتُحدَّد المجموعات التي يمكن للتطبيق استخدامها في App ID الخاص به.",
    "Apps signed for your team run on these.": "تعمل التطبيقات الموقّعة لفريقك على هذه الأجهزة.",
    "Register an App ID": "تسجيل App ID",
    "Add an app group": "إضافة مجموعة تطبيقات",
    "Register a device": "تسجيل جهاز",
    "Nothing here yet.": "لا يوجد شيء هنا بعد.",
    "Save the file": "حفظ الملف",
    "Copy the identifier": "نسخ المعرّف",
    "Disabled": "معطّل",
    "Copy the UDID": "نسخ UDID",
    "Options": "الخيارات",
    "Delete this App ID?": "هل تريد حذف App ID هذا؟",
    "Delete this profile?": "هل تريد حذف ملف التزويد هذا؟",
    "Delete all %d profiles?": "هل تريد حذف كل ملفات التزويد (%d)؟",
    "Delete this app group?": "هل تريد حذف مجموعة التطبيقات هذه؟",
    "Remove this device?": "هل تريد إزالة هذا الجهاز؟",
    "Its provisioning profiles go with it.": "تُحذف معه ملفات التزويد الخاصة به.",
    "It doesn't give back one of your 10: “%@” stays taken until %@, and an app that uses it can't be refreshed until then.":
        "لا يعيد ذلك أحد معرّفاتك العشرة: يبقى “%@” محجوزًا حتى %@، ولا يمكن تجديد تطبيق يستخدمه حتى ذلك الحين.",
    "“%@” goes from Apple's portal. Installed apps keep opening until they expire.":
        "يُحذف “%@” من بوابة Apple. تستمر التطبيقات المثبّتة في العمل حتى تنتهي صلاحيتها.",
    "Those made by hand too. Installed apps keep opening until they expire, and Apple makes a new profile at the next install or refresh.":
        "بما فيها المنشأة يدويًا. تستمر التطبيقات المثبّتة في العمل حتى تنتهي صلاحيتها، وتنشئ Apple ملف تزويد جديدًا عند التثبيت أو التجديد التالي.",
    "Apps that share files through “%@” can't once they're signed again.":
        "التطبيقات التي تتشارك الملفات عبر “%@” لن تتمكن من ذلك بعد توقيعها من جديد.",
    "Profiles made for “%@” stop counting for it. Apple may keep it in the list as disabled, and on a paid team it still takes its place this membership year.":
        "ملفات التزويد المنشأة لـ “%@” لن تشمله بعد الآن. قد تُبقيه Apple في القائمة معطّلًا، ومع فريق مدفوع يظل يشغل مكانه حتى نهاية سنة العضوية هذه.",
    "Kind": "النوع",
    "iPhone, iPad or Apple Watch": "‏iPhone أو iPad أو Apple Watch",
    "The bundle ID the app is signed with.": "معرّف الحزمة الذي وُقّع به التطبيق.",
    "The identifier apps use for the group. It starts with “group.”.":
        "المعرّف الذي تستخدمه التطبيقات للمجموعة. يبدأ بـ “group.”.",
    "The device's UDID, as a computer shows it in Finder or iTunes.":
        "‏UDID الخاص بالجهاز كما يعرضه الكمبيوتر في Finder أو iTunes.",
    "A bundle ID looks like com.example.app: letters, digits, dots and hyphens.":
        "يبدو معرّف الحزمة هكذا: com.example.app، أي حروف وأرقام ونقاط وشرطات.",
    "An app group's identifier starts with “group.”, like group.com.example.app.":
        "يبدأ معرّف مجموعة التطبيقات بـ “group.”، مثل group.com.example.app.",
    "That isn't a UDID: 40 letters and digits, or 8, a hyphen and 16.":
        "هذا ليس UDID: إما 40 حرفًا ورقمًا، أو 8 ثم شرطة ثم 16.",
    "Bundle ID": "معرّف الحزمة",
    "Expires": "ينتهي",
    "Save profile": "حفظ ملف التزويد",
    "None on.": "لا شيء مفعّل.",
    "Add capabilities": "إضافة إمكانات",
    "It has app groups on. Apple tells which only in its profile.":
        "مجموعات التطبيقات مفعّلة لديه. لا تخبر Apple أيها إلا في ملف التزويد الخاص به.",
    "Read its app groups": "قراءة مجموعات التطبيقات",
    "Your team's app groups aren't loaded.": "لم تُحمَّل مجموعات التطبيقات الخاصة بفريقك.",
    "Your team has no app groups yet. Add one under App groups.":
        "ليست لدى فريقك مجموعات تطبيقات بعد. أضف واحدة ضمن “مجموعات التطبيقات”.",
    "Saving puts these in place of the ones it has.":
        "عند الحفظ تحل هذه محل المجموعات الموجودة لديه.",

    // MARK: - Client config and the daily refresh

    "You set the client config by hand, and Apple may not take it. Reset it in Settings › Anisette Server › Client config.":
        "لقد ضبطت إعداد العميل يدويًا، وقد لا تقبله Apple. أعد تعيينه في الإعدادات › خادم Anisette › إعداد العميل.",
    "Refresh every day": "التجديد كل يوم",
    "In the Shortcuts app, make a new shortcut.": "في تطبيق الاختصارات، أنشئ اختصارًا جديدًا.",
    "Add “Set VPN”, and have it connect to Loopback.": "أضف “تعيين VPN” واجعله يتصل بـ Loopback.",
    "Add SideInstaller's “Refresh All Apps”, then “Show Notification” with its result.":
        "أضف “Refresh All Apps” من SideInstaller، ثم “إظهار إشعار” بنتيجته.",
    "Under Automation, add “Time of Day”: Daily and Run Immediately. Then pick the shortcut.":
        "ضمن الأتمتة، أضف “وقت من اليوم”: يوميًا وتشغيل فورًا. ثم اختر الاختصار.",
    "Open Shortcuts": "فتح الاختصارات",

    // MARK: - JIT in LiveContainer, and from Shortcuts

    "LiveContainer doesn't have %@ any more, or hides or locks it. Load the apps again.":
        "لم يعد %@ لدى LiveContainer، أو أنه مخفي أو مقفل فيه. حمّل التطبيقات من جديد.",
    "%@ isn't on this iPhone, or isn't signed so that a debugger can attach to it.":
        "‏%@ ليس على iPhone هذا، أو أنه ليس موقّعًا بحيث يمكن للمصحّح الارتباط به.",
    "%@ quit before JIT was on.": "أُغلق %@ قبل تشغيل JIT.",
    "JIT is on for %@ already. Quit it, then try again.":
        "‏JIT قيد التشغيل لـ %@ بالفعل. أغلقه ثم أعد المحاولة.",
    "JIT is being turned on for another app. Try again when it's done.":
        "يجري تشغيل JIT لتطبيق آخر. أعد المحاولة عندما ينتهي.",
    "In LiveContainer": "في LiveContainer",
    "LiveContainer's apps couldn't be read: %@": "تعذّرت قراءة تطبيقات LiveContainer: %@",
    "No apps to list. Hidden and locked apps, and those LiveContainer shares with its copies, aren't shown.":
        "لا توجد تطبيقات لعرضها. لا تظهر هنا التطبيقات المخفية والمقفلة، ولا التي يشاركها LiveContainer مع نسخه.",
    "Each opens straight in LiveContainer, with JIT on.":
        "يُفتح كل منها مباشرةً في LiveContainer مع تشغيل JIT.",

    // MARK: - My apps and Settings

    "Refresh them every day with Shortcuts": "جدّدها كل يوم باستخدام الاختصارات",
    "Set by hand": "معيّن يدويًا",

    // MARK: - Sources: beta builds and screenshots

    "This is a build from before a release, so it may be unstable. It's installed over the copy on this iPhone, which keeps its data.":
        "هذه نسخة سبقت الإصدار النهائي، لذلك قد تكون غير مستقرة. تُثبَّت فوق النسخة الموجودة على iPhone هذا، التي تحتفظ ببياناتها.",
    "Beta builds": "نسخ تجريبية",
    "Builds from before a release. They may be unstable.":
        "نسخ سبقت الإصدار النهائي. قد تكون غير مستقرة.",
    "Screenshots": "لقطات الشاشة",

    // MARK: - App IDs: taking over a free one, and one for each extension

    "Use one that's free": "استخدام واحد متاح",
    "Or use one that's free": "أو استخدم واحدًا متاحًا",
    "These App IDs belong to apps that are gone. The app you pick one for is installed under its bundle ID, and its updates and refreshes keep it.":
        "معرّفات App ID هذه تخص تطبيقات لم تعد موجودة. التطبيق الذي تختار له أحدها يُثبَّت بمعرّف الحزمة الخاص به، ويبقى كذلك عند تحديثه وتجديده.",
    "Its extensions get an App ID each, so signing registers %d. Each counts for 7 days.":
        "يحصل كل امتداد على App ID خاص به، لذلك يسجّل التوقيع %d. ويُحسب كل منها لمدة 7 أيام.",
    "An App ID for each extension": "معرّف App ID لكل امتداد",
    "An App ID for its extension takes one more of yours. Only for an app that's refused without it.":
        "تخصيص App ID لامتداده يأخذ واحدًا إضافيًا من معرّفاتك. فقط لتطبيق يُرفض بدونه.",
    "An App ID for each extension takes %d more of yours. Only for an app that's refused without them.":
        "تخصيص App ID لكل امتداد يأخذ %d إضافية من معرّفاتك. فقط لتطبيق يُرفض بدونها.",
    "Used by %@": "يستخدمه %@",
    "Free: no app uses it": "متاح: لا يستخدمه أي تطبيق",
    "Used by": "يستخدمه",
    "No app on this iPhone": "لا يوجد تطبيق على iPhone هذا",
    "%@ has an extension signed with the app's own profile, and it was refused that way.":
        "في %@ امتداد موقّع بملف التزويد الخاص بالتطبيق نفسه، وقد رُفض بهذا الشكل.",
    "%@ has %d extensions signed with the app's own profile, and it was refused that way.":
        "في %@ امتدادات (%d) موقّعة بملف التزويد الخاص بالتطبيق نفسه، وقد رُفض بهذا الشكل.",
    "Its extensions were refused": "رُفضت امتداداته",
    "With an App ID of its own it may work: that takes one more of your App IDs. Or leave it out under Customize.":
        "قد يعمل مع App ID خاص به: يأخذ ذلك واحدًا إضافيًا من معرّفاتك. أو استبعده ضمن “تخصيص”.",
    "With an App ID each they may work: that takes %d more of your App IDs. Or leave extensions out under Customize.":
        "قد تعمل مع App ID لكل منها: يأخذ ذلك %d إضافية من معرّفاتك. أو استبعد امتدادات ضمن “تخصيص”.",
    "Give each an App ID": "منح كل منها App ID",

    // MARK: - Deleting an app, signing it again and updating all

    "An install is already running. Wait for it to finish, then update.":
        "هناك تثبيت قيد التنفيذ بالفعل. انتظر حتى ينتهي، ثم حدّث.",
    "An install is already running. Wait for it to finish, then delete the app.":
        "هناك تثبيت قيد التنفيذ بالفعل. انتظر حتى ينتهي، ثم احذف التطبيق.",
    "Nothing was updated.": "لم يُحدَّث أي شيء.",
    "Downloading %@": "جارٍ تنزيل %@",
    "Updating %@": "جارٍ تحديث %@",
    "Updated %d of %d apps.": "تم تحديث %d من %d من التطبيقات.",
    "Updated %@.": "تم تحديث %@.",
    "The app and its data are deleted from this iPhone.": "سيُحذف التطبيق وبياناته من iPhone هذا.",
    "Your apps are being refreshed. Wait for that to finish, then try again.":
        "يجري تجديد تطبيقاتك. انتظر حتى ينتهي ذلك، ثم أعد المحاولة.",
    "What the source has for %@ isn't an IPA.": "ما لدى المصدر لـ %@ ليس ملف IPA.",
    "The source has another app there now (%@).": "لدى المصدر الآن تطبيق آخر هناك (%@).",
    "SideInstaller doesn't have its IPA any more.": "لم يعد لدى SideInstaller ملف IPA الخاص به.",
    "Update %@?": "هل تريد تحديث %@؟",
    "Update %d apps?": "هل تريد تحديث التطبيقات (%d)؟",
    "Update all": "تحديث الكل",
    "They're downloaded from their sources, signed and installed over the copies on this iPhone, which keep their data.":
        "تُنزَّل من مصادرها وتُوقَّع وتُثبَّت فوق النسخ الموجودة على iPhone هذا، التي تحتفظ ببياناتها.",

    // MARK: - Apple Watch

    "Tap Trust on your Apple Watch": "اضغط على “ثقة” على Apple Watch",
    "Installing on your Apple Watch": "جارٍ التثبيت على Apple Watch",
    "Not on the Watch yet": "ليس على Watch بعد",
    "Your Apple Watch asks whether to trust SideInstaller, this one time. Keep it unlocked and close to your iPhone.":
        "تسألك Apple Watch هذه المرة فقط إن كنت تثق بـ SideInstaller. أبقِها مفتوحة القفل وقريبة من iPhone.",
    "Skip the Apple Watch app": "تخطي تطبيق Apple Watch",
    "Install on Apple Watch": "التثبيت على Apple Watch",
    "Its Apple Watch app goes to the Watch paired with this iPhone, and needs App IDs of its own.":
        "يُثبَّت تطبيق Apple Watch الخاص به على Watch المقترنة بـ iPhone هذا، ويحتاج إلى معرّفات App ID خاصة به.",
    "Install its Apple Watch app": "تثبيت تطبيق Apple Watch الخاص به",
    "Its Apple Watch app was left out: no paired Apple Watch was found.":
        "استُبعد تطبيق Apple Watch الخاص به: لم يُعثر على Apple Watch مقترنة.",
    "Its Apple Watch app doesn't run on this Watch.":
        "لا يعمل تطبيق Apple Watch الخاص به على Watch هذه.",
    "Its Apple Watch app wasn't installed. Unlock the Watch, keep it close and refresh the app to try again.":
        "لم يُثبَّت تطبيق Apple Watch الخاص به. افتح قفل Watch وأبقِها قريبة وجدّد التطبيق لإعادة المحاولة.",
    "Its Apple Watch app wasn't refreshed: %@": "لم يُجدَّد تطبيق Apple Watch الخاص به: %@",

    // MARK: - Apple TV

    "That Apple TV isn't paired any more.": "لم يعد Apple TV ذاك مقترنًا.",
    "Join Wi-Fi first: the Apple TV has to be on the same network as this iPhone.":
        "اتصل بشبكة Wi-Fi أولًا: يجب أن يكون Apple TV على نفس شبكة iPhone هذا.",
    "Connecting to %@": "جارٍ الاتصال بـ %@",
    "%@ no longer accepts SideInstaller's pairing. Pair it again.":
        "لم يعد %@ يقبل اقتران SideInstaller. أقرنه من جديد.",
    "%@ doesn't answer. Turn it on, on the same Wi-Fi as this iPhone, then try again.":
        "لا يستجيب %@. شغّله على نفس شبكة Wi-Fi التي عليها iPhone هذا، ثم أعد المحاولة.",
    "Looking for an Apple TV": "جارٍ البحث عن Apple TV",
    "SideInstaller found no Apple TV that's ready to pair. On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices and stay on that page, then try again. If it's open already, check that Local Network is on for SideInstaller in this iPhone's Settings.":
        "لم يعثر SideInstaller على Apple TV جاهز للإقران. على Apple TV، افتح الإعدادات › أجهزة التحكم عن بُعد والأجهزة › تطبيق Remote والأجهزة، وابقَ في تلك الصفحة ثم أعد المحاولة. إذا كانت مفتوحة بالفعل، فتأكد من تشغيل الشبكة المحلية لـ SideInstaller في إعدادات iPhone هذا.",
    "Paired with %@, but it doesn't answer yet. Try to install an app in a moment.":
        "تم الإقران مع %@، لكنه لا يستجيب بعد. جرّب تثبيت تطبيق بعد قليل.",
    "The Apple TV wants a pause after so many tries. Pair again in %d seconds.":
        "يطلب Apple TV التوقف قليلًا بعد هذه المحاولات الكثيرة. أعد الإقران بعد %d ثانية.",
    "The Apple TV didn't finish pairing. Open its Remote App and Devices page again, then try again.":
        "لم يكمل Apple TV الإقران. افتح صفحة “تطبيق Remote والأجهزة” فيه مرة أخرى، ثم أعد المحاولة.",
    "That wasn't the code. Open the Remote App and Devices page on the Apple TV again, then try again.":
        "لم يكن هذا هو الرمز. افتح صفحة “تطبيق Remote والأجهزة” على Apple TV مرة أخرى، ثم أعد المحاولة.",
    "Paired with %@.": "تم الإقران مع %@.",
    "Turn on Developer Mode there too: Settings › Privacy & Security › Developer Mode.":
        "شغّل نمط المطور هناك أيضًا: الإعدادات › الخصوصية والأمن › نمط المطور.",
    "Signing %@": "جارٍ توقيع %@",
    "This Apple TV already has three apps signed with a free Apple ID, the most tvOS allows, counting expired ones. Delete one of them, then try again.":
        "على Apple TV هذا ثلاثة تطبيقات موقّعة بـ Apple ID مجاني، وهو أقصى ما يسمح به tvOS، بما فيها المنتهية. احذف واحدًا منها، ثم أعد المحاولة.",
    "%@ isn't an Apple TV app.": "‏%@ ليس تطبيقًا لـ Apple TV.",
    "SideInstaller can't read that IPA any more. Import it again.":
        "لم يعد بإمكان SideInstaller قراءة ملف IPA ذاك. استورده من جديد.",
    "%@ needs tvOS %@ or later, and this Apple TV runs tvOS %@.":
        "يحتاج %@ إلى tvOS %@ أو أحدث، بينما يعمل Apple TV هذا بنظام tvOS %@.",
    "Signing in to Apple": "جارٍ تسجيل الدخول إلى Apple",
    "%@ is on %@.": "‏%@ موجود على %@.",
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Import it and install it again.":
        "يجب توقيع %@ من جديد هذه المرة، وليس لدى SideInstaller ملف IPA الذي ثُبّت منه. استورده وثبّت التطبيق مرة أخرى.",
    "SideInstaller hasn't installed an app on an Apple TV yet, so there's nothing to refresh.":
        "لم يثبّت SideInstaller أي تطبيق على Apple TV بعد، لذلك لا يوجد ما يمكن تجديده.",
    "Deleting %@": "جارٍ حذف %@",
    "Forget %@?": "هل تريد نسيان %@؟",
    "Forget": "نسيان",
    "To install apps there again, pair it again.": "لتثبيت التطبيقات هناك مجددًا، أقرنه من جديد.",
    "SideInstaller can't refresh its apps any more: each stops opening once its days run out.":
        "لن يستطيع SideInstaller تجديد تطبيقاته بعد الآن: يتوقف كل منها عن الفتح عندما تنتهي أيامه.",
    "Stopping after this step": "سيتوقف بعد هذه الخطوة",
    "That wasn't the code. Type the new one the Apple TV shows.":
        "لم يكن هذا هو الرمز. اكتب الرمز الجديد الذي يعرضه Apple TV.",
    "Type the code the Apple TV shows.": "اكتب الرمز الذي يعرضه Apple TV.",
    "Code": "الرمز",
    "Pair": "إقران",
    "Which Apple TV?": "أي Apple TV؟",
    "Pair another Apple TV": "إقران Apple TV آخر",
    "Pair your Apple TV": "أقرن Apple TV الخاص بك",
    "Connect the Apple TV and this iPhone to the same network.":
        "صِل Apple TV وiPhone هذا بالشبكة نفسها.",
    "On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices, and stay on that page.":
        "على Apple TV، افتح الإعدادات › أجهزة التحكم عن بُعد والأجهزة › تطبيق Remote والأجهزة، وابقَ في تلك الصفحة.",
    "Tap Pair here, then type the code the Apple TV shows.":
        "اضغط على “إقران” هنا، ثم اكتب الرمز الذي يعرضه Apple TV.",
    "Apps made for Apple TV are signed with your Apple ID, as on this iPhone, and last 7 days on a free one.":
        "تُوقَّع التطبيقات المصممة لـ Apple TV بـ Apple ID الخاص بك، كما على iPhone هذا، وتعمل 7 أيام مع Apple ID مجاني.",
    "SideInstaller hasn't put an app there yet.": "لم يضع SideInstaller أي تطبيق هناك بعد.",
    "Install an app": "تثبيت تطبيق",
    "Install on %@": "التثبيت على %@",
    "Only apps made for Apple TV (tvOS) run there. They use your Apple ID's App IDs, too.":
        "لا تعمل هناك إلا التطبيقات المصممة لـ Apple TV ‏(tvOS). وهي تستخدم أيضًا معرّفات App ID الخاصة بـ Apple ID لديك.",
    "Installed on": "مثبّت على",
    "Sign again": "التوقيع من جديد",
    "Delete app": "حذف التطبيق",
    "Delete %@?": "هل تريد حذف %@؟",
    "The app and its data are deleted from the Apple TV.": "سيُحذف التطبيق وبياناته من Apple TV.",
    "On Apple TV": "على Apple TV",
    "Minimum tvOS": "الحد الأدنى من tvOS",
    "SideInstaller is busy with your Apple TV. Wait for it to finish, then try again.":
        "‏SideInstaller مشغول بـ Apple TV الخاص بك. انتظر حتى ينتهي، ثم أعد المحاولة.",
    "Apple wouldn't register the Apple TV (%@).": "لم تسجّل Apple جهاز Apple TV ‏(%@).",
    "%@ is an Apple TV app. Install it from Tools › Apple TV.":
        "‏%@ تطبيق لـ Apple TV. ثبّته من الأدوات › Apple TV.",

    // MARK: - LiveContainer: its copies, and installing into it

    "It takes no App ID there, and isn't one of a free Apple ID's 3 apps.":
        "لا يأخذ هناك أي App ID، ولا يُحسب ضمن التطبيقات الثلاثة لـ Apple ID المجاني.",
    "Install as": "التثبيت باسم",
    "LiveContainer2 and 3 open the apps you convert to shared apps in LiveContainer, so two of those can be open at once. Install LiveContainer itself first. Each copy counts as one of the three apps a free Apple ID allows.":
        "يفتح LiveContainer2 و3 التطبيقات التي تحوّلها إلى تطبيقات مشتركة في LiveContainer، فيمكن فتح اثنين منها في الوقت نفسه. ثبّت LiveContainer نفسه أولًا. وتُحسب كل نسخة ضمن التطبيقات الثلاثة التي يسمح بها Apple ID المجاني.",
    "Install LiveContainer with this Apple ID first: its copies share its apps.":
        "ثبّت LiveContainer بـ Apple ID هذا أولًا: تتشارك نسخه تطبيقاته.",
    "SideInstaller makes copies of LiveContainer with an Apple ID only. Pick yours under Settings › Signing.":
        "لا ينشئ SideInstaller نسخ LiveContainer إلا بـ Apple ID. اختر حسابك في الإعدادات › التوقيع.",
    "Opening LiveContainer": "جارٍ فتح LiveContainer",
    "LiveContainer has %@ and installs it now.": "لدى LiveContainer الآن %@ وهو يثبّته.",
    "Waiting for LiveContainer to ask for %@": "في انتظار أن يطلب LiveContainer ‏%@",
    "LiveContainer is getting %@": "يستلم LiveContainer ‏%@",
    "LiveContainer stopped reading the app. Try again.":
        "توقف LiveContainer عن قراءة التطبيق. أعد المحاولة.",
    "LiveContainer didn't ask for the app. Open it, close what runs in it, then try again.":
        "لم يطلب LiveContainer التطبيق. افتحه، وأغلق ما يعمل فيه، ثم أعد المحاولة.",

    // MARK: - Links that add a source

    "Add this source?": "هل تريد إضافة هذا المصدر؟",
    "Its apps, their updates and its news show under Sources. Only add a source you trust: anyone can publish one.":
        "تظهر تطبيقاته وتحديثاتها وأخباره ضمن المصادر. لا تضف إلا مصدرًا تثق به: يمكن لأي شخص نشر مصدر.",
    "That link has no source in it. It needs ?url= followed by the https:// address of the source.":
        "لا يتضمن ذلك الرابط أي مصدر. يحتاج إلى ‎?url=‎ متبوعًا بعنوان https://‎ الخاص بالمصدر.",
    "That link names no app. It needs ?app= followed by the app's bundle ID.":
        "لا يحدد ذلك الرابط أي تطبيق. يحتاج إلى ‎?app=‎ متبوعًا بمعرّف حزمة التطبيق.",

    // MARK: - Sources: news, and their links in and out

    "There's no source link in it.": "لا يوجد رابط مصدر فيه.",
    "Added %d sources.": "المصادر المضافة: %d.",
    "Added 1 source.": "أُضيف مصدر واحد.",
    "You already had %d of them.": "كان لديك منها بالفعل: %d.",
    "You already had 1 of them.": "كان لديك واحد منها بالفعل.",
    "%d more": "‏%d أخرى",
    "Not added: %@": "لم تُضف: %@",
    "News": "الأخبار",
    "Show all %d": "إظهار الكل (%d)",
    "Copy the links": "نسخ الروابط",
    "Save as a file": "حفظ كملف",
    "Import sources": "استيراد مصادر",
    "Copy a link that adds it": "نسخ رابط يضيفه",
    "Read this source": "قراءة هذا المصدر",
    "Show its news": "إظهار أخباره",
    "Paste the links of sources, one under the other, or choose a file with them.":
        "ألصق روابط المصادر، كل رابط في سطر، أو اختر ملفًا يحتوي عليها.",
    "Choose a file": "اختيار ملف",
    "Show %@": "إظهار %@",
    "Read more": "قراءة المزيد",

    // MARK: - JIT: own scripts and Home Screen icons

    "%@ stopped: %@": "توقف %@: ‏%@",
    "In Settings, tap Profile Downloaded, then Install. After that, the icon for %@ is on the Home Screen.":
        "في الإعدادات، اضغط على “تم تنزيل ملف التعريف”، ثم “تثبيت”. بعد ذلك تجد أيقونة %@ على الشاشة الرئيسية.",
    "Safari didn't take the profile. Try again, and tap Allow when Safari asks.":
        "لم يأخذ Safari ملف التعريف. أعد المحاولة، واضغط على “سماح” عندما يسألك Safari.",
    "LiveContainer's script": "سكربت LiveContainer",
    "%@ isn't a script SideInstaller can keep: a .js file up to 512 KB.":
        "‏%@ ليس سكربتًا يمكن لـ SideInstaller الاحتفاظ به: يجب أن يكون ملف ‎.js لا يتجاوز 512 كيلوبايت.",
    "%@ isn't a script that can run: %@": "‏%@ ليس سكربتًا يمكن تشغيله: %@",
    "Add to the Home Screen": "إضافة إلى الشاشة الرئيسية",
    "Open Safari": "فتح Safari",
    "An icon that opens %@ with JIT, through SideInstaller. Safari asks about a profile: tap Allow, then Done. Then, in Settings, tap Profile Downloaded and Install.":
        "أيقونة تفتح %@ مع JIT من خلال SideInstaller. يسألك Safari عن ملف تعريف: اضغط على “سماح” ثم “تم”. ثم في الإعدادات، اضغط على “تم تنزيل ملف التعريف” و“تثبيت”.",
    "Remove %@?": "هل تريد إزالة %@؟",
    "Apps that use it go back to Auto.": "التطبيقات التي تستخدمه تعود إلى “تلقائي”.",
    "Home Screen icon": "أيقونة على الشاشة الرئيسية",
    "Your own scripts": "السكربتات الخاصة بك",
    "JIT scripts made for StikDebug (.js). Pick one in the menu under an app's name.":
        "سكربتات JIT مصممة لـ StikDebug ‏(‎.js). اختر واحدًا من القائمة الموجودة تحت اسم التطبيق.",
    "Import a script": "استيراد سكربت",
    "With JIT on, as soon as this iPhone's debugger is ready.":
        "مع تشغيل JIT، بمجرد أن يصبح المصحّح على iPhone هذا جاهزًا.",

    // MARK: - Mobile Data Mode with Clash Mi

    "No Wi-Fi around? With the free app Clash Mi in place of WireGuard it works on mobile data too: SideInstaller's Settings show how, under Backup connection.":
        "لا توجد شبكة Wi-Fi قريبة؟ باستخدام تطبيق Clash Mi المجاني بدلًا من WireGuard يعمل ذلك على البيانات الخلوية أيضًا: توضح إعدادات SideInstaller الطريقة ضمن الاتصال الاحتياطي.",
    "Use mobile data": "استخدام البيانات الخلوية",
    "On mobile data": "على البيانات الخلوية",
    "On mobile data, SideInstaller connects with Mobile Data Mode, which needs a VPN that keeps going in Airplane Mode. WireGuard pauses then; the free app Clash Mi doesn't.":
        "على البيانات الخلوية يتصل SideInstaller بنمط البيانات الخلوية، الذي يحتاج إلى VPN يستمر في العمل في نمط الطيران. يتوقف WireGuard عندها؛ أما تطبيق Clash Mi المجاني فلا يتوقف.",
    "Get Clash Mi from the App Store.": "احصل على Clash Mi من App Store.",
    "Tap Add to Clash Mi, then Add there.": "اضغط على “إضافة إلى Clash Mi”، ثم “إضافة” هناك.",
    "In Clash Mi, pick the profile SideInstaller and connect. Then come back here.":
        "في Clash Mi، اختر ملف التعريف SideInstaller واتصل. ثم ارجع إلى هنا.",
    "Add to Clash Mi": "إضافة إلى Clash Mi",
    "Waiting for Clash Mi to add the profile…": "في انتظار أن يضيف Clash Mi ملف التعريف…",
    "It works on Wi-Fi too. Unlike WireGuard's, this VPN carries all of this iPhone's traffic, which goes on as it is.":
        "يعمل على Wi-Fi أيضًا. بخلاف VPN الخاص بـ WireGuard، تمر عبر هذا كل بيانات iPhone هذا، وتتابع طريقها كما هي.",
    "Clash Mi has the profile. Pick SideInstaller in it and connect.":
        "لدى Clash Mi ملف التعريف. اختر SideInstaller فيه واتصل.",
    "Clash Mi isn't installed on this iPhone.": "‏Clash Mi غير مثبّت على iPhone هذا.",
    "Clash Mi didn't add the profile. Tap Add to Clash Mi, then Add there.":
        "لم يضف Clash Mi ملف التعريف. اضغط على “إضافة إلى Clash Mi”، ثم “إضافة” هناك.",

    // MARK: - Proxy

    "Proxy": "البروكسي",
    "The proxy can't be reached. Check its address and port.":
        "لا يمكن الوصول إلى البروكسي. تحقق من عنوانه ومنفذه.",
    "That isn't a proxy of this kind.": "هذا ليس بروكسي من هذا النوع.",
    "The proxy refused the user name or password.": "رفض البروكسي اسم المستخدم أو كلمة السر.",
    "The proxy answers, but the internet can't be reached through it.":
        "يستجيب البروكسي، لكن لا يمكن الوصول إلى الإنترنت من خلاله.",
    "The proxy didn't answer in time.": "لم يستجب البروكسي في الوقت المناسب.",
    "The proxy is connected.": "البروكسي متصل.",
    "The proxy is connected, but %@ doesn't answer through it.":
        "البروكسي متصل، لكن %@ لا يستجيب من خلاله.",
    "Use the proxy": "استخدام البروكسي",
    "For a network that blocks Apple or GitHub. Signing in, the sources and downloads go through it; installing on this iPhone doesn't.":
        "لشبكة تحجب Apple أو GitHub. يمر عبره تسجيل الدخول والمصادر والتنزيلات؛ أما التثبيت على iPhone هذا فلا.",
    "Address and port": "العنوان والمنفذ",
    "User name, if it has one": "اسم المستخدم، إن وُجد",
    "Password (unchanged)": "كلمة السر (دون تغيير)",
    "Password, if it has one": "كلمة السر، إن وُجدت",
    "Connect": "اتصال",
    "Connecting…": "جارٍ الاتصال…",
    "Type its address and port, such as proxy.example.com:8080.":
        "اكتب عنوانه ومنفذه، مثل proxy.example.com:8080.",
    "Remove the proxy": "إزالة البروكسي",

    // MARK: - About

    "Where taking over App IDs, Apple TV, the Apple Watch and more come from. By barismd, MIT.":
        "من هنا جاءت إعادة استخدام App ID وApple TV وApple Watch وغيرها. من barismd، برخصة MIT.",
    "How an app gets to the Apple Watch through the iPhone. By AdminZachary, MIT.":
        "كيف يصل التطبيق إلى Apple Watch عبر iPhone. من AdminZachary، برخصة MIT.",

    // MARK: - Certificates iOS refuses, and SideInstaller updating itself

    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. Under Tools › Certificates, revoke the one SideInstaller signs with, then try again: it gets a new one.":
        "يقول iOS إن الشهادة التي وُقّع بها هذا التطبيق لم تعد صالحة: فقد أُبطلت أو انتهت صلاحيتها. ضمن الأدوات › الشهادات، أبطل الشهادة التي يوقّع بها SideInstaller ثم أعد المحاولة: سيحصل على شهادة جديدة.",
    "iOS says your certificate “%@” is no longer valid: it was revoked or has run out. Import another one under Settings › Signing, or pick your Apple ID there.":
        "يقول iOS إن شهادتك “%@” لم تعد صالحة: فقد أُبطلت أو انتهت صلاحيتها. استورد شهادة أخرى في الإعدادات › التوقيع، أو اختر Apple ID الخاص بك هناك.",
    "This app's provisioning profile is banned (0xe8008024), so the device won't install it. Signing it again probably won't help: sign in with another Apple ID.":
        "ملف التزويد الخاص بهذا التطبيق محظور ‏(0xe8008024)، لذا لن يثبّته الجهاز. لن تفيد إعادة توقيعه على الأرجح: سجّل الدخول بـ Apple ID آخر.",
    "Your provisioning profile “%@” is banned (0xe8008024), so iOS won't install apps signed with it. Import another certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "ملف التزويد “%@” الخاص بك محظور ‏(0xe8008024)، لذا لن يثبّت iOS التطبيقات الموقّعة به. استورد شهادة وملف تزويد آخرين في الإعدادات › التوقيع، أو اختر Apple ID الخاص بك هناك.",
    "iOS refused your certificate":
        "رفض iOS شهادتك",
    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. If this iPhone's date is wrong, set it right and tap Install again. Otherwise revoke the certificate: SideInstaller gets a new one and the install continues. It can't be undone.":
        "يقول iOS إن الشهادة التي وُقّع بها هذا التطبيق لم تعد صالحة: فقد أُبطلت أو انتهت صلاحيتها. إذا كان تاريخ هذا الـ iPhone غير صحيح، فاضبطه واضغط على “تثبيت” مرة أخرى. وإلا فأبطل الشهادة: يحصل SideInstaller على شهادة جديدة ويتابع التثبيت. لا يمكن التراجع عن ذلك.",
    "SideInstaller closes when the new version is in place. That's iOS replacing it, not a crash: open it again from the Home Screen.":
        "يُغلق SideInstaller عندما يصبح الإصدار الجديد في مكانه. هذا iOS يستبدله وليس عطلًا: افتحه مجددًا من الشاشة الرئيسية.",
    "Open it again in a moment.":
        "افتحه مجددًا بعد لحظات.",
    "This is the new SideInstaller, version %@. iOS closed the old one to put it in place.":
        "هذا هو SideInstaller الجديد، الإصدار %@. أغلق iOS القديم ليضعه في مكانه.",
]

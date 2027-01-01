import Foundation

/// Russian translations (same rules as `spanishStrings`).

let russianStrings: [String: String] = [

    // MARK: - Shared

    "Cancel": "Отменить",
    "Copy": "Скопировать",
    "Copy logs": "Скопировать журнал",
    "Email": "Эл. почта",
    "Password": "Пароль",
    "Install": "Установить",
    "Installing": "Установка",
    "Cancelling": "Отмена",
    "Installed": "Установлено",
    "Something went wrong": "Что-то пошло не так",
    "an app by Frizzle": "приложение от Frizzle",
    "device": "устройство",

    // MARK: - Welcome

    "I have accepted the": "Я принимаю",
    "Start": "Начать",

    // Pre-iOS 27: the pairing file has to be imported

    "You'll need a pairing file": "Понадобится файл сопряжения",
    "This iPhone runs iOS %@. Only iOS %@ can pair with itself, so you'll have to make a pairing file on a computer — with jitterbugpair or pymobiledevice3 — and import it in the app. SideInstaller walks you through it.":
        "На этом iPhone установлена iOS %@. Выполнить сопряжение с собой может только iOS %@, поэтому файл сопряжения нужно создать на компьютере с помощью jitterbugpair или pymobiledevice3 и импортировать в приложение. SideInstaller подскажет, как это сделать.",

    // iOS 27 runs on this iPhone: recommended at setup

    "Update to iOS %@": "Обновитесь до iOS %@",
    "This iPhone can run iOS %@, where SideInstaller works without a computer: the iPhone pairs with itself, so there's no pairing file to make. Update in Settings › General › Software Update.":
        "На этот iPhone можно установить iOS %@, с которой SideInstaller работает без компьютера: iPhone выполняет сопряжение с самим собой, и файл сопряжения не нужен. Обновитесь: «Настройки» › «Основные» › «Обновление ПО».",
    "OK": "OK",

    // MARK: - Account setup & Settings › Account

    "Sign in with your Apple ID": "Войдите с вашим Apple ID",
    "Don't worry, these are stored locally": "Не беспокойтесь, данные хранятся только на iPhone",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in.":
        "Хранится в связке ключей этого iPhone и отправляется только в Apple при входе.",
    "Continue": "Продолжить",
    "Set this up later": "Настроить позже",
    "Add Apple ID": "Добавить Apple ID",
    "Edit Apple ID": "Изменить Apple ID",
    "Save": "Сохранить",
    "Enter the password again to save this Apple ID.":
        "Введите пароль ещё раз, чтобы сохранить этот Apple ID.",
    "Account": "Аккаунт",
    "In use": "Используется",
    "The Apple ID can't be changed while an app is being installed or refreshed.":
        "Нельзя сменить Apple ID, пока приложение устанавливается или продлевается.",
    "Edit": "Изменить",
    "Remove": "Удалить",
    "No Apple ID saved yet. Add one and SideInstaller will use it for every sign-in.":
        "Apple ID ещё не сохранён. Добавьте его, и SideInstaller будет использовать его для каждого входа.",
    "Remove this Apple ID?": "Удалить этот Apple ID?",
    "“%@” and its saved password will be deleted from this iPhone. Nothing changes on your Apple account.":
        "«%@» и сохранённый пароль будут удалены с этого iPhone. В вашем Аккаунте Apple ничего не изменится.",
    "This iPhone's keychain refused to store the password (error %d), so it's kept only until SideInstaller quits.":
        "Связка ключей этого iPhone отказалась сохранить пароль (ошибка %d), поэтому он хранится только до закрытия SideInstaller.",
    "No Apple ID saved. Add one in Settings › Account.":
        "Apple ID не сохранён. Добавьте его в «Настройки» › «Аккаунт».",

    "Add your Apple ID": "Добавьте свой Apple ID",
    "Open Settings with the gear at the top right.":
        "Откройте настройки: шестерёнка справа вверху.",
    "Under Account, tap “Add Apple ID” and enter your email and password.":
        "В разделе «Аккаунт» нажмите «Добавить Apple ID» и введите эл. почту и пароль.",

    // MARK: - Tabs, Tools menu & two-factor prompt

    "Tools": "Инструменты",

    // MARK: - Tabs & two-factor prompt

    "Pairing": "Сопряжение",
    "Certificates": "Сертификаты",
    "Two-Factor Code": "Код двухфакторной проверки",
    "6-digit code": "6-значный код",
    "Enter the code Apple just sent to your trusted device.":
        "Введите код, который Apple только что отправила на ваше доверенное устройство.",
    "Enter the code Apple texted to %@.": "Введите код, который Apple прислала в сообщении на %@.",
    "Enter the code Apple texted to your phone.":
        "Введите код, который Apple прислала в сообщении на ваш телефон.",
    "Apple is calling %@. Enter the code you hear.":
        "Apple звонит на %@. Введите код, который услышите.",
    "Apple is calling your phone. Enter the code you hear.":
        "Apple звонит на ваш телефон. Введите код, который услышите.",
    "Choose how Apple should send your verification code.":
        "Выберите, как Apple должна отправить вам код подтверждения.",
    "Choose How to Get a Code": "Выберите, как получить код",
    "Verify": "Подтвердить",
    "Didn't get it?": "Не пришёл?",
    "Send a new code to my devices": "Отправить новый код на мои устройства",
    "Text me a new code": "Прислать новый код в сообщении",
    "Call me again": "Позвонить мне снова",
    "Send a code to my Apple devices": "Отправить код на мои устройства Apple",
    "Text %@": "Сообщение на %@",
    "Call %@": "Звонок на %@",
    "Checking the code…": "Проверка кода…",
    "Requesting a new code…": "Запрос нового кода…",
    "Sending a code to your devices…": "Отправка кода на ваши устройства…",
    "Texting a code to %@…": "Отправка кода на %@…",
    "Calling %@…": "Звонок на %@…",

    // MARK: - Install tab

    "Update available": "Доступно обновление",
    "SideInstaller %@ is available — you're on %@.": "Доступна версия SideInstaller %@, у вас %@.",
    "Get the latest version": "Загрузить новую версию",

    // Release notes (About, the update banner's "What's new")

    "Release notes": "Список изменений",
    "What changed in each version, from GitHub.": "Что изменилось в каждой версии, с GitHub.",
    "New": "Новое",
    "No notes for this version.": "Для этой версии нет описания.",
    "View on GitHub": "Посмотреть на GitHub",
    "Open on GitHub": "Открыть на GitHub",
    "Couldn't load the release notes. Check your connection and try again.":
        "Не удалось загрузить список изменений. Проверьте подключение и повторите попытку.",
    "GitHub is limiting requests from this network. Try again in a few minutes.":
        "GitHub ограничивает запросы из этой сети. Повторите попытку через несколько минут.",

    "From the website": "С сайта",
    "Sign it with your Apple ID": "Подписать с вашим Apple ID",
    "Install it in LiveContainer": "Установить в LiveContainer",
    "LiveContainer isn't installed on this iPhone.": "LiveContainer не установлен на этом iPhone.",
    "Release": "Канал",
    "Reinstall": "Переустановить",
    "Install %@": "Установить %@",
    "Custom .ipa": "Свой .ipa",
    "Import .ipa": "Импортировать .ipa",
    "Importing…": "Импорт…",
    "Replace": "Заменить",
    "or": "или",
    "Paste a download link": "Вставить ссылку на загрузку",
    "SideInstaller recognizes this as %@ and sets it up just like its own download.":
        "SideInstaller узнаёт здесь %@ и настраивает так же, как собственную загрузку.",
    "Downloading… %d%%": "Загрузка… %d%%",
    "Downloading… %@": "Загрузка… %@",
    "iOS %@ required": "Нужна iOS %@",
    "This iPhone runs iOS %@, which SideInstaller can't install on. Update to iOS %@ or later in Settings › General › Software Update.":
        "На этом iPhone установлена iOS %@, а на неё SideInstaller устанавливать не может. Обновитесь до iOS %@ или новее: «Настройки» › «Основные» › «Обновление ПО».",
    "Pairing code": "Код сопряжения",
    "Type this into the prompt in Settings.": "Введите это в окне в Настройках.",
    "Install stopped": "Установка остановлена",
    "Close": "Закрыть",
    "Yes": "Да",
    "No": "Нет",
    "Closing this popup will end the process. Are you sure?":
        "Если закрыть это окно, процесс прервётся. Продолжить?",
    "Cancel the install?": "Отменить установку?",
    "Success: last steps": "Готово: последние шаги",
    "Action needed": "Требуется действие",
    "Step %@ of %@": "Шаг %@ из %@",
    "Show all steps": "Показать все шаги",
    "Show fewer steps": "Показать меньше шагов",

    // MARK: - LocalDevVPN

    "LocalDevVPN isn't connected. Connect it, then try again.":
        "LocalDevVPN не подключён. Подключите его и повторите попытку.",

    // MARK: - Install steps

    "Check the connection": "Проверить соединение",
    "Get pairing file": "Получить файл сопряжения",
    "Open the device link": "Открыть соединение с устройством",
    "Sign in to Apple ID": "Войти в Apple ID",
    "Download %@": "Загрузить %@",
    "Use your imported IPA": "Использовать импортированный IPA",
    "Use a custom .ipa instead": "Использовать свой .ipa",
    "Pick an .ipa to install.": "Выберите .ipa для установки.",
    "Signed with the Apple ID and installed as it is, without a pairing file.":
        "Подписывается этим Apple ID и устанавливается как есть, без файла сопряжения.",
    "Open %@.": "Откройте %@.",
    "Sign the app": "Подписать приложение",
    "Finish setup": "Завершить настройку",

    // MARK: - Pairing tab

    "Pairing file ready": "Файл сопряжения готов",
    "No pairing file": "Нет файла сопряжения",
    "Pairing file": "Файл сопряжения",
    "Pairing…": "Сопряжение…",
    "Regenerate": "Создать заново",
    "Generate pairing file": "Создать файл сопряжения",
    "Export pairing file": "Экспортировать файл сопряжения",
    "Pair in Settings": "Сопряжение в Настройках",
    "Install into an app": "Установить в приложение",
    "Scanning": "Поиск",
    "Rescan apps": "Искать приложения снова",
    "Scan installed apps": "Найти установленные приложения",
    "%d supported app installed": "Поддерживаемых приложений установлено: %d",
    "%d supported apps installed": "Поддерживаемых приложений установлено: %d",
    "No supported apps found": "Поддерживаемые приложения не найдены",
    "Install an app like SideStore, StikDebug, or Feather first, then rescan.":
        "Сначала установите приложение вроде SideStore, StikDebug или Feather, затем повторите поиск.",
    "Install pairing": "Установить файл сопряжения",
    "Pairing file ready. You can export it or install it into an app below.":
        "Файл сопряжения готов. Его можно экспортировать или установить ниже в приложение.",
    "Pairing file installed into %@.": "Файл сопряжения записан в %@.",
    "Install pairing into all apps": "Установить файл сопряжения во все приложения",
    "Installing into all apps": "Установка во все приложения",
    "Pairing file installed into all %d apps.": "Файл сопряжения записан во все приложения (%d).",
    "Couldn't write into %@.": "Не удалось записать в %@.",
    "Couldn't write into %@. The pairing file went into %@.":
        "Не удалось записать в %@. Файл сопряжения записан в %@.",
    "The %@ record isn't a plist dictionary.": "Запись %@ — не словарь plist.",

    // Importing a pairing file (required below iOS 27, under Advanced from 27)

    "Import pairing file": "Импортировать файл сопряжения",
    "How do I make one?": "Как его создать?",
    "(Optional)": "(необязательно)",
    "imported pairing file": "импортированный файл сопряжения",
    "No pairing file yet — tap “Import pairing file” first.":
        "Файла сопряжения ещё нет. Сначала нажмите «Импортировать файл сопряжения».",
    "Pairing file missing — import it first.": "Нет файла сопряжения. Сначала импортируйте его.",
    "%@ isn't a pairing file. Pick the file your computer made — a .mobiledevicepairing or .plist holding this iPhone's pair record.":
        "%@ — не файл сопряжения. Выберите файл, созданный на компьютере: .mobiledevicepairing или .plist с записью о сопряжении этого iPhone.",
    "iOS %@ can't create its own pairing file — that needs iOS %@. Import one made on a computer under “Pairing file”, then try again.":
        "iOS %@ не может сама создать файл сопряжения: для этого нужна iOS %@. Импортируйте файл, созданный на компьютере, в разделе «Файл сопряжения» и повторите попытку.",

    // MARK: - Pairing service status

    "not paired": "не сопряжён",
    "connected": "подключено",
    "requesting Local Network…": "запрос доступа к локальной сети…",
    "Local Network denied": "Доступ к локальной сети запрещён",
    "waiting for device…": "ожидание устройства…",
    "advertising — open Settings › Privacy & Security › Developer Mode":
        "устройство видно — откройте «Настройки» › «Конфиденциальность и безопасность» › «Режим разработчика»",
    "enter PIN %@ in Settings": "введите PIN %@ в Настройках",
    "paired: %@ (%dB)": "сопряжено: %@ (%dB)",
    "failed: empty pairing file": "ошибка: пустой файл сопряжения",
    "failed: %@": "ошибка: %@",
    "Pairing is already in progress.": "Сопряжение уже выполняется.",
    "Local Network permission is off. Enable it in Settings › SideInstaller › Local Network, then try again.":
        "Доступ к локальной сети выключен. Включите его в «Настройки» › «SideInstaller» › «Локальная сеть» и повторите попытку.",
    "Pairing produced an empty file. Make sure you approved the pairing request, then try again.":
        "При сопряжении получился пустой файл. Проверьте, что вы подтвердили запрос, и повторите попытку.",

    // MARK: - Certificates tab

    "Revoke this certificate?": "Отозвать этот сертификат?",
    "Revoke": "Отозвать",
    "Revoking": "Отзыв",
    "“%@” will be revoked. Apps already signed with it will stop launching on every device. This can't be undone.":
        "Сертификат «%@» будет отозван. Уже подписанные им приложения перестанут запускаться на всех устройствах. Отменить это нельзя.",
    "Refreshing": "Обновление",
    "Signing in": "Вход",
    "Refresh": "Обновить",
    "Load certificates": "Загрузить сертификаты",
    "%d certificate(s)": "Сертификатов: %d",
    "No certificates": "Нет сертификатов",
    "This Apple ID has no development certificates to revoke.":
        "У этого Apple ID нет сертификатов разработки, которые можно отозвать.",
    "Expired": "Истёк",
    "Expires %@": "Истекает %@",
    "Unnamed certificate": "Сертификат без названия",
    "This certificate has no serial number, so it can't be revoked.":
        "У этого сертификата нет серийного номера, поэтому его нельзя отозвать.",

    // Export: the certificate SideInstaller signs with, as a .p12
    "This certificate has no serial number, so it can't be exported.":
        "У этого сертификата нет серийного номера, поэтому его нельзя экспортировать.",
    "Only the certificate SideInstaller signs with can be exported: the private key of any other stays on the device that asked Apple for it.":
        "Экспортировать можно только сертификат, которым подписывает SideInstaller: закрытый ключ любого другого остаётся на устройстве, которое запросило его у Apple.",
    "Couldn't export the certificate: %@": "Не удалось экспортировать сертификат: %@",
    "Export certificate": "Экспорт сертификата",
    "Password (optional)": "Пароль (необязательно)",
    "Export": "Экспортировать",
    "Exporting": "Экспорт",
    "Saves this certificate and its private key as a .p12 file, for another signing app or a computer to sign with. Choose a password, which you'll need to import the file, or leave it empty: signing apps import it without one, but a Mac won't. Keep the file to yourself.":
        "Сохраняет сертификат и его закрытый ключ в файл .p12, чтобы им могли подписывать другое приложение или компьютер. Задайте пароль, который понадобится при импорте файла, или оставьте поле пустым: приложения для подписи импортируют файл и без пароля, а Mac — нет. Никому не передавайте этот файл.",
    "SideInstaller can export only the certificate it signs with, and none of these is it: a certificate's private key stays on the device that asked Apple for it.":
        "SideInstaller может экспортировать только тот сертификат, которым подписывает, а здесь его нет: закрытый ключ сертификата остаётся на устройстве, которое запросило его у Apple.",
    "SideInstaller signs with this one": "SideInstaller подписывает этим сертификатом",
    "SideInstaller itself is signed with this one": "Сам SideInstaller подписан этим сертификатом",

    // MARK: - SideStore's certificate (sidestore://certificate)

    "Use SideStore's certificate": "Взять сертификат SideStore",
    "Checking the certificate": "Проверка сертификата",
    "SideStore opens and sends back its certificate. SideInstaller then signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "Откроется SideStore и отправит свой сертификат. Затем SideInstaller тоже будет подписывать им, поэтому с бесплатным Apple ID ни одному из приложений не нужно отзывать сертификат другого.",
    "Apple won't issue a second signing certificate for this Apple ID. If you're signed in to SideStore with it, SideInstaller can sign with SideStore's certificate too, and nothing is revoked. Otherwise, revoke the one it has: the install then continues, but it can't be undone.":
        "Apple не выдаёт этому Apple ID второй сертификат подписи. Если вы вошли с ним в SideStore, SideInstaller может подписывать и сертификатом SideStore, тогда отзывать ничего не нужно. Иначе отзовите имеющийся: установка продолжится, но отменить это нельзя.",
    "If you're signed in to SideStore with this Apple ID, tap “Use SideStore's certificate” above: SideInstaller signs with that one too, and nothing is revoked.":
        "Если вы вошли в SideStore с этим Apple ID, нажмите выше «Взять сертификат SideStore»: SideInstaller тоже будет подписывать им, и ничего не придётся отзывать.",
    "SideInstaller signs with “%@” from now on. Nothing was revoked, so the apps already signed with it keep working.":
        "Теперь SideInstaller подписывает сертификатом «%@». Ничего не отозвано, поэтому уже подписанные им приложения продолжат работать.",
    "SideInstaller already signs with “%@”.": "SideInstaller уже подписывает сертификатом «%@».",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (SideStore may be signed in with a different one). Nothing was changed.":
        "Этот сертификат не относится к этому Apple ID: он отозван или принадлежит другому Apple ID (возможно, в SideStore выполнен вход с другим). Ничего не изменено.",
    "The certificate siboot left isn't one of this Apple ID's: it has been revoked, or siboot signed in with another Apple ID. Nothing was changed.":
        "Сертификат, оставленный siboot, не относится к этому Apple ID: он отозван, или в siboot выполнен вход с другим Apple ID. Ничего не изменено.",
    "The certificate siboot left couldn't be opened with the password it left. Nothing was changed. Install SideInstaller again with siboot to sign with the same certificate.":
        "Сертификат, оставленный siboot, не открылся с оставленным паролем. Ничего не изменено. Установите SideInstaller заново через siboot, чтобы подписывать тем же сертификатом.",
    "Couldn't use that certificate: %@": "Не удалось использовать этот сертификат: %@",
    "SideStore isn't installed on this iPhone, so there's no certificate to get from it.":
        "SideStore не установлен на этом iPhone, поэтому взять его сертификат нельзя.",
    "SideStore didn't send its certificate. If you haven't signed in to SideStore yet, it has none: sign in there with this Apple ID, then try again.":
        "SideStore не отправил свой сертификат. Если вы ещё не вошли в SideStore, сертификата у него нет: войдите там с этим Apple ID и повторите попытку.",
    "Inside LiveContainer, SideStore can't send its certificate back to SideInstaller, and LiveContainer doesn't hold one yet. In LiveContainer's Settings, tap “Import Certificate From SideStore” (sign in to SideStore first if it has no certificate), then try again here.":
        "Внутри LiveContainer приложение SideStore не может отправить сертификат в SideInstaller, а у самого LiveContainer его пока нет. В настройках LiveContainer нажмите «Import Certificate From SideStore» (если у SideStore нет сертификата, сначала войдите в него) и повторите попытку здесь.",
    "The certificate LiveContainer holds for SideStore isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed. If SideStore has made a new one since, tap “Refresh Certificate from SideStore” in LiveContainer's Settings, then try again here.":
        "Сертификат SideStore, который хранит LiveContainer, не относится к этому Apple ID: он отозван или принадлежит другому Apple ID. Ничего не изменено. Если с тех пор SideStore создал новый, нажмите «Refresh Certificate from SideStore» в настройках LiveContainer и повторите попытку здесь.",
    "SideInstaller takes SideStore's certificate from LiveContainer and signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideInstaller берёт сертификат SideStore из LiveContainer и тоже подписывает им, поэтому с бесплатным Apple ID ни одному из приложений не нужно отзывать сертификат другого.",
    "Sign with this certificate?": "Подписывать этим сертификатом?",
    "A link sent SideInstaller a signing certificate. Only use it if you asked for one: SideInstaller will sign apps with it from now on, in place of its own. It's used only if it's one of your Apple ID's certificates.":
        "По ссылке SideInstaller получил сертификат подписи. Используйте его, только если сами его запросили: теперь SideInstaller будет подписывать приложения им, а не своим. Он подойдёт, только если относится к вашему Apple ID.",
    "Use it": "Использовать",
    "That link was meant to carry a signing certificate, but what it holds can't be read.":
        "В этой ссылке должен быть сертификат подписи, но прочитать её содержимое нельзя.",

    // MARK: - Location tab

    "Location spoofing": "Подмена геопозиции",
    "Not simulating": "Подмена выключена",
    "Simulated": "Подменена",
    "Pick a place": "Выберите место",
    "Search for a place": "Поиск места",
    "Nothing found for “%@”.": "По запросу «%@» ничего не найдено.",
    "Set location": "Задать геопозицию",
    "Downloading the developer disk image… %d%%": "Загрузка образа диска разработчика… %d%%",
    "Setting": "Настройка",
    "Reset to real location": "Вернуть настоящую геопозицию",
    "Some apps can tell": "Некоторые приложения это видят",
    "iOS marks a location set this way as simulated, and any app that asks can see that. Attendance apps, banks and some games may refuse it. SideInstaller can't hide the mark: to use one of them, reset to the real location first, then open it again.":
        "iOS помечает такую геопозицию как подменённую, и любое приложение, которое об этом спросит, это увидит. Приложения учёта посещаемости, банки и некоторые игры могут её отклонить. SideInstaller не может скрыть эту пометку: чтобы пользоваться таким приложением, сначала верните настоящую геопозицию, затем откройте его заново.",
    "Location set to %@.": "Геопозиция: %@.",
    "Location reset. The device is using its own again.":
        "Геопозиция сброшена. Устройство снова использует свою.",
    "That isn't a valid coordinate.": "Это неправильные координаты.",
    "Location session closed — set it up again.": "Сеанс геопозиции закрыт. Настройте его заново.",
    "Downloading %@ failed (HTTP %d).": "Не удалось загрузить %@ (HTTP %d).",
    "Couldn't build the download URL for %@.": "Не удалось составить URL загрузки для %@.",

    // Location › saved places and GPX routes.
    "Saved places": "Сохранённые места",
    "Save this place": "Сохранить это место",
    "Rename this place": "Переименовать это место",
    "Rename": "Переименовать",
    "Name": "Имя",
    "Show on map": "Показать на карте",
    "Tap Save under the map to keep the spot under the pin. Tapping a saved place sets it straight away.":
        "Нажмите «Сохранить» под картой, чтобы запомнить место под булавкой. Нажмите на сохранённое место, и оно сразу станет геопозицией.",
    "Play a GPX route": "Пройти маршрут GPX",
    "Import a GPX, KML or GeoJSON file, or a list of coordinates, and the device moves along it at the speed you pick, then stays at its last point.":
        "Импортируйте файл GPX, KML или GeoJSON либо список координат, и устройство будет двигаться по нему с выбранной скоростью, а затем останется в последней точке.",
    "Import GPX file": "Импортировать файл GPX",
    "Couldn't read %@ as a GPX file.": "Не удалось прочитать %@ как файл GPX.",
    "Couldn't read %@ as a route. Import a GPX, KML or GeoJSON file, or one with a latitude and longitude on each line.":
        "Не удалось прочитать %@ как маршрут. Импортируйте файл GPX, KML или GeoJSON либо файл с широтой и долготой в каждой строке.",
    "%@ has no track, route or waypoints in it.": "В %@ нет трека, маршрута или путевых точек.",
    "As recorded": "Как в записи",
    "Walk": "Пешком",
    "Cycle": "Велосипед",
    "Drive": "Автомобиль",
    "Speed": "Скорость",
    "Play route": "Начать маршрут",
    "Playing route · %d%%": "Движение по маршруту · %d%%",
    "Route paused · %d%%": "Маршрут на паузе · %d%%",
    "Pause": "Пауза",
    "Resume": "Возобновить",
    "At the end": "В конце",
    "Stay there": "Остаться там",
    "Start again": "Начать сначала",
    "Go back to the real location": "Вернуться к настоящей геопозиции",
    "Stop here": "Остановиться здесь",
    "%@ of %@": "%@ из %@",
    "Route finished. The device stays at its last point.":
        "Маршрут пройден. Устройство остаётся в последней точке.",
    "Route stopped. The device stays where it got to.":
        "Маршрут остановлен. Устройство остаётся там, куда дошло.",
    "Route playback stopped: %@": "Маршрут остановлен: %@",
    // Location › planned routes (OpenStreetMap).
    "Add stop": "Добавить остановку",
    "Add as stop": "Добавить как остановку",
    "Plan a route": "Составить маршрут",
    "Travel by": "Способ передвижения",
    "Goes along each street at its speed limit, from OpenStreetMap. A street without one mapped gets the usual limit for its kind of road.":
        "Едет по каждой улице с разрешённой скоростью по данным OpenStreetMap. Если для улицы её нет, берётся обычная для такого типа дорог.",
    "Rides streets and paths a bike can take, at a cycling pace.":
        "Едет по улицам и дорожкам, доступным для велосипеда, со скоростью велосипеда.",
    "Walks streets and paths at a walking pace.":
        "Идёт по улицам и дорожкам со скоростью пешехода.",
    "Start where the device is": "Начать там, где устройство",
    "Move the map so the pin is on a place, then tap Add stop. Add as many as you like: the route goes to each in order.":
        "Передвиньте карту так, чтобы булавка оказалась на нужном месте, и нажмите «Добавить остановку». Остановок может быть сколько угодно: маршрут пройдёт через них по порядку.",
    "The device's location": "Геопозиция устройства",
    "Stop %d": "Остановка %d",
    "Clear stops": "Убрать остановки",
    "Move up": "Выше",
    "Move down": "Ниже",
    "Find route": "Найти маршрут",
    "Finding route": "Поиск маршрута",
    "Add one more stop to plan a route.": "Добавьте ещё одну остановку, чтобы составить маршрут.",
    "Routes from OpenStreetMap, © OpenStreetMap contributors":
        "Маршруты OpenStreetMap, © участники OpenStreetMap",
    "Speed limits are mapped for all of it.": "Разрешённая скорость известна для всего маршрута.",
    "Speed limits are mapped for %d%% of it; the rest is estimated.":
        "Разрешённая скорость известна для %d%% маршрута; остальное — оценка.",
    "Average %@": "В среднем %@",
    "Speed limit %@": "Ограничение %@",
    "No speed limit · going %@": "Без ограничения скорости · сейчас %@",
    "No limit mapped · going %@": "Ограничение неизвестно · сейчас %@",
    "Going %@": "Сейчас %@",
    "No street name": "Улица без названия",
    "Estimated speed limit %@": "Предполагаемое ограничение %@",
    "No speed limit": "Без ограничения скорости",
    "No route found between these stops. Move them onto roads or paths, or travel another way.":
        "Маршрут между этими остановками не найден. Передвиньте их на дороги или тропы либо выберите другой способ передвижения.",
    "A stop is too far from any road or path. Move it closer and try again.":
        "Остановка слишком далеко от дорог и троп. Передвиньте её ближе и повторите попытку.",
    "Too many stops for the route server. Take some out and try again.":
        "Слишком много остановок для сервера маршрутов. Уберите несколько и повторите попытку.",
    "That route is too long for the route server. Make it shorter, or split it up.":
        "Маршрут слишком длинный для сервера маршрутов. Сократите его или разделите.",
    "The route server is busy. Try again in a minute.":
        "Сервер маршрутов занят. Повторите попытку через минуту.",
    "The route server couldn't plan this route (%@).":
        "Сервер маршрутов не смог составить этот маршрут (%@).",

    // MARK: - Entitlements tab

    "Entitlements": "Права",
    "Load apps": "Загрузить приложения",
    "%d App ID": "App ID: %d",
    "%d App IDs": "App ID: %d",
    "No App IDs": "Нет App ID",
    "This Apple ID hasn't registered any apps yet. Install something with SideInstaller first, then come back.":
        "У этого Apple ID ещё нет зарегистрированных приложений. Сначала установите что-нибудь через SideInstaller, затем вернитесь.",
    "Memory and performance": "Память и производительность",
    "Other free capabilities": "Другие бесплатные возможности",
    "Beta": "Бета",
    "Recommended": "Рекомендуется",
    "Select all": "Выбрать все",
    "None": "Нет",
    "Value|None": "Нет",
    "Enable %d selected": "Включить выбранные (%d)",
    "Asking Apple": "Запрос в Apple",
    "%d of %d enabled": "Включено %d из %d",
    "Install the app again for these to take effect.":
        "Чтобы изменения подействовали, установите приложение заново.",

    // MARK: - Sideloaded apps tab

    "Sideloaded apps": "Сторонние приложения",
    "Reading the device": "Чтение данных устройства",

    // Refresh all: signing the installed apps again.
    "iOS %@ isn't supported — SideInstaller needs iOS %@ or later.":
        "iOS %@ не поддерживается: для SideInstaller нужна iOS %@ или новее.",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). Under Tools › Certificates, use SideStore's certificate or revoke that one, then refresh again.":
        "Apple не выдаёт сертификат подписи этому Apple ID: по её данным, он уже есть (ошибка 7460). В «Инструменты» › «Сертификаты» возьмите сертификат SideStore или отзовите имеющийся, затем повторите продление.",
    "An install is already running. Wait for it to finish, then refresh.":
        "Установка уже идёт. Дождитесь её окончания и затем продлите.",
    "Getting ready": "Подготовка",
    "Stopping after this app": "Остановка после этого приложения",
    "Refreshing %@": "Продление %@",
    "Signed by team %@, not the one you're signed in as — refreshing it here would install a second copy.":
        "Подписано командой %@, а не той, в которую вы вошли. Если продлить его здесь, установится вторая копия.",
    "Refreshed. Its seven days start again now.": "Продлено. Семь дней начинаются заново.",
    "Nothing was refreshed.": "Ничего не продлено.",
    "Refreshed %d of %d apps.": "Продлено приложений: %d из %d.",
    "Refresh all apps?": "Продлить все приложения?",
    "Refresh all": "Продлить все",
    "My apps|Refresh": "Продлить",
    "%@ will be signed again with your Apple ID and installed over the copy on this device. It keeps its data, and its seven days start over.":
        "%@ будет заново подписано вашим Apple ID и установлено поверх копии на этом устройстве. Данные сохранятся, а семь дней начнутся заново.",
    "%d apps will be signed again with your Apple ID and installed over the copies on this device. They keep their data, and their seven days start over.":
        "Приложения (%d) будут заново подписаны вашим Apple ID и установлены поверх копий на этом устройстве. Данные сохранятся, а семь дней начнутся заново.",
    "%@ will get a new provisioning profile from Apple, so its seven days start over. If that isn't enough, it's signed and installed again. It keeps its data.":
        "%@ получит от Apple новый профиль обеспечения, и семь дней начнутся заново. Если этого мало, приложение будет подписано и установлено заново. Данные сохранятся.",
    "%d apps will get new provisioning profiles from Apple, so their seven days start over. Where that isn't enough, the app is signed and installed again. They keep their data.":
        "Приложения (%d) получат от Apple новые профили обеспечения, и семь дней начнутся заново. Где этого мало, приложение будет подписано и установлено заново. Данные сохранятся.",
    "%@ will be signed again with your certificate and installed over the copy on this device. It keeps its data.":
        "%@ будет заново подписано вашим сертификатом и установлено поверх копии на этом устройстве. Данные сохранятся.",
    "%d apps will be signed again with your certificate and installed over the copies on this device. They keep their data.":
        "Приложения (%d) будут заново подписаны вашим сертификатом и установлены поверх копий на этом устройстве. Данные сохранятся.",
    "%d app can be refreshed from this page.":
        "Приложений, которые можно продлить на этой странице: %d.",
    "%d apps can be refreshed from this page.":
        "Приложений, которые можно продлить на этой странице: %d.",
    "Reload": "Загрузить снова",
    "Waiting": "Ожидание",
    "In progress": "Выполняется",
    "Failed": "Ошибка",
    "%d app here has no IPA in SideInstaller, so it can't be refreshed from this page. Refresh it in whatever installed it, or import its .ipa first.":
        "Приложений без IPA в SideInstaller: %d. На этой странице их не продлить. Продлите приложение там, откуда оно установлено, или сначала импортируйте его .ipa.",
    "%d apps here have no IPA in SideInstaller, so they can't be refreshed from this page. Refresh them in whatever installed them, or import their .ipa first.":
        "Приложений без IPA в SideInstaller: %d. На этой странице их не продлить. Продлите их там, откуда они установлены, или сначала импортируйте их .ipa.",
    "%d app": "Приложений: %d",
    "%d apps": "Приложений: %d",
    "%d app needs refreshing": "Нужно продлить приложений: %d",
    "%d apps need refreshing": "Нужно продлить приложений: %d",
    "No sideloaded apps": "Нет сторонних приложений",
    "Nothing on this device was installed with a provisioning profile. App Store apps don't expire, so they aren't listed here.":
        "На этом устройстве нет ничего, что установлено с профилем обеспечения. У приложений из App Store срока нет, поэтому здесь их не видно.",
    "No matching profile": "Нет подходящего профиля",
    "Expires today": "Истекает сегодня",
    "Expires tomorrow": "Истекает завтра",
    "Expires in %d days — %@": "Истекает через %d дн. — %@",
    "Expired %@": "Срок истёк %@",
    "Unused profiles": "Неиспользуемые профили",
    "Issued to App IDs no installed app is running on, by whichever app or service signed them. iOS keeps each until it runs out.":
        "Выданы для App ID, которые не использует ни одно установленное приложение, — тем приложением или сервисом, что их подписал. iOS хранит каждый до истечения срока.",
    "Older profiles": "Старые профили",
    "Bundle identifier": "Идентификатор пакета",
    "App ID": "App ID",
    "Version": "Версия",
    "Profile name": "Название профиля",
    "Team": "Команда",
    "Team ID": "ID команды",
    "Issued": "Выдан",
    "Profile UUID": "UUID профиля",
    "Capabilities": "Возможности",
    "Wildcard App ID — it covers any bundle id under it, and can't carry app-specific capabilities.":
        "App ID с подстановочным знаком: подходит для любого идентификатора пакета внутри него и не может давать возможности отдельному приложению.",
    "The device has no provisioning profile for this App ID. The app may already have stopped launching — install it again to fix that.":
        "На устройстве нет профиля обеспечения для этого App ID. Возможно, приложение уже не запускается. Чтобы исправить это, установите его заново.",

    // MARK: - Side by Side tool

    // The tool's name is left in English everywhere, as SideStore's is.
    "Side by Side": "Side by Side",
    "Pair with their iPhone": "Сопряжение с другим iPhone",
    "Install on their iPhone": "Установка на другой iPhone",
    "The iPhone that paired was this one. Pair from their iPhone's Settings instead. To install on this iPhone, use the Install tab.":
        "Сопряжение выполнил этот iPhone. Начните его в Настройках другого iPhone. Для установки на этот используйте вкладку «Установить».",
    "Enter the Apple ID to sign with, and its password.":
        "Введите Apple ID для подписи и его пароль.",
    "Wi-Fi is off. Both iPhones have to be on the same Wi-Fi network for this to work.":
        "Wi-Fi выключен. Оба iPhone должны быть в одной сети Wi-Fi.",
    "The release download wasn't an IPA. GitHub may be returning an error page, so try again in a minute.":
        "Загруженный релиз — не IPA. Возможно, GitHub выдаёт страницу с ошибкой, поэтому повторите попытку через минуту.",
    "Couldn't download the latest SideInstaller release: %@":
        "Не удалось загрузить последний релиз SideInstaller: %@",
    "No SideInstaller IPA downloaded.": "IPA SideInstaller не загружен.",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). One has to be revoked first. Use the Certificates tool if this is the Apple ID saved in Settings › Account, or developer.apple.com signed in as it otherwise.":
        "Apple не выдаёт сертификат подписи этому Apple ID: по её данным, он уже есть (ошибка 7460). Сначала нужно отозвать один. Если этот Apple ID сохранён в «Настройки» › «Аккаунт», используйте «Сертификаты» в Инструментах, иначе войдите с ним на developer.apple.com.",
    "Apple wouldn't register their iPhone with this Apple ID's developer team, so it won't issue a provisioning profile. %@":
        "Apple не зарегистрировала другой iPhone в команде разработчиков этого Apple ID, поэтому не выдаст профиль обеспечения. %@",
    "No pair record for their iPhone.": "Нет записи о сопряжении с другим iPhone.",
    "The link to their iPhone dropped. Start again.":
        "Соединение с другим iPhone прервано. Начните заново.",
    "Set up someone else's iPhone": "Настройте iPhone другого человека",
    "Same Wi-Fi network": "В одной сети Wi-Fi",
    "Apple ID to sign with": "Apple ID для подписи",
    "Waiting for them to pair in Settings…": "Ожидание сопряжения в Настройках…",
    "Waiting for them to enter the code…": "Ожидание ввода кода…",
    "Pair their iPhone in Settings": "Выполните сопряжение в Настройках другого iPhone",
    "Their iPhone won't ask by itself. Pairing starts from its Settings.":
        "Сам другой iPhone об этом не спросит. Сопряжение начинается в его Настройках.",
    "On their iPhone, open Settings › Privacy & Security › Developer Mode.":
        "На другом iPhone откройте «Настройки» › «Конфиденциальность и безопасность» › «Режим разработчика».",
    "Tap “Pair with %@”.": "Нажмите «Создать пару с %@».",
    "Enter their iPhone’s passcode if it asks for it.":
        "Введите код-пароль другого iPhone, если он потребуется.",
    "Type the code that appears here into the prompt on their iPhone.":
        "Введите код, который появится здесь, в окне на другом iPhone.",
    "Type this into the prompt on their iPhone.": "Введите это в окне на другом iPhone.",
    "SideInstaller is already waiting for an iPhone to pair with it, from the Install tab, the Pairing page, or an earlier attempt here. Finish that pairing, or close and reopen SideInstaller, then try again.":
        "SideInstaller уже ждёт сопряжения с iPhone: на вкладке «Установить», на странице «Сопряжение» или после прошлой попытки здесь. Завершите то сопряжение либо закройте SideInstaller и откройте снова, затем повторите попытку.",
    "Pairing with their iPhone didn't finish: %@": "Сопряжение с другим iPhone не завершено: %@",
    "Their iPhone at %@ refused the connection. It only accepts one while Developer Mode is on, and iOS asks to confirm Developer Mode again after every restart: on their iPhone, turn it on under Settings › Privacy & Security › Developer Mode, then try again.":
        "Другой iPhone по адресу %@ отказал в соединении. Он принимает его, только когда включён режим разработчика, и после каждой перезагрузки iOS снова просит это подтвердить: включите режим на том iPhone в «Настройки» › «Конфиденциальность и безопасность» › «Режим разработчика» и повторите попытку.",
    "Couldn't reach their iPhone at %@. Check that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "Не удалось связаться с другим iPhone по адресу %@. Проверьте, что оба iPhone в одной сети Wi-Fi и что для SideInstaller включена «Локальная сеть» в Настройках этого iPhone. В гостевых и общественных сетях устройства часто не видят друг друга.",
    "The link to their iPhone didn't come up: %@":
        "Не удалось установить соединение с другим iPhone: %@",
    "%d%% downloaded": "Загружено %d%%",
    "%d%% uploaded": "Отправлено %d%%",
    "Start the install": "Начать установку",
    "Clear their details": "Очистить данные другого iPhone",
    "This iPhone is still paired with theirs. Clearing forgets it.":
        "Этот iPhone всё ещё сопряжён с другим. Если очистить данные, он его забудет.",
    "On their iPhone: Settings › General › VPN & Device Management.":
        "На другом iPhone: «Настройки» › «Основные» › «VPN и управление устройством».",
    "Tap the Apple ID under “Developer App”, then tap Trust.":
        "Нажмите Apple ID в разделе «Приложение разработчика», затем «Доверять».",

    // MARK: - Side by Side, step by step

    "Couldn't download %@: %@": "Не удалось загрузить %@: %@",
    "Their iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. They need to delete one, then you can try again.":
        "На другом iPhone уже есть три приложения, подписанные бесплатным Apple ID. Больше iOS не разрешает, считая и просроченные. Одно из них нужно удалить, затем можно повторить попытку.",
    "%@ is on their iPhone, but its pairing file couldn't be added (%@). Run Side by Side again, or import a pairing file in %@.":
        "%@ теперь на другом iPhone, но файл сопряжения добавить не удалось (%@). Запустите Side by Side ещё раз или импортируйте файл сопряжения в %@.",
    "Get started": "Начать",
    "What should go on their iPhone?": "Что установить на другой iPhone?",
    "Pick one. You can come back for another one later.":
        "Выберите одно. За другим можно вернуться позже.",
    "Which Apple ID signs it?": "Каким Apple ID подписать?",
    "The app is signed with it, and needs it again every 7 days to keep opening. Use the iPhone owner's.":
        "Приложение подписывается им, и каждые 7 дней он понадобится снова, чтобы приложение открывалось. Возьмите Apple ID владельца iPhone.",
    "Their Apple ID": "Apple ID владельца",
    "Recommended: they keep their apps signed with it.":
        "Рекомендуется: владелец сможет сам продлевать подпись своих приложений.",
    "My Apple ID": "Мой Apple ID",
    "Only if you'll keep their apps signed yourself: they won't have this Apple ID's password.":
        "Только если вы сами будете продлевать подпись: у владельца не будет пароля этого Apple ID.",
    "Used for this install only, and never saved.":
        "Используется только для этой установки и никогда не сохраняется.",
    "Apple may send a code to their devices, so keep their iPhone close.":
        "Apple может отправить код на устройства владельца, поэтому держите его iPhone рядом.",
    "Get their iPhone ready": "Подготовьте другой iPhone",
    "Do this on their iPhone, then start.": "Сделайте это на другом iPhone, затем начните.",
    "Connect their iPhone to the same Wi-Fi network as this one.":
        "Подключите другой iPhone к той же сети Wi-Fi, что и этот.",
    "Turn on Developer Mode under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "Включите режим разработчика в «Настройки» › «Конфиденциальность и безопасность» › «Режим разработчика» и подтвердите после перезагрузки.",
    "Unlock their iPhone and keep it next to this one.":
        "Разблокируйте другой iPhone и держите его рядом с этим.",
    "Installing %@ on their iPhone": "Установка %@ на другой iPhone",
    "Waiting for their iPhone…": "Ожидание другого iPhone…",
    "Looking for their iPhone…": "Поиск другого iPhone…",
    "Handing over the pairing file…": "Передача файла сопряжения…",
    "Change details": "Изменить данные",
    "%@ is on their iPhone": "%@ на другом iPhone",
    "Finish on their iPhone": "Завершите на другом iPhone",
    "This iPhone no longer keeps a pairing with theirs.":
        "Этот iPhone больше не хранит сопряжение с другим.",
    "Install another app": "Установить другое приложение",
    "Open SideStore and sign in with the same Apple ID. Its pairing file is already in place.":
        "Откройте SideStore и войдите с тем же Apple ID. Файл сопряжения уже на месте.",
    "Open LiveContainer, go to its Settings tab, and tap “Import Certificate From SideStore”.":
        "Откройте LiveContainer, перейдите на вкладку Settings и нажмите «Import Certificate From SideStore».",

    // MARK: - Settings

    "Settings": "Настройки",
    "Done": "Готово",
    "Language": "Язык",
    "App language": "Язык приложения",
    "Main color": "Основной цвет",
    "Secondary color": "Дополнительный цвет",
    "Cards, popups and quiet buttons use a dark shade of it.":
        "Его тёмный оттенок используют карточки, окна и неброские кнопки.",
    "Custom": "Свой цвет",
    "Hex code": "Hex-код",
    "Blue": "Синий",
    "Purple": "Фиолетовый",
    "Pink": "Розовый",
    "Red": "Красный",
    "Orange": "Оранжевый",
    "Yellow": "Жёлтый",
    "Green": "Зелёный",
    "Teal": "Бирюзовый",
    "Sounds": "Звуки",
    "Sound effects": "Звуковые эффекты",
    "Auto": "Авто",
    // The Tunnel section: starting LocalDevVPN from here.
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic — the device just isn't listening on its pairing port. That port only opens while Developer Mode is on, and iOS asks for it again after every restart: turn it on under Settings › Privacy & Security › Developer Mode, then try again. If it's already on, pair this iPhone again under “Pairing file”.":
        "По адресу %@:%d в соединении отказано. Значит, туннель работает, просто устройство не слушает порт сопряжения. Этот порт открыт, только пока включён режим разработчика, и после каждой перезагрузки iOS снова просит его включить: сделайте это в «Настройки» › «Конфиденциальность и безопасность» › «Режим разработчика» и повторите попытку. Если он уже включён, выполните сопряжение этого iPhone заново в разделе «Файл сопряжения».",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port: Developer Mode is off. Turn it on under Settings › Privacy & Security › Developer Mode (the iPhone restarts), then try again.":
        "По адресу %@:%d в соединении отказано. Значит, туннель работает, но этот iPhone не слушает порт сопряжения: режим разработчика выключен. Включите его в «Настройки» › «Конфиденциальность и безопасность» › «Режим разработчика» (iPhone перезагрузится) и повторите попытку.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port, although Developer Mode is on. Pair this iPhone again under “Pairing file”, then try again. If it still fails, restart the iPhone.":
        "По адресу %@:%d в соединении отказано. Значит, туннель работает, но этот iPhone не слушает порт сопряжения, хотя режим разработчика включён. Выполните сопряжение этого iPhone заново в разделе «Файл сопряжения» и повторите попытку. Если не поможет, перезагрузите iPhone.",
    "Start LocalDevVPN when needed": "Запускать LocalDevVPN при необходимости",
    "Start LocalDevVPN now": "Запустить LocalDevVPN сейчас",

    "Downloaded IPAs": "Загруженные IPA",
    "%@ used": "Занято: %@",
    "imported": "импортировано",
    "No downloaded IPAs. Ones you install from the Install tab are cached here.":
        "Нет загруженных IPA. Здесь хранятся те, что вы устанавливаете на вкладке «Установить».",
    "Downloaded %@": "Загружено %@",
    "Added %@": "Добавлено %@",
    "Delete this download?": "Удалить эту загрузку?",
    "Delete": "Удалить",
    "“%@” (%@) will be removed. You can download it again any time from the Install tab.":
        "«%@» (%@) будет удалён. Его можно в любой момент загрузить снова на вкладке «Установить».",
    "“%@” (%@) will be removed. SideInstaller can still refresh an app installed from it with a new provisioning profile, but can't sign the app again without this file.":
        "«%@» (%@) будет удалён. SideInstaller сможет продлевать установленное из него приложение новым профилем обеспечения, но не сможет подписать его заново без этого файла.",
    "Couldn't delete %@: %@": "Не удалось удалить %@: %@",
    "Server": "Сервер",
    "Custom…": "Свой…",
    "Server URL": "URL сервера",
    "Anisette Server": "Сервер anisette",
    "Starts with %@": "Начиная с %@",
    "Auto starts with the server that signed in last, then tries the others, the ones most likely to work first.":
        "«Авто» начинает с сервера, через который вход удался в последний раз, затем пробует другие, начиная с самых надёжных.",
    "Only this server is tried. If it fails, so does sign-in: choose Auto to have SideInstaller try the others.":
        "Используется только этот сервер. Если он не работает, войти не получится: выберите «Авто», чтобы SideInstaller пробовал и другие.",
    "Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let SideInstaller try the others when one fails.":
        "Был опробован только сервер, выбранный в «Настройки» › «Сервер anisette». Выберите там «Авто», чтобы SideInstaller пробовал и другие, если один не работает.",
    "Apple refused the sign-in before checking your password (error -29004, “possible environment mismatch”). It isn't about your Apple ID or your password: Apple didn't accept the device details the anisette server sent. Try again later, pick another server in Settings › Anisette Server, or check for a SideInstaller update.":
        "Apple отклонила вход, не проверив пароль (ошибка -29004, «possible environment mismatch»). Дело не в Apple ID и не в пароле: Apple не приняла сведения об устройстве от сервера anisette. Повторите попытку позже, выберите другой сервер в «Настройки» › «Сервер anisette» или проверьте, нет ли обновления SideInstaller.",
    "Device IP": "IP устройства",
    "Advanced": "Дополнительно",
    "Refresh with profiles only": "Продлевать только профилями",
    "A refresh installs only a new provisioning profile, which saves space and time. When the new profile can't replace the old one, the app is signed and installed again as usual.":
        "При продлении устанавливается только новый профиль обеспечения: это экономит место и время. Если новый профиль не может заменить старый, приложение, как обычно, подписывается и устанавливается заново.",
    "Refresh links run without asking": "Ссылки на продление работают без вопроса",
    "A sideinstaller://refresh link then starts Refresh all as soon as it's opened, so a Shortcuts automation can run it with nobody there. Links that install or import something still ask first.":
        "Тогда ссылка sideinstaller://refresh запускает «Продлить все» сразу при открытии, и автоматизация в «Быстрых командах» может использовать её, когда рядом никого нет. Ссылки, которые что-то устанавливают или импортируют, по-прежнему сначала спрашивают.",
    "A link asked SideInstaller to refresh every app it can, as Refresh all does. The apps keep their data. To let these links run without asking, for an automation, turn on Settings › Advanced › Refresh links run without asking.":
        "Ссылка попросила SideInstaller продлить все приложения, которые он может, как это делает «Продлить все». Данные приложений сохранятся. Чтобы такие ссылки работали без вопроса, для автоматизации, включите «Настройки» › «Дополнительно» › «Ссылки на продление работают без вопроса».",
    "Clear": "Очистить",
    "Activity Log (%d)": "Журнал действий (%d)",
    "Verbose logging": "Подробный журнал",
    "Adds the messages exchanged with iOS to the log, for tracking down a connection problem. Leave it off otherwise, as they quickly fill the log.":
        "Добавляет в журнал сообщения, которыми приложение обменивается с iOS, чтобы найти причину проблемы с подключением. В остальное время не включайте: они быстро заполняют журнал.",

    // Settings › Developer Mode: AMFI requests over the device link.
    "Developer Mode": "Режим разработчика",
    "Show Developer Mode in Settings": "Показать режим разработчика в Настройках",
    "Turn on Developer Mode": "Включить режим разработчика",
    "Asking this iPhone…": "Запрос к этому iPhone…",
    "Turn on Developer Mode?": "Включить режим разработчика?",
    "Turn On and Restart": "Включить и перезагрузить",
    "This iPhone restarts right away. Once you unlock it, tap Turn On in the alert that appears. iOS allows this only while the iPhone has no passcode.":
        "iPhone сразу перезагрузится. Разблокируйте его и нажмите «Включить» в появившемся окне. iOS разрешает это, только если у iPhone нет код-пароля.",
    "Developer Mode is already on.": "Режим разработчика уже включён.",
    "Developer Mode now shows under Settings › Privacy & Security, near the bottom. Turn it on there, and iOS restarts to finish.":
        "Режим разработчика теперь виден в «Настройки» › «Конфиденциальность и безопасность», ближе к концу. Включите его там, и iOS перезагрузится, чтобы завершить настройку.",
    "Developer Mode is set to turn on, and this iPhone restarts now. Once you unlock it, tap Turn On.":
        "Режим разработчика будет включён, а iPhone сейчас перезагрузится. Разблокируйте его и нажмите «Включить».",
    "An install is already running. Wait for it to finish, then try again.":
        "Установка уже идёт. Дождитесь её окончания и повторите попытку.",
    "iOS turns Developer Mode on from here only while this iPhone has no passcode. Tap “Show Developer Mode in Settings” and turn it on there instead.":
        "Включить режим разработчика отсюда iOS разрешает, только если на этом iPhone нет код-пароля. Нажмите «Показать режим разработчика в Настройках» и включите его там.",
    "This iPhone didn't take the Developer Mode request: %@":
        "iPhone не принял запрос на режим разработчика: %@",

    // MARK: - Release channels & downloads

    "Stable": "Стабильная",
    "Nightly": "Nightly",

    // Version picker (Advanced)

    "%@ version": "Версия %@",
    "Latest": "Последняя",
    "Latest (%@)": "Последняя (%@)",
    "Couldn't load the other versions: %@": "Не удалось загрузить другие версии: %@",
    "Try again": "Повторить",

    "couldn't find the IPA in the %@ %@ release": "не удалось найти IPA в релизе %@ %@",
    "%@ has no %@ release right now": "у %@ сейчас нет релиза %@",
    "bad asset URL": "неверный URL файла",
    "GitHub is rate-limiting this network — it isn't blocked, and the limit clears itself. Try again %@.":
        "GitHub ограничивает число запросов из этой сети. Это не блокировка, ограничение снимется само. Повторите попытку %@.",
    "GitHub answered HTTP %d%@": "GitHub ответил HTTP %d%@",
    "GitHub isn't serving %@ right now — the repository has been taken down, moved or made private, so there's nothing to download. Nothing is wrong with this iPhone or its network.":
        "GitHub сейчас не отдаёт %@: репозиторий удалён, перемещён или закрыт, поэтому загружать нечего. С этим iPhone и сетью всё в порядке.",
    "couldn't reach GitHub: %@": "не удалось связаться с GitHub: %@",
    "GitHub's answer wasn't release information (%@) — something on this network may have replaced it.":
        "ответ GitHub не похож на сведения о релизе (%@): возможно, его подменило что-то в этой сети.",
    "what downloaded as %@ isn't an IPA — something on this network returned a page instead, or the transfer stopped partway.":
        "загруженный файл %@ — не IPA: что-то в этой сети вернуло вместо него страницу или загрузка прервалась.",
    "that link answered HTTP %d — it isn't a direct download, or it needs a sign-in.":
        "ссылка ответила HTTP %d: это не прямая загрузка, или для неё нужен вход.",
    "GitHub has no build of %@'s %@ branch to download right now.":
        "На GitHub сейчас нет сборки ветки %2$@ для %1$@.",
    "couldn't download %@ through nightly.link, which passes on GitHub's builds: %@":
        "не удалось загрузить %@ через nightly.link, который передаёт сборки GitHub: %@",
    "the %@ build that arrived isn't the file GitHub recorded, so it isn't installed. Try again later.":
        "полученная сборка %@ не совпадает с файлом, который записан у GitHub, поэтому она не устанавливается. Повторите попытку позже.",

    // MARK: - Engine failures

    "Two-factor verification was cancelled.": "Двухфакторная проверка отменена.",
    "Incorrect Apple ID or password. Check your Apple Account email and password, then try again.":
        "Неверный Apple ID или пароль. Проверьте эл. почту и пароль Аккаунта Apple и повторите попытку.",
    "Apple ID sign-in failed on %@. Error: %@": "Не удалось войти в Apple ID через %@. Ошибка: %@",
    "Apple ID sign-in failed on %@. Error via %@: %@":
        "Не удалось войти в Apple ID через %@. Ошибка через %@: %@",
    "Apple's sign-in server refused the request (HTTP 503). It isn't your password or the anisette server, so trying more servers won't help. Try again later, or update SideInstaller.":
        "Сервер входа Apple отклонил запрос (HTTP 503). Дело не в пароле и не в сервере anisette, поэтому другие серверы не помогут. Повторите попытку позже или обновите SideInstaller.",
    "“%@” makes its anisette data with Apple's Android library, and Apple now refuses to finish signing in through those servers (error -80046), after your password and code. In Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "«%@» создаёт данные anisette с помощью библиотеки Apple для Android, а через такие серверы Apple теперь не даёт завершить вход (ошибка -80046) даже после пароля и кода. В «Настройки» › «Сервер anisette» выберите «Авто» или сервер на Mac, например «SideStore (New)».",
    "Apple refused to finish signing in (error -80046), even through a Mac anisette server, the kind it still accepted. Try again later, or check for a SideInstaller update.":
        "Apple отказалась завершить вход (ошибка -80046) даже через сервер anisette на Mac, а такие она ещё принимала. Повторите попытку позже или проверьте, нет ли обновления SideInstaller.",
    "Apple refused to finish signing in through “%@” (error -80046). It now only accepts sign-ins through anisette servers on its macOS library: in Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "Apple отказалась завершить вход через «%@» (ошибка -80046). Теперь она принимает вход только через серверы anisette с её библиотекой для macOS: в «Настройки» › «Сервер anisette» выберите «Авто» или сервер на Mac, например «SideStore (New)».",
    "Apple won't send a code by text or call to this sign-in, so it was sent to your Apple devices.":
        "Apple не отправляет для этого входа код в сообщении или по звонку, поэтому он отправлен на ваши устройства Apple.",
    "Apple didn't confirm sending a code to your Apple devices. If one arrived, enter it; if not, try another way.":
        "Apple не подтвердила отправку кода на ваши устройства Apple. Если код пришёл, введите его; если нет, попробуйте другой способ.",
    "SideInstaller can't reach Apple's sign-in server (gsa.apple.com), though this iPhone has an internet connection. Something is blocking it: a firewall, a DNS filter or ad blocker, Screen Time content restrictions, or another VPN app. Turn it off or try another network, then try again.":
        "SideInstaller не может связаться с сервером входа Apple (gsa.apple.com), хотя у этого iPhone есть интернет. Что-то его блокирует: брандмауэр, фильтр DNS или блокировщик рекламы, ограничения контента в Экранном времени либо другое VPN-приложение. Отключите это или смените сеть и повторите попытку.",
    "SideInstaller can't reach Apple: Cellular Data is turned off for it. Turn SideInstaller on in Settings › Cellular, or join a Wi-Fi network with internet access, then try again.":
        "SideInstaller не может связаться с Apple: для него выключены сотовые данные. Включите SideInstaller в «Настройки» › «Сотовая связь» или подключитесь к сети Wi-Fi с доступом в интернет и повторите попытку.",
    "SideInstaller can't reach Apple: iOS isn't letting it use Wi-Fi. In Settings › Apps › SideInstaller › Wireless Data, choose WLAN & Cellular Data, then try again.":
        "SideInstaller не может связаться с Apple: iOS не разрешает ему использовать Wi-Fi. В «Настройки» › «Приложения» › «SideInstaller» › «Беспроводные данные» выберите «WLAN и сотовые данные» и повторите попытку.",
    "SideInstaller can't reach Apple: a VPN set to carry all traffic is disconnected, so iOS is holding traffic back. Reconnect it, or turn off its kill switch or Connect On Demand, then try again.":
        "SideInstaller не может связаться с Apple: VPN, через который должен идти весь трафик, отключён, поэтому iOS удерживает трафик. Подключите его снова либо выключите в нём блокировку без VPN или подключение по запросу и повторите попытку.",
    "SideInstaller can't reach Apple: this iPhone has no internet connection. Connect to Wi-Fi or turn on cellular data, then try again.":
        "SideInstaller не может связаться с Apple: у этого iPhone нет интернета. Подключитесь к Wi-Fi или включите сотовые данные и повторите попытку.",
    "Apple is temporarily limiting sign-ins for this Apple ID or network (HTTP 429). Trying other servers won't help, and every attempt can extend the wait, so leave it a while before signing in again.":
        "Apple временно ограничила вход для этого Apple ID или этой сети (HTTP 429). Другие серверы не помогут, а каждая попытка может продлить ожидание, поэтому подождите, прежде чем входить снова.",
    "Apple turned this sign-in down before checking the password (error -20970). Check that the Apple ID's email address has no typo. If it's right, the cause is most likely on Apple's side: a new password or more attempts won't help, and too many attempts can lock the account. Try again later.":
        "Apple отклонила вход, не проверив пароль (ошибка -20970). Проверьте, нет ли опечатки в адресе эл. почты Apple ID. Если он верный, причина, скорее всего, на стороне Apple: новый пароль и повторные попытки не помогут, а из-за слишком частых попыток аккаунт могут заблокировать. Повторите попытку позже.",
    "If you're sure the password is right, Apple may be limiting sign-in attempts: wait a while before trying again.":
        "Если вы уверены в пароле, возможно, Apple ограничивает попытки входа: подождите немного, прежде чем пробовать снова.",
    "Apple has locked this Apple Account for security reasons (error -20209), so every sign-in fails until it's unlocked. Reset its password at iforgot.apple.com, then sign in again with the new password.":
        "Apple заблокировала этот Аккаунт Apple из соображений безопасности (ошибка -20209), поэтому войти нельзя, пока он не разблокирован. Сбросьте пароль на iforgot.apple.com и войдите с новым.",
    "the anisette server": "сервер anisette",
    "all %d anisette servers": "все серверы anisette (%d)",
    "%d anisette servers (%d skipped)": "серверы anisette: %d (пропущено: %d)",
    "Not signed in.": "Вход не выполнен.",
    "No SideStore IPA downloaded.": "IPA SideStore не загружен.",
    "Signing failed: %@": "Не удалось подписать: %@",
    "SideInstaller lost the connection to Apple while signing the app. Nothing is wrong with the app or your Apple ID: check the internet connection, then try again. On mobile data, Wi-Fi is more reliable.":
        "SideInstaller потерял связь с Apple, пока подписывал приложение. С приложением и Apple ID всё в порядке: проверьте подключение к интернету и повторите попытку. Wi-Fi надёжнее сотовых данных.",
    "No signed bundle to install.": "Нет подписанного пакета для установки.",
    "Device link dropped — reconnect.": "Соединение с устройством прервано. Подключитесь снова.",
    "Pairing didn't finish — no pairing file yet.":
        "Сопряжение не завершено, файла сопряжения ещё нет.",
    "Pairing file missing — pairing must run first.":
        "Нет файла сопряжения: сначала нужно выполнить сопряжение.",
    "Pairing file missing — generate it first.": "Нет файла сопряжения. Сначала создайте его.",
    "No pairing file yet — tap “Generate pairing file” first.":
        "Файла сопряжения ещё нет. Сначала нажмите «Создать файл сопряжения».",
    "%@ isn't installed yet — install must run first.":
        "%@ ещё не установлено: сначала нужна установка.",
    "%@ isn't a valid IPA — the download it came from probably returned an error page, or the copy stopped partway. Replace it and tap Install again.":
        "%@ — неправильный IPA. Вероятно, вместо него загрузилась страница с ошибкой или копирование прервалось. Замените файл и снова нажмите «Установить».",
    "%@ isn't an IPA. Pick the .ipa file itself — if it looks right, the download may have saved an error page instead, or stopped partway.":
        "%@ — не IPA. Выберите сам файл .ipa. Если это он, возможно, при загрузке сохранилась страница с ошибкой или загрузка прервалась.",
    "No IPA imported yet. Tap “Import .ipa” and pick one.":
        "IPA ещё не импортирован. Нажмите «Импортировать .ipa» и выберите файл.",
    "Couldn't import %@: %@": "Не удалось импортировать %@: %@",
    "That isn't a link SideInstaller can download. Paste the whole https:// address the .ipa downloads from.":
        "Эту ссылку SideInstaller загрузить не может. Вставьте полный адрес https://, откуда загружается .ipa.",
    "That link didn't return an IPA. It has to download the file itself — a page that only links to the .ipa, or one that asks you to sign in first, arrives here as a web page.":
        "По этой ссылке пришёл не IPA. Ссылка должна загружать сам файл: страница, которая лишь ведёт к .ipa или сначала просит войти, приходит сюда как веб-страница.",
    "Couldn't download that link: %@": "Не удалось загрузить по этой ссылке: %@",
    "there's nothing to download for a custom IPA — import one first":
        "для своего IPA загружать нечего: сначала импортируйте его",
    "your app": "ваше приложение",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists, or that a request for one is still pending (error 7460). SideInstaller couldn't reuse the certificate that's already there, so it stopped instead of replacing it. See the steps above.":
        "Apple не выдаёт сертификат подписи этому Apple ID: по её данным, он уже есть или запрос ещё обрабатывается (ошибка 7460). SideInstaller не смог использовать имеющийся сертификат и остановился, вместо того чтобы заменить его. Смотрите шаги выше.",
    " (UDID %@)": " (UDID %@)",
    "Couldn't register this iPhone%@ with your Apple ID's developer team, so Apple won't issue a provisioning profile. %@ — see the steps above.":
        "Не удалось зарегистрировать этот iPhone%@ в команде разработчиков вашего Apple ID, поэтому Apple не выдаст профиль обеспечения. %@. Смотрите шаги выше.",
    "Then come back here — this continues automatically.":
        "Затем вернитесь сюда — всё продолжится само.",
    "Import an .ipa first": "Сначала импортируйте .ipa",
    "Tap “Import .ipa” above and pick the file — it can live anywhere the Files app can reach, including iCloud Drive or a USB drive.":
        "Нажмите выше «Импортировать .ipa» и выберите файл. Он может лежать везде, куда есть доступ у приложения «Файлы», в том числе в iCloud Drive и на USB-накопителе.",
    "Or paste a direct download link under that button, and SideInstaller fetches the .ipa itself.":
        "Или вставьте под этой кнопкой прямую ссылку на загрузку, и SideInstaller сам загрузит .ipa.",
    "Or open the Files app, press and hold the .ipa, tap Share, and pick SideInstaller — that hands the file over without the picker.":
        "Или откройте приложение «Файлы», нажмите и удерживайте .ipa, нажмите «Поделиться» и выберите SideInstaller: файл передастся сразу, без окна выбора.",
    "Or copy it into Files › On My iPhone › SideInstaller, where SideInstaller also finds it.":
        "Или скопируйте файл в «Файлы» › «На iPhone» › SideInstaller: там SideInstaller его тоже найдёт.",
    "This is the way in where GitHub is blocked: fetch the IPA on any device, bring it over, and install it here.":
        "Так можно и там, где GitHub заблокирован: загрузите IPA на любом устройстве, перенесите сюда и установите здесь.",
    "Bring the .ipa yourself": "Загрузите .ipa сами",
    "%@ can't be downloaded while its GitHub repository is offline. The other apps still install as usual.":
        "%@ нельзя загрузить, пока его репозиторий на GitHub недоступен. Остальные приложения устанавливаются как обычно.",
    "To install it anyway, get its .ipa from somewhere you trust, name it %@, and copy it into Files › On My iPhone › SideInstaller.":
        "Чтобы всё же установить, возьмите его .ipa там, чему доверяете, назовите файл %@ и скопируйте в «Файлы» › «На iPhone» › SideInstaller.",
    "Then tap Install again — SideInstaller uses your file instead of downloading one.":
        "Затем снова нажмите «Установить»: SideInstaller возьмёт ваш файл, а не будет загружать свой.",
    "Tap “Get the .ipa” below and save the file, or download it on another device and bring it over.":
        "Нажмите ниже «Получить .ipa» и сохраните файл либо загрузите его на другом устройстве и перенесите сюда.",
    "Back in SideInstaller, pick Custom .ipa under Install, tap “Import .ipa” and choose the file. SideInstaller recognizes %@ and sets it up just like its own download.":
        "Вернитесь в SideInstaller, выберите «Свой .ipa» в разделе «Установить», нажмите «Импортировать .ipa» и выберите файл. SideInstaller узнает %@ и настроит так же, как собственную загрузку.",
    "Get the .ipa": "Получить .ipa",
    "That code didn't match": "Код не подошёл",
    "Tap “Pair with SideInstaller” again for a new code.":
        "Чтобы получить новый код, снова нажмите «Создать пару с SideInstaller».",
    "In Settings, tap “Pair with SideInstaller” again.":
        "В Настройках снова нажмите «Создать пару с SideInstaller».",
    "Type the new 6-digit code SideInstaller shows you. It isn’t your iPhone’s passcode, and the old code no longer works.":
        "Введите новый 6-значный код, который показывает SideInstaller. Это не код-пароль iPhone, а старый код больше не действует.",
    "Pair this iPhone in Settings": "Выполните сопряжение этого iPhone в Настройках",
    "Open the Settings app, then go to Privacy & Security › Developer Mode.":
        "Откройте Настройки и перейдите в «Конфиденциальность и безопасность» › «Режим разработчика».",
    "Tap “Pair with SideInstaller”.": "Нажмите «Создать пару с SideInstaller».",
    "Enter your iPhone’s passcode if it asks for it.":
        "Введите код-пароль iPhone, если он потребуется.",
    "Come back to SideInstaller, read the code it shows you, then type that same code into the prompt in Settings.":
        "Вернитесь в SideInstaller, посмотрите код и введите его в окне в Настройках.",
    "Type the code that appears at the top of the screen into the prompt in Settings. If none appears, come back to SideInstaller to read it.":
        "Введите код, который появится вверху экрана, в окне в Настройках. Если он не появился, вернитесь в SideInstaller, чтобы его посмотреть.",
    "Allow notifications when SideInstaller asks: that's how the pairing code reaches you in Settings.":
        "Разрешите уведомления, когда SideInstaller попросит: так код сопряжения придёт, пока вы в Настройках.",

    // The pairing Live Activity
    "Privacy & Security › Developer Mode › Pair with SideInstaller":
        "«Конфиденциальность и безопасность» › «Режим разработчика» › «Создать пару с SideInstaller»",
    "Paired": "Сопряжено",
    "Tap to return to SideInstaller.": "Нажмите, чтобы вернуться в SideInstaller.",

    // The install's progress outside the app
    "Installing %@": "Установка %@",
    "Paused": "Пауза",
    "Open SideInstaller to finish the install.":
        "Откройте SideInstaller, чтобы завершить установку.",
    "Check the App IDs it needs, then tap Install.":
        "Проверьте, сколько App ID нужно приложению, и нажмите «Установить».",
    "Tap Trust": "Нажмите «Доверять»",
    "Unlock this iPhone and tap Trust when it asks.":
        "Разблокируйте этот iPhone и нажмите «Доверять», когда он спросит.",

    "A signing certificate already exists": "Сертификат подписи уже существует",
    "Apple returned error 7460: this Apple ID already has an iOS development certificate, or a request for one is still pending.":
        "Apple вернула ошибку 7460: у этого Apple ID уже есть сертификат разработки для iOS или запрос на него ещё обрабатывается.",
    "SideInstaller couldn't reuse it. That happens when the certificate was issued somewhere else — AltStore, SideStore, Sideloadly or Xcode on another device — so the private key it needs isn't on this iPhone.":
        "SideInstaller не смог его использовать. Так бывает, когда сертификат выдан в другом месте (AltStore, SideStore, Sideloadly или Xcode на другом устройстве) и его закрытого ключа нет на этом iPhone.",
    "Use “Revoke and retry” above, or open Certificates in the Tools tab, tap “Load certificates”, and revoke it there.":
        "Нажмите выше «Отозвать и повторить» или откройте «Сертификаты» на вкладке «Инструменты», нажмите «Загрузить сертификаты» и отзовите его там.",
    "Revoking is permanent: every app already signed with that certificate stops launching, on every device.":
        "Отзыв необратим: все приложения, уже подписанные этим сертификатом, перестанут запускаться на всех устройствах.",
    "Alternatively, sign in with a different (or spare) Apple ID above, then tap Install again.":
        "Можно также войти выше с другим (или запасным) Apple ID и снова нажать «Установить».",

    // MARK: - Guide cards

    // Guide: reset a locked Apple Account

    "Reset your Apple Account password": "Сбросьте пароль Аккаунта Apple",
    "Apple has locked this Apple Account for security reasons, often after too many sign-in attempts. Every sign-in fails until it's unlocked, so tapping Install again won't help yet.":
        "Apple заблокировала этот Аккаунт Apple из соображений безопасности, часто так бывает после слишком многих попыток входа. Войти нельзя, пока он не разблокирован, поэтому снова нажимать «Установить» пока бесполезно.",
    "Open iForgot, enter this Apple Account's email, and follow Apple's steps to unlock it and reset its password.":
        "Откройте iForgot, введите эл. почту этого Аккаунта Apple и следуйте указаниям Apple, чтобы разблокировать его и сбросить пароль.",
    "Back in SideInstaller, open Settings › Account, swipe left on this Apple ID, tap Edit, and enter the new password.":
        "Вернитесь в SideInstaller, откройте «Настройки» › «Аккаунт», смахните этот Apple ID влево, нажмите «Изменить» и введите новый пароль.",
    "Then tap Install again.": "Затем снова нажмите «Установить».",
    "Open iForgot": "Открыть iForgot",
    "Apple won't let this Apple Account use developer services because of its owner's age (error 1102). Sign in with an adult's Apple Account instead.":
        "Apple не разрешает этому Аккаунту Apple пользоваться сервисами для разработчиков из-за возраста владельца (ошибка 1102). Войдите с Аккаунтом Apple взрослого.",
    "This Apple ID has no App IDs left (error 9120). A free Apple ID can register 10 a week, and each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "У этого Apple ID не осталось App ID (ошибка 9120). Бесплатный Apple ID может регистрировать 10 в неделю, и каждый учитывается 7 дней, поэтому подождите, пока срок некоторых истечёт, или войдите с другим Apple ID.",
    "This iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. Delete one of them, then try again.":
        "На этом iPhone уже есть три приложения, подписанные бесплатным Apple ID. Больше iOS не разрешает, считая и просроченные. Удалите одно из них и повторите попытку.",
    "This Apple Account can't sign apps": "Этот Аккаунт Apple не может подписывать приложения",
    "Apple only lets adults use the developer services SideInstaller signs apps with, and it reports that this Apple Account belongs to someone younger (error 1102).":
        "Apple разрешает пользоваться сервисами для разработчиков, которыми SideInstaller подписывает приложения, только взрослым, а по её данным этот Аккаунт Apple принадлежит человеку младше (ошибка 1102).",
    "Sign in with an adult's Apple Account instead: open Settings › Account and add it there.":
        "Войдите с Аккаунтом Apple взрослого: откройте «Настройки» › «Аккаунт» и добавьте его там.",
    "Apple won't let this Apple Account use developer services until its email address is verified (error 2160). Verify it at account.apple.com, then try again.":
        "Apple не разрешает этому Аккаунту Apple пользоваться сервисами для разработчиков, пока не подтверждён адрес эл. почты (ошибка 2160). Подтвердите его на account.apple.com и повторите попытку.",
    "Verify your Apple Account's email": "Подтвердите эл. почту Аккаунта Apple",
    "Apple won't let this Apple Account sign apps until its email address is verified (error 2160). Signing in again or through another anisette server won't change that.":
        "Apple не разрешает этому Аккаунту Apple подписывать приложения, пока не подтверждён адрес эл. почты (ошибка 2160). Повторный вход или другой сервер anisette этого не изменит.",
    "Sign in at account.apple.com with this Apple Account and verify its email address when Apple asks. Apple sends the code or link to that address, so check its spam folder too.":
        "Войдите на account.apple.com с этим Аккаунтом Apple и подтвердите адрес эл. почты, когда Apple попросит. Код или ссылка придёт на этот адрес, поэтому проверьте и папку со спамом.",
    "Open Apple Account": "Открыть Аккаунт Apple",
    "No App IDs left this week": "На этой неделе App ID не осталось",
    "Every app SideInstaller signs needs an App ID, which its extensions share. A free Apple ID can register 10 a week, and each one counts for 7 days.":
        "Каждому приложению, которое подписывает SideInstaller, нужен App ID; его используют и расширения. Бесплатный Apple ID может регистрировать 10 в неделю, и каждый учитывается 7 дней.",
    "They can't be deleted sooner. Wait until some expire, then tap Install again.":
        "Удалить их раньше нельзя. Подождите, пока срок некоторых истечёт, и снова нажмите «Установить».",
    "Or sign in with a different (or spare) Apple ID in Settings › Account, then tap Install again.":
        "Или войдите с другим (или запасным) Apple ID в «Настройки» › «Аккаунт» и снова нажмите «Установить».",
    "Three sideloaded apps already": "Уже три сторонних приложения",
    "iOS allows three apps signed with a free Apple ID on an iPhone at a time, and it refused a fourth.":
        "iOS разрешает держать на iPhone три приложения, подписанных бесплатным Apple ID, и отказала в четвёртом.",
    "Expired apps count too. Delete one you no longer need from the Home Screen.":
        "Просроченные тоже считаются. Удалите ненужное с экрана «Домой».",
    "Not on the Home Screen? Tools › Sideloaded apps lists them all. Delete it from the App Library, or in Settings › General › iPhone Storage.":
        "Нет на экране «Домой»? Все они есть в «Инструменты» › «Сторонние приложения». Удалите приложение из библиотеки приложений или в «Настройки» › «Основные» › «Хранилище iPhone».",

    // Guide: import a pairing file

    "Import a pairing file": "Импортируйте файл сопряжения",
    "iOS %@ is the first version an iPhone can pair with itself on. On this one the pairing file has to be made on a computer.":
        "iOS %@ — первая версия, в которой iPhone может выполнить сопряжение с самим собой. Для этого iPhone файл сопряжения нужно создать на компьютере.",
    "On a Mac, Windows PC or Linux box, plug this iPhone in, trust the computer, and run jitterbugpair (or “pymobiledevice3 lockdown pair”).":
        "На компьютере с macOS, Windows или Linux подключите этот iPhone, подтвердите доверие к компьютеру и запустите jitterbugpair (или «pymobiledevice3 lockdown pair»).",
    "Send the file it writes — a .mobiledevicepairing or .plist — to this iPhone, by AirDrop, iCloud Drive or a cable.":
        "Отправьте созданный файл (.mobiledevicepairing или .plist) на этот iPhone через AirDrop, iCloud Drive или по кабелю.",
    "Come back here, tap “Import pairing file”, and pick it. Everything after that works as it does on iOS %@.":
        "Вернитесь сюда, нажмите «Импортировать файл сопряжения» и выберите его. Дальше всё работает как на iOS %@.",
    "Get jitterbugpair": "Загрузить jitterbugpair",
    "Get idevice_pair": "Загрузить idevice_pair",
    "Make a remote pairing file": "Создайте файл удалённого сопряжения",
    "Come back here, tap “Replace” on the Pairing file card, and pick it.":
        "Вернитесь сюда, нажмите «Заменить» на карточке «Файл сопряжения» и выберите его.",
    "On a Mac, Windows PC or Linux box, open idevice_pair, plug this iPhone in, and tap Trust if it asks. Pick it, choose “Remote pairing”, click “Create”, and keep this iPhone unlocked until it's done.":
        "На компьютере с macOS, Windows или Linux откройте idevice_pair, подключите этот iPhone и нажмите «Доверять», если он спросит. Выберите его, затем «Remote pairing», нажмите «Create» и не блокируйте iPhone, пока всё не закончится.",
    "Click “Save to file…” and send the file to this iPhone, by AirDrop, iCloud Drive or a cable. A pairing file exported from iLoader works too.":
        "Нажмите «Save to file…» и отправьте файл на этот iPhone через AirDrop, iCloud Drive или по кабелю. Файл сопряжения из iLoader тоже подойдёт.",

    // MARK: - Revoke-and-retry (Apple error 7460)

    "A certificate already exists": "Сертификат уже существует",
    "Apple won't issue a second signing certificate for this Apple ID. Revoking the one it already has lets the install continue — but it can't be undone.":
        "Apple не выдаёт этому Apple ID второй сертификат подписи. Если отозвать имеющийся, установка продолжится, но отменить это нельзя.",
    "Loading certificates": "Загрузка сертификатов",
    "Revoke and retry": "Отозвать и повторить",
    "Which certificate should be revoked?": "Какой сертификат отозвать?",
    "Apple reports a certificate on this Apple ID, but none came back in the list. It may be a request that's still pending — wait a few minutes and tap Install again.":
        "Apple сообщает, что у этого Apple ID есть сертификат, но список пуст. Возможно, запрос ещё обрабатывается. Подождите несколько минут и снова нажмите «Установить».",
    "Every app already signed with the certificate you pick will stop launching, on every device — including apps installed by AltStore, SideStore, or a computer. This can't be undone. The install retries straight afterwards.":
        "Все приложения, уже подписанные выбранным сертификатом, перестанут запускаться на всех устройствах, в том числе установленные через AltStore, SideStore или компьютер. Отменить это нельзя. Сразу после этого установка начнётся снова.",
    " (expired)": " (истёк)",
    " (signed SideInstaller)": " (подписан им SideInstaller)",
    "Revoking the certificate SideInstaller itself is signed with stops it from opening too, until it's installed again.":
        "Если отозвать сертификат, которым подписан сам SideInstaller, он тоже перестанет открываться, пока его не установят заново.",

    "Couldn't register this device": "Не удалось зарегистрировать это устройство",
    "Your Apple ID has hit its limit of registered devices. Free accounts can only register a handful of devices per year and can't remove old ones until the year resets.":
        "Ваш Apple ID достиг предела зарегистрированных устройств. Бесплатный аккаунт может регистрировать лишь несколько устройств в год и не может удалить старые, пока год не закончится.",
    "Easiest fix: put a different (or spare) Apple ID in the fields above, then tap Install again.":
        "Проще всего ввести в полях выше другой (или запасной) Apple ID и снова нажать «Установить».",
    "SideInstaller couldn't add this iPhone to your Apple ID's developer team automatically. Tapping Install again often works — Apple's developer service is sometimes briefly unavailable.":
        "SideInstaller не смог автоматически добавить этот iPhone в команду разработчиков вашего Apple ID. Часто помогает снова нажать «Установить»: сервис Apple для разработчиков иногда ненадолго недоступен.",
    "If it keeps failing, add the device by hand. Its UDID is:":
        "Если ошибка повторяется, добавьте устройство вручную. Его UDID:",
    "Paste that into the “Register a Device” form in the Apple Developer portal (this requires a paid Apple Developer account), then tap Install again.":
        "Вставьте его в форму «Register a Device» на портале Apple Developer (для этого нужен платный аккаунт Apple Developer) и снова нажмите «Установить».",
    "Open device list": "Открыть список устройств",

    "Last step: trust %@": "Последний шаг: доверие к %@",
    "Open Settings › General › VPN & Device Management.":
        "Откройте «Настройки» › «Основные» › «VPN и управление устройством».",
    "Tap your Apple ID under “Developer App”, then tap Trust.":
        "Нажмите свой Apple ID в разделе «Приложение разработчика», затем «Доверять».",
    "Open %@ from your Home Screen — you're done.": "Откройте %@ с экрана «Домой». Всё готово.",

    "Import the certificate into LiveContainer": "Импортируйте сертификат в LiveContainer",
    "Open LiveContainer from your Home Screen.": "Откройте LiveContainer с экрана «Домой».",
    "Tap the Settings tab.": "Нажмите вкладку Settings.",
    "Tap “Import Certificate From SideStore”.": "Нажмите «Import Certificate From SideStore».",
    "Wrong device IP": "Неверный IP устройства",
    "If you changed LocalDevVPN's addresses, copy its Device IP here — including the /32, if it shows one.":
        "Если вы меняли адреса в LocalDevVPN, скопируйте сюда его IP устройства, вместе с /32, если он там есть.",

    // MARK: - About

    "About": "О приложении",
    "Version %@ (%@)": "Версия %@ (%@)",
    "SideInstaller installs SideStore and LiveContainer straight onto your iPhone, with no PC involved.":
        "SideInstaller устанавливает SideStore и LiveContainer прямо на iPhone, без компьютера.",

    "Links": "Ссылки",
    "Source code": "Исходный код",
    "Support the project": "Поддержать проект",
    "Crypto": "Криптовалюта",
    "Donation wallets for Bitcoin, Ethereum and Solana.":
        "Кошельки для пожертвований в Bitcoin, Ethereum и Solana.",
    "Crypto donations": "Пожертвования в криптовалюте",
    "Donations are entirely optional. They don't buy anything, unlock any feature or get you anything in return; they're just a way to say thanks if SideInstaller has helped you.":
        "Пожертвования полностью добровольны. Они ничего не покупают, не открывают функций и ничего не дают взамен; это просто способ сказать спасибо, если SideInstaller вам помог.",
    "Coin": "Монета",
    "Network: %@": "Сеть: %@",
    "QR code for the %@ address": "QR-код адреса %@",
    "Copied": "Скопировано",
    "Send each coin only on the network shown. Crypto sent on another network can't be recovered.":
        "Отправляйте каждую монету только в указанной сети. Криптовалюту, отправленную в другой сети, вернуть нельзя.",

    "Developers": "Разработчики",
    "Special thanks": "Особая благодарность",
    "For idevice, the library SideInstaller talks to your iPhone through. None of this exists without it.":
        "За idevice — библиотеку, через которую SideInstaller общается с iPhone. Без неё ничего этого бы не было.",
    "For the support, and for spotting the bugs that got fixed because of it.":
        "За поддержку и за найденные ошибки, которые благодаря этому исправлены.",
    "For the Japanese translation.": "За перевод на японский.",
    "For the Korean translation.": "За перевод на корейский.",
    "For the Turkish translation.": "За перевод на турецкий.",

    "Built with": "Создано с помощью",
    "The open source work this app is built on:":
        "Проекты с открытым кодом, на которых построено приложение:",
    "Pairing, the tunnel and the install itself. By jkcoxson, MIT.":
        "Сопряжение, туннель и сама установка. Автор: jkcoxson, MIT.",
    "Apple ID sign in, certificates and signing on the device. By nab138, MIT.":
        "Вход в Apple ID, сертификаты и подпись на устройстве. Автор: nab138, MIT.",
    "The code signer isideload uses for each app. By Dadoum, LGPL-2.1.":
        "Средство подписи, которое isideload использует для каждого приложения. Автор: Dadoum, LGPL-2.1.",
    "The sideloading app this installs for you.":
        "Магазин сторонних приложений, который будет установлен.",
    "Runs sideloaded apps without spending an app slot on each one.":
        "Запускает сторонние приложения, не занимая место под каждое.",
    "The developer disk image location spoofing mounts. Mirrored by doronz88.":
        "Образ диска разработчика, который нужен для подмены геопозиции. Зеркало: doronz88.",


    // MARK: - Madeira

    "%@ needs iOS %@ or later. This iPhone runs iOS %@.":
        "Для %@ нужна iOS %@ или новее. На этом iPhone установлена iOS %@.",
    "%@ needs iOS %@ or later. Their iPhone runs iOS %@.":
        "Для %@ нужна iOS %@ или новее. На другом iPhone установлена iOS %@.",
    "Open Madeira from your Home Screen.": "Откройте Madeira с экрана «Домой».",
    "In its setup, under “Set up JIT”, pick “In-app with pairing file”: SideInstaller already put the file there, so tap “Continue”.":
        "При настройке в разделе «Set up JIT» выберите «In-app with pairing file»: SideInstaller уже поместил туда файл, поэтому нажмите «Continue».",
    "In its setup, under “Set up JIT”, pick how this iPhone gets JIT.":
        "При настройке в разделе «Set up JIT» выберите, как этот iPhone получает JIT.",
    "Its signing lasts 7 days. Before they run out, refresh it here under Tools › Sideloaded apps.":
        "Подпись действует 7 дней. Пока они не закончились, продлите приложение здесь: «Инструменты» › «Сторонние приложения».",
    "This pairing file has no RPPairing record, the only kind %@ reads.":
        "В этом файле сопряжения нет записи RPPairing, а %@ читает только её.",
    "Runs Windows PC games on your iPhone. By Will Faust, GPL-3.0.":
        "Запускает на iPhone игры для Windows. Автор: Will Faust, GPL-3.0.",

    // MARK: - App ID cost

    "App IDs for this app": "App ID для этого приложения",
    "Cost": "Нужно",
    "Left now": "Осталось сейчас",
    "Left after": "Останется",
    "New App IDs": "Новые App ID",
    "This Apple ID doesn't have enough App IDs left: this app needs %d, and %d are left. Each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "У этого Apple ID осталось мало App ID: приложению нужно %d, а есть %d. Каждый учитывается 7 дней, поэтому подождите, пока срок некоторых истечёт, или войдите с другим Apple ID.",
    "The next one frees up on %@.": "Следующий освободится %@.",
    "Your Apple ID already has every App ID this app needs, so installing it uses none.":
        "У вашего Apple ID уже есть все App ID, нужные приложению, поэтому установка не займёт новых.",
    "Signing registers one App ID for the app, and its extensions share it. It counts for 7 days.":
        "При подписи регистрируется один App ID для приложения, его используют и расширения. Он учитывается 7 дней.",
    "This Apple ID can register %d a week.": "Этот Apple ID может регистрировать %d в неделю.",

    // MARK: - Links (sideinstaller://install, sideinstaller://pairingFile)

    "Install from a link?": "Установить по ссылке?",
    "Download and install": "Загрузить и установить",
    "SideInstaller will download this .ipa, then sign it with your Apple ID and install it. Only go ahead if you trust where the link came from.":
        "SideInstaller загрузит этот .ipa, подпишет его вашим Apple ID и установит. Продолжайте, только если доверяете источнику ссылки.",
    "It replaces %@, the custom .ipa you have now.": "Заменит %@ — ваш текущий собственный .ipa.",
    "Use SideStore's pairing file?": "Взять файл сопряжения SideStore?",
    "Import this pairing file?": "Импортировать этот файл сопряжения?",
    "Import": "Импортировать",
    "SideStore sent back the pairing file it has. SideInstaller will connect to this iPhone with it.":
        "SideStore отправил свой файл сопряжения. SideInstaller будет подключаться с ним к этому iPhone.",
    "A link sent SideInstaller a pairing file. Only import it if you asked for one: SideInstaller will connect to this iPhone with it.":
        "По ссылке SideInstaller получил файл сопряжения. Импортируйте его, только если сами его запросили: SideInstaller будет подключаться с ним к этому iPhone.",
    "It replaces %@.": "Заменит %@.",
    "It replaces the pairing file in use now.":
        "Заменит файл сопряжения, который используется сейчас.",
    "Get it from SideStore": "Взять из SideStore",
    "SideStore opens and sends back the pairing file it has.":
        "Откроется SideStore и отправит обратно свой файл сопряжения.",
    "SideStore isn't installed on this iPhone, so there's no pairing file to get from it.":
        "SideStore не установлен на этом iPhone, поэтому взять у него файл сопряжения нельзя.",
    "SideInstaller takes the pairing file LiveContainer's built-in SideStore has.":
        "SideInstaller возьмёт файл сопряжения у SideStore, встроенного в LiveContainer.",
    "This is the pairing file LiveContainer's built-in SideStore has. SideInstaller will connect to this iPhone with it.":
        "Это файл сопряжения из SideStore, встроенного в LiveContainer. SideInstaller будет подключаться с ним к этому iPhone.",
    "In LiveContainer's Multitask Mode, SideInstaller can't open the built-in SideStore's files. Open SideInstaller in LiveContainer without Multitask Mode, then try again, or tap “Import pairing file” and pick the file your computer made.":
        "В режиме многозадачности LiveContainer SideInstaller не может открыть файлы встроенного SideStore. Откройте SideInstaller в LiveContainer без этого режима и повторите попытку либо нажмите «Импортировать файл сопряжения» и выберите файл, созданный на компьютере.",
    "Inside LiveContainer, SideStore can't send its pairing file back to SideInstaller, and LiveContainer's built-in SideStore has none that SideInstaller can use. Tap “Import pairing file” and pick the file your computer made, or import one into SideStore first, then try again here.":
        "Внутри LiveContainer приложение SideStore не может отправить файл сопряжения в SideInstaller, а у встроенного в LiveContainer SideStore нет файла, который подошёл бы SideInstaller. Нажмите «Импортировать файл сопряжения» и выберите файл, созданный на компьютере, либо сначала импортируйте файл в SideStore и повторите попытку здесь.",
    "That install link has no .ipa in it. It needs ?url= followed by the https:// address the .ipa downloads from.":
        "В этой ссылке на установку нет .ipa. Нужен параметр ?url= с адресом https://, откуда загружается .ipa.",
    "That link was meant to carry a pairing file, but what it holds can't be read.":
        "В этой ссылке должен быть файл сопряжения, но прочитать её содержимое нельзя.",
    "That link carries a file, but it isn't a pairing file.":
        "В этой ссылке есть файл, но это не файл сопряжения.",

    // MARK: - Report a problem

    "Report a problem": "Сообщить о проблеме",
    "Report this problem": "Сообщить об этой проблеме",
    "Opens a GitHub issue with this app's details, its log and crash logs.":
        "Открывает обращение на GitHub со сведениями о приложении, его журналом и журналами сбоев.",
    "What happened?": "Что случилось?",
    "What were you doing, and what went wrong?": "Что вы делали и что пошло не так?",
    "Say what you tapped, what you expected and what happened instead. English is best, but any language is fine.":
        "Напишите, что вы нажали, чего ожидали и что произошло. Лучше на английском, но подойдёт любой язык.",
    "Included": "Прилагается",
    "Device": "Устройство",
    "App": "Приложение",
    "Stopped at": "Остановлено на",
    "not connected": "нет подключения",
    "none": "нет",
    "made on this iPhone": "создан на этом iPhone",
    "Runs inside LiveContainer": "Работает внутри LiveContainer",
    "on": "вкл.",
    "off": "выкл.",
    "unknown": "неизвестно",
    "yes": "да",
    "no": "нет",
    "latest": "последняя",
    "custom server": "свой сервер",
    "Auto, starts with %@": "Авто, начиная с %@",
    "Error": "Ошибка",
    "Activity log": "Журнал действий",
    "%d lines": "Строк: %d",
    "Your Apple ID, device name, serial numbers and keys are taken out of the log first.":
        "Ваш Apple ID, имя устройства, серийные номера и ключи сначала удаляются из журнала.",
    "Crash logs": "Журналы сбоев",
    "Looking for crash logs …": "Поиск журналов сбоев …",
    "Look for crash logs on this iPhone": "Найти журналы сбоев на этом iPhone",
    "Look again": "Искать снова",
    "No crash logs from SideStore, LiveContainer or Madeira in the last %d days.":
        "За последние дни (%d) журналов сбоев SideStore, LiveContainer и Madeira нет.",
    "Open a GitHub issue": "Создать обращение на GitHub",
    "Share the report": "Поделиться отчётом",
    "Preview the report": "Просмотреть отчёт",
    "Report": "Отчёт",
    "The issue opens filled in. When the log is too long for that, SideInstaller copies it for you to paste at the end of the issue. The whole report is also saved in %@.":
        "Обращение откроется уже заполненным. Если журнал для этого слишком длинный, SideInstaller скопирует его, чтобы вы вставили его в конец обращения. Весь отчёт также сохраняется в %@.",
    "Files › On My iPhone": "Файлы › На iPhone",
    "Copy the full log": "Скопировать полный журнал",
    "Paste the log into the issue": "Вставьте журнал в обращение",
    "Open GitHub": "Открыть GitHub",
    "The full log is too long to fill in, so SideInstaller copied it. On GitHub, tap the end of the text, choose Paste, then submit the issue.":
        "Полный журнал слишком длинный, чтобы вставить его автоматически, поэтому SideInstaller скопировал его. На GitHub нажмите в конце текста, выберите «Вставить» и отправьте обращение.",
    "Describe the problem above first.": "Сначала опишите проблему выше.",
    "Couldn't save the report: %@": "Не удалось сохранить отчёт: %@",

    // MARK: - Official download check

    "Did you download SideInstaller from sideinstaller.net?":
        "Вы загрузили SideInstaller с сайта sideinstaller.net?",
    "SideInstaller is open source, so anyone can publish a modified copy that steals the Apple ID typed into it. Only sideinstaller.net is official.":
        "SideInstaller — приложение с открытым кодом, поэтому кто угодно может выложить изменённую копию, которая крадёт введённый Apple ID. Официальный сайт только один: sideinstaller.net.",
    "Yes, from sideinstaller.net": "Да, с sideinstaller.net",
    "No, or I'm not sure": "Нет, или не уверен(а)",
    "Don't sign in with this copy": "Не входите в этой копии",
    "Copies from anywhere other than sideinstaller.net are unofficial and may have been changed to steal your Apple ID. Delete this one and install SideInstaller from sideinstaller.net, then sign in there.":
        "Копии с любых других сайтов, кроме sideinstaller.net, неофициальные и могли быть изменены, чтобы украсть ваш Apple ID. Удалите эту копию, установите SideInstaller с sideinstaller.net и войдите там.",
    "Open sideinstaller.net": "Открыть sideinstaller.net",
    "Back": "Назад",
    "I understand the risks": "Я понимаю риски",
    "Use an unofficial copy?": "Использовать неофициальную копию?",
    "If this copy was changed, it can send your Apple ID and password to someone else. Continue only if you trust where it came from.":
        "Если копия изменена, она может отправить ваш Apple ID и пароль кому-то другому. Продолжайте, только если доверяете источнику.",

    // MARK: - Side by Side: their address, and the pairing file SideInstaller gets

    "Couldn't reach their iPhone at %@. Check the address (Settings › Wi-Fi › ⓘ on their iPhone), that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "Не удалось связаться с другим iPhone по адресу %@. Проверьте адрес («Настройки» › «Wi-Fi» › ⓘ на том iPhone), что оба iPhone в одной сети Wi-Fi и что для SideInstaller включена «Локальная сеть» в Настройках этого iPhone. В гостевых и общественных сетях устройства часто не видят друг друга.",
    "Their iPhone": "Другой iPhone",
    "They tapped “Don't Trust” on their iPhone. Start again, and have them tap Trust.":
        "На другом iPhone нажали «Не доверять». Начните заново и попросите нажать «Доверять».",
    "Pairs from its Settings": "Сопряжение из его Настроек",
    "Waiting for them to tap Trust…": "Ожидание нажатия «Доверять»…",
    "Tap Trust on their iPhone": "Нажмите «Доверять» на другом iPhone",
    "On their iPhone: Settings › Wi-Fi › ⓘ next to the network, then “IP Address”.":
        "На другом iPhone: «Настройки» › «Wi-Fi» › ⓘ рядом с сетью, затем «IP-адрес».",
    "Unlock their iPhone, then tap Trust in the prompt that comes up.":
        "Разблокируйте другой iPhone и нажмите «Доверять» в появившемся окне.",
    "This iPhone is %@, so theirs will look similar.":
        "У этого iPhone адрес %@, у другого он будет похожим.",
    "“%@” isn't an IPv4 address. It should look like 192.168.1.42.":
        "«%@» — не адрес IPv4. Он должен выглядеть как 192.168.1.42.",
    "Do you have the device's IP?": "У вас есть IP устройства?",
    "Optional": "Необязательно",
    "SideInstaller asks their iPhone to pair directly. Needed below iOS 27.":
        "SideInstaller сам предложит другому iPhone сопряжение. Нужно для iOS ниже 27.",
    "Their iPhone pairs from its own Settings, which needs iOS 27.":
        "Сопряжение начинается в Настройках другого iPhone. Для этого нужна iOS 27.",
    "IP address": "IP-адрес",
    "Their iPhone runs iOS %@. From iOS 26.4 on, SideInstaller can't use the pairing their iPhone gives over Wi-Fi, so it needs a pairing file made on a computer.":
        "На другом iPhone установлена iOS %@. Начиная с iOS 26.4, SideInstaller не может использовать сопряжение, которое iPhone даёт по Wi-Fi, поэтому нужен файл сопряжения, созданный на компьютере.",
    "Open SideInstaller. Its pairing file is already in place.":
        "Откройте SideInstaller. Файл сопряжения уже на месте.",
    "Open SideInstaller and import a pairing file made on a computer.":
        "Откройте SideInstaller и импортируйте файл сопряжения, созданный на компьютере.",
    "%@ is an address this iPhone already holds. Side by Side installs onto someone else's iPhone, so use theirs. To install on this one, use the Install tab.":
        "%@ — адрес самого этого iPhone. Side by Side устанавливает на чужой iPhone, поэтому укажите его адрес. Для установки на этот используйте вкладку «Установить».",
    "Their iPhone runs iOS %@. From iOS 26.4 on, %@ can't use the pairing their iPhone gives over Wi-Fi. iOS 27 pairs from its own Settings instead, which works: update their iPhone, then try again and answer No when asked for its IP.":
        "На другом iPhone установлена iOS %@. Начиная с iOS 26.4, %@ не может использовать сопряжение, которое iPhone даёт по Wi-Fi. В iOS 27 сопряжение начинается в Настройках самого iPhone, и оно работает: обновите тот iPhone, повторите попытку и на вопрос об IP ответьте «Нет».",

    // MARK: - AltStore

    "couldn't reach %@: %@": "не удалось связаться с %@: %@",
    "%@ answered HTTP %d": "%@ отвечает HTTP %d",
    "%@'s list of apps couldn't be read (%@). Something on this network may have replaced it.":
        "не удалось прочитать список приложений %@ (%@). Возможно, его подменило что-то в этой сети.",
    "the %@ that arrived isn't the file %@ lists, so it isn't installed. Try again later.":
        "полученный %@ не совпадает с файлом из списка %@, поэтому он не устанавливается. Повторите попытку позже.",
    "%@ lists no version of %@ that runs on iOS %@.":
        "В %@ нет версии %@, которая работает на iOS %@.",
    "Open AltStore from your Home Screen and sign in with your Apple ID.":
        "Откройте AltStore с экрана «Домой» и войдите с вашим Apple ID.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings. Its pairing file is already in place, so the setup skips pairing.":
        "Чтобы устанавливать и продлевать приложения без компьютера, нажмите «Set up Remote AltServer» в настройках AltStore. Файл сопряжения уже на месте, поэтому сопряжение будет пропущено.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings and follow its steps.":
        "Чтобы устанавливать и продлевать приложения без компьютера, нажмите «Set up Remote AltServer» в настройках AltStore и следуйте указаниям.",
    "Open AltStore and sign in with the same Apple ID.":
        "Откройте AltStore и войдите с тем же Apple ID.",

    // MARK: - Developer team

    "Free · %@": "Бесплатная · %@",
    "Paid · %@": "Платная · %@",
    "This Apple Account is on %d developer teams. Pick the one that signs.":
        "Этот Аккаунт Apple состоит в командах разработчиков: %d. Выберите ту, которая подписывает.",
    "Which Team?": "Какая команда?",
    "Signed this copy of SideInstaller": "Подписала эту копию SideInstaller",
    "A free team's apps last 7 days; a paid team's last a year.":
        "Приложения бесплатной команды работают 7 дней, платной — год.",
    "An app installed with another team isn't replaced: signing it with this one installs a second copy.":
        "Приложение, установленное с другой командой, не заменяется: с подписью этой команды установится вторая копия.",
    "SideInstaller remembers the pick for this Apple ID. To pick again, open Settings › Account, swipe the Apple ID left and tap Team.":
        "SideInstaller запомнит выбор для этого Apple ID. Чтобы выбрать заново, откройте «Настройки» › «Аккаунт», смахните Apple ID влево и нажмите «Команда».",
    "No developer team was picked, so the sign-in stopped.":
        "Команда разработчиков не выбрана, поэтому вход остановлен.",
    "Your Apple Account is on more than one developer team. Open SideInstaller and pick the one that signs.":
        "Ваш Аккаунт Apple состоит в нескольких командах разработчиков. Откройте SideInstaller и выберите ту, которая подписывает.",
    "Pick the team again?": "Выбрать команду заново?",
    "Pick Again": "Выбрать заново",
    "The next sign-in with “%@” asks which developer team signs.":
        "При следующем входе с «%@» появится вопрос, какая команда разработчиков подписывает.",
    // Shortcuts actions (ShortcutsSupport.swift and the *Shortcuts.swift files).
    "%@ can't be refreshed: SideInstaller has no IPA to sign it again from. Refresh it in whatever installed it, or import its .ipa into SideInstaller first.":
        "%@ нельзя продлить: у SideInstaller нет IPA, чтобы подписать приложение заново. Продлите его там, откуда оно установлено, или сначала импортируйте его .ipa в SideInstaller.",
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Install it again from the Install tab, with that IPA or a newer one. It keeps its data.":
        "На этот раз %@ нужно подписать заново, а у SideInstaller нет IPA, из которого установлено приложение. Установите его снова на вкладке «Установить» с этим IPA или более новым. Данные сохранятся.",
    "%@ is installed.": "%@: установлено.",
    "Apple is asking you to finish signing in. Continue in SideInstaller to answer it.":
        "Apple просит вас завершить вход. Продолжите в SideInstaller, чтобы ответить.",
    "LocalDevVPN is connected.": "LocalDevVPN подключён.",
    "LocalDevVPN isn't connected. Continue in SideInstaller to connect it.":
        "LocalDevVPN не подключён. Продолжите в SideInstaller, чтобы подключить его.",
    "No route is playing.": "Маршрут не воспроизводится.",
    "Open SideInstaller and accept its terms first.":
        "Сначала откройте SideInstaller и примите условия.",
    "Hand over SideInstaller's pairing file? Whoever holds it can install apps on this iPhone, read their data and debug them. Only continue if you trust where it's going.":
        "Передать файл сопряжения SideInstaller? Тот, у кого он есть, может устанавливать приложения на этот iPhone, читать их данные и отлаживать их. Продолжайте, только если доверяете получателю.",
    "Pick where the route starts, or set a location first.":
        "Выберите, откуда начинается маршрут, или сначала задайте геопозицию.",
    "Route started: %@, about %@.": "Маршрут начат: %@, примерно %@.",
    "That place has no coordinates. Pick it on the map, or type its address.":
        "У этого места нет координат. Выберите его на карте или введите адрес.",
    "The install didn't start. Open SideInstaller to see why.":
        "Установка не началась. Откройте SideInstaller, чтобы узнать почему.",

    // MARK: - Sources

    "Suggested": "Рекомендуемые",

    "Paste the link of a SideStore or AltStore source, or of a .json source file. Its apps, their updates and release notes show here.":
        "Вставьте ссылку на источник SideStore или AltStore либо на файл источника .json. Здесь появятся его приложения, их обновления и описания версий.",

    "Sources": "Источники",
    "Add a source": "Добавить источник",
    "Add": "Добавить",
    "Apps": "Приложения",
    "Updates": "Обновления",
    "Update": "Обновить",
    "Your sources": "Ваши источники",
    "All sources": "Все источники",
    "Check for updates": "Проверить обновления",
    "Copy link": "Скопировать ссылку",
    "Source options": "Параметры источника",
    "Loading…": "Загрузка…",
    "What's new": "Что нового",
    "Version history": "История версий",
    "This version has no release notes.": "У этой версии нет описания.",
    "%d update": "Обновлений: %d",
    "%d updates": "Обновлений: %d",
    "%d source": "Источников: %d",
    "%d sources": "Источников: %d",
    "Update to %@": "Обновить до %@",
    "Install %@ %@?": "Установить %@ %@?",
    "Version %@ · from %@": "Версия %@ · из %@",
    "%@ installed · %@ available": "%@ установлена · доступна %@",
    "%@ installed · up to date": "%@ установлена · обновлений нет",
    "That source is already added.": "Этот источник уже добавлен.",
    "The source answered with HTTP %d.": "Источник ответил HTTP %d.",
    "Couldn't reach the source: %@": "Не удалось связаться с источником: %@",
    "That isn't a source link. Paste the whole https:// address of the source.":
        "Это не ссылка на источник. Вставьте полный адрес источника https://.",
    "That link didn't return a source. It has to be the source's JSON file itself.":
        "По этой ссылке пришёл не источник. Нужен сам файл JSON источника.",
    "Downloads the IPA from the source, then signs it with your Apple ID and installs it, as a custom .ipa would be.":
        "Загружает IPA из источника, подписывает вашим Apple ID и устанавливает, как свой .ipa.",
    "This version is older than the newest one. It's installed over the copy on this iPhone, which may not open data a newer version saved.":
        "Эта версия старше самой новой. Она установится поверх копии на этом iPhone и может не открыть данные, сохранённые более новой версией.",
    "This version is older than the one on this iPhone (%@). Installed over it, it may not open data the newer version saved.":
        "Эта версия старше той, что на этом iPhone (%@). Если установить её поверх, она может не открыть данные, сохранённые новой версией.",

    // MARK: - JIT

    "%@ has the JIT memory it asked for, so SideInstaller let go of it. JIT stays on until it quits.":
        "%@ получает запрошенную память JIT, поэтому SideInstaller отключился. JIT работает, пока приложение не закроется.",
    "%@ of JIT memory prepared": "Подготовлено памяти JIT: %@",
    "%d app can use JIT": "Приложений, которым доступен JIT: %d",
    "%d apps can use JIT": "Приложений, которым доступен JIT: %d",
    "Search by name or bundle ID": "Поиск по имени или идентификатору пакета",
    "Attach and detach": "Подключить и отключить",
    "Attaching the debugger": "Подключение отладчика",
    "Auto: %@": "Авто: %@",
    "Connecting to this iPhone's debugger": "Подключение к отладчику этого iPhone",
    "Couldn't open %@ under the debugger: %@": "Не удалось открыть %@ под отладчиком: %@",
    "Couldn't reach the debugger on this iPhone: %@":
        "Не удалось связаться с отладчиком на этом iPhone: %@",
    "Enable JIT": "Включить JIT",
    "JIT is on for %@ until it quits.": "JIT включён для %@, пока приложение не закроется.",
    "JIT is on. SideInstaller stays attached while %@ runs: keep SideInstaller in the background, since closing it ends JIT.":
        "JIT включён. SideInstaller остаётся подключённым, пока работает %@: держите SideInstaller в фоне, потому что без него JIT отключится.",
    "JIT needs Developer Mode. Turn it on under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "Для JIT нужен режим разработчика. Включите его в «Настройки» › «Конфиденциальность и безопасность» › «Режим разработчика» и подтвердите после перезагрузки.",
    "JIT on for %@": "JIT включён для %@",
    "Legacy": "Старый",
    "No app on this iPhone is signed for development, which a debugger needs. Install the app with SideStore or SideInstaller, which sign apps that way, then load the apps again.":
        "На этом iPhone нет приложений, подписанных для разработки, а без этого отладчик не работает. Установите приложение через SideStore или SideInstaller, которые подписывают именно так, и загрузите приложения снова.",
    "No apps can use JIT": "JIT не доступен ни одному приложению",
    "Opening %@": "Открывается %@",
    "Quit %@": "Закройте %@",
    "The debugger couldn't attach to %@ (%@). Install it again with SideStore or SideInstaller, which sign apps so a debugger can attach.":
        "Отладчик не смог подключиться к %@ (%@). Установите приложение заново через SideStore или SideInstaller: они подписывают так, что отладчик может подключиться.",
    "The debugger lost %@ (%@). Open it with JIT again.":
        "Отладчик потерял %@ (%@). Откройте приложение с JIT снова.",
    "Universal": "Универсальный",

    // MARK: - Mobile Data Mode (beta)

    "Next, SideInstaller signs in to Apple, downloads the app and has Apple sign it, which needs the internet.":
        "Дальше SideInstaller войдёт в Apple, загрузит приложение и получит для него подпись Apple. Для этого нужен интернет.",
    "Next, SideInstaller signs in to Apple, which needs the internet.":
        "Дальше SideInstaller войдёт в Apple. Для этого нужен интернет.",
    "Next, Apple signs the app, which needs the internet.":
        "Дальше Apple подпишет приложение. Для этого нужен интернет.",
    "Next, SideInstaller downloads the developer disk image, which needs the internet.":
        "Дальше SideInstaller загрузит образ диска разработчика. Для этого нужен интернет.",
    "Next, Apple signs the developer disk image for this iPhone, which needs the internet.":
        "Дальше Apple подпишет образ диска разработчика для этого iPhone. Для этого нужен интернет.",
    "Try Mobile Data Mode?": "Попробовать режим сотовых данных?",
    "Mobile Data Mode works around that with Airplane Mode: you turn it on while SideInstaller connects, and off again when SideInstaller needs the internet. SideInstaller tells you when.":
        "Режим сотовых данных обходит это с помощью авиарежима: вы включаете его, пока SideInstaller подключается, и выключаете, когда SideInstaller нужен интернет. SideInstaller подскажет, когда.",
    "Wi-Fi is the stable way, and the safer one. To use it, turn on Wi-Fi and try again.":
        "Wi-Fi — более стабильный и безопасный способ. Чтобы воспользоваться им, включите Wi-Fi и повторите попытку.",
    "Try Mobile Data Mode": "Попробовать этот режим",
    "Use Wi-Fi Instead": "Использовать Wi-Fi",
    "Turn on Airplane Mode": "Включите авиарежим",
    "The connection SideInstaller kept has closed, so it needs a new one.":
        "Соединение, которое держал SideInstaller, закрылось, поэтому нужно новое.",
    "Open Control Center: swipe down from the top-right corner of the screen.":
        "Откройте Пункт управления: смахните вниз от правого верхнего угла экрана.",
    "Come back to SideInstaller. It carries on by itself.":
        "Вернитесь в SideInstaller. Всё продолжится само.",
    "Then pair this iPhone with SideInstaller in Settings, as usual.":
        "Затем, как обычно, выполните сопряжение этого iPhone с SideInstaller в Настройках.",
    "Connecting in Airplane Mode": "Подключение в авиарежиме",
    "Keep Airplane Mode on until SideInstaller asks you to turn it off.":
        "Не выключайте авиарежим, пока SideInstaller не попросит.",
    "Turn off Airplane Mode": "Выключите авиарежим",
    "SideInstaller is connected, and keeps its connection once mobile data is back.":
        "SideInstaller подключён и сохранит соединение, когда вернутся сотовые данные.",
    "Open Control Center again.": "Снова откройте Пункт управления.",
    "Tap Airplane Mode to turn it off.": "Нажмите «Авиарежим», чтобы выключить его.",
    "Come back to SideInstaller. It carries on once mobile data is back.":
        "Вернитесь в SideInstaller. Всё продолжится, когда вернутся сотовые данные.",
    "You can turn off Airplane Mode": "Авиарежим можно выключить",
    "SideInstaller is done with Airplane Mode for now, and keeps its connection for what you do next. Turn Airplane Mode off whenever you like.":
        "Авиарежим для SideInstaller пока больше не нужен, а соединение сохраняется для следующих действий. Выключите авиарежим, когда захотите.",
    "Waiting for Airplane Mode…": "Ожидание авиарежима…",
    "Waiting for mobile data…": "Ожидание сотовых данных…",
    "This iPhone is on mobile data. Continue in SideInstaller to use Mobile Data Mode.":
        "Этот iPhone использует сотовые данные. Продолжите в SideInstaller, чтобы использовать режим сотовых данных.",
    "Mobile data": "Сотовые данные",
    "Mobile Data Mode": "Режим сотовых данных",

    // My apps: the apps SideInstaller installed.
    "My apps": "Мои приложения",
    "No apps yet": "Приложений пока нет",
    "Apps SideInstaller installs show up here, with how long they have left.":
        "Здесь появятся приложения, которые установит SideInstaller, и сколько им осталось.",
    "Its IPA is gone. Install it again to refresh it.":
        "Его IPA больше нет. Чтобы продлить приложение, установите его заново.",

    // MARK: - Connecting: this iPhone by itself, and the backup connection for when that fails
    "iOS refused the connection to %@ on this iPhone, before anything was sent. It does that for this iPhone's own addresses, like the tunnel's own end. Device IP, in Settings › Backup connection, has to be the tunnel's other end: 10.7.0.1, the default. If it already is, turn Loopback off and on again, then try again.":
        "iOS отказала в соединении с %@ на этом iPhone ещё до отправки данных. Так она поступает с собственными адресами этого iPhone, например со своим концом туннеля. IP устройства в «Настройки» › «Запасное подключение» должен быть другим концом туннеля: 10.7.0.1, значение по умолчанию. Если он такой и есть, выключите и снова включите Loopback, затем повторите попытку.",
    "This iPhone hung up on the connection as soon as it opened. From iOS 26.4 on it does that to lockdown pairing files, like this one. Pair this iPhone with itself instead: tap “Regenerate” under Tools › Pairing, or tap Install, which pairs it first.":
        "iPhone разорвал соединение, как только оно открылось. Начиная с iOS 26.4 он поступает так с файлами сопряжения lockdown, как этот. Выполните сопряжение этого iPhone с самим собой: нажмите «Создать заново» в «Инструменты» › «Сопряжение» или нажмите «Установить» — сопряжение пройдёт первым.",
    "This iPhone hung up on the connection as soon as it opened. Since iOS 26.4 it does that to lockdown pairing files, like this one, so a new one of the same kind won't help. A remote pairing file still works: on a computer, open idevice_pair, choose “Remote pairing”, click “Create”, then “Save to file…”, and import the file under “Pairing file”.":
        "iPhone разорвал соединение, как только оно открылось. Начиная с iOS 26.4 он поступает так с файлами сопряжения lockdown, как этот, поэтому новый файл того же вида не поможет. Файл удалённого сопряжения по-прежнему работает: на компьютере откройте idevice_pair, выберите «Remote pairing», нажмите «Create», затем «Save to file…» и импортируйте файл в разделе «Файл сопряжения».",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, or turn on Airplane Mode with %@ connected, then try again.":
        "Этот iPhone использует сотовые данные, а при них iOS держит порт сопряжения закрытым, поэтому %@:%d отказал в соединении. Подключитесь к Wi-Fi или включите авиарежим, оставив %@ подключённым, и повторите попытку.",
    "LocalDevVPN isn't installed, and it's gone from the App Store. Use Loopback in WireGuard instead: SideInstaller's Settings show how, under Backup connection.":
        "LocalDevVPN не установлен, и в App Store его больше нет. Используйте вместо него Loopback в WireGuard: как это сделать, показано в настройках SideInstaller, в разделе «Запасное подключение».",
    "This iPhone hung up on the connection: from iOS 26.4 on, it does that to lockdown pairing files like this one. See the steps above.":
        "iPhone разорвал соединение: начиная с iOS 26.4 он поступает так с файлами сопряжения lockdown, как этот. Смотрите шаги выше.",
    "Device IP is %@, one of this iPhone's own addresses, and iOS won't let an app connect to those. In Settings › Backup connection, set Device IP back to 10.7.0.1, the default: the tunnel's other end, not its own.":
        "IP устройства — %@. Это один из собственных адресов этого iPhone, а к ним iOS не даёт приложениям подключаться. В «Настройки» › «Запасное подключение» верните 10.7.0.1, значение по умолчанию: это другой конец туннеля, а не собственный.",
    "Join Wi-Fi": "Подключитесь к Wi-Fi",
    "SideInstaller connects to this iPhone over Wi-Fi. In the Settings app, open Wi-Fi and join a network.":
        "SideInstaller подключается к этому iPhone по Wi-Fi. В Настройках откройте «Wi-Fi» и подключитесь к сети.",
    "No Wi-Fi around? In the Settings app, open Personal Hotspot and turn on “Allow Others to Join”. Nobody has to join it.":
        "Рядом нет Wi-Fi? В Настройках откройте «Режим модема» и включите «Разрешать другим». Подключаться к нему никому не нужно.",
    "Couldn't connect to this iPhone": "Не удалось подключиться к этому iPhone",
    "Add Loopback to it from SideInstaller: Settings › Backup connection.":
        "Добавьте в него Loopback из SideInstaller: «Настройки» › «Запасное подключение».",
    "The address in Settings › Backup connection › Device IP is one this iPhone already holds, so there's nothing at the other end to connect to.":
        "Адрес в «Настройки» › «Запасное подключение» › «IP устройства» уже принадлежит самому iPhone, поэтому на другом конце подключаться не к чему.",
    "If you reach GitHub through a VPN or proxy app, turn it on, then tap Install again.":
        "Если GitHub доступен вам через VPN или прокси-приложение, включите его и снова нажмите «Установить».",
    "Then tap Install.": "Затем нажмите «Установить».",
    "From iOS 26.4 on it has to be a remote pairing file: this iPhone hangs up on apps that use a lockdown one, like jitterbugpair's.":
        "Начиная с iOS 26.4 нужен файл удалённого сопряжения: этот iPhone разрывает соединение с приложениями, которые используют файл lockdown, например от jitterbugpair.",
    "The pairing file you imported is a lockdown one. Since iOS 26.4, this iPhone hangs up on apps that use those, so it can't connect, and a new one of the same kind won't either.":
        "Импортированный файл сопряжения — типа lockdown. Начиная с iOS 26.4 этот iPhone разрывает соединение с приложениями, которые их используют, поэтому подключиться нельзя, и новый файл того же вида не поможет.",
    "WireGuard is on, but nothing comes back through it. Turn on the tunnel named Loopback in it, then try again.":
        "WireGuard включён, но через него ничего не возвращается. Включите в нём туннель Loopback и повторите попытку.",
    "Turn on Loopback": "Включите Loopback",
    "Set up Loopback": "Настроить Loopback",
    "Loopback is off": "Loopback выключен",
    "Wi-Fi off": "Wi-Fi выключен",
    "iOS only lets SideInstaller connect to this iPhone through a loopback VPN. You set it up once.":
        "iOS разрешает SideInstaller подключаться к этому iPhone только через VPN с петлёй обратно. Настроить его нужно один раз.",
    "Loopback isn't on. Turn it on in WireGuard, then try again. If you haven't set it up yet, SideInstaller's Settings show how, under Backup connection.":
        "Loopback не включён. Включите его в WireGuard и повторите попытку. Если он ещё не настроен, в настройках SideInstaller, в разделе «Запасное подключение», показано, как это сделать.",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, then try again.":
        "SideInstaller подключается к этому iPhone по Wi-Fi. Подключитесь к сети и повторите попытку.",
    "SideInstaller connects to this iPhone over Wi-Fi, with Loopback on. With a lockdown pairing file made on a computer, it needs no VPN.":
        "SideInstaller подключается к этому iPhone по Wi-Fi с включённым Loopback. С файлом сопряжения lockdown, созданным на компьютере, VPN не нужен.",
    "Ready": "Готово",
    "Backup connection on": "Запасное подключение включено",
    "No Wi-Fi or hotspot": "Нет Wi-Fi и режима модема",
    "Couldn't connect": "Не удалось подключиться",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, or turn on Personal Hotspot, then try again.":
        "SideInstaller подключается к этому iPhone по Wi-Fi. Подключитесь к сети или включите режим модема и повторите попытку.",
    "Try the other network first: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot.":
        "Сначала попробуйте другую сеть: режим модема, если вы в Wi-Fi, или Wi-Fi, если включён режим модема.",
    "SideInstaller couldn't connect to this iPhone. Try the other network: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot. If that doesn't work either, set up the backup connection: it's in SideInstaller's Settings, under Backup connection.":
        "SideInstaller не смог подключиться к этому iPhone. Попробуйте другую сеть: режим модема, если вы в Wi-Fi, или Wi-Fi, если включён режим модема. Если и это не поможет, настройте запасное подключение: оно в настройках SideInstaller, в разделе «Запасное подключение».",
    "SideInstaller connects to this iPhone over Wi-Fi. No Wi-Fi around? Turn on Personal Hotspot instead: nobody has to join it.":
        "SideInstaller подключается к этому iPhone по Wi-Fi. Рядом нет Wi-Fi? Включите режим модема: подключаться к нему никому не нужно.",
    "Use the backup connection": "Использовать запасное подключение",
    "Still not connecting? Use the backup connection:":
        "Всё ещё не подключается? Используйте запасное подключение:",
    "You only need this when SideInstaller can't connect to this iPhone by itself.":
        "Это нужно, только когда SideInstaller не может подключиться к этому iPhone сам.",
    "Loopback is a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "Loopback — это VPN, который включается в бесплатном приложении WireGuard. Он не выходит за пределы этого iPhone и передаёт только соединение SideInstaller, а не ваш интернет-трафик.",
    "It goes through Loopback, a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "Оно работает через Loopback — VPN, который включается в бесплатном приложении WireGuard. Он не выходит за пределы этого iPhone и передаёт только соединение SideInstaller, а не ваш интернет-трафик.",
    "Loopback works only on Wi-Fi, and only while SideInstaller is open.":
        "Loopback работает только по Wi-Fi и только пока открыт SideInstaller.",
    "iOS runs one VPN at a time, so turning on Loopback turns off any other.":
        "В iOS одновременно работает только один VPN, поэтому включение Loopback отключает любой другой.",
    "Backup connection": "Запасное подключение",
    "This iPhone is on mobile data, and iOS doesn't accept new connections over %@ then.":
        "Этот iPhone использует сотовые данные, а при них iOS не принимает новые соединения через %@.",
    "Wi-Fi or Personal Hotspot is simpler: with either on, SideInstaller connects by itself. Turn one on and try again.":
        "С Wi-Fi или режимом модема проще: если включить одно из них, SideInstaller подключится сам. Включите и повторите попытку.",
    "Use Wi-Fi or Hotspot Instead": "Использовать Wi-Fi или режим модема",
    "Tap Airplane Mode to turn it on. Leave Wi-Fi off and %@ connected.":
        "Нажмите «Авиарежим», чтобы включить его. Wi-Fi оставьте выключенным, а %@ — подключённым.",
    "Airplane Mode is on, but %@ isn't connected. Connect it again.":
        "Авиарежим включён, но %@ не подключён. Подключите его снова.",
    "Connection": "Соединение",
    "Backup app": "Приложение для запасного подключения",
    "This iPhone": "Этот iPhone",
    "SideInstaller connects to this iPhone by itself, over Wi-Fi or Personal Hotspot. The backup connection is only for when that doesn't work.":
        "SideInstaller подключается к этому iPhone сам, по Wi-Fi или в режиме модема. Запасное подключение нужно, только если это не удаётся.",
    "For where Apple is only reached through another VPN: iOS runs one VPN at a time. An install over the backup connection then waits while you switch to your VPN for the Apple sign-in, the download and the signing, and again while you switch back to Loopback to install.":
        "Для мест, где Apple доступна только через другой VPN: в iOS одновременно работает лишь один. Тогда установка через запасное подключение подождёт, пока вы включите свой VPN для входа в Apple, загрузки и подписи, и ещё раз, пока вы вернётесь к Loopback для установки.",
    "Where the backup connection finds this iPhone. Leave it at 10.7.0.1 unless you changed LocalDevVPN's addresses.":
        "Где запасное подключение находит этот iPhone. Оставьте 10.7.0.1, если не меняли адреса в LocalDevVPN.",
    "Started only when SideInstaller can't connect to this iPhone by itself.":
        "Запускается, только если SideInstaller не может подключиться к этому iPhone сам.",
    "Needs Wi-Fi on their iPhone": "На iPhone другого человека нужен Wi-Fi",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback: SideInstaller connects through it.":
        "Загрузите WireGuard из App Store и добавьте Loopback с sideinstaller.net/loopback: через него подключается SideInstaller.",
    "Keep their iPhone on Wi-Fi: SideInstaller works over it.":
        "Не выключайте Wi-Fi на другом iPhone: SideInstaller работает через него.",

    // MARK: - Loopback: WireGuard, in place of LocalDevVPN
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, then try again: WireGuard stops in Airplane Mode, so it can't loop the connection back on mobile data.":
        "Этот iPhone использует сотовые данные, а при них iOS держит порт сопряжения закрытым, поэтому %@:%d отказал в соединении. Подключитесь к Wi-Fi и повторите попытку: в авиарежиме WireGuard останавливается, поэтому на сотовых данных он не может вернуть соединение обратно.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. Check that Loopback is the VPN that's on and that Developer Mode is on (Settings › Privacy & Security › Developer Mode), then try again. If it still fails, restart the iPhone.":
        "По адресу %@:%d соединение принято, но это не порт сопряжения этого iPhone, и другие порты тоже не ответили как он. Проверьте, что включён именно VPN Loopback и что включён режим разработчика («Настройки» › «Конфиденциальность и безопасность» › «Режим разработчика»), и повторите попытку. Если не поможет, перезагрузите iPhone.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. The iPhone's pairing service isn't answering. Close any other pairing or sideloading app, tap “Regenerate” under Tools › Pairing to pair this iPhone again, then try again. If it still fails, restart the iPhone and check that Loopback is the VPN that's on.":
        "По адресу %@:%d соединение принято, но это не порт сопряжения этого iPhone, и другие порты тоже не ответили как он. Служба сопряжения iPhone не отвечает. Закройте другие приложения для сопряжения и сторонней установки, нажмите «Создать заново» в «Инструменты» › «Сопряжение», чтобы выполнить сопряжение этого iPhone снова, и повторите попытку. Если не поможет, перезагрузите iPhone и проверьте, что включён именно VPN Loopback.",
    "Get WireGuard from the App Store.": "Загрузите WireGuard из App Store.",
    "Turn on Loopback in it. Then come back here — this continues automatically.":
        "Включите в нём Loopback. Затем вернитесь сюда — всё продолжится само.",
    "Close the other app": "Закройте другое приложение",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't.":
        "WireGuard включён, но ему отвечает другое приложение (SideStore или siboot), поэтому SideInstaller не может.",
    "Swipe that app away in the App Switcher.":
        "Смахните это приложение в переключателе приложений.",
    "Set it back to 10.7.0.1, the default: the tunnel's other end, which Loopback hands back to this iPhone. The tunnel's own end is the address the VPN app shows as this iPhone's.":
        "Верните 10.7.0.1, значение по умолчанию: это другой конец туннеля, который Loopback направляет обратно в этот iPhone. Собственный конец туннеля — это адрес, который VPN-приложение показывает как адрес этого iPhone.",
    "If you reach GitHub through a VPN or proxy app, turn off Loopback and turn that one on: iOS runs only one VPN at a time.":
        "Если GitHub доступен вам через VPN или прокси-приложение, выключите Loopback и включите его: в iOS одновременно работает только один VPN.",
    "Turn Loopback back on, then tap Install.": "Снова включите Loopback и нажмите «Установить».",
    "Madeira renews its own signing from now on, when it's open and Loopback is connected. SideInstaller gave it a sign-in for that: a token for Apple's developer service, not your password. Madeira can forget it under Settings › Signing.":
        "Теперь Madeira сама продлевает свою подпись, когда она открыта и подключён Loopback. Для этого SideInstaller передал ей данные для входа: токен сервиса Apple для разработчиков, а не ваш пароль. Удалить его в Madeira можно в Settings › Signing.",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't. Close that app: swipe it away in the App Switcher. Then try again.":
        "WireGuard включён, но ему отвечает другое приложение (SideStore или siboot), поэтому SideInstaller не может. Закройте это приложение: смахните его в переключателе приложений. Затем повторите попытку.",
    "Tap Share Loopback.conf, pick WireGuard, and allow the VPN configuration.":
        "Нажмите «Поделиться Loopback.conf», выберите WireGuard и разрешите конфигурацию VPN.",
    "Turn on Loopback in WireGuard, then come back here.":
        "Включите Loopback в WireGuard, затем вернитесь сюда.",
    "Share Loopback.conf": "Поделиться Loopback.conf",
    "Still have LocalDevVPN? Connecting it works too.":
        "У вас ещё есть LocalDevVPN? Можно подключить и его.",
    "iOS hands SideInstaller its own crashes the next time it opens. Crash logs from SideStore, LiveContainer and Madeira are read from this iPhone.":
        "О собственных сбоях SideInstaller узнаёт от iOS при следующем открытии. Журналы сбоев SideStore, LiveContainer и Madeira читаются с этого iPhone.",
    "LocalDevVPN didn't open, so it isn't installed. It's gone from the App Store: use Loopback in WireGuard instead.":
        "LocalDevVPN не открылся, значит, он не установлен. В App Store его больше нет: используйте вместо него Loopback в WireGuard.",
    "Off": "Выкл.",
    "On": "Вкл.",
    "On · %@": "Вкл. · %@",
    "Needs Loopback on their iPhone": "На iPhone другого человека нужен Loopback",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback. In SideStore's settings, turn on EMProxy (WireGuard) Server: SideStore works through it.":
        "Загрузите WireGuard из App Store и добавьте Loopback с sideinstaller.net/loopback. В настройках SideStore включите EMProxy (WireGuard) Server: через него работает SideStore.",

    // MARK: - Customize: tweaks and entitlements
    "Customize %@": "Настроить %@",
    "Change its name, icon or identifier, inject tweaks or add entitlements before it's signed.":
        "Измените имя, значок или идентификатор, внедрите твики или добавьте права до подписи.",
    "Installs and refreshes are signed with your changes. Open it and tap Reset to go back to the build as published.":
        "При установке и продлении приложение подписывается с вашими изменениями. Откройте и нажмите «Сбросить», чтобы вернуться к опубликованной сборке.",
    "%@ has no room left for another library to load.":
        "В %@ больше нет места для загрузки ещё одной библиотеки.",
    "%@ has no tweak library in it.": "В %@ нет библиотеки твика.",
    "%@ isn't a .deb, .dylib or .framework.": "%@ — не .deb, .dylib или .framework.",
    "%@ isn't a list of entitlements.": "%@ — не список прав.",
    "%@ isn't built for this iPhone (arm64).": "%@: сборка не для этого iPhone (arm64).",
    "%d items": "Объектов: %d",
    "1 item": "1 объект",
    "%d keys": "Ключей: %d",
    "1 key": "1 ключ",
    "A .deb, .dylib or .framework. Its libraries are copied into the app, which loads them when it opens. Tweaks that hook with Substrate get ElleKit added, which can hook only a few functions on an iPhone that isn't jailbroken.":
        "Файл .deb, .dylib или .framework. Его библиотеки копируются в приложение, и оно загружает их при открытии. К твикам на основе Substrate добавляется ElleKit; на iPhone без джейлбрейка он может перехватывать лишь немногие функции.",
    "Add a tweak": "Добавить твик",
    "Brings %d more libraries": "Добавляет ещё библиотек: %d",
    "Brings 1 more library": "Добавляет ещё 1 библиотеку",
    "Changed": "Изменено",
    "Choose an entitlements file": "Выбрать файл прав",
    "Choose another file": "Выбрать другой файл",
    "Couldn't unpack %@: %@": "Не удалось распаковать %@: %@",
    "From a file": "Из файла",
    "Hooks with Substrate, so ElleKit is added":
        "Работает через Substrate, поэтому добавляется ElleKit",
    "In this file": "В этом файле",
    "Inject into extensions too": "Внедрять и в расширения",
    "Its entitlements are signed in on top of the ones your provisioning profile gives, replacing any with the same name. The App ID and team always come from the profile. One the profile doesn't allow stops the app installing, and a free Apple ID allows few.":
        "Права из файла добавляются при подписи к правам вашего профиля обеспечения и заменяют одноимённые. App ID и команда всегда берутся из профиля. С правом, которого профиль не разрешает, приложение не установится, а бесплатный Apple ID разрешает немногое.",
    "Loads %@": "Загружает %@",
    "Needs %@, which no tweak here adds, so the app may not open.":
        "Нужна библиотека %@, которой нет ни в одном из твиков здесь, поэтому приложение может не открыться.",
    "Reading…": "Чтение…",
    "SideInstaller's copy of ElleKit is missing, so a tweak that needs Substrate can't be added.":
        "В SideInstaller нет копии ElleKit, поэтому добавить твик, которому нужен Substrate, нельзя.",
    "Signed with the Apple ID as you customized it, without a pairing file.":
        "Подписывается этим Apple ID с вашими изменениями, без файла сопряжения.",
    "Tweaks": "Твики",
    "Widgets, share sheets and the app's other extensions load the tweaks as well.":
        "Виджеты, меню «Поделиться» и другие расширения приложения тоже загружают твики.",

    // MARK: - Customize (custom .ipa)

    "%d of %d": "%d из %d",
    "%d system libraries aren't shown.": "Системных библиотек скрыто: %d.",
    "A new identifier installs a separate copy of the app, with its own data, and takes one of your Apple ID's App IDs.":
        "С новым идентификатором установится отдельная копия приложения со своими данными. Она займёт один из App ID вашего Apple ID.",
    "A new name is written over the app's translated names as well, which the Home Screen shows first.":
        "Новое имя заменит и переведённые имена приложения, которые экран «Домой» показывает в первую очередь.",
    "Alternate icons": "Другие значки",
    "App features": "Функции приложения",
    "Appearance": "Оформление",
    "Change icon": "Изменить значок",
    "Choose from Files": "Выбрать из Файлов",
    "Choose from Photos": "Выбрать из Фото",
    "Couldn't change %@ before signing: %@": "Не удалось изменить %@ перед подписью: %@",
    "Couldn't save the changes": "Не удалось сохранить изменения",
    "Couldn't unpack %@ to change it: %@": "Не удалось распаковать %@ для изменения: %@",
    "Customization": "Настройка",
    "Customize": "Настроить",
    "Dark": "Тёмное",
    "Default": "По умолчанию",
    "Default (%@)": "По умолчанию (%@)",
    "Document browser": "Просмотр документов",
    "Existing dylibs": "Имеющиеся dylib",
    "Experiments": "Эксперименты",
    "Frameworks": "Фреймворки",
    "Frameworks & PlugIns": "Фреймворки и плагины",
    "Game Mode": "Игровой режим",
    "General": "Основные",
    "Hidden": "Скрыто",
    "Identifier": "Идентификатор",
    "Install as it is": "Установить как есть",
    "Lasts 7 days": "Работает 7 дней",
    "Lasts a year": "Работает год",
    "Light": "Светлое",
    "Links meant for the app stop opening it.":
        "Ссылки для этого приложения больше не будут его открывать.",
    "Liquid Glass": "Liquid Glass",
    "Minimum iOS": "Минимальная iOS",
    "Modify": "Изменить",
    "No Apple ID": "Без Apple ID",
    "Off keeps the look from before iOS 26. On makes the app report the iOS 26 SDK, so iOS draws it with Liquid Glass; not every app copes.":
        "«Выкл.» сохраняет вид, который был до iOS 26. «Вкл.» заставляет приложение сообщать SDK iOS 26, и iOS рисует его с Liquid Glass; справляются с этим не все приложения.",
    "PlugIns": "Плагины",
    "ProMotion (120 Hz)": "ProMotion (120 Гц)",
    "Properties": "Свойства",
    "Removal": "Удаление",
    "Remove URL schemes": "Удалить схемы URL",
    "Rename translations too": "Менять и переведённые имена",
    "Reset": "Сбросить",
    "Show its files in Files": "Показывать файлы приложения в Файлах",
    "SideInstaller can't read this IPA's app, so there's nothing to change. It can still try to install it as it is.":
        "SideInstaller не может прочитать приложение в этом IPA, поэтому изменять нечего. Можно всё же попробовать установить его как есть.",
    "Signing": "Подпись",
    "Signing adds your team ID to the end, as with every app SideInstaller installs.":
        "При подписи в конец добавляется ID вашей команды, как у всех приложений, которые устанавливает SideInstaller.",
    "Signing adds your team ID, so it installs as %@.":
        "При подписи добавляется ID вашей команды, поэтому приложение установится как %@.",
    "The app has no Info.plist to change.": "В приложении нет Info.plist, который можно изменить.",
    "The app loads nothing of its own.": "Своих библиотек приложение не загружает.",
    "This app has no frameworks or extensions.": "В этом приложении нет фреймворков и расширений.",
    "Turn one off and the app stops loading it: that's how to take out a tweak injected into it. Turning off one the app needs keeps it from opening.":
        "Выключите библиотеку, и приложение перестанет её загружать: так можно убрать внедрённый твик. Если выключить нужную, приложение не откроется.",
    "Turn one off to leave it out of the app. Widgets, share sheets and other extensions can go without harm; an app won't open without a framework it needs.":
        "Выключите то, что не нужно в приложении. Виджеты, меню «Поделиться» и другие расширения можно убрать без вреда, но без нужного фреймворка приложение не откроется.",
    "Unknown": "Неизвестно",
    "Use the app's own icon": "Взять значок приложения",
    "Use the app's own: %@": "Как в приложении: %@",
    "iPad full screen": "Полный экран на iPad",

    // MARK: - Signing with an imported certificate

    "Development": "Разработка",
    "Ad Hoc": "Ad Hoc",
    "Enterprise": "Корпоративный",
    "This provisioning profile wasn't made for this certificate. Use the profile that lists it.":
        "Этот профиль обеспечения создан не для этого сертификата. Возьмите профиль, в котором он указан.",
    "This is an App Store profile: iOS takes apps signed with it only from the App Store or TestFlight. Use a development, ad hoc or enterprise profile.":
        "Это профиль App Store: приложения, подписанные с ним, iOS принимает только из App Store или TestFlight. Возьмите профиль для разработки, ad hoc или корпоративный.",
    "This provisioning profile isn't for iOS.": "Этот профиль обеспечения не для iOS.",
    "This provisioning profile has expired.": "Срок этого профиля обеспечения истёк.",
    "This certificate has expired.": "Срок этого сертификата истёк.",
    "SideInstaller can't tell who issued this certificate, so iOS wouldn't trust apps signed with it. Export the .p12 again with its issuer included.":
        "SideInstaller не может определить, кто выдал этот сертификат, поэтому iOS не доверяла бы подписанным им приложениям. Экспортируйте .p12 заново, включив издателя.",
    "That password doesn't open the .p12 file.": "Этот пароль не открывает файл .p12.",
    "Couldn't read the files: %@": "Не удалось прочитать файлы: %@",
    "Couldn't save the certificate: %@": "Не удалось сохранить сертификат: %@",
    "The certificate “%@” can't be read anymore. Import it again under Settings › Signing.":
        "Сертификат «%@» больше не читается. Импортируйте его заново в «Настройки» › «Подпись».",
    "Import Certificate": "Импортировать сертификат",
    "Remove this certificate?": "Удалить этот сертификат?",
    "“%@” and its provisioning profile will be deleted from this iPhone. Apps already signed with it keep working until it runs out.":
        "«%@» и его профиль обеспечения будут удалены с этого iPhone. Уже подписанные им приложения будут работать, пока не истечёт его срок.",
    "Apple ID": "Apple ID",
    "This iPhone isn't in its provisioning profile.": "Этого iPhone нет в его профиле обеспечения.",
    "Until %@": "До %@",
    "Certificate": "Сертификат",
    "Provisioning profile": "Профиль обеспечения",
    "Choose Files": "Выбрать файлы",
    "The .p12's password, if it has one. It's kept in this iPhone's keychain.":
        "Пароль .p12, если он есть. Он хранится в связке ключей этого iPhone.",
    "Use your certificate": "Использовать ваш сертификат",
    "The saved password no longer opens your certificate. Import it again under Settings › Signing.":
        "Сохранённый пароль больше не открывает ваш сертификат. Импортируйте его заново в «Настройки» › «Подпись».",
    "Your provisioning profile “%@” doesn't list this iPhone (%@). Add the iPhone to it in your developer account, then download the profile again and import it under Settings › Signing.":
        "В вашем профиле обеспечения «%@» нет этого iPhone (%@). Добавьте iPhone в аккаунте разработчика, загрузите профиль снова и импортируйте его в «Настройки» › «Подпись».",
    "“%@” has run out. Import a new certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "Срок «%@» истёк. Импортируйте новый сертификат и профиль в «Настройки» › «Подпись» или выберите там свой Apple ID.",
    "SideStore can't be signed with your certificate: its profile has no SideStore app group, and SideStore won't start without one. Pick your Apple ID under Settings › Signing, then install SideStore again.":
        "SideStore нельзя подписать вашим сертификатом: в его профиле нет группы приложений SideStore, а без неё SideStore не запустится. Выберите свой Apple ID в «Настройки» › «Подпись» и установите SideStore заново.",
    "Couldn't import the certificate from that link: %@":
        "Не удалось импортировать сертификат из этой ссылки: %@",
    "Its signing lasts until %@, when your certificate or profile runs out.":
        "Подпись действует до %@: тогда закончится срок вашего сертификата или профиля.",
    "Tap “%@” under “Enterprise App”, then tap Trust.":
        "Нажмите «%@» в разделе «Корпоративное приложение», затем «Доверять».",
    "Next: set up %@": "Дальше: настройте %@",
    "Signs with your certificate “%@”": "Подписывается вашим сертификатом «%@»",
    "A link sent SideInstaller a certificate and its provisioning profile. Only import them if you asked for them: Install and refreshes will sign with them in place of your Apple ID. You can switch back under Settings › Signing.":
        "По ссылке SideInstaller получил сертификат и его профиль обеспечения. Импортируйте их, только если сами их запросили: установка и продление будут подписывать ими, а не вашим Apple ID. Вернуть всё можно в «Настройки» › «Подпись».",
    "Refreshed.": "Продлено.",
    "Signed with your certificate, it installs as %@.":
        "С подписью вашим сертификатом приложение установится как %@.",
    "A new identifier installs a separate copy of the app, with its own data.":
        "С новым идентификатором установится отдельная копия приложения со своими данными.",
    "That link was meant to carry a certificate and its provisioning profile, but what it holds can't be read.":
        "В этой ссылке должны быть сертификат и его профиль обеспечения, но прочитать её содержимое нельзя.",
    "Couldn't get your certificate from sideinstaller.net: %@":
        "Не удалось получить ваш сертификат с sideinstaller.net: %@",
    "Couldn't reach sideinstaller.net: %@": "Не удалось связаться с sideinstaller.net: %@",
    "Downloading your certificate from sideinstaller.net…":
        "Загрузка вашего сертификата с sideinstaller.net…",
    "Getting your certificate": "Получение вашего сертификата",
    "Pick the .p12 and the .mobileprovision, together or one at a time, or the .zip they came in.":
        "Выберите .p12 и .mobileprovision, вместе или по одному, либо .zip, в котором они пришли.",
    "That .zip doesn't hold a .p12 and a .mobileprovision.":
        "В этом .zip нет файлов .p12 и .mobileprovision.",
    "That link was meant to bring your certificate from sideinstaller.net, but its order number can't be read.":
        "Эта ссылка должна была передать ваш сертификат с sideinstaller.net, но прочитать номер заказа нельзя.",
    "There's no order at that link. Open it again from the email Stripe sent you.":
        "По этой ссылке нет заказа. Откройте её снова из письма от Stripe.",
    "This order couldn't be finished. You'll get the certificate or a full refund: ask on the Discord with the email you paid with.":
        "Этот заказ не удалось выполнить. Вы получите сертификат или полный возврат денег: напишите в Discord, указав эл. почту, с которой платили.",
    "This order has no certificate to download yet.":
        "У этого заказа ещё нет сертификата для загрузки.",
    "This order hasn't been paid for, so it has no certificate.":
        "Этот заказ не оплачен, поэтому сертификата у него нет.",
    "This order was refunded, so it has no certificate.":
        "За этот заказ возвращены деньги, поэтому сертификата у него нет.",
    "This order's payment is disputed, so its certificate can't be downloaded.":
        "Платёж по этому заказу оспаривается, поэтому загрузить сертификат нельзя.",
    "Use your sideinstaller.net certificate?": "Использовать ваш сертификат с sideinstaller.net?",
    "Your certificate from sideinstaller.net is ready. Once it's imported, Install and refreshes sign with it in place of your Apple ID. You can switch back under Settings › Signing.":
        "Ваш сертификат с sideinstaller.net готов. После импорта установка и продление будут подписывать им, а не вашим Apple ID. Вернуть всё можно в «Настройки» › «Подпись».",
    "Your certificate is still being made. Open the link again in a minute.":
        "Ваш сертификат ещё создаётся. Откройте ссылку снова через минуту.",
    "sideinstaller.net couldn't hand over the certificate just now. Try again in a few minutes.":
        "sideinstaller.net сейчас не смог передать сертификат. Повторите попытку через несколько минут.",

    // MARK: - Re-signing SideInstaller itself
    "Copy SideInstaller": "Скопировать SideInstaller",
    "Couldn't remove the old copy: %@. Delete it from the Home Screen instead.":
        "Не удалось удалить старую копию: %@. Удалите её с экрана «Домой».",
    "Couldn't take in the certificate the old SideInstaller handed over: %@. Import it under Settings › Signing.":
        "Не удалось принять сертификат, переданный старым SideInstaller: %@. Импортируйте его в «Настройки» › «Подпись».",
    "First trust it: open Settings › General › VPN & Device Management, tap “%@” under “Enterprise App”, then tap Trust.":
        "Сначала подтвердите доверие: откройте «Настройки» › «Основные» › «VPN и управление устройством», нажмите «%@» в разделе «Корпоративное приложение», затем «Доверять».",
    "Hand over your certificate": "Передать ваш сертификат",
    "Install the new SideInstaller": "Установить новый SideInstaller",
    "It already has your certificate and pairing file, and offers to remove this copy, which stops opening in a few days.":
        "У него уже есть ваш сертификат и файл сопряжения, и он предложит удалить эту копию, которая через несколько дней перестанет открываться.",
    "It's signed with a free Apple ID's 7-day certificate. Re-sign it with “%@” and it lasts until %@. It installs as a new copy, with your certificate and pairing file.":
        "Он подписан 7-дневным сертификатом бесплатного Apple ID. Подпишите его заново сертификатом «%@», и он проработает до %@. Он установится как новая копия, с вашим сертификатом и файлом сопряжения.",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy, on a free Apple ID's 7 days, can go: removing it deletes its data too.":
        "Он подписан сертификатом «%@» до %@, у него есть ваш сертификат и файл сопряжения. Старую копию, с 7 днями бесплатного Apple ID, можно удалить: вместе с ней удалятся и её данные.",
    "Keep it for now": "Пока оставить",
    "Next: switch to the new SideInstaller": "Дальше: перейдите на новый SideInstaller",
    "Open the new SideInstaller. Both copies are on your Home Screen now: the new one is on its last page, or in the App Library.":
        "Откройте новый SideInstaller. Теперь на экране «Домой» обе копии: новая — на последней странице или в библиотеке приложений.",
    "Re-sign SideInstaller": "Подписать SideInstaller заново",
    "Re-sign again": "Подписать ещё раз",
    "Re-signing SideInstaller": "Повторная подпись SideInstaller",
    "Remove the old copy": "Удалить старую копию",
    "SideInstaller needs a pairing file to remove the old copy. Import one, or delete the old copy from the Home Screen.":
        "Чтобы удалить старую копию, SideInstaller нужен файл сопряжения. Импортируйте его или удалите старую копию с экрана «Домой».",
    "SideInstaller stops opening in %d days": "SideInstaller перестанет открываться через %d дн.",
    "SideInstaller stops opening tomorrow": "SideInstaller перестанет открываться завтра",
    "Switch to the new SideInstaller": "Перейти на новый SideInstaller",
    "The SideInstaller signed with “%@” is installed beside this one. Open it: it's on your Home Screen's last page, or in the App Library, and offers to remove this copy.":
        "SideInstaller, подписанный сертификатом «%@», установлен рядом с этим. Откройте его: он на последней странице экрана «Домой» или в библиотеке приложений и предложит удалить эту копию.",
    "This is your new SideInstaller": "Это ваш новый SideInstaller",
    "Sign it with your certificate": "Подписать вашим сертификатом",
    "Unpack the new version": "Распаковать новую версию",
    "It already has your certificate and pairing file, and offers to remove this copy.":
        "У него уже есть ваш сертификат и файл сопряжения, и он предложит удалить эту копию.",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy can go: removing it deletes its data too.":
        "Он подписан сертификатом «%@» до %@, у него есть ваш сертификат и файл сопряжения. Старую копию можно удалить: вместе с ней удалятся и её данные.",
    // Certificates › Import Certificate (a .p12 from another device)
    "Exported this Apple ID's certificate on another iPhone or iPad? Import the .p12 file and SideInstaller signs with it here too, so on a free Apple ID neither device has to revoke the other's.":
        "Экспортировали сертификат этого Apple ID на другом iPhone или iPad? Импортируйте файл .p12, и SideInstaller будет подписывать им и здесь, поэтому с бесплатным Apple ID ни одному из устройств не нужно отзывать сертификат другого.",
    "The password chosen when the certificate was exported. Leave it empty if there was none.":
        "Пароль, заданный при экспорте сертификата. Если его не было, оставьте поле пустым.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed.":
        "Этот сертификат не относится к этому Apple ID: он отозван или принадлежит другому Apple ID. Ничего не изменено.",
    "That file couldn't be opened: the password is wrong, or it isn't a .p12 certificate. Nothing was changed.":
        "Не удалось открыть файл: неверный пароль, или это не сертификат .p12. Ничего не изменено.",
    "Choose File": "Выбрать файл",
    "Check for loopback even without a VPN": "Проверять loopback и без VPN",
    "Traffic goes through your local network. Enable this only on a network you control. Networks with the same interface and subnet share this setting.":
        "Трафик идёт через вашу локальную сеть. Включайте это только в сети, которой управляете сами. Для сетей с одинаковыми интерфейсом и подсетью эта настройка общая.",
    "Pause to switch VPNs": "Пауза для смены VPN",
    "Switch to your VPN": "Включите свой VPN",
    "SideInstaller has what it needs from this iPhone for now. Next it signs in to Apple, downloads the app and has Apple sign it.":
        "SideInstaller пока получил от этого iPhone всё, что нужно. Теперь он войдёт в Apple, загрузит приложение и получит для него подпись Apple.",
    "Turn on the VPN you reach Apple with. iOS turns Loopback off by itself.":
        "Включите VPN, через который вам доступна Apple. Loopback iOS отключит сама.",
    "Come back here and tap Continue.": "Вернитесь сюда и нажмите «Продолжить».",
    "Come back here and tap Continue. SideInstaller asks for Loopback again when it's time to install.":
        "Вернитесь сюда и нажмите «Продолжить». SideInstaller снова попросит включить Loopback, когда придёт время установки.",
    "Turn on your own VPN, then open SideInstaller and tap Continue.":
        "Включите свой VPN, откройте SideInstaller и нажмите «Продолжить».",

    // MARK: - Settings › Anisette Server › Client config

    "That isn't an anisette client config. SideStore, siboot and SideInstaller export one as a .json file.":
        "Это не настройки клиента anisette. SideStore, siboot и SideInstaller экспортируют их в файл .json.",
    "no anisette servers configured": "серверы anisette не настроены",
    "The anisette server didn't say: %@": "Сервер anisette не сообщил: %@",
    "Client": "Клиент",
    "Client info": "Сведения о клиенте",
    "User agent": "User agent",
    "Device ID": "ID устройства",
    "Made by SideInstaller": "Созданные SideInstaller",
    "Local user ID": "Локальный ID пользователя",
    "Serial number": "Серийный номер",
    "Not sent": "Не отправляется",
    "The server's": "С сервера",
    "Routing info": "Данные маршрутизации",
    "Locale and Xcode": "Регион и Xcode",
    "Locale": "Регион",
    "Time zone": "Часовой пояс",
    "Xcode version": "Версия Xcode",
    "Client config": "Настройки клиента",
    "Reset the client config?": "Сбросить настройки клиента?",
    "SideInstaller goes back to its own values.": "SideInstaller вернётся к своим значениям.",
    "Use the server's": "Взять с сервера",
    "What SideInstaller tells Apple about the device it signs in from. An empty field is SideInstaller's own value; with others, Apple may refuse the sign-in. The file is the one SideStore and siboot use.":
        "Что SideInstaller сообщает Apple об устройстве, с которого выполняет вход. В пустом поле действует собственное значение SideInstaller; с другими значениями Apple может отказать во входе. Файл такой же, как у SideStore и siboot.",
    "Apple refuses “<macOS;…>”. Write “<Mac OS X;…>”.":
        "Apple не принимает «<macOS;…>». Напишите «<Mac OS X;…>».",
    "Discard changes": "Не сохранять изменения",
    "The client config can't be changed while an app is being installed or refreshed.":
        "Нельзя изменить настройки клиента, пока приложение устанавливается или продлевается.",
    "%@ can't be that: only plain letters, digits and signs, on one line.":
        "Недопустимое значение поля «%@»: только латинские буквы, цифры и знаки, в одну строку.",
    "Saved. Apple takes this for another device, so SideInstaller signs in again and may ask you for a code.":
        "Сохранено. Для Apple это другое устройство, поэтому SideInstaller войдёт заново и может попросить код.",
    "Saved.": "Сохранено.",
    "That's what %@ says. Save to use it.": "Это значения с %@. Сохраните, чтобы использовать их.",
    "Read %@. Save to use it.": "Файл %@ прочитан. Сохраните, чтобы использовать его.",

    // MARK: - Developer portal

    "Deleting %d of %d": "Удаление %d из %d",
    "Apple kept %d of %d: %@": "Apple оставила %d из %d: %@",
    "Saved. %@ gets its app groups once it's signed and installed again.":
        "Сохранено. %@ получит свои группы приложений, когда будет подписано и установлено заново.",
    "Apple sent no provisioning profile.": "Apple не прислала профиль обеспечения.",
    "Developer portal": "Портал разработчика",
    "Load": "Загрузить",
    "Refused": "Отказано",
    "App IDs": "App ID",
    "Provisioning profiles": "Профили обеспечения",
    "App groups": "Группы приложений",
    "Devices": "Устройства",
    "Search by name or identifier": "Поиск по имени или идентификатору",
    "Apple refused this list: %@": "Apple отказала в этом списке: %@",
    "Delete all": "Удалить все",
    "Each app signed for your team has one, by its bundle ID.":
        "У каждого приложения, подписанного для вашей команды, есть свой, по идентификатору пакета.",
    "A free Apple ID gets 10 in 7 days, and each expires after 7 days.":
        "Бесплатный Apple ID получает 10 за 7 дней, и каждый истекает через 7 дней.",
    "%d left now.": "Осталось: %d.",
    "What lets an app run on your team's devices. SideInstaller gets the one an app needs as it installs or refreshes it.":
        "Профили разрешают приложению работать на устройствах вашей команды. SideInstaller получает нужный при установке или продлении приложения.",
    "Apps in the same group share files. Which ones an app may use is set on its App ID.":
        "Приложения одной группы обмениваются файлами. Какие группы доступны приложению, задаётся в его App ID.",
    "Apps signed for your team run on these.":
        "На них работают приложения, подписанные для вашей команды.",
    "Register an App ID": "Зарегистрировать App ID",
    "Add an app group": "Добавить группу приложений",
    "Register a device": "Зарегистрировать устройство",
    "Nothing here yet.": "Здесь пока ничего нет.",
    "Save the file": "Сохранить файл",
    "Copy the identifier": "Скопировать идентификатор",
    "Disabled": "Отключено",
    "Copy the UDID": "Скопировать UDID",
    "Options": "Параметры",
    "Delete this App ID?": "Удалить этот App ID?",
    "Delete this profile?": "Удалить этот профиль?",
    "Delete all %d profiles?": "Удалить все профили (%d)?",
    "Delete this app group?": "Удалить эту группу приложений?",
    "Remove this device?": "Убрать это устройство?",
    "Its provisioning profiles go with it.": "Вместе с ним удалятся его профили обеспечения.",
    "It doesn't give back one of your 10: “%@” stays taken until %@, and an app that uses it can't be refreshed until then.":
        "Место из ваших 10 не вернётся: «%@» остаётся занятым до %@, и до тех пор приложение с ним нельзя продлить.",
    "“%@” goes from Apple's portal. Installed apps keep opening until they expire.":
        "«%@» исчезнет с портала Apple. Установленные приложения будут открываться, пока не истечёт их срок.",
    "Those made by hand too. Installed apps keep opening until they expire, and Apple makes a new profile at the next install or refresh.":
        "И созданные вручную тоже. Установленные приложения будут открываться, пока не истечёт их срок, а Apple создаст новый профиль при следующей установке или продлении.",
    "Apps that share files through “%@” can't once they're signed again.":
        "Приложения, которые обмениваются файлами через «%@», после новой подписи этого уже не смогут.",
    "Profiles made for “%@” stop counting for it. Apple may keep it in the list as disabled, and on a paid team it still takes its place this membership year.":
        "Профили, созданные для «%@», перестанут на него распространяться. Apple может оставить его в списке отключённым, а у платной команды он всё равно занимает место до конца года членства.",
    "Kind": "Тип",
    "iPhone, iPad or Apple Watch": "iPhone, iPad или Apple Watch",
    "The bundle ID the app is signed with.":
        "Идентификатор пакета, с которым подписано приложение.",
    "The identifier apps use for the group. It starts with “group.”.":
        "Идентификатор группы для приложений. Начинается с «group.».",
    "The device's UDID, as a computer shows it in Finder or iTunes.":
        "UDID устройства, как его показывает компьютер в Finder или iTunes.",
    "A bundle ID looks like com.example.app: letters, digits, dots and hyphens.":
        "Идентификатор пакета выглядит как com.example.app: буквы, цифры, точки и дефисы.",
    "An app group's identifier starts with “group.”, like group.com.example.app.":
        "Идентификатор группы приложений начинается с «group.», например group.com.example.app.",
    "That isn't a UDID: 40 letters and digits, or 8, a hyphen and 16.":
        "Это не UDID: нужно 40 букв и цифр либо 8, дефис и 16.",
    "Bundle ID": "Идентификатор пакета",
    "Expires": "Истекает",
    "Save profile": "Сохранить профиль",
    "None on.": "Ничего не включено.",
    "Add capabilities": "Добавить возможности",
    "It has app groups on. Apple tells which only in its profile.":
        "Группы приложений включены. Какие именно, Apple сообщает только в профиле.",
    "Read its app groups": "Прочитать группы приложений",
    "Your team's app groups aren't loaded.": "Группы приложений вашей команды не загружены.",
    "Your team has no app groups yet. Add one under App groups.":
        "У вашей команды ещё нет групп приложений. Добавьте группу в разделе «Группы приложений».",
    "Saving puts these in place of the ones it has.":
        "При сохранении эти группы заменят имеющиеся.",

    // MARK: - Client config and the daily refresh

    "You set the client config by hand, and Apple may not take it. Reset it in Settings › Anisette Server › Client config.":
        "Вы задали настройки клиента вручную, и Apple может их не принять. Сбросьте их в «Настройки» › «Сервер anisette» › «Настройки клиента».",
    "Refresh every day": "Продлевать каждый день",
    "In the Shortcuts app, make a new shortcut.":
        "В приложении «Быстрые команды» создайте новую команду.",
    "Add “Set VPN”, and have it connect to Loopback.":
        "Добавьте действие «Настроить VPN» с подключением к Loopback.",
    "Add SideInstaller's “Refresh All Apps”, then “Show Notification” with its result.":
        "Добавьте «Refresh All Apps» от SideInstaller, затем «Показать уведомление» с результатом.",
    "Under Automation, add “Time of Day”: Daily and Run Immediately. Then pick the shortcut.":
        "В разделе «Автоматизация» добавьте «Время суток»: «Ежедневно» и «Немедленный запуск». Затем выберите эту команду.",
    "Open Shortcuts": "Открыть Быстрые команды",

    // MARK: - JIT in LiveContainer, and from Shortcuts

    "LiveContainer doesn't have %@ any more, or hides or locks it. Load the apps again.":
        "У LiveContainer больше нет %@, или приложение скрыто либо заблокировано. Загрузите приложения снова.",
    "%@ isn't on this iPhone, or isn't signed so that a debugger can attach to it.":
        "%@ нет на этом iPhone, или приложение подписано так, что отладчик не может к нему подключиться.",
    "%@ quit before JIT was on.": "%@: приложение закрылось раньше, чем включился JIT.",
    "JIT is on for %@ already. Quit it, then try again.":
        "JIT для %@ уже включён. Закройте приложение и повторите попытку.",
    "JIT is being turned on for another app. Try again when it's done.":
        "JIT сейчас включается для другого приложения. Повторите попытку, когда это закончится.",
    "In LiveContainer": "В LiveContainer",
    "LiveContainer's apps couldn't be read: %@":
        "Не удалось прочитать приложения LiveContainer: %@",
    "No apps to list. Hidden and locked apps, and those LiveContainer shares with its copies, aren't shown.":
        "Приложений нет. Скрытые и заблокированные приложения, а также те, которыми LiveContainer делится со своими копиями, не показаны.",
    "Each opens straight in LiveContainer, with JIT on.":
        "Каждое открывается сразу в LiveContainer с включённым JIT.",

    // MARK: - My apps and Settings

    "Refresh them every day with Shortcuts": "Продлевать каждый день через Быстрые команды",
    "Set by hand": "Задано вручную",

    // MARK: - Sources: beta builds and screenshots

    "This is a build from before a release, so it may be unstable. It's installed over the copy on this iPhone, which keeps its data.":
        "Это сборка, вышедшая до релиза, она может работать нестабильно. Она установится поверх копии на этом iPhone, данные сохранятся.",
    "Beta builds": "Бета-сборки",
    "Builds from before a release. They may be unstable.":
        "Сборки, вышедшие до релиза. Они могут работать нестабильно.",
    "Screenshots": "Снимки экрана",

    // MARK: - App IDs: taking over a free one, and one for each extension

    "Use one that's free": "Взять свободный",
    "Or use one that's free": "Или взять свободный",
    "These App IDs belong to apps that are gone. The app you pick one for is installed under its bundle ID, and its updates and refreshes keep it.":
        "Эти App ID принадлежат приложениям, которых больше нет. Приложение, для которого вы выберете один из них, установится с его идентификатором пакета и сохранит его при обновлении и продлении.",
    "Its extensions get an App ID each, so signing registers %d. Each counts for 7 days.":
        "Каждое расширение получает свой App ID, поэтому при подписи регистрируется %d. Каждый учитывается 7 дней.",
    "An App ID for each extension": "App ID для каждого расширения",
    "An App ID for its extension takes one more of yours. Only for an app that's refused without it.":
        "App ID для его расширения займёт ещё один из ваших. Нужно только приложению, которому без этого отказано.",
    "An App ID for each extension takes %d more of yours. Only for an app that's refused without them.":
        "App ID для каждого расширения займут ещё %d из ваших. Нужно только приложению, которому без этого отказано.",
    "Used by %@": "Использует %@",
    "Free: no app uses it": "Свободен: ни одно приложение его не использует",
    "Used by": "Использует",
    "No app on this iPhone": "Ни одно приложение на этом iPhone",
    "%@ has an extension signed with the app's own profile, and it was refused that way.":
        "В %@ есть расширение, подписанное профилем самого приложения, и в таком виде приложению отказано.",
    "%@ has %d extensions signed with the app's own profile, and it was refused that way.":
        "В %@ есть расширения (%d), подписанные профилем самого приложения, и в таком виде приложению отказано.",
    "Its extensions were refused": "Его расширениям отказано",
    "With an App ID of its own it may work: that takes one more of your App IDs. Or leave it out under Customize.":
        "Со своим App ID оно может заработать: это займёт ещё один ваш App ID. Или уберите его в разделе «Настроить».",
    "With an App ID each they may work: that takes %d more of your App IDs. Or leave extensions out under Customize.":
        "Если у каждого будет свой App ID, они могут заработать: это займёт ещё %d ваших App ID. Или уберите расширения в разделе «Настроить».",
    "Give each an App ID": "Дать каждому App ID",

    // MARK: - Deleting an app, signing it again and updating all

    "An install is already running. Wait for it to finish, then update.":
        "Установка уже идёт. Дождитесь её окончания и затем обновите.",
    "An install is already running. Wait for it to finish, then delete the app.":
        "Установка уже идёт. Дождитесь её окончания и затем удалите приложение.",
    "Nothing was updated.": "Ничего не обновлено.",
    "Downloading %@": "Загрузка %@",
    "Updating %@": "Обновление %@",
    "Updated %d of %d apps.": "Обновлено приложений: %d из %d.",
    "Updated %@.": "%@: обновлено.",
    "The app and its data are deleted from this iPhone.":
        "Приложение и его данные будут удалены с этого iPhone.",
    "Your apps are being refreshed. Wait for that to finish, then try again.":
        "Ваши приложения сейчас продлеваются. Дождитесь окончания и повторите попытку.",
    "What the source has for %@ isn't an IPA.":
        "Файл, который источник предлагает для %@, — не IPA.",
    "The source has another app there now (%@).": "Теперь в источнике там другое приложение (%@).",
    "SideInstaller doesn't have its IPA any more.": "У SideInstaller больше нет его IPA.",
    "Update %@?": "Обновить %@?",
    "Update %d apps?": "Обновить приложения (%d)?",
    "Update all": "Обновить все",
    "They're downloaded from their sources, signed and installed over the copies on this iPhone, which keep their data.":
        "Они будут загружены из своих источников, подписаны и установлены поверх копий на этом iPhone, а их данные сохранятся.",

    // MARK: - Apple Watch

    "Tap Trust on your Apple Watch": "Нажмите «Доверять» на Apple Watch",
    "Installing on your Apple Watch": "Установка на Apple Watch",
    "Not on the Watch yet": "Ещё не на Watch",
    "Your Apple Watch asks whether to trust SideInstaller, this one time. Keep it unlocked and close to your iPhone.":
        "Только в этот раз Apple Watch спросят, доверять ли SideInstaller. Держите их разблокированными и рядом с iPhone.",
    "Skip the Apple Watch app": "Пропустить приложение для Apple Watch",
    "Install on Apple Watch": "Установить на Apple Watch",
    "Its Apple Watch app goes to the Watch paired with this iPhone, and needs App IDs of its own.":
        "Его приложение для Apple Watch установится на часы, сопряжённые с этим iPhone. Ему нужны свои App ID.",
    "Install its Apple Watch app": "Установить приложение для Apple Watch",
    "Its Apple Watch app was left out: no paired Apple Watch was found.":
        "Приложение для Apple Watch пропущено: сопряжённые Apple Watch не найдены.",
    "Its Apple Watch app doesn't run on this Watch.":
        "Приложение для Apple Watch не работает на этих часах.",
    "Its Apple Watch app wasn't installed. Unlock the Watch, keep it close and refresh the app to try again.":
        "Приложение для Apple Watch не установлено. Разблокируйте часы, держите их рядом и продлите приложение, чтобы повторить попытку.",
    "Its Apple Watch app wasn't refreshed: %@": "Приложение для Apple Watch не продлено: %@",

    // MARK: - Apple TV

    "That Apple TV isn't paired any more.": "Этот Apple TV больше не сопряжён.",
    "Join Wi-Fi first: the Apple TV has to be on the same network as this iPhone.":
        "Сначала подключитесь к Wi-Fi: Apple TV должен быть в той же сети, что и этот iPhone.",
    "Connecting to %@": "Подключение к %@",
    "%@ no longer accepts SideInstaller's pairing. Pair it again.":
        "%@ больше не принимает сопряжение с SideInstaller. Выполните сопряжение заново.",
    "%@ doesn't answer. Turn it on, on the same Wi-Fi as this iPhone, then try again.":
        "%@ не отвечает. Включите его в той же сети Wi-Fi, что и этот iPhone, и повторите попытку.",
    "Looking for an Apple TV": "Поиск Apple TV",
    "SideInstaller found no Apple TV that's ready to pair. On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices and stay on that page, then try again. If it's open already, check that Local Network is on for SideInstaller in this iPhone's Settings.":
        "SideInstaller не нашёл Apple TV, готового к сопряжению. На Apple TV откройте «Настройки» › «Пульты и устройства» › «Приложение Remote и устройства», оставайтесь на этой странице и повторите попытку. Если она уже открыта, проверьте в Настройках этого iPhone, что для SideInstaller включена «Локальная сеть».",
    "Paired with %@, but it doesn't answer yet. Try to install an app in a moment.":
        "Сопряжение с %@ выполнено, но ответа пока нет. Попробуйте установить приложение чуть позже.",
    "The Apple TV wants a pause after so many tries. Pair again in %d seconds.":
        "После стольких попыток Apple TV просит подождать. Повторите сопряжение через %d с.",
    "The Apple TV didn't finish pairing. Open its Remote App and Devices page again, then try again.":
        "Apple TV не завершил сопряжение. Снова откройте на нём страницу «Приложение Remote и устройства» и повторите попытку.",
    "That wasn't the code. Open the Remote App and Devices page on the Apple TV again, then try again.":
        "Код неверный. Снова откройте на Apple TV страницу «Приложение Remote и устройства» и повторите попытку.",
    "Paired with %@.": "Сопряжение с %@ выполнено.",
    "Turn on Developer Mode there too: Settings › Privacy & Security › Developer Mode.":
        "Включите режим разработчика и там: «Настройки» › «Конфиденциальность и безопасность» › «Режим разработчика».",
    "Signing %@": "Подпись %@",
    "This Apple TV already has three apps signed with a free Apple ID, the most tvOS allows, counting expired ones. Delete one of them, then try again.":
        "На этом Apple TV уже есть три приложения, подписанные бесплатным Apple ID. Больше tvOS не разрешает, считая и просроченные. Удалите одно из них и повторите попытку.",
    "%@ isn't an Apple TV app.": "%@ — не приложение для Apple TV.",
    "SideInstaller can't read that IPA any more. Import it again.":
        "SideInstaller больше не может прочитать этот IPA. Импортируйте его заново.",
    "%@ needs tvOS %@ or later, and this Apple TV runs tvOS %@.":
        "Для %@ нужна tvOS %@ или новее, а на этом Apple TV — tvOS %@.",
    "Signing in to Apple": "Вход в Apple",
    "%@ is on %@.": "%@ на %@.",
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Import it and install it again.":
        "На этот раз %@ нужно подписать заново, а у SideInstaller нет IPA, из которого установлено приложение. Импортируйте его и установите приложение снова.",
    "SideInstaller hasn't installed an app on an Apple TV yet, so there's nothing to refresh.":
        "SideInstaller ещё не устанавливал приложений на Apple TV, поэтому продлевать нечего.",
    "Deleting %@": "Удаление %@",
    "Forget %@?": "Забыть %@?",
    "Forget": "Забыть",
    "To install apps there again, pair it again.":
        "Чтобы снова устанавливать туда приложения, выполните сопряжение заново.",
    "SideInstaller can't refresh its apps any more: each stops opening once its days run out.":
        "SideInstaller больше не сможет продлевать приложения на нём: каждое перестанет открываться, когда закончатся его дни.",
    "Stopping after this step": "Остановка после этого шага",
    "That wasn't the code. Type the new one the Apple TV shows.":
        "Код неверный. Введите новый код с экрана Apple TV.",
    "Type the code the Apple TV shows.": "Введите код с экрана Apple TV.",
    "Code": "Код",
    "Pair": "Создать пару",
    "Which Apple TV?": "Какой Apple TV?",
    "Pair another Apple TV": "Подключить другой Apple TV",
    "Pair your Apple TV": "Подключите свой Apple TV",
    "Connect the Apple TV and this iPhone to the same network.":
        "Подключите Apple TV и этот iPhone к одной сети.",
    "On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices, and stay on that page.":
        "На Apple TV откройте «Настройки» › «Пульты и устройства» › «Приложение Remote и устройства» и оставайтесь на этой странице.",
    "Tap Pair here, then type the code the Apple TV shows.":
        "Нажмите здесь «Создать пару», затем введите код с экрана Apple TV.",
    "Apps made for Apple TV are signed with your Apple ID, as on this iPhone, and last 7 days on a free one.":
        "Приложения для Apple TV подписываются вашим Apple ID, как и на этом iPhone, и с бесплатным Apple ID работают 7 дней.",
    "SideInstaller hasn't put an app there yet.":
        "SideInstaller ещё не устанавливал туда приложений.",
    "Install an app": "Установить приложение",
    "Install on %@": "Установить на %@",
    "Only apps made for Apple TV (tvOS) run there. They use your Apple ID's App IDs, too.":
        "Там работают только приложения для Apple TV (tvOS). Они тоже занимают App ID вашего Apple ID.",
    "Installed on": "Установлено на",
    "Sign again": "Подписать заново",
    "Delete app": "Удалить приложение",
    "Delete %@?": "Удалить %@?",
    "The app and its data are deleted from the Apple TV.":
        "Приложение и его данные будут удалены с Apple TV.",
    "On Apple TV": "На Apple TV",
    "Minimum tvOS": "Минимальная tvOS",
    "SideInstaller is busy with your Apple TV. Wait for it to finish, then try again.":
        "SideInstaller занят вашим Apple TV. Дождитесь окончания и повторите попытку.",
    "Apple wouldn't register the Apple TV (%@).": "Apple не зарегистрировала Apple TV (%@).",
    "%@ is an Apple TV app. Install it from Tools › Apple TV.":
        "%@ — приложение для Apple TV. Установите его в «Инструменты» › «Apple TV».",

    // MARK: - LiveContainer: its copies, and installing into it

    "It takes no App ID there, and isn't one of a free Apple ID's 3 apps.":
        "Там оно не занимает App ID и не входит в 3 приложения бесплатного Apple ID.",
    "Install as": "Установить как",
    "LiveContainer2 and 3 open the apps you convert to shared apps in LiveContainer, so two of those can be open at once. Install LiveContainer itself first. Each copy counts as one of the three apps a free Apple ID allows.":
        "LiveContainer2 и 3 открывают приложения, которые вы сделали общими в LiveContainer, поэтому открытыми могут быть сразу два. Сначала установите сам LiveContainer. Каждая копия считается одним из трёх приложений, которые разрешает бесплатный Apple ID.",
    "Install LiveContainer with this Apple ID first: its copies share its apps.":
        "Сначала установите LiveContainer с этим Apple ID: его копии используют его приложения.",
    "SideInstaller makes copies of LiveContainer with an Apple ID only. Pick yours under Settings › Signing.":
        "SideInstaller создаёт копии LiveContainer только с Apple ID. Выберите свой в «Настройки» › «Подпись».",
    "Opening LiveContainer": "Открывается LiveContainer",
    "LiveContainer has %@ and installs it now.": "LiveContainer получил %@ и сейчас устанавливает.",
    "Waiting for LiveContainer to ask for %@": "Ожидание, пока LiveContainer запросит %@",
    "LiveContainer is getting %@": "LiveContainer получает %@",
    "LiveContainer stopped reading the app. Try again.":
        "LiveContainer прекратил чтение приложения. Повторите попытку.",
    "LiveContainer didn't ask for the app. Open it, close what runs in it, then try again.":
        "LiveContainer не запросил приложение. Откройте его, закройте то, что в нём запущено, и повторите попытку.",

    // MARK: - Links that add a source

    "Add this source?": "Добавить этот источник?",
    "Its apps, their updates and its news show under Sources. Only add a source you trust: anyone can publish one.":
        "Его приложения, их обновления и новости появятся в разделе «Источники». Добавляйте только те источники, которым доверяете: опубликовать источник может кто угодно.",
    "That link has no source in it. It needs ?url= followed by the https:// address of the source.":
        "В этой ссылке нет источника. Нужен параметр ?url= с адресом источника https://.",
    "That link names no app. It needs ?app= followed by the app's bundle ID.":
        "В этой ссылке не указано приложение. Нужен параметр ?app= с идентификатором пакета приложения.",

    // MARK: - Sources: news, and their links in and out

    "There's no source link in it.": "Здесь нет ссылок на источники.",
    "Added %d sources.": "Добавлено источников: %d.",
    "Added 1 source.": "Добавлен 1 источник.",
    "You already had %d of them.": "Уже были у вас: %d.",
    "You already had 1 of them.": "Уже был у вас: 1.",
    "%d more": "ещё %d",
    "Not added: %@": "Не добавлены: %@",
    "News": "Новости",
    "Show all %d": "Показать все (%d)",
    "Copy the links": "Скопировать ссылки",
    "Save as a file": "Сохранить как файл",
    "Import sources": "Импортировать источники",
    "Copy a link that adds it": "Скопировать ссылку, которая его добавляет",
    "Read this source": "Читать этот источник",
    "Show its news": "Показывать его новости",
    "Paste the links of sources, one under the other, or choose a file with them.":
        "Вставьте ссылки на источники, по одной в строке, или выберите файл с ними.",
    "Choose a file": "Выбрать файл",
    "Show %@": "Показать %@",
    "Read more": "Читать дальше",

    // MARK: - JIT: own scripts and Home Screen icons

    "%@ stopped: %@": "%@: остановлен. %@",
    "In Settings, tap Profile Downloaded, then Install. After that, the icon for %@ is on the Home Screen.":
        "В Настройках нажмите «Профиль загружен», затем «Установить». После этого значок %@ появится на экране «Домой».",
    "Safari didn't take the profile. Try again, and tap Allow when Safari asks.":
        "Safari не принял профиль. Повторите попытку и нажмите «Разрешить», когда Safari спросит.",
    "LiveContainer's script": "Скрипт LiveContainer",
    "%@ isn't a script SideInstaller can keep: a .js file up to 512 KB.":
        "SideInstaller не может сохранить %@ как скрипт: нужен файл .js до 512 КБ.",
    "%@ isn't a script that can run: %@": "%@ нельзя запустить как скрипт: %@",
    "Add to the Home Screen": "Добавить на экран «Домой»",
    "Open Safari": "Открыть Safari",
    "An icon that opens %@ with JIT, through SideInstaller. Safari asks about a profile: tap Allow, then Done. Then, in Settings, tap Profile Downloaded and Install.":
        "Значок, который открывает %@ с JIT через SideInstaller. Safari спросит о профиле: нажмите «Разрешить», затем «Готово». После этого в Настройках нажмите «Профиль загружен» и «Установить».",
    "Remove %@?": "Убрать %@?",
    "Apps that use it go back to Auto.": "Приложения, которые его используют, вернутся к «Авто».",
    "Home Screen icon": "Значок на экране «Домой»",
    "Your own scripts": "Ваши собственные скрипты",
    "JIT scripts made for StikDebug (.js). Pick one in the menu under an app's name.":
        "Скрипты JIT, сделанные для StikDebug (.js). Выберите скрипт в меню под названием приложения.",
    "Import a script": "Импортировать скрипт",
    "With JIT on, as soon as this iPhone's debugger is ready.":
        "С включённым JIT, как только будет готов отладчик этого iPhone.",

    // MARK: - Mobile Data Mode with Clash Mi

    "No Wi-Fi around? With the free app Clash Mi in place of WireGuard it works on mobile data too: SideInstaller's Settings show how, under Backup connection.":
        "Рядом нет Wi-Fi? С бесплатным приложением Clash Mi вместо WireGuard всё работает и на сотовых данных: как это сделать, показано в настройках SideInstaller, в разделе «Запасное подключение».",
    "Use mobile data": "Использовать сотовые данные",
    "On mobile data": "На сотовых данных",
    "On mobile data, SideInstaller connects with Mobile Data Mode, which needs a VPN that keeps going in Airplane Mode. WireGuard pauses then; the free app Clash Mi doesn't.":
        "На сотовых данных SideInstaller подключается в режиме сотовых данных, а для него нужен VPN, который продолжает работать в авиарежиме. WireGuard в нём останавливается, а бесплатное приложение Clash Mi — нет.",
    "Get Clash Mi from the App Store.": "Загрузите Clash Mi из App Store.",
    "Tap Add to Clash Mi, then Add there.":
        "Нажмите «Добавить в Clash Mi», затем «Добавить» в самом приложении.",
    "In Clash Mi, pick the profile SideInstaller and connect. Then come back here.":
        "В Clash Mi выберите профиль SideInstaller и подключитесь. Затем вернитесь сюда.",
    "Add to Clash Mi": "Добавить в Clash Mi",
    "Waiting for Clash Mi to add the profile…": "Ожидание, пока Clash Mi добавит профиль…",
    "It works on Wi-Fi too. Unlike WireGuard's, this VPN carries all of this iPhone's traffic, which goes on as it is.":
        "Работает и по Wi-Fi. В отличие от WireGuard, через этот VPN идёт весь трафик этого iPhone, и дальше он идёт без изменений.",
    "Clash Mi has the profile. Pick SideInstaller in it and connect.":
        "Профиль уже в Clash Mi. Выберите там SideInstaller и подключитесь.",
    "Clash Mi isn't installed on this iPhone.": "Clash Mi не установлен на этом iPhone.",
    "Clash Mi didn't add the profile. Tap Add to Clash Mi, then Add there.":
        "Clash Mi не добавил профиль. Нажмите «Добавить в Clash Mi», затем «Добавить» в самом приложении.",

    // MARK: - Proxy

    "Proxy": "Прокси",
    "The proxy can't be reached. Check its address and port.":
        "Не удалось связаться с прокси. Проверьте адрес и порт.",
    "That isn't a proxy of this kind.": "Это прокси другого типа.",
    "The proxy refused the user name or password.": "Прокси не принял имя пользователя или пароль.",
    "The proxy answers, but the internet can't be reached through it.":
        "Прокси отвечает, но интернет через него недоступен.",
    "The proxy didn't answer in time.": "Прокси не ответил вовремя.",
    "The proxy is connected.": "Прокси подключён.",
    "The proxy is connected, but %@ doesn't answer through it.":
        "Прокси подключён, но %@ через него не отвечает.",
    "Use the proxy": "Использовать прокси",
    "For a network that blocks Apple or GitHub. Signing in, the sources and downloads go through it; installing on this iPhone doesn't.":
        "Для сети, которая блокирует Apple или GitHub. Вход, источники и загрузки идут через прокси, а установка на этот iPhone — нет.",
    "Address and port": "Адрес и порт",
    "User name, if it has one": "Имя пользователя, если есть",
    "Password (unchanged)": "Пароль (без изменений)",
    "Password, if it has one": "Пароль, если есть",
    "Connect": "Подключить",
    "Connecting…": "Подключение…",
    "Type its address and port, such as proxy.example.com:8080.":
        "Введите адрес и порт, например proxy.example.com:8080.",
    "Remove the proxy": "Удалить прокси",

    // MARK: - About

    "Where taking over App IDs, Apple TV, the Apple Watch and more come from. By barismd, MIT.":
        "Отсюда пришли повторное использование App ID, Apple TV, Apple Watch и многое другое. Автор: barismd, MIT.",
    "How an app gets to the Apple Watch through the iPhone. By AdminZachary, MIT.":
        "Как приложение попадает на Apple Watch через iPhone. Автор: AdminZachary, MIT.",

    // MARK: - Certificates iOS refuses, and SideInstaller updating itself

    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. Under Tools › Certificates, revoke the one SideInstaller signs with, then try again: it gets a new one.":
        "iOS сообщает, что сертификат, которым подписано это приложение, больше не действителен: он отозван или истёк. В «Инструменты» › «Сертификаты» отзовите тот, которым подписывает SideInstaller, и повторите попытку: он получит новый.",
    "iOS says your certificate “%@” is no longer valid: it was revoked or has run out. Import another one under Settings › Signing, or pick your Apple ID there.":
        "iOS сообщает, что ваш сертификат «%@» больше не действителен: он отозван или истёк. Импортируйте другой в «Настройки» › «Подпись» или выберите там свой Apple ID.",
    "This app's provisioning profile is banned (0xe8008024), so the device won't install it. Signing it again probably won't help: sign in with another Apple ID.":
        "Профиль обеспечения этого приложения заблокирован (0xe8008024), поэтому устройство его не установит. Повторная подпись, скорее всего, не поможет: войдите с другим Apple ID.",
    "Your provisioning profile “%@” is banned (0xe8008024), so iOS won't install apps signed with it. Import another certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "Ваш профиль обеспечения «%@» заблокирован (0xe8008024), поэтому iOS не установит подписанные им приложения. Импортируйте другой сертификат и профиль в «Настройки» › «Подпись» или выберите там свой Apple ID.",
    "iOS refused your certificate":
        "iOS отклонила ваш сертификат",
    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. If this iPhone's date is wrong, set it right and tap Install again. Otherwise revoke the certificate: SideInstaller gets a new one and the install continues. It can't be undone.":
        "iOS сообщает, что сертификат, которым подписано это приложение, больше не действителен: он отозван или истёк. Если на этом iPhone неверная дата, исправьте её и снова нажмите «Установить». Иначе отзовите сертификат: SideInstaller получит новый, и установка продолжится. Это нельзя отменить.",
    "SideInstaller closes when the new version is in place. That's iOS replacing it, not a crash: open it again from the Home Screen.":
        "SideInstaller закроется, когда новая версия будет на месте. Это iOS заменяет его, а не сбой: снова откройте его с экрана «Домой».",
    "Open it again in a moment.":
        "Откройте снова чуть позже.",
    "This is the new SideInstaller, version %@. iOS closed the old one to put it in place.":
        "Это новый SideInstaller, версия %@. iOS закрыла старый, чтобы поставить его на место.",
]

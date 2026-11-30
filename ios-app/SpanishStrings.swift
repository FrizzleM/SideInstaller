import Foundation

/// Spanish translations, keyed by the English string passed to `L(_:)`. Missing
/// keys fall back to English. Keep `%@`/`%d` placeholders, and leave product and
/// third-party UI names in English.

let spanishStrings: [String: String] = [

    // MARK: - Shared

    "Expiry date": "Caducidad",
    "%@（已过期）": "%@ (caducado)",
    "%@（今天到期）": "%@ (caduca hoy)",
    "%@（剩 %d 天）": "%@ (quedan %d días)",
    "Signed date": "Fecha de firma",
    "Bundle ID": "Bundle ID",
    "Not enough free space on this iPhone to download this IPA — it needs %@, but only %@ is free. Free some space and try again.":
        "No hay suficiente espacio libre en este iPhone para descargar este IPA: necesita %@, pero solo quedan %@ libres. Libera espacio e inténtalo de nuevo.",
    "Free space: %@": "Espacio libre: %@",
    "Apple ID":
        "Apple ID",
    "Cancel": "Cancelar",
    "Copy": "Copiar",
    "Copy logs": "Copiar registros",
    "Email": "Correo electrónico",
    "No unsigned IPA in the library.":
        "No hay ningún IPA sin firmar en la biblioteca.",
    "Once the install starts, tap the Install button at the bottom to see progress.":
        "Cuando empiece la instalación, toca el botón Instalar de abajo para ver el progreso.",
    "Password": "Contraseña",
    "Install": "Instalar",
    // U-UI (0.9.102): new tab bar / source + file list redesign.
    "Apps": "Apps",
    "Pick an IPA to install with your Apple ID.":
        "Elige un IPA para instalar con tu ID de Apple.",
    "Signing method":
        "Método de firma",
    "Sources": "Fuentes",
    "AppStore": "AppStore",
    "企业证书":
        "Certificado empresarial",
    "用 Apple ID 安装":
        "Instalar con ID de Apple",
    "软件源": "Fuentes de software",
    "文件列表": "Lista de archivos",
    "筛选": "Filtrar",
    "正在刷新数据中…": "Actualizando los datos…",
    "最后更新：%@": "Última actualización: %@",
    "应用文件夹库": "Biblioteca de carpetas de apps",
    "应用 - %@": "App - %@",
    "No downloaded IPAs. Ones you install from a source or a file are cached here.": "No hay IPA descargados. Los instalados desde una fuente o un archivo quedan en caché aquí.",
    "%d 个 IPA · %@": "%d IPA · %@",
    "清空全部": "Borrar todo",
    "清空全部 %d 个下载？": "¿Borrar las %d descargas?",
    "还没有文件。点上面「导入文件」放 IPA 进来，或在源页面下载后这里会出现。": "Aún no hay archivos. Toca «Importar archivo» arriba para añadir un IPA, o descarga uno desde la página de fuentes.",
    "文件库里还没有没签过的 IPA。去文件页导入一个，或者去设置里的企业证书页点「从文件导入」。": "Aún no hay IPA sin firmar en la biblioteca. Importa uno desde la página Archivos o toca «Importar archivo» en la página de certificados empresariales en Ajustes.",
    "先去设置里的企业证书页，把证书、描述文件和密码备齐。": "Primero prepara el certificado, el perfil y la contraseña en el grupo de certificados de la página de certificados empresariales en Ajustes.",
    "还没有已签名的 IPA。用设置里企业证书页的「仅签名」签好就会存到这里，随时能装、能分享。": "Aún no hay IPA firmados. Firma uno con «Solo firmar» en la página de certificados empresariales en Ajustes: quedará aquí, listo para instalar y compartir.",
    "Installing": "Instalando",
    "Installed": "Instalado",
    "Install history": "Historial de instalaciones",
    "No installs yet.": "Aún no hay instalaciones.",
    "Something went wrong": "Algo ha ido mal",
    "an app by Frizzle": "una app de Frizzle",
    "device": "dispositivo",

    // MARK: - Welcome

    "I have accepted the": "Acepto los",
    "Start": "Comenzar",

    // Pre-iOS 27: the pairing file has to be imported

    "You'll need a pairing file": "Necesitarás un archivo de emparejamiento",
    "Free Apple ID limits": "Límites del ID de Apple gratuito",
    "A free Apple ID signs apps for 7 days, with at most 3 apps, 10 App IDs a week, and 3 devices. Enterprise certificates don't have these limits.": "Un ID de Apple gratuito firma apps por 7 días, con un máximo de 3 apps, 10 ID de app por semana y 3 dispositivos. Los certificados empresariales no tienen estos límites.",
    "This iPhone runs iOS %@. Only iOS %@ can pair with itself, so you'll have to make a pairing file on a computer — with jitterbugpair or pymobiledevice3 — and import it in the app. SideInstaller walks you through it.":
        "Este iPhone usa iOS %@. Solo iOS %@ puede emparejarse consigo mismo, así que tendrás que crear un archivo de emparejamiento en un ordenador — con jitterbugpair o pymobiledevice3 — e importarlo en la app. SideInstaller te guía paso a paso.",

    // iOS 27 runs on this iPhone: recommended at setup

    "Update to iOS %@": "Actualiza a iOS %@",
    "This iPhone can run iOS %@, where SideInstaller works without a computer: the iPhone pairs with itself, so there's no pairing file to make. Update in Settings › General › Software Update.":
        "Este iPhone puede usar iOS %@, con el que SideInstaller funciona sin ordenador: el iPhone se empareja consigo mismo, así que no hace falta crear un archivo de emparejamiento. Actualiza en Ajustes › General › Actualización de software.",
    "OK": "Aceptar",

    // MARK: - Account setup & Settings › Account

    "Sign in with your Apple ID": "Inicia sesión con tu Apple ID",
    "Don't worry, these are stored locally":
        "Tranquilo, se guardan solo en este iPhone",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in.":
        "Se guarda en el llavero de este iPhone y solo se envía a Apple al iniciar sesión.",
    "Continue": "Continuar",
    "Set this up later": "Configurarlo más tarde",
    "Add Apple ID": "Añadir Apple ID",
    "Edit Apple ID": "Editar Apple ID",
    "Save": "Guardar",
    "Enter the password again to save this Apple ID.":
        "Introduce de nuevo la contraseña para guardar este Apple ID.",
    "Account": "Cuenta",
    "In use": "En uso",
    "Edit": "Editar",
    "Remove": "Eliminar",
    "No Apple ID saved yet. Add one and SideInstaller will use it for every sign-in.":
        "Aún no hay ningún Apple ID guardado. Añade uno y SideInstaller lo usará en cada inicio de sesión.",
    "Remove this Apple ID?": "¿Eliminar este Apple ID?",
    "“%@” and its saved password will be deleted from this iPhone. Nothing changes on your Apple account.":
        "“%@” y su contraseña guardada se borrarán de este iPhone. Tu cuenta de Apple no cambia.",
    "This iPhone's keychain refused to store the password (error %d), so it's kept only until SideInstaller quits.":
        "El llavero de este iPhone no ha aceptado guardar la contraseña (error %d), así que solo se conserva mientras SideInstaller esté abierto.",
    "No Apple ID saved. Add one in Settings › Account.":
        "No hay ningún Apple ID guardado. Añade uno en Ajustes › Cuenta.",

    "Add your Apple ID": "Añade tu Apple ID",
    "Open Settings with the gear at the top right.":
        "Abre los Ajustes con el engranaje de la esquina superior derecha.",
    "Under Account, tap “Add Apple ID” and enter your email and password.":
        "En la sección Cuenta, toca “Añadir Apple ID” e introduce tu correo y tu contraseña.",

    // MARK: - Tabs, Tools menu & two-factor prompt

    "Tools": "Herramientas",

    // MARK: - Tabs & two-factor prompt

    "Pairing": "Emparejamiento",
    "Certificates": "Certificados",
    "Two-Factor Code": "Código de verificación",
    "6-digit code": "Código de 6 dígitos",
    "Enter the code Apple just sent to your trusted device.":
        "Introduce el código que Apple acaba de enviar a tu dispositivo de confianza.",
    "Enter the code Apple texted to %@.":
        "Introduce el código que Apple ha enviado por SMS al %@.",
    "Enter the code Apple texted to your phone.":
        "Introduce el código que Apple ha enviado por SMS a tu teléfono.",
    "Apple is calling %@. Enter the code you hear.":
        "Apple está llamando al %@. Introduce el código que oigas.",
    "Apple is calling your phone. Enter the code you hear.":
        "Apple está llamando a tu teléfono. Introduce el código que oigas.",
    "Choose how Apple should send your verification code.":
        "Elige cómo quieres que Apple te envíe el código de verificación.",
    "Choose How to Get a Code":
        "Elige cómo recibir el código",
    "Verify":
        "Verificar",
    "Didn't get it?":
        "¿No lo has recibido?",
    "Send a new code to my devices":
        "Enviar un código nuevo a mis dispositivos",
    "Text me a new code":
        "Enviarme un código nuevo por SMS",
    "Call me again":
        "Volver a llamarme",
    "Send a code to my Apple devices":
        "Enviar un código a mis dispositivos Apple",
    "Text %@":
        "SMS al %@",
    "Call %@":
        "Llamar al %@",
    "Checking the code…":
        "Comprobando el código…",
    "Requesting a new code…":
        "Solicitando un código nuevo…",
    "Sending a code to your devices…":
        "Enviando un código a tus dispositivos…",
    "Texting a code to %@…":
        "Enviando un código por SMS al %@…",
    "Calling %@…":
        "Llamando al %@…",

    // MARK: - Install tab

    "Tunnel connected": "Túnel conectado",
    "Tunnel off": "Túnel desactivado",
    "Update available": "Actualización disponible",
    "SideInstaller %@ is still being published — try again later.": "SideInstaller %@ todavía se está publicando — inténtalo de nuevo más tarde.",
    "SideInstaller %@ is available — you're on %@.":
        "SideInstaller %@ ya está disponible — tienes instalada la %@.",
    "Get the latest version": "Obtener la última versión",
    "Release": "Canal",
    "Reinstall": "Reinstalar",
    "Install %@": "Instalar %@",
    "Custom .ipa": "IPA personalizado",
    "Import .ipa": "Importar .ipa",
    "Importing…": "Importando…",
    "Replace": "Sustituir",
    "or": "o",
    "Paste a download link": "Pega un enlace de descarga",
    "SideInstaller recognizes this as %@ and sets it up just like its own download.":
        "SideInstaller lo reconoce como %@ y lo configura igual que si lo hubiera descargado él mismo.",
    "Downloading… %d%%": "Descargando… %d%%",
    "Downloading": "Descargando",
    "Queued": "En cola",
    "iOS %@ required": "Se requiere iOS %@",
    "This iPhone runs iOS %@, which SideInstaller can't install on. Update to iOS %@ or later in Settings › General › Software Update.":
        "Este iPhone tiene iOS %@, y con esa versión SideInstaller no puede instalar nada. Actualiza a iOS %@ o posterior en Ajustes › General › Actualización de software.",
    "Pairing code": "Código de emparejamiento",
    "Type this into the prompt in Settings.":
        "Escribe este código en el mensaje que aparece en Ajustes.",
    "Install stopped": "Instalación detenida",
    "Close": "Cerrar",
    "Yes": "Sí",
    "No": "No",
    "Closing this popup will end the process. Are you sure?":
        "Cerrar esta ventana terminará el proceso. ¿Seguro que quieres cerrarla?",
    "Cancel the install?": "¿Cancelar la instalación?",
    "%@ is installed. Finish the trust step above to open it.":
        "%@ ya está instalado. Completa el paso de confianza de arriba para abrirlo.",
    "%@ is installed. Finish the trust step below to open it.":
        "%@ ya está instalado. Completa el paso de confianza de abajo para abrirlo.",
    "Success: last steps": "Listo: últimos pasos",
    "Action needed": "Necesita tu atención",
    "Step %@ of %@": "Paso %@ de %@",
    "Show all steps": "Mostrar todos los pasos",
    "Show fewer steps": "Mostrar menos pasos",

    // MARK: - LocalDevVPN

    "Connect LocalDevVPN to scan and install. The write runs over its tunnel.":
        "Conecta LocalDevVPN para buscar e instalar. La escritura se hace por su túnel.",
    "Connect LocalDevVPN. Spoofing runs over its tunnel, like everything else here.":
        "Conecta LocalDevVPN. La simulación pasa por su túnel, como todo lo demás aquí.",
    "LocalDevVPN isn't connected. Connect it, then try again.":
        "LocalDevVPN no está conectada. Conéctala e inténtalo de nuevo.",
    "No loopback VPN is connected, and automatic tunnel start is off. Turn on “Start LocalDevVPN when needed” in Settings, then tap Install again.": "No hay ninguna VPN de loopback conectada y el inicio automático del túnel está desactivado. Activa «Iniciar LocalDevVPN cuando sea necesario» en Ajustes y vuelve a tocar Instalar.",
    "Connect LocalDevVPN": "Conecta LocalDevVPN",
    "Install LocalDevVPN from the App Store and open it.":
        "Instala LocalDevVPN desde la App Store y ábrela.",
    "If GitHub is blocked where you are, use a VPN that can proxy your traffic too: iOS runs one VPN at a time, so a local-only tunnel leaves nothing to download SideStore through.":
        "Si GitHub está bloqueado donde estás, usa una VPN que también pueda enrutar tu tráfico: iOS ejecuta una VPN a la vez, así que un túnel solo local no deja por dónde descargar SideStore.",

    // MARK: - Install steps

    "Connect the VPN": "Conectar la VPN",
    "Get pairing file": "Obtener el archivo de emparejamiento",
    "Open the device link": "Abrir el enlace con el dispositivo",
    "Sign in to Apple ID": "Iniciar sesión en el Apple ID",
    "Download %@": "Descargar %@",
    "Use your imported IPA": "Usar tu IPA importado",
    "Use a custom .ipa instead": "Usar un .ipa personalizado",
    "Pick an .ipa to install.": "Elige el .ipa que quieres instalar.",
    "Signed with the Apple ID and installed as it is, without a pairing file.": "Se firma con el Apple ID y se instala tal cual, sin archivo de emparejamiento.",
    "Open %@.": "Abre %@.",
    "Sign the app": "Firmar la app",
    "Finish setup": "Finalizar la configuración",

    // MARK: - Pairing tab

    "Pairing file ready": "Archivo de emparejamiento listo",
    "No pairing file": "Sin archivo de emparejamiento",
    "Pairing file": "Archivo de emparejamiento",
    "Pairing file is being generated. Wait for it to finish, then try again.": "El archivo de emparejamiento se está generando. Espera a que termine y vuelve a intentarlo.",
    "Pairing…": "Emparejando…",
    "Regenerate": "Regenerar",
    "Generate pairing file": "Generar archivo de emparejamiento",
    "Export pairing file": "Exportar archivo de emparejamiento",
    "Pair in Settings": "Empareja en Ajustes",
    "Install into an app": "Instalar en una app",
    "Scanning": "Buscando",
    "Rescan apps": "Buscar apps otra vez",
    "Scan installed apps": "Buscar apps instaladas",
    "%d supported app installed": "%d app compatible instalada",
    "%d supported apps installed": "%d apps compatibles instaladas",
    "No supported apps found": "No se han encontrado apps compatibles",
    "Install an app like SideStore, StikDebug, or Feather first, then rescan.":
        "Instala antes una app como SideStore, StikDebug o Feather y vuelve a buscar.",
    "Install pairing": "Instalar emparejamiento",
    "Pairing file ready. You can export it or install it into an app below.":
        "Archivo de emparejamiento listo. Puedes exportarlo o instalarlo en una app aquí abajo.",
    "Pairing file installed into %@.": "Archivo de emparejamiento instalado en %@.",
    "Install pairing into all apps": "Instalar emparejamiento en todas las apps",
    "Installing into all apps": "Instalando en todas las apps",
    "Pairing file installed into all %d apps.": "Archivo de emparejamiento instalado en las %d apps.",
    "Couldn't write into %@.": "No se ha podido escribir en %@.",
    "The %@ record isn't a plist dictionary.": "El registro %@ no es un diccionario plist.",

    // Importing a pairing file (required below iOS 27, under Advanced from 27)

    "Import pairing file": "Importar archivo de emparejamiento",
    "How do I make one?": "¿Cómo lo creo?",
    "(Optional)": "(Opcional)",
    "imported pairing file": "archivo de emparejamiento importado",
    "No pairing file yet — tap “Import pairing file” first.":
        "Aún no hay archivo de emparejamiento: toca primero “Importar archivo de emparejamiento”.",
    "Pairing file missing — import it first.": "Falta el archivo de emparejamiento: impórtalo primero.",
    "%@ isn't a pairing file. Pick the file your computer made — a .mobiledevicepairing or .plist holding this iPhone's pair record.":
        "%@ no es un archivo de emparejamiento. Elige el archivo que creó tu ordenador — un .mobiledevicepairing o .plist con el registro de emparejamiento de este iPhone.",
    "%@ isn't installed on this iPhone, so there's nowhere to import the certificate.":
        "%@ no está instalado en este iPhone, así que no hay dónde importar el certificado.",
    "iOS %@ can't create its own pairing file — that needs iOS %@. Import one made on a computer under “Pairing file”, then try again.":
        "iOS %@ no puede crear su propio archivo de emparejamiento: eso necesita iOS %@. Importa uno creado en un ordenador en “Archivo de emparejamiento” y vuelve a intentarlo.",

    // MARK: - Pairing service status

    "connected": "conectado",
    "failed: %@": "error: %@",
    "Pairing is already in progress.": "Ya hay un emparejamiento en curso.",
    "Local Network permission is off. Enable it in Settings › SideInstaller › Local Network, then try again.":
        "El permiso de red local está desactivado. Actívalo en Ajustes › SideInstaller › Red local e inténtalo de nuevo.",
    "Pairing produced an empty file. Make sure you approved the pairing request, then try again.":
        "El emparejamiento ha generado un archivo vacío. Asegúrate de aceptar la solicitud de emparejamiento e inténtalo de nuevo.",

    // MARK: - Certificates tab

    "Revoke this certificate?": "¿Revocar este certificado?",
    "Revoke": "Revocar",
    "Revoking": "Revocando",
    "“%@” will be revoked. Apps already signed with it will stop launching on every device. This can't be undone.":
        "Se revocará “%@”. Las apps ya firmadas con él dejarán de abrirse en todos los dispositivos. Esto no se puede deshacer.",
    "Apps signed with this certificate:\n%@": "Apps firmadas con este certificado:\n%@",
    "Refreshing": "Actualizando",
    "Signing in": "Iniciando sesión",
    "Refresh": "Actualizar",
    "Load certificates": "Cargar certificados",
    "%d certificate(s)": "%d certificado(s)",
    "No certificates": "Sin certificados",
    "This Apple ID has no development certificates to revoke.":
        "Este Apple ID no tiene certificados de desarrollo que revocar.",
    "Expired": "Caducado",
    "Expires %@": "Caduca el %@",
    "Unnamed certificate": "Certificado sin nombre",
    "This certificate has no serial number, so it can't be revoked.":
        "Este certificado no tiene número de serie, así que no se puede revocar.",

    // Export: the certificate SideInstaller signs with, as a .p12
    "Import to %@": "Importar a %@",
    "Exporting": "Exportando",

    // MARK: - SideStore's certificate (sidestore://certificate)

    "Use SideStore's certificate": "Usar el certificado de SideStore",
    "Checking the certificate": "Comprobando el certificado",
    "SideStore opens and sends back its certificate. SideInstaller then signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideStore se abre y devuelve su certificado. Luego SideInstaller también firma con él, así que con un Apple ID gratuito ninguna de las dos apps tiene que revocar el de la otra.",
    "Apple won't issue a second signing certificate for this Apple ID. If SideStore made the one it has, SideInstaller can sign with that one too, and nothing is revoked. Revoking it lets the install continue as well — but it can't be undone.":
        "Apple no emitirá un segundo certificado de firma para este Apple ID. Si el que tiene lo creó SideStore, SideInstaller también puede firmar con él y no se revoca nada. Revocarlo también permite continuar la instalación, pero no se puede deshacer.",
    "If SideStore made it, tap “Use SideStore's certificate” above: SideInstaller signs with that one too, and nothing is revoked.":
        "Si lo creó SideStore, toca “Usar el certificado de SideStore” arriba: SideInstaller también firmará con ese y no se revoca nada.",
    "SideInstaller signs with “%@” from now on. Nothing was revoked, so the apps already signed with it keep working.":
        "A partir de ahora SideInstaller firma con “%@”. No se ha revocado nada, así que las apps ya firmadas con él siguen funcionando.",
    "SideInstaller already signs with “%@”.": "SideInstaller ya firma con “%@”.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (SideStore may be signed in with a different one). Nothing was changed.":
        "Ese certificado no es de este Apple ID: se ha revocado o pertenece a otro Apple ID (puede que SideStore tenga la sesión iniciada con otro). No se ha cambiado nada.",
    "Couldn't use that certificate: %@": "No se ha podido usar ese certificado: %@",
    "SideStore isn't installed on this iPhone, so there's no certificate to get from it.":
        "SideStore no está instalado en este iPhone, así que no hay ningún certificado que obtener de él.",
    "Inside LiveContainer, SideStore can't send its certificate back to SideInstaller, and LiveContainer doesn't hold one yet. In LiveContainer's Settings, tap “Import Certificate From SideStore” (sign in to SideStore first if it has no certificate), then try again here.":
        "Dentro de LiveContainer, SideStore no puede devolver su certificado a SideInstaller, y LiveContainer aún no tiene ninguno. En los Settings de LiveContainer, toca “Import Certificate From SideStore” (inicia sesión antes en SideStore si no tiene certificado) y vuelve a intentarlo aquí.",
    "The certificate LiveContainer holds for SideStore isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed. If SideStore has made a new one since, tap “Refresh Certificate from SideStore” in LiveContainer's Settings, then try again here.":
        "El certificado que LiveContainer guarda para SideStore no es de este Apple ID: se ha revocado o pertenece a otro Apple ID. No se ha cambiado nada. Si SideStore ha creado uno nuevo desde entonces, toca “Refresh Certificate from SideStore” en los Settings de LiveContainer y vuelve a intentarlo aquí.",
    "SideInstaller takes SideStore's certificate from LiveContainer and signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideInstaller toma el certificado de SideStore de LiveContainer y también firma con él, así que con un Apple ID gratuito ninguna de las dos apps tiene que revocar el de la otra.",
    "Sign with this certificate?": "¿Firmar con este certificado?",
    "A link sent SideInstaller a signing certificate. Only use it if you asked for one: SideInstaller will sign apps with it from now on, in place of its own. It's used only if it's one of your Apple ID's certificates.":
        "Un enlace ha enviado a SideInstaller un certificado de firma. Úsalo solo si lo has pedido tú: a partir de ahora SideInstaller firmará las apps con él, en lugar de con el suyo. Solo se usa si es uno de los certificados de tu Apple ID.",
    "Use it": "Usarlo",
    "That link was meant to carry a signing certificate, but what it holds can't be read.":
        "Ese enlace debía traer un certificado de firma, pero su contenido no se puede leer.",

    // MARK: - Location tab

    "Location spoofing": "Simulación de ubicación",
    "Not simulating": "Sin simular",
    "Simulated": "Simulada",
    "Pick a place": "Elige un lugar",
    "Search for a place": "Busca un lugar",
    "Nothing found for “%@”.": "No se ha encontrado nada para “%@”.",
    "Set location": "Fijar ubicación",
    "Setting": "Fijando",
    "Reset to real location": "Volver a la ubicación real",
    "Location set to %@.": "Ubicación fijada en %@.",
    "Location reset. The device is using its own again.":
        "Ubicación restablecida. El dispositivo vuelve a usar la suya.",
    "That isn't a valid coordinate.": "Esa coordenada no es válida.",
    "Location session closed — set it up again.":
        "La sesión de ubicación se ha cerrado: vuelve a prepararla.",
    "Downloading %@ failed (HTTP %d).": "La descarga de %@ ha fallado (HTTP %d).",
    "Couldn't build the download URL for %@.":
        "No se ha podido construir la URL de descarga de %@.",
    "Couldn't build the certificate link.": "No se pudo crear el enlace del certificado.",

    // Location › saved places and GPX routes.
    "Saved places": "Lugares guardados",
    "Save this place": "Guardar este lugar",
    "Rename": "Cambiar nombre",
    "Rename place": "Cambiar nombre del lugar",
    "Updated the saved place with that name.": "Se actualizó el lugar guardado con ese nombre.",
    "This developer disk image doesn't support this iPhone — it has no build for this model. Wait for a newer disk image.": "Esta imagen de disco de desarrollo no es compatible con este iPhone: no contiene una compilación para este modelo. Espera una imagen de disco más reciente.",
    "Name": "Nombre",
    "Show on map": "Ver en el mapa",
    "Tap Save under the map to keep the spot under the pin. Tapping a saved place sets it straight away.":
        "Toca Guardar bajo el mapa para conservar el punto bajo el pin. Al tocar un lugar guardado, se fija al instante.",
    "Play a GPX route": "Reproducir una ruta GPX",
    "Import GPX file": "Importar archivo GPX",
    "Couldn't read %@ as a GPX file.": "No se ha podido leer %@ como archivo GPX.",
    "Couldn't read %@ as a route. Import a GPX, KML or GeoJSON file, or one with a latitude and longitude on each line.":
        "No se ha podido leer %@ como ruta. Importa un archivo GPX, KML o GeoJSON, o uno con una latitud y una longitud en cada línea.",
    "%@ has no track, route or waypoints in it.": "%@ no contiene ningún track, ruta ni waypoint.",
    "As recorded": "Como se grabó",
    "Walk": "A pie",
    "Cycle": "En bici",
    "Drive": "En coche",
    "Speed": "Velocidad",
    "Play route": "Reproducir ruta",
    "Playing route · %d%%": "Reproduciendo ruta · %d%%",
    "Stop here": "Parar aquí",
    "%@ of %@": "%@ de %@",
    "Route finished. The device stays at its last point.":
        "Ruta terminada. El dispositivo se queda en el último punto.",
    "Route stopped. The device stays where it got to.":
        "Ruta detenida. El dispositivo se queda donde había llegado.",
    "Route playback stopped: %@": "Se ha detenido la reproducción de la ruta: %@",
    // Location › planned routes (OpenStreetMap).
    "Add stop": "Añadir parada",
    "Add as stop": "Añadir como parada",
    "Plan a route": "Planificar una ruta",
    "Travel by": "Medio de transporte",
    "Goes along each street at its speed limit, from OpenStreetMap. A street without one mapped gets the usual limit for its kind of road.":
        "Recorre cada calle a su límite de velocidad, según OpenStreetMap. Una calle sin límite registrado toma el habitual para su tipo de vía.",
    "Rides streets and paths a bike can take, at a cycling pace.":
        "Recorre calles y caminos aptos para bici, a ritmo de ciclista.",
    "Walks streets and paths at a walking pace.": "Recorre calles y caminos a paso de peatón.",
    "Start where the device is": "Empezar donde está el dispositivo",
    "Move the map so the pin is on a place, then tap Add stop. Add as many as you like: the route goes to each in order.":
        "Mueve el mapa para que el pin quede sobre un lugar y toca Añadir parada. Añade todas las que quieras: la ruta pasa por cada una en orden.",
    "The device's location": "Ubicación del dispositivo",
    "Stop %d": "Parada %d",
    "Clear stops": "Borrar paradas",
    "Move up": "Subir",
    "Move down": "Bajar",
    "Find route": "Buscar ruta",
    "Finding route": "Buscando ruta",
    "Add one more stop to plan a route.": "Añade una parada más para planificar una ruta.",
    "Routes from OpenStreetMap, © OpenStreetMap contributors":
        "Rutas de OpenStreetMap, © colaboradores de OpenStreetMap",
    "Speed limits are mapped for all of it.":
        "Los límites de velocidad están registrados en todo el recorrido.",
    "Speed limits are mapped for %d%% of it; the rest is estimated.":
        "Los límites de velocidad están registrados en el %d%% del recorrido; el resto es estimado.",
    "Average %@": "Media de %@",
    "Speed limit %@": "Límite de velocidad %@",
    "No speed limit · going %@": "Sin límite de velocidad · a %@",
    "No limit mapped · going %@": "Sin límite registrado · a %@",
    "Going %@": "A %@",
    "No street name": "Calle sin nombre",
    "Estimated speed limit %@": "Límite de velocidad estimado %@",
    "No speed limit": "Sin límite de velocidad",
    "No route found between these stops. Move them onto roads or paths, or travel another way.":
        "No se ha encontrado ninguna ruta entre estas paradas. Muévelas a calles o caminos, o prueba otro medio de transporte.",
    "A stop is too far from any road or path. Move it closer and try again.":
        "Una parada está demasiado lejos de cualquier calle o camino. Acércala y vuelve a intentarlo.",
    "Too many stops for the route server. Take some out and try again.":
        "Demasiadas paradas para el servidor de rutas. Quita algunas y vuelve a intentarlo.",
    "That route is too long for the route server. Make it shorter, or split it up.":
        "Esa ruta es demasiado larga para el servidor de rutas. Acórtala o divídela.",
    "The route server is busy. Try again in a minute.":
        "El servidor de rutas está ocupado. Vuelve a intentarlo en un minuto.",

    // MARK: - Entitlements tab

    "Entitlements": "Permisos",
    "Load apps": "Cargar apps",
    "%d App ID": "%d App ID",
    "%d App IDs": "%d App ID",
    "No App IDs": "Sin App IDs",
    "This Apple ID hasn't registered any apps yet. Install something with SideInstaller first, then come back.":
        "Este Apple ID todavía no ha registrado ninguna app. Instala algo con SideInstaller y vuelve aquí.",
    "Memory and performance": "Memoria y rendimiento",
    "Other free capabilities": "Otras capacidades gratuitas",
    "Recommended": "Recomendados",
    "Select all": "Seleccionar todo",
    "None": "Ninguno",
    "Enable %d selected": "Activar %d seleccionados",
    "Asking Apple": "Consultando a Apple",
    "%d of %d enabled": "%d de %d activados",
    "Install the app again for these to take effect.":
        "Vuelve a instalar la app para que surtan efecto.",

    // MARK: - Sideloaded apps tab

    "Sideloaded apps": "Apps sideloadeadas",
    "Reading the device": "Leyendo el dispositivo",

    // Refresh all: signing the installed apps again.
    "iOS %@ isn't supported — SideInstaller needs iOS %@ or later.":
        "iOS %@ no es compatible: SideInstaller necesita iOS %@ o posterior.",
    "An install is already running. Wait for it to finish, then refresh.":
        "Ya hay una instalación en curso. Espera a que termine y renueva después.",
    "A refresh is already running. Wait for it to finish, then try again.":
        "Ya hay una renovación en curso. Espera a que termine y vuelve a intentarlo.",
    "A signing is already running. Wait for it to finish, then try again.":
        "Ya hay una firma en curso. Espera a que termine y vuelve a intentarlo.",
    "Still reading the device. Try again in a moment.":
        "Todavía estoy leyendo el dispositivo. Vuelve a intentarlo en un momento.",
    "Load failed. Showing the last loaded list.":
        "No se pudo cargar la lista. Se muestra la última lista cargada.",
    "Skipped: this app stopped being refreshable after the run started. Its IPA may have been deleted.":
        "Omitido: esta app dejó de poder actualizarse tras el inicio. Es posible que su IPA se haya eliminado.",
    "Skipped: this app has no team on its signing profile, so it can't be refreshed.":
        "Omitido: el perfil de firma de esta app no tiene equipo, por lo que no se puede actualizar.",
    "Revoked, but the certificate list couldn't be refreshed. The list may be out of date until you reload it.":
        "Revocado, pero no se pudo actualizar la lista de certificados. Puede estar desactualizada hasta recargarla.",

    "Imported, but the certificate list couldn't be refreshed. The list may be out of date until you reload it.":
        "Importado, pero no se pudo actualizar la lista de certificados. Puede estar desactualizada hasta recargarla.",
    "Skipped: refresh stopped.":
        "Omitido: actualización detenida.",
    "The pairing wasn't handed over in the newer format. SideStore may ask for the pairing file.":
        "El emparejamiento no se entregó en el nuevo formato. SideStore podría pedir el archivo de emparejamiento.",
    "The signing certificate wasn't handed over. SideStore may ask to resign itself on first sign-in.":
        "El certificado de firma no se entregó. SideStore podría pedir una nueva firma en el primer inicio de sesión.",
    "Cellular Install (OTA)":
        "Instalación por datos (OTA)",
    "Pairing Install":
        "Instalación por emparejamiento",
    "Upload these two files to R2, then install: %@ and %@. Upload via the WebDAV bridge https://r2-webdav.wozofa.workers.dev or the R2 console; .plist as text/xml, .ipa as application/octet-stream. After uploading, tap “Uploaded, Start Install”.":
        "Sube estos dos archivos a R2 y luego instala: %@ y %@. Súbelos por el puente WebDAV https://r2-webdav.wozofa.workers.dev o la consola R2; .plist como text/xml, .ipa como application/octet-stream. Después de subirlos, toca «Ya subido, instalar».",
    "Uploaded, Start Install":
        "Ya subido, instalar",
    "After installing, the first launch will say “Untrusted Enterprise Developer”: go to Settings → General → VPN & Device Management to trust the certificate, tap “Allow and Restart”, then open the app again.":
        "Tras instalar, el primer inicio dirá «Desarrollador empresarial no confiable»: ve a Ajustes → General → VPN y gestión de dispositivos para confiar en el certificado, toca «Permitir y reiniciar» y vuelve a abrir la app.",
    "Cellular install couldn't open the system installer: check the R2 links, or use pairing install instead.":
        "La instalación por datos no pudo abrir el instalador del sistema: revisa los enlaces R2 o usa la instalación por emparejamiento.",
    "SideStore's anisette settings weren't set. If its sign-in fails with -80046, turn off On-device Anisette and Auto Rotation and pick “SideStore (New)”.":
        "No se pudieron aplicar los ajustes de anisette de SideStore. Si el inicio de sesión falla con -80046, desactiva Anisette en el dispositivo y la rotación automática, y elige “SideStore (New)”。",
    "Last refresh (its notification couldn't be delivered): %@":
        "Última actualización (no se pudo entregar la notificación): %@",
    "Getting ready": "Preparando",
    "Stopping after this app": "Se detendrá tras esta app",
    "Refreshing %@": "Renovando %@",
    "Refreshed. Its seven days start again now.":
        "Renovada. Sus siete días empiezan de nuevo ahora.",
    "Nothing was refreshed.": "No se renovó nada.",
    "Refreshed %d of %d apps.": "Renovadas %d de %d apps.",
    "Refresh all apps?": "¿Renovar todas las apps?",
    "Refresh all": "Renovar todas",
    "Renew this app": "Renovar esta app",
    "%d app can be signed again from an IPA already on this iPhone.":
        "%d app puede firmarse de nuevo desde un IPA que ya está en este iPhone.",
    "%d apps can be signed again from IPAs already on this iPhone.":
        "%d apps pueden firmarse de nuevo desde IPA que ya están en este iPhone.",
    "Reload": "Recargar",
    "Waiting": "En espera",
    "In progress": "En curso",
    "Failed": "Falló",
    "%d app here has no IPA in SideInstaller, so it can't be refreshed from this page. Refresh it in whatever installed it, or import its .ipa first.":
        "%d app de aquí no tiene un IPA en SideInstaller, así que no puede renovarse desde esta página. Renuévala en la app que la instaló o importa antes su .ipa.",
    "%d apps here have no IPA in SideInstaller, so they can't be refreshed from this page. Refresh them in whatever installed them, or import their .ipa first.":
        "%d apps de aquí no tienen un IPA en SideInstaller, así que no pueden renovarse desde esta página. Renuévalas en la app que las instaló o importa antes sus .ipa.",
    "%d app": "%d app",
    "%d apps": "%d apps",
    "%d app needs refreshing": "%d app por renovar",
    "%d apps need refreshing": "%d apps por renovar",
    "No sideloaded apps": "Ninguna app sideloadeada",
    "Nothing on this device was installed with a provisioning profile. App Store apps don't expire, so they aren't listed here.":
        "Nada de este dispositivo se instaló con un perfil de aprovisionamiento. Las apps de la App Store no caducan, así que no aparecen aquí.",
    "No apps were read. Tap Reload to read this iPhone again; pair it and turn on Developer Mode first if nothing shows.":
        "No se leyó ninguna app. Toca Recargar para volver a leer este iPhone; si sigue sin aparecer nada, primero enlázalo y activa el modo de desarrollador.",
    "No matching apps.": "No hay apps que coincidan.",
    "No matching profile": "Ningún perfil coincidente",
    "Expires today": "Caduca hoy",
    "Expires tomorrow": "Caduca mañana",
    "Expires in %d days — %@": "Caduca en %d días — %@",
    "Expired %@": "Caducó el %@",
    "Unused profiles": "Perfiles sin usar",
    "Issued to App IDs no installed app is running on.":
        "Emitidos para App ID en los que no se ejecuta ninguna app instalada.",
    "Older profiles": "Perfiles más antiguos",
    "App ID": "App ID",
    "Version": "Versión",
    "Profile name": "Nombre del perfil",
    "Team": "Equipo",
    "Team ID": "ID del equipo",
    "Issued": "Emitido",
    "Profile UUID": "UUID del perfil",
    "Capabilities": "Capacidades",
    "Wildcard App ID — it covers any bundle id under it, and can't carry app-specific capabilities.":
        "App ID con comodín: cubre cualquier bundle id por debajo y no puede llevar capacidades específicas de una app.",
    "The device has no provisioning profile for this App ID. The app may already have stopped launching — install it again to fix that.":
        "El dispositivo no tiene ningún perfil de aprovisionamiento para este App ID. Puede que la app ya no arranque: instálala de nuevo para arreglarlo.",

    // MARK: - Side by Side tool

    // The tool's name is left in English everywhere, as SideStore's is.
    "Side by Side": "Side by Side",
    "Pair with their iPhone": "Emparejar con su iPhone",
    "Install on their iPhone": "Instalar en su iPhone",
    "The iPhone that paired was this one. Pair from their iPhone's Settings instead. To install on this iPhone, use the Install tab.":
        "El iPhone que se emparejó es este. Empareja desde los Ajustes de su iPhone. Para instalar en este iPhone, usa la pestaña Instalar.",
    "Enter the Apple ID to sign with, and its password.":
        "Introduce el Apple ID con el que firmar y su contraseña.",
    "Wi-Fi is off. Both iPhones have to be on the same Wi-Fi network for this to work.":
        "El Wi-Fi está apagado. Ambos iPhone tienen que estar en la misma red Wi-Fi para que esto funcione.",
    "The release download wasn't an IPA. GitHub may be returning an error page, so try again in a minute.":
        "La descarga de la versión no era un IPA. Puede que GitHub esté devolviendo una página de error: inténtalo de nuevo en un minuto.",
    "Couldn't download the latest SideInstaller release: %@":
        "No se pudo descargar la última versión de SideInstaller: %@",
    "No SideInstaller IPA downloaded.": "No se ha descargado ningún IPA de SideInstaller.",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). One has to be revoked first. Use the Certificates tool if this is the Apple ID saved in Settings › Account, or developer.apple.com signed in as it otherwise.":
        "Apple no emite un certificado de firma para este Apple ID: informa de que ya existe uno (error 7460). Primero hay que revocar uno: con la herramienta Certificados si este es el Apple ID guardado en Ajustes › Cuenta, y si no, en developer.apple.com con la sesión iniciada en él.",
    "Apple wouldn't register their iPhone with this Apple ID's developer team, so it won't issue a provisioning profile. %@":
        "Apple no ha registrado su iPhone en el equipo de desarrollo de este Apple ID, así que no emitirá un perfil de aprovisionamiento. %@",
    "No pair record for their iPhone.":
        "No hay registro de emparejamiento para su iPhone.",
    "The link to their iPhone dropped. Start again.":
        "Se ha perdido el enlace con su iPhone: empieza de nuevo.",
    "Set up someone else's iPhone": "Configura el iPhone de otra persona",
    "Same Wi-Fi network": "Misma red Wi-Fi",
    "Apple ID to sign with": "Apple ID con el que firmar",
    "Waiting for them to pair in Settings…":
        "Esperando a que emparejen en Ajustes…",
    "Waiting for them to enter the code…":
        "Esperando a que introduzcan el código…",
    "Pair their iPhone in Settings":
        "Empareja su iPhone en Ajustes",
    "Their iPhone won't ask by itself. Pairing starts from its Settings.":
        "Su iPhone no lo pedirá por sí solo: el emparejamiento empieza en sus Ajustes.",
    "On their iPhone, open Settings › Privacy & Security › Developer Mode.":
        "En su iPhone, abre Ajustes › Privacidad y seguridad › Modo desarrollador.",
    "Tap “Pair with %@”.":
        "Toca “Emparejar con %@”.",
    "Enter their iPhone’s passcode if it asks for it.":
        "Introduce el código de su iPhone si lo pide.",
    "Type the code that appears here into the prompt on their iPhone.":
        "Escribe el código que aparece aquí en el mensaje de su iPhone.",
    "Type this into the prompt on their iPhone.":
        "Escribe este código en el mensaje que aparece en su iPhone.",
    "SideInstaller is already waiting for an iPhone to pair with it, from the Install tab, the Pairing page, or an earlier attempt here. Finish that pairing, or close and reopen SideInstaller, then try again.":
        "SideInstaller ya está esperando a que un iPhone se empareje con él, desde la pestaña Instalar, la página Emparejamiento o un intento anterior aquí. Termina ese emparejamiento, o cierra y vuelve a abrir SideInstaller, y vuelve a intentarlo.",
    "Pairing with their iPhone didn't finish: %@":
        "El emparejamiento con su iPhone no ha terminado: %@",
    "Their iPhone at %@ refused the connection. It only accepts one while Developer Mode is on, and iOS asks to confirm Developer Mode again after every restart: on their iPhone, turn it on under Settings › Privacy & Security › Developer Mode, then try again.":
        "Su iPhone en %@ rechazó la conexión. Solo la acepta con el Modo desarrollador activado, y iOS pide confirmarlo de nuevo tras cada reinicio: en su iPhone, actívalo en Ajustes › Privacidad y seguridad › Modo desarrollador y vuelve a intentarlo.",
    "Couldn't reach their iPhone at %@. Check that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "No se pudo contactar con su iPhone en %@. Comprueba que ambos iPhone estén en la misma red Wi-Fi y que la red local esté activada para SideInstaller en los Ajustes de este iPhone. Las redes de invitados y las públicas a menudo impiden que los dispositivos se comuniquen entre sí.",
    "%d%% downloaded": "%d%% descargado",
    "%@ downloaded": "%@ descargados",
    "%d%% uploaded": "%d%% subido",
    "Start the install": "Iniciar la instalación",
    "Clear their details": "Borrar sus datos",
    "This iPhone is still paired with theirs. Clearing forgets it.":
        "Este iPhone sigue emparejado con el suyo. Al borrar, se olvida ese emparejamiento.",
    "On their iPhone: Settings › General › VPN & Device Management.":
        "En su iPhone: Ajustes › General › VPN y gestión de dispositivos.",
    "Tap the Apple ID under “Developer App”, then tap Trust.":
        "Toca el Apple ID en “App de desarrollador” y luego toca Confiar.",

    // MARK: - Side by Side, step by step

    "Needs LocalDevVPN on their iPhone": "Necesita LocalDevVPN en su iPhone",
    "Couldn't download %@: %@": "No se pudo descargar %@: %@",
    "Couldn't find %@ in Downloads. Download it again first.": "No encontré %@ en Descargas. Descárgalo de nuevo primero.",
    "The IPA for %@ in Downloads is a different clone. Its bundle ID doesn't match this history entry. Download this clone's IPA first.": "El IPA de %@ en Descargas es otro clon. Su ID de paquete no coincide con este registro. Descarga primero el IPA de este clon.",
    "Their iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. They need to delete one, then you can try again.":
        "Su iPhone ya tiene tres apps firmadas con un Apple ID gratuito, el máximo que permite iOS, contando las caducadas. Tienen que borrar una y luego puedes volver a intentarlo.",
    "%@ is on their iPhone, but its pairing file couldn't be added (%@). Run Side by Side again, or import a pairing file in %@.":
        "%@ está en su iPhone, pero no se pudo añadir su archivo de emparejamiento (%@). Ejecuta Side by Side otra vez o importa un archivo de emparejamiento en %@.",
    "Get started": "Empezar",
    "What should go on their iPhone?": "¿Qué quieres instalar en su iPhone?",
    "Pick one. You can come back for another one later.":
        "Elige una. Puedes volver por otra más tarde.",
    "Which Apple ID signs it?": "¿Qué Apple ID la firma?",
    "The app is signed with it, and needs it again every 7 days to keep opening. Use the iPhone owner's.":
        "La app se firma con él y lo necesita de nuevo cada 7 días para seguir abriéndose. Usa el del propietario del iPhone.",
    "Their Apple ID": "Su Apple ID",
    "Recommended: they keep their apps signed with it.":
        "Recomendado: con él mantienen firmadas sus apps.",
    "My Apple ID": "Mi Apple ID",
    "Only if you'll keep their apps signed yourself: they won't have this Apple ID's password.":
        "Solo si vas a mantener tú firmadas sus apps: no tendrán la contraseña de este Apple ID.",
    "Used for this install only, and never saved.":
        "Solo se usa para esta instalación y nunca se guarda.",
    "Apple may send a code to their devices, so keep their iPhone close.":
        "Apple puede enviar un código a sus dispositivos: ten su iPhone cerca.",
    "Get their iPhone ready": "Prepara su iPhone",
    "Do this on their iPhone, then start.": "Haz esto en su iPhone y luego empieza.",
    "Connect their iPhone to the same Wi-Fi network as this one.":
        "Conecta su iPhone a la misma red Wi-Fi que este.",
    "Turn on Developer Mode under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "Activa el Modo desarrollador en Ajustes › Privacidad y seguridad › Modo desarrollador, y confírmalo después del reinicio.",
    "Unlock their iPhone and keep it next to this one.":
        "Desbloquea su iPhone y déjalo junto a este.",
    "Installing %@ on their iPhone": "Instalando %@ en su iPhone",
    "Waiting for their iPhone…": "Esperando a su iPhone…",
    "Looking for their iPhone…": "Buscando su iPhone…",
    "Handing over the pairing file…": "Entregando el archivo de emparejamiento…",
    "Change details": "Cambiar datos",
    "%@ is on their iPhone": "%@ está en su iPhone",
    "Finish on their iPhone": "Termina en su iPhone",
    "This iPhone no longer keeps a pairing with theirs.":
        "Este iPhone ya no guarda ningún emparejamiento con el suyo.",
    "Install another app": "Instalar otra app",
    "Get LocalDevVPN from the App Store and connect it: SideStore works through it.":
        "Descarga LocalDevVPN desde la App Store y conéctala: SideStore funciona a través de ella.",
    "Open SideStore and sign in with the same Apple ID. Its pairing file is already in place.":
        "Abre SideStore e inicia sesión con el mismo Apple ID. Su archivo de emparejamiento ya está en su sitio.",
    "Open LiveContainer, go to its Settings tab, and tap “Import Certificate From SideStore”.":
        "Abre LiveContainer, ve a su pestaña Settings y toca “Import Certificate From SideStore”.",

    // MARK: - Settings

    "Settings": "Ajustes",
    "Done": "Listo",
    "Language": "Idioma",
    "App language": "Idioma de la app",
    "Sounds": "Sonidos",
    "Sound effects": "Efectos de sonido",
    "Auto": "Automático",
    // The Tunnel section: starting LocalDevVPN from here.
    "Tunnel": "Túnel",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic — the device just isn't listening on its pairing port. That port only opens while Developer Mode is on, and iOS asks for it again after every restart: turn it on under Settings › Privacy & Security › Developer Mode, then try again. If it's already on, pair this iPhone again under “Pairing file”.":
        "Algo en %@:%d rechazó la conexión, así que el túnel funciona: es el dispositivo el que no está escuchando en su puerto de emparejamiento. Ese puerto solo se abre con el Modo de desarrollador activado, y iOS vuelve a pedirlo tras cada reinicio: actívalo en Ajustes › Privacidad y seguridad › Modo de desarrollador y vuelve a intentarlo. Si ya está activado, vuelve a emparejar este iPhone desde “Archivo de emparejamiento”.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port: Developer Mode is off. Turn it on under Settings › Privacy & Security › Developer Mode (the iPhone restarts), then try again.":
        "Algo en %@:%d rechazó la conexión, así que el túnel funciona, pero este iPhone no está escuchando en su puerto de emparejamiento: el Modo de desarrollador está desactivado. Actívalo en Ajustes › Privacidad y seguridad › Modo de desarrollador (el iPhone se reinicia) y vuelve a intentarlo.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port, although Developer Mode is on. Pair this iPhone again under “Pairing file”, then try again. If it still fails, restart the iPhone.":
        "Algo en %@:%d rechazó la conexión, así que el túnel funciona, pero este iPhone no está escuchando en su puerto de emparejamiento, aunque el Modo de desarrollador está activado. Vuelve a emparejar este iPhone desde “Archivo de emparejamiento” y vuelve a intentarlo. Si sigue fallando, reinicia el iPhone.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. Check that LocalDevVPN is the VPN that's on and that Developer Mode is on (Settings › Privacy & Security › Developer Mode), then try again. If it still fails, restart the iPhone.":
        "Algo en %@:%d aceptó la conexión pero no respondió como el puerto de emparejamiento de este iPhone, y ningún otro puerto respondió como tal. Comprueba que la VPN activa sea LocalDevVPN y que el Modo de desarrollador esté activado (Ajustes › Privacidad y seguridad › Modo de desarrollador) y vuelve a intentarlo. Si sigue fallando, reinicia el iPhone.",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Turn on Airplane Mode, keep LocalDevVPN connected, then try again.":
        "Este iPhone está usando datos móviles, y en ese caso iOS mantiene cerrado su puerto de emparejamiento, así que %@:%d rechazó la conexión. Activa el Modo Avión, deja LocalDevVPN conectado y vuelve a intentarlo.",
    "Start LocalDevVPN when needed": "Iniciar LocalDevVPN cuando haga falta",
    "Start LocalDevVPN now": "Iniciar LocalDevVPN ahora",
    "LocalDevVPN isn't installed. Get it from the App Store, and this can start it for you.":
        "LocalDevVPN no está instalada. Descárgala de la App Store y SideInstaller podrá iniciarla por ti.",
    "When on, operations that need the tunnel try the built-in tunnel first and start LocalDevVPN when needed. When off, LocalDevVPN is never started automatically; the built-in tunnel still starts on demand, and the manual pill switch is unaffected.":
        "Cuando está activado, las operaciones que necesitan el túnel prueban primero el túnel integrado e inician LocalDevVPN cuando hace falta. Cuando está desactivado, LocalDevVPN nunca se inicia automáticamente; el túnel integrado sigue iniciándose bajo demanda y el interruptor manual (pill) no se ve afectado.",

    "imported": "importado",
    "Downloaded %@": "Descargado el %@",
    "Added %@": "Añadido %@",
    "Delete": "Eliminar",
    "Couldn't delete %@: %@": "No se ha podido eliminar %@: %@",
    "Server": "Servidor",
    "Custom…": "Personalizado…",
    "Server URL": "URL del servidor",
    "Anisette Server": "Servidor Anisette",
    "Starts with %@": "Empieza por %@",
    "Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let SideInstaller try the others when one fails.":
        "Solo se ha probado el servidor elegido en Ajustes › Servidor Anisette. Elige Automático ahí para que SideInstaller pruebe los demás cuando uno falle.",
    "Device IP": "IP del dispositivo",
    "Advanced": "Avanzado",
    "Clear": "Borrar",
    "Clear install history?": "¿Borrar el historial de instalación?",
    "Activity Log (%d)": "Registro de actividad (%d)",
    "没有匹配的日志。": "No hay registros coincidentes.",
    "Verbose logging": "Registro detallado",
    "Adds the messages exchanged with iOS to the log, for tracking down a connection problem. Leave it off otherwise, as they quickly fill the log.":
        "Añade al registro los mensajes intercambiados con iOS, para localizar un problema de conexión. Déjalo desactivado el resto del tiempo, ya que llenan el registro rápidamente.",

    // Settings › Developer Mode: AMFI requests over the device link.
    "Developer Mode": "Modo desarrollador",
    "Developer disk image": "Imagen de disco de desarrollador",
    "Downloaded": "Descargada",
    "Not downloaded": "No descargada",
    "Re-download": "Volver a descargar",
    "Show Developer Mode in Settings": "Mostrar el Modo desarrollador en Ajustes",
    "Turn on Developer Mode": "Activar el Modo desarrollador",
    "Asking this iPhone…": "Preguntando a este iPhone…",
    "Turn on Developer Mode?": "¿Activar el Modo desarrollador?",
    "Turn On and Restart": "Activar y reiniciar",
    "This iPhone restarts right away. Once you unlock it, tap Turn On in the alert that appears. iOS allows this only while the iPhone has no passcode.":
        "Este iPhone se reinicia enseguida. Cuando lo desbloquees, toca Activar en la alerta que aparece. iOS solo lo permite si el iPhone no tiene código.",
    "Developer Mode is already on.": "El Modo desarrollador ya está activado.",
    "Developer Mode now shows under Settings › Privacy & Security, near the bottom. Turn it on there, and iOS restarts to finish.":
        "El Modo desarrollador aparece ahora en Ajustes › Privacidad y seguridad, casi al final. Actívalo ahí y iOS se reiniciará para terminar.",
    "Developer Mode is set to turn on, and this iPhone restarts now. Once you unlock it, tap Turn On.":
        "El Modo desarrollador se va a activar y este iPhone se reinicia ahora. Cuando lo desbloquees, toca Activar.",
    "An install is already running. Wait for it to finish, then try again.":
        "Ya hay una instalación en curso. Espera a que termine y vuelve a intentarlo.",
    "An import is already running. Wait for it to finish, then try again.": "Ya hay una importación en curso. Espera a que termine e inténtalo de nuevo.",
    "%@ will be signed again with the Apple ID that signed it and installed over the copy on this device. It keeps its data, and its seven days start over.": "%@ se firmará de nuevo con el ID de Apple que lo firmó y se instalará sobre la copia de este dispositivo. Conserva sus datos y sus siete días empiezan de nuevo.",
    "%d apps will be signed again, each with the Apple ID that signed it, and installed over the copies on this device. They keep their data, and their seven days start over.": "%d apps se firmarán de nuevo, cada una con el ID de Apple que la firmó, y se instalarán sobre las copias de este dispositivo. Conservan sus datos y sus siete días empiezan de nuevo.",
    "%d app here is signed under a team that matches no saved Apple ID, so it is left out. Switch to the Apple ID that signed it and sign in once, then reload, and it will join the list. Enterprise-signed apps stay excluded.": "%d app de aquí está firmada por un equipo que no corresponde a ningún ID de Apple guardado, por lo que queda fuera. Cambia al ID de Apple que la firmó, inicia sesión una vez y vuelve a cargar; se añadirá a la lista. Las apps firmadas por empresa siguen excluidas.",
    "%d apps here are signed under teams that match no saved Apple ID, so they are left out. Switch to the Apple ID that signed them and sign in once, then reload, and they will join the list. Enterprise-signed apps stay excluded.": "%d apps de aquí están firmadas por equipos que no corresponden a ningún ID de Apple guardado, por lo que quedan fuera. Cambia al ID de Apple que las firmó, inicia sesión una vez y vuelve a cargar; se añadirán a la lista. Las apps firmadas por empresa siguen excluidas.",
    "These apps were signed under %d Apple IDs, so each group is signed with its own Apple ID.": "Estas apps se firmaron con %d ID de Apple, por lo que cada grupo se firma con su propio ID de Apple.",
    "Couldn't sign in as %@ (%@). Switch to that account and refresh again.": "No se pudo iniciar sesión como %@ (%@). Cambia a esa cuenta e inténtalo de nuevo.",
    "Skipped: no saved Apple ID matches this app's team (%@). Switch to that account and refresh again.": "Omitida: ningún ID de Apple guardado corresponde al equipo de esta app (%@). Cambia a esa cuenta e inténtalo de nuevo.",
    "Skipped: signed in as %@, but this app's team is %@. Switch to that account and refresh again.": "Omitida: sesión iniciada como %@, pero el equipo de esta app es %@. Cambia a esa cuenta e inténtalo de nuevo.",
    "Refreshing %@ as %@": "Renovando %@ como %@",
    "Invalid device IP": "IP del dispositivo no válida",
    "The address was invalid, reset to 10.7.0.1.": "La dirección no era válida; se restableció a 10.7.0.1.",
    "Bundle Identifier": "Identificador de bundle",
    "rpath": "rpath",
    "iOS turns Developer Mode on from here only while this iPhone has no passcode. Tap “Show Developer Mode in Settings” and turn it on there instead.":
        "iOS solo activa el Modo desarrollador desde aquí si este iPhone no tiene código. Toca “Mostrar el Modo desarrollador en Ajustes” y actívalo ahí.",
    "This iPhone didn't take the Developer Mode request: %@":
        "Este iPhone no aceptó la solicitud del Modo desarrollador: %@",

    // MARK: - Release channels & downloads

    "Stable": "Estable",
    "Nightly": "Nightly",

    // Version picker (Advanced)

    "%@ version": "Versión de %@",
    "Latest": "Última",
    "Latest (%@)": "Última (%@)",
    "Couldn't load the other versions: %@": "No se han podido cargar las demás versiones: %@",
    "Try again": "Reintentar",
    // 0.9.185: P0-2 error popup, P0-4 quota row, P0-5 capabilities ok, P0-6 log errors.
    "查看日志": "Ver registro",
    "免费名额：已装 %d/3": "Plazas gratuitas: %d/3 instaladas",
    "App ID：已用 %d/%d": "ID de app: %d/%d usados",
    "免费证书都支持": "El certificado gratuito lo cubre todo",
    "错误 (%d)": "Errores (%d)",
    "Retry failed items": "Reintentar los elementos fallidos",
    // 0.9.186: P1-1 preflight checklist + P1-2 account/team picker, P1-3 cert groups, P1-4 refresh next step, P1-5 background 2FA notice.
    "安装前检查": "Comprobaciones previas a la instalación",
    "去设置": "Ir a Ajustes",
    "去连 LocalDevVPN": "Conectar LocalDevVPN",
    "签名账号": "Cuenta de firma",
    "换团队": "Cambiar de equipo",
    "首次登录时选择": "Se elegirá en el primer inicio de sesión",
    "当前签名账号": "Cuenta de firma actual",
    "点一下切换签名账号": "Toca para cambiar la cuenta de firma",
    "续签需要验证码": "Se necesita un código de verificación para renovar",
    "自动续签需要输入 Apple ID 验证码。打开 SideInstaller 输入验证码，续签会继续。": "La renovación automática necesita el código de verificación del ID de Apple. Abre SideInstaller, introduce el código y la renovación continuará.",
    "重新登录": "Volver a iniciar sesión",
    "去证书页看": "Ver la página de certificados",

    "couldn't find the IPA in the %@ %@ release":
        "no se ha encontrado el IPA en la versión %@ de %@",
    "%@ has no %@ release right now": "%@ no tiene ninguna versión %@ ahora mismo",
    "bad asset URL": "URL del recurso incorrecta",
    "GitHub is rate-limiting this network — it isn't blocked, and the limit clears itself. Try again %@.":
        "GitHub está limitando las peticiones de esta red — no está bloqueado, y el límite se restablece solo. Inténtalo de nuevo %@.",
    "GitHub isn't serving %@ right now — the repository has been taken down, moved or made private, so there's nothing to download. Nothing is wrong with this iPhone or its network.":
        "GitHub no está ofreciendo %@ ahora mismo — el repositorio se ha retirado, movido o hecho privado, así que no hay nada que descargar. A este iPhone y a su red no les pasa nada.",
    "couldn't reach GitHub: %@": "no se ha podido conectar con GitHub: %@",
    "GitHub's answer wasn't release information (%@) — something on this network may have replaced it.":
        "la respuesta de GitHub no era información de la versión (%@) — puede que algo en esta red la haya sustituido.",
    "what downloaded as %@ isn't an IPA — something on this network returned a page instead, or the transfer stopped partway.":
        "lo que se ha descargado como %@ no es un IPA — algo en esta red ha devuelto una página, o la transferencia se ha interrumpido.",
    "that link answered HTTP %d — it isn't a direct download, or it needs a sign-in.":
        "ese enlace respondió HTTP %d — no es una descarga directa, o requiere iniciar sesión.",
    "GitHub has no build of %@'s %@ branch to download right now.":
        "GitHub no tiene ahora mismo ninguna compilación de la rama %2$@ de %1$@ para descargar.",
    "couldn't download %@ through nightly.link, which passes on GitHub's builds: %@":
        "no se pudo descargar %@ a través de nightly.link, que reenvía las compilaciones de GitHub: %@",
    "the %@ build that arrived isn't the file GitHub recorded, so it isn't installed. Try again later.":
        "la compilación de %@ que llegó no es el archivo que registró GitHub, así que no se instala. Inténtalo de nuevo más tarde.",

    // MARK: - Engine failures

    "Two-factor verification was cancelled.": "Se ha cancelado la verificación en dos pasos.",
    "Incorrect Apple ID or password. Check your Apple Account email and password, then try again.":
        "Apple ID o contraseña incorrectos. Comprueba el correo y la contraseña de tu Apple Account y vuelve a intentarlo.",
    "Apple ID sign-in failed on %@. Error: %@":
        "No se ha podido iniciar sesión con el Apple ID en %@. Error: %@",
    "Apple ID sign-in failed on %@. Error via %@: %@":
        "No se ha podido iniciar sesión con el Apple ID en %@. Error a través de %@: %@",
    "Apple's sign-in server refused the request (HTTP 503). It isn't your password or the anisette server, so trying more servers won't help. Try again later, or update SideInstaller.":
        "El servidor de inicio de sesión de Apple ha rechazado la solicitud (HTTP 503). No es tu contraseña ni el servidor anisette, así que probar más servidores no servirá de nada. Vuelve a intentarlo más tarde o actualiza SideInstaller.",
    "“%@” makes its anisette data with Apple's Android library, and Apple now refuses to finish signing in through those servers (error -80046), after your password and code. In Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "“%@” genera sus datos anisette con la biblioteca de Android de Apple, y ahora Apple se niega a completar el inicio de sesión a través de esos servidores (error -80046), después de tu contraseña y tu código. En Ajustes › Servidor Anisette, elige Automático o un servidor Mac como “SideStore (New)”.",
    "Apple refused to finish signing in (error -80046), even through a Mac anisette server, the kind it still accepted. Try again later, or check for a SideInstaller update.":
        "Apple se ha negado a completar el inicio de sesión (error -80046), incluso a través de un servidor anisette Mac, el tipo que aún aceptaba. Vuelve a intentarlo más tarde o comprueba si hay una actualización de SideInstaller.",
    "Apple refused to finish signing in through “%@” (error -80046). It now only accepts sign-ins through anisette servers on its macOS library: in Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "Apple se ha negado a completar el inicio de sesión a través de “%@” (error -80046). Ahora solo acepta inicios de sesión a través de servidores anisette con su biblioteca de macOS: en Ajustes › Servidor Anisette, elige Automático o un servidor Mac como “SideStore (New)”.",
    "Apple won't send a code by text or call to this sign-in, so it was sent to your Apple devices.":
        "Apple no envía códigos por SMS ni por llamada para este inicio de sesión, así que se ha enviado a tus dispositivos Apple.",
    "Apple didn't confirm sending a code to your Apple devices. If one arrived, enter it; if not, try another way.":
        "Apple no ha confirmado el envío de un código a tus dispositivos Apple. Si te ha llegado uno, introdúcelo; si no, prueba de otra forma.",
    "SideInstaller can't reach Apple's sign-in server (gsa.apple.com), though this iPhone has an internet connection. Something is blocking it: a firewall, a DNS filter or ad blocker, Screen Time content restrictions, or another VPN app. Turn it off or try another network, then try again.":
        "SideInstaller no puede conectar con el servidor de inicio de sesión de Apple (gsa.apple.com), aunque este iPhone tiene conexión a internet. Algo lo está bloqueando: un cortafuegos, un filtro DNS o bloqueador de anuncios, las restricciones de contenido de Tiempo de uso u otra app de VPN. Desactívalo o prueba con otra red y vuelve a intentarlo.",
    "SideInstaller can't reach Apple: Cellular Data is turned off for it. Turn SideInstaller on in Settings › Cellular, or join a Wi-Fi network with internet access, then try again.":
        "SideInstaller no puede conectar con Apple: tiene los datos móviles desactivados. Activa SideInstaller en Ajustes › Datos móviles o conéctate a una red Wi-Fi con acceso a internet y vuelve a intentarlo.",
    "SideInstaller can't reach Apple: iOS isn't letting it use Wi-Fi. In Settings › Apps › SideInstaller › Wireless Data, choose WLAN & Cellular Data, then try again.":
        "SideInstaller no puede conectar con Apple: iOS no le deja usar la Wi-Fi. En Ajustes › Apps › SideInstaller › Datos inalámbricos, elige «WLAN y datos móviles» y vuelve a intentarlo.",
    "SideInstaller can't reach Apple: a VPN set to carry all traffic is disconnected, so iOS is holding traffic back. Reconnect it, or turn off its kill switch or Connect On Demand, then try again.":
        "SideInstaller no puede conectar con Apple: una VPN configurada para llevar todo el tráfico está desconectada, así que iOS retiene el tráfico. Vuelve a conectarla o desactiva su kill switch o la conexión a petición, y vuelve a intentarlo.",
    "SideInstaller can't reach Apple: this iPhone has no internet connection. Connect to Wi-Fi or turn on cellular data, then try again.":
        "SideInstaller no puede conectar con Apple: este iPhone no tiene conexión a internet. Conéctate a una red Wi-Fi o activa los datos móviles y vuelve a intentarlo.",
    "Apple is temporarily limiting sign-ins for this Apple ID or network (HTTP 429). Trying other servers won't help, and every attempt can extend the wait, so leave it a while before signing in again.":
        "Apple está limitando temporalmente los inicios de sesión de este Apple ID o de esta red (HTTP 429). Probar otros servidores no servirá de nada y cada intento puede alargar la espera, así que deja pasar un rato antes de volver a iniciar sesión.",
    "If you're sure the password is right, Apple may be limiting sign-in attempts: wait a while before trying again.":
        "Si estás seguro de que la contraseña es correcta, puede que Apple esté limitando los intentos de inicio de sesión: espera un rato antes de volver a intentarlo.",
    "Apple has locked this Apple Account for security reasons (error -20209), so every sign-in fails until it's unlocked. Reset its password at iforgot.apple.com, then sign in again with the new password.":
        "Apple ha bloqueado esta Apple Account por motivos de seguridad (error -20209), así que todos los inicios de sesión fallarán hasta que se desbloquee. Restablece su contraseña en iforgot.apple.com y vuelve a iniciar sesión con la nueva contraseña.",
    "the anisette server": "el servidor anisette",
    "all %d anisette servers": "los %d servidores anisette",
    "%d anisette servers (%d skipped)": "%d servidores anisette (%d omitidos)",
    "Not signed in.": "No has iniciado sesión.",
    "No SideStore IPA downloaded.": "No hay ningún IPA de SideStore descargado.",
    "Signing failed: %@": "Falló la firma: %@",
    "No signed bundle to install.": "No hay ningún paquete firmado que instalar.",
    "Device link dropped — reconnect.":
        "Se ha perdido el enlace con el dispositivo: vuelve a conectarlo.",
    "Pairing didn't finish — no pairing file yet.":
        "El emparejamiento no ha terminado: todavía no hay archivo de emparejamiento.",
    "Pairing file missing — pairing must run first.":
        "Falta el archivo de emparejamiento: primero hay que emparejar.",
    "Pairing file missing — generate it first.":
        "Falta el archivo de emparejamiento: genéralo primero.",
    "No pairing file yet — tap “Generate pairing file” first.":
        "Todavía no hay archivo de emparejamiento: toca antes “Generar archivo de emparejamiento”.",
    "%@ isn't installed yet — install must run first.":
        "%@ todavía no está instalado: primero hay que instalarlo.",
    "%@ isn't a valid IPA — the download it came from probably returned an error page, or the copy stopped partway. Replace it and tap Install again.":
        "%@ no es un IPA válido: es probable que la descarga devolviera una página de error o que la copia se cortara a medias. Sustitúyelo y toca Instalar otra vez.",
    "%@ isn't an IPA. Pick the .ipa file itself — if it looks right, the download may have saved an error page instead, or stopped partway.":
        "%@ no es un IPA. Elige el archivo .ipa en sí; si parece correcto, puede que la descarga guardara una página de error o se cortara a medias.",
    "No IPA imported yet. Tap “Import .ipa” and pick one.":
        "Aún no has importado ningún IPA. Toca “Importar .ipa” y elige uno.",
    "No IPA on this iPhone":
        "No hay ningún IPA correspondiente en este iPhone",
    "Couldn't import %@: %@": "No se ha podido importar %@: %@",
    "That isn't a link SideInstaller can download. Paste the whole https:// address the .ipa downloads from.":
        "SideInstaller no puede descargar ese enlace. Pega la dirección https:// completa desde la que se descarga el .ipa.",
    "That link didn't return an IPA. It has to download the file itself — a page that only links to the .ipa, or one that asks you to sign in first, arrives here as a web page.":
        "Ese enlace no devolvió un IPA. Tiene que descargar el archivo directamente: una página que solo enlaza al .ipa, o que pide iniciar sesión antes, llega aquí como una página web.",
    "Couldn't download that link: %@": "No se pudo descargar ese enlace: %@",
    "there's nothing to download for a custom IPA — import one first":
        "no hay nada que descargar para un IPA personalizado: impórtalo primero",
    "your app": "tu app",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists, or that a request for one is still pending (error 7460). SideInstaller couldn't reuse the certificate that's already there, so it stopped instead of replacing it. See the steps above.":
        "Apple no emitirá un certificado de firma para este Apple ID: informa de que ya existe uno, o de que aún hay una solicitud pendiente (error 7460). SideInstaller no ha podido reutilizar el certificado que ya hay, así que se ha detenido en lugar de sustituirlo. Consulta los pasos de arriba.",
    " (UDID %@)": " (UDID %@)",
    "Couldn't register this iPhone%@ with your Apple ID's developer team, so Apple won't issue a provisioning profile. %@ — see the steps above.":
        "No se ha podido registrar este iPhone%@ en el equipo de desarrollo de tu Apple ID, así que Apple no emitirá un perfil de aprovisionamiento. %@ — consulta los pasos de arriba.",
    "Connect to Wi-Fi": "Conéctate al Wi-Fi",
    "Open Settings › Wi-Fi and join a network.": "Abre Ajustes › Wi-Fi y únete a una red.",
    "Then come back here — this continues automatically.":
        "Después vuelve aquí: el proceso continúa solo.",
    "Tap Connect so the toggle turns on.": "Toca Connect para que el interruptor se active.",
    "Get LocalDevVPN": "Obtener LocalDevVPN",
    "Import an .ipa first": "Importa un .ipa primero",
    "Tap “Import .ipa” above and pick the file — it can live anywhere the Files app can reach, including iCloud Drive or a USB drive.":
        "Toca “Importar .ipa” arriba y elige el archivo: puede estar en cualquier sitio al que llegue la app Archivos, incluidos iCloud Drive o una unidad USB.",
    "Or paste a direct download link under that button, and SideInstaller fetches the .ipa itself.":
        "O pega un enlace de descarga directa debajo de ese botón y SideInstaller descargará el .ipa por ti.",
    "Or open the Files app, press and hold the .ipa, tap Share, and pick SideInstaller — that hands the file over without the picker.":
        "O abre la app Archivos, mantén pulsado el .ipa, toca Compartir y elige SideInstaller: así el archivo llega sin pasar por el selector.",
    "Or copy it into Files › On My iPhone › SideInstaller, where SideInstaller also finds it.":
        "O cópialo en Archivos › En mi iPhone › SideInstaller, donde SideInstaller también lo encuentra.",
    "This is the way in where GitHub is blocked: fetch the IPA on any device, bring it over, and install it here.":
        "Esta es la vía donde GitHub está bloqueado: consigue el IPA en cualquier dispositivo, tráelo e instálalo aquí.",
    "Bring the .ipa yourself": "Trae tú el .ipa",
    "%@ can't be downloaded while its GitHub repository is offline. The other apps still install as usual.":
        "%@ no se puede descargar mientras su repositorio de GitHub esté fuera de línea. Las demás apps se siguen instalando con normalidad.",
    "To install it anyway, get its .ipa from somewhere you trust, name it %@, and copy it into Files › On My iPhone › SideInstaller.":
        "Para instalarlo de todos modos, consigue su .ipa de un sitio en el que confíes, llámalo %@ y cópialo en Archivos › En mi iPhone › SideInstaller.",
    "Then tap Install again — SideInstaller uses your file instead of downloading one.":
        "Después, toca Instalar otra vez — SideInstaller usará tu archivo en lugar de descargar uno.",
    "If you reach GitHub through a VPN or proxy app, turn off LocalDevVPN and turn that one on: iOS runs only one VPN at a time.":
        "Si llegas a GitHub con una app de VPN o proxy, desactiva LocalDevVPN y activa esa: iOS ejecuta solo una VPN a la vez.",
    "Tap “Get the .ipa” below and save the file, or download it on another device and bring it over.":
        "Toca “Obtener el .ipa” abajo y guarda el archivo, o descárgalo en otro dispositivo y pásalo a este.",
    "Back in SideInstaller, pick Custom .ipa under Install, tap “Import .ipa” and choose the file. SideInstaller recognizes %@ and sets it up just like its own download.":
        "De vuelta en SideInstaller, elige IPA personalizado en Instalar, toca “Importar .ipa” y selecciona el archivo. SideInstaller reconoce %@ y lo configura igual que si lo hubiera descargado él mismo.",
    "Turn LocalDevVPN back on, then tap Install.":
        "Vuelve a activar LocalDevVPN y toca Instalar.",
    "Get the .ipa": "Obtener el .ipa",
    "Pair this iPhone in Settings": "Empareja este iPhone en Ajustes",
    "Open the Settings app, then go to Privacy & Security › Developer Mode.":
        "Abre la app Ajustes y ve a Privacidad y seguridad › Modo desarrollador.",
    "Tap “Pair with SideInstaller”.": "Toca “Emparejar con SideInstaller”.",
    "Enter your iPhone’s passcode if it asks for it.":
        "Introduce el código de tu iPhone si te lo pide.",
    "Come back to SideInstaller, read the code it shows you, then type that same code into the prompt in Settings.":
        "Vuelve a SideInstaller, mira el código que te muestra y escribe ese mismo código en el mensaje de Ajustes.",
    "Type the code that appears at the top of the screen into the prompt in Settings. If none appears, come back to SideInstaller to read it.":
        "Escribe el código que aparece en la parte superior de la pantalla en el mensaje de Ajustes. Si no aparece ninguno, vuelve a SideInstaller para verlo.",
    "Allow notifications when SideInstaller asks: that's how the pairing code reaches you in Settings.":
        "Permite las notificaciones cuando SideInstaller lo pida: así te llega el código de emparejamiento en Ajustes.",

    // The pairing Live Activity
    "Privacy & Security › Developer Mode › Pair with SideInstaller":
        "Privacidad y seguridad › Modo desarrollador › Emparejar con SideInstaller",
    "Paired": "Emparejado",
    "Tap to return to SideInstaller.": "Toca para volver a SideInstaller.",

    // The install's progress outside the app
    "Installing %@": "Instalando %@",
    "Paused": "En pausa",
    "Ignore this version": "Ignorar esta versión",
    "已忽略的更新": "Actualizaciones ignoradas",
    "没有已忽略的更新。": "No hay actualizaciones ignoradas.",
    "所有已忽略的版本都将重新提示更新。": "Todas las versiones ignoradas volverán a avisar de actualizaciones.",
    "Pause": "Pausar",
    "Pause all": "Pausar todo",
    "Resume": "Reanudar",
    "Resume all": "Reanudar todo",
    "Open": "Abrir",
    "Open SideInstaller to finish the install.":
        "Abre SideInstaller para terminar la instalación.",
    "Check the App IDs it needs, then tap Install.":
        "Revisa los App ID que necesita y luego toca Instalar.",
    "Tap Trust": "Toca Confiar",
    "Unlock this iPhone and tap Trust when it asks.":
        "Desbloquea este iPhone y toca Confiar cuando te lo pida.",

    "A signing certificate already exists": "Ya existe un certificado de firma",
    "Apple returned error 7460: this Apple ID already has an iOS development certificate, or a request for one is still pending.":
        "Apple ha devuelto el error 7460: este Apple ID ya tiene un certificado de desarrollo de iOS, o hay una solicitud pendiente.",
    "SideInstaller couldn't reuse it. That happens when the certificate was issued somewhere else — AltStore, SideStore, Sideloadly or Xcode on another device — so the private key it needs isn't on this iPhone.":
        "SideInstaller no ha podido reutilizarlo. Eso pasa cuando el certificado se emitió en otro sitio — AltStore, SideStore, Sideloadly o Xcode en otro dispositivo —, así que la clave privada que necesita no está en este iPhone.",
    "Use “Revoke and retry” above, or open Certificates in the Tools tab, tap “Load certificates”, and revoke it there.":
        "Usa “Revocar y reintentar” arriba, o abre Certificados en la pestaña Herramientas, toca “Cargar certificados” y revócalo desde ahí.",
    "Revoking is permanent: every app already signed with that certificate stops launching, on every device.":
        "Revocar es permanente: todas las apps ya firmadas con ese certificado dejarán de abrirse, en todos los dispositivos.",
    "Alternatively, sign in with a different (or spare) Apple ID above, then tap Install again.":
        "Otra opción: inicia sesión arriba con otro Apple ID (o uno de repuesto) y toca Instalar otra vez.",

    // MARK: - Guide cards

    // Guide: reset a locked Apple Account

    "Reset your Apple Account password": "Restablece la contraseña de tu Apple Account",
    "Apple has locked this Apple Account for security reasons, often after too many sign-in attempts. Every sign-in fails until it's unlocked, so tapping Install again won't help yet.":
        "Apple ha bloqueado esta Apple Account por motivos de seguridad, a menudo tras demasiados intentos de inicio de sesión. Todos los inicios de sesión fallarán hasta que se desbloquee, así que tocar Instalar otra vez aún no servirá de nada.",
    "Open iForgot, enter this Apple Account's email, and follow Apple's steps to unlock it and reset its password.":
        "Abre iForgot, introduce el correo de esta Apple Account y sigue los pasos de Apple para desbloquearla y restablecer su contraseña.",
    "Back in SideInstaller, open Settings › Account, swipe left on this Apple ID, tap Edit, and enter the new password.":
        "De vuelta en SideInstaller, abre Ajustes › Cuenta, desliza a la izquierda sobre este Apple ID, toca Editar e introduce la nueva contraseña.",
    "Then tap Install again.": "Después, toca Instalar otra vez.",
    "Open iForgot": "Abrir iForgot",
    "Apple won't let this Apple Account use developer services because of its owner's age (error 1102). Sign in with an adult's Apple Account instead.":
        "Apple no permite que esta Apple Account use los servicios para desarrolladores por la edad de su titular (error 1102). Inicia sesión con la Apple Account de un adulto.",
    "This Apple ID has no App IDs left (error 9120). A free Apple ID can register 10 a week, and each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "Este Apple ID no tiene App ID disponibles (error 9120). Un Apple ID gratuito puede registrar 10 por semana y cada uno cuenta durante 7 días, así que espera a que caduquen algunos o inicia sesión con otro Apple ID.",
    "This iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. Delete one of them, then try again.":
        "Este iPhone ya tiene tres apps firmadas con un Apple ID gratuito, el máximo que permite iOS, contando las caducadas. Elimina una de ellas e inténtalo de nuevo.",
    "This Apple Account can't sign apps":
        "Esta Apple Account no puede firmar apps",
    "Apple only lets adults use the developer services SideInstaller signs apps with, and it reports that this Apple Account belongs to someone younger (error 1102).":
        "Apple solo permite a los adultos usar los servicios para desarrolladores con los que SideInstaller firma las apps, e indica que esta Apple Account pertenece a alguien más joven (error 1102).",
    "Sign in with an adult's Apple Account instead: open Settings › Account and add it there.":
        "Inicia sesión con la Apple Account de un adulto: abre Ajustes › Cuenta y añádela allí.",
    "Apple won't let this Apple Account use developer services until its email address is verified (error 2160). Verify it at account.apple.com, then try again.":
        "Apple no permite que esta Apple Account use los servicios para desarrolladores hasta que se verifique su dirección de correo (error 2160). Verifícala en account.apple.com y vuelve a intentarlo.",
    "Verify your Apple Account's email":
        "Verifica el correo de tu Apple Account",
    "Apple won't let this Apple Account sign apps until its email address is verified (error 2160). Signing in again or through another anisette server won't change that.":
        "Apple no permite que esta Apple Account firme apps hasta que se verifique su dirección de correo (error 2160). Volver a iniciar sesión o usar otro servidor anisette no lo cambiará.",
    "Sign in at account.apple.com with this Apple Account and verify its email address when Apple asks. Apple sends the code or link to that address, so check its spam folder too.":
        "Inicia sesión en account.apple.com con esta Apple Account y verifica su dirección de correo cuando Apple te lo pida. Apple envía el código o el enlace a esa dirección, así que revisa también la carpeta de spam.",
    "Open Apple Account":
        "Abrir Apple Account",
    "No App IDs left this week": "No quedan App ID esta semana",
    "They can't be deleted sooner. Wait until some expire, then tap Install again.":
        "No se pueden eliminar antes. Espera a que caduquen algunos y toca Instalar otra vez.",
    "Or sign in with a different (or spare) Apple ID in Settings › Account, then tap Install again.":
        "O inicia sesión con otro Apple ID (o uno de repuesto) en Ajustes › Cuenta y toca Instalar otra vez.",
    "Three sideloaded apps already": "Ya hay tres apps sideloadeadas",
    "iOS allows three apps signed with a free Apple ID on an iPhone at a time, and it refused a fourth.":
        "iOS permite tres apps firmadas con un Apple ID gratuito en un iPhone a la vez, y ha rechazado una cuarta.",
    "Expired apps count too. Delete one you no longer need from the Home Screen.":
        "Las apps caducadas también cuentan. Elimina de la pantalla de inicio una que ya no necesites.",

    // Guide: import a pairing file

    "Import a pairing file": "Importar un archivo de emparejamiento",
    "iOS %@ is the first version an iPhone can pair with itself on. On this one the pairing file has to be made on a computer.":
        "iOS %@ es la primera versión en la que un iPhone puede emparejarse consigo mismo. En este, el archivo de emparejamiento hay que crearlo en un ordenador.",
    "On a Mac, Windows PC or Linux box, plug this iPhone in, trust the computer, and run jitterbugpair (or “pymobiledevice3 lockdown pair”).":
        "En un Mac, un PC con Windows o Linux, conecta este iPhone, confía en el ordenador y ejecuta jitterbugpair (o “pymobiledevice3 lockdown pair”).",
    "Send the file it writes — a .mobiledevicepairing or .plist — to this iPhone, by AirDrop, iCloud Drive or a cable.":
        "Envía el archivo que genere — un .mobiledevicepairing o .plist — a este iPhone, por AirDrop, iCloud Drive o cable.",
    "Come back here, tap “Import pairing file”, and pick it. Everything after that works as it does on iOS %@.":
        "Vuelve aquí, toca “Importar archivo de emparejamiento” y elígelo. A partir de ahí todo funciona como en iOS %@.",
    "Get jitterbugpair": "Descargar jitterbugpair",

    // MARK: - Revoke-and-retry (Apple error 7460)

    "Click “Save to file…” and send the file to this iPhone, by AirDrop, iCloud Drive or a cable. A pairing file exported from iLoader works too.":
        "Haz clic en “Save to file…” y envía el archivo a este iPhone, por AirDrop, iCloud Drive o cable. También sirve un archivo de emparejamiento exportado desde iLoader.",
    "Come back here, tap “Replace” on the Pairing file card, and pick it.":
        "Vuelve aquí, toca “Sustituir” en la tarjeta “Archivo de emparejamiento” y elígelo.",
    "Get idevice_pair": "Descargar idevice_pair",
    "Make a remote pairing file": "Crear un archivo “Remote pairing”",
    "On a Mac, Windows PC or Linux box, open idevice_pair, plug this iPhone in, and tap Trust if it asks. Pick it, choose “Remote pairing”, click “Create”, and keep this iPhone unlocked until it's done.":
        "En un Mac, un PC con Windows o Linux, abre idevice_pair, conecta este iPhone y toca Confiar si te lo pide. Selecciónalo, elige “Remote pairing”, haz clic en “Create” y mantén este iPhone desbloqueado hasta que termine.",
    "The pairing file you imported is a lockdown one. Since iOS 26.4, this iPhone hangs up on those when they come through LocalDevVPN, so it can't connect, and a new one of the same kind won't either.":
        "El archivo de emparejamiento que has importado es de tipo lockdown. Desde iOS 26.4, este iPhone corta la conexión con esos archivos cuando llegan a través de LocalDevVPN, así que no puede conectarse, y uno nuevo del mismo tipo tampoco.",
    "A certificate already exists": "Ya existe un certificado",
    "Apple won't issue a second signing certificate for this Apple ID. Revoking the one it already has lets the install continue — but it can't be undone.":
        "Apple no emitirá un segundo certificado de firma para este Apple ID. Revocar el que ya tiene permite continuar la instalación, pero no se puede deshacer.",
    "Loading certificates": "Cargando certificados",
    "Revoke and retry": "Revocar y reintentar",
    "Which certificate should be revoked?": "¿Qué certificado quieres revocar?",
    "Apple reports a certificate on this Apple ID, but none came back in the list. It may be a request that's still pending — wait a few minutes and tap Install again.":
        "Apple indica que hay un certificado en este Apple ID, pero la lista ha llegado vacía. Puede que sea una solicitud aún pendiente: espera unos minutos y toca Instalar otra vez.",
    "Every app already signed with the certificate you pick will stop launching, on every device — including apps installed by AltStore, SideStore, or a computer. This can't be undone. The install retries straight afterwards.":
        "Todas las apps ya firmadas con el certificado que elijas dejarán de abrirse, en todos los dispositivos, incluidas las instaladas con AltStore, SideStore o desde un ordenador. Esto no se puede deshacer. La instalación se reintenta justo después.",
    " (expired)": " (caducado)",

    "Couldn't register this device": "No se ha podido registrar este dispositivo",
    "Your Apple ID has hit its limit of registered devices. Free accounts can only register a handful of devices per year and can't remove old ones until the year resets.":
        "Tu Apple ID ha alcanzado el límite de dispositivos registrados. Las cuentas gratuitas solo pueden registrar unos pocos dispositivos al año y no pueden quitar los antiguos hasta que el año se reinicia.",
    "Easiest fix: put a different (or spare) Apple ID in the fields above, then tap Install again.":
        "La solución más sencilla: pon otro Apple ID (o uno de repuesto) en los campos de arriba y toca Instalar otra vez.",
    "SideInstaller couldn't add this iPhone to your Apple ID's developer team automatically. Tapping Install again often works — Apple's developer service is sometimes briefly unavailable.":
        "SideInstaller no ha podido añadir este iPhone al equipo de desarrollo de tu Apple ID automáticamente. Volver a tocar Instalar suele funcionar: el servicio de desarrollo de Apple a veces deja de estar disponible un rato.",
    "If it keeps failing, add the device by hand. Its UDID is:":
        "Si sigue fallando, añade el dispositivo a mano. Su UDID es:",
    "Paste that into the “Register a Device” form in the Apple Developer portal (this requires a paid Apple Developer account), then tap Install again.":
        "Pega eso en el formulario “Register a Device” del portal de Apple Developer (esto requiere una cuenta de pago de Apple Developer) y toca Instalar otra vez.",
    "Open device list": "Abrir la lista de dispositivos",

    "Last step: trust %@": "Último paso: confía en %@",
    "Open Settings › General › VPN & Device Management.":
        "Abre Ajustes › General › VPN y gestión de dispositivos.",
    "Tap your Apple ID under “Developer App”, then tap Trust.":
        "Toca tu Apple ID en “App de desarrollador” y luego toca Confiar.",
    "Open %@ from your Home Screen — you're done.":
        "Abre %@ desde la pantalla de inicio: ya está.",

    "Import the certificate into LiveContainer": "Importa el certificado en LiveContainer",
    "Open LiveContainer from your Home Screen.":
        "Abre LiveContainer desde la pantalla de inicio.",
    "Tap the Settings tab.": "Toca la pestaña Settings.",
    "Tap “Import Certificate From SideStore”.":
        "Toca “Import Certificate From SideStore”.",
    "Wrong device IP": "IP de dispositivo incorrecta",
    "The address in Settings › Advanced › Device IP is one this iPhone already holds, so there's nothing at the other end to connect to.":
        "La dirección en Ajustes › Avanzado › IP del dispositivo es una que este iPhone ya tiene, así que no hay nada al otro extremo a lo que conectarse.",
    "Set it back to 10.7.0.1, the default. In LocalDevVPN that's the value under Settings › Device IP — not the address on its main screen, which is the tunnel's own end.":
        "Vuelve a ponerla en 10.7.0.1, el valor por omisión. En LocalDevVPN es el valor de Ajustes › Device IP, no la dirección de su pantalla principal, que es el extremo del propio túnel.",
    "If you changed LocalDevVPN's addresses, copy its Device IP here — including the /32, if it shows one.":
        "Si cambiaste las direcciones de LocalDevVPN, copia aquí su Device IP, incluido el /32 si lo muestra.",
    "iOS refused the connection to %@ on this iPhone, before anything was sent. It does that for this iPhone's own addresses, like the “Connected to” address on LocalDevVPN's main screen. Device IP, in Settings › Advanced, has to be the address under LocalDevVPN's Settings › Device IP: 10.7.0.1 by default. If it already is, turn LocalDevVPN off and on again, then try again.":
        "iOS rechazó la conexión a %@ en este iPhone, antes de que se enviara nada. Lo hace con las direcciones del propio iPhone, como la que aparece tras “Conectado a” en la pantalla principal de LocalDevVPN. La IP del dispositivo, en Ajustes › Avanzado, tiene que ser la dirección de Ajustes › Device IP de LocalDevVPN (10.7.0.1 por omisión). Si ya lo es, apaga y vuelve a encender LocalDevVPN, y vuelve a intentarlo.",
    "This iPhone hung up on the connection as soon as it opened. From iOS 26.4 on it does that to lockdown pairing files, like this one, when they come through LocalDevVPN. Pair this iPhone with itself instead: tap “Regenerate” under Tools › Pairing, or tap Install, which pairs it first.":
        "Este iPhone ha cortado la conexión nada más abrirse. Desde iOS 26.4 lo hace con los archivos de emparejamiento lockdown, como este, cuando llegan a través de LocalDevVPN. En su lugar, empareja este iPhone consigo mismo: toca “Regenerar” en Herramientas › Emparejamiento, o toca Instalar, que primero lo empareja.",
    "This iPhone hung up on the connection as soon as it opened. Since iOS 26.4 it does that to lockdown pairing files, like this one, when they come through LocalDevVPN, so a new one of the same kind won't help. A remote pairing file still works: on a computer, open idevice_pair, choose “Remote pairing”, click “Create”, then “Save to file…”, and import the file under “Pairing file”.":
        "Este iPhone ha cortado la conexión nada más abrirse. Desde iOS 26.4 lo hace con los archivos de emparejamiento lockdown, como este, cuando llegan a través de LocalDevVPN, así que crear otro del mismo tipo no servirá. Un archivo de emparejamiento “Remote pairing” sigue funcionando: en un ordenador, abre idevice_pair, elige “Remote pairing”, haz clic en “Create” y luego en “Save to file…”, e importa el archivo en “Archivo de emparejamiento”.",
    "This iPhone hung up on the connection: from iOS 26.4 on, it does that to lockdown pairing files like this one when they come through LocalDevVPN. See the steps above.":
        "Este iPhone ha cortado la conexión: desde iOS 26.4 lo hace con los archivos de emparejamiento lockdown como este cuando llegan a través de LocalDevVPN. Consulta los pasos de arriba.",

    // MARK: - About

    "Pairing this iPhone needs it: SideInstaller advertises itself on the local network for Settings to find.":
        "Emparejar este iPhone lo necesita: SideInstaller se anuncia en la red local para que Ajustes lo encuentre.",
    "About": "Información",
    "Version %@ (%@)": "Versión %@ (%@)",
    "SideInstaller installs SideStore and LiveContainer straight onto your iPhone, with no PC involved.":
        "SideInstaller instala SideStore y LiveContainer directamente en tu iPhone, sin necesidad de un PC.",
    "Checking for updates…": "Buscando actualizaciones…",
    "Checking for updates… Tap again to cancel.": "Buscando actualizaciones… Toca de nuevo para cancelar.",
    "Still connecting to GitHub… Tap again to cancel.": "Conectando con GitHub… Toca de nuevo para cancelar.",
    "You're up to date.": "Estás al día.",
    "Couldn't check for updates. Check your connection and try again.":
        "No se pudo buscar actualizaciones. Comprueba tu conexión e inténtalo de nuevo.",

    "Links": "Enlaces",
    "Source code": "Código fuente",
    "Support the project": "Apoya el proyecto",
    "Crypto": "Cripto",
    "Donation wallets for Bitcoin, Ethereum and Solana.":
        "Monederos de donación para Bitcoin, Ethereum y Solana.",
    "Crypto donations": "Donaciones en cripto",
    "Donations are entirely optional. They don't buy anything, unlock any feature or get you anything in return; they're just a way to say thanks if SideInstaller has helped you.":
        "Las donaciones son totalmente opcionales. No compran nada, no desbloquean ninguna función ni te dan nada a cambio; son solo una forma de dar las gracias si SideInstaller te ha ayudado.",
    "Coin": "Moneda",
    "Network: %@": "Red: %@",
    "QR code for the %@ address": "Código QR de la dirección de %@",
    "Copied": "Copiado",
    "Send each coin only on the network shown. Crypto sent on another network can't be recovered.":
        "Envía cada moneda solo por la red indicada. Las criptomonedas enviadas por otra red no se pueden recuperar.",

    "Special thanks": "Agradecimientos especiales",
    "For idevice, the library SideInstaller talks to your iPhone through. None of this exists without it.":
        "Por idevice, la biblioteca con la que SideInstaller se comunica con tu iPhone. Sin ella nada de esto existiría.",
    "For the support, and for spotting the bugs that got fixed because of it.":
        "Por el apoyo y por detectar los fallos que se corrigieron gracias a ello.",
    "For the Japanese translation.": "Por la traducción al japonés.",
    "For the Korean translation.": "Por la traducción al coreano.",
    "For the Turkish translation.": "Por la traducción al turco.",

    "Built with": "Creado con",
    "The open source work this app is built on:":
        "El trabajo de código abierto en el que se apoya esta app:",
    "Pairing, the tunnel and the install itself. By jkcoxson, MIT.":
        "El emparejamiento, el túnel y la instalación en sí. De jkcoxson, MIT.",
    "Apple ID sign in, certificates and signing on the device. By nab138, MIT.":
        "Inicio de sesión con Apple ID, certificados y firma en el dispositivo. De nab138, MIT.",
    "The code signer isideload uses for each app. By Dadoum, LGPL-2.1.":
        "El firmador de código que isideload usa para cada app. De Dadoum, LGPL-2.1.",
    "The sideloading app this installs for you.":
        "La app de sideloading que esta instala por ti.",
    "Runs sideloaded apps without spending an app slot on each one.":
        "Ejecuta apps sideloadeadas sin gastar un espacio de app en cada una.",
    "The developer disk image location spoofing mounts. Mirrored by doronz88.":
        "La imagen de disco de desarrollador que monta la simulación de ubicación. Replicada por doronz88.",

    "Terms": "Términos",

    // MARK: - Madeira

    "%@ needs iOS %d or later. This iPhone runs iOS %@.":
        "%@ necesita iOS %d o posterior. Este iPhone usa iOS %@.",
    "%@ needs iOS %@ or later. This iPhone runs iOS %@.": "%@ necesita iOS %@ o posterior. Este iPhone usa iOS %@.",
    "Minimum iOS": "iOS mínimo",
    "SHA-256": "SHA-256",
    "Show all": "Mostrar todo",
    "Open Madeira from your Home Screen.": "Abre Madeira desde la pantalla de inicio.",
    "In its setup, under “Set up JIT”, pick “In-app with pairing file”: SideInstaller already put the file there, so tap “Continue”.":
        "En su configuración, en “Set up JIT”, elige “In-app with pairing file”: SideInstaller ya ha puesto el archivo ahí, así que toca “Continue”.",
    "In its setup, under “Set up JIT”, pick how this iPhone gets JIT.":
        "En su configuración, en “Set up JIT”, elige cómo obtiene JIT este iPhone.",
    "Madeira renews its own signing from now on, when it's open and LocalDevVPN is connected. SideInstaller gave it a sign-in for that: a token for Apple's developer service, not your password. Madeira can forget it under Settings › Signing.":
        "A partir de ahora Madeira renueva su propia firma, cuando está abierto y LocalDevVPN está conectado. SideInstaller le ha dado un inicio de sesión para eso: un token para el servicio de desarrolladores de Apple, no tu contraseña. Madeira puede olvidarlo en Settings › Signing.",
    "Its signing lasts 7 days. Before they run out, refresh it here under Tools › Sideloaded apps.":
        "Su firma dura 7 días. Antes de que se acaben, renuévala aquí en Herramientas › Apps sideloadeadas.",
    "This pairing file has no RPPairing record, the only kind %@ reads.":
        "Este archivo de emparejamiento no tiene un registro RPPairing, el único tipo que lee %@.",
    "Runs Windows PC games on your iPhone. By Will Faust, GPL-3.0.":
        "Ejecuta juegos de PC para Windows en tu iPhone. De Will Faust, GPL-3.0.",

    // MARK: - App ID cost

    "App IDs for this app": "App IDs de esta app",
    "Cost": "Coste",
    "Left now": "Quedan ahora",
    "Left after": "Quedarán",
    "New App IDs": "App IDs nuevos",
    "This Apple ID doesn't have enough App IDs left: this app needs %d, and %d are left. Each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "A este Apple ID no le quedan suficientes App IDs: esta app necesita %d y quedan %d. Cada uno cuenta durante 7 días, así que espera a que caduquen algunos o inicia sesión con otro Apple ID.",
    "The next one frees up on %@.": "El siguiente se libera el %@.",
    "Your Apple ID already has every App ID this app needs, so installing it uses none.":
        "Tu Apple ID ya tiene todos los App IDs que necesita esta app, así que instalarla no usa ninguno.",
    "Signing registers one App ID for the app, and its extensions share it. It counts for 7 days.":
        "Al firmar se registra un solo App ID para la app, que comparten sus extensiones. Cuenta durante 7 días.",
    "This Apple ID can register %d a week.":
        "Este Apple ID puede registrar %d por semana.",

    // MARK: - Links (sideinstaller://install, sideinstaller://pairingFile)

    "Install from a link?": "¿Instalar desde un enlace?",
    "Download and install": "Descargar e instalar",
    "SideInstaller will download this .ipa, then sign it with your Apple ID and install it. Only go ahead if you trust where the link came from.":
        "SideInstaller descargará este .ipa, lo firmará con tu Apple ID y lo instalará. Continúa solo si confías en el origen del enlace.",
    "It replaces %@, the custom .ipa you have now.": "Sustituye a %@, el IPA personalizado que tienes ahora.",
    "Use SideStore's pairing file?": "¿Usar el archivo de emparejamiento de SideStore?",
    "Import this pairing file?": "¿Importar este archivo de emparejamiento?",
    "Import": "Importar",
    "SideStore sent back the pairing file it has. SideInstaller will connect to this iPhone with it.":
        "SideStore ha devuelto el archivo de emparejamiento que tiene. SideInstaller se conectará a este iPhone con él.",
    "A link sent SideInstaller a pairing file. Only import it if you asked for one: SideInstaller will connect to this iPhone with it.":
        "Un enlace ha enviado a SideInstaller un archivo de emparejamiento. Impórtalo solo si lo has pedido tú: SideInstaller se conectará a este iPhone con él.",
    "It replaces %@.": "Sustituye a %@.",
    "It replaces the pairing file in use now.": "Sustituye al archivo de emparejamiento que se usa ahora.",
    "Get it from SideStore": "Obtenerlo de SideStore",
    "SideStore opens and sends back the pairing file it has.":
        "SideStore se abre y devuelve el archivo de emparejamiento que tiene.",
    "SideStore isn't installed on this iPhone, so there's no pairing file to get from it.":
        "SideStore no está instalado en este iPhone, así que no hay ningún archivo de emparejamiento que obtener de él.",
    "SideInstaller takes the pairing file LiveContainer's built-in SideStore has.":
        "SideInstaller toma el archivo de emparejamiento del SideStore integrado en LiveContainer.",
    "This is the pairing file LiveContainer's built-in SideStore has. SideInstaller will connect to this iPhone with it.":
        "Este es el archivo de emparejamiento del SideStore integrado en LiveContainer. SideInstaller se conectará a este iPhone con él.",
    "In LiveContainer's Multitask Mode, SideInstaller can't open the built-in SideStore's files. Open SideInstaller in LiveContainer without Multitask Mode, then try again, or tap “Import pairing file” and pick the file your computer made.":
        "En el modo multitarea de LiveContainer, SideInstaller no puede abrir los archivos del SideStore integrado. Abre SideInstaller en LiveContainer sin el modo multitarea y vuelve a intentarlo, o toca “Importar archivo de emparejamiento” y elige el archivo que creó tu ordenador.",
    "Inside LiveContainer, SideStore can't send its pairing file back to SideInstaller, and LiveContainer's built-in SideStore has none that SideInstaller can use. Tap “Import pairing file” and pick the file your computer made, or import one into SideStore first, then try again here.":
        "Dentro de LiveContainer, SideStore no puede devolverle su archivo de emparejamiento a SideInstaller, y el SideStore integrado en LiveContainer no tiene ninguno que SideInstaller pueda usar. Toca “Importar archivo de emparejamiento” y elige el archivo que creó tu ordenador, o importa uno primero en SideStore y vuelve a intentarlo aquí.",
    "That install link has no .ipa in it. It needs ?url= followed by the https:// address the .ipa downloads from.":
        "Ese enlace de instalación no contiene ningún .ipa. Necesita ?url= seguido de la dirección https:// desde la que se descarga el .ipa.",
    "That link was meant to carry a pairing file, but what it holds can't be read.":
        "Ese enlace debía traer un archivo de emparejamiento, pero su contenido no se puede leer.",
    "That link carries a file, but it isn't a pairing file.":
        "Ese enlace trae un archivo, pero no es un archivo de emparejamiento.",

    // MARK: - Report a problem

    "Report a problem": "Informar de un problema",
    "Report this problem": "Informar de este problema",
    "Opens a GitHub issue with this app's details, its log and crash logs.":
        "Abre una incidencia en GitHub con los datos de la app, su registro y los registros de fallos.",
    "What happened?": "¿Qué ha pasado?",
    "What were you doing, and what went wrong?": "¿Qué estabas haciendo y qué ha fallado?",
    "Say what you tapped, what you expected and what happened instead. English is best, but any language is fine.":
        "Cuenta qué tocaste, qué esperabas y qué pasó en su lugar. Mejor en inglés, pero cualquier idioma sirve.",
    "Included": "Incluido",
    "Device": "Dispositivo",
    "App": "App",
    "Stopped at": "Detenida en",
    "not connected": "no conectado",
    "none": "ninguno",
    "made on this iPhone": "creado en este iPhone",
    "Runs inside LiveContainer": "Se ejecuta dentro de LiveContainer",
    "on": "activado",
    "off": "desactivado",
    "unknown": "desconocido",
    "yes": "sí",
    "no": "no",
    "latest": "la más reciente",
    "custom server": "servidor personalizado",
    "Auto, starts with %@": "Auto, empieza por %@",
    "Error": "Error",
    "Activity log": "Registro de actividad",
    "%d lines": "%d líneas",
    "Your Apple ID, device name, serial numbers and keys are taken out of the log first.":
        "Antes se quitan del registro el Apple ID, el nombre del dispositivo, los números de serie y las claves.",
    "Crash logs": "Registros de fallos",
    "Looking for crash logs …": "Buscando registros de fallos …",
    "Look for crash logs on this iPhone": "Buscar registros de fallos en este iPhone",
    "Look again": "Buscar de nuevo",
    "No crash logs from SideStore, LiveContainer or Madeira in the last %d days.":
        "No hay registros de fallos de SideStore, LiveContainer ni Madeira de los últimos %d días.",
    "iOS hands SideInstaller its own crashes the next time it opens. Crash logs from SideStore, LiveContainer and Madeira are read from this iPhone through LocalDevVPN.":
        "iOS entrega a SideInstaller sus propios fallos la próxima vez que se abre. Los registros de fallos de SideStore, LiveContainer y Madeira se leen de este iPhone a través de LocalDevVPN.",
    "Open a GitHub issue": "Abrir una incidencia en GitHub",
    "Share": "Compartir",
    "Share the report": "Compartir el informe",
    "Preview the report": "Ver el informe",
    "Report": "Informe",
    "The issue opens filled in. When the log is too long for that, SideInstaller copies it for you to paste at the end of the issue. The whole report is also saved in %@.":
        "La incidencia se abre ya rellenada. Si el registro es demasiado largo para eso, SideInstaller lo copia para que lo pegues al final de la incidencia. El informe completo también se guarda en %@.",
    "Files › On My iPhone": "Archivos › En mi iPhone",
    "Copy the full log": "Copiar el registro completo",
    "Paste the log into the issue": "Pega el registro en la incidencia",
    "Open GitHub": "Abrir GitHub",
    "The full log is too long to fill in, so SideInstaller copied it. On GitHub, tap the end of the text, choose Paste, then submit the issue.":
        "El registro completo es demasiado largo para rellenarlo, así que SideInstaller lo ha copiado. En GitHub, toca el final del texto, elige Pegar y envía la incidencia.",
    "Describe the problem above first.": "Primero describe el problema arriba.",
    "Couldn't save the report: %@": "No se ha podido guardar el informe: %@",

    // MARK: - Official download check

    "Did you download SideInstaller from sideinstaller.net?":
        "¿Descargaste SideInstaller desde sideinstaller.net?",
    "SideInstaller is open source, so anyone can publish a modified copy that steals the Apple ID typed into it. Only sideinstaller.net is official.":
        "SideInstaller es de código abierto, así que cualquiera puede publicar una copia modificada que robe el Apple ID que se escriba en ella. Solo sideinstaller.net es oficial.",
    "Yes, from sideinstaller.net":
        "Sí, desde sideinstaller.net",
    "No, or I'm not sure":
        "No, o no estoy seguro",
    "Don't sign in with this copy":
        "No inicies sesión con esta copia",
    "Copies from anywhere other than sideinstaller.net are unofficial and may have been changed to steal your Apple ID. Delete this one and install SideInstaller from sideinstaller.net, then sign in there.":
        "Las copias de cualquier sitio que no sea sideinstaller.net no son oficiales y pueden haber sido modificadas para robar tu Apple ID. Elimina esta e instala SideInstaller desde sideinstaller.net, y luego inicia sesión allí.",
    "Open sideinstaller.net":
        "Abrir sideinstaller.net",
    "Back":
        "Atrás",
    "I understand the risks":
        "Entiendo los riesgos",
    "Use an unofficial copy?":
        "¿Usar una copia no oficial?",
    "If this copy was changed, it can send your Apple ID and password to someone else. Continue only if you trust where it came from.":
        "Si esta copia fue modificada, puede enviar tu Apple ID y tu contraseña a otra persona. Continúa solo si confías en su origen.",

    // MARK: - Side by Side: their address, and the pairing file SideInstaller gets

    "Couldn't reach their iPhone at %@. Check the address (Settings › Wi-Fi › ⓘ on their iPhone), that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "No se pudo contactar con su iPhone en %@. Comprueba la dirección (Ajustes › Wi-Fi › ⓘ en su iPhone), que ambos iPhone estén en la misma red Wi-Fi y que la red local esté activada para SideInstaller en los Ajustes de este iPhone. Las redes de invitados y las públicas a menudo impiden que los dispositivos se comuniquen entre sí.",
    "Their iPhone": "Su iPhone",
    "They tapped “Don't Trust” on their iPhone. Start again, and have them tap Trust.":
        "Han tocado “No confiar” en su iPhone. Empieza de nuevo y pídeles que toquen Confiar.",
    "Pairs from its Settings": "Se empareja desde sus Ajustes",
    "Waiting for them to tap Trust…": "Esperando a que toquen Confiar…",
    "Tap Trust on their iPhone": "Toca Confiar en su iPhone",
    "On their iPhone: Settings › Wi-Fi › ⓘ next to the network, then “IP Address”.":
        "En su iPhone: Ajustes › Wi-Fi › ⓘ junto a la red y luego “Dirección IP”.",
    "Unlock their iPhone, then tap Trust in the prompt that comes up.":
        "Desbloquea su iPhone y toca Confiar en el aviso que aparece.",
    "This iPhone is %@, so theirs will look similar.": "Este iPhone es %@, así que el suyo se parecerá.",
    "“%@” isn't an IPv4 address. It should look like 192.168.1.42.":
        "“%@” no es una dirección IPv4. Debe tener este aspecto: 192.168.1.42.",
    "Do you have the device's IP?": "¿Tienes la IP del dispositivo?",
    "Optional": "Opcional",
    "SideInstaller asks their iPhone to pair directly. Needed below iOS 27.":
        "SideInstaller pide a su iPhone que se empareje directamente. Necesario por debajo de iOS 27.",
    "Their iPhone pairs from its own Settings, which needs iOS 27.":
        "Su iPhone se empareja desde sus propios Ajustes, lo que requiere iOS 27.",
    "IP address": "Dirección IP",
    "Their iPhone runs iOS %@. From iOS 26.4 on, SideInstaller can't use the pairing their iPhone gives over Wi-Fi, so it needs a pairing file made on a computer.":
        "Su iPhone tiene iOS %@. Desde iOS 26.4, SideInstaller no puede usar el emparejamiento que su iPhone da por Wi-Fi, así que necesita un archivo de emparejamiento hecho en un ordenador.",
    "Get LocalDevVPN from the App Store and connect it: SideInstaller works through it.":
        "Descarga LocalDevVPN desde la App Store y conéctala: SideInstaller funciona a través de ella.",
    "Open SideInstaller. Its pairing file is already in place.":
        "Abre SideInstaller. Su archivo de emparejamiento ya está en su sitio.",
    "Open SideInstaller and import a pairing file made on a computer.":
        "Abre SideInstaller e importa un archivo de emparejamiento hecho en un ordenador.",
    "%@ is an address this iPhone already holds. Side by Side installs onto someone else's iPhone, so use theirs. To install on this one, use the Install tab.":
        "%@ es una dirección que este iPhone ya tiene. Side by Side instala en el iPhone de otra persona: usa el suyo. Para instalar en este, usa la pestaña Instalar.",
    "Their iPhone runs iOS %@. From iOS 26.4 on, %@ can't use the pairing their iPhone gives over Wi-Fi. iOS 27 pairs from its own Settings instead, which works: update their iPhone, then try again and answer No when asked for its IP.":
        "Su iPhone tiene iOS %@. Desde iOS 26.4, %@ no puede usar el emparejamiento que su iPhone da por Wi-Fi. iOS 27 se empareja desde sus propios Ajustes, y así sí funciona: actualiza su iPhone y vuelve a intentarlo respondiendo No cuando se te pida su IP.",

    // MARK: - AltStore

    "couldn't reach %@: %@":
        "no se ha podido conectar con %@: %@",
    "%@ answered HTTP %d":
        "%@ respondió con HTTP %d",
    "%@'s list of apps couldn't be read (%@). Something on this network may have replaced it.":
        "no se ha podido leer la lista de apps de %@ (%@). Puede que algo en esta red la haya sustituido.",
    "the %@ that arrived isn't the file %@ lists, so it isn't installed. Try again later.":
        "el %@ que llegó no es el archivo que indica %@, así que no se instala. Inténtalo de nuevo más tarde.",
    "%@ lists no version of %@ that runs on iOS %@.":
        "%@ no ofrece ninguna versión de %@ que funcione en iOS %@.",
    "Open AltStore from your Home Screen and sign in with your Apple ID.":
        "Abre AltStore desde la pantalla de inicio e inicia sesión con tu Apple ID.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings. Its pairing file is already in place, so the setup skips pairing.":
        "Para instalar y renovar apps sin ordenador, toca “Set up Remote AltServer” en los ajustes de AltStore. Su archivo de emparejamiento ya está en su sitio, así que la configuración se salta el emparejamiento.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings and follow its steps.":
        "Para instalar y renovar apps sin ordenador, toca “Set up Remote AltServer” en los ajustes de AltStore y sigue sus pasos.",
    "Open AltStore and sign in with the same Apple ID.":
        "Abre AltStore e inicia sesión con el mismo Apple ID.",

    // MARK: - LAN transfer (browser page)

    "File not found": "Archivo no encontrado",
    "Invalid path": "Ruta no válida",
    "Couldn't parse the upload": "No se pudo procesar la subida",
    "No such page": "No existe esa página",
    "Download": "Descargar",
    "Download complete": "Descarga completada",
    "%@ downloaded. You can install it from the Downloads page.": "%@ descargado. Puedes instalarlo desde la página de descargas.",
    "Delete this file?": "¿Eliminar este archivo?",
    "This directory is empty": "(Este directorio está vacío)",
    "SideInstaller LAN Transfer": "Transferencia LAN de SideInstaller",
    "SideInstaller File Transfer": "Transferencia de archivos de SideInstaller",
    "Upload": "Subir",
    "File": "Archivo",
    "Size": "Tamaño",
    "Add": "Añadir",
    "Add Source": "Añadir fuente",
    "Anyone on your LAN can access it without a password. Turn it off when done.": "Cualquiera en tu LAN puede acceder sin contraseña. Apágalo cuando termines.",
    "Appearance": "Apariencia",
    "Apple ID sign-in failed on %@. Last error: %@": "Error al iniciar sesión con el ID de Apple en %@. Último error: %@",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). Revoke it under Tools › Certificates, then refresh again.": "Apple no emitirá un certificado de firma para este ID de Apple: indica que ya existe uno (error 7460). Revócalo en Herramientas › Certificados y actualiza de nuevo.",
    "Auto Refresh": "Actualización automática",
    "Built-in tunnel interface": "Interfaz del túnel integrado",
    "Built-in tunnel: interface 10.7.1.1/32 and peer 10.7.0.1/32 by default. Address changes take effect the next time the tunnel connects.": "Túnel integrado: interfaz 10.7.1.1/32 y par 10.7.0.1/32 de forma predeterminada. Los cambios de dirección surten efecto en la próxima conexión del túnel.",
    "Certificate password:": "Contraseña del certificado:",
    "Couldn't reach the device at %@:%d at all. The loopback VPN is most likely off, or Device IP isn't the address it carries: in LocalDevVPN that's the one under Settings › Device IP (10.7.0.1 by default), not the “Connected to” address on its main screen. First check that the phone and the computer are on the same Wi-Fi (the local tunnel needs a local network).": "No se pudo contactar con el dispositivo en %@:%d. Lo más probable es que la VPN de bucle local esté desactivada o que la IP del dispositivo no sea la dirección que usa: en LocalDevVPN es la que está en Ajustes › IP del dispositivo (10.7.0.1 por defecto), no la dirección «Conectado a» de su pantalla principal. Comprueba primero que el teléfono y el ordenador estén en la misma Wi-Fi (el túnel local necesita una red local).",
    "Dark": "Oscuro",
    "Every app and app extension SideInstaller signs needs an App ID. A free Apple ID can register 10 a week, and each one counts for 7 days.": "Cada app y cada extensión que firma SideInstaller necesita un ID de app. Un ID de Apple gratuito puede registrar 10 por semana, y cada uno cuenta durante 7 días.",
    "Export certificate (p12)": "Exportar certificado (p12)",
    "Follow System": "Seguir el sistema",
    "Import failed": "Error al importar",
    "Light": "Claro",
    "Loading…": "Cargando…",
    "Location is not set to “Always”, so only silent audio is keeping the app alive — renewal from the lock screen may be suspended. Set Location to “Always” in Settings.": "La ubicación no está en «Siempre», así que solo el audio silencioso mantiene la app activa; la renovación desde la pantalla de bloqueo puede suspenderse. Pon la ubicación en «Siempre» en Ajustes.",
    "No IPA imported.": "No hay ningún IPA importado.",
    "No sources yet. Tap + to add one.": "Aún no hay fuentes. Toca + para añadir una.",
    "Refresh apps automatically in background": "Actualizar apps automáticamente en segundo plano",
    "SideInstaller stays alive in the background (silent audio + location) and checks every 30 minutes. Apps whose signing expires within 3 days are re-signed automatically. Location access must be set to “Always” and the tunnel must stay connected (the built-in tunnel is enough). The system also wakes the app in the background from time to time to run a check — don't swipe it away from the app switcher.": "SideInstaller se mantiene activo en segundo plano (audio silencioso + ubicación) y comprueba cada 30 minutos. Las apps cuya firma caduca en 3 días se vuelven a firmar automáticamente. El acceso a la ubicación debe estar en «Siempre» y el túnel debe permanecer conectado (basta el túnel integrado). El sistema también despierta la app en segundo plano de vez en cuando para hacer una comprobación; no la cierres desde el selector de apps.",
    "Skipped: not signed by the team you're signed in as, so a certificate-signed app is never re-signed here.": "Omitido: no está firmado por el equipo con el que iniciaste sesión, así que una app firmada con certificado nunca se vuelve a firmar aquí.",
    "Source URL": "URL de la fuente",
    "That isn't a usable source link.": "Ese no es un enlace de fuente utilizable.",
    "The built-in tunnel couldn't start. See the log for the reason, then try again.": "El túnel integrado no pudo iniciarse. Consulta el registro para ver el motivo e inténtalo de nuevo.",
    "Transfer files to Documents over LAN": "Transferir archivos a Documents por LAN",
    "Tunnel peer (device IP)": "Par del túnel (IP del dispositivo)",
    "Tunnel standby": "Túnel en espera",
    "WebDAV failed to start": "Error al iniciar WebDAV",
    "WebDAV file service": "Servicio de archivos WebDAV",
    "Wi-Fi not connected": "Wi-Fi no conectado",
    "导出描述文件": "Exportar perfil de aprovisionamiento",
    "导出后可在 LiveContainer 里导入同一张证书，不用再找原文件；密码不一起导出，导入时再填一次。": "Tras exportarlo, puedes importar el mismo certificado en LiveContainer sin buscar el archivo original; la contraseña no se exporta, la escribirás de nuevo al importar.",
    "Beta": "Beta",
    "名字不能以. 开头": "El nombre no puede empezar por un punto",
    // SIDE-35 (0.9.124): new keys.
    "Modified edition": "Edición modificada",
    "Archive": "Archivo",
    "%@ (extracted)": "%@ (extraído)",
    "Source is too large": "La fuente es demasiado grande",
    "Folders can't be deleted": "Las carpetas no se pueden eliminar",
    // SIDE-36 (0.9.125): new keys.
    "Couldn't read this source": "No se ha podido leer esta fuente",
    "Listing certificates failed: %@": "Error al listar los certificados: %@",
    "Revoke failed: %@": "Error al revocar: %@",
    "Couldn't parse p12 export result.": "No se ha podido analizar el resultado de la exportación p12.",
    "Export failed: %@": "Error en la exportación: %@",
    "Listing App IDs failed: %@": "Error al listar los ID de app: %@",
    "Enabling entitlements failed: %@": "Error al activar los derechos: %@",
    "Waiting for this install to finish…": "Esperando a que termine esta instalación…",
    "This file is being installed. Wait until it finishes.": "Este archivo se está instalando. Espera a que termine.",
    "The device answered on the RSD port at %@, then the tunnel port it opened was unreachable on that same address — dropped or refused, across %@. The device is there; what's in front of it is forwarding some ports and not others. The tunnel opens on a fresh high port every attempt, so a rule-based proxy that forwards the RSD port alone can never cover it. Use a loopback VPN that blanket-forwards every port on the RSD subnet. Re-pairing won't help — the pairing is fine.": "El dispositivo respondió en el puerto RSD en %@, pero el puerto de túnel que abrió era inalcanzable en esa misma dirección — descartado o rechazado, en %@. El dispositivo está ahí; lo que hay delante solo reenvía algunos puertos y no otros. El túnel se abre en un puerto alto nuevo en cada intento, así que un proxy basado en reglas que solo reenvíe el puerto RSD nunca podrá cubrirlo todo. Usa una VPN de loopback que reenvíe todos los puertos de la subred RSD. Volver a emparejar no servirá — el emparejamiento está bien.",
    "The tunnel port never answered and never refused on any address (%@) — the connection is being swallowed rather than rejected. That's usually a VPN or firewall dropping traffic on the RSD subnet. Check the VPN is still up, then try again.": "El puerto del túnel nunca respondió ni rechazó en ninguna dirección (%@): la conexión se está tragando en lugar de rechazarse. Normalmente es una VPN o un cortafuegos que descarta el tráfico en la subred RSD. Comprueba que la VPN sigue activa y vuelve a intentarlo.",
    "Something accepted the tunnel connection but failed the encrypted handshake on top of it. Either another process holds that port, or this pairing file's key no longer matches the device. Pair again, and if that doesn't take, restart the loopback VPN.": "Algo aceptó la conexión del túnel pero falló el handshake cifrado. O bien otro proceso ocupa ese puerto, o bien la clave de este archivo de emparejamiento ya no coincide con el dispositivo. Vuelve a emparejar y, si no funciona, reinicia la VPN de loopback.",
    "The device rejected this pairing file: it's for a different device, or the pairing was revoked (a reset, a restore, or Developer Mode being turned off). Pair with this iPhone again to get a fresh file.": "El dispositivo rechazó este archivo de emparejamiento: es de otro dispositivo, o el emparejamiento fue revocado (un restablecimiento, una restauración o el modo de desarrollador desactivado). Vuelve a emparejar este iPhone para obtener un archivo nuevo.",
    "The tunnel didn't come up, and the failure didn't match any known cause. The raw error is in the log.": "El túnel no se estableció y el fallo no coincide con ninguna causa conocida. El error en bruto está en el registro.",
    "Diagnostics: remote pairing advertisement: %@; Developer Mode: %@.": "Diagnóstico: anuncio de emparejamiento remoto: %@; modo de desarrollador: %@.",
    "No anisette servers are configured.": "No hay servidores anisette configurados.",
    "Sign-in failed.": "Error al iniciar sesión.",
    "This folder can't be renamed or moved.": "Esta carpeta no se puede renombrar ni mover.",
    "This file is being signed. Wait until it finishes.": "Este archivo se está firmando. Espera a que termine.",
    "This file is being renewed. Wait until it finishes.": "Este archivo se está renovando. Espera a que termine.",
    "This only clears the list. Installed apps are not affected.": "Esto solo borra la lista. Las apps instaladas no se ven afectadas.",
    "empty account config": "La configuración de la cuenta está vacía",
    "%d files, first %@: %@": "%d archivos, el primero %@ : %@",
    "%d 个文件": "%d archivos",
    "%@ isn't listed": "%@ no está en la lista",
    "the data couldn't be read": "No se pudieron leer los datos",
    "Couldn't reach this iPhone. Check the connection and try again.": "No se pudo conectar a este iPhone. Comprueba la conexión e inténtalo de nuevo.",
    "the connection to this iPhone failed": "la conexión con este iPhone falló.",

    // MARK: - SIDE-43+44 (0.9.132)
    "This Apple ID has no development team. Sign in at developer.apple.com once to create one, then try again.": "Este ID de Apple no tiene un equipo de desarrollo. Inicia sesión una vez en developer.apple.com para crear uno y vuelve a intentarlo.",
    "That certificate belongs to another Apple ID, or it was revoked.": "Ese certificado pertenece a otro ID de Apple o fue revocado.",
    "That App ID is no longer on this team.": "Ese ID de app ya no está en este equipo.",
    "That file isn't a certificate archive (.p12). Check the file and try again.": "Ese archivo no es un paquete de certificados (.p12). Revisa el archivo y vuelve a intentarlo.",
    "There's no signing certificate on this Apple ID yet. Install an app first — that's what creates it.": "Aún no hay un certificado de firma en este ID de Apple. Instala primero una app: es la instalación lo que lo crea.",
    "Check the network connection and try again.": "Comprueba la conexión de red y vuelve a intentarlo.",
    "Apple didn't accept the sign-in. Check the Apple ID and password, then try again.": "Apple no aceptó el inicio de sesión. Comprueba el ID de Apple y la contraseña y vuelve a intentarlo.",
    "Sign-ins are being limited right now. Wait a few minutes and try again.": "Los inicios de sesión están limitados ahora mismo. Espera unos minutos y vuelve a intentarlo.",
    "Apple's service didn't answer. Try again in a bit.": "El servicio de Apple no respondió. Vuelve a intentarlo dentro de un momento.",
    "This iPhone is out of storage space. Free some space and try again.": "Este iPhone no tiene espacio de almacenamiento. Libera espacio y vuelve a intentarlo.",
    "A file this step needed is missing. Check the file library and try again.": "Falta un archivo necesario para este paso. Revisa la biblioteca de archivos y vuelve a intentarlo.",
    "Something went wrong. Check the activity log and try again.": "Algo salió mal. Revisa el registro de actividad y vuelve a intentarlo.",
    "Couldn't read the certificate list.": "No se pudo leer la lista de certificados.",
    "Couldn't read what the import did.": "No se pudo leer el resultado de la importación.",
    "Couldn't read the App ID list.": "No se pudo leer la lista de ID de app.",
    "Couldn't read Apple's reply.": "No se pudo leer la respuesta de Apple.",
    "瘦身改包解压失败。": "Error al descomprimir para aligerar el paquete.",
    "瘦身改包压包失败。": "Error al comprimir para aligerar el paquete.",
    "Pairing file for another iPhone": "Archivo de emparejamiento de otro iPhone",
    "This pairing file belongs to another iPhone (UDID %@). The iPhone connected now is %@.": "Este archivo de emparejamiento pertenece a otro iPhone (UDID %@). El iPhone conectado ahora es %@.",
    "The route server couldn't plan this route.": "El servidor de rutas no pudo planificar esta ruta.",
    "Their iPhone connected but stopped responding before asking for a code. Try pairing again.": "Su iPhone se conectó pero dejó de responder antes de pedir un código. Vuelve a emparejarlo.",
    "The pairing code wasn't entered in time. Pair again and enter the code when it appears.": "El código de emparejamiento no se introdujo a tiempo. Empareja de nuevo e introduce el código cuando aparezca.",
    "Their iPhone rejected this pairing file: it's for a different device, or the pairing was revoked (a reset, a restore, or Developer Mode being turned off). Pair with their iPhone again to get a fresh file.":
        "Su iPhone rechazó este archivo de emparejamiento: pertenece a otro dispositivo, o el emparejamiento fue revocado (un restablecimiento, una restauración o el Modo desarrollador desactivado). Empareja su iPhone de nuevo para obtener un archivo nuevo.",
    "Their iPhone answered, but the tunnel port it opened couldn't be reached — something between the two iPhones is forwarding some ports and not others. Check both iPhones are on the same Wi-Fi network (not a guest network), and that Local Network is on for SideInstaller in this iPhone's Settings. Re-pairing won't help — the pairing is fine.":
        "Su iPhone respondió, pero no se pudo llegar al puerto del túnel que abrió: algo entre los dos iPhone solo deja pasar algunos puertos. Comprueba que ambos iPhone estén en la misma red Wi-Fi (no una red de invitados) y que la red local esté activada para SideInstaller en los Ajustes de este iPhone. Volver a emparejar no servirá de nada: el emparejamiento está bien.",
    "Their iPhone never answered the tunnel port and never refused it — the connection is being swallowed rather than rejected. That's usually the Wi-Fi network or a firewall dropping traffic on the way. Check both iPhones are on the same Wi-Fi network, then try again.":
        "Su iPhone nunca respondió al puerto del túnel ni lo rechazó: la conexión se pierde por el camino en lugar de ser rechazada. Normalmente es la red Wi-Fi o un cortafuegos que descarta el tráfico. Comprueba que ambos iPhone estén en la misma red Wi-Fi y vuelve a intentarlo.",
    "Something accepted the tunnel connection but the encrypted handshake on top of it failed. Either another process holds that port, or this pairing file's key no longer matches their iPhone. Pair again.":
        "Algo aceptó la conexión del túnel, pero el intercambio cifrado sobre ella falló. O bien otro proceso ocupa ese puerto, o bien la clave de este archivo de emparejamiento ya no coincide con su iPhone. Empareja de nuevo.",
    "GitHub answered HTTP %d":
        "GitHub respondió HTTP %d",
    "The code was incorrect. Try again.":
        "El código era incorrecto. Inténtalo de nuevo.",
    "A code was already sent and is still valid. Enter it.":
        "Ya se envió un código y sigue siendo válido. Introdúcelo.",
    "That way isn't available. Choose another way.":
        "Ese método no está disponible. Elige otro.",
    "That didn't work. Try another way.":
        "No funcionó. Prueba otro método.",
    // MARK: - Developer team

    "Free · %@": "Gratuito · %@",
    "Paid · %@": "De pago · %@",
    "This Apple Account is on %d developer teams. Pick the one that signs.":
        "Esta Apple Account está en %d equipos de desarrollo. Elige el que firma.",
    "Which Team?": "¿Qué equipo?",
    "Signed this copy of SideInstaller": "Firmó esta copia de SideInstaller",
    "A free team's apps last 7 days; a paid team's last a year.":
        "Las apps de un equipo gratuito duran 7 días; las de uno de pago, un año.",
    "An app installed with another team isn't replaced: signing it with this one installs a second copy.":
        "Una app instalada con otro equipo no se reemplaza: firmarla con este instala una segunda copia.",
    "SideInstaller remembers the pick for this Apple ID. To pick again, open Settings › Account, swipe the Apple ID left and tap Team.":
        "SideInstaller recuerda la elección para este Apple ID. Para elegir de nuevo, abre Ajustes › Cuenta, desliza a la izquierda sobre el Apple ID y toca Equipo.",
    "No developer team was picked, so the sign-in stopped.":
        "No se eligió ningún equipo de desarrollo, así que el inicio de sesión se detuvo.",
    "Your Apple Account is on more than one developer team. Open SideInstaller and pick the one that signs.":
        "Tu Apple Account está en más de un equipo de desarrollo. Abre SideInstaller y elige el que firma.",
    "Pick the team again?": "¿Elegir el equipo de nuevo?",
    "Pick Again": "Elegir de nuevo",
    "The next sign-in with “%@” asks which developer team signs.":
        "El próximo inicio de sesión con “%@” preguntará qué equipo de desarrollo firma.",
    // Shortcuts actions (ShortcutsSupport.swift and the *Shortcuts.swift files).
    "%@ can't be refreshed: SideInstaller has no IPA to sign it again from. Refresh it in whatever installed it, or import its .ipa into SideInstaller first.":
        "No se puede renovar %@: SideInstaller no tiene un IPA con el que volver a firmarla. Renuévala en la app que la instaló o importa antes su .ipa en SideInstaller.",
    "%@ is installed.":
        "%@ está instalado.",
    "Apple is asking you to finish signing in. Continue in SideInstaller to answer it.":
        "Apple te pide que termines de iniciar sesión. Continúa en SideInstaller para responder.",
    "LocalDevVPN is connected.":
        "LocalDevVPN está conectada.",
    "LocalDevVPN isn't connected. Connect it before this action runs: Shortcuts' Set VPN action can, or turn on “Start LocalDevVPN when needed” in SideInstaller's Settings.":
        "LocalDevVPN no está conectada. Conéctala antes de que se ejecute esta acción: la acción de VPN de Atajos puede hacerlo. Si no, activa “Iniciar LocalDevVPN cuando haga falta” en los Ajustes de SideInstaller.",
    "LocalDevVPN isn't connected. Continue in SideInstaller to connect it.":
        "LocalDevVPN no está conectada. Continúa en SideInstaller para conectarla.",
    "No route is playing.":
        "No se está reproduciendo ninguna ruta.",
    "Open SideInstaller and accept its terms first.":
        "Primero abre SideInstaller y acepta sus términos.",
    "Pick where the route starts, or set a location first.":
        "Elige dónde empieza la ruta o fija antes una ubicación.",
    "Route started: %@, about %@.":
        "Ruta iniciada: %@, unos %@.",
    "That place has no coordinates. Pick it on the map, or type its address.":
        "Ese lugar no tiene coordenadas. Elígelo en el mapa o escribe su dirección.",
    "The install didn't start. Open SideInstaller to see why.":
        "La instalación no se ha iniciado. Abre SideInstaller para ver por qué.",

    // MARK: - Sources

    "Suggested":
        "Sugeridas",

    "Paste the link of a SideStore or AltStore source, or of a .json source file. Its apps, their updates and release notes show here.":
        "Pega el enlace de una fuente de SideStore o AltStore, o de un archivo de fuente .json. Sus apps, actualizaciones y notas aparecerán aquí.",
    "Add a source":
        "Añadir una fuente",
    "Updates":
        "Actualizaciones",
    "Update":
        "Actualizar",
    "Your sources":
        "Tus fuentes",
    "Check for updates":
        "Buscar actualizaciones",
    "Copy link":
        "Copiar enlace",
    "Source options":
        "Opciones de la fuente",
    "What's new":
        "Novedades",
    "Version history":
        "Historial de versiones",
    "This version has no release notes.":
        "Esta versión no tiene notas.",
    "%d update":
        "%d actualización",
    "%d updates":
        "%d actualizaciones",
    "%d updates · Total size: %@": "%d actualizaciones · Tamaño total: %@",
    "%d 个可更新": "%d actualizaciones disponibles",
    "全部更新进行中，等它跑完再批量安装。":
        "Hay una actualización de todas las apps en curso. Espera a que termine antes de instalar en lote.",
    "全部更新进行中，等它跑完再重装。":
        "Hay una actualización de todas las apps en curso. Espera a que termine antes de reinstalar.",
    "全部更新进行中，等它跑完再重试。":
        "Hay una actualización de todas las apps en curso. Espera a que termine antes de reintentarlo.",
    "全部更新进行中，等它跑完再续签。": "Hay una actualización de todas las apps en curso. Espera a que termine antes de renovar.",
    "An update-all batch is running. Wait for it to finish, then try again.":
        "Hay una actualización de todas las apps en curso. Espera a que termine y vuelve a intentarlo.",
    "全部更新进行中，等它跑完再更新。":
        "Hay una actualización de todas las apps en curso. Espera a que termine antes de actualizar.",
    "上次刷新失败：%@": "La última actualización falló: %@",
    "已停止更新：成功 %d 个，剩余 %d 个未更新。":
        "Actualización detenida: %d correctas, %d restantes sin actualizar.",
    "%d source":
        "%d fuente",
    "%d sources":
        "%d fuentes",
    "Update to %@":
        "Actualizar a %@",
    "Update now": "Actualizar ahora",
    "Install %@ %@?":
        "¿Instalar %@ %@?",
    "Version %@ · from %@":
        "Versión %@ · de %@",
    "%@ installed · %@ available":
        "%@ instalada · %@ disponible",
    "%@ installed · up to date":
        "%@ instalada · al día",
    "That source is already added.":
        "Esa fuente ya está añadida.",
    "The source answered with HTTP %d.":
        "La fuente respondió con HTTP %d.",
    "Couldn't reach the source: %@":
        "No se pudo acceder a la fuente: %@",
    "That isn't a source link. Paste the whole https:// address of the source.":
        "Eso no es un enlace de fuente. Pega la dirección https:// completa de la fuente.",
    "That link didn't return a source. It has to be the source's JSON file itself.":
        "Ese enlace no devolvió una fuente. Tiene que ser el archivo JSON de la fuente.",
    "Downloads the IPA from the source, then signs it with your Apple ID and installs it, as a custom .ipa would be.":
        "Descarga el IPA de la fuente y luego lo firma con tu Apple ID y lo instala, como un .ipa personalizado.",
    "This version is older than the newest one. It's installed over the copy on this iPhone, which may not open data a newer version saved.":
        "Esta versión es más antigua que la más reciente. Se instala sobre la copia de este iPhone, que quizá no abra datos guardados por una versión más nueva.",
    "This version is older than the one on this iPhone (%@). Installed over it, it may not open data the newer version saved.":
        "Esta versión es más antigua que la de este iPhone (%@). Instalada encima, quizá no abra los datos guardados por la versión más nueva.",

    // MARK: - JIT

    "%@ has the JIT memory it asked for, so SideInstaller let go of it. JIT stays on until it quits.":
        "%@ ya tiene la memoria JIT que pidió, así que SideInstaller la soltó. El JIT sigue activo hasta que se cierre.",
    "%@ of JIT memory prepared": "%@ de memoria JIT preparada",
    "%d app can use JIT": "%d app puede usar JIT",
    "%d apps can use JIT": "%d apps pueden usar JIT",
    "Attach and detach": "Adjuntar y soltar",
    "Attaching the debugger": "Adjuntando el depurador",
    "Auto: %@": "Automático: %@",
    "Connecting to this iPhone's debugger": "Conectando con el depurador de este iPhone",
    "Couldn't open %@ under the debugger: %@": "No se pudo abrir %@ con el depurador: %@",
    "Couldn't reach the debugger on this iPhone: %@":
        "No se pudo llegar al depurador de este iPhone: %@",
    "Enable JIT": "Activar JIT",
    "Continue JIT for %@": "Continuar JIT para %@",
    "JIT is on for %@ until it quits.": "JIT activo para %@ hasta que se cierre.",
    "JIT is on. SideInstaller stays attached while %@ runs: keep SideInstaller in the background, since closing it ends JIT.":
        "JIT activo. SideInstaller sigue adjunto mientras %@ se ejecuta: deja SideInstaller en segundo plano, porque cerrarlo termina el JIT.",
    "JIT needs Developer Mode. Turn it on under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "El JIT necesita el Modo desarrollador. Actívalo en Ajustes › Privacidad y seguridad › Modo desarrollador, y confírmalo después del reinicio.",
    "JIT on for %@": "JIT activo para %@",
    "Legacy": "Heredado",
    "No app on this iPhone is signed for development, which a debugger needs. Install the app with SideStore or SideInstaller, which sign apps that way, then load the apps again.":
        "Ninguna app de este iPhone está firmada para desarrollo, algo que un depurador necesita. Instala la app con SideStore o SideInstaller, que firman las apps así, y vuelve a cargar las apps.",
    "No apps can use JIT": "Ninguna app puede usar JIT",
    "Opening %@": "Abriendo %@",
    "Quit %@": "Cerrar %@",
    "The debugger couldn't attach to %@ (%@). Install it again with SideStore or SideInstaller, which sign apps so a debugger can attach.":
        "El depurador no pudo adjuntarse a %@ (%@). Vuelve a instalarla con SideStore o SideInstaller, que firman las apps para que un depurador pueda adjuntarse.",
    "The debugger lost %@ (%@). Open it with JIT again.":
        "El depurador perdió %@ (%@). Vuelve a abrirla con JIT.",
    "Universal": "Universal",

    // MARK: - Batch install, history empty state & clear-downloads failures (0.9.151)

    "安装所选": "Instalar selección",
    "正在安装第 %d/%d 个：%@": "Instalando %d/%d: %@",
    "批量安装完成：%d 个已安装。": "Instalación por lotes terminada: %d instaladas.",
    "批量安装完成：成功 %d 个，失败 %d 个。失败：%@": "Instalación por lotes terminada: %d correctas y %d fallidas. Fallidas: %@",
    "等 %d 个": "y %d más",
    "其中 %d 个不是 IPA，已跳过。": "%d no eran IPA y se omitieron.",
    "已有安装在进行，先等当前安装完成再批量安装。": "Ya hay una instalación en curso. Espera a que termine para instalar por lotes.",
    "已有安装在进行，先等当前安装完成再试。": "Ya hay una instalación en curso. Espera a que termine e inténtalo de nuevo.",
    "正在签名，等它跑完再批量安装。": "Firmando. Espera a que termine para instalar por lotes.",
    "Installed apps will be listed here.": "Las apps instaladas aparecerán aquí.",
    "以下 %d 个删除失败：%@": "No se pudieron eliminar %d: %@",

    // MARK: - F1 source toggle, F2 source export/import & F3 download rename (0.9.152)

    "Enabled": "Activa",
    "Names can't be empty, contain /, or start with .": "Los nombres no pueden estar vacíos, contener / ni empezar por .",
    "Export sources": "Exportar fuentes",
    "Import sources": "Importar fuentes",
    "The clipboard has no source list to import.": "El portapapeles no tiene una lista de fuentes para importar.",
    "Imported %d, already added %d, failed %d.": "%d importadas, %d ya añadidas, %d fallidas.",

    // MARK: - F3 update-all, F4 batch move & F5 log export (0.9.154)

    "全部更新": "Actualizar todo",
    "正在更新第 %d/%d 个：%@": "Actualizando %d/%d: %@",
    "正在读取已装 App…": "Leyendo las apps instaladas…",
    "全部更新完成：%d 个已更新。": "Actualizaciones completadas: %d actualizadas.",
    "全部更新完成：成功 %d 个，失败 %d 个。失败：%@": "Actualizaciones completadas: %d correctas y %d fallidas. Fallidas: %@",
    "移动": "Mover",
    "已移动 %d 个。": "%d movidos.",
    "已移动 %d 个，失败 %d 个。失败：%@": "%d movidos, %d fallidos. Fallidos: %@",
    "导出日志": "Exportar registro",

    // MARK: - F-C download speed/ETA & F-G Wi-Fi only downloads (0.9.156)

    "%@/s": "%@/s",
    "%@ left": "quedan %@",
    "Download over cellular?": "¿Descargar con datos móviles?",
    "Size: %@": "Tamaño: %@",
    "Size unknown": "Tamaño desconocido",
    "You're on cellular data. This download will use your mobile data.": "Estás usando datos móviles. Esta descarga consumirá tus datos móviles.",
    "Wi-Fi only downloads": "Descargas solo por Wi-Fi",
    "When on, a download over cellular data asks first, so a large IPA doesn't use your mobile data.": "Si está activado, una descarga con datos móviles pregunta primero, para que un IPA grande no consuma tus datos móviles.",
    "Downloads": "Descargas",

    // MARK: - F-3 enterprise certificate expiry notice (0.9.157)

    "Enterprise certificate expiring": "Certificado empresarial a punto de caducar",
    "The enterprise certificate expires on %@. Re-import it in time.": "El certificado empresarial caduca el %@. Vuelve a importarlo a tiempo.",
    "The enterprise provisioning profile expires on %@. Re-import it in time.": "El perfil de aprovisionamiento empresarial caduca el %@. Vuelve a importarlo a tiempo.",

    // MARK: - 0.9.159: delete after install, downgrade check, dev-cert notice

    "Delete the IPA after installing": "Eliminar el IPA después de instalar",
    "Automatically clean up old versions after installing": "Limpiar automáticamente las versiones antiguas después de instalar",
    "Deletes the source IPA after a successful install. Files used for renewal are kept.": "Elimina el IPA de origen tras una instalación correcta. Los archivos usados para la renovación se conservan.",
    "After a successful install, older versions of the same app are deleted automatically. Renewal sources are kept.": "Tras una instalación correcta, las versiones antiguas de la misma app se eliminan automáticamente. Las fuentes de renovación se conservan.",
    "Install an older version?": "¿Instalar una versión anterior?",
    "Installed: %@ · This IPA: %@": "Instalada: %@ · Este IPA: %@",
    "Couldn't read their iPhone's iOS version. Reconnect and try again — installing without it could put an app their iPhone can't run on it.": "No se pudo leer la versión de iOS de su iPhone. Vuelve a conectarte e inténtalo de nuevo: instalar sin conocerla podría instalar una app que su iPhone no puede ejecutar.",
    "Development certificate expiring": "Certificado de desarrollo a punto de caducar",
    "The development certificate \"%@\" expires on %@. Renew it in time, or installs will fail.": "El certificado de desarrollo «%@» caduca el %@. Renuévalo a tiempo o las instalaciones fallarán.",
    "This IPA asks for %@, which a free Apple ID certificate can't provide. Those features will silently stop working after install.": "Este IPA pide %@, algo que un certificado de Apple ID gratuito no puede proporcionar. Esas funciones dejarán de funcionar silenciosamente tras la instalación.",
    "Before you install": "Antes de instalar",
    "Reinstall all": "Reinstalar todo",
    "Reinstall all finished: %d succeeded, %d failed, %d skipped.": "Reinstalación completada: %d correctas, %d fallidas, %d omitidas.",
    "Failed: %@": "Fallidas: %@",
    "Still getting ready. Try again in a moment.": "Aún preparándose. Inténtalo de nuevo en un momento.",

    // MARK: - 0.9.161: uninstall, clean up old versions, last-checked, partial pairing write

    "Uninstall": "Desinstalar",
    "Uninstall %@?": "¿Desinstalar %@?",
    "This removes %@ from this iPhone, including its data.": "Esto elimina %@ de este iPhone, incluidos sus datos.",
    "SideInstaller can't uninstall itself.": "SideInstaller no puede desinstalarse a sí mismo.",
    "Clean up old versions": "Limpiar versiones antiguas",
    "Clean up %d old versions?": "¿Limpiar %d versiones antiguas?",
    "Only the newest version of each app is kept. Deleted files can't be recovered.": "Solo se conserva la versión más reciente de cada app. Los archivos eliminados no se pueden recuperar.",
    "Cleaned up %d old versions.": "Se limpiaron %d versiones antiguas.",
    "Failed to delete %d files: %@": "No se pudieron eliminar %d archivos: %@",
    "%d renewal source files were skipped.": "Se omitieron %d archivos de origen de renovación.",
    "Including %d signed IPAs installed via enterprise install.": "Incluidos %d IPA firmados instalados mediante instalación empresarial.",
    "The source will be removed, along with its cached data and last checked time.": "La fuente se eliminará, junto con sus datos en caché y la hora de la última comprobación.",
    "No old versions to clean up.": "No hay versiones antiguas que limpiar.",
    "%d files skipped (in use or needed for renewal).": "%d archivos omitidos (en uso o necesarios para la renovación).",
    "%d files couldn't be deleted: %@": "No se pudieron eliminar %d archivos: %@",
    "上次巡检：%@": "Última revisión: %@",
    "Checked just now": "Comprobado ahora mismo",
    "Checked %d minutes ago": "Comprobado hace %d minutos",
    "Checked %d hours ago": "Comprobado hace %d horas",
    "Checked %d days ago": "Comprobado hace %d días",
    "Pairing file installed into %@, but couldn't be written into %@.": "Archivo de emparejamiento instalado en %@, pero no se pudo escribir en %@.",

    // 0.9.164
    "Loop route": "Repetir la ruta en bucle",
    "Newer than installed %@": "Más reciente que la instalada %@",
    "Older than installed %@": "Más antigua que la instalada %@",
    "Same as installed %@": "Igual que la instalada %@",
    "Show in Downloads": "Mostrar en Descargas",
    "Timed out waiting for the install slot — the download was discarded. Try again.": "Se agotó el tiempo de espera del hueco de instalación — la descarga se descartó. Inténtalo de nuevo.",
    "Still installing — check the Install page for progress.": "Sigue instalando — consulta la página de instalación para ver el progreso.",
    "Installing — tap to cancel": "Instalando — toca para cancelar",

    // 0.9.166
    "All": "Todo",
    "Succeeded": "Correctos",
    "Restore real location when done": "Restaurar la ubicación real al terminar",
    "移动“%@”？": "¿Mover \"%@\"?",
    "This is the IPA on the Install tab. Moving it empties that slot — install it from its new folder instead.": "Este es el IPA de la pestaña Instalar. Al moverlo, ese hueco queda vacío; instálalo desde su nueva carpeta.",
    "Move": "Mover",
    "其中 %d 个因拒绝降级而跳过。": "%d se omitieron por rechazar la versión anterior.",

    // 0.9.167
    "Folder": "Carpeta",
    "Export history": "Exportar historial",
    "No files match the current filter.": "Ningún archivo coincide con el filtro actual.",

    // 0.9.174
    "Retry all": "Reintentar todo",
    "Skip": "Omitir",
    "Clear all": "Borrar todo",
    "Clear all failed downloads?": "¿Borrar todas las descargas fallidas?",
    "全部更新进行中，等它跑完再安装。": "Hay una actualización de todas las apps en curso. Espera a que termine antes de instalar.",
    "其中 %d 个已跳过。": "De los cuales se omitieron %d.",

    // 0.9.178
    "从未巡检": "Nunca realizada",
    "上次自动续签：%@": "Última renovación automática: %@",

    // 0.9.179
    "Choose how to sign": "Elige cómo firmar",
    "Enterprise signing keeps the Bundle ID unchanged.": "La firma con el certificado empresarial mantiene el Bundle ID sin cambios.",
    "Apple ID signing changes the Bundle ID to “original ID.team ID”, so it installs as a second icon.": "La firma con el ID de Apple cambia el Bundle ID a “ID original.ID de equipo” y se instala como un segundo icono.",
    "Update to %@ · %@": "Actualizar a %@ · %@",

    // 0.9.182
    "从未自动续签": "Nunca renovado automáticamente",
    "粘贴": "Pegar",
    "Recent links": "Enlaces recientes",
    "Clear recent links": "Borrar enlaces recientes",
    "Copy Bundle ID": "Copiar Bundle ID",

    // 0.9.187: Files page search placeholder + others/system file groups.
    "搜索文件名 / App 名 / Bundle ID": "Buscar por nombre de archivo, app o Bundle ID",
    "系统文件": "Archivos del sistema",
    "其他文件": "Otros archivos",

    // MARK: - Mobile Data Mode (beta)

    "Next, SideInstaller signs in to Apple, downloads the app and has Apple sign it, which needs the internet.":
        "Ahora SideInstaller inicia sesión en Apple, descarga la app y hace que Apple la firme, y para eso necesita internet.",
    "Next, SideInstaller signs in to Apple, which needs the internet.":
        "Ahora SideInstaller inicia sesión en Apple, y para eso necesita internet.",
    "Next, Apple signs the app, which needs the internet.":
        "Ahora Apple firma la app, y para eso hace falta internet.",
    "Next, SideInstaller downloads the developer disk image, which needs the internet.":
        "Ahora SideInstaller descarga la imagen de disco de desarrollador, y para eso necesita internet.",
    "Next, Apple signs the developer disk image for this iPhone, which needs the internet.":
        "Ahora Apple firma la imagen de disco de desarrollador para este iPhone, y para eso hace falta internet.",
    "Try Mobile Data Mode?":
        "¿Probar el Modo datos móviles?",
    "This iPhone is on mobile data, not Wi-Fi, and iOS doesn't accept new connections from LocalDevVPN then.":
        "Este iPhone está usando datos móviles, no Wi-Fi, y en ese caso iOS no acepta conexiones nuevas desde LocalDevVPN.",
    "Mobile Data Mode works around that with Airplane Mode: you turn it on while SideInstaller connects, and off again when SideInstaller needs the internet. SideInstaller tells you when.":
        "El Modo datos móviles lo evita con el Modo Avión: lo activas mientras SideInstaller se conecta y lo desactivas cuando SideInstaller necesita internet. SideInstaller te avisa de cuándo.",
    "Wi-Fi is the stable way, and the safer one. To use it, turn on Wi-Fi and try again.":
        "El Wi-Fi es la forma estable, y la más segura. Para usarlo, activa el Wi-Fi y vuelve a intentarlo.",
    "Try Mobile Data Mode":
        "Probar el Modo datos móviles",
    "Use Wi-Fi Instead":
        "Usar Wi-Fi",
    "Turn on Airplane Mode":
        "Activa el Modo Avión",
    "The connection SideInstaller kept has closed, so it needs a new one.":
        "La conexión que SideInstaller mantenía se ha cerrado, así que necesita una nueva.",
    "Open Control Center: swipe down from the top-right corner of the screen.":
        "Abre el Centro de control: desliza hacia abajo desde la esquina superior derecha de la pantalla.",
    "Tap Airplane Mode to turn it on. Leave Wi-Fi off and LocalDevVPN connected.":
        "Toca Modo Avión para activarlo. Deja el Wi-Fi apagado y LocalDevVPN conectada.",
    "Come back to SideInstaller. It carries on by itself.":
        "Vuelve a SideInstaller. Seguirá solo.",
    "Then pair this iPhone with SideInstaller in Settings, as usual.":
        "Después empareja este iPhone con SideInstaller en Ajustes, como siempre.",
    "Connecting in Airplane Mode":
        "Conectando en Modo Avión",
    "Keep Airplane Mode on until SideInstaller asks you to turn it off.":
        "Mantén el Modo Avión activado hasta que SideInstaller te pida desactivarlo.",
    "Turn off Airplane Mode":
        "Desactiva el Modo Avión",
    "SideInstaller is connected, and keeps its connection once mobile data is back.":
        "SideInstaller está conectado y mantiene la conexión cuando vuelvan los datos móviles.",
    "Open Control Center again.":
        "Abre de nuevo el Centro de control.",
    "Tap Airplane Mode to turn it off.":
        "Toca Modo Avión para desactivarlo.",
    "Come back to SideInstaller. It carries on once mobile data is back.":
        "Vuelve a SideInstaller. Seguirá en cuanto vuelvan los datos móviles.",
    "You can turn off Airplane Mode":
        "Ya puedes desactivar el Modo Avión",
    "SideInstaller is done with Airplane Mode for now, and keeps its connection for what you do next. Turn Airplane Mode off whenever you like.":
        "Por ahora SideInstaller ya no necesita el Modo Avión y mantiene la conexión para lo que hagas después. Desactiva el Modo Avión cuando quieras.",
    "Waiting for Airplane Mode…":
        "Esperando el Modo Avión…",
    "Airplane Mode is on, but LocalDevVPN isn't connected. Open it and connect it again.":
        "El Modo Avión está activado, pero LocalDevVPN no está conectada. Ábrela y vuelve a conectarla.",
    "Waiting for mobile data…":
        "Esperando los datos móviles…",
    // 0.9.195: cellular-install dial wait / pre-sign link check.
    "Waiting for the device pairing port…":
        "Esperando el puerto de enlace del dispositivo…",
    "Install failed — see the steps below.":
        "La instalación falló — consulta los pasos siguientes.",
    "The device link dropped before signing, and re-dialling it failed (%@). Signing didn't start.":
        "La conexión con el dispositivo se perdió antes de firmar y el reintento falló (%@). La firma no comenzó.",
    "This iPhone is on mobile data. Continue in SideInstaller to use Mobile Data Mode.":
        "Este iPhone está usando datos móviles. Continúa en SideInstaller para usar el Modo datos móviles.",
    "Mobile data":
        "Datos móviles",
    "Mobile Data Mode":
        "Modo datos móviles",
    "Import a GPX, KML or GeoJSON file, or a list of coordinates, and the device moves along it at the speed you pick. When it ends, the device stays at its last point, unless restoring the real location when done is on.":
        "Importa un archivo GPX, KML o GeoJSON, o una lista de coordenadas, y el dispositivo lo recorre a la velocidad elegida. Al terminar, se queda en el último punto, a menos que esté activada la restauración de la ubicación real.",
    "Refresh location service": "Actualizar el servicio de ubicación",
    "Refreshing… %ds": "Actualizando… %ds",
    "Location refresh timed out — the session may have closed. Try again.": "La actualización de la ubicación caducó; es posible que la sesión se haya cerrado. Inténtalo de nuevo.",
    "No simulated location to refresh yet — set one first.": "Aún no hay ninguna ubicación simulada para actualizar; define una primero.",
    // 0.9.197: self-update exit note + landed/failed report; duplicate
    // cleanup now groups by bundle ID (duplicates vs old versions).
    "The app will quit once while updating — that's normal. Reopen it afterwards and you'll be on the new version.": "La app se cerrará una vez durante la actualización, es normal. Vuelve a abrirla después y estarás en la nueva versión.",
    "Updated to %@ — you're on the latest version.": "Actualizado a %@ — estás en la última versión.",
    "Self-update to %@ didn't finish — tap Check for updates to try again.": "La autoactualización a %@ no terminó — toca «Buscar actualizaciones» para intentarlo de nuevo.",
    "Found %d duplicate groups and %d old-version groups. %d old copies will be deleted. The newest version in each group is kept. This can't be undone.": "Se encontraron %d grupos duplicados y %d grupos de versiones antiguas. Se eliminarán %d copias antiguas. En cada grupo se conserva la versión más reciente. Esto no se puede deshacer.",
    "Clean up old copies (%d)": "Limpiar copias antiguas (%d)",
    "Cleaned up %d old copies.": "%d copias antiguas limpiadas.",
    "Clean up duplicates & old versions": "Limpiar duplicados y versiones antiguas",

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


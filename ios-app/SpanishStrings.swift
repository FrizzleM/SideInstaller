import Foundation

/// Spanish translations, keyed by the English string passed to `L(_:)`. Missing
/// keys fall back to English. Keep `%@`/`%d` placeholders, and leave product and
/// third-party UI names in English.

let spanishStrings: [String: String] = [

    // MARK: - Shared

    "Cancel": "Cancelar",
    "Copy": "Copiar",
    "Copy logs": "Copiar registros",
    "Email": "Correo electrónico",
    "Password": "Contraseña",
    "Install": "Instalar",
    "Installing": "Instalando",
    "Cancelling": "Cancelando",
    "Installed": "Instalado",
    "Something went wrong": "Algo ha ido mal",
    "an app by Frizzle": "una app de Frizzle",
    "device": "dispositivo",

    // MARK: - Welcome

    "I have accepted the": "Acepto los",
    "Start": "Comenzar",

    // Pre-iOS 27: the pairing file has to be imported

    "You'll need a pairing file": "Necesitarás un archivo de emparejamiento",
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
    "The Apple ID can't be changed while an app is being installed or refreshed.":
        "No se puede cambiar el Apple ID mientras se instala o se renueva una app.",
    "Edit": "Editar",
    "Remove": "Eliminar",
    "No Apple ID saved yet. Add one and SideInstaller will use it for every sign-in.":
        "Aún no hay ningún Apple ID guardado. Añade uno y SideInstaller lo usará en cada inicio de sesión.",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in. Swipe a row to edit its password or remove it.":
        "Se guarda en el llavero de este iPhone y solo se envía a Apple al iniciar sesión. Desliza una fila para editar su contraseña o eliminarla.",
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
    "Submit": "Enviar",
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

    "Update available": "Actualización disponible",
    "SideInstaller %@ is available — you're on %@.":
        "SideInstaller %@ ya está disponible — tienes instalada la %@.",
    "Get the latest version": "Obtener la última versión",

    // Release notes (About, the update banner's "What's new")

    "Release notes": "Notas de la versión",
    "What changed in each version, from GitHub.": "Qué cambió en cada versión, desde GitHub.",
    "New": "Nueva",
    "No notes for this version.": "No hay notas para esta versión.",
    "View on GitHub": "Ver en GitHub",
    "Open on GitHub": "Abrir en GitHub",
    "Couldn't load the release notes. Check your connection and try again.":
        "No se pudieron cargar las notas de la versión. Comprueba tu conexión e inténtalo de nuevo.",
    "GitHub is limiting requests from this network. Try again in a few minutes.":
        "GitHub está limitando las solicitudes desde esta red. Inténtalo de nuevo en unos minutos.",

    "From the website": "Desde la web",
    "Sign it with your Apple ID": "Firmarla con tu Apple ID",
    "Install it in LiveContainer": "Instalarla en LiveContainer",
    "LiveContainer isn't installed on this iPhone.": "LiveContainer no está instalado en este iPhone.",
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
    "Downloading… %@": "Descargando… %@",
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
    "Success: last steps": "Listo: últimos pasos",
    "Action needed": "Necesita tu atención",
    "Step %@ of %@": "Paso %@ de %@",
    "Show all steps": "Mostrar todos los pasos",
    "Show fewer steps": "Mostrar menos pasos",

    // MARK: - LocalDevVPN

    "LocalDevVPN isn't connected. Connect it, then try again.":
        "LocalDevVPN no está conectada. Conéctala e inténtalo de nuevo.",

    // MARK: - Install steps

    "Check the connection": "Comprobar la conexión",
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
    "Couldn't write into %@. The pairing file went into %@.":
        "No se ha podido escribir en %@. El archivo de emparejamiento se ha instalado en %@.",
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
    "iOS %@ can't create its own pairing file — that needs iOS %@. Import one made on a computer under “Pairing file”, then try again.":
        "iOS %@ no puede crear su propio archivo de emparejamiento: eso necesita iOS %@. Importa uno creado en un ordenador en “Archivo de emparejamiento” y vuelve a intentarlo.",

    // MARK: - Pairing service status

    "not paired": "sin emparejar",
    "connected": "conectado",
    "requesting Local Network…": "solicitando acceso a la red local…",
    "Local Network denied": "acceso a la red local denegado",
    "waiting for device…": "esperando al dispositivo…",
    "advertising — open Settings › Privacy & Security › Developer Mode":
        "visible en la red — abre Ajustes › Privacidad y seguridad › Modo desarrollador",
    "enter PIN %@ in Settings": "introduce el PIN %@ en Ajustes",
    "paired: %@ (%dB)": "emparejado: %@ (%d B)",
    "failed: empty pairing file": "error: archivo de emparejamiento vacío",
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
    "This certificate has no serial number, so it can't be exported.":
        "Este certificado no tiene número de serie, así que no se puede exportar.",
    "Only the certificate SideInstaller signs with can be exported: the private key of any other stays on the device that asked Apple for it.":
        "Solo se puede exportar el certificado con el que firma SideInstaller: la clave privada de cualquier otro se queda en el dispositivo que se lo pidió a Apple.",
    "Couldn't export the certificate: %@": "No se pudo exportar el certificado: %@",
    "Export certificate": "Exportar certificado",
    "Password (optional)": "Contraseña (opcional)",
    "Export": "Exportar",
    "Exporting": "Exportando",
    "Saves this certificate and its private key as a .p12 file, for another signing app or a computer to sign with. Choose a password, which you'll need to import the file, or leave it empty: signing apps import it without one, but a Mac won't. Keep the file to yourself.":
        "Guarda este certificado y su clave privada en un archivo .p12, para que otra app de firma o un ordenador firme con él. Elige una contraseña, que necesitarás para importar el archivo, o deja el campo vacío: las apps de firma lo importan sin ella, pero un Mac no. No se lo des a nadie.",
    "SideInstaller can export only the certificate it signs with, and none of these is it: a certificate's private key stays on the device that asked Apple for it.":
        "SideInstaller solo puede exportar el certificado con el que firma, y ninguno de estos lo es: la clave privada de un certificado se queda en el dispositivo que se lo pidió a Apple.",
    "SideInstaller signs with this one": "SideInstaller firma con este",
    "SideInstaller itself is signed with this one": "El propio SideInstaller está firmado con este",

    // MARK: - SideStore's certificate (sidestore://certificate)

    "Use SideStore's certificate": "Usar el certificado de SideStore",
    "Checking the certificate": "Comprobando el certificado",
    "SideStore opens and sends back its certificate. SideInstaller then signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideStore se abre y devuelve su certificado. Luego SideInstaller también firma con él, así que con un Apple ID gratuito ninguna de las dos apps tiene que revocar el de la otra.",
    "Apple won't issue a second signing certificate for this Apple ID. If you're signed in to SideStore with it, SideInstaller can sign with SideStore's certificate too, and nothing is revoked. Otherwise, revoke the one it has: the install then continues, but it can't be undone.":
        "Apple no emitirá un segundo certificado de firma para este Apple ID. Si has iniciado sesión en SideStore con este Apple ID, SideInstaller también puede firmar con el certificado de SideStore y no se revoca nada. Si no, revoca el que ya tiene: la instalación continúa, pero no se puede deshacer.",
    "If you're signed in to SideStore with this Apple ID, tap “Use SideStore's certificate” above: SideInstaller signs with that one too, and nothing is revoked.":
        "Si has iniciado sesión en SideStore con este Apple ID, toca “Usar el certificado de SideStore” arriba: SideInstaller también firmará con ese y no se revoca nada.",
    "SideInstaller signs with “%@” from now on. Nothing was revoked, so the apps already signed with it keep working.":
        "A partir de ahora SideInstaller firma con “%@”. No se ha revocado nada, así que las apps ya firmadas con él siguen funcionando.",
    "SideInstaller already signs with “%@”.": "SideInstaller ya firma con “%@”.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (SideStore may be signed in with a different one). Nothing was changed.":
        "Ese certificado no es de este Apple ID: se ha revocado o pertenece a otro Apple ID (puede que SideStore tenga la sesión iniciada con otro). No se ha cambiado nada.",
    "The certificate siboot left isn't one of this Apple ID's: it has been revoked, or siboot signed in with another Apple ID. Nothing was changed.":
        "El certificado que dejó siboot no es de este Apple ID: se ha revocado o siboot inició sesión con otro Apple ID. No se ha cambiado nada.",
    "The certificate siboot left couldn't be opened with the password it left. Nothing was changed. Install SideInstaller again with siboot to sign with the same certificate.":
        "El certificado que dejó siboot no se pudo abrir con la contraseña que dejó junto a él. No se ha cambiado nada. Vuelve a instalar SideInstaller con siboot para firmar con el mismo certificado.",
    "Couldn't use that certificate: %@": "No se ha podido usar ese certificado: %@",
    "SideStore isn't installed on this iPhone, so there's no certificate to get from it.":
        "SideStore no está instalado en este iPhone, así que no hay ningún certificado que obtener de él.",
    "SideStore didn't send its certificate. If you haven't signed in to SideStore yet, it has none: sign in there with this Apple ID, then try again.":
        "SideStore no ha enviado su certificado. Si aún no has iniciado sesión en SideStore, no tiene ninguno: inicia sesión allí con este Apple ID y vuelve a intentarlo.",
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
    "Downloading the developer disk image… %d%%": "Descargando la imagen de disco de desarrollador… %d%%",
    "Setting": "Fijando",
    "Reset to real location": "Volver a la ubicación real",
    "Some apps can tell": "Algunas apps lo notan",
    "iOS marks a location set this way as simulated, and any app that asks can see that. Attendance apps, banks and some games may refuse it. SideInstaller can't hide the mark: to use one of them, reset to the real location first, then open it again.":
        "iOS marca como simulada una ubicación fijada así, y cualquier app que lo consulte puede verlo. Las apps de control horario, los bancos y algunos juegos pueden rechazarla. SideInstaller no puede ocultar esa marca: para usar una de ellas, vuelve antes a la ubicación real y ábrela de nuevo.",
    "Location set to %@.": "Ubicación fijada en %@.",
    "Location reset. The device is using its own again.":
        "Ubicación restablecida. El dispositivo vuelve a usar la suya.",
    "That isn't a valid coordinate.": "Esa coordenada no es válida.",
    "Location session closed — set it up again.":
        "La sesión de ubicación se ha cerrado: vuelve a prepararla.",
    "Downloading %@ failed (HTTP %d).": "La descarga de %@ ha fallado (HTTP %d).",
    "Couldn't build the download URL for %@.":
        "No se ha podido construir la URL de descarga de %@.",

    // Location › saved places and GPX routes.
    "Saved places": "Lugares guardados",
    "Save this place": "Guardar este lugar",
    "Rename this place": "Renombrar este lugar",
    "Rename": "Renombrar",
    "Name": "Nombre",
    "Show on map": "Ver en el mapa",
    "Tap Save under the map to keep the spot under the pin. Tapping a saved place sets it straight away.":
        "Toca Guardar bajo el mapa para conservar el punto bajo el pin. Al tocar un lugar guardado, se fija al instante.",
    "Play a GPX route": "Reproducir una ruta GPX",
    "Import a GPX, KML or GeoJSON file, or a list of coordinates, and the device moves along it at the speed you pick, then stays at its last point.":
        "Importa un archivo GPX, KML o GeoJSON, o una lista de coordenadas, y el dispositivo lo recorrerá a la velocidad que elijas; al final se queda en el último punto.",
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
    "Route paused · %d%%": "Ruta en pausa · %d%%",
    "Pause": "Pausar",
    "Resume": "Reanudar",
    "At the end": "Al final",
    "Stay there": "Quedarse ahí",
    "Start again": "Empezar de nuevo",
    "Go back to the real location": "Volver a la ubicación real",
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
    "The route server couldn't plan this route (%@).":
        "El servidor de rutas no ha podido planificar esta ruta (%@).",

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
    "Beta": "Beta",
    "Recommended": "Recomendados",
    "Select all": "Seleccionar todo",
    "None": "Ninguno",
    "Value|None": "Ninguno",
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
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). Under Tools › Certificates, use SideStore's certificate or revoke that one, then refresh again.":
        "Apple no emite un certificado de firma para este Apple ID: informa de que ya existe uno (error 7460). En Herramientas › Certificados, usa el certificado de SideStore o revoca ese, y vuelve a renovar.",
    "An install is already running. Wait for it to finish, then refresh.":
        "Ya hay una instalación en curso. Espera a que termine y renueva después.",
    "Getting ready": "Preparando",
    "Stopping after this app": "Se detendrá tras esta app",
    "Refreshing %@": "Renovando %@",
    "Signed by team %@, not the one you're signed in as — refreshing it here would install a second copy.":
        "Firmada por el equipo %@, no por aquel con el que has iniciado sesión: renovarla aquí instalaría una segunda copia.",
    "Refreshed. Its seven days start again now.":
        "Renovada. Sus siete días empiezan de nuevo ahora.",
    "Nothing was refreshed.": "No se renovó nada.",
    "Refreshed %d of %d apps.": "Renovadas %d de %d apps.",
    "Refresh all apps?": "¿Renovar todas las apps?",
    "Refresh all": "Renovar todas",
    "My apps|Refresh": "Renovar",
    "%@ will be signed again with your Apple ID and installed over the copy on this device. It keeps its data, and its seven days start over.":
        "%@ se firmará de nuevo con tu Apple ID y se instalará sobre la copia de este dispositivo. Conserva sus datos y sus siete días empiezan de cero.",
    "%d apps will be signed again with your Apple ID and installed over the copies on this device. They keep their data, and their seven days start over.":
        "%d apps se firmarán de nuevo con tu Apple ID y se instalarán sobre las copias de este dispositivo. Conservan sus datos y sus siete días empiezan de cero.",
    "%@ will get a new provisioning profile from Apple, so its seven days start over. If that isn't enough, it's signed and installed again. It keeps its data.":
        "%@ recibirá un nuevo perfil de aprovisionamiento de Apple y sus siete días empezarán de cero. Si no basta, se firmará y se instalará de nuevo. Conserva sus datos.",
    "%d apps will get new provisioning profiles from Apple, so their seven days start over. Where that isn't enough, the app is signed and installed again. They keep their data.":
        "%d apps recibirán nuevos perfiles de aprovisionamiento de Apple y sus siete días empezarán de cero. Si a alguna no le basta, se firmará y se instalará de nuevo. Conservan sus datos.",
    "%@ will be signed again with your certificate and installed over the copy on this device. It keeps its data.":
        "%@ se firmará de nuevo con tu certificado y se instalará sobre la copia de este dispositivo. Conserva sus datos.",
    "%d apps will be signed again with your certificate and installed over the copies on this device. They keep their data.":
        "%d apps se firmarán de nuevo con tu certificado y se instalarán sobre las copias de este dispositivo. Conservan sus datos.",
    "%d app can be refreshed from this page.":
        "%d app puede renovarse desde esta página.",
    "%d apps can be refreshed from this page.":
        "%d apps pueden renovarse desde esta página.",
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
    "No matching profile": "Ningún perfil coincidente",
    "Expires today": "Caduca hoy",
    "Expires tomorrow": "Caduca mañana",
    "Expires in %d days — %@": "Caduca en %d días — %@",
    "Expired %@": "Caducó el %@",
    "Unused profiles": "Perfiles sin usar",
    "Issued to App IDs no installed app is running on, by whichever app or service signed them. iOS keeps each until it runs out.":
        "Emitidos para App ID en los que no se ejecuta ninguna app instalada, por la app o el servicio que los firmó. iOS conserva cada uno hasta que caduca.",
    "Older profiles": "Perfiles más antiguos",
    "Bundle identifier": "Identificador del paquete",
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
    "The link to their iPhone didn't come up: %@":
        "No se pudo abrir el enlace con su iPhone: %@",
    "%d%% downloaded": "%d%% descargado",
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

    "Couldn't download %@: %@": "No se pudo descargar %@: %@",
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
    "Open SideStore and sign in with the same Apple ID. Its pairing file is already in place.":
        "Abre SideStore e inicia sesión con el mismo Apple ID. Su archivo de emparejamiento ya está en su sitio.",
    "Open LiveContainer, go to its Settings tab, and tap “Import Certificate From SideStore”.":
        "Abre LiveContainer, ve a su pestaña Settings y toca “Import Certificate From SideStore”.",

    // MARK: - Settings

    "Settings": "Ajustes",
    "Done": "Listo",
    "Language": "Idioma",
    "App language": "Idioma de la app",
    "Main color": "Color principal",
    "Secondary color": "Color secundario",
    "Cards, popups and quiet buttons use a dark shade of it.": "Las tarjetas, las ventanas emergentes y los botones secundarios usan un tono oscuro de este color.",
    "Custom": "Personalizado",
    "Hex code": "Código hexadecimal",
    "Blue": "Azul",
    "Purple": "Morado",
    "Pink": "Rosa",
    "Red": "Rojo",
    "Orange": "Naranja",
    "Yellow": "Amarillo",
    "Green": "Verde",
    "Teal": "Verde azulado",
    "Sounds": "Sonidos",
    "Sound effects": "Efectos de sonido",
    "Auto": "Automático",
    // The Tunnel section: starting LocalDevVPN from here.
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic — the device just isn't listening on its pairing port. That port only opens while Developer Mode is on, and iOS asks for it again after every restart: turn it on under Settings › Privacy & Security › Developer Mode, then try again. If it's already on, pair this iPhone again under “Pairing file”.":
        "Algo en %@:%d rechazó la conexión, así que el túnel funciona: es el dispositivo el que no está escuchando en su puerto de emparejamiento. Ese puerto solo se abre con el Modo de desarrollador activado, y iOS vuelve a pedirlo tras cada reinicio: actívalo en Ajustes › Privacidad y seguridad › Modo de desarrollador y vuelve a intentarlo. Si ya está activado, vuelve a emparejar este iPhone desde “Archivo de emparejamiento”.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port: Developer Mode is off. Turn it on under Settings › Privacy & Security › Developer Mode (the iPhone restarts), then try again.":
        "Algo en %@:%d rechazó la conexión, así que el túnel funciona, pero este iPhone no está escuchando en su puerto de emparejamiento: el Modo de desarrollador está desactivado. Actívalo en Ajustes › Privacidad y seguridad › Modo de desarrollador (el iPhone se reinicia) y vuelve a intentarlo.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port, although Developer Mode is on. Pair this iPhone again under “Pairing file”, then try again. If it still fails, restart the iPhone.":
        "Algo en %@:%d rechazó la conexión, así que el túnel funciona, pero este iPhone no está escuchando en su puerto de emparejamiento, aunque el Modo de desarrollador está activado. Vuelve a emparejar este iPhone desde “Archivo de emparejamiento” y vuelve a intentarlo. Si sigue fallando, reinicia el iPhone.",
    "Start LocalDevVPN when needed": "Iniciar LocalDevVPN cuando haga falta",
    "Start LocalDevVPN now": "Iniciar LocalDevVPN ahora",

    "Downloaded IPAs": "IPA descargados",
    "%@ used": "%@ ocupados",
    "imported": "importado",
    "No downloaded IPAs. Ones you install from the Install tab are cached here.":
        "No hay IPA descargados. Los que instales desde la pestaña Instalar se guardan aquí.",
    "Downloaded %@": "Descargado el %@",
    "Added %@": "Añadido %@",
    "Delete this download?": "¿Eliminar esta descarga?",
    "Delete": "Eliminar",
    "“%@” (%@) will be removed. You can download it again any time from the Install tab.":
        "Se eliminará “%@” (%@). Puedes volver a descargarlo cuando quieras desde la pestaña Instalar.",
    "“%@” (%@) will be removed. SideInstaller can still refresh an app installed from it with a new provisioning profile, but can't sign the app again without this file.":
        "Se eliminará “%@” (%@). SideInstaller podrá seguir renovando una app instalada desde este archivo con un nuevo perfil de aprovisionamiento, pero sin él no podrá volver a firmarla.",
    "Couldn't delete %@: %@": "No se ha podido eliminar %@: %@",
    "Server": "Servidor",
    "Custom…": "Personalizado…",
    "Server URL": "URL del servidor",
    "Anisette Server": "Servidor Anisette",
    "Starts with %@": "Empieza por %@",
    "Auto starts with the server that signed in last, then tries the others, the ones most likely to work first.":
        "El modo Automático empieza por el servidor con el que se inició sesión la última vez y luego prueba los demás, primero los que tienen más probabilidades de funcionar.",
    "Only this server is tried. If it fails, so does sign-in: choose Auto to have SideInstaller try the others.":
        "Solo se prueba este servidor. Si falla, falla el inicio de sesión: elige Automático para que SideInstaller pruebe los demás.",
    "Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let SideInstaller try the others when one fails.":
        "Solo se ha probado el servidor elegido en Ajustes › Servidor Anisette. Elige Automático ahí para que SideInstaller pruebe los demás cuando uno falle.",
    "Apple refused the sign-in before checking your password (error -29004, “possible environment mismatch”). It isn't about your Apple ID or your password: Apple didn't accept the device details the anisette server sent. Try again later, pick another server in Settings › Anisette Server, or check for a SideInstaller update.":
        "Apple ha rechazado el inicio de sesión antes de comprobar tu contraseña (error -29004, “possible environment mismatch”). No es tu Apple ID ni tu contraseña: Apple no ha aceptado los datos del dispositivo enviados por el servidor Anisette. Inténtalo más tarde, elige otro servidor en Ajustes › Servidor Anisette o comprueba si hay una actualización de SideInstaller.",
    "Device IP": "IP del dispositivo",
    "Advanced": "Avanzado",
    "Refresh with profiles only": "Renovar solo con los perfiles",
    "A refresh installs only a new provisioning profile, which saves space and time. When the new profile can't replace the old one, the app is signed and installed again as usual.":
        "Una renovación instala solo un nuevo perfil de aprovisionamiento, lo que ahorra espacio y tiempo. Si el nuevo perfil no puede sustituir al anterior, la app se firma y se instala de nuevo como siempre.",
    "Refresh links run without asking": "Los enlaces de renovación se ejecutan sin preguntar",
    "A sideinstaller://refresh link then starts Refresh all as soon as it's opened, so a Shortcuts automation can run it with nobody there. Links that install or import something still ask first.":
        "Un enlace sideinstaller://refresh inicia entonces Renovar todas en cuanto se abre, para que una automatización de Atajos pueda usarlo sin nadie delante. Los enlaces que instalan o importan algo siguen preguntando antes.",
    "A link asked SideInstaller to refresh every app it can, as Refresh all does. The apps keep their data. To let these links run without asking, for an automation, turn on Settings › Advanced › Refresh links run without asking.":
        "Un enlace ha pedido a SideInstaller que renueve todas las apps que pueda, como hace Renovar todas. Las apps conservan sus datos. Para que estos enlaces se ejecuten sin preguntar, para una automatización, activa Ajustes › Avanzado › Los enlaces de renovación se ejecutan sin preguntar.",
    "Clear": "Borrar",
    "Activity Log (%d)": "Registro de actividad (%d)",
    "Verbose logging": "Registro detallado",
    "Adds the messages exchanged with iOS to the log, for tracking down a connection problem. Leave it off otherwise, as they quickly fill the log.":
        "Añade al registro los mensajes intercambiados con iOS, para localizar un problema de conexión. Déjalo desactivado el resto del tiempo, ya que llenan el registro rápidamente.",

    // Settings › Developer Mode: AMFI requests over the device link.
    "Developer Mode": "Modo desarrollador",
    "Show Developer Mode in Settings": "Mostrar el Modo desarrollador en Ajustes",
    "Turn on Developer Mode": "Activar el Modo desarrollador",
    "Asking this iPhone…": "Preguntando a este iPhone…",
    "Both need a link to this iPhone that already works: LocalDevVPN plus a pairing file, such as one imported on iOS 17.4 to 26. On iOS 27 the link itself needs Developer Mode, so they can't bring back a missing option there.":
        "Ambas opciones necesitan una conexión con este iPhone que ya funcione: LocalDevVPN y un archivo de emparejamiento, como uno importado en iOS 17.4 a 26. En iOS 27 la propia conexión necesita el Modo desarrollador, así que no pueden recuperar la opción si ha desaparecido.",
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

    "couldn't find the IPA in the %@ %@ release":
        "no se ha encontrado el IPA en la versión %@ de %@",
    "%@ has no %@ release right now": "%@ no tiene ninguna versión %@ ahora mismo",
    "bad asset URL": "URL del recurso incorrecta",
    "GitHub is rate-limiting this network — it isn't blocked, and the limit clears itself. Try again %@.":
        "GitHub está limitando las peticiones de esta red — no está bloqueado, y el límite se restablece solo. Inténtalo de nuevo %@.",
    "GitHub answered HTTP %d%@": "GitHub ha respondido HTTP %d%@",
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
    "Apple turned this sign-in down before checking the password (error -20970). Check that the Apple ID's email address has no typo. If it's right, the cause is most likely on Apple's side: a new password or more attempts won't help, and too many attempts can lock the account. Try again later.":
        "Apple rechazó este inicio de sesión antes de comprobar la contraseña (error -20970). Comprueba que el correo del Apple ID no tenga ninguna errata. Si es correcto, lo más probable es que la causa esté en Apple: cambiar la contraseña o hacer más intentos no servirá, y demasiados intentos pueden bloquear la cuenta. Vuelve a intentarlo más tarde.",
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
    "SideInstaller lost the connection to Apple while signing the app. Nothing is wrong with the app or your Apple ID: check the internet connection, then try again. On mobile data, Wi-Fi is more reliable.":
        "SideInstaller perdió la conexión con Apple al firmar la app. La app y tu Apple ID están bien: comprueba la conexión a internet y vuelve a intentarlo. Con datos móviles, el Wi-Fi es más fiable.",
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
    "Then come back here — this continues automatically.":
        "Después vuelve aquí: el proceso continúa solo.",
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
    "Tap “Get the .ipa” below and save the file, or download it on another device and bring it over.":
        "Toca “Obtener el .ipa” abajo y guarda el archivo, o descárgalo en otro dispositivo y pásalo a este.",
    "Back in SideInstaller, pick Custom .ipa under Install, tap “Import .ipa” and choose the file. SideInstaller recognizes %@ and sets it up just like its own download.":
        "De vuelta en SideInstaller, elige IPA personalizado en Instalar, toca “Importar .ipa” y selecciona el archivo. SideInstaller reconoce %@ y lo configura igual que si lo hubiera descargado él mismo.",
    "Get the .ipa": "Obtener el .ipa",
    "That code didn't match": "El código no coincide",
    "Tap “Pair with SideInstaller” again for a new code.":
        "Toca otra vez “Emparejar con SideInstaller” para obtener un código nuevo.",
    "In Settings, tap “Pair with SideInstaller” again.":
        "En Ajustes, toca otra vez “Emparejar con SideInstaller”.",
    "Type the new 6-digit code SideInstaller shows you. It isn’t your iPhone’s passcode, and the old code no longer works.":
        "Escribe el nuevo código de 6 cifras que muestra SideInstaller. No es el código de desbloqueo de tu iPhone, y el código anterior ya no sirve.",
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
    "Every app SideInstaller signs needs an App ID, which its extensions share. A free Apple ID can register 10 a week, and each one counts for 7 days.":
        "Cada app que firma SideInstaller necesita un App ID, que comparten sus extensiones. Un Apple ID gratuito puede registrar 10 por semana y cada uno cuenta durante 7 días.",
    "They can't be deleted sooner. Wait until some expire, then tap Install again.":
        "No se pueden eliminar antes. Espera a que caduquen algunos y toca Instalar otra vez.",
    "Or sign in with a different (or spare) Apple ID in Settings › Account, then tap Install again.":
        "O inicia sesión con otro Apple ID (o uno de repuesto) en Ajustes › Cuenta y toca Instalar otra vez.",
    "Three sideloaded apps already": "Ya hay tres apps sideloadeadas",
    "iOS allows three apps signed with a free Apple ID on an iPhone at a time, and it refused a fourth.":
        "iOS permite tres apps firmadas con un Apple ID gratuito en un iPhone a la vez, y ha rechazado una cuarta.",
    "Expired apps count too. Delete one you no longer need from the Home Screen.":
        "Las apps caducadas también cuentan. Elimina de la pantalla de inicio una que ya no necesites.",
    "Not on the Home Screen? Tools › Sideloaded apps lists them all. Delete it from the App Library, or in Settings › General › iPhone Storage.":
        "¿No está en la pantalla de inicio? Herramientas › Apps sideloadeadas las muestra todas. Elimínala desde la biblioteca de apps, o en Ajustes › General › Almacenamiento del iPhone.",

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
    "Get idevice_pair": "Descargar idevice_pair",
    "Make a remote pairing file": "Crear un archivo “Remote pairing”",
    "Come back here, tap “Replace” on the Pairing file card, and pick it.":
        "Vuelve aquí, toca “Sustituir” en la tarjeta “Archivo de emparejamiento” y elígelo.",
    "On a Mac, Windows PC or Linux box, open idevice_pair, plug this iPhone in, and tap Trust if it asks. Pick it, choose “Remote pairing”, click “Create”, and keep this iPhone unlocked until it's done.":
        "En un Mac, un PC con Windows o Linux, abre idevice_pair, conecta este iPhone y toca Confiar si te lo pide. Selecciónalo, elige “Remote pairing”, haz clic en “Create” y mantén este iPhone desbloqueado hasta que termine.",
    "Click “Save to file…” and send the file to this iPhone, by AirDrop, iCloud Drive or a cable. A pairing file exported from iLoader works too.":
        "Haz clic en “Save to file…” y envía el archivo a este iPhone, por AirDrop, iCloud Drive o cable. También sirve un archivo de emparejamiento exportado desde iLoader.",

    // MARK: - Revoke-and-retry (Apple error 7460)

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
    " (signed SideInstaller)": " (firmó SideInstaller)",
    "Revoking the certificate SideInstaller itself is signed with stops it from opening too, until it's installed again.":
        "Revocar el certificado con el que está firmado el propio SideInstaller hace que este tampoco se abra hasta que se vuelva a instalar.",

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
    "If you changed LocalDevVPN's addresses, copy its Device IP here — including the /32, if it shows one.":
        "Si cambiaste las direcciones de LocalDevVPN, copia aquí su Device IP, incluido el /32 si lo muestra.",

    // MARK: - About

    "About": "Información",
    "Version %@ (%@)": "Versión %@ (%@)",
    "SideInstaller installs SideStore and LiveContainer straight onto your iPhone, with no PC involved.":
        "SideInstaller instala SideStore y LiveContainer directamente en tu iPhone, sin necesidad de un PC.",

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

    "Developers": "Desarrolladores",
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

    "Where to get it": "Dónde conseguirlo",
    "Only the builds on the official install page and repository are mine. Anyone can fork the source, add a credential stealer and ship it under the same name and icon — so don't trust your Apple ID to a copy from anywhere else.":
        "Solo las compilaciones de la página de instalación y del repositorio oficiales son mías. Cualquiera puede bifurcar el código, añadirle un ladrón de credenciales y publicarlo con el mismo nombre e icono: no confíes tu Apple ID a una copia de otro sitio.",
    "Install page": "Página de instalación",
    "Terms": "Términos",

    // MARK: - Madeira

    "%@ needs iOS %@ or later. This iPhone runs iOS %@.":
        "%@ necesita iOS %@ o posterior. Este iPhone usa iOS %@.",
    "%@ needs iOS %@ or later. Their iPhone runs iOS %@.":
        "%@ necesita iOS %@ o posterior. Su iPhone usa iOS %@.",
    "Open Madeira from your Home Screen.": "Abre Madeira desde la pantalla de inicio.",
    "In its setup, under “Set up JIT”, pick “In-app with pairing file”: SideInstaller already put the file there, so tap “Continue”.":
        "En su configuración, en “Set up JIT”, elige “In-app with pairing file”: SideInstaller ya ha puesto el archivo ahí, así que toca “Continue”.",
    "In its setup, under “Set up JIT”, pick how this iPhone gets JIT.":
        "En su configuración, en “Set up JIT”, elige cómo obtiene JIT este iPhone.",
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
    "Open a GitHub issue": "Abrir una incidencia en GitHub",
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
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Install it again from the Install tab, with that IPA or a newer one. It keeps its data.":
        "Esta vez hay que volver a firmar %@, y SideInstaller no tiene el IPA desde el que se instaló. Instálala de nuevo desde la pestaña Instalar, con ese IPA o uno más reciente. Conserva sus datos.",
    "%@ is installed.":
        "%@ está instalado.",
    "Apple is asking you to finish signing in. Continue in SideInstaller to answer it.":
        "Apple te pide que termines de iniciar sesión. Continúa en SideInstaller para responder.",
    "LocalDevVPN is connected.":
        "LocalDevVPN está conectada.",
    "LocalDevVPN isn't connected. Continue in SideInstaller to connect it.":
        "LocalDevVPN no está conectada. Continúa en SideInstaller para conectarla.",
    "No route is playing.":
        "No se está reproduciendo ninguna ruta.",
    "Open SideInstaller and accept its terms first.":
        "Primero abre SideInstaller y acepta sus términos.",
    "Hand over SideInstaller's pairing file? Whoever holds it can install apps on this iPhone, read their data and debug them. Only continue if you trust where it's going.":
        "¿Entregar el archivo de emparejamiento de SideInstaller? Quien lo tenga puede instalar apps en este iPhone, leer sus datos y depurarlas. Continúa solo si confías en su destino.",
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

    "Sources":
        "Fuentes",
    "Add a source":
        "Añadir una fuente",
    "Add":
        "Añadir",
    "Apps":
        "Apps",
    "Updates":
        "Actualizaciones",
    "Update":
        "Actualizar",
    "Your sources":
        "Tus fuentes",
    "All sources":
        "Todas las fuentes",
    "Check for updates":
        "Buscar actualizaciones",
    "Copy link":
        "Copiar enlace",
    "Source options":
        "Opciones de la fuente",
    "Loading…":
        "Cargando…",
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
    "%d source":
        "%d fuente",
    "%d sources":
        "%d fuentes",
    "Update to %@":
        "Actualizar a %@",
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
    "Search by name or bundle ID": "Buscar por nombre o bundle id",
    "Attach and detach": "Adjuntar y soltar",
    "Attaching the debugger": "Adjuntando el depurador",
    "Auto: %@": "Automático: %@",
    "Connecting to this iPhone's debugger": "Conectando con el depurador de este iPhone",
    "Couldn't open %@ under the debugger: %@": "No se pudo abrir %@ con el depurador: %@",
    "Couldn't reach the debugger on this iPhone: %@":
        "No se pudo llegar al depurador de este iPhone: %@",
    "Enable JIT": "Activar JIT",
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
    "Waiting for mobile data…":
        "Esperando los datos móviles…",
    "This iPhone is on mobile data. Continue in SideInstaller to use Mobile Data Mode.":
        "Este iPhone está usando datos móviles. Continúa en SideInstaller para usar el Modo datos móviles.",
    "Mobile data":
        "Datos móviles",
    "Mobile Data Mode":
        "Modo datos móviles",

    // My apps: the apps SideInstaller installed.
    "My apps":
        "Mis apps",
    "No apps yet":
        "Aún no hay apps",
    "Apps SideInstaller installs show up here, with how long they have left.":
        "Las apps que instala SideInstaller aparecen aquí, con el tiempo que les queda.",
    "Its IPA is gone. Install it again to refresh it.":
        "Su IPA ya no está. Vuelve a instalarla para renovarla.",

    // MARK: - Connecting: this iPhone by itself, and the backup connection for when that fails
    "iOS refused the connection to %@ on this iPhone, before anything was sent. It does that for this iPhone's own addresses, like the tunnel's own end. Device IP, in Settings › Backup connection, has to be the tunnel's other end: 10.7.0.1, the default. If it already is, turn Loopback off and on again, then try again.":
        "iOS rechazó la conexión a %@ en este iPhone, antes de que se enviara nada. Lo hace con las direcciones del propio iPhone, como el extremo del túnel de su lado. La IP del dispositivo, en Ajustes › Conexión de respaldo, tiene que ser el otro extremo del túnel: 10.7.0.1, el valor por omisión. Si ya lo es, apaga y vuelve a encender Loopback, y vuelve a intentarlo.",
    "This iPhone hung up on the connection as soon as it opened. From iOS 26.4 on it does that to lockdown pairing files, like this one. Pair this iPhone with itself instead: tap “Regenerate” under Tools › Pairing, or tap Install, which pairs it first.":
        "Este iPhone ha cortado la conexión nada más abrirse. Desde iOS 26.4 lo hace con los archivos de emparejamiento lockdown, como este. En su lugar, empareja este iPhone consigo mismo: toca “Regenerar” en Herramientas › Emparejamiento, o toca Instalar, que primero lo empareja.",
    "This iPhone hung up on the connection as soon as it opened. Since iOS 26.4 it does that to lockdown pairing files, like this one, so a new one of the same kind won't help. A remote pairing file still works: on a computer, open idevice_pair, choose “Remote pairing”, click “Create”, then “Save to file…”, and import the file under “Pairing file”.":
        "Este iPhone ha cortado la conexión nada más abrirse. Desde iOS 26.4 lo hace con los archivos de emparejamiento lockdown, como este, así que crear otro del mismo tipo no servirá. Un archivo de emparejamiento “Remote pairing” sigue funcionando: en un ordenador, abre idevice_pair, elige “Remote pairing”, haz clic en “Create” y luego en “Save to file…”, e importa el archivo en “Archivo de emparejamiento”.",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, or turn on Airplane Mode with %@ connected, then try again.":
        "Este iPhone está usando datos móviles, y en ese caso iOS mantiene cerrado su puerto de emparejamiento, así que %@:%d rechazó la conexión. Conéctate a una red Wi-Fi, o activa el Modo Avión con %@ conectada, y vuelve a intentarlo.",
    "LocalDevVPN isn't installed, and it's gone from the App Store. Use Loopback in WireGuard instead: SideInstaller's Settings show how, under Backup connection.":
        "LocalDevVPN no está instalada, y ya no está en la App Store. Usa en su lugar Loopback en WireGuard: los Ajustes de SideInstaller muestran cómo, en Conexión de respaldo.",
    "This iPhone hung up on the connection: from iOS 26.4 on, it does that to lockdown pairing files like this one. See the steps above.":
        "Este iPhone ha cortado la conexión: desde iOS 26.4 lo hace con los archivos de emparejamiento lockdown como este. Consulta los pasos de arriba.",
    "Device IP is %@, one of this iPhone's own addresses, and iOS won't let an app connect to those. In Settings › Backup connection, set Device IP back to 10.7.0.1, the default: the tunnel's other end, not its own.":
        "La IP del dispositivo es %@, una de las direcciones de este iPhone, e iOS no deja que una app se conecte a ellas. En Ajustes › Conexión de respaldo, vuelve a poner la IP del dispositivo en 10.7.0.1, el valor por omisión: el otro extremo del túnel, no el de este iPhone.",
    "Join Wi-Fi": "Conéctate al Wi-Fi",
    "SideInstaller connects to this iPhone over Wi-Fi. In the Settings app, open Wi-Fi and join a network.":
        "SideInstaller se conecta a este iPhone por Wi-Fi. En la app Ajustes, abre Wi-Fi y conéctate a una red.",
    "No Wi-Fi around? In the Settings app, open Personal Hotspot and turn on “Allow Others to Join”. Nobody has to join it.":
        "¿No hay Wi-Fi? En la app Ajustes, abre Punto de acceso personal y activa “Permitir a otros conectarse”. No hace falta que nadie se conecte.",
    "Couldn't connect to this iPhone": "No se pudo conectar a este iPhone",
    "Add Loopback to it from SideInstaller: Settings › Backup connection.":
        "Añádele Loopback desde SideInstaller: Ajustes › Conexión de respaldo.",
    "The address in Settings › Backup connection › Device IP is one this iPhone already holds, so there's nothing at the other end to connect to.":
        "La dirección en Ajustes › Conexión de respaldo › IP del dispositivo es una que este iPhone ya tiene, así que no hay nada al otro extremo a lo que conectarse.",
    "If you reach GitHub through a VPN or proxy app, turn it on, then tap Install again.":
        "Si llegas a GitHub con una app de VPN o proxy, actívala y vuelve a tocar Instalar.",
    "Then tap Install.": "Después toca Instalar.",
    "From iOS 26.4 on it has to be a remote pairing file: this iPhone hangs up on apps that use a lockdown one, like jitterbugpair's.":
        "Desde iOS 26.4 tiene que ser un archivo “Remote pairing”: este iPhone corta la conexión con las apps que usan uno lockdown, como el de jitterbugpair.",
    "The pairing file you imported is a lockdown one. Since iOS 26.4, this iPhone hangs up on apps that use those, so it can't connect, and a new one of the same kind won't either.":
        "El archivo de emparejamiento que has importado es de tipo lockdown. Desde iOS 26.4, este iPhone corta la conexión con las apps que usan esos archivos, así que no puede conectarse, y con uno nuevo del mismo tipo tampoco.",
    "WireGuard is on, but nothing comes back through it. Turn on the tunnel named Loopback in it, then try again.":
        "WireGuard está activado, pero no vuelve nada a través de él. Activa en él el túnel llamado Loopback y vuelve a intentarlo.",
    "Turn on Loopback": "Activa Loopback",
    "Set up Loopback": "Configurar Loopback",
    "Loopback is off": "Loopback está desactivado",
    "Wi-Fi off": "Wi-Fi desactivado",
    "iOS only lets SideInstaller connect to this iPhone through a loopback VPN. You set it up once.":
        "iOS solo deja que SideInstaller se conecte a este iPhone a través de una VPN de bucle local. Se configura una sola vez.",
    "Loopback isn't on. Turn it on in WireGuard, then try again. If you haven't set it up yet, SideInstaller's Settings show how, under Backup connection.":
        "Loopback no está activado. Actívalo en WireGuard y vuelve a intentarlo. Si aún no lo has configurado, los Ajustes de SideInstaller explican cómo, en Conexión de respaldo.",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, then try again.":
        "SideInstaller se conecta a este iPhone por Wi-Fi. Conéctate a una red y vuelve a intentarlo.",
    "SideInstaller connects to this iPhone over Wi-Fi, with Loopback on. With a lockdown pairing file made on a computer, it needs no VPN.":
        "SideInstaller se conecta a este iPhone por Wi-Fi, con Loopback activado. Con un archivo de emparejamiento lockdown creado en un ordenador, no necesita ninguna VPN.",
    "Ready": "Listo",
    "Backup connection on": "Conexión de respaldo activada",
    "No Wi-Fi or hotspot": "Sin Wi-Fi ni punto de acceso",
    "Couldn't connect": "No se pudo conectar",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, or turn on Personal Hotspot, then try again.":
        "SideInstaller se conecta a este iPhone por Wi-Fi. Conéctate a una red, o activa el Punto de acceso personal, y vuelve a intentarlo.",
    "Try the other network first: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot.":
        "Prueba primero con la otra red: el Punto de acceso personal si estás en Wi-Fi, o el Wi-Fi si usas el Punto de acceso personal.",
    "SideInstaller couldn't connect to this iPhone. Try the other network: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot. If that doesn't work either, set up the backup connection: it's in SideInstaller's Settings, under Backup connection.":
        "SideInstaller no pudo conectarse a este iPhone. Prueba con la otra red: el Punto de acceso personal si estás en Wi-Fi, o el Wi-Fi si usas el Punto de acceso personal. Si tampoco funciona, configura la conexión de respaldo: está en los Ajustes de SideInstaller, en Conexión de respaldo.",
    "SideInstaller connects to this iPhone over Wi-Fi. No Wi-Fi around? Turn on Personal Hotspot instead: nobody has to join it.":
        "SideInstaller se conecta a este iPhone por Wi-Fi. ¿No hay Wi-Fi? Activa el Punto de acceso personal: no hace falta que nadie se conecte.",
    "Use the backup connection": "Usar la conexión de respaldo",
    "Still not connecting? Use the backup connection:":
        "¿Sigue sin conectarse? Usa la conexión de respaldo:",
    "You only need this when SideInstaller can't connect to this iPhone by itself.":
        "Solo la necesitas cuando SideInstaller no puede conectarse por sí solo a este iPhone.",
    "Loopback is a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "Loopback es una VPN que activas en la app gratuita WireGuard. Se queda en este iPhone y solo lleva la conexión de SideInstaller, no tu tráfico de internet.",
    "It goes through Loopback, a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "Pasa por Loopback, una VPN que activas en la app gratuita WireGuard. Se queda en este iPhone y solo lleva la conexión de SideInstaller, no tu tráfico de internet.",
    "Loopback works only on Wi-Fi, and only while SideInstaller is open.":
        "Loopback solo funciona con Wi-Fi, y solo mientras SideInstaller está abierto.",
    "iOS runs one VPN at a time, so turning on Loopback turns off any other.":
        "iOS ejecuta solo una VPN a la vez, así que activar Loopback desactiva cualquier otra.",
    "Backup connection": "Conexión de respaldo",
    "This iPhone is on mobile data, and iOS doesn't accept new connections over %@ then.":
        "Este iPhone está usando datos móviles, y en ese caso iOS no acepta conexiones nuevas a través de %@.",
    "Wi-Fi or Personal Hotspot is simpler: with either on, SideInstaller connects by itself. Turn one on and try again.":
        "El Wi-Fi o el Punto de acceso personal es más sencillo: con cualquiera de los dos, SideInstaller se conecta por sí solo. Activa uno y vuelve a intentarlo.",
    "Use Wi-Fi or Hotspot Instead": "Usar Wi-Fi o punto de acceso",
    "Tap Airplane Mode to turn it on. Leave Wi-Fi off and %@ connected.":
        "Toca Modo Avión para activarlo. Deja el Wi-Fi apagado y %@ conectada.",
    "Airplane Mode is on, but %@ isn't connected. Connect it again.":
        "El Modo Avión está activado, pero %@ no está conectada. Vuelve a conectarla.",
    "Connection": "Conexión",
    "Backup app": "App de respaldo",
    "This iPhone": "Este iPhone",
    "SideInstaller connects to this iPhone by itself, over Wi-Fi or Personal Hotspot. The backup connection is only for when that doesn't work.":
        "SideInstaller se conecta por sí solo a este iPhone, por Wi-Fi o con el Punto de acceso personal. La conexión de respaldo es solo para cuando eso no funciona.",
    "For where Apple is only reached through another VPN: iOS runs one VPN at a time. An install over the backup connection then waits while you switch to your VPN for the Apple sign-in, the download and the signing, and again while you switch back to Loopback to install.":
        "Para donde solo se llega a Apple a través de otra VPN: iOS ejecuta una VPN a la vez. Una instalación por la conexión de respaldo espera entonces mientras cambias a tu VPN para el inicio de sesión en Apple, la descarga y la firma, y otra vez mientras vuelves a Loopback para instalar.",
    "Where the backup connection finds this iPhone. Leave it at 10.7.0.1 unless you changed LocalDevVPN's addresses.":
        "Donde la conexión de respaldo encuentra este iPhone. Déjala en 10.7.0.1, salvo que hayas cambiado las direcciones de LocalDevVPN.",
    "Started only when SideInstaller can't connect to this iPhone by itself.":
        "Se inicia solo cuando SideInstaller no puede conectarse por sí solo a este iPhone.",
    "Needs Wi-Fi on their iPhone": "Necesita Wi-Fi en su iPhone",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback: SideInstaller connects through it.":
        "Descarga WireGuard desde la App Store y añade Loopback desde sideinstaller.net/loopback: SideInstaller se conecta a través de él.",
    "Keep their iPhone on Wi-Fi: SideInstaller works over it.":
        "Deja su iPhone conectado al Wi-Fi: SideInstaller funciona así.",

    // MARK: - Loopback: WireGuard, in place of LocalDevVPN
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, then try again: WireGuard stops in Airplane Mode, so it can't loop the connection back on mobile data.":
        "Este iPhone está usando datos móviles, y en ese caso iOS mantiene cerrado su puerto de emparejamiento, así que %@:%d rechazó la conexión. Conéctate a una red Wi-Fi y vuelve a intentarlo: WireGuard se detiene en Modo Avión, así que con datos móviles no puede devolver la conexión.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. Check that Loopback is the VPN that's on and that Developer Mode is on (Settings › Privacy & Security › Developer Mode), then try again. If it still fails, restart the iPhone.":
        "Algo en %@:%d aceptó la conexión pero no respondió como el puerto de emparejamiento de este iPhone, y ningún otro puerto respondió como tal. Comprueba que la VPN activa sea Loopback y que el Modo de desarrollador esté activado (Ajustes › Privacidad y seguridad › Modo de desarrollador) y vuelve a intentarlo. Si sigue fallando, reinicia el iPhone.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. The iPhone's pairing service isn't answering. Close any other pairing or sideloading app, tap “Regenerate” under Tools › Pairing to pair this iPhone again, then try again. If it still fails, restart the iPhone and check that Loopback is the VPN that's on.":
        "Algo en %@:%d aceptó la conexión pero no respondió como el puerto de emparejamiento de este iPhone, y ningún otro puerto respondió como tal. El servicio de emparejamiento del iPhone no responde. Cierra cualquier otra app de emparejamiento o de sideloading, toca “Regenerar” en Herramientas › Emparejamiento para volver a emparejar este iPhone y vuelve a intentarlo. Si sigue fallando, reinicia el iPhone y comprueba que la VPN activa sea Loopback.",
    "Get WireGuard from the App Store.": "Descarga WireGuard desde la App Store.",
    "Turn on Loopback in it. Then come back here — this continues automatically.":
        "Activa Loopback en la app. Después vuelve aquí: el proceso continúa solo.",
    "Close the other app": "Cierra la otra app",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't.":
        "WireGuard está activado, pero otra app le responde (SideStore o siboot), así que SideInstaller no puede hacerlo.",
    "Swipe that app away in the App Switcher.":
        "Cierra esa app deslizándola hacia arriba en el selector de apps.",
    "Set it back to 10.7.0.1, the default: the tunnel's other end, which Loopback hands back to this iPhone. The tunnel's own end is the address the VPN app shows as this iPhone's.":
        "Vuelve a ponerla en 10.7.0.1, el valor por omisión: el otro extremo del túnel, que Loopback devuelve a este iPhone. El extremo del propio túnel es la dirección que la app de VPN muestra como la de este iPhone.",
    "If you reach GitHub through a VPN or proxy app, turn off Loopback and turn that one on: iOS runs only one VPN at a time.":
        "Si llegas a GitHub con una app de VPN o proxy, desactiva Loopback y activa esa: iOS ejecuta solo una VPN a la vez.",
    "Turn Loopback back on, then tap Install.": "Vuelve a activar Loopback y toca Instalar.",
    "Madeira renews its own signing from now on, when it's open and Loopback is connected. SideInstaller gave it a sign-in for that: a token for Apple's developer service, not your password. Madeira can forget it under Settings › Signing.":
        "A partir de ahora Madeira renueva su propia firma, cuando está abierto y Loopback está conectado. SideInstaller le ha dado un inicio de sesión para eso: un token para el servicio de desarrolladores de Apple, no tu contraseña. Madeira puede olvidarlo en Settings › Signing.",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't. Close that app: swipe it away in the App Switcher. Then try again.":
        "WireGuard está activado, pero otra app le responde (SideStore o siboot), así que SideInstaller no puede hacerlo. Cierra esa app: deslízala hacia arriba en el selector de apps. Después vuelve a intentarlo.",
    "Tap Share Loopback.conf, pick WireGuard, and allow the VPN configuration.":
        "Toca Compartir Loopback.conf, elige WireGuard y permite la configuración de VPN.",
    "Turn on Loopback in WireGuard, then come back here.":
        "Activa Loopback en WireGuard y después vuelve aquí.",
    "Share Loopback.conf": "Compartir Loopback.conf",
    "Still have LocalDevVPN? Connecting it works too.":
        "¿Todavía tienes LocalDevVPN? Conectarla también funciona.",
    "iOS hands SideInstaller its own crashes the next time it opens. Crash logs from SideStore, LiveContainer and Madeira are read from this iPhone.":
        "iOS entrega a SideInstaller sus propios fallos la próxima vez que se abre. Los registros de fallos de SideStore, LiveContainer y Madeira se leen de este iPhone.",
    "LocalDevVPN didn't open, so it isn't installed. It's gone from the App Store: use Loopback in WireGuard instead.":
        "LocalDevVPN no se abrió, así que no está instalada. Ya no está en la App Store: usa en su lugar Loopback en WireGuard.",
    "Off": "Desactivado",
    "On": "Activado",
    "On · %@": "Activado · %@",
    "Needs Loopback on their iPhone": "Necesita Loopback en su iPhone",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback. In SideStore's settings, turn on EMProxy (WireGuard) Server: SideStore works through it.":
        "Descarga WireGuard desde la App Store y añade Loopback desde sideinstaller.net/loopback. En los ajustes de SideStore, activa EMProxy (WireGuard) Server: SideStore funciona a través de él.",

    // MARK: - Customize: tweaks and entitlements
    "Customize %@":
        "Personalizar %@",
    "Change its name, icon or identifier, inject tweaks or add entitlements before it's signed.":
        "Cambia su nombre, icono o identificador, inyecta tweaks o añade entitlements antes de firmarla.",
    "Installs and refreshes are signed with your changes. Open it and tap Reset to go back to the build as published.":
        "Las instalaciones y actualizaciones se firman con tus cambios. Ábrela y toca Restablecer para volver a la versión publicada.",
    "%@ has no room left for another library to load.":
        "%@ no tiene más espacio para cargar otra biblioteca.",
    "%@ has no tweak library in it.": "%@ no contiene ninguna biblioteca de tweak.",
    "%@ isn't a .deb, .dylib or .framework.": "%@ no es un .deb, .dylib ni .framework.",
    "%@ isn't a list of entitlements.": "%@ no es una lista de entitlements.",
    "%@ isn't built for this iPhone (arm64).": "%@ no está compilado para este iPhone (arm64).",
    "%d items": "%d elementos",
    "1 item": "1 elemento",
    "%d keys": "%d claves",
    "1 key": "1 clave",
    "A .deb, .dylib or .framework. Its libraries are copied into the app, which loads them when it opens. Tweaks that hook with Substrate get ElleKit added, which can hook only a few functions on an iPhone that isn't jailbroken.":
        "Un .deb, .dylib o .framework. Sus bibliotecas se copian en la app, que las carga al abrirse. A los tweaks que enganchan con Substrate se les añade ElleKit, que en un iPhone sin jailbreak solo puede enganchar unas pocas funciones.",
    "Add a tweak": "Añadir un tweak",
    "Brings %d more libraries": "Trae %d bibliotecas más",
    "Brings 1 more library": "Trae una biblioteca más",
    "Changed": "Modificada",
    "Choose an entitlements file": "Elegir un archivo de entitlements",
    "Choose another file": "Elegir otro archivo",
    "Couldn't unpack %@: %@": "No se pudo descomprimir %@: %@",
    "From a file": "De un archivo",
    "Hooks with Substrate, so ElleKit is added": "Engancha con Substrate, así que se añade ElleKit",
    "In this file": "En este archivo",
    "Inject into extensions too": "Inyectar también en las extensiones",
    "Its entitlements are signed in on top of the ones your provisioning profile gives, replacing any with the same name. The App ID and team always come from the profile. One the profile doesn't allow stops the app installing, and a free Apple ID allows few.":
        "Sus entitlements se firman encima de los de tu perfil de aprovisionamiento y sustituyen los que tengan el mismo nombre. El App ID y el equipo siempre vienen del perfil. Uno que el perfil no permita impide instalar la app, y un ID de Apple gratuito permite pocos.",
    "Loads %@": "Carga %@",
    "Needs %@, which no tweak here adds, so the app may not open.":
        "Necesita %@, que ningún tweak de aquí añade, así que puede que la app no se abra.",
    "Reading…": "Leyendo…",
    "SideInstaller's copy of ElleKit is missing, so a tweak that needs Substrate can't be added.":
        "Falta la copia de ElleKit de SideInstaller, así que no se puede añadir un tweak que necesite Substrate.",
    "Signed with the Apple ID as you customized it, without a pairing file.":
        "Firmada con el ID de Apple tal como la personalizaste, sin archivo de emparejamiento.",
    "Tweaks": "Tweaks",
    "Widgets, share sheets and the app's other extensions load the tweaks as well.":
        "Los widgets, los menús de compartir y las demás extensiones de la app también cargan los tweaks.",

    // MARK: - Customize (custom .ipa)

    "%d of %d": "%d de %d",
    "%d system libraries aren't shown.": "No se muestran %d bibliotecas del sistema.",
    "A new identifier installs a separate copy of the app, with its own data, and takes one of your Apple ID's App IDs.":
        "Un identificador nuevo instala una copia aparte de la app, con sus propios datos, y usa uno de los App IDs de tu Apple ID.",
    "A new name is written over the app's translated names as well, which the Home Screen shows first.":
        "El nombre nuevo también sustituye a los nombres traducidos de la app, que la pantalla de inicio muestra primero.",
    "Alternate icons": "Iconos alternativos",
    "App features": "Funciones de la app",
    "Appearance": "Apariencia",
    "Change icon": "Cambiar icono",
    "Choose from Files": "Elegir en Archivos",
    "Choose from Photos": "Elegir en Fotos",
    "Couldn't change %@ before signing: %@": "No se pudo modificar %@ antes de la firma: %@",
    "Couldn't save the changes": "No se pudieron guardar los cambios",
    "Couldn't unpack %@ to change it: %@": "No se pudo descomprimir %@ para modificarlo: %@",
    "Customization": "Personalización",
    "Customize": "Personalizar",
    "Dark": "Oscuro",
    "Default": "Predeterminado",
    "Default (%@)": "Predeterminado (%@)",
    "Document browser": "Explorador de documentos",
    "Existing dylibs": "Dylibs existentes",
    "Experiments": "Experimentos",
    "Frameworks": "Frameworks",
    "Frameworks & PlugIns": "Frameworks y PlugIns",
    "Game Mode": "Modo Juego",
    "General": "General",
    "Hidden": "Ocultas",
    "Identifier": "Identificador",
    "Install as it is": "Instalar tal cual",
    "Lasts 7 days": "Dura 7 días",
    "Lasts a year": "Dura un año",
    "Light": "Claro",
    "Links meant for the app stop opening it.": "Los enlaces dirigidos a la app dejan de abrirla.",
    "Liquid Glass": "Liquid Glass",
    "Minimum iOS": "iOS mínimo",
    "Modify": "Modificar",
    "No Apple ID": "Sin Apple ID",
    "Off keeps the look from before iOS 26. On makes the app report the iOS 26 SDK, so iOS draws it with Liquid Glass; not every app copes.":
        "Desactivado mantiene el aspecto de antes de iOS 26. Activado hace que la app declare el SDK de iOS 26, así iOS la dibuja con Liquid Glass; no todas las apps lo soportan.",
    "PlugIns": "PlugIns",
    "ProMotion (120 Hz)": "ProMotion (120 Hz)",
    "Properties": "Propiedades",
    "Removal": "Eliminación",
    "Remove URL schemes": "Eliminar esquemas de URL",
    "Rename translations too": "Renombrar también las traducciones",
    "Reset": "Restablecer",
    "Show its files in Files": "Mostrar sus archivos en Archivos",
    "SideInstaller can't read this IPA's app, so there's nothing to change. It can still try to install it as it is.":
        "SideInstaller no puede leer la app de este IPA, así que no hay nada que cambiar. Aun así puede intentar instalarlo tal cual.",
    "Signing": "Firma",
    "Signing adds your team ID to the end, as with every app SideInstaller installs.":
        "La firma añade tu ID del equipo al final, como en todas las apps que instala SideInstaller.",
    "Signing adds your team ID, so it installs as %@.":
        "La firma añade tu ID del equipo, así que se instala como %@.",
    "The app has no Info.plist to change.": "La app no tiene un Info.plist que cambiar.",
    "The app loads nothing of its own.": "La app no carga nada propio.",
    "This app has no frameworks or extensions.": "Esta app no tiene frameworks ni extensiones.",
    "Turn one off and the app stops loading it: that's how to take out a tweak injected into it. Turning off one the app needs keeps it from opening.":
        "Desactiva una y la app deja de cargarla: así se quita un tweak inyectado. Si desactivas una que la app necesita, no se abrirá.",
    "Turn one off to leave it out of the app. Widgets, share sheets and other extensions can go without harm; an app won't open without a framework it needs.":
        "Desactiva uno para dejarlo fuera de la app. Los widgets, los menús de compartir y otras extensiones se pueden quitar sin problema; una app no se abre sin un framework que necesita.",
    "Unknown": "Desconocida",
    "Use the app's own icon": "Usar el icono de la app",
    "Use the app's own: %@": "Usar el original: %@",
    "iPad full screen": "Pantalla completa en iPad",

    // MARK: - Signing with an imported certificate

    "Development": "Desarrollo",
    "Ad Hoc": "Ad hoc",
    "Enterprise": "Empresa",
    "This provisioning profile wasn't made for this certificate. Use the profile that lists it.":
        "Este perfil de aprovisionamiento no se creó para este certificado. Usa el perfil que lo incluye.",
    "This is an App Store profile: iOS takes apps signed with it only from the App Store or TestFlight. Use a development, ad hoc or enterprise profile.":
        "Es un perfil de App Store: iOS solo acepta las apps firmadas con él desde App Store o TestFlight. Usa un perfil de desarrollo, ad hoc o de empresa.",
    "This provisioning profile isn't for iOS.": "Este perfil de aprovisionamiento no es para iOS.",
    "This provisioning profile has expired.": "Este perfil de aprovisionamiento ha caducado.",
    "This certificate has expired.": "Este certificado ha caducado.",
    "SideInstaller can't tell who issued this certificate, so iOS wouldn't trust apps signed with it. Export the .p12 again with its issuer included.":
        "SideInstaller no sabe quién emitió este certificado, así que iOS no confiaría en las apps firmadas con él. Vuelve a exportar el .p12 incluyendo su emisor.",
    "That password doesn't open the .p12 file.": "Esa contraseña no abre el archivo .p12.",
    "Couldn't read the files: %@": "No se han podido leer los archivos: %@",
    "Couldn't save the certificate: %@": "No se ha podido guardar el certificado: %@",
    "The certificate “%@” can't be read anymore. Import it again under Settings › Signing.":
        "El certificado “%@” ya no se puede leer. Vuelve a importarlo en Ajustes › Firma.",
    "Import Certificate": "Importar certificado",
    "Remove this certificate?": "¿Eliminar este certificado?",
    "“%@” and its provisioning profile will be deleted from this iPhone. Apps already signed with it keep working until it runs out.":
        "“%@” y su perfil de aprovisionamiento se borrarán de este iPhone. Las apps ya firmadas con él seguirán funcionando hasta que caduque.",
    "Apple ID": "Apple ID",
    "This iPhone isn't in its provisioning profile.": "Este iPhone no está en su perfil de aprovisionamiento.",
    "Until %@": "Hasta el %@",
    "Certificate": "Certificado",
    "Provisioning profile": "Perfil de aprovisionamiento",
    "Choose Files": "Elegir archivos",
    "The .p12's password, if it has one. It's kept in this iPhone's keychain.":
        "La contraseña del .p12, si tiene. Se guarda en el llavero de este iPhone.",
    "Use your certificate": "Usar tu certificado",
    "The saved password no longer opens your certificate. Import it again under Settings › Signing.":
        "La contraseña guardada ya no abre tu certificado. Vuelve a importarlo en Ajustes › Firma.",
    "Your provisioning profile “%@” doesn't list this iPhone (%@). Add the iPhone to it in your developer account, then download the profile again and import it under Settings › Signing.":
        "Tu perfil de aprovisionamiento “%@” no incluye este iPhone (%@). Añade el iPhone al perfil en tu cuenta de desarrollador, vuelve a descargar el perfil e impórtalo en Ajustes › Firma.",
    "“%@” has run out. Import a new certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "“%@” ha caducado. Importa un certificado y un perfil nuevos en Ajustes › Firma, o elige ahí tu Apple ID.",
    "SideStore can't be signed with your certificate: its profile has no SideStore app group, and SideStore won't start without one. Pick your Apple ID under Settings › Signing, then install SideStore again.":
        "SideStore no se puede firmar con tu certificado: su perfil no tiene un grupo de apps de SideStore, y SideStore no arranca sin él. Elige tu Apple ID en Ajustes › Firma y vuelve a instalar SideStore.",
    "Couldn't import the certificate from that link: %@": "No se ha podido importar el certificado de ese enlace: %@",
    "Its signing lasts until %@, when your certificate or profile runs out.":
        "Su firma dura hasta el %@, cuando caduca tu certificado o tu perfil.",
    "Tap “%@” under “Enterprise App”, then tap Trust.": "Toca “%@” en “App empresarial” y luego toca Confiar.",
    "Next: set up %@": "Siguiente paso: configurar %@",
    "Signs with your certificate “%@”": "Firma con tu certificado “%@”",
    "A link sent SideInstaller a certificate and its provisioning profile. Only import them if you asked for them: Install and refreshes will sign with them in place of your Apple ID. You can switch back under Settings › Signing.":
        "Un enlace ha enviado a SideInstaller un certificado y su perfil de aprovisionamiento. Impórtalos solo si los has pedido tú: la instalación y las renovaciones firmarán con ellos en lugar de con tu Apple ID. Puedes volver atrás en Ajustes › Firma.",
    "Refreshed.": "Renovada.",
    "Signed with your certificate, it installs as %@.": "Firmada con tu certificado, se instala como %@.",
    "A new identifier installs a separate copy of the app, with its own data.":
        "Un identificador nuevo instala una copia aparte de la app, con sus propios datos.",
    "That link was meant to carry a certificate and its provisioning profile, but what it holds can't be read.":
        "Ese enlace debía traer un certificado y su perfil de aprovisionamiento, pero su contenido no se puede leer.",
    "Couldn't get your certificate from sideinstaller.net: %@":
        "No se ha podido obtener tu certificado de sideinstaller.net: %@",
    "Couldn't reach sideinstaller.net: %@": "No se ha podido conectar con sideinstaller.net: %@",
    "Downloading your certificate from sideinstaller.net…": "Descargando tu certificado de sideinstaller.net…",
    "Getting your certificate": "Obteniendo tu certificado",
    "Pick the .p12 and the .mobileprovision, together or one at a time, or the .zip they came in.":
        "Elige el .p12 y el .mobileprovision, a la vez o uno detrás de otro, o el .zip en el que llegaron.",
    "That .zip doesn't hold a .p12 and a .mobileprovision.": "Ese .zip no contiene un .p12 y un .mobileprovision.",
    "That link was meant to bring your certificate from sideinstaller.net, but its order number can't be read.":
        "Ese enlace debía traer tu certificado de sideinstaller.net, pero su número de pedido no se puede leer.",
    "There's no order at that link. Open it again from the email Stripe sent you.":
        "No hay ningún pedido en ese enlace. Vuelve a abrirlo desde el correo que te envió Stripe.",
    "This order couldn't be finished. You'll get the certificate or a full refund: ask on the Discord with the email you paid with.":
        "Este pedido no se ha podido completar. Recibirás el certificado o un reembolso completo: pregunta en el Discord con el correo con el que pagaste.",
    "This order has no certificate to download yet.": "Este pedido aún no tiene un certificado que descargar.",
    "This order hasn't been paid for, so it has no certificate.":
        "Este pedido no se ha pagado, así que no tiene certificado.",
    "This order was refunded, so it has no certificate.":
        "Este pedido se ha reembolsado, así que no tiene certificado.",
    "This order's payment is disputed, so its certificate can't be downloaded.":
        "El pago de este pedido está en disputa, así que su certificado no se puede descargar.",
    "Use your sideinstaller.net certificate?": "¿Usar tu certificado de sideinstaller.net?",
    "Your certificate from sideinstaller.net is ready. Once it's imported, Install and refreshes sign with it in place of your Apple ID. You can switch back under Settings › Signing.":
        "Tu certificado de sideinstaller.net está listo. Una vez importado, la instalación y las renovaciones firman con él en lugar de con tu Apple ID. Puedes volver atrás en Ajustes › Firma.",
    "Your certificate is still being made. Open the link again in a minute.":
        "Tu certificado todavía se está creando. Vuelve a abrir el enlace dentro de un minuto.",
    "sideinstaller.net couldn't hand over the certificate just now. Try again in a few minutes.":
        "sideinstaller.net no ha podido entregar el certificado ahora mismo. Inténtalo de nuevo en unos minutos.",

    // MARK: - Re-signing SideInstaller itself
    "Copy SideInstaller": "Copiar SideInstaller",
    "Couldn't remove the old copy: %@. Delete it from the Home Screen instead.":
        "No se ha podido eliminar la copia antigua: %@. Bórrala desde la pantalla de inicio.",
    "Couldn't take in the certificate the old SideInstaller handed over: %@. Import it under Settings › Signing.":
        "No se ha podido recibir el certificado que pasó el SideInstaller antiguo: %@. Impórtalo en Ajustes › Firma.",
    "First trust it: open Settings › General › VPN & Device Management, tap “%@” under “Enterprise App”, then tap Trust.":
        "Primero confía en él: abre Ajustes › General › VPN y gestión de dispositivos, toca “%@” en “App empresarial” y luego toca Confiar.",
    "Hand over your certificate": "Pasar tu certificado",
    "Install the new SideInstaller": "Instalar el nuevo SideInstaller",
    "It already has your certificate and pairing file, and offers to remove this copy, which stops opening in a few days.":
        "Ya tiene tu certificado y tu archivo de emparejamiento, y te ofrece eliminar esta copia, que dejará de abrirse en unos días.",
    "It's signed with a free Apple ID's 7-day certificate. Re-sign it with “%@” and it lasts until %@. It installs as a new copy, with your certificate and pairing file.":
        "Está firmado con el certificado de 7 días de un Apple ID gratuito. Fírmalo de nuevo con “%@” y durará hasta el %@. Se instala como una copia nueva, con tu certificado y tu archivo de emparejamiento.",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy, on a free Apple ID's 7 days, can go: removing it deletes its data too.":
        "Está firmado con “%@” hasta el %@, y tiene tu certificado y tu archivo de emparejamiento. La copia antigua, con los 7 días de un Apple ID gratuito, puede irse: eliminarla borra también sus datos.",
    "Keep it for now": "Conservarla por ahora",
    "Next: switch to the new SideInstaller": "Siguiente paso: pasa al nuevo SideInstaller",
    "Open the new SideInstaller. Both copies are on your Home Screen now: the new one is on its last page, or in the App Library.":
        "Abre el nuevo SideInstaller. Ahora las dos copias están en la pantalla de inicio: la nueva está en la última página, o en la biblioteca de apps.",
    "Re-sign SideInstaller": "Volver a firmar SideInstaller",
    "Re-sign again": "Volver a firmar",
    "Re-signing SideInstaller": "Volviendo a firmar SideInstaller",
    "Remove the old copy": "Eliminar la copia antigua",
    "SideInstaller needs a pairing file to remove the old copy. Import one, or delete the old copy from the Home Screen.":
        "SideInstaller necesita un archivo de emparejamiento para eliminar la copia antigua. Importa uno, o borra la copia antigua desde la pantalla de inicio.",
    "SideInstaller stops opening in %d days": "SideInstaller dejará de abrirse en %d días",
    "SideInstaller stops opening tomorrow": "SideInstaller dejará de abrirse mañana",
    "Switch to the new SideInstaller": "Pasar al nuevo SideInstaller",
    "The SideInstaller signed with “%@” is installed beside this one. Open it: it's on your Home Screen's last page, or in the App Library, and offers to remove this copy.":
        "El SideInstaller firmado con “%@” está instalado junto a este. Ábrelo: está en la última página de la pantalla de inicio, o en la biblioteca de apps, y te ofrece eliminar esta copia.",
    "This is your new SideInstaller": "Este es tu nuevo SideInstaller",
    "Sign it with your certificate": "Firmarla con tu certificado",
    "Unpack the new version": "Descomprimir la nueva versión",
    "It already has your certificate and pairing file, and offers to remove this copy.":
        "Ya tiene tu certificado y tu archivo de emparejamiento, y te ofrece eliminar esta copia.",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy can go: removing it deletes its data too.":
        "Está firmado con “%@” hasta el %@, y tiene tu certificado y tu archivo de emparejamiento. La copia antigua puede irse: eliminarla borra también sus datos.",
    // Certificates › Import Certificate (a .p12 from another device)
    "Exported this Apple ID's certificate on another iPhone or iPad? Import the .p12 file and SideInstaller signs with it here too, so on a free Apple ID neither device has to revoke the other's.":
        "¿Has exportado el certificado de este Apple ID en otro iPhone o iPad? Importa el archivo .p12 y SideInstaller también firma con él aquí, así que con un Apple ID gratuito ninguno de los dos dispositivos tiene que revocar el del otro.",
    "The password chosen when the certificate was exported. Leave it empty if there was none.":
        "La contraseña elegida al exportar el certificado. Deja el campo vacío si no tenía ninguna.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed.":
        "Ese certificado no es de este Apple ID: se ha revocado o pertenece a otro Apple ID. No se ha cambiado nada.",
    "That file couldn't be opened: the password is wrong, or it isn't a .p12 certificate. Nothing was changed.":
        "Ese archivo no se pudo abrir: la contraseña es incorrecta o no es un certificado .p12. No se ha cambiado nada.",
    "Choose File": "Elegir archivo",
    "Check for loopback even without a VPN": "Comprobar si el loopback funciona incluso sin VPN",
    "Traffic goes through your local network. Enable this only on a network you control. Networks with the same interface and subnet share this setting.": "El tráfico pasa por la red local. Activa esta opción solo en una red que controles. Las redes con la misma interfaz y la misma subred comparten este ajuste.",
    "Pause to switch VPNs":
        "Pausar para cambiar de VPN",
    "Switch to your VPN":
        "Cambia a tu VPN",
    "SideInstaller has what it needs from this iPhone for now. Next it signs in to Apple, downloads the app and has Apple sign it.":
        "SideInstaller ya tiene lo que necesita de este iPhone por ahora. A continuación inicia sesión en Apple, descarga la app y hace que Apple la firme.",
    "Turn on the VPN you reach Apple with. iOS turns Loopback off by itself.":
        "Activa la VPN con la que llegas a Apple. iOS desactiva Loopback por sí solo.",
    "Come back here and tap Continue.": "Vuelve aquí y toca Continuar.",
    "Come back here and tap Continue. SideInstaller asks for Loopback again when it's time to install.":
        "Vuelve aquí y toca Continuar. SideInstaller vuelve a pedir Loopback cuando toque instalar.",
    "Turn on your own VPN, then open SideInstaller and tap Continue.":
        "Activa tu propia VPN, luego abre SideInstaller y toca Continuar.",

    // MARK: - Settings › Anisette Server › Client config

    "That isn't an anisette client config. SideStore, siboot and SideInstaller export one as a .json file.":
        "Eso no es una configuración de cliente anisette. SideStore, siboot y SideInstaller exportan una como archivo .json.",
    "no anisette servers configured": "no hay ningún servidor anisette configurado",
    "The anisette server didn't say: %@": "El servidor anisette no lo ha dicho: %@",
    "Client": "Cliente",
    "Client info": "Información del cliente",
    "User agent": "User agent",
    "Device ID": "ID del dispositivo",
    "Made by SideInstaller": "Creado por SideInstaller",
    "Local user ID": "ID de usuario local",
    "Serial number": "Número de serie",
    "Not sent": "No se envía",
    "The server's": "El del servidor",
    "Routing info": "Información de enrutamiento",
    "Locale and Xcode": "Idioma y Xcode",
    "Locale": "Idioma",
    "Time zone": "Zona horaria",
    "Xcode version": "Versión de Xcode",
    "Client config": "Configuración de cliente",
    "Reset the client config?": "¿Restablecer la configuración de cliente?",
    "SideInstaller goes back to its own values.": "SideInstaller vuelve a sus propios valores.",
    "Use the server's": "Usar la del servidor",
    "What SideInstaller tells Apple about the device it signs in from. An empty field is SideInstaller's own value; with others, Apple may refuse the sign-in. The file is the one SideStore and siboot use.":
        "Lo que SideInstaller le dice a Apple sobre el dispositivo desde el que inicia sesión. Un campo vacío es el valor de SideInstaller; con otros, Apple puede rechazar el inicio de sesión. El archivo es el que usan SideStore y siboot.",
    "Apple refuses “<macOS;…>”. Write “<Mac OS X;…>”.": "Apple rechaza “<macOS;…>”. Escribe “<Mac OS X;…>”.",
    "Discard changes": "Descartar los cambios",
    "The client config can't be changed while an app is being installed or refreshed.":
        "La configuración de cliente no se puede cambiar mientras se instala o se renueva una app.",
    "%@ can't be that: only plain letters, digits and signs, on one line.":
        "%@ no puede ser eso: solo letras simples, cifras y signos, en una línea.",
    "Saved. Apple takes this for another device, so SideInstaller signs in again and may ask you for a code.":
        "Guardado. Para Apple esto es otro dispositivo, así que SideInstaller vuelve a iniciar sesión y puede pedirte un código.",
    "Saved.": "Guardado.",
    "That's what %@ says. Save to use it.": "Eso es lo que dice %@. Guarda para usarla.",
    "Read %@. Save to use it.": "Se ha leído %@. Guarda para usarla.",

    // MARK: - Developer portal

    "Deleting %d of %d": "Eliminando %d de %d",
    "Apple kept %d of %d: %@": "Apple ha conservado %d de %d: %@",
    "Saved. %@ gets its app groups once it's signed and installed again.":
        "Guardado. %@ tendrá sus grupos de apps cuando se firme y se instale de nuevo.",
    "Apple sent no provisioning profile.": "Apple no ha enviado ningún perfil de aprovisionamiento.",
    "Developer portal": "Portal de desarrolladores",
    "Load": "Cargar",
    "Refused": "Rechazado",
    "App IDs": "App ID",
    "Provisioning profiles": "Perfiles de aprovisionamiento",
    "App groups": "Grupos de apps",
    "Devices": "Dispositivos",
    "Search by name or identifier": "Buscar por nombre o identificador",
    "Apple refused this list: %@": "Apple ha rechazado esta lista: %@",
    "Delete all": "Eliminar todos",
    "Each app signed for your team has one, by its bundle ID.":
        "Cada app firmada para tu equipo tiene uno, según su bundle ID.",
    "A free Apple ID gets 10 in 7 days, and each expires after 7 days.":
        "Un Apple ID gratuito tiene 10 cada 7 días, y cada uno caduca a los 7 días.",
    "%d left now.": "Quedan %d.",
    "What lets an app run on your team's devices. SideInstaller gets the one an app needs as it installs or refreshes it.":
        "Lo que permite que una app funcione en los dispositivos de tu equipo. SideInstaller obtiene el que necesita una app al instalarla o renovarla.",
    "Apps in the same group share files. Which ones an app may use is set on its App ID.":
        "Las apps del mismo grupo comparten archivos. Cuáles puede usar una app se define en su App ID.",
    "Apps signed for your team run on these.": "Las apps firmadas para tu equipo funcionan en estos.",
    "Register an App ID": "Registrar un App ID",
    "Add an app group": "Añadir un grupo de apps",
    "Register a device": "Registrar un dispositivo",
    "Nothing here yet.": "Aún no hay nada aquí.",
    "Save the file": "Guardar el archivo",
    "Copy the identifier": "Copiar el identificador",
    "Disabled": "Desactivado",
    "Copy the UDID": "Copiar el UDID",
    "Options": "Opciones",
    "Delete this App ID?": "¿Eliminar este App ID?",
    "Delete this profile?": "¿Eliminar este perfil?",
    "Delete all %d profiles?": "¿Eliminar los %d perfiles?",
    "Delete this app group?": "¿Eliminar este grupo de apps?",
    "Remove this device?": "¿Quitar este dispositivo?",
    "Its provisioning profiles go with it.": "Sus perfiles de aprovisionamiento se eliminan con él.",
    "It doesn't give back one of your 10: “%@” stays taken until %@, and an app that uses it can't be refreshed until then.":
        "No te devuelve uno de tus 10: “%@” sigue ocupado hasta el %@, y hasta entonces una app que lo use no se puede renovar.",
    "“%@” goes from Apple's portal. Installed apps keep opening until they expire.":
        "“%@” desaparece del portal de Apple. Las apps instaladas siguen abriéndose hasta que caducan.",
    "Those made by hand too. Installed apps keep opening until they expire, and Apple makes a new profile at the next install or refresh.":
        "También los creados a mano. Las apps instaladas siguen abriéndose hasta que caducan, y Apple crea un perfil nuevo en la próxima instalación o renovación.",
    "Apps that share files through “%@” can't once they're signed again.":
        "Las apps que comparten archivos mediante “%@” no podrán hacerlo cuando se firmen de nuevo.",
    "Profiles made for “%@” stop counting for it. Apple may keep it in the list as disabled, and on a paid team it still takes its place this membership year.":
        "Los perfiles creados para “%@” dejan de valer para él. Apple puede dejarlo en la lista como desactivado y, en un equipo de pago, sigue ocupando su plaza este año de suscripción.",
    "Kind": "Tipo",
    "iPhone, iPad or Apple Watch": "iPhone, iPad o Apple Watch",
    "The bundle ID the app is signed with.": "El bundle ID con el que se firma la app.",
    "The identifier apps use for the group. It starts with “group.”.":
        "El identificador que las apps usan para el grupo. Empieza por “group.”.",
    "The device's UDID, as a computer shows it in Finder or iTunes.":
        "El UDID del dispositivo, tal como lo muestra un ordenador en el Finder o iTunes.",
    "A bundle ID looks like com.example.app: letters, digits, dots and hyphens.":
        "Un bundle ID es como com.example.app: letras, cifras, puntos y guiones.",
    "An app group's identifier starts with “group.”, like group.com.example.app.":
        "El identificador de un grupo de apps empieza por “group.”, como group.com.example.app.",
    "That isn't a UDID: 40 letters and digits, or 8, a hyphen and 16.":
        "Eso no es un UDID: 40 letras y cifras, o 8, un guion y 16.",
    "Bundle ID": "Bundle ID",
    "Expires": "Caduca",
    "Save profile": "Guardar perfil",
    "None on.": "Ninguna activada.",
    "Add capabilities": "Añadir capacidades",
    "It has app groups on. Apple tells which only in its profile.":
        "Tiene los grupos de apps activados. Apple solo dice cuáles en su perfil.",
    "Read its app groups": "Leer sus grupos de apps",
    "Your team's app groups aren't loaded.": "Los grupos de apps de tu equipo no están cargados.",
    "Your team has no app groups yet. Add one under App groups.":
        "Tu equipo aún no tiene grupos de apps. Añade uno en Grupos de apps.",
    "Saving puts these in place of the ones it has.": "Al guardar, estos sustituyen a los que tiene.",

    // MARK: - Client config and the daily refresh

    "You set the client config by hand, and Apple may not take it. Reset it in Settings › Anisette Server › Client config.":
        "Has definido la configuración de cliente a mano, y puede que Apple no la acepte. Restablécela en Ajustes › Servidor Anisette › Configuración de cliente.",
    "Refresh every day": "Renovar cada día",
    "In the Shortcuts app, make a new shortcut.": "En la app Atajos, crea un atajo nuevo.",
    "Add “Set VPN”, and have it connect to Loopback.":
        "Añade “Ajustar VPN” y haz que se conecte a Loopback.",
    "Add SideInstaller's “Refresh All Apps”, then “Show Notification” with its result.":
        "Añade “Refresh All Apps” de SideInstaller y después “Mostrar notificación” con su resultado.",
    "Under Automation, add “Time of Day”: Daily and Run Immediately. Then pick the shortcut.":
        "En Automatización, añade “Momento del día”: Diariamente y Ejecutar inmediatamente. Después elige el atajo.",
    "Open Shortcuts": "Abrir Atajos",

    // MARK: - JIT in LiveContainer, and from Shortcuts

    "LiveContainer doesn't have %@ any more, or hides or locks it. Load the apps again.":
        "LiveContainer ya no tiene %@, o la oculta o la bloquea. Vuelve a cargar las apps.",
    "%@ isn't on this iPhone, or isn't signed so that a debugger can attach to it.":
        "%@ no está en este iPhone, o no está firmada de forma que un depurador pueda conectarse a ella.",
    "%@ quit before JIT was on.": "%@ se cerró antes de que JIT estuviera activo.",
    "JIT is on for %@ already. Quit it, then try again.":
        "JIT ya está activo para %@. Ciérrala e inténtalo de nuevo.",
    "JIT is being turned on for another app. Try again when it's done.":
        "JIT se está activando para otra app. Inténtalo de nuevo cuando termine.",
    "In LiveContainer": "En LiveContainer",
    "LiveContainer's apps couldn't be read: %@": "No se han podido leer las apps de LiveContainer: %@",
    "No apps to list. Hidden and locked apps, and those LiveContainer shares with its copies, aren't shown.":
        "No hay apps que mostrar. Las apps ocultas y bloqueadas, y las que LiveContainer comparte con sus copias, no aparecen.",
    "Each opens straight in LiveContainer, with JIT on.":
        "Cada una se abre directamente en LiveContainer, con JIT activo.",

    // MARK: - My apps and Settings

    "Refresh them every day with Shortcuts": "Renuévalas cada día con Atajos",
    "Set by hand": "Definida a mano",

    // MARK: - Sources: beta builds and screenshots

    "This is a build from before a release, so it may be unstable. It's installed over the copy on this iPhone, which keeps its data.":
        "Es una compilación anterior a una versión, así que puede ser inestable. Se instala sobre la copia de este iPhone, que conserva sus datos.",
    "Beta builds": "Versiones beta",
    "Builds from before a release. They may be unstable.":
        "Compilaciones anteriores a una versión. Pueden ser inestables.",
    "Screenshots": "Capturas de pantalla",

    // MARK: - App IDs: taking over a free one, and one for each extension

    "Use one that's free": "Usar uno libre",
    "Or use one that's free": "O usa uno libre",
    "These App IDs belong to apps that are gone. The app you pick one for is installed under its bundle ID, and its updates and refreshes keep it.":
        "Estos App ID son de apps que ya no están. La app para la que elijas uno se instala con su bundle id, y sus actualizaciones y renovaciones lo conservan.",
    "Its extensions get an App ID each, so signing registers %d. Each counts for 7 days.":
        "Sus extensiones reciben un App ID cada una, así que la firma registra %d. Cada uno cuenta durante 7 días.",
    "An App ID for each extension": "Un App ID para cada extensión",
    "An App ID for its extension takes one more of yours. Only for an app that's refused without it.":
        "Un App ID para su extensión ocupa uno más de los tuyos. Solo para una app rechazada sin él.",
    "An App ID for each extension takes %d more of yours. Only for an app that's refused without them.":
        "Un App ID para cada extensión ocupa %d más de los tuyos. Solo para una app rechazada sin ellos.",
    "Used by %@": "Lo usa %@",
    "Free: no app uses it": "Libre: ninguna app lo usa",
    "Used by": "Lo usa",
    "No app on this iPhone": "Ninguna app en este iPhone",
    "%@ has an extension signed with the app's own profile, and it was refused that way.":
        "%@ tiene una extensión firmada con el perfil de la propia app, y así ha sido rechazada.",
    "%@ has %d extensions signed with the app's own profile, and it was refused that way.":
        "%@ tiene %d extensiones firmadas con el perfil de la propia app, y así ha sido rechazada.",
    "Its extensions were refused": "Sus extensiones han sido rechazadas",
    "With an App ID of its own it may work: that takes one more of your App IDs. Or leave it out under Customize.":
        "Con un App ID propio puede que funcione: ocupa uno más de tus App ID. O déjala fuera en Personalizar.",
    "With an App ID each they may work: that takes %d more of your App IDs. Or leave extensions out under Customize.":
        "Con un App ID para cada una puede que funcionen: ocupa %d más de tus App ID. O deja fuera extensiones en Personalizar.",
    "Give each an App ID": "Dar un App ID a cada una",

    // MARK: - Deleting an app, signing it again and updating all

    "An install is already running. Wait for it to finish, then update.":
        "Ya hay una instalación en curso. Espera a que termine y luego actualiza.",
    "An install is already running. Wait for it to finish, then delete the app.":
        "Ya hay una instalación en curso. Espera a que termine y luego elimina la app.",
    "Nothing was updated.": "No se ha actualizado nada.",
    "Downloading %@": "Descargando %@",
    "Updating %@": "Actualizando %@",
    "Updated %d of %d apps.": "Se han actualizado %d de %d apps.",
    "Updated %@.": "%@: actualizada.",
    "The app and its data are deleted from this iPhone.":
        "La app y sus datos se eliminarán de este iPhone.",
    "Your apps are being refreshed. Wait for that to finish, then try again.":
        "Tus apps se están renovando. Espera a que termine y vuelve a intentarlo.",
    "What the source has for %@ isn't an IPA.": "Lo que la fuente tiene para %@ no es un IPA.",
    "The source has another app there now (%@).": "La fuente tiene ahora otra app ahí (%@).",
    "SideInstaller doesn't have its IPA any more.": "SideInstaller ya no tiene su IPA.",
    "Update %@?": "¿Actualizar %@?",
    "Update %d apps?": "¿Actualizar %d apps?",
    "Update all": "Actualizar todas",
    "They're downloaded from their sources, signed and installed over the copies on this iPhone, which keep their data.":
        "Se descargan de sus fuentes, se firman y se instalan sobre las copias de este iPhone, que conservan sus datos.",

    // MARK: - Apple Watch

    "Tap Trust on your Apple Watch": "Toca Confiar en tu Apple Watch",
    "Installing on your Apple Watch": "Instalando en tu Apple Watch",
    "Not on the Watch yet": "Aún no está en el Watch",
    "Your Apple Watch asks whether to trust SideInstaller, this one time. Keep it unlocked and close to your iPhone.":
        "Tu Apple Watch pregunta, solo esta vez, si confías en SideInstaller. Mantenlo desbloqueado y cerca del iPhone.",
    "Skip the Apple Watch app": "Omitir la app para Apple Watch",
    "Install on Apple Watch": "Instalar en el Apple Watch",
    "Its Apple Watch app goes to the Watch paired with this iPhone, and needs App IDs of its own.":
        "Su app para Apple Watch va al Watch emparejado con este iPhone y necesita App ID propios.",
    "Install its Apple Watch app": "Instalar su app para Apple Watch",
    "Its Apple Watch app was left out: no paired Apple Watch was found.":
        "Su app para Apple Watch se ha dejado fuera: no se ha encontrado ningún Apple Watch emparejado.",
    "Its Apple Watch app doesn't run on this Watch.":
        "Su app para Apple Watch no funciona en este Watch.",
    "Its Apple Watch app wasn't installed. Unlock the Watch, keep it close and refresh the app to try again.":
        "Su app para Apple Watch no se ha instalado. Desbloquea el Watch, tenlo cerca y renueva la app para volver a intentarlo.",
    "Its Apple Watch app wasn't refreshed: %@": "Su app para Apple Watch no se ha renovado: %@",

    // MARK: - Apple TV

    "That Apple TV isn't paired any more.": "Ese Apple TV ya no está emparejado.",
    "Join Wi-Fi first: the Apple TV has to be on the same network as this iPhone.":
        "Conéctate antes al Wi-Fi: el Apple TV tiene que estar en la misma red que este iPhone.",
    "Connecting to %@": "Conectando con %@",
    "%@ no longer accepts SideInstaller's pairing. Pair it again.":
        "%@ ya no acepta el emparejamiento de SideInstaller. Emparéjalo de nuevo.",
    "%@ doesn't answer. Turn it on, on the same Wi-Fi as this iPhone, then try again.":
        "%@ no responde. Enciéndelo, en el mismo Wi-Fi que este iPhone, y vuelve a intentarlo.",
    "Looking for an Apple TV": "Buscando un Apple TV",
    "SideInstaller found no Apple TV that's ready to pair. On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices and stay on that page, then try again. If it's open already, check that Local Network is on for SideInstaller in this iPhone's Settings.":
        "SideInstaller no ha encontrado ningún Apple TV listo para emparejarse. En el Apple TV, abre Ajustes › Mandos y dispositivos › App Remote y dispositivos, quédate en esa página y vuelve a intentarlo. Si ya está abierta, comprueba que Red local esté activada para SideInstaller en los Ajustes de este iPhone.",
    "Paired with %@, but it doesn't answer yet. Try to install an app in a moment.":
        "Emparejado con %@, pero aún no responde. Prueba a instalar una app dentro de un momento.",
    "The Apple TV wants a pause after so many tries. Pair again in %d seconds.":
        "El Apple TV pide una pausa tras tantos intentos. Vuelve a emparejar en %d segundos.",
    "The Apple TV didn't finish pairing. Open its Remote App and Devices page again, then try again.":
        "El Apple TV no ha terminado el emparejamiento. Abre otra vez su página App Remote y dispositivos y vuelve a intentarlo.",
    "That wasn't the code. Open the Remote App and Devices page on the Apple TV again, then try again.":
        "Ese no era el código. Abre otra vez la página App Remote y dispositivos en el Apple TV y vuelve a intentarlo.",
    "Paired with %@.": "Emparejado con %@.",
    "Turn on Developer Mode there too: Settings › Privacy & Security › Developer Mode.":
        "Activa también allí el Modo desarrollador: Ajustes › Privacidad y seguridad › Modo desarrollador.",
    "Signing %@": "Firmando %@",
    "This Apple TV already has three apps signed with a free Apple ID, the most tvOS allows, counting expired ones. Delete one of them, then try again.":
        "Este Apple TV ya tiene tres apps firmadas con un Apple ID gratuito, el máximo que permite tvOS, contando las caducadas. Elimina una y vuelve a intentarlo.",
    "%@ isn't an Apple TV app.": "%@ no es una app para Apple TV.",
    "SideInstaller can't read that IPA any more. Import it again.":
        "SideInstaller ya no puede leer ese IPA. Impórtalo otra vez.",
    "%@ needs tvOS %@ or later, and this Apple TV runs tvOS %@.":
        "%@ necesita tvOS %@ o posterior, y este Apple TV tiene tvOS %@.",
    "Signing in to Apple": "Iniciando sesión en Apple",
    "%@ is on %@.": "%@ ya está en %@.",
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Import it and install it again.":
        "Esta vez hay que volver a firmar %@, y SideInstaller no tiene el IPA con el que se instaló. Impórtalo e instálala otra vez.",
    "SideInstaller hasn't installed an app on an Apple TV yet, so there's nothing to refresh.":
        "SideInstaller aún no ha instalado ninguna app en un Apple TV, así que no hay nada que renovar.",
    "Deleting %@": "Eliminando %@",
    "Forget %@?": "¿Olvidar %@?",
    "Forget": "Olvidar",
    "To install apps there again, pair it again.":
        "Para volver a instalar apps allí, emparéjalo otra vez.",
    "SideInstaller can't refresh its apps any more: each stops opening once its days run out.":
        "SideInstaller ya no podrá renovar sus apps: cada una deja de abrirse cuando se le acaban los días.",
    "Stopping after this step": "Se detendrá después de este paso",
    "That wasn't the code. Type the new one the Apple TV shows.":
        "Ese no era el código. Escribe el nuevo que muestra el Apple TV.",
    "Type the code the Apple TV shows.": "Escribe el código que muestra el Apple TV.",
    "Code": "Código",
    "Pair": "Emparejar",
    "Which Apple TV?": "¿Qué Apple TV?",
    "Pair another Apple TV": "Emparejar otro Apple TV",
    "Pair your Apple TV": "Empareja tu Apple TV",
    "Connect the Apple TV and this iPhone to the same network.":
        "Conecta el Apple TV y este iPhone a la misma red.",
    "On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices, and stay on that page.":
        "En el Apple TV, abre Ajustes › Mandos y dispositivos › App Remote y dispositivos y quédate en esa página.",
    "Tap Pair here, then type the code the Apple TV shows.":
        "Toca Emparejar aquí y escribe el código que muestra el Apple TV.",
    "Apps made for Apple TV are signed with your Apple ID, as on this iPhone, and last 7 days on a free one.":
        "Las apps hechas para Apple TV se firman con tu Apple ID, como en este iPhone, y duran 7 días con uno gratuito.",
    "SideInstaller hasn't put an app there yet.":
        "SideInstaller aún no ha puesto ninguna app allí.",
    "Install an app": "Instalar una app",
    "Install on %@": "Instalar en %@",
    "Only apps made for Apple TV (tvOS) run there. They use your Apple ID's App IDs, too.":
        "Allí solo funcionan las apps hechas para Apple TV (tvOS). También usan los App ID de tu Apple ID.",
    "Installed on": "Instalada en",
    "Sign again": "Firmar de nuevo",
    "Delete app": "Eliminar app",
    "Delete %@?": "¿Eliminar %@?",
    "The app and its data are deleted from the Apple TV.":
        "La app y sus datos se eliminarán del Apple TV.",
    "On Apple TV": "En el Apple TV",
    "Minimum tvOS": "tvOS mínimo",
    "SideInstaller is busy with your Apple TV. Wait for it to finish, then try again.":
        "SideInstaller está ocupado con tu Apple TV. Espera a que termine y vuelve a intentarlo.",
    "Apple wouldn't register the Apple TV (%@).": "Apple no quiso registrar el Apple TV (%@).",
    "%@ is an Apple TV app. Install it from Tools › Apple TV.":
        "%@ es una app para Apple TV. Instálala desde Herramientas › Apple TV.",

    // MARK: - LiveContainer: its copies, and installing into it

    "It takes no App ID there, and isn't one of a free Apple ID's 3 apps.":
        "Allí no ocupa ningún App ID ni cuenta como una de las 3 apps de un Apple ID gratuito.",
    "Install as": "Instalar como",
    "LiveContainer2 and 3 open the apps you convert to shared apps in LiveContainer, so two of those can be open at once. Install LiveContainer itself first. Each copy counts as one of the three apps a free Apple ID allows.":
        "LiveContainer2 y 3 abren las apps que conviertes en apps compartidas en LiveContainer, así que puedes tener dos abiertas a la vez. Instala antes LiveContainer. Cada copia cuenta como una de las tres apps que permite un Apple ID gratuito.",
    "Install LiveContainer with this Apple ID first: its copies share its apps.":
        "Instala antes LiveContainer con este Apple ID: sus copias comparten sus apps.",
    "SideInstaller makes copies of LiveContainer with an Apple ID only. Pick yours under Settings › Signing.":
        "SideInstaller solo hace copias de LiveContainer con un Apple ID. Elige el tuyo en Ajustes › Firma.",
    "Opening LiveContainer": "Abriendo LiveContainer",
    "LiveContainer has %@ and installs it now.": "LiveContainer tiene %@ y lo está instalando.",
    "Waiting for LiveContainer to ask for %@": "Esperando a que LiveContainer pida %@",
    "LiveContainer is getting %@": "LiveContainer está recibiendo %@",
    "LiveContainer stopped reading the app. Try again.":
        "LiveContainer ha dejado de leer la app. Vuelve a intentarlo.",
    "LiveContainer didn't ask for the app. Open it, close what runs in it, then try again.":
        "LiveContainer no ha pedido la app. Ábrelo, cierra lo que esté en marcha en él y vuelve a intentarlo.",

    // MARK: - Links that add a source

    "Add this source?": "¿Añadir esta fuente?",
    "Its apps, their updates and its news show under Sources. Only add a source you trust: anyone can publish one.":
        "Sus apps, sus actualizaciones y sus novedades aparecen en Fuentes. Añade solo fuentes en las que confíes: cualquiera puede publicar una.",
    "That link has no source in it. It needs ?url= followed by the https:// address of the source.":
        "Ese enlace no incluye ninguna fuente. Necesita ?url= seguido de la dirección https:// de la fuente.",
    "That link names no app. It needs ?app= followed by the app's bundle ID.":
        "Ese enlace no indica ninguna app. Necesita ?app= seguido del bundle id de la app.",

    // MARK: - Sources: news, and their links in and out

    "There's no source link in it.": "No contiene ningún enlace de fuente.",
    "Added %d sources.": "Se han añadido %d fuentes.",
    "Added 1 source.": "Se ha añadido 1 fuente.",
    "You already had %d of them.": "Ya tenías %d de ellas.",
    "You already had 1 of them.": "Ya tenías 1 de ellas.",
    "%d more": "%d más",
    "Not added: %@": "No añadidas: %@",
    "News": "Novedades",
    "Show all %d": "Mostrar las %d",
    "Copy the links": "Copiar los enlaces",
    "Save as a file": "Guardar como archivo",
    "Import sources": "Importar fuentes",
    "Copy a link that adds it": "Copiar un enlace que la añade",
    "Read this source": "Leer esta fuente",
    "Show its news": "Mostrar sus novedades",
    "Paste the links of sources, one under the other, or choose a file with them.":
        "Pega los enlaces de las fuentes, uno debajo de otro, o elige un archivo que los contenga.",
    "Choose a file": "Elegir un archivo",
    "Show %@": "Mostrar %@",
    "Read more": "Leer más",

    // MARK: - JIT: own scripts and Home Screen icons

    "%@ stopped: %@": "%@ se ha detenido: %@",
    "In Settings, tap Profile Downloaded, then Install. After that, the icon for %@ is on the Home Screen.":
        "En Ajustes, toca Perfil descargado y luego Instalar. Después, el icono de %@ estará en la pantalla de inicio.",
    "Safari didn't take the profile. Try again, and tap Allow when Safari asks.":
        "Safari no ha recibido el perfil. Vuelve a intentarlo y toca Permitir cuando Safari pregunte.",
    "LiveContainer's script": "Script de LiveContainer",
    "%@ isn't a script SideInstaller can keep: a .js file up to 512 KB.":
        "SideInstaller no puede guardar %@ como script: tiene que ser un archivo .js de hasta 512 KB.",
    "%@ isn't a script that can run: %@": "%@ no es un script que pueda ejecutarse: %@",
    "Add to the Home Screen": "Añadir a la pantalla de inicio",
    "Open Safari": "Abrir Safari",
    "An icon that opens %@ with JIT, through SideInstaller. Safari asks about a profile: tap Allow, then Done. Then, in Settings, tap Profile Downloaded and Install.":
        "Un icono que abre %@ con JIT, a través de SideInstaller. Safari pregunta por un perfil: toca Permitir y luego OK. Después, en Ajustes, toca Perfil descargado e Instalar.",
    "Remove %@?": "¿Eliminar %@?",
    "Apps that use it go back to Auto.": "Las apps que lo usan vuelven a Auto.",
    "Home Screen icon": "Icono en la pantalla de inicio",
    "Your own scripts": "Tus propios scripts",
    "JIT scripts made for StikDebug (.js). Pick one in the menu under an app's name.":
        "Scripts de JIT hechos para StikDebug (.js). Elige uno en el menú que hay bajo el nombre de una app.",
    "Import a script": "Importar un script",
    "With JIT on, as soon as this iPhone's debugger is ready.":
        "Con JIT activado, en cuanto el depurador de este iPhone esté listo.",

    // MARK: - Mobile Data Mode with Clash Mi

    "No Wi-Fi around? With the free app Clash Mi in place of WireGuard it works on mobile data too: SideInstaller's Settings show how, under Backup connection.":
        "¿No hay Wi-Fi cerca? Con la app gratuita Clash Mi en lugar de WireGuard también funciona con datos móviles: los ajustes de SideInstaller explican cómo, en Conexión de respaldo.",
    "Use mobile data": "Usar datos móviles",
    "On mobile data": "Con datos móviles",
    "On mobile data, SideInstaller connects with Mobile Data Mode, which needs a VPN that keeps going in Airplane Mode. WireGuard pauses then; the free app Clash Mi doesn't.":
        "Con datos móviles, SideInstaller se conecta con el Modo datos móviles, que necesita una VPN que siga activa en Modo Avión. WireGuard se pausa entonces; la app gratuita Clash Mi, no.",
    "Get Clash Mi from the App Store.": "Consigue Clash Mi en el App Store.",
    "Tap Add to Clash Mi, then Add there.": "Toca Añadir a Clash Mi y luego Añadir allí.",
    "In Clash Mi, pick the profile SideInstaller and connect. Then come back here.":
        "En Clash Mi, elige el perfil SideInstaller y conéctalo. Después vuelve aquí.",
    "Add to Clash Mi": "Añadir a Clash Mi",
    "Waiting for Clash Mi to add the profile…": "Esperando a que Clash Mi añada el perfil…",
    "It works on Wi-Fi too. Unlike WireGuard's, this VPN carries all of this iPhone's traffic, which goes on as it is.":
        "También funciona con Wi-Fi. A diferencia de la de WireGuard, por esta VPN pasa todo el tráfico de este iPhone, que sigue su camino tal cual.",
    "Clash Mi has the profile. Pick SideInstaller in it and connect.":
        "Clash Mi tiene el perfil. Elige SideInstaller en él y conéctalo.",
    "Clash Mi isn't installed on this iPhone.": "Clash Mi no está instalada en este iPhone.",
    "Clash Mi didn't add the profile. Tap Add to Clash Mi, then Add there.":
        "Clash Mi no ha añadido el perfil. Toca Añadir a Clash Mi y luego Añadir allí.",

    // MARK: - Proxy

    "Proxy": "Proxy",
    "The proxy can't be reached. Check its address and port.":
        "No se puede llegar al proxy. Comprueba su dirección y su puerto.",
    "That isn't a proxy of this kind.": "Ese no es un proxy de este tipo.",
    "The proxy refused the user name or password.":
        "El proxy ha rechazado el nombre de usuario o la contraseña.",
    "The proxy answers, but the internet can't be reached through it.":
        "El proxy responde, pero no se puede llegar a internet a través de él.",
    "The proxy didn't answer in time.": "El proxy no ha respondido a tiempo.",
    "The proxy is connected.": "El proxy está conectado.",
    "The proxy is connected, but %@ doesn't answer through it.":
        "El proxy está conectado, pero %@ no responde a través de él.",
    "Use the proxy": "Usar el proxy",
    "For a network that blocks Apple or GitHub. Signing in, the sources and downloads go through it; installing on this iPhone doesn't.":
        "Para una red que bloquea Apple o GitHub. El inicio de sesión, las fuentes y las descargas pasan por él; la instalación en este iPhone, no.",
    "Address and port": "Dirección y puerto",
    "User name, if it has one": "Nombre de usuario, si tiene",
    "Password (unchanged)": "Contraseña (sin cambios)",
    "Password, if it has one": "Contraseña, si tiene",
    "Connect": "Conectar",
    "Connecting…": "Conectando…",
    "Type its address and port, such as proxy.example.com:8080.":
        "Escribe su dirección y su puerto, por ejemplo proxy.example.com:8080.",
    "Remove the proxy": "Eliminar el proxy",

    // MARK: - About

    "Where taking over App IDs, Apple TV, the Apple Watch and more come from. By barismd, MIT.":
        "De aquí vienen la reutilización de App ID, Apple TV, Apple Watch y más. De barismd, MIT.",
    "How an app gets to the Apple Watch through the iPhone. By AdminZachary, MIT.":
        "Cómo llega una app al Apple Watch a través del iPhone. De AdminZachary, MIT.",

    // MARK: - Certificates iOS refuses, and SideInstaller updating itself

    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. Under Tools › Certificates, revoke the one SideInstaller signs with, then try again: it gets a new one.":
        "iOS dice que el certificado con el que se firmó esta app ya no es válido: se revocó o ha caducado. En Herramientas › Certificados, revoca el que usa SideInstaller para firmar y vuelve a intentarlo: obtiene uno nuevo.",
    "iOS says your certificate “%@” is no longer valid: it was revoked or has run out. Import another one under Settings › Signing, or pick your Apple ID there.":
        "iOS dice que tu certificado “%@” ya no es válido: se revocó o ha caducado. Importa otro en Ajustes › Firma, o elige ahí tu Apple ID.",
    "This app's provisioning profile is banned (0xe8008024), so the device won't install it. Signing it again probably won't help: sign in with another Apple ID.":
        "El perfil de aprovisionamiento de esta app está vetado (0xe8008024), así que el dispositivo no la instalará. Volver a firmarla probablemente no servirá: inicia sesión con otro Apple ID.",
    "Your provisioning profile “%@” is banned (0xe8008024), so iOS won't install apps signed with it. Import another certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "Tu perfil de aprovisionamiento “%@” está vetado (0xe8008024), así que iOS no instalará las apps firmadas con él. Importa otro certificado y otro perfil en Ajustes › Firma, o elige ahí tu Apple ID.",
    "iOS refused your certificate":
        "iOS ha rechazado tu certificado",
    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. If this iPhone's date is wrong, set it right and tap Install again. Otherwise revoke the certificate: SideInstaller gets a new one and the install continues. It can't be undone.":
        "iOS dice que el certificado con el que se firmó esta app ya no es válido: se revocó o ha caducado. Si la fecha de este iPhone es incorrecta, corrígela y toca Instalar otra vez. Si no, revoca el certificado: SideInstaller obtiene uno nuevo y la instalación continúa. No se puede deshacer.",
    "SideInstaller closes when the new version is in place. That's iOS replacing it, not a crash: open it again from the Home Screen.":
        "SideInstaller se cierra cuando la nueva versión está en su sitio. Es iOS que la sustituye, no un fallo: vuelve a abrirla desde la pantalla de inicio.",
    "Open it again in a moment.":
        "Ábrela de nuevo en breve.",
    "This is the new SideInstaller, version %@. iOS closed the old one to put it in place.":
        "Este es el nuevo SideInstaller, versión %@. iOS cerró el anterior para ponerlo en su sitio.",
]

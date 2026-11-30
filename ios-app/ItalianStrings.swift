import Foundation

/// Italian translations (same rules as `spanishStrings`).

let italianStrings: [String: String] = [

    // MARK: - Shared

    "Expiry date": "Scadenza",
    "%@（已过期）": "%@ (scaduto)",
    "%@（今天到期）": "%@ (scade oggi)",
    "%@（剩 %d 天）": "%@ (ancora %d giorni)",
    "Signed date": "Data di firma",
    "Bundle ID": "Bundle ID",
    "Not enough free space on this iPhone to download this IPA — it needs %@, but only %@ is free. Free some space and try again.":
        "Spazio libero insufficiente su questo iPhone per scaricare questo IPA: servono %@, ma ne restano solo %@. Libera spazio e riprova.",
    "Free space: %@": "Spazio libero: %@",
    "Apple ID":
        "Apple ID",
    "Cancel": "Annulla",
    "Copy": "Copia",
    "Copy logs": "Copia log",
    "Email": "Email",
    "No unsigned IPA in the library.":
        "Nessun IPA non firmato nella libreria.",
    "Once the install starts, tap the Install button at the bottom to see progress.":
        "Una volta avviata l'installazione, tocca il pulsante Installa in basso per vedere l'avanzamento.",
    "Password": "Password",
    "Install": "Installa",
    // U-UI (0.9.102): new tab bar / source + file list redesign.
    "Apps": "App",
    "Pick an IPA to install with your Apple ID.":
        "Scegli un IPA da installare con il tuo ID Apple.",
    "Signing method":
        "Metodo di firma",
    "Sources": "Sorgenti",
    "AppStore": "AppStore",
    "企业证书":
        "Certificato aziendale",
    "用 Apple ID 安装":
        "Installa con il tuo ID Apple",
    "软件源": "Sorgenti software",
    "文件列表": "Elenco file",
    "筛选": "Filtra",
    "正在刷新数据中…": "Aggiornamento dei dati…",
    "最后更新：%@": "Ultimo aggiornamento: %@",
    "应用文件夹库": "Libreria app",
    "应用 - %@": "App - %@",
    "No downloaded IPAs. Ones you install from a source or a file are cached here.": "Nessun IPA scaricato. Quelli installati da una sorgente o da un file vengono memorizzati qui.",
    "%d 个 IPA · %@": "%d IPA · %@",
    "清空全部": "Elimina tutto",
    "清空全部 %d 个下载？": "Eliminare tutti i %d download?",
    "还没有文件。点上面「导入文件」放 IPA 进来，或在源页面下载后这里会出现。": "Ancora nessun file. Tocca «Importa file» qui sopra per aggiungere un IPA, oppure scaricane uno dalla pagina delle sorgenti.",
    "文件库里还没有没签过的 IPA。去文件页导入一个，或者去设置里的企业证书页点「从文件导入」。": "Ancora nessun IPA non firmato nella libreria. Importane uno dalla pagina File, oppure tocca «Importa da file» nella pagina dei certificati aziendali in Impostazioni.",
    "先去设置里的企业证书页，把证书、描述文件和密码备齐。": "Prepara prima certificato, profilo e password nel gruppo certificati della pagina dei certificati aziendali in Impostazioni.",
    "还没有已签名的 IPA。用设置里企业证书页的「仅签名」签好就会存到这里，随时能装、能分享。": "Ancora nessun IPA firmato. Firmane uno con «Solo firma» nella pagina dei certificati aziendali in Impostazioni: verrà salvato qui, pronto da installare e condividere.",
    "Installing": "Installazione in corso",
    "Installed": "Installato",
    "Install history": "Cronologia installazioni",
    "No installs yet.": "Ancora nessuna installazione.",
    "Something went wrong": "Qualcosa è andato storto",
    "an app by Frizzle": "un'app di Frizzle",
    "device": "dispositivo",

    // MARK: - Welcome

    "I have accepted the": "Ho letto e accetto i",
    "Start": "Inizia",

    // Pre-iOS 27: the pairing file has to be imported

    "You'll need a pairing file": "Ti servirà un file di abbinamento",
    "Free Apple ID limits": "Limiti dell'ID Apple gratuito",
    "A free Apple ID signs apps for 7 days, with at most 3 apps, 10 App IDs a week, and 3 devices. Enterprise certificates don't have these limits.": "Un ID Apple gratuito firma le app per 7 giorni, con al massimo 3 app, 10 ID app a settimana e 3 dispositivi. I certificati aziendali non hanno questi limiti.",
    "This iPhone runs iOS %@. Only iOS %@ can pair with itself, so you'll have to make a pairing file on a computer — with jitterbugpair or pymobiledevice3 — and import it in the app. SideInstaller walks you through it.":
        "Questo iPhone usa iOS %@. Solo iOS %@ può abbinarsi da solo, quindi dovrai creare un file di abbinamento su un computer — con jitterbugpair o pymobiledevice3 — e importarlo nell'app. SideInstaller ti guida passo passo.",

    // iOS 27 runs on this iPhone: recommended at setup

    "Update to iOS %@": "Aggiorna a iOS %@",
    "This iPhone can run iOS %@, where SideInstaller works without a computer: the iPhone pairs with itself, so there's no pairing file to make. Update in Settings › General › Software Update.":
        "Questo iPhone può usare iOS %@, dove SideInstaller funziona senza computer: l'iPhone si abbina da solo, quindi non serve creare un file di abbinamento. Aggiorna in Impostazioni › Generali › Aggiornamento software.",
    "OK": "OK",

    // MARK: - Account setup & Settings › Account

    "Sign in with your Apple ID": "Accedi con il tuo Apple ID",
    "Don't worry, these are stored locally":
        "Tranquillo, restano salvati solo su questo iPhone",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in.":
        "Salvato nel portachiavi di questo iPhone e inviato solo ad Apple durante l'accesso.",
    "Continue": "Continua",
    "Set this up later": "Configuralo più tardi",
    "Add Apple ID": "Aggiungi Apple ID",
    "Edit Apple ID": "Modifica Apple ID",
    "Save": "Salva",
    "Enter the password again to save this Apple ID.":
        "Inserisci di nuovo la password per salvare questo Apple ID.",
    "Account": "Account",
    "In use": "In uso",
    "Edit": "Modifica",
    "Remove": "Rimuovi",
    "No Apple ID saved yet. Add one and SideInstaller will use it for every sign-in.":
        "Nessun Apple ID salvato. Aggiungine uno e SideInstaller lo userà per ogni accesso.",
    "Remove this Apple ID?": "Rimuovere questo Apple ID?",
    "“%@” and its saved password will be deleted from this iPhone. Nothing changes on your Apple account.":
        "“%@” e la password salvata verranno eliminati da questo iPhone. Il tuo account Apple non cambia.",
    "This iPhone's keychain refused to store the password (error %d), so it's kept only until SideInstaller quits.":
        "Il portachiavi di questo iPhone ha rifiutato di salvare la password (errore %d), quindi resta in memoria solo finché SideInstaller è aperto.",
    "No Apple ID saved. Add one in Settings › Account.":
        "Nessun Apple ID salvato. Aggiungine uno in Impostazioni › Account.",

    "Add your Apple ID": "Aggiungi il tuo Apple ID",
    "Open Settings with the gear at the top right.":
        "Apri le Impostazioni con l'ingranaggio in alto a destra.",
    "Under Account, tap “Add Apple ID” and enter your email and password.":
        "Nella sezione Account, tocca “Aggiungi Apple ID” e inserisci email e password.",

    // MARK: - Tabs, Tools menu & two-factor prompt

    "Tools": "Strumenti",

    // MARK: - Tabs & two-factor prompt

    "Pairing": "Abbinamento",
    "Certificates": "Certificati",
    "Two-Factor Code": "Codice di verifica",
    "6-digit code": "Codice a 6 cifre",
    "Enter the code Apple just sent to your trusted device.":
        "Inserisci il codice che Apple ha appena inviato al tuo dispositivo.",
    "Enter the code Apple texted to %@.":
        "Inserisci il codice che Apple ha inviato via SMS al %@.",
    "Enter the code Apple texted to your phone.":
        "Inserisci il codice che Apple ha inviato via SMS al tuo telefono.",
    "Apple is calling %@. Enter the code you hear.":
        "Apple sta chiamando il %@. Inserisci il codice che senti.",
    "Apple is calling your phone. Enter the code you hear.":
        "Apple sta chiamando il tuo telefono. Inserisci il codice che senti.",
    "Choose how Apple should send your verification code.":
        "Scegli come Apple deve inviarti il codice di verifica.",
    "Choose How to Get a Code":
        "Scegli come ricevere il codice",
    "Verify":
        "Verifica",
    "Didn't get it?":
        "Non l'hai ricevuto?",
    "Send a new code to my devices":
        "Invia un nuovo codice ai miei dispositivi",
    "Text me a new code":
        "Inviami un nuovo codice via SMS",
    "Call me again":
        "Chiamami di nuovo",
    "Send a code to my Apple devices":
        "Invia un codice ai miei dispositivi Apple",
    "Text %@":
        "SMS al %@",
    "Call %@":
        "Chiama il %@",
    "Checking the code…":
        "Verifica del codice…",
    "Requesting a new code…":
        "Richiesta di un nuovo codice…",
    "Sending a code to your devices…":
        "Invio di un codice ai tuoi dispositivi…",
    "Texting a code to %@…":
        "Invio del codice via SMS al %@…",
    "Calling %@…":
        "Chiamata al %@…",

    // MARK: - Install tab

    "Tunnel connected": "Tunnel connesso",
    "Tunnel off": "Tunnel disattivato",
    "Update available": "Aggiornamento disponibile",
    "SideInstaller %@ is still being published — try again later.": "SideInstaller %@ è ancora in fase di pubblicazione — riprova più tardi.",
    "SideInstaller %@ is available — you're on %@.":
        "SideInstaller %@ è disponibile — tu hai la %@.",
    "Get the latest version": "Scarica l'aggiornamento",
    "Release": "Canale",
    "Reinstall": "Reinstalla",
    "Install %@": "Installa %@",
    "Custom .ipa": "IPA personalizzato",
    "Import .ipa": "Importa .ipa",
    "Importing…": "Importazione…",
    "Replace": "Sostituisci",
    "or": "oppure",
    "Paste a download link": "Incolla un link di download",
    "SideInstaller recognizes this as %@ and sets it up just like its own download.":
        "SideInstaller lo riconosce come %@ e lo configura proprio come se l'avesse scaricato da sé.",
    "Downloading… %d%%": "Download… %d%%",
    "Downloading": "Download in corso",
    "Queued": "In coda",
    "iOS %@ required": "Serve iOS %@",
    "This iPhone runs iOS %@, which SideInstaller can't install on. Update to iOS %@ or later in Settings › General › Software Update.":
        "Questo iPhone ha iOS %@, su cui SideInstaller non può installare nulla. Aggiorna a iOS %@ in Impostazioni › Generali › Aggiornamento software.",
    "Pairing code": "Codice di abbinamento",
    "Type this into the prompt in Settings.":
        "Scrivi questo codice nella richiesta che compare in Impostazioni.",
    "Install stopped": "Installazione interrotta",
    "Close": "Chiudi",
    "Yes": "Sì",
    "No": "No",
    "Closing this popup will end the process. Are you sure?":
        "Chiudere questo popup interromperà il processo. Vuoi continuare?",
    "Cancel the install?": "Annullare l'installazione?",
    "%@ is installed. Finish the trust step above to open it.":
        "%@ è installato. Completa il passaggio di autorizzazione qui sopra per aprirlo.",
    "%@ is installed. Finish the trust step below to open it.":
        "%@ è installato. Completa il passaggio di autorizzazione qui sotto per aprirlo.",
    "Success: last steps": "Fatto: ultimi passaggi",
    "Action needed": "Serve il tuo intervento",
    "Step %@ of %@": "Passaggio %@ di %@",
    "Show all steps": "Mostra tutti i passaggi",
    "Show fewer steps": "Mostra meno passaggi",

    // MARK: - LocalDevVPN

    "Connect LocalDevVPN to scan and install. The write runs over its tunnel.":
        "Connetti LocalDevVPN per cercare e installare. La scrittura passa dal suo tunnel.",
    "Connect LocalDevVPN. Spoofing runs over its tunnel, like everything else here.":
        "Connetti LocalDevVPN. La simulazione passa dal suo tunnel, come tutto il resto qui.",
    "LocalDevVPN isn't connected. Connect it, then try again.":
        "LocalDevVPN non è connessa. Connettila e riprova.",
    "No loopback VPN is connected, and automatic tunnel start is off. Turn on “Start LocalDevVPN when needed” in Settings, then tap Install again.": "Nessuna VPN di loopback connessa e l’avvio automatico del tunnel è disattivato. Attiva «Avvia LocalDevVPN quando necessario» in Impostazioni, poi tocca di nuovo Installa.",
    "Connect LocalDevVPN": "Connetti LocalDevVPN",
    "Install LocalDevVPN from the App Store and open it.":
        "Installa LocalDevVPN dall'App Store e aprila.",
    "If GitHub is blocked where you are, use a VPN that can proxy your traffic too: iOS runs one VPN at a time, so a local-only tunnel leaves nothing to download SideStore through.":
        "Se GitHub è bloccato dove sei, usa una VPN che sappia anche instradare il tuo traffico: iOS esegue una VPN alla volta, quindi un tunnel solo locale non lascia nulla da cui scaricare SideStore.",

    // MARK: - Install steps

    "Connect the VPN": "Connettere la VPN",
    "Get pairing file": "Ottieni il file di abbinamento",
    "Open the device link": "Aprire il collegamento al dispositivo",
    "Sign in to Apple ID": "Accedere con l'Apple ID",
    "Download %@": "Scaricare %@",
    "Use your imported IPA": "Usa l'IPA importato",
    "Use a custom .ipa instead": "Usa invece un .ipa personalizzato",
    "Pick an .ipa to install.": "Scegli il file .ipa da installare.",
    "Signed with the Apple ID and installed as it is, without a pairing file.": "Firmato con l'Apple ID e installato così com'è, senza file di abbinamento.",
    "Open %@.": "Apri %@.",
    "Sign the app": "Firmare l'app",
    "Finish setup": "Completare la configurazione",

    // MARK: - Pairing tab

    "Pairing file ready": "File di abbinamento pronto",
    "No pairing file": "Nessun file di abbinamento",
    "Pairing file": "File di abbinamento",
    "Pairing file is being generated. Wait for it to finish, then try again.": "Il file di abbinamento è in fase di generazione. Attendi il completamento e riprova.",
    "Pairing…": "Abbinamento…",
    "Regenerate": "Rigenera",
    "Generate pairing file": "Genera il file di abbinamento",
    "Export pairing file": "Esporta il file di abbinamento",
    "Pair in Settings": "Abbina in Impostazioni",
    "Install into an app": "Installa in un'app",
    "Scanning": "Ricerca in corso",
    "Rescan apps": "Cerca di nuovo",
    "Scan installed apps": "Cerca le app installate",
    "%d supported app installed": "%d app compatibile installata",
    "%d supported apps installed": "%d app compatibili installate",
    "No supported apps found": "Nessuna app compatibile trovata",
    "Install an app like SideStore, StikDebug, or Feather first, then rescan.":
        "Installa prima un'app come SideStore, StikDebug o Feather, poi cerca di nuovo.",
    "Install pairing": "Installa l'abbinamento",
    "Pairing file ready. You can export it or install it into an app below.":
        "File di abbinamento pronto. Puoi esportarlo o installarlo in un'app qui sotto.",
    "Pairing file installed into %@.": "File di abbinamento installato in %@.",
    "Install pairing into all apps": "Installa l'abbinamento in tutte le app",
    "Installing into all apps": "Installazione in tutte le app",
    "Pairing file installed into all %d apps.": "File di abbinamento installato in tutte le %d app.",
    "Couldn't write into %@.": "Impossibile scrivere in %@.",
    "The %@ record isn't a plist dictionary.": "Il record %@ non è un dizionario plist.",

    // Importing a pairing file (required below iOS 27, under Advanced from 27)

    "Import pairing file": "Importa il file di abbinamento",
    "How do I make one?": "Come lo creo?",
    "(Optional)": "(Facoltativo)",
    "imported pairing file": "file di abbinamento importato",
    "No pairing file yet — tap “Import pairing file” first.":
        "Nessun file di abbinamento — tocca prima “Importa il file di abbinamento”.",
    "Pairing file missing — import it first.": "File di abbinamento mancante: importalo prima.",
    "%@ isn't a pairing file. Pick the file your computer made — a .mobiledevicepairing or .plist holding this iPhone's pair record.":
        "%@ non è un file di abbinamento. Scegli il file creato dal tuo computer — un .mobiledevicepairing o .plist che contiene il record di abbinamento di questo iPhone.",
    "%@ isn't installed on this iPhone, so there's nowhere to import the certificate.":
        "%@ non è installato su questo iPhone, quindi non c'è modo di importare il certificato.",
    "iOS %@ can't create its own pairing file — that needs iOS %@. Import one made on a computer under “Pairing file”, then try again.":
        "iOS %@ non può creare il proprio file di abbinamento: serve iOS %@. Importane uno creato su un computer in “File di abbinamento”, poi riprova.",

    // MARK: - Pairing service status

    "connected": "connesso",
    "failed: %@": "errore: %@",
    "Pairing is already in progress.": "C'è già un abbinamento in corso.",
    "Local Network permission is off. Enable it in Settings › SideInstaller › Local Network, then try again.":
        "Il permesso Rete locale è disattivato. Attivalo in Impostazioni › SideInstaller › Rete locale, poi riprova.",
    "Pairing produced an empty file. Make sure you approved the pairing request, then try again.":
        "L'abbinamento ha prodotto un file vuoto. Assicurati di aver accettato la richiesta di abbinamento, poi riprova.",

    // MARK: - Certificates tab

    "Revoke this certificate?": "Revocare questo certificato?",
    "Revoke": "Revoca",
    "Revoking": "Revoca in corso",
    "“%@” will be revoked. Apps already signed with it will stop launching on every device. This can't be undone.":
        "“%@” verrà revocato. Le app già firmate con questo certificato smetteranno di aprirsi su tutti i dispositivi. L'operazione non può essere annullata.",
    "Apps signed with this certificate:\n%@": "App firmate con questo certificato:\n%@",
    "Refreshing": "Aggiornamento in corso",
    "Signing in": "Accesso in corso",
    "Refresh": "Aggiorna",
    "Load certificates": "Carica i certificati",
    "%d certificate(s)": "%d certificato/i",
    "No certificates": "Nessun certificato",
    "This Apple ID has no development certificates to revoke.":
        "Questo Apple ID non ha certificati di sviluppo da revocare.",
    "Expired": "Scaduto",
    "Expires %@": "Scade il %@",
    "Unnamed certificate": "Certificato senza nome",
    "This certificate has no serial number, so it can't be revoked.":
        "Questo certificato non ha un numero di serie, quindi non può essere revocato.",

    // Export: the certificate SideInstaller signs with, as a .p12
    "Import to %@": "Importa in %@",
    "Exporting": "Esportazione",

    // MARK: - SideStore's certificate (sidestore://certificate)

    "Use SideStore's certificate": "Usa il certificato di SideStore",
    "Checking the certificate": "Verifica del certificato",
    "SideStore opens and sends back its certificate. SideInstaller then signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideStore si apre e restituisce il suo certificato. Poi SideInstaller firma anche con quello, così con un Apple ID gratuito nessuna delle due app deve revocare quello dell'altra.",
    "Apple won't issue a second signing certificate for this Apple ID. If SideStore made the one it has, SideInstaller can sign with that one too, and nothing is revoked. Revoking it lets the install continue as well — but it can't be undone.":
        "Apple non rilascia un secondo certificato di firma per questo Apple ID. Se quello che c'è l'ha creato SideStore, SideInstaller può firmare anche con quello, senza revocare nulla. Anche revocarlo fa proseguire l'installazione, ma è un'operazione irreversibile.",
    "If SideStore made it, tap “Use SideStore's certificate” above: SideInstaller signs with that one too, and nothing is revoked.":
        "Se l'ha creato SideStore, tocca “Usa il certificato di SideStore” qui sopra: SideInstaller firma anche con quello e non viene revocato nulla.",
    "SideInstaller signs with “%@” from now on. Nothing was revoked, so the apps already signed with it keep working.":
        "D'ora in poi SideInstaller firma con “%@”. Non è stato revocato nulla, quindi le app già firmate con esso continuano a funzionare.",
    "SideInstaller already signs with “%@”.": "SideInstaller firma già con “%@”.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (SideStore may be signed in with a different one). Nothing was changed.":
        "Quel certificato non è di questo Apple ID: è stato revocato, oppure appartiene a un altro Apple ID (forse SideStore ha effettuato l'accesso con un altro). Non è stato modificato nulla.",
    "Couldn't use that certificate: %@": "Impossibile usare quel certificato: %@",
    "SideStore isn't installed on this iPhone, so there's no certificate to get from it.":
        "SideStore non è installato su questo iPhone, quindi non c'è nessun certificato da prendere.",
    "Inside LiveContainer, SideStore can't send its certificate back to SideInstaller, and LiveContainer doesn't hold one yet. In LiveContainer's Settings, tap “Import Certificate From SideStore” (sign in to SideStore first if it has no certificate), then try again here.":
        "Dentro LiveContainer, SideStore non può restituire il suo certificato a SideInstaller, e LiveContainer non ne ha ancora uno. Nelle Settings di LiveContainer tocca “Import Certificate From SideStore” (prima accedi a SideStore se non ha un certificato), poi riprova qui.",
    "The certificate LiveContainer holds for SideStore isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed. If SideStore has made a new one since, tap “Refresh Certificate from SideStore” in LiveContainer's Settings, then try again here.":
        "Il certificato che LiveContainer conserva per SideStore non è di questo Apple ID: è stato revocato, oppure appartiene a un altro Apple ID. Non è stato modificato nulla. Se nel frattempo SideStore ne ha creato uno nuovo, tocca “Refresh Certificate from SideStore” nelle Settings di LiveContainer, poi riprova qui.",
    "SideInstaller takes SideStore's certificate from LiveContainer and signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideInstaller prende il certificato di SideStore da LiveContainer e firma anche con quello, così con un Apple ID gratuito nessuna delle due app deve revocare quello dell'altra.",
    "Sign with this certificate?": "Firmare con questo certificato?",
    "A link sent SideInstaller a signing certificate. Only use it if you asked for one: SideInstaller will sign apps with it from now on, in place of its own. It's used only if it's one of your Apple ID's certificates.":
        "Un link ha inviato a SideInstaller un certificato di firma. Usalo solo se l'hai chiesto tu: d'ora in poi SideInstaller firmerà le app con esso, al posto del proprio. Viene usato solo se è uno dei certificati del tuo Apple ID.",
    "Use it": "Usalo",
    "That link was meant to carry a signing certificate, but what it holds can't be read.":
        "Quel link doveva contenere un certificato di firma, ma il contenuto non si può leggere.",

    // MARK: - Location tab

    "Location spoofing": "Simulazione posizione",
    "Not simulating": "Non in simulazione",
    "Simulated": "Simulata",
    "Pick a place": "Scegli un luogo",
    "Search for a place": "Cerca un luogo",
    "Nothing found for “%@”.": "Nessun risultato per “%@”.",
    "Set location": "Imposta posizione",
    "Setting": "Impostazione",
    "Reset to real location": "Torna alla posizione reale",
    "Location set to %@.": "Posizione impostata su %@.",
    "Location reset. The device is using its own again.":
        "Posizione ripristinata. Il dispositivo usa di nuovo la sua.",
    "That isn't a valid coordinate.": "Quella coordinata non è valida.",
    "Location session closed — set it up again.":
        "La sessione di posizione è chiusa: preparala di nuovo.",
    "Downloading %@ failed (HTTP %d).": "Il download di %@ non è riuscito (HTTP %d).",
    "Couldn't build the download URL for %@.": "Impossibile costruire l'URL di download per %@.",
    "Couldn't build the certificate link.": "Impossibile creare il link del certificato.",

    // Location › saved places and GPX routes.
    "Saved places": "Luoghi salvati",
    "Save this place": "Salva questo luogo",
    "Rename": "Rinomina",
    "Rename place": "Rinomina il luogo",
    "Updated the saved place with that name.": "Il luogo salvato con quel nome è stato aggiornato.",
    "This developer disk image doesn't support this iPhone — it has no build for this model. Wait for a newer disk image.": "Questa immagine disco per sviluppatori non supporta questo iPhone: non contiene una build per questo modello. Attendi un'immagine disco più recente.",
    "Name": "Nome",
    "Show on map": "Mostra sulla mappa",
    "Tap Save under the map to keep the spot under the pin. Tapping a saved place sets it straight away.":
        "Tocca Salva sotto la mappa per tenere il punto sotto la puntina. Toccando un luogo salvato lo imposti subito.",
    "Play a GPX route": "Riproduci un percorso GPX",
    "Import GPX file": "Importa file GPX",
    "Couldn't read %@ as a GPX file.": "Impossibile leggere %@ come file GPX.",
    "Couldn't read %@ as a route. Import a GPX, KML or GeoJSON file, or one with a latitude and longitude on each line.":
        "Impossibile leggere %@ come percorso. Importa un file GPX, KML o GeoJSON, o un file con una latitudine e una longitudine per riga.",
    "%@ has no track, route or waypoints in it.": "%@ non contiene tracce, percorsi o waypoint.",
    "As recorded": "Come registrato",
    "Walk": "A piedi",
    "Cycle": "In bici",
    "Drive": "In auto",
    "Speed": "Velocità",
    "Play route": "Riproduci percorso",
    "Playing route · %d%%": "Percorso in corso · %d%%",
    "Stop here": "Fermati qui",
    "%@ of %@": "%@ di %@",
    "Route finished. The device stays at its last point.":
        "Percorso finito. Il dispositivo resta sull'ultimo punto.",
    "Route stopped. The device stays where it got to.":
        "Percorso fermato. Il dispositivo resta dove è arrivato.",
    "Route playback stopped: %@": "Riproduzione del percorso interrotta: %@",
    // Location › planned routes (OpenStreetMap).
    "Add stop": "Aggiungi tappa",
    "Add as stop": "Aggiungi come tappa",
    "Plan a route": "Pianifica un percorso",
    "Travel by": "Mezzo",
    "Goes along each street at its speed limit, from OpenStreetMap. A street without one mapped gets the usual limit for its kind of road.":
        "Percorre ogni strada al suo limite di velocità, secondo OpenStreetMap. Una strada senza limite mappato prende quello abituale per il suo tipo di strada.",
    "Rides streets and paths a bike can take, at a cycling pace.":
        "Percorre strade e sentieri adatti alla bici, a un ritmo da ciclista.",
    "Walks streets and paths at a walking pace.": "Percorre strade e sentieri a passo d'uomo.",
    "Start where the device is": "Parti da dove si trova il dispositivo",
    "Move the map so the pin is on a place, then tap Add stop. Add as many as you like: the route goes to each in order.":
        "Sposta la mappa in modo che la puntina sia su un luogo, poi tocca Aggiungi tappa. Aggiungine quante vuoi: il percorso passa da ognuna in ordine.",
    "The device's location": "Posizione del dispositivo",
    "Stop %d": "Tappa %d",
    "Clear stops": "Cancella tappe",
    "Move up": "Sposta su",
    "Move down": "Sposta giù",
    "Find route": "Trova percorso",
    "Finding route": "Ricerca del percorso",
    "Add one more stop to plan a route.": "Aggiungi un'altra tappa per pianificare un percorso.",
    "Routes from OpenStreetMap, © OpenStreetMap contributors":
        "Percorsi da OpenStreetMap, © contributori di OpenStreetMap",
    "Speed limits are mapped for all of it.":
        "I limiti di velocità sono mappati su tutto il percorso.",
    "Speed limits are mapped for %d%% of it; the rest is estimated.":
        "I limiti di velocità sono mappati sul %d%% del percorso; il resto è stimato.",
    "Average %@": "Media %@",
    "Speed limit %@": "Limite di velocità %@",
    "No speed limit · going %@": "Nessun limite di velocità · a %@",
    "No limit mapped · going %@": "Nessun limite mappato · a %@",
    "Going %@": "A %@",
    "No street name": "Strada senza nome",
    "Estimated speed limit %@": "Limite di velocità stimato %@",
    "No speed limit": "Nessun limite di velocità",
    "No route found between these stops. Move them onto roads or paths, or travel another way.":
        "Nessun percorso trovato tra queste tappe. Spostale su strade o sentieri, o prova un altro mezzo.",
    "A stop is too far from any road or path. Move it closer and try again.":
        "Una tappa è troppo lontana da qualsiasi strada o sentiero. Avvicinala e riprova.",
    "Too many stops for the route server. Take some out and try again.":
        "Troppe tappe per il server dei percorsi. Togline qualcuna e riprova.",
    "That route is too long for the route server. Make it shorter, or split it up.":
        "Questo percorso è troppo lungo per il server dei percorsi. Accorcialo o dividilo.",
    "The route server is busy. Try again in a minute.":
        "Il server dei percorsi è occupato. Riprova tra un minuto.",

    // MARK: - Entitlements tab

    "Entitlements": "Permessi",
    "Load apps": "Carica le app",
    "%d App ID": "%d App ID",
    "%d App IDs": "%d App ID",
    "No App IDs": "Nessun App ID",
    "This Apple ID hasn't registered any apps yet. Install something with SideInstaller first, then come back.":
        "Questo Apple ID non ha ancora registrato nessuna app. Installane una con SideInstaller, poi torna qui.",
    "Memory and performance": "Memoria e prestazioni",
    "Other free capabilities": "Altre funzionalità gratuite",
    "Recommended": "Consigliati",
    "Select all": "Seleziona tutto",
    "None": "Nessuno",
    "Enable %d selected": "Attiva %d selezionati",
    "Asking Apple": "Richiesta ad Apple",
    "%d of %d enabled": "%d di %d attivati",
    "Install the app again for these to take effect.":
        "Installa di nuovo l'app perché abbiano effetto.",

    // MARK: - Sideloaded apps tab

    "Sideloaded apps": "App sideloadate",
    "Reading the device": "Lettura del dispositivo",

    // Refresh all: signing the installed apps again.
    "iOS %@ isn't supported — SideInstaller needs iOS %@ or later.":
        "iOS %@ non è supportato: SideInstaller richiede iOS %@ o successivo.",
    "An install is already running. Wait for it to finish, then refresh.":
        "C'è già un'installazione in corso. Aspetta che finisca, poi rinnova.",
    "A refresh is already running. Wait for it to finish, then try again.":
        "Un rinnovo è già in corso. Attendi che finisca, poi riprova.",
    "A signing is already running. Wait for it to finish, then try again.":
        "Una firma è già in corso. Attendi che finisca, poi riprova.",
    "Still reading the device. Try again in a moment.":
        "Lettura del dispositivo ancora in corso. Riprova tra un momento.",
    "Load failed. Showing the last loaded list.":
        "Caricamento non riuscito. Viene mostrato l'ultimo elenco caricato.",
    "Skipped: this app stopped being refreshable after the run started. Its IPA may have been deleted.":
        "Ignorata: questa app non era più aggiornabile all'inizio dell'operazione. Il suo IPA potrebbe essere stato eliminato.",
    "Skipped: this app has no team on its signing profile, so it can't be refreshed.":
        "Ignorata: il profilo di firma di questa app non ha un team, quindi non può essere aggiornata.",
    "Revoked, but the certificate list couldn't be refreshed. The list may be out of date until you reload it.":
        "Revocato, ma l'elenco dei certificati non è stato aggiornato. Potrebbe non essere aggiornato fino al prossimo caricamento.",

    "Imported, but the certificate list couldn't be refreshed. The list may be out of date until you reload it.":
        "Importato, ma l'elenco dei certificati non è stato aggiornato. Potrebbe non essere aggiornato fino al prossimo caricamento.",
    "Skipped: refresh stopped.":
        "Ignorato: aggiornamento interrotto.",
    "The pairing wasn't handed over in the newer format. SideStore may ask for the pairing file.":
        "L'abbinamento non è stato trasferito nel nuovo formato. SideStore potrebbe richiedere il file di abbinamento.",
    "The signing certificate wasn't handed over. SideStore may ask to resign itself on first sign-in.":
        "Il certificato di firma non è stato trasferito. SideStore potrebbe richiedere una nuova firma al primo accesso.",
    "Cellular Install (OTA)":
        "Installazione via dati (OTA)",
    "Pairing Install":
        "Installazione con abbinamento",
    "Upload these two files to R2, then install: %@ and %@. Upload via the WebDAV bridge https://r2-webdav.wozofa.workers.dev or the R2 console; .plist as text/xml, .ipa as application/octet-stream. After uploading, tap “Uploaded, Start Install”.":
        "Carica questi due file su R2, poi installa: %@ e %@. Caricali tramite il ponte WebDAV https://r2-webdav.wozofa.workers.dev o la console R2; .plist come text/xml, .ipa come application/octet-stream. Dopo il caricamento, tocca “Già caricato, installa”.",
    "Uploaded, Start Install":
        "Già caricato, installa",
    "After installing, the first launch will say “Untrusted Enterprise Developer”: go to Settings → General → VPN & Device Management to trust the certificate, tap “Allow and Restart”, then open the app again.":
        "Dopo l’installazione, al primo avvio comparirà “Sviluppatore aziendale non attendibile”: vai in Impostazioni → Generali → VPN e gestione dispositivi per autorizzare il certificato, tocca “Consenti e riavvia”, poi riapri l’app.",
    "Cellular install couldn't open the system installer: check the R2 links, or use pairing install instead.":
        "L’installazione via dati non è riuscita ad aprire l’installatore di sistema: controlla i link R2 oppure usa l’installazione con abbinamento.",
    "SideStore's anisette settings weren't set. If its sign-in fails with -80046, turn off On-device Anisette and Auto Rotation and pick “SideStore (New)”.":
        "Le impostazioni anisette di SideStore non sono state applicate. Se l'accesso non riesce con -80046, disattiva Anisette sul dispositivo e la rotazione automatica, e scegli “SideStore (New)”。",
    "Last refresh (its notification couldn't be delivered): %@":
        "Ultimo aggiornamento (notifica non recapitata): %@",
    "Getting ready": "Preparazione",
    "Stopping after this app": "In arresto dopo questa app",
    "Refreshing %@": "Rinnovo di %@",
    "Refreshed. Its seven days start again now.":
        "Rinnovata. I suoi sette giorni ripartono adesso.",
    "Nothing was refreshed.": "Non è stato rinnovato niente.",
    "Refreshed %d of %d apps.": "Rinnovate %d app su %d.",
    "Refresh all apps?": "Rinnovare tutte le app?",
    "Refresh all": "Rinnova tutte",
    "Renew this app": "Rinnova questa app",
    "%d app can be signed again from an IPA already on this iPhone.":
        "%d app può essere firmata di nuovo da un IPA già presente su questo iPhone.",
    "%d apps can be signed again from IPAs already on this iPhone.":
        "%d app possono essere firmate di nuovo da IPA già presenti su questo iPhone.",
    "Reload": "Ricarica",
    "Waiting": "In attesa",
    "In progress": "In corso",
    "Failed": "Non riuscito",
    "%d app here has no IPA in SideInstaller, so it can't be refreshed from this page. Refresh it in whatever installed it, or import its .ipa first.":
        "%d app qui non ha un IPA in SideInstaller, quindi non può essere rinnovata da questa pagina. Rinnovala nell'app che l'ha installata, oppure importa prima il suo .ipa.",
    "%d apps here have no IPA in SideInstaller, so they can't be refreshed from this page. Refresh them in whatever installed them, or import their .ipa first.":
        "%d app qui non hanno un IPA in SideInstaller, quindi non possono essere rinnovate da questa pagina. Rinnovale nell'app che le ha installate, oppure importa prima i loro .ipa.",
    "%d app": "%d app",
    "%d apps": "%d app",
    "%d app needs refreshing": "%d app da rinnovare",
    "%d apps need refreshing": "%d app da rinnovare",
    "No sideloaded apps": "Nessuna app sideloadata",
    "Nothing on this device was installed with a provisioning profile. App Store apps don't expire, so they aren't listed here.":
        "Niente su questo dispositivo è stato installato con un profilo di provisioning. Le app dell'App Store non scadono, quindi non compaiono qui.",
    "No apps were read. Tap Reload to read this iPhone again; pair it and turn on Developer Mode first if nothing shows.":
        "Nessuna app letta. Tocca Ricarica per rileggere questo iPhone; se non compare ancora nulla, abbinalo prima e attiva la modalità sviluppatore.",
    "No matching apps.": "Nessuna app corrispondente.",
    "No matching profile": "Nessun profilo corrispondente",
    "Expires today": "Scade oggi",
    "Expires tomorrow": "Scade domani",
    "Expires in %d days — %@": "Scade tra %d giorni — %@",
    "Expired %@": "Scaduto il %@",
    "Unused profiles": "Profili inutilizzati",
    "Issued to App IDs no installed app is running on.":
        "Rilasciati per App ID su cui non gira nessuna app installata.",
    "Older profiles": "Profili più vecchi",
    "App ID": "App ID",
    "Version": "Versione",
    "Profile name": "Nome del profilo",
    "Team": "Team",
    "Team ID": "ID del team",
    "Issued": "Rilasciato",
    "Profile UUID": "UUID del profilo",
    "Capabilities": "Funzionalità",
    "Wildcard App ID — it covers any bundle id under it, and can't carry app-specific capabilities.":
        "App ID con carattere jolly: copre qualsiasi bundle id sotto di sé e non può contenere funzionalità specifiche di un'app.",
    "The device has no provisioning profile for this App ID. The app may already have stopped launching — install it again to fix that.":
        "Il dispositivo non ha un profilo di provisioning per questo App ID. L'app potrebbe già aver smesso di avviarsi: installala di nuovo per risolvere.",

    // MARK: - Side by Side tool

    // The tool's name is left in English everywhere, as SideStore's is.
    "Side by Side": "Side by Side",
    "Pair with their iPhone": "Abbinarsi al loro iPhone",
    "Install on their iPhone": "Installare sul loro iPhone",
    "The iPhone that paired was this one. Pair from their iPhone's Settings instead. To install on this iPhone, use the Install tab.":
        "L'iPhone che si è abbinato è questo. Abbina dalle Impostazioni del loro iPhone. Per installare su questo iPhone, usa la scheda Installa.",
    "Enter the Apple ID to sign with, and its password.":
        "Inserisci l'Apple ID con cui firmare e la sua password.",
    "Wi-Fi is off. Both iPhones have to be on the same Wi-Fi network for this to work.":
        "Il Wi-Fi è spento. Entrambi gli iPhone devono essere sulla stessa rete Wi-Fi perché funzioni.",
    "The release download wasn't an IPA. GitHub may be returning an error page, so try again in a minute.":
        "Il download della release non era un IPA. GitHub potrebbe restituire una pagina di errore: riprova tra un minuto.",
    "Couldn't download the latest SideInstaller release: %@":
        "Impossibile scaricare l'ultima release di SideInstaller: %@",
    "No SideInstaller IPA downloaded.": "Nessun IPA di SideInstaller scaricato.",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). One has to be revoked first. Use the Certificates tool if this is the Apple ID saved in Settings › Account, or developer.apple.com signed in as it otherwise.":
        "Apple non rilascia un certificato di firma per questo Apple ID: segnala che ne esiste già uno (errore 7460). Bisogna prima revocarne uno: con lo strumento Certificati se questo è l'Apple ID salvato in Impostazioni › Account, altrimenti su developer.apple.com effettuando l'accesso con quell'account.",
    "Apple wouldn't register their iPhone with this Apple ID's developer team, so it won't issue a provisioning profile. %@":
        "Apple non ha registrato il loro iPhone nel team di sviluppo di questo Apple ID, quindi non rilascerà un profilo di provisioning. %@",
    "No pair record for their iPhone.": "Nessun record di abbinamento per il loro iPhone.",
    "The link to their iPhone dropped. Start again.":
        "Il collegamento con il loro iPhone è caduto: ricomincia.",
    "Set up someone else's iPhone": "Configura l'iPhone di un'altra persona",
    "Same Wi-Fi network": "Stessa rete Wi-Fi",
    "Apple ID to sign with": "Apple ID con cui firmare",
    "Waiting for them to pair in Settings…":
        "In attesa che abbinino l'iPhone in Impostazioni…",
    "Waiting for them to enter the code…":
        "In attesa che inseriscano il codice…",
    "Pair their iPhone in Settings":
        "Abbina il loro iPhone in Impostazioni",
    "Their iPhone won't ask by itself. Pairing starts from its Settings.":
        "Il loro iPhone non lo chiederà da solo: l'abbinamento parte dalle sue Impostazioni.",
    "On their iPhone, open Settings › Privacy & Security › Developer Mode.":
        "Sul loro iPhone, apri Impostazioni › Privacy e sicurezza › Modalità sviluppatore.",
    "Tap “Pair with %@”.":
        "Tocca “Abbina a %@”.",
    "Enter their iPhone’s passcode if it asks for it.":
        "Inserisci il codice del loro iPhone se lo chiede.",
    "Type the code that appears here into the prompt on their iPhone.":
        "Scrivi il codice che compare qui nella richiesta sul loro iPhone.",
    "Type this into the prompt on their iPhone.":
        "Scrivi questo codice nella richiesta che compare sul loro iPhone.",
    "SideInstaller is already waiting for an iPhone to pair with it, from the Install tab, the Pairing page, or an earlier attempt here. Finish that pairing, or close and reopen SideInstaller, then try again.":
        "SideInstaller sta già aspettando che un iPhone si abbini: dalla scheda Installa, dalla pagina Abbinamento o da un tentativo precedente qui. Completa quell'abbinamento, oppure chiudi e riapri SideInstaller, poi riprova.",
    "Pairing with their iPhone didn't finish: %@":
        "L'abbinamento con il loro iPhone non è stato completato: %@",
    "Their iPhone at %@ refused the connection. It only accepts one while Developer Mode is on, and iOS asks to confirm Developer Mode again after every restart: on their iPhone, turn it on under Settings › Privacy & Security › Developer Mode, then try again.":
        "Il loro iPhone su %@ ha rifiutato la connessione. La accetta solo con la Modalità sviluppatore attiva, e iOS chiede di confermarla di nuovo dopo ogni riavvio: sul loro iPhone, attivala in Impostazioni › Privacy e sicurezza › Modalità sviluppatore, poi riprova.",
    "Couldn't reach their iPhone at %@. Check that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "Impossibile raggiungere il loro iPhone su %@. Controlla che entrambi gli iPhone siano sulla stessa rete Wi-Fi e che Rete locale sia attiva per SideInstaller nelle Impostazioni di questo iPhone. Le reti ospiti e quelle pubbliche spesso impediscono ai dispositivi di comunicare tra loro.",
    "%d%% downloaded": "%d%% scaricato",
    "%@ downloaded": "%@ scaricati",
    "%d%% uploaded": "%d%% caricato",
    "Start the install": "Avvia l'installazione",
    "Clear their details": "Cancella i loro dati",
    "This iPhone is still paired with theirs. Clearing forgets it.":
        "Questo iPhone è ancora abbinato al loro. Cancellando i dati, l'abbinamento viene rimosso.",
    "On their iPhone: Settings › General › VPN & Device Management.":
        "Sul loro iPhone: Impostazioni › Generali › VPN e gestione dispositivi.",
    "Tap the Apple ID under “Developer App”, then tap Trust.":
        "Tocca l'Apple ID sotto “App dello sviluppatore”, poi tocca Autorizza.",

    // MARK: - Side by Side, step by step

    "Needs LocalDevVPN on their iPhone": "Serve LocalDevVPN sul loro iPhone",
    "Couldn't download %@: %@": "Impossibile scaricare %@: %@",
    "Couldn't find %@ in Downloads. Download it again first.": "Non trovo %@ in Download. Scaricalo di nuovo prima.",
    "The IPA for %@ in Downloads is a different clone. Its bundle ID doesn't match this history entry. Download this clone's IPA first.": "L'IPA di %@ in Download è un altro clone. Il suo bundle ID non corrisponde a questa voce della cronologia. Scarica prima l'IPA di questo clone.",
    "Their iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. They need to delete one, then you can try again.":
        "Il loro iPhone ha già tre app firmate con un Apple ID gratuito, il massimo consentito da iOS, contando anche quelle scadute. Devono eliminarne una, poi puoi riprovare.",
    "%@ is on their iPhone, but its pairing file couldn't be added (%@). Run Side by Side again, or import a pairing file in %@.":
        "%@ è sul loro iPhone, ma non è stato possibile aggiungere il suo file di abbinamento (%@). Esegui di nuovo Side by Side, oppure importa un file di abbinamento in %@.",
    "Get started": "Iniziamo",
    "What should go on their iPhone?": "Cosa vuoi mettere sul loro iPhone?",
    "Pick one. You can come back for another one later.":
        "Scegline una. Potrai tornare per un'altra più tardi.",
    "Which Apple ID signs it?": "Quale Apple ID la firma?",
    "The app is signed with it, and needs it again every 7 days to keep opening. Use the iPhone owner's.":
        "L'app viene firmata con questo Apple ID, e ne ha di nuovo bisogno ogni 7 giorni per continuare ad aprirsi. Usa quello del proprietario dell'iPhone.",
    "Their Apple ID": "Il loro Apple ID",
    "Recommended: they keep their apps signed with it.":
        "Consigliato: lo usano per tenere firmate le loro app.",
    "My Apple ID": "Il mio Apple ID",
    "Only if you'll keep their apps signed yourself: they won't have this Apple ID's password.":
        "Solo se terrai tu firmate le loro app: non avranno la password di questo Apple ID.",
    "Used for this install only, and never saved.":
        "Usato solo per questa installazione, e mai salvato.",
    "Apple may send a code to their devices, so keep their iPhone close.":
        "Apple potrebbe inviare un codice ai loro dispositivi: tieni il loro iPhone a portata di mano.",
    "Get their iPhone ready": "Prepara il loro iPhone",
    "Do this on their iPhone, then start.": "Fai questo sul loro iPhone, poi inizia.",
    "Connect their iPhone to the same Wi-Fi network as this one.":
        "Collega il loro iPhone alla stessa rete Wi-Fi di questo.",
    "Turn on Developer Mode under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "Attiva la Modalità sviluppatore in Impostazioni › Privacy e sicurezza › Modalità sviluppatore, e confermala dopo il riavvio.",
    "Unlock their iPhone and keep it next to this one.":
        "Sblocca il loro iPhone e tienilo accanto a questo.",
    "Installing %@ on their iPhone": "Installazione di %@ sul loro iPhone",
    "Waiting for their iPhone…": "In attesa del loro iPhone…",
    "Looking for their iPhone…": "Ricerca del loro iPhone…",
    "Handing over the pairing file…": "Consegna del file di abbinamento…",
    "Change details": "Modifica i dettagli",
    "%@ is on their iPhone": "%@ è sul loro iPhone",
    "Finish on their iPhone": "Completa sul loro iPhone",
    "This iPhone no longer keeps a pairing with theirs.":
        "Questo iPhone non conserva più un abbinamento con il loro.",
    "Install another app": "Installa un'altra app",
    "Get LocalDevVPN from the App Store and connect it: SideStore works through it.":
        "Scarica LocalDevVPN dall'App Store e connettila: SideStore funziona attraverso di essa.",
    "Open SideStore and sign in with the same Apple ID. Its pairing file is already in place.":
        "Apri SideStore e accedi con lo stesso Apple ID. Il suo file di abbinamento è già al suo posto.",
    "Open LiveContainer, go to its Settings tab, and tap “Import Certificate From SideStore”.":
        "Apri LiveContainer, vai nella sua scheda Settings e tocca “Import Certificate From SideStore”.",

    // MARK: - Settings

    "Settings": "Impostazioni",
    "Done": "Fine",
    "Language": "Lingua",
    "App language": "Lingua dell'app",
    "Sounds": "Suoni",
    "Sound effects": "Effetti sonori",
    "Auto": "Automatica",
    // The Tunnel section: starting LocalDevVPN from here.
    "Tunnel": "Tunnel",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic — the device just isn't listening on its pairing port. That port only opens while Developer Mode is on, and iOS asks for it again after every restart: turn it on under Settings › Privacy & Security › Developer Mode, then try again. If it's already on, pair this iPhone again under “Pairing file”.":
        "Qualcosa su %@:%d ha rifiutato la connessione, quindi il tunnel funziona: è il dispositivo che non è in ascolto sulla sua porta di abbinamento. Quella porta si apre solo con la Modalità sviluppatore attiva, e iOS la richiede di nuovo dopo ogni riavvio: attivala in Impostazioni › Privacy e sicurezza › Modalità sviluppatore, poi riprova. Se è già attiva, abbina di nuovo questo iPhone da “File di abbinamento”.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port: Developer Mode is off. Turn it on under Settings › Privacy & Security › Developer Mode (the iPhone restarts), then try again.":
        "Qualcosa su %@:%d ha rifiutato la connessione, quindi il tunnel funziona, ma questo iPhone non è in ascolto sulla sua porta di abbinamento: la Modalità sviluppatore è disattivata. Attivala in Impostazioni › Privacy e sicurezza › Modalità sviluppatore (l'iPhone si riavvia), poi riprova.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port, although Developer Mode is on. Pair this iPhone again under “Pairing file”, then try again. If it still fails, restart the iPhone.":
        "Qualcosa su %@:%d ha rifiutato la connessione, quindi il tunnel funziona, ma questo iPhone non è in ascolto sulla sua porta di abbinamento, anche se la Modalità sviluppatore è attiva. Abbina di nuovo questo iPhone da “File di abbinamento”, poi riprova. Se non funziona ancora, riavvia l'iPhone.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. Check that LocalDevVPN is the VPN that's on and that Developer Mode is on (Settings › Privacy & Security › Developer Mode), then try again. If it still fails, restart the iPhone.":
        "Qualcosa su %@:%d ha accettato la connessione ma non ha risposto come la porta di abbinamento di questo iPhone, e nessun'altra porta ha risposto come tale. Controlla che la VPN attiva sia LocalDevVPN e che la Modalità sviluppatore sia attiva (Impostazioni › Privacy e sicurezza › Modalità sviluppatore), poi riprova. Se non funziona ancora, riavvia l'iPhone.",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Turn on Airplane Mode, keep LocalDevVPN connected, then try again.":
        "Questo iPhone usa i dati cellulare, e in quel caso iOS tiene chiusa la sua porta di abbinamento, quindi %@:%d ha rifiutato la connessione. Attiva la modalità aereo, lascia LocalDevVPN connesso, poi riprova.",
    "Start LocalDevVPN when needed": "Avvia LocalDevVPN quando serve",
    "Start LocalDevVPN now": "Avvia LocalDevVPN adesso",
    "LocalDevVPN isn't installed. Get it from the App Store, and this can start it for you.":
        "LocalDevVPN non è installata. Scaricala dall'App Store e SideInstaller potrà avviarla per te.",
    "When on, operations that need the tunnel try the built-in tunnel first and start LocalDevVPN when needed. When off, LocalDevVPN is never started automatically; the built-in tunnel still starts on demand, and the manual pill switch is unaffected.":
        "Se attivo, le operazioni che necessitano del tunnel provano prima il tunnel integrato e avviano LocalDevVPN quando serve. Se disattivo, LocalDevVPN non viene mai avviato automaticamente; il tunnel integrato si avvia comunque su richiesta e l'interruttore manuale (pill) non cambia.",

    "imported": "importato",
    "Downloaded %@": "Scaricato il %@",
    "Added %@": "Aggiunto %@",
    "Delete": "Elimina",
    "Couldn't delete %@: %@": "Impossibile eliminare %@: %@",
    "Server": "Server",
    "Custom…": "Personalizzato…",
    "Server URL": "URL del server",
    "Anisette Server": "Server Anisette",
    "Starts with %@": "Parte da %@",
    "Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let SideInstaller try the others when one fails.":
        "È stato provato solo il server scelto in Impostazioni › Server Anisette. Scegli Automatica lì perché SideInstaller provi gli altri quando uno non funziona.",
    "Device IP": "IP del dispositivo",
    "Advanced": "Avanzate",
    "Clear": "Cancella",
    "Clear install history?": "Cancellare la cronologia di installazione?",
    "Activity Log (%d)": "Registro attività (%d)",
    "没有匹配的日志。": "Nessun registro corrispondente.",
    "Verbose logging": "Registrazione dettagliata",
    "Adds the messages exchanged with iOS to the log, for tracking down a connection problem. Leave it off otherwise, as they quickly fill the log.":
        "Aggiunge al registro i messaggi scambiati con iOS, per individuare un problema di connessione. Altrimenti lasciala disattivata, perché riempiono in fretta il registro.",

    // Settings › Developer Mode: AMFI requests over the device link.
    "Developer Mode": "Modalità sviluppatore",
    "Developer disk image": "Immagine disco sviluppatore",
    "Downloaded": "Scaricata",
    "Not downloaded": "Non scaricata",
    "Re-download": "Scarica di nuovo",
    "Show Developer Mode in Settings": "Mostra Modalità sviluppatore in Impostazioni",
    "Turn on Developer Mode": "Attiva Modalità sviluppatore",
    "Asking this iPhone…": "Chiedo a questo iPhone…",
    "Turn on Developer Mode?": "Attivare la Modalità sviluppatore?",
    "Turn On and Restart": "Attiva e riavvia",
    "This iPhone restarts right away. Once you unlock it, tap Turn On in the alert that appears. iOS allows this only while the iPhone has no passcode.":
        "Questo iPhone si riavvia subito. Dopo averlo sbloccato, tocca Attiva nell'avviso che compare. iOS lo consente solo se l'iPhone non ha un codice.",
    "Developer Mode is already on.": "La Modalità sviluppatore è già attiva.",
    "Developer Mode now shows under Settings › Privacy & Security, near the bottom. Turn it on there, and iOS restarts to finish.":
        "La Modalità sviluppatore ora compare in Impostazioni › Privacy e sicurezza, verso il fondo. Attivala lì e iOS si riavvia per completare.",
    "Developer Mode is set to turn on, and this iPhone restarts now. Once you unlock it, tap Turn On.":
        "La Modalità sviluppatore sta per attivarsi e questo iPhone si riavvia ora. Dopo averlo sbloccato, tocca Attiva.",
    "An install is already running. Wait for it to finish, then try again.":
        "C'è già un'installazione in corso. Aspetta che finisca, poi riprova.",
    "An import is already running. Wait for it to finish, then try again.": "È già in corso un'importazione. Attendi che finisca e riprova.",
    "%@ will be signed again with the Apple ID that signed it and installed over the copy on this device. It keeps its data, and its seven days start over.": "%@ verrà firmata di nuovo con l'ID Apple che l'ha firmata e installata sopra la copia presente su questo dispositivo. Mantiene i suoi dati e i suoi sette giorni ripartono da capo.",
    "%d apps will be signed again, each with the Apple ID that signed it, and installed over the copies on this device. They keep their data, and their seven days start over.": "%d app verranno firmate di nuovo, ciascuna con l'ID Apple che l'ha firmata, e installate sopra le copie presenti su questo dispositivo. Mantengono i loro dati e i loro sette giorni ripartono da capo.",
    "%d app here is signed under a team that matches no saved Apple ID, so it is left out. Switch to the Apple ID that signed it and sign in once, then reload, and it will join the list. Enterprise-signed apps stay excluded.": "%d app qui è firmata da un team che non corrisponde a nessun ID Apple salvato, quindi è esclusa. Passa all'ID Apple che l'ha firmata, accedi una volta, poi ricarica, e verrà inclusa nell'elenco. Le app firmate con certificato aziendale restano escluse.",
    "%d apps here are signed under teams that match no saved Apple ID, so they are left out. Switch to the Apple ID that signed them and sign in once, then reload, and they will join the list. Enterprise-signed apps stay excluded.": "%d app qui sono firmate da team che non corrispondono a nessun ID Apple salvato, quindi sono escluse. Passa all'ID Apple che le ha firmate, accedi una volta, poi ricarica, e verranno incluse nell'elenco. Le app firmate con certificato aziendale restano escluse.",
    "These apps were signed under %d Apple IDs, so each group is signed with its own Apple ID.": "Queste app sono state firmate con %d ID Apple, quindi ogni gruppo viene firmato con il proprio ID Apple.",
    "Couldn't sign in as %@ (%@). Switch to that account and refresh again.": "Impossibile accedere come %@ (%@). Passa a quell'account e riprova.",
    "Skipped: no saved Apple ID matches this app's team (%@). Switch to that account and refresh again.": "Ignorata: nessun ID Apple salvato corrisponde al team di questa app (%@). Passa a quell'account e riprova.",
    "Skipped: signed in as %@, but this app's team is %@. Switch to that account and refresh again.": "Ignorata: hai effettuato l'accesso come %@, ma il team di questa app è %@. Passa a quell'account e riprova.",
    "Refreshing %@ as %@": "Rinnovo di %@ come %@",
    "Invalid device IP": "Indirizzo IP del dispositivo non valido",
    "The address was invalid, reset to 10.7.0.1.": "L'indirizzo non era valido, è stato reimpostato su 10.7.0.1.",
    "Bundle Identifier": "Identificatore bundle",
    "rpath": "rpath",
    "iOS turns Developer Mode on from here only while this iPhone has no passcode. Tap “Show Developer Mode in Settings” and turn it on there instead.":
        "iOS attiva la Modalità sviluppatore da qui solo se questo iPhone non ha un codice. Tocca “Mostra Modalità sviluppatore in Impostazioni” e attivala lì.",
    "This iPhone didn't take the Developer Mode request: %@":
        "Questo iPhone non ha accettato la richiesta per la Modalità sviluppatore: %@",

    // MARK: - Release channels & downloads

    "Stable": "Stabile",
    "Nightly": "Nightly",

    // Version picker (Advanced)

    "%@ version": "Versione di %@",
    "Latest": "Più recente",
    "Latest (%@)": "Più recente (%@)",
    "Couldn't load the other versions: %@": "Impossibile caricare le altre versioni: %@",
    "Try again": "Riprova",
    // 0.9.185: P0-2 error popup, P0-4 quota row, P0-5 capabilities ok, P0-6 log errors.
    "查看日志": "Visualizza registro",
    "免费名额：已装 %d/3": "Slot gratuiti: %d/3 installate",
    "App ID：已用 %d/%d": "ID app: %d/%d usati",
    "免费证书都支持": "Il certificato gratuito copre tutto",
    "错误 (%d)": "Errori (%d)",
    "Retry failed items": "Riprova gli elementi non riusciti",
    // 0.9.186: P1-1 preflight checklist + P1-2 account/team picker, P1-3 cert groups, P1-4 refresh next step, P1-5 background 2FA notice.
    "安装前检查": "Controlli pre-installazione",
    "去设置": "Vai alle Impostazioni",
    "去连 LocalDevVPN": "Connetti LocalDevVPN",
    "签名账号": "Account di firma",
    "换团队": "Cambia team",
    "首次登录时选择": "Da scegliere al primo accesso",
    "当前签名账号": "Account di firma attuale",
    "点一下切换签名账号": "Tocca per cambiare account di firma",
    "续签需要验证码": "Serve un codice di verifica per il rinnovo",
    "自动续签需要输入 Apple ID 验证码。打开 SideInstaller 输入验证码，续签会继续。": "Il rinnovo automatico richiede il codice di verifica dell'ID Apple. Apri SideInstaller, inserisci il codice e il rinnovo continuerà.",
    "重新登录": "Accedi di nuovo",
    "去证书页看": "Vai alla pagina dei certificati",

    "couldn't find the IPA in the %@ %@ release":
        "impossibile trovare l'IPA nella release %@ di %@",
    "%@ has no %@ release right now": "%@ al momento non ha nessuna release %@",
    "bad asset URL": "URL della risorsa non valido",
    "GitHub is rate-limiting this network — it isn't blocked, and the limit clears itself. Try again %@.":
        "GitHub sta limitando le richieste da questa rete — non è bloccato, e il limite si azzera da solo. Riprova %@.",
    "GitHub isn't serving %@ right now — the repository has been taken down, moved or made private, so there's nothing to download. Nothing is wrong with this iPhone or its network.":
        "GitHub al momento non rende disponibile %@ — il repository è stato rimosso, spostato o reso privato, quindi non c'è nulla da scaricare. Questo iPhone e la sua rete non hanno nessun problema.",
    "couldn't reach GitHub: %@": "impossibile raggiungere GitHub: %@",
    "GitHub's answer wasn't release information (%@) — something on this network may have replaced it.":
        "la risposta di GitHub non conteneva le informazioni sulla release (%@) — qualcosa su questa rete potrebbe averla sostituita.",
    "what downloaded as %@ isn't an IPA — something on this network returned a page instead, or the transfer stopped partway.":
        "ciò che è stato scaricato come %@ non è un IPA — qualcosa su questa rete ha restituito una pagina, oppure il trasferimento si è interrotto.",
    "that link answered HTTP %d — it isn't a direct download, or it needs a sign-in.":
        "quel link ha risposto HTTP %d — non è un download diretto, oppure richiede l'accesso.",
    "GitHub has no build of %@'s %@ branch to download right now.":
        "Al momento GitHub non ha build del ramo %2$@ di %1$@ da scaricare.",
    "couldn't download %@ through nightly.link, which passes on GitHub's builds: %@":
        "impossibile scaricare %@ tramite nightly.link, che inoltra le build di GitHub: %@",
    "the %@ build that arrived isn't the file GitHub recorded, so it isn't installed. Try again later.":
        "la build di %@ arrivata non è il file registrato da GitHub, quindi non viene installata. Riprova più tardi.",

    // MARK: - Engine failures

    "Two-factor verification was cancelled.":
        "La verifica a due fattori è stata annullata.",
    "Incorrect Apple ID or password. Check your Apple Account email and password, then try again.":
        "Apple ID o password non corretti. Controlla l'email e la password del tuo Apple Account e riprova.",
    "Apple ID sign-in failed on %@. Error: %@":
        "Accesso con l'Apple ID non riuscito su %@. Errore: %@",
    "Apple ID sign-in failed on %@. Error via %@: %@":
        "Accesso con l'Apple ID non riuscito su %@. Errore tramite %@: %@",
    "Apple's sign-in server refused the request (HTTP 503). It isn't your password or the anisette server, so trying more servers won't help. Try again later, or update SideInstaller.":
        "Il server di accesso di Apple ha rifiutato la richiesta (HTTP 503). Non dipende dalla password né dal server anisette, quindi provare altri server non serve. Riprova più tardi o aggiorna SideInstaller.",
    "“%@” makes its anisette data with Apple's Android library, and Apple now refuses to finish signing in through those servers (error -80046), after your password and code. In Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "“%@” crea i dati anisette con la libreria Android di Apple, e ora Apple si rifiuta di completare l'accesso tramite quei server (errore -80046), dopo la password e il codice. In Impostazioni › Server Anisette, scegli Automatica o un server Mac come “SideStore (New)”.",
    "Apple refused to finish signing in (error -80046), even through a Mac anisette server, the kind it still accepted. Try again later, or check for a SideInstaller update.":
        "Apple si è rifiutata di completare l'accesso (errore -80046), anche tramite un server anisette Mac, il tipo che ancora accettava. Riprova più tardi o controlla se c'è un aggiornamento di SideInstaller.",
    "Apple refused to finish signing in through “%@” (error -80046). It now only accepts sign-ins through anisette servers on its macOS library: in Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "Apple si è rifiutata di completare l'accesso tramite “%@” (errore -80046). Ora accetta solo accessi tramite server anisette con la sua libreria macOS: in Impostazioni › Server Anisette, scegli Automatica o un server Mac come “SideStore (New)”.",
    "Apple won't send a code by text or call to this sign-in, so it was sent to your Apple devices.":
        "Apple non invia codici tramite SMS o chiamata per questo accesso, quindi è stato inviato ai tuoi dispositivi Apple.",
    "Apple didn't confirm sending a code to your Apple devices. If one arrived, enter it; if not, try another way.":
        "Apple non ha confermato l'invio di un codice ai tuoi dispositivi Apple. Se ne è arrivato uno, inseriscilo; altrimenti prova in un altro modo.",
    "SideInstaller can't reach Apple's sign-in server (gsa.apple.com), though this iPhone has an internet connection. Something is blocking it: a firewall, a DNS filter or ad blocker, Screen Time content restrictions, or another VPN app. Turn it off or try another network, then try again.":
        "SideInstaller non riesce a raggiungere il server di accesso di Apple (gsa.apple.com), anche se questo iPhone è connesso a internet. Qualcosa lo sta bloccando: un firewall, un filtro DNS o un ad blocker, le restrizioni dei contenuti di Tempo di utilizzo o un’altra app VPN. Disattivalo o prova un’altra rete, poi riprova.",
    "SideInstaller can't reach Apple: Cellular Data is turned off for it. Turn SideInstaller on in Settings › Cellular, or join a Wi-Fi network with internet access, then try again.":
        "SideInstaller non riesce a raggiungere Apple: i dati cellulare sono disattivati per l’app. Attiva SideInstaller in Impostazioni › Cellulare, oppure connettiti a una rete Wi-Fi con accesso a internet, poi riprova.",
    "SideInstaller can't reach Apple: iOS isn't letting it use Wi-Fi. In Settings › Apps › SideInstaller › Wireless Data, choose WLAN & Cellular Data, then try again.":
        "SideInstaller non riesce a raggiungere Apple: iOS non gli permette di usare il Wi-Fi. In Impostazioni › App › SideInstaller › Dati wireless, scegli «WLAN e dati cellulare», poi riprova.",
    "SideInstaller can't reach Apple: a VPN set to carry all traffic is disconnected, so iOS is holding traffic back. Reconnect it, or turn off its kill switch or Connect On Demand, then try again.":
        "SideInstaller non riesce a raggiungere Apple: una VPN impostata per far passare tutto il traffico è disconnessa, quindi iOS trattiene il traffico. Riconnettila, oppure disattiva il suo kill switch o la connessione su richiesta, poi riprova.",
    "SideInstaller can't reach Apple: this iPhone has no internet connection. Connect to Wi-Fi or turn on cellular data, then try again.":
        "SideInstaller non riesce a raggiungere Apple: questo iPhone non è connesso a internet. Connettiti a una rete Wi-Fi o attiva i dati cellulare, poi riprova.",
    "Apple is temporarily limiting sign-ins for this Apple ID or network (HTTP 429). Trying other servers won't help, and every attempt can extend the wait, so leave it a while before signing in again.":
        "Apple sta limitando temporaneamente gli accessi per questo Apple ID o questa rete (HTTP 429). Provare altri server non serve e ogni tentativo può allungare l'attesa, quindi lascia passare un po' di tempo prima di accedere di nuovo.",
    "If you're sure the password is right, Apple may be limiting sign-in attempts: wait a while before trying again.":
        "Se sei sicuro che la password sia corretta, Apple potrebbe star limitando i tentativi di accesso: aspetta un po' prima di riprovare.",
    "Apple has locked this Apple Account for security reasons (error -20209), so every sign-in fails until it's unlocked. Reset its password at iforgot.apple.com, then sign in again with the new password.":
        "Apple ha bloccato questo Apple Account per motivi di sicurezza (errore -20209), quindi ogni accesso non riesce finché non viene sbloccato. Reimposta la password su iforgot.apple.com, poi accedi di nuovo con la nuova password.",
    "the anisette server": "il server anisette",
    "all %d anisette servers": "tutti e %d i server anisette",
    "%d anisette servers (%d skipped)": "%d server anisette (%d saltati)",
    "Not signed in.": "Accesso non effettuato.",
    "No SideStore IPA downloaded.": "Nessun IPA di SideStore scaricato.",
    "Signing failed: %@": "Firma non riuscita: %@",
    "No signed bundle to install.": "Nessun pacchetto firmato da installare.",
    "Device link dropped — reconnect.":
        "Collegamento al dispositivo perso: riconnettilo.",
    "Pairing didn't finish — no pairing file yet.":
        "L'abbinamento non è stato completato: non c'è ancora un file di abbinamento.",
    "Pairing file missing — pairing must run first.":
        "Manca il file di abbinamento: prima bisogna eseguire l'abbinamento.",
    "Pairing file missing — generate it first.":
        "Manca il file di abbinamento: generalo prima.",
    "No pairing file yet — tap “Generate pairing file” first.":
        "Non c'è ancora un file di abbinamento: tocca prima “Genera il file di abbinamento”.",
    "%@ isn't installed yet — install must run first.":
        "%@ non è ancora installato: prima bisogna installarlo.",
    "%@ isn't a valid IPA — the download it came from probably returned an error page, or the copy stopped partway. Replace it and tap Install again.":
        "%@ non è un IPA valido: probabilmente il download ha restituito una pagina di errore, oppure la copia si è interrotta a metà. Sostituiscilo e tocca Installa di nuovo.",
    "%@ isn't an IPA. Pick the .ipa file itself — if it looks right, the download may have saved an error page instead, or stopped partway.":
        "%@ non è un IPA. Scegli il file .ipa vero e proprio: se sembra giusto, forse il download ha salvato una pagina di errore o si è interrotto a metà.",
    "No IPA imported yet. Tap “Import .ipa” and pick one.":
        "Non hai ancora importato nessun IPA. Tocca “Importa .ipa” e scegline uno.",
    "No IPA on this iPhone":
        "Nessun IPA corrispondente su questo iPhone",
    "Couldn't import %@: %@": "Impossibile importare %@: %@",
    "That isn't a link SideInstaller can download. Paste the whole https:// address the .ipa downloads from.":
        "SideInstaller non può scaricare quel link. Incolla l'indirizzo https:// completo da cui si scarica l'.ipa.",
    "That link didn't return an IPA. It has to download the file itself — a page that only links to the .ipa, or one that asks you to sign in first, arrives here as a web page.":
        "Quel link non ha restituito un IPA. Deve scaricare il file direttamente: una pagina che si limita a linkare l'.ipa, o che prima chiede di accedere, qui arriva come pagina web.",
    "Couldn't download that link: %@": "Impossibile scaricare quel link: %@",
    "there's nothing to download for a custom IPA — import one first":
        "non c'è nulla da scaricare per un IPA personalizzato: importalo prima",
    "your app": "la tua app",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists, or that a request for one is still pending (error 7460). SideInstaller couldn't reuse the certificate that's already there, so it stopped instead of replacing it. See the steps above.":
        "Apple non rilascia un certificato di firma per questo Apple ID: segnala che ne esiste già uno, o che una richiesta è ancora in sospeso (errore 7460). SideInstaller non è riuscito a riutilizzare il certificato già presente, quindi si è fermato invece di sostituirlo. Vedi i passaggi qui sopra.",
    " (UDID %@)": " (UDID %@)",
    "Couldn't register this iPhone%@ with your Apple ID's developer team, so Apple won't issue a provisioning profile. %@ — see the steps above.":
        "Non è stato possibile registrare questo iPhone%@ nel team di sviluppo del tuo Apple ID, quindi Apple non rilascerà un profilo di provisioning. %@ — vedi i passaggi qui sopra.",
    "Connect to Wi-Fi": "Connettiti al Wi-Fi",
    "Open Settings › Wi-Fi and join a network.": "Apri Impostazioni › Wi-Fi e collegati a una rete.",
    "Then come back here — this continues automatically.":
        "Poi torna qui: il processo va avanti da solo.",
    "Tap Connect so the toggle turns on.": "Tocca Connect per far scattare l'interruttore.",
    "Get LocalDevVPN": "Scarica LocalDevVPN",
    "Import an .ipa first": "Importa prima un .ipa",
    "Tap “Import .ipa” above and pick the file — it can live anywhere the Files app can reach, including iCloud Drive or a USB drive.":
        "Tocca “Importa .ipa” qui sopra e scegli il file: può trovarsi ovunque arrivi l'app File, iCloud Drive o una chiavetta USB compresi.",
    "Or paste a direct download link under that button, and SideInstaller fetches the .ipa itself.":
        "Oppure incolla un link di download diretto sotto quel pulsante: SideInstaller scarica l'.ipa da sé.",
    "Or open the Files app, press and hold the .ipa, tap Share, and pick SideInstaller — that hands the file over without the picker.":
        "Oppure apri l'app File, tieni premuto l'.ipa, tocca Condividi e scegli SideInstaller: così il file arriva senza passare dal selettore.",
    "Or copy it into Files › On My iPhone › SideInstaller, where SideInstaller also finds it.":
        "Oppure copialo in File › Sul mio iPhone › SideInstaller, dove SideInstaller lo trova comunque.",
    "This is the way in where GitHub is blocked: fetch the IPA on any device, bring it over, and install it here.":
        "È la strada da seguire dove GitHub è bloccato: procurati l'IPA su un dispositivo qualsiasi, portalo qui e installalo.",
    "Bring the .ipa yourself": "Procurati tu l'.ipa",
    "%@ can't be downloaded while its GitHub repository is offline. The other apps still install as usual.":
        "%@ non si può scaricare finché il suo repository GitHub è offline. Le altre app si installano come sempre.",
    "To install it anyway, get its .ipa from somewhere you trust, name it %@, and copy it into Files › On My iPhone › SideInstaller.":
        "Per installarlo comunque, procurati il suo .ipa da una fonte di cui ti fidi, chiamalo %@ e copialo in File › Sul mio iPhone › SideInstaller.",
    "Then tap Install again — SideInstaller uses your file instead of downloading one.":
        "Poi tocca di nuovo Installa — SideInstaller usa il tuo file invece di scaricarne uno.",
    "If you reach GitHub through a VPN or proxy app, turn off LocalDevVPN and turn that one on: iOS runs only one VPN at a time.":
        "Se raggiungi GitHub tramite un'app VPN o proxy, disattiva LocalDevVPN e attiva quella: iOS esegue una sola VPN alla volta.",
    "Tap “Get the .ipa” below and save the file, or download it on another device and bring it over.":
        "Tocca “Ottieni l'.ipa” qui sotto e salva il file, oppure scaricalo su un altro dispositivo e portalo qui.",
    "Back in SideInstaller, pick Custom .ipa under Install, tap “Import .ipa” and choose the file. SideInstaller recognizes %@ and sets it up just like its own download.":
        "Di nuovo in SideInstaller, scegli IPA personalizzato sotto Installa, tocca “Importa .ipa” e scegli il file. SideInstaller riconosce %@ e lo configura proprio come se l'avesse scaricato da sé.",
    "Turn LocalDevVPN back on, then tap Install.":
        "Riattiva LocalDevVPN, poi tocca Installa.",
    "Get the .ipa": "Ottieni l'.ipa",
    "Pair this iPhone in Settings": "Abbina questo iPhone in Impostazioni",
    "Open the Settings app, then go to Privacy & Security › Developer Mode.":
        "Apri l'app Impostazioni, poi vai in Privacy e sicurezza › Modalità sviluppatore.",
    "Tap “Pair with SideInstaller”.": "Tocca “Abbina a SideInstaller”.",
    "Enter your iPhone’s passcode if it asks for it.":
        "Inserisci il codice del tuo iPhone se te lo chiede.",
    "Come back to SideInstaller, read the code it shows you, then type that same code into the prompt in Settings.":
        "Torna in SideInstaller, leggi il codice che ti mostra e scrivi lo stesso codice nella richiesta in Impostazioni.",
    "Type the code that appears at the top of the screen into the prompt in Settings. If none appears, come back to SideInstaller to read it.":
        "Scrivi il codice che compare in alto sullo schermo nella richiesta in Impostazioni. Se non compare, torna in SideInstaller per leggerlo.",
    "Allow notifications when SideInstaller asks: that's how the pairing code reaches you in Settings.":
        "Consenti le notifiche quando SideInstaller lo chiede: è così che il codice di abbinamento ti arriva in Impostazioni.",

    // The pairing Live Activity
    "Privacy & Security › Developer Mode › Pair with SideInstaller":
        "Privacy e sicurezza › Modalità sviluppatore › Abbina a SideInstaller",
    "Paired": "Abbinato",
    "Tap to return to SideInstaller.": "Tocca per tornare in SideInstaller.",

    // The install's progress outside the app
    "Installing %@": "Installazione di %@",
    "Paused": "In pausa",
    "Ignore this version": "Ignora questa versione",
    "已忽略的更新": "Aggiornamenti ignorati",
    "没有已忽略的更新。": "Nessun aggiornamento ignorato.",
    "所有已忽略的版本都将重新提示更新。": "Tutte le versioni ignorate proporranno di nuovo gli aggiornamenti.",
    "Pause": "Metti in pausa",
    "Pause all": "Metti in pausa tutto",
    "Resume": "Riprendi",
    "Resume all": "Riprendi tutto",
    "Open": "Apri",
    "Open SideInstaller to finish the install.":
        "Apri SideInstaller per completare l'installazione.",
    "Check the App IDs it needs, then tap Install.":
        "Controlla gli App ID che servono, poi tocca Installa.",
    "Tap Trust": "Tocca Autorizza",
    "Unlock this iPhone and tap Trust when it asks.":
        "Sblocca questo iPhone e tocca Autorizza quando te lo chiede.",

    "A signing certificate already exists": "Esiste già un certificato di firma",
    "Apple returned error 7460: this Apple ID already has an iOS development certificate, or a request for one is still pending.":
        "Apple ha restituito l'errore 7460: questo Apple ID ha già un certificato di sviluppo iOS, oppure una richiesta è ancora in sospeso.",
    "SideInstaller couldn't reuse it. That happens when the certificate was issued somewhere else — AltStore, SideStore, Sideloadly or Xcode on another device — so the private key it needs isn't on this iPhone.":
        "SideInstaller non è riuscito a riutilizzarlo. Succede quando il certificato è stato rilasciato altrove — AltStore, SideStore, Sideloadly o Xcode su un altro dispositivo — quindi la chiave privata che serve non è su questo iPhone.",
    "Use “Revoke and retry” above, or open Certificates in the Tools tab, tap “Load certificates”, and revoke it there.":
        "Usa “Revoca e riprova” qui sopra, oppure apri Certificati nella scheda Strumenti, tocca “Carica i certificati” e revocalo da lì.",
    "Revoking is permanent: every app already signed with that certificate stops launching, on every device.":
        "La revoca è definitiva: tutte le app già firmate con quel certificato smettono di aprirsi, su qualsiasi dispositivo.",
    "Alternatively, sign in with a different (or spare) Apple ID above, then tap Install again.":
        "In alternativa, accedi qui sopra con un altro Apple ID (o uno di riserva) e tocca di nuovo Installa.",

    // MARK: - Guide cards

    // Guide: reset a locked Apple Account

    "Reset your Apple Account password": "Reimposta la password del tuo Apple Account",
    "Apple has locked this Apple Account for security reasons, often after too many sign-in attempts. Every sign-in fails until it's unlocked, so tapping Install again won't help yet.":
        "Apple ha bloccato questo Apple Account per motivi di sicurezza, spesso dopo troppi tentativi di accesso. Ogni accesso non riesce finché non viene sbloccato, quindi per ora toccare di nuovo Installa non serve.",
    "Open iForgot, enter this Apple Account's email, and follow Apple's steps to unlock it and reset its password.":
        "Apri iForgot, inserisci l'email di questo Apple Account e segui i passaggi di Apple per sbloccarlo e reimpostarne la password.",
    "Back in SideInstaller, open Settings › Account, swipe left on this Apple ID, tap Edit, and enter the new password.":
        "Tornato in SideInstaller, apri Impostazioni › Account, scorri verso sinistra su questo Apple ID, tocca Modifica e inserisci la nuova password.",
    "Then tap Install again.": "Poi tocca di nuovo Installa.",
    "Open iForgot": "Apri iForgot",
    "Apple won't let this Apple Account use developer services because of its owner's age (error 1102). Sign in with an adult's Apple Account instead.":
        "Apple non permette a questo Apple Account di usare i servizi per sviluppatori a causa dell'età del titolare (errore 1102). Accedi invece con l'Apple Account di un adulto.",
    "This Apple ID has no App IDs left (error 9120). A free Apple ID can register 10 a week, and each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "Questo Apple ID non ha più App ID disponibili (errore 9120). Un Apple ID gratuito può registrarne 10 a settimana e ognuno conta per 7 giorni, quindi aspetta che alcuni scadano oppure accedi con un altro Apple ID.",
    "This iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. Delete one of them, then try again.":
        "Questo iPhone ha già tre app firmate con un Apple ID gratuito, il massimo consentito da iOS, comprese quelle scadute. Eliminane una, poi riprova.",
    "This Apple Account can't sign apps":
        "Questo Apple Account non può firmare app",
    "Apple only lets adults use the developer services SideInstaller signs apps with, and it reports that this Apple Account belongs to someone younger (error 1102).":
        "Apple consente solo agli adulti di usare i servizi per sviluppatori con cui SideInstaller firma le app, e segnala che questo Apple Account appartiene a una persona più giovane (errore 1102).",
    "Sign in with an adult's Apple Account instead: open Settings › Account and add it there.":
        "Accedi invece con l'Apple Account di un adulto: apri Impostazioni › Account e aggiungilo lì.",
    "Apple won't let this Apple Account use developer services until its email address is verified (error 2160). Verify it at account.apple.com, then try again.":
        "Apple non permette a questo Apple Account di usare i servizi per sviluppatori finché il suo indirizzo email non è verificato (errore 2160). Verificalo su account.apple.com, poi riprova.",
    "Verify your Apple Account's email":
        "Verifica l'email del tuo Apple Account",
    "Apple won't let this Apple Account sign apps until its email address is verified (error 2160). Signing in again or through another anisette server won't change that.":
        "Apple non permette a questo Apple Account di firmare app finché il suo indirizzo email non è verificato (errore 2160). Accedere di nuovo o passare per un altro server anisette non cambia nulla.",
    "Sign in at account.apple.com with this Apple Account and verify its email address when Apple asks. Apple sends the code or link to that address, so check its spam folder too.":
        "Accedi a account.apple.com con questo Apple Account e verifica l'indirizzo email quando Apple te lo chiede. Apple invia il codice o il link a quell'indirizzo, quindi controlla anche la cartella spam.",
    "Open Apple Account":
        "Apri Apple Account",
    "No App IDs left this week": "App ID esauriti per questa settimana",
    "They can't be deleted sooner. Wait until some expire, then tap Install again.":
        "Non si possono eliminare prima. Aspetta che alcuni scadano, poi tocca di nuovo Installa.",
    "Or sign in with a different (or spare) Apple ID in Settings › Account, then tap Install again.":
        "Oppure accedi con un altro Apple ID (o uno di riserva) in Impostazioni › Account, poi tocca di nuovo Installa.",
    "Three sideloaded apps already": "Già tre app sideloadate",
    "iOS allows three apps signed with a free Apple ID on an iPhone at a time, and it refused a fourth.":
        "iOS consente tre app firmate con un Apple ID gratuito su un iPhone alla volta, e ne ha rifiutata una quarta.",
    "Expired apps count too. Delete one you no longer need from the Home Screen.":
        "Contano anche le app scadute. Elimina dalla schermata Home una che non ti serve più.",

    // Guide: import a pairing file

    "Import a pairing file": "Importa un file di abbinamento",
    "iOS %@ is the first version an iPhone can pair with itself on. On this one the pairing file has to be made on a computer.":
        "iOS %@ è la prima versione in cui un iPhone può abbinarsi da solo. Su questo il file di abbinamento va creato su un computer.",
    "On a Mac, Windows PC or Linux box, plug this iPhone in, trust the computer, and run jitterbugpair (or “pymobiledevice3 lockdown pair”).":
        "Su un Mac, un PC Windows o Linux, collega questo iPhone, autorizza il computer ed esegui jitterbugpair (oppure “pymobiledevice3 lockdown pair”).",
    "Send the file it writes — a .mobiledevicepairing or .plist — to this iPhone, by AirDrop, iCloud Drive or a cable.":
        "Invia il file che ottieni — un .mobiledevicepairing o .plist — a questo iPhone, con AirDrop, iCloud Drive o un cavo.",
    "Come back here, tap “Import pairing file”, and pick it. Everything after that works as it does on iOS %@.":
        "Torna qui, tocca “Importa il file di abbinamento” e scegli il file. Da lì in poi funziona tutto come su iOS %@.",
    "Get jitterbugpair": "Scarica jitterbugpair",

    // MARK: - Revoke-and-retry (Apple error 7460)

    "Click “Save to file…” and send the file to this iPhone, by AirDrop, iCloud Drive or a cable. A pairing file exported from iLoader works too.":
        "Fai clic su “Save to file…” e invia il file a questo iPhone, con AirDrop, iCloud Drive o un cavo. Va bene anche un file di abbinamento esportato da iLoader.",
    "Come back here, tap “Replace” on the Pairing file card, and pick it.":
        "Torna qui, tocca “Sostituisci” nella scheda “File di abbinamento” e scegli il file.",
    "Get idevice_pair": "Scarica idevice_pair",
    "Make a remote pairing file": "Crea un file “Remote pairing”",
    "On a Mac, Windows PC or Linux box, open idevice_pair, plug this iPhone in, and tap Trust if it asks. Pick it, choose “Remote pairing”, click “Create”, and keep this iPhone unlocked until it's done.":
        "Su un Mac, un PC Windows o Linux, apri idevice_pair, collega questo iPhone e tocca Autorizza se te lo chiede. Selezionalo, scegli “Remote pairing”, fai clic su “Create” e tieni questo iPhone sbloccato finché non ha finito.",
    "The pairing file you imported is a lockdown one. Since iOS 26.4, this iPhone hangs up on those when they come through LocalDevVPN, so it can't connect, and a new one of the same kind won't either.":
        "Il file di abbinamento che hai importato è di tipo lockdown. Da iOS 26.4 questo iPhone chiude la connessione con questi file quando passano da LocalDevVPN, quindi non può connettersi, e nemmeno un file nuovo dello stesso tipo.",
    "A certificate already exists": "Esiste già un certificato",
    "Apple won't issue a second signing certificate for this Apple ID. Revoking the one it already has lets the install continue — but it can't be undone.":
        "Apple non rilascia un secondo certificato di firma per questo Apple ID. Revocare quello che c'è già fa proseguire l'installazione, ma è un'operazione irreversibile.",
    "Loading certificates": "Caricamento certificati",
    "Revoke and retry": "Revoca e riprova",
    "Which certificate should be revoked?": "Quale certificato vuoi revocare?",
    "Apple reports a certificate on this Apple ID, but none came back in the list. It may be a request that's still pending — wait a few minutes and tap Install again.":
        "Apple segnala un certificato su questo Apple ID, ma la lista è arrivata vuota. Potrebbe essere una richiesta ancora in sospeso: aspetta qualche minuto e tocca di nuovo Installa.",
    "Every app already signed with the certificate you pick will stop launching, on every device — including apps installed by AltStore, SideStore, or a computer. This can't be undone. The install retries straight afterwards.":
        "Tutte le app già firmate con il certificato che scegli smetteranno di aprirsi, su qualsiasi dispositivo, comprese quelle installate con AltStore, SideStore o da un computer. L'operazione è irreversibile. L'installazione riparte subito dopo.",
    " (expired)": " (scaduto)",

    "Couldn't register this device": "Impossibile registrare questo dispositivo",
    "Your Apple ID has hit its limit of registered devices. Free accounts can only register a handful of devices per year and can't remove old ones until the year resets.":
        "Il tuo Apple ID ha raggiunto il limite di dispositivi registrati. Gli account gratuiti possono registrare solo pochi dispositivi all'anno e non possono rimuovere quelli vecchi finché l'anno non riparte.",
    "Easiest fix: put a different (or spare) Apple ID in the fields above, then tap Install again.":
        "La soluzione più semplice: metti un altro Apple ID (o uno di riserva) nei campi qui sopra e tocca di nuovo Installa.",
    "SideInstaller couldn't add this iPhone to your Apple ID's developer team automatically. Tapping Install again often works — Apple's developer service is sometimes briefly unavailable.":
        "SideInstaller non è riuscito ad aggiungere automaticamente questo iPhone al team di sviluppo del tuo Apple ID. Spesso basta toccare di nuovo Installa: il servizio sviluppatori di Apple ogni tanto non è disponibile per qualche momento.",
    "If it keeps failing, add the device by hand. Its UDID is:":
        "Se continua a non funzionare, aggiungi il dispositivo a mano. Il suo UDID è:",
    "Paste that into the “Register a Device” form in the Apple Developer portal (this requires a paid Apple Developer account), then tap Install again.":
        "Incollalo nel modulo “Register a Device” del portale Apple Developer (serve un account Apple Developer a pagamento), poi tocca di nuovo Installa.",
    "Open device list": "Apri l'elenco dei dispositivi",

    "Last step: trust %@": "Ultimo passaggio: autorizza %@",
    "Open Settings › General › VPN & Device Management.":
        "Apri Impostazioni › Generali › VPN e gestione dispositivi.",
    "Tap your Apple ID under “Developer App”, then tap Trust.":
        "Tocca il tuo Apple ID sotto “App dello sviluppatore”, poi tocca Autorizza.",
    "Open %@ from your Home Screen — you're done.":
        "Apri %@ dalla schermata Home: è tutto pronto.",

    "Import the certificate into LiveContainer": "Importa il certificato in LiveContainer",
    "Open LiveContainer from your Home Screen.":
        "Apri LiveContainer dalla schermata Home.",
    "Tap the Settings tab.": "Tocca la scheda Settings.",
    "Tap “Import Certificate From SideStore”.":
        "Tocca “Import Certificate From SideStore”.",
    "Wrong device IP": "IP del dispositivo errato",
    "The address in Settings › Advanced › Device IP is one this iPhone already holds, so there's nothing at the other end to connect to.":
        "L’indirizzo in Impostazioni › Avanzate › IP del dispositivo è uno che questo iPhone possiede già, quindi non c’è nulla all’altro capo a cui connettersi.",
    "Set it back to 10.7.0.1, the default. In LocalDevVPN that's the value under Settings › Device IP — not the address on its main screen, which is the tunnel's own end.":
        "Reimpostalo su 10.7.0.1, il valore predefinito. In LocalDevVPN è il valore in Impostazioni › Device IP, non l’indirizzo nella schermata principale, che è il capo del tunnel stesso.",
    "If you changed LocalDevVPN's addresses, copy its Device IP here — including the /32, if it shows one.":
        "Se hai cambiato gli indirizzi di LocalDevVPN, copia qui il suo Device IP — compreso il /32, se lo mostra.",
    "iOS refused the connection to %@ on this iPhone, before anything was sent. It does that for this iPhone's own addresses, like the “Connected to” address on LocalDevVPN's main screen. Device IP, in Settings › Advanced, has to be the address under LocalDevVPN's Settings › Device IP: 10.7.0.1 by default. If it already is, turn LocalDevVPN off and on again, then try again.":
        "iOS ha rifiutato la connessione a %@ su questo iPhone, prima che venisse inviato qualcosa. Lo fa con gli indirizzi di questo iPhone stesso, come quello dopo “Connesso a” nella schermata principale di LocalDevVPN. L’IP del dispositivo, in Impostazioni › Avanzate, deve essere l’indirizzo in Impostazioni › Device IP di LocalDevVPN (10.7.0.1 è il predefinito). Se lo è già, spegni e riaccendi LocalDevVPN, poi riprova.",
    "This iPhone hung up on the connection as soon as it opened. From iOS 26.4 on it does that to lockdown pairing files, like this one, when they come through LocalDevVPN. Pair this iPhone with itself instead: tap “Regenerate” under Tools › Pairing, or tap Install, which pairs it first.":
        "Questo iPhone ha chiuso la connessione appena aperta. Da iOS 26.4 lo fa con i file di abbinamento lockdown, come questo, quando passano da LocalDevVPN. Abbina invece questo iPhone con sé stesso: tocca “Rigenera” in Strumenti › Abbinamento, oppure tocca Installa, che prima lo abbina.",
    "This iPhone hung up on the connection as soon as it opened. Since iOS 26.4 it does that to lockdown pairing files, like this one, when they come through LocalDevVPN, so a new one of the same kind won't help. A remote pairing file still works: on a computer, open idevice_pair, choose “Remote pairing”, click “Create”, then “Save to file…”, and import the file under “Pairing file”.":
        "Questo iPhone ha chiuso la connessione appena aperta. Da iOS 26.4 lo fa con i file di abbinamento lockdown, come questo, quando passano da LocalDevVPN, quindi crearne uno nuovo dello stesso tipo non serve. Un file di abbinamento “Remote pairing” funziona ancora: su un computer apri idevice_pair, scegli “Remote pairing”, fai clic su “Create”, poi su “Save to file…”, e importa il file in “File di abbinamento”.",
    "This iPhone hung up on the connection: from iOS 26.4 on, it does that to lockdown pairing files like this one when they come through LocalDevVPN. See the steps above.":
        "Questo iPhone ha chiuso la connessione: da iOS 26.4 lo fa con i file di abbinamento lockdown come questo quando passano da LocalDevVPN. Vedi i passaggi qui sopra.",

    // MARK: - About

    "Pairing this iPhone needs it: SideInstaller advertises itself on the local network for Settings to find.":
        "L’associazione di questo iPhone lo richiede: SideInstaller si annuncia sulla rete locale perché Impostazioni lo trovi.",
    "About": "Info",
    "Version %@ (%@)": "Versione %@ (%@)",
    "SideInstaller installs SideStore and LiveContainer straight onto your iPhone, with no PC involved.":
        "SideInstaller installa SideStore e LiveContainer direttamente sul tuo iPhone, senza bisogno di un PC.",
    "Checking for updates…": "Controllo aggiornamenti…",
    "Checking for updates… Tap again to cancel.": "Controllo aggiornamenti… Tocca di nuovo per annullare.",
    "Still connecting to GitHub… Tap again to cancel.": "Connessione a GitHub in corso… Tocca di nuovo per annullare.",
    "You're up to date.": "Sei aggiornato.",
    "Couldn't check for updates. Check your connection and try again.":
        "Impossibile verificare gli aggiornamenti. Controlla la connessione e riprova.",

    "Links": "Link",
    "Source code": "Codice sorgente",
    "Support the project": "Sostieni il progetto",
    "Crypto": "Cripto",
    "Donation wallets for Bitcoin, Ethereum and Solana.":
        "Wallet per donazioni in Bitcoin, Ethereum e Solana.",
    "Crypto donations": "Donazioni in cripto",
    "Donations are entirely optional. They don't buy anything, unlock any feature or get you anything in return; they're just a way to say thanks if SideInstaller has helped you.":
        "Le donazioni sono del tutto facoltative. Non comprano nulla, non sbloccano alcuna funzione e non ti danno nulla in cambio: sono solo un modo per dire grazie se SideInstaller ti è stato utile.",
    "Coin": "Moneta",
    "Network: %@": "Rete: %@",
    "QR code for the %@ address": "Codice QR dell'indirizzo %@",
    "Copied": "Copiato",
    "Send each coin only on the network shown. Crypto sent on another network can't be recovered.":
        "Invia ogni moneta solo sulla rete indicata. Le criptovalute inviate su un'altra rete non si possono recuperare.",

    "Special thanks": "Ringraziamenti speciali",
    "For idevice, the library SideInstaller talks to your iPhone through. None of this exists without it.":
        "Per idevice, la libreria con cui SideInstaller comunica con il tuo iPhone. Senza, niente di tutto questo esisterebbe.",
    "For the support, and for spotting the bugs that got fixed because of it.":
        "Per il supporto e per aver individuato i bug poi corretti.",
    "For the Japanese translation.": "Per la traduzione in giapponese.",
    "For the Korean translation.": "Per la traduzione in coreano.",
    "For the Turkish translation.": "Per la traduzione in turco.",

    "Built with": "Realizzato con",
    "The open source work this app is built on:":
        "Il lavoro open source su cui questa app si appoggia:",
    "Pairing, the tunnel and the install itself. By jkcoxson, MIT.":
        "Associazione, tunnel e installazione vera e propria. Di jkcoxson, MIT.",
    "Apple ID sign in, certificates and signing on the device. By nab138, MIT.":
        "Accesso con Apple ID, certificati e firma sul dispositivo. Di nab138, MIT.",
    "The code signer isideload uses for each app. By Dadoum, LGPL-2.1.":
        "Lo strumento di firma del codice che isideload usa per ogni app. Di Dadoum, LGPL-2.1.",
    "The sideloading app this installs for you.":
        "L’app di sideloading che questa installa per te.",
    "Runs sideloaded apps without spending an app slot on each one.":
        "Esegue le app sideloadate senza consumare uno slot per ognuna.",
    "The developer disk image location spoofing mounts. Mirrored by doronz88.":
        "La developer disk image montata dalla simulazione della posizione. Mirror di doronz88.",

    "Terms": "Termini",

    // MARK: - Madeira

    "%@ needs iOS %d or later. This iPhone runs iOS %@.":
        "%@ richiede iOS %d o versioni successive. Questo iPhone usa iOS %@.",
    "%@ needs iOS %@ or later. This iPhone runs iOS %@.": "%@ richiede iOS %@ o versioni successive. Questo iPhone usa iOS %@.",
    "Minimum iOS": "iOS minimo",
    "SHA-256": "SHA-256",
    "Show all": "Mostra tutto",
    "Open Madeira from your Home Screen.": "Apri Madeira dalla schermata Home.",
    "In its setup, under “Set up JIT”, pick “In-app with pairing file”: SideInstaller already put the file there, so tap “Continue”.":
        "Nella sua configurazione, in “Set up JIT”, scegli “In-app with pairing file”: SideInstaller ci ha già messo il file, quindi tocca “Continue”.",
    "In its setup, under “Set up JIT”, pick how this iPhone gets JIT.":
        "Nella sua configurazione, in “Set up JIT”, scegli come questo iPhone ottiene il JIT.",
    "Madeira renews its own signing from now on, when it's open and LocalDevVPN is connected. SideInstaller gave it a sign-in for that: a token for Apple's developer service, not your password. Madeira can forget it under Settings › Signing.":
        "D'ora in poi Madeira rinnova da solo la propria firma, quando è aperto e LocalDevVPN è connesso. SideInstaller gli ha dato un accesso per farlo: un token per il servizio sviluppatori di Apple, non la tua password. Madeira può dimenticarlo in Settings › Signing.",
    "Its signing lasts 7 days. Before they run out, refresh it here under Tools › Sideloaded apps.":
        "La sua firma dura 7 giorni. Prima che scadano, rinnovala qui in Strumenti › App sideloadate.",
    "This pairing file has no RPPairing record, the only kind %@ reads.":
        "Questo file di abbinamento non contiene un record RPPairing, l'unico tipo che %@ legge.",
    "Runs Windows PC games on your iPhone. By Will Faust, GPL-3.0.":
        "Esegue i giochi per PC Windows sul tuo iPhone. Di Will Faust, GPL-3.0.",

    // MARK: - App ID cost

    "App IDs for this app": "App ID per questa app",
    "Cost": "Costo",
    "Left now": "Rimasti ora",
    "Left after": "Rimasti dopo",
    "New App IDs": "Nuovi App ID",
    "This Apple ID doesn't have enough App IDs left: this app needs %d, and %d are left. Each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "A questo Apple ID non restano abbastanza App ID: questa app ne richiede %d e ne restano %d. Ognuno conta per 7 giorni, quindi aspetta che alcuni scadano o accedi con un altro Apple ID.",
    "The next one frees up on %@.": "Il prossimo si libera il %@.",
    "Your Apple ID already has every App ID this app needs, so installing it uses none.":
        "Il tuo Apple ID ha già tutti gli App ID che servono a questa app, quindi installarla non ne usa nessuno.",
    "Signing registers one App ID for the app, and its extensions share it. It counts for 7 days.":
        "La firma registra un solo App ID per l'app, condiviso dalle sue estensioni. Conta per 7 giorni.",
    "This Apple ID can register %d a week.":
        "Questo Apple ID può registrarne %d a settimana.",

    // MARK: - Links (sideinstaller://install, sideinstaller://pairingFile)

    "Install from a link?": "Installare da un link?",
    "Download and install": "Scarica e installa",
    "SideInstaller will download this .ipa, then sign it with your Apple ID and install it. Only go ahead if you trust where the link came from.":
        "SideInstaller scaricherà questo .ipa, lo firmerà con il tuo Apple ID e lo installerà. Continua solo se ti fidi della provenienza del link.",
    "It replaces %@, the custom .ipa you have now.": "Sostituisce %@, l'IPA personalizzato che hai ora.",
    "Use SideStore's pairing file?": "Usare il file di abbinamento di SideStore?",
    "Import this pairing file?": "Importare questo file di abbinamento?",
    "Import": "Importa",
    "SideStore sent back the pairing file it has. SideInstaller will connect to this iPhone with it.":
        "SideStore ha rimandato il file di abbinamento che ha. SideInstaller lo userà per collegarsi a questo iPhone.",
    "A link sent SideInstaller a pairing file. Only import it if you asked for one: SideInstaller will connect to this iPhone with it.":
        "Un link ha inviato a SideInstaller un file di abbinamento. Importalo solo se l'hai chiesto tu: SideInstaller lo userà per collegarsi a questo iPhone.",
    "It replaces %@.": "Sostituisce %@.",
    "It replaces the pairing file in use now.": "Sostituisce il file di abbinamento in uso.",
    "Get it from SideStore": "Prendilo da SideStore",
    "SideStore opens and sends back the pairing file it has.":
        "SideStore si apre e rimanda il file di abbinamento che ha.",
    "SideStore isn't installed on this iPhone, so there's no pairing file to get from it.":
        "SideStore non è installato su questo iPhone, quindi non c'è nessun file di abbinamento da prendere.",
    "SideInstaller takes the pairing file LiveContainer's built-in SideStore has.":
        "SideInstaller prende il file di abbinamento del SideStore integrato in LiveContainer.",
    "This is the pairing file LiveContainer's built-in SideStore has. SideInstaller will connect to this iPhone with it.":
        "Questo è il file di abbinamento del SideStore integrato in LiveContainer. SideInstaller lo userà per collegarsi a questo iPhone.",
    "In LiveContainer's Multitask Mode, SideInstaller can't open the built-in SideStore's files. Open SideInstaller in LiveContainer without Multitask Mode, then try again, or tap “Import pairing file” and pick the file your computer made.":
        "Nella modalità Multitasking di LiveContainer, SideInstaller non può aprire i file del SideStore integrato. Apri SideInstaller in LiveContainer senza la modalità Multitasking, poi riprova, oppure tocca “Importa il file di abbinamento” e scegli il file creato dal tuo computer.",
    "Inside LiveContainer, SideStore can't send its pairing file back to SideInstaller, and LiveContainer's built-in SideStore has none that SideInstaller can use. Tap “Import pairing file” and pick the file your computer made, or import one into SideStore first, then try again here.":
        "Dentro LiveContainer, SideStore non può restituire il suo file di abbinamento a SideInstaller, e il SideStore integrato in LiveContainer non ne ha nessuno che SideInstaller possa usare. Tocca “Importa il file di abbinamento” e scegli il file creato dal tuo computer, oppure importane prima uno in SideStore, poi riprova qui.",
    "That install link has no .ipa in it. It needs ?url= followed by the https:// address the .ipa downloads from.":
        "Quel link di installazione non contiene nessun .ipa. Serve ?url= seguito dall'indirizzo https:// da cui si scarica l'.ipa.",
    "That link was meant to carry a pairing file, but what it holds can't be read.":
        "Quel link doveva contenere un file di abbinamento, ma il contenuto non si può leggere.",
    "That link carries a file, but it isn't a pairing file.":
        "Quel link contiene un file, ma non è un file di abbinamento.",

    // MARK: - Report a problem

    "Report a problem": "Segnala un problema",
    "Report this problem": "Segnala questo problema",
    "Opens a GitHub issue with this app's details, its log and crash logs.":
        "Apre una segnalazione su GitHub con i dettagli dell'app, il registro e i log degli arresti anomali.",
    "What happened?": "Cos'è successo?",
    "What were you doing, and what went wrong?": "Cosa stavi facendo e cosa è andato storto?",
    "Say what you tapped, what you expected and what happened instead. English is best, but any language is fine.":
        "Scrivi cosa hai toccato, cosa ti aspettavi e cosa è successo invece. L'inglese è preferibile, ma va bene qualsiasi lingua.",
    "Included": "Incluso",
    "Device": "Dispositivo",
    "App": "App",
    "Stopped at": "Interrotta a",
    "not connected": "non connesso",
    "none": "nessuno",
    "made on this iPhone": "creato su questo iPhone",
    "Runs inside LiveContainer": "Eseguito dentro LiveContainer",
    "on": "attiva",
    "off": "disattivata",
    "unknown": "sconosciuta",
    "yes": "sì",
    "no": "no",
    "latest": "più recente",
    "custom server": "server personalizzato",
    "Auto, starts with %@": "Auto, parte da %@",
    "Error": "Errore",
    "Activity log": "Registro attività",
    "%d lines": "%d righe",
    "Your Apple ID, device name, serial numbers and keys are taken out of the log first.":
        "Dal registro vengono prima tolti Apple ID, nome del dispositivo, numeri di serie e chiavi.",
    "Crash logs": "Log degli arresti anomali",
    "Looking for crash logs …": "Ricerca dei log degli arresti anomali …",
    "Look for crash logs on this iPhone": "Cerca i log degli arresti anomali su questo iPhone",
    "Look again": "Cerca di nuovo",
    "No crash logs from SideStore, LiveContainer or Madeira in the last %d days.":
        "Nessun log di arresti anomali di SideStore, LiveContainer o Madeira negli ultimi %d giorni.",
    "iOS hands SideInstaller its own crashes the next time it opens. Crash logs from SideStore, LiveContainer and Madeira are read from this iPhone through LocalDevVPN.":
        "iOS passa a SideInstaller i suoi arresti anomali alla successiva apertura. I log degli arresti anomali di SideStore, LiveContainer e Madeira vengono letti da questo iPhone tramite LocalDevVPN.",
    "Open a GitHub issue": "Apri una segnalazione su GitHub",
    "Share": "Condividi",
    "Share the report": "Condividi la segnalazione",
    "Preview the report": "Anteprima della segnalazione",
    "Report": "Segnalazione",
    "The issue opens filled in. When the log is too long for that, SideInstaller copies it for you to paste at the end of the issue. The whole report is also saved in %@.":
        "La segnalazione si apre già compilata. Se il registro è troppo lungo per farlo, SideInstaller lo copia perché tu lo incolli alla fine della segnalazione. La segnalazione completa viene salvata anche in %@.",
    "Files › On My iPhone": "File › Sul mio iPhone",
    "Copy the full log": "Copia il registro completo",
    "Paste the log into the issue": "Incolla il registro nella segnalazione",
    "Open GitHub": "Apri GitHub",
    "The full log is too long to fill in, so SideInstaller copied it. On GitHub, tap the end of the text, choose Paste, then submit the issue.":
        "Il registro completo è troppo lungo per compilarlo, quindi SideInstaller l'ha copiato. Su GitHub tocca la fine del testo, scegli Incolla, poi invia la segnalazione.",
    "Describe the problem above first.": "Prima descrivi il problema qui sopra.",
    "Couldn't save the report: %@": "Impossibile salvare la segnalazione: %@",

    // MARK: - Official download check

    "Did you download SideInstaller from sideinstaller.net?":
        "Hai scaricato SideInstaller da sideinstaller.net?",
    "SideInstaller is open source, so anyone can publish a modified copy that steals the Apple ID typed into it. Only sideinstaller.net is official.":
        "SideInstaller è open source, quindi chiunque può pubblicarne una copia modificata che ruba l'Apple ID inserito. Solo sideinstaller.net è ufficiale.",
    "Yes, from sideinstaller.net":
        "Sì, da sideinstaller.net",
    "No, or I'm not sure":
        "No, o non ne sono sicuro",
    "Don't sign in with this copy":
        "Non accedere con questa copia",
    "Copies from anywhere other than sideinstaller.net are unofficial and may have been changed to steal your Apple ID. Delete this one and install SideInstaller from sideinstaller.net, then sign in there.":
        "Le copie scaricate da siti diversi da sideinstaller.net non sono ufficiali e potrebbero essere state modificate per rubare il tuo Apple ID. Elimina questa, installa SideInstaller da sideinstaller.net e accedi da lì.",
    "Open sideinstaller.net":
        "Apri sideinstaller.net",
    "Back":
        "Indietro",
    "I understand the risks":
        "Comprendo i rischi",
    "Use an unofficial copy?":
        "Usare una copia non ufficiale?",
    "If this copy was changed, it can send your Apple ID and password to someone else. Continue only if you trust where it came from.":
        "Se questa copia è stata modificata, può inviare il tuo Apple ID e la password a qualcun altro. Continua solo se ti fidi della sua provenienza.",

    // MARK: - Side by Side: their address, and the pairing file SideInstaller gets

    "Couldn't reach their iPhone at %@. Check the address (Settings › Wi-Fi › ⓘ on their iPhone), that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "Impossibile raggiungere il loro iPhone su %@. Controlla l'indirizzo (Impostazioni › Wi-Fi › ⓘ sul loro iPhone), che entrambi gli iPhone siano sulla stessa rete Wi-Fi e che Rete locale sia attiva per SideInstaller nelle Impostazioni di questo iPhone. Le reti ospiti e quelle pubbliche spesso impediscono ai dispositivi di comunicare tra loro.",
    "Their iPhone": "Il loro iPhone",
    "They tapped “Don't Trust” on their iPhone. Start again, and have them tap Trust.":
        "Hanno toccato “Non autorizzare” sul loro iPhone. Ricomincia e chiedi loro di toccare Autorizza.",
    "Pairs from its Settings": "Si abbina dalle sue Impostazioni",
    "Waiting for them to tap Trust…": "In attesa che tocchino Autorizza…",
    "Tap Trust on their iPhone": "Tocca Autorizza sul loro iPhone",
    "On their iPhone: Settings › Wi-Fi › ⓘ next to the network, then “IP Address”.":
        "Sul loro iPhone: Impostazioni › Wi-Fi › ⓘ accanto alla rete, poi “Indirizzo IP”.",
    "Unlock their iPhone, then tap Trust in the prompt that comes up.":
        "Sblocca il loro iPhone, poi tocca Autorizza nella richiesta che compare.",
    "This iPhone is %@, so theirs will look similar.": "Questo iPhone è %@, quindi il loro sarà simile.",
    "“%@” isn't an IPv4 address. It should look like 192.168.1.42.":
        "“%@” non è un indirizzo IPv4. Deve avere questa forma: 192.168.1.42.",
    "Do you have the device's IP?": "Hai l'IP del dispositivo?",
    "Optional": "Facoltativo",
    "SideInstaller asks their iPhone to pair directly. Needed below iOS 27.":
        "SideInstaller chiede direttamente al loro iPhone di abbinarsi. Serve sotto iOS 27.",
    "Their iPhone pairs from its own Settings, which needs iOS 27.":
        "Il loro iPhone si abbina dalle sue Impostazioni, il che richiede iOS 27.",
    "IP address": "Indirizzo IP",
    "Their iPhone runs iOS %@. From iOS 26.4 on, SideInstaller can't use the pairing their iPhone gives over Wi-Fi, so it needs a pairing file made on a computer.":
        "Il loro iPhone usa iOS %@. Da iOS 26.4 in poi, SideInstaller non può usare l'abbinamento che il loro iPhone fornisce via Wi-Fi, quindi gli serve un file di abbinamento creato su un computer.",
    "Get LocalDevVPN from the App Store and connect it: SideInstaller works through it.":
        "Scarica LocalDevVPN dall'App Store e connettila: SideInstaller funziona attraverso di essa.",
    "Open SideInstaller. Its pairing file is already in place.":
        "Apri SideInstaller. Il suo file di abbinamento è già al suo posto.",
    "Open SideInstaller and import a pairing file made on a computer.":
        "Apri SideInstaller e importa un file di abbinamento creato su un computer.",
    "%@ is an address this iPhone already holds. Side by Side installs onto someone else's iPhone, so use theirs. To install on this one, use the Install tab.":
        "%@ è un indirizzo che questo iPhone già possiede. Side by Side installa sull'iPhone di un'altra persona: usa il suo. Per installare su questo, usa la scheda Installa.",
    "Their iPhone runs iOS %@. From iOS 26.4 on, %@ can't use the pairing their iPhone gives over Wi-Fi. iOS 27 pairs from its own Settings instead, which works: update their iPhone, then try again and answer No when asked for its IP.":
        "Il loro iPhone usa iOS %@. Da iOS 26.4 in poi, %@ non può usare l'abbinamento che il loro iPhone fornisce via Wi-Fi. iOS 27 invece si abbina dalle sue Impostazioni, e così funziona: aggiorna il loro iPhone, poi riprova rispondendo No quando ti chiede il suo IP.",

    // MARK: - AltStore

    "couldn't reach %@: %@":
        "impossibile raggiungere %@: %@",
    "%@ answered HTTP %d":
        "%@ ha risposto HTTP %d",
    "%@'s list of apps couldn't be read (%@). Something on this network may have replaced it.":
        "impossibile leggere l'elenco di app di %@ (%@). Qualcosa su questa rete potrebbe averlo sostituito.",
    "the %@ that arrived isn't the file %@ lists, so it isn't installed. Try again later.":
        "il %@ arrivato non è il file indicato da %@, quindi non viene installato. Riprova più tardi.",
    "%@ lists no version of %@ that runs on iOS %@.":
        "%@ non elenca nessuna versione di %@ che funzioni su iOS %@.",
    "Open AltStore from your Home Screen and sign in with your Apple ID.":
        "Apri AltStore dalla schermata Home e accedi con il tuo Apple ID.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings. Its pairing file is already in place, so the setup skips pairing.":
        "Per installare e rinnovare le app senza computer, tocca “Set up Remote AltServer” nelle impostazioni di AltStore. Il suo file di abbinamento è già al suo posto, quindi la configurazione salta l'abbinamento.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings and follow its steps.":
        "Per installare e rinnovare le app senza computer, tocca “Set up Remote AltServer” nelle impostazioni di AltStore e segui i passaggi.",
    "Open AltStore and sign in with the same Apple ID.":
        "Apri AltStore e accedi con lo stesso Apple ID.",

    // MARK: - LAN transfer (browser page)

    "File not found": "File non trovato",
    "Invalid path": "Percorso non valido",
    "Couldn't parse the upload": "Impossibile elaborare il caricamento",
    "No such page": "Questa pagina non esiste",
    "Download": "Scarica",
    "Download complete": "Download completato",
    "%@ downloaded. You can install it from the Downloads page.": "%@ scaricato. Puoi installarlo dalla pagina Download.",
    "Delete this file?": "Eliminare questo file?",
    "This directory is empty": "(Questa directory è vuota)",
    "SideInstaller LAN Transfer": "Trasferimento LAN di SideInstaller",
    "SideInstaller File Transfer": "Trasferimento file di SideInstaller",
    "Upload": "Carica",
    "File": "File",
    "Size": "Dimensione",
    "Add": "Aggiungi",
    "Add Source": "Aggiungi fonte",
    "Anyone on your LAN can access it without a password. Turn it off when done.": "Chiunque sia sulla tua LAN può accedervi senza password. Spegnilo quando hai finito.",
    "Appearance": "Aspetto",
    "Apple ID sign-in failed on %@. Last error: %@": "Accesso con ID Apple non riuscito su %@. Ultimo errore: %@",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). Revoke it under Tools › Certificates, then refresh again.": "Apple non rilascerà un certificato di firma per questo ID Apple: segnala che ne esiste già uno (errore 7460). Revocalo in Strumenti › Certificati, poi aggiorna di nuovo.",
    "Auto Refresh": "Aggiornamento automatico",
    "Built-in tunnel interface": "Interfaccia del tunnel integrato",
    "Built-in tunnel: interface 10.7.1.1/32 and peer 10.7.0.1/32 by default. Address changes take effect the next time the tunnel connects.": "Tunnel integrato: interfaccia 10.7.1.1/32 e peer 10.7.0.1/32 per impostazione predefinita. Le modifiche all’indirizzo avranno effetto alla prossima connessione del tunnel.",
    "Certificate password:": "Password del certificato:",
    "Couldn't reach the device at %@:%d at all. The loopback VPN is most likely off, or Device IP isn't the address it carries: in LocalDevVPN that's the one under Settings › Device IP (10.7.0.1 by default), not the “Connected to” address on its main screen. First check that the phone and the computer are on the same Wi-Fi (the local tunnel needs a local network).": "Impossibile raggiungere il dispositivo su %@:%d. La VPN di loopback è probabilmente spenta, oppure l’IP dispositivo non è l’indirizzo che usa: in LocalDevVPN è quello in Impostazioni › IP dispositivo (10.7.0.1 per impostazione predefinita), non l’indirizzo \"Connesso a\" nella schermata principale. Verifica prima che telefono e computer siano sullo stesso Wi-Fi (il tunnel locale richiede una rete locale).",
    "Dark": "Scuro",
    "Every app and app extension SideInstaller signs needs an App ID. A free Apple ID can register 10 a week, and each one counts for 7 days.": "Ogni app ed estensione firmata da SideInstaller ha bisogno di un ID app. Un ID Apple gratuito può registrarne 10 a settimana, e ciascuno vale 7 giorni.",
    "Export certificate (p12)": "Esporta certificato (p12)",
    "Follow System": "Segui il sistema",
    "Import failed": "Importazione non riuscita",
    "Light": "Chiaro",
    "Loading…": "Caricamento…",
    "Location is not set to “Always”, so only silent audio is keeping the app alive — renewal from the lock screen may be suspended. Set Location to “Always” in Settings.": "La posizione non è impostata su \"Sempre\", quindi solo l’audio silenzioso tiene in vita l’app: il rinnovo dalla schermata di blocco potrebbe essere sospeso. Imposta la posizione su \"Sempre\" in Impostazioni.",
    "No IPA imported.": "Nessun IPA importato.",
    "No sources yet. Tap + to add one.": "Ancora nessuna fonte. Tocca + per aggiungerne una.",
    "Refresh apps automatically in background": "Aggiorna le app automaticamente in background",
    "SideInstaller stays alive in the background (silent audio + location) and checks every 30 minutes. Apps whose signing expires within 3 days are re-signed automatically. Location access must be set to “Always” and the tunnel must stay connected (the built-in tunnel is enough). The system also wakes the app in the background from time to time to run a check — don't swipe it away from the app switcher.": "SideInstaller resta attivo in background (audio silenzioso + posizione) e controlla ogni 30 minuti. Le app la cui firma scade entro 3 giorni vengono firmate di nuovo automaticamente. L’accesso alla posizione deve essere impostato su \"Sempre\" e il tunnel deve restare connesso (basta il tunnel integrato). Il sistema sveglia anche l’app in background di tanto in tanto per un controllo: non chiuderla dal selettore app.",
    "Skipped: not signed by the team you're signed in as, so a certificate-signed app is never re-signed here.": "Ignorato: non firmata dal team con cui hai effettuato l’accesso, quindi un’app firmata con certificato non viene mai firmata di nuovo qui.",
    "Source URL": "URL fonte",
    "That isn't a usable source link.": "Non è un link di fonte utilizzabile.",
    "The built-in tunnel couldn't start. See the log for the reason, then try again.": "Il tunnel integrato non si è avviato. Vedi il registro per il motivo, poi riprova.",
    "Transfer files to Documents over LAN": "Trasferisci file in Documents via LAN",
    "Tunnel peer (device IP)": "Peer del tunnel (IP dispositivo)",
    "Tunnel standby": "Tunnel in standby",
    "WebDAV failed to start": "Avvio di WebDAV non riuscito",
    "WebDAV file service": "Servizio file WebDAV",
    "Wi-Fi not connected": "Wi-Fi non connesso",
    "导出描述文件": "Esporta profilo di provisioning",
    "导出后可在 LiveContainer 里导入同一张证书，不用再找原文件；密码不一起导出，导入时再填一次。": "Dopo l’esportazione puoi importare lo stesso certificato in LiveContainer senza cercare il file originale; la password non viene esportata, la inserirai di nuovo all’importazione.",
    "Beta": "Beta",
    "名字不能以. 开头": "Il nome non può iniziare con un punto",
    // SIDE-35 (0.9.124): new keys.
    "Modified edition": "Edizione modificata",
    "Archive": "Archivio",
    "%@ (extracted)": "%@ (estratto)",
    "Source is too large": "La sorgente è troppo grande",
    "Folders can't be deleted": "Le cartelle non possono essere eliminate",
    // SIDE-36 (0.9.125): new keys.
    "Couldn't read this source": "Impossibile leggere questa origine",
    "Listing certificates failed: %@": "Elenco dei certificati non riuscito: %@",
    "Revoke failed: %@": "Revoca non riuscita: %@",
    "Couldn't parse p12 export result.": "Impossibile analizzare il risultato dell'esportazione p12.",
    "Export failed: %@": "Esportazione non riuscita: %@",
    "Listing App IDs failed: %@": "Elenco degli ID app non riuscito: %@",
    "Enabling entitlements failed: %@": "Abilitazione dei diritti non riuscita: %@",
    "Waiting for this install to finish…": "In attesa del completamento di questa installazione…",
    "This file is being installed. Wait until it finishes.": "Questo file è in corso di installazione. Attendi che finisca.",
    "The device answered on the RSD port at %@, then the tunnel port it opened was unreachable on that same address — dropped or refused, across %@. The device is there; what's in front of it is forwarding some ports and not others. The tunnel opens on a fresh high port every attempt, so a rule-based proxy that forwards the RSD port alone can never cover it. Use a loopback VPN that blanket-forwards every port on the RSD subnet. Re-pairing won't help — the pairing is fine.": "Il dispositivo ha risposto sulla porta RSD a %@, ma la porta del tunnel che ha aperto non era raggiungibile allo stesso indirizzo — persa o rifiutata, su %@. Il dispositivo c'è; quello che sta in mezzo inoltra solo alcune porte e non altre. Il tunnel si apre su una nuova porta alta a ogni tentativo, quindi un proxy basato su regole che inoltra solo la porta RSD non potrà mai coprire tutto. Usa una VPN di loopback che inoltri tutte le porte della sottorete RSD. Riassociare non servirà — l'associazione è a posto.",
    "The tunnel port never answered and never refused on any address (%@) — the connection is being swallowed rather than rejected. That's usually a VPN or firewall dropping traffic on the RSD subnet. Check the VPN is still up, then try again.": "La porta del tunnel non ha mai risposto né rifiutato su nessun indirizzo (%@) — la connessione viene inghiottita invece di essere rifiutata. Di solito è una VPN o un firewall che scarta il traffico sulla sottorete RSD. Controlla che la VPN sia ancora attiva, poi riprova.",
    "Something accepted the tunnel connection but failed the encrypted handshake on top of it. Either another process holds that port, or this pairing file's key no longer matches the device. Pair again, and if that doesn't take, restart the loopback VPN.": "Qualcosa ha accettato la connessione del tunnel ma ha fallito l'handshake crittografato. O un altro processo occupa quella porta, oppure la chiave di questo file di associazione non corrisponde più al dispositivo. Associa di nuovo e, se non basta, riavvia la VPN di loopback.",
    "The device rejected this pairing file: it's for a different device, or the pairing was revoked (a reset, a restore, or Developer Mode being turned off). Pair with this iPhone again to get a fresh file.": "Il dispositivo ha rifiutato questo file di associazione: è per un altro dispositivo, oppure l'associazione è stata revocata (un reset, un ripristino, o la Modalità sviluppatore disattivata). Associa di nuovo questo iPhone per ottenere un nuovo file.",
    "The tunnel didn't come up, and the failure didn't match any known cause. The raw error is in the log.": "Il tunnel non si è stabilito e l'errore non corrisponde a nessuna causa nota. L'errore grezzo è nel registro.",
    "Diagnostics: remote pairing advertisement: %@; Developer Mode: %@.": "Diagnostica: annuncio di associazione remota: %@; Modalità sviluppatore: %@.",
    "No anisette servers are configured.": "Nessun server anisette configurato.",
    "Sign-in failed.": "Accesso non riuscito.",
    "This folder can't be renamed or moved.": "Questa cartella non può essere rinominata né spostata.",
    "This file is being signed. Wait until it finishes.": "Questo file è in corso di firma. Attendi che finisca.",
    "This file is being renewed. Wait until it finishes.": "Questo file è in corso di rinnovo. Attendi che finisca.",
    "This only clears the list. Installed apps are not affected.": "Cancella solo l'elenco. Le app installate non sono interessate.",
    "empty account config": "Configurazione dell'account vuota",
    "%d files, first %@: %@": "%d file, il primo %@ : %@",
    "%d 个文件": "%d file",
    "%@ isn't listed": "%@ non è elencato",
    "the data couldn't be read": "Impossibile leggere i dati",
    "Couldn't reach this iPhone. Check the connection and try again.": "Impossibile raggiungere questo iPhone. Controlla la connessione e riprova.",
    "the connection to this iPhone failed": "la connessione a questo iPhone non è riuscita.",

    // MARK: - SIDE-43+44 (0.9.132)
    "This Apple ID has no development team. Sign in at developer.apple.com once to create one, then try again.": "Questo ID Apple non ha un team di sviluppo. Accedi una volta su developer.apple.com per crearne uno, poi riprova.",
    "That certificate belongs to another Apple ID, or it was revoked.": "Il certificato appartiene a un altro ID Apple oppure è stato revocato.",
    "That App ID is no longer on this team.": "Questo ID app non fa più parte di questo team.",
    "That file isn't a certificate archive (.p12). Check the file and try again.": "Il file non è un archivio di certificati (.p12). Controlla il file e riprova.",
    "There's no signing certificate on this Apple ID yet. Install an app first — that's what creates it.": "Non c'è ancora un certificato di firma per questo ID Apple. Installa prima un'app: è l'installazione a crearlo.",
    "Check the network connection and try again.": "Controlla la connessione di rete e riprova.",
    "Apple didn't accept the sign-in. Check the Apple ID and password, then try again.": "Apple non ha accettato l'accesso. Controlla l'ID Apple e la password, poi riprova.",
    "Sign-ins are being limited right now. Wait a few minutes and try again.": "Gli accessi sono limitati al momento. Attendi qualche minuto e riprova.",
    "Apple's service didn't answer. Try again in a bit.": "Il servizio Apple non ha risposto. Riprova tra un po'.",
    "This iPhone is out of storage space. Free some space and try again.": "Questo iPhone non ha più spazio libero. Libera spazio e riprova.",
    "A file this step needed is missing. Check the file library and try again.": "Manca un file necessario per questo passaggio. Controlla la libreria dei file e riprova.",
    "Something went wrong. Check the activity log and try again.": "Qualcosa è andato storto. Controlla il registro attività e riprova.",
    "Couldn't read the certificate list.": "Impossibile leggere l'elenco dei certificati.",
    "Couldn't read what the import did.": "Impossibile leggere il risultato dell'importazione.",
    "Couldn't read the App ID list.": "Impossibile leggere l'elenco degli ID app.",
    "Couldn't read Apple's reply.": "Impossibile leggere la risposta di Apple.",
    "瘦身改包解压失败。": "Estrazione per l'alleggerimento del pacchetto non riuscita.",
    "瘦身改包压包失败。": "Compressione per l'alleggerimento del pacchetto non riuscita.",
    "Pairing file for another iPhone": "File di abbinamento di un altro iPhone",
    "This pairing file belongs to another iPhone (UDID %@). The iPhone connected now is %@.": "Questo file di abbinamento appartiene a un altro iPhone (UDID %@). L'iPhone collegato ora è %@.",
    "The route server couldn't plan this route.": "Il server dei percorsi non è riuscito a pianificare questo percorso.",
    "Their iPhone connected but stopped responding before asking for a code. Try pairing again.": "Il loro iPhone si è collegato ma ha smesso di rispondere prima di chiedere un codice. Riprova ad abbinare.",
    "The pairing code wasn't entered in time. Pair again and enter the code when it appears.": "Il codice di abbinamento non è stato inserito in tempo. Abbina di nuovo e inserisci il codice appena compare.",
    "Their iPhone rejected this pairing file: it's for a different device, or the pairing was revoked (a reset, a restore, or Developer Mode being turned off). Pair with their iPhone again to get a fresh file.":
        "Il loro iPhone ha rifiutato questo file di abbinamento: appartiene a un altro dispositivo, oppure l'abbinamento è stato revocato (un ripristino, un reset, o la Modalità sviluppatore disattivata). Abbina di nuovo il loro iPhone per ottenere un file nuovo.",
    "Their iPhone answered, but the tunnel port it opened couldn't be reached — something between the two iPhones is forwarding some ports and not others. Check both iPhones are on the same Wi-Fi network (not a guest network), and that Local Network is on for SideInstaller in this iPhone's Settings. Re-pairing won't help — the pairing is fine.":
        "Il loro iPhone ha risposto, ma la porta del tunnel che ha aperto non è raggiungibile — qualcosa tra i due iPhone lascia passare solo alcune porte. Controlla che entrambi gli iPhone siano sulla stessa rete Wi-Fi (non una rete ospiti) e che Rete locale sia attiva per SideInstaller nelle Impostazioni di questo iPhone. Riabbinare non serve — l'abbinamento è a posto.",
    "Their iPhone never answered the tunnel port and never refused it — the connection is being swallowed rather than rejected. That's usually the Wi-Fi network or a firewall dropping traffic on the way. Check both iPhones are on the same Wi-Fi network, then try again.":
        "Il loro iPhone non ha mai risposto alla porta del tunnel né l'ha rifiutata — la connessione viene inghiottita invece che rifiutata. Di solito è la rete Wi-Fi o un firewall che scarta il traffico lungo il percorso. Controlla che entrambi gli iPhone siano sulla stessa rete Wi-Fi, poi riprova.",
    "Something accepted the tunnel connection but the encrypted handshake on top of it failed. Either another process holds that port, or this pairing file's key no longer matches their iPhone. Pair again.":
        "Qualcosa ha accettato la connessione del tunnel, ma la negoziazione cifrata sopra di essa è fallita. O un altro processo occupa quella porta, oppure la chiave di questo file di abbinamento non corrisponde più al loro iPhone. Abbina di nuovo.",
    "GitHub answered HTTP %d":
        "GitHub ha risposto HTTP %d",
    "The code was incorrect. Try again.":
        "Il codice non era corretto. Riprova.",
    "A code was already sent and is still valid. Enter it.":
        "Un codice è già stato inviato ed è ancora valido. Inseriscilo.",
    "That way isn't available. Choose another way.":
        "Questo metodo non è disponibile. Scegline un altro.",
    "That didn't work. Try another way.":
        "Non ha funzionato. Prova un altro metodo.",
    // MARK: - Developer team

    "Free · %@": "Gratuito · %@",
    "Paid · %@": "A pagamento · %@",
    "This Apple Account is on %d developer teams. Pick the one that signs.":
        "Questo Apple Account è in %d team di sviluppo. Scegli quello che firma.",
    "Which Team?": "Quale team?",
    "Signed this copy of SideInstaller": "Ha firmato questa copia di SideInstaller",
    "A free team's apps last 7 days; a paid team's last a year.":
        "Le app di un team gratuito durano 7 giorni; quelle di un team a pagamento, un anno.",
    "An app installed with another team isn't replaced: signing it with this one installs a second copy.":
        "Un'app installata con un altro team non viene sostituita: firmarla con questo ne installa una seconda copia.",
    "SideInstaller remembers the pick for this Apple ID. To pick again, open Settings › Account, swipe the Apple ID left and tap Team.":
        "SideInstaller ricorda la scelta per questo Apple ID. Per scegliere di nuovo, apri Impostazioni › Account, scorri verso sinistra sull'Apple ID e tocca Team.",
    "No developer team was picked, so the sign-in stopped.":
        "Non è stato scelto nessun team di sviluppo, quindi l'accesso si è fermato.",
    "Your Apple Account is on more than one developer team. Open SideInstaller and pick the one that signs.":
        "Il tuo Apple Account è in più di un team di sviluppo. Apri SideInstaller e scegli quello che firma.",
    "Pick the team again?": "Scegliere di nuovo il team?",
    "Pick Again": "Scegli di nuovo",
    "The next sign-in with “%@” asks which developer team signs.":
        "Il prossimo accesso con “%@” chiederà quale team di sviluppo firma.",
    // Shortcuts actions (ShortcutsSupport.swift and the *Shortcuts.swift files).
    "%@ can't be refreshed: SideInstaller has no IPA to sign it again from. Refresh it in whatever installed it, or import its .ipa into SideInstaller first.":
        "Impossibile rinnovare %@: SideInstaller non ha un IPA da cui firmarla di nuovo. Rinnovala nell'app che l'ha installata, oppure importa prima il suo .ipa in SideInstaller.",
    "%@ is installed.":
        "%@ è installato.",
    "Apple is asking you to finish signing in. Continue in SideInstaller to answer it.":
        "Apple ti chiede di completare l'accesso. Continua in SideInstaller per rispondere.",
    "LocalDevVPN is connected.":
        "LocalDevVPN è connessa.",
    "LocalDevVPN isn't connected. Connect it before this action runs: Shortcuts' Set VPN action can, or turn on “Start LocalDevVPN when needed” in SideInstaller's Settings.":
        "LocalDevVPN non è connessa. Connettila prima che venga eseguita questa azione: può farlo l'azione VPN di Comandi Rapidi. Altrimenti attiva “Avvia LocalDevVPN quando serve” nelle Impostazioni di SideInstaller.",
    "LocalDevVPN isn't connected. Continue in SideInstaller to connect it.":
        "LocalDevVPN non è connessa. Continua in SideInstaller per connetterla.",
    "No route is playing.":
        "Nessun percorso in riproduzione.",
    "Open SideInstaller and accept its terms first.":
        "Apri prima SideInstaller e accettane i termini.",
    "Pick where the route starts, or set a location first.":
        "Scegli da dove parte il percorso, oppure imposta prima una posizione.",
    "Route started: %@, about %@.":
        "Percorso avviato: %@, circa %@.",
    "That place has no coordinates. Pick it on the map, or type its address.":
        "Quel luogo non ha coordinate. Sceglilo sulla mappa o scrivine l'indirizzo.",
    "The install didn't start. Open SideInstaller to see why.":
        "L'installazione non è partita. Apri SideInstaller per vedere perché.",

    // MARK: - Sources

    "Suggested":
        "Suggerite",

    "Paste the link of a SideStore or AltStore source, or of a .json source file. Its apps, their updates and release notes show here.":
        "Incolla il link di una sorgente di SideStore o AltStore, o di un file sorgente .json. Qui compaiono le sue app, gli aggiornamenti e le note di rilascio.",
    "Add a source":
        "Aggiungi una sorgente",
    "Updates":
        "Aggiornamenti",
    "Update":
        "Aggiorna",
    "Your sources":
        "Le tue sorgenti",
    "Check for updates":
        "Cerca aggiornamenti",
    "Copy link":
        "Copia link",
    "Source options":
        "Opzioni sorgente",
    "What's new":
        "Novità",
    "Version history":
        "Cronologia versioni",
    "This version has no release notes.":
        "Questa versione non ha note di rilascio.",
    "%d update":
        "%d aggiornamento",
    "%d updates":
        "%d aggiornamenti",
    "%d updates · Total size: %@": "%d aggiornamenti · Dimensione totale: %@",
    "%d 个可更新": "%d aggiornamenti disponibili",
    "全部更新进行中，等它跑完再批量安装。":
        "È in corso l'aggiornamento di tutte le app. Attendi che finisca prima di installare in blocco.",
    "全部更新进行中，等它跑完再重装。":
        "È in corso l'aggiornamento di tutte le app. Attendi che finisca prima di reinstallare.",
    "全部更新进行中，等它跑完再重试。":
        "È in corso l'aggiornamento di tutte le app. Attendi che finisca prima di riprovare.",
    "全部更新进行中，等它跑完再续签。": "È in corso l'aggiornamento di tutte le app. Attendi che finisca prima di rinnovare.",
    "An update-all batch is running. Wait for it to finish, then try again.":
        "È in corso l'aggiornamento di tutte le app. Attendi che finisca, poi riprova.",
    "全部更新进行中，等它跑完再更新。":
        "È in corso l'aggiornamento di tutte le app. Attendi che finisca prima di aggiornare.",
    "上次刷新失败：%@": "Ultimo aggiornamento non riuscito: %@",
    "已停止更新：成功 %d 个，剩余 %d 个未更新。":
        "Aggiornamento interrotto: %d riuscite, %d rimanenti non aggiornate.",
    "%d source":
        "%d sorgente",
    "%d sources":
        "%d sorgenti",
    "Update to %@":
        "Aggiorna a %@",
    "Update now": "Aggiorna ora",
    "Install %@ %@?":
        "Installare %@ %@?",
    "Version %@ · from %@":
        "Versione %@ · da %@",
    "%@ installed · %@ available":
        "%@ installata · %@ disponibile",
    "%@ installed · up to date":
        "%@ installata · aggiornata",
    "That source is already added.":
        "Questa sorgente è già stata aggiunta.",
    "The source answered with HTTP %d.":
        "La sorgente ha risposto con HTTP %d.",
    "Couldn't reach the source: %@":
        "Impossibile raggiungere la sorgente: %@",
    "That isn't a source link. Paste the whole https:// address of the source.":
        "Questo non è un link di una sorgente. Incolla l'intero indirizzo https:// della sorgente.",
    "That link didn't return a source. It has to be the source's JSON file itself.":
        "Quel link non ha restituito una sorgente. Deve essere il file JSON della sorgente.",
    "Downloads the IPA from the source, then signs it with your Apple ID and installs it, as a custom .ipa would be.":
        "Scarica l'IPA dalla sorgente, poi lo firma con il tuo Apple ID e lo installa, come un .ipa personalizzato.",
    "This version is older than the newest one. It's installed over the copy on this iPhone, which may not open data a newer version saved.":
        "Questa versione è più vecchia dell'ultima. Viene installata sopra la copia su questo iPhone, che potrebbe non aprire i dati salvati da una versione più recente.",
    "This version is older than the one on this iPhone (%@). Installed over it, it may not open data the newer version saved.":
        "Questa versione è più vecchia di quella su questo iPhone (%@). Installata sopra, potrebbe non aprire i dati salvati dalla versione più recente.",

    // MARK: - JIT

    "%@ has the JIT memory it asked for, so SideInstaller let go of it. JIT stays on until it quits.":
        "%@ ha la memoria JIT che ha chiesto, quindi SideInstaller si è scollegato. Il JIT resta attivo finché l'app non si chiude.",
    "%@ of JIT memory prepared": "%@ di memoria JIT preparata",
    "%d app can use JIT": "%d app può usare il JIT",
    "%d apps can use JIT": "%d app possono usare il JIT",
    "Attach and detach": "Collega e scollega",
    "Attaching the debugger": "Collegamento del debugger",
    "Auto: %@": "Automatica: %@",
    "Connecting to this iPhone's debugger": "Connessione al debugger di questo iPhone",
    "Couldn't open %@ under the debugger: %@": "Impossibile aprire %@ con il debugger: %@",
    "Couldn't reach the debugger on this iPhone: %@":
        "Impossibile raggiungere il debugger di questo iPhone: %@",
    "Enable JIT": "Attiva JIT",
    "Continue JIT for %@": "Continua JIT per %@",
    "JIT is on for %@ until it quits.": "Il JIT è attivo per %@ finché non si chiude.",
    "JIT is on. SideInstaller stays attached while %@ runs: keep SideInstaller in the background, since closing it ends JIT.":
        "Il JIT è attivo. SideInstaller resta collegato mentre %@ è in esecuzione: lascia SideInstaller in background, perché chiuderlo termina il JIT.",
    "JIT needs Developer Mode. Turn it on under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "Il JIT richiede la Modalità sviluppatore. Attivala in Impostazioni › Privacy e sicurezza › Modalità sviluppatore, e confermala dopo il riavvio.",
    "JIT on for %@": "JIT attivo per %@",
    "Legacy": "Legacy",
    "No app on this iPhone is signed for development, which a debugger needs. Install the app with SideStore or SideInstaller, which sign apps that way, then load the apps again.":
        "Nessuna app su questo iPhone è firmata per lo sviluppo, cosa che serve a un debugger. Installa l'app con SideStore o SideInstaller, che firmano le app così, poi ricarica le app.",
    "No apps can use JIT": "Nessuna app può usare il JIT",
    "Opening %@": "Apertura di %@",
    "Quit %@": "Chiudi %@",
    "The debugger couldn't attach to %@ (%@). Install it again with SideStore or SideInstaller, which sign apps so a debugger can attach.":
        "Il debugger non è riuscito a collegarsi a %@ (%@). Reinstallala con SideStore o SideInstaller, che firmano le app in modo che un debugger possa collegarsi.",
    "The debugger lost %@ (%@). Open it with JIT again.":
        "Il debugger ha perso %@ (%@). Riaprila con il JIT.",
    "Universal": "Universale",

    // MARK: - Batch install, history empty state & clear-downloads failures (0.9.151)

    "安装所选": "Installa selezionati",
    "正在安装第 %d/%d 个：%@": "Installazione %d/%d: %@",
    "批量安装完成：%d 个已安装。": "Installazione batch completata: %d installate.",
    "批量安装完成：成功 %d 个，失败 %d 个。失败：%@": "Installazione batch completata: %d riuscite, %d non riuscite. Non riuscite: %@",
    "等 %d 个": "e altri %d",
    "其中 %d 个不是 IPA，已跳过。": "%d non erano IPA e sono stati ignorati.",
    "已有安装在进行，先等当前安装完成再批量安装。": "Un’installazione è già in corso. Attendi che finisca prima di installare in batch.",
    "已有安装在进行，先等当前安装完成再试。": "Un’installazione è già in corso. Attendi che finisca prima di riprovare.",
    "正在签名，等它跑完再批量安装。": "Firma in corso. Attendi che finisca prima di installare in batch.",
    "Installed apps will be listed here.": "Le app installate saranno elencate qui.",
    "以下 %d 个删除失败：%@": "Impossibile eliminare %d file: %@",

    // MARK: - F1 source toggle, F2 source export/import & F3 download rename (0.9.152)

    "Enabled": "Attiva",
    "Names can't be empty, contain /, or start with .": "I nomi non possono essere vuoti, contenere / o iniziare con .",
    "Export sources": "Esporta fonti",
    "Import sources": "Importa fonti",
    "The clipboard has no source list to import.": "Negli appunti non c'è un elenco di fonti da importare.",
    "Imported %d, already added %d, failed %d.": "%d importate, %d già aggiunte, %d non riuscite.",

    // MARK: - F3 update-all, F4 batch move & F5 log export (0.9.154)

    "全部更新": "Aggiorna tutto",
    "正在更新第 %d/%d 个：%@": "Aggiornamento %d/%d: %@",
    "正在读取已装 App…": "Lettura delle app installate…",
    "全部更新完成：%d 个已更新。": "Aggiornamenti completati: %d aggiornate.",
    "全部更新完成：成功 %d 个，失败 %d 个。失败：%@": "Aggiornamenti completati: %d riusciti, %d non riusciti. Non riusciti: %@",
    "移动": "Sposta",
    "已移动 %d 个。": "%d spostati.",
    "已移动 %d 个，失败 %d 个。失败：%@": "%d spostati, %d non riusciti. Non riusciti: %@",
    "导出日志": "Esporta registro",

    // MARK: - F-C download speed/ETA & F-G Wi-Fi only downloads (0.9.156)

    "%@/s": "%@/s",
    "%@ left": "restano %@",
    "Download over cellular?": "Scaricare con dati cellulare?",
    "Size: %@": "Dimensioni: %@",
    "Size unknown": "Dimensioni sconosciute",
    "You're on cellular data. This download will use your mobile data.": "Stai usando i dati cellulare. Questo download consumerà i tuoi dati mobili.",
    "Wi-Fi only downloads": "Download solo su Wi-Fi",
    "When on, a download over cellular data asks first, so a large IPA doesn't use your mobile data.": "Se attivo, un download con dati cellulare chiede prima conferma, così un IPA grande non consuma i tuoi dati mobili.",
    "Downloads": "Download",

    // MARK: - F-3 enterprise certificate expiry notice (0.9.157)

    "Enterprise certificate expiring": "Certificato aziendale in scadenza",
    "The enterprise certificate expires on %@. Re-import it in time.": "Il certificato aziendale scade il %@. Reimportalo in tempo.",
    "The enterprise provisioning profile expires on %@. Re-import it in time.": "Il profilo di provisioning aziendale scade il %@. Reimportalo in tempo.",

    // MARK: - 0.9.159: delete after install, downgrade check, dev-cert notice

    "Delete the IPA after installing": "Elimina l’IPA dopo l’installazione",
    "Automatically clean up old versions after installing": "Pulisci automaticamente le vecchie versioni dopo l'installazione",
    "Deletes the source IPA after a successful install. Files used for renewal are kept.": "Elimina l’IPA di origine dopo un’installazione riuscita. I file usati per il rinnovo vengono conservati.",
    "After a successful install, older versions of the same app are deleted automatically. Renewal sources are kept.": "Dopo un'installazione riuscita, le vecchie versioni della stessa app vengono eliminate automaticamente. Le fonti di rinnovo vengono conservate.",
    "Install an older version?": "Installare una versione precedente?",
    "Installed: %@ · This IPA: %@": "Installata: %@ · Questo IPA: %@",
    "Couldn't read their iPhone's iOS version. Reconnect and try again — installing without it could put an app their iPhone can't run on it.": "Non è stato possibile leggere la versione di iOS del loro iPhone. Riconnettiti e riprova: installare senza conoscerla potrebbe installare un’app che il loro iPhone non può eseguire.",
    "Development certificate expiring": "Certificato di sviluppo in scadenza",
    "The development certificate \"%@\" expires on %@. Renew it in time, or installs will fail.": "Il certificato di sviluppo “%@” scade il %@. Rinnovalo in tempo, altrimenti le installazioni non riusciranno.",
    "This IPA asks for %@, which a free Apple ID certificate can't provide. Those features will silently stop working after install.": "Questo IPA richiede %@, che un certificato Apple ID gratuito non può fornire. Queste funzioni smetteranno silenziosamente di funzionare dopo l'installazione.",
    "Before you install": "Prima dell'installazione",
    "Reinstall all": "Reinstalla tutto",
    "Reinstall all finished: %d succeeded, %d failed, %d skipped.": "Reinstallazione completata: %d riuscite, %d non riuscite, %d ignorate.",
    "Failed: %@": "Non riuscite: %@",
    "Still getting ready. Try again in a moment.": "Preparazione in corso. Riprova tra un momento.",

    // MARK: - 0.9.161: uninstall, clean up old versions, last-checked, partial pairing write

    "Uninstall": "Disinstalla",
    "Uninstall %@?": "Disinstallare %@?",
    "This removes %@ from this iPhone, including its data.": "Rimuove %@ da questo iPhone, inclusi i suoi dati.",
    "SideInstaller can't uninstall itself.": "SideInstaller non può disinstallare sé stesso.",
    "Clean up old versions": "Pulisci vecchie versioni",
    "Clean up %d old versions?": "Pulire %d vecchie versioni?",
    "Only the newest version of each app is kept. Deleted files can't be recovered.": "Viene conservata solo la versione più recente di ogni app. I file eliminati non possono essere recuperati.",
    "Cleaned up %d old versions.": "%d vecchie versioni eliminate.",
    "Failed to delete %d files: %@": "Impossibile eliminare %d file: %@",
    "%d renewal source files were skipped.": "%d file di origine per il rinnovo ignorati.",
    "Including %d signed IPAs installed via enterprise install.": "Di cui %d IPA firmati installati tramite installazione enterprise.",
    "The source will be removed, along with its cached data and last checked time.": "L'origine verrà rimossa, insieme ai dati memorizzati nella cache e all'ora dell'ultimo controllo.",
    "No old versions to clean up.": "Nessuna vecchia versione da pulire.",
    "%d files skipped (in use or needed for renewal).": "%d file ignorati (in uso o necessari per il rinnovo).",
    "%d files couldn't be deleted: %@": "Impossibile eliminare %d file: %@",
    "上次巡检：%@": "Ultimo controllo: %@",
    "Checked just now": "Controllato ora",
    "Checked %d minutes ago": "Controllato %d minuti fa",
    "Checked %d hours ago": "Controllato %d ore fa",
    "Checked %d days ago": "Controllato %d giorni fa",
    "Pairing file installed into %@, but couldn't be written into %@.": "File di abbinamento installato in %@, ma impossibile scriverlo in %@.",

    // 0.9.164
    "Loop route": "Ripeti il percorso in loop",
    "Newer than installed %@": "Più recente della versione installata %@",
    "Older than installed %@": "Meno recente della versione installata %@",
    "Same as installed %@": "Uguale alla versione installata %@",
    "Show in Downloads": "Mostra in Download",
    "Timed out waiting for the install slot — the download was discarded. Try again.": "Tempo di attesa per lo slot di installazione scaduto — il download è stato eliminato. Riprova.",
    "Still installing — check the Install page for progress.": "Installazione ancora in corso — controlla la pagina Installazione per i progressi.",
    "Installing — tap to cancel": "Installazione in corso — tocca per annullare",

    // 0.9.166
    "All": "Tutto",
    "Succeeded": "Riusciti",
    "Restore real location when done": "Ripristina la posizione reale al termine",
    "移动“%@”？": "Spostare \"%@\"?",
    "This is the IPA on the Install tab. Moving it empties that slot — install it from its new folder instead.": "Questo è l'IPA nella scheda Installa. Spostarlo svuota quello slot — installalo invece dalla sua nuova cartella.",
    "Move": "Sposta",
    "其中 %d 个因拒绝降级而跳过。": "%d ignorati per aver rifiutato il downgrade.",

    // 0.9.167
    "Folder": "Cartella",
    "Export history": "Esporta cronologia",
    "No files match the current filter.": "Nessun file corrisponde al filtro corrente.",

    // 0.9.174
    "Retry all": "Riprova tutto",
    "Skip": "Salta",
    "Clear all": "Cancella tutto",
    "Clear all failed downloads?": "Eliminare tutti i download non riusciti?",
    "全部更新进行中，等它跑完再安装。": "È in corso un aggiornamento di tutte le app. Attendi che finisca prima di installare.",
    "其中 %d 个已跳过。": "Di cui %d saltate.",

    // 0.9.178
    "从未巡检": "Mai eseguita",
    "上次自动续签：%@": "Ultimo rinnovo automatico: %@",

    // 0.9.179
    "Choose how to sign": "Scegli come firmare",
    "Enterprise signing keeps the Bundle ID unchanged.": "La firma con il certificato aziendale mantiene invariato il Bundle ID.",
    "Apple ID signing changes the Bundle ID to “original ID.team ID”, so it installs as a second icon.": "La firma con l'ID Apple cambia il Bundle ID in “ID originale.ID team” e installa una seconda icona.",
    "Update to %@ · %@": "Aggiorna a %@ · %@",

    // 0.9.182
    "从未自动续签": "Mai rinnovato automaticamente",
    "粘贴": "Incolla",
    "Recent links": "Link recenti",
    "Clear recent links": "Cancella link recenti",
    "Copy Bundle ID": "Copia Bundle ID",

    // 0.9.187: Files page search placeholder + others/system file groups.
    "搜索文件名 / App 名 / Bundle ID": "Cerca per nome file, app o Bundle ID",
    "系统文件": "File di sistema",
    "其他文件": "Altri file",

    // MARK: - Mobile Data Mode (beta)

    "Next, SideInstaller signs in to Apple, downloads the app and has Apple sign it, which needs the internet.":
        "Ora SideInstaller accede ad Apple, scarica l'app e la fa firmare da Apple: serve internet.",
    "Next, SideInstaller signs in to Apple, which needs the internet.":
        "Ora SideInstaller accede ad Apple: serve internet.",
    "Next, Apple signs the app, which needs the internet.":
        "Ora Apple firma l'app: serve internet.",
    "Next, SideInstaller downloads the developer disk image, which needs the internet.":
        "Ora SideInstaller scarica la developer disk image: serve internet.",
    "Next, Apple signs the developer disk image for this iPhone, which needs the internet.":
        "Ora Apple firma la developer disk image per questo iPhone: serve internet.",
    "Try Mobile Data Mode?":
        "Provare la Modalità dati cellulare?",
    "This iPhone is on mobile data, not Wi-Fi, and iOS doesn't accept new connections from LocalDevVPN then.":
        "Questo iPhone usa i dati cellulare, non il Wi-Fi, e in quel caso iOS non accetta nuove connessioni da LocalDevVPN.",
    "Mobile Data Mode works around that with Airplane Mode: you turn it on while SideInstaller connects, and off again when SideInstaller needs the internet. SideInstaller tells you when.":
        "La Modalità dati cellulare lo aggira con la modalità aereo: la attivi mentre SideInstaller si connette e la disattivi quando SideInstaller ha bisogno di internet. Te lo dice SideInstaller.",
    "Wi-Fi is the stable way, and the safer one. To use it, turn on Wi-Fi and try again.":
        "Il Wi-Fi è il modo stabile, e il più sicuro. Per usarlo, attiva il Wi-Fi e riprova.",
    "Try Mobile Data Mode":
        "Prova la Modalità dati cellulare",
    "Use Wi-Fi Instead":
        "Usa il Wi-Fi",
    "Turn on Airplane Mode":
        "Attiva la modalità aereo",
    "The connection SideInstaller kept has closed, so it needs a new one.":
        "La connessione che SideInstaller teneva aperta si è chiusa, quindi ne serve una nuova.",
    "Open Control Center: swipe down from the top-right corner of the screen.":
        "Apri Centro di Controllo: scorri verso il basso dall'angolo in alto a destra dello schermo.",
    "Tap Airplane Mode to turn it on. Leave Wi-Fi off and LocalDevVPN connected.":
        "Tocca Modalità aereo per attivarla. Lascia il Wi-Fi spento e LocalDevVPN connessa.",
    "Come back to SideInstaller. It carries on by itself.":
        "Torna su SideInstaller. Prosegue da solo.",
    "Then pair this iPhone with SideInstaller in Settings, as usual.":
        "Poi abbina questo iPhone a SideInstaller in Impostazioni, come al solito.",
    "Connecting in Airplane Mode":
        "Connessione in modalità aereo",
    "Keep Airplane Mode on until SideInstaller asks you to turn it off.":
        "Tieni attiva la modalità aereo finché SideInstaller non ti chiede di disattivarla.",
    "Turn off Airplane Mode":
        "Disattiva la modalità aereo",
    "SideInstaller is connected, and keeps its connection once mobile data is back.":
        "SideInstaller è connesso e mantiene la connessione quando tornano i dati cellulare.",
    "Open Control Center again.":
        "Apri di nuovo Centro di Controllo.",
    "Tap Airplane Mode to turn it off.":
        "Tocca Modalità aereo per disattivarla.",
    "Come back to SideInstaller. It carries on once mobile data is back.":
        "Torna su SideInstaller. Prosegue appena tornano i dati cellulare.",
    "You can turn off Airplane Mode":
        "Puoi disattivare la modalità aereo",
    "SideInstaller is done with Airplane Mode for now, and keeps its connection for what you do next. Turn Airplane Mode off whenever you like.":
        "Per ora SideInstaller non ha più bisogno della modalità aereo e mantiene la connessione per quello che farai dopo. Disattiva la modalità aereo quando vuoi.",
    "Waiting for Airplane Mode…":
        "In attesa della modalità aereo…",
    "Airplane Mode is on, but LocalDevVPN isn't connected. Open it and connect it again.":
        "La modalità aereo è attiva, ma LocalDevVPN non è connessa. Aprila e connettila di nuovo.",
    "Waiting for mobile data…":
        "In attesa dei dati cellulare…",
    // 0.9.195: cellular-install dial wait / pre-sign link check.
    "Waiting for the device pairing port…":
        "In attesa della porta di abbinamento del dispositivo…",
    "Install failed — see the steps below.":
        "Installazione non riuscita — vedi i passaggi qui sotto.",
    "The device link dropped before signing, and re-dialling it failed (%@). Signing didn't start.":
        "Il collegamento al dispositivo si è interrotto prima della firma e la riconnessione non è riuscita (%@). La firma non è iniziata.",
    "This iPhone is on mobile data. Continue in SideInstaller to use Mobile Data Mode.":
        "Questo iPhone usa i dati cellulare. Continua in SideInstaller per usare la Modalità dati cellulare.",
    "Mobile data":
        "Dati cellulare",
    "Mobile Data Mode":
        "Modalità dati cellulare",
    "Import a GPX, KML or GeoJSON file, or a list of coordinates, and the device moves along it at the speed you pick. When it ends, the device stays at its last point, unless restoring the real location when done is on.":
        "Importa un file GPX, KML o GeoJSON, oppure un elenco di coordinate, e il dispositivo lo percorre alla velocità scelta. Alla fine resta all’ultimo punto, a meno che non sia attivo il ripristino della posizione reale.",
    "Refresh location service": "Aggiorna il servizio di posizione",
    "Refreshing… %ds": "Aggiornamento… %ds",
    "Location refresh timed out — the session may have closed. Try again.": "Aggiornamento della posizione scaduto: la sessione potrebbe essersi chiusa. Riprova.",
    "No simulated location to refresh yet — set one first.": "Ancora nessuna posizione simulata da aggiornare: impostane prima una.",
    // 0.9.197: self-update exit note + landed/failed report; duplicate
    // cleanup now groups by bundle ID (duplicates vs old versions).
    "The app will quit once while updating — that's normal. Reopen it afterwards and you'll be on the new version.": "L'app si chiuderà una volta durante l'aggiornamento — è normale. Riaprila dopo e sarai sulla nuova versione.",
    "Updated to %@ — you're on the latest version.": "Aggiornato a %@ — sei sull'ultima versione.",
    "Self-update to %@ didn't finish — tap Check for updates to try again.": "L'aggiornamento a %@ non è andato a buon fine — tocca «Cerca aggiornamenti» per riprovare.",
    "Found %d duplicate groups and %d old-version groups. %d old copies will be deleted. The newest version in each group is kept. This can't be undone.": "Trovati %d gruppi duplicati e %d gruppi di vecchie versioni. Verranno eliminate %d vecchie copie. Di ogni gruppo viene conservata la versione più recente. Questa azione non può essere annullata.",
    "Clean up old copies (%d)": "Elimina vecchie copie (%d)",
    "Cleaned up %d old copies.": "%d vecchie copie eliminate.",
    "Clean up duplicates & old versions": "Elimina duplicati e vecchie versioni",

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


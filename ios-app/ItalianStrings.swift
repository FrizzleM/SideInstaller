import Foundation

/// Italian translations (same rules as `spanishStrings`).

let italianStrings: [String: String] = [

    // MARK: - Shared

    "Cancel": "Annulla",
    "Copy": "Copia",
    "Copy logs": "Copia log",
    "Email": "Email",
    "Password": "Password",
    "Install": "Installa",
    "Installing": "Installazione in corso",
    "Cancelling": "Annullamento in corso",
    "Installed": "Installato",
    "Something went wrong": "Qualcosa è andato storto",
    "an app by Frizzle": "un'app di Frizzle",
    "device": "dispositivo",

    // MARK: - Welcome

    "I have accepted the": "Ho letto e accetto i",
    "Start": "Inizia",

    // Pre-iOS 27: the pairing file has to be imported

    "You'll need a pairing file": "Ti servirà un file di abbinamento",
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
    "The Apple ID can't be changed while an app is being installed or refreshed.":
        "L'Apple ID non si può cambiare mentre un'app viene installata o rinnovata.",
    "Edit": "Modifica",
    "Remove": "Rimuovi",
    "No Apple ID saved yet. Add one and SideInstaller will use it for every sign-in.":
        "Nessun Apple ID salvato. Aggiungine uno e SideInstaller lo userà per ogni accesso.",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in. Swipe a row to edit its password or remove it.":
        "Salvato nel portachiavi di questo iPhone e inviato solo ad Apple durante l'accesso. Scorri una riga per modificarne la password o per rimuoverla.",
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
    "Submit": "Invia",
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

    "Update available": "Aggiornamento disponibile",
    "SideInstaller %@ is available — you're on %@.":
        "SideInstaller %@ è disponibile — tu hai la %@.",
    "Get the latest version": "Scarica l'aggiornamento",

    // Release notes (About, the update banner's "What's new")

    "Release notes": "Note di rilascio",
    "What changed in each version, from GitHub.": "Cosa è cambiato in ogni versione, da GitHub.",
    "New": "Nuova",
    "No notes for this version.": "Nessuna nota per questa versione.",
    "View on GitHub": "Vedi su GitHub",
    "Open on GitHub": "Apri su GitHub",
    "Couldn't load the release notes. Check your connection and try again.":
        "Impossibile caricare le note di rilascio. Controlla la connessione e riprova.",
    "GitHub is limiting requests from this network. Try again in a few minutes.":
        "GitHub sta limitando le richieste da questa rete. Riprova tra qualche minuto.",

    "From the website": "Dal sito web",
    "Sign it with your Apple ID": "Firmala con il tuo Apple ID",
    "Install it in LiveContainer": "Installala in LiveContainer",
    "LiveContainer isn't installed on this iPhone.": "LiveContainer non è installato su questo iPhone.",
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
    "Downloading… %@": "Download… %@",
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
    "Success: last steps": "Fatto: ultimi passaggi",
    "Action needed": "Serve il tuo intervento",
    "Step %@ of %@": "Passaggio %@ di %@",
    "Show all steps": "Mostra tutti i passaggi",
    "Show fewer steps": "Mostra meno passaggi",

    // MARK: - LocalDevVPN

    "LocalDevVPN isn't connected. Connect it, then try again.":
        "LocalDevVPN non è connessa. Connettila e riprova.",

    // MARK: - Install steps

    "Check the connection": "Controllare la connessione",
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
    "Couldn't write into %@. The pairing file went into %@.":
        "Impossibile scrivere in %@. Il file di abbinamento è stato installato in %@.",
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
    "iOS %@ can't create its own pairing file — that needs iOS %@. Import one made on a computer under “Pairing file”, then try again.":
        "iOS %@ non può creare il proprio file di abbinamento: serve iOS %@. Importane uno creato su un computer in “File di abbinamento”, poi riprova.",

    // MARK: - Pairing service status

    "not paired": "non abbinato",
    "connected": "connesso",
    "requesting Local Network…": "richiesta di accesso alla rete locale…",
    "Local Network denied": "accesso alla rete locale negato",
    "waiting for device…": "in attesa del dispositivo…",
    "advertising — open Settings › Privacy & Security › Developer Mode":
        "in ascolto — apri Impostazioni › Privacy e sicurezza › Modalità sviluppatore",
    "enter PIN %@ in Settings": "inserisci il PIN %@ in Impostazioni",
    "paired: %@ (%dB)": "abbinato: %@ (%d B)",
    "failed: empty pairing file": "errore: file di abbinamento vuoto",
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
    "This certificate has no serial number, so it can't be exported.":
        "Questo certificato non ha un numero di serie, quindi non può essere esportato.",
    "Only the certificate SideInstaller signs with can be exported: the private key of any other stays on the device that asked Apple for it.":
        "Si può esportare solo il certificato con cui firma SideInstaller: la chiave privata di ogni altro resta sul dispositivo che l'ha chiesto ad Apple.",
    "Couldn't export the certificate: %@": "Impossibile esportare il certificato: %@",
    "Export certificate": "Esporta il certificato",
    "Password (optional)": "Password (facoltativa)",
    "Export": "Esporta",
    "Exporting": "Esportazione",
    "Saves this certificate and its private key as a .p12 file, for another signing app or a computer to sign with. Choose a password, which you'll need to import the file, or leave it empty: signing apps import it without one, but a Mac won't. Keep the file to yourself.":
        "Salva questo certificato e la sua chiave privata in un file .p12, con cui un'altra app di firma o un computer può firmare. Scegli una password, che ti servirà per importare il file, oppure lascia il campo vuoto: le app di firma lo importano anche senza, un Mac invece no. Non darlo a nessuno.",
    "SideInstaller can export only the certificate it signs with, and none of these is it: a certificate's private key stays on the device that asked Apple for it.":
        "SideInstaller può esportare solo il certificato con cui firma, e nessuno di questi lo è: la chiave privata di un certificato resta sul dispositivo che l'ha chiesto ad Apple.",
    "SideInstaller signs with this one": "SideInstaller firma con questo",
    "SideInstaller itself is signed with this one": "SideInstaller stesso è firmato con questo",

    // MARK: - SideStore's certificate (sidestore://certificate)

    "Use SideStore's certificate": "Usa il certificato di SideStore",
    "Checking the certificate": "Verifica del certificato",
    "SideStore opens and sends back its certificate. SideInstaller then signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideStore si apre e restituisce il suo certificato. Poi SideInstaller firma anche con quello, così con un Apple ID gratuito nessuna delle due app deve revocare quello dell'altra.",
    "Apple won't issue a second signing certificate for this Apple ID. If you're signed in to SideStore with it, SideInstaller can sign with SideStore's certificate too, and nothing is revoked. Otherwise, revoke the one it has: the install then continues, but it can't be undone.":
        "Apple non rilascia un secondo certificato di firma per questo Apple ID. Se hai effettuato l'accesso a SideStore con questo Apple ID, SideInstaller può firmare anche con il certificato di SideStore, senza revocare nulla. Altrimenti revoca quello che c'è: l'installazione prosegue, ma è un'operazione irreversibile.",
    "If you're signed in to SideStore with this Apple ID, tap “Use SideStore's certificate” above: SideInstaller signs with that one too, and nothing is revoked.":
        "Se hai effettuato l'accesso a SideStore con questo Apple ID, tocca “Usa il certificato di SideStore” qui sopra: SideInstaller firma anche con quello e non viene revocato nulla.",
    "SideInstaller signs with “%@” from now on. Nothing was revoked, so the apps already signed with it keep working.":
        "D'ora in poi SideInstaller firma con “%@”. Non è stato revocato nulla, quindi le app già firmate con esso continuano a funzionare.",
    "SideInstaller already signs with “%@”.": "SideInstaller firma già con “%@”.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (SideStore may be signed in with a different one). Nothing was changed.":
        "Quel certificato non è di questo Apple ID: è stato revocato, oppure appartiene a un altro Apple ID (forse SideStore ha effettuato l'accesso con un altro). Non è stato modificato nulla.",
    "The certificate siboot left isn't one of this Apple ID's: it has been revoked, or siboot signed in with another Apple ID. Nothing was changed.":
        "Il certificato lasciato da siboot non è di questo Apple ID: è stato revocato, oppure siboot ha effettuato l'accesso con un altro Apple ID. Non è stato modificato nulla.",
    "The certificate siboot left couldn't be opened with the password it left. Nothing was changed. Install SideInstaller again with siboot to sign with the same certificate.":
        "Il certificato lasciato da siboot non si è aperto con la password lasciata insieme. Non è stato modificato nulla. Reinstalla SideInstaller con siboot per firmare con lo stesso certificato.",
    "Couldn't use that certificate: %@": "Impossibile usare quel certificato: %@",
    "SideStore isn't installed on this iPhone, so there's no certificate to get from it.":
        "SideStore non è installato su questo iPhone, quindi non c'è nessun certificato da prendere.",
    "SideStore didn't send its certificate. If you haven't signed in to SideStore yet, it has none: sign in there with this Apple ID, then try again.":
        "SideStore non ha inviato il suo certificato. Se non hai ancora effettuato l'accesso a SideStore, non ne ha nessuno: accedi lì con questo Apple ID, poi riprova.",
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
    "Downloading the developer disk image… %d%%": "Download della developer disk image… %d%%",
    "Setting": "Impostazione",
    "Reset to real location": "Torna alla posizione reale",
    "Some apps can tell": "Alcune app se ne accorgono",
    "iOS marks a location set this way as simulated, and any app that asks can see that. Attendance apps, banks and some games may refuse it. SideInstaller can't hide the mark: to use one of them, reset to the real location first, then open it again.":
        "iOS segnala come simulata una posizione impostata così, e qualsiasi app che lo chieda può vederlo. Le app per le presenze, le banche e alcuni giochi possono rifiutarla. SideInstaller non può nascondere questa indicazione: per usarne una, torna prima alla posizione reale, poi riaprila.",
    "Location set to %@.": "Posizione impostata su %@.",
    "Location reset. The device is using its own again.":
        "Posizione ripristinata. Il dispositivo usa di nuovo la sua.",
    "That isn't a valid coordinate.": "Quella coordinata non è valida.",
    "Location session closed — set it up again.":
        "La sessione di posizione è chiusa: preparala di nuovo.",
    "Downloading %@ failed (HTTP %d).": "Il download di %@ non è riuscito (HTTP %d).",
    "Couldn't build the download URL for %@.": "Impossibile costruire l'URL di download per %@.",

    // Location › saved places and GPX routes.
    "Saved places": "Luoghi salvati",
    "Save this place": "Salva questo luogo",
    "Rename this place": "Rinomina questo luogo",
    "Rename": "Rinomina",
    "Name": "Nome",
    "Show on map": "Mostra sulla mappa",
    "Tap Save under the map to keep the spot under the pin. Tapping a saved place sets it straight away.":
        "Tocca Salva sotto la mappa per tenere il punto sotto la puntina. Toccando un luogo salvato lo imposti subito.",
    "Play a GPX route": "Riproduci un percorso GPX",
    "Import a GPX, KML or GeoJSON file, or a list of coordinates, and the device moves along it at the speed you pick, then stays at its last point.":
        "Importa un file GPX, KML o GeoJSON, o un elenco di coordinate: il dispositivo lo percorre alla velocità che scegli, poi resta sull'ultimo punto.",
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
    "Route paused · %d%%": "Percorso in pausa · %d%%",
    "Pause": "Pausa",
    "Resume": "Riprendi",
    "At the end": "Alla fine",
    "Stay there": "Resta lì",
    "Start again": "Ricomincia",
    "Go back to the real location": "Torna alla posizione reale",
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
    "The route server couldn't plan this route (%@).":
        "Il server dei percorsi non è riuscito a pianificare questo percorso (%@).",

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
    "Beta": "Beta",
    "Recommended": "Consigliati",
    "Select all": "Seleziona tutto",
    "None": "Nessuno",
    "Value|None": "Nessuno",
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
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). Under Tools › Certificates, use SideStore's certificate or revoke that one, then refresh again.":
        "Apple non rilascia un certificato di firma per questo Apple ID: segnala che ne esiste già uno (errore 7460). In Strumenti › Certificati usa il certificato di SideStore o revoca quello, poi rinnova di nuovo.",
    "An install is already running. Wait for it to finish, then refresh.":
        "C'è già un'installazione in corso. Aspetta che finisca, poi rinnova.",
    "Getting ready": "Preparazione",
    "Stopping after this app": "In arresto dopo questa app",
    "Refreshing %@": "Rinnovo di %@",
    "Signed by team %@, not the one you're signed in as — refreshing it here would install a second copy.":
        "Firmata dal team %@, non da quello con cui hai fatto accesso: rinnovarla qui installerebbe una seconda copia.",
    "Refreshed. Its seven days start again now.":
        "Rinnovata. I suoi sette giorni ripartono adesso.",
    "Nothing was refreshed.": "Non è stato rinnovato niente.",
    "Refreshed %d of %d apps.": "Rinnovate %d app su %d.",
    "Refresh all apps?": "Rinnovare tutte le app?",
    "Refresh all": "Rinnova tutte",
    "My apps|Refresh": "Rinnova",
    "%@ will be signed again with your Apple ID and installed over the copy on this device. It keeps its data, and its seven days start over.":
        "%@ verrà firmata di nuovo con il tuo Apple ID e installata sopra la copia presente su questo dispositivo. Mantiene i suoi dati e i suoi sette giorni ripartono.",
    "%d apps will be signed again with your Apple ID and installed over the copies on this device. They keep their data, and their seven days start over.":
        "%d app verranno firmate di nuovo con il tuo Apple ID e installate sopra le copie presenti su questo dispositivo. Mantengono i loro dati e i loro sette giorni ripartono.",
    "%@ will get a new provisioning profile from Apple, so its seven days start over. If that isn't enough, it's signed and installed again. It keeps its data.":
        "%@ riceverà un nuovo profilo di provisioning da Apple e i suoi sette giorni ripartiranno. Se non basta, verrà firmata e installata di nuovo. Mantiene i suoi dati.",
    "%d apps will get new provisioning profiles from Apple, so their seven days start over. Where that isn't enough, the app is signed and installed again. They keep their data.":
        "%d app riceveranno nuovi profili di provisioning da Apple e i loro sette giorni ripartiranno. Dove non basta, l'app verrà firmata e installata di nuovo. Mantengono i loro dati.",
    "%@ will be signed again with your certificate and installed over the copy on this device. It keeps its data.":
        "%@ verrà firmata di nuovo con il tuo certificato e installata sopra la copia presente su questo dispositivo. Mantiene i suoi dati.",
    "%d apps will be signed again with your certificate and installed over the copies on this device. They keep their data.":
        "%d app verranno firmate di nuovo con il tuo certificato e installate sopra le copie presenti su questo dispositivo. Mantengono i loro dati.",
    "%d app can be refreshed from this page.":
        "%d app può essere rinnovata da questa pagina.",
    "%d apps can be refreshed from this page.":
        "%d app possono essere rinnovate da questa pagina.",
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
    "No matching profile": "Nessun profilo corrispondente",
    "Expires today": "Scade oggi",
    "Expires tomorrow": "Scade domani",
    "Expires in %d days — %@": "Scade tra %d giorni — %@",
    "Expired %@": "Scaduto il %@",
    "Unused profiles": "Profili inutilizzati",
    "Issued to App IDs no installed app is running on, by whichever app or service signed them. iOS keeps each until it runs out.":
        "Rilasciati per App ID su cui non gira nessuna app installata, da qualunque app o servizio li abbia firmati. iOS tiene ciascuno fino alla scadenza.",
    "Older profiles": "Profili più vecchi",
    "Bundle identifier": "Identificativo bundle",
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
    "The link to their iPhone didn't come up: %@":
        "Il collegamento con il loro iPhone non si è aperto: %@",
    "%d%% downloaded": "%d%% scaricato",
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

    "Couldn't download %@: %@": "Impossibile scaricare %@: %@",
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
    "Open SideStore and sign in with the same Apple ID. Its pairing file is already in place.":
        "Apri SideStore e accedi con lo stesso Apple ID. Il suo file di abbinamento è già al suo posto.",
    "Open LiveContainer, go to its Settings tab, and tap “Import Certificate From SideStore”.":
        "Apri LiveContainer, vai nella sua scheda Settings e tocca “Import Certificate From SideStore”.",

    // MARK: - Settings

    "Settings": "Impostazioni",
    "Done": "Fine",
    "Language": "Lingua",
    "App language": "Lingua dell'app",
    "Main color": "Colore principale",
    "Secondary color": "Colore secondario",
    "Cards, popups and quiet buttons use a dark shade of it.": "Schede, popup e pulsanti secondari usano una sua tonalità scura.",
    "Custom": "Personalizzato",
    "Hex code": "Codice esadecimale",
    "Blue": "Blu",
    "Purple": "Viola",
    "Pink": "Rosa",
    "Red": "Rosso",
    "Orange": "Arancione",
    "Yellow": "Giallo",
    "Green": "Verde",
    "Teal": "Verde acqua",
    "Sounds": "Suoni",
    "Sound effects": "Effetti sonori",
    "Auto": "Automatica",
    // The Tunnel section: starting LocalDevVPN from here.
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic — the device just isn't listening on its pairing port. That port only opens while Developer Mode is on, and iOS asks for it again after every restart: turn it on under Settings › Privacy & Security › Developer Mode, then try again. If it's already on, pair this iPhone again under “Pairing file”.":
        "Qualcosa su %@:%d ha rifiutato la connessione, quindi il tunnel funziona: è il dispositivo che non è in ascolto sulla sua porta di abbinamento. Quella porta si apre solo con la Modalità sviluppatore attiva, e iOS la richiede di nuovo dopo ogni riavvio: attivala in Impostazioni › Privacy e sicurezza › Modalità sviluppatore, poi riprova. Se è già attiva, abbina di nuovo questo iPhone da “File di abbinamento”.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port: Developer Mode is off. Turn it on under Settings › Privacy & Security › Developer Mode (the iPhone restarts), then try again.":
        "Qualcosa su %@:%d ha rifiutato la connessione, quindi il tunnel funziona, ma questo iPhone non è in ascolto sulla sua porta di abbinamento: la Modalità sviluppatore è disattivata. Attivala in Impostazioni › Privacy e sicurezza › Modalità sviluppatore (l'iPhone si riavvia), poi riprova.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port, although Developer Mode is on. Pair this iPhone again under “Pairing file”, then try again. If it still fails, restart the iPhone.":
        "Qualcosa su %@:%d ha rifiutato la connessione, quindi il tunnel funziona, ma questo iPhone non è in ascolto sulla sua porta di abbinamento, anche se la Modalità sviluppatore è attiva. Abbina di nuovo questo iPhone da “File di abbinamento”, poi riprova. Se non funziona ancora, riavvia l'iPhone.",
    "Start LocalDevVPN when needed": "Avvia LocalDevVPN quando serve",
    "Start LocalDevVPN now": "Avvia LocalDevVPN adesso",

    "Downloaded IPAs": "IPA scaricati",
    "%@ used": "%@ occupati",
    "imported": "importato",
    "No downloaded IPAs. Ones you install from the Install tab are cached here.":
        "Nessun IPA scaricato. Quelli che installi dalla scheda Installa vengono conservati qui.",
    "Downloaded %@": "Scaricato il %@",
    "Added %@": "Aggiunto %@",
    "Delete this download?": "Eliminare questo download?",
    "Delete": "Elimina",
    "“%@” (%@) will be removed. You can download it again any time from the Install tab.":
        "“%@” (%@) verrà rimosso. Puoi riscaricarlo quando vuoi dalla scheda Installa.",
    "“%@” (%@) will be removed. SideInstaller can still refresh an app installed from it with a new provisioning profile, but can't sign the app again without this file.":
        "“%@” (%@) verrà rimosso. SideInstaller potrà ancora rinnovare un'app installata da questo file con un nuovo profilo di provisioning, ma senza il file non potrà firmarla di nuovo.",
    "Couldn't delete %@: %@": "Impossibile eliminare %@: %@",
    "Server": "Server",
    "Custom…": "Personalizzato…",
    "Server URL": "URL del server",
    "Anisette Server": "Server Anisette",
    "Starts with %@": "Parte da %@",
    "Auto starts with the server that signed in last, then tries the others, the ones most likely to work first.":
        "La modalità Automatica parte dal server con cui è riuscito l'ultimo accesso, poi prova gli altri, prima quelli che hanno più probabilità di funzionare.",
    "Only this server is tried. If it fails, so does sign-in: choose Auto to have SideInstaller try the others.":
        "Viene provato solo questo server. Se non funziona, l'accesso non riesce: scegli Automatica perché SideInstaller provi gli altri.",
    "Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let SideInstaller try the others when one fails.":
        "È stato provato solo il server scelto in Impostazioni › Server Anisette. Scegli Automatica lì perché SideInstaller provi gli altri quando uno non funziona.",
    "Apple refused the sign-in before checking your password (error -29004, “possible environment mismatch”). It isn't about your Apple ID or your password: Apple didn't accept the device details the anisette server sent. Try again later, pick another server in Settings › Anisette Server, or check for a SideInstaller update.":
        "Apple ha rifiutato l'accesso prima di controllare la password (errore -29004, “possible environment mismatch”). Non riguarda il tuo Apple ID né la password: Apple non ha accettato i dati del dispositivo inviati dal server Anisette. Riprova più tardi, scegli un altro server in Impostazioni › Server Anisette, oppure controlla se c'è un aggiornamento di SideInstaller.",
    "Device IP": "IP del dispositivo",
    "Advanced": "Avanzate",
    "Refresh with profiles only": "Rinnova solo con i profili",
    "A refresh installs only a new provisioning profile, which saves space and time. When the new profile can't replace the old one, the app is signed and installed again as usual.":
        "Un rinnovo installa solo un nuovo profilo di provisioning, risparmiando spazio e tempo. Se il nuovo profilo non può sostituire quello vecchio, l'app viene firmata e installata di nuovo come al solito.",
    "Refresh links run without asking": "I link di rinnovo partono senza chiedere",
    "A sideinstaller://refresh link then starts Refresh all as soon as it's opened, so a Shortcuts automation can run it with nobody there. Links that install or import something still ask first.":
        "Un link sideinstaller://refresh avvia allora Rinnova tutte appena viene aperto, così un'automazione di Comandi Rapidi può usarlo senza nessuno davanti. I link che installano o importano qualcosa chiedono ancora prima.",
    "A link asked SideInstaller to refresh every app it can, as Refresh all does. The apps keep their data. To let these links run without asking, for an automation, turn on Settings › Advanced › Refresh links run without asking.":
        "Un link ha chiesto a SideInstaller di rinnovare tutte le app che può, come fa Rinnova tutte. Le app conservano i loro dati. Per far partire questi link senza chiedere, per un'automazione, attiva Impostazioni › Avanzate › I link di rinnovo partono senza chiedere.",
    "Clear": "Cancella",
    "Activity Log (%d)": "Registro attività (%d)",
    "Verbose logging": "Registrazione dettagliata",
    "Adds the messages exchanged with iOS to the log, for tracking down a connection problem. Leave it off otherwise, as they quickly fill the log.":
        "Aggiunge al registro i messaggi scambiati con iOS, per individuare un problema di connessione. Altrimenti lasciala disattivata, perché riempiono in fretta il registro.",

    // Settings › Developer Mode: AMFI requests over the device link.
    "Developer Mode": "Modalità sviluppatore",
    "Show Developer Mode in Settings": "Mostra Modalità sviluppatore in Impostazioni",
    "Turn on Developer Mode": "Attiva Modalità sviluppatore",
    "Asking this iPhone…": "Chiedo a questo iPhone…",
    "Both need a link to this iPhone that already works: LocalDevVPN plus a pairing file, such as one imported on iOS 17.4 to 26. On iOS 27 the link itself needs Developer Mode, so they can't bring back a missing option there.":
        "Entrambe richiedono un collegamento con questo iPhone che funzioni già: LocalDevVPN più un file di abbinamento, come uno importato su iOS da 17.4 a 26. Su iOS 27 il collegamento stesso richiede la Modalità sviluppatore, quindi non possono far ricomparire l'opzione se è sparita.",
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

    "couldn't find the IPA in the %@ %@ release":
        "impossibile trovare l'IPA nella release %@ di %@",
    "%@ has no %@ release right now": "%@ al momento non ha nessuna release %@",
    "bad asset URL": "URL della risorsa non valido",
    "GitHub is rate-limiting this network — it isn't blocked, and the limit clears itself. Try again %@.":
        "GitHub sta limitando le richieste da questa rete — non è bloccato, e il limite si azzera da solo. Riprova %@.",
    "GitHub answered HTTP %d%@": "GitHub ha risposto HTTP %d%@",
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
    "Apple turned this sign-in down before checking the password (error -20970). Check that the Apple ID's email address has no typo. If it's right, the cause is most likely on Apple's side: a new password or more attempts won't help, and too many attempts can lock the account. Try again later.":
        "Apple ha rifiutato questo accesso prima di controllare la password (errore -20970). Controlla che l'indirizzo email dell'Apple ID non contenga errori di battitura. Se è corretto, molto probabilmente la causa è dal lato di Apple: cambiare password o fare altri tentativi non serve, e troppi tentativi possono bloccare l'account. Riprova più tardi.",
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
    "SideInstaller lost the connection to Apple while signing the app. Nothing is wrong with the app or your Apple ID: check the internet connection, then try again. On mobile data, Wi-Fi is more reliable.":
        "SideInstaller ha perso la connessione con Apple durante la firma dell'app. L'app e il tuo Apple ID sono a posto: controlla la connessione a internet e riprova. Con i dati mobili, il Wi-Fi è più affidabile.",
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
    "Then come back here — this continues automatically.":
        "Poi torna qui: il processo va avanti da solo.",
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
    "Tap “Get the .ipa” below and save the file, or download it on another device and bring it over.":
        "Tocca “Ottieni l'.ipa” qui sotto e salva il file, oppure scaricalo su un altro dispositivo e portalo qui.",
    "Back in SideInstaller, pick Custom .ipa under Install, tap “Import .ipa” and choose the file. SideInstaller recognizes %@ and sets it up just like its own download.":
        "Di nuovo in SideInstaller, scegli IPA personalizzato sotto Installa, tocca “Importa .ipa” e scegli il file. SideInstaller riconosce %@ e lo configura proprio come se l'avesse scaricato da sé.",
    "Get the .ipa": "Ottieni l'.ipa",
    "That code didn't match": "Il codice non corrisponde",
    "Tap “Pair with SideInstaller” again for a new code.":
        "Tocca di nuovo “Abbina a SideInstaller” per avere un nuovo codice.",
    "In Settings, tap “Pair with SideInstaller” again.":
        "In Impostazioni, tocca di nuovo “Abbina a SideInstaller”.",
    "Type the new 6-digit code SideInstaller shows you. It isn’t your iPhone’s passcode, and the old code no longer works.":
        "Scrivi il nuovo codice di 6 cifre mostrato da SideInstaller. Non è il codice di sblocco del tuo iPhone, e il codice di prima non vale più.",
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
    "Every app SideInstaller signs needs an App ID, which its extensions share. A free Apple ID can register 10 a week, and each one counts for 7 days.":
        "Ogni app che SideInstaller firma ha bisogno di un App ID, condiviso dalle sue estensioni. Un Apple ID gratuito può registrarne 10 a settimana e ognuno conta per 7 giorni.",
    "They can't be deleted sooner. Wait until some expire, then tap Install again.":
        "Non si possono eliminare prima. Aspetta che alcuni scadano, poi tocca di nuovo Installa.",
    "Or sign in with a different (or spare) Apple ID in Settings › Account, then tap Install again.":
        "Oppure accedi con un altro Apple ID (o uno di riserva) in Impostazioni › Account, poi tocca di nuovo Installa.",
    "Three sideloaded apps already": "Già tre app sideloadate",
    "iOS allows three apps signed with a free Apple ID on an iPhone at a time, and it refused a fourth.":
        "iOS consente tre app firmate con un Apple ID gratuito su un iPhone alla volta, e ne ha rifiutata una quarta.",
    "Expired apps count too. Delete one you no longer need from the Home Screen.":
        "Contano anche le app scadute. Elimina dalla schermata Home una che non ti serve più.",
    "Not on the Home Screen? Tools › Sideloaded apps lists them all. Delete it from the App Library, or in Settings › General › iPhone Storage.":
        "Non è nella schermata Home? Strumenti › App sideloadate le elenca tutte. Eliminala dalla Libreria app, o in Impostazioni › Generali › Spazio iPhone.",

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
    "Get idevice_pair": "Scarica idevice_pair",
    "Make a remote pairing file": "Crea un file “Remote pairing”",
    "Come back here, tap “Replace” on the Pairing file card, and pick it.":
        "Torna qui, tocca “Sostituisci” nella scheda “File di abbinamento” e scegli il file.",
    "On a Mac, Windows PC or Linux box, open idevice_pair, plug this iPhone in, and tap Trust if it asks. Pick it, choose “Remote pairing”, click “Create”, and keep this iPhone unlocked until it's done.":
        "Su un Mac, un PC Windows o Linux, apri idevice_pair, collega questo iPhone e tocca Autorizza se te lo chiede. Selezionalo, scegli “Remote pairing”, fai clic su “Create” e tieni questo iPhone sbloccato finché non ha finito.",
    "Click “Save to file…” and send the file to this iPhone, by AirDrop, iCloud Drive or a cable. A pairing file exported from iLoader works too.":
        "Fai clic su “Save to file…” e invia il file a questo iPhone, con AirDrop, iCloud Drive o un cavo. Va bene anche un file di abbinamento esportato da iLoader.",

    // MARK: - Revoke-and-retry (Apple error 7460)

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
    " (signed SideInstaller)": " (ha firmato SideInstaller)",
    "Revoking the certificate SideInstaller itself is signed with stops it from opening too, until it's installed again.":
        "Revocare il certificato con cui è firmato SideInstaller stesso impedisce anche a SideInstaller di aprirsi, finché non viene reinstallato.",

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
    "If you changed LocalDevVPN's addresses, copy its Device IP here — including the /32, if it shows one.":
        "Se hai cambiato gli indirizzi di LocalDevVPN, copia qui il suo Device IP — compreso il /32, se lo mostra.",

    // MARK: - About

    "About": "Info",
    "Version %@ (%@)": "Versione %@ (%@)",
    "SideInstaller installs SideStore and LiveContainer straight onto your iPhone, with no PC involved.":
        "SideInstaller installa SideStore e LiveContainer direttamente sul tuo iPhone, senza bisogno di un PC.",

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

    "Developers": "Sviluppatori",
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

    "Where to get it": "Dove scaricarlo",
    "Only the builds on the official install page and repository are mine. Anyone can fork the source, add a credential stealer and ship it under the same name and icon — so don't trust your Apple ID to a copy from anywhere else.":
        "Solo le build sulla pagina di installazione e sul repository ufficiali sono mie. Chiunque può forkare il codice, aggiungere un ladro di credenziali e distribuirlo con lo stesso nome e la stessa icona: non affidare il tuo Apple ID a una copia presa altrove.",
    "Install page": "Pagina di installazione",
    "Terms": "Termini",

    // MARK: - Madeira

    "%@ needs iOS %@ or later. This iPhone runs iOS %@.":
        "%@ richiede iOS %@ o versioni successive. Questo iPhone usa iOS %@.",
    "%@ needs iOS %@ or later. Their iPhone runs iOS %@.":
        "%@ richiede iOS %@ o versioni successive. Il loro iPhone usa iOS %@.",
    "Open Madeira from your Home Screen.": "Apri Madeira dalla schermata Home.",
    "In its setup, under “Set up JIT”, pick “In-app with pairing file”: SideInstaller already put the file there, so tap “Continue”.":
        "Nella sua configurazione, in “Set up JIT”, scegli “In-app with pairing file”: SideInstaller ci ha già messo il file, quindi tocca “Continue”.",
    "In its setup, under “Set up JIT”, pick how this iPhone gets JIT.":
        "Nella sua configurazione, in “Set up JIT”, scegli come questo iPhone ottiene il JIT.",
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
    "Open a GitHub issue": "Apri una segnalazione su GitHub",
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
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Install it again from the Install tab, with that IPA or a newer one. It keeps its data.":
        "Questa volta %@ va firmata di nuovo, e SideInstaller non ha l'IPA da cui è stata installata. Installala di nuovo dalla scheda Installa, con quell'IPA o uno più recente. Mantiene i suoi dati.",
    "%@ is installed.":
        "%@ è installato.",
    "Apple is asking you to finish signing in. Continue in SideInstaller to answer it.":
        "Apple ti chiede di completare l'accesso. Continua in SideInstaller per rispondere.",
    "LocalDevVPN is connected.":
        "LocalDevVPN è connessa.",
    "LocalDevVPN isn't connected. Continue in SideInstaller to connect it.":
        "LocalDevVPN non è connessa. Continua in SideInstaller per connetterla.",
    "No route is playing.":
        "Nessun percorso in riproduzione.",
    "Open SideInstaller and accept its terms first.":
        "Apri prima SideInstaller e accettane i termini.",
    "Hand over SideInstaller's pairing file? Whoever holds it can install apps on this iPhone, read their data and debug them. Only continue if you trust where it's going.":
        "Consegnare il file di abbinamento di SideInstaller? Chi lo possiede può installare app su questo iPhone, leggerne i dati ed eseguirne il debug. Continua solo se ti fidi di dove sta andando.",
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

    "Sources":
        "Sorgenti",
    "Add a source":
        "Aggiungi una sorgente",
    "Add":
        "Aggiungi",
    "Apps":
        "App",
    "Updates":
        "Aggiornamenti",
    "Update":
        "Aggiorna",
    "Your sources":
        "Le tue sorgenti",
    "All sources":
        "Tutte le sorgenti",
    "Check for updates":
        "Cerca aggiornamenti",
    "Copy link":
        "Copia link",
    "Source options":
        "Opzioni sorgente",
    "Loading…":
        "Caricamento…",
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
    "%d source":
        "%d sorgente",
    "%d sources":
        "%d sorgenti",
    "Update to %@":
        "Aggiorna a %@",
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
    "Search by name or bundle ID": "Cerca per nome o bundle id",
    "Attach and detach": "Collega e scollega",
    "Attaching the debugger": "Collegamento del debugger",
    "Auto: %@": "Automatica: %@",
    "Connecting to this iPhone's debugger": "Connessione al debugger di questo iPhone",
    "Couldn't open %@ under the debugger: %@": "Impossibile aprire %@ con il debugger: %@",
    "Couldn't reach the debugger on this iPhone: %@":
        "Impossibile raggiungere il debugger di questo iPhone: %@",
    "Enable JIT": "Attiva JIT",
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
    "Waiting for mobile data…":
        "In attesa dei dati cellulare…",
    "This iPhone is on mobile data. Continue in SideInstaller to use Mobile Data Mode.":
        "Questo iPhone usa i dati cellulare. Continua in SideInstaller per usare la Modalità dati cellulare.",
    "Mobile data":
        "Dati cellulare",
    "Mobile Data Mode":
        "Modalità dati cellulare",

    // My apps: the apps SideInstaller installed.
    "My apps":
        "Le mie app",
    "No apps yet":
        "Ancora nessuna app",
    "Apps SideInstaller installs show up here, with how long they have left.":
        "Le app installate da SideInstaller compaiono qui, con il tempo che resta a ciascuna.",
    "Its IPA is gone. Install it again to refresh it.":
        "La sua IPA non c'è più. Installala di nuovo per rinnovarla.",

    // MARK: - Connecting: this iPhone by itself, and the backup connection for when that fails
    "iOS refused the connection to %@ on this iPhone, before anything was sent. It does that for this iPhone's own addresses, like the tunnel's own end. Device IP, in Settings › Backup connection, has to be the tunnel's other end: 10.7.0.1, the default. If it already is, turn Loopback off and on again, then try again.":
        "iOS ha rifiutato la connessione a %@ su questo iPhone, prima che venisse inviato qualcosa. Lo fa con gli indirizzi di questo iPhone stesso, come il capo del tunnel dalla sua parte. L’IP del dispositivo, in Impostazioni › Connessione di riserva, deve essere l’altro capo del tunnel: 10.7.0.1, il valore predefinito. Se lo è già, spegni e riaccendi Loopback, poi riprova.",
    "This iPhone hung up on the connection as soon as it opened. From iOS 26.4 on it does that to lockdown pairing files, like this one. Pair this iPhone with itself instead: tap “Regenerate” under Tools › Pairing, or tap Install, which pairs it first.":
        "Questo iPhone ha chiuso la connessione appena aperta. Da iOS 26.4 lo fa con i file di abbinamento lockdown, come questo. Abbina invece questo iPhone con sé stesso: tocca “Rigenera” in Strumenti › Abbinamento, oppure tocca Installa, che prima lo abbina.",
    "This iPhone hung up on the connection as soon as it opened. Since iOS 26.4 it does that to lockdown pairing files, like this one, so a new one of the same kind won't help. A remote pairing file still works: on a computer, open idevice_pair, choose “Remote pairing”, click “Create”, then “Save to file…”, and import the file under “Pairing file”.":
        "Questo iPhone ha chiuso la connessione appena aperta. Da iOS 26.4 lo fa con i file di abbinamento lockdown, come questo, quindi crearne uno nuovo dello stesso tipo non serve. Un file di abbinamento “Remote pairing” funziona ancora: su un computer apri idevice_pair, scegli “Remote pairing”, fai clic su “Create”, poi su “Save to file…”, e importa il file in “File di abbinamento”.",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, or turn on Airplane Mode with %@ connected, then try again.":
        "Questo iPhone usa i dati cellulare, e in quel caso iOS tiene chiusa la sua porta di abbinamento, quindi %@:%d ha rifiutato la connessione. Connettiti al Wi-Fi, oppure attiva la modalità aereo con %@ connessa, poi riprova.",
    "LocalDevVPN isn't installed, and it's gone from the App Store. Use Loopback in WireGuard instead: SideInstaller's Settings show how, under Backup connection.":
        "LocalDevVPN non è installata, e non è più sull'App Store. Usa invece Loopback in WireGuard: le Impostazioni di SideInstaller spiegano come, in Connessione di riserva.",
    "This iPhone hung up on the connection: from iOS 26.4 on, it does that to lockdown pairing files like this one. See the steps above.":
        "Questo iPhone ha chiuso la connessione: da iOS 26.4 lo fa con i file di abbinamento lockdown come questo. Vedi i passaggi qui sopra.",
    "Device IP is %@, one of this iPhone's own addresses, and iOS won't let an app connect to those. In Settings › Backup connection, set Device IP back to 10.7.0.1, the default: the tunnel's other end, not its own.":
        "L’IP del dispositivo è %@, uno degli indirizzi di questo iPhone, e iOS non permette alle app di connettersi a quelli. In Impostazioni › Connessione di riserva, reimposta l’IP del dispositivo su 10.7.0.1, il valore predefinito: l’altro capo del tunnel, non quello di questo iPhone.",
    "Join Wi-Fi": "Connettiti al Wi-Fi",
    "SideInstaller connects to this iPhone over Wi-Fi. In the Settings app, open Wi-Fi and join a network.":
        "SideInstaller si connette a questo iPhone tramite il Wi-Fi. Nell'app Impostazioni, apri Wi-Fi e connettiti a una rete.",
    "No Wi-Fi around? In the Settings app, open Personal Hotspot and turn on “Allow Others to Join”. Nobody has to join it.":
        "Non c'è un Wi-Fi? Nell'app Impostazioni, apri Hotspot personale e attiva “Consenti agli altri di accedere”. Non serve che qualcuno si connetta.",
    "Couldn't connect to this iPhone": "Impossibile connettersi a questo iPhone",
    "Add Loopback to it from SideInstaller: Settings › Backup connection.":
        "Aggiungi Loopback all'app da SideInstaller: Impostazioni › Connessione di riserva.",
    "The address in Settings › Backup connection › Device IP is one this iPhone already holds, so there's nothing at the other end to connect to.":
        "L’indirizzo in Impostazioni › Connessione di riserva › IP del dispositivo è uno che questo iPhone possiede già, quindi non c’è nulla all’altro capo a cui connettersi.",
    "If you reach GitHub through a VPN or proxy app, turn it on, then tap Install again.":
        "Se raggiungi GitHub tramite un'app VPN o proxy, attivala, poi tocca di nuovo Installa.",
    "Then tap Install.": "Poi tocca Installa.",
    "From iOS 26.4 on it has to be a remote pairing file: this iPhone hangs up on apps that use a lockdown one, like jitterbugpair's.":
        "Da iOS 26.4 deve essere un file “Remote pairing”: questo iPhone chiude la connessione alle app che ne usano uno lockdown, come quello di jitterbugpair.",
    "The pairing file you imported is a lockdown one. Since iOS 26.4, this iPhone hangs up on apps that use those, so it can't connect, and a new one of the same kind won't either.":
        "Il file di abbinamento che hai importato è di tipo lockdown. Da iOS 26.4 questo iPhone chiude la connessione alle app che usano questi file, quindi non può connettersi, e nemmeno con un file nuovo dello stesso tipo.",
    "WireGuard is on, but nothing comes back through it. Turn on the tunnel named Loopback in it, then try again.":
        "WireGuard è attivo, ma non torna indietro nulla. Attiva al suo interno il tunnel chiamato Loopback, poi riprova.",
    "Turn on Loopback": "Attiva Loopback",
    "Set up Loopback": "Configura Loopback",
    "Loopback is off": "Loopback è disattivato",
    "Wi-Fi off": "Wi-Fi disattivato",
    "iOS only lets SideInstaller connect to this iPhone through a loopback VPN. You set it up once.":
        "iOS permette a SideInstaller di connettersi a questo iPhone solo attraverso una VPN di loopback. La configuri una volta sola.",
    "Loopback isn't on. Turn it on in WireGuard, then try again. If you haven't set it up yet, SideInstaller's Settings show how, under Backup connection.":
        "Loopback non è attivo. Attivalo in WireGuard, poi riprova. Se non l'hai ancora configurato, le Impostazioni di SideInstaller spiegano come, in Connessione di riserva.",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, then try again.":
        "SideInstaller si connette a questo iPhone tramite il Wi-Fi. Collegati a una rete, poi riprova.",
    "SideInstaller connects to this iPhone over Wi-Fi, with Loopback on. With a lockdown pairing file made on a computer, it needs no VPN.":
        "SideInstaller si connette a questo iPhone tramite il Wi-Fi, con Loopback attivo. Con un file di abbinamento lockdown creato su un computer non serve nessuna VPN.",
    "Ready": "Pronto",
    "Backup connection on": "Connessione di riserva attiva",
    "No Wi-Fi or hotspot": "Nessun Wi-Fi o hotspot",
    "Couldn't connect": "Connessione non riuscita",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, or turn on Personal Hotspot, then try again.":
        "SideInstaller si connette a questo iPhone tramite il Wi-Fi. Connettiti a una rete, o attiva l'Hotspot personale, poi riprova.",
    "Try the other network first: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot.":
        "Prova prima con l'altra rete: l'Hotspot personale se usi il Wi-Fi, o il Wi-Fi se usi l'Hotspot personale.",
    "SideInstaller couldn't connect to this iPhone. Try the other network: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot. If that doesn't work either, set up the backup connection: it's in SideInstaller's Settings, under Backup connection.":
        "SideInstaller non è riuscito a connettersi a questo iPhone. Prova con l'altra rete: l'Hotspot personale se usi il Wi-Fi, o il Wi-Fi se usi l'Hotspot personale. Se non funziona nemmeno così, configura la connessione di riserva: è nelle Impostazioni di SideInstaller, in Connessione di riserva.",
    "SideInstaller connects to this iPhone over Wi-Fi. No Wi-Fi around? Turn on Personal Hotspot instead: nobody has to join it.":
        "SideInstaller si connette a questo iPhone tramite il Wi-Fi. Non c'è un Wi-Fi? Attiva invece l'Hotspot personale: non serve che qualcuno si connetta.",
    "Use the backup connection": "Usa la connessione di riserva",
    "Still not connecting? Use the backup connection:":
        "Non si connette ancora? Usa la connessione di riserva:",
    "You only need this when SideInstaller can't connect to this iPhone by itself.":
        "Ti serve solo quando SideInstaller non riesce a connettersi a questo iPhone da solo.",
    "Loopback is a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "Loopback è una VPN che attivi nell'app gratuita WireGuard. Resta su questo iPhone e trasporta solo la connessione di SideInstaller, non il tuo traffico internet.",
    "It goes through Loopback, a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "Passa da Loopback, una VPN che attivi nell'app gratuita WireGuard. Resta su questo iPhone e trasporta solo la connessione di SideInstaller, non il tuo traffico internet.",
    "Loopback works only on Wi-Fi, and only while SideInstaller is open.":
        "Loopback funziona solo con il Wi-Fi, e solo mentre SideInstaller è aperto.",
    "iOS runs one VPN at a time, so turning on Loopback turns off any other.":
        "iOS esegue una sola VPN alla volta, quindi attivare Loopback disattiva le altre.",
    "Backup connection": "Connessione di riserva",
    "This iPhone is on mobile data, and iOS doesn't accept new connections over %@ then.":
        "Questo iPhone usa i dati cellulare, e in quel caso iOS non accetta nuove connessioni tramite %@.",
    "Wi-Fi or Personal Hotspot is simpler: with either on, SideInstaller connects by itself. Turn one on and try again.":
        "Il Wi-Fi o l'Hotspot personale è più semplice: con uno dei due attivo, SideInstaller si connette da solo. Attivane uno e riprova.",
    "Use Wi-Fi or Hotspot Instead": "Usa Wi-Fi o hotspot",
    "Tap Airplane Mode to turn it on. Leave Wi-Fi off and %@ connected.":
        "Tocca Modalità aereo per attivarla. Lascia il Wi-Fi spento e %@ connessa.",
    "Airplane Mode is on, but %@ isn't connected. Connect it again.":
        "La modalità aereo è attiva, ma %@ non è connessa. Connettila di nuovo.",
    "Connection": "Connessione",
    "Backup app": "App di riserva",
    "This iPhone": "Questo iPhone",
    "SideInstaller connects to this iPhone by itself, over Wi-Fi or Personal Hotspot. The backup connection is only for when that doesn't work.":
        "SideInstaller si connette a questo iPhone da solo, tramite il Wi-Fi o l'Hotspot personale. La connessione di riserva serve solo quando questo non funziona.",
    "For where Apple is only reached through another VPN: iOS runs one VPN at a time. An install over the backup connection then waits while you switch to your VPN for the Apple sign-in, the download and the signing, and again while you switch back to Loopback to install.":
        "Per dove Apple è raggiungibile solo attraverso un'altra VPN: iOS esegue una VPN alla volta. Un'installazione tramite la connessione di riserva allora aspetta mentre passi alla tua VPN per l'accesso ad Apple, il download e la firma, e di nuovo mentre torni a Loopback per installare.",
    "Where the backup connection finds this iPhone. Leave it at 10.7.0.1 unless you changed LocalDevVPN's addresses.":
        "Dove la connessione di riserva trova questo iPhone. Lascialo su 10.7.0.1, a meno che tu non abbia cambiato gli indirizzi di LocalDevVPN.",
    "Started only when SideInstaller can't connect to this iPhone by itself.":
        "Avviata solo quando SideInstaller non riesce a connettersi a questo iPhone da solo.",
    "Needs Wi-Fi on their iPhone": "Serve il Wi-Fi sul loro iPhone",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback: SideInstaller connects through it.":
        "Scarica WireGuard dall'App Store e aggiungi Loopback da sideinstaller.net/loopback: SideInstaller si collega attraverso di esso.",
    "Keep their iPhone on Wi-Fi: SideInstaller works over it.":
        "Tenete il loro iPhone sul Wi-Fi: SideInstaller funziona così.",

    // MARK: - Loopback: WireGuard, in place of LocalDevVPN
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, then try again: WireGuard stops in Airplane Mode, so it can't loop the connection back on mobile data.":
        "Questo iPhone usa i dati cellulare, e in quel caso iOS tiene chiusa la sua porta di abbinamento, quindi %@:%d ha rifiutato la connessione. Connettiti al Wi-Fi, poi riprova: WireGuard si ferma in modalità aereo, quindi con i dati cellulare non può rimandare indietro la connessione.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. Check that Loopback is the VPN that's on and that Developer Mode is on (Settings › Privacy & Security › Developer Mode), then try again. If it still fails, restart the iPhone.":
        "Qualcosa su %@:%d ha accettato la connessione ma non ha risposto come la porta di abbinamento di questo iPhone, e nessun'altra porta ha risposto come tale. Controlla che la VPN attiva sia Loopback e che la Modalità sviluppatore sia attiva (Impostazioni › Privacy e sicurezza › Modalità sviluppatore), poi riprova. Se non funziona ancora, riavvia l'iPhone.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. The iPhone's pairing service isn't answering. Close any other pairing or sideloading app, tap “Regenerate” under Tools › Pairing to pair this iPhone again, then try again. If it still fails, restart the iPhone and check that Loopback is the VPN that's on.":
        "Qualcosa su %@:%d ha accettato la connessione ma non ha risposto come la porta di abbinamento di questo iPhone, e nessun'altra porta ha risposto come tale. Il servizio di abbinamento dell'iPhone non risponde. Chiudi qualsiasi altra app di abbinamento o di sideloading, tocca “Rigenera” in Strumenti › Abbinamento per abbinare di nuovo questo iPhone, poi riprova. Se non funziona ancora, riavvia l'iPhone e controlla che la VPN attiva sia Loopback.",
    "Get WireGuard from the App Store.": "Scarica WireGuard dall'App Store.",
    "Turn on Loopback in it. Then come back here — this continues automatically.":
        "Attiva Loopback nell'app. Poi torna qui: il processo va avanti da solo.",
    "Close the other app": "Chiudi l'altra app",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't.":
        "WireGuard è attivo, ma gli risponde un'altra app (SideStore o siboot), quindi SideInstaller non può farlo.",
    "Swipe that app away in the App Switcher.":
        "Chiudi quell'app scorrendola verso l'alto nel selettore app.",
    "Set it back to 10.7.0.1, the default: the tunnel's other end, which Loopback hands back to this iPhone. The tunnel's own end is the address the VPN app shows as this iPhone's.":
        "Reimpostalo su 10.7.0.1, il valore predefinito: l’altro capo del tunnel, che Loopback rimanda a questo iPhone. Il capo del tunnel stesso è l’indirizzo che l’app VPN mostra come quello di questo iPhone.",
    "If you reach GitHub through a VPN or proxy app, turn off Loopback and turn that one on: iOS runs only one VPN at a time.":
        "Se raggiungi GitHub tramite un'app VPN o proxy, disattiva Loopback e attiva quella: iOS esegue una sola VPN alla volta.",
    "Turn Loopback back on, then tap Install.": "Riattiva Loopback, poi tocca Installa.",
    "Madeira renews its own signing from now on, when it's open and Loopback is connected. SideInstaller gave it a sign-in for that: a token for Apple's developer service, not your password. Madeira can forget it under Settings › Signing.":
        "D'ora in poi Madeira rinnova da solo la propria firma, quando è aperto e Loopback è connesso. SideInstaller gli ha dato un accesso per farlo: un token per il servizio sviluppatori di Apple, non la tua password. Madeira può dimenticarlo in Settings › Signing.",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't. Close that app: swipe it away in the App Switcher. Then try again.":
        "WireGuard è attivo, ma gli risponde un'altra app (SideStore o siboot), quindi SideInstaller non può farlo. Chiudi quell'app: scorrila verso l'alto nel selettore app. Poi riprova.",
    "Tap Share Loopback.conf, pick WireGuard, and allow the VPN configuration.":
        "Tocca Condividi Loopback.conf, scegli WireGuard e consenti la configurazione VPN.",
    "Turn on Loopback in WireGuard, then come back here.":
        "Attiva Loopback in WireGuard, poi torna qui.",
    "Share Loopback.conf": "Condividi Loopback.conf",
    "Still have LocalDevVPN? Connecting it works too.":
        "Hai ancora LocalDevVPN? Funziona anche connetterla.",
    "iOS hands SideInstaller its own crashes the next time it opens. Crash logs from SideStore, LiveContainer and Madeira are read from this iPhone.":
        "iOS passa a SideInstaller i suoi arresti anomali alla successiva apertura. I log degli arresti anomali di SideStore, LiveContainer e Madeira vengono letti da questo iPhone.",
    "LocalDevVPN didn't open, so it isn't installed. It's gone from the App Store: use Loopback in WireGuard instead.":
        "LocalDevVPN non si è aperta, quindi non è installata. Non è più sull'App Store: usa invece Loopback in WireGuard.",
    "Off": "Non attivo",
    "On": "Attivo",
    "On · %@": "Attivo · %@",
    "Needs Loopback on their iPhone": "Serve Loopback sul loro iPhone",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback. In SideStore's settings, turn on EMProxy (WireGuard) Server: SideStore works through it.":
        "Scarica WireGuard dall'App Store e aggiungi Loopback da sideinstaller.net/loopback. Nelle impostazioni di SideStore attiva EMProxy (WireGuard) Server: SideStore funziona attraverso di esso.",

    // MARK: - Customize: tweaks and entitlements
    "Customize %@":
        "Personalizza %@",
    "Change its name, icon or identifier, inject tweaks or add entitlements before it's signed.":
        "Cambiane nome, icona o identificativo, inietta tweak o aggiungi permessi prima che venga firmata.",
    "Installs and refreshes are signed with your changes. Open it and tap Reset to go back to the build as published.":
        "Installazioni e aggiornamenti vengono firmati con le tue modifiche. Aprila e tocca Ripristina per tornare alla build com'è pubblicata.",
    "%@ has no room left for another library to load.":
        "%@ non ha più spazio per un'altra libreria da caricare.",
    "%@ has no tweak library in it.": "%@ non contiene una libreria tweak.",
    "%@ isn't a .deb, .dylib or .framework.": "%@ non è un .deb, un .dylib o un .framework.",
    "%@ isn't a list of entitlements.": "%@ non è un elenco di permessi.",
    "%@ isn't built for this iPhone (arm64).": "%@ non è compilato per questo iPhone (arm64).",
    "%d items": "%d elementi",
    "1 item": "1 elemento",
    "%d keys": "%d chiavi",
    "1 key": "1 chiave",
    "A .deb, .dylib or .framework. Its libraries are copied into the app, which loads them when it opens. Tweaks that hook with Substrate get ElleKit added, which can hook only a few functions on an iPhone that isn't jailbroken.":
        "Un .deb, .dylib o .framework. Le sue librerie vengono copiate nell'app, che le carica all'apertura. Ai tweak che agganciano con Substrate viene aggiunto ElleKit, che su un iPhone senza jailbreak può agganciare solo poche funzioni.",
    "Add a tweak": "Aggiungi un tweak",
    "Brings %d more libraries": "Porta altre %d librerie",
    "Brings 1 more library": "Porta un'altra libreria",
    "Changed": "Modificata",
    "Choose an entitlements file": "Scegli un file di permessi",
    "Choose another file": "Scegli un altro file",
    "Couldn't unpack %@: %@": "Impossibile estrarre %@: %@",
    "From a file": "Da un file",
    "Hooks with Substrate, so ElleKit is added":
        "Aggancia con Substrate, quindi viene aggiunto ElleKit",
    "In this file": "In questo file",
    "Inject into extensions too": "Inietta anche nelle estensioni",
    "Its entitlements are signed in on top of the ones your provisioning profile gives, replacing any with the same name. The App ID and team always come from the profile. One the profile doesn't allow stops the app installing, and a free Apple ID allows few.":
        "I suoi permessi vengono firmati sopra quelli del profilo di provisioning, sostituendo quelli con lo stesso nome. App ID e team vengono sempre dal profilo. Un permesso che il profilo non consente impedisce l'installazione, e un ID Apple gratuito ne consente pochi.",
    "Loads %@": "Carica %@",
    "Needs %@, which no tweak here adds, so the app may not open.":
        "Richiede %@, che nessun tweak qui aggiunge, quindi l'app potrebbe non aprirsi.",
    "Reading…": "Lettura…",
    "SideInstaller's copy of ElleKit is missing, so a tweak that needs Substrate can't be added.":
        "Manca la copia di ElleKit di SideInstaller, quindi non si può aggiungere un tweak che richiede Substrate.",
    "Signed with the Apple ID as you customized it, without a pairing file.":
        "Firmata con l'ID Apple come l'hai personalizzata, senza file di abbinamento.",
    "Tweaks": "Tweak",
    "Widgets, share sheets and the app's other extensions load the tweaks as well.":
        "Anche widget, menu di condivisione e le altre estensioni dell'app caricano i tweak.",

    // MARK: - Customize (custom .ipa)

    "%d of %d": "%d di %d",
    "%d system libraries aren't shown.": "%d librerie di sistema non sono mostrate.",
    "A new identifier installs a separate copy of the app, with its own data, and takes one of your Apple ID's App IDs.":
        "Un nuovo identificativo installa una copia separata dell'app, con i suoi dati, e usa uno degli App ID del tuo Apple ID.",
    "A new name is written over the app's translated names as well, which the Home Screen shows first.":
        "Il nuovo nome sostituisce anche i nomi tradotti dell'app, che la schermata Home mostra per primi.",
    "Alternate icons": "Icone alternative",
    "App features": "Funzioni dell'app",
    "Appearance": "Aspetto",
    "Change icon": "Cambia icona",
    "Choose from Files": "Scegli da File",
    "Choose from Photos": "Scegli da Foto",
    "Couldn't change %@ before signing: %@": "Impossibile modificare %@ prima della firma: %@",
    "Couldn't save the changes": "Impossibile salvare le modifiche",
    "Couldn't unpack %@ to change it: %@": "Impossibile estrarre %@ per modificarlo: %@",
    "Customization": "Personalizzazione",
    "Customize": "Personalizza",
    "Dark": "Scuro",
    "Default": "Predefinito",
    "Default (%@)": "Predefinito (%@)",
    "Document browser": "Browser documenti",
    "Existing dylibs": "Dylib esistenti",
    "Experiments": "Sperimentale",
    "Frameworks": "Framework",
    "Frameworks & PlugIns": "Framework e PlugIn",
    "Game Mode": "Modalità Gioco",
    "General": "Generali",
    "Hidden": "Nascoste",
    "Identifier": "Identificativo",
    "Install as it is": "Installa così com'è",
    "Lasts 7 days": "Dura 7 giorni",
    "Lasts a year": "Dura un anno",
    "Light": "Chiaro",
    "Links meant for the app stop opening it.": "I link destinati all'app non la aprono più.",
    "Liquid Glass": "Liquid Glass",
    "Minimum iOS": "iOS minimo",
    "Modify": "Modifica",
    "No Apple ID": "Nessun Apple ID",
    "Off keeps the look from before iOS 26. On makes the app report the iOS 26 SDK, so iOS draws it with Liquid Glass; not every app copes.":
        "Disattivo mantiene l'aspetto di prima di iOS 26. Attivo fa dichiarare all'app l'SDK di iOS 26, così iOS la disegna con Liquid Glass; non tutte le app lo reggono.",
    "PlugIns": "PlugIn",
    "ProMotion (120 Hz)": "ProMotion (120 Hz)",
    "Properties": "Proprietà",
    "Removal": "Rimozione",
    "Remove URL schemes": "Rimuovi schemi URL",
    "Rename translations too": "Rinomina anche le traduzioni",
    "Reset": "Ripristina",
    "Show its files in Files": "Mostra i suoi file in File",
    "SideInstaller can't read this IPA's app, so there's nothing to change. It can still try to install it as it is.":
        "SideInstaller non riesce a leggere l'app di questo IPA, quindi non c'è nulla da modificare. Può comunque provare a installarlo così com'è.",
    "Signing": "Firma",
    "Signing adds your team ID to the end, as with every app SideInstaller installs.":
        "La firma aggiunge il tuo ID del team alla fine, come per ogni app che SideInstaller installa.",
    "Signing adds your team ID, so it installs as %@.":
        "La firma aggiunge il tuo ID del team, quindi si installa come %@.",
    "The app has no Info.plist to change.": "L'app non ha un Info.plist da modificare.",
    "The app loads nothing of its own.": "L'app non carica nulla di suo.",
    "This app has no frameworks or extensions.": "Questa app non ha framework né estensioni.",
    "Turn one off and the app stops loading it: that's how to take out a tweak injected into it. Turning off one the app needs keeps it from opening.":
        "Disattivane una e l'app smette di caricarla: è così che si toglie un tweak iniettato. Se disattivi una che serve all'app, l'app non si apre.",
    "Turn one off to leave it out of the app. Widgets, share sheets and other extensions can go without harm; an app won't open without a framework it needs.":
        "Disattivane uno per lasciarlo fuori dall'app. Widget, menu di condivisione e altre estensioni si possono togliere senza problemi; un'app non si apre senza un framework che le serve.",
    "Unknown": "Sconosciuta",
    "Use the app's own icon": "Usa l'icona dell'app",
    "Use the app's own: %@": "Usa l'originale: %@",
    "iPad full screen": "Schermo intero su iPad",

    // MARK: - Signing with an imported certificate

    "Development": "Sviluppo",
    "Ad Hoc": "Ad hoc",
    "Enterprise": "Aziendale",
    "This provisioning profile wasn't made for this certificate. Use the profile that lists it.":
        "Questo profilo di provisioning non è stato creato per questo certificato. Usa il profilo che lo include.",
    "This is an App Store profile: iOS takes apps signed with it only from the App Store or TestFlight. Use a development, ad hoc or enterprise profile.":
        "Questo è un profilo App Store: iOS accetta le app firmate con esso solo dall'App Store o da TestFlight. Usa un profilo di sviluppo, ad hoc o aziendale.",
    "This provisioning profile isn't for iOS.": "Questo profilo di provisioning non è per iOS.",
    "This provisioning profile has expired.": "Questo profilo di provisioning è scaduto.",
    "This certificate has expired.": "Questo certificato è scaduto.",
    "SideInstaller can't tell who issued this certificate, so iOS wouldn't trust apps signed with it. Export the .p12 again with its issuer included.":
        "SideInstaller non riesce a capire chi ha emesso questo certificato, quindi iOS non si fiderebbe delle app firmate con esso. Esporta di nuovo il .p12 includendo l'emittente.",
    "That password doesn't open the .p12 file.": "Questa password non apre il file .p12.",
    "Couldn't read the files: %@": "Impossibile leggere i file: %@",
    "Couldn't save the certificate: %@": "Impossibile salvare il certificato: %@",
    "The certificate “%@” can't be read anymore. Import it again under Settings › Signing.":
        "Il certificato “%@” non si può più leggere. Importalo di nuovo in Impostazioni › Firma.",
    "Import Certificate": "Importa certificato",
    "Remove this certificate?": "Rimuovere questo certificato?",
    "“%@” and its provisioning profile will be deleted from this iPhone. Apps already signed with it keep working until it runs out.":
        "“%@” e il suo profilo di provisioning verranno eliminati da questo iPhone. Le app già firmate con esso continuano a funzionare finché non scade.",
    "Apple ID": "Apple ID",
    "This iPhone isn't in its provisioning profile.": "Questo iPhone non è nel suo profilo di provisioning.",
    "Until %@": "Fino al %@",
    "Certificate": "Certificato",
    "Provisioning profile": "Profilo di provisioning",
    "Choose Files": "Scegli file",
    "The .p12's password, if it has one. It's kept in this iPhone's keychain.":
        "La password del .p12, se ne ha una. Viene conservata nel portachiavi di questo iPhone.",
    "Use your certificate": "Usa il tuo certificato",
    "The saved password no longer opens your certificate. Import it again under Settings › Signing.":
        "La password salvata non apre più il tuo certificato. Importalo di nuovo in Impostazioni › Firma.",
    "Your provisioning profile “%@” doesn't list this iPhone (%@). Add the iPhone to it in your developer account, then download the profile again and import it under Settings › Signing.":
        "Il tuo profilo di provisioning “%@” non include questo iPhone (%@). Aggiungi l'iPhone al profilo nel tuo account sviluppatore, poi scarica di nuovo il profilo e importalo in Impostazioni › Firma.",
    "“%@” has run out. Import a new certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "“%@” è scaduto. Importa un nuovo certificato e un nuovo profilo in Impostazioni › Firma, oppure scegli lì il tuo Apple ID.",
    "SideStore can't be signed with your certificate: its profile has no SideStore app group, and SideStore won't start without one. Pick your Apple ID under Settings › Signing, then install SideStore again.":
        "SideStore non può essere firmato con il tuo certificato: il suo profilo non ha un gruppo di app di SideStore, e senza quello SideStore non si avvia. Scegli il tuo Apple ID in Impostazioni › Firma, poi installa di nuovo SideStore.",
    "Couldn't import the certificate from that link: %@": "Impossibile importare il certificato da quel link: %@",
    "Its signing lasts until %@, when your certificate or profile runs out.":
        "La sua firma dura fino al %@, quando scade il tuo certificato o il tuo profilo.",
    "Tap “%@” under “Enterprise App”, then tap Trust.": "Tocca “%@” sotto “App aziendale”, poi tocca Autorizza.",
    "Next: set up %@": "Prossimo passo: configura %@",
    "Signs with your certificate “%@”": "Firma con il tuo certificato “%@”",
    "A link sent SideInstaller a certificate and its provisioning profile. Only import them if you asked for them: Install and refreshes will sign with them in place of your Apple ID. You can switch back under Settings › Signing.":
        "Un link ha inviato a SideInstaller un certificato e il suo profilo di provisioning. Importali solo se li hai chiesti tu: l'installazione e i rinnovi firmeranno con essi al posto del tuo Apple ID. Puoi tornare indietro in Impostazioni › Firma.",
    "Refreshed.": "Rinnovata.",
    "Signed with your certificate, it installs as %@.": "Firmata con il tuo certificato, si installa come %@.",
    "A new identifier installs a separate copy of the app, with its own data.":
        "Un nuovo identificativo installa una copia separata dell'app, con i suoi dati.",
    "That link was meant to carry a certificate and its provisioning profile, but what it holds can't be read.":
        "Quel link doveva contenere un certificato e il suo profilo di provisioning, ma il contenuto non si può leggere.",
    "Couldn't get your certificate from sideinstaller.net: %@":
        "Impossibile ottenere il tuo certificato da sideinstaller.net: %@",
    "Couldn't reach sideinstaller.net: %@": "Impossibile raggiungere sideinstaller.net: %@",
    "Downloading your certificate from sideinstaller.net…": "Download del tuo certificato da sideinstaller.net…",
    "Getting your certificate": "Recupero del tuo certificato",
    "Pick the .p12 and the .mobileprovision, together or one at a time, or the .zip they came in.":
        "Scegli il .p12 e il .mobileprovision, insieme o uno alla volta, oppure il .zip in cui sono arrivati.",
    "That .zip doesn't hold a .p12 and a .mobileprovision.": "Quel .zip non contiene un .p12 e un .mobileprovision.",
    "That link was meant to bring your certificate from sideinstaller.net, but its order number can't be read.":
        "Quel link doveva portare il tuo certificato da sideinstaller.net, ma il numero d'ordine non si può leggere.",
    "There's no order at that link. Open it again from the email Stripe sent you.":
        "Non c'è nessun ordine a quel link. Riaprilo dall'email che ti ha inviato Stripe.",
    "This order couldn't be finished. You'll get the certificate or a full refund: ask on the Discord with the email you paid with.":
        "Questo ordine non è stato completato. Riceverai il certificato o un rimborso completo: chiedi sul Discord con l'email con cui hai pagato.",
    "This order has no certificate to download yet.": "Questo ordine non ha ancora un certificato da scaricare.",
    "This order hasn't been paid for, so it has no certificate.":
        "Questo ordine non è stato pagato, quindi non ha un certificato.",
    "This order was refunded, so it has no certificate.":
        "Questo ordine è stato rimborsato, quindi non ha un certificato.",
    "This order's payment is disputed, so its certificate can't be downloaded.":
        "Il pagamento di questo ordine è contestato, quindi il suo certificato non si può scaricare.",
    "Use your sideinstaller.net certificate?": "Usare il tuo certificato di sideinstaller.net?",
    "Your certificate from sideinstaller.net is ready. Once it's imported, Install and refreshes sign with it in place of your Apple ID. You can switch back under Settings › Signing.":
        "Il tuo certificato di sideinstaller.net è pronto. Una volta importato, l'installazione e i rinnovi firmano con esso al posto del tuo Apple ID. Puoi tornare indietro in Impostazioni › Firma.",
    "Your certificate is still being made. Open the link again in a minute.":
        "Il tuo certificato è ancora in preparazione. Riapri il link tra un minuto.",
    "sideinstaller.net couldn't hand over the certificate just now. Try again in a few minutes.":
        "sideinstaller.net non è riuscito a fornire il certificato in questo momento. Riprova tra qualche minuto.",

    // MARK: - Re-signing SideInstaller itself
    "Copy SideInstaller": "Copia SideInstaller",
    "Couldn't remove the old copy: %@. Delete it from the Home Screen instead.":
        "Impossibile rimuovere la vecchia copia: %@. Eliminala invece dalla schermata Home.",
    "Couldn't take in the certificate the old SideInstaller handed over: %@. Import it under Settings › Signing.":
        "Impossibile prendere il certificato passato dal vecchio SideInstaller: %@. Importalo in Impostazioni › Firma.",
    "First trust it: open Settings › General › VPN & Device Management, tap “%@” under “Enterprise App”, then tap Trust.":
        "Prima autorizzalo: apri Impostazioni › Generali › VPN e gestione dispositivi, tocca “%@” sotto “App aziendale”, poi tocca Autorizza.",
    "Hand over your certificate": "Passa il tuo certificato",
    "Install the new SideInstaller": "Installa il nuovo SideInstaller",
    "It already has your certificate and pairing file, and offers to remove this copy, which stops opening in a few days.":
        "Ha già il tuo certificato e il file di abbinamento, e propone di rimuovere questa copia, che tra pochi giorni non si aprirà più.",
    "It's signed with a free Apple ID's 7-day certificate. Re-sign it with “%@” and it lasts until %@. It installs as a new copy, with your certificate and pairing file.":
        "È firmato con il certificato di 7 giorni di un Apple ID gratuito. Firmalo di nuovo con “%@” e durerà fino al %@. Si installa come nuova copia, con il tuo certificato e il file di abbinamento.",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy, on a free Apple ID's 7 days, can go: removing it deletes its data too.":
        "È firmato con “%@” fino al %@, e ha il tuo certificato e il file di abbinamento. La vecchia copia, con i 7 giorni di un Apple ID gratuito, può andare: rimuoverla ne elimina anche i dati.",
    "Keep it for now": "Tienila per ora",
    "Next: switch to the new SideInstaller": "Prossimo passo: passa al nuovo SideInstaller",
    "Open the new SideInstaller. Both copies are on your Home Screen now: the new one is on its last page, or in the App Library.":
        "Apri il nuovo SideInstaller. Ora entrambe le copie sono nella schermata Home: quella nuova è nell'ultima pagina, o nella Libreria app.",
    "Re-sign SideInstaller": "Firma di nuovo SideInstaller",
    "Re-sign again": "Firma di nuovo",
    "Re-signing SideInstaller": "Nuova firma di SideInstaller",
    "Remove the old copy": "Rimuovi la vecchia copia",
    "SideInstaller needs a pairing file to remove the old copy. Import one, or delete the old copy from the Home Screen.":
        "SideInstaller ha bisogno di un file di abbinamento per rimuovere la vecchia copia. Importane uno, o elimina la vecchia copia dalla schermata Home.",
    "SideInstaller stops opening in %d days": "SideInstaller smette di aprirsi tra %d giorni",
    "SideInstaller stops opening tomorrow": "SideInstaller smette di aprirsi domani",
    "Switch to the new SideInstaller": "Passa al nuovo SideInstaller",
    "The SideInstaller signed with “%@” is installed beside this one. Open it: it's on your Home Screen's last page, or in the App Library, and offers to remove this copy.":
        "Il SideInstaller firmato con “%@” è installato accanto a questo. Aprilo: è nell'ultima pagina della schermata Home, o nella Libreria app, e propone di rimuovere questa copia.",
    "This is your new SideInstaller": "Questo è il tuo nuovo SideInstaller",
    "Sign it with your certificate": "Firmala con il tuo certificato",
    "Unpack the new version": "Estrai la nuova versione",
    "It already has your certificate and pairing file, and offers to remove this copy.":
        "Ha già il tuo certificato e il file di abbinamento, e propone di rimuovere questa copia.",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy can go: removing it deletes its data too.":
        "È firmato con “%@” fino al %@, e ha il tuo certificato e il file di abbinamento. La vecchia copia può andare: rimuoverla ne elimina anche i dati.",
    // Certificates › Import Certificate (a .p12 from another device)
    "Exported this Apple ID's certificate on another iPhone or iPad? Import the .p12 file and SideInstaller signs with it here too, so on a free Apple ID neither device has to revoke the other's.":
        "Hai esportato il certificato di questo Apple ID su un altro iPhone o iPad? Importa il file .p12 e SideInstaller firma con quello anche qui, così con un Apple ID gratuito nessuno dei due dispositivi deve revocare quello dell'altro.",
    "The password chosen when the certificate was exported. Leave it empty if there was none.":
        "La password scelta quando il certificato è stato esportato. Lascia il campo vuoto se non ce n'era.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed.":
        "Quel certificato non è di questo Apple ID: è stato revocato, oppure appartiene a un altro Apple ID. Non è stato modificato nulla.",
    "That file couldn't be opened: the password is wrong, or it isn't a .p12 certificate. Nothing was changed.":
        "Quel file non si è aperto: la password è sbagliata, oppure non è un certificato .p12. Non è stato modificato nulla.",
    "Choose File": "Scegli file",
    "Check for loopback even without a VPN": "Verifica il loopback anche senza VPN",
    "Traffic goes through your local network. Enable this only on a network you control. Networks with the same interface and subnet share this setting.": "Il traffico passa attraverso la rete locale. Attiva questa opzione solo su una rete che controlli. Le reti con la stessa interfaccia e la stessa sottorete condividono questa impostazione.",
    "Pause to switch VPNs":
        "Pausa per cambiare VPN",
    "Switch to your VPN":
        "Passa alla tua VPN",
    "SideInstaller has what it needs from this iPhone for now. Next it signs in to Apple, downloads the app and has Apple sign it.":
        "Per ora SideInstaller ha ciò che gli serve da questo iPhone. Adesso accede ad Apple, scarica l'app e la fa firmare da Apple.",
    "Turn on the VPN you reach Apple with. iOS turns Loopback off by itself.":
        "Attiva la VPN con cui raggiungi Apple. iOS disattiva Loopback da solo.",
    "Come back here and tap Continue.": "Torna qui e tocca Continua.",
    "Come back here and tap Continue. SideInstaller asks for Loopback again when it's time to install.":
        "Torna qui e tocca Continua. SideInstaller chiede di nuovo Loopback quando è il momento di installare.",
    "Turn on your own VPN, then open SideInstaller and tap Continue.":
        "Attiva la tua VPN, poi apri SideInstaller e tocca Continua.",

    // MARK: - Settings › Anisette Server › Client config

    "That isn't an anisette client config. SideStore, siboot and SideInstaller export one as a .json file.":
        "Questa non è una configurazione client anisette. SideStore, siboot e SideInstaller ne esportano una come file .json.",
    "no anisette servers configured": "nessun server anisette configurato",
    "The anisette server didn't say: %@": "Il server anisette non lo ha detto: %@",
    "Client": "Client",
    "Client info": "Informazioni client",
    "User agent": "User agent",
    "Device ID": "ID dispositivo",
    "Made by SideInstaller": "Creato da SideInstaller",
    "Local user ID": "ID utente locale",
    "Serial number": "Numero di serie",
    "Not sent": "Non inviato",
    "The server's": "Quello del server",
    "Routing info": "Informazioni di instradamento",
    "Locale and Xcode": "Lingua e Xcode",
    "Locale": "Lingua",
    "Time zone": "Fuso orario",
    "Xcode version": "Versione di Xcode",
    "Client config": "Configurazione client",
    "Reset the client config?": "Ripristinare la configurazione client?",
    "SideInstaller goes back to its own values.": "SideInstaller torna ai propri valori.",
    "Use the server's": "Usa quella del server",
    "What SideInstaller tells Apple about the device it signs in from. An empty field is SideInstaller's own value; with others, Apple may refuse the sign-in. The file is the one SideStore and siboot use.":
        "Quello che SideInstaller dice ad Apple del dispositivo da cui accede. Un campo vuoto è il valore di SideInstaller; con altri, Apple può rifiutare l'accesso. Il file è quello che usano SideStore e siboot.",
    "Apple refuses “<macOS;…>”. Write “<Mac OS X;…>”.": "Apple rifiuta “<macOS;…>”. Scrivi “<Mac OS X;…>”.",
    "Discard changes": "Annulla le modifiche",
    "The client config can't be changed while an app is being installed or refreshed.":
        "La configurazione client non si può cambiare mentre un'app viene installata o rinnovata.",
    "%@ can't be that: only plain letters, digits and signs, on one line.":
        "%@ non può essere così: solo lettere semplici, cifre e simboli, su una riga.",
    "Saved. Apple takes this for another device, so SideInstaller signs in again and may ask you for a code.":
        "Salvato. Per Apple questo è un altro dispositivo, quindi SideInstaller accede di nuovo e può chiederti un codice.",
    "Saved.": "Salvato.",
    "That's what %@ says. Save to use it.": "È quello che dice %@. Salva per usarla.",
    "Read %@. Save to use it.": "Letto %@. Salva per usarla.",

    // MARK: - Developer portal

    "Deleting %d of %d": "Eliminazione di %d su %d",
    "Apple kept %d of %d: %@": "Apple ne ha tenuti %d su %d: %@",
    "Saved. %@ gets its app groups once it's signed and installed again.":
        "Salvato. %@ avrà i suoi gruppi di app quando verrà firmata e installata di nuovo.",
    "Apple sent no provisioning profile.": "Apple non ha inviato alcun profilo di provisioning.",
    "Developer portal": "Portale sviluppatori",
    "Load": "Carica",
    "Refused": "Rifiutato",
    "App IDs": "App ID",
    "Provisioning profiles": "Profili di provisioning",
    "App groups": "Gruppi di app",
    "Devices": "Dispositivi",
    "Search by name or identifier": "Cerca per nome o identificatore",
    "Apple refused this list: %@": "Apple ha rifiutato questo elenco: %@",
    "Delete all": "Elimina tutti",
    "Each app signed for your team has one, by its bundle ID.":
        "Ogni app firmata per il tuo team ne ha uno, in base al suo bundle ID.",
    "A free Apple ID gets 10 in 7 days, and each expires after 7 days.":
        "Un Apple ID gratuito ne ha 10 ogni 7 giorni, e ognuno scade dopo 7 giorni.",
    "%d left now.": "Ne restano %d.",
    "What lets an app run on your team's devices. SideInstaller gets the one an app needs as it installs or refreshes it.":
        "Ciò che permette a un'app di funzionare sui dispositivi del tuo team. SideInstaller ottiene quello che serve a un'app mentre la installa o la rinnova.",
    "Apps in the same group share files. Which ones an app may use is set on its App ID.":
        "Le app dello stesso gruppo condividono i file. Quali può usare un'app si imposta sul suo App ID.",
    "Apps signed for your team run on these.": "Le app firmate per il tuo team funzionano su questi.",
    "Register an App ID": "Registra un App ID",
    "Add an app group": "Aggiungi un gruppo di app",
    "Register a device": "Registra un dispositivo",
    "Nothing here yet.": "Ancora niente qui.",
    "Save the file": "Salva il file",
    "Copy the identifier": "Copia l'identificatore",
    "Disabled": "Disattivato",
    "Copy the UDID": "Copia l'UDID",
    "Options": "Opzioni",
    "Delete this App ID?": "Eliminare questo App ID?",
    "Delete this profile?": "Eliminare questo profilo?",
    "Delete all %d profiles?": "Eliminare tutti i %d profili?",
    "Delete this app group?": "Eliminare questo gruppo di app?",
    "Remove this device?": "Rimuovere questo dispositivo?",
    "Its provisioning profiles go with it.": "Vengono eliminati anche i suoi profili di provisioning.",
    "It doesn't give back one of your 10: “%@” stays taken until %@, and an app that uses it can't be refreshed until then.":
        "Non ti restituisce uno dei tuoi 10: “%@” resta occupato fino al %@, e fino ad allora un'app che lo usa non si può rinnovare.",
    "“%@” goes from Apple's portal. Installed apps keep opening until they expire.":
        "“%@” sparisce dal portale di Apple. Le app installate continuano ad aprirsi fino alla scadenza.",
    "Those made by hand too. Installed apps keep opening until they expire, and Apple makes a new profile at the next install or refresh.":
        "Anche quelli creati a mano. Le app installate continuano ad aprirsi fino alla scadenza, e Apple crea un nuovo profilo alla prossima installazione o al prossimo rinnovo.",
    "Apps that share files through “%@” can't once they're signed again.":
        "Le app che condividono file tramite “%@” non potranno più farlo quando verranno firmate di nuovo.",
    "Profiles made for “%@” stop counting for it. Apple may keep it in the list as disabled, and on a paid team it still takes its place this membership year.":
        "I profili creati per “%@” non valgono più per lui. Apple può tenerlo nell'elenco come disattivato e, in un team a pagamento, occupa ancora il suo posto per quest'anno di iscrizione.",
    "Kind": "Tipo",
    "iPhone, iPad or Apple Watch": "iPhone, iPad o Apple Watch",
    "The bundle ID the app is signed with.": "Il bundle ID con cui l'app viene firmata.",
    "The identifier apps use for the group. It starts with “group.”.":
        "L'identificatore che le app usano per il gruppo. Inizia con “group.”.",
    "The device's UDID, as a computer shows it in Finder or iTunes.":
        "L'UDID del dispositivo, come lo mostra un computer nel Finder o in iTunes.",
    "A bundle ID looks like com.example.app: letters, digits, dots and hyphens.":
        "Un bundle ID è fatto così: com.example.app, con lettere, cifre, punti e trattini.",
    "An app group's identifier starts with “group.”, like group.com.example.app.":
        "L'identificatore di un gruppo di app inizia con “group.”, come group.com.example.app.",
    "That isn't a UDID: 40 letters and digits, or 8, a hyphen and 16.":
        "Questo non è un UDID: 40 lettere e cifre, oppure 8, un trattino e 16.",
    "Bundle ID": "Bundle ID",
    "Expires": "Scade",
    "Save profile": "Salva profilo",
    "None on.": "Nessuna attiva.",
    "Add capabilities": "Aggiungi funzionalità",
    "It has app groups on. Apple tells which only in its profile.":
        "Ha i gruppi di app attivi. Apple dice quali solo nel suo profilo.",
    "Read its app groups": "Leggi i suoi gruppi di app",
    "Your team's app groups aren't loaded.": "I gruppi di app del tuo team non sono caricati.",
    "Your team has no app groups yet. Add one under App groups.":
        "Il tuo team non ha ancora gruppi di app. Aggiungine uno in Gruppi di app.",
    "Saving puts these in place of the ones it has.": "Salvando, questi prendono il posto di quelli che ha.",

    // MARK: - Client config and the daily refresh

    "You set the client config by hand, and Apple may not take it. Reset it in Settings › Anisette Server › Client config.":
        "Hai impostato a mano la configurazione client, e Apple potrebbe non accettarla. Ripristinala in Impostazioni › Server Anisette › Configurazione client.",
    "Refresh every day": "Rinnova ogni giorno",
    "In the Shortcuts app, make a new shortcut.": "Nell'app Comandi Rapidi, crea un nuovo comando.",
    "Add “Set VPN”, and have it connect to Loopback.":
        "Aggiungi “Imposta VPN” e fallo connettere a Loopback.",
    "Add SideInstaller's “Refresh All Apps”, then “Show Notification” with its result.":
        "Aggiungi “Refresh All Apps” di SideInstaller, poi “Mostra notifica” con il suo risultato.",
    "Under Automation, add “Time of Day”: Daily and Run Immediately. Then pick the shortcut.":
        "In Automazioni, aggiungi “Ora del giorno”: Ogni giorno ed Esegui immediatamente. Poi scegli il comando.",
    "Open Shortcuts": "Apri Comandi Rapidi",

    // MARK: - JIT in LiveContainer, and from Shortcuts

    "LiveContainer doesn't have %@ any more, or hides or locks it. Load the apps again.":
        "LiveContainer non ha più %@, oppure la nasconde o la blocca. Carica di nuovo le app.",
    "%@ isn't on this iPhone, or isn't signed so that a debugger can attach to it.":
        "%@ non è su questo iPhone, o non è firmata in modo che un debugger possa collegarsi.",
    "%@ quit before JIT was on.": "%@ si è chiusa prima che il JIT fosse attivo.",
    "JIT is on for %@ already. Quit it, then try again.":
        "Il JIT è già attivo per %@. Chiudila, poi riprova.",
    "JIT is being turned on for another app. Try again when it's done.":
        "Il JIT si sta attivando per un'altra app. Riprova quando ha finito.",
    "In LiveContainer": "In LiveContainer",
    "LiveContainer's apps couldn't be read: %@": "Impossibile leggere le app di LiveContainer: %@",
    "No apps to list. Hidden and locked apps, and those LiveContainer shares with its copies, aren't shown.":
        "Nessuna app da mostrare. Le app nascoste e bloccate, e quelle che LiveContainer condivide con le sue copie, non compaiono.",
    "Each opens straight in LiveContainer, with JIT on.":
        "Ognuna si apre direttamente in LiveContainer, con il JIT attivo.",

    // MARK: - My apps and Settings

    "Refresh them every day with Shortcuts": "Rinnovale ogni giorno con Comandi Rapidi",
    "Set by hand": "Impostata a mano",

    // MARK: - Sources: beta builds and screenshots

    "This is a build from before a release, so it may be unstable. It's installed over the copy on this iPhone, which keeps its data.":
        "È una build precedente a una versione, quindi può essere instabile. Viene installata sopra la copia su questo iPhone, che mantiene i suoi dati.",
    "Beta builds": "Build beta",
    "Builds from before a release. They may be unstable.":
        "Build precedenti a una versione. Possono essere instabili.",
    "Screenshots": "Schermate",

    // MARK: - App IDs: taking over a free one, and one for each extension

    "Use one that's free": "Usane uno libero",
    "Or use one that's free": "Oppure usane uno libero",
    "These App IDs belong to apps that are gone. The app you pick one for is installed under its bundle ID, and its updates and refreshes keep it.":
        "Questi App ID sono di app che non ci sono più. L'app per cui ne scegli uno viene installata con il suo bundle id, e aggiornamenti e rinnovi lo mantengono.",
    "Its extensions get an App ID each, so signing registers %d. Each counts for 7 days.":
        "Le sue estensioni ricevono un App ID ciascuna, quindi la firma ne registra %d. Ognuno conta per 7 giorni.",
    "An App ID for each extension": "Un App ID per ogni estensione",
    "An App ID for its extension takes one more of yours. Only for an app that's refused without it.":
        "Un App ID per la sua estensione ne occupa uno in più dei tuoi. Solo per un'app che senza viene rifiutata.",
    "An App ID for each extension takes %d more of yours. Only for an app that's refused without them.":
        "Un App ID per ogni estensione ne occupa altri %d dei tuoi. Solo per un'app che senza viene rifiutata.",
    "Used by %@": "Usato da %@",
    "Free: no app uses it": "Libero: nessuna app lo usa",
    "Used by": "Usato da",
    "No app on this iPhone": "Nessuna app su questo iPhone",
    "%@ has an extension signed with the app's own profile, and it was refused that way.":
        "%@ ha un'estensione firmata con il profilo dell'app, e così è stata rifiutata.",
    "%@ has %d extensions signed with the app's own profile, and it was refused that way.":
        "%@ ha %d estensioni firmate con il profilo dell'app, e così è stata rifiutata.",
    "Its extensions were refused": "Le sue estensioni sono state rifiutate",
    "With an App ID of its own it may work: that takes one more of your App IDs. Or leave it out under Customize.":
        "Con un App ID proprio può funzionare: ne occupa uno in più dei tuoi. Oppure lasciala fuori in Personalizza.",
    "With an App ID each they may work: that takes %d more of your App IDs. Or leave extensions out under Customize.":
        "Con un App ID ciascuna possono funzionare: ne occupano altri %d dei tuoi. Oppure lascia fuori qualche estensione in Personalizza.",
    "Give each an App ID": "Dai un App ID a ciascuna",

    // MARK: - Deleting an app, signing it again and updating all

    "An install is already running. Wait for it to finish, then update.":
        "Un'installazione è già in corso. Aspetta che finisca, poi aggiorna.",
    "An install is already running. Wait for it to finish, then delete the app.":
        "Un'installazione è già in corso. Aspetta che finisca, poi elimina l'app.",
    "Nothing was updated.": "Non è stato aggiornato niente.",
    "Downloading %@": "Download di %@",
    "Updating %@": "Aggiornamento di %@",
    "Updated %d of %d apps.": "Aggiornate %d app su %d.",
    "Updated %@.": "%@: aggiornata.",
    "The app and its data are deleted from this iPhone.":
        "L'app e i suoi dati vengono eliminati da questo iPhone.",
    "Your apps are being refreshed. Wait for that to finish, then try again.":
        "Le tue app sono in fase di rinnovo. Aspetta che finisca, poi riprova.",
    "What the source has for %@ isn't an IPA.": "Quello che la sorgente ha per %@ non è un IPA.",
    "The source has another app there now (%@).": "Lì la sorgente ora ha un'altra app (%@).",
    "SideInstaller doesn't have its IPA any more.": "SideInstaller non ha più il suo IPA.",
    "Update %@?": "Aggiornare %@?",
    "Update %d apps?": "Aggiornare %d app?",
    "Update all": "Aggiorna tutte",
    "They're downloaded from their sources, signed and installed over the copies on this iPhone, which keep their data.":
        "Vengono scaricate dalle loro sorgenti, firmate e installate sopra le copie su questo iPhone, che mantengono i loro dati.",

    // MARK: - Apple Watch

    "Tap Trust on your Apple Watch": "Tocca Autorizza sul tuo Apple Watch",
    "Installing on your Apple Watch": "Installazione sul tuo Apple Watch",
    "Not on the Watch yet": "Non ancora sul Watch",
    "Your Apple Watch asks whether to trust SideInstaller, this one time. Keep it unlocked and close to your iPhone.":
        "Il tuo Apple Watch chiede, solo questa volta, se autorizzare SideInstaller. Tienilo sbloccato e vicino all'iPhone.",
    "Skip the Apple Watch app": "Salta l'app per Apple Watch",
    "Install on Apple Watch": "Installa su Apple Watch",
    "Its Apple Watch app goes to the Watch paired with this iPhone, and needs App IDs of its own.":
        "La sua app per Apple Watch va sul Watch abbinato a questo iPhone, e le servono App ID propri.",
    "Install its Apple Watch app": "Installa la sua app per Apple Watch",
    "Its Apple Watch app was left out: no paired Apple Watch was found.":
        "La sua app per Apple Watch è stata lasciata fuori: non è stato trovato nessun Apple Watch abbinato.",
    "Its Apple Watch app doesn't run on this Watch.":
        "La sua app per Apple Watch non funziona su questo Watch.",
    "Its Apple Watch app wasn't installed. Unlock the Watch, keep it close and refresh the app to try again.":
        "La sua app per Apple Watch non è stata installata. Sblocca il Watch, tienilo vicino e rinnova l'app per riprovare.",
    "Its Apple Watch app wasn't refreshed: %@":
        "La sua app per Apple Watch non è stata rinnovata: %@",

    // MARK: - Apple TV

    "That Apple TV isn't paired any more.": "Quell'Apple TV non è più abbinata.",
    "Join Wi-Fi first: the Apple TV has to be on the same network as this iPhone.":
        "Prima collegati al Wi-Fi: l'Apple TV deve essere sulla stessa rete di questo iPhone.",
    "Connecting to %@": "Connessione a %@",
    "%@ no longer accepts SideInstaller's pairing. Pair it again.":
        "%@ non accetta più l'abbinamento di SideInstaller. Abbinala di nuovo.",
    "%@ doesn't answer. Turn it on, on the same Wi-Fi as this iPhone, then try again.":
        "%@ non risponde. Accendila, sullo stesso Wi-Fi di questo iPhone, poi riprova.",
    "Looking for an Apple TV": "Ricerca di un'Apple TV",
    "SideInstaller found no Apple TV that's ready to pair. On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices and stay on that page, then try again. If it's open already, check that Local Network is on for SideInstaller in this iPhone's Settings.":
        "SideInstaller non ha trovato nessuna Apple TV pronta per l'abbinamento. Sull'Apple TV apri Impostazioni › Telecomandi e dispositivi › App Remote e dispositivi, resta su quella pagina e riprova. Se è già aperta, controlla che Rete locale sia attiva per SideInstaller nelle Impostazioni di questo iPhone.",
    "Paired with %@, but it doesn't answer yet. Try to install an app in a moment.":
        "Abbinata a %@, che però non risponde ancora. Prova a installare un'app tra un momento.",
    "The Apple TV wants a pause after so many tries. Pair again in %d seconds.":
        "L'Apple TV vuole una pausa dopo così tanti tentativi. Riprova l'abbinamento tra %d secondi.",
    "The Apple TV didn't finish pairing. Open its Remote App and Devices page again, then try again.":
        "L'Apple TV non ha completato l'abbinamento. Riapri la sua pagina App Remote e dispositivi, poi riprova.",
    "That wasn't the code. Open the Remote App and Devices page on the Apple TV again, then try again.":
        "Il codice non era quello. Riapri la pagina App Remote e dispositivi sull'Apple TV, poi riprova.",
    "Paired with %@.": "Abbinato a %@.",
    "Turn on Developer Mode there too: Settings › Privacy & Security › Developer Mode.":
        "Attiva anche lì la Modalità sviluppatore: Impostazioni › Privacy e sicurezza › Modalità sviluppatore.",
    "Signing %@": "Firma di %@",
    "This Apple TV already has three apps signed with a free Apple ID, the most tvOS allows, counting expired ones. Delete one of them, then try again.":
        "Questa Apple TV ha già tre app firmate con un Apple ID gratuito, il massimo consentito da tvOS, contando anche quelle scadute. Eliminane una, poi riprova.",
    "%@ isn't an Apple TV app.": "%@ non è un'app per Apple TV.",
    "SideInstaller can't read that IPA any more. Import it again.":
        "SideInstaller non riesce più a leggere quell'IPA. Importalo di nuovo.",
    "%@ needs tvOS %@ or later, and this Apple TV runs tvOS %@.":
        "%@ richiede tvOS %@ o successivo, e questa Apple TV ha tvOS %@.",
    "Signing in to Apple": "Accesso ad Apple",
    "%@ is on %@.": "%@ è su %@.",
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Import it and install it again.":
        "Questa volta %@ va firmata di nuovo, e SideInstaller non ha l'IPA da cui è stata installata. Importalo e installala di nuovo.",
    "SideInstaller hasn't installed an app on an Apple TV yet, so there's nothing to refresh.":
        "SideInstaller non ha ancora installato app su un'Apple TV, quindi non c'è niente da rinnovare.",
    "Deleting %@": "Eliminazione di %@",
    "Forget %@?": "Dimenticare %@?",
    "Forget": "Dimentica",
    "To install apps there again, pair it again.":
        "Per installarci di nuovo delle app, abbinala un'altra volta.",
    "SideInstaller can't refresh its apps any more: each stops opening once its days run out.":
        "SideInstaller non può più rinnovare le sue app: ognuna smette di aprirsi quando finiscono i suoi giorni.",
    "Stopping after this step": "Si ferma dopo questo passaggio",
    "That wasn't the code. Type the new one the Apple TV shows.":
        "Il codice non era quello. Scrivi quello nuovo mostrato dall'Apple TV.",
    "Type the code the Apple TV shows.": "Scrivi il codice mostrato dall'Apple TV.",
    "Code": "Codice",
    "Pair": "Abbina",
    "Which Apple TV?": "Quale Apple TV?",
    "Pair another Apple TV": "Abbina un'altra Apple TV",
    "Pair your Apple TV": "Abbina la tua Apple TV",
    "Connect the Apple TV and this iPhone to the same network.":
        "Collega l'Apple TV e questo iPhone alla stessa rete.",
    "On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices, and stay on that page.":
        "Sull'Apple TV apri Impostazioni › Telecomandi e dispositivi › App Remote e dispositivi, e resta su quella pagina.",
    "Tap Pair here, then type the code the Apple TV shows.":
        "Tocca Abbina qui, poi scrivi il codice mostrato dall'Apple TV.",
    "Apps made for Apple TV are signed with your Apple ID, as on this iPhone, and last 7 days on a free one.":
        "Le app fatte per Apple TV si firmano con il tuo Apple ID, come su questo iPhone, e con uno gratuito durano 7 giorni.",
    "SideInstaller hasn't put an app there yet.":
        "SideInstaller non ci ha ancora messo nessuna app.",
    "Install an app": "Installa un'app",
    "Install on %@": "Installa su %@",
    "Only apps made for Apple TV (tvOS) run there. They use your Apple ID's App IDs, too.":
        "Lì funzionano solo le app fatte per Apple TV (tvOS). Anche loro usano gli App ID del tuo Apple ID.",
    "Installed on": "Installata su",
    "Sign again": "Firma di nuovo",
    "Delete app": "Elimina app",
    "Delete %@?": "Eliminare %@?",
    "The app and its data are deleted from the Apple TV.":
        "L'app e i suoi dati vengono eliminati dall'Apple TV.",
    "On Apple TV": "Su Apple TV",
    "Minimum tvOS": "tvOS minimo",
    "SideInstaller is busy with your Apple TV. Wait for it to finish, then try again.":
        "SideInstaller è occupato con la tua Apple TV. Aspetta che finisca, poi riprova.",
    "Apple wouldn't register the Apple TV (%@).": "Apple non ha registrato l'Apple TV (%@).",
    "%@ is an Apple TV app. Install it from Tools › Apple TV.":
        "%@ è un'app per Apple TV. Installala da Strumenti › Apple TV.",

    // MARK: - LiveContainer: its copies, and installing into it

    "It takes no App ID there, and isn't one of a free Apple ID's 3 apps.":
        "Lì non occupa App ID, e non è una delle 3 app di un Apple ID gratuito.",
    "Install as": "Installa come",
    "LiveContainer2 and 3 open the apps you convert to shared apps in LiveContainer, so two of those can be open at once. Install LiveContainer itself first. Each copy counts as one of the three apps a free Apple ID allows.":
        "LiveContainer2 e 3 aprono le app che converti in app condivise in LiveContainer, così se ne possono tenere aperte due insieme. Installa prima LiveContainer. Ogni copia conta come una delle tre app consentite da un Apple ID gratuito.",
    "Install LiveContainer with this Apple ID first: its copies share its apps.":
        "Installa prima LiveContainer con questo Apple ID: le sue copie ne condividono le app.",
    "SideInstaller makes copies of LiveContainer with an Apple ID only. Pick yours under Settings › Signing.":
        "SideInstaller fa copie di LiveContainer solo con un Apple ID. Scegli il tuo in Impostazioni › Firma.",
    "Opening LiveContainer": "Apertura di LiveContainer",
    "LiveContainer has %@ and installs it now.": "LiveContainer ha %@ e ora lo installa.",
    "Waiting for LiveContainer to ask for %@": "In attesa che LiveContainer chieda %@",
    "LiveContainer is getting %@": "LiveContainer sta ricevendo %@",
    "LiveContainer stopped reading the app. Try again.":
        "LiveContainer ha smesso di leggere l'app. Riprova.",
    "LiveContainer didn't ask for the app. Open it, close what runs in it, then try again.":
        "LiveContainer non ha chiesto l'app. Aprilo, chiudi quello che c'è in esecuzione, poi riprova.",

    // MARK: - Links that add a source

    "Add this source?": "Aggiungere questa sorgente?",
    "Its apps, their updates and its news show under Sources. Only add a source you trust: anyone can publish one.":
        "Le sue app, i loro aggiornamenti e le sue novità compaiono in Sorgenti. Aggiungi solo sorgenti di cui ti fidi: chiunque può pubblicarne una.",
    "That link has no source in it. It needs ?url= followed by the https:// address of the source.":
        "Quel link non contiene nessuna sorgente. Serve ?url= seguito dall'indirizzo https:// della sorgente.",
    "That link names no app. It needs ?app= followed by the app's bundle ID.":
        "Quel link non indica nessuna app. Serve ?app= seguito dal bundle id dell'app.",

    // MARK: - Sources: news, and their links in and out

    "There's no source link in it.": "Non contiene nessun link a una sorgente.",
    "Added %d sources.": "%d sorgenti aggiunte.",
    "Added 1 source.": "1 sorgente aggiunta.",
    "You already had %d of them.": "%d le avevi già.",
    "You already had 1 of them.": "1 l'avevi già.",
    "%d more": "altre %d",
    "Not added: %@": "Non aggiunte: %@",
    "News": "Novità",
    "Show all %d": "Mostra tutte e %d",
    "Copy the links": "Copia i link",
    "Save as a file": "Salva come file",
    "Import sources": "Importa sorgenti",
    "Copy a link that adds it": "Copia un link che la aggiunge",
    "Read this source": "Leggi questa sorgente",
    "Show its news": "Mostra le sue novità",
    "Paste the links of sources, one under the other, or choose a file with them.":
        "Incolla i link delle sorgenti, uno sotto l'altro, o scegli un file che li contiene.",
    "Choose a file": "Scegli un file",
    "Show %@": "Mostra %@",
    "Read more": "Leggi tutto",

    // MARK: - JIT: own scripts and Home Screen icons

    "%@ stopped: %@": "%@ si è fermato: %@",
    "In Settings, tap Profile Downloaded, then Install. After that, the icon for %@ is on the Home Screen.":
        "In Impostazioni tocca Profilo scaricato, poi Installa. Dopo, l'icona di %@ sarà nella schermata Home.",
    "Safari didn't take the profile. Try again, and tap Allow when Safari asks.":
        "Safari non ha preso il profilo. Riprova, e tocca Consenti quando Safari lo chiede.",
    "LiveContainer's script": "Script di LiveContainer",
    "%@ isn't a script SideInstaller can keep: a .js file up to 512 KB.":
        "%@ non è uno script che SideInstaller può tenere: serve un file .js fino a 512 KB.",
    "%@ isn't a script that can run: %@": "%@ non è uno script eseguibile: %@",
    "Add to the Home Screen": "Aggiungi alla schermata Home",
    "Open Safari": "Apri Safari",
    "An icon that opens %@ with JIT, through SideInstaller. Safari asks about a profile: tap Allow, then Done. Then, in Settings, tap Profile Downloaded and Install.":
        "Un'icona che apre %@ con il JIT, tramite SideInstaller. Safari chiede di un profilo: tocca Consenti, poi OK. Quindi, in Impostazioni, tocca Profilo scaricato e Installa.",
    "Remove %@?": "Rimuovere %@?",
    "Apps that use it go back to Auto.": "Le app che lo usano tornano su Auto.",
    "Home Screen icon": "Icona nella schermata Home",
    "Your own scripts": "I tuoi script",
    "JIT scripts made for StikDebug (.js). Pick one in the menu under an app's name.":
        "Script JIT fatti per StikDebug (.js). Scegline uno nel menu sotto il nome di un'app.",
    "Import a script": "Importa uno script",
    "With JIT on, as soon as this iPhone's debugger is ready.":
        "Con il JIT attivo, appena il debugger di questo iPhone è pronto.",

    // MARK: - Mobile Data Mode with Clash Mi

    "No Wi-Fi around? With the free app Clash Mi in place of WireGuard it works on mobile data too: SideInstaller's Settings show how, under Backup connection.":
        "Niente Wi-Fi nei dintorni? Con l'app gratuita Clash Mi al posto di WireGuard funziona anche con i dati cellulare: le Impostazioni di SideInstaller mostrano come, in Connessione di riserva.",
    "Use mobile data": "Usa i dati cellulare",
    "On mobile data": "Su rete cellulare",
    "On mobile data, SideInstaller connects with Mobile Data Mode, which needs a VPN that keeps going in Airplane Mode. WireGuard pauses then; the free app Clash Mi doesn't.":
        "Con i dati cellulare, SideInstaller si connette con la Modalità dati cellulare, che richiede una VPN che resti attiva in modalità aereo. WireGuard in quel caso va in pausa; l'app gratuita Clash Mi no.",
    "Get Clash Mi from the App Store.": "Scarica Clash Mi dall'App Store.",
    "Tap Add to Clash Mi, then Add there.": "Tocca Aggiungi a Clash Mi, poi Aggiungi nell'app.",
    "In Clash Mi, pick the profile SideInstaller and connect. Then come back here.":
        "In Clash Mi scegli il profilo SideInstaller e connettiti. Poi torna qui.",
    "Add to Clash Mi": "Aggiungi a Clash Mi",
    "Waiting for Clash Mi to add the profile…": "In attesa che Clash Mi aggiunga il profilo…",
    "It works on Wi-Fi too. Unlike WireGuard's, this VPN carries all of this iPhone's traffic, which goes on as it is.":
        "Funziona anche con il Wi-Fi. A differenza di quella di WireGuard, in questa VPN passa tutto il traffico di questo iPhone, che prosegue così com'è.",
    "Clash Mi has the profile. Pick SideInstaller in it and connect.":
        "Clash Mi ha il profilo. Scegli SideInstaller nell'app e connettiti.",
    "Clash Mi isn't installed on this iPhone.": "Clash Mi non è installata su questo iPhone.",
    "Clash Mi didn't add the profile. Tap Add to Clash Mi, then Add there.":
        "Clash Mi non ha aggiunto il profilo. Tocca Aggiungi a Clash Mi, poi Aggiungi nell'app.",

    // MARK: - Proxy

    "Proxy": "Proxy",
    "The proxy can't be reached. Check its address and port.":
        "Il proxy non è raggiungibile. Controlla indirizzo e porta.",
    "That isn't a proxy of this kind.": "Quello non è un proxy di questo tipo.",
    "The proxy refused the user name or password.":
        "Il proxy ha rifiutato il nome utente o la password.",
    "The proxy answers, but the internet can't be reached through it.":
        "Il proxy risponde, ma attraverso di lui internet non è raggiungibile.",
    "The proxy didn't answer in time.": "Il proxy non ha risposto in tempo.",
    "The proxy is connected.": "Il proxy è connesso.",
    "The proxy is connected, but %@ doesn't answer through it.":
        "Il proxy è connesso, ma %@ non risponde attraverso di lui.",
    "Use the proxy": "Usa il proxy",
    "For a network that blocks Apple or GitHub. Signing in, the sources and downloads go through it; installing on this iPhone doesn't.":
        "Per una rete che blocca Apple o GitHub. L'accesso, le sorgenti e i download passano dal proxy; l'installazione su questo iPhone no.",
    "Address and port": "Indirizzo e porta",
    "User name, if it has one": "Nome utente, se c'è",
    "Password (unchanged)": "Password (invariata)",
    "Password, if it has one": "Password, se c'è",
    "Connect": "Connetti",
    "Connecting…": "Connessione…",
    "Type its address and port, such as proxy.example.com:8080.":
        "Scrivi indirizzo e porta, ad esempio proxy.example.com:8080.",
    "Remove the proxy": "Rimuovi il proxy",

    // MARK: - About

    "Where taking over App IDs, Apple TV, the Apple Watch and more come from. By barismd, MIT.":
        "Da qui arrivano il riutilizzo degli App ID, Apple TV, Apple Watch e altro. Di barismd, MIT.",
    "How an app gets to the Apple Watch through the iPhone. By AdminZachary, MIT.":
        "Come un'app arriva sull'Apple Watch passando dall'iPhone. Di AdminZachary, MIT.",

    // MARK: - Certificates iOS refuses, and SideInstaller updating itself

    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. Under Tools › Certificates, revoke the one SideInstaller signs with, then try again: it gets a new one.":
        "iOS dice che il certificato con cui è stata firmata questa app non è più valido: è stato revocato o è scaduto. In Strumenti › Certificati revoca quello con cui firma SideInstaller, poi riprova: ne ottiene uno nuovo.",
    "iOS says your certificate “%@” is no longer valid: it was revoked or has run out. Import another one under Settings › Signing, or pick your Apple ID there.":
        "iOS dice che il tuo certificato “%@” non è più valido: è stato revocato o è scaduto. Importane un altro in Impostazioni › Firma, oppure scegli lì il tuo Apple ID.",
    "This app's provisioning profile is banned (0xe8008024), so the device won't install it. Signing it again probably won't help: sign in with another Apple ID.":
        "Il profilo di provisioning di questa app è bandito (0xe8008024), quindi il dispositivo non la installa. Firmarla di nuovo probabilmente non servirà: accedi con un altro Apple ID.",
    "Your provisioning profile “%@” is banned (0xe8008024), so iOS won't install apps signed with it. Import another certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "Il tuo profilo di provisioning “%@” è bandito (0xe8008024), quindi iOS non installa le app firmate con quel profilo. Importa un altro certificato e un altro profilo in Impostazioni › Firma, oppure scegli lì il tuo Apple ID.",
    "iOS refused your certificate":
        "iOS ha rifiutato il tuo certificato",
    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. If this iPhone's date is wrong, set it right and tap Install again. Otherwise revoke the certificate: SideInstaller gets a new one and the install continues. It can't be undone.":
        "iOS dice che il certificato con cui è stata firmata questa app non è più valido: è stato revocato o è scaduto. Se la data di questo iPhone è sbagliata, correggila e tocca di nuovo Installa. Altrimenti revoca il certificato: SideInstaller ne ottiene uno nuovo e l'installazione continua. Non si può annullare.",
    "SideInstaller closes when the new version is in place. That's iOS replacing it, not a crash: open it again from the Home Screen.":
        "SideInstaller si chiude quando la nuova versione è al suo posto. È iOS che la sostituisce, non un crash: riaprila dalla schermata Home.",
    "Open it again in a moment.":
        "Riaprila tra un attimo.",
    "This is the new SideInstaller, version %@. iOS closed the old one to put it in place.":
        "Questo è il nuovo SideInstaller, versione %@. iOS ha chiuso quello vecchio per metterlo al suo posto.",
]

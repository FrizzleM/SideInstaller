import Foundation

/// Dutch translations (same rules as `spanishStrings`).

let dutchStrings: [String: String] = [

    // MARK: - Shared

    "Cancel": "Annuleer",
    "Copy": "Kopieer",
    "Copy logs": "Kopieer logboek",
    "Email": "E-mail",
    "Password": "Wachtwoord",
    "Install": "Installeer",
    "Installing": "Installeren",
    "Cancelling": "Annuleren",
    "Installed": "Geïnstalleerd",
    "Something went wrong": "Er is iets misgegaan",
    "an app by Frizzle": "een app van Frizzle",
    "device": "apparaat",

    // MARK: - Welcome

    "I have accepted the": "Ik ga akkoord met de",
    "Start": "Begin",

    // Pre-iOS 27: the pairing file has to be imported

    "You'll need a pairing file": "Je hebt een koppelbestand nodig",
    "This iPhone runs iOS %@. Only iOS %@ can pair with itself, so you'll have to make a pairing file on a computer — with jitterbugpair or pymobiledevice3 — and import it in the app. SideInstaller walks you through it.":
        "Op deze iPhone staat iOS %@. Alleen iOS %@ kan met zichzelf koppelen, dus je moet op een computer een koppelbestand maken, met jitterbugpair of pymobiledevice3, en dat in de app importeren. SideInstaller legt je uit hoe.",

    // iOS 27 runs on this iPhone: recommended at setup

    "Update to iOS %@": "Werk bij naar iOS %@",
    "This iPhone can run iOS %@, where SideInstaller works without a computer: the iPhone pairs with itself, so there's no pairing file to make. Update in Settings › General › Software Update.":
        "Op deze iPhone kan iOS %@, waarmee SideInstaller zonder computer werkt: de iPhone koppelt met zichzelf, dus er is geen koppelbestand te maken. Werk bij via Instellingen › Algemeen › Software-update.",
    "OK": "OK",

    // MARK: - Account setup & Settings › Account

    "Sign in with your Apple ID": "Log in met je Apple ID",
    "Don't worry, these are stored locally": "Geen zorgen, dit blijft op je iPhone",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in.":
        "Bewaard in de sleutelhanger van deze iPhone, en bij het inloggen alleen naar Apple gestuurd.",
    "Continue": "Ga door",
    "Set this up later": "Stel dit later in",
    "Add Apple ID": "Voeg Apple ID toe",
    "Edit Apple ID": "Wijzig Apple ID",
    "Save": "Bewaar",
    "Enter the password again to save this Apple ID.":
        "Voer het wachtwoord opnieuw in om dit Apple ID te bewaren.",
    "Account": "Account",
    "In use": "In gebruik",
    "The Apple ID can't be changed while an app is being installed or refreshed.":
        "Het Apple ID kan niet worden gewijzigd terwijl er een app wordt geïnstalleerd of vernieuwd.",
    "Edit": "Wijzig",
    "Remove": "Verwijder",
    "No Apple ID saved yet. Add one and SideInstaller will use it for every sign-in.":
        "Nog geen Apple ID bewaard. Voeg er een toe, dan gebruikt SideInstaller het bij elke login.",
    "Remove this Apple ID?": "Dit Apple ID verwijderen?",
    "“%@” and its saved password will be deleted from this iPhone. Nothing changes on your Apple account.":
        "“%@” en het bewaarde wachtwoord worden van deze iPhone verwijderd. Aan je Apple-account verandert niets.",
    "This iPhone's keychain refused to store the password (error %d), so it's kept only until SideInstaller quits.":
        "De sleutelhanger van deze iPhone wilde het wachtwoord niet bewaren (fout %d), dus het blijft alleen bewaard tot SideInstaller stopt.",
    "No Apple ID saved. Add one in Settings › Account.":
        "Geen Apple ID bewaard. Voeg er een toe in Instellingen › Account.",

    "Add your Apple ID": "Voeg je Apple ID toe",
    "Open Settings with the gear at the top right.":
        "Open de instellingen met het tandwiel rechtsboven.",
    "Under Account, tap “Add Apple ID” and enter your email and password.":
        "Tik onder Account op “Voeg Apple ID toe” en voer je e-mailadres en wachtwoord in.",

    // MARK: - Tabs, Tools menu & two-factor prompt

    "Tools": "Tools",

    // MARK: - Tabs & two-factor prompt

    "Pairing": "Koppelen",
    "Certificates": "Certificaten",
    "Two-Factor Code": "Code voor verificatie in twee stappen",
    "6-digit code": "Code van 6 cijfers",
    "Enter the code Apple just sent to your trusted device.":
        "Voer de code in die Apple net naar je vertrouwde apparaat heeft gestuurd.",
    "Enter the code Apple texted to %@.": "Voer de code in die Apple naar %@ heeft ge-sms't.",
    "Enter the code Apple texted to your phone.":
        "Voer de code in die Apple naar je telefoon heeft ge-sms't.",
    "Apple is calling %@. Enter the code you hear.": "Apple belt %@. Voer de code in die je hoort.",
    "Apple is calling your phone. Enter the code you hear.":
        "Apple belt je telefoon. Voer de code in die je hoort.",
    "Choose how Apple should send your verification code.":
        "Kies hoe Apple je verificatiecode moet sturen.",
    "Choose How to Get a Code": "Kies hoe je een code krijgt",
    "Verify": "Verifieer",
    "Didn't get it?": "Niet ontvangen?",
    "Send a new code to my devices": "Stuur een nieuwe code naar mijn apparaten",
    "Text me a new code": "Sms me een nieuwe code",
    "Call me again": "Bel me opnieuw",
    "Send a code to my Apple devices": "Stuur een code naar mijn Apple-apparaten",
    "Text %@": "Sms %@",
    "Call %@": "Bel %@",
    "Checking the code…": "Code controleren…",
    "Requesting a new code…": "Nieuwe code aanvragen…",
    "Sending a code to your devices…": "Code naar je apparaten sturen…",
    "Texting a code to %@…": "Code sms'en naar %@…",
    "Calling %@…": "%@ bellen…",

    // MARK: - Install tab

    "Update available": "Update beschikbaar",
    "SideInstaller %@ is available — you're on %@.":
        "SideInstaller %@ is beschikbaar; jij hebt %@.",
    "Get the latest version": "Download de nieuwste versie",

    // Release notes (About, the update banner's "What's new")

    "Release notes": "Releaseopmerkingen",
    "What changed in each version, from GitHub.": "Wat er in elke versie is veranderd, van GitHub.",
    "New": "Nieuw",
    "No notes for this version.": "Geen opmerkingen bij deze versie.",
    "View on GitHub": "Bekijk op GitHub",
    "Open on GitHub": "Open op GitHub",
    "Couldn't load the release notes. Check your connection and try again.":
        "Kan de releaseopmerkingen niet laden. Controleer je verbinding en probeer het opnieuw.",
    "GitHub is limiting requests from this network. Try again in a few minutes.":
        "GitHub beperkt de verzoeken van dit netwerk. Probeer het over een paar minuten opnieuw.",

    "From the website": "Van de website",
    "Sign it with your Apple ID": "Onderteken met je Apple ID",
    "Install it in LiveContainer": "Installeer in LiveContainer",
    "LiveContainer isn't installed on this iPhone.":
        "LiveContainer is niet geïnstalleerd op deze iPhone.",
    "Release": "Kanaal",
    "Reinstall": "Installeer opnieuw",
    "Install %@": "Installeer %@",
    "Custom .ipa": "Eigen .ipa",
    "Import .ipa": "Importeer .ipa",
    "Importing…": "Importeren…",
    "Replace": "Vervang",
    "or": "of",
    "Paste a download link": "Plak een downloadlink",
    "SideInstaller recognizes this as %@ and sets it up just like its own download.":
        "SideInstaller herkent dit als %@ en stelt het net zo in als bij zijn eigen download.",
    "Downloading… %d%%": "Downloaden… %d%%",
    "Downloading… %@": "Downloaden… %@",
    "iOS %@ required": "iOS %@ vereist",
    "This iPhone runs iOS %@, which SideInstaller can't install on. Update to iOS %@ or later in Settings › General › Software Update.":
        "Op deze iPhone staat iOS %@, en daar kan SideInstaller niet op installeren. Werk bij naar iOS %@ of nieuwer via Instellingen › Algemeen › Software-update.",
    "Pairing code": "Koppelcode",
    "Type this into the prompt in Settings.": "Typ dit in het venster in Instellingen.",
    "Install stopped": "Installatie gestopt",
    "Close": "Sluit",
    "Yes": "Ja",
    "No": "Nee",
    "Closing this popup will end the process. Are you sure?":
        "Als je dit venster sluit, stopt het proces. Weet je het zeker?",
    "Cancel the install?": "De installatie annuleren?",
    "Success: last steps": "Gelukt: laatste stappen",
    "Action needed": "Actie vereist",
    "Step %@ of %@": "Stap %@ van %@",
    "Show all steps": "Toon alle stappen",
    "Show fewer steps": "Toon minder stappen",

    // MARK: - LocalDevVPN

    "LocalDevVPN isn't connected. Connect it, then try again.":
        "LocalDevVPN is niet verbonden. Maak verbinding en probeer het opnieuw.",

    // MARK: - Install steps

    "Check the connection": "Controleer de verbinding",
    "Get pairing file": "Haal het koppelbestand op",
    "Open the device link": "Open de verbinding met het apparaat",
    "Sign in to Apple ID": "Log in met je Apple ID",
    "Download %@": "Download %@",
    "Use your imported IPA": "Gebruik je geïmporteerde IPA",
    "Use a custom .ipa instead": "Gebruik een eigen .ipa",
    "Pick an .ipa to install.": "Kies een .ipa om te installeren.",
    "Signed with the Apple ID and installed as it is, without a pairing file.":
        "Ondertekend met het Apple ID en ongewijzigd geïnstalleerd, zonder koppelbestand.",
    "Open %@.": "Open %@.",
    "Sign the app": "Onderteken de app",
    "Finish setup": "Rond de installatie af",

    // MARK: - Pairing tab

    "Pairing file ready": "Koppelbestand klaar",
    "No pairing file": "Geen koppelbestand",
    "Pairing file": "Koppelbestand",
    "Pairing…": "Koppelen…",
    "Regenerate": "Maak opnieuw",
    "Generate pairing file": "Maak koppelbestand",
    "Export pairing file": "Exporteer koppelbestand",
    "Pair in Settings": "Koppel in Instellingen",
    "Install into an app": "Zet in een app",
    "Scanning": "Zoeken",
    "Rescan apps": "Zoek opnieuw naar apps",
    "Scan installed apps": "Zoek geïnstalleerde apps",
    "%d supported app installed": "%d ondersteunde app geïnstalleerd",
    "%d supported apps installed": "%d ondersteunde apps geïnstalleerd",
    "No supported apps found": "Geen ondersteunde apps gevonden",
    "Install an app like SideStore, StikDebug, or Feather first, then rescan.":
        "Installeer eerst een app als SideStore, StikDebug of Feather en zoek dan opnieuw.",
    "Install pairing": "Zet koppelbestand erin",
    "Pairing file ready. You can export it or install it into an app below.":
        "Het koppelbestand is klaar. Je kunt het exporteren of hieronder in een app zetten.",
    "Pairing file installed into %@.": "Koppelbestand in %@ gezet.",
    "Install pairing into all apps": "Zet koppelbestand in alle apps",
    "Installing into all apps": "In alle apps zetten",
    "Pairing file installed into all %d apps.": "Koppelbestand in alle %d apps gezet.",
    "Couldn't write into %@.": "Kan niet schrijven in %@.",
    "Couldn't write into %@. The pairing file went into %@.":
        "Kan niet schrijven in %@. Het koppelbestand staat wel in %@.",
    "The %@ record isn't a plist dictionary.": "Het record %@ is geen plist-woordenboek.",

    // Importing a pairing file (required below iOS 27, under Advanced from 27)

    "Import pairing file": "Importeer koppelbestand",
    "How do I make one?": "Hoe maak ik er een?",
    "(Optional)": "(Optioneel)",
    "imported pairing file": "geïmporteerd koppelbestand",
    "No pairing file yet — tap “Import pairing file” first.":
        "Nog geen koppelbestand. Tik eerst op “Importeer koppelbestand”.",
    "Pairing file missing — import it first.": "Koppelbestand ontbreekt. Importeer het eerst.",
    "%@ isn't a pairing file. Pick the file your computer made — a .mobiledevicepairing or .plist holding this iPhone's pair record.":
        "%@ is geen koppelbestand. Kies het bestand dat je computer heeft gemaakt: een .mobiledevicepairing of .plist met het koppelrecord van deze iPhone.",
    "iOS %@ can't create its own pairing file — that needs iOS %@. Import one made on a computer under “Pairing file”, then try again.":
        "iOS %@ kan geen eigen koppelbestand maken; daarvoor is iOS %@ nodig. Importeer onder “Koppelbestand” een bestand dat op een computer is gemaakt en probeer het opnieuw.",

    // MARK: - Pairing service status

    "not paired": "niet gekoppeld",
    "connected": "verbonden",
    "requesting Local Network…": "lokaal netwerk aanvragen…",
    "Local Network denied": "Lokaal netwerk geweigerd",
    "waiting for device…": "wachten op apparaat…",
    "advertising — open Settings › Privacy & Security › Developer Mode":
        "zichtbaar — open Instellingen › Privacy en beveiliging › Ontwikkelaarsmodus",
    "enter PIN %@ in Settings": "voer pincode %@ in in Instellingen",
    "paired: %@ (%dB)": "gekoppeld: %@ (%dB)",
    "failed: empty pairing file": "mislukt: leeg koppelbestand",
    "failed: %@": "mislukt: %@",
    "Pairing is already in progress.": "Het koppelen is al bezig.",
    "Local Network permission is off. Enable it in Settings › SideInstaller › Local Network, then try again.":
        "De toestemming voor het lokale netwerk staat uit. Zet die aan in Instellingen › SideInstaller › Lokaal netwerk en probeer het opnieuw.",
    "Pairing produced an empty file. Make sure you approved the pairing request, then try again.":
        "Het koppelen leverde een leeg bestand op. Controleer of je het koppelverzoek hebt goedgekeurd en probeer het opnieuw.",

    // MARK: - Certificates tab

    "Revoke this certificate?": "Dit certificaat intrekken?",
    "Revoke": "Trek in",
    "Revoking": "Intrekken",
    "“%@” will be revoked. Apps already signed with it will stop launching on every device. This can't be undone.":
        "“%@” wordt ingetrokken. Apps die er al mee zijn ondertekend, openen op geen enkel apparaat meer. Dit kan niet ongedaan worden gemaakt.",
    "Refreshing": "Vernieuwen",
    "Signing in": "Inloggen",
    "Refresh": "Vernieuw",
    "Load certificates": "Laad certificaten",
    "%d certificate(s)": "Certificaten: %d",
    "No certificates": "Geen certificaten",
    "This Apple ID has no development certificates to revoke.":
        "Dit Apple ID heeft geen ontwikkelcertificaten om in te trekken.",
    "Expired": "Verlopen",
    "Expires %@": "Verloopt %@",
    "Unnamed certificate": "Certificaat zonder naam",
    "This certificate has no serial number, so it can't be revoked.":
        "Dit certificaat heeft geen serienummer en kan daarom niet worden ingetrokken.",

    // Export: the certificate SideInstaller signs with, as a .p12
    "This certificate has no serial number, so it can't be exported.":
        "Dit certificaat heeft geen serienummer en kan daarom niet worden geëxporteerd.",
    "Only the certificate SideInstaller signs with can be exported: the private key of any other stays on the device that asked Apple for it.":
        "Alleen het certificaat waarmee SideInstaller ondertekent kan worden geëxporteerd: de privésleutel van elk ander certificaat blijft op het apparaat dat het bij Apple heeft aangevraagd.",
    "Couldn't export the certificate: %@": "Kan het certificaat niet exporteren: %@",
    "Export certificate": "Exporteer certificaat",
    "Password (optional)": "Wachtwoord (optioneel)",
    "Export": "Exporteer",
    "Exporting": "Exporteren",
    "Saves this certificate and its private key as a .p12 file, for another signing app or a computer to sign with. Choose a password, which you'll need to import the file, or leave it empty: signing apps import it without one, but a Mac won't. Keep the file to yourself.":
        "Bewaart dit certificaat en de privésleutel ervan als .p12-bestand, zodat een andere app of een computer ermee kan ondertekenen. Kies een wachtwoord, dat je nodig hebt om het bestand te importeren, of laat het leeg: apps importeren het ook zonder wachtwoord, maar een Mac niet. Geef het bestand aan niemand.",
    "SideInstaller can export only the certificate it signs with, and none of these is it: a certificate's private key stays on the device that asked Apple for it.":
        "SideInstaller kan alleen het certificaat exporteren waarmee het ondertekent, en dat staat hier niet bij: de privésleutel van een certificaat blijft op het apparaat dat het bij Apple heeft aangevraagd.",
    "SideInstaller signs with this one": "SideInstaller ondertekent met dit certificaat",
    "SideInstaller itself is signed with this one":
        "SideInstaller zelf is met dit certificaat ondertekend",

    // MARK: - SideStore's certificate (sidestore://certificate)

    "Use SideStore's certificate": "Gebruik het certificaat van SideStore",
    "Checking the certificate": "Certificaat controleren",
    "SideStore opens and sends back its certificate. SideInstaller then signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideStore opent en stuurt zijn certificaat terug. SideInstaller ondertekent er dan ook mee, zodat met een gratis Apple ID geen van beide apps dat van de ander hoeft in te trekken.",
    "Apple won't issue a second signing certificate for this Apple ID. If you're signed in to SideStore with it, SideInstaller can sign with SideStore's certificate too, and nothing is revoked. Otherwise, revoke the one it has: the install then continues, but it can't be undone.":
        "Apple geeft voor dit Apple ID geen tweede ondertekeningscertificaat uit. Als je er bij SideStore mee bent ingelogd, kan SideInstaller ook met het certificaat van SideStore ondertekenen en wordt er niets ingetrokken. Trek anders het bestaande in: dan gaat de installatie door, maar het kan niet ongedaan worden gemaakt.",
    "If you're signed in to SideStore with this Apple ID, tap “Use SideStore's certificate” above: SideInstaller signs with that one too, and nothing is revoked.":
        "Ben je met dit Apple ID ingelogd bij SideStore, tik dan hierboven op “Gebruik het certificaat van SideStore”: SideInstaller ondertekent dan ook met dat certificaat en er wordt niets ingetrokken.",
    "SideInstaller signs with “%@” from now on. Nothing was revoked, so the apps already signed with it keep working.":
        "SideInstaller ondertekent vanaf nu met “%@”. Er is niets ingetrokken, dus apps die er al mee zijn ondertekend blijven werken.",
    "SideInstaller already signs with “%@”.": "SideInstaller ondertekent al met “%@”.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (SideStore may be signed in with a different one). Nothing was changed.":
        "Dat certificaat hoort niet bij dit Apple ID: het is ingetrokken of het is van een ander Apple ID (misschien is SideStore met een ander ingelogd). Er is niets gewijzigd.",
    "The certificate siboot left isn't one of this Apple ID's: it has been revoked, or siboot signed in with another Apple ID. Nothing was changed.":
        "Het certificaat dat siboot heeft achtergelaten, hoort niet bij dit Apple ID: het is ingetrokken of siboot was met een ander Apple ID ingelogd. Er is niets gewijzigd.",
    "The certificate siboot left couldn't be opened with the password it left. Nothing was changed. Install SideInstaller again with siboot to sign with the same certificate.":
        "Het certificaat dat siboot heeft achtergelaten, kan niet worden geopend met het bijbehorende wachtwoord. Er is niets gewijzigd. Installeer SideInstaller opnieuw met siboot om met hetzelfde certificaat te ondertekenen.",
    "Couldn't use that certificate: %@": "Kan dat certificaat niet gebruiken: %@",
    "SideStore isn't installed on this iPhone, so there's no certificate to get from it.":
        "SideStore staat niet op deze iPhone, dus er is geen certificaat om op te halen.",
    "SideStore didn't send its certificate. If you haven't signed in to SideStore yet, it has none: sign in there with this Apple ID, then try again.":
        "SideStore heeft zijn certificaat niet gestuurd. Als je nog niet bij SideStore bent ingelogd, heeft het er geen: log daar in met dit Apple ID en probeer het opnieuw.",
    "Inside LiveContainer, SideStore can't send its certificate back to SideInstaller, and LiveContainer doesn't hold one yet. In LiveContainer's Settings, tap “Import Certificate From SideStore” (sign in to SideStore first if it has no certificate), then try again here.":
        "Binnen LiveContainer kan SideStore zijn certificaat niet naar SideInstaller sturen, en LiveContainer heeft er nog geen. Tik in de instellingen van LiveContainer op “Import Certificate From SideStore” (log eerst in bij SideStore als het geen certificaat heeft) en probeer het hier opnieuw.",
    "The certificate LiveContainer holds for SideStore isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed. If SideStore has made a new one since, tap “Refresh Certificate from SideStore” in LiveContainer's Settings, then try again here.":
        "Het certificaat dat LiveContainer voor SideStore heeft, hoort niet bij dit Apple ID: het is ingetrokken of het is van een ander Apple ID. Er is niets gewijzigd. Heeft SideStore intussen een nieuw certificaat gemaakt, tik dan in de instellingen van LiveContainer op “Refresh Certificate from SideStore” en probeer het hier opnieuw.",
    "SideInstaller takes SideStore's certificate from LiveContainer and signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideInstaller haalt het certificaat van SideStore uit LiveContainer en ondertekent er ook mee, zodat met een gratis Apple ID geen van beide apps dat van de ander hoeft in te trekken.",
    "Sign with this certificate?": "Met dit certificaat ondertekenen?",
    "A link sent SideInstaller a signing certificate. Only use it if you asked for one: SideInstaller will sign apps with it from now on, in place of its own. It's used only if it's one of your Apple ID's certificates.":
        "Via een link heeft SideInstaller een ondertekeningscertificaat gekregen. Gebruik het alleen als je erom hebt gevraagd: SideInstaller ondertekent er dan voortaan apps mee, in plaats van met zijn eigen. Het wordt alleen gebruikt als het bij je Apple ID hoort.",
    "Use it": "Gebruik het",
    "That link was meant to carry a signing certificate, but what it holds can't be read.":
        "Die link had een ondertekeningscertificaat moeten bevatten, maar de inhoud kan niet worden gelezen.",

    // MARK: - Location tab

    "Location spoofing": "Locatie nabootsen",
    "Not simulating": "Geen nagebootste locatie",
    "Simulated": "Nagebootst",
    "Pick a place": "Kies een plek",
    "Search for a place": "Zoek een plek",
    "Nothing found for “%@”.": "Niets gevonden voor “%@”.",
    "Set location": "Stel locatie in",
    "Downloading the developer disk image… %d%%": "Schijfkopie voor ontwikkelaars downloaden… %d%%",
    "Setting": "Instellen",
    "Reset to real location": "Herstel echte locatie",
    "Some apps can tell": "Sommige apps merken het",
    "iOS marks a location set this way as simulated, and any app that asks can see that. Attendance apps, banks and some games may refuse it. SideInstaller can't hide the mark: to use one of them, reset to the real location first, then open it again.":
        "iOS markeert een zo ingestelde locatie als nagebootst, en elke app die ernaar vraagt kan dat zien. Aanwezigheidsapps, banken en sommige games kunnen zo'n locatie weigeren. SideInstaller kan de markering niet verbergen: ga eerst terug naar de echte locatie als je zo'n app wilt gebruiken, en open hem dan opnieuw.",
    "Location set to %@.": "Locatie ingesteld op %@.",
    "Location reset. The device is using its own again.":
        "Locatie hersteld. Het apparaat gebruikt weer zijn eigen locatie.",
    "That isn't a valid coordinate.": "Dat is geen geldige coördinaat.",
    "Location session closed — set it up again.": "Locatiesessie gesloten. Stel die opnieuw in.",
    "Downloading %@ failed (HTTP %d).": "Downloaden van %@ mislukt (HTTP %d).",
    "Couldn't build the download URL for %@.": "Kan de download-URL voor %@ niet maken.",

    // Location › saved places and GPX routes.
    "Saved places": "Bewaarde plekken",
    "Save this place": "Bewaar deze plek",
    "Rename this place": "Wijzig de naam van deze plek",
    "Rename": "Wijzig naam",
    "Name": "Naam",
    "Show on map": "Toon op kaart",
    "Tap Save under the map to keep the spot under the pin. Tapping a saved place sets it straight away.":
        "Tik onder de kaart op Bewaar om de plek onder de speld te bewaren. Als je op een bewaarde plek tikt, wordt die meteen ingesteld.",
    "Play a GPX route": "Speel een GPX-route af",
    "Import a GPX, KML or GeoJSON file, or a list of coordinates, and the device moves along it at the speed you pick, then stays at its last point.":
        "Importeer een GPX-, KML- of GeoJSON-bestand of een lijst met coördinaten. Het apparaat volgt die route met de snelheid die je kiest en blijft dan bij het laatste punt.",
    "Import GPX file": "Importeer GPX-bestand",
    "Couldn't read %@ as a GPX file.": "Kan %@ niet lezen als GPX-bestand.",
    "Couldn't read %@ as a route. Import a GPX, KML or GeoJSON file, or one with a latitude and longitude on each line.":
        "Kan %@ niet lezen als route. Importeer een GPX-, KML- of GeoJSON-bestand, of een bestand met op elke regel een breedte- en lengtegraad.",
    "%@ has no track, route or waypoints in it.": "%@ bevat geen track, route of routepunten.",
    "As recorded": "Zoals opgenomen",
    "Walk": "Lopen",
    "Cycle": "Fietsen",
    "Drive": "Rijden",
    "Speed": "Snelheid",
    "Play route": "Speel route af",
    "Playing route · %d%%": "Route wordt afgespeeld · %d%%",
    "Route paused · %d%%": "Route gepauzeerd · %d%%",
    "Pause": "Pauzeer",
    "Resume": "Hervat",
    "At the end": "Aan het eind",
    "Stay there": "Blijf daar",
    "Start again": "Begin opnieuw",
    "Go back to the real location": "Ga terug naar de echte locatie",
    "Stop here": "Stop hier",
    "%@ of %@": "%@ van %@",
    "Route finished. The device stays at its last point.":
        "Route voltooid. Het apparaat blijft bij het laatste punt.",
    "Route stopped. The device stays where it got to.":
        "Route gestopt. Het apparaat blijft waar het gebleven was.",
    "Route playback stopped: %@": "Afspelen van de route gestopt: %@",
    // Location › planned routes (OpenStreetMap).
    "Add stop": "Voeg stop toe",
    "Add as stop": "Voeg toe als stop",
    "Plan a route": "Plan een route",
    "Travel by": "Vervoer",
    "Goes along each street at its speed limit, from OpenStreetMap. A street without one mapped gets the usual limit for its kind of road.":
        "Rijdt elke straat met de maximumsnelheid volgens OpenStreetMap. Is er voor een straat geen bekend, dan geldt de gebruikelijke snelheid voor dat soort weg.",
    "Rides streets and paths a bike can take, at a cycling pace.":
        "Fietst over straten en paden waar een fiets mag komen, in fietstempo.",
    "Walks streets and paths at a walking pace.": "Loopt over straten en paden, in wandeltempo.",
    "Start where the device is": "Begin waar het apparaat is",
    "Move the map so the pin is on a place, then tap Add stop. Add as many as you like: the route goes to each in order.":
        "Verplaats de kaart tot de speld op een plek staat en tik dan op Voeg stop toe. Voeg er zoveel toe als je wilt: de route gaat ze op volgorde langs.",
    "The device's location": "De locatie van het apparaat",
    "Stop %d": "Stop %d",
    "Clear stops": "Wis stops",
    "Move up": "Zet omhoog",
    "Move down": "Zet omlaag",
    "Find route": "Zoek route",
    "Finding route": "Route zoeken",
    "Add one more stop to plan a route.": "Voeg nog een stop toe om een route te plannen.",
    "Routes from OpenStreetMap, © OpenStreetMap contributors":
        "Routes van OpenStreetMap, © OpenStreetMap-bijdragers",
    "Speed limits are mapped for all of it.": "De maximumsnelheden zijn voor de hele route bekend.",
    "Speed limits are mapped for %d%% of it; the rest is estimated.":
        "De maximumsnelheden zijn voor %d%% van de route bekend; de rest is geschat.",
    "Average %@": "Gemiddeld %@",
    "Speed limit %@": "Maximumsnelheid %@",
    "No speed limit · going %@": "Geen maximumsnelheid · nu %@",
    "No limit mapped · going %@": "Maximumsnelheid onbekend · nu %@",
    "Going %@": "Nu %@",
    "No street name": "Geen straatnaam",
    "Estimated speed limit %@": "Geschatte maximumsnelheid %@",
    "No speed limit": "Geen maximumsnelheid",
    "No route found between these stops. Move them onto roads or paths, or travel another way.":
        "Geen route gevonden tussen deze stops. Verplaats ze naar een weg of pad, of kies een ander vervoermiddel.",
    "A stop is too far from any road or path. Move it closer and try again.":
        "Een stop ligt te ver van een weg of pad. Zet hem dichterbij en probeer het opnieuw.",
    "Too many stops for the route server. Take some out and try again.":
        "Te veel stops voor de routeserver. Haal er een paar weg en probeer het opnieuw.",
    "That route is too long for the route server. Make it shorter, or split it up.":
        "Die route is te lang voor de routeserver. Maak hem korter of splits hem op.",
    "The route server is busy. Try again in a minute.":
        "De routeserver is bezet. Probeer het over een minuut opnieuw.",
    "The route server couldn't plan this route (%@).":
        "De routeserver kon deze route niet plannen (%@).",

    // MARK: - Entitlements tab

    "Entitlements": "Rechten",
    "Load apps": "Laad apps",
    "%d App ID": "%d App ID",
    "%d App IDs": "%d App ID's",
    "No App IDs": "Geen App ID's",
    "This Apple ID hasn't registered any apps yet. Install something with SideInstaller first, then come back.":
        "Dit Apple ID heeft nog geen apps geregistreerd. Installeer eerst iets met SideInstaller en kom dan terug.",
    "Memory and performance": "Geheugen en prestaties",
    "Other free capabilities": "Andere gratis mogelijkheden",
    "Beta": "Bèta",
    "Recommended": "Aanbevolen",
    "Select all": "Selecteer alles",
    "None": "Geen",
    "Value|None": "Geen",
    "Enable %d selected": "Zet %d geselecteerde aan",
    "Asking Apple": "Aanvragen bij Apple",
    "%d of %d enabled": "%d van %d aan",
    "Install the app again for these to take effect.":
        "Installeer de app opnieuw om dit te laten werken.",

    // MARK: - Sideloaded apps tab

    "Sideloaded apps": "Gesideloade apps",
    "Reading the device": "Apparaat uitlezen",

    // Refresh all: signing the installed apps again.
    "iOS %@ isn't supported — SideInstaller needs iOS %@ or later.":
        "iOS %@ wordt niet ondersteund: SideInstaller heeft iOS %@ of nieuwer nodig.",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). Under Tools › Certificates, use SideStore's certificate or revoke that one, then refresh again.":
        "Apple geeft geen ondertekeningscertificaat uit voor dit Apple ID: volgens Apple bestaat er al een (fout 7460). Gebruik onder Tools › Certificaten het certificaat van SideStore of trek dat certificaat in, en vernieuw daarna opnieuw.",
    "An install is already running. Wait for it to finish, then refresh.":
        "Er loopt al een installatie. Wacht tot die klaar is en vernieuw daarna.",
    "Getting ready": "Voorbereiden",
    "Stopping after this app": "Stopt na deze app",
    "Refreshing %@": "%@ vernieuwen",
    "Signed by team %@, not the one you're signed in as — refreshing it here would install a second copy.":
        "Ondertekend door team %@, niet door het team waarmee je bent ingelogd. Als je hem hier vernieuwt, komt er een tweede kopie bij.",
    "Refreshed. Its seven days start again now.": "Vernieuwd. De zeven dagen gaan nu opnieuw in.",
    "Nothing was refreshed.": "Er is niets vernieuwd.",
    "Refreshed %d of %d apps.": "%d van %d apps vernieuwd.",
    "Refresh all apps?": "Alle apps vernieuwen?",
    "Refresh all": "Vernieuw alles",
    "My apps|Refresh": "Vernieuw",
    "%@ will be signed again with your Apple ID and installed over the copy on this device. It keeps its data, and its seven days start over.":
        "%@ wordt opnieuw ondertekend met je Apple ID en over de kopie op dit apparaat heen geïnstalleerd. De gegevens blijven bewaard en de zeven dagen gaan opnieuw in.",
    "%d apps will be signed again with your Apple ID and installed over the copies on this device. They keep their data, and their seven days start over.":
        "%d apps worden opnieuw ondertekend met je Apple ID en over de kopieën op dit apparaat heen geïnstalleerd. Hun gegevens blijven bewaard en hun zeven dagen gaan opnieuw in.",
    "%@ will get a new provisioning profile from Apple, so its seven days start over. If that isn't enough, it's signed and installed again. It keeps its data.":
        "%@ krijgt een nieuw provisioningprofiel van Apple, waardoor de zeven dagen opnieuw ingaan. Is dat niet genoeg, dan wordt de app opnieuw ondertekend en geïnstalleerd. De gegevens blijven bewaard.",
    "%d apps will get new provisioning profiles from Apple, so their seven days start over. Where that isn't enough, the app is signed and installed again. They keep their data.":
        "%d apps krijgen nieuwe provisioningprofielen van Apple, waardoor hun zeven dagen opnieuw ingaan. Waar dat niet genoeg is, wordt de app opnieuw ondertekend en geïnstalleerd. Hun gegevens blijven bewaard.",
    "%@ will be signed again with your certificate and installed over the copy on this device. It keeps its data.":
        "%@ wordt opnieuw ondertekend met je certificaat en over de kopie op dit apparaat heen geïnstalleerd. De gegevens blijven bewaard.",
    "%d apps will be signed again with your certificate and installed over the copies on this device. They keep their data.":
        "%d apps worden opnieuw ondertekend met je certificaat en over de kopieën op dit apparaat heen geïnstalleerd. Hun gegevens blijven bewaard.",
    "%d app can be refreshed from this page.": "%d app kan vanaf deze pagina worden vernieuwd.",
    "%d apps can be refreshed from this page.":
        "%d apps kunnen vanaf deze pagina worden vernieuwd.",
    "Reload": "Laad opnieuw",
    "Waiting": "Wachten",
    "In progress": "Bezig",
    "Failed": "Mislukt",
    "%d app here has no IPA in SideInstaller, so it can't be refreshed from this page. Refresh it in whatever installed it, or import its .ipa first.":
        "Van %d app hier heeft SideInstaller geen IPA, dus die kan niet vanaf deze pagina worden vernieuwd. Vernieuw de app in het programma waarmee je hem hebt geïnstalleerd, of importeer eerst de .ipa.",
    "%d apps here have no IPA in SideInstaller, so they can't be refreshed from this page. Refresh them in whatever installed them, or import their .ipa first.":
        "Van %d apps hier heeft SideInstaller geen IPA, dus die kunnen niet vanaf deze pagina worden vernieuwd. Vernieuw ze in het programma waarmee je ze hebt geïnstalleerd, of importeer eerst hun .ipa.",
    "%d app": "%d app",
    "%d apps": "%d apps",
    "%d app needs refreshing": "%d app moet worden vernieuwd",
    "%d apps need refreshing": "%d apps moeten worden vernieuwd",
    "No sideloaded apps": "Geen gesideloade apps",
    "Nothing on this device was installed with a provisioning profile. App Store apps don't expire, so they aren't listed here.":
        "Op dit apparaat is niets met een provisioningprofiel geïnstalleerd. Apps uit de App Store verlopen niet, dus die staan hier niet.",
    "No matching profile": "Geen passend profiel",
    "Expires today": "Verloopt vandaag",
    "Expires tomorrow": "Verloopt morgen",
    "Expires in %d days — %@": "Verloopt over %d dagen, op %@",
    "Expired %@": "Verlopen %@",
    "Unused profiles": "Ongebruikte profielen",
    "Issued to App IDs no installed app is running on, by whichever app or service signed them. iOS keeps each until it runs out.":
        "Uitgegeven voor App ID's die geen enkele geïnstalleerde app gebruikt, door de app of dienst die ze ondertekende. iOS bewaart elk profiel tot het verloopt.",
    "Older profiles": "Oudere profielen",
    "Bundle identifier": "Bundel-ID",
    "App ID": "App ID",
    "Version": "Versie",
    "Profile name": "Profielnaam",
    "Team": "Team",
    "Team ID": "Team-ID",
    "Issued": "Uitgegeven",
    "Profile UUID": "UUID van het profiel",
    "Capabilities": "Mogelijkheden",
    "Wildcard App ID — it covers any bundle id under it, and can't carry app-specific capabilities.":
        "App ID met jokerteken: geldt voor elke bundel-ID eronder en kan geen mogelijkheden voor één app bevatten.",
    "The device has no provisioning profile for this App ID. The app may already have stopped launching — install it again to fix that.":
        "Het apparaat heeft geen provisioningprofiel voor dit App ID. Misschien opent de app al niet meer. Installeer hem opnieuw om dat op te lossen.",

    // MARK: - Side by Side tool

    // The tool's name is left in English everywhere, as SideStore's is.
    "Side by Side": "Side by Side",
    "Pair with their iPhone": "Koppel met hun iPhone",
    "Install on their iPhone": "Installeer op hun iPhone",
    "The iPhone that paired was this one. Pair from their iPhone's Settings instead. To install on this iPhone, use the Install tab.":
        "Deze iPhone zelf heeft gekoppeld. Koppel vanuit Instellingen op hun iPhone. Gebruik het tabblad Installeer om op deze iPhone te installeren.",
    "Enter the Apple ID to sign with, and its password.":
        "Voer het Apple ID in waarmee wordt ondertekend, met het wachtwoord.",
    "Wi-Fi is off. Both iPhones have to be on the same Wi-Fi network for this to work.":
        "Wifi staat uit. Hiervoor moeten beide iPhones op hetzelfde wifinetwerk zitten.",
    "The release download wasn't an IPA. GitHub may be returning an error page, so try again in a minute.":
        "De gedownloade release is geen IPA. Misschien geeft GitHub een foutpagina, dus probeer het over een minuut opnieuw.",
    "Couldn't download the latest SideInstaller release: %@":
        "Kan de nieuwste release van SideInstaller niet downloaden: %@",
    "No SideInstaller IPA downloaded.": "Geen IPA van SideInstaller gedownload.",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). One has to be revoked first. Use the Certificates tool if this is the Apple ID saved in Settings › Account, or developer.apple.com signed in as it otherwise.":
        "Apple geeft geen ondertekeningscertificaat uit voor dit Apple ID: volgens Apple bestaat er al een (fout 7460). Er moet er eerst een worden ingetrokken. Gebruik Certificaten onder Tools als dit het Apple ID uit Instellingen › Account is, en log er anders mee in op developer.apple.com.",
    "Apple wouldn't register their iPhone with this Apple ID's developer team, so it won't issue a provisioning profile. %@":
        "Apple wilde hun iPhone niet registreren bij het ontwikkelteam van dit Apple ID, dus er wordt geen provisioningprofiel uitgegeven. %@",
    "No pair record for their iPhone.": "Geen koppelrecord voor hun iPhone.",
    "The link to their iPhone dropped. Start again.":
        "De verbinding met hun iPhone is verbroken. Begin opnieuw.",
    "Set up someone else's iPhone": "Stel de iPhone van iemand anders in",
    "Same Wi-Fi network": "Hetzelfde wifinetwerk",
    "Apple ID to sign with": "Apple ID om mee te ondertekenen",
    "Waiting for them to pair in Settings…": "Wachten op het koppelen in Instellingen…",
    "Waiting for them to enter the code…": "Wachten tot de code is ingevoerd…",
    "Pair their iPhone in Settings": "Koppel hun iPhone in Instellingen",
    "Their iPhone won't ask by itself. Pairing starts from its Settings.":
        "Hun iPhone vraagt er niet zelf om. Het koppelen begint in Instellingen op hun iPhone.",
    "On their iPhone, open Settings › Privacy & Security › Developer Mode.":
        "Open op hun iPhone Instellingen › Privacy en beveiliging › Ontwikkelaarsmodus.",
    "Tap “Pair with %@”.": "Tik op “Koppel met %@”.",
    "Enter their iPhone’s passcode if it asks for it.":
        "Voer de toegangscode van hun iPhone in als daarom wordt gevraagd.",
    "Type the code that appears here into the prompt on their iPhone.":
        "Typ de code die hier verschijnt in het venster op hun iPhone.",
    "Type this into the prompt on their iPhone.": "Typ dit in het venster op hun iPhone.",
    "SideInstaller is already waiting for an iPhone to pair with it, from the Install tab, the Pairing page, or an earlier attempt here. Finish that pairing, or close and reopen SideInstaller, then try again.":
        "SideInstaller wacht al op een iPhone om mee te koppelen, vanuit het tabblad Installeer, de pagina Koppelen of een eerdere poging hier. Rond dat koppelen af, of sluit SideInstaller en open het weer, en probeer het opnieuw.",
    "Pairing with their iPhone didn't finish: %@":
        "Het koppelen met hun iPhone is niet voltooid: %@",
    "Their iPhone at %@ refused the connection. It only accepts one while Developer Mode is on, and iOS asks to confirm Developer Mode again after every restart: on their iPhone, turn it on under Settings › Privacy & Security › Developer Mode, then try again.":
        "Hun iPhone op %@ weigerde de verbinding. Hij accepteert die alleen als de ontwikkelaarsmodus aanstaat, en iOS vraagt na elke herstart om die opnieuw te bevestigen: zet de modus op hun iPhone aan via Instellingen › Privacy en beveiliging › Ontwikkelaarsmodus en probeer het opnieuw.",
    "Couldn't reach their iPhone at %@. Check that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "Kan hun iPhone niet bereiken op %@. Controleer of beide iPhones op hetzelfde wifinetwerk zitten en of Lokaal netwerk voor SideInstaller aanstaat in Instellingen op deze iPhone. In gastnetwerken en openbare netwerken kunnen apparaten elkaar vaak niet bereiken.",
    "The link to their iPhone didn't come up: %@":
        "De verbinding met hun iPhone kwam niet tot stand: %@",
    "%d%% downloaded": "%d%% gedownload",
    "%d%% uploaded": "%d%% geüpload",
    "Start the install": "Start de installatie",
    "Clear their details": "Wis hun gegevens",
    "This iPhone is still paired with theirs. Clearing forgets it.":
        "Deze iPhone is nog gekoppeld met die van hen. Met wissen wordt dat vergeten.",
    "On their iPhone: Settings › General › VPN & Device Management.":
        "Op hun iPhone: Instellingen › Algemeen › VPN en apparaatbeheer.",
    "Tap the Apple ID under “Developer App”, then tap Trust.":
        "Tik op het Apple ID onder “Ontwikkelaarsapp” en tik dan op Vertrouw.",

    // MARK: - Side by Side, step by step

    "Couldn't download %@: %@": "Kan %@ niet downloaden: %@",
    "Their iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. They need to delete one, then you can try again.":
        "Op hun iPhone staan al drie apps die met een gratis Apple ID zijn ondertekend. Meer staat iOS niet toe, verlopen apps meegeteld. Laat er een verwijderen en probeer het dan opnieuw.",
    "%@ is on their iPhone, but its pairing file couldn't be added (%@). Run Side by Side again, or import a pairing file in %@.":
        "%@ staat op hun iPhone, maar het koppelbestand kon niet worden toegevoegd (%@). Voer Side by Side nog eens uit of importeer een koppelbestand in %@.",
    "Get started": "Aan de slag",
    "What should go on their iPhone?": "Wat moet er op hun iPhone komen?",
    "Pick one. You can come back for another one later.":
        "Kies er een. Je kunt later terugkomen voor nog een app.",
    "Which Apple ID signs it?": "Met welk Apple ID wordt ondertekend?",
    "The app is signed with it, and needs it again every 7 days to keep opening. Use the iPhone owner's.":
        "De app wordt ermee ondertekend en heeft het elke 7 dagen opnieuw nodig om te blijven openen. Gebruik dat van de eigenaar van de iPhone.",
    "Their Apple ID": "Hun Apple ID",
    "Recommended: they keep their apps signed with it.":
        "Aanbevolen: zo kunnen ze hun apps zelf ondertekend houden.",
    "My Apple ID": "Mijn Apple ID",
    "Only if you'll keep their apps signed yourself: they won't have this Apple ID's password.":
        "Alleen als je hun apps zelf ondertekend houdt: zij hebben het wachtwoord van dit Apple ID niet.",
    "Used for this install only, and never saved.":
        "Alleen gebruikt voor deze installatie, en nooit bewaard.",
    "Apple may send a code to their devices, so keep their iPhone close.":
        "Apple kan een code naar hun apparaten sturen, dus houd hun iPhone in de buurt.",
    "Get their iPhone ready": "Maak hun iPhone klaar",
    "Do this on their iPhone, then start.": "Doe dit op hun iPhone en begin dan.",
    "Connect their iPhone to the same Wi-Fi network as this one.":
        "Verbind hun iPhone met hetzelfde wifinetwerk als deze.",
    "Turn on Developer Mode under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "Zet de ontwikkelaarsmodus aan via Instellingen › Privacy en beveiliging › Ontwikkelaarsmodus en bevestig dat na de herstart.",
    "Unlock their iPhone and keep it next to this one.":
        "Ontgrendel hun iPhone en leg hem naast deze.",
    "Installing %@ on their iPhone": "%@ installeren op hun iPhone",
    "Waiting for their iPhone…": "Wachten op hun iPhone…",
    "Looking for their iPhone…": "Hun iPhone zoeken…",
    "Handing over the pairing file…": "Koppelbestand doorgeven…",
    "Change details": "Wijzig gegevens",
    "%@ is on their iPhone": "%@ staat op hun iPhone",
    "Finish on their iPhone": "Rond het af op hun iPhone",
    "This iPhone no longer keeps a pairing with theirs.":
        "Deze iPhone bewaart geen koppeling meer met die van hen.",
    "Install another app": "Installeer nog een app",
    "Open SideStore and sign in with the same Apple ID. Its pairing file is already in place.":
        "Open SideStore en log in met hetzelfde Apple ID. Het koppelbestand staat er al.",
    "Open LiveContainer, go to its Settings tab, and tap “Import Certificate From SideStore”.":
        "Open LiveContainer, ga naar het tabblad Settings en tik op “Import Certificate From SideStore”.",

    // MARK: - Settings

    "Settings": "Instellingen",
    "Done": "Gereed",
    "Language": "Taal",
    "App language": "Taal van de app",
    "Main color": "Hoofdkleur",
    "Secondary color": "Tweede kleur",
    "Cards, popups and quiet buttons use a dark shade of it.":
        "Kaarten, vensters en rustige knoppen gebruiken er een donkere tint van.",
    "Custom": "Eigen kleur",
    "Hex code": "Hexcode",
    "Blue": "Blauw",
    "Purple": "Paars",
    "Pink": "Roze",
    "Red": "Rood",
    "Orange": "Oranje",
    "Yellow": "Geel",
    "Green": "Groen",
    "Teal": "Blauwgroen",
    "Sounds": "Geluiden",
    "Sound effects": "Geluidseffecten",
    "Auto": "Automatisch",
    // The Tunnel section: starting LocalDevVPN from here.
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic — the device just isn't listening on its pairing port. That port only opens while Developer Mode is on, and iOS asks for it again after every restart: turn it on under Settings › Privacy & Security › Developer Mode, then try again. If it's already on, pair this iPhone again under “Pairing file”.":
        "Iets op %@:%d weigerde de verbinding. De tunnel werkt dus, alleen luistert het apparaat niet op zijn koppelpoort. Die poort gaat pas open als de ontwikkelaarsmodus aanstaat, en iOS vraagt er na elke herstart opnieuw om. Zet die aan via Instellingen › Privacy en beveiliging › Ontwikkelaarsmodus en probeer het nog eens. Staat die al aan, koppel deze iPhone dan opnieuw onder “Koppelbestand”.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port: Developer Mode is off. Turn it on under Settings › Privacy & Security › Developer Mode (the iPhone restarts), then try again.":
        "Iets op %@:%d weigerde de verbinding. De tunnel werkt dus, maar deze iPhone luistert niet op zijn koppelpoort: de ontwikkelaarsmodus staat uit. Zet die aan via Instellingen › Privacy en beveiliging › Ontwikkelaarsmodus (de iPhone start opnieuw op) en probeer het nog eens.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port, although Developer Mode is on. Pair this iPhone again under “Pairing file”, then try again. If it still fails, restart the iPhone.":
        "Iets op %@:%d weigerde de verbinding. De tunnel werkt dus, maar deze iPhone luistert niet op zijn koppelpoort, hoewel de ontwikkelaarsmodus aanstaat. Koppel deze iPhone opnieuw onder “Koppelbestand” en probeer het nog eens. Lukt het dan nog niet, start de iPhone dan opnieuw op.",
    "Start LocalDevVPN when needed": "Start LocalDevVPN als het nodig is",
    "Start LocalDevVPN now": "Start LocalDevVPN nu",

    "Downloaded IPAs": "Gedownloade IPA's",
    "%@ used": "%@ gebruikt",
    "imported": "geïmporteerd",
    "No downloaded IPAs. Ones you install from the Install tab are cached here.":
        "Geen gedownloade IPA's. IPA's die je via het tabblad Installeer installeert, worden hier bewaard.",
    "Downloaded %@": "Gedownload %@",
    "Added %@": "Toegevoegd %@",
    "Delete this download?": "Deze download verwijderen?",
    "Delete": "Verwijder",
    "“%@” (%@) will be removed. You can download it again any time from the Install tab.":
        "“%@” (%@) wordt verwijderd. Je kunt het altijd opnieuw downloaden via het tabblad Installeer.",
    "“%@” (%@) will be removed. SideInstaller can still refresh an app installed from it with a new provisioning profile, but can't sign the app again without this file.":
        "“%@” (%@) wordt verwijderd. SideInstaller kan een app die ermee is geïnstalleerd nog wel vernieuwen met een nieuw provisioningprofiel, maar zonder dit bestand niet opnieuw ondertekenen.",
    "Couldn't delete %@: %@": "Kan %@ niet verwijderen: %@",
    "Server": "Server",
    "Custom…": "Eigen…",
    "Server URL": "URL van de server",
    "Anisette Server": "Anisette-server",
    "Starts with %@": "Begint met %@",
    "Auto starts with the server that signed in last, then tries the others, the ones most likely to work first.":
        "Automatisch begint met de server die het laatst werkte en probeert daarna de andere, met de kansrijkste voorop.",
    "Only this server is tried. If it fails, so does sign-in: choose Auto to have SideInstaller try the others.":
        "Alleen deze server wordt geprobeerd. Lukt dat niet, dan lukt het inloggen niet: kies Automatisch om SideInstaller de andere te laten proberen.",
    "Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let SideInstaller try the others when one fails.":
        "Alleen de server uit Instellingen › Anisette-server is geprobeerd. Kies daar Automatisch, dan probeert SideInstaller de andere als er een niet werkt.",
    "Apple refused the sign-in before checking your password (error -29004, “possible environment mismatch”). It isn't about your Apple ID or your password: Apple didn't accept the device details the anisette server sent. Try again later, pick another server in Settings › Anisette Server, or check for a SideInstaller update.":
        "Apple weigerde het inloggen voordat je wachtwoord was gecontroleerd (fout -29004, “possible environment mismatch”). Het ligt niet aan je Apple ID of je wachtwoord: Apple accepteerde de apparaatgegevens van de anisette-server niet. Probeer het later opnieuw, kies een andere server in Instellingen › Anisette-server, of kijk of er een update van SideInstaller is.",
    "Device IP": "IP-adres van apparaat",
    "Advanced": "Geavanceerd",
    "Refresh with profiles only": "Vernieuw alleen met profielen",
    "A refresh installs only a new provisioning profile, which saves space and time. When the new profile can't replace the old one, the app is signed and installed again as usual.":
        "Bij het vernieuwen wordt alleen een nieuw provisioningprofiel geïnstalleerd, wat ruimte en tijd bespaart. Als het nieuwe profiel het oude niet kan vervangen, wordt de app zoals gewoonlijk opnieuw ondertekend en geïnstalleerd.",
    "Refresh links run without asking": "Vernieuwingslinks werken zonder te vragen",
    "A sideinstaller://refresh link then starts Refresh all as soon as it's opened, so a Shortcuts automation can run it with nobody there. Links that install or import something still ask first.":
        "Een sideinstaller://refresh-link start dan Vernieuw alles zodra hij wordt geopend, zodat een automatisering in Opdrachten hem kan gebruiken zonder dat er iemand bij is. Links die iets installeren of importeren vragen het nog steeds eerst.",
    "A link asked SideInstaller to refresh every app it can, as Refresh all does. The apps keep their data. To let these links run without asking, for an automation, turn on Settings › Advanced › Refresh links run without asking.":
        "Een link vroeg SideInstaller om alle apps te vernieuwen die het kan vernieuwen, net als Vernieuw alles. De apps houden hun gegevens. Wil je dat deze links werken zonder te vragen, voor een automatisering, zet dan Instellingen › Geavanceerd › Vernieuwingslinks werken zonder te vragen aan.",
    "Clear": "Wis",
    "Activity Log (%d)": "Activiteitenlogboek (%d)",
    "Verbose logging": "Uitgebreid logboek",
    "Adds the messages exchanged with iOS to the log, for tracking down a connection problem. Leave it off otherwise, as they quickly fill the log.":
        "Zet de berichten die met iOS worden uitgewisseld in het logboek, om een verbindingsprobleem te vinden. Laat dit anders uit, want ze vullen het logboek snel.",

    // Settings › Developer Mode: AMFI requests over the device link.
    "Developer Mode": "Ontwikkelaarsmodus",
    "Show Developer Mode in Settings": "Toon ontwikkelaarsmodus in Instellingen",
    "Turn on Developer Mode": "Zet ontwikkelaarsmodus aan",
    "Asking this iPhone…": "Aanvragen bij deze iPhone…",
    "Turn on Developer Mode?": "De ontwikkelaarsmodus aanzetten?",
    "Turn On and Restart": "Zet aan en herstart",
    "This iPhone restarts right away. Once you unlock it, tap Turn On in the alert that appears. iOS allows this only while the iPhone has no passcode.":
        "Deze iPhone start meteen opnieuw op. Tik na het ontgrendelen op Schakel in in de melding die verschijnt. iOS laat dit alleen toe als de iPhone geen toegangscode heeft.",
    "Developer Mode is already on.": "De ontwikkelaarsmodus staat al aan.",
    "Developer Mode now shows under Settings › Privacy & Security, near the bottom. Turn it on there, and iOS restarts to finish.":
        "De ontwikkelaarsmodus staat nu in Instellingen › Privacy en beveiliging, bijna onderaan. Zet hem daar aan, dan start iOS opnieuw op om het af te ronden.",
    "Developer Mode is set to turn on, and this iPhone restarts now. Once you unlock it, tap Turn On.":
        "De ontwikkelaarsmodus wordt aangezet, en deze iPhone start nu opnieuw op. Tik na het ontgrendelen op Schakel in.",
    "An install is already running. Wait for it to finish, then try again.":
        "Er loopt al een installatie. Wacht tot die klaar is en probeer het opnieuw.",
    "iOS turns Developer Mode on from here only while this iPhone has no passcode. Tap “Show Developer Mode in Settings” and turn it on there instead.":
        "iOS zet de ontwikkelaarsmodus hiervandaan alleen aan als deze iPhone geen toegangscode heeft. Tik op “Toon ontwikkelaarsmodus in Instellingen” en zet hem daar aan.",
    "This iPhone didn't take the Developer Mode request: %@":
        "Deze iPhone nam het verzoek voor de ontwikkelaarsmodus niet aan: %@",

    // MARK: - Release channels & downloads

    "Stable": "Stabiel",
    "Nightly": "Nightly",

    // Version picker (Advanced)

    "%@ version": "Versie van %@",
    "Latest": "Nieuwste",
    "Latest (%@)": "Nieuwste (%@)",
    "Couldn't load the other versions: %@": "Kan de andere versies niet laden: %@",
    "Try again": "Probeer opnieuw",

    "couldn't find the IPA in the %@ %@ release": "kan de IPA niet vinden in de release %@ %@",
    "%@ has no %@ release right now": "%@ heeft nu geen release %@",
    "bad asset URL": "onjuiste URL van het bestand",
    "GitHub is rate-limiting this network — it isn't blocked, and the limit clears itself. Try again %@.":
        "GitHub beperkt het aantal verzoeken van dit netwerk. Het is niet geblokkeerd en de limiet gaat vanzelf voorbij. Probeer het %@ opnieuw.",
    "GitHub answered HTTP %d%@": "GitHub antwoordde met HTTP %d%@",
    "GitHub isn't serving %@ right now — the repository has been taken down, moved or made private, so there's nothing to download. Nothing is wrong with this iPhone or its network.":
        "GitHub biedt %@ nu niet aan: de repository is weggehaald, verplaatst of privé gemaakt, dus er valt niets te downloaden. Er is niets mis met deze iPhone of het netwerk.",
    "couldn't reach GitHub: %@": "kan GitHub niet bereiken: %@",
    "GitHub's answer wasn't release information (%@) — something on this network may have replaced it.":
        "het antwoord van GitHub bevatte geen releasegegevens (%@); misschien heeft iets op dit netwerk het vervangen.",
    "what downloaded as %@ isn't an IPA — something on this network returned a page instead, or the transfer stopped partway.":
        "wat als %@ is gedownload is geen IPA: iets op dit netwerk gaf in plaats daarvan een pagina, of het downloaden stopte halverwege.",
    "that link answered HTTP %d — it isn't a direct download, or it needs a sign-in.":
        "die link antwoordde met HTTP %d: het is geen directe download, of je moet er inloggen.",
    "GitHub has no build of %@'s %@ branch to download right now.":
        "GitHub heeft nu geen build van de branch %2$@ van %1$@ om te downloaden.",
    "couldn't download %@ through nightly.link, which passes on GitHub's builds: %@":
        "kan %@ niet downloaden via nightly.link, dat de builds van GitHub doorgeeft: %@",
    "the %@ build that arrived isn't the file GitHub recorded, so it isn't installed. Try again later.":
        "de ontvangen build van %@ is niet het bestand dat GitHub heeft vastgelegd, dus die wordt niet geïnstalleerd. Probeer het later opnieuw.",

    // MARK: - Engine failures

    "Two-factor verification was cancelled.": "De verificatie in twee stappen is geannuleerd.",
    "Incorrect Apple ID or password. Check your Apple Account email and password, then try again.":
        "Onjuist Apple ID of wachtwoord. Controleer het e-mailadres en wachtwoord van je Apple-account en probeer het opnieuw.",
    "Apple ID sign-in failed on %@. Error: %@":
        "Inloggen met het Apple ID is mislukt via %@. Fout: %@",
    "Apple ID sign-in failed on %@. Error via %@: %@":
        "Inloggen met het Apple ID is mislukt via %@. Fout via %@: %@",
    "Apple's sign-in server refused the request (HTTP 503). It isn't your password or the anisette server, so trying more servers won't help. Try again later, or update SideInstaller.":
        "De inlogserver van Apple weigerde het verzoek (HTTP 503). Het ligt niet aan je wachtwoord of de anisette-server, dus meer servers proberen helpt niet. Probeer het later opnieuw of werk SideInstaller bij.",
    "“%@” makes its anisette data with Apple's Android library, and Apple now refuses to finish signing in through those servers (error -80046), after your password and code. In Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "“%@” maakt zijn anisette-gegevens met de Android-bibliotheek van Apple, en via zulke servers laat Apple het inloggen niet meer afronden (fout -80046), ook niet na je wachtwoord en code. Kies in Instellingen › Anisette-server voor Automatisch of een Mac-server zoals “SideStore (New)”.",
    "Apple refused to finish signing in (error -80046), even through a Mac anisette server, the kind it still accepted. Try again later, or check for a SideInstaller update.":
        "Apple weigerde het inloggen af te ronden (fout -80046), zelfs via een Mac-server voor anisette, het soort dat Apple nog accepteerde. Probeer het later opnieuw of kijk of er een update van SideInstaller is.",
    "Apple refused to finish signing in through “%@” (error -80046). It now only accepts sign-ins through anisette servers on its macOS library: in Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "Apple weigerde het inloggen via “%@” af te ronden (fout -80046). Het accepteert nu alleen nog inloggen via anisette-servers met zijn macOS-bibliotheek: kies in Instellingen › Anisette-server voor Automatisch of een Mac-server zoals “SideStore (New)”.",
    "Apple won't send a code by text or call to this sign-in, so it was sent to your Apple devices.":
        "Apple stuurt voor deze login geen code per sms of telefoon, dus de code is naar je Apple-apparaten gestuurd.",
    "Apple didn't confirm sending a code to your Apple devices. If one arrived, enter it; if not, try another way.":
        "Apple heeft niet bevestigd dat er een code naar je Apple-apparaten is gestuurd. Is er een aangekomen, voer die dan in; probeer het anders op een andere manier.",
    "SideInstaller can't reach Apple's sign-in server (gsa.apple.com), though this iPhone has an internet connection. Something is blocking it: a firewall, a DNS filter or ad blocker, Screen Time content restrictions, or another VPN app. Turn it off or try another network, then try again.":
        "SideInstaller kan de inlogserver van Apple (gsa.apple.com) niet bereiken, terwijl deze iPhone wel internet heeft. Iets blokkeert die: een firewall, een DNS-filter of adblocker, inhoudsbeperkingen van Schermtijd, of een andere VPN-app. Zet dat uit of gebruik een ander netwerk, en probeer het opnieuw.",
    "SideInstaller can't reach Apple: Cellular Data is turned off for it. Turn SideInstaller on in Settings › Cellular, or join a Wi-Fi network with internet access, then try again.":
        "SideInstaller kan Apple niet bereiken: mobiele data staat uit voor SideInstaller. Zet SideInstaller aan in Instellingen › Mobiel netwerk, of maak verbinding met wifi met internet, en probeer het opnieuw.",
    "SideInstaller can't reach Apple: iOS isn't letting it use Wi-Fi. In Settings › Apps › SideInstaller › Wireless Data, choose WLAN & Cellular Data, then try again.":
        "SideInstaller kan Apple niet bereiken: iOS laat het geen wifi gebruiken. Kies in Instellingen › Apps › SideInstaller › Draadloze data voor WLAN en mobiele data, en probeer het opnieuw.",
    "SideInstaller can't reach Apple: a VPN set to carry all traffic is disconnected, so iOS is holding traffic back. Reconnect it, or turn off its kill switch or Connect On Demand, then try again.":
        "SideInstaller kan Apple niet bereiken: een VPN die al het verkeer moet dragen is niet verbonden, dus iOS houdt het verkeer tegen. Verbind die opnieuw, of zet de kill switch of Verbind op verzoek uit, en probeer het nog eens.",
    "SideInstaller can't reach Apple: this iPhone has no internet connection. Connect to Wi-Fi or turn on cellular data, then try again.":
        "SideInstaller kan Apple niet bereiken: deze iPhone heeft geen internet. Maak verbinding met wifi of zet mobiele data aan, en probeer het opnieuw.",
    "Apple is temporarily limiting sign-ins for this Apple ID or network (HTTP 429). Trying other servers won't help, and every attempt can extend the wait, so leave it a while before signing in again.":
        "Apple beperkt tijdelijk het inloggen voor dit Apple ID of netwerk (HTTP 429). Andere servers proberen helpt niet en elke poging kan het wachten verlengen, dus log een tijdje niet in.",
    "Apple turned this sign-in down before checking the password (error -20970). Check that the Apple ID's email address has no typo. If it's right, the cause is most likely on Apple's side: a new password or more attempts won't help, and too many attempts can lock the account. Try again later.":
        "Apple wees het inloggen af voordat het wachtwoord was gecontroleerd (fout -20970). Kijk of er geen typefout in het e-mailadres van het Apple ID zit. Klopt het, dan ligt de oorzaak waarschijnlijk bij Apple: een nieuw wachtwoord of meer pogingen helpen niet, en door te veel pogingen kan het account worden vergrendeld. Probeer het later opnieuw.",
    "If you're sure the password is right, Apple may be limiting sign-in attempts: wait a while before trying again.":
        "Weet je zeker dat het wachtwoord klopt, dan beperkt Apple misschien het aantal inlogpogingen: wacht even voordat je het opnieuw probeert.",
    "Apple has locked this Apple Account for security reasons (error -20209), so every sign-in fails until it's unlocked. Reset its password at iforgot.apple.com, then sign in again with the new password.":
        "Apple heeft dit Apple-account om veiligheidsredenen vergrendeld (fout -20209), dus inloggen lukt pas weer als het is ontgrendeld. Stel het wachtwoord opnieuw in op iforgot.apple.com en log daarna in met het nieuwe wachtwoord.",
    "the anisette server": "de anisette-server",
    "all %d anisette servers": "alle %d anisette-servers",
    "%d anisette servers (%d skipped)": "%d anisette-servers (%d overgeslagen)",
    "Not signed in.": "Niet ingelogd.",
    "No SideStore IPA downloaded.": "Geen IPA van SideStore gedownload.",
    "Signing failed: %@": "Ondertekenen mislukt: %@",
    "SideInstaller lost the connection to Apple while signing the app. Nothing is wrong with the app or your Apple ID: check the internet connection, then try again. On mobile data, Wi-Fi is more reliable.":
        "SideInstaller verloor tijdens het ondertekenen de verbinding met Apple. Er is niets mis met de app of je Apple ID: controleer de internetverbinding en probeer het opnieuw. Wifi is betrouwbaarder dan mobiele data.",
    "No signed bundle to install.": "Geen ondertekende bundel om te installeren.",
    "Device link dropped — reconnect.":
        "Verbinding met het apparaat verbroken. Maak opnieuw verbinding.",
    "Pairing didn't finish — no pairing file yet.":
        "Het koppelen is niet voltooid, dus er is nog geen koppelbestand.",
    "Pairing file missing — pairing must run first.":
        "Koppelbestand ontbreekt; het koppelen moet eerst.",
    "Pairing file missing — generate it first.": "Koppelbestand ontbreekt. Maak het eerst.",
    "No pairing file yet — tap “Generate pairing file” first.":
        "Nog geen koppelbestand. Tik eerst op “Maak koppelbestand”.",
    "%@ isn't installed yet — install must run first.":
        "%@ is nog niet geïnstalleerd; dat moet eerst.",
    "%@ isn't a valid IPA — the download it came from probably returned an error page, or the copy stopped partway. Replace it and tap Install again.":
        "%@ is geen geldige IPA. Waarschijnlijk leverde de download een foutpagina op of stopte het kopiëren halverwege. Vervang het bestand en tik opnieuw op Installeer.",
    "%@ isn't an IPA. Pick the .ipa file itself — if it looks right, the download may have saved an error page instead, or stopped partway.":
        "%@ is geen IPA. Kies het .ipa-bestand zelf. Lijkt het te kloppen, dan is bij het downloaden misschien een foutpagina bewaard of is het halverwege gestopt.",
    "No IPA imported yet. Tap “Import .ipa” and pick one.":
        "Nog geen IPA geïmporteerd. Tik op “Importeer .ipa” en kies er een.",
    "Couldn't import %@: %@": "Kan %@ niet importeren: %@",
    "That isn't a link SideInstaller can download. Paste the whole https:// address the .ipa downloads from.":
        "Die link kan SideInstaller niet downloaden. Plak het hele https://-adres waar de .ipa vandaan komt.",
    "That link didn't return an IPA. It has to download the file itself — a page that only links to the .ipa, or one that asks you to sign in first, arrives here as a web page.":
        "Die link leverde geen IPA op. De link moet het bestand zelf downloaden: een pagina die alleen naar de .ipa verwijst, of waar je eerst moet inloggen, komt hier binnen als webpagina.",
    "Couldn't download that link: %@": "Kan die link niet downloaden: %@",
    "there's nothing to download for a custom IPA — import one first":
        "voor een eigen IPA valt er niets te downloaden; importeer er eerst een",
    "your app": "je app",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists, or that a request for one is still pending (error 7460). SideInstaller couldn't reuse the certificate that's already there, so it stopped instead of replacing it. See the steps above.":
        "Apple geeft geen ondertekeningscertificaat uit voor dit Apple ID: volgens Apple bestaat er al een, of loopt er nog een aanvraag (fout 7460). SideInstaller kon het bestaande certificaat niet opnieuw gebruiken en is daarom gestopt in plaats van het te vervangen. Zie de stappen hierboven.",
    " (UDID %@)": " (UDID %@)",
    "Couldn't register this iPhone%@ with your Apple ID's developer team, so Apple won't issue a provisioning profile. %@ — see the steps above.":
        "Kan deze iPhone%@ niet registreren bij het ontwikkelteam van je Apple ID, dus Apple geeft geen provisioningprofiel uit. %@. Zie de stappen hierboven.",
    "Then come back here — this continues automatically.":
        "Kom dan hier terug; dit gaat vanzelf verder.",
    "Import an .ipa first": "Importeer eerst een .ipa",
    "Tap “Import .ipa” above and pick the file — it can live anywhere the Files app can reach, including iCloud Drive or a USB drive.":
        "Tik hierboven op “Importeer .ipa” en kies het bestand. Het kan overal staan waar de app Bestanden bij kan, ook in iCloud Drive of op een usb-stick.",
    "Or paste a direct download link under that button, and SideInstaller fetches the .ipa itself.":
        "Of plak een directe downloadlink onder die knop, dan haalt SideInstaller de .ipa zelf op.",
    "Or open the Files app, press and hold the .ipa, tap Share, and pick SideInstaller — that hands the file over without the picker.":
        "Of open de app Bestanden, houd de .ipa ingedrukt, tik op Deel en kies SideInstaller. Zo krijgt SideInstaller het bestand zonder de kiezer.",
    "Or copy it into Files › On My iPhone › SideInstaller, where SideInstaller also finds it.":
        "Of kopieer het naar Bestanden › Op mijn iPhone › SideInstaller; daar vindt SideInstaller het ook.",
    "This is the way in where GitHub is blocked: fetch the IPA on any device, bring it over, and install it here.":
        "Zo lukt het ook waar GitHub geblokkeerd is: haal de IPA op een ander apparaat op, zet hem over en installeer hem hier.",
    "Bring the .ipa yourself": "Breng de .ipa zelf mee",
    "%@ can't be downloaded while its GitHub repository is offline. The other apps still install as usual.":
        "%@ kan niet worden gedownload zolang de GitHub-repository offline is. De andere apps kun je gewoon installeren.",
    "To install it anyway, get its .ipa from somewhere you trust, name it %@, and copy it into Files › On My iPhone › SideInstaller.":
        "Wil je de app toch installeren, haal de .ipa dan ergens op waar je op vertrouwt, noem hem %@ en kopieer hem naar Bestanden › Op mijn iPhone › SideInstaller.",
    "Then tap Install again — SideInstaller uses your file instead of downloading one.":
        "Tik dan opnieuw op Installeer: SideInstaller gebruikt dan jouw bestand in plaats van er een te downloaden.",
    "Tap “Get the .ipa” below and save the file, or download it on another device and bring it over.":
        "Tik hieronder op “Haal de .ipa op” en bewaar het bestand, of download het op een ander apparaat en zet het over.",
    "Back in SideInstaller, pick Custom .ipa under Install, tap “Import .ipa” and choose the file. SideInstaller recognizes %@ and sets it up just like its own download.":
        "Terug in SideInstaller kies je Eigen .ipa onder Installeer, tik je op “Importeer .ipa” en kies je het bestand. SideInstaller herkent %@ en stelt het net zo in als bij zijn eigen download.",
    "Get the .ipa": "Haal de .ipa op",
    "That code didn't match": "Die code klopte niet",
    "Tap “Pair with SideInstaller” again for a new code.":
        "Tik opnieuw op “Koppel met SideInstaller” voor een nieuwe code.",
    "In Settings, tap “Pair with SideInstaller” again.":
        "Tik in Instellingen opnieuw op “Koppel met SideInstaller”.",
    "Type the new 6-digit code SideInstaller shows you. It isn’t your iPhone’s passcode, and the old code no longer works.":
        "Typ de nieuwe code van 6 cijfers die SideInstaller toont. Het is niet de toegangscode van je iPhone, en de oude code werkt niet meer.",
    "Pair this iPhone in Settings": "Koppel deze iPhone in Instellingen",
    "Open the Settings app, then go to Privacy & Security › Developer Mode.":
        "Open de app Instellingen en ga naar Privacy en beveiliging › Ontwikkelaarsmodus.",
    "Tap “Pair with SideInstaller”.": "Tik op “Koppel met SideInstaller”.",
    "Enter your iPhone’s passcode if it asks for it.":
        "Voer de toegangscode van je iPhone in als daarom wordt gevraagd.",
    "Come back to SideInstaller, read the code it shows you, then type that same code into the prompt in Settings.":
        "Kom terug naar SideInstaller, lees de code die SideInstaller toont en typ diezelfde code in het venster in Instellingen.",
    "Type the code that appears at the top of the screen into the prompt in Settings. If none appears, come back to SideInstaller to read it.":
        "Typ de code die boven in het scherm verschijnt in het venster in Instellingen. Verschijnt er geen, kom dan terug naar SideInstaller om hem te lezen.",
    "Allow notifications when SideInstaller asks: that's how the pairing code reaches you in Settings.":
        "Sta berichtgeving toe als SideInstaller erom vraagt: zo krijg je de koppelcode te zien terwijl je in Instellingen bent.",

    // The pairing Live Activity
    "Privacy & Security › Developer Mode › Pair with SideInstaller":
        "Privacy en beveiliging › Ontwikkelaarsmodus › Koppel met SideInstaller",
    "Paired": "Gekoppeld",
    "Tap to return to SideInstaller.": "Tik om terug te gaan naar SideInstaller.",

    // The install's progress outside the app
    "Installing %@": "%@ installeren",
    "Paused": "Gepauzeerd",
    "Open SideInstaller to finish the install.":
        "Open SideInstaller om de installatie af te ronden.",
    "Check the App IDs it needs, then tap Install.":
        "Bekijk hoeveel App ID's de app nodig heeft en tik dan op Installeer.",
    "Tap Trust": "Tik op Vertrouw",
    "Unlock this iPhone and tap Trust when it asks.":
        "Ontgrendel deze iPhone en tik op Vertrouw als daarom wordt gevraagd.",

    "A signing certificate already exists": "Er bestaat al een ondertekeningscertificaat",
    "Apple returned error 7460: this Apple ID already has an iOS development certificate, or a request for one is still pending.":
        "Apple gaf fout 7460: dit Apple ID heeft al een certificaat voor iOS-ontwikkeling, of er loopt nog een aanvraag.",
    "SideInstaller couldn't reuse it. That happens when the certificate was issued somewhere else — AltStore, SideStore, Sideloadly or Xcode on another device — so the private key it needs isn't on this iPhone.":
        "SideInstaller kon het niet opnieuw gebruiken. Dat gebeurt als het certificaat ergens anders is aangevraagd, met AltStore, SideStore, Sideloadly of Xcode op een ander apparaat, waardoor de bijbehorende privésleutel niet op deze iPhone staat.",
    "Use “Revoke and retry” above, or open Certificates in the Tools tab, tap “Load certificates”, and revoke it there.":
        "Gebruik hierboven “Trek in en probeer opnieuw”, of open Certificaten in het tabblad Tools, tik op “Laad certificaten” en trek het daar in.",
    "Revoking is permanent: every app already signed with that certificate stops launching, on every device.":
        "Intrekken is definitief: elke app die al met dat certificaat is ondertekend, opent niet meer, op geen enkel apparaat.",
    "Alternatively, sign in with a different (or spare) Apple ID above, then tap Install again.":
        "Je kunt hierboven ook met een ander (of extra) Apple ID inloggen en dan opnieuw op Installeer tikken.",

    // MARK: - Guide cards

    // Guide: reset a locked Apple Account

    "Reset your Apple Account password": "Stel het wachtwoord van je Apple-account opnieuw in",
    "Apple has locked this Apple Account for security reasons, often after too many sign-in attempts. Every sign-in fails until it's unlocked, so tapping Install again won't help yet.":
        "Apple heeft dit Apple-account om veiligheidsredenen vergrendeld, vaak na te veel inlogpogingen. Inloggen lukt pas weer als het is ontgrendeld, dus opnieuw op Installeer tikken helpt nog niet.",
    "Open iForgot, enter this Apple Account's email, and follow Apple's steps to unlock it and reset its password.":
        "Open iForgot, voer het e-mailadres van dit Apple-account in en volg de stappen van Apple om het te ontgrendelen en het wachtwoord opnieuw in te stellen.",
    "Back in SideInstaller, open Settings › Account, swipe left on this Apple ID, tap Edit, and enter the new password.":
        "Terug in SideInstaller open je Instellingen › Account, veeg je dit Apple ID naar links, tik je op Wijzig en voer je het nieuwe wachtwoord in.",
    "Then tap Install again.": "Tik dan opnieuw op Installeer.",
    "Open iForgot": "Open iForgot",
    "Apple won't let this Apple Account use developer services because of its owner's age (error 1102). Sign in with an adult's Apple Account instead.":
        "Apple laat dit Apple-account geen ontwikkelaarsdiensten gebruiken vanwege de leeftijd van de eigenaar (fout 1102). Log in met het Apple-account van een volwassene.",
    "This Apple ID has no App IDs left (error 9120). A free Apple ID can register 10 a week, and each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "Dit Apple ID heeft geen App ID's meer over (fout 9120). Een gratis Apple ID kan er 10 per week registreren en elk telt 7 dagen mee, dus wacht tot er een paar verlopen of log in met een ander Apple ID.",
    "This iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. Delete one of them, then try again.":
        "Op deze iPhone staan al drie apps die met een gratis Apple ID zijn ondertekend. Meer staat iOS niet toe, verlopen apps meegeteld. Verwijder er een en probeer het opnieuw.",
    "This Apple Account can't sign apps": "Dit Apple-account kan geen apps ondertekenen",
    "Apple only lets adults use the developer services SideInstaller signs apps with, and it reports that this Apple Account belongs to someone younger (error 1102).":
        "Apple laat alleen volwassenen de ontwikkelaarsdiensten gebruiken waarmee SideInstaller apps ondertekent, en volgens Apple is dit Apple-account van iemand die jonger is (fout 1102).",
    "Sign in with an adult's Apple Account instead: open Settings › Account and add it there.":
        "Log in met het Apple-account van een volwassene: open Instellingen › Account en voeg het daar toe.",
    "Apple won't let this Apple Account use developer services until its email address is verified (error 2160). Verify it at account.apple.com, then try again.":
        "Apple laat dit Apple-account geen ontwikkelaarsdiensten gebruiken tot het e-mailadres is geverifieerd (fout 2160). Doe dat op account.apple.com en probeer het opnieuw.",
    "Verify your Apple Account's email": "Verifieer het e-mailadres van je Apple-account",
    "Apple won't let this Apple Account sign apps until its email address is verified (error 2160). Signing in again or through another anisette server won't change that.":
        "Apple laat dit Apple-account geen apps ondertekenen tot het e-mailadres is geverifieerd (fout 2160). Opnieuw inloggen of een andere anisette-server gebruiken verandert daar niets aan.",
    "Sign in at account.apple.com with this Apple Account and verify its email address when Apple asks. Apple sends the code or link to that address, so check its spam folder too.":
        "Log op account.apple.com in met dit Apple-account en verifieer het e-mailadres als Apple daarom vraagt. Apple stuurt de code of link naar dat adres, dus kijk ook in de map met spam.",
    "Open Apple Account": "Open je Apple-account",
    "No App IDs left this week": "Geen App ID's meer over deze week",
    "Every app SideInstaller signs needs an App ID, which its extensions share. A free Apple ID can register 10 a week, and each one counts for 7 days.":
        "Elke app die SideInstaller ondertekent heeft een App ID nodig, dat de extensies delen. Een gratis Apple ID kan er 10 per week registreren, en elk telt 7 dagen mee.",
    "They can't be deleted sooner. Wait until some expire, then tap Install again.":
        "Eerder verwijderen kan niet. Wacht tot er een paar verlopen en tik dan opnieuw op Installeer.",
    "Or sign in with a different (or spare) Apple ID in Settings › Account, then tap Install again.":
        "Of log in met een ander (of extra) Apple ID in Instellingen › Account en tik dan opnieuw op Installeer.",
    "Three sideloaded apps already": "Al drie gesideloade apps",
    "iOS allows three apps signed with a free Apple ID on an iPhone at a time, and it refused a fourth.":
        "iOS staat drie apps tegelijk toe die met een gratis Apple ID zijn ondertekend, en weigerde een vierde.",
    "Expired apps count too. Delete one you no longer need from the Home Screen.":
        "Verlopen apps tellen ook mee. Verwijder er een die je niet meer nodig hebt van het beginscherm.",
    "Not on the Home Screen? Tools › Sideloaded apps lists them all. Delete it from the App Library, or in Settings › General › iPhone Storage.":
        "Staat hij niet op het beginscherm? Tools › Gesideloade apps toont ze allemaal. Verwijder hem uit de appbibliotheek of via Instellingen › Algemeen › iPhone-opslag.",

    // Guide: import a pairing file

    "Import a pairing file": "Importeer een koppelbestand",
    "iOS %@ is the first version an iPhone can pair with itself on. On this one the pairing file has to be made on a computer.":
        "iOS %@ is de eerste versie waarmee een iPhone met zichzelf kan koppelen. Voor deze iPhone moet het koppelbestand op een computer worden gemaakt.",
    "On a Mac, Windows PC or Linux box, plug this iPhone in, trust the computer, and run jitterbugpair (or “pymobiledevice3 lockdown pair”).":
        "Sluit deze iPhone aan op een Mac, Windows-pc of Linux-computer, vertrouw de computer en start jitterbugpair (of “pymobiledevice3 lockdown pair”).",
    "Send the file it writes — a .mobiledevicepairing or .plist — to this iPhone, by AirDrop, iCloud Drive or a cable.":
        "Stuur het bestand dat het maakt, een .mobiledevicepairing of .plist, naar deze iPhone via AirDrop, iCloud Drive of een kabel.",
    "Come back here, tap “Import pairing file”, and pick it. Everything after that works as it does on iOS %@.":
        "Kom hier terug, tik op “Importeer koppelbestand” en kies het. Daarna werkt alles net als op iOS %@.",
    "Get jitterbugpair": "Download jitterbugpair",
    "Get idevice_pair": "Download idevice_pair",
    "Make a remote pairing file": "Maak een bestand voor koppeling op afstand",
    "Come back here, tap “Replace” on the Pairing file card, and pick it.":
        "Kom hier terug, tik op “Vervang” op de kaart Koppelbestand en kies het.",
    "On a Mac, Windows PC or Linux box, open idevice_pair, plug this iPhone in, and tap Trust if it asks. Pick it, choose “Remote pairing”, click “Create”, and keep this iPhone unlocked until it's done.":
        "Open idevice_pair op een Mac, Windows-pc of Linux-computer, sluit deze iPhone aan en tik op Vertrouw als dat wordt gevraagd. Kies de iPhone, kies “Remote pairing”, klik op “Create” en houd deze iPhone ontgrendeld tot het klaar is.",
    "Click “Save to file…” and send the file to this iPhone, by AirDrop, iCloud Drive or a cable. A pairing file exported from iLoader works too.":
        "Klik op “Save to file…” en stuur het bestand naar deze iPhone via AirDrop, iCloud Drive of een kabel. Een koppelbestand uit iLoader werkt ook.",

    // MARK: - Revoke-and-retry (Apple error 7460)

    "A certificate already exists": "Er bestaat al een certificaat",
    "Apple won't issue a second signing certificate for this Apple ID. Revoking the one it already has lets the install continue — but it can't be undone.":
        "Apple geeft voor dit Apple ID geen tweede ondertekeningscertificaat uit. Als je het bestaande intrekt, kan de installatie doorgaan, maar dat kan niet ongedaan worden gemaakt.",
    "Loading certificates": "Certificaten laden",
    "Revoke and retry": "Trek in en probeer opnieuw",
    "Which certificate should be revoked?": "Welk certificaat moet worden ingetrokken?",
    "Apple reports a certificate on this Apple ID, but none came back in the list. It may be a request that's still pending — wait a few minutes and tap Install again.":
        "Apple meldt een certificaat voor dit Apple ID, maar de lijst kwam leeg terug. Misschien loopt er nog een aanvraag. Wacht een paar minuten en tik opnieuw op Installeer.",
    "Every app already signed with the certificate you pick will stop launching, on every device — including apps installed by AltStore, SideStore, or a computer. This can't be undone. The install retries straight afterwards.":
        "Elke app die al is ondertekend met het certificaat dat je kiest, opent dan niet meer, op geen enkel apparaat. Dat geldt ook voor apps die met AltStore, SideStore of een computer zijn geïnstalleerd. Dit kan niet ongedaan worden gemaakt. Daarna begint de installatie meteen opnieuw.",
    " (expired)": " (verlopen)",
    " (signed SideInstaller)": " (ondertekende SideInstaller)",
    "Revoking the certificate SideInstaller itself is signed with stops it from opening too, until it's installed again.":
        "Als je het certificaat intrekt waarmee SideInstaller zelf is ondertekend, opent SideInstaller ook niet meer tot het opnieuw is geïnstalleerd.",

    "Couldn't register this device": "Kan dit apparaat niet registreren",
    "Your Apple ID has hit its limit of registered devices. Free accounts can only register a handful of devices per year and can't remove old ones until the year resets.":
        "Je Apple ID zit aan zijn limiet van geregistreerde apparaten. Met een gratis account kun je maar een paar apparaten per jaar registreren, en oude kun je pas verwijderen als het jaar om is.",
    "Easiest fix: put a different (or spare) Apple ID in the fields above, then tap Install again.":
        "De makkelijkste oplossing: vul hierboven een ander (of extra) Apple ID in en tik dan opnieuw op Installeer.",
    "SideInstaller couldn't add this iPhone to your Apple ID's developer team automatically. Tapping Install again often works — Apple's developer service is sometimes briefly unavailable.":
        "SideInstaller kon deze iPhone niet automatisch toevoegen aan het ontwikkelteam van je Apple ID. Nog eens op Installeer tikken helpt vaak: de ontwikkelaarsdienst van Apple is soms even niet beschikbaar.",
    "If it keeps failing, add the device by hand. Its UDID is:":
        "Blijft het mislukken, voeg het apparaat dan met de hand toe. De UDID is:",
    "Paste that into the “Register a Device” form in the Apple Developer portal (this requires a paid Apple Developer account), then tap Install again.":
        "Plak die in het formulier “Register a Device” in het Apple Developer-portaal (daarvoor is een betaald Apple Developer-account nodig) en tik dan opnieuw op Installeer.",
    "Open device list": "Open de apparatenlijst",

    "Last step: trust %@": "Laatste stap: vertrouw %@",
    "Open Settings › General › VPN & Device Management.":
        "Open Instellingen › Algemeen › VPN en apparaatbeheer.",
    "Tap your Apple ID under “Developer App”, then tap Trust.":
        "Tik op je Apple ID onder “Ontwikkelaarsapp” en tik dan op Vertrouw.",
    "Open %@ from your Home Screen — you're done.": "Open %@ vanaf je beginscherm. Klaar!",

    "Import the certificate into LiveContainer": "Importeer het certificaat in LiveContainer",
    "Open LiveContainer from your Home Screen.": "Open LiveContainer vanaf je beginscherm.",
    "Tap the Settings tab.": "Tik op het tabblad Settings.",
    "Tap “Import Certificate From SideStore”.": "Tik op “Import Certificate From SideStore”.",
    "Wrong device IP": "Verkeerd IP-adres van het apparaat",
    "If you changed LocalDevVPN's addresses, copy its Device IP here — including the /32, if it shows one.":
        "Heb je de adressen van LocalDevVPN veranderd, neem dan hier het IP-adres van het apparaat over, met de /32 erbij als die er staat.",

    // MARK: - About

    "About": "Over",
    "Version %@ (%@)": "Versie %@ (%@)",
    "SideInstaller installs SideStore and LiveContainer straight onto your iPhone, with no PC involved.":
        "SideInstaller installeert SideStore en LiveContainer rechtstreeks op je iPhone, zonder pc.",

    "Links": "Links",
    "Source code": "Broncode",
    "Support the project": "Steun het project",
    "Crypto": "Crypto",
    "Donation wallets for Bitcoin, Ethereum and Solana.":
        "Donatiewallets voor Bitcoin, Ethereum en Solana.",
    "Crypto donations": "Donaties in crypto",
    "Donations are entirely optional. They don't buy anything, unlock any feature or get you anything in return; they're just a way to say thanks if SideInstaller has helped you.":
        "Doneren is helemaal vrijwillig. Je koopt er niets mee, het ontgrendelt geen functies en je krijgt er niets voor terug; het is alleen een manier om dankjewel te zeggen als SideInstaller je heeft geholpen.",
    "Coin": "Munt",
    "Network: %@": "Netwerk: %@",
    "QR code for the %@ address": "QR-code voor het %@-adres",
    "Copied": "Gekopieerd",
    "Send each coin only on the network shown. Crypto sent on another network can't be recovered.":
        "Stuur elke munt alleen via het getoonde netwerk. Crypto die via een ander netwerk is verstuurd, kan niet worden teruggehaald.",

    "Developers": "Ontwikkelaars",
    "Special thanks": "Met dank aan",
    "For idevice, the library SideInstaller talks to your iPhone through. None of this exists without it.":
        "Voor idevice, de bibliotheek waarmee SideInstaller met je iPhone praat. Zonder die bibliotheek bestond dit allemaal niet.",
    "For the support, and for spotting the bugs that got fixed because of it.":
        "Voor de steun, en voor het vinden van fouten die daardoor zijn opgelost.",
    "For the Japanese translation.": "Voor de Japanse vertaling.",
    "For the Korean translation.": "Voor de Koreaanse vertaling.",
    "For the Turkish translation.": "Voor de Turkse vertaling.",

    "Built with": "Gemaakt met",
    "The open source work this app is built on:":
        "De opensourceprojecten waarop deze app is gebouwd:",
    "Pairing, the tunnel and the install itself. By jkcoxson, MIT.":
        "Het koppelen, de tunnel en de installatie zelf. Van jkcoxson, MIT.",
    "Apple ID sign in, certificates and signing on the device. By nab138, MIT.":
        "Inloggen met je Apple ID, certificaten en het ondertekenen op het apparaat. Van nab138, MIT.",
    "The code signer isideload uses for each app. By Dadoum, LGPL-2.1.":
        "De ondertekenaar die isideload voor elke app gebruikt. Van Dadoum, LGPL-2.1.",
    "The sideloading app this installs for you.": "De sideload-app die dit voor je installeert.",
    "Runs sideloaded apps without spending an app slot on each one.":
        "Opent gesideloade apps zonder voor elke app een plek te gebruiken.",
    "The developer disk image location spoofing mounts. Mirrored by doronz88.":
        "De schijfkopie voor ontwikkelaars die voor het nabootsen van een locatie wordt geladen. Gespiegeld door doronz88.",


    // MARK: - Madeira

    "%@ needs iOS %@ or later. This iPhone runs iOS %@.":
        "%@ heeft iOS %@ of nieuwer nodig. Op deze iPhone staat iOS %@.",
    "%@ needs iOS %@ or later. Their iPhone runs iOS %@.":
        "%@ heeft iOS %@ of nieuwer nodig. Op hun iPhone staat iOS %@.",
    "Open Madeira from your Home Screen.": "Open Madeira vanaf je beginscherm.",
    "In its setup, under “Set up JIT”, pick “In-app with pairing file”: SideInstaller already put the file there, so tap “Continue”.":
        "Kies tijdens het instellen onder “Set up JIT” voor “In-app with pairing file”: SideInstaller heeft het bestand daar al neergezet, dus tik op “Continue”.",
    "In its setup, under “Set up JIT”, pick how this iPhone gets JIT.":
        "Kies tijdens het instellen onder “Set up JIT” hoe deze iPhone JIT krijgt.",
    "Its signing lasts 7 days. Before they run out, refresh it here under Tools › Sideloaded apps.":
        "De ondertekening werkt 7 dagen. Vernieuw de app voor die om zijn hier onder Tools › Gesideloade apps.",
    "This pairing file has no RPPairing record, the only kind %@ reads.":
        "Dit koppelbestand heeft geen RPPairing-record, het enige soort dat %@ leest.",
    "Runs Windows PC games on your iPhone. By Will Faust, GPL-3.0.":
        "Speelt Windows-pc-games op je iPhone. Van Will Faust, GPL-3.0.",

    // MARK: - App ID cost

    "App IDs for this app": "App ID's voor deze app",
    "Cost": "Kost",
    "Left now": "Nu over",
    "Left after": "Daarna over",
    "New App IDs": "Nieuwe App ID's",
    "This Apple ID doesn't have enough App IDs left: this app needs %d, and %d are left. Each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "Dit Apple ID heeft niet genoeg App ID's over: deze app heeft er %d nodig en er zijn er nog %d. Elk telt 7 dagen mee, dus wacht tot er een paar verlopen of log in met een ander Apple ID.",
    "The next one frees up on %@.": "Het volgende komt vrij op %@.",
    "Your Apple ID already has every App ID this app needs, so installing it uses none.":
        "Je Apple ID heeft alle App ID's al die deze app nodig heeft, dus de installatie kost er geen.",
    "Signing registers one App ID for the app, and its extensions share it. It counts for 7 days.":
        "Bij het ondertekenen wordt één App ID voor de app geregistreerd, dat de extensies delen. Het telt 7 dagen mee.",
    "This Apple ID can register %d a week.": "Dit Apple ID kan er %d per week registreren.",

    // MARK: - Links (sideinstaller://install, sideinstaller://pairingFile)

    "Install from a link?": "Installeren via een link?",
    "Download and install": "Download en installeer",
    "SideInstaller will download this .ipa, then sign it with your Apple ID and install it. Only go ahead if you trust where the link came from.":
        "SideInstaller downloadt deze .ipa, ondertekent hem met je Apple ID en installeert hem. Ga alleen door als je vertrouwt waar de link vandaan komt.",
    "It replaces %@, the custom .ipa you have now.":
        "Dit vervangt %@, de eigen .ipa die je nu hebt.",
    "Use SideStore's pairing file?": "Het koppelbestand van SideStore gebruiken?",
    "Import this pairing file?": "Dit koppelbestand importeren?",
    "Import": "Importeer",
    "SideStore sent back the pairing file it has. SideInstaller will connect to this iPhone with it.":
        "SideStore heeft zijn koppelbestand teruggestuurd. SideInstaller maakt er verbinding mee met deze iPhone.",
    "A link sent SideInstaller a pairing file. Only import it if you asked for one: SideInstaller will connect to this iPhone with it.":
        "Via een link heeft SideInstaller een koppelbestand gekregen. Importeer het alleen als je erom hebt gevraagd: SideInstaller maakt er verbinding mee met deze iPhone.",
    "It replaces %@.": "Dit vervangt %@.",
    "It replaces the pairing file in use now.":
        "Dit vervangt het koppelbestand dat nu in gebruik is.",
    "Get it from SideStore": "Haal het uit SideStore",
    "SideStore opens and sends back the pairing file it has.":
        "SideStore opent en stuurt het koppelbestand terug dat het heeft.",
    "SideStore isn't installed on this iPhone, so there's no pairing file to get from it.":
        "SideStore staat niet op deze iPhone, dus er is geen koppelbestand om op te halen.",
    "SideInstaller takes the pairing file LiveContainer's built-in SideStore has.":
        "SideInstaller neemt het koppelbestand over van de SideStore die in LiveContainer zit.",
    "This is the pairing file LiveContainer's built-in SideStore has. SideInstaller will connect to this iPhone with it.":
        "Dit is het koppelbestand van de SideStore die in LiveContainer zit. SideInstaller maakt er verbinding mee met deze iPhone.",
    "In LiveContainer's Multitask Mode, SideInstaller can't open the built-in SideStore's files. Open SideInstaller in LiveContainer without Multitask Mode, then try again, or tap “Import pairing file” and pick the file your computer made.":
        "In de multitaskmodus van LiveContainer kan SideInstaller de bestanden van de ingebouwde SideStore niet openen. Open SideInstaller in LiveContainer zonder multitaskmodus en probeer het opnieuw, of tik op “Importeer koppelbestand” en kies het bestand dat je computer heeft gemaakt.",
    "Inside LiveContainer, SideStore can't send its pairing file back to SideInstaller, and LiveContainer's built-in SideStore has none that SideInstaller can use. Tap “Import pairing file” and pick the file your computer made, or import one into SideStore first, then try again here.":
        "Binnen LiveContainer kan SideStore zijn koppelbestand niet naar SideInstaller sturen, en de ingebouwde SideStore van LiveContainer heeft er geen dat SideInstaller kan gebruiken. Tik op “Importeer koppelbestand” en kies het bestand dat je computer heeft gemaakt, of importeer er eerst een in SideStore en probeer het hier opnieuw.",
    "That install link has no .ipa in it. It needs ?url= followed by the https:// address the .ipa downloads from.":
        "In die installatielink zit geen .ipa. Er is ?url= nodig, gevolgd door het https://-adres waar de .ipa vandaan komt.",
    "That link was meant to carry a pairing file, but what it holds can't be read.":
        "Die link had een koppelbestand moeten bevatten, maar de inhoud kan niet worden gelezen.",
    "That link carries a file, but it isn't a pairing file.":
        "Die link bevat een bestand, maar het is geen koppelbestand.",

    // MARK: - Report a problem

    "Report a problem": "Meld een probleem",
    "Report this problem": "Meld dit probleem",
    "Opens a GitHub issue with this app's details, its log and crash logs.":
        "Opent een issue op GitHub met de gegevens, het logboek en de crashlogboeken van deze app.",
    "What happened?": "Wat is er gebeurd?",
    "What were you doing, and what went wrong?": "Wat was je aan het doen, en wat ging er mis?",
    "Say what you tapped, what you expected and what happened instead. English is best, but any language is fine.":
        "Schrijf waar je op tikte, wat je verwachtte en wat er in plaats daarvan gebeurde. Het liefst in het Engels, maar elke taal is goed.",
    "Included": "Meegestuurd",
    "Device": "Apparaat",
    "App": "App",
    "Stopped at": "Gestopt bij",
    "not connected": "niet verbonden",
    "none": "geen",
    "made on this iPhone": "gemaakt op deze iPhone",
    "Runs inside LiveContainer": "Draait in LiveContainer",
    "on": "aan",
    "off": "uit",
    "unknown": "onbekend",
    "yes": "ja",
    "no": "nee",
    "latest": "nieuwste",
    "custom server": "eigen server",
    "Auto, starts with %@": "Automatisch, begint met %@",
    "Error": "Fout",
    "Activity log": "Activiteitenlogboek",
    "%d lines": "%d regels",
    "Your Apple ID, device name, serial numbers and keys are taken out of the log first.":
        "Je Apple ID, apparaatnaam, serienummers en sleutels worden eerst uit het logboek gehaald.",
    "Crash logs": "Crashlogboeken",
    "Looking for crash logs …": "Crashlogboeken zoeken …",
    "Look for crash logs on this iPhone": "Zoek crashlogboeken op deze iPhone",
    "Look again": "Zoek opnieuw",
    "No crash logs from SideStore, LiveContainer or Madeira in the last %d days.":
        "Geen crashlogboeken van SideStore, LiveContainer of Madeira van de laatste %d dagen.",
    "Open a GitHub issue": "Open een issue op GitHub",
    "Share the report": "Deel het rapport",
    "Preview the report": "Bekijk het rapport",
    "Report": "Rapport",
    "The issue opens filled in. When the log is too long for that, SideInstaller copies it for you to paste at the end of the issue. The whole report is also saved in %@.":
        "Het issue opent ingevuld. Is het logboek daarvoor te lang, dan kopieert SideInstaller het zodat je het aan het eind van het issue kunt plakken. Het hele rapport wordt ook bewaard in %@.",
    "Files › On My iPhone": "Bestanden › Op mijn iPhone",
    "Copy the full log": "Kopieer het volledige logboek",
    "Paste the log into the issue": "Plak het logboek in het issue",
    "Open GitHub": "Open GitHub",
    "The full log is too long to fill in, so SideInstaller copied it. On GitHub, tap the end of the text, choose Paste, then submit the issue.":
        "Het volledige logboek is te lang om in te vullen, dus SideInstaller heeft het gekopieerd. Tik op GitHub op het eind van de tekst, kies Plak en verstuur het issue.",
    "Describe the problem above first.": "Beschrijf eerst hierboven het probleem.",
    "Couldn't save the report: %@": "Kan het rapport niet bewaren: %@",

    // MARK: - Official download check

    "Did you download SideInstaller from sideinstaller.net?":
        "Heb je SideInstaller gedownload van sideinstaller.net?",
    "SideInstaller is open source, so anyone can publish a modified copy that steals the Apple ID typed into it. Only sideinstaller.net is official.":
        "SideInstaller is open source, dus iedereen kan een aangepaste kopie verspreiden die het ingevoerde Apple ID steelt. Alleen sideinstaller.net is officieel.",
    "Yes, from sideinstaller.net": "Ja, van sideinstaller.net",
    "No, or I'm not sure": "Nee, of ik weet het niet zeker",
    "Don't sign in with this copy": "Log niet in met deze kopie",
    "Copies from anywhere other than sideinstaller.net are unofficial and may have been changed to steal your Apple ID. Delete this one and install SideInstaller from sideinstaller.net, then sign in there.":
        "Kopieën van andere plekken dan sideinstaller.net zijn onofficieel en kunnen zijn aangepast om je Apple ID te stelen. Verwijder deze kopie, installeer SideInstaller van sideinstaller.net en log daar in.",
    "Open sideinstaller.net": "Open sideinstaller.net",
    "Back": "Terug",
    "I understand the risks": "Ik begrijp de risico's",
    "Use an unofficial copy?": "Een onofficiële kopie gebruiken?",
    "If this copy was changed, it can send your Apple ID and password to someone else. Continue only if you trust where it came from.":
        "Als deze kopie is aangepast, kan ze je Apple ID en wachtwoord naar iemand anders sturen. Ga alleen door als je vertrouwt waar ze vandaan komt.",

    // MARK: - Side by Side: their address, and the pairing file SideInstaller gets

    "Couldn't reach their iPhone at %@. Check the address (Settings › Wi-Fi › ⓘ on their iPhone), that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "Kan hun iPhone niet bereiken op %@. Controleer het adres (Instellingen › Wifi › ⓘ op hun iPhone), of beide iPhones op hetzelfde wifinetwerk zitten en of Lokaal netwerk voor SideInstaller aanstaat in Instellingen op deze iPhone. In gastnetwerken en openbare netwerken kunnen apparaten elkaar vaak niet bereiken.",
    "Their iPhone": "Hun iPhone",
    "They tapped “Don't Trust” on their iPhone. Start again, and have them tap Trust.":
        "Er is op hun iPhone op “Vertrouw niet” getikt. Begin opnieuw en laat ze op Vertrouw tikken.",
    "Pairs from its Settings": "Koppelt vanuit Instellingen",
    "Waiting for them to tap Trust…": "Wachten tot er op Vertrouw is getikt…",
    "Tap Trust on their iPhone": "Tik op Vertrouw op hun iPhone",
    "On their iPhone: Settings › Wi-Fi › ⓘ next to the network, then “IP Address”.":
        "Op hun iPhone: Instellingen › Wifi › ⓘ naast het netwerk, en dan “IP-adres”.",
    "Unlock their iPhone, then tap Trust in the prompt that comes up.":
        "Ontgrendel hun iPhone en tik op Vertrouw in het venster dat verschijnt.",
    "This iPhone is %@, so theirs will look similar.":
        "Deze iPhone heeft %@, dus het adres van die van hen lijkt daarop.",
    "“%@” isn't an IPv4 address. It should look like 192.168.1.42.":
        "“%@” is geen IPv4-adres. Het moet eruitzien als 192.168.1.42.",
    "Do you have the device's IP?": "Heb je het IP-adres van het apparaat?",
    "Optional": "Optioneel",
    "SideInstaller asks their iPhone to pair directly. Needed below iOS 27.":
        "SideInstaller vraagt hun iPhone rechtstreeks om te koppelen. Nodig onder iOS 27.",
    "Their iPhone pairs from its own Settings, which needs iOS 27.":
        "Hun iPhone koppelt vanuit zijn eigen Instellingen, en daarvoor is iOS 27 nodig.",
    "IP address": "IP-adres",
    "Their iPhone runs iOS %@. From iOS 26.4 on, SideInstaller can't use the pairing their iPhone gives over Wi-Fi, so it needs a pairing file made on a computer.":
        "Op hun iPhone staat iOS %@. Vanaf iOS 26.4 kan SideInstaller niets met de koppeling die hun iPhone via wifi geeft, dus er is een koppelbestand van een computer nodig.",
    "Open SideInstaller. Its pairing file is already in place.":
        "Open SideInstaller. Het koppelbestand staat er al.",
    "Open SideInstaller and import a pairing file made on a computer.":
        "Open SideInstaller en importeer een koppelbestand dat op een computer is gemaakt.",
    "%@ is an address this iPhone already holds. Side by Side installs onto someone else's iPhone, so use theirs. To install on this one, use the Install tab.":
        "%@ is een adres dat deze iPhone zelf al heeft. Side by Side installeert op de iPhone van iemand anders, dus gebruik dat adres. Gebruik het tabblad Installeer om op deze iPhone te installeren.",
    "Their iPhone runs iOS %@. From iOS 26.4 on, %@ can't use the pairing their iPhone gives over Wi-Fi. iOS 27 pairs from its own Settings instead, which works: update their iPhone, then try again and answer No when asked for its IP.":
        "Op hun iPhone staat iOS %@. Vanaf iOS 26.4 kan %@ niets met de koppeling die hun iPhone via wifi geeft. iOS 27 koppelt vanuit zijn eigen Instellingen, en dat werkt wel: werk hun iPhone bij, probeer het opnieuw en antwoord Nee op de vraag naar het IP-adres.",

    // MARK: - AltStore

    "couldn't reach %@: %@": "kan %@ niet bereiken: %@",
    "%@ answered HTTP %d": "%@ antwoordde met HTTP %d",
    "%@'s list of apps couldn't be read (%@). Something on this network may have replaced it.":
        "de appslijst van %@ kon niet worden gelezen (%@). Misschien heeft iets op dit netwerk die vervangen.",
    "the %@ that arrived isn't the file %@ lists, so it isn't installed. Try again later.":
        "de ontvangen %@ is niet het bestand uit de lijst van %@, dus die wordt niet geïnstalleerd. Probeer het later opnieuw.",
    "%@ lists no version of %@ that runs on iOS %@.":
        "%@ heeft geen versie van %@ die werkt op iOS %@.",
    "Open AltStore from your Home Screen and sign in with your Apple ID.":
        "Open AltStore vanaf je beginscherm en log in met je Apple ID.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings. Its pairing file is already in place, so the setup skips pairing.":
        "Tik in de instellingen van AltStore op “Set up Remote AltServer” om apps zonder computer te installeren en vernieuwen. Het koppelbestand staat er al, dus het koppelen wordt overgeslagen.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings and follow its steps.":
        "Tik in de instellingen van AltStore op “Set up Remote AltServer” en volg de stappen om apps zonder computer te installeren en vernieuwen.",
    "Open AltStore and sign in with the same Apple ID.":
        "Open AltStore en log in met hetzelfde Apple ID.",

    // MARK: - Developer team

    "Free · %@": "Gratis · %@",
    "Paid · %@": "Betaald · %@",
    "This Apple Account is on %d developer teams. Pick the one that signs.":
        "Dit Apple-account zit in %d ontwikkelteams. Kies het team dat ondertekent.",
    "Which Team?": "Welk team?",
    "Signed this copy of SideInstaller": "Heeft deze kopie van SideInstaller ondertekend",
    "A free team's apps last 7 days; a paid team's last a year.":
        "Apps van een gratis team werken 7 dagen, die van een betaald team een jaar.",
    "An app installed with another team isn't replaced: signing it with this one installs a second copy.":
        "Een app die met een ander team is geïnstalleerd, wordt niet vervangen: ondertekenen met dit team installeert een tweede kopie.",
    "SideInstaller remembers the pick for this Apple ID. To pick again, open Settings › Account, swipe the Apple ID left and tap Team.":
        "SideInstaller onthoudt de keuze voor dit Apple ID. Wil je opnieuw kiezen, open dan Instellingen › Account, veeg het Apple ID naar links en tik op Team.",
    "No developer team was picked, so the sign-in stopped.":
        "Er is geen ontwikkelteam gekozen, dus het inloggen is gestopt.",
    "Your Apple Account is on more than one developer team. Open SideInstaller and pick the one that signs.":
        "Je Apple-account zit in meer dan één ontwikkelteam. Open SideInstaller en kies het team dat ondertekent.",
    "Pick the team again?": "Het team opnieuw kiezen?",
    "Pick Again": "Kies opnieuw",
    "The next sign-in with “%@” asks which developer team signs.":
        "Bij de volgende keer inloggen met “%@” wordt gevraagd welk ontwikkelteam ondertekent.",
    // Shortcuts actions (ShortcutsSupport.swift and the *Shortcuts.swift files).
    "%@ can't be refreshed: SideInstaller has no IPA to sign it again from. Refresh it in whatever installed it, or import its .ipa into SideInstaller first.":
        "%@ kan niet worden vernieuwd: SideInstaller heeft geen IPA om opnieuw te ondertekenen. Vernieuw de app in het programma waarmee je hem hebt geïnstalleerd, of importeer eerst de .ipa in SideInstaller.",
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Install it again from the Install tab, with that IPA or a newer one. It keeps its data.":
        "%@ moet deze keer opnieuw worden ondertekend, en SideInstaller heeft de IPA niet waarmee de app is geïnstalleerd. Installeer de app opnieuw via het tabblad Installeer, met die IPA of een nieuwere. De gegevens blijven bewaard.",
    "%@ is installed.": "%@ is geïnstalleerd.",
    "Apple is asking you to finish signing in. Continue in SideInstaller to answer it.":
        "Apple vraagt je om het inloggen af te ronden. Ga door in SideInstaller om te antwoorden.",
    "LocalDevVPN is connected.": "LocalDevVPN is verbonden.",
    "LocalDevVPN isn't connected. Continue in SideInstaller to connect it.":
        "LocalDevVPN is niet verbonden. Ga door in SideInstaller om het te verbinden.",
    "No route is playing.": "Er wordt geen route afgespeeld.",
    "Open SideInstaller and accept its terms first.":
        "Open eerst SideInstaller en accepteer de voorwaarden.",
    "Hand over SideInstaller's pairing file? Whoever holds it can install apps on this iPhone, read their data and debug them. Only continue if you trust where it's going.":
        "Het koppelbestand van SideInstaller doorgeven? Wie het heeft, kan apps op deze iPhone installeren, hun gegevens lezen en ze debuggen. Ga alleen door als je vertrouwt waar het naartoe gaat.",
    "Pick where the route starts, or set a location first.":
        "Kies waar de route begint, of stel eerst een locatie in.",
    "Route started: %@, about %@.": "Route gestart: %@, ongeveer %@.",
    "That place has no coordinates. Pick it on the map, or type its address.":
        "Die plek heeft geen coördinaten. Kies hem op de kaart of typ het adres.",
    "The install didn't start. Open SideInstaller to see why.":
        "De installatie is niet begonnen. Open SideInstaller om te zien waarom.",

    // MARK: - Sources

    "Suggested": "Aanbevolen",

    "Paste the link of a SideStore or AltStore source, or of a .json source file. Its apps, their updates and release notes show here.":
        "Plak de link van een bron voor SideStore of AltStore, of van een .json-bronbestand. De apps, updates en releaseopmerkingen ervan staan dan hier.",

    "Sources": "Bronnen",
    "Add a source": "Voeg een bron toe",
    "Add": "Voeg toe",
    "Apps": "Apps",
    "Updates": "Updates",
    "Update": "Werk bij",
    "Your sources": "Je bronnen",
    "All sources": "Alle bronnen",
    "Check for updates": "Zoek updates",
    "Copy link": "Kopieer link",
    "Source options": "Opties voor bron",
    "Loading…": "Laden…",
    "What's new": "Wat is er nieuw",
    "Version history": "Versiegeschiedenis",
    "This version has no release notes.": "Deze versie heeft geen releaseopmerkingen.",
    "%d update": "%d update",
    "%d updates": "%d updates",
    "%d source": "%d bron",
    "%d sources": "%d bronnen",
    "Update to %@": "Werk bij naar %@",
    "Install %@ %@?": "%@ %@ installeren?",
    "Version %@ · from %@": "Versie %@ · van %@",
    "%@ installed · %@ available": "%@ geïnstalleerd · %@ beschikbaar",
    "%@ installed · up to date": "%@ geïnstalleerd · bijgewerkt",
    "That source is already added.": "Die bron is al toegevoegd.",
    "The source answered with HTTP %d.": "De bron antwoordde met HTTP %d.",
    "Couldn't reach the source: %@": "Kan de bron niet bereiken: %@",
    "That isn't a source link. Paste the whole https:// address of the source.":
        "Dat is geen link naar een bron. Plak het hele https://-adres van de bron.",
    "That link didn't return a source. It has to be the source's JSON file itself.":
        "Die link leverde geen bron op. Het moet het JSON-bestand van de bron zelf zijn.",
    "Downloads the IPA from the source, then signs it with your Apple ID and installs it, as a custom .ipa would be.":
        "Downloadt de IPA uit de bron, ondertekent die met je Apple ID en installeert hem, net als een eigen .ipa.",
    "This version is older than the newest one. It's installed over the copy on this iPhone, which may not open data a newer version saved.":
        "Deze versie is ouder dan de nieuwste. De app wordt over de kopie op deze iPhone heen geïnstalleerd en kan gegevens van een nieuwere versie misschien niet openen.",
    "This version is older than the one on this iPhone (%@). Installed over it, it may not open data the newer version saved.":
        "Deze versie is ouder dan die op deze iPhone (%@). Als je haar eroverheen installeert, kan ze gegevens van de nieuwere versie misschien niet openen.",

    // MARK: - JIT

    "%@ has the JIT memory it asked for, so SideInstaller let go of it. JIT stays on until it quits.":
        "%@ heeft het JIT-geheugen waar de app om vroeg, dus SideInstaller heeft losgelaten. JIT blijft aan tot de app stopt.",
    "%@ of JIT memory prepared": "%@ JIT-geheugen klaargezet",
    "%d app can use JIT": "%d app kan JIT gebruiken",
    "%d apps can use JIT": "%d apps kunnen JIT gebruiken",
    "Search by name or bundle ID": "Zoek op naam of bundel-ID",
    "Attach and detach": "Koppelen en loslaten",
    "Attaching the debugger": "Debugger koppelen",
    "Auto: %@": "Automatisch: %@",
    "Connecting to this iPhone's debugger": "Verbinden met de debugger van deze iPhone",
    "Couldn't open %@ under the debugger: %@": "Kan %@ niet openen met de debugger: %@",
    "Couldn't reach the debugger on this iPhone: %@":
        "Kan de debugger op deze iPhone niet bereiken: %@",
    "Enable JIT": "Zet JIT aan",
    "JIT is on for %@ until it quits.": "JIT staat aan voor %@ tot de app stopt.",
    "JIT is on. SideInstaller stays attached while %@ runs: keep SideInstaller in the background, since closing it ends JIT.":
        "JIT staat aan. SideInstaller blijft gekoppeld zolang %@ open is: houd SideInstaller op de achtergrond, want als je SideInstaller sluit, stopt JIT.",
    "JIT needs Developer Mode. Turn it on under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "Voor JIT is de ontwikkelaarsmodus nodig. Zet die aan via Instellingen › Privacy en beveiliging › Ontwikkelaarsmodus en bevestig dat na de herstart.",
    "JIT on for %@": "JIT aan voor %@",
    "Legacy": "Verouderd",
    "No app on this iPhone is signed for development, which a debugger needs. Install the app with SideStore or SideInstaller, which sign apps that way, then load the apps again.":
        "Geen enkele app op deze iPhone is ondertekend voor ontwikkeling, wat voor een debugger nodig is. Installeer de app met SideStore of SideInstaller, die apps zo ondertekenen, en laad de apps opnieuw.",
    "No apps can use JIT": "Geen enkele app kan JIT gebruiken",
    "Opening %@": "%@ openen",
    "Quit %@": "Sluit %@",
    "The debugger couldn't attach to %@ (%@). Install it again with SideStore or SideInstaller, which sign apps so a debugger can attach.":
        "De debugger kon zich niet koppelen aan %@ (%@). Installeer de app opnieuw met SideStore of SideInstaller, die apps zo ondertekenen dat een debugger dat kan.",
    "The debugger lost %@ (%@). Open it with JIT again.":
        "De debugger is %@ kwijtgeraakt (%@). Open de app opnieuw met JIT.",
    "Universal": "Universeel",

    // MARK: - Mobile Data Mode (beta)

    "Next, SideInstaller signs in to Apple, downloads the app and has Apple sign it, which needs the internet.":
        "Nu logt SideInstaller in bij Apple, downloadt het de app en laat het Apple de app ondertekenen. Daarvoor is internet nodig.",
    "Next, SideInstaller signs in to Apple, which needs the internet.":
        "Nu logt SideInstaller in bij Apple. Daarvoor is internet nodig.",
    "Next, Apple signs the app, which needs the internet.":
        "Nu ondertekent Apple de app. Daarvoor is internet nodig.",
    "Next, SideInstaller downloads the developer disk image, which needs the internet.":
        "Nu downloadt SideInstaller de schijfkopie voor ontwikkelaars. Daarvoor is internet nodig.",
    "Next, Apple signs the developer disk image for this iPhone, which needs the internet.":
        "Nu ondertekent Apple de schijfkopie voor ontwikkelaars voor deze iPhone. Daarvoor is internet nodig.",
    "Try Mobile Data Mode?": "De modus voor mobiele data proberen?",
    "Mobile Data Mode works around that with Airplane Mode: you turn it on while SideInstaller connects, and off again when SideInstaller needs the internet. SideInstaller tells you when.":
        "De modus voor mobiele data omzeilt dat met de vliegtuigmodus: je zet die aan terwijl SideInstaller verbinding maakt, en weer uit als SideInstaller internet nodig heeft. SideInstaller zegt je wanneer.",
    "Wi-Fi is the stable way, and the safer one. To use it, turn on Wi-Fi and try again.":
        "Wifi is de stabiele en veiligere manier. Zet wifi aan en probeer het opnieuw om die te gebruiken.",
    "Try Mobile Data Mode": "Probeer de modus voor mobiele data",
    "Use Wi-Fi Instead": "Gebruik wifi",
    "Turn on Airplane Mode": "Zet de vliegtuigmodus aan",
    "The connection SideInstaller kept has closed, so it needs a new one.":
        "De verbinding die SideInstaller openhield is gesloten, dus er is een nieuwe nodig.",
    "Open Control Center: swipe down from the top-right corner of the screen.":
        "Open het bedieningspaneel: veeg omlaag vanuit de rechterbovenhoek van het scherm.",
    "Come back to SideInstaller. It carries on by itself.":
        "Kom terug naar SideInstaller. Het gaat vanzelf verder.",
    "Then pair this iPhone with SideInstaller in Settings, as usual.":
        "Koppel deze iPhone daarna met SideInstaller in Instellingen, zoals gewoonlijk.",
    "Connecting in Airplane Mode": "Verbinden in de vliegtuigmodus",
    "Keep Airplane Mode on until SideInstaller asks you to turn it off.":
        "Laat de vliegtuigmodus aan tot SideInstaller vraagt om die uit te zetten.",
    "Turn off Airplane Mode": "Zet de vliegtuigmodus uit",
    "SideInstaller is connected, and keeps its connection once mobile data is back.":
        "SideInstaller is verbonden en houdt de verbinding als mobiele data terug is.",
    "Open Control Center again.": "Open het bedieningspaneel weer.",
    "Tap Airplane Mode to turn it off.": "Tik op Vliegtuigmodus om die uit te zetten.",
    "Come back to SideInstaller. It carries on once mobile data is back.":
        "Kom terug naar SideInstaller. Het gaat verder zodra mobiele data terug is.",
    "You can turn off Airplane Mode": "Je kunt de vliegtuigmodus uitzetten",
    "SideInstaller is done with Airplane Mode for now, and keeps its connection for what you do next. Turn Airplane Mode off whenever you like.":
        "SideInstaller heeft de vliegtuigmodus voorlopig niet meer nodig en houdt de verbinding voor wat je hierna doet. Zet de vliegtuigmodus uit wanneer je wilt.",
    "Waiting for Airplane Mode…": "Wachten op de vliegtuigmodus…",
    "Waiting for mobile data…": "Wachten op mobiele data…",
    "This iPhone is on mobile data. Continue in SideInstaller to use Mobile Data Mode.":
        "Deze iPhone gebruikt mobiele data. Ga door in SideInstaller om de modus voor mobiele data te gebruiken.",
    "Mobile data": "Mobiele data",
    "Mobile Data Mode": "Modus voor mobiele data",

    // My apps: the apps SideInstaller installed.
    "My apps": "Mijn apps",
    "No apps yet": "Nog geen apps",
    "Apps SideInstaller installs show up here, with how long they have left.":
        "Apps die SideInstaller installeert staan hier, met de tijd die ze nog hebben.",
    "Its IPA is gone. Install it again to refresh it.":
        "De IPA ervan is weg. Installeer de app opnieuw om hem te vernieuwen.",

    // MARK: - Connecting: this iPhone by itself, and the backup connection for when that fails
    "iOS refused the connection to %@ on this iPhone, before anything was sent. It does that for this iPhone's own addresses, like the tunnel's own end. Device IP, in Settings › Backup connection, has to be the tunnel's other end: 10.7.0.1, the default. If it already is, turn Loopback off and on again, then try again.":
        "iOS weigerde de verbinding met %@ op deze iPhone, nog voordat er iets was verstuurd. Dat doet iOS bij de eigen adressen van deze iPhone, zoals het eigen uiteinde van de tunnel. Het IP-adres van het apparaat, in Instellingen › Reserveverbinding, moet het andere uiteinde van de tunnel zijn: 10.7.0.1, de standaardwaarde. Staat dat er al, zet Loopback dan uit en weer aan en probeer het opnieuw.",
    "This iPhone hung up on the connection as soon as it opened. From iOS 26.4 on it does that to lockdown pairing files, like this one. Pair this iPhone with itself instead: tap “Regenerate” under Tools › Pairing, or tap Install, which pairs it first.":
        "Deze iPhone verbrak de verbinding zodra die openging. Vanaf iOS 26.4 doet hij dat bij lockdown-koppelbestanden, zoals dit. Koppel deze iPhone in plaats daarvan met zichzelf: tik op “Maak opnieuw” onder Tools › Koppelen, of tik op Installeer, dat eerst koppelt.",
    "This iPhone hung up on the connection as soon as it opened. Since iOS 26.4 it does that to lockdown pairing files, like this one, so a new one of the same kind won't help. A remote pairing file still works: on a computer, open idevice_pair, choose “Remote pairing”, click “Create”, then “Save to file…”, and import the file under “Pairing file”.":
        "Deze iPhone verbrak de verbinding zodra die openging. Sinds iOS 26.4 doet hij dat bij lockdown-koppelbestanden, zoals dit, dus een nieuw bestand van dezelfde soort helpt niet. Een bestand voor koppeling op afstand werkt nog wel: open op een computer idevice_pair, kies “Remote pairing”, klik op “Create” en dan op “Save to file…”, en importeer het bestand onder “Koppelbestand”.",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, or turn on Airplane Mode with %@ connected, then try again.":
        "Deze iPhone gebruikt mobiele data, en dan houdt iOS de koppelpoort dicht, dus %@:%d weigerde de verbinding. Maak verbinding met wifi, of zet de vliegtuigmodus aan met %@ verbonden, en probeer het opnieuw.",
    "LocalDevVPN isn't installed, and it's gone from the App Store. Use Loopback in WireGuard instead: SideInstaller's Settings show how, under Backup connection.":
        "LocalDevVPN is niet geïnstalleerd en staat niet meer in de App Store. Gebruik in plaats daarvan Loopback in WireGuard: in de instellingen van SideInstaller staat hoe, onder Reserveverbinding.",
    "This iPhone hung up on the connection: from iOS 26.4 on, it does that to lockdown pairing files like this one. See the steps above.":
        "Deze iPhone verbrak de verbinding: vanaf iOS 26.4 doet hij dat bij lockdown-koppelbestanden zoals dit. Zie de stappen hierboven.",
    "Device IP is %@, one of this iPhone's own addresses, and iOS won't let an app connect to those. In Settings › Backup connection, set Device IP back to 10.7.0.1, the default: the tunnel's other end, not its own.":
        "Het IP-adres van het apparaat is %@, een van de eigen adressen van deze iPhone, en daar laat iOS geen app verbinding mee maken. Zet het in Instellingen › Reserveverbinding terug op 10.7.0.1, de standaardwaarde: het andere uiteinde van de tunnel, niet het eigen uiteinde.",
    "Join Wi-Fi": "Maak verbinding met wifi",
    "SideInstaller connects to this iPhone over Wi-Fi. In the Settings app, open Wi-Fi and join a network.":
        "SideInstaller maakt via wifi verbinding met deze iPhone. Open Wifi in de app Instellingen en kies een netwerk.",
    "No Wi-Fi around? In the Settings app, open Personal Hotspot and turn on “Allow Others to Join”. Nobody has to join it.":
        "Geen wifi in de buurt? Open Persoonlijke hotspot in de app Instellingen en zet “Sta anderen toe verbinding te maken” aan. Niemand hoeft verbinding te maken.",
    "Couldn't connect to this iPhone": "Kan geen verbinding maken met deze iPhone",
    "Add Loopback to it from SideInstaller: Settings › Backup connection.":
        "Voeg er vanuit SideInstaller Loopback aan toe: Instellingen › Reserveverbinding.",
    "The address in Settings › Backup connection › Device IP is one this iPhone already holds, so there's nothing at the other end to connect to.":
        "Het adres in Instellingen › Reserveverbinding › IP-adres van apparaat heeft deze iPhone zelf al, dus aan het andere uiteinde is er niets om verbinding mee te maken.",
    "If you reach GitHub through a VPN or proxy app, turn it on, then tap Install again.":
        "Bereik je GitHub via een VPN- of proxy-app, zet die dan aan en tik opnieuw op Installeer.",
    "Then tap Install.": "Tik dan op Installeer.",
    "From iOS 26.4 on it has to be a remote pairing file: this iPhone hangs up on apps that use a lockdown one, like jitterbugpair's.":
        "Vanaf iOS 26.4 moet het een bestand voor koppeling op afstand zijn: deze iPhone verbreekt de verbinding met apps die een lockdown-bestand gebruiken, zoals dat van jitterbugpair.",
    "The pairing file you imported is a lockdown one. Since iOS 26.4, this iPhone hangs up on apps that use those, so it can't connect, and a new one of the same kind won't either.":
        "Het koppelbestand dat je hebt geïmporteerd is een lockdown-bestand. Sinds iOS 26.4 verbreekt deze iPhone de verbinding met apps die dat gebruiken, dus verbinden lukt niet, ook niet met een nieuw bestand van dezelfde soort.",
    "WireGuard is on, but nothing comes back through it. Turn on the tunnel named Loopback in it, then try again.":
        "WireGuard staat aan, maar er komt niets door terug. Zet daar de tunnel Loopback aan en probeer het opnieuw.",
    "Turn on Loopback": "Zet Loopback aan",
    "Set up Loopback": "Stel Loopback in",
    "Loopback is off": "Loopback staat uit",
    "Wi-Fi off": "Wifi uit",
    "iOS only lets SideInstaller connect to this iPhone through a loopback VPN. You set it up once.":
        "iOS laat SideInstaller alleen via een loopback-VPN verbinding maken met deze iPhone. Je stelt die één keer in.",
    "Loopback isn't on. Turn it on in WireGuard, then try again. If you haven't set it up yet, SideInstaller's Settings show how, under Backup connection.":
        "Loopback staat niet aan. Zet het aan in WireGuard en probeer het opnieuw. Heb je het nog niet ingesteld, dan staat in de instellingen van SideInstaller hoe dat moet, onder Reserveverbinding.",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, then try again.":
        "SideInstaller maakt via wifi verbinding met deze iPhone. Kies een netwerk en probeer het opnieuw.",
    "SideInstaller connects to this iPhone over Wi-Fi, with Loopback on. With a lockdown pairing file made on a computer, it needs no VPN.":
        "SideInstaller maakt via wifi verbinding met deze iPhone, met Loopback aan. Met een lockdown-koppelbestand van een computer is geen VPN nodig.",
    "Ready": "Klaar",
    "Backup connection on": "Reserveverbinding aan",
    "No Wi-Fi or hotspot": "Geen wifi of hotspot",
    "Couldn't connect": "Kan geen verbinding maken",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, or turn on Personal Hotspot, then try again.":
        "SideInstaller maakt via wifi verbinding met deze iPhone. Kies een netwerk, of zet Persoonlijke hotspot aan, en probeer het opnieuw.",
    "Try the other network first: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot.":
        "Probeer eerst het andere netwerk: Persoonlijke hotspot als je wifi gebruikt, of wifi als je Persoonlijke hotspot gebruikt.",
    "SideInstaller couldn't connect to this iPhone. Try the other network: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot. If that doesn't work either, set up the backup connection: it's in SideInstaller's Settings, under Backup connection.":
        "SideInstaller kan geen verbinding maken met deze iPhone. Probeer het andere netwerk: Persoonlijke hotspot als je wifi gebruikt, of wifi als je Persoonlijke hotspot gebruikt. Lukt dat ook niet, stel dan de reserveverbinding in: die staat in de instellingen van SideInstaller, onder Reserveverbinding.",
    "SideInstaller connects to this iPhone over Wi-Fi. No Wi-Fi around? Turn on Personal Hotspot instead: nobody has to join it.":
        "SideInstaller maakt via wifi verbinding met deze iPhone. Geen wifi in de buurt? Zet dan Persoonlijke hotspot aan: niemand hoeft er verbinding mee te maken.",
    "Use the backup connection": "Gebruik de reserveverbinding",
    "Still not connecting? Use the backup connection:":
        "Nog steeds geen verbinding? Gebruik de reserveverbinding:",
    "You only need this when SideInstaller can't connect to this iPhone by itself.":
        "Je hebt dit alleen nodig als SideInstaller niet zelf verbinding kan maken met deze iPhone.",
    "Loopback is a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "Loopback is een VPN die je aanzet in de gratis app WireGuard. Die blijft binnen deze iPhone en draagt alleen de verbinding van SideInstaller, niet je internetverkeer.",
    "It goes through Loopback, a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "De verbinding loopt via Loopback, een VPN die je aanzet in de gratis app WireGuard. Die blijft binnen deze iPhone en draagt alleen de verbinding van SideInstaller, niet je internetverkeer.",
    "Loopback works only on Wi-Fi, and only while SideInstaller is open.":
        "Loopback werkt alleen met wifi, en alleen zolang SideInstaller open is.",
    "iOS runs one VPN at a time, so turning on Loopback turns off any other.":
        "iOS laat maar één VPN tegelijk werken, dus als je Loopback aanzet, gaat elke andere uit.",
    "Backup connection": "Reserveverbinding",
    "This iPhone is on mobile data, and iOS doesn't accept new connections over %@ then.":
        "Deze iPhone gebruikt mobiele data, en dan accepteert iOS geen nieuwe verbindingen via %@.",
    "Wi-Fi or Personal Hotspot is simpler: with either on, SideInstaller connects by itself. Turn one on and try again.":
        "Wifi of Persoonlijke hotspot is eenvoudiger: met een van beide aan maakt SideInstaller zelf verbinding. Zet er een aan en probeer het opnieuw.",
    "Use Wi-Fi or Hotspot Instead": "Gebruik wifi of een hotspot",
    "Tap Airplane Mode to turn it on. Leave Wi-Fi off and %@ connected.":
        "Tik op Vliegtuigmodus om die aan te zetten. Laat wifi uit en %@ verbonden.",
    "Airplane Mode is on, but %@ isn't connected. Connect it again.":
        "De vliegtuigmodus staat aan, maar %@ is niet verbonden. Maak opnieuw verbinding.",
    "Connection": "Verbinding",
    "Backup app": "App voor reserveverbinding",
    "This iPhone": "Deze iPhone",
    "SideInstaller connects to this iPhone by itself, over Wi-Fi or Personal Hotspot. The backup connection is only for when that doesn't work.":
        "SideInstaller maakt zelf verbinding met deze iPhone, via wifi of Persoonlijke hotspot. De reserveverbinding is er alleen voor als dat niet lukt.",
    "For where Apple is only reached through another VPN: iOS runs one VPN at a time. An install over the backup connection then waits while you switch to your VPN for the Apple sign-in, the download and the signing, and again while you switch back to Loopback to install.":
        "Voor plekken waar Apple alleen via een andere VPN bereikbaar is: iOS laat maar één VPN tegelijk werken. Een installatie via de reserveverbinding wacht dan terwijl je overschakelt naar je VPN voor het inloggen bij Apple, het downloaden en het ondertekenen, en nog eens terwijl je teruggaat naar Loopback om te installeren.",
    "Where the backup connection finds this iPhone. Leave it at 10.7.0.1 unless you changed LocalDevVPN's addresses.":
        "Waar de reserveverbinding deze iPhone vindt. Laat dit op 10.7.0.1 staan, tenzij je de adressen van LocalDevVPN hebt veranderd.",
    "Started only when SideInstaller can't connect to this iPhone by itself.":
        "Start alleen als SideInstaller niet zelf verbinding kan maken met deze iPhone.",
    "Needs Wi-Fi on their iPhone": "Heeft wifi nodig op hun iPhone",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback: SideInstaller connects through it.":
        "Download WireGuard in de App Store en voeg Loopback toe van sideinstaller.net/loopback: SideInstaller maakt daarmee verbinding.",
    "Keep their iPhone on Wi-Fi: SideInstaller works over it.":
        "Houd wifi aan op hun iPhone: daar werkt SideInstaller mee.",

    // MARK: - Loopback: WireGuard, in place of LocalDevVPN
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, then try again: WireGuard stops in Airplane Mode, so it can't loop the connection back on mobile data.":
        "Deze iPhone gebruikt mobiele data, en dan houdt iOS de koppelpoort dicht, dus %@:%d weigerde de verbinding. Maak verbinding met wifi en probeer het opnieuw: WireGuard stopt in de vliegtuigmodus en kan de verbinding bij mobiele data dus niet terugsturen.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. Check that Loopback is the VPN that's on and that Developer Mode is on (Settings › Privacy & Security › Developer Mode), then try again. If it still fails, restart the iPhone.":
        "Iets op %@:%d nam de verbinding aan maar antwoordde niet als de koppelpoort van deze iPhone, en geen andere poort deed dat wel. Controleer of Loopback de VPN is die aanstaat en of de ontwikkelaarsmodus aanstaat (Instellingen › Privacy en beveiliging › Ontwikkelaarsmodus) en probeer het nog eens. Lukt het dan nog niet, start de iPhone dan opnieuw op.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. The iPhone's pairing service isn't answering. Close any other pairing or sideloading app, tap “Regenerate” under Tools › Pairing to pair this iPhone again, then try again. If it still fails, restart the iPhone and check that Loopback is the VPN that's on.":
        "Iets op %@:%d nam de verbinding aan maar antwoordde niet als de koppelpoort van deze iPhone, en geen andere poort deed dat wel. De koppelservice van de iPhone antwoordt niet. Sluit andere koppel- of sideload-apps, tik op “Maak opnieuw” onder Tools › Koppelen om deze iPhone opnieuw te koppelen en probeer het nog eens. Lukt het dan nog niet, start de iPhone dan opnieuw op en controleer of Loopback de VPN is die aanstaat.",
    "Get WireGuard from the App Store.": "Download WireGuard in de App Store.",
    "Turn on Loopback in it. Then come back here — this continues automatically.":
        "Zet daar Loopback aan. Kom dan hier terug; dit gaat vanzelf verder.",
    "Close the other app": "Sluit de andere app",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't.":
        "WireGuard staat aan, maar een andere app antwoordt erop (SideStore of siboot), dus SideInstaller kan dat niet.",
    "Swipe that app away in the App Switcher.": "Veeg die app weg in de appkiezer.",
    "Set it back to 10.7.0.1, the default: the tunnel's other end, which Loopback hands back to this iPhone. The tunnel's own end is the address the VPN app shows as this iPhone's.":
        "Zet het terug op 10.7.0.1, de standaardwaarde: het andere uiteinde van de tunnel, dat Loopback naar deze iPhone terugstuurt. Het eigen uiteinde van de tunnel is het adres dat de VPN-app als dat van deze iPhone toont.",
    "If you reach GitHub through a VPN or proxy app, turn off Loopback and turn that one on: iOS runs only one VPN at a time.":
        "Bereik je GitHub via een VPN- of proxy-app, zet Loopback dan uit en die app aan: iOS laat maar één VPN tegelijk werken.",
    "Turn Loopback back on, then tap Install.": "Zet Loopback weer aan en tik op Installeer.",
    "Madeira renews its own signing from now on, when it's open and Loopback is connected. SideInstaller gave it a sign-in for that: a token for Apple's developer service, not your password. Madeira can forget it under Settings › Signing.":
        "Madeira vernieuwt zijn ondertekening voortaan zelf, als het open is en Loopback verbonden is. SideInstaller heeft het daarvoor een login gegeven: een token voor de ontwikkelaarsdienst van Apple, niet je wachtwoord. Je kunt Madeira die laten vergeten in Settings › Signing.",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't. Close that app: swipe it away in the App Switcher. Then try again.":
        "WireGuard staat aan, maar een andere app antwoordt erop (SideStore of siboot), dus SideInstaller kan dat niet. Sluit die app: veeg hem weg in de appkiezer. Probeer het dan opnieuw.",
    "Tap Share Loopback.conf, pick WireGuard, and allow the VPN configuration.":
        "Tik op Deel Loopback.conf, kies WireGuard en sta de VPN-configuratie toe.",
    "Turn on Loopback in WireGuard, then come back here.":
        "Zet Loopback aan in WireGuard en kom dan hier terug.",
    "Share Loopback.conf": "Deel Loopback.conf",
    "Still have LocalDevVPN? Connecting it works too.":
        "Heb je LocalDevVPN nog? Daarmee verbinden werkt ook.",
    "iOS hands SideInstaller its own crashes the next time it opens. Crash logs from SideStore, LiveContainer and Madeira are read from this iPhone.":
        "iOS geeft SideInstaller zijn eigen crashes door als je het weer opent. Crashlogboeken van SideStore, LiveContainer en Madeira worden van deze iPhone gelezen.",
    "LocalDevVPN didn't open, so it isn't installed. It's gone from the App Store: use Loopback in WireGuard instead.":
        "LocalDevVPN ging niet open, dus het is niet geïnstalleerd. Het staat niet meer in de App Store: gebruik in plaats daarvan Loopback in WireGuard.",
    "Off": "Uit",
    "On": "Aan",
    "On · %@": "Aan · %@",
    "Needs Loopback on their iPhone": "Heeft Loopback nodig op hun iPhone",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback. In SideStore's settings, turn on EMProxy (WireGuard) Server: SideStore works through it.":
        "Download WireGuard in de App Store en voeg Loopback toe van sideinstaller.net/loopback. Zet in de instellingen van SideStore EMProxy (WireGuard) Server aan: daarmee werkt SideStore.",

    // MARK: - Customize: tweaks and entitlements
    "Customize %@": "Pas %@ aan",
    "Change its name, icon or identifier, inject tweaks or add entitlements before it's signed.":
        "Verander de naam, het symbool of de ID, voeg tweaks toe of geef rechten mee voordat de app wordt ondertekend.",
    "Installs and refreshes are signed with your changes. Open it and tap Reset to go back to the build as published.":
        "Bij installeren en vernieuwen worden je wijzigingen mee ondertekend. Open dit en tik op Herstel om terug te gaan naar de uitgebrachte versie.",
    "%@ has no room left for another library to load.":
        "%@ heeft geen ruimte meer om nog een bibliotheek te laden.",
    "%@ has no tweak library in it.": "%@ bevat geen bibliotheek met een tweak.",
    "%@ isn't a .deb, .dylib or .framework.": "%@ is geen .deb, .dylib of .framework.",
    "%@ isn't a list of entitlements.": "%@ is geen lijst met rechten.",
    "%@ isn't built for this iPhone (arm64).": "%@ is niet gemaakt voor deze iPhone (arm64).",
    "%d items": "%d onderdelen",
    "1 item": "1 onderdeel",
    "%d keys": "%d sleutels",
    "1 key": "1 sleutel",
    "A .deb, .dylib or .framework. Its libraries are copied into the app, which loads them when it opens. Tweaks that hook with Substrate get ElleKit added, which can hook only a few functions on an iPhone that isn't jailbroken.":
        "Een .deb, .dylib of .framework. De bibliotheken worden in de app gezet, die ze bij het openen laadt. Tweaks die met Substrate werken, krijgen ElleKit erbij, dat op een iPhone zonder jailbreak maar bij enkele functies kan ingrijpen.",
    "Add a tweak": "Voeg een tweak toe",
    "Brings %d more libraries": "Brengt nog %d bibliotheken mee",
    "Brings 1 more library": "Brengt nog 1 bibliotheek mee",
    "Changed": "Gewijzigd",
    "Choose an entitlements file": "Kies een rechtenbestand",
    "Choose another file": "Kies een ander bestand",
    "Couldn't unpack %@: %@": "Kan %@ niet uitpakken: %@",
    "From a file": "Uit een bestand",
    "Hooks with Substrate, so ElleKit is added": "Werkt met Substrate, dus ElleKit komt erbij",
    "In this file": "In dit bestand",
    "Inject into extensions too": "Zet ze ook in extensies",
    "Its entitlements are signed in on top of the ones your provisioning profile gives, replacing any with the same name. The App ID and team always come from the profile. One the profile doesn't allow stops the app installing, and a free Apple ID allows few.":
        "Deze rechten komen bij die van je provisioningprofiel en vervangen rechten met dezelfde naam. De App ID en het team komen altijd uit het profiel. Met een recht dat het profiel niet toestaat, kan de app niet worden geïnstalleerd, en een gratis Apple ID staat er weinig toe.",
    "Loads %@": "Laadt %@",
    "Needs %@, which no tweak here adds, so the app may not open.":
        "Heeft %@ nodig, dat geen enkele tweak hier toevoegt, dus misschien opent de app niet.",
    "Reading…": "Lezen…",
    "SideInstaller's copy of ElleKit is missing, so a tweak that needs Substrate can't be added.":
        "De kopie van ElleKit in SideInstaller ontbreekt, dus een tweak die Substrate nodig heeft kan niet worden toegevoegd.",
    "Signed with the Apple ID as you customized it, without a pairing file.":
        "Ondertekend met het Apple ID zoals je de app hebt aangepast, zonder koppelbestand.",
    "Tweaks": "Tweaks",
    "Widgets, share sheets and the app's other extensions load the tweaks as well.":
        "Widgets, deelvensters en de andere extensies van de app laden de tweaks ook.",

    // MARK: - Customize (custom .ipa)

    "%d of %d": "%d van %d",
    "%d system libraries aren't shown.": "%d systeembibliotheken worden niet getoond.",
    "A new identifier installs a separate copy of the app, with its own data, and takes one of your Apple ID's App IDs.":
        "Met een nieuwe ID wordt er een aparte kopie van de app geïnstalleerd, met eigen gegevens. Dat kost een van de App ID's van je Apple ID.",
    "A new name is written over the app's translated names as well, which the Home Screen shows first.":
        "Een nieuwe naam komt ook over de vertaalde namen van de app heen, die het beginscherm als eerste toont.",
    "Alternate icons": "Andere symbolen",
    "App features": "Appfuncties",
    "Appearance": "Weergave",
    "Change icon": "Wijzig symbool",
    "Choose from Files": "Kies uit Bestanden",
    "Choose from Photos": "Kies uit Foto's",
    "Couldn't change %@ before signing: %@": "Kan %@ niet aanpassen voor het ondertekenen: %@",
    "Couldn't save the changes": "Kan de wijzigingen niet bewaren",
    "Couldn't unpack %@ to change it: %@": "Kan %@ niet uitpakken om aan te passen: %@",
    "Customization": "Aanpassing",
    "Customize": "Pas aan",
    "Dark": "Donker",
    "Default": "Standaard",
    "Default (%@)": "Standaard (%@)",
    "Document browser": "Documentkiezer",
    "Existing dylibs": "Aanwezige dylibs",
    "Experiments": "Experimenten",
    "Frameworks": "Frameworks",
    "Frameworks & PlugIns": "Frameworks en plug-ins",
    "Game Mode": "Spelmodus",
    "General": "Algemeen",
    "Hidden": "Verborgen",
    "Identifier": "ID",
    "Install as it is": "Installeer ongewijzigd",
    "Lasts 7 days": "Werkt 7 dagen",
    "Lasts a year": "Werkt een jaar",
    "Light": "Licht",
    "Links meant for the app stop opening it.":
        "Links die voor de app bedoeld zijn, openen hem niet meer.",
    "Liquid Glass": "Liquid Glass",
    "Minimum iOS": "Minimale iOS-versie",
    "Modify": "Wijzig",
    "No Apple ID": "Geen Apple ID",
    "Off keeps the look from before iOS 26. On makes the app report the iOS 26 SDK, so iOS draws it with Liquid Glass; not every app copes.":
        "Met uit houdt de app het uiterlijk van voor iOS 26. Met aan meldt de app de SDK van iOS 26, zodat iOS hem met Liquid Glass tekent; niet elke app kan daartegen.",
    "PlugIns": "Plug-ins",
    "ProMotion (120 Hz)": "ProMotion (120 Hz)",
    "Properties": "Eigenschappen",
    "Removal": "Verwijderen",
    "Remove URL schemes": "Verwijder URL-schema's",
    "Rename translations too": "Wijzig ook de vertaalde namen",
    "Reset": "Herstel",
    "Show its files in Files": "Toon de bestanden in Bestanden",
    "SideInstaller can't read this IPA's app, so there's nothing to change. It can still try to install it as it is.":
        "SideInstaller kan de app in deze IPA niet lezen, dus er valt niets aan te passen. Je kunt nog wel proberen hem te installeren zoals hij is.",
    "Signing": "Ondertekenen",
    "Signing adds your team ID to the end, as with every app SideInstaller installs.":
        "Bij het ondertekenen komt je team-ID achteraan, zoals bij elke app die SideInstaller installeert.",
    "Signing adds your team ID, so it installs as %@.":
        "Bij het ondertekenen komt je team-ID erbij, dus de app wordt geïnstalleerd als %@.",
    "The app has no Info.plist to change.": "De app heeft geen Info.plist om aan te passen.",
    "The app loads nothing of its own.": "De app laadt niets van zichzelf.",
    "This app has no frameworks or extensions.": "Deze app heeft geen frameworks of extensies.",
    "Turn one off and the app stops loading it: that's how to take out a tweak injected into it. Turning off one the app needs keeps it from opening.":
        "Zet er een uit en de app laadt die niet meer. Zo haal je een tweak weg die erin is gezet. Zet je er een uit die de app nodig heeft, dan opent de app niet meer.",
    "Turn one off to leave it out of the app. Widgets, share sheets and other extensions can go without harm; an app won't open without a framework it needs.":
        "Zet er een uit om die uit de app te laten. Widgets, deelvensters en andere extensies kun je rustig weglaten, maar een app opent niet zonder een framework dat hij nodig heeft.",
    "Unknown": "Onbekend",
    "Use the app's own icon": "Gebruik het symbool van de app",
    "Use the app's own: %@": "Gebruik die van de app: %@",
    "iPad full screen": "Volledig scherm op iPad",

    // MARK: - Signing with an imported certificate

    "Development": "Ontwikkeling",
    "Ad Hoc": "Ad hoc",
    "Enterprise": "Zakelijk",
    "This provisioning profile wasn't made for this certificate. Use the profile that lists it.":
        "Dit provisioningprofiel hoort niet bij dit certificaat. Gebruik het profiel waar het certificaat in staat.",
    "This is an App Store profile: iOS takes apps signed with it only from the App Store or TestFlight. Use a development, ad hoc or enterprise profile.":
        "Dit is een App Store-profiel: iOS accepteert apps die ermee zijn ondertekend alleen uit de App Store of TestFlight. Gebruik een profiel voor ontwikkeling, ad hoc of zakelijk gebruik.",
    "This provisioning profile isn't for iOS.": "Dit provisioningprofiel is niet voor iOS.",
    "This provisioning profile has expired.": "Dit provisioningprofiel is verlopen.",
    "This certificate has expired.": "Dit certificaat is verlopen.",
    "SideInstaller can't tell who issued this certificate, so iOS wouldn't trust apps signed with it. Export the .p12 again with its issuer included.":
        "SideInstaller kan niet zien wie dit certificaat heeft uitgegeven, dus iOS zou apps die ermee zijn ondertekend niet vertrouwen. Exporteer de .p12 opnieuw, met de uitgever erbij.",
    "That password doesn't open the .p12 file.": "Dat wachtwoord opent het .p12-bestand niet.",
    "Couldn't read the files: %@": "Kan de bestanden niet lezen: %@",
    "Couldn't save the certificate: %@": "Kan het certificaat niet bewaren: %@",
    "The certificate “%@” can't be read anymore. Import it again under Settings › Signing.":
        "Het certificaat “%@” kan niet meer worden gelezen. Importeer het opnieuw in Instellingen › Ondertekenen.",
    "Import Certificate": "Importeer certificaat",
    "Remove this certificate?": "Dit certificaat verwijderen?",
    "“%@” and its provisioning profile will be deleted from this iPhone. Apps already signed with it keep working until it runs out.":
        "“%@” en het bijbehorende provisioningprofiel worden van deze iPhone verwijderd. Apps die er al mee zijn ondertekend, blijven werken tot het verloopt.",
    "Apple ID": "Apple ID",
    "This iPhone isn't in its provisioning profile.":
        "Deze iPhone staat niet in het provisioningprofiel.",
    "Until %@": "Tot %@",
    "Certificate": "Certificaat",
    "Provisioning profile": "Provisioningprofiel",
    "Choose Files": "Kies bestanden",
    "The .p12's password, if it has one. It's kept in this iPhone's keychain.":
        "Het wachtwoord van de .p12, als die er een heeft. Het wordt in de sleutelhanger van deze iPhone bewaard.",
    "Use your certificate": "Gebruik je certificaat",
    "The saved password no longer opens your certificate. Import it again under Settings › Signing.":
        "Het bewaarde wachtwoord opent je certificaat niet meer. Importeer het opnieuw in Instellingen › Ondertekenen.",
    "Your provisioning profile “%@” doesn't list this iPhone (%@). Add the iPhone to it in your developer account, then download the profile again and import it under Settings › Signing.":
        "Je provisioningprofiel “%@” bevat deze iPhone niet (%@). Voeg de iPhone toe in je ontwikkelaarsaccount, download het profiel opnieuw en importeer het in Instellingen › Ondertekenen.",
    "“%@” has run out. Import a new certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "“%@” is verlopen. Importeer een nieuw certificaat en profiel in Instellingen › Ondertekenen, of kies daar je Apple ID.",
    "SideStore can't be signed with your certificate: its profile has no SideStore app group, and SideStore won't start without one. Pick your Apple ID under Settings › Signing, then install SideStore again.":
        "SideStore kan niet met je certificaat worden ondertekend: het profiel heeft geen appgroep voor SideStore, en zonder start SideStore niet. Kies je Apple ID in Instellingen › Ondertekenen en installeer SideStore opnieuw.",
    "Couldn't import the certificate from that link: %@":
        "Kan het certificaat uit die link niet importeren: %@",
    "Its signing lasts until %@, when your certificate or profile runs out.":
        "De ondertekening werkt tot %@; dan verloopt je certificaat of profiel.",
    "Tap “%@” under “Enterprise App”, then tap Trust.":
        "Tik op “%@” onder “Zakelijke app” en tik dan op Vertrouw.",
    "Next: set up %@": "Nu: stel %@ in",
    "Signs with your certificate “%@”": "Ondertekent met je certificaat “%@”",
    "A link sent SideInstaller a certificate and its provisioning profile. Only import them if you asked for them: Install and refreshes will sign with them in place of your Apple ID. You can switch back under Settings › Signing.":
        "Via een link heeft SideInstaller een certificaat met provisioningprofiel gekregen. Importeer ze alleen als je erom hebt gevraagd: bij installeren en vernieuwen wordt er dan mee ondertekend in plaats van met je Apple ID. Terugschakelen kan in Instellingen › Ondertekenen.",
    "Refreshed.": "Vernieuwd.",
    "Signed with your certificate, it installs as %@.":
        "Met je certificaat ondertekend wordt de app geïnstalleerd als %@.",
    "A new identifier installs a separate copy of the app, with its own data.":
        "Met een nieuwe ID wordt er een aparte kopie van de app geïnstalleerd, met eigen gegevens.",
    "That link was meant to carry a certificate and its provisioning profile, but what it holds can't be read.":
        "Die link had een certificaat met provisioningprofiel moeten bevatten, maar de inhoud kan niet worden gelezen.",
    "Couldn't get your certificate from sideinstaller.net: %@":
        "Kan je certificaat niet ophalen van sideinstaller.net: %@",
    "Couldn't reach sideinstaller.net: %@": "Kan sideinstaller.net niet bereiken: %@",
    "Downloading your certificate from sideinstaller.net…":
        "Je certificaat downloaden van sideinstaller.net…",
    "Getting your certificate": "Je certificaat ophalen",
    "Pick the .p12 and the .mobileprovision, together or one at a time, or the .zip they came in.":
        "Kies de .p12 en de .mobileprovision, samen of een voor een, of de .zip waar ze in zaten.",
    "That .zip doesn't hold a .p12 and a .mobileprovision.":
        "Die .zip bevat geen .p12 en .mobileprovision.",
    "That link was meant to bring your certificate from sideinstaller.net, but its order number can't be read.":
        "Die link had je certificaat van sideinstaller.net moeten brengen, maar het bestelnummer kan niet worden gelezen.",
    "There's no order at that link. Open it again from the email Stripe sent you.":
        "Achter die link zit geen bestelling. Open hem opnieuw vanuit de e-mail die Stripe je heeft gestuurd.",
    "This order couldn't be finished. You'll get the certificate or a full refund: ask on the Discord with the email you paid with.":
        "Deze bestelling kon niet worden afgerond. Je krijgt het certificaat of je geld helemaal terug: vraag erom op Discord met het e-mailadres waarmee je hebt betaald.",
    "This order has no certificate to download yet.":
        "Deze bestelling heeft nog geen certificaat om te downloaden.",
    "This order hasn't been paid for, so it has no certificate.":
        "Deze bestelling is niet betaald en heeft dus geen certificaat.",
    "This order was refunded, so it has no certificate.":
        "Deze bestelling is terugbetaald en heeft dus geen certificaat.",
    "This order's payment is disputed, so its certificate can't be downloaded.":
        "De betaling van deze bestelling wordt betwist, dus het certificaat kan niet worden gedownload.",
    "Use your sideinstaller.net certificate?": "Je certificaat van sideinstaller.net gebruiken?",
    "Your certificate from sideinstaller.net is ready. Once it's imported, Install and refreshes sign with it in place of your Apple ID. You can switch back under Settings › Signing.":
        "Je certificaat van sideinstaller.net staat klaar. Zodra het is geïmporteerd, wordt er bij installeren en vernieuwen mee ondertekend in plaats van met je Apple ID. Terugschakelen kan in Instellingen › Ondertekenen.",
    "Your certificate is still being made. Open the link again in a minute.":
        "Je certificaat wordt nog gemaakt. Open de link over een minuut opnieuw.",
    "sideinstaller.net couldn't hand over the certificate just now. Try again in a few minutes.":
        "sideinstaller.net kon het certificaat nu niet geven. Probeer het over een paar minuten opnieuw.",

    // MARK: - Re-signing SideInstaller itself
    "Copy SideInstaller": "Kopieer SideInstaller",
    "Couldn't remove the old copy: %@. Delete it from the Home Screen instead.":
        "Kan de oude kopie niet verwijderen: %@. Verwijder die via het beginscherm.",
    "Couldn't take in the certificate the old SideInstaller handed over: %@. Import it under Settings › Signing.":
        "Kan het certificaat dat de oude SideInstaller heeft doorgegeven niet overnemen: %@. Importeer het in Instellingen › Ondertekenen.",
    "First trust it: open Settings › General › VPN & Device Management, tap “%@” under “Enterprise App”, then tap Trust.":
        "Vertrouw hem eerst: open Instellingen › Algemeen › VPN en apparaatbeheer, tik op “%@” onder “Zakelijke app” en tik dan op Vertrouw.",
    "Hand over your certificate": "Geef je certificaat door",
    "Install the new SideInstaller": "Installeer de nieuwe SideInstaller",
    "It already has your certificate and pairing file, and offers to remove this copy, which stops opening in a few days.":
        "Hij heeft je certificaat en koppelbestand al en biedt aan om deze kopie te verwijderen, die over een paar dagen niet meer opent.",
    "It's signed with a free Apple ID's 7-day certificate. Re-sign it with “%@” and it lasts until %@. It installs as a new copy, with your certificate and pairing file.":
        "SideInstaller is ondertekend met het 7-dagencertificaat van een gratis Apple ID. Onderteken het opnieuw met “%@”, dan werkt het tot %@. Het wordt als nieuwe kopie geïnstalleerd, met je certificaat en koppelbestand.",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy, on a free Apple ID's 7 days, can go: removing it deletes its data too.":
        "Hij is tot %2$@ ondertekend met “%1$@” en heeft je certificaat en koppelbestand. De oude kopie, met de 7 dagen van een gratis Apple ID, kan weg. Als je die verwijdert, gaan ook de gegevens ervan weg.",
    "Keep it for now": "Houd hem voorlopig",
    "Next: switch to the new SideInstaller": "Nu: stap over op de nieuwe SideInstaller",
    "Open the new SideInstaller. Both copies are on your Home Screen now: the new one is on its last page, or in the App Library.":
        "Open de nieuwe SideInstaller. Beide kopieën staan nu op je beginscherm: de nieuwe staat op de laatste pagina of in de appbibliotheek.",
    "Re-sign SideInstaller": "Onderteken SideInstaller opnieuw",
    "Re-sign again": "Onderteken nog eens",
    "Re-signing SideInstaller": "SideInstaller opnieuw ondertekenen",
    "Remove the old copy": "Verwijder de oude kopie",
    "SideInstaller needs a pairing file to remove the old copy. Import one, or delete the old copy from the Home Screen.":
        "SideInstaller heeft een koppelbestand nodig om de oude kopie te verwijderen. Importeer er een, of verwijder de oude kopie via het beginscherm.",
    "SideInstaller stops opening in %d days": "SideInstaller opent over %d dagen niet meer",
    "SideInstaller stops opening tomorrow": "SideInstaller opent vanaf morgen niet meer",
    "Switch to the new SideInstaller": "Stap over op de nieuwe SideInstaller",
    "The SideInstaller signed with “%@” is installed beside this one. Open it: it's on your Home Screen's last page, or in the App Library, and offers to remove this copy.":
        "De SideInstaller die met “%@” is ondertekend, staat naast deze. Open hem: hij staat op de laatste pagina van je beginscherm of in de appbibliotheek, en biedt aan om deze kopie te verwijderen.",
    "This is your new SideInstaller": "Dit is je nieuwe SideInstaller",
    "Sign it with your certificate": "Onderteken met je certificaat",
    "Unpack the new version": "Pak de nieuwe versie uit",
    "It already has your certificate and pairing file, and offers to remove this copy.":
        "Hij heeft je certificaat en koppelbestand al en biedt aan om deze kopie te verwijderen.",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy can go: removing it deletes its data too.":
        "Hij is tot %2$@ ondertekend met “%1$@” en heeft je certificaat en koppelbestand. De oude kopie kan weg. Als je die verwijdert, gaan ook de gegevens ervan weg.",
    // Certificates › Import Certificate (a .p12 from another device)
    "Exported this Apple ID's certificate on another iPhone or iPad? Import the .p12 file and SideInstaller signs with it here too, so on a free Apple ID neither device has to revoke the other's.":
        "Heb je het certificaat van dit Apple ID op een andere iPhone of iPad geëxporteerd? Importeer het .p12-bestand, dan ondertekent SideInstaller er hier ook mee, zodat met een gratis Apple ID geen van beide apparaten dat van het andere hoeft in te trekken.",
    "The password chosen when the certificate was exported. Leave it empty if there was none.":
        "Het wachtwoord dat is gekozen toen het certificaat werd geëxporteerd. Laat het leeg als er geen was.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed.":
        "Dat certificaat hoort niet bij dit Apple ID: het is ingetrokken of het is van een ander Apple ID. Er is niets gewijzigd.",
    "That file couldn't be opened: the password is wrong, or it isn't a .p12 certificate. Nothing was changed.":
        "Dat bestand kan niet worden geopend: het wachtwoord klopt niet of het is geen .p12-certificaat. Er is niets gewijzigd.",
    "Choose File": "Kies bestand",
    "Check for loopback even without a VPN": "Ook zonder VPN controleren op loopback",
    "Traffic goes through your local network. Enable this only on a network you control. Networks with the same interface and subnet share this setting.":
        "Het verkeer loopt via je lokale netwerk. Zet dit alleen aan op een netwerk dat je zelf beheert. Netwerken met dezelfde interface en hetzelfde subnet delen deze instelling.",
    "Pause to switch VPNs": "Pauzeer om van VPN te wisselen",
    "Switch to your VPN": "Schakel over naar je VPN",
    "SideInstaller has what it needs from this iPhone for now. Next it signs in to Apple, downloads the app and has Apple sign it.":
        "SideInstaller heeft voorlopig wat het van deze iPhone nodig heeft. Nu logt het in bij Apple, downloadt het de app en laat het Apple de app ondertekenen.",
    "Turn on the VPN you reach Apple with. iOS turns Loopback off by itself.":
        "Zet de VPN aan waarmee je Apple bereikt. iOS zet Loopback zelf uit.",
    "Come back here and tap Continue.": "Kom hier terug en tik op Ga door.",
    "Come back here and tap Continue. SideInstaller asks for Loopback again when it's time to install.":
        "Kom hier terug en tik op Ga door. SideInstaller vraagt weer om Loopback als het tijd is om te installeren.",
    "Turn on your own VPN, then open SideInstaller and tap Continue.":
        "Zet je eigen VPN aan, open SideInstaller en tik op Ga door.",

    // MARK: - Settings › Anisette Server › Client config

    "That isn't an anisette client config. SideStore, siboot and SideInstaller export one as a .json file.":
        "Dat is geen clientconfiguratie voor anisette. SideStore, siboot en SideInstaller exporteren er een als .json-bestand.",
    "no anisette servers configured": "geen anisette-servers ingesteld",
    "The anisette server didn't say: %@": "De anisette-server gaf dit niet door: %@",
    "Client": "Client",
    "Client info": "Clientgegevens",
    "User agent": "User agent",
    "Device ID": "Apparaat-ID",
    "Made by SideInstaller": "Gemaakt door SideInstaller",
    "Local user ID": "Lokale gebruikers-ID",
    "Serial number": "Serienummer",
    "Not sent": "Niet verstuurd",
    "The server's": "Die van de server",
    "Routing info": "Routeringsgegevens",
    "Locale and Xcode": "Taalregio en Xcode",
    "Locale": "Taalregio",
    "Time zone": "Tijdzone",
    "Xcode version": "Xcode-versie",
    "Client config": "Clientconfiguratie",
    "Reset the client config?": "De clientconfiguratie herstellen?",
    "SideInstaller goes back to its own values.":
        "SideInstaller gaat terug naar zijn eigen waarden.",
    "Use the server's": "Gebruik die van de server",
    "What SideInstaller tells Apple about the device it signs in from. An empty field is SideInstaller's own value; with others, Apple may refuse the sign-in. The file is the one SideStore and siboot use.":
        "Wat SideInstaller aan Apple vertelt over het apparaat waarmee het inlogt. Bij een leeg veld geldt de eigen waarde van SideInstaller; met andere waarden kan Apple het inloggen weigeren. Het bestand is hetzelfde als dat van SideStore en siboot.",
    "Apple refuses “<macOS;…>”. Write “<Mac OS X;…>”.":
        "Apple weigert “<macOS;…>”. Schrijf “<Mac OS X;…>”.",
    "Discard changes": "Gooi wijzigingen weg",
    "The client config can't be changed while an app is being installed or refreshed.":
        "De clientconfiguratie kan niet worden gewijzigd terwijl er een app wordt geïnstalleerd of vernieuwd.",
    "%@ can't be that: only plain letters, digits and signs, on one line.":
        "Dit kan niet voor %@: alleen gewone letters, cijfers en tekens, op één regel.",
    "Saved. Apple takes this for another device, so SideInstaller signs in again and may ask you for a code.":
        "Bewaard. Apple ziet dit als een ander apparaat, dus SideInstaller logt opnieuw in en kan je om een code vragen.",
    "Saved.": "Bewaard.",
    "That's what %@ says. Save to use it.": "Dat is wat %@ zegt. Bewaar het om het te gebruiken.",
    "Read %@. Save to use it.": "%@ is gelezen. Bewaar het om het te gebruiken.",

    // MARK: - Developer portal

    "Deleting %d of %d": "%d van %d verwijderen",
    "Apple kept %d of %d: %@": "Apple heeft %d van %d gehouden: %@",
    "Saved. %@ gets its app groups once it's signed and installed again.":
        "Bewaard. %@ krijgt de appgroepen zodra de app opnieuw is ondertekend en geïnstalleerd.",
    "Apple sent no provisioning profile.": "Apple heeft geen provisioningprofiel gestuurd.",
    "Developer portal": "Ontwikkelaarsportaal",
    "Load": "Laad",
    "Refused": "Geweigerd",
    "App IDs": "App ID's",
    "Provisioning profiles": "Provisioningprofielen",
    "App groups": "Appgroepen",
    "Devices": "Apparaten",
    "Search by name or identifier": "Zoek op naam of ID",
    "Apple refused this list: %@": "Apple weigerde deze lijst: %@",
    "Delete all": "Verwijder alles",
    "Each app signed for your team has one, by its bundle ID.":
        "Elke app die voor je team is ondertekend heeft er een, op basis van de bundel-ID.",
    "A free Apple ID gets 10 in 7 days, and each expires after 7 days.":
        "Een gratis Apple ID krijgt er 10 per 7 dagen, en elk verloopt na 7 dagen.",
    "%d left now.": "Nog %d over.",
    "What lets an app run on your team's devices. SideInstaller gets the one an app needs as it installs or refreshes it.":
        "Hiermee kan een app op de apparaten van je team werken. SideInstaller haalt het profiel op dat een app nodig heeft bij het installeren of vernieuwen.",
    "Apps in the same group share files. Which ones an app may use is set on its App ID.":
        "Apps in dezelfde groep delen bestanden. Welke groepen een app mag gebruiken, stel je in bij het App ID.",
    "Apps signed for your team run on these.":
        "Hierop werken apps die voor je team zijn ondertekend.",
    "Register an App ID": "Registreer een App ID",
    "Add an app group": "Voeg een appgroep toe",
    "Register a device": "Registreer een apparaat",
    "Nothing here yet.": "Nog niets hier.",
    "Save the file": "Bewaar het bestand",
    "Copy the identifier": "Kopieer de ID",
    "Disabled": "Uitgeschakeld",
    "Copy the UDID": "Kopieer de UDID",
    "Options": "Opties",
    "Delete this App ID?": "Dit App ID verwijderen?",
    "Delete this profile?": "Dit profiel verwijderen?",
    "Delete all %d profiles?": "Alle %d profielen verwijderen?",
    "Delete this app group?": "Deze appgroep verwijderen?",
    "Remove this device?": "Dit apparaat verwijderen?",
    "Its provisioning profiles go with it.": "De provisioningprofielen ervan verdwijnen mee.",
    "It doesn't give back one of your 10: “%@” stays taken until %@, and an app that uses it can't be refreshed until then.":
        "Je krijgt er geen van je 10 mee terug: “%@” blijft bezet tot %@, en een app die het gebruikt kan tot dan niet worden vernieuwd.",
    "“%@” goes from Apple's portal. Installed apps keep opening until they expire.":
        "“%@” verdwijnt uit het portaal van Apple. Geïnstalleerde apps blijven openen tot ze verlopen.",
    "Those made by hand too. Installed apps keep opening until they expire, and Apple makes a new profile at the next install or refresh.":
        "Ook de profielen die met de hand zijn gemaakt. Geïnstalleerde apps blijven openen tot ze verlopen, en Apple maakt een nieuw profiel bij de volgende installatie of vernieuwing.",
    "Apps that share files through “%@” can't once they're signed again.":
        "Apps die bestanden delen via “%@” kunnen dat niet meer zodra ze opnieuw zijn ondertekend.",
    "Profiles made for “%@” stop counting for it. Apple may keep it in the list as disabled, and on a paid team it still takes its place this membership year.":
        "Profielen die voor “%@” zijn gemaakt, gelden er niet meer voor. Apple kan het als uitgeschakeld in de lijst laten staan, en bij een betaald team houdt het dit lidmaatschapsjaar zijn plek bezet.",
    "Kind": "Soort",
    "iPhone, iPad or Apple Watch": "iPhone, iPad of Apple Watch",
    "The bundle ID the app is signed with.": "De bundel-ID waarmee de app is ondertekend.",
    "The identifier apps use for the group. It starts with “group.”.":
        "De ID die apps voor de groep gebruiken. Die begint met “group.”.",
    "The device's UDID, as a computer shows it in Finder or iTunes.":
        "De UDID van het apparaat, zoals een computer die in Finder of iTunes toont.",
    "A bundle ID looks like com.example.app: letters, digits, dots and hyphens.":
        "Een bundel-ID ziet eruit als com.example.app: letters, cijfers, punten en streepjes.",
    "An app group's identifier starts with “group.”, like group.com.example.app.":
        "De ID van een appgroep begint met “group.”, zoals group.com.example.app.",
    "That isn't a UDID: 40 letters and digits, or 8, a hyphen and 16.":
        "Dat is geen UDID: 40 letters en cijfers, of 8, een streepje en 16.",
    "Bundle ID": "Bundel-ID",
    "Expires": "Verloopt",
    "Save profile": "Bewaar profiel",
    "None on.": "Geen aan.",
    "Add capabilities": "Voeg mogelijkheden toe",
    "It has app groups on. Apple tells which only in its profile.":
        "Appgroepen staan aan. Apple vertelt alleen in het profiel welke.",
    "Read its app groups": "Lees de appgroepen",
    "Your team's app groups aren't loaded.": "De appgroepen van je team zijn niet geladen.",
    "Your team has no app groups yet. Add one under App groups.":
        "Je team heeft nog geen appgroepen. Voeg er een toe onder Appgroepen.",
    "Saving puts these in place of the ones it has.":
        "Als je bewaart, komen deze in de plaats van de huidige.",

    // MARK: - Client config and the daily refresh

    "You set the client config by hand, and Apple may not take it. Reset it in Settings › Anisette Server › Client config.":
        "Je hebt de clientconfiguratie zelf ingesteld, en misschien accepteert Apple die niet. Herstel die in Instellingen › Anisette-server › Clientconfiguratie.",
    "Refresh every day": "Vernieuw elke dag",
    "In the Shortcuts app, make a new shortcut.": "Maak een nieuwe opdracht in de app Opdrachten.",
    "Add “Set VPN”, and have it connect to Loopback.":
        "Voeg “Stel VPN in” toe en laat die verbinding maken met Loopback.",
    "Add SideInstaller's “Refresh All Apps”, then “Show Notification” with its result.":
        "Voeg “Refresh All Apps” van SideInstaller toe, en daarna “Toon melding” met het resultaat ervan.",
    "Under Automation, add “Time of Day”: Daily and Run Immediately. Then pick the shortcut.":
        "Voeg onder Automatisering “Tijdstip” toe: Dagelijks en Voer direct uit. Kies dan de opdracht.",
    "Open Shortcuts": "Open Opdrachten",

    // MARK: - JIT in LiveContainer, and from Shortcuts

    "LiveContainer doesn't have %@ any more, or hides or locks it. Load the apps again.":
        "LiveContainer heeft %@ niet meer, of heeft de app verborgen of vergrendeld. Laad de apps opnieuw.",
    "%@ isn't on this iPhone, or isn't signed so that a debugger can attach to it.":
        "%@ staat niet op deze iPhone, of is niet zo ondertekend dat een debugger zich eraan kan koppelen.",
    "%@ quit before JIT was on.": "%@ stopte voordat JIT aanstond.",
    "JIT is on for %@ already. Quit it, then try again.":
        "JIT staat al aan voor %@. Sluit de app en probeer het opnieuw.",
    "JIT is being turned on for another app. Try again when it's done.":
        "JIT wordt voor een andere app aangezet. Probeer het opnieuw als dat klaar is.",
    "In LiveContainer": "In LiveContainer",
    "LiveContainer's apps couldn't be read: %@": "Kan de apps van LiveContainer niet lezen: %@",
    "No apps to list. Hidden and locked apps, and those LiveContainer shares with its copies, aren't shown.":
        "Geen apps om te tonen. Verborgen en vergrendelde apps, en apps die LiveContainer met zijn kopieën deelt, staan hier niet.",
    "Each opens straight in LiveContainer, with JIT on.":
        "Elke app opent meteen in LiveContainer, met JIT aan.",

    // MARK: - My apps and Settings

    "Refresh them every day with Shortcuts": "Vernieuw ze elke dag met Opdrachten",
    "Set by hand": "Zelf ingesteld",

    // MARK: - Sources: beta builds and screenshots

    "This is a build from before a release, so it may be unstable. It's installed over the copy on this iPhone, which keeps its data.":
        "Dit is een build van voor een release en kan dus instabiel zijn. De app wordt over de kopie op deze iPhone heen geïnstalleerd, die de gegevens houdt.",
    "Beta builds": "Bètabuilds",
    "Builds from before a release. They may be unstable.":
        "Builds van voor een release. Ze kunnen instabiel zijn.",
    "Screenshots": "Schermafbeeldingen",

    // MARK: - App IDs: taking over a free one, and one for each extension

    "Use one that's free": "Gebruik een vrij App ID",
    "Or use one that's free": "Of gebruik een vrij App ID",
    "These App IDs belong to apps that are gone. The app you pick one for is installed under its bundle ID, and its updates and refreshes keep it.":
        "Deze App ID's horen bij apps die weg zijn. De app waarvoor je er een kiest, wordt onder die bundel-ID geïnstalleerd en houdt die bij het bijwerken en vernieuwen.",
    "Its extensions get an App ID each, so signing registers %d. Each counts for 7 days.":
        "De extensies krijgen elk een App ID, dus bij het ondertekenen worden er %d geregistreerd. Elk telt 7 dagen mee.",
    "An App ID for each extension": "Een App ID voor elke extensie",
    "An App ID for its extension takes one more of yours. Only for an app that's refused without it.":
        "Een App ID voor de extensie kost je er nog een. Alleen voor een app die zonder wordt geweigerd.",
    "An App ID for each extension takes %d more of yours. Only for an app that's refused without them.":
        "Een App ID voor elke extensie kost je er nog %d. Alleen voor een app die zonder wordt geweigerd.",
    "Used by %@": "Gebruikt door %@",
    "Free: no app uses it": "Vrij: geen enkele app gebruikt het",
    "Used by": "Gebruikt door",
    "No app on this iPhone": "Geen app op deze iPhone",
    "%@ has an extension signed with the app's own profile, and it was refused that way.":
        "%@ heeft een extensie die met het profiel van de app zelf is ondertekend, en is zo geweigerd.",
    "%@ has %d extensions signed with the app's own profile, and it was refused that way.":
        "%@ heeft %d extensies die met het profiel van de app zelf zijn ondertekend, en is zo geweigerd.",
    "Its extensions were refused": "De extensies zijn geweigerd",
    "With an App ID of its own it may work: that takes one more of your App IDs. Or leave it out under Customize.":
        "Met een eigen App ID werkt de extensie misschien wel: dat kost je er nog een. Of laat haar weg onder Pas aan.",
    "With an App ID each they may work: that takes %d more of your App IDs. Or leave extensions out under Customize.":
        "Met elk een App ID werken ze misschien wel: dat kost je er nog %d. Of laat extensies weg onder Pas aan.",
    "Give each an App ID": "Geef elk een App ID",

    // MARK: - Deleting an app, signing it again and updating all

    "An install is already running. Wait for it to finish, then update.":
        "Er loopt al een installatie. Wacht tot die klaar is en werk daarna bij.",
    "An install is already running. Wait for it to finish, then delete the app.":
        "Er loopt al een installatie. Wacht tot die klaar is en verwijder daarna de app.",
    "Nothing was updated.": "Er is niets bijgewerkt.",
    "Downloading %@": "%@ downloaden",
    "Updating %@": "%@ bijwerken",
    "Updated %d of %d apps.": "%d van %d apps bijgewerkt.",
    "Updated %@.": "%@ is bijgewerkt.",
    "The app and its data are deleted from this iPhone.":
        "De app en de gegevens ervan worden van deze iPhone verwijderd.",
    "Your apps are being refreshed. Wait for that to finish, then try again.":
        "Je apps worden vernieuwd. Wacht tot dat klaar is en probeer het opnieuw.",
    "What the source has for %@ isn't an IPA.": "Wat de bron voor %@ heeft, is geen IPA.",
    "The source has another app there now (%@).": "De bron heeft daar nu een andere app (%@).",
    "SideInstaller doesn't have its IPA any more.": "SideInstaller heeft de IPA ervan niet meer.",
    "Update %@?": "%@ bijwerken?",
    "Update %d apps?": "%d apps bijwerken?",
    "Update all": "Werk alles bij",
    "They're downloaded from their sources, signed and installed over the copies on this iPhone, which keep their data.":
        "Ze worden uit hun bronnen gedownload, ondertekend en over de kopieën op deze iPhone heen geïnstalleerd, die hun gegevens houden.",

    // MARK: - Apple Watch

    "Tap Trust on your Apple Watch": "Tik op Vertrouw op je Apple Watch",
    "Installing on your Apple Watch": "Installeren op je Apple Watch",
    "Not on the Watch yet": "Nog niet op de Watch",
    "Your Apple Watch asks whether to trust SideInstaller, this one time. Keep it unlocked and close to your iPhone.":
        "Je Apple Watch vraagt alleen deze keer of je SideInstaller vertrouwt. Houd de Watch ontgrendeld en dicht bij je iPhone.",
    "Skip the Apple Watch app": "Sla de Apple Watch-app over",
    "Install on Apple Watch": "Installeer op Apple Watch",
    "Its Apple Watch app goes to the Watch paired with this iPhone, and needs App IDs of its own.":
        "De Apple Watch-app gaat naar de Watch die met deze iPhone is gekoppeld en heeft eigen App ID's nodig.",
    "Install its Apple Watch app": "Installeer de Apple Watch-app",
    "Its Apple Watch app was left out: no paired Apple Watch was found.":
        "De Apple Watch-app is weggelaten: er is geen gekoppelde Apple Watch gevonden.",
    "Its Apple Watch app doesn't run on this Watch.":
        "De Apple Watch-app werkt niet op deze Watch.",
    "Its Apple Watch app wasn't installed. Unlock the Watch, keep it close and refresh the app to try again.":
        "De Apple Watch-app is niet geïnstalleerd. Ontgrendel de Watch, houd hem dichtbij en vernieuw de app om het opnieuw te proberen.",
    "Its Apple Watch app wasn't refreshed: %@": "De Apple Watch-app is niet vernieuwd: %@",

    // MARK: - Apple TV

    "That Apple TV isn't paired any more.": "Die Apple TV is niet meer gekoppeld.",
    "Join Wi-Fi first: the Apple TV has to be on the same network as this iPhone.":
        "Maak eerst verbinding met wifi: de Apple TV moet op hetzelfde netwerk zitten als deze iPhone.",
    "Connecting to %@": "Verbinden met %@",
    "%@ no longer accepts SideInstaller's pairing. Pair it again.":
        "%@ accepteert de koppeling van SideInstaller niet meer. Koppel opnieuw.",
    "%@ doesn't answer. Turn it on, on the same Wi-Fi as this iPhone, then try again.":
        "%@ antwoordt niet. Zet het apparaat aan, op hetzelfde wifinetwerk als deze iPhone, en probeer het opnieuw.",
    "Looking for an Apple TV": "Apple TV zoeken",
    "SideInstaller found no Apple TV that's ready to pair. On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices and stay on that page, then try again. If it's open already, check that Local Network is on for SideInstaller in this iPhone's Settings.":
        "SideInstaller heeft geen Apple TV gevonden die klaar is om te koppelen. Open op de Apple TV Instellingen › Afstandsbedieningen en apparaten › Remote-app en apparaten, blijf op die pagina en probeer het opnieuw. Staat die pagina al open, controleer dan of Lokaal netwerk voor SideInstaller aanstaat in Instellingen op deze iPhone.",
    "Paired with %@, but it doesn't answer yet. Try to install an app in a moment.":
        "Gekoppeld met %@, maar er komt nog geen antwoord. Probeer zo dadelijk een app te installeren.",
    "The Apple TV wants a pause after so many tries. Pair again in %d seconds.":
        "De Apple TV wil even pauze na zoveel pogingen. Koppel over %d seconden opnieuw.",
    "The Apple TV didn't finish pairing. Open its Remote App and Devices page again, then try again.":
        "De Apple TV heeft het koppelen niet afgemaakt. Open daar opnieuw de pagina Remote-app en apparaten en probeer het nog eens.",
    "That wasn't the code. Open the Remote App and Devices page on the Apple TV again, then try again.":
        "Dat was niet de code. Open op de Apple TV opnieuw de pagina Remote-app en apparaten en probeer het nog eens.",
    "Paired with %@.": "Gekoppeld met %@.",
    "Turn on Developer Mode there too: Settings › Privacy & Security › Developer Mode.":
        "Zet ook daar de ontwikkelaarsmodus aan: Instellingen › Privacy en beveiliging › Ontwikkelaarsmodus.",
    "Signing %@": "%@ ondertekenen",
    "This Apple TV already has three apps signed with a free Apple ID, the most tvOS allows, counting expired ones. Delete one of them, then try again.":
        "Op deze Apple TV staan al drie apps die met een gratis Apple ID zijn ondertekend. Meer staat tvOS niet toe, verlopen apps meegeteld. Verwijder er een en probeer het opnieuw.",
    "%@ isn't an Apple TV app.": "%@ is geen Apple TV-app.",
    "SideInstaller can't read that IPA any more. Import it again.":
        "SideInstaller kan die IPA niet meer lezen. Importeer hem opnieuw.",
    "%@ needs tvOS %@ or later, and this Apple TV runs tvOS %@.":
        "%@ heeft tvOS %@ of nieuwer nodig, en op deze Apple TV staat tvOS %@.",
    "Signing in to Apple": "Inloggen bij Apple",
    "%@ is on %@.": "%@ staat op %@.",
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Import it and install it again.":
        "%@ moet deze keer opnieuw worden ondertekend, en SideInstaller heeft de IPA niet waarmee de app is geïnstalleerd. Importeer die en installeer de app opnieuw.",
    "SideInstaller hasn't installed an app on an Apple TV yet, so there's nothing to refresh.":
        "SideInstaller heeft nog geen app op een Apple TV geïnstalleerd, dus er is niets te vernieuwen.",
    "Deleting %@": "%@ verwijderen",
    "Forget %@?": "%@ vergeten?",
    "Forget": "Vergeet",
    "To install apps there again, pair it again.":
        "Koppel opnieuw om er weer apps op te installeren.",
    "SideInstaller can't refresh its apps any more: each stops opening once its days run out.":
        "SideInstaller kan de apps erop dan niet meer vernieuwen: elke app opent niet meer als zijn dagen om zijn.",
    "Stopping after this step": "Stopt na deze stap",
    "That wasn't the code. Type the new one the Apple TV shows.":
        "Dat was niet de code. Typ de nieuwe die de Apple TV toont.",
    "Type the code the Apple TV shows.": "Typ de code die de Apple TV toont.",
    "Code": "Code",
    "Pair": "Koppel",
    "Which Apple TV?": "Welke Apple TV?",
    "Pair another Apple TV": "Koppel nog een Apple TV",
    "Pair your Apple TV": "Koppel je Apple TV",
    "Connect the Apple TV and this iPhone to the same network.":
        "Verbind de Apple TV en deze iPhone met hetzelfde netwerk.",
    "On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices, and stay on that page.":
        "Open op de Apple TV Instellingen › Afstandsbedieningen en apparaten › Remote-app en apparaten, en blijf op die pagina.",
    "Tap Pair here, then type the code the Apple TV shows.":
        "Tik hier op Koppel en typ de code die de Apple TV toont.",
    "Apps made for Apple TV are signed with your Apple ID, as on this iPhone, and last 7 days on a free one.":
        "Apps voor Apple TV worden met je Apple ID ondertekend, net als op deze iPhone, en werken 7 dagen met een gratis Apple ID.",
    "SideInstaller hasn't put an app there yet.": "SideInstaller heeft er nog geen app op gezet.",
    "Install an app": "Installeer een app",
    "Install on %@": "Installeer op %@",
    "Only apps made for Apple TV (tvOS) run there. They use your Apple ID's App IDs, too.":
        "Alleen apps voor Apple TV (tvOS) werken daar. Ook die gebruiken de App ID's van je Apple ID.",
    "Installed on": "Geïnstalleerd op",
    "Sign again": "Onderteken opnieuw",
    "Delete app": "Verwijder app",
    "Delete %@?": "%@ verwijderen?",
    "The app and its data are deleted from the Apple TV.":
        "De app en de gegevens ervan worden van de Apple TV verwijderd.",
    "On Apple TV": "Op Apple TV",
    "Minimum tvOS": "Minimale tvOS-versie",
    "SideInstaller is busy with your Apple TV. Wait for it to finish, then try again.":
        "SideInstaller is bezig met je Apple TV. Wacht tot dat klaar is en probeer het opnieuw.",
    "Apple wouldn't register the Apple TV (%@).": "Apple wilde de Apple TV niet registreren (%@).",
    "%@ is an Apple TV app. Install it from Tools › Apple TV.":
        "%@ is een Apple TV-app. Installeer die via Tools › Apple TV.",

    // MARK: - LiveContainer: its copies, and installing into it

    "It takes no App ID there, and isn't one of a free Apple ID's 3 apps.":
        "De app gebruikt daar geen App ID en telt niet mee voor de 3 apps van een gratis Apple ID.",
    "Install as": "Installeer als",
    "LiveContainer2 and 3 open the apps you convert to shared apps in LiveContainer, so two of those can be open at once. Install LiveContainer itself first. Each copy counts as one of the three apps a free Apple ID allows.":
        "LiveContainer2 en 3 openen de apps die je in LiveContainer omzet naar gedeelde apps, zodat er twee tegelijk open kunnen zijn. Installeer eerst LiveContainer zelf. Elke kopie telt als een van de drie apps die met een gratis Apple ID mogen.",
    "Install LiveContainer with this Apple ID first: its copies share its apps.":
        "Installeer eerst LiveContainer met dit Apple ID: de kopieën delen de apps ervan.",
    "SideInstaller makes copies of LiveContainer with an Apple ID only. Pick yours under Settings › Signing.":
        "SideInstaller maakt alleen met een Apple ID kopieën van LiveContainer. Kies het jouwe in Instellingen › Ondertekenen.",
    "Opening LiveContainer": "LiveContainer openen",
    "LiveContainer has %@ and installs it now.": "LiveContainer heeft %@ en installeert de app nu.",
    "Waiting for LiveContainer to ask for %@": "Wachten tot LiveContainer om %@ vraagt",
    "LiveContainer is getting %@": "LiveContainer ontvangt %@",
    "LiveContainer stopped reading the app. Try again.":
        "LiveContainer is gestopt met het lezen van de app. Probeer het opnieuw.",
    "LiveContainer didn't ask for the app. Open it, close what runs in it, then try again.":
        "LiveContainer heeft niet om de app gevraagd. Open het, sluit wat erin draait en probeer het opnieuw.",

    // MARK: - Links that add a source

    "Add this source?": "Deze bron toevoegen?",
    "Its apps, their updates and its news show under Sources. Only add a source you trust: anyone can publish one.":
        "De apps, de updates en het nieuws ervan staan onder Bronnen. Voeg alleen een bron toe die je vertrouwt: iedereen kan er een publiceren.",
    "That link has no source in it. It needs ?url= followed by the https:// address of the source.":
        "In die link zit geen bron. Er is ?url= nodig, gevolgd door het https://-adres van de bron.",
    "That link names no app. It needs ?app= followed by the app's bundle ID.":
        "Die link noemt geen app. Er is ?app= nodig, gevolgd door de bundel-ID van de app.",

    // MARK: - Sources: news, and their links in and out

    "There's no source link in it.": "Er zit geen bronlink in.",
    "Added %d sources.": "%d bronnen toegevoegd.",
    "Added 1 source.": "1 bron toegevoegd.",
    "You already had %d of them.": "Je had er al %d.",
    "You already had 1 of them.": "Je had er al 1.",
    "%d more": "nog %d",
    "Not added: %@": "Niet toegevoegd: %@",
    "News": "Nieuws",
    "Show all %d": "Toon alle %d",
    "Copy the links": "Kopieer de links",
    "Save as a file": "Bewaar als bestand",
    "Import sources": "Importeer bronnen",
    "Copy a link that adds it": "Kopieer een link die de bron toevoegt",
    "Read this source": "Lees deze bron",
    "Show its news": "Toon het nieuws",
    "Paste the links of sources, one under the other, or choose a file with them.":
        "Plak de links van bronnen onder elkaar, of kies een bestand waar ze in staan.",
    "Choose a file": "Kies een bestand",
    "Show %@": "Toon %@",
    "Read more": "Lees meer",

    // MARK: - JIT: own scripts and Home Screen icons

    "%@ stopped: %@": "%@ is gestopt: %@",
    "In Settings, tap Profile Downloaded, then Install. After that, the icon for %@ is on the Home Screen.":
        "Tik in Instellingen op Profiel gedownload en dan op Installeer. Daarna staat het symbool voor %@ op het beginscherm.",
    "Safari didn't take the profile. Try again, and tap Allow when Safari asks.":
        "Safari heeft het profiel niet aangenomen. Probeer het opnieuw en tik op Sta toe als Safari erom vraagt.",
    "LiveContainer's script": "Het script van LiveContainer",
    "%@ isn't a script SideInstaller can keep: a .js file up to 512 KB.":
        "%@ is geen script dat SideInstaller kan bewaren: het moet een .js-bestand van maximaal 512 KB zijn.",
    "%@ isn't a script that can run: %@": "%@ is geen script dat kan werken: %@",
    "Add to the Home Screen": "Zet op beginscherm",
    "Open Safari": "Open Safari",
    "An icon that opens %@ with JIT, through SideInstaller. Safari asks about a profile: tap Allow, then Done. Then, in Settings, tap Profile Downloaded and Install.":
        "Een symbool dat %@ met JIT opent, via SideInstaller. Safari vraagt iets over een profiel: tik op Sta toe en dan op Gereed. Tik daarna in Instellingen op Profiel gedownload en Installeer.",
    "Remove %@?": "%@ verwijderen?",
    "Apps that use it go back to Auto.": "Apps die het gebruiken gaan terug naar Automatisch.",
    "Home Screen icon": "Symbool op het beginscherm",
    "Your own scripts": "Je eigen scripts",
    "JIT scripts made for StikDebug (.js). Pick one in the menu under an app's name.":
        "JIT-scripts gemaakt voor StikDebug (.js). Kies er een in het menu onder de naam van een app.",
    "Import a script": "Importeer een script",
    "With JIT on, as soon as this iPhone's debugger is ready.":
        "Met JIT aan, zodra de debugger van deze iPhone klaar is.",

    // MARK: - Mobile Data Mode with Clash Mi

    "No Wi-Fi around? With the free app Clash Mi in place of WireGuard it works on mobile data too: SideInstaller's Settings show how, under Backup connection.":
        "Geen wifi in de buurt? Met de gratis app Clash Mi in plaats van WireGuard werkt het ook met mobiele data: in de instellingen van SideInstaller staat hoe, onder Reserveverbinding.",
    "Use mobile data": "Gebruik mobiele data",
    "On mobile data": "Met mobiele data",
    "On mobile data, SideInstaller connects with Mobile Data Mode, which needs a VPN that keeps going in Airplane Mode. WireGuard pauses then; the free app Clash Mi doesn't.":
        "Met mobiele data verbindt SideInstaller via de modus voor mobiele data, en daarvoor is een VPN nodig die in de vliegtuigmodus blijft werken. WireGuard pauzeert dan; de gratis app Clash Mi niet.",
    "Get Clash Mi from the App Store.": "Download Clash Mi in de App Store.",
    "Tap Add to Clash Mi, then Add there.": "Tik op Voeg toe aan Clash Mi en daar op Voeg toe.",
    "In Clash Mi, pick the profile SideInstaller and connect. Then come back here.":
        "Kies in Clash Mi het profiel SideInstaller en maak verbinding. Kom dan hier terug.",
    "Add to Clash Mi": "Voeg toe aan Clash Mi",
    "Waiting for Clash Mi to add the profile…": "Wachten tot Clash Mi het profiel toevoegt…",
    "It works on Wi-Fi too. Unlike WireGuard's, this VPN carries all of this iPhone's traffic, which goes on as it is.":
        "Het werkt ook met wifi. Anders dan die van WireGuard draagt deze VPN al het verkeer van deze iPhone, dat gewoon doorgaat zoals het is.",
    "Clash Mi has the profile. Pick SideInstaller in it and connect.":
        "Clash Mi heeft het profiel. Kies daar SideInstaller en maak verbinding.",
    "Clash Mi isn't installed on this iPhone.": "Clash Mi staat niet op deze iPhone.",
    "Clash Mi didn't add the profile. Tap Add to Clash Mi, then Add there.":
        "Clash Mi heeft het profiel niet toegevoegd. Tik op Voeg toe aan Clash Mi en daar op Voeg toe.",

    // MARK: - Proxy

    "Proxy": "Proxy",
    "The proxy can't be reached. Check its address and port.":
        "Kan de proxy niet bereiken. Controleer het adres en de poort.",
    "That isn't a proxy of this kind.": "Dat is geen proxy van deze soort.",
    "The proxy refused the user name or password.":
        "De proxy weigerde de gebruikersnaam of het wachtwoord.",
    "The proxy answers, but the internet can't be reached through it.":
        "De proxy antwoordt, maar internet is er niet via te bereiken.",
    "The proxy didn't answer in time.": "De proxy antwoordde niet op tijd.",
    "The proxy is connected.": "De proxy is verbonden.",
    "The proxy is connected, but %@ doesn't answer through it.":
        "De proxy is verbonden, maar %@ antwoordt er niet via.",
    "Use the proxy": "Gebruik de proxy",
    "For a network that blocks Apple or GitHub. Signing in, the sources and downloads go through it; installing on this iPhone doesn't.":
        "Voor een netwerk dat Apple of GitHub blokkeert. Inloggen, bronnen en downloads gaan erdoorheen; installeren op deze iPhone niet.",
    "Address and port": "Adres en poort",
    "User name, if it has one": "Gebruikersnaam, als er een is",
    "Password (unchanged)": "Wachtwoord (ongewijzigd)",
    "Password, if it has one": "Wachtwoord, als er een is",
    "Connect": "Verbind",
    "Connecting…": "Verbinden…",
    "Type its address and port, such as proxy.example.com:8080.":
        "Typ het adres en de poort, zoals proxy.example.com:8080.",
    "Remove the proxy": "Verwijder de proxy",

    // MARK: - About

    "Where taking over App IDs, Apple TV, the Apple Watch and more come from. By barismd, MIT.":
        "Hier komen het hergebruiken van App ID's, Apple TV, de Apple Watch en meer vandaan. Van barismd, MIT.",
    "How an app gets to the Apple Watch through the iPhone. By AdminZachary, MIT.":
        "Hoe een app via de iPhone op de Apple Watch komt. Van AdminZachary, MIT.",

    // MARK: - Certificates iOS refuses, and SideInstaller updating itself

    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. Under Tools › Certificates, revoke the one SideInstaller signs with, then try again: it gets a new one.":
        "Volgens iOS is het certificaat waarmee deze app is ondertekend niet meer geldig: het is ingetrokken of verlopen. Trek onder Tools › Certificaten het certificaat in waarmee SideInstaller ondertekent en probeer het opnieuw: het krijgt dan een nieuw.",
    "iOS says your certificate “%@” is no longer valid: it was revoked or has run out. Import another one under Settings › Signing, or pick your Apple ID there.":
        "Volgens iOS is je certificaat “%@” niet meer geldig: het is ingetrokken of verlopen. Importeer een ander in Instellingen › Ondertekenen, of kies daar je Apple ID.",
    "This app's provisioning profile is banned (0xe8008024), so the device won't install it. Signing it again probably won't help: sign in with another Apple ID.":
        "Het provisioningprofiel van deze app is geblokkeerd (0xe8008024), dus het apparaat installeert hem niet. Opnieuw ondertekenen helpt waarschijnlijk niet: log in met een ander Apple ID.",
    "Your provisioning profile “%@” is banned (0xe8008024), so iOS won't install apps signed with it. Import another certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "Je provisioningprofiel “%@” is geblokkeerd (0xe8008024), dus iOS installeert geen apps die ermee zijn ondertekend. Importeer een ander certificaat en profiel in Instellingen › Ondertekenen, of kies daar je Apple ID.",
    "iOS refused your certificate":
        "iOS heeft je certificaat geweigerd",
    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. If this iPhone's date is wrong, set it right and tap Install again. Otherwise revoke the certificate: SideInstaller gets a new one and the install continues. It can't be undone.":
        "Volgens iOS is het certificaat waarmee deze app is ondertekend niet meer geldig: het is ingetrokken of verlopen. Klopt de datum van deze iPhone niet, zet die dan goed en tik opnieuw op Installeer. Trek anders het certificaat in: SideInstaller krijgt een nieuw en de installatie gaat verder. Dit kan niet ongedaan worden gemaakt.",
    "SideInstaller closes when the new version is in place. That's iOS replacing it, not a crash: open it again from the Home Screen.":
        "SideInstaller sluit zodra de nieuwe versie op zijn plek staat. iOS vervangt hem dan, het is geen crash: open hem opnieuw vanaf het beginscherm.",
    "Open it again in a moment.":
        "Open hem zo opnieuw.",
    "This is the new SideInstaller, version %@. iOS closed the old one to put it in place.":
        "Dit is de nieuwe SideInstaller, versie %@. iOS heeft de oude gesloten om hem op zijn plek te zetten.",
]

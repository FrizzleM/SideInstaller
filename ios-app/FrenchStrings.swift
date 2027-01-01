import Foundation

/// French translations (same rules as `spanishStrings`). Uses formal "vous" and
/// iOS's French UI terms.

let frenchStrings: [String: String] = [

    // MARK: - Shared

    "Cancel": "Annuler",
    "Copy": "Copier",
    "Copy logs": "Copier les journaux",
    "Email": "E-mail",
    "Password": "Mot de passe",
    "Install": "Installer",
    "Installing": "Installation en cours",
    "Cancelling": "Annulation en cours",
    "Installed": "Installé",
    "Something went wrong": "Une erreur s'est produite",
    "an app by Frizzle": "une app de Frizzle",
    "device": "appareil",

    // MARK: - Welcome

    "I have accepted the": "J'accepte les",
    "Start": "Commencer",

    // Pre-iOS 27: the pairing file has to be imported

    "You'll need a pairing file": "Il vous faudra un fichier de jumelage",
    "This iPhone runs iOS %@. Only iOS %@ can pair with itself, so you'll have to make a pairing file on a computer — with jitterbugpair or pymobiledevice3 — and import it in the app. SideInstaller walks you through it.":
        "Cet iPhone est sous iOS %@. Seul iOS %@ peut se jumeler tout seul : vous devrez créer un fichier de jumelage sur un ordinateur — avec jitterbugpair ou pymobiledevice3 — puis l'importer dans l'app. SideInstaller vous guide pas à pas.",

    // iOS 27 runs on this iPhone: recommended at setup

    "Update to iOS %@": "Passez à iOS %@",
    "This iPhone can run iOS %@, where SideInstaller works without a computer: the iPhone pairs with itself, so there's no pairing file to make. Update in Settings › General › Software Update.":
        "Cet iPhone peut passer à iOS %@, où SideInstaller fonctionne sans ordinateur : l'iPhone se jumelle tout seul, donc aucun fichier de jumelage à créer. Mettez à jour dans Réglages › Général › Mise à jour logicielle.",
    "OK": "OK",

    // MARK: - Account setup & Settings › Account

    "Sign in with your Apple ID": "Connectez-vous avec votre Apple ID",
    "Don't worry, these are stored locally":
        "Pas d'inquiétude, tout reste stocké sur cet iPhone",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in.":
        "Enregistré dans le trousseau de cet iPhone, et envoyé uniquement à Apple lors de la connexion.",
    "Continue": "Continuer",
    "Set this up later": "Configurer plus tard",
    "Add Apple ID": "Ajouter un Apple ID",
    "Edit Apple ID": "Modifier l'Apple ID",
    "Save": "Enregistrer",
    "Enter the password again to save this Apple ID.":
        "Saisissez à nouveau le mot de passe pour enregistrer cet Apple ID.",
    "Account": "Compte",
    "In use": "Utilisé",
    "The Apple ID can't be changed while an app is being installed or refreshed.":
        "L'Apple ID ne peut pas être changé pendant l'installation ou le renouvellement d'une app.",
    "Edit": "Modifier",
    "Remove": "Supprimer",
    "No Apple ID saved yet. Add one and SideInstaller will use it for every sign-in.":
        "Aucun Apple ID enregistré. Ajoutez-en un et SideInstaller l'utilisera à chaque connexion.",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in. Swipe a row to edit its password or remove it.":
        "Enregistré dans le trousseau de cet iPhone, et envoyé uniquement à Apple lors de la connexion. Balayez une ligne pour modifier son mot de passe ou la supprimer.",
    "Remove this Apple ID?": "Supprimer cet Apple ID ?",
    "“%@” and its saved password will be deleted from this iPhone. Nothing changes on your Apple account.":
        "« %@ » et son mot de passe enregistré seront supprimés de cet iPhone. Votre compte Apple reste inchangé.",
    "This iPhone's keychain refused to store the password (error %d), so it's kept only until SideInstaller quits.":
        "Le trousseau de cet iPhone a refusé d'enregistrer le mot de passe (erreur %d) : il n'est conservé que tant que SideInstaller est ouvert.",
    "No Apple ID saved. Add one in Settings › Account.":
        "Aucun Apple ID enregistré. Ajoutez-en un dans Réglages › Compte.",

    "Add your Apple ID": "Ajoutez votre Apple ID",
    "Open Settings with the gear at the top right.":
        "Ouvrez les Réglages avec la roue dentée en haut à droite.",
    "Under Account, tap “Add Apple ID” and enter your email and password.":
        "Dans la section Compte, touchez « Ajouter un Apple ID » et saisissez votre e-mail et votre mot de passe.",

    // MARK: - Tabs, Tools menu & two-factor prompt

    "Tools": "Outils",

    // MARK: - Tabs & two-factor prompt

    "Pairing": "Jumelage",
    "Certificates": "Certificats",
    "Two-Factor Code": "Code de validation",
    "6-digit code": "Code à 6 chiffres",
    "Submit": "Envoyer",
    "Enter the code Apple just sent to your trusted device.":
        "Saisissez le code qu'Apple vient d'envoyer à votre appareil de confiance.",
    "Enter the code Apple texted to %@.":
        "Saisissez le code qu'Apple a envoyé par SMS au %@.",
    "Enter the code Apple texted to your phone.":
        "Saisissez le code qu'Apple a envoyé par SMS à votre téléphone.",
    "Apple is calling %@. Enter the code you hear.":
        "Apple appelle le %@. Saisissez le code que vous entendez.",
    "Apple is calling your phone. Enter the code you hear.":
        "Apple appelle votre téléphone. Saisissez le code que vous entendez.",
    "Choose how Apple should send your verification code.":
        "Choisissez comment Apple doit vous envoyer le code de vérification.",
    "Choose How to Get a Code":
        "Choisir comment recevoir le code",
    "Verify":
        "Vérifier",
    "Didn't get it?":
        "Vous ne l'avez pas reçu ?",
    "Send a new code to my devices":
        "Envoyer un nouveau code sur mes appareils",
    "Text me a new code":
        "M'envoyer un nouveau code par SMS",
    "Call me again":
        "M'appeler à nouveau",
    "Send a code to my Apple devices":
        "Envoyer un code sur mes appareils Apple",
    "Text %@":
        "SMS au %@",
    "Call %@":
        "Appeler le %@",
    "Checking the code…":
        "Vérification du code…",
    "Requesting a new code…":
        "Demande d'un nouveau code…",
    "Sending a code to your devices…":
        "Envoi d'un code sur vos appareils…",
    "Texting a code to %@…":
        "Envoi du code par SMS au %@…",
    "Calling %@…":
        "Appel du %@…",

    // MARK: - Install tab

    "Update available": "Mise à jour disponible",
    "SideInstaller %@ is available — you're on %@.":
        "SideInstaller %@ est disponible — vous utilisez la %@.",
    "Get the latest version": "Obtenir la dernière version",

    // Release notes (About, the update banner's "What's new")

    "Release notes": "Notes de version",
    "What changed in each version, from GitHub.": "Ce qui a changé dans chaque version, depuis GitHub.",
    "New": "Nouvelle",
    "No notes for this version.": "Aucune note pour cette version.",
    "View on GitHub": "Voir sur GitHub",
    "Open on GitHub": "Ouvrir sur GitHub",
    "Couldn't load the release notes. Check your connection and try again.":
        "Impossible de charger les notes de version. Vérifiez votre connexion et réessayez.",
    "GitHub is limiting requests from this network. Try again in a few minutes.":
        "GitHub limite les requêtes depuis ce réseau. Réessayez dans quelques minutes.",

    "From the website": "Depuis le site web",
    "Sign it with your Apple ID": "La signer avec votre Apple ID",
    "Install it in LiveContainer": "L'installer dans LiveContainer",
    "LiveContainer isn't installed on this iPhone.": "LiveContainer n'est pas installé sur cet iPhone.",
    "Release": "Canal",
    "Reinstall": "Réinstaller",
    "Install %@": "Installer %@",
    "Custom .ipa": "IPA personnalisé",
    "Import .ipa": "Importer un .ipa",
    "Importing…": "Importation…",
    "Replace": "Remplacer",
    "or": "ou",
    "Paste a download link": "Collez un lien de téléchargement",
    "SideInstaller recognizes this as %@ and sets it up just like its own download.":
        "SideInstaller reconnaît ici %@ et le configure comme s'il l'avait téléchargé lui-même.",
    "Downloading… %d%%": "Téléchargement… %d%%",
    "Downloading… %@": "Téléchargement… %@",
    "iOS %@ required": "iOS %@ requis",
    "This iPhone runs iOS %@, which SideInstaller can't install on. Update to iOS %@ or later in Settings › General › Software Update.":
        "Cet iPhone est sous iOS %@, sur lequel SideInstaller ne peut rien installer. Mettez à jour vers iOS %@ ou une version ultérieure dans Réglages › Général › Mise à jour logicielle.",
    "Pairing code": "Code de jumelage",
    "Type this into the prompt in Settings.":
        "Saisissez ce code dans la demande affichée dans Réglages.",
    "Install stopped": "Installation interrompue",
    "Close": "Fermer",
    "Yes": "Oui",
    "No": "Non",
    "Closing this popup will end the process. Are you sure?":
        "Fermer cette fenêtre arrêtera le processus. Voulez-vous continuer ?",
    "Cancel the install?": "Annuler l'installation ?",
    "Success: last steps": "Terminé : dernières étapes",
    "Action needed": "Action requise",
    "Step %@ of %@": "Étape %@ sur %@",
    "Show all steps": "Afficher toutes les étapes",
    "Show fewer steps": "Afficher moins d'étapes",

    // MARK: - LocalDevVPN

    "LocalDevVPN isn't connected. Connect it, then try again.":
        "LocalDevVPN n'est pas connecté. Connecte-le, puis réessaie.",

    // MARK: - Install steps

    "Check the connection": "Vérifier la connexion",
    "Get pairing file": "Obtenir le fichier de jumelage",
    "Open the device link": "Ouvrir la liaison avec l'appareil",
    "Sign in to Apple ID": "Se connecter à l'Apple ID",
    "Download %@": "Télécharger %@",
    "Use your imported IPA": "Utiliser votre IPA importé",
    "Use a custom .ipa instead": "Utiliser plutôt un .ipa personnalisé",
    "Pick an .ipa to install.": "Choisissez le .ipa à installer.",
    "Signed with the Apple ID and installed as it is, without a pairing file.": "Signé avec l'Apple ID et installé tel quel, sans fichier de jumelage.",
    "Open %@.": "Ouvrez %@.",
    "Sign the app": "Signer l'app",
    "Finish setup": "Terminer la configuration",

    // MARK: - Pairing tab

    "Pairing file ready": "Fichier de jumelage prêt",
    "No pairing file": "Aucun fichier de jumelage",
    "Pairing file": "Fichier de jumelage",
    "Pairing…": "Jumelage…",
    "Regenerate": "Régénérer",
    "Generate pairing file": "Générer le fichier de jumelage",
    "Export pairing file": "Exporter le fichier de jumelage",
    "Pair in Settings": "Jumeler dans Réglages",
    "Install into an app": "Installer dans une app",
    "Scanning": "Recherche",
    "Rescan apps": "Rechercher à nouveau",
    "Scan installed apps": "Rechercher les apps installées",
    "%d supported app installed": "%d app compatible installée",
    "%d supported apps installed": "%d apps compatibles installées",
    "No supported apps found": "Aucune app compatible trouvée",
    "Install an app like SideStore, StikDebug, or Feather first, then rescan.":
        "Installez d'abord une app comme SideStore, StikDebug ou Feather, puis relancez la recherche.",
    "Install pairing": "Installer le jumelage",
    "Pairing file ready. You can export it or install it into an app below.":
        "Fichier de jumelage prêt. Vous pouvez l'exporter ou l'installer dans une app ci-dessous.",
    "Pairing file installed into %@.": "Fichier de jumelage installé dans %@.",
    "Install pairing into all apps": "Installer le jumelage dans toutes les apps",
    "Installing into all apps": "Installation dans toutes les apps",
    "Pairing file installed into all %d apps.": "Fichier de jumelage installé dans les %d apps.",
    "Couldn't write into %@.": "Impossible d'écrire dans %@.",
    "Couldn't write into %@. The pairing file went into %@.":
        "Impossible d'écrire dans %@. Le fichier de jumelage a bien été installé dans %@.",
    "The %@ record isn't a plist dictionary.": "L'enregistrement %@ n'est pas un dictionnaire plist.",

    // Importing a pairing file (required below iOS 27, under Advanced from 27)

    "Import pairing file": "Importer le fichier de jumelage",
    "How do I make one?": "Comment en créer un ?",
    "(Optional)": "(Facultatif)",
    "imported pairing file": "fichier de jumelage importé",
    "No pairing file yet — tap “Import pairing file” first.":
        "Aucun fichier de jumelage — touchez d'abord « Importer le fichier de jumelage ».",
    "Pairing file missing — import it first.": "Fichier de jumelage manquant : importez-le d'abord.",
    "%@ isn't a pairing file. Pick the file your computer made — a .mobiledevicepairing or .plist holding this iPhone's pair record.":
        "%@ n'est pas un fichier de jumelage. Choisissez le fichier créé par votre ordinateur — un .mobiledevicepairing ou .plist contenant l'enregistrement de jumelage de cet iPhone.",
    "iOS %@ can't create its own pairing file — that needs iOS %@. Import one made on a computer under “Pairing file”, then try again.":
        "iOS %@ ne peut pas créer son propre fichier de jumelage : cela demande iOS %@. Importez-en un créé sur un ordinateur dans « Fichier de jumelage », puis réessayez.",

    // MARK: - Pairing service status

    "not paired": "non jumelé",
    "connected": "connecté",
    "requesting Local Network…": "demande d'accès au réseau local…",
    "Local Network denied": "accès au réseau local refusé",
    "waiting for device…": "en attente de l'appareil…",
    "advertising — open Settings › Privacy & Security › Developer Mode":
        "diffusion en cours — ouvrez Réglages › Confidentialité et sécurité › Mode développeur",
    "enter PIN %@ in Settings": "saisissez le code %@ dans Réglages",
    "paired: %@ (%dB)": "jumelé : %@ (%d o)",
    "failed: empty pairing file": "échec : fichier de jumelage vide",
    "failed: %@": "échec : %@",
    "Pairing is already in progress.": "Un jumelage est déjà en cours.",
    "Local Network permission is off. Enable it in Settings › SideInstaller › Local Network, then try again.":
        "L'autorisation Réseau local est désactivée. Activez-la dans Réglages › SideInstaller › Réseau local, puis réessayez.",
    "Pairing produced an empty file. Make sure you approved the pairing request, then try again.":
        "Le jumelage a produit un fichier vide. Vérifiez que vous avez accepté la demande de jumelage, puis réessayez.",

    // MARK: - Certificates tab

    "Revoke this certificate?": "Révoquer ce certificat ?",
    "Revoke": "Révoquer",
    "Revoking": "Révocation en cours",
    "“%@” will be revoked. Apps already signed with it will stop launching on every device. This can't be undone.":
        "« %@ » sera révoqué. Les apps déjà signées avec ce certificat ne s'ouvriront plus sur aucun appareil. Cette action est irréversible.",
    "Refreshing": "Actualisation",
    "Signing in": "Connexion en cours",
    "Refresh": "Actualiser",
    "Load certificates": "Charger les certificats",
    "%d certificate(s)": "%d certificat(s)",
    "No certificates": "Aucun certificat",
    "This Apple ID has no development certificates to revoke.":
        "Cet Apple ID n'a aucun certificat de développement à révoquer.",
    "Expired": "Expiré",
    "Expires %@": "Expire le %@",
    "Unnamed certificate": "Certificat sans nom",
    "This certificate has no serial number, so it can't be revoked.":
        "Ce certificat n'a pas de numéro de série, il ne peut donc pas être révoqué.",

    // Export: the certificate SideInstaller signs with, as a .p12
    "This certificate has no serial number, so it can't be exported.":
        "Ce certificat n'a pas de numéro de série, il ne peut donc pas être exporté.",
    "Only the certificate SideInstaller signs with can be exported: the private key of any other stays on the device that asked Apple for it.":
        "Seul le certificat avec lequel SideInstaller signe peut être exporté : la clé privée de tout autre reste sur l'appareil qui l'a demandé à Apple.",
    "Couldn't export the certificate: %@": "Impossible d'exporter le certificat : %@",
    "Export certificate": "Exporter le certificat",
    "Password (optional)": "Mot de passe (facultatif)",
    "Export": "Exporter",
    "Exporting": "Exportation",
    "Saves this certificate and its private key as a .p12 file, for another signing app or a computer to sign with. Choose a password, which you'll need to import the file, or leave it empty: signing apps import it without one, but a Mac won't. Keep the file to yourself.":
        "Enregistre ce certificat et sa clé privée dans un fichier .p12, avec lequel une autre app de signature ou un ordinateur peut signer. Choisissez un mot de passe, qu'il vous faudra pour importer le fichier, ou laissez le champ vide : les apps de signature l'importent sans mot de passe, mais pas un Mac. Ne le donnez à personne.",
    "SideInstaller can export only the certificate it signs with, and none of these is it: a certificate's private key stays on the device that asked Apple for it.":
        "SideInstaller ne peut exporter que le certificat avec lequel il signe, et aucun de ceux-ci ne l'est : la clé privée d'un certificat reste sur l'appareil qui l'a demandé à Apple.",
    "SideInstaller signs with this one": "SideInstaller signe avec celui-ci",
    "SideInstaller itself is signed with this one": "SideInstaller lui-même est signé avec celui-ci",

    // MARK: - SideStore's certificate (sidestore://certificate)

    "Use SideStore's certificate": "Utiliser le certificat de SideStore",
    "Checking the certificate": "Vérification du certificat",
    "SideStore opens and sends back its certificate. SideInstaller then signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideStore s'ouvre et renvoie son certificat. SideInstaller signe ensuite aussi avec lui : avec un Apple ID gratuit, aucune des deux apps n'a plus à révoquer celui de l'autre.",
    "Apple won't issue a second signing certificate for this Apple ID. If you're signed in to SideStore with it, SideInstaller can sign with SideStore's certificate too, and nothing is revoked. Otherwise, revoke the one it has: the install then continues, but it can't be undone.":
        "Apple n'émettra pas un second certificat de signature pour cet Apple ID. Si SideStore est connecté avec cet Apple ID, SideInstaller peut signer aussi avec le certificat de SideStore, sans rien révoquer. Sinon, révoquez celui qui existe : l'installation se poursuit alors, mais c'est irréversible.",
    "If you're signed in to SideStore with this Apple ID, tap “Use SideStore's certificate” above: SideInstaller signs with that one too, and nothing is revoked.":
        "Si SideStore est connecté avec cet Apple ID, touchez « Utiliser le certificat de SideStore » ci-dessus : SideInstaller signe aussi avec lui, et rien n'est révoqué.",
    "SideInstaller signs with “%@” from now on. Nothing was revoked, so the apps already signed with it keep working.":
        "SideInstaller signe désormais avec « %@ ». Rien n'a été révoqué : les apps déjà signées avec lui continuent de fonctionner.",
    "SideInstaller already signs with “%@”.": "SideInstaller signe déjà avec « %@ ».",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (SideStore may be signed in with a different one). Nothing was changed.":
        "Ce certificat n'appartient pas à cet Apple ID : il a été révoqué, ou il appartient à un autre Apple ID (SideStore est peut-être connecté avec un autre). Rien n'a été modifié.",
    "The certificate siboot left isn't one of this Apple ID's: it has been revoked, or siboot signed in with another Apple ID. Nothing was changed.":
        "Le certificat laissé par siboot n'appartient pas à cet Apple ID : il a été révoqué, ou siboot s'est connecté avec un autre Apple ID. Rien n'a été modifié.",
    "The certificate siboot left couldn't be opened with the password it left. Nothing was changed. Install SideInstaller again with siboot to sign with the same certificate.":
        "Le certificat laissé par siboot n'a pas pu être ouvert avec le mot de passe laissé avec lui. Rien n'a été modifié. Réinstallez SideInstaller avec siboot pour signer avec le même certificat.",
    "Couldn't use that certificate: %@": "Impossible d'utiliser ce certificat : %@",
    "SideStore isn't installed on this iPhone, so there's no certificate to get from it.":
        "SideStore n'est pas installé sur cet iPhone, il n'y a donc aucun certificat à récupérer.",
    "SideStore didn't send its certificate. If you haven't signed in to SideStore yet, it has none: sign in there with this Apple ID, then try again.":
        "SideStore n'a pas envoyé son certificat. S'il n'est encore connecté à aucun Apple ID, il n'en a pas : connectez-vous à SideStore avec cet Apple ID, puis réessayez.",
    "Inside LiveContainer, SideStore can't send its certificate back to SideInstaller, and LiveContainer doesn't hold one yet. In LiveContainer's Settings, tap “Import Certificate From SideStore” (sign in to SideStore first if it has no certificate), then try again here.":
        "Dans LiveContainer, SideStore ne peut pas renvoyer son certificat à SideInstaller, et LiveContainer n'en a pas encore. Dans les Settings de LiveContainer, touchez « Import Certificate From SideStore » (connectez-vous d'abord à SideStore s'il n'a pas de certificat), puis réessayez ici.",
    "The certificate LiveContainer holds for SideStore isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed. If SideStore has made a new one since, tap “Refresh Certificate from SideStore” in LiveContainer's Settings, then try again here.":
        "Le certificat que LiveContainer garde pour SideStore n'appartient pas à cet Apple ID : il a été révoqué, ou il appartient à un autre Apple ID. Rien n'a été modifié. Si SideStore en a créé un nouveau depuis, touchez « Refresh Certificate from SideStore » dans les Settings de LiveContainer, puis réessayez ici.",
    "SideInstaller takes SideStore's certificate from LiveContainer and signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "SideInstaller récupère le certificat de SideStore dans LiveContainer et signe aussi avec lui : avec un Apple ID gratuit, aucune des deux apps n'a plus à révoquer celui de l'autre.",
    "Sign with this certificate?": "Signer avec ce certificat ?",
    "A link sent SideInstaller a signing certificate. Only use it if you asked for one: SideInstaller will sign apps with it from now on, in place of its own. It's used only if it's one of your Apple ID's certificates.":
        "Un lien a envoyé un certificat de signature à SideInstaller. Ne l'utilisez que si vous l'avez demandé : SideInstaller signera désormais les apps avec lui, à la place du sien. Il n'est utilisé que s'il fait partie des certificats de votre Apple ID.",
    "Use it": "L'utiliser",
    "That link was meant to carry a signing certificate, but what it holds can't be read.":
        "Ce lien devait contenir un certificat de signature, mais son contenu est illisible.",

    // MARK: - Location tab

    "Location spoofing": "Simulation de position",
    "Not simulating": "Aucune simulation",
    "Simulated": "Simulée",
    "Pick a place": "Choisis un lieu",
    "Search for a place": "Rechercher un lieu",
    "Nothing found for “%@”.": "Aucun résultat pour « %@ ».",
    "Set location": "Définir la position",
    "Downloading the developer disk image… %d%%": "Téléchargement de l'image disque développeur… %d %%",
    "Setting": "Application",
    "Reset to real location": "Revenir à la position réelle",
    "Some apps can tell": "Certaines apps le voient",
    "iOS marks a location set this way as simulated, and any app that asks can see that. Attendance apps, banks and some games may refuse it. SideInstaller can't hide the mark: to use one of them, reset to the real location first, then open it again.":
        "iOS signale comme simulée une position définie de cette façon, et toute app qui le demande peut le voir. Les apps de pointage, les banques et certains jeux peuvent la refuser. SideInstaller ne peut pas masquer ce signalement : pour utiliser l'une d'elles, revenez d'abord à la position réelle, puis rouvrez-la.",
    "Location set to %@.": "Position définie sur %@.",
    "Location reset. The device is using its own again.":
        "Position réinitialisée. L'appareil utilise de nouveau la sienne.",
    "That isn't a valid coordinate.": "Cette coordonnée n'est pas valide.",
    "Location session closed — set it up again.":
        "La session de position est fermée — relance la préparation.",
    "Downloading %@ failed (HTTP %d).": "Le téléchargement de %@ a échoué (HTTP %d).",
    "Couldn't build the download URL for %@.":
        "Impossible de construire l'URL de téléchargement pour %@.",

    // Location › saved places and GPX routes.
    "Saved places": "Lieux enregistrés",
    "Save this place": "Enregistrer ce lieu",
    "Rename this place": "Renommer ce lieu",
    "Rename": "Renommer",
    "Name": "Nom",
    "Show on map": "Voir sur la carte",
    "Tap Save under the map to keep the spot under the pin. Tapping a saved place sets it straight away.":
        "Touche Enregistrer sous la carte pour garder le point sous l'épingle. Toucher un lieu enregistré le définit aussitôt.",
    "Play a GPX route": "Lire un itinéraire GPX",
    "Import a GPX, KML or GeoJSON file, or a list of coordinates, and the device moves along it at the speed you pick, then stays at its last point.":
        "Importe un fichier GPX, KML ou GeoJSON, ou une liste de coordonnées : l'appareil le parcourt à la vitesse choisie, puis reste sur le dernier point.",
    "Import GPX file": "Importer un fichier GPX",
    "Couldn't read %@ as a GPX file.": "Impossible de lire %@ comme fichier GPX.",
    "Couldn't read %@ as a route. Import a GPX, KML or GeoJSON file, or one with a latitude and longitude on each line.":
        "Impossible de lire %@ comme itinéraire. Importe un fichier GPX, KML ou GeoJSON, ou un fichier avec une latitude et une longitude par ligne.",
    "%@ has no track, route or waypoints in it.":
        "%@ ne contient ni trace, ni itinéraire, ni waypoint.",
    "As recorded": "Comme enregistré",
    "Walk": "À pied",
    "Cycle": "À vélo",
    "Drive": "En voiture",
    "Speed": "Vitesse",
    "Play route": "Lire l'itinéraire",
    "Playing route · %d%%": "Itinéraire en cours · %d %%",
    "Route paused · %d%%": "Itinéraire en pause · %d %%",
    "Pause": "Pause",
    "Resume": "Reprendre",
    "At the end": "À la fin",
    "Stay there": "Rester sur place",
    "Start again": "Recommencer",
    "Go back to the real location": "Revenir à la position réelle",
    "Stop here": "Arrêter ici",
    "%@ of %@": "%@ sur %@",
    "Route finished. The device stays at its last point.":
        "Itinéraire terminé. L'appareil reste sur le dernier point.",
    "Route stopped. The device stays where it got to.":
        "Itinéraire arrêté. L'appareil reste là où il en était.",
    "Route playback stopped: %@": "Lecture de l'itinéraire interrompue : %@",
    // Location › planned routes (OpenStreetMap).
    "Add stop": "Ajouter une étape",
    "Add as stop": "Ajouter comme étape",
    "Plan a route": "Planifier un itinéraire",
    "Travel by": "Mode de déplacement",
    "Goes along each street at its speed limit, from OpenStreetMap. A street without one mapped gets the usual limit for its kind of road.":
        "Parcourt chaque rue à sa limitation de vitesse, d'après OpenStreetMap. Une rue sans limitation cartographiée prend celle habituelle pour son type de route.",
    "Rides streets and paths a bike can take, at a cycling pace.":
        "Emprunte les rues et chemins praticables à vélo, à une allure de cycliste.",
    "Walks streets and paths at a walking pace.":
        "Emprunte les rues et chemins à une allure de marche.",
    "Start where the device is": "Partir de la position de l'appareil",
    "Move the map so the pin is on a place, then tap Add stop. Add as many as you like: the route goes to each in order.":
        "Déplacez la carte pour placer l'épingle sur un lieu, puis touchez Ajouter une étape. Ajoutez-en autant que vous voulez : l'itinéraire passe par chacune dans l'ordre.",
    "The device's location": "Position de l'appareil",
    "Stop %d": "Étape %d",
    "Clear stops": "Effacer les étapes",
    "Move up": "Monter",
    "Move down": "Descendre",
    "Find route": "Trouver l'itinéraire",
    "Finding route": "Recherche de l'itinéraire",
    "Add one more stop to plan a route.": "Ajoute une étape de plus pour planifier un itinéraire.",
    "Routes from OpenStreetMap, © OpenStreetMap contributors":
        "Itinéraires d'OpenStreetMap, © contributeurs d'OpenStreetMap",
    "Speed limits are mapped for all of it.":
        "Les limitations de vitesse sont cartographiées sur tout le trajet.",
    "Speed limits are mapped for %d%% of it; the rest is estimated.":
        "Les limitations de vitesse sont cartographiées sur %d %% du trajet ; le reste est estimé.",
    "Average %@": "Moyenne : %@",
    "Speed limit %@": "Limitation de vitesse %@",
    "No speed limit · going %@": "Pas de limitation · à %@",
    "No limit mapped · going %@": "Aucune limitation cartographiée · à %@",
    "Going %@": "À %@",
    "No street name": "Rue sans nom",
    "Estimated speed limit %@": "Limitation de vitesse estimée %@",
    "No speed limit": "Pas de limitation de vitesse",
    "No route found between these stops. Move them onto roads or paths, or travel another way.":
        "Aucun itinéraire trouvé entre ces étapes. Place-les sur des routes ou des chemins, ou change de mode de déplacement.",
    "A stop is too far from any road or path. Move it closer and try again.":
        "Une étape est trop loin de toute route ou de tout chemin. Rapproche-la et réessaie.",
    "Too many stops for the route server. Take some out and try again.":
        "Trop d'étapes pour le serveur d'itinéraires. Retires-en quelques-unes et réessaie.",
    "That route is too long for the route server. Make it shorter, or split it up.":
        "Cet itinéraire est trop long pour le serveur d'itinéraires. Raccourcis-le ou découpe-le.",
    "The route server is busy. Try again in a minute.":
        "Le serveur d'itinéraires est occupé. Réessaie dans une minute.",
    "The route server couldn't plan this route (%@).":
        "Le serveur d'itinéraires n'a pas pu planifier cet itinéraire (%@).",

    // MARK: - Entitlements tab

    "Entitlements": "Droits",
    "Load apps": "Charger les apps",
    "%d App ID": "%d App ID",
    "%d App IDs": "%d App ID",
    "No App IDs": "Aucun App ID",
    "This Apple ID hasn't registered any apps yet. Install something with SideInstaller first, then come back.":
        "Cet Apple ID n'a encore enregistré aucune app. Installes-en une avec SideInstaller, puis reviens ici.",
    "Memory and performance": "Mémoire et performances",
    "Other free capabilities": "Autres fonctionnalités gratuites",
    "Beta": "Bêta",
    "Recommended": "Recommandés",
    "Select all": "Tout sélectionner",
    "None": "Aucun",
    "Value|None": "Aucun",
    "Enable %d selected": "Activer %d sélectionnés",
    "Asking Apple": "Demande à Apple",
    "%d of %d enabled": "%d sur %d activés",
    "Install the app again for these to take effect.":
        "Réinstalle l'app pour qu'ils prennent effet.",

    // MARK: - Sideloaded apps tab

    "Sideloaded apps": "Apps sideloadées",
    "Reading the device": "Lecture de l'appareil",

    // Refresh all: signing the installed apps again.
    "iOS %@ isn't supported — SideInstaller needs iOS %@ or later.":
        "iOS %@ n'est pas pris en charge : SideInstaller nécessite iOS %@ ou une version ultérieure.",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). Under Tools › Certificates, use SideStore's certificate or revoke that one, then refresh again.":
        "Apple ne délivre pas de certificat de signature pour cet Apple ID : elle indique qu'il en existe déjà un (erreur 7460). Dans Outils › Certificats, utilisez le certificat de SideStore ou révoquez celui-ci, puis renouvelez à nouveau.",
    "An install is already running. Wait for it to finish, then refresh.":
        "Une installation est déjà en cours. Attendez qu'elle se termine, puis renouvelez.",
    "Getting ready": "Préparation",
    "Stopping after this app": "Arrêt après cette app",
    "Refreshing %@": "Renouvellement de %@",
    "Signed by team %@, not the one you're signed in as — refreshing it here would install a second copy.":
        "Signée par l'équipe %@, pas celle avec laquelle vous êtes connecté : la renouveler ici installerait une deuxième copie.",
    "Refreshed. Its seven days start again now.":
        "Renouvelée. Ses sept jours repartent maintenant.",
    "Nothing was refreshed.": "Rien n'a été renouvelé.",
    "Refreshed %d of %d apps.": "%d app sur %d renouvelées.",
    "Refresh all apps?": "Renouveler toutes les apps ?",
    "Refresh all": "Tout renouveler",
    "My apps|Refresh": "Renouveler",
    "%@ will be signed again with your Apple ID and installed over the copy on this device. It keeps its data, and its seven days start over.":
        "%@ sera signée à nouveau avec votre Apple ID et installée par-dessus la copie présente sur cet appareil. Elle conserve ses données et ses sept jours repartent de zéro.",
    "%d apps will be signed again with your Apple ID and installed over the copies on this device. They keep their data, and their seven days start over.":
        "%d apps seront signées à nouveau avec votre Apple ID et installées par-dessus les copies présentes sur cet appareil. Elles conservent leurs données et leurs sept jours repartent de zéro.",
    "%@ will get a new provisioning profile from Apple, so its seven days start over. If that isn't enough, it's signed and installed again. It keeps its data.":
        "%@ recevra un nouveau profil de provisionnement d'Apple et ses sept jours repartiront de zéro. Si cela ne suffit pas, elle sera signée et installée à nouveau. Elle conserve ses données.",
    "%d apps will get new provisioning profiles from Apple, so their seven days start over. Where that isn't enough, the app is signed and installed again. They keep their data.":
        "%d apps recevront de nouveaux profils de provisionnement d'Apple et leurs sept jours repartiront de zéro. Si cela ne suffit pas pour une app, elle sera signée et installée à nouveau. Elles conservent leurs données.",
    "%@ will be signed again with your certificate and installed over the copy on this device. It keeps its data.":
        "%@ sera signée à nouveau avec votre certificat et installée par-dessus la copie présente sur cet appareil. Elle conserve ses données.",
    "%d apps will be signed again with your certificate and installed over the copies on this device. They keep their data.":
        "%d apps seront signées à nouveau avec votre certificat et installées par-dessus les copies présentes sur cet appareil. Elles conservent leurs données.",
    "%d app can be refreshed from this page.":
        "%d app peut être renouvelée depuis cette page.",
    "%d apps can be refreshed from this page.":
        "%d apps peuvent être renouvelées depuis cette page.",
    "Reload": "Recharger",
    "Waiting": "En attente",
    "In progress": "En cours",
    "Failed": "Échec",
    "%d app here has no IPA in SideInstaller, so it can't be refreshed from this page. Refresh it in whatever installed it, or import its .ipa first.":
        "%d app ici n'a pas d'IPA dans SideInstaller : elle ne peut pas être renouvelée depuis cette page. Renouvelez-la dans l'app qui l'a installée, ou importez d'abord son .ipa.",
    "%d apps here have no IPA in SideInstaller, so they can't be refreshed from this page. Refresh them in whatever installed them, or import their .ipa first.":
        "%d apps ici n'ont pas d'IPA dans SideInstaller : elles ne peuvent pas être renouvelées depuis cette page. Renouvelez-les dans l'app qui les a installées, ou importez d'abord leurs .ipa.",
    "%d app": "%d app",
    "%d apps": "%d apps",
    "%d app needs refreshing": "%d app à renouveler",
    "%d apps need refreshing": "%d apps à renouveler",
    "No sideloaded apps": "Aucune app sideloadée",
    "Nothing on this device was installed with a provisioning profile. App Store apps don't expire, so they aren't listed here.":
        "Rien sur cet appareil n'a été installé avec un profil de provisionnement. Les apps de l'App Store n'expirent pas, elles ne figurent donc pas ici.",
    "No matching profile": "Aucun profil correspondant",
    "Expires today": "Expire aujourd'hui",
    "Expires tomorrow": "Expire demain",
    "Expires in %d days — %@": "Expire dans %d jours — %@",
    "Expired %@": "Expiré le %@",
    "Unused profiles": "Profils inutilisés",
    "Issued to App IDs no installed app is running on, by whichever app or service signed them. iOS keeps each until it runs out.":
        "Émis pour des App ID sur lesquels aucune app installée ne tourne, par l'app ou le service qui les a signés. iOS garde chacun jusqu'à son expiration.",
    "Older profiles": "Profils plus anciens",
    "Bundle identifier": "Identifiant du bundle",
    "App ID": "App ID",
    "Version": "Version",
    "Profile name": "Nom du profil",
    "Team": "Équipe",
    "Team ID": "ID de l'équipe",
    "Issued": "Émis",
    "Profile UUID": "UUID du profil",
    "Capabilities": "Fonctionnalités",
    "Wildcard App ID — it covers any bundle id under it, and can't carry app-specific capabilities.":
        "App ID générique : il couvre n'importe quel bundle id en dessous et ne peut pas porter de fonctionnalités propres à une app.",
    "The device has no provisioning profile for this App ID. The app may already have stopped launching — install it again to fix that.":
        "L'appareil n'a aucun profil de provisionnement pour cet App ID. L'app a peut-être déjà cessé de se lancer — réinstallez-la pour corriger cela.",

    // MARK: - Side by Side tool

    // The tool's name is left in English everywhere, as SideStore's is.
    "Side by Side": "Side by Side",
    "Pair with their iPhone": "Jumeler avec leur iPhone",
    "Install on their iPhone": "Installer sur leur iPhone",
    "The iPhone that paired was this one. Pair from their iPhone's Settings instead. To install on this iPhone, use the Install tab.":
        "L'iPhone qui s'est jumelé est celui-ci. Jumelez depuis les Réglages de leur iPhone. Pour installer sur cet iPhone, utilisez l'onglet Installer.",
    "Enter the Apple ID to sign with, and its password.":
        "Saisissez l'Apple ID avec lequel signer, et son mot de passe.",
    "Wi-Fi is off. Both iPhones have to be on the same Wi-Fi network for this to work.":
        "Le Wi-Fi est désactivé. Les deux iPhone doivent être sur le même réseau Wi-Fi pour que cela fonctionne.",
    "The release download wasn't an IPA. GitHub may be returning an error page, so try again in a minute.":
        "Le téléchargement de la version n'était pas un IPA. GitHub renvoie peut-être une page d'erreur : réessayez dans une minute.",
    "Couldn't download the latest SideInstaller release: %@":
        "Impossible de télécharger la dernière version de SideInstaller : %@",
    "No SideInstaller IPA downloaded.": "Aucun IPA SideInstaller téléchargé.",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). One has to be revoked first. Use the Certificates tool if this is the Apple ID saved in Settings › Account, or developer.apple.com signed in as it otherwise.":
        "Apple refuse de délivrer un certificat de signature pour cet Apple ID : elle indique qu'il en existe déjà un (erreur 7460). Il faut d'abord en révoquer un. Utilisez l'outil Certificats s'il s'agit de l'Apple ID enregistré dans Réglages › Compte, sinon developer.apple.com en vous y connectant avec.",
    "Apple wouldn't register their iPhone with this Apple ID's developer team, so it won't issue a provisioning profile. %@":
        "Apple n'a pas enregistré leur iPhone auprès de l'équipe de développement de cet Apple ID, elle ne délivrera donc pas de profil de provisionnement. %@",
    "No pair record for their iPhone.":
        "Aucun enregistrement de jumelage pour leur iPhone.",
    "The link to their iPhone dropped. Start again.":
        "La liaison avec leur iPhone a été perdue. Recommencez.",
    "Set up someone else's iPhone": "Configurer l'iPhone de quelqu'un d'autre",
    "Same Wi-Fi network": "Même réseau Wi-Fi",
    "Apple ID to sign with": "Apple ID avec lequel signer",
    "Waiting for them to pair in Settings…":
        "En attente qu'ils jumellent l'iPhone dans Réglages…",
    "Waiting for them to enter the code…":
        "En attente qu'ils saisissent le code…",
    "Pair their iPhone in Settings":
        "Jumelez leur iPhone dans Réglages",
    "Their iPhone won't ask by itself. Pairing starts from its Settings.":
        "Leur iPhone ne le demandera pas de lui-même : le jumelage se lance depuis ses Réglages.",
    "On their iPhone, open Settings › Privacy & Security › Developer Mode.":
        "Sur leur iPhone, ouvrez Réglages › Confidentialité et sécurité › Mode développeur.",
    "Tap “Pair with %@”.":
        "Touchez « Jumeler avec %@ ».",
    "Enter their iPhone’s passcode if it asks for it.":
        "Saisissez le code de leur iPhone s'il le demande.",
    "Type the code that appears here into the prompt on their iPhone.":
        "Saisissez le code qui s'affiche ici dans la demande affichée sur leur iPhone.",
    "Type this into the prompt on their iPhone.":
        "Saisissez ce code dans la demande affichée sur leur iPhone.",
    "SideInstaller is already waiting for an iPhone to pair with it, from the Install tab, the Pairing page, or an earlier attempt here. Finish that pairing, or close and reopen SideInstaller, then try again.":
        "SideInstaller attend déjà qu'un iPhone se jumelle avec lui, depuis l'onglet Installer, la page Jumelage ou une tentative précédente ici. Terminez ce jumelage, ou fermez puis rouvrez SideInstaller, puis réessayez.",
    "Pairing with their iPhone didn't finish: %@":
        "Le jumelage avec leur iPhone n'a pas abouti : %@",
    "Their iPhone at %@ refused the connection. It only accepts one while Developer Mode is on, and iOS asks to confirm Developer Mode again after every restart: on their iPhone, turn it on under Settings › Privacy & Security › Developer Mode, then try again.":
        "Leur iPhone à l'adresse %@ a refusé la connexion. Il n'en accepte qu'avec le mode développeur activé, et iOS demande de le confirmer de nouveau après chaque redémarrage : sur leur iPhone, activez-le dans Réglages › Confidentialité et sécurité › Mode développeur, puis réessayez.",
    "Couldn't reach their iPhone at %@. Check that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "Impossible de joindre leur iPhone à l'adresse %@. Vérifiez que les deux iPhone sont sur le même réseau Wi-Fi et que Réseau local est activé pour SideInstaller dans les Réglages de cet iPhone. Les réseaux invités et publics empêchent souvent les appareils de communiquer entre eux.",
    "The link to their iPhone didn't come up: %@":
        "La liaison avec leur iPhone n'a pas pu s'établir : %@",
    "%d%% downloaded": "%d%% téléchargés",
    "%d%% uploaded": "%d%% envoyés",
    "Start the install": "Lancer l'installation",
    "Clear their details": "Effacer leurs informations",
    "This iPhone is still paired with theirs. Clearing forgets it.":
        "Cet iPhone est toujours jumelé avec le leur. Effacer supprime ce jumelage.",
    "On their iPhone: Settings › General › VPN & Device Management.":
        "Sur leur iPhone : Réglages › Général › VPN et gestion des appareils.",
    "Tap the Apple ID under “Developer App”, then tap Trust.":
        "Touchez l'Apple ID sous « App de développeur », puis touchez Faire confiance.",

    // MARK: - Side by Side, step by step

    "Couldn't download %@: %@": "Impossible de télécharger %@ : %@",
    "Their iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. They need to delete one, then you can try again.":
        "Leur iPhone a déjà trois apps signées avec un Apple ID gratuit, le maximum autorisé par iOS, apps expirées comprises. Ils doivent en supprimer une, puis vous pourrez réessayer.",
    "%@ is on their iPhone, but its pairing file couldn't be added (%@). Run Side by Side again, or import a pairing file in %@.":
        "%@ est sur leur iPhone, mais son fichier de jumelage n'a pas pu être ajouté (%@). Relancez Side by Side, ou importez un fichier de jumelage dans %@.",
    "Get started": "C'est parti",
    "What should go on their iPhone?": "Que faut-il installer sur leur iPhone ?",
    "Pick one. You can come back for another one later.":
        "Choisissez-en une. Vous pourrez revenir pour une autre plus tard.",
    "Which Apple ID signs it?": "Quel Apple ID la signe ?",
    "The app is signed with it, and needs it again every 7 days to keep opening. Use the iPhone owner's.":
        "L'app est signée avec cet Apple ID, et en a de nouveau besoin tous les 7 jours pour continuer à s'ouvrir. Utilisez celui du propriétaire de l'iPhone.",
    "Their Apple ID": "Leur Apple ID",
    "Recommended: they keep their apps signed with it.":
        "Recommandé : ils gardent leurs apps signées avec.",
    "My Apple ID": "Mon Apple ID",
    "Only if you'll keep their apps signed yourself: they won't have this Apple ID's password.":
        "Seulement si vous gardez vous-même leurs apps signées : ils n'auront pas le mot de passe de cet Apple ID.",
    "Used for this install only, and never saved.":
        "Utilisé uniquement pour cette installation, et jamais enregistré.",
    "Apple may send a code to their devices, so keep their iPhone close.":
        "Apple peut envoyer un code à leurs appareils : gardez leur iPhone à portée de main.",
    "Get their iPhone ready": "Préparez leur iPhone",
    "Do this on their iPhone, then start.":
        "Faites ceci sur leur iPhone, puis lancez l'installation.",
    "Connect their iPhone to the same Wi-Fi network as this one.":
        "Connectez leur iPhone au même réseau Wi-Fi que celui-ci.",
    "Turn on Developer Mode under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "Activez le Mode développeur dans Réglages › Confidentialité et sécurité › Mode développeur, et confirmez-le après le redémarrage.",
    "Unlock their iPhone and keep it next to this one.":
        "Déverrouillez leur iPhone et gardez-le à côté de celui-ci.",
    "Installing %@ on their iPhone": "Installation de %@ sur leur iPhone",
    "Waiting for their iPhone…": "En attente de leur iPhone…",
    "Looking for their iPhone…": "Recherche de leur iPhone…",
    "Handing over the pairing file…": "Transmission du fichier de jumelage…",
    "Change details": "Modifier les détails",
    "%@ is on their iPhone": "%@ est sur leur iPhone",
    "Finish on their iPhone": "À terminer sur leur iPhone",
    "This iPhone no longer keeps a pairing with theirs.":
        "Cet iPhone ne garde plus de jumelage avec le leur.",
    "Install another app": "Installer une autre app",
    "Open SideStore and sign in with the same Apple ID. Its pairing file is already in place.":
        "Ouvrez SideStore et connectez-vous avec le même Apple ID. Son fichier de jumelage est déjà en place.",
    "Open LiveContainer, go to its Settings tab, and tap “Import Certificate From SideStore”.":
        "Ouvrez LiveContainer, allez dans son onglet Settings, et touchez « Import Certificate From SideStore ».",

    // MARK: - Settings

    "Settings": "Réglages",
    "Done": "Terminé",
    "Language": "Langue",
    "App language": "Langue de l'app",
    "Main color": "Couleur principale",
    "Secondary color": "Couleur secondaire",
    "Cards, popups and quiet buttons use a dark shade of it.": "Les cartes, les fenêtres et les boutons secondaires en utilisent une nuance sombre.",
    "Custom": "Personnalisée",
    "Hex code": "Code hexadécimal",
    "Blue": "Bleu",
    "Purple": "Violet",
    "Pink": "Rose",
    "Red": "Rouge",
    "Orange": "Orange",
    "Yellow": "Jaune",
    "Green": "Vert",
    "Teal": "Bleu canard",
    "Sounds": "Sons",
    "Sound effects": "Effets sonores",
    "Auto": "Automatique",
    // The Tunnel section: starting LocalDevVPN from here.
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic — the device just isn't listening on its pairing port. That port only opens while Developer Mode is on, and iOS asks for it again after every restart: turn it on under Settings › Privacy & Security › Developer Mode, then try again. If it's already on, pair this iPhone again under “Pairing file”.":
        "Quelque chose sur %@:%d a refusé la connexion : le tunnel fonctionne donc, c'est l'appareil qui n'écoute pas sur son port de jumelage. Ce port ne s'ouvre qu'avec le mode développeur activé, et iOS le redemande après chaque redémarrage : activez-le dans Réglages › Confidentialité et sécurité › Mode développeur, puis réessayez. S'il est déjà activé, jumelez de nouveau cet iPhone depuis « Fichier de jumelage ».",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port: Developer Mode is off. Turn it on under Settings › Privacy & Security › Developer Mode (the iPhone restarts), then try again.":
        "Quelque chose sur %@:%d a refusé la connexion : le tunnel fonctionne donc, mais cet iPhone n'écoute pas sur son port de jumelage, car le mode développeur est désactivé. Activez-le dans Réglages › Confidentialité et sécurité › Mode développeur (l'iPhone redémarre), puis réessayez.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port, although Developer Mode is on. Pair this iPhone again under “Pairing file”, then try again. If it still fails, restart the iPhone.":
        "Quelque chose sur %@:%d a refusé la connexion : le tunnel fonctionne donc, mais cet iPhone n'écoute pas sur son port de jumelage, bien que le mode développeur soit activé. Jumelez de nouveau cet iPhone depuis « Fichier de jumelage », puis réessayez. Si ça échoue encore, redémarrez l'iPhone.",
    "Start LocalDevVPN when needed": "Lancer LocalDevVPN au besoin",
    "Start LocalDevVPN now": "Lancer LocalDevVPN maintenant",

    "Downloaded IPAs": "IPA téléchargés",
    "%@ used": "%@ utilisés",
    "imported": "importé",
    "No downloaded IPAs. Ones you install from the Install tab are cached here.":
        "Aucun IPA téléchargé. Ceux que vous installez depuis l'onglet Installer sont conservés ici.",
    "Downloaded %@": "Téléchargé le %@",
    "Added %@": "Ajouté %@",
    "Delete this download?": "Supprimer ce téléchargement ?",
    "Delete": "Supprimer",
    "“%@” (%@) will be removed. You can download it again any time from the Install tab.":
        "« %@ » (%@) sera supprimé. Vous pourrez le retélécharger à tout moment depuis l'onglet Installer.",
    "“%@” (%@) will be removed. SideInstaller can still refresh an app installed from it with a new provisioning profile, but can't sign the app again without this file.":
        "« %@ » (%@) sera supprimé. SideInstaller pourra toujours renouveler une app installée depuis ce fichier avec un nouveau profil de provisionnement, mais ne pourra plus la signer à nouveau sans lui.",
    "Couldn't delete %@: %@": "Impossible de supprimer %@ : %@",
    "Server": "Serveur",
    "Custom…": "Personnalisé…",
    "Server URL": "URL du serveur",
    "Anisette Server": "Serveur Anisette",
    "Starts with %@": "Commence par %@",
    "Auto starts with the server that signed in last, then tries the others, the ones most likely to work first.":
        "Le mode Automatique commence par le serveur de la dernière connexion réussie, puis essaie les autres, en commençant par ceux qui ont le plus de chances de fonctionner.",
    "Only this server is tried. If it fails, so does sign-in: choose Auto to have SideInstaller try the others.":
        "Seul ce serveur est essayé. S'il échoue, la connexion échoue aussi : choisissez Automatique pour que SideInstaller essaie les autres.",
    "Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let SideInstaller try the others when one fails.":
        "Seul le serveur choisi dans Réglages › Serveur Anisette a été essayé. Choisissez Automatique à cet endroit pour que SideInstaller essaie les autres quand l'un échoue.",
    "Apple refused the sign-in before checking your password (error -29004, “possible environment mismatch”). It isn't about your Apple ID or your password: Apple didn't accept the device details the anisette server sent. Try again later, pick another server in Settings › Anisette Server, or check for a SideInstaller update.":
        "Apple a refusé la connexion avant de vérifier votre mot de passe (erreur -29004, « possible environment mismatch »). Votre Apple ID et votre mot de passe ne sont pas en cause : Apple n'a pas accepté les informations d'appareil envoyées par le serveur Anisette. Réessayez plus tard, choisissez un autre serveur dans Réglages › Serveur Anisette, ou vérifiez s'il existe une mise à jour de SideInstaller.",
    "Device IP": "IP de l'appareil",
    "Advanced": "Avancé",
    "Refresh with profiles only": "Renouveler avec les profils seuls",
    "A refresh installs only a new provisioning profile, which saves space and time. When the new profile can't replace the old one, the app is signed and installed again as usual.":
        "Un renouvellement installe seulement un nouveau profil de provisionnement, ce qui économise de l'espace et du temps. Si le nouveau profil ne peut pas remplacer l'ancien, l'app est signée et installée à nouveau comme d'habitude.",
    "Refresh links run without asking": "Les liens de renouvellement s'exécutent sans demander",
    "A sideinstaller://refresh link then starts Refresh all as soon as it's opened, so a Shortcuts automation can run it with nobody there. Links that install or import something still ask first.":
        "Un lien sideinstaller://refresh lance alors Tout renouveler dès son ouverture, pour qu'une automatisation de Raccourcis puisse l'utiliser sans personne devant l'écran. Les liens qui installent ou importent quelque chose demandent toujours d'abord.",
    "A link asked SideInstaller to refresh every app it can, as Refresh all does. The apps keep their data. To let these links run without asking, for an automation, turn on Settings › Advanced › Refresh links run without asking.":
        "Un lien a demandé à SideInstaller de renouveler toutes les apps qu'il peut, comme le fait Tout renouveler. Les apps conservent leurs données. Pour que ces liens s'exécutent sans demander, pour une automatisation, activez Réglages › Avancé › Les liens de renouvellement s'exécutent sans demander.",
    "Clear": "Effacer",
    "Activity Log (%d)": "Journal d'activité (%d)",
    "Verbose logging": "Journal détaillé",
    "Adds the messages exchanged with iOS to the log, for tracking down a connection problem. Leave it off otherwise, as they quickly fill the log.":
        "Ajoute au journal les messages échangés avec iOS, pour identifier un problème de connexion. Le reste du temps, laissez-le désactivé, car ils remplissent vite le journal.",

    // Settings › Developer Mode: AMFI requests over the device link.
    "Developer Mode": "Mode développeur",
    "Show Developer Mode in Settings": "Afficher le mode développeur dans Réglages",
    "Turn on Developer Mode": "Activer le mode développeur",
    "Asking this iPhone…": "Interrogation de cet iPhone…",
    "Both need a link to this iPhone that already works: LocalDevVPN plus a pairing file, such as one imported on iOS 17.4 to 26. On iOS 27 the link itself needs Developer Mode, so they can't bring back a missing option there.":
        "Les deux nécessitent une liaison avec cet iPhone qui fonctionne déjà : LocalDevVPN et un fichier de jumelage, par exemple importé sous iOS 17.4 à 26. Sous iOS 27, la liaison elle-même nécessite le mode développeur : ils ne peuvent donc pas faire réapparaître l'option si elle a disparu.",
    "Turn on Developer Mode?": "Activer le mode développeur ?",
    "Turn On and Restart": "Activer et redémarrer",
    "This iPhone restarts right away. Once you unlock it, tap Turn On in the alert that appears. iOS allows this only while the iPhone has no passcode.":
        "Cet iPhone redémarre aussitôt. Une fois qu'il est déverrouillé, touchez Activer dans l'alerte qui s'affiche. iOS ne le permet que si l'iPhone n'a pas de code.",
    "Developer Mode is already on.": "Le mode développeur est déjà activé.",
    "Developer Mode now shows under Settings › Privacy & Security, near the bottom. Turn it on there, and iOS restarts to finish.":
        "Le mode développeur apparaît maintenant dans Réglages › Confidentialité et sécurité, vers le bas. Activez-le à cet endroit, et iOS redémarre pour terminer.",
    "Developer Mode is set to turn on, and this iPhone restarts now. Once you unlock it, tap Turn On.":
        "Le mode développeur va s'activer, et cet iPhone redémarre maintenant. Une fois qu'il est déverrouillé, touchez Activer.",
    "An install is already running. Wait for it to finish, then try again.":
        "Une installation est déjà en cours. Attendez qu'elle se termine, puis réessayez.",
    "iOS turns Developer Mode on from here only while this iPhone has no passcode. Tap “Show Developer Mode in Settings” and turn it on there instead.":
        "iOS n'active le mode développeur depuis ici que si cet iPhone n'a pas de code. Touchez « Afficher le mode développeur dans Réglages » et activez-le à cet endroit.",
    "This iPhone didn't take the Developer Mode request: %@":
        "Cet iPhone n'a pas accepté la demande de mode développeur : %@",

    // MARK: - Release channels & downloads

    "Stable": "Stable",
    "Nightly": "Nightly",

    // Version picker (Advanced)

    "%@ version": "Version de %@",
    "Latest": "Dernière",
    "Latest (%@)": "Dernière (%@)",
    "Couldn't load the other versions: %@": "Impossible de charger les autres versions : %@",
    "Try again": "Réessayer",

    "couldn't find the IPA in the %@ %@ release":
        "impossible de trouver l'IPA dans la version %@ de %@",
    "%@ has no %@ release right now": "%@ n'a aucune version %@ pour le moment",
    "bad asset URL": "URL de ressource incorrecte",
    "GitHub is rate-limiting this network — it isn't blocked, and the limit clears itself. Try again %@.":
        "GitHub limite les requêtes de ce réseau — il n'est pas bloqué, et la limite se réinitialise d'elle-même. Réessayez %@.",
    "GitHub answered HTTP %d%@": "GitHub a répondu HTTP %d%@",
    "GitHub isn't serving %@ right now — the repository has been taken down, moved or made private, so there's nothing to download. Nothing is wrong with this iPhone or its network.":
        "GitHub ne propose pas %@ pour le moment — le dépôt a été retiré, déplacé ou rendu privé, il n'y a donc rien à télécharger. Cet iPhone et son réseau n'y sont pour rien.",
    "couldn't reach GitHub: %@": "impossible de joindre GitHub : %@",
    "GitHub's answer wasn't release information (%@) — something on this network may have replaced it.":
        "la réponse de GitHub n'était pas les informations de version (%@) — quelque chose sur ce réseau les a peut-être remplacées.",
    "what downloaded as %@ isn't an IPA — something on this network returned a page instead, or the transfer stopped partway.":
        "ce qui a été téléchargé sous le nom %@ n'est pas un IPA — quelque chose sur ce réseau a renvoyé une page, ou le transfert s'est interrompu.",
    "that link answered HTTP %d — it isn't a direct download, or it needs a sign-in.":
        "ce lien a répondu HTTP %d — ce n'est pas un téléchargement direct, ou il exige une connexion.",
    "GitHub has no build of %@'s %@ branch to download right now.":
        "GitHub n'a pour l'instant aucune version de la branche %2$@ de %1$@ à télécharger.",
    "couldn't download %@ through nightly.link, which passes on GitHub's builds: %@":
        "impossible de télécharger %@ via nightly.link, qui relaie les versions compilées par GitHub : %@",
    "the %@ build that arrived isn't the file GitHub recorded, so it isn't installed. Try again later.":
        "la version de %@ reçue n'est pas le fichier enregistré par GitHub, elle n'est donc pas installée. Réessayez plus tard.",

    // MARK: - Engine failures

    "Two-factor verification was cancelled.":
        "La validation en deux étapes a été annulée.",
    "Incorrect Apple ID or password. Check your Apple Account email and password, then try again.":
        "Identifiant Apple ou mot de passe incorrect. Vérifiez l'e-mail et le mot de passe de votre compte Apple, puis réessayez.",
    "Apple ID sign-in failed on %@. Error: %@":
        "Échec de la connexion à l'Apple ID sur %@. Erreur : %@",
    "Apple ID sign-in failed on %@. Error via %@: %@":
        "Échec de la connexion à l'Apple ID sur %@. Erreur via %@ : %@",
    "Apple's sign-in server refused the request (HTTP 503). It isn't your password or the anisette server, so trying more servers won't help. Try again later, or update SideInstaller.":
        "Le serveur de connexion d'Apple a refusé la requête (HTTP 503). Ce n'est ni votre mot de passe ni le serveur anisette : essayer d'autres serveurs n'y changera rien. Réessayez plus tard ou mettez à jour SideInstaller.",
    "“%@” makes its anisette data with Apple's Android library, and Apple now refuses to finish signing in through those servers (error -80046), after your password and code. In Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "« %@ » produit ses données anisette avec la bibliothèque Android d'Apple, et Apple refuse désormais de terminer la connexion via ces serveurs (erreur -80046), après votre mot de passe et votre code. Dans Réglages › Serveur Anisette, choisissez Automatique ou un serveur Mac comme « SideStore (New) ».",
    "Apple refused to finish signing in (error -80046), even through a Mac anisette server, the kind it still accepted. Try again later, or check for a SideInstaller update.":
        "Apple a refusé de terminer la connexion (erreur -80046), même via un serveur anisette Mac, le type qu'il acceptait encore. Réessayez plus tard ou vérifiez s'il existe une mise à jour de SideInstaller.",
    "Apple refused to finish signing in through “%@” (error -80046). It now only accepts sign-ins through anisette servers on its macOS library: in Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "Apple a refusé de terminer la connexion via « %@ » (erreur -80046). Il n'accepte désormais que les connexions via des serveurs anisette utilisant sa bibliothèque macOS : dans Réglages › Serveur Anisette, choisissez Automatique ou un serveur Mac comme « SideStore (New) ».",
    "Apple won't send a code by text or call to this sign-in, so it was sent to your Apple devices.":
        "Apple n'envoie pas de code par SMS ou par appel pour cette connexion, il a donc été envoyé sur vos appareils Apple.",
    "Apple didn't confirm sending a code to your Apple devices. If one arrived, enter it; if not, try another way.":
        "Apple n'a pas confirmé l'envoi d'un code sur vos appareils Apple. Si vous en avez reçu un, saisissez-le ; sinon, essayez une autre méthode.",
    "SideInstaller can't reach Apple's sign-in server (gsa.apple.com), though this iPhone has an internet connection. Something is blocking it: a firewall, a DNS filter or ad blocker, Screen Time content restrictions, or another VPN app. Turn it off or try another network, then try again.":
        "SideInstaller ne parvient pas à joindre le serveur de connexion d'Apple (gsa.apple.com), alors que cet iPhone est connecté à Internet. Quelque chose le bloque : un pare-feu, un filtre DNS ou un bloqueur de publicités, les restrictions de contenu de Temps d'écran ou une autre app VPN. Désactivez-le ou essayez un autre réseau, puis réessayez.",
    "SideInstaller can't reach Apple: Cellular Data is turned off for it. Turn SideInstaller on in Settings › Cellular, or join a Wi-Fi network with internet access, then try again.":
        "SideInstaller ne parvient pas à joindre Apple : les données cellulaires sont désactivées pour l'app. Activez SideInstaller dans Réglages › Données cellulaires, ou connectez-vous à un réseau Wi-Fi avec accès à Internet, puis réessayez.",
    "SideInstaller can't reach Apple: iOS isn't letting it use Wi-Fi. In Settings › Apps › SideInstaller › Wireless Data, choose WLAN & Cellular Data, then try again.":
        "SideInstaller ne parvient pas à joindre Apple : iOS ne l'autorise pas à utiliser le Wi-Fi. Dans Réglages › Apps › SideInstaller › Données sans fil, choisissez « WLAN et données cellulaires », puis réessayez.",
    "SideInstaller can't reach Apple: a VPN set to carry all traffic is disconnected, so iOS is holding traffic back. Reconnect it, or turn off its kill switch or Connect On Demand, then try again.":
        "SideInstaller ne parvient pas à joindre Apple : un VPN configuré pour faire passer tout le trafic est déconnecté, et iOS retient donc le trafic. Reconnectez-le, ou désactivez son kill switch ou sa connexion à la demande, puis réessayez.",
    "SideInstaller can't reach Apple: this iPhone has no internet connection. Connect to Wi-Fi or turn on cellular data, then try again.":
        "SideInstaller ne parvient pas à joindre Apple : cet iPhone n'est pas connecté à Internet. Connectez-vous à un réseau Wi-Fi ou activez les données cellulaires, puis réessayez.",
    "Apple is temporarily limiting sign-ins for this Apple ID or network (HTTP 429). Trying other servers won't help, and every attempt can extend the wait, so leave it a while before signing in again.":
        "Apple limite temporairement les connexions pour cet identifiant Apple ou ce réseau (HTTP 429). Essayer d'autres serveurs n'y changera rien et chaque tentative peut prolonger l'attente : patientez un moment avant de vous reconnecter.",
    "Apple turned this sign-in down before checking the password (error -20970). Check that the Apple ID's email address has no typo. If it's right, the cause is most likely on Apple's side: a new password or more attempts won't help, and too many attempts can lock the account. Try again later.":
        "Apple a refusé cette connexion avant de vérifier le mot de passe (erreur -20970). Vérifiez que l'adresse e-mail de l'identifiant Apple ne contient pas de faute de frappe. Si elle est correcte, la cause se trouve très probablement du côté d'Apple : changer de mot de passe ou multiplier les tentatives n'y fera rien, et trop de tentatives peuvent verrouiller le compte. Réessayez plus tard.",
    "If you're sure the password is right, Apple may be limiting sign-in attempts: wait a while before trying again.":
        "Si vous êtes sûr que le mot de passe est correct, Apple limite peut-être les tentatives de connexion : patientez un moment avant de réessayer.",
    "Apple has locked this Apple Account for security reasons (error -20209), so every sign-in fails until it's unlocked. Reset its password at iforgot.apple.com, then sign in again with the new password.":
        "Apple a verrouillé ce compte Apple pour des raisons de sécurité (erreur -20209) : toute connexion échoue tant qu'il n'est pas déverrouillé. Réinitialisez son mot de passe sur iforgot.apple.com, puis reconnectez-vous avec le nouveau mot de passe.",
    "the anisette server": "le serveur anisette",
    "all %d anisette servers": "les %d serveurs anisette",
    "%d anisette servers (%d skipped)": "%d serveurs anisette (%d ignorés)",
    "Not signed in.": "Non connecté.",
    "No SideStore IPA downloaded.": "Aucun IPA de SideStore téléchargé.",
    "Signing failed: %@": "Échec de la signature : %@",
    "SideInstaller lost the connection to Apple while signing the app. Nothing is wrong with the app or your Apple ID: check the internet connection, then try again. On mobile data, Wi-Fi is more reliable.":
        "SideInstaller a perdu la connexion avec Apple pendant la signature de l'app. L'app et votre Apple ID ne sont pas en cause : vérifiez la connexion à internet, puis réessayez. En données mobiles, le Wi-Fi est plus fiable.",
    "No signed bundle to install.": "Aucun paquet signé à installer.",
    "Device link dropped — reconnect.":
        "Liaison avec l'appareil perdue — relancez la connexion.",
    "Pairing didn't finish — no pairing file yet.":
        "Le jumelage ne s'est pas terminé — il n'y a pas encore de fichier de jumelage.",
    "Pairing file missing — pairing must run first.":
        "Fichier de jumelage manquant — il faut d'abord effectuer le jumelage.",
    "Pairing file missing — generate it first.":
        "Fichier de jumelage manquant — générez-le d'abord.",
    "No pairing file yet — tap “Generate pairing file” first.":
        "Pas encore de fichier de jumelage — touchez d'abord « Générer le fichier de jumelage ».",
    "%@ isn't installed yet — install must run first.":
        "%@ n'est pas encore installé — il faut d'abord l'installer.",
    "%@ isn't a valid IPA — the download it came from probably returned an error page, or the copy stopped partway. Replace it and tap Install again.":
        "%@ n'est pas un IPA valide : le téléchargement a sans doute renvoyé une page d'erreur, ou la copie s'est arrêtée en cours de route. Remplacez-le et touchez Installer à nouveau.",
    "%@ isn't an IPA. Pick the .ipa file itself — if it looks right, the download may have saved an error page instead, or stopped partway.":
        "%@ n'est pas un IPA. Choisissez le fichier .ipa lui-même ; s'il semble correct, le téléchargement a peut-être enregistré une page d'erreur, ou s'est arrêté en route.",
    "No IPA imported yet. Tap “Import .ipa” and pick one.":
        "Aucun IPA importé pour l'instant. Touchez « Importer un .ipa » et choisissez-en un.",
    "Couldn't import %@: %@": "Impossible d'importer %@ : %@",
    "That isn't a link SideInstaller can download. Paste the whole https:// address the .ipa downloads from.":
        "SideInstaller ne peut pas télécharger ce lien. Collez l'adresse https:// complète depuis laquelle le .ipa se télécharge.",
    "That link didn't return an IPA. It has to download the file itself — a page that only links to the .ipa, or one that asks you to sign in first, arrives here as a web page.":
        "Ce lien n'a pas renvoyé d'IPA. Il doit télécharger le fichier lui-même : une page qui se contente de pointer vers le .ipa, ou qui demande d'abord une connexion, arrive ici sous forme de page web.",
    "Couldn't download that link: %@": "Impossible de télécharger ce lien : %@",
    "there's nothing to download for a custom IPA — import one first":
        "il n'y a rien à télécharger pour un IPA personnalisé — importez-en un d'abord",
    "your app": "votre app",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists, or that a request for one is still pending (error 7460). SideInstaller couldn't reuse the certificate that's already there, so it stopped instead of replacing it. See the steps above.":
        "Apple n'émettra pas de certificat de signature pour cet Apple ID : il indique qu'il en existe déjà un, ou qu'une demande est encore en attente (erreur 7460). SideInstaller n'a pas pu réutiliser le certificat déjà présent, il s'est donc arrêté au lieu de le remplacer. Voir les étapes ci-dessus.",
    " (UDID %@)": " (UDID %@)",
    "Couldn't register this iPhone%@ with your Apple ID's developer team, so Apple won't issue a provisioning profile. %@ — see the steps above.":
        "Impossible d'enregistrer cet iPhone%@ auprès de l'équipe de développement de votre Apple ID, Apple ne délivrera donc pas de profil de provisionnement. %@ — voir les étapes ci-dessus.",
    "Then come back here — this continues automatically.":
        "Revenez ensuite ici : la suite se fait toute seule.",
    "Import an .ipa first": "Importez d'abord un .ipa",
    "Tap “Import .ipa” above and pick the file — it can live anywhere the Files app can reach, including iCloud Drive or a USB drive.":
        "Touchez « Importer un .ipa » ci-dessus et choisissez le fichier : il peut se trouver partout où l'app Fichiers a accès, y compris iCloud Drive ou une clé USB.",
    "Or paste a direct download link under that button, and SideInstaller fetches the .ipa itself.":
        "Ou collez un lien de téléchargement direct sous ce bouton : SideInstaller récupère le .ipa lui-même.",
    "Or open the Files app, press and hold the .ipa, tap Share, and pick SideInstaller — that hands the file over without the picker.":
        "Ou ouvrez l'app Fichiers, maintenez le .ipa, touchez Partager et choisissez SideInstaller : le fichier arrive sans passer par le sélecteur.",
    "Or copy it into Files › On My iPhone › SideInstaller, where SideInstaller also finds it.":
        "Ou copiez-le dans Fichiers › Sur mon iPhone › SideInstaller, où SideInstaller le trouve aussi.",
    "This is the way in where GitHub is blocked: fetch the IPA on any device, bring it over, and install it here.":
        "C'est la solution là où GitHub est bloqué : récupérez l'IPA sur n'importe quel appareil, apportez-le ici et installez-le.",
    "Bring the .ipa yourself": "Apportez vous-même le .ipa",
    "%@ can't be downloaded while its GitHub repository is offline. The other apps still install as usual.":
        "%@ ne peut pas être téléchargé tant que son dépôt GitHub est hors ligne. Les autres apps s'installent comme d'habitude.",
    "To install it anyway, get its .ipa from somewhere you trust, name it %@, and copy it into Files › On My iPhone › SideInstaller.":
        "Pour l'installer quand même, récupérez son .ipa auprès d'une source de confiance, nommez-le %@ et copiez-le dans Fichiers › Sur mon iPhone › SideInstaller.",
    "Then tap Install again — SideInstaller uses your file instead of downloading one.":
        "Touchez ensuite à nouveau Installer — SideInstaller utilise votre fichier au lieu d'en télécharger un.",
    "Tap “Get the .ipa” below and save the file, or download it on another device and bring it over.":
        "Touchez « Obtenir le .ipa » ci-dessous et enregistrez le fichier, ou téléchargez-le sur un autre appareil et transférez-le ici.",
    "Back in SideInstaller, pick Custom .ipa under Install, tap “Import .ipa” and choose the file. SideInstaller recognizes %@ and sets it up just like its own download.":
        "De retour dans SideInstaller, choisissez IPA personnalisé sous Installer, touchez « Importer un .ipa » et sélectionnez le fichier. SideInstaller reconnaît %@ et le configure comme s'il l'avait téléchargé lui-même.",
    "Get the .ipa": "Obtenir le .ipa",
    "That code didn't match": "Ce code ne correspond pas",
    "Tap “Pair with SideInstaller” again for a new code.":
        "Touchez à nouveau « Jumeler avec SideInstaller » pour obtenir un nouveau code.",
    "In Settings, tap “Pair with SideInstaller” again.":
        "Dans Réglages, touchez à nouveau « Jumeler avec SideInstaller ».",
    "Type the new 6-digit code SideInstaller shows you. It isn’t your iPhone’s passcode, and the old code no longer works.":
        "Saisissez le nouveau code à 6 chiffres affiché par SideInstaller. Ce n'est pas le code de déverrouillage de votre iPhone, et l'ancien code ne fonctionne plus.",
    "Pair this iPhone in Settings": "Jumelez cet iPhone dans Réglages",
    "Open the Settings app, then go to Privacy & Security › Developer Mode.":
        "Ouvrez l'app Réglages, puis allez dans Confidentialité et sécurité › Mode développeur.",
    "Tap “Pair with SideInstaller”.": "Touchez « Jumeler avec SideInstaller ».",
    "Enter your iPhone’s passcode if it asks for it.":
        "Saisissez le code de votre iPhone s'il vous le demande.",
    "Come back to SideInstaller, read the code it shows you, then type that same code into the prompt in Settings.":
        "Revenez dans SideInstaller, notez le code qu'il affiche, puis saisissez ce même code dans la demande affichée dans Réglages.",
    "Type the code that appears at the top of the screen into the prompt in Settings. If none appears, come back to SideInstaller to read it.":
        "Saisissez le code qui s'affiche en haut de l'écran dans la demande affichée dans Réglages. S'il n'apparaît pas, revenez dans SideInstaller pour le lire.",
    "Allow notifications when SideInstaller asks: that's how the pairing code reaches you in Settings.":
        "Autorisez les notifications quand SideInstaller le demande : c'est ainsi que le code de jumelage vous parvient dans Réglages.",

    // The pairing Live Activity
    "Privacy & Security › Developer Mode › Pair with SideInstaller":
        "Confidentialité et sécurité › Mode développeur › Jumeler avec SideInstaller",
    "Paired": "Jumelé",
    "Tap to return to SideInstaller.": "Touchez pour revenir dans SideInstaller.",

    // The install's progress outside the app
    "Installing %@": "Installation de %@",
    "Paused": "En pause",
    "Open SideInstaller to finish the install.":
        "Ouvrez SideInstaller pour terminer l'installation.",
    "Check the App IDs it needs, then tap Install.":
        "Vérifiez les App ID nécessaires, puis touchez Installer.",
    "Tap Trust": "Touchez Faire confiance",
    "Unlock this iPhone and tap Trust when it asks.":
        "Déverrouillez cet iPhone et touchez Faire confiance quand il le demande.",

    "A signing certificate already exists": "Un certificat de signature existe déjà",
    "Apple returned error 7460: this Apple ID already has an iOS development certificate, or a request for one is still pending.":
        "Apple a renvoyé l'erreur 7460 : cet Apple ID possède déjà un certificat de développement iOS, ou une demande est encore en attente.",
    "SideInstaller couldn't reuse it. That happens when the certificate was issued somewhere else — AltStore, SideStore, Sideloadly or Xcode on another device — so the private key it needs isn't on this iPhone.":
        "SideInstaller n'a pas pu le réutiliser. Cela arrive quand le certificat a été émis ailleurs — AltStore, SideStore, Sideloadly ou Xcode sur un autre appareil — la clé privée nécessaire n'est donc pas sur cet iPhone.",
    "Use “Revoke and retry” above, or open Certificates in the Tools tab, tap “Load certificates”, and revoke it there.":
        "Utilise « Révoquer et réessayer » ci-dessus, ou ouvre Certificats dans l'onglet Outils, touche « Charger les certificats » et révoque-le là.",
    "Revoking is permanent: every app already signed with that certificate stops launching, on every device.":
        "La révocation est définitive : toutes les apps déjà signées avec ce certificat cessent de se lancer, sur tous les appareils.",
    "Alternatively, sign in with a different (or spare) Apple ID above, then tap Install again.":
        "Vous pouvez aussi vous connecter ci-dessus avec un autre Apple ID (ou un compte de secours), puis toucher à nouveau Installer.",

    // MARK: - Guide cards

    // Guide: reset a locked Apple Account

    "Reset your Apple Account password": "Réinitialisez le mot de passe de votre compte Apple",
    "Apple has locked this Apple Account for security reasons, often after too many sign-in attempts. Every sign-in fails until it's unlocked, so tapping Install again won't help yet.":
        "Apple a verrouillé ce compte Apple pour des raisons de sécurité, souvent après trop de tentatives de connexion. Toute connexion échoue tant qu'il n'est pas déverrouillé : toucher à nouveau Installer ne servira à rien pour l'instant.",
    "Open iForgot, enter this Apple Account's email, and follow Apple's steps to unlock it and reset its password.":
        "Ouvrez iForgot, saisissez l'e-mail de ce compte Apple et suivez les étapes d'Apple pour le déverrouiller et réinitialiser son mot de passe.",
    "Back in SideInstaller, open Settings › Account, swipe left on this Apple ID, tap Edit, and enter the new password.":
        "De retour dans SideInstaller, ouvrez Réglages › Compte, balayez cet Apple ID vers la gauche, touchez Modifier et saisissez le nouveau mot de passe.",
    "Then tap Install again.": "Touchez ensuite à nouveau Installer.",
    "Open iForgot": "Ouvrir iForgot",
    "Apple won't let this Apple Account use developer services because of its owner's age (error 1102). Sign in with an adult's Apple Account instead.":
        "Apple n'autorise pas ce compte Apple à utiliser les services pour développeurs en raison de l'âge de son titulaire (erreur 1102). Connectez-vous plutôt avec le compte Apple d'un adulte.",
    "This Apple ID has no App IDs left (error 9120). A free Apple ID can register 10 a week, and each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "Cet Apple ID n'a plus d'App ID disponibles (erreur 9120). Un Apple ID gratuit peut en enregistrer 10 par semaine, et chacun compte pendant 7 jours : attendez que certains expirent ou connectez-vous avec un autre Apple ID.",
    "This iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. Delete one of them, then try again.":
        "Cet iPhone a déjà trois apps signées avec un Apple ID gratuit, le maximum autorisé par iOS, apps expirées comprises. Supprimez-en une, puis réessayez.",
    "This Apple Account can't sign apps":
        "Ce compte Apple ne peut pas signer d'apps",
    "Apple only lets adults use the developer services SideInstaller signs apps with, and it reports that this Apple Account belongs to someone younger (error 1102).":
        "Apple réserve aux adultes les services pour développeurs avec lesquels SideInstaller signe les apps, et indique que ce compte Apple appartient à une personne plus jeune (erreur 1102).",
    "Sign in with an adult's Apple Account instead: open Settings › Account and add it there.":
        "Connectez-vous plutôt avec le compte Apple d'un adulte : ouvrez Réglages › Compte et ajoutez-le.",
    "Apple won't let this Apple Account use developer services until its email address is verified (error 2160). Verify it at account.apple.com, then try again.":
        "Apple n'autorise pas ce compte Apple à utiliser les services pour développeurs tant que son adresse e-mail n'est pas vérifiée (erreur 2160). Vérifiez-la sur account.apple.com, puis réessayez.",
    "Verify your Apple Account's email":
        "Vérifiez l'e-mail de votre compte Apple",
    "Apple won't let this Apple Account sign apps until its email address is verified (error 2160). Signing in again or through another anisette server won't change that.":
        "Apple n'autorise pas ce compte Apple à signer des apps tant que son adresse e-mail n'est pas vérifiée (erreur 2160). Se reconnecter ou passer par un autre serveur anisette n'y changera rien.",
    "Sign in at account.apple.com with this Apple Account and verify its email address when Apple asks. Apple sends the code or link to that address, so check its spam folder too.":
        "Connectez-vous à account.apple.com avec ce compte Apple et vérifiez son adresse e-mail quand Apple le demande. Apple envoie le code ou le lien à cette adresse : pensez aussi à regarder dans les spams.",
    "Open Apple Account":
        "Ouvrir le compte Apple",
    "No App IDs left this week": "Plus d'App ID cette semaine",
    "Every app SideInstaller signs needs an App ID, which its extensions share. A free Apple ID can register 10 a week, and each one counts for 7 days.":
        "Chaque app que SideInstaller signe a besoin d'un App ID, que ses extensions partagent. Un Apple ID gratuit peut en enregistrer 10 par semaine, et chacun compte pendant 7 jours.",
    "They can't be deleted sooner. Wait until some expire, then tap Install again.":
        "Ils ne peuvent pas être supprimés plus tôt. Attendez que certains expirent, puis touchez à nouveau Installer.",
    "Or sign in with a different (or spare) Apple ID in Settings › Account, then tap Install again.":
        "Ou connectez-vous avec un autre Apple ID (ou un compte de secours) dans Réglages › Compte, puis touchez à nouveau Installer.",
    "Three sideloaded apps already": "Déjà trois apps sideloadées",
    "iOS allows three apps signed with a free Apple ID on an iPhone at a time, and it refused a fourth.":
        "iOS autorise trois apps signées avec un Apple ID gratuit à la fois sur un iPhone, et en a refusé une quatrième.",
    "Expired apps count too. Delete one you no longer need from the Home Screen.":
        "Les apps expirées comptent aussi. Supprimez de l'écran d'accueil une app dont vous n'avez plus besoin.",
    "Not on the Home Screen? Tools › Sideloaded apps lists them all. Delete it from the App Library, or in Settings › General › iPhone Storage.":
        "Pas sur l'écran d'accueil ? Outils › Apps sideloadées les liste toutes. Supprimez-la depuis la bibliothèque d'apps, ou dans Réglages › Général › Stockage iPhone.",

    // Guide: import a pairing file

    "Import a pairing file": "Importer un fichier de jumelage",
    "iOS %@ is the first version an iPhone can pair with itself on. On this one the pairing file has to be made on a computer.":
        "iOS %@ est la première version où un iPhone peut se jumeler tout seul. Sur celui-ci, le fichier de jumelage doit être créé sur un ordinateur.",
    "On a Mac, Windows PC or Linux box, plug this iPhone in, trust the computer, and run jitterbugpair (or “pymobiledevice3 lockdown pair”).":
        "Sur un Mac, un PC Windows ou Linux, branchez cet iPhone, faites confiance à l'ordinateur et lancez jitterbugpair (ou « pymobiledevice3 lockdown pair »).",
    "Send the file it writes — a .mobiledevicepairing or .plist — to this iPhone, by AirDrop, iCloud Drive or a cable.":
        "Envoyez le fichier obtenu — un .mobiledevicepairing ou .plist — vers cet iPhone, par AirDrop, iCloud Drive ou un câble.",
    "Come back here, tap “Import pairing file”, and pick it. Everything after that works as it does on iOS %@.":
        "Revenez ici, touchez « Importer le fichier de jumelage » et choisissez-le. Ensuite, tout fonctionne comme sur iOS %@.",
    "Get jitterbugpair": "Télécharger jitterbugpair",
    "Get idevice_pair": "Télécharger idevice_pair",
    "Make a remote pairing file": "Créer un fichier « Remote pairing »",
    "Come back here, tap “Replace” on the Pairing file card, and pick it.":
        "Revenez ici, touchez « Remplacer » sur la carte « Fichier de jumelage » et choisissez-le.",
    "On a Mac, Windows PC or Linux box, open idevice_pair, plug this iPhone in, and tap Trust if it asks. Pick it, choose “Remote pairing”, click “Create”, and keep this iPhone unlocked until it's done.":
        "Sur un Mac, un PC Windows ou Linux, ouvrez idevice_pair, branchez cet iPhone et faites confiance à l'ordinateur s'il le demande. Sélectionnez-le, choisissez « Remote pairing », cliquez sur « Create » et gardez cet iPhone déverrouillé jusqu'à la fin.",
    "Click “Save to file…” and send the file to this iPhone, by AirDrop, iCloud Drive or a cable. A pairing file exported from iLoader works too.":
        "Cliquez sur « Save to file… » et envoyez le fichier vers cet iPhone, par AirDrop, iCloud Drive ou un câble. Un fichier de jumelage exporté depuis iLoader fonctionne aussi.",

    // MARK: - Revoke-and-retry (Apple error 7460)

    "A certificate already exists": "Un certificat existe déjà",
    "Apple won't issue a second signing certificate for this Apple ID. Revoking the one it already has lets the install continue — but it can't be undone.":
        "Apple n'émettra pas un second certificat de signature pour cet Apple ID. Révoquer celui qui existe déjà permet de poursuivre l'installation, mais c'est irréversible.",
    "Loading certificates": "Chargement des certificats",
    "Revoke and retry": "Révoquer et réessayer",
    "Which certificate should be revoked?": "Quel certificat faut-il révoquer ?",
    "Apple reports a certificate on this Apple ID, but none came back in the list. It may be a request that's still pending — wait a few minutes and tap Install again.":
        "Apple signale un certificat sur cet Apple ID, mais la liste est revenue vide. C'est peut-être une demande encore en attente : attends quelques minutes puis touche Installer à nouveau.",
    "Every app already signed with the certificate you pick will stop launching, on every device — including apps installed by AltStore, SideStore, or a computer. This can't be undone. The install retries straight afterwards.":
        "Toutes les apps déjà signées avec le certificat choisi cesseront de se lancer, sur tous les appareils — y compris celles installées par AltStore, SideStore ou depuis un ordinateur. C'est irréversible. L'installation reprend juste après.",
    " (expired)": " (expiré)",
    " (signed SideInstaller)": " (a signé SideInstaller)",
    "Revoking the certificate SideInstaller itself is signed with stops it from opening too, until it's installed again.":
        "Révoquer le certificat avec lequel SideInstaller lui-même est signé l'empêche aussi de s'ouvrir, jusqu'à ce qu'il soit réinstallé.",

    "Couldn't register this device": "Impossible d'enregistrer cet appareil",
    "Your Apple ID has hit its limit of registered devices. Free accounts can only register a handful of devices per year and can't remove old ones until the year resets.":
        "Votre Apple ID a atteint sa limite d'appareils enregistrés. Les comptes gratuits ne peuvent enregistrer qu'un petit nombre d'appareils par an et ne peuvent pas retirer les anciens avant la réinitialisation annuelle.",
    "Easiest fix: put a different (or spare) Apple ID in the fields above, then tap Install again.":
        "Solution la plus simple : saisissez un autre Apple ID (ou un compte de secours) dans les champs ci-dessus, puis touchez à nouveau Installer.",
    "SideInstaller couldn't add this iPhone to your Apple ID's developer team automatically. Tapping Install again often works — Apple's developer service is sometimes briefly unavailable.":
        "SideInstaller n'a pas pu ajouter automatiquement cet iPhone à l'équipe de développement de votre Apple ID. Toucher à nouveau Installer suffit souvent : le service développeur d'Apple est parfois brièvement indisponible.",
    "If it keeps failing, add the device by hand. Its UDID is:":
        "Si l'erreur persiste, ajoutez l'appareil à la main. Son UDID est :",
    "Paste that into the “Register a Device” form in the Apple Developer portal (this requires a paid Apple Developer account), then tap Install again.":
        "Collez-le dans le formulaire « Register a Device » du portail Apple Developer (cela nécessite un compte Apple Developer payant), puis touchez à nouveau Installer.",
    "Open device list": "Ouvrir la liste des appareils",

    "Last step: trust %@": "Dernière étape : faire confiance à %@",
    "Open Settings › General › VPN & Device Management.":
        "Ouvrez Réglages › Général › VPN et gestion des appareils.",
    "Tap your Apple ID under “Developer App”, then tap Trust.":
        "Touchez votre Apple ID sous « App de développeur », puis touchez Faire confiance.",
    "Open %@ from your Home Screen — you're done.":
        "Ouvrez %@ depuis votre écran d'accueil — c'est terminé.",

    "Import the certificate into LiveContainer": "Importez le certificat dans LiveContainer",
    "Open LiveContainer from your Home Screen.":
        "Ouvrez LiveContainer depuis votre écran d'accueil.",
    "Tap the Settings tab.": "Touchez l'onglet Settings.",
    "Tap “Import Certificate From SideStore”.":
        "Touchez « Import Certificate From SideStore ».",
    "Wrong device IP": "Mauvaise IP d’appareil",
    "If you changed LocalDevVPN's addresses, copy its Device IP here — including the /32, if it shows one.":
        "Si vous avez modifié les adresses de LocalDevVPN, copiez ici son Device IP — y compris le /32, s'il en affiche un.",

    // MARK: - About

    "About": "À propos",
    "Version %@ (%@)": "Version %@ (%@)",
    "SideInstaller installs SideStore and LiveContainer straight onto your iPhone, with no PC involved.":
        "SideInstaller installe SideStore et LiveContainer directement sur votre iPhone, sans PC.",

    "Links": "Liens",
    "Source code": "Code source",
    "Support the project": "Soutenir le projet",
    "Crypto": "Crypto",
    "Donation wallets for Bitcoin, Ethereum and Solana.":
        "Portefeuilles de dons pour Bitcoin, Ethereum et Solana.",
    "Crypto donations": "Dons en crypto",
    "Donations are entirely optional. They don't buy anything, unlock any feature or get you anything in return; they're just a way to say thanks if SideInstaller has helped you.":
        "Les dons sont entièrement facultatifs. Ils n'achètent rien, ne débloquent aucune fonction et ne donnent droit à rien en retour : c'est simplement une façon de dire merci si SideInstaller vous a aidé.",
    "Coin": "Monnaie",
    "Network: %@": "Réseau : %@",
    "QR code for the %@ address": "Code QR de l'adresse %@",
    "Copied": "Copié",
    "Send each coin only on the network shown. Crypto sent on another network can't be recovered.":
        "N'envoyez chaque monnaie que sur le réseau indiqué. Les cryptos envoyées sur un autre réseau sont irrécupérables.",

    "Developers": "Développeurs",
    "Special thanks": "Remerciements",
    "For idevice, the library SideInstaller talks to your iPhone through. None of this exists without it.":
        "Pour idevice, la bibliothèque avec laquelle SideInstaller communique avec votre iPhone. Rien de tout cela n’existerait sans elle.",
    "For the support, and for spotting the bugs that got fixed because of it.":
        "Pour le soutien et pour avoir repéré les bugs qui ont ensuite été corrigés.",
    "For the Japanese translation.": "Pour la traduction japonaise.",
    "For the Korean translation.": "Pour la traduction coréenne.",
    "For the Turkish translation.": "Pour la traduction turque.",

    "Built with": "Construit avec",
    "The open source work this app is built on:":
        "Le travail open source sur lequel cette app repose :",
    "Pairing, the tunnel and the install itself. By jkcoxson, MIT.":
        "L’appairage, le tunnel et l’installation elle-même. Par jkcoxson, MIT.",
    "Apple ID sign in, certificates and signing on the device. By nab138, MIT.":
        "La connexion à l’Apple ID, les certificats et la signature sur l’appareil. Par nab138, MIT.",
    "The code signer isideload uses for each app. By Dadoum, LGPL-2.1.":
        "Le signataire de code qu’isideload utilise pour chaque app. Par Dadoum, LGPL-2.1.",
    "The sideloading app this installs for you.":
        "L’app de sideloading que celle-ci installe pour vous.",
    "Runs sideloaded apps without spending an app slot on each one.":
        "Exécute les apps sideloadées sans consommer un emplacement pour chacune.",
    "The developer disk image location spoofing mounts. Mirrored by doronz88.":
        "L’image disque développeur que monte la simulation de position. Miroir de doronz88.",

    "Where to get it": "Où le télécharger",
    "Only the builds on the official install page and repository are mine. Anyone can fork the source, add a credential stealer and ship it under the same name and icon — so don't trust your Apple ID to a copy from anywhere else.":
        "Seules les versions publiées sur la page d’installation et le dépôt officiels sont les miennes. N’importe qui peut forker le code, y ajouter un voleur d’identifiants et le diffuser sous le même nom et la même icône : ne confiez pas votre Apple ID à une copie trouvée ailleurs.",
    "Install page": "Page d’installation",
    "Terms": "Conditions",

    // MARK: - Madeira

    "%@ needs iOS %@ or later. This iPhone runs iOS %@.":
        "%@ nécessite iOS %@ ou une version ultérieure. Cet iPhone utilise iOS %@.",
    "%@ needs iOS %@ or later. Their iPhone runs iOS %@.":
        "%@ nécessite iOS %@ ou une version ultérieure. Leur iPhone utilise iOS %@.",
    "Open Madeira from your Home Screen.": "Ouvrez Madeira depuis votre écran d'accueil.",
    "In its setup, under “Set up JIT”, pick “In-app with pairing file”: SideInstaller already put the file there, so tap “Continue”.":
        "Dans sa configuration, sous « Set up JIT », choisissez « In-app with pairing file » : SideInstaller y a déjà placé le fichier, touchez donc « Continue ».",
    "In its setup, under “Set up JIT”, pick how this iPhone gets JIT.":
        "Dans sa configuration, sous « Set up JIT », choisissez comment cet iPhone obtient le JIT.",
    "Its signing lasts 7 days. Before they run out, refresh it here under Tools › Sideloaded apps.":
        "Sa signature dure 7 jours. Avant qu'ils ne soient écoulés, renouvelez-la ici dans Outils › Apps sideloadées.",
    "This pairing file has no RPPairing record, the only kind %@ reads.":
        "Ce fichier de jumelage ne contient pas d'enregistrement RPPairing, le seul type que %@ lit.",
    "Runs Windows PC games on your iPhone. By Will Faust, GPL-3.0.":
        "Fait tourner les jeux PC Windows sur votre iPhone. Par Will Faust, GPL-3.0.",

    // MARK: - App ID cost

    "App IDs for this app": "App IDs de cette app",
    "Cost": "Coût",
    "Left now": "Restants",
    "Left after": "Restants après",
    "New App IDs": "Nouveaux App IDs",
    "This Apple ID doesn't have enough App IDs left: this app needs %d, and %d are left. Each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "Il ne reste pas assez d'App IDs à cet Apple ID : cette app en demande %d et il en reste %d. Chacun compte pendant 7 jours, alors attendez que certains expirent ou connectez-vous avec un autre Apple ID.",
    "The next one frees up on %@.": "Le prochain se libère le %@.",
    "Your Apple ID already has every App ID this app needs, so installing it uses none.":
        "Votre Apple ID a déjà tous les App IDs dont cette app a besoin, donc l'installer n'en utilise aucun.",
    "Signing registers one App ID for the app, and its extensions share it. It counts for 7 days.":
        "La signature enregistre un seul App ID pour l'app, que ses extensions partagent. Il compte pendant 7 jours.",
    "This Apple ID can register %d a week.":
        "Cet Apple ID peut en enregistrer %d par semaine.",

    // MARK: - Links (sideinstaller://install, sideinstaller://pairingFile)

    "Install from a link?": "Installer depuis un lien ?",
    "Download and install": "Télécharger et installer",
    "SideInstaller will download this .ipa, then sign it with your Apple ID and install it. Only go ahead if you trust where the link came from.":
        "SideInstaller va télécharger ce .ipa, le signer avec votre Apple ID et l'installer. Ne continuez que si vous faites confiance à la provenance du lien.",
    "It replaces %@, the custom .ipa you have now.": "Il remplace %@, l'IPA personnalisé actuel.",
    "Use SideStore's pairing file?": "Utiliser le fichier de jumelage de SideStore ?",
    "Import this pairing file?": "Importer ce fichier de jumelage ?",
    "Import": "Importer",
    "SideStore sent back the pairing file it has. SideInstaller will connect to this iPhone with it.":
        "SideStore a renvoyé le fichier de jumelage qu'il possède. SideInstaller s'en servira pour se connecter à cet iPhone.",
    "A link sent SideInstaller a pairing file. Only import it if you asked for one: SideInstaller will connect to this iPhone with it.":
        "Un lien a envoyé un fichier de jumelage à SideInstaller. Ne l'importez que si vous l'avez demandé : SideInstaller s'en servira pour se connecter à cet iPhone.",
    "It replaces %@.": "Il remplace %@.",
    "It replaces the pairing file in use now.": "Il remplace le fichier de jumelage utilisé actuellement.",
    "Get it from SideStore": "Le récupérer depuis SideStore",
    "SideStore opens and sends back the pairing file it has.":
        "SideStore s'ouvre et renvoie le fichier de jumelage qu'il possède.",
    "SideStore isn't installed on this iPhone, so there's no pairing file to get from it.":
        "SideStore n'est pas installé sur cet iPhone, il n'y a donc aucun fichier de jumelage à récupérer.",
    "SideInstaller takes the pairing file LiveContainer's built-in SideStore has.":
        "SideInstaller prend le fichier de jumelage du SideStore intégré à LiveContainer.",
    "This is the pairing file LiveContainer's built-in SideStore has. SideInstaller will connect to this iPhone with it.":
        "Voici le fichier de jumelage du SideStore intégré à LiveContainer. SideInstaller s'en servira pour se connecter à cet iPhone.",
    "In LiveContainer's Multitask Mode, SideInstaller can't open the built-in SideStore's files. Open SideInstaller in LiveContainer without Multitask Mode, then try again, or tap “Import pairing file” and pick the file your computer made.":
        "En mode multitâche de LiveContainer, SideInstaller ne peut pas ouvrir les fichiers du SideStore intégré. Ouvrez SideInstaller dans LiveContainer sans le mode multitâche, puis réessayez, ou touchez « Importer le fichier de jumelage » et choisissez le fichier créé par votre ordinateur.",
    "Inside LiveContainer, SideStore can't send its pairing file back to SideInstaller, and LiveContainer's built-in SideStore has none that SideInstaller can use. Tap “Import pairing file” and pick the file your computer made, or import one into SideStore first, then try again here.":
        "Dans LiveContainer, SideStore ne peut pas renvoyer son fichier de jumelage à SideInstaller, et le SideStore intégré à LiveContainer n'en a aucun que SideInstaller puisse utiliser. Touchez « Importer le fichier de jumelage » et choisissez le fichier créé par votre ordinateur, ou importez-en d'abord un dans SideStore, puis réessayez ici.",
    "That install link has no .ipa in it. It needs ?url= followed by the https:// address the .ipa downloads from.":
        "Ce lien d'installation ne contient aucun .ipa. Il lui faut ?url= suivi de l'adresse https:// d'où se télécharge le .ipa.",
    "That link was meant to carry a pairing file, but what it holds can't be read.":
        "Ce lien devait contenir un fichier de jumelage, mais son contenu est illisible.",
    "That link carries a file, but it isn't a pairing file.":
        "Ce lien contient un fichier, mais ce n'est pas un fichier de jumelage.",

    // MARK: - Report a problem

    "Report a problem": "Signaler un problème",
    "Report this problem": "Signaler ce problème",
    "Opens a GitHub issue with this app's details, its log and crash logs.":
        "Ouvre un ticket GitHub avec les infos de l'app, son journal et les rapports de plantage.",
    "What happened?": "Que s'est-il passé ?",
    "What were you doing, and what went wrong?": "Que faisiez-vous, et qu'est-ce qui n'a pas marché ?",
    "Say what you tapped, what you expected and what happened instead. English is best, but any language is fine.":
        "Dites ce que vous avez touché, ce que vous attendiez et ce qui s'est passé à la place. L'anglais est préférable, mais toute langue convient.",
    "Included": "Inclus",
    "Device": "Appareil",
    "App": "App",
    "Stopped at": "Arrêtée à",
    "not connected": "non connecté",
    "none": "aucun",
    "made on this iPhone": "créé sur cet iPhone",
    "Runs inside LiveContainer": "Exécuté dans LiveContainer",
    "on": "activé",
    "off": "désactivé",
    "unknown": "inconnu",
    "yes": "oui",
    "no": "non",
    "latest": "la plus récente",
    "custom server": "serveur personnalisé",
    "Auto, starts with %@": "Auto, commence par %@",
    "Error": "Erreur",
    "Activity log": "Journal d'activité",
    "%d lines": "%d lignes",
    "Your Apple ID, device name, serial numbers and keys are taken out of the log first.":
        "L'identifiant Apple, le nom de l'appareil, les numéros de série et les clés sont d'abord retirés du journal.",
    "Crash logs": "Rapports de plantage",
    "Looking for crash logs …": "Recherche des rapports de plantage …",
    "Look for crash logs on this iPhone": "Chercher les rapports de plantage sur cet iPhone",
    "Look again": "Chercher à nouveau",
    "No crash logs from SideStore, LiveContainer or Madeira in the last %d days.":
        "Aucun rapport de plantage de SideStore, LiveContainer ou Madeira ces %d derniers jours.",
    "Open a GitHub issue": "Ouvrir un ticket GitHub",
    "Share the report": "Partager le rapport",
    "Preview the report": "Aperçu du rapport",
    "Report": "Rapport",
    "The issue opens filled in. When the log is too long for that, SideInstaller copies it for you to paste at the end of the issue. The whole report is also saved in %@.":
        "Le ticket s'ouvre déjà rempli. Si le journal est trop long pour ça, SideInstaller le copie pour que vous le colliez à la fin du ticket. Le rapport complet est aussi enregistré dans %@.",
    "Files › On My iPhone": "Fichiers › Sur mon iPhone",
    "Copy the full log": "Copier le journal complet",
    "Paste the log into the issue": "Colle le journal dans le ticket",
    "Open GitHub": "Ouvrir GitHub",
    "The full log is too long to fill in, so SideInstaller copied it. On GitHub, tap the end of the text, choose Paste, then submit the issue.":
        "Le journal complet est trop long pour être rempli automatiquement, alors SideInstaller l'a copié. Sur GitHub, touche la fin du texte, choisis Coller, puis envoie le ticket.",
    "Describe the problem above first.": "Décris d'abord le problème ci-dessus.",
    "Couldn't save the report: %@": "Impossible d'enregistrer le rapport : %@",

    // MARK: - Official download check

    "Did you download SideInstaller from sideinstaller.net?":
        "Avez-vous téléchargé SideInstaller depuis sideinstaller.net ?",
    "SideInstaller is open source, so anyone can publish a modified copy that steals the Apple ID typed into it. Only sideinstaller.net is official.":
        "SideInstaller est open source : n'importe qui peut publier une copie modifiée qui vole l'identifiant Apple saisi. Seul sideinstaller.net est officiel.",
    "Yes, from sideinstaller.net":
        "Oui, depuis sideinstaller.net",
    "No, or I'm not sure":
        "Non, ou je ne suis pas sûr",
    "Don't sign in with this copy":
        "Ne vous connectez pas avec cette copie",
    "Copies from anywhere other than sideinstaller.net are unofficial and may have been changed to steal your Apple ID. Delete this one and install SideInstaller from sideinstaller.net, then sign in there.":
        "Les copies provenant d'ailleurs que sideinstaller.net ne sont pas officielles et ont pu être modifiées pour voler votre identifiant Apple. Supprimez celle-ci, installez SideInstaller depuis sideinstaller.net, puis connectez-vous dans cette version.",
    "Open sideinstaller.net":
        "Ouvrir sideinstaller.net",
    "Back":
        "Retour",
    "I understand the risks":
        "Je comprends les risques",
    "Use an unofficial copy?":
        "Utiliser une copie non officielle ?",
    "If this copy was changed, it can send your Apple ID and password to someone else. Continue only if you trust where it came from.":
        "Si cette copie a été modifiée, elle peut envoyer votre identifiant Apple et votre mot de passe à quelqu'un d'autre. Ne continuez que si vous faites confiance à sa provenance.",

    // MARK: - Side by Side: their address, and the pairing file SideInstaller gets

    "Couldn't reach their iPhone at %@. Check the address (Settings › Wi-Fi › ⓘ on their iPhone), that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "Impossible de joindre leur iPhone à l'adresse %@. Vérifiez l'adresse (Réglages › Wi-Fi › ⓘ sur leur iPhone), que les deux iPhone sont sur le même réseau Wi-Fi et que Réseau local est activé pour SideInstaller dans les Réglages de cet iPhone. Les réseaux invités et publics empêchent souvent les appareils de communiquer entre eux.",
    "Their iPhone": "Leur iPhone",
    "They tapped “Don't Trust” on their iPhone. Start again, and have them tap Trust.":
        "Ils ont touché « Ne pas faire confiance » sur leur iPhone. Recommencez et demandez-leur de toucher Faire confiance.",
    "Pairs from its Settings": "Se jumelle depuis ses Réglages",
    "Waiting for them to tap Trust…": "En attente qu'ils touchent Faire confiance…",
    "Tap Trust on their iPhone": "Touchez Faire confiance sur leur iPhone",
    "On their iPhone: Settings › Wi-Fi › ⓘ next to the network, then “IP Address”.":
        "Sur leur iPhone : Réglages › Wi-Fi › ⓘ à côté du réseau, puis « Adresse IP ».",
    "Unlock their iPhone, then tap Trust in the prompt that comes up.":
        "Déverrouillez leur iPhone, puis touchez Faire confiance dans la demande qui s'affiche.",
    "This iPhone is %@, so theirs will look similar.": "Cet iPhone est %@, le leur y ressemblera.",
    "“%@” isn't an IPv4 address. It should look like 192.168.1.42.":
        "« %@ » n'est pas une adresse IPv4. Elle doit ressembler à 192.168.1.42.",
    "Do you have the device's IP?": "Avez-vous l'adresse IP de l'appareil ?",
    "Optional": "Facultatif",
    "SideInstaller asks their iPhone to pair directly. Needed below iOS 27.":
        "SideInstaller demande directement à leur iPhone de se jumeler. Nécessaire avant iOS 27.",
    "Their iPhone pairs from its own Settings, which needs iOS 27.":
        "Leur iPhone se jumelle depuis ses propres Réglages, ce qui nécessite iOS 27.",
    "IP address": "Adresse IP",
    "Their iPhone runs iOS %@. From iOS 26.4 on, SideInstaller can't use the pairing their iPhone gives over Wi-Fi, so it needs a pairing file made on a computer.":
        "Leur iPhone est sous iOS %@. À partir d'iOS 26.4, SideInstaller ne peut pas utiliser le jumelage que leur iPhone donne via le Wi-Fi ; il lui faut donc un fichier de jumelage créé sur un ordinateur.",
    "Open SideInstaller. Its pairing file is already in place.":
        "Ouvrez SideInstaller. Son fichier de jumelage est déjà en place.",
    "Open SideInstaller and import a pairing file made on a computer.":
        "Ouvrez SideInstaller et importez un fichier de jumelage créé sur un ordinateur.",
    "%@ is an address this iPhone already holds. Side by Side installs onto someone else's iPhone, so use theirs. To install on this one, use the Install tab.":
        "%@ est une adresse que cet iPhone possède déjà. Side by Side installe sur l'iPhone de quelqu'un d'autre : utilisez le sien. Pour installer sur celui-ci, utilisez l'onglet Installer.",
    "Their iPhone runs iOS %@. From iOS 26.4 on, %@ can't use the pairing their iPhone gives over Wi-Fi. iOS 27 pairs from its own Settings instead, which works: update their iPhone, then try again and answer No when asked for its IP.":
        "Leur iPhone est sous iOS %@. À partir d'iOS 26.4, %@ ne peut pas utiliser le jumelage que leur iPhone donne via le Wi-Fi. iOS 27 se jumelle plutôt depuis ses propres Réglages, ce qui fonctionne : mettez à jour leur iPhone, puis réessayez en répondant Non quand son IP est demandée.",

    // MARK: - AltStore

    "couldn't reach %@: %@":
        "impossible de joindre %@ : %@",
    "%@ answered HTTP %d":
        "%@ a répondu HTTP %d",
    "%@'s list of apps couldn't be read (%@). Something on this network may have replaced it.":
        "impossible de lire la liste d'apps de %@ (%@). Quelque chose sur ce réseau l'a peut-être remplacée.",
    "the %@ that arrived isn't the file %@ lists, so it isn't installed. Try again later.":
        "le %@ reçu n'est pas le fichier indiqué par %@, il n'est donc pas installé. Réessayez plus tard.",
    "%@ lists no version of %@ that runs on iOS %@.":
        "%@ ne propose aucune version de %@ compatible avec iOS %@.",
    "Open AltStore from your Home Screen and sign in with your Apple ID.":
        "Ouvrez AltStore depuis votre écran d'accueil et connectez-vous avec votre Apple ID.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings. Its pairing file is already in place, so the setup skips pairing.":
        "Pour installer et renouveler des apps sans ordinateur, touchez « Set up Remote AltServer » dans les réglages d'AltStore. Son fichier de jumelage est déjà en place, la configuration saute donc le jumelage.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings and follow its steps.":
        "Pour installer et renouveler des apps sans ordinateur, touchez « Set up Remote AltServer » dans les réglages d'AltStore et suivez les étapes.",
    "Open AltStore and sign in with the same Apple ID.":
        "Ouvrez AltStore et connectez-vous avec le même Apple ID.",

    // MARK: - Developer team

    "Free · %@": "Gratuite · %@",
    "Paid · %@": "Payante · %@",
    "This Apple Account is on %d developer teams. Pick the one that signs.":
        "Ce compte Apple fait partie de %d équipes de développement. Choisissez celle qui signe.",
    "Which Team?": "Quelle équipe ?",
    "Signed this copy of SideInstaller": "A signé cette copie de SideInstaller",
    "A free team's apps last 7 days; a paid team's last a year.":
        "Les apps d'une équipe gratuite durent 7 jours ; celles d'une équipe payante, un an.",
    "An app installed with another team isn't replaced: signing it with this one installs a second copy.":
        "Une app installée avec une autre équipe n'est pas remplacée : la signer avec celle-ci en installe une deuxième copie.",
    "SideInstaller remembers the pick for this Apple ID. To pick again, open Settings › Account, swipe the Apple ID left and tap Team.":
        "SideInstaller retient ce choix pour cet Apple ID. Pour choisir à nouveau, ouvrez Réglages › Compte, balayez l'Apple ID vers la gauche et touchez Équipe.",
    "No developer team was picked, so the sign-in stopped.":
        "Aucune équipe de développement n'a été choisie, la connexion s'est donc arrêtée.",
    "Your Apple Account is on more than one developer team. Open SideInstaller and pick the one that signs.":
        "Votre compte Apple fait partie de plusieurs équipes de développement. Ouvrez SideInstaller et choisissez celle qui signe.",
    "Pick the team again?": "Choisir l'équipe à nouveau ?",
    "Pick Again": "Choisir à nouveau",
    "The next sign-in with “%@” asks which developer team signs.":
        "La prochaine connexion avec « %@ » demandera quelle équipe de développement signe.",
    // Shortcuts actions (ShortcutsSupport.swift and the *Shortcuts.swift files).
    "%@ can't be refreshed: SideInstaller has no IPA to sign it again from. Refresh it in whatever installed it, or import its .ipa into SideInstaller first.":
        "Impossible de renouveler %@ : SideInstaller n'a pas d'IPA pour la signer à nouveau. Renouvelez-la dans l'app qui l'a installée, ou importez d'abord son .ipa dans SideInstaller.",
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Install it again from the Install tab, with that IPA or a newer one. It keeps its data.":
        "Cette fois, %@ doit être signée à nouveau, et SideInstaller n'a pas l'IPA depuis lequel elle a été installée. Réinstallez-la depuis l'onglet Installer, avec cet IPA ou un plus récent. Elle conserve ses données.",
    "%@ is installed.":
        "%@ est installé.",
    "Apple is asking you to finish signing in. Continue in SideInstaller to answer it.":
        "Apple vous demande de terminer la connexion. Continuez dans SideInstaller pour y répondre.",
    "LocalDevVPN is connected.":
        "LocalDevVPN est connecté.",
    "LocalDevVPN isn't connected. Continue in SideInstaller to connect it.":
        "LocalDevVPN n'est pas connecté. Continuez dans SideInstaller pour le connecter.",
    "No route is playing.":
        "Aucun itinéraire n'est en cours de lecture.",
    "Open SideInstaller and accept its terms first.":
        "Ouvrez d'abord SideInstaller et acceptez ses conditions.",
    "Hand over SideInstaller's pairing file? Whoever holds it can install apps on this iPhone, read their data and debug them. Only continue if you trust where it's going.":
        "Remettre le fichier de jumelage de SideInstaller ? Quiconque le détient peut installer des apps sur cet iPhone, lire leurs données et les déboguer. Ne continuez que si vous faites confiance à sa destination.",
    "Pick where the route starts, or set a location first.":
        "Choisissez le point de départ de l'itinéraire, ou définissez d'abord une position.",
    "Route started: %@, about %@.":
        "Itinéraire lancé : %@, environ %@.",
    "That place has no coordinates. Pick it on the map, or type its address.":
        "Ce lieu n'a pas de coordonnées. Choisissez-le sur la carte, ou saisissez son adresse.",
    "The install didn't start. Open SideInstaller to see why.":
        "L'installation n'a pas démarré. Ouvrez SideInstaller pour en voir la raison.",

    // MARK: - Sources

    "Suggested":
        "Suggestions",

    "Paste the link of a SideStore or AltStore source, or of a .json source file. Its apps, their updates and release notes show here.":
        "Collez le lien d'une source SideStore ou AltStore, ou d'un fichier source .json. Ses apps, leurs mises à jour et leurs notes de version s'affichent ici.",

    "Sources":
        "Sources",
    "Add a source":
        "Ajouter une source",
    "Add":
        "Ajouter",
    "Apps":
        "Apps",
    "Updates":
        "Mises à jour",
    "Update":
        "Mettre à jour",
    "Your sources":
        "Vos sources",
    "All sources":
        "Toutes les sources",
    "Check for updates":
        "Rechercher des mises à jour",
    "Copy link":
        "Copier le lien",
    "Source options":
        "Options de la source",
    "Loading…":
        "Chargement…",
    "What's new":
        "Nouveautés",
    "Version history":
        "Historique des versions",
    "This version has no release notes.":
        "Cette version n'a pas de notes de version.",
    "%d update":
        "%d mise à jour",
    "%d updates":
        "%d mises à jour",
    "%d source":
        "%d source",
    "%d sources":
        "%d sources",
    "Update to %@":
        "Mettre à jour vers %@",
    "Install %@ %@?":
        "Installer %@ %@ ?",
    "Version %@ · from %@":
        "Version %@ · de %@",
    "%@ installed · %@ available":
        "%@ installée · %@ disponible",
    "%@ installed · up to date":
        "%@ installée · à jour",
    "That source is already added.":
        "Cette source est déjà ajoutée.",
    "The source answered with HTTP %d.":
        "La source a répondu avec HTTP %d.",
    "Couldn't reach the source: %@":
        "Impossible de joindre la source : %@",
    "That isn't a source link. Paste the whole https:// address of the source.":
        "Ce n'est pas un lien de source. Collez l'adresse https:// complète de la source.",
    "That link didn't return a source. It has to be the source's JSON file itself.":
        "Ce lien n'a pas renvoyé de source. Il doit pointer vers le fichier JSON de la source lui-même.",
    "Downloads the IPA from the source, then signs it with your Apple ID and installs it, as a custom .ipa would be.":
        "Télécharge l'IPA depuis la source, puis la signe avec votre identifiant Apple et l'installe, comme un .ipa personnalisé.",
    "This version is older than the newest one. It's installed over the copy on this iPhone, which may not open data a newer version saved.":
        "Cette version est plus ancienne que la dernière. Elle est installée par-dessus la copie de cet iPhone, qui risque de ne pas ouvrir les données enregistrées par une version plus récente.",
    "This version is older than the one on this iPhone (%@). Installed over it, it may not open data the newer version saved.":
        "Cette version est plus ancienne que celle de cet iPhone (%@). Installée par-dessus, elle risque de ne pas ouvrir les données enregistrées par la version plus récente.",

    // MARK: - JIT

    "%@ has the JIT memory it asked for, so SideInstaller let go of it. JIT stays on until it quits.":
        "%@ a obtenu la mémoire JIT qu'elle demandait, SideInstaller s'est donc détaché. Le JIT reste actif jusqu'à ce que l'app se ferme.",
    "%@ of JIT memory prepared": "%@ de mémoire JIT préparée",
    "%d app can use JIT": "%d app peut utiliser le JIT",
    "%d apps can use JIT": "%d apps peuvent utiliser le JIT",
    "Search by name or bundle ID": "Rechercher par nom ou bundle id",
    "Attach and detach": "Attacher et détacher",
    "Attaching the debugger": "Attachement du débogueur",
    "Auto: %@": "Automatique : %@",
    "Connecting to this iPhone's debugger": "Connexion au débogueur de cet iPhone",
    "Couldn't open %@ under the debugger: %@": "Impossible d'ouvrir %@ sous le débogueur : %@",
    "Couldn't reach the debugger on this iPhone: %@":
        "Impossible de joindre le débogueur de cet iPhone : %@",
    "Enable JIT": "Activer le JIT",
    "JIT is on for %@ until it quits.": "Le JIT est actif pour %@ jusqu'à sa fermeture.",
    "JIT is on. SideInstaller stays attached while %@ runs: keep SideInstaller in the background, since closing it ends JIT.":
        "Le JIT est actif. SideInstaller reste attaché pendant que %@ tourne : laissez SideInstaller en arrière-plan, car le fermer met fin au JIT.",
    "JIT needs Developer Mode. Turn it on under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "Le JIT nécessite le Mode développeur. Activez-le dans Réglages › Confidentialité et sécurité › Mode développeur, et confirmez-le après le redémarrage.",
    "JIT on for %@": "JIT actif pour %@",
    "Legacy": "Ancien",
    "No app on this iPhone is signed for development, which a debugger needs. Install the app with SideStore or SideInstaller, which sign apps that way, then load the apps again.":
        "Aucune app de cet iPhone n'est signée pour le développement, ce dont un débogueur a besoin. Installez l'app avec SideStore ou SideInstaller, qui signent les apps ainsi, puis rechargez les apps.",
    "No apps can use JIT": "Aucune app ne peut utiliser le JIT",
    "Opening %@": "Ouverture de %@",
    "Quit %@": "Quitter %@",
    "The debugger couldn't attach to %@ (%@). Install it again with SideStore or SideInstaller, which sign apps so a debugger can attach.":
        "Le débogueur n'a pas pu s'attacher à %@ (%@). Réinstallez-la avec SideStore ou SideInstaller, qui signent les apps pour qu'un débogueur puisse s'y attacher.",
    "The debugger lost %@ (%@). Open it with JIT again.":
        "Le débogueur a perdu %@ (%@). Rouvrez-la avec le JIT.",
    "Universal": "Universel",

    // MARK: - Mobile Data Mode (beta)

    "Next, SideInstaller signs in to Apple, downloads the app and has Apple sign it, which needs the internet.":
        "SideInstaller va maintenant se connecter à Apple, télécharger l'app et la faire signer par Apple, ce qui demande Internet.",
    "Next, SideInstaller signs in to Apple, which needs the internet.":
        "SideInstaller va maintenant se connecter à Apple, ce qui demande Internet.",
    "Next, Apple signs the app, which needs the internet.":
        "Apple va maintenant signer l'app, ce qui demande Internet.",
    "Next, SideInstaller downloads the developer disk image, which needs the internet.":
        "SideInstaller va maintenant télécharger l'image disque développeur, ce qui demande Internet.",
    "Next, Apple signs the developer disk image for this iPhone, which needs the internet.":
        "Apple va maintenant signer l'image disque développeur pour cet iPhone, ce qui demande Internet.",
    "Try Mobile Data Mode?":
        "Essayer le Mode données cellulaires ?",
    "Mobile Data Mode works around that with Airplane Mode: you turn it on while SideInstaller connects, and off again when SideInstaller needs the internet. SideInstaller tells you when.":
        "Le Mode données cellulaires contourne cela avec le mode Avion : vous l'activez pendant que SideInstaller se connecte, puis le désactivez quand SideInstaller a besoin d'Internet. SideInstaller vous dit quand.",
    "Wi-Fi is the stable way, and the safer one. To use it, turn on Wi-Fi and try again.":
        "Le Wi-Fi est la méthode stable, et la plus sûre. Pour l'utiliser, activez le Wi-Fi et réessayez.",
    "Try Mobile Data Mode":
        "Essayer le Mode données cellulaires",
    "Use Wi-Fi Instead":
        "Utiliser le Wi-Fi",
    "Turn on Airplane Mode":
        "Activez le mode Avion",
    "The connection SideInstaller kept has closed, so it needs a new one.":
        "La connexion que SideInstaller gardait s'est fermée, il lui en faut donc une nouvelle.",
    "Open Control Center: swipe down from the top-right corner of the screen.":
        "Ouvrez le centre de contrôle : balayez vers le bas depuis le coin supérieur droit de l'écran.",
    "Come back to SideInstaller. It carries on by itself.":
        "Revenez dans SideInstaller. Il continue tout seul.",
    "Then pair this iPhone with SideInstaller in Settings, as usual.":
        "Jumelez ensuite cet iPhone avec SideInstaller dans Réglages, comme d'habitude.",
    "Connecting in Airplane Mode":
        "Connexion en mode Avion",
    "Keep Airplane Mode on until SideInstaller asks you to turn it off.":
        "Gardez le mode Avion activé jusqu'à ce que SideInstaller vous demande de le désactiver.",
    "Turn off Airplane Mode":
        "Désactivez le mode Avion",
    "SideInstaller is connected, and keeps its connection once mobile data is back.":
        "SideInstaller est connecté et garde sa connexion quand les données cellulaires reviennent.",
    "Open Control Center again.":
        "Rouvrez le centre de contrôle.",
    "Tap Airplane Mode to turn it off.":
        "Touchez Mode Avion pour le désactiver.",
    "Come back to SideInstaller. It carries on once mobile data is back.":
        "Revenez dans SideInstaller. Il continue dès que les données cellulaires reviennent.",
    "You can turn off Airplane Mode":
        "Vous pouvez désactiver le mode Avion",
    "SideInstaller is done with Airplane Mode for now, and keeps its connection for what you do next. Turn Airplane Mode off whenever you like.":
        "SideInstaller n'a plus besoin du mode Avion pour l'instant et garde sa connexion pour la suite. Désactivez le mode Avion quand vous voulez.",
    "Waiting for Airplane Mode…":
        "En attente du mode Avion…",
    "Waiting for mobile data…":
        "En attente des données cellulaires…",
    "This iPhone is on mobile data. Continue in SideInstaller to use Mobile Data Mode.":
        "Cet iPhone utilise les données cellulaires. Continuez dans SideInstaller pour utiliser le Mode données cellulaires.",
    "Mobile data":
        "Données cellulaires",
    "Mobile Data Mode":
        "Mode données cellulaires",

    // My apps: the apps SideInstaller installed.
    "My apps":
        "Mes apps",
    "No apps yet":
        "Aucune app pour l'instant",
    "Apps SideInstaller installs show up here, with how long they have left.":
        "Les apps installées par SideInstaller apparaissent ici, avec le temps qu'il leur reste.",
    "Its IPA is gone. Install it again to refresh it.":
        "Son IPA n'est plus là. Réinstallez-la pour la renouveler.",

    // MARK: - Connecting: this iPhone by itself, and the backup connection for when that fails
    "iOS refused the connection to %@ on this iPhone, before anything was sent. It does that for this iPhone's own addresses, like the tunnel's own end. Device IP, in Settings › Backup connection, has to be the tunnel's other end: 10.7.0.1, the default. If it already is, turn Loopback off and on again, then try again.":
        "iOS a refusé la connexion à %@ sur cet iPhone, avant que quoi que ce soit ne soit envoyé. Il le fait pour les adresses de cet iPhone lui-même, comme l’extrémité du tunnel côté iPhone. L’IP de l’appareil, dans Réglages › Connexion de secours, doit être l’autre extrémité du tunnel : 10.7.0.1, la valeur par défaut. Si c’est déjà le cas, désactivez puis réactivez Loopback, puis réessayez.",
    "This iPhone hung up on the connection as soon as it opened. From iOS 26.4 on it does that to lockdown pairing files, like this one. Pair this iPhone with itself instead: tap “Regenerate” under Tools › Pairing, or tap Install, which pairs it first.":
        "Cet iPhone a coupé la connexion dès son ouverture. Depuis iOS 26.4, il le fait avec les fichiers de jumelage lockdown, comme celui-ci. Jumelez plutôt cet iPhone avec lui-même : touchez « Régénérer » dans Outils › Jumelage, ou touchez Installer, qui le jumelle d'abord.",
    "This iPhone hung up on the connection as soon as it opened. Since iOS 26.4 it does that to lockdown pairing files, like this one, so a new one of the same kind won't help. A remote pairing file still works: on a computer, open idevice_pair, choose “Remote pairing”, click “Create”, then “Save to file…”, and import the file under “Pairing file”.":
        "Cet iPhone a coupé la connexion dès son ouverture. Depuis iOS 26.4, il le fait avec les fichiers de jumelage lockdown, comme celui-ci : en refaire un du même type n'y changera rien. Un fichier de jumelage « Remote pairing » fonctionne toujours : sur un ordinateur, ouvrez idevice_pair, choisissez « Remote pairing », cliquez sur « Create » puis sur « Save to file… », et importez le fichier dans « Fichier de jumelage ».",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, or turn on Airplane Mode with %@ connected, then try again.":
        "Cet iPhone utilise les données cellulaires, et iOS garde alors son port de jumelage fermé : %@:%d a donc refusé la connexion. Connectez-vous au Wi-Fi, ou activez le mode Avion avec %@ connecté, puis réessayez.",
    "LocalDevVPN isn't installed, and it's gone from the App Store. Use Loopback in WireGuard instead: SideInstaller's Settings show how, under Backup connection.":
        "LocalDevVPN n'est pas installé, et il a été retiré de l'App Store. Utilisez plutôt Loopback dans WireGuard : les Réglages de SideInstaller expliquent comment, dans Connexion de secours.",
    "This iPhone hung up on the connection: from iOS 26.4 on, it does that to lockdown pairing files like this one. See the steps above.":
        "Cet iPhone a coupé la connexion : depuis iOS 26.4, il le fait avec les fichiers de jumelage lockdown comme celui-ci. Voir les étapes ci-dessus.",
    "Device IP is %@, one of this iPhone's own addresses, and iOS won't let an app connect to those. In Settings › Backup connection, set Device IP back to 10.7.0.1, the default: the tunnel's other end, not its own.":
        "L’IP de l’appareil est %@, l’une des adresses de cet iPhone, et iOS ne laisse aucune app s’y connecter. Dans Réglages › Connexion de secours, remettez l’IP de l’appareil à 10.7.0.1, la valeur par défaut : l’autre extrémité du tunnel, pas celle de cet iPhone.",
    "Join Wi-Fi": "Connectez-vous au Wi-Fi",
    "SideInstaller connects to this iPhone over Wi-Fi. In the Settings app, open Wi-Fi and join a network.":
        "SideInstaller se connecte à cet iPhone par le Wi-Fi. Dans l'app Réglages, ouvrez Wi-Fi et rejoignez un réseau.",
    "No Wi-Fi around? In the Settings app, open Personal Hotspot and turn on “Allow Others to Join”. Nobody has to join it.":
        "Pas de Wi-Fi ? Dans l'app Réglages, ouvrez Partage de connexion et activez « Autoriser d'autres utilisateurs ». Personne n'a besoin de s'y connecter.",
    "Couldn't connect to this iPhone": "Connexion à cet iPhone impossible",
    "Add Loopback to it from SideInstaller: Settings › Backup connection.":
        "Ajoutez-y Loopback depuis SideInstaller : Réglages › Connexion de secours.",
    "The address in Settings › Backup connection › Device IP is one this iPhone already holds, so there's nothing at the other end to connect to.":
        "L’adresse indiquée dans Réglages › Connexion de secours › IP de l’appareil est déjà celle de cet iPhone : il n’y a donc rien à l’autre bout auquel se connecter.",
    "If you reach GitHub through a VPN or proxy app, turn it on, then tap Install again.":
        "Si vous accédez à GitHub via une app VPN ou proxy, activez-la, puis touchez de nouveau Installer.",
    "Then tap Install.": "Touchez ensuite Installer.",
    "From iOS 26.4 on it has to be a remote pairing file: this iPhone hangs up on apps that use a lockdown one, like jitterbugpair's.":
        "Depuis iOS 26.4, ce doit être un fichier « Remote pairing » : cet iPhone coupe la connexion avec les apps qui utilisent un fichier lockdown, comme celui de jitterbugpair.",
    "The pairing file you imported is a lockdown one. Since iOS 26.4, this iPhone hangs up on apps that use those, so it can't connect, and a new one of the same kind won't either.":
        "Le fichier de jumelage que vous avez importé est de type lockdown. Depuis iOS 26.4, cet iPhone coupe la connexion avec les apps qui utilisent ces fichiers : il ne permet donc pas de se connecter, et un nouveau fichier du même type non plus.",
    "WireGuard is on, but nothing comes back through it. Turn on the tunnel named Loopback in it, then try again.":
        "WireGuard est activé, mais rien n'en revient. Activez-y le tunnel nommé Loopback, puis réessayez.",
    "Turn on Loopback": "Activer Loopback",
    "Set up Loopback": "Configurer Loopback",
    "Loopback is off": "Loopback est désactivé",
    "Wi-Fi off": "Wi-Fi désactivé",
    "iOS only lets SideInstaller connect to this iPhone through a loopback VPN. You set it up once.":
        "iOS ne laisse SideInstaller se connecter à cet iPhone qu'à travers un VPN de bouclage. Vous ne le configurez qu'une fois.",
    "Loopback isn't on. Turn it on in WireGuard, then try again. If you haven't set it up yet, SideInstaller's Settings show how, under Backup connection.":
        "Loopback n'est pas activé. Activez-le dans WireGuard, puis réessayez. Si vous ne l'avez pas encore configuré, les Réglages de SideInstaller expliquent comment, sous Connexion de secours.",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, then try again.":
        "SideInstaller se connecte à cet iPhone par le Wi-Fi. Rejoignez un réseau, puis réessayez.",
    "SideInstaller connects to this iPhone over Wi-Fi, with Loopback on. With a lockdown pairing file made on a computer, it needs no VPN.":
        "SideInstaller se connecte à cet iPhone par le Wi-Fi, avec Loopback activé. Avec un fichier de jumelage lockdown créé sur un ordinateur, il n'a besoin d'aucun VPN.",
    "Ready": "Prêt",
    "Backup connection on": "Connexion de secours activée",
    "No Wi-Fi or hotspot": "Ni Wi-Fi ni partage de connexion",
    "Couldn't connect": "Connexion impossible",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, or turn on Personal Hotspot, then try again.":
        "SideInstaller se connecte à cet iPhone par le Wi-Fi. Rejoignez un réseau, ou activez le Partage de connexion, puis réessayez.",
    "Try the other network first: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot.":
        "Essayez d'abord l'autre réseau : le Partage de connexion si vous êtes en Wi-Fi, ou le Wi-Fi si vous utilisez le Partage de connexion.",
    "SideInstaller couldn't connect to this iPhone. Try the other network: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot. If that doesn't work either, set up the backup connection: it's in SideInstaller's Settings, under Backup connection.":
        "SideInstaller n'a pas pu se connecter à cet iPhone. Essayez l'autre réseau : le Partage de connexion si vous êtes en Wi-Fi, ou le Wi-Fi si vous utilisez le Partage de connexion. Si cela ne marche pas non plus, configurez la connexion de secours : elle est dans les Réglages de SideInstaller, sous Connexion de secours.",
    "SideInstaller connects to this iPhone over Wi-Fi. No Wi-Fi around? Turn on Personal Hotspot instead: nobody has to join it.":
        "SideInstaller se connecte à cet iPhone par le Wi-Fi. Pas de Wi-Fi ? Activez plutôt le Partage de connexion : personne n'a besoin de s'y connecter.",
    "Use the backup connection": "Utiliser la connexion de secours",
    "Still not connecting? Use the backup connection:":
        "Toujours pas de connexion ? Utilisez la connexion de secours :",
    "You only need this when SideInstaller can't connect to this iPhone by itself.":
        "Vous n'en avez besoin que si SideInstaller ne peut pas se connecter tout seul à cet iPhone.",
    "Loopback is a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "Loopback est un VPN que vous activez dans l'app gratuite WireGuard. Il reste sur cet iPhone et ne transporte que la connexion de SideInstaller, pas votre trafic Internet.",
    "It goes through Loopback, a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "Elle passe par Loopback, un VPN que vous activez dans l'app gratuite WireGuard. Il reste sur cet iPhone et ne transporte que la connexion de SideInstaller, pas votre trafic Internet.",
    "Loopback works only on Wi-Fi, and only while SideInstaller is open.":
        "Loopback ne fonctionne qu'en Wi-Fi, et seulement tant que SideInstaller est ouvert.",
    "iOS runs one VPN at a time, so turning on Loopback turns off any other.":
        "iOS n'exécute qu'un seul VPN à la fois : activer Loopback désactive donc tout autre VPN.",
    "Backup connection": "Connexion de secours",
    "This iPhone is on mobile data, and iOS doesn't accept new connections over %@ then.":
        "Cet iPhone utilise les données cellulaires, et iOS n'accepte alors aucune nouvelle connexion par %@.",
    "Wi-Fi or Personal Hotspot is simpler: with either on, SideInstaller connects by itself. Turn one on and try again.":
        "Le Wi-Fi ou le Partage de connexion est plus simple : avec l'un des deux, SideInstaller se connecte tout seul. Activez-en un et réessayez.",
    "Use Wi-Fi or Hotspot Instead": "Utiliser le Wi-Fi ou le partage",
    "Tap Airplane Mode to turn it on. Leave Wi-Fi off and %@ connected.":
        "Touchez Mode Avion pour l'activer. Laissez le Wi-Fi désactivé et %@ connecté.",
    "Airplane Mode is on, but %@ isn't connected. Connect it again.":
        "Le mode Avion est activé, mais %@ n'est pas connecté. Reconnectez-le.",
    "Connection": "Connexion",
    "Backup app": "App de secours",
    "This iPhone": "Cet iPhone",
    "SideInstaller connects to this iPhone by itself, over Wi-Fi or Personal Hotspot. The backup connection is only for when that doesn't work.":
        "SideInstaller se connecte tout seul à cet iPhone, par le Wi-Fi ou le Partage de connexion. La connexion de secours ne sert que lorsque cela ne marche pas.",
    "For where Apple is only reached through another VPN: iOS runs one VPN at a time. An install over the backup connection then waits while you switch to your VPN for the Apple sign-in, the download and the signing, and again while you switch back to Loopback to install.":
        "Pour les endroits où Apple n'est joignable qu'à travers un autre VPN : iOS n'exécute qu'un VPN à la fois. Une installation par la connexion de secours attend alors que vous passiez à votre VPN pour la connexion à Apple, le téléchargement et la signature, puis de nouveau que vous reveniez à Loopback pour installer.",
    "Where the backup connection finds this iPhone. Leave it at 10.7.0.1 unless you changed LocalDevVPN's addresses.":
        "Là où la connexion de secours trouve cet iPhone. Laissez 10.7.0.1, sauf si vous avez modifié les adresses de LocalDevVPN.",
    "Started only when SideInstaller can't connect to this iPhone by itself.":
        "Lancé seulement quand SideInstaller ne peut pas se connecter tout seul à cet iPhone.",
    "Needs Wi-Fi on their iPhone": "Nécessite le Wi-Fi sur leur iPhone",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback: SideInstaller connects through it.":
        "Installez WireGuard depuis l'App Store et ajoutez Loopback depuis sideinstaller.net/loopback : SideInstaller se connecte par lui.",
    "Keep their iPhone on Wi-Fi: SideInstaller works over it.":
        "Gardez leur iPhone en Wi-Fi : c'est par là que SideInstaller fonctionne.",

    // MARK: - Loopback: WireGuard, in place of LocalDevVPN
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, then try again: WireGuard stops in Airplane Mode, so it can't loop the connection back on mobile data.":
        "Cet iPhone utilise les données cellulaires, et iOS garde alors son port de jumelage fermé : %@:%d a donc refusé la connexion. Connectez-vous au Wi-Fi, puis réessayez : WireGuard s'arrête en mode Avion, il ne peut donc pas renvoyer la connexion avec les données cellulaires.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. Check that Loopback is the VPN that's on and that Developer Mode is on (Settings › Privacy & Security › Developer Mode), then try again. If it still fails, restart the iPhone.":
        "Quelque chose sur %@:%d a accepté la connexion mais n'a pas répondu comme le port de jumelage de cet iPhone, et aucun autre port n'a répondu comme tel non plus. Vérifiez que le VPN activé est bien Loopback et que le mode développeur est activé (Réglages › Confidentialité et sécurité › Mode développeur), puis réessayez. Si ça échoue encore, redémarrez l'iPhone.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. The iPhone's pairing service isn't answering. Close any other pairing or sideloading app, tap “Regenerate” under Tools › Pairing to pair this iPhone again, then try again. If it still fails, restart the iPhone and check that Loopback is the VPN that's on.":
        "Quelque chose sur %@:%d a accepté la connexion mais n'a pas répondu comme le port de jumelage de cet iPhone, et aucun autre port n'a répondu comme tel non plus. Le service de jumelage de l'iPhone ne répond pas. Fermez toute autre app de jumelage ou de sideloading, touchez « Régénérer » dans Outils › Jumelage pour jumeler à nouveau cet iPhone, puis réessayez. Si ça échoue encore, redémarrez l'iPhone et vérifiez que le VPN activé est bien Loopback.",
    "Get WireGuard from the App Store.": "Installez WireGuard depuis l'App Store.",
    "Turn on Loopback in it. Then come back here — this continues automatically.":
        "Activez Loopback dans l'app. Revenez ensuite ici : la suite se fait toute seule.",
    "Close the other app": "Fermer l'autre app",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't.":
        "WireGuard est activé, mais une autre app lui répond (SideStore ou siboot), donc SideInstaller ne peut pas le faire.",
    "Swipe that app away in the App Switcher.":
        "Balayez cette app vers le haut dans le sélecteur d'apps.",
    "Set it back to 10.7.0.1, the default: the tunnel's other end, which Loopback hands back to this iPhone. The tunnel's own end is the address the VPN app shows as this iPhone's.":
        "Remettez-la à 10.7.0.1, la valeur par défaut : l’autre extrémité du tunnel, que Loopback renvoie à cet iPhone. L’extrémité du tunnel lui-même est l’adresse que l’app VPN affiche comme celle de cet iPhone.",
    "If you reach GitHub through a VPN or proxy app, turn off Loopback and turn that one on: iOS runs only one VPN at a time.":
        "Si vous accédez à GitHub via une app VPN ou proxy, désactivez Loopback et activez celle-ci : iOS n'exécute qu'un seul VPN à la fois.",
    "Turn Loopback back on, then tap Install.": "Réactivez Loopback, puis touchez Installer.",
    "Madeira renews its own signing from now on, when it's open and Loopback is connected. SideInstaller gave it a sign-in for that: a token for Apple's developer service, not your password. Madeira can forget it under Settings › Signing.":
        "Désormais, Madeira renouvelle lui-même sa signature, quand il est ouvert et que Loopback est connecté. SideInstaller lui a donné une connexion pour cela : un jeton pour le service développeur d'Apple, pas votre mot de passe. Madeira peut l'oublier dans Settings › Signing.",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't. Close that app: swipe it away in the App Switcher. Then try again.":
        "WireGuard est activé, mais une autre app lui répond (SideStore ou siboot), donc SideInstaller ne peut pas le faire. Fermez cette app : balayez-la vers le haut dans le sélecteur d'apps. Puis réessayez.",
    "Tap Share Loopback.conf, pick WireGuard, and allow the VPN configuration.":
        "Touchez Partager Loopback.conf, choisissez WireGuard, puis autorisez la configuration VPN.",
    "Turn on Loopback in WireGuard, then come back here.":
        "Activez Loopback dans WireGuard, puis revenez ici.",
    "Share Loopback.conf": "Partager Loopback.conf",
    "Still have LocalDevVPN? Connecting it works too.":
        "Vous avez encore LocalDevVPN ? Le connecter fonctionne aussi.",
    "iOS hands SideInstaller its own crashes the next time it opens. Crash logs from SideStore, LiveContainer and Madeira are read from this iPhone.":
        "iOS transmet à SideInstaller ses propres plantages à sa prochaine ouverture. Les rapports de plantage de SideStore, LiveContainer et Madeira sont lus sur cet iPhone.",
    "LocalDevVPN didn't open, so it isn't installed. It's gone from the App Store: use Loopback in WireGuard instead.":
        "LocalDevVPN ne s'est pas ouvert : il n'est donc pas installé. Il a été retiré de l'App Store : utilisez plutôt Loopback dans WireGuard.",
    "Off": "Désactivé",
    "On": "Activé",
    "On · %@": "Activé · %@",
    "Needs Loopback on their iPhone": "Nécessite Loopback sur leur iPhone",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback. In SideStore's settings, turn on EMProxy (WireGuard) Server: SideStore works through it.":
        "Installez WireGuard depuis l'App Store et ajoutez Loopback depuis sideinstaller.net/loopback. Dans les réglages de SideStore, activez EMProxy (WireGuard) Server : SideStore passe par lui.",

    // MARK: - Customize: tweaks and entitlements
    "Customize %@":
        "Personnaliser %@",
    "Change its name, icon or identifier, inject tweaks or add entitlements before it's signed.":
        "Modifiez son nom, son icône ou son identifiant, injectez des tweaks ou ajoutez des entitlements avant la signature.",
    "Installs and refreshes are signed with your changes. Open it and tap Reset to go back to the build as published.":
        "Les installations et actualisations sont signées avec vos modifications. Ouvrez-la et touchez Réinitialiser pour revenir à la version publiée.",
    "%@ has no room left for another library to load.":
        "%@ n'a plus de place pour charger une autre bibliothèque.",
    "%@ has no tweak library in it.": "%@ ne contient aucune bibliothèque de tweak.",
    "%@ isn't a .deb, .dylib or .framework.": "%@ n'est ni un .deb, ni un .dylib, ni un .framework.",
    "%@ isn't a list of entitlements.": "%@ n'est pas une liste d'entitlements.",
    "%@ isn't built for this iPhone (arm64).": "%@ n'est pas compilé pour cet iPhone (arm64).",
    "%d items": "%d éléments",
    "1 item": "1 élément",
    "%d keys": "%d clés",
    "1 key": "1 clé",
    "A .deb, .dylib or .framework. Its libraries are copied into the app, which loads them when it opens. Tweaks that hook with Substrate get ElleKit added, which can hook only a few functions on an iPhone that isn't jailbroken.":
        "Un .deb, .dylib ou .framework. Ses bibliothèques sont copiées dans l'app, qui les charge à l'ouverture. Les tweaks qui s'accrochent avec Substrate reçoivent ElleKit, qui ne peut accrocher que quelques fonctions sur un iPhone non jailbreaké.",
    "Add a tweak": "Ajouter un tweak",
    "Brings %d more libraries": "Apporte %d autres bibliothèques",
    "Brings 1 more library": "Apporte une autre bibliothèque",
    "Changed": "Modifiée",
    "Choose an entitlements file": "Choisir un fichier d'entitlements",
    "Choose another file": "Choisir un autre fichier",
    "Couldn't unpack %@: %@": "Impossible de décompresser %@ : %@",
    "From a file": "Depuis un fichier",
    "Hooks with Substrate, so ElleKit is added":
        "S'accroche avec Substrate, donc ElleKit est ajouté",
    "In this file": "Dans ce fichier",
    "Inject into extensions too": "Injecter aussi dans les extensions",
    "Its entitlements are signed in on top of the ones your provisioning profile gives, replacing any with the same name. The App ID and team always come from the profile. One the profile doesn't allow stops the app installing, and a free Apple ID allows few.":
        "Ses entitlements sont signés par-dessus ceux de votre profil de provisionnement, en remplaçant ceux qui portent le même nom. L'App ID et l'équipe viennent toujours du profil. Un entitlement que le profil n'autorise pas empêche l'installation, et un identifiant Apple gratuit en autorise peu.",
    "Loads %@": "Charge %@",
    "Needs %@, which no tweak here adds, so the app may not open.":
        "A besoin de %@, qu'aucun tweak ici n'ajoute : l'app risque de ne pas s'ouvrir.",
    "Reading…": "Lecture…",
    "SideInstaller's copy of ElleKit is missing, so a tweak that needs Substrate can't be added.":
        "La copie d'ElleKit de SideInstaller est introuvable : impossible d'ajouter un tweak qui a besoin de Substrate.",
    "Signed with the Apple ID as you customized it, without a pairing file.":
        "Signée avec l'identifiant Apple telle que vous l'avez personnalisée, sans fichier de jumelage.",
    "Tweaks": "Tweaks",
    "Widgets, share sheets and the app's other extensions load the tweaks as well.":
        "Les widgets, menus de partage et autres extensions de l'app chargent aussi les tweaks.",

    // MARK: - Customize (custom .ipa)

    "%d of %d": "%d sur %d",
    "%d system libraries aren't shown.": "%d bibliothèques système ne sont pas affichées.",
    "A new identifier installs a separate copy of the app, with its own data, and takes one of your Apple ID's App IDs.":
        "Un nouvel identifiant installe une copie distincte de l'app, avec ses propres données, et utilise l'un des App ID de votre Apple ID.",
    "A new name is written over the app's translated names as well, which the Home Screen shows first.":
        "Le nouveau nom remplace aussi les noms traduits de l'app, que l'écran d'accueil affiche en priorité.",
    "Alternate icons": "Icônes alternatives",
    "App features": "Fonctions de l'app",
    "Appearance": "Apparence",
    "Change icon": "Changer l'icône",
    "Choose from Files": "Choisir dans Fichiers",
    "Choose from Photos": "Choisir dans Photos",
    "Couldn't change %@ before signing: %@": "Impossible de modifier %@ avant la signature : %@",
    "Couldn't save the changes": "Impossible d'enregistrer les modifications",
    "Couldn't unpack %@ to change it: %@": "Impossible de décompresser %@ pour le modifier : %@",
    "Customization": "Personnalisation",
    "Customize": "Personnaliser",
    "Dark": "Sombre",
    "Default": "Par défaut",
    "Default (%@)": "Par défaut (%@)",
    "Document browser": "Navigateur de documents",
    "Existing dylibs": "Dylibs existantes",
    "Experiments": "Expériences",
    "Frameworks": "Frameworks",
    "Frameworks & PlugIns": "Frameworks et PlugIns",
    "Game Mode": "Mode Jeu",
    "General": "Général",
    "Hidden": "Masquées",
    "Identifier": "Identifiant",
    "Install as it is": "Installer tel quel",
    "Lasts 7 days": "Dure 7 jours",
    "Lasts a year": "Dure un an",
    "Light": "Clair",
    "Links meant for the app stop opening it.": "Les liens destinés à l'app ne l'ouvrent plus.",
    "Liquid Glass": "Liquid Glass",
    "Minimum iOS": "iOS minimum",
    "Modify": "Modifier",
    "No Apple ID": "Aucun Apple ID",
    "Off keeps the look from before iOS 26. On makes the app report the iOS 26 SDK, so iOS draws it with Liquid Glass; not every app copes.":
        "Désactivé garde l'apparence d'avant iOS 26. Activé fait annoncer à l'app le SDK d'iOS 26, pour qu'iOS la dessine avec Liquid Glass ; toutes les apps ne le supportent pas.",
    "PlugIns": "PlugIns",
    "ProMotion (120 Hz)": "ProMotion (120 Hz)",
    "Properties": "Propriétés",
    "Removal": "Suppression",
    "Remove URL schemes": "Supprimer les schémas d'URL",
    "Rename translations too": "Renommer aussi les traductions",
    "Reset": "Réinitialiser",
    "Show its files in Files": "Afficher ses fichiers dans Fichiers",
    "SideInstaller can't read this IPA's app, so there's nothing to change. It can still try to install it as it is.":
        "SideInstaller ne peut pas lire l'app de cet IPA, il n'y a donc rien à modifier. Il peut quand même essayer de l'installer tel quel.",
    "Signing": "Signature",
    "Signing adds your team ID to the end, as with every app SideInstaller installs.":
        "La signature ajoute votre ID d'équipe à la fin, comme pour toutes les apps qu'installe SideInstaller.",
    "Signing adds your team ID, so it installs as %@.":
        "La signature ajoute votre ID d'équipe, elle s'installe donc sous %@.",
    "The app has no Info.plist to change.": "L'app n'a pas d'Info.plist à modifier.",
    "The app loads nothing of its own.": "L'app ne charge rien qui lui soit propre.",
    "This app has no frameworks or extensions.": "Cette app n'a ni frameworks ni extensions.",
    "Turn one off and the app stops loading it: that's how to take out a tweak injected into it. Turning off one the app needs keeps it from opening.":
        "Désactives-en une et l'app ne la charge plus : c'est ainsi qu'on retire un tweak injecté. En désactiver une dont l'app a besoin l'empêche de s'ouvrir.",
    "Turn one off to leave it out of the app. Widgets, share sheets and other extensions can go without harm; an app won't open without a framework it needs.":
        "Désactives-en un pour le laisser hors de l'app. Les widgets, menus de partage et autres extensions peuvent partir sans souci ; une app ne s'ouvre pas sans un framework dont elle a besoin.",
    "Unknown": "Inconnue",
    "Use the app's own icon": "Utiliser l'icône de l'app",
    "Use the app's own: %@": "Utiliser l'original : %@",
    "iPad full screen": "Plein écran sur iPad",

    // MARK: - Signing with an imported certificate

    "Development": "Développement",
    "Ad Hoc": "Ad Hoc",
    "Enterprise": "Entreprise",
    "This provisioning profile wasn't made for this certificate. Use the profile that lists it.":
        "Ce profil de provisionnement n'a pas été créé pour ce certificat. Utilisez le profil qui le contient.",
    "This is an App Store profile: iOS takes apps signed with it only from the App Store or TestFlight. Use a development, ad hoc or enterprise profile.":
        "Ceci est un profil App Store : iOS n'accepte les apps signées avec lui que depuis l'App Store ou TestFlight. Utilisez un profil de développement, ad hoc ou d'entreprise.",
    "This provisioning profile isn't for iOS.": "Ce profil de provisionnement n'est pas destiné à iOS.",
    "This provisioning profile has expired.": "Ce profil de provisionnement a expiré.",
    "This certificate has expired.": "Ce certificat a expiré.",
    "SideInstaller can't tell who issued this certificate, so iOS wouldn't trust apps signed with it. Export the .p12 again with its issuer included.":
        "SideInstaller ne parvient pas à savoir qui a émis ce certificat, donc iOS ne ferait pas confiance aux apps signées avec lui. Exportez à nouveau le .p12 en y incluant son émetteur.",
    "That password doesn't open the .p12 file.": "Ce mot de passe n'ouvre pas le fichier .p12.",
    "Couldn't read the files: %@": "Impossible de lire les fichiers : %@",
    "Couldn't save the certificate: %@": "Impossible d'enregistrer le certificat : %@",
    "The certificate “%@” can't be read anymore. Import it again under Settings › Signing.":
        "Le certificat « %@ » ne peut plus être lu. Importez-le à nouveau dans Réglages › Signature.",
    "Import Certificate": "Importer un certificat",
    "Remove this certificate?": "Supprimer ce certificat ?",
    "“%@” and its provisioning profile will be deleted from this iPhone. Apps already signed with it keep working until it runs out.":
        "« %@ » et son profil de provisionnement seront supprimés de cet iPhone. Les apps déjà signées avec lui fonctionnent jusqu'à son expiration.",
    "Apple ID": "Apple ID",
    "This iPhone isn't in its provisioning profile.": "Cet iPhone ne figure pas dans son profil de provisionnement.",
    "Until %@": "Jusqu'au %@",
    "Certificate": "Certificat",
    "Provisioning profile": "Profil de provisionnement",
    "Choose Files": "Choisir des fichiers",
    "The .p12's password, if it has one. It's kept in this iPhone's keychain.":
        "Le mot de passe du .p12, s'il en a un. Il est conservé dans le trousseau de cet iPhone.",
    "Use your certificate": "Utiliser votre certificat",
    "The saved password no longer opens your certificate. Import it again under Settings › Signing.":
        "Le mot de passe enregistré n'ouvre plus votre certificat. Importez-le à nouveau dans Réglages › Signature.",
    "Your provisioning profile “%@” doesn't list this iPhone (%@). Add the iPhone to it in your developer account, then download the profile again and import it under Settings › Signing.":
        "Votre profil de provisionnement « %@ » ne contient pas cet iPhone (%@). Ajoutez l'iPhone au profil dans votre compte développeur, puis téléchargez à nouveau le profil et importez-le dans Réglages › Signature.",
    "“%@” has run out. Import a new certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "« %@ » a expiré. Importez un nouveau certificat et un nouveau profil dans Réglages › Signature, ou choisissez-y votre Apple ID.",
    "SideStore can't be signed with your certificate: its profile has no SideStore app group, and SideStore won't start without one. Pick your Apple ID under Settings › Signing, then install SideStore again.":
        "SideStore ne peut pas être signé avec votre certificat : son profil n'a pas de groupe d'apps SideStore, et SideStore ne démarre pas sans. Choisissez votre Apple ID dans Réglages › Signature, puis installez SideStore à nouveau.",
    "Couldn't import the certificate from that link: %@": "Impossible d'importer le certificat depuis ce lien : %@",
    "Its signing lasts until %@, when your certificate or profile runs out.":
        "Sa signature dure jusqu'au %@, date d'expiration de votre certificat ou de votre profil.",
    "Tap “%@” under “Enterprise App”, then tap Trust.":
        "Touchez « %@ » sous « App d'entreprise », puis touchez Faire confiance.",
    "Next: set up %@": "Étape suivante : configurer %@",
    "Signs with your certificate “%@”": "Signe avec votre certificat « %@ »",
    "A link sent SideInstaller a certificate and its provisioning profile. Only import them if you asked for them: Install and refreshes will sign with them in place of your Apple ID. You can switch back under Settings › Signing.":
        "Un lien a envoyé à SideInstaller un certificat et son profil de provisionnement. Ne les importez que si vous les avez demandés : l'installation et les renouvellements signeront avec eux à la place de votre Apple ID. Vous pouvez revenir en arrière dans Réglages › Signature.",
    "Refreshed.": "Renouvelée.",
    "Signed with your certificate, it installs as %@.": "Signée avec votre certificat, elle s'installe sous %@.",
    "A new identifier installs a separate copy of the app, with its own data.":
        "Un nouvel identifiant installe une copie distincte de l'app, avec ses propres données.",
    "That link was meant to carry a certificate and its provisioning profile, but what it holds can't be read.":
        "Ce lien devait contenir un certificat et son profil de provisionnement, mais son contenu est illisible.",
    "Couldn't get your certificate from sideinstaller.net: %@":
        "Impossible d'obtenir votre certificat depuis sideinstaller.net : %@",
    "Couldn't reach sideinstaller.net: %@": "Impossible de joindre sideinstaller.net : %@",
    "Downloading your certificate from sideinstaller.net…":
        "Téléchargement de votre certificat depuis sideinstaller.net…",
    "Getting your certificate": "Récupération de votre certificat",
    "Pick the .p12 and the .mobileprovision, together or one at a time, or the .zip they came in.":
        "Choisissez le .p12 et le .mobileprovision, ensemble ou l'un après l'autre, ou le .zip dans lequel ils sont arrivés.",
    "That .zip doesn't hold a .p12 and a .mobileprovision.": "Ce .zip ne contient pas de .p12 et de .mobileprovision.",
    "That link was meant to bring your certificate from sideinstaller.net, but its order number can't be read.":
        "Ce lien devait apporter votre certificat de sideinstaller.net, mais son numéro de commande est illisible.",
    "There's no order at that link. Open it again from the email Stripe sent you.":
        "Aucune commande ne correspond à ce lien. Rouvrez-le depuis l'e-mail envoyé par Stripe.",
    "This order couldn't be finished. You'll get the certificate or a full refund: ask on the Discord with the email you paid with.":
        "Cette commande n'a pas pu être finalisée. Vous recevrez le certificat ou un remboursement complet : demandez sur le Discord avec l'e-mail utilisé pour payer.",
    "This order has no certificate to download yet.": "Cette commande n'a pas encore de certificat à télécharger.",
    "This order hasn't been paid for, so it has no certificate.":
        "Cette commande n'a pas été payée, elle n'a donc pas de certificat.",
    "This order was refunded, so it has no certificate.":
        "Cette commande a été remboursée, elle n'a donc pas de certificat.",
    "This order's payment is disputed, so its certificate can't be downloaded.":
        "Le paiement de cette commande est contesté, son certificat ne peut donc pas être téléchargé.",
    "Use your sideinstaller.net certificate?": "Utiliser votre certificat sideinstaller.net ?",
    "Your certificate from sideinstaller.net is ready. Once it's imported, Install and refreshes sign with it in place of your Apple ID. You can switch back under Settings › Signing.":
        "Votre certificat de sideinstaller.net est prêt. Une fois importé, l'installation et les renouvellements signent avec lui à la place de votre Apple ID. Vous pouvez revenir en arrière dans Réglages › Signature.",
    "Your certificate is still being made. Open the link again in a minute.":
        "Votre certificat est encore en cours de création. Rouvrez le lien dans une minute.",
    "sideinstaller.net couldn't hand over the certificate just now. Try again in a few minutes.":
        "sideinstaller.net n'a pas pu fournir le certificat pour le moment. Réessayez dans quelques minutes.",

    // MARK: - Re-signing SideInstaller itself
    "Copy SideInstaller": "Copier SideInstaller",
    "Couldn't remove the old copy: %@. Delete it from the Home Screen instead.":
        "Impossible de supprimer l'ancienne copie : %@. Supprimez-la plutôt depuis l'écran d'accueil.",
    "Couldn't take in the certificate the old SideInstaller handed over: %@. Import it under Settings › Signing.":
        "Impossible de récupérer le certificat transmis par l'ancien SideInstaller : %@. Importez-le dans Réglages › Signature.",
    "First trust it: open Settings › General › VPN & Device Management, tap “%@” under “Enterprise App”, then tap Trust.":
        "Faites-lui d'abord confiance : ouvrez Réglages › Général › VPN et gestion des appareils, touchez « %@ » sous « App d'entreprise », puis touchez Faire confiance.",
    "Hand over your certificate": "Transmettre votre certificat",
    "Install the new SideInstaller": "Installer le nouveau SideInstaller",
    "It already has your certificate and pairing file, and offers to remove this copy, which stops opening in a few days.":
        "Il a déjà votre certificat et votre fichier de jumelage, et propose de supprimer cette copie, qui ne s'ouvrira plus d'ici quelques jours.",
    "It's signed with a free Apple ID's 7-day certificate. Re-sign it with “%@” and it lasts until %@. It installs as a new copy, with your certificate and pairing file.":
        "Il est signé avec le certificat de 7 jours d'un Apple ID gratuit. Signez-le à nouveau avec « %@ » et il durera jusqu'au %@. Il s'installe comme une nouvelle copie, avec votre certificat et votre fichier de jumelage.",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy, on a free Apple ID's 7 days, can go: removing it deletes its data too.":
        "Il est signé avec « %@ » jusqu'au %@, et a votre certificat et votre fichier de jumelage. L'ancienne copie, sur les 7 jours d'un Apple ID gratuit, peut partir : la supprimer efface aussi ses données.",
    "Keep it for now": "La garder pour l'instant",
    "Next: switch to the new SideInstaller": "Ensuite : passez au nouveau SideInstaller",
    "Open the new SideInstaller. Both copies are on your Home Screen now: the new one is on its last page, or in the App Library.":
        "Ouvrez le nouveau SideInstaller. Les deux copies sont maintenant sur votre écran d'accueil : la nouvelle est sur la dernière page, ou dans la bibliothèque d'apps.",
    "Re-sign SideInstaller": "Signer à nouveau SideInstaller",
    "Re-sign again": "Signer à nouveau",
    "Re-signing SideInstaller": "Nouvelle signature de SideInstaller",
    "Remove the old copy": "Supprimer l'ancienne copie",
    "SideInstaller needs a pairing file to remove the old copy. Import one, or delete the old copy from the Home Screen.":
        "SideInstaller a besoin d'un fichier de jumelage pour supprimer l'ancienne copie. Importez-en un, ou supprimez l'ancienne copie depuis l'écran d'accueil.",
    "SideInstaller stops opening in %d days": "SideInstaller ne s'ouvrira plus dans %d jours",
    "SideInstaller stops opening tomorrow": "SideInstaller ne s'ouvrira plus demain",
    "Switch to the new SideInstaller": "Passer au nouveau SideInstaller",
    "The SideInstaller signed with “%@” is installed beside this one. Open it: it's on your Home Screen's last page, or in the App Library, and offers to remove this copy.":
        "Le SideInstaller signé avec « %@ » est installé à côté de celui-ci. Ouvrez-le : il est sur la dernière page de l'écran d'accueil, ou dans la bibliothèque d'apps, et propose de supprimer cette copie.",
    "This is your new SideInstaller": "Voici votre nouveau SideInstaller",
    "Sign it with your certificate": "La signer avec votre certificat",
    "Unpack the new version": "Décompresser la nouvelle version",
    "It already has your certificate and pairing file, and offers to remove this copy.":
        "Il a déjà votre certificat et votre fichier de jumelage, et propose de supprimer cette copie.",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy can go: removing it deletes its data too.":
        "Il est signé avec « %@ » jusqu'au %@, et a votre certificat et votre fichier de jumelage. L'ancienne copie peut partir : la supprimer efface aussi ses données.",
    // Certificates › Import Certificate (a .p12 from another device)
    "Exported this Apple ID's certificate on another iPhone or iPad? Import the .p12 file and SideInstaller signs with it here too, so on a free Apple ID neither device has to revoke the other's.":
        "Vous avez exporté le certificat de cet Apple ID sur un autre iPhone ou iPad ? Importez le fichier .p12 et SideInstaller signe aussi avec lui ici : avec un Apple ID gratuit, aucun des deux appareils n'a plus à révoquer celui de l'autre.",
    "The password chosen when the certificate was exported. Leave it empty if there was none.":
        "Le mot de passe choisi lors de l'exportation du certificat. Laissez le champ vide s'il n'y en avait pas.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed.":
        "Ce certificat n'appartient pas à cet Apple ID : il a été révoqué, ou il appartient à un autre Apple ID. Rien n'a été modifié.",
    "That file couldn't be opened: the password is wrong, or it isn't a .p12 certificate. Nothing was changed.":
        "Ce fichier n'a pas pu être ouvert : le mot de passe est incorrect, ou ce n'est pas un certificat .p12. Rien n'a été modifié.",
    "Choose File": "Choisir un fichier",
    "Check for loopback even without a VPN": "Vérifier si le bouclage fonctionne même sans VPN",
    "Traffic goes through your local network. Enable this only on a network you control. Networks with the same interface and subnet share this setting.": "Le trafic passe par votre réseau local. N’activez cette option que sur un réseau que vous contrôlez. Les réseaux qui utilisent la même interface et le même sous-réseau partagent ce réglage.",
    "Pause to switch VPNs":
        "Pause pour changer de VPN",
    "Switch to your VPN":
        "Passez à votre VPN",
    "SideInstaller has what it needs from this iPhone for now. Next it signs in to Apple, downloads the app and has Apple sign it.":
        "SideInstaller a ce qu'il lui faut de cet iPhone pour l'instant. Ensuite, il se connecte à Apple, télécharge l'app et la fait signer par Apple.",
    "Turn on the VPN you reach Apple with. iOS turns Loopback off by itself.":
        "Activez le VPN avec lequel vous joignez Apple. iOS désactive Loopback de lui-même.",
    "Come back here and tap Continue.": "Revenez ici et touchez Continuer.",
    "Come back here and tap Continue. SideInstaller asks for Loopback again when it's time to install.":
        "Revenez ici et touchez Continuer. SideInstaller redemande Loopback au moment d'installer.",
    "Turn on your own VPN, then open SideInstaller and tap Continue.":
        "Activez votre propre VPN, puis ouvrez SideInstaller et touchez Continuer.",

    // MARK: - Settings › Anisette Server › Client config

    "That isn't an anisette client config. SideStore, siboot and SideInstaller export one as a .json file.":
        "Ce n'est pas une configuration client anisette. SideStore, siboot et SideInstaller en exportent une au format .json.",
    "no anisette servers configured": "aucun serveur anisette configuré",
    "The anisette server didn't say: %@": "Le serveur anisette ne l'a pas indiqué : %@",
    "Client": "Client",
    "Client info": "Infos du client",
    "User agent": "User agent",
    "Device ID": "ID de l'appareil",
    "Made by SideInstaller": "Créé par SideInstaller",
    "Local user ID": "ID d'utilisateur local",
    "Serial number": "Numéro de série",
    "Not sent": "Non envoyé",
    "The server's": "Celui du serveur",
    "Routing info": "Infos de routage",
    "Locale and Xcode": "Langue et Xcode",
    "Locale": "Langue",
    "Time zone": "Fuseau horaire",
    "Xcode version": "Version de Xcode",
    "Client config": "Configuration client",
    "Reset the client config?": "Réinitialiser la configuration client ?",
    "SideInstaller goes back to its own values.": "SideInstaller revient à ses propres valeurs.",
    "Use the server's": "Utiliser celle du serveur",
    "What SideInstaller tells Apple about the device it signs in from. An empty field is SideInstaller's own value; with others, Apple may refuse the sign-in. The file is the one SideStore and siboot use.":
        "Ce que SideInstaller dit à Apple de l'appareil d'où il se connecte. Un champ vide prend la valeur de SideInstaller ; avec d'autres, Apple peut refuser la connexion. Le fichier est celui qu'utilisent SideStore et siboot.",
    "Apple refuses “<macOS;…>”. Write “<Mac OS X;…>”.":
        "Apple refuse « <macOS;…> ». Écrivez « <Mac OS X;…> ».",
    "Discard changes": "Annuler les modifications",
    "The client config can't be changed while an app is being installed or refreshed.":
        "La configuration client ne peut pas être modifiée pendant qu'une app est installée ou renouvelée.",
    "%@ can't be that: only plain letters, digits and signs, on one line.":
        "%@ ne peut pas valoir cela : uniquement des lettres simples, des chiffres et des signes, sur une ligne.",
    "Saved. Apple takes this for another device, so SideInstaller signs in again and may ask you for a code.":
        "Enregistré. Pour Apple, c'est un autre appareil : SideInstaller se reconnecte et peut vous demander un code.",
    "Saved.": "Enregistré.",
    "That's what %@ says. Save to use it.": "C'est ce qu'indique %@. Enregistrez pour l'utiliser.",
    "Read %@. Save to use it.": "%@ a été lu. Enregistrez pour l'utiliser.",

    // MARK: - Developer portal

    "Deleting %d of %d": "Suppression de %d sur %d",
    "Apple kept %d of %d: %@": "Apple en a gardé %d sur %d : %@",
    "Saved. %@ gets its app groups once it's signed and installed again.":
        "Enregistré. %@ aura ses groupes d'apps une fois signée et installée à nouveau.",
    "Apple sent no provisioning profile.": "Apple n'a envoyé aucun profil de provisionnement.",
    "Developer portal": "Portail développeur",
    "Load": "Charger",
    "Refused": "Refusé",
    "App IDs": "App ID",
    "Provisioning profiles": "Profils de provisionnement",
    "App groups": "Groupes d'apps",
    "Devices": "Appareils",
    "Search by name or identifier": "Rechercher par nom ou identifiant",
    "Apple refused this list: %@": "Apple a refusé cette liste : %@",
    "Delete all": "Tout supprimer",
    "Each app signed for your team has one, by its bundle ID.":
        "Chaque app signée pour votre équipe en a un, d'après son bundle ID.",
    "A free Apple ID gets 10 in 7 days, and each expires after 7 days.":
        "Un Apple ID gratuit en a 10 par période de 7 jours, et chacun expire après 7 jours.",
    "%d left now.": "Il en reste %d.",
    "What lets an app run on your team's devices. SideInstaller gets the one an app needs as it installs or refreshes it.":
        "Ce qui permet à une app de fonctionner sur les appareils de votre équipe. SideInstaller obtient celui dont une app a besoin en l'installant ou en la renouvelant.",
    "Apps in the same group share files. Which ones an app may use is set on its App ID.":
        "Les apps d'un même groupe partagent des fichiers. Ceux qu'une app peut utiliser se règlent sur son App ID.",
    "Apps signed for your team run on these.":
        "Les apps signées pour votre équipe fonctionnent sur ceux-ci.",
    "Register an App ID": "Enregistrer un App ID",
    "Add an app group": "Ajouter un groupe d'apps",
    "Register a device": "Enregistrer un appareil",
    "Nothing here yet.": "Rien ici pour l'instant.",
    "Save the file": "Enregistrer le fichier",
    "Copy the identifier": "Copier l'identifiant",
    "Disabled": "Désactivé",
    "Copy the UDID": "Copier l'UDID",
    "Options": "Options",
    "Delete this App ID?": "Supprimer cet App ID ?",
    "Delete this profile?": "Supprimer ce profil ?",
    "Delete all %d profiles?": "Supprimer les %d profils ?",
    "Delete this app group?": "Supprimer ce groupe d'apps ?",
    "Remove this device?": "Retirer cet appareil ?",
    "Its provisioning profiles go with it.": "Ses profils de provisionnement disparaissent avec lui.",
    "It doesn't give back one of your 10: “%@” stays taken until %@, and an app that uses it can't be refreshed until then.":
        "Cela ne vous rend pas l'un de vos 10 : « %@ » reste pris jusqu'au %@, et d'ici là une app qui l'utilise ne peut pas être renouvelée.",
    "“%@” goes from Apple's portal. Installed apps keep opening until they expire.":
        "« %@ » disparaît du portail d'Apple. Les apps installées continuent de s'ouvrir jusqu'à leur expiration.",
    "Those made by hand too. Installed apps keep opening until they expire, and Apple makes a new profile at the next install or refresh.":
        "Y compris ceux créés à la main. Les apps installées continuent de s'ouvrir jusqu'à leur expiration, et Apple crée un nouveau profil à la prochaine installation ou au prochain renouvellement.",
    "Apps that share files through “%@” can't once they're signed again.":
        "Les apps qui partagent des fichiers via « %@ » ne le pourront plus une fois signées à nouveau.",
    "Profiles made for “%@” stop counting for it. Apple may keep it in the list as disabled, and on a paid team it still takes its place this membership year.":
        "Les profils créés pour « %@ » ne valent plus pour lui. Apple peut le garder dans la liste comme désactivé et, dans une équipe payante, il occupe encore sa place pour cette année d'adhésion.",
    "Kind": "Type",
    "iPhone, iPad or Apple Watch": "iPhone, iPad ou Apple Watch",
    "The bundle ID the app is signed with.": "Le bundle ID avec lequel l'app est signée.",
    "The identifier apps use for the group. It starts with “group.”.":
        "L'identifiant que les apps utilisent pour le groupe. Il commence par « group. ».",
    "The device's UDID, as a computer shows it in Finder or iTunes.":
        "L'UDID de l'appareil, tel qu'un ordinateur l'affiche dans le Finder ou iTunes.",
    "A bundle ID looks like com.example.app: letters, digits, dots and hyphens.":
        "Un bundle ID ressemble à com.example.app : lettres, chiffres, points et traits d'union.",
    "An app group's identifier starts with “group.”, like group.com.example.app.":
        "L'identifiant d'un groupe d'apps commence par « group. », comme group.com.example.app.",
    "That isn't a UDID: 40 letters and digits, or 8, a hyphen and 16.":
        "Ce n'est pas un UDID : 40 lettres et chiffres, ou 8, un trait d'union et 16.",
    "Bundle ID": "Bundle ID",
    "Expires": "Expire",
    "Save profile": "Enregistrer le profil",
    "None on.": "Aucune activée.",
    "Add capabilities": "Ajouter des fonctionnalités",
    "It has app groups on. Apple tells which only in its profile.":
        "Ses groupes d'apps sont activés. Apple n'indique lesquels que dans son profil.",
    "Read its app groups": "Lire ses groupes d'apps",
    "Your team's app groups aren't loaded.": "Les groupes d'apps de votre équipe ne sont pas chargés.",
    "Your team has no app groups yet. Add one under App groups.":
        "Votre équipe n'a pas encore de groupe d'apps. Ajoutez-en un dans Groupes d'apps.",
    "Saving puts these in place of the ones it has.": "En enregistrant, ceux-ci remplacent ceux qu'il a.",

    // MARK: - Client config and the daily refresh

    "You set the client config by hand, and Apple may not take it. Reset it in Settings › Anisette Server › Client config.":
        "Vous avez réglé la configuration client à la main, et Apple peut ne pas l'accepter. Réinitialisez-la dans Réglages › Serveur Anisette › Configuration client.",
    "Refresh every day": "Renouveler chaque jour",
    "In the Shortcuts app, make a new shortcut.": "Dans l'app Raccourcis, créez un nouveau raccourci.",
    "Add “Set VPN”, and have it connect to Loopback.":
        "Ajoutez « Définir un VPN » et faites-le se connecter à Loopback.",
    "Add SideInstaller's “Refresh All Apps”, then “Show Notification” with its result.":
        "Ajoutez « Refresh All Apps » de SideInstaller, puis « Afficher la notification » avec son résultat.",
    "Under Automation, add “Time of Day”: Daily and Run Immediately. Then pick the shortcut.":
        "Dans Automatisation, ajoutez « Heure de la journée » : Chaque jour et Exécuter immédiatement. Choisissez ensuite le raccourci.",
    "Open Shortcuts": "Ouvrir Raccourcis",

    // MARK: - JIT in LiveContainer, and from Shortcuts

    "LiveContainer doesn't have %@ any more, or hides or locks it. Load the apps again.":
        "LiveContainer n'a plus %@, ou la masque ou la verrouille. Rechargez les apps.",
    "%@ isn't on this iPhone, or isn't signed so that a debugger can attach to it.":
        "%@ n'est pas sur cet iPhone, ou n'est pas signée de façon qu'un débogueur puisse s'y attacher.",
    "%@ quit before JIT was on.": "%@ s'est fermée avant que le JIT soit actif.",
    "JIT is on for %@ already. Quit it, then try again.":
        "Le JIT est déjà actif pour %@. Fermez-la, puis réessayez.",
    "JIT is being turned on for another app. Try again when it's done.":
        "Le JIT est en cours d'activation pour une autre app. Réessayez quand ce sera terminé.",
    "In LiveContainer": "Dans LiveContainer",
    "LiveContainer's apps couldn't be read: %@": "Impossible de lire les apps de LiveContainer : %@",
    "No apps to list. Hidden and locked apps, and those LiveContainer shares with its copies, aren't shown.":
        "Aucune app à afficher. Les apps masquées ou verrouillées, et celles que LiveContainer partage avec ses copies, n'apparaissent pas.",
    "Each opens straight in LiveContainer, with JIT on.":
        "Chacune s'ouvre directement dans LiveContainer, avec le JIT actif.",

    // MARK: - My apps and Settings

    "Refresh them every day with Shortcuts": "Les renouveler chaque jour avec Raccourcis",
    "Set by hand": "Réglée à la main",

    // MARK: - Sources: beta builds and screenshots

    "This is a build from before a release, so it may be unstable. It's installed over the copy on this iPhone, which keeps its data.":
        "C'est une build antérieure à une version, elle peut donc être instable. Elle s'installe par-dessus la copie de cet iPhone, qui garde ses données.",
    "Beta builds": "Builds bêta",
    "Builds from before a release. They may be unstable.":
        "Des builds antérieures à une version. Elles peuvent être instables.",
    "Screenshots": "Captures d'écran",

    // MARK: - App IDs: taking over a free one, and one for each extension

    "Use one that's free": "En utiliser un libre",
    "Or use one that's free": "Ou utilisez-en un libre",
    "These App IDs belong to apps that are gone. The app you pick one for is installed under its bundle ID, and its updates and refreshes keep it.":
        "Ces App ID appartiennent à des apps disparues. L'app pour laquelle vous en choisissez un est installée sous son bundle id, et ses mises à jour et renouvellements le gardent.",
    "Its extensions get an App ID each, so signing registers %d. Each counts for 7 days.":
        "Ses extensions reçoivent chacune un App ID : la signature en enregistre donc %d. Chacun compte pendant 7 jours.",
    "An App ID for each extension": "Un App ID par extension",
    "An App ID for its extension takes one more of yours. Only for an app that's refused without it.":
        "Un App ID pour son extension prend un des vôtres en plus. Seulement pour une app refusée sans lui.",
    "An App ID for each extension takes %d more of yours. Only for an app that's refused without them.":
        "Un App ID par extension prend %d des vôtres en plus. Seulement pour une app refusée sans eux.",
    "Used by %@": "Utilisé par %@",
    "Free: no app uses it": "Libre : aucune app ne l'utilise",
    "Used by": "Utilisé par",
    "No app on this iPhone": "Aucune app sur cet iPhone",
    "%@ has an extension signed with the app's own profile, and it was refused that way.":
        "%@ a une extension signée avec le profil de l'app, et a été refusée ainsi.",
    "%@ has %d extensions signed with the app's own profile, and it was refused that way.":
        "%@ a %d extensions signées avec le profil de l'app, et a été refusée ainsi.",
    "Its extensions were refused": "Ses extensions ont été refusées",
    "With an App ID of its own it may work: that takes one more of your App IDs. Or leave it out under Customize.":
        "Avec son propre App ID, elle peut fonctionner : cela prend un de vos App ID en plus. Ou laissez-la de côté dans Personnaliser.",
    "With an App ID each they may work: that takes %d more of your App IDs. Or leave extensions out under Customize.":
        "Avec un App ID chacune, elles peuvent fonctionner : cela prend %d de vos App ID en plus. Ou laissez des extensions de côté dans Personnaliser.",
    "Give each an App ID": "Donner un App ID à chacune",

    // MARK: - Deleting an app, signing it again and updating all

    "An install is already running. Wait for it to finish, then update.":
        "Une installation est déjà en cours. Attendez qu'elle se termine, puis mettez à jour.",
    "An install is already running. Wait for it to finish, then delete the app.":
        "Une installation est déjà en cours. Attendez qu'elle se termine, puis supprimez l'app.",
    "Nothing was updated.": "Rien n'a été mis à jour.",
    "Downloading %@": "Téléchargement de %@",
    "Updating %@": "Mise à jour de %@",
    "Updated %d of %d apps.": "%d apps sur %d mises à jour.",
    "Updated %@.": "%@ : mise à jour effectuée.",
    "The app and its data are deleted from this iPhone.":
        "L'app et ses données sont supprimées de cet iPhone.",
    "Your apps are being refreshed. Wait for that to finish, then try again.":
        "Vos apps sont en cours de renouvellement. Attendez la fin, puis réessayez.",
    "What the source has for %@ isn't an IPA.":
        "Ce que la source propose pour %@ n'est pas un IPA.",
    "The source has another app there now (%@).":
        "La source y propose maintenant une autre app (%@).",
    "SideInstaller doesn't have its IPA any more.": "SideInstaller n'a plus son IPA.",
    "Update %@?": "Mettre à jour %@ ?",
    "Update %d apps?": "Mettre à jour %d apps ?",
    "Update all": "Tout mettre à jour",
    "They're downloaded from their sources, signed and installed over the copies on this iPhone, which keep their data.":
        "Elles sont téléchargées depuis leurs sources, signées et installées par-dessus celles de cet iPhone, qui gardent leurs données.",

    // MARK: - Apple Watch

    "Tap Trust on your Apple Watch": "Touchez Se fier sur votre Apple Watch",
    "Installing on your Apple Watch": "Installation sur votre Apple Watch",
    "Not on the Watch yet": "Pas encore sur la Watch",
    "Your Apple Watch asks whether to trust SideInstaller, this one time. Keep it unlocked and close to your iPhone.":
        "Votre Apple Watch demande, cette seule fois, si elle doit se fier à SideInstaller. Gardez-la déverrouillée et près de votre iPhone.",
    "Skip the Apple Watch app": "Ignorer l'app Apple Watch",
    "Install on Apple Watch": "Installer sur l'Apple Watch",
    "Its Apple Watch app goes to the Watch paired with this iPhone, and needs App IDs of its own.":
        "Son app Apple Watch va sur la Watch jumelée avec cet iPhone, et a besoin de ses propres App ID.",
    "Install its Apple Watch app": "Installer son app Apple Watch",
    "Its Apple Watch app was left out: no paired Apple Watch was found.":
        "Son app Apple Watch a été laissée de côté : aucune Apple Watch jumelée n'a été trouvée.",
    "Its Apple Watch app doesn't run on this Watch.":
        "Son app Apple Watch ne fonctionne pas sur cette Watch.",
    "Its Apple Watch app wasn't installed. Unlock the Watch, keep it close and refresh the app to try again.":
        "Son app Apple Watch n'a pas été installée. Déverrouillez la Watch, gardez-la à proximité et renouvelez l'app pour réessayer.",
    "Its Apple Watch app wasn't refreshed: %@": "Son app Apple Watch n'a pas été renouvelée : %@",

    // MARK: - Apple TV

    "That Apple TV isn't paired any more.": "Cette Apple TV n'est plus jumelée.",
    "Join Wi-Fi first: the Apple TV has to be on the same network as this iPhone.":
        "Rejoignez d'abord un réseau Wi-Fi : l'Apple TV doit être sur le même réseau que cet iPhone.",
    "Connecting to %@": "Connexion à %@",
    "%@ no longer accepts SideInstaller's pairing. Pair it again.":
        "%@ n'accepte plus le jumelage de SideInstaller. Jumelez-la à nouveau.",
    "%@ doesn't answer. Turn it on, on the same Wi-Fi as this iPhone, then try again.":
        "%@ ne répond pas. Allumez-la, sur le même Wi-Fi que cet iPhone, puis réessayez.",
    "Looking for an Apple TV": "Recherche d'une Apple TV",
    "SideInstaller found no Apple TV that's ready to pair. On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices and stay on that page, then try again. If it's open already, check that Local Network is on for SideInstaller in this iPhone's Settings.":
        "SideInstaller n'a trouvé aucune Apple TV prête à être jumelée. Sur l'Apple TV, ouvrez Réglages › Télécommandes et appareils › App Remote et appareils, restez sur cette page, puis réessayez. Si elle est déjà ouverte, vérifiez que Réseau local est activé pour SideInstaller dans les Réglages de cet iPhone.",
    "Paired with %@, but it doesn't answer yet. Try to install an app in a moment.":
        "Jumelé avec %@, mais elle ne répond pas encore. Essayez d'installer une app dans un instant.",
    "The Apple TV wants a pause after so many tries. Pair again in %d seconds.":
        "L'Apple TV demande une pause après tant d'essais. Recommencez le jumelage dans %d secondes.",
    "The Apple TV didn't finish pairing. Open its Remote App and Devices page again, then try again.":
        "L'Apple TV n'a pas terminé le jumelage. Rouvrez sa page App Remote et appareils, puis réessayez.",
    "That wasn't the code. Open the Remote App and Devices page on the Apple TV again, then try again.":
        "Ce n'était pas le bon code. Rouvrez la page App Remote et appareils sur l'Apple TV, puis réessayez.",
    "Paired with %@.": "Jumelé avec %@.",
    "Turn on Developer Mode there too: Settings › Privacy & Security › Developer Mode.":
        "Activez-y aussi le mode développeur : Réglages › Confidentialité et sécurité › Mode développeur.",
    "Signing %@": "Signature de %@",
    "This Apple TV already has three apps signed with a free Apple ID, the most tvOS allows, counting expired ones. Delete one of them, then try again.":
        "Cette Apple TV a déjà trois apps signées avec un Apple ID gratuit, le maximum autorisé par tvOS, apps expirées comprises. Supprimez-en une, puis réessayez.",
    "%@ isn't an Apple TV app.": "%@ n'est pas une app pour Apple TV.",
    "SideInstaller can't read that IPA any more. Import it again.":
        "SideInstaller ne peut plus lire cet IPA. Importez-le à nouveau.",
    "%@ needs tvOS %@ or later, and this Apple TV runs tvOS %@.":
        "%@ nécessite tvOS %@ ou une version ultérieure, et cette Apple TV est sous tvOS %@.",
    "Signing in to Apple": "Connexion à Apple",
    "%@ is on %@.": "%@ est sur %@.",
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Import it and install it again.":
        "%@ doit cette fois être signée à nouveau, et SideInstaller n'a pas l'IPA d'où elle a été installée. Importez-le et installez-la à nouveau.",
    "SideInstaller hasn't installed an app on an Apple TV yet, so there's nothing to refresh.":
        "SideInstaller n'a encore installé aucune app sur une Apple TV : il n'y a rien à renouveler.",
    "Deleting %@": "Suppression de %@",
    "Forget %@?": "Oublier %@ ?",
    "Forget": "Oublier",
    "To install apps there again, pair it again.":
        "Pour y installer à nouveau des apps, jumelez-la à nouveau.",
    "SideInstaller can't refresh its apps any more: each stops opening once its days run out.":
        "SideInstaller ne pourra plus renouveler ses apps : chacune cessera de s'ouvrir une fois ses jours écoulés.",
    "Stopping after this step": "Arrêt après cette étape",
    "That wasn't the code. Type the new one the Apple TV shows.":
        "Ce n'était pas le bon code. Saisissez le nouveau code affiché par l'Apple TV.",
    "Type the code the Apple TV shows.": "Saisissez le code affiché par l'Apple TV.",
    "Code": "Code",
    "Pair": "Jumeler",
    "Which Apple TV?": "Quelle Apple TV ?",
    "Pair another Apple TV": "Jumeler une autre Apple TV",
    "Pair your Apple TV": "Jumelez votre Apple TV",
    "Connect the Apple TV and this iPhone to the same network.":
        "Connectez l'Apple TV et cet iPhone au même réseau.",
    "On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices, and stay on that page.":
        "Sur l'Apple TV, ouvrez Réglages › Télécommandes et appareils › App Remote et appareils, et restez sur cette page.",
    "Tap Pair here, then type the code the Apple TV shows.":
        "Touchez Jumeler ici, puis saisissez le code affiché par l'Apple TV.",
    "Apps made for Apple TV are signed with your Apple ID, as on this iPhone, and last 7 days on a free one.":
        "Les apps conçues pour Apple TV sont signées avec votre Apple ID, comme sur cet iPhone, et durent 7 jours avec un Apple ID gratuit.",
    "SideInstaller hasn't put an app there yet.": "SideInstaller n'y a encore mis aucune app.",
    "Install an app": "Installer une app",
    "Install on %@": "Installer sur %@",
    "Only apps made for Apple TV (tvOS) run there. They use your Apple ID's App IDs, too.":
        "Seules les apps conçues pour Apple TV (tvOS) y fonctionnent. Elles utilisent aussi les App ID de votre Apple ID.",
    "Installed on": "Installée sur",
    "Sign again": "Signer à nouveau",
    "Delete app": "Supprimer l'app",
    "Delete %@?": "Supprimer %@ ?",
    "The app and its data are deleted from the Apple TV.":
        "L'app et ses données sont supprimées de l'Apple TV.",
    "On Apple TV": "Sur l'Apple TV",
    "Minimum tvOS": "tvOS minimum",
    "SideInstaller is busy with your Apple TV. Wait for it to finish, then try again.":
        "SideInstaller est occupé avec votre Apple TV. Attendez la fin, puis réessayez.",
    "Apple wouldn't register the Apple TV (%@).": "Apple a refusé d'enregistrer l'Apple TV (%@).",
    "%@ is an Apple TV app. Install it from Tools › Apple TV.":
        "%@ est une app pour Apple TV. Installez-la depuis Outils › Apple TV.",

    // MARK: - LiveContainer: its copies, and installing into it

    "It takes no App ID there, and isn't one of a free Apple ID's 3 apps.":
        "Elle n'y prend aucun App ID et ne compte pas parmi les 3 apps d'un Apple ID gratuit.",
    "Install as": "Installer en tant que",
    "LiveContainer2 and 3 open the apps you convert to shared apps in LiveContainer, so two of those can be open at once. Install LiveContainer itself first. Each copy counts as one of the three apps a free Apple ID allows.":
        "LiveContainer2 et 3 ouvrent les apps que vous convertissez en apps partagées dans LiveContainer : deux d'entre elles peuvent ainsi être ouvertes à la fois. Installez d'abord LiveContainer lui-même. Chaque copie compte parmi les trois apps qu'autorise un Apple ID gratuit.",
    "Install LiveContainer with this Apple ID first: its copies share its apps.":
        "Installez d'abord LiveContainer avec cet Apple ID : ses copies partagent ses apps.",
    "SideInstaller makes copies of LiveContainer with an Apple ID only. Pick yours under Settings › Signing.":
        "SideInstaller ne fait des copies de LiveContainer qu'avec un Apple ID. Choisissez le vôtre dans Réglages › Signature.",
    "Opening LiveContainer": "Ouverture de LiveContainer",
    "LiveContainer has %@ and installs it now.": "LiveContainer a %@ et l'installe maintenant.",
    "Waiting for LiveContainer to ask for %@": "En attente que LiveContainer demande %@",
    "LiveContainer is getting %@": "LiveContainer reçoit %@",
    "LiveContainer stopped reading the app. Try again.":
        "LiveContainer a cessé de lire l'app. Réessayez.",
    "LiveContainer didn't ask for the app. Open it, close what runs in it, then try again.":
        "LiveContainer n'a pas demandé l'app. Ouvrez-le, fermez ce qui y tourne, puis réessayez.",

    // MARK: - Links that add a source

    "Add this source?": "Ajouter cette source ?",
    "Its apps, their updates and its news show under Sources. Only add a source you trust: anyone can publish one.":
        "Ses apps, leurs mises à jour et ses actualités s'affichent dans Sources. N'ajoutez qu'une source de confiance : n'importe qui peut en publier une.",
    "That link has no source in it. It needs ?url= followed by the https:// address of the source.":
        "Ce lien ne contient aucune source. Il lui faut ?url= suivi de l'adresse https:// de la source.",
    "That link names no app. It needs ?app= followed by the app's bundle ID.":
        "Ce lien ne désigne aucune app. Il lui faut ?app= suivi du bundle id de l'app.",

    // MARK: - Sources: news, and their links in and out

    "There's no source link in it.": "Il n'y a aucun lien de source dedans.",
    "Added %d sources.": "%d sources ajoutées.",
    "Added 1 source.": "1 source ajoutée.",
    "You already had %d of them.": "Vous en aviez déjà %d.",
    "You already had 1 of them.": "Vous en aviez déjà 1.",
    "%d more": "%d de plus",
    "Not added: %@": "Non ajoutées : %@",
    "News": "Actualités",
    "Show all %d": "Afficher les %d",
    "Copy the links": "Copier les liens",
    "Save as a file": "Enregistrer dans un fichier",
    "Import sources": "Importer des sources",
    "Copy a link that adds it": "Copier un lien qui l'ajoute",
    "Read this source": "Lire cette source",
    "Show its news": "Afficher ses actualités",
    "Paste the links of sources, one under the other, or choose a file with them.":
        "Collez les liens des sources, l'un sous l'autre, ou choisissez un fichier qui les contient.",
    "Choose a file": "Choisir un fichier",
    "Show %@": "Afficher %@",
    "Read more": "En savoir plus",

    // MARK: - JIT: own scripts and Home Screen icons

    "%@ stopped: %@": "%@ s'est arrêté : %@",
    "In Settings, tap Profile Downloaded, then Install. After that, the icon for %@ is on the Home Screen.":
        "Dans Réglages, touchez Profil téléchargé, puis Installer. L'icône de %@ sera alors sur l'écran d'accueil.",
    "Safari didn't take the profile. Try again, and tap Allow when Safari asks.":
        "Safari n'a pas pris le profil. Réessayez, et touchez Autoriser quand Safari le demande.",
    "LiveContainer's script": "Script de LiveContainer",
    "%@ isn't a script SideInstaller can keep: a .js file up to 512 KB.":
        "%@ n'est pas un script que SideInstaller peut garder : il faut un fichier .js de 512 Ko maximum.",
    "%@ isn't a script that can run: %@": "%@ n'est pas un script exécutable : %@",
    "Add to the Home Screen": "Ajouter à l'écran d'accueil",
    "Open Safari": "Ouvrir Safari",
    "An icon that opens %@ with JIT, through SideInstaller. Safari asks about a profile: tap Allow, then Done. Then, in Settings, tap Profile Downloaded and Install.":
        "Une icône qui ouvre %@ avec le JIT, par SideInstaller interposé. Safari pose une question sur un profil : touchez Autoriser, puis OK. Ensuite, dans Réglages, touchez Profil téléchargé et Installer.",
    "Remove %@?": "Supprimer %@ ?",
    "Apps that use it go back to Auto.": "Les apps qui l'utilisent repassent en Auto.",
    "Home Screen icon": "Icône sur l'écran d'accueil",
    "Your own scripts": "Vos propres scripts",
    "JIT scripts made for StikDebug (.js). Pick one in the menu under an app's name.":
        "Scripts JIT conçus pour StikDebug (.js). Choisissez-en un dans le menu sous le nom d'une app.",
    "Import a script": "Importer un script",
    "With JIT on, as soon as this iPhone's debugger is ready.":
        "Avec le JIT activé, dès que le débogueur de cet iPhone est prêt.",

    // MARK: - Mobile Data Mode with Clash Mi

    "No Wi-Fi around? With the free app Clash Mi in place of WireGuard it works on mobile data too: SideInstaller's Settings show how, under Backup connection.":
        "Pas de Wi-Fi à proximité ? Avec l'app gratuite Clash Mi à la place de WireGuard, cela marche aussi en données cellulaires : les Réglages de SideInstaller expliquent comment, dans Connexion de secours.",
    "Use mobile data": "Utiliser les données cellulaires",
    "On mobile data": "En données cellulaires",
    "On mobile data, SideInstaller connects with Mobile Data Mode, which needs a VPN that keeps going in Airplane Mode. WireGuard pauses then; the free app Clash Mi doesn't.":
        "En données cellulaires, SideInstaller se connecte avec le Mode données cellulaires, qui a besoin d'un VPN qui reste actif en mode Avion. WireGuard se met alors en pause ; l'app gratuite Clash Mi, non.",
    "Get Clash Mi from the App Store.": "Téléchargez Clash Mi dans l'App Store.",
    "Tap Add to Clash Mi, then Add there.": "Touchez Ajouter à Clash Mi, puis Ajouter dans l'app.",
    "In Clash Mi, pick the profile SideInstaller and connect. Then come back here.":
        "Dans Clash Mi, choisissez le profil SideInstaller et connectez-vous. Revenez ensuite ici.",
    "Add to Clash Mi": "Ajouter à Clash Mi",
    "Waiting for Clash Mi to add the profile…": "En attente que Clash Mi ajoute le profil…",
    "It works on Wi-Fi too. Unlike WireGuard's, this VPN carries all of this iPhone's traffic, which goes on as it is.":
        "Cela marche aussi en Wi-Fi. Contrairement à celui de WireGuard, ce VPN voit passer tout le trafic de cet iPhone, qui continue tel quel.",
    "Clash Mi has the profile. Pick SideInstaller in it and connect.":
        "Clash Mi a le profil. Choisissez-y SideInstaller et connectez-vous.",
    "Clash Mi isn't installed on this iPhone.": "Clash Mi n'est pas installé sur cet iPhone.",
    "Clash Mi didn't add the profile. Tap Add to Clash Mi, then Add there.":
        "Clash Mi n'a pas ajouté le profil. Touchez Ajouter à Clash Mi, puis Ajouter dans l'app.",

    // MARK: - Proxy

    "Proxy": "Proxy",
    "The proxy can't be reached. Check its address and port.":
        "Le proxy est injoignable. Vérifiez son adresse et son port.",
    "That isn't a proxy of this kind.": "Ce n'est pas un proxy de ce type.",
    "The proxy refused the user name or password.":
        "Le proxy a refusé le nom d'utilisateur ou le mot de passe.",
    "The proxy answers, but the internet can't be reached through it.":
        "Le proxy répond, mais internet est injoignable à travers lui.",
    "The proxy didn't answer in time.": "Le proxy n'a pas répondu à temps.",
    "The proxy is connected.": "Le proxy est connecté.",
    "The proxy is connected, but %@ doesn't answer through it.":
        "Le proxy est connecté, mais %@ ne répond pas à travers lui.",
    "Use the proxy": "Utiliser le proxy",
    "For a network that blocks Apple or GitHub. Signing in, the sources and downloads go through it; installing on this iPhone doesn't.":
        "Pour un réseau qui bloque Apple ou GitHub. La connexion au compte, les sources et les téléchargements passent par lui ; pas l'installation sur cet iPhone.",
    "Address and port": "Adresse et port",
    "User name, if it has one": "Nom d'utilisateur, s'il y en a un",
    "Password (unchanged)": "Mot de passe (inchangé)",
    "Password, if it has one": "Mot de passe, s'il y en a un",
    "Connect": "Se connecter",
    "Connecting…": "Connexion…",
    "Type its address and port, such as proxy.example.com:8080.":
        "Saisissez son adresse et son port, par exemple proxy.example.com:8080.",
    "Remove the proxy": "Supprimer le proxy",

    // MARK: - About

    "Where taking over App IDs, Apple TV, the Apple Watch and more come from. By barismd, MIT.":
        "C'est de là que viennent la réutilisation des App ID, l'Apple TV, l'Apple Watch et plus encore. Par barismd, MIT.",
    "How an app gets to the Apple Watch through the iPhone. By AdminZachary, MIT.":
        "Comment une app arrive sur l'Apple Watch en passant par l'iPhone. Par AdminZachary, MIT.",

    // MARK: - Certificates iOS refuses, and SideInstaller updating itself

    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. Under Tools › Certificates, revoke the one SideInstaller signs with, then try again: it gets a new one.":
        "iOS indique que le certificat qui a signé cette app n'est plus valide : il a été révoqué ou a expiré. Dans Outils › Certificats, révoquez celui avec lequel SideInstaller signe, puis réessayez : il en obtient un nouveau.",
    "iOS says your certificate “%@” is no longer valid: it was revoked or has run out. Import another one under Settings › Signing, or pick your Apple ID there.":
        "iOS indique que votre certificat « %@ » n'est plus valide : il a été révoqué ou a expiré. Importez-en un autre dans Réglages › Signature, ou choisissez-y votre Apple ID.",
    "This app's provisioning profile is banned (0xe8008024), so the device won't install it. Signing it again probably won't help: sign in with another Apple ID.":
        "Le profil de provisionnement de cette app est banni (0xe8008024), l'appareil ne l'installera donc pas. La signer à nouveau ne servira sans doute à rien : connectez-vous avec un autre Apple ID.",
    "Your provisioning profile “%@” is banned (0xe8008024), so iOS won't install apps signed with it. Import another certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "Votre profil de provisionnement « %@ » est banni (0xe8008024), iOS n'installera donc pas les apps signées avec lui. Importez un autre certificat et un autre profil dans Réglages › Signature, ou choisissez-y votre Apple ID.",
    "iOS refused your certificate":
        "iOS a refusé votre certificat",
    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. If this iPhone's date is wrong, set it right and tap Install again. Otherwise revoke the certificate: SideInstaller gets a new one and the install continues. It can't be undone.":
        "iOS indique que le certificat qui a signé cette app n'est plus valide : il a été révoqué ou a expiré. Si la date de cet iPhone est fausse, corrigez-la et touchez à nouveau Installer. Sinon, révoquez le certificat : SideInstaller en obtient un nouveau et l'installation continue. C'est irréversible.",
    "SideInstaller closes when the new version is in place. That's iOS replacing it, not a crash: open it again from the Home Screen.":
        "SideInstaller se ferme quand la nouvelle version est en place. C'est iOS qui la remplace, pas un plantage : rouvrez-la depuis l'écran d'accueil.",
    "Open it again in a moment.":
        "Rouvrez-la dans un instant.",
    "This is the new SideInstaller, version %@. iOS closed the old one to put it in place.":
        "Voici le nouveau SideInstaller, version %@. iOS a fermé l'ancien pour le mettre en place.",
]

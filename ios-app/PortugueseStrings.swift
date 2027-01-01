import Foundation

/// Brazilian Portuguese translations, keyed by the English string passed to
/// `L(_:)`. Missing keys fall back to English. Keep `%@`/`%d` placeholders, and
/// leave product and third-party UI names in English.
///
/// Uses the pt-BR terms iOS shows (Ajustes, Arquivos, Tela de Início).

let portugueseStrings: [String: String] = [

    // MARK: - Shared

    "Cancel": "Cancelar",
    "Copy": "Copiar",
    "Copy logs": "Copiar registros",
    "Email": "E-mail",
    "Password": "Senha",
    "Install": "Instalar",
    "Installing": "Instalando",
    "Cancelling": "Cancelando",
    "Installed": "Instalado",
    "Something went wrong": "Algo deu errado",
    "an app by Frizzle": "um app de Frizzle",
    "device": "dispositivo",

    // MARK: - Welcome

    "I have accepted the": "Eu aceito os",
    "Start": "Começar",

    "You'll need a pairing file": "Você vai precisar de um arquivo de pareamento",
    "This iPhone runs iOS %@. Only iOS %@ can pair with itself, so you'll have to make a pairing file on a computer — with jitterbugpair or pymobiledevice3 — and import it in the app. SideInstaller walks you through it.":
        "Este iPhone tem o iOS %@. Só o iOS %@ consegue parear consigo mesmo, então você vai precisar criar um arquivo de pareamento num computador — com o jitterbugpair ou o pymobiledevice3 — e importá-lo no app. O SideInstaller te guia pelo processo.",

    // iOS 27 runs on this iPhone: recommended at setup

    "Update to iOS %@": "Atualize para o iOS %@",
    "This iPhone can run iOS %@, where SideInstaller works without a computer: the iPhone pairs with itself, so there's no pairing file to make. Update in Settings › General › Software Update.":
        "Este iPhone pode rodar o iOS %@, em que o SideInstaller funciona sem computador: o iPhone pareia consigo mesmo, então não é preciso criar um arquivo de pareamento. Atualize em Ajustes › Geral › Atualização de Software.",
    "OK": "OK",

    // MARK: - Account setup & Settings › Account

    "Sign in with your Apple ID": "Entre com seu Apple ID",
    "Don't worry, these are stored locally": "Fique tranquilo: isso fica guardado só neste iPhone",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in.":
        "Guardado no chaveiro deste iPhone e enviado apenas à Apple no momento de entrar.",
    "Continue": "Continuar",
    "Set this up later": "Configurar depois",
    "Add Apple ID": "Adicionar Apple ID",
    "Edit Apple ID": "Editar Apple ID",
    "Save": "Salvar",
    "Enter the password again to save this Apple ID.":
        "Digite a senha novamente para salvar este Apple ID.",
    "Account": "Conta",
    "In use": "Em uso",
    "The Apple ID can't be changed while an app is being installed or refreshed.":
        "Não dá para trocar o Apple ID enquanto um app está sendo instalado ou renovado.",
    "Edit": "Editar",
    "Remove": "Remover",
    "No Apple ID saved yet. Add one and SideInstaller will use it for every sign-in.":
        "Nenhum Apple ID salvo ainda. Adicione um e o SideInstaller vai usá-lo sempre que precisar entrar.",
    "Saved in this iPhone's keychain, and sent only to Apple when signing in. Swipe a row to edit its password or remove it.":
        "Guardado no chaveiro deste iPhone e enviado apenas à Apple no momento de entrar. Deslize uma linha para editar a senha ou removê-la.",
    "Remove this Apple ID?": "Remover este Apple ID?",
    "“%@” and its saved password will be deleted from this iPhone. Nothing changes on your Apple account.":
        "“%@” e a senha salva serão apagados deste iPhone. Nada muda na sua conta Apple.",
    "This iPhone's keychain refused to store the password (error %d), so it's kept only until SideInstaller quits.":
        "O chaveiro deste iPhone recusou guardar a senha (erro %d), então ela fica na memória só até o SideInstaller ser encerrado.",
    "No Apple ID saved. Add one in Settings › Account.":
        "Nenhum Apple ID salvo. Adicione um em Ajustes › Conta.",

    "Add your Apple ID": "Adicione seu Apple ID",
    "Open Settings with the gear at the top right.":
        "Abra os ajustes na engrenagem no canto superior direito.",
    "Under Account, tap “Add Apple ID” and enter your email and password.":
        "Em Conta, toque em “Adicionar Apple ID” e digite seu e-mail e sua senha.",

    // MARK: - Tabs, Tools menu & two-factor prompt

    "Tools": "Ferramentas",

    // MARK: - Tabs & two-factor prompt

    "Pairing": "Pareamento",
    "Certificates": "Certificados",
    "Two-Factor Code": "Código de dois fatores",
    "6-digit code": "Código de 6 dígitos",
    "Submit": "Enviar",
    "Enter the code Apple just sent to your trusted device.":
        "Digite o código que a Apple acabou de enviar ao seu dispositivo confiável.",
    "Enter the code Apple texted to %@.":
        "Digite o código que a Apple enviou por SMS para %@.",
    "Enter the code Apple texted to your phone.":
        "Digite o código que a Apple enviou por SMS para o seu telefone.",
    "Apple is calling %@. Enter the code you hear.":
        "A Apple está ligando para %@. Digite o código que você ouvir.",
    "Apple is calling your phone. Enter the code you hear.":
        "A Apple está ligando para o seu telefone. Digite o código que você ouvir.",
    "Choose how Apple should send your verification code.":
        "Escolha como a Apple deve enviar o seu código de verificação.",
    "Choose How to Get a Code":
        "Escolha como receber o código",
    "Verify":
        "Verificar",
    "Didn't get it?":
        "Não recebeu?",
    "Send a new code to my devices":
        "Enviar um novo código para meus dispositivos",
    "Text me a new code":
        "Enviar um novo código por SMS",
    "Call me again":
        "Ligar de novo",
    "Send a code to my Apple devices":
        "Enviar um código para meus dispositivos Apple",
    "Text %@":
        "SMS para %@",
    "Call %@":
        "Ligar para %@",
    "Checking the code…":
        "Verificando o código…",
    "Requesting a new code…":
        "Solicitando um novo código…",
    "Sending a code to your devices…":
        "Enviando um código para seus dispositivos…",
    "Texting a code to %@…":
        "Enviando um código por SMS para %@…",
    "Calling %@…":
        "Ligando para %@…",

    // MARK: - Install tab

    "Update available": "Atualização disponível",
    "SideInstaller %@ is available — you're on %@.":
        "O SideInstaller %@ está disponível — você está no %@.",
    "Get the latest version": "Baixar a versão mais recente",

    // Release notes (About, the update banner's "What's new")

    "Release notes": "Notas da versão",
    "What changed in each version, from GitHub.": "O que mudou em cada versão, do GitHub.",
    "New": "Nova",
    "No notes for this version.": "Nenhuma nota para esta versão.",
    "View on GitHub": "Ver no GitHub",
    "Open on GitHub": "Abrir no GitHub",
    "Couldn't load the release notes. Check your connection and try again.":
        "Não foi possível carregar as notas da versão. Verifique sua conexão e tente novamente.",
    "GitHub is limiting requests from this network. Try again in a few minutes.":
        "O GitHub está limitando as solicitações desta rede. Tente novamente em alguns minutos.",

    "From the website": "Pelo site",
    "Sign it with your Apple ID": "Assinar com seu Apple ID",
    "Install it in LiveContainer": "Instalar no LiveContainer",
    "LiveContainer isn't installed on this iPhone.": "O LiveContainer não está instalado neste iPhone.",
    "Release": "Versão",
    "Reinstall": "Reinstalar",
    "Install %@": "Instalar %@",
    "Custom .ipa": ".ipa personalizado",
    "Import .ipa": "Importar .ipa",
    "Importing…": "Importando…",
    "Replace": "Substituir",
    "or": "ou",
    "Paste a download link": "Cole um link de download",
    "SideInstaller recognizes this as %@ and sets it up just like its own download.":
        "O SideInstaller reconhece isto como %@ e o configura como se ele mesmo o tivesse baixado.",
    "Downloading… %d%%": "Baixando… %d%%",
    "Downloading… %@": "Baixando… %@",
    "iOS %@ required": "É necessário o iOS %@",
    "This iPhone runs iOS %@, which SideInstaller can't install on. Update to iOS %@ or later in Settings › General › Software Update.":
        "Este iPhone tem o iOS %@, e nessa versão o SideInstaller não consegue instalar nada. Atualize para o iOS %@ ou mais recente em Ajustes › Geral › Atualização de Software.",
    "Pairing code": "Código de pareamento",
    "Type this into the prompt in Settings.":
        "Digite este código no aviso que aparece nos Ajustes.",
    "Install stopped": "Instalação interrompida",
    "Close": "Fechar",
    "Yes": "Sim",
    "No": "Não",
    "Closing this popup will end the process. Are you sure?":
        "Fechar este pop-up vai encerrar o processo. Tem certeza?",
    "Cancel the install?": "Cancelar a instalação?",
    "Success: last steps": "Pronto: últimas etapas",
    "Action needed": "Ação necessária",
    "Step %@ of %@": "Etapa %@ de %@",
    "Show all steps": "Mostrar todas as etapas",
    "Show fewer steps": "Mostrar menos etapas",

    // MARK: - LocalDevVPN

    "LocalDevVPN isn't connected. Connect it, then try again.":
        "O LocalDevVPN não está conectado. Conecte-o e tente de novo.",

    // MARK: - Install steps

    "Check the connection": "Verificar a conexão",
    "Get pairing file": "Obter o arquivo de pareamento",
    "Open the device link": "Abrir a conexão com o dispositivo",
    "Sign in to Apple ID": "Entrar no Apple ID",
    "Download %@": "Baixar o %@",
    "Use your imported IPA": "Usar o IPA importado",
    "Use a custom .ipa instead": "Usar um .ipa personalizado",
    "Pick an .ipa to install.": "Escolha o .ipa a instalar.",
    "Signed with the Apple ID and installed as it is, without a pairing file.": "Assinado com o Apple ID e instalado como está, sem arquivo de pareamento.",
    "Open %@.": "Abra o app %@.",
    "Sign the app": "Assinar o app",
    "Finish setup": "Concluir a configuração",

    // MARK: - Pairing tab

    "Pairing file ready": "Arquivo de pareamento pronto",
    "No pairing file": "Sem arquivo de pareamento",
    "Pairing file": "Arquivo de pareamento",
    "Pairing…": "Pareando…",
    "Regenerate": "Gerar de novo",
    "Generate pairing file": "Gerar arquivo de pareamento",
    "Export pairing file": "Exportar arquivo de pareamento",
    "Pair in Settings": "Parear nos Ajustes",
    "Install into an app": "Instalar em um app",
    "Scanning": "Procurando",
    "Rescan apps": "Procurar apps de novo",
    "Scan installed apps": "Procurar apps instalados",
    "%d supported app installed": "%d app compatível instalado",
    "%d supported apps installed": "%d apps compatíveis instalados",
    "No supported apps found": "Nenhum app compatível encontrado",
    "Install an app like SideStore, StikDebug, or Feather first, then rescan.":
        "Instale antes um app como SideStore, StikDebug ou Feather e procure de novo.",
    "Install pairing": "Instalar pareamento",
    "Pairing file ready. You can export it or install it into an app below.":
        "Arquivo de pareamento pronto. Você pode exportá-lo ou instalá-lo em um app abaixo.",
    "Pairing file installed into %@.": "Arquivo de pareamento instalado no %@.",
    "Install pairing into all apps": "Instalar pareamento em todos os apps",
    "Installing into all apps": "Instalando em todos os apps",
    "Pairing file installed into all %d apps.": "Arquivo de pareamento instalado nos %d apps.",
    "Couldn't write into %@.": "Não foi possível gravar em %@.",
    "Couldn't write into %@. The pairing file went into %@.":
        "Não foi possível gravar em %@. O arquivo de pareamento foi instalado em %@.",
    "The %@ record isn't a plist dictionary.": "O registro %@ não é um dicionário plist.",

    "Import pairing file": "Importar arquivo de pareamento",
    "How do I make one?": "Como faço um?",
    "(Optional)": "(Opcional)",
    "imported pairing file": "arquivo de pareamento importado",
    "No pairing file yet — tap “Import pairing file” first.":
        "Ainda não há arquivo de pareamento — toque em “Importar arquivo de pareamento” primeiro.",
    "Pairing file missing — import it first.":
        "Arquivo de pareamento ausente — importe-o primeiro.",
    "%@ isn't a pairing file. Pick the file your computer made — a .mobiledevicepairing or .plist holding this iPhone's pair record.":
        "%@ não é um arquivo de pareamento. Escolha o arquivo que seu computador criou — um .mobiledevicepairing ou .plist com o registro de pareamento deste iPhone.",
    "iOS %@ can't create its own pairing file — that needs iOS %@. Import one made on a computer under “Pairing file”, then try again.":
        "O iOS %@ não consegue criar o próprio arquivo de pareamento — isso exige o iOS %@. Importe um feito num computador em “Arquivo de pareamento” e tente de novo.",

    // MARK: - Pairing service status

    "not paired": "não pareado",
    "connected": "conectado",
    "requesting Local Network…": "solicitando acesso à rede local…",
    "Local Network denied": "acesso à rede local negado",
    "waiting for device…": "aguardando o dispositivo…",
    "advertising — open Settings › Privacy & Security › Developer Mode":
        "anunciando — abra Ajustes › Privacidade e Segurança › Modo de Desenvolvedor",
    "enter PIN %@ in Settings": "digite o PIN %@ nos Ajustes",
    "paired: %@ (%dB)": "pareado: %@ (%d B)",
    "failed: empty pairing file": "falhou: arquivo de pareamento vazio",
    "failed: %@": "falhou: %@",
    "Pairing is already in progress.": "Já há um pareamento em andamento.",
    "Local Network permission is off. Enable it in Settings › SideInstaller › Local Network, then try again.":
        "A permissão de rede local está desativada. Ative-a em Ajustes › SideInstaller › Rede Local e tente de novo.",
    "Pairing produced an empty file. Make sure you approved the pairing request, then try again.":
        "O pareamento gerou um arquivo vazio. Confirme que você aprovou a solicitação de pareamento e tente de novo.",

    // MARK: - Certificates tab

    "Revoke this certificate?": "Revogar este certificado?",
    "Revoke": "Revogar",
    "Revoking": "Revogando",
    "“%@” will be revoked. Apps already signed with it will stop launching on every device. This can't be undone.":
        "“%@” será revogado. Os apps já assinados com ele vão parar de abrir em todos os dispositivos. Isso não pode ser desfeito.",
    "Refreshing": "Atualizando",
    "Signing in": "Entrando",
    "Refresh": "Atualizar",
    "Load certificates": "Carregar certificados",
    "%d certificate(s)": "%d certificado(s)",
    "No certificates": "Nenhum certificado",
    "This Apple ID has no development certificates to revoke.":
        "Este Apple ID não tem certificados de desenvolvimento para revogar.",
    "Expired": "Expirado",
    "Expires %@": "Expira em %@",
    "Unnamed certificate": "Certificado sem nome",
    "This certificate has no serial number, so it can't be revoked.":
        "Este certificado não tem número de série, então não pode ser revogado.",

    // Export: the certificate SideInstaller signs with, as a .p12
    "This certificate has no serial number, so it can't be exported.":
        "Este certificado não tem número de série, então não pode ser exportado.",
    "Only the certificate SideInstaller signs with can be exported: the private key of any other stays on the device that asked Apple for it.":
        "Só o certificado com que o SideInstaller assina pode ser exportado: a chave privada de qualquer outro fica no dispositivo que o pediu à Apple.",
    "Couldn't export the certificate: %@": "Não foi possível exportar o certificado: %@",
    "Export certificate": "Exportar certificado",
    "Password (optional)": "Senha (opcional)",
    "Export": "Exportar",
    "Exporting": "Exportando",
    "Saves this certificate and its private key as a .p12 file, for another signing app or a computer to sign with. Choose a password, which you'll need to import the file, or leave it empty: signing apps import it without one, but a Mac won't. Keep the file to yourself.":
        "Salva este certificado e a chave privada dele em um arquivo .p12, para outro app de assinatura ou um computador assinar com ele. Escolha uma senha, necessária para importar o arquivo, ou deixe o campo vazio: os apps de assinatura o importam sem senha, mas um Mac não. Não o passe para ninguém.",
    "SideInstaller can export only the certificate it signs with, and none of these is it: a certificate's private key stays on the device that asked Apple for it.":
        "O SideInstaller só pode exportar o certificado com que assina, e nenhum destes é ele: a chave privada de um certificado fica no dispositivo que o pediu à Apple.",
    "SideInstaller signs with this one": "O SideInstaller assina com este",
    "SideInstaller itself is signed with this one": "O próprio SideInstaller foi assinado com este",

    // MARK: - SideStore's certificate (sidestore://certificate)

    "Use SideStore's certificate": "Usar o certificado do SideStore",
    "Checking the certificate": "Verificando o certificado",
    "SideStore opens and sends back its certificate. SideInstaller then signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "O SideStore abre e devolve o certificado dele. Depois o SideInstaller também assina com ele, então com um Apple ID gratuito nenhum dos dois apps precisa revogar o do outro.",
    "Apple won't issue a second signing certificate for this Apple ID. If you're signed in to SideStore with it, SideInstaller can sign with SideStore's certificate too, and nothing is revoked. Otherwise, revoke the one it has: the install then continues, but it can't be undone.":
        "A Apple não emite um segundo certificado de assinatura para este Apple ID. Se o SideStore estiver conectado com este Apple ID, o SideInstaller também pode assinar com o certificado do SideStore, sem revogar nada. Caso contrário, revogue o que já existe: a instalação segue, mas isso não pode ser desfeito.",
    "If you're signed in to SideStore with this Apple ID, tap “Use SideStore's certificate” above: SideInstaller signs with that one too, and nothing is revoked.":
        "Se o SideStore estiver conectado com este Apple ID, toque em “Usar o certificado do SideStore” acima: o SideInstaller também assina com ele, e nada é revogado.",
    "SideInstaller signs with “%@” from now on. Nothing was revoked, so the apps already signed with it keep working.":
        "A partir de agora o SideInstaller assina com “%@”. Nada foi revogado, então os apps já assinados com ele continuam funcionando.",
    "SideInstaller already signs with “%@”.": "O SideInstaller já assina com “%@”.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID (SideStore may be signed in with a different one). Nothing was changed.":
        "Esse certificado não é deste Apple ID: ele foi revogado ou pertence a outro Apple ID (talvez o SideStore esteja conectado com outro). Nada foi alterado.",
    "The certificate siboot left isn't one of this Apple ID's: it has been revoked, or siboot signed in with another Apple ID. Nothing was changed.":
        "O certificado deixado pelo siboot não é deste Apple ID: ele foi revogado ou o siboot se conectou com outro Apple ID. Nada foi alterado.",
    "The certificate siboot left couldn't be opened with the password it left. Nothing was changed. Install SideInstaller again with siboot to sign with the same certificate.":
        "O certificado deixado pelo siboot não pôde ser aberto com a senha deixada junto. Nada foi alterado. Instale o SideInstaller de novo com o siboot para assinar com o mesmo certificado.",
    "Couldn't use that certificate: %@": "Não foi possível usar esse certificado: %@",
    "SideStore isn't installed on this iPhone, so there's no certificate to get from it.":
        "O SideStore não está instalado neste iPhone, então não há certificado para pegar dele.",
    "SideStore didn't send its certificate. If you haven't signed in to SideStore yet, it has none: sign in there with this Apple ID, then try again.":
        "O SideStore não enviou o certificado dele. Se você ainda não entrou no SideStore, ele não tem nenhum: entre lá com este Apple ID e tente de novo.",
    "Inside LiveContainer, SideStore can't send its certificate back to SideInstaller, and LiveContainer doesn't hold one yet. In LiveContainer's Settings, tap “Import Certificate From SideStore” (sign in to SideStore first if it has no certificate), then try again here.":
        "Dentro do LiveContainer, o SideStore não consegue devolver o certificado dele ao SideInstaller, e o LiveContainer ainda não tem um. Nas Settings do LiveContainer, toque em “Import Certificate From SideStore” (entre no SideStore primeiro se ele não tiver certificado) e tente de novo aqui.",
    "The certificate LiveContainer holds for SideStore isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed. If SideStore has made a new one since, tap “Refresh Certificate from SideStore” in LiveContainer's Settings, then try again here.":
        "O certificado que o LiveContainer guarda para o SideStore não é deste Apple ID: ele foi revogado ou pertence a outro Apple ID. Nada foi alterado. Se o SideStore criou um novo desde então, toque em “Refresh Certificate from SideStore” nas Settings do LiveContainer e tente de novo aqui.",
    "SideInstaller takes SideStore's certificate from LiveContainer and signs with it too, so on a free Apple ID neither app has to revoke the other's.":
        "O SideInstaller pega o certificado do SideStore no LiveContainer e também assina com ele, então com um Apple ID gratuito nenhum dos dois apps precisa revogar o do outro.",
    "Sign with this certificate?": "Assinar com este certificado?",
    "A link sent SideInstaller a signing certificate. Only use it if you asked for one: SideInstaller will sign apps with it from now on, in place of its own. It's used only if it's one of your Apple ID's certificates.":
        "Um link enviou ao SideInstaller um certificado de assinatura. Só use se você pediu um: a partir de agora o SideInstaller vai assinar os apps com ele, no lugar do próprio. Ele só é usado se for um dos certificados do seu Apple ID.",
    "Use it": "Usar",
    "That link was meant to carry a signing certificate, but what it holds can't be read.":
        "Esse link deveria trazer um certificado de assinatura, mas o conteúdo não pode ser lido.",

    // MARK: - Location tab

    "Location spoofing": "Simulação de localização",
    "Not simulating": "Sem simulação",
    "Simulated": "Simulada",
    "Pick a place": "Escolha um lugar",
    "Search for a place": "Buscar um lugar",
    "Nothing found for “%@”.": "Nada encontrado para “%@”.",
    "Set location": "Definir localização",
    "Downloading the developer disk image… %d%%": "Baixando a imagem de disco de desenvolvedor… %d%%",
    "Setting": "Definindo",
    "Reset to real location": "Voltar à localização real",
    "Some apps can tell": "Alguns apps percebem",
    "iOS marks a location set this way as simulated, and any app that asks can see that. Attendance apps, banks and some games may refuse it. SideInstaller can't hide the mark: to use one of them, reset to the real location first, then open it again.":
        "O iOS marca como simulada uma localização definida assim, e qualquer app que consulte isso consegue ver. Apps de ponto, bancos e alguns jogos podem recusá-la. O SideInstaller não consegue esconder essa marca: para usar um deles, volte primeiro à localização real e depois abra o app de novo.",
    "Location set to %@.": "Localização definida para %@.",
    "Location reset. The device is using its own again.":
        "Localização restaurada. O dispositivo voltou a usar a própria.",
    "That isn't a valid coordinate.": "Isso não é uma coordenada válida.",
    "Location session closed — set it up again.":
        "A sessão de localização foi encerrada — configure-a de novo.",
    "Downloading %@ failed (HTTP %d).": "Falha ao baixar %@ (HTTP %d).",
    "Couldn't build the download URL for %@.":
        "Não foi possível montar o endereço de download de %@.",

    // Location › saved places and GPX routes.
    "Saved places": "Lugares salvos",
    "Save this place": "Salvar este lugar",
    "Rename this place": "Renomear este lugar",
    "Rename": "Renomear",
    "Name": "Nome",
    "Show on map": "Mostrar no mapa",
    "Tap Save under the map to keep the spot under the pin. Tapping a saved place sets it straight away.":
        "Toque em Salvar abaixo do mapa para guardar o ponto sob o alfinete. Ao tocar em um lugar salvo, ele é definido na hora.",
    "Play a GPX route": "Reproduzir uma rota GPX",
    "Import a GPX, KML or GeoJSON file, or a list of coordinates, and the device moves along it at the speed you pick, then stays at its last point.":
        "Importe um arquivo GPX, KML ou GeoJSON, ou uma lista de coordenadas, e o dispositivo o percorre na velocidade que você escolher; no fim, fica no último ponto.",
    "Import GPX file": "Importar arquivo GPX",
    "Couldn't read %@ as a GPX file.": "Não foi possível ler %@ como arquivo GPX.",
    "Couldn't read %@ as a route. Import a GPX, KML or GeoJSON file, or one with a latitude and longitude on each line.":
        "Não foi possível ler %@ como rota. Importe um arquivo GPX, KML ou GeoJSON, ou um com uma latitude e uma longitude em cada linha.",
    "%@ has no track, route or waypoints in it.": "%@ não tem trilhas, rotas nem waypoints.",
    "As recorded": "Como gravado",
    "Walk": "A pé",
    "Cycle": "De bicicleta",
    "Drive": "De carro",
    "Speed": "Velocidade",
    "Play route": "Reproduzir rota",
    "Playing route · %d%%": "Reproduzindo rota · %d%%",
    "Route paused · %d%%": "Rota pausada · %d%%",
    "Pause": "Pausar",
    "Resume": "Retomar",
    "At the end": "No final",
    "Stay there": "Ficar lá",
    "Start again": "Recomeçar",
    "Go back to the real location": "Voltar à localização real",
    "Stop here": "Parar aqui",
    "%@ of %@": "%@ de %@",
    "Route finished. The device stays at its last point.":
        "Rota concluída. O dispositivo fica no último ponto.",
    "Route stopped. The device stays where it got to.":
        "Rota interrompida. O dispositivo fica onde chegou.",
    "Route playback stopped: %@": "A reprodução da rota parou: %@",
    // Location › planned routes (OpenStreetMap).
    "Add stop": "Adicionar parada",
    "Add as stop": "Adicionar como parada",
    "Plan a route": "Planejar uma rota",
    "Travel by": "Meio de transporte",
    "Goes along each street at its speed limit, from OpenStreetMap. A street without one mapped gets the usual limit for its kind of road.":
        "Percorre cada rua no limite de velocidade dela, segundo o OpenStreetMap. Uma rua sem limite mapeado recebe o limite habitual para o tipo de via.",
    "Rides streets and paths a bike can take, at a cycling pace.":
        "Percorre ruas e caminhos por onde passa uma bicicleta, em ritmo de ciclista.",
    "Walks streets and paths at a walking pace.": "Percorre ruas e caminhos em ritmo de caminhada.",
    "Start where the device is": "Começar onde o dispositivo está",
    "Move the map so the pin is on a place, then tap Add stop. Add as many as you like: the route goes to each in order.":
        "Mova o mapa para que o alfinete fique sobre um lugar e toque em Adicionar parada. Adicione quantas quiser: a rota passa por cada uma na ordem.",
    "The device's location": "Localização do dispositivo",
    "Stop %d": "Parada %d",
    "Clear stops": "Limpar paradas",
    "Move up": "Mover para cima",
    "Move down": "Mover para baixo",
    "Find route": "Encontrar rota",
    "Finding route": "Procurando rota",
    "Add one more stop to plan a route.": "Adicione mais uma parada para planejar uma rota.",
    "Routes from OpenStreetMap, © OpenStreetMap contributors":
        "Rotas do OpenStreetMap, © colaboradores do OpenStreetMap",
    "Speed limits are mapped for all of it.":
        "Os limites de velocidade estão mapeados em todo o percurso.",
    "Speed limits are mapped for %d%% of it; the rest is estimated.":
        "Os limites de velocidade estão mapeados em %d%% do percurso; o resto é estimado.",
    "Average %@": "Média de %@",
    "Speed limit %@": "Limite de velocidade %@",
    "No speed limit · going %@": "Sem limite de velocidade · a %@",
    "No limit mapped · going %@": "Sem limite mapeado · a %@",
    "Going %@": "A %@",
    "No street name": "Rua sem nome",
    "Estimated speed limit %@": "Limite de velocidade estimado %@",
    "No speed limit": "Sem limite de velocidade",
    "No route found between these stops. Move them onto roads or paths, or travel another way.":
        "Nenhuma rota encontrada entre essas paradas. Mova-as para ruas ou caminhos, ou tente outro meio de transporte.",
    "A stop is too far from any road or path. Move it closer and try again.":
        "Uma parada está longe demais de qualquer rua ou caminho. Aproxime-a e tente de novo.",
    "Too many stops for the route server. Take some out and try again.":
        "Paradas demais para o servidor de rotas. Remova algumas e tente de novo.",
    "That route is too long for the route server. Make it shorter, or split it up.":
        "Essa rota é longa demais para o servidor de rotas. Encurte-a ou divida-a.",
    "The route server is busy. Try again in a minute.":
        "O servidor de rotas está ocupado. Tente de novo em um minuto.",
    "The route server couldn't plan this route (%@).":
        "O servidor de rotas não conseguiu planejar esta rota (%@).",

    // MARK: - Entitlements tab

    "Entitlements": "Entitlements",
    "Load apps": "Carregar apps",
    "%d App ID": "%d App ID",
    "%d App IDs": "%d App IDs",
    "No App IDs": "Nenhum App ID",
    "This Apple ID hasn't registered any apps yet. Install something with SideInstaller first, then come back.":
        "Este Apple ID ainda não registrou nenhum app. Instale algo com o SideInstaller primeiro e volte aqui.",
    "Memory and performance": "Memória e desempenho",
    "Other free capabilities": "Outros recursos gratuitos",
    "Beta": "Beta",
    "Recommended": "Recomendado",
    "Select all": "Selecionar tudo",
    "None": "Nenhum",
    "Value|None": "Nenhum",
    "Enable %d selected": "Ativar %d selecionados",
    "Asking Apple": "Consultando a Apple",
    "%d of %d enabled": "%d de %d ativados",
    "Install the app again for these to take effect.":
        "Instale o app de novo para que isso passe a valer.",

    // MARK: - Sideloaded apps tab

    "Sideloaded apps": "Apps instalados por sideload",
    "Reading the device": "Lendo o dispositivo",

    // Refresh all: signing the installed apps again.
    "iOS %@ isn't supported — SideInstaller needs iOS %@ or later.":
        "O iOS %@ não é compatível: o SideInstaller precisa do iOS %@ ou posterior.",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). Under Tools › Certificates, use SideStore's certificate or revoke that one, then refresh again.":
        "A Apple não emite um certificado de assinatura para este Apple ID: ela informa que já existe um (erro 7460). Em Ferramentas › Certificados, use o certificado do SideStore ou revogue esse, e renove de novo.",
    "An install is already running. Wait for it to finish, then refresh.":
        "Já tem uma instalação em andamento. Espere ela terminar e renove depois.",
    "Getting ready": "Preparando",
    "Stopping after this app": "Parando depois deste app",
    "Refreshing %@": "Renovando %@",
    "Signed by team %@, not the one you're signed in as — refreshing it here would install a second copy.":
        "Assinado pela equipe %@, não pela que você usou para entrar: renovar aqui instalaria uma segunda cópia.",
    "Refreshed. Its seven days start again now.":
        "Renovado. Os sete dias começam de novo agora.",
    "Nothing was refreshed.": "Nada foi renovado.",
    "Refreshed %d of %d apps.": "%d de %d apps renovados.",
    "Refresh all apps?": "Renovar todos os apps?",
    "Refresh all": "Renovar todos",
    "My apps|Refresh": "Renovar",
    "%@ will be signed again with your Apple ID and installed over the copy on this device. It keeps its data, and its seven days start over.":
        "%@ será assinado de novo com o seu Apple ID e instalado por cima da cópia que está neste dispositivo. Ele mantém os dados, e os sete dias recomeçam.",
    "%d apps will be signed again with your Apple ID and installed over the copies on this device. They keep their data, and their seven days start over.":
        "%d apps serão assinados de novo com o seu Apple ID e instalados por cima das cópias que estão neste dispositivo. Eles mantêm os dados, e os sete dias recomeçam.",
    "%@ will get a new provisioning profile from Apple, so its seven days start over. If that isn't enough, it's signed and installed again. It keeps its data.":
        "%@ receberá um novo perfil de provisionamento da Apple, e os sete dias recomeçam. Se isso não bastar, será assinado e instalado de novo. Ele mantém os dados.",
    "%d apps will get new provisioning profiles from Apple, so their seven days start over. Where that isn't enough, the app is signed and installed again. They keep their data.":
        "%d apps receberão novos perfis de provisionamento da Apple, e os sete dias recomeçam. Se isso não bastar para algum, ele será assinado e instalado de novo. Eles mantêm os dados.",
    "%@ will be signed again with your certificate and installed over the copy on this device. It keeps its data.":
        "%@ será assinado de novo com seu certificado e instalado por cima da cópia que está neste dispositivo. Ele mantém os dados.",
    "%d apps will be signed again with your certificate and installed over the copies on this device. They keep their data.":
        "%d apps serão assinados de novo com seu certificado e instalados por cima das cópias que estão neste dispositivo. Eles mantêm os dados.",
    "%d app can be refreshed from this page.":
        "%d app pode ser renovado por esta página.",
    "%d apps can be refreshed from this page.":
        "%d apps podem ser renovados por esta página.",
    "Reload": "Recarregar",
    "Waiting": "Aguardando",
    "In progress": "Em andamento",
    "Failed": "Falhou",
    "%d app here has no IPA in SideInstaller, so it can't be refreshed from this page. Refresh it in whatever installed it, or import its .ipa first.":
        "%d app aqui não tem IPA no SideInstaller, então não dá para renová-lo por esta página. Renove-o no app que o instalou, ou importe o .ipa dele antes.",
    "%d apps here have no IPA in SideInstaller, so they can't be refreshed from this page. Refresh them in whatever installed them, or import their .ipa first.":
        "%d apps aqui não têm IPA no SideInstaller, então não dá para renová-los por esta página. Renove-os no app que os instalou, ou importe os .ipa deles antes.",
    "%d app": "%d app",
    "%d apps": "%d apps",
    "%d app needs refreshing": "%d app precisa ser renovado",
    "%d apps need refreshing": "%d apps precisam ser renovados",
    "No sideloaded apps": "Nenhum app por sideload",
    "Nothing on this device was installed with a provisioning profile. App Store apps don't expire, so they aren't listed here.":
        "Nada neste dispositivo foi instalado com um perfil de provisionamento. Apps da App Store não expiram, por isso não aparecem aqui.",
    "No matching profile": "Nenhum perfil correspondente",
    "Expires today": "Expira hoje",
    "Expires tomorrow": "Expira amanhã",
    "Expires in %d days — %@": "Expira em %d dias — %@",
    "Expired %@": "Expirou em %@",
    "Unused profiles": "Perfis sem uso",
    "Issued to App IDs no installed app is running on, by whichever app or service signed them. iOS keeps each until it runs out.":
        "Emitidos para App IDs que nenhum app instalado está usando, por qualquer app ou serviço que os assinou. O iOS mantém cada um até expirar.",
    "Older profiles": "Perfis mais antigos",
    "Bundle identifier": "Identificador do pacote",
    "App ID": "App ID",
    "Version": "Versão",
    "Profile name": "Nome do perfil",
    "Team": "Equipe",
    "Team ID": "ID da equipe",
    "Issued": "Emitido",
    "Profile UUID": "UUID do perfil",
    "Capabilities": "Recursos",
    "Wildcard App ID — it covers any bundle id under it, and can't carry app-specific capabilities.":
        "App ID curinga — abrange qualquer identificador de pacote abaixo dele e não pode ter recursos específicos de um app.",
    "The device has no provisioning profile for this App ID. The app may already have stopped launching — install it again to fix that.":
        "O dispositivo não tem perfil de provisionamento para este App ID. O app pode já ter parado de abrir — instale-o de novo para resolver.",

    // MARK: - Side by Side tool

    "Side by Side": "Side by Side",
    "Pair with their iPhone": "Parear com o iPhone dele",
    "Install on their iPhone": "Instalar no iPhone dele",
    "The iPhone that paired was this one. Pair from their iPhone's Settings instead. To install on this iPhone, use the Install tab.":
        "O iPhone que pareou foi este. Faça o pareamento pelos Ajustes do iPhone dele. Para instalar neste iPhone, use a aba Instalar.",
    "Enter the Apple ID to sign with, and its password.":
        "Digite o Apple ID que vai assinar o app e a senha dele.",
    "Wi-Fi is off. Both iPhones have to be on the same Wi-Fi network for this to work.":
        "O Wi-Fi está desligado. Os dois iPhones precisam estar na mesma rede Wi-Fi para isso funcionar.",
    "The release download wasn't an IPA. GitHub may be returning an error page, so try again in a minute.":
        "O download da versão não era um IPA. O GitHub pode estar devolvendo uma página de erro, então tente de novo daqui a pouco.",
    "Couldn't download the latest SideInstaller release: %@":
        "Não foi possível baixar a versão mais recente do SideInstaller: %@",
    "No SideInstaller IPA downloaded.": "Nenhum IPA do SideInstaller foi baixado.",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists (error 7460). One has to be revoked first. Use the Certificates tool if this is the Apple ID saved in Settings › Account, or developer.apple.com signed in as it otherwise.":
        "A Apple não emite um certificado de assinatura para este Apple ID: ela informa que já existe um (erro 7460). É preciso revogar um antes. Use a ferramenta Certificados, se este for o Apple ID salvo em Ajustes › Conta, ou developer.apple.com conectado com ele, caso contrário.",
    "Apple wouldn't register their iPhone with this Apple ID's developer team, so it won't issue a provisioning profile. %@":
        "A Apple não registrou o iPhone dele na equipe de desenvolvimento deste Apple ID, então não vai emitir um perfil de provisionamento. %@",
    "No pair record for their iPhone.": "Nenhum registro de pareamento para o iPhone dele.",
    "The link to their iPhone dropped. Start again.":
        "A conexão com o iPhone dele caiu. Comece de novo.",
    "Set up someone else's iPhone": "Configure o iPhone de outra pessoa",
    "Same Wi-Fi network": "Mesma rede Wi-Fi",
    "Apple ID to sign with": "Apple ID que vai assinar",
    "Waiting for them to pair in Settings…":
        "Aguardando ele parear nos Ajustes…",
    "Waiting for them to enter the code…":
        "Aguardando ele digitar o código…",
    "Pair their iPhone in Settings":
        "Pareie o iPhone dele nos Ajustes",
    "Their iPhone won't ask by itself. Pairing starts from its Settings.":
        "O iPhone dele não vai pedir sozinho. O pareamento começa nos Ajustes dele.",
    "On their iPhone, open Settings › Privacy & Security › Developer Mode.":
        "No iPhone dele, abra Ajustes › Privacidade e Segurança › Modo de Desenvolvedor.",
    "Tap “Pair with %@”.":
        "Toque em “Parear com o %@”.",
    "Enter their iPhone’s passcode if it asks for it.":
        "Digite o código do iPhone dele, se ele pedir.",
    "Type the code that appears here into the prompt on their iPhone.":
        "Digite o código que aparece aqui no aviso do iPhone dele.",
    "Type this into the prompt on their iPhone.":
        "Digite este código no aviso que aparece no iPhone dele.",
    "SideInstaller is already waiting for an iPhone to pair with it, from the Install tab, the Pairing page, or an earlier attempt here. Finish that pairing, or close and reopen SideInstaller, then try again.":
        "O SideInstaller já está esperando um iPhone parear com ele, pela aba Instalar, pela página Pareamento ou por uma tentativa anterior aqui. Termine esse pareamento, ou feche e abra o SideInstaller de novo, e tente outra vez.",
    "Pairing with their iPhone didn't finish: %@":
        "O pareamento com o iPhone dele não terminou: %@",
    "Their iPhone at %@ refused the connection. It only accepts one while Developer Mode is on, and iOS asks to confirm Developer Mode again after every restart: on their iPhone, turn it on under Settings › Privacy & Security › Developer Mode, then try again.":
        "O iPhone dele em %@ recusou a conexão. Ele só aceita com o Modo de Desenvolvedor ligado, e o iOS pede para confirmar de novo depois de cada reinício: no iPhone dele, ative em Ajustes › Privacidade e Segurança › Modo de Desenvolvedor e tente outra vez.",
    "Couldn't reach their iPhone at %@. Check that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "Não foi possível alcançar o iPhone dele em %@. Confira se os dois iPhones estão na mesma rede Wi-Fi e se a Rede Local está ativada para o SideInstaller nos Ajustes deste iPhone. Redes de convidados e redes públicas muitas vezes impedem que os aparelhos se comuniquem.",
    "The link to their iPhone didn't come up: %@":
        "Não foi possível abrir a conexão com o iPhone dele: %@",
    "%d%% downloaded": "%d%% baixado",
    "%d%% uploaded": "%d%% enviado",
    "Start the install": "Iniciar a instalação",
    "Clear their details": "Limpar os dados dele",
    "This iPhone is still paired with theirs. Clearing forgets it.":
        "Este iPhone ainda está pareado com o dele. Limpar desfaz esse pareamento.",
    "On their iPhone: Settings › General › VPN & Device Management.":
        "No iPhone dele: Ajustes › Geral › VPN e Gerenciamento de Dispositivo.",
    "Tap the Apple ID under “Developer App”, then tap Trust.":
        "Toque no Apple ID em “App do Desenvolvedor” e depois em Confiar.",

    // MARK: - Side by Side, step by step

    "Couldn't download %@: %@": "Não foi possível baixar %@: %@",
    "Their iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. They need to delete one, then you can try again.":
        "O iPhone dele já tem três apps assinados com um Apple ID gratuito, o máximo que o iOS permite, contando os expirados. É preciso apagar um, e então você pode tentar de novo.",
    "%@ is on their iPhone, but its pairing file couldn't be added (%@). Run Side by Side again, or import a pairing file in %@.":
        "%@ está no iPhone dele, mas não foi possível adicionar o arquivo de pareamento (%@). Rode o Side by Side de novo ou importe um arquivo de pareamento no %@.",
    "Get started": "Começar",
    "What should go on their iPhone?": "O que vai para o iPhone dele?",
    "Pick one. You can come back for another one later.":
        "Escolha um. Você pode voltar para outro depois.",
    "Which Apple ID signs it?": "Qual Apple ID assina?",
    "The app is signed with it, and needs it again every 7 days to keep opening. Use the iPhone owner's.":
        "O app é assinado com ele e precisa dele de novo a cada 7 dias para continuar abrindo. Use o do dono do iPhone.",
    "Their Apple ID": "O Apple ID dele",
    "Recommended: they keep their apps signed with it.":
        "Recomendado: com ele, os apps dele continuam assinados.",
    "My Apple ID": "Meu Apple ID",
    "Only if you'll keep their apps signed yourself: they won't have this Apple ID's password.":
        "Só se você mesmo for manter os apps dele assinados: ele não terá a senha deste Apple ID.",
    "Used for this install only, and never saved.": "Usado só nesta instalação e nunca salvo.",
    "Apple may send a code to their devices, so keep their iPhone close.":
        "A Apple pode enviar um código para os dispositivos dele: mantenha o iPhone dele por perto.",
    "Get their iPhone ready": "Prepare o iPhone dele",
    "Do this on their iPhone, then start.": "Faça isto no iPhone dele e depois comece.",
    "Connect their iPhone to the same Wi-Fi network as this one.":
        "Conecte o iPhone dele à mesma rede Wi-Fi deste.",
    "Turn on Developer Mode under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "Ative o Modo de Desenvolvedor em Ajustes › Privacidade e Segurança › Modo de Desenvolvedor e confirme depois de reiniciar.",
    "Unlock their iPhone and keep it next to this one.":
        "Desbloqueie o iPhone dele e deixe-o ao lado deste.",
    "Installing %@ on their iPhone": "Instalando %@ no iPhone dele",
    "Waiting for their iPhone…": "Aguardando o iPhone dele…",
    "Looking for their iPhone…": "Procurando o iPhone dele…",
    "Handing over the pairing file…": "Entregando o arquivo de pareamento…",
    "Change details": "Alterar dados",
    "%@ is on their iPhone": "%@ está no iPhone dele",
    "Finish on their iPhone": "Conclua no iPhone dele",
    "This iPhone no longer keeps a pairing with theirs.":
        "Este iPhone não guarda mais um pareamento com o dele.",
    "Install another app": "Instalar outro app",
    "Open SideStore and sign in with the same Apple ID. Its pairing file is already in place.":
        "Abra o SideStore e entre com o mesmo Apple ID. O arquivo de pareamento já está no lugar.",
    "Open LiveContainer, go to its Settings tab, and tap “Import Certificate From SideStore”.":
        "Abra o LiveContainer, vá até a aba Settings e toque em “Import Certificate From SideStore”.",

    // MARK: - Settings

    "Settings": "Ajustes",
    "Done": "OK",
    "Language": "Idioma",
    "App language": "Idioma do app",
    "Main color": "Cor principal",
    "Secondary color": "Cor secundária",
    "Cards, popups and quiet buttons use a dark shade of it.": "Os cartões, os pop-ups e os botões secundários usam um tom escuro dela.",
    "Custom": "Personalizada",
    "Hex code": "Código hexadecimal",
    "Blue": "Azul",
    "Purple": "Roxo",
    "Pink": "Rosa",
    "Red": "Vermelho",
    "Orange": "Laranja",
    "Yellow": "Amarelo",
    "Green": "Verde",
    "Teal": "Verde-azulado",
    "Sounds": "Sons",
    "Sound effects": "Efeitos sonoros",
    "Auto": "Automático",
    // The Tunnel section: starting LocalDevVPN from here.
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic — the device just isn't listening on its pairing port. That port only opens while Developer Mode is on, and iOS asks for it again after every restart: turn it on under Settings › Privacy & Security › Developer Mode, then try again. If it's already on, pair this iPhone again under “Pairing file”.":
        "Algo em %@:%d recusou a conexão, então o túnel está funcionando: é o dispositivo que não está escutando na porta de pareamento. Essa porta só abre com o Modo de Desenvolvedor ligado, e o iOS pede de novo depois de cada reinício: ative em Ajustes › Privacidade e Segurança › Modo de Desenvolvedor e tente outra vez. Se já estiver ligado, pareie este iPhone de novo em “Arquivo de pareamento”.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port: Developer Mode is off. Turn it on under Settings › Privacy & Security › Developer Mode (the iPhone restarts), then try again.":
        "Algo em %@:%d recusou a conexão, então o túnel está funcionando, mas este iPhone não está escutando na porta de pareamento: o Modo de Desenvolvedor está desligado. Ative em Ajustes › Privacidade e Segurança › Modo de Desenvolvedor (o iPhone reinicia) e tente outra vez.",
    "Something at %@:%d refused the connection, so the tunnel is carrying traffic, but this iPhone isn't listening on its pairing port, although Developer Mode is on. Pair this iPhone again under “Pairing file”, then try again. If it still fails, restart the iPhone.":
        "Algo em %@:%d recusou a conexão, então o túnel está funcionando, mas este iPhone não está escutando na porta de pareamento, embora o Modo de Desenvolvedor esteja ligado. Pareie este iPhone de novo em “Arquivo de pareamento” e tente outra vez. Se ainda falhar, reinicie o iPhone.",
    "Start LocalDevVPN when needed": "Iniciar o LocalDevVPN quando for preciso",
    "Start LocalDevVPN now": "Iniciar o LocalDevVPN agora",

    "Downloaded IPAs": "IPAs baixados",
    "%@ used": "%@ em uso",
    "imported": "importado",
    "No downloaded IPAs. Ones you install from the Install tab are cached here.":
        "Nenhum IPA baixado. Os que você instala pela aba Instalar ficam guardados aqui.",
    "Downloaded %@": "Baixado em %@",
    "Added %@": "Adicionado em %@",
    "Delete this download?": "Apagar este download?",
    "Delete": "Apagar",
    "“%@” (%@) will be removed. You can download it again any time from the Install tab.":
        "“%@” (%@) será removido. Você pode baixá-lo de novo quando quiser pela aba Instalar.",
    "“%@” (%@) will be removed. SideInstaller can still refresh an app installed from it with a new provisioning profile, but can't sign the app again without this file.":
        "“%@” (%@) será removido. O SideInstaller ainda poderá renovar um app instalado com este arquivo usando um novo perfil de provisionamento, mas sem o arquivo não poderá assiná-lo de novo.",
    "Couldn't delete %@: %@": "Não foi possível apagar %@: %@",
    "Server": "Servidor",
    "Custom…": "Personalizado…",
    "Server URL": "URL do servidor",
    "Anisette Server": "Servidor Anisette",
    "Starts with %@": "Começa por %@",
    "Auto starts with the server that signed in last, then tries the others, the ones most likely to work first.":
        "O modo Automático começa pelo servidor do último login bem-sucedido e depois tenta os outros, primeiro os com mais chance de funcionar.",
    "Only this server is tried. If it fails, so does sign-in: choose Auto to have SideInstaller try the others.":
        "Só este servidor é tentado. Se ele falhar, o login também falha: escolha Automático para o SideInstaller tentar os outros.",
    "Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let SideInstaller try the others when one fails.":
        "Só o servidor escolhido em Ajustes › Servidor Anisette foi tentado. Escolha Automático lá para o SideInstaller tentar os outros quando um falhar.",
    "Apple refused the sign-in before checking your password (error -29004, “possible environment mismatch”). It isn't about your Apple ID or your password: Apple didn't accept the device details the anisette server sent. Try again later, pick another server in Settings › Anisette Server, or check for a SideInstaller update.":
        "A Apple recusou o início de sessão antes de verificar sua senha (erro -29004, “possible environment mismatch”). Não é o seu Apple ID nem a sua senha: a Apple não aceitou os dados do dispositivo enviados pelo servidor Anisette. Tente de novo mais tarde, escolha outro servidor em Ajustes › Servidor Anisette ou veja se há uma atualização do SideInstaller.",
    "Device IP": "IP do dispositivo",
    "Advanced": "Avançado",
    "Refresh with profiles only": "Renovar só com os perfis",
    "A refresh installs only a new provisioning profile, which saves space and time. When the new profile can't replace the old one, the app is signed and installed again as usual.":
        "Uma renovação instala apenas um novo perfil de provisionamento, o que economiza espaço e tempo. Quando o novo perfil não pode substituir o antigo, o app é assinado e instalado de novo, como de costume.",
    "Refresh links run without asking": "Links de renovação rodam sem perguntar",
    "A sideinstaller://refresh link then starts Refresh all as soon as it's opened, so a Shortcuts automation can run it with nobody there. Links that install or import something still ask first.":
        "Um link sideinstaller://refresh então inicia Renovar todos assim que é aberto, para que uma automação do Atalhos possa usá-lo sem ninguém por perto. Os links que instalam ou importam algo continuam perguntando antes.",
    "A link asked SideInstaller to refresh every app it can, as Refresh all does. The apps keep their data. To let these links run without asking, for an automation, turn on Settings › Advanced › Refresh links run without asking.":
        "Um link pediu ao SideInstaller para renovar todos os apps que ele pode, como faz Renovar todos. Os apps mantêm seus dados. Para que esses links rodem sem perguntar, para uma automação, ative Ajustes › Avançado › Links de renovação rodam sem perguntar.",
    "Clear": "Limpar",
    "Activity Log (%d)": "Registro de atividade (%d)",
    "Verbose logging": "Registro detalhado",
    "Adds the messages exchanged with iOS to the log, for tracking down a connection problem. Leave it off otherwise, as they quickly fill the log.":
        "Adiciona ao registro as mensagens trocadas com o iOS, para encontrar um problema de conexão. Fora isso, deixe desligado, pois elas enchem o registro rapidamente.",

    // Settings › Developer Mode: AMFI requests over the device link.
    "Developer Mode": "Modo de Desenvolvedor",
    "Show Developer Mode in Settings": "Mostrar o Modo de Desenvolvedor nos Ajustes",
    "Turn on Developer Mode": "Ativar o Modo de Desenvolvedor",
    "Asking this iPhone…": "Consultando este iPhone…",
    "Both need a link to this iPhone that already works: LocalDevVPN plus a pairing file, such as one imported on iOS 17.4 to 26. On iOS 27 the link itself needs Developer Mode, so they can't bring back a missing option there.":
        "Os dois precisam de uma conexão com este iPhone que já funcione: o LocalDevVPN e um arquivo de pareamento, como um importado no iOS 17.4 a 26. No iOS 27 a própria conexão precisa do Modo de Desenvolvedor, então eles não conseguem trazer de volta a opção que sumiu.",
    "Turn on Developer Mode?": "Ativar o Modo de Desenvolvedor?",
    "Turn On and Restart": "Ativar e reiniciar",
    "This iPhone restarts right away. Once you unlock it, tap Turn On in the alert that appears. iOS allows this only while the iPhone has no passcode.":
        "Este iPhone reinicia na hora. Depois de desbloquear, toque em Ativar no alerta que aparecer. O iOS só permite isso quando o iPhone não tem código.",
    "Developer Mode is already on.": "O Modo de Desenvolvedor já está ativado.",
    "Developer Mode now shows under Settings › Privacy & Security, near the bottom. Turn it on there, and iOS restarts to finish.":
        "O Modo de Desenvolvedor agora aparece em Ajustes › Privacidade e Segurança, perto do fim. Ative por lá, e o iOS reinicia para concluir.",
    "Developer Mode is set to turn on, and this iPhone restarts now. Once you unlock it, tap Turn On.":
        "O Modo de Desenvolvedor vai ser ativado, e este iPhone reinicia agora. Depois de desbloquear, toque em Ativar.",
    "An install is already running. Wait for it to finish, then try again.":
        "Já tem uma instalação em andamento. Espere ela terminar e tente de novo.",
    "iOS turns Developer Mode on from here only while this iPhone has no passcode. Tap “Show Developer Mode in Settings” and turn it on there instead.":
        "O iOS só ativa o Modo de Desenvolvedor daqui quando este iPhone não tem código. Toque em “Mostrar o Modo de Desenvolvedor nos Ajustes” e ative por lá.",
    "This iPhone didn't take the Developer Mode request: %@":
        "Este iPhone não aceitou o pedido do Modo de Desenvolvedor: %@",

    // MARK: - Release channels & downloads

    "Stable": "Estável",
    "Nightly": "Nightly",

    // Version picker (Advanced)

    "%@ version": "Versão do %@",
    "Latest": "Mais recente",
    "Latest (%@)": "Mais recente (%@)",
    "Couldn't load the other versions: %@": "Não foi possível carregar as outras versões: %@",
    "Try again": "Tentar de novo",

    "couldn't find the IPA in the %@ %@ release":
        "não foi possível encontrar o IPA na versão %@ %@",
    "%@ has no %@ release right now": "o %@ não tem nenhuma versão %@ no momento",
    "bad asset URL": "endereço de arquivo inválido",
    "GitHub is rate-limiting this network — it isn't blocked, and the limit clears itself. Try again %@.":
        "O GitHub está limitando as requisições desta rede — ela não está bloqueada, e o limite se resolve sozinho. Tente de novo %@.",
    "GitHub answered HTTP %d%@": "O GitHub respondeu HTTP %d%@",
    "GitHub isn't serving %@ right now — the repository has been taken down, moved or made private, so there's nothing to download. Nothing is wrong with this iPhone or its network.":
        "O GitHub não está disponibilizando %@ no momento — o repositório foi removido, movido ou tornado privado, então não há nada para baixar. Não há nada de errado com este iPhone nem com a rede dele.",
    "couldn't reach GitHub: %@": "não foi possível acessar o GitHub: %@",
    "GitHub's answer wasn't release information (%@) — something on this network may have replaced it.":
        "A resposta do GitHub não trazia informações de versão (%@) — algo nesta rede pode tê-la substituído.",
    "what downloaded as %@ isn't an IPA — something on this network returned a page instead, or the transfer stopped partway.":
        "o que foi baixado como %@ não é um IPA — algo nesta rede devolveu uma página no lugar, ou a transferência parou no meio.",
    "that link answered HTTP %d — it isn't a direct download, or it needs a sign-in.":
        "esse link respondeu HTTP %d — ele não é um download direto, ou exige que você entre numa conta.",
    "GitHub has no build of %@'s %@ branch to download right now.":
        "O GitHub não tem agora nenhuma versão do branch %2$@ de %1$@ para baixar.",
    "couldn't download %@ through nightly.link, which passes on GitHub's builds: %@":
        "não foi possível baixar %@ pelo nightly.link, que repassa as versões compiladas pelo GitHub: %@",
    "the %@ build that arrived isn't the file GitHub recorded, so it isn't installed. Try again later.":
        "a versão de %@ que chegou não é o arquivo que o GitHub registrou, então ela não será instalada. Tente de novo mais tarde.",

    // MARK: - Engine failures

    "Two-factor verification was cancelled.": "A verificação em duas etapas foi cancelada.",
    "Incorrect Apple ID or password. Check your Apple Account email and password, then try again.":
        "Apple ID ou senha incorretos. Confira o e-mail e a senha da sua conta Apple e tente de novo.",
    "Apple ID sign-in failed on %@. Error: %@":
        "Falha ao entrar no Apple ID em %@. Erro: %@",
    "Apple ID sign-in failed on %@. Error via %@: %@":
        "Falha ao entrar no Apple ID em %@. Erro via %@: %@",
    "Apple's sign-in server refused the request (HTTP 503). It isn't your password or the anisette server, so trying more servers won't help. Try again later, or update SideInstaller.":
        "O servidor de login da Apple recusou a solicitação (HTTP 503). Não é a sua senha nem o servidor anisette, então tentar outros servidores não vai adiantar. Tente de novo mais tarde ou atualize o SideInstaller.",
    "“%@” makes its anisette data with Apple's Android library, and Apple now refuses to finish signing in through those servers (error -80046), after your password and code. In Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "“%@” gera os dados anisette com a biblioteca Android da Apple, e agora a Apple se recusa a concluir o login por esses servidores (erro -80046), depois da sua senha e do código. Em Ajustes › Servidor Anisette, escolha Automático ou um servidor Mac como “SideStore (New)”.",
    "Apple refused to finish signing in (error -80046), even through a Mac anisette server, the kind it still accepted. Try again later, or check for a SideInstaller update.":
        "A Apple se recusou a concluir o login (erro -80046), mesmo por um servidor anisette Mac, o tipo que ela ainda aceitava. Tente de novo mais tarde ou veja se há uma atualização do SideInstaller.",
    "Apple refused to finish signing in through “%@” (error -80046). It now only accepts sign-ins through anisette servers on its macOS library: in Settings › Anisette Server, choose Auto or a Mac server such as “SideStore (New)”.":
        "A Apple se recusou a concluir o login por “%@” (erro -80046). Agora ela só aceita logins por servidores anisette com a biblioteca macOS dela: em Ajustes › Servidor Anisette, escolha Automático ou um servidor Mac como “SideStore (New)”.",
    "Apple won't send a code by text or call to this sign-in, so it was sent to your Apple devices.":
        "A Apple não envia código por SMS nem por ligação para este login, então ele foi enviado para seus dispositivos Apple.",
    "Apple didn't confirm sending a code to your Apple devices. If one arrived, enter it; if not, try another way.":
        "A Apple não confirmou o envio de um código para seus dispositivos Apple. Se chegou um, digite-o; se não, tente de outra forma.",
    "SideInstaller can't reach Apple's sign-in server (gsa.apple.com), though this iPhone has an internet connection. Something is blocking it: a firewall, a DNS filter or ad blocker, Screen Time content restrictions, or another VPN app. Turn it off or try another network, then try again.":
        "O SideInstaller não consegue acessar o servidor de login da Apple (gsa.apple.com), embora este iPhone esteja conectado à internet. Algo está bloqueando: um firewall, um filtro de DNS ou bloqueador de anúncios, as restrições de conteúdo do Tempo de Uso ou outro app de VPN. Desative-o ou tente outra rede e tente de novo.",
    "SideInstaller can't reach Apple: Cellular Data is turned off for it. Turn SideInstaller on in Settings › Cellular, or join a Wi-Fi network with internet access, then try again.":
        "O SideInstaller não consegue acessar a Apple: os dados celulares estão desativados para ele. Ative o SideInstaller em Ajustes › Celular ou conecte-se a uma rede Wi-Fi com acesso à internet e tente de novo.",
    "SideInstaller can't reach Apple: iOS isn't letting it use Wi-Fi. In Settings › Apps › SideInstaller › Wireless Data, choose WLAN & Cellular Data, then try again.":
        "O SideInstaller não consegue acessar a Apple: o iOS não permite que ele use o Wi-Fi. Em Ajustes › Apps › SideInstaller › Dados Sem Fio, escolha WLAN e Dados Celulares e tente de novo.",
    "SideInstaller can't reach Apple: a VPN set to carry all traffic is disconnected, so iOS is holding traffic back. Reconnect it, or turn off its kill switch or Connect On Demand, then try again.":
        "O SideInstaller não consegue acessar a Apple: uma VPN configurada para levar todo o tráfego está desconectada, então o iOS está retendo o tráfego. Reconecte-a ou desative o kill switch ou a conexão sob demanda dela e tente de novo.",
    "SideInstaller can't reach Apple: this iPhone has no internet connection. Connect to Wi-Fi or turn on cellular data, then try again.":
        "O SideInstaller não consegue acessar a Apple: este iPhone está sem conexão com a internet. Conecte-se a uma rede Wi-Fi ou ative os dados celulares e tente de novo.",
    "Apple is temporarily limiting sign-ins for this Apple ID or network (HTTP 429). Trying other servers won't help, and every attempt can extend the wait, so leave it a while before signing in again.":
        "A Apple está limitando temporariamente os logins deste Apple ID ou desta rede (HTTP 429). Tentar outros servidores não vai adiantar, e cada tentativa pode aumentar a espera, então aguarde um pouco antes de entrar de novo.",
    "Apple turned this sign-in down before checking the password (error -20970). Check that the Apple ID's email address has no typo. If it's right, the cause is most likely on Apple's side: a new password or more attempts won't help, and too many attempts can lock the account. Try again later.":
        "A Apple recusou este login antes de verificar a senha (erro -20970). Confira se o e-mail do Apple ID não tem erro de digitação. Se estiver certo, a causa provavelmente está do lado da Apple: trocar a senha ou insistir não vai ajudar, e tentativas demais podem bloquear a conta. Tente de novo mais tarde.",
    "If you're sure the password is right, Apple may be limiting sign-in attempts: wait a while before trying again.":
        "Se você tem certeza de que a senha está correta, a Apple pode estar limitando as tentativas de login: aguarde um pouco antes de tentar de novo.",
    "Apple has locked this Apple Account for security reasons (error -20209), so every sign-in fails until it's unlocked. Reset its password at iforgot.apple.com, then sign in again with the new password.":
        "A Apple bloqueou esta conta Apple por motivos de segurança (erro -20209), então todo login falha até ela ser desbloqueada. Redefina a senha em iforgot.apple.com e entre de novo com a nova senha.",
    "the anisette server": "o servidor anisette",
    "all %d anisette servers": "todos os %d servidores anisette",
    "%d anisette servers (%d skipped)": "%d servidores anisette (%d ignorados)",
    "Not signed in.": "Não conectado.",
    "No SideStore IPA downloaded.": "Nenhum IPA do SideStore foi baixado.",
    "Signing failed: %@": "Falha ao assinar: %@",
    "SideInstaller lost the connection to Apple while signing the app. Nothing is wrong with the app or your Apple ID: check the internet connection, then try again. On mobile data, Wi-Fi is more reliable.":
        "O SideInstaller perdeu a conexão com a Apple ao assinar o app. Não há nada errado com o app nem com seu Apple ID: verifique a conexão com a internet e tente de novo. Com dados móveis, o Wi-Fi é mais confiável.",
    "No signed bundle to install.": "Nenhum pacote assinado para instalar.",
    "Device link dropped — reconnect.": "A conexão com o dispositivo caiu — reconecte.",
    "Pairing didn't finish — no pairing file yet.":
        "O pareamento não foi concluído — ainda não há arquivo de pareamento.",
    "Pairing file missing — pairing must run first.":
        "Arquivo de pareamento ausente — o pareamento precisa ser feito antes.",
    "Pairing file missing — generate it first.": "Arquivo de pareamento ausente — gere-o primeiro.",
    "No pairing file yet — tap “Generate pairing file” first.":
        "Ainda não há arquivo de pareamento — toque em “Gerar arquivo de pareamento” primeiro.",
    "%@ isn't installed yet — install must run first.":
        "O %@ ainda não está instalado — a instalação precisa ser feita antes.",
    "%@ isn't a valid IPA — the download it came from probably returned an error page, or the copy stopped partway. Replace it and tap Install again.":
        "%@ não é um IPA válido — o download provavelmente devolveu uma página de erro, ou a cópia parou no meio. Substitua-o e toque em Instalar de novo.",
    "%@ isn't an IPA. Pick the .ipa file itself — if it looks right, the download may have saved an error page instead, or stopped partway.":
        "%@ não é um IPA. Escolha o próprio arquivo .ipa — se ele parece correto, o download pode ter salvado uma página de erro no lugar, ou parado no meio.",
    "No IPA imported yet. Tap “Import .ipa” and pick one.":
        "Nenhum IPA importado ainda. Toque em “Importar .ipa” e escolha um.",
    "Couldn't import %@: %@": "Não foi possível importar %@: %@",
    "That isn't a link SideInstaller can download. Paste the whole https:// address the .ipa downloads from.":
        "Esse não é um link que o SideInstaller consiga baixar. Cole o endereço https:// completo de onde o .ipa é baixado.",
    "That link didn't return an IPA. It has to download the file itself — a page that only links to the .ipa, or one that asks you to sign in first, arrives here as a web page.":
        "Esse link não devolveu um IPA. Ele precisa baixar o próprio arquivo — uma página que só aponta para o .ipa, ou que pede login antes, chega aqui como página da web.",
    "Couldn't download that link: %@": "Não foi possível baixar esse link: %@",
    "there's nothing to download for a custom IPA — import one first":
        "não há o que baixar para um IPA personalizado — importe um primeiro",
    "your app": "seu app",
    "Apple won't issue a signing certificate for this Apple ID: it reports that one already exists, or that a request for one is still pending (error 7460). SideInstaller couldn't reuse the certificate that's already there, so it stopped instead of replacing it. See the steps above.":
        "A Apple não emite um certificado de assinatura para este Apple ID: ela informa que já existe um, ou que um pedido continua pendente (erro 7460). O SideInstaller não conseguiu reaproveitar o certificado que já está lá, então parou em vez de substituí-lo. Veja as etapas acima.",
    " (UDID %@)": " (UDID %@)",
    "Couldn't register this iPhone%@ with your Apple ID's developer team, so Apple won't issue a provisioning profile. %@ — see the steps above.":
        "Não foi possível registrar este iPhone%@ na equipe de desenvolvimento do seu Apple ID, então a Apple não vai emitir um perfil de provisionamento. %@ — veja as etapas acima.",
    "Then come back here — this continues automatically.":
        "Depois volte para cá — isto continua automaticamente.",
    "Import an .ipa first": "Importe um .ipa primeiro",
    "Tap “Import .ipa” above and pick the file — it can live anywhere the Files app can reach, including iCloud Drive or a USB drive.":
        "Toque em “Importar .ipa” acima e escolha o arquivo — ele pode estar em qualquer lugar que o app Arquivos alcance, inclusive no iCloud Drive ou num pen drive.",
    "Or paste a direct download link under that button, and SideInstaller fetches the .ipa itself.":
        "Ou cole um link de download direto abaixo desse botão, e o SideInstaller busca o .ipa sozinho.",
    "Or open the Files app, press and hold the .ipa, tap Share, and pick SideInstaller — that hands the file over without the picker.":
        "Ou abra o app Arquivos, mantenha o .ipa pressionado, toque em Compartilhar e escolha o SideInstaller — assim o arquivo é entregue sem passar pelo seletor.",
    "Or copy it into Files › On My iPhone › SideInstaller, where SideInstaller also finds it.":
        "Ou copie-o para Arquivos › No meu iPhone › SideInstaller, onde o SideInstaller também o encontra.",
    "This is the way in where GitHub is blocked: fetch the IPA on any device, bring it over, and install it here.":
        "É por aqui que se resolve onde o GitHub está bloqueado: baixe o IPA em qualquer aparelho, traga-o para cá e instale-o aqui.",
    "Bring the .ipa yourself": "Traga você mesmo o .ipa",
    "%@ can't be downloaded while its GitHub repository is offline. The other apps still install as usual.":
        "Não dá para baixar o %@ enquanto o repositório dele no GitHub estiver fora do ar. Os outros apps continuam instalando normalmente.",
    "To install it anyway, get its .ipa from somewhere you trust, name it %@, and copy it into Files › On My iPhone › SideInstaller.":
        "Para instalá-lo mesmo assim, consiga o .ipa dele em uma fonte em que você confie, dê a ele o nome %@ e copie-o para Arquivos › No meu iPhone › SideInstaller.",
    "Then tap Install again — SideInstaller uses your file instead of downloading one.":
        "Depois, toque em Instalar de novo — o SideInstaller usa o seu arquivo em vez de baixar um.",
    "Tap “Get the .ipa” below and save the file, or download it on another device and bring it over.":
        "Toque em “Obter o .ipa” abaixo e salve o arquivo, ou baixe-o em outro aparelho e traga-o para cá.",
    "Back in SideInstaller, pick Custom .ipa under Install, tap “Import .ipa” and choose the file. SideInstaller recognizes %@ and sets it up just like its own download.":
        "De volta ao SideInstaller, escolha .ipa personalizado em Instalar, toque em “Importar .ipa” e escolha o arquivo. O SideInstaller reconhece %@ e o configura como se ele mesmo o tivesse baixado.",
    "Get the .ipa": "Obter o .ipa",
    "That code didn't match": "O código não corresponde",
    "Tap “Pair with SideInstaller” again for a new code.":
        "Toque de novo em “Parear com o SideInstaller” para receber um novo código.",
    "In Settings, tap “Pair with SideInstaller” again.":
        "Nos Ajustes, toque de novo em “Parear com o SideInstaller”.",
    "Type the new 6-digit code SideInstaller shows you. It isn’t your iPhone’s passcode, and the old code no longer works.":
        "Digite o novo código de 6 dígitos que o SideInstaller mostra. Não é o código de desbloqueio do seu iPhone, e o código anterior não vale mais.",
    "Pair this iPhone in Settings": "Pareie este iPhone nos Ajustes",
    "Open the Settings app, then go to Privacy & Security › Developer Mode.":
        "Abra o app Ajustes e vá em Privacidade e Segurança › Modo de Desenvolvedor.",
    "Tap “Pair with SideInstaller”.": "Toque em “Parear com o SideInstaller”.",
    "Enter your iPhone’s passcode if it asks for it.":
        "Digite o código do seu iPhone, se ele pedir.",
    "Come back to SideInstaller, read the code it shows you, then type that same code into the prompt in Settings.":
        "Volte ao SideInstaller, veja o código que ele mostra e digite esse mesmo código no aviso que aparece nos Ajustes.",
    "Type the code that appears at the top of the screen into the prompt in Settings. If none appears, come back to SideInstaller to read it.":
        "Digite o código que aparece no topo da tela no aviso que aparece nos Ajustes. Se não aparecer nenhum, volte ao SideInstaller para ver.",
    "Allow notifications when SideInstaller asks: that's how the pairing code reaches you in Settings.":
        "Permita as notificações quando o SideInstaller pedir: é assim que o código de pareamento chega até você nos Ajustes.",

    // The pairing Live Activity
    "Privacy & Security › Developer Mode › Pair with SideInstaller":
        "Privacidade e Segurança › Modo de Desenvolvedor › Parear com o SideInstaller",
    "Paired": "Pareado",
    "Tap to return to SideInstaller.": "Toque para voltar ao SideInstaller.",

    // The install's progress outside the app
    "Installing %@": "Instalando %@",
    "Paused": "Pausado",
    "Open SideInstaller to finish the install.":
        "Abra o SideInstaller para concluir a instalação.",
    "Check the App IDs it needs, then tap Install.":
        "Confira os App IDs necessários e depois toque em Instalar.",
    "Tap Trust": "Toque em Confiar",
    "Unlock this iPhone and tap Trust when it asks.":
        "Desbloqueie este iPhone e toque em Confiar quando ele pedir.",

    "A signing certificate already exists": "Já existe um certificado de assinatura",
    "Apple returned error 7460: this Apple ID already has an iOS development certificate, or a request for one is still pending.":
        "A Apple devolveu o erro 7460: este Apple ID já tem um certificado de desenvolvimento iOS, ou um pedido continua pendente.",
    "SideInstaller couldn't reuse it. That happens when the certificate was issued somewhere else — AltStore, SideStore, Sideloadly or Xcode on another device — so the private key it needs isn't on this iPhone.":
        "O SideInstaller não conseguiu reaproveitá-lo. Isso acontece quando o certificado foi emitido em outro lugar — AltStore, SideStore, Sideloadly ou Xcode em outro aparelho — e a chave privada de que ele precisa não está neste iPhone.",
    "Use “Revoke and retry” above, or open Certificates in the Tools tab, tap “Load certificates”, and revoke it there.":
        "Use “Revogar e tentar de novo” acima, ou abra Certificados na aba Ferramentas, toque em “Carregar certificados” e revogue por lá.",
    "Revoking is permanent: every app already signed with that certificate stops launching, on every device.":
        "Revogar é definitivo: todo app já assinado com esse certificado para de abrir, em todos os aparelhos.",
    "Alternatively, sign in with a different (or spare) Apple ID above, then tap Install again.":
        "Como alternativa, entre com outro Apple ID (ou um reserva) acima e toque em Instalar de novo.",

    // MARK: - Guide cards

    // Guide: reset a locked Apple Account

    "Reset your Apple Account password": "Redefina a senha da sua conta Apple",
    "Apple has locked this Apple Account for security reasons, often after too many sign-in attempts. Every sign-in fails until it's unlocked, so tapping Install again won't help yet.":
        "A Apple bloqueou esta conta Apple por motivos de segurança, geralmente depois de tentativas de login demais. Todo login falha até ela ser desbloqueada, então tocar em Instalar de novo ainda não adianta.",
    "Open iForgot, enter this Apple Account's email, and follow Apple's steps to unlock it and reset its password.":
        "Abra o iForgot, digite o e-mail desta conta Apple e siga os passos da Apple para desbloqueá-la e redefinir a senha.",
    "Back in SideInstaller, open Settings › Account, swipe left on this Apple ID, tap Edit, and enter the new password.":
        "De volta ao SideInstaller, abra Ajustes › Conta, deslize este Apple ID para a esquerda, toque em Editar e digite a nova senha.",
    "Then tap Install again.": "Depois, toque em Instalar de novo.",
    "Open iForgot": "Abrir o iForgot",
    "Apple won't let this Apple Account use developer services because of its owner's age (error 1102). Sign in with an adult's Apple Account instead.":
        "A Apple não deixa esta conta Apple usar os serviços para desenvolvedores por causa da idade do titular (erro 1102). Entre com a conta Apple de um adulto.",
    "This Apple ID has no App IDs left (error 9120). A free Apple ID can register 10 a week, and each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "Este Apple ID não tem mais App IDs disponíveis (erro 9120). Um Apple ID gratuito pode registrar 10 por semana, e cada um conta por 7 dias, então espere alguns expirarem ou entre com outro Apple ID.",
    "This iPhone already has three apps signed with a free Apple ID, the most iOS allows, counting expired ones. Delete one of them, then try again.":
        "Este iPhone já tem três apps assinados com um Apple ID gratuito, o máximo que o iOS permite, contando os expirados. Apague um deles e tente de novo.",
    "This Apple Account can't sign apps":
        "Esta conta Apple não pode assinar apps",
    "Apple only lets adults use the developer services SideInstaller signs apps with, and it reports that this Apple Account belongs to someone younger (error 1102).":
        "A Apple só deixa adultos usarem os serviços para desenvolvedores com que o SideInstaller assina apps, e informa que esta conta Apple pertence a alguém mais novo (erro 1102).",
    "Sign in with an adult's Apple Account instead: open Settings › Account and add it there.":
        "Entre com a conta Apple de um adulto: abra Ajustes › Conta e adicione-a lá.",
    "Apple won't let this Apple Account use developer services until its email address is verified (error 2160). Verify it at account.apple.com, then try again.":
        "A Apple não deixa esta conta Apple usar os serviços para desenvolvedores até o endereço de e-mail dela ser verificado (erro 2160). Verifique-o em account.apple.com e tente de novo.",
    "Verify your Apple Account's email":
        "Verifique o e-mail da sua conta Apple",
    "Apple won't let this Apple Account sign apps until its email address is verified (error 2160). Signing in again or through another anisette server won't change that.":
        "A Apple não deixa esta conta Apple assinar apps até o endereço de e-mail dela ser verificado (erro 2160). Entrar de novo ou usar outro servidor anisette não muda isso.",
    "Sign in at account.apple.com with this Apple Account and verify its email address when Apple asks. Apple sends the code or link to that address, so check its spam folder too.":
        "Entre em account.apple.com com esta conta Apple e verifique o endereço de e-mail quando a Apple pedir. A Apple envia o código ou o link para esse endereço, então confira também a pasta de spam.",
    "Open Apple Account":
        "Abrir a conta Apple",
    "No App IDs left this week": "Sem App IDs nesta semana",
    "Every app SideInstaller signs needs an App ID, which its extensions share. A free Apple ID can register 10 a week, and each one counts for 7 days.":
        "Todo app que o SideInstaller assina precisa de um App ID, compartilhado por suas extensões. Um Apple ID gratuito pode registrar 10 por semana, e cada um conta por 7 dias.",
    "They can't be deleted sooner. Wait until some expire, then tap Install again.":
        "Não dá para apagá-los antes. Espere alguns expirarem e toque em Instalar de novo.",
    "Or sign in with a different (or spare) Apple ID in Settings › Account, then tap Install again.":
        "Ou entre com outro Apple ID (ou um reserva) em Ajustes › Conta e toque em Instalar de novo.",
    "Three sideloaded apps already": "Já há três apps por sideload",
    "iOS allows three apps signed with a free Apple ID on an iPhone at a time, and it refused a fourth.":
        "O iOS permite três apps assinados com um Apple ID gratuito em um iPhone ao mesmo tempo, e recusou um quarto.",
    "Expired apps count too. Delete one you no longer need from the Home Screen.":
        "Apps expirados também contam. Apague da Tela de Início um que você não usa mais.",
    "Not on the Home Screen? Tools › Sideloaded apps lists them all. Delete it from the App Library, or in Settings › General › iPhone Storage.":
        "Não está na Tela de Início? Ferramentas › Apps instalados por sideload lista todos. Apague pela Biblioteca de Apps, ou em Ajustes › Geral › Armazenamento do iPhone.",

    "Import a pairing file": "Importe um arquivo de pareamento",
    "iOS %@ is the first version an iPhone can pair with itself on. On this one the pairing file has to be made on a computer.":
        "O iOS %@ é a primeira versão em que um iPhone consegue parear consigo mesmo. Neste aqui, o arquivo de pareamento precisa ser feito num computador.",
    "On a Mac, Windows PC or Linux box, plug this iPhone in, trust the computer, and run jitterbugpair (or “pymobiledevice3 lockdown pair”).":
        "Num Mac, PC com Windows ou máquina Linux, conecte este iPhone, confie no computador e rode o jitterbugpair (ou “pymobiledevice3 lockdown pair”).",
    "Send the file it writes — a .mobiledevicepairing or .plist — to this iPhone, by AirDrop, iCloud Drive or a cable.":
        "Envie o arquivo que ele gerar — um .mobiledevicepairing ou .plist — para este iPhone, por AirDrop, iCloud Drive ou cabo.",
    "Come back here, tap “Import pairing file”, and pick it. Everything after that works as it does on iOS %@.":
        "Volte para cá, toque em “Importar arquivo de pareamento” e escolha-o. Daí em diante tudo funciona como no iOS %@.",
    "Get jitterbugpair": "Baixar o jitterbugpair",
    "Get idevice_pair": "Baixar o idevice_pair",
    "Make a remote pairing file": "Faça um arquivo “Remote pairing”",
    "Come back here, tap “Replace” on the Pairing file card, and pick it.":
        "Volte para cá, toque em “Substituir” no cartão “Arquivo de pareamento” e escolha-o.",
    "On a Mac, Windows PC or Linux box, open idevice_pair, plug this iPhone in, and tap Trust if it asks. Pick it, choose “Remote pairing”, click “Create”, and keep this iPhone unlocked until it's done.":
        "Num Mac, PC com Windows ou máquina Linux, abra o idevice_pair, conecte este iPhone e toque em Confiar se ele pedir. Selecione-o, escolha “Remote pairing”, clique em “Create” e mantenha este iPhone desbloqueado até terminar.",
    "Click “Save to file…” and send the file to this iPhone, by AirDrop, iCloud Drive or a cable. A pairing file exported from iLoader works too.":
        "Clique em “Save to file…” e envie o arquivo para este iPhone, por AirDrop, iCloud Drive ou cabo. Um arquivo de pareamento exportado do iLoader também funciona.",

    // MARK: - Revoke-and-retry (Apple error 7460)

    "A certificate already exists": "Já existe um certificado",
    "Apple won't issue a second signing certificate for this Apple ID. Revoking the one it already has lets the install continue — but it can't be undone.":
        "A Apple não emite um segundo certificado de assinatura para este Apple ID. Revogar o que já existe deixa a instalação seguir — mas isso não pode ser desfeito.",
    "Loading certificates": "Carregando certificados",
    "Revoke and retry": "Revogar e tentar de novo",
    "Which certificate should be revoked?": "Qual certificado deve ser revogado?",
    "Apple reports a certificate on this Apple ID, but none came back in the list. It may be a request that's still pending — wait a few minutes and tap Install again.":
        "A Apple informa que há um certificado neste Apple ID, mas nenhum veio na lista. Pode ser um pedido ainda pendente — espere alguns minutos e toque em Instalar de novo.",
    "Every app already signed with the certificate you pick will stop launching, on every device — including apps installed by AltStore, SideStore, or a computer. This can't be undone. The install retries straight afterwards.":
        "Todo app já assinado com o certificado que você escolher vai parar de abrir, em todos os aparelhos — inclusive apps instalados pelo AltStore, pelo SideStore ou por um computador. Isso não pode ser desfeito. A instalação é repetida logo em seguida.",
    " (expired)": " (expirado)",
    " (signed SideInstaller)": " (assinou o SideInstaller)",
    "Revoking the certificate SideInstaller itself is signed with stops it from opening too, until it's installed again.":
        "Revogar o certificado com que o próprio SideInstaller foi assinado também faz ele parar de abrir, até ser instalado de novo.",

    "Couldn't register this device": "Não foi possível registrar este dispositivo",
    "Your Apple ID has hit its limit of registered devices. Free accounts can only register a handful of devices per year and can't remove old ones until the year resets.":
        "Seu Apple ID atingiu o limite de dispositivos registrados. Contas gratuitas só podem registrar alguns aparelhos por ano e não conseguem remover os antigos até o ano virar.",
    "Easiest fix: put a different (or spare) Apple ID in the fields above, then tap Install again.":
        "Solução mais simples: coloque outro Apple ID (ou um reserva) nos campos acima e toque em Instalar de novo.",
    "SideInstaller couldn't add this iPhone to your Apple ID's developer team automatically. Tapping Install again often works — Apple's developer service is sometimes briefly unavailable.":
        "O SideInstaller não conseguiu adicionar este iPhone à equipe de desenvolvimento do seu Apple ID automaticamente. Tocar em Instalar de novo costuma funcionar — o serviço de desenvolvedor da Apple fica indisponível de vez em quando.",
    "If it keeps failing, add the device by hand. Its UDID is:":
        "Se continuar falhando, adicione o dispositivo manualmente. O UDID dele é:",
    "Paste that into the “Register a Device” form in the Apple Developer portal (this requires a paid Apple Developer account), then tap Install again.":
        "Cole isso no formulário “Register a Device” do portal Apple Developer (isso exige uma conta paga do Apple Developer) e toque em Instalar de novo.",
    "Open device list": "Abrir a lista de dispositivos",

    "Last step: trust %@": "Última etapa: confie no %@",
    "Open Settings › General › VPN & Device Management.":
        "Abra Ajustes › Geral › VPN e Gerenciamento de Dispositivo.",
    "Tap your Apple ID under “Developer App”, then tap Trust.":
        "Toque no seu Apple ID em “App do Desenvolvedor” e depois em Confiar.",
    "Open %@ from your Home Screen — you're done.":
        "Abra o %@ pela Tela de Início — está tudo pronto.",

    "Import the certificate into LiveContainer": "Importe o certificado no LiveContainer",
    "Open LiveContainer from your Home Screen.": "Abra o LiveContainer pela Tela de Início.",
    "Tap the Settings tab.": "Toque na aba Settings.",
    "Tap “Import Certificate From SideStore”.": "Toque em “Import Certificate From SideStore”.",
    "Wrong device IP": "IP do dispositivo incorreto",
    "If you changed LocalDevVPN's addresses, copy its Device IP here — including the /32, if it shows one.":
        "Se você mudou os endereços do LocalDevVPN, copie o Device IP dele para cá — inclusive o /32, se aparecer um.",

    // MARK: - About

    "About": "Sobre",
    "Version %@ (%@)": "Versão %@ (%@)",
    "SideInstaller installs SideStore and LiveContainer straight onto your iPhone, with no PC involved.":
        "O SideInstaller instala o SideStore e o LiveContainer direto no seu iPhone, sem precisar de computador.",

    "Links": "Links",
    "Source code": "Código-fonte",
    "Support the project": "Apoie o projeto",
    "Crypto": "Cripto",
    "Donation wallets for Bitcoin, Ethereum and Solana.":
        "Carteiras para doações em Bitcoin, Ethereum e Solana.",
    "Crypto donations": "Doações em cripto",
    "Donations are entirely optional. They don't buy anything, unlock any feature or get you anything in return; they're just a way to say thanks if SideInstaller has helped you.":
        "As doações são totalmente opcionais. Elas não compram nada, não desbloqueiam nenhum recurso nem dão nada em troca; são só uma forma de agradecer se o SideInstaller te ajudou.",
    "Coin": "Moeda",
    "Network: %@": "Rede: %@",
    "QR code for the %@ address": "Código QR do endereço %@",
    "Copied": "Copiado",
    "Send each coin only on the network shown. Crypto sent on another network can't be recovered.":
        "Envie cada moeda apenas pela rede indicada. Criptomoedas enviadas por outra rede não podem ser recuperadas.",

    "Developers": "Desenvolvedores",
    "Special thanks": "Agradecimentos especiais",
    "For idevice, the library SideInstaller talks to your iPhone through. None of this exists without it.":
        "Pelo idevice, a biblioteca com que o SideInstaller conversa com o seu iPhone. Nada disso existe sem ela.",
    "For the support, and for spotting the bugs that got fixed because of it.":
        "Pelo apoio e por apontar os erros que foram corrigidos por causa dele.",
    "For the Japanese translation.": "Pela tradução para o japonês.",
    "For the Korean translation.": "Pela tradução para o coreano.",
    "For the Turkish translation.": "Pela tradução para o turco.",

    "Built with": "Feito com",
    "The open source work this app is built on:":
        "O trabalho de código aberto em que este app se apoia:",
    "Pairing, the tunnel and the install itself. By jkcoxson, MIT.":
        "O pareamento, o túnel e a própria instalação. De jkcoxson, MIT.",
    "Apple ID sign in, certificates and signing on the device. By nab138, MIT.":
        "Login no Apple ID, certificados e assinatura no próprio aparelho. De nab138, MIT.",
    "The code signer isideload uses for each app. By Dadoum, LGPL-2.1.":
        "O assinador de código que o isideload usa em cada app. De Dadoum, LGPL-2.1.",
    "The sideloading app this installs for you.": "O app de sideload que isto instala para você.",
    "Runs sideloaded apps without spending an app slot on each one.":
        "Roda apps de sideload sem gastar um espaço de app com cada um.",
    "The developer disk image location spoofing mounts. Mirrored by doronz88.":
        "A imagem de disco de desenvolvedor que a simulação de localização monta. Espelhada por doronz88.",

    "Where to get it": "Onde baixar",
    "Only the builds on the official install page and repository are mine. Anyone can fork the source, add a credential stealer and ship it under the same name and icon — so don't trust your Apple ID to a copy from anywhere else.":
        "Só as versões da página de instalação e do repositório oficiais são minhas. Qualquer um pode bifurcar o código, acrescentar um ladrão de credenciais e publicá-lo com o mesmo nome e ícone — então não confie seu Apple ID a uma cópia de outro lugar.",
    "Install page": "Página de instalação",
    "Terms": "Termos",

    // MARK: - Madeira

    "%@ needs iOS %@ or later. This iPhone runs iOS %@.":
        "O %@ precisa do iOS %@ ou posterior. Este iPhone usa o iOS %@.",
    "%@ needs iOS %@ or later. Their iPhone runs iOS %@.":
        "O %@ precisa do iOS %@ ou posterior. O iPhone dele usa o iOS %@.",
    "Open Madeira from your Home Screen.": "Abra o Madeira pela Tela de Início.",
    "In its setup, under “Set up JIT”, pick “In-app with pairing file”: SideInstaller already put the file there, so tap “Continue”.":
        "Na configuração dele, em “Set up JIT”, escolha “In-app with pairing file”: o SideInstaller já colocou o arquivo lá, então toque em “Continue”.",
    "In its setup, under “Set up JIT”, pick how this iPhone gets JIT.":
        "Na configuração dele, em “Set up JIT”, escolha como este iPhone vai ter JIT.",
    "Its signing lasts 7 days. Before they run out, refresh it here under Tools › Sideloaded apps.":
        "A assinatura dele dura 7 dias. Antes de acabarem, renove aqui em Ferramentas › Apps instalados por sideload.",
    "This pairing file has no RPPairing record, the only kind %@ reads.":
        "Este arquivo de pareamento não tem um registro RPPairing, o único tipo que o %@ lê.",
    "Runs Windows PC games on your iPhone. By Will Faust, GPL-3.0.":
        "Roda jogos de PC para Windows no seu iPhone. De Will Faust, GPL-3.0.",

    // MARK: - App ID cost

    "App IDs for this app": "App IDs deste app",
    "Cost": "Custo",
    "Left now": "Restam agora",
    "Left after": "Restarão",
    "New App IDs": "Novos App IDs",
    "This Apple ID doesn't have enough App IDs left: this app needs %d, and %d are left. Each one counts for 7 days, so wait for some to expire or sign in with another Apple ID.":
        "Este Apple ID não tem App IDs suficientes: este app precisa de %d e restam %d. Cada um conta por 7 dias, então espere alguns expirarem ou entre com outro Apple ID.",
    "The next one frees up on %@.": "O próximo é liberado em %@.",
    "Your Apple ID already has every App ID this app needs, so installing it uses none.":
        "Seu Apple ID já tem todos os App IDs de que este app precisa, então instalá-lo não usa nenhum.",
    "Signing registers one App ID for the app, and its extensions share it. It counts for 7 days.":
        "A assinatura registra um único App ID para o app, compartilhado por suas extensões. Ele conta por 7 dias.",
    "This Apple ID can register %d a week.":
        "Este Apple ID pode registrar %d por semana.",

    // MARK: - Links (sideinstaller://install, sideinstaller://pairingFile)

    "Install from a link?": "Instalar a partir de um link?",
    "Download and install": "Baixar e instalar",
    "SideInstaller will download this .ipa, then sign it with your Apple ID and install it. Only go ahead if you trust where the link came from.":
        "O SideInstaller vai baixar este .ipa, assiná-lo com seu Apple ID e instalá-lo. Só continue se você confia na origem do link.",
    "It replaces %@, the custom .ipa you have now.": "Ele substitui %@, o .ipa personalizado que você tem agora.",
    "Use SideStore's pairing file?": "Usar o arquivo de pareamento do SideStore?",
    "Import this pairing file?": "Importar este arquivo de pareamento?",
    "Import": "Importar",
    "SideStore sent back the pairing file it has. SideInstaller will connect to this iPhone with it.":
        "O SideStore devolveu o arquivo de pareamento que tem. O SideInstaller vai usá-lo para se conectar a este iPhone.",
    "A link sent SideInstaller a pairing file. Only import it if you asked for one: SideInstaller will connect to this iPhone with it.":
        "Um link enviou ao SideInstaller um arquivo de pareamento. Só importe se você pediu um: o SideInstaller vai usá-lo para se conectar a este iPhone.",
    "It replaces %@.": "Ele substitui %@.",
    "It replaces the pairing file in use now.": "Ele substitui o arquivo de pareamento em uso agora.",
    "Get it from SideStore": "Pegar do SideStore",
    "SideStore opens and sends back the pairing file it has.":
        "O SideStore abre e devolve o arquivo de pareamento que tem.",
    "SideStore isn't installed on this iPhone, so there's no pairing file to get from it.":
        "O SideStore não está instalado neste iPhone, então não há arquivo de pareamento para pegar dele.",
    "SideInstaller takes the pairing file LiveContainer's built-in SideStore has.":
        "O SideInstaller pega o arquivo de pareamento do SideStore integrado ao LiveContainer.",
    "This is the pairing file LiveContainer's built-in SideStore has. SideInstaller will connect to this iPhone with it.":
        "Este é o arquivo de pareamento do SideStore integrado ao LiveContainer. O SideInstaller vai usá-lo para se conectar a este iPhone.",
    "In LiveContainer's Multitask Mode, SideInstaller can't open the built-in SideStore's files. Open SideInstaller in LiveContainer without Multitask Mode, then try again, or tap “Import pairing file” and pick the file your computer made.":
        "No Modo Multitarefa do LiveContainer, o SideInstaller não consegue abrir os arquivos do SideStore integrado. Abra o SideInstaller no LiveContainer fora do Modo Multitarefa e tente de novo, ou toque em “Importar arquivo de pareamento” e escolha o arquivo que seu computador criou.",
    "Inside LiveContainer, SideStore can't send its pairing file back to SideInstaller, and LiveContainer's built-in SideStore has none that SideInstaller can use. Tap “Import pairing file” and pick the file your computer made, or import one into SideStore first, then try again here.":
        "Dentro do LiveContainer, o SideStore não consegue devolver o arquivo de pareamento ao SideInstaller, e o SideStore integrado ao LiveContainer não tem nenhum que o SideInstaller possa usar. Toque em “Importar arquivo de pareamento” e escolha o arquivo que seu computador criou, ou importe um no SideStore primeiro e tente de novo aqui.",
    "That install link has no .ipa in it. It needs ?url= followed by the https:// address the .ipa downloads from.":
        "Esse link de instalação não tem nenhum .ipa. Ele precisa de ?url= seguido do endereço https:// de onde o .ipa é baixado.",
    "That link was meant to carry a pairing file, but what it holds can't be read.":
        "Esse link deveria trazer um arquivo de pareamento, mas o conteúdo não pode ser lido.",
    "That link carries a file, but it isn't a pairing file.":
        "Esse link traz um arquivo, mas não é um arquivo de pareamento.",

    // MARK: - Report a problem

    "Report a problem": "Relatar um problema",
    "Report this problem": "Relatar este problema",
    "Opens a GitHub issue with this app's details, its log and crash logs.":
        "Abre uma issue no GitHub com os detalhes do app, o registro e os relatórios de falhas.",
    "What happened?": "O que aconteceu?",
    "What were you doing, and what went wrong?": "O que você estava fazendo e o que deu errado?",
    "Say what you tapped, what you expected and what happened instead. English is best, but any language is fine.":
        "Diga o que você tocou, o que esperava e o que aconteceu no lugar. Inglês é melhor, mas qualquer idioma serve.",
    "Included": "Incluído",
    "Device": "Dispositivo",
    "App": "App",
    "Stopped at": "Parou em",
    "not connected": "não conectado",
    "none": "nenhum",
    "made on this iPhone": "criado neste iPhone",
    "Runs inside LiveContainer": "Rodando dentro do LiveContainer",
    "on": "ligado",
    "off": "desligado",
    "unknown": "desconhecido",
    "yes": "sim",
    "no": "não",
    "latest": "mais recente",
    "custom server": "servidor personalizado",
    "Auto, starts with %@": "Auto, começa por %@",
    "Error": "Erro",
    "Activity log": "Registro de atividade",
    "%d lines": "%d linhas",
    "Your Apple ID, device name, serial numbers and keys are taken out of the log first.":
        "O Apple ID, o nome do dispositivo, os números de série e as chaves são removidos do registro antes.",
    "Crash logs": "Relatórios de falhas",
    "Looking for crash logs …": "Procurando relatórios de falhas …",
    "Look for crash logs on this iPhone": "Procurar relatórios de falhas neste iPhone",
    "Look again": "Procurar de novo",
    "No crash logs from SideStore, LiveContainer or Madeira in the last %d days.":
        "Nenhum relatório de falhas do SideStore, LiveContainer ou Madeira nos últimos %d dias.",
    "Open a GitHub issue": "Abrir uma issue no GitHub",
    "Share the report": "Compartilhar o relatório",
    "Preview the report": "Ver o relatório",
    "Report": "Relatório",
    "The issue opens filled in. When the log is too long for that, SideInstaller copies it for you to paste at the end of the issue. The whole report is also saved in %@.":
        "A issue abre já preenchida. Quando o registro é longo demais para isso, o SideInstaller o copia para você colar no fim da issue. O relatório completo também fica salvo em %@.",
    "Files › On My iPhone": "Arquivos › No Meu iPhone",
    "Copy the full log": "Copiar o registro completo",
    "Paste the log into the issue": "Cole o registro na issue",
    "Open GitHub": "Abrir o GitHub",
    "The full log is too long to fill in, so SideInstaller copied it. On GitHub, tap the end of the text, choose Paste, then submit the issue.":
        "O registro completo é longo demais para ser preenchido, então o SideInstaller o copiou. No GitHub, toque no fim do texto, escolha Colar e envie a issue.",
    "Describe the problem above first.": "Descreva o problema acima primeiro.",
    "Couldn't save the report: %@": "Não foi possível salvar o relatório: %@",

    // MARK: - Official download check

    "Did you download SideInstaller from sideinstaller.net?":
        "Você baixou o SideInstaller de sideinstaller.net?",
    "SideInstaller is open source, so anyone can publish a modified copy that steals the Apple ID typed into it. Only sideinstaller.net is official.":
        "O SideInstaller é de código aberto, então qualquer pessoa pode publicar uma cópia modificada que rouba o Apple ID digitado nela. Somente sideinstaller.net é oficial.",
    "Yes, from sideinstaller.net":
        "Sim, de sideinstaller.net",
    "No, or I'm not sure":
        "Não, ou não tenho certeza",
    "Don't sign in with this copy":
        "Não entre com esta cópia",
    "Copies from anywhere other than sideinstaller.net are unofficial and may have been changed to steal your Apple ID. Delete this one and install SideInstaller from sideinstaller.net, then sign in there.":
        "Cópias de qualquer lugar que não seja sideinstaller.net não são oficiais e podem ter sido alteradas para roubar seu Apple ID. Apague esta, instale o SideInstaller de sideinstaller.net e entre por lá.",
    "Open sideinstaller.net":
        "Abrir sideinstaller.net",
    "Back":
        "Voltar",
    "I understand the risks":
        "Eu entendo os riscos",
    "Use an unofficial copy?":
        "Usar uma cópia não oficial?",
    "If this copy was changed, it can send your Apple ID and password to someone else. Continue only if you trust where it came from.":
        "Se esta cópia foi alterada, ela pode enviar seu Apple ID e sua senha para outra pessoa. Continue apenas se você confia na origem dela.",

    // MARK: - Side by Side: their address, and the pairing file SideInstaller gets

    "Couldn't reach their iPhone at %@. Check the address (Settings › Wi-Fi › ⓘ on their iPhone), that both iPhones are on the same Wi-Fi network, and that Local Network is on for SideInstaller in this iPhone's Settings. Guest and public networks often keep devices from reaching each other.":
        "Não foi possível alcançar o iPhone dele em %@. Confira o endereço (Ajustes › Wi-Fi › ⓘ no iPhone dele), se os dois iPhones estão na mesma rede Wi-Fi e se a Rede Local está ativada para o SideInstaller nos Ajustes deste iPhone. Redes de convidados e redes públicas muitas vezes impedem que os aparelhos se comuniquem.",
    "Their iPhone": "O iPhone dele",
    "They tapped “Don't Trust” on their iPhone. Start again, and have them tap Trust.":
        "Ele tocou em “Não Confiar” no iPhone dele. Comece de novo e peça para ele tocar em Confiar.",
    "Pairs from its Settings": "Pareia pelos Ajustes",
    "Waiting for them to tap Trust…": "Aguardando ele tocar em Confiar…",
    "Tap Trust on their iPhone": "Toque em Confiar no iPhone dele",
    "On their iPhone: Settings › Wi-Fi › ⓘ next to the network, then “IP Address”.":
        "No iPhone dele: Ajustes › Wi-Fi › ⓘ ao lado da rede e depois “Endereço IP”.",
    "Unlock their iPhone, then tap Trust in the prompt that comes up.":
        "Desbloqueie o iPhone dele e toque em Confiar no aviso que aparecer.",
    "This iPhone is %@, so theirs will look similar.": "Este iPhone é %@, então o dele será parecido.",
    "“%@” isn't an IPv4 address. It should look like 192.168.1.42.":
        "“%@” não é um endereço IPv4. Ele deve ser parecido com 192.168.1.42.",
    "Do you have the device's IP?": "Você tem o IP do aparelho?",
    "Optional": "Opcional",
    "SideInstaller asks their iPhone to pair directly. Needed below iOS 27.":
        "O SideInstaller pede ao iPhone dele que se pareie diretamente. Necessário abaixo do iOS 27.",
    "Their iPhone pairs from its own Settings, which needs iOS 27.":
        "O iPhone dele se pareia pelos próprios Ajustes, o que exige o iOS 27.",
    "IP address": "Endereço IP",
    "Their iPhone runs iOS %@. From iOS 26.4 on, SideInstaller can't use the pairing their iPhone gives over Wi-Fi, so it needs a pairing file made on a computer.":
        "O iPhone dele está no iOS %@. A partir do iOS 26.4, o SideInstaller não consegue usar o pareamento que o iPhone dele dá pelo Wi-Fi, então precisa de um arquivo de pareamento feito num computador.",
    "Open SideInstaller. Its pairing file is already in place.":
        "Abra o SideInstaller. O arquivo de pareamento já está no lugar.",
    "Open SideInstaller and import a pairing file made on a computer.":
        "Abra o SideInstaller e importe um arquivo de pareamento feito num computador.",
    "%@ is an address this iPhone already holds. Side by Side installs onto someone else's iPhone, so use theirs. To install on this one, use the Install tab.":
        "%@ é um endereço que este iPhone já tem. O Side by Side instala no iPhone de outra pessoa, então use o dela. Para instalar neste aqui, use a aba Instalar.",
    "Their iPhone runs iOS %@. From iOS 26.4 on, %@ can't use the pairing their iPhone gives over Wi-Fi. iOS 27 pairs from its own Settings instead, which works: update their iPhone, then try again and answer No when asked for its IP.":
        "O iPhone dele está no iOS %@. A partir do iOS 26.4, o %@ não consegue usar o pareamento que o iPhone dele dá pelo Wi-Fi. O iOS 27 se pareia pelos próprios Ajustes, o que funciona: atualize o iPhone dele e tente de novo, respondendo Não quando o IP for pedido.",

    // MARK: - AltStore

    "couldn't reach %@: %@":
        "não foi possível acessar %@: %@",
    "%@ answered HTTP %d":
        "%@ respondeu HTTP %d",
    "%@'s list of apps couldn't be read (%@). Something on this network may have replaced it.":
        "não foi possível ler a lista de apps de %@ (%@). Algo nesta rede pode tê-la substituído.",
    "the %@ that arrived isn't the file %@ lists, so it isn't installed. Try again later.":
        "o %@ que chegou não é o arquivo listado em %@, então ele não será instalado. Tente de novo mais tarde.",
    "%@ lists no version of %@ that runs on iOS %@.":
        "%@ não lista nenhuma versão do %@ que rode no iOS %@.",
    "Open AltStore from your Home Screen and sign in with your Apple ID.":
        "Abra o AltStore pela Tela de Início e entre com seu Apple ID.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings. Its pairing file is already in place, so the setup skips pairing.":
        "Para instalar e renovar apps sem computador, toque em “Set up Remote AltServer” nos ajustes do AltStore. O arquivo de pareamento já está no lugar, então a configuração pula o pareamento.",
    "To install and refresh apps without a computer, tap “Set up Remote AltServer” in AltStore's Settings and follow its steps.":
        "Para instalar e renovar apps sem computador, toque em “Set up Remote AltServer” nos ajustes do AltStore e siga os passos.",
    "Open AltStore and sign in with the same Apple ID.":
        "Abra o AltStore e entre com o mesmo Apple ID.",

    // MARK: - Developer team

    "Free · %@": "Gratuita · %@",
    "Paid · %@": "Paga · %@",
    "This Apple Account is on %d developer teams. Pick the one that signs.":
        "Esta conta Apple está em %d equipes de desenvolvimento. Escolha a que assina.",
    "Which Team?": "Qual equipe?",
    "Signed this copy of SideInstaller": "Assinou esta cópia do SideInstaller",
    "A free team's apps last 7 days; a paid team's last a year.":
        "Os apps de uma equipe gratuita duram 7 dias; os de uma equipe paga, um ano.",
    "An app installed with another team isn't replaced: signing it with this one installs a second copy.":
        "Um app instalado com outra equipe não é substituído: assiná-lo com esta instala uma segunda cópia.",
    "SideInstaller remembers the pick for this Apple ID. To pick again, open Settings › Account, swipe the Apple ID left and tap Team.":
        "O SideInstaller lembra a escolha para este Apple ID. Para escolher de novo, abra Ajustes › Conta, deslize o Apple ID para a esquerda e toque em Equipe.",
    "No developer team was picked, so the sign-in stopped.":
        "Nenhuma equipe de desenvolvimento foi escolhida, então o login parou.",
    "Your Apple Account is on more than one developer team. Open SideInstaller and pick the one that signs.":
        "Sua conta Apple está em mais de uma equipe de desenvolvimento. Abra o SideInstaller e escolha a que assina.",
    "Pick the team again?": "Escolher a equipe de novo?",
    "Pick Again": "Escolher de novo",
    "The next sign-in with “%@” asks which developer team signs.":
        "O próximo login com “%@” vai perguntar qual equipe de desenvolvimento assina.",
    // Shortcuts actions (ShortcutsSupport.swift and the *Shortcuts.swift files).
    "%@ can't be refreshed: SideInstaller has no IPA to sign it again from. Refresh it in whatever installed it, or import its .ipa into SideInstaller first.":
        "Não dá para renovar o %@: o SideInstaller não tem o IPA para assiná-lo de novo. Renove-o no app que o instalou, ou importe antes o .ipa dele no SideInstaller.",
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Install it again from the Install tab, with that IPA or a newer one. It keeps its data.":
        "Desta vez, %@ precisa ser assinado de novo, e o SideInstaller não tem o IPA com que ele foi instalado. Instale-o de novo pela aba Instalar, com esse IPA ou um mais recente. Ele mantém os dados.",
    "%@ is installed.":
        "O %@ está instalado.",
    "Apple is asking you to finish signing in. Continue in SideInstaller to answer it.":
        "A Apple está pedindo para você terminar o login. Continue no SideInstaller para responder.",
    "LocalDevVPN is connected.":
        "O LocalDevVPN está conectado.",
    "LocalDevVPN isn't connected. Continue in SideInstaller to connect it.":
        "O LocalDevVPN não está conectado. Continue no SideInstaller para conectá-lo.",
    "No route is playing.":
        "Nenhuma rota está sendo reproduzida.",
    "Open SideInstaller and accept its terms first.":
        "Abra o SideInstaller e aceite os termos dele primeiro.",
    "Hand over SideInstaller's pairing file? Whoever holds it can install apps on this iPhone, read their data and debug them. Only continue if you trust where it's going.":
        "Entregar o arquivo de pareamento do SideInstaller? Quem o tiver pode instalar apps neste iPhone, ler os dados deles e depurá-los. Continue apenas se você confia no destino dele.",
    "Pick where the route starts, or set a location first.":
        "Escolha onde a rota começa, ou defina uma localização primeiro.",
    "Route started: %@, about %@.":
        "Rota iniciada: %@, cerca de %@.",
    "That place has no coordinates. Pick it on the map, or type its address.":
        "Esse lugar não tem coordenadas. Escolha-o no mapa ou digite o endereço.",
    "The install didn't start. Open SideInstaller to see why.":
        "A instalação não começou. Abra o SideInstaller para ver o motivo.",

    // MARK: - Sources

    "Suggested":
        "Sugeridas",

    "Paste the link of a SideStore or AltStore source, or of a .json source file. Its apps, their updates and release notes show here.":
        "Cole o link de uma fonte do SideStore ou AltStore, ou de um arquivo de fonte .json. Os apps, as atualizações e as notas de versão aparecem aqui.",

    "Sources":
        "Fontes",
    "Add a source":
        "Adicionar uma fonte",
    "Add":
        "Adicionar",
    "Apps":
        "Apps",
    "Updates":
        "Atualizações",
    "Update":
        "Atualizar",
    "Your sources":
        "Suas fontes",
    "All sources":
        "Todas as fontes",
    "Check for updates":
        "Verificar atualizações",
    "Copy link":
        "Copiar link",
    "Source options":
        "Opções da fonte",
    "Loading…":
        "Carregando…",
    "What's new":
        "Novidades",
    "Version history":
        "Histórico de versões",
    "This version has no release notes.":
        "Esta versão não tem notas de versão.",
    "%d update":
        "%d atualização",
    "%d updates":
        "%d atualizações",
    "%d source":
        "%d fonte",
    "%d sources":
        "%d fontes",
    "Update to %@":
        "Atualizar para %@",
    "Install %@ %@?":
        "Instalar %@ %@?",
    "Version %@ · from %@":
        "Versão %@ · de %@",
    "%@ installed · %@ available":
        "%@ instalada · %@ disponível",
    "%@ installed · up to date":
        "%@ instalada · atualizada",
    "That source is already added.":
        "Essa fonte já foi adicionada.",
    "The source answered with HTTP %d.":
        "A fonte respondeu com HTTP %d.",
    "Couldn't reach the source: %@":
        "Não foi possível acessar a fonte: %@",
    "That isn't a source link. Paste the whole https:// address of the source.":
        "Isso não é um link de fonte. Cole o endereço https:// completo da fonte.",
    "That link didn't return a source. It has to be the source's JSON file itself.":
        "Esse link não retornou uma fonte. Ele precisa ser o próprio arquivo JSON da fonte.",
    "Downloads the IPA from the source, then signs it with your Apple ID and installs it, as a custom .ipa would be.":
        "Baixa o IPA da fonte, depois o assina com seu Apple ID e o instala, como um .ipa personalizado.",
    "This version is older than the newest one. It's installed over the copy on this iPhone, which may not open data a newer version saved.":
        "Esta versão é mais antiga que a mais recente. Ela é instalada sobre a cópia deste iPhone, que pode não abrir dados salvos por uma versão mais nova.",
    "This version is older than the one on this iPhone (%@). Installed over it, it may not open data the newer version saved.":
        "Esta versão é mais antiga que a deste iPhone (%@). Instalada por cima, ela pode não abrir dados salvos pela versão mais nova.",

    // MARK: - JIT

    "%@ has the JIT memory it asked for, so SideInstaller let go of it. JIT stays on until it quits.":
        "%@ já tem a memória JIT que pediu, então o SideInstaller o soltou. O JIT fica ativo até o app fechar.",
    "%@ of JIT memory prepared": "%@ de memória JIT preparada",
    "%d app can use JIT": "%d app pode usar JIT",
    "%d apps can use JIT": "%d apps podem usar JIT",
    "Search by name or bundle ID": "Buscar por nome ou identificador do pacote",
    "Attach and detach": "Anexar e desanexar",
    "Attaching the debugger": "Anexando o depurador",
    "Auto: %@": "Automático: %@",
    "Connecting to this iPhone's debugger": "Conectando ao depurador deste iPhone",
    "Couldn't open %@ under the debugger: %@": "Não foi possível abrir %@ com o depurador: %@",
    "Couldn't reach the debugger on this iPhone: %@":
        "Não foi possível acessar o depurador deste iPhone: %@",
    "Enable JIT": "Ativar JIT",
    "JIT is on for %@ until it quits.": "O JIT está ativo para %@ até ele fechar.",
    "JIT is on. SideInstaller stays attached while %@ runs: keep SideInstaller in the background, since closing it ends JIT.":
        "O JIT está ativo. O SideInstaller fica anexado enquanto %@ roda: deixe o SideInstaller em segundo plano, porque fechá-lo encerra o JIT.",
    "JIT needs Developer Mode. Turn it on under Settings › Privacy & Security › Developer Mode, and confirm it after the restart.":
        "O JIT precisa do Modo de Desenvolvedor. Ative-o em Ajustes › Privacidade e Segurança › Modo de Desenvolvedor e confirme depois de reiniciar.",
    "JIT on for %@": "JIT ativo para %@",
    "Legacy": "Legado",
    "No app on this iPhone is signed for development, which a debugger needs. Install the app with SideStore or SideInstaller, which sign apps that way, then load the apps again.":
        "Nenhum app neste iPhone está assinado para desenvolvimento, que é o que um depurador precisa. Instale o app com o SideStore ou o SideInstaller, que assinam os apps assim, e carregue os apps de novo.",
    "No apps can use JIT": "Nenhum app pode usar JIT",
    "Opening %@": "Abrindo %@",
    "Quit %@": "Fechar %@",
    "The debugger couldn't attach to %@ (%@). Install it again with SideStore or SideInstaller, which sign apps so a debugger can attach.":
        "O depurador não conseguiu se anexar a %@ (%@). Instale-o de novo com o SideStore ou o SideInstaller, que assinam os apps para que um depurador possa se anexar.",
    "The debugger lost %@ (%@). Open it with JIT again.":
        "O depurador perdeu %@ (%@). Abra-o com JIT de novo.",
    "Universal": "Universal",

    // MARK: - Mobile Data Mode (beta)

    "Next, SideInstaller signs in to Apple, downloads the app and has Apple sign it, which needs the internet.":
        "Agora o SideInstaller entra na Apple, baixa o app e faz a Apple assiná-lo, o que precisa da internet.",
    "Next, SideInstaller signs in to Apple, which needs the internet.":
        "Agora o SideInstaller entra na Apple, o que precisa da internet.",
    "Next, Apple signs the app, which needs the internet.":
        "Agora a Apple assina o app, o que precisa da internet.",
    "Next, SideInstaller downloads the developer disk image, which needs the internet.":
        "Agora o SideInstaller baixa a imagem de disco de desenvolvedor, o que precisa da internet.",
    "Next, Apple signs the developer disk image for this iPhone, which needs the internet.":
        "Agora a Apple assina a imagem de disco de desenvolvedor para este iPhone, o que precisa da internet.",
    "Try Mobile Data Mode?":
        "Experimentar o Modo Dados Celulares?",
    "Mobile Data Mode works around that with Airplane Mode: you turn it on while SideInstaller connects, and off again when SideInstaller needs the internet. SideInstaller tells you when.":
        "O Modo Dados Celulares contorna isso com o Modo Avião: você o ativa enquanto o SideInstaller se conecta e o desativa quando o SideInstaller precisa da internet. O SideInstaller avisa quando.",
    "Wi-Fi is the stable way, and the safer one. To use it, turn on Wi-Fi and try again.":
        "O Wi-Fi é o jeito estável, e o mais seguro. Para usá-lo, ative o Wi-Fi e tente de novo.",
    "Try Mobile Data Mode":
        "Experimentar o Modo Dados Celulares",
    "Use Wi-Fi Instead":
        "Usar Wi-Fi",
    "Turn on Airplane Mode":
        "Ative o Modo Avião",
    "The connection SideInstaller kept has closed, so it needs a new one.":
        "A conexão que o SideInstaller mantinha foi fechada, então ele precisa de uma nova.",
    "Open Control Center: swipe down from the top-right corner of the screen.":
        "Abra a Central de Controle: deslize para baixo a partir do canto superior direito da tela.",
    "Come back to SideInstaller. It carries on by itself.":
        "Volte ao SideInstaller. Ele continua sozinho.",
    "Then pair this iPhone with SideInstaller in Settings, as usual.":
        "Depois, pareie este iPhone com o SideInstaller em Ajustes, como de costume.",
    "Connecting in Airplane Mode":
        "Conectando no Modo Avião",
    "Keep Airplane Mode on until SideInstaller asks you to turn it off.":
        "Mantenha o Modo Avião ativado até o SideInstaller pedir para desativá-lo.",
    "Turn off Airplane Mode":
        "Desative o Modo Avião",
    "SideInstaller is connected, and keeps its connection once mobile data is back.":
        "O SideInstaller está conectado e mantém a conexão quando os dados celulares voltarem.",
    "Open Control Center again.":
        "Abra a Central de Controle de novo.",
    "Tap Airplane Mode to turn it off.":
        "Toque em Modo Avião para desativá-lo.",
    "Come back to SideInstaller. It carries on once mobile data is back.":
        "Volte ao SideInstaller. Ele continua assim que os dados celulares voltarem.",
    "You can turn off Airplane Mode":
        "Você pode desativar o Modo Avião",
    "SideInstaller is done with Airplane Mode for now, and keeps its connection for what you do next. Turn Airplane Mode off whenever you like.":
        "Por enquanto o SideInstaller não precisa mais do Modo Avião e mantém a conexão para o que você fizer depois. Desative o Modo Avião quando quiser.",
    "Waiting for Airplane Mode…":
        "Aguardando o Modo Avião…",
    "Waiting for mobile data…":
        "Aguardando os dados celulares…",
    "This iPhone is on mobile data. Continue in SideInstaller to use Mobile Data Mode.":
        "Este iPhone está usando dados celulares. Continue no SideInstaller para usar o Modo Dados Celulares.",
    "Mobile data":
        "Dados celulares",
    "Mobile Data Mode":
        "Modo Dados Celulares",

    // My apps: the apps SideInstaller installed.
    "My apps":
        "Meus apps",
    "No apps yet":
        "Nenhum app ainda",
    "Apps SideInstaller installs show up here, with how long they have left.":
        "Os apps que o SideInstaller instala aparecem aqui, com o tempo que resta a cada um.",
    "Its IPA is gone. Install it again to refresh it.":
        "O IPA dele não está mais aqui. Instale de novo para renová-lo.",

    // MARK: - Connecting: this iPhone by itself, and the backup connection for when that fails
    "iOS refused the connection to %@ on this iPhone, before anything was sent. It does that for this iPhone's own addresses, like the tunnel's own end. Device IP, in Settings › Backup connection, has to be the tunnel's other end: 10.7.0.1, the default. If it already is, turn Loopback off and on again, then try again.":
        "O iOS recusou a conexão com %@ neste iPhone, antes de qualquer coisa ser enviada. Ele faz isso com os endereços do próprio iPhone, como a ponta do túnel do lado dele. O IP do dispositivo, em Ajustes › Conexão de reserva, precisa ser a outra ponta do túnel: 10.7.0.1, o padrão. Se já for, desligue e ligue o Loopback de novo e tente outra vez.",
    "This iPhone hung up on the connection as soon as it opened. From iOS 26.4 on it does that to lockdown pairing files, like this one. Pair this iPhone with itself instead: tap “Regenerate” under Tools › Pairing, or tap Install, which pairs it first.":
        "Este iPhone derrubou a conexão assim que ela abriu. A partir do iOS 26.4, ele faz isso com arquivos de pareamento lockdown, como este. Em vez disso, pareie este iPhone consigo mesmo: toque em “Gerar de novo” em Ferramentas › Pareamento, ou toque em Instalar, que pareia primeiro.",
    "This iPhone hung up on the connection as soon as it opened. Since iOS 26.4 it does that to lockdown pairing files, like this one, so a new one of the same kind won't help. A remote pairing file still works: on a computer, open idevice_pair, choose “Remote pairing”, click “Create”, then “Save to file…”, and import the file under “Pairing file”.":
        "Este iPhone derrubou a conexão assim que ela abriu. A partir do iOS 26.4, ele faz isso com arquivos de pareamento lockdown, como este, então fazer outro do mesmo tipo não vai adiantar. Um arquivo de pareamento “Remote pairing” continua funcionando: num computador, abra o idevice_pair, escolha “Remote pairing”, clique em “Create” e depois em “Save to file…”, e importe o arquivo em “Arquivo de pareamento”.",
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, or turn on Airplane Mode with %@ connected, then try again.":
        "Este iPhone está usando dados celulares, e nesse caso o iOS mantém a porta de pareamento dele fechada, então %@:%d recusou a conexão. Conecte-se a uma rede Wi-Fi, ou ative o Modo Avião com o %@ conectado, e tente de novo.",
    "LocalDevVPN isn't installed, and it's gone from the App Store. Use Loopback in WireGuard instead: SideInstaller's Settings show how, under Backup connection.":
        "O LocalDevVPN não está instalado, e ele saiu da App Store. Use o Loopback no WireGuard no lugar dele: os Ajustes do SideInstaller mostram como, em Conexão de reserva.",
    "This iPhone hung up on the connection: from iOS 26.4 on, it does that to lockdown pairing files like this one. See the steps above.":
        "Este iPhone derrubou a conexão: a partir do iOS 26.4, ele faz isso com arquivos de pareamento lockdown como este. Veja as etapas acima.",
    "Device IP is %@, one of this iPhone's own addresses, and iOS won't let an app connect to those. In Settings › Backup connection, set Device IP back to 10.7.0.1, the default: the tunnel's other end, not its own.":
        "O IP do dispositivo é %@, um dos endereços deste iPhone, e o iOS não deixa apps se conectarem a eles. Em Ajustes › Conexão de reserva, volte o IP do dispositivo para 10.7.0.1, o padrão: a outra ponta do túnel, não a ponta deste iPhone.",
    "Join Wi-Fi": "Conecte-se ao Wi-Fi",
    "SideInstaller connects to this iPhone over Wi-Fi. In the Settings app, open Wi-Fi and join a network.":
        "O SideInstaller se conecta a este iPhone pelo Wi-Fi. No app Ajustes, abra Wi-Fi e conecte-se a uma rede.",
    "No Wi-Fi around? In the Settings app, open Personal Hotspot and turn on “Allow Others to Join”. Nobody has to join it.":
        "Sem Wi-Fi por perto? No app Ajustes, abra Acesso Pessoal e ative “Permitir Acesso a Outros”. Ninguém precisa se conectar.",
    "Couldn't connect to this iPhone": "Não foi possível conectar a este iPhone",
    "Add Loopback to it from SideInstaller: Settings › Backup connection.":
        "Adicione o Loopback a ele pelo SideInstaller: Ajustes › Conexão de reserva.",
    "The address in Settings › Backup connection › Device IP is one this iPhone already holds, so there's nothing at the other end to connect to.":
        "O endereço em Ajustes › Conexão de reserva › IP do dispositivo é um que este iPhone já tem, então não há nada do outro lado para se conectar.",
    "If you reach GitHub through a VPN or proxy app, turn it on, then tap Install again.":
        "Se você acessa o GitHub por um app de VPN ou proxy, ative-o e toque em Instalar de novo.",
    "Then tap Install.": "Depois toque em Instalar.",
    "From iOS 26.4 on it has to be a remote pairing file: this iPhone hangs up on apps that use a lockdown one, like jitterbugpair's.":
        "A partir do iOS 26.4, precisa ser um arquivo “Remote pairing”: este iPhone derruba a conexão com apps que usam um lockdown, como o do jitterbugpair.",
    "The pairing file you imported is a lockdown one. Since iOS 26.4, this iPhone hangs up on apps that use those, so it can't connect, and a new one of the same kind won't either.":
        "O arquivo de pareamento que você importou é do tipo lockdown. A partir do iOS 26.4, este iPhone derruba a conexão com apps que usam esses arquivos, então não é possível conectar com ele, nem com um novo do mesmo tipo.",
    "WireGuard is on, but nothing comes back through it. Turn on the tunnel named Loopback in it, then try again.":
        "O WireGuard está ativado, mas nada volta por ele. Ative nele o túnel chamado Loopback e tente de novo.",
    "Turn on Loopback": "Ativar o Loopback",
    "Set up Loopback": "Configurar o Loopback",
    "Loopback is off": "O Loopback está desativado",
    "Wi-Fi off": "Wi-Fi desativado",
    "iOS only lets SideInstaller connect to this iPhone through a loopback VPN. You set it up once.":
        "O iOS só deixa o SideInstaller se conectar a este iPhone por uma VPN de loopback. Você a configura uma única vez.",
    "Loopback isn't on. Turn it on in WireGuard, then try again. If you haven't set it up yet, SideInstaller's Settings show how, under Backup connection.":
        "O Loopback não está ativado. Ative-o no WireGuard e tente de novo. Se você ainda não o configurou, os Ajustes do SideInstaller mostram como, em Conexão de reserva.",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, then try again.":
        "O SideInstaller se conecta a este iPhone pelo Wi-Fi. Entre em uma rede e tente de novo.",
    "SideInstaller connects to this iPhone over Wi-Fi, with Loopback on. With a lockdown pairing file made on a computer, it needs no VPN.":
        "O SideInstaller se conecta a este iPhone pelo Wi-Fi, com o Loopback ativado. Com um arquivo de pareamento lockdown criado em um computador, ele não precisa de VPN.",
    "Ready": "Pronto",
    "Backup connection on": "Conexão de reserva ativada",
    "No Wi-Fi or hotspot": "Sem Wi-Fi nem Acesso Pessoal",
    "Couldn't connect": "Não foi possível conectar",
    "SideInstaller connects to this iPhone over Wi-Fi. Join a network, or turn on Personal Hotspot, then try again.":
        "O SideInstaller se conecta a este iPhone pelo Wi-Fi. Conecte-se a uma rede, ou ative o Acesso Pessoal, e tente de novo.",
    "Try the other network first: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot.":
        "Tente primeiro a outra rede: o Acesso Pessoal se você está no Wi-Fi, ou o Wi-Fi se você está no Acesso Pessoal.",
    "SideInstaller couldn't connect to this iPhone. Try the other network: Personal Hotspot if you're on Wi-Fi, or Wi-Fi if you're on Personal Hotspot. If that doesn't work either, set up the backup connection: it's in SideInstaller's Settings, under Backup connection.":
        "O SideInstaller não conseguiu se conectar a este iPhone. Tente a outra rede: o Acesso Pessoal se você está no Wi-Fi, ou o Wi-Fi se você está no Acesso Pessoal. Se também não funcionar, configure a conexão de reserva: ela fica nos Ajustes do SideInstaller, em Conexão de reserva.",
    "SideInstaller connects to this iPhone over Wi-Fi. No Wi-Fi around? Turn on Personal Hotspot instead: nobody has to join it.":
        "O SideInstaller se conecta a este iPhone pelo Wi-Fi. Sem Wi-Fi por perto? Ative o Acesso Pessoal: ninguém precisa se conectar.",
    "Use the backup connection": "Usar a conexão de reserva",
    "Still not connecting? Use the backup connection:":
        "Ainda não conecta? Use a conexão de reserva:",
    "You only need this when SideInstaller can't connect to this iPhone by itself.":
        "Você só precisa dela quando o SideInstaller não consegue se conectar sozinho a este iPhone.",
    "Loopback is a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "O Loopback é uma VPN que você ativa no app gratuito WireGuard. Ela fica neste iPhone e leva só a conexão do SideInstaller, não o seu tráfego de internet.",
    "It goes through Loopback, a VPN you turn on in the free WireGuard app. It stays on this iPhone and carries only SideInstaller's connection, not your internet traffic.":
        "Ela passa pelo Loopback, uma VPN que você ativa no app gratuito WireGuard. Ela fica neste iPhone e leva só a conexão do SideInstaller, não o seu tráfego de internet.",
    "Loopback works only on Wi-Fi, and only while SideInstaller is open.":
        "O Loopback só funciona no Wi-Fi, e só enquanto o SideInstaller está aberto.",
    "iOS runs one VPN at a time, so turning on Loopback turns off any other.":
        "O iOS mantém só uma VPN por vez, então ativar o Loopback desativa qualquer outra.",
    "Backup connection": "Conexão de reserva",
    "This iPhone is on mobile data, and iOS doesn't accept new connections over %@ then.":
        "Este iPhone está usando dados celulares, e nesse caso o iOS não aceita novas conexões pelo %@.",
    "Wi-Fi or Personal Hotspot is simpler: with either on, SideInstaller connects by itself. Turn one on and try again.":
        "O Wi-Fi ou o Acesso Pessoal é mais simples: com um deles ativado, o SideInstaller se conecta sozinho. Ative um e tente de novo.",
    "Use Wi-Fi or Hotspot Instead": "Usar Wi-Fi ou Acesso Pessoal",
    "Tap Airplane Mode to turn it on. Leave Wi-Fi off and %@ connected.":
        "Toque em Modo Avião para ativá-lo. Deixe o Wi-Fi desligado e o %@ conectado.",
    "Airplane Mode is on, but %@ isn't connected. Connect it again.":
        "O Modo Avião está ativado, mas o %@ não está conectado. Conecte-o de novo.",
    "Connection": "Conexão",
    "Backup app": "App de reserva",
    "This iPhone": "Este iPhone",
    "SideInstaller connects to this iPhone by itself, over Wi-Fi or Personal Hotspot. The backup connection is only for when that doesn't work.":
        "O SideInstaller se conecta sozinho a este iPhone, pelo Wi-Fi ou pelo Acesso Pessoal. A conexão de reserva é só para quando isso não funciona.",
    "For where Apple is only reached through another VPN: iOS runs one VPN at a time. An install over the backup connection then waits while you switch to your VPN for the Apple sign-in, the download and the signing, and again while you switch back to Loopback to install.":
        "Para onde a Apple só é alcançada por outra VPN: o iOS mantém uma VPN por vez. Uma instalação pela conexão de reserva então espera enquanto você muda para a sua VPN para o início de sessão na Apple, o download e a assinatura, e de novo enquanto você volta ao Loopback para instalar.",
    "Where the backup connection finds this iPhone. Leave it at 10.7.0.1 unless you changed LocalDevVPN's addresses.":
        "Onde a conexão de reserva encontra este iPhone. Deixe em 10.7.0.1, a menos que você tenha mudado os endereços do LocalDevVPN.",
    "Started only when SideInstaller can't connect to this iPhone by itself.":
        "Iniciado só quando o SideInstaller não consegue se conectar sozinho a este iPhone.",
    "Needs Wi-Fi on their iPhone": "Requer Wi-Fi no iPhone dele",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback: SideInstaller connects through it.":
        "Baixe o WireGuard na App Store e adicione o Loopback em sideinstaller.net/loopback: o SideInstaller se conecta por ele.",
    "Keep their iPhone on Wi-Fi: SideInstaller works over it.":
        "Mantenha o iPhone dele no Wi-Fi: o SideInstaller funciona por ele.",

    // MARK: - Loopback: WireGuard, in place of LocalDevVPN
    "This iPhone is on mobile data, and iOS keeps its pairing port closed then, so %@:%d refused the connection. Join Wi-Fi, then try again: WireGuard stops in Airplane Mode, so it can't loop the connection back on mobile data.":
        "Este iPhone está usando dados celulares, e nesse caso o iOS mantém a porta de pareamento dele fechada, então %@:%d recusou a conexão. Conecte-se a uma rede Wi-Fi e tente de novo: o WireGuard para no Modo Avião, então não consegue devolver a conexão com dados celulares.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. Check that Loopback is the VPN that's on and that Developer Mode is on (Settings › Privacy & Security › Developer Mode), then try again. If it still fails, restart the iPhone.":
        "Algo em %@:%d aceitou a conexão, mas não respondeu como a porta de pareamento deste iPhone, e nenhuma outra porta respondeu como ela. Verifique se a VPN ligada é o Loopback e se o Modo de Desenvolvedor está ligado (Ajustes › Privacidade e Segurança › Modo de Desenvolvedor) e tente outra vez. Se ainda falhar, reinicie o iPhone.",
    "Something at %@:%d took the connection but didn't answer as this iPhone's pairing port, and no other port answered as one either. The iPhone's pairing service isn't answering. Close any other pairing or sideloading app, tap “Regenerate” under Tools › Pairing to pair this iPhone again, then try again. If it still fails, restart the iPhone and check that Loopback is the VPN that's on.":
        "Algo em %@:%d aceitou a conexão, mas não respondeu como a porta de pareamento deste iPhone, e nenhuma outra porta respondeu como ela. O serviço de pareamento do iPhone não está respondendo. Feche qualquer outro app de pareamento ou de sideload, toque em “Gerar de novo” em Ferramentas › Pareamento para parear este iPhone de novo e tente outra vez. Se ainda falhar, reinicie o iPhone e verifique se a VPN ligada é o Loopback.",
    "Get WireGuard from the App Store.": "Baixe o WireGuard na App Store.",
    "Turn on Loopback in it. Then come back here — this continues automatically.":
        "Ative o Loopback no app. Depois volte para cá — isto continua automaticamente.",
    "Close the other app": "Feche o outro app",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't.":
        "O WireGuard está ativado, mas outro app responde a ele (o SideStore ou o siboot), então o SideInstaller não consegue.",
    "Swipe that app away in the App Switcher.":
        "Feche esse app deslizando-o para cima no seletor de apps.",
    "Set it back to 10.7.0.1, the default: the tunnel's other end, which Loopback hands back to this iPhone. The tunnel's own end is the address the VPN app shows as this iPhone's.":
        "Volte para 10.7.0.1, o padrão: a outra ponta do túnel, que o Loopback devolve a este iPhone. A ponta do próprio túnel é o endereço que o app de VPN mostra como sendo deste iPhone.",
    "If you reach GitHub through a VPN or proxy app, turn off Loopback and turn that one on: iOS runs only one VPN at a time.":
        "Se você acessa o GitHub por um app de VPN ou proxy, desative o Loopback e ative esse app: o iOS mantém só uma VPN por vez.",
    "Turn Loopback back on, then tap Install.": "Ative o Loopback de novo e toque em Instalar.",
    "Madeira renews its own signing from now on, when it's open and Loopback is connected. SideInstaller gave it a sign-in for that: a token for Apple's developer service, not your password. Madeira can forget it under Settings › Signing.":
        "A partir de agora o Madeira renova a própria assinatura, quando está aberto e o Loopback está conectado. O SideInstaller deu a ele um acesso para isso: um token do serviço de desenvolvedor da Apple, não a sua senha. O Madeira pode esquecê-lo em Settings › Signing.",
    "WireGuard is on, but another app answers it (SideStore or siboot), so SideInstaller can't. Close that app: swipe it away in the App Switcher. Then try again.":
        "O WireGuard está ativado, mas outro app responde a ele (o SideStore ou o siboot), então o SideInstaller não consegue. Feche esse app: deslize-o para cima no seletor de apps. Depois tente de novo.",
    "Tap Share Loopback.conf, pick WireGuard, and allow the VPN configuration.":
        "Toque em Compartilhar Loopback.conf, escolha o WireGuard e permita a configuração de VPN.",
    "Turn on Loopback in WireGuard, then come back here.":
        "Ative o Loopback no WireGuard e depois volte para cá.",
    "Share Loopback.conf": "Compartilhar Loopback.conf",
    "Still have LocalDevVPN? Connecting it works too.":
        "Ainda tem o LocalDevVPN? Conectá-lo também funciona.",
    "iOS hands SideInstaller its own crashes the next time it opens. Crash logs from SideStore, LiveContainer and Madeira are read from this iPhone.":
        "O iOS entrega ao SideInstaller as próprias falhas na próxima vez que ele abre. Os relatórios de falhas do SideStore, LiveContainer e Madeira são lidos deste iPhone.",
    "LocalDevVPN didn't open, so it isn't installed. It's gone from the App Store: use Loopback in WireGuard instead.":
        "O LocalDevVPN não abriu, então não está instalado. Ele saiu da App Store: use o Loopback no WireGuard no lugar dele.",
    "Off": "Desativado",
    "On": "Ativado",
    "On · %@": "Ativado · %@",
    "Needs Loopback on their iPhone": "Requer o Loopback no iPhone dele",
    "Get WireGuard from the App Store and add Loopback from sideinstaller.net/loopback. In SideStore's settings, turn on EMProxy (WireGuard) Server: SideStore works through it.":
        "Baixe o WireGuard na App Store e adicione o Loopback em sideinstaller.net/loopback. Nos ajustes do SideStore, ative EMProxy (WireGuard) Server: o SideStore funciona por ele.",

    // MARK: - Customize: tweaks and entitlements
    "Customize %@":
        "Personalizar %@",
    "Change its name, icon or identifier, inject tweaks or add entitlements before it's signed.":
        "Mude o nome, o ícone ou o identificador, injete tweaks ou adicione entitlements antes da assinatura.",
    "Installs and refreshes are signed with your changes. Open it and tap Reset to go back to the build as published.":
        "Instalações e atualizações são assinadas com as suas alterações. Abra e toque em Redefinir para voltar à versão publicada.",
    "%@ has no room left for another library to load.":
        "%@ não tem mais espaço para carregar outra biblioteca.",
    "%@ has no tweak library in it.": "%@ não contém nenhuma biblioteca de tweak.",
    "%@ isn't a .deb, .dylib or .framework.": "%@ não é um .deb, .dylib nem .framework.",
    "%@ isn't a list of entitlements.": "%@ não é uma lista de entitlements.",
    "%@ isn't built for this iPhone (arm64).": "%@ não foi compilado para este iPhone (arm64).",
    "%d items": "%d itens",
    "1 item": "1 item",
    "%d keys": "%d chaves",
    "1 key": "1 chave",
    "A .deb, .dylib or .framework. Its libraries are copied into the app, which loads them when it opens. Tweaks that hook with Substrate get ElleKit added, which can hook only a few functions on an iPhone that isn't jailbroken.":
        "Um .deb, .dylib ou .framework. As bibliotecas dele são copiadas para o app, que as carrega ao abrir. Tweaks que fazem hook com Substrate recebem o ElleKit, que num iPhone sem jailbreak só consegue fazer hook em poucas funções.",
    "Add a tweak": "Adicionar um tweak",
    "Brings %d more libraries": "Traz mais %d bibliotecas",
    "Brings 1 more library": "Traz mais uma biblioteca",
    "Changed": "Alterado",
    "Choose an entitlements file": "Escolher um arquivo de entitlements",
    "Choose another file": "Escolher outro arquivo",
    "Couldn't unpack %@: %@": "Não foi possível extrair %@: %@",
    "From a file": "De um arquivo",
    "Hooks with Substrate, so ElleKit is added":
        "Faz hook com Substrate, então o ElleKit é adicionado",
    "In this file": "Neste arquivo",
    "Inject into extensions too": "Injetar também nas extensões",
    "Its entitlements are signed in on top of the ones your provisioning profile gives, replacing any with the same name. The App ID and team always come from the profile. One the profile doesn't allow stops the app installing, and a free Apple ID allows few.":
        "Os entitlements dele são assinados por cima dos que o seu perfil de provisionamento dá, substituindo os de mesmo nome. O App ID e a equipe sempre vêm do perfil. Um que o perfil não permite impede a instalação, e um ID Apple gratuito permite poucos.",
    "Loads %@": "Carrega %@",
    "Needs %@, which no tweak here adds, so the app may not open.":
        "Precisa de %@, que nenhum tweak aqui adiciona, então o app pode não abrir.",
    "Reading…": "Lendo…",
    "SideInstaller's copy of ElleKit is missing, so a tweak that needs Substrate can't be added.":
        "A cópia do ElleKit do SideInstaller está faltando, então não dá para adicionar um tweak que precisa do Substrate.",
    "Signed with the Apple ID as you customized it, without a pairing file.":
        "Assinado com o ID Apple do jeito que você personalizou, sem arquivo de pareamento.",
    "Tweaks": "Tweaks",
    "Widgets, share sheets and the app's other extensions load the tweaks as well.":
        "Widgets, menus de compartilhamento e as outras extensões do app também carregam os tweaks.",

    // MARK: - Customize (custom .ipa)

    "%d of %d": "%d de %d",
    "%d system libraries aren't shown.": "%d bibliotecas do sistema não são mostradas.",
    "A new identifier installs a separate copy of the app, with its own data, and takes one of your Apple ID's App IDs.":
        "Um novo identificador instala uma cópia separada do app, com seus próprios dados, e usa um dos App IDs do seu Apple ID.",
    "A new name is written over the app's translated names as well, which the Home Screen shows first.":
        "O novo nome também substitui os nomes traduzidos do app, que a Tela de Início mostra primeiro.",
    "Alternate icons": "Ícones alternativos",
    "App features": "Recursos do app",
    "Appearance": "Aparência",
    "Change icon": "Alterar ícone",
    "Choose from Files": "Escolher em Arquivos",
    "Choose from Photos": "Escolher em Fotos",
    "Couldn't change %@ before signing: %@": "Não foi possível alterar %@ antes da assinatura: %@",
    "Couldn't save the changes": "Não foi possível salvar as alterações",
    "Couldn't unpack %@ to change it: %@": "Não foi possível descompactar %@ para alterá-lo: %@",
    "Customization": "Personalização",
    "Customize": "Personalizar",
    "Dark": "Escuro",
    "Default": "Padrão",
    "Default (%@)": "Padrão (%@)",
    "Document browser": "Navegador de documentos",
    "Existing dylibs": "Dylibs existentes",
    "Experiments": "Experimentos",
    "Frameworks": "Frameworks",
    "Frameworks & PlugIns": "Frameworks e PlugIns",
    "Game Mode": "Modo Jogo",
    "General": "Geral",
    "Hidden": "Ocultas",
    "Identifier": "Identificador",
    "Install as it is": "Instalar como está",
    "Lasts 7 days": "Dura 7 dias",
    "Lasts a year": "Dura um ano",
    "Light": "Claro",
    "Links meant for the app stop opening it.": "Links destinados ao app deixam de abri-lo.",
    "Liquid Glass": "Liquid Glass",
    "Minimum iOS": "iOS mínimo",
    "Modify": "Modificar",
    "No Apple ID": "Nenhum Apple ID",
    "Off keeps the look from before iOS 26. On makes the app report the iOS 26 SDK, so iOS draws it with Liquid Glass; not every app copes.":
        "Desativado mantém a aparência de antes do iOS 26. Ativado faz o app declarar o SDK do iOS 26, assim o iOS o desenha com Liquid Glass; nem todo app aguenta.",
    "PlugIns": "PlugIns",
    "ProMotion (120 Hz)": "ProMotion (120 Hz)",
    "Properties": "Propriedades",
    "Removal": "Remoção",
    "Remove URL schemes": "Remover esquemas de URL",
    "Rename translations too": "Renomear as traduções também",
    "Reset": "Redefinir",
    "Show its files in Files": "Mostrar seus arquivos no Arquivos",
    "SideInstaller can't read this IPA's app, so there's nothing to change. It can still try to install it as it is.":
        "O SideInstaller não consegue ler o app deste IPA, então não há nada para alterar. Ele ainda pode tentar instalá-lo como está.",
    "Signing": "Assinatura",
    "Signing adds your team ID to the end, as with every app SideInstaller installs.":
        "A assinatura adiciona seu ID da equipe ao final, como em todo app que o SideInstaller instala.",
    "Signing adds your team ID, so it installs as %@.":
        "A assinatura adiciona seu ID da equipe, então ele é instalado como %@.",
    "The app has no Info.plist to change.": "O app não tem um Info.plist para alterar.",
    "The app loads nothing of its own.": "O app não carrega nada próprio.",
    "This app has no frameworks or extensions.": "Este app não tem frameworks nem extensões.",
    "Turn one off and the app stops loading it: that's how to take out a tweak injected into it. Turning off one the app needs keeps it from opening.":
        "Desative uma e o app deixa de carregá-la: é assim que se tira um tweak injetado. Desativar uma de que o app precisa impede que ele abra.",
    "Turn one off to leave it out of the app. Widgets, share sheets and other extensions can go without harm; an app won't open without a framework it needs.":
        "Desative um para deixá-lo fora do app. Widgets, menus de compartilhamento e outras extensões podem sair sem problema; um app não abre sem um framework de que precisa.",
    "Unknown": "Desconhecida",
    "Use the app's own icon": "Usar o ícone do app",
    "Use the app's own: %@": "Usar o original: %@",
    "iPad full screen": "Tela cheia no iPad",

    // MARK: - Signing with an imported certificate

    "Development": "Desenvolvimento",
    "Ad Hoc": "Ad Hoc",
    "Enterprise": "Empresarial",
    "This provisioning profile wasn't made for this certificate. Use the profile that lists it.":
        "Este perfil de provisionamento não foi feito para este certificado. Use o perfil que o inclui.",
    "This is an App Store profile: iOS takes apps signed with it only from the App Store or TestFlight. Use a development, ad hoc or enterprise profile.":
        "Este é um perfil da App Store: o iOS só aceita apps assinados com ele vindos da App Store ou do TestFlight. Use um perfil de desenvolvimento, ad hoc ou empresarial.",
    "This provisioning profile isn't for iOS.": "Este perfil de provisionamento não é para iOS.",
    "This provisioning profile has expired.": "Este perfil de provisionamento expirou.",
    "This certificate has expired.": "Este certificado expirou.",
    "SideInstaller can't tell who issued this certificate, so iOS wouldn't trust apps signed with it. Export the .p12 again with its issuer included.":
        "O SideInstaller não consegue identificar quem emitiu este certificado, então o iOS não confiaria nos apps assinados com ele. Exporte o .p12 de novo incluindo o emissor.",
    "That password doesn't open the .p12 file.": "Essa senha não abre o arquivo .p12.",
    "Couldn't read the files: %@": "Não foi possível ler os arquivos: %@",
    "Couldn't save the certificate: %@": "Não foi possível salvar o certificado: %@",
    "The certificate “%@” can't be read anymore. Import it again under Settings › Signing.":
        "O certificado “%@” não pode mais ser lido. Importe-o de novo em Ajustes › Assinatura.",
    "Import Certificate": "Importar certificado",
    "Remove this certificate?": "Remover este certificado?",
    "“%@” and its provisioning profile will be deleted from this iPhone. Apps already signed with it keep working until it runs out.":
        "“%@” e seu perfil de provisionamento serão apagados deste iPhone. Os apps já assinados com ele continuam funcionando até ele expirar.",
    "Apple ID": "Apple ID",
    "This iPhone isn't in its provisioning profile.": "Este iPhone não está no perfil de provisionamento.",
    "Until %@": "Até %@",
    "Certificate": "Certificado",
    "Provisioning profile": "Perfil de provisionamento",
    "Choose Files": "Escolher arquivos",
    "The .p12's password, if it has one. It's kept in this iPhone's keychain.":
        "A senha do .p12, se houver. Ela fica guardada no chaveiro deste iPhone.",
    "Use your certificate": "Usar seu certificado",
    "The saved password no longer opens your certificate. Import it again under Settings › Signing.":
        "A senha salva não abre mais o seu certificado. Importe-o de novo em Ajustes › Assinatura.",
    "Your provisioning profile “%@” doesn't list this iPhone (%@). Add the iPhone to it in your developer account, then download the profile again and import it under Settings › Signing.":
        "Seu perfil de provisionamento “%@” não inclui este iPhone (%@). Adicione o iPhone ao perfil na sua conta de desenvolvedor, baixe o perfil de novo e importe-o em Ajustes › Assinatura.",
    "“%@” has run out. Import a new certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "“%@” expirou. Importe um novo certificado e perfil em Ajustes › Assinatura, ou escolha seu Apple ID lá.",
    "SideStore can't be signed with your certificate: its profile has no SideStore app group, and SideStore won't start without one. Pick your Apple ID under Settings › Signing, then install SideStore again.":
        "O SideStore não pode ser assinado com seu certificado: o perfil dele não tem um grupo de apps do SideStore, e o SideStore não abre sem um. Escolha seu Apple ID em Ajustes › Assinatura e instale o SideStore de novo.",
    "Couldn't import the certificate from that link: %@": "Não foi possível importar o certificado desse link: %@",
    "Its signing lasts until %@, when your certificate or profile runs out.":
        "A assinatura dele dura até %@, quando seu certificado ou perfil expira.",
    "Tap “%@” under “Enterprise App”, then tap Trust.": "Toque em “%@” em “App Empresarial” e depois em Confiar.",
    "Next: set up %@": "Próxima etapa: configurar o %@",
    "Signs with your certificate “%@”": "Assina com seu certificado “%@”",
    "A link sent SideInstaller a certificate and its provisioning profile. Only import them if you asked for them: Install and refreshes will sign with them in place of your Apple ID. You can switch back under Settings › Signing.":
        "Um link enviou ao SideInstaller um certificado e seu perfil de provisionamento. Só importe se você os pediu: a instalação e as renovações vão assinar com eles no lugar do seu Apple ID. Você pode voltar atrás em Ajustes › Assinatura.",
    "Refreshed.": "Renovado.",
    "Signed with your certificate, it installs as %@.": "Assinado com seu certificado, ele é instalado como %@.",
    "A new identifier installs a separate copy of the app, with its own data.":
        "Um novo identificador instala uma cópia separada do app, com seus próprios dados.",
    "That link was meant to carry a certificate and its provisioning profile, but what it holds can't be read.":
        "Esse link deveria trazer um certificado e seu perfil de provisionamento, mas o conteúdo não pode ser lido.",
    "Couldn't get your certificate from sideinstaller.net: %@":
        "Não foi possível obter seu certificado do sideinstaller.net: %@",
    "Couldn't reach sideinstaller.net: %@": "Não foi possível acessar o sideinstaller.net: %@",
    "Downloading your certificate from sideinstaller.net…": "Baixando seu certificado do sideinstaller.net…",
    "Getting your certificate": "Obtendo seu certificado",
    "Pick the .p12 and the .mobileprovision, together or one at a time, or the .zip they came in.":
        "Escolha o .p12 e o .mobileprovision, juntos ou um de cada vez, ou o .zip em que vieram.",
    "That .zip doesn't hold a .p12 and a .mobileprovision.": "Esse .zip não contém um .p12 e um .mobileprovision.",
    "That link was meant to bring your certificate from sideinstaller.net, but its order number can't be read.":
        "Esse link deveria trazer seu certificado do sideinstaller.net, mas o número do pedido não pode ser lido.",
    "There's no order at that link. Open it again from the email Stripe sent you.":
        "Não há pedido nesse link. Abra-o de novo pelo e-mail que a Stripe enviou.",
    "This order couldn't be finished. You'll get the certificate or a full refund: ask on the Discord with the email you paid with.":
        "Este pedido não pôde ser concluído. Você receberá o certificado ou um reembolso total: pergunte no Discord com o e-mail usado no pagamento.",
    "This order has no certificate to download yet.": "Este pedido ainda não tem certificado para baixar.",
    "This order hasn't been paid for, so it has no certificate.":
        "Este pedido não foi pago, então não tem certificado.",
    "This order was refunded, so it has no certificate.": "Este pedido foi reembolsado, então não tem certificado.",
    "This order's payment is disputed, so its certificate can't be downloaded.":
        "O pagamento deste pedido está em disputa, então o certificado não pode ser baixado.",
    "Use your sideinstaller.net certificate?": "Usar seu certificado do sideinstaller.net?",
    "Your certificate from sideinstaller.net is ready. Once it's imported, Install and refreshes sign with it in place of your Apple ID. You can switch back under Settings › Signing.":
        "Seu certificado do sideinstaller.net está pronto. Depois de importado, a instalação e as renovações assinam com ele no lugar do seu Apple ID. Você pode voltar atrás em Ajustes › Assinatura.",
    "Your certificate is still being made. Open the link again in a minute.":
        "Seu certificado ainda está sendo criado. Abra o link de novo daqui a um minuto.",
    "sideinstaller.net couldn't hand over the certificate just now. Try again in a few minutes.":
        "O sideinstaller.net não conseguiu entregar o certificado agora. Tente de novo em alguns minutos.",

    // MARK: - Re-signing SideInstaller itself
    "Copy SideInstaller": "Copiar o SideInstaller",
    "Couldn't remove the old copy: %@. Delete it from the Home Screen instead.":
        "Não foi possível remover a cópia antiga: %@. Apague-a pela Tela de Início.",
    "Couldn't take in the certificate the old SideInstaller handed over: %@. Import it under Settings › Signing.":
        "Não foi possível receber o certificado que o SideInstaller antigo passou: %@. Importe-o em Ajustes › Assinatura.",
    "First trust it: open Settings › General › VPN & Device Management, tap “%@” under “Enterprise App”, then tap Trust.":
        "Primeiro confie nele: abra Ajustes › Geral › VPN e Gerenciamento de Dispositivo, toque em “%@” em “App Empresarial” e depois em Confiar.",
    "Hand over your certificate": "Passar seu certificado",
    "Install the new SideInstaller": "Instalar o novo SideInstaller",
    "It already has your certificate and pairing file, and offers to remove this copy, which stops opening in a few days.":
        "Ele já tem seu certificado e seu arquivo de pareamento, e oferece remover esta cópia, que deixa de abrir em poucos dias.",
    "It's signed with a free Apple ID's 7-day certificate. Re-sign it with “%@” and it lasts until %@. It installs as a new copy, with your certificate and pairing file.":
        "Ele está assinado com o certificado de 7 dias de um Apple ID gratuito. Assine-o de novo com “%@” e ele dura até %@. Ele é instalado como uma nova cópia, com seu certificado e seu arquivo de pareamento.",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy, on a free Apple ID's 7 days, can go: removing it deletes its data too.":
        "Ele está assinado com “%@” até %@, e tem seu certificado e seu arquivo de pareamento. A cópia antiga, nos 7 dias de um Apple ID gratuito, pode sair: removê-la apaga os dados dela também.",
    "Keep it for now": "Manter por enquanto",
    "Next: switch to the new SideInstaller": "Próxima etapa: passe para o novo SideInstaller",
    "Open the new SideInstaller. Both copies are on your Home Screen now: the new one is on its last page, or in the App Library.":
        "Abra o novo SideInstaller. As duas cópias estão na Tela de Início agora: a nova está na última página, ou na Biblioteca de Apps.",
    "Re-sign SideInstaller": "Assinar o SideInstaller de novo",
    "Re-sign again": "Assinar de novo",
    "Re-signing SideInstaller": "Assinando o SideInstaller de novo",
    "Remove the old copy": "Remover a cópia antiga",
    "SideInstaller needs a pairing file to remove the old copy. Import one, or delete the old copy from the Home Screen.":
        "O SideInstaller precisa de um arquivo de pareamento para remover a cópia antiga. Importe um, ou apague a cópia antiga pela Tela de Início.",
    "SideInstaller stops opening in %d days": "O SideInstaller deixa de abrir em %d dias",
    "SideInstaller stops opening tomorrow": "O SideInstaller deixa de abrir amanhã",
    "Switch to the new SideInstaller": "Passar para o novo SideInstaller",
    "The SideInstaller signed with “%@” is installed beside this one. Open it: it's on your Home Screen's last page, or in the App Library, and offers to remove this copy.":
        "O SideInstaller assinado com “%@” está instalado ao lado deste. Abra-o: ele está na última página da Tela de Início, ou na Biblioteca de Apps, e oferece remover esta cópia.",
    "This is your new SideInstaller": "Este é o seu novo SideInstaller",
    "Sign it with your certificate": "Assinar com seu certificado",
    "Unpack the new version": "Descompactar a nova versão",
    "It already has your certificate and pairing file, and offers to remove this copy.":
        "Ele já tem seu certificado e seu arquivo de pareamento, e oferece remover esta cópia.",
    "It's signed with “%@” until %@, and has your certificate and pairing file. The old copy can go: removing it deletes its data too.":
        "Ele está assinado com “%@” até %@, e tem seu certificado e seu arquivo de pareamento. A cópia antiga pode sair: removê-la apaga os dados dela também.",
    // Certificates › Import Certificate (a .p12 from another device)
    "Exported this Apple ID's certificate on another iPhone or iPad? Import the .p12 file and SideInstaller signs with it here too, so on a free Apple ID neither device has to revoke the other's.":
        "Exportou o certificado deste Apple ID em outro iPhone ou iPad? Importe o arquivo .p12 e o SideInstaller também assina com ele aqui, então com um Apple ID gratuito nenhum dos dois dispositivos precisa revogar o do outro.",
    "The password chosen when the certificate was exported. Leave it empty if there was none.":
        "A senha escolhida quando o certificado foi exportado. Deixe o campo vazio se não havia nenhuma.",
    "That certificate isn't one of this Apple ID's: it has been revoked, or it belongs to another Apple ID. Nothing was changed.":
        "Esse certificado não é deste Apple ID: ele foi revogado ou pertence a outro Apple ID. Nada foi alterado.",
    "That file couldn't be opened: the password is wrong, or it isn't a .p12 certificate. Nothing was changed.":
        "Esse arquivo não pôde ser aberto: a senha está errada ou ele não é um certificado .p12. Nada foi alterado.",
    "Choose File": "Escolher arquivo",
    "Check for loopback even without a VPN": "Verificar se o loopback funciona mesmo sem VPN",
    "Traffic goes through your local network. Enable this only on a network you control. Networks with the same interface and subnet share this setting.": "O tráfego passa pela sua rede local. Ative esta opção apenas em uma rede que você controla. Redes com a mesma interface e a mesma sub-rede compartilham este ajuste.",
    "Pause to switch VPNs":
        "Pausar para trocar de VPN",
    "Switch to your VPN":
        "Mude para a sua VPN",
    "SideInstaller has what it needs from this iPhone for now. Next it signs in to Apple, downloads the app and has Apple sign it.":
        "O SideInstaller já tem o que precisa deste iPhone por enquanto. Agora ele entra na Apple, baixa o app e pede à Apple que o assine.",
    "Turn on the VPN you reach Apple with. iOS turns Loopback off by itself.":
        "Ative a VPN com que você alcança a Apple. O iOS desativa o Loopback sozinho.",
    "Come back here and tap Continue.": "Volte aqui e toque em Continuar.",
    "Come back here and tap Continue. SideInstaller asks for Loopback again when it's time to install.":
        "Volte aqui e toque em Continuar. O SideInstaller pede o Loopback de novo na hora de instalar.",
    "Turn on your own VPN, then open SideInstaller and tap Continue.":
        "Ative a sua VPN, depois abra o SideInstaller e toque em Continuar.",

    // MARK: - Settings › Anisette Server › Client config

    "That isn't an anisette client config. SideStore, siboot and SideInstaller export one as a .json file.":
        "Isso não é uma configuração de cliente anisette. O SideStore, o siboot e o SideInstaller exportam uma como arquivo .json.",
    "no anisette servers configured": "nenhum servidor anisette configurado",
    "The anisette server didn't say: %@": "O servidor anisette não informou: %@",
    "Client": "Cliente",
    "Client info": "Informações do cliente",
    "User agent": "User agent",
    "Device ID": "ID do dispositivo",
    "Made by SideInstaller": "Criado pelo SideInstaller",
    "Local user ID": "ID do usuário local",
    "Serial number": "Número de série",
    "Not sent": "Não enviado",
    "The server's": "O do servidor",
    "Routing info": "Informações de roteamento",
    "Locale and Xcode": "Idioma e Xcode",
    "Locale": "Idioma",
    "Time zone": "Fuso horário",
    "Xcode version": "Versão do Xcode",
    "Client config": "Configuração do cliente",
    "Reset the client config?": "Redefinir a configuração do cliente?",
    "SideInstaller goes back to its own values.": "O SideInstaller volta aos próprios valores.",
    "Use the server's": "Usar a do servidor",
    "What SideInstaller tells Apple about the device it signs in from. An empty field is SideInstaller's own value; with others, Apple may refuse the sign-in. The file is the one SideStore and siboot use.":
        "O que o SideInstaller diz à Apple sobre o dispositivo de onde faz login. Um campo vazio é o valor do SideInstaller; com outros, a Apple pode recusar o login. O arquivo é o mesmo que o SideStore e o siboot usam.",
    "Apple refuses “<macOS;…>”. Write “<Mac OS X;…>”.":
        "A Apple recusa “<macOS;…>”. Escreva “<Mac OS X;…>”.",
    "Discard changes": "Descartar alterações",
    "The client config can't be changed while an app is being installed or refreshed.":
        "A configuração do cliente não pode ser alterada enquanto um app é instalado ou renovado.",
    "%@ can't be that: only plain letters, digits and signs, on one line.":
        "%@ não pode ser isso: só letras simples, números e sinais, em uma linha.",
    "Saved. Apple takes this for another device, so SideInstaller signs in again and may ask you for a code.":
        "Salvo. Para a Apple, isso é outro dispositivo, então o SideInstaller faz login de novo e pode pedir um código.",
    "Saved.": "Salvo.",
    "That's what %@ says. Save to use it.": "É o que %@ diz. Salve para usar.",
    "Read %@. Save to use it.": "%@ foi lido. Salve para usar.",

    // MARK: - Developer portal

    "Deleting %d of %d": "Apagando %d de %d",
    "Apple kept %d of %d: %@": "A Apple manteve %d de %d: %@",
    "Saved. %@ gets its app groups once it's signed and installed again.":
        "Salvo. %@ terá os grupos de apps quando for assinado e instalado de novo.",
    "Apple sent no provisioning profile.": "A Apple não enviou nenhum perfil de provisionamento.",
    "Developer portal": "Portal do desenvolvedor",
    "Load": "Carregar",
    "Refused": "Recusado",
    "App IDs": "App IDs",
    "Provisioning profiles": "Perfis de provisionamento",
    "App groups": "Grupos de apps",
    "Devices": "Dispositivos",
    "Search by name or identifier": "Buscar por nome ou identificador",
    "Apple refused this list: %@": "A Apple recusou esta lista: %@",
    "Delete all": "Apagar todos",
    "Each app signed for your team has one, by its bundle ID.":
        "Cada app assinado para a sua equipe tem um, pelo identificador do pacote.",
    "A free Apple ID gets 10 in 7 days, and each expires after 7 days.":
        "Um Apple ID gratuito tem 10 a cada 7 dias, e cada um expira em 7 dias.",
    "%d left now.": "Restam %d.",
    "What lets an app run on your team's devices. SideInstaller gets the one an app needs as it installs or refreshes it.":
        "O que permite que um app funcione nos dispositivos da sua equipe. O SideInstaller obtém o que um app precisa ao instalá-lo ou renová-lo.",
    "Apps in the same group share files. Which ones an app may use is set on its App ID.":
        "Apps do mesmo grupo compartilham arquivos. Quais um app pode usar é definido no App ID dele.",
    "Apps signed for your team run on these.": "Os apps assinados para a sua equipe funcionam nestes.",
    "Register an App ID": "Registrar um App ID",
    "Add an app group": "Adicionar um grupo de apps",
    "Register a device": "Registrar um dispositivo",
    "Nothing here yet.": "Nada aqui ainda.",
    "Save the file": "Salvar o arquivo",
    "Copy the identifier": "Copiar o identificador",
    "Disabled": "Desativado",
    "Copy the UDID": "Copiar o UDID",
    "Options": "Opções",
    "Delete this App ID?": "Apagar este App ID?",
    "Delete this profile?": "Apagar este perfil?",
    "Delete all %d profiles?": "Apagar todos os %d perfis?",
    "Delete this app group?": "Apagar este grupo de apps?",
    "Remove this device?": "Remover este dispositivo?",
    "Its provisioning profiles go with it.": "Os perfis de provisionamento dele vão junto.",
    "It doesn't give back one of your 10: “%@” stays taken until %@, and an app that uses it can't be refreshed until then.":
        "Isso não devolve um dos seus 10: “%@” continua ocupado até %@, e até lá um app que o usa não pode ser renovado.",
    "“%@” goes from Apple's portal. Installed apps keep opening until they expire.":
        "“%@” sai do portal da Apple. Os apps instalados continuam abrindo até expirarem.",
    "Those made by hand too. Installed apps keep opening until they expire, and Apple makes a new profile at the next install or refresh.":
        "Inclusive os criados à mão. Os apps instalados continuam abrindo até expirarem, e a Apple cria um novo perfil na próxima instalação ou renovação.",
    "Apps that share files through “%@” can't once they're signed again.":
        "Os apps que compartilham arquivos por “%@” não poderão mais fazer isso quando forem assinados de novo.",
    "Profiles made for “%@” stop counting for it. Apple may keep it in the list as disabled, and on a paid team it still takes its place this membership year.":
        "Os perfis criados para “%@” deixam de valer para ele. A Apple pode mantê-lo na lista como desativado e, em uma equipe paga, ele ainda ocupa a vaga neste ano de assinatura.",
    "Kind": "Tipo",
    "iPhone, iPad or Apple Watch": "iPhone, iPad ou Apple Watch",
    "The bundle ID the app is signed with.": "O identificador do pacote com que o app é assinado.",
    "The identifier apps use for the group. It starts with “group.”.":
        "O identificador que os apps usam para o grupo. Começa com “group.”.",
    "The device's UDID, as a computer shows it in Finder or iTunes.":
        "O UDID do dispositivo, como um computador mostra no Finder ou no iTunes.",
    "A bundle ID looks like com.example.app: letters, digits, dots and hyphens.":
        "Um identificador de pacote é assim: com.example.app, com letras, números, pontos e hifens.",
    "An app group's identifier starts with “group.”, like group.com.example.app.":
        "O identificador de um grupo de apps começa com “group.”, como group.com.example.app.",
    "That isn't a UDID: 40 letters and digits, or 8, a hyphen and 16.":
        "Isso não é um UDID: 40 letras e números, ou 8, um hífen e 16.",
    "Bundle ID": "Identificador do pacote",
    "Expires": "Expira",
    "Save profile": "Salvar perfil",
    "None on.": "Nenhum ativado.",
    "Add capabilities": "Adicionar recursos",
    "It has app groups on. Apple tells which only in its profile.":
        "Ele tem grupos de apps ativados. A Apple só diz quais no perfil dele.",
    "Read its app groups": "Ler os grupos de apps dele",
    "Your team's app groups aren't loaded.": "Os grupos de apps da sua equipe não estão carregados.",
    "Your team has no app groups yet. Add one under App groups.":
        "Sua equipe ainda não tem grupos de apps. Adicione um em Grupos de apps.",
    "Saving puts these in place of the ones it has.": "Ao salvar, estes substituem os que ele tem.",

    // MARK: - Client config and the daily refresh

    "You set the client config by hand, and Apple may not take it. Reset it in Settings › Anisette Server › Client config.":
        "Você definiu a configuração do cliente à mão, e a Apple pode não aceitá-la. Redefina em Ajustes › Servidor Anisette › Configuração do cliente.",
    "Refresh every day": "Renovar todos os dias",
    "In the Shortcuts app, make a new shortcut.": "No app Atalhos, crie um novo atalho.",
    "Add “Set VPN”, and have it connect to Loopback.":
        "Adicione “Definir VPN” e faça com que se conecte ao Loopback.",
    "Add SideInstaller's “Refresh All Apps”, then “Show Notification” with its result.":
        "Adicione “Refresh All Apps” do SideInstaller e depois “Mostrar Notificação” com o resultado.",
    "Under Automation, add “Time of Day”: Daily and Run Immediately. Then pick the shortcut.":
        "Em Automação, adicione “Hora do Dia”: Diariamente e Executar Imediatamente. Depois escolha o atalho.",
    "Open Shortcuts": "Abrir o Atalhos",

    // MARK: - JIT in LiveContainer, and from Shortcuts

    "LiveContainer doesn't have %@ any more, or hides or locks it. Load the apps again.":
        "O LiveContainer não tem mais %@, ou o oculta ou bloqueia. Carregue os apps de novo.",
    "%@ isn't on this iPhone, or isn't signed so that a debugger can attach to it.":
        "%@ não está neste iPhone, ou não está assinado de forma que um depurador possa se conectar a ele.",
    "%@ quit before JIT was on.": "%@ fechou antes de o JIT ficar ativo.",
    "JIT is on for %@ already. Quit it, then try again.":
        "O JIT já está ativo para %@. Feche-o e tente de novo.",
    "JIT is being turned on for another app. Try again when it's done.":
        "O JIT está sendo ativado para outro app. Tente de novo quando terminar.",
    "In LiveContainer": "No LiveContainer",
    "LiveContainer's apps couldn't be read: %@": "Não foi possível ler os apps do LiveContainer: %@",
    "No apps to list. Hidden and locked apps, and those LiveContainer shares with its copies, aren't shown.":
        "Nenhum app para mostrar. Apps ocultos e bloqueados, e os que o LiveContainer compartilha com as cópias dele, não aparecem.",
    "Each opens straight in LiveContainer, with JIT on.":
        "Cada um abre direto no LiveContainer, com o JIT ativo.",

    // MARK: - My apps and Settings

    "Refresh them every day with Shortcuts": "Renove-os todos os dias com o Atalhos",
    "Set by hand": "Definida à mão",

    // MARK: - Sources: beta builds and screenshots

    "This is a build from before a release, so it may be unstable. It's installed over the copy on this iPhone, which keeps its data.":
        "Esta é uma compilação anterior a uma versão, então pode ser instável. Ela é instalada sobre a cópia neste iPhone, que mantém os dados.",
    "Beta builds": "Versões beta",
    "Builds from before a release. They may be unstable.":
        "Compilações anteriores a uma versão. Podem ser instáveis.",
    "Screenshots": "Capturas de tela",

    // MARK: - App IDs: taking over a free one, and one for each extension

    "Use one that's free": "Usar um que está livre",
    "Or use one that's free": "Ou use um que está livre",
    "These App IDs belong to apps that are gone. The app you pick one for is installed under its bundle ID, and its updates and refreshes keep it.":
        "Estes App IDs são de apps que não existem mais. O app para o qual você escolher um é instalado com o identificador do pacote dele, e as atualizações e renovações o mantêm.",
    "Its extensions get an App ID each, so signing registers %d. Each counts for 7 days.":
        "Cada extensão recebe um App ID, então a assinatura registra %d. Cada um conta por 7 dias.",
    "An App ID for each extension": "Um App ID para cada extensão",
    "An App ID for its extension takes one more of yours. Only for an app that's refused without it.":
        "Um App ID para a extensão dele usa mais um dos seus. Só para um app recusado sem ele.",
    "An App ID for each extension takes %d more of yours. Only for an app that's refused without them.":
        "Um App ID para cada extensão usa mais %d dos seus. Só para um app recusado sem eles.",
    "Used by %@": "Usado por %@",
    "Free: no app uses it": "Livre: nenhum app usa",
    "Used by": "Usado por",
    "No app on this iPhone": "Nenhum app neste iPhone",
    "%@ has an extension signed with the app's own profile, and it was refused that way.":
        "%@ tem uma extensão assinada com o perfil do próprio app e foi recusado assim.",
    "%@ has %d extensions signed with the app's own profile, and it was refused that way.":
        "%@ tem %d extensões assinadas com o perfil do próprio app e foi recusado assim.",
    "Its extensions were refused": "As extensões dele foram recusadas",
    "With an App ID of its own it may work: that takes one more of your App IDs. Or leave it out under Customize.":
        "Com um App ID próprio talvez ela funcione: isso usa mais um dos seus App IDs. Ou deixe-a de fora em Personalizar.",
    "With an App ID each they may work: that takes %d more of your App IDs. Or leave extensions out under Customize.":
        "Com um App ID para cada uma talvez elas funcionem: isso usa mais %d dos seus App IDs. Ou deixe extensões de fora em Personalizar.",
    "Give each an App ID": "Dar um App ID a cada uma",

    // MARK: - Deleting an app, signing it again and updating all

    "An install is already running. Wait for it to finish, then update.":
        "Já há uma instalação em andamento. Espere terminar e depois atualize.",
    "An install is already running. Wait for it to finish, then delete the app.":
        "Já há uma instalação em andamento. Espere terminar e depois apague o app.",
    "Nothing was updated.": "Nada foi atualizado.",
    "Downloading %@": "Baixando %@",
    "Updating %@": "Atualizando %@",
    "Updated %d of %d apps.": "%d de %d apps atualizados.",
    "Updated %@.": "%@: atualizado.",
    "The app and its data are deleted from this iPhone.":
        "O app e os dados dele são apagados deste iPhone.",
    "Your apps are being refreshed. Wait for that to finish, then try again.":
        "Seus apps estão sendo renovados. Espere terminar e tente de novo.",
    "What the source has for %@ isn't an IPA.": "O que a fonte tem para %@ não é um IPA.",
    "The source has another app there now (%@).": "A fonte tem outro app ali agora (%@).",
    "SideInstaller doesn't have its IPA any more.": "O SideInstaller não tem mais o IPA dele.",
    "Update %@?": "Atualizar %@?",
    "Update %d apps?": "Atualizar %d apps?",
    "Update all": "Atualizar todos",
    "They're downloaded from their sources, signed and installed over the copies on this iPhone, which keep their data.":
        "Eles são baixados das fontes, assinados e instalados por cima das cópias deste iPhone, que mantêm os dados.",

    // MARK: - Apple Watch

    "Tap Trust on your Apple Watch": "Toque em Confiar no seu Apple Watch",
    "Installing on your Apple Watch": "Instalando no seu Apple Watch",
    "Not on the Watch yet": "Ainda não está no Watch",
    "Your Apple Watch asks whether to trust SideInstaller, this one time. Keep it unlocked and close to your iPhone.":
        "Seu Apple Watch pergunta, só desta vez, se deve confiar no SideInstaller. Deixe-o desbloqueado e perto do iPhone.",
    "Skip the Apple Watch app": "Pular o app para Apple Watch",
    "Install on Apple Watch": "Instalar no Apple Watch",
    "Its Apple Watch app goes to the Watch paired with this iPhone, and needs App IDs of its own.":
        "O app dele para Apple Watch vai para o Watch pareado com este iPhone e precisa de App IDs próprios.",
    "Install its Apple Watch app": "Instalar o app dele para Apple Watch",
    "Its Apple Watch app was left out: no paired Apple Watch was found.":
        "O app dele para Apple Watch ficou de fora: nenhum Apple Watch pareado foi encontrado.",
    "Its Apple Watch app doesn't run on this Watch.":
        "O app dele para Apple Watch não funciona neste Watch.",
    "Its Apple Watch app wasn't installed. Unlock the Watch, keep it close and refresh the app to try again.":
        "O app dele para Apple Watch não foi instalado. Desbloqueie o Watch, deixe-o por perto e renove o app para tentar de novo.",
    "Its Apple Watch app wasn't refreshed: %@": "O app dele para Apple Watch não foi renovado: %@",

    // MARK: - Apple TV

    "That Apple TV isn't paired any more.": "Esse Apple TV não está mais pareado.",
    "Join Wi-Fi first: the Apple TV has to be on the same network as this iPhone.":
        "Conecte-se primeiro ao Wi-Fi: o Apple TV precisa estar na mesma rede que este iPhone.",
    "Connecting to %@": "Conectando a %@",
    "%@ no longer accepts SideInstaller's pairing. Pair it again.":
        "%@ não aceita mais o pareamento do SideInstaller. Pareie de novo.",
    "%@ doesn't answer. Turn it on, on the same Wi-Fi as this iPhone, then try again.":
        "%@ não responde. Ligue-o, no mesmo Wi-Fi que este iPhone, e tente de novo.",
    "Looking for an Apple TV": "Procurando um Apple TV",
    "SideInstaller found no Apple TV that's ready to pair. On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices and stay on that page, then try again. If it's open already, check that Local Network is on for SideInstaller in this iPhone's Settings.":
        "O SideInstaller não encontrou nenhum Apple TV pronto para parear. No Apple TV, abra Ajustes › Controles e Dispositivos › App Remote e Dispositivos, fique nessa página e tente de novo. Se ela já estiver aberta, veja se Rede Local está ativada para o SideInstaller nos Ajustes deste iPhone.",
    "Paired with %@, but it doesn't answer yet. Try to install an app in a moment.":
        "Pareado com %@, mas ele ainda não responde. Tente instalar um app daqui a pouco.",
    "The Apple TV wants a pause after so many tries. Pair again in %d seconds.":
        "O Apple TV quer uma pausa depois de tantas tentativas. Pareie de novo em %d segundos.",
    "The Apple TV didn't finish pairing. Open its Remote App and Devices page again, then try again.":
        "O Apple TV não concluiu o pareamento. Abra de novo a página App Remote e Dispositivos dele e tente outra vez.",
    "That wasn't the code. Open the Remote App and Devices page on the Apple TV again, then try again.":
        "O código não era esse. Abra de novo a página App Remote e Dispositivos no Apple TV e tente outra vez.",
    "Paired with %@.": "Pareado com %@.",
    "Turn on Developer Mode there too: Settings › Privacy & Security › Developer Mode.":
        "Ative também lá o Modo de Desenvolvedor: Ajustes › Privacidade e Segurança › Modo de Desenvolvedor.",
    "Signing %@": "Assinando %@",
    "This Apple TV already has three apps signed with a free Apple ID, the most tvOS allows, counting expired ones. Delete one of them, then try again.":
        "Este Apple TV já tem três apps assinados com um Apple ID gratuito, o máximo que o tvOS permite, contando os expirados. Apague um deles e tente de novo.",
    "%@ isn't an Apple TV app.": "%@ não é um app para Apple TV.",
    "SideInstaller can't read that IPA any more. Import it again.":
        "O SideInstaller não consegue mais ler esse IPA. Importe-o de novo.",
    "%@ needs tvOS %@ or later, and this Apple TV runs tvOS %@.":
        "%@ precisa do tvOS %@ ou mais recente, e este Apple TV tem o tvOS %@.",
    "Signing in to Apple": "Entrando na Apple",
    "%@ is on %@.": "%@ está em %@.",
    "%@ has to be signed again this time, and SideInstaller doesn't have the IPA it was installed from. Import it and install it again.":
        "Desta vez %@ precisa ser assinado de novo, e o SideInstaller não tem o IPA de onde ele foi instalado. Importe-o e instale de novo.",
    "SideInstaller hasn't installed an app on an Apple TV yet, so there's nothing to refresh.":
        "O SideInstaller ainda não instalou nenhum app em um Apple TV, então não há nada para renovar.",
    "Deleting %@": "Apagando %@",
    "Forget %@?": "Esquecer %@?",
    "Forget": "Esquecer",
    "To install apps there again, pair it again.":
        "Para instalar apps lá de novo, pareie outra vez.",
    "SideInstaller can't refresh its apps any more: each stops opening once its days run out.":
        "O SideInstaller não pode mais renovar os apps dele: cada um para de abrir quando os dias acabam.",
    "Stopping after this step": "Vai parar depois desta etapa",
    "That wasn't the code. Type the new one the Apple TV shows.":
        "O código não era esse. Digite o novo que o Apple TV mostra.",
    "Type the code the Apple TV shows.": "Digite o código que o Apple TV mostra.",
    "Code": "Código",
    "Pair": "Parear",
    "Which Apple TV?": "Qual Apple TV?",
    "Pair another Apple TV": "Parear outro Apple TV",
    "Pair your Apple TV": "Pareie seu Apple TV",
    "Connect the Apple TV and this iPhone to the same network.":
        "Conecte o Apple TV e este iPhone à mesma rede.",
    "On the Apple TV, open Settings › Remotes and Devices › Remote App and Devices, and stay on that page.":
        "No Apple TV, abra Ajustes › Controles e Dispositivos › App Remote e Dispositivos e fique nessa página.",
    "Tap Pair here, then type the code the Apple TV shows.":
        "Toque em Parear aqui e digite o código que o Apple TV mostra.",
    "Apps made for Apple TV are signed with your Apple ID, as on this iPhone, and last 7 days on a free one.":
        "Apps feitos para Apple TV são assinados com seu Apple ID, como neste iPhone, e duram 7 dias com um gratuito.",
    "SideInstaller hasn't put an app there yet.":
        "O SideInstaller ainda não colocou nenhum app lá.",
    "Install an app": "Instalar um app",
    "Install on %@": "Instalar em %@",
    "Only apps made for Apple TV (tvOS) run there. They use your Apple ID's App IDs, too.":
        "Só apps feitos para Apple TV (tvOS) funcionam lá. Eles também usam os App IDs do seu Apple ID.",
    "Installed on": "Instalado em",
    "Sign again": "Assinar de novo",
    "Delete app": "Apagar app",
    "Delete %@?": "Apagar %@?",
    "The app and its data are deleted from the Apple TV.":
        "O app e os dados dele são apagados do Apple TV.",
    "On Apple TV": "No Apple TV",
    "Minimum tvOS": "tvOS mínimo",
    "SideInstaller is busy with your Apple TV. Wait for it to finish, then try again.":
        "O SideInstaller está ocupado com seu Apple TV. Espere terminar e tente de novo.",
    "Apple wouldn't register the Apple TV (%@).": "A Apple não registrou o Apple TV (%@).",
    "%@ is an Apple TV app. Install it from Tools › Apple TV.":
        "%@ é um app para Apple TV. Instale-o em Ferramentas › Apple TV.",

    // MARK: - LiveContainer: its copies, and installing into it

    "It takes no App ID there, and isn't one of a free Apple ID's 3 apps.":
        "Lá ele não usa nenhum App ID nem conta como um dos 3 apps de um Apple ID gratuito.",
    "Install as": "Instalar como",
    "LiveContainer2 and 3 open the apps you convert to shared apps in LiveContainer, so two of those can be open at once. Install LiveContainer itself first. Each copy counts as one of the three apps a free Apple ID allows.":
        "O LiveContainer2 e o 3 abrem os apps que você converte em apps compartilhados no LiveContainer, então dois deles podem ficar abertos ao mesmo tempo. Instale antes o próprio LiveContainer. Cada cópia conta como um dos três apps que um Apple ID gratuito permite.",
    "Install LiveContainer with this Apple ID first: its copies share its apps.":
        "Instale antes o LiveContainer com este Apple ID: as cópias compartilham os apps dele.",
    "SideInstaller makes copies of LiveContainer with an Apple ID only. Pick yours under Settings › Signing.":
        "O SideInstaller só faz cópias do LiveContainer com um Apple ID. Escolha o seu em Ajustes › Assinatura.",
    "Opening LiveContainer": "Abrindo o LiveContainer",
    "LiveContainer has %@ and installs it now.":
        "O LiveContainer está com %@ e já está instalando.",
    "Waiting for LiveContainer to ask for %@": "Esperando o LiveContainer pedir %@",
    "LiveContainer is getting %@": "O LiveContainer está recebendo %@",
    "LiveContainer stopped reading the app. Try again.":
        "O LiveContainer parou de ler o app. Tente de novo.",
    "LiveContainer didn't ask for the app. Open it, close what runs in it, then try again.":
        "O LiveContainer não pediu o app. Abra-o, feche o que estiver aberto nele e tente de novo.",

    // MARK: - Links that add a source

    "Add this source?": "Adicionar esta fonte?",
    "Its apps, their updates and its news show under Sources. Only add a source you trust: anyone can publish one.":
        "Os apps, as atualizações e as novidades dela aparecem em Fontes. Adicione só uma fonte em que você confia: qualquer pessoa pode publicar uma.",
    "That link has no source in it. It needs ?url= followed by the https:// address of the source.":
        "Esse link não tem nenhuma fonte. Ele precisa de ?url= seguido do endereço https:// da fonte.",
    "That link names no app. It needs ?app= followed by the app's bundle ID.":
        "Esse link não indica nenhum app. Ele precisa de ?app= seguido do identificador do pacote do app.",

    // MARK: - Sources: news, and their links in and out

    "There's no source link in it.": "Não há nenhum link de fonte nisso.",
    "Added %d sources.": "%d fontes adicionadas.",
    "Added 1 source.": "1 fonte adicionada.",
    "You already had %d of them.": "Você já tinha %d delas.",
    "You already had 1 of them.": "Você já tinha 1 delas.",
    "%d more": "mais %d",
    "Not added: %@": "Não adicionadas: %@",
    "News": "Novidades",
    "Show all %d": "Mostrar todas as %d",
    "Copy the links": "Copiar os links",
    "Save as a file": "Salvar como arquivo",
    "Import sources": "Importar fontes",
    "Copy a link that adds it": "Copiar um link que a adiciona",
    "Read this source": "Ler esta fonte",
    "Show its news": "Mostrar as novidades dela",
    "Paste the links of sources, one under the other, or choose a file with them.":
        "Cole os links das fontes, um embaixo do outro, ou escolha um arquivo com eles.",
    "Choose a file": "Escolher um arquivo",
    "Show %@": "Mostrar %@",
    "Read more": "Ler mais",

    // MARK: - JIT: own scripts and Home Screen icons

    "%@ stopped: %@": "%@ parou: %@",
    "In Settings, tap Profile Downloaded, then Install. After that, the icon for %@ is on the Home Screen.":
        "Em Ajustes, toque em Perfil Baixado e depois em Instalar. O ícone de %@ vai aparecer na Tela de Início.",
    "Safari didn't take the profile. Try again, and tap Allow when Safari asks.":
        "O Safari não recebeu o perfil. Tente de novo e toque em Permitir quando o Safari perguntar.",
    "LiveContainer's script": "Script do LiveContainer",
    "%@ isn't a script SideInstaller can keep: a .js file up to 512 KB.":
        "%@ não é um script que o SideInstaller possa guardar: precisa ser um arquivo .js de até 512 KB.",
    "%@ isn't a script that can run: %@": "%@ não é um script que possa ser executado: %@",
    "Add to the Home Screen": "Adicionar à Tela de Início",
    "Open Safari": "Abrir o Safari",
    "An icon that opens %@ with JIT, through SideInstaller. Safari asks about a profile: tap Allow, then Done. Then, in Settings, tap Profile Downloaded and Install.":
        "Um ícone que abre %@ com JIT, pelo SideInstaller. O Safari pergunta sobre um perfil: toque em Permitir e depois em OK. Então, em Ajustes, toque em Perfil Baixado e Instalar.",
    "Remove %@?": "Remover %@?",
    "Apps that use it go back to Auto.": "Os apps que o usam voltam para Auto.",
    "Home Screen icon": "Ícone na Tela de Início",
    "Your own scripts": "Seus próprios scripts",
    "JIT scripts made for StikDebug (.js). Pick one in the menu under an app's name.":
        "Scripts de JIT feitos para o StikDebug (.js). Escolha um no menu embaixo do nome de um app.",
    "Import a script": "Importar um script",
    "With JIT on, as soon as this iPhone's debugger is ready.":
        "Com o JIT ativado, assim que o depurador deste iPhone estiver pronto.",

    // MARK: - Mobile Data Mode with Clash Mi

    "No Wi-Fi around? With the free app Clash Mi in place of WireGuard it works on mobile data too: SideInstaller's Settings show how, under Backup connection.":
        "Sem Wi-Fi por perto? Com o app gratuito Clash Mi no lugar do WireGuard, também funciona com dados celulares: os Ajustes do SideInstaller mostram como, em Conexão de reserva.",
    "Use mobile data": "Usar dados celulares",
    "On mobile data": "Em dados celulares",
    "On mobile data, SideInstaller connects with Mobile Data Mode, which needs a VPN that keeps going in Airplane Mode. WireGuard pauses then; the free app Clash Mi doesn't.":
        "Com dados celulares, o SideInstaller se conecta pelo Modo Dados Celulares, que precisa de uma VPN que continue ativa no Modo Avião. Nessa hora o WireGuard pausa; o app gratuito Clash Mi, não.",
    "Get Clash Mi from the App Store.": "Baixe o Clash Mi na App Store.",
    "Tap Add to Clash Mi, then Add there.":
        "Toque em Adicionar ao Clash Mi e depois em Adicionar lá.",
    "In Clash Mi, pick the profile SideInstaller and connect. Then come back here.":
        "No Clash Mi, escolha o perfil SideInstaller e conecte. Depois volte aqui.",
    "Add to Clash Mi": "Adicionar ao Clash Mi",
    "Waiting for Clash Mi to add the profile…": "Esperando o Clash Mi adicionar o perfil…",
    "It works on Wi-Fi too. Unlike WireGuard's, this VPN carries all of this iPhone's traffic, which goes on as it is.":
        "Também funciona no Wi-Fi. Diferente da do WireGuard, por esta VPN passa todo o tráfego deste iPhone, que segue como está.",
    "Clash Mi has the profile. Pick SideInstaller in it and connect.":
        "O Clash Mi está com o perfil. Escolha SideInstaller nele e conecte.",
    "Clash Mi isn't installed on this iPhone.": "O Clash Mi não está instalado neste iPhone.",
    "Clash Mi didn't add the profile. Tap Add to Clash Mi, then Add there.":
        "O Clash Mi não adicionou o perfil. Toque em Adicionar ao Clash Mi e depois em Adicionar lá.",

    // MARK: - Proxy

    "Proxy": "Proxy",
    "The proxy can't be reached. Check its address and port.":
        "Não foi possível acessar o proxy. Confira o endereço e a porta.",
    "That isn't a proxy of this kind.": "Esse não é um proxy deste tipo.",
    "The proxy refused the user name or password.": "O proxy recusou o nome de usuário ou a senha.",
    "The proxy answers, but the internet can't be reached through it.":
        "O proxy responde, mas não dá para acessar a internet por ele.",
    "The proxy didn't answer in time.": "O proxy não respondeu a tempo.",
    "The proxy is connected.": "O proxy está conectado.",
    "The proxy is connected, but %@ doesn't answer through it.":
        "O proxy está conectado, mas %@ não responde por ele.",
    "Use the proxy": "Usar o proxy",
    "For a network that blocks Apple or GitHub. Signing in, the sources and downloads go through it; installing on this iPhone doesn't.":
        "Para uma rede que bloqueia a Apple ou o GitHub. O login, as fontes e os downloads passam por ele; a instalação neste iPhone, não.",
    "Address and port": "Endereço e porta",
    "User name, if it has one": "Nome de usuário, se houver",
    "Password (unchanged)": "Senha (sem mudança)",
    "Password, if it has one": "Senha, se houver",
    "Connect": "Conectar",
    "Connecting…": "Conectando…",
    "Type its address and port, such as proxy.example.com:8080.":
        "Digite o endereço e a porta, por exemplo proxy.example.com:8080.",
    "Remove the proxy": "Remover o proxy",

    // MARK: - About

    "Where taking over App IDs, Apple TV, the Apple Watch and more come from. By barismd, MIT.":
        "É daqui que vêm a reutilização de App IDs, o Apple TV, o Apple Watch e mais. De barismd, MIT.",
    "How an app gets to the Apple Watch through the iPhone. By AdminZachary, MIT.":
        "Como um app chega ao Apple Watch passando pelo iPhone. De AdminZachary, MIT.",

    // MARK: - Certificates iOS refuses, and SideInstaller updating itself

    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. Under Tools › Certificates, revoke the one SideInstaller signs with, then try again: it gets a new one.":
        "O iOS diz que o certificado que assinou este app não é mais válido: foi revogado ou expirou. Em Ferramentas › Certificados, revogue aquele com que o SideInstaller assina e tente de novo: ele obtém um novo.",
    "iOS says your certificate “%@” is no longer valid: it was revoked or has run out. Import another one under Settings › Signing, or pick your Apple ID there.":
        "O iOS diz que seu certificado “%@” não é mais válido: foi revogado ou expirou. Importe outro em Ajustes › Assinatura, ou escolha seu Apple ID lá.",
    "This app's provisioning profile is banned (0xe8008024), so the device won't install it. Signing it again probably won't help: sign in with another Apple ID.":
        "O perfil de provisionamento deste app foi banido (0xe8008024), então o dispositivo não o instala. Assinar de novo provavelmente não vai adiantar: entre com outro Apple ID.",
    "Your provisioning profile “%@” is banned (0xe8008024), so iOS won't install apps signed with it. Import another certificate and profile under Settings › Signing, or pick your Apple ID there.":
        "Seu perfil de provisionamento “%@” foi banido (0xe8008024), então o iOS não instala apps assinados com ele. Importe outro certificado e perfil em Ajustes › Assinatura, ou escolha seu Apple ID lá.",
    "iOS refused your certificate":
        "O iOS recusou seu certificado",
    "iOS says the certificate this app was signed with is no longer valid: it was revoked or has run out. If this iPhone's date is wrong, set it right and tap Install again. Otherwise revoke the certificate: SideInstaller gets a new one and the install continues. It can't be undone.":
        "O iOS diz que o certificado que assinou este app não é mais válido: foi revogado ou expirou. Se a data deste iPhone estiver errada, acerte-a e toque em Instalar de novo. Caso contrário, revogue o certificado: o SideInstaller obtém um novo e a instalação continua. Isso não pode ser desfeito.",
    "SideInstaller closes when the new version is in place. That's iOS replacing it, not a crash: open it again from the Home Screen.":
        "O SideInstaller fecha quando a nova versão está no lugar. É o iOS substituindo o app, não uma falha: abra-o de novo pela Tela de Início.",
    "Open it again in a moment.":
        "Reabra-o em instantes.",
    "This is the new SideInstaller, version %@. iOS closed the old one to put it in place.":
        "Este é o novo SideInstaller, versão %@. O iOS fechou o antigo para colocá-lo no lugar.",
]

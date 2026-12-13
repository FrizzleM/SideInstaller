# SideInstaller Multi — experimental utilities

The multi-account refresh branch retains upstream SideInstaller features and adds
six Tools tiles: device monitor, battery diagnostics, DNS/HTTPS network
diagnostics, a static LAN web server, two-way browser file transfer (20 MB per
file), and a sandbox console. These are experimental and require an iPhone test.

The web server uses a random session URL and only shares a file explicitly
selected by the user. It stops when the page closes or the app is backgrounded.
HTTP is not encrypted; use trusted Wi-Fi, not public networks, and do not share
sensitive files. The console is a limited interpreter, not a Linux or root shell.
Battery health, cycles and exact temperature are not supplied by public APIs.

## Fresh installation without the original SideInstaller

Use a compatible, personally signed IPA. The upstream siboot project documents
installing a custom IPA from Files or a link using its supported terminal app
and Apple's developer signing. See https://github.com/FrizzleM/siboot and
https://sideinstaller.net/install.html for prerequisites. This fork does not
provide a signing certificate, jailbreak, or a separate bootstrap binary.
Use an eligible Apple developer account and follow Apple’s device authorization
requirements. Do not upload credentials or pairing files to GitHub.

Download the unsigned IPA from this fork's successful GitHub Actions build
artifact, then extract it in Files before selecting it in the installer.
The upstream workflow's dry_run option creates only an artifact and does not
publish or request third-party signing.

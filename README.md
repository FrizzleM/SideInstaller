<div align="center">

<img src="app-icon.png" alt="SideInstaller" width="120" />

# SideInstaller

**Install SideStore and LiveContainer directly on your iPhone. No PC required.**

[![Install](https://img.shields.io/badge/Install-SideInstaller-2ea44f?style=for-the-badge)](https://sideinstaller.net/)
[![Version](https://img.shields.io/badge/version-2.7.5-2669ed?style=for-the-badge)](CHANGELOG.md)
[![Platform](https://img.shields.io/badge/platform-iOS-lightgrey?style=for-the-badge&logo=apple)](#requirements)
[![License](https://img.shields.io/badge/license-Custom-orange?style=for-the-badge)](LICENSE.md)


</div>

---

> [!CAUTION]
> **Only install SideInstaller from the official source.**
>
> This project is open source, which means anyone can fork the code, insert a credential stealer that
> uploads your Apple ID and password to their own server, rebuild it, and redistribute it under the same
> name and icon. A malicious fork looks identical to the real app from the outside.
>
> The **only** builds I publish are:
> - **Website:** https://sideinstaller.net/
> - **Repository:** https://github.com/FrizzleM/SideInstaller
>
> Do not install SideInstaller from any other site, AltStore source, Telegram channel, Discord server,
> app repo, or mirror, no matter how official it looks. Redistributing my builds without explicit consent is also prohibited by
> the [license](LICENSE.md).
>
> There is a fake site called “sideinstaller.com”. This site is **not legit**, and is likely providing malware. Please make sure
> you only download from the **official sources** listed above.
---

## What it is

SideStore and LiveContainer are currently the best way to sideload on iOS. However, there's one big
problem: installing them requires a PC, which many people don't have. That's why I made SideInstaller,
a free and open-source iOS app that installs them directly on your iPhone, no PC required.

SideInstaller handles the entire setup process on-device. It takes care of the pairing, provisioning, and
installation steps that normally force you to plug into a computer and run desktop tools, all from a single
app running on the phone itself. Once it's done, you get a fully working SideStore and LiveContainer
setup ready to sideload your own apps.

The whole thing is built to be simple. There's no complicated configuration, no command line, and no need
to understand how any of the underlying machinery works. You just open the app, follow a few steps, and let
it do the rest. For anyone who's ever wanted to sideload but didn't own a Mac or PC, this removes the
biggest barrier to getting started.

And because it's open source, you don't have to take my word for any of it. The full code is available for
anyone to read, audit, or contribute to, so you can see exactly what's running on your device.

## Requirements

- An iPhone or iPad on iOS 27+ (iOS 17.4+ with a pairing file
  made on a computer; from iOS 26.4, a [remote pairing one](#ios-264-to-26x-a-remote-pairing-file))
- Wi-Fi
- [WireGuard](https://apps.apple.com/app/id1441195209), free on the App Store, for
  [Loopback](#loopback). Only a pairing file with a lockdown record, which a computer makes, connects
  without it
- Your Apple account credentials (not collected)


## How to use it

[siboot](https://github.com/FrizzleM/siboot) installs SideInstaller from the iPhone itself, signed
with your own Apple account: no computer and no certificate. It's one command in a-Shell mini (or
a-Shell), with Loopback on in WireGuard. You need iOS 27 or later, Wi-Fi and Developer Mode on.
An iPad on iPadOS 27 works the same way: read "iPad" wherever these steps say iPhone.
[sideinstaller.net](https://sideinstaller.net/install.html) shows the same steps.

1. **Get the apps.** Install [a-Shell mini](https://apps.apple.com/app/id1543537943) and
   [WireGuard](https://apps.apple.com/app/id1441195209), both free on the App Store. Full
   [a-Shell](https://apps.apple.com/app/id1473805438) works too. Add Loopback to WireGuard:
   download [Loopback.conf](https://sideinstaller.net/loopback), then in WireGuard tap **+** ›
   **Create from file or archive** and pick it.
2. **Turn on Developer Mode** in Settings › Privacy & Security › Developer Mode, then restart. Not
   there yet? On iOS 27 it appears once siboot is waiting to pair, so turn it on then. Before
   iOS 27, see [Legacy](#legacy-enterprise-certificates).
3. **Run siboot.** Turn on Loopback in WireGuard, then open a-Shell mini, paste this and press
   Return:

   ```sh
   curl -fsSL https://raw.githubusercontent.com/FrizzleM/siboot/main/ashell/install.sh | sh
   ```

   It installs siboot and opens its page in a-Shell. Tap **Allow** when a-Shell asks for the local
   network. Pick SideInstaller on the Install tab and tap **Install**. The first time, it pairs the
   iPhone with itself: tap **Start pairing** (a Picture in Picture keeps siboot running and shows
   the code), open **Settings › Privacy & Security › Developer Mode**, scroll to the bottom, tap
   **Pair with siboot**, and enter your passcode and the 6-digit code. Go back to a-Shell once
   Settings says it's paired (later runs use the saved pairing). Then enter your Apple account
   email, password and verification code. The first time, trust your Apple account in **Settings ›
   General › VPN & Device Management**. Keep a-Shell open while siboot works; later, just type
   `siboot` in it.

   **"Pair with siboot" isn't listed?** iOS shows it at the bottom of the Developer Mode page only
   while siboot is waiting to pair, so tap **Start pairing** first and keep its Picture in Picture
   open. It needs iOS or iPadOS 27, and a-Shell allowed on the local network. The same goes for
   "Pair with SideInstaller" inside the app.
4. **Open SideInstaller.** Log in with your Apple account and tap
   **Install SideStore** or **Install SideStore + LiveContainer**. Keep Loopback on: SideInstaller
   connects through it too.

### Couldn't connect to this iPhone?

How SideInstaller (2.7.0 or later) connects depends on the pairing file:

- **The iPhone paired with itself** (iOS 27), or the file is a remote pairing one: iOS takes the
  connection only through [Loopback](#loopback). Join Wi-Fi and turn it on.
- **The file has a lockdown record**, which a computer makes (iLoader's exported file has both
  records): SideInstaller connects by itself, with no VPN, over Wi-Fi or Personal Hotspot. If it says
  it couldn't, try the other of the two, then Loopback.

### Sign-in stops at error -29004

"Auth error -29004", "possible environment mismatch", is Apple turning down the made-up Mac the
sign-in comes from (the anisette identity) before it looks at your Apple account or password. Your
account is fine. Since about 20 December 2026 Apple refuses most new identities made without a serial
number, and never takes one it has refused.

SideInstaller 2.7.3 and later give each new identity a serial number. **With 2.7.2 you can do that by
hand**: go to Settings › Anisette Server › Client config, enter `C02000010000` as the serial number, save,
and sign in again. Apple asks for a verification code once more.

Without it, 2.7.1 and 2.7.2 make up to 20 identities on each of two servers, which can take minutes and
still fail. Leave Settings › Anisette Server on Auto, which goes on to the second server.
SideInstaller 2.6.0 and older keep the refused identity, so trying again gives the same error.

**SideStore's own sign-in** can stop there too. In its Settings › User Customizations, enter the same
serial number, `C02000010000`, under Client Configuration and tap Save Overrides, then use Reset adi.pb
with “Keep header customizations” on, and sign in.

### Sign-in stops at error -20970

Since 1 January 2027 Apple gives this error, "Your account information was entered incorrectly", to every
sign-in that sends the serial number `C02000000000`, as SideInstaller 2.7.3 and 2.7.4 do. Your account is
fine. Versions after 2.7.4 send `C02000010000`. **With 2.7.2 to 2.7.4 you can do that by hand**, as
[above](#sign-in-stops-at-error--29004). If you typed `C02000000000` there yourself, change it: one set by
hand is sent as it is in every version.

**SideStore** may have the old number too. Install it again with a SideInstaller after 2.7.4, which
replaces it, or change it in SideStore's Settings › User Customizations, under Client Configuration.

2.7.0 and older show this error as "Incorrect Apple ID or password", and get it for another reason, which
2.7.1 fixed. A version after 2.7.4 that shows it: check the address for a typo.

### Updating a version that can't sign in

A version that can't sign in can't sign its own update either. Get one after 2.7.4 another way:

- **With an enterprise certificate**, under [Legacy](#legacy-enterprise-certificates) on the
  install page, once the version that page shows is after 2.7.4. Those builds are already
  signed, so nothing has to sign in. siboot, the page's other way, has a sign-in of its own.
- **In LiveContainer**, if it's on the iPhone: open `SideInstaller.ipa` from the
  [releases page](https://github.com/FrizzleM/SideInstaller/releases) in it. It's a separate copy
  there, so it needs the pairing file and the sign-in again.

A sideloader on a computer can install `SideInstaller.ipa` too. iLoader gets past both errors from 2.4.9
on.

### Loopback

It's under **Settings › Backup connection**, which has the steps and shares the file they need:

1. Get [WireGuard](https://apps.apple.com/app/id1441195209) from the App Store.
2. Tap **Share Loopback.conf**, pick WireGuard, and allow the VPN configuration.
3. Turn on **Loopback** in WireGuard, then come back to SideInstaller.

Loopback is a VPN that never leaves the iPhone: it hands connections to 10.7.0.1 back to it, so the
iPhone takes them as a computer's, and carries nothing else. WireGuard can't hand packets back by
itself, so SideInstaller (or siboot) answers it, as its WireGuard server at 127.0.0.1:51820, the way
SideStore's em_proxy does. That means:

- It works only on Wi-Fi, and only while SideInstaller (or siboot) is open. SideStore can answer the
  same tunnel: in its settings, turn on **EMProxy (WireGuard) Server**.
- iOS runs one VPN at a time, so turning on Loopback turns off any other.
- Loopback.conf is SideStore.conf's tunnel, and
  [sideinstaller.net/loopback](https://sideinstaller.net/loopback) has it too.
- LocalDevVPN did the same until it was taken down from the App Store (December 2026). Where it's
  still installed it works in Loopback's place.

**No Wi-Fi?** On mobile data alone SideInstaller connects with [Mobile Data Mode](CHANGELOG.md#230), a
beta that goes through Airplane Mode, where WireGuard pauses. It needs a VPN that keeps going there:
[Clash Mi](https://apps.apple.com/app/id6744321968), free on the App Store, or LocalDevVPN where it's
still installed. **Settings › Backup connection** has Clash Mi's steps under **On mobile data**. It works
on Wi-Fi too, but unlike Loopback it carries all of the iPhone's traffic, which goes on as it is.

If a router you control sends connections to Device IP back to this iPhone, you can turn on
**Check for loopback even without a VPN** under **Settings › Backup connection** for that
interface and IPv4 subnet.

### Legacy: enterprise certificates

Before iOS 27, or if siboot doesn't work for you, install SideInstaller with one of the enterprise
certificates at [sideinstaller.net/#legacy](https://sideinstaller.net/#legacy) instead, then go on
from step 4.

Before iOS 27, siboot can't pair the iPhone, and Developer Mode doesn't show in Settings by itself.
Import a pairing file first (see [Compatibility](#compatibility)), then open SideInstaller's
**Settings** and tap **Show Developer Mode in Settings**. The switch then appears under Settings ›
Privacy & Security › Developer Mode: turn it on and let the iPhone restart.

### Links

SideInstaller opens these `sideinstaller://` links. It asks before acting on any but the one for JIT, and
the one for a refresh when you've let it:

- `sideinstaller://install?url=<percent-encoded https link to an .ipa>` downloads the IPA as the
  custom .ipa and installs it, for one-tap installs from a website. A link with a query of its own
  also works unencoded, when `url=` comes last.
- `sideinstaller://pairingFile?data=<base64 pairing file>` imports a pairing file. SideStore sends
  one back when asked with `sidestore://pairing?urlname=sideinstaller`, which is what **Get it from
  SideStore** on the Pairing file card does.
- `sideinstaller://certificate?data=<base64 PKCS#12>&password=<password>` makes SideInstaller sign
  with that certificate from then on, once Apple lists it among your Apple ID's certificates.
  **Use SideStore's certificate** (on the “A certificate already exists” popup and the Certificates
  page) asks SideStore for its own with
  `sidestore://certificate?callback_template=sideinstaller://certificate?data=$(BASE64_CERT)&password=$(PASSWORD)`
  (percent-encoded), so a free Apple ID's one certificate serves both apps. That reply is the one
  link that doesn't ask again: SideStore has just asked whether to export it. SideStore has a
  certificate only once you're signed in to it; if you come back without one, SideInstaller says so.
- `sideinstaller://refresh` refreshes every app SideInstaller can refresh, as **Refresh all** and
  the Refresh All Apps action do. It asks first like the others. With **Settings › Advanced ›
  Refresh links run without asking** on, it starts as soon as it's opened, so an automation can run
  it with nobody there. This is for a SideInstaller that has no Shortcuts actions of its own, like
  one running inside LiveContainer, which a shortcut opens with LiveContainer's own
  `livecontainer://livecontainer-launch?…&open-url=<base64 of sideinstaller://refresh>` link. A
  refresh only signs again what is already installed, with the Apple ID already saved. The switch
  is off by default and is for this link alone.
- `sideinstaller://source?url=<percent-encoded https link to a source>` adds a source. **Copy a link that
  adds it**, in a source's menu under **Your sources**, makes one.
- `sideinstaller://jit?app=<bundle ID>` opens that app with [JIT](#jit), as the Home Screen icons do.

Discord and most chat apps only make `https://` links tappable, so to post an install link there use
`https://sideinstaller.net/open.html?url=<percent-encoded https link to an .ipa>`. That page shows
where the IPA downloads from and hands it to `sideinstaller://install`, with a button for when iOS
doesn't open the app on its own.

### Shortcuts

SideInstaller's tools are actions in the Shortcuts app, so a shortcut, an automation, the Action
button or Siri can run them:

- **Location spoofing:** Set Location (a place picked on the map, an address, or a location from
  another action), Set Location to Coordinates, Set Location to Saved Place, Reset Location, Get
  Spoofed Location, Is Location Spoofed, Play GPX Route, Travel to Place (a route planned over
  OpenStreetMap, walked, cycled, or driven at each road's speed limit), Stop Route, Save Place and
  Delete Saved Place.
- **Sideloaded apps:** Get Sideloaded Apps (each with the day it expires and the days left),
  Refresh All Apps and Refresh App. **My apps › Refresh them every day with Shortcuts** has the steps
  for an automation.
- **Apple TV:** Refresh Apple TV Apps, for the apps [on an Apple TV](#apple-tv).
- **JIT:** Open App with JIT, also for an app inside LiveContainer.
- **Install:** Install App (SideStore, LiveContainer + SideStore, Madeira or AltStore, stable or
  nightly), Install IPA and Install IPA from URL. These open SideInstaller, since an install can
  stop to ask something there.
- **Pairing and the rest:** Get Pairing File, Import Pairing File, Install Pairing File into Apps,
  Show Developer Mode in Settings, Is Backup Connection On, Connect LocalDevVPN and Get Activity Log.

The others run in the background. Those that reach the iPhone need what the app's own pages do: Wi-Fi
with [Loopback](#loopback) on, unless the pairing file connects without it. Turn Loopback on before
them: Shortcuts' Set VPN action can, in WireGuard, and with LocalDevVPN, **Start
LocalDevVPN when needed** has the action ask to continue in SideInstaller to connect it. A location set from a
shortcut stays set until Reset Location: SideInstaller keeps running in the background to hold it,
as it does when you set one in the app. Siri knows “Spoof my location to *saved place* with
SideInstaller”, “Reset my location with SideInstaller” and “Refresh my apps with SideInstaller”.
The actions' names are in English; what they say when they run is in SideInstaller's language.

### Location spoofing

**Tools › Location spoofing** sets the iPhone's location through Apple's own simulation service, the one
Xcode uses to test apps. Every app gets that location, but it isn't hidden from them: iOS marks it as
simulated, and an app can check for that mark
([`isSimulatedBySoftware`](https://developer.apple.com/documentation/corelocation/cllocationsourceinformation)).
An app can also go by other signs, such as an internet address in another country.

So some apps refuse the location or report it, mostly attendance apps, banks and some games. That isn't
a fault in SideInstaller, and it has no setting that changes it. To use such an app, tap **Reset to
real location**, then close the app and open it again.

| App | With a simulated location |
| --- | --- |
| PalmHR | Detects it, as a user reported in December 2026 |


### JIT

**Tools › JIT** turns JIT on for apps signed for development, which is how SideStore and
SideInstaller sign them, the way StikDebug does. Tap **Load apps**, then
**Enable JIT** under the app: SideInstaller opens it under the debugger. It needs Developer Mode.

The apps inside LiveContainer are listed under **In LiveContainer**, but for the ones it hides, locks
or shares with its copies. **Enable JIT** opens one straight in LiveContainer. With **LiveContainer**
itself on, an app you open there gets JIT too, also in a window of its own (Multitask). Keep
SideInstaller in the background while the app runs.

**Auto** goes by StikDebug's lists of apps, then by how the app's own code asks for JIT, and the menu
under an app's name overrides it. A script made for StikDebug (.js) can take its place: import it under
**Your own scripts**, then pick it in that menu.

**Home Screen icon**, on an app's card, makes an icon that opens the app with JIT in one tap. iOS takes it
as a configuration profile: tap **Allow** in Safari, then install the profile in Settings. Deleting the
icon removes it.

### Developer portal

**Tools › Developer portal** shows what Apple has for your team, with the sign-in SideInstaller keeps:

- **App IDs**, with when each expires, which app uses it and how many you can still register: register
  one, save its provisioning profile, choose its app groups, or delete it.
- **Provisioning profiles**: save one as a file, delete one or all.
- **App groups** and **Devices**: add, rename, delete.

Nothing changes until you tap, and deleting asks first. On a free Apple account a deleted App ID
doesn't give back one of the 10, and its bundle ID stays taken until it expires.

### App IDs

Every app is signed under an App ID, and a free Apple account gets 10 of them in 7 days. Deleting an app
gives none back until its App ID expires, so an install can find none left with only three apps on the
iPhone. **Use one that's free** then lists the App IDs of apps that are gone. The new app is installed under
that App ID's bundle ID, so it isn't seen as the same app as a copy installed the usual way. Its updates and
refreshes keep the App ID.

An app's extensions share its App ID. iOS refuses a few apps signed that way, and SideInstaller then offers
an App ID for each extension. **Customize › An App ID for each extension** asks for it from the start.

### Apple Watch

An app's Watch app is left out unless **Customize › Install on Apple Watch** is on. It then goes to the
Watch paired with this iPhone, which has to be unlocked and near, and asks once whether to trust
SideInstaller. On a free Apple account it lasts 7 days like the app, takes App IDs of its own (one for the
Watch app and one for each of its extensions), and a refresh sends it again when it has few days left.

### Apple TV

**Tools › Apple TV** installs apps made for tvOS on an Apple TV on the same network as the iPhone:

1. On the Apple TV, open **Settings › Remotes and Devices › Remote App and Devices** and stay on that page.
2. In SideInstaller tap **Pair**, then type the code the Apple TV shows.
3. Import a tvOS .ipa and tap **Install**.

The apps are signed with your Apple account, last 7 days on a free one, and use its App IDs. Refresh them on
the same page, or with the Shortcuts action, with the Apple TV on.

### LiveContainer

With LiveContainer on the iPhone, **Install it in LiveContainer** puts an app into it instead: your own .ipa
on the Install tab, or a source's app. It takes no App ID there, and isn't one of the 3 apps a free Apple
account gets.

**Customize › Install as** makes LiveContainer2 or LiveContainer3 from LiveContainer's IPA: extra copies that
open the apps you convert to shared apps in LiveContainer, so two of those can be open at once. Install
LiveContainer itself first. Each copy counts as one of the 3 apps.

### Proxy

**Settings › Proxy** takes an HTTP or SOCKS5 proxy, for a network that blocks Apple or GitHub. Signing in,
the sources and downloads go through it. What goes to the iPhone, a Watch or an Apple TV doesn't. The
connection to Apple stays encrypted, so a proxy sees which servers SideInstaller talks to, not your password.


## Compatibility

| iOS | Is it compatible? |
| --- | --- |
| 27+ | ✅ Yes |
| 26.4 - 26.7 | ⚠️ Yes, but [a remote pairing file is needed](#ios-264-to-26x-a-remote-pairing-file), and that requires a PC |
| 17.4 - 26.3 | ⚠️ Yes, but [a pairing file is needed](https://docs.sidestore.io/docs/advanced/alternative#pairing), and that requires a PC |
| <17.4 | ❌ No |

### iOS 26.4 to 26.x: a remote pairing file

Since iOS 26.4, the iPhone hangs up on lockdown pairing files (from jitterbugpair,
`pymobiledevice3 lockdown pair`, or idevice_pair's **Lockdown**) as soon as an app on the iPhone
connects with one through a VPN, as SideStore does. SideInstaller 2.7.0 connects with one directly
instead, which was tested on iOS 27.3.1 but not on iOS 26. A remote pairing (RPPairing) file works
through [Loopback](#loopback):

1. On a Mac, Windows PC or Linux computer, open [idevice_pair](https://github.com/jkcoxson/idevice_pair/releases/latest)
   and plug the iPhone in. Tap **Trust** if it asks.
2. Pick the iPhone, choose **Remote pairing**, click **Create**, and keep the iPhone unlocked until
   it's done.
3. Click **Save to file…** and send the file to the iPhone by AirDrop, iCloud Drive or a cable.
4. In SideInstaller, tap **Import pairing file** (or **Replace**) and pick it.

A pairing file exported from [iLoader](https://github.com/nab138/iloader) (**Manage Pairing File** ›
**Export**) holds both kinds and works too.


## Is SideInstaller safe?

SideInstaller is built with safety and privacy in mind. The app is fully local and open source, which means
anyone can inspect exactly what it does.

**Your Apple credentials never leave your device.** They're used locally, only to sign and install your
  apps, and are never transmitted, logged, or collected in any way.

**No server, no analytics, no account.** Nothing is collected and there's nothing to sign up for.

**Fully auditable.** Every line of it can be verified in the source code.

> [!WARNING]
> All of the above is true of **this** repository and the builds published from it. It is **not** a guarantee
> that applies to forks, re-signed IPAs, or copies you find elsewhere, those can be modified to steal the
> Apple ID you type into them. If you didn't get it from
> https://sideinstaller.net/, don't trust it with your
> credentials.

## Project layout

| Path | What's in it |
| :-- | :-- |
| `ios-app/` | The SwiftUI app — UI, install engine, certificate handling, translations |
| `ios-live-activity/` | The widget extension that draws the pairing code in the Dynamic Island and on the Lock Screen |
| `ios-tests/` | The app's unit tests (`SideInstallerTests`) |
| `rust-core/` | Rust core compiled into `SideInstallerFFI.xcframework` |
| `scripts/` | Build, check and release scripts |
| `.github/` | Workflows that check pull requests, build the unsigned IPA, publish it as a release and hand it to the signer |

Signed builds and the install page live in [FrizzleM/SideInstaller-Signed](https://github.com/FrizzleM/SideInstaller-Signed):
it signs each release's IPA with every certificate, attaches the signed IPAs to a release of its own and
deploys [sideinstaller.net](https://sideinstaller.net/). No IPA is ever committed to either repository.

siboot, which installs SideInstaller [from the iPhone itself](#how-to-use-it),
lives in [FrizzleM/siboot](https://github.com/FrizzleM/siboot). Since 2.0.0 it's a Python program for
a-Shell with its own engine, so a change here doesn't reach it. Its discontinued rootshell build compiled
this repository's vendored crates through a submodule pinned to one commit.

## Contributing

Issues and pull requests are welcome. If you're reporting a bug, please include your iOS version, the app
version, and the step where it failed. The quickest way is **Report a problem** in SideInstaller's
Settings, or **Report this problem** on the error itself: it fills those in and attaches the
activity log. An issue with only a title can't be looked into.

Every pull request is checked by the `checks` workflow: the Rust tests and clippy, a simulator build with
the app's unit tests, and the translations (a string added to the app needs an entry in each
`ios-app/*Strings.swift`). The same checks run on a Mac with `scripts/test-rust.sh`,
`scripts/check-ios.sh` (in a clean clone, since it generates the Xcode project) and
`scripts/check_translations.py`.

## License

See [LICENSE.md](LICENSE.md). In short: you may read, modify, and share the **source**, with attribution,
for non-commercial purposes. Redistributing the official builds (IPAs) or monetizing the project in any
form requires written permission.

<div align="center">

**SideInstaller by [FrizzleM](https://github.com/FrizzleM)**

</div>

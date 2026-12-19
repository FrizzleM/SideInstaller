import SwiftUI
import UIKit

/// About tab: version, project links and credits. Owns its `NavigationStack`
/// for the settings toolbar.
struct AboutView: View {
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer

    @State private var showSettings = false
    @State private var showReport = false
    @State private var showReleaseNotes = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    if MultiAppearanceStore.shared.selection == .graphite {
                        modernIdentity
                        summary
                        links
                        thanks
                        builtWith
                    } else {
                        header.cascadeItem(0)
                        summary.cascadeItem(1)
                        links.cascadeItem(2)
                        thanks.cascadeItem(3)
                        builtWith.cascadeItem(4)
                    }
                }
                .padding(MultiAppearanceStore.shared.selection == .classic ? 20 : 16)
                .pageColumn()
            }
            .background(AppBackground())
            .navigationTitle(MultiAppearanceStore.shared.selection == .graphite ? L("About") : "")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { settingsToolbarItem(isPresented: $showSettings) }
            .sheet(isPresented: $showSettings) { SettingsView() }
            .sheet(isPresented: $showReport) { ReportProblemView() }
            .sheet(isPresented: $showReleaseNotes) { ReleaseNotesView() }
        }
    }

    private var modernIdentity: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 14) {
                BundledLogo.image("AppLogo").logoArt().frame(width: 62, height: 62).clipShape(RoundedRectangle(cornerRadius: 17))
                VStack(alignment: .leading, spacing: 4) {
                    Text("SideInstaller Multi").font(.headline)
                    Text("Developed by Kush-009").font(.subheadline).foregroundStyle(.secondary)
                    Text(versionText).font(.caption.monospaced()).foregroundStyle(Theme.muted)
                }
                Spacer(minLength: 0)
            }
        }
        .padding(14)
        .background(Theme.card, in: RoundedRectangle(cornerRadius: Theme.cardRadius))
    }
    // MARK: Header

    private var header: some View {
        BrandHeader(icon: "info.circle", image: "AppLogo", title: "SideInstaller Multi",
                    subtitle: "Developed by Kush-009") {
            Text(versionText)
                .font(.footnote.monospaced())
                .foregroundStyle(Theme.muted)
        }
    }

    /// Version and build number, read from the app bundle.
    private var versionText: String {
        let short = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "0"
        let build = Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "1"
        return L("Version %@ (%@)", short, build)
    }

    // MARK: What it is

    private var summary: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                sectionTitle(L("About"), systemImage: "info.circle")
                Text("SideInstaller Multi is a community fork of SideInstaller, developed by Kush-009. It adds multi-account refreshing and an expanded iOS utility toolbox to the original on-device sideloading experience.")
                    .font(.subheadline)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    // MARK: Links

    private var links: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 16) {
                sectionTitle(L("Links"), systemImage: "link")
                AboutRow(systemImage: "list.bullet.rectangle",
                         title: L("Release notes"),
                         detail: L("What changed in each version, from GitHub."),
                         action: { showReleaseNotes = true })
                AboutRow(systemImage: "chevron.left.forwardslash.chevron.right",
                         title: L("Source code"),
                         urlString: "https://github.com/Kush-009/Sideinstaller-multi")
                AboutRow(systemImage: "exclamationmark.bubble",
                         title: L("Report a problem"),
                         detail: L("Opens a GitHub issue with this app's details, its log and crash logs."),
                         action: { showReport = true })
                AboutRow(systemImage: "bubble.left.and.bubble.right",
                         title: L("Discord"),
                         urlString: "https://discord.gg/sQ5Y8vbYJS")

            }
        }
    }

    // MARK: Special thanks

    private var thanks: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 16) {
                sectionTitle("Credits & special thanks", systemImage: "heart")
                AboutRow(systemImage: "person.crop.circle.badge.checkmark",
                         title: "Frizzle (FrizzleM)",
                         detail: "Original creator and developer of SideInstaller. SideInstaller Multi is based on their original project.",
                         urlString: "https://github.com/FrizzleM/SideInstaller")
                AboutRow(systemImage: "hammer",
                         title: "jkcoxson",
                         detail: L("For idevice, the library SideInstaller talks to your iPhone through. None of this exists without it."),
                         urlString: "https://github.com/jkcoxson/idevice")
                AboutRow(systemImage: "ladybug",
                         title: "Vexon",
                         detail: L("For the support, and for spotting the bugs that got fixed because of it."))
                AboutRow(systemImage: "character.bubble",
                         title: "so-5699",
                         detail: L("For the Japanese translation."),
                         urlString: "https://github.com/so-5699")
                AboutRow(systemImage: "character.bubble",
                         title: "kes158",
                         detail: L("For the Korean translation."),
                         urlString: "https://github.com/kes158")
                AboutRow(systemImage: "character.bubble",
                         title: "Mr3242-Scripter",
                         detail: L("For the Turkish translation."),
                         urlString: "https://github.com/Mr3242-Scripter")
            }
        }
    }

    // MARK: Built with

    private var builtWith: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 16) {
                sectionTitle(L("Built with"), systemImage: "shippingbox")
                Text(L("The open source work this app is built on:"))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                AboutRow(systemImage: "iphone.gen3",
                         title: "idevice",
                         detail: L("Pairing, the tunnel and the install itself. By jkcoxson, MIT."),
                         urlString: "https://github.com/jkcoxson/idevice")
                AboutRow(systemImage: "signature",
                         title: "isideload",
                         detail: L("Apple ID sign in, certificates and signing on the device. By nab138, MIT."),
                         urlString: "https://github.com/nab138/isideload")
                AboutRow(systemImage: "checkmark.seal",
                         title: "apple-codesign-quick",
                         detail: L("The code signer isideload uses for each app. By Dadoum, LGPL-2.1."),
                         urlString: "https://github.com/Dadoum/apple-crates")
                AboutRow(systemImage: "shippingbox",
                         title: "SideStore",
                         detail: L("The sideloading app this installs for you."),
                         urlString: "https://github.com/SideStore/SideStore")
                AboutRow(systemImage: "square.stack.3d.up",
                         title: "LiveContainer",
                         detail: L("Runs sideloaded apps without spending an app slot on each one."),
                         urlString: "https://github.com/LiveContainer/LiveContainer")
                AboutRow(systemImage: "gamecontroller",
                         title: "Madeira",
                         detail: L("Runs Windows PC games on your iPhone. By Will Faust, GPL-3.0."),
                         urlString: "https://github.com/willfaust/Madeira")
                AboutRow(systemImage: "externaldrive",
                         title: "DeveloperDiskImage",
                         detail: L("The developer disk image location spoofing mounts. Mirrored by doronz88."),
                         urlString: "https://github.com/doronz88/DeveloperDiskImage")
            }
        }
    }

    // MARK: Helpers

    private func sectionTitle(_ title: String, systemImage: String) -> some View {
        SectionTitle(title: title, systemImage: systemImage)
    }
}

// MARK: - Row

/// A row with an icon, a title and an optional detail line. Rows with a
/// `urlString` open it and show an arrow; rows with an `action` run it and
/// show a chevron.
private struct AboutRow: View {
    var systemImage: String
    var title: String
    var detail: String? = nil
    var urlString: String? = nil
    var action: (() -> Void)? = nil

    @Environment(\.openURL) private var openURL

    var body: some View {
        if let action {
            Button(action: action) { content(accessory: "chevron.right") }
                .buttonStyle(.plain, sound: .tick)
        } else if let url = urlString.flatMap(URL.init(string:)) {
            Button { openURL(url) } label: { content(accessory: "arrow.up.right") }
                // `.plain` keeps the row from using the accent color.
                .buttonStyle(.plain, sound: .tick)
        } else {
            content(accessory: nil)
        }
    }

    private func content(accessory: String?) -> some View {
        HStack(alignment: .top, spacing: 12) {
            BundledLogo.glyph([
                "list.bullet.rectangle": "ReleaseNotesLogo",
                "chevron.left.forwardslash.chevron.right": "SourceCodeLogo",
                "exclamationmark.bubble": "ReportLogo",
                "bubble.left.and.bubble.right": "CommunityLogo",
                "cup.and.saucer": "SupportLogo"
            ][systemImage] ?? "", fallback: systemImage)
                .resizable().scaledToFit()
                .frame(width: 22, height: 22)
                .font(.body)
                .foregroundStyle(Theme.muted)
                // Fixed width so the icons line up.
                .frame(width: 24, alignment: .center)
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline.weight(.medium))
                if let detail {
                    Text(detail)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            Spacer(minLength: 8)
            if let accessory {
                Image(systemName: accessory)
                    .font(.caption.weight(.medium))
                    .foregroundStyle(Theme.muted)
            }
        }
        .foregroundStyle(.primary)
        .frame(maxWidth: .infinity, alignment: .leading)
        .contentShape(Rectangle())
    }
}

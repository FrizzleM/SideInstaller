import SwiftUI
import UniformTypeIdentifiers

/// Settings › Signing: what Install and refreshes sign with, the Apple ID or a
/// certificate imported with its provisioning profile (`SigningIdentityStore`).
/// Tap one to use it, swipe a certificate to remove it.
struct SigningSection: View {
    @Environment(Engine.self) private var engine
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer
    @EnvironmentObject private var accounts: AccountStore

    @State private var showImport = false
    @State private var pendingRemove: ImportedCertificate?
    /// This iPhone's UDID, to tell whether a profile lists it; nil until known.
    @State private var udid: String?

    private var store: SigningIdentityStore { .shared }

    var body: some View {
        // A Section passes its modifiers on to every row, so the sheet, alert
        // and lookup hang on one row each: two sheets on one binding would
        // fight over it, and close Settings.
        Section {
            Button { store.selectedID = nil } label: { appleIDRow }
                .buttonStyle(.plain, sound: .tick)
                .onAppear {
                    udid = engine.deviceUDID ?? PairingFileKind.of(path: PairingController.pairingFilePath()).udid
                }
            ForEach(store.certificates) { certificate in
                Button { store.selectedID = certificate.id } label: { certificateRow(certificate) }
                    .buttonStyle(.plain, sound: .tick)
                    .swipeActions(edge: .trailing) {
                        Button(role: .destructive) {
                            pendingRemove = certificate
                        } label: {
                            Label(L("Remove"), systemImage: "trash")
                        }
                        // The row's `.plain` style removes the destructive red.
                        .tint(Theme.negative)
                    }
            }
            Button { showImport = true } label: {
                Label(L("Import Certificate"), systemImage: "plus.circle")
            }
            .sheet(isPresented: $showImport) { CertificateImportSheet() }
            .alert(L("Remove this certificate?"),
                   isPresented: Binding(get: { pendingRemove != nil },
                                        set: { if !$0 { pendingRemove = nil } })) {
                Button(L("Remove"), role: .destructive) {
                    if let certificate = pendingRemove { store.remove(certificate) }
                    pendingRemove = nil
                }
                Button(L("Cancel"), role: .cancel) { pendingRemove = nil }
            } message: {
                if let certificate = pendingRemove {
                    Text(L("“%@” and its provisioning profile will be deleted from this iPhone. Apps already signed with it keep working until it runs out.",
                           certificate.info.displayName))
                }
            }
        } header: {
            Text(L("Signing"))
        }
    }

    private var appleIDRow: some View {
        let selected = store.selectedID == nil
        return HStack(spacing: 12) {
            Image(systemName: "person.crop.circle")
                .font(.title3)
                .foregroundStyle(.secondary)
            VStack(alignment: .leading, spacing: 2) {
                Text(L("Apple ID"))
                    .font(.subheadline.weight(selected ? .medium : .regular))
                if let account = accounts.active {
                    Text(account.appleID)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                        .truncationMode(.middle)
                }
            }
            Spacer(minLength: 8)
            if selected { checkmark }
        }
        .foregroundStyle(.primary)
        .contentShape(Rectangle())
    }

    private func certificateRow(_ certificate: ImportedCertificate) -> some View {
        let selected = store.selectedID == certificate.id
        return HStack(spacing: 12) {
            Image(systemName: "checkmark.seal")
                .font(.title3)
                .foregroundStyle(.secondary)
            SigningIdentitySummary(info: certificate.info, udid: udid, emphasized: selected)
            Spacer(minLength: 8)
            if selected { checkmark }
        }
        .foregroundStyle(.primary)
        .contentShape(Rectangle())
    }

    private var checkmark: some View {
        Image(systemName: "checkmark")
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(Theme.accent)
    }
}

/// An imported certificate as Settings and the link popup show it: its
/// profile's name, kind and team, until when it signs, and a warning when
/// this iPhone isn't in the profile.
struct SigningIdentitySummary: View {
    let info: SigningIdentityInfo
    /// This iPhone's UDID, when known.
    var udid: String?
    var emphasized = false

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(info.displayName)
                .font(.subheadline.weight(emphasized ? .medium : .regular))
                .lineLimit(1)
                .truncationMode(.middle)
            Text(Localizer.line([info.profile.kind.title, info.teamText]))
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(1)
                .truncationMode(.middle)
            Text(expiry)
                .font(.caption)
                .foregroundStyle(info.isExpired ? Theme.negative : .secondary)
            if let udid, !info.covers(udid: udid) {
                Label(L("This iPhone isn't in its provisioning profile."), systemImage: "exclamationmark.triangle")
                    .font(.caption)
                    .foregroundStyle(Theme.warning)
            }
        }
    }

    private var expiry: String {
        let date = info.expires.formatted(Date.FormatStyle(date: .abbreviated, time: .omitted)
            .locale(Localizer.locale))
        return info.isExpired ? L("Expired %@", date) : L("Until %@", date)
    }
}

extension SigningIdentityInfo {
    /// The profile's name, or the certificate's when the profile has none.
    var displayName: String {
        profile.name.isEmpty ? certificate.name : profile.name
    }
}

/// Settings › Signing › Import Certificate: a .p12 and its provisioning
/// profile, picked together or one at a time, and the .p12's password. Both
/// are read before anything is kept, so a pair iOS wouldn't install anything
/// signed with is turned away here, saying why.
struct CertificateImportSheet: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var loc: Localizer

    private struct Picked {
        let name: String
        let data: Data
    }

    @State private var p12: Picked?
    @State private var profile: Picked?
    @State private var password = ""
    @State private var showPicker = false
    @State private var error: String?
    @State private var isImporting = false

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    fileRow(L("Certificate"), name: p12?.name, systemImage: "key")
                    fileRow(L("Provisioning profile"), name: profile?.name, systemImage: "doc.text")
                    Button { showPicker = true } label: {
                        Label(L("Choose Files"), systemImage: "folder")
                    }
                } footer: {
                    Text(L("Pick the .p12 and the .mobileprovision, together or one at a time, or the .zip they came in."))
                }
                Section {
                    SecureField(L("Password"), text: $password)
                        .startsWithLanguage()
                } footer: {
                    Text(L("The .p12's password, if it has one. It's kept in this iPhone's keychain."))
                }
                if let error {
                    Section {
                        Label(error, systemImage: "exclamationmark.triangle")
                            .font(.subheadline)
                            .foregroundStyle(Theme.negative)
                    }
                }
            }
            .navigationTitle(L("Import Certificate"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(L("Cancel")) { dismiss() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    if isImporting {
                        ProgressView()
                    } else {
                        Button(L("Import")) { importPair() }
                            .disabled(p12 == nil || profile == nil)
                    }
                }
            }
            .sheet(isPresented: $showPicker) {
                FileImporterRepresentableView(allowedContentTypes: UTType.signingFileTypes,
                                              allowsMultipleSelection: true) { take($0) }
                    .ignoresSafeArea()
            }
        }
    }

    private func fileRow(_ title: String, name: String?, systemImage: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: systemImage)
                .foregroundStyle(.secondary)
                .frame(width: 24)
            Text(title)
            Spacer(minLength: 8)
            Text(name ?? L("Value|None"))
                .foregroundStyle(.secondary)
                .lineLimit(1)
                .truncationMode(.middle)
        }
        .font(.subheadline)
    }

    /// Sorts the picked files into the certificate and the profile. A zip
    /// gives both, and the password its readme names.
    private func take(_ urls: [URL]) {
        var unreadableZip = false
        for url in urls {
            if url.pathExtension.lowercased() == "zip" {
                guard let zip = CertificateZip.read(at: url) else { unreadableZip = true; continue }
                p12 = Picked(name: zip.p12Name, data: zip.p12)
                profile = Picked(name: zip.profileName, data: zip.profile)
                if password.isEmpty, let named = zip.passwords.first { password = named }
                continue
            }
            guard let data = try? Data(contentsOf: url) else { continue }
            let picked = Picked(name: url.lastPathComponent, data: data)
            if Self.isProfile(url: url, data: data) { profile = picked } else { p12 = picked }
        }
        if !urls.isEmpty {
            error = unreadableZip ? L("That .zip doesn't hold a .p12 and a .mobileprovision.") : nil
        }
    }

    /// A profile is told by its extension, or by the plist it carries in the
    /// clear, which a .p12 never does.
    private static func isProfile(url: URL, data: Data) -> Bool {
        switch url.pathExtension.lowercased() {
        case "mobileprovision", "provisionprofile": return true
        case "p12", "pfx":                          return false
        default:                                    return data.range(of: Data("<plist".utf8)) != nil
        }
    }

    private func importPair() {
        guard let p12, let profile else { return }
        isImporting = true
        error = nil
        let password = self.password
        Task {
            let result = await Task.detached(priority: .userInitiated) {
                Result { try SigningIdentityStore.inspect(p12: p12.data, password: password, profile: profile.data) }
            }.value
            isImporting = false
            do {
                let info = try result.get()
                try SigningIdentityStore.shared.add(p12: p12.data, password: password,
                                                    profile: profile.data, info: info)
                Engine.shared.logImportedCertificate(info, from: "\(p12.name) + \(profile.name)")
                dismiss()
            } catch {
                self.error = (error as? LocalizedError)?.errorDescription ?? error.localizedDescription
            }
        }
    }
}

extension UTType {
    /// The `.mobileprovision` type, declared in Info.plist so the picker lets
    /// one be selected.
    static let mobileProvision: UTType = UTType("com.apple.mobileprovision")
        ?? UTType(filenameExtension: "mobileprovision") ?? .data

    /// What the certificate picker accepts: .p12/.pfx archives, profiles, and
    /// the zips sellers hand them out in.
    static var signingFileTypes: [UTType] { [.pkcs12, mobileProvision, .zip] }
}

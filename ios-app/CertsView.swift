import SwiftUI
import UniformTypeIdentifiers

/// Lists and revokes the Apple ID's development certificates (e.g. to fix error
/// 7460), exports the one SideInstaller signs with, or signs with SideStore's
/// or one imported from a .p12 file instead. Pushed from Tools (relies on its
/// `NavigationStack`).
struct CertsView: View {
    /// Observed so labels redraw when the language changes.
    @EnvironmentObject private var loc: Localizer
    @ObservedObject var manager: CertManager

    @State private var showSettings = false
    /// The certificate the user tapped "Revoke" on, pending confirmation.
    @State private var pendingRevoke: DevCert?
    /// The certificate the user tapped "Export" on, pending a password (or none).
    @State private var pendingExport: DevCert?
    @State private var exportPassword = ""
    @State private var showImport = false

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                header.cascadeItem(0)
                loadButton.cascadeItem(1)
                if manager.canUseSideStoreCertificate {
                    sideStoreCard.cascadeItem(2)
                }
                importCard.cascadeItem(3)
                // Errors show as a popup, which `RootView` lays over the app.
                certList
            }
            // Here rather than beside the revoke alert: one view, one alert.
            .alert(L("Export certificate"),
                   isPresented: Binding(get: { pendingExport != nil },
                                        set: { if !$0 { endExport() } })) {
                SecureField(L("Password (optional)"), text: $exportPassword)
                Button(L("Export")) {
                    if let cert = pendingExport {
                        manager.export(cert, password: exportPassword, share: share)
                    }
                    endExport()
                }
                Button(L("Cancel"), role: .cancel) { endExport() }
            } message: {
                Text(L("Saves this certificate and its private key as a .p12 file, for another signing app or a computer to sign with. Choose a password, which you'll need to import the file, or leave it empty: signing apps import it without one, but a Mac won't. Keep the file to yourself."))
            }
            .padding(20)
            .pageColumn()
            .animation(.smooth(duration: 0.35), value: manager.certs)
            .animation(.smooth(duration: 0.3), value: manager.isWorking)
            .animation(.smooth(duration: 0.3), value: manager.isImporting)
            .animation(.smooth(duration: 0.35), value: manager.teamSummary)
        }
        .background(AppBackground())
        .toolbar { settingsToolbarItem(isPresented: $showSettings) }
        .sheet(isPresented: $showSettings) { SettingsView() }
        .onAppear { manager.autoLoad() }
        .alert(L("Revoke this certificate?"),
               isPresented: Binding(get: { pendingRevoke != nil },
                                    set: { if !$0 { pendingRevoke = nil } })) {
            Button(L("Revoke"), role: .destructive) {
                if let cert = pendingRevoke { manager.revoke(cert) }
                pendingRevoke = nil
            }
            Button(L("Cancel"), role: .cancel) { pendingRevoke = nil }
        } message: {
            if let cert = pendingRevoke {
                Text(L("“%@” will be revoked. Apps already signed with it will stop launching on every device. This can't be undone.",
                       cert.displayName)
                     + (cert.signedSideInstaller
                        ? " " + L("Revoking the certificate SideInstaller itself is signed with stops it from opening too, until it's installed again.")
                        : ""))
            }
        }
    }

    // MARK: Header

    private var header: some View {
        BrandHeader(icon: "checkmark.seal", image: "CertsLogo", title: L("Certificates")) {
            if let team = manager.teamSummary {
                StatusDot(text: team, color: Theme.positive)
                    .transition(.opacity)
            }
        }
    }

    // MARK: Primary action

    private var loadButton: some View {
        Button {
            manager.loadCerts()
        } label: {
            HStack(spacing: 8) {
                if manager.isWorking {
                    ProgressView()
                    Text(manager.isSignedIn ? L("Refreshing") : L("Signing in"))
                } else {
                    Image(systemName: manager.hasLoaded ? "arrow.clockwise" : "list.bullet.rectangle")
                        .contentTransition(.symbolEffect(.replace))
                    Text(manager.hasLoaded ? L("Refresh") : L("Load certificates"))
                }
            }
        }
        .buttonStyle(PrimaryButtonStyle())
        .disabled(manager.isBusy)
    }

    // MARK: SideStore's certificate

    /// Signs with SideStore's certificate instead of a certificate of its own,
    /// which a free Apple ID can't have alongside SideStore's. Inside
    /// LiveContainer it's read from LiveContainer, as SideStore can't send it.
    private var sideStoreCard: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                Text(Engine.runsInLiveContainer
                     ? L("SideInstaller takes SideStore's certificate from LiveContainer and signs with it too, so on a free Apple ID neither app has to revoke the other's.")
                     : L("SideStore opens and sends back its certificate. SideInstaller then signs with it too, so on a free Apple ID neither app has to revoke the other's."))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                Button {
                    manager.requestSideStoreCertificate(retryInstall: false)
                } label: {
                    HStack(spacing: 8) {
                        if manager.isImporting {
                            ProgressView().controlSize(.small)
                            Text(L("Checking the certificate"))
                        } else {
                            Image(systemName: "checkmark.seal")
                            Text(L("Use SideStore's certificate"))
                        }
                    }
                    .font(.subheadline.weight(.medium))
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                .disabled(manager.isBusy)
            }
        }
    }

    // MARK: A certificate from a file

    /// Signs with a certificate exported on another of the user's devices, so
    /// a free Apple ID's one certificate serves both (issue #222).
    private var importCard: some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                Text(L("Exported this Apple ID's certificate on another iPhone or iPad? Import the .p12 file and SideInstaller signs with it here too, so on a free Apple ID neither device has to revoke the other's."))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
                Button {
                    showImport = true
                } label: {
                    HStack(spacing: 8) {
                        if manager.isImporting {
                            ProgressView().controlSize(.small)
                            Text(L("Checking the certificate"))
                        } else {
                            Image(systemName: "square.and.arrow.down")
                            Text(L("Import Certificate"))
                        }
                    }
                    .font(.subheadline.weight(.medium))
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(SecondaryButtonStyle(), sound: .tap)
                .disabled(manager.isBusy)
            }
        }
        // Here rather than on the page, which presents Settings.
        .sheet(isPresented: $showImport) { AppleIDCertificateImportSheet(manager: manager) }
    }

    // MARK: Certificate list

    @ViewBuilder
    private var certList: some View {
        if manager.hasLoaded && manager.certs.isEmpty && !manager.isWorking {
            emptyState.transition(.cardAppear)
        } else if !manager.certs.isEmpty {
            VStack(spacing: 16) {
                HStack {
                    // Count only; Apple doesn't report the account's limit.
                    Text(L("%d certificate(s)", manager.certs.count))
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.secondary)
                    Spacer()
                }
                .cascadeItem(3)
                if manager.hasLoaded && !manager.certs.contains(where: \.isSigning) {
                    Text(L("SideInstaller can export only the certificate it signs with, and none of these is it: a certificate's private key stays on the device that asked Apple for it."))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .fixedSize(horizontal: false, vertical: true)
                        .cascadeItem(3)
                }
                ForEach(Array(manager.certs.enumerated()), id: \.element.id) { idx, cert in
                    certRow(cert).cascadeItem(4 + idx)
                }
            }
        }
    }

    private var emptyState: some View {
        PanelCard {
            VStack(spacing: 8) {
                Image(systemName: "checkmark.seal")
                    .font(.largeTitle)
                    .foregroundStyle(Theme.muted)
                Text(L("No certificates"))
                    .font(.headline)
                Text(L("This Apple ID has no development certificates to revoke."))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
        }
    }

    private func certRow(_ cert: DevCert) -> some View {
        PanelCard {
            VStack(alignment: .leading, spacing: 12) {
                HStack(alignment: .top, spacing: 12) {
                    Image(systemName: "seal")
                        .font(.title3)
                        .foregroundStyle(cert.isExpired ? Theme.warning : Theme.muted)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(cert.displayName)
                            .font(.subheadline.weight(.medium))
                        if let machine = cert.machineLabel {
                            Label(machine, systemImage: "desktopcomputer")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        if cert.isSigning {
                            Label(L("SideInstaller signs with this one"), systemImage: "checkmark.seal")
                                .font(.caption.weight(.medium))
                                .foregroundStyle(Theme.positive)
                        }
                        // Revoking this one stops SideInstaller from opening.
                        if cert.signedSideInstaller {
                            Label(L("SideInstaller itself is signed with this one"), systemImage: "exclamationmark.shield")
                                .font(.caption.weight(.medium))
                                .foregroundStyle(Theme.warning)
                        }
                    }
                    Spacer()
                    if cert.isExpired {
                        Text(L("Expired"))
                            .font(.caption.weight(.medium))
                            .foregroundStyle(Theme.warning)
                    }
                }

                if cert.expiresAt != nil || !cert.serialNumber.isEmpty {
                    VStack(alignment: .leading, spacing: 4) {
                        if let expiry = cert.expiresAt {
                            Label(L("Expires %@", expiry.formatted(
                                       Date.FormatStyle(date: .abbreviated, time: .omitted)
                                           .locale(Localizer.locale))),
                                  systemImage: "calendar")
                        }
                        if !cert.serialNumber.isEmpty {
                            Label(cert.serialNumber, systemImage: "number")
                                .lineLimit(1)
                                .truncationMode(.middle)
                        }
                    }
                    .font(.caption)
                    .foregroundStyle(.secondary)
                }

                HStack(spacing: 8) {
                    // Only this one's private key is on the iPhone (see `DevCert.isSigning`).
                    if cert.isSigning {
                        exportButton(cert)
                    }
                    revokeButton(cert)
                }
            }
        }
    }

    private func exportButton(_ cert: DevCert) -> some View {
        Button {
            exportPassword = ""
            pendingExport = cert
        } label: {
            HStack(spacing: 8) {
                if manager.exportingID == cert.id {
                    ProgressView().controlSize(.small)
                    Text(L("Exporting"))
                } else {
                    Image(systemName: "square.and.arrow.up")
                    Text(L("Export"))
                }
            }
            .font(.subheadline.weight(.medium))
            // Two side by side leave little room for "Exporting" in some languages.
            .lineLimit(1)
            .minimumScaleFactor(0.75)
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(SecondaryButtonStyle(), sound: .tap)
        .controlSize(.regular)
        .disabled(manager.isBusy)
    }

    private func revokeButton(_ cert: DevCert) -> some View {
        Button(role: .destructive) {
            pendingRevoke = cert
        } label: {
            HStack(spacing: 8) {
                if manager.revokingID == cert.id {
                    ProgressView().controlSize(.small)
                    Text(L("Revoking"))
                } else {
                    Image(systemName: "trash")
                    Text(L("Revoke"))
                }
            }
            .font(.subheadline.weight(.medium))
            // Two side by side leave little room for "Exporting" in some languages.
            .lineLimit(1)
            .minimumScaleFactor(0.75)
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(SecondaryButtonStyle(tint: Theme.negative), sound: .tap)
        .controlSize(.regular)
        .disabled(manager.isBusy)
    }

    // MARK: Export

    private func endExport() {
        pendingExport = nil
        exportPassword = ""
    }

    /// Offers the exported .p12 to Files, AirDrop or a signing app, then deletes
    /// it and its folder: it holds the private key.
    private func share(_ file: URL) {
        let folder = file.deletingLastPathComponent()
        // The password prompt may still be animating away.
        var top = UIApplication.shared.topViewController
        while let leaving = top, leaving.isBeingDismissed { top = leaving.presentingViewController }
        guard let top else {
            try? FileManager.default.removeItem(at: folder)
            return
        }
        let sheet = UIActivityViewController(activityItems: [file], applicationActivities: nil)
        sheet.completionWithItemsHandler = { _, _, _, _ in
            try? FileManager.default.removeItem(at: folder)
        }
        // On iPad the share sheet is a popover and needs an anchor.
        sheet.popoverPresentationController?.sourceView = top.view
        sheet.popoverPresentationController?.sourceRect = CGRect(x: top.view.bounds.midX, y: top.view.bounds.midY,
                                                                 width: 0, height: 0)
        top.present(sheet, animated: true)
    }
}

/// Certificates › Import Certificate: a .p12 holding one of the Apple ID's own
/// certificates, e.g. exported on another device, and its password. The import
/// answers with a popup once the sheet is gone. A certificate with a
/// provisioning profile goes through `CertificateImportSheet` instead.
struct AppleIDCertificateImportSheet: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var loc: Localizer
    @ObservedObject var manager: CertManager

    private struct Picked {
        let name: String
        let data: Data
    }

    @State private var p12: Picked?
    @State private var password = ""
    @State private var showPicker = false
    @State private var error: String?

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    HStack(spacing: 12) {
                        Image(systemName: "key")
                            .foregroundStyle(.secondary)
                            .frame(width: 24)
                        Text(L("Certificate"))
                        Spacer(minLength: 8)
                        Text(p12?.name ?? L("Value|None"))
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                            .truncationMode(.middle)
                    }
                    .font(.subheadline)
                    Button { showPicker = true } label: {
                        Label(L("Choose File"), systemImage: "folder")
                    }
                }
                Section {
                    SecureField(L("Password (optional)"), text: $password)
                        .startsWithLanguage()
                } footer: {
                    Text(L("The password chosen when the certificate was exported. Leave it empty if there was none."))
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
                    Button(L("Import")) {
                        if let p12 { manager.importCertificateFile(p12.data, password: password) }
                        dismiss()
                    }
                    .disabled(p12 == nil || manager.isBusy)
                }
            }
            .sheet(isPresented: $showPicker) {
                FileImporterRepresentableView(allowedContentTypes: [.pkcs12]) { take($0) }
                    .ignoresSafeArea()
            }
        }
    }

    /// Keeps the picked file when it can be a .p12. The picker hands over a
    /// copy, so nothing is security-scoped.
    private func take(_ urls: [URL]) {
        guard let url = urls.first else { return }
        guard let data = try? Data(contentsOf: url), LinkedCertificate.isPlausibleArchive(data) else {
            p12 = nil
            error = CertManager.unopenedFileMessage
            return
        }
        p12 = Picked(name: url.lastPathComponent, data: data)
        error = nil
    }
}

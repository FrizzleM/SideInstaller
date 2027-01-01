import CryptoKit
import SafariServices
import SwiftUI
import UIKit

// MARK: - Home Screen icons that open an app with JIT
//
// iOS lets no app put an icon on the Home Screen, but a configuration profile
// can: one with a Web Clip, whose address is SideInstaller's own link
// (`sideinstaller://jit?app=…`). Safari takes the profile from this iPhone's own
// address (`LocalShare`), and the user installs it in Settings. The same app's
// replaces the one before; deleting the icon, or the profile in Settings ›
// General › VPN & Device Management, takes it away. As siboot (home.py) and
// BariStore make them.

enum HomeScreenIcon {

    static let kind = "application/x-apple-aspen-config"
    private static let prefix = "com.frizzlem.sideinstaller.home"
    /// The side of a Web Clip's icon, in pixels.
    private static let side: CGFloat = 180

    /// The profile that puts an icon for the app with this `JITApp.id` on the
    /// Home Screen. Without a `picture` iOS draws one of its own.
    static func profile(for id: String, name: String, picture: Data?) throws -> Data {
        guard let link = DeepLink.jitLink(for: id) else { throw CocoaError(.coderInvalidValue) }
        // Colons aren't for an identifier; "lc:" marks an app in LiveContainer.
        let identifier = "\(prefix).\(id.replacingOccurrences(of: ":", with: "."))"
        var clip: [String: Any] = [
            "PayloadType": "com.apple.webClip.managed", "PayloadVersion": 1,
            "PayloadIdentifier": identifier + ".clip", "PayloadUUID": uuid(identifier + ".clip"),
            "PayloadDisplayName": name, "Label": name, "URL": link.absoluteString,
            "IsRemovable": true, "Precomposed": true,
            // As a web app of its own, which opens the link without a question.
            // In Safari it would ask every time.
            "FullScreen": true, "IgnoreManifestScope": true,
        ]
        if let picture { clip["Icon"] = picture }
        return try PropertyListSerialization.data(fromPropertyList: [
            "PayloadType": "Configuration", "PayloadVersion": 1, "PayloadIdentifier": identifier,
            "PayloadUUID": uuid(identifier), "PayloadDisplayName": "\(name) (JIT)",
            "PayloadOrganization": "SideInstaller", "PayloadContent": [clip],
        ] as [String: Any], format: .xml, options: 0)
    }

    /// Always the same for the same identifier, so a profile made again
    /// replaces the one before.
    private static func uuid(_ identifier: String) -> String {
        var bytes = Array(SHA256.hash(data: Data(identifier.utf8)).prefix(16))
        bytes[6] = bytes[6] & 0x0F | 0x50
        bytes[8] = bytes[8] & 0x3F | 0x80
        return NSUUID(uuidBytes: bytes).uuidString
    }

    /// `icon` with a bolt in its top right corner, so it isn't taken for the
    /// app's own.
    static func picture(_ icon: UIImage, bolt color: UIColor) -> Data {
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        // iOS fills what an icon leaves see-through with black.
        format.opaque = true
        let badge = CGRect(x: side - 73, y: 7, width: 66, height: 66)
        return UIGraphicsImageRenderer(size: CGSize(width: side, height: side), format: format).pngData { context in
            UIColor.white.setFill()
            context.fill(CGRect(x: 0, y: 0, width: side, height: side))
            icon.draw(in: CGRect(x: 0, y: 0, width: side, height: side))
            UIBezierPath(ovalIn: badge).fill()
            let settings = UIImage.SymbolConfiguration(pointSize: 40, weight: .semibold)
            guard let bolt = UIImage(systemName: "bolt.fill", withConfiguration: settings)?
                .withTintColor(color, renderingMode: .alwaysOriginal) else { return }
            bolt.draw(at: CGPoint(x: badge.midX - bolt.size.width / 2, y: badge.midY - bolt.size.height / 2))
        }
    }
}

/// A profile on its way to Safari, for as long as Safari is up.
struct HomeScreenProfile: Identifiable {
    let id = UUID()
    let appName: String
    let file: URL
    let share: LocalShare

    func close() {
        share.close()
        try? FileManager.default.removeItem(at: file)
    }
}

/// Safari inside SideInstaller, which keeps the profile's address open: with
/// Safari itself in front, iOS would suspend SideInstaller.
struct SafariView: UIViewControllerRepresentable {
    let url: URL
    let onDone: () -> Void

    func makeCoordinator() -> Coordinator { Coordinator(onDone: onDone) }

    func makeUIViewController(context: Context) -> SFSafariViewController {
        let safari = SFSafariViewController(url: url)
        safari.dismissButtonStyle = .done
        safari.delegate = context.coordinator
        return safari
    }

    func updateUIViewController(_ controller: SFSafariViewController, context: Context) {}

    final class Coordinator: NSObject, SFSafariViewControllerDelegate {
        private let onDone: () -> Void
        init(onDone: @escaping () -> Void) { self.onDone = onDone }
        func safariViewControllerDidFinish(_ controller: SFSafariViewController) { onDone() }
    }
}

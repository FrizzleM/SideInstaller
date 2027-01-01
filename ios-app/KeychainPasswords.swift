import Foundation

/// Passwords in this iPhone's keychain, filed under what they're for.
struct KeychainPasswords {
    let service: String

    /// When one can be read: while locked (after the first unlock since
    /// restart), since signing can run unattended, and on this iPhone only, so
    /// a backup can't carry it to another device.
    static let accessibility = kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly

    private func query(_ account: String) -> [String: Any] {
        [kSecClass as String: kSecClassGenericPassword,
         kSecAttrService as String: service,
         kSecAttrAccount as String: account]
    }

    func read(_ account: String) -> String? {
        var q = query(account)
        q[kSecReturnData as String] = true
        q[kSecMatchLimit as String] = kSecMatchLimitOne
        var out: CFTypeRef?
        guard SecItemCopyMatching(q as CFDictionary, &out) == errSecSuccess,
              let data = out as? Data else { return nil }
        return String(data: data, encoding: .utf8)
    }

    /// Returns nil on success, or the `OSStatus` that stopped the write.
    func write(_ password: String, for account: String) -> OSStatus? {
        let data = Data(password.utf8)
        let update = SecItemUpdate(query(account) as CFDictionary,
                                   [kSecValueData as String: data,
                                    kSecAttrAccessible as String: Self.accessibility] as CFDictionary)
        if update == errSecSuccess { return nil }
        guard update == errSecItemNotFound else { return update }
        var add = query(account)
        add[kSecValueData as String] = data
        add[kSecAttrAccessible as String] = Self.accessibility
        let status = SecItemAdd(add as CFDictionary, nil)
        return status == errSecSuccess ? nil : status
    }

    func delete(_ account: String) { SecItemDelete(query(account) as CFDictionary) }
}

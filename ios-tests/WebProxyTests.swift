import Foundation
import Testing
@testable import SideInstaller

/// Settings › Proxy: what's typed, what the Rust core gets, and what is kept.
@Suite("Proxy")
@MainActor
struct WebProxyTests {

    private func typed(_ server: String, kind: WebProxy.Kind = .http, user: String = "", password: String = "",
                       before: WebProxy? = nil) -> WebProxy? {
        WebProxy(kind: kind, server: server, user: user, password: password, before: before)
    }

    @Test("An address and a port are enough")
    func address() throws {
        let proxy = try #require(typed(" proxy.example:8080 "))
        #expect((proxy.kind, proxy.host, proxy.port) == (.http, "proxy.example", 8080))
        #expect(proxy.user == nil && proxy.password == nil)
        #expect(proxy.server == "proxy.example:8080")
        #expect(typed("10.0.0.2:1080", kind: .socks5)?.kind == .socks5)
        let six = try #require(typed("[fd00::2]:3128"))
        #expect(six.host == "fd00::2")
        #expect(six.server == "[fd00::2]:3128")
    }

    @Test("A whole address fills in the rest")
    func wholeAddress() throws {
        let proxy = try #require(typed("socks5://me:p%40ss@proxy.example:1080"))
        #expect((proxy.kind, proxy.host, proxy.port) == (.socks5, "proxy.example", 1080))
        #expect((proxy.user, proxy.password) == ("me", "p@ss"))
        #expect(typed("SOCKS5H://proxy.example:1080/")?.kind == .socks5)
        // The fields go before what the address says.
        #expect(typed("http://me:secret@proxy.example:80", user: "you", password: "other")?.user == "you")
    }

    @Test("What isn't the address of a proxy isn't taken", arguments: [
        "", "proxy.example", ":8080", "proxy.example:0", "proxy.example:99999", "ftp://proxy.example:21",
        "https://proxy.example:443", "proxy.example:8080/path", "proxy.example:8080?x=1", "two words:80",
    ])
    func refused(_ server: String) {
        #expect(typed(server) == nil)
    }

    @Test("A password that isn't typed again stays only while the rest does")
    func keptPassword() throws {
        let before = try #require(typed("proxy.example:8080", user: "me", password: "secret"))
        #expect(typed("proxy.example:8080", user: "me", before: before)?.password == "secret")
        #expect(typed("proxy.example:8080", user: "me", password: "new", before: before)?.password == "new")
        #expect(typed("proxy.example:8081", user: "me", before: before)?.password == "")
        #expect(typed("other.example:8080", user: "me", before: before)?.password == "")
        #expect(typed("proxy.example:8080", user: "you", before: before)?.password == "")
        #expect(typed("proxy.example:8080", kind: .socks5, user: "me", before: before)?.password == "")
        #expect(typed("proxy.example:8080", before: before)?.password == nil)
    }

    @Test("SOCKS5 takes no longer name or password")
    func tooLong() {
        #expect(typed("proxy.example:1080", kind: .socks5, user: String(repeating: "a", count: 256)) == nil)
        #expect(typed("proxy.example:1080", kind: .socks5, user: String(repeating: "a", count: 255)) != nil)
    }

    @Test("The Rust core gets what it reads")
    func json() throws {
        let proxy = try #require(typed("proxy.example:8080", kind: .socks5, user: "me", password: "p\"ss"))
        let json = try #require(proxy.json)
        let read = try #require(try JSONSerialization.jsonObject(with: Data(json.utf8)) as? [String: Any])
        #expect(read["kind"] as? String == "socks5")
        #expect(read["host"] as? String == "proxy.example")
        #expect(read["port"] as? Int == 8080)
        #expect((read["user"] as? String, read["password"] as? String) == ("me", "p\"ss"))
    }

    @Test("Requests go through it while it's on, and as before otherwise")
    func session() throws {
        defer { Web.use(nil) }
        #expect(Web.session === URLSession.shared)
        Web.use(typed("127.0.0.1:9"))
        #expect(Web.session !== URLSession.shared)
        #expect(Web.session.configuration.proxyConfigurations.count == 1)
        #expect(Web.configuration.proxyConfigurations.count == 1)
        Web.use(nil)
        #expect(Web.session === URLSession.shared)
        #expect(Web.configuration.proxyConfigurations.isEmpty)
    }

    @Test("A proxy that can't be reached says so")
    func unreachable() async throws {
        // Nothing listens there.
        let proxy = try #require(typed("127.0.0.1:9"))
        await #expect(throws: WebProxy.Failure.unreachable) {
            try await Task.detached { _ = try proxy.answers() }.value
        }
    }

    @Test("The one that's kept is there again, off unless it was on")
    func kept() throws {
        let defaults = try #require(UserDefaults(suiteName: "WebProxyTests"))
        let secrets = KeychainPasswords(service: "WebProxyTests")
        defer {
            defaults.removePersistentDomain(forName: "WebProxyTests")
            secrets.delete("proxy")
        }
        #expect(ProxySettings(secrets: secrets, defaults: defaults).proxy == nil)
        let proxy = try #require(typed("proxy.example:8080", user: "me", password: "secret"))
        let json = try #require(proxy.json)
        guard secrets.write(json, for: "proxy") == nil else { return }  // no keychain in this simulator
        let there = ProxySettings(secrets: secrets, defaults: defaults)
        #expect(there.proxy == proxy)
        #expect(!there.isOn)
        defaults.set(true, forKey: "usesProxy")
        #expect(ProxySettings(secrets: secrets, defaults: defaults).isOn)
    }
}

import Foundation
import Testing
@testable import SideInstaller

/// A file handed to another app from this iPhone's own address, as
/// LiveContainer and Safari ask for it.
@Suite("Files served to another app")
struct LocalShareTests {

    private func file(_ data: Data) throws -> URL {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("LocalShareTests-\(UUID().uuidString)")
        try data.write(to: url)
        return url
    }

    @Test("It's served whole at its own address, as often as it's asked for, and nowhere else")
    func served() async throws {
        let data = Data((0..<1_500_000).map { UInt8(truncatingIfNeeded: $0 &* 31) })
        let path = try file(data)
        defer { try? FileManager.default.removeItem(at: path) }
        let share = try await LocalShare.open(path, named: "My App.ipa", kind: "application/x-test", headers: ["X-Test": "yes"])
        defer { share.close() }
        #expect(share.url.host() == "127.0.0.1")
        #expect(share.progress == LocalShare.Progress())
        let session = URLSession(configuration: .ephemeral)
        for round in 1...2 {
            let (got, response) = try await session.data(from: share.url)
            #expect(got == data)
            #expect((response as? HTTPURLResponse)?.value(forHTTPHeaderField: "Content-Type") == "application/x-test")
            #expect((response as? HTTPURLResponse)?.value(forHTTPHeaderField: "X-Test") == "yes")
            for _ in 0..<40 where share.progress.times < round { try await Task.sleep(for: .milliseconds(25)) }
            #expect(share.progress == LocalShare.Progress(asked: round, sent: Int64(data.count), times: round))
        }
        let elsewhere = share.url.deletingLastPathComponent().appendingPathComponent("Other.ipa")
        let (nothing, refusal) = try await session.data(from: elsewhere)
        #expect(nothing.isEmpty)
        #expect((refusal as? HTTPURLResponse)?.statusCode == 404)
        #expect(share.progress.asked == 2)
    }

    @Test("Once closed, nobody gets it")
    func closed() async throws {
        let path = try file(Data("x".utf8))
        defer { try? FileManager.default.removeItem(at: path) }
        let share = try await LocalShare.open(path, named: "x")
        share.close()
        try await Task.sleep(for: .milliseconds(100))
        await #expect(throws: (any Error).self) {
            _ = try await URLSession(configuration: .ephemeral).data(from: share.url)
        }
    }

    @Test("LiveContainer's link carries the whole address")
    func liveContainerLink() throws {
        let ipa = URL(string: "https://example.com/App.ipa?token=a&sig=b%20c")!
        let link = try #require(LiveContainerInstall.link(for: ipa))
        let items = try #require(URLComponents(url: link, resolvingAgainstBaseURL: false)?.queryItems)
        #expect(items.count == 1)
        #expect(items[0].value == ipa.absoluteString)
        #expect(LiveContainerInstall.fileName("Example: Deluxe/2") == "Example_ Deluxe_2.ipa")
        #expect(LiveContainerInstall.fileName("...") == "App.ipa")
    }
}

import Foundation
import Testing
@testable import SideInstaller

@Suite("My apps sorting")
struct MyAppsSortTests {
    @Test("Sort by name, expiry and default order; unknown expiry always last")
    func orders() {
        let now = Date(timeIntervalSince1970: 1_000)
        let items = [
            MyAppsSortKey(id: "b", name: "Beta", expiry: nil),
            MyAppsSortKey(id: "c", name: "Charlie", expiry: now),
            MyAppsSortKey(id: "a", name: "Alpha", expiry: now.addingTimeInterval(1_000))
        ]
        #expect(MyAppsSort.original.ordered(items, key: { $0 }).map(\.id) == ["b", "c", "a"])
        #expect(MyAppsSort.nameAscending.ordered(items, key: { $0 }).map(\.id) == ["a", "b", "c"])
        #expect(MyAppsSort.nameDescending.ordered(items, key: { $0 }).map(\.id) == ["c", "b", "a"])
        #expect(MyAppsSort.expirySoonest.ordered(items, key: { $0 }).map(\.id) == ["c", "a", "b"])
        #expect(MyAppsSort.expiryLatest.ordered(items, key: { $0 }).map(\.id) == ["a", "c", "b"])
    }

    @Test("Sort ties deterministically by identifier")
    func ties() {
        let items = [
            MyAppsSortKey(id: "z", name: "Same", expiry: nil),
            MyAppsSortKey(id: "a", name: "Same", expiry: nil)
        ]
        for sort in MyAppsSort.allCases where sort != .original {
            #expect(sort.ordered(items, key: { $0 }).map(\.id) == ["a", "z"])
        }
    }
}

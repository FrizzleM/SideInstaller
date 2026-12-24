import Foundation
import Testing
@testable import SideInstaller

/// The account an edited Apple ID would double.
@Suite("Saved Apple IDs")
struct AccountStoreTests {

    private let first = SavedAccount(appleID: "first@example.com")
    private let second = SavedAccount(appleID: "second@example.com")

    @Test("An edit to another account's email finds that account, whatever the case")
    func found() {
        let accounts = [first, second]
        #expect(AccountStore.twin(of: "second@example.com", in: accounts, besides: first.id) == second)
        #expect(AccountStore.twin(of: " Second@Example.COM\n", in: accounts, besides: first.id) == second)
    }

    @Test("The account being edited isn't its own twin")
    func itself() {
        let accounts = [first, second]
        #expect(AccountStore.twin(of: "first@example.com", in: accounts, besides: first.id) == nil)
        #expect(AccountStore.twin(of: "FIRST@example.com", in: accounts, besides: first.id) == nil)
    }

    @Test("An email nobody has finds nothing")
    func unknown() {
        #expect(AccountStore.twin(of: "third@example.com", in: [first, second], besides: first.id) == nil)
        #expect(AccountStore.twin(of: "second@example.com", in: [], besides: first.id) == nil)
    }

    @Test("A second row saved for one email by an earlier version is found from either")
    func doubled() {
        let copy = SavedAccount(appleID: "First@example.com")
        let accounts = [first, copy]
        #expect(AccountStore.twin(of: "first@example.com", in: accounts, besides: first.id) == copy)
        #expect(AccountStore.twin(of: "first@example.com", in: accounts, besides: copy.id) == first)
    }
}

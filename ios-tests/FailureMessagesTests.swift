import Foundation
import Testing
@testable import SideInstaller

/// Which message a failure gets, from the raw error text alone.
@Suite("Failure messages")
struct FailureMessagesTests {

    // MARK: A signing request that never reached Apple

    /// The error of #217, as the report showed it.
    private let signingTimedOut = "sign_app failed:   ● Failed to list app IDs for the developer team  ├ vendor/isideload/src/sideload/application.rs:326  │  ● Failed to list developer app IDs  ├ vendor/isideload/src/dev/app_ids.rs:94  │  ● error sending request for url (https://developerservices2.apple.com/services/QH65B2/ios/listAppIds.action?clientId=X)  ╰ vendor/isideload/src/dev/developer_session.rs:116  ↳ cause: client error (Connect): tcp connect error: Operation timed out (os error 60)"

    @Test("A connect timeout while signing is a lost connection")
    func signingUnreachable() {
        #expect(Engine.isSigningUnreachableError(signingTimedOut))
        #expect(Engine.isSigningUnreachableError(
            "● error sending request for url (https://developerservices2.apple.com/x)\n ↳ cause: client error (Connect): dns error: failed to lookup address information"))
    }

    @Test("Apple's own answers while signing aren't a lost connection")
    func signingAnswered() {
        #expect(!Engine.isSigningUnreachableError(
            "sign_app failed: ● Failed to register app ID ● Developer error 9120: You already have a current iOS Development certificate or a pending certificate request."))
        #expect(!Engine.isSigningUnreachableError("sign_app failed: ● Device registration failed ● HTTP 500"))
        // A request that failed some other way keeps its own error.
        #expect(!Engine.isSigningUnreachableError("● error sending request for url (https://x)\n ↳ cause: builder error"))
    }

    // MARK: Why Apple's sign-in server couldn't be reached

    @Test("The cause line of a sign-in that never reached Apple")
    func unreachableCause() {
        let raw = "login failed: ● Failed to fetch URL Bag ● error sending request for url (https://gsa.apple.com/grandslam/GsService2/lookup)\n ↳ cause: client error (Connect): dns error: failed to lookup address information: nodename nor servname provided, or not known"
        #expect(Engine.appleUnreachableCause(raw)
            == "client error (Connect): dns error: failed to lookup address information: nodename nor servname provided, or not known")
        #expect(Engine.appleUnreachableCause(raw + "\nanother line") == Engine.appleUnreachableCause(raw))
    }

    @Test("No cause line, no cause")
    func unreachableWithoutCause() {
        #expect(Engine.appleUnreachableCause("login failed: ● Failed to fetch URL Bag") == nil)
        #expect(Engine.appleUnreachableCause("x\n ↳ cause:   ") == nil)
    }

    @Test("A long cause is cut at 200 characters")
    func unreachableCauseIsCapped() {
        let cause = Engine.appleUnreachableCause("x\n ↳ cause: " + String(repeating: "a", count: 500))
        #expect(cause?.count == 200)
    }

    // MARK: A banned provisioning profile

    @Test("A banned profile is told from other refusals, and explains itself")
    func bannedProfile() {
        let banned = #"idevice FFI error code=203 sub=0: ApplicationVerificationFailed("Failed to verify code signature of /private/var/installd/Library/Caches/com.apple.mobile.installd.staging/temp.x/extracted/A.app : 0xe8008024 (The provisioning profile is banned.)")"#
        #expect(Engine.isBannedProfile(banned))
        #expect(!Engine.isRefusedCertificate(banned))
        #expect(!Engine.isAppLimitError(banned))
        // App IDs for its extensions wouldn't help, and a free Apple ID has few.
        #expect(!Engine.mayBeSharedProfiles(banned))
        for other in ["0xe8008015 (A valid provisioning profile for this executable was not found.)",
                      "0xe8008018 (The identity used to sign the executable is no longer valid.)"] {
            #expect(!Engine.isBannedProfile("ApplicationVerificationFailed: " + other))
        }
        #expect(Engine.mayBeSharedProfiles("ApplicationVerificationFailed: 0xe8008015 (A valid provisioning profile for this executable was not found.)"))

        let message = Engine.bannedProfile().errorDescription ?? ""
        #expect(message.contains("0xe8008024"))
        #expect(ErrorHelp.isExplained(message))
    }

    // MARK: Apple's "environment mismatch" at sign-in

    /// The error of #223.
    private let mismatch = "login failed:   ● Failed to log in to Apple ID  ├ vendor/isideload/src/auth/apple_account.rs:247  │  ● GrandSlam error during initial login request  ├ vendor/isideload/src/auth/apple_account.rs:914  │  ● Auth error -29004: This action could not be completed due to possible environment mismatch.  ╰ vendor/isideload/src/auth/grandslam.rs:334"
    private let wrongPassword = "login failed: ● Auth error -22406: Your Apple ID or password was incorrect."

    @Test("-29004 is told apart from an answer about the account")
    func environmentMismatch() {
        #expect(Engine.isAppleEnvironmentMismatch(mismatch))
        #expect(!Engine.isAppleEnvironmentMismatch(wrongPassword))
        #expect(!Engine.isAppleEnvironmentMismatch("login failed: ● HTTP 503 Service Temporarily Unavailable"))
        #expect(AnisetteServer.SignInFailures.weight(of: mismatch) == 1)
        #expect(AnisetteServer.SignInFailures.weight(of: wrongPassword) == 2)
    }

    @Test("An answer about the account from another server is shown over -29004")
    func accountAnswerWins() {
        var failures = AnisetteServer.SignInFailures()
        failures.failed("https://a.example", error: mismatch)
        failures.failed("https://b.example", error: wrongPassword)
        #expect(failures.shown?.error == wrongPassword)

        var onlyMismatch = AnisetteServer.SignInFailures()
        onlyMismatch.failed("https://a.example", error: mismatch)
        onlyMismatch.failed("https://b.example", error: mismatch)
        #expect(onlyMismatch.shown?.server == "https://a.example")
    }

    @Test("-29004 with a server picked in Settings points to Auto")
    func environmentMismatchWithPinnedServer() {
        let message = Engine.appleEnvironmentMismatchMessage
        let autoHint = L("Only the server picked in Settings › Anisette Server was tried. Choose Auto there to let SideInstaller try the others when one fails.")
        #expect(Engine.appleEnvironmentMismatchFailure(auto: true) == message)

        let pinned = Engine.appleEnvironmentMismatchFailure(auto: false)
        #expect(pinned.hasPrefix(message))
        #expect(pinned.hasSuffix(autoHint))
        #expect(pinned != message)
    }

    // MARK: Credentials Apple rejects

    /// As the activity log of an iPhone on iOS 27.3 showed it on 2026-12-25, for
    /// an address that was right.
    private let refusedAtInit = "login failed: \n ● Failed to log in to Apple ID\n ├ vendor/isideload/src/auth/apple_account.rs:259\n │\n ● GrandSlam error during initial login request\n ├ vendor/isideload/src/auth/apple_account.rs:988\n │\n ● Auth error -20970: Your account information was entered incorrectly.\n ╰ vendor/isideload/src/auth/grandslam.rs:347"

    @Test("-20970 stops the sign-in without blaming the password")
    func refusedBeforeThePassword() {
        // Still a credential error, so no other server is tried.
        #expect(Engine.isCredentialError(refusedAtInit))
        let message = Engine.credentialErrorMessage(for: refusedAtInit)
        #expect(message.contains("-20970"))
        #expect(message != Engine.credentialErrorMessage(for: wrongPassword))
    }

    @Test("-20970 with the serial number Apple refuses set by hand points to the client config")
    func refusedSerialNumberSetByHand() {
        let hint = L("You set the client config by hand, and Apple may not take it. Reset it in Settings › Anisette Server › Client config.")
        var config = AnisetteClientConfig()
        let plain = Engine.credentialErrorMessage(for: refusedAtInit, config: config)
        #expect(!plain.contains(hint))
        config[.customSerialNumber] = SideStoreAnisetteHandoff.retiredSerialNumber
        #expect(Engine.credentialErrorMessage(for: refusedAtInit, config: config) == plain + " " + hint)
        #expect(!Engine.credentialErrorMessage(for: wrongPassword, config: config).contains(hint))
        // Another one is taken: then it's the address.
        config[.customSerialNumber] = SideStoreAnisetteHandoff.serialNumber
        #expect(Engine.credentialErrorMessage(for: refusedAtInit, config: config) == plain)
    }

    @Test("A wrong password keeps its message")
    func wrongPasswordMessage() {
        let message = Engine.credentialErrorMessage(for: wrongPassword)
        #expect(message.hasPrefix(L("Incorrect Apple ID or password. Check your Apple Account email and password, then try again.")))
        #expect(!message.contains("-20970"))
    }

    // MARK: A pairing port that answers nobody

    @Test("An iPhone that can pair with itself is told to, and both name the port")
    func takenAdvice() {
        let selfPair = DeviceConnection.takenAdvice(deviceIP: "10.7.0.1", port: 49152, canSelfPair: true)
        let older = DeviceConnection.takenAdvice(deviceIP: "10.7.0.1", port: 49152, canSelfPair: false)
        #expect(selfPair.contains("10.7.0.1:49152"))
        #expect(older.contains("10.7.0.1:49152"))
        #expect(selfPair != older)
    }
}

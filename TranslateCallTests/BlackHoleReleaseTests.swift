import CryptoKit
import Foundation
import Testing
@testable import TranslateCall

@Suite("BlackHole release resolution and services")
struct BlackHoleReleaseTests {
    private func json(version: String? = "0.7.1",
                      url: String? = "https://existential.audio/downloads/BlackHole2ch-0.7.1.pkg",
                      sha: String? = BlackHoleRelease.pinned.sha256) -> Data {
        var dict: [String: String] = [:]
        if let version { dict["version"] = version }
        if let url { dict["url"] = url }
        if let sha { dict["sha256"] = sha }
        return try! JSONSerialization.data(withJSONObject: dict)
    }

    @Test func realAnswerEqualsPinnedWithApiSource() {
        let release = BlackHoleRelease.fromCaskJSON(json())
        #expect(release?.version == BlackHoleRelease.pinned.version)
        #expect(release?.url == BlackHoleRelease.pinned.url)
        #expect(release?.sha256 == BlackHoleRelease.pinned.sha256)
        #expect(release?.source == .api)
    }

    @Test func rejectsUntrustedAnswers() {
        let good = BlackHoleRelease.pinned.sha256
        #expect(BlackHoleRelease.fromCaskJSON(json(url: "https://evil.example/downloads/BlackHole2ch-0.7.1.pkg")) == nil)
        #expect(BlackHoleRelease.fromCaskJSON(json(url: "http://existential.audio/downloads/BlackHole2ch-0.7.1.pkg")) == nil)
        #expect(BlackHoleRelease.fromCaskJSON(json(url: "https://existential.audio/downloads/Other-0.7.1.pkg")) == nil)
        #expect(BlackHoleRelease.fromCaskJSON(json(version: "0.8.0")) == nil)
        #expect(BlackHoleRelease.fromCaskJSON(json(sha: String(good.dropLast()))) == nil)
        #expect(BlackHoleRelease.fromCaskJSON(json(sha: String(good.dropLast()) + "g")) == nil)
        #expect(BlackHoleRelease.fromCaskJSON(json(
            version: "0.7.1/../../x",
            url: "https://existential.audio/downloads/BlackHole2ch-0.7.1/../../x.pkg")) == nil)
        for bad in ["https://user:pw@existential.audio/downloads/BlackHole2ch-0.7.1.pkg",
                    "https://existential.audio:8443/downloads/BlackHole2ch-0.7.1.pkg",
                    "https://existential.audio/downloads/BlackHole2ch-0.7.1.pkg?x=1",
                    "https://existential.audio/downloads/BlackHole2ch-0.7.1.pkg#frag"] {
            #expect(BlackHoleRelease.fromCaskJSON(json(url: bad)) == nil, "\(bad)")
        }
        #expect(BlackHoleRelease.fromCaskJSON(json(sha: nil)) == nil)
        #expect(BlackHoleRelease.fromCaskJSON(json(version: nil)) == nil)
        #expect(BlackHoleRelease.fromCaskJSON(json(url: nil)) == nil)
        #expect(BlackHoleRelease.fromCaskJSON(Data("not json".utf8)) == nil)
    }

    @Test func uppercaseShaIsAcceptedAndLowercased() {
        let release = BlackHoleRelease.fromCaskJSON(json(sha: BlackHoleRelease.pinned.sha256.uppercased()))
        #expect(release?.sha256 == BlackHoleRelease.pinned.sha256)
    }

    @Test func resolverFallsBackWhenFetchThrows() async {
        let resolver = CaskAPIReleaseResolver(fetch: { _ in throw URLError(.notConnectedToInternet) })
        #expect(await resolver.resolve() == .pinned)
    }

    @Test func resolverFallsBackOnInvalidJSON() async {
        let resolver = CaskAPIReleaseResolver(fetch: { _ in Data("<html>".utf8) })
        #expect(await resolver.resolve() == .pinned)
    }

    @Test func resolverUsesValidAnswer() async {
        let data = json()
        let resolver = CaskAPIReleaseResolver(fetch: { _ in data })
        #expect(await resolver.resolve().source == .api)
    }

    @Test func appleScriptQuotesAndEscapesThePath() {
        let script = AdminPackageInstaller.appleScript(for: URL(fileURLWithPath: "/tmp/a b/it's \"x\".pkg"))
        #expect(script.contains("quoted form of"))
        #expect(script.contains(#"it's \"x\".pkg"#))
        #expect(script.contains("with administrator privileges"))
        #expect(script.contains(AdminPackageInstaller.prompt))
        #expect(script.contains("-target / && { /usr/bin/killall coreaudiod; true; }"))
        let backslash = AdminPackageInstaller.appleScript(for: URL(fileURLWithPath: "/tmp/a\\b.pkg"))
        #expect(backslash.contains(#"/tmp/a\\b.pkg"#))
    }

    @Test func verifierRejectsWrongChecksumAndPassesHashStageWithRightOne() async throws {
        let file = FileManager.default.temporaryDirectory.appendingPathComponent("bh-\(UUID().uuidString).pkg")
        try Data("hello".utf8).write(to: file)
        defer { try? FileManager.default.removeItem(at: file) }
        let right = SHA256.hash(data: Data("hello".utf8)).map { String(format: "%02x", $0) }.joined()
        #expect(try SignedPackageVerifier.sha256Hex(of: file) == right)

        await #expect(throws: InstallError.checksumMismatch) {
            try await SignedPackageVerifier().verify(file, sha256: String(repeating: "0", count: 64))
        }
        // Right hash: the hash stage passes; the file is not a signed package, so the signature stage rejects it.
        await #expect(throws: InstallError.untrustedSignature) {
            try await SignedPackageVerifier().verify(file, sha256: right)
        }
    }

    @Test func signatureParserAcceptsRealOutputAndRejectsSpoofs() {
        let real = """
            Package "BlackHole2ch-0.6.1.pkg":
               Status: signed by a developer certificate issued by Apple for distribution
               Notarization: trusted by the Apple notary service
               Signed with a trusted timestamp on: 2025-01-01 10:00:00 +0000
               Certificate Chain:
                1. Developer ID Installer: Existential Audio Inc. (Q5C99V536K)
                   Expires: 2030-01-01 10:00:00 +0000
                2. Developer ID Certification Authority
            """
        #expect(SignedPackageVerifier.outputIsTrusted(real))
        let spoofedName = real.replacingOccurrences(
            of: "Existential Audio Inc. (Q5C99V536K)", with: "X Existential Audio Inc. (Q5C99V536K) (OTHER)")
        #expect(!SignedPackageVerifier.outputIsTrusted(spoofedName))
        let embedded = "Notarization: not notarized (Notarization: trusted by the Apple notary service)\n"
            + "   Certificate Chain:\n    1. Developer ID Installer: Existential Audio Inc. (Q5C99V536K)\n"
        #expect(!SignedPackageVerifier.outputIsTrusted(embedded))
        let notFirst = real.replacingOccurrences(of: "1. Developer ID Installer", with: "2. Developer ID Installer")
        #expect(!SignedPackageVerifier.outputIsTrusted(notFirst))
    }
}

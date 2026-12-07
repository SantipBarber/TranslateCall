import Combine
import Foundation
import Testing
@testable import TranslateCall

private struct FakeResolver: BlackHoleReleaseResolving {
    func resolve() async -> BlackHoleRelease { .pinned }
}

/// Records calls; can hold `download` until `release()` is called.
private actor FakeDownloader: PackageDownloading {
    private(set) var calls = 0
    private(set) var directories: [URL] = []
    private let error: Error?
    private var failures: Int
    private let gated: Bool
    private var gate: CheckedContinuation<Void, Never>?
    private var released = false

    init(error: Error? = nil, failures: Int = .max, gated: Bool = false) {
        self.error = error
        self.failures = failures
        self.gated = gated
    }

    func download(_ url: URL, to directory: URL) async throws -> URL {
        calls += 1
        directories.append(directory)
        if gated, !released {
            await withCheckedContinuation { gate = $0 }
        }
        if let error, failures > 0 {
            failures -= 1
            throw error
        }
        let file = directory.appendingPathComponent("BlackHole.pkg")
        try Data("pkg".utf8).write(to: file)
        return file
    }

    func release() {
        released = true
        gate?.resume()
        gate = nil
    }
}

private actor FakeVerifier: PackageVerifying {
    private(set) var calls = 0
    private let error: Error?
    init(error: Error? = nil) { self.error = error }
    func verify(_ file: URL, sha256: String) async throws {
        calls += 1
        if let error { throw error }
    }
}

private actor FakeInstaller: PrivilegedPackageInstalling {
    private(set) var files: [URL] = []
    private let error: Error?
    init(error: Error? = nil) { self.error = error }
    func install(_ file: URL) async throws {
        files.append(file)
        if let error { throw error }
    }
}

@Suite("BlackHoleInstaller state machine")
@MainActor
struct BlackHoleInstallerTests {
    private let root: URL

    init() throws {
        root = FileManager.default.temporaryDirectory
            .appendingPathComponent("BlackHoleInstallerTests-\(UUID().uuidString)")
        try FileManager.default.createDirectory(at: root, withIntermediateDirectories: true)
    }

    private func runDirectories() -> [String] {
        ((try? FileManager.default.contentsOfDirectory(atPath: root.path)) ?? [])
            .filter { $0.hasPrefix("TranslateCall-BlackHole-") }
    }

    private func make(downloader: FakeDownloader = FakeDownloader(),
                      verifier: FakeVerifier = FakeVerifier(),
                      installer: FakeInstaller = FakeInstaller(),
                      onInstalled: @escaping @MainActor () -> Void = {}) -> BlackHoleInstaller {
        BlackHoleInstaller(resolver: FakeResolver(), downloader: downloader, verifier: verifier,
                           installer: installer, temporaryRoot: root, onInstalled: onInstalled)
    }

    private let securityReason = "The downloaded installer didn't pass the security check, so it wasn't installed."

    @Test func happyPathWalksThroughPhasesAndCleansUp() async throws {
        let installer = FakeInstaller()
        var installed = 0
        let sut = make(installer: installer, onInstalled: { installed += 1 })
        var phases: [BlackHoleInstaller.Phase] = []
        let cancellable = sut.$phase.sink { phases.append($0) }
        await sut.install()
        cancellable.cancel()
        #expect(phases == [.idle, .downloading, .verifying, .installing, .idle])
        #expect(installed == 1)
        let files = await installer.files
        #expect(files.count == 1)
        #expect(files.first?.lastPathComponent == "BlackHole.pkg")
        #expect(runDirectories().isEmpty)
    }

    @Test(arguments: [InstallError.checksumMismatch, InstallError.untrustedSignature])
    func verificationFailureStopsBeforeInstall(error: InstallError) async {
        let installer = FakeInstaller()
        var installed = 0
        let sut = make(verifier: FakeVerifier(error: error), installer: installer, onInstalled: { installed += 1 })
        await sut.install()
        #expect(sut.phase == .failed(securityReason))
        #expect(await installer.files.isEmpty)
        #expect(installed == 0)
        #expect(runDirectories().isEmpty)
    }

    @Test func downloadFailureFails() async {
        let verifier = FakeVerifier()
        let sut = make(downloader: FakeDownloader(error: URLError(.notConnectedToInternet)), verifier: verifier)
        await sut.install()
        #expect(sut.phase == .failed("Couldn't download BlackHole. Check your internet connection."))
        #expect(await verifier.calls == 0)
        #expect(runDirectories().isEmpty)
    }

    @Test func cancelledReturnsToIdle() async {
        var installed = 0
        let sut = make(installer: FakeInstaller(error: InstallError.cancelled), onInstalled: { installed += 1 })
        await sut.install()
        #expect(sut.phase == .idle)
        #expect(installed == 0)
        #expect(runDirectories().isEmpty)
    }

    @Test func installerFailureFails() async {
        let sut = make(installer: FakeInstaller(error: InstallError.installerFailed("x")))
        await sut.install()
        #expect(sut.phase == .failed("The installer didn't finish."))
        #expect(runDirectories().isEmpty)
    }

    @Test func secondInstallWhileRunningIsIgnored() async {
        let downloader = FakeDownloader(gated: true)
        let sut = make(downloader: downloader)
        let first = Task { await sut.install() }
        #expect(await waitUntil { await downloader.calls == 1 })
        await sut.install()
        #expect(await downloader.calls == 1)
        #expect(sut.phase == .downloading)
        await downloader.release()
        await first.value
        #expect(await downloader.calls == 1)
        #expect(sut.phase == .idle)
        #expect(runDirectories().isEmpty)
    }

    @Test func installFromFailedStartsAgain() async {
        let downloader = FakeDownloader(error: URLError(.timedOut), failures: 1)
        var installed = 0
        let sut = make(downloader: downloader, onInstalled: { installed += 1 })
        await sut.install()
        guard case .failed = sut.phase else { Issue.record("expected failed"); return }
        await sut.install()
        #expect(await downloader.calls == 2)
        #expect(sut.phase == .idle)
        #expect(installed == 1)
        #expect(runDirectories().isEmpty)
    }

    @Test func downloadCancellationReturnsToIdle() async {
        let sut = make(downloader: FakeDownloader(error: URLError(.cancelled)))
        await sut.install()
        #expect(sut.phase == .idle)
    }
}

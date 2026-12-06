import Combine
import Foundation
import os

/// Drives resolve → download → verify → install of the BlackHole 2ch package (REQ-BH-01…10).
@MainActor
final class BlackHoleInstaller: ObservableObject {
    enum Phase: Equatable {
        case idle, downloading, verifying, installing
        case failed(String)
    }

    @Published private(set) var phase: Phase = .idle

    private let resolver: any BlackHoleReleaseResolving
    private let downloader: any PackageDownloading
    private let verifier: any PackageVerifying
    private let installer: any PrivilegedPackageInstalling
    private let temporaryRoot: URL
    private let onInstalled: @MainActor () -> Void
    private let logger = Logger(subsystem: LogExporter.subsystem, category: "Setup")

    init(resolver: any BlackHoleReleaseResolving,
         downloader: any PackageDownloading,
         verifier: any PackageVerifying,
         installer: any PrivilegedPackageInstalling,
         temporaryRoot: URL = FileManager.default.temporaryDirectory,
         onInstalled: @escaping @MainActor () -> Void = {}) {
        self.resolver = resolver
        self.downloader = downloader
        self.verifier = verifier
        self.installer = installer
        self.temporaryRoot = temporaryRoot
        self.onInstalled = onInstalled
    }

    static func live(onInstalled: @escaping @MainActor () -> Void) -> BlackHoleInstaller {
        BlackHoleInstaller(
            resolver: CaskAPIReleaseResolver(),
            downloader: URLSessionPackageDownloader(),
            verifier: SignedPackageVerifier(),
            installer: AdminPackageInstaller(),
            onInstalled: onInstalled)
    }

    /// Runs one install. Ignored while a run is in progress; allowed from `idle` and `failed`.
    func install() async {
        switch phase {
        case .idle, .failed: break
        case .downloading, .verifying, .installing: return
        }
        // Set before the first suspension so a second call cannot slip in.
        phase = .downloading

        let directory = temporaryRoot.appendingPathComponent("TranslateCall-BlackHole-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: directory) }

        let release = await resolver.resolve()
        let tag = "version \(release.version) (source \(release.source == .api ? "api" : "pinned"))"
        logger.notice("BlackHole install: resolved \(tag, privacy: .public)")

        let file: URL
        do {
            try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true,
                                                    attributes: [.posixPermissions: 0o700])
            logger.notice("BlackHole install: downloading \(tag, privacy: .public)")
            file = try await downloader.download(release.url, to: directory)
        } catch {
            if error is CancellationError || (error as? URLError)?.code == .cancelled {
                logger.notice("BlackHole install: download cancelled, \(tag, privacy: .public)")
                phase = .idle
            } else {
                fail("download", tag, error, "Couldn't download BlackHole. Check your internet connection.")
            }
            return
        }

        phase = .verifying
        logger.notice("BlackHole install: verifying \(tag, privacy: .public)")
        do {
            try await verifier.verify(file, sha256: release.sha256)
        } catch {
            fail("verification", tag, error,
                 "The downloaded installer didn't pass the security check, so it wasn't installed.")
            return
        }

        phase = .installing
        logger.notice("BlackHole install: installing \(tag, privacy: .public)")
        do {
            try await installer.install(file)
        } catch InstallError.cancelled {
            logger.notice("BlackHole install: cancelled by the user, \(tag, privacy: .public)")
            phase = .idle
            return
        } catch {
            fail("installer", tag, error, "The installer didn't finish.")
            return
        }

        logger.notice("BlackHole install: installed \(tag, privacy: .public)")
        phase = .idle
        onInstalled()
    }

    /// Logs the raw error (never shown in the UI) and moves to `failed` with the user-facing reason.
    private func fail(_ stage: String, _ tag: String, _ error: Error, _ reason: String) {
        let detail = String(describing: error)
        logger.error("""
            BlackHole install: \(stage, privacy: .public) failed, \(tag, privacy: .public): \(detail, privacy: .public)
            """)
        phase = .failed(reason)
    }
}

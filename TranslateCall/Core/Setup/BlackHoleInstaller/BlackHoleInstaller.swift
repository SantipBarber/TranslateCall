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
        let source = release.source == .api ? "api" : "pinned"
        let version = release.version
        logger.notice(
            "BlackHole install: resolved version \(version, privacy: .public) (source \(source, privacy: .public))")

        let file: URL
        do {
            try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
            logger.notice("BlackHole install: downloading \(version, privacy: .public) (\(source, privacy: .public))")
            file = try await downloader.download(release.url, to: directory)
        } catch {
            let reason = error.localizedDescription
            logger.error("BlackHole install: download failed (\(reason, privacy: .public))")
            phase = .failed("Couldn't download BlackHole. Check your internet connection.")
            return
        }

        phase = .verifying
        logger.notice("BlackHole install: verifying \(version, privacy: .public) (\(source, privacy: .public))")
        do {
            try await verifier.verify(file, sha256: release.sha256)
        } catch {
            logger.error("BlackHole install: verification failed (\(String(describing: error), privacy: .public))")
            phase = .failed("The downloaded installer didn't pass the security check, so it wasn't installed.")
            return
        }

        phase = .installing
        logger.notice("BlackHole install: installing \(version, privacy: .public) (\(source, privacy: .public))")
        do {
            try await installer.install(file)
        } catch InstallError.cancelled {
            logger.notice("BlackHole install: cancelled by the user")
            phase = .idle
            return
        } catch {
            logger.error("BlackHole install: installer failed (\(String(describing: error), privacy: .public))")
            phase = .failed("The installer didn't finish.")
            return
        }

        logger.notice("BlackHole install: installed \(version, privacy: .public) (\(source, privacy: .public))")
        phase = .idle
        onInstalled()
    }
}

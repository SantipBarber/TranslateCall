import Foundation
import os

/// A BlackHole 2ch package release: where to download it and what it must hash to (REQ-BH-02).
nonisolated struct BlackHoleRelease: Equatable, Sendable {
    enum Source: Sendable { case api, pinned }

    let version: String
    let url: URL
    let sha256: String
    let source: Source

    static let pinned = BlackHoleRelease(
        version: "0.7.1",
        url: URL(string: "https://existential.audio/downloads/BlackHole2ch-0.7.1.pkg")!,
        sha256: "57b540f27a3e29c37e310e01bee0fdfab76733087e47f997ef9dccf851400dcf",
        source: .pinned)

    /// Parses Homebrew's cask answer; nil unless it points at the official host and path with a valid checksum.
    static func fromCaskJSON(_ data: Data) -> BlackHoleRelease? {
        guard let object = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              let version = object["version"] as? String,
              let urlString = object["url"] as? String,
              let sha256 = object["sha256"] as? String,
              version.range(of: #"^[0-9]+(\.[0-9]+){0,3}$"#, options: .regularExpression) != nil,
              let url = URL(string: urlString),
              url.scheme == "https",
              url.host == "existential.audio",
              url.user == nil, url.password == nil, url.port == nil, url.query == nil, url.fragment == nil,
              url.path == "/downloads/BlackHole2ch-\(version).pkg",
              sha256.count == 64,
              sha256.allSatisfy({ $0.isASCII && $0.isHexDigit })
        else { return nil }
        return BlackHoleRelease(version: version, url: url, sha256: sha256.lowercased(), source: .api)
    }
}

nonisolated protocol BlackHoleReleaseResolving: Sendable {
    /// The API release, or the pinned one when the API fails or answers something unexpected. Never throws.
    func resolve() async -> BlackHoleRelease
}

nonisolated struct CaskAPIReleaseResolver: BlackHoleReleaseResolving {
    static let apiURL = URL(string: "https://formulae.brew.sh/api/cask/blackhole-2ch.json")!

    private let fetch: @Sendable (URL) async throws -> Data
    private let logger = Logger(subsystem: LogExporter.subsystem, category: "Setup")

    init(fetch: @escaping @Sendable (URL) async throws -> Data = CaskAPIReleaseResolver.defaultFetch) {
        self.fetch = fetch
    }

    @Sendable
    static func defaultFetch(_ url: URL) async throws -> Data {
        var request = URLRequest(url: url)
        request.timeoutInterval = 10
        let (data, response) = try await URLSession.shared.data(for: request)
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }
        return data
    }

    func resolve() async -> BlackHoleRelease {
        do {
            let data = try await fetch(Self.apiURL)
            if let release = BlackHoleRelease.fromCaskJSON(data) { return release }
            logger.notice("Cask API answer rejected, using the pinned release")
        } catch {
            let reason = error.localizedDescription
            logger.notice("Cask API unavailable (\(reason, privacy: .public)), using the pinned release")
        }
        return .pinned
    }
}

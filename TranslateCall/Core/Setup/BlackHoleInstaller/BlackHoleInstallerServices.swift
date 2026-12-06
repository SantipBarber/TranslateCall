import CryptoKit
import Foundation

nonisolated protocol PackageDownloading: Sendable {
    @concurrent
    func download(_ url: URL, to directory: URL) async throws -> URL
}

nonisolated protocol PackageVerifying: Sendable {
    func verify(_ file: URL, sha256: String) async throws
}

nonisolated protocol PrivilegedPackageInstalling: Sendable {
    func install(_ file: URL) async throws
}

nonisolated enum InstallError: Error, Equatable {
    case cancelled
    case checksumMismatch
    case untrustedSignature
    case installerFailed(String)
}

/// Result of a finished child process.
private nonisolated struct ProcessResult: Sendable {
    let status: Int32
    let stdout: String
    let stderr: String
}

private nonisolated func runProcess(_ executable: String, _ arguments: [String]) async throws -> ProcessResult {
    try await withCheckedThrowingContinuation { continuation in
        let process = Process()
        process.executableURL = URL(fileURLWithPath: executable)
        process.arguments = arguments
        let out = Pipe()
        let err = Pipe()
        process.standardOutput = out
        process.standardError = err
        DispatchQueue.global().async {
            do {
                try process.run()
                // Drain both pipes before waiting so a full buffer cannot block the child.
                let errBox = ErrBox()
                let group = DispatchGroup()
                group.enter()
                DispatchQueue.global().async {
                    errBox.data = err.fileHandleForReading.readDataToEndOfFile()
                    group.leave()
                }
                let outData = out.fileHandleForReading.readDataToEndOfFile()
                group.wait()
                process.waitUntilExit()
                continuation.resume(returning: ProcessResult(
                    status: process.terminationStatus,
                    stdout: String(bytes: outData, encoding: .utf8) ?? "",
                    stderr: String(bytes: errBox.data, encoding: .utf8) ?? ""))
            } catch {
                continuation.resume(throwing: error)
            }
        }
    }
}

private nonisolated final class ErrBox: @unchecked Sendable {
    var data = Data()
}

nonisolated struct URLSessionPackageDownloader: PackageDownloading {
    @concurrent
    func download(_ url: URL, to directory: URL) async throws -> URL {
        let (temporary, response) = try await URLSession.shared.download(from: url)
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            try? FileManager.default.removeItem(at: temporary)
            throw URLError(.badServerResponse)
        }
        let destination = directory.appendingPathComponent(url.lastPathComponent)
        try? FileManager.default.removeItem(at: destination)
        do {
            try FileManager.default.moveItem(at: temporary, to: destination)
        } catch {
            try? FileManager.default.removeItem(at: temporary)
            throw error
        }
        return destination
    }
}

nonisolated struct SignedPackageVerifier: PackageVerifying {
    static let requiredCertificate = "Developer ID Installer: Existential Audio Inc. (Q5C99V536K)"
    static let requiredNotarization = "Notarization: trusted by the Apple notary service"

    /// True when `pkgutil --check-signature` output has the required leaf certificate (a trimmed line
    /// `1. <name>`) and the notarization line, each as a whole line (not a substring anywhere).
    static func outputIsTrusted(_ output: String) -> Bool {
        let lines = output.split(whereSeparator: \.isNewline)
            .map { $0.trimmingCharacters(in: .whitespaces) }
        return lines.contains("1. " + requiredCertificate) && lines.contains(requiredNotarization)
    }

    @concurrent
    func verify(_ file: URL, sha256: String) async throws {
        let actual = try Self.sha256Hex(of: file)
        guard actual == sha256.lowercased() else { throw InstallError.checksumMismatch }
        let result = try await runProcess("/usr/sbin/pkgutil", ["--check-signature", file.path])
        guard result.status == 0,
              Self.outputIsTrusted(result.stdout)
        else { throw InstallError.untrustedSignature }
    }

    /// SHA-256 streamed in 1 MB chunks (the package is a few MB, but there is no reason to load it whole).
    static func sha256Hex(of file: URL) throws -> String {
        let handle = try FileHandle(forReadingFrom: file)
        defer { try? handle.close() }
        var hasher = SHA256()
        while let chunk = try handle.read(upToCount: 1 << 20), !chunk.isEmpty {
            hasher.update(data: chunk)
        }
        return hasher.finalize().map { String(format: "%02x", $0) }.joined()
    }
}

nonisolated struct AdminPackageInstaller: PrivilegedPackageInstalling {
    static let prompt = "TranslateCall is installing BlackHole, the audio cable it needs for calls."

    /// The path goes into an AppleScript string literal; `quoted form of` does the shell quoting.
    static func appleScript(for file: URL) -> String {
        let path = file.path
            .replacingOccurrences(of: "\\", with: "\\\\")
            .replacingOccurrences(of: "\"", with: "\\\"")
        return "do shell script \"/usr/sbin/installer -pkg \" & quoted form of \"\(path)\""
            + " & \" -target / && { /usr/bin/killall coreaudiod; true; }\""
            + " with administrator privileges with prompt \"\(prompt)\""
    }

    func install(_ file: URL) async throws {
        try await Self.run(script: Self.appleScript(for: file))
    }

    private static func run(script: String) async throws {
        let result = try await runProcess("/usr/bin/osascript", ["-e", script])
        guard result.status != 0 else { return }
        if result.stderr.contains("(-128)") { throw InstallError.cancelled }
        throw InstallError.installerFailed(result.stderr.trimmingCharacters(in: .whitespacesAndNewlines))
    }
}

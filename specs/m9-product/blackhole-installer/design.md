# M9 BlackHole installer — Design

## Approaches

| | Approach | Trade-off |
|---|---|---|
| **A (chosen)** | Download the official `.pkg` (same URL and checksum as Homebrew), verify, install with one admin prompt | One click, one password, seconds. Depends on the download URL staying stable; mitigated by the cask API (BH-3) and the manual link (BH-6). |
| B | Install Homebrew if missing, then `brew install blackhole-2ch` | Several minutes and 1–2 GB of Command Line Tools on a non-developer's Mac, several password prompts, and `sudo` has no terminal in a GUI app. |
| C | Bundle the `.pkg` in the app | Rejected by the user (BH-1); also ties BlackHole updates to app releases. |

## Shape

`TranslateCall/Core/Setup/BlackHoleInstaller/`:

- `BlackHoleRelease` — value: `version`, `url`, `sha256`, `source` (`.api` / `.pinned`). `static let pinned`. `static func fromCaskJSON(_ data: Data) -> BlackHoleRelease?` validates per REQ-BH-02.
- Dependencies, each a small protocol with a real implementation and a test fake:
  - `BlackHoleReleaseResolving` — `func resolve() async -> BlackHoleRelease` (API, else pinned; never throws).
  - `PackageDownloading` — `func download(_ url: URL, to directory: URL) async throws -> URL` (URLSession).
  - `PackageVerifying` — `func verify(_ file: URL, sha256: String) async throws` (CryptoKit SHA-256 + `/usr/sbin/pkgutil --check-signature` output must contain `Developer ID Installer: Existential Audio Inc. (Q5C99V536K)` and `Notarization: trusted by the Apple notary service`).
  - `PrivilegedPackageInstalling` — `func install(_ file: URL) async throws` (runs `/usr/bin/osascript` with `do shell script "/usr/sbin/installer -pkg <quoted> -target / && { /usr/bin/killall coreaudiod; true; }" with administrator privileges with prompt "…"`; exit with AppleScript error -128 maps to `InstallError.cancelled`).
- `BlackHoleInstaller` — `@MainActor final class`, `ObservableObject`, `@Published private(set) var phase: Phase` with `idle`, `downloading`, `verifying`, `installing`, `failed(reason: String)`. `func install() async` runs resolve → download → verify → install, cleans up the temporary directory (REQ-BH-03), maps `cancelled` to `idle` (REQ-BH-06), and calls an injected `onInstalled` closure after success (REQ-BH-08). Ignores a call while not `idle`/`failed` (REQ-BH-07).

UI: `AudioDriverStepView` gets the phase and an `onInstall` action instead of `onDownload`; it shows the button, the progress text, the failure reason with the "Download manually" link, and the licence line (BH-7). `SetupAssistantView` owns the installer and passes `refresh` as `onInstalled`.

## Left to the builder

Exact copy of the progress and error strings (English, like the rest of the UI); layout details within the existing step style.

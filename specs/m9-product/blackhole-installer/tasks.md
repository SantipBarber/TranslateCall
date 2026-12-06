# M9 BlackHole installer — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Step 2 of the setup assistant installs BlackHole 2ch itself: one button, one password prompt, no browser, Terminal or Homebrew.

**Architecture:** `BlackHoleInstaller` (`@MainActor`, `ObservableObject`) runs resolve → download → verify → install through four injected protocols, so its state machine is tested with fakes. Real implementations: cask API + pinned fallback, URLSession, CryptoKit + `pkgutil`, `osascript` with administrator privileges.

**Tech Stack:** Swift 6 (`MainActor` default isolation), SwiftUI, CryptoKit, Foundation `Process`, Swift Testing.

**Spec:** `specs/m9-product/blackhole-installer/requirements.md`, `design.md`.

## Global Constraints

- Pinned release (REQ-BH-02): version `0.7.1`, url `https://existential.audio/downloads/BlackHole2ch-0.7.1.pkg`, sha256 `57b540f27a3e29c37e310e01bee0fdfab76733087e47f997ef9dccf851400dcf`.
- Cask API: `https://formulae.brew.sh/api/cask/blackhole-2ch.json`, fields `version`, `url`, `sha256`.
- Accepted URL: scheme `https`, host `existential.audio`, path exactly `/downloads/BlackHole2ch-<version>.pkg`; sha256 = 64 hex chars (case-insensitive, stored lowercased).
- Signature check strings: `Developer ID Installer: Existential Audio Inc. (Q5C99V536K)` and `Notarization: trusted by the Apple notary service`.
- Privileged command: `/usr/sbin/installer -pkg <file> -target / && { /usr/bin/killall coreaudiod; true; }`; prompt text `TranslateCall is installing BlackHole, the audio cable it needs for calls.`; AppleScript error `-128` = user cancelled.
- Logger: `Logger(subsystem: LogExporter.subsystem, category: "Setup")`, values `privacy: .public`. Never log a password.
- UI copy in English, like the rest of the app. Manual link stays `https://existential.audio/blackhole/`; source link `https://github.com/ExistentialAudio/BlackHole`.
- Branch `feat/blackhole-installer`. CHANGELOG `[Unreleased]` › Added entry is part of Task 3. Gate: `just pr`.

## Review Focus

1. **Cask API answer with a foreign host or a tampered path** (e.g. `https://evil.example/BlackHole2ch-0.7.1.pkg`, or `http://existential.audio/…`): must fall back to pinned, never download from it. Task 1 tests.
2. **User cancels the password prompt**: phase returns to `idle` with no failure, temporary directory deleted. Task 2 test.
3. **Verification fails** (wrong hash or wrong signer): nothing is installed, the installer fake is never called, temp dir deleted, phase `failed`. Task 2 tests.
4. **Double click / second `install()` while running**: ignored. Task 2 test.
5. **A path with spaces or quotes** in the privileged command (the temp dir is under the user's home): it must be quoted for both AppleScript and the shell. Task 1 tests the command builder.

---

### Task 1: Release resolution and the real dependencies

**Files:**
- Create: `TranslateCall/Core/Setup/BlackHoleInstaller/BlackHoleRelease.swift` (value, `pinned`, `fromCaskJSON`, `CaskAPIReleaseResolver`)
- Create: `TranslateCall/Core/Setup/BlackHoleInstaller/BlackHoleInstallerServices.swift` (protocols + `URLSessionPackageDownloader`, `SignedPackageVerifier`, `AdminPackageInstaller`, `InstallError`)
- Test: `TranslateCallTests/BlackHoleReleaseTests.swift`

**Interfaces (Produces):**
- `nonisolated struct BlackHoleRelease: Equatable, Sendable { let version: String; let url: URL; let sha256: String; let source: Source }`, `enum Source { case api, pinned }`, `static let pinned`, `static func fromCaskJSON(_ data: Data) -> BlackHoleRelease?`.
- `protocol BlackHoleReleaseResolving: Sendable { func resolve() async -> BlackHoleRelease }`; `struct CaskAPIReleaseResolver` (init with a `fetch: @Sendable (URL) async throws -> Data`, default URLSession).
- `protocol PackageDownloading: Sendable { func download(_ url: URL, to directory: URL) async throws -> URL }`
- `protocol PackageVerifying: Sendable { func verify(_ file: URL, sha256: String) async throws }`
- `protocol PrivilegedPackageInstalling: Sendable { func install(_ file: URL) async throws }`
- `enum InstallError: Error, Equatable { case cancelled, checksumMismatch, untrustedSignature, installerFailed(String) }`
- `enum AdminPackageInstaller { static func appleScript(for file: URL) -> String }` exposed for testing (Review Focus 5).

- [ ] **Step 1: Failing tests** in `BlackHoleReleaseTests`:
  - `fromCaskJSON` with the real 0.7.1 answer (`{"version":"0.7.1","url":"https://existential.audio/downloads/BlackHole2ch-0.7.1.pkg","sha256":"57b5…0dcf"}`) → equals `.pinned` values with `source == .api`.
  - returns `nil` for: host `evil.example`; scheme `http`; path `/downloads/Other-0.7.1.pkg`; path version ≠ `version`; sha of 63 chars; non-hex sha; missing field; invalid JSON.
  - `CaskAPIReleaseResolver` with a throwing fetch → `.pinned`; with invalid JSON → `.pinned`; with valid JSON → `.api`.
  - `AdminPackageInstaller.appleScript(for: URL(fileURLWithPath: "/tmp/a b/it's \"x\".pkg"))` contains `quoted form of` and escapes `"` and `\` for the AppleScript literal; contains `with administrator privileges`, the prompt text and `killall coreaudiod`.
  - `SignedPackageVerifier` hash check on a temp file with known content: right sha passes the hash stage, wrong sha throws `.checksumMismatch` (signature stage is exercised in Task 2 only through fakes).
- [ ] **Step 2: Run** `xcodebuild test -only-testing:TranslateCallTests/BlackHoleReleaseTests` (via the project's usual test command) → FAIL.
- [ ] **Step 3: Implement.** `SignedPackageVerifier` checks the hash first (CryptoKit `SHA256`, streamed in chunks), then runs `/usr/sbin/pkgutil --check-signature <file>` with `Process` off the main actor and requires both signature strings. `AdminPackageInstaller.install` runs `/usr/bin/osascript -e <script>`; non-zero exit whose stderr contains `-128` → `.cancelled`, else `.installerFailed(stderr)`. Downloader: `URLSession.shared.download(from:)`, move to `directory/<lastPathComponent>`, non-2xx → throw.
- [ ] **Step 4: Run** the tests → PASS. `just check` (lint) clean.
- [ ] **Step 5: Commit** `feat(setup): resolve, download, verify and install the BlackHole package`.

### Task 2: `BlackHoleInstaller` state machine

**Files:**
- Create: `TranslateCall/Core/Setup/BlackHoleInstaller/BlackHoleInstaller.swift`
- Test: `TranslateCallTests/BlackHoleInstallerTests.swift`

**Interfaces:**
- Consumes: everything Task 1 produces.
- Produces: `@MainActor final class BlackHoleInstaller: ObservableObject` with `enum Phase: Equatable { case idle, downloading, verifying, installing, failed(String) }`, `@Published private(set) var phase`, `init(resolver:downloader:verifier:installer:temporaryRoot: URL = FileManager.default.temporaryDirectory, onInstalled: @escaping @MainActor () -> Void = {})`, `func install() async`, `static func live(onInstalled:) -> BlackHoleInstaller`.

- [ ] **Step 1: Failing tests** with fakes that record calls and can block on a continuation:
  - happy path: phases go `downloading → verifying → installing → idle`, `onInstalled` called once, installer fake received the downloaded file, temp dir gone afterwards.
  - verifier throws `.checksumMismatch` → phase `failed`, installer never called, temp dir gone, `onInstalled` not called.
  - verifier throws `.untrustedSignature` → same as above.
  - downloader throws → `failed`, temp dir gone.
  - installer throws `.cancelled` → phase `idle` (not `failed`), temp dir gone, `onInstalled` not called.
  - installer throws `.installerFailed("x")` → `failed`.
  - a second `install()` while the first is blocked in the downloader → the downloader is called once.
  - `install()` from `failed` starts again.
- [ ] **Step 2: Run** → FAIL.
- [ ] **Step 3: Implement.** Each run creates `temporaryRoot/TranslateCall-BlackHole-<UUID>` and removes it in a `defer`. Failure reasons are short English sentences per error kind (no network / verification failed / installer failed). Log each stage with version and source (REQ-BH-10).
- [ ] **Step 4: Run** → PASS; `just check` clean.
- [ ] **Step 5: Commit** `feat(setup): BlackHoleInstaller drives download, verification and install`.

### Task 3: Step 2 UI and wiring

**Files:**
- Modify: `TranslateCall/Features/Setup/AudioDriverStepView.swift`
- Modify: `TranslateCall/Features/Setup/SetupAssistantView.swift` (around line 88–91)
- Modify: `CHANGELOG.md` (`[Unreleased]` › Added)

**Interfaces:** Consumes `BlackHoleInstaller` and `Phase` from Task 2.

- [ ] **Step 1:** `AudioDriverStepView` takes `phase: BlackHoleInstaller.Phase` and `onInstall: () -> Void` instead of `onDownload`. When not present: button "Install BlackHole 2ch" (`.borderedProminent`), disabled unless phase is `idle`/`failed`; a progress row with `ProgressView` and "Downloading…", "Checking the installer…", "Installing — enter your Mac password" for the three running phases; for `failed`, the reason plus a "Download manually" link to `downloadURL`. Keep "Check again". The detail text becomes "TranslateCall downloads the official installer and asks for your Mac password once." Licence line under the buttons: "BlackHole by Existential Audio · GPL-3.0 · Source code" with the link. When present: no install button.
- [ ] **Step 2:** `SetupAssistantView` owns `@StateObject` installer `BlackHoleInstaller.live(onInstalled: refresh)` — if `refresh` cannot be captured at init, create the installer in the view model or pass a closure that calls `setupManager.checkBlackHole()`; `onInstall: { Task { await installer.install() } }`.
- [ ] **Step 3:** CHANGELOG `[Unreleased]` › Added: "The setup assistant installs BlackHole 2ch itself: it downloads the official package (latest version from Homebrew's cask data, pinned 0.7.1 as fallback), checks its checksum, signature and notarization, and installs it with one password prompt — no website, Terminal or Homebrew."
- [ ] **Step 4:** Build and run the full unit suite (`just test`) → PASS; `just check` clean.
- [ ] **Step 5: Commit** `feat(setup): install BlackHole from the assistant's audio-driver step`.

# M9 BlackHole installer — Requirements

> Status: APPROVED (2026-12-06), short design for a small change (brainstorm option A: "like brew, without brew").
> Input: first install on a non-developer's Mac (2026-12-06). The assistant's step 2 only opened `existential.audio/blackhole/`, which no longer hands out the installer: it asks the user to join a Discord server or donate 10 $.

## Overview

TranslateCall needs the BlackHole 2ch virtual audio driver. Step 2 of the setup assistant detects it, but installing it was left to the user, and the website path is now a dead end for a normal user.

`brew install blackhole-2ch` shows the driver itself is freely downloadable: Homebrew's cask downloads `https://existential.audio/downloads/BlackHole2ch-<version>.pkg`, checks its SHA-256 and runs `sudo installer`. The app does the same, in one click and one password prompt, without Homebrew.

**Why:** a user who is not technical must get from "BlackHole not found" to a green step without a browser, a terminal, Homebrew or a donation page.

## Decisions taken (brainstorm 2026-12-06)

| ID | Decision |
|----|----------|
| BH-1 | **Download at install time, not bundled.** The app does not ship the `.pkg` (user's call). |
| BH-2 | **No Homebrew.** Installing Homebrew needs the Xcode Command Line Tools (1–2 GB, 5–15 min) and several password prompts; the cask is only a URL and a checksum (user's call, option A). |
| BH-3 | **Latest version from Homebrew's cask API**, `https://formulae.brew.sh/api/cask/blackhole-2ch.json` (`version`, `url`, `sha256`), so the app follows new BlackHole releases without an app update. If the API fails or its answer does not validate, the app uses the version pinned in the code (0.7.1). |
| BH-4 | **Trust is checked on the file, not on the source**: the SHA-256 must match, and the package must be signed by "Developer ID Installer: Existential Audio Inc. (Q5C99V536K)" and notarized. A package that fails either is deleted and never installed. |
| BH-5 | **One password prompt.** Install with `installer -pkg … -target /` through an administrator-privileges prompt, then restart `coreaudiod` in the same privileged command so the device appears without a reboot (the package itself asks for a restart). |
| BH-6 | **Fallback stays.** If anything fails, the step says what failed and keeps a "Download manually" link to the BlackHole website. |
| BH-7 | **Licence notice.** BlackHole is GPL-3.0 by Existential Audio; the step shows one line with the licence and a link to the source (github.com/ExistentialAudio/BlackHole). |

## Requirements

- **REQ-BH-01** When BlackHole 2ch is not found, step 2 shows an "Install BlackHole 2ch" button. When it is found, the button is not shown.
- **REQ-BH-02** Resolving the package: take `version`, `url` and `sha256` from the cask API. Accept the answer only if `url` is `https`, its host is `existential.audio`, its path is `/downloads/BlackHole2ch-<version>.pkg` and `sha256` is 64 hexadecimal characters. Otherwise use the pinned release: 0.7.1, `https://existential.audio/downloads/BlackHole2ch-0.7.1.pkg`, `57b540f27a3e29c37e310e01bee0fdfab76733087e47f997ef9dccf851400dcf`.
- **REQ-BH-03** Download the package to a new temporary directory. Delete it when the install ends, whether it succeeded or not.
- **REQ-BH-04** Verify before installing: SHA-256 of the file equals the expected one, and `pkgutil --check-signature` reports the Existential Audio Developer ID Installer certificate (team `Q5C99V536K`) and Apple notarization. Any mismatch fails with a "verification failed" reason and installs nothing.
- **REQ-BH-05** Install with one administrator-privileges prompt that runs `installer -pkg <file> -target /` and then restarts `coreaudiod`. The prompt text says that TranslateCall is installing BlackHole.
- **REQ-BH-06** Cancelling the password prompt is not an error: the step returns to its normal state, with no failure message.
- **REQ-BH-07** While installing, the step shows progress (downloading, verifying, installing) and the button is disabled, so a second install cannot start.
- **REQ-BH-08** After a successful install the step checks for BlackHole again; when it is found, the step turns green (existing detection).
- **REQ-BH-09** A failure (no network, verification, installer error) shows a short reason and the "Download manually" link (BH-6).
- **REQ-BH-10** Every stage and its outcome is logged (category `Setup`), with the version and the source (API or pinned); never the user's password.

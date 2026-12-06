# Changelog

All notable changes to TranslateCall. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).
Versions up to 0.8.0 are the `MARKETING_VERSION` bumps that closed a milestone (no git tags).
From 0.9.0 on, each release is also a git tag (`v0.9.0`). Add an entry with every PR (see the PR template).

## [Unreleased]

## [0.11.1] — 2026-12-06 — Setup: BlackHole installs from the assistant

### Added
- The setup assistant installs BlackHole 2ch itself: it downloads the official package (latest version from Homebrew's cask data, pinned 0.7.1 as fallback), checks its checksum, signature and notarization, and installs it with one password prompt — no website, Terminal or Homebrew.

### Changed
- `just release` builds a DMG signed with Developer ID and notarized (app and DMG), named after `MARKETING_VERSION`; the script checks the certificate and the notarytool profile first and no longer hides archive failures. The project-level team is now the same as the app's (8H8Q5Q22R6).
- `just release` can notarize with an App Store Connect API key (`~/.private_keys/notary.env`: `NOTARY_KEY_ID`, `NOTARY_ISSUER`, `NOTARY_KEY_PATH`) instead of the keychain profile, which kept disappearing from the keychain.

## [0.11.0] — 2026-12-06 — M9 Product: setup assistant, memory diagnostics

### Known issues and open decisions
- Not yet validated on an 8 GB Mac: the voice-clone profile (best) used a median 4.9 GB and a 5.7 GB peak in the bench on 24 GB; the profile for 8 GB Macs is decided after the first measured calls (vault: «Perfil para Macs de 8 GB»).
- The setup assistant's manual checklist (M1–M13) has not been run yet.

### Added
- Memory diagnostics: during a session the app logs, under "Memory" in Export logs…, the machine (model, chip, RAM, macOS), the engines of each direction, its memory every 5 s, memory-pressure events and a peak/median summary at the end — to size the profile for 8 GB Macs (`specs/m9-product/memory-diagnostics/`).
- Setup assistant window (replaces the setup sheet): a sidebar with four steps (Permissions, Audio driver, Call app microphone, Test) that resumes on the same step after macOS asks to reopen the app (M9 UI first-run, `specs/m9-product/ui-first-run/`).
- Test step that really checks the route: a microphone level meter, and a test phrase that is verified at BlackHole 2ch's input (it fails if nothing arrives or another app is already playing into BlackHole).
- Translation rehearsal in the Test step when the language pair is ready: one sentence goes through the real outgoing session; it shows what you said and what the call app receives, and "Play" plays what reached BlackHole. The rehearsal is invisible to the rest of the app (no status panel, transcript kept, Start disabled meanwhile).
- Obsidian vault (`vault/`): the project's knowledge base in Spanish — product, architecture, components, milestones, M9 features, decisions with their reasons, latency history, backlog, research, workflow, and the launch gap analysis with a draft v1.0 roadmap.

### Changed
- BlackHole is matched exactly as "BlackHole 2ch" (name or UID); a BlackHole 16ch or aggregate device no longer counts as the audio driver.

### Fixed
- Setup rehearsal: a microphone or device alert raised during the rehearsal no longer opens the main window afterwards (UI-F2).
- Setup Test step: the route check no longer waits forever when BlackHole delivers no audio while silent; the 300 ms quiet baseline is timed, then the phrase plays and the check passes or fails within 3 s.
- Tests: the memory-diagnostics OSLogStore round trip runs off the main actor; its ~10 s query was stalling other main-actor suites and making timing tests flaky (VADProvider, VoiceProfileManagerRecording).
- Setup Test step: the BlackHole listener now lets the audio-unit device switch settle before starting, so it reliably receives the phrase instead of intermittently getting no samples.

### Removed
- The old four-step setup sheet and its route test that only played a phrase without checking it arrived.

## [0.10.0] — 2026-11-15 — M9 Product: clause split (QS-5)

### Known issues and open decisions
- mlx-audio-swift still comes from the fork `SantipBarber/mlx-audio-swift` (branch `translatecall-pitch-fix`): upstream v0.1.9 has the ICL priming fix (#371), but ahead-of-sentence priming (upstream PR #391) is still open. Back to the official package once it is released (QS-7).
- `voice-pitch` scenario: one sentence goes over the ±12 % tolerance in about 1 run in 2. Tolerance not decided.
- en>es Best latency p50 1366 ms (gate 1.5 s); translation is still the largest stage.
- Since macOS 27.2, `isSpeaking` ends 190–280 ms after the last audio, over the 150 ms limit (A30, known issue in tests).
- Edge TTS returns 403 and is shown as "Temporarily unavailable" (A27).
- Full list: `specs/m9-product/backlog.md`.

### Added
- Spec for the clause split and look-ahead synthesis: long sentences are translated and spoken in two parts so the first one is heard ~250–290 ms sooner, and the next sentence is synthesized while the current one plays, with no gap (QS-5, `specs/m9-product/clause-split/`).
- Clause split: a sentence of 12 words or more is cut once at its first `,` `;` `:` (at least 5 words before, 4 after); both parts are translated at once and spoken back to back. On by default; switch in Settings › General › Rhythm, applied from the next conversation (QS-5).
- Look-ahead synthesis: the next utterance is synthesized while the current one plays (at most one ahead), so the second part follows the first with no gap (bench: handoff gap p50 0 ms, p90 0 ms over 113 split sentences).
- Bench: `just bench <set> <profile> <edge> <lines> <split>` turns clause split off with `split=0`; quality is scored on the whole translation; the report has a "Clause split" table.

### Changed
- en>es Best first audio p50 1366 ms with clause split on vs 1627 ms off in the same session (−16 %); part of the gap is run drift (es-ES>en, with no split sentence, also moved −8 %). chrF++ −0.48 (QS-5).
- QS-8 closed: the Apple Speech confidence threshold stays at 0.60. Bench data shows the dropped texts are mostly misrecognised (no code change).

### Fixed
- The second part of a split sentence no longer starts with a capital letter in the transcript ("lentos, Los estilos"), unless it starts with a name or an acronym.
- `tcbench compare --baseline-from-run` keeps the baseline run's build configuration (it read Release runs as Debug and refused to compare).
- A sentence heard while paused is no longer spoken when Resume comes before it is delivered (both directions) (#21).
- A sentence whose playback request reached the TTS after Pause no longer plays while paused (UI-B1).
- An old session's sentence ending after Stop no longer clears the new session's "Translating" indicator (UI-B2).
- A sentence dropped by the pause no longer uses up the mute turn (UI-B3).
- Tests no longer leave `UserDefaults` suites in `~/Library/Preferences` (about 20 000 plists had piled up): suites come from `ScratchDefaults`, which deletes them at exit and sweeps those of finished runs (#25).
- `BenchEchoPathTests.mixedSoundReachesTheStream` no longer fails intermittently in the full unit tier (#27).

### Tests
- ModelCache: the Whisper tokenizer in the model folder and the Parakeet probe (part of UI-B5) (#26).

## [0.9.0] — 2026-11-12 — M8.5 Stabilization + M9 Product (in progress)

### Known issues and open decisions
- mlx-audio-swift comes from the fork `SantipBarber/mlx-audio-swift` (branch `translatecall-pitch-fix`). Upstream v0.1.9 (2026-11-09) contains the ICL priming fix (#371); ahead-of-sentence priming is upstream PR #391, still open. Back to the official package once both are released (QS-7).
- Apple Speech drops results under confidence 0.60 (QS-8). Drops are now traced; whether to lower the threshold waits for real-call data.
- `voice-pitch` scenario: one sentence goes over the ±12 % tolerance in 2 of 5 runs. Tolerance not decided.
- en>es Best latency sits at the 1.5 s gate (p50 ~1.5 s); translation is the largest stage (QS-5).
- Since macOS 27.2, `isSpeaking` ends 190–280 ms after the last audio, over the 150 ms limit (A30, known issue in tests).
- Edge TTS returns 403 and is shown as "Temporarily unavailable" (A27).
- Full list: `specs/m9-product/backlog.md`.

### M9 — Product (2026-10-17 → today)

#### Added
- Scenario tests (`just scenario`): echo loop, output picker, voice pitch, hesitations and the Pause button (#15, #18).
- Voice-clone streaming for the Best profile: Qwen3-TTS `generateStream` through `MLXInferenceGate`, guided 8 s reference reading in 10 languages, and early end-of-turn (tentative / commit / retract) so STT and translation start before the pause is confirmed (#14).
- UI settings: per-pair models, Settings tabs, downloads inside each row (#12).
- Benchmark harness: real-time end-to-end bench (`just bench`), quality metrics (WER, gaps, cuts) and a first baseline (#11).
- UI core: setup window, automatic model selection, status panel, menu bar, Settings (#10).
- UI redesign brief and the pen.dev prototype (42 screens) (#9).
- STT results dropped for low confidence are traced as `dropped` with the text and confidence (#19).

#### Changed
- The user's voice recording is analysed once per session, not once per sentence (#17).
- mlx-audio-swift 0.1.8 (through the fork, see Known issues) (#15).

#### Fixed
- The cloned voice no longer drifts higher than the user's voice (about 1 sentence in 8 came out +30–60 % higher) (#16).
- The speaker echo loop: the app no longer re-translates its own output (Q6) (#15).
- `pause-long` scenario: the pause now falls between words, not inside one (QS-8) (#19).
- Xcode 27.1 builds again (EventSource 1.5.1) (#13).
- The main window opens at launch (A26) (#8).

### M8.5 — Stabilization (2026-10-03 → 2026-10-17)

#### Added
- Development workflow: `just` entry point, pinned tool versions, SwiftLint strict, opengrep rules, unit and integration test tiers, ES/EN/UK audio fixtures, `just pr` gate publishing the `local/just-pr` status, PR template and CONTRIBUTING (#3).
- Source code of the five M0 proofs of concept (#2).

#### Changed
- Translation: persistent session, watchdog, off-screen bridges, warm-up at Start (F8.5.4, #7).
- Half-duplex replaced by Silero VAD plus a mic echo gate; no sentence is lost (F8.5.3, #6).
- TTS: synthesis and playback split, fallback chain, MLX gate, Edge TTS rewrite (F8.5.2, #5).
- Audio capture: per-session streams, mic hot swap, incoming status (F8.5.1, #4).

## [0.8.0] — 2026-03-17 — M8 Full language coverage
### Added
- WhisperKit STT: 99+ languages, CoreML on the ANE (F8.1).
- Edge TTS cloud fallback for Ukrainian and about 30 languages, with a consent dialog (F8.2).
- `TranslationEngineSelector` abstraction for future translation backends (F8.3).
### Changed
- Edge TTS WebSocket moved to Starscream; Swift 6 concurrency cleanup (2026-04-11).
### Fixed
- EN→UK translation (BUG-1); about 65 build warnings, now zero.

## [0.7.0] — 2026-03-16 — M6 Enhanced speech + M7 Voice cloning
### Added
- Parakeet STT through FluidAudio (F6.1) and Kokoro TTS through MLX-Audio (F6.2).
- Voice profile training (F7.1), Qwen3-TTS voice cloning (F7.2) and its UX (F7.3).

## [0.5.0] — 2026-03-10 — M4 Full pipeline + M5 Beta
### Added
- Bidirectional pipeline with `AudioCoordinator` and `AppContainer` wiring (F4.1); half-duplex manager (F4.2).
- Setup wizard, call-app selector and route test (F4.3).
- Menu bar status item, device and language persistence, keyboard shortcuts (F5.1, F5.2).
- Feedback menu and release scripts (F5.3).

## M1–M3 — Foundation, speech pipeline, translation core (2026-03-06 → 2026-03-09)
### Added
- Project setup, `AudioManager` and basic UI shell (M1).
- Speech pipeline: VAD, STT, TTS (M2). On-device translation core (M3).

## M0 — Proofs of concept (2026-01-17 → 2026-02-01)
- Project documentation and five PoCs; results in `docs/POC_RESULTS.md`.

# M9 memory diagnostics — Requirements

> Status: APPROVED (2026-12-05), short design for a small change (brainstorm option A).
> Inputs: the decision "first real user: you and 2–3 people close to you" (vault, 2026-12-05); the first measurement of memory per bench profile (2026-12-05, Mac mini M4 24 GB, `footprint` on the bench test host).

## Overview

The first real users include a MacBook Neo with 8 GB of RAM. The app never looks at memory: the voice-clone profile is the default, and the only figures are from the bench on a 24 GB Mac.

| Profile | Median | Peak |
|---|---|---|
| basic: Apple Speech, Apple Translation, AVSpeech | 85 MB | 1.85 GB (brief) |
| best: Parakeet, Qwen3-TTS voice clone | 4.87 GB | 5.73 GB |

Those figures leave out:

- the memory of the system processes behind Apple's engines;
- the app's UI;
- a call app running next to it;
- an 8 GB Mac under real pressure.

This change makes the app **record** what it uses during a session, so that one test call on the 8 GB Mac gives the real numbers through the existing "Export logs…".

**Why:** the profile 8 GB Macs get, and later the automatic choice by RAM, must be decided with numbers from a real call, not guessed.

## Decisions taken (brainstorm 2026-12-05)

| ID | Decision |
|----|----------|
| MD-1 | **Measure only (option A).** No behaviour change, no UI change. Warning the user (B) and choosing the profile by RAM (C) come later, in their own PR, with the numbers this produces. |
| MD-2 | **Output is the existing log export.** Lines go to OSLog under the app's subsystem and come out through Settings › Advanced › "Export logs…" (`LogExporter`). Nothing new to find, and nothing leaves the Mac by itself. |
| MD-3 | **The session says which engines it runs.** Today the log says "STT activated" without the engine. Without the engine, memory cannot be tied to a profile. |
| MD-4 | *(user, 2026-12-05)* On 8 GB Macs the target is **Apple Speech** for STT, made to run as well as possible, which is follow-up work. Training or cloning a voice from sample phrases on a third-party server is acceptable; conversations never leave the Mac. |

## Non-goals

- Changing which engines load, or any threshold or automatic choice (MD-1).
- Showing memory in the UI.
- Measuring system daemons (`speechd`, translation): they are not this process. This gap is noted in the export header (REQ-MD-03).
- Telemetry or sending anything anywhere.

## Anti-goals

- Sampling that costs enough CPU or memory to change what it measures.
- Lines that are dropped from the export (log level not persisted) so the file shows nothing.
- Logging anything from the conversation (text or audio).

## Functional requirements

**REQ-MD-01**: When a session starts (`AudioCoordinator.start`), the app SHALL log one line with the machine:

- the model identifier (`hw.model`);
- the physical memory in GB;
- the macOS version.

**REQ-MD-02**: When each direction's services are created, the app SHALL log the engine of each service. That covers VAD, STT and TTS for outgoing and for incoming, and the translation service. Each engine is named by the concrete type of the service, with the language.

**REQ-MD-03**: While a session runs, the app SHALL log the process memory **every 5 s**: the current physical footprint (`phys_footprint`) and the process peak (`ledger_phys_footprint_peak`), in MB. The first of these lines SHALL say once that Apple's speech and translation engines run in system processes that are not counted.

**REQ-MD-04**: When the session stops, the app SHALL log a summary line: its duration, the peak footprint seen and the median footprint seen.

**REQ-MD-05**: The app SHALL log the system's memory-pressure events (warning and critical) while a session runs, with the footprint at that moment.

**REQ-MD-06**: Every line of REQ-MD-01 to 05 SHALL use the category `Memory` and a log level that `OSLogStore(scope: .currentProcessIdentifier)` returns, so it appears in "Export logs…". The app SHALL write no text or audio from the conversation in these lines.

**REQ-MD-07**: Sampling SHALL stop with the session, including the rehearsal of the setup assistant and every early-stop path. A stopped session leaves no running timer.

## Verification

- Unit tests:
  - the probe returns plausible values (footprint > 0, peak ≥ footprint);
  - the summary computes its median and peak over injected samples;
  - the sampler stops on `stop()`.
- Integration: a session start/stop with fakes leaves the `Memory` lines in `LogExporter.entries()`.
- Manual, on the MacBook Neo, at least 10 min per profile:
  1. One call with the basic profile.
  2. One call with Kokoro.
  3. One call with the voice clone.
  4. After each call, "Export logs…" BEFORE quitting the app (`LogExporter` reads only the current process). If the app was killed (crash or jetsam) or relaunched, use `log show --last 2h --predicate 'subsystem == "com.spbarber.TranslateCall" AND category == "Memory"'` instead.

# M9 memory diagnostics — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** During a session, the app logs its process memory, the machine and the active engines into the `Memory` log category, so that "Export logs…" after a test call on an 8 GB Mac gives the real numbers.

**Architecture:**
- `MemoryProbe` reads `task_info(TASK_VM_INFO)` and `sysctl`, without state.
- `MemorySessionMonitor` runs on `@MainActor` and owns:
  - a 5 s sampling task on an injected clock;
  - a memory-pressure `DispatchSource`;
  - a pure `MemorySummary`.
- `AudioCoordinator` receives a monitor in its init (default: the real one), starts it when the session goes active and stops it in `stop()`. It also logs the engine of each service when it creates it.

**Tech Stack:** Swift 6 (`MainActor` default isolation), OSLog, Mach `task_info`, Swift Testing, the `TestClock` in `TranslateCallTests/Support/`.

**Spec:** `specs/m9-product/memory-diagnostics/requirements.md`, `design.md`.

## Global Constraints

- Logger: `Logger(subsystem: LogExporter.subsystem, category: "Memory")`. Level `.notice`. Values `privacy: .public`.
- No conversation text or audio in any `Memory` line (REQ-MD-06).
- Sampling interval: 5 s (REQ-MD-03). Memory in MB = bytes / 1_048_576, rounded down.
- No behaviour or UI change (MD-1).
- Branch `feat/memory-diagnostics`. The CHANGELOG `[Unreleased]` entry is part of Task 3. Gate: `just pr`.

## Review Focus

1. **`stop()` while `start()` is still coming up**, or `start()` failing early: no monitor may be left running (REQ-MD-07). Task 3 has a test for `start → stop` and one for a failed start.
2. **Two `stop()` in a row**, or `stop()` with no session: the monitor's `stop()` must be idempotent and log a single summary. Task 2 has a test.
3. **A session with no samples** (stopped before 5 s): the summary must not crash on the median of an empty array. It logs `0 samples` and peak/median `n/a`. Task 2 has a test.
4. **The rehearsal** (`start(rehearsal: true)`) must also start and stop the monitor. Task 3 covers it through the same `start`/`stop` test with `rehearsal: true`.
5. **`task_info` failing**: `current()` returns `nil`, the sampler skips that tick without logging garbage, and the summary ignores it. Task 2 has a test with a probe that returns `nil`.

---

### Task 1: `MemoryProbe`

**Files:**
- Create: `TranslateCall/Core/Diagnostics/MemoryProbe.swift`
- Test: `TranslateCallTests/MemoryProbeTests.swift`

**Interfaces:**
- Produces:
  - `nonisolated struct MemorySample: Sendable, Equatable { let footprintMB: Int; let peakMB: Int }`
  - `nonisolated struct MachineInfo: Sendable, Equatable { let model: String; let chip: String; let memoryGB: Int; let osVersion: String }`
  - `nonisolated enum MemoryProbe { static func current() -> MemorySample?; static func machine() -> MachineInfo }`

- [ ] **Step 1: Write the failing tests**

```swift
@Suite struct MemoryProbeTests {
    @Test func currentIsPlausible() throws {
        let s = try #require(MemoryProbe.current())
        #expect(s.footprintMB > 0)
        #expect(s.peakMB >= s.footprintMB)
    }
    @Test func machineIsFilled() {
        let m = MemoryProbe.machine()
        #expect(!m.model.isEmpty)
        #expect(m.memoryGB >= 8)
        #expect(!m.osVersion.isEmpty)
    }
}
```

- [ ] **Step 2: Run and see it fail**: `just test-only MemoryProbeTests` fails to compile (`MemoryProbe` undefined).
- [ ] **Step 3: Implement**
  - `current()`: `task_vm_info_data_t` with `TASK_VM_INFO_COUNT`, called through `withUnsafeMutablePointer` and `withMemoryRebound(to: integer_t.self, …)`. It uses `phys_footprint` and `ledger_phys_footprint_peak`, and returns `nil` if the result is not `KERN_SUCCESS`.
  - `machine()`:
    - `model` comes from `sysctlbyname("hw.model")`;
    - `chip` comes from `sysctlbyname("machdep.cpu.brand_string")`, or `""` if missing;
    - `memoryGB` is `Int((ProcessInfo.processInfo.physicalMemory + (1<<29)) >> 30)`, rounded to the nearest GB;
    - `osVersion` is `ProcessInfo.processInfo.operatingSystemVersionString`.
- [ ] **Step 4: Run and see it pass**: `just test-only MemoryProbeTests` passes.
- [ ] **Step 5: Commit**: `feat(diagnostics): read process memory and machine info (REQ-MD-01, 03)`.

### Task 2: `MemorySessionMonitor` and `MemorySummary`

**Files:**
- Create: `TranslateCall/Core/Diagnostics/MemorySessionMonitor.swift`
- Test: `TranslateCallTests/MemorySessionMonitorTests.swift`

**Interfaces:**
- Consumes: `MemorySample`, `MachineInfo`, `MemoryProbe` (Task 1).
- Produces:
  - `nonisolated struct MemorySummary: Equatable, Sendable { let samples: Int; let peakMB: Int?; let medianMB: Int?; static func make(footprints: [Int]) -> MemorySummary }`. `peakMB` and `medianMB` are `nil` when there are no samples. The median of an even count is the lower middle.
  - `@MainActor protocol MemorySessionMonitoring: AnyObject { func start(); func stop() }`
  - `@MainActor final class MemorySessionMonitor: MemorySessionMonitoring`, with `init(clock: any Clock<Duration> = ContinuousClock(), interval: Duration = .seconds(5), sample: @escaping @Sendable () -> MemorySample? = MemoryProbe.current, machine: @escaping @Sendable () -> MachineInfo = MemoryProbe.machine, log: @escaping @MainActor (String) -> Void = MemorySessionMonitor.osLog)`
  - `private(set) var isRunning: Bool`, for the tests.
  - `static func osLog(_ line: String)`, which writes `.notice` in category `Memory`, public.

- [ ] **Step 1: Write the failing tests** (with a `[String]` log sink, a `TestClock` and a scripted `sample`)

```swift
@MainActor @Suite struct MemorySessionMonitorTests {
    @Test func summaryOfSamples() {
        #expect(MemorySummary.make(footprints: [300, 100, 200]) == .init(samples: 3, peakMB: 300, medianMB: 200))
        #expect(MemorySummary.make(footprints: [100, 400, 200, 300]).medianMB == 200)
        #expect(MemorySummary.make(footprints: []) == .init(samples: 0, peakMB: nil, medianMB: nil))
    }
    @Test func logsMachineThenSamplesEveryInterval() async throws {
        // start() → first line starts with "Machine "
        // clock.advance(by: .seconds(5)), twice → two lines starting "Memory footprint 120 MB · peak 150 MB";
        //   only the first contains "not counted"
    }
    @Test func stopLogsOneSummaryAndIsIdempotent() async throws {
        // samples 100 and 300, then stop(), stop()
        // → exactly one line starting "Memory summary", containing "peak 300 MB" and "2 samples";
        //   isRunning == false; advancing the clock logs nothing more
    }
    @Test func stopBeforeFirstSampleLogsNA() {
        // start(); stop() → the summary contains "0 samples" and "n/a"
    }
    @Test func failedProbeTicksAreSkipped() async throws {
        // sample returns nil, then 200 → one "Memory footprint" line; summary "1 samples"
    }
    @Test func osLogLinesReachTheExport() throws {
        // MemorySessionMonitor.osLog("Memory test-marker-<UUID>")
        // → try LogExporter.entries() contains a line with category "Memory" and that marker (REQ-MD-06: .notice is returned)
    }
}
```

The bodies drive the clock with `clock.advance(by:)` and wait for the sampler with `await Task.yield()` loops, or with the polling helper already in `TranslateCallTests/Support`.

- [ ] **Step 2: Run and see it fail**: `just test-only MemorySessionMonitorTests` fails to compile.
- [ ] **Step 3: Implement**, with the line formats of `design.md`.
  - **`start()`:**
    - if it is already running, it does nothing;
    - it logs `Machine <model> · <chip> · <N> GB RAM · <os>`;
    - it starts a `Task` that loops on `try await clock.sleep(for: interval)`;
    - on each tick it takes `sample()`, logs it and appends the footprint;
    - it creates the pressure source on `.main`, whose handler logs `Memory pressure WARNING|CRITICAL · footprint N MB`, and resumes it.
  - **`stop()`:** if it is not running, it does nothing. Otherwise it cancels the task and the source and logs `Memory summary <m>m<s>s · peak <P|n/a> · median <M|n/a> · <n> samples`, with the duration taken from `clock.now`. Then it clears the state.
- [ ] **Step 4: Run and see it pass**: `just test-only MemorySessionMonitorTests` passes.
- [ ] **Step 5: Commit**: `feat(diagnostics): sample memory during a session and log a summary (REQ-MD-03, 04, 05)`.

### Task 3: Wire into `AudioCoordinator`, engine lines, CHANGELOG

**Files:**
- Modify: `TranslateCall/Core/Audio/AudioCoordinator.swift`:
  - init, around lines 203–236: add the `memoryMonitor` parameter;
  - `start()`, after `isOutgoingActive = true`: call `memoryMonitor.start()`;
  - `stop()`, before the final `logger.info`: call `memoryMonitor.stop()`.
- Modify: `TranslateCall/Core/Audio/AudioCoordinator+Pipeline.swift`: add one engine line after each service is created, in outgoing and incoming. The translation service is logged once per direction in `start()`.
- Modify: `CHANGELOG.md`, `[Unreleased]` › Added.
- Test: `TranslateCallTests/AudioCoordinatorMemoryTests.swift`

**Interfaces:**
- Consumes: `MemorySessionMonitoring` (Task 2).
- Produces: a new init parameter `memoryMonitor: any MemorySessionMonitoring = MemorySessionMonitor()`, placed last. Existing call sites need no change.
- Engine line: `Engines <outgoing|incoming> <VAD|STT|TTS|Translation> <TypeName>(<locale>)`, using `String(describing: type(of: service))`, through `MemorySessionMonitor.osLog`.

- [ ] **Step 1: Write the failing tests**, with a `FakeMemoryMonitor` (counters `starts` and `stops`) and the `CoordinatorMocks` and `makeCoordinator` pattern of `AudioCoordinatorSessionTests`:

```swift
@MainActor @Suite struct AudioCoordinatorMemoryTests {
    @Test(arguments: [false, true]) func sessionStartsAndStopsMonitor(rehearsal: Bool) async {
        // start(captureTarget:…, rehearsal:) → fake.starts == 1; stop() → fake.stops >= 1, and the monitor is not running
    }
    @Test func failedStartNeverLeavesMonitorRunning() async {
        // mockAudioCapture set to throw on startCapture → start() → fake.starts == 0
    }
}
```

- [ ] **Step 2: Run and see it fail**: `just test-only AudioCoordinatorMemoryTests` fails to compile (no `memoryMonitor` parameter).
- [ ] **Step 3: Implement the wiring.**
  - Start the monitor only once the session is active (right after `isOutgoingActive = true`). The early returns of `start()` before that point never start it.
  - Call `stop()` unconditionally in `stop()`; it is idempotent. `handleOutgoingCaptureEnded` and the rehearsal end go through `stop()`; check that in the code and mention it in the commit message.
- [ ] **Step 4: Add the engine lines in `+Pipeline.swift`.** Add the CHANGELOG entry:

```
- Memory diagnostics: during a session the app logs, under "Memory" in Export logs…, the machine (model, chip, RAM, macOS), the engines of each direction, its memory every 5 s, memory-pressure events and a peak/median summary at the end — to size the profile for 8 GB Macs (`specs/m9-product/memory-diagnostics/`).
```

- [ ] **Step 5: Run the tests.** Run `just test-only AudioCoordinatorMemoryTests AudioCoordinatorSessionTests AudioCoordinatorRehearsalTests`: all pass. Then run `just build`: no new warnings.
- [ ] **Step 6: Commit**: `feat(diagnostics): log memory and engines for each session (REQ-MD-02, 06, 07)`.

### After the tasks

- `just pr` (build, check, unit, integration, bench, status). PR with the template; the spec and the code go in one PR.
- **Manual check** (the user, on the MacBook Neo), at least 10 min per call:
  1. One call with the basic profile.
  2. One call with Kokoro.
  3. One call with the voice clone.
  4. After each call, Settings › Advanced › "Export logs…" BEFORE quitting the app (`LogExporter` reads only the current process). If the app was killed (crash or jetsam) or relaunched, use `log show --last 2h --predicate 'subsystem == "com.spbarber.TranslateCall" AND category == "Memory"'` instead.
  5. The `Memory` lines appear with machine, engines, samples and summary.

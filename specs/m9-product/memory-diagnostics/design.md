# M9 memory diagnostics — Design

> Status: APPROVED (2026-12-05). Requirements: `requirements.md`.

## Approaches considered

| Approach | Trade-off | Verdict |
|---|---|---|
| **A. Log memory and engines into the existing log export** | Small change and no behaviour change. The numbers come from a real call on the target Mac. | **Chosen** by the user. |
| B. A as well, plus a warning in the call panel above a threshold | The threshold would be a guess today. | Later. |
| C. A as well, plus choosing the profile by physical RAM | The real goal, but deciding it now would mean deciding without numbers. | Next PR, with A's numbers. |
| Measure only from outside (bench plus `footprint`) | Already done (2026-12-05). It cannot see the real app with its UI, a call app beside it, or an 8 GB Mac. | Kept as the lab reference. |

## Components

### `MemoryProbe`

`Core/Diagnostics/MemoryProbe.swift`. A `nonisolated enum` with no state.

- `current() -> MemorySample?`: calls `task_info(mach_task_self_, TASK_VM_INFO, …)` and returns `MemorySample(footprintMB: phys_footprint, peakMB: ledger_phys_footprint_peak)`. It returns `nil` if the call fails.
- `machine() -> MachineInfo`: reads `sysctlbyname("hw.model")`, `ProcessInfo.physicalMemory` and `operatingSystemVersionString`.

### `MemorySessionMonitor`

`Core/Diagnostics/MemorySessionMonitor.swift`. Runs on `@MainActor` and is owned by the session.

- **`start()`**:
  - logs the machine line (REQ-MD-01);
  - starts a `Task` that every 5 s takes a `MemoryProbe.current()`, logs it and appends the footprint to an in-memory array;
  - creates a `DispatchSource.makeMemoryPressureSource(eventMask: [.warning, .critical])`, which logs each event with the current sample (REQ-MD-05).
- **`stop()`**: cancels the task and the pressure source, logs the summary (duration, peak, median; REQ-MD-04) and empties the array. It is idempotent.
- **Testability:**
  - the probe and the clock are injected (`sample: () -> MemorySample?`, `interval: Duration`), so the tests use fakes and short intervals;
  - the summary is a pure function `MemorySummary.make(samples:duration:)`.
- **Cost:** one `task_info` call every 5 s, plus one array of numbers per session (720 numbers in an hour).

### Wiring

- **Lifecycle:** `AudioCoordinator` owns a `MemorySessionMonitor?`. `start()` creates and starts it after the session is accepted. `stop()` stops it, on every path. The rehearsal goes through the same `start()`/`stop()` (REQ-MD-07). The plan must list each early return of `start()` and check that each one stops the monitor or never started it.
- **Engine lines (REQ-MD-02):** where each service is created in `AudioCoordinator+Pipeline.swift`, log `String(describing: type(of: service))` and the locale in the `Memory` category. The existing "activated" lines stay as they are.

### Logging

- **Logger:** `Logger(subsystem: LogExporter.subsystem, category: "Memory")`.
- **Level:** `.notice`, because `.info` and `.debug` may not be returned by `OSLogStore`. Values are `privacy: .public`. They are numbers and type names, never conversation text.
- **Line format:**

```text
Machine Mac16,10 · 8 GB RAM · macOS 27.2
Engines outgoing: VAD SileroVADService · STT AppleSpeechSTTService(es-ES) · TTS KokoroTTSService(en)
Memory footprint 1234 MB · peak 1500 MB  (first line adds: "Apple speech/translation run in system processes, not counted")
Memory pressure WARNING · footprint 3120 MB
Memory summary 12m40s · peak 5734 MB · median 4867 MB · 152 samples
```

## Left to the builder

- Where the pressure source's handler hops to the main actor.
- The exact wording of each line, as long as it follows the format above.
- Whether `MachineInfo` also logs the chip (`machdep.cpu.brand_string`), which would help with the A18 Pro.

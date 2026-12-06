import Dispatch
import Foundation
import OSLog

/// Peak and median of the footprints sampled in one session (REQ-MD-04).
nonisolated struct MemorySummary: Equatable, Sendable {
    let samples: Int
    let peakMB: Int?
    let medianMB: Int?

    /// The median of an even count is the lower middle value.
    static func make(footprints: [Int]) -> MemorySummary {
        guard !footprints.isEmpty else { return MemorySummary(samples: 0, peakMB: nil, medianMB: nil) }
        let sorted = footprints.sorted()
        return MemorySummary(samples: sorted.count, peakMB: sorted.last, medianMB: sorted[(sorted.count - 1) / 2])
    }
}

@MainActor
protocol MemorySessionMonitoring: AnyObject {
    func start()
    func stop()
}

/// Logs the machine, the footprint every `interval`, memory-pressure events and a summary at the
/// end of a translation session (REQ-MD-03, 04, 05).
@MainActor
final class MemorySessionMonitor: MemorySessionMonitoring {
    private static let logger = Logger(subsystem: LogExporter.subsystem, category: "Memory")

    private let clock: any Clock<Duration>
    private let interval: Duration
    private let sample: @Sendable () -> MemorySample?
    private let machine: @Sendable () -> MachineInfo
    private let log: @MainActor (String) -> Void

    private(set) var isRunning = false
    private var task: Task<Void, Never>?
    private var pressureSource: DispatchSourceMemoryPressure?
    private var footprints: [Int] = []
    private var elapsed: (() -> Duration)?
    private var lastFootprintMB: Int?
    private var loggedCoverageNote = false

    init(
        clock: any Clock<Duration> = ContinuousClock(),
        interval: Duration = .seconds(5),
        sample: @escaping @Sendable () -> MemorySample? = MemoryProbe.current,
        machine: @escaping @Sendable () -> MachineInfo = MemoryProbe.machine,
        log: @escaping @MainActor (String) -> Void = MemorySessionMonitor.osLog
    ) {
        self.clock = clock
        self.interval = interval
        self.sample = sample
        self.machine = machine
        self.log = log
    }

    /// `.notice` because `.info` may not be returned by `OSLogStore` (REQ-MD-06).
    static func osLog(_ line: String) {
        logger.notice("\(line, privacy: .public)")
    }

    func start() {
        guard !isRunning else { return }
        isRunning = true
        footprints = []
        lastFootprintMB = nil
        loggedCoverageNote = false
        elapsed = clock.stopwatch()

        let info = machine()
        let chip = info.chip.isEmpty ? "" : " · \(info.chip)"
        log("Machine \(info.model)\(chip) · \(info.memoryGB) GB RAM · \(info.osVersion)")

        let clock = self.clock
        let interval = self.interval
        task = Task { [weak self] in
            while !Task.isCancelled {
                do { try await clock.sleep(for: interval) } catch { return }
                guard let self, !Task.isCancelled else { return }
                self.tick()
            }
        }

        let source = DispatchSource.makeMemoryPressureSource(eventMask: [.warning, .critical], queue: .main)
        source.setEventHandler { [weak self, weak source] in
            guard let event = source?.data else { return }
            // The source's queue is `.main`, so this handler already runs on the main actor.
            MainActor.assumeIsolated { self?.logPressure(event) }
        }
        pressureSource = source
        source.resume()
    }

    func stop() {
        guard isRunning else { return }
        task?.cancel()
        task = nil
        pressureSource?.cancel()
        pressureSource = nil

        // One last reading so a spike between samples shows and a short session has a sample.
        let final = sample()
        if let final { footprints.append(final.footprintMB) }
        isRunning = false

        let total = (elapsed?() ?? .zero).components.seconds
        let summary = MemorySummary.make(footprints: footprints)
        let peak = summary.peakMB.map { "\($0) MB" } ?? "n/a"
        let median = summary.medianMB.map { "\($0) MB" } ?? "n/a"
        let duration = "\(total / 60)m\(total % 60)s"
        let processPeak = final.map { " · process peak \($0.peakMB) MB" } ?? ""
        log("Memory summary \(duration) · peak \(peak) · median \(median) · \(summary.samples) samples\(processPeak)")
        footprints = []
        elapsed = nil
    }

    private func tick() {
        guard isRunning, let reading = sample() else { return }
        footprints.append(reading.footprintMB)
        lastFootprintMB = reading.footprintMB
        var line = "Memory footprint \(reading.footprintMB) MB · peak \(reading.peakMB) MB"
        if !loggedCoverageNote {
            loggedCoverageNote = true
            line += " (Apple speech/translation run in system processes, not counted)"
        }
        log(line)
    }

    private func logPressure(_ event: DispatchSource.MemoryPressureEvent) {
        guard isRunning else { return }
        let level = event.contains(.critical) ? "CRITICAL" : "WARNING"
        let footprint = (sample()?.footprintMB ?? lastFootprintMB).map { "\($0) MB" } ?? "n/a"
        log("Memory pressure \(level) · footprint \(footprint)")
    }
}

private extension Clock where Duration == Swift.Duration {
    /// Elapsed time on this clock since the call; a method so `any Clock<Duration>` is opened.
    func stopwatch() -> () -> Duration {
        let start = now
        return { start.duration(to: now) }
    }
}

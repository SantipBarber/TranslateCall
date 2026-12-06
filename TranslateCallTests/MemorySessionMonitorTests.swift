import Foundation
import Synchronization
import Testing
@testable import TranslateCall

@MainActor @Suite struct MemorySessionMonitorTests {
    private final class Sink {
        var lines: [String] = []
    }

    private static let machine = MachineInfo(model: "Mac16,10", chip: "Apple M4", memoryGB: 8, osVersion: "macOS 27.2")

    private func makeMonitor(
        clock: TestClock, sink: Sink, script: [MemorySample?], chip: String = "Apple M4"
    ) -> MemorySessionMonitor {
        let queue = Mutex(script)
        return MemorySessionMonitor(
            clock: clock, interval: .seconds(5),
            sample: { queue.withLock { $0.isEmpty ? nil : $0.removeFirst() } },
            machine: { MachineInfo(model: "Mac16,10", chip: chip, memoryGB: 8, osVersion: "macOS 27.2") },
            log: { sink.lines.append($0) })
    }

    /// Waits for the sampler to sleep, advances one interval and waits for the line count to grow.
    private func tick(_ clock: TestClock, _ sink: Sink, expecting count: Int) async throws {
        try #require(await waitUntil { clock.sleeperCount == 1 })
        clock.advance(by: .seconds(5))
        try #require(await waitUntil { sink.lines.count >= count })
    }

    private func sample(_ footprint: Int, _ peak: Int) -> MemorySample {
        MemorySample(footprintMB: footprint, peakMB: peak)
    }

    @Test func summaryOfSamples() {
        #expect(MemorySummary.make(footprints: [300, 100, 200]) == .init(samples: 3, peakMB: 300, medianMB: 200))
        #expect(MemorySummary.make(footprints: [100, 400, 200, 300]).medianMB == 200)
        #expect(MemorySummary.make(footprints: []) == .init(samples: 0, peakMB: nil, medianMB: nil))
    }

    @Test func logsMachineThenSamplesEveryInterval() async throws {
        let clock = TestClock(), sink = Sink()
        let monitor = makeMonitor(clock: clock, sink: sink, script: [sample(120, 150), sample(130, 150)])
        monitor.start()
        #expect(sink.lines.first == "Machine Mac16,10 · Apple M4 · 8 GB RAM · macOS 27.2")
        try await tick(clock, sink, expecting: 2)
        try await tick(clock, sink, expecting: 3)
        monitor.stop()
        try #require(sink.lines.count == 4)
        #expect(sink.lines[1].hasPrefix("Memory footprint 120 MB · peak 150 MB"))
        #expect(sink.lines[1].contains("not counted"))
        #expect(sink.lines[2].hasPrefix("Memory footprint 130 MB · peak 150 MB"))
        #expect(!sink.lines[2].contains("not counted"))
    }

    @Test func machineLineOmitsEmptyChip() {
        let sink = Sink()
        let monitor = makeMonitor(clock: TestClock(), sink: sink, script: [], chip: "")
        monitor.start()
        #expect(sink.lines.first == "Machine Mac16,10 · 8 GB RAM · macOS 27.2")
        monitor.stop()
    }

    @Test func stopLogsOneSummaryAndIsIdempotent() async throws {
        let clock = TestClock(), sink = Sink()
        let monitor = makeMonitor(clock: clock, sink: sink, script: [sample(100, 100), sample(300, 300)])
        monitor.start()
        try await tick(clock, sink, expecting: 2)
        try await tick(clock, sink, expecting: 3)
        monitor.stop()
        monitor.stop()
        let summaries = sink.lines.filter { $0.hasPrefix("Memory summary") }
        try #require(summaries.count == 1)
        #expect(summaries[0].contains("peak 300 MB"))
        #expect(summaries[0].contains("2 samples"))
        #expect(summaries[0].hasPrefix("Memory summary 0m10s"))
        #expect(!monitor.isRunning)
        let count = sink.lines.count
        clock.advance(by: .seconds(30))
        await mainQueueHop()
        #expect(sink.lines.count == count)
    }

    @Test func stopBeforeFirstSampleLogsNA() {
        let sink = Sink()
        let monitor = makeMonitor(clock: TestClock(), sink: sink, script: [])
        monitor.start()
        monitor.stop()
        let summary = sink.lines.last ?? ""
        #expect(summary.hasPrefix("Memory summary"))
        #expect(summary.contains("0 samples"))
        #expect(summary.contains("n/a"))
        #expect(!summary.contains("process peak"))
    }

    @Test func stopTakesAFinalSampleAndReportsProcessPeak() async throws {
        let clock = TestClock(), sink = Sink()
        let monitor = makeMonitor(clock: clock, sink: sink, script: [sample(100, 100), sample(250, 900)])
        monitor.start()
        try await tick(clock, sink, expecting: 2)
        monitor.stop()
        let summary = try #require(sink.lines.last)
        #expect(summary.contains("2 samples"))
        #expect(summary.contains("peak 250 MB"))
        #expect(summary.hasSuffix("process peak 900 MB"))
        #expect(sink.lines.filter { $0.hasPrefix("Memory footprint") }.count == 1)
    }

    @Test func shortSessionGetsOneSampleFromStop() {
        let sink = Sink()
        let monitor = makeMonitor(clock: TestClock(), sink: sink, script: [sample(180, 200)])
        monitor.start()
        monitor.stop()
        let summary = sink.lines.last ?? ""
        #expect(summary.contains("1 samples"))
        #expect(summary.contains("process peak 200 MB"))
    }

    @Test func failedProbeTicksAreSkipped() async throws {
        let clock = TestClock(), sink = Sink()
        let monitor = makeMonitor(clock: clock, sink: sink, script: [nil, sample(200, 220)])
        monitor.start()
        // First tick: the probe fails, nothing is logged. Second tick: one footprint line.
        try #require(await waitUntil { clock.sleeperCount == 1 })
        clock.advance(by: .seconds(5))
        try #require(await waitUntil { clock.sleeperCount == 1 && clock.pendingDeadlines.first == .seconds(10) })
        try await tick(clock, sink, expecting: 2)
        monitor.stop()
        #expect(sink.lines.filter { $0.hasPrefix("Memory footprint") }.count == 1)
        #expect(sink.lines.last?.contains("1 samples") == true)
    }

    @Test func osLogLinesReachTheExport() async throws {
        let marker = "Memory test-marker-\(UUID().uuidString)"
        MemorySessionMonitor.osLog(marker)
        // The OSLogStore query takes seconds; run it off the main actor so it does not stall
        // the other main-actor suites running in parallel (their waitUntil timeouts).
        let found = try await Task.detached {
            try LogExporter.entries().contains { $0.category == "Memory" && $0.message.contains(marker) }
        }.value
        #expect(found)
    }
}

import Foundation
import Testing
@testable import TranslateCall

@MainActor
private final class FakeMemoryMonitor: MemorySessionMonitoring {
    private(set) var starts = 0
    private(set) var stops = 0
    private(set) var isRunning = false
    func start() { starts += 1; isRunning = true }
    func stop() { stops += 1; isRunning = false }
}

@MainActor
private func makeCoordinator(_ mocks: CoordinatorMocks, monitor: FakeMemoryMonitor) -> AudioCoordinator {
    AudioCoordinator(
        audioCapture: mocks.mockAudioCapture,
        systemCapture: mocks.mockSystemCapture,
        outgoingVADFactory: { mocks.mockVADFactory },
        incomingVADFactory: { mocks.mockIncomingVAD },
        outgoingSTTFactory: { _ in mocks.mockOutgoingSTT },
        incomingSTTFactory: { _ in mocks.mockIncomingSTT },
        outgoingTranslationService: mocks.mockOutgoingTranslation,
        incomingTranslationService: mocks.mockIncomingTranslation,
        outgoingTTSFactory: { _, _ in mocks.mockOutgoingTTS },
        incomingTTSFactory: { _, _ in mocks.mockIncomingTTS },
        languagePairManager: mocks.languagePairManager,
        memoryMonitor: monitor
    )
}

private struct CaptureFailure: Error {}

@Suite("AudioCoordinator memory diagnostics (REQ-MD-02, 07)", .serialized) @MainActor
struct AudioCoordinatorMemoryTests {

    @Test("a session starts the monitor once and stop() stops it", arguments: [false, true])
    func sessionStartsAndStopsMonitor(rehearsal: Bool) async {
        let mocks = CoordinatorMocks()
        let monitor = FakeMemoryMonitor()
        let coordinator = makeCoordinator(mocks, monitor: monitor)

        await coordinator.start(captureTarget: rehearsal ? nil : .app(bundleID: "com.test.call"), rehearsal: rehearsal)
        #expect(coordinator.isOutgoingActive)
        #expect(monitor.starts == 1)
        #expect(monitor.isRunning)

        await coordinator.stop()
        #expect(monitor.stops >= 1)
        #expect(!monitor.isRunning)
    }

    @Test("a failed start never leaves the monitor running")
    func failedStartNeverLeavesMonitorRunning() async {
        let mocks = CoordinatorMocks()
        mocks.mockAudioCapture.throwOnStartCapture = CaptureFailure()
        let monitor = FakeMemoryMonitor()
        let coordinator = makeCoordinator(mocks, monitor: monitor)

        await coordinator.start(captureTarget: .app(bundleID: "com.test.call"))

        #expect(!coordinator.isOutgoingActive)
        #expect(monitor.starts == 0)
        #expect(!monitor.isRunning)
    }

    @Test("the mic ending on its own stops the monitor")
    func captureEndedStopsMonitor() async {
        let mocks = CoordinatorMocks()
        let monitor = FakeMemoryMonitor()
        let coordinator = makeCoordinator(mocks, monitor: monitor)
        await coordinator.start(captureTarget: .app(bundleID: "com.test.call"))

        await coordinator.handleOutgoingCaptureEnded()

        #expect(!monitor.isRunning)
    }
}

@Suite("Engine description for the Memory log (REQ-MD-02)") @MainActor
struct EngineDescriptionTests {
    private struct PlainService {}

    @Test func playbackServiceNamesItsEngines() {
        let service = TTSPlaybackService(primary: FakeSynthesizer(engine: .voiceClone),
                                         fallback: FakeSynthesizer(engine: .avSpeech),
                                         output: FakeOutput())
        let text = AudioCoordinator.engineDescription(service)
        #expect(text == "TTSPlaybackService[voiceClone, fallback avSpeech]")
    }

    @Test func playbackServiceWithoutFallbackOmitsIt() {
        let service = TTSPlaybackService(primary: FakeSynthesizer(engine: .kokoro), output: FakeOutput())
        #expect(AudioCoordinator.engineDescription(service) == "TTSPlaybackService[kokoro]")
    }

    @Test func otherServicesUseTheirTypeName() {
        #expect(AudioCoordinator.engineDescription(PlainService()) == "PlainService")
    }
}

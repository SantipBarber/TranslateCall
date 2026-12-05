import Testing
@testable import TranslateCall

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

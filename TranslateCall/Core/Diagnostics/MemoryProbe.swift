import Darwin
import Foundation

/// Memory of this process, in MB (REQ-MD-01).
nonisolated struct MemorySample: Sendable, Equatable {
    let footprintMB: Int
    let peakMB: Int
}

/// Static facts about the Mac (REQ-MD-03).
nonisolated struct MachineInfo: Sendable, Equatable {
    let model: String
    let chip: String
    let memoryGB: Int
    let osVersion: String
}

nonisolated enum MemoryProbe {
    /// Physical footprint (what Activity Monitor shows) and its lifetime peak.
    static func current() -> MemorySample? {
        var info = task_vm_info_data_t()
        var count = mach_msg_type_number_t(
            MemoryLayout<task_vm_info_data_t>.size / MemoryLayout<integer_t>.size)
        let result = withUnsafeMutablePointer(to: &info) { ptr in
            ptr.withMemoryRebound(to: integer_t.self, capacity: Int(count)) {
                task_info(mach_task_self_, task_flavor_t(TASK_VM_INFO), $0, &count)
            }
        }
        guard result == KERN_SUCCESS else { return nil }
        let toMB: (UInt64) -> Int = { Int($0 / 1_048_576) }
        let footprint = toMB(info.phys_footprint)
        return MemorySample(footprintMB: footprint,
                            peakMB: max(footprint, toMB(UInt64(max(0, info.ledger_phys_footprint_peak)))))
    }

    static func machine() -> MachineInfo {
        let info = ProcessInfo.processInfo
        return MachineInfo(
            model: sysctlString("hw.model") ?? "",
            chip: sysctlString("machdep.cpu.brand_string") ?? "",
            memoryGB: Int((info.physicalMemory + (1 << 29)) >> 30),
            osVersion: info.operatingSystemVersionString)
    }

    private static func sysctlString(_ name: String) -> String? {
        var size = 0
        guard sysctlbyname(name, nil, &size, nil, 0) == 0, size > 0 else { return nil }
        var buffer = [CChar](repeating: 0, count: size)
        guard sysctlbyname(name, &buffer, &size, nil, 0) == 0 else { return nil }
        let bytes = buffer.prefix { $0 != 0 }.map { UInt8(bitPattern: $0) }
        return String(bytes: bytes, encoding: .utf8)
    }
}

---
type: hito
status: hecho
fecha: 2026-03-07
tags: [hito, m1]
summary: Proyecto Xcode con Swift 6 estricto, captura de audio (AudioManager) y UI mínima.
updated: 2026-12-04
---

# M1 Fundamentos

Volver a [[Hitos]] · Anterior: [[M0 Pruebas de concepto]] · Siguiente: [[M2 Pipeline de voz]] · Specs: `specs/m1-foundation/`

| Feature | Qué | Decisiones clave |
|---|---|---|
| F1.1 Proyecto | Xcode, SPM, SwiftLint, CI | Concurrencia estricta desde el día 1; solo SPM; `PrivacyInfo.xcprivacy` sin recogida de datos. Sandbox previsto, luego descartado ([[Sin sandbox y firma de desarrollo]]) |
| F1.2 Audio | `AudioManager` sobre AVAudioEngine: dispositivos, captura 48 kHz → 16 kHz, nivel, conexión en caliente (`DeviceMonitor`) | Streams `AsyncStream<AVAudioPCMBuffer>` |
| F1.3 UI básica | Ventana 480×300, selectores, Start/Stop, medidor, `TranslationBridge` vacío | `AudioViewModel` como puente |

**Lección:** macOS 15 es el mínimo real (Translation); `SWIFT_DEFAULT_ACTOR_ISOLATION = MainActor` rompe los taps de audio si no se marca `nonisolated` ([[Lecciones técnicas]]).

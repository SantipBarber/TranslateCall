---
type: arquitectura
status: vigente
tags: [código, estructura, swift]
summary: Estructura del repo y del código Swift — carpetas, tamaños, ficheros grandes, dependencias y tiers de tests.
updated: 2026-12-04
---

# Mapa del código

Volver a [[Pipeline de traducción]] · Dependencias: [[Licencias y dependencias]]

**App:** ~23 000 líneas Swift en 220 ficheros · macOS 15.0+ · Swift 6 con aislamiento por defecto `MainActor` · bundle `com.spbarber.TranslateCall` · versión 0.10.0.
**Tests:** ~23 000 líneas en 175 ficheros · **1 154 tests** (Swift Testing).

| Carpeta | Ficheros | Líneas | Qué hay |
|---|---|---|---|
| `App/` | 8 | ~700 | `TranslateCallApp`, `AppContainer`, `TranslationBridge`, abridores de ventanas |
| `Core/Audio/` | 29 | ~3 000 | `AudioCoordinator(+8)`, `AudioManager`, `SystemAudioCaptureService`, `TurnCommitter`, `MicEchoGate`, `SelfEchoGuard`, rutas y dispositivos |
| `Core/VAD/` | 7 | ~900 | `VADProvider`, Silero, Energía, `TentativeTracker` |
| `Core/STT/` | 14 | ~1 400 | Selector, Apple Speech, Parakeet, Whisper y sus gestores de modelo |
| `Core/Translation/` | 7 | ~400 | Selector, `AppleTranslationService`, `LanguagePairManager`, `ClauseSplitter` |
| `Core/TTS/` | 28 | ~3 000 | Selector, `TTSPlaybackService(+Worker/+Attempt/+Drain)`, AVSpeech, Kokoro, Edge (Starscream, MP3), salida, métricas |
| `Core/VoiceCloning/` | 15 | ~2 600 | Qwen (gestor, cliente, sintetizador, puerta MLX, caché de referencia), perfiles de voz, grabación, vista previa |
| `Core/Setup/` | 14 | ~1 700 | `SetupChecks`, `Rehearsal`, BlackHole, apps de llamada, permisos, medidores |
| `Core/Models/` | 8 | ~900 | Catálogo, caché, descargas, precarga, política de nube |
| `Core/Trace/` | 6 | ~850 | Trazas |
| `Core/Session/`, `Core/Diagnostics/` | 5 | ~200 | Estado de dirección, pausa, transcripción, exportar logs |
| `Features/` | 60 | ~6 500 | Main, Settings, Setup, StatusPanel, VoiceCloning, Models, MenuBar, Session |
| `UI/` | 5 | ~160 | Theme y componentes |

**Ficheros más grandes:** `AudioCoordinator` 400 (en el límite de SwiftLint), `AudioViewModel` 394, `AudioManager` 359, `VoicePreviewService` 353, `VoiceProfileStore` 341, `SetupChecks` 339. **0 TODO/FIXME**: la deuda vive en `specs/*/backlog.md`.

**Tests:** Unit (~109 ficheros, sin red ni micro ni modelos) · Integration (17, audio y frameworks reales) · Bench (8 + 6 escenarios) · Mocks y Support. Ver [[Niveles de tests]].

**Otras carpetas del repo:** `specs/` (SDD por hito), `docs/` (en gran parte obsoleta, ver [[Estado de la documentación]]), `bench/` (manifiesto 877 clips, referencia, umbrales, licencias), `tools/` (tcbench en Python, scripts, `versions.env`), `scripts/` (release), `design/` (prototipo .pen), `.opengrep/`, `.github/`.

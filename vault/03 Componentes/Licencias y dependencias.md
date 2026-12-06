---
type: componente
status: vigente
tags: [licencias, dependencias, spm]
summary: Dependencias Swift con versión y licencia, modelos descargados y datasets del bench; qué hay que revisar antes de distribuir.
updated: 2026-12-04
---

# Licencias y dependencias

Volver a [[Componentes]] · Fuente: `TranslateCall.xcodeproj/project.xcworkspace/xcshareddata/swiftpm/Package.resolved`, `bench/licences.json`

## Paquetes Swift
| Paquete | Versión | Uso | Licencia | Nota |
|---|---|---|---|---|
| FluidAudio | `main` @ 13990a0f | Silero VAD, Parakeet | Apache-2.0 (verificar) | Fijado a rama |
| [[mlx-audio-swift]] | fork @ 3b01302 | Qwen3-TTS, Kokoro | MIT | **Fork** |
| WhisperKit | 0.17.0 | Whisper | MIT | |
| Starscream | 4.0.8 | WebSocket Edge TTS | Apache-2.0 | Se va si se retira Edge |
| EventSource | 1.6.0 | Transitiva (swift-huggingface) | MIT | Rompió el build con Xcode 27.1 en 1.4.1 |
| swift-argument-parser | 1.7.0 | Herramientas | Apache-2.0 | |
| mlx-swift, swift-huggingface, swift-transformers, swift-jinja… | — | Transitivas | Varias | |

## Modelos (se descargan al Mac)
| Modelo | Licencia | Notas |
|---|---|---|
| Qwen3-TTS 0.6B Base (mlx-community 8-bit) | Apache-2.0 | Conversión de la comunidad |
| Kokoro v1.0 | Apache-2.0 | |
| Parakeet TDT 0.6B v3 | CC-BY-4.0 | Atribución |
| Whisper (argmax CoreML) | MIT | |
| Silero VAD | MIT | |

## Otros
- [[BlackHole]]: GPL-3.0 (no se distribuye con la app hoy).
- Datasets del bench: FLEURS (CC-BY-4.0), Common Voice 27.0 es (CC0), NTREX-128 (CC-BY-SA-4.0); VoxPopuli retirado; Smart Turn v3 test aplazado.
- Sin revisar: términos de Edge TTS; necesidad de pantalla de «Acerca de / licencias de terceros» en la app.

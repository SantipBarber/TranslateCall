---
type: investigación
status: vigente
fecha: 2026-11-01
tags: [tts, clonación, licencias]
summary: Estudio de alternativas a Qwen3-TTS; veredicto, seguir con Qwen. Pendientes: PoC de Qwen 1.7B y Pocket TTS.
updated: 2026-12-04
---

# Modelos TTS alternativos

Volver a [[Investigación]] · Decisión: [[Qwen3-TTS para la voz clonada]] · Fuente: `specs/m9-product/qwen-streaming/research-tts-models.md`, `~/Desarrollo/poc-pocket-tts/`

| Modelo | Datos | Veredicto |
|---|---|---|
| **Qwen3-TTS 0.6B** (actual) | WER ES 1,49 %, SIM 81,2 % | En uso |
| Qwen3-TTS 1.7B | WER ES 1,13 %, SIM 81,4 %; RTF 0,61 vs 0,45; memoria MLX pico 7,5 vs 6,2 GB (Python) | **PoC pendiente (QS-3a)**; en escucha a ciegas supera a 0.6B |
| Pocket TTS (Kyutai) | ~100M, MIT, ~200 ms primer trozo, ES/EN/DE (sin UK), clona sin transcripción; ya hay módulo en mlx-audio-swift y en FluidAudio | **PoC pendiente (QS-3b)**: pesos restringidos en HF; licencia MIT vs CC-BY-4.0 en FluidAudio a aclarar. Buen candidato a respaldo ligero |
| VoxCPM2 | Mejor SIM (83 %) pero 2B y streaming falso en Swift | Descartado salvo prioridad de similitud |
| Kokoro | 82M, rápido, sin clonación ni streaming | En uso como voz estándar EN |
| Chatterbox, MOSS-TTS Nano, Audio8 | — | Inferiores o sin verificar |
| Voxtral TTS, OmniVoice, Higgs, Phonon, Fish, Breeze, XTTS-v2 | Licencias no comerciales o de investigación / demasiado grandes | Descartados |
| Piper uk_UA | Ucraniano local sin clonación | Opción para ucraniano |

Referencia de calidad: escucha a ciegas (2026-11-01, escena de 20 s) → **ElevenLabs IVC > Qwen 1.7B > Qwen 0.6B**. El usuario: el 1.7B merece la pena si se acerca a ElevenLabs.

---
type: hito
status: hecho
fecha: 2026-03-12
tags: [hito, m6]
summary: Motores de más calidad para inglés: Parakeet (STT) y Kokoro (TTS), con selectores de motor y métricas.
updated: 2026-12-04
---

# M6 Voz mejorada

Volver a [[Hitos]] · Siguiente: [[M7 Clonación de voz]] · Specs: `specs/m6-enhanced-speech/`

| Feature | Qué | Decisiones clave |
|---|---|---|
| F6.1 [[Parakeet]] | STT vía FluidAudio (CoreML/ANE), ~800 MB | Mismo protocolo; `STTEngineSelector` por idioma y preferencia; métricas A/B en memoria |
| F6.2 [[Kokoro]] | TTS inglés de calidad | Mismo protocolo; `TTSEngineSelector`; vista previa de voz. Hoy se carga vía [[mlx-audio-swift]] |

Patrón: **selector de motor + gestor de modelo (actor singleton) + métricas**, replicado después para Whisper, Qwen y traducción.

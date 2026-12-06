---
type: hito
status: hecho
fecha: 2026-03-16
tags: [hito, m7]
summary: Perfiles de voz cifrados y clonación con Qwen3-TTS en Swift nativo, tras descartar CSM-1B.
updated: 2026-12-04
---

# M7 Clonación de voz

Volver a [[Hitos]] · Siguiente: [[M8 Cobertura de idiomas]] · Specs: `specs/m7-voice-cloning/` · Versión **v0.7.0** (con M6)

| Feature | Qué | Decisiones clave |
|---|---|---|
| F7.1 Perfiles de voz | Grabación guiada (30 s entonces), transcripción, **cifrado AES-256-GCM** con clave en el Llavero (`.vpf`), control de calidad (nivel, recorte, voz útil) | `VoiceProfileStore`, `VoiceProfileRecorder`, `VoiceProfileManager` |
| F7.2 CSM-1B | **SUPERSEDED** (2026-03-14): necesitaba Python, solo inglés, similitud 0,65 | — |
| F7.2 [[Qwen3-TTS]] | Clonación con `mlx-audio-swift`, 0.6B Base 8-bit, 10 idiomas, translingüe, similitud 0,89 | Prioridad TTS: clon > Kokoro > AVSpeech; un modelo MLX a la vez; timeout 10 s (luego streaming) |
| F7.3 UX de clonación | Vista previa, comparación A/B con AVSpeech, reproducir la grabación, previa por idioma | Desactivado durante la llamada |

Decisión: [[Qwen3-TTS para la voz clonada]]. Problema que arrastró hasta M9: 5–8 s por frase sin streaming → [[qwen-streaming]].

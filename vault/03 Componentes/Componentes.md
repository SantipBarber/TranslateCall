---
type: índice
status: vigente
tags: [componentes, motores]
summary: Motores y piezas externas por etapa del pipeline, con estado y licencia.
updated: 2026-12-04
---

# Componentes

Volver a [[Mapa del proyecto]] · Cómo encajan: [[Pipeline de traducción]]

```base
filters:
  and:
    - file.inFolder("03 Componentes")
    - type == "componente"
views:
  - type: table
    name: Componentes
    order: [file.name, etapa, status, licencia, ubicación, summary]
```

| Etapa | Motores |
|---|---|
| Ruta de audio | [[BlackHole]] |
| VAD | [[Silero VAD]] (+ energía) |
| STT | [[Apple Speech]] · [[Parakeet]] · [[WhisperKit]] |
| Traducción | [[Apple Translation]] |
| TTS | [[AVSpeech]] · [[Kokoro]] · [[Qwen3-TTS]] (clon) · [[Edge TTS]] (nube, roto) |
| Librerías | [[mlx-audio-swift]] · FluidAudio · [[Licencias y dependencias]] |

**Perfiles del bench:** *Basic* = Apple Speech + Apple Translation + AVSpeech (instalación limpia). *Best local* = Parakeet (EN) / mejor STT local ES + Apple Translation + Kokoro (EN) + voz clonada.

---
type: componente
status: vigente
etapa: TTS
licencia: "Apache-2.0"
ubicación: local, MLX
tags: [componente, tts, kokoro, mlx]
summary: TTS neuronal ligero (82M) para inglés, voz estándar de calidad; sin clonación ni streaming.
updated: 2026-12-04
---

# Kokoro

Volver a [[Componentes]] · Hito: [[M6 Voz mejorada]]

- Kokoro v1.0 (82M) sobre MLX a través de [[mlx-audio-swift]] (`KokoroUtteranceSynthesizer`, `KokoroModelManager`). Voz por defecto `af_heart`.
- Solo en-US en el catálogo; muy rápido (RTF ~23× en M4 Pro) pero **sin streaming** y sin clonación.
- Voz entrante en inglés y saliente si no hay clon.
- Pendiente: carga en Start en vez de en la precarga (UI-S5). F8.5.2 M5 inconcluso (A16).

---
type: decisión
status: vigente
fecha: 2026-03-16
tags: [tts, clonación, qwen]
summary: La voz del usuario se clona con Qwen3-TTS 0.6B (ICL con una referencia corta) vía mlx-audio-swift; CSM-1B y el DSP se descartaron.
updated: 2026-12-04
---

# Qwen3-TTS para la voz clonada

Volver a [[Decisiones]] · Componente: [[Qwen3-TTS]] · Hito: [[M7 Clonación de voz]]

**Historia.**
- M0: clonación por DSP → **NO-GO**.
- M7: se empezó con CSM-1B (spec `f7.2-csm1b-integration-SUPERSEDED`) y se pivotó a **Qwen3-TTS** sobre MLX (2026-03-16).
- M9 (2026-11-01): estudio de modelos TTS (`research-tts-models.md`) → **seguir con Qwen**. Pocket TTS bloqueado por pesos restringidos en Hugging Face; 1.7B pendiente de PoC (QS-3).

**Cómo se usa hoy.** Qwen3-TTS-12Hz-0.6B-Base 8-bit, clonación ICL con referencia de **8 s** elegida de oído ([[Referencia de voz corta]]), streaming con `streamingInterval` 0,32, caché de referencia (PR #17), cebado del decodificador por adelantado (fork, [[Fork de mlx-audio-swift]]).

**Límites.** Sin ucraniano. Uso de memoria alto. Escucha a ciegas (2026-11-01): ElevenLabs IVC > Qwen 1.7B > Qwen 0.6B en entonación y pausas.

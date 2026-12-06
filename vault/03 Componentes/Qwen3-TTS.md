---
type: componente
status: vigente
etapa: TTS (clonación)
licencia: "Apache-2.0 (Qwen3-TTS)"
ubicación: local, MLX, ~1,9 GB
tags: [componente, tts, clonación, qwen, mlx]
summary: Modelo que clona la voz del usuario (Qwen3-TTS 12 Hz 0.6B Base, 8-bit, MLX) en streaming con referencia de 8 s.
updated: 2026-12-04
---

# Qwen3-TTS

Volver a [[Componentes]] · Decisión: [[Qwen3-TTS para la voz clonada]] · Feature: [[qwen-streaming]] · Librería: [[mlx-audio-swift]]

- Modelo: `mlx-community/Qwen3-TTS-12Hz-0.6B-Base-8bit` (~1,9 GB en `~/.cache/huggingface/hub/mlx-audio/`). ~10 idiomas (ES, EN, DE…); **sin ucraniano**.
- Código: `QwenCloneModelManager`, `QwenCloneClient`, `QwenUtteranceSynthesizer`, `QwenCloneConfiguration`, `MLXInferenceGate(+Stream)`, `ReferenceAudioCache`, `VoiceProfileStore`.
- Modo: **ICL** (referencia + transcripción) con `generateStream`, `streamingInterval` 0,32.
- **Rendimiento (Release, M4):** primer trozo ~0,27–0,30 s en caliente con referencia de 8 s; 18–23 tok/s (tiempo real necesita 12,5); en Debug no llega a tiempo real. TTS primer audio en el bench: ~285 ms.
- **Memoria:** ~2,5 GB estimados; en Python el pico MLX llegó a 6,2 GB (sin verificar en Swift) → medir antes de fijar requisitos mínimos.
- **Problemas resueltos:** tono agudo (cebado ICL, fork), referencia recalculada cada frase (caché, PR #17).
- **Abiertos:** QS-1 sin cancelación; `voice-pitch` ~2/5 fuera de ±12 %; arranque en frío; 1.7B y fine-tuning por explorar ([[Modelos TTS alternativos]], [[Fine-tuning de Qwen3-TTS]]).

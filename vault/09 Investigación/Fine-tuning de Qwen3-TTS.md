---
type: investigación
status: en espera
fecha: 2026-11-07
tags: [fine-tuning, qwen, voz, mac]
summary: Spike de afinado de Qwen3-TTS 0.6B en el Mac (MPS) — funciona con 3 arreglos, pero pide 24,8 GB. Esperando las grabaciones del usuario.
updated: 2026-12-04
---

# Fine-tuning de Qwen3-TTS

Volver a [[Investigación]] · Decisión: [[Entrenar la voz en el Mac del usuario]]

**Por qué podría ayudar.** El SFT oficial (QwenLM `finetuning/`) mete la voz en el modelo como hablante CustomVoice: la inferencia ya no necesita referencia ICL (prompt más corto, sin cebado del decodificador) → menos latencia y memoria, y quizá mejor voz.

**Spike (2026-11-07, M4 24 GB).** El script oficial necesita 3 arreglos sacados de issues upstream: proyección de texto en 0.6B (#120/#335), etiquetas desplazadas dos veces (#179), lr 2e-6 y 1 s de silencio por clip (#39). En Mac: `sdpa`, sin precisión mixta.
- 15 épocas, 41 min, **pico 24,8 GB** con swap fuerte.
- **Época 5:** Whisper transcribe exacto; F0 92/90 Hz vs 89 Hz de referencia. Épocas 10/15 pierden el fin de frase (sobreajuste con 80 clips).

**Material permanente.** `~/Library/Application Support/TranslateCall/FineTune/`: `grabador/` (300 frases FLEURS train: 180 en + 120 es), `entrenamiento/` (sft_mac2.py, infer.py, run_spike2.sh), `INSTRUCCIONES.md`.

**Bloqueo.** El usuario no ha grabado (`recordings/` no existe, comprobado 2026-12-04). Plan propuesto: ráfagas de ~10 min; primer entrenamiento con ~60 frases (30 en + 30 es) para ver si supera al ICL.

**Riesgos para producto.** Memoria (LoRA o lotes menores), tiempo de entrenamiento, cargar el checkpoint en mlx-audio-swift (CustomVoice sin verificar con nuestro modelo). Sin data no se sabe si gana al ICL.

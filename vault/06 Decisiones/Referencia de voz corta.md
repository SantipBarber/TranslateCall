---
type: decisión
status: vigente
fecha: 2026-11-01
tags: [clonación, latencia, qwen]
summary: La referencia de voz para clonar dura ~8 s (elegida de oído entre 5/8/10 s), con su transcripción; primer audio ~0,3 s en caliente.
updated: 2026-12-04
---

# Referencia de voz corta

Volver a [[Decisiones]] · [[Qwen3-TTS]] · [[qwen-streaming]]

- Con la referencia de 31 s cada frase tardaba 5–8 s (sin streaming) y el primer audio ~0,62 s (con streaming).
- El usuario grabó 5, 8 y 10 s y eligió **8 s** de oído (empate ECAPA con 10 s). Primer trozo en caliente: 0,27/0,30/0,34 s.
- Exige transcripción exacta de la referencia → grabación guiada con texto en pantalla (perfil «Santi-Español», 7,61 s).
- La app rechaza voces con <8 s de voz útil (`VoiceTranscriptView.isQualityBlocked`) y avisa si el micro graba bajo.

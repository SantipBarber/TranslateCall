---
type: arquitectura
status: vigente
tags: [vad, fin-de-turno, latencia]
summary: Cómo decide la app que una frase ha terminado y cómo adelanta trabajo sin enviar frases cortadas.
updated: 2026-12-04
---

# Fin de turno y procesamiento anticipado

Volver a [[Pipeline de traducción]] · Decisión: [[Procesamiento anticipado del turno]] · Futuro: [[Fin de turno semántico]]

1. **Silero VAD** (FluidAudio, trozos de 256 ms) marca voz/silencio. Pausa para cerrar turno: **0,6 s** por defecto (ajustable 0,4–1,2 s en «Pausa para traducir»).
2. En el **primer trozo silencioso** el segmento se emite como *provisional* (`TentativeTracker`): STT y traducción arrancan ya.
3. `TurnCommitter` guarda el resultado. Si el silencio llega a la pausa → *commit* y se entrega a TTS. Si el hablante sigue → *retract* y se descarta lo adelantado.
4. Parakeet necesita ≥1 s de audio: se rellena con silencio.

**Efecto:** VAD efectivo ~900 → ~400 ms sin más cortes. **Límite:** sigue siendo una pausa fija; vacilaciones largas cortan frases (escenarios `pause-*`). Mejoras posibles: tramas de 32 ms (~110 ms), Smart Turn v3, detector semántico.

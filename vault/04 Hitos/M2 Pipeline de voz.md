---
type: hito
status: hecho
fecha: 2026-03-08
tags: [hito, m2]
summary: VAD (Silero), reconocimiento (Apple Speech) y síntesis (AVSpeech) como servicios intercambiables.
updated: 2026-12-04
---

# M2 Pipeline de voz

Volver a [[Hitos]] · Siguiente: [[M3 Núcleo de traducción]] · Specs: `specs/m2-speech-pipeline/`

| Feature | Qué | Decisiones clave |
|---|---|---|
| F2.1 VAD | `VADService` (actor) → `SpeechSegment` 16 kHz | [[Silero VAD]] con trozos de 256 ms; **buffer previo de ~360 ms** para no perder la primera sílaba; respaldo por energía |
| F2.2 STT | `AppleSpeechService` por segmento completo | Confianza = media de segmentos, **umbral 0,60** (AC-STT-04, ver [[Umbral de confianza STT 0.60]]); on-device preferido; SpeechAnalyzer anotado como futuro |
| F2.3 TTS | `AVSpeechService` con `write(toBufferCallback:)` | Permite enrutar a un dispositivo (BlackHole); voces premium > enhanced > default; motor de audio propio para TTS |

Patrón que se mantiene: **protocolos de servicio** (`VADService`, `SpeechRecognizerService`, `SynthesisService`) para cambiar motor sin tocar el coordinador.

---
type: componente
status: vigente
etapa: TTS
licencia: "Sistema (Apple)"
ubicación: local
tags: [componente, tts, apple]
summary: Voz del sistema; respaldo universal y voz estándar para la mayoría de idiomas.
updated: 2026-12-04
---

# AVSpeech

Volver a [[Componentes]]

- `AVSpeechSynthesizer` (`AVSpeechUtteranceSynthesizer`). Primer audio ~50–110 ms.
- Respaldo de toda la cadena TTS: si la voz clonada tarda >3 s al primer trozo o falla, la frase sale con AVSpeech.
- Voz estándar elegible por idioma en Ajustes › Voces (voces Premium del sistema si están descargadas).
- macOS 26.2+ trae voz ucraniana (BUG-2 mitigado).
- Calidad «robótica» frente a Kokoro o el clon.

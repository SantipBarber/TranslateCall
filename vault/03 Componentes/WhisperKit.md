---
type: componente
status: vigente
etapa: STT
licencia: "MIT (WhisperKit) / MIT (Whisper)"
ubicación: local, descarga
tags: [componente, stt, whisper]
summary: STT multilingüe (99+ idiomas) en CoreML; respaldo para idiomas sin otro motor.
updated: 2026-12-04
---

# WhisperKit

Volver a [[Componentes]] · Hito: [[M8 Cobertura de idiomas]]

- Argmax **WhisperKit 0.17.0**, modelos `openai_whisper-tiny/base/small` en CoreML (`WhisperSpeechService`, `WhisperModelManager`).
- Primero en el catálogo por defecto (`default: whisper, appleSpeech`) para idiomas que no son inglés, si está en disco.
- M8: ~133 ms de media (modelo base), confianza 0,69–0,78.
- Pendiente: elegir tamaño de Whisper en la UI (idea); ucraniano con `small` (T2 de M8.5); el progreso de descarga no se informa (UI-S2); caché corrupta puede re-descargar (UI-B4).

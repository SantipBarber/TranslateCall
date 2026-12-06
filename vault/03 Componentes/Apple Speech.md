---
type: componente
status: vigente
etapa: STT
licencia: "Sistema (Apple)"
ubicación: local
tags: [componente, stt, apple]
summary: Reconocimiento de voz del sistema; respaldo universal y motor por defecto en español.
updated: 2026-12-04
---

# Apple Speech

Volver a [[Componentes]] · Etapa: [[Pipeline de traducción]]

- `SFSpeechRecognizer` en el dispositivo (`AppleSpeechService`). Sin descarga; necesita permiso de reconocimiento de voz.
- Respaldo final del selector STT; en el perfil Basic del bench.
- **Umbral de confianza 0,60** ([[Umbral de confianza STT 0.60]]): debajo, se descarta y se traza.
- No determinista entre ejecuciones (WER varía hasta 2,8 puntos en el set PR).
- Oportunidad: **SpeechAnalyzer** (macOS 26+) con resultados parciales casi inmediatos ([[Informe de latencia]]).

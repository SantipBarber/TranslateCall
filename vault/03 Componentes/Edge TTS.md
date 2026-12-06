---
type: componente
status: roto (A27)
etapa: TTS
licencia: "Servicio de Microsoft (términos sin revisar)"
ubicación: nube
tags: [componente, tts, nube, edge]
summary: TTS en la nube de Microsoft Edge (300+ voces) con consentimiento; responde 403 desde octubre de 2026.
updated: 2026-12-04
---

# Edge TTS

Volver a [[Componentes]] · Hito: [[M8 Cobertura de idiomas]] · Decisión abierta en [[Decisiones pendientes]]

- Cliente WebSocket propio con **Starscream 4.0.8** (Apple no permite la cabecera `Origin` personalizada), decodificador MP3, catálogo de voces, consentimiento (`EdgeTTSConsentManager`, `CloudPolicy`).
- Pensado para idiomas sin buena voz local (p. ej. ucraniano `uk-UA-PolinaNeural`).
- **A27:** 403 desde 2026-10-17. En el catálogo `unavailable: true`; la UI lo muestra «No disponible temporalmente».
- **Riesgos:** servicio no oficial (endpoint del navegador Edge), términos de uso dudosos para un producto, y rompe el mensaje «nada sale de tu Mac» ([[Privacidad y datos]]). Recomendación: retirarlo de v1.0.

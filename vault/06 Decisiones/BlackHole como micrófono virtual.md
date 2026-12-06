---
type: decisión
status: vigente
fecha: 2026-01-31
tags: [audio, blackhole, llamadas]
summary: La voz traducida llega a Zoom/Teams/Meet a través del dispositivo virtual BlackHole 2ch, que la app de llamadas usa como micrófono.
updated: 2026-12-04
---

# BlackHole como micrófono virtual

Volver a [[Decisiones]] · Componente: [[BlackHole]] · Arquitectura: [[Rutas de audio y BlackHole]]

**Contexto.** Para que el otro lado oiga la traducción, la app de llamadas tiene que recibirla como si fuera un micrófono. Sin driver propio no hay otra vía en macOS.

**Decisión.** PoC de M0 (PASS, 48 kHz estéreo): TranslateCall escribe la voz traducida en **BlackHole 2ch** y el usuario elige «BlackHole 2ch» como micrófono en su app de llamadas. El audio entrante se captura con ScreenCaptureKit (audio de la app).

**Consecuencias.**
- El usuario tiene que **instalar BlackHole** y configurar el micro de su app de llamadas → el asistente de primera ejecución ([[ui-first-run]]) lo guía y comprueba.
- Obliga a [[Sin sandbox y firma de desarrollo]] → no cabe en la Mac App Store tal cual.
- Pendiente estratégico (aplazado desde M8.5): driver de audio propio o detección automática ([[Backlog M9]] UI-F1).

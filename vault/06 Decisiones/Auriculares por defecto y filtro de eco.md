---
type: decisión
status: vigente
fecha: 2026-11-03
tags: [eco, audio, half-duplex]
summary: Auriculares por defecto; con altavoces, puerta de eco en el micro y filtro de autoeco por solapamiento de palabras, con detección automática de la salida.
updated: 2026-12-04
---

# Auriculares por defecto y filtro de eco

Volver a [[Decisiones]] · Arquitectura: [[Eco y modo altavoces]]

**Contexto.** Si el micro oye la traducción por los altavoces, se reenvía a la llamada y vuelve, y cada vuelta deforma la frase (Q6). La supresión en la etapa de traducción se descartó.

**Decisión en dos pasos.**
1. F8.5.3 (2026-10-05, PR #6): **auriculares por defecto**; con «Uso altavoces», `MicEchoGate` silencia el micro antes del VAD mientras suena el TTS entrante + 300 ms. Se eliminó `HalfDuplexManager`.
2. Escenarios (2026-11-03, PR #15, elección «Auto + filtro»): `OutputRouteMonitor` detecta altavoces y sube el modo efectivo; `SelfEchoGuard` descarta frases que solapan ≥0,8 en palabras con lo que acaba de sonar (0,6 mientras suena o 2 s después; mínimo 5 palabras; ventana 20 s).

**Consecuencias.** Los 4 escenarios de eco pasan. Pendiente estratégico (aplazado): cancelación de eco acústica (AEC) real.

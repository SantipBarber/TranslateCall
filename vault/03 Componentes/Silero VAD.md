---
type: componente
status: vigente
etapa: VAD
licencia: "MIT (FluidAudio) / MIT (Silero)"
ubicación: local
tags: [componente, vad, fluidaudio]
summary: Detector de voz principal (Silero v3 en CoreML vía FluidAudio), con respaldo por energía.
updated: 2026-12-04
---

# Silero VAD

Volver a [[Componentes]] · Etapa: [[Fin de turno y procesamiento anticipado]]

- **Qué:** Silero VAD v3 compilado a CoreML, a través del paquete **FluidAudio** (rama `main`, revisión fijada `13990a0f`). `SileroVADService`.
- **Respaldo:** `EnergyVADService` (umbral de energía) mientras Silero carga o si falla; recarga en segundo plano (REQ-V-01…04).
- **Parámetros:** trozos de 256 ms; pausa de fin de turno 0,6 s (0,4–1,2). Silero entrega el segmento ~717 ms tras el fin de voz (aceptado en F8.5.3) → resuelto con procesamiento anticipado.
- **Mejora pendiente:** tramas nativas de 32 ms (~110 ms menos); comprobar si FluidAudio lo permite.
- **Riesgo:** FluidAudio fijado a una rama, no a una versión.

---
type: hito
status: hecho
fecha: 2026-03-10
tags: [hito, m4]
summary: Pipeline bidireccional con AudioCoordinator, captura de la app de llamadas con ScreenCaptureKit, half-duplex y asistente de configuración.
updated: 2026-12-04
---

# M4 Pipeline completo

Volver a [[Hitos]] · Siguiente: [[M5 Beta]] · Specs: `specs/m4-full-pipeline/`

| Feature | Qué | Decisiones clave |
|---|---|---|
| F4.1 Bidireccional | `AudioCoordinator` dueño de ambas direcciones; `SystemAudioCaptureService` con **ScreenCaptureKit** filtrando la app | Dos bridges, dos servicios; entrante con VAD de energía (ahorro de memoria; cambiado después) |
| F4.2 Half-duplex | `HalfDuplexManager` (escuchando/hablando/transición, 300 ms) | **Eliminado en F8.5.3** ([[Eco y modo altavoces]]) |
| F4.3 Integración con llamadas | `SetupManager`, asistente de 4 pasos, apps conocidas (Zoom, Teams, Meet, Discord), prueba de ruta | **Sustituido en M9** por [[ui-first-run]] |

**Puertas de aceptación que nunca se marcaron:** llamada real en Zoom, latencia <3 s, **estabilidad de 30 min** → siguen pendientes ([[Checklists manuales pendientes]]).

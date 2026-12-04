---
type: arquitectura
status: vigente
tags: [trazas, métricas, observabilidad]
summary: El sistema de trazas por etapa que alimenta el bench, y las métricas y logs visibles para el usuario.
updated: 2026-12-04
---

# Trazas y métricas

Volver a [[Pipeline de traducción]] · Consumidor: [[Benchmark (tcbench)]]

- **`Core/Trace/`**: `TraceEvent` (dirección, seq, etapa, ns), `TraceSink`, `PipelineTracer` y decoradores (`TracingVADService`, `TracingSTTService`, `TracingTranslationService`, `TracingSynthesisService`). Eventos especiales: `vadEnd` (duración de voz y silencio), `dropped` (`low-confidence`, texto, confianza), `translatedAll`, `ttsPartBuffer`, `handoffGapMs`.
- **En la app:** métricas STT/TTS en Ajustes › Avanzado › Métricas; «Exportar logs…» de la sesión actual.
- **Huecos:** la app no conecta las trazas al panel (UI-L1, sin etiqueta de latencia); el log exporta el locale como `<private>` y no dice qué motor está activo; **no hay informes de fallos** (crash reporting) ni telemetría opcional → [[Brechas para el lanzamiento]].

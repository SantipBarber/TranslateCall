---
type: pendiente
status: vigente
tags: [backlog, m9]
summary: El backlog de M9 (specs/m9-product/backlog.md) agrupado por tema y prioridad para producto; 23 abiertos, 9 cerrados.
updated: 2026-12-04
---

# Backlog M9

Volver a [[Mapa del proyecto]] · Fuente de verdad: `specs/m9-product/backlog.md` (este resumen puede quedarse viejo; manda el fichero) · Problemas: [[Problemas conocidos]]

Prioridad para producto (mía, a validar): **P1** bloquea una beta, **P2** pulido antes de v1.0, **P3** mejora futura.

## Motores y latencia
| Id | Qué | P |
|---|---|---|
| QS-7 | Volver a mlx-audio-swift oficial (hoy fork); #391 abierta; upstream v0.2.1 | P2 |
| QS-6 | Referencia formal del perfil Best en el bench | P2 |
| QS-1 | Cancelar la generación de mlx-audio (upstream) | P2 |
| QS-3 | PoC Qwen3-TTS 1.7B (a) y Pocket TTS (b) | P3 |
| QS-2 | Detector semántico de fin de turno | P3 |
| QS-4 | Streaming en la vista previa de voz | P3 |
| A30 | `isSpeaking` tardío desde macOS 27.2 | P3 |

## Interfaz
| Id | Qué | P |
|---|---|---|
| UI-B6 | Panel: trunca nombre de app, iconos por texto, reubicación al cambiar pantalla, «Translating…» duplicado | P2 |
| UI-B7 | Barra de menús: subtítulo trunca el par; punto sobre el glifo | P2 |
| UI-B8 | Ventana: etiqueta «On-device», toggle de voz pegado, accesibilidad | P2 |
| UI-B10 | Alertas en reposo roban el foco; alertas al parar se pierden | P2 |
| UI-B11 | CallAppMonitor: deinit, «.app», fila extra de Teams classic | P2 |
| UI-B12, UI-S6 | Localización y VoiceOver | **P1** si se lanza en español |
| UI-S2 | Progreso real de descargas | P2 |
| UI-L1 | Latencia visible en el panel | P3 |
| UI-F1 | Detectar si la app de llamadas usa BlackHole como micro | P2 |
| UI-S1 | Edge TTS (A27) | P2 (decidir) |

## Robustez y tests
| Id | Qué | P |
|---|---|---|
| UI-B4 | Descargar/descargar Qwen y Whisper sin cancelar cargas | P2 |
| UI-S4 | `stateStream` de un solo consumidor | P2 |
| UI-S5 | Kokoro sin modo «solo cargar» | P3 |
| UI-B5 | Huecos de tests (Readiness, permisos, OpenAtLogin) | P2 |
| A29 | Test inestable con `UserDefaults.standard` | P3 |

## Cerrados en M9
UI-L2, UI-B1, UI-B2, UI-B3, UI-B9, UI-F2, UI-S3, QS-5, QS-8.

**Ojo:** el backlog es de deuda técnica. **No recoge lo que falta para lanzar** (distribución, legal, onboarding real, etc.): eso está en [[Brechas para el lanzamiento]].

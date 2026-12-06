---
type: pendiente
status: vigente
tags: [backlog, m9]
summary: El backlog de M9 (specs/m9-product/backlog.md) agrupado por tema y prioridad para producto; 23 abiertos, 9 cerrados.
updated: 2026-12-06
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

## Memoria y Macs de 8 GB (2026-12-06)
Ver [[Perfil para Macs de 8 GB]] y [[Memoria por perfil]].

| Id | Qué | P |
|---|---|---|
| MEM-1 | Medir en el MacBook de Nerea (8 GB): básico, Kokoro y voz clonada, 10 min cada uno, con [[memory-diagnostics]] | **P1** |
| MEM-2 | Experimento: límite de caché de MLX y Apple Speech en vez de Parakeet; medir cuánto baja el perfil mejor | **P1** |
| MEM-3 | Elegir el perfil por RAM física (siguiente PR, con las cifras de MEM-1/2) | **P1** |
| MEM-4 | Optimizar Apple Speech como STT por defecto en 8 GB | P2 |
| MEM-5 | Entrenar o afinar la voz fuera del Mac (Colab o similar) con frases de ejemplo | P3 |
| MEM-6 | Verificar la Call Translation API de Apple (idiomas, macOS, audio propio) | P2 |
| REL-1 | ~~Quitar el Team ID antiguo `8A6PXCGB7U` del proyecto; actualizar `build-release.sh` a v0.11.0~~ ✅ PR #33 | **P1** |

## Instalación para usuarios no técnicos (2026-12-06)
Detectado al preparar la instalación en el MacBook de Nerea.

| Id | Qué | P |
|---|---|---|
| INST-1 | ✅ Hecho en `feat/blackhole-installer` (spec `specs/m9-product/blackhole-installer/`): botón «Install BlackHole 2ch», última versión por la API de Homebrew con 0.7.1 fijada de reserva, huella + firma + notarización, una sola contraseña. Pendiente la prueba en un Mac limpio. Contexto original: instalar BlackHole 2ch desde la propia app, sin Terminal ni Homebrew. Hoy el paso 2 del asistente solo abre `existential.audio/blackhole/`, que ya no da el `.pkg` directamente: pide unirse a Discord o donar 10 $. Existe un enlace directo, el que usa Homebrew: `https://existential.audio/downloads/BlackHole2ch-<versión>.pkg` (0.7.1, sha256 `57b540f2…0dcf`, firmado y notarizado por Existential Audio Inc., Q5C99V536K); con él la app puede descargar e instalar sin web ni Terminal. Opciones: (a) descargar el `.pkg` oficial y abrirlo con el instalador de macOS desde la app; (b) incluir el `.pkg` en el DMG, mirando antes la licencia GPL-3.0 de BlackHole; (c) a largo plazo, dispositivo de audio propio. Pide contraseña de administrador en todos los casos | **P1** |
| INST-2 | Ajustes recomendados de Xcode: Dead Code Stripping y String Catalog Symbol Generation, en rama propia con `just pr` y bench | P3 |
| INST-3 | Paso de archive de `build-release.sh`: aviso «command failed with exit code 0 but produced no further output», aunque el resultado es correcto; revisarlo | P3 |
| INST-4 | Credencial de `notarytool` en el llavero que desaparece sola (dos veces el 2026-12-06); ahora se usa la clave API en `~/.private_keys/notary.env` | P3 |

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

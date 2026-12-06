---
type: plan
status: borrador
tags: [lanzamiento, producto, gap-analysis]
summary: Lo que separa la v0.10 (funciona en el Mac del desarrollador) de un producto que otra persona instala y usa en sus llamadas; por áreas y con gravedad.
updated: 2026-12-06
---

# Brechas para el lanzamiento

Volver a [[Mapa del proyecto]] · Estado: [[Estado del proyecto]] · Plan: [[Hoja de ruta hacia v1.0]]

> **Diagnóstico en una frase:** el motor está muy trabajado y medido (latencia, eco, voz clonada, 1 154 tests), pero **casi todo se ha probado en una sola máquina, por una sola persona y sin llamadas reales largas**, y no existe aún nada de lo que rodea a un producto (distribución, actualizaciones, legal, soporte, decisión de negocio).

Gravedad: 🔴 bloquea que otra persona lo use · 🟠 bloquea un lanzamiento público · 🟡 calidad/pulido.

## 1. Validación en el mundo real
| Brecha | Gravedad |
|---|---|
| Ninguna **llamada real larga** (30–60 min, otra persona, Teams/Zoom/Meet) registrada: estabilidad, memoria, deriva, cortes, códec | 🔴 |
| Solo probado en **un Mac** (M4 24 GB, macOS 27.2) con todo instalado. Sin instalación limpia, sin Macs de 8/16 GB ni M1/M2, sin macOS 15 | 🔴 |
| Requisitos mínimos reales desconocidos (Qwen3-TTS + Parakeet + Whisper + traducción en RAM) | 🔴 |
| Checklist manual del asistente M1–M13 sin ejecutar | 🔴 |
| Alemán sin medir; hipótesis de usuario sin validar ([[Usuarios y casos de uso]]) | 🟠 |

## 2. Distribución
| Brecha | Gravedad |
|---|---|
| Certificado **Developer ID** ✅ (2026-12-05); `build-release.sh` desactualizado (VERSION 0.5.0, dos Team ID en el proyecto) | 🟠 |
| Perfil de notarización listo; notarización de la app sin probar, sin DMG publicado | 🔴 |
| Sin **actualizaciones** automáticas (Sparkle o similar) | 🟠 |
| Mac App Store descartada de hecho (sin sandbox) → web propia | 🟠 |
| Descargas de modelos de ~3–4 GB: experiencia de primera vez, espacio, sin progreso real (UI-S2) | 🟠 |
| BlackHole: instalación aparte, fricción; GPL si se empaqueta. Alternativa por investigar: Core Audio taps / driver propio | 🟠 |

## 3. Fiabilidad y soporte
| Brecha | Gravedad |
|---|---|
| Sin **informes de fallos** ni diagnóstico que el usuario pueda enviar fácilmente (solo «Exportar logs», que no dice qué motor está activo) | 🟠 |
| Arranque en frío lento (primera frase 2–4 s) | 🟠 |
| Edge TTS roto en la UI (A27) | 🟡 |
| Dependencia de un fork (mlx-audio-swift) y de FluidAudio en rama `main` | 🟡 |
| QS-1: generación no cancelable (la frase siguiente cae a AVSpeech) | 🟡 |

## 4. Experiencia
| Brecha | Gravedad |
|---|---|
| UI solo en inglés; sin String Catalog extraído (UI-S6a) | 🟠 si el público es hispanohablante |
| Flujo de grabación de voz definitivo sin hacer ([[ui-voice-clone]]) | 🟠 |
| Pulido UI-B6…B12, VoiceOver | 🟡 |
| No se verifica que la app de llamadas use BlackHole (UI-F1): causa nº 1 probable de «no me oyen» | 🟠 |
| Ayuda/FAQ para el usuario final, enlaces de `HelpLinks` | 🟠 |

## 5. Legal y privacidad
| Brecha | Gravedad |
|---|---|
| Sin política de privacidad ni términos; `PRIVACY_SECURITY.md` está desactualizado y es falso con Edge (el cifrado de perfiles sí existe) | 🟠 |
| Voz = dato biométrico: consentimiento explícito y borrado | 🟠 |
| Pantalla de licencias de terceros (Parakeet CC-BY exige atribución) | 🟠 |
| Aviso al interlocutor de que se transcribe/traduce | 🟡 (según país) |

## 6. Negocio y posicionamiento
| Brecha | Gravedad |
|---|---|
| **Sin decisión de modelo de negocio ni licencia del código** (README dice MIT; docs hablan de freemium) | 🟠 |
| Competencia sin revisar desde octubre; riesgo de que Apple/Microsoft/Google lo integren gratis | 🟠 |
| Marca, web, dominio (`translatecall.app` aparece en docs, sin verificar propiedad) | 🟠 |

## 7. Documentación
README dice «Pre-Development 0.1.0-alpha»; la mayoría de `docs/` describe el plan de 2025 (CSM-1B, whisper.cpp, REST). Ver [[Estado de la documentación]]. 🟡 para usuarios, 🟠 si se abre el código.

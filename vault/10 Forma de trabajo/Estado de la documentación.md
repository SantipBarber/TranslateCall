---
type: proceso
status: vigente
tags: [documentación, deuda]
summary: Qué documentos del repo están vigentes, cuáles obsoletos y qué hacer con cada uno.
updated: 2026-12-04
---

# Estado de la documentación

Volver a [[Flujo de desarrollo]] · Inventario completo hecho el 2026-12-04

| Documento | Vigencia | Problema | Acción propuesta |
|---|---|---|---|
| `README.md` | 🔴 Obsoleto | «Pre-Development 0.1.0-alpha», hitos «Pending», Xcode 15 | Reescribir (estado real, requisitos, instalación) |
| `ROADMAP.md` (raíz) | 🟡 | Cuerpo M2 «in progress», M7 dice CSM-1B, M8 dice whisper.cpp; M9 = «public launch» de 2025 | Actualizar M9 con [[Hoja de ruta hacia v1.0]] |
| `docs/ROADMAP.md` | 🔴 Marcado LEGACY | Duplicado, numeración distinta | Mover a `docs/archive/` |
| `CONTRIBUTING.md` | 🟢 | — | — |
| `CHANGELOG.md` | 🟢 | `[Unreleased]` con ui-first-run sin versión | Publicar v0.11.0 |
| `docs/ARCHITECTURE.md` | 🟡 | Secciones nuevas (F8.5.x, M9) bien; síntesis/clonación con CSM-1B y REST, sin WhisperKit | Limpiar secciones viejas |
| `docs/TECH_STACK.md` | 🟡 | CSM-1B, whisper.cpp, Kokoro por REST, falta Qwen/Edge | Actualizar o fusionar con ARCHITECTURE |
| `docs/PROJECT_OVERVIEW.md` | 🟡 | «Ready for Development», tecnologías viejas | Actualizar visión (ver [[Visión y propuesta de valor]]) |
| `docs/PRIVACY_SECURITY.md` | 🟡 | «Nada sale del Mac» (falso con Edge); el cifrado de perfiles sí está implementado | Revisar contra el código |
| `docs/COMPATIBILITY_MATRIX.md` | 🟡 | macOS 14 (es 15), Parakeet/Kokoro «Phase 2», M10–M12 inexistentes | Actualizar |
| `docs/DEVELOPMENT_SETUP.md` | 🔴 | Xcode 15, Swift 5.9, macOS 14, sin `just` | Sustituir por CONTRIBUTING |
| `docs/VOICE_CLONING.md` | 🟡 | CSM-1B y REST; sin streaming | Reescribir con Qwen3-TTS |
| `docs/CUSTOM_LANGUAGES.md`, `docs/FINE_TUNING_GUIDE.md` | 🟢 como referencia | Futuro (Opus-MT, aragonés) | — |
| `docs/usage-guide.md` | 🟢 | — | Base para la ayuda al usuario |
| `docs/POC_RESULTS.md`, `docs/m8-testing-status.md` | 🟢 histórico | — | — |
| `reports/`, `research_notes/` | Sin versionar | Solo en este Mac | Mover a `docs/research/` |

Desde el 2026-12-04 **este vault** resume el estado vivo; las specs siguen siendo la fuente de verdad de cada feature.

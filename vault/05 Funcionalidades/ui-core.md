---
type: funcionalidad
status: hecho
hito: M9
pr: "#10"
fecha: 2026-10-17
aliases: [UI core]
tags: [ui, swiftui]
summary: Feature 1 del rediseño — ventana de preparación, elección automática de modelos, panel de estado, barra de menús y escena de Ajustes.
updated: 2026-12-04
---

# ui-core

Volver a [[M9 Producto final]] · UX: [[Experiencia de usuario]] · Spec: `specs/m9-product/ui-core/`

**Decisiones.** D-1 cuatro features secuenciales; D-2…D-6 en [[Modelos solo si están en disco]] y [[Pausa detiene ambas direcciones]].

**NFR.** Encaje de texto; el panel no roba foco; el panel no cuesta al pipeline (200 entradas, tic de 1 s solo visible); accesibilidad; tests de reglas puras; modo oscuro.

**Componentes.** `Core/Models/` (ModelCatalog, ModelChoice, ModelCache, ModelPreloader), `Core/Session/` (DirectionState, TranscriptEntry, PauseGate, LatencyProvider), `Core/Setup/` (CallApp, CallAppMonitor, Permissions), `Features/Main`, `Features/StatusPanel`, `Features/MenuBar`, `Features/Session/CallSessionModel`, `Features/Settings`, `UI/` (Theme, Chip…).

**Checklist manual U1–U11:** pasada antes de fusionar (2026-10-17).

**Pendiente:** UI-L1, UI-B4…B8, UI-B10…B12, A29 → [[Backlog M9]].

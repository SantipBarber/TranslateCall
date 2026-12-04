---
type: funcionalidad
status: hecho
hito: M9
pr: "#29, #30"
fecha: 2026-11-18
aliases: [UI first run, Asistente de primera ejecución]
tags: [ui, onboarding, blackhole]
summary: Feature 3 — asistente de 4 pasos (permisos, BlackHole, micro de la app de llamadas, prueba real con ensayo de traducción). Checklist manual M1–M13 sin hacer.
updated: 2026-12-04
---

# ui-first-run

Volver a [[M9 Producto final]] · Spec: `specs/m9-product/ui-first-run/` · Componente: [[BlackHole]]

**Decisiones (F-1…F-9).** Paso 4 = comprobaciones básicas siempre + ensayo completo si el par está listo (C); comprobaciones en `SetupChecks` y ensayo por la sesión real de `AudioCoordinator` en modo ensayo (`SessionPhase.rehearsing`), invisible para el resto de la app; el usuario oye el resultado con «Play»; el paso 3 (micro de la app) **no se verifica**, se confía en «Ya lo he hecho» (detección → UI-F1); fallar un check no impide terminar; no disponible durante una llamada.

**Umbrales.** Micro −40 dBFS/300 ms; ruta −70 dBFS sostenido 200 ms en 3 s; ensayo: 15 s a transcripción, 30 s a entrega, tope 90 s.

**Implementación.** Tareas 1–6 con pi (≈0,8 $), 7–10 con subagentes Claude (cuota de pi agotada). Revisión Opus de la rama: 8 problemas reales arreglados antes de fusionar. PR #30: alertas durante el ensayo (UI-F2) y cuelgue de la comprobación de ruta con BlackHole en silencio.

**⚠️ Pendiente:** **checklist manual M1–M13 sin ejecutar** (al final de `tasks.md`; M5–M8 las más importantes). UI-F1. **Sin publicar en versión** (está en `[Unreleased]`).

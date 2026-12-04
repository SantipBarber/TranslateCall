---
type: funcionalidad
status: hecho
hito: M9
pr: "#12"
fecha: 2026-10-18
aliases: [UI settings]
tags: [ui, ajustes, modelos]
summary: Feature 2 — modelos por par de idiomas, hoja «Avanzado…», pestañas Voces y Avanzado, descargas en la fila y consentimiento de nube.
updated: 2026-12-04
---

# ui-settings

Volver a [[M9 Producto final]] · Arquitectura: [[Selección de modelos (ModelCatalog)]] · Spec: `specs/m9-product/ui-settings/`

**Decisiones (S-1…S-8).** Solo elecciones por par (sin modo manual global); marcas «Probado» y tiempos como datos opcionales del catálogo; UI de nube completa con Edge «no disponible» (A27); descargas en la fila (`ModelDownloads`, progreso indeterminado); «Usar mi voz» manda sobre la voz del usuario; sin descargas durante la llamada; «Exportar logs» = sesión actual.

**NFR.** Nada se descarga sin acción del usuario; nada en la nube sin interruptor + consentimiento.

**Checklist manual S1–S12:** **todo PASS** (2026-10-19). Hallazgo: la voz clonada sin streaming tardaba ~7,2 s por frase → origen de [[qwen-streaming]].

**Pendiente:** UI-S1 (Edge), UI-S2 (progreso real), UI-S4, UI-S5, UI-S6 → [[Backlog M9]].

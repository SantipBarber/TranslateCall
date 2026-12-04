---
type: decisión
status: vigente
fecha: 2026-10-17
tags: [modelos, ui, descargas]
summary: Elección automática de motor desde un ModelCatalog.json estático; un modelo está «listo» si está en disco; nunca se descarga nada sin que el usuario lo pida.
updated: 2026-12-04
---

# Modelos solo si están en disco

Volver a [[Decisiones]] · Arquitectura: [[Selección de modelos (ModelCatalog)]]

Decisiones del rediseño de UI ([[ui-core]]):
- **D-2:** un `ModelCatalog.json` estático decide el motor automático por par de idiomas. El bench podrá reescribirlo.
- **D-6:** un modelo cuenta como «listo» cuando está en disco; se precargan al arrancar y **no se descargan solos**.
- **D-3:** la etiqueta de latencia del panel queda oculta hasta conectar las trazas (UI-L1).
- **D-4:** Ajustes como escena con pestaña legacy temporal (ya retirada en [[ui-settings]]).
- **D-5:** Pausa detiene ambas direcciones con los motores calientes.

Riesgo conocido: una descarga cancelada puede dejar una carpeta parcial que pase por «en disco» (`ModelCache.hasMLXWeights`).

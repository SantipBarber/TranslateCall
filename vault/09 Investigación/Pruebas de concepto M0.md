---
type: investigación
status: hecho
fecha: 2026-01-31
tags: [poc, m0]
summary: Las 5 pruebas de concepto que validaron el enfoque antes de escribir la app.
updated: 2026-12-04
---

# Pruebas de concepto M0

Volver a [[Investigación]] · Hito: [[M0 Pruebas de concepto]] · Fuente: `docs/POC_RESULTS.md`, código en `docs/poc_results/` (PR #2)

| PoC | Resultado |
|---|---|
| Traducción de Apple | PASS (~12 ms; necesita contexto SwiftUI) |
| VAD | PASS (<0,01 ms por trama) |
| Ruta BlackHole | PASS (48 kHz estéreo) |
| Half-duplex | PASS (transición 315 ms) |
| Clonación de voz por DSP | **NO-GO** → aplazado a M7 |

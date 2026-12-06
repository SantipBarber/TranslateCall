---
type: decisión
status: vigente
fecha: 2026-10-17
tags: [ui, sesión, pausa]
summary: El botón Pausa para las dos direcciones con los motores calientes; lo dicho en pausa nunca se envía.
updated: 2026-12-04
---

# Pausa detiene ambas direcciones

Volver a [[Decisiones]] · [[Sesión de llamada (AudioCoordinator)]]

- D-5 (UI core): Pausa detiene entrante y saliente; los motores siguen cargados para reanudar al instante.
- Garantía añadida en PR #21/#22: una frase oída durante la pausa **se descarta aunque se reanude antes de entregarla**; la pausa se decide al recibir, no al entregar. Escenario `pause-resume` lo vigila.

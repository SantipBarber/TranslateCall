---
type: decisión
status: vigente
fecha: 2026-11-03
tags: [dependencias, mlx, qwen, upstream]
summary: La app usa el fork SantipBarber/mlx-audio-swift (rama translatecall-pitch-fix, 3b01302) hasta que upstream publique el cebado por adelantado.
updated: 2026-12-04
---

# Fork de mlx-audio-swift

Volver a [[Decisiones]] · Componente: [[mlx-audio-swift]] · Pendiente: QS-7 en [[Backlog M9]]

**Problema.** ~1 de cada 8 frases clonadas salía un 30–60 % más aguda que la voz del usuario. Causa: el decodificador ICL en streaming de Swift arranca sin contexto de la referencia (Python lo arregló en mlx-audio #1096).

**Decisión (usuario, 2026-11-03).** (1) Fork propio en GitHub para la app y (2) PR upstream siguiendo su CONTRIBUTING. El fork añade el cebado con los últimos 25 códigos de referencia **y** lo hace al terminar la frase anterior (si no, +300–500 ms al primer audio; medido después: ~170 ms).

**Estado (2026-12-04).** #371 (cebado) fusionada e incluida desde v0.1.9; #391 (cebado por adelantado) abierta sin revisión. Upstream va por **v0.2.1**. Volver al paquete oficial ahora costaría ~170 ms de primer audio en una línea que ya está al límite de 1,5 s. **Decisión abierta:** ver [[Decisiones pendientes]].

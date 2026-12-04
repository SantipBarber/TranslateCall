---
type: decisión
status: vigente
fecha: 2026-11-13
tags: [stt, calidad, apple-speech]
summary: Se mantiene el umbral 0,60 de confianza de Apple Speech; por debajo el texto suele venir roto (WER ~43 %).
updated: 2026-12-04
---

# Umbral de confianza STT 0.60

Volver a [[Decisiones]] · Componente: [[Apple Speech]] · Backlog: QS-8 (cerrado)

**Contexto (QS-8).** Tras una pausa de 1 s, un trozo a veces llegaba vacío: Apple devolvía confianza <0,60 (AC-STT-04 de M2) y el servicio lo descartaba.

**Datos (bench 2026-11-13).** Los descartes por debajo de 0,60 son sobre todo texto roto (banda 0,50–0,59: WER mediano ~43 %); aceptados: 0,6x WER 25 %, 0,7x 11 %, 0,8+ 0 %.

**Decisión (usuario, 2026-11-13).** **Mantener 0,60.** Ahora el descarte queda trazado (`dropped`, `low-confidence`, texto y confianza) para revisarlo con llamadas reales.

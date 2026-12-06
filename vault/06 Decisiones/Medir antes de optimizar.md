---
type: decisión
status: vigente
fecha: 2026-10-17
tags: [latencia, bench, método]
summary: Ningún cambio de latencia entra sin cifras del bench contra la referencia; primero se construyó el arnés de medida.
updated: 2026-12-04
---

# Medir antes de optimizar

Volver a [[Decisiones]] · Herramienta: [[Benchmark (tcbench)]]

**Decisión (usuario, 2026-10-17).** Antes de tocar la latencia, un arnés profesional: voz grabada por todo el pipeline, latencia por etapa p50/p90 y calidad (WER, cortes, chrF++), comparado con una referencia. Las mejoras se validan ahí antes de cualquier llamada real.

**Reglas que derivan.** Un cambio cada vez; `just bench pr basic` al iterar y bench completo antes de promover referencia; la latencia solo se juzga en ejecuciones completas (p50 +10 %, p90 +15 %). Planes con «puerta de medida» (F8.5.4 D-6 la disparó y cambió el plan).

**Datos aparte.** es-ES y es-419 nunca se mezclan ([[Español de España y de Latinoamérica por separado]]).

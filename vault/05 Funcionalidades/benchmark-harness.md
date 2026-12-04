---
type: funcionalidad
status: hecho
hito: M9
pr: "#11"
fecha: 2026-10-18
aliases: [Bench harness, Arnés de benchmark]
tags: [bench, latencia, calidad]
summary: Arnés que pasa voz grabada por el pipeline real en tiempo real y mide latencia por etapa y calidad contra una referencia.
updated: 2026-12-04
---

# benchmark-harness

Volver a [[M9 Producto final]] · Herramienta resultante: [[Benchmark (tcbench)]] · Spec: `specs/m9-product/benchmark-harness/`

**Objetivo.** [[Medir antes de optimizar]]: latencia p50/p90 por etapa y calidad (WER, cortes, chrF++, COMET) contra `bench/baseline.json`.

**Decisiones del usuario.** D-2 datasets públicos con licencia compatible (FLEURS, Common Voice es CC0, Smart Turn v3 test, NTREX; fuera CoVoST 2, MuST-C, mTEDx); D-3 grabaciones propias; D-4 fase 1 solo ES↔EN; D-5 es-ES ≠ es-419; D-6 resultados en JSON + tabla + HTML; D-7 dos perfiles fijos (Basic, Best local; Edge solo informativo); D-8 métrica titular = fin de voz → primer buffer TTS; D-10 referencia versionada; D-11 herramientas Python multiplataforma.

**Umbrales (REQ-BH-52).** p50 +10 %, p90 +15 %, WER +2 pts, chrF++ −2 pts, cortes >5 % → rojo. Set PR: 8 clips/línea, ~8 min. Set completo: ~2 500 palabras/línea, ~3 h 27 min.

**Componentes.** `Core/Trace/` (TraceEvent, TraceSink, PipelineTracer), `TranslateCallTests/Bench/` (BenchRunner, BenchClipPlayer, BenchPipelineFactory…), `TestPlans/Bench.xctestplan`, paquete Python `tools/bench/tcbench`.

**Pendiente.** QS-6 (referencia Best), checks manuales M1–M3 de grabaciones propias y revisión de traducciones de referencia (sin confirmar), UI-L1 (llevar las trazas al panel).

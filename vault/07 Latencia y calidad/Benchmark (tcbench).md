---
type: herramienta
status: vigente
tags: [bench, latencia, calidad, tcbench]
summary: Cómo funciona el bench de punta a punta — datos, perfiles, ejecución, métricas, umbrales y referencia — y cómo usarlo sin falsear cifras.
updated: 2026-12-06
---

# Benchmark (tcbench)

Volver a [[Mapa del proyecto]] · Feature que lo creó: [[benchmark-harness]] · Resultados: [[Historial de latencia]]

## Piezas
- **Datos:** `bench/manifests/phase1.json` — **877 clips** (en, es-ES, es-419) de Common Voice 27.0 es (CC0) y FLEURS (CC-BY-4.0), con transcripción y traducciones de referencia (NTREX para texto). Tiers `pr` (8 clips/línea) y `full` (~2 500 palabras/línea). Caché de audio en `~/Library/Caches/TranslateCallBench/`.
- **Runner Swift:** tier Bench (`TranslateCallTests/Bench/`), reproduce los clips **en tiempo real** por el pipeline de producción (`BenchPipelineFactory`) y recoge trazas.
- **Análisis (Python, `tools/bench/tcbench`):** WER, cortes a mitad de frase, chrF++, COMET; latencia por etapa p50/p90; informe HTML; comparación con referencia.
- **Referencia:** `bench/baseline.json` (hoy: run 3f88816, 2026-11-02, Release, set full, **solo perfil Basic**). Umbrales en `bench/thresholds.json`.

## Uso
`just bench <set> <perfil> <edge> <líneas> <split>` — p. ej. `just bench pr basic`, `just bench full best`, `just bench full best 0 outgoing-en-es`. Resultados en `build/bench/runs/<fecha>-<sha>/` (ignorado por git). `just bench-compare`, `just bench-report`, `just bench-baseline <run> "<motivo>"`.

## Umbrales
| Métrica | Set full | Set PR |
|---|---|---|
| Latencia p50 / p90 | +10 % / +15 % | solo informativo |
| WER | +2 pts | +5 pts |
| chrF++ | −2 pts | −4 pts |
| Cortes | máx 5 % (+2 pts) | máx 12,5 % |

## Reglas para no engañarse
- Latencia solo con set **full** y en **Release**; un cambio cada vez.
- Avisar a otras sesiones; Apple Intelligence, renders o modelos locales en marcha falsean los tiempos. Repite líneas raras.
- Varianza: full ≤1,3 % p50; PR hasta 4 % y WER ±2,8 pts.
- `just bench full best` dura ~3 h: de noche, con `caffeinate`. `carga-mac` antes.

## Huecos
QS-6 (sin referencia Best), alemán sin datos, grabaciones propias del usuario (vacilaciones, códec de llamada) sin ingerir, latencia de llamadas reales (códec, red) no medida.

Memoria: [[Memoria por perfil]].

---
type: proceso
status: vigente
tags: [just, tests, bench, herramientas]
summary: Las recetas de `just` que se usan a diario y qué hace cada nivel de tests.
updated: 2026-12-04
---

# Comandos just

Volver a [[Flujo de desarrollo]]

> Lista completa y exacta en el `justfile` (raíz del repo). Aquí, las que importan y cuándo usarlas.

| Comando | Para qué | Duración aprox. |
|---|---|---|
| `just setup` | Prepara un checkout o worktree nuevo (descarga `tools/bin/opengrep`, que es por checkout) | min |
| `just build` | Build Debug → `build/DerivedData/Build/Products/Debug/TranslateCall.app` | min |
| `just test` / `just test-only <Suite>` | Tests unitarios (todos o uno) | ~5–10 min |
| `just test-integration` | Integración con audio real (BlackHole, TTS, traducción) | min |
| `just lint` · `just scan` · `just check` | SwiftLint/SwiftFormat · opengrep · lo que corre en CI | s–min |
| `just fixtures` | Regenera los audios de prueba ES/EN/UK (voces Mónica, Samantha, Lesya) | — |
| `just test-tooling` · `just test-bench-tools` | Autotests de los scripts de la puerta y pytest de tcbench | s |
| `just bench-fetch` · `just bench-manifest` · `just bench-report` | Descargar clips, regenerar manifiesto, rehacer informe HTML | — |
| **`just pr`** | Puerta única: build, check, unit, integración, bench Basic (set PR), publica `local/just-pr` y abre la PR. **No corre en `main`** | ~15 min |
| `just bench pr basic` | Bench rápido mientras iteras (calidad). Firma: `bench set profile edge lines split` | ~8 min |
| `just bench full best` | Bench completo con el perfil «Best local»; el que vale para latencia | ~3 h |
| `just bench-baseline <run> "<motivo>"` | Promueve una ejecución a referencia | — |
| `just bench-compare run=… baseline=…` | Compara dos ejecuciones | — |
| `just bench-ingest` | Añade grabaciones del usuario al bench | — |
| `just scenario <nombre\|all>` | [[Tests de escenario]]: pipeline real sobre audio en tiempo real (eco, pausas, tono de voz) | ~1 min/escenario |
| `just qwen-probe` | Sonda aislada de Qwen3-TTS (primer audio, tono) | min |

Notas:
- El bench y los escenarios compilan en **Release**: en Debug Qwen3-TTS va 2,3× más lento y no llega a tiempo real.
- Lanza los bench largos con `caffeinate` y de noche, avisando a las otras sesiones.

Relacionado: [[Niveles de tests]] · [[Benchmark (tcbench)]]

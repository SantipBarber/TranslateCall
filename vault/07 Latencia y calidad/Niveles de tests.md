---
type: proceso
status: vigente
tags: [tests, calidad, ci]
summary: Los cuatro niveles de verificación (unit, integración, bench, escenarios) más checks estáticos, y qué cubre cada uno.
updated: 2026-12-04
---

# Niveles de tests

Volver a [[Mapa del proyecto]] · Comandos: [[Comandos just]]

| Nivel | Qué | Dónde corre | Cuándo |
|---|---|---|---|
| Estático | SwiftLint estricto, opengrep (reglas propias: `nonisolated(unsafe)`, `AsyncStream` sin límite…), tests de los scripts, pytest de tcbench | GitHub CI (Linux, job `check`) + local | Cada push |
| **Unit** | ~109 ficheros; sin red, micro ni modelos reales | Mac (`just test`) | `just pr` |
| **Integration** | 17 ficheros; frameworks reales, fixtures de audio ES/EN/UK (voces Mónica, Samantha, Lesya), BlackHole | Mac (`just test-integration`) | `just pr` (0 omitidos obligatorio) |
| **Bench PR** | Calidad Basic sobre 8 clips/línea | Mac | `just pr` |
| Bench full | Latencia y calidad completas | Mac, ~3 h | A mano, de noche |
| **Escenarios** | Eco, pausas, tono de clon en tiempo real | Mac, Release | A mano ([[Tests de escenario]]) |
| Manual | Checklists por feature | Usuario | Antes de fusionar ([[Checklists manuales pendientes]]) |

Total: **1 154 tests**. `just pr` exige unit > 0, integración > 0 y 0 omitidos, y que el SHA y el árbol no cambien durante la ejecución.

**Lo que ningún nivel cubre hoy:** llamada real con otra persona y códec de la app; estabilidad de 30–60 min (memoria, deriva); UI real automatizada (capa Peekaboo); instalación limpia en otro Mac (sin modelos, sin BlackHole, otro usuario); Macs con 8–16 GB.

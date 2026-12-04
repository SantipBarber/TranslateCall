---
type: proceso
status: vigente
tags: [flujo, git, sdd, pr]
summary: Reglas de trabajo desde 2026-10-03 — rama + PR, `just pr` como única puerta, SDD para cada feature, CHANGELOG en cada PR.
updated: 2026-12-04
---

# Flujo de desarrollo

Volver a [[Mapa del proyecto]] · Comandos: [[Comandos just]] · Delegación: [[Delegación en pi]]

**Por qué existe:** el proyecto estuvo parado ~6 meses (abril–octubre de 2026) y una auditoría encontró fallos graves que los tests no cazaban. Desde el 2026-10-03 se trabaja con disciplina verificable. Ver [[M8.5 Estabilización]].

## Reglas
1. **Nunca commit directo a `main`.** Rama desde `main` → PR → *squash merge*.
2. **`just` es la única entrada** para preparar una PR y lanzar tests: nada se salta.
3. **opengrep** (análisis estático, reglas propias en `.opengrep/rules/`) forma parte de `just pr`.
4. **CI mínima en GitHub** (job `check` en Linux). Lo pesado (build, unit, integración con audio real, bench Basic) corre en el Mac mini con `just pr`, que publica el estado `local/just-pr` ligado al SHA probado.
5. **Protección de `main`:** exige `check` + `local/just-pr`, *strict*, solo squash, borra la rama al fusionar.
6. **No pulsar «Update branch» en GitHub:** crea un commit sin `local/just-pr` y la PR queda BLOCKED. Solución: traer el nuevo head y repetir `just pr` (~15 min), o rebase local.
7. **CHANGELOG en cada PR** (sección `[Unreleased]`, Keep a Changelog, en inglés). Versión + tag en cada hito ([[Cronología]]).
8. **Textos de PR en inglés** (títulos y cuerpo). Respuestas al usuario en **español y breves**.
9. **Medir antes de construir:** un plan puede llevar una «puerta de medida»; si salta al planificar, parar y presentar opciones. Ver [[Medir antes de optimizar]].
10. **Lo que el usuario vaya a usar después** (scripts, grabadoras, instrucciones) va a una ruta permanente, nunca al scratchpad. Para TranslateCall: `~/Library/Application Support/TranslateCall/`.

## Pipeline de una feature (SDD)
`spec/<feat>` → brainstorming (una pregunta cada vez, opciones A/B/C con una recomendada) → `requirements.md` + `design.md` → `tasks.md` (escrito por un fork y comprobado en un clon de pruebas) → ejecución con subagentes en `feat/<feat>` (revisión por tarea; Opus para concurrencia y revisión final de la rama) → `just pr` → **checklist manual del usuario** → squash merge.

- Specs en `specs/mN-…/` (M1–M8.5 con ids F*x.y*) y `specs/m9-product/<kebab>/` (M9, sin números).
- Registro de decisiones de cada ejecución SDD: `.superpowers/sdd/…/progress.md` (se borra tras la fusión; las decisiones pasan al cuerpo de la PR).

## Coordinación entre sesiones
- **Un checkout, un dueño.** Antes de tocar código compartido (selectores, `AppContainer`, `VADProvider`, `ModelCatalog`), avisar a la otra sesión con `SendMessage`.
- **Avisar antes de un bench** a las sesiones de otros proyectos: renders, grabaciones o modelos locales en marcha falsean la latencia. Ver [[Benchmark (tcbench)]].
- **Hilos largos:** mejor nota de traspaso y hilo nuevo que compactar contexto.
- Antes de trabajo pesado, `carga-mac` (el Mac mini se colgó el 2026-11-20 por saturación).

## Relacionado
[[Contribuir a proyectos de terceros]] · [[Lecciones técnicas]] · [[Entorno de desarrollo]]

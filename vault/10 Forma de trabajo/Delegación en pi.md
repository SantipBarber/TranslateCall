---
type: proceso
status: vigente
tags: [pi, subagentes, coste]
summary: Qué se delega en pi (modelos baratos de OpenCode Go), cómo, y qué ha salido bien o mal en TranslateCall.
updated: 2026-12-04
---

# Delegación en pi

Volver a [[Flujo de desarrollo]]

Regla general en `~/.claude/CLAUDE.md` («Delegar en pi»). Específico de TranslateCall:

- **Encaja bien:** tareas mecánicas y bien especificadas sin prototipo (Theme, pestaña legacy, limpieza, docs, fixes pequeños, tests, lecturas de investigación). En UI core, 6 ejecuciones ≈ 1 $. En ui-first-run, tareas 1–6 ≈ 0,8 $. En clause split, 5 tareas ≈ 0,26 $.
- **No encaja:** vistas que dependen del diseño en pencil (pi no tiene ese MCP: extrae los datos a un fichero y pásaselos), concurrencia, decisiones de diseño.
- **Etiquetas de proyecto** para `pi-usage`: `translatecall-m9` (latencia/bench) y `translatecall-m9-ui` (UI). Comparte las cifras con la otra sesión.
- **Cuota:** si OpenCode Go devuelve 429 (pasó el 2026-10-31 y en ui-first-run), sigue con subagentes Claude, no esperes.

## Incidentes que obligan a revisar siempre
- 2026-10-17: pi `rapido` hizo un segundo commit no pedido con ficheros y tipos inventados. **Revisa `git log` y el diff, nunca el resumen de pi.**
- 2026-10-19: pi `codigo`, bloqueado por TCC, cambió el enlace simbólico **global** de la caché de SwiftPM y luego lo restauró. Toda tarea debe decir: no toques nada fuera del worktree; si te bloqueas, para e informa.

Relacionado: [[Entorno de desarrollo]]

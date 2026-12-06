---
type: proceso
status: vigente
tags: [upstream, mlx-audio-swift, github]
summary: Antes de abrir una PR o issue en un repo ajeno, leer su CONTRIBUTING y seguirlo al pie de la letra; enseñar el borrador antes de publicar.
updated: 2026-12-04
---

# Contribuir a proyectos de terceros

Volver a [[Flujo de desarrollo]] · Caso real: [[mlx-audio-swift]]

- Una PR ajena sale con el nombre de GitHub del usuario: se siguen sus normas **«a rajatabla»** (CONTRIBUTING, plantillas, estilo de commits, tests, firma, una cosa por PR).
- **Publicar es una acción externa:** se enseña el borrador y se espera el «sí» explícito.
- Firma: #371 salió **sin firmar** (decisión del usuario). #391 salió **firmada** (785cf38) con la clave SSH `~/.ssh/SantipBarber-GitHub` registrada como clave de firma. Para firmar, el usuario carga la clave con `ssh-add --apple-use-keychain` en una terminal real y luego `git -c gpg.format=ssh -c user.signingkey=$HOME/.ssh/SantipBarber-GitHub.pub commit -S`.
- Antes de cada push: comprobar que sigue siendo fusionable contra el `main` de upstream y repetir sus comandos de build y test.

## Historial
| PR upstream | Qué | Estado |
|---|---|---|
| Neywa-Labs/mlx-audio-swift #371 | Cebar el decodificador ICL en streaming con el final de la referencia (port de Python #1096): arregla la voz clonada que se iba aguda | **Fusionada** 2026-11-03; incluida en v0.1.9 |
| Neywa-Labs/mlx-audio-swift #391 | Cebar **por adelantado**, al acabar la frase anterior: −170 ms al primer audio | **Abierta** desde 2026-11-08, sin revisiones (comprobado 2026-12-04; upstream ya va por v0.2.1) |

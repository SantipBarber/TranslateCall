---
type: componente
status: vigente
etapa: Librería
licencia: "MIT"
ubicación: SPM, fork
tags: [componente, mlx, dependencia, upstream]
summary: Librería Swift de audio sobre MLX (Qwen3-TTS, Kokoro); la app usa un fork propio con el arreglo de tono.
updated: 2026-12-04
---

# mlx-audio-swift

Volver a [[Componentes]] · Decisión: [[Fork de mlx-audio-swift]] · Cómo contribuir: [[Contribuir a proyectos de terceros]]

- Upstream: **Neywa-Labs/mlx-audio-swift** (antes Blaizzy). Últimas versiones: v0.1.8 (2026-11-02), v0.1.9 (11-09, incluye #371), v0.2.0 (11-16), **v0.2.1 (11-19)**.
- La app usa **SantipBarber/mlx-audio-swift @ 3b01302** (rama `translatecall-pitch-fix` = upstream 0.1.8 + #369 + cebado ICL + cebado anticipado).
- Fork local: `~/Desarrollo/mlx-audio-swift-fork` (remotos: `origin` upstream, `mine` el fork); rama `qwen3tts-prime-ahead` = PR #391.
- Arrastra mlx-swift 0.33.0, swift-huggingface 0.13.0, swift-transformers 1.1.9.
- Historia: 0.1.2 → 0.1.8 en PR #15 (bf16 ~2× tok/s, unión de trozos en streaming, velocidad de preview).
- **Pendiente:** QS-7 volver al oficial; QS-1 cancelación; revisar qué trae v0.2.x.

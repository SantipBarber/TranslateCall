---
type: índice
status: vigente
tags: [hitos]
summary: Los hitos M0–M9 con fechas, versión y qué dejó cada uno.
updated: 2026-12-04
---

# Hitos

Volver a [[Mapa del proyecto]] · Línea de tiempo: [[Cronología]] · Roadmap de referencia: `ROADMAP.md` (parcialmente obsoleto)

```base
filters:
  and:
    - file.inFolder("04 Hitos")
    - type == "hito"
views:
  - type: table
    name: Hitos
    order: [file.name, status, fecha, summary]
    sort:
      - property: fecha
        direction: ASC
```

| Hito | Fecha | Versión | En una línea |
|---|---|---|---|
| [[M0 Pruebas de concepto]] | 2026-01-31 | — | 4 PoC OK, clonación DSP NO-GO |
| [[M1 Fundamentos]] | 2026-03-07 | — | Proyecto, captura, UI mínima |
| [[M2 Pipeline de voz]] | 2026-03-08 | — | VAD, STT, TTS |
| [[M3 Núcleo de traducción]] | 2026-03-08 | — | Traducción de Apple, pipeline en un sentido |
| [[M4 Pipeline completo]] | 2026-03-10 | — | Bidireccional, captura de la app, asistente |
| [[M5 Beta]] | 2026-03-10 | v0.5.0 | Barra de menús, script de distribución |
| [[M6 Voz mejorada]] | 2026-03-12 | — | Parakeet, Kokoro |
| [[M7 Clonación de voz]] | 2026-03-16 | v0.7.0 | Perfiles cifrados, Qwen3-TTS |
| [[M8 Cobertura de idiomas]] | 2026-04-11 | v0.8.0 | WhisperKit, Edge TTS |
| [[M8.5 Estabilización]] | 2026-10-17 | (v0.9.0) | 28 defectos, flujo `just pr` |
| [[M9 Producto final]] | en curso | v0.9.0, v0.10.0 | Latencia con voz clonada, UI nueva |

**Nota:** las specs M1–M8.5 siguen con cabeceras «DRAFT — awaiting review» aunque todo está implementado; no fiarse de ese campo.

---
type: índice
status: vigente
tags: [inicio]
summary: Punto de entrada del vault de TranslateCall — traducción de voz en llamadas, en el Mac.
updated: 2026-12-04
---

# TranslateCall

> **Habla tu idioma en cualquier videollamada; el otro te oye en el suyo, con tu voz, y nada sale de tu Mac.**

**Empieza aquí:** [[Estado del proyecto]] → [[Brechas para el lanzamiento]] → [[Hoja de ruta hacia v1.0]] · Tabla de todo: `Proyecto.base` · [[Cronología]] · [[Glosario]]

## 1 · Producto
[[Visión y propuesta de valor]] · [[Usuarios y casos de uso]] · [[Idiomas y alcance]] · [[Privacidad y datos]] · [[Experiencia de usuario]] · [[Competencia]]

## 2 · Arquitectura
[[Pipeline de traducción]] — el recorrido de una frase
- [[Rutas de audio y BlackHole]] · [[Fin de turno y procesamiento anticipado]] · [[Eco y modo altavoces]]
- [[Sesión de llamada (AudioCoordinator)]] · [[Selección de modelos (ModelCatalog)]] · [[Trazas y métricas]] · [[Mapa del código]]

## 3 · Componentes
[[Componentes]]: [[BlackHole]] · [[Silero VAD]] · [[Apple Speech]] · [[Parakeet]] · [[WhisperKit]] · [[Apple Translation]] · [[AVSpeech]] · [[Kokoro]] · [[Qwen3-TTS]] · [[Edge TTS]] · [[mlx-audio-swift]] · [[Licencias y dependencias]]

## 4 · Hitos
[[Hitos]]: M0 → M8.5 hechos · **[[M9 Producto final]]** en curso

## 5 · Funcionalidades de M9
[[ui-redesign]] · [[ui-core]] · [[benchmark-harness]] · [[ui-settings]] · [[qwen-streaming]] · [[scenario-tests]] · [[clause-split]] · [[ui-first-run]] · [[ui-voice-clone]] (pendiente)

## 6 · Decisiones
[[Decisiones]] (18 tomadas) · [[Decisiones pendientes]]

## 7 · Latencia y calidad
[[Historial de latencia]] · [[Benchmark (tcbench)]] · [[Tests de escenario]] · [[Niveles de tests]] · [[Problemas conocidos]]

## 8 · Pendientes
[[Backlog M9]] · [[Checklists manuales pendientes]] · [[Decisiones pendientes]]

## 9 · Investigación
[[Investigación]]: [[Informe de latencia]] · [[Fin de turno semántico]] · [[Modelos TTS alternativos]] · [[Fine-tuning de Qwen3-TTS]] · [[Pruebas de concepto M0]]

## 10 · Forma de trabajo
[[Flujo de desarrollo]] · [[Comandos just]] · [[Delegación en pi]] · [[Contribuir a proyectos de terceros]] · [[Entorno de desarrollo]] · [[Lecciones técnicas]] · [[Estado de la documentación]]

## 11 · Hacia el producto
[[Brechas para el lanzamiento]] · [[Distribución y lanzamiento]] · [[Hoja de ruta hacia v1.0]]

---
**Cómo mantener este vault:** cada nota lleva `type`, `status`, `summary` y `updated`. Las specs (`specs/`) siguen siendo la fuente de verdad de cada feature; aquí va el resumen, el porqué y las relaciones. Al cerrar una feature: actualiza su nota, [[Estado del proyecto]], [[Cronología]] y, si cambian cifras, [[Historial de latencia]].

---
type: decisión
status: vigente
fecha: 2026-10-31
tags: [latencia, vad, fin-de-turno]
summary: En vez de acortar la pausa, se procesa la frase en el primer silencio (provisional) y se confirma o retira al cerrar el turno.
updated: 2026-12-04
---

# Procesamiento anticipado del turno

Volver a [[Decisiones]] · Arquitectura: [[Fin de turno y procesamiento anticipado]] · Feature: [[qwen-streaming]]

**Contexto.** La espera de silencio era la etapa más larga (~0,9 s con trozos de 256 ms y pausa de 0,6 s).

**Decisión (Q-6).** Primero procesamiento anticipado: STT y traducción arrancan en el primer trozo silencioso (*tentative*), se confirman (*commit*) al cerrarse el turno o se retiran (*retract*) si el usuario sigue hablando (`TurnCommitter`). Bajar la pausa de 0,6 a 0,4 s solo si hiciera falta → **no hizo falta** (Task 16 saltada).

**Resultado.** VAD efectivo ~400 ms; Basic p50 ~1,1–1,2 s. Sin aumento de cortes a mitad de frase.

**Siguiente paso posible.** Detector semántico de fin de turno (QS-2), en investigación: ver [[Fin de turno semántico]].

---
type: producto
status: vigente
tags: [producto, visión, propuesta-de-valor]
summary: Qué es TranslateCall, para quién y por qué es distinto — traducción de voz bidireccional en cualquier videollamada, en el Mac, con tu propia voz.
updated: 2026-12-04
---

# Visión y propuesta de valor

Volver a [[Mapa del proyecto]] · Fuente original: `docs/PROJECT_OVERVIEW.md` (parcialmente obsoleto: ver [[Estado de la documentación]])

> **Habla tu idioma en cualquier videollamada; el otro te oye en el suyo, con tu voz, y nada sale de tu Mac.**

## Problema
Las soluciones de traducción de llamadas (Google, Microsoft, servicios en la nube) envían el audio a servidores, usan voces robóticas, tienen varios segundos de retraso, dependen de internet o se limitan a una plataforma (traducción de AirPods: solo iPhone y pocas apps).

## Solución
App de macOS que se pone **entre el usuario y su app de llamadas**:
- **Saliente:** micro del usuario → reconocimiento → traducción → voz (clonada o estándar) → [[BlackHole]] → la app de llamadas lo usa como micrófono.
- **Entrante:** audio de la app de llamadas → reconocimiento → traducción → voz en los auriculares del usuario.
Funciona con Zoom, Teams, Meet, FaceTime, Slack, Discord, navegador… sin integración por app.

## Diferenciales
1. **Privacidad real:** todo en el dispositivo; nube solo opcional y con consentimiento ([[Todo en el dispositivo, nube opcional]]).
2. **Tu propia voz:** clonación con Qwen3-TTS a partir de ~8 s de lectura guiada ([[Qwen3-TTS para la voz clonada]]).
3. **Universal:** cualquier app de llamadas vía micrófono virtual.
4. **Latencia de conversación:** ~1,2–1,4 s de fin de frase a primer audio con voz clonada (nov. 2026), por debajo de un intérprete humano (3–5 s) y de DeepL Voice o Gemini Live ([[Historial de latencia]]).
5. **Sencillez tipo Teams:** elige app e idiomas; los modelos se escogen solos ([[Experiencia de usuario]]).

## Usuarios objetivo (según docs)
Profesionales con llamadas internacionales sensibles a la privacidad; equipos remotos multilingües; sanidad/telemedicina; estudiantes de idiomas; familias multiculturales. **Sin validar con usuarios reales todavía** → ver [[Brechas para el lanzamiento]].

## Modelo de negocio (sin decidir)
`docs/PROJECT_OVERVIEW.md` especula: gratis + Pro (9,99 $/mes o 99 $/año) + Enterprise, con primera versión gratuita/abierta (README dice licencia MIT). **No hay decisión.** Ver [[Decisiones pendientes]].

Relacionado: [[Usuarios y casos de uso]] · [[Idiomas y alcance]] · [[Competencia]]

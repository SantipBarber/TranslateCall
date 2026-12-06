---
type: pendiente
status: vigente
tags: [decisiones, usuario]
summary: Decisiones que esperan al usuario, con opciones y recomendación.
updated: 2026-12-04
---

# Decisiones pendientes

Volver a [[Mapa del proyecto]] · Tomadas: [[Decisiones]]

| # | Decisión | Opciones | Recomendación | Desde |
|---|---|---|---|---|
| 1 | **QS-7: ¿seguir con el fork de mlx-audio-swift?** | (a) seguir con el fork 3b01302; (b) pasar a v0.2.1 oficial (+~170 ms primer audio, sin cebado anticipado); (c) insistir en #391 upstream | (a) hasta que #391 entre; revisar si v0.2.x trae algo que valga la pena (cancelación QS-1, velocidad) | 2026-11-11 |
| 2 | Tolerancia de `voice-pitch` | ±12 % (falla ~2/5) o ±15 % | ±15 % o mantener y reintentar una vez; es ruido de una frase concreta | 2026-11-04 |
| 3 | Edge TTS (A27, 403) | Arreglar / retirar | Retirar de v1.0 (simplifica privacidad); reevaluar nube después | 2026-10-17 |
| 4 | Grabaciones del usuario (fine-tuning y Q3) | Grabar ~20 min en ráfagas / aparcar | Aparcar fine-tuning hasta después de la beta; Q3 solo necesita unas pocas frases | 2026-11-08 |
| 5 | Permisos para Peekaboo (capa 2 de escenarios) | Dar grabación de pantalla + accesibilidad / no | Sí, si se quiere E2E de UI automática antes de la beta | 2026-11-04 |
| 6 | **Modelo de negocio y licencia** | Gratis y abierta (MIT) / freemium / pago único / B2B | Aplazada hasta después de la prueba de realidad ([[Primer usuario real - tú y tu entorno]]); decidir antes de la beta | — |
| 7 | **Canal de distribución** | DMG notarizado + Sparkle / Homebrew cask / Mac App Store (incompatible con sin-sandbox) | DMG notarizado + Sparkle | — |
| 8 | Informes de investigación sin versionar | Moverlos a `docs/research/` / dejarlos locales | Moverlos (están resumidos en [[Informe de latencia]]) | 2026-10-17 |

---
type: decisión
status: vigente
fecha: 2026-12-05
tags: [producto, lanzamiento, roadmap]
summary: El primer uso real fuera del desarrollo será el del propio usuario y 2–3 personas cercanas, en sus Macs, en 2–4 semanas; la distribución formal y el negocio esperan a ver los resultados.
updated: 2026-12-06
---

# Primer usuario real: tú y tu entorno

Volver a [[Decisiones]] · Plan: [[Hoja de ruta hacia v1.0]] · Por qué hacía falta: [[Brechas para el lanzamiento]]

## Contexto

El motor está maduro: unos 1,3 s de latencia en/es y 1 154 tests. Pero casi todo se ha probado en un solo Mac, por una sola persona y sin llamadas reales largas. Ver [[Estado del proyecto]].

## Opciones

- **A)** El usuario y 2–3 personas cercanas, en sus Macs, en 2–4 semanas.
- **B)** Beta privada con 5–15 testers en 1–2 meses, con todo lo distribuible hecho antes.
- **C)** Lanzamiento público directo, con negocio, web y parte legal decididos antes.

## Elección

**A** (usuario, 2026-12-05).

## Por qué

Aún no se sabe si la app aguanta una llamada de 60 minutos ni cómo va en otro Mac. Pulir la distribución, el negocio o la web antes de saberlo es trabajo que puede quedar en nada. La prueba de realidad dice qué hay que arreglar primero.

## Consecuencias

- La fase 1 ([[Hoja de ruta hacia v1.0]]) pasa a ser el objetivo inmediato.
- Basta con una instalación que funcione en 2–3 Macs conocidos. El DMG con actualizaciones y una primera ejecución pensada para alguien que no sabe nada de la app pueden esperar.
- Las decisiones de negocio, licencia y canal ([[Decisiones pendientes]] 6–7) se aplazan hasta después de la fase 2.

## Concreción (2026-12-05)

- **Instalación:** el usuario ya tiene cuenta de Apple Developer y creará el certificado Developer ID Application desde Xcode. Se distribuirá un build firmado y notarizado con `scripts/build-release.sh`, y ese mismo flujo servirá para la beta.
- **Hardware:** al menos un tester tiene un Mac de 8 GB. La app no controla la RAM: el catálogo pone la voz clonada (Qwen3-TTS) por defecto y no hay ninguna medición de memoria en Swift. Antes de instalar hay que **medir el pico de memoria** por perfil y **decidir el perfil para 8 GB** (probablemente Kokoro/AVSpeech, sin voz clonada).

## Avance (2026-12-06)

- Certificado Developer ID y perfil de notarización listos (2026-12-05). Ver [[Distribución y lanzamiento]].
- Memoria medida en el bench y diagnóstico en la app ([[memory-diagnostics]], PR #32). Decisión: [[Perfil para Macs de 8 GB]].
- Prueba en el MacBook de Nerea (8 GB): domingo 2026-12-06.

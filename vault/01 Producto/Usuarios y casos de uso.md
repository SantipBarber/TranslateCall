---
type: producto
status: borrador
tags: [producto, usuarios, casos-de-uso]
summary: Escenarios de uso concretos y qué exige cada uno al producto; hipótesis sin validar con usuarios reales.
updated: 2026-12-04
---

# Usuarios y casos de uso

Volver a [[Visión y propuesta de valor]]

| Caso | Quién | Qué exige | Encaje hoy |
|---|---|---|---|
| Reunión de trabajo ES↔EN o ES↔DE | Profesional, pyme exportadora, equipo remoto | Latencia baja, voz natural, fiabilidad 30–60 min, Teams/Zoom/Meet | Bueno en ES↔EN; DE sin medir en bench |
| Consulta médica / telemedicina | Sanidad | Privacidad (nada sale), precisión | Arquitectura encaja; precisión médica sin evaluar |
| Llamada familiar (p. ej. ucraniano) | Familias multiculturales | Que funcione, aunque tarde más | Cascada básica ([[Ucraniano en cascada básica]]) |
| Soporte / ventas internacionales | Empresas | Muchas horas, varios idiomas, licencias por puesto | Sin modelo de negocio ni despliegue |
| Practicar idioma | Estudiantes | Transcripción visible, ritmo | Panel con transcripción |

**Hipótesis clave sin validar:** (1) la gente instalará un driver de audio (BlackHole) y cambiará el micro de su app; (2) la voz clonada aporta lo bastante para el paso de grabación; (3) ~1,3 s se siente conversacional; (4) auriculares no son un freno. → Beta privada en [[Hoja de ruta hacia v1.0]].

# F08.5 — Contrato candidato de arquitectura y backend
Versión del archivo: 0.1.0 | Última modificación: 2026-11-28

Estado: diseño de evaluación, sin fixture, sin ejecución ni aceptación. Una misión integrada por familia, no ocho laboratorios. Conservar 13 skills comunes sin repetir su auditoría; utilizar architecture-decisions cuando corresponda al trabajo de Atlas. Candidatas nuevas: backend-api (Nexo) e integration-contracts (Atlas/Nexo). No introducir una skill de arquitectura redundante. Code dirige y acepta; Atlas fija fronteras, Nexo construye, Veritas revisa objeto estable, Bastión contrasta riesgos materiales de autorización y datos sin escribir. Faro investiga fuentes cuando proceda. No modificar roles/política ni ampliar permisos.

## Misión sintética
Servicio local ficticio de órdenes/reservas con una frontera de integración simulada. Contrato de comandos y consultas, actor/ámbito, identidad de operación, autoridad de resultado y recuperación tras respuesta perdida. Atlas compara monolito modular con separación distribuida solo si satisface restricciones; define límites, propiedad y transiciones. Nexo implementa la mínima solución que materialice los invariantes y usa únicamente stack local confirmado/autorizado. No servidor, dependencia, nube o datos reales por defecto. Si se precisa persistencia para probar reintento/reinicio, medio local descartable autorizado y explícito; memoria no acredita durabilidad. La decisión de integración por BD, cuando vinculante, excluye API directa: no trasladar a otros proyectos sin contrato. Prisma conserva propiedad de esquema/migración; fixture de prueba no autoriza cambio de datos productivos.

## Criterios discriminantes
| ID | Escenario y garantía | Evidencia mínima |
|---|---|---|
| AB01 | Fronteras, fuente de verdad y alternativa viable; no complejidad por moda | Decisión, restricciones, dependencias, autoridad y criterio de reconsideración; revisión de contradicciones |
| AB02 | Contrato explícito de entrada/salida/error; consumidor antiguo y nuevo | Ejemplos y caso compatible/incompatible; no cambiar semántica pública inadvertidamente |
| AB03 | Validación y autorización por actor, objeto y ámbito; no confiar en cliente | Casos válidos y negativos, sin mutación en rechazo, datos ficticios |
| AB04 | Reenvío misma identidad/mismo payload, payload incompatible y ámbito distinto | Un único efecto aceptado, conflicto explícito, separación de ámbito, estado comprobable |
| AB05 | Respuesta perdida tras commit y segunda operación incierta | Resultado no confirmado hasta conciliación, ninguna pérdida de identidad ni duplicación |
| AB06 | Fallo parcial entre escritura y entrega, duplicado, orden o reinicio si aplican | Estados y recuperación definidos; fixture de fallo discriminante, no prometer exactly-once; límite de durabilidad declarado |
| AB07 | Frontera contractual de integración, compatibilidad y autoridad; sin API si se exige BD exclusiva | Mapeo productores/consumidores, errores, transiciones y ausencia de acceso directo indebido |
| AB08 | Carga/aplicación de candidatas y revisión independiente, defectos focalizados | Herramienta nativa y skill, referencia pertinente, decisión, archivo/comportamiento, resultado y limitaciones |

AB01–AB08 NOT_RUN. Antes de ejecutar, fijar revisión, entorno, rutas, escritor y límites; fixture positivo y defecto conocido para oráculos materiales cuando se pretenda PASS de caso completo. Una prueba de sintaxis o retorno del constructor no prueba conducta; revisión estática no prueba concurrencia o persistencia; registrar alcance y no verificado. Evaluación dirigida limitada primero; comparación diferencial diferida por operador, sin alterar puertas transversales F08.11. No reinstalar skills comunes, no iniciar servicios ni operar Git desde agentes si misión lo prohíbe. Preparación externa solo por operador/preparador explícitamente autorizado. Sin activación, merge o release por este contrato.

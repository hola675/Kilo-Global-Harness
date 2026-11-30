# F08.6 — Contrato candidato de datos y local-first
Versión del archivo: 0.2.0 | Última modificación: 2026-11-30

Diseño documental de criterios futuros, no laboratorio ni ejecución. Por decisión del operador, la ronda usa revisión directa del autor y operador; conservar revisión independiente, carga/aplicación, pruebas de motor y comparación pendientes. Prisma posee modelo, migración y sincronización asignados; Nexo reglas de negocio, Atlas autoridad, Forja operación, Code aceptación; Veritas/Bastión revisan sin escribir. No modificar roles/políticas.

| ID | Escenario / garantía | Evidencia necesaria para PASS completo |
|---|---|---|
| D01 | Modelo e identidad, relaciones y ámbito, nulos y precisión | Esquema real y casos válidos/negativos; no float binario para dinero exacto |
| D02 | Invariante concurrente y acceso cruzado | Motor/configuración representativos, carrera y efecto persistido, sin mutación no autorizada |
| D03 | Consultas e índices | Resultado semántico y plan/medidas según necesidad; distinguir estimación |
| D04 | Migración compatible con versiones coexistentes | Consumidores viejo/nuevo, autoridad y condición de contracción |
| D05 | Backfill/importación con fallo, reejecución y cambios concurrentes | Equivalencia por identidad y dominio, checkpoint ligado a commit, rechazos auditables |
| D06 | Recuperación y respaldo | Copia consistente, restauración en destino descartable, invariantes y uso; no probar sobre origen |
| D07 | Offline y respuesta perdida | Pendientes durables, identidad y autoridad, no éxito falso ni efecto duplicado |
| D08 | Dos réplicas, conflicto de stock/saldo y borrado/edición | Preservación de invariantes y política, no solo convergencia; no resurrección |
| D09 | Reinicio, cursor perdido, revocación y resync | Estado y progreso consistentes, reautorización, pendientes preservados conforme política |
| D10 | Carga/aplicación y revisión de tres habilidades | Identidad nativa, referencias pertinentes, aplicación y evidencia independiente |

D01–D10 NOT_RUN. Las fichas de modelado PD01–PD10 y los criterios de evaluación D01–D10 tienen identidades distintas. Una misión integrada futura si autorizada, no diez laboratorios; definir fixture y oráculos materiales con variantes válidas y defectuosas aisladas antes de certificar. No instalar motores, servicios o proveedores, usar datos reales ni ejecutar producción por defecto. No confundir revisión documental, simulación, ejecución real y aceptación. No activar ni publicar release a partir de este contrato.

## Cobertura complementaria de las diez especializaciones
| ID | Escenario / garantía | Evidencia necesaria para PASS completo |
|---|---|---|
| D11 | Gobierno: propietario, linaje, calidad y retención | Contrato aprobado, trazabilidad observada, regla reproducible, rechazo de purga bajo hold y reconciliación de bajas tras restauración |
| D12 | Seguridad de persistencia y copias | Pruebas negativas por ámbito y rol, rutas alternativas, protección de exportaciones y restauración aislada según amenaza |
| D13 | Coordinación transversal y selección contextual | Contrato de autoridad e invariantes compartido, carga nativa pertinente, handoffs y revisión independiente sin autoaceptación |

D11–D13 NOT_RUN. Complementan D01–D10 sin sustituir sus criterios. Usar una única misión integrada futura, con fixtures ficticios, variantes negativas y evidencia por caso; no crear laboratorio ni ejecutar motores por este cambio documental. Si falta un requisito aprobado, registrar BLOCKED para el caso dependiente. Mantener instalación cerrada hasta decisión explícita de Code y operador tras evidencias requeridas.

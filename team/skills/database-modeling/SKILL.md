---
name: database-modeling
description: "Diseña modelos, restricciones, consultas, índices y transacciones; protege integridad, seguridad y gobierno de persistencia. Usar ante cambios materiales de esquema, acceso, garantías, catálogo, linaje, calidad o retención. No cargar para reglas de negocio sin persistencia, arquitectura transversal aislada, ejecución de migraciones, sincronización entre réplicas o infraestructura aislada."
metadata:
  version: "0.8.4"
  last_modified: "2026-12-07"
---

# Modelado y persistencia con integridad

## Alcance
Prisma posee modelo, esquema, consultas y garantías de almacenamiento asignados; Nexo conserva reglas de dominio y contratos de servicio, Atlas decisiones transversales, Forja operación de infraestructura, Code asignación y aceptación. Bastión y Veritas revisan riesgos y resultados independientemente. No imponer motor, ORM, SQL, documento, JSON, nube o esquema nuevo. No conceder acceso a datos, shell, producción, instalación ni modificación fuera de contrato.

## 1. Identificar invariantes y carga real
Recuperar entidades y hechos, quién los crea y cambia, fuente de verdad, identidad estable, ciclo de vida, cardinalidad, obligatoriedad, ámbito/tenant, unidades y precisión, tiempo y retención aprobada. Distinguir datos de dominio, proyecciones y auditoría; no confundir un identificador externo con identidad interna ni inventar reglas de negocio. Inspeccionar esquema, migraciones, consultas, consumidores, motor, versión, driver y configuración efectiva solo en alcance autorizado. Distinguir volumen observado y estimado, frecuencia de lectura/escritura, concurrencia, hardware y modo offline. Si falta un invariante material o una autoridad, elevarlo a Code antes de fijarlo; continuar lo independiente.

### Localización asistida del código
Usa `kgh-serena_find_declaration` y `kgh-serena_find_referencing_symbols` para localizar símbolos, o `kgh-codebase-memory_search_graph` y `kgh-codebase-memory_trace_path` para relaciones, solo si están expuestas y autorizadas para la raíz exacta asignada. El servicio global debe estar vinculado a la raíz autorizada y a un índice vigente; si no está verificado, restringirlo a TEST. Trata sus índices y mapas como orientativos: confirma restricciones, SQL y transacciones en el código fuente, esquema o migración pertinente. Nunca mezcles raíces ni contextos indexados; no uses edición semántica para mutar datos o esquema sin autorización específica. Si esas capacidades no están disponibles, no son fiables o no cubren la inspección necesaria, usa el driver/adaptador nativo del proyecto y Read/Grep como fallback.

## 2. Seleccionar modelo suficiente
Para una decisión material consultar [Prisma Data Intelligence](references/modeling-intelligence.md) según alcance de lectura. Comparar conservar modelo y alternativa viable, aplicar restricciones antes que preferencias; explicar coste de consistencia, compatibilidad y operación. Si falta acceso, declarar límite sin atribuir consulta. Para cambios pequeños conservar convenciones. Modelar claves, relaciones y significado de nulo/ausencia, precisión decimal o unidades enteras apropiadas y fechas con zona/contexto cuando corresponda. Conservar exactitud de dinero y mediciones según contrato; no usar coma flotante binaria para valores monetarios exactos. Normalizar para evitar hechos duplicados; desnormalizar solo con fuente, actualización y reconstrucción definidas. No reemplazar relaciones e invariantes con JSON opaco ni prohibir JSON cuando el dato realmente lo requiere.

## 3. Hacer cumplir garantías
Con Nexo, traducir invariantes al mecanismo efectivo: tipos y restricciones, claves únicas incluidas las de ámbito, referencias y acciones de borrado/actualización deliberadas, transacciones, operaciones atómicas y control de concurrencia según motor. No confundir CHECK que permite NULL con obligatoriedad ni índice con autorización. Validar restricciones en todas las conexiones/rutas necesarias; no confiar solo en ORM o comprobación previa. Elegir aislamiento y bloqueo según carreras posibles; considerar reintento de transacción completa solo cuando seguro, sin repetir efecto externo. Para operaciones idempotentes conservar identidad de negocio y protección atómica acordadas; no reiniciar deduplicación por versión de API. Consultas parametrizadas, proyecciones mínimas y separación de ámbitos; no asumir RLS o cifrado por usar un motor. No registrar datos sensibles.

## 4. Consultas e índices por evidencia
Definir consulta y resultado correcto, cardinalidad/selectividad, orden, filtros, joins y límites; inspeccionar plan y medidas representativas si autorizadas. Considerar índices por acceso real, orden de columnas, coste de escritura, almacenamiento y mantenimiento; no añadir índice por cada columna ni asumir que scan es defecto. Verificar resultado, duplicación por join, nulos, paginación y estabilidad del orden si contractual. No ejecutar instrumentos que puedan mutar datos sobre producción ni interpretar estimaciones como medidas; verificar efectos de EXPLAIN ANALYZE o equivalente. Mantener compatibilidad con versión efectiva; no instalar extensiones ni cambiar configuración por defecto.
Si cambia el esquema existente, transferir plan de transformación/compatibilidad a data-migrations; si hay replicas, transferir reglas de sincronización a local-first-sync. No encadenar cargas automáticamente.

## 5. Verificar y entregar
Entregar modelo/delta, autoridad y relaciones, restricciones reales y mecanismo de concurrencia, consultas/índices justificados, supuestos, riesgos y evidencia. Seleccionar casos válidos/negativos (nulo, duplicado, referencia inválida, ámbito ajeno, límites), resultados de consultas y carreras si afectadas. Usar fixtures ficticios, motor y configuración representativos autorizados; no certificar concurrencia, rendimiento o durabilidad por lectura o memoria. No alterar pruebas protegidas ni operar datos reales sin permiso específico. Reportar pruebas ejecutadas/no ejecutadas, rutas y efectos observados, cambios de consumidores y handoff a Code. No auto-certificar aceptación.

## 6. Data Architecture Intelligence — arquitectura de persistencia contextual
Consultar sección D de modeling-intelligence para decisiones materiales de almacenamiento. Separar modelo lógico, motor, topología, autoridad y ciclo de vida; contrastar alternativas y garantías efectivas. Prisma propone y concreta persistencia, Atlas decide fronteras transversales y Code acepta. No imponer almacenamiento múltiple ni migración.

## 7. Database Engineering — garantías efectivas del motor
Consultar secciones B y E de modeling-intelligence ante cambios de acceso, configuración, conexiones, transacciones o diagnóstico del motor. Verificar identidad efectiva del motor/driver, alcance de configuración y garantías por conexión; coordinar semántica con Nexo y operación con Forja mediante Code. No aplicar ajustes, extensiones ni comandos de mantenimiento sin autorización.

## 8. Data Modeling Intelligence — significado y estructura
Consultar sección F de modeling-intelligence ante entidades, relaciones, identidad, temporalidad o cambios de representación materiales. Distinguir modelo conceptual, lógico y físico; justificar claves, dependencias, cardinalidad, restricciones y datos derivados. Nexo confirma significado e invariantes; Prisma concreta representación y garantías; transferir evolución a data-migrations mediante Code. No inventar reglas ni imponer patrones de modelado.

## 9. Query Optimization Intelligence — consultas e índices verificables
Consultar sección G de modeling-intelligence ante consultas costosas, planes deficientes o cambios materiales de índices. Preservar semántica, ámbito y orden contractual; comparar planes y mediciones representativas, incluido coste de escritura. Coordinar Nexo para latencia extremo a extremo y Forja para recursos mediante Code. No imponer índices, hints, caché ni mantenimiento sin evidencia y autorización.

## 10. Data Integrity Engineering — invariantes persistentes
Consultar sección H de modeling-intelligence ante riesgos materiales de pérdida, duplicación, corrupción o inconsistencia. Traducir invariantes aprobadas a garantías efectivas del motor y comprobar rutas alternativas y carreras. Coordinar Nexo para significado y transacciones, Forja para recuperación operativa y Bastión/Veritas para contraste independiente mediante Code. No reparar ni eliminar datos sin autorización.

## 11. Data Security Engineering — protección de persistencia
Consultar sección I de modeling-intelligence ante cambios materiales de acceso, aislamiento, cifrado, datos sensibles o exposición de copias. Verificar controles efectivos y rutas alternativas; coordinar Nexo, Forja y Bastión mediante Code. No conceder permisos ni acceder a datos reales por cargar la habilidad.

## 12. Data Governance Intelligence — ciclo de vida y responsabilidad verificables
Consultar sección J de modeling-intelligence ante catálogo, clasificación, propietarios, procedencia, linaje, calidad, retención, acceso o disposición de datos materiales. Identificar fuentes de verdad, reglas aprobadas, consumidores y evidencias por conjunto; coordinar Nexo para significado, Atlas para responsabilidades, Forja para operación, Bastión para seguridad y Veritas para revisión, siempre mediante Code. No declarar cumplimiento normativo, alterar retenciones, purgar datos, modificar permisos ni exportar datos reales sin autorización específica.

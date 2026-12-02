---
name: data-migrations
description: "Diseña y ejecuta dentro de alcance autorizado migraciones de esquemas y datos, importaciones, backfills, compatibilidad entre versiones, verificaciones de equivalencia y estrategias de recuperación/restauración. Usar ante cambio material de formato, esquema, motor, datos existentes o necesidad de demostrar recuperación. No cargar para modelado nuevo sin transformación, consulta aislada, operación de infraestructura rutinaria o sincronización continua entre réplicas."
metadata:
  version: "0.3.1"
  last_modified: "2026-12-01"
---

# Migraciones, transformación y recuperación verificables

## Alcance
Prisma diseña e implementa la migración asignada y sus verificaciones; Nexo valida significado y compatibilidad de negocio, Atlas fronteras y transición, Forja ejecución operativa autorizada, Code asigna y acepta, Veritas/Bastión revisan independientemente. Diseñar o revisar una migración no autoriza ejecutarla. No operar producción, borrar, sobrescribir, restaurar, exponer datos, modificar permisos o instalar sin autorización específica aplicable.

## 1. Fijar origen, destino y riesgo
Identificar motor/versión y herramienta reales, esquema y versión origen/destino, historial y drift, consumidores activos y antiguos, formatos, volumen/espacio/bloqueos conocidos, ventana de operación, dependencias, autoridad, clasificación de datos y objetivos de recuperación acordados. No inventar RPO/RTO, downtime o capacidad. Identificar transformación reversible, destructiva o irreversible, posibles pérdidas y estado de datos tras el cambio. Inspeccionar solo entradas autorizadas, nunca copiar producción para comodidad. No modificar una migración ya aplicada sin procedimiento explícito compatible; preferir nueva evolución con historial verificable.

## 2. Diseñar transición y evidencia previa
Consultar [migración y recuperación](references/migration-recovery.md) para coexistencia, backfill, importación o recuperación material, si lectura autorizada; si no disponible, reportar límite. Elegir transición simple si no hay versiones coexistentes; si deben convivir, definir expansión compatible, backfill verificable, autoridad/escrituras durante convivencia, corte y contracción posterior condicionada. No asumir DDL transaccional, lock pequeño, cambio online ni doble escritura consistente. Definir orden, precondiciones, checkpoints y reanudación, límites y condición de parada. Con Nexo/Atlas fijar mapeo, valores válidos, nulos, precisión, unidades, procedencia, duplicados y casos ambiguos. No inventar dato faltante ni descartar rechazos sin política aprobada.
Preparar mecanismo de respaldo consistente y estrategia de recuperación según riesgo; distinguir rollback de transacción, rollback de versión, restauración y recuperación hacia delante. Si restaurar datos antiguos perdería escrituras nuevas, explicitar conciliación y autorización antes de corte. No prometer reversibilidad con script down o backup no verificado.

## 3. Implementar cambio controlado
Separar estructura, transformación, validación y contracción cuando facilite coexistencia/recuperación. Versionar scripts y entradas; preservar evidencia de origen, orden y cambios, no reescribir historial para ocultar drift. Para backfill/importación, usar identidad y versión de transformación, lotes/checkpoints y deduplicación según motor; checkpoint debe corresponder al efecto confirmado o permitir replay seguro, no adelantar progreso antes del commit. Proteger escrituras concurrentes mediante autoridad, versión, transacción o ventana acordada; no sobrescribir modificaciones posteriores con lectura obsoleta. Validar registros rechazados de forma auditable sin datos sensibles en logs. Si falta espacio, respaldo, permiso, compatibilidad o precondición material, detener parte dependiente y reportar a Code; no forzar.
Antes de ejecutar, confirmar destino, versión, identidad del plan, permisos, respaldo y entorno; ejecución de prueba solo en destino descartable autorizado, con fixture sanitizado y mecanismo real cuando se pretende acreditar garantía. Ejecución productiva y pasos destructivos requieren autorización específica; no inferirla de la skill ni de un plan aceptado. No usar herramientas nuevas sin justificación y permiso.

## 4. Verificar equivalencia, corte y recuperación
Comparar conteos por subconjunto, identidad, relaciones, totales/unidades, nulos, restricciones, casos frontera, muestras o equivalencia completa según riesgo, y expectativas de consumidores antiguo/nuevo. Conteos iguales no prueban equivalencia. Verificar interrupción/reanudación y repetición sin duplicar efectos si material; distinguir errores de validación de fallos de herramienta. Para contracción comprobar ausencia de consumidores antiguos o adaptación efectiva, completitud de backfill, consistencia y aprobación del paso. No declarar migración concluida por ausencia de excepciones.
Para restauración verificar copia consistente, versión y mecanismo compatible, destino aislado, integridad, invariantes, consultas y uso funcional; no sobrescribir origen para probar. Antes de volver a servir datos o activar consumidores, contrastar permisos, revocaciones, bajas y retenciones vigentes contra una fuente autorizada posterior al punto restaurado; conciliar escrituras, identidades inciertas, colas y cursores para no repetir efectos ni reexponer datos. Si falta evidencia o autoridad, mantener aislado el alcance afectado; no purgar ni cambiar autoridad por inferencia. Medir tiempos y pérdida observada solo si prueba representativa; no extrapolar a RTO/RPO sin evidencia. Si no se puede restaurar sin pérdida, documentar recuperación hacia delante o conciliación y decisión pendiente.

## 5. Entregar
Registrar plan/versión, precondiciones, archivos, compatibilidad, transformación y rechazos, evidencia de equivalencia, respaldo/recuperación, pruebas ejecutadas/no ejecutadas y riesgos. Indicar explícitamente PROPUESTO, IMPLEMENTADO_NO_EJECUTADO o resultado observado según caso; no confundir plan, dry-run, ejecución y aceptación. Entregar a Code criterios de corte/retirada y dueño de operación; no auto-certificar ni ejecutar cambios pendientes sin autorización.

## 6. Migration Intelligence — evolución verificable
Consultar sección E de migration-recovery para historial, compatibilidad, exclusión de ejecutores, barreras de corte y recuperación. Seleccionar mecanismo según motor y herramienta efectivos; verificar identidad del plan, drift y progreso durable. No ejecutar migraciones por cargar esta habilidad ni modificar historial aplicado.

## 7. Data Recovery Intelligence — recuperabilidad y continuidad
Consultar sección F de migration-recovery ante diseño material de respaldo, recuperación puntual, corrupción o continuidad de datos. Definir objetivos aprobados, cadena recuperable, destino aislado, conciliación y evidencia de restauración. Coordinar Forja, Nexo y Atlas mediante Code; no ejecutar reparación, restauración ni cambio de autoridad sin autorización específica.

# Migración segura, importación y recuperación
Versión del archivo: 0.2.0 | Última modificación: 2026-11-29

Referencia de data-migrations. No es autorización de acceso, ejecución, restauración, instalación o cambio destructivo. Recuperar primero herramienta e historial reales; no imponer un ORM, Ariga Atlas ni scripts propios.

## A. Selección de transición
| Situación | Estrategia candidata | Evidencia y límite |
|---|---|---|
| Esquema nuevo sin datos | Creación versionada desde estado conocido | No declarar migración desde legado que no existe |
| Cambio compatible pequeño | Evolución incremental, revisar lock/default/semántica del motor | Cambio aditivo puede romper consumidor estricto |
| Versiones coexistentes | Expandir, migrar/validar y contraer con barreras | Autoridad de escrituras, adaptación, consumidor viejo retirado antes de eliminar |
| Tabla grande o backfill prolongado | Lotes, clave estable, checkpoint y reejecución segura | No prometer online o tiempo sin medir; evitar sobrescribir cambios concurrentes |
| Transformación de tipos/unidades | Mapeo explícito, rechazo auditable, precisión y procedencia | No truncar, redondear o rellenar silenciosamente |
| Importación externa | Staging y validación de identidad, unidad, formato, duplicados, origen | Rechazo separado, repetición segura, no usar datos reales sin permiso |
| Cambio irreversible o de motor | Copia consistente, verificación, corte, conciliación y recuperación hacia delante si necesario | Rollback de binario no revierte datos; pérdida posterior al corte debe acordarse |
| Restauración | Destino descartable, versión compatible y comprobación de uso | Backup no acredita recuperabilidad; no restaurar sobre origen para probar |

## B. Barreras de expansión y contracción
1. Confirmar esquema origen, versiones efectivas, dueño y criterio de compatibilidad. Agregar representaciones compatibles solo si necesario; definir autoridad durante convivencia.
2. Transformar con versión de mapeo, identidad estable y cursor/checkpoint ligado al efecto confirmado o repetible. Si hay escrituras concurrentes, evitar que backfill viejo sobreescriba el valor nuevo: usar versión, captura/corte o reconciliación acordada. Doble escritura no constituye garantía sin unidad consistente.
3. Verificar equivalencia por clave, subconjuntos, relaciones, totales, nulos y estados; comprobar consumidores antiguos/nuevos y transición de autoridad. Preservar evidencia de rechazados, no ocultar pérdidas.
4. Cambiar lectura/escritura de forma coordinada; verificar que no quedan dependencias incompatibles antes de retirar representación. Contracción destructiva es paso con autorización específica y condición de parada; no automática tras backfill.
5. Conservar versión y trazabilidad; recuperación tras mutaciones nuevas requiere decisión de autoridad y conciliación. No deshacer a ciegas ni editar historial aplicado.

## C. Respaldo y restauración
Fijar motor, modo de journaling, consistencia, archivos/objetos y versión necesarios, protección de información, destino y ventana autorizada. SQLite activo: utilizar mecanismo consistente soportado (p.ej. API de backup), considerar WAL y no separar arbitrariamente archivos activos. Otros motores: verificar tipo de respaldo lógico/físico, consistencia, compatibilidad, logs y restauración puntual cuando se exija; no inventar cobertura. Validar restauración en destino aislado, identidad/versión, integridad, restricciones, consultas y uso de consumidores; comparar pérdida y tiempo observados con objetivo aprobado solo si representativos. Evitar exponer credenciales o información real en scripts, nombres, logs o fixtures. No borrar respaldo o datos previos por rutina.
## D. Oráculos y retorno
Antes de ejecutar, fijar ejemplos válidos y defectos conocidos que discriminen pérdida, duplicación, mapeo erróneo, nulos, precisión, interrupción y reanudación. Una migración que conserva conteo pero cambia moneda/unidad es un contraejemplo. Verificar efecto y progreso, no solo salida del runner. Calibrar oráculo en fixture aislado autorizado si se pretende PASS completo, no cambiar producto ni pruebas protegidas. Si falta ejecución, respaldo probado, motor representativo o evidencia de consumidores, registrar NOT_RUN/NOT_VERIFIED y riesgo. No confundir dry-run con restauración real ni estimar coste/tiempo como medida.

## E. Migration Intelligence — evolución verificable 0.1.0
### Identidad y control del plan
Registrar identificador, orden/dependencias, checksum según herramienta, versión del runner, motor, esquema origen/destino, historial aplicado y precondiciones. Distinguir migración pendiente, aplicada, fallida, parcialmente aplicada y estado desconocido; no marcar aplicada por ausencia de excepción. Detectar drift entre historial y esquema real; no reparar metadatos ni cambiar checksums para ocultarlo. Definir exclusión de ejecutores concurrentes mediante mecanismo soportado y comprobar recuperación del lock sin forzarlo. No introducir runner paralelo al existente sin decisión aprobada.
### Compatibilidad y ejecución
| Cambio | Comprobación discriminante |
|---|---|
| Columna nueva o default | Consumidores estrictos, filas existentes, lock y semántica del motor |
| Renombrado o eliminación | Dependencias directas/dinámicas, coexistencia y barrera de retirada |
| Tipo, precisión o unidad | Rango, conversiones, nulos, overflow, equivalencia por clave |
| Restricción nueva | Datos históricos inválidos, validación efectiva y concurrencia |
| Índice o tabla grande | Espacio temporal, bloqueo, duración y recuperación de fallo |
| Cambio de motor | Semántica SQL, collation, identidad, secuencias, fechas y garantías |
SQLite: comprobar versión y soporte ALTER TABLE; si reconstrucción es necesaria, inventariar índices, triggers, vistas, referencias y restricciones; preservar identidad y verificar integridad referencial en destino. No desactivar restricciones como atajo. PostgreSQL: comprobar locks, reescritura y operaciones incompatibles con bloque transaccional según versión; no asumir que creación concurrente elimina todos los bloqueos. Otros motores: verificar DDL, commits implícitos y recuperación específicos. No ejecutar instrucciones genéricas sobre producción.
### Progreso, corte y retorno
Definir estados y evidencia de cada barrera: preflight, expansión, transformación, validación, cambio de autoridad, contracción y cierre; omitir etapas innecesarias con justificación. Checkpoint ligado a efecto confirmado o replay seguro; detectar commit desconocido mediante identidad durable antes de repetir. Verificar cambios concurrentes y registros rechazados; no perder escrituras durante corte. Definir condiciones de parada, presupuesto de espacio/tiempo aprobado y responsable de decisión. Separar rollback transaccional, retorno de aplicación compatible, restauración y recuperación hacia delante; no revertir esquema incompatible con escrituras nuevas. Contracción destructiva requiere autorización específica y evidencia de retirada de consumidores.
### Oráculos y entrega
En entorno descartable autorizado, probar instalación limpia y actualización desde versiones soportadas, repetición, interrupción antes/después de checkpoint, dos ejecutores, drift, falta de espacio simulada de forma segura, consumidor antiguo/nuevo, equivalencia por clave y recuperación según riesgo. Verificar esquema efectivo, datos, restricciones y efectos; no equiparar dry-run con ejecución. Registrar plan, versiones, hashes disponibles, barreras, resultado y límites. Prisma diseña e implementa delta; Nexo confirma significado; Atlas transición; Forja opera bajo autorización; Code acepta y asigna revisión independiente a Veritas/Bastión. NOT_RUN/NOT_VERIFIED cuando falte evidencia.

# Migración segura, importación y recuperación
Versión del archivo: 0.3.1 | Última modificación: 2026-12-01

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

## F. Data Recovery Intelligence — recuperabilidad y continuidad 0.1.0
### Objetivos y cobertura
Distinguir RPO (pérdida temporal máxima tolerada) y RTO (tiempo objetivo de recuperación del servicio); obtener ambos de responsables autorizados por conjunto de datos y escenario. Inventariar autoridad, dependencias, esquema, versiones, archivos externos, claves recuperables, colas, auditoría y configuración necesaria. Una réplica, snapshot, checksum o respaldo exitoso no acredita restauración. Evaluar copias independientes, aislamiento frente a borrado o ransomware, cifrado, retención y capacidad según riesgo; 3-2-1 es candidato, no obligación universal. No inventar objetivos ni modificar políticas operativas.
| Escenario | Mecanismo candidato | Evidencia discriminante |
|---|---|---|
| Cierre inesperado o pérdida eléctrica | Recuperación nativa del journal/WAL y reconciliación | Reinicio, integridad, efectos confirmados y pendientes |
| Borrado lógico o migración fallida | Copia consistente, PITR si soportado o corrección hacia delante | Punto objetivo, pérdida y escrituras posteriores |
| Fallo de disco o dispositivo | Restauración desde copia independiente | Cadena completa, claves, compatibilidad y uso funcional |
| Corrupción sospechada | Preservación de evidencia y diagnóstico soportado en copia autorizada | Alcance físico y semántico, sin alterar original |
| Pérdida de réplica | Rebootstrap y conciliación con autoridad | Pendientes conservados, ausencia de efectos duplicados |
| Incidente de seguridad | Copia aislada conocida y evaluación de confianza | Revisión de Bastión y autorización de retorno |
### Cadena y compatibilidad
Identificar respaldo completo, incremental/diferencial o lógico/físico según herramienta, dependencias y orden; verificar manifiesto, identidad, integridad, acceso, claves y continuidad de logs. PITR requiere base compatible y secuencia continua de registros hasta objetivo inequívoco; verificar zona horaria, timeline/posición y límites del motor. PostgreSQL: distinguir respaldo lógico de base física con archivo WAL para PITR; comprobar versión y cadena real. SQLite: usar mecanismo consistente soportado para base activa; WAL local no constituye archivo PITR general. No copiar solo archivo principal activo ni separar journal arbitrariamente. Verificar configuración de durabilidad, filesystem y almacenamiento; no prometer resistencia a cortes por WAL o por prueba en memoria. Otros motores requieren documentación de versión efectiva. No imponer herramientas ni alterar configuración.
### Procedimiento y retorno
1. Clasificar incidente, alcance, última autoridad conocida y operaciones inciertas; elevar contención a Code/Forja. Preservar original y evidencia no sensible; no ejecutar reparación destructiva ni escribir sobre fuente sospechosa.
2. Seleccionar punto y cadena recuperable, estimar pérdida y dependencias con supuestos explícitos; obtener autorización de destino y acceso. Restaurar solo en entorno aislado autorizado, sin activar consumidores, envíos ni tareas que produzcan efectos externos.
3. Verificar estructura, restricciones, identidad, totales, unidades, relaciones, historial, permisos y uso funcional; contrastar integridad empresarial con Nexo. Un checksum correcto no acredita significado.
4. Conciliar escrituras posteriores, operaciones inciertas, registros de deduplicación, colas, cursores y réplicas; evitar doble autoridad y reenvío de efectos. Contrastar permisos y revocaciones actuales, bajas posteriores y retenciones/holds aprobados con fuente autorizada independiente del respaldo antiguo. Mantener salida, consumidores y tareas con efectos aislados hasta acreditar los controles pertinentes; si no se puede conciliar, bloquear la parte afectada y elevar a Code, no restaurar acceso ni eliminar datos por inferencia. Definir barrera de retorno, criterio de parada y alternativa si falla; Forja opera y Code decide dentro de autorización del operador y responsables competentes.
5. Registrar punto realmente recuperado, pérdida observada, tiempo de recuperación extremo a extremo y dependencias; comparar con RPO/RTO solo en prueba representativa. No declarar recuperación productiva por simulacro.
### Oráculos y entrega
Seleccionar fixtures ficticios autorizados: copia incompleta, log faltante, clave no disponible, versión incompatible, interrupción durante restauración, pérdida eléctrica simulada de forma segura, corrupción de copia descartable, operaciones posteriores y réplica atrasada. Comprobar rechazo seguro, conservación del origen, restauración funcional y conciliación; no provocar fallos sobre equipos o datos reales. Entregar inventario, cadena, punto objetivo, procedimiento, barreras, resultados, tiempos/pérdidas observados y riesgos. Prisma diseña garantías de datos; Forja opera respaldos y recuperación autorizada; Nexo valida efectos; Atlas continuidad y autoridad; Bastión/Veritas revisan independientemente mediante Code. NOT_RUN/NOT_VERIFIED cuando falte evidencia.

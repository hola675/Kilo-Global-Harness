# Migración segura, importación y recuperación
Versión del archivo: 0.1.0 | Última modificación: 2026-11-28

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

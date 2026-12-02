# Sincronización local-first — patrones y resolución de conflictos
Versión del archivo: 0.2.1 | Última modificación: 2026-12-01

Referencia propia de local-first-sync. Seleccionar por autoridad, disponibilidad offline, invariantes, privacidad, formato y red reales. No es SDK ni autorización. No incorporar proveedor por defecto ni asumir sincronización de lectura equivale a escritura offline.

## A. Fichas de decisión
| ID | Necesidad | Mecanismo candidato y límite |
|---|---|---|
| PS01 | Lectura offline, autoridad remota | Snapshot/proyección local y frescura explícita; no prometer escritura offline |
| PS02 | Comando offline con autoridad posterior | Registro durable y cola de intención; resultado pendiente hasta validación autorizada |
| PS03 | Entidad de dueño único | Versiones y réplica derivada; evitar dos escritores de autoridad sin protocolo |
| PS04 | Edición concurrente de campos independientes | Merge por campo solo si invariantes entre campos lo permiten, validar autoridad |
| PS05 | Edición de texto/lista colaborativa | CRDT apropiado y política de conflictos; convergencia no garantiza significado de negocio |
| PS06 | Dinero/stock/recursos limitados | Operación identificada, autoridad y reserva/cuota aprobadas si offline definitivo requerido; de otro modo pendiente/rechazo |
| PS07 | Borrado y réplica atrasada | Tombstone, causalidad, horizonte y rebootstrap; no resucitar registros por replay |
| PS08 | Cursor perdido o cliente antiguo | Snapshot/resync con conservación y revalidación de pendientes; no duplicar efecto |
| PS09 | Cambio de permisos o dispositivo perdido | Minimización, reautorización, acceso local/retención acordados; no prometer borrado remoto offline |
| PS10 | Integración mediante BD autorizada | Órdenes/resultados y estados persistentes según contrato; sin API alternativa ni tablas privadas |

## B. Identidad, progreso y estado
Separar actor autenticado, ámbito, réplica, entidad, identidad semántica de operación, mensaje y cursor/versión. Una operación puede generar varios mensajes; reentrega de mensaje y reenvío de intención no son lo mismo. Guardar modificación y pendiente de forma consistente; entregar con identidad estable, reautorizar y deduplicar efecto en autoridad. Registrar confirmación y reconciliar proyección local; no purgar pendientes ante ACK de transporte si el efecto sigue incierto. Aplicación de cambios remotos y cursor debe ser atómica o replay seguro; snapshot no puede ocultar cambios pendientes. Separar proyección confirmada de intención local, reconciliar por identidad y no confundir reconstituir una vista provisional con ejecutar nuevamente el efecto. Definir confirmada por autoridad, pendiente, desconocida para solicitante, conflicto, rechazada, reconciliada y retirada según contrato; no llamar a todos error o sincronizada. Evitar prometer exactamente una entrega; proteger efecto de negocio.

## C. Conflictos que requieren criterio
| Conflicto | Respuesta según contrato |
|---|---|
| Dos ediciones de un dato no crítico | Versión esperada, merge o resolución explícita; LWW solo si pérdida aceptable y orden definido |
| Campos distintos con invariante conjunta | Validar conjunto en autoridad, no aplicar merge ciego |
| Dos ventas sobre el último artículo | Reserva/cuota exclusiva aprobada o autoridad al confirmar; no permitir ambas por CRDT |
| Dos cambios de saldo | Operaciones de libro/autoridad y deduplicación; no sumar o sobrescribir valores de estado sin regla |
| Edición vs borrado | Política explícita, tombstone/versiones y resolución; evitar resurrección |
| Cambio de permiso con cola pendiente | Reautorizar, rechazar o retener de forma segura conforme política; no reenviar a ciegas |
| Reloj desfasado | Versión/causalidad u orden de autoridad; no suponer timestamp de cliente confiable |

CRDT solo para estructura y operaciones cuyo merge conserva la semántica requerida; distinguir convergencia de aceptación de negocio. Automerge u otros pueden resolver o exponer conflictos de propiedades según tipo; verificar versión y API real si se elige. Colas de subida como las de PowerSync requieren contrato de backend y política de conflictos; no asumir LWW apropiado ni garantía automática de efecto. Proveedores/read sync no sustituyen autorización ni escritura. Evaluar coste de historial, replicación, rebootstrap, privacidad, soporte offline y dependencia de proveedor con evidencia.

## D. Pruebas discriminantes
Fijar fixtures ficticios y resultado esperado antes de ejecución: dos réplicas, operación A confirmada pero respuesta perdida, B pendiente, mensaje repetido/desordenado si relevante, versiones simultáneas, edición/borrado, revocación, caída antes/después de guardar/cursor, reinicio y resync. Comprobar efectos únicos, estado por réplica, pendientes/conflictos conservados y autoridad final; si dos réplicas convergen a un saldo inválido, caso falla. Si se usa memoria, simulación o red ficticia, no acredita persistencia tras reinicio, red real ni seguridad integral. No ejecutar sobre sistemas productivos. Preparación externa de entorno/oráculos solo con autorización explícita; durante revisión respetar solo lectura y no alterar prueba protegida. Reportar evidencia, versión y límites; calibrar oráculos completos en fixture aislado autorizado cuando corresponda.

## E. Data Synchronization Intelligence — protocolos y recuperación 0.1.0
### Selección contextual
| Necesidad | Candidato | Criterio discriminante |
|---|---|---|
| Lectura local de datos remotos | Snapshot incremental o pull por cursor | Frescura, alcance y reconstrucción |
| Intenciones offline | Outbox durable y confirmación de autoridad | Identidad, deduplicación, reautorización |
| Cambios de autoridad persistente | CDC soportado, log de cambios o outbox | Frontera de commit, retención y compatibilidad |
| Edición bidireccional | Versiones esperadas, merge autorizado o CRDT específico | Causalidad, invariantes y coste de historial |
| Integración industrial autorizada por BD | Órdenes/resultados persistentes | Autoridad OT/IT, estados y conciliación; sin canal alternativo |
No imponer CDC, CRDT, proveedor, broker o replicación bidireccional. CDC no equivale a evento de dominio ni autoriza exposición de todas las columnas. Verificar soporte del motor, permisos, filtrado y retención; no habilitar captura real sin autorización.
### Bootstrap y progreso
Definir snapshot consistente y posición de cambios compatible; impedir huecos entre snapshot y delta mediante mecanismo soportado o reconciliación demostrada. Cursor opaco por flujo, ámbito y versión; no usar timestamp de cliente como posición universal. Aplicar lote y cursor atómicamente o mediante replay seguro. Identificar cambios repetidos, fuera de orden, dependencias padre/hijo y transacciones multirregistro; preservar atomicidad requerida o no publicar estado parcial como válido. Ante cursor expirado, cambio de esquema o snapshot interrumpido, rebootstrap aislado con intercambio consistente y conservación/revalidación de pendientes. Vincular snapshot y cursor a ámbito, autoridad y versión; validar autorización vigente antes de publicar el nuevo estado. Si falla el intercambio, no avanzar cursor ni publicar estado parcial como confirmado; preservar pendientes y estado anterior solo si sigue permitido. No usar snapshot antiguo para restaurar permisos revocados ni resucitar bajas. No truncar cola ni tombstones para liberar espacio sin política aprobada.
### Causalidad, confirmación y recursos
Distinguir versión de entidad, secuencia de flujo, reloj lógico/vectorial si necesario, identidad de operación y mensaje. No inferir orden global entre flujos. Para conflictos usar política de C y registrar versión base, alternativas, decisión y autoridad; no resolver dinero, stock, permisos ni unicidad por LWW ciego. Separar recepción, persistencia, aceptación y efecto confirmado; conservar múltiples operaciones inciertas y consultar autoridad antes de repetir efectos. Exigir ausencia acreditada sin ejecutor anterior capaz de producir el efecto o deduplicación efectiva de misma identidad/intención vigente y autorización actual; no inferir ausencia por cursor, ACK, réplica atrasada ni registro caducado. Si ninguna garantía se demuestra, bloquear reenvío y mantener conciliación sin cambiar identidad. Aplicar backoff con jitter, límites de lotes, bytes, concurrencia, almacenamiento y reintentos; respetar backpressure, desconexión prolongada y dispositivos limitados. Definir retención de deduplicación y tombstones respecto al horizonte offline; si vencen, exigir reconciliación/rebootstrap, no replay inseguro. Reautorizar cambios y descargas, minimizar datos y no prometer revocación física inmediata offline.
### Evidencia y handoff
Seleccionar fixtures ficticios autorizados: snapshot con escritura concurrente, cursor expirado, delta repetido/desordenado, caída antes/después de commit y cursor, dos operaciones inciertas, conflicto de inventario, borrado frente a edición antigua, revocación, esquema incompatible, cola llena y reconexión. Comprobar ausencia de huecos y duplicación de efectos, estado por réplica, pendientes, autoridad, límites de recursos y convergencia solo cuando contractual. Registrar motor/versión, protocolo, configuración no sensible, oráculo y resultado. Prisma posee persistencia y progreso; Nexo efectos, Atlas autoridad/canal, Lumen estados visibles, Forja operación; Code acepta y asigna revisión independiente. NOT_RUN/NOT_VERIFIED según evidencia; no certificar red o durabilidad por simulación.

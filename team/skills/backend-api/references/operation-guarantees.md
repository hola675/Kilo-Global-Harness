# Garantías de operaciones y servicios
Versión del archivo: 0.1.1 | Última modificación: 2026-11-28

Referencia propia bajo demanda de backend-api. No es un esquema universal, instalador ni especificación de proveedor. Elegir solo garantías afectadas. Enlazar integración cuando exista otra autoridad. No usar datos reales ni ejecutar fuera del contrato.

## A. Matriz de decisión de operaciones
| Situación | Garantía y mecanismo candidato | Evidencia material |
|---|---|---|
| Consulta de objeto/colección | Autorización de objeto y ámbito, filtros y límites; sin efecto de negocio | Actor permitido y cruzado, no exponer existencia ajena; ausencia de mutación |
| Escritura local única | Validar invariantes dentro de unidad atómica apropiada | Rechazo no muta, commit único; restricción efectiva si carreras |
| Repetición por reintento | Identidad por ámbito y operación, equivalencia de intención, registro de resultado | Misma identidad/intención no repite efecto; intención diferente conflicto |
| Resultado incierto | Identidad estable, estado consultable autorizado, reconciliación con autoridad | Pérdida de respuesta tras commit, consulta y segunda incierta sin pérdida |
| Trabajo largo | Aceptación separada de terminal, estado y cancelación conforme contrato | Aceptado no implica éxito; estado terminal legítimo; cancelación no promete deshacer commit |
| Efecto externo | No ejecutar dos veces a ciegas; deduplicación del proveedor si verificable o recuperación manual | Simulación de respuesta perdida; no afirmar proveedor ni exactly-once |
| Lectura de datos voluminosa | Límite, paginación/orden acordado, permisos antes de selección | Casos frontera, filtro estable, métricas solo si medidas |
| Concurrencia o versión | Restricción única, transacción, compare-and-set o bloqueo según almacenamiento | Carrera real bajo entorno autorizado, verificación de invariante; estática no basta |

## B. Registro de intención y resultado (modelo lógico, no prescripción de tabla)
Identidad lógica: ámbito autorizado + clase semántica de operación + identificador idempotente, con intención normalizada según contrato (campos significativos, moneda/unidad, valores por defecto). La versión de transporte o esquema no abre por sí sola otro espacio de deduplicación. En coexistencia de versiones, preservar identidad y equivalencia o bloquear/reconciliar el reenvío ambiguo antes de mutar; versionar el registro o normalizador sin perder identidad previa. No usar serialización arbitraria, timestamp o texto de cliente como garantía única. La identidad debe estar vinculada a autoridad/propietario apropiados; si un actor distinto comparte ámbito, determinar expresamente quién puede consultar/repetir. Reautorizar en cada acceso; no devolver un éxito almacenado a quien perdió permiso. Definir protección de payload sensible y retención según ventana de reintento y riesgo; si se purga, no prometer deduplicación indefinida. Separar registro de resultado de caché no durable.

Estados posibles, seleccionar según contrato: recibido/pendiente (sin confirmación terminal), confirmado (autoridad observa efecto), rechazado (autoridad determina ausencia de ese efecto), desconocido para el solicitante (respuesta perdida/no concluyente), conciliado (evidencia nueva actualiza conocimiento), conflicto de intención. Desconocido no es necesariamente estado de autoridad: el servicio pudo confirmar mientras el cliente no sabe. No sustituir un registro pendiente A por B. Respuesta a reenvío: misma intención -> resultado autorizado existente o estado en curso; distinta intención -> conflicto sin nueva mutación; ámbito ajeno -> acceso negado conforme política, sin revelar el registro. Si el primer intento no fue recibido, solo repetir cuando el mecanismo de identidad y efecto cubre ese caso. No prometer que cancelar una solicitud revierte una transacción.

## C. Fronteras transaccionales
Si dominio, registro de idempotencia y evidencia de efecto están en una sola autoridad transaccional, preservar invariantes en la misma operación atómica o demostrar mecanismo equivalente. Un fallo tras commit pero antes de responder debe poder resolverse por consulta/reenvío seguro. Si se usa reserva de identidad previa a mutación, especificar expiración, recuperación de dueño y exclusión de carreras; no dejar un bloqueo eterno ni eliminar la reserva mientras el efecto pueda completarse. Para efectos externos no existe atomicidad local implícita: acordar contrato de entrega, confirmación y reconciliación con integration-contracts. No usar locks en memoria como garantía entre procesos.

## D. Errores y compatibilidad
| Clase | Respuesta conceptual | Política |
|---|---|---|
| Entrada inválida | Criterio/campo estable, sin datos internos | Corregir, no retry automático |
| Acceso no autorizado | Negación conforme política sin filtrar objeto | No repetir sin nueva autoridad |
| Conflicto de intención/versión | Conflicto reconocible y acción de resolución | No sobrescribir ni inventar versión |
| Dependencia temporal | Resultado de fallo o desconocido según evidencia | Retry acotado solo si efecto seguro |
| Aceptación pendiente | Identidad y mecanismo de consulta | No mostrar éxito definitivo |
| Error interno | Código estable y correlación no sensible | Diagnóstico por canal autorizado |

Para HTTP mapear según RFC 9110 y contrato real; no aplicar códigos HTTP a otros protocolos. No prometer que añadir un campo siempre es compatible: consumidores estrictos, enumeraciones, firmas, serialización, unidades, defaults y errores pueden romperse. Fijar ejemplo antiguo/nuevo, probar consumidor y productor representativos si autorizado; una diferencia de esquema es señal, no prueba de comportamiento. Para versión incompatible conservar adaptación o negociar transición real.

## E. Oráculos focalizados para servicio ficticio
Preparar entradas y estado esperado antes de ejecución: actor A autorizado, B no autorizado al objeto, ámbitos separados; misma identidad y contenido, misma identidad con cambio material, pérdida de respuesta tras commit, segunda operación pendiente. Consultar conteo/estado y efectos, no solo retorno. Para calibrar un oráculo completo usar una variante deliberadamente defectuosa aislada (p.ej. identidad sin ámbito o registro pendiente único que se sobrescribe), nunca sobre el producto ni editando pruebas protegidas. Si almacenamiento es en memoria o un fake, persistencia/reinicio/atomicidad real quedan NOT_VERIFIED; si ejecución serial, carreras NOT_RUN. No inferir seguridad integral, rendimiento o proveedor real. Reportar prueba, medio, versión, entradas ficticias y efecto observado.

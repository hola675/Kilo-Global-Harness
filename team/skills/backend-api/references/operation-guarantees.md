# Garantías de operaciones y servicios
Versión del archivo: 0.9.0 | Última modificación: 2026-11-29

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


## F. Backend Intelligence — composición de servicios 0.1.0
Partir del caso de uso y contrato aprobado, no de un framework. Identificar entrada, contexto autorizado, reglas, unidad de consistencia, dependencias, resultado y efectos. Inspeccionar rutas reales y convenciones antes de introducir abstracciones.
| Contexto | Composición candidata | Límite |
|---|---|---|
| CRUD sencillo | Función o servicio cohesionado con acceso a datos existente | No crear capas de paso ni repositorios genéricos |
| Dominio complejo | Caso de uso coordinador y reglas de dominio con dueño explícito | No duplicar reglas en controlador, ORM o cliente |
| Aplicación local/desktop | Comandos tipados y adaptadores locales cuando necesarios | No introducir servidor HTTP ni red por defecto |
| API multiusuario | Adaptador de transporte, contexto autorizado y servicio | No confiar en identidad o ámbito suministrado por cliente |
| Trabajo diferido | Entrada validada, identidad estable, ejecutor y estado consultable | No crear cola ni worker si ejecución directa satisface contrato |
| Proveedor externo | Adaptador acotado y traducción de errores/semántica | No inventar API ni ocultar resultado incierto |
Mantener dependencias explícitas y ciclos de vida adecuados al runtime; no compartir estado mutable entre solicitudes sin garantía de aislamiento. Evitar I/O oculto en reglas puras cuando dificulte pruebas; no exigir pureza universal. Separar configuración de secretos y validar configuración imprescindible sin registrar valores sensibles. Definir dueño de apertura/cierre de recursos, cancelación y límites según stack real. Usar technology-adaptation si identidad o compatibilidad material incierta; no instalar ni migrar por reconocimiento.
### Recorrido de implementación
1. Localizar entrada y consumidores, seguir flujo hasta efecto, identificar rutas de error y contrato vigente.
2. Elegir mínima composición compatible; preservar comportamiento ajeno. Separar traducción de transporte, coordinación y reglas cuando exista responsabilidad diferenciada.
3. Coordinar con Prisma garantía efectiva de persistencia; no sustituir transacción por comprobación previa. Transferir cambios transversales a Code/Atlas e integración entre autoridades a integration-contracts.
4. Implementar delta asignado con límites de recursos, autorización y tratamiento de errores; evitar efectos externos implícitos en consultas.
5. Contrastar caso válido, rechazo sin mutación, autorización negativa, fallo de dependencia y efecto observable según riesgo. Usar pruebas existentes y fixtures autorizados; mock no prueba runtime real. Entregar rutas, contratos, evidencias y límites a Code; NOT_RUN cuando no se ejecutó.


## G. Business Logic Intelligence — reglas ejecutables 0.1.0
### De requisito a comportamiento
Identificar fuente y versión de regla, actor, ámbito, precondiciones, datos autorizados, resultado, efectos y rechazo. Distinguir validación sintáctica, regla de negocio, autorización e invariante persistente; una validación de interfaz no sustituye ninguna garantía del servicio. Resolver contradicciones por Code y continuar partes independientes. No convertir ejemplos, valores por defecto o supuestos en políticas aprobadas.
| Necesidad | Mecanismo candidato | Evidencia |
|---|---|---|
| Regla simple | Función o condición cohesionada en dueño del dominio | Casos válidos, inválidos y límites |
| Reglas combinadas | Tabla de decisión con precedencia explícita | Solapamientos, huecos y conflictos |
| Ciclo de vida | Transiciones explícitas con guardas y efectos | Transiciones permitidas/prohibidas, terminales y carreras |
| Cálculo monetario o magnitud | Representación exacta o precisión contractual, unidades explícitas | Redondeo, límites, conversión y conservación de totales |
| Política variable | Configuración validada y versionada si necesidad real | Vigencia, ámbito, valores inválidos y reproducción histórica |
No introducir motor de reglas, máquina de estados externa ni DSL sin necesidad demostrada. Mantener una fuente de verdad por regla y no duplicarla entre endpoints, importaciones y trabajos diferidos.
### Estados, cálculos y tiempo
Para transición identificar estado previo, comando, actor, guarda, destino y efecto; distinguir estado de negocio de transporte y conocimiento del solicitante. Revalidar invariantes dentro de unidad consistente con Prisma; rechazo no produce mutaciones indebidas. No confundir cancelación, anulación, devolución y compensación. Para dinero definir moneda, escala, representación, momento y modo de redondeo según contrato; no usar coma flotante binaria para importes exactos sin garantía equivalente. No asumir dos decimales universales, impuestos, descuentos, tasas o reglas fiscales. Para magnitudes distinguir unidad, precisión y conversión; en OT respetar requisitos metrológicos confirmados. Para tiempo distinguir instante, fecha civil, zona, vigencia e intervalos; considerar cambios de día y horario cuando materiales. No usar reloj del cliente como autoridad sin contrato. Preservar versión de regla o datos suficientes para reproducir resultados históricos cuando exigido.
### Casos ilustrativos y oráculos
ERP: movimientos y documentos con autoridad explícita; comprobar totales y reversión autorizada. TPV: venta, pago y devolución como operaciones diferenciadas; no confirmar pago por aceptación de solicitud. CRM: transiciones de oportunidad según política confirmada; no inventar etapas. Industrial: órdenes empresariales no equivalen a ejecución física; no alterar interlocks ni controles. Son ejemplos, no requisitos universales.
Seleccionar pruebas de frontera, combinaciones, transiciones inválidas, permisos, concurrencia, repetición y propiedades algebraicas solo si el dominio las exige. Fijar entradas y resultados esperados independientemente de implementación; no copiar fórmula defectuosa al oráculo. Verificar ausencia de efectos indebidos y persistencia cuando material. Entregar a Code regla/fuente, implementación, casos, decisiones pendientes y evidencia; NOT_RUN/NOT_VERIFIED según ejecución real.


## H. API Intelligence — interfaces consumibles 0.1.0
### Selección contextual
| Interfaz | Uso candidato | Restricción a contrastar |
|---|---|---|
| REST/HTTP | Recursos y operaciones accesibles por clientes HTTP | Semántica de métodos, estados, caché y representación |
| GraphQL | Consumidores con necesidades de selección de campos diferenciadas | Autorización por objeto/campo, coste de consulta, errores parciales y N+1 |
| RPC tipado | Operaciones explícitas y clientes compatibles | Evolución de tipos, plazos, cancelación y errores |
| IPC/comando local | Frontera de proceso o privilegio en escritorio | Validación de argumentos, permisos efectivos y serialización |
| Streaming | Flujo incremental realmente requerido | Presión inversa, desconexión, reanudación y límites |
Mantener interfaz existente si satisface requisitos; no confundir protocolo con arquitectura ni generar servidores adicionales. Verificar soporte y versión real mediante fuentes autorizadas cuando material; no afirmar consulta no realizada.
### Contrato y comportamiento
Definir operación, consumidor, autoridad, tipos, unidades, campos opcionales, nulabilidad, límites, errores estables y ejemplos positivos/negativos. En HTTP aplicar semántica RFC 9110; considerar RFC 9457 y OpenAPI compatible con herramientas existentes. No devolver éxito terminal para aceptación diferida; distinguir conflicto, rechazo y resultado desconocido. En GraphQL controlar profundidad/coste y autorización de resolvers según riesgo; en RPC respetar semántica de plazo y cancelación sin prometer reversión de efectos; en IPC no confiar en origen de argumentos ni exponer comandos privilegiados sin autorización. No trasladar códigos HTTP mecánicamente a otros transportes.
Para colecciones definir filtros permitidos, orden estable con desempate, límite máximo y semántica de paginación. Elegir offset o cursor según volumen, cambios concurrentes y contrato; no prometer instantánea consistente sin garantía. Vincular cursores a consulta/ámbito cuando necesario y reautorizar cada página. No aceptar campos arbitrarios como fragmentos de consulta; validar listas de campos, operadores y orden. Limitar tamaño, tiempo y coste de solicitudes; evitar exponer datos internos en errores.
### Evolución y consumidores
Identificar clientes desplegados, tipos generados, contratos compartidos y expectativas observables. Evaluar cambios de campos, enum, nulabilidad, defaults, unidades, errores, orden y permisos; cambio aditivo no garantiza compatibilidad. Versionar solo cuando necesario, definir coexistencia y retirada con evidencia de consumidores. Mantener especificación, ejemplos y comportamiento alineados; generación de clientes solo con herramientas autorizadas y sin sobrescribir cambios ajenos. Entregar a Lumen por Code tipos, estados, errores y ejemplos; Prisma concreta consultas e índices; Bastión y Veritas revisan independientemente.
### Oráculos focalizados
Seleccionar casos de contrato válido/inválido, objeto ajeno, campo prohibido, límites de carga, paginación con empates y cambios concurrentes, cliente antiguo/nuevo, cancelación y pérdida de respuesta según riesgo. Comprobar efectos y ausencia de filtraciones, no solo estado HTTP o validación de esquema. No inventar cobertura, benchmarks ni compatibilidad. Mock y revisión estática no prueban consumidor/proveedor real; registrar NOT_RUN/NOT_VERIFIED según evidencia.


## I. Transaction Intelligence — consistencia bajo concurrencia 0.1.0
### Unidad de consistencia y elección
Identificar invariante, conjunto de lecturas/escrituras, autoridad, concurrencia real, efecto observable, punto de confirmación y recuperación. Distinguir atomicidad, aislamiento, consistencia de dominio y durabilidad; ACID no implica por sí solo reglas correctas ni atomicidad remota. Con Prisma verificar motor, versión, configuración, semántica de aislamiento y restricciones efectivas; no extrapolar entre motores.
| Riesgo | Mecanismo candidato | Evidencia discriminante |
|---|---|---|
| Duplicación de identidad | Restricción única y registro consistente de intención/resultado | Dos solicitudes concurrentes, un efecto |
| Actualización perdida | Compare-and-set/versionado o bloqueo apropiado | Conflicto detectable, sin sobrescritura silenciosa |
| Saldo o inventario insuficiente | Mutación condicional atómica o unidad serializada | Dos competidores, invariante preservado |
| Invariante entre filas | Aislamiento o bloqueo de conjunto apropiado, restricción equivalente | Escrituras disjuntas concurrentes no violan regla |
| Lectura inconsistente | Instantánea o aislamiento conforme contrato | Lecturas repetidas y cambios concurrentes según requisito |
| Efecto remoto | Contrato de entrega y conciliación; outbox si justificado | Pérdida de respuesta y efecto comprobado en autoridad |
No imponer serializable, bloqueo pesimista, optimista o distribuido por defecto. Considerar contención, orden de adquisición, deadlocks, duración, recursos y conflictos; elegir garantía mínima suficiente, no menor que el invariante. Un mutex local no protege otros procesos. No sostener transacción durante interacción humana o I/O remoto salvo justificación y contrato explícitos.
### Fallos, reintentos y confirmación
Separar fallo antes de commit, aborto confirmado, commit confirmado y resultado de commit desconocido. Ante aborto transitorio confirmado, reintentar unidad completa solo si seguro, con nueva lectura/validación, límite y política acordada; no repetir fragmentos ni efectos externos ya ejecutados. Ante commit incierto conservar identidad y consultar autoridad; no asumir rollback por timeout. Mantener registros independientes conforme B/C; no liberar reserva mientras efecto pueda completarse. Cancelación no garantiza reversión. Savepoints no revierten efectos externos ni sustituyen transacción de negocio. Compensación es nueva operación autorizada con identidad, invariantes y posible fallo; no borrar historial para simular rollback.
### Handoff y oráculos
Nexo entrega invariante, frontera, resultado, conflictos y semántica de retry; Prisma confirma restricciones, aislamiento, migración y durabilidad; Atlas interviene si cambia autoridad; Forja entorno representativo; Veritas/Bastión contraste independiente mediante Code. Preparar intercalados deterministas cuando posible: dos lectores antes de escribir, duplicados simultáneos, conflicto de versión, aborto y reintento, pérdida de respuesta tras commit, reinicio y dos incertidumbres independientes. Comprobar estado final, conteo de efectos, invariantes y ausencia de mutaciones no autorizadas. No usar pruebas seriales como evidencia de carreras ni fake en memoria como prueba de durabilidad. No ejecutar fallos destructivos en producción. Registrar motor/configuración autorizada, casos ejecutados y límites; NOT_RUN/NOT_VERIFIED según corresponda.


## J. Security Engineering — controles de aplicación 0.1.0
### Identidad y autoridad
Inventariar actores humanos, servicios y procesos locales, fronteras de confianza, recursos, acciones y datos sensibles. Separar autenticación, autorización y auditoría. Derivar identidad y ámbito de contexto verificado, no de parámetros del cliente. Reutilizar proveedor y bibliotecas aprobados; no diseñar criptografía propia. Para tokens verificar firma, emisor, audiencia, vigencia y algoritmo permitido según protocolo efectivo; no confiar en decodificación sin verificación. Para sesiones definir expiración, renovación, revocación y rotación según riesgo; proteger credenciales y cookies con atributos adecuados al transporte, CSRF cuando aplicable y almacenamiento seguro. No registrar tokens ni contraseñas. No imponer identidad remota a una aplicación local sin requisito.
### Autorización contextual
| Necesidad | Control candidato | Oráculo |
|---|---|---|
| Roles estables | RBAC con permisos explícitos | Rol insuficiente no obtiene efecto |
| Condiciones de recurso/contexto | ABAC o política equivalente | Atributo no confiable no concede acceso |
| Propiedad o relación | Comprobación de objeto y relación autorizada | Identificador ajeno no revela ni modifica |
| Multiempresa | Ámbito derivado de identidad y aislamiento en consultas/escrituras | Cruce de empresa rechazado incluso en exportación y trabajos |
| Campos sensibles | Proyección y autorización de lectura/escritura | Campo prohibido no se devuelve ni se modifica |
Denegar por defecto en fronteras protegidas; aplicar mínimo privilegio y comprobar permisos en cada acceso pertinente, incluidos consultas de estado, reenvíos, caché, exportaciones, tareas diferidas y comandos IPC. No confiar en botones ocultos, CORS o identificadores difíciles de adivinar como autorización. Definir autoridad de cuentas de servicio y reevaluación de permisos en ejecución diferida según contrato. Coordinar con Prisma filtros, restricciones y aislamiento; no afirmar aislamiento por filtro aislado.
### Entradas, secretos y abuso
Validar estructura, tamaños y semántica; parametrizar consultas, permitir campos y operadores conocidos, evitar interpolación en shell y rutas no confinadas. Para URLs y archivos externos aplicar política de destinos, límites y validación acorde a riesgo; no permitir acceso arbitrario a recursos internos. Proteger secretos mediante mecanismos existentes y permisos mínimos; no incluirlos en repositorio, errores, fixtures ni trazas. Usar límites de consumo y protección de intentos según amenaza, sin inventar umbrales ni bloquear indiscriminadamente usuarios legítimos. Minimizar datos devueltos y registrados; auditoría con actor, acción, recurso, resultado y correlación no sensible conforme política de retención. No afirmar cumplimiento normativo sin evidencia.
### Verificación y transferencia
Preparar matriz actor/recurso/acción/ámbito y casos positivos y negativos: identidad ausente o inválida, permiso revocado, objeto ajeno, campo prohibido, cruce de empresa, reenvío de resultado previo tras revocación, rutas alternativas y entradas fuera de límites. Comprobar ausencia de efecto y filtración, no solo código de error. Usar datos ficticios y entorno autorizado; no ejecutar ataques sobre producción ni extraer secretos. Nexo implementa controles y evidencia; Prisma garantías persistentes, Forja configuración operativa, Lumen interacción, Atlas fronteras y Bastión revisión independiente mediante Code. Registrar NOT_RUN/NOT_VERIFIED y riesgos residuales; no auto-certificar seguridad.


## K. Performance Intelligence — eficiencia verificable 0.1.0
### Diagnóstico y presupuesto
Identificar operación, carga representativa, distribución de tamaños, concurrencia, hardware, runtime, almacenamiento, red y objetivo aprobado. Separar latencia extremo a extremo, espera, CPU, I/O, memoria, throughput y errores; no confundir promedio con percentiles. Definir línea base y método reproducible, distinguir arranque frío/caliente, calentamiento, duración, muestras y variabilidad. No inventar SLO, umbrales ni resultados. Si no hay ejecución autorizada, formular hipótesis estáticas y marcar NOT_RUN.
| Señal | Intervención candidata | Contraste |
|---|---|---|
| N+1 o I/O repetido | Agrupar lecturas, proyección, consulta adecuada con Prisma | Número de consultas, latencia y equivalencia de resultados |
| CPU dominante | Mejorar algoritmo o eliminar trabajo repetido | Perfil y tiempo CPU con entradas equivalentes |
| Memoria creciente | Acotar colecciones, streaming o lotes, liberar recursos | Pico, retención y comportamiento bajo carga |
| Dependencia lenta | Presupuesto temporal, concurrencia acotada, presión inversa | Latencia, errores y recuperación sin amplificar carga |
| Lectura repetida | Caché solo si beneficio y semántica demostrables | Hit/miss, frescura, invalidación y aislamiento |
| Contención | Reducir duración de unidad crítica o ajustar concurrencia con Prisma | Esperas, conflictos e invariantes |
### Optimización contextual
En caché definir autoridad, clave con ámbito y variantes relevantes, expiración, invalidación, límites y comportamiento ante fallo; reautorizar accesos y no mezclar tenants. No usar caché como registro durable de idempotencia. Evaluar estampida, datos obsoletos y revocación; no servir información sensible obsoleta sin contrato. En lotes conservar semántica de éxito parcial/atomicidad y límites; streaming requiere control de presión, cancelación y cierre de recursos. Evitar concurrencia ilimitada, bloqueos del bucle de eventos y pools sobredimensionados; dimensionar según medición, capacidad de dependencia y runtime. En dispositivos limitados considerar memoria, almacenamiento, CPU, energía y arranque; no extrapolar desde PC potente. En OT no alterar prioridades o plazos físicos sin autorización y requisitos confirmados.
### Evidencia y transferencia
Comparar antes/después bajo condiciones equivalentes con datos ficticios representativos, registrar versión, configuración no sensible, carga, duración, muestras, latencia p50/p95/p99 cuando suficientes, throughput, errores, CPU y memoria según objetivo. Reportar variabilidad y regresiones, no solo mejor resultado. Validar autorización, exactitud, invariantes, recuperación y efectos; optimización que rompe contrato no es aceptable. Nexo modifica servicio, Prisma consultas/índices, Forja entorno y recursos, Atlas cambios estructurales, Veritas/Bastión contraste independiente mediante Code. No realizar benchmarks contra producción ni instalar profiler sin autorización. NOT_RUN/NOT_VERIFIED según evidencia.


## L. Async Processing Intelligence — trabajo diferido fiable 0.1.0
### Selección y semántica
Distinguir ejecución en proceso, tarea durable, cola, evento, scheduler y streaming. Elegir proceso local para trabajo acotado y tolerante a reinicio; persistir intención cuando pérdida no sea aceptable; usar broker externo solo con necesidad y operación aprobadas. Definir productor, consumidor, autoridad, identidad estable, payload versionado, estado observable, vencimiento, orden requerido y política de entrega. No inferir garantía de entrega a partir del nombre de tecnología. En sistemas de entrega repetida diseñar consumidor idempotente y efectos protegidos; exactly-once extremo a extremo no se presume.
### Ciclo de vida y recuperación
Definir estados mínimos según producto: pendiente, disponible, reclamado, ejecutando, completado, fallido, cancelado o expirado; no imponer todos. Reclamación durable debe tener propietario/lease o mecanismo equivalente, vencimiento y recuperación de trabajos abandonados. Evitar dos ejecutores simultáneos salvo semántica explícita; fencing/versionado si lease antiguo puede continuar. Persistir intentos, último error no sensible, próxima ejecución y correlación. Reintentar solo fallos transitorios clasificados, con límite, backoff y jitter; no reintentar errores permanentes ni efectos inciertos sin reconciliación. Cola de fallidos/DLQ solo si existe flujo de inspección y reejecución seguro; no convertirla en vertedero.
### Eventos, orden y efectos
Distinguir evento ocurrido de comando solicitado; evento inmutable describe hecho confirmado. Para cambio local y publicación coordinada evaluar transactional outbox con Prisma; consumidores deduplican por identidad y mantienen registro con retención suficiente. No publicar evento antes de commit ni asumir transacción común entre broker y base de datos. Definir orden por agregado/clave solo donde negocio lo exija; concurrencia global no garantiza orden. Versionar esquema y consumidores compatibles; tratar eventos desconocidos según política. Para efectos externos usar identidad de operación, consulta de estado y conciliación ante timeout; no duplicar cobros, notificaciones o comandos físicos por reintento ciego.
### Cancelación, scheduler y recursos
Definir cancelación cooperativa y puntos seguros; distinguir cancelar pendiente, solicitar parada y compensar efecto ya confirmado. Liberar recursos, limitar concurrencia y tamaño de lotes, aplicar presión inversa y tiempos máximos compatibles con tarea. Scheduler define zona horaria, calendario, solapamiento, recuperación de ejecuciones perdidas y comportamiento ante reloj incorrecto; no asumir UTC o ejecución única. En trabajo periódico distinguir instante programado de instante efectivo y proteger duplicados por identidad de ventana. En sistemas industriales respetar límites físicos y autoridad; trabajo diferido no sustituye interlocks.
### Verificación y transferencia
Probar con entorno y datos autorizados: duplicado, caída antes/después de persistencia, crash tras efecto y antes de ack, lease vencido, reintento, cancelación, payload antiguo, orden concurrente y backlog. Comprobar efectos únicos por identidad, recuperación, ausencia de pérdida según garantía, límites y trazabilidad; una prueba en memoria no acredita durabilidad. Medir antigüedad de cola, tiempo de ejecución, reintentos, fallos y saturación si objetivo lo requiere. Nexo define semántica; Prisma garantías de almacenamiento/outbox; Forja supervisión/recursos; Atlas contratos; Bastión/Veritas revisión independiente vía Code. Registrar NOT_RUN/NOT_VERIFIED y no ejecutar fallos destructivos en producción.


## M. Backend Reliability — fiabilidad operacional 0.1.0
### Señales y diagnóstico
Identificar funciones esenciales, dependencias críticas/opcionales y objetivos aprobados de disponibilidad, latencia, recuperación y pérdida tolerable. Distinguir liveness (proceso viable), readiness (capaz de aceptar trabajo) y diagnóstico profundo; adaptar a runtime local o remoto. No reiniciar proceso por fallo transitorio de dependencia externa ni exponer detalles sensibles en health checks. Acotar tiempo y coste de sondas; no ejecutar mutaciones empresariales como comprobación de salud. Señales de servicio: latencia, tráfico, errores, saturación y antigüedad de trabajo pendiente cuando pertinentes. Correlacionar logs estructurados, métricas y trazas con identidad de operación no sensible; limitar cardinalidad, muestreo y retención según política. No registrar secretos ni datos personales innecesarios.
### Fallos y degradación
| Condición | Control candidato | Oráculo |
|---|---|---|
| Dependencia lenta | Presupuesto temporal propagado y cancelación cooperativa | Respuesta acotada, resultado incierto preservado |
| Fallo transitorio | Retry limitado con backoff/jitter conforme I/L | Recuperación sin duplicar efectos ni amplificar carga |
| Dependencia persistentemente fallida | Circuit breaker si justificado, sondeo limitado | Fallo rápido, recuperación controlada |
| Saturación de recurso | Bulkhead, límites, backpressure | Funciones esenciales conservadas según contrato |
| Dependencia opcional caída | Degradación explícita y segura | Resultado parcial identificado, sin falsos éxitos |
| Reinicio o corte eléctrico | Reanudación y conciliación durable con Prisma | Pendientes conservados, invariantes intactos |
No imponer circuit breaker, microservicios, tracing distribuido ni plataforma de observabilidad. Definir fallback autorizado; nunca sustituir autorización, datos confirmados o controles físicos por valores inventados. Diferenciar rechazo definitivo, indisponibilidad transitoria y resultado desconocido. Evitar retries multiplicativos entre capas; coordinar presupuesto total y propietario del retry. Circuito abierto no demuestra que una operación previa no tuvo efecto.
### Arranque, parada y recuperación
Validar configuración sin revelar secretos; comprobar compatibilidad de esquema y dependencias según contrato. Arranque parcial solo si funciones habilitadas son seguras; no aceptar trabajo antes de readiness efectiva. En parada dejar de admitir trabajo cuando proceda, acotar drenaje, conservar pendientes y liberar recursos; no prometer finalización ante corte abrupto. Al reiniciar reconciliar identidades y estados persistidos antes de reemitir efectos; preservar múltiples incertidumbres. Restauración de backups y RTO/RPO corresponden a contratos Atlas/Prisma/Forja; Nexo verifica comportamiento de servicio y no declara recuperación por arranque exitoso.
### Evidencia y handoff
Seleccionar casos autorizados de dependencia lenta/caída, saturación, reinicio, pérdida de respuesta, recuperación de pendientes, fallo de telemetría y degradación. Verificar resultado empresarial, ausencia de efectos duplicados, límites y señales útiles; no usar health 200 como prueba de integridad. Registrar versión, entorno, condición, duración, observación y riesgo residual. Nexo entrega controles y diagnóstico, Forja runbook/alertas/operación, Prisma durabilidad, Atlas objetivos y fronteras, Bastión/Veritas revisión independiente por Code. No inyectar fallos en producción sin autorización específica; NOT_RUN/NOT_VERIFIED según evidencia.

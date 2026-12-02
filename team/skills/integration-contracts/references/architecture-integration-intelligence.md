# Atlas–Nexo Architecture & Integration Intelligence
Versión del archivo: 0.2.1 | Última modificación: 2026-12-01

Catálogo original consultable de integration-contracts, no skill autónoma, motor ejecutable, política ni autorización. Para arquitectura sin frontera de integración, architecture-decisions sigue siendo suficiente; esta referencia se consulta si el problema incluye una frontera. No copiar corpus ni elegir framework automáticamente.

## A. Selección contextual
Entrada: objetivo, invariantes, fuente de verdad por operación, consumidores, topología real y restricciones de dispositivo/red/coste, recuperación, confianza y mantenimiento. Distinguir necesidad de decisión vs implementación local. Excluir primero opciones que violan requisitos; seleccionar únicamente fichas que resuelvan incógnitas materiales no cubiertas por decisiones vigentes, comparar una alternativa viable cuando exista y justificar por evidencia. Una ficha no equivale a garantía. No exigir patrones complejos ni inventar carga, SLA, licencias o compatibilidad. Si no encaja una ficha, describir alternativa propia y su validación.

| ID / situación | Patrón candidato y cuándo aporta | Cuándo evitar / límite |
|---|---|---|
| AN01 Aplicación local o CRUD pequeño | Módulos cohesionados, llamadas directas, transacción local cuando procede | No dividir en servicios ni crear interfaces sin variación |
| AN02 ERP/CRM con dominios diferenciados | Monolito modular, contratos internos, propiedad de datos por módulo | No exigir microservicios por futuro crecimiento; límites lógicos no aíslan procesos |
| AN03 Variación de persistencia/dispositivo/proveedor | Puertos/adaptadores en fronteras reales, dominio independiente cuando aporta pruebas | Evitar capas de paso y repositorios genéricos sin problema |
| AN04 Dominio con reglas y transiciones complejas | Contextos delimitados, vocabulario compartido, agregados/invariantes según necesidad | No convertir CRUD simple en DDD/CQRS ceremonial |
| AN05 Web/app con frontera de servicio | API síncrona para comunicación remota o IPC tipado para frontera local cuando proceda; contrato y autorización de extremo a extremo | No API remota solo por ser aplicación escritorio; no confundir IPC local con acceso a otro host; timeout no determina resultado |
| AN06 Trabajo diferido o desconectado | Comando identificado y estado consultable, entrega/reconciliación según autoridad | No mostrar éxito al aceptar; no inventar red, cola ni sync |
| AN07 Intercambio por BD de integración autorizado | Tablas/contratos de intercambio, roles restringidos, órdenes y resultados trazables | No leer tablas privadas o añadir API directa si prohibida; coordinar esquema con Prisma |
| AN08 Escritura y evento separados | Outbox local atómico y deduplicación consistente del consumidor | No afirmar exactly-once ni necesidad en operación de una sola autoridad |
| AN09 Flujo multi-autoridad | Orquestación o coreografía con transiciones y compensación de negocio | Evitar saga sin efectos distribuidos; compensación también falla |
| AN10 Dependencia inestable | Tiempo límite, retry seguro acotado, aislamiento/circuito si justificado | No reintentar rechazo, autorización o incertidumbre no conciliada |
| AN11 Legado y coexistencia | Adaptador anticorrupción, compatibilidad, corte por autoridad y recuperación | No doble escritura sin consistencia; no sustituir todo por patrón strangler |
| AN12 Escala/aislamiento independientes demostrables | Servicios distribuidos, mensajería, separación de despliegue si necesidad real | Coste operativo, red, observabilidad, latencia y consistencia; no distribución por moda |

## B. Aplicación por contexto
ERP local: AN01/02/03 según complejidad, mantener autoridad local; conectividad irregular no obliga nube. TPV: proteger identidad de operación, estado incierto y latencia; no asumir éxito de cobro por ACK. Aplicación web multiusuario: autorización objeto/ámbito y compatibilidad de cliente; no confiar en frontend. Escritorio/Android local-first: contrato local y sincronización solo si requerida, conflicto/autoridad explícitos; transferir migración y sincronización especializada a Prisma cuando corresponda al alcance. Integración industrial: si contrato exige base de intercambio como único canal, AN07 excluye API directa y cambios productivos; conservar operación local si exigida y no tocar controles físicos, permisos ni interlocks. Servicio externo: verificar contrato real y posibilidad de conciliación antes de retries; no inventar disponibilidad.

## C. Contrato mínimo entre autoridades
Registrar solo lo material en mecanismo de proyecto existente (ADR, documento de contrato, esquema o tests), con versión/origen/estado. Incluir: productores, consumidores y autoridad de cada hecho/operación, canal y permisos, identidad de operación y mensaje, estructura/unidades/tiempo, estado visible y transiciones, orden requerido y deduplicación, precondiciones de efecto, errores y consulta, compatibilidad y corte, escenario de fallo y recuperación, evidencias esperadas. Code acepta y asigna dueños; no convertir una decisión candidata en permiso. No crear un expediente nuevo por cada llamada interna. No confundir contrato con quality-baseline.json.

## D. Fallos y oráculos por frontera
| Punto de fallo | Pregunta discriminante | Verificación |
|---|---|---|
| Antes del commit local | ¿Se produce un efecto o entrega sin autoridad? | Estado previo intacto, ningún evento confirmado de operación revertida |
| Después del commit, antes de emitir/responder | ¿Se conserva intención y resultado recuperable? | Evidencia persistida y reenvío/consulta segura; fake no demuestra disco |
| Después de entregar, antes de ACK | ¿Se repite efecto al recibir el mismo mensaje? | Duplicado, efecto único según unidad consistente; sin afirmar entrega única |
| Entrega fuera de orden | ¿Se aplica estado obsoleto o se detecta hueco? | Secuencia/clave si contrato exige orden, regla de recuperación |
| Fallo de segundo sistema | ¿Quién decide resultado y recuperación? | Estado pendiente/desconocido, conciliación/compensación autorizada, no éxito falso |
| Cambio de versión | ¿Consumidor existente conserva significado y permisos? | Ejemplo viejo/nuevo, casos de enum/default/unidad/orden/error, verificación productor/consumidor |
| Reinicio o caída de red | ¿Persiste la garantía o solo el estado en memoria? | Prueba representativa autorizada o NOT_VERIFIED, operación local si exigida |

Contratos de consumidor: capturar expectativas relevantes y contrastarlas contra proveedor real o fixture declarado; no confundir stub con proveedor. Comparación OpenAPI/AsyncAPI o esquema equivalente ayuda a detectar cambios, pero no prueba comportamiento ni autoriza un runner. Si hay oráculo material, calibrar en fixture aislado válido y defecto conocido (identidad sin ámbito, evento emitido antes de commit, semántica cambiada), sin alterar producto ni pruebas protegidas. No realizar fallos en producción.

## E. Handoff y límites
Atlas entrega decisión y fronteras, Nexo contrato y comportamiento, Prisma garantías de almacenamiento, Code asigna tareas y acepta, Veritas/Bastión evalúan independientemente. En una evaluación integrada, preservar salida de cada rol y separar identidad, carga, aplicación, resultado y evidencia. Los catálogos no son aprobación de arquitectura, código o runtime. En una evaluación con candidato fijado, preparar/actualizar skills, inventario y oráculos protegidos únicamente por el operador o escritor autorizado, fuera de la misión de evaluación; durante ella son solo lectura. Reportar brechas sin eludir límites. Fuera de esa evaluación, la evolución autorizada de candidatos se rige por la política global y skill-authoring; no implica instalación, promoción ni permiso nuevo. No instalar infraestructura o herramientas por leer esta referencia.


## F. Integration Intelligence — selección de canal 0.1.0
| Canal | Señal favorable | Garantía que debe contrastarse |
|---|---|---|
| Llamada interna | Misma autoridad y proceso | Contrato y unidad de consistencia |
| IPC local | Frontera de proceso o privilegio | Validación, identidad del invocador y permisos |
| HTTP/REST o RPC | Solicitud/respuesta entre procesos | Semántica, plazo, cancelación y resultado incierto |
| Webhook | Notificación externa | Autenticidad, replay, duplicados y consulta de autoridad |
| Mensajería/eventos | Desacoplamiento temporal necesario | Persistencia, entrega, orden, presión y deduplicación |
| Archivo/lote | Intercambio diferido o legado | Formato, integridad, publicación completa y reimportación segura |
| BD de intercambio | Canal explícitamente autorizado | Roles mínimos, propiedad de filas/estados, transacciones y conciliación |
| Adaptador industrial | Hardware/protocolo confirmado | Compatibilidad, unidades, calidad del dato, aislamiento y límites operativos |
No elegir transporte por moda; comparar alternativas viables con restricciones de latencia, conectividad, seguridad, coste y mantenimiento. No asumir que protocolo industrial, API o BD permite acceso físico o escritura. Forja verifica entorno, Bastión frontera de confianza y Prisma persistencia. No sustituir canales expresamente aprobados.
## G. Identidad, entrega y conciliación
Definir identidad de operación, mensaje y correlación con ámbito y duración; conservar cada operación incierta de forma independiente o impedir nuevas operaciones incompatibles hasta resolverla. Una nueva incertidumbre no sobrescribe la anterior. Para clave repetida con payload incompatible, rechazar conflicto sin ejecutar efecto; para payload equivalente, recuperar estado/resultado según autoridad y autorización. Una consulta sin registro, retención vencida o ACK ausente no prueba que el efecto no ocurrió. Repetir solo con ausencia acreditada y sin ejecución anterior capaz de producir el efecto, o deduplicación efectiva del efecto en la autoridad con identidad/intención estable y vigencia comprobada. No sustituir identidad al cambiar de canal o versión; bloquear reenvío ambiguo y preservar conciliación autorizada. Separar recepción, aceptación, persistencia, ejecución y confirmación; ACK, HTTP 2xx o escritura de una orden no prueban efecto remoto. Definir consulta/reconciliación, dueño, transición válida y comportamiento ante autoridad indisponible. No prometer exactly-once. En sincronización requerida, identificar autoridad por entidad/campo, versión, conflictos, borrados y recuperación; transferir diseño de persistencia a Prisma. No asumir last-write-wins como regla universal.
## H. Contraste discriminante y entrega
Seleccionar casos según frontera: dos operaciones inciertas independientes; duplicado concurrente; misma clave con contenido distinto; pérdida de respuesta tras efecto; caída antes/después de persistir; evento tardío; versión incompatible; autorización negativa; reimportación parcial. Por caso indicar precondición, estímulo, efecto esperado y fuente de verdad, ausencia de efectos indebidos y límite de evidencia. No confundir prueba de transporte con efecto persistido. Para integración industrial usar simulación aislada autorizada o evidencia documental; no intervenir equipos, interlocks ni producción. Entregar a Code canal, contrato versionado, autoridades, mapa de errores, recuperación, compatibilidad y comprobaciones pendientes. Sin ejecución representativa NOT_RUN/NOT_VERIFIED.

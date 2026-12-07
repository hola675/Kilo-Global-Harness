---
name: backend-api
description: "Diseña, implementa y diagnostica servicios de dominio, casos de uso y APIs: contratos de comandos y consultas, validación de negocio, autorización de objeto/ámbito, transacciones, idempotencia, errores, resultados inciertos y rendimiento. Usar cuando se modifica lógica de negocio o una interfaz de servicio con efectos o consumidores; también para comandos locales sin HTTP. No cargar para selección arquitectónica transversal, esquema/migración aislados, interfaz visual, infraestructura o integración contractual entre sistemas sin implementación de servicio."
metadata:
  version: "0.9.3"
  last_modified: "2026-12-07"
---

# Ingeniería de servicios y operaciones de negocio

## Alcance
Nexo posee la implementación del caso de uso y la interfaz de servicio dentro de fronteras aprobadas; Atlas conserva decisiones transversales, Prisma esquema/migración y garantías del almacenamiento, Bastión y Veritas revisión independiente, Code asignación y aceptación. No duplicar reglas en cliente, gateway y servicio ni imponer HTTP, REST, GraphQL, ORM, framework, capas o dependencias. La skill no concede acceso a archivos, shell, red, datos ni producción. No ejecutar instalaciones o efectos externos sin autorización expresa.

## 1. Fijar operación y autoridad
Recuperar contrato, actor, propósito, entrada/salida, consumidores efectivos y versiones, restricciones, transiciones, fuente de verdad y unidad de consistencia. Leer rutas y pruebas pertinentes autorizadas; preservar convenciones. Separar comandos que cambian estado de consultas que no deben producir efectos de negocio. Determinar qué resultado observa cada parte y quién tiene autoridad para confirmarlo. Distinguir hechos, supuestos y decisiones pendientes; escalar a Code una regla o autoridad no determinada antes de inventarla. En cambio pequeño reutilizar contrato vigente; no exigir ADR o nueva especificación por rutina.

Al navegar contratos, implementaciones, referencias o dependencias backend, usa `kgh-serena_find_declaration` y `kgh-serena_find_referencing_symbols` para símbolos, o `kgh-codebase-memory_search_graph` y `kgh-codebase-memory_trace_path` para relaciones, solo si están expuestas y autorizadas para la raíz exacta. El servicio global debe operar únicamente en la raíz autorizada, nunca en un índice de otro proyecto; si no se ha verificado el enlace, usar solo TEST. No indexes ni leas otros proyectos y valida hallazgos en el código fuente antes de decidir comportamiento. Si no está disponible o no basta, usa Read/Grep; LSP solo si está expuesto y autorizado.

## 2. Contrato y seguridad en la frontera
Definir tipos, campos requeridos/opcionales, formatos, rangos, precisión, unidades, fechas y límites, resultado de negocio y códigos de error estables. Para consumidores existentes mantener semántica observable, campos y orden si contractuales, valores por defecto y comportamiento de error; comparar ejemplos/versiones y distinguir cambio aditivo de cambio realmente compatible. Si HTTP, aplicar semántica de métodos y estados de RFC 9110; considerar RFC 9457 y OpenAPI de versión efectiva si encajan en el sistema existente. Una aceptación asíncrona no es confirmación de negocio. POST puede implementarse con idempotencia de aplicación; no deducir garantía por verbo. Para IPC, CLI o llamadas locales mantener equivalentes tipados, sin simular HTTP.
Validar estructura y negocio por separado; derivar actor y ámbito de contexto de confianza verificado, no de campos del cliente. Aplicar autorización de acción, objeto, campo y ámbito a lecturas, escrituras, consultas de estado y reenvíos; no filtrar existencia/datos ajenos a través de errores o respuestas almacenadas. Usar parámetros seguros, límites de carga y prácticas existentes; no fabricar autenticación, tokens o criptografía. Registrar solo información necesaria, sin secretos o payload sensible.

## 3. Construir efectos consistentes
Mantener reglas en dueño del dominio; transporte y almacenamiento adaptan entradas/salidas. Usar la unidad de consistencia más pequeña que preserve invariantes. Con Prisma, concretar restricción/operación atómica apropiada: comprobación previa sin control de concurrencia no basta. Si hay efectos repetibles, consultar [garantías de operaciones](references/operation-guarantees.md) cuando el caso requiera idempotencia, incertidumbre, reintentos o transacciones complejas; si no se puede acceder, declarar límite y no atribuir consulta.
Para idempotencia, fijar identidad semántica de operación, ámbito, intención normalizada y equivalencia de payload; preservar esa identidad entre versiones compatibles del transporte y, ante migración incompatible, acordar cómo detectar o bloquear reenvíos de la misma intención sin generar otro efecto; tratar misma clave/intención y clave reutilizada con intención diferente de forma distinta. Autorizar antes de devolver resultados anteriores. Reservar identidad y efectuar mutación de modo consistente con almacenamiento real; determinar estado terminal o pendiente, retención y recuperación. Proteger carreras mediante garantía efectiva y verificar efectos, no solo respuesta. No certificar durabilidad con mapa en memoria. Una operación remota o local sin respuesta puede haber cambiado estado: conservar su identidad y reconciliar con la autoridad antes de repetir efectos no idempotentes. No permitir que otra operación pendiente borre la anterior; alternativamente bloquear nuevas operaciones con razón explícita hasta conciliar.

## 4. Fallos, evolución y operación
Clasificar errores de validación, autorización, conflicto, dependencia temporal, fallo definitivo y resultado desconocido. Propagar información útil al consumidor sin detalles internos; no convertir timeout en rechazo ni duplicar efecto para comprobar estado. Definir tiempos máximos, cancelación, límites y reintentos seguros solo cuando sean transitorios y acordes al contrato; evitar amplificar carga. Si la escritura y la notificación tienen fronteras distintas, transferir semántica de entrega/recuperación a integration-contracts; outbox/inbox, compensación y colas requieren necesidad, no nombre de patrón. Mantener compatibilidad con consumidores desplegados o acordar transición y retiro por Code. No confundir rollback de código con reversión de efectos de negocio.
Medir antes de optimizar. Inspeccionar consultas, N+1, trabajo repetido, límites y dependencia lenta si evidencia lo sugiere; caché solo con autoridad, expiración e invalidación definidas. No inventar SLO ni cifras. Correlacionar operación, estado y error con trazas mínimas, sin registrar secretos.

## 5. Verificar y entregar
Elegir comprobaciones relevantes según efecto: caso válido, inválido y no autorizado sin mutación, acceso cruzado, duplicado misma intención, conflicto de intención, pérdida de respuesta, recuperación y efectos persistidos; si concurrencia o reinicio material, ejecutar únicamente en entorno descartable autorizado con almacenamiento representativo o indicar NOT_RUN/NOT_VERIFIED. Verificar compatibilidad del consumidor afectado; mock no prueba proveedor real. Reutilizar pruebas existentes, separar inspección estática, ejecución y garantías no demostradas. No escribir fuera de alcance ni modificar una prueba protegida para obtener PASS.
Entregar contrato/delta, reglas y autoridad, decisión técnica, efectos esperados/observados, rutas y pruebas reales, pendientes, riesgos y handoff a Code. Incluir evidencia de referencia consultada cuando pertinente. No auto-certificar aceptación ni atribuir éxito externo por una respuesta de simulación.

## 6. Backend Intelligence — construcción contextual
Ante un servicio nuevo o una modificación estructural asignada, consultar la sección F de operation-guarantees para seleccionar composición interna, límites de ejecución y adaptación al stack. Mantener fronteras aprobadas por Atlas y contratos de Prisma; no convertir una decisión local en cambio transversal. Para ajustes ordinarios seguir convenciones existentes. Verificar efectos y rutas de fallo antes de declarar implementación completa.

## 7. Business Logic Intelligence — reglas ejecutables
Cuando el caso de uso incluya reglas materiales, cálculos o transiciones, consultar la sección G de operation-guarantees. Convertir requisitos confirmados en reglas verificables con autoridad, precondiciones, invariantes y efectos; preservar precisión y semántica temporal. Atlas delimita dominio, Prisma garantías persistentes y Code resuelve ambigüedades. No inventar reglas ni imponer motor de reglas.

## 8. API Intelligence — interfaces consumibles
Para interfaces nuevas o cambios materiales consultar la sección H de operation-guarantees. Aplicar semántica del transporte efectivo, contrato verificable, límites y compatibilidad de consumidores; conservar autoridad y garantías de las secciones anteriores. Atlas decide fronteras transversales; integration-contracts cubre comunicación entre autoridades. No imponer protocolo, generador ni dependencia.

## 9. Transaction Intelligence — consistencia bajo concurrencia
Para operaciones con invariantes concurrentes o efectos múltiples consultar sección I de operation-guarantees, además de B/C según pertinencia. Nexo define unidad semántica y resultado; Prisma concreta garantías del motor y almacenamiento; integration-contracts cubre efectos entre autoridades. No asumir aislamiento, durabilidad o atomicidad por usar ORM o transacción nominal. Code acepta contratos y cambios materiales.

## 10. Security Engineering — controles de aplicación
Consultar sección J de operation-guarantees cuando se implementen identidad, permisos, sesiones, aislamiento o fronteras de confianza. Reutilizar mecanismos aprobados y verificar autorización en el servicio, incluidos caminos alternativos. Bastión conserva revisión independiente; Code acepta cambios materiales. No ampliar permisos, inventar criptografía ni realizar pruebas ofensivas fuera de alcance.

## 11. Performance Intelligence — eficiencia verificable
Consultar sección K de operation-guarantees ante latencia, saturación, consumo o restricciones de recursos materiales. Medir antes de optimizar, preservar invariantes y autorización, comparar condiciones equivalentes y coordinar consultas con Prisma y entorno con Forja. No imponer caché, paralelismo ni infraestructura; no inventar métricas ni ejecutar cargas sin autorización.

## 12. Async Processing Intelligence — trabajo diferido fiable
Consultar sección L de operation-guarantees cuando haya ejecución fuera de la solicitud, eventos, tareas recurrentes o procesamiento incremental. Seleccionar mecanismo según necesidad y runtime existente; no introducir broker, worker o scheduler por defecto. Nexo define semántica y ciclo de vida; Prisma persistencia y reclamación durable; Forja operación y recursos; Atlas fronteras; Code coordina contratos. No prometer exactly-once.

## 13. Backend Reliability — fiabilidad operacional
Consultar sección M de operation-guarantees ante degradación, fallos de dependencias, diagnóstico o recuperación. Implementar señales útiles, presupuestos temporales, aislamiento y recuperación según contrato; Atlas define objetivos y fronteras, Forja operación, Prisma durabilidad. Preservar seguridad e invariantes; no declarar disponibilidad ni recuperación sin evidencia.

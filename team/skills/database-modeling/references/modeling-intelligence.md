# Prisma Data Intelligence — selección de persistencia y garantías
Versión del archivo: 0.8.1 | Última modificación: 2026-12-01

Referencia propia bajo demanda de database-modeling, no instalador, motor ejecutable, política ni autorización. La selección de motor material corresponde a Atlas/Code con Prisma. Elegir fichas por invariantes, autoridad, acceso, motor/versión real, concurrencia, tamaño y coste. Comparar conservar frente a alternativa viable; no inventar benchmarks ni seleccionar por popularidad.

## A. Catálogo contextual
| ID | Contexto y patrón candidato | Límite/criterio de decisión |
|---|---|---|
| PD01 | Escritorio o TPV local: relacional embebido si encaja, transacción local y restricciones | No asumir multi-escritor remoto, WAL, durabilidad o sincronización automática |
| PD02 | ERP/CRM multiusuario: modelo relacional, restricciones y ámbitos; servidor cuando concurrencia/operación lo justifiquen | No adoptar PostgreSQL, RLS o nube sin requisitos y soporte |
| PD03 | Analítica local: proyección/columnar o motor analítico como opción | No sustituir autoridad OLTP solo por rapidez de consultas analíticas |
| PD04 | Documentos variables: estructura validada y campos consultados explícitos | No ocultar relaciones/identidad en JSON ni asumir validación automática |
| PD05 | Hechos exactos: cantidades, dinero, unidad, tiempo y restricciones de dominio | No redondear o convertir unidades sin contrato; evitar float binario en importes exactos |
| PD06 | Alta concurrencia: operación atómica, aislamiento, restricción o control de versión | No confiar en lectura previa o lock de proceso como garantía entre procesos |
| PD07 | Proyecciones y caché: fuente de verdad, actualización, invalidación y reconstrucción | No convertir copia derivada en autoridad accidental |
| PD08 | Datos multiámbito: claves y referencias por ámbito, autorización efectiva y minimización | No confundir aislamiento de índice o filtro de UI con seguridad |
| PD09 | Auditoría e histórico: procedencia, identidad de evento, tiempos y retención autorizada | No registrar secretos ni retener todo indefinidamente |
| PD10 | Importación y transformación: staging, equivalencia, rechazos y repetición segura | No inferir faltantes ni equiparar conteos a exactitud |

## B. Condiciones específicas del motor (no configuración por defecto)
SQLite: verificar versión/binding y soporte de restricciones; activar/comprobar claves foráneas por conexión según configuración y fuera de transacción cuando corresponda. Un CHECK no sustituye NOT NULL. Verificar afinidad de tipo o STRICT según soporte; transacciones y contención de escritor real, gestión de SQLITE_BUSY y límite de retry. WAL puede separar lectores y escritor, no garantiza múltiples escritores simultáneos, uso seguro en filesystem de red ni durabilidad frente a pérdida eléctrica; revisar versión, almacenamiento, synchronous y requisitos. Respaldo consistente con API/mecanismo soportado, no copiar arbitrariamente solo el archivo principal de una base activa.
PostgreSQL: verificar versión, restricciones y semántica de NULL, unicidad y referencias. Considerar índices de acceso en columnas referenciantes según consultas/borrados y coste; no crearlos todos automáticamente. Seleccionar aislamiento por invariante; errores de serialización requieren transacción completa segura, no repetir efecto externo. RLS si se usa requiere pruebas con identidad efectiva, roles que puedan omitirla y rutas de conexión reales. No aplicar DDL/EXTENSION/ALTER de otra versión por memoria.
DuckDB u otro motor analítico: definir fuente, frescura, reconstrucción y concurrencia soportada; comparar con consultas del motor existente antes de introducirlo. Para motor/documento/KV/ORM diferente verificar garantías específicas; no extrapolar SQL ni semántica de transacciones. El nombre del producto no acredita rendimiento.

## C. Contrato de datos y evidencia
Registro proporcional en documentación/esquema existente: entidad/hecho, autoridad, identidad y ámbito, tipos/unidades/nulos, relaciones, restricciones/transacción, consumo/consultas, datos derivados, ciclo de vida y garantías de recuperación. Para invariantes materiales declarar contraejemplos y evidencia requerida: referencia huérfana, duplicado, cambio de ámbito, carrera, pérdida de respuesta, nulos, precisión, consulta errónea y recuperación según impacto. Revisar configuración efectiva, no solo DDL. Plan estimado no demuestra tiempos; datos pequeños no representan producción. Acceso, preparación y ejecución solo en alcance autorizado; si falta evidencia marcar NOT_RUN/NOT_VERIFIED.


## D. Data Architecture Intelligence — arquitectura de persistencia contextual 0.1.0
### Ejes independientes y restricciones
Separar modelo lógico (relacional, documento, clave/valor, grafo u otro), motor y versión, topología (embebido, servidor, réplica), autoridad de escritura y ciclo de vida. No confundir modelo con producto ni réplica con respaldo. Identificar invariantes, consultas, concurrencia, volumen observado/estimado, latencia, desconexión, recursos, compatibilidad, licencias y coste operativo. Aplicar restricciones duras antes de preferencias. Comparar conservar, ampliar o reemplazar; documentar alternativa descartada y evidencia faltante.
| Necesidad | Candidato | Criterio discriminante |
|---|---|---|
| Persistencia local transaccional | Motor embebido relacional | Integridad, escritor concurrente, recuperación y soporte real |
| Multiusuario centralizado | Motor servidor relacional | Aislamiento, acceso, operación y conectividad |
| Documentos de estructura variable | Documento validado o columna estructurada | Consultas, relaciones e invariantes efectivos |
| Acceso por clave | KV o mecanismo existente | Consistencia, expiración y durabilidad requeridas |
| Relaciones de recorrido complejo | Relacional o grafo | Consultas representativas y coste de mantener autoridad |
| Analítica | Proyección o motor analítico | Frescura, reconstrucción y separación de autoridad |
| Archivos/binarios | Almacenamiento de objetos/archivos o BLOB según contrato | Identidad, integridad, acceso, limpieza y recuperación |
No introducir persistencia políglota sin beneficio material y coste de coordinación aceptado. No seleccionar motor por popularidad ni declarar soporte sin comprobar versión y binding.
### Autoridad y topología
Definir propietario por entidad/hecho, quién escribe, quién lee, copias derivadas, fronteras de transacción y ruta de recuperación. Para réplicas definir consistencia requerida y retraso tolerable; una réplica atrasada no acredita ausencia de una operación confirmada por otra autoridad; transferir conflictos y sincronización a local-first-sync. Para cambios de esquema o motor transferir a data-migrations; no ejecutar migración por decisión documental. Para datos binarios externos definir vínculo durable y recuperación de referencias huérfanas, sin asumir atomicidad entre sistemas. En integración industrial preservar autoridad y separación OT/IT aprobadas; no introducir conexión directa ni modificar controles físicos.
### Decisión y evidencia
Entregar matriz de requisitos/alternativas, modelo de autoridad, garantías y límites, compatibilidad, coste de operación y salida, riesgos y casos discriminantes. Evaluar con fixtures ficticios y entorno autorizado cuando proceda: restricciones, concurrencia, desconexión, reinicio, recuperación y consultas representativas. No extrapolar de memoria a disco ni de PC potente a TPV; no afirmar durabilidad, rendimiento o recuperación sin prueba. Atlas contrasta impacto transversal y propone decisión; Code decide y acepta dentro de autorización; Nexo confirma invariantes y consumidores; Forja operación; Bastión y Veritas revisión independiente. Registrar NOT_RUN/NOT_VERIFIED según evidencia.


## E. Database Engineering — garantías efectivas del motor 0.1.0
### Identidad y contrato de ejecución
Registrar motor y versión realmente cargados, driver/binding/ORM y versiones, plataforma, modo de conexión, configuración efectiva y alcance (conexión, sesión, base o instancia). Diferenciar versión de CLI de biblioteca embebida y servidor remoto de cliente. Verificar capacidades con documentación primaria de la versión y pruebas autorizadas; no inferir soporte por nombre de paquete. Definir propietario de conexiones, transacciones, cancelación, cierre y recuperación; no compartir conexión concurrentemente si binding no lo permite. Acotar pools y esperas según capacidad; devolver sesiones limpias, sin transacción abierta ni contexto de tenant residual. Parametrizar valores y permitir identificadores dinámicos solo mediante lista autorizada.
### Matriz de ingeniería por motor
| Contexto | Comprobación específica | Límite |
|---|---|---|
| SQLite embebido | Ruta efectiva, permisos, versión del binding, foreign_keys por conexión, journal_mode, synchronous, busy timeout y soporte de filesystem | WAL no elimina escritor único; no rebajar durabilidad para ganar velocidad |
| PostgreSQL servidor | Versión servidor/driver, rol efectivo, search_path, aislamiento, timeouts, conexiones y estado de transacción | No asumir que pool, réplica o RLS garantizan aislamiento |
| MySQL/MariaDB si existentes | Versión y motor de tablas, SQL mode, collation, autocommit y semántica de DDL | No extrapolar garantías de PostgreSQL ni asumir equivalencia entre productos |
| Motor analítico/documental/KV | Modelo de concurrencia, persistencia, límites y consistencia de lecturas/escrituras | No inferir ACID global ni aptitud como autoridad OLTP |
### Concurrencia y diagnóstico
Con Nexo definir invariante y frontera; comprobar restricciones, aislamiento y mecanismo atómico efectivo. Distinguir espera por conexión, bloqueo, deadlock, conflicto de serialización, fallo de disco y pérdida de conexión. Clasificar errores mediante códigos reales del driver, no texto localizado; retry acotado de unidad completa solo ante aborto confirmado y semántica segura. Ante commit desconocido reconciliar identidad durable. Mantener transacciones breves y orden coherente de adquisición cuando aplique. En SQLite distinguir contención BUSY de LOCKED según causa y binding; en PostgreSQL no reutilizar transacción abortada sin recuperación válida. No forzar desbloqueo, terminar sesiones ni reparar archivos activos por defecto.
### Operación y evidencia
Evaluar espacio libre, crecimiento de journal/WAL, mantenimiento y checkpoints, estadísticas y capacidad de conexiones según motor; no ejecutar VACUUM, REINDEX, CHECKPOINT, ALTER ni cambios de configuración por rutina. Forja posee operación autorizada y data-migrations recuperación/migración; Prisma entrega diagnóstico, delta y efectos esperados. Usar fixtures ficticios y motor representativo para comprobar conexiones nuevas, restricciones, dos escritores, rollback, fallo de conexión, reinicio y limpieza de sesión según alcance. Registrar versión/configuración no sensible, oráculo, resultado y límites; no acreditar durabilidad por base en memoria ni por lectura de configuración. NOT_RUN/NOT_VERIFIED cuando corresponda.


## F. Data Modeling Intelligence — significado y estructura 0.1.0
### Niveles y procedimiento
1. Conceptual: identificar hechos, entidades, relaciones, vocabulario, autoridad y ciclo de vida desde contratos aprobados; distinguir evento, estado y proyección. Confirmar con Nexo las reglas y excepciones, sin inventar cardinalidades.
2. Lógico: declarar identidad estable, claves candidatas, dependencias funcionales, cardinalidad mínima/máxima en ambos sentidos, obligatoriedad, unicidad por ámbito y semántica de eliminación. Distinguir identidad externa mutable de identidad interna; una clave sustituta no elimina unicidad de negocio.
3. Físico: traducir al motor efectivo tipos, restricciones, referencias, índices justificados y transacciones; documentar invariantes no expresables declarativamente y mecanismo atómico alternativo. No confundir diagrama o validación ORM con garantía persistente.
### Selección de estructuras
| Situación | Candidato | Contraste |
|---|---|---|
| Hecho con dependencia parcial o transitiva | Normalización 1FN–3FN/BCNF según necesidad | Evitar anomalías; verificar descomposición sin pérdida y preservación de dependencias |
| Relación muchos a muchos | Entidad asociativa con identidad/unicidad y atributos propios | No duplicar vínculo; respetar ámbito y vigencia |
| Relación opcional o exclusiva | Nulabilidad y restricciones explícitas | Distinguir desconocido, no aplicable y ausente cuando el dominio lo requiera |
| Jerarquía | Adyacencia, ruta o cierre según consultas y cambios | Ciclos, profundidad, movimiento y coste de actualización |
| Variantes de entidad | Tabla única, tablas relacionadas o documento validado | Restricciones de subtipo y consultas; evitar EAV/JSON opaco sin justificación |
| Lectura derivada costosa | Proyección o desnormalización controlada | Fuente, actualización, frescura y reconstrucción |
No normalizar por dogma ni desnormalizar por rendimiento supuesto. Evitar referencias polimórficas sin integridad equivalente; elegir cascadas solo según propiedad y ciclo de vida aprobados.
### Temporalidad, exactitud y evolución
Distinguir tiempo del hecho, vigencia de negocio y registro en sistema; usar intervalos con límites explícitos y reglas de solapamiento si aplican. Historial, snapshots o modelo bitemporal solo cuando requisitos de auditoría o reconstrucción lo exijan; no convertir todo en event sourcing. Conservar unidad, moneda, precisión, redondeo, zona horaria y semántica de nulos según contrato. Para importes exactos usar representación exacta soportada, verificar rango y conversiones; no inventar escalas. En cambios de representación identificar consumidores, compatibilidad y transformación reversible o recuperación; delegar migración a data-migrations. Para réplicas coordinar identidad y conflictos con local-first-sync.
### Evidencia y transferencia
Entregar modelo o delta proporcional, diccionario de campos, claves/relaciones, autoridad, invariantes, ejemplos válidos y contraejemplos. Verificar con fixtures ficticios: duplicado de clave natural, referencia huérfana, relación cruzada de ámbito, cardinalidad, nulo, cascada, intervalo solapado, precisión y reconstrucción de proyección cuando pertinentes. Probar restricciones en motor real autorizado; no certificar por ERD o revisión estática. Nexo valida significado, Atlas fronteras, Prisma representación, Veritas/Bastión contraste independiente mediante Code. Registrar NOT_RUN/NOT_VERIFIED según evidencia.


## G. Query Optimization Intelligence — consultas e índices verificables 0.1.0
### Diagnóstico y línea base
Identificar consulta efectiva (incluido SQL generado por ORM), parámetros representativos no sensibles, frecuencia, cardinalidad, distribución y sesgo, tamaño de resultado, orden, ámbito, concurrencia y presupuesto aprobado. Separar tiempo de conexión, bloqueo, ejecución, transferencia y materialización. Inspeccionar plan estimado y, solo en entorno autorizado, plan real cuando disponible; comparar filas estimadas/reales, accesos, joins, ordenaciones, temporales, I/O y estadísticas según motor. EXPLAIN ANALYZE puede ejecutar la sentencia: no usar sobre mutaciones o producción sin autorización específica. Un scan o coste estimado alto no demuestra lentitud.
### Selección de intervenciones
| Señal | Candidato | Contraste |
|---|---|---|
| Filtros y orden recurrentes | Índice compuesto con orden de columnas según predicados, rangos y orden | Plan, selectividad, escritura y espacio |
| Subconjunto estable | Índice parcial/filtrado si soportado y predicado compatible | Consultas parametrizadas, cobertura y mantenimiento |
| Lectura de pocas columnas | Proyección e índice de cobertura si soportado | I/O real, tamaño y coste de escritura |
| N+1 | Join, precarga o lotes acotados | Cardinalidad, duplicados, memoria y número de consultas |
| Predicado no aprovechable | Reescritura equivalente o índice de expresión compatible | Nulos, collation, zona horaria, tipos y plan |
| Agregación o ranking | GROUP BY, ventanas o preagregación justificada | Grano, empates, marco de ventana, exactitud y frescura |
| Paginación profunda | Cursor/keyset con orden total estable cuando contrato permita | Empates, nulos, inserciones/borrados y ámbito |
No asumir que CTE se materializa o se integra al plan en todos los motores/versiones; comparar subconsulta, CTE, EXISTS y JOIN según semántica y plan. No reemplazar NOT IN por NOT EXISTS sin revisar NULL; preservar multiplicidad, outer joins y filtros ON/WHERE. Evitar SELECT * si proyección explícita es suficiente. No usar DISTINCT para ocultar join incorrecto. Mantener consultas parametrizadas y autorización por ámbito en todas las variantes.
### Coste y compatibilidad
Evaluar índices redundantes, tamaño, amplificación de escritura, mantenimiento, bloqueo durante creación y compatibilidad con motor/versión. No eliminar índices únicos o usados por restricciones por aparente baja frecuencia; comprobar consumidores y ventanas de observación. En SQLite revisar EXPLAIN QUERY PLAN y comportamiento del binding; en PostgreSQL revisar estimaciones, buffers y estadísticas si disponibles y autorizados; no extrapolar planes entre motores. Particiones, materialización, hints o cambios de estadísticas solo con necesidad demostrada. Transferir cambios de esquema a data-migrations; Forja opera mantenimiento autorizado.
### Evidencia y aceptación
Comparar antes/después con misma versión, configuración, datos ficticios representativos, parámetros, carga, estado frío/caliente y número de muestras. Medir latencia/distribución, filas, consultas, I/O, memoria, espacio y coste de escritura según objetivo; registrar regresiones. Verificar equivalencia de resultados incluyendo multiplicidad, nulos, precisión, orden contractual, paginación y aislamiento de ámbito; usar casos de sesgo, empates, ausencia y cardinalidad alta. No afirmar mejora por plan estimado ni por fixture pequeño. Prisma entrega consulta/delta, plan, mediciones y límites; Nexo verifica servicio, Forja entorno, Veritas/Bastión revisión independiente vía Code. NOT_RUN/NOT_VERIFIED cuando falte ejecución o evidencia.


## H. Data Integrity Engineering — invariantes persistentes 0.1.0
### Contrato y mecanismos
Para cada invariante material registrar identidad, autoridad, ámbito, condición válida, momento de cumplimiento (sentencia o commit), mecanismo efectivo, rutas de escritura y contraejemplo. Distinguir integridad física, estructural, referencial, semántica y consistencia entre sistemas; ACID no garantiza reglas que no estén implementadas. Nexo confirma significado; Prisma materializa garantías según motor.
| Riesgo | Mecanismo candidato | Oráculo |
|---|---|---|
| Duplicado empresarial | Clave única por identidad y ámbito; semántica explícita de NULL | Dos escritores concurrentes no crean dos hechos |
| Referencia inválida o cruzada | FK efectiva, clave compuesta de ámbito cuando corresponda | Rechazo de huérfano y relación ajena |
| Valor inválido | Tipo, NOT NULL, CHECK o mecanismo equivalente | Rechazo de límites y ausencia no permitida |
| Saldo o inventario inconsistente | Mutación condicional atómica o aislamiento suficiente | Carreras preservan invariante aprobada |
| Operación repetida | Registro durable de identidad y efecto en frontera acordada | Mismo intento no duplica efecto; payload conflictivo se rechaza |
| Total o proyección divergente | Fuente de verdad y actualización/reconstrucción definida | Comparación con cálculo independiente |
| Corrupción física | Diagnóstico soportado y recuperación autorizada | Integridad estructural y semántica verificadas tras restauración |
No asumir que CHECK rechaza NULL, que UNIQUE trata NULL igual en todos los motores, ni que una FK está habilitada en todas las conexiones. Verificar restricciones diferidas, acciones referenciales y rutas de importación, IPC, tareas, migraciones y acceso directo autorizado. No usar triggers por defecto; si son necesarios documentar efectos, orden, recursión y compatibilidad.
### Exactitud y conciliación
Para dinero, cantidades y mediciones conservar unidad, escala, rango y redondeo aprobados; comprobar conversiones, overflow y agregaciones. No usar tolerancia arbitraria para ocultar diferencias. Distinguir duplicado de identidad de similitud de atributos; no fusionar registros por coincidencia aproximada sin política y autorización. Para importaciones evaluar staging, rechazos identificables, procedencia y repetición segura. Comparar claves, valores y totales por ámbito; conteos o checksums aislados no prueban equivalencia semántica. Preservar todas las operaciones inciertas y reconciliar con autoridad antes de reemitir efectos.
### Diagnóstico y recuperación
Ante inconsistencia distinguir defecto lógico, fallo de almacenamiento, migración incompleta y divergencia de réplica. Preservar evidencia no sensible, identificar alcance y proponer contención a Code; no modificar datos originales, desactivar restricciones, borrar duplicados, ejecutar reparación ni restaurar producción sin autorización específica. Preparar delta reversible o recuperación aprobada con data-migrations/Forja; validar respaldo y restauración en entorno separado cuando autorizado. No confundir diagnóstico físico exitoso con corrección empresarial.
### Evidencia
Usar fixtures ficticios y motor/configuración representativos autorizados: nulos, límites, referencias, ámbitos cruzados, duplicados concurrentes, rollback, commit desconocido, reinicio, importación parcial, precisión y reconstrucción según riesgo. Verificar estado final y efectos, no solo código de error; contrastar rutas alternativas y restricciones reales. Registrar versión, configuración no sensible, invariante, oráculo, resultado y riesgo residual. Prisma entrega garantías persistentes, Nexo reglas y efectos, Forja recuperación, Bastión/Veritas contraste independiente por Code. NOT_RUN/NOT_VERIFIED cuando falte evidencia.

## I. Data Security Engineering — protección de persistencia 0.1.0
### Inventario y fronteras
Identificar clasificación aprobada, autoridad, ámbito, finalidad, actores, rutas de lectura/escritura y copias: tablas, índices, WAL/journal, temporales, cachés, réplicas, exportaciones, respaldos, logs y fixtures. Minimizar campos y retención conforme política aprobada; no inventar obligaciones legales ni plazos. Distinguir seudonimización reversible, anonimización evaluada frente a reidentificación y enmascaramiento de presentación; no declarar anonimato por quitar nombres.
### Controles por riesgo
| Riesgo | Mecanismo candidato | Evidencia |
|---|---|---|
| Acceso entre empresas | Ámbito verificado, consultas acotadas, claves de ámbito y RLS si soportado | Pruebas negativas de lectura/escritura, joins y exportación |
| Privilegios excesivos | Roles separados de aplicación, lectura, migración y operación; mínimo privilegio | Permisos efectivos, denegación de DDL para rol ordinario |
| Inyección | Parámetros para valores y allowlist para identificadores dinámicos | Entradas ficticias adversas sin alterar estructura |
| Exposición de archivos locales | Permisos del SO, ubicación privada y cifrado según amenaza | Acceso denegado a identidad no autorizada |
| Exposición en tránsito | TLS con validación de identidad y certificados según canal | Configuración y prueba autorizada de rechazo |
| Robo de copia o respaldo | Cifrado autenticado cuando corresponda, gestión de claves separada y acceso restringido | Cobertura de copias, recuperación autorizada y ausencia de claves en artefactos |
| Exposición secundaria | Proyección mínima, redacción, datos sintéticos y control de exportaciones | Ausencia de campos sensibles en logs, errores y fixtures |
### Aislamiento y criptografía
Nexo define autorización de negocio; Prisma aplica defensa en profundidad persistente sin confiar en tenant suministrado por cliente. Verificar roles efectivos, propietarios, cuentas privilegiadas y bypass de RLS según motor; no asumir RLS protege superusuarios ni todos los propietarios. Revisar contexto de sesión y limpieza de pool, tareas, vistas, funciones, importaciones y rutas administrativas. SQLite no ofrece por defecto aislamiento por roles ni cifrado integral del archivo: evaluar controles del SO y solución compatible solo si aprobada. Distinguir cifrado de disco, archivo/base y campo, amenazas cubiertas y datos en uso; no diseñar criptografía propia. Usar bibliotecas soportadas, gestión de claves aprobada, rotación y recuperación sin guardar secretos junto a copias ni en repositorio. No cambiar certificados, claves, permisos o configuración real sin autorización.
### Auditoría, retención y evidencia
Registrar actor verificado, ámbito, acción, identidad de recurso, resultado y correlación según política; restringir acceso y modificación de auditoría, evitar payloads sensibles y secretos. Coordinar borrado/retención de réplicas y respaldos con local-first-sync y data-migrations; no prometer borrado inmediato de copias offline ni ejecutar purgas. Probar en entorno ficticio autorizado aislamiento cruzado, roles, sesión reutilizada, consultas parametrizadas, exportaciones, revocación, protección de copias y recuperación de claves según riesgo. No realizar ataques ni inspección de secretos reales. Registrar motor, versión, controles, oráculos, resultados y límites sin material sensible. Prisma implementa controles persistentes, Nexo autorización, Forja operación y claves según contrato, Bastión revisa independientemente, Code acepta. NOT_RUN/NOT_VERIFIED cuando falte evidencia.

## J. Data Governance Intelligence — gobierno de datos verificable 0.1.0
### Inventario proporcional y autoridad
Construir catálogo mínimo solo para activos materiales: identificador estable, nombre y significado acordado, tipo/ubicación, sistema y versión, responsable de negocio (owner) y custodio técnico (steward), fuente autoritativa, ámbitos, clasificación aprobada, finalidad, productores, consumidores, dependencias, esquema, periodicidad, conservación y estado de verificación. Registrar desconocido como PENDING_OWNER/PENDING_POLICY; nunca inventar titulares, sensibilidad, consentimiento, residencia o requisitos legales. Derivados, logs, colas, archivos adjuntos, WAL, exportaciones, réplicas y respaldos se incluyen cuando el riesgo lo requiera. Catálogo puede ser documentación versionada; no imponer servicio, glosario corporativo ni escaneo remoto.
### Linaje y contratos
Representar flujo origen -> transformación/versionado -> destino -> consumidor, con identificador de ejecución o lote, tiempo/contexto, reglas de conversión de unidades, rechazo y reproceso cuando corresponda. Diferenciar linaje diseñado, observado y comprobado; no presentar diagramas o comentarios como trazas de ejecución. Registrar contrato entre productor y consumidor: campos, tipos, unidades, identidad, ámbito, nulos, temporalidad, compatibilidad, actualización, propietario, condiciones de error y regla de cambio. Para sincronización, conservar procedencia y autoridad original; réplicas y cachés no adquieren titularidad por copiar datos. Para migraciones, conservar mapeo de identidad y linaje de valores descartados/rechazados sin exponer payload sensible.
### Calidad medible y decisiones
Definir dimensiones pertinentes: exactitud, completitud, unicidad, validez, consistencia entre fuentes, integridad referencial y oportunidad/frescura. Cada regla requiere definición aprobada, consulta/oráculo reproducible, ámbito, denominador, ventana, resultado observado o NOT_RUN, responsable, umbral acordado (nunca supuesto), excepciones, tratamiento y revisión. Una tasa alta o un checksum no prueban calidad semántica. Separar defectos de captura, transformación, sincronización y fuente, sin corregir registros ambiguos ni eliminar duplicados automáticamente. Registrar desviaciones con severidad basada en impacto y evidencia, no en apariencia.
### Clasificación, acceso, minimización y auditoría
Aplicar clasificación y manejo según matriz aprobada; asociar finalidad, acceso por rol/ámbito, copias, exportaciones y transferencias relevantes. Nexo determina autorización de dominio; Prisma preserva restricciones de persistencia, Bastión revisa controles; Forja opera mecanismos autorizados. No afirmar cumplimiento GDPR, HIPAA u otra norma por una plantilla; elevar jurisdicción, base legal y obligaciones a responsables competentes. Evitar valores personales en catálogos, trazas, ejemplos, tickets y evidencias. No abrir secretos, conceder accesos, modificar políticas o habilitar telemetría por defecto.
### Retención, eliminación y legal hold
Definir reglas aprobadas por categoría y finalidad: evento inicial, duración, vigencia, excepciones, titular decisor, destino (conservar, archivar, anonimizar evaluado o eliminar) y evidencia. Distinguir eliminación lógica de borrado físico, backup, WAL/journal, caché, copias exportadas, réplicas y clientes offline. Documentar propagación eventual y límites de revocación/retirada de copias inaccesibles; nunca prometer borrado instantáneo ni alterar copias de recuperación sin estrategia compatible de RPO/RTO y cadena restaurable. Ante retención legal o incidente, detener purga pendiente y solicitar decisión autorizada; no establecer plazos legales por inferencia. Disposición destructiva requiere autorización y procedimiento separado verificable.
### Proceso operativo, decisiones y oráculos
1. Delimitar activos de mayor impacto y recuperar propietarios/reglas existentes; establecer catálogo versionado con evidencias y campos pendientes.
2. Trazar linaje relevante y dependencias con migraciones, sincronización, auditoría y recuperación; identificar fronteras de responsabilidad, exposición y autoridad.
3. Especificar y, solo si está autorizado, probar reglas de calidad con datos ficticios representativos, casos inválidos, ámbitos cruzados, fuente retrasada, operaciones inciertas y transformaciones incompatibles.
4. Revisar cambios de esquema, clasificación, contrato, consumidor y política de retención con propietarios; plan de transición sin romper consumidores ni generar dos autoridades.
5. Registrar control, responsable, aprobación, versión, evidencia, resultado, incidentes/excepciones, riesgos y fecha de revisión; declarar NOT_RUN/NOT_VERIFIED para todo lo no observado.
Pruebas discriminantes: dato sin dueño -> decisión pendiente; linaje quebrado -> no afirmar trazabilidad; reglas inconsistentes -> incidencia sin autocorrección; eliminación solicitada durante desconexión -> pendiente verificable; legal hold -> no purga; restauración de respaldo antiguo -> reconciliación de controles y bajas posteriores antes de servir datos; exportación de otro ámbito -> acceso denegado en fixture autorizado. No realizar borrados, restauraciones, escaneos o consultas de datos reales por cargar esta referencia. Prisma diseña garantías de gobierno materializadas; Nexo avala significado; Atlas arbitra límites; Forja opera; Bastión/Veritas evalúan independientemente; Code acepta.

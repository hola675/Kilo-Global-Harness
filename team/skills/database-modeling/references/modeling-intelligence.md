# Prisma Data Intelligence — selección de persistencia y garantías
Versión del archivo: 0.2.0 | Última modificación: 2026-11-29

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
Definir propietario por entidad/hecho, quién escribe, quién lee, copias derivadas, fronteras de transacción y ruta de recuperación. Para réplicas definir consistencia requerida y retraso tolerable; transferir conflictos y sincronización a local-first-sync. Para cambios de esquema o motor transferir a data-migrations; no ejecutar migración por decisión documental. Para datos binarios externos definir vínculo durable y recuperación de referencias huérfanas, sin asumir atomicidad entre sistemas. En integración industrial preservar autoridad y separación OT/IT aprobadas; no introducir conexión directa ni modificar controles físicos.
### Decisión y evidencia
Entregar matriz de requisitos/alternativas, modelo de autoridad, garantías y límites, compatibilidad, coste de operación y salida, riesgos y casos discriminantes. Evaluar con fixtures ficticios y entorno autorizado cuando proceda: restricciones, concurrencia, desconexión, reinicio, recuperación y consultas representativas. No extrapolar de memoria a disco ni de PC potente a TPV; no afirmar durabilidad, rendimiento o recuperación sin prueba. Atlas acepta impacto transversal vía Code; Nexo confirma invariantes y consumidores; Forja operación; Bastión y Veritas revisión independiente. Registrar NOT_RUN/NOT_VERIFIED según evidencia.

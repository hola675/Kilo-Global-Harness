---
name: codebase-navigation
description: "Localiza código y relaciones técnicas relevantes mediante búsqueda progresiva, símbolos, contratos y referencias verificadas. Usar cuando el punto de intervención o consumidores sean materialmente desconocidos. No cargar si ubicación y relaciones necesarias ya se conocen, para reconocimiento general ni para diagnosticar causas."
metadata:
  version: "0.2.5"
  last_modified: "2026-12-07"
---

# Navegación focalizada por código

## Responsabilidad
Code conserva alcance y propiedad de recursos. Project-intelligence identifica el proyecto; esta skill localiza elementos y relaciones del encargo. Systematic-debugging determina causas, implementation-discipline gobierna escrituras y tool-mcp-discovery verifica capacidades. No sustituir revisión ni conceder permisos.

## 1. Anclar la búsqueda
Confirmar raíz, revisión o estado local relevante, módulo, pregunta y restricciones. Partir de identificadores, rutas, errores sanitizados, endpoints, eventos, tablas o contratos conocidos. Si ubicación y relaciones necesarias son suficientes, leer directamente. Reutilizar identidad y mapa pertinentes ya confirmados por project-intelligence o por el contrato, sin exigir su carga. Precisar si se busca definición, uso, implementación efectiva, dependencia o impacto de un cambio; elegir dirección de seguimiento según esa pregunta. No explorar otros repositorios, secretos, dependencias privadas ni archivos excluidos sin autorización.

## 2. Localizar progresivamente
Reducir de módulo a archivo, símbolo y cuerpo pertinente. Empezar con Read/Grep para lectura exacta y búsqueda textual (estructura, imports, exports, configuración). Usar ast-grep solo para patrones AST que el texto no distingue y, si está autorizado, reutilizar la instalación local existente sin reinstalar. No asumir disponibilidad ni repetir una búsqueda ya suficiente.

Complementar, no sustituir, la navegación nativa: los identificadores candidatos del perfil global son `kgh-serena_find_declaration`, `kgh-serena_find_referencing_symbols`, `kgh-codebase-memory_search_graph` y `kgh-codebase-memory_trace_path`. Los identificadores globales requieren materialización y confirmación del catálogo nativo; la instalación compartida no permite cruzar raíces. Invocarlos solo si están disponibles y autorizados, se confirma la raíz e índice exactos del proyecto y el lenguaje está soportado; usarlos únicamente en lectura. Sus resultados orientan dónde seguir: contrastar cada hallazgo con la fuente y contratos vigentes, sin tratarlos como verdad ni asumir cobertura de cambios locales, archivos nuevos, excluidos o generados. Si no se puede confirmar raíz/índice o la capacidad no aplica, continuar con Read/Grep y capacidades nativas disponibles, sin instalar ni reconstruir índices. Combinar resultados solo cuando aporten cobertura distinta y respetar exclusiones y permisos.

Refinar resultados excesivos por ruta/tipo/identificador; ante ausencia comprobar filtros, alias y nombres alternativos, sin inferir inexistencia. La navegación no autoriza edición semántica: cualquier escritura debe limitarse al objeto exacto expresamente autorizado y seguir la disciplina de implementación vigente.

## 3. Confirmar relaciones
Leer definición y contexto suficiente antes de concluir. Distinguir coincidencia textual, referencia resuelta, contrato declarado y flujo observado. Seguir consumidores, productores, registros de rutas, inyección, eventos, configuración, pruebas y generadores cuando afecten la pregunta. Considerar reflexión, carga dinámica, macros, código generado, variantes de build y consumidores externos; marcar relaciones no resolubles estáticamente. No inferir ejecución por import ni cobertura completa por índice. Para cambios de interfaz, localizar consumidores materiales y elevar límites de cobertura a Code.
- Resolver identidad por ruta, módulo/paquete, espacio de nombres y firma cuando proceda; distinguir homónimos, reexportaciones, alias, sobrecargas, interfaces y realizaciones. Seguir configuración de resolución y registro relevantes antes de atribuir una llamada. En código generado, localizar fuente de verdad y mecanismo de generación sin ejecutarlo; no proponer editar el artefacto derivado por defecto.
- Para impacto transversal, seguir únicamente fronteras materiales: entrada, contrato, implementación, efectos y consumidores; incluir adaptadores, persistencia, configuración o pruebas cuando cambien la garantía. Una referencia candidata o indirecta no acredita alcanzabilidad. Clasificar consumidores confirmados, candidatos y desconocidos; si el alcance externo no es observable, no afirmar cobertura completa ni autorizar ruptura de contrato.

## 4. Entregar mapa mínimo
Comunicar ruta, símbolo, revisión/estado, relación y evidencia, consumidores pertinentes, incertidumbres y siguiente lectura necesaria. Distinguir ubicaciones candidatas de confirmadas y no confundir mapa con autorización de edición. No generar índice persistente, grafo global, informe o herramienta adicional por rutina. Reutilizar resultados vigentes y revalidar referencias afectadas por cambios; las líneas pueden desplazarse, preferir símbolo y ruta junto a revisión. Si se comparte trabajo, transmitir anclas y relaciones comprobadas en el contrato vigente, junto con alcance y filtros de búsqueda cuando afecten la conclusión. No repetir exploración común; cada especialista amplía su frontera y devuelve solo el delta. Tras cambios, comprobar identidad del símbolo, configuración de resolución y referencias afectadas, no releer el repositorio completo.

## 5. Detener y escalar
Cerrar cuando la intervención esté suficientemente fundamentada o la evidencia faltante esté delimitada. Ante cobertura o acceso material insuficiente, elevar a Code esa parte y preservar trabajo independiente; no eludir restricciones ni ampliar indiscriminadamente. Una búsqueda vacía no acredita garantía negativa; la navegación no prueba causa, ausencia de regresiones ni validación runtime.

Ejemplo: localizar un endpoint de exportación requiere seguir registro, controlador, autorización, servicio y consumidores pertinentes; un nombre coincidente en otro módulo no acredita identidad ni uso. Si una interfaz se resuelve por configuración y un índice solo muestra referencias estáticas, localizar el registro y sus variantes pertinentes o declarar la relación desconocida; no afirmar que no hay otros consumidores.

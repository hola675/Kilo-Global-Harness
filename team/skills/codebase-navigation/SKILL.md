---
name: codebase-navigation
description: "Localiza código y relaciones técnicas relevantes mediante búsqueda progresiva, símbolos, contratos y referencias verificadas. Usar cuando el punto de intervención o consumidores sean materialmente desconocidos. No cargar para rutas conocidas, reconocimiento general o diagnóstico causal ya resuelto."
metadata:
  version: "0.2.0"
  last_modified: "2026-12-01"
---

# Navegación focalizada por código

## Responsabilidad
Code conserva alcance y propiedad de recursos. Project-intelligence identifica el proyecto; esta skill localiza elementos y relaciones del encargo. Systematic-debugging determina causas, implementation-discipline gobierna escrituras y tool-mcp-discovery verifica capacidades. No sustituir revisión ni conceder permisos.

## 1. Anclar la búsqueda
Confirmar raíz, revisión o estado local relevante, módulo, pregunta y restricciones. Partir de identificadores, rutas, errores sanitizados, endpoints, eventos, tablas o contratos conocidos. Si la ubicación es suficiente, leer directamente. Reutilizar identidad y mapa pertinentes ya confirmados por project-intelligence o por el contrato, sin exigir su carga. Precisar si se busca definición, uso, implementación efectiva, dependencia o impacto de un cambio; elegir dirección de seguimiento según esa pregunta. No explorar otros repositorios, secretos, dependencias privadas ni archivos excluidos sin autorización.

## 2. Localizar progresivamente
Reducir de módulo a archivo, símbolo y cuerpo pertinente; usar búsqueda textual, estructura, imports, exports y configuración existentes. Si hay navegación semántica autorizada y efectiva, aprovechar definiciones, referencias e implementaciones; comprobar cobertura, versión y alcance del índice. No asumir LSP, AST, embeddings o MCP instalados. Ante resultados excesivos, refinar por ruta, tipo o identificador; ante ausencia, comprobar filtros, alias, nombres alternativos y límites de búsqueda. No interpretar ausencia de coincidencias como inexistencia.
- Preferir lectura exacta, búsqueda textual acotada o navegación semántica disponible según la pregunta; combinar solo cuando aporten garantías distintas. Si la navegación semántica falla, está desactualizada o no cubre el lenguaje, usar texto y relaciones explícitas autorizadas; no instalar ni reconstruir índices por rutina. Comprobar si la búsqueda incluye cambios locales, archivos nuevos, excluidos o generados relevantes; no equiparar índice remoto a workspace actual. Respetar exclusiones y permisos, limitar resultados y ampliar únicamente ante una incógnita material.

## 3. Confirmar relaciones
Leer definición y contexto suficiente antes de concluir. Distinguir coincidencia textual, referencia resuelta, contrato declarado y flujo observado. Seguir consumidores, productores, registros de rutas, inyección, eventos, configuración, pruebas y generadores cuando afecten la pregunta. Considerar reflexión, carga dinámica, macros, código generado, variantes de build y consumidores externos; marcar relaciones no resolubles estáticamente. No inferir ejecución por import ni cobertura completa por índice. Para cambios de interfaz, localizar consumidores materiales y elevar límites de cobertura a Code.
- Resolver identidad por ruta, módulo/paquete, espacio de nombres y firma cuando proceda; distinguir homónimos, reexportaciones, alias, sobrecargas, interfaces y realizaciones. Seguir configuración de resolución y registro relevantes antes de atribuir una llamada. En código generado, localizar fuente de verdad y mecanismo de generación sin ejecutarlo; no proponer editar el artefacto derivado por defecto.
- Para impacto transversal, seguir únicamente fronteras materiales: entrada, contrato, implementación, efectos y consumidores; incluir adaptadores, persistencia, configuración o pruebas cuando cambien la garantía. Una referencia candidata o indirecta no acredita alcanzabilidad. Clasificar consumidores confirmados, candidatos y desconocidos; si el alcance externo no es observable, no afirmar cobertura completa ni autorizar ruptura de contrato.

## 4. Entregar mapa mínimo
Comunicar ruta, símbolo, revisión/estado, relación y evidencia, consumidores pertinentes, incertidumbres y siguiente lectura necesaria. Distinguir ubicaciones candidatas de confirmadas y no confundir mapa con autorización de edición. No generar índice persistente, grafo global, informe o herramienta adicional por rutina. Reutilizar resultados vigentes y revalidar referencias afectadas por cambios; las líneas pueden desplazarse, preferir símbolo y ruta junto a revisión. Si se comparte trabajo, transmitir anclas y relaciones comprobadas en el contrato vigente, junto con alcance y filtros de búsqueda cuando afecten la conclusión. No repetir exploración común; cada especialista amplía su frontera y devuelve solo el delta. Tras cambios, comprobar identidad del símbolo, configuración de resolución y referencias afectadas, no releer el repositorio completo.

## 5. Detener y escalar
Cerrar cuando la pregunta y las relaciones necesarias estén suficientemente fundamentadas. Si falta acceso o cobertura material, declarar alcance y pedir a Code alternativa autorizada; no eludir restricciones ni ampliar exploración indiscriminadamente. No afirmar causa, ausencia de regresiones o validación runtime solo por navegación. Cerrar la búsqueda si ya permite la intervención o delimita con precisión la evidencia faltante; no confundir una búsqueda vacía con una garantía negativa. Ante una frontera desconocida que compromete una modificación irreversible o contractual, elevar solo esa parte a Code y preservar trabajo independiente.

Ejemplo: localizar un endpoint de exportación requiere seguir registro, controlador, autorización, servicio y consumidores pertinentes; un nombre coincidente en otro módulo no acredita identidad ni uso. Si una interfaz se resuelve por configuración y un índice solo muestra referencias estáticas, localizar el registro y sus variantes pertinentes o declarar la relación desconocida; no afirmar que no hay otros consumidores.

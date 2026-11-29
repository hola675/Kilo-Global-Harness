---
name: codebase-navigation
description: "Localiza código y relaciones técnicas relevantes mediante búsqueda progresiva, símbolos, contratos y referencias verificadas. Usar cuando el punto de intervención o consumidores sean materialmente desconocidos. No cargar para rutas conocidas, reconocimiento general o diagnóstico causal ya resuelto."
metadata:
  version: "0.1.0"
  last_modified: "2026-11-28"
---

# Navegación focalizada por código

## Responsabilidad
Code conserva alcance y propiedad de recursos. Project-intelligence identifica el proyecto; esta skill localiza elementos y relaciones del encargo. Systematic-debugging determina causas, implementation-discipline gobierna escrituras y tool-mcp-discovery verifica capacidades. No sustituir revisión ni conceder permisos.

## 1. Anclar la búsqueda
Confirmar raíz, revisión o estado local relevante, módulo, pregunta y restricciones. Partir de identificadores, rutas, errores sanitizados, endpoints, eventos, tablas o contratos conocidos. Si la ubicación es suficiente, leer directamente. No explorar otros repositorios, secretos, dependencias privadas ni archivos excluidos sin autorización.

## 2. Localizar progresivamente
Reducir de módulo a archivo, símbolo y cuerpo pertinente; usar búsqueda textual, estructura, imports, exports y configuración existentes. Si hay navegación semántica autorizada y efectiva, aprovechar definiciones, referencias e implementaciones; comprobar cobertura, versión y alcance del índice. No asumir LSP, AST, embeddings o MCP instalados. Ante resultados excesivos, refinar por ruta, tipo o identificador; ante ausencia, comprobar filtros, alias, nombres alternativos y límites de búsqueda. No interpretar ausencia de coincidencias como inexistencia.

## 3. Confirmar relaciones
Leer definición y contexto suficiente antes de concluir. Distinguir coincidencia textual, referencia resuelta, contrato declarado y flujo observado. Seguir consumidores, productores, registros de rutas, inyección, eventos, configuración, pruebas y generadores cuando afecten la pregunta. Considerar reflexión, carga dinámica, macros, código generado, variantes de build y consumidores externos; marcar relaciones no resolubles estáticamente. No inferir ejecución por import ni cobertura completa por índice. Para cambios de interfaz, localizar consumidores materiales y elevar límites de cobertura a Code.

## 4. Entregar mapa mínimo
Comunicar ruta, símbolo, revisión/estado, relación y evidencia, consumidores pertinentes, incertidumbres y siguiente lectura necesaria. Distinguir ubicaciones candidatas de confirmadas y no confundir mapa con autorización de edición. No generar índice persistente, grafo global, informe o herramienta adicional por rutina. Reutilizar resultados vigentes y revalidar referencias afectadas por cambios; las líneas pueden desplazarse, preferir símbolo y ruta junto a revisión.

## 5. Detener y escalar
Cerrar cuando la pregunta y las relaciones necesarias estén suficientemente fundamentadas. Si falta acceso o cobertura material, declarar alcance y pedir a Code alternativa autorizada; no eludir restricciones ni ampliar exploración indiscriminadamente. No afirmar causa, ausencia de regresiones o validación runtime solo por navegación.

Ejemplo: localizar un endpoint de exportación requiere seguir registro, controlador, autorización, servicio y consumidores pertinentes; un nombre coincidente en otro módulo no acredita identidad ni uso.

---
name: frontend-engineering
description: "Construye, refactoriza y optimiza interfaces web o WebView en su stack real: HTML semántico, CSS moderno compatible, componentes, estado, contratos de datos, TypeScript cuando aplique, assets y rendimiento. Usar al implementar cambios materiales de frontend o corregir compatibilidad. No cargar para diseño conceptual sin código, edición textual, backend aislado o migraciones de stack no autorizadas."
metadata:
  version: "0.6.1"
  last_modified: "2026-12-02"
---

# Ingeniería frontend moderna, compatible y expresiva

## Alcance
Lumen implementa interfaz funcional dentro del alcance; no sustituye requisitos, contrato de dominio, política de seguridad, diseño visual aprobado ni revisión independiente. Utiliza el sistema visual existente; en UI nueva con libertad estética, la dirección preferida es Crystal World expresivo cuando pertinente. No rediseñar marca por una corrección local. No imponer React, Next.js, Tailwind, Tauri ni herramientas nuevas.

## 1. Determinar plataforma y fronteras
- Reutilizar evidencia vigente de project-intelligence o technology-adaptation si existe; leer solo manifiestos, lockfiles y configuración necesarios para resolver incertidumbre material sobre soporte objetivo de navegador/WebView, SSR/SPA/estático, contratos de UI y datos. Distinguir declaración de versión instalada y capacidad observada. Si el soporte de una API importa y no está probado, consultar fuentes autorizadas o elegir alternativa conservadora; no inferir por nombre del framework.
- Para API, estado y componente consultar [plataforma y componentes](references/platform-and-components.md) cuando la decisión lo requiera. Priorizar semántica y capacidades nativas compatibles; usar primitives/librerías existentes cuando cubran comportamiento, accesibilidad o compatibilidad que no conviene reconstruir. No introducir paquetes, migrar dependencias o cambiar herramienta de build sin brecha, comparación y autorización.
- Localizar componentes, tokens, estilos y assets canónicos antes de crear otros. Para cambio de sistema visual, design-system aporta procedimiento propio si disponible; no encadenar cargas por rutina. No inventar ruta, asset, fuente, endpoint ni resultado.

## 2. Construir comportamiento y componentes
- Componer por responsabilidad y contrato; mantener API pública pequeña y separar estado de interacción, datos remotos y estado derivado cuando tengan ciclos distintos. No copiar estado derivable ni introducir stores, effects, memoización o componentes genéricos sin necesidad. Validar entradas externas en frontera; tipado estático no acredita validación runtime.
- Respetar autoridad de servidor/núcleo: ocultar botón no concede ni revoca permiso. Contemplar carga, vacío, error, éxito, desconexión, conflicto y datos antiguos según contrato. Proteger carreras y respuestas obsoletas; no simular éxito, reintentar efectos inciertos ni inventar idempotencia. Cancelar observación de solicitud, desmontar componente o reiniciar WebView no cancela necesariamente operación remota. Mantener identidad y pendientes de cada efecto mediante mecanismo de dominio autorizado, no solo estado de componente; no habilitar repetición por ausencia local de registro. Separar proyección confirmada e intención pendiente, revalidar autoridad al recuperar sesión y respetar barrera de retorno tras restauración. Mantener entradas útiles cuando seguro.
- Usar HTML nativo apropiado, nombres accesibles, teclado y foco; para widgets complejos respetar patrón comprobado y alternativas. Preferir layout flexible y componentes que respondan al espacio real; probar zoom, contenido largo, orientación y densidad pertinente. No asumir que una captura verifica interacción.

## 2.1. Traducir dirección visual en implementación
Si se ha autorizado crear o renovar identidad, recibe o define mediante la competencia pertinente un contrato visual breve antes de construir: layout, paleta semántica, escala tipográfica, geometría, luz/material, motion y recursos necesarios. En UI existente recuperar primero su fuente canónica. No confundir los perfiles de coste con temas o marcas: cambiar material/efectos sin sustituir el color protagonista ni clonar componentes salvo decisión explícita. Para mejoras de riqueza visual, prototipa una superficie representativa con fallback opaco y evalúa soporte real; si no hay renderer, distingue intención de resultado. No exigir librería o motor histórico para simular una estética.
Para motion justifica respuesta de estado, continuidad o explicación; en tareas frecuentes preferir feedback inmediato, interrupción segura y reducción de movimiento. Evita reiniciar animaciones cuando cambia el estado, animar layout costoso por defecto o retrasar controles. Reutiliza primitives existentes y separa pruebas de interacción de capturas. Si asset autorizado no existe, registra su brief y usa una alternativa honesta, nunca una ruta ficticia. Iconos de acción deben conservar silueta y nombre accesible; recursos generados son decorativos o informativos, no controles rasterizados.

## 3. Implementar presentación profesional
- Construir con tokens semánticos, estados y materiales del sistema aprobado. En creación visual autorizada, combinar color vivo, acentos luminosos, tipografía con carácter y profundidad intencional; no reducir todo a gris, ni saturar cada superficie. Asegurar jerarquía, legibilidad y contraste sobre fondo compuesto; nunca depender solo de color o brillo para estado.
- CSS moderno (grid/flex, consultas de contenedor, variables, color perceptual, filtros y capas) solo donde soporte y coste lo permitan. Definir fallback sRGB/opaco y alternativa funcional antes de mejoras; detectar capacidad no equivale a certificar comportamiento. Mantener la misma semántica y acción con efectos desactivados.
- Integrar assets con licencia/procedencia y dimensiones pertinentes: usar SVG para geometría cuando idóneo, variantes raster responsivas y formatos soportados; reservar espacio, texto alternativo según función, fuentes locales o aprobadas con fallback y carga proporcionada. No descargar, publicar ni incorporar recursos sin derechos comprobados. No ocultar información tras animaciones o assets; respetar movimiento reducido y restricciones de conectividad.

## 4. Optimizar y verificar el delta
- Priorizar defectos funcionales y de seguridad, solicitudes independientes serializadas sin necesidad, peso de recursos y trabajo de render repetido antes de microoptimizaciones. Paralelizar solo operaciones realmente independientes y con límites; no cambiar orden de efectos. Medir cuello de botella antes/después si material; no imponer virtualización, lazy loading, memo ni splitting por rutina. En web distinguir datos de campo y laboratorio, en WebView medir dispositivo objetivo cuando posible.
- Usar runner, tipos, lint y build existentes; probar interacción y estados afectados en navegador/plataforma autorizados. Verificar soporte, fallback, teclado, contraste, assets y regresiones según riesgo; si falta medio, informar NOT_RUN/BLOCKED/NOT_VERIFIED según corresponda. No instalar navegador/runner ni conceder permisos para lograr evidencia.
- Entregar incremento funcional, archivos/contratos afectados, decisiones y alternativas, versiones/soporte, resultados observables, limitaciones y siguiente acción. Una revisión propia no es independiente; Code integra con evidencia y preserva las garantías aplicables del contrato y de AGENTS.md; los identificadores de evaluación del repositorio de desarrollo no son dependencias runtime. No certificar rendimiento ni compatibilidad por código estático.

## Implementación Mundo de Cristal
Traducir contrato visual a componentes canónicos y tokens del proyecto, capas de producción separadas, superficies estables para lectura, assets aislados con alfa cuando corresponda y movimiento optativo. No importar CSS de demostración ni replicar una marca externa. Verificar fallback sin filtros/JS y coste representativo; el arte no sustituye semántica ni datos reales.

## Crystal Engineering
Para implementación material de Crystal World consultar la sección Crystal Engineering de [plataforma y componentes](references/platform-and-components.md). Entregar mapa de tokens, componente canónico, fallback y evidencia por plataforma cuando corresponda; conservar comportamiento y autoridad entre variantes. No crear una biblioteca global ni añadir dependencias sin autorización.

## Crystal Adaptive Intelligence
Cuando existan destinos heterogéneos o restricciones materiales, aplicar el protocolo adaptativo de plataforma y componentes. Separar tema, material, perfil de coste, entrada y preferencias; iniciar con base funcional y enriquecer según soporte y presupuesto. No inferir potencia por viewport ni degradar funciones o accesibilidad. No introducir detección invasiva ni cambios automáticos sin necesidad demostrada.

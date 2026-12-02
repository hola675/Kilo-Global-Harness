# Plataforma, componentes y rendimiento
Versión del archivo: 0.3.1 | Última modificación: 2026-12-02

Referencia contextual de frontend-engineering. No es lista de migraciones ni versiones obligatorias. Consultar documentación oficial de versión efectiva si una diferencia es material; distinguir entorno declarado, resuelto y observado.

| Necesidad | Primera opción a evaluar | Límite / alternativa |
|---|---|---|
| Diálogo modal | HTML dialog y showModal cuando soportado; controlar foco y cierre | Verificar comportamiento real y patrón accesible; reutilizar primitive compatible si no basta. Popover no es modal por defecto. |
| Layout | Flexbox/Grid, tamaños intrínsecos; consultas de contenedor cuando soportadas | Fallback de layout usable; no romper reflow ni ocultar información. |
| Anclajes/overlays | Popover/anchor positioning según soporte y semántica | Alternativa posicionada compatible; comprobar colisiones y teclado; no asumir soporte por Baseline. |
| Color y material | Variables y valores sRGB base; OKLCH/color-mix cuando soporte confirmado | @supports sobre valor/propiedad pertinentes, evitar custom property inválida que sustituya fallback; contraste y gamut efectivo, alternativa opaca sin blur. |
| Imágenes | SVG para formas, srcset/sizes o picture para raster cuando procede | Reserva dimensiones; no cargar diferido el contenido crítico indiscriminadamente; fallback de formato y licencia. |
| Tipografía | Familia aprobada, fallback, pesos necesarios y font-display apropiado | Verificar acentos, números, métricas y estabilidad de layout; no imponer fuentes externas ni variable font a runtime incompatible. |
| Interacción | Semántica nativa, acciones/eventos explícitos | No reimplementar widgets complejos sin necesidad; verificar entrada, teclado, foco y lectura. |

## Adaptación por stack
- JavaScript/TypeScript: usar semántica de plataforma; modelar estados excluyentes (uniones discriminadas si TS) y comprobar datos externos antes de confiar en tipos. No silenciar error con any/as indiscriminado ni convertir proyecto JS en TS sin alcance.
- React: derivar valores durante render cuando suficiente; effects para sincronización con sistemas externos, con dependencias/cleanup correctos; lógica de evento en handler cuando corresponde. Separar estado local y remoto por ciclo, no copiar props a estado por rutina. Memoización únicamente con necesidad; preservar identidad y claves estables según dominio.
- Next.js/SSR/RSC: solo en proyecto que realmente los use, verificar versión, frontera servidor/cliente, caché y datos por usuario, hidratación y autoridad de operaciones. No trasladar APIs de servidor, RSC o next/dynamic a SPA Tauri/Vite ni a otro framework.
- Vue/Svelte/Angular u otros: conservar sus modelos de reactividad, lifecycle y tooling vigentes; consultar fuente oficial aplicable en vez de traducir hooks React literalmente. No se declaran versiones verificadas de esos stacks en esta referencia.
- Tauri/WebView: comprobar motor y versión de plataforma efectiva, capacidades IPC y contrato de comandos; no exponer secretos ni conceder permisos desde frontend. Compatibilidad de navegadores centrales no demuestra soporte de WebView antiguo. Usar fallback funcional o bloquear requisito si no disponible.

## Optimización con evidencia
Secuencia: criterio funcional y de seguridad -> diagnóstico de red, carga, render o dispositivo -> cambio mínimo -> medición comparable -> regresiones. No prometer umbrales universales; LCP/INP/CLS orientan experiencia web, no sustituyen métricas de operación local, memoria, arranque o latencia de hardware. Mantener presupuesto del proyecto. No instalar herramientas por conveniencia; si no hay perfilador, declarar límite y priorizar corrección comprobable.

## Fuentes de criterio
Consulta 2026-11-28: [Baseline](https://web.dev/baseline), [MDN OKLCH](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Values/color_value/oklch), [color-mix](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Values/color_value/color-mix), [@supports](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/At-rules/@supports), [backdrop-filter](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Properties/backdrop-filter), [React: Effects](https://react.dev/learn/you-might-not-need-an-effect), [TypeScript: narrowing](https://www.typescriptlang.org/docs/handbook/2/narrowing.html), [Web Vitals](https://web.dev/articles/vitals), [imágenes responsivas](https://web.dev/learn/images/responsive-images), [font-display](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/At-rules/@font-face/font-display). Contraste de skills fijadas: [Vercel](https://github.com/vercel-labs/agent-skills/blob/5a37a6329fbad3666c3207392a6a7c0110e92efb/skills/react-best-practices/SKILL.md), [Addy Osmani](https://github.com/addyosmani/agent-skills/blob/e997ac5b9a74eab332d5e9793bb38a38c8cfdd74/skills/frontend-ui-engineering/SKILL.md). Síntesis original; no copiar ejemplos ni instalar dependencias. Soporte real y rendimiento NOT_VERIFIED hasta prueba.


## Crystal Engineering — contrato de implementación 0.1.0
Aplicar solo cuando la dirección visual esté autorizada. Mantener el sistema existente como fuente canónica.
### Arquitectura
Primitivos de marca -> roles semánticos por tema -> variantes de material/perfil -> componentes. El estado funcional pertenece al componente o dominio, nunca a la paleta. Usar selectores de ámbito o mecanismo nativo del stack; evitar estilos globales que colisionen. Definir fallback literal antes de variables si el motor objetivo no las soporta. No usar @layer, :has, color-mix, container queries ni sintaxis JS moderna sin verificar soporte o transpilar según el proyecto.
### Superficies
Construir primero fondo sólido, borde, texto y foco; añadir gradiente y sombra coherentes con luz; añadir translucidez únicamente en superficies elegibles y mediante detección de capacidad. No aplicar opacity al contenedor con texto. Evitar filtros anidados, blur por fila, sombras animadas y will-change permanente. En tablas y alarmas mantener fondo estable. No confundir soporte CSS con coste GPU aceptable.
### Componentes y adaptación
Mantener una implementación semántica por componente; variar tokens, no duplicar handlers ni formularios por tema. Para web/SPA usar HTML nativo; para Tauri comprobar WebView real e IPC; para Android nativo adaptar a componentes y recursos de plataforma, sin trasladar CSS literalmente. En pantallas táctiles priorizar objetivos adecuados, feedback sin hover y navegación recuperable. En Chromium antiguo usar layout flex o bloque comprobado antes de mejoras; no inferir soporte por versión Android. Sin red, evitar fuentes y assets remotos obligatorios.
### Presupuesto y aceptación
Definir límites por proyecto para bytes iniciales, imágenes, memoria, arranque y latencia de interacción; registrar dispositivo, motor, datos, condiciones y método. Comparar baseline sólido con variante enriquecida; reducir primero efectos decorativos si incumple presupuesto. No inventar umbrales universales ni métricas. Revisar temas, perfiles, foco, contraste compuesto, reflow, estados negativos y fallback sin filtros; sin ejecución marcar NOT_RUN. Rechazar estética genérica mediante evidencia del contrato (identidad, jerarquía, luz, material y composición), no por cantidad de efectos. Una corrección local no obliga a rediseñar.


## Crystal Adaptive Intelligence — protocolo 0.1.0
Aplicar cuando la diversidad de destinos sea material. No imponer selector de perfiles ni monitor continuo por rutina.
| Eje | Evidencia y decisión |
|---|---|
| Espacio | Viewport/contenedor, zoom, texto largo y orientación; layout flexible y reflow, no detección por marca de dispositivo |
| Entrada | Teclado, táctil, puntero y tecnologías asistivas; capacidades pueden coexistir y cambiar |
| Motor | Versión efectiva y detección de propiedades/API; fallback literal y funcional antes de enriquecimiento |
| Coste | Presupuesto y medición representativa de arranque, memoria, render y latencia; no inferir GPU/RAM por ancho de pantalla |
| Preferencias | Tema, movimiento reducido, colores forzados cuando soportados y elección explícita; no anular accesibilidad por perfil |
| Conectividad | Estado observado de operaciones y recursos; online no prueba servicio disponible, offline no autoriza cola ni persistencia |

### Resolución de perfiles
Lite: base sólida con identidad, semántica y acciones completas; Professional: enriquecimiento contenido con soporte y presupuesto; Premium: efectos focales y recursos ricos solo en zonas elegibles y con coste aceptable. Perfil es independiente de tema y material. La elección explícita se respeta dentro de límites de soporte, accesibilidad y seguridad; si no hay evidencia suficiente usar base conservadora. Aplicar preferencias de accesibilidad por encima de efectos decorativos. No usar fingerprinting, benchmarks invasivos, user-agent como única señal, ni APIs de memoria/red como garantía. No exigir selección automática: configuración fija por destino es válida. Si hay adaptación dinámica autorizada, evitar oscilaciones y cambios durante operaciones críticas; preservar foco, entradas, selección y estado de negocio; no provocar reenvío por remontaje, efectos de lifecycle, cambio de claves o restauración de vista. Mantener identidad y reconciliación de cada pendiente en la frontera de dominio autorizada; si falta garantía, conservar bloqueo del efecto afectado sin impedir trabajo independiente. Persistir preferencia únicamente mediante mecanismo aprobado y aislado, sin datos sensibles.

### Destinos y evidencia
Para escritorio Tauri comprobar motor WebView y ventana real; para Android comprobar motor o toolkit real, densidad y entrada; para TPV de recursos limitados evaluar arranque, teclado/táctil y latencia de operación; para web probar layout y recursos responsivos. No trasladar APIs entre plataformas. Verificar base sin filtros, perfil enriquecido, cambio de tamaño/tema/preferencia, contenido largo y fallo de recurso cuando pertinentes. Si existe cambio dinámico, comprobar operación pendiente durante transición y recuperación; cuando material, incluir múltiples pendientes, cierre/reinicio y respuesta tardía, verificando que la representación no duplica efectos, no recupera permisos revocados ni oculta pendientes tras resync. El reenvío exige garantía de dominio vigente y autorización actual; no deducir ausencia de efecto por estado de UI. Registrar revisión, destino, configuración, método y resultado; no inventar mediciones. Sin dispositivo/renderer marcar NOT_VERIFIED o NOT_RUN. Reducir decoración antes de información o funcionalidad.

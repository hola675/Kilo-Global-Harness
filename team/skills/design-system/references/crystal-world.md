# Crystal World — gramática de materiales, iluminación y profundidad
Versión del archivo: 0.3.2 | Última modificación: 2026-12-02

Dirección artística propia, contextual y adaptable; no librería ni marca universal. Preferencia para creación visual autorizada: riqueza cromática, profundidad tangible, superficies pulidas y luminosidad intencional. No aspecto neutro genérico. Preservar el contexto operativo, marca aprobada y accesibilidad. No simular refracción física real si solo es aproximación CSS.

## Jerarquía material
| Nivel lógico | Función | Tratamiento candidato |
|---|---|---|
| L0 Ambiente | Luz y atmósfera de fondo | Campo cromático, gradiente tonal o iluminación suave, no competir con información. |
| L1 Escenario | Organizar el espacio | Planos diferenciados, ritmo, composiciones y fondos con zonas de lectura estables. |
| L2 Estructura | Navegación y regiones | Material estable, bordes y elevación discretos. |
| L3 Superficie | Tarjetas, tablas, formularios | Cristal claro/esmerilado/tintado u opaco; área de texto legible. |
| L4 Interacción | Controles y selección | Relieve, reflejo dirigido, respuesta de foco/press, estado funcional inequívoco. |
| L5 Protagonista | Acción principal, pieza visual o dato prioritario | Mayor contraste/volumen/luz según objetivo; evitar múltiples protagonistas competidores. |

No es z-index, orden de foco ni obligación de seis capas CSS. Simular espesor con borde interno/externo y luces discretas, sombras coherentes con dirección de luz y altura relativa; controlar brillos especulares en bordes y superficies, no sobre texto. Usar sombras con matiz del ambiente cuando aporte naturalidad; no repetir una sombra negra idéntica en todos los planos. Los objetos/íconos tridimensionales comparten perspectiva, dirección de luz, escala y material; iconos funcionales conservan silueta clara, incluso en modo monocromo.

## Perfiles de representación
- Premium: composición rica, color protagonista, materiales translúcidos y detalles de luz cuando soportados; recursos optimizados. No confundir premium con blur generalizado o neón constante.
- Professional: acentos vivos, superficies estables en tablas/formularios, profundidad contenida; ritmo de uso repetido y texto prioritario.
- Lite: identidad mediante geometría, color sRGB, bordes, superficies sólidas y sombras simples; reducir transparencias, animación y coste. No convertirlo en tema gris por defecto. Fallback conserva acciones e información incluso sin filtros.
En cada perfil mantener mismo contrato funcional y semántico, incluida identidad de operaciones pendientes, autoridad, recuperación y acceso efectivo. Un cambio de material, tema o perfil no debe reiniciar efectos ni transformar incertidumbre en confirmación; preferencias accesibles y seguridad prevalecen sobre decoración. Paletas/temas de marca pueden cambiar independientemente. Mantener modo opaco explícito; respetar movimiento reducido, preferencias disponibles y alto contraste/colores forzados cuando pertinente. No depender solo de una media query de transparencia.

## Componentes y verificación
Botón: jerarquía de acción, relieve claro, estado foco/press/disabled/carga; no hacer texto brillante ilegible. Campo: superficie estable, etiqueta, borde/foco/error y ayuda. Tarjeta: contraste de plano sin ocultar contenido. Diálogo: distinguir overlay y contenido; no impedir foco/teclado. Tabla: lectura alineada, fila/selección y encabezado inequívocos, no blur por fila. Navegación: ubicación y activo identificables. Gráficos: leyenda/etiquetas, contraste y redundancia semántica; no confiar en color aislado.
Comprobar sobre fondos extremos representativos, tema y material, recursos limitados y alternativas. Aceptación visual incluye identidad, jerarquía, contraste, ausencia de solapamiento, coherencia de luz, densidad y comportamiento; no prometer fps o consumo sin medir. Uso industrial: estados/alarma, interlocks y autoridad preservados.
Fuentes de criterio: [Josh W. Comeau: sombras](https://www.joshwcomeau.com/css/designing-shadows/) (actualizado 2026-04-27), [MDN backdrop-filter](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Properties/backdrop-filter), [WCAG 2.2](https://www.w3.org/TR/WCAG22/), [DTCG Format 2025.10](https://www.designtokens.org/tr/2025.10/format/) como referencia de interoperabilidad, no requisito. Consulta 2026-11-28. Material original, sin recursos de terceros.

## Mundo de Cristal — dirección artística ampliada
Distinguir Crystal World (universo ilustrativo y narrativo) de Crystal Depth (composición, materiales y componentes funcionales). La referencia del operador es Vecidya: 16 imágenes aportadas y exportación dist.zip de su biblioteca, incluyendo docs/CRYSTAL-WORLD-ART-DIRECTION.md, biblioteca.html y nueve CSS. Adaptación conceptual, no distribución ni copia del código, marca o assets. No se verificó el sitio publicado. Los niveles L0–L5 anteriores son funciones ópticas, no equivalencias numéricas obligatorias con las capas de exportación Vecidya.
- Componer por capas de producción: fondo ambiental L0, escena contextual L1, perspectiva y conexiones L2, superficies CSS/UI L3, contenido funcional HTML/nativo L4 y protagonista ilustrativo L5. Separarlos para adaptar encuadre, tema y densidad; no rasterizar controles, texto, métricas o estados reales.
- Arte: volumen amable, bisel visible, reflejo especular dirigido, sombras de contacto, luz ambiental fría y acento cálido cuando convenga, perspectiva consistente, rutas luminosas y objetos narrativos vinculados a la tarea. Combinar cristal, cerámica esmaltada, metal pulido y materiales naturales; evitar collage de estilos inconexos, halo excesivo y blur como única señal de profundidad.
- Material por función: Focal para comunicación y protagonista; Quiet para navegación y controles de baja carga; Solid Readable para datos, tablas, formularios, alertas y lectura. Independientes de Premium/Professional/Lite y tema claro/oscuro. No convertir una licencia o acabado en permiso funcional.
- Contrato de escena: objetivo, protagonista, espacio negativo para texto real, dirección de luz, cámara/perspectiva, material, paleta de marca, escala, recorte por viewport, fallback y presupuesto. En páginas públicas narrar el servicio; en ERP/TPV priorizar lectura y acciones; en OT preservar alarmas y autoridad. En editor de terceros limitar identidad del anfitrión al marco, preservar marca del contenido.
- Assets aislados: transparencia alfa real para objetos reutilizables no destinados a fondo; fondos opacos permitidos. Revisar esquinas/exterior, contornos sobre claro/oscuro, halos, recorte, dimensiones, peso, licencia y original reversible. No asumir alfa por extensión WebP. Excepciones justificadas por función (fotografía, panel ilustrativo completo). Mascotas/logos existentes requieren fidelidad y aprobación para cambios; no propagar Vico ni colores Vecidya a otras marcas.
- Motion: respuesta inmediata, entrada breve, continuidad y ambiente opcional; animar transform/opacity cuando apropiado y medir coste real. Contenido visible sin JS, sin movimiento o ante fallo de observador; reducir/detener movimiento según preferencias y criterio aplicable. Nunca retrasar cobro, alarma ni recuperación. No importar CSS de laboratorio como producción.
- Evidencia: comparar referencia y salida real en estados, temas, tamaños y dispositivos pertinentes; comprobar alfa, contraste compuesto, foco, reflow, funcionalidad, fallback y coste por separado. Sin renderer no certificar acabado. No exigir generación de assets si no existe herramienta autorizada.


## Crystal World 2.0 — protocolo reproducible claro/oscuro (29-11-2026)

### Procedencia y límites de referencia
El operador aporta dos capturas de página completa: «Cristal World Oscuro(1).png» y «Cristal World Claro(1).png», ambas 131 × 2048 px (miniaturas reducidas). Son referencias conceptuales visuales, no baselines píxel a píxel ni evidencia de que se implementaron componentes. Observables a nivel macro: navegación lateral, cabecera hero con personaje volumétrico y CTA cálido, tarjetas cromáticas diferenciadas, catálogo extenso de iconos/escenas, áreas de recursos y paneles demostrativos; la variante oscura utiliza azul marino profundo y acentos eléctricos, y la clara tonos hielo/azul pálido con acentos cálidos. El texto y los contrastes finos no son certificables por la escala. Los recursos identificables pertenecen a su contexto; no redistribuirlos ni propagar marca.

### Contrato de dirección visual para un producto
Registrar en el contrato de diseño ya existente (no abrir archivos por pantalla):
- **Identidad:** nombre/producto, tarea primaria, personalidad, audiencia, restricciones y tema/ marca aprobados.
- **Narrativa:** qué representa el protagonista (no personaje obligatorio), rol de la escena, una acción principal inequívoca, lugar reservado a texto editable.
- **Composición:** grilla/ritmo, densidad y ubicación de navegación, columnas y zonas, orden de lectura, reflow, encuadre y recorte intencional de assets; la ilustración nunca tapa controles.
- **Luz y volumen:** fuente principal con dirección consistente, luz ambiental y acento, contacto con planos, bordes y reflejos moderados; separar detalle pictórico de legibilidad.
- **Tokens:** color semántico por tema, tipografía por rol, superficie, borde, elevación, foco y estados; contrastar pares compuestos y no declarar ratio por paleta aislada.
- **Assets:** finalidad, procedencia/licencia, formatos y dimensiones reales, alfa cuando procede, variantes responsivas, tamaño presupuestado, texto alternativo y fallback.
- **Entorno:** navegador/WebView y versión objetivo, capacidad de filtros, GPU/memoria, red y dispositivo; estrategia Premium/Professional/Lite sin diferenciar permisos ni función.
- **Aceptación:** evidencia de estado real, tema, perfil, viewport, teclado, foco, errores, ausencia de overflow, performance/recursos medidos o NOT_VERIFIED.

### Arquitectura adaptable de páginas
- **Portada narrativa:** un foco por escena (hero tridimensional, título y CTA legibles); construir espacio negativo antes de posicionar ilustración. La pieza puede ser original, fotografía autorizada u otra forma expresiva si la marca no requiere mascota.
- **Biblioteca/catálogo:** mosaico de piezas con categorías y búsqueda reales cuando existan; mantener iconografía sistemática, escala/previsualización homogénea, etiquetas textuales, orientación y estados; no simular filtros funcionales.
- **Panel técnico/datos:** reservar superficies Solid Readable para cifras, configuración, formularios, tablas y log; el acento luminoso indica jerarquía, no sustituye error/alarma.
- **Bloques mixtos:** separar capa decorativa y contenido semántico interactivo; usar profundidad focal en zonas de descubrimiento y profundidad quiet en tareas repetidas.
- **Responsive:** decidir layout por ancho disponible y contenido, no encoger escritorio; navegación, hero y mosaico deben reordenarse sin esconder funciones esenciales. Comprobar viewport, zoom, orientación y texto ampliado.

### Reglas concretas de material / interacción
1. **Focal:** hero, ilustración protagonista o recurso marketing; bisel, luz y volumen autorizados; no ubicar texto operativo sobre highlights impredecibles.
2. **Quiet:** navegación y cards de exploración; borde/reflejo controlados y fondo estable; no usar transparencia sin contraste medido.
3. **Solid Readable:** controles de entrada, números, alertas, tablas y operaciones críticas; capa sólida para que ningún asset o fondo cambiante altere legibilidad.
4. **Botones:** primario único por contexto decisorio, secundarios discretos, estados hover/focus-visible/pressed/disabled/loading distinguibles por más que color; feedback y foco operativos con efectos apagados.
5. **Tipografía:** display expresiva y texto de trabajo legible, escalas mediante roles y espaciado consistente; no incrustar información editable en imagen; preservar tildes/ñ y cifras tabulares donde proceda.
6. **Iconos:** 3D para narrativa/categoría cuando útil, símbolo plano reconocible para acciones de alta frecuencia; no convertir elementos rasterizados en falsos botones.
7. **Animación:** microrespuesta de estado primero, ambientación opcional después; no depender de entrada animada para revelar contenido, no bloquear CTA/alarma, reducir movimiento y probar sin filtros.

### Matriz mínima de aceptación para Lumen / Veritas
| Dimensión | Muestras / condición | Criterio observable |
|---|---|---|
| Temas | claro y oscuro | Misma identidad y semántica, texto y foco sobre fondos compuestos legibles; no inversión automática de imagen |
| Perfiles | Premium, Professional, Lite | Misma información/operaciones; diferencia real de material/coste y fallback sólido |
| Pantallas | anchos representativos del destino, zoom/reflow | Sin corte de controles, superposición o dependencia exclusiva de hover |
| Interacción | teclado, táctil si aplica, estados negativos | Acciones y foco alcanzables; errores y resultado incierto expresados sin fingir éxito |
| Material | hero, Quiet y Solid Readable | Luz y perspectiva coherentes; contenido funcional no compite con brillos |
| Assets | sobre oscuro y claro | Sin halos/recortes defectuosos; alfa comprobada cuando es requisito; licencia y alternativa |
| Accesibilidad | criterio WCAG aplicable y plataforma | Medición de contraste efectivo, foco visible, movimiento reducido, semántica; no aprobación por screenshot |
| Rendimiento | dispositivos/perfiles objetivo | Recursos y efectos medidos cuando posible; NOT_VERIFIED si no hay renderer/telemetría |

**Puerta de revisión:** un bloqueo funcional, semántico, de seguridad o accesibilidad material no se compensa con acabado artístico. Lumen construye dentro del contrato; Veritas inspecciona el objeto estable independientemente, sin modificarlo. Registrar evidencia, fallos, supuestos, límites y NOT_RUN; no atribuir conformidad a este documento. No instalar nuevas dependencias, motores 3D o recursos externos por defecto.

## Crystal Components y Crystal Motion — implementación contextual
Reutilizar primitives existentes. Definir por componente anatomía, roles semánticos, estados alcanzables, teclado, densidad y fallback. Botones: etiqueta real y foco; tarjetas: no convertir toda superficie en control si contiene acciones anidadas; navegación: activo semántico y retorno; formularios: etiqueta persistente y error asociado; tablas: encabezados, cifras alineadas y selección distinguible. Separar tema, material y estado sin clonar lógica. Motion: tokens de duración y easing por función, respuesta inmediata para acción, transición breve para continuidad, ambientación opcional; cancelar movimiento decorativo con prefers-reduced-motion y mantener estado final visible. Medir en destino si material; sin evidencia NOT_VERIFIED. No añadir motor ni dependencia por defecto.

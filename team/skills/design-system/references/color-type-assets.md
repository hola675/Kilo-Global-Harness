# Color expresivo, tipografía y dirección de assets
Versión del archivo: 0.2.0 | Última modificación: 2026-11-29

Referencia original de design-system para UI nueva o evolución autorizada. El color debe aportar identidad, orientación y emoción sin competir con la tarea. No asignar significado cultural universal a un tono.

## Construir paleta
1. Identificar color de marca aprobado, personalidad y función; si no existe, proponer familias cromáticas y elegir por contexto. Definir dominante, soporte, acento protagonista, superficies y texto, tonos de estado independientes.
2. Explorar armonía análoga (tonos cercanos), complementaria (contraste de matiz), complementaria dividida (contraste con mayor variedad), triádica (tres familias) o monocromática con acento de marca si apropiada. No usar pesos fijos como regla; la proporción depende de tarea y composición. Controlar luminosidad/croma, no solo matiz. Reservar saturación máxima para elementos relevantes. Neutros tintados pueden sostener lectura sin apagar identidad.
3. Diseñar rampas de valores para superficies, borde, texto, foco y estados; separar primitivos, semánticos y tokens de componente. OKLCH permite manipular luminosidad/croma/matiz de forma útil, pero L no prueba contraste WCAG ni garantiza gamut; verificar colores efectivos en sRGB y soporte. color-mix/gradientes opcionales, fallback explícito y seguro; no confiar en valores modernos en WebView antiguo.
4. Verificar pares reales sobre fondo compuesto, incluidas imágenes, brillos y transparencias. Para WCAG 2.2 AA web: texto normal 4.5:1, grande 3:1, elementos no textuales relevantes 3:1 con excepciones aplicables. No comunicar estado solo con color; incorporar texto/icono/forma y semántica. Si no se logra contraste estable, usar superficie opaca o cambiar color de texto. No convertir una muestra de paleta en certificado.
5. Separar tema claro/oscuro de material. Evitar blancos/grises genéricos por defecto, negros aplastados, acentos múltiples sin jerarquía, texto fino sobre reflejos, gradiente en texto esencial, neón difuso sin bordes y colores de alerta reutilizados como decoración confundible.

### Paletas de exploración propias (no tokens aprobados)
| Familia | Base profunda | Dominante | Acento | Luz | Superficie clara |
|---|---|---|---|---|---|
| Ocean Crystal | #071B38 | #087DDD | #00CFE8 | #A8F5FF | #F2FBFF |
| Aurora Crystal | #21113D | #803AF5 | #E74BD5 | #FFB3E8 | #FFF2FC |
| Emerald Crystal | #082E32 | #008B75 | #36DFA0 | #B8FFCE | #F0FFF8 |
| Solar Crystal | #481D12 | #E65B20 | #FFB52E | #FFE09B | #FFF6E6 |
| Sapphire Crystal | #101E48 | #435AF5 | #8575FF | #BBCBFF | #F2F4FF |
| Coral Crystal | #401A31 | #D52F71 | #FF746B | #FFBEB2 | #FFF3EF |
Son muestras ilustrativas, no pares de foreground/background verificados. No usar automáticamente como colores semánticos o de marca. Adaptar saturación y luminosidad, comprobar contraste y gamut según destino. Lite puede conservar acentos sólidos y bordes, sin translucidez.

## Tipografía
Seleccionar familia de display con carácter y familia de lectura/interfaz compatible con marca (pueden ser la misma); usar pocas familias/pesos justificados, no imponer una fuente. Establecer escala por función: títulos, subtítulos, texto, etiquetas, ayudas y cifras; ritmo de línea, anchura, peso, espaciado, alineación y densidad. Títulos pueden usar acento o tratamiento luminoso si legibles; texto esencial sólido y estable, color semántico de texto primario/secundario, no grises de bajo contraste. Usar cifras tabulares cuando comparación numérica lo necesite y fuente lo soporte. Verificar español con tildes/ñ, otros idiomas, texto largo y zoom. Font-display y fallback adecuados a carga/estabilidad; licencia de fuente y derecho de redistribución exactos, no descargar o empaquetar por defecto. Usar fuentes disponibles/autorizadas, no archivos de fuentes de terceros sin permiso.

## Assets, iconos, iluminación y composición
Definir familia de recursos con propósito: hero/ilustración, fondo, objeto de cristal, icono, fotografía, patrón y gráfico. Mantener perspectiva, dirección de luz, escala, temperatura cromática y nivel de detalle coherentes. Reservar objetos hero y reflejos fuertes para zonas de protagonismo; no recargar datos, formularios o tablas con imágenes decorativas. Para iconos funcionales priorizar reconocimiento, contraste y consistencia de trazo; variante volumétrica decorativa no sustituye símbolo funcional. Recursos originales o autorizados con licencia/procedencia, tamaño y formato adecuados; comprobar transparencia real si necesaria, bordes y legibilidad en fondos claro/oscuro. No usar texto incrustado como sustituto de texto accesible, ni copiar assets de referencia. Aplicar alternativa de formato, texto alternativo según función y presupuesto de carga; no generar/descargar recursos en ausencia de capacidad autorizada. Entregar brief de asset cuando falte herramienta, no fingir archivo producido.

Fuentes de criterio consultadas 2026-11-28: [MDN color](https://developer.mozilla.org/en-US/docs/Web/CSS/Guides/Colors/Using_color_wisely), [OKLCH](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Values/color_value/oklch), [color-mix](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Values/color_value/color-mix), [web.dev tipografía](https://web.dev/learn/design/typography), [imágenes responsivas](https://web.dev/learn/images/responsive-images), [WCAG 2.2](https://www.w3.org/TR/WCAG22/). Principios y paletas propios; no se incluyen fuentes tipográficas, imágenes o código de terceros.

## Crystal Color y Crystal Typography — aplicación
Para cada tema definir roles canvas, surface, text, muted, accent, on-accent, border, focus y estados semánticos; resolver pares de contraste efectivos antes de aprobar. Mantener acento cálido/frío según marca, no imponer azul-naranja. En claro usar fondos tintados y texto profundo; en oscuro superficies escalonadas y texto luminoso estable. No invertir imágenes automáticamente. Para tipografía definir display, heading, body, label, caption y numeric; elegir pesos y altura de línea según lectura y densidad, probar texto largo, zoom y fallback. Los valores concretos pertenecen al proyecto, no al Harness.
## Crystal Assets — entrega
Registrar por recurso identificador, propósito, origen/licencia, dimensiones, formato, alfa requerida, variantes, presupuesto y alternativa. Para familia 3D fijar cámara, luz, material y escala comunes; iconos de acción conservan símbolo reconocible sin volumen. Verificar sobre ambos temas y no afirmar generación sin archivo real.


## Crystal Asset Intelligence — producción y aceptación 0.1.0
Activar solo para recursos necesarios dentro del encargo. Reutilizar inventario canónico antes de producir. No confundir ilustración de referencia con archivo autorizado.

| Familia | Entregable preferente según destino | Control específico |
|---|---|---|
| Marca/logotipo | Maestro vectorial editable cuando viable, variantes monocromas y raster necesarias | Silueta, área de reserva, tamaño mínimo, derechos y texto exacto |
| Icono funcional | SVG seguro o recurso nativo, símbolo consistente | Reconocimiento a tamaño real, nombre accesible, estado y contraste |
| Icono 3D/objeto | Raster con alfa real si se superpone; fuente editable si disponible | Cámara, escala, bisel, luz, contacto, bordes y lectura en ambos temas |
| Personaje/escena | Maestro y recortes por composición | Continuidad de rasgos, proporción, perspectiva, espacio para texto editable |
| Fondo/patrón | Recurso adaptable o geometría CSS/SVG compatible | Recorte, repetición, contraste del contenido y coste |
| Fotografía | Original autorizado y derivados responsivos | Derechos, fidelidad, encuadre y ausencia de afirmaciones engañosas |

### Flujo de producción
1. Inventariar recursos existentes y brecha; decidir reutilizar, dibujar, generar o adquirir con autorización. Definir brief por familia: significado, silueta, composición, cámara, luz, materiales, paleta, fondo, relación de aspecto, tamaños destino y exclusiones.
2. Descubrir capacidad real y permiso por Code conforme a design-intelligence E. No inventar herramienta ni eludir deny. Si falta capacidad, entregar brief y alternativa existente; marcar generación BLOCKED o NOT_RUN según corresponda.
3. Inspeccionar archivo producido: formato real, dimensiones, peso, canal alfa cuando requerido, integridad, procedencia y derechos conocidos. No asumir licencia por proveedor ni certificar ausencia de similitud marcaria. No enviar secretos, datos personales ni recursos restringidos a generadores externos.
4. Separar maestro y derivados solo si aporta valor. Elegir SVG para geometría, PNG para alfa compatible, WebP/AVIF cuando soporte efectivo y presupuesto lo justifiquen; JPEG para fotografía opaca cuando adecuado. No convertir raster en supuesto vector editable. No introducir herramientas de conversión sin autorización. Para SVG externo revisar scripts, eventos, referencias remotas y contenido activo antes de integrar; no incrustar markup no confiable.
5. Integrar mediante rutas reales, dimensiones reservadas, variantes responsivas, alternativa textual y fallback. Mantener texto, botones y estados como UI semántica. Evitar cargar todos los derivados; conservar funcionamiento offline cuando requerido.
6. Verificar sobre fondos claro/oscuro y tamaños destino: halos, recorte, nitidez, consistencia de familia, contraste compuesto, carga y coste. Registrar evidencia por criterio; sin renderer o medición, NOT_VERIFIED.

### Registro mínimo reutilizable
Usar inventario existente, no crear un sistema paralelo: id, rol, ruta real, origen, licencia/estado de derechos, maestro/derivado, formato, dimensiones, bytes, alfa requerida/observada, variante, alternativa, revisión y evidencia. Hash si contrato de integridad lo exige. Estados de producción: PLANNED, BLOCKED, PRODUCED, VERIFIED; aceptación independiente separada. No declarar VERIFIED sin inspección pertinente. No conservar descartes pesados en distribución ni eliminar originales compartidos sin autorización.

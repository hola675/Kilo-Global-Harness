# Evidencia visual, comparación y gravedad
Versión del archivo: 0.2.2 | Última modificación: 2026-12-02

Referencia de visual-ui-review. Las capturas son evidencia de representación en condiciones concretas; no de interacción, autorización, accesibilidad completa ni rendimiento.

## Seleccionar muestra y método
Identificar revisión, referencia y aprobación, ruta/componente, viewport/DPR, zoom, plataforma/motor, fuentes cargadas, tema/material, datos e idioma, estado de interacción. Usar datos ficticios o autorizados, excluir secretos e información privada de capturas y no publicar sin autorización. Seleccionar tamaños según objetivo y puntos de cambio, estados relevantes y casos extremos representativos.

| Método | Demuestra | No demuestra por sí solo |
|---|---|---|
| Código/tokens | Implementación declarada y riesgos | Render ni interacción efectiva |
| Captura contextual | Apariencia y defectos visibles del estado | Teclado, anuncios, reglas de negocio |
| DOM/estilos medidos | Geometría y propiedades en entorno observado | Experiencia completa o conformidad integral |
| Interacción autorizada | Resultado de recorrido probado | Todos los recorridos y plataformas |
| Comparación de imágenes | Diferencia respecto a referencia comparable | Que referencia o resultado sean correctos |
| Medición de rendimiento | Métrica y escenario registrados | Otros equipos/cargas sin prueba |

Para visual regression estabilizar datos, fuentes, animaciones y estado de forma controlada sin ocultar defecto; registrar motor/plataforma y resolver diferencias legítimas. Umbrales de diferencia solo justificados por ruido observado y oráculo; no ampliar tolerancia o reemplazar baseline sin aceptación. Probar una muestra válida y una defectuosa conocida bajo el mismo criterio, oráculo y condiciones materiales comparables antes de confiar en detección de defecto material; el fallo debe corresponder al defecto previsto, no a fixture, fuente o motor distintos. Si no se acredita sensibilidad, delimitar comparación y no declarar PASS completo de criterio que la exige. Usar Playwright, herramientas de diseño o inspector solo si expuestos y autorizados; no instalar ni enviar datos a un MCP por comodidad.

## Rúbrica visual original
| Dimensión | Qué observar |
|---|---|
| Composición | Jerarquía, alineación, espaciado, ritmo y puntos de atención según tarea. |
| Identidad | Paleta, tipografía, escala, componentes y recursos coherentes con marca aprobada. |
| Material | Espesor, luz, sombras, reflejos y separación de planos; no brillo sobre contenido esencial. |
| Lectura | Contraste efectivo, tamaño/longitud, números, etiquetas y contenido realista. |
| Adaptación | Reflow, contenido largo, tamaño táctil, zoom, tema, variantes y fallback. |
| Estados | Activo, selección, foco, hover, error, carga o deshabilitado donde correspondan; significado inequívoco. |
| Assets | Bordes, proporción, nitidez, perspectiva y procedencia; no evaluar licencia por apariencia. |

Gravedad: bloqueante si impide tarea crítica o causa riesgo material comprobado; alta si barrera material importante sin alternativa adecuada; media si degrada uso, identidad aprobada o mantenibilidad con alternativa; baja para acabado local; recomendación para preferencia no contractual. Ajustar según contexto y frecuencia. Un hallazgo hipotético no es FAIL funcional. Ejemplo propio: tarjeta cristal con texto claro sobre reflejo claro es riesgo si solo hay diseño, defecto de contraste si medición efectiva incumple criterio aplicable; verificar fondo opaco o cambio de texto, no eliminar toda identidad cromática.

Fuentes consultadas 2026-11-28: [Playwright visual comparisons](https://playwright.dev/docs/test-snapshots), [Playwright best practices](https://playwright.dev/docs/best-practices), [Nielsen heurísticas](https://www.nngroup.com/articles/ten-usability-heuristics/) revisadas 2024-01-30, [WAI Easy Checks](https://www.w3.org/WAI/test-evaluate/preliminary/), [WCAG 2.2](https://www.w3.org/TR/WCAG22/). Heurísticas no son norma ni evidencia de usuario. Rúbrica y ejemplo propios.


## Crystal Quality Intelligence — protocolo 0.1.0
Aplicar únicamente dimensiones pertinentes al contrato aprobado. No exigir estética Crystal World a marca ajena ni penalizar superficies sólidas funcionales.

| ID | Dimensión | Señal de defecto a contrastar | Evidencia mínima |
|---|---|---|---|
| CQ01 | Identidad | Plantilla indiferenciada, acentos sin jerarquía o marca inconsistente | Brief y render contextual |
| CQ02 | Composición | Protagonistas competidores, ritmo roto, solapamiento o espacio negativo insuficiente | Captura representativa y geometría si necesaria |
| CQ03 | Color y lectura | Reflejo sobre texto, estados confundibles, contraste insuficiente | Pares compuestos medidos y estados |
| CQ04 | Tipografía | Jerarquía ambigua, truncado, cifras difíciles de comparar | Render con contenido realista, zoom y fuente efectiva |
| CQ05 | Material y luz | Sombras contradictorias, halo excesivo, blur indiscriminado, falta de separación | Render por tema/material pertinente |
| CQ06 | Assets | Perspectiva incongruente, recorte, halo alfa, icono irreconocible | Recurso real y composición en fondos pertinentes; procedencia aparte |
| CQ07 | Interacción | Foco oculto, estado incierto presentado como éxito, duplicación de efecto | Recorrido autorizado y evidencia de estado/efecto |
| CQ08 | Adaptación | Controles cortados, dependencia de hover, pérdida de función en Lite | Viewports, entrada y fallback representativos |
| CQ09 | Motion y coste | Animación que bloquea tarea, movimiento no reducible, efectos fuera de presupuesto | Interacción, preferencias y medición en entorno objetivo |

### Decisión y corrección
Registrar por criterio: revisión exacta, aplicabilidad, contrato, entorno, evidencia, observado, esperado, impacto, gravedad y estado PASS/FAIL/NOT_VERIFIED/NOT_RUN/BLOCKED o N/A justificado. Riesgo inferido no es defecto observado; recomendación estética no es FAIL sin contrato. No agregar puntuaciones para compensar fallos. Fallo material funcional, seguridad o accesibilidad bloquea aceptación; fallo material visual contractual bloquea aceptación visual. Criterio obligatorio sin evidencia impide declarar aceptación completa. Code resuelve discrepancias y asigna corrección mínima; Veritas revalida delta y regresiones pertinentes sin alterar objeto, pruebas ni baseline; fijar criterios, referencia y condiciones además del objeto, comprobar identidad nativa y ausencia de autoría de ese delta cuando se exija independencia. Para CQ07/CQ08, si material, observar pendientes por identidad, transición de perfil, reanudación, conciliación y ausencia de efectos duplicados; captura no acredita estas garantías. Si falta capacidad independiente, mantener puerta afectada pendiente o BLOCKED, sin sustituir por autoinspección. No crear capturas ficticias ni exigir herramientas nuevas.

### Aplicación de Crystal Premium Finish a CQ01–CQ09
Sin crear rúbrica paralela ni nuevo caso: si la dirección Premium está aprobada, contrastar el contrato óptico de crystal-world con render representativo. CQ01/CQ02: firma propia, jerarquía, aire y ritmo, no plantilla indiferenciada. CQ03/CQ04: texto estable sobre composición real, contraste de estados, lectura y cifras sin reflejos superpuestos. CQ05: continuidad de arista/bisel, espesor aparente, dirección de luz, sombra de contacto y elevación, tintes y transparencia controlados; distinguir cristal trabajado de rectángulo con blur. CQ06: recursos nítidos, silueta, alfa y escala real; procedencia por evidencia aparte. CQ07/CQ08: foco, área activa y tareas preservadas durante transiciones y perfiles; mismo contenido/autoridad, alternativa sólida y legible. CQ09: observar respuesta inmediata, continuidad, interrupción, reducción y estado final; medir recursos y latencia cuando material. Comparar muestras con mismo contrato, tema/estado y entorno identificados; no declarar calidad óptica, fluidez o coste por inspección estática. No penalizar superficies Solid Readable ni preferencias accesibles; un resultado pobre no se compensa acumulando filtros. Mantener criterios y oráculos fijados, revisión independiente y no mutación del objeto.

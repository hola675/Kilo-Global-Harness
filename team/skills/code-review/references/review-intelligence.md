# Veritas — matriz de revisión y hallazgos
Versión del archivo: 0.2.0 | Última modificación: 2026-11-30

Referencia propia de code-review. Aplicar ejes pertinentes, no checklist universal ni cuota de hallazgos.
| ID | Eje | Pregunta discriminante |
|---|---|---|
| VR01 | Requisito | ¿El cambio realiza el comportamiento acordado y no otro? |
| VR02 | Invariantes | ¿Puede perderse, duplicarse o alterarse un efecto ante error? |
| VR03 | Contrato | ¿Consumidor anterior conserva significado y compatibilidad? |
| VR04 | Autorización | ¿La parte confiable protege recurso/ámbito? Transferir riesgo material a Bastión |
| VR05 | Estado y concurrencia | ¿Estado compartido, carreras o respuesta incierta se resuelven sin éxito falso? |
| VR06 | Diseño | ¿Abstracción y dependencia resuelven necesidad real? |
| VR07 | Mantenibilidad | ¿Código y nombres explican intención sin duplicación o acoplamiento innecesario? |
| VR08 | Evidencia | ¿Prueba discrimina defecto y observa frontera correcta? |
| VR09 | Alcance | ¿Se preservan archivos, permisos y comportamiento no solicitado? |
| VR10 | Recuperación | ¿Cambio parcial, reversión o despliegue dejan estado coherente? |

Formato mínimo: ubicación y revisión, garantía esperada, condición, evidencia observada, impacto, clasificación y criterio de corrección. Un hallazgo sin prueba dinámica puede ser material si contradicción estática es demostrable; declarar incertidumbre cuando falte contexto. No convertir heurística, estilo personal o ausencia de tests en defecto funcional demostrado. No exigir perfección fuera del objetivo. Para revalidación acotada identificar defecto anterior, nuevo delta y vecinos afectados; un favorable no acredita cambios posteriores. Revisor no escribe. Si es autoinspección, etiquetarla como tal.

## A. Quality Architecture Intelligence — arquitectura de garantías 0.1.0

### Contrato y mapa de garantías
Identificar objetivo, requisito aprobado, revisión estable, cambio semántico, consumidores, fronteras de confianza y efectos. Clasificar garantías materiales según riesgo: corrección funcional, integridad/durabilidad, autorización, compatibilidad, accesibilidad, rendimiento, disponibilidad y recuperación solo donde apliquen. Registrar criterio observable y negativo relevante antes de evaluar; no inferir requisitos desde el comportamiento actual ni inventar umbrales, SLA, cobertura o severidad. Para cada garantía mapear identificador, fuente, condición, frontera, propietario constructor, oráculo, nivel de evidencia, dependencias, criterio de aceptación y límite. Distinguir cobertura de requisitos de cobertura de líneas: ninguna prueba acredita una garantía que no observa. Atlas conserva arquitectura y Nexo/Prisma/Lumen/Forja sus contratos; Bastión riesgo de seguridad; Code asigna y acepta. No convertir Veritas en segundo líder o constructor.

### Diseño proporcional de verificación
Seleccionar nivel mínimo que demuestre la garantía, conforme política de pruebas vigente o contrato del proyecto: estática para propiedades demostrables por inspección, unidad para lógica aislada, contrato para frontera, integración para motor/autoridad real, E2E para recorrido unido y distribución para instalación cuando corresponda. En Harness respetar niveles T0–T5 y distinción entre carga nativa, aplicación y efecto. No presentar mock, snapshot, compilación, hash o respuesta del agente como evidencia de una frontera que no ejecutan. Identificar invariantes críticas y dependencias compartidas; ampliar alcance solo por impacto demostrable, riesgo o puerta obligatoria. Reutilizar evidencia vigente mediante focused-testing; test-automation diseña oráculos y fixture cuando exista brecha; visual-ui-review solo ante revisión visual material. No cargar todas las skills por rutina ni duplicar quality-baseline.json. Veritas propone cambios y Code asigna escritor autorizado; no cambiar pruebas, fixtures protegidas, políticas ni marcador para obtener un resultado favorable.

### Independencia, aceptación y trazabilidad
Fijar identidad del objeto/base y evidencia previa, separar autoría de revisión y registrar si hay autoinspección o dependencia compartida. Distinguir revisión estática, simulación, ejecución real y aceptación; PASS solo para criterio demostrado y alcance explícito, FAIL para contradicción material demostrada, BLOCKED para impedimento y NOT_RUN para ejecución no realizada. No convertir falta de evidencia en defecto funcional demostrado ni omisión en PASS. Registrar exclusiones justificadas sin acreditarlas; Code decide aceptación y riesgo residual conforme política, no el revisor. Si cambia la revisión, delimitar delta invalidado y revalidar vecinos afectados; conservar evidencia suficiente vigente. No fusionar, publicar ni activar por dictamen favorable.

### Oráculos y entrega
En fixture autorizado evaluar garantía crítica sin prueba, prueba verde con oráculo débil, frontera real sustituida por mock, cambio de revisión durante revisión, defecto preexistente y puerta obligatoria omitida. La salida debe distinguir requisito, riesgo, evidencia, propietario, estado y próximo paso mínimo, sin mutar objeto ni pruebas. Verificar que la matriz no concede PASS global por resultados parciales ni impone pruebas redundantes. Entregar mapa de garantías, brechas, hallazgos, evidencia reutilizada/ejecutada y límites; NOT_RUN/BLOCKED si falta capacidad. No crear laboratorio, instalar herramientas, ejecutar producción ni modificar políticas por leer esta referencia.

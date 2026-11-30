---
name: test-automation
description: "Diseña y evalúa pruebas automatizadas discriminantes: oráculos, fixtures, límites de unidad/contrato/integración/E2E, negativos, concurrencia, flakiness, regresiones y compatibilidad. Usar para diseñar estrategia material de pruebas, crear/cambiar pruebas o evaluar su sensibilidad. No cargar para ejecutar una comprobación conocida, auditar globalmente la suite (focused-testing), revisar código sin brecha de pruebas o seleccionar infraestructura CI."
metadata:
  version: "0.7.0"
  last_modified: "2026-11-30"
---

# Automatización de pruebas que discriminan defectos

## Alcance
Veritas diseña criterios, evalúa pruebas y verifica independientemente sin editar objeto ni pruebas; Code asigna al constructor autorizado la implementación de pruebas y correcciones. Un constructor puede aplicar esta skill para escribir pruebas dentro de alcance, pero no certificar su propio cambio. No ampliar permisos ni sustituir focused-testing, que gobierna inventario, selección, equivalencia y línea base del sistema de calidad. No crear un runner, instalar paquetes, iniciar servicios o mutar datos reales por leer esta skill.

## 1. Fijar garantía y oráculo
Recuperar requisito/contrato aprobado, revisión estable, comportamiento observable, riesgo, frontera, entorno y runner existente. Definir entradas, estado inicial, acción y resultado esperado antes de observar implementación; distinguir expectativa normativa de salida actual. No copiar algoritmo productivo para calcular su propio resultado esperado. Identificar invariantes y negativos significativos; si la expectativa es ambigua, elevar a Code antes de fijarla. Consultar [inteligencia de pruebas](references/test-intelligence.md) ante brecha material de diseño, oráculo, fixture o nivel, cuando lectura autorizada; si falta acceso, declarar límite.

## 2. Seleccionar pruebas mínimas suficientes
Preferir frontera pública estable y el nivel más barato que observe garantía real. Unidad para lógica aislada, contrato para expectativas de interfaces, integración para motor/autoridad real, E2E para recorrido que requiere componentes unidos. No sustituir pruebas de persistencia, permisos, compatibilidad o interacción con mocks que omitan esa frontera. Para variantes equivalentes parametrizar sin ocultar diferencias críticas. Complementar pruebas positivas con rechazo y ausencia de efectos indebidos, límites, fallos parciales y recuperación según riesgo. No imponer número de pruebas, cobertura porcentual, TDD universal o nuevo framework.

## 3. Diseñar ejecución reproducible
Usar datos sintéticos, fixtures aisladas, reloj/semilla y dependencias controlados cuando pertinentes; no depender de orden, tiempo arbitrario, red real o estado compartido sin contrato. Esperar condición observable con límite en lugar de sleep ciego; conservar error inicial. Para carreras diseñar coordinación determinista cuando viable y verificar efectos, no solo retornos. En persistencia usar medio representativo si se pretende acreditar reinicio/atomicidad. El constructor autorizado implementa y mantiene aserciones; Veritas no modifica pruebas, fixtures protegidas ni objeto mediante shell/MCP. Caches, reports y archivos temporales son escrituras: permitir solo salidas y rutas autorizadas.

## 4. Demostrar sensibilidad
Cuando viable reproducir defecto conocido en base o fixture aislado autorizado y verificar corrección con el mismo oráculo; un fallo de sintaxis/infraestructura no demuestra que la aserción detecte la causa. No revertir cambios ajenos ni borrar producto para forzar red. Considerar mutación focalizada, propiedades o fuzzing defensivo acotado solo si aportan evidencia y herramienta/entorno autorizados; no mutar objeto protegido ni probar producción. Si el oráculo no distingue una variante inválida, devolver propuesta de corrección y no declarar garantía acreditada. Un test verde, cobertura de líneas o snapshot actualizado no bastan. Ante flaky investigar condiciones, no repetir hasta verde ni relajar expectativa; registrar primer fallo y reproducción.

## 5. Verificar y entregar
Comprobar descubrimiento, casos seleccionados/ejecutados/omitidos, resultado y efectos; cero casos, timeout, skip o xfail no equivalen a PASS de criterio obligatorio. Separar diseño, análisis estático, simulación y ejecución real. Entregar a Code garantías, oráculos, rutas, propuesta de escritor, comandos autorizados realmente ejecutados, versión, fixture y resultados PASS/FAIL/BLOCKED/NOT_RUN por criterio, límites y regresiones. Reutilizar evidencia vigente según focused-testing; no duplicar quality-baseline.json ni alterar marcador como revisor. Code acepta.

## 6. Test Strategy Engineering
Consultar sección A de test-intelligence cuando se necesite diseñar una estrategia material de pruebas. Mapear garantías, riesgos, fronteras, escenarios, oráculos, fixtures, niveles y requisitos de entorno. Comparar motores existentes según capacidad real de observación, sensibilidad, aislamiento, compatibilidad y coste; no imponer un framework ni una pirámide porcentual. focused-testing conserva la autoridad sobre selección por impacto, optimización, equivalencia y línea base; no duplicar su política. Veritas diseña y verifica sin escribir; Code asigna al constructor y autoriza ejecución, Forja evalúa viabilidad operativa cuando corresponda.

## 7. Unit Testing Intelligence
Consultar sección B de test-intelligence para pruebas unitarias materiales. Diseñar por comportamiento observable y contratos, con entradas válidas, límites, negativas y propiedades pertinentes; aislar dependencias sin simular la garantía bajo prueba. Validar aserciones, excepciones, asincronía, determinismo y sensibilidad; evitar acoplamiento a métodos privados y mocks que solo repiten implementación. Seleccionar runner compatible existente y no imponer cobertura, framework ni TDD. Veritas no modifica código o pruebas; el constructor autorizado implementa y Code acepta. focused-testing conserva selección y equivalencia de casos.

## 8. Integration Testing Engineering
Consultar sección C de test-intelligence para diseño o revisión material de pruebas entre componentes, servicios, bases de datos, migraciones, IPC y sincronización. Definir frontera, versiones, contrato, configuración y fixture representativos, comprobar efectos mediante observación independiente y cubrir fallos parciales, autorización y reconciliación según riesgo. No extrapolar mocks, motores sustitutos o transacciones de prueba a garantías reales no observadas. No probar producción, levantar servicios ni cambiar esquema por lectura de esta referencia; Code asigna escritor y autoriza ejecución, Veritas conserva independencia.

## 9. End-to-End Testing Intelligence
Consultar sección D de test-intelligence para recorridos materiales de usuario en web, escritorio o móvil. Fijar recorrido y efecto verificable, target real, roles, fixtures, selectores semánticos y sincronización observable. Separar resultado visual, interacción, persistencia y acceso efectivo; no extrapolar navegador a WebView o dispositivo. Conservar evidencia de fallos y trazas sanitizadas; usar visual-ui-review/accessibility solo si la garantía especializada lo requiere, focused-testing para selección y equivalencia. Veritas evalúa sin escribir; Code autoriza ejecución y asigna constructor. No activar servicios, instalar motores o realizar operaciones reales por consultar esta referencia.

## 10. Regression Testing Engineering
Consultar sección E de test-intelligence ante diseño o revisión material de una prueba de regresión, reproducción de un defecto o insuficiencia de su oráculo. Fijar identidad de base/candidato, contrato, condiciones comparables y efecto esperado; discriminar causa, conservar regresiones únicas y comprobar corrección sin debilitar aserciones. focused-testing conserva selección por impacto, equivalencia, reutilización y quality-baseline; no duplicar su política ni modificar marcador como revisor. Code asigna al constructor y autoriza ejecución; Veritas mantiene independencia. No revertir cambios, modificar ramas ni ejecutar pruebas sobre producción por leer esta referencia.

## 11. Compatibility Testing Engineering
Consultar sección F de test-intelligence para garantías materiales de compatibilidad de plataformas, motores de render, versiones de API, consumidores, esquemas, instalaciones y actualizaciones. Definir matriz de soporte aprobado, perfiles representativos y evidencia por combinación y capa; probar fronteras, fallback y conservación de garantías según riesgo. No extrapolar de emulación, build, mock, motor moderno o plataforma distinta. Forja valida entorno, Lumen adaptación, Nexo contratos y Prisma datos; Code asigna escritor y autoriza ejecución, Veritas conserva independencia. No instalar, actualizar, cambiar configuración ni ejecutar dispositivos o servicios reales por leer esta referencia.

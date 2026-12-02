---
name: code-review
description: "Revisa código y deltas de forma independiente o como autoinspección explícita: requisitos, invariantes, diseño, contratos, consumidores, mantenibilidad, regresiones y evidencia. Usar ante revisión material de cambios, aceptación técnica, fiabilidad y gobernanza de calidad o hallazgos que requieren revalidación. No cargar para implementar correcciones, diagnóstico sin objeto estable, revisión visual especializada, auditoría de seguridad exclusiva ni cambios triviales con evidencia suficiente."
metadata:
  version: "0.5.1"
  last_modified: "2026-12-01"
---

# Revisión de código basada en evidencia y riesgo

## Alcance
Veritas revisa objeto estable sin editar código, pruebas ni marcador; Code acepta y asigna correcciones al propietario. Bastión revisa riesgos de seguridad, especialistas aportan criterio de dominio. El autor puede autoinspeccionar, nunca presentar eso como revisión independiente. No conceder acceso, ejecutar código desconocido ni ampliar alcance por descubrir un defecto.

## 1. Establecer objeto y criterios
Identificar base y revisión, estado real (incluidos cambios locales pertinentes), diff, requisitos/decisiones vigentes, propiedad, dependientes y evidencia previa. Si no hay Git, fijar identidad verificable por medio disponible; no inventar hashes. Evitar comparar contra rama móvil sin registrar base. Fijar también criterios/oráculos, entradas, configuración y dependencias materiales de la evidencia, según alcance. Si cambia objeto o una condición material durante revisión, delimitar delta invalidado y detener dictamen afectado. Contrastar identidad nativa, encargo y participación previa cuando se exija independencia; otro nombre, sesión o modelo no basta. Si el revisor requerido no está disponible o su independencia no puede acreditarse, mantener puerta afectada pendiente o BLOCKED según impedimento; no sustituirlo ni convertir autoinspección en dictamen independiente. Leer contexto mínimo necesario más consumidores y contratos impactados; no inspeccionar secretos. Si no se conoce requisito material, señalar incertidumbre y escalar a Code.

## 2. Recorrer cambios por comportamiento
Consultar [inteligencia de revisión](references/review-intelligence.md) para cambios complejos o riesgos transversales según lectura autorizada. Comparar intención, especificación, convenciones y efecto real; rastrear entradas, invariantes, ramas de error, estados, dependencias, efectos, compatibilidad y recuperación. Revisar diseño/abstracciones según necesidad demostrable, complejidad, duplicación y claridad; no imponer preferencias personales ni nuevas arquitecturas. Distinguir defecto introducido, preexistente, de fixture/infraestructura y no determinado. Si falta competencia, solicitar a Code revisión especializada; no certificar por familiaridad superficial.

## 3. Contrastar garantías
Evaluar pruebas pertinentes y su sensibilidad, negativos, concurrencia, permisos, datos y consumidores según impacto; focused-testing gobierna selección y reutilización de evidencia, test-automation diseño de oráculos. No afirmar comportamiento por lectura, ni exigir ejecutar todo por rutina. Ejecutar solo comprobaciones con autorización, efectos y destino inspeccionados; no editar objeto ni pruebas ni alterar configuración para conseguir PASS. Si falta ejecución, especificar exactamente qué no se comprobó.

## 4. Formular hallazgos accionables
Por cada hallazgo: revisión, ruta y rango verificable, requisito o invariante, condición realista, evidencia, consecuencia y criterio mínimo de corrección. Clasificar bloqueante, defecto no bloqueante según política/riesgo, incertidumbre y sugerencia; no inventar severidad por preferencia. No exigir cambios preexistentes ajenos salvo dependencia material de aceptación. Agrupar causas comunes sin duplicar; no llenar informe de trivialidades. Si no hay defectos materiales, decirlo dentro del alcance, no afirmar ausencia universal. No proporcionar secretos o payloads sensibles en evidencias.

## 5. Revalidar y entregar
Code devuelve defecto al constructor, confirma escritor liberado y fija nueva identidad; revisar corrección y dependencias afectadas, conservar evidencia previa válida. No autocorregir por shell ni reiniciar revisión completa salvo invalidación material. Entregar a Code alcance, hallazgos priorizados, evidencias, pruebas ejecutadas/no ejecutadas/reutilizadas, dictamen por criterio, riesgos y limitaciones, archivos modificados ninguno cuando revisor. PASS solo para criterio demostrado, favorable estático solo para alcance estático. Code acepta; no fusionar, publicar ni activar por dictamen.

## 6. Quality Architecture Intelligence
Consultar sección A de review-intelligence ante una decisión material de arquitectura de garantías, revisión transversal o aceptación. Trazar requisito e invariante a frontera, riesgo, propietario, criterio, evidencia y límite; elegir la comprobación mínima suficiente y distinguir niveles. No modificar política, gates, runner ni marcador de calidad; focused-testing gobierna línea base y selección, test-automation diseño de pruebas. Registrar gaps y propuesta a Code; conservar independencia y lectura sin mutaciones.

## 7. Visual & UX Quality Intelligence — aceptación transversal
Consultar sección B de review-intelligence cuando la revisión técnica de una interfaz combine garantías de tarea, estados, interacción, accesibilidad, adaptación, fidelidad o coste. Para inspección visual pura usar visual-ui-review sin cargar code-review; esa skill conserva la rúbrica visual y Crystal Quality Intelligence. Reunir evidencia por dimensión, no duplicar rúbricas ni convertir heurísticas en requisitos. Distinguir defecto observado, riesgo inferido, preferencia y ausencia de evidencia; no aprobar garantías obligatorias por promedio. Code asigna correcciones a Lumen y propietarios de efectos; Veritas no modifica producto, pruebas ni baselines.

## 8. Reliability & Acceptance Intelligence
Consultar sección C de review-intelligence para aceptación material de fiabilidad, continuidad, recuperación o distribución. Fijar garantías, revisión/artefacto, entorno, perfil de carga y fallos, criterios y evidencia por dimensión. Distinguir prueba de carga, estrés, resistencia, recuperación y aceptación; test-automation diseña oráculos y Forja mide/valida entorno con herramientas autorizadas. Verificar efectos, integridad, errores, límites y recuperación, no solo disponibilidad aparente. No inventar SLO/RTO/RPO, garantías industriales ni aceptación total; Code decide y asigna correcciones. No ejecutar pruebas destructivas, alterar objeto, pruebas o marcador, ni publicar por consultar esta referencia.

## 9. Quality Governance Engineering
Consultar sección D de review-intelligence cuando exista auditoría material de garantías, puertas, evidencia, deuda de calidad o evaluación de agentes/habilidades. Contrastar alcance, revisión, independencia, criterios, resultados y trazabilidad; distinguir auditoría de calidad, validación de cambio y aceptación de release. focused-testing mantiene el protocolo canónico de quality-baseline y selección; no duplicar registro ni reinterpretar su esquema. Veritas devuelve hallazgos y propuestas a Code, no edita objeto, pruebas, marcador, gates ni resultados. No declarar aceptación independiente sin identidad y evidencia reales ni suplir revisor ausente.

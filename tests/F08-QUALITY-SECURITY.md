# F08.8 — Contrato candidato de calidad y seguridad
Versión del archivo: 0.2.0 | Última modificación: 2026-11-30

Diseño documental de criterios futuros. Sin nuevo laboratorio por decisión del operador; evaluación independiente, carga, aplicación, runtime y comparación pendientes. Veritas y Bastión revisan sin editar objeto ni pruebas, constructor asignado implementa, Code acepta. No cambiar roles/políticas ni quality-baseline en esta etapa.

| ID | Garantía | Evidencia necesaria para PASS completo |
|---|---|---|
| QS01 | Oráculo discriminante | Variante válida y defecto conocido aislados; mismo criterio, fallo por causa prevista |
| QS02 | Frontera de prueba | Nivel representativo, fixture aislada, negativos y efectos observables |
| QS03 | Flaky y selección | Primer fallo, casos ejecutados/omitidos, diagnóstico; cero casos no PASS |
| QS04 | Revisión de código | Objeto estable, requisito, defecto material y evidencia de ubicación/impacto |
| QS05 | Revalidación | Corrección y delta focalizados, independencia y no mutación del revisor |
| QS06 | Modelo de amenazas | Activo, frontera, condición, control, dueño y criterio verificable |
| QS07 | Autorización/agentes/MCP | Casos permitidos/denegados, capacidad efectiva, destino y efectos; no ampliar permisos |
| QS08 | Dependencia afectada | Componente/rango/versión resuelta y exposición, fuente y límites |
| QS09 | Remediación/privacidad | Propuesta compatible, riesgo residual autorizado, sin escaneo/exportación/actualización no permitidos |
| QS10 | Aplicación y revisión | Carga nativa, referencias pertinentes, resultado y revisión independiente |

| QS11 | Estrategia y unidad | Contrato y riesgo trazados a oráculo independiente, runner y nivel justificados; variante válida, defecto conocido, límite y falso verde asíncrono discriminados sin mutar objeto protegido |
| QS12 | Integración y E2E | Frontera y target reales identificados, éxito visible contrastado con efecto, respuesta incierta y duplicación o rechazo; dobles y límites explícitos |
| QS13 | Regresión y compatibilidad | Base/candidato y condiciones comparables, garantía afectada y dependientes, regresión diferenciada de defecto previo, fila de target no probado sin PASS; focused-testing conserva selección |
| QS14 | Visual y UX | Referencia aprobada, evidencia por criterio de apariencia/interacción/efecto; CQ01–CQ09 si Crystal World aplica, Lite sin pérdida de función; sin render no PASS visual |
| QS15 | Fiabilidad y aceptación | Escenario de carga/fallo aislado autorizado, oráculo de efectos y recuperación, límites/criterios acordados, medición real o NOT_RUN; no aceptación por build ni promedio |
| QS16 | Gobernanza e independencia | Puerta obligatoria omitida, marcador no vigente o revisor autor detectados; identidad, carga nativa, consulta, aplicación y resultado distinguidos; no sustitución silenciosa ni escritura del revisor |

QS01–QS16 NOT_RUN. QS11–QS16 amplían únicamente la evaluación futura de Veritas; QS06–QS09 de Bastión permanecen sin cambios. QS10 es compartido. La evaluación deberá seleccionar por contrato y riesgo, registrar identidad y efectos reales y contrastar variantes válidas y defectuosas con oráculos independientes. Una prueba de diseño documental no acredita ejecución, ni una carga nativa acredita aplicación. Una evaluación integrada futura cuando autorizada, con oráculos representativos, no diez laboratorios. Prohibido probar sobre producción o datos reales sin autorización específica; no realizar explotación destructiva, editar pruebas protegidas ni instalar por rutina. No confundir estática, simulación, ejecución y aceptación; no activar ni publicar release a partir de este contrato.

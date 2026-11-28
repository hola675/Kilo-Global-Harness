# F08.8 — Contrato candidato de calidad y seguridad
Versión del archivo: 0.1.0 | Última modificación: 2026-11-28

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

QS01–QS10 NOT_RUN. Una evaluación integrada futura cuando autorizada, con oráculos representativos, no diez laboratorios. Prohibido probar sobre producción o datos reales sin autorización específica; no realizar explotación destructiva, editar pruebas protegidas ni instalar por rutina. No confundir estática, simulación, ejecución y aceptación; no activar ni publicar release a partir de este contrato.

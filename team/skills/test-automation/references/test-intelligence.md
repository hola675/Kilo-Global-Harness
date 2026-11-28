# Veritas Quality Intelligence — oráculos y niveles
Versión del archivo: 0.1.0 | Última modificación: 2026-11-28

Referencia propia de test-automation; no es runner ni autorización. Seleccionar por garantía, frontera y coste, no por moda.
| ID | Garantía | Oráculo y límite |
|---|---|---|
| VQ01 | Regla de dominio | Ejemplos y límites independientes de implementación, entradas válidas/negativas |
| VQ02 | Contrato de interfaz | Expectativas consumidor/proveedor y error; stub no prueba proveedor |
| VQ03 | Autorización | Actor/objeto/ámbito permitido y denegado, sin mutación ni fuga; Bastión revisa riesgo |
| VQ04 | Idempotencia | Misma intención, conflicto, respuesta perdida y efecto único observado |
| VQ05 | Persistencia y carrera | Motor representativo, coordinación y estado persistido; memoria no acredita disco |
| VQ06 | UI/recorrido | Acción y estado accesible observable; captura sola no acredita interacción |
| VQ07 | Recuperación | Fallo parcial, reinicio/replay y reconciliación; no probar sobre producción |
| VQ08 | Compatibilidad | Versiones/targets reales y consumidores afectados, no extrapolar |
| VQ09 | Prueba débil | Defecto conocido aislado o mutación focalizada autorizada; no confundir fallo ajeno con sensibilidad |
| VQ10 | Flaky | Condición variable, primera falla y diagnóstico; no borrar ni reintentar hasta verde |

Una propiedad genera casos según dominio y semilla reproducible; un fuzzer puede descubrir fallos, pero requiere presupuesto, entradas sintéticas y entorno seguro. Una mutación sobreviviente exige análisis (equivalencia, cobertura, aserción), no métrica automática de aceptación. Mantener fixtures y oráculos protegidos durante revisión; preparación externa y escrituras solo por dueño autorizado. Red/green es evidencia útil si viable, no obligación de eliminar código. Si falta motor, herramienta o permiso, declarar NOT_RUN o NOT_VERIFIED y proponer mínimo siguiente. Para evaluación del Harness separar identidad, carga, consulta, aplicación y resultado; no confundir respuesta del agente con efecto.

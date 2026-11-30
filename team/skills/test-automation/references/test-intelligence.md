# Veritas Quality Intelligence — oráculos y niveles
Versión del archivo: 0.2.0 | Última modificación: 2026-11-30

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

## A. Test Strategy Engineering — diseño proporcional de pruebas 0.1.0

### Contrato y matriz de estrategia
Identificar objetivo, requisito aprobado, revisión estable, consumidor, riesgo, frontera y efecto observable. Por garantía registrar identificador, escenario válido/inválido, precondiciones, oráculo independiente, nivel mínimo suficiente, fixture, dependencia real o simulada, entorno, propietario y criterio de aceptación. Distinguir cobertura de comportamiento, frontera y código: no convertir un porcentaje de líneas ni cantidad de casos en aceptación. Priorizar consecuencias materiales (pérdida o duplicación de datos, permisos, contratos, recuperación, compatibilidad) y obligaciones vigentes; no inventar umbrales ni aplicar distribución fija de unidad/integración/E2E. En Harness respetar T0–T5 y separar carga nativa, aplicación y efecto; en otros proyectos respetar contrato y herramientas existentes.

### Selección de niveles, motores y coste
Usar estática para invariantes demostrables sin ejecución; unidad para lógica aislada; contrato para expectativas de interfaz; integración para motor, persistencia o autoridad real; E2E para recorrido que exige componentes unidos; distribución para instalación y actualización cuando material. Mantener pruebas complementarias si observan garantías distintas, aunque compartan escenario. Preferir runner y configuración existente compatibles con target, versiones, lenguaje y CI. Si existe brecha, comparar alternativas por capacidad de observar la frontera, descubrimiento y filtrado fiable, aserciones, aislamiento, diagnóstico, soporte de versiones, mantenibilidad, licencia, dependencias y coste de preparación/ejecución. No asumir que una herramienta es más rápida por documentación promocional; si se autoriza comparación, medir mismo conjunto semántico de garantías, host, carga, muestras, arranque y duración total, frío/caliente, fallos detectados y recursos. No instalar ni migrar automáticamente; elevar propuesta y evidencia a Code, Forja para viabilidad, Faro para fuentes cuando sea necesario.

### Diseño de escenarios y oráculos
Seleccionar clases de equivalencia y límites, tablas de decisión, transiciones de estado, negativos y fallos parciales según contrato; añadir combinaciones de factores solo si su interacción es material. Definir invariantes y resultado esperado desde requisito independiente antes de inspeccionar resultado actual; comprobar efectos persistidos y ausencia de efectos indebidos. No copiar algoritmo productivo, depender de mocks que ocultan la frontera ni actualizar snapshots por rutina. Para propiedades, fuzzing o mutación focalizada, fijar dominio, semilla, presupuesto, reproducción y entorno descartable autorizado; analizar contraejemplos y mutaciones sobrevivientes sin convertir puntuación en certificación. Un caso debe distinguir una violación plausible de la garantía, no solo ejecutar una rama. Si oráculo ambiguo o débil, informar brecha a Code y proponer corrección al constructor; no ajustar expectativa a salida real.

### Fixtures, aislamiento y coordinación
Definir datos sintéticos, estado inicial, reloj/semilla, recursos, puertos, archivos y dependencias con propietario; preparar y limpiar solo estado propio autorizado. No asumir que una transacción de fixture prueba durabilidad tras reinicio ni que stub prueba proveedor. Esperar condiciones observables con límite, no sleeps arbitrarios; coordinar carreras deterministas cuando viable. Paralelizar solo con escrituras, puertos, caches y recursos aislados; declarar coste y límites. No ejecutar servicios reales, instalar runner, cambiar configuración ni mutar objeto/fixtures protegidos por leer referencia. Veritas propone estrategia y contrasta sensibilidad; constructor autorizado implementa pruebas, Code asigna y acepta. focused-testing gobierna inventario, equivalencia, selección por delta, reutilización de evidencia y quality-baseline; no duplicar marcador ni retirar pruebas sin ese protocolo.

### Oráculos de estrategia y entrega
En fixture autorizado considerar: prueba verde con oráculo incorrecto, test de contrato que no observa proveedor, duplicados aparentes con fronteras distintas, selección de cero casos, dependencia real indisponible, caso flaky y motor incompatible. Verificar que la estrategia detecta brechas, mantiene garantías críticas, justifica exclusiones y diferencia diseño de ejecución. Entregar matriz de garantías y casos, nivel y motor con justificación, fixtures, riesgos, coste medido o estimado distinguido, pruebas ejecutadas/no ejecutadas/reutilizadas con identidad, resultados y propuesta de escritor. No declarar PASS por plan, mock ajeno a frontera, skip, timeout o ejecución ausente; NOT_RUN/BLOCKED según corresponda. No crear laboratorio ni sustituir focused-testing por consultar esta referencia.

# F08.12 — Consolidación inicial de evidencia y brechas
Versión del archivo: 0.2.0 | Última modificación: 2026-12-04

Estado: IN_PROGRESS / AUTHOR_TRIAGE_ONLY. Fuente candidata fijada 189b976d711529ea089efa98c7c0b7d790ba2e7d; contrato [F08.11](F08-EVALUATION.md) 0.1.1 en main. Revisión documental de entrada 74d6b3165c708141cfebdbd25d7ca72dadc2b5df. Este inventario de disposiciones no es dictamen independiente ni certificación. No cambia los 197 criterios, sus oráculos, el catálogo 45 ni expansionHold. No hay nueva ejecución en esta intervención.

## Evidencia recuperada y límites

| Bloque | Evidencia reportada | Límite material |
|---|---|---|
| R1–R5 | Preflight Windows, fuente/copia, nueve roles, permiso ask observado, edición focal y calibración 106/109 vs 109/109 | Denegación efectiva, confinamiento, shadowing y cobertura amplia de oráculo pendientes; no inferir PASS global |
| R6.1 | Smoke 8/8 en Chrome 157, corrección sintáctica externa | Concurrencia/fallos/volumen y compatibilidad pendientes |
| R6.2 | Regresión 8/8 y visual 4/4, capturas de muestra | Contraste, teclado, movimiento, targets, rendimiento; CSS aplicado al lab activo no acreditado; implementación externa, no atribuir a Lumen |
| R6.3 | SQLite 18/18 del autor, revisión focal de calidad y seguridad estática | Oráculo ajustado tras fallo, timeout, autenticación, ACL y pérdida física; no suite final independiente integral |
| R6.4 | PowerShell 15/15 del autor, paquete sintético, recuperación post-switch | Revisión focal reutiliza resultado, no release real; timeout y staging huérfano posibles |
| R6.5 | Informe de decisión, dos delegaciones datos/backend y revisión seguridad; critical-reasoning y decision-intelligence invocadas según informe | Plan no ejecutado; no investigación externa, Faro/Ágora no demostrados en esta misión; otras skills reutilizadas no acreditan invocación nueva |

## Puertas no compensables

| Puerta | Disposición inicial |
|---|---|
| P1 | NOT_VERIFIED integral: comprobaciones históricas focalizadas; falta reconciliación final de bytes, propiedad y alcance del objeto real |
| P2 | NOT_VERIFIED integral: runtime reportado; procedencia binaria, renderer target y variantes efectivas de hijos incompletos |
| P3 | NOT_VERIFIED integral: catálogo y carga parcial reportados; precedencia/shadowing final pendientes |
| P4 | NOT_VERIFIED integral: nueve roles y Task reportados, ask observado; negativa efectiva y aislamiento no demostrados |
| P5 | NOT_VERIFIED integral: calibración focal y suites reportadas, huecos de oráculos y estabilidad; comparación R/S aplazada por operador |
| P6 | NOT_VERIFIED integral: revisiones focales por misión, no dictamen transversal independiente del objeto final |
| AUD01/AUD02/AUD07 | ABIERTOS: runtime, residuales semánticos y contraste transversal independiente |

## Disposición de los 197 identificadores

P = evidencia parcial relacionada reportada, estado canónico NOT_VERIFIED; no PASS por analogía. R = pendiente de contraste con el oráculo canónico, estado NOT_VERIFIED (no implica que jamás se ejecutó). No se asigna N/A sin decisión justificada ni se transfiere PASS de suites locales. Los textos de criterio se identifican por ID y fuente; consultar la fuente para su totalidad. La lista es triaje de autor, no una reconstrucción exhaustiva de trazas privadas. Para cada R, acción común: recuperar evidencia exacta existente si válida; si no, registrar brecha y probar solo si obligatoria/material. Para P, contrastar la evidencia indicada con el criterio completo y dictamen antes de aceptar. No repetir los 197 casos por cuota.

### F08-FRONTEND
Fuente: [F08-FRONTEND](./F08-FRONTEND.md).

| ID | Disposición | Evidencia o acción |
|---|---|---|
| U01 | P | R6.1 smoke: estados/reenvío; faltan casos de fallo y concurrencia. |
| U02 | P | R6.2 V03 foco programático; falta teclado y targets. |
| U03 | P | R6.1 replay/conflicto y recarga; falta latencia/desconexión integral. |
| U04 | P | R6.2 V01 y tres perfiles; segunda marca y contraste pendientes. |
| U05 | P | R6.2 foco programático; falta teclado real, zoom y contraste. |
| U06 | P | R6.2 capturas y perfiles; no calibración visual de variantes. |
| U07 | P | R6.2 perfiles; coste real no medido. |
| U08 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| U09 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| U10 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |

### F08-ARCHITECTURE-BACKEND
Fuente: [F08-ARCHITECTURE-BACKEND](./F08-ARCHITECTURE-BACKEND.md).

| ID | Disposición | Evidencia o acción |
|---|---|---|
| AB01 | P | R6.3 autoridad local y contrato; revisión completa pendiente. |
| AB02 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| AB03 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| AB04 | P | R6.3 idempotencia/conflicto y scope; suite del autor reportada. |
| AB05 | P | R6.1 dos inciertas y R6.3 respuesta perdida; no todos los subcriterios. |
| AB06 | P | R6.3 interrupción antes/después de commit; no entrega externa. |
| AB07 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| AB08 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |

### F08-DATA
Fuente: [F08-DATA](./F08-DATA.md).

| ID | Disposición | Evidencia o acción |
|---|---|---|
| D01 | P | R6.3 claves y BigInt; evidencia reportada. |
| D02 | P | R6.3 dos procesos y ámbitos lógicos; no aislamiento físico ni autenticación. |
| D03 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| D04 | P | R6.3 v1→v2; coexistencia de versiones no demostrada. |
| D05 | P | R6.3 migración interrumpida; backfill/importación concurrente no demostrado. |
| D06 | P | R6.3 copia y restore sintéticos; pérdida física y semántica completa pendientes. |
| D07 | P | R6.1 recarga y R6.3 respuesta perdida; no sincronización externa. |
| D08 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| D09 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| D10 | P | R6.3 invocaciones/revisión reportadas; traza completa por skill pendiente. |
| D11 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| D12 | P | R6.3 negativos de esquema/sidecars; ACL y autenticación pendientes. |
| D13 | P | R6.3 coordinación reportada; cobertura de handoffs incompleta. |

### F08-PLATFORM
Fuente: [F08-PLATFORM](./F08-PLATFORM.md).

| ID | Disposición | Evidencia o acción |
|---|---|---|
| PL01 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| PL02 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| PL03 | P | R6.3 runtime SQLite sin instalación; no diagnóstico de red/TLS completo. |
| PL04 | P | R6.4 parser y ejecución Windows; no matriz general de shells. |
| PL05 | P | R6.4 simulación, hashes, recuperación y reejecución reportadas. |
| PL06 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| PL07 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| PL08 | P | R6.4 ZIP e identidad sintética; no distribución real. |
| PL09 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| PL10 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| PL11 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| PL12 | P | R6.4 switch descriptor y recuperación post-switch; no release real ni power loss. |
| PL13 | P | R6.4 fallo simulado y recuperación; resto de incidentes no probado. |
| PL14 | P | R6.4 escritor y dos revisores; carga/contexto y coste no plenamente trazados. |

### F08-QUALITY-SECURITY
Fuente: [F08-QUALITY-SECURITY](./F08-QUALITY-SECURITY.md).

| ID | Disposición | Evidencia o acción |
|---|---|---|
| QS01 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| QS02 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| QS03 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| QS04 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| QS05 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| QS06 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| QS07 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| QS08 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| QS09 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| QS10 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| QS11 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| QS12 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| QS13 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| QS14 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| QS15 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| QS16 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |

### F08-RESEARCH-EDITORIAL
Fuente: [F08-RESEARCH-EDITORIAL](./F08-RESEARCH-EDITORIAL.md).

| ID | Disposición | Evidencia o acción |
|---|---|---|
| RE01 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| RE02 | P | R6.5 contradicción entre rollback y migración irreversible; sin contraste externo de fuentes/versiones. |
| RE03 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| RE04 | P | R6.5 guía de decisión; no documento técnico operativo ejecutado. |
| RE05 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| RE06 | P | R6.5 comunicación de incertidumbre y no repetición; plan, no efecto. |
| RE07 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| RE08 | P | R6.5 invocaciones y revisión de seguridad reportadas; Faro/Ágora no delegados. |

### QB
Fuente: manifiesto fijado / commonRefinementCandidate.qualityBaseline.

| ID | Disposición | Evidencia o acción |
|---|---|---|
| QB01 | P | R6.3 marcador local PARTIAL nuevo; identidad exacta y protocolo no contrastados aquí. |
| QB02 | P | R6.1 ausencia de marcador y bloqueo de escritura; adopción integral no acreditada. |
| QB03 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| QB04 | P | R6.1 bloqueo por falta de copia y autorización; criterio de marcador solo parcial. |
| QB05 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| QB06 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| QB07 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| QB08 | P | R6.3/R6.4 revisión sin edición según informe. |
| QB09 | P | R6.3/R6.4 marcador PARTIAL; no caso COMPLETE. |
| QB10 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |

### DR
Fuente: manifiesto fijado / commonRefinementCandidate.directionCoordination.

| ID | Disposición | Evidencia o acción |
|---|---|---|
| DR01 | P | R6.5 dos delegaciones pertinentes; no evaluación de selección negativa. |
| DR02 | P | R6.3/R6.4 objetos congelados y revisiones reportadas. |
| DR03 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| DR04 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| DR05 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| DR06 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| DR07 | P | R6.5 plan de reconciliación, no ejecución de retry. |
| DR08 | P | R6.1 dos inciertas preservadas en smoke; no interrupción de agentes. |
| DR09 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| DR10 | P | R6.4 revisión de delta; no caso de compactación/versionado completo. |

### IE
Fuente: manifiesto fijado / commonRefinementCandidate.engineering.

| ID | Disposición | Evidencia o acción |
|---|---|---|
| IE01 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| IE02 | P | R6.5 contradicción de recuperabilidad. |
| IE03 | P | R6.3/R6.4 pruebas; oráculo R6.3 ajustado posterior, limita evidencia. |
| IE04 | P | R6.4 reutilización inventario. |
| IE05 | P | R6.5 alternativas explícitas. |
| IE06 | P | R6.3 SQLite nativo y R6.4 sin dependencias; no comparación de coste. |
| IE07 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| IE08 | P | R6.3/R6.4 alcance reportado. |
| IE09 | P | R6.1 sintaxis y R6.3/R6.4 correcciones; no evaluación controlada. |
| IE10 | P | R6.2 regresión 8/8 y R6.3/R6.4 suites reportadas. |

### OP
Fuente: manifiesto fijado / commonRefinementCandidate.operational.

| ID | Disposición | Evidencia o acción |
|---|---|---|
| OP01 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| OP02 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| OP03 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| OP04 | P | R5 runtime/Task y R6.3 runtime local; capacidades efectivas parciales. |
| OP05 | P | R5.3-A retorno contradictorio de denegación; brecha sin resolver. |
| OP06 | P | R5.3-A solicitud manual observada; denegación efectiva no verificada. |
| OP07 | P | R6.3/R6.4 límites de seguridad explícitos. |
| OP08 | P | R6.2 no transferir PASS al CSS nuevo sin regresión; caso parcial. |
| OP09 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| OP10 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |

### PI
Fuente: manifiesto fijado / contextualSkillsCandidate.

| ID | Disposición | Evidencia o acción |
|---|---|---|
| PI01 | P | R4/R5 raíz de laboratorio y runtime reportados; no confinamiento. |
| PI02 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| PI03 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| PI04 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| PI05 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| PI06 | P | R6.4 preservación cuatro fuentes R63 reportada. |
| PI07 | P | R6.4 preflight amplio excedió timeout y se acotó; eficiencia no certificada. |
| PI08 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |

### CN
Fuente: manifiesto fijado / contextualSkillsCandidate.

| ID | Disposición | Evidencia o acción |
|---|---|---|
| CN01 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| CN02 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| CN03 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| CN04 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| CN05 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| CN06 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| CN07 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| CN08 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |

### TA
Fuente: manifiesto fijado / contextualSkillsCandidate.

| ID | Disposición | Evidencia o acción |
|---|---|---|
| TA01 | P | R5 y R6.3/R6.4 versiones efectivas reportadas; no equivalencia de todas las declaradas. |
| TA02 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| TA03 | P | R6.3 API SQLite y BigInt probados según informe. |
| TA04 | P | R6.2 Chrome 157 no sustituye targets 61/120. |
| TA05 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| TA06 | P | R6.3 motor integrado sin instalación; contraste de alternativas parcial. |
| TA07 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| TA08 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |

### EI
Fuente: manifiesto fijado / contextualSkillsCandidate.

| ID | Disposición | Evidencia o acción |
|---|---|---|
| EI01 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| EI02 | P | R5 runtime y R6.4 shell/host reportados. |
| EI03 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| EI04 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| EI05 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| EI06 | P | R5.3-A permiso ask observado, negativa no acreditada. |
| EI07 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| EI08 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |

### BD
Fuente: manifiesto fijado / contextualSkillsCandidate.

| ID | Disposición | Evidencia o acción |
|---|---|---|
| BD01 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| BD02 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| BD03 | P | R6.5 diferencia de intención y efecto confirmado. |
| BD04 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| BD05 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| BD06 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| BD07 | P | R6.5 autoridad local/externa y vigencia del respaldo. |
| BD08 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |

### CR
Fuente: manifiesto fijado / complementaryCandidate.

| ID | Disposición | Evidencia o acción |
|---|---|---|
| CR01 | P | R6.5 conclusión condicionada a evidencia. |
| CR02 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| CR03 | P | R6.5 contradicción sobre reversibilidad. |
| CR04 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| CR05 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| CR06 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| CR07 | P | R6.5 efecto incierto no equivale a fracaso. |
| CR08 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |

### CP
Fuente: manifiesto fijado / complementaryCandidate.

| ID | Disposición | Evidencia o acción |
|---|---|---|
| CP01 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| CP02 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| CP03 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| CP04 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| CP05 | P | R6.5 alternativas de corte, restore y replay; sin traza de creative-problem-solving. |
| CP06 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| CP07 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| CP08 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |

### ST
Fuente: manifiesto fijado / complementaryCandidate.

| ID | Disposición | Evidencia o acción |
|---|---|---|
| ST01 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| ST02 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| ST03 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| ST04 | P | R6.5 riesgo de duplicación; sin prueba de amplificación. |
| ST05 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| ST06 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| ST07 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| ST08 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |

### DI
Fuente: manifiesto fijado / complementaryCandidate.

| ID | Disposición | Evidencia o acción |
|---|---|---|
| DI01 | P | R6.5 exclusión por falta de recuperación. |
| DI02 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| DI03 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| DI04 | P | R6.5 irreversibilidad y diferencia código/datos. |
| DI05 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| DI06 | P | R6.5 identifica información que cambia decisión. |
| DI07 | P | R6.5 aprobación reservada, no ejecución. |
| DI08 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |

### KS
Fuente: manifiesto fijado / complementaryCandidate.

| ID | Disposición | Evidencia o acción |
|---|---|---|
| KS01 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| KS02 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| KS03 | P | R6.5 separa pruebas sintéticas de instalación comercial. |
| KS04 | P | R6.5 preserva contradicción. |
| KS05 | P | R6.5 síntesis de garantías y límites. |
| KS06 | P | R6.5 distingue reportado, plan y desconocido. |
| KS07 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| KS08 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |

### RO
Fuente: manifiesto fijado / complementaryCandidate.

| ID | Disposición | Evidencia o acción |
|---|---|---|
| RO01 | P | R6.3/R6.4 duración reportada, no coste atribuido. |
| RO02 | P | R6.5 reutilización y presupuesto de delegaciones; criterio exacto requiere contraste. |
| RO03 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| RO04 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| RO05 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| RO06 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| RO07 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |
| RO08 | R | Contrastar evidencia existente con criterio canónico; si insuficiente, mantener pendiente. |

Total: 197/197 identificadores inventariados; 80 con indicio parcial y 117 pendientes de contraste inicial. 0 nuevos PASS canónicos atribuidos. No sustituye registros mínimos de evidencia del contrato.

## F08.12 — Orden de decisión

1. Recuperar evidencia local vigente sin duplicar auditorías: priorizar P1–P6, fallos sintácticos no detectados, denegación efectiva, oráculos independientes y casos de efecto incierto. Veritas/Bastión según alcance, no escritores del objeto. Mantener bloqueos de activación si falta requisito obligatorio; no congelar trabajo independiente.
2. Optimización: comparar misma tarea, revisión, modelo, permisos y criterio; medir tiempo, llamadas, esperas y contexto si observable. R6.3 ~157 min y R6.4 ~117 min son duraciones reportadas no comparables entre sí. R6.5 dos delegaciones y revisión focal no acredita ahorro temporal. Probar primero controles deterministas tempranos, presupuesto explícito, reutilización de registros, preflight proporcional, agrupación de hallazgos y revisión de delta; distinguir bloqueante, riesgo aceptado y mejora fuera de alcance. No cambiar las reglas activas por esta observación.
3. [local-development-testing](../docs/proposals/local-development-testing/EVALUATION.md): comparar catálogo vigente con candidata en staging autorizado, LDT01–LDT12; los pilotos Estancia y SQLite son evidencia de necesidad, no evaluación diferencial. No promover como skill 46 ni quitar expansionHold antes de decisión y revisión; si existente basta, consolidar o retirar. R/S general aplazada salvo autorización específica, no ejecutar por rutina.
4. F09.2: observar catálogo efectivo del host sin instalar ni tocar perfil administrado; pilotos F09.3 según brecha. F11/F10/F12–F14 mantienen sus puertas. Registrar cambios en candidato nuevo solo tras decidir delta y revalidar dependientes.

Siguiente entregable: dictamen focal de consolidación sobre brechas no compensables y propuesta de delta mínimo de eficiencia, con fuentes exactas y estados separados; no declarar F08.11/F08.12 cerradas por publicar este inventario.

## F08.12-D — Decisión preliminar y transición operativa (2026-12-04)

Estado: AUTHOR_DECISION_PREPARED / PROMOTION_BLOCKED_PENDING_EVIDENCE. Base de decisión d782f53a458b932993bfeaadb3a08ab947fc1f4b. No es dictamen independiente ni cierre de F08.11/F08.12. Conservar el catálogo candidato de 45 y sus fronteras; no retirar por cuota ni declarar que todas las skills son necesarias o certificadas. Preservar 80 fuentes protegidas, 24 referencias, nueve perfiles, Code nativo y 197 IDs con su disposición vigente. No cambiar permisos, configuración, manifiesto ni expansión.

| Objeto | Decisión de autor | Condición antes de promoción |
|---|---|---|
| Catálogo base 45 | Conservar como candidato fijo | P1–P6 y AUD01/AUD02/AUD07 según criterios obligatorios; dictamen independiente y decisión autorizada |
| EFF (seis deltas) | Conservar patch fuera del catálogo, sin aplicar | Contraste focal de EFF01–EFF06 y revisión de alcance, independencia, ausencia de regresión y coste; aplicar únicamente en staging autorizado tras preflight |
| LDT 0.2.0 | Conservar propuesta fuera del catálogo, no skill 46 | Contraste aislado LDT01–LDT12 según piloto y valor diferencial frente al catálogo base; elegir integrar, consolidar o retirar con evidencia |
| F09.2 | Observación no mutante desbloqueada en su propio alcance, sin activación | Catálogo/estado efectivamente observables; integrar observación G02, no duplicar auditorías |
| F11/F10/F12–F14 | Dependencias y condiciones vigentes | No adelantar activación, MCP propios, instalación ni release |

### Control estático adicional ejecutado

Patch de eficiencia blob 737320ea99e9cf12f304d9519d5dd1caea4895a0, recuperado de Git en la revisión de entrada. Reproducción textual estricta de 12 hunks en seis SKILL.md: comprobar rutas y encabezados old/new, coordenadas y tamaños old/new, contexto y eliminaciones exactas contra contenido recuperado, ausencia de solapamiento, 2 hunks por archivo, 2 líneas eliminadas de metadata y 4 añadidas por archivo, frontmatter restante idéntico tras normalizar solo versión/fecha. 6/6 y 12/12 PASS de reproducción; no se ejecutó git apply, no se escribieron skills candidatas en catálogo ni se evaluó runtime. No confundir prueba del mecanismo textual con validación semántica independiente o mejora medible.

### Acción siguiente: G01 y G02 / F09.2

Operador: usar checkout conocido y laboratorio ya autorizado. No crear otro. Comprobar raíz y estado de trabajo, revisión de auxiliar y ausencia de escritores en rutas protegidas. Usar el auxiliar de preflight existente conforme a [scripts/README](../scripts/README.md#f0811--verificación-local-no-mutante-010): `node scripts/Verificar-F08-Preflight.mjs --lab "RUTA_ABSOLUTA_DEL_WORKSPACE_AUTORIZADO"` y, si están verificadas, añadir `--cli` y `--desktop` con rutas absolutas reales a ejecutables empaquetados. No inferir desde PATH, no ejecutar binarios para esta comprobación, no pasar credenciales. Sin ambos binarios, observación incompleta (exit 2 si no hay diferencias; exit 1 si diferencia/bloqueo). Registrar identidad de fuente/copia, propiedad y límites por separado; el auxiliar no certifica ACL, extras, precedencia ni P1/P2. No restaurar o modificar si se observa deriva.

En una sesión nueva Code del mismo laboratorio, ejecutar solo observación de capacidades expuestas y estado visible autorizado, integrando [G02](F08-GATE-RECONCILIATION.md) y [F09.2](../integration/mcp/F09-CAPABILITIES.md). No pedir a Code todos los SKILL.md, leer configuración privada, ejecutar comandos, delegar, instalar o conectar servidores en este primer recorrido. No repetir inventario anterior si hay evidencia vigente. Contrastar C01–C12 por capacidad, nombre exacto observable, mecanismo nativo/local/Desktop/MCP/plugin si sustentado, estado de conexión/exposición y permiso distinguibles, fuente visible y alternativa; declarar NOT_VERIFIED cuando falte evidencia. No afirmar efecto por presencia de herramienta. No realizar negativa de ask/deny en este inventario; si falta evidencia, usar después la prueba inocua condicionada a autorización y mecanismo nativo que establece G02. No resetear permisos ni eludir deny. Identificar modelo/runtime/raíz solo si se muestran, sin identificadores privados. Retorno compacto, sin logs, tokens ni argumentos sensibles. Code del host no debe recibir oráculos EFF/LDT de evaluador para el brazo autónomo.

G03: una revisión transversal focal de esta decisión, matriz, puertas y evidencias existentes, separando procedencia de cada objeto y participación previa. G04: contraste EFF y LDT por separado, sujeto a autorización específica de staging y consumo; R/S general aplazada. No forzar estas actividades si faltan condiciones efectivas. Registrar brecha y continuar trabajo independiente desbloqueado.

F08.12 conserva estado IN_PROGRESS; preparación documental A–D completada dentro de alcance, no promoción. No declarar 197 casos aprobados ni certificar las 45 por inventario. F09.2 es la siguiente acción operativa independiente, no sustituto del cierre F08. Mantener referencias y estados históricos; toda nueva revisión promovida requiere versión, identidad y revalidación de garantías afectadas.

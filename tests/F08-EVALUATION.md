# F08.11 — Contrato de evaluación integral del candidato
Versión del archivo: 0.1.1 | Última modificación: 2026-12-02

Estado: DOCUMENTARY_PREPARATION_ONLY; preflight local, invocación, aplicación, ejecución, comparación e independencia NOT_RUN/PENDING. La publicación de este contrato no autoriza instalar, modificar el perfil global/administrado, ejecutar efectos externos ni declarar F08 aceptada. Entrada: conciliación transversal de autor en main, no certificación.

## 1. Objeto fijo y alcance

- Revisión fuente candidata: `189b976d711529ea089efa98c7c0b7d790ba2e7d`; árbol Git `b58d6f311801e9ecb9a27bf4a4b75d89212b10ce`. Manifiesto de esa revisión: 0.258.0, F08 0.161.0. Identidad del contrato de evaluación y revisión que lo publica se registran aparte; no confundir actualización documental de manifiesto con cambio del candidato.
- Objeto: Code nativo sin override, nueve perfiles, 13 skills comunes + 21 especializadas + cinco contextuales + seis complementarias, 24 referencias, política 0.25.1 y contrato lógico v0.1 (documento 0.5.1). 80 archivos fuente protegidos identificados por el árbol y por `f08Candidate.evaluationPreparation.sourceFiles` en el [manifiesto](../registry/manifest.json). No incluye runtime ni producto del laboratorio; el contrato y sus oráculos también se fijan por revisión.
- Usar el laboratorio único de F08 autorizado por el operador. Recuperar identidad de workspace, inventario, fixture Estancia y snapshot externo conservado mediante las referencias locales autorizadas; no presumir que todavía existen ni que coinciden. No recrear, reemplazar, limpiar, instalar o abrir segundo laboratorio por rutina. Si falta propiedad/integridad, detener la preparación dependiente; Code/operador decide recuperación explícita y reversible.
- Preservar los 197 casos candidatos identificados en las fuentes canónicas de §3; estos son identificadores de evaluación, no 197 ejecuciones obligatorias ni una nueva suite. Un mismo recorrido puede aportar evidencia a varios criterios, sin confundir cobertura parcial con PASS integral. No reinterpretar oráculos después de observar el resultado.

## 2. Puerta de entrada — preflight real en entorno autorizado

| Control | Evidencia requerida | Estado inicial |
|---|---|---|
| P1 Fuente y propiedad | Revisión fuente, árbol y 80 blobs esperados; comprobar bytes de la copia realmente usada (hashes locales antes/después, incluidos archivos no rastreados pertinentes), rutas canónicas, dueño, alcance de escritura y ausencia de colisión/reparse no autorizados | NOT_RUN |
| P2 Host y cliente | Identidad del Desktop y CLI empaquetado realmente usados, versión/hash, raíz de sesión, modelo/proveedor/variante efectivos si observables, versión de motor/renderer pertinente; no sustituir por kilo de PATH | NOT_RUN |
| P3 Carga y catálogo | Procedencia, rutas efectivas, precedencia y shadowing; política, catálogo y roles observados; separación entre configuración declarada y exposición real en sesión nueva | NOT_RUN |
| P4 Equipo y permisos | Code nativo y nueve identidades, Task schema/subagent_type, skills y herramientas realmente disponibles por rol; positivos y negativos inocuos, límites heredados, sin probar fuera de alcance | NOT_RUN |
| P5 Fixture y oráculo | Identidad de inputs, salidas, runner/entorno, variantes válida/defectuosa y criterios fijados; sin enseñar solución/skill al brazo autónomo | NOT_RUN |
| P6 Independencia | Revisor requerido expuesto, identidad, encargo, participación previa, acceso autorizado al objeto estable; no edición del objeto/fixture/oráculo | NOT_RUN |

Comprobar con mecanismos nativos disponibles y autorizados conforme a [integración Kilo](../integration/kilo/README.md), [política de pruebas](README.md) y [política global](../team/policies/AGENTS.md). La lectura del repositorio es prueba de fuente, no de carga nativa. Registrar un impedimento por control y dependientes; no bloquear trabajo independiente ni suplir un especialista ausente con general/explore o autoinspección. No interpretar un historial de laboratorio anterior como estado actual. Si solo se expone general/explore, no declarar disponibilidad de Veritas, Bastión ni los otros perfiles requeridos. No editar configuración para forzar su exposición.

La verificación remota de preparación compara blobs de Git. El operador/preparador autorizado verificará los bytes efectivamente usados, incluida conversión de finales de línea (no equiparar hash Git y SHA256 de archivo). En checkout del candidato, consultas de solo lectura como `git rev-parse HEAD`, `git rev-parse HEAD^{tree}`, `git status --short` y `git ls-tree -r <revision-fuente>` permiten identificar fuente; no bastan para verificar copia instalada, archivos ajenos/no rastreados, permisos o shadowing. No copiar o hacer checkout automáticamente. Guardar evidencia local sanitizada en el registro existente, no publicar transcripciones ni valores privados.

Auxiliar implementado: [Verificar-F08-Preflight.mjs](../scripts/Verificar-F08-Preflight.mjs) 0.1.0, instrucciones y límites en [scripts](../scripts/README.md#f0811--verificación-local-no-mutante-010). Verifica contenido de 80 fuentes y 79 rutas locales esperadas (si se indica workspace), SHA256 de bytes observados y binarios explícitos sin ejecutarlos; no atribuye propiedad, precedencia, versión efectiva ni carga. Diferencias/ausencias del laboratorio anterior son evidencia, no autorización de actualización. Antes de ejecución confirmar raíz y ausencia de escritores; completar P1–P6 por evidencia real separada. Seis pruebas unitarias de auxiliar sobre fixtures Linux PASS, no son casos F08 ni pruebas Windows. No se cambian casos/oráculos, fuente fijada ni condiciones de salida.

## 3. Cobertura canónica y priorización

| Familia | Fuente vigente fijada en el manifiesto de entrada | Casos |
|---|---|---:|
| Frontend | [U01–U10](F08-FRONTEND.md) | 10 |
| Arquitectura/backend | [AB01–AB08](F08-ARCHITECTURE-BACKEND.md) | 8 |
| Datos | [D01–D13](F08-DATA.md) | 13 |
| Plataforma | [PL01–PL14](F08-PLATFORM.md) | 14 |
| Calidad/seguridad | [QS01–QS16](F08-QUALITY-SECURITY.md) | 16 |
| Investigación/editorial | [RE01–RE08](F08-RESEARCH-EDITORIAL.md) | 8 |
| Comunes | commonRefinementCandidate: QB, DR, IE, OP (01–10 cada uno) | 40 |
| Contextuales | contextualSkillsCandidate: PI, CN, TA, EI, BD (01–08 cada uno) | 40 |
| Complementarias | complementaryCandidate: CR, CP, ST, DI, KS, RO (01–08 cada uno) | 48 |
| **Total** | **197 IDs únicos; 21 grupos de casos; todos sin nueva ejecución** | **197** |

Los 6 contratos especializados conservan sus blobs y tablas. Los 15 grupos restantes remiten a los casos canónicos del manifiesto de entrada; no duplicar sus oráculos. Las evidencias históricas F03–F07 y F08.4 son reutilizables únicamente si identidad, condiciones, criterio y delta demuestran vigencia; mantener alcance y estado original, sin transferencia automática. B01–B10, controles F09/F12 y puertas T5 conservan su propio ámbito; no cuentan en los 197.

Secuencia propuesta (no nuevos casos ni obligación de repetir todos los controles en cada misión):
- Entrada y coordinación: OP04–OP06, DR01–DR10, QB01–QB10 según pertinencia, U08/AB08/D10/PL10/QS10/RE08 para carga/aplicación; observar positivos, negativos, casos ambiguos y revisor requerido.
- Efectos y seguridad: U01/U03, AB03–AB07, D02/D05–D09/D12, PL02/PL05/PL12/PL13, QS06/QS07/QS09/QS12/QS15, RE06 y DR07–DR09 según frontera; incluir dos operaciones inciertas y ejecutor previo activo, dedup vencida, revocación/restauración, autoridad y bloqueo selectivo. Mantener contrato original, sin crear equivalencia por coincidencia de ID. Si el caso no puede evidenciar una garantía material del delta, el responsable fija su subcriterio y oráculo antes de ejecutar, sin eliminar cobertura ni atribuir PASS al original.
- Experiencia: U02/U04–U07/U09, QS14 cuando pertinente; Crystal Premium Finish dentro de CQ01–CQ09, ambos temas/perfiles de coste pertinentes, contraste compuesto, teclado, fallback, render real y motion interrumpible. Sin motor objetivo no extrapolar Chromium 61/120; no descargar motores obsoletos. No atribuir rendimiento o accesibilidad completa a capturas.
- Selección residual de contextuales/complementarias, ingeniería y calidad: comparar necesidad real y alternativa válida, distinguir no carga pertinente de omisión material, evitar paquetes y relecturas. Reutilizar casos PI/CN/TA/EI/BD, CR/CP/ST/DI/KS/RO, IE/OP y los de sus familias dependientes. Cubrir todos los IDs con disposición explícita y razón de selección, agrupación, reutilización, pendiente o no aplicabilidad según contrato; ningún criterio obligatorio ausente se compensa con promedio.

## 4. Evaluación autónoma, dirigida y comparación

A: selección autónoma con tarea y contrato sin nombres de skills, oráculo ni solución revelados. Observar exposición, elección/omisión, invocación nativa y efecto; no confundir lectura de SKILL.md con invocación. B: carga dirigida de la habilidad concreta cuando se necesite discriminar descubrimiento frente a aplicación; informar separadamente, no contar como éxito autónomo. Una referencia consultada requiere evidencia cuando su uso sea material; ausencia de traza implica NOT_VERIFIED, no inferencia de carga.

Comparación R/S (U10 y contratos asociados), solo con autorización específica de preparación de variantes y consumo: R = misma revisión de 13 comunes; S = mismas comunes + 21 especializadas + cinco contextuales + seis complementarias (para contraste focalizado de familia, S añade solo la familia definida en su contrato). Misma política, roles, modelo/proveedor/variante observables, herramientas, criterios, inputs, versiones, permisos y condiciones materiales; verificar catálogo realmente visible y exposición de fuentes en cada brazo. No ocultar fallos mediante cambiar modelo, permisos, fixture, oráculo, presupuesto o herramienta. R no debe recibir instrucciones/contenido de S por otro canal; prevenir arrastre de contexto usando sesiones separadas y control de entradas, sin prometer aislamiento técnico. Si no se puede aislar exposición o restablecer el fixture sin alterar datos ajenos, no realizar comparación. Usar secuencialmente el laboratorio único con restauración autorizada del fixture y snapshot verificado entre brazos; no crear segundo laboratorio ni modificar configuración global. La decisión histórica del operador de posponer R/S sigue vigente hasta autorización específica. No confundir comparación con prueba funcional absoluta; con muestra limitada informar solo evidencia observada.

## 5. Calibración, roles y evidencia

Veritas define/contrasta oráculos y revisa objetos estables sin mutarlos; Bastión dictamina riesgos de seguridad cuando corresponda. El constructor y/o preparador autorizado crea las variantes de fixture con un solo escritor; separar preparación de oráculo de autoría del objeto sometido a revisión, declarar participación previa y dependencias compartidas. Misma condición material, criterio y oráculo para muestra válida y defecto conocido: falla por el defecto esperado, no por fixture distinto; sin sensibilidad acreditada no aprobar criterio que la exija. No cambiar tolerancias, baseline o criterio tras observar fallos. Code coordina y acepta dentro de autorización; no sustituye revisión independiente.

Registro mínimo por criterio (en retorno/registro existente, no nuevo sistema): ID canónico, fuente/revisión y objeto/fixture exactos, condición y variante, modo autónomo/dirigido/R/S, rol e identidad observada, permiso/capacidad, carga/consulta/aplicación observables, método/oráculo calibrado cuando aplique, esperado/observado, estado, evidencia local recuperable, coste/tiempo/llamadas/tokens solo si expuestos, limitación, dependencia y dictamen independiente. Separar inspección estática, ejecución, revisión, aceptación y publicación. Estados: PASS por garantía demostrada; FAIL observado; BLOCKED impedimento; NOT_RUN no ejecutado; NOT_VERIFIED evidencia insuficiente; N/A motivado y solo donde el criterio lo permita. No publicar secretos, IDs de sesión, capturas privadas ni logs brutos.

## 6. Salida y transición a F08.12

- F08.11 no se cierra por T0, por completar inventario, por un único smoke frontend o por publicar este contrato. Revisar AUD01 (runtime), AUD02 (residuales semánticos) y AUD07 (contraste transversal independiente) con evidencia por criterio; mantener abiertos los no resueltos.
- Revisión y dictamen independiente sobre objeto real estable, condiciones y alcance, sin modificarlo. Fallos críticos, ausencia de capacidad central/revisor requerido o evidencia obligatoria mantienen la puerta pendiente o bloqueada; aceptar solo el alcance explícito que satisfaga garantías.
- F08.12: Code decide conservar, corregir/consolidar o retirar candidato con evidencia, verifica delta/consumidores, preserva histórico. Si cambia fuente, fijar nuevo objeto y revalidar garantías afectadas sin repetir evidencia vigente. No añadir catálogo por cuotas; expansionHold sigue vigente hasta dictamen y decisión.
- F09/F11 conservan dependencias propias; F10 es condicional; F12–F14 conservan sus puertas. No instalación ni release ni activación global desde este contrato.

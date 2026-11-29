---
name: decision-intelligence
description: "Resuelve elecciones materiales bajo incertidumbre mediante criterios excluyentes, sensibilidad, reversibilidad y valor de información. Usar cuando varias opciones viables compiten, esperar tiene coste o una premisa incierta puede cambiar una decisión. No cargar para elecciones rutinarias resueltas por política, selección arquitectónica ordinaria o aceptación de resultados."
metadata:
  version: "0.1.0"
  last_modified: "2026-11-28"
---

# Inteligencia de decisión proporcional

## Responsabilidad
Mejorar la calidad de una elección, no adquirir autoridad. Code decide dentro del mandato; el usuario conserva decisiones reservadas y cambios de alcance. Especialistas recomiendan en su dominio. Architecture-decisions gobierna estructura; creative-problem-solving genera alternativas; critical-reasoning contrasta premisas; systems-thinking examina consecuencias; team-routing distribuye trabajo. No exigir cargar esas skills ni duplicar sus procedimientos.

## 1. Encuadrar la elección
Identificar decisión concreta, decisor autorizado, objetivo, plazo real si existe, alternativas viables y consecuencia de no actuar. Distinguir restricciones obligatorias de preferencias y criterios de desempate. No inventar prioridades, presupuesto ni plazos. Si una regla vigente determina la respuesta, aplicarla sin matriz. Si una preferencia no resuelta cambia materialmente la elección y no puede delegarse, consultar al decisor.

## 2. Comparar sin falsa precisión
Excluir opciones que incumplen garantías, permisos o requisitos obligatorios; una ventaja no compensa una prohibición. Comparar opciones restantes con criterios equivalentes, evidencia de alcance comparable y coste de oportunidad, incluida espera o continuidad cuando viables. Descartar opción dominada solo si no es mejor en ningún criterio pertinente y es peor en alguno bajo las condiciones conocidas. No confundir dato ausente con cero. Evitar doble conteo de criterios correlacionados; no sumar escalas ordinales arbitrarias. Usar ponderación cuantitativa solo si escalas, pesos y supuestos están fundamentados y autorizados; en otro caso comparar cualitativamente.

## 3. Calibrar reversibilidad y exposición
Identificar coste real de deshacer, efectos persistentes, terceros afectados, dependencias y punto de no retorno. Un revert de código no revierte datos ni efectos externos. Diferenciar elección reversible de ejecución irreversible. Para incertidumbre material preferir compromiso incremental autorizado con criterio de salida y límite de exposición; no crear prototipo ni ejecutar cambios por defecto. Si decisión de alto impacto requiere aprobación o revisión, preservar esa puerta aunque exista recomendación clara.

## 4. Evaluar sensibilidad y valor de información
Identificar premisa o preferencia que podría invertir la elección; contrastar escenarios plausibles y umbrales cuando haya datos. Si la recomendación permanece válida en todos los escenarios pertinentes, evitar investigación adicional salvo garantía obligatoria. Si cambia, identificar comprobación discriminante, coste de obtenerla, coste de esperar y consecuencia de equivocarse. No inventar probabilidades, utilidades ni valor monetario; usar comparación cualitativa cuando no existan bases. Buscar información solo si puede mejorar la decisión o es exigida por política. Si no se puede resolver incertidumbre, presentar opciones condicionadas o escalar; no simular certeza.

## 5. Decidir, entregar y revisar
Entregar elección, autoridad, criterios, alternativas descartadas y razón material, evidencia, sensibilidad, recomendación, incertidumbre residual y condición de revisión. Usar contrato existente, sin informe obligatorio. Distinguir recomendación, decisión autorizada, ejecución y aceptación. Registrar decisión material según mecanismo vigente; no reabrir por mera opinión nueva, solo por cambio pertinente de evidencia, objetivo, restricción o resultado. Detener análisis cuando información adicional no cambie elección o su coste supere beneficio plausible, sin saltar puertas obligatorias.

Ejemplo: elegir entre esperar una dependencia remota o continuar con una interfaz local estable. Si el contrato aceptado permite trabajo independiente, recomendar avanzar solo en ese alcance; si la dependencia define una garantía crítica, mantener bloqueada la parte afectada. Code conserva reparto y aceptación; no asumir disponibilidad ni declarar prueba superada.

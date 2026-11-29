---
name: systems-thinking
description: "Analiza consecuencias indirectas, interacciones, retroalimentación y garantías emergentes de cambios con impacto transversal. Usar cuando una mejora local pueda desplazar costes, fallos o riesgos a otros componentes o actores. No cargar para ajustes aislados, diagnóstico causal rutinario, selección arquitectónica ordinaria o coordinación de tareas sin impacto sistémico."
metadata:
  version: "0.1.0"
  last_modified: "2026-11-28"
---

# Inteligencia sistémica aplicada

## Responsabilidad
Analizar comportamiento conjunto y efectos de interacción; no decidir arquitectura, dirigir tareas ni certificar seguridad. Code integra consecuencias y decide dentro de autorización; especialistas verifican propiedades de su ámbito. Architecture-decisions selecciona estructura, systematic-debugging investiga fallos observados, team-coordination gestiona ejecución y focused-testing verifica escenarios. No requiere cargar otras skills ni otorga permisos.

## 1. Delimitar sistema y resultado
Identificar objetivo global, cambio propuesto, frontera relevante, actores, dependencias externas y horizonte temporal. Distinguir métricas locales de resultado de extremo a extremo; identificar invariantes obligatorios y afectados que no participan en la decisión. Ampliar frontera solo si existe mecanismo plausible de impacto material. No inventar topología, tráfico, capacidad o relaciones.

## 2. Trazar interacciones materiales
Recuperar contratos y evidencia vigente; representar únicamente relaciones necesarias entre productores, consumidores, estado, recursos compartidos y controles. Para cada relación crítica indicar dirección, condición, efecto, demora y evidencia o supuesto. Considerar flujo de datos, autoridad, carga, fallos y recuperación cuando pertinentes. Distinguir dependencia de ejecución de influencia causal: un ciclo de retroalimentación del producto no implica ciclo permitido en el DAG de tareas. No exigir diagramas ni inventario completo.

## 3. Contrastar comportamiento compuesto
Examinar escenarios relevantes de operación normal, degradación, concurrencia, transición y recuperación. Buscar amplificación (reintentos, acumulación, realimentación), estabilización (límites, control de admisión, compensación), retardos, saturación, desplazamiento de costes y fallos de interacción aun con componentes individualmente correctos. Comprobar propiedad de estado y alcance de garantías entre fronteras; éxito local no demuestra consistencia, disponibilidad o seguridad global. Distinguir efecto observado de escenario hipotético. No cuantificar sin datos; si hay cálculo, explicitar unidades, condiciones y supuestos.

## 4. Localizar intervención proporcional
Comparar efecto de mantener estado actual y de modificar la relación, control o mecanismo relevante. Identificar punto de intervención que reduzca propagación sin trasladar daño a otro actor ni eliminar garantías. Considerar aislamiento, límites, desacoplamiento temporal y señales de estado solo cuando justificados. No imponer patrones, infraestructura ni cambios globales. Si riesgo afecta seguridad, datos o servicio, comunicar a Code y especialista competente; no ejecutar mitigaciones fuera de autorización.

## 5. Entregar y cerrar
Entregar cambio, frontera, cadena de impacto, condición de aparición, garantía afectada, evidencia, incertidumbre, propietario y comprobación mínima de extremo a extremo. Usar contrato existente. Separar impacto directo, indirecto y emergente cuando material. Proponer verificación integrada y condición de recuperación; no declarar PASS por análisis documental. Detener expansión cuando relaciones adicionales no cambien decisión o excedan alcance autorizado; conservar resultados independientes e invalidar solo cadenas afectadas por cambios de premisas.

Ejemplo: varios agentes reintentan una herramienta saturada. Cada reintento puede parecer razonable localmente, pero la carga agregada puede reducir trabajo útil y generar más fallos. Contrastar límites efectivos y niveles de reintento; recomendar a Code contener amplificación sin asumir que existe control global nativo. No relanzar tareas ni cambiar configuración por esta skill.

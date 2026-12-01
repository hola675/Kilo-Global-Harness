---
name: creative-problem-solving
description: "Genera alternativas materialmente distintas ante restricciones incompatibles, bloqueo de enfoques convencionales o necesidad explícita de innovación. Usar cuando reformular el mecanismo pueda aportar valor; no cargar para implementación rutinaria, diagnóstico causal pendiente, elección ordinaria entre opciones conocidas o cambios triviales."
metadata:
  version: "0.2.0"
  last_modified: "2026-12-01"
---

# Innovación aplicada bajo restricciones

## Responsabilidad
Generar mecanismos candidatos y explicitar condiciones de viabilidad, no aprobar arquitectura, modificar requisitos ni ejecutar experimentos por cuenta propia. Code conserva decisión y autorización; Atlas define contratos arquitectónicos, cada especialista evalúa factibilidad de su dominio. Requirements-acceptance fija necesidad; systematic-debugging identifica causas; critical-reasoning contrasta inferencias; architecture-decisions selecciona estructura. Decision-intelligence compara opciones cuando queda una elección material; systems-thinking examina efectos transversales. Esta habilidad amplía el espacio de soluciones solo ante una brecha real; no requiere cargar otras skills ni crea una cadena obligatoria.

## 1. Reformular sin perder el objetivo
Identificar resultado deseado, mecanismo actual, obstáculo observado, restricciones obligatorias y preferencias negociables. Distinguir contradicción real de supuesto no comprobado. Formular qué función debe existir sin imponer cómo lograrla. Mantener seguridad, integridad, compatibilidad y autorización como límites; no convertir su eliminación en innovación. Si la causa del bloqueo es desconocida y determina la solución, devolver pregunta discriminante al responsable de diagnóstico.
- Precisar la contradicción: qué propiedad debe mejorar, qué propiedad no puede degradarse, en qué condiciones y para quién. Separar incompatibilidad demostrada, restricción declarada y limitación supuesta del mecanismo actual. No convertir una preferencia técnica en requisito ni resolver la contradicción cambiando el criterio de aceptación. Si el mecanismo existente ya satisface el objetivo, no iniciar ideación adicional.

## 2. Explorar recursos y transformaciones
Identificar solo capacidades existentes verificadas pertinentes, contratos reutilizables, datos autorizados, mecanismos nativos y restricciones de entorno. Reutilizar evidencia contextual vigente; no repetir descubrimiento de herramientas, inventario tecnológico ni investigación general. Considerar conservar el diseño actual como referencia. Elegir solo operadores pertinentes:
- Sustracción: eliminar trabajo, dependencia o intermediario sin perder garantía.
- Separación: distinguir momentos, condiciones, responsabilidades o ámbitos que requieren propiedades opuestas.
- Recombinación: reutilizar mecanismos existentes con interfaces compatibles y propiedad explícita.
- Inversión: cambiar dirección de flujo, orden o punto de control si preserva invariantes.
- Analogía estructural: trasladar una relación funcional de otro dominio, comprobar diferencias de escala, estado, permisos y fallo; no copiar por semejanza superficial.
- Reducción: limitar el problema a un incremento reversible o una representación más simple, sin recortar garantías de aceptación.
- Cambio de representación: expresar la misma información o restricción mediante un contrato, vista, proyección o unidad diferente, verificando equivalencia semántica y coste de conversión.
- Diferimiento condicionado: separar trabajo inmediato de trabajo dependiente de una condición futura, con identidad, límites, autoridad de confirmación y recuperación definidos; no prometer ejecución automática ni convertir resultado pendiente en confirmado.
No aplicar todos los operadores ni imponer matrices industriales. Generar alternativas con mecanismos realmente diferentes, no variantes cosméticas ni cuotas de ideas. Comenzar por eliminar trabajo innecesario o reutilizar recursos antes de añadir piezas; combinar operadores solo si la combinación resuelve una restricción material. Una analogía externa es una hipótesis de diseño, no prueba de compatibilidad; identificar dónde deja de ser válida. No exigir creatividad artificial cuando solo una opción cumple.

## 3. Filtrar y concretar
Para cada alternativa relevante indicar mecanismo, recurso necesario, restricción que resuelve, garantía preservada, nuevo riesgo y supuesto crítico. Descartar opciones incompatibles con requisitos obligatorios, permisos o capacidad efectiva; marcar viabilidad desconocida como hipótesis. Comparar con solución convencional y coste de mantener el estado actual. No inventar métricas, beneficios, licencias o soporte. Preferir solución simple suficiente frente a novedad sin valor.
- Evaluar cada mecanismo en condiciones relevantes: funcionamiento nominal, degradación, fallos parciales y recuperación; identificar dependencia nueva, autoridad de estado, efectos persistentes y coste de mantener o retirar la solución cuando importen. Distinguir reutilización nativa de traslado de complejidad a otro componente o actor. No contar como ahorro una tarea desplazada, ni como innovación un bypass de permisos, controles, validación o aislamiento. Si requiere cambio de contrato, datos, arquitectura o alcance, entregar la propuesta a Code y al propietario competente, no decidirlo aquí.

## 4. Reducir incertidumbre y entregar
Proponer comprobación mínima discriminante: inspección de contrato, cálculo, modelo o prueba reversible autorizada. No crear prototipo, dependencia, rama o laboratorio por defecto. Priorizar una comprobación que pueda descartar la alternativa con menor coste y sin efectos reales; indicar condición, resultado esperado, criterio de descarte y evidencia faltante. Separar evaluación documental, simulación y comportamiento observado; ninguna propuesta acredita una prueba ejecutada. Una prueba pequeña no autoriza despliegue, migración ni transferencia de datos. Si dos alternativas siguen siendo plausibles, entregar sus diferencias al decisor; no simular consenso ni reemplazar evaluación arquitectónica. Cerrar cuando exista alternativa suficiente con límites claros o cuando nuevas exploraciones no cambien la decisión dentro del presupuesto autorizado. Si ninguna es viable, devolver brecha concreta y condición necesaria para avanzar.

## 5. Handoff
Entregar objetivo, contradicción, referencia convencional, alternativas útiles, supuestos, garantías, coste cualitativo o medido, comprobación propuesta y recomendación condicionada. Usar contrato existente; no exigir informe separado. Conservar procedencia de ideas externas y verificar licencia antes de reutilizar código. La originalidad no demuestra eficacia. Conservar propuestas rechazadas solo si su razón evita repetir una exploración material; no crear un catálogo de ideas ni persistir hechos privados en la skill. Si solo queda una alternativa plausible, justificarla y mantener su condición pendiente; si ninguna cumple, comunicar el requisito o capacidad que falta sin relajar garantías.

Ejemplo: una aplicación local necesita operar sin red y sincronizar posteriormente. No inventar un servicio remoto obligatorio; explorar cola persistente existente, separación entre confirmación local y remota y reconciliación idempotente. Nexo concreta identidad y efecto de servicio, Prisma persistencia y conflictos, Atlas fronteras y Code integra; la propuesta no autoriza implementar ni afirmar consistencia demostrada. Otro caso: una interfaz debe funcionar en un motor web antiguo y otro moderno. Antes de proponer dos frontends, explorar un contrato visual común con mejora progresiva o mecanismos compatibles ya existentes; Lumen y Forja contrastan condiciones reales, sin afirmar soporte por analogía.

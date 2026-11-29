---
name: creative-problem-solving
description: "Genera alternativas materialmente distintas ante restricciones incompatibles, bloqueo de enfoques convencionales o necesidad explícita de innovación. Usar cuando reformular el mecanismo pueda aportar valor; no cargar para implementación rutinaria, diagnóstico causal pendiente, elección ordinaria entre opciones conocidas o cambios triviales."
metadata:
  version: "0.1.0"
  last_modified: "2026-11-28"
---

# Innovación aplicada bajo restricciones

## Responsabilidad
Generar conceptos viables, no aprobar arquitectura, modificar requisitos ni ejecutar experimentos por cuenta propia. Code conserva decisión y autorización; Atlas define contratos arquitectónicos, cada especialista evalúa factibilidad de su dominio. Requirements-acceptance fija necesidad; systematic-debugging identifica causas; critical-reasoning contrasta inferencias; architecture-decisions selecciona estructura. No requiere cargar esas skills ni crea una cadena obligatoria.

## 1. Reformular sin perder el objetivo
Identificar resultado deseado, mecanismo actual, obstáculo observado, restricciones obligatorias y preferencias negociables. Distinguir contradicción real de supuesto no comprobado. Formular qué función debe existir sin imponer cómo lograrla. Mantener seguridad, integridad, compatibilidad y autorización como límites; no convertir su eliminación en innovación. Si la causa del bloqueo es desconocida y determina la solución, devolver pregunta discriminante al responsable de diagnóstico.

## 2. Explorar recursos y transformaciones
Inventariar capacidades existentes verificadas, contratos reutilizables, datos autorizados, mecanismos nativos y restricciones de entorno. Considerar conservar el diseño actual como referencia. Elegir solo operadores pertinentes:
- Sustracción: eliminar trabajo, dependencia o intermediario sin perder garantía.
- Separación: distinguir momentos, condiciones, responsabilidades o ámbitos que requieren propiedades opuestas.
- Recombinación: reutilizar mecanismos existentes con interfaces compatibles y propiedad explícita.
- Inversión: cambiar dirección de flujo, orden o punto de control si preserva invariantes.
- Analogía estructural: trasladar una relación funcional de otro dominio, comprobar diferencias de escala, estado, permisos y fallo; no copiar por semejanza superficial.
- Reducción: limitar el problema a un incremento reversible o una representación más simple.
No aplicar todos los operadores ni imponer matrices industriales. Generar alternativas con mecanismos realmente diferentes, no variantes cosméticas ni cuotas de ideas.

## 3. Filtrar y concretar
Para cada alternativa relevante indicar mecanismo, recurso necesario, restricción que resuelve, garantía preservada, nuevo riesgo y supuesto crítico. Descartar opciones incompatibles con requisitos obligatorios, permisos o capacidad efectiva; marcar viabilidad desconocida como hipótesis. Comparar con solución convencional y coste de mantener el estado actual. No inventar métricas, beneficios, licencias o soporte. Preferir solución simple suficiente frente a novedad sin valor.

## 4. Reducir incertidumbre y entregar
Proponer comprobación mínima discriminante: inspección de contrato, cálculo, modelo o prueba reversible autorizada. No crear prototipo, dependencia, rama o laboratorio por defecto. Si dos alternativas siguen siendo plausibles, entregar sus diferencias al decisor; no simular consenso ni reemplazar evaluación arquitectónica. Cerrar cuando exista alternativa suficiente con límites claros o cuando nuevas exploraciones no cambien la decisión dentro del presupuesto autorizado. Si ninguna es viable, devolver brecha concreta y condición necesaria para avanzar.

## 5. Handoff
Entregar objetivo, contradicción, referencia convencional, alternativas útiles, supuestos, garantías, coste cualitativo o medido, comprobación propuesta y recomendación condicionada. Usar contrato existente; no exigir informe separado. Conservar procedencia de ideas externas y verificar licencia antes de reutilizar código. La originalidad no demuestra eficacia.

Ejemplo: una aplicación local necesita operar sin red y sincronizar posteriormente. No inventar un servicio remoto obligatorio; explorar cola persistente existente, separación entre confirmación local y remota y reconciliación idempotente. Prisma y Atlas validan contratos, conflictos y recuperación; la propuesta no autoriza implementar ni afirmar consistencia demostrada.

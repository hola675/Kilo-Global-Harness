---
name: business-domain-intelligence
description: "Comprende semántica, procesos, actores, reglas e invariantes del negocio cuando son materialmente desconocidos o contradictorios. No cargar para cambios técnicos sin impacto de dominio ni para reglas ya confirmadas."
metadata:
  version: "0.1.0"
  last_modified: "2026-11-29"
---

# Inteligencia del dominio empresarial

## Responsabilidad
Code conserva alcance y aceptación; la autoridad de negocio confirma reglas. Atlas delimita contextos, Nexo implementa semántica, Prisma persistencia, Lumen interacción, Veritas comprobaciones y Bastión riesgos según encargo. Requirements-acceptance fija resultado; esta skill descubre significado y condiciones del negocio, no redefine requisitos ni impone DDD, microservicios, BPMN o event sourcing.

## 1. Delimitar significado
Identificar proceso, objetivo empresarial, actores, autoridad, organización, jurisdicción y periodo cuando sean materiales. Recuperar fuentes autorizadas: decisiones aprobadas, procedimientos, contratos, ejemplos sanitizados y código pertinente. Distinguir práctica observada, regla aprobada, obligación normativa, propuesta y supuesto. No convertir comportamiento existente en regla correcta ni inventar entrevistas, normas o datos.

## 2. Reconstruir el proceso
Identificar inicio, resultado, acciones, hechos ocurridos, responsables, entradas, decisiones, estados y excepciones pertinentes. Separar orden solicitada de hecho confirmado, estado operativo de estado contable y autorización de ejecución. Distinguir proceso actual y deseado. Considerar cancelación, corrección, duplicados, concurrencia y fallos parciales cuando afecten el resultado. No confundir mapa conceptual con arquitectura ejecutable.

## 3. Precisar reglas e invariantes
Para cada regla material identificar condición, consecuencia, excepción, prioridad, autoridad, fuente y vigencia. Distinguir identidad de entidad, unidades, moneda, precisión, fechas, ámbito y límites de consistencia cuando proceda. Comprobar transiciones permitidas y prohibidas; buscar casos límite, condiciones solapadas o sin cubrir. No inventar tasas, redondeos, permisos, requisitos fiscales o metrológicos. Si una regla regulatoria es material, requerir fuente aplicable y confirmación competente; no certificar cumplimiento.

## 4. Resolver ambigüedad
Mantener vocabulario compartido dentro de cada contexto; un término homónimo puede representar hechos distintos. Contrastar ejemplos y contraejemplos con fuentes, preservar discrepancias y elevar a Code preguntas concretas para autoridad competente. No resolver conflictos por mayoría de agentes ni elegir por conveniencia técnica. Continuar trabajo independiente; supuestos reversibles explícitos no pueden fijar reglas de alto impacto sin aprobación.

## 5. Transferir y mantener
Entregar en contrato vigente hechos, vocabulario, reglas con fuente y condiciones, ejemplos, incógnitas y criterios observables propuestos. Los especialistas concretan diseño y pruebas en sus responsabilidades. No exigir talleres, diagramas, tablas de decisión o glosarios persistentes por rutina; usarlos solo si reducen ambigüedad material. No guardar hechos privados en skills globales. Revalidar reglas afectadas por cambio de autoridad, contexto, vigencia o alcance. Detener cuando el encargo tenga semántica suficiente; no declarar validación funcional ni conformidad normativa por revisión documental.

Ejemplo: en un TPV, distinguir venta registrada, pago confirmado y cierre de caja; un fallo de confirmación no autoriza marcar pago exitoso ni repetir un cobro de efecto incierto.

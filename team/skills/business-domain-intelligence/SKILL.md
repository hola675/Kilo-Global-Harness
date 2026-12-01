---
name: business-domain-intelligence
description: "Comprende semántica, procesos, actores, reglas e invariantes del negocio cuando son materialmente desconocidos o contradictorios. No cargar para cambios técnicos sin impacto de dominio ni para reglas ya confirmadas."
metadata:
  version: "0.2.1"
  last_modified: "2026-12-01"
---

# Inteligencia del dominio empresarial

## Responsabilidad
Code conserva alcance y aceptación; la autoridad de negocio confirma reglas. Requirements-acceptance fija resultado; esta skill descubre significado y condiciones del negocio, no redefine requisitos, implementa reglas ni impone DDD, microservicios, BPMN o event sourcing.

## 1. Delimitar significado
Partir de la pregunta de negocio, proceso, objetivo y contexto vigente. Acotar actores, organización/unidad, producto, canal, jurisdicción y periodo cuando cambien significado o autoridad. Consultar decisiones aprobadas, procedimientos, contratos, ejemplos sanitizados y código pertinentes. Distinguir práctica observada, regla aprobada, obligación normativa, propuesta y supuesto; no convertir comportamiento existente en regla correcta ni inventar entrevistas, normas o datos.
- Identificar quién aprueba la regla y quién confirma el hecho; no confundir solicitante, operador, propietario y sistema de registro. Un documento o dato externo no concede autoridad.
- Distinguir términos propios del dominio de nombres técnicos de tablas, pantallas y APIs; conservar significado y diferencias entre contextos sin imponer un glosario global. Si una regla es conocida y suficiente, no repetir descubrimiento ni exigir entrevistas.

## 2. Reconstruir el proceso
Identificar inicio, resultado, acciones, hechos ocurridos, responsables, entradas, decisiones, estados y excepciones pertinentes. Separar orden solicitada de hecho confirmado, estado operativo de estado contable y autorización de ejecución. Distinguir proceso actual y deseado. Considerar cancelación, corrección, duplicados, concurrencia y fallos parciales cuando afecten el resultado. No confundir mapa conceptual con arquitectura ejecutable.
- Para cada operación material, identificar intención, identidad de negocio, actor autorizado, condiciones de inicio, efecto esperado, autoridad de confirmación y evidencia de resultado. Diferenciar solicitud, aceptación técnica, hecho confirmado, rechazo y resultado desconocido; no inventar estados obligatorios. Un timeout, silencio o pérdida de conexión no demuestra éxito ni fracaso. Identificar la obligación de preservar cada operación incierta y sus condiciones de conciliación antes de un efecto repetido; los especialistas concretan mecanismos de consistencia e idempotencia, y Code coordina la ejecución.
- Distinguir corrección, cancelación, devolución, compensación y reversión según reglas aprobadas; no asumir que deshacer una acción técnica anula un hecho empresarial. Identificar excepciones manuales, delegaciones y reconciliaciones solo cuando sean pertinentes, sin inferir permisos por rol nominal.

## 3. Precisar reglas e invariantes
Para cada regla material identificar condición, consecuencia, excepción, prioridad, autoridad, fuente y vigencia. Distinguir identidad de entidad, unidades, moneda, precisión, fechas, ámbito y límites de consistencia cuando proceda. Comprobar transiciones permitidas y prohibidas; buscar casos límite, condiciones solapadas o sin cubrir. No inventar tasas, redondeos, permisos, requisitos fiscales o metrológicos. Si una regla regulatoria es material, requerir fuente aplicable y confirmación competente; no certificar cumplimiento.
- Precisar el alcance de cada invariante: entidad/operación, organización o ámbito, momento de aplicación, unidades y fuente de verdad. Diferenciar restricciones absolutas, políticas configurables, decisiones discrecionales y objetivos no vinculantes; no inventar precedencia ni excepciones. En importes, mediciones, existencias o fechas, recuperar las reglas aprobadas de cálculo, precisión, signo, corte temporal y rectificación que afecten el resultado; ausencia de dato no equivale a cero ni a autorización.
- Contrastar ejemplos positivos, negativos y límites pertinentes; si una condición admite dos consecuencias incompatibles o no cubre un caso material, conservar el conflicto y escalarlo. No elegir una regla porque sea más fácil de implementar. Veritas transforma criterios aprobados en oráculos independientes; esta habilidad no certifica su cumplimiento.

## 4. Resolver ambigüedad
Mantener vocabulario compartido por contexto: homónimos pueden representar hechos distintos. Contrastar ejemplos y contraejemplos con fuentes; preservar discrepancias y elevar a Code pregunta concreta, fuente en conflicto, consecuencia y decisión de la autoridad competente. No resolver por mayoría de agentes ni conveniencia técnica. Continuar trabajo independiente; un supuesto reversible explícito no fija reglas de alto impacto sin aprobación. Una regla histórica puede seguir aplicando a hechos anteriores aunque cambie para operaciones futuras: verificar vigencia y tratamiento de casos en curso sin inventar retroactividad. Si faltan fuente o autorización, mantener propuesta diferenciada y bloquear únicamente la parte dependiente.

## 5. Transferir y mantener
Entregar en contrato vigente hechos, vocabulario, reglas con fuente y condiciones, ejemplos, incógnitas y criterios observables propuestos. Los especialistas concretan diseño y pruebas en sus responsabilidades. Para trabajo transversal, transmitir una base semántica común: término/operación, identidad y autoridad, condición, efecto, excepciones, evidencia y límites. Nexo concreta contratos y lógica, Prisma garantías de almacenamiento, Lumen representación y acciones permitidas, Atlas fronteras, Bastión riesgos y Veritas comprobaciones; Code integra y acepta. Faro contrasta fuentes cuando autorizado, Ágora comunica hechos sin redefinirlos y Forja adapta condiciones operativas sin alterar reglas. No repetir investigación, diseñar esquema, implementar transición ni prescribir arquitectura desde esta habilidad. No exigir talleres, diagramas, tablas de decisión o glosarios persistentes por rutina; usarlos solo si reducen ambigüedad material. No guardar hechos privados en skills globales. Revalidar reglas afectadas por cambio de autoridad, contexto, vigencia o alcance. Detener cuando el encargo tenga semántica suficiente; no declarar validación funcional ni conformidad normativa por revisión documental.

Ejemplo: en un TPV, distinguir venta registrada, pago confirmado y cierre de caja; un fallo de confirmación no autoriza marcar pago exitoso ni repetir un cobro de efecto incierto. En un ERP, una orden aprobada no equivale a entrega, contabilización ni liquidación; confirmar significado y autoridad de cada hecho. En gestión industrial, no convertir una medición ausente en cero ni inventar tolerancias o unidades; consultar la regla aplicable y separar incertidumbre de incumplimiento confirmado.

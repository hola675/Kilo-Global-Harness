---
name: critical-reasoning
description: "Contrasta afirmaciones materiales, supuestos, inferencias y evidencia contradictoria mediante hipótesis discriminantes y verificadores adecuados. Usar cuando una conclusión incierta condiciona una decisión, existen fuentes incompatibles o una explicación convincente carece de respaldo. No cargar para hechos comprobados, revisión rutinaria, diagnóstico causal ya cubierto o aceptación ordinaria."
metadata:
  version: "0.1.0"
  last_modified: "2026-11-28"
---

# Inteligencia de contraste crítico

## Responsabilidad
Cada agente contrasta conclusiones de su ámbito; Code resuelve discrepancias de integración y aceptación. Faro aporta fuentes cuando autorizado; Veritas y Bastión conservan revisión independiente según política. Esta habilidad examina la validez de una inferencia, no sustituye requirements-acceptance, systematic-debugging, focused-testing, code-review ni threat-modeling. No concede permisos ni obliga a cargar otras skills.

## 1. Delimitar la afirmación
Expresar la conclusión material, objeto, revisión, condiciones y consecuencia si fuera falsa. Separar observación directa, información reportada, inferencia, hipótesis y preferencia. Identificar premisas indispensables y datos ausentes; no exigir certeza absoluta para decisiones reversibles. Si evidencia existente basta y no hay contradicción material, cerrar sin ritual adicional.

## 2. Construir contraste discriminante
Identificar una explicación alternativa plausible cuando pueda cambiar la conclusión; incluir error de medición, alcance, identidad, versión o causalidad si pertinente. No fabricar oposición ni asignar probabilidades sin base. Formular qué observación distinguiría alternativas y qué resultado refutaría la conclusión inicial. Priorizar comprobación barata, autorizada y de alto valor informativo; no repetir la misma consulta con otras palabras si no aporta evidencia.

## 3. Comprobar calidad y alcance
Preferir evidencia primaria del objeto real y revisión pertinente; comprobar procedencia, fecha, condiciones, independencia y cobertura. Varias fuentes derivadas de una misma observación no son confirmaciones independientes. Separar ausencia de evidencia de evidencia de ausencia; una búsqueda incompleta no demuestra inexistencia. Para resultados formales usar verificador determinista autorizado cuando disponible; para juicios abiertos usar criterios explícitos y evidencia contextual. Un modelo distinto, consenso o explicación extensa no equivale a oráculo. No enviar datos a terceros ni ejecutar mutaciones para probar hipótesis sin autorización.

## 4. Resolver sin bucles
Comparar observaciones con predicciones y actualizar solo las premisas afectadas. Conservar resultados válidos; no cambiar conclusión correcta por mera presión de autocrítica. Si nueva evidencia contradice una fuente, resolver identidad y alcance antes de descartarla. Clasificar conclusión como respaldada en condiciones observadas, provisional, refutada o indeterminada; no convertir esta clasificación en PASS de prueba. Si ninguna comprobación disponible distingue alternativas, declarar incertidumbre y consecuencia, recomendar decisión reversible o escalar a Code según riesgo. Detener al resolver criterio o agotar comprobaciones útiles autorizadas; no imponer rondas de reflexión ni votaciones.

## 5. Entregar y preservar
Comunicar afirmación, evidencia localizable, premisa crítica, alternativa material, comprobación y resultado, límite y siguiente acción si necesario. Usar contrato existente, no informe separado por rutina. No publicar razonamiento privado ni transcripciones; entregar justificación verificable y concisa. Invalidar conclusión solo al cambiar premisa o evidencia pertinente. La aceptación final y revisión independiente siguen sus propias puertas.

Ejemplo: una API devuelve éxito pero el recurso no aparece. Contrastar identidad del destino, alcance de lectura y estado persistido mediante consulta autorizada; no inferir escritura exitosa ni repetir mutación. Si no se distingue retraso de fallo, conservar efecto incierto y entregar bloqueo focalizado.

---
name: performance-profiling
description: "Diagnostica y optimiza rendimiento con evidencia: latencia, throughput, CPU, memoria, I/O, red, render, arranque y recursos limitados. Usar ante problema medible, regresión o presupuesto de rendimiento material o diagnóstico de observabilidad asociado; fija baseline, perfiles, hipótesis, cambio focalizado y medición comparable. No cargar para optimización especulativa, error funcional sin impacto medido, diseño visual aislado ni introducir telemetría por defecto."
metadata:
  version: "0.2.0"
  last_modified: "2026-11-30"
---

# Rendimiento: medir, aislar y verificar

## Alcance
Forja dirige diagnóstico de plataforma y medición asignados; Lumen posee render/UX, Nexo servicio, Prisma consultas, Atlas arquitectura. Code asigna escritor y acepta; Veritas revisa evidencia. No conceder profiler, acceso a procesos, telemetría, permisos, red o producción. No optimizar a costa de garantías funcionales, seguridad, accesibilidad o datos.

## 1. Fijar objetivo y condiciones
Identificar operación, síntoma, presupuesto acordado y criterio observable, usuario/dispositivo, versión, escenario, datos y carga, temperatura/energía, red y estado de caché cuando importen. Distinguir percepción, estimación y medida. No inventar SLO ni extrapolar hardware. Consultar [inteligencia de rendimiento](references/performance-intelligence.md) si problema material y lectura autorizada; elegir herramienta existente de menor coste. Establecer baseline antes de mutar cuando posible; si falta, no fabricar comparación.

## 2. Medir y localizar
Separar latencia total y componentes (inicio, UI, IPC, servicio, consulta, red), utilización, saturación y errores de recursos; distinguir espera de CPU activa. Elegir instrumento según hipótesis: temporización, métricas de proceso, sampling, trazas, plan de consulta o captura de render cuando disponible. Verificar unidades/intervalo y si profiler altera carga; proteger datos y no exportar trazas sin permiso. No confundir porcentaje CPU de un núcleo con capacidad total, memoria virtual con residente, estimación con tiempo real o FPS aislado con fluidez. Registrar muestra, entorno y ruido; perfil no demuestra causa sin contraste.

## 3. Formular hipótesis y corregir
Relacionar hallazgo con cuello de botella reproducible, elegir prueba discriminante; separar hipótesis de causa demostrada. Priorizar mayor efecto observado y menor cambio; transferir corrección a dueño de componente por Code, sin escritura simultánea. No añadir caché, paralelismo, índices, colas, hilos, GPU, servicio de observabilidad o nueva dependencia por moda. Considerar invalidez de caché, contención, memoria/energía, coste de escritura, errores, cola y accesibilidad. Mantener respuesta correcta, autorización, durabilidad y semántica; no degradar garantía para mejorar número. No limpiar caché global ni terminar procesos ajenos por rutina.

## 4. Comparar y controlar regresión
Medir antes/después en condiciones equivalentes, misma operación y carga representativa, distinguir frío/caliente, número de muestras y distribución pertinente (percentiles solo si muestra lo permite). Repetir según variabilidad y coste, no inventar mejora si falta baseline o medición comparable. Considerar sesgo de instrumentación, compilación debug/release, alimentación y thermal throttling. Probar corrección funcional y límites afectados; si trade-off, comunicar a Code. No afirmar rendimiento en dispositivo no probado.

## 5. Verificar y entregar
Entregar hipótesis, método, versiones, condiciones y medidas reales, perfiles sanitizados/referencias, causa y cambio, comparación y regresiones, límites y siguientes pasos. Si no hay profiler o capacidad de ejecución, dar diagnóstico condicionado y plan, NOT_RUN/NOT_VERIFIED. No declarar causa ni ganancia por inspección estática. Evitar telemetría persistente por defecto; revisión independiente posterior.

## 6. Performance & Observability Intelligence
Consultar sección A de performance-intelligence para presupuestos, instrumentación, profiling, benchmarking y análisis de regresión materiales. Definir operación y carga representativas, unidades, muestra, baseline, presupuesto acordado y frontera de instrumentación. Elegir herramienta disponible por hipótesis, correlacionar recursos y latencia, medir antes/después y verificar garantías funcionales. Diferenciar medición local, trazas temporales y telemetría persistente; no imponer agente, proveedor, dashboard o exportación. Delegar correcciones por Code al propietario correspondiente y preservar revisión independiente.

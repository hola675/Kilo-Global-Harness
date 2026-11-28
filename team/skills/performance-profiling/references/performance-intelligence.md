# Forja — selección de métricas e instrumentos
Versión del archivo: 0.1.0 | Última modificación: 2026-11-28

Referencia propia de performance-profiling. No instala profilers ni autoriza instrumentación. Seleccionar recurso y síntoma; usar solo herramienta existente autorizada.
| ID | Síntoma | Evidencia discriminante |
|---|---|---|
| PF01 | CPU alta | Tiempo/intervalo y núcleos, sampling por proceso/hilo, utilización vs saturación |
| PF02 | Lentitud con CPU baja | Espera, bloqueo, I/O, red, cola o dependencia; no optimizar código activo sin evidencia |
| PF03 | Memoria creciente | Memoria residente/heap, presión y retención bajo operación repetida; no confundir caché útil con fuga |
| PF04 | Disco/DB lento | I/O, latencia, locks, consulta y plan, efecto de índices y coste de escritura |
| PF05 | Red irregular | Latencia DNS/conexión/TLS/protocolo, retransmisión, proxy y tiempo de aplicación; no relajar seguridad |
| PF06 | UI con saltos | Frame timing, trabajo hilo principal, layout/paint, IPC; reduced motion y dispositivo real |
| PF07 | Arranque/instalación lento | Etapas, frío/caliente, dependencias y recursos; separar build de ejecución |
| PF08 | Hardware limitado | RAM, CPU, almacenamiento, energía y temperatura; medir en target, no extrapolar equipo potente |

Usar método de utilización/saturación/errores como mapa de recursos, no diagnóstico automático. Flame graphs muestran distribución de muestras según captura; anchura no equivale necesariamente a tiempo de reloj ni prueba causal. En Windows, Linux, Android o WebView elegir instrumento soportado por versión; no instalar ni elevar por rutina. Plan de consulta estimado no prueba rendimiento; EXPLAIN ANALYZE puede ejecutar operación, coordinar con Prisma y usar destino autorizado. Medir mismas condiciones y declarar tamaño de muestra, unidad, ruido, frío/caliente y límites. No usar datos personales ni enviar perfiles a servicios externos sin autorización. Si no hay medidas, no presentar puntuación o porcentaje inventado.

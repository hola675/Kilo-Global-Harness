# Forja — inteligencia de compilación y entrega
Versión del archivo: 0.1.0 | Última modificación: 2026-11-28

Referencia propia de devops-ci. Catálogo condicional, sin proveedor obligatorio.
| Contexto | Patrón y límite |
|---|---|
| Desarrollo local | Build fijado y comandos de proyecto; no añadir CI si no aporta |
| PR no confiable | Validar sin secretos ni permisos de escritura; no ejecutar head en job privilegiado |
| Multiplataforma | Matriz de targets reales, artefactos separados, distinguir build de instalación |
| Dependencias | Lockfile, fuente y revisión; fijación requiere actualización controlada |
| Caché | Claves por entorno/revisión/lockfile y frontera de confianza; nunca evidencia de build |
| Distribución | Hash, identidad y procedencia, firma si autorizada; no confundir hash con autenticidad |
| Promoción | Mismo artefacto verificado, entorno y gate explícitos; no publicar al modificar YAML |
| Despliegue | Salud real, compatibilidad y recuperación; estrategia proporcional, no imponer orquestador |

En GitHub Actions revisar permisos efectivos, tokens, secretos, eventos y ejecución de entradas no confiables, incluidos artefactos de workflow previo. Un tag mutable no fija identidad; SHA completo requiere procedencia comprobada. actionlint u otro checker puede detectar errores de workflow, no certifica seguridad ni runtime; usar solo si disponible y autorizado. Pinning no garantiza ausencia de vulnerabilidades. Si contenedores están aprobados, revisar digest, usuario, dependencias, persistencia y límites; no incorporar Docker por defecto.
Antes de publicar/desplegar verificar autorización y revisión, origen/target del artefacto, entorno, migración, salud y parada; proteger credenciales y no emitirlas. Entrega: identidad y gates por etapa, PASS/FAIL/NOT_RUN/BLOCKED con evidencia y límites. No activar nuevos efectos durante revisión documental.

# Forja — inteligencia de compilación y entrega
Versión del archivo: 0.2.0 | Última modificación: 2026-11-30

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

## A. Build & Dependency Engineering — construcción y resolución 0.1.0

### Identidad y grafo efectivo
Registrar revisión y estado del árbol, comandos canónicos del proyecto, SO/arquitectura/target, ejecutables efectivos y versiones, gestor, manifiestos, lockfiles, perfiles, features, variables no sensibles, toolchain, SDK, compilador/linker y fuentes de paquetes. Distinguir dependencia directa, transitiva, de desarrollo, build y runtime; detectar restricciones incompatibles, duplicados relevantes y requisitos nativos sin forzar deduplicación. Para monorepos identificar raíz, workspaces y lockfile propietario; no mezclar gestores ni regenerar lockfiles por conveniencia. Revisar procedencia, integridad, licencias y scripts de instalación según alcance con Bastión; fijar versión no equivale a confianza. No ejecutar código de dependencias no confiables con secretos o privilegios.

### Selección por ecosistema
- JavaScript: distinguir runtime Node y gestor npm/pnpm u otro ya elegido; verificar configuración efectiva, lockfile y versión del gestor. npm ci exige manifiesto y lockfile compatibles y reemplaza node_modules: usar solo en entorno autorizado; pnpm con lockfile congelado según versión/configuración. Distinguir resolución, descarga, scripts de ciclo de vida, módulos nativos y bundler. No cambiar de gestor ni añadir paquetes para ocultar fallo.
- Rust: inspeccionar toolchain/target, Cargo.lock, features, fuentes, linker y dependencias del sistema; distinguir cargo build --locked de --offline; --frozen combina ambos cuando aplica. Offline exige insumos suficientes; no afirmar éxito por caché parcial. No cambiar features, target o toolchain sin evaluar impacto. No desactivar validación TLS.
- Python: identificar intérprete efectivo, entorno virtual, gestor y formato de lock/requirements existente, versión Python y ABI de wheels; distinguir wheel de sdist y dependencias de build aislado. Requirements sin fijación completa y hashes no equivale a lock reproducible; pip --require-hashes requiere conjunto compatible y fijado según contrato. No instalar globalmente ni imponer otro gestor.
- Nativo: distinguir compilador, linker, SDK/sysroot, arquitectura host/target, bibliotecas y ABI. Para C/C++ u otros ecosistemas utilizar configuración canónica y generador existente; no sustituir toolchain ni flags por analogía. Para Tauri consultar desktop-tauri ante requisitos específicos del target.

### Diagnóstico causal y red limitada
Clasificar fallo en preflight, resolución, descarga (DNS/proxy/TLS/registro), preparación o script de build, compilación, enlace, empaquetado o prueba. Conservar primer error causal y evidencia sanitizada; distinguir síntomas secundarios. Comparar configuración del proceso afectado, no de otro shell; usar habilidades de host si se requiere diagnóstico de red. No ejecutar actualizaciones masivas, borrar lockfiles, reinstalar runtimes o deshabilitar certificados por descarte. Para conectividad/energía irregular, inventariar insumos faltantes, caché aprobada y artefactos reutilizables con identidad y hash; preparar descarga autorizada por etapas, preservar checkpoints y verificar completitud por target. No usar caché de origen desconocido ni publicar secretos en logs. Cache hit no acredita compilación; aislar cachés por plataforma, toolchain, grafo y frontera de confianza. Medir optimización en condiciones comparables, distinguir build incremental y limpio; no vaciar caché ajena ni inventar mejoras.

### Oráculos y entrega
Probar con fixture autorizado lockfile incompatible, dependencia ausente offline, fuente no autorizada, error de script, ABI/target incompatible, fallo de linker y caché inválida según alcance. Verificar identidad de entradas/salidas, exit code, logs, cambios del árbol y hash de artefacto cuando exista; separar éxito funcional de resolución determinista y reproducibilidad bit a bit (requiere comparaciones controladas y explicación de variables). Registrar etapa, comando real, entorno, target, revisión, lockfile, artefactos, resultados, tiempos medidos y límites. No declarar release, instalación ni compatibilidad por build verde. NOT_RUN/BLOCKED cuando falten toolchain, acceso o autorización; no ejecutar comandos de esta referencia por su sola lectura.

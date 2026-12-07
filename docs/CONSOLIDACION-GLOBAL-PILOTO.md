# Consolidación global del candidato — fuentes y configuración
Versión del archivo: 0.1.0 | Última modificación: 2026-12-07

Estado: SOURCE_DELTA_PREPARED / GLOBAL_RUNTIME_NOT_RUN. Base remota fijada: e13ce1466472c9a74ae3a8f1c8688d2c3bfd15c8.

## Fuentes
El ZIP local contiene 84 archivos regulares; 83 corresponden al árbol team/ de MAIN, 13 documentos difieren (ocho agentes y cinco skills), y team/.gitignore es auxiliar local no incorporado. El inventario es de nueve agentes y 45 skills. Se han preparado versiones nuevas de los 13 documentos, más política y dos índices, con nombres globales, contexto por raíz y permisos exactos candidatos. Se reincorporan instrucciones funcionales de Git/gh, adaptadores de datos y Playwright a partir de evidencia reportada, no como copia exacta del delta F09.4 no recibido. Los cinco nombres de Playwright se mantienen en el ámbito de Lumen/Veritas como permisos candidatos de lectura/interacción TEST. No se amplían los denies ni se crean agentes o skills.

## Configuración
El archivo integration/mcp/global-mcp.template.json contiene el contrato de generación y los fragmentos nativos propuestos, todos deshabilitados. No es un kilo.jsonc utilizable. Forja debe recuperar localmente la configuración actual del candidato sin imprimir valores sensibles, contrastar identidad de ejecutables/lockfiles y materializar launchers globales portables con raíz efectiva; no copiar homes, puertos, fixtures, caches, credenciales ni rutas personales al repositorio. Validar nombres kgh-* en catálogo real y ajustar ACL exactas si el host usa otro nombre. Registro global único y contexto dinámico por proyecto; ningún archivo del Harness obligatorio en repos externos. Las fases históricas del Harness no gobiernan proyectos externos.

## Evidencia y límites
El marcador aportado quality-baseline.json de 2026-12-06 permanece PARTIAL. Reporta Serena 2.1.0 A/B, CBM 0.12.1, Context7 4.9.4, Learn y ast-grep 0.51.3 directos en alcance limitado. Pyright 1.1.403, nodejs-wheel-binaries 24.19.0, uv 0.13.8 y sync offline reportados. No se transfieren resultados de fixtures a global; catálogo/uso por roles del host, egreso, avisos/licencias, retención y recuperación pendientes. No copiar el marcador del laboratorio a la política ni a un proyecto nuevo. No se ha recibido el kilo.jsonc local ni los lockfiles/launchers; el paquete no es instalador ni realiza operaciones globales. Revisión estática independiente y prueba de host pendientes.

## Aplicación
Aplicar la consolidación sobre un checkout limpio de la base fijada o descendiente compatible, en rama de implementación propia; el script verifica blobs de entrada, integridad de payload, rutas, conflictos y diff. Revisar cambios, completar configuración con Forja, ejecutar pruebas focales, commit y PR según AGENTS.md. No modificar registry/manifest.json: el candidato fijo F08 se conserva por su revisión histórica; el registro global-pilot distingue la fuente nueva y su estado no instalado. No subir binarios, secretos, configuración local o logs.

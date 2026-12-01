# LAI-10 — certificación limitada y puertas pendientes
Versión: 0.6.0 | Fecha: 2026-12-01

Evidencia histórica LAI-10: LAB_PASS_LIMITED, NO_INSTALL. Base de pruebas inicial c942d00a91839deb9ea8225b078a8f9f059d7ca1: 65/65 tests y 6/6 guardas, 18 blobs de código coincidentes. Reproducción de defecto: 'Preservar contexto.' no devolvía resultado para 'contexto'. Corrección 0.1.1 de tokenización final, prueba de regresión incluyendo ruta y consulta de solo puntuación. Reejecución 66/66 PASS, 6/6 guardas PASS, ejecutor certify.mjs salida 0 en Node 22.16.0 Linux x64. Fixture baseline SHA256 ff66cfee8eb3d7a24b4cceb0b08d13d003affc0be6edb31c2d52dead473e636e; top1=0.8, recall@3=0.8, MRR@3=0.8; dos paráfrasis sin resultado. Hash SHA256 salida del ejecutor local a8e92885eddd01c5965042b6cdd42c02fd50e28910cefd8ed00127f0c946a0c2 (no se afirma reproducibilidad byte a byte de tiempos). Blobs corregidos: hybrid-retrieval.mjs 65b1ddaf27397e6ca40f63d1800aaa7ff876941b; hybrid-retrieval.test.mjs d9c83802de447ad0d638fb14e32530036ff07da8; certify.mjs 4805db73967e0b3eb258f3293edc9e55a72fb796. Verificar contra Git antes de atribuir resultado a revisión final.

## Validación local Windows
En checkout de la rama candidata revisado por operador: `node --version`; `node tests/local-ai/certify.mjs`; comprobar código de salida 0, 98 tests previstos en Linux y 6 guardas; en Windows puede omitirse la prueba de enlace simbólico, registrar skips y no declarar 98 PASS. Diagnóstico de solo lectura: `powershell.exe -NoProfile -File scripts/Diagnosticar-KiloLocalAI.ps1`. No se instalan paquetes ni modelos. No tocar configuración global ni perfil Desktop. La prueba simulada no certifica ausencia de tráfico de SDK real.

## Puertas no satisfechas
- Windows/Node objetivo, inventario Kilo nativo y permisos efectivos por rol: NOT_RUN.
- RunOnWeb real, licencias y hashes de pesos, aislamiento técnico de red, cese físico tras timeout, memoria pico, coste, recuperación diferencial en español/código: NOT_RUN.
- Revisión independiente de seguridad/calidad: PENDING. Riesgos: proveedor real no acredita cancelación; liberación RunOnWeb asíncrona; caché lógica no constituye aislamiento; estimaciones RAM no son cuotas físicas.
- F09/F10/F11: no aprobadas por este laboratorio. No MCP propio hasta demostrar brecha. No hay instalador ni servicio activable; no se debe instalar automáticamente. Si la alternativa nativa es suficiente, retirar candidato.
- Integración: reconciliar los cambios de Faro en main sin sobrescribirlos; mantener PR en revisión hasta cumplir criterios de aceptación del repositorio. No declarar release ni certificación integral.

## LIRO-01 — revisión de responsable único
Node 22.16.0 Linux: ejecutor certify.mjs salida 0, 61/61 pruebas PASS y 6 guardas PASS; baseline top1/recall@3/MRR@3=0.8. Se retiran seis tests específicos de Ollama y se añade uno de composición sin proveedor alternativo y sin fallback automático de backend. SQLite real en memoria y fábrica RunOnWeb simulada. SHA256 de salida local dc0c3b957b1619cdc3f5c33a0dc12a1959ef9437bf6ab433e9361848d971aa0d; tiempos no reproducibles byte a byte. Blobs probados modificados: embedding-provider.test.mjs fe9b053bb389e900b1a02948eab8a5a2394e18a8; local-ai-lab.mjs 7b9443c0446b9186de8a9c53c9915569d9113167; local-ai-lab.test.mjs d9d1d97f850edfb7dc44159ae6f1531d48d4528b; certify.mjs 4cb739b6c5be43a55d2f4393b68de9e368945e9e. Verificar identidad remota antes de atribuir resultado al commit. PowerShell NOT_RUN. Ningún SDK, peso o servicio instalado. No autoriza integración efectiva ni activación global.

## LIRO-02
10/10 pruebas nuevas ejecutadas y PASS en Linux Node 22.16.0; suite LIRO-01 histórica 61/61. Ejecutor actualizado para incluir ambas, no reejecutado en este incremento. Ver OFFLINE.md para blobs y bloqueos. Verificación de archivos declarados no implica inferencia offline certificada. Sin instalación.

## LIRO-03
13/13 pruebas de planificación ejecutadas en Node 22.16.0 Linux; 2 blobs nuevos sujetos a MATCH. Suite completa prevista 84 tests y 6 guardas, no reejecutada en este delta. No certificar descargas, inferencia, red, Windows ni activación Kilo. Ver MODEL-MANAGER.md. Revisión independiente pendiente.

## LIRO-04
Reejecución integral previa 84/84 PASS; 14 pruebas documentales nuevas, suite final 98/98 PASS, 6 guardas PASS, Linux Node 22.16.0, cero skips/fallos. Véase DOCUMENT-INTELLIGENCE.md para evidencia y límites. No acredita OCR, extracción real, Windows, permisos ni integración Kilo. Revisión independiente pendiente.

## LIRO-05
Documentación nativa actual contrastada; diagnóstico de solo lectura 0.2.0 identifica binarios indicados por el operador sin ejecutarlos. Pruebas Windows/Kilo NOT_RUN; suite Node no modificada ni reejecutada en este delta. Evidencia histórica LIRO-04 conservada. Ver NATIVE-CAPABILITIES.md. No instalación ni activación.

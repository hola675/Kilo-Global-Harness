# LAI-10 — certificación limitada y puertas pendientes
Versión: 0.1.0 | Fecha: 2026-12-01

Estado: LAB_PASS_LIMITED, NO_INSTALL. Base de pruebas inicial c942d00a91839deb9ea8225b078a8f9f059d7ca1: 65/65 tests y 6/6 guardas, 18 blobs de código coincidentes. Reproducción de defecto: 'Preservar contexto.' no devolvía resultado para 'contexto'. Corrección 0.1.1 de tokenización final, prueba de regresión incluyendo ruta y consulta de solo puntuación. Reejecución 66/66 PASS, 6/6 guardas PASS, ejecutor certify.mjs salida 0 en Node 22.16.0 Linux x64. Fixture baseline SHA256 ff66cfee8eb3d7a24b4cceb0b08d13d003affc0be6edb31c2d52dead473e636e; top1=0.8, recall@3=0.8, MRR@3=0.8; dos paráfrasis sin resultado. Hash SHA256 salida del ejecutor local a8e92885eddd01c5965042b6cdd42c02fd50e28910cefd8ed00127f0c946a0c2 (no se afirma reproducibilidad byte a byte de tiempos). Blobs corregidos: hybrid-retrieval.mjs 65b1ddaf27397e6ca40f63d1800aaa7ff876941b; hybrid-retrieval.test.mjs d9c83802de447ad0d638fb14e32530036ff07da8; certify.mjs 4805db73967e0b3eb258f3293edc9e55a72fb796. Verificar contra Git antes de atribuir resultado a revisión final.

## Validación local Windows
En checkout de la rama candidata revisado por operador: `node --version`; `node tests/local-ai/certify.mjs`; comprobar código de salida 0, 66 tests y 6 guardas. Diagnóstico de solo lectura: `powershell.exe -NoProfile -File scripts/Diagnosticar-KiloLocalAI.ps1`. No se instalan paquetes ni modelos. No tocar configuración global ni perfil Desktop. La prueba simulada no certifica ausencia de tráfico de SDK real.

## Puertas no satisfechas
- Windows/Node objetivo, inventario Kilo nativo y permisos efectivos por rol: NOT_RUN.
- Ollama y RunOnWeb reales, licencias y hashes de pesos, aislamiento técnico de red, cese físico tras timeout, memoria pico, coste, recuperación diferencial en español/código: NOT_RUN.
- Revisión independiente de seguridad/calidad: PENDING. Riesgos: proveedor real no acredita cancelación; liberación RunOnWeb asíncrona; digest y metadatos Ollama no garantizan identidad ante modificación concurrente; caché lógica no constituye aislamiento; estimaciones RAM no son cuotas físicas.
- F09/F10/F11: no aprobadas por este laboratorio. No MCP propio hasta demostrar brecha. No hay instalador ni servicio activable; no se debe instalar automáticamente. Si la alternativa nativa es suficiente, retirar candidato.
- Integración: reconciliar los cambios de Faro en main sin sobrescribirlos; mantener PR en revisión hasta cumplir criterios de aceptación del repositorio. No declarar release ni certificación integral.

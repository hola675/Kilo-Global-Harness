# LAI-10 — certificación limitada y puertas pendientes
Versión: 0.15.0 | Fecha: 2026-12-01

Evidencia histórica LAI-10: LAB_PASS_LIMITED, NO_INSTALL. Base de pruebas inicial c942d00a91839deb9ea8225b078a8f9f059d7ca1: 65/65 tests y 6/6 guardas, 18 blobs de código coincidentes. Reproducción de defecto: 'Preservar contexto.' no devolvía resultado para 'contexto'. Corrección 0.1.1 de tokenización final, prueba de regresión incluyendo ruta y consulta de solo puntuación. Reejecución 66/66 PASS, 6/6 guardas PASS, ejecutor certify.mjs salida 0 en Node 22.16.0 Linux x64. Fixture baseline SHA256 ff66cfee8eb3d7a24b4cceb0b08d13d003affc0be6edb31c2d52dead473e636e; top1=0.8, recall@3=0.8, MRR@3=0.8; dos paráfrasis sin resultado. Hash SHA256 salida del ejecutor local a8e92885eddd01c5965042b6cdd42c02fd50e28910cefd8ed00127f0c946a0c2 (no se afirma reproducibilidad byte a byte de tiempos). Blobs corregidos: hybrid-retrieval.mjs 65b1ddaf27397e6ca40f63d1800aaa7ff876941b; hybrid-retrieval.test.mjs d9c83802de447ad0d638fb14e32530036ff07da8; certify.mjs 4805db73967e0b3eb258f3293edc9e55a72fb796. Verificar contra Git antes de atribuir resultado a revisión final.

## Validación local Windows
En checkout de la rama candidata revisado por operador: `node --version`; `node tests/local-ai/certify.mjs`; comprobar código de salida 0, 141 tests previstos en Linux y 6 guardas (reejecución integral NOT_RUN tras OP-06); en Windows se espera una omisión explícita de enlace simbólico, 140 PASS y estado LAB_PASS_WITH_EXPECTED_SKIP. Diagnóstico de solo lectura: `powershell.exe -NoProfile -File scripts/Diagnosticar-KiloLocalAI.ps1`. No se instalan paquetes ni modelos. No tocar configuración global ni perfil Desktop. La prueba simulada no certifica ausencia de tráfico de SDK real.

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

## LIRO-06
Base remota c0d5c318985c5fce1d61f826c546cdea88f49a22, código reconstruido en Linux Node 22.16.0, comparación de hashes Git. Base focal 30/30 PASS; candidato 37/37 PASS. Ejecutor original certify.mjs, suite integral final 105/105 PASS y seis guardas PASS, cero fallos, skips o cancelaciones, código de salida 0. Baseline top1/recall@3/MRR@3=0.8. SHA256 de salida integral 1a8b5bfcfb416756a5494e5cf46eced8491d42ec2b05dc8387e4628206ec7cf3; salida focal e649df6b4c16c379f885cf792a20cf89b91ae5b0f096ff8a9f8655a13cbe38fc (tiempos variables). Benchmark en HYBRID.md. Siete regresiones nuevas: arrays dispersos, snapshot, límites explícitos, reserva, validación/mutación de límites, composición. Identidades probadas (24 blobs; contrastar contra árbol remoto antes de atribuir PASS):

- cached-provider.mjs 15782cc24343b16500ab7091c5ba242f0641cb04
- cached-provider.test.mjs cb03ec974f9160a6ec9b5dc90f874777e73f1b23
- certify.mjs 37b26f939518ba28c3ec9db27d90235d95ca6dfd
- embedding-provider.mjs a33fc68d2d7ff7999bb58aaa409e7c2ecec8c3ac
- embedding-provider.test.mjs 491996d33669ab11a39fca8de24e8001664694e0
- hybrid-retrieval.mjs d15ff4a2d24d6f63942204e8ffcf5153c6a0e354
- hybrid-retrieval.test.mjs 4c16445ee4368565a6042587bdbee28f74dc0191
- index-store.mjs d186c04e662a18a73bea04ae415e861dc3d7d6ed
- index-store.test.mjs 402ad470aab45405721c012c03e7a1ea958ae769
- local-ai-lab.mjs 1918b99a2dad50132f6eca25b7401ce1df3b3ee8
- local-ai-lab.test.mjs 912f35b55372e5917ec84f889f91ebea90ee1ea4
- model-manager.mjs 954904610f6059f0983435423d11481d9e689333
- model-manager.test.mjs ddc3fd7bbf1b9cbddca0cd2bf928c4f5f7c2306b
- offline-bundle.mjs 48fab51c4f272d2884434ddcec90c8bacca0c47b
- offline-bundle.test.mjs 06e3b63b4751f0fe7b1e48cc4447e2c8eb5e35c5
- resource-manager.mjs 14d29cfbda82e2dd48c8e10a454fbf2ff653db72
- resource-manager.test.mjs aecd9788a05732e2835df6c7c1dc8f071565c30a
- retrieval-baseline.mjs 5c917c6053f68c1f2be69c853cba93a1f225dcda
- runonweb-provider.mjs 98e09bc180545fcc31a18cc9d9d2d4b1c99885ba
- runonweb-provider.test.mjs eae692b55c77d29b5326594c678c9358ae898530
- skill-discovery.mjs e1ae16dac5f3127a5fc8222cf6a18f3d0bcbe4bc
- skill-discovery.test.mjs aa9192038653dfa25b70f9af326ccb751dc0ba7f
- document-plan.mjs 3bd4d9cbe502aa68664817d82c9b37fd3ebd5be4
- document-plan.test.mjs dc530fbedfd934a47d8b4417796ff4958d5a9a5d

Sin nueva dependencia, instalación, MCP propio, configuración global o inferencia real. Windows y revisión independiente pendientes; no atribuir PASS a esas puertas. Mantener aprobación por modelo, modo y alcance.

## LIRO-07 — auditoría propia y cierre de candidato
Base c142f9ec655be432c01863d22b07936df863092b. Defecto constatado en runonweb-provider 0.1.0: prueba existente exigía nueva carga tras dispose fallido. Se sustituye esa expectativa insegura por cuarentena y se añaden seis casos distintos (snapshot, forma/tamaño, backend, fábrica sin dispose, fallo de fábrica y composición). Node 22.16.0 Linux: 23/23 focales PASS, 111/111 integrales PASS, seis guardas PASS, sin fallos, skips ni cancelaciones, salida 0. Baseline top1/recall@3/MRR@3 0.8. SHA256 de salida focal a195650c5ea42145e46a16438fa4928fd967686afc7c348a7d8952f7949c2d8b; integral 3ed3b53455798f8ae252868dc4d4f44fd3b8b4c045e5ef9f1126a7f9b1c8cfdd (tiempos variables). Identidades de 24 blobs ejecutados:

- cached-provider.mjs 15782cc24343b16500ab7091c5ba242f0641cb04
- cached-provider.test.mjs cb03ec974f9160a6ec9b5dc90f874777e73f1b23
- certify.mjs 37b26f939518ba28c3ec9db27d90235d95ca6dfd
- document-plan.mjs 3bd4d9cbe502aa68664817d82c9b37fd3ebd5be4
- document-plan.test.mjs dc530fbedfd934a47d8b4417796ff4958d5a9a5d
- embedding-provider.mjs a33fc68d2d7ff7999bb58aaa409e7c2ecec8c3ac
- embedding-provider.test.mjs 491996d33669ab11a39fca8de24e8001664694e0
- hybrid-retrieval.mjs d15ff4a2d24d6f63942204e8ffcf5153c6a0e354
- hybrid-retrieval.test.mjs 4c16445ee4368565a6042587bdbee28f74dc0191
- index-store.mjs d186c04e662a18a73bea04ae415e861dc3d7d6ed
- index-store.test.mjs 402ad470aab45405721c012c03e7a1ea958ae769
- local-ai-lab.mjs 0591f85b45e658b5b1d61975fb0a897bc31f07bc
- local-ai-lab.test.mjs a4cd5a7a7b30d4d42e439c96133f6afb426c8f5b
- model-manager.mjs 954904610f6059f0983435423d11481d9e689333
- model-manager.test.mjs ddc3fd7bbf1b9cbddca0cd2bf928c4f5f7c2306b
- offline-bundle.mjs 48fab51c4f272d2884434ddcec90c8bacca0c47b
- offline-bundle.test.mjs 06e3b63b4751f0fe7b1e48cc4447e2c8eb5e35c5
- resource-manager.mjs 14d29cfbda82e2dd48c8e10a454fbf2ff653db72
- resource-manager.test.mjs aecd9788a05732e2835df6c7c1dc8f071565c30a
- retrieval-baseline.mjs 5c917c6053f68c1f2be69c853cba93a1f225dcda
- runonweb-provider.mjs 56c1c01eca3ff512d449fea1d38bf950109f8085
- runonweb-provider.test.mjs dd1eb8f832ecc6f2b79d363e19492e47350cfc1a
- skill-discovery.mjs e1ae16dac5f3127a5fc8222cf6a18f3d0bcbe4bc
- skill-discovery.test.mjs aa9192038653dfa25b70f9af326ccb751dc0ba7f

Dictamen LAB_PASS_LIMITED. Revisión propia no independiente. Ver ACCEPTANCE.md. Windows, RunOnWeb real, Kilo real, aislamiento, continuidad tras corte y cese físico NOT_RUN. No descarga, instalación, activación global ni cambio de permisos. F09/F10/F11 intactas.

## OP-01 — ejecutor y evidencia verificable
Base remota 1b0cf87f21eb7902d54a2dcce800fc10966143f3. Se comprobaron los 24 blobs de la base contra copia local y se añadieron ocho pruebas de interpretación de evidencia. Node 22.16.0 Linux x64: 8/8 focales PASS, 119/119 integrales PASS y seis guardas PASS, sin fallos, skips, TODO ni cancelaciones, código de salida 0. SHA256 de salida integral 743aa945be8fbd952c72c53cbf5fc2d2014b8d6893b53f8d7bcb903a7fd671ce (tiempos variables). Ejecutor 0.2.0 exige TAP y cantidad esperada, identifica única omisión Windows permitida, comprueba baseline congelado y emite SHA256 de 26 fuentes antes/después, sin certificar origen por sí solo. Informe local no firmado; comparar hashes con revisión remota aprobada. Sin aislamiento frente a mutaciones concurrentes que reviertan cambios ni código hostil. No probar Windows mediante fixtures de parser; Windows real NOT_RUN. Kilo, RunOnWeb real e independencia NOT_RUN/NOT_VERIFIED. No instalación ni activación. Blobs ejecutados:

- cached-provider.mjs 15782cc24343b16500ab7091c5ba242f0641cb04
- cached-provider.test.mjs cb03ec974f9160a6ec9b5dc90f874777e73f1b23
- certification-report.mjs ff24d06e0153edcc5456590993cf19a8832214af
- certification-report.test.mjs 17b40cdb420fbfcbc4b758838674dd7e23d36657
- certify.mjs 5cd2f1dd5859bf9a5f24b2abf4e237712eaedb63
- document-plan.mjs 3bd4d9cbe502aa68664817d82c9b37fd3ebd5be4
- document-plan.test.mjs dc530fbedfd934a47d8b4417796ff4958d5a9a5d
- embedding-provider.mjs a33fc68d2d7ff7999bb58aaa409e7c2ecec8c3ac
- embedding-provider.test.mjs 491996d33669ab11a39fca8de24e8001664694e0
- hybrid-retrieval.mjs d15ff4a2d24d6f63942204e8ffcf5153c6a0e354
- hybrid-retrieval.test.mjs 4c16445ee4368565a6042587bdbee28f74dc0191
- index-store.mjs d186c04e662a18a73bea04ae415e861dc3d7d6ed
- index-store.test.mjs 402ad470aab45405721c012c03e7a1ea958ae769
- local-ai-lab.mjs 0591f85b45e658b5b1d61975fb0a897bc31f07bc
- local-ai-lab.test.mjs a4cd5a7a7b30d4d42e439c96133f6afb426c8f5b
- model-manager.mjs 954904610f6059f0983435423d11481d9e689333
- model-manager.test.mjs ddc3fd7bbf1b9cbddca0cd2bf928c4f5f7c2306b
- offline-bundle.mjs 48fab51c4f272d2884434ddcec90c8bacca0c47b
- offline-bundle.test.mjs 06e3b63b4751f0fe7b1e48cc4447e2c8eb5e35c5
- resource-manager.mjs 14d29cfbda82e2dd48c8e10a454fbf2ff653db72
- resource-manager.test.mjs aecd9788a05732e2835df6c7c1dc8f071565c30a
- retrieval-baseline.mjs 5c917c6053f68c1f2be69c853cba93a1f225dcda
- runonweb-provider.mjs 56c1c01eca3ff512d449fea1d38bf950109f8085
- runonweb-provider.test.mjs dd1eb8f832ecc6f2b79d363e19492e47350cfc1a
- skill-discovery.mjs e1ae16dac5f3127a5fc8222cf6a18f3d0bcbe4bc
- skill-discovery.test.mjs aa9192038653dfa25b70f9af326ccb751dc0ba7f

## OP-02 — preparación verificable de fuente
Base b8bf62bc305454eec66d109fe675a83df5af6101. Node 22.16.0 Linux x64: 124/124 tests (cinco nuevos), seis guardas PASS, cero fallos, skips, TODO y cancelaciones, código 0. SHA256 de salida integral 887917a889b782b0ba6ca3c7d88cf76ccde61ced055f649d53818b5bd996d966 (tiempos variables). Ejecutor 0.2.1 con 28 fuentes. Fuente upstream TextEmbedder reconstruida desde GitHub, blob exacto bae3b33bf1872c5d3fd44e6eb5ab6f7b26bad35d, preparada mediante CLI: salida SHA256 c6bffa58bd7c79c9ef1e2c164f54230575d7667a1c072c64134c6a40a3e3bfd4. Segunda preparación a misma salida rechazada EEXIST. Seis comprobaciones de clase TypeScript con loader sintético y --experimental-strip-types: local, conectado, validación de ruta/revisión, dispose esperado, lote inválido, helper propaga fallo de dispose, PASS. No son inferencia real. Véase OP-02-RUNTIME.md para reproducción. No resolución DNS en contenedor para GitHub, sin dependencias ni pesos instalados. Revisión independiente y Windows NOT_RUN. Blobs de suite ejecutada:

- cached-provider.mjs 15782cc24343b16500ab7091c5ba242f0641cb04
- cached-provider.test.mjs cb03ec974f9160a6ec9b5dc90f874777e73f1b23
- certification-report.mjs a973f9cb40afbabfe6e79b3c2dac6eed5e1ccf01
- certification-report.test.mjs 17b40cdb420fbfcbc4b758838674dd7e23d36657
- certify.mjs 7c5da9cbf5240bd9372fcc326f6a2cbebb27a923
- document-plan.mjs 3bd4d9cbe502aa68664817d82c9b37fd3ebd5be4
- document-plan.test.mjs dc530fbedfd934a47d8b4417796ff4958d5a9a5d
- embedding-provider.mjs a33fc68d2d7ff7999bb58aaa409e7c2ecec8c3ac
- embedding-provider.test.mjs 491996d33669ab11a39fca8de24e8001664694e0
- hybrid-retrieval.mjs d15ff4a2d24d6f63942204e8ffcf5153c6a0e354
- hybrid-retrieval.test.mjs 4c16445ee4368565a6042587bdbee28f74dc0191
- index-store.mjs d186c04e662a18a73bea04ae415e861dc3d7d6ed
- index-store.test.mjs 402ad470aab45405721c012c03e7a1ea958ae769
- local-ai-lab.mjs 0591f85b45e658b5b1d61975fb0a897bc31f07bc
- local-ai-lab.test.mjs a4cd5a7a7b30d4d42e439c96133f6afb426c8f5b
- model-manager.mjs 954904610f6059f0983435423d11481d9e689333
- model-manager.test.mjs ddc3fd7bbf1b9cbddca0cd2bf928c4f5f7c2306b
- offline-bundle.mjs 48fab51c4f272d2884434ddcec90c8bacca0c47b
- offline-bundle.test.mjs 06e3b63b4751f0fe7b1e48cc4447e2c8eb5e35c5
- prepare-runonweb.mjs 2c53a6589a06faf386cabe2842e57d0c996f2fb5
- prepare-runonweb.test.mjs 7353e523369b7adc6dc179290c2a9119c54ae9a1
- resource-manager.mjs 14d29cfbda82e2dd48c8e10a454fbf2ff653db72
- resource-manager.test.mjs aecd9788a05732e2835df6c7c1dc8f071565c30a
- retrieval-baseline.mjs 5c917c6053f68c1f2be69c853cba93a1f225dcda
- runonweb-provider.mjs 56c1c01eca3ff512d449fea1d38bf950109f8085
- runonweb-provider.test.mjs dd1eb8f832ecc6f2b79d363e19492e47350cfc1a
- skill-discovery.mjs e1ae16dac5f3127a5fc8222cf6a18f3d0bcbe4bc
- skill-discovery.test.mjs aa9192038653dfa25b70f9af326ccb751dc0ba7f

## OP-03 — auditoría de interfaces y primera validación local
Base 42a9d046ec6cc9b4337aea05e8f381317f84f293; 28 blobs base comprobados; suite base reejecutada 124/124 PASS. Siete regresiones nuevas sobre planModel/planDocument; 34/34 pruebas focales y 131/131 integrales, seis guardas PASS, Linux Node 22.16.0, sin fallos, skips, TODO ni cancelaciones, código de salida 0. SHA256 de salida integral 04cce2c0c434697184b7b348950dd3e2a4e1e088e68a069d08331009fa7978bc; focal 62d854bbb666fc650e026dcbde20f427f23a50ce9f535be7a5467440037956b2 (tiempos variables). El ensayo de planificación recorre las trece familias, no ejecuta sus modelos. Fuentes upstream exactas revisadas y criterios candidatos en OP-03-MODULE-VALIDATION.md. SDK real, pesos, Windows, Kilo y revisión independiente pendientes. Blobs de suite ejecutada:

- cached-provider.mjs 15782cc24343b16500ab7091c5ba242f0641cb04
- cached-provider.test.mjs cb03ec974f9160a6ec9b5dc90f874777e73f1b23
- certification-report.mjs f2a3418f460d41a7881c6cd1312208aa17d9bb36
- certification-report.test.mjs 17b40cdb420fbfcbc4b758838674dd7e23d36657
- certify.mjs e38f2a4539c02a44e3031a904db5411b110374e0
- document-plan.mjs 013183c751c8636c31534e417a75af7ac18587d7
- document-plan.test.mjs b3508a0b23dbcf188c3d849cd4b1e1470608c9eb
- embedding-provider.mjs a33fc68d2d7ff7999bb58aaa409e7c2ecec8c3ac
- embedding-provider.test.mjs 491996d33669ab11a39fca8de24e8001664694e0
- hybrid-retrieval.mjs d15ff4a2d24d6f63942204e8ffcf5153c6a0e354
- hybrid-retrieval.test.mjs 4c16445ee4368565a6042587bdbee28f74dc0191
- index-store.mjs d186c04e662a18a73bea04ae415e861dc3d7d6ed
- index-store.test.mjs 402ad470aab45405721c012c03e7a1ea958ae769
- local-ai-lab.mjs 0591f85b45e658b5b1d61975fb0a897bc31f07bc
- local-ai-lab.test.mjs a4cd5a7a7b30d4d42e439c96133f6afb426c8f5b
- model-manager.mjs f3d32f9625487b9fab652994ac11b64edf0842ef
- model-manager.test.mjs efb0c64a196c6f0b7634b9eb15bebe1eeae06a54
- offline-bundle.mjs 48fab51c4f272d2884434ddcec90c8bacca0c47b
- offline-bundle.test.mjs 06e3b63b4751f0fe7b1e48cc4447e2c8eb5e35c5
- prepare-runonweb.mjs 2c53a6589a06faf386cabe2842e57d0c996f2fb5
- prepare-runonweb.test.mjs 7353e523369b7adc6dc179290c2a9119c54ae9a1
- resource-manager.mjs 14d29cfbda82e2dd48c8e10a454fbf2ff653db72
- resource-manager.test.mjs aecd9788a05732e2835df6c7c1dc8f071565c30a
- retrieval-baseline.mjs 5c917c6053f68c1f2be69c853cba93a1f225dcda
- runonweb-provider.mjs 56c1c01eca3ff512d449fea1d38bf950109f8085
- runonweb-provider.test.mjs dd1eb8f832ecc6f2b79d363e19492e47350cfc1a
- skill-discovery.mjs e1ae16dac5f3127a5fc8222cf6a18f3d0bcbe4bc
- skill-discovery.test.mjs aa9192038653dfa25b70f9af326ccb751dc0ba7f

## OP-04 — continuidad y separación de autorizaciones
Base 4ef52ee791bd3c8ab756170d692408b3dfdb6e1f, 28 archivos de laboratorio. Siete regresiones nuevas; 41/41 focales PASS, 138/138 integrales PASS, seis guardas PASS, Linux Node 22.16.0, cero fallos, skips, TODO y cancelaciones, código 0. SHA256 de salida integral 85d3b65b8fbf70f97720b2ae2f041c4a3467a21f9af04705c1e5cbcc69efb029; focal 903db955f97b3cb145a28034a08a456455789861c24ae92ee6e5e99356b04f8e (tiempos variables). Estado observado obligatorio para planificar efectos nuevos; incertidumbre, actividad, cancelación y resultado previo no se convierten en reintento por conectividad. Permiso conectado separado de adquisición; preservación de unidades independientes. No hay persistencia, control de escritor ni reconciliación automática; Kilo real, red real, corte eléctrico, SDK y Windows NOT_RUN. Revisión independiente pendiente. Blobs de suite ejecutada:

- cached-provider.mjs 15782cc24343b16500ab7091c5ba242f0641cb04
- cached-provider.test.mjs cb03ec974f9160a6ec9b5dc90f874777e73f1b23
- certification-report.mjs 70d309b62c47c1a1bb78dd329239b5d7fb9075f2
- certification-report.test.mjs 17b40cdb420fbfcbc4b758838674dd7e23d36657
- certify.mjs f573564e43ce2bcbe717a5d60b0bff303c4543f5
- document-plan.mjs 6d78dbaa95375e91d02db1441dd26b1720236dfd
- document-plan.test.mjs 1d3993fdf1a4ef70a49961d68d1ff92ff252e586
- embedding-provider.mjs a33fc68d2d7ff7999bb58aaa409e7c2ecec8c3ac
- embedding-provider.test.mjs 491996d33669ab11a39fca8de24e8001664694e0
- hybrid-retrieval.mjs d15ff4a2d24d6f63942204e8ffcf5153c6a0e354
- hybrid-retrieval.test.mjs 4c16445ee4368565a6042587bdbee28f74dc0191
- index-store.mjs d186c04e662a18a73bea04ae415e861dc3d7d6ed
- index-store.test.mjs 402ad470aab45405721c012c03e7a1ea958ae769
- local-ai-lab.mjs 0591f85b45e658b5b1d61975fb0a897bc31f07bc
- local-ai-lab.test.mjs a4cd5a7a7b30d4d42e439c96133f6afb426c8f5b
- model-manager.mjs de0f80ca7bdbff79a285e9207991439c93d4214f
- model-manager.test.mjs 9823cda23fc902be279e4388283a4939ec23bc78
- offline-bundle.mjs 48fab51c4f272d2884434ddcec90c8bacca0c47b
- offline-bundle.test.mjs 06e3b63b4751f0fe7b1e48cc4447e2c8eb5e35c5
- prepare-runonweb.mjs 2c53a6589a06faf386cabe2842e57d0c996f2fb5
- prepare-runonweb.test.mjs 7353e523369b7adc6dc179290c2a9119c54ae9a1
- resource-manager.mjs 14d29cfbda82e2dd48c8e10a454fbf2ff653db72
- resource-manager.test.mjs aecd9788a05732e2835df6c7c1dc8f071565c30a
- retrieval-baseline.mjs 5c917c6053f68c1f2be69c853cba93a1f225dcda
- runonweb-provider.mjs 56c1c01eca3ff512d449fea1d38bf950109f8085
- runonweb-provider.test.mjs dd1eb8f832ecc6f2b79d363e19492e47350cfc1a
- skill-discovery.mjs e1ae16dac5f3127a5fc8222cf6a18f3d0bcbe4bc
- skill-discovery.test.mjs aa9192038653dfa25b70f9af326ccb751dc0ba7f

## OP-05 — integración por competencia
Comprobación estática: nueve perfiles, nueve skills de referencia y cinco skills de coordinación presentes en main 876f7dbaeedb08ee6dd39558868ec15c16884edf; 13/13 módulos contemplados en matriz de casos de uso. Identidades en OP-05-SPECIALISTS.md. 28/28 blobs de código coincidentes con evidencia OP-04 antes de publicación; 138/138 pruebas y seis guardas son históricas, no reejecutadas en este delta documental. No invocación real de skills/agentes, Kilo, RunOnWeb ni Windows; revisión independiente NOT_VERIFIED. Sin modificaciones de código, permisos, agentes ni manifest propios.

## OP-06 — consistencia de resultados TAP
Base 474abc7b5c4abebefe3253c2c9d8b6044eece473. Los dos archivos de la base reconstruidos localmente coinciden con blobs 70d309b62c47c1a1bb78dd329239b5d7fb9075f2 y 17b40cdb420fbfcbc4b758838674dd7e23d36657. Base 8/8 focales PASS; reproducción: validateTap con cabecera de plan 1..138 y resumen completo de 138 PASS sin líneas de resultado devuelve LAB_PASS. Candidato exige cabecera TAP 13, ordinales consecutivos y resultados positivos antes del plan, sin TODO/bailout. Se fortalecen fixtures y se añaden tres regresiones. Node 22.16.0 Linux: 11/11 focales PASS, cero fallos, skips, TODO y cancelaciones, salida 0. SHA256 de salida focal 2fbf95e4c1068667f0a1850f331f77b7de912efb8e691ab0c7f923ca1faed2de (tiempos variables). Ensayo adicional de compatibilidad de formato con TAP generado por Node de 141 casos sintéticos vacíos: validateTap devuelve LAB_PASS; no es prueba de los 141 casos del Harness. Blobs probados modificados:
- certification-report.mjs e43011dcc46627ce7074423faacf94561a435c08
- certification-report.test.mjs ffda11b9ae788538a38585a8edaf373c22d1bbed

Los otros 26 blobs del laboratorio se preservan. Suite integral actual 141 esperados, NOT_RUN; 138/138 y seis guardas de OP-04 conservan alcance histórico. No se acredita autenticidad del reporte, parser TAP general, ejecución independiente, Windows, Kilo o inferencia real. Revisión propia solamente. Sin instalación ni activación. Ver ACCEPTANCE.md para encargo pendiente.

## OP-06-R1 — revalidación focal
Revisión de autor, base e7f9d8f2bb1379e1802457550bfd9f77610f0eac. Reconstrucción de certification-report.mjs y certification-report.test.mjs, blobs Git e43011dcc46627ce7074423faacf94561a435c08 y ffda11b9ae788538a38585a8edaf373c22d1bbed coincidentes. Node 22.16.0 Linux: 11/11 PASS, cero fallos, skips, TODO y cancelaciones, código 0; SHA256 salida c85f81b92f8b1cf59c48f34f0e439d9eaf6b0475c5918c8e79f1a145b0cf6b56 (tiempos variables). Clonación y descarga de archivo bloqueadas en contenedor; no reejecutada suite integral de 141 casos. Revisión independiente no disponible, PR sin revisiones registradas. Se conserva puerta de aceptación, sin fusión ni activación.

## OP-07 — autorización de integración previa a validación
Por instrucción expresa del usuario, se autoriza integrar el candidato de laboratorio inactivo del PR #178 en main y comprobarlo después. 11/11 pruebas focales de OP-06-R1, 138/138 históricas OP-04; suite integral vigente de 141 casos NOT_RUN, revisión independiente BLOCKED. No nueva ejecución ni aprobación en este delta. La fusión no constituye certificación operativa ni activación. Confirmar estado de merge y hashes mediante GitHub. F09/F10/F11 permanecen intactas.

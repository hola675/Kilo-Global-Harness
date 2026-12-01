# OP-03 — auditoría de interfaces y criterios por módulo
Versión: 0.1.0 | Fecha: 2026-12-01
Estado: SOURCE_REVIEWED (13/13 interfaces); INFERENCE_NOT_RUN (13/13). No instalar ni descargar automáticamente. SDK único RunOnWeb. No sustituir capacidades nativas suficientes ni introducir otro motor.

## Fuente y alcance
Commit fijado 878f193348e76af50d97c539972ef383f6be824e de https://github.com/midudev/runonweb.ai . Rutas relativas a packages/runonweb/src. Se revisaron las entradas de los trece módulos, tipos exportados, opciones relevantes y cargas/dispose; no auditoría transitiva de dependencias ni pesos. Los siguientes criterios son propuestas de aceptación para fixtures sintéticos, aún no ejecutadas; fijar fixture, umbrales y presupuesto aprobados antes de medir. Los modelos, revisión, configuración y licencias se aprueban individualmente, incluyendo recursos auxiliares y restricciones de distribución. No declarar licencia aprobada por el MIT del SDK.

| Módulo / método | Entrada / salida real de interfaz | Fixture y criterio candidato | Particularidad |
|---|---|---|---|
| OCR / OCR.read | imagen / text, lines con score y box, confidence | imagen con texto español conocido y coordenadas; CER, exactitud de números/códigos y cajas dentro de imagen; revisar texto pequeño | tiny/small/medium; small candidato ES; URLs de pesos y runtime auxiliares, no asumir que todos los modelos reconocen español |
| embed / TextEmbedder.embed | string o lote / Float32Array[], dimensions | corpus sintético de recuperación ES/EN/código; 384 dimensiones MiniLM, finitud/norma, orden de similitud y métricas Top1/Recall@3/MRR@3 contra baseline congelado | q8 WASM y fp16 WebGPU; Node puede resolver CPU; transformación OP-02 aún no activa |
| translate / Translator.translate | texto, from/to y html opcional / text | EN↔ES con glosario, números, negaciones y código; revisión bilingüe de sentido, HTML como datos no ejecutables | modelo por pares y runtime Bergamot tienen rutas independientes; WASM; no inferir que modelPath cubre todos los recursos |
| stt / SpeechToText.transcribe | audio / text y chunks start/end | voz española sintética autorizada, WER y conservación de números; tiempos no negativos y dentro del audio cuando se solicitan | default whisper-tiny.en no ES; variante multilingüe; tiempos por palabra aproximados en esta implementación |
| clean / TranscriptCleaner.clean | texto / text | transcripción ficticia con muletillas y nombres/cifras; limpieza sin inventar ni cambiar significado; revisión de salida | s1-mini, formato de registro y contexto; intenta WebGPU y WASM en varias cuantizaciones |
| caption / ImageCaptioner.caption | imagen / text | imagen sintética con objetos y colores conocidos; hechos correctos, no inventar texto/objetos; revisión de alt text ES | LFM2.5-VL; licencia especial por ingresos requiere revisión; fallback de backend en fuente |
| detect / ObjectDetector.detect | imagen / lista label, score, box | figuras/objetos de clase conocida; etiquetas, scores 0–1 y cajas normalizadas/píxel según opción; IoU frente a anotación | RF-DETR Nano por defecto WASM; opción modelo no implica aprobación de variantes |
| depth / DepthEstimator.estimate | imagen / PNG Blob depth, width, height | escena sintética de planos cercanos/lejanos; PNG válido, dimensiones y orden relativo razonable | no distancia métrica ni inspección industrial certificada |
| remove-bg / RemoveBackground.remove | imagen / PNG Blob con alpha | figura con fondo y máscara conocida; dimensiones, alpha y coincidencia de máscara | BEN2 fp16; fuente admite WebGPU condicionado a ONNX efectivo y fallback WASM incluso tras error de shader. No repetir silenciosamente |
| classify / Classifier.classify | estado y preguntas / model, answers, usage.inputTokens, latencyMs | etiquetas cerradas y preguntas sobre texto sintético; validar claves, respuestas admitidas, exactitud y calibración medida | Kev small/large; no confundir probabilidad con certeza; modelPath y CDN WASM separados |
| emoji / Emojifier.emojify | texto / text y emojis[] | textos ficticios inequívocos; clústeres emoji válidos, límite configurado y correspondencia editorial | text2emoji-tiny; WASM, modelPath disponible |
| tts / TextToSpeech.speak | texto / Float32Array PCM mono, samplingRate | frase española con números; PCM finito, duración razonable, frecuencia según variante y revisión de inteligibilidad; Blob WAV si se solicita | tiny Kitten inglés WASM; Kokoro voces ES; Supertonic multi ES; voces/binarios auxiliares pueden descargarse desde Hub y CDN |
| image / ImageGenerator.generate | prompt, dimensiones, pasos, seed / image PNG Blob, width, height, prompt, seed | formas y colores sencillos, PNG válido, dimensiones múltiplo de 16 aprobadas, coincidencia visual, seed registrado | Bonsai binary/ternary, solo WebGPU; no exigir reproducibilidad pixel a pixel entre drivers; no descartar por tamaño |

## Evidencia de interfaces leídas
Todos los blobs de index.ts pertenecen a la revisión indicada; enlace base https://github.com/midudev/runonweb.ai/tree/878f193348e76af50d97c539972ef383f6be824e/packages/runonweb/src . 
- ocr/index.ts cc957fadfd9fc51923a9f4ea047110a64f0e7f9b
- embed/index.ts bae3b33bf1872c5d3fd44e6eb5ab6f7b26bad35d
- translate/index.ts 8ff6f9d3dc58f11fbc00f2ec28cb816e832590fa
- stt/index.ts 7e8e1251e3732f89ea256bacd865bcdfea74b228
- clean/index.ts 772bc841976743086852b33d18029888c13ed900
- caption/index.ts e03fe59575f2b38bd08a940d278ba4fa5a377d2f
- detect/index.ts 97340e6094f2cdccac6245a06ac3039a17dafea5
- depth/index.ts 52c0b3e500ca8f90d15a59434cde5468a95db088
- remove-bg/index.ts de7f9c8f55ea4a0a5f8d571f35d6561f385ccc2b
- classify/index.ts bacd86ff626c0af62ad08de48ef21d318162beb8
- emoji/index.ts e32c51790622ef97f8b1301c8f074bb5bd500dee
- tts/index.ts 9ac8de551e92248377df791bcc7601f164734b18
- image/index.ts 13a2f97c099fd70801d6ae7d39d0a4301a823119
Complementos revisados: core/device.ts b97ec03ef387a9364ca41696094be9da0ee15e93; core/pipeline.ts 27ff08e407fb5bfd5eac1e67dd7c1fb7e0edadd6; tts/types.ts a7027bee1a0247c173544d604a4a6e9b32b53e9b; kitten.ts 7abfec775d3c88b3f36e426c5e65b790111deebe; kokoro.ts 5bbef93fd324ba31ef47946e491e94d4310858fb; supertonic.ts 9a83b643501a5b73dbd488ebe068946337332e48; ocr/sizes.ts 813eb123cd9e40341d6140bff159eb6d0de3b2d9; classify/sizes.ts df7bbbeff71172cd99341a16cc501eea96b60cb8; image/sizes.ts ca62555b4d450745f3a3a69a8701172f6f0300a2.

## Protocolo común
1. Identidad exacta SDK/dependencias/variante/configuración y artefactos, licencia y permiso, entorno, presupuesto y fixture congelado.
2. Prueba conectada autorizada, observación de carga y recursos auxiliares; no enviar documentos reales; strings de imagen/audio pueden resolver fuentes externas según módulo, utilizar bytes locales aprobados.
3. Reutilización local tras comprobación de paquete; prueba offline separada bajo egress técnicamente bloqueado y control negativo. No confundir caché con prueba offline. El nuevo plan VALIDATE_LOCAL permite plantear la primera prueba sin afirmar offlineVerified, únicamente con autorización explícita, paquete coincidente, egress observado y demás condiciones. El caller aporta todas esas observaciones; el planificador no las verifica. VALIDATE_OCR no ejecuta extracción real.
4. Medir salida y calidad, latencia fría/caliente, RAM/VRAM observadas y cese; comprobar dispositivo efectivo antes/después, controlar fallback del SDK durante load o inferencia (rechazar no autorizado). No asumir que una promesa dispose resuelta libera físicamente recursos. No volver a intentar operaciones inciertas. Serializar con aislamiento apropiado.
5. Conservar evidencia por variante y modalidad: PASS/FAIL/BLOCKED/NOT_RUN; ningún modelo real certificado en este incremento. Si falta hardware o dependencia, conservar módulo en catálogo y avanzar con otras capacidades autorizadas. No instalar otro motor como solución a carencia temporal.

BEN2 WebGPU cambia de exclusión conservadora a candidato de familia condicionado a evidencia; la fuente advierte de regresión LayerNorm ONNX 1.30/1.31 y de pin del workspace a 1.29 para Transformers.js. No se certifica el pin efectivo instalado ni la corrección del runtime. No aprobar cambio de backend basado en autorreporte. Para todos los módulos con fallback interno, el código de planificación no es mecanismo de imposición de backend. No crear otro scheduler/inventario ni runtime en OP-03. F09/F10/F11 intactas.

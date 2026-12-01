# OP-02 — preparación controlada de RunOnWeb
Versión: 0.1.0 | Fecha: 2026-12-01
Estado: SOURCE_PREPARED_NOT_EXECUTED (SDK real). No instalar, no descargar modelos, no modificar Kilo. Se mantienen los 13 módulos, sin motores alternativos.

## Fuentes e identidades
SDK MIT en https://github.com/midudev/runonweb.ai/tree/878f193348e76af50d97c539972ef383f6be824e/packages/runonweb . package.json blob 2cf5b70cf240c9dd9ea0a401ac00cb298f718e35; src/core/pipeline.ts blob 27ff08e407fb5bfd5eac1e67dd7c1fb7e0edadd6; src/embed/index.ts blob bae3b33bf1872c5d3fd44e6eb5ab6f7b26bad35d, 5682 bytes, SHA256 380a9301017d91aa811f618ce5449d72bc82d512adbf1158d374b9c44c7db91a; LICENSE blob 6400d77addc87b28b4984816c7a46a7d5f95e22e; pnpm-lock.yaml raíz d0128e136163d70c0aecda913810217916a96e5f. Los exports son TS; no asumir que Node importa TS desde node_modules. La fuente declara dependencias por rangos, el lockfile raíz debe auditarse, no se ha resuelto la distribución npm ni cierre transitivo. Usar fuente fija y preservar licencia/atribución MIT en toda copia o distribución; no copiar pesos al repo.
Modelo inicial Xenova/all-MiniLM-L6-v2, ficha declara Apache-2.0: https://huggingface.co/Xenova/all-MiniLM-L6-v2 . Revisión candidata documentada para consulta: https://huggingface.co/Xenova/all-MiniLM-L6-v2/tree/cb3d680149bf9a3209564e1b27ab3bb355b65707 . No se aprueba automáticamente esa revisión ni se certifican hashes de pesos. Referencias de API: https://huggingface.co/docs/transformers.js/pipelines y https://huggingface.co/docs/transformers.js/api/utils/hub . Contrastar con dependencia efectiva fijada.

## Preparación
En copia privada, aislada y de revisión aprobada, conservar bytes LF exactos de upstream. Con Node disponible:
```powershell
node tests/local-ai/prepare-runonweb.mjs <ruta-origen-index.ts> <ruta-nueva-prepared.ts>
```
Los marcadores son argumentos a sustituir por rutas locales entre comillas, no comando literal. El archivo destino debe ser nuevo y estar en directorio de laboratorio confiable, no en instalación global. Salida esperada SHA256 c6bffa58bd7c79c9ef1e2c164f54230575d7667a1c072c64134c6a40a3e3bfd4. Verificar los tres blobs fuente y licencia en copia upstream antes de integrar; el preparador verifica solo el archivo embed/index.ts, no dependencias, directorio padre, identidad del SDK completo ni aislamiento. writeFile wx rechaza destino existente; fallo de escritura puede dejar archivo parcial, no usarlo sin hash. No ejecuta la fuente ni instala recursos. applyEmbedEdits es transformación pura para fixtures, no vía de aprobación.
La adaptación conserva dispositivo/dtype y semántica online por defecto; para prueba conectada el caller debe indicar revisión inmutable aprobada. Para local, suministrar modelPath del paquete previamente verificado y revisión declarada, sin asumir que revision fija un archivo local. La opción local_files_only no es una frontera de red; upstream modifica env global. Ejecutar módulos en proceso aislado y serializado, comprobar recursos WASM/tokenizador/config/pesos, ausencia de tráfico, timeout externo y cese físico. Dispose ahora espera la promesa si existe; no acredita ausencia de recursos retenidos ni seguridad ante uso concurrente. El adaptador de laboratorio y su fábrica no usan aún este archivo. No cambiar el SDK instalado directamente.

## Evidencia focalizada
Fuente exacta reconstruida desde respuesta GitHub y hash Git confirmado. Node 22.16.0 Linux, --experimental-strip-types, clase preparada con loader stub: seis comprobaciones PASS; segunda escritura CLI EEXIST. Suite integral 124/124, seis guardas, ver CERTIFICATION.md. No se pudo resolver github.com desde el contenedor; no se intentó instalar dependencias o descargar pesos. Windows, SDK real, aislamiento y revisión independiente pendientes.
Para reproducir el ensayo de clase, preparar directorio descartable con src/embed/prepared.ts obtenido por CLI y src/core/pipeline.ts de fixture (no el pipeline real) con este contenido:
```ts
export async function loadPipeline(options: unknown) {
  return globalThis.fixtureLoad(options)
}
```
Desde la raíz del fixture guardar check.mjs:
```js
import assert from 'node:assert/strict';
import {TextEmbedder,embed} from './src/embed/prepared.ts';
const rev='a'.repeat(40);
const make=(values,dispose=async()=>{})=>Object.assign(async()=>new Float32Array(values),{dispose});
let options;
globalThis.fixtureLoad=async o=>{options=o;return {pipe:make([1,0,0,1]),device:'wasm'}};
const local=new TextEmbedder({device:'wasm',modelPath:'/models/',revision:rev});
assert.deepEqual((await local.embed(['one','two'])).embeddings.map(v=>Array.from(v)),[[1,0],[0,1]]);
assert.equal(options.modelPath,'/models/');assert.deepEqual(options.pipelineOptions,{revision:rev,local_files_only:true});await local.dispose();console.log('PASS local options and batch');
const remote=new TextEmbedder({device:'wasm',revision:rev});await remote.load();assert.equal(options.modelPath,undefined);assert.deepEqual(options.pipelineOptions,{revision:rev});await remote.dispose();console.log('PASS connected pinned revision');
assert.throws(()=>new TextEmbedder({revision:'main'}),/Invalid model revision/);assert.throws(()=>new TextEmbedder({modelPath:' '}),/Invalid model path/);console.log('PASS invalid revision/path');
let release,disposed=false;
globalThis.fixtureLoad=async()=>({pipe:make([1,0],()=>new Promise(r=>release=r)),device:'wasm'});
const pending=new TextEmbedder();await pending.load();const closing=pending.dispose().then(()=>disposed=true);await Promise.resolve();assert.equal(disposed,false);release();await closing;assert.equal(disposed,true);console.log('PASS asynchronous cleanup awaited');
globalThis.fixtureLoad=async()=>({pipe:make([1,2,3]),device:'wasm'});
const malformed=new TextEmbedder();await assert.rejects(malformed.embed(['a','b']),/Invalid embedding batch shape/);await malformed.dispose();console.log('PASS malformed batch rejected');
globalThis.fixtureLoad=async()=>({pipe:make([1,0],async()=>{throw Error('cleanup test')}),device:'wasm'});await assert.rejects(embed('x'),/cleanup test/);console.log('PASS helper awaits cleanup failure');
```
Ejecutar node --experimental-strip-types check.mjs. No copiar stub al runtime real, no presentar como prueba de Transformers.js.

## Puerta operativa siguiente
Aprobar revisión real de SDK, resolución/lockfile y dependencias con licencia e integridad, presupuesto de disco y recursos. Preparar adquisición autorizada de archivos por revisión y hashes independientes. Seleccionar runtime TS/bundler ya disponible, sin sumar motor. Ejecutar primero embedding conectado sobre fixture congelado con autorización de red y después local con egress bloqueado técnicamente, verificar resultado, dimensiones esperadas 384, backend físico, RAM pico, cese y métricas de calidad. No activar los otros doce módulos por este resultado; evaluar cada uno. Si nativo Kilo satisface la función, retirar duplicidad. F09/F10/F11 intactas.

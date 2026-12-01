# Recuperación híbrida — LAI-05
Versión: 0.2.0 | Fecha: 2026-12-01

Candidato de laboratorio en memoria, máximo 31 documentos sintéticos y una consulta por lote. Sin acceso a archivos, persistencia, red propia ni activación automática de proveedores. Búsqueda textual por defecto; identificadores técnicos completos evitan inferencia aun cuando se solicita semántica. Para otras consultas la opción semántica explícita combina rankings por reciprocal rank fusion (constante 60), preserva coincidencias completas y deduplica por ID. Los resultados incluyen procedencia; las puntuaciones de fusión no son probabilidades. El corte coseno positivo es heurístico, no garantía de relevancia. Fallos devuelven resultados lexicales con motivo estructurado, sin exponer payloads ni activar nube. La inyección de un proveedor no constituye aislamiento de seguridad; el caller debe garantizar autorización, cese y límites externos. La concurrencia es por instancia.

Pruebas: node --test tests/local-ai/hybrid-retrieval.test.mjs. Diez casos originales simulados (evidencia histórica); no acreditan mejora semántica real. Comparar baseline, nativo y proveedores reales con fixtures congelados y corpus representativo autorizado. No indexar proyectos ni instalar modelos hasta superar puertas anteriores. Estado inicial NOT_RUN, superado únicamente para pruebas sintéticas; ver CERTIFICATION.md.

## LIRO-06 — índice textual por instancia
Se construye un conjunto de términos por documento al crear el recuperador; se reutiliza sin retokenizar cada documento. Snapshot local acotado, no persiste; para una revisión nueva reconstruir instancia y no reutilizar datos de otro proyecto. Se mantienen ranking, prioridad exacta, procedencia, fallback y autorización semántica. Rechazo de corpus disperso. Coste adicional de construcción/memoria no medido como consumo físico. No sustituir búsqueda nativa Kilo ni suponer ahorro de tokens.

Benchmark sintético ejecutado Linux Node 22.16.0: 31 documentos (máx. 3893 caracteres), 300 consultas, 1 calentamiento por implementación, cinco rondas alternando orden. Resultados idénticos en todas las ejecuciones (assert.deepEqual). Mediana total con construcción: base 1971.358794 ms, candidato 8.179292 ms. Muestras base [1905.074749,1875.141214,1981.439415,1971.358794,2169.603010] ms; candidato [8.783840,7.868732,8.179292,8.688051,7.787380] ms. Construcción candidata 6.20–7.16 ms, base 0.024–0.032 ms. Comparación de lotes repetidos, no benchmark de Kilo, tokens, energía, memoria ni inferencia real. Base c0d5c318985c5fce1d61f826c546cdea88f49a22, blob híbrido 65b1ddaf27397e6ca40f63d1800aaa7ff876941b.

Reproducción: preparar dos copias verificadas (base y candidato), cada una con su embedding-provider.mjs y hybrid-retrieval.mjs. Ejecutar Node en el directorio que contiene ambas copias, base/ y candidate/, sin instalar dependencias:

```js
import {createHybridRetriever as before} from './base/hybrid-retrieval.mjs';
import {createHybridRetriever as after} from './candidate/hybrid-retrieval.mjs';
import assert from 'node:assert/strict';
import {performance} from 'node:perf_hooks';
const documents=Array.from({length:31},(_,i)=>({id:`doc-${String(i).padStart(2,'0')}`,text:`símbolo_${i} documentación contrato contexto. `+Array.from({length:180},(_,j)=>`campo_${i}_${j} revisión`).join(' ')}));
assert.ok(documents.every(d=>d.text.length<=4096));
const queries=Array.from({length:300},(_,i)=>i%4===0?`símbolo_${i%31}`:i%4===1?`campo_${i%31}_${i%180}`:i%4===2?'contrato contexto':'inexistente');
async function run(make){const start=performance.now(),engine=make({documents});const built=performance.now();const results=[];for(const q of queries)results.push(await engine.search(q));return {results,build:built-start,elapsed:performance.now()-start};}
const warm=await run(before);assert.deepEqual((await run(after)).results,warm.results);
const samples={before:[],after:[]};for(let i=0;i<5;i++){for(const label of (i%2===0?['before','after']:['after','before'])){const r=await run(label==='before'?before:after);assert.deepEqual(r.results,warm.results);samples[label].push({build:r.build,elapsed:r.elapsed});}}
const med=a=>a.slice().sort((a,b)=>a-b)[Math.floor(a.length/2)];console.log({samples,medianBeforeMs:med(samples.before.map(x=>x.elapsed)),medianAfterMs:med(samples.after.map(x=>x.elapsed))});
```

Pruebas vigentes y hashes: CERTIFICATION.md.

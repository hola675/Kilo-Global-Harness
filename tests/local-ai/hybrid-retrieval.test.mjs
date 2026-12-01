// LAI pruebas simuladas | 0.1.2 | 2026-12-01
import test from 'node:test';
import assert from 'node:assert/strict';
import {createHybridRetriever} from './hybrid-retrieval.mjs';
const documents=[{id:'a',text:'checkpoint_id recuperación de contexto'},{id:'b',text:'distribuir encargos independientes'},{id:'c',text:'memoria y GPU'}];
function fixture(provider){return createHybridRetriever({documents,provider});}
test('lexical por defecto no llama proveedor',async()=>{let calls=0;const r=await fixture({embed(){calls++;}}).search('contexto');assert.equal(calls,0);assert.equal(r.results[0].id,'a');});
test('identificador exacto evita inferencia',async()=>{let calls=0;const r=await fixture({embed(){calls++;}}).search('checkpoint_id',{semantic:true});assert.equal(calls,0);assert.equal(r.reason,'EXACT_IDENTIFIER');});
test('paráfrasis recuperada por simulación',async()=>{const r=await fixture({async embed(){return [[1,0],[0,1],[1,0],[-1,0]];}}).search('repartir trabajos',{semantic:true});assert.equal(r.mode,'hybrid');assert.equal(r.results[0].id,'b');});
test('fusión sin duplicados y prioridad exacta',async()=>{const r=await fixture({async embed(){return [[1,0],[0,1],[1,0],[-1,0]];}}).search('contexto',{semantic:true});assert.equal(r.results[0].id,'a');assert.equal(new Set(r.results.map(x=>x.id)).size,r.results.length);});
test('fallo semántico conserva búsqueda textual',async()=>{const r=await fixture({async embed(){throw Error('private payload');}}).search('contexto',{semantic:true});assert.equal(r.reason,'SEMANTIC_FAILED');assert.equal(r.results[0].id,'a');assert.ok(!JSON.stringify(r).includes('private payload'));});
test('sin proveedor',async()=>{assert.equal((await fixture().search('contexto',{semantic:true})).reason,'PROVIDER_UNAVAILABLE');});
test('vectores inválidos degradan',async()=>{assert.equal((await fixture({async embed(){return [[0]];}}).search('contexto',{semantic:true})).reason,'SEMANTIC_FAILED');});
test('corpus duplicado rechazado',()=>assert.throws(()=>createHybridRetriever({documents:[documents[0],documents[0]]}),/INVALID_DOCUMENT_ID/));
test('límites de consulta',async()=>{await assert.rejects(fixture().search('x',{k:0}),/INVALID_QUERY/);await assert.rejects(fixture().search('x'.repeat(513)),/INVALID_QUERY/);});
test('concurrencia limitada',async()=>{let release;const p=new Promise(r=>release=r);const engine=fixture({embed:()=>p});const first=engine.search('contexto',{semantic:true});await assert.rejects(engine.search('GPU'),/RETRIEVER_BUSY/);release([[1,0],[1,0],[0,1],[0,1]]);await first;});
test('puntuación final no oculta coincidencias ni rompe rutas',async()=>{const engine=createHybridRetriever({documents:[{id:'a',text:'Preservar contexto. Leer team/skills/SKILL.md.'}]});assert.equal((await engine.search('contexto')).results[0].id,'a');assert.equal((await engine.search('team/skills/SKILL.md',{semantic:true})).reason,'EXACT_IDENTIFIER');assert.equal((await engine.search('...')).reason,'NO_TERMS');});
test('corpus disperso se rechaza al construir',()=>assert.throws(()=>createHybridRetriever({documents:Array(1)}),/INVALID_DOCUMENT_ID/));
test('índice lexical conserva snapshot y resultados en consultas repetidas',async()=>{const doc={id:'a',text:'Contexto. team/skills/SKILL.md'};const r=createHybridRetriever({documents:[doc]});const first=await r.search('contexto');doc.text='otra cosa';for(let i=0;i<10;i++)assert.deepEqual(await r.search('contexto'),first);assert.equal((await r.search('team/skills/SKILL.md',{semantic:true})).reason,'EXACT_IDENTIFIER');assert.deepEqual((await r.search('otra')).results,[]);});

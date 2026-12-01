// LAI-09 pruebas de composición | 0.2.1 | 2026-12-01
import test from 'node:test';
import assert from 'node:assert/strict';
import {createLocalAILab} from './local-ai-lab.mjs';
const documents=[{id:'a',text:'checkpoint_id contexto'},{id:'b',text:'distribuir encargos'}];
const GiB=1024**3;
function fixture(t,overrides={}){
 const calls=[];
 const factory=({device})=>({device,async load(){},async embed(input){calls.push(input);return {dimensions:2,embeddings:input.map(x=>new Float32Array(x.includes('checkpoint')?[0,1]:[1,0]))};},dispose(){}});
 const lab=createLocalAILab({documents,project:'fixture',model:'a'.repeat(64),estimatedMiB:128,availableBytes:()=>8*GiB,factory,...overrides});
 t.after(()=>lab.close());return {lab,calls};
}
test('por defecto lexical y deniega semántica',async t=>{const {lab,calls}=fixture(t);assert.equal((await lab.search('contexto')).results[0].id,'a');await assert.rejects(lab.search('repartir',{semantic:true}),/SEMANTIC_NOT_AUTHORIZED/);assert.equal(calls.length,0);});
test('identificador exacto evita inferencia',async t=>{const {lab,calls}=fixture(t,{semanticAuthorized:true});assert.equal((await lab.search('checkpoint_id',{semantic:true})).reason,'EXACT_IDENTIFIER');assert.equal(calls.length,0);});
test('híbrido y caché SQLite real',async t=>{const {lab,calls}=fixture(t,{semanticAuthorized:true});const a=await lab.search('repartir',{semantic:true});assert.equal(a.mode,'hybrid');assert.equal(a.results[0].id,'b');assert.deepEqual(await lab.search('repartir',{semantic:true}),a);assert.equal(calls.length,1);await lab.search('reparto',{semantic:true});assert.deepEqual(calls[1],['reparto']);});
test('presupuesto insuficiente degrada sin inferencia',async t=>{const {lab,calls}=fixture(t,{semanticAuthorized:true,availableBytes:()=>GiB});const a=await lab.search('contexto',{semantic:true});assert.equal(a.mode,'lexical');assert.equal(a.results[0].id,'a');assert.equal(calls.length,0);});
test('timeout, cuarentena y cierre seguro',async t=>{let release;const {lab}=fixture(t,{semanticAuthorized:true,timeoutMs:10,factory:({device})=>({device,async load(){},embed(){return new Promise(r=>release=r);},dispose(){}})});const a=await lab.search('contexto',{semantic:true});assert.equal(a.mode,'lexical');assert.equal(lab.status().resources.quarantined,true);assert.throws(()=>lab.close(),/LAB_BUSY/);assert.equal((await lab.search('contexto',{semantic:true})).reason,'RESOURCE_QUARANTINED');release({dimensions:2,embeddings:[new Float32Array([1,0]),new Float32Array([1,0]),new Float32Array([1,0])]});await new Promise(r=>setImmediate(r));lab.close();await assert.rejects(lab.search('contexto'),/LAB_CLOSED/);});
test('cierre idempotente y operación posterior denegada',async t=>{const {lab}=fixture(t);lab.close();lab.close();await assert.rejects(lab.search('contexto'),/LAB_CLOSED/);});
test('configuración inválida no activa',()=>assert.throws(()=>createLocalAILab({documents,semanticAuthorized:true}),/INVALID_PROVIDER_CONFIG/));
test('sin proveedor alternativo ni fallback automático de backend',async t=>{assert.throws(()=>createLocalAILab({documents,semanticAuthorized:true,provider:{embed(){}},estimatedMiB:1}),/INVALID_PROVIDER_CONFIG/);const {lab}=fixture(t,{semanticAuthorized:true,device:'webgpu',factory:()=>({device:'wasm',async load(){},async embed(){assert.fail();},dispose(){}})});assert.equal((await lab.search('contexto',{semantic:true})).reason,'SEMANTIC_FAILED');});
test('composición admite presupuesto explícito sin cambiar proveedor',async t=>{const {lab,calls}=fixture(t,{semanticAuthorized:true,estimatedMiB:6000,resourceLimits:{budgetMiB:6144,reserveMiB:2048,timeoutMs:180000}});const r=await lab.search('repartir',{semantic:true});assert.equal(r.mode,'hybrid');assert.equal(calls.length,1);assert.equal(lab.status().resources.limits.budgetMiB,6144);});

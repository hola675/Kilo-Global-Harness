// LAI pruebas simuladas | 0.2.0 | 2026-12-01
import test from 'node:test';
import assert from 'node:assert/strict';
import {createRunOnWebProvider,upstream} from './runonweb-provider.mjs';
function fixture({device='wasm',actual=device,fail=false,invalid=false,disposeFail=false}={}){
 const events=[];
 const factory=options=>{events.push(options);return {device:actual,
 async load(){events.push('load');},
 async embed(input){events.push(input);if(fail)throw new Error('INFERENCE_FAILED');return {dimensions:2,embeddings:input.map(()=>invalid?[3,4]:new Float32Array([3,4]))};},
 dispose(){events.push('dispose');if(disposeFail)throw new Error('DISPOSE_FAILED');}
 };};
 return {events,provider:createRunOnWebProvider({factory,device})};
}
test('WASM: conversión y ciclo de vida',async()=>{const {provider,events}=fixture();assert.deepEqual(await provider.embed(['a','b']),[[0.6,0.8],[0.6,0.8]]);assert.deepEqual(events,[{model:upstream.model,device:'wasm',pooling:'mean',normalize:true},'load',['a','b'],'dispose']);});
test('WebGPU explícito',async()=>{const {provider,events}=fixture({device:'webgpu'});await provider.embed(['a']);assert.equal(events[0].device,'webgpu');});
test('rechaza fallback no solicitado',async()=>{const {provider,events}=fixture({actual:'webgpu'});await assert.rejects(provider.embed(['a']),/BACKEND_MISMATCH/);assert.equal(events.at(-1),'dispose');});
test('libera tras error',async()=>{const {provider,events}=fixture({fail:true});await assert.rejects(provider.embed(['a']),/INFERENCE_FAILED/);assert.equal(events.at(-1),'dispose');});
test('rechaza forma ajena al SDK',async()=>{const {provider}=fixture({invalid:true});await assert.rejects(provider.embed(['a']),/INVALID_VECTOR_TYPE/);});
test('concurrencia por instancia',async()=>{const {provider}=fixture();const p=provider.embed(['a']);await assert.rejects(provider.embed(['b']),/PROVIDER_BUSY/);await p;});
test('validación antes de fábrica',async()=>{const {provider,events}=fixture();await assert.rejects(provider.embed([]),/INVALID_INPUT/);assert.equal(events.length,0);});
test('fallo de dispose activa cuarentena permanente',async()=>{const {provider,events}=fixture({disposeFail:true});await assert.rejects(provider.embed(['a']),/PROVIDER_CLEANUP_FAILED/);assert.deepEqual(provider.status(),{busy:false,quarantined:true});await assert.rejects(provider.embed(['b']),/PROVIDER_QUARANTINED/);assert.equal(events.filter(x=>x==='load').length,1);});
test('snapshot de lote antes de await',async()=>{const {provider,events}=fixture();const input=['a'];const p=provider.embed(input);input[0]='mutado';input.push('b');assert.deepEqual(await p,[[0.6,0.8]]);assert.deepEqual(events[2],['a']);});
test('resultado disperso o excesivo se rechaza antes de convertir',async()=>{for(const result of [{dimensions:2,embeddings:Array(1)},{dimensions:8193,embeddings:[new Float32Array(8193)]},{dimensions:2,embeddings:[new Float32Array(2),new Float32Array(2)]}]){const p=createRunOnWebProvider({factory:()=>({device:'wasm',async load(){},async embed(){return result;},dispose(){}})});await assert.rejects(p.embed(['a']),/INVALID_VECTOR_TYPE|INVALID_VECTOR_COUNT|INVALID_DIMENSION/);assert.equal(p.status().quarantined,false);}});
test('cambio de backend durante inferencia se rechaza',async()=>{const p=createRunOnWebProvider({factory:()=>({device:'wasm',async load(){},async embed(){this.device='webgpu';return {dimensions:2,embeddings:[new Float32Array([1,0])]};},dispose(){}})});await assert.rejects(p.embed(['a']),/BACKEND_MISMATCH/);});
test('fábrica sin limpieza acreditable queda en cuarentena',async()=>{let calls=0;const p=createRunOnWebProvider({factory:()=>{calls++;return {device:'wasm',load(){},embed(){}};}});await assert.rejects(p.embed(['a']),/PROVIDER_CLEANUP_FAILED/);await assert.rejects(p.embed(['a']),/PROVIDER_QUARANTINED/);assert.equal(calls,1);});
test('fallo de fábrica no expone payload ni permite otra carga',async()=>{let calls=0;const p=createRunOnWebProvider({factory:()=>{calls++;throw Error('private payload');}});await assert.rejects(p.embed(['a']),{message:'PROVIDER_CLEANUP_FAILED'});await assert.rejects(p.embed(['a']),/PROVIDER_QUARANTINED/);assert.equal(calls,1);});

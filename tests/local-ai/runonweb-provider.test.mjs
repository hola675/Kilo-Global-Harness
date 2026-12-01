// LAI pruebas simuladas | 0.1.0 | 2026-11-30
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
test('fallo de dispose no bloquea la instancia',async()=>{const {provider}=fixture({disposeFail:true});await assert.rejects(provider.embed(['a']),/DISPOSE_FAILED/);await assert.rejects(provider.embed(['b']),/DISPOSE_FAILED/);});

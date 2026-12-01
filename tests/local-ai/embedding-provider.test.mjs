// LAI pruebas simuladas | 0.1.0 | 2026-11-30
import test from 'node:test';
import assert from 'node:assert/strict';
import {rank,normalizeVectors,validateInput} from './embedding-provider.mjs';
import {createOllamaProvider} from './ollama-provider.mjs';
const model='fixture:local',digest='a'.repeat(64);
function mock({missing=false,remote=false,invalid=false}={}){
 const calls=[];
 const fetchImpl=async(url,opts)=>{
  calls.push({url,opts});
  const body=url.endsWith('/tags')?{models:missing?[]:[{name:model,digest}]}:url.endsWith('/show')?{capabilities:['embedding'],remote_host:remote?'external':''}:{model,embeddings:invalid?[[0,0]]:[[3,4]]};
  return new Response(JSON.stringify(body));
 };
 return {calls,provider:createOllamaProvider({model,digest,fetchImpl})};
}
test('ranking y normalización',()=>{assert.equal(rank([1,0],[{id:'b',vector:[0,1]},{id:'a',vector:[2,0]}])[0].id,'a');});
test('guardas vectoriales',()=>{for(const v of [[[0,0]],[[Infinity]],[[1],[1,2]]]) assert.throws(()=>normalizeVectors(v,v.length));});
test('entradas inválidas',()=>{for(const x of [[],[' '],['a'.repeat(4097)],null]) assert.throws(()=>validateInput(x));});
test('modelo fijado',()=>assert.throws(()=>createOllamaProvider({model:'fixture:cloud',digest})));
test('solicitud local y descarga de memoria solicitada',async()=>{const {provider,calls}=mock();assert.deepEqual(await provider.embed(['test']),[[0.6,0.8]]);assert.equal(calls.length,3);assert.ok(calls.every(c=>c.url.startsWith('http://127.0.0.1:11434/')&&c.opts.redirect==='error'));assert.deepEqual(JSON.parse(calls[2].opts.body),{model,input:['test'],truncate:false,keep_alive:0});});
test('modelo ausente no se descarga',async()=>{const {provider,calls}=mock({missing:true});await assert.rejects(provider.embed(['test']),/MODEL_NOT_INSTALLED/);assert.equal(calls.length,1);});
test('modelo remoto rechazado',async()=>{const {provider,calls}=mock({remote:true});await assert.rejects(provider.embed(['test']),/NOT_LOCAL/);assert.equal(calls.length,2);});
test('vector corrupto rechazado',async()=>{await assert.rejects(mock({invalid:true}).provider.embed(['test']),/INVALID_NORM/);});
test('concurrencia limitada',async()=>{const {provider}=mock();const p=provider.embed(['test']);await assert.rejects(provider.embed(['other']),/PROVIDER_BUSY/);await p;});

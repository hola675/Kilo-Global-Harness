// LAI pruebas de reutilización | 0.1.0 | 2026-12-01
import test from 'node:test';
import assert from 'node:assert/strict';
import {createCachedProvider} from './cached-provider.mjs';
function fixture({maxEntries=2,embed}={}){
 const entries=new Map(),calls=[];const key=x=>JSON.stringify([x.project,x.model,x.id]);
 const store={get:x=>entries.has(key(x))?{status:'HIT',vector:entries.get(key(x)).vector}:{status:'MISS'},put:x=>entries.set(key(x),x),remove:x=>entries.delete(key(x))};
 const provider={async embed(input){calls.push(input);return embed?embed(input):input.map(()=>[3,4]);}};
 return {entries,calls,cache:createCachedProvider({provider,store,project:'fixture',model:'a'.repeat(64),maxEntries})};
}
test('deduplica y reutiliza',async()=>{const f=fixture();assert.deepEqual(await f.cache.embed(['a','a','b']),[[0.6,0.8],[0.6,0.8],[0.6,0.8]]);await f.cache.embed(['b','a']);assert.deepEqual(f.calls,[['a','b']]);});
test('solo solicita misses',async()=>{const f=fixture();await f.cache.embed(['a']);await f.cache.embed(['a','b']);assert.deepEqual(f.calls,[['a'],['b']]);});
test('límite FIFO y nueva inferencia',async()=>{const f=fixture();await f.cache.embed(['a','b','c']);assert.equal(f.entries.size,2);await f.cache.embed(['a']);assert.deepEqual(f.calls,[['a','b','c'],['a']]);assert.equal(f.entries.size,2);});
test('sin textos en store',async()=>{const f=fixture();await f.cache.embed(['texto reservado sintético']);assert.ok(!JSON.stringify([...f.entries]).includes('texto reservado sintético'));});
test('vectores incompatibles no escriben',async()=>{let first=true;const f=fixture({embed:input=>input.map(()=>first?[1,0]:[1,0,0])});await f.cache.embed(['a']);first=false;await assert.rejects(f.cache.embed(['a','b']),/INVALID_VECTOR/);assert.equal(f.entries.size,1);});
test('fallo permite siguiente operación',async()=>{let first=true;const f=fixture({embed:input=>{if(first){first=false;throw Error('FAIL');}return input.map(()=>[1,0]);}});await assert.rejects(f.cache.embed(['a']),/FAIL/);assert.deepEqual(await f.cache.embed(['a']),[[1,0]]);});

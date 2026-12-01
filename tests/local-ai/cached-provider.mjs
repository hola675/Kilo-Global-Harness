// LAI reutilización acotada experimental | 0.1.0 | 2026-12-01
import {createHash} from 'node:crypto';
import {validateInput,normalizeVectors} from './embedding-provider.mjs';
const sha=text=>createHash('sha256').update(text).digest('hex');
export function createCachedProvider({provider,store,project,model,maxEntries=64}={}){
 if(typeof provider?.embed!=='function'||typeof store?.get!=='function'||typeof store?.put!=='function'||typeof store?.remove!=='function'||typeof project!=='string'||!/^[a-zA-Z0-9._:-]{1,128}$/.test(project)||typeof model!=='string'||!/^[a-f0-9]{64}$/.test(model)||!Number.isSafeInteger(maxEntries)||maxEntries<1||maxEntries>256)throw Error('INVALID_CACHE_CONFIG');
 const owned=new Set();let busy=false;
 const key=id=>({project,model,id,contentHash:id});
 return Object.freeze({id:'cached-local',async embed(input){
  validateInput(input);if(busy)throw Error('CACHE_BUSY');busy=true;
  try{
   const ids=input.map(sha), unique=new Map(), misses=new Map();
   ids.forEach((id,i)=>{if(unique.has(id)||misses.has(id))return;const hit=owned.has(id)?store.get(key(id)):null;if(hit?.status==='HIT')unique.set(id,hit.vector);else misses.set(id,input[i]);});
   if(misses.size){const result=normalizeVectors(await provider.embed([...misses.values()]),misses.size);[...misses.keys()].forEach((id,i)=>unique.set(id,result[i]));}
   const vectors=normalizeVectors(ids.map(id=>unique.get(id)),ids.length);
   for(const id of misses.keys()){
    if(!owned.has(id)&&owned.size>=maxEntries){const oldest=owned.values().next().value;store.remove(key(oldest));owned.delete(oldest);}
    store.put({...key(id),vector:unique.get(id)});owned.add(id);
   }
   return vectors;
  }finally{busy=false;}
 }});
}

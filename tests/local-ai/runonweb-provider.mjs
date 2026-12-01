// LAI adaptador de laboratorio | 0.2.0 | 2026-12-01
import {validateInput,normalizeVectors} from './embedding-provider.mjs';
export const upstream=Object.freeze({version:'0.1.0',commit:'878f193348e76af50d97c539972ef383f6be824e',model:'Xenova/all-MiniLM-L6-v2'});
// No importa el SDK ni descarga pesos. El laboratorio suministra una fábrica.
// No es una frontera de seguridad: la ejecución real requiere aislamiento externo.
export function createRunOnWebProvider({factory,device='wasm'}={}) {
  if(typeof factory!=='function'||!['wasm','webgpu'].includes(device)) throw new Error('INVALID_PROVIDER');
  let busy=false,quarantined=false;
  return Object.freeze({id:'runonweb-experimental',model:upstream.model,device,status:()=>({busy,quarantined}),async embed(input){
    validateInput(input);
    if(quarantined) throw new Error('PROVIDER_QUARANTINED');
    if(busy) throw new Error('PROVIDER_BUSY');
    const snapshot=[...input];
    validateInput(snapshot);
    busy=true;
    let instance;
    try {
      instance=await factory({model:upstream.model,device,pooling:'mean',normalize:true});
      if(typeof instance?.load!=='function'||typeof instance?.embed!=='function'||typeof instance?.dispose!=='function') throw new Error('INVALID_EMBEDDER');
      await instance.load();
      if(instance.device!==device) throw new Error('BACKEND_MISMATCH');
      const result=await instance.embed(snapshot);
      if(instance.device!==device) throw new Error('BACKEND_MISMATCH');
      if(!Array.isArray(result?.embeddings)||result.embeddings.length!==snapshot.length) throw new Error('INVALID_VECTOR_COUNT');
      if(!Number.isInteger(result.dimensions)||result.dimensions<1||result.dimensions>8192) throw new Error('INVALID_DIMENSION');
      for(const v of result.embeddings){
        if(!(v instanceof Float32Array)) throw new Error('INVALID_VECTOR_TYPE');
        if(v.length!==result.dimensions) throw new Error('INVALID_DIMENSION');
      }
      return normalizeVectors(result.embeddings.map(v=>Array.from(v)),snapshot.length);
    } finally {
      try {
        if(typeof instance?.dispose!=='function') throw new Error('CLEANUP_UNAVAILABLE');
        await instance.dispose();
      } catch {
        quarantined=true;
        throw new Error('PROVIDER_CLEANUP_FAILED');
      } finally {busy=false;}
    }
  }});
}

// LAI adaptador de laboratorio | 0.1.0 | 2026-11-30
import {validateInput,normalizeVectors} from './embedding-provider.mjs';
export const upstream=Object.freeze({version:'0.1.0',commit:'878f193348e76af50d97c539972ef383f6be824e',model:'Xenova/all-MiniLM-L6-v2'});
// No importa el SDK ni descarga pesos. El laboratorio suministra una fábrica.
// No es una frontera de seguridad: la ejecución real requiere aislamiento externo.
export function createRunOnWebProvider({factory,device='wasm'}={}) {
  if(typeof factory!=='function'||!['wasm','webgpu'].includes(device)) throw new Error('INVALID_PROVIDER');
  let busy=false;
  return Object.freeze({id:'runonweb-experimental',model:upstream.model,device,async embed(input){
    validateInput(input);
    if(busy) throw new Error('PROVIDER_BUSY');
    busy=true;
    let instance;
    try {
      instance=await factory({model:upstream.model,device,pooling:'mean',normalize:true});
      if(typeof instance?.load!=='function'||typeof instance?.embed!=='function'||typeof instance?.dispose!=='function') throw new Error('INVALID_EMBEDDER');
      await instance.load();
      if(instance.device!==device) throw new Error('BACKEND_MISMATCH');
      const result=await instance.embed([...input]);
      if(!Array.isArray(result?.embeddings)||result.embeddings.some(v=>!(v instanceof Float32Array))) throw new Error('INVALID_VECTOR_TYPE');
      if(!Number.isInteger(result.dimensions)||result.embeddings.some(v=>v.length!==result.dimensions)) throw new Error('INVALID_DIMENSION');
      return normalizeVectors(result.embeddings.map(v=>Array.from(v)),input.length);
    } finally {
      try { if(typeof instance?.dispose==='function') await instance.dispose(); }
      finally {busy=false;}
    }
  }});
}

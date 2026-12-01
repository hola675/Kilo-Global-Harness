// LAI adaptador experimental Ollama | 0.1.0 | 2026-11-30
import { validateInput, normalizeVectors } from './embedding-provider.mjs';
const origin='http://127.0.0.1:11434';
const maxBytes=16*1024*1024;
export function createOllamaProvider({model,digest,fetchImpl=globalThis.fetch}={}) {
  if (typeof model!=='string' || !/^[a-zA-Z0-9][a-zA-Z0-9._/-]*:[a-zA-Z0-9._-]+$/.test(model) || /cloud/i.test(model) ||
      typeof digest!=='string' || !/^(?:sha256:)?[a-f0-9]{64}$/.test(digest)) throw new Error('MODEL_NOT_PINNED');
  let busy=false;
  async function request(path,body) {
    const response=await fetchImpl(origin+path,{method:body?'POST':'GET',headers:body?{'content-type':'application/json'}:{},body:body?JSON.stringify(body):undefined,redirect:'error',signal:AbortSignal.timeout(60000)});
    if (!response.ok) throw new Error('OLLAMA_HTTP_'+response.status);
    const reader=response.body?.getReader();
    if (!reader) throw new Error('EMPTY_RESPONSE');
    let bytes=0; const decoder=new TextDecoder(); let text='';
    try {
      while(true) {
        const {done,value}=await reader.read(); if(done) break;
        bytes+=value.byteLength; if(bytes>maxBytes) throw new Error('RESPONSE_TOO_LARGE');
        text+=decoder.decode(value,{stream:true});
      }
      return JSON.parse(text+decoder.decode());
    } finally { await reader.cancel().catch(()=>{}); reader.releaseLock(); }
  }
  return Object.freeze({id:'ollama-local',model,digest,async embed(input){
    validateInput(input);
    if(busy) throw new Error('PROVIDER_BUSY');
    busy=true;
    try {
      const inventory=await request('/api/tags');
      const installed=inventory.models?.find(x=>x.name===model && x.digest===digest);
      if(!installed) throw new Error('MODEL_NOT_INSTALLED_OR_CHANGED');
      const info=await request('/api/show',{model});
      if(!info.capabilities?.includes('embedding') || info.remote_host || info.remote_model) throw new Error('NOT_LOCAL_EMBEDDING_MODEL');
      const result=await request('/api/embed',{model,input,truncate:false,keep_alive:0});
      if(result.model!==model) throw new Error('MODEL_IDENTITY_MISMATCH');
      return normalizeVectors(result.embeddings,input.length);
    } finally {busy=false;}
  }});
}

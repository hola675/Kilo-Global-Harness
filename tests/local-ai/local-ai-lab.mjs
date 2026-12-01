// LAI-09 composición local de laboratorio | 0.2.2 | 2026-12-01
import {createResourceManager} from './resource-manager.mjs';
import {createIndexStore} from './index-store.mjs';
import {createCachedProvider} from './cached-provider.mjs';
import {createHybridRetriever} from './hybrid-retrieval.mjs';
import {createRunOnWebProvider} from './runonweb-provider.mjs';

// Configuración de confianza suministrada por el operador, no por la consulta.
// Exclusivamente fixtures; no carga modelos, no abre red ni configura Kilo.
export function createLocalAILab({documents,semanticAuthorized=false,factory,device='wasm',project,model,estimatedMiB,profile='lite',availableBytes,timeoutMs,resourceLimits}={}){
 if(typeof semanticAuthorized!=='boolean')throw Error('INVALID_AUTHORIZATION');
 const resources=createResourceManager({profile,availableBytes,timeoutMs,limits:resourceLimits});
 let store,cache,provider,closed=false,busy=false;
 try{
  if(semanticAuthorized){
   if(typeof factory!=='function'||!Number.isSafeInteger(estimatedMiB)||estimatedMiB<1)throw Error('INVALID_PROVIDER_CONFIG');
   provider=createRunOnWebProvider({factory,device});
   store=createIndexStore();
   cache=createCachedProvider({project,model,store,provider:{embed:input=>resources.run({estimatedMiB,operation:()=>provider.embed(input)})}});
  }
  const retriever=createHybridRetriever({documents,provider:cache});
  return Object.freeze({
   status:()=>({closed,busy,semanticAuthorized,resources:resources.status(),provider:provider?.status()??null}),
   async search(query,{semantic=false,k=3}={}){
    if(closed)throw Error('LAB_CLOSED');
    if(busy)throw Error('LAB_BUSY');
    if(typeof semantic!=='boolean')throw Error('INVALID_QUERY');
    if(semantic&&!semanticAuthorized)throw Error('SEMANTIC_NOT_AUTHORIZED');
    busy=true;
    try{
     if(semantic&&resources.status().quarantined){
      const result=await retriever.search(query,{k,semantic:false});
      return {...result,reason:'RESOURCE_QUARANTINED'};
     }
     if(semantic&&provider?.status().quarantined){
      const result=await retriever.search(query,{k,semantic:false});
      return {...result,reason:'PROVIDER_QUARANTINED'};
     }
     return await retriever.search(query,{k,semantic});
    }finally{busy=false;}
   },
   close(){
    if(closed)return;
    if(busy||resources.status().active)throw Error('LAB_BUSY');
    store?.close();closed=true;
   }
  });
 }catch(error){store?.close();throw error;}
}

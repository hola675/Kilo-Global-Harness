// LAI control de admisión experimental | 0.2.0 | 2026-12-01
import {freemem} from 'node:os';
const MiB=1024**2;
export const profiles=Object.freeze({
 lite:Object.freeze({budgetMiB:512,reserveMiB:1024,timeoutMs:30000}),
 professional:Object.freeze({budgetMiB:2048,reserveMiB:2048,timeoutMs:60000}),
 premium:Object.freeze({budgetMiB:4096,reserveMiB:4096,timeoutMs:120000})
});
export function createResourceManager({profile='lite',availableBytes=freemem,timeoutMs,limits}={}){
 if(!Object.hasOwn(profiles,profile)||typeof availableBytes!=='function')throw Error('INVALID_PROFILE');
 // Solo configuración explícita del operador/caller confiable, no de la consulta.
 if(limits!==undefined&&(limits===null||typeof limits!=='object'||Array.isArray(limits)))throw Error('INVALID_LIMITS');
 const p=limits===undefined?profiles[profile]:Object.freeze({budgetMiB:limits.budgetMiB,reserveMiB:limits.reserveMiB,timeoutMs:limits.timeoutMs});
 if(!Number.isSafeInteger(p.budgetMiB)||p.budgetMiB<1||!Number.isSafeInteger(p.reserveMiB)||p.reserveMiB<1||!Number.isSafeInteger(p.timeoutMs)||p.timeoutMs<1||p.timeoutMs>2147483647)throw Error('INVALID_LIMITS');
 const limit=timeoutMs??p.timeoutMs;
 if(!Number.isSafeInteger(limit)||limit<1||limit>p.timeoutMs)throw Error('INVALID_TIMEOUT');
 let active=false,quarantined=false;
 return Object.freeze({status:()=>({profile,limits:p,timeoutMs:limit,active,quarantined}),async run({estimatedMiB,operation}={}){
  if(quarantined)throw Error('RESOURCE_QUARANTINED');
  if(active)throw Error('RESOURCE_BUSY');
  if(!Number.isSafeInteger(estimatedMiB)||estimatedMiB<1||typeof operation!=='function')throw Error('INVALID_ESTIMATE');
  const free=availableBytes();
  if(!Number.isFinite(free)||free<0)throw Error('MEMORY_UNKNOWN');
  if(estimatedMiB>p.budgetMiB||estimatedMiB>free/MiB-p.reserveMiB)throw Error('RESOURCE_BUDGET');
  active=true;
  const controller=new AbortController();
  let timer;
  const work=Promise.resolve().then(()=>operation(controller.signal)).finally(()=>{active=false;});
  const deadline=new Promise((_,reject)=>{timer=setTimeout(()=>{
   quarantined=true;reject(Error('RESOURCE_TIMEOUT'));controller.abort();
  },limit);});
  try{return await Promise.race([work,deadline]);}
  finally{clearTimeout(timer);}
 }});
}

// LAI control de admisión experimental | 0.1.0 | 2026-12-01
import {freemem} from 'node:os';
const MiB=1024**2;
export const profiles=Object.freeze({
 lite:Object.freeze({budgetMiB:512,reserveMiB:1024,timeoutMs:30000}),
 professional:Object.freeze({budgetMiB:2048,reserveMiB:2048,timeoutMs:60000}),
 premium:Object.freeze({budgetMiB:4096,reserveMiB:4096,timeoutMs:120000})
});
export function createResourceManager({profile='lite',availableBytes=freemem,timeoutMs}={}){
 if(!Object.hasOwn(profiles,profile)||typeof availableBytes!=='function')throw Error('INVALID_PROFILE');
 const p=profiles[profile],limit=timeoutMs??p.timeoutMs;
 if(!Number.isSafeInteger(limit)||limit<1||limit>p.timeoutMs)throw Error('INVALID_TIMEOUT');
 let active=false,quarantined=false;
 return Object.freeze({status:()=>({profile,active,quarantined}),async run({estimatedMiB,operation}={}){
  if(quarantined)throw Error('RESOURCE_QUARANTINED');
  if(active)throw Error('RESOURCE_BUSY');
  if(!Number.isSafeInteger(estimatedMiB)||estimatedMiB<1||typeof operation!=='function')throw Error('INVALID_ESTIMATE');
  const free=availableBytes();
  if(!Number.isFinite(free)||free<0)throw Error('MEMORY_UNKNOWN');
  if(estimatedMiB>p.budgetMiB||free<(estimatedMiB+p.reserveMiB)*MiB)throw Error('RESOURCE_BUDGET');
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

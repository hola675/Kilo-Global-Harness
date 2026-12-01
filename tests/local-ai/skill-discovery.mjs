// LAI-08 recomendador contextual experimental | 0.1.0 | 2026-12-01
import {createHash} from 'node:crypto';
const rules=Object.freeze([
 ['frontend-engineering','frontend',['react','vue','svelte','@angular/core']],
 ['desktop-tauri','desktop',['@tauri-apps/api','@tauri-apps/cli']],
 ['database-modeling','data',['pg','better-sqlite3','sqlite3']],
 ['test-automation','testing',['@playwright/test','playwright','vitest']],
 ['accessibility','accessibility',['react','vue','svelte','@angular/core','astro']]
]);
const validId=s=>typeof s==='string'&&/^[a-z][a-z0-9-]{0,79}$/.test(s);
const validHash=s=>typeof s==='string'&&/^[a-f0-9]{64}$/.test(s);
const hash=bytes=>createHash('sha256').update(bytes).digest('hex');
// trustedCatalog and allowed must originate from an independently authorized snapshot.
// Only recommendations are returned; no filesystem, shell, network or skill invocation.
export function recommendSkills({packages=[],objective,allowed=[],trustedCatalog=[],limit=3}={}){
 if(!Array.isArray(packages)||packages.length>512||packages.some(x=>typeof x!=='string'||x.length>214||!x.trim())||!Array.isArray(allowed)||allowed.length>128||allowed.some(x=>!validId(x))||!Array.isArray(trustedCatalog)||trustedCatalog.length>128||!Number.isSafeInteger(limit)||limit<1||limit>5||!rules.some(r=>r[1]===objective))throw Error('INVALID_DISCOVERY_INPUT');
 const catalog=new Map();
 for(const item of trustedCatalog){
  if(!validId(item?.id)||!validHash(item.sha256)||typeof item.version!=='string'||!/^\d+\.\d+\.\d+$/.test(item.version)||catalog.has(item.id))throw Error('INVALID_CATALOG');
  catalog.set(item.id,{id:item.id,version:item.version,sha256:item.sha256});
 }
 const observed=new Set(packages),permitted=new Set(allowed),results=[];
 for(const [id,goal,signals] of rules){
  if(goal!==objective||!permitted.has(id)||!catalog.has(id))continue;
  const evidence=signals.filter(s=>observed.has(s));
  if(evidence.length)results.push({...catalog.get(id),evidence,status:'RECOMMENDED_NOT_LOADED'});
 }
 return results.slice(0,limit);
}
export function verifySkillBytes(candidate,bytes){
 if(!validId(candidate?.id)||!validHash(candidate.sha256)||!(bytes instanceof Uint8Array)||bytes.length<1||bytes.length>262144)throw Error('INVALID_SKILL_EVIDENCE');
 return hash(bytes)===candidate.sha256?'MATCH':'MISMATCH';
}

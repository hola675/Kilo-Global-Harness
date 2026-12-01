// LIRO-02 verificación de paquete offline | 0.1.0 | 2026-12-01
import {createHash} from 'node:crypto';
import {createReadStream} from 'node:fs';
import {lstat,realpath} from 'node:fs/promises';
import {isAbsolute,join} from 'node:path';
const roles=['sdk','lockfile','weights','config','tokenizer','runtime','license'];
const hex=s=>typeof s==='string'&&/^[a-f0-9]{64}$/.test(s);
const sha=bytes=>createHash('sha256').update(bytes).digest('hex');
const validPath=p=>typeof p==='string'&&p.length<=240&&p.split('/').every(s=>/^[a-zA-Z0-9_][a-zA-Z0-9._-]{0,99}$/.test(s)&&!s.endsWith('.')&&!/^(con|prn|aux|nul|com[0-9]|lpt[0-9])(?:\.|$)/i.test(s));
const maxBytes=1024**3;
export async function verifyOfflineBundle({root,manifestBytes,approvedSha256}={}){
 if(typeof root!=='string'||!isAbsolute(root)||/^[\\/]{2}/.test(root)||!(manifestBytes instanceof Uint8Array)||manifestBytes.length<1||manifestBytes.length>65536||!hex(approvedSha256))throw Error('INVALID_BUNDLE_CONFIG');
 if(sha(manifestBytes)!==approvedSha256)throw Error('MANIFEST_NOT_APPROVED');
 const m=JSON.parse(new TextDecoder('utf-8',{fatal:true}).decode(manifestBytes));
 if(m?.schemaVersion!==1||m.sdk!=='runonweb'||m.sdkVersion!=='0.1.0'||m.sdkCommit!=='878f193348e76af50d97c539972ef383f6be824e'||m.model!=='Xenova/all-MiniLM-L6-v2'||typeof m.modelRevision!=='string'||!/^[a-f0-9]{40}$/.test(m.modelRevision)||!['wasm','webgpu'].includes(m.device)||m.dtype!==(m.device==='wasm'?'q8':'fp16')||!Array.isArray(m.files)||m.files.length<roles.length||m.files.length>128)throw Error('INVALID_MANIFEST');
 const paths=new Set(),seenRoles=new Set();let total=0;
 for(const f of m.files){
  if(!validPath(f?.path)||paths.has(f.path.toLowerCase())||!roles.includes(f.role)||!hex(f.sha256)||!Number.isSafeInteger(f.bytes)||f.bytes<1||f.bytes>512*1024**2)throw Error('INVALID_ARTIFACT');
  paths.add(f.path.toLowerCase());seenRoles.add(f.role);total+=f.bytes;
 }
 if(total>maxBytes||roles.some(r=>!seenRoles.has(r)))throw Error('INCOMPLETE_OR_OVERSIZED_BUNDLE');
 const base=await realpath(root);
 if(!(await lstat(base)).isDirectory())throw Error('INVALID_ROOT');
 for(const f of m.files){
  let current=base;const parts=f.path.split('/');
  for(let i=0;i<parts.length;i++){
   current=join(current,parts[i]);const info=await lstat(current);
   if(info.isSymbolicLink()||(i<parts.length-1?!info.isDirectory():!info.isFile()||info.nlink!==1||info.size!==f.bytes))throw Error('ARTIFACT_TYPE_OR_SIZE');
  }
  if(await realpath(current)!==current)throw Error('ARTIFACT_REDIRECTED');
  const hash=createHash('sha256');let count=0;
  for await(const chunk of createReadStream(current)){count+=chunk.length;if(count>f.bytes)throw Error('ARTIFACT_SIZE_CHANGED');hash.update(chunk);}
  if(count!==f.bytes||hash.digest('hex')!==f.sha256)throw Error('ARTIFACT_HASH_MISMATCH');
 }
 return Object.freeze({status:'BUNDLE_FILES_MATCH',manifestSha256:approvedSha256,model:m.model,modelRevision:m.modelRevision,device:m.device,files:m.files.length,bytes:total,inference:'NOT_RUN',networkIsolation:'NOT_VERIFIED'});
}

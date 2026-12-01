// LIRO-03 planificación de disponibilidad | 0.1.1 | 2026-12-01
const modules=Object.freeze({ocr:['wasm','webgpu'],embed:['wasm','webgpu'],translate:['wasm'],stt:['wasm','webgpu'],clean:['wasm','webgpu'],caption:['wasm','webgpu'],detect:['wasm'],depth:['wasm','webgpu'],'remove-bg':['wasm','webgpu'],classify:['wasm','webgpu'],emoji:['wasm'],tts:['wasm','webgpu'],image:['webgpu']});
for(const backends of Object.values(modules))Object.freeze(backends);
export const catalog=modules;
const hex=s=>typeof s==='string'&&/^[a-f0-9]{64}$/.test(s);
const int=n=>Number.isSafeInteger(n)&&n>=0;
// Trusted observations only; no discovery, network, download or inference.
export function planModel({module,backend,mode,network='unknown',acquisitionAuthorized=false,approvedIdentity,licenseApproved=false,packageIdentity,packageVerified=false,connectedVerified=false,offlineVerified=false,offlineValidationAuthorized=false,egressBlocked=false,hardwareCompatible=false,estimatedMiB,freeMiB,reserveMiB=1024,downloadBytes,freeDiskBytes}={}){
 if(typeof module!=='string'||!Object.hasOwn(catalog,module)||!['wasm','webgpu'].includes(backend)||!['online','hybrid','offline'].includes(mode)||!['available','unavailable','unknown'].includes(network)||![acquisitionAuthorized,licenseApproved,packageVerified,connectedVerified,offlineVerified,offlineValidationAuthorized,egressBlocked,hardwareCompatible].every(v=>typeof v==='boolean')||!int(reserveMiB))throw Error('INVALID_MODEL_REQUEST');
 const result=(action,reason)=>Object.freeze({module,backend,mode,action,reason,provider:'runonweb',execution:'NOT_RUN'});
 if(!catalog[module].includes(backend)||!hardwareCompatible)return result('BLOCKED','BACKEND_UNAVAILABLE');
 if(!hex(approvedIdentity)||!licenseApproved)return result('BLOCKED','APPROVAL_REQUIRED');
 if(!int(estimatedMiB)||estimatedMiB===0||!int(freeMiB)||freeMiB<reserveMiB||estimatedMiB>freeMiB-reserveMiB)return result('BLOCKED','MEMORY_BUDGET');
 const ready=packageVerified&&packageIdentity===approvedIdentity;
 if(mode==='offline'||network==='unavailable'){
  if(!ready)return result('BLOCKED','LOCAL_PACKAGE_REQUIRED');
  if(!egressBlocked)return result('BLOCKED','OFFLINE_EVIDENCE_REQUIRED');
  if(!offlineVerified)return offlineValidationAuthorized?result('VALIDATE_LOCAL','OFFLINE_VALIDATION_AUTHORIZED'):result('BLOCKED','OFFLINE_EVIDENCE_REQUIRED');
  return result('READY_LOCAL','OFFLINE_VERIFIED');
 }
 if(ready&&offlineVerified&&egressBlocked)return result('READY_LOCAL','OFFLINE_VERIFIED');
 if(network!=='available')return result('BLOCKED','NETWORK_UNKNOWN');
 if(ready)return connectedVerified?result('READY_CONNECTED','CONNECTED_VERIFIED'):result('VALIDATE_CONNECTED','CONNECTED_EVIDENCE_REQUIRED');
 if(!acquisitionAuthorized)return result('BLOCKED','ACQUISITION_NOT_AUTHORIZED');
 if(!int(downloadBytes)||downloadBytes===0||!int(freeDiskBytes)||downloadBytes>freeDiskBytes)return result('BLOCKED','DISK_BUDGET');
 return result('PREPARE_PACKAGE','AUTHORIZED_ACQUISITION');
}

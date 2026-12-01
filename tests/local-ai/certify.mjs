// LAI-10 verificación de laboratorio | 0.1.4 | 2026-12-01
import {spawnSync} from 'node:child_process';
import {fileURLToPath} from 'node:url';
const cwd=fileURLToPath(new URL('.',import.meta.url));
const tests=['embedding-provider.test.mjs','runonweb-provider.test.mjs','hybrid-retrieval.test.mjs','index-store.test.mjs','resource-manager.test.mjs','cached-provider.test.mjs','skill-discovery.test.mjs','local-ai-lab.test.mjs','offline-bundle.test.mjs','model-manager.test.mjs','document-plan.test.mjs'];
const steps=[['--test',...tests],['retrieval-baseline.mjs']];
console.log(JSON.stringify({runtime:process.version,platform:process.platform,arch:process.arch,scope:'synthetic-lab-only'}));
for(const args of steps){
 const r=spawnSync(process.execPath,args,{cwd,stdio:'inherit',shell:false,timeout:120000,windowsHide:true});
 if(r.error||r.status!==0){console.error('LAI_LAB_FAILED',r.error?.code??r.status??r.signal);process.exit(1);}
}
console.log('LAI_LAB_PASS; real inference, Windows certification and Kilo activation are separate gates.');

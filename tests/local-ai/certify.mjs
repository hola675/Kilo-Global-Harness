// LAI-10 / OP-01 verificación de laboratorio | 0.2.3 | 2026-12-01
import {spawnSync} from 'node:child_process';
import {fileURLToPath} from 'node:url';
import {readFileSync} from 'node:fs';
import {createHash} from 'node:crypto';
import {join} from 'node:path';
import {validateTap,validateBaseline} from './certification-report.mjs';
const cwd=fileURLToPath(new URL('.',import.meta.url));
const tests=['embedding-provider.test.mjs','runonweb-provider.test.mjs','hybrid-retrieval.test.mjs','index-store.test.mjs','resource-manager.test.mjs','cached-provider.test.mjs','skill-discovery.test.mjs','local-ai-lab.test.mjs','offline-bundle.test.mjs','model-manager.test.mjs','document-plan.test.mjs','certification-report.test.mjs','prepare-runonweb.test.mjs'];
const sources=['certify.mjs','retrieval-baseline.mjs',...tests,...tests.map(name=>name.replace('.test.mjs','.mjs'))].sort();
const hashes=()=>Object.fromEntries(sources.map(name=>[name,createHash('sha256').update(readFileSync(join(cwd,name))).digest('hex')]));
function run(args){
 const r=spawnSync(process.execPath,args,{cwd,encoding:'utf8',shell:false,timeout:120000,windowsHide:true,maxBuffer:4*1024*1024});
 if(r.stdout)process.stdout.write(r.stdout);
 if(r.stderr)process.stderr.write(r.stderr);
 if(r.error||r.status!==0)throw Error('LAB_CHILD_FAILED');
 return r.stdout;
}
console.log(JSON.stringify({runtime:process.version,platform:process.platform,arch:process.arch,scope:'synthetic-lab-only'}));
try{
 const before=hashes();
 const testsResult=validateTap(run(['--test','--test-reporter=tap',...tests]),process.platform);
 const baseline=validateBaseline(run(['retrieval-baseline.mjs']));
 if(JSON.stringify(hashes())!==JSON.stringify(before))throw Error('LAB_SOURCE_CHANGED');
 console.log(JSON.stringify({schemaVersion:'0.2.3',scope:'synthetic-lab-only',runtime:process.version,platform:process.platform,arch:process.arch,...testsResult,baseline,sourceSha256:before,realInference:'NOT_RUN',kiloIntegration:'NOT_RUN',independentReview:'NOT_VERIFIED'}));
}catch(error){console.error('LAI_LAB_FAILED',error.message);process.exitCode=1;}

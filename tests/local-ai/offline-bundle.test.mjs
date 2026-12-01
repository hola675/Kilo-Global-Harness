// LIRO-02 pruebas de integridad | 0.1.0 | 2026-12-01
import test from 'node:test';
import assert from 'node:assert/strict';
import {createHash} from 'node:crypto';
import {mkdtemp,writeFile,rm,symlink,link} from 'node:fs/promises';
import {tmpdir} from 'node:os';
import {join} from 'node:path';
import {verifyOfflineBundle} from './offline-bundle.mjs';
const sha=b=>createHash('sha256').update(b).digest('hex');
async function fixture(t){
 const root=await mkdtemp(join(tmpdir(),'liro-'));t.after(()=>rm(root,{recursive:true,force:true}));
 const files=[];
 for(const role of ['sdk','lockfile','weights','config','tokenizer','runtime','license']){
  const path=role+'.bin',data=Buffer.from(role);await writeFile(join(root,path),data);files.push({path,role,bytes:data.length,sha256:sha(data)});
 }
 const manifest={schemaVersion:1,sdk:'runonweb',sdkVersion:'0.1.0',sdkCommit:'878f193348e76af50d97c539972ef383f6be824e',model:'Xenova/all-MiniLM-L6-v2',modelRevision:'a'.repeat(40),device:'wasm',dtype:'q8',files};
 const args=()=>{const manifestBytes=Buffer.from(JSON.stringify(manifest));return {root,manifestBytes,approvedSha256:sha(manifestBytes)};};
 return {root,manifest,args,verify:()=>verifyOfflineBundle(args())};
}
test('paquete sintético íntegro no certifica inferencia',async t=>{const f=await fixture(t);const r=await f.verify();assert.equal(r.status,'BUNDLE_FILES_MATCH');assert.equal(r.files,7);assert.equal(r.inference,'NOT_RUN');assert.equal(r.networkIsolation,'NOT_VERIFIED');});
test('manifiesto no aprobado',async t=>{const f=await fixture(t);await assert.rejects(verifyOfflineBundle({...f.args(),approvedSha256:'0'.repeat(64)}),/MANIFEST_NOT_APPROVED/);});
test('cuantización incompatible',async t=>{const f=await fixture(t);f.manifest.device='webgpu';await assert.rejects(f.verify(),/INVALID_MANIFEST/);});
test('modelo o versión no fijados',async t=>{const f=await fixture(t);f.manifest.modelRevision='main';await assert.rejects(f.verify(),/INVALID_MANIFEST/);});
test('falta rol requerido',async t=>{const f=await fixture(t);f.manifest.files[0].role='runtime';await assert.rejects(f.verify(),/INCOMPLETE_OR_OVERSIZED/);});
test('rutas inseguras y duplicados por mayúsculas',async t=>{const f=await fixture(t);for(const path of ['../weights.bin','C:/weights.bin','a\\b','CON.bin','x.','/x','SDK.bin']){f.manifest.files[1].path=path;await assert.rejects(f.verify(),/INVALID_ARTIFACT/);}});
test('artefacto modificado con mismo tamaño',async t=>{const f=await fixture(t);await writeFile(join(f.root,'sdk.bin'),'bad');await assert.rejects(f.verify(),/ARTIFACT_HASH_MISMATCH/);});
test('artefacto truncado o ausente',async t=>{const f=await fixture(t);await writeFile(join(f.root,'sdk.bin'),'x');await assert.rejects(f.verify(),/ARTIFACT_TYPE_OR_SIZE/);await rm(join(f.root,'sdk.bin'));await assert.rejects(f.verify(),{code:'ENOENT'});});
test('enlace simbólico rechazado', {skip:process.platform==='win32'},async t=>{const f=await fixture(t);await rm(join(f.root,'sdk.bin'));await symlink(join(f.root,'weights.bin'),join(f.root,'sdk.bin'));await assert.rejects(f.verify(),/ARTIFACT_TYPE_OR_SIZE/);});
test('enlace duro rechazado',async t=>{const f=await fixture(t);await link(join(f.root,'sdk.bin'),join(f.root,'alias.bin'));await assert.rejects(f.verify(),/ARTIFACT_TYPE_OR_SIZE/);});

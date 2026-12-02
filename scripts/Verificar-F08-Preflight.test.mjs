// KILO-GLOBAL-HARNESS-TEAM | Version: 0.1.0 | Fecha: 2026-12-02
import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { createHash } from 'node:crypto';
import { compareBytes, labPath, validatePins, inspectFile, parseArgs } from './Verificar-F08-Preflight.mjs';
const blob = b=>createHash('sha1').update(`blob ${b.length}\0`).update(b).digest('hex');
const expected = blob(Buffer.from('uno\ndos\n'));
test('exacto y CRLF solamente',()=>{
  assert.equal(compareBytes(Buffer.from('uno\ndos\n'),expected),'MATCH_EXACT');
  assert.equal(compareBytes(Buffer.from('uno\r\ndos\r\n'),expected),'MATCH_EOL_NORMALIZED');
  for(const s of ['uno\ndos','uno\rdos\n','\ufeffuno\ndos\n','uno \ndos\n']) assert.equal(compareBytes(Buffer.from(s),expected),'MISMATCH');
});
test('mapeo fijo y rechazo de rutas',()=>{
  assert.equal(labPath('team/policies/AGENTS.md'),'AGENTS.md');
  assert.equal(labPath('team/contracts/README.md'),null);
  assert.equal(labPath('team/agents/team-quality.md'),'.kilo/agents/team-quality.md');
  assert.equal(labPath('team/skills/design-system/references/crystal-world.md'),'.kilo/skills/design-system/references/crystal-world.md');
  assert.throws(()=>labPath('team/skills/../SKILL.md'));
  assert.throws(()=>labPath('team/agents/code.md'));
});
test('pin inválido falla cerrado',()=>{
  assert.throws(()=>validatePins({sourceFiles:[]}));
  const pins=Array.from({length:80},(_,i)=>({path:'team/skills/'+ 'a'.repeat(i+1)+'/SKILL.md',blob:'0'.repeat(40),mode:'100644'}));
  assert.throws(()=>validatePins({sourceRevision:'189b976d711529ea089efa98c7c0b7d790ba2e7d',sourceTree:'b58d6f311801e9ecb9a27bf4a4b75d89212b10ce',sourceFiles:pins}),/PIN_DIGEST_MISMATCH/);
});
test('archivo regular, ausencia, deriva y traversal',t=>{
  const root=fs.mkdtempSync(path.join(fs.realpathSync(os.tmpdir()),'f08-preflight-test-'));
  t.after(()=>fs.rmSync(root,{recursive:true,force:true}));
  const file=path.join(root,'fixture.md');
  fs.writeFileSync(file,'uno\ndos\n');
  const r=inspectFile(root,'fixture.md',expected);
  assert.equal(r.status,'MATCH_EXACT'); assert.equal(r.bytes,8); assert.match(r.sha256,/^[a-f0-9]{64}$/);
  assert.equal(inspectFile(root,'missing.md',expected).status,'ABSENT');
  assert.equal(inspectFile(root,'../fixture.md',expected).status,'BLOCKED');
  fs.writeFileSync(file,'different'); assert.equal(inspectFile(root,'fixture.md',expected).status,'MISMATCH');
});
test('enlace de directorio no se sigue',t=>{
  const root=fs.mkdtempSync(path.join(fs.realpathSync(os.tmpdir()),'f08-preflight-test-'));
  t.after(()=>fs.rmSync(root,{recursive:true,force:true}));
  fs.mkdirSync(path.join(root,'target')); fs.writeFileSync(path.join(root,'target','fixture.md'),'uno\ndos\n');
  fs.symlinkSync(path.join(root,'target'),path.join(root,'link'),process.platform==='win32'?'junction':'dir');
  assert.equal(inspectFile(root,'link/fixture.md',expected).status,'BLOCKED');
});
test('argumentos explícitos, sin duplicados',()=>{
  const p=path.resolve(os.tmpdir(),'lab');
  assert.deepEqual(parseArgs(['--lab',p]),{'--lab':p});
  for(const a of [['--lab'],['--lab','relative'],['--lab',p,'--lab',p],['--unknown',p]]) assert.throws(()=>parseArgs(a));
});

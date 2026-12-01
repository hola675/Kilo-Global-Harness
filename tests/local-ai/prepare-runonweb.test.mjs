// OP-02 pruebas de preparación de fuente | 0.1.0 | 2026-12-01
import test from 'node:test';
import assert from 'node:assert/strict';
import {mkdtemp,writeFile,readFile,rm} from 'node:fs/promises';
import {tmpdir} from 'node:os';
import {join} from 'node:path';
import {applyEmbedEdits,prepareEmbedSource,prepareEmbedFile,upstreamSource} from './prepare-runonweb.mjs';
// Fixture de anclas, no código de SDK ni prueba de inferencia.
const source=[
 '  model?: string\n  device?: Device',
 '  #model: string\n  #device: Device',
 '    this.#model = options.model ?? DEFAULT_MODEL',
 '        model: this.#model,\n        device: this.#device,',
 '  dispose(): void {',
 '    void pipe?.dispose?.()',
 '    embedder.dispose()',
 '  const dim = Math.floor(flat.length / batchSize)'
].join('\n\n');
test('ajuste propaga ruta local y revisión explícitas',()=>{const p=applyEmbedEdits(source);assert.match(p,/modelPath: this\.#modelPath/);assert.match(p,/revision: this\.#revision/);assert.match(p,/local_files_only: true/);assert.match(p,/\^\[a-f0-9\]\{40\}\$/);});
test('ajuste espera dispose y corrige división de lote',()=>{const p=applyEmbedEdits(source);assert.match(p,/async dispose\(\): Promise<void>/);assert.match(p,/await pipe\?\.dispose\?\.\(\)/);assert.match(p,/await embedder\.dispose\(\)/);assert.match(p,/flat\.length % batchSize !== 0/);assert.doesNotMatch(p,/Math\.floor/);});
test('anclas faltantes o repetidas y reaplicación se rechazan',()=>{for(const bad of [source.replace('  dispose(): void {',''),source+'\n  dispose(): void {',applyEmbedEdits(source)])assert.throws(()=>applyEmbedEdits(bad),/PATCH_CONTEXT_MISMATCH/);});
test('fuente sintética o modificada no acredita origen',()=>{for(const bytes of [Buffer.from(source),Buffer.alloc(upstreamSource.bytes),null])assert.throws(()=>prepareEmbedSource(bytes),/UPSTREAM_SOURCE_MISMATCH/);});
test('archivo no aprobado no crea ni sobrescribe salida',async t=>{const dir=await mkdtemp(join(tmpdir(),'runonweb-prepare-'));t.after(()=>rm(dir,{recursive:true,force:true}));const input=join(dir,'input.ts'),output=join(dir,'output.ts');await writeFile(input,Buffer.alloc(upstreamSource.bytes));await assert.rejects(prepareEmbedFile(input,output),/UPSTREAM_SOURCE_MISMATCH/);await assert.rejects(readFile(output),{code:'ENOENT'});await writeFile(output,'preservar');await assert.rejects(prepareEmbedFile(input,output),/UPSTREAM_SOURCE_MISMATCH/);assert.equal(await readFile(output,'utf8'),'preservar');});

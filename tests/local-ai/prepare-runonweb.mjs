// OP-02 preparación de fuente RunOnWeb | 0.1.0 | 2026-12-01
import {createHash} from 'node:crypto';
import {lstat,readFile,writeFile} from 'node:fs/promises';
import {resolve} from 'node:path';
import {fileURLToPath} from 'node:url';
export const upstreamSource=Object.freeze({commit:'878f193348e76af50d97c539972ef383f6be824e',blob:'bae3b33bf1872c5d3fd44e6eb5ab6f7b26bad35d',sha256:'380a9301017d91aa811f618ce5449d72bc82d512adbf1158d374b9c44c7db91a',bytes:5682});
const sha=bytes=>createHash('sha256').update(bytes).digest('hex');
// Transformación textual pura. Por sí sola no acredita origen ni autoriza ejecución.
export function applyEmbedEdits(source){
 if(typeof source!=='string')throw Error('INVALID_SOURCE');
 const edits=[
  ['  model?: string\n  device?: Device','  model?: string\n  modelPath?: string\n  revision?: string\n  device?: Device'],
  ['  #model: string\n  #device: Device','  #model: string\n  #modelPath?: string\n  #revision?: string\n  #device: Device'],
  ['    this.#model = options.model ?? DEFAULT_MODEL','    if (options.revision !== undefined && !/^[a-f0-9]{40}$/.test(options.revision)) throw new Error(\'Invalid model revision\')\n    if (options.modelPath !== undefined && !options.modelPath.trim()) throw new Error(\'Invalid model path\')\n    this.#modelPath = options.modelPath\n    this.#revision = options.revision\n    this.#model = options.model ?? DEFAULT_MODEL'],
  ['        model: this.#model,\n        device: this.#device,','        model: this.#model,\n        modelPath: this.#modelPath,\n        pipelineOptions: {\n          ...(this.#revision ? { revision: this.#revision } : {}),\n          ...(this.#modelPath ? { local_files_only: true } : {}),\n        },\n        device: this.#device,'],
  ['  dispose(): void {','  async dispose(): Promise<void> {'],
  ['    void pipe?.dispose?.()','    await pipe?.dispose?.()'],
  ['    embedder.dispose()','    await embedder.dispose()'],
  ['  const dim = Math.floor(flat.length / batchSize)','  if (flat.length < batchSize || flat.length % batchSize !== 0) throw new Error(\'Invalid embedding batch shape\')\n  const dim = flat.length / batchSize']
 ];
 for(const [before,after] of edits){
  const i=source.indexOf(before);
  if(i<0||source.indexOf(before,i+before.length)>=0)throw Error('PATCH_CONTEXT_MISMATCH');
  source=source.slice(0,i)+after+source.slice(i+before.length);
 }
 return source;
}
export function prepareEmbedSource(bytes){
 if(!(bytes instanceof Uint8Array)||bytes.length!==upstreamSource.bytes||sha(bytes)!==upstreamSource.sha256)throw Error('UPSTREAM_SOURCE_MISMATCH');
 const source=new TextDecoder('utf-8',{fatal:true}).decode(bytes);
 const output=Buffer.from(applyEmbedEdits(source),'utf8');
 return {output,sourceSha256:upstreamSource.sha256,outputSha256:sha(output),status:'SOURCE_PREPARED_NOT_EXECUTED'};
}
// CLI: solo copia de origen exacta y archivo nuevo explícito; sin instalación ni imports de SDK.
export async function prepareEmbedFile(input,output){
 if(typeof input!=='string'||!input||typeof output!=='string'||!output)throw Error('INVALID_PATH');
 const info=await lstat(input);
 if(!info.isFile()||info.isSymbolicLink()||info.size!==upstreamSource.bytes)throw Error('UPSTREAM_SOURCE_MISMATCH');
 const result=prepareEmbedSource(await readFile(input));
 await writeFile(output,result.output,{flag:'wx',mode:0o600});
 return {sourceSha256:result.sourceSha256,outputSha256:result.outputSha256,status:result.status,inference:'NOT_RUN',networkIsolation:'NOT_VERIFIED'};
}
if(process.argv[1]&&resolve(process.argv[1])===fileURLToPath(import.meta.url)){
 try{
  if(process.argv.length!==4)throw Error('USAGE: node prepare-runonweb.mjs <upstream-index.ts> <new-index.ts>');
  console.log(JSON.stringify(await prepareEmbedFile(process.argv[2],process.argv[3])));
 }catch(error){console.error('PREPARATION_FAILED',error.code??error.message);process.exitCode=1;}
}

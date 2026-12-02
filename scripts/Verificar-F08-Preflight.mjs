// KILO-GLOBAL-HARNESS-TEAM | Version: 0.1.0 | Fecha: 2026-12-02
// F08.11: inspección local de solo lectura; no certifica runtime.
import fs from 'node:fs';
import path from 'node:path';
import { createHash } from 'node:crypto';
import { fileURLToPath } from 'node:url';

const REV = '189b976d711529ea089efa98c7c0b7d790ba2e7d';
const TREE = 'b58d6f311801e9ecb9a27bf4a4b75d89212b10ce';
const PIN = '9db7515ba5347f10560aae4a7e37b9f22e8e364bc481ae21374ce87e3f65a4e2';
const hash = (bytes, alg = 'sha256') => createHash(alg).update(bytes).digest('hex');
const blob = bytes => createHash('sha1').update(`blob ${bytes.length}\0`).update(bytes).digest('hex');
const norm = p => process.platform === 'win32' ? p.toLowerCase() : p;
function safePath(p, directory = false) {
  if (!path.isAbsolute(p) || (process.platform === 'win32' && !/^[A-Za-z]:[\\/]/.test(p))) throw Error('LOCAL_PATH_REQUIRED');
  const full = path.resolve(p);
  let current = full;
  while (true) {
    const s = fs.lstatSync(current);
    if (s.isSymbolicLink() || (current !== full || directory ? !s.isDirectory() : !s.isFile())) throw Error('UNSAFE_PATH');
    const parent = path.dirname(current);
    if (parent === current) break;
    current = parent;
  }
  if (norm(fs.realpathSync(full)) !== norm(full)) throw Error('PATH_REDIRECTED');
  return full;
}
const stable = (a,b) => a.dev === b.dev && a.ino === b.ino && a.size === b.size && a.mtimeMs === b.mtimeMs && a.ctimeMs === b.ctimeMs;
function readStable(p, binary = false) {
  const full = safePath(p);
  const before = fs.statSync(full);
  if (!binary && before.size > 8 * 1024 * 1024) throw Error('TEXT_TOO_LARGE');
  const fd = fs.openSync(full, 'r');
  try {
    if (!stable(before, fs.fstatSync(fd))) throw Error('CHANGED_DURING_READ');
    const chunks = [], digest = createHash('sha256'), buf = Buffer.alloc(65536);
    let count = 0, n;
    while ((n = fs.readSync(fd, buf, 0, buf.length, null)) > 0) {
      count += n;
      if (count > before.size) throw Error('CHANGED_DURING_READ');
      digest.update(buf.subarray(0,n));
      if (!binary) chunks.push(Buffer.from(buf.subarray(0,n)));
    }
    if (count !== before.size || !stable(before, fs.fstatSync(fd)) || !stable(before, fs.statSync(safePath(full)))) throw Error('CHANGED_DURING_READ');
    return { bytes: count, sha256: digest.digest('hex'), data: binary ? null : Buffer.concat(chunks) };
  } finally { fs.closeSync(fd); }
}
export function compareBytes(bytes, expected) {
  if (blob(bytes) === expected) return 'MATCH_EXACT';
  // Sólo CRLF -> LF; no elimina BOM, CR aislado ni espacios.
  const lf = Buffer.from(bytes.toString('latin1').replace(/\r\n/g,'\n'),'latin1');
  return blob(lf) === expected ? 'MATCH_EOL_NORMALIZED' : 'MISMATCH';
}
export function labPath(p) {
  if (p === 'team/policies/AGENTS.md') return 'AGENTS.md';
  if (p === 'team/contracts/README.md') return null;
  if (/^team\/agents\/team-[a-z-]+\.md$/.test(p)) return '.kilo/' + p.slice(5);
  if (/^team\/skills\/[a-z-]+\/(?:SKILL\.md|references\/[a-z-]+\.md)$/.test(p)) return '.kilo/' + p.slice(5);
  throw Error('INVALID_PIN_PATH');
}
export function validatePins(prep) {
  if (prep.sourceRevision !== REV || prep.sourceTree !== TREE || !Array.isArray(prep.sourceFiles) || prep.sourceFiles.length !== 80) throw Error('PIN_IDENTITY_MISMATCH');
  const pins = prep.sourceFiles;
  for (const p of pins) {
    labPath(p.path);
    if (!/^[a-f0-9]{40}$/.test(p.blob) || p.mode !== '100644') throw Error('INVALID_PIN');
  }
  if (new Set(pins.map(p=>p.path)).size !== 80 || hash(pins.map(p=>`${p.path}\t${p.blob}\t${p.mode}`).sort().join('\n')+'\n') !== PIN) throw Error('PIN_DIGEST_MISMATCH');
  return pins;
}
export function inspectFile(root, relative, expected) {
  try {
    if (relative.split('/').some(s=>!s || s === '.' || s === '..' || !/^[A-Za-z0-9_.-]+$/.test(s))) throw Error('INVALID_RELATIVE_PATH');
    const f = readStable(path.join(safePath(root,true), ...relative.split('/')));
    return { path: relative, status: compareBytes(f.data,expected), sha256: f.sha256, bytes: f.bytes };
  } catch (e) { return { path: relative, status: e.code === 'ENOENT' ? 'ABSENT' : 'BLOCKED' }; }
}
function binaryEvidence(p) {
  if (!p) return { status:'NOT_RUN' };
  try {
    if (!/\.exe$/i.test(p)) throw Error('NOT_EXE');
    const f = readStable(p,true);
    return { status:'FILE_HASH_OBSERVED', bytes:f.bytes, sha256:f.sha256, execution:'NOT_RUN', provenance:'NOT_VERIFIED' };
  } catch { return { status:'BLOCKED' }; }
}
export function parseArgs(args) {
  const result = {};
  for (let i=0;i<args.length;i+=2) {
    const k=args[i], v=args[i+1];
    if (!['--lab','--cli','--desktop'].includes(k) || Object.hasOwn(result,k) || !v || !path.isAbsolute(v)) throw Error('INVALID_ARGUMENTS');
    result[k]=v;
  }
  return result;
}
const good = r => ['MATCH_EXACT','MATCH_EOL_NORMALIZED'].includes(r.status);
function main() {
  const args = parseArgs(process.argv.slice(2));
  const repo = safePath(path.resolve(path.dirname(fileURLToPath(import.meta.url)),'..'),true);
  const prep = JSON.parse(readStable(path.join(repo,'registry','manifest.json')).data.toString('utf8')).f08Candidate.evaluationPreparation;
  const pins = validatePins(prep);
  const source = pins.map(p=>inspectFile(repo,p.path,p.blob));
  const lab = args['--lab'] ? pins.filter(p=>labPath(p.path)!==null).map(p=>inspectFile(args['--lab'],labPath(p.path),p.blob)) : [];
  const binaries = { cli:binaryEvidence(args['--cli']), desktop:binaryEvidence(args['--desktop']) };
  const mismatch = [...source,...lab].some(r=>!good(r)) || Object.values(binaries).some(r=>r.status==='BLOCKED');
  const complete = lab.length===79 && Object.values(binaries).every(r=>r.status==='FILE_HASH_OBSERVED');
  const exit = mismatch ? 1 : complete ? 0 : 2;
  console.log(JSON.stringify({version:'0.1.0',sourceRevision:REV,sourceTree:TREE,pinDigest:PIN,source,lab,binaries,controls:{P1:'NOT_VERIFIED',P2:'NOT_VERIFIED',P3:'NOT_RUN',P4:'NOT_RUN',P5:'NOT_RUN',P6:'NOT_RUN'},scope:'STATIC_CONTENT_ONLY; ownership, extra files, effective paths, permissions, runtime and independent review not certified',exit},null,2));
  process.exitCode=exit;
}
if (process.argv[1] && path.resolve(process.argv[1])===fileURLToPath(import.meta.url)) {
  try { main(); } catch { console.log(JSON.stringify({version:'0.1.0',status:'BLOCKED_INPUT_OR_SOURCE',exit:1})); process.exitCode=1; }
}

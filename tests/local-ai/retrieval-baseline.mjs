// Kilo Local AI — baseline sintética de recuperación
// Versión: 0.1.0 | Fecha: 2026-11-30
import { performance } from 'node:perf_hooks';
import { createHash } from 'node:crypto';
import assert from 'node:assert/strict';

export const corpus = Object.freeze([
  { id: 'routing', text: 'Code asigna especialistas y distribuye tareas independientes.' },
  { id: 'recovery', text: 'Recuperar contexto después de compactación y preservar decisiones verificables.' },
  { id: 'security', text: 'No enviar secretos a proveedores externos. Permisos mínimos por agente.' },
  { id: 'frontend', text: 'Lumen verifica accesibilidad, contraste y movimiento reducido.' },
  { id: 'runtime', text: 'WebGPU WASM cuantización y memoria disponible para inferencia.' },
  { id: 'exact', text: 'team-context-recovery SKILL.md checkpoint_id SHA256' },
  { id: 'english', text: 'Offline model loading and embedding retrieval with memory limits.' },
  { id: 'conflict', text: 'Reconciliar una reserva incierta antes de reenviar una operación.' }
].map(Object.freeze));

export const cases = Object.freeze([
  { query: 'compactación contexto', expected: 'recovery' },
  { query: 'secreto permisos agente', expected: 'security' },
  { query: 'WebGPU WASM', expected: 'runtime' },
  { query: 'team-context-recovery', expected: 'exact' },
  { query: 'checkpoint_id', expected: 'exact' },
  { query: 'offline embedding retrieval', expected: 'english' },
  { query: 'reserva incierta', expected: 'conflict' },
  { query: 'movimiento reducido', expected: 'frontend' },
  { query: 'restaurar continuidad tras interrupción', expected: 'recovery' },
  { query: 'repartir encargos simultáneos', expected: 'routing' }
].map(Object.freeze));

const normalize = s => s.normalize('NFD').replace(/\p{M}/gu, '').toLowerCase();
const tokens = s => [...new Set(normalize(s).match(/[\p{L}\p{N}_-]+/gu) ?? [])];
export function search(query, docs = corpus, k = 3) {
  if (typeof query !== 'string' || query.length > 512 || !Number.isInteger(k) || k < 1 || k > 10) throw new RangeError('INVALID_QUERY');
  const q = tokens(query);
  if (!q.length) return [];
  return docs.map(doc => {
    const terms = new Set(tokens(doc.text));
    const score = q.reduce((sum, term) => sum + Number(terms.has(term)), 0);
    return { id: doc.id, score };
  }).filter(x => x.score > 0).sort((a,b) => b.score-a.score || (a.id < b.id ? -1 : a.id > b.id ? 1 : 0)).slice(0,k);
}
export function evaluate(retrieve) {
  const started = performance.now();
  const results = cases.map(({query,expected}) => {
    const ids = retrieve(query).map(x => x.id);
    return { query, expected, ids, rank: ids.indexOf(expected)+1 };
  });
  return { fixtureSha256: createHash('sha256').update(JSON.stringify({corpus,cases})).digest('hex'),
    top1: results.filter(x=>x.rank===1).length/results.length,
    recallAt3: results.filter(x=>x.rank>0 && x.rank<=3).length/results.length,
    mrrAt3: results.reduce((sum,x)=>sum+(x.rank>0 && x.rank<=3 ? 1/x.rank : 0),0)/results.length,
    elapsedMs: performance.now()-started, results };
}
assert.deepEqual(search(''), []);
assert.deepEqual(search('zzzzunknown'), []);
assert.equal(search('checkpoint_id')[0].id,'exact');
assert.equal(search('COMPACTACIÓN')[0].id,'recovery');
assert.throws(()=>search('a'.repeat(513)), /INVALID_QUERY/);
assert.throws(()=>search('x',corpus,0), /INVALID_QUERY/);
console.log(JSON.stringify({schemaVersion:'0.1.0',provider:'lexical-baseline',guards:'PASS', ...evaluate(search)},null,2));

// LAI contrato experimental | 0.1.0 | 2026-11-30
export function validateInput(input) {
  if (!Array.isArray(input) || input.length < 1 || input.length > 32 ||
      input.some(x => typeof x !== 'string' || !x.trim() || x.length > 4096))
    throw new Error('INVALID_INPUT');
}
export function normalizeVectors(vectors, count) {
  if (!Array.isArray(vectors) || vectors.length !== count || !count) throw new Error('INVALID_VECTOR_COUNT');
  const dim = vectors[0]?.length;
  if (!Number.isInteger(dim) || dim < 1 || dim > 8192) throw new Error('INVALID_DIMENSION');
  return vectors.map(v => {
    if (!Array.isArray(v) || v.length !== dim || v.some(x => typeof x !== 'number' || !Number.isFinite(x))) throw new Error('INVALID_VECTOR');
    const norm = Math.hypot(...v);
    if (!Number.isFinite(norm) || norm === 0) throw new Error('INVALID_NORM');
    return v.map(x => x/norm);
  });
}
export function rank(query, documents, k=3) {
  if (!Number.isInteger(k) || k<1 || k>10) throw new Error('INVALID_K');
  const vectors=normalizeVectors([query,...documents.map(d=>d.vector)],documents.length+1);
  return documents.map((d,i)=>({id:d.id,score:vectors[0].reduce((s,x,j)=>s+x*vectors[i+1][j],0)}))
    .sort((a,b)=>b.score-a.score || (a.id<b.id?-1:a.id>b.id?1:0)).slice(0,k);
}

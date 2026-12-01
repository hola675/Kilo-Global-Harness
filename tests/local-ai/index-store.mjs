// LAI almacenamiento experimental | 0.1.0 | 2026-12-01
import {DatabaseSync} from 'node:sqlite';
import {createHash} from 'node:crypto';
import {normalizeVectors} from './embedding-provider.mjs';
const sha=s=>createHash('sha256').update(s).digest('hex');
const key=s=>typeof s==='string'&&/^[a-zA-Z0-9._:-]{1,128}$/.test(s);
const digest=s=>typeof s==='string'&&/^[a-f0-9]{64}$/.test(s);
// Solo memoria en este incremento. No acepta rutas ni datos de proyectos reales.
export function createIndexStore(){
 const db=new DatabaseSync(':memory:');
 db.exec('CREATE TABLE entries(project TEXT NOT NULL, model TEXT NOT NULL, id TEXT NOT NULL, content_hash TEXT NOT NULL, vector TEXT NOT NULL, vector_hash TEXT NOT NULL, PRIMARY KEY(project,model,id)) STRICT');
 const put=db.prepare('INSERT INTO entries VALUES(?,?,?,?,?,?) ON CONFLICT(project,model,id) DO UPDATE SET content_hash=excluded.content_hash,vector=excluded.vector,vector_hash=excluded.vector_hash');
 const get=db.prepare('SELECT content_hash,vector,vector_hash FROM entries WHERE project=? AND model=? AND id=?');
 const remove=db.prepare('DELETE FROM entries WHERE project=? AND model=? AND id=?');
 let closed=false;
 function check(project,model,id){if(closed)throw Error('STORE_CLOSED');if(!key(project)||!digest(model)||!key(id))throw Error('INVALID_KEY');}
 return Object.freeze({
  put({project,model,id,contentHash,vector}){
   check(project,model,id);if(!digest(contentHash))throw Error('INVALID_HASH');
   const normalized=normalizeVectors([vector],1)[0];
   const encoded=JSON.stringify(normalized);
   put.run(project,model,id,contentHash,encoded,sha(encoded));
  },
  get({project,model,id,contentHash}){
   check(project,model,id);if(!digest(contentHash))throw Error('INVALID_HASH');
   const row=get.get(project,model,id);
   if(!row)return {status:'MISS'};
   if(row.content_hash!==contentHash)return {status:'STALE'};
   if(sha(row.vector)!==row.vector_hash)throw Error('CORRUPT_VECTOR');
   return {status:'HIT',vector:normalizeVectors([JSON.parse(row.vector)],1)[0]};
  },
  remove({project,model,id}){check(project,model,id);return Number(remove.run(project,model,id).changes);},
  close(){if(!closed){db.close();closed=true;}}
 });
}

// LAI pruebas SQLite | 0.1.0 | 2026-12-01
import test from 'node:test';
import assert from 'node:assert/strict';
import {createIndexStore} from './index-store.mjs';
const item={project:'fixture-a',model:'a'.repeat(64),id:'doc1',contentHash:'b'.repeat(64),vector:[3,4]};
function fixture(t){const s=createIndexStore();t.after(()=>s.close());return s;}
test('guardar y recuperar',t=>{const s=fixture(t);s.put(item);assert.deepEqual(s.get(item),{status:'HIT',vector:[0.6,0.8]});});
test('separación de proyecto y modelo',t=>{const s=fixture(t);s.put(item);assert.equal(s.get({...item,project:'fixture-b'}).status,'MISS');assert.equal(s.get({...item,model:'c'.repeat(64)}).status,'MISS');});
test('hash cambiado invalida resultado',t=>{const s=fixture(t);s.put(item);assert.equal(s.get({...item,contentHash:'d'.repeat(64)}).status,'STALE');});
test('actualización idempotente',t=>{const s=fixture(t);s.put(item);s.put(item);assert.equal(s.remove(item),1);assert.equal(s.remove(item),0);});
test('validación de identidad y vectores',t=>{const s=fixture(t);assert.throws(()=>s.put({...item,project:"x'; DROP TABLE entries;--"}),/INVALID_KEY/);assert.throws(()=>s.put({...item,vector:[0,0]}),/INVALID_NORM/);assert.throws(()=>s.put({...item,contentHash:'bad'}),/INVALID_HASH/);});
test('cierre idempotente',t=>{const s=fixture(t);s.close();s.close();assert.throws(()=>s.get(item),/STORE_CLOSED/);});
test('instancias independientes',t=>{const a=fixture(t),b=fixture(t);a.put(item);assert.equal(b.get(item).status,'MISS');});

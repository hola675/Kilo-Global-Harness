// LAI pruebas de contrato vectorial | 0.1.2 | 2026-12-01
import test from 'node:test';
import assert from 'node:assert/strict';
import {rank,normalizeVectors,validateInput} from './embedding-provider.mjs';
test('ranking y normalización',()=>{assert.equal(rank([1,0],[{id:'b',vector:[0,1]},{id:'a',vector:[2,0]}])[0].id,'a');});
test('guardas vectoriales',()=>{for(const v of [[[0,0]],[[Infinity]],[[1],[1,2]]]) assert.throws(()=>normalizeVectors(v,v.length));});
test('entradas inválidas',()=>{for(const x of [[],[' '],['a'.repeat(4097)],null]) assert.throws(()=>validateInput(x));});
test('lotes y vectores dispersos rechazados',()=>{assert.throws(()=>validateInput(Array(1)),/INVALID_INPUT/);assert.throws(()=>normalizeVectors([[1,0],,],2),/INVALID_VECTOR/);assert.throws(()=>normalizeVectors([[1,,2]],1),/INVALID_VECTOR/);});

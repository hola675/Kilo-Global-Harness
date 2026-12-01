// LAI pruebas de admisión | 0.2.0 | 2026-12-01
import test from 'node:test';
import assert from 'node:assert/strict';
import {createResourceManager} from './resource-manager.mjs';
const GiB=1024**3;
const fixture=opts=>createResourceManager({availableBytes:()=>8*GiB,...opts});
test('presupuesto y retorno',async()=>{const m=fixture();assert.equal(await m.run({estimatedMiB:128,operation:()=>42}),42);assert.equal(m.status().active,false);});
test('memoria insuficiente sin invocación',async()=>{const m=fixture({availableBytes:()=>GiB});await assert.rejects(m.run({estimatedMiB:1,operation:()=>assert.fail()}),/RESOURCE_BUDGET/);});
test('estimación superior al perfil',async()=>{await assert.rejects(fixture().run({estimatedMiB:513,operation:()=>assert.fail()}),/RESOURCE_BUDGET/);});
test('memoria desconocida',async()=>{await assert.rejects(fixture({availableBytes:()=>NaN}).run({estimatedMiB:1,operation:()=>assert.fail()}),/MEMORY_UNKNOWN/);});
test('configuración inválida',()=>{assert.throws(()=>fixture({profile:'constructor'}),/INVALID_PROFILE/);assert.throws(()=>fixture({timeoutMs:30001}),/INVALID_TIMEOUT/);});
test('una operación por instancia',async()=>{const m=fixture();let release;const p=m.run({estimatedMiB:1,operation:()=>new Promise(r=>release=r)});await assert.rejects(m.run({estimatedMiB:1,operation:()=>assert.fail()}),/RESOURCE_BUSY/);release(7);assert.equal(await p,7);});
test('error libera admisión lógica',async()=>{const m=fixture();await assert.rejects(m.run({estimatedMiB:1,operation:()=>{throw Error('FAIL');}}),/FAIL/);assert.equal(await m.run({estimatedMiB:1,operation:()=>1}),1);});
test('timeout mantiene cuarentena incluso tras retorno tardío',async()=>{const m=fixture({timeoutMs:10});let release,signal;await assert.rejects(m.run({estimatedMiB:1,operation:s=>{signal=s;return new Promise(r=>release=r);}}),/RESOURCE_TIMEOUT/);assert.equal(signal.aborted,true);assert.equal(m.status().active,true);await assert.rejects(m.run({estimatedMiB:1,operation:()=>assert.fail()}),/RESOURCE_QUARANTINED/);release();await new Promise(r=>setImmediate(r));assert.equal(m.status().active,false);assert.equal(m.status().quarantined,true);});
test('límites explícitos permiten superar perfil conservando reserva',async()=>{const m=fixture({limits:{budgetMiB:6144,reserveMiB:2048,timeoutMs:180000}});assert.equal(await m.run({estimatedMiB:6144,operation:()=>42}),42);await assert.rejects(m.run({estimatedMiB:6145,operation:()=>assert.fail()}),/RESOURCE_BUDGET/);assert.equal(m.status().timeoutMs,180000);});
test('reserva sigue vigente con límites explícitos',async()=>{const m=fixture({limits:{budgetMiB:8192,reserveMiB:2048,timeoutMs:180000}});await assert.rejects(m.run({estimatedMiB:6145,operation:()=>assert.fail()}),/RESOURCE_BUDGET/);});
test('límites inválidos y mutación posterior',async()=>{for(const limits of [null,[],{budgetMiB:0,reserveMiB:1,timeoutMs:1},{budgetMiB:1,reserveMiB:0,timeoutMs:1},{budgetMiB:1,reserveMiB:1,timeoutMs:2147483648},{budgetMiB:1}])assert.throws(()=>fixture({limits}),/INVALID_LIMITS/);const limits={budgetMiB:512,reserveMiB:1024,timeoutMs:1000};const m=fixture({limits});limits.budgetMiB=7000;assert.equal(m.status().limits.budgetMiB,512);await assert.rejects(m.run({estimatedMiB:513,operation:()=>assert.fail()}),/RESOURCE_BUDGET/);});

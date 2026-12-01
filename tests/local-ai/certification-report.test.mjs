// OP-01 pruebas de evidencia | 0.1.1 | 2026-12-01
import test from 'node:test';
import assert from 'node:assert/strict';
import {expectedTests,validateTap,validateBaseline} from './certification-report.mjs';
function tap({skip=0,name='enlace simbólico rechazado',fail=0,cancelled=0,todo=0,total=expectedTests}={}){
 const entries=Array.from({length:total},(_,i)=>i<skip?`ok ${i+1} - ${name} # SKIP`: `ok ${i+1} - fixture ${i+1}`);
 return ['TAP version 13',...entries,`1..${total}`,`# tests ${total}`,'# suites 0',`# pass ${total-skip-fail-cancelled-todo}`,`# fail ${fail}`,`# cancelled ${cancelled}`,`# skipped ${skip}`,`# todo ${todo}`].join('\n');
}
const baseline={schemaVersion:'0.1.0',provider:'lexical-baseline',guards:'PASS',fixtureSha256:'ff66cfee8eb3d7a24b4cceb0b08d13d003affc0be6edb31c2d52dead473e636e',top1:0.8,recallAt3:0.8,mrrAt3:0.8,results:Array.from({length:10},()=>({}))};
test('PASS completo sin omisiones',()=>assert.equal(validateTap(tap(),'linux').status,'LAB_PASS'));
test('Windows admite únicamente la omisión explícita',()=>{const r=validateTap(tap({skip:1}).replaceAll('\n','\r\n'),'win32');assert.equal(r.status,'LAB_PASS_WITH_EXPECTED_SKIP');assert.equal(r.pass,expectedTests-1);});
test('omisión inesperada o ausente no certifica',()=>{assert.throws(()=>validateTap(tap({skip:1}),'linux'),/INVALID_CERTIFICATION_REPORT/);assert.throws(()=>validateTap(tap(),'win32'),/INVALID_CERTIFICATION_REPORT/);assert.throws(()=>validateTap(tap({skip:1,name:'otra prueba'}),'win32'),/INVALID_CERTIFICATION_REPORT/);});
test('fallos cancelaciones y TODO bloquean',()=>{for(const x of [{fail:1},{cancelled:1},{todo:1}])assert.throws(()=>validateTap(tap(x),'linux'),/INVALID_CERTIFICATION_REPORT/);});
test('cantidad distinta o resumen duplicado bloquean',()=>{assert.throws(()=>validateTap(tap({total:expectedTests-1}),'linux'),/INVALID_CERTIFICATION_REPORT/);assert.throws(()=>validateTap(tap()+'\n# pass '+expectedTests,'linux'),/INVALID_CERTIFICATION_REPORT/);});
test('resumen incompleto o plataforma no prevista bloquean',()=>{assert.throws(()=>validateTap(tap().replace('# todo 0',''),'linux'),/INVALID_CERTIFICATION_REPORT/);assert.throws(()=>validateTap(tap(),'other'),/INVALID_CERTIFICATION_REPORT/);});
test('baseline congelado conserva seis guardas',()=>assert.equal(validateBaseline(JSON.stringify(baseline)).guards,6));
test('baseline alterado o ilegible bloquea',()=>{for(const x of [{guards:'FAIL'},{fixtureSha256:'x'},{top1:0.9},{results:[]}])assert.throws(()=>validateBaseline(JSON.stringify({...baseline,...x})),/INVALID_CERTIFICATION_REPORT/);assert.throws(()=>validateBaseline('no JSON'));});
test('resumen sin resultados individuales o con entradas ausentes no certifica',()=>{const complete=tap();assert.throws(()=>validateTap(complete.split('\n').filter(x=>!x.startsWith('ok ')).join('\n'),'linux'),/INVALID_CERTIFICATION_REPORT/);assert.throws(()=>validateTap(complete.replace('ok 2 - fixture 2\n',''),'linux'),/INVALID_CERTIFICATION_REPORT/);});
test('ordinal duplicado, desordenado o fuera del plan no certifica',()=>{const complete=tap();for(const bad of [complete.replace('ok 2 - fixture 2','ok 1 - fixture 2'),complete.replace('ok 2 - fixture 2','ok 3 - fixture 2').replace('ok 3 - fixture 3','ok 2 - fixture 3'),complete.replace('ok 2 - fixture 2\n','')+'\nok 2 - fixture 2'])assert.throws(()=>validateTap(bad,'linux'),/INVALID_CERTIFICATION_REPORT/);});
test('resultado negativo, TODO, bailout o cabecera ausente no certifican aunque el resumen diga PASS',()=>{const complete=tap();for(const bad of [complete.replace('ok 2 - fixture 2','not ok 2 - fixture 2'),complete.replace('ok 2 - fixture 2','ok 2 - fixture 2 # TODO'),complete+'\nBail out! fixture',complete.replace('TAP version 13\n','')])assert.throws(()=>validateTap(bad,'linux'),/INVALID_CERTIFICATION_REPORT/);});

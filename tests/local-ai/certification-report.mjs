// OP-01 validación de evidencia de laboratorio | 0.1.4 | 2026-12-01
export const expectedTests=141;
const fail=()=>{throw Error('INVALID_CERTIFICATION_REPORT');};
export function validateTap(output,platform){
 if(typeof output!=='string'||!['win32','linux','darwin'].includes(platform))fail();
 const lines=output.split(/\r?\n/);
 const count=pattern=>{const matches=lines.map(line=>line.match(pattern)).filter(Boolean);if(matches.length!==1)fail();return Number(matches[0][1]);};
 const summary={tests:count(/^# tests (\d+)$/),pass:count(/^# pass (\d+)$/),fail:count(/^# fail (\d+)$/),cancelled:count(/^# cancelled (\d+)$/),skipped:count(/^# skipped (\d+)$/),todo:count(/^# todo (\d+)$/)};
 if(count(/^1\.\.(\d+)$/)!==expectedTests||count(/^# suites (\d+)$/)!==0||summary.tests!==expectedTests||summary.fail||summary.cancelled||summary.todo||summary.pass+summary.skipped!==expectedTests)fail();
 if(lines[0]!=='TAP version 13'||lines.some(line=>/^Bail out!(?:\s|$)/i.test(line)))fail();
 const planIndex=lines.findIndex(line=>/^1\.\.\d+$/.test(line));
 const entries=lines.map((line,index)=>({line,index})).filter(({line})=>/^(?:not )?ok(?:\s|$)/.test(line));
 if(entries.length!==expectedTests)fail();
 for(let i=0;i<entries.length;i++){
  const {line,index}=entries[i];
  const match=line.match(/^ok (\d+) - (.+)$/);
  if(!match||Number(match[1])!==i+1||index>=planIndex||/ # TODO(?:\s|$)/i.test(match[2]))fail();
 }
 const skipped=entries.map(({line})=>line).filter(line=>/ # SKIP(?:\s|$)/.test(line));
 if(summary.skipped!==skipped.length||summary.skipped!==(platform==='win32'?1:0))fail();
 if(skipped.length&&!/^ok \d+ - enlace simbólico rechazado # SKIP(?:\s.*)?$/.test(skipped[0]))fail();
 return Object.freeze({...summary,status:summary.skipped?'LAB_PASS_WITH_EXPECTED_SKIP':'LAB_PASS'});
}
export function validateBaseline(output){
 const data=JSON.parse(output);
 if(data?.schemaVersion!=='0.1.0'||data.provider!=='lexical-baseline'||data.guards!=='PASS'||data.fixtureSha256!=='ff66cfee8eb3d7a24b4cceb0b08d13d003affc0be6edb31c2d52dead473e636e'||data.top1!==0.8||data.recallAt3!==0.8||data.mrrAt3!==0.8||!Array.isArray(data.results)||data.results.length!==10)fail();
 return Object.freeze({guards:6,fixtureSha256:data.fixtureSha256,top1:data.top1,recallAt3:data.recallAt3,mrrAt3:data.mrrAt3});
}

// LIRO-04 planificación documental | 0.1.2 | 2026-12-01
import {planModel,operationBlockReason} from './model-manager.mjs';
const hex=s=>typeof s==='string'&&/^[a-f0-9]{64}$/.test(s);
// Observaciones y capacidades aportadas por caller confiable. No leer archivos ni ejecutar OCR.
export function planDocument({sourceSha256,format,units,nativeExtraction=false,pdfRender=false,ocr}={}){
 if(!hex(sourceSha256)||!['pdf','docx','image','text'].includes(format)||!Array.isArray(units)||units.length<1||units.length>128||typeof nativeExtraction!=='boolean'||typeof pdfRender!=='boolean')throw Error('INVALID_DOCUMENT_PLAN');
 const seen=new Set();
 const input=Array.from(units,u=>{
  if(!Number.isSafeInteger(u?.ordinal)||u.ordinal<1||seen.has(u.ordinal)||!['usable','absent','uncertain','not_run'].includes(u.textState))throw Error('INVALID_DOCUMENT_UNIT');
  seen.add(u.ordinal);return {ordinal:u.ordinal,textState:u.textState,operationBlock:operationBlockReason(u.operationState)};
 });
 let ocrPlan;
 const results=input.map(u=>{
  const result=(action,reason,extra={})=>({ordinal:u.ordinal,action,reason,...extra});
  if(u.textState==='usable')return result('USE_TEXT','EXISTING_TEXT');
  if(u.operationBlock)return result('BLOCKED',u.operationBlock);
  if(u.textState==='uncertain')return result('REVIEW','TEXT_QUALITY_UNCERTAIN');
  if(u.textState==='not_run'&&format!=='image')return nativeExtraction?result('EXTRACT_NATIVE','TEXT_NOT_INSPECTED'):result('BLOCKED','NATIVE_EXTRACTION_UNAVAILABLE');
  if(format==='docx'||format==='text')return result('REVIEW','NO_USABLE_TEXT');
  if(format==='pdf'&&!pdfRender)return result('BLOCKED','PDF_RENDER_UNAVAILABLE');
  if(!ocr)return result('BLOCKED','OCR_NOT_CONFIGURED');
  ocrPlan??=planModel({...ocr,module:'ocr'});
  if(ocrPlan.action==='BLOCKED')return result('BLOCKED',ocrPlan.reason,{modelPlan:ocrPlan});
  if(ocrPlan.action==='PREPARE_PACKAGE')return result('PREPARE_OCR',ocrPlan.reason,{modelPlan:ocrPlan});
  if(['VALIDATE_LOCAL','VALIDATE_CONNECTED'].includes(ocrPlan.action))return result('VALIDATE_OCR',ocrPlan.reason,{modelPlan:ocrPlan});
  if(!['READY_LOCAL','READY_CONNECTED'].includes(ocrPlan.action))return result('BLOCKED','UNRECOGNIZED_MODEL_PLAN');
  return result('OCR_LOCAL',ocrPlan.reason,{renderPage:format==='pdf',modelPlan:ocrPlan});
 });
 return {sourceSha256,format,referenceKind:format==='pdf'?'page':'unit',status:'PLANNED_NOT_EXECUTED',results};
}

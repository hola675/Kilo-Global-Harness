// LAI recuperación híbrida experimental | 0.1.2 | 2026-12-01
import {normalizeVectors,rank,validateInput} from './embedding-provider.mjs';
const tokenize=s=>(s.normalize('NFD').replace(/\p{M}/gu,'').toLowerCase().match(/[\p{L}\p{N}_./-]+/gu)??[]).map(t=>t.replace(/\.+$/u,'')).filter(t=>/[\p{L}\p{N}_]/u.test(t));
const compare=(a,b)=>a<b?-1:a>b?1:0;
export function createHybridRetriever({documents,provider=null}={}){
  if(!Array.isArray(documents)||documents.length<1||documents.length>31)throw new Error('INVALID_CORPUS');
  const ids=new Set();
  const docs=Array.from(documents,d=>{
    if(typeof d?.id!=='string'||!d.id.trim()||d.id.length>128||ids.has(d.id))throw new Error('INVALID_DOCUMENT_ID');
    const text=d.text;
    validateInput([text]);ids.add(d.id);return Object.freeze({id:d.id,text,words:new Set(tokenize(text))});
  });
  let busy=false;
  return Object.freeze({async search(query,{k=3,semantic=false}={}){
    validateInput([query]);
    if(query.length>512||!Number.isInteger(k)||k<1||k>10||typeof semantic!=='boolean')throw new Error('INVALID_QUERY');
    if(busy)throw new Error('RETRIEVER_BUSY');
    const terms=[...new Set(tokenize(query))];
    if(!terms.length)return {mode:'lexical',reason:'NO_TERMS',results:[]};
    const lexical=docs.map(d=>{
      return {id:d.id,score:terms.filter(t=>d.words.has(t)).length};
    }).filter(d=>d.score>0).sort((a,b)=>b.score-a.score||compare(a.id,b.id));
    const exact=lexical.filter(d=>d.score===terms.length);
    const fallback=reason=>({mode:'lexical',reason,results:lexical.slice(0,k).map(d=>({id:d.id,sources:['lexical']}))});
    // Una coincidencia completa basta para la búsqueda explícita de un símbolo técnico.
    if(terms.length===1&&/[_./-]/.test(terms[0])&&exact.length)return fallback('EXACT_IDENTIFIER');
    if(!semantic)return fallback('SEMANTIC_DISABLED');
    if(!provider||typeof provider.embed!=='function')return fallback('PROVIDER_UNAVAILABLE');
    busy=true;
    try{
      const vectors=normalizeVectors(await provider.embed([query,...docs.map(d=>d.text)]),docs.length+1);
      const semanticRank=rank(vectors[0],docs.map((d,i)=>({id:d.id,vector:vectors[i+1]})),10).filter(d=>d.score>0);
      const fused=new Map();
      for(const [source,items] of [['lexical',lexical],['semantic',semanticRank]]){
        items.forEach((d,i)=>{
          const item=fused.get(d.id)??{id:d.id,score:0,sources:[]};
          item.score+=1/(60+i+1);item.sources.push(source);fused.set(d.id,item);
        });
      }
      const exactIds=new Set(exact.map(d=>d.id));
      const results=[...fused.values()].sort((a,b)=>Number(exactIds.has(b.id))-Number(exactIds.has(a.id))||b.score-a.score||compare(a.id,b.id)).slice(0,k);
      return {mode:'hybrid',reason:'SEMANTIC_USED',results};
    }catch{
      return fallback('SEMANTIC_FAILED');
    }finally{busy=false;}
  }});
}

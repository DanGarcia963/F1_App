/* Local asset registry; no network lookup or date substitution. */
(() => {
'use strict';
const entries=Array.isArray(window.F1_ASSETS)?window.F1_ASSETS:[];
const norm=s=>String(s??'').normalize('NFD').replace(/[\u0300-\u036f]/g,'').toLowerCase().replace(/[^a-z0-9]/g,'');
const alias={alexalbon:'alexanderalbon',andreakimiantonelli:'kimiantonelli',carlossainz:'carlossainzjr',checoperez:'sergioperez',redbullracing:'redbull',haasf1team:'haas',audirevolutf1team:'audi',cadillacf1team:'cadillac',visacashappracingbulls:'racingbulls',racingbullsf1team:'racingbulls',mercedesamgpetronasf1team:'mercedes',scuderiaferrari:'ferrari'};
const key=s=>alias[norm(s)]||norm(s);
const list=(kind,name)=>entries.filter(e=>e.kind===kind&&key(e.name)===key(name));
const pick=(items,predicate)=>{const matches=items.filter(predicate);return (matches.find(e=>e.url.endsWith('.png'))||matches[0])?.url||null;};
function driver(name,year){
  const items=list('drivers',name);
  const exact=year!=null?pick(items,e=>e.year===Number(year)):null;
  // A generic portrait is not labelled as a dated image.
  const latest=!year?Math.max(0,...items.map(e=>e.year||0)):0;
  return exact||(latest?pick(items,e=>e.year===latest):null)||pick(items,e=>norm(e.file)==='driver')||null;
}
function team(name){return pick(list('teams',name),()=>true);}
function car(name,model,year){
 const items=list('cars',name);
 return pick(items,e=>norm(e.file)===norm(model))||
   (year?pick(items,e=>e.year===Number(year)):null);
}
function el(tag,cls,value){const n=document.createElement(tag);if(cls)n.className=cls;if(value!=null)n.textContent=value;return n;}
function renderGallery(root,name){
 if(!root)return;
 root.replaceChildren();
 root.append(el('div','fd-overline','ARCHIVO VISUAL'),el('h2','fd-gallery-title','Galería de '+name));
 const controls=el('div','fd-gallery-controls');
 const tabs=el('div','fd-tabs');tabs.setAttribute('role','group');tabs.setAttribute('aria-label','Tipo de recurso');
 const prev=el('button','fd-arrow','‹'),next=el('button','fd-arrow','›');
 prev.type=next.type='button';prev.setAttribute('aria-label','Imagen anterior');next.setAttribute('aria-label','Imagen siguiente');
 const stage=el('div','fd-gallery-track');stage.tabIndex=0;stage.setAttribute('aria-label','Galería desplazable');
 let current='drivers';
 function draw(){
  stage.replaceChildren();
  const items=list(current,name).filter(e=>e.year||current==='drivers'&&norm(e.file)==='driver').sort((a,b)=>(b.year||0)-(a.year||0));
  const unique=[...new Set(items.map(e=>e.year||'portrait'))].map(k=>items.find(e=>(e.year||'portrait')===k&&e.url.endsWith('.png'))||items.find(e=>(e.year||'portrait')===k));
  if(!unique.length)stage.append(el('p','fd-media-empty',current==='helmets'?'Aún no hay cascos con temporada verificada.':'No hay retratos locales disponibles.'));
  for(const e of unique){
    const card=el('figure','fd-media-card');const img=el('img');img.src=e.url;img.alt=name+(e.year?' · '+e.year:' · retrato sin año');img.loading='lazy';img.decoding='async';
    img.onerror=()=>{img.remove();card.prepend(el('p','fd-media-empty','Imagen no disponible'));};
    card.append(img,el('figcaption','',e.year?String(e.year):'Retrato · año sin confirmar'));stage.append(card);
  }
  stage.scrollLeft=0;prev.disabled=next.disabled=unique.length<2;
  tabs.querySelectorAll('button').forEach(b=>b.setAttribute('aria-pressed',String(b.dataset.kind===current)));
 }
 for(const [kind,label] of [['drivers','Retratos'],['helmets','Cascos']]){
  const b=el('button','',label);b.type='button';b.dataset.kind=kind;b.onclick=()=>{current=kind;draw();};tabs.append(b);
 }
 prev.onclick=()=>stage.scrollBy({left:-Math.max(180,stage.clientWidth*.72),behavior:'smooth'});
 next.onclick=()=>stage.scrollBy({left:Math.max(180,stage.clientWidth*.72),behavior:'smooth'});
 controls.append(tabs,prev,next);root.append(controls,stage);draw();
}
window.F1Media={driver,team,car,list,renderGallery};
})();

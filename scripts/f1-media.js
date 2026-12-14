/* Local asset registry; no network lookup or date substitution. */
(() => {
'use strict';
const entries=Array.isArray(window.F1_ASSETS)?window.F1_ASSETS:[];
const catalog=Array.isArray(window.F1_CARS?.records)?window.F1_CARS.records:[];
const norm=s=>String(s??'').normalize('NFD').replace(/[\u0300-\u036f]/g,'').toLowerCase().replace(/[^a-z0-9]/g,'');
const alias={olliebearman:'oliverbearman',alexalbon:'alexanderalbon',andreakimiantonelli:'kimiantonelli',carlossainz:'carlossainzjr',checoperez:'sergioperez',redbullracing:'redbull',haasf1team:'haas',audirevolutf1team:'audi',cadillacf1team:'cadillac',visacashappracingbulls:'racingbulls',racingbullsf1team:'racingbulls',mercedesamgpetronasf1team:'mercedes',scuderiaferrari:'ferrari'};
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
 const y=Number(year);
 const rows=catalog.filter(r=>key(r.team)===key(name)&&r.year===y);
 const modelKey=s=>norm(s).replace(/^f1(?=w\d)/,'');
 const matched=rows.find(r=>modelKey(r.model)===modelKey(model)||norm(r.fullName)===norm(model)||norm(r.chassisId)===norm(model));
 if(matched?.localUrl)return matched.localUrl;
 const items=list('cars',name);
 const exact=pick(items,e=>(!e.year||e.year===y)&&norm(e.file)===norm(model));
 if(exact)return exact;
 // Year-only fallback is safe only for a season with exactly one registered chassis.
 return rows.length===1&&matched?matched.localUrl||pick(items,e=>e.year===y&&/^\d{4}$/.test(e.file)):(!catalog.length&&year?pick(items,e=>e.year===y):null);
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
    const card=el('figure','fd-media-card');const img=el('img');img.src=e.url;img.alt=(current==='helmets'?'Casco de ':'')+name+(e.year?' · '+e.year:' · retrato sin año');img.loading='lazy';img.decoding='async';
    img.onerror=()=>{img.remove();card.prepend(el('p','fd-media-empty','Imagen no disponible'));};
    card.append(img,el('figcaption','',e.year?(current==='helmets'?'Casco · ':'')+e.year:'Retrato · año sin confirmar'));stage.append(card);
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
 const preview=document.getElementById('driverHelmet');
 if(preview){
   const latest=list('helmets',name).filter(e=>e.year).sort((a,b)=>b.year-a.year)[0];
   preview.replaceChildren();
   preview.hidden=!latest;
   if(!latest)return;
   const img=el('img');
   img.alt='Casco de '+name;
   img.onerror=()=>{preview.hidden=true;};
   img.src=latest.url;
   preview.append(img,el('span','','Casco · '+latest.year+' ↗'));
   preview.onclick=()=>{
     current='helmets';draw();
     stage.focus({preventScroll:true});
     root.scrollIntoView({block:'center'});
   };
 }
}

function renderCarArchive(root,name){
 if(!root)return;
 const current=catalog.filter(r=>key(r.lineage)===key(name));
 const records=(current.length?current:catalog.filter(r=>key(r.team)===key(name))).slice().sort((a,b)=>b.year-a.year||a.model.localeCompare(b.model));
 if(!records.length){root.hidden=true;return;}
 root.hidden=false;root.replaceChildren();
 root.append(el('div','fd-overline','HISTORIA · 2000–2026'),el('h2','fd-gallery-title','Monoplazas · '+name));
 root.append(el('p','fd-media-empty','Los nombres históricos se conservan. Las fotografías pueden ser de pista, museo o presentación, no necesariamente de una carrera de ese año.'));
 const controls=el('div','fd-gallery-controls'),select=el('select','fd-car-year');
 select.setAttribute('aria-label','Filtrar temporada');const all=el('option','','Todas las temporadas');all.value='all';select.append(all);
 for(const y of [...new Set(records.map(r=>r.year))]){const opt=el('option','',String(y));opt.value=String(y);select.append(opt);}
 const prev=el('button','fd-arrow','‹'),next=el('button','fd-arrow','›');prev.type=next.type='button';
 prev.setAttribute('aria-label','Monoplazas anteriores');next.setAttribute('aria-label','Monoplazas siguientes');
 controls.append(select,prev,next);root.append(controls);
 const count=el('p','fd-overline');count.setAttribute('aria-live','polite');root.append(count);
 const track=el('div','fd-gallery-track fd-car-track');track.tabIndex=0;track.setAttribute('aria-label','Monoplazas históricos');root.append(track);
 function draw(){
   const rows=records.filter(r=>select.value==='all'||r.year===Number(select.value));track.replaceChildren();
   count.textContent=rows.filter(r=>r.localUrl).length+' / '+rows.length+' imágenes locales';
   for(const r of rows){
     const card=el('figure','fd-media-card fd-car-card');
     if(r.localUrl){const img=el('img');img.src=r.localUrl;img.alt=r.fullName;img.loading='lazy';img.decoding='async';img.onerror=()=>{img.replaceWith(el('p','fd-media-empty','Imagen local no disponible'));};card.append(img);}
     else card.append(el('div','fd-car-missing','Imagen pendiente'));
     const cap=el('figcaption');cap.append(el('strong','',r.year+' · '+r.fullName),el('span','',r.team));
     if(r.note)cap.append(el('small','fd-car-credit',r.note));
     if(r.localUrl&&r.source&&r.localKind!=='legacy'){
       const credit=el('small','fd-car-credit',r.source.credit+' · '+r.source.license);cap.append(credit);
       if(r.source.page){const a=el('a','','Fuente y licencia');a.href=r.source.page;a.target='_blank';a.rel='noopener noreferrer';cap.append(a);}
       if(r.source.confidence?.includes('not manually verified'))cap.append(el('small','fd-car-credit','Referencia de artículo; sin revisión visual individual.'));
     }else if(r.localKind==='legacy')cap.append(el('small','fd-car-credit','Archivo previo del proyecto; procedencia no verificada.'));
     card.append(cap);track.append(card);
   }
   track.scrollLeft=0;prev.disabled=next.disabled=rows.length<2;
 }
 select.onchange=draw;prev.onclick=()=>track.scrollBy({left:-Math.max(240,track.clientWidth*.8),behavior:'smooth'});next.onclick=()=>track.scrollBy({left:Math.max(240,track.clientWidth*.8),behavior:'smooth'});draw();
}

window.F1Media={driver,team,car,list,renderGallery,renderCarArchive};
})();

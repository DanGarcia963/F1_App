/* Data-driven dashboard enhancements. Existing page handlers stay intact. */
(()=>{
'use strict';
const $=id=>document.getElementById(id);
const make=(tag,cls,txt)=>{const n=document.createElement(tag);if(cls)n.className=cls;if(txt!=null)n.textContent=txt;return n;};
const page=document.body.dataset.f1Page;
if(!page)return;
document.body.classList.add('fd-shell');
const nav=document.querySelector('.f1-links');
if(nav){const aside=make('aside','fd-sidebar');aside.setAttribute('aria-label','Secciones');aside.append(make('span','fd-overline','RACE CONTROL'));aside.append(nav.cloneNode(true));const archive=make('a','fd-sidebar-footer','Cambiar categoría');archive.href='/';aside.append(archive);document.body.append(aside);}
const header=document.querySelector('body > header');
if(header){const skip=make('a','fd-skip','Saltar al contenido');skip.href='#fd-content';document.body.prepend(skip);}
const content=document.querySelector('main')||document.querySelector('.driver-page-grid')||document.querySelector('body > .grid');
if(content&&!content.id)content.id='fd-content';
const pageNames={categories:'Categorías',main:'Centro de temporada',pilotos:'Pilotos',piloto:'Perfil de piloto',teams:'Escuderías',team:'Perfil de escudería',seasons:'Archivo de temporadas',season:'Temporada',circuitos:'Circuitos',circuito:'Ficha del circuito',granpremio:'Gran Premio'};
const hero=document.querySelector('.f1-hero');
if(hero){hero.classList.add('fd-hero');const title=hero.querySelector('.f1-title');if(title)title.textContent=pageNames[page]||'F1_App';}
const directory={pilotos:'gridPilotos',teams:'gridEquipos',circuitos:'gridCircuitos',seasons:'gridSeasons'}[page];
if(directory&&$(directory)){
 const host=$(directory),bar=make('div','fd-filter'),label=make('label','','Buscar'),input=make('input');
 input.type='search';input.id='fd-search';input.placeholder='Filtrar por nombre o año';label.htmlFor=input.id;
 const count=make('output','fd-count');count.setAttribute('aria-live','polite');bar.append(label,input,count);host.before(bar);
 const normalize=s=>String(s).normalize('NFD').replace(/[\u0300-\u036f]/g,'').toLowerCase();
 function filter(){let shown=0,total=0;for(const c of host.children){if(c.matches('.f1-empty-message,[role="alert"],[role="status"]'))continue;total++;const hide=!normalize(c.textContent).includes(normalize(input.value.trim()));c.classList.toggle('fd-filter-hidden',hide);if(!hide)shown++;}count.textContent=shown+' / '+total;}
 input.addEventListener('input',filter);new MutationObserver(filter).observe(host,{childList:true,subtree:true,characterData:true});filter();
}
function renderKpis(data){
 const target=$('fd-content')||document.querySelector('main');if(!target)return;
 let row=$('fd-kpis');if(!row){row=make('section','fd-kpis');row.id='fd-kpis';row.setAttribute('aria-label','Resumen de temporada');target.prepend(row);}
 const calendar=data.calendar;
 const completed=calendar?.filter(g=>g.Ganador&&g.Ganador!=='Aún no se disputa'&&!/por disputar|pendiente/i.test(g.Ganador))||[];
 const last=completed.slice().sort((a,b)=>String(b.fecha).localeCompare(String(a.fecha)))[0];
 const driver=data.drivers?.[0],team=data.teams?.[0];
 const fmt=n=>n==null?'—':Number(n).toLocaleString('es-MX');
 const cards=[['Temporada',String(data.year),'Archivo de competición'],['Carreras con ganador',calendar?completed.length+' / '+calendar.length:'—','Calendario registrado'],['Líder de pilotos',driver?.nombre_completo||driver?.Piloto||'—',driver?fmt(driver.puntos_totales)+' pts':'Sin clasificación'],['Líder de constructores',team?.equipo||team?.Equipo||'—',team?fmt(team.puntos_totales)+' pts':'Sin clasificación'],['Último ganador',last?.Ganador||'—',last?.Nombre_GP||last?.nombre_oficial||'Sin resultados']];
 row.replaceChildren(...cards.map(([label,value,note])=>{const c=make('article','fd-kpi');c.append(make('span','fd-overline',label),make('strong','',value),make('small','',note));return c;}));
}
window.addEventListener('f1:season-data',e=>renderKpis(e.detail));
const titleMap={piloto:'nombrePiloto',team:'NameTeam',circuito:'nombreCircuito',granpremio:'gpTitle'};
const titleNode=$(titleMap[page]);if(titleNode&&hero){
 const sync=()=>{const name=titleNode.textContent.trim();if(name)hero.querySelector('.f1-title').textContent=name;};
 new MutationObserver(sync).observe(titleNode,{childList:true,subtree:true,characterData:true});sync();
}
})();

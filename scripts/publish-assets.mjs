import fs from 'node:fs';
import path from 'node:path';
const ext=/\.(png|jpe?g|webp|avif|svg)$/i;
export function publishAssets(root,output){
  const dest=path.join(output,'assets');
  fs.mkdirSync(dest,{recursive:true});
  const entries=[];
  function walk(dir,fn){
    if(!fs.existsSync(dir))return;
    for(const item of fs.readdirSync(dir,{withFileTypes:true})){
      const full=path.join(dir,item.name);
      if(item.isDirectory())walk(full,fn);
      else if(item.isFile()&&ext.test(item.name))fn(full);
    }
  }
  function copy(dir,kind,filter=()=>true){
    walk(dir,full=>{
      const rel=path.relative(dir,full).split(path.sep);
      if(!filter(rel))return;
      // Historic helmets live inside the portrait tree. Keep the two indexes separate.
      const legacyHelmet=kind==='drivers' && rel.length===3 && /^helmets?$/i.test(rel[1]);
      const assetKind=legacyHelmet?'helmets':kind;
      const target=legacyHelmet?[assetKind,rel[0],rel[2]]:[kind,...rel];
      const out=path.join(dest,...target);
      fs.mkdirSync(path.dirname(out),{recursive:true});
      if(path.resolve(full)!==path.resolve(out))fs.copyFileSync(full,out);
      const file=rel.at(-1).replace(ext,'');
      const name=rel.length>1?rel[0]:file;
      const item={kind:assetKind,name,file,url:'/assets/'+target.map(encodeURIComponent).join('/')};
      if(/^\d{4}$/.test(file))item.year=Number(file);
      if(kind==='cars'&&rel.length>=3&&/^\d{4}$/.test(rel[1]))item.year=Number(rel[1]);
      const existing=entries.findIndex(x=>x.url===item.url);
      if(existing>=0)entries[existing]=item;else entries.push(item);
    });
  }
  copy(path.join(root,'Driver_photos'),'drivers');
  copy(path.join(root,'Team_photos'),'teams',rel=>rel.length===1);
  copy(path.join(root,'Team_photos','Monoplazas'),'cars');
  copy(path.join(root,'Logos'),'logos');
  for(const kind of ['drivers','teams','cars','helmets','logos'])
    copy(path.join(root,'public','assets',kind),kind);
  // Index PNGs generated in dist alongside archived originals, without copying them again.
  for(const kind of ['drivers','teams','cars','helmets','logos'])copy(path.join(dest,kind),kind);
  entries.sort((a,b)=>a.url.localeCompare(b.url));
  fs.writeFileSync(path.join(dest,'manifest.json'),JSON.stringify(entries,null,2));
  fs.writeFileSync(path.join(dest,'manifest.js'),'window.F1_ASSETS='+JSON.stringify(entries).replace(/</g,'\\u003c')+';\n');
  const catalogPath=path.join(root,'public','assets','CARS_2000_2026.json');
  if(fs.existsSync(catalogPath)){
    const catalog=JSON.parse(fs.readFileSync(catalogPath,'utf8'));
    const fileUrl=p=>'/assets/'+p.split('/').map(encodeURIComponent).join('/');
    const urls=new Set(entries.map(e=>e.url));
    for(const r of catalog.records){
      const candidates=[r.path,r.path.replace(/\.png$/,'.webp'),r.existingPath?.replace(/\.webp$/,'.png'),r.existingPath].filter(Boolean);
      const exactLegacy=entries.find(e=>e.kind==='cars'&&e.name.toLowerCase()===r.team.toLowerCase()&&e.file.toLowerCase()===r.model.toLowerCase()&&(!e.year||e.year===r.year));
      r.localUrl=candidates.map(fileUrl).find(u=>urls.has(u))||exactLegacy?.url||null;
      r.localKind=r.localUrl===exactLegacy?.url?'legacy':r.localUrl?'catalog':null;
    }
    fs.writeFileSync(path.join(dest,'cars-catalog.js'),'window.F1_CARS='+JSON.stringify(catalog).replace(/</g,'\\u003c')+';\n');
    fs.writeFileSync(path.join(dest,'cars-catalog.json'),JSON.stringify(catalog,null,2));
    console.log('Historical cars: '+catalog.records.filter(r=>r.localUrl).length+'/'+catalog.records.length+' locally available');
  }else fs.writeFileSync(path.join(dest,'cars-catalog.js'),'window.F1_CARS=null;\n');
  console.log('Local media: '+entries.length+' assets');
  return entries;
}

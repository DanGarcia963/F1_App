import fs from 'node:fs';
import path from 'node:path';
import sharp from 'sharp';
import {fileURLToPath} from 'node:url';

// Convert only the newly archived source assets. Existing PNGs stay untouched.
export async function convertSeasonAssets(source,target){
  let count=0;
  for(const kind of ['drivers','cars','teams']){
    const folder=path.join(source,kind);
    if(!fs.existsSync(folder))continue;
    async function walk(dir){
      for(const ent of fs.readdirSync(dir,{withFileTypes:true})){
        const full=path.join(dir,ent.name);
        if(ent.isDirectory()){await walk(full);continue;}
        if(!ent.isFile()||!(/\.(webp|avif)$/i.test(ent.name)))continue;
        if(kind==='teams'&&ent.name!=='Audi.avif')continue;
        if(kind==='drivers'&&ent.name!=='2026.webp')continue;
        if(kind==='cars'&&ent.name!=='2026.webp'&&!/^\d{4}$/.test(path.basename(dir)))continue;
        const out=path.join(target,kind,path.relative(folder,full).replace(/\.(webp|avif)$/i,'.png'));
        if(fs.existsSync(out))continue;
        fs.mkdirSync(path.dirname(out),{recursive:true});
        // Retain the alpha channel; resize oversized originals for the dashboard.
        const image=sharp(full).ensureAlpha();
        const meta=await image.metadata();
        if(kind==='drivers'&&meta.height>1500){
          // Upper-body portrait from the season-specific full-body source.
          const cropHeight=Math.round(meta.height*0.44);
          image.extract({left:0,top:0,width:meta.width,height:cropHeight}).resize({width:650,height:850,fit:'inside',withoutEnlargement:true});
        }else image.resize({width:kind==='cars'?1600:650,height:kind==='cars'?500:850,fit:'inside',withoutEnlargement:true});
        const buffer=await image.png().toBuffer();
        fs.writeFileSync(out,buffer);count++;
      }
    }
    await walk(folder);
  }
  console.log('PNG locales generados: '+count);
  return count;
}
if(process.argv.includes('--in-place')){
 const base=path.resolve(path.dirname(fileURLToPath(import.meta.url)),'../public/assets');
 await convertSeasonAssets(base,base);
}

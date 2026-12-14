import fs from 'node:fs';
import path from 'node:path';
import sharp from 'sharp';
import {createHash} from 'node:crypto';

const base=path.resolve('public/assets');
const catalog=JSON.parse(fs.readFileSync(path.join(base,'CARS_2000_2026.json'),'utf8'));
const wait=ms=>new Promise(r=>setTimeout(r,ms));
const log=[];
const allowed=new Set(['raw.githubusercontent.com','upload.wikimedia.org','thumb.wikimedia.org']);
const safeRel=r=>typeof r==='string'&&r.startsWith('cars/')&&!r.split('/').some(x=>x==='..'||x==='.')&&!path.isAbsolute(r);
let added=0,skipped=0,failed=0,missing=0;
for(const r of catalog.records){
 if(!safeRel(r.path))throw Error('Unsafe path: '+r.path);
 const dest=path.join(base,r.path);
 if(fs.existsSync(dest)){skipped++;continue;}
 if(r.year===2026){skipped++;continue;}
 const sibling=r.existingPath&&safeRel(r.existingPath)?path.join(base,r.existingPath):null;
 if(!r.source?.url&&!sibling){missing++;continue;}
 try{
  let input;
  if(sibling&&fs.existsSync(sibling))input=fs.readFileSync(sibling);
  else{
    const url=new URL(r.source.url);
    if(url.protocol!=='https:'||!allowed.has(url.hostname))throw Error('Unexpected source');
    for(let attempt=0;attempt<3;attempt++){
      const response=await fetch(url,{signal:AbortSignal.timeout(45000),headers:{'User-Agent':'F1_App HistoricalCarArchive/1.0 (https://github.com/DanGarcia963/F1_App; educational archive)','Accept':'image/*'},redirect:'follow'});
      if(!allowed.has(new URL(response.url).hostname))throw Error('Unexpected redirect host');
      if(response.ok){const length=Number(response.headers.get('content-length')||0);if(length>15000000)throw Error('Image exceeds limit');input=Buffer.from(await response.arrayBuffer());break;}
      if(![429,500,502,503,504].includes(response.status))throw Error('HTTP '+response.status);
      const retry=Number(response.headers.get('retry-after')||0);
      await wait(Math.min(60000,Math.max(2000*(attempt+1),retry*1000)));
    }
    if(!input)throw Error('No image after retries');
    await wait(url.hostname.includes('wikimedia')?1200:250);
  }
  if(input.length>15000000)throw Error('Image exceeds limit');
  const meta=await sharp(input,{limitInputPixels:40000000}).metadata();
  if(!['jpeg','png','webp','heif','avif'].includes(meta.format)||!meta.width||!meta.height||meta.width<100)throw Error('Invalid image');
  const png=await sharp(input,{limitInputPixels:40000000}).resize({width:1100,height:750,fit:'inside',withoutEnlargement:true}).png().toBuffer();
  fs.mkdirSync(path.dirname(dest),{recursive:true});fs.writeFileSync(dest+'.tmp',png);fs.renameSync(dest+'.tmp',dest);
  added++;log.push({path:r.path,sha256:createHash('sha256').update(png).digest('hex'),source:r.source.url,status:'downloaded'});
 }catch(e){failed++;log.push({path:r.path,status:'failed',message:String(e.message).slice(0,180)});console.warn(r.year,r.fullName,e.message);}
}
fs.writeFileSync(path.join(base,'CARS_IMPORT_REPORT.json'),JSON.stringify({added,skipped,failed,missing,results:log},null,2)+'\n');
console.log({added,skipped,failed,missing});
if(failed)console.warn('Some files were not imported; rerun to retry only missing images.');

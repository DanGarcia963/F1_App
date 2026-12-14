import test from 'node:test';
import assert from 'node:assert/strict';
import {readdirSync,existsSync,readFileSync,mkdtempSync,mkdirSync,writeFileSync,rmSync} from 'node:fs';
import {tmpdir} from 'node:os';
import path from 'node:path';
import {runInNewContext} from 'node:vm';
import {publishAssets} from '../scripts/publish-assets.mjs';
test('local assets resolve accents, aliases and exact seasons without borrowing other years',()=>{
 const window={F1_ASSETS:[
 {kind:'drivers',name:'Alex Albon',file:'2026',year:2026,url:'/assets/albon.png'},
 {kind:'drivers',name:'Nico Hülkenberg',file:'2025',year:2025,url:'/assets/nico.png'},
 {kind:'cars',name:'Ferrari',file:'SF-26',url:'/assets/sf26.png'}
 ]};
 runInNewContext(readFileSync(new URL('../scripts/f1-media.js',import.meta.url),'utf8'),{window});
 assert.equal(window.F1Media.driver('Alexander Albon',2026),'/assets/albon.png');
 assert.equal(window.F1Media.driver('Nico Hulkenberg',2026),null);
 assert.equal(window.F1Media.driver('Nico Hulkenberg',2025),'/assets/nico.png');
 assert.equal(window.F1Media.car('Ferrari','SF-26',2026),'/assets/sf26.png');
 assert.equal(window.F1Media.car('Ferrari','SF-25',2025),null);
});
test('build indexes actual assets and preserves year and local URL',()=>{
 const root=mkdtempSync(path.join(tmpdir(),'f1assets-'));
 try{
  const folder=path.join(root,'public','assets','drivers','Alex Albon');
  mkdirSync(folder,{recursive:true});writeFileSync(path.join(folder,'2026.png'),'fixture');
  const list=publishAssets(root,path.join(root,'dist'));
  assert.equal(list.length,1);assert.equal(list[0].year,2026);
  assert.equal(list[0].url,'/assets/drivers/Alex%20Albon/2026.png');
 }finally{rmSync(root,{recursive:true,force:true});}
});
test('legacy helmets stay out of portraits and the 2026 grid has 22 local helmets',()=>{
 const tmp=mkdtempSync(path.join(tmpdir(),'helmets-'));
 try{
  const root=new URL('../public/assets/helmets/',import.meta.url);
  const old=path.join(tmp,'Driver_photos','Sergio Pérez','helmet');
  mkdirSync(old,{recursive:true});
  writeFileSync(path.join(old,'2024.png'),'fixture');
  const photos=publishAssets(tmp,path.join(tmp,'dist'));
  assert.deepEqual(photos.map(e=>[e.kind,e.year,e.url]),[['helmets',2024,'/assets/helmets/Sergio%20P%C3%A9rez/2024.png']]);
  const folders=readdirSync(root,{withFileTypes:true}).filter(d=>d.isDirectory()&&existsSync(new URL(d.name+'/2026.jpg',root)));
  assert.equal(folders.length,22);
 }finally{rmSync(tmp,{recursive:true,force:true});}
});

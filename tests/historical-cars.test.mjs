import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import {runInNewContext} from 'node:vm';
const catalog=JSON.parse(fs.readFileSync(new URL('../public/assets/CARS_2000_2026.json',import.meta.url),'utf8'));
test('scope includes only active 2026 lineages, no duplicate chassis-season records',()=>{
 assert.equal(Object.keys(catalog.lineages).length,11);
 const ids=catalog.records.map(r=>[r.year,r.constructorId,r.chassisId].join('|'));
 assert.equal(new Set(ids).size,ids.length);
 assert.ok(catalog.records.every(r=>r.year>=2000&&r.year<=2026));
 assert.equal(catalog.records.filter(r=>r.year===2026).length,11);
});
test('the model registry does not substitute another variant or season',()=>{
 const window={F1_CARS:{records:[
 {team:'Ferrari',year:2004,model:'F2004',fullName:'Ferrari F2004',localUrl:'/assets/f2004.png'},
 {team:'Ferrari',year:2005,model:'F2004M',fullName:'Ferrari F2004M',localUrl:null},
 {team:'Mercedes',year:2026,model:'F1 W17',localUrl:'/assets/w17.png'}
 ]},F1_ASSETS:[]};
 runInNewContext(fs.readFileSync(new URL('../scripts/f1-media.js',import.meta.url),'utf8'),{window});
 assert.equal(window.F1Media.car('Ferrari','F2004',2004),'/assets/f2004.png');
 assert.equal(window.F1Media.car('Ferrari','F2004M',2005),null);
 assert.equal(window.F1Media.car('Ferrari','F2004',2005),null);
 assert.equal(window.F1Media.car('Mercedes','W17',2026),'/assets/w17.png');
});

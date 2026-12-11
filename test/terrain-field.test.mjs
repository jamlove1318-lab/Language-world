import test from 'node:test';
import assert from 'node:assert/strict';
import {landHeight,coastline,westernCoastline,WATERWAYS} from '../preview/rebuild/terrain-field.mjs';

const xyz=(east,south)=>[east-1000,south-1000];

test('terrain field is deterministic and finite across the complete world',()=>{
  for(let east=0;east<=2000;east+=50) for(let south=0;south<=2000;south+=50){
    const [x,z]=xyz(east,south),h=landHeight(x,z);
    assert.ok(Number.isFinite(h),`non-finite height at ${east},${south}`);
    assert.equal(h,landHeight(x,z));
  }
});

test('north ridge is substantially higher than the inhabited valley terrace',()=>{
  const [rx,rz]=xyz(1000,110),[vx,vz]=xyz(1000,960);
  assert.ok(landHeight(rx,rz)>landHeight(vx,vz)+100);
});

test('upland shoulders rise above the central village terrace',()=>{
  const [wx,wz]=xyz(440,240),[ex,ez]=xyz(1580,260),[vx,vz]=xyz(1000,960);
  assert.ok(landHeight(wx,wz)>landHeight(vx,vz)+55);
  assert.ok(landHeight(ex,ez)>landHeight(vx,vz)+55);
});

test('coastal headland remains landward of the public bay shoreline',()=>{
  const headland=coastline(520);
  const bay=coastline(800);
  assert.ok(headland>900);
  assert.ok(bay<800);
});

test('waterway geometry connects the surveyed brook, river and harbour anchors',()=>{
  assert.deepEqual(WATERWAYS.brook.at(-1),[-400,-90]);
  assert.deepEqual(WATERWAYS.river[0],[280,250]);
  assert.deepEqual(WATERWAYS.river.at(-1),[-140,580]);
  assert.ok(WATERWAYS.harbour.some(([x,z])=>Math.hypot(x+400,z-700)<20));
  const [seaX,seaZ]=WATERWAYS.harbour.at(-1);
  assert.ok(seaX<westernCoastline(seaZ)-10,'harbour channel should reach the western sea');
});

test('waterway channels are carved below their adjacent banks',()=>{
  const brook=landHeight(-400,-320);
  const brookBank=landHeight(-384,-320);
  const river=landHeight(40,510);
  const riverBank=landHeight(72,510);
  const harbour=landHeight(-390,700);
  const harbourBank=landHeight(-325,700);
  assert.ok(brook<brookBank,'brook channel should sit below its bank');
  assert.ok(river<riverBank,'river channel should sit below its bank');
  assert.ok(harbour<harbourBank,'harbour channel should sit below its bank');
});

test('western harbour coast opens to the sea while retaining an inland harbour basin',()=>{
  const west=westernCoastline(720);
  assert.ok(west>-760 && west<-560);
  assert.ok(landHeight(west-100,720)<landHeight(-400,700));
});

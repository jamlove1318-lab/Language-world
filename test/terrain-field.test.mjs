import test from 'node:test';
import assert from 'node:assert/strict';
import {landHeight,coastline,westernCoastline,WATERWAYS} from '../preview/rebuild/terrain-field.mjs';
import {WORLD_SCALE,scaleSurveyPoint,scaleLocalPoint} from '../preview/rebuild/world-transform.mjs';

const xyz=(east,south)=>scaleSurveyPoint([east,south]);

test('terrain field is deterministic and finite across the expanded world',()=>{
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
  const headland=coastline(520*WORLD_SCALE);
  const bay=coastline(800*WORLD_SCALE);
  assert.ok(headland>1800);
  assert.ok(bay<1600);
});

test('waterway geometry expands with the world and remains connected',()=>{
  assert.deepEqual(WATERWAYS.brook.at(-1),[-800,-180]);
  assert.deepEqual(WATERWAYS.river[0],[560,500]);
  assert.deepEqual(WATERWAYS.river.at(-1),[-280,1160]);
  assert.ok(WATERWAYS.harbour.some(([x,z])=>Math.hypot(x+800,z-1400)<40));
  const [seaX,seaZ]=WATERWAYS.harbour.at(-1);
  assert.ok(seaX<westernCoastline(seaZ)-20,'harbour channel should reach the western sea');
});

test('waterway channels remain carved below their adjacent banks after expansion',()=>{
  const [bx,bz]=scaleLocalPoint([-400,-320]);
  const brook=landHeight(bx,bz),brookBank=landHeight(bx+32,bz);
  const [rx,rz]=scaleLocalPoint([40,510]);
  const river=landHeight(rx,rz),riverBank=landHeight(rx+64,rz);
  const [hx,hz]=scaleLocalPoint([-390,700]);
  const harbour=landHeight(hx,hz),harbourBank=landHeight(hx+130,hz);
  assert.ok(brook<brookBank,'brook channel should sit below its bank');
  assert.ok(river<riverBank,'river channel should sit below its bank');
  assert.ok(harbour<harbourBank,'harbour channel should sit below its bank');
});

test('western harbour coast opens to the sea while retaining an inland harbour basin',()=>{
  const west=westernCoastline(720*WORLD_SCALE);
  assert.ok(west>-1520 && west<-1120);
  const [basinX,basinZ]=scaleLocalPoint([-400,700]);
  assert.ok(landHeight(west-200,720*WORLD_SCALE)<landHeight(basinX,basinZ));
});

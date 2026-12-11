import test from 'node:test';
import assert from 'node:assert/strict';
import {landHeight,coastline} from '../preview/rebuild/terrain-field.mjs';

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

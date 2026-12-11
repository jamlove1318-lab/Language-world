// Deterministic terrain field expanded from the authored survey anchors.
// World coordinates: x = (east - 1000) * WORLD_SCALE; z = (south - 1000) * WORLD_SCALE (metres).
import {WORLD_SCALE,scaleLocalPoint,surveyToWorld} from './world-transform.mjs';
const clamp=(v,a,b)=>Math.max(a,Math.min(b,v));
const smooth=(a,b,x)=>{const t=clamp((x-a)/(b-a),0,1);return t*t*(3-2*t)};
const fract=x=>x-Math.floor(x);
function hash(x,z){return fract(Math.sin(x*127.1+z*311.7+19.19)*43758.5453123)}
function noise(x,z){
  const ix=Math.floor(x),iz=Math.floor(z),fx=x-ix,fz=z-iz;
  const ux=fx*fx*(3-2*fx),uz=fz*fz*(3-2*fz);
  const a=hash(ix,iz),b=hash(ix+1,iz),c=hash(ix,iz+1),d=hash(ix+1,iz+1);
  return (a+(b-a)*ux)+((c+(d-c)*ux)-(a+(b-a)*ux))*uz;
}
export function fbm(x,z){
  let v=0,amp=.5,norm=0;
  for(let i=0;i<5;i++){v+=(noise(x,z)*2-1)*amp;norm+=amp;x*=2.03;z*=2.03;amp*=.5}
  return v/norm;
}
function gauss(x,z,cx,cz,sx,sz){
  const a=(x-cx)/sx,b=(z-cz)/sz;
  return Math.exp(-.5*(a*a+b*b));
}
const BASE_WATERWAYS={
  brook:[[-180,-660],[-300,-500],[-400,-320],[-430,-160],[-400,-90]],
  river:[[280,250],[220,400],[40,510],[-140,580]],
  harbour:[[-140,580],[-260,630],[-390,700],[-480,760],[-610,800],[-690,790]]
};
export const WATERWAYS=Object.fromEntries(Object.entries(BASE_WATERWAYS).map(([name,path])=>[name,path.map(scaleLocalPoint)]));
function distanceToPath(x,z,path){
  let best=Infinity;
  for(let i=0;i<path.length-1;i++){
    const [ax,az]=path[i],[bx,bz]=path[i+1],dx=bx-ax,dz=bz-az;
    const t=clamp(((x-ax)*dx+(z-az)*dz)/(dx*dx+dz*dz),0,1);
    best=Math.min(best,Math.hypot(x-(ax+dx*t),z-(az+dz*t)));
  }
  return best;
}
// Eastern shoreline bows around a broad bay; the harbour/estuary remain a separate
// western inlet system. Positive side of this boundary is open sea.
function baseCoastline(z){
  return 1000
    - 1.10*(z-520)
    - 80*Math.exp(-Math.pow((z-800)/260,2))
    + 34*Math.sin((z+120)/310)
    + 16*Math.sin(z/105);
}
function baseWesternCoastline(z){
  return -1000
    + 360*Math.exp(-Math.pow((z-720)/280,2))
    + 38*Math.sin(z/125);
}
export function coastline(z){return baseCoastline(z/WORLD_SCALE)*WORLD_SCALE}
export function westernCoastline(z){return baseWesternCoastline(z/WORLD_SCALE)*WORLD_SCALE}
function baseLandHeight(x,z){
  const shore=baseCoastline(z);
  const westShore=baseWesternCoastline(z);
  const inland=shore-x;
  const eastBlend=smooth(-75,45,inland);
  const westBlend=smooth(-75,45,x-westShore);
  const coastalBlend=Math.min(eastBlend,westBlend);

  // Three summit groups sit along GEO-01's north ridge envelope.
  const northSpine=
    150*gauss(x,z,-405,-890,190,145)+
    255*gauss(x,z,-35,-890,190,155)+
    185*gauss(x,z,365,-860,210,165)+
    75*gauss(x,z,0,-690,620,180);

  // The two upland shoulders are placed on their actual landscape anchors.
  const westShoulder=
    165*gauss(x,z,-560,-760,260,245)+
    70*gauss(x,z,-710,-470,260,340);
  const eastShoulder=
    155*gauss(x,z,580,-740,270,250)+
    82*gauss(x,z,760,-460,240,300);

  // Sloping outer valley walls frame the low, inhabited central basin.
  const westWall=92*gauss(x,z,-940,80,210,760);
  const eastWall=88*gauss(x,z,970,40,190,650);
  const southernUplands=78*gauss(x,z,40,930,590,210);
  const gardenRise=28*gauss(x,z,480,-360,370,270);

  // Broad central terrace stays gently rolling, not a flat tabletop.
  const basin=18+13*gauss(x,z,0,-40,590,510);
  const macro=fbm(x*.0019,z*.0019)*19;
  const meso=fbm(x*.006,z*.006)*7;
  const micro=fbm(x*.018,z*.018)*1.8;
  const ridged=(1-Math.abs(fbm(x*.0028,z*.0028)))*12;

  let elevation=basin+northSpine+westShoulder+eastShoulder+
    westWall+eastWall+southernUplands+gardenRise+macro+meso+micro+ridged;

  // Carve connected waterways along the canonical route geometry.
  const brookDist=distanceToPath(x,z,BASE_WATERWAYS.brook);
  const riverDist=distanceToPath(x,z,BASE_WATERWAYS.river);
  const harbourDist=distanceToPath(x,z,BASE_WATERWAYS.harbour);
  const brookCut=13*Math.exp(-Math.pow(brookDist/10,2));
  const riverCut=24*Math.exp(-Math.pow(riverDist/22,2));
  const harbourCut=42*Math.exp(-Math.pow(harbourDist/58,2));
  const estuaryDist=Math.hypot((x+145)*.82,(z-580)*.72);
  const estuaryCut=34*Math.exp(-Math.pow(estuaryDist/115,2));
  elevation-=brookCut+riverCut+harbourCut+estuaryCut;

  // Natural beach shelf and underwater continental shelf blend from the shoreline.
  const eastShelf=-4-22*smooth(0,210,x-shore)-34*smooth(210,700,x-shore);
  const westShelf=-4-22*smooth(0,210,westShore-x)-34*smooth(210,700,westShore-x);
  const shelf=x<(westShore+shore)*.5?westShelf:eastShelf;
  const finalLand=Math.max(-8,elevation);
  return shelf*(1-coastalBlend)+finalLand*coastalBlend;
}
export function landHeight(x,z){return baseLandHeight(x/WORLD_SCALE,z/WORLD_SCALE)}
export const TERRAIN_CONTRACT={
  coordinateSystem:"x=(east-1000)*WORLD_SCALE; z=(south-1000)*WORLD_SCALE",
  worldScale:WORLD_SCALE,
  surveySizeM:{width:2000,depth:2000},
  worldSizeM:{width:4000,depth:4000},
  northRidge:surveyToWorld(1000,110),
  westShoulder:surveyToWorld(440,240),
  eastShoulder:surveyToWorld(1580,260),
  villageTerrace:surveyToWorld(1000,960),
  brookside:surveyToWorld(600,910),
  riverwalk:surveyToWorld(1280,1300),
  estuary:surveyToWorld(860,1580),
  harbour:surveyToWorld(600,1700),
  publicBay:surveyToWorld(1640,1800)
};

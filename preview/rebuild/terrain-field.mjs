// Deterministic, anchor-aligned Emerald Valley terrain field.
// Coordinate contract: x = east - 1000; z = south - 1000 (metres).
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
// Eastern shoreline bows around a broad bay; the harbour/estuary remain a separate
// western inlet system. Positive side of this boundary is open sea.
export function coastline(z){
  return 1010
    - 0.34*(z+900)
    - 255*Math.exp(-Math.pow((z-760)/260,2))
    + 92*Math.sin((z+120)/310)
    + 28*Math.sin(z/105);
}
export function landHeight(x,z){
  const shore=coastline(z);
  const inland=shore-x;
  const landMask=smooth(-85,175,inland);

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

  // Carve the Brookside stream and the larger Riverwalk-to-estuary drainage.
  const brookX=-405+0.00018*(z+100)* (z+100);
  const brookDist=Math.abs(x-brookX);
  const brookCut=15*Math.exp(-Math.pow(brookDist/28,2))*smooth(-260,100,z)*smooth(560,180,z);
  const riverX=330-0.0011*(z-290)*(z-290);
  const riverDist=Math.abs(x-riverX);
  const riverCut=25*Math.exp(-Math.pow(riverDist/48,2))*smooth(80,300,z)*smooth(650,900,z);
  const estuaryDist=Math.hypot((x+145)*.82,(z-585)*.72);
  const estuaryCut=34*Math.exp(-Math.pow(estuaryDist/115,2));

  elevation-=brookCut+riverCut+estuaryCut;

  // Harbour inlet is a distinct low-water arm west of the public bay.
  const harbourInlet=Math.exp(-Math.pow((x+400)/115,2)-Math.pow((z-720)/245,2));
  elevation-=harbourInlet*48;

  // Natural beach shelf and underwater continental shelf blend from the shoreline.
  const shelf=-4-22*smooth(0,210,x-shore)-34*smooth(210,700,x-shore);
  const coastalBlend=smooth(-75,45,inland);
  const finalLand=Math.max(-8,elevation);
  return shelf*(1-coastalBlend)+finalLand*coastalBlend;
}
export const TERRAIN_CONTRACT={
  coordinateSystem:"x=east-1000; z=south-1000",
  northRidge:{east:1000,south:110},
  westShoulder:{east:440,south:240},
  eastShoulder:{east:1580,south:260},
  villageTerrace:{east:1000,south:960},
  brookside:{east:600,south:910},
  riverwalk:{east:1280,south:1300},
  estuary:{east:860,south:1580},
  harbour:{east:600,south:1700},
  publicBay:{east:1640,south:1800}
};

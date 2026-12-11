// Expands the authored 2 km survey layout into a larger explorable 4 km region.
// Only anchor positions and terrain geography are stretched; asset dimensions,
// building footprints, road widths and other physical measurements stay in metres.
export const SURVEY_WIDTH_M=2000;
export const SURVEY_DEPTH_M=2000;
export const SURVEY_ORIGIN_M=1000;
export const WORLD_SCALE=2;
export const ROUTE_ATLAS_SCALE_METRES=2;
export const WORLD_WIDTH_M=SURVEY_WIDTH_M*WORLD_SCALE;
export const WORLD_DEPTH_M=SURVEY_DEPTH_M*WORLD_SCALE;
export const WORLD_MARGIN_M=200;
export const WORLD_EXTENT_M=Math.max(WORLD_WIDTH_M,WORLD_DEPTH_M)+WORLD_MARGIN_M*2;
export const WORLD_HALF_EXTENT_M=WORLD_EXTENT_M/2;
export const WORLD_CHUNK_SIZE_M=512;
export const WORLD_CHUNKS_PER_AXIS=Math.ceil(WORLD_EXTENT_M/WORLD_CHUNK_SIZE_M);

export function surveyToWorld(east,south){
  return {x:(east-SURVEY_ORIGIN_M)*WORLD_SCALE,z:(south-SURVEY_ORIGIN_M)*WORLD_SCALE};
}
export function worldToSurvey(x,z){
  return {east:x/WORLD_SCALE+SURVEY_ORIGIN_M,south:z/WORLD_SCALE+SURVEY_ORIGIN_M};
}
export function placeAnchorToWorld(anchor){return surveyToWorld(anchor.metric.east,anchor.metric.south)}
export function routeAtlasToWorld(atlasX,atlasY,atlasScale=ROUTE_ATLAS_SCALE_METRES){return surveyToWorld(atlasX*atlasScale,atlasY*atlasScale)}
export function routeAtlasPolylineToWorld(points,atlasScale=ROUTE_ATLAS_SCALE_METRES){return points.map(([x,y])=>{const p=routeAtlasToWorld(x,y,atlasScale);return [p.x,p.z]})}
export function scaleSurveyPoint(point){
  const p=surveyToWorld(point[0],point[1]);
  return [p.x,p.z];
}
export function scaleLocalPoint(point){return [point[0]*WORLD_SCALE,point[1]*WORLD_SCALE]}
export function scalePolyline(points){return points.map(scaleLocalPoint)}

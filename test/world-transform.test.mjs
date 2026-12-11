import test from 'node:test';
import assert from 'node:assert/strict';
import {SURVEY_WIDTH_M,SURVEY_DEPTH_M,WORLD_SCALE,WORLD_WIDTH_M,WORLD_DEPTH_M,WORLD_MARGIN_M,WORLD_EXTENT_M,WORLD_CHUNK_SIZE_M,WORLD_CHUNKS_PER_AXIS,surveyToWorld,worldToSurvey,scaleSurveyPoint,scaleLocalPoint,scalePolyline,routeAtlasToWorld,routeAtlasPolylineToWorld} from '../preview/rebuild/world-transform.mjs';

test('the original 2 km survey expands to a 4 km world without editing its anchors',()=>{
  assert.equal(SURVEY_WIDTH_M,2000);assert.equal(SURVEY_DEPTH_M,2000);assert.equal(WORLD_SCALE,2);
  assert.equal(WORLD_WIDTH_M,4000);assert.equal(WORLD_DEPTH_M,4000);
  assert.equal(WORLD_EXTENT_M,4400);assert.equal(WORLD_MARGIN_M,200);
});

test('survey centre and corners map to the expanded world coordinate system',()=>{
  assert.deepEqual(surveyToWorld(1000,1000),{x:0,z:0});
  assert.deepEqual(scaleSurveyPoint([0,0]),[-2000,-2000]);
  assert.deepEqual(scaleSurveyPoint([2000,2000]),[2000,2000]);
});

test('survey/world transforms are exact inverses',()=>{
  for(const [east,south] of [[0,0],[360,660],[1000,1000],[1640,1800],[2000,2000]]){
    const world=surveyToWorld(east,south);
    const survey=worldToSurvey(world.x,world.z);
    assert.ok(Math.abs(survey.east-east)<1e-9);
    assert.ok(Math.abs(survey.south-south)<1e-9);
  }
});

test('route atlas coordinates convert through survey metres into the expanded world',()=>{
  assert.deepEqual(routeAtlasToWorld(500,500),{x:0,z:0});
  assert.deepEqual(routeAtlasToWorld(0,0),{x:-2000,z:-2000});
  assert.deepEqual(routeAtlasPolylineToWorld([[500,500],[600,500]]),[[0,0],[400,0]]);
});

test('local route points scale while physical asset dimensions remain unscaled',()=>{
  assert.deepEqual(scaleLocalPoint([-400,700]),[-800,1400]);
  assert.deepEqual(scalePolyline([[0,0],[10,10]]),[[0,0],[20,20]]);
  assert.equal(WORLD_CHUNK_SIZE_M,512);
  assert.equal(WORLD_CHUNKS_PER_AXIS,9);
});

import test from 'node:test';
import assert from 'node:assert/strict';
import { isBuildingCollision, isInteriorCollision } from '../preview/world-collision.mjs';

test('building collision respects unrotated footprints', () => {
  const buildings = [{ x: 10, z: 20, halfW: 2, halfD: 1, rot: 0 }];
  assert.equal(isBuildingCollision(10, 20, buildings), true);
  assert.equal(isBuildingCollision(10, 22, buildings), false);
  assert.equal(isBuildingCollision(30, 20, buildings), false);
});

test('building collision rotates the footprint with the building', () => {
  const buildings = [{ x: 0, z: 0, halfW: 2, halfD: 1, rot: Math.PI / 4 }];
  assert.equal(isBuildingCollision(1.2, -1.2, buildings), true);
  assert.equal(isBuildingCollision(1.8, -1.8, buildings), false);
});

test('empty building collider list never blocks movement', () => {
  assert.equal(isBuildingCollision(0, 0, []), false);
});

test('interior allows movement through the central floor', () => {
  assert.equal(isInteriorCollision(0, 2), false);
});

test('interior blocks the room perimeter except at the doorway', () => {
  assert.equal(isInteriorCollision(8.3, 0), true);
  assert.equal(isInteriorCollision(0, 6.3), false);
  assert.equal(isInteriorCollision(2.2, 6.3), true);
  assert.equal(isInteriorCollision(0, 7.5), true);
});

test('interior blocks the counter and table footprints', () => {
  assert.equal(isInteriorCollision(0, -3), true);
  assert.equal(isInteriorCollision(-5, -0.5), true);
  assert.equal(isInteriorCollision(6, -0.5), false);
});

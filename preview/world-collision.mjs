// Shared collision predicates for the Emerald Valley browser prototype.
// Kept independent of Three.js so the geometry rules can be regression-tested with Node.

export function isBuildingCollision(x, z, colliders, padding = 0.45) {
  return colliders.some((collider) => {
    const dx = x - collider.x;
    const dz = z - collider.z;
    const cos = Math.cos(collider.rot || 0);
    const sin = Math.sin(collider.rot || 0);
    const localX = dx * cos - dz * sin;
    const localZ = dx * sin + dz * cos;

    return (
      Math.abs(localX) < collider.halfW + padding &&
      Math.abs(localZ) < collider.halfD + padding
    );
  });
}

const INTERIOR_OBSTACLES = [
  { x: 0, z: -3, halfW: 4.35, halfD: 1.05 },
  ...[-5, -2, 1, 4].map((x) => ({ x, z: -0.5, halfW: 0.85, halfD: 0.85 })),
];

export function isInteriorCollision(x, z, padding = 0.35) {
  const outsideRoom = Math.abs(x) > 8.15 || z < -6.15 || z > 6.15;
  const inDoorway = Math.abs(x) < 1.55 && z > 6.15 && z < 7.4;

  if (outsideRoom && !inDoorway) return true;

  return INTERIOR_OBSTACLES.some(
    (obstacle) =>
      Math.abs(x - obstacle.x) < obstacle.halfW + padding &&
      Math.abs(z - obstacle.z) < obstacle.halfD + padding,
  );
}

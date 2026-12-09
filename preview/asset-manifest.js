// Emerald Valley temporary asset manifest.
// Keep asset identity here so licensed models can be replaced without changing world placement.
// Current sources: Kenney CC0 model collection mirrored by Touhid-HZ/shooter-asset-library.
// Replace only the URL/path and optional target size; do not change canonical place IDs.
export const ASSET_BASE = "https://raw.githubusercontent.com/Touhid-HZ/shooter-asset-library/main/assets/";
export const ASSETS = {
  tree: { path: "nature/k-mini-forest-tree-high.glb", height: 15 },
  rocks: { path: "nature/k-mini-forest-rocks-high.glb", height: 8 },
  flowerPurple: { path: "nature/k-nature-flower-purplea.glb", height: 1.2 },
  flowerYellow: { path: "nature/k-nature-flower-yellowa.glb", height: 1.2 },
  plant: { path: "nature/k-mini-forest-plant.glb", height: 2.2 },
  bench: { path: "props/k-furniture-bench.glb", height: 1.1 },
  residentA: { path: "characters/k-mini-characters-character-female-a.glb", height: 1.7 },
  residentB: { path: "characters/k-mini-characters-character-male-a.glb", height: 1.7 },
  fishingBoat: { path: "vehicles/k-watercraft-boat-fishing-small.glb", length: 9, fit: "horizontal" },
  sailboat: { path: "vehicles/k-watercraft-boat-sail-a.glb", length: 13, fit: "horizontal" }
};

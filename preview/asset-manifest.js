// Emerald Valley asset registry — every model is an independently replaceable slot.
// Paths are project-local so the preview does not rely on a third-party hotlink.
// World coordinates, place IDs, site footprints and collision contracts live elsewhere.
export const ASSET_BASE = "./";
export const ASSETS = {
  treeCommon: { path: "test/assets/environment/common-tree.glb", height: 14, role: "temperate broadleaf canopy", tier: "temporary CC0 production candidate" },
  treeBirch: { path: "test/assets/environment/birch-tree.glb", height: 13, role: "birch woodland variation", tier: "temporary CC0 production candidate" },
  treePine: { path: "test/assets/environment/pine-tree.glb", height: 16, role: "highland conifer variation", tier: "temporary CC0 production candidate" },
  rocks: { path: "test/assets/environment/moss-rock.glb", height: 4, role: "mossy boulder scatter", tier: "temporary CC0 production candidate" },
  berryBush: { path: "test/assets/environment/berry-bush.glb", height: 2, role: "hedgerow and garden understory", tier: "temporary CC0 production candidate" },
  wildflowers: { path: "test/assets/environment/wildflower-cluster.glb", height: 1.2, role: "meadow and garden flower cluster", tier: "temporary CC0 production candidate" },
  bench: { path: "test/assets/props/bench.glb", height: 1.1, role: "public seating", tier: "temporary CC0 production candidate" },
  cassidy: { path: "test/assets/characters/resident-female.glb", height: 1.72, role: "Cassidy visual stand-in; character identity and home placement remain separate", tier: "temporary character stand-in" },
  residentA: { path: "test/assets/characters/resident-female.glb", height: 1.72, role: "resident female base model", tier: "temporary character stand-in" },
  residentB: { path: "test/assets/characters/resident-male.glb", height: 1.72, role: "resident male base model", tier: "temporary character stand-in" },
  fishingBoat: { path: "test/assets/transport/fishing-boat.glb", length: 8, fit: "horizontal", role: "working fishing craft", tier: "temporary CC0 production candidate" },
  sailboat: { path: "test/assets/transport/sailboat.glb", length: 13, fit: "horizontal", role: "recreational sailing craft", tier: "temporary CC0 production candidate" },
  cargoShip: { path: "test/assets/transport/cargo-ship.glb", length: 48, fit: "horizontal", role: "large vessel; only in navigable harbour basin", tier: "temporary CC0 production candidate" },
  quaterniusTreeA: { path: "test/assets/quaternius/nature/CommonTree_1.gltf", height: 16, role: "textured stylized broadleaf tree", tier: "CC0 Quaternius Standard" },
  quaterniusTreeB: { path: "test/assets/quaternius/nature/CommonTree_3.gltf", height: 15, role: "textured stylized broadleaf variation", tier: "CC0 Quaternius Standard" },
  quaterniusPine: { path: "test/assets/quaternius/nature/Pine_1.gltf", height: 17, role: "highland conifer", tier: "CC0 Quaternius Standard" },
  quaterniusTwistedTree: { path: "test/assets/quaternius/nature/TwistedTree_1.gltf", height: 16, role: "distinctive woodland tree", tier: "CC0 Quaternius Standard" },
  quaterniusBush: { path: "test/assets/quaternius/nature/Bush_Common_Flowers.gltf", height: 2.4, role: "flowering understory bush", tier: "CC0 Quaternius Standard" },
  quaterniusFlowers: { path: "test/assets/quaternius/nature/Flower_3_Group.gltf", height: 1.4, role: "meadow flower cluster", tier: "CC0 Quaternius Standard" },
  quaterniusRock: { path: "test/assets/quaternius/nature/Rock_Medium_1.gltf", height: 3.2, role: "natural rock variation", tier: "CC0 Quaternius Standard" },
  quaterniusGrass: { path: "test/assets/quaternius/nature/Grass_Common_Tall.gltf", height: 1.1, role: "tall meadow grass", tier: "CC0 Quaternius Standard" },
  architectureWall: { path: "test/assets/quaternius/architecture/Wall_Plaster_Straight.gltf", height: 3, role: "modular plaster wall with timber trim", tier: "CC0 Quaternius Standard" },
  architectureWindow: { path: "test/assets/quaternius/architecture/Wall_Plaster_Window_Wide_Flat.gltf", height: 3, role: "modular plaster window wall", tier: "CC0 Quaternius Standard" },
  architectureDoor: { path: "test/assets/quaternius/architecture/Wall_Plaster_Door_Flat.gltf", height: 3, role: "modular plaster entrance wall", tier: "CC0 Quaternius Standard" },
  architectureRoof: { path: "test/assets/quaternius/architecture/Roof_RoundTiles_4x6.gltf", height: 3.8, role: "textured tiled pitched roof module", tier: "CC0 Quaternius Standard" }
};
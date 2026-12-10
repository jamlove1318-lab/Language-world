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
  cargoShip: { path: "test/assets/transport/cargo-ship.glb", length: 48, fit: "horizontal", role: "large vessel; only in navigable harbour basin", tier: "temporary CC0 production candidate" }
};

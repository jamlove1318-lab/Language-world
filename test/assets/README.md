# Emerald Valley temporary CC0 asset library

These are **real binary GLB files vendored into this test branch**, not hotlinked runtime dependencies. They are connected to replaceable asset slots in `preview/asset-manifest.js`.

## Sources and licensing

- Starter source repository: https://github.com/Touhid-HZ/shooter-asset-library
- Exact per-pack provenance and CC0 statement: https://github.com/Touhid-HZ/shooter-asset-library/blob/main/ATTRIBUTION.md
- Source tree checked: `1009454e3be1490de7e25a14191a3f3248b06a6d` (2026-12-10)
- Quaternius nature and character models: CC0 1.0 per upstream attribution register.
- Kenney watercraft and bench models: CC0 1.0 per upstream attribution register.

CC0 permits modification and commercial use. Attribution is not required, but source/author records are retained for traceability. Re-check source terms before final release.

## Included and assigned starter slots

| Slot | Local file | Current role |
|---|---|---|
| tree.common | `environment/common-tree.glb` | Temperate broadleaf |
| tree.birch | `environment/birch-tree.glb` | Birch variation |
| tree.pine | `environment/pine-tree.glb` | Highland conifer |
| rock.moss | `environment/moss-rock.glb` | Mossy rock |
| bush.berry | `environment/berry-bush.glb` | Garden/hedgerow |
| flower.wild | `environment/wildflower-cluster.glb` | Meadow flowers |
| character.female | `characters/resident-female.glb` | Cassidy and female residents stand-in |
| character.male | `characters/resident-male.glb` | Male residents stand-in |
| boat.fishing | `transport/fishing-boat.glb` | Fishing boat |
| boat.sail | `transport/sailboat.glb` | Sailboat |
| ship.cargo | `transport/cargo-ship.glb` | Cargo vessel in navigable harbour |
| prop.bench | `props/bench.glb` | Seating |

Machine-readable source, file and role metadata: `asset-catalog.json`.

## Additional preview-only models

The GitHub Pages workflow fetches selected Quaternius Standard CC0 assets from the pinned `agentkaerf/FreeModels` commit `db3df04d1e4714298a09510b26fb6de6645138a2`. The fetch script downloads only the selected GLTF/BIN files and referenced base-colour textures, optimizes those textures to max 1024 px, and copies each pack's license text. See `preview/ASSET_CREDITS.md` and `test/assets/ASSET_RESEARCH.md`.

These build-time assets are generated into the Pages artifact and are not part of this tracked starter folder.

## Quality and production status

The starter models are a **temporary coherent stylized set**, selected because they are open-licensed, downloadable, GLB-ready and lightweight enough to test. They are not the final highest-fidelity art set.

- Character models are visual stand-ins; Cassidy's name, memories, dialogue, relationship and canonical home remain in app data, never in the mesh.
- Nature models are modular species variants. Forest layout and transforms remain separate from the model.
- Boat/ship models are visual meshes only; harbour placement, navigation clearance, collision and interactions remain separate.
- The current set does not yet solve final village architecture, unique interiors, high-detail terrain materials, animated residents, facial expressions or premium bespoke props.

## Replacement contract

Do not reference these files directly from place definitions. Place definitions refer to semantic slots such as `tree.common`, `character.female` or `boat.fishing`. Change the file path in the asset registry to upgrade a model. Keep stable entity IDs, authored coordinates, dimensions, entrances, collision volumes, interaction anchors and character identity outside the model.

Never use an asset's native scale or pivot as the world placement authority. Normalize each model to the slot's target dimensions and test its origin, forward axis, materials, skeleton, animation clips and mobile draw cost before approving it.

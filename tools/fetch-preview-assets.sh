#!/usr/bin/env bash
set -euo pipefail
DEST="${1:-_site/test/assets/quaternius}"
mkdir -p "$DEST"
python3 - "$DEST" <<'PY'
import json, pathlib, sys, urllib.request, urllib.parse
from PIL import Image

DEST = pathlib.Path(sys.argv[1])
REV = "db3df04d1e4714298a09510b26fb6de6645138a2"
BASE = f"https://raw.githubusercontent.com/agentkaerf/FreeModels/{REV}/"
PACKS = {
    "architecture": {
        "root": "Medieval Village MegaKit[Standard]/glTF/",
        "models": [
            "Wall_Plaster_Straight",
            "Wall_Plaster_Window_Wide_Flat",
            "Wall_Plaster_Door_Flat",
            "Roof_RoundTiles_4x6",
        ],
        "license": "Medieval Village MegaKit[Standard]/License_Standard.txt",
    },
    "nature": {
        "root": "Stylized Nature MegaKit[Standard]/glTF/",
        "models": [
            "CommonTree_1", "CommonTree_3", "Pine_1", "TwistedTree_1",
            "Bush_Common_Flowers", "Flower_3_Group", "Rock_Medium_1",
            "Grass_Common_Tall",
        ],
        "license": "Stylized Nature MegaKit[Standard]/License_Standard.txt",
    },
}

def fetch(source_path, destination):
    url = BASE + urllib.parse.quote(source_path, safe="/")
    destination.parent.mkdir(parents=True, exist_ok=True)
    req = urllib.request.Request(url, headers={"User-Agent": "Language-world-preview-asset-builder/1.0"})
    with urllib.request.urlopen(req, timeout=60) as response:
        destination.write_bytes(response.read())

for category, pack in PACKS.items():
    out = DEST / category
    root = pack["root"]
    needed_images = set()
    for model in pack["models"]:
        gltf_path = out / f"{model}.gltf"
        bin_path = out / f"{model}.bin"
        fetch(root + f"{model}.gltf", gltf_path)
        fetch(root + f"{model}.bin", bin_path)
        data = json.loads(gltf_path.read_text(encoding="utf-8"))
        for material in data.get("materials", []):
            material.pop("normalTexture", None)
            material.pop("occlusionTexture", None)
            pbr = material.get("pbrMetallicRoughness", {})
            pbr.pop("metallicRoughnessTexture", None)
            pbr["metallicFactor"] = 0.0
            pbr["roughnessFactor"] = 0.88
            tex_index = pbr.get("baseColorTexture", {}).get("index")
            if tex_index is not None:
                image_index = data["textures"][tex_index]["source"]
                needed_images.add(data["images"][image_index]["uri"])
        gltf_path.write_text(json.dumps(data, separators=(",", ":")), encoding="utf-8")

    for image_name in sorted(needed_images):
        image_path = out / image_name
        fetch(root + image_name, image_path)
        with Image.open(image_path) as image:
            image.load()
            image.thumbnail((1024, 1024), Image.Resampling.LANCZOS)
            image.save(image_path, format="PNG", optimize=True)

    license_path = out / "LICENSE.txt"
    fetch(pack["license"], license_path)
    print(f"{category}: {len(pack['models'])} models, {len(needed_images)} optimized base-colour textures")

print("Quaternius preview assets prepared from pinned CC0 Standard packs.")
PY

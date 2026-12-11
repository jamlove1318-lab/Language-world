#!/usr/bin/env bash
set -euo pipefail
DEST="${1:-_site/test/assets/grab3d}"
mkdir -p "$DEST"
python3 - "$DEST" <<'PY'
import hashlib,json,pathlib,sys,urllib.request
D=pathlib.Path(sys.argv[1]); UA='GoPAL-Emerald-Valley-Grab3D/1.0'
SETS={
 'buildings':['cottage-house','stone-house','suburban-family-house','townhouse','beach-house','hospital','school-building','cinema','supermarket','shopping-mall','library','train-station','cafe','museum','church','watermill','bakery','flower-shop','restaurant','lighthouse'],
 'roads':['road-segment','road-segment-straight','road-curve-90','road-intersection-4way','road-t-junction','road-crosswalk','road-dead-end','curb-sidewalk-segment','curb-ramp-segment'],
 'nature':['birch-grove','spruce-tree','autumn-tree','birch-tree','boulder-rock-set','bush','cherry-blossom-tree'],
 'terrain':['mountain-range','cliff-face','hill-segment','cave-entrance','ocean-wave-tile','lake-plane'],
 'harbor':['wooden-fishing-pier','harbor-boathouse','dock-bollard','fish-market-stall','fishing-hut','harbor-warehouse','rowboat-oars','fishing-boat-small','harbor-crane-small','fish-drying-rack'],
 'beach':['sandcastle','beach-chair','beach-towel','lifeguard-tower','beach-bag','seashell'],
 'characters':['cozy-villager-baker','cozy-villager-doctor','cozy-villager-farmer','cozy-villager-fisherman','cozy-villager-teacher','cozy-villager-shopkeeper'],
}
def get(url):
 req=urllib.request.Request(url,headers={'User-Agent':UA,'Referer':'https://grab3d.com/'})
 last=None
 for attempt in range(3):
  try:
   with urllib.request.urlopen(req,timeout=35) as r: return r.read()
  except Exception as e:
   last=e
 raise last
def save(url,path):
 path.parent.mkdir(parents=True,exist_ok=True)
 data=path.read_bytes() if path.exists() and path.stat().st_size>128 else get(url)
 if not path.exists() or path.stat().st_size<=128: path.write_bytes(data)
 return {'url':url,'bytes':len(data),'sha256':hashlib.sha256(data).hexdigest()}
records=[]; count=0; light_count=0
for category,slugs in SETS.items():
 for slug in slugs:
  print(f'[{category}] {slug}',flush=True)
  base=f'https://grab3d.com/dl/{slug}/'
  manifest_file=D/'metadata'/f'{slug}.json'
  meta=json.loads((manifest_file.read_text() if manifest_file.exists() else get(base+'manifest.json').decode('utf8')))
  manifest_file.parent.mkdir(parents=True,exist_ok=True)
  if not manifest_file.exists(): manifest_file.write_text(json.dumps(meta,indent=2)+'\n')
  if meta.get('extras',{}).get('license')!='CC0-1.0': raise RuntimeError(f'Non-CC0 model refused: {slug}')
  lic_path=D/'licenses'/f'{slug}.txt'
  license_bytes=lic_path.read_bytes() if lic_path.exists() else get(base+'LICENSE.txt')
  if b'CC0' not in license_bytes and b'Creative Commons Zero' not in license_bytes: raise RuntimeError(f'CC0 licence text missing: {slug}')
  lic_path.parent.mkdir(parents=True,exist_ok=True)
  if not lic_path.exists(): lic_path.write_bytes(license_bytes)
  manifest_path=manifest_file
  full_path=D/'models'/category/f'{slug}.glb'
  full=save(base+f'{slug}.glb',full_path)
  if full_path.read_bytes()[:4]!=b'glTF': raise RuntimeError(f'Invalid GLB: {slug}')
  light=None
  if meta.get('files',{}).get('glb_light'):
   light_path=D/'models'/category/f'{slug}-light.glb'
   light=save(base+f'{slug}-light.glb',light_path)
   if light_path.read_bytes()[:4]!=b'glTF': raise RuntimeError(f'Invalid light GLB: {slug}')
   light_count+=1
  rec={'slug':slug,'category':category,'license':'CC0-1.0','manifest':str(manifest_path.relative_to(D)),'licenseFile':str(lic_path.relative_to(D)),'modelPage':f'https://grab3d.com/dl/{slug}/manifest.json','triangles':meta.get('triangles'),'trianglesLight':meta.get('triangles_light'),'texturePx':meta.get('texture_px'),'texturePxLight':meta.get('texture_px_light'),'dimensionsM':meta.get('extras',{}).get('dimensions_m'),'movingParts':meta.get('extras',{}).get('moving_parts'),'origin':meta.get('origin'),'full':{'file':str(full_path.relative_to(D)),**full},'light':({'file':str(light_path.relative_to(D)),**light} if light else None)}
  records.append(rec); count+=1
# External stylized water shader source, pinned to the reviewed upstream revision.
WATER_REV='97fb7ea3135362dbb1ba80cdfa8fb27ec8d0b159'; WATER_BASE=f'https://raw.githubusercontent.com/boona13/threejs-grass-water-shaders/{WATER_REV}/'
water=[]
for name in ['WaterPlane.ts','WaterMask.ts','WaterNoiseLUT.ts','waterShader.glsl.ts','index.ts','LICENSE']:
 url=WATER_BASE+'src/water/'+name if name!='LICENSE' else WATER_BASE+'LICENSE'
 p=D/'water-source'/name; rec=save(url,p); rec.update({'file':str(p.relative_to(D)),'license':'MIT','sourceRevision':WATER_REV}); water.append(rec)
(D/'asset-manifest.json').write_text(json.dumps({'source':'Grab3D','license':'CC0-1.0 per model','sets':SETS,'models':records,'waterShader':{'source':'boona13/threejs-grass-water-shaders','revision':WATER_REV,'files':water}},indent=2)+'\n')
print(json.dumps({'models':count,'lightLods':light_count,'waterSourceFiles':len(water),'totalBytes':sum(x['full']['bytes']+(x['light']['bytes'] if x['light'] else 0) for x in records)+sum(x['bytes'] for x in water)},indent=2))
PY

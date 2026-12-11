#!/usr/bin/env bash
set -euo pipefail
DEST="${1:-_site/test/assets/external}"
mkdir -p "$DEST/kenney-houses" "$DEST/kenney-roads" "$DEST/mint-buildings" "$DEST/water"
python3 - "$DEST" <<'PY'
import hashlib, json, pathlib, sys, urllib.request, urllib.parse
D=pathlib.Path(sys.argv[1])
UA='GoPAL-Emerald-Valley-AssetPipeline/1.0'
def fetch(url, path):
    path.parent.mkdir(parents=True, exist_ok=True)
    req=urllib.request.Request(url, headers={'User-Agent':UA})
    with urllib.request.urlopen(req, timeout=90) as r: data=r.read()
    if len(data)<128: raise RuntimeError(f'Unexpectedly small asset: {url} ({len(data)} bytes)')
    path.write_bytes(data)
    return {'url':url,'bytes':len(data),'sha256':hashlib.sha256(data).hexdigest()}
REV='1dd8e932402deb82422920df2e7fd079391e55d3'
BASE=f'https://raw.githubusercontent.com/petroulacl/fps-buildings-env-kit/{REV}/'
kenney=[]
for name in [chr(c) for c in range(ord('a'),ord('u')+1)]:
    rel=f'buildings/kenney-city-kit-suburban/Models/GLB format/building-type-{name}.glb'
    dst=D/'kenney-houses'/f'building-type-{name}.glb'
    rec=fetch(BASE+urllib.parse.quote(rel,safe='/'),dst)
    rec.update({'file':str(dst.relative_to(D)),'pack':'Kenney City Kit Suburban','license':'CC0-1.0','role':'complete residential/commercial building exterior'})
    kenney.append(rec)
road_names=['road-straight','road-straight-half','road-bend','road-curve','road-intersection','road-crossroad','road-crossing','road-bridge','road-roundabout','road-end','road-side','road-side-entry','road-side-exit','road-driveway-single','road-driveway-double','road-split','road-slant','road-square']
for name in road_names:
    rel=f'props/kenney-city-kit-roads/Models/GLB format/{name}.glb'
    dst=D/'kenney-roads'/f'{name}.glb'
    rec=fetch(BASE+urllib.parse.quote(rel,safe='/'),dst)
    rec.update({'file':str(dst.relative_to(D)),'pack':'Kenney City Kit Roads','license':'CC0-1.0','role':'modular road / junction / access segment'})
    kenney.append(rec)
for pack,category,folder in [('kenney-city-kit-suburban','buildings','kenney-houses'),('kenney-city-kit-roads','props','kenney-roads')]:
    rel=f'{category}/{pack}/License.txt'
    fetch(BASE+urllib.parse.quote(rel,safe='/'),D/folder/'LICENSE.txt')
mint={
 'blue-seaside-cottage':('3f5f682642769e219b432e48a4edf26aaff172e922e822d44fa076de0b6c6597','https://mint.gg/free-3d-models/blue-seaside-cottage','coastal residential landmark'),
 'blue-suburban-house':('05a93f9721e85feead39f850c9fc45cea82aa77e3387430f9f6666e855d94d06','https://mint.gg/free-3d-models/blue-suburban-house','residential house'),
 'three-bedroom-bungalow':('3a858cdef4e50f9cd15a5d64c60d15a511cc1151a2b3067a31c8bb6e72c05c1e','https://mint.gg/free-3d-models/three-bedroom-bungalow','residential bungalow'),
 'modern-bungalow-house':('dc9eb91b5df48312d60a1dbd2fb1105a8838f958b7a2be7b038fd2d1ed240b6e','https://mint.gg/free-3d-models/modern-bungalow-house','residential bungalow'),
 'hospital-building':('7145cfefcea5448e0b982084d66776ac8f4704b14d091b013fff5e789a679ba0','https://mint.gg/free-3d-models/hospital-building','hospital landmark'),
 'modern-school-building':('4e0a384df94c63ab28cd6e3188426d125eb013ec6656a7ebf2b2572cdd4a6d01','https://mint.gg/free-3d-models/modern-school-building','school landmark'),
 'movie-theater-building':('76ba9af5d8d7b78c4a898780d48e5434113672d771d41d4f74649c9abdf2d68e','https://mint.gg/free-3d-models/movie-theater-building','cinema landmark'),
 'modern-coffee-shop':('55c9b37b7894ebcc26d90528a9300e01fd9dce2a66922ba47606d6b4d545ffc2','https://mint.gg/free-3d-models/modern-coffee-shop','cafe landmark'),
 'supermarket-building':('0fe1779dd8df90abec4b2b977eedac1b5ead7e1f534f1a907913e7fe9bd14bf9','https://mint.gg/free-3d-models/supermarket-building','retail landmark'),
}
records=[]
for name,(artifact,page,role) in mint.items():
    url='https://cdn.mint.gg/owned-artifacts/'+artifact
    dst=D/'mint-buildings'/(name+'.glb')
    rec=fetch(url,dst)
    rec.update({'file':str(dst.relative_to(D)),'name':name,'sourcePage':page,'artifactId':artifact,'license':'CC0-1.0 (per model source page)','role':role})
    records.append(rec)
water=[]
for name,url,license_name,role in [
 ('three-water.js','https://raw.githubusercontent.com/mrdoob/three.js/r160/examples/jsm/objects/Water.js','MIT (Three.js)','official reflective ocean water alternative'),
 ('waternormals.jpg','https://threejs.org/examples/textures/waternormals.jpg','MIT (Three.js examples)','normal map for official Water.js'),
]:
    rec=fetch(url,D/'water'/name)
    rec.update({'file':'water/'+name,'license':license_name,'role':role})
    water.append(rec)
WATER_REV='97fb7ea3135362dbb1ba80cdfa8fb27ec8d0b159'
WATER_BASE=f'https://raw.githubusercontent.com/boona13/threejs-grass-water-shaders/{WATER_REV}/'
for name in ['WaterPlane.ts','WaterMask.ts','WaterNoiseLUT.ts','waterShader.glsl.ts','index.ts','LICENSE']:
    url=WATER_BASE+'src/water/'+name if name!='LICENSE' else WATER_BASE+'LICENSE'
    rec=fetch(url,D/'water'/'stylized'/name)
    rec.update({'file':'water/stylized/'+name,'license':'MIT (boona13)','role':'external stylized animated water shader source'})
    water.append(rec)
# Reject incomplete downloads and missing pack licences before writing the manifest.
for glb in D.rglob('*.glb'):
    if glb.read_bytes()[:4] != b'glTF':
        raise RuntimeError(f'Invalid GLB header: {glb}')
for license_file in [D/'kenney-houses'/'LICENSE.txt', D/'kenney-roads'/'LICENSE.txt']:
    if 'CC0' not in license_file.read_text(encoding='utf-8',errors='replace'):
        raise RuntimeError(f'CC0 licence text missing: {license_file}')
(D/'asset-download-manifest.json').write_text(json.dumps({'sourceRevision':REV,'kenney':kenney,'mint':records,'water':water,'stylizedWaterRevision':WATER_REV},indent=2)+'\\n')
print(json.dumps({'kenneyModels':len(kenney),'mintModels':len(records),'waterFiles':len(water),'totalBytes':sum(x['bytes'] for x in kenney+records+water)},indent=2))
PY

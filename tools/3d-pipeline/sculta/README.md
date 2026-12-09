# Sculta / Termux Smoke Test — Emerald Valley

**Status:** Prepared but not executed on the user's phone.  
**Purpose:** Prove the first procedural geometry step before scaling the asset pipeline.  
**Test asset:** PLA-002 Café structural shell, awning and sign backing.  
**Important:** This is a geometry smoke test, not the finished café or a quality-approved asset.

## 1. Prepare Termux

Install Node.js and Git:

```bash
pkg update -y
pkg install nodejs-lts git -y
node --version
npm --version
```

Sculta's npm CLI requires Node.js 18 or newer. If the reported Node version is lower, stop and resolve that before continuing.

## 2. Get the Language-world repository

If the repository is not already cloned:

```bash
mkdir -p ~/Projects
cd ~/Projects
git clone https://github.com/jamlove1318-lab/Language-world.git
```

If it is already cloned, update it instead:

```bash
cd ~/Projects/Language-world
git pull --ff-only
```

## 3. Run the Sculta geometry test

From the repository root:

```bash
mkdir -p output/sculta-smoke-test
npx -y sculta-3d@0.4.6 eval --strict --critique --scene \
  --out output/sculta-smoke-test/EV-PLA002-cafe-shell.glb \
  --render output/sculta-smoke-test/EV-PLA002-cafe-shell.png \
  --draw output/sculta-smoke-test/EV-PLA002-cafe-shell.svg \
  tools/3d-pipeline/sculta/PLA-002-cafe-shell-smoke-test.sculta
```

The pinned CLI version is deliberate for reproducibility. Do not replace it with `latest` when recording a test result.

## 4. Expected outputs

- `EV-PLA002-cafe-shell.glb` — named multi-part GLB scene.
- `EV-PLA002-cafe-shell.png` — software-rendered preview.
- `EV-PLA002-cafe-shell.svg` — orthographic engineering drawing.
- Terminal output — evaluation, invariant and critique information.

A successful command is only the first gate. Inspect the output and confirm that the doorway and two windows are actual openings, not dark surface marks.

## 5. Open on the phone

Open the generated GLB in the Mesh Editor browser app:

https://peer2p.github.io/mesheditor/app.html

Check:
- The model is upright and metre-scaled.
- The doorway and both windows are open through the wall.
- The awning and sign are separate named scene parts.
- The shell has no visible missing faces or broken normals.
- The material colours and scene hierarchy load.
- Exporting a copy from Mesh Editor and reopening it preserves the visible result.

Do not send a texture-finished copy back through Sculta. Sculta's documented GLB importer drops image textures and existing UVs. Treat Sculta as the upstream geometry producer and the visual editor as a downstream finishing stage.

## 6. Record the result

Do not call the test passed until all three files exist, the GLB opens in Mesh Editor, and the openings/scale/hierarchy are visually checked.

Record:
- Android device and Android version.
- Termux version and Node.js version.
- Sculta CLI version.
- Full command and exit code.
- Whether strict geometry checks passed.
- Whether the GLB opened correctly in Mesh Editor.
- Any warnings, missing features, crash or export failure.

Do not commit generated output files until they have been inspected and approved. Keep source scripts and test reports in Git; keep large generated binaries outside Git unless the asset is approved for project storage.

## 7. Official references

- Sculta repository: https://github.com/wrong-nebula/sculta
- Sculta language/formats: https://github.com/wrong-nebula/sculta/blob/main/docs/reference/language-and-formats.md
- Sculta CLI: https://github.com/wrong-nebula/sculta/blob/main/docs/reference/cli.md
- Mesh Editor repository: https://github.com/peer2p/mesheditor
- Mesh Editor browser app: https://peer2p.github.io/mesheditor/app.html

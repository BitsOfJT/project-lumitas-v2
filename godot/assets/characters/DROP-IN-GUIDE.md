# Rigged Character & Mixamo Animation Drop-In Guide (Godot 4.8)

## Current Active State — Playable CC0 Animated Placeholders

All three characters (`tank.tscn`, `healer.tscn`, `conduit.tscn`) are currently wired to **CC0 KayKit Adventurers** rigged & animated `.glb` models (`Knight.glb`, `Mage.glb`, `Rogue.glb` — see `LICENSE-KayKit-CC0.txt`), recolored via `*_lumitas_albedo.png` to Lumitas gold + role accents (Tank blue, Healer red, Conduit green) with spinning `OctahedronCore` chest attachments and Conduit's translucent `LatticeVeilMain`.

- **Controls in Arena:** `WASD` / Arrows move Tank (blends Idle ↔ Walk ↔ Run), `Q` / `E` / RMB drag orbit camera, mouse wheel zooms down to admire zoom, and keys **`1`–`5`** trigger Tank combat test animations (`1` Attack, `2` Block, `3` BlockBreak, `4` Lunge, `5` Cast).
- **Swapping to Custom Split Hybrid Models Later:** When you export a custom rigged `.glb` from Meshy/Rodin/Mixamo below, simply replace `Rigged Model Scene` on that character's `RigAdapter` node, clear `Albedo Texture Override` and `Hidden Mesh Names`, and tune `Chest Core Offset` (default `Vector3(0, 0.02, 0.14)` for realistic proportions).

---

This project is pre-wired so rigged humanoid `.glb` characters and a shared Mixamo `AnimationLibrary` drop straight into `tank.tscn`, `healer.tscn`, and `conduit.tscn` while keeping the greybox stand-ins functional until each model is assigned.

---

## 1. Generate & Auto-Rig the 3D Meshes

Use the clean A-pose turnaround sheets in `concepts/apose/`:

- **Tank:** `concepts/apose/tank_apose_front.png` + `concepts/apose/tank_apose_back.png`
- **Healer:** `concepts/apose/healer_apose_front.png` + `concepts/apose/healer_apose_back.png`
- **Conduit:** `concepts/apose/conduit_apose_front.png` + `concepts/apose/conduit_apose_back.png`

### Option A — Meshy 7.1 (Fastest all-in-one)
1. Upload the **Front** and **Back** PNGs together (multi-view / image-to-3D) with **A/T-Pose** enabled and quad remeshing (~12k–20k faces for hero fighters).
2. Run Meshy's built-in **Auto-Rig** and export as `.glb` (or export unrigged `.fbx`/`.glb` if rigging in AccuRIG/Mixamo).

### Option B — Hyper3D Rodin 2.5 or Tripo → AccuRIG / Mixamo (Best detail for admire zoom)
1. Generate the textured 3D mesh from the **Front** + **Back** PNGs in **Rodin Gen-2.5** or **Tripo** (~12k–20k tris).
2. Auto-rig with **AccuRIG** (free desktop app — cleaner armor/coat weights) or **Mixamo** (free browser auto-rigger; upload `.fbx`/`.obj` without textures if needed, then re-apply textures in `.glb`).
3. Save the rigged character `.glb` into:
   - `godot/assets/characters/tank/tank.glb`
   - `godot/assets/characters/healer/healer.glb`
   - `godot/assets/characters/conduit/conduit.glb`

---

## 2. Import Characters in Godot 4.8 (`SkeletonProfileHumanoid`)

For each `.glb` in Godot's **FileSystem** dock:
1. Double-click the `.glb` (or open the **Import** dock → **Advanced...**).
2. Keep **Import As**: `Scene`.
3. Select the `Skeleton3D` node in the import tree:
   - Assign **Retarget → Bone Map** to `res://assets/animations/humanoid_bone_map.tres`.
   - Enable **Fix Silhouette** (`rest_fixer/fix_silhouette/enable = true`) so rest poses align cleanly with Mixamo clips.
   - Verify the mapped bone preview shows green on the required humanoid bones (`Hips`, `Spine`, `Chest`/`UpperChest`, limbs, head).
4. Click **Reimport**.

---

## 3. Import ONE Shared Mixamo Animation Library

Download ~10–12 Mixamo clips (**FBX Binary**, **Without Skin**, **In Place** checked for locomotion):
- Locomotion: `Idle`, `Walk`, `Run` (optional `StrafeLeft` / `StrafeRight`)
- Phase 1 Combat: `Attack` (slash/combo), `Block` (block hold), `BlockBreak` (heavy overhead), `Lunge` (dash thrust), `HitReact`, `Cast`

Recommended ways to package them into one `AnimationLibrary`:
- Merge the downloaded Mixamo `.fbx` clips into a single `.glb` (e.g., via Blender NLA tracks or a Mixamo-to-GLB combiner) and save it at `godot/assets/animations/shared_humanoid_anims.glb`.
- Select `shared_humanoid_anims.glb` in Godot:
  1. Set **Import As**: `Animation Library`.
  2. Assign **Retarget → Bone Map** to `res://assets/animations/humanoid_bone_map.tres`.
  3. Under individual clips (`Idle`, `Walk`, `Run`), set **Loop Mode** to `Linear`.
  4. Click **Reimport** (or save/export the resulting `.tres` / `.res` `AnimationLibrary`).

*(Note: `CharacterRigAdapter` automatically matches clip names by case-insensitive keyword (`idle`, `walk`, `run`, `slash`/`attack`, `block`, `heavy`/`break`, `lunge`/`dash`, `hit`, `cast`) and forces `LOOP_LINEAR` on locomotion clips at runtime as a safety net.)*

---

## 4. Assign in `tank.tscn`, `healer.tscn`, and `conduit.tscn`

Open each character scene and select its **`RigAdapter`** node:
1. Set **Rigged Model Scene** → your imported character `.glb` (e.g., `res://assets/characters/tank/tank.glb`).
2. Set **Shared Animation Library** → your imported `AnimationLibrary` (`.glb` imported as AnimationLibrary or `.tres`).
3. Leave **Apply Cel Shader** enabled (`true`) — `RigAdapter` automatically wraps the model's `StandardMaterial3D` textures in `cel_toon.gdshader` + distance-scaled `ink_outline.gdshader`, hides the greybox primitives, normalizes character height to `1.82` units with feet at `y = 0.0`, and reparents `ChestCore` (`OctahedronCore`) + Conduit's `LatticeVeilMain` onto `BoneAttachment3D` sockets.
4. **Quick Inspector tweaks if needed:**
   - **Facing wrong direction?** Flip **Model Yaw Offset Deg** between `180.0` (standard glTF `+Z` forward) and `0.0`.
   - **ChestCore floating slightly too far in/out?** Adjust **Chest Core Offset** (default `(0, 0.02, 0.14)`).
   - **Conduit veil placement:** Adjust **Veil Offset** and **Veil Rotation Deg** on Conduit's `RigAdapter`.

---

## 5. Verify on Mac

Run the existing headless import, smoke test, and screenshot capture from your Mac:

```bash
# 1. Headless import & class registration
~/Applications/Godot.app/Contents/MacOS/Godot --headless --import --quit --path ~/LUMITAS-Dev/godot-build

# 2. Headless smoke test (orbit, zoom, camera-relative movement)
~/Applications/Godot.app/Contents/MacOS/Godot --headless --path ~/LUMITAS-Dev/godot-build -- --headless-smoke

# 3. Render all 5 arena + admire-zoom screenshots
~/Applications/Godot.app/Contents/MacOS/Godot --path ~/LUMITAS-Dev/godot-build -- --capture-shots
```

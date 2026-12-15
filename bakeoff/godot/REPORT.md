# Project Lumitas V2 — Godot 4 Arena Prototype Slice (Phase 0 Bake-Off Report)

## 1. Engine Version & Installation

- **Godot Version:** `4.8.stable.official.6b1d9928d` (official macOS Apple Silicon `arm64` build)
- **Download Source:** Official Godot GitHub release (`Godot_v4.8-stable_macos.arm64.zip`, `63.2 MB` / `66,346,009` bytes)
- **Installed Location:** `~/Applications/Godot.app`
- **CLI Binary:** `~/Applications/Godot.app/Contents/MacOS/Godot`
- **Host / GPU Observed:** macOS `27.0.1` (`arm64`), `Metal 4.0 - Forward+` on `Apple M4 (Apple9)`

---

## 2. Project Structure

All work lives inside `~/LUMITAS-Dev/bakeoff-godot/` (primitives and procedural shaders only — zero external 3D models or texture assets):

```text
~/LUMITAS-Dev/bakeoff-godot/
├── project.godot                       # Project config, Forward+, 1280x720, WASD/Space/LMB InputMap
├── icon.svg                            # Procedural gold/teal/blue Lumitas placeholder icon
├── scenes/
│   └── main.tscn                       # Root arena scene (WorldEnvironment, SunKeyLight, Arena, Player, Opponent, MobSwarm, IsoCamera, HUD)
├── scripts/
│   ├── main.gd                         # Signal wiring + optional --headless-smoke / --capture-shots harnesses
│   ├── arena_builder.gd                # Circular kaleidoscope disc, 36-segment stone ring wall, 8 rim pillars, 12 rock clusters
│   ├── player.gd                       # Gold cel-shaded capsule, procedural blue chest octahedron, camera-aligned WASD, attack trigger
│   ├── attack_arc.gd                   # Horizontal additive white-gold slash quad fading over 0.21s
│   ├── training_opponent.gd            # Dark-ink cel-shaded wandering opponent capsule with crimson visor & hit flash/recoil
│   ├── mob_swarm.gd                    # 30 dark cel-shaded mob capsules milling with neighbor separation & arena clamping
│   ├── iso_camera.gd                   # Smooth Lost Ark-style isometric follow camera (~49.4° pitch, 42° FOV)
│   └── hud.gd                          # Current + 60-frame rolling average FPS, frame time (ms), mob count, controls hint
├── shaders/
│   ├── kaleidoscope_floor.gdshader     # 12-fold mirrored polar kaleidoscope floor (gold inlays, teal facets, slate tiles, grout)
│   ├── cel_toon.gdshader               # 3-band quantized cel/toon lighting shader with real shadow attenuation, specular glint & rim
│   ├── ink_outline.gdshader            # Cheap inverted-hull dark ink outline (cull_front next_pass)
│   └── attack_arc.gdshader             # Additive white-gold crescent slash shader driven by progress (0..1)
├── screenshot_1_overview.png           # 1280x720 captured frame: arena overview, player, opponent, 30 mobs, HUD
├── screenshot_2_attack.png             # 1280x720 captured frame: mid-swing white-gold arc flash projecting forward
├── screenshot_3_crowd.png              # 1280x720 captured frame: player moved north near rim pillars, rocks, stone wall & mob density
└── REPORT.md                           # This report
```

### Slice Feature Checklist
- **Circular Arena:** Thin 64-segment `CylinderMesh` floor (`radius = 18.0`) driven by a 12-fold kaleidoscope spatial shader (gold metallic inlays, teal shards, dark slate stonework); 36-segment low stone ring wall with alternating gold coping blocks; 8 fluted rim pillars (kept lower on the SE camera-facing arc so sightlines never block) and 12 faceted rock clusters built purely from primitives (`BoxMesh`, `CylinderMesh`, `SphereMesh`, `PrismMesh`).
- **Player:** Gold cel-shaded `CapsuleMesh` with inverted-hull dark ink outline (`next_pass`) and a custom procedural 8-face flat-shaded blue octahedron (`ArrayMesh`) gently rotating on the chest. Camera-aligned `WASD` (and arrow key) movement with smooth facing rotation and circular arena clamping.
- **Isometric Camera:** High-angle diagonal follow camera (`offset = (12.0, 19.8, 12.0)`, pitch `~49.4°`, `FOV = 42°`) with exponential damping.
- **Training Opponent:** Larger dark obsidian-indigo cel-shaded capsule with crimson rim/visor that wanders autonomously across waypoints inside the arena and reacts with a hit flash + knockback when struck.
- **30 Milling Mobs:** 30 smaller dark charcoal-ink cel-shaded capsules sharing one `CapsuleMesh` and `ShaderMaterial`, wandering slowly with O(N²) pairwise separation, arena-rim avoidance, subtle stride bobbing, and attack recoil.
- **Attack VFX:** Left mouse click (aims toward ground raycast under cursor) or `Space` (slashes forward) spawns a horizontal `QuadMesh` with an additive white-gold crescent shader that expands and fades out in `0.21s`.
- **HUD:** Translucent dark-slate, gold-bordered top-left overlay reporting current FPS, 60-frame rolling average FPS, current & rolling average frame time (ms), active mob count (`Mobs: 30 (+1 Opponent)`), and control hints.
- **Lighting:** Single warm gold `DirectionalLight3D` (`Color(1.0, 0.86, 0.56)`, 4096×4096 soft shadow map) with deep shadow opacity (`0.92`) against a dark void background (`Color(0.024, 0.028, 0.048)`) and subtle HDR bloom (`glow_hdr_threshold = 1.55`).

---

## 3. How to Open & Run

### In the Godot Editor
1. Launch Godot 4.8:
   ```bash
   open ~/Applications/Godot.app
   ```
   Or open the project directly in the editor from Terminal:
   ```bash
   ~/Applications/Godot.app/Contents/MacOS/Godot --editor --path ~/LUMITAS-Dev/bakeoff-godot
   ```
2. Open `res://scenes/main.tscn` (already configured as `run/main_scene` in `project.godot`).
3. Press **F5** (or click the Play icon) to run the arena slice interactively.
4. **Controls:** `WASD` (or Arrow keys) to move; `Left Click` (aims toward cursor) or `Space` to unleash the white-gold attack arc.

### From the CLI
- **Run interactively:**
  ```bash
  ~/Applications/Godot.app/Contents/MacOS/Godot --path ~/LUMITAS-Dev/bakeoff-godot
  ```
- **Run headless validation smoke test (exits cleanly with code 0):**
  ```bash
  ~/Applications/Godot.app/Contents/MacOS/Godot --headless --path ~/LUMITAS-Dev/bakeoff-godot -- --headless-smoke
  ```
- **Re-capture the 3 verification PNGs:**
  ```bash
  ~/Applications/Godot.app/Contents/MacOS/Godot --path ~/LUMITAS-Dev/bakeoff-godot -- --capture-shots
  ```

---

## 4. Validation Results

### Headless Validation (`--headless`)
1. **Asset & Class Import (`--headless --import --quit`):**
   - **Exit code:** `0`
   - Registered all 7 global script classes (`ArenaBuilder`, `AttackArc`, `ArenaHUD`, `IsoCamera`, `MobSwarm`, `PlayerController`, `TrainingOpponent`) and imported `icon.svg` cleanly with **0 errors and 0 warnings**.
2. **Main Scene Smoke Run (`--headless -- --headless-smoke`):**
   - **Exit code:** `0`
   - Ran 10 physics frames, triggered a player attack, ran 5 process frames, and logged:
     ```text
     SMOKE_OK mobs=30 player_pos=(0.0, 0.0, 0.0) opponent_pos=(-3.434828, 0.0, -3.74939) camera_fov=42.0
     ```
   - **0 script errors, 0 parser warnings.**

### Rendered Capture Validation (`Metal 4.0 - Forward+`)
- Note: Godot's `--headless` mode uses the dummy display/rendering server and cannot read back GPU pixels (`get_viewport().get_texture().get_image()`). Running without `--headless` on macOS rendered natively via **Metal 4.0 - Forward+** (`Apple M4`) and saved three 1280×720 PNGs directly into `~/LUMITAS-Dev/bakeoff-godot/` with **0 shader compilation errors or runtime warnings**:
  - `screenshot_1_overview.png` (`949 KB`) — Kaleidoscope floor, gold cel-shaded player with gleaming blue chest octahedron, dark ink opponent, 30 milling mobs, warm directional shadows, HUD (`61.0 FPS / 16.24 ms avg`).
  - `screenshot_2_attack.png` (`952 KB`) — Mid-swing additive white-gold crescent arc flashing forward from the player (`61.0 FPS / 18.06 ms avg`).
  - `screenshot_3_crowd.png` (`805 KB`) — Player moved toward the northern rim showing the stone ring wall, gold coping accents, fluted pillars, faceted rocks, dark background void, and mob crowd density (`60.0 FPS / 16.76 ms avg`).

---

## 5. Measurements

| Metric | Value |
| --- | --- |
| Godot 4.8-stable `.zip` download | `63.2 MB` (`66,346,009` bytes) |
| Installed `Godot.app` bundle size | `127 MB` |
| Editor/runtime CLI binary (`Contents/MacOS/Godot`) | `124 MB` |
| Project total folder size (incl. 3 PNG screenshots) | `3.0 MB` |
| Project source footprint (`scripts/` + `shaders/` + `scenes/` + config) | `~132 KB` (`1,460` lines across 14 text files) |
| Generated `.godot/` cache folder | `32 KB` |
| Captured PNGs (`1280×720` × 3) | `2.7 MB` (`949 KB`, `952 KB`, `805 KB`) |
| Cold Metal 4.0 first launch + shader compile + 3 captures | `~17 s` |
| Warm launch + 3 captures (shader cache populated) | `~4–5 s` |
| Steady-state HUD performance (`1280×720`, 4× MSAA, 4096 shadow map, 30 mobs) | `~60–61 FPS` (`~16.2–16.8 ms` avg frame time under macOS window pacing) |

---

## 6. Honest Notes: What Was Easy vs. Hard / Slow

### What Went Smoothly
- **Tiny toolchain & instant setup:** Downloading and unpacking the entire Godot 4.8 native `arm64` editor took under 2 seconds (`63 MB` zip, `127 MB` on disk, zero installer bloat or license activation).
- **Text-first scene & shader workflow:** `.tscn`, `.gd`, `.gdshader`, and `project.godot` are all clean plain text. Creating the entire project, writing custom cel/kaleidoscope/additive shaders, and validating from CLI was fast and deterministic.
- **Native Metal 4.0 Forward+ on Apple Silicon:** Ran with zero driver glitches, clean 4096×4096 shadows, MSAA, and custom spatial shaders out of the box.

### What Was Hard, Tricky, or Slow
1. **Godot clockwise front-face winding bit the procedural octahedron:** On the first visual capture, the procedural chest octahedron appeared dark/inside-out because Godot 4 expects **clockwise** front-face triangle winding in `SurfaceTool` (opposite of OpenGL's default CCW convention). Combined with the `cull_front` inverted-hull outline `next_pass`, the front faces were culled and the black outline shell rendered in front. Visual inspection of the PNG caught this immediately; swapping winding order fixed it cleanly.
2. **Synchronous `Image.save_png()` + short VFX duration caused a frame-delta race:** On the first screenshot capture run, `screenshot_2_attack.png` missed the 0.21s attack arc completely because saving `screenshot_1_overview.png` synchronously stalled the main thread for ~300 ms, making the next frame's `delta > 0.21s` and freeing `AttackArc` on its first `_process()` tick. Clamping per-frame `delta` in `attack_arc.gd` (`minf(delta, 0.04)`) and letting frames settle after disk writes resolved it.
3. **Cold Metal shader compilation stall (~15s):** The very first graphical run incurred noticeable pipeline compilation latency (~17s total run vs ~4–5s warm) and initially skewed Godot's 1-second-averaged `Engine.get_frames_per_second()` reading to `1.0 FPS` until >1 second of normal frames had elapsed.
4. **Headless mode cannot verify shaders or pixels:** `--headless` uses the dummy renderer, so it validates GDScript syntax, scene tree assembly, and physics/logic, but will *not* catch shader compilation errors, winding bugs, HDR bloom clipping, or camera framing issues — a real GPU pass (like our `--capture-shots` run) is essential for visual confidence.
5. **Hand-authoring `.tscn` transforms & `InputMap` entries:** Writing raw serialized `InputEventKey` lines in `project.godot` and orthonormal `Transform3D` matrices in `.tscn` works fine for a small slice, though for larger scenes the Godot Editor UI is much less error-prone.

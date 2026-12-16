# Project Lumitas V2 — Godot Build v1 Report

**Engine:** Godot `4.8.stable.official.6b1d9928d` (`Forward Plus`, Metal 4.0 on Apple M4)  
**Project Root:** `~/LUMITAS-Dev/godot-build/`  
**Reference Project:** `~/LUMITAS-Dev/bakeoff-godot/` (read-only; untouched)

---

## 1. Project Structure (File Tree)

```text
~/LUMITAS-Dev/godot-build/
├── project.godot                          # Godot 4.8 Forward+ config, 1280x720, WASD/arrows + camera InputMap
├── icon.svg                               # Warm limestone / gold / blue Lumitas icon
├── scenes/
│   ├── main.tscn                          # Main arena scene: airy daylight env, sun light, Arena, Tank, Healer, Conduit, IsoCamera
│   └── characters/
│       ├── tank.tscn                      # Playable Tank scene (CharacterBody3D, broad armor/pauldrons, blue octahedron core)
│       ├── healer.tscn                    # Healer scene (flowing tapered robe, hood cowl, red octahedron core)
│       └── conduit.tscn                   # Conduit scene (fitted silhouette, translucent lattice-veil, green octahedron core)
├── scripts/
│   ├── main.gd                            # CLI harness for --headless-smoke verification and --capture-shots driver
│   ├── arena_builder.gd                   # 30-unit limestone disc, 60-segment stone ring wall, 5 asymmetric inner landmark props
│   ├── iso_camera.gd                      # Ported 360° orbit + wheel zoom isometric camera (49° gameplay -> 22° close admire zoom)
│   ├── player.gd                          # Ported camera-relative WASD/arrow movement + idle breathing/stride bob driving Tank
│   ├── octahedron_core.gd                 # @tool 8-face flat-shaded ArrayMesh octahedron core with emissive class shader + spin/bob
│   └── character_idle.gd                  # Gentle idle breathing scale & vertical bob animation for NPC class characters
├── shaders/
│   ├── kaleidoscope_floor.gdshader        # Retuned calm warm limestone/travertine 12-fold kaleidoscope floor shader (low contrast)
│   ├── cel_toon.gdshader                  # 3-band stylized cel/toon lighting shader (tuned for bright daylight without blowouts)
│   ├── ink_outline.gdshader               # Inverted-hull stylized dark ink outline (cull_front next_pass)
│   └── lattice_veil.gdshader              # Procedural translucent diamond lattice-veil shader for Conduit
├── screenshots/
│   ├── shot_a_arena_overview.png          # 1280x720 — whole 60-unit arena from isometric game camera height
│   ├── shot_b_all_three.png               # 1280x720 — Healer, Tank, and Conduit standing together, readable
│   ├── shot_c_tank_closeup.png            # 1280x720 — Tank close-up (admire zoom)
│   ├── shot_c_healer_closeup.png          # 1280x720 — Healer close-up (admire zoom)
│   └── shot_c_conduit_closeup.png         # 1280x720 — Conduit close-up (admire zoom)
└── BUILD-REPORT.md                        # This report
```

*(Note: pre-existing workspace files `BRIEF.md`, `run.sh`, `agy-build.log`, and Godot-generated `.godot/`, `.uid`, and `.import` metadata files are omitted from the source tree above.)*

---

## 2. What Was Built

### Project Setup
- Configured `project.godot` for Godot 4.8 (`Forward Plus`), main scene `res://scenes/main.tscn`, viewport `1280×720`, 4× MSAA, and 4096×4096 soft directional shadows.
- Defined InputMap actions matching the bake-off project:
  - `move_forward` (`W`, `Up`), `move_back` (`S`, `Down`), `move_left` (`A`, `Left`), `move_right` (`D`, `Right`)
  - `camera_orbit_left` (`Q`), `camera_orbit_right` (`E`)
  - `camera_zoom_in` (`Mouse Wheel Up`), `camera_zoom_out` (`Mouse Wheel Down`)

### 1. The Arena (`scripts/arena_builder.gd`, `shaders/kaleidoscope_floor.gdshader`, `scenes/main.tscn`)
- **Size:** Circular arena floor disc of radius `30.0` units (60-unit diameter, 96-segment `CylinderMesh` with matching `StaticBody3D` collider), sized for 3v3/5v5 combat.
- **Floor (Locked Limestone/Travertine Standard):** Adapted `kaleidoscope_floor.gdshader` to calm, pale warm limestone/travertine tones (`vec3(0.60..0.72)` warm sand-stone range under bright sunlight) with subtle 12-fold mirrored inlaid architectural rings and geometric stone seams (`col_seam`), soft smooth mineral variation, matte roughness (`0.78–0.88`), zero metallic, and zero hatching, checkerboard, high-contrast mosaic, or saturated gold/teal.
- **Stone Ring Wall:** 60-segment `StaticBody3D` circular stone-grey wall around `radius = 30.45` built from cel-shaded `BoxMesh` blocks and coping caps with full collision and gently lower SE foreground height for open sightlines.
- **Asymmetric Inner Landmark Props (5 total):** Placed asymmetrically **inside** the ring (leaving the central character area and SE sightline clear), all with `StaticBody3D` colliders:
  1. `LandmarkPillar_NW` (`-13.5, 0, -10.5`) — tall intact fluted stone pillar on two-tier plinth.
  2. `LandmarkPillar_NE` (`12.5, 0, -14.0`) — shorter broken pillar with tilted cap and fallen stone drum.
  3. `LandmarkPillar_ESE` (`17.5, 0, 5.5`) — medium fluted stone pillar.
  4. `LandmarkRocks_WSW` (`-17.0, 0, 8.0`) — asymmetric sculpted boulder and prism rock spire cluster.
  5. `LandmarkRocks_NNW` (`-4.0, 0, -20.5`) — low monolith and companion boulder cluster.
- **Bright, Open Lighting:** `ProceduralSkyMaterial` airy daylight sky environment (`ambient_light_energy = 0.36`, warm tint `Color(0.95, 0.91, 0.83)`, ACES tonemapping at `exposure = 0.90`, selective HDR glow `threshold = 1.55`) paired with a warm sunlit `DirectionalLight3D` (`light_energy = 1.12`, `shadow_opacity = 0.58`, `directional_shadow_max_distance = 120.0`).

### 2. Three Class Characters (`scenes/characters/*.tscn`)
Each character is a standalone scene composed directly of primitive meshes (`CapsuleMesh`, `BoxMesh`, `CylinderMesh`, `SphereMesh`, `QuadMesh`) using 3 cohesive tiers of gold cel-shaded materials (`cel_toon.gdshader` + `ink_outline.gdshader` `next_pass`), standing `~1.8` units tall with feet grounded at `y = 0.0`, a procedural 8-face flat-shaded `ArrayMesh` octahedron chest core (`scripts/octahedron_core.gd`) with emissive class colour, and a gentle idle breathing/bob animation (`scripts/character_idle.gd` / `scripts/player.gd`):

- **Tank (`scenes/characters/tank.tscn`) — Playable Character:**
  - Broad, agile armored guardian silhouette: wide dual-tier shoulder pauldrons (`SphereMesh` domes + `BoxMesh` lower plates), angled breastplate wings framing the chest socket, abdomen/back plates, hip tassets, tabards, greaves, knee guards, vambraces, and a crested visored helm.
  - Emissive **blue (`#3FA9F5`)** octahedron chest core at chest centre.
  - Driven by `scripts/player.gd` (`CharacterBody3D`): camera-relative `WASD` + arrow movement, smooth turn toward movement direction, stride bob when moving / idle breathing when standing still, and arena boundary clamping (`arena_limit = 28.5`).
- **Healer (`scenes/characters/healer.tscn`) — Idle Character:**
  - Flowing tapered robe silhouette (`CylinderMesh` with `top_radius = 0.185 < bottom_radius = 0.44`) with hem trim, vertical front stole, cinched waist sash, slimmer shoulders, flared robe sleeves, and a simple draped hood cowl + rear hood peak.
  - Emissive **warm red (`Color(0.92, 0.20, 0.16)`)** octahedron chest core at chest centre.
- **Conduit (`scenes/characters/conduit.tscn`) — Idle Character:**
  - Slimmer fitted humanoid silhouette: narrow capsule torso, fitted limbs, high collar, circlet, shoulder clasp.
  - Translucent patterned **lattice-veil** (`QuadMesh` with `shaders/lattice_veil.gdshader`) hanging beside the head and right shoulder with softly curved edges, woven gold diamond lattice threads, translucent tinted fill, and luminous green intersection nodes.
  - Emissive **emerald green (`Color(0.14, 0.78, 0.38)`)** octahedron chest core at chest centre.

All three characters are placed near the centre of the arena spaced ~3.2 units apart (`Healer` at `(-2.55, 0, 2.05)`, `Tank` at `(0, 0, 0)`, `Conduit` at `(2.05, 0, -2.55)`), facing the default SE camera (`(+0.707, 0, +0.707)`).

### 3. Camera (`scripts/iso_camera.gd`)
- Ported directly from `bakeoff-godot/scripts/iso_camera.gd` with full 360° orbit (RMB drag and `Q`/`E`) and smooth mouse-wheel zoom from far arena overview (`max_distance = 86.0`) down to close admire zoom (`min_distance = 3.5`).
- Maintains isometric `49.0°` pitch across gameplay and overview distances (`>= 10.5` units) and smoothly eases to `22.0°` admire pitch when zoomed in close (`3.5` units) so character silhouettes and chest cores can be inspected clearly.
- Initially targets `Tank` at `default_distance = 18.0`, `yaw = 45.0°`, framing the arena with all three characters visible.

---

## 3. Screenshots Produced & Capture Method

### Exact Screenshot Filenames (`~/LUMITAS-Dev/godot-build/screenshots/`)
1. `screenshots/shot_a_arena_overview.png` (`1280×720`, `266 KB`) — Whole circular arena from game camera height (`yaw = 45°`, `pitch = 49°`, `distance = 82.0`).
2. `screenshots/shot_b_all_three.png` (`1280×720`, `258 KB`) — All three class characters framed together on the warm limestone floor (`yaw = 45°`, `pitch = 42°`, `distance = 9.8`).
3. `screenshots/shot_c_tank_closeup.png` (`1280×720`, `268 KB`) — Tank close-up admire zoom (`yaw = 38°`, `pitch = 22°`, `distance = 3.65`).
4. `screenshots/shot_c_healer_closeup.png` (`1280×720`, `221 KB`) — Healer close-up admire zoom (`yaw = 50°`, `pitch = 22°`, `distance = 3.65`).
5. `screenshots/shot_c_conduit_closeup.png` (`1280×720`, `242 KB`) — Conduit close-up admire zoom (`yaw = 40°`, `pitch = 22°`, `distance = 3.65`).

### How the Screenshots Were Captured
Using the same viewport readback approach as `bakeoff-godot/scripts/main.gd`: `scripts/main.gd` checks `OS.get_cmdline_user_args()` for `--capture-shots`, waits for Metal Forward+ pipeline warm-up, moves and aims `IsoCamera` at each target in turn (`Tank` overview, trio framing, then `Tank`, `Healer`, and `Conduit` admire close-ups), waits 10 process frames plus `await RenderingServer.frame_post_draw`, and saves `get_viewport().get_texture().get_image().save_png(...)`.

Commands executed:
```bash
# 1. Headless project import & class registration
~/Applications/Godot.app/Contents/MacOS/Godot --headless --import --quit --path ~/LUMITAS-Dev/godot-build

# 2. Headless runtime smoke test (orbit, zoom clamp, camera-relative Tank WASD movement)
~/Applications/Godot.app/Contents/MacOS/Godot --headless --path ~/LUMITAS-Dev/godot-build -- --headless-smoke

# 3. Rendered Metal 4.0 Forward+ screenshot capture (all 5 PNGs in one run)
~/Applications/Godot.app/Contents/MacOS/Godot --path ~/LUMITAS-Dev/godot-build -- --capture-shots
```

---

## 4. Verification Results & Deviations

- **Import (`--headless --import --quit`):** Passed with exit code `0`, zero script or shader errors, all 5 global script classes (`ArenaBuilder`, `CharacterIdle`, `IsoCamera`, `OctahedronCore`, `PlayerController`) registered cleanly.
- **Headless Smoke Test (`-- --headless-smoke`):** Passed with exit code `0`:
  ```text
  SMOKE_OK tank=(-0.383052, 0.0, 1.42957) healer=(-2.55, 0.0, 2.05) conduit=(2.05, 0.0, -2.55) yaw=525.0 zoom=[3.5,86.0] pitch_admire=22.0 pitch_far=49.0 cam_rel_dot=1.0000
  ```
- **Visual Review of All 5 Screenshots:** Inspected every captured PNG directly after rendering. Caught and fixed an initial overexposure/whiteout pass, Healer shoulder mantle overlap over the red chest core, flat-topped hood cylinder, and Conduit veil vertical alignment, then re-ran import, smoke test, and screenshot capture cleanly with zero errors.
- **Failures / Deviations:** None. One deliberate ergonomic enhancement was added to the ported `IsoCamera`: while gameplay and overview zoom levels remain locked at `49.0°` isometric pitch, zooming into close admire range (`< 10.5` units) smoothly lowers pitch toward `22.0°` so close-up character inspection shows full vertical silhouettes and chest cores clearly (and can still be orbited 360° freely).

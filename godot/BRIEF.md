# BRIEF — Project Lumitas V2: Godot Build v1 (Arena + First Three Class Characters)

You are building the first real game project for Project Lumitas V2 in Godot 4.8. This is a "starting to build" greybox-plus pass — primitives composed into readable silhouettes, NOT final art. Work carefully and finish everything below, then write a report.

## Locations
- NEW project root: `~/LUMITAS-Dev/godot-build/` (create it)
- Reference project (READ-ONLY, do not modify): `~/LUMITAS-Dev/bakeoff-godot/`
- Godot binary: `~/Applications/Godot.app/Contents/MacOS/Godot` (4.8 stable, Forward Plus)
- Reuse from the reference project by COPYING into the new project and adapting:
  - `scripts/iso_camera.gd` — isometric camera with full 360° orbit (RMB drag / Q-E) and wheel zoom including close "admire" zoom. Port as-is if possible.
  - `scripts/player.gd` — WASD movement (adapt to drive the Tank).
  - `scripts/arena_builder.gd` — arena construction approach.
  - `shaders/cel_toon.gdshader`, `shaders/kaleidoscope_floor.gdshader`, `shaders/ink_outline.gdshader`.

## Project setup
- Godot 4.8 project, Forward Plus renderer, main scene `scenes/main.tscn`, viewport 1280×720.
- Input actions: move_forward/back/left/right (WASD + arrows), same as the bake-off project.

## 1. THE ARENA
- Circular arena sized for 3v3/5v5 fights: floor disc radius ~30 units.
- FLOOR — locked design standard, follow exactly: calm warm limestone/travertine kaleidoscope-pattern floor. Subtle inlaid geometric seams, LOW contrast, pale warm stone tones. NO hatching, NO checkerboard, NO high-contrast mosaic, NO saturated gold/teal. If you reuse the bake-off kaleidoscope shader, retune its colours/contrast down to this calm limestone standard.
- A stone ring wall around the edge (torus or cylinder segments / boxes arranged in a ring), stone-grey.
- A few landmark props: 4–6 pillars and/or rocks placed asymmetrically inside the ring.
- Bright, open lighting: strong directional light with shadows + warm ambient/environment. The scene should feel bright and airy, not dark.

## 2. THREE CLASS CHARACTERS
Build each character as its own scene under `scenes/characters/` (tank.tscn, healer.tscn, conduit.tscn), composed from primitive meshes (capsule/box/cylinder/sphere/prism) with gold cel-shaded materials (reuse cel_toon shader). Each character:
- Stands ~1.8 units tall, feet on the floor.
- Has a glowing OCTAHEDRON chest core (8 triangular faces; build via ArrayMesh or equivalent) with an emissive material in the class colour, floating/set at chest centre.
- Has a gentle idle animation (slow bob / breathing scale via AnimationPlayer or script).
- Distinct silhouette per class:

### TANK (blue core, #3FA9F5-ish blue, emissive)
- Broader, armoured: wide pauldrons on both shoulders (flattened boxes/spheres), layered plate shapes on chest and legs, slightly bulkier torso. Still humanoid and agile-looking, not a mech.

### HEALER (red core, warm red emissive)
- Robe silhouette: tapered lower body — a cone / cylinder with a wide bottom radius and narrow top (CylinderMesh top_radius < bottom_radius) forming a flowing robe, slimmer shoulders, maybe a hood suggestion (partial sphere/cone) — keep it simple.

### CONDUIT (green core, green emissive)
- Fitted, slimmer silhouette: narrow capsule torso, fitted limbs, PLUS a lattice-veil suggestion: a translucent patterned panel hanging from one shoulder / beside the head — a thin box or plane with a semi-transparent material carrying a lattice/grid pattern (procedural shader or generated texture is fine; keep it simple and readable).

Place all three standing in the arena, spaced a few units apart, facing the default camera. The TANK is the player character: WASD moves the Tank relative to camera facing (port the bake-off player movement); Healer and Conduit stand idle.

## 3. CAMERA
- Isometric ~45–55° pitch, full 360° orbit (RMB drag and Q/E), mouse-wheel zoom from far overview down to a close "admire" zoom on a character. Port from bake-off `iso_camera.gd`. Camera should initially frame the arena with all three characters visible.

## 4. SCREENSHOTS (proof — required)
First inspect how the bake-off project captured its `screenshot_*.png` files (check its scripts/main.gd) and use the same working approach.
Capture and save into `~/LUMITAS-Dev/godot-build/screenshots/`:
- `shot_a_arena_overview.png` — whole arena from game camera height.
- `shot_b_all_three.png` — all three characters in one frame, readable.
- `shot_c_tank_closeup.png` — Tank close-up (admire zoom).
- `shot_c_healer_closeup.png` — Healer close-up.
- `shot_c_conduit_closeup.png` — Conduit close-up.
For close-ups, position/aim the camera at each character in turn (a small screenshot-driver script that moves the camera and captures each shot in one run is the expected approach).

## 5. VERIFY + REPORT
- Import the project and run it (the screenshot run counts); fix any script errors you hit.
- Write `~/LUMITAS-Dev/godot-build/BUILD-REPORT.md` containing: project structure (file tree), what was built per section above, the exact screenshot filenames produced, how the screenshots were captured, and any failures/deviations.
- Do NOT push anything to GitHub. Do NOT modify the bake-off project.

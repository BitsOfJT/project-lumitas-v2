# Project Lumitas V2 — Godot 4 Arena Slice Uncapped Benchmark (`BENCH.md`)

**Date:** 2026-12-15  
**Scope:** Phase 0 engine bake-off performance ceiling measurement on an isolated copy (`~/LUMITAS-Dev/bakeoff-godot-bench/`). The original project (`~/LUMITAS-Dev/bakeoff-godot/`) was not modified.

---

## 1. Results Summary (Uncapped Metal 4.0 Forward+)

Measured over **20.0 seconds per mob tier** after a **3.0-second warmup** while the player continuously circles the arena (`r = 9.0 m`, `7.4 m/s`, ~2.6 full laps / ~148 m per tier), the isometric camera smoothly follows, the training opponent wanders, and all mobs mill with O(N²) separation at 60 Hz fixed physics ticks.

| Mob Count (+1 Opponent) | Frames (20s) | Avg FPS | Avg Frame (ms) | p50 (ms) | p95 (ms) | p99 (ms) | Worst 1% Avg (ms) | 1% Low FPS | Min / Max (ms) |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| **30** | 11,967 | **598.3** | **1.671** | 1.530 | **2.603** | 3.479 | **3.831** | 261.0 | 1.089 / 6.715 |
| **60** | 10,892 | **544.6** | **1.836** | 1.676 | **2.687** | 3.482 | **3.665** | 272.8 | 1.104 / 4.789 |
| **100** | 9,928 | **496.4** | **2.015** | 1.730 | **3.372** | 3.918 | **4.401** | 227.2 | 1.382 / 13.573 |

### GPU vs. CPU Breakdown (Same 20s Runs)

| Mob Count | GPU Avg (ms) | GPU p95 (ms) | Render CPU Avg (ms) | Sim CPU Avg All Frames (ms) | 60 Hz Physics Tick Avg / p95 (ms) | Physics Ticks | Draw Calls | Primitives |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| **30** | 1.632 | 2.486 | 0.339 | 0.103 | **0.315** / 0.445 | 1,200 | 270 | 140,292 |
| **60** | 1.744 | 2.561 | 0.415 | 0.177 | **0.830** / 1.317 | 1,200 | 268 | 247,812 |
| **100** | 1.779 | 2.079 | 0.416 | 0.332 | **2.105** / 2.425 | 1,201 | 272 | 392,970 |

Raw JSON output from this run is saved alongside this report in `bench_results.json`.

---

## 2. Bottleneck Analysis (CPU vs. GPU)

The hardware GPU timestamps (`RenderingServer.viewport_get_measured_render_time_gpu`) and script simulation timers expose a clean two-regime picture:

1. **Steady-state throughput (average FPS) is primarily GPU-bound — and very fast (~500–600 FPS):**
   - Total GPU frame time rises by only **+0.147 ms (+9.0%)** from 30 → 100 mobs (`1.632 ms → 1.744 ms → 1.779 ms`) even though triangle/primitive throughput scales **2.8×** (`140,292 → 247,812 → 392,970` primitives).
   - Draw calls remain essentially flat (`268–272`) because all mobs share one `CapsuleMesh` and one cel/outline `ShaderMaterial`, allowing Godot Forward+ to instance-batch them cleanly in Metal.
   - At 30 mobs, wall-clock frame time (`1.671 ms`) tracks GPU time (`1.632 ms`) almost 1:1 while amortized CPU work (`0.339 ms` render CPU + `0.103 ms` script sim) hides behind GPU pipelining.

2. **Scaling with mob count — and tail frame time (`p95`, `p99`, worst 1%) at 100 mobs — is CPU-bound by GDScript O(N²) mob separation:**
   - `mob_swarm.gd` computes pairwise mob separation with a nested `O(N²)` GDScript loop every 60 Hz physics tick (`30² = 900`, `60² = 3,600`, `100² = 10,000` pair checks/tick).
   - Single physics tick cost scales nearly quadratically: **`0.315 ms` (30 mobs) → `0.830 ms` (60 mobs, 2.6×) → `2.105 ms` (100 mobs, 6.7×)**.
   - Because physics runs at 60 Hz (`1,200` ticks over 20s) while rendering runs at ~500–600 FPS (`~10,000–12,000` frames), roughly **1 in every 8–10 rendered frames** carries a physics tick.
   - At **100 mobs**, that `2.105 ms` CPU physics spike exceeds the `1.779 ms` GPU frame time, pushing **p95 from `2.60 ms` → `3.37 ms`** and **worst 1% from `3.83 ms` → `4.40 ms`**, and accounts for the majority of the `+0.344 ms` average frame time increase from 30 to 100 mobs (`+0.229 ms` sim CPU + `+0.077 ms` render CPU vs. `+0.147 ms` GPU).
   - **Takeaway for Lumitas V2:** At 1280×720 Forward+ with 4× MSAA and 4096 shadows on Apple M4, Godot's Metal 4.0 renderer has massive headroom (~550–600 FPS equivalent). Scaling well past 100 mobs will hit GDScript AI/separation CPU cost long before Metal GPU limits — easily addressable via a spatial hash grid (O(N)) or C#/GDExtension if mob counts climb into the hundreds.

---

## 3. Important macOS / Metal VSync Finding

During setup, we discovered that the original `project.godot` **already had `display/window/vsync/vsync_mode=0` (Disabled)**, yet still ran at **60.0 FPS**. Diagnostic testing proved why:

- On macOS (`27.0.1`) with 60 Hz displays attached, **macOS WindowServer paces `CAMetalLayer.nextDrawable()` to 60 Hz (`16.67 ms`)** even when `display/window/vsync/vsync_mode=0`, `--disable-vsync`, `DisplayServer.window_set_vsync_mode(VSYNC_DISABLED)`, and `--fullscreen` / exclusive fullscreen are all set.
- Both Godot's native **Metal 4.0** driver and **Vulkan (MoltenVK)** hit this exact 60 Hz `CAMetalLayer` presentation cap (even on a completely empty scene with `0.22 ms` GPU time, which paced at `60.7 FPS` / `p50 = 16.68 ms`), whereas OpenGL Compatibility (`NSOpenGLContext`) ran the same empty scene at `925.2 FPS`.
- Worse for benchmarking, when presented at 60 FPS, Apple M4's GPU DVFS downclocks to an idle power state — reporting `7.05–8.28 ms` GPU time per frame (vs. `1.63–1.78 ms` at sustained boost clocks when loaded).

### Control Verification (`--bench-presented`, 5s per tier, `vsync=0`, `--disable-vsync`)

| Mob Count | Mode | Avg FPS | Avg Frame (ms) | GPU Avg at Idle DVFS (ms) |
| ---: | --- | ---: | ---: | ---: |
| 30 | Standard `process_frame` + `CAMetalLayer` swap | 60.0 | 16.669 | 7.050 |
| 60 | Standard `process_frame` + `CAMetalLayer` swap | 60.0 | 16.668 | 7.251 |
| 100 | Standard `process_frame` + `CAMetalLayer` swap | 60.0 | 16.668 | 8.282 |

### How `--bench` Measures the True Uncapped Ceiling

To bypass macOS WindowServer's `CAMetalLayer.nextDrawable()` 60 Hz presentation throttle without skipping any rendering or gameplay work, `--bench` drives an uncapped Metal 4.0 render loop via `RenderingServer.force_draw(false, dt)` while stepping the exact fixed-60 Hz physics accumulator (`player`, `opponent`, `mob_swarm`) and per-frame `_process` (`player`, `opponent`, `iso_camera`, `hud`):

- Verified with `--gpu-profile` that **every** Forward+ Metal GPU pass executes on every frame: `Render Depth Pre-Pass`, `Setup Shadows`, `Render Directional/SpotLight Shadows` (4096×4096), `Render Opaque Pass` (4× MSAA), `Render 3D Transparent Pass`, `Resolve Color`, `Tonemap`, `Glow`, and `Render CanvasItems` (HUD).
- Verified via `get_viewport().get_texture().get_image()` that full `1280×720` rendered frames update cleanly as the player circles the arena.
- Only the final `CAMetalLayer` compositor present (`swap_buffers`) is omitted, eliminating the artificial 60 Hz macOS WindowServer wait and allowing Apple M4's GPU to boost to its true throughput ceiling.

---

## 4. Exact Settings & Environment

### Rendering & Scene Settings (Unchanged from Original Slice)
- **Scene:** `res://scenes/main.tscn` (same arena geometry, lighting, HDR bloom, and all 4 custom `.gdshader` shaders unchanged)
- **Renderer:** `Forward+` (`Metal 4.0`, native Apple Silicon `arm64`, run WITHOUT `--headless`)
- **Resolution:** `1280×720` (`window/size/viewport_width=1280`, `window/size/viewport_height=720`)
- **MSAA:** `4× MSAA` (`rendering/anti_aliasing/quality/msaa_3d=2`)
- **Directional Shadow Map:** `4096×4096` (`rendering/lights_and_shadows/directional_shadow/size=4096`, `soft_shadow_filter_quality=3`)
- **VSync:** Disabled (`display/window/vsync/vsync_mode=0`, `--disable-vsync`, `DisplayServer.window_set_vsync_mode(VSYNC_DISABLED)`, `Engine.max_fps = 0`)
- **Physics Tick Rate:** `60 Hz` (`FIXED_PHYSICS_DT = 1.0 / 60.0`)
- **Benchmark Workload:** Mob counts `[30, 60, 100]` (+ 1 wandering `TrainingOpponent`), `3.0 s` warmup + `20.0 s` measurement per tier, continuous scripted circular player orbit (`radius = 9.0 m`, `move_speed = 7.4 m/s`), every frame time recorded in `PackedFloat64Array`.

### Machine & Engine
- **Chip / CPU:** Apple M4 (10-core CPU)
- **GPU:** Apple M4 (Apple9, 10-core integrated GPU, Metal 4)
- **Memory:** 16 GB unified memory (`17,179,869,184` bytes)
- **OS:** macOS `27.0.1` (Build `26A434`, `arm64`)
- **Power / Thermals:** AC Power (80% battery, no thermal or performance warnings)
- **Godot Version:** `4.8.stable.official.6b1d9928d` (`~/Applications/Godot.app/Contents/MacOS/Godot`)

### Files Modified in Bench Copy (`~/LUMITAS-Dev/bakeoff-godot-bench/` Only)
- `scripts/mob_swarm.gd` — added `set_mob_count(new_count: int)` to cleanly respawn deterministic swarms of 30 / 60 / 100 mobs.
- `scripts/main.gd` — added `--bench` (uncapped Metal 4.0 ceiling) and `--bench-presented` (standard presented control) CLI harnesses with arena-orbit player controller, per-frame wall/GPU/CPU/physics statistics, and JSON export.
- `scripts/player.gd` & `scripts/training_opponent.gd` — guarded `move_and_slide()` with `if Engine.is_in_physics_frame()` fallback to `move_and_collide(velocity * delta)` so fixed-`1/60s` physics stepping outside `SceneTree`'s native tick moves at exact real-world speed (`7.4 m/s`) while preserving collision sweeps and keeping normal gameplay 100% identical.

---

## 5. How to Re-Run

### Full Uncapped Benchmark (3s warmup + 20s measure × [30, 60, 100] mobs)
```bash
~/Applications/Godot.app/Contents/MacOS/Godot \
  --path ~/LUMITAS-Dev/bakeoff-godot-bench \
  --disable-vsync \
  -- --bench
```
Outputs per-tier metrics to stdout and writes raw JSON to `~/LUMITAS-Dev/bakeoff-godot-bench/bench_results.json`.

### Optional Quick Run (Custom Warmup / Duration)
```bash
~/Applications/Godot.app/Contents/MacOS/Godot \
  --path ~/LUMITAS-Dev/bakeoff-godot-bench \
  --disable-vsync \
  -- --bench --warmup=1.0 --duration=5.0
```

### Standard Presented-Loop Control Run (Demonstrates macOS 60 Hz `CAMetalLayer` Cap)
```bash
~/Applications/Godot.app/Contents/MacOS/Godot \
  --path ~/LUMITAS-Dev/bakeoff-godot-bench \
  --disable-vsync \
  -- --bench-presented --warmup=2.0 --duration=5.0
```

### Headless Smoke Check
```bash
~/Applications/Godot.app/Contents/MacOS/Godot \
  --headless \
  --path ~/LUMITAS-Dev/bakeoff-godot-bench \
  -- --headless-smoke
```

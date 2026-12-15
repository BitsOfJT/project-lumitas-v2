# Phase 0 — Engine Bake-Off Spec (JT approved Dec 15, 2026)

JT's call: build the same arena slice in each engine, then he looks and
judges. Same content, same measurements, so the comparison is evidence, not
feature lists. (Research briefs: `research/engine-ue5.md`,
`research/engine-godot.md`, `research/engine-unity-and-factors.md`.)

**Narrowed by JT (Dec 15, 2026 ~13:12 CST): Unity vs Godot only, for now.**
UE5 is parked — not rejected, just out of this round.

## The slice (identical in all three)

- The circular isometric arena from the concept art: kaleidoscope-pattern
  floor disc, low stone ring wall, a few pillars/rocks around the rim.
  Simple geometry built from primitives/procedural shapes — NO Blender
  pipeline, no bespoke models.
- One player character: a simple capsule/primitive figure with the gold
  cel-shader look, WASD + mouse movement, isometric-leaning camera
  (Lost Ark angle) that follows the player. **Per JT's camera ruling
  (Dec 15, 2026) the camera must orbit a full 360° and zoom** — out for
  tactical view, in close enough to admire the character's gear.
- One training opponent doing the same, wandering or mirroring.
- 30 simple mob figures standing/milling in the arena for density.
- A basic attack flash: a white-gold light arc from the player's hands
  (emanation law — effects come from the body).
- On-screen readouts: FPS (current + average), frame time, mob count.

## The look target

Gold-vs-ink Prism Cel: flat cel shading with rich gradients, gold key light,
deep ink shadows, blue accent on the player's core. Match the arena concept
art (`concepts/` — the hybrid version is the current style test) as closely
as each engine's quick shader path allows. Perfect is not the goal;
*hours-to-look-match* is one of the measurements.

## Measurements (recorded per engine, same machine — JT's Mac)

1. FPS / frame time standing still, moving, and with all 30 mobs active.
2. Hours-to-look-match: time spent getting the cel look acceptably close.
3. Iteration tax: editor launch time, time from code change to seeing it,
   clean build time, build/package size.
4. Feel notes: movement responsiveness, camera feel.

## Deliverable per engine

A runnable build on the Mac + a short screen recording (or screenshots) of
the arena in motion, plus the measurements filled into the scorecard below.
JT reviews all three side by side; the pick follows the roadmap's Phase 0
gate: a character moving around the arena *and it feels right*.

## Scorecard

| Measure | Unity 6 | Godot 4.8 |
|---|---|---|
| FPS (30 mobs, moving) | — | ~60–61 (vsync-capped @720p, 4× MSAA, 4096 shadow map) |
| Frame time | — | ~16.2–16.8 ms avg (at the 60 Hz cap; true ceiling untested) |
| Hours to look-match | — | First-pass cel look inside a ~7 min agent build; polish TBD |
| Editor launch / iterate | — | 127 MB app; warm launch + captures ~4–5 s; all files plain text |
| Clean build time / size | — | Project 3.0 MB total; no export build measured yet |
| Feel notes | — | JT to judge — project is on his Mac, F5 to play |

## Status (Dec 15, 2026)

- **Godot: BUILT.** Godot 4.8 stable, `~/LUMITAS-Dev/bakeoff-godot/` on JT's
  Mac; full report + 3 verified screenshots in `~/workspace/lumitas-v2/bakeoff/godot/`.
  Zero errors headless and on Metal. Capsule stand-ins, first-pass shaders —
  a feel/look testbed, not final art.
- **Unity:** installed (6000.3.10f1) but no license — needs JT's Unity ID
  sign-in + free Personal activation in Unity Hub before a project opens.
- **UE5: PARKED** by JT Dec 15, 2026 (this round is Unity vs Godot).

## Watch list — not in this round

- **Talos Engine** (Sean Pinnock, announced Dec 15, 2026) — a Rust engine
  built specifically for AI-agent ("vibe coding") game development.
  Why it is on the watch list: **native rollback networking** (clients
  simulate the full world, the server relays inputs — the exact piece
  Godot would need hand-built for arena counter-feel), multithreaded,
  no-GC Rust responsiveness, wgpu/Vulkan renderer, and an agent-first,
  text-based workflow that matches how this project is actually built.
  Why it is NOT a bake-off candidate today: announced at launch-day
  maturity — waitlist only, no public license/pricing/repo to inspect,
  performance claims from one scripted dev test, no shipped games, and
  **no Mac export yet** (Windows/Linux today, WebGPU preview; Mac,
  mobile, consoles in progress) — JT's whole dev setup is a Mac.
  Waitlist signup attempted Dec 15, 2026 (JT's email + Bandit's) —
  blocked on the form's Cloudflare human-verification checkbox, which
  the browser could not clear; pending JT's own click to finish. JT's read:
  by the time Mac support lands we will still be cooking design — the
  engine pick does not need to be final before then. Revisit when: Mac
  export ships, docs/repo are public, or a playable demo exists.
  Site: talosengine.ai. A daily watch checks the site and reports only
  real changes (set up Dec 15, 2026).

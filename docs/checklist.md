# Project Lumitas V2 — Big-Picture Checklist

Updated Dec 15, 2026. Detail lives in the other docs; this is the map.

## Done

- [x] **V2 direction set** — arena-first MMO-lite: central social hub, open farming pockets, instanced dungeons, arena PvP (3v3 / 5v5) as a focal point. PvE co-equal with PvP.
- [x] **Combat design** — DCUO-style rock-paper-scissors at two levels: the role counter triangle, and inside weapon combat (block / block break / lunge interrupt). See `combat-notes.md`.
- [x] **Weapons synthesis** — launch roster of four: Blade, Twin Blades, Spear, Bow; each owns one leg of the triangle and is worst at another. See `weapons.md`.
- [x] **Art direction** — Prism Cel carries over: golden fluid light vs misty black ink. Role silhouette law (Tank = armour, Healer = robes, Conduit = fitted + veil). Role colour law (gold base; Tank blue / Healer red / Conduit green; Mist keeps a hint of the role colour). **Emanation law: abilities project from the player's body — no mechs, no carried constructs.** See `art-direction.md`.
- [x] **Power-set archetypes** — nine shortlisted, three per class, archetype level only (verb, fantasy, Light signature, Mist variant, DPS expression). Mist is an art variant only — same mechanics as Light. See `power-set-archetypes.md`.
- [x] **Showcase renders** — all nine archetype sets rendered Light + Mist × four styles (72 images), personally reviewed against the colour law and bans.
- [x] **Tank identities locked** (Dec 15, 2026) — Aegis (prevent, DCUO-Ice-style shield caster), The Radiant (recover, sustain), Zenith (defer, store-and-vent). All other Tank concepts removed at JT's direction. See `powerset-identities/tank.md`.
- [x] **Character designs** — Drifter, Tank, Healer, Conduit (plus Mist variants) in four styles each.
- [x] **V1 render audit** — all 82 V1 renders triaged: 13 keep, 45 simplify, 24 drop. See `render-audit.md`.
- [x] **Galleries organised** — Project Lumitas V2 Space Art tab held 120 renders with filters (collection, class, Light/Mist, style) and search; **cleaned Dec 15, 2026 evening to 60** (Split Hybrid standard + game cel backup; ink/manga/watercolor out of the gallery, files archived on disk).
- [x] **Repo seeded** — PR #1 (README + combat notes) merged to main.

## Waiting on JT

- [x] **Merge PR #2** — merged by JT Dec 15, 2026 (main `5f0e03f`).
- [x] **Style pick** — **JT, Dec 15, 2026 evening: Neon's Split Hybrid is the working standard "for now"** (provisional, not a hard lock): fighters/Mist ink ~50/50 ink/cel, additive Light VFX pure luminous Prism Cel (0/100), floors/terrain/architecture 25/75 cel-forward. Pure game cel kept as backup; ink graphic novel, manga, watercolor out. Gallery cleaned to 60 renders the same evening (removed files archived on disk). Next, on JT's go: power examples, power interactions, and weapon design in Split Hybrid.
- [ ] **Engine pick (Phase 0)** — research briefs DONE Dec 15 (`research/engine-ue5.md`, `engine-godot.md`, `engine-unity-and-factors.md`). Key finding: DCUO *and* Lost Ark both run UE3 — DCUO's dated look is 2011 PS3 assets, not engine version; for a stylized isometric game the look is art direction + shaders + assets, the engine sets the FPS/density ceiling and labour cost. UE5's real case = GAS + replication (Blueprint binaries are opaque to AI agents; dedicated servers need a C++ source build; 5% over $1M). Godot = free, fastest iteration, proven stylized/mob-density/isometric-PvP receipts, but prediction/rollback is hand-built. Unity 6 = lowest-risk middle (FishNet prediction built in, Genshin/ZZZ cel ceiling, flat cost, already installed). **BAKE-OFF APPROVED by JT Dec 15, 2026** — spec in `docs/phase0-bakeoff.md`. **Narrowed by JT later that day: Unity vs Godot only; UE5 parked.** **Godot slice BUILT** (Godot 4.8 stable, on JT's Mac at `~/LUMITAS-Dev/bakeoff-godot/`): kaleidoscope arena, gold capsule Drifter with blue core, opponent + 30 mobs, attack arc, ~60 FPS at the vsync cap; report + screenshots in `bakeoff/godot/`. Unity build waits on JT's Unity ID sign-in/license in Hub. **BAKE-OFF ON HOLD (JT, Dec 15, 2026):** paused until the art direction is firmer and real character models exist — capsule numbers can't settle the engine question. Godot data points stand (slice, uncapped benchmark, camera); the Unity slice and the engine pick resume once there's art to judge. Priority order now: art direction → models → bake-off resumes.
- [ ] **Borderline emanation call** — Rift Shepherd's standing portals: acceptable projection, or redo?
- [ ] **Lodestone** — JT unsure of the read; re-roll or keep?
- [x] **Healer identities** — DONE Dec 15, 2026: JT re-derived the roster (Veinwarden lifesteal / Glazier shields+HoT / Wellspring pure healer) with DPS rulings (drain / shatter / weapon). See `docs/powerset-identities/healer.md`. Ember + Tide Confessor superseded.
- [x] **Conduit identities** — DONE Dec 15, 2026: JT set the class chassis (all Conduits restore the team's energy bar + buff/debuff/CC; Healers own health, Conduits own energy) and the roster (Snareweaver traps / Conductor battery / Keeper pets). See `docs/powerset-identities/conduit.md`. Rift Shepherd, Hollow Bellringer, Lodestone superseded. **All nine power-set identities are now decided — Tank, Healer, Conduit complete.**
- [ ] **Conduit final design** — v2 vs Take A vs Take B vs Take C. Drifter preference also open.
- [ ] **Weapons open choices** — fifth weapon or stop at four (Maul / Chakrams / Staff); Blade's leg assignment; the Bow's lunge; prototype first: Blade (committee lean) or Spear.
- [ ] **Naming pass** — every set and weapon name is a working label; JT names final.
- [ ] **Open questions** — does V1 lore canon port to V2 (power sets do not)? Does Forge's V1 model queue continue under V2?

## Roadmap remaining

- [ ] **Phase 0 — Foundations:** pick the engine by prototyping (Godot, Unreal 5, Unity, web stack); isometric camera + movement on a flat test arena that feels right.
- [ ] **Phase 1 — Combat Core:** one weapon, full counter triangle, training bot. Fun with zero powers or graphics.
- [ ] **Phase 2 — First Arena PvP:** networking, 1v1 then 3v3, normalized stats.
- [ ] **Phase 3 — Roles & Power Sets:** role triangle live; first three sets playable; movesets written per set (archetypes first, powers after — per JT's sequencing).
- [ ] **Phase 4 — PvE Lane:** mob-swarm combat, one instanced dungeon with a boss, mastery / cosmetics / titles hooks.
- [ ] **Phase 5 — Hub & Loop:** social hub, party board and queues, one open farming pocket.
- [ ] **Phase 6 — Steam & Ship Shape:** Steam build, performance pass (PvP readability first), closed playtest.

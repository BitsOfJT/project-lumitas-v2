# Project Lumitas V2

**An isometric MMO-lite in the DCUO mould — arena PvP first, built around
reads and counters, not gear.**

This is the reset of Lumitas. The previous direction (third-person,
hand-built Blender pipeline) is archived untouched in
[`BitsOfJT/Project-Lumitas`](https://github.com/BitsOfJT/Project-Lumitas).
Design notes live in `docs/` — start with `docs/combat-notes.md`.

_Last updated Dec 15, 2026. Names of power sets and weapons are working
labels pending JT's naming pass._

## The game

- A **central social hub** where players idle, group up, and show off.
- **Destiny-style open farming pockets** — other players appear, but
  sparsely, never crowds.
- **Instanced dungeons** for 1–4 players, ending in a boss.
- **Arena PvP (3v3 / 5v5) is a focal point** — normalized stats, so skill
  and reads win, not gear.
- **PvE is co-equal with PvP**: dense mob-swarm combat and a full game for
  players who never touch the arena.
- The grind hooks: mastery/combo progression, cosmetics, seasonal titles.
- Graphics stay deliberately light so mob density and frame rate win.

## Combat — two nested rock-paper-scissors

1. **The role triangle:** Tank beats Conduit, Conduit beats Healer,
   Healer beats Tank.
2. **The weapon triangle:** inside every weapon fight — **block** knocks
   down/stuns the attacker, **block break** stuns the blocker,
   **lunge/interrupt** beats the block break.

**Every class has two bars: Health and an energy bar** — Light energy on
the Light side, Mist energy on the Mist side. Powers are paid for out of
the energy bar. **Healers own the Health bar; Conduits own the energy
bar.**

Camera: isometric-leaning (Lost Ark reference), **full 360° orbit and
zoom** — out for tactics, in close to admire your gear. Controller support
is planned for Phase 2.

## Classes & power sets — all nine decided

Every class shares a chassis; its three sets lean on different legs of it.

**Tank** (blue accent) — controls a fight by being what the enemy has to
solve first. Drifters are light-based and agile, even in armour: it is
projected light worn close, never steel bulk.

- **Aegis — DEFLECT:** layered hardlight shields (absorb / reflect /
  reactive), cycled in motion; DPS stance throws them as weapons.
- **The Radiant — REKINDLE:** damage dealt returns as light that repairs
  him; momentum is a second health bar.
- **Zenith — OVERCHARGE:** stores incoming damage as visible charge that
  must be vented — shockwave, dash, burst — before it crashes inward.

**Healer** (red accent) — owns the Health bar.

- **Veinwarden — SIPHON:** the lifesteal healer. Tethers drain light from
  enemies; the stolen pool is spent as team healing. No aggression, no
  healing.
- **The Glazier — GLAZE:** casts hard-light panes onto teammates — the
  Pane absorbs, the Seep heals over time while it holds. An upkeep-rhythm
  game.
- **The Wellspring — RESTORE:** the pure traditional healer — biggest
  direct heals, group heal, rolling heal-over-time; her DPS is her weapon.

**Conduit** (green accent) — owns the energy bar. The shared chassis:
restore the team's energy, buff allies, debuff enemies, crowd-control.

- **The Snareweaver — WEAVE:** visible floor lattices that root, slow,
  and yank. Finite snares; dim but never invisible.
- **The Conductor — ROUTE:** the battery. Generates energy in her own
  core and routes it — surges and trickles to allies, buffs, and a debuff
  suite that starves enemy Healers.
- **The Keeper — LEND:** splits his light into a flock of small
  octahedron motes that hold enemies, draw aggro, and — via **the
  Offering** — leap onto a teammate and dissolve into them, refilling
  their energy bar.

Full identity docs: `docs/powerset-identities/`.

## Weapons — converging, not locked

A tight launch roster of 3–5 weapons across ranges; every weapon plays
the block / block break / lunge triangle and is best at one leg, worst at
another. Current convergence: **Blade** (short), **Twin Blades** (short),
**Spear** (medium), **Bow** (long). Still open: a fifth weapon or stop at
four, Blade's final leg assignment, Bow's lunge design, and the prototype
weapon (committee leans Blade). Detail: `docs/weapons.md`.

## Art direction — Prism Cel

Golden fluid light vs misty black ink. The rendered look stays **rich**
— painterly cel with depth, texture, and drama; simplification is
production-side only.

- **Role colour law:** gold is the universal base; power accents are
  Tank = blue, Healer = red, Conduit = green. Mist variants swap the base
  to purple-black ink but keep a hint of the role colour.
- **Silhouettes:** Tanks = armour, Healers = robes, Conduits = fitted
  layered gear with a lattice veil.
- **Emanation law:** abilities stream out of the player's body — hands,
  forearms, core. No mechs, no constructs you climb inside, nothing held
  or separate.
- **Style (JT, Dec 15, 2026 evening): Neon's Split Hybrid is the
  working standard "for now"** (provisional) — fighters/Mist ink ~50/50
  ink/cel, Light VFX pure luminous Prism Cel, floors/architecture
  25/75 cel-forward. Pure game cel is kept as the backup set; ink
  graphic novel, manga, and watercolor are out as base styles.

## Engine — Phase 0 bake-off in progress

The pick is made by prototyping, not debate: the same arena slice built
in each candidate, measured on the same machine.

- **Godot 4.8: slice built and playable** on JT's Mac — isometric arena,
  30 mobs, ~60 FPS at the display's vsync cap (uncapped benchmark
  pending). Report: `bakeoff/godot/`.
- **Unity 6: installed**, waiting on JT's Unity Hub sign-in + free
  Personal license before its slice can be built.
- **UE5: parked** by JT Dec 15, 2026 — not rejected, out of this round.
- **Watch item: Talos Engine** (Rust, agent-first, native rollback
  networking) — announced Dec 15, 2026; no Mac export yet, waitlist only.
  A daily watch tracks it. See `docs/phase0-bakeoff.md`.

Asset route: no Blender pipeline — Mixamo auto-rigging/animations and
pre-rigged stylized characters, with humanoid retargeting.

## Roadmap

- **Phase 0 — Foundations:** engine bake-off, project skeleton, isometric
  camera + movement on a test arena.
- **Phase 1 — Combat Core:** one weapon, combo chain, the full counter
  triangle against a training bot.
- **Phase 2 — First Arena PvP:** networking, 1v1 then 3v3, normalized
  stats, controller support.
- **Phase 3 — Roles & Power Sets:** the role triangle live, first sets.
- **Phase 4 — The PvE Lane:** mob-swarm combat, one instanced dungeon.
- **Phase 5 — Hub & Loop:** social hub, queues, one farming pocket.
- **Phase 6 — Steam & Ship Shape:** Steam build, performance pass,
  closed playtest.

Detail: `docs/roadmap.md`. Big-picture state: `docs/checklist.md`.

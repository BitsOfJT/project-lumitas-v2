# Roadmap — Project Lumitas V2

Simple version, Dec 15, 2026. Combat first, everything else hangs off it.
Detail comes later, phase by phase. Design seed: `docs/combat-notes.md`.

## Phase 0 — Foundations

- **Pick the engine.** The one open decision: Godot (light, free, clean Steam
  export), Unreal 5 (prettiest, heaviest), Unity (V1's pick — the reset was
  partly about escaping its pipeline weight), or a web stack wrapped for
  Steam. Decide by prototyping, not by debate.
- Project skeleton in this repo; isometric camera; basic movement on a flat
  test arena.
- **Camera (JT ruling, Dec 15, 2026):** the isometric camera orbits a full
  360° and zooms — out for tactics, in close to admire the character and
  gear. Prototype the feel here; polish lands with Phase 1 movement.
- **Done when:** a character moves around an empty arena and it feels right.

## Phase 1 — The Combat Core (the heart of the game)

- One weapon with a combo chain.
- The counter triangle working: block knocks down the attacker, block break
  stuns the blocker, lunge interrupts the block break.
- A training bot that mixes all three so the read-and-counter loop is real.
- **Done when:** fighting the bot is a mind game, not a damage race — and
  it's fun with zero powers, zero progression, zero graphics.

## Phase 2 — First Arena PvP

- Networking basics; 1v1 first, then 3v3.
- Normalized stats in the arena — skill and reads win, not gear.
- **Controller support (JT, Dec 15, 2026 — scheduled here, not earlier):**
  gamepad bound to the same input actions as mouse + keyboard (left stick
  move, right stick camera, buttons for the counter triangle). The real
  work is aiming feel: mouse aims at a ground point, stick aims by
  direction — solve with directional attacks + soft lock-on, and judge it
  in the Phase 2 playtests.
- **Done when:** two humans can fight a full 3v3 where counters work over
  the network exactly like they do against the bot.

## Phase 3 — Roles & Power Sets

- Tank / Healer / Conduit with the role rock-paper-scissors triangle live.
- First three power sets; abilities layered on top of the weapon triangle,
  not replacing it.
- **Done when:** in a 3v3 you can feel the role triangle — composition and
  target selection change who wins.

## Phase 4 — The PvE Lane

- Mob-swarm combat: dense packs the low graphical intensity makes cheap.
- One instanced dungeon, 1–4 players, ending in a boss.
- The earning hooks: mastery progression, cosmetics, titles.
- **Done when:** a group that never touches PvP still has a full game.

## Phase 5 — The Hub & The Loop

- The social hub: where players idle, group up, and show off what they earned.
- Party board / queues tying hub → dungeons → arena.
- One open farming pocket with sparse random player encounters.
- **Done when:** the full loop runs end to end — earn it in PvE, show it in
  the hub, test it in the arena.

## Phase 6 — Steam & Ship Shape

- Steam build and storefront prep; performance pass (PvP readability first).
- Closed playtest with real players; fix what the counters feel like at
  human speed.
- **Done when:** it's on Steam, stable, and strangers are asking for rematches.

## Standing rules for the build

- Combat feel is judged at every phase gate; nothing proceeds on a phase
  whose combat feels wrong.
- PvE and PvP are co-equal lanes — neither is a side mode.
- Graphics stay deliberately light (isometric, shader-led) so mob density
  and frame rate win over spectacle.

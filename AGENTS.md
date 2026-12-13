# AGENTS.md — LUMITAS (Illumitar repo)

Context for any AI agent working on this project, so you can pick it up cold.
Last updated: **Dec 13, 2026**.

## What this is

- **LUMITAS** is a 3rd-person action-hybrid MMO-lite (Guild Wars 2 / DCUO hybrid)
  for Desktop PC / Steam, built by **JT (Jordan Thompson)** — a solo/bootstrap
  project developed largely with AI agent assistance.
- The realm is **Illumitar**: a shattered ring-world around a dying star. Citizens
  are prismatic beings of living light; the enemy is **the Mist** and its creatures.
- This repo (`BitsOfJT/illumitar`, private) is the project's home for art, boards,
  and design docs. The game code does not live here yet — there is no Unity project
  yet (see Current phase).

## Source of truth

- **`docs/GAME-BLUEPRINT-AND-ROADMAP.md`** — the locked direction (Dec 13, 2026):
  game identity + Phases 0–7 roadmap. When anything conflicts with it, it wins.
- `docs/PROJECT-GOAL.md` — earlier framing (single-player / browser-era). Kept for
  history; **superseded** by the blueprint wherever they disagree.
- `README.md` — project overview + development setup state.
- The **Obsidian World Bible** on JT's Mac (`~/Documents/LUMITAS-World-Bible/`) is
  the living lore document (see Where things live). The blueprint in this repo is
  the locked snapshot of direction.

## Locked decisions (do not relitigate without JT)

- **Genre/combat:** real-time dodge rolls, positioning, telegraphs + lock-on /
  tab-target so Tank/Healer/Conduit abilities land reliably in 4-player fights.
- **Engine:** Unity, C# + URP. Desktop PC / Steam first.
- **Abilities:** ScriptableObject-driven system. Phase 1 defines the schema:
  `PowerSet`, `Ability`, `WeaponKit`, `StatusEffect`, `EnemyArchetype`.
- **Power Sets:** one Drifter can unlock **all 12 sets** (DCUO-style). Every set is
  DPS-capable + exactly one support role (Tank / Healer / Conduit), with an
  on-the-fly DPS ↔ Support stance toggle, cheap skill-point respecs, and a
  meaningful Core Re-attunement cost to switch sets. Ladder: **3 → 6 → 12**
  (Phase 2 ships Bulwark/Mender/Shackler; Phase 4 adds Solar Ward, Lifestream,
  Swarmcaller; Phase 5 completes the 12).
- **Counter triangle:** `Tank > Conduit > Healer > Tank`, DPS neutral. PvP
  (post-launch) is fully normalized stats — no PvE gear advantage.
- **World structure:** The Anchor (live social hub; enclaves Ember Court, The
  Rootward, Wayfarer Deck; plus South Landing and the Anchor Party Board) +
  shared open-zone Ring Sectors + 4-player instanced Wilde Dives with dynamic
  1–4 scaling and Solo / Matchmaking / AI Drifter Bot Backfill options.
- **Factions:** the player stays an unaffiliated **Free Drifter** with separate
  reputation tracks for Covenant of the Spark (Seraph Vey), Thorn Pact
  (Mirel Rootbound), and Free Drifters (Kael Rook). Antagonist: **The Eclipsed
  Sovereign**. Citizens: Warden, Chorus, Wisp. Bestiary so far: Gloomfiend, Murkmaw.
- **Networking: FishNet** (+ FishySteamworks over Steam Relay/P2P), chosen over
  Mirror because FishNet ships built-in client-side prediction + reconciliation,
  which the action combat feel depends on. Mirror (MIT) is the fallback. This is a
  **Phase 1 lock-in** — switching after the Phase 2 greybox would be a rewrite.
  Hosting is staged: Steam Relay/P2P for dives → lightweight headless instances
  (20–30 players) for hub/zones → server-authoritative for Arena PvP.
- **Dialogue:** Yarn Spinner; Ink is the fallback for heavily branchy storylines.
- **Art:** Prismatic Ink leads (manga ink linework + anime cel-shading); Prismatic
  Noir is the official launch look. The 3D URP translation of that look is a
  Phase 0 deliverable. The prismatic/Mist shader is a hand-built URP Shader Graph
  master (Fresnel × HDR emission + dissolve edge + fake fog) — build, don't buy.

## Current phase: Phase 0 — Worldbuilding & Visual Direction

- Phase 0 is **pure worldbuilding**: Lean World Bible + Art Direction + the 3D URP
  look lock. **No combat systems, no game code.** Combat Systems Spec is Phase 1;
  the greybox prototype is Phase 2.
- Exit gate: a cohesive World Bible & Visual Direction Guide.
- Do not jump ahead: if a task smells like Phase 1+ (ability mechanics, netcode,
  Unity implementation), flag it as out-of-phase rather than building it.

## Where things live

| Thing | Location |
| --- | --- |
| This repo (art, boards, docs) | `BitsOfJT/illumitar` on GitHub (private) |
| Generated art + metadata (also in repo `assets/`) | `~/workspace/rpg-board/` in JT's Muse workspace; board Space `aetherfall-project-board` |
| Dev stack on JT's Mac | `~/LUMITAS-Dev/` — Kenney Prototype + Space kits (CC0), Kenney RPG Audio (CC0), shallow study clones: FishNet, FishySteamworks, Steamworks.NET, YarnSpinner-Unity, fluid-behavior-tree, FishMMO |
| License ledger | `~/LUMITAS-Dev/LICENSE-LEDGER.md` |
| Install order / outstanding manual downloads | `~/LUMITAS-Dev/Tools-Notes/INSTALL-ORDER.md`, `~/LUMITAS-Dev/Tools-Notes/DOWNLOADS-TODO.md` |
| World Bible (Obsidian vault, 33 notes) | `~/Documents/LUMITAS-World-Bible/` on JT's Mac — separate from his personal vault; do not touch the personal vault |
| Extra draft lore | Antigravity-seeded `world-bible/` draft in JT's Desktop Illumitar docs — fold in as it locks |

## Outstanding / open items (Dec 13, 2026)

- **Unity is not installed** on the Mac. Hub + Unity 6 LTS + Windows Build Support
  requires JT's Unity sign-in — his step, spelled out in `INSTALL-ORDER.md`.
- **Quaternius + KayKit downloads** are manual (itch.io name-your-price blocks
  headless download); exact steps in `DOWNLOADS-TODO.md`. The `Animations/` folder
  is intentionally empty until then.
- **Sonniss GDC bundle** (~7.5 GB) deliberately not downloaded (disk ~50 GB free).
- **FishNet license flag:** FishNet's latest HEAD mentions Apache 2.0, possibly
  superseding its custom source-available terms. The ledger records the
  conservative version — check the FishNet repo's LICENSE before Phase 2.
- World Bible notes marked **STUB** are JT's to fill. Do not invent lore for them.

## Working rules

- **Licensing discipline (hard rule):** every asset that enters the project gets a
  ledger entry (name, source URL, license, date). Prefer CC0 (Kenney, Quaternius,
  KayKit, Poly Haven, ambientCG). **Never commit raw Asset Store / Mixamo / Sonniss
  / ZapSplat files to a public repo** — those licenses permit use embedded in a
  built game only. This repo is private, but keep the habit anyway.
- **Don't invent lore.** World Bible stubs stay stubs until JT fills them or
  explicitly asks for a draft. Pull only from the blueprint and JT's own material.
- **JT names things.** Game content names (power sets, weapons, places) are his
  call — propose, don't christen.
- **Approval gates:** nothing ships, publishes, or gets bought without JT's
  explicit go. Research and drafts are fine unasked; commitments are not.
- **Study clones are read-only references.** The repos under `~/LUMITAS-Dev/Repos/`
  are unmodified upstream clones for study — don't build the game inside them.
- **Phase discipline:** work the current phase. Note Phase 1+ ideas in the World
  Bible or blueprint issues instead of building them early.

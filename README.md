# ILLUMITAR — the LUMITAS RPG project

A **3rd-person action-hybrid MMO-lite** (Guild Wars 2 / DCUO hybrid) for Desktop PC /
Steam, set in **Illumitar**, a shattered ring-world around a dying star where Aether
magic leaks through cracks in reality. The game itself is titled **LUMITAS**; Illumitar
is the realm it takes place in. The project began under the working name *Aetherfall*
(Sep 30, 2026) before the world and game were renamed.

> **Direction is locked in [`docs/GAME-BLUEPRINT-AND-ROADMAP.md`](docs/GAME-BLUEPRINT-AND-ROADMAP.md)**
> (Dec 13, 2026) — that document is the source of truth for genre, tech stack, and the
> phased roadmap. It supersedes the older framing in `docs/PROJECT-GOAL.md`, which is
> kept for history. Agents: read [`AGENTS.md`](AGENTS.md) before doing any work here.

## The world

- **Light vs. mist** is the central identity: Illumitar's citizens are prismatic
  beings of living light; its enemies are dark, mist-based entities.
- **The Wilde** — shifting dungeon sectors of the broken ring, run as 4-player
  instanced **Wilde Dives**.
- **The Anchor** — the live player hub: a shared station with the three faction
  enclaves (Ember Court, The Rootward, Wayfarer Deck), South Landing, and the
  Anchor Party Board for squad-forming.
- **Illumous** — the light-magic system. Every power set is DPS plus exactly one
  support role: **Tank**, **Healer**, or **Conduit** (restores team Radiance,
  buffs/debuffs, crowd control). PvP triangle: Tank > Conduit > Healer > Tank.
- **One Drifter, all 12 Power Sets** (DCUO-style): one character can unlock every
  set, with an on-the-fly DPS ↔ Support stance toggle, cheap skill-point respecs,
  and a meaningful Core Re-attunement cost to switch sets.

## Factions

- **Covenant of the Spark** — tech-priests of the contained light (Seraph Vey)
- **Thorn Pact** — aether-touched mystics, half flesh, half prismatic crystal
  (Mirel Rootbound)
- **Free Drifters** — scavenger crews; the player faction (Kael Rook), with four
  classes: **Bulwark** (Tank), **Mender** (Healer), **Shackler** (Conduit/CC),
  **Reaver** (DPS). The player stays an unaffiliated Free Drifter and climbs
  separate reputation tracks with all three factions.

## Roadmap (summary — full detail in the blueprint)

Power Sets ship on a **3 → 6 → 12** ladder, fleshed out iteratively at each rung.

| Phase | Focus |
| --- | --- |
| **0 — Worldbuilding & Visual Direction** *(current)* | Lean World Bible + Art Direction; 3D URP look lock. Exit gate: World Bible & Visual Direction Guide. No combat, no code yet. |
| 1 — Combat Systems Spec & Architecture | Bulwark / Mender / Shackler in mechanical detail; re-attunement & respec economy; Unity ScriptableObject schema (`PowerSet`, `Ability`, `WeaponKit`, `StatusEffect`, `EnemyArchetype`). |
| 2 — Combat Sandbox & Co-op Prototype | Greybox 3rd-person controller + ScriptableObject ability engine; FishNet + Steam Relay for 1–4 player co-op. |
| 3 — Vertical Slice "The First Descent" | Live Anchor hub + Murkmaw Wilde Dive; iconic weapon crafting; respecs and re-attunement. |
| 4 — Early Access v0.5 | 6 Power Sets, first open-zone Ring Sector, AI Drifter bot backfill, faction reputation tracks live. |
| 5 — Launch v1.0 | 12 Power Sets, 3 Ring Sectors, full campaign vs. The Eclipsed Sovereign. |
| 6 — Post-Launch I | Normalized-stat Arena PvP (1v1 / 2v2 / 4v4) on server-authoritative instances. |
| 7 — Post-Launch II | PvPvE Contested Deep Wilde sectors. |

## Tech stack (locked Dec 13, 2026)

- **Engine:** Unity (C# + URP), Desktop PC / Steam.
- **Abilities:** ScriptableObject-driven Ability & Power-Set system.
- **Networking:** **FishNet** + **FishySteamworks** transport over Steam Relay / P2P
  for early 4-player dives; lightweight headless instances (20–30 players) for the
  Anchor and open zones; full server-authoritative instances when Arena PvP arrives.
  Mirror (MIT) is the documented fallback — FishNet won on built-in client-side
  prediction + reconciliation, which the dodge / lock-on combat feel depends on.
  FishMMO is the study reference for the ability system and hub/world split.
- **Dialogue:** Yarn Spinner (Ink is the fallback for heavily branchy storylines).
- **World Bible:** Obsidian vault of plain Markdown (see Development setup below).
- **The prismatic / Mist look:** a hand-built URP Shader Graph master (Fresnel × HDR
  emission + dissolve edge + fake fog) — built, not bought.

## Contents

| Folder / file | What it holds |
| --- | --- |
| `assets/` | All generated art and its generation metadata — 130 images (129 generated .webp + a 4K wallpaper): hero/Drifter, the Mist (v1 + smokier v2), Citizens (Warden, Chorus, Wisp), the three factions, the world, the bestiary (Gloomfiend, Murkmaw, Eclipsed Sovereign), Style Lab variants (3D / anime / ink / pixel), the Prismatic Ink + blend sets, power-set art, and gameplay and isometric mockups. Also `class-kits.md` — full weapons and power lists for the four Drifter classes. |
| `board/project-board/` | The LUMITAS project board (single Space holding Overview, factions, Free Drifters, Citizens, Bestiary, Crew, Roadmap, and the Style Lab) — `index.html` plus its bundled `assets/`. |
| `board/anchor-hub/` | The Anchor hub board — `index.html` plus its `assets/` (prismatic hub art). |
| `docs/GAME-BLUEPRINT-AND-ROADMAP.md` | **The locked direction (Dec 13, 2026):** game identity blueprint + Phases 0–7 roadmap. Source of truth. |
| `docs/PROJECT-GOAL.md` | The earlier project goal record: cast, classes, art direction, and state. Superseded by the blueprint where they conflict. |
| `AGENTS.md` | Full working context for any AI agent picking up this project. |

Art direction: **Prismatic Ink** leads (manga ink linework + anime cel-shading);
**Prismatic Noir** is codified as the official launch look. Phase 0 locks how that
translates into the 3D URP style.

## Development setup (Dec 13, 2026)

Everything below lives on JT's Mac (MacBook Air M4) — **not in this repo**. Assembled
and verified Dec 13, 2026; total footprint 362 MB.

**`~/LUMITAS-Dev/`**
- `Assets-3D/` — Kenney **Prototype Kit** + **Space Kit** (both CC0) for greybox.
- `Audio/` — Kenney **RPG Audio** (CC0).
- `Repos/` — shallow clones kept as **unmodified study references**: FishNet,
  FishySteamworks, Steamworks.NET, YarnSpinner-Unity, fluid-behavior-tree, FishMMO.
- `LICENSE-LEDGER.md` — every download logged with source URL, license, and date.
  **Rule: keep this ledger current, and never commit raw Asset Store / Mixamo /
  Sonniss / ZapSplat files to a public repo** — those licenses allow use embedded
  in a built game only.
- `Tools-Notes/INSTALL-ORDER.md` — what each item is for, mapped to Phase 0 / 1 / 2.
- `Tools-Notes/DOWNLOADS-TODO.md` — the manual grabs still outstanding (below).

**Obsidian World Bible — `~/Documents/LUMITAS-World-Bible/`**
A separate vault (JT's personal vault is untouched), registered in Obsidian's vault
list. 33 notes seeded from the blueprint: the world and the Shattering, the Anchor
and its four districts, the three factions and their leaders, Citizens and bestiary,
art direction (including the Shader Master Spec), power sets, the Phase 0–7 roadmap,
and templates. Stubs are marked **STUB** with prompts — they are JT's to fill, and no
lore has been invented for them. The vault's Home note also points at an
Antigravity-seeded `world-bible/` draft in JT's Desktop Illumitar docs, to fold in
as it locks.

**Still outstanding (all JT's steps, detailed in `DOWNLOADS-TODO.md` / `INSTALL-ORDER.md`)**
1. **Unity is not installed** — Hub + Unity 6 LTS + Windows Build Support needs JT's
   Unity account sign-in.
2. **Quaternius** (Universal Animation Library + Sci-Fi Essentials, CC0) and
   **KayKit** (Adventurers + Character Animations) — itch.io's name-your-price flow
   can't be completed headlessly; ~2 minutes each in a browser.
3. **Sonniss GDC audio bundle** (~7.5 GB) — deliberately not downloaded; disk space.

**Flag:** FishNet's latest HEAD mentions Apache 2.0 licensing, which may supersede
the custom source-available terms recorded in the ledger — check the repo's LICENSE
file before Phase 2.

## Not included

Muse Space build caches (`.space-build*`) and audit screenshots were left out —
they are regenerated QA artifacts, not project material, and duplicate the board
assets several times over. The originals remain in the Muse workspace.

## History

- **Sep 30, 2026** — Concept art and project board created as *Aetherfall*; world
  renamed **Illumitar** the same day; game retitled **LUMITAS** shortly after
  (name-check clean).
- **Nov 25, 2026** — Assembled into this single project folder, copied to the
  Desktop, and backed up to this private GitHub repository.
- **Dec 13, 2026** — Direction locked: 3rd-person action-hybrid MMO-lite on Unity +
  FishNet (blueprint + phased roadmap committed). Dev stack and Obsidian World
  Bible assembled on JT's Mac; README updated and `AGENTS.md` added.

# ILLUMITAR — the LUMITAS RPG project

A single-player desktop RPG (with lite async social) set in **Illumitar**, a shattered
ring-world where Aether magic leaks through cracks in reality. The game itself is
titled **LUMITAS**; Illumitar is the realm it takes place in. The project began under
the working name *Aetherfall* (Sep 30, 2026) before the world and game were renamed.

## The world

- **Light vs. mist** is the central identity: Illumitar's citizens are prismatic
  beings of living light; its enemies are dark, mist-based entities.
- **The Wilde** — shifting dungeon sectors of the broken ring.
- **The Anchor** — the player hub (phase-1 async; a live instance is a later phase).
- **Illumous** — the light-magic system. Every power set is DPS plus exactly one
  support role: **Tank**, **Healer**, or **Conduit** (restores team Radiance,
  buffs/debuffs, crowd control). PvP triangle: Tank > Conduit > Healer > Tank.

## Factions

- **Covenant of the Spark** — tech-priests of the contained light
- **Thorn Pact** — aether-touched mystics, half flesh, half prismatic crystal
- **Free Drifters** — scavenger crews; the player faction, with four classes:
  **Bulwark** (Tank), **Mender** (Healer), **Shackler** (Conduit/CC), **Reaver** (DPS)

## Contents

| Folder | What it holds |
| --- | --- |
| `assets/` | All generated art and its generation metadata — 130 images (129 generated .webp + a 4K wallpaper): hero/Drifter, the Mist (v1 + smokier v2), Citizens (Warden, Chorus, Wisp), the three factions, the world, the bestiary (Gloomfiend, Murkmaw, Eclipsed Sovereign), Style Lab variants (3D / anime / ink / pixel), the Prismatic Ink + blend sets, power-set art, and gameplay and isometric mockups. Also `class-kits.md` — full weapons and power lists for the four Drifter classes. |
| `board/project-board/` | The LUMITAS project board (single Space holding Overview, factions, Free Drifters, Citizens, Bestiary, Crew, Roadmap, and the Style Lab) — `index.html` plus its bundled `assets/`. |
| `board/anchor-hub/` | The Anchor hub board — `index.html` plus its `assets/` (prismatic hub art). |
| `docs/PROJECT-GOAL.md` | The project goal record: cast, classes, art direction, and state. |

Art direction: **Prismatic Ink** leads (manga ink linework + anime cel-shading);
**Prismatic Noir** is codified as the official launch look.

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

# LUMITAS — Provisional Design System & Render Index

**Status: TEMPORARY LOCK — set by JT on Dec 13, 2026 (voice call).** This is the
working design system until JT revisits it. It mirrors the "Render Inspirations"
tab of the LUMITAS Project Tracker Space and the Visual Direction Guide in the
Obsidian World Bible vault — per JT's standing rule (Dec 13, 2026), anything
added to the Space is also added to this repo.

Source renders were generated Dec 13, 2026 and approved by JT in full
("I love every bit of that"). They are environment + ability-VFX studies only —
**no characters** (standing ruling: no character image generation until JT says
so; all proper names remain placeholders pending JT's naming pass).

## Rendering style — "Prism Cel" (name adopted by JT, Dec 13, 2026)

Performance-first (PvP). The explorations (R07–R17) are LAYERS with assigned
jobs inside Prism Cel, not competing styles: kaleidoscope = the pattern motif,
stained glass = Covenant architecture/surfaces, ink line work = UI/maps only.

**JT's rulings on the blend tests (Dec 13, 2026, voice call):**
- R26–R28 (the blend tests) feel OFF — not adopted. R01–R06 remain the best set.
- **R01 preferred WITHOUT the rainbow** — the rainbow floor strip / rainbow wash
  is too much. Prismatic colour stays restrained; white-gold light dominates.
  (The blend renders leaned hard into rainbow + bright anime wash — that's the
  "off" feeling.)
- **Stained glass (from R07): APPROVED as a place-based layer** — some places
  have stained glass; it is not everywhere.
- **Mist corruption = BLACK INK (from R09 Ink Duel)** — inky black corruption
  tendrils/stains. Approved.
- **R08's glitch direction: REJECTED** — reads as cybernetic sci-fi, wrong
  world. No glitch/digital effects anywhere.
- **R10 (The Reclaiming): REJECTED outright** — JT disliked everything about it.
- **R09 (Ink Duel) is THE power-system look reference (JT, Dec 13, 2026):**
  every power — sword, arrows, any weapon, or pure magic, light side or dark
  side — looks like R09's clash: fluid light with sparks coming off it, almost
  liquid but made of light. Core colour is **white-yellow-gold**; a class gets
  only small accent splashes of its own colour for flair, never a rainbow wash.
  The Mist side carries the black-ink corruption in/around the same fluid
  light.
- **Correction (JT, Dec 13, 2026, on the R29–R40 swarm): MAINLY light, a
  LITTLE water-like fluidity.** Several swarm renders read too WATERY —
  droplets, dripping, splashing, molten pours are too much. The substance is
  LIGHT: white-hot incandescent core, bloom/glow halo, radiating rays,
  crackling energy edges, sparks as sharp shards and streaks. Keep a little
  fluid grace in the motion — ribbons and streams of light that flow and curl
  like water — but light leads, water only flavours the movement. **JT's ratio:
  70% light / 30% water.**

- Stylised cel-shaded look in Unity URP; flat, clean surfaces; low overdraw.
- **Lighting is the hero.** Storytelling is done by light, not texture detail.
- Baked / mixed lighting for the base scene. Emissive materials do the glow.
  Dynamic lights are spent ONLY where a player ability is firing.
- Prism rainbow on floors = emissive texture / light cookie, NOT real refraction.
- Mist = fake fog planes / cheap fog shader, NOT true volumetrics.
- Ability telegraphs live on the ground as emissive decals/rings — readable at
  high frame rates with zero extra dynamic lights.
- Frame rate outranks beauty wherever they fight.

## Light language — the core contrast

**Hero light (Drifter / light side) — ADDITIVE, EXPANDING**
- High brightness, warm white-gold core with saturated prismatic colour.
- Sharp, clean, GEOMETRIC shapes (spears, panels, domes, rings).
- Light radiates outward and upward; edges stay crisp.

**Mist light (villain side) — DIMINISHING, DECAYING**
- Low brightness, DESATURATED: variants of grey light — ash grey, slate grey,
  charcoal — bruised violet, and one sickly teal as the only "colour."
- Soft, FRAYED, organic shapes (smoke tendrils, cracked domes, leaking light).
- Light sinks downward, dies at the edges, gets eaten by the Mist.

**Readability rule (PvP-critical):** friend-light vs Mist-light must be
distinguishable by brightness + saturation + edge quality alone, in peripheral
vision, in under a second. Colour is the third signal, never the only one
(colour-blind safety).

## Render index — canonical names

Cite a render by its code or name; these are the permanent references.

| Code | Name | File | What it shows |
|---|---|---|---|
| R01 | Prism Court | `assets/design-renders/R01-prism-court-light-side-arena.webp` | Light-side arena; prism crystals; emissive rainbow floor strip |
| R02 | Mistfall | `assets/design-renders/R02-mistfall-dark-arena.webp` | Dark Mist arena; crystal pylon beams; fake-fog mist |
| R03 | The Clash Line | `assets/design-renders/R03-the-clash-line.webp` | Light-meets-dark battleground; glowing telegraph rings |
| R04 | Radiant Set | `assets/design-renders/R04-radiant-set-hero-light.webp` | Hero light abilities — bright, geometric, expanding |
| R05 | Ashen Set | `assets/design-renders/R05-ashen-set-mist-light.webp` | Mist villain abilities — grey, frayed, diminishing |
| R06 | Split Verdict | `assets/design-renders/R06-split-verdict-comparison.webp` | Side-by-side hero light vs Mist light, same arena |

## Character models (same-call ruling)

- Final hero characters are built in **Blender** (installed on JT's Mac):
  blockout, sculpt, UV, rig there; export to Unity for URP materials.
- CC0 kits (Kenney/Quaternius/KayKit) are greybox stand-ins only.

# LUMITAS — Illumous & the Visual Language
## Workstream 4 — Committee Synthesis (Final Spec)

**Status:** Workstream 4 committee synthesis — for JT review and approval. Not canon until JT approves it.
**Extends:** `docs/DESIGN-SYSTEM-AND-RENDERS.md` — the locked Prism Cel design system (temporary lock, JT, Dec 13, 2026). This spec does not replace that document; it builds the systems the locked doc names but does not detail (telegraphs, Radiance, stance, Drifter corruption, UI, kaleidoscope governance) underneath it.
**Sources synthesised:** Draft 1 (Telegraph Shape Grammar, completed §§0–8), Draft 2 (Radiance & Stance), Draft 3 (Drifter Corruption Ladder), Draft 4 (UI Ink-Line & Kaleidoscope Placement), Cross-Review A (canon consistency), Cross-Review B (implementability & readability).
**Names:** All proper names in this spec (stage names, system names, role names) are placeholders pending JT's naming pass, per the locked doc.
**Precedence:** Where this spec and the locked doc disagree, the locked doc wins. Where this spec and a draft disagree, this spec wins — the Committee Notes (§9) record every deliberate deviation.

### The three ordering principles (applied throughout, in this order)

1. **The locked doc wins.** Prism Cel, the hero/Mist light contrast, the 70% light / 30% water-like fluidity substance rule (no droplets, dripping, splashing, or molten pours; sparks are sharp shards and streaks), stained glass as a place layer only, ink linework as UI/maps only, no glitch/digital anywhere.
2. **The readability rule wins.** Friend vs. Mist — and every other combat-critical fact — must be distinguishable by **brightness + saturation + edge quality alone**, in peripheral vision, in under one second. Hue is a confirming signal, never the carrier, and is unnumbered (this spec adopts the locked phrasing everywhere; "colour third/fourth" counting drift from the drafts is deleted).
3. **Performance wins.** Frame rate outranks beauty. Baked/mixed base lighting, emissive does the glow, **dynamic lights are spent ONLY where a player ability is firing** — no exceptions are granted anywhere in this spec (see §7.1).

### Channel ownership — the one-page law the rest of this spec obeys

Most draft conflicts came from several systems spending the same signal. This table is binding on every section below and on all future drafts:

| Channel / primitive | Sole owner | Meaning |
|---|---|---|
| Ground plane (decals) | §1 Telegraphs | Telegraphs ONLY. Nothing else is ever drawn as a ground ring/zone. |
| Assembled radial mirrored mandala | §6 Kaleidoscope law | Reserved events only (ultimates, Anchor, Chorus, Shattering beats). |
| Loose facets / shards / subdivision | Common vocabulary | Free to all systems; a facet is not a kaleidoscope (see §6.1). |
| Hexagon / circle+petals / diamond+lattice (ground) | §1 Role grammar | Tank / Healer / Conduit respectively. No other system may claim them. |
| Crack / fray / gaps / broken edges | Mist allegiance + Drifter corruption | The same phenomenon at two addresses — the one place the vocabulary *should* rhyme. Nothing else may wear damage costume. |
| Gold hairline on a facet | §4 Retuning | A sealed crack (kintsugi seam) ONLY. |
| Spatial pulse (area oscillation) | §1 Warning state | Danger incoming. Nothing else pulses spatially. |
| Slow rotation on a ground decal | §1 Persistent zones | "Still active." ≤15°/s, telegraphs only. |
| Rotation sense / fill direction on the chest organ | §3 Stance | DPS vs. Support (character-hosted only, never on decals). |
| Point-source pulse rhythm (the core) | §4 Corruption | Heartbeat: stage is carried by rhythm. Not an area oscillation. |
| Sector timer fill (decals) | §1 Timing | Time-to-activation ONLY. |
| Hairline side (inner vs. outer) | §1.7 Allegiance | Friendly vs. hostile, in PvP and vs. non-Mist hostiles. |
| Facet pointing (inward vs. outward) | §1.8 Polarity (+ §1.9 donuts) | Stand-in vs. get-out. Donuts carry the special-case form. |
| Dynamic light | Locked doc | A player ability is firing. Nothing else. |

---

## §1 Telegraph Shape Grammar

### 1.1 Form and rendering

- Telegraphs are **emissive ground decals only**: unlit shaders, depth-test on, depth-write off, **zero dynamic lights at any state, any size, including boss XL**. The activation brightness pop (§1.2) is an emissive value change, never a light.
- **One shared material for all hero telegraphs, one for all Mist telegraphs.** Per-instance variation is passed as shader parameters (MaterialPropertyBlock / decal per-instance properties), never by cloning materials. Geometry is shared: one unit quad (SDF shapes) + one unit ring mesh (donuts/ring ornaments), scaled per instance.
- The shader is an **unlit SDF + facet shader**: shape from a signed-distance function (`_ShapeID`: circle / hexagon / diamond / cone / line / donut), facets computed procedurally from polar coordinates. No telegraph textures, no per-ability artwork.
- **Flat-arena assumption (level-design constraint, in writing):** this grammar is specified for flat or near-flat ground. Arena floors that host telegraphs are flat until a verticality pass exists.

### 1.2 The three states — every telegraph, no exceptions

State is encoded by four simultaneous channels (fill opacity, edge treatment, motion, facet subdivision), all keyed off one shader value (`_State` 0/1/2) so a state can never half-change.

| State | Fill | Edge | Motion | Facets |
|---|---|---|---|---|
| **WARNING** | 15–25% opacity (role-adjusted, §1.4), hollow centre | Thin (size-class table, §1.3), crisp, **spatial pulse** — the one system-wide owner of pulsing | Sector timer fills (§1.3). Edge sits at **true radius from frame one** — no contraction (contraction is Mist motion language, and a shrinking edge falsely reads as a shrinking hitbox; Draft 1's 110%→100% contraction is **cut**) | Outline + unfilled sectors |
| **ACTIVE** | 55–75% opacity (role-adjusted), white-gold core; **single-frame snap** + 0.1 s emissive pop (1.0 → 1.6 → 1.0) | Thick, crisp, static or expanding ≤0.2 m/s. Double-line: outer role shape + inner white-gold hairline (the hairline's *side* is the allegiance channel, §1.7) | One outward ripple on activation (0.3 s), then steady. **No pulsing on Active, ever** | Fully subdivided, all role facets lit |
| **FADING** | Drops to 0 over 0.4–0.6 s; **saturation drains before opacity** | Edge **thins uniformly** (to 0.04 m) — Draft 1's dashed-edge treatment is **cut**: dashes/gaps belong to the Mist/corruption damage channel (§9, B-09) | Facets extinguish one sector at a time, clockwise | Collapse inward, reverse of activation |

Hard rules: no Warning shorter than 0.4 s or longer than 4.0 s without a JT-approved per-encounter boss exception. Fading is non-interactive and must never be confusable with Warning (Warning = saturation present + pulsing edge; Fading = saturation gone + thinning edge). Fading always renders **below** every Warning and Active telegraph.

### 1.3 Timing, sizes, layering

- **Timing = the sector timer, one channel only.** The facet ring inside the Warning outline fills sector-by-sector, clockwise from north; full = activation. **Sector count is fixed at 8 for all telegraphs** (Draft 1's 8-or-12-by-duration variation is cut — the same fraction must always mean the same fraction, and 12 is reserved to the chest organ, §2). Shader param `_TimerFill` 0–1. No hue ramping for urgency, ever.
- **Shape = intent:** circle/ring = radial area; cone/fan = directional from caster; line/rectangle = path; donut = §1.9; multi-circle cluster = compound/chaining. No other ground primitives in v1. Hero telegraphs are *always* clean geometric primitives; freeform splats are Mist-only (§1.6).
- **Sizes (metres, world space; decals do not scale with camera):** S Personal 1.5–2.5 radius · M Standard 3–5 radius, cones 6–8 long, lines 8–10 × 2 · L Major 6–9 radius, cones 10–12, lines 12–15 × 3 · XL Arena 10+, scripted/JT-approved only. Minimum line/cone width 1.0 m at the narrow end (narrower skillshots use a 1 m telegraph with a brighter centre spine marking the true hitbox). Player capsule ≈0.8 m radius / 1.8 m tall; an S telegraph must visibly contain 2–3 characters. Edge thickness: S 0.08/0.12 m (Warning/Active), M 0.10/0.15, L/XL 0.12/0.20 — capped, never scaled beyond XL. Telegraph centres snap to 0.25 m in editor tooling.
- **Layering (the order is the contract; queue numbers are one implementation):** Friendly-Warning (3000) < Friendly-Active (3010) < Mist-Warning (3020) < Mist-Active (3030); Fading below all; within a band, later-cast on top; boss above non-boss at equal state. Hero-on-hero overlap adds brightness; Mist-on-anything darkens — **except** the pool rule in §1.6. If URP Decal Projectors are used, these bands must be mapped onto projector sorting/rendering layers and that mapping written into the build notes.
- **Permitted decal motion only:** sector fill/collapse, ripple-out once, slow rotation ≤15°/s for *persistent* zones only (one-shots never rotate), ribbon spill for persistent zones only (2–4 thin streams curling outward ≤1.5 m, cosmetic, never the hitbox, off at Low). Forbidden: scrolling noise, ground droplets/splashes, Active-state pulsing, screen-space distortion.

### 1.4 Role grammar — role owns ground geometry

| | **Tank — Faceted Shield** | **Healer — Bloom** | **Conduit — Lattice** |
|---|---|---|---|
| Radial primitive | **Hexagon** (no smooth curve anywhere) | **True circle** + petal ring on persistent zones | **Diamond** (square at 45°) |
| Cone | Hexagonal sector, 90°, flat chord end | Soft fan, 60°, true arc end | Narrow fan, 45°, diamond tip marker |
| Line | Rectangle, 45° chamfered ends | Capsule, semicircular ends | Default reference line + **node diamonds** (0.4 m) at start, end, every 3 m |
| Facet subdivision | 6-fold blocky wedges | 8-fold lens/petal facets | 4-fold lattice (grid-of-diamonds tiling — Conduit's facet form) |
| Edge | Thickest (×1.25), double-wall on Active (inner hexagon inset 0.12 m) | Thinnest (×0.85) + crisp parallel glow line 0.1 m outside (a second crisp line, not a blur) | Medium (×1.0), **node-bridged**: the edge runs continuous *through* corner nodes — nodes sit ON an unbroken edge ("segmented/gapped" is cut; gaps are damage language) |
| Fill | Warning 15% / Active 55% — the border is the read | Warning 25% / Active 75% — centre brightest, feels safe to stand in | Active 50% — dimmest interior, brightest edges/nodes/links; power lives in the pathways |
| Accent placement | Corner caps only (≤10% area) | Rim ring + petal tips only (≤10%) | Nodes and links only (≤10%, highest accent brightness) |
| Signature animation | Facets lock in alternating wedges (1-3-5, then 2-4-6 at +0.05 s) — a two-step *settle*, no flicker | Facets fill centre-out over 0.2 s — opening, not impact | Facets light sequentially along conduction direction over 0.15 s; direction of travel = direction of effect. No other role animates fill directionally |
| Persistent extras | — | Upward ribbon streams from the rim to ~1 m (only vertical telegraph component; off at Low; decal alone must still read fully). Burst heal: one cosmetic ripple travels 1 m past the edge — standardised so players learn to ignore its extent | Tether: conduction pulses travel the line at 4 m/s, 2 m spacing; pulses stop 0.2 s before a break. Chain: next hop appears at 50% edge opacity with a dashed link (dashed = predicted hop — the one sanctioned dash, on a *link*, never on an edge) |

Role-specific intent marks: **Tank taunt** = hexagon + inward-pointing chevrons on each edge (the chevrons carry "pull in" alone — the counter-clockwise timer claim is **cut**; counter-clockwise belongs to §3). **Tank block zone** = half-hexagon + back wall, open side facing the Tank. **Tank charge** = chamfered rectangle + 3 transverse bars lighting sequentially toward the target. **Healer cleanse** = circle whose facets invert to outline-only sequentially while the sector timer still fills monotonically clockwise (fill-then-drain is cut — the timer never runs backwards). **Conduit transfer** = paired filled-node (source) / hollow-node (destination) diamonds joined by a link.

**Links:** Conduit alone may draw a ground link between two telegraphs. Healer chain heals show a bloom cluster of circles **without** connecting links (proximity implies the chain).

**Stance does NOT appear on telegraphs.** Draft 1's per-role stance variants (hexagon rotation, sharpened petals, elongated diamonds) are **cut in full** — see §3. Telegraphs encode role + intent + timing + allegiance + polarity, and nothing else; the ground plane is full.

**Accent hue:** one accent hue **per Power Set** (from the locked colour-blind-safe palette, §5.5), with ability-specific *placement* per the table above. Draft 1's per-ability hue is cut (it breaks every hue budget in a multi-caster fight).

**Peripheral-vision summary (acceptance-tested in §8):** Tank = hexagon / wedges / border. Healer = circle+petals / centre. Conduit = diamond / lattice / pathways. A desaturated, blurred view must still sort them.

### 1.5 Power Set inheritance

Roles own grammar; the 12 Power Sets inherit their role's primitive family and may vary accent hue (their one set hue), facet ornament *inside* the subdivision, and ribbon behaviour — never the primitive, the edge treatment, or the state language. A set that needs a new primitive proposes a new §1.3 entry; it does not ship a one-off.

### 1.6 Mist telegraphs — systematic inversion

Mist telegraphs start from the same primitive (intent still reads), then invert hero grammar on every channel:

| Channel | Hero | Mist |
|---|---|---|
| Brightness | White-gold core, emissive 1.0–1.6 | No white anywhere; peak = mid-grey slate, emissive 0.3–0.5; pools *darken* (multiply) |
| Saturation | Saturated accent splash ≤10% | Desaturated throughout: ash, slate, charcoal; bruised violet / sickly teal only as large dull washes (≥25% area, low value), never bright accents |
| Edge | Crisp, constant thickness | Frayed: noise-eroded alpha, thickness varies 0.05–0.25 m, gaps where the outline dies |
| Shape | Clean primitive | Deformed primitive, **inward only** (§1.10) |
| Motion | Expands out/up; ripple-out on activation | Contracts/sinks/decays; activation = **collapse-in** toward 1–3 ink cores over 0.2 s. Never a brightness pop, never the 1.6× flash, at any state, for any reason |
| Interior | Mirrored facet subdivision | **Cracks, not facets:** 2–4 irregular dark lines radiating from the ink cores, non-mirrored, terminating mid-fill. Cracks carry no timer/state information and are never animated in a way that could be mistaken for the sector timer |
| Fill | Even gradient, bright centre/border | Mottled, patchy; darkest at 1–3 **ink cores**, always off-axis (never on the geometric centre), fill still covering the full primitive (§1.10) |
| Verticality | Radiates out/up | Sinks. No upward component of any kind |

**Mist states:** same timing contract as §1.2 (0.4–4.0 s Warning bounds included). **Warning:** deformed primitive at 10–20% darkening; frayed and gapped from the first frame; **tendril advance is the timer** — 2–5 tendrils creep inward unevenly, the lead tendril reaching the centre exactly at activation (shader param `_TendrilAdvance`). **Active:** single-frame snap expressed as collapse-in; darkening reaches its authored floor; edge stops creeping, twitches once as tendrils lock, holds. **Fading:** thins and starves over 0.4–0.6 s — darkening falls, edge gaps widen until the outline is more gap than line, ink cores shrink last. Discriminator vs. Warning: Warning creeps inward and thickens; Fading thins and breaks up.

**Sizes and priority:** identical size classes to hero (§1.3). **Pool rule:** a Mist pool's multiply darkening pass renders *beneath* any Active hero telegraph overlapping it, while the pool's own edge and cracks render in the Mist band above. The ground darkens; the hero light on top of it does not. "Mist eats light, but does not eat information." Pool darkening and pool edge/fill are therefore **separate shader passes** in the Mist material, and this overlap case is prototype #1 (§7.4).

**No role silhouettes for enemies.** Mist creatures and Mist-touched enemies use §1.3 primitives for intent with no hexagon/petal/lattice. Role shapes are player information. **Bosses** use the same primitives and state rules; a boss earns exceptions only via XL class and JT-approved Warning durations, per encounter. There is no separate boss shape language in v1. **Non-Mist hostiles** (e.g. uncorrupted Covenant-type enemies) cast clean hero grammar — they are light-users — and are distinguished from friendlies by the allegiance channel (§1.7), never by dressing them in Mist grammar.

### 1.7 Allegiance channel (PvP and non-Mist hostiles) — NEW, binding

Enemy Drifters cast clean hero light; a Stage 4 ally reads more Mist-like than an uncorrupted enemy reads hostile. Brightness, saturation, and edge quality are already spent on friend-vs-Mist, so allegiance gets its own orthogonal channel:

> **The hairline side.** Every Active telegraph carries the double-line edge (§1.2). **Friendly: the hairline sits INSIDE the main edge** (the §1.2 default). **Hostile: the hairline sits OUTSIDE the main edge.** In Warning, the same rule applies to the thin edge's companion line. The channel is static geometry — it survives greyscale, blur, peripheral vision, and reduced-motion settings, and it works identically on hero grammar and Mist grammar (a hostile Mist telegraph: frayed main edge, hairline outside it).

Corollaries:
- Allegiance is a property of the *effect's relationship to the viewer*, rendered per-client: your team's telegraphs always show inner hairlines on your screen; opponents' always show outer.
- **Corrupted allies keep inner hairlines at every corruption stage.** Corruption (§4) never touches allegiance. The playtest confusion case — uncorrupted enemy Drifter vs. Stage 4 ally Drifter in the same frame — is an acceptance test (§8.3), not a hope.
- Enemy *players* show Radiance and corruption in-world at the same fidelity as allies (the chest organ, §2/§4, is world-visible to all). Whether PvP adds a Mistworn nameplate glyph at Stage 4 is JT's call (Open Question 4); the spec does not depend on it.

### 1.8 Polarity channel (stand-in vs. get-out) — NEW, binding

Shape family says what kind of space a telegraph is; polarity says whether *you* should be in it. For all non-donut friendly telegraphs: **facet wedges point outward = beneficial to stand in; facet wedges point inward = harmful, get out.** The Mist inverse is already implied by collapse-in motion and inward tendril advance. Polarity is redundant with nothing and carried by no other channel; a friendly damage zone and a friendly protective zone of the same role must be sortable by facet pointing alone, desaturated and blurred (§8).

### 1.9 Donuts — the strictest rules in this section

A donut is a ring whose centre is treated differently from its band. Exactly two polarities exist:

| Polarity | Meaning | Marking |
|---|---|---|
| **Standard** | Band is active/dangerous; **hole is safe** | Facets in the band point **outward** (away from the safe hole). The hole is **completely empty** — no fill, no facets, no ornament. Empty = safe is the first lesson the donut teaches; nothing may contradict it |
| **Inverse** | **Hole is active/dangerous**; band is safe | Facets in the band point **inward** (toward the dangerous hole). The hole is **filled** with the casting role's standard fill and carries its own sector timer. A filled hole is never safe |

Facet direction is the polarity channel: mandatory, redundant with hole fill, readable desaturated and blurred. If facet direction and hole fill ever disagree in a build, that is a shipping bug. In code this is enforced structurally: `_DonutPolarity` (0/1) flips facet direction and hole fill together in one parameter.

Geometry: band width min 1.5 m, max 40% of outer radius. Hole radius min 1.5 m (must hold 2–3 characters). Size class is measured by outer radius; **donuts below M class are forbidden**. Role forms: Tank = hexagonal ring (hexagonal outer edge *and* hole); Healer = true ring, petal ring on the **outer edge only** (petals in the hole would read as fill); Conduit = diamond ring, node diamonds permitted on the band's corners, never in the hole. **Both edges** of the band carry the full §1.2 state treatment — the hole-side edge is a real edge, drawn at full weight; it is the line the player stands next to.

Mist donuts: §1.6 applies, plus — the hole-side edge deforms least (radius variation ≤±10%, half budget; the line a player shelters behind must be trustworthy), and ink cores follow polarity: standard donut → cores in the band, hole empty of cores; inverse donut → cores in the hole, never in the safe band.

Stacking: two donuts may not overlap such that one donut's hole intersects another's band, except as a JT-approved XL boss mechanic. Editor tooling flags donut-on-donut overlap as an authoring error.

**Frequency (spec-settled default):** donuts — inverse donuts especially — are a boss-and-elite signature. Ordinary abilities and Mist creatures may use standard donuts; inverse donuts are reserved to bosses/elites unless JT rules otherwise. Spending the hardest read in the system on trash mobs trains players to ignore it.

### 1.10 The Hitbox Rule — BINDING (adopted from completed Draft 1 §5.5)

> **A Mist telegraph's hitbox is always the clean underlying primitive — the undeformed circle, cone, line, or donut it was authored from. The deformed silhouette is cosmetic only. Deformation may only erode inward; it may never extend beyond the primitive's boundary.**

- Noise erosion subtracts, never adds: the visible edge wanders between 100% and 80% of true radius (`_DeformAmount` 0–0.2; hero materials pin it to 0). The "±20%" language in Draft 1 §5.1 is superseded by this reading — it is a depth budget, not a swing around the boundary.
- Tendril spikes are visual texture *inside* the area (they advance across the fill during Warning, §1.6); they never extend the outline outward. Anything visible outside the clean primitive's boundary is a spec violation.
- Edge gaps do not open the hitbox: the effect is continuous where the line is not, and the fill's darkening — however patchy — must cover the full primitive.
- Player-facing corollary: outside the clean primitive, you are safe and the visuals will never say otherwise; inside it, you are in the effect even where erosion makes the ground look clear at your feet. Maximum "looks safe vs. is safe" distance inside a Mist telegraph is 20% of its radius, shrinking to zero at the boundary.
- **This rule binds corrupted-Drifter telegraphs at every corruption stage.** A Drifter's ground telegraphs keep clean hero/Mist-allegiance geometry and true hitboxes no matter how corrupted the caster looks. Corruption is expressed on the character, the ability's travel VFX, and its impact — **never on the ground truth.** Draft 3's Stage 3 "decayed-looking Mist telegraphs" and Stage 3 hero-telegraph ramp-in are **cut**; Draft 3's own open question on telegraph honesty is closed by this rule: telegraphs are pristine-allegiance grammar, always (§1.6 / §1.4 by effect allegiance — a Mist *effect* uses Mist grammar, a hero *effect* uses hero grammar, at every stage; stage modulates body and in-flight/impact VFX only).

### 1.11 Telegraph shader parameter contract (consolidated)

`_ShapeID` (int) · `_State` (0/1/2) · `_TimerFill` (0–1, hero) · `_TendrilAdvance` (0–1, Mist) · `_FacetCount` (6 Tank / 8 Healer / 4-lattice Conduit / 8 sector timer) · `_FillOpacity`, `_EdgeWidth` · `_AccentColor` (set hue; Mist ignores) · `_DonutPolarity` (0/1) · `_Allegiance` (0 friendly / 1 hostile — drives hairline side) · `_Polarity` (facet pointing) · `_DeformAmount` (0–0.2, Mist only) · `_NoiseSeed` (per-instance; same seed = same corruption pattern, so repeated boss telegraphs are learnable) · `_InkCorePos[3]`, `_InkCoreCount`. Animation is parameter updates on state changes and timer ticks — no animators, no timelines, no per-frame CPU cost beyond setting floats.

---

## §2 Radiance Resource Visuals — The Merged Chest Organ

### 2.0 One organ, two channels — BINDING

Draft 2's Reservoir Sigil and Draft 3's heart-core are **the same organ**, and this spec merges them:

> **The heart-core, centre chest, never obscured by armour, cloaks, or ability VFX (§2.6 guarantees the read). It is the Drifter's identity and the main Radiance gauge. Back-mounting and focus/weapon-mounting are cut; Draft 2's per-set placement question is closed: chest, all 12 Power Sets, no exceptions.**

The organ carries two variables on **separate sub-channels of the same 12 facets**, so they can never desync or be confused:

- **Fill channel = Radiance (§2).** How many facets are lit, and how brightly.
- **Integrity channel = Corruption (§4).** Whether those facets are whole, hairlined, ink-veined, or dead.

A facet can be lit-and-cracked; both reads survive simultaneously. The two corner cases are specified, not left to collision: a **Stage 0 core at Empty** = 12 whole, dark, ink-outlined facets (geometry present, light absent — it reads as an *unlit facet gauge*, never as stained glass; stained glass is a place layer and the word is forbidden for this organ). A **Stage 3 core at Full** = 12 lit facets, wide cracks, ink in most cracks, one or two facets dark-dead despite Full — Radiance says "spender ready," integrity says "at a cost," and §8 tests that both read in under a second.

**The organ is a facet gauge, NOT a mandala.** Its 12 facets are arranged as the core's facet block: a **non-mirrored, incomplete arrangement** (the ring does not close — there is a permanent gap at the base) with prismatic accent placement that deliberately breaks symmetry by one or two facets. It never assembles into radial mirrored symmetry in any idle state (§6.1 defines the line). Facet count is **12, fixed, all sets** — Draft 2's per-set 6-or-12 option is cut; quantisation is only learnable if the count is stable (12 facets = 8.3% steps; teammates can count charge).

**Carriers, in priority order:** (1) the chest organ; (2) **the Flow** — ribbon/stream light through the character's effect language (§2.1); (3) the HUD vessel (§5.3). **The Ground Halo is REMOVED as a carrier** (§9, Blocker 3): the ground plane belongs to telegraphs (§1). The one ground remnant permitted is an *event echo*, not a carrier: on Full-entry and on a spend, facet **stubs** (short, unbroken, non-closed marks — never a ring, never at telegraph radius) flash for ≤1 s *inside the character's capsule footprint* (<1 m, a band telegraphs never use) and are gone. At Empty there is no ground element of any kind; Draft 2's "broken ring of dashes" is cut (broken = damage language, and a broken ring reads as a donut).

**One parameter block drives everything:** `radiance01`, `overcharge01`, `stanceBlend` (0 DPS / 1 Support), `dimFactor`, `fillFacetIndex` — shared across the organ material, the ribbon system, and the HUD vessel, so states can never desync. Gameplay tracks floats; the *display* quantises to facets. All Radiance visuals are functions of `radiance01` + `isOvercharged` / `isSpending` / `justSpent`.

**Radiance-local motion law:** within the Radiance system, charge changes never fade — they snap, cascade, expand, or collapse. (Scoped deliberately: telegraph *endings* and UI dismissals may fade, §1.2/§5, and fading always means *ending*, never *changing*. Draft 2's cross-system "hero light never fades" claim is cut to this scoped form.)

### 2.1 The five Radiance states (on the merged organ)

**EMPTY (0%).** Facets present as geometry only: dark, matte, ink-outlined, no emissive. Flow: no ribbons; ambient idle at minimum, desaturated toward the set's base tone but **never into Mist greys** — empty hero light dims, it does not decay; brightness drops, edges stay crisp (dim-but-sharp = empty friend; dim-and-frayed = Mist). Emissive floor 0.15× of Full. The set's prismatic accent is fully absent — accents are earned by charge. No dynamic light.

**BUILDING (1–99%).** Facets ignite in sequence (fill pattern is a stance tell — §3). Each lit facet holds steady white-gold. The currently-filling facet uses a **brightness swell-and-hold**, not a pulse (spatial pulse belongs to §1 Warning; heartbeat rhythm belongs to §4). Each facet ignition fires a tiny sharp shard-spark tick (3–5 shards, <0.2 s) at the organ — pairs with the audio tick; either channel alone confirms a facet gained. Flow: ribbons stream **inward and upward** toward the organ; ribbon count/speed scale with the *rate* of gain, not the amount (a gain surge reads as a surge; passive regen is a slow sparse drift). Accents appear only on the most recently lit facet and on surge ribbons: none below 25%, sparse 25–75%, present-but-restrained above 75% — always splashes, never a wash.

**FULL (100%, not overcharged).** Entry — **the Full flare** (renamed from Draft 2's "bloom"; "Bloom" belongs to the Healer grammar and to nothing else in this spec): a single expanding geometric ring-pulse from the organ to ~3 m and dissolving, plus a facet-shard expansion — the organ's facets briefly throw outward into a larger **non-assembled** ghost arrangement (1.5× scale, additive, fades over 0.6 s; shards expanding is facet vocabulary, not a mandala — §6). **No dynamic light** (§9, Blocker 4): the flare is emissive/bloom-pass only. Steady state: all 12 facets lit and steady (no pulsing — pulsing means *changing*; Full is stable), emissive 1.0× reference. "Loaded and waiting" is carried by a **travelling brightness wave** circulating the facet block (the HUD §3-of-Draft-2 deviation, adopted for the organ too: a wave reads as held breath without spending physical rotation, which belongs to §3's stance sense and §1's ground rotation). Flow: ribbons shift to slow **orbital circulation** — light held in orbit. Full holds this treatment indefinitely with no escalation; escalation is Overcharge's job, so the two states never blur.

**OVERCHARGE (>100%, up to a set-specific cap — 150% is a draft assumption for systems design, Open Question 2).** Excess of the same substance, never a different power: facets over-fill in a second pass — a **nested inner facet set** (same count, 0.5× scale, nested in the organ's centre; "over-mandala" is cut — nested facets, not a nested mandala, §6) fills facet-by-facet for the overcharge portion. Strain cues: facet edges shed occasional sharp shard-sparks that detach and streak outward (1–2/s, random facets — light leaking under pressure; the substance cracks, it doesn't spill); a **halo crown** of small floating triangular shards orbits the organ with *slow orbital instability* (uneven orbit speed/radius — Draft 2's high-frequency positional jitter is **cut**: at gameplay distance, jitter + flicker *is* the glitch read, and glitch is banned everywhere, not just in UI); emissive pushes to 1.4×, facet centres warm toward pure white; accents increase but stay splashes on the inner facets. The travelling brightness wave speeds up proportionally to overcharge amount. Flow: orbital ribbons speed up and tighten; occasional ribbons snap outward into a short straight streak and dissolve (pressure vents). **No standing dynamic light** — cut in full (§9, Blocker 4); emissive, crown, wave speed, and the inner facet set are four channels already. If overcharge decays (mechanics TBD, Open Question 2), inner facets extinguish in reverse order with shards that **streak downward-and-out and dissolve** (Draft 2's "shard-fall" reworded — nothing drops like liquid).

**SPENT (event + ~1.5 s aftermath, "the Dim").** The spend itself is owned by the ability's VFX; the Radiance system owns the drain read. Organ: facets extinguish in a rapid cascade opposite their fill direction, ~0.25 s total, **hard snap per facet** (hero light switches; Mist light rots — load-bearing for the readability rule). Flow: all ribbons converge into the ability's origin point in one inward rush (≤0.2 s). Aftermath: the character runs *dimmer than Empty baseline* — emissive floor ~0.05×, accents fully absent, for up to 1.5 s. Draft 2's "cooling hairlines" on facets are **cut**: the gold hairline belongs to §4's sealed cracks; the Dim is carried by emissive floor + accent absence alone. Partial spends cascade only down to remaining charge, Dim depth scales with fraction spent (full Dim only on ≥80% spends), and the filling facet's swell resumes immediately on the new top facet. **Interrupt/failed cast:** no cascade — a single hard **snap-off-and-relight** of the top facet (one cycle only; Draft 2's two-cycle flicker/"stutter" is cut — flicker is glitch-adjacent and the word "stutter" survives only in §4, where it names a heartbeat rhythm).

### 2.2 Transition summary

| Transition | Treatment | Duration |
|---|---|---|
| Empty → Building | First facet ignites + shard tick; ribbons begin inward drift | Instant per facet |
| Building → Full | Ring-pulse + facet-shard expansion (the Full flare) | 0.6 s |
| Full → Overcharge | Inner facet set's first facet ignites; wave accelerates; crown shards spawn | 0.3 s ramp |
| Any → Spent | Reverse cascade + ribbon convergence, then the Dim | 0.25 s + ≤1.5 s Dim |
| Overcharge → Full (decay, if mechanics allow) | Inner facets extinguish in reverse, shards streak down-and-out | ~0.15 s per facet |

Global: no Radiance visual uses droplets, drips, splashes, or liquid particle behaviour — fluidity is ribbon/stream flow only. Prismatic colour is accents only, subordinate to the white-gold core, and is the **first** thing removed by LOD/distance scaling.

---

## §3 Stance-Swap Visuals (DPS ↔ Support)

### 3.0 The ownership rule — BINDING

> **Role owns ground-telegraph geometry (§1.4). Stance owns NO geometry.** Stance may not claim the hexagon, the circle/petals, the diamond/lattice, or any other shape primitive, on any surface. Draft 2's geometry-family axis (DPS = triangles/chevrons/spearheads; Support = arcs/petals/hexagons) is **cut in full**, and Draft 1's per-role telegraph stance variants are cut with it (§1.4).

Stance is a consistent transformation of the character's *light behaviour*, readable in under a second, in peripheral vision, without colour, across all 12 Power Sets, carried by exactly three channels — all three always agree:

| Channel | DPS | Support |
|---|---|---|
| **Motion direction** (the Flow) | **Outward & upward.** Ribbons stream away from the character toward targets/sky; gather-flow spirals up. Light is *projected* | **Inward, then out-low.** Ribbons stream toward the character and spread outward low along the ground toward allies. Light is *radiated/shared* |
| **Fill behaviour** (the organ) | Facets fill **clockwise from top**; spend cascade collapses counter-clockwise | Facets fill **outward from centre**; spend cascade collapses centre-out |
| **Rotation sense** (the organ's travelling brightness wave) | Wave travels **clockwise** | Wave travels **counter-clockwise** |

Fill direction and rotation sense live **only on the chest organ** (character-hosted). On ground decals, clockwise sector fill is §1 timing and counter-clockwise appears nowhere — the two hosts never share a surface, so the codes cannot collide. Tank's taunt is exempt from nothing here: it has no directional timer (§1.4).

**What never changes between stances:** white-gold core, saturation level, edge sharpness, brightness budget (a Support at 20% and a DPS at 20% have the identical *amount* read), the character model/costume/weapon, and the Power Set's own motif. Stance lives entirely in light behaviour, so it flips instantly with no asset swaps. **Stance implies no area:** there is no "support field" ground read — if a Support ability has a ground extent, it is an ability and gets a §1 telegraph (Healer grammar, persistent-zone rules).

**Conduit constraint (binding on Power Set design):** inward-streaming flow is reserved to Support stance. Conduit's set signature is **lateral/through-flow** (light passing through the character side-to-side), so a Conduit never permanently reads as Support. (JT confirmation requested — Open Question 7.)

**Rhythm signature (for muted play):** DPS = sharp, staccato visual rhythm (shard ticks, snap cascades, short discrete events). Support = sustained, wave-like rhythm (brightness waves through ribbons in slow ~0.4 Hz swells; events blend — except the spend cascade, which always snaps; system rule outranks stance rhythm).

**Highest-confusion case, named:** Tank in Support stance (a sheltering character that also projects threat). It is resolved by motion alone — inward/low flow + centre-out fill + counter-clockwise wave — and is a named playtest target (§8).

### 3.1 The swap transition (0.8 s, three phases)

Fast but ceremonial — a beat, not a blink. It feels like a kaleidoscope *turning*: the pattern re-locks into its other configuration; it never dissolves. (A turning pattern is facet vocabulary in motion; no assembled mandala is formed at any point — §6.) If gameplay gives the swap a cast time/cooldown, the phases map onto it; if swap is instant in gameplay, the visual still takes 0.8 s as a cosmetic overlay and never gates input (mechanics: Open Question 3).

- **Phase 1 — HOLD (0–0.2 s).** All ribbons freeze their flow direction and draw slightly inward toward the organ (identical in both directions — the shared neutral moment). The brightness wave halts. **Charge is fully preserved and visible throughout the swap — Radiance amount never changes, flickers, or hides. A swap must never look like a spend or a loss. This is a hard rule.** A thin ring contracts into the organ.
- **Phase 2 — FLIP (0.2–0.5 s).** The buildable version (Draft 2's per-facet 90° 3D tumble is **cut** — its own implementation note proposed an SDF blend, which cannot produce a tumble and would produce a dissolve, i.e. a fade, i.e. Mist behaviour): facets **re-lock in-plane** — each facet scales/rotates within the organ's plane to its stance counterpart orientation, staggered facet-by-facet around the block over 0.3 s, producing a travelling "turn" wave. The lit facets stay lit (same count); the currently-filling facet relocates to the new stance's fill origin. Ribbon flow reverses character: outward/up streams curl and re-emit as inward/low streams (and reverse) — ribbons *turn*, they do not vanish and respawn. A single expanding facet-ring pulse (amplitude ~40% of the Full flare — swap is common, Full is special) marks the moment for nearby observers. **No dynamic light flash** (cut, §9 Blocker 4). During the flip only, prismatic accents flare once per facet as it re-locks — the one sanctioned accent flare in the system, because the swap is a deliberate identity change and the flare makes the travelling wave unmissable peripherally; accents return to restrained levels on settle.
- **Phase 3 — SETTLE (0.5–0.8 s).** New stance idle behaviours ramp in (wave resumes in the new sense, flow reaches new steady speed). The HUD stance glyph (§5.3) flips with the same re-lock animation, timed to the Phase 2 wave so HUD and world agree.

**Persists across the swap:** Radiance amount and state (including Overcharge — crown shards persist but reverse orbit direction during Phase 2; the inner facet set stays nested and lit), the Dim (swap does not clear it), all cooldown visual states, position/momentum (swap VFX are cosmetic, parented, no root motion).

**Observer read:** flow reversal + re-lock wave + accent flare + fill-origin change. Playtest criterion (§8): a spectator watching a muted, greyscale replay calls stance correctly within 1 s of settle; if they can't, the motion channels are strengthened before any colour is added.

**Edge cases:** Swap at Empty is fully supported (unlit facets re-lock as dark geometry; flow still reverses — stance is readable at zero charge, never gated behind Radiance). Swap during a cast: swap VFX queue until the cast's spend cascade completes, then play compressed (0.5 s) — two cascades never interleave. Rapid re-swap: restart from current visual state, no snap back to a canonical pose. Death/respawn: respawn in the loadout-selected stance, organ initialised in that stance's behaviour with no flip animation. Swap readability at distance: beyond ~25 m the flare and re-lock are culled; flow direction and wave sense (emissive, on the organ) carry the read — a swap at 40 m is announced by the *resulting* stance behaviour, not by a distant flare.

---

## §4 The Drifter Corruption Ladder — The Merged Organ's Integrity Channel

### 4.0 Principles

1. **Readability first, hue third** — stage is identified in <1 s, peripherally, by brightness + saturation + edge quality alone (§8 tests this).
2. **The heart-core is the tell.** The merged organ (§2.0) is the single fastest corruption read and is never obscured (§2.6/§7.3 guarantee the mechanism, not just the intention).
3. **Corruption is borrowed, not owned.** Below the Mistworn end-state, every stage visibly retains a living core of hero light. If the white-gold core is gone entirely, that is no longer a Drifter — that is Mistworn (§4.3).
4. **Reversal reads as an action, not a fade** — Retuning (§4.4) has its own grammar.
5. **Performance:** all passive ladder states are shader/emissive/material parameters on the existing rig. No new dynamic lights, ever, for passive state. The three costed exceptions are named in §7.2 — nothing else may claim exception status.
6. **Telegraphs are exempt from corruption** (§1.10): pristine allegiance grammar at every stage. Stage modulates the body, the organ's integrity channel, and ability travel/impact VFX only.

### 4.1 The ladder — five rungs

Corruption is a continuous float (0–100) under the hood; the character displays only five discrete stages. Names are diegetic-first placeholders with plain-English subtitles.

| # | Stage | Subtitle | Band |
|---|---|---|---|
| 0 | **In Tune** | Clean | 0–19 |
| 1 | **Fraying** | First contact | 20–39 |
| 2 | **Ink-Touched** | Marked | 40–59 |
| 3 | **Unravelling** | Deep | 60–79 |
| 4 | **Mistworn-Shadowed** | At the edge | 80–100 |

Stage 4 is the Drifter ceiling. It is *not* the Mistworn state (§4.3). "Fraying" is deliberately shared with the Citizen corruption vocabulary (Fraying → Turned → Unpatterned): Illumous recognises this stage. A Fraying Citizen beside a Fraying Drifter is a named confusion test (§8) — same word, different beings, and the Drifter's lit core is the discriminator.

### 4.2 Stage specifications

**Stage 0 — IN TUNE.** Body: full pipe-smoke wisp body, bright and buoyant; silhouette edges crisp and geometric; light radiates out and up; the figure reads slightly larger than its capsule. Organ: solid white-gold, steady pulse (~resting heartbeat); prismatic accents as **static, restrained facet splashes** identical in discipline to §2 (Draft 3's "cycling the kaleidoscope spectrum" is **cut** — spectrum order + hue-cycling are the rainbow anti-pattern, §6, and accents at the organ obey §2's splash discipline at every stage). No cracks. Ability VFX: hero kit at full spec. Mist-kit abilities (if equipped) cast at *hero* grammar: the Drifter's pattern dominates — Mist abilities emerge geometric and bright, merely tinted slate at the trailing edge. At Stage 0 the Drifter is *using* the Mist, not *of* it. Idle: upright, weightless drift; ribbons rise; breathing is expansion; fidgets snap to facet angles. Others see: the brightest, most saturated figure on the field — the visual anchor. Nameplate: no corruption icon; core pip full white-gold.

**Stage 1 — FRAYING.** Brightness −15%. Extremities fray first (fingertips, ribbon tails, trailing silhouette edge) into short organic wisps; torso and head stay geometric; saturation holds on the torso, thins at the edges. Organ: still white-gold and whole; **one hairline crack**; pulse gains a faint stutter — one skipped beat per cycle (this heartbeat rhythm is the only sanctioned use of the word "stutter" in the spec); prismatic accents skip the cracked facet. Ability VFX: hero abilities unchanged in shape, trailing edges fray for the last ~20% of lifetime. Mist abilities gain a bruised-violet tint at the core; their sparks stay **sharp** (Draft 3's "blunted sparks" are **cut** — sparks are sharp shards at every stage, per the locked substance rule; corruption on sparks is expressed by count, sinking direction, and desaturation). Idle: ribbon tails sink slightly before rising; occasional micro-twitch, a frame late. Others see: "still an ally, slightly dimmer, edges going." Nameplate: core pip with a hairline (thin dark slash — recorded as a **crack mark**; "tick" is reserved to UI bar quartiles, §5). No audio cue yet — this stage is meant to be easy to slip into and out of.

**Stage 2 — INK-TOUCHED.** Brightness −30%. **Black ink appears** (the approved R09 Ink Duel look): thin ink tendrils stain the lower ribbons and forearms, following the smoke flow — ink moves like smoke through water, never dripping (§6 forbidden-words law applies to this whole spec: *pool, drip, splash, pour, spill* are banned as motion descriptions). Ink coverage is asymmetric, load-bearing-side dominant (the hand that casts Mist most). Upper body and head remain luminous. Organ: crack network spreads (3–5 hairlines); **ink veins thread two of the cracks** — black lines inside the gold; pulse visibly irregular; prismatic accents desaturate to ~half near the cracks (facets **desaturate first**; violet appears only where a facet has fully turned — Draft 3's "violet substituting for blue/green facets" is reworded to this, so no mid-corruption Drifter advertises a blue-green-violet spread). Ability VFX: the grammar splits by kit — hero abilities still additive/geometric at origin but decay at the edges (brightness falls off, edges fray, lifetime reads ~10% shorter, visual only); Mist abilities cast in full Mist grammar but retain a **white-gold ignition flash on the first frame** — the Drifter's signature: the pattern lighting the Mist, briefly. (Travel/impact VFX only — telegraphs follow §1.10.) Idle: slight hunch; ribbons sink and dissipate low at rest; inhale swell smaller, exhale longer; ink "breathing" — arm tendrils extend on exhale, retract on inhale. Others see: bright head and chest over a darkening, ink-stained lower body — "hybrid; watch their Mist kit." Nameplate: core pip half gold / half dark with crack marks. Own client: a soft UI tick sound on entering this stage.

**Stage 3 — UNRAVELLING.** Brightness −50%. Saturation collapses across most of the body — ash, slate, charcoal dominate; prismatic colour survives only in a tight radius around the organ and in the eyes. Fraying consumes the full silhouette except the chest facet block. Ink tendrils reach the shoulders and cross the back; where ink crosses a ribbon, the ribbon moves *wrong* — against the smoke flow, slowly. Organ: **gutters** — pulse amplitude varies beat to beat, occasionally dipping to ~40% before recovering; cracks wide enough to read at gameplay distance; ink fills most cracks; one or two facets **fully black** (dead facets, emitting nothing). Critically, **the core still ignites prismatic on the beat** — the pattern is losing, not lost. Ability VFX: hero abilities ignite dimmer (travel VFX only; the readable cast moment and all telegraphs are unaffected, §1.10), geometry correct but edges fray from birth; Mist abilities at full visual power — denser, wider, longer-lived than a Stage 0 cast, fully frayed, no ignition flash. (Draft 3's ash motes are **cut**: no soft particles anywhere in this spec; sinking is expressed by shard direction and ribbon behaviour.) Idle: pronounced hunch; head hangs between beats, lifts on the core pulse; idle ribbons mostly sink; periodic **shudder** — the whole silhouette frays hard for ~0.4 s, then re-knits from the core outward. The shudder is this stage's peripheral-vision signature. Others see: a dark figure with a guttering light in its chest — "the Mist one." Nameplate: core pip dark with a gold centre dot, crack marks full. Own client only: a low detuned chime on entry + a subtle desaturation pulse on screen edges (never on other players' screens).

**Stage 4 — MISTWORN-SHADOWED.** Brightness ~35% of baseline. Silhouette mostly ink and ash — a ragged black-tendril mantle over shoulders and arms, closely echoing Mistworn silhouettes at distance. Deliberate and dangerous-feeling; the differentiators in §4.3 are what keep it honest. The Drifter's ink is smoke-slow and translucent at the edges, still obeying 70/30. Prismatic colour exists only inside the organ and as a thin rim on the core's chest facet. Organ: small, dense, **fighting** — rapid hard pulse; mostly ink-black facets with a **white-gold core-point that never goes out** and flares on every beat. This point of light, visible at full gameplay distance (§7.3), is the single most important asset in this section: it is what makes Stage 4 a Drifter and not a Mistworn Wisp. Ability VFX: Mist kit at maximum expression (widest, densest, longest fray, full violet/teal palette); hero kit vestigial but real — abilities ignite from the core-point (visible chest flare on cast), emerge thin and fast, die young: light *escaping*, not light *projected*. Sparks: Mist sparks are ink shards; hero sparks are true shards but few. Idle: near-feral crouch-drift; the Stage 3 shudder is frequent and each re-knit slower, starting from the core-point; occasionally the figure goes **completely still** for a full second — pattern and Mist cancelling out — then resumes. Stillness is this stage's peripheral signature. (The Stage 4 ink afterimage is a costed exception, §7.2 — not a passive-state freebie.) Others see: at a glance "almost Thorn"; at a half-second look "no — core's still lit, it's a Drifter." That two-beat read is the intended drama. Nameplate: core pip black with a gold centre point. Own client: persistent low audio bed (sub-bass detuned fifth) while in Stage 4, cleared on dropping to Stage 3.

### 4.3 The Mistworn line — approached, never crossed

Mistworn Wisps are corrupted **completely**: black ink, no light left. A Drifter may *approach* that read but never *equal* it — for lore (Drifters can always turn back), gameplay (misidentifying a player as an NPC faction is a fairness bug), and tone (the Pact should stay frightening). Hard differentiators — a Mistworn Wisp has **all** of these; a Drifter at **any** stage has **none**:

| Differentiator | Mistworn Wisp | Drifter (max Stage 4) |
|---|---|---|
| Heart-core | Absent/replaced — solid ink knot, no pulse, no light | Present, pulsing, white-gold point always lit |
| Silhouette light | Zero emission — pure black against any background | Always emits something; core rim light survives |
| Ink behaviour | Ink *is* the body — dense, fast, grasping, against all flow | Ink is a stain *on* smoke — slow, translucent edges, 70/30 |
| Edges | Frayed **and barbed** — thorn protrusions with hard points | Frayed only — organic, never barbed |
| Prismatic colour | None, ever | Confined to the core, but present |
| Motion | Hunched, predatory, continuous | Drifter idle set (crouch, shudder, stillness) — never the Pact's gait |
| Death/defeat | Dissolves into ink; the ink mass **lingers and is absorbed** | Disperses into light-and-ink smoke that **rises and clears** — even at Stage 4, a defeated Drifter's pattern is released, not absorbed. No ink residue (spec-settled: a fully clean release keeps the "always can return" promise visually absolute) |

**Implementation rule:** Mistworn assets and Drifter corruption assets must not share the heart-core shader or the ink material. Separate materials make an accidental visual merge impossible in production, not just unlikely in design.

### 4.4 Retuning — how recovery reads

Corruption falls when a Drifter stops feeding it: hero power use, standing in patterned light, light-side objectives, and (proposed, Open Question 6) a deliberate channeled **Retune** action out of combat. The visuals sell *returning* as strongly as falling:

- **Re-knitting:** on a stage-drop, a geometric facet wave expands from the organ across the body over ~1.5 s; edges it passes turn crisp; ink it passes **evaporates upward as gold-flecked smoke** (ink never drips or falls — it is *unmade*, rising like the light it stole). The wave is the recovery equivalent of the Stage 3 shudder: readable peripherally by saturation + edge change alone.
- **Ink retreat reverses stain order:** shoulders first, arms next, lower ribbons last. The casting hand is the last to clear — the hand remembers longest. (Implementation: ink is a masked gradient; Retuning animates the mask threshold in reverse.)
- **Core healing — kintsugi seams:** cracks do not vanish instantly. On each stage-drop, the newest crack seals with a visible **gold seam** — this is the gold hairline's sole meaning in the entire spec. Seams are cosmetic-only, carry no account permanence, and **fade fully over 60 s of clean play or on the next stage change, whichever comes first** (spec-settled duration — a fixed, costable window, not an open-ended persistent mask; §7.2).
- **Pulse re-stabilising:** the stutter/gutter corrects beat by beat during a stage-drop; audio and core animation share one pulse clock, so the player *hears* their heartbeat settle.
- **Ability VFX re-convergence:** hero abilities lose their edge decay first; Mist abilities regain the white-gold ignition flash at Stage 1→0 — slightly larger and brighter than the Stage 0 standard for the first few casts after a full Retune. The returning flash is the "welcome back" moment; be generous with it.
- **Witnessed:** the facet wave and rising gold-flecked smoke are visible to everyone. Redemption is a performed, witnessed act, not a stat reset. In active PvP, Retuning is out-of-combat only (proposed), so the wave can never be mistaken for an ability cast mid-fight.
- **Anti-flicker rule:** within a stage, small gains/losses produce **no** visual change. Visuals change only on stage transitions (plus the core's continuous pulse/gutter, which is sub-stage information). Each stage is a stable "costume" other players can learn — and stages render **identically in every zone, including the social hub** (Draft 3's "hub +1 stage brightness" softening is **cut**: a stage that reads as a different stage un-teaches the costume; hub visibility itself is Open Question 5, but *if* it shows, it shows true).

### 4.5 Thresholds, self-knowledge, composition

- **Hysteresis:** stage-up at the band threshold; stage-down at threshold −5. Boundary-hovering settles instead of oscillating.
- **Stage-up telegraph (own client):** organ flare in the incoming stage's grammar, one detuned note added to the pulse audio, one diegetic line in the HUD feed ("The ink finds your casting hand."). No modal popups, ever.
- **Stage-down telegraph (own client):** the Retuning facet wave + pulse settling. Warmth, not fanfare.
- **Passive decay (tuning start, systems design owns numbers):** corruption decays slowly out of combat, faster in patterned-light zones; Mist ability use is the primary gain source; hero ability use gives a small offset. This spec requires only that **decay alone can always, eventually, return a Drifter to Stage 0** — no item, payment, or quest gate. Reversibility is a promise; these visuals assume it is kept.
- **Brightness composition (binding, closes the drafts' silent multiply problem):** the three dimming systems compose by **layer, not by multiplication**. Corruption brightness applies to the *body/silhouette*; Radiance emissive applies to the *organ's facets*; the Dim (§2.1) applies to *body accents and Flow*. They never multiply into each other. Floor: a player character's silhouette emissive never falls below the Stage 4 body value (~35% baseline), and the organ's core-point is exempt from all dimming — it renders at full value at every stage, every Radiance state, including inside the Dim.
- **HUD:** §5.4. **Accessibility:** stage is also carried by the pulse audio pattern (steady → stutter → irregular → guttering → rapid-hard) and a distinct haptic tick per stage transition.

### 2.6 / 4.6 The guaranteed-read organ (cross-referenced from §2.0 and §4.0)

"Never obscured" is an engineering specification, not an intention: (a) the organ has a **minimum screen-space size** with distance scaling, set at greybox against max combat camera distance; (b) the core-point and the organ's lit facets render in a **late pass with depth-test against characters but not against ability VFX** — a Full flare or a shield wall crossing the chest cannot hide the tell; (c) no LOD tier may remove or shrink the core-point (§7.3). Playtested in a scripted worst-case VFX stack (§8).

---

## §5 UI Ink-Line Language

### 5.0 The Two Inks — legally distinct

| | **UI Ink** | **Mist Ink** |
|---|---|---|
| Lives | UI layer and maps ONLY. Never diegetic in the 3D world | In-world 3D only. In UI, only via the exception register (§5.6) |
| Is | A fine, warm, hand-drawn line — a scribe drew this interface onto light | Black corruption — spreading, fraying, eating light |
| Behaviour | Still, or draws itself in with calm deliberate strokes. Never drips, never spreads | Spreads, frays, decays; organic broken edges. Moves as ink-in-smoke — never drips or splashes (locked 70/30) |
| Colour | Warm charcoal-brown-black (`#2A2118` family) on parchment; warm off-white (`#F2E8D5`) on dark grounds. Never pure `#000` | True/near-black with bruised violet undertone. Absorbs light — no specular, no glow |
| Meaning | "This is the frame through which you read the world. It is yours. It is safe." | "This is corruption. It is eating something." |

**One-sentence test for any asset:** *Could a scribe have drawn this line with a steady hand? → UI ink. Does it look like something is rotting? → Mist ink. Neither or both → it fails review.*

### 5.1 Principles

1. **Light-and-ink fantasy, not a HUD.** A scribe's illuminated manuscript laid over a world of light. No scanlines, hex grids, circuit traces, monospace terminal type, cyan-on-black, shooter corner brackets, or "digital" anything. If it would look at home in a mech cockpit, it is out.
2. **Hero-light language, restrained.** UI light accents obey hero rules (additive, white-gold core, small saturated splashes, sharp geometric shapes, crisp edges) at UI intensity: sparks and glints, never washes. The UI never out-glows the world; additive glow may not exceed a standard in-world hero ability at rest, except a player-triggered confirmation flash (≤150 ms).
3. **Greyscale legibility.** Every UI state change (selected, damaged, buffed, corrupted, disabled) must be legible in a greyscale screenshot — brightness, saturation, edge quality first; hue confirms.
4. **Performance outranks beauty** (§5.7 budget is binding and overrides aesthetic sign-off).
5. **Ink is the constant; grounds change.** Line weight, character, and icon construction never change across screens. LUMITAS UI should be recognisable from the line alone, colour removed.
6. **Diegetic-lite, not diegetic-pure.** UI may *feel* like world objects; it is never required to exist as a 3D prop. Clarity wins over immersion theatre.

### 5.2 The ink line system

- **Hand-drawn, not vector-perfect.** Lines are drawn from a scanned hand-inked stroke set (minimum 12 base strokes: straight, arc, corner, taper-in, taper-out, double-line, hatch tick, dot-leader, wave-rest, seal circle, facet edge, plus the gated frayed set, §5.6). Slight width variation (±15%), soft irregular terminals. Circles are 98% circles. Implemented via pre-authored 9-sliced stroke sprites, NOT runtime noise shaders. **Minimum-size rule:** below a greybox-set pixel threshold, strokes swap to a clean variant so hair lines don't shimmer at non-reference resolutions or UI scales. Terminals end in a taper or a small ink dot — never a butt-cap square end, never an arrowhead unless the element is literally a directional indicator on the map.
- **Weights (1080p reference, scale proportionally):** `ink-hair` 1.5 px (dividers, leaders, map detail) · `ink-body` 2.5 px (default frames, icon outlines, button borders) · `ink-bold` 4 px (panel outer frames, selected frames, boss/party-leader frames) · `ink-seal` 6 px (Anchor hub signage UI, Covenant seals, title cards ONLY — max 3 uses per screen). Weight = hierarchy, rankable by weight alone. **Never vary weight to simulate damage/corruption** — corruption in UI is §5.6 only.
- **Grounds — exactly two families.** **Parchment** (menus, journal, inventory, codex, settings): warm off-white (`#EFE3C8` → `#E6D5AE` subtle vertical gradient), very low-contrast static fibre texture; ink warm charcoal-brown; secondary text at 70% opacity ink, never grey-blue; light accents rendered as gold leaf — flat white-gold shapes, crisp geometric edges, additive glow sprite behind at ≤20% opacity; prismatic colour ONLY inside illuminated capitals, seal facets, and rarity facets. **Dark** (combat HUD, party frames, ability bar, map overlay): deep warm charcoal (`#171310` → `#211A14`) at 82–92% opacity; ink inverts to warm off-white at the same weights; accents are true hero-light, splashes permitted slightly larger than on parchment but still capped (§5.5). **Forbidden grounds:** glassmorphism/blur panels, translucent cyan/teal, aurora gradient mesh, photographic textures, metallic sci-fi plating.

### 5.3 Components

- **Frames & panels:** ink frame (weight by hierarchy) + ground fill + **facet-cut corners** (a short 45° diagonal stroke cutting the corner — the UI's signature move). No rounded corners above 4 px radius anywhere in UI chrome — this stands as a UI signature rule on its own merits (it is *not* a universal "roundness = Mist" law: clean constant-radius geometric curves are neutral primitives owned in-world by Healer/Support; what UI bans is *irregular/organic* curvature — wobble, blobs, variable radius). Selected/active: second inner `ink-hair` line (double-line = "attended to") + white-gold glint at the top-left facet cut. Disabled: single hair line, ground desaturated toward grey-parchment, no glint. Panel headers: small-caps display type, letterspaced, hair divider beneath, a tiny drawn facet diamond centred on the divider for major panels only.
- **Vessels (bars):** health = a vessel of hero light — white-gold fill, bright core, a saturated prismatic **leading edge** (the last 6 px of fill is a single saturated hue facet — the caster's set/class hue, never a multi-hue gradient). Depletion: fill recedes; vessel shows dark ground + hair ink interior **ticks** at 25/50/75% ("tick" is reserved to this meaning spec-wide). Damage feedback: a white **ghost** segment showing recent damage draining after 0.6 s ("ghost" is reserved to bars; "fading" is reserved to telegraphs) + vessel frame shake ≤2 px for hits >15% max HP. No red vignette, no screen-edge splatter. **Resource vessels:** same construction, fill in the resource's single hue, sharp geometric segments (one segment = one spendable unit where design allows); a segment filling is a hard snap at 90% + glint, never a smooth liquid fill.
- **Radiance on the HUD — the vessel wins.** Radiance's primary HUD display is a §5.3 resource vessel whose segments are **facet-quantised to the organ's 12 facets** (preserving Draft 2's countable-charge readability without any mandala). Draft 2's Edge Mandala is **cut in full** (assembled mandalas are forbidden in HUD chrome, §6.3; and a bottom-centre arc fights the ground-telegraph attention zone). Surviving transplants: at Full and Overcharge only, two small **facet pips** (brightness/saturation only, no detail) at the lower-left and lower-right screen edges echo the state peripherally — these count against the §5.7 animated-element budget and are the first Radiance HUD element cut if the count overflows. A single **stance glyph** (geometric facet icon: outward-pointing = DPS, inward-nesting = Support — shape, not colour) sits on the vessel frame and flips with the §3.1 re-lock timing. Numerals are off by default; a numeric % is an accessibility option (§7.5).
- **Enemy bars:** thinner vessels, desaturated fill, **clean terminal caps for all enemies** (Draft 4's frayed cap for Mist-corrupted enemies is **cut** — the corrupted-enemy read is already carried by desaturated fill, and the fray belongs to the §5.6 register, not to chrome). Boss bars: `ink-bold` frame + seal diamond.
- **Cast/channel bars:** a line of light extending left→right with a moving geometric glint head; interruption = the line *snaps* (two segments separate by 4 px and fade) — never glitches, stutters, or pixelates.
- **Accent shapes (closed set):** facet triangle, kite facet, shard, 4-point star spark, diamond, chevron facet. All sharp, geometric, crisp-edged. A soft additive halo sprite may sit *behind* a crisp shape at low opacity — the shape carries the read. Animation: glints pulse by scaling (1.0→1.15→1.0, 1.2 s) or draw in (≤300 ms). No hue-cycling, no rainbow shimmer, no chromatic aberration.
- **Iconography:** every icon drawn in `ink-body` on a shared 48 px grid, single-weight, faceted silhouette (a sword = three facets + a crossguard line). No filled black silhouettes (filled black = Mist read), no photographic icons, no emoji-style colour icons. Colour enters only as (a) one facet filled with the item's single hue, (b) a white-gold glint facet for "new/attuned." **Rarity is carried FIRST by facet count + frame weight** (common = plain hair frame; rare = +1 filled facet; epic = +2 facets + bold frame; legendary = seal-diamond corner), hue second — rarity must be countable in greyscale. **Ability icons:** dark-ground tile, glyph in light; cooldown = a geometric **shutter** — triangular facets close over the tile from the corners in 8 discrete steps (no smooth pie sweep — smooth pie = clock = tech read); ready = shutters fully open + glint flash. **Status icons:** buffs = upward facet chevron, crisp; debuffs = downward chevron; Mist/corruption stacks = the ONLY status icon allowed a frayed lower edge (a §5.6 depiction), stack count as ink numerals; cleansable vs. permanent by badge frame (double-line = cleansable), not colour alone. **Faction icons:** Covenant = radiant facet seal (geometric rays, odd count, asymmetric — a perfect symmetric sun reads as generic clip-art; the seal may contain a miniature fragment *arc*, never a whole mandala, §6); Mistworn = frayed wisp knot (a depiction of a corrupted thing — content, not chrome); Free Drifters = split facet, half white-gold, half single-hue, clean edges both halves (Drifters wield both but are not themselves frayed).
- **Text & typography:** display/headings in the project display face (OpenMono-class), ink colour, letterspaced small caps; body in the project body face (Gotham-class), minimum 14 px at 1080p for gameplay-relevant text, 16 px for menu body copy. No text directly on the 3D world without a ground panel or a 2 px ink-colour outline + dark scrim ≥60%. Hero numbers: white-gold with crisp facet tick marks. Mist damage numbers: desaturated, frayed-edge sprite digits, falling slower and lower (diminishing motion). Crits: scale + glint, never a hue shift to red/orange alone. Text never animates with glitch, scramble, typewriter-terminal, or RGB-split; text appears by fade (≤120 ms) or ink-draw (headings only). **Localisation flag (production):** letterspaced small caps, hand-authored capitals, and effaced-word dialogue all interact with text expansion and non-Latin scripts — flagged now, designed before launch, not discovered after.
- **Menus / inventory / party frames:** inventory = parchment ledger (hair-line cell dividers, facet-cut corners at panel level only); drag ghost = icon at 70% + glint; invalid drop = frame drops to hair + desaturate (no red X, no shake-glitch; a single 2 px nudge is permitted); stack counts in ink numerals on a small parchment chip. Party frames = dark ground, stacked vessels, `ink-body` frames (leader `ink-bold` + seal diamond); each member's hue chip is a single geometric facet at the frame's left — never a coloured name. Target-of-target = double-line frame; threat lead = a **steady** glint (Draft 4's pulsing glint is cut — pulse belongs to §1/§4's owners). Menus = parchment, generous margins, hair dividers, illuminated initial on the screen title only; transitions ink-draw frames in (≤250 ms, staggered) on first open, 120 ms fades after; no 3D page flips, no camera swoops. Dialogue = dark-ground lower panel, speaker name in small caps with faction facet mark; Covenant speakers carry a hair-line pattern strip on the frame's top edge, Mistworn speakers a frayed strip (a §5.6 depiction); choice options ink-underlined on select with a facet diamond bullet; corrupted speech is shown by **effaced words** (letters replaced with authored ink blots in the text content — never shader-scrambled, never typewriter).
- **Controller focus (gap closed):** gamepad focus uses the same treatments as mouse hover/select — double-line frame + glint — driven by focus state, not pointer position. No UI fact may be hover-only.

### 5.4 Corruption on the HUD — one primary display

- **Primary (information): Draft 3's five-segment core glyph**, beside the health vessel. Segment fill = stage; segments get rougher-edged as they fill (brightness/edge language, not colour alone); crack marks appear from Stage 1; the gold point persists at Stage 4; a thin arc around the glyph shows the 0–100 float for players who want the number. This glyph is the HUD twin of the in-world organ (§2.0) — the same read, two surfaces.
- **Other players:** the nameplate **core pip** (Draft 3's per-stage pips, §4.2) is the other-player corruption display. Own-HUD and other-player displays each have exactly one owner.
- **Flavour echo (third, optional):** Draft 4's frayed frame-edge caps may appear on the **player vessel frame only**, appearing/disappearing **on stage transitions** (aligned to §4.1 bands — Draft 4's independent 25/50/75% tiers are cut), retracting in 300 ms on stage-drop so the player can *see* themselves come back. The fray is flavour; the glyph is the information. If the §5.7 budget forces a cut, the echo is cut before the glyph.

### 5.5 Colour budgets — scoped so they can actually be enforced

- **UI only:** any single UI element carries at most **2 saturated prismatic hues** + white-gold; parchment menus and single panels carry at most **4 distinct saturated hues** per screen. In combat HUD, the global screen cap is replaced by the palette rule below (a five-player party's class hues alone would break a global cap in the first fight, after which the cap would be ignored everywhere — including the menus where it works).
- **The palette rule (both surfaces):** all class/set hues come from **one locked colour-blind-safe facet palette**, chosen under that constraint from day one (retrofitting is miserable; the drafts agree and so does the committee). In-world, ability/telegraph accents may not introduce a hue beyond the caster's set hue (§1.4). Hues are always placed as discrete facets side by side — never blended in a gradient, never arranged in spectrum order (§6.4).

### 5.6 The Mist-in-UI exception register — two classes, asset-gated

Draft 4's "single sanctioned exception" was in fact five. This spec replaces the fiction with a register. **Every** frayed/pooled Mist element in UI must trace to exactly one of two classes, and the frayed stroke sprite set is asset-gated: it may be referenced only by components listed here. Any other use fails review.

| Class | What it covers | Members |
|---|---|---|
| **1. Depictions** — Mist ink *inside a picture of the world*, never in chrome | The map's corrupted regions (§5.8); the Mistworn faction icon; the corruption status icon's frayed lower edge; the Mistworn dialogue pattern strip | 4 members |
| **2. The player-corruption echo** — the player's *own* corruption creeping onto the edges of *their own* frame | §5.4's vessel-frame fray caps, stage-aligned | 1 member |

What never changes at any corruption level: line weights, text, icon construction, grounds, the map frame. No black pooling in chrome, no dripping, no whole-HUD desaturation, no glitch. The read must be "corruption is creeping onto the *edges of my frame*" — brightness/edge channel, legible in greyscale. Party frames of other players never fray on your screen for your corruption.

### 5.7 UI performance budget (binding)

All UI textures from atlased sprite sheets (max 2 UI atlases resident in combat zones). No runtime-generated textures except the map region-illumination layer (single 1024² max, updated on events, never per-frame). No UI material uses blur, refraction, or full-screen post; additive glows are sprites. **Max 24 simultaneous animated UI elements in the combat HUD** — counted element by element in §8.4, with Radiance echo pips (§5.3) and the §5.4 fray echo as the first cuts. Map screen (non-combat) may exceed this but must open in ≤150 ms. Any UI effect that cannot hold on min-spec at combat frame rate is cut at review regardless of approval status elsewhere.

### 5.8 The Map — a scribe's chart of a broken ring

- **Form:** the ring-world as an **annulus chart** — a true ring on the page, broken at the Shattering gap. The map never re-forms the ring into a rectangle or a conventional continent; players learn the world's actual shape from the map.
- **Rendering:** parchment (full map) / dark (minimap overlay). Coastlines and region borders in `ink-body`; detail in `ink-hair` (roads as dot-leaders, elevation as short hatch ticks, forests as tiny facet-tree marks). Coastlines have ink wobble — charted, not surveyed.
- **Light on the map:** discovered/attuned regions are *illuminated* — white-gold wash at low opacity, saturated facet marks for landmarks. Undiscovered regions are plain parchment: coastline plus **vague-only** speculation — a compass rose and blank parchment, no guessed coastline (spec-settled: a wrong-on-purpose coastline reads as a bug at scale, not as charm). The map literally gains light as the player restores pattern.
- **Mist on the map:** corrupted regions are shown with Mist ink — **ink-stained, frayed edges eating into the parchment**, region names faded and partially effaced. (A Class 1 depiction: the corruption is *in the picture*, never in the frame, legend, or controls around it, which stay clean UI ink always.) As regions are cleansed, the stain is replaced by illuminated parchment via a 600 ms ink-to-light dissolve authored as a sprite sequence — a major reward beat; protect its budget.
- **Kaleidoscope on the map:** ONLY as the Anchor rendering and Covenant wayshrine fragment-arc markers (§6.3). Never as map background, border, or region fill.
- **Minimap:** dark-ground circular chart, seal-weight ring frame, coastlines + light pings only. Player arrow = facet kite. North = a drawn 4-point star. No grid lines, no coordinate readouts, **no radar sweep** (sci-fi, explicitly banned); pings appear as facet dots that fade in place. Whether pooled-Mist areas suppress minimap detail is JT's call (not counted in §10 — the committee's default until he rules: minimap stays fully functional; competitive clarity outranks the fantasy read in a PvP-first game).
- **Pins:** quest markers = ink diamonds with a light core; the active quest's marker gains the double-line treatment; player pins use the same set in the player's single hue. Max 8 pin types, all distinguishable by silhouette alone.

### 5.9 Worked examples (for the UI artist's wall)

- ✅ Party frame, Covenant healer at 40% HP: dark panel, `ink-body` off-white frame, vessel 40% white-gold with a single teal facet at the leading edge, white damage-ghost draining, healer's class facet chip at left. Reads perfectly in greyscale.
- ✅ Full map, mid-campaign: parchment ring-chart, near half illuminated warm gold with facet landmarks, far side blank parchment with a compass rose, one region ink-stained and frayed where the Mist holds, a small mandala marking the Anchor, fragment-arc marks on two wayshrines.
- ✅ Drifter ultimate (light path): facets converge and lock into a radial mirrored bloom for 1.2 s — with one sector dark. White-gold dominant, three saturated facets. Then it breaks apart into shards that fade.
- ❌ The same ultimate, rejected: a rainbow spectrum ring rotating with soft glow (spectrum order + gradient blend + soft edges — three §6.4 failures).
- ❌ Inventory redesign, rejected: translucent teal glass panels, thin white sans text, hex-grid background (sci-fi HUD in a fantasy skin — fails §5.1, §5.2).

---

## §6 Kaleidoscope Placement Rules

### 6.1 The definition — facet vs. mandala (BINDING, resolves the rationing conflict)

> **A facet** is a single sharp-edged geometric shard, or a set of facets in a **non-assembled** arrangement: loose, subdivided, scattered, travelling, or forming an incomplete/non-mirrored pattern. Facets are **common vocabulary** — free to telegraphs (§1), the chest organ (§2), UI (§5), and standard abilities.
>
> **A kaleidoscope (mandala)** is facets **assembled into radial mirrored symmetry around a centre** — the mirrored assembly itself is the sacred event. Mandalas are **rationed** (§6.2–§6.3).

Under this line: §1's telegraph subdivision and sector timers are facets (never mirrored assemblies — Conduit's lattice and the roles' wedge/petal subdivisions are subdivision, not mandala). §2's chest organ is a facet gauge (non-mirrored, incomplete, gap at the base — it can never be mistaken for an assembly). Draft 2's permanent character mandala, its nested Overcharge "over-mandala," and Draft 2 §3's HUD mandala arc are all on the rationed side of the line and are **cut/re-specified** (§2.0, §2.1, §5.3). The Full flare is a facet-shard *expansion*, not an assembly (§2.1). The swap's re-lock (§3.1) turns facets in-plane without ever closing them into mirrored symmetry.

The motif itself: radial mirrored facets in white-gold light with restrained saturated prismatic facets placed **asymmetrically** within the mirrored structure (the mirroring is geometric; the colour placement deliberately breaks perfect symmetry by one or two facets — pattern with a living irregularity). It is NOT a rainbow, a spectrum gradient, a flower-of-life cliché, a psychedelic swirl, a colouring-book mandala fill, or a lens flare. If the facets are round, soft, blended, or spectrum-ordered, it is not the motif (§6.4).

### 6.2 Why rare, and the density law

In-world, kaleidoscope pattern is what the ring was *for* — the resonant instrument refracting starlight — and what Citizens *are*: beings of patterned kaleidoscope light. The motif therefore means: **the pattern, whole or remembered; the world working as intended; the sacred, in the literal sense of set-apart.** If it appears everywhere it means nothing, and it visually competes with hero ability effects, which use the same facet vocabulary at small scale. Rarity is a readability rule as much as a lore rule.

- **Ambient/environmental kaleidoscope: max 1 major instance per distinct space/room, and max ~5% of any screenshot's pixels at any time.**
- **The motif never appears twice in the same frame at two different scales** (no mandala inside a mandala vista) — except at the Anchor (§6.3), the one sanctioned crescendo.
- **Animated kaleidoscope is rarer than static:** animation is reserved for ability ultimates, Anchor events, Chorus events, and Shattering story beats. The default environmental form is static, faint, or **partial — a fragment** (an arc of facets implying the whole). **Fragments are preferred over wholes everywhere except the Anchor.** A fragment says "the pattern was here." A whole mandala says "the pattern IS here" — that claim must be earned.

### 6.3 Placement matrix

✅ Allowed · 🟡 Restricted · ❌ Forbidden

| Surface / context | Verdict | Conditions |
|---|---|---|
| **The Anchor — central chamber** | ✅ | The one full, whole, animated-capable mandala environment. Still capped: 1 major installation; supporting fragments allowed. The mandala is architectural/light-based — built from the space's actual facet geometry and light, not a texture. Prismatic facets restrained (white-gold dominant). In combat or a corrupted-state event at the Anchor, the mandala *dims and stills* — it does not fray (fraying at the Anchor is a story beat requiring narrative sign-off, not a state effect) |
| **The Anchor — rest of hub** | 🟡 | Fragments only, ≤1 per room. The centre must feel different from the rest of the hub |
| **Covenant architecture (sacred)** | 🟡 | Static fragments or one small whole mandala per sacred space, integrated with stained glass per §6.5. Never on floors players walk on in combat arenas. Walls, ceilings, shrine backs, door lintels: yes |
| **Covenant spaces (non-sacred)** | 🟡 | One fragment per space max, muted (white-gold only, no prismatic facets) |
| **Citizen NPCs (embodiment)** | ✅ | Citizens ARE patterned kaleidoscope light — embodiment, not decoration; does not count against environmental density. Each Citizen carries a *partial, personal* pattern (unique, incomplete). A single Citizen rendering as a full perfect mandala: ❌ |
| **Wardens & Chorus** | 🟡 | Chorus gathered may complete patterns Citizens alone cannot — wholes appear when the Chorus acts together. Wardens carry weapon/shield facet fragments. Lone Warden full mandala: ❌ |
| **Hero ability ultimates** | 🟡 | An ultimate may bloom a kaleidoscope for **≤1.5 s** at its climax. **Max 1 bloom visible at once in combat. Collision rule (spec-settled): own-client priority** — your ultimate always blooms on your screen; if another bloom is already visible, you see the other caster's ultimate as facet shards. One priority flag in netcode; player feel wins |
| **Hero standard abilities** | ❌ (mandala) / ✅ (facets) | Facet shards, sparks, geometric shapes — never assembled mirrored forms |
| **Drifter abilities (light path)** | 🟡 | As hero abilities, plus: high-attunement Drifter ultimates may show a *nearly*-whole mandala with **one facet sector missing/dark** — the Drifter's incompleteness made visible |
| **Drifter Mist-path / corrupted effects** | ❌ | Corrupted effects NEVER form kaleidoscope. Mist is pattern *lost*: corrupted effects may show facets *breaking out of* a mirrored arrangement, fraying as they scatter — pattern visibly failing. **Scope limit (binding): this treatment is for non-telegraphed corrupted effects only (ambient, NPC, story). It may never appear on a player-cast telegraph (§1.10).** A corrupted effect that resolves into a clean mandala is the single worst visual error this system can make |
| **Mistworn spaces & corrupted zones** | ❌ (as pattern) / ✅ (as ruin) | No intact kaleidoscope. REQUIRED instead: **broken pattern** — facet arcs interrupted by Mist ink, mirrored arrangements with sectors effaced. The absence must be *shaped*: players should see where the pattern was |
| **UI — map** | 🟡 | Anchor/wayshrine markers only (§5.8). Never background, border, or region fill |
| **UI — menus, frames, HUD chrome** | ❌ | No kaleidoscope decoration in chrome. Sole exception: the Covenant seal's miniature fragment *arc* (§5.3) |
| **UI — loading/transition screens** | 🟡 | A fragment arc assembling toward (never reaching) wholeness is allowed and encouraged. Completing the mandala on a loading screen: ❌ — wholeness is earned in-world |
| **Stained glass** | 🟡 | §6.5. A window depicting a mandala spends the space's one major kaleidoscope instance AND its stained-glass feature — one feature, two budgets, no additional mandala in that space |
| **Gear, cosmetics, mounts, pets** | ❌ default | No kaleidoscope prints/patterns at launch. Any exception requires JT sign-off **per item**, not per category. (This line exists so monetisation pressure meets a written rule. It stands as the default without needing a decision now.) |
| **Marketing/key art** | 🟡 (recommendation, outside this spec's authority) | One whole mandala max, associated with the Anchor/Citizens, never as a logo backdrop. The logo itself: ❌ |

### 6.4 Anti-patterns (explicit)

**Reads as RAINBOW:** hues in spectrum order (R→O→Y→G→B→V) anywhere, in any medium — order is what makes it a rainbow, even with correct shapes · any multi-hue gradient blend (LUMITAS colour is always discrete facets with hard edges) · exceeding the §5.5/§6.2 hue budgets · saturated colour as a wash over a large area (large areas are white-gold, parchment, or dark) · pastel versions of any of the above (desaturating a rainbow does not un-rainbow it, and drifts toward Mist's desaturated register, muddying both).

**Reads as SCI-FI / GLITCH:** cyan/teal-on-black; blue-black grounds · scanlines, CRT curvature, pixel-sort, datamosh, RGB-split/chromatic aberration, noise-static transitions · hexagonal grids, circuit traces, targeting reticles, corner-bracket frames, radar sweeps, coordinate readouts, waveform readouts · monospace/terminal typography for flavour; ALL-CAPS tech copy; decorative decimal-precision percentages · smooth liquid/pie-sweep cooldowns and meters that read as instruments rather than vessels · glassmorphism, frosted blur panels, neon tube outlines (LUMITAS light is *light* — a core and facets, not a tube outline). This ban applies **in-world as well as in UI** — which is why §2/§3's jitter, flicker, and stutter treatments were cut, not merely renamed.

**Reads as MIST when it shouldn't:** frayed/torn/dripping/splattered edges on anything not corrupted (asset-gated, §5.6) · filled black silhouettes for icons, frames, or text blocks (black fill = pooled corruption; ink is a LINE) · desaturated grey-violet-teal palettes on uncorrupted content (that trio is Mist's register; Covenant moodiness is warm — amber, parchment, deep brown-gold) · irregular/organic curvature in hero/UI language (clean geometric curves are fine — Healer owns them; variable-radius wobble and blobs are decay) · diminishing/contracting/sinking motion on hero-positive feedback (hero motion expands; Mist motion contracts — note this is also why §1.2's contracting Warning edge was cut) · black smoke wisps on uncorrupted characters or UI (wisp-smoke is Citizen-corruption imagery, not generic magic atmosphere).

**Reads as GENERIC FANTASY:** perfect symmetric sunbursts, flower-of-life geometry, colouring-book mandalas with every segment a different bright colour · gold filigree scrollwork, Celtic knots, elvish vine borders in UI chrome (LUMITAS ornament is FACETS, not filigree) · stained glass that is simply "all the colours, in panes" (§6.5's dominant-family rule).

**Forbidden words (spec-wide lint):** *pool, drip, splash, pour, spill* as motion/substance descriptions. Approved vocabulary: stream, ribbon, stain, sink, dissipate, evaporate. (Draft 2's own instinct — "the substance cracks, it doesn't spill" — is the model.)

### 6.5 Stained glass — the Covenant place layer

Stained glass is a **different visual system** from both kaleidoscope light and UI ink: a crafted material that *filters* light — transmissive coloured panes in lead cames. Pane edges are defined by dark lead lines (craft lines — NOT UI ink, NOT Mist ink; a third, mundane dark line that exists only inside glass panels). Colour: fuller than kaleidoscope light permits, **within a dominant hue family per window** (gold/white dominant, one supporting family) — panes are discrete flat hues separated by cames; NO gradients within a pane; NO spectrum-ordered windows. Where: Covenant sacred/civic architecture only. Never Free Drifter or Mistworn spaces; never UI; never portable gear.

Interaction rules: (1) a window may *depict* a kaleidoscope mandala as its subject — Covenant art *about* the pattern, in glass rules; it spends both budgets (§6.3). (2) Live kaleidoscope light may shine *through* stained glass only in scripted/sacred moments (a Chorus event at a shrine) — the floor projection uses glass hues in facet shapes; ambient light through glass is ordinary warm light, unpatterned. (3) Glass never appears in UI — not as grounds, icon fills, or rarity colour (a Covenant seal icon may use flat facet fills that *rhyme* with glass hues; it is not glass). (4) Broken glass in corrupted Covenant sites: panes shattered, cames bent, colour gone to grey-violet where Mist ink stains the frame — the glass expression of §6.3's ruin rule.

---

## §7 Performance & Implementation Guardrails (Consolidated)

### 7.1 Lighting law

Baked/mixed lighting for the base scene. Emissive materials do the glow. **Dynamic lights are spent ONLY where a player ability is firing** (locked doc, verbatim). This spec grants **zero** dynamic lights to: telegraphs (§1.1), Radiance states and events — including Full entry, Overcharge (standing or otherwise), and stance swap (§2, §3) — corruption stages and transitions (§4), and UI (§5). There is no per-character concurrent-light budget because there are no non-ability lights to budget. If a state appears to need a light to read, its emissive values are wrong — fix the shader inputs, not the lighting budget.

### 7.2 Per-system budgets and costed exceptions

- **Telegraphs:** 1 quad + at most 1 ring mesh per telegraph; facets/erosion/mottling/cracks are fragment-shader work inside that quad (fill-rate cost, not draw cost). **System must hold 24 concurrent telegraphs (all states, both allegiances) at 120+ fps on target hardware with no frame-time cliff.** A 25th concurrent telegraph needs a performance exception, not just a design one. XL telegraphs are the overdraw risk; the §1.6 pool-beneath-hero ordering exists partly to keep the multiply pass out of the additive stack.
- **Chest organ:** 1 emissive mesh + shader animation; particles only for facet-tick shards (pooled). Facet count fixed at 12 (§2.0).
- **Flow/ribbons:** GPU trail/ribbon system, count-scaled by gain rate, **hard-capped** (cap set at greybox; the surge read in §2.1 must survive the cap — if it doesn't, the cap wins and the surge read moves to ribbon speed, not count).
- **Corruption ladder:** passive states are shader/emissive/material parameters on the existing rig — that claim is now true, because the three exceptions are costed here and nowhere else: **(a)** Stage 4 ink afterimage — a trail effect, High/Ultra quality only, off below High; if no trail system exists for abilities, it is cut rather than built for this alone. **(b)** Kintsugi seams — a mask on the organ material with the fixed §4.4 lifetime (60 s of clean play or next stage change); no open-ended per-session persistent state, no network sync beyond the stage value itself (other clients render seams from stage-transition events, at their own quality tier). **(c)** — there is no (c): ash motes and blunted/soft sparks are cut (§4.2), not excepted.
- **UI:** §5.7 (2 atlases, 24 animated elements, no blur/refraction/full-screen post).
- **Kaleidoscope blooms:** max 1 assembled bloom visible at once in combat (§6.3, own-client priority).

### 7.3 The organ guarantee (see also §2.6/§4.6)

Minimum screen-space size with distance scaling for the organ; core-point and lit facets render in a late pass, depth-tested against characters but not ability VFX; no quality tier may remove the core-point. Radiance/stance LOD order (what distance removes first): prismatic accents → ribbon count → crown shards → facet-tick shards. **Never** removed: organ fill state, integrity state, core-point, flow direction (stance), wave sense (stance).

### 7.4 Prototype order (before greybox sign-off)

1. **Multiply Mist pool + additive hero telegraph overlap** over an emissive floor (§1.6) — where sorting artefacts will appear if they appear anywhere. Name the technique per telegraph class (projector vs. mesh decal vs. ground-material) and the sorting mechanism it actually obeys; the §1.3 order is the contract, the mechanism is the implementation, and the mapping must be written down.
2. **SDF donut, both polarities** (§1.9).
3. **Mist erosion held inside the primitive** under the §8.5 hitbox test.
4. **The swap re-lock** (§3.1) as an in-plane shader/mesh animation — prototyped *because* the drafted tumble was unbuildable as specified; the re-lock must be validated as reading "turning, not dissolving" before it locks.

### 7.5 Unified quality tiers

One tier table for the whole visual language (the drafts each improvised their own LOD; this replaces all of them):

| System | Low | Medium | High/Ultra |
|---|---|---|---|
| Telegraphs | Ribbon spill OFF; Healer upward ribbons OFF; Mist noise 1 octave | Full | Full |
| — never changes at any tier | Shape, edge position, state timing, donut polarity marking, §1.10 erosion cap, allegiance hairline side. **A player on Low is owed the same truth as a player on Ultra — less decoration, not less information** | | |
| Radiance/stance | Accents off; ribbons minimal | Accents on | Crown shards, tick shards full |
| Corruption | Afterimage OFF; seams on organ only | Afterimage OFF | Afterimage ON (Stage 4) |
| Organ core-point | **ON, full value, all tiers** | ON | ON |
| UI | §5.7 caps; echo pips off | Full within caps | Full within caps |

### 7.6 Accessibility & photosensitivity (cross-cutting, binding)

No draft addressed this; the merged spec must. (a) **Global flash-rate cap:** simultaneous flashing elements (activation pops, Full flares, swap flares) are rate-limited system-wide; no element flashes above the cap, and stacked events queue their flashes rather than stacking them. (b) **Reduced-flash setting:** pops and flares convert to static brightness steps. (c) **Reduced-motion setting:** every motion-carried fact has a named static fallback, tabulated here so it is built, not improvised — sector timer → numeric-free facet *count* state (sectors lit = fraction, readable statically); stance → the HUD stance glyph + fill-origin position on the organ; Full/Overcharge → facet completeness + inner facet set (both static); denied cast → a static outline-weight change on the top facet for 1.5 s; heartbeat rhythm → the §5.4 glyph (already static). (d) **Text/UI scaling range** and the §5.3 localisation flag are production requirements, not post-launch patches. (e) Stage is carried by audio pulse pattern + haptics as well as vision (§4.5). (f) A **greyscale test toggle** (one key desaturating all Radiance/Mist/telegraph materials in-editor) is a required tool: every state in §§1–4 must pass its <1 s read in greyscale before greybox.

### 7.7 Registries (maintained as appendices to this spec)

Four half-page registries keep the collisions from recurring; owners update them, nobody re-derives them: **(1) Motion vocabulary** — pulse, rotation, cascade, ripple, wave, settle, snap: one owner system and one reserved rate band each (this spec's channel-ownership table is its seed). **(2) Facet-count registry** — 12 = chest organ facets (all sets); 8 = telegraph sector timer (all durations); 6/8/4 = Tank/Healer/Conduit telegraph subdivision; 8 = UI cooldown shutter steps; 5 = corruption HUD segments. No other facet count may carry meaning. **(3) Corruption quantisation** — §4.1 bands are the single corruption quantisation everywhere (body, HUD glyph, fray echo, nameplate); no system may invent its own corruption percentages. **(4) Glossary** — *Radiance* (the resource), *vessel* (a UI bar, §5.3), *ghost* (bar damage segment), *tick* (bar quartile mark), *crack mark* (nameplate corruption mark), *flare* (the Full event), *Bloom* (the Healer grammar only), *glow pass* (engine bloom — the word "bloom" is never used for the post-process in design text).

### 7.8 Hub / social contexts (stated, not assumed)

Telegraphs are OFF in the hub — no exceptions. Stance behaviour and the organ display normally in social space (they are identity, not combat information). The corruption ladder's hub visibility is Open Question 5; §4.4's rule stands either way (if shown, shown true; if hidden, everyone reads In Tune — there is no softened middle state). The Anchor's mandala obeys §6.3 in all hub states.

---

## §8 Acceptance Tests (Consolidated)

**This spec does not pass review until these tests have been run and passed on a greybox build.** Tests run on the *systems* (archetype telegraphs, archetype characters), not on shipped ability content.

### 8.1 Test conditions

Every stimulus is shown under three degradations **simultaneously**: **desaturated** (greyscale, luminance preserved), **blurred** (a locked gaussian radius set once by playtest engineering), and **peripheral** (stimulus at 25–35° of visual angle from a fixation cross; eye position verified by the runner — webcam eye-tracking or a spotter; "we told them not to look" is not verification). A fourth condition — **colour-blind simulation** (deuteranopia + protanopia, full colour, no blur, central vision) — runs as a separate pass testing a different claim. Minimum 8 testers, at least half of whom have never seen this document; grammar designers may run the test but may not *be* the test. Each tester sees the full stimulus set twice, independently randomised, no stimulus preceded by a related one. Presentation: **1.0 s** per stimulus — the cap is part of the stimulus, not a courtesy.

### 8.2 Telegraph sortability (from Draft 1 §7, extended)

Stimuli: every role archetype telegraph in all three states; the Mist equivalents of every §1.3 primitive; both donut polarities in hero and Mist form; polarity pairs (§1.8). Minimum 30 stimuli. Responses, in fixed order: (1) Friend or Mist? (2) Which role (Tank/Healer/Conduit/no role)? (3) Which state? (4) Donuts only: middle or ring? (5) Polarity pairs only: stand in, or get out?

| Check | Criterion |
|---|---|
| Friend vs. Mist | ≥95% |
| Role sort (hero) | ≥90% |
| State sort | ≥90%; **Warning↔Fading confusion ≤2%** (the lethal confusion) |
| Donut polarity | ≥95%, hero and Mist scored separately, both must pass |
| Mist "no role" | ≥90% of Mist stimuli sorted as *no role* |
| Polarity (stand-in vs. get-out) | ≥95% |
| Colour-blind pass | Friend/Mist ≥95%, role ≥90%, under each simulated deficiency |

### 8.3 Allegiance test (NEW — §1.7)

The exact confusion case, scripted: an **uncorrupted enemy Drifter** and a **Stage 4 ally Drifter** casting the same archetype telegraphs in the same frame, under §8.1 conditions. Responses: hostile or friendly, per telegraph. **Criterion: ≥95% correct**, and specifically the Stage 4 ally must not be sorted hostile more than 5% of the time, nor the clean enemy friendly more than 5%. Also run: a Fraying Citizen NPC beside a Fraying Drifter — testers must sort *being type* (Citizen vs. Drifter) at ≥90% (the lit core is the claimed discriminator).

### 8.4 Radiance, stance, corruption reads

- **Radiance amount:** organ shown at facet resolution; testers bucket charge (Empty / Building-low / Building-high / Full / Overcharge) at ≥90%, peripherally, greyscale.
- **Stance:** muted greyscale replays of swaps and idle characters in both stances, all three roles (Tank-in-Support is a required stimulus, §3.0); stance called within 1 s of settle at ≥90%.
- **Corruption stage:** characters at all five stages, mixed with Mistworn Wisps; stage sorted within one rung at ≥90%, and **Drifter-vs-Thorn sorted at ≥98%** at Stage 4 specifically (the fairness-critical read), at max combat camera distance, inside a scripted worst-case VFX stack (a Full flare + an L zone crossing the chest — the §7.3 guarantee is what is being tested).
- **Combined team-fight scenario:** the reviewers' walked-through fight, staged — Stage 3 ally at Empty beside a Stage 0 enemy at Full, overlapping Tank zone / Conduit diamond / Mist pool / Healer HoT — testers answer, in order: which circles do you stand in, which do you leave, who is hostile, who is spent. Any systematic failure is fixed in the grammar, not in the test.
- **HUD count:** the combat HUD in the team-fight scenario is counted element-by-element against the §5.7 cap of 24 animated elements; the count is published with the test results.

### 8.5 Hitbox-fairness test (§1.10)

Interactive greybox, normal vision: a tester walks a character across and around Active Mist telegraphs of every primitive, at walking speed, randomised directions, while the build logs the exact frame/position of first damage. **Pass: in 100% of crossings, damage begins no earlier than the capsule crossing the clean primitive's boundary — never outside it, regardless of the deformed silhouette. A single hit taken outside the true primitive fails the build, not the tester.** Secondary: testers afterwards report where they *believed* each boundary was; if median belief error inside the area exceeds the 20% erosion cap, the erosion budget is reduced until belief and truth converge — the cap is a ceiling, not an entitlement.

### 8.6 Performance gate & failure handling

The §8.2 stimulus set plus the §7.2 worst case (24 concurrent telegraphs including ≥2 XL and ≥2 multiply pools) must hold **120+ fps on target hardware** at full quality. A grammar that only reads correctly at 40 fps has failed §0 of the locked doc. **Failure handling for all §8 tests:** a failed check is fixed in the grammar, not in the test; the failing channel is identified from the confusion pattern; the **full** test re-runs (a fix that repairs one confusion by creating another is the normal failure mode of this kind of system). **Two consecutive full passes, on separate builds, close the test.**

---

## §9 Committee Notes

### 9.1 How each mandated blocker was resolved

1. **Kaleidoscope rationing.** §6.1 draws the line the task required: loose facets/fragments/subdivision = common vocabulary (telegraphs, organ, UI, standard abilities); **assembled radial mirrored mandalas = rationed** (ultimates ≤1.5 s / max 1 at once, Anchor, Chorus, Shattering beats). Draft 2's permanent "mandala" gauge is re-specified as a **fragment/facet gauge**: the merged chest organ's 12 facets are non-mirrored, incomplete (gap at the base), with deliberately asymmetric accent placement (§2.0). The Overcharge "over-mandala" becomes a nested inner facet set; the Full "ghost mandala" becomes a non-assembled facet-shard expansion; the HUD Edge Mandala is cut (§5.3). Draft 1's telegraph interiors are renamed **role facet subdivision** and its "facet clock" becomes the **sector timer** — Draft 1's readability is untouched; only the reserved word is returned to the ration.
2. **Stance vs. role geometry.** Role owns ground-telegraph geometry outright (§1.4). Stance claims **no primitives on any surface**: Draft 2's geometry-family axis and Draft 1's per-role telegraph stance variants are both cut in full. Stance reads through exactly the three permitted channels — **motion direction** (Flow), **fill behaviour** (organ fill origin/direction + cascade direction), **rotation sense** (the organ's travelling brightness wave) — all character-hosted, so they can never collide with decal-hosted timing codes (§3.0). Direction codes are scoped by host: clockwise on a decal = §1 timing; clockwise on the organ = DPS. Tank's taunt loses its counter-clockwise timer claim (its chevrons already carry "pull in").
3. **Ground ring triple-booking.** The ground plane is telegraphs ONLY (channel-ownership table). Draft 2's Ground Halo is **removed as a carrier**; the sole remnant is a ≤1 s event echo of non-closed facet *stubs* inside the capsule footprint (<1 m — a radius band telegraphs never use) on Full-entry and spends. The Support "stand in my field" read is struck: stance implies no area, and any real ground extent is an ability with a §1 telegraph.
4. **Dynamic lights.** All three of Draft 2's passive-event lights are **CUT** — the Full flash, the standing Overcharge light, and the swap flash. No exceptions, no per-character light budget (§7.1). Full, Overcharge, and swap carry their moments on emissive intensity, shard behaviour, wave speed, and the accent flare — channels all three drafts already had. The committee adopted the task's direction over Review B's softer option (keep transient flashes as defensible ability-class events) because the locked doc's wording — "spent ONLY where a player ability is firing" — admits no draft-level exception; if JT wants a flash back, it returns as a recorded amendment to the lock (see §10, note after Q2).
5. **Reservoir Sigil vs. heart-core.** **Merged into one chest organ** (§2.0): centre chest, never obscured, all 12 sets, no per-set placement. Two channels on the same 12 facets — **fill = Radiance (§2), integrity/cracking = corruption (§4)** — with the two collision corners (Stage 0/Empty, Stage 3/Full) specified explicitly. Facet count fixed at 12 system-wide (Draft 2's 6-or-12 option cut). §7.3/§2.6 give "never obscured" an engineering mechanism (minimum screen size, late-pass depth policy, no-LOD-removal) instead of leaving it as an intention.
6. **PvP allegiance channel.** Specified in §1.7: **the hairline side** — inner hairline = friendly, outer hairline = hostile, on the double-line edge every Active telegraph already carries. Chosen over the reviewers' other candidates (origin glyph, edge-motion/rotation direction) because it is *static geometry*: it survives greyscale, blur, peripheral presentation, reduced-motion settings, and works identically on hero and Mist grammar. Interaction with corrupted-ally reads: **corruption never touches allegiance** — a Stage 4 ally keeps inner hairlines and pristine telegraphs (§1.10), an uncorrupted enemy shows outer hairlines despite casting the brightest clean light on the field; §8.3 tests exactly that pairing at ≥95%.
7. **Hitbox rule.** Completed Draft 1 §5.5 adopted **verbatim as binding** in §1.10, including its corollary that corrupted-Drifter telegraphs keep clean geometry at every stage — which also closes Draft 3's open telegraph-honesty question and resolves the Draft 1/Draft 3 contradiction (Review B B5 / Review A B-08) in favour of allegiance-grammar-always: a Mist *effect* telegraphs in Mist grammar and a hero *effect* in hero grammar at every corruption stage; stage modulates body and travel/impact VFX only. Draft 4's "facets breaking out of arrangement" is scoped to non-telegraphed corrupted effects (§6.3).

### 9.2 Also adopted from the reviews (beyond the seven blockers)

- **Polarity channel** (Review B §4 — no draft encoded stand-in vs. get-out): added as §1.8, with donuts (§1.9) as its special-case form; acceptance-tested in §8.2.
- **Damage-channel reservation** (Review A B-09): crack/fray/gaps/dashes reserved to Mist + corruption system-wide. Consequences executed: Fading loses dashes (uniform thinning instead); Conduit's edge becomes node-bridged/continuous; Empty loses its "broken ring"; DPS loses its "broken halo"; Overcharge strain carries no crack language; Draft 2's cooling hairlines are deleted so the gold hairline means *only* a sealed crack (§4.4).
- **Pulse/rotation disambiguation** (A S-04 / B S5): spatial pulse → Warning only; heartbeat rhythm → the organ (point-source, explicitly not an area oscillation); filling facet → brightness swell, not pulse; party-frame threat → steady glint. Registries in §7.7 prevent re-spending.
- **Motion-vocabulary and word lint:** spectrum-cycling core accents cut (A S-01); "pool/drip/splash/pour/spill" banned spec-wide (A S-02/N-04, B N3) — including Draft 4's Mist-ink definition and map wording ("ink-stained," not "pooled") and Draft 3's Thorn death ("lingers and is absorbed"); the scoped fade law replaces Draft 2's cross-system claim (A S-03).
- **Glitch-adjacent treatments cut, not renamed** (A S-06 / B S3/S6): Overcharge crown jitter → slow orbital instability; interrupt flicker/stutter → single snap-off-and-relight; Tank activation "stutter" → two-step settle; swap facet tumble → in-plane re-lock (the buildable version, §7.4 prototype 4).
- **Sharp-spark purity** (A S-05 / B S6): blunted sparks and ash motes cut; corruption on sparks = count, sinking direction, desaturation. Stage 4 afterimage and kintsugi seams re-costed as bounded exceptions (§7.2) instead of hiding under Draft 3's "no new systems" claim.
- **HUD architecture settled** (A B-07): one primary display per variable — Radiance = facet-quantised vessel; corruption = five-segment core glyph; other players = nameplate core pip; Draft 4's frame fray demoted to a stage-aligned flavour echo on the player vessel frame only. Draft 4's exception sprawl replaced by the two-class register (§5.6); the enemy-bar frayed cap is cut.
- **Hue budgets scoped** (A S-08 / B S9): Draft 4's 4-hue screen cap governs UI surfaces where it is enforceable; in-world accents are governed by per-effect ≤10% area + one set hue from a locked colour-blind-safe palette (§5.5). Draft 3's violet substitution reworded to desaturate-first (§4.2).
- **Roundness corrected** (A S-09): the ban is on *irregular/organic* curvature; clean geometric curves are neutral (Healer owns them in-world); UI's facet-cut corners stand as a UI signature on their own merits.
- **Stained-glass simile removed** from the Empty organ (§2.0); Draft 4 §4.5's "fuller colour" reconciled with its dominant-family rule (§6.5).
- **Hub softening cut** (A S-11): stages render identically everywhere; hub visibility is a binary JT decision (Open Question 5).
- **Timer simplification** (B S2): the contracting Warning edge is cut (Mist motion + false shrinking-hitbox read); the sector timer is the single timer channel. Sector count fixed at 8 (B S4/N1), which also answers Draft 1's open facet-clock question in favour of one learnable step size.
- **Draft 1 internal contradictions fixed** (B S12): Healer chain heals lose their ground links (Conduit link monopoly holds); cleanse facets invert in shape while the timer fills monotonically.
- **New gaps closed:** brightness-composition rule (§4.5 — layers, not multiplication, with a floor and a core-point exemption); unified quality-tier table (§7.5); photosensitivity/reduced-motion/reduced-flash provisions with named static fallbacks (§7.6); controller focus language (§5.3); swap-at-distance behaviour (§3.1); Power Set inheritance rule (§1.5); hub/social defaults (§7.8); boss-exception process settled as per-encounter JT approval with a standing alternative available if he prefers (Draft 1 Q4 — spec default: per-encounter, since XL/Warning exceptions are rare by construction); donut frequency settled as boss/elite-signature (§1.9).
- **Terminology lint** (A N-01/N-02/N-03, B N6/N7): "Bloom" = Healer grammar only (Full event → "the Full flare"; ultimate event → "kaleidoscope bloom," qualifier always attached; engine bloom → "glow pass"); "tick" = bar quartiles only (Draft 2's → "facet stubs," Draft 3's → "crack marks"); "fading" = telegraphs, "ghost" = bars; the readability rule stated in the locked phrasing everywhere, hue unnumbered.

### 9.3 What was cut from the drafts, and why (summary)

Ground Halo (triple-booked ground ring) · all three passive dynamic lights (locked doc) · the permanent character mandala, over-mandala, and HUD Edge Mandala (kaleidoscope ration) · stance geometry families + per-role telegraph stance variants (role owns geometry) · Draft 1's contracting Warning edge, dashed Fading edge, variable sector counts, per-ability accent hues, Tank counter-clockwise taunt timer · Draft 2's cooling hairlines, interrupt flicker, crown jitter, shard-"fall" wording, cross-system no-fade claim, per-set facet counts and sigil placements · Draft 3's decayed telegraphs and telegraph ramp-in (hitbox rule), blunted sparks, ash motes, spectrum-cycling accents, hub brightness softening · Draft 4's enemy-bar frayed cap, global combat hue cap, independent corruption-fray tiers, "single exception" framing. In every case the cut removed a *second meaning on an owned channel* or a *locked-doc violation* — no draft's core system was cut.

### 9.4 What the committee overruled

- **Review B's B6 compromise** (keep transient Full/swap flashes): overruled in favour of the task direction and the locked wording — all passive lights cut (§9.1.4).
- **Draft 1's completed-draft authority on two points:** its contraction timer and dashed Fading edge were in the *completed* §§0–8 text, but both spend channels the locked readability system cannot spare (Mist motion; damage language), so the committee cut completed text, not just truncated-draft text. Flagged here so JT sees the deviation explicitly.
- **Draft 4's minimap question:** the committee set a default (minimap stays functional in corrupted zones) rather than spending one of JT's eight questions on it (§5.8). JT can flip it with a word.
- **Draft 3's death-residue question:** settled by spec (no residue — §4.3) rather than sent to JT; the "always can return" promise reads cleaner absolute, and residue can be added later without breaking any other rule.

---

## §10 Open Questions for JT

Eight questions genuinely need JT's decision. Everything else in the drafts' 23+ raw questions was settled by the spec (with recommendations recorded in §§1–9) or is answered by the locked doc. Each question carries the committee's recommendation.

1. **Kaleidoscope sacredness — confirm the ration.** §6.1 rules that assembled mandalas are reserved events (ultimates, Anchor, Chorus, story beats) and that telegraphs/gauges use loose facets only. This is the committee's reading of your locked layer jobs + the R01-without-rainbow ruling. If you instead *want* the mandala as an everyday character element, §6 falls and the ultimate-bloom crescendo falls with it. **Recommendation: confirm the ration.**
2. **Overcharge mechanics.** Cap (150% assumed), who can access it (all sets/stances, or a specific mechanic — e.g. Conduit-only, or Support-converts-overflow), and does it decay, convert, or hold until spent? The visuals for all three decay answers are specified (§2.1); the nested inner facet set should not be built until this lands. **Recommendation: universal access, 150% cap, slow decay — it keeps the strain read meaningful without a second resource system.** *(Related, not a separate question: if you want the Full-entry moment to have a real dynamic light flash despite §7.1, that is an amendment to your locked lighting rule — say so explicitly and it will be recorded as one, capped at one transient flash ≤0.15 s.)*
3. **Stance-swap gameplay timing.** Instant, cast-timed, cooldown-gated, or combat-locked? The 0.8 s visual (§3.1) is drafted cosmetic-only and never gates input. If the swap should be *a decision with weight*, a longer ceremonial version (1.2–1.5 s, bigger Flip phase) is available. **Recommendation: instant-in-gameplay with a short cooldown; keep the 0.8 s cosmetic ceremony.**
4. **Enemy state fidelity in PvP.** §1.7/§4 specify that opponents show Radiance and corruption in-world at full fidelity, and §8.3 tests it. Do you also want the **Mistworn nameplate glyph** on Stage 4 Drifters in PvP (an honest warning to opponents — that also paints a target)? **Recommendation: full in-world fidelity, NO Mistworn glyph — the silhouette + core-point read is the designed tell, and the glyph double-punishes the player already carrying the darkest read on the field.**
5. **Hub visibility of corruption.** Does the ladder show in the social hub/city? Showing it makes corruption a public identity (rich social play; a real stigma/bullying vector). Hiding it (everyone reads In Tune in the hub) makes the hub a sanctuary but breaks continuity. §4.4 already rules out the softened middle option. **Recommendation: show it true — the ladder's whole design promise is that stages are stable and readable, and a sanctuary that lies about your body teaches players the read can't be trusted anywhere.**
6. **Retune as an active verb.** Is the deliberate channeled Retune (a short out-of-combat ritual, §4.4) a real gameplay verb, or is recovery purely passive (stop using Mist + light exposure)? The Retuning visuals work for both; the facet wave is timed around a channel. **Recommendation: build the verb — redemption as a performed act is the ladder's best story beat, and the visuals are already specified.**
7. **Conduit flow identity.** §3.0 reserves inward-streaming for Support stance and gives Conduit a lateral/through-flow set signature. This constrains all 12 Power Sets and is needed before Power Set design proceeds. Does that fit your Conduit fantasy? **Recommendation: confirm — the alternative (Conduit owns inward flow) permanently breaks the Support read on one role in twelve.**
8. **Stage naming.** Diegetic names (In Tune, Fraying, Ink-Touched, Unravelling, Mistworn-Shadowed) in player-facing UI, with plain-English subtitles only in settings/codex — or subtitles everywhere? And should the Citizen ladder's other names rhyme with the Drifter ladder's beyond the shared "Fraying"? All names are placeholders pending your naming pass regardless. **Recommendation: diegetic names in UI, subtitles in codex only, and let "Fraying" be the only shared word — one echo is a motif; five is a rhyme scheme.**

*End of spec. Companion documents: the locked Prism Cel design system (`docs/DESIGN-SYSTEM-AND-RENDERS.md`) governs wherever this spec is silent; the four source drafts and two cross-reviews are preserved in `drafts/visual-language/` as the record of how this synthesis was reached.*

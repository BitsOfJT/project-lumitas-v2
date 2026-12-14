# LUMITAS — Phase 0 Commit Package MANIFEST

**Staged:** Dec 14, 2026 (~01:30 CST). **Status: STAGED LOCALLY ONLY — nothing pushed, no git touched, Mac not contacted.**
**Target repo:** `BitsOfJT/illumitar` · **Target branch:** `phase-0-worldbuilding` ONLY (repo head `34e6117`, WS2 docs) · **Never main — JT merges PR #2 himself.**
**Package root:** `~/workspace/lumitas-phase0-package/`

This package consolidates the five earlier staging notes
(`repo-staged-2026-12-13-2142`, `-2312`, `repo-staged-2026-12-14-0012`, `-0042`, `-0105`
in `~/workspace/goals/lumitas-rpg/hidden_files/`), which remain the run-by-run record.

## Files in this package

| # | Package file | Repo destination | Source | Status |
|---|---|---|---|---|
| 1 | `docs/world-bible/covenant-of-the-spark.md` | `docs/world-bible/covenant-of-the-spark.md` | `~/workspace/lumitas-ws3-package/covenant-of-the-spark.md` | Staged copy; no sweep changes needed (0 "Thorn" hits) |
| 2 | `docs/world-bible/the-mistworn.md` | `docs/world-bible/the-mistworn.md` | `~/workspace/lumitas-ws3-package/thorn-pact.md` | Staged copy, **renamed + swept** (see Sweep log) |
| 3 | `docs/world-bible/free-drifters.md` | `docs/world-bible/free-drifters.md` | `~/workspace/lumitas-ws3-package/free-drifters.md` | Staged copy; no sweep changes needed |
| 4 | `docs/world-bible/power-set-roster-12.md` | `docs/world-bible/power-set-roster-12.md` | `~/workspace/lumitas-ws3-package/power-set-roster-12.md` | Staged copy, swept; Dec 14 addendum verified present (see Verification) |
| 5 | `docs/world-bible/illumous-visual-language.md` | `docs/world-bible/illumous-visual-language.md` | `~/workspace/lumitas-ws3-package/illumous-visual-language.md` | Staged copy, swept incl. stage-name proposal |
| 6 | `docs/world-bible/the-anchor-districts.md` | `docs/world-bible/the-anchor-districts.md` | `~/workspace/lumitas-ws3-package/the-anchor-districts.md` | Staged copy, swept |
| 7 | `docs/world-bible/bestiary.md` | `docs/world-bible/bestiary.md` | `~/workspace/lumitas-ws3-package/bestiary.md` | Staged copy; §8 **annotated** superseded (not rewritten) |
| 8 | `docs/world-bible/glossary.md` | `docs/world-bible/glossary.md` | `~/workspace/lumitas-ws3-package/lore-glossary.md` | Staged copy, swept; flags 6–7 annotated resolved/staged |
| 9 | `docs/world-bible/glossary.html` | `docs/world-bible/glossary.html` | `~/workspace/lumitas-ws3-package/lore-glossary.html` | Staged copy, stage name swept (standalone HTML, no external assets) |
| 10 | `docs/DESIGN-SYSTEM-AND-RENDERS.md` | `docs/DESIGN-SYSTEM-AND-RENDERS.md` | `~/workspace/lumitas-repo-package/docs/DESIGN-SYSTEM-AND-RENDERS.md` | Staged copy, unchanged. **Known gap:** its internal index table still covers only R01–R06 (+ scattered R07–R40 mentions); the full R01–R82 index is file #12 below |
| 11 | `docs/NEON-BRIEF-power-set-renders.md` | `docs/NEON-BRIEF-power-set-renders.md` | `~/workspace/lumitas-ws3-package/NEON-BRIEF-power-set-renders.md` | Staged copy, unchanged (working brief for the R57–R82 renders; also already on the Mac at `~/LUMITAS-Dev/`) |
| 12 | `assets/design-renders/RENDER-INDEX.md` | `assets/design-renders/RENDER-INDEX.md` | Compiled from `~/workspace/lumitas-renders/` + staging notes + Dec 14 render coordinator reports | **New file.** Index of R01–R82 with one-line descriptions and flags. Binary `.webp` files are NOT in this package — they are copied from `~/workspace/lumitas-renders/` into the Mac checkout at landing |

**Not included (deliberately):** the WS3 committee draft/review files under
`~/workspace/lumitas-ws3-package/drafts/` (working material, not landing docs — the roster doc
references `drafts/power-sets/`; land them separately only if JT wants the full audit trail),
`glossary-part-a.md` / `glossary-part-b.md` (merged into the glossary), and the
`media-generation-*` artifacts in the renders folder.

## Dec 14 rulings applied inside the staged copies (originals untouched)

### (a) Rename sweep — "Thorn Pact" → "The Mistworn"
Applied to staged copies #2, #4, #5, #6, #8, #9. Verified: **zero** occurrences of "Thorn Pact"
remain in any staged doc. Details:
- `thorn-pact.md` lands under its new name: **`docs/world-bible/the-mistworn.md`**.
- Corruption stage name **"Thorn-Shadowed" → "Mistworn-Shadowed"** (visual-language §4 incl.
  the "THORN-SHADOWED" heading, glossary entry) — **PROPOSED rename, flagged: JT has not ruled
  on the new stage name.** It is a placeholder either way.
- "Thorn Wisp(s)" → "Mistworn Wisp(s)"; the proposed PvP "thorn nameplate glyph" →
  "Mistworn nameplate glyph" (visual-language open question 4 — the recommendation against
  the glyph is unchanged).
- **Deliberately NOT swept** (would falsify the record or break a rule statement):
  the cut set name "Thornbound" (roster cut table); prohibition lines ("no thorn/plant/bramble
  theming"); the glossary's historical "(formerly Thorn Pact)"; internal draft-attribution
  shorthand in the visual-language lint notes ("Draft 3's Thorn death", "almost Thorn",
  "Drifter-vs-Thorn" test name); and the descriptive edge wording "thorn protrusions with hard
  points" in the Mistworn differentiator table (§4.3) — **flagged here** because it sits
  uneasily next to JT's no-thorn-theming rule; JT/landing editor may want it reworded.
- Render filenames R48 (`R48-thorn-wisp-design.webp`) and R50 (`R50-thorn-wastes.webp`)
  predate the rename and are NOT renamed in this package.

### (b) Roster addendum — verified present and consistent
`power-set-roster-12.md` carries all eight Dec 14 rulings at the top (01:12–01:22 CST):
Stasis → Conduit controller; new lifesteal Mist-variant Healer; Hollow **cut** → roster back to
**12 sets (4/4/4)**; starting three **Bulwark / Mender / Stasis** (ladder swap, ruling 7);
and ruling 8's model correction — **"the Mist class" is not a standalone set: it is the
dark/corrupted variant of each of the 12 sets** — which supersedes ruling 5's "Shackler is the
Mist class" framing and may make the ruling-7 swap moot (unruled). The committee body below the
addendum still shows the pre-ruling table (Stasis as Healer row 8, Hollow as row 12); the
addendum explicitly supersedes those rows. **Inconsistency noted, not silently fixed** —
rewriting the committee table is a landing-editor decision.

### (c) Bestiary §8 — annotated, not rewritten
A supersession note is inserted directly under the §8 heading: JT's Dec 14 ruling settles the
Eclipsed Sovereign as a **blend of Options 1 + 3** — a Guardian who struck the severing as an
act of mercy and was unpatterned by the act, becoming the **first unpatterned**. The five
options and the "NOT CANON — OPTIONS ONLY" banner remain in place below the note, retained
for the record. Still unsettled inside the ruling (noted in the annotation): whether anyone
is still *in* him, and whether he knew the full cost.

## Open questions that travel with this package
1. **AGY world-bible draft — UNRULED.** The AGY branch's `docs/world-bible/` draft (deity
   "Oriel the First Prism", Sovereign's former identity "Vaelor", sectors The Gilded Span /
   The Bloomwake / The Pale Verge) conflicts with canon ("the King, not a god") and is NOT in
   this package. JT must sign off / edit / reject before any vault fold-in.
2. **Turned Citizen reversibility — OPEN.** Dec 14 settled the ends (Drifters always return;
   the fully Unpatterned Mistworn never do). Whether a Turned *Citizen* can be brought back is
   still unaddressed (glossary flag; bestiary §2 territory).
3. **Anchor ratifications — OPEN.** From `the-anchor-districts.md`: Rootward's player
   purpose, the Party Board seam (South Landing / Wayfarer Deck), gate-only travel via
   resonance gates at South Landing, and the committee-invented landmarks (Hearth of the
   First Pattern, the Breakers' Keel, the Unfinished Arch, the Unlit Gate) all await JT.
4. **Render verdict flags awaiting JT:** **R48** (thorn-like crown — regenerate smooth?),
   **R53** (deep-blue accent overtook Bulwark's core), **R54** (leafy green sprigs on Mender —
   possible redo), **R59** (baked-in caption text — redo candidate), **R78** (baked-in
   "LUMITAS" watermark), **R79** (ticked sigil ring could read as a clock face), plus the
   **heart-shape core drift** in R67/R71 (cores render as literal heart shapes instead of
   angular geometric crystals) and minor flags on R58/R60/R62/R76 (solid/armored figures,
   ribbon-curved beam). R23's enemy-type "Drifter" name collision also stands.
5. **"Mistworn-Shadowed" stage name** — proposed in this sweep, not JT-ruled (see (a)).
6. **Committee open questions ride inside their docs:** Covenant (5), visual language (8),
   bestiary (incl. whether anyone is still in the Sovereign), Free Drifters' Deck-berth
   question, roster dark-variant access mechanics (Phase 1), and the glossary's remaining
   contradiction flags.
7. **Design-doc index gap:** `DESIGN-SYSTEM-AND-RENDERS.md` (file #10) still indexes only
   R01–R06 in its own table; file #12 carries the full index. At landing, either merge #12
   into #10 or keep both — landing-editor call.
8. **FishNet license check** is still owed before Phase 2 (not a Phase 0 commit blocker).

## Landing procedure (when JT is at the Mac)
1. On the Mac, in the working clone `~/illumitar-push` (already on `phase-0-worldbuilding`),
   pull the branch and confirm head is at/after `34e6117`.
2. Copy this package's `docs/` and `assets/` trees into the clone at the repo destinations
   in the table above. Copy the 82 canonical `R*.webp` files from
   `~/workspace/lumitas-renders/` into `assets/design-renders/` (md5-verify after transfer;
   exclude `media-generation-*` files). Run the copy through the standing orchestration
   chain: **JT → Bandit → Neon (Antigravity) → AGY**.
3. Review the staged diff in the clone (this package's Sweep log is the change summary).
4. **Two-auditor gate (JT's standing order):** two independent auditor subagents — one
   scope/diff, one security/behavior — must BOTH explicitly PASS on the staged package
   before the push, and again on the pushed state after it. FAIL, concern, or silence
   blocks the landing.
5. Push to `phase-0-worldbuilding` only. **JT merges PR #2 to main himself** when Phase 0
   is finalized. No agent touches main.
6. After landing: mirror the same docs into the Obsidian vault
   (`~/Documents/LUMITAS-World-Bible/`) and update the tracker Space; retire the five
   staging notes into the goal's hidden files as the historical record.

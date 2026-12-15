# Power Sets — Project Lumitas V2 (Synthesis)

Swarm synthesis, Dec 15, 2026. Three independent drafters (light-first,
mist-first, arena-first) each wrote six fresh sets; V1 sets were banned and
none were reused. This document is the committee's merge: one recommended
starting trio, a bench of everything else worth keeping, and the open forks
that are JT's to call. **Proposals only — every name below is a working
label; JT does the final naming pass.**

Design law carried through all three drafts, and treated as settled here:
abilities layer on top of the weapon triangle (block / block break /
lunge-interrupt), never replace it; knockdowns come from weapon reads;
every ability has a flat geometric ground telegraph readable at isometric
distance; light reads white-gold and expanding, Mist reads frayed black ink
and diminishing. No hearts, no nature theming, no glitch.

---

## 1. Recommended first three sets — the Phase 3 prototype trio

Picked for strength *and* for how hard each one stress-tests the core
thesis: abilities sit on the weapon triangle, they don't substitute for
it. Together the trio touches every leg of the triangle — walls answer to
block break, the heal beam is prey to the lunge, and the Conduit's marks
reprice block and lunge without ever overriding a read. If this trio plays
as "the Phase 1 mind game with texture," the thesis holds for everything
on the bench. If it doesn't, it fails here, cheaply, first.

### TANK — "Wallwright" · verb: WALL *(draft 1)*

- **Sunwall** — raises a solid golden wall segment at a target spot for a
  few seconds; blocks movement and projectiles for both teams (ground
  rectangle fills with gold ~0.4s before the wall snaps up).
- **Closing Gates** — two parallel walls slide inward on a lane; enemies
  caught in the pinch are shoved to the center line and slowed.
- **Citadel Ring** — a circular wall closes around the Wallwright; allies
  inside take reduced damage and the ring has its own health pool.
- **Mist twist — "Blightwall":** ink slabs, porous (projectiles leak
  through at reduced damage) but draining — everyone standing near one,
  friend or foe, slowly loses health to it.

*Why it tests the thesis:* the walls inherit the weapon rules outright — a
block break shatters a wall, a lunge into one stops dead — so every cast
is simultaneously the isometric-readability test and the
abilities-plug-into-the-triangle test. It's also the cheapest geometry in
any draft: boxes and a fill timer.

### HEALER — "Lumenlace" · verb: MEND *(draft 1)*

- **Mendbeam** — a channeled golden beam to one ally, healing over time;
  line of sight required, and the beam is visible to everyone — the heal
  announces its own target.
- **Triage Nova** — a burst heal radiating outward, strongest at the
  center, weaker at the rim; the panic button.
- **Lifeline Lattice** — links up to three allies plus the healer;
  damage to any linked ally is partly redistributed across the link,
  which also ticks a small heal; breaks if allies stray too far apart.
- **Mist twist — "Siphonlace":** the beam inverts, draining an enemy and
  piping a portion to the most-hurt ally; the lattice becomes a siphon
  web over enemies, who share a portion of all damage any of them takes.

*Why it tests the thesis:* the beam is a channel, and channels are prey —
a lunge interrupts it — so the healer's survival game *is* the weapon
game (peek, block, reposition), while the lattice reprices her whole
team's reads: linked allies can block late, which makes enemy block
breaks riskier. Healing you can see is also what makes Phase 3's
done-condition — target selection changing who wins — legible in a 3v3.

### CONDUIT — "Tripwire" · verb: MARK *(draft 3)*

- **Tripwire** — lays a near-invisible line of light between two floor
  points (max two active); an enemy crossing it is marked and briefly
  slowed, and the wire breaks. Hair-thin, but the floor is always on
  screen in isometric view — "I wasn't looking" is a fair death.
- **Marked for Collection** — consumes all marks: each marked enemy's
  next block is weakened (block breaks land faster against them) for a
  few seconds. No damage.
- **Lattice Snare** — a diamond-grid floor patch; enemies standing in it
  have their lunge distance shortened. The lattice catches lunges, it
  doesn't forbid them.
- **Mist twist — "Tripwire, Inked":** wires mark the crosser's *nearest
  teammate* instead; collection inks marked enemies' combos so their next
  finisher sheds an ink trail that damages their own allies standing in
  it — friendly fire as a control effect.

*Why it tests the thesis:* Tripwire is the purest statement of the
layering answer in any draft — don't change the triangle's rules, move
its prices. It never stuns, never breaks a block itself; it makes blocks
cheaper to break and lunges shorter for a visible, timed window the
enemy can play around. It is also the cheapest set in all three drafts to
build: floor decals, a mark state, two timers.

---

## 2. The bench — everything else worth keeping

One line each, grouped by role. Near-duplicates across drafts are merged
into single entries noting both parents.

### Tanks

- **Pale Gate** *(draft 3; wall-Tank sibling of the trio's Wallwright)* —
  hex-segment wall that must be walked around or block-broken, a rooted
  anchor stance protecting allies in its hex, and a wall-slam finisher;
  fold its Cornerstone stance and Closing Door slam into Wallwright's
  family as alternate abilities rather than a second wall Tank.
- **Skyhook** *(draft 1)* — PIN: falling light pillars that root, a
  channeled push-beam that baits lunges, and a pillar row as team cover;
  Mist "Gravehook" inverts the beam into a draining pull-tether.
- **Ledger** *(draft 3)* — ABSORB: a riskier second block that banks
  absorbed hits as charge (block break empties the bank), spent on one
  heavy strike whose class visibly escalates to block break at full
  charge; the weapon triangle wearing a power set.
- **SMOTHER** *(draft 2)* — a dome that eats enemy abilities crossing its
  edge and banks what it swallows as armor; clean mirror "The Hearth"
  catches damage and spends it sheltering allies. Also a prototype
  candidate — see §5.
- **UNRAVEL** *(draft 2)* — armor-shred cone, a snap-tether that only
  punishes an enemy who chooses to run, and a mark that charges *only*
  when weapon counters knock its victim down; clean mirror "The Weaver"
  binds and shields instead. Feeds on reads, creates none.

### Healers

- **Corona** *(draft 1)* — RADIATE: a walking aura healer who must stand
  in combo range to work — rhythmic pulse heals, a delayed dawn-burst
  that cleanses, and a dash leaving a healing light-ribbon; Mist
  "Eclipse" inverts the aura into a damage ring that feeds her.
- **Relay** *(draft 3)* — TRANSFER: a public damage-routing link between
  two allies (it breaks when either endpoint is knocked down, so the
  weapon game is its dispel), a hopping triage heal, and a telegraphed
  dash-line rescue that begs to be lunged.
- **Vigil** *(draft 3)* — PREPAY: every heal is cast before the damage —
  threshold wards that burst into heal + shield, a self-costing refresh,
  and a visible once-per-fight down-prevention ward the whole arena plays
  around; blocking well starves it, which keeps it honest.
- **DIM** *(draft 2)* — banks the enemy's *denied* healing as "gloom" and
  spends it as damage; clean mirror "The Dawnkeeper" banks light from
  allies landing combo hits and pays it out as burst heals — in both
  forms, the weapon game is literally the healing engine.
- **ECHO** *(draft 2)* — stores the fight's recent violence (Mist "The
  Wrong Echo") or generosity (clean "The Answerer") and replays it:
  reprisal marks that punish focus fire, delayed copies of damage or
  heals, and zones that answer every cast or combo finisher with a pulse.

### Conduits

- **Latticebind** *(draft 1)* — BIND: a rooting skillshot chain, a net
  that slows and cuts dash/lunge distance, and an X of light that snaps
  shut into a stun; a rooted enemy cannot block, so it manufactures
  guaranteed weapon exchanges — the hard-control pole of the Conduit
  debate (see §4).
- **DIVERT** *(draft 2)* — board control as ink "The Silt" / light "The
  Confluence": a lane wall (merged family with the wall Tanks above, but
  its signature is the rest of the kit), a zone that strips the interrupt
  property from enemy lunges crossing it — or extends ally lunges in the
  clean form — and a point that bends projectiles. Never touches a health
  bar; edits the geometry the triangle is played on.
- **The decoy Conduit** *(merged: DECEIVE, draft 2 + Shell Game,
  draft 3)* — one set, two parents: a decoy that baits the two most
  committal buttons in the game (block break and lunge) and a position
  swap with it. Draft 2's forgery is never perfect — frayed ink edges are
  the tell; draft 3 adds animation-swap misdirection under a visible
  honesty flag and a learnable inverted-light tell. Build one, with both
  drafts' fairness tells combined — see the fork in §4.
- **"Slant"** *(draft 1, renamed — see §3)* — REFRACT: a mirror Conduit
  whose prism field bends projectiles and beams entering it to a fixed
  exit angle, plus a fracturing blind burst; its decoy overlaps the
  merged decoy Conduit above, so the field and the burst are what this
  entry keeps. Mist "Blackmirror" reflects incoming fire back as draining
  ink versions of itself.

---

## 3. Naming flag — "Refractor" renamed

Draft 1's mirror Conduit was labeled **"Refractor" — a V1 set name, and
JT banned V1 reuse for V2.** The concept (bending light and light-made
things around corners) is fresh and worth keeping; the name is not. In
this synthesis the set appears under the fresh working label **"Slant"**
(§2, Conduits). Like every label here it's a placeholder — JT names it
for real in his naming pass — but the V1 label does not carry forward.
No other label in the three drafts reuses a V1 set name.

---

## 4. Open choices for JT

**Fork 1 — What is a Mist variant: one rule flip, or a different kit?**
Draft 2 designs every set corrupted-first and derives the clean form as
the *same kit with one rule flipped* (eat vs. shelter, deny vs. bank).
Drafts 1 and 3 give each set a bespoke twist that sometimes changes the
kit's shape (porous draining walls, marks that jump to teammates). The
flip model is far cheaper to build and guarantees a player who knows one
form can read the other — but the bespoke model makes the Mist version
feel like a genuinely different character. This also answers the combat
notes' open question: under the flip model, a Mist variant almost never
changes its set's place in the role triangle; under the bespoke model,
it can.

**Fork 2 — Adopt draft 3's role-shape telegraph language as global law?**
Draft 3 assigns every role a shape family — Tank = hexagon, Healer =
circle + lens shards, Conduit = diamond + lattice — so a spectator can
name the role from the floor pattern alone. Drafts 1 and 2 use freeform
geometry (rectangles, rings, fans, X's) chosen per ability. Making the
shape language law means re-skinning several bench telegraphs (Wallwright
keeps its rectangles only if rectangles become a Tank exception), but it
is the single biggest readability lever in the whole package — and
readability at isometric distance is the game's stated law.

**Fork 3 — How much hard control may a Conduit have?**
Latticebind roots and stuns: a landed bind makes the next weapon exchange
a certainty instead of a guess. Tripwire never overrides a read — it only
reprices blocks and lunges. Both claim to honor the triangle; they can't
both be the template. If hard control exists at all, every other set gets
balanced against it, and the Phase 1 mind game gains a "skip the guess"
button on a cooldown. If it doesn't, Conduits stay as texture on the
weapon game — safer for the thesis, possibly less exciting to play.

**Fork 4 — Do deception sets ship in the first wave, and under what
fairness bar?**
All three drafts independently built a decoy/deceive Conduit, which says
the idea is load-bearing for the fantasy — and all three also flagged it
as the fairness risk: a tell that can't be read at full combat speed
turns the read game into a coin flip. Options: ship the merged decoy
Conduit early with the strictest combined tell (frayed edges + inverted
light + honesty flag), or bench all deception until the readability law
is proven by simpler sets and add it once players trust the floor.

---

## 5. Prototype pick — the committee's lean

The three drafters split three ways on what to build first. Their
arguments, briefly:

- **Wallwright** *(draft 1's pick)*: the only set whose core ability runs
  both risky tests on every cast — the fill-in rectangle telegraph *is*
  the readability test, and "block break shatters the wall" *is* the
  triangle-integration test. Cheapest geometry in the game (boxes and a
  shader), and a wall visibly relocates a fight, so Phase 3's
  done-condition — composition changing who wins — can be *seen* in the
  first playtest, not inferred from meters.
- **Tripwire** *(draft 3's pick)*: the cheapest possible test of the
  single riskiest open question — how abilities sit on the weapon
  triangle without replacing it. Its whole kit is the proposed answer
  (move prices, not rules) and it needs no new tech: floor decals, a mark
  state, two timers. If playing against it still feels like the Phase 1
  mind game with texture, the thesis holds for every set built after it;
  if abilities feel like they're playing the game instead of the players,
  this is the fastest, cheapest way to learn that.
- **SMOTHER** *(draft 2's pick)*: the readability proof for the entire art
  thesis in one ability — one dome, two meanings, contracting frayed ink
  vs. radiant gold. It plugs straight into the Phase 1 bot and block game
  with no new systems, and its Mist twist is a single rule flip on an
  identical kit, so it tests whether "same soul turned" actually *feels*
  different — the question every variant in the game depends on.

**Committee lean: build Tripwire first.** *(A lean, not a ruling.)* The
layering question is the foundation under all eighteen concepts: if
abilities can't touch the triangle without breaking the mind game, no
other set's design survives contact, and Tripwire falsifies or confirms
that faster and cheaper than anything else on the table. Wallwright is
the consensus second build — it's the trio's Tank anyway, and its wall
runs the readability test Tripwire doesn't. SMOTHER's variant-flip test
matters most once there's a proven base kit to flip, so it goes third —
but if JT would rather prove the Mist system before the Conduit layer,
swapping SMOTHER and Tripwire costs little; both are cheap, and the
argument is about which unknown retires first.

---

*Sources: `docs/powerset-drafts/draft-1-light.md`,
`docs/powerset-drafts/draft-2-mist.md`,
`docs/powerset-drafts/draft-3-arena.md`; constraints from
`docs/combat-notes.md` and `docs/roadmap.md` Phase 3.*

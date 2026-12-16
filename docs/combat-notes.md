# Combat Notes — Project Lumitas V2

JT's grill-session notes, Dec 14, 2026. Seed document for the new repo
(`BitsOfJT/Project-Lumitas-V2`). These are design direction, not final spec.

## Game shape (context for the combat design)

- DCUO-style MMO-lite: a central social hub where everyone hangs out.
- Destiny-style open farming pockets — you run into other players out there,
  but sparsely, never crowds.
- Most dungeons are instanced.
- **Arena PvP is a focal point** — 3v3, 5v5, and other variants.
- Camera: isometric (Lost Ark-style) is the current lean; third-person
  over-the-shoulder is not ruled out but is not the default assumption.
- **Camera ruling (JT, Dec 15, 2026):** the isometric camera must support
  **full 360° rotation** (orbit freely around the character) and **variable
  zoom** — pull out for tactical view, push in close to admire the character
  and their gear. Fixed-angle isometric is NOT enough.

## What JT wants from DCUO's combat

The thing DCUO gets right is **rock-paper-scissors at two nested levels** —
every fight is reads and counters, not just damage races.

### Layer 1 — Role rock-paper-scissors

The roles themselves counter each other, so team composition and target
selection matter before a single button is pressed.

- DCUO's reference version (PvP): **Tank beats Controller, Controller beats
  Healer, Healer beats Tank.** V2's roles (Tank / Healer / Conduit) map onto
  this triangle — exact counter relationships are ours to tune, but the
  triangle itself is the point.
- **DPS sits outside the triangle (JT's ruling, Dec 15, 2026).** Every set
  has a DPS stance; a player in DPS stance is **neutral against all three
  roles** — no passive buff against any of them, and no passive debuff
  against any of them. The triangle governs role-vs-role only; DPS trades
  the triangle's edges for raw damage.
- **The triangle is an edge, not a verdict (JT's clarification, Dec 15,
  2026).** "Beats" is shorthand only: each leg grants a *slight advantage*
  over the next role, never an auto-win — a Tank can still beat a Healer
  on skill. Design and UI language should say "advantage," not "beats,"
  wherever the player sees it.

### Layer 2 — Weapon combat rock-paper-scissors

Weapons have **combo chains** (input sequences that build into finishers),
and wrapped around them is a second counter triangle:

- **Block** — hold block against someone's combo and the attacker gets
  **knocked down / stunned**. Block beats combo offence.
- **Block break** — if someone is turtling in block, a block-break attack
  **breaks the block and stuns them**. Block break beats block.
- **Interrupt / lunge** (the third leg that completes DCUO's triangle) —
  lunging at someone mid block-break or ranged attack interrupts them and
  puts them on the ground. Interrupt beats block break.

**Block breakers are class-signed, shockwave-shared (JT, Dec 15, 2026).**
Each class has exactly ONE block breaker, with a distinct animation per
class but the same shockwave effect, so no matter the class, seeing that
shockwave tells you it's a block breaker and you have your window to
counter it (lunge/combo):

- **Tank:** a giant foot stomp — ground shockwave. Big, bruiser read.
- **Healer:** both hands thrust out — shockwave from the hands.
- **Conduit:** a spin into a dagger throw; the shockwave fires after the
  dagger releases. The spin is the tell.

So at every moment in a fight both players are asking: is he going to combo,
block, or break? Reading wrong gets you stunned; reading right is the win
condition. That mind-game loop — not ability spam — is the core feel V2's
arena combat is being built around.

### The two bars, and the Conduit class chassis (JT, Dec 15, 2026)

DCUO runs two bars per player: **Health** and **Power**. Lumitas keeps the
shape and renames the second bar: it's **Light energy** on the Light side,
**Mist energy** on the Mist side. Powers are paid for out of that bar.
**Every class in the game has both bars** (JT clarification, Dec 15, 2026) —
the split is about whose job each bar is: **Healers own the Health bar;
Conduits own the energy bar.**

The **Conduit class is the battery for it** — the DCUO Controller chassis,
shared by ALL THREE Conduit sets as the class's core mechanic:

- **Restore the team's energy bar** — feeding Light/Mist energy back to
  allies so they can keep casting. ("Healing" the energy bar, not health.)
- **Buff your team, debuff the other team.**
- **Crowd control.**

Every Conduit does all of that. The three sets differ by *emphasis*: the
trapper leans hardest into crowd control, the battery set leans hardest
into energy restoration and buffs/debuffs, and the third set (open) will
take its own leg. Set identities: `docs/powerset-identities/conduit.md`
(being drafted).

## Open questions (for later grill rounds)

- How do power-set abilities sit on top of the weapon triangle — do abilities
  have their own counter interactions, or do they inherit the weapon rules?
- Do the Mist (dark) variants change a set's place in the role triangle?
- Block / block-break in isometric view: how are reads telegraphed so the
  mind game stays fair at that camera distance?

## Feel reference — Flow Elements reel (JT, Dec 15, 2026)

JT's north-star for arena feel: https://www.instagram.com/reel/Dg8s473oH6v/ (@flowelementsgame — an Avatar-inspired bending duel game; a different game and system, reference for FEEL only, not mechanics). Three things he wants from it:

1. **Graphical level** — stylized but polished; bright open arena, clean silhouettes, effects that read instantly at speed. This is the readability/polish bar, not photorealism.
2. **Fluidity** — constant motion; neither fighter stands still; abilities chain back-to-back with almost no downtime.
3. **Amount of combat** — a duel that is near-constant action; dense exchanges, heavy environmental feedback (debris, splashes, terrain erupting — every hit visibly does something to the world).

Benchmark against the current design: the emanation law matches the footage exactly (abilities pour out of the benders' bodies). The tension is pace: our read-and-counter triangle (block / block break / lunge) can decay into bait-and-stare if counters force standing still — counters must be instant and mobile, movement never stops, cooldowns short. Kit density also matters: the reel's duel runs on many chained abilities, so Phase 3 kits need enough chain options to sustain exchanges. Adopt as an effects principle: every hit does something visible to the world.

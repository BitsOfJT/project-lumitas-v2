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

So at every moment in a fight both players are asking: is he going to combo,
block, or break? Reading wrong gets you stunned; reading right is the win
condition. That mind-game loop — not ability spam — is the core feel V2's
arena combat is being built around.

## Open questions (for later grill rounds)

- How do power-set abilities sit on top of the weapon triangle — do abilities
  have their own counter interactions, or do they inherit the weapon rules?
- Do the Mist (dark) variants change a set's place in the role triangle?
- Block / block-break in isometric view: how are reads telegraphed so the
  mind game stays fair at that camera distance?

# Weapons Draft C — The Simple Roster

*Angle: build cost and learnability. This is the roster a tiny team can
actually animate, balance, and teach — proposed for JT to decide from,
not a commitment.*

## The one rule everything hangs on

Every weapon uses the **exact same grammar**:

- Same three verbs, same inputs, same outcomes: **block** knocks down a
  combo attacker, **block break** stuns a blocker, **lunge** interrupts
  a block break.
- Same combo skeleton: a short chain (tap–tap–hold is plenty) ending in
  one finisher. Only the *timing, reach, and animation* change per weapon.
- Same rig, same base block / block-break / lunge animations for all five.
  A weapon is mostly a new set of combo swings layered on shared bones.

Learn one weapon and you can *read* all five. That is the whole pitch:
in an arena built on reads, a player who can't read the other guy's
weapon isn't losing a damage race — he's locked out of the game. Shared
grammar is not a shortcut, it's what makes the mind game fair.

Five weapons. Two short, one medium, two long. Each is best at exactly
one leg of the triangle and worst at exactly one — no all-rounders.

---

## 1. Prism Blade — short range

- **Combo identity:** the teacher. Fast, plain 3-hit slash chain into an
  overhead finisher. The rhythm every other weapon is a variation of.
- **Triangle:** best at **lunge** (shortest startup, honest gap-close —
  the interrupt new players land first). Worst at **block break** (its
  break is a slow, obviously-telegraphed charged slash; blocking players
  see it coming, which is the point — it teaches that breaks are a risk).
  Block is mid: quick to raise, standard window.
- **Arena job:** the duelist / roamer. Gets in, forces reads, punishes
  ranged players who get greedy with block breaks.
- **Build cost:** **lowest in the roster — this is the base kit.** Its
  swing set is the reference animation library the Maul slows down and
  the Spear borrows its recovery poses from. Build this first and three
  other weapons get cheaper.

## 2. Maul — short range

- **Combo identity:** slow two-handed overheads, two hits and a finisher
  that lands like a door slamming. Fewest inputs in the game; every
  swing is a commitment.
- **Triangle:** best at **block break** (the overhead shatter is the
  strongest, clearest break in the roster — if a Maul is winding up, you
  move or you lunge). Worst at **lunge** (short, slow, and whiffing it
  leaves the Maul player standing in the open — the roster's most
  punishable mistake). Block is mid but slow to raise.
- **Arena job:** the turtle-cracker. Exists so "just hold block" is
  never a strategy. In 3v3 it's the target everyone has to respect.
- **Build cost:** **low.** Reuses the Blade's two-handed grip and
  recovery set at ~60% speed with bigger arcs. No new rig, no projectiles,
  no special cases — the balance knob is just timing.

## 3. Light Spear — medium range

- **Combo identity:** pokes. A thrust chain that combos at arm's-length
  plus one step — it fights from the distance where isometric reads are
  hardest, and its long, linear thrusts are deliberately the most
  *readable* animations in the game to compensate.
- **Triangle:** best at **block** (the shaft parry has the most forgiving
  block window, and its reach means a successful block knocks the
  attacker down from further out — the defensive weapon). Worst at
  **block break** (its break is a mid-range shove-thrust with real
  travel time; a watching opponent can lunge it on reaction). Lunge is
  mid — long reach, average speed.
- **Arena job:** the zoner / lane-holder. Controls the space between
  the brawlers and the ranged players; the natural Tank-adjacent pick
  before power sets even enter the picture.
- **Build cost:** **medium, and it's the honest one.** Thrusts are new
  animations (the only genuinely new melee set after the Blade), but
  they're linear — cheap to animate, cheap to hitbox, easy to telegraph.
  Its lunge reuses the Blade's with a longer slide.

## 4. Light Bow — long range

- **Combo identity:** shot chains. Quick arrows combo at range; the
  finisher is a drawn, charged shot. The DCUO classic: range is power,
  and range is exposure.
- **Triangle:** best at **block break** (the charged shot *is* its break,
  fired from safety — the reason blocking against a Bow is a countdown,
  not a defense). Worst at **block** (a bow blocks badly: slowest raise,
  shortest window. A Bow caught in melee is supposed to run or lunge,
  not turtle). Lunge is mid and vital — it's the Bow's only answer to
  someone charging its charged shot.
- **Arena job:** the pressure player. Forces the other team to move,
  splits attention in 3v3, and is the first thing a Blade wants to hunt.
- **Build cost:** **medium.** One projectile type, one trajectory, no
  physics toys. Aim and release reuse the shared ranged upper-body set
  the Staff also uses. The real cost is telegraph tuning (the charged
  shot must read at isometric distance), not assets.

## 5. Prism Staff — long range

- **Combo identity:** slow bolts. A deliberate two-beat cast chain —
  bolt, bolt, burst finisher. The fewest, slowest, heaviest ranged
  attacks in the roster.
- **Triangle:** best at **block** (its block is a small light barrier —
  the most forgiving block in the game, the ranged weapon a beginner can
  survive on). Worst at **block break** (its break is a long channel
  that practically begs to be lunged; using it is a team play, not a
  solo one). Lunge is mid-short — a hop-step, not a dive.
- **Arena job:** the anchor. Holds a point, trades from behind its
  barrier, and punishes teams that ignore it. The natural Healer /
  Conduit-adjacent pick once roles land in Phase 3.
- **Build cost:** **medium.** Shares the Bow's ranged aim set and
  projectile system (bigger, slower bolt, different color of light).
  The barrier is one shader-led effect — which fits the game's
  deliberately light, shader-first art direction.

---

## What I deliberately left out — and why

- **Dual wield / twin blades.** Double the swing animations, half the
  readability. Two weapons in the hands reads as visual noise at
  isometric distance, and it teaches nothing the Blade doesn't.
- **Shield as a weapon.** Block is a *verb everyone has*, not a piece of
  gear. Making a shield weapon either breaks the shared grammar (its
  block is different) or duplicates the Spear's defensive job.
- **Whips, chains, flails.** Physics-driven weapons are the most
  expensive animation and hitbox problem a small team can buy, and
  their arcs are the hardest to read. Worst cost-to-learnability ratio
  on the table.
- **Guns / tech weapons.** A second projectile family, a second set of
  telegraph rules, and a theming fork (light-prism vs tech) the art
  direction hasn't asked for. The Bow already does the long-range job.
- **A second medium weapon (glaive, halberd, quarterstaff).** Medium is
  the Spear's lane. A near-clone doubles the balance surface for one
  range band and adds nothing a new player can point to. If the roster
  ever grows, it grows here — *after* launch data says medium is where
  players crowd.
- **Weapon-specific counter rules.** No "this weapon's block also
  reflects" exceptions. Every exception is a tutorial page, a balance
  case, and a read the opponent has to memorize. The triangle stays
  identical for all five; only speed, reach, and windows move.

The complexity budget went to **one thing**: five sets of timing and
reach tuned until the reads feel different. That's the game.

---

## The Phase 1 prototype weapon: the Prism Blade

The roadmap's Phase 1 test is one weapon, one training bot, and a single
question: *is the read-and-counter loop fun with nothing else in the
room?* The Blade is the only honest way to ask it.

It's the median weapon — mid block, the roster's reference combo rhythm,
no reach advantage and no range to hide behind — so nothing about the
weapon can flatter the test. If fighting the bot is a mind game with the
Blade, the triangle works and every other weapon is tuning. If it isn't,
no amount of Spear reach or Maul spectacle would have saved it, and we
find that out on the cheapest animation set we own — the same set three
other weapons are built from. Prototype with the control group, not the
showpiece.

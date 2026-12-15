# Weapons Draft A — Melee-Leaning Roster

Drafter A proposal for Project Lumitas V2. Design prose only — a proposal
for JT to decide from, not a spec.

## The angle

The counter triangle (block / block break / lunge-interrupt) is a contact
sport. It reads best when both fighters are close enough to see each
other's hands, and it dies the moment one player can win from outside
lunge range. So this roster is built melee-first: three weapons that live
inside the mind game, one that fights at the edge of it, and one ranged
weapon whose entire job is to *create* spacing decisions — pull people
in, punish retreats, start fights — never to kite forever. Four weapons
total. That's the whole launch roster in this draft.

## The roster

### 1. Longblade — SHORT range

- **Combo identity:** The honest chain. Three-to-four-hit strings of
  wide, committed slashes that finish in a heavy overhead. Every hit is
  individually readable; nothing blurs together. This is the weapon that
  teaches the game — if you can't follow a Longblade combo, you can't
  follow anything.
- **Counter triangle:** Best at **block break** — the overhead finisher
  is a natural block-breaker, slow and obvious, which is exactly what a
  block break should be. Worst at **lunge** — its gap-closer is a plain
  dash-slash with no special interrupt priority, so it loses the race
  against a prepared opponent.
- **Arena job:** The pressure duelist. Walks at you, forces the block
  question every few seconds, and punishes the answer. The default
  pick for new players and the yardstick every other weapon is tuned
  against.
- **Isometric readability:** Excellent. Wide arcs, big wind-up on the
  finisher, clear silhouette at distance. From the iso camera you can
  call the block break a full beat before it lands.

### 2. Twin Fangs (paired daggers) — SHORT range

- **Combo identity:** Speed and greed. Long, fast chains of small hits
  that reward staying in — the chain only pays out if you commit to the
  late hits, and the late hits are exactly when a good block ruins your
  day. Every Fangs player is constantly betting "he won't block *this*
  one."
- **Counter triangle:** Best at **lunge** — the fastest gap-closer in
  the roster, a blink-step stab that exists to interrupt block breaks
  and punish anyone winding up. Worst at **block break** — its breaker
  is a short pommel strike with pitiful range; turtling genuinely works
  against this weapon, and that's by design.
- **Arena job:** The interrupt specialist and finisher. Hunts whoever
  is charging a block break or channeling, cleans up staggered targets,
  and is the worst duelist on the roster against a patient blocker.
- **Isometric readability:** The hard one, honestly. Small, fast hits
  blur at iso distance — so the design leans on trails and hit-flashes
  rather than arm movement: each chain stage brightens the light-trail,
  and the lunge has a distinct streak silhouette. Readable by effect,
  not by limb.

### 3. Spear — MEDIUM range

- **Combo identity:** Poke, sweep, commit. Alternating thrusts at
  spear length with a wide sweep that covers the space in front. The
  chain is slower than it looks — each thrust is a small commitment,
  and whiffing at spear range still leaves you extended.
- **Counter triangle:** Best at **block** — fighting from behind the
  spear's length is the safest block in the game; it holds the most
  ground and its counter-knockdown shoves the attacker back out to
  poke range. Worst at **block break** — its breaker is a slow
  haft-slam telegraphed from another zip code; anyone awake interrupts
  it.
- **Arena job:** The zone keeper. Owns a circle of floor around itself,
  peels for healers, and decides where the fight is allowed to happen.
  In 3v3 it's the wall the other two play around.
- **Isometric readability:** The best on the roster. A spear is a line,
  and lines read at any distance — thrust vs. sweep vs. the big
  haft-slam wind-up are three unmistakable shapes from the iso camera.

### 4. Lightbow — LONG range

- **Combo identity:** Not a chain — a rhythm. Charged shots on a
  draw-and-release beat, with a short three-arrow fan as its only true
  combo. The bow's "chain" is positional: shoot, step, shoot. It does
  not get a melee string; if you're in melee with a bow, your combo is
  called *leaving*.
- **Counter triangle:** Best at **block break** — a fully drawn shot is
  a natural breaker: slow, glowing, obvious, and it cracks a turtle
  from across the arena. Worst at **lunge** — it doesn't have one. Its
  gap-closer slot is a backward disengage hop instead, which means the
  bow *cannot* win the interrupt race and must respect every block
  break aimed at it. That's the tax on range.
- **Arena job:** The fight-starter and retreat-punisher. Opens
  engagements, forces blocks from distance (which the melee players
  then exploit), and picks at people disengaging. It exists so that
  "just walk away" is never a free answer — not so it can win a fight
  alone from the back line. Damage falls off hard up close; a bow
  caught in melee is a kill waiting for paperwork.
- **Isometric readability:** Good, by necessity. The draw is the
  telegraph: the shot visibly charges and brightens, and the release
  line is drawn for a split second before the arrow flies. If you got
  hit by a block-breaking arrow, you watched it coming.

## What I deliberately left out

- **No shield weapon.** A shield begs for a special block mechanic, and
  a special block mechanic breaks the triangle — block has to mean the
  same thing in every hand or the reads stop being portable between
  matchups. Tanks get their identity from the role layer, not from a
  unique block button.
- **No staff / caster weapon.** Powers are the caster fantasy in V2.
  A magic weapon would blur the line between weapon combos and power
  sets before we've even answered how abilities sit on the triangle —
  that's still an open question in the combat notes, and a staff would
  answer it by accident.
- **No second ranged weapon.** One bow is a spacing tool; two ranged
  weapons is a kiting meta. The roster stays 75% melee on purpose.
- **No heavy two-hander separate from the Longblade.** Its slow,
  committed niche is already the Longblade's finisher. Splitting it
  into its own weapon doubles the tuning surface for one feel.
- **No dual-wield sword / mid-speed hybrid.** The gap between Longblade
  and Twin Fangs is where boring all-rounders live, and an all-rounder
  with no triangle weakness is a design bug, not a weapon.

Four weapons, each with one clear triangle strength and one clear
triangle weakness. Every matchup is a question with an answer.

## The Phase 1 prototype pick: the Longblade

The training-bot build should start with the **Longblade**, and it
isn't close. Phase 1's job is to prove the mind game — block, break,
interrupt — with zero powers and zero progression covering for it. The
Longblade is the only weapon on this roster where all three legs of the
triangle are *individually legible*: the combo is slow enough to block
on reaction, the block break is a huge overhead you can spot across the
arena, and the lunge is plain enough that interrupting with it is a
decision, not a reflex check. Tune the triangle on the Longblade and
you've tuned the numbers every other weapon inherits — hit-stun,
knockdown time, break speed. Start with the Fangs and you're tuning
around speed; start with the bow and you're tuning around range. Start
with the Longblade and you're tuning around the *game*.

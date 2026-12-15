# Engine Research — Unreal Engine 5 for Project Lumitas V2

Researched Dec 15, 2026. Scope: UE5 as the engine for a DCUO-style MMO-lite —
social hub, instanced dungeons, dense mob-swarm PvE, arena PvP (3v3/5v5) as
the focal mode, isometric-leaning camera. Stylized "Prism Cel" look (rich
painterly cel, golden light vs black ink, possible ink-cel hybrid).
Performance and PvP readability outrank raw beauty. Team: one developer plus
AI agents. Target: Steam/PC first.

---

## First, a correction: DCUO does NOT run on Unreal Engine 4

JT's premise needs fixing before anything else, because his UE5 lean rests
partly on it.

- DCUO was built on **Unreal Engine 3**. Epic's own case study from the
  game's development: Sony Online Entertainment Austin "chose Epic Games'
  Unreal Engine 3 to bring the DC Universe to life," with a custom server
  solution bolted on for physics-based combat.
  (https://www.unrealengine.com/blog/dc-universe-online)
- **It never upgraded to UE4.** When the PS5 native client was announced,
  the developers stated in writing it would "essentially be a port with a
  few minor improvements to the new console, **not a major overhaul or
  graphics/engine upgrade yet**."
  (https://www.resetera.com/threads/dc-universe-online-announces-major-changes-episodes-expansions-to-be-free-to-all-players-membership-will-be-getting-substantial-changes-and-more.419871/)
- The PS5 native client launched March 26, 2024 and Daybreak's own release
  notes say "The game itself is identical to the PlayStation 4 version of
  the game" — the gains were load times, framerate, and native 4K output,
  not new rendering.
  (https://www.daybreakgames.com/press/dcuo/article/dcuo-launches-on-playstation-5-today)
- Developer-forum discussion confirms DCUO runs a **highly customized
  UE3 fork**, which is precisely why an engine port is considered
  impractical: it would effectively mean rebuilding the game.
  (https://forums.dcuniverseonline.com/index.php?threads/unreal-engine-5-devs-question.309148/post-4320220)

**Why DCUO looks dated, then:** not because "UE4 is old." It looks dated
because it is a **2011 game built for the PlayStation 3** — PS3-era texture
resolutions, polygon budgets, lighting baked for 2006 hardware, and an art
pipeline frozen around those constraints — still running on a 2006-era
engine fork that can't be upgraded without a rewrite. The lesson for
Lumitas is the opposite of the one JT drew: **a game's look is set by its
assets and art direction far more than by engine version.** A stylized game
built today in any modern engine will look a generation ahead of DCUO,
because the assets start modern. UE5 does not get credit for that gap —
and UE5's flagship features (Nanite/Lumen) are aimed at photorealism,
which Prism Cel explicitly is not.

---

## 1. Cel / toon / stylized rendering in UE5

**Native support: there is none, in the strict sense.** UE5's deferred
renderer ships with physically-based shading models only — no built-in
toon/cel shading model. Every stylized UE5 game gets its look one of four
ways:

1. **Post-process banding (the dominant modern approach).** Render the scene
   normally, then a post-process material quantizes the lighting into
   bands, adds hatching/halftone in shadow bands, and draws outlines from
   depth/normal edge detection. Assets and materials stay untouched; the
   style is one global pass. This is the approach with the best
   effort-to-result ratio and the one the marketplace has converged on:
   - *Tooncraft* (Fab): cuts computed light into toon bands after Lumen,
     works with Lumen/Substrate, measured **0.33 ms at 1080p on an
     RTX 2070 Super** for its cel/cartoon/comic presets (1.5 ms for its
     painterly preset). Fully Blueprint-accessible, no material edits.
     (https://forums.unrealengine.com/t/filipetessaro-tooncraft-anime-cartoon-painterly-and-comic-shading/2874754)
   - *Stylized Toon Shader* (Fab): single post-process material, 1–8 light
     bands, world-anchored cross-hatching, distance-thinning ink outlines,
     **~0.5 ms at 1440p, ~1.1 ms at 4K**. Known limitation, relevant to
     Lumitas: glass and **particles render realistically on top** of the
     toon world — ability VFX (Niagara) would need separate handling so
     light/ink effects match the banded world.
     (https://www.fab.com/listings/150bf056-1900-4ca0-8e75-e615ab354023 and
     technical breakdown https://paraminder-dhiman.github.io/stylized-toon-shader.html)
   - Multiple competing products (e.g. RafaSC's Toon Shaders Studio, 13
     presets incl. comic/halftone/hatching at 0.3–1.9 ms on an RTX 3080)
     confirm a healthy, competitive tooling market for exactly the
     ink-cel hybrid look Lumitas is testing.
     (https://forums.unrealengine.com/t/rafasc-custom-toon-shaders-studio-13-anime-comic-painterly-post-process-styles/2839335)
2. **Unlit / custom-lit materials.** Hand-authored lighting in the material
   (N·L ramps, ramp textures). Total control, cheapest rendering, but you
   re-implement every light interaction yourself and dynamic lighting gets
   painful. Used by some anime-style games; high art-team discipline cost.
3. **Custom shading model via engine source modification.** The "real"
   Guilty-Gear-style route. UE5 source is available, but forking the
   renderer is a non-starter for a solo dev — every engine upgrade becomes
   a merge project.
4. **Inverted-hull outlines** (geometry shells) layered on any of the
   above, when post-process outlines are too thin at distance — an
   isometric camera actually helps here, since camera distance is roughly
   constant and outline width can be tuned once.

Practical guidance for Prism Cel specifically: post-process banding +
hatched shadow bands is almost literally the ink-cel hybrid JT just
defined (game-cel base + ink linework/high contrast). The technique exists
off the shelf, is cheap (<1 ms), and can be prototyped in a day. One
caution from the Stylized Toon Shader breakdown: **Lumen's noisy bounce
light turns into crawling fringes when banded** — the fix is locking
exposure and taming indirect intensity, or not using Lumen at all
(see §2). (https://paraminder-dhiman.github.io/stylized-toon-shader.html)

**Shipped stylized UE5 games holding high frame rates:**

- **Fortnite** (Epic) — stylized, UE5.1+, the engine's own proving ground.
  Runs Nanite/Lumen/Virtual Shadow Maps at the top end *and* ships a
  Performance Mode that strips all three for competitive play — i.e.,
  Epic itself treats the flagship features as optional garnish on a
  stylized game, not the foundation.
  (https://www.fortnite.com/news/drop-into-the-next-generation-of-fortnite-battle-royale-powered-by-unreal-engine-5-1)
- **Marvel Rivals** (NetEase) — the closest shipped analogue to Lumitas
  that exists: comic-book stylized, team PvP (6v6), UE5. See §2 for its
  performance profile — it is the single most informative data point in
  this brief.
  (https://wccftech.com/marvel-rivals-launches-with-a-bang-thanks-to-444k-concurrent-users-on-steam/)
- **The Finals** (Embark) — UE5 competitive shooter whose developers
  "smartly limit the use of the heaviest UE5 features, instead betting on
  sheer style and flawless performance."
  (https://gamerant.com/games-bring-out-the-best-use-ue5-unreal-engine-5/)

---

## 2. The performance trap: Nanite / Lumen for a stylized game

**Can they be turned off? Yes — completely, individually, in project
settings, no engine modification.** The known "rollback recipe" that
returns UE5 to roughly UE4-class rendering cost:

- Dynamic Global Illumination Method: None (kills Lumen GI)
- Reflection Method: Screen Space (kills Lumen reflections)
- Shadow Map Method: classic Shadow Maps (kills Virtual Shadow Maps)
- `r.Nanite=False` in DefaultEngine.ini; Temporal Super Resolution off
  (https://forums.unrealengine.com/t/fps-drop-between-ue4-and-ue5/231296?page=2)

Community templates (e.g. the free "Perfectly Optimized" template on Fab)
package exactly this: Lumen off → baked lightmaps; Nanite off → traditional
LODs; VSM off → cascaded shadow maps; ray tracing off; TSR → FXAA. Its
stated target audience is literally "people wanting to ship stylized
games, VR or lowpoly projects using UE5."
(https://www.fab.com/listings/060add23-7044-466c-9790-adfac5781d04)

**What stylized UE5 games actually do:** they keep the engine and discard
the headline features. Fortnite's Performance Mode "disables Nanite,
Lumen, and Virtual Shadow Maps entirely, falling back to rasterized
shadows, baked lighting, and simplified geometry," typically **doubling
or tripling frame rates** on the same hardware versus the full DX12 path.
(https://pcgaminguniverse.com/best-fortnite-settings-for-fps/)

**Marvel Rivals is the cautionary tale and the proof at once:**

- Lumen is the single biggest FPS lever in the game: competitive settings
  guides put it at **30–60 FPS on a mid-range card**; the standing advice
  is SSGI or Lumen-off, never Lumen, for GI and reflections alike.
  (https://nexttier.pro/guide/marvel-rivals-best-settings-fps)
- Community benchmark aggregation: an RTX 3060 runs ~60 FPS at Ultra with
  Lumen, **~113 FPS with Lumen off**; a "high FPS competitive" tier
  (1080p, Lumen off, 120+ FPS) is an RTX 3060 Ti / RX 6700 XT. Official
  minimum spec is a GTX 1060 — the game scales that far down *because*
  the heavy features can be shed.
  (https://www.willitbottleneck.com/can-i-run/marvel-rivals)
- Even so, consoles run dynamic resolution (1440p dipping to 810p on
  PS5) to hold 60, and the Series S **cannot carry Lumen GI at all**.
  Rivals gets away with this because NetEase has a large engineering
  team; the headroom came from scope discipline (small arenas), not from
  UE5 being cheap. (https://ninjutsugaming.com/en/reviews/marvel-rivals/)

**Realistic FPS expectation for Lumitas in UE5**, assuming the discipline
above (Lumen off, baked/static lighting for arenas, classic shadow maps,
low-poly cel assets, post-process toon pass):

- **Arena PvP (6–10 players, small map): 120+ FPS at 1080p on an
  RTX 3060-class card is a realistic target** — Rivals achieves this
  ballpark with far denser scenes and effects than an isometric arena.
- **Mob swarms are a CPU problem, not a GPU problem.** UE5's per-Actor
  overhead is the documented bottleneck even in Fortnite ("every player,
  every structure, every prop registers as an actor the CPU must
  track"). Dense PvE swarms in UE5 demand the standard mitigations:
  instanced meshes, simple/cheap AI (no full behavior-tree-per-mob
  extravagance), tick-rate management, and replication dormancy. Doable
  and well-trodden, but it is engineering JT must budget for — this is
  where a UE5 swarm game dies if built naively.
- **The floor is higher than other engines.** Even fully rolled back,
  UE5 carries more baseline weight than UE4/Godot: higher minimum specs,
  DX12-first assumptions, and **shader-compilation stutter** that must be
  actively managed with PSO precaching (Rivals still stutters after
  patches because of it). A stylized UE5 game will never be as light as
  the same game in a lighter engine; it can be *fast enough*, with work.

Bottom line for §2: the "UE5 = gorgeous but slow" fear and the "UE5 =
fidelity" hope are both about features Lumitas would **turn off on day
one**. What remains after the rollback is a mature, heavier UE4-class
renderer with better tooling — which reframes the decision: UE5's case
rests on its systems and ecosystem (§3, §5), not on Nanite/Lumen.

---

## 3. Networking for small-scale arena PvP

This is UE's home turf — the replication model has been
server-authoritative since UE3, and it's the stack Fortnite runs on.

- **Replication + RPCs + Character Movement prediction** are built in,
  mature, and Blueprint-accessible. Actor ownership, relevancy, priority,
  and dormancy live in one model. For 3v3/5v5, raw replication load is
  trivial; the Replication Graph / Iris systems aimed at huge player
  counts are unnecessary here.
  (https://dev.to/gamedevtoollab/real-time-networking-for-3d-fps-games-in-ue5-replication-eos-dedicated-servers-and-pitfalls-1o0g)
- **Gameplay Ability System (GAS)** is the strongest single argument in
  this entire brief. It is Epic's built-in framework for exactly DCUO's
  shape of problem: attributes, abilities with costs/cooldowns,
  stacking buffs/debuffs, gameplay tags that block/cancel other
  abilities, and **client-side prediction with server authority** — i.e.,
  the block / block-break / lunge-interrupt counter triangle and 27+
  power-set abilities are GAS's home use case. Epic's **Lyra** sample
  game demonstrates the production pattern (ASC on PlayerState, Mixed
  replication mode). Marketplace frameworks (e.g. Skillcraft) show data-
  driven abilities on GAS shipping today, tested on dedicated servers.
  GAS has a real learning curve, but it replaces an enormous amount of
  hand-rolled, bug-prone ability networking.
  (https://www.irurueta.com/graphics-games/unreal-engine/gameplay-ability-system.html,
  https://www.fab.com/listings/63a2375a-b153-4c94-9aa1-e27ee239621e)
- **Online services:** Epic Online Services (EOS) is free and provides
  accounts, friends, lobbies, matchmaking, and voice — but it does **not**
  host gameplay servers; it complements replication, never replaces it.
  Online Subsystem Steam is the alternative/complement for a Steam-first
  release (sessions, invites; testable on Valve's shared App ID 480
  before you have your own Steamworks app).
  (https://forums.unrealengine.com/t/i-need-some-useful-info-for-making-online-game-in-ue5-blueprints-epic-services/627378/2,
  https://www.mutop100.com/guides/how-to-make-a-multiplayer-game-in-unreal-engine)
- **Dedicated servers — the honest cost.** Competitive PvP wants a
  dedicated server (listen servers give the host zero-latency authority —
  a fairness problem in a counter-triangle fighting game). In UE,
  building a dedicated server **requires a source build of the engine and
  a C++ project** — you compile the engine yourself. That's a one-time
  setup measured in hours plus ongoing build maintenance, and it forces
  the project to be C++ (see §5). Server *hosting operations*
  (allocation, regions, scaling, draining) are also on you, or on a
  managed layer like GameLift / PlayFab / Agones — none of which UE
  provides.
  (https://www.mutop100.com/guides/how-to-make-a-multiplayer-game-in-unreal-engine,
  https://dev.to/gamedevtoollab/real-time-networking-for-3d-fps-games-in-ue5-replication-eos-dedicated-servers-and-pitfalls-1o0g)
- **Known gaps:** no built-in lag compensation/rewind (you implement it
  if the combat model needs it — isometric ability combat is far more
  forgiving here than hitscan FPS), and retrofitting multiplayer later
  is 5–10× harder than building networked from day one.
  (https://www.strayspark.studio/blog/ue5-multiplayer-2026-replication-eos)

**Effort verdict for a tiny team:** the gameplay networking is the
*least* risky part of a UE5 Lumitas — proven patterns, samples, and GAS
do the heavy lifting. The risk concentrates in (a) the dedicated-server
source-build requirement and (b) server hosting ops, both of which are
fixed costs a solo dev pays regardless of how small the matches are.

---

## 4. Licensing / cost reality (as of Dec 2026)

From Epic's own licensing page:

- **Free to develop and ship.** Game developers pay **no seat fees**.
- **5% royalty on lifetime gross revenue above $1 million USD per
  product.** The first $1M is royalty-free, per game (a new title resets
  the threshold).
- Royalty is calculated on **gross revenue — before Steam's 30% cut** —
  and is owed regardless of who collects the revenue.
- **Epic Games Store sales are royalty-free**, and launching day-and-date
  on EGS ("Launch Everywhere with Epic," effective Jan 1, 2025) drops
  the rate to **3.5%** on the revenue above $1M.
- Once over the threshold: release notification form, quarterly royalty
  reports/payments (due 45 days after quarter close).
  (https://www.unrealengine.com/license)
- The Dec 10, 2026 UE 5.9 license update changed seat rules for non-game
  companies and source-sharing; **the game royalty is unchanged** — still
  5% after the first $1M, 3.5% in the launch program.
  (https://launchkudos.com/news/unreal-engine-5-9-features-indie-license-explained)

Worked example for JT: if Lumitas grosses $2M lifetime on Steam, Epic is
owed 5% × $1M = **$50,000**, on top of Steam's ~$600k. Below $1M gross,
the engine costs $0. For a pre-revenue solo project this is a
success-tax, not a barrier — but note it is *gross*, so it bites harder
than a net-revenue royalty would at the same headline rate.

---

## 5. Build / team burden for one developer + AI agents

- **Weight.** A blank UE5 project is several GB; a simple prototype
  easily reaches 10–20 GB. The editor is RAM-hungry, and full builds are
  slow. A source build of the engine (required for dedicated servers,
  §3) adds tens of GB and hours-long compiles.
  (https://www.strayspark.studio/blog/godot-4-2026-vs-unreal-indie-developers-comparison)
- **Iteration speed.** Blueprint changes recompile in ~200 ms and are the
  fast lane. C++ changes cost **5–60 seconds** per recompile via Live
  Coding (which is "not bulletproof"); header changes can force editor
  restarts, and large-project iteration is widely described as measured
  in minutes.
  (https://alchemy-fox.de/blog/en/posts/blueprint-vs-cpp.html,
  https://www.strayspark.studio/blog/godot-4-2026-vs-unreal-indie-developers-comparison)
- **Blueprint vs C++ — the standard answer is hybrid:** C++ base classes
  and performance-critical systems; Blueprint subclasses for gameplay
  logic, tuning, and content. Blueprint runs ~5–10× slower per node than
  C++ — irrelevant for ability logic, genuinely dangerous for per-tick
  loops over hundreds of swarm mobs (the exact place Lumitas would feel
  it). Blueprint nativization was removed in UE5, so hot paths must be
  ported to C++ by hand when profiling demands it.
  (https://www.merustack.com/en/blog/blueprints-vs-c-unreal)
- **The AI-agent factor — specific to JT's workflow, and it cuts in
  UE5's favour with a twist.** Blueprints are **binary .uasset files**:
  unmergeable, undiffable, and effectively opaque to AI agents — an
  agent cannot meaningfully read, write, or code-review a Blueprint
  graph. C++ is plain text: agents can author it, review it, and diff
  it. A solo dev whose "team" is AI agents therefore has a concrete
  reason to run UE5 **C++-leaning** (thin C++ skeletons are the
  professional pattern anyway) — but that choice purchases the compile-
  time and learning-curve costs above, and C++ is mandatory anyway the
  moment dedicated servers enter the picture.
- **Learning curve.** UE remains the most complex of the candidate
  engines: hundreds of editor panels, the C++/Blueprint duality, GAS's
  own vocabulary. Realistic estimate for a first UE project: months to
  fluency, with the Lyra sample as the on-ramp. The counterweight is
  the deepest tutorial/marketplace ecosystem in the industry — Fab is
  full of production-ready systems (toon shaders §1, GAS frameworks §3)
  that a solo dev can buy instead of building.

---

## 6. Verdict for THIS game

**Where UE5 genuinely wins**

1. **GAS is almost purpose-built for Lumitas.** Predicted, replicated,
   data-driven abilities with tags, cooldowns, and counters — the DCUO
   combat model — already exist as a maintained Epic system with a
   production sample (Lyra). No competing engine offers an equivalent
   off the shelf; elsewhere this layer is hand-built.
2. **The genre/look/perf combination is proven in-market.** Marvel
   Rivals is a stylized comic PvP UE5 game running 120 FPS competitive
   modes; Fortnite proves the stylized-at-scale ceiling. JT would not
   be pioneering anything.
3. **The ink-cel hybrid is cheap to achieve** via post-process banding
   (<1 ms, marketplace-mature), and Niagara is the strongest VFX system
   available for the golden-light-vs-ink effects language.
4. **Fidelity headroom exists if wanted** — a beauty-pass hub could
   selectively enable features the arena turns off. (Per-project and
   per-map scalability settings make this technically feasible.)
5. **Licensing is a non-issue pre-success** ($0 until $1M gross).

**Where UE5 is overkill or a liability**

1. **Its flagship features are dead weight for Prism Cel.** Nanite,
   Lumen, and VSM exist for photoreal density and dynamic GI; Lumitas
   would disable all three on day one and pay their absence-management
   forever (defaults, scalability tiers, shader stutter, higher min
   spec). JT's stated reason for leaning UE5 — "light and dark needs
   very nice graphical fidelity" — is an argument about *assets and
   art direction*, which DCUO's history (§0) shows is engine-
   independent. Prism Cel's fidelity comes from the art, not Lumen.
2. **Fixed costs land on the smallest possible team.** Engine source
   build for dedicated servers; C++ competence as a hard requirement;
   10–20 GB projects; compile-gated iteration; the steepest learning
   curve of the candidates. These costs are the same whether the match
   is 3v3 or 100v100 — they don't scale down to MMO-lite size.
3. **Mob-swarm PvE fights the engine's grain.** UE5's per-Actor CPU
   cost is its best-documented weakness; dense swarms are achievable
   but require deliberate engineering (instancing, tick discipline,
   dormancy) that lighter engines forgive more readily.
4. **Blueprint opacity vs the AI-agent workflow** forces a C++-leaning
   architecture earlier than a human team would need it (§5).

**One-line verdict:** UE5 is a *defensible, proven* choice for Lumitas
whose real selling point is GAS + replication maturity + ecosystem —
**not** graphical fidelity. Choose it with eyes open: you would be
adopting the heaviest engine on the list, immediately switching off the
features that make it heavy, and paying its fixed costs (source builds,
C++, compile times, learning curve) in exchange for its ability-system
and networking depth. If Phase 0 prototyping shows the GAS/Lyra path
clicking for JT, that trade can be worth it; if the prototype fights
him, the fidelity argument alone does not justify staying.

---

## Sources

- Epic, DCUO on Unreal Engine 3 — https://www.unrealengine.com/blog/dc-universe-online
- DCUO PS5 client "not a major overhaul or graphics/engine upgrade" — https://www.resetera.com/threads/dc-universe-online-announces-major-changes-episodes-expansions-to-be-free-to-all-players-membership-will-be-getting-substantial-changes-and-more.419871/
- Daybreak, DCUO PS5 launch (game identical to PS4 version) — https://www.daybreakgames.com/press/dcuo/article/dcuo-launches-on-playstation-5-today
- DCUO forums, custom UE3 fork discussion — https://forums.dcuniverseonline.com/index.php?threads/unreal-engine-5-devs-question.309148/post-4320220
- Epic, UE licensing (5% over $1M, EGS terms) — https://www.unrealengine.com/license
- UE 5.9 license update coverage — https://launchkudos.com/news/unreal-engine-5-9-features-indie-license-explained
- Tooncraft post-process toon shading, measured costs — https://forums.unrealengine.com/t/filipetessaro-tooncraft-anime-cartoon-painterly-and-comic-shading/2874754
- Stylized Toon Shader (Fab) + technical breakdown — https://www.fab.com/listings/150bf056-1900-4ca0-8e75-e615ab354023 ; https://paraminder-dhiman.github.io/stylized-toon-shader.html
- RafaSC Toon Shaders Studio — https://forums.unrealengine.com/t/rafasc-custom-toon-shaders-studio-13-anime-comic-painterly-post-process-styles/2839335
- UE5→UE4-class performance rollback settings — https://forums.unrealengine.com/t/fps-drop-between-ue4-and-ue5/231296?page=2
- "Perfectly Optimized" stylized/low-end UE5 template — https://www.fab.com/listings/060add23-7044-466c-9790-adfac5781d04
- Fortnite on UE5.1 (Nanite/Lumen/VSM/TSR) — https://www.fortnite.com/news/drop-into-the-next-generation-of-fortnite-battle-royale-powered-by-unreal-engine-5-1
- Fortnite Performance Mode analysis — https://pcgaminguniverse.com/best-fortnite-settings-for-fps/
- Stylized UE5 games / The Finals approach — https://gamerant.com/games-bring-out-the-best-use-ue5-unreal-engine-5/
- Marvel Rivals settings guide (Lumen = 30–60 FPS lever) — https://nexttier.pro/guide/marvel-rivals-best-settings-fps
- Marvel Rivals benchmarks by GPU (RTX 3060: ~60 Ultra/Lumen, ~113 Lumen off) — https://www.willitbottleneck.com/can-i-run/marvel-rivals
- Marvel Rivals console performance (dynamic res, Series S drops Lumen) — https://ninjutsugaming.com/en/reviews/marvel-rivals/
- Marvel Rivals launch / UE5 + Lumen + Chaos — https://wccftech.com/marvel-rivals-launches-with-a-bang-thanks-to-444k-concurrent-users-on-steam/
- UE5 networking: replication, EOS, dedicated servers, pitfalls — https://dev.to/gamedevtoollab/real-time-networking-for-3d-fps-games-in-ue5-replication-eos-dedicated-servers-and-pitfalls-1o0g
- UE5 multiplayer in 2026 (EOS free, no built-in lag comp, retrofit cost) — https://www.strayspark.studio/blog/ue5-multiplayer-2026-replication-eos
- UE5 multiplayer beginner guide (dedicated server needs source build + C++) — https://www.mutop100.com/guides/how-to-make-a-multiplayer-game-in-unreal-engine
- Gameplay Ability System overview — https://www.irurueta.com/graphics-games/unreal-engine/gameplay-ability-system.html
- Skillcraft GAS framework (Fab) — https://www.fab.com/listings/63a2375a-b153-4c94-9aa1-e27ee239621e
- Blueprint vs C++ pragmatic guide (compile times, hybrid pattern) — https://alchemy-fox.de/blog/en/posts/blueprint-vs-cpp.html
- Blueprints vs C++ criteria (binary assets, per-node cost, nativization removed) — https://www.merustack.com/en/blog/blueprints-vs-c-unreal
- Godot vs Unreal 2026 (UE project size, iteration, learning curve) — https://www.strayspark.studio/blog/godot-4-2026-vs-unreal-indie-developers-comparison

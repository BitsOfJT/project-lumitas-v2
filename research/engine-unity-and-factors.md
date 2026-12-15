# Engine Research — Unity 6 + the Deciding Factors for the V2 Pick

Researched Dec 15, 2026, from public web sources (cited inline). Context: Project
Lumitas V2 is a DCUO-style MMO-lite — social hub, instanced dungeons, dense mob-swarm
PvE, arena PvP (3v3/5v5) as the focal mode, isometric-leaning camera (Lost Ark
reference). The look is STYLIZED: rich painterly cel, golden light vs black ink.
Performance and PvP readability outrank photorealism. Team: one developer plus AI
agents. Unity 6000.3 is already installed on the dev Mac (license not yet activated).
Target: Steam/PC first.

---

## 1. Unity 6 for this shape

### Stylized / cel rendering — capable, but the look is DIY

- **URP has no built-in toon shader.** The standard workflow is a custom shader:
  Shader Graph's Unlit target with lighting calculated by hand via a Custom
  Function node calling `GetMainLight()`, snapping N·L with Step/Smoothstep or a
  1D **ramp texture** (the art-directable core: the ramp's dark end is your chosen
  shade colour — warm gold lit side vs. black-ink shade side). Receiving shadows in
  an Unlit graph needs manual shadow keywords. Unity 6.3's Shader Graph ships a
  "Custom Lighting Toon" sample graph as a starting point — not a production shader.
  https://devforgeunity.com/unity-toon-shader-outline-urp/ ·
  https://docs.seasidegamestudios.com/3d-shader/guides/toon-shading/
- **Outlines are also DIY** — inverted hull, full-screen depth/normal edge pass, or
  a Renderer Feature pass; shipped toon games usually combine two. The black-ink
  edge read Lumitas wants is achievable, and it's work you own and maintain.
- **Unity 6 performance features that genuinely help this shape:**
  - **GPU Resident Drawer** — automatic GPU instancing via BatchRendererGroup;
    Unity claims >2× in instance-heavy scenes, ~50% CPU frame-time cut in large
    scenes. Caveat: MeshRenderer + Forward+/Deferred+ only — it does **not** cover
    skinned/animated characters, so it accelerates environments/props, not mobs.
  - **GPU Occlusion Culling** — cuts overdraw in a stacked isometric view.
  - **STP** — temporal upscaler; the safety valve if painterly post (bloom, ink
    outlines) makes you fill-rate bound.
  - **Forward+** — per-tile light culling, so many ability/arena lights are viable.
  - **Adaptive Probe Volumes** — cheap baked, art-directable ambient light: a good
    fit for a golden-light world without real-time GI cost.
  - **Render Graph** (URP 17) — the supported way to author the custom ink/post passes.
    https://docs.unity.com/en-us/engine/6000.6/manual/render-pipelines/universal-render-pipeline/urp-whats-new
- **URP ceilings that happen to fit this art direction:** one shadow-casting
  directional light at a time; Forward per-object light limits. A single golden
  key light + ink shadows is exactly the Lumitas thesis, so the ceiling rarely bites.
- **Mob density:** SRP Batcher + instancing discipline covers a lot. **DOTS/ECS**
  (Entities Graphics + DOTS Instancing) is the big lever — 100 same-mesh objects =
  1 instanced draw — but it's a steep mental-model shift (third-party estimate:
  4–8 weeks before an experienced team ships ECS comfortably). Middle path proven
  in a shipped game: *Dave the Diver* used the **C# Job System + Burst** inside a
  normal GameObject project for its fish swarms — no full ECS required.
  https://unity.com/resources/dave-diver ·
  https://docs.unity3d.com/Packages/com.unity.entities.graphics@1.2/manual/entities-graphics-performance.html

### Shipped stylized Unity games with strong looks at high FPS

- **Genshin Impact** (HoYoverse) — Unity, heavily customised pipelines and toon
  shading; the anime look at that scale required an in-house engine team modifying
  Unity. Proof of ceiling, warning about cost.
  https://singularthemes.com/article/genshin-impact-engine
- **Zenless Zone Zero** (HoYoverse, 2024) — Unity; fast, readable anime combat.
  https://www.polygon.com/game/zenless-zone-zero/40936
- **Ori and the Will of the Wisps** (Moon Studios) — Unity; native 4K at 120 fps
  on Xbox Series X per Unity's case study. Painterly look + high frame rate, proven.
  https://create.unity.com/moon-studios-case-study
- **Dave the Diver** (MINTROCKET) — Unity + URP specifically, Shader Graph,
  Jobs/Burst; the closest small-team URP stylized precedent.
  https://unity.com/resources/dave-diver
- **Hollow Knight: Silksong** (Team Cherry) — Unity; a tiny team shipping a huge
  game. **Cuphead** — Unity, hand-drawn look at 60 fps. **Cult of the Lamb** —
  Unity, distinctive lighting-driven 2.5D look. **Risk of Rain 2** — Unity,
  stylized 3D co-op with very dense late-game swarms.
  https://en.wikipedia.org/wiki/Hollow_Knight:_Silksong ·
  https://en.wikipedia.org/wiki/Risk_of_Rain_2

**Net read:** URP + one custom ramp/ink shader family + Forward+ + GPU Resident
Drawer for environments + Jobs/Burst (ECS only if mob counts prove it necessary) +
STP as the resolution valve is a well-trodden, evidence-backed stack for rich
painterly cel on PC. The unproven parts are (a) our specific gold-vs-ink shader —
prototype it first — and (b) networking/persistence, which Unity does not supply
as a product (next section).

---

## 2. Networking — arena PvP + instanced co-op

No option is an MMO out of the box; each replicates one room/server process. Hub,
instances, matchmaking, party, persistence and accounts are build work regardless
of choice. The comparisons converge:

| | Prediction | Steam transport | Cost | Fit for focal arena PvP |
|---|---|---|---|---|
| **FishNet** | Built-in, free (tick-based replicate/reconcile); collider-rollback lag comp is Pro (~$50) | **First-party** FishySteamworks over Steam Datagram Relay — $0 relay, IPs hidden | Core free | **Best fit** |
| **Netcode for GameObjects** | Only arrived (GhostObject API) in NGO 3.2, first-iteration; 2.x has none built in | Community-maintained transports, not Unity's | Free | Weakest on the thing that's focal |
| **Mirror** | Listed as "Researching"; lag comp "Beta" | Community FizzySteamworks/Facepunch, proven | Free, MIT | Safest for co-op-led games; weakest for fast PvP |
| **Photon Fusion 2** | Mature, built-in lag compensation | Photon Cloud relay (not Steam) | Peak-CCU pricing: free 100 CCU launch tier, then $125/mo @ 500 CCU and up | Most turnkey, recurring cost + lock-in |

Key facts:

- **NGO's churn is a real risk:** two active version lines (2.14 and 3.3 both
  patched in Dec 2026); 3.x made Netcode for Entities a hard dependency and
  requires Unity 6000.7+ — our installed 6000.3 would sit on the 2.x line. Unity's
  own positioning: NGO is for "a smaller number of players and less complex game
  logic." No seamless host migration in client-server mode. One Nov 2026 four-way
  comparison explicitly does not recommend it.
  https://docs.unity.com/en-us/multiplayer/netcode/netcode ·
  https://ai-game.dev/blog/unity-multiplayer-networking-comparison
- **FishNet is the independent-consensus default** for server-authoritative Unity
  games needing prediction with self-hosting: built-in prediction, designed-for
  additive scene management (dungeon instances per party are a first-class use
  case), area-of-interest culling for the hub, and **transport decoupling** — ship
  listen-server over Steam relay, later swap to Tugboat (UDP) on headless Linux
  dedicated servers *without rewriting gameplay code*.
  https://assetstore.unity.com/packages/tools/network/fishnet-networking-evolved-207815 ·
  https://gamedevguide.top/tools/fishnet/
- **Topology matters more than library for fairness:** Steam relay hides IPs and
  traverses NAT but does not change who runs the game. A listen-server host plays
  at zero latency, owns match state (cheat surface), and ends the match by leaving
  — fine for friends' co-op and the hub, **unacceptable for ranked PvP**. Ranked
  arena needs a neutral dedicated server; that's an operating cost, not a library
  feature. https://edgegap.com/blog/steam-relay-sdr
- **Recommended shape (from the research consensus):** FishNet + FishySteamworks +
  Steam lobbies — hub and 1–4p dungeons as listen-server sessions over free Steam
  relay; casual arena the same way; ranked arena later on cheap Linux dedicated
  instances via the transport swap. Budget: $0/CCU, ~$50 FishNet Pro for collider
  rollback in PvP, VPS cost only when ranked goes live.

---

## 3. Licensing reality post-2024

- **The Runtime Fee is dead and was never charged.** Announced Sep 12, 2023
  (per-install fees past revenue+install thresholds), partially walked back 10
  days later, **cancelled Sep 12, 2024** by CEO Matt Bromberg, effective
  immediately. Unity's current terms: distribution of the Unity Runtime "without
  royalty, revenue share or runtime fee" for Unity 6 or earlier, subject to tier
  eligibility. https://www.videogameschronicle.com/news/unity-has-cancelled-its-controversial-runtime-fee/ ·
  https://wiki.licenseware.io/wiki/unity-runtime-fee-and-editor-terms-history/
- **Current tiers (late 2026):**
  - **Personal: free** under **$200K** revenue *and* funding (trailing 12 months,
    whole organisation, not per game). Splash screen optional since Unity 6.
  - **Pro: required above $200K** — **$2,310/seat/year** (was $2,040 in 2024;
    +8% Jan 2025; +5% Jan 12, 2026). Solo dev = $2,310/yr; 3 seats = $6,930/yr.
  - **Enterprise: required above $25M**, custom pricing.
  https://unity.com/products ·
  https://www.cgchannel.com/2025/11/price-of-paid-unity-subscriptions-to-rise-but-free-subs-extended/
- **Indie math:** a $1M or $10M Steam game pays the same flat seat fee as a $201K
  game — cost does not scale with a hit. Compare UE5: 5% royalty on lifetime gross
  above $1M per title (3.5% if also shipping day-one on the Epic Games Store).
  Godot: MIT, $0 forever. https://www.unrealengine.com/license ·
  https://docs.godotengine.org/en/4.0/about/complying_with_licenses.html
- **Residual Unity risk** is trust and ~5%/yr seat-price creep, not a revenue share.

---

## 4. The meta-question: engine vs art direction — how much of the fidelity is which?

**The controlled experiment already exists, and it's DCUO vs Lost Ark: both run
Unreal Engine 3.**

- **DCUO runs Unreal Engine 3** (Epic's own showcase says so), launched Jan 11,
  2011 on PC/PS3, and has **never had an engine upgrade** — the PS5 native client
  (2024) was stated by the developer to be "essentially a port… not a major
  overhaul or graphics/engine upgrade." https://www.unrealengine.com/blog/dc-universe-online
- **DCUO's dated look is an asset-budget problem, not an engine problem.** Its
  executive producer described building for the PS3's ~220MB usable system RAM;
  the PS4 version was an up-fidelity pass *on the PS3 assets* — the asset library
  was never re-authored to a modern poly/texture budget, and 15 years of live
  content targets the lowest-common-denominator client.
  https://www.shacknews.com/article/80478/dc-universe-online-producer-will-celebrate-moving-away-from-ps3
- **Lost Ark runs the same Unreal Engine 3** (DirectX 9 base, DX11 added for the
  Western release) and is praised for exactly what Lumitas wants: isometric
  readability and mob density. The mechanism is **camera discipline**: the fixed
  isometric camera removes free-look rendering cost, keeps per-frame geometry
  load modest, and lets artists *compose every screen* like an illustration.
  Engine described in analysis as "old technology, deployed with unusual
  discipline." https://en.wikipedia.org/wiki/Lost_Ark_(video_game) ·
  https://mmochronicles.com/en/games/lost-ark
- **Corroborating examples:** Team Fortress 2 (Source, 2004-era) still reads
  beautifully because Valve designed an illustrative style *for readability*
  (SIGGRAPH paper). Black Desert's 2018 Remastered modernised its look on the
  same proprietary engine by re-authoring assets/rendering, not swapping engines.
  Starfield shipped on the *updated* Creation Engine 2 and was criticised as
  dated anyway — a Cyberpunk 2077 dev defended it by saying the gap "has very
  little to do with the engine you are using."
  https://www.pcgamer.com/cyberpunk-2077-developer-defends-bethesdas-work-on-starfield-they-are-just-doing-something-different-with-their-time-and-thats-cool/

**Conclusion for Lumitas:** for a stylized, fixed/leaning-isometric game, the
final fidelity is overwhelmingly **art direction + shaders + asset budgets +
camera discipline**. The engine contributes the *ceiling on density and frame
rate* and the *cost of achieving the look* — not the look itself. "UE5 will make
light-vs-dark look good" is not supported by evidence; DCUO on UE3 looks dated
because of 2011 PS3-budget assets, and Lost Ark on the same UE3 is the visual
reference JT already likes. Any of Unity 6 / UE5 / Godot 4 can render the Prism
Cel look; they differ in how much work the look costs and what breaks at scale.

Supporting detail on UE5 specifically: its headline systems target problems this
shape doesn't have. **Nanite** historically doesn't apply to skeletal/animated
meshes (5.5 added beta skinned-mesh support; morph targets still unsupported) —
animated mobs, the dominant cost here, get little proven benefit. **Lumen**
dynamic GI fights a cel look that wants controlled, banded lighting; disabling
it at max settings is worth 20–30 FPS in cited dev examples. **Shader/PSO
stutter** is structural (Epic's own Feb 2025 engineering blog) and must be
managed. The canonical cel-in-Unreal proof, *Hi-Fi RUSH*, was a **customised UE4**
with a bespoke deferred toon renderer — evidence Unreal can be bent to cel with
serious tech-art work, not that UE5 does it out of the box.
https://www.unrealengine.com/tech-blog/game-engines-and-shader-stuttering-unreal-engines-solution-to-the-problem ·
https://www.gdcvault.com/play/1034251/3D-Toon-Rendering-in-Hi

And Godot 4 honestly: MIT-licensed, Forward+ renderer is sufficient for stylized
3D, editor is ~120MB and launches in seconds (vs UE's 60–100GB) — great for an
AI-agent workflow. But its shipped polished-3D track record is thin (strongest
3D receipts are *Cassette Beasts* — Godot 3 — *Cruelty Squad*, *Buckshot
Roulette*; no shipped Godot equivalent of a polished 3D action title at this
ambition), networking beyond basics (prediction, relevancy) is DIY, and its
asset-store/tutorial ecosystem is an order of magnitude smaller than Unity's
(~5.5K free assets vs Unity's ~100K+ packages; GDC survey: Unity and Unreal tied
at ~32–33% of devs as main toolset, Godot not at that tier).
https://github.com/alterlab-ieu/alterlab_gameforge/blob/HEAD/docs/engine-comparison.md ·
https://oryn.dev/blog/games-made-with-godot

---

## 5. What the Phase 0 bake-off should actually test

Principle from the research: **matched slices, not feature lists** — the same
arena, same art target, same mob count, built in each candidate engine, profiled
in release-like builds on target hardware. Frame time in **milliseconds**
(average *and* p95/p99), never raw FPS with VSync on.

Build ONE test scene per engine: the flat isometric arena, the Phase 0 character,
the gold-vs-ink cel shader matched against the locked arena concept art, and a
mob spawner. Then measure:

1. **Density stress:** frame time (CPU main/render thread split vs GPU) at
   10 / 30 / 60 / 100 animated mobs in view, production-quality assets — placehold
er
   cubes hide animation/material costs. Re-test *after* AI, physics, networking
   and UI are in — a renderer-only result is not a game result. Worst case:
   busiest scene, cold shader cache, full ability VFX firing (overdraw is the
   silent killer in a light-effects game).
2. **Look match, scored as labour:** hours from empty project to a screenshot
   that sits convincingly next to the locked arena concept — ramp shader, ink
   outlines, one ability effect (block / block-break / lunge telegraphs readable
   at gameplay distance). Side-by-side stills at arena camera distance, judged
   blind if possible.
3. **Netcode feel:** two clients over the Steam relay (or simulated 60–100ms +
   jitter), server-authoritative: input-to-visible-response latency, prediction
   corrections per minute during a block/block-break/lunge exchange against the
   training bot, bandwidth per client with 30 replicated mobs, late-join sync
   time into a running dungeon.
4. **Iteration speed (the solo-dev tax):** editor launch, import time for the
   arena asset set, shader-compile/iteration time when tweaking the cel ramp,
   clean build duration, packaged build size. These accumulate across every
   working day and every AI-agent loop.
5. **Repeatability:** can a second encounter/arena variant be built with the
   tools the prototype created, without new engineering? (The vertical-slice
   test from GDC practice — a one-off demo proves nothing about production.)

**Decision rule:** pick the engine that hits the look at 60fps (16.6ms, p95) with
60+ mobs on the min-spec PC at the lowest *measured* labour — not the one with
the best feature list. Record per-prototype: the question, what counts as
pass/fail, the shortest test that produces the evidence, the decision after.
https://www.cloudspress.com/unreal-engine-5-vs-unity-for-large-3d-games-licensing-performance-and-staffing-costs/ ·
https://crafting-play.vercel.app/game-design/game-design-production-and-collaboration/prototypes-and-vertical-slices/

---

## 6. Verdict for THIS game

### Where Unity 6 genuinely wins

- **The look is proven at every scale** — Genshin/ZZZ at the top, Dave the Diver
  (URP, small team) at ours — and URP's custom-lighting hooks + Unity 6's
  performance stack (GPU Resident Drawer, STP, Forward+, APV) map directly onto
  painterly cel with a single golden key light.
- **Ecosystem for a tiny team:** the largest tutorial/asset volume of the three,
  which matters doubly when AI agents are half the workforce — agents are only
  as good as the documentation and examples they can draw on.
- **Networking has a credible, cheap path** (FishNet, §2) that Unity's own
  netcode doesn't block.
- **Cost is flat and known:** $0 until $200K revenue, then $2,310/seat/yr, no
  royalty ever. Cheaper than UE5's 5%-over-$1M at any real success level.
- **Already installed** (6000.3 on the Mac) — zero setup friction to start the
  bake-off. Note: NGO 3.x would need 6000.7+; irrelevant if FishNet is the stack.

### Where Unity loses

- **To UE5:** raw rendering ceiling and dynamic lighting (which this art
  direction deliberately doesn't use), built-in replication/prediction/relevancy
  maturity (Unreal's netcode is the most battle-tested of the three), and
  console reach. If Lumitas were photoreal or open-world, this flips the verdict.
- **To Godot:** licensing purity (MIT vs a vendor that already tried one
  pricing rug-pull), editor weight and iteration speed (seconds vs minutes —
  real for agent-driven loops), and zero cost at any revenue.
- **On its own terms:** the cel shader is a DIY maintenance burden across URP
  upgrades; DOTS is powerful but expensive to adopt; and Unity supplies **no**
  MMO shell — persistence, matchmaking, hub/instance orchestration is build
  work in every engine, but it is the project's biggest scope risk and no
  engine choice makes it disappear.

### Bottom line

The evidence says the engine is **not** where this game's look will be won or
lost — DCUO vs Lost Ark on the same UE3 proves asset budget + art direction +
camera discipline decide that. So the pick should be made on density headroom,
netcode effort, and daily iteration cost — which is exactly what the Phase 0
bake-off in §5 measures. On paper today, Unity 6 is the lowest-risk default
(proven stylized ceiling, biggest support ecosystem, flat cost, already
installed), UE5 is the high-effort/high-ceiling outlier whose headline features
mostly don't serve a cel-shaded isometric game, and Godot is the lightweight
dark horse whose thin shipped-3D record and DIY networking are the gamble. The
bake-off exists to overturn that paper ranking if the measurements say so.

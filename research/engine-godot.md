# Engine Research — Godot for Project Lumitas V2

Researched Dec 15, 2026. Question: can Godot carry a DCUO-style MMO-lite — social hub,
instanced dungeons, dense mob-swarm PvE, arena PvP (3v3/5v5) as the focal mode,
isometric-leaning camera — in a rich painterly cel look (golden light vs black ink),
at high frame rates, built by one developer plus AI agents, Steam/PC first?

**Short answer: yes, with two honest asterisks.** Godot's shipped-game record now
includes genuinely good-looking stylized 3D and real commercial hits; its renderer
has native toon shading and is at its best exactly in small, controlled, stylized
spaces like arenas and instanced dungeons. The asterisks: (1) competitive-grade
netcode polish (client prediction / lag compensation) is DIY — the transport and
replication are built in, the fighting-game feel layer is not; (2) there is no
shipped Godot MMO or large-scale persistent multiplayer game to point at — the
proven multiplayer shape is small sessions (2–8 players), which happens to be
exactly Lumitas V2's session shape.

---

## 1. The showcase — shipped Godot games that actually look good

JT has never seen a Godot game, so: proof by title, not by claim.

### 3D / stylized 3D

- **Buckshot Roulette** (Mike Klubnika, 2024) — a single grimy room, a dealer, a
  shotgun: moody, atmospheric, cinematic 3D horror. The biggest 3D hit in Godot:
  112,179 Steam reviews at 95% positive, reported at 8M+ copies on PC. One
  developer. Proves stylized 3D + atmosphere + commercial scale.
- **Cassette Beasts** (Bytten Studio, 2023) — open-world monster-collecting RPG,
  pixel-art characters in a fully 3D world, bright and charming. Two developers.
  Sold 1.1M+ copies; first ground-up 3D Godot game ported to consoles (Steam,
  Xbox, Switch). Proves a two-person team can ship a 30+ hour 3D RPG in Godot.
- **Cruelty Squad** (Consumer Softproducts, 2021) — deliberately abrasive
  immersive-sim FPS with complex level geometry and AI; ~$19.7M grossed, IGF
  2022 finalist, Steam Deck Verified. Ugly on purpose, but it proves the 3D
  renderer and gameplay systems handle a full FPS.
- **Road to Vostok** (Antti Leinonen, solo dev, Early Access) — hardcore survival
  FPS and the *realistic* exception: the most conventionally "good-looking" 3D
  Godot game, moved from Unity to Godot by its solo developer. 9,186 reviews,
  84% positive. This is the one to watch footage of if the worry is "can Godot
  3D look like a real game."
- **Ex Zodiac** (Ben Hickling) — low-poly Star Fox-style rail shooter, crisp
  saturated retro-3D; a clean example of Godot doing fast, readable, stylized 3D
  action.
- **KinitoPET** (troy_en, 2024) — 2D/3D-mix psychological horror, 13,598 reviews
  at 93%; slick presentation, strong art direction on a tiny team.
- **Arctic Eggs** (The Water Museum, 2024) — surreal 3D cooking/physics game,
  5,483 reviews at 96%; distinctive stylized 3D look.
- **PVKK** (Bippinbits, upcoming) — 3D cockpit simulator from the Dome Keeper
  team, presented at GodotCon 2024; the studio's next bet after a $6.1M Godot hit
  is another Godot 3D game.

### Isometric / top-down / arena-shaped (closest to Lumitas V2's camera and modes)

- **Defilade** (RBGames, solo dev; demo live Dec 2026, Early Access Dec 15, 2026)
  — isometric modern-war RTS built in Godot, with online/LAN co-op **and PvP**
  listed on Steam. A solo developer shipping an isometric multiplayer Godot game
  right now.
- **Halls of Torment** (Chasing Carrots, 2023) — isometric horde-survival:
  hundreds of enemies on screen, 30,984 reviews at 95%. Directly relevant proof
  for Lumitas's dense mob-swarm PvE.
- **Brotato** (Blobfish, 2022) — top-down arena roguelite, 112,644 reviews at
  96%. 2D, but it is the arena-survivors shape (one player, dense waves, build
  combos) at mass-audience scale.
- **Dome Keeper** (Bippinbits) — ~$6.1M on Steam; the devs chose Godot for
  iteration speed, ported the project from Godot 3 to 4, and shipped online
  co-op + competitive multiplayer modes on the Godot stack.

### The flagship everyone cites

- **Slay the Spire 2** (Mega Crit, launched Mar 5, 2026) — 214,778 reviews at
  91%. 2D, so it proves nothing about 3D — but Mega Crit moved the sequel of
  one of the biggest indie games ever *from Unity to Godot*, which is the
  strongest possible signal about where professional confidence now sits.

**The honest pattern in the list:** Godot's hits are stylized, contained-scope
games — a room, an arena, an instanced zone — not photoreal open worlds. That is
Lumitas V2's exact shape. The official Godot showcase page and annual showreels
are the fastest way for JT to eyeball dozens more.

## 2. Rendering — can it do rich cel + ink at 60+ FPS with mob density?

**Yes — this is the renderer's home turf.**

- **Three renderers.** Forward+ (desktop, Vulkan, clustered forward — handles
  many dynamic lights efficiently, depth prepass to cut overdraw), Mobile, and
  Compatibility (OpenGL/web). Lumitas targets Steam/PC → Forward+.
- **Native toon shading.** The built-in PBR material (Disney model) includes
  **Toon diffuse and Toon specular modes** out of the box — no shader code
  needed for a basic cel look. Practical note from testing: in Toon mode,
  material roughness controls the light-edge width — roughness ~0–0.1 gives the
  hard 1–15px cel edge; the default (1.0) gives a soft wrap that would read as
  "bland." This is a known knob, not a limitation.
- **Custom shaders for the real look.** Godot's spatial shaders can replace the
  whole lighting model via a custom `light()` function — that's how multi-band
  cel ramps, colored shadows, rim light, and ink/hatching effects are built.
  Mature community/commercial shader packs exist (e.g., a Toon & Outline pack
  with 1–6 band cel ramps, colored shadows, hull + screen outlines, hatching;
  measured cost ≈ the standard material — ~1.0–1.3 ms at 1080p on an RTX 2060
  test scene). Outlines (the "ink" half of the look) are a solved problem two
  different ways: inverted-hull and screen-space.
- **Lighting/GI.** Real-time SDFGI (dynamic global illumination, no baking),
  VoxelGI, baked LightmapGI, volumetric fog, SSAO, SSR (rewritten in 4.6),
  glow/bloom and tonemapping via WorldEnvironment post-processing. For small
  arenas, baked lightmaps + a few dynamic lights is the cheap, fast, rich
  option — and it's fully supported.
- **Performance levers for mob density:** Forward+'s clustered lighting,
  variable rate shading, FSR 1/2.2 upscaling + 3D resolution scale, LOD and
  occlusion culling, MultiMesh instancing for repeated enemies/props. Halls of
  Torment's on-screen hordes are the existence proof that dense swarms run fine.
- **Physics got a major upgrade:** Godot 4.6 (Jan 2026) made **Jolt Physics**
  (the engine behind AAA titles) the default 3D physics, with a full IK
  framework — this retired most of the old "Godot 3D feels janky" complaints.
  Current stable line: 4.7 (mid-2026), 4.8 released Dec 10, 2026.

**Ceiling, honestly:** no Nanite-style virtualized geometry, no Lumen-class
photoreal GI. The fidelity ceiling is "excellent stylized," not "film-realistic."
Lumitas's locked art direction (painterly cel, light vs ink, readability first)
sits *below* that ceiling by design.

## 3. Networking — is 3v3/5v5 arena + instanced co-op realistic for a tiny team?

**The session sizes are proven; the MMO wrapper is the part you build yourself.**

- **Built in, transport-agnostic:** Godot 4 ships a high-level multiplayer API —
  RPCs, `MultiplayerSpawner` (auto-replicates spawned players/projectiles/loot),
  and `MultiplayerSynchronizer` (property replication with intervals and
  delta modes). The default transport is ENet (reliable UDP). The same code
  runs over other transports by swapping the peer.
- **The ENet trap (documented):** raw ENet P2P over the public internet fails
  for ~15–30% of players behind symmetric/CGNAT unless they port-forward. Fine
  for LAN, local testing, and client→dedicated-server connections. Not a
  shipping plan by itself.
- **The Steam answer — GodotSteam (free, MIT, community-maintained):** wraps
  Steamworks and plugs in as a `MultiplayerPeer`, so all RPC/replication code
  works unchanged while Valve's **Steam Datagram Relay** handles NAT traversal
  and hides player IPs — $0/month. Also provides lobbies, matchmaking hooks,
  auth tickets, achievements, cloud saves. This is the battle-tested path for
  exactly Lumitas's shape: 2–8 player Steam sessions.
- **Dedicated servers:** Godot exports a headless Linux server build of the
  same project; GodotSteam Server adds Steam logon + per-player auth-ticket
  checks. Hosting patterns are documented end-to-end (e.g., containerized
  GodotSteam Server on Edgegap's on-demand edge hosting, tested Nov 2026 with
  Godot 4.7.2). Server-authoritative arena PvP is a supported, walked path.
- **Shipped proof at this scale:**
  - **Pratfall** (Quad Head, 4-person team, 2026) — 3D co-op physics game
    shipped in ~6 months on Godot 4.6.1 + C#, SteamNetworkingSockets for the
    release build, custom proximity voice. A team that came *from* Unreal/Unity
    and shipped multiplayer in Godot anyway.
  - **Don't Pray** (small team, 2026) — 3D PvP magic shooter on Steam, P2P over
    Steam with voice chat (built on a Godot-4-compatible stack).
  - **Dome Keeper** — online co-op + competitive modes added to an existing
    large GDScript codebase.
  - Plus a working ecosystem of templates (e.g., a complete 1–4 player Steam
    co-op arena-survivors template with lobbies, bots, LAN/ENet fallback).
- **What's NOT built in (the real work):** no client-side prediction, no
  rollback netcode, no lag compensation — for a read-and-counter arena fighter
  (block / block-break / lunge), prediction and lag compensation are feel-
  critical and must be hand-built (true in most engines, but Unreal/Unity have
  more off-the-shelf options and tutorials). No built-in lobbies/matchmaking/
  accounts/persistence either — Steam lobbies cover friend play; ranked queues,
  accounts, and cross-session persistence need a backend (Nakama has an official
  Godot SDK; self-hosted VPS ~$10–20/mo) or custom work.
- **The MMO-lite reality check:** nothing about the hub/dungeon/arena structure
  exceeds proven Godot shapes — each is a small session. What has no precedent
  is the *persistent connective tissue* (accounts, character persistence,
  matchmaking across a population). That's backend engineering, not engine
  rendering — and it's the same bill on any engine.

## 4. Limits — and which ones actually bite THIS game

| Known Godot weakness | Bites Lumitas V2? |
|---|---|
| Photorealism ceiling (no Nanite/Lumen) | **No.** Art is locked stylized cel; readability > fidelity by JT's own rule. |
| Large open worlds (streaming, double-precision custom builds, manual LOD) | **Mostly no.** Hub + instanced pockets + arenas are small spaces. The one "open farming pocket" per the roadmap is Destiny-pocket-sized, not a seamless world — keep it that way. |
| No built-in terrain editor | **Barely.** Arenas/dungeons are built spaces; community Terrain3D add-on or Blender-modeled ground covers pockets. |
| Console ports (no official SDKs; W4 Games middleware ~$800/yr one platform / ~$2,000 all three, or a porting partner) | **Not now.** Steam/PC first is the plan. Becomes a real, budgeted line item only if consoles are ever targeted — Cassette Beasts proves it's doable, with extra work. |
| 3D editor/tooling polish (shader graph, animation retargeting less polished; one shipped dev reported editor crashes on 4.3/4.4-era builds) | **Some.** The main day-to-day friction risk. Mitigations: current 4.7/4.8 line is much improved; Blender→glTF pipeline (export glTF, don't rely on direct .blend import); the game is agent-built, so editor-UX pain lands less on JT. |
| Thin asset store vs Unity/Unreal | **Some.** Fewer buy-a-system shortcuts; more build-it-yourself. Partially offset by AI-agent labor and by the stylized look needing fewer stock assets. |
| Netcode feel layer is DIY (prediction/lag comp) | **Yes — the biggest real risk.** Arena PvP is the focal mode and its feel is the game. Budget prototype time for it in Phase 1–2 (the roadmap already playtests combat feel at every gate). |
| No shipped MMO precedent | **Partially.** Session tech is proven; persistence/matchmaking/population systems are unproven-in-Godot and must be designed conservatively (Steam lobbies first, backend later). |
| Thread-safety quirks in some engine systems (resource loading/audio) | **Minor.** Known, patchable (engine source is open — Bytten patched it for Cassette Beasts). |
| Hiring pool smaller than Unity's | **No.** Team is JT + AI agents. |

## 5. Cost, licensing, iteration speed

- **$0, forever, no strings.** Godot is MIT-licensed open source: no royalties,
  no seat fees, no revenue thresholds, no reporting — and the terms can never
  change on a shipped game. You may modify the engine itself and keep the
  modifications private. The only platform cost in the picture is Steam's own
  $100/app Steam Direct fee, which every engine pays.
- **Iteration speed is the famous part:** the editor is a ~86–180 MB single
  download, no installer, starts fast, runs on modest hardware (including JT's
  M4 MacBook Air as a client machine). Dome Keeper's devs explicitly chose
  Godot for iteration speed.
- **GDScript (recommended default):** Python-like, purpose-built for the
  engine, no compile step — save and it takes effect. Optional static typing
  for performance. Official docs call it the recommended language, best for
  prototyping and time-to-market. Nearly all tutorials/community answers are
  GDScript — which also means AI agents generate it most reliably.
- **C# (fully supported, .NET):** same order-of-magnitude performance; faster
  in pure-compute hot loops, can be slower when making many engine API calls
  (marshalling) and has GC hitches; compile step slows iteration; larger
  builds. Pratfall shipped on C#, so it's a legitimate choice — but for a
  solo dev + agents, GDScript's loop speed and ecosystem density win unless a
  specific .NET need appears. The two mix in one project, and C++/GDExtension
  is the escape hatch for any measured hot path.

## 6. Verdict for THIS game

**Where Godot genuinely wins for Lumitas V2:**
1. The art direction is the engine's strength: native toon materials, custom
   `light()` shaders for multi-band cel + ink outlines, baked light for cheap
   rich arenas — at 60+ FPS with headroom for mob density (Halls of Torment
   is the density proof).
2. The game's spaces are the engine's proven shape: small, instanced,
   session-based. Every structural weakness Godot has (open worlds,
   photorealism) is a weakness Lumitas doesn't need.
3. Multiplayer at 2–8 players over Steam is a walked, documented, shipped
   path (GodotSteam + SDR relay, $0/mo; dedicated headless servers when PvP
   needs authority).
4. Solo-dev economics: $0 license, fast editor, instant GDScript iteration —
   and the Phase 0 plan (prototype the arena feel before committing) is cheap
   to run in Godot.

**Where it's a real risk:**
1. **Arena feel netcode is hand-built.** Prediction/lag compensation for the
   block/block-break/lunge mind game is the single most important engineering
   task in the project, and Godot gives you transport + replication, not the
   feel layer. This is a Phase 1–2 prototype question, not a reason to reject
   the engine — but it must be tested, not assumed.
2. **The "MMO" connective tissue is unproven in Godot** — accounts,
   persistence, matchmaking at population scale. De-scope risk by shipping
   the lobby-based version first (which the roadmap's phase order already
   does: arena → roles → PvE → hub/loop last).
3. **Tooling polish** will occasionally be rougher than Unreal's — an
   annoyance tax, not a blocker, and it shrinks every release (4.6's Jolt +
   IK + SSR rewrite is the recent proof of pace).

**Bottom line:** For a stylized, session-based, arena-first game built by one
developer and a swarm of agents, Godot is not the risky pick — it's the pick
whose strengths and weaknesses line up with the design. The engine decision
should be made the way the roadmap already says: prototype the isometric arena
+ counter-triangle fight in Phase 0 and judge the feel. Godot makes that
prototype the cheapest of any candidate engine.

---

## Sources

- Godot official showcase (games list + showreels): https://godotengine.org/showcase/
- Ziva, "Is Godot Good for 3D Games? Yes, With These 5 Limits" (sales figures, 4.6 changes, limits): https://ziva.sh/blogs/godot-3d
- NR Tech Studio, "Games Made in Godot: Verified Hits" (review counts, Buckshot/Cassette Beasts detail): https://nrtechstudio.com/games-made-in-godot/
- Oryn, "Games Made with Godot: 32 Verified Titles (2026)" (per-title table, Steam numbers Nov 2026): https://oryn.dev/blog/games-made-with-godot
- Godot docs, List of features (renderers, Toon diffuse/specular, FSR, post): https://docs.godotengine.org/en/4.5/about/list_of_features.html
- Pixel Dreamer Studio, Toon-mode roughness/edge measurements (Godot 4.7 test): https://www.pixeldreamerstudio.com/learn/toon-diffuse-mode-still-soft-roughness-sets-the-light-edge-standardmaterial3d/
- Ewer22, Toon & Outline shader pack (cel ramps, outlines, measured perf): https://ewer22.itch.io/toon-outline-godot
- GameDevGuide, "Godot 4 Multiplayer Networking & Dedicated Server Guide (2026)" (ENet/NAT data, transport matrix, Nakama): https://gamedevguide.top/guides/godot-4-multiplayer-networking-stack-guide/
- Edgegap, GodotSteam Dedicated Servers & Matchmaking (headless GodotSteam Server, tested Nov 2026): https://edgegap.com/integration/godotsteam
- GameAssetly, "Godot 4 Steam Integration: GodotSteam, Lobbies, Achievements & Multiplayer (2026)": https://gameassetly.com/godot-4-steam-integration-godotsteam-lobbies-achievements-multiplayer-assets-2026-guide/
- Ziva, "Godot 4 Multiplayer: Best Practices & Benchmarks (2026)" (no prediction/rollback, Dome Keeper multiplayer): https://ziva.sh/blogs/godot-multiplayer
- 80 Level, "Shipping Multiplayer in Godot 4: Lessons From Indie Dev Team" (Pratfall, Godot 4.6.1 + C# + SteamNetworkingSockets): https://80.lv/articles/indie-team-breaks-down-shipping-multiplayer-game-with-godot-4-6-using-c
- Summer Engine blog, multiplayer case study (Don't Pray, Steam P2P PvP): https://www.summerengine.com/blog/multiplayer-games-with-ai
- Defilade guide (Godot isometric RTS, solo dev, online co-op/PvP): https://defiladeguide.fyi
- 3D Tool Wiki, Godot Engine overview (Jolt default, console middleware/W4 pricing, criticisms): https://3dtoolwiki.com/tools/godot-engine
- StraySpark, "Godot 4.x in 2026 vs Unreal" (rendering ceiling, console, large-team workflows): https://www.strayspark.studio/blog/godot-4-2026-vs-unreal-indie-developers-comparison
- GodotAwesome, "Is Godot Good for 3D? What Godot 4.8 Can Do (2026)" (4.8 stable Dec 10 2026, renderer feature split, terrain): https://godotawesome.com/is-godot-good-for-3d/
- Paxl, "Can You Make an FPS in Godot?" (arena/level-based fit, netcode DIY, consoles): https://paxl.co/blog/godot-for-fps-games
- Godot docs FAQ (MIT license, GDScript vs C# performance): https://docs.godotengine.org/en/4.4/about/faq.html#how-can-i-support-godot-and-contribute

*Note: sales/review figures are as reported by the cited roundups (checked Dec 2026); treat copy counts as reported, not audited. One popular list candidate, Yellow Taxi Goes Vroom, was excluded — its engine attribution is disputed (a game database lists Unity).*

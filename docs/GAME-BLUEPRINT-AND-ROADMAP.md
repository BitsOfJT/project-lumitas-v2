# LUMITAS — Game Identity Blueprint & Phased Roadmap

> **Realm:** Illumitar (shattered ring-world around a dying star)  
> **Game:** LUMITAS  
> **Status:** Design & Roadmap Locked (Dec 13, 2026)

---

## 1. Game Identity Blueprint

- **Genre & Combat Feel:** **3rd-Person Action-Hybrid MMO-Lite** (*Guild Wars 2 / DCUO* hybrid) — real-time dodge rolls, positioning, and telegraphs paired with lock-on / tab-target so Tank, Healer, and Conduit abilities land reliably in hectic 4-player fights.
- **World Structure:**
  - **The Anchor (Live Social Hub):** Shared station where Drifters see each other, visit the 3 faction enclaves (*Ember Court*, *The Rootward*, *Wayfarer Deck*), craft/re-attune, and form squads at the **Anchor Party Board**.
  - **Shared Open-Zone Ring Sectors:** Persistent broken-ring districts where squads explore, run faction quests, uncover Citizen memories/relics, and join Mist-breach world events.
  - **4-Player Instanced Wilde Dives:** Structured shifting dungeons & boss encounters tuned around role synergy.
- **Solo & Squad Flexibility (Anchor Party Board):**
  - Dynamic **1–4 player difficulty scaling**.
  - Players choose per dive: **Solo / Current Party As-Is**, **Player Matchmaking**, or **AI Drifter Bot Backfill** to cover missing Tank/Healer/Conduit roles.
- **One Drifter, All 12 Power Sets (DCUO-Style Roles):**
  - Every Power Set is **DPS-capable by default** + **1 Support Role** (**Tank**, **Healer**, or **Conduit**) with an on-the-fly **DPS ↔ Support stance toggle**.
  - **One character** can unlock and access all 12 Power Sets & weapon kits.
  - **Cheap skill-point respecs** within your current Power Set to encourage experimentation.
  - **Meaningful Core Re-attunement cost** at The Anchor to switch Power Sets/roles so identity still carries weight (exact cost mechanic to be designed in Phase 1).
- **Factions & Narrative:**
  - You stay an unaffiliated **Free Drifter**, climbing separate **reputation tracks** for **Covenant of the Spark**, **Thorn Pact**, and **Free Drifters** to unlock questlines, Power Sets, iconic weapons, and cosmetics — while unraveling what shattered the ring, why the Mist holds Citizen memories, and confronting **The Eclipsed Sovereign**.
  - Optional faction banner reserved for future **PvPvE Contested Deep Wilde Sectors**.
- **Anti-Grind Progression & PvP Philosophy:**
  - **PvE:** Modest, meaningful power growth through crafted iconic weapons + Power Set mastery/skill trees — no sluggish loot treadmill, and skill lets players punch above their gear.
  - **Counter Triangle (`Tank > Conduit > Healer > Tank`, DPS neutral):** Introduced in PvE first via Mist/faction elite stances so players learn it organically.
  - **PvP (Post-Launch):** **Fully normalized stats** in structured Arenas (*GW2* style) — zero PvE gear advantage, 100% skill, build, and counter triangle.
- **Tech Stack & Hosting (Built for Vibecoding):**
  - **Desktop PC (Steam)** on **Unity (C# + URP)** with a **ScriptableObject-driven Ability & Power-Set System** and **FishNet** (or Mirror) networking.
  - **Staged Hybrid Hosting:** Free **Steam Relay / P2P** for early 4-player dives + lightweight headless instances (20–30 players) for The Anchor & Open-Zone Ring Sectors; full server-authoritative instances added when Arena PvP arrives.

---

## 2. Phased Roadmap (`3 → 6 → 12` Power Set Ladder)

> **Core rule:** Flesh out Power Sets, signature weapons, Radiance economy, and combat mechanics **iteratively at each rung** instead of writing 72 abilities upfront before combat feels great.

### Phase 0 — Worldbuilding & Visual Direction *(World Bible First)*
- **Illumitar & The Shattering:** Ring-world cosmology, dying star, what broke the ring (and mystery layers), ring-sector geography, and why **The Anchor** holds fast.
- **Citizens & The Mist:** Origin, culture, and anatomy of the kaleidoscopic **Citizens** (*Warden*, *Chorus*, *Wisp*), nature of **The Mist**, why it carries Citizen memories, and the threat hierarchy up to **The Eclipsed Sovereign**.
- **The Three Factions:** Deep history, doctrine, leadership, architecture, silhouettes, materials, and palettes for **Covenant of the Spark** (*Seraph Vey*), **Thorn Pact** (*Mirel Rootbound*), and **Free Drifters** (*Kael Rook*).
- **Illumous & Visual Language:** In-universe rules of **Illumous** and **Radiance**, how light manifests visually across Tank/Healer/Conduit, and Drifter crystal-tech aesthetics.
- **The Anchor & 3D Look Lock:** Detail **The Anchor**'s 4 districts (*Ember Court*, *The Rootward*, *Wayfarer Deck*, *South Landing*), lock the 3D **Unity URP art style** (lighting, shaders, proportions), and establish character/enemy design guides for *Bulwark / Mender / Shackler* and *Gloomfiend / Murkmaw* (leaving deeper zone/side-quest lore to expand in Phases 4–5).
- **Exit Gate:** A cohesive **World Bible & Visual Direction Guide** that defines how the world, factions, characters, and Mist look and feel before building combat systems or code.

### Phase 1 — Combat Systems Spec & Architecture *(Paper + Data Design)*
- **Flesh out the 3 Vertical Slice Power Sets in mechanical detail:** **Bulwark** (Tank), **Mender** (Healer), **Shackler** (Conduit) — exact DPS vs. Support stance modifiers, Radiance costs/regen, cooldowns, aggro/heal/CC rules, and 2–3 distinct signature weapons per set.
- **Design the Core Re-attunement Cost & Skill Respec economy** (what currency/reagents come from Wilde dives and make Power-Set switching meaningful without feeling punishing).
- **Define the PvE Counter Triangle rules** (how Mist elites telegraph Tank/Healer/Conduit stances and how players counter them).
- **Architect the Unity Data Schema:** ScriptableObjects for `PowerSet`, `Ability`, `WeaponKit`, `StatusEffect`, and `EnemyArchetype`, plus FishNet networking boundaries so AI coding sessions stay clean and modular.
- **Exit Gate:** A crisp, unambiguous Systems & Ability Spec ready to code directly into Unity.

### Phase 2 — Combat Sandbox & 4-Player Co-op Prototype *(Greybox — "Is it fun?")*
- Build the **3rd-person action-hybrid controller**: movement, camera, dodge roll (i-frames), lock-on / tab-target, 6-ability hotbar, Health + **Radiance** bars, and DPS ↔ Support stance toggle.
- Implement the **ScriptableObject Ability Engine** + the first **3 Power Sets** (*Bulwark*, *Mender*, *Shackler*) with greybox VFX/animations.
- Wire **FishNet + Steam Relay (P2P)** for 1–4 player co-op in a single test arena against **Gloomfiends** + a **Mist Elite** using stance telegraphs.
- **Exit Gate:** 4 players (or solo scaled) genuinely enjoy dodging, managing Radiance, swapping stances, and chaining Tank/Healer/Conduit combos even in greybox.

### Phase 3 — Vertical Slice *("The First Descent")*
- Build a compact, live **Anchor Hub** (16–32 player instance) with **Seraph Vey**, **Mirel Rootbound**, **Kael Rook**, and the **Anchor Party Board** (1–4 dynamic scaling + matchmaking).
- Build **1 full Wilde Dive** (shifting Mist corridor/arena structure) culminating in a multi-phase **Murkmaw** boss fight.
- Implement **Iconic Weapon crafting** (first wave of weapons for Bulwark/Mender/Shackler), **cheap skill-point respecs**, and the **Anchor Core Re-attunement** Power-Set switch.
- **Exit Gate:** Friends/playtesters can meet in The Anchor, squad up, run the Murkmaw dive, craft/respec, and want to queue again.

### Phase 4 — Early Access / v0.5 *("The Broken Ring Opens")*
- **Expand `3 → 6` Power Sets (2 per role):** Flesh out and ship **Solar Ward** (Tank), **Lifestream** (Healer), and **Swarmcaller** (Conduit/Summoner) with their signature weapons and distinct mechanics.
- **First Shared Open-Zone Ring Sector:** Lightweight headless dedicated instance (20–30 players) with exploration relics, Citizen encounters (*Warden, Chorus, Wisp*), and dynamic **Mist-Breach world events**.
- **2 more Wilde Dives** (3 total) with escalating difficulty tiers.
- **AI Drifter Bot Backfill:** Basic Tank, Healer, and Conduit AI crewmates selectable at the Anchor Party Board for solo/partial squads.
- **All 3 Faction Reputation Tracks live** with rotating contracts, faction cosmetics, and Power-Set unlock quests.
- **Exit Gate:** Public Steam Early Access playable loop — live Anchor + Open Zone + 3 Wilde Dives + 6 Power Sets.

### Phase 5 — Launch v1.0 *("The Eclipsed Sovereign")*
- **Complete `6 → 12` Power Sets (4 per role):** Flesh out and ship **Prism Mirror**, **Seism**, **Dawn Chorus**, **Wardkeeper**, **Stasis**, and **Shardstorm** along with their full iconic weapon kits.
- **Expand to 3 Shared Ring Sectors** across Illumitar's wreckage, each highlighting a faction's conflict and Citizen lore.
- **Full Main Mystery Campaign** uncovering the Shattering and why the Mist remembers the Citizens, culminating in **The Eclipsed Sovereign** Heroic 4-player Boss Dive.
- Anti-grind endgame mastery pass, balance polish, audio/VFX polish, and **Steam v1.0 launch**.

### Phase 6 — Post-Launch Expansion I *(Normalized Arena PvP)*
- Upgrade competitive match instances to **full server-authoritative headless servers** for anti-cheat integrity.
- Add **1v1, 2v2, and 4v4 Arenas** queued from The Anchor with **100% normalized stats** (zero PvE gear advantage — pure skill, build, and `Tank > Conduit > Healer > Tank` counter play) + seasonal leaderboards and cosmetics.

### Phase 7 — Post-Launch Expansion II *(PvPvE Contested Deep Wilde)*
- Open **opt-in Contested Deep Wilde Sectors** where squads fly a **Covenant**, **Thorn Pact**, or **Free Drifter** banner.
- High-stakes relic extraction combining deadly Mist bosses with rival Drifter squad encounters.

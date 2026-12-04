# VOID CORE — iPhone Incremental Game

## Features
- Tap-to-generate energy
- Five automation units with exponential prices
- Research upgrades and tap-power upgrades
- Offline production, capped at 8 hours
- Prestige / singularity reset with permanent multiplier
- Achievements, local save, PWA support
- Portrait iPhone UI

## Deploy to GitHub Pages
Upload `index.html`, `manifest.json`, and `sw.js` to the repository root. Enable GitHub Pages from `main` / `(root)`. Open the published HTTPS URL in Safari and use Share → Add to Home Screen.

This is an in-game virtual currency game. It does not generate real money or provide cash withdrawals.

## Character update v0.3
- Added Lumina, the Void Core companion, with original character artwork.
- Added randomized dialogue lines and a permanent +5% production support bonus.
- Character image is bundled at `assets/lumina.png`.

## Character roster update
- Six selectable partners: Lumina, Noir, Scarlet, Mizuha, Ray, and Yoru.
- Each partner has unique dialogue and a gameplay passive bonus.
- Active partner selection is saved locally.
- Five additional character portrait assets are included in `assets/`.

## Character growth update v0.5
- Per-character levels and XP (earned while that character is active).
- Affinity system with energy gifts.
- Character-specific story scenes unlock at 30 affinity.
- Growth and affinity data are saved locally per character.

## Character expansion v0.6
- Resonance summon: spend 10,000 energy for a random agent resonance, granting XP and affinity.
- Four visual costume filters per agent; unlock with energy and equip individually.
- Three character skill nodes unlocked by agent level and energy.
- Character rarity labels (SSR / SR).

## v0.7 — Agent Archive & Operations
- Agent encyclopedia with discovered state, rarity, and limit-break rank.
- Duplicate resonance summons now grant one character fragment.
- Limit break ranks 1–5 consume fragments and energy, granting +5% production and tap output per rank while active.
- Daily operation board with three resettable tasks and energy rewards.
- Existing v0.1–v0.6 systems and local save schema are retained with migration defaults.

## v0.8 — Combat & Equipment Expansion
- Boss raid against Nemesis with scalable HP, attack button, phases, and rewards.
- Weapon and relic equipment upgrades; weapon improves tap/boss damage, relic boosts idle production.
- Main story chapter 2 unlocks after first boss defeat.
- Existing save data migrates with default boss/equipment values.

## v0.9 — Eclipse Expansion
- Expanded agent roster from 6 to 12 with six new character portraits, profiles, elements, dialogue and stories.
- Four elemental boss types with weakness/resistance multipliers.
- Ultimate resonance gauge charges through taps; ultimate skill deals burst damage.
- 10-pull summons, rarity rates, duplicate resonance fragments, SR guarantee every 10 pulls and SSR guarantee every 50 pulls.
- Four selectable weapon archetypes with unique damage multipliers.
- Equipment rarity/evolution tier display based on upgrade level.
- Existing save data is migrated with defaults; original six agents remain discovered.

## v1.0 — Incremental Overdrive
- Facility bulk purchase modes x1, x10, and MAX.
- Optional auto-buy purchases the cheapest affordable facility each second.
- Facility-specific production milestones at 10/25/50/100 owned (x1.25/x1.5/x2/x3).
- Permanent prestige archive: +25% production/level, +50% tap/level, offline cap/efficiency upgrades, and starting energy.
- Prestige uses current-run earnings separately from lifetime total, preventing repeated claims from the same run.
- Prestige preserves characters, equipment, boss/story state, summon pity, permanent upgrades, and automation preferences.
- Offline reward base cap is 12 hours at 70% efficiency, improved by permanent research.

## v1.1 — Infinite Engine
- Auto-tap toggle with prestige-upgraded taps-per-second; contributes to click count and ultimate charge.
- Facility mastery: individual facility production upgrades purchased with void shards.
- Ascension mastery skill tree for auto-tap rate, global production, and offline efficiency.
- Endless research levels for tap output, production, and offline efficiency, with exponential energy costs and no level cap.
- Economy monitor showing production per second, manual tap output, hourly production forecast, session earnings, and auto-tap status.
- Save migration adds defaults for all v1.1 systems without intentionally resetting v1.0 progress.

## v1.2 — Ascension & Store Foundation
- Rebalanced ascension: first singularity at 1,000,000 current-run energy; rewards scale as floor(sqrt(runEnergy / 1,000,000)).
- Ascension confirmation lists reset and preserved progression. It resets current energy, facilities, ordinary research, and current-run earnings while retaining permanent progression.
- Added a premium currency store catalogue and stable product identifiers for future StoreKit 2 integration.
- No live payment is enabled in this static build. Store buttons remain disabled; paid currency is never granted client-side.
- Removed the client-side hardcoded developer cheat console from this public build. Client-side secrets are not secure.
- GitHub Pages remains a static PWA with local-device saves; no account/cloud save or server transaction verification is included.
### StoreKit production checklist
1. Build a native iOS host and implement StoreKit 2 for the product IDs listed in `index.html`.
2. Create matching consumable IAP products in App Store Connect and set localized prices.
3. Add a backend endpoint to validate signed transaction JWS values with Apple's App Store Server API before crediting crystals.
4. Persist transaction IDs and balances server-side; make fulfillment idempotent and handle refunds/revocations.
5. Implement purchase restore/sync, test in Sandbox and TestFlight, and submit IAP products for review.

## v1.3 — Account & Cloud Save foundation
- Added email sign-up, sign-in, sign-out, and password-reset UI using Supabase Auth.
- Added manual cloud upload/download/check with explicit overwrite/restore confirmations.
- Added local JSON export/import and local save deletion controls.
- Added `supabase_setup.sql` with per-user row-level security policies for `player_saves`.
- Configure `CLOUD_CONFIG.url` and `CLOUD_CONFIG.anonKey` in `index.html` with a Supabase project URL and publishable/anon key. Do not use a service-role key in client code.
- Create the SQL table/policies by running `supabase_setup.sql` in Supabase SQL Editor.
- Cloud sync is not active until a real Supabase project is configured. Static app cannot provide native StoreKit 2; payments remain disabled.
- Account registration email confirmation depends on Supabase Auth email settings and redirect URL allow-list.


## v1.4 — Player profile & leaderboard foundation
- Added editable public display name (2–18 characters).
- Added a top-50 leaderboard sorted by lifetime energy.
- Added explicit score publishing and manual leaderboard refresh.
- Added Supabase tables and a public leaderboard view to `supabase_setup.sql`.
- Email addresses are not exposed in the leaderboard view.

### v1.4 setup
1. Open the Supabase SQL Editor and run the **entire updated** `supabase_setup.sql` (it includes the v1.3 save table and v1.4 tables).
2. Configure the Supabase project URL and anon key in `index.html` as described above.
3. Register/login, set a display name, press **スコアを更新**, then **ランキング更新**.

**Important limitation:** v1.4 leaderboard scores are client-reported and are not cheat-proof. Do not use them for prizes, paid competition, or official rankings. A production leaderboard needs server-side score validation / signed progression events and abuse controls. This release does not claim anti-cheat protection.


## v1.5 — Incremental Core Overdrive
This release focuses on the incremental/idle gameplay loop rather than social features.
- Core Overdrive charges gradually while time passes and gains a small amount from manual taps.
- Activating at 100% charge boosts all facility production for a limited duration.
- Upgrade the Overdrive core with in-game energy to increase its multiplier and duration (up to level 10).
- Overdrive level, charge, activation count, and active timer are stored in the local save.
- Existing save data is retained; new fields are initialized automatically.

Balance note: charge rate scales logarithmically with current production. The boost is temporary and does not directly grant energy, so facility investment remains the main progression path.


## v1.6 — Expansion Engine
This release focuses on the core incremental economy.
- Added four late-game facilities: Nebula Refinery, Dyson Sphere, Void Well, and Chronos Core.
- Added eight facility-pair production synergies. Each synergy activates when both linked facilities reach the stated ownership threshold.
- Synergy multipliers compound and are reflected in the displayed production rate.
- Extended facility production milestones to 250, 500, and 1,000 owned units.
- Existing local saves migrate automatically; newly added facility counts and upgrade levels start at zero.


## v1.7 — Facility Evolution
- Added facility evolution levels (up to 5 per facility).
- Evolving requires 100 owned units of that facility plus an energy cost that scales by evolution level.
- Evolution consumes 100 units and adds an equivalent 100-unit production base, then multiplies that facility's output by 2.5 per evolution level.
- Evolution progress is preserved through ascension.
- Milestones and facility synergies use effective facility count (owned units + 100 per evolution), so evolution does not break previously unlocked bonuses.
- Existing saves initialize the new evolution map automatically.


## v1.8 — Research Ascension
- Added a persistent three-branch research tree: production, tap, and idle production.
- Research nodes cost Void Shards and have prerequisite chains. Purchased nodes persist through ascension.
- Added three ascension-only facilities unlocked at 1, 3, and 5 total ascensions.
- Ascension facilities are purchased with current-run energy and reset on the next ascension.
- Their production is included in the global production formula.
- Existing saves initialize research tree and ascension facility state automatically.


## v1.9 — Prestige Legacy
- 転生回数に応じた6段階の転生階級と次階級までの進捗表示
- 条件達成後に手動受取できる報酬付き実績10種（虚空結晶）
- 転生10回で解放される高位施設「創世特異点」
- 実績報酬の受取状態は保存され、転生後も保持


## v2.0 — Dimensional Ascension
- Added persistent Dimensional Particles awarded on ascension.
- Added three permanent dimensional research tracks: production, tap output, and Void Shard yield.
- Existing saves migrate automatically with zero starting particles and research levels.
- Service worker cache updated to void-core-v20.


## v2.1 — Dimensional Raid
- Added three persistent dimensional guardian encounters with sequential unlocks.
- Defeating guardians grants one-time Dimension Particle rewards.
- Attack power scales with tap power, automated production, and prestige count.
- Guardian progress and rewards persist through ascension.


## v2.2 — Dimensional Gear
- Added three persistent dimensional gear upgrades: production core, phase blade, and terminal halo.
- Dimensional guardians now award a matching crafting material in addition to dimensional particles.
- Gear upgrades consume dimensional particles and the matching guardian material; gear levels and materials persist through ascension.
- Updated service worker cache to `void-core-v22`.


## v2.3 — Secret Redeem Codes

One-time built-in offline codes (case-insensitive):
- `VOID-START-2026`
- `CORE-BOOST-777`
- `DIMENSION-888`
- `GEAR-MASTER-2026`
- `VOID-OVERLORD`

Redeemed codes are saved locally. These are not server-verified promotional codes.


## v2.4 — Hidden Admin Console

- Tap the `VOID CORE` logo 7 times within 4 seconds to open the hidden admin login.
- Default password: `VOID-ADMIN-2026`
- Choose Energy, Void Shards, Dimensional Particles, or boss materials and enter any positive amount.
- This is a client-side convenience/debug feature only. It is not secure against players inspecting or modifying browser code; use server-side authentication for a public competitive game.

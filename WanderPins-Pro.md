# WanderPins Pro

**Status:** Next up after Scout Pins.

## What it is

The paid supporter tier. Real utility at launch (offline pins), a visible Pro badge, unlimited Scouting + Trips.

Positioning: closer to Strava or Obsidian Catalyst than Yelp Premium. Subtle status, real features, no extraction.

## v0 scope

- **Offline pins** — cached pin data (React Query persistence, already works) + downloadable Mapbox tile packs (beta at v0)
- **Pro badge** — wherever the profile shows (header, pin detail, comments). Pro pins may render a subtly different color on the map.
- **Unlimited Scouting** — lifts the 10-scout cap on free
- **Unlimited Trips** — lifts the 3-trip cap when Trips ships

**Not Pro:** Data export (GPX / JSON). Users always own their own data and can export it free. See [Roadmap](Roadmap) "Later" section.

## Free caps (new)

- Scouting: 10 max
- Trips: 3 max (when Trips ships)

## Pricing — three options open

Leaning: no monthly. Annual + lifetime.

**A — Simple supporter (recommended):** Annual $39/yr + Founder Lifetime $99 (first 100 buyers or 90 days)

**B — Three-tier Strava-style:** Monthly $4.99, Annual $39/yr, Founder Lifetime $99

**C — Founder-first:** Founder Lifetime $99 uncapped, Annual $49/yr

## Tech approach

- RevenueCat wraps StoreKit + Play Billing
- Entitlement lives in RevenueCat (not a DB column). Webhook → `subscription_status` table for server-side checks.
- Offline cache already works. Tile packs = `@rnmapbox/maps` OfflineManager, new UI for region selection.
- Scout Pin 10-cap: client-side check + Postgres trigger as backstop.

## Open decisions

1. Pricing: A, B, or C?
2. Tile packs v0 (beta) or slip to v0.1?
3. Map color treatment for Pro pins — yes/no?
4. Retire "Buy us a coffee" button or keep alongside?
5. Scout Pin 10-cap: grandfather existing users above 10, or enforce immediately?
6. Founder lifetime: cap 100 buyers, 90 days, first-to-hit?

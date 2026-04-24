# WanderPins Pro

**Status:** Next up after Scout Pins.

## Overview

- **Paid supporter tier.** Closer to Strava or Obsidian Catalyst than Yelp Premium.
- **Real utility, not just a badge.** Offline maps ship day one.
- **Three unlocks:** offline maps, a visible Pro badge, no caps on Scouting or Trips.
- **Annual + lifetime pricing.** No monthly.

## Free vs Pro

| | Free | Pro |
|---|---|---|
| Pin creation, map, comments, likes, sharing | ✓ | ✓ |
| Scouting | 10 max | Unlimited |
| Trips (when Trips ships) | 3 max | Unlimited |
| Offline cached pins | ✓ | ✓ |
| Offline tile packs (download a region) | — | ✓ (beta) |
| Pro badge | — | ✓ |
| Data export (GPX / JSON) | ✓ | ✓ |

Export stays free — users always own their data.

## UX

### Where the paywall shows up

Four surfaces, none extractive:

1. **Settings** — passive "Upgrade to Pro" row, always visible
2. **Offline feature** — tap "Download this region" → paywall (direct value→paywall link)
3. **Onboarding** — soft upsell post-signup, dismissable
4. **Profile** — subtle "Become a supporter" CTA on own profile

Never paywalled: creating pins, sharing, following, commenting, liking.

### Paywall screen

Modal. Three pricing cards, restore purchases, Privacy + Terms links, dismiss button. Paper design needed.

### Pro badge

- Small mark next to the username
- Shows on: profile header, pin detail, comments, follower list, notifications
- Map: Pro pins render a subtly different color (TBD — warmer accent, one treatment across the board)
- No crowns, no gold, no animations

### Upgrade flow

One tap. RevenueCat surfaces StoreKit / Play Billing sheet, user confirms, entitlement active.

### Restore purchases

Required by Apple. Button in Settings. Auto-attempt on fresh install with the same Apple ID.

## Pricing — three options

Leaning A or C. No monthly.

**A — Simple supporter** (recommended)
Annual $39/yr + Founder Lifetime $99 (first 100 buyers or 90 days)

**B — Three-tier, Strava-style**
Monthly $4.99 + Annual $39/yr + Founder Lifetime $99

**C — Founder-first**
Founder Lifetime $99 uncapped + Annual $49/yr

## Tech

- **RevenueCat** wraps StoreKit + Play Billing
- Entitlement lives in RevenueCat, not a DB column. Webhook → `subscription_status` cache for server-side checks.
- **Offline cache** already works via React Query persistence. Tile packs use `@rnmapbox/maps` OfflineManager — new UI for region selection.
- **Scout 10-cap** — client-side check + Postgres trigger as backstop.

## Open decisions

1. Pricing — A, B, or C?
2. Tile packs in v0 (beta) or slip to v0.1?
3. Map color treatment for Pro pins — yes/no?
4. Retire "Buy us a coffee" button when Pro ships?
5. Scout 10-cap — grandfather existing users or enforce immediately?
6. Founder Lifetime mechanics — 100 buyers / 90 days / first-to-hit?

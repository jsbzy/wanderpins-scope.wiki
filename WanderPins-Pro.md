# WanderPins Pro

**Status:** Next up after Scout Pins.

## Overview

WanderPins exists to help people share the places they love privately, with people they trust. It's 100% user-supported, not investor- or advertising-focused. We're introducing Pro to give supporters three things at launch: offline map downloads, a visible Pro badge, and unlimited Scouting and Trips, with more landing over time.

## Free vs Pro

| | Free | Pro |
|---|---|---|
| Pin creation, map, comments, likes, sharing | Yes | Yes |
| Scouting | 10 max | Unlimited |
| Trips (when Trips ships) | 3 max | Unlimited |
| Offline cached pins | Yes | Yes |
| Offline tile packs (download a region) | No | Yes (beta) |
| Pro badge | No | Yes |
| Data export (GPX / JSON) | Yes | Yes |



## UX

### Where the paywall shows up

Four surfaces, none extractive:

1. **Settings.** Passive "Upgrade to Pro" row, always visible.
2. **Offline feature.** Tap "Download this region" to trigger the paywall. The most direct value-to-paywall link.
3. **Onboarding.** Soft upsell post-signup, dismissable.
4. **Profile.** Subtle "Become a supporter" CTA on own profile.

Never paywalled: creating pins, sharing, following, commenting, liking.

### Paywall screen

Modal. Three pricing cards, restore purchases, Privacy + Terms links, dismiss button. Paper design needed.

### Pro badge

- Small mark next to the username. Marks you as a supporter.
- Shows on: profile header, pin detail, comments, follower list, notifications.
- Map: Pro pins render a subtly different color (TBD, warmer accent, one treatment across the board).
- No crowns, no gold, no animations.

### Upgrade flow

One tap. RevenueCat surfaces the StoreKit / Play Billing sheet, user confirms, entitlement active.

### Restore purchases

Required by Apple. Button in Settings. Auto-attempt on fresh install with the same Apple ID.

## Pricing options

**A. Simple supporter** (recommended)
Annual $39/yr + Founder Lifetime $99 (first 100 buyers or 90 days)

**B. Three-tier**
Monthly $4.99 + Annual $39/yr + Founder Lifetime $99

**C. Founder-first**
Founder Lifetime $99 uncapped + Annual $49/yr

## Tech

- **RevenueCat** wraps StoreKit + Play Billing.
- Entitlement lives in RevenueCat, not a DB column. Webhook to `subscription_status` cache for server-side checks.
- **Offline cache** already works via React Query persistence. Tile packs use `@rnmapbox/maps` OfflineManager, new UI for region selection.
- **Scout 10-cap.** Client-side check + Postgres trigger as backstop.

## Open decisions

1. Pricing: A, B, or C?
2. Tile packs in v0 (beta) or slip to v0.1?
3. Map color treatment for Pro pins: yes or no?
4. Retire "Buy us a coffee" button when Pro ships?
5. Scout 10-cap: grandfather existing users or enforce immediately?
6. Founder Lifetime mechanics: 100 buyers, 90 days, or first-to-hit?

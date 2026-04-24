# WanderPins Pro

**Status:** Next up after Scout Pins.

## Overview

WanderPins exists to help people share the places they love privately, with people they trust. It's 100% user-supported. No investors, no advertisers. Subscribing to Pro keeps it that way, and gives you offline map downloads, a visible Pro badge, and unlimited Scouting and Trips, with more landing over time.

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



## Pro Onboarding

Pro shows up at natural moments throughout the app, never as a block. The free experience stays full; these are just the places users will notice Pro exists.

- **Settings row.** An always-visible "Upgrade to Pro" row in Settings. A low-key entry point for anyone curious.
- **Offline feature.** Tapping "Download this region" to use the map offline opens the Pro screen. The most direct value-to-Pro link.
- **Signup upsell.** A soft, dismissable Pro introduction after signup. Never blocks onboarding.
- **Profile CTA.** A small "Become a supporter" link on your own profile. Subtle, mission-flavored.

All four touchpoints open the same Pro screen: the three pricing options, purchase via native App Store or Google Play Billing, and a Restore Purchases option for existing subscribers on a new device. Never promoted: creating pins, sharing, following, commenting, liking.

## Pro Features

### Offline map downloads

The day-one Pro feature. Download a region of the map so it works offline when cell service drops. Cached pin data is already available offline for everyone at no cost; tile packs (the actual map imagery) are the Pro unlock. Ships as a beta at launch to give us time to refine the region-selection and storage UX before making it a headline feature.

### Pro badge

A small mark next to the username, shown wherever the profile appears: profile header, pin detail, comments, follower list, notifications. On the map, Pro pins can render with a subtly different color so supporters are visible in context. It's a supporter signal, not a status symbol. Restrained design. No crowns, no gold, no animations.

### Unlimited Scouting

Scouting is how users save pins they want to check out later. Free accounts can save up to 10 Scouts at a time. Pro lifts the cap entirely. For users who actively build libraries of places to explore, Pro removes the friction of juggling a saved list.

### Unlimited Trips

When Trips ships (as a free feature), every account can build up to 3 Trips. Pro removes that cap. Trips link multiple pins into a sequence: the primary way to plan or document a multi-stop journey. Power users shouldn't have to delete old Trips to start new ones.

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

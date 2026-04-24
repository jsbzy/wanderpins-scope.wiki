# WanderPins Pro

**Status:** Next up after Scout Pins.

## Overview

WanderPins exists to help people share the places they love privately, with people they trust. It's 100% user-supported. No investors, no advertisers. Subscribing to Pro keeps it that way, and gives you offline access to your network's pins, downloadable map regions, a visible Pro badge, and unlimited Scouting and Trips, with more landing over time.

## Free vs Pro

| | Free | Pro |
|---|---|---|
| Pin creation, map, comments, likes, sharing | Yes | Yes |
| Scouting | 10 max | Unlimited |
| Trips (when Trips ships) | 3 max | Unlimited |
| Your own pins, offline | Yes | Yes |
| Your network's pins, offline | No | Yes |
| Unverified pins, offline | No | Yes |
| Downloadable map tile packs | No | Yes (beta) |
| Pro badge | No | Yes |
| Data export (GPX / JSON) | Yes | Yes |

**Principle:** users always have offline access to their own content. You never pay to see what you created. Pro extends offline access to everything that isn't yours: network pins, unverified pins, and downloadable map imagery.



## Pro Onboarding

Pro shows up at natural moments throughout the app, never as a block. The free experience stays full; these are just the places users will notice Pro exists.

- **Settings row.** An always-visible "Upgrade to Pro" row in Settings. A low-key entry point for anyone curious.
- **Offline feature.** Tapping "Download this region" to use the map offline opens the Pro screen. The most direct value-to-Pro link.
- **Signup upsell.** A soft, dismissable Pro introduction after signup. Never blocks onboarding.
- **Profile CTA.** A small "Become a supporter" link on your own profile. Subtle, mission-flavored.

All four touchpoints open the same Pro screen: the three pricing options, purchase via native App Store or Google Play Billing, and a Restore Purchases option for existing subscribers on a new device. Never promoted: creating pins, sharing, following, commenting, liking.

## Pro Features

### Offline experience

Your own pins always work offline. That's core to "you own your data." You should never need to pay to access what you created.

Pro extends the offline experience in three ways:

- **Your network's pins cached offline.** See the pins your friends have shared with you even when cell service drops. Free accounts need a connection to load network content.
- **Unverified pins cached offline.** See the external scout-data layer (BLM, USFS, Crown Land, Mexican overlanding corridors) offline when you're exploring somewhere new without signal.
- **Downloadable map tile packs.** Select a region, download the map imagery, use the full map offline anywhere. Ships as beta at launch to give us time to refine the region-selection and storage UX.

### Pro badge

A small mark next to the username, shown wherever the profile appears: profile header, pin detail, comments, follower list, notifications. On the map, Pro pins can render with a subtly different color so supporters are visible in context. It's a supporter signal, not a status symbol. Restrained design. No crowns, no gold, no animations.

### Unlimited Scouting

Scouting is how users save pins they want to check out later. Free accounts can save up to 10 Scouts at a time. Pro lifts the cap entirely. For users who actively build libraries of places to explore, Pro removes the friction of juggling a saved list.

### Unlimited Trips

When Trips ships (as a free feature), every account can build up to 3 Trips. Pro removes that cap. Trips link multiple pins into a sequence: the primary way to plan or document a multi-stop journey. Power users shouldn't have to delete old Trips to start new ones.

## Pricing

Keep it simple. Two options; annual comes with a discount. 

EXAMPLE [AllTrails Anchor]

- **Annual:** $79.99/yr (works out to $6.67/month, billed once a year)
- **Monthly:** $9.99/mo ($119.88/yr if paid monthly)

Annual saves about $40 a year, roughly 33% off. Prices shown are an example anchor, not final.

### Other options under consideration

**A. Simple supporter**
Annual $39/yr + Founder Lifetime $99 (first 100 buyers or 90 days)

**B. Low + founder**
Monthly $4.99 + Annual $39/yr + Founder Lifetime $99

**C. Founder-first**
Founder Lifetime $99 uncapped + Annual $49/yr

See [Pricing References](Pricing-References) for how comparable apps in our space price their tiers.

## Naming

"Pro" is a placeholder. We haven't committed to what this tier is actually called.

### Options on the table

- **Pro.** Industry default. Generic, utility-forward. Used by Trailforks, The Dyrt.
- **Plus.** Soft, accessible, Apple-family vibe. Used by AllTrails.
- **Premium.** Corporate-bland, safe. Used by onX, Komoot.
- **Elite.** Aspirational, hierarchical. Used by onX as its top tier.
- **Membership.** Community-forward, identity over transaction. Used by onX as an umbrella term.
- **Subscription.** Neutral, least branded, most honest. Used by Strava.
- **Supporter.** Direct, mission-aligned. Matches our "user-supported" framing. Unused in the outdoor category.
- **Catalyst.** Mission-aligned supporter-license pattern. Used by Obsidian.

### What peers do

- **AllTrails:** two tiers, Plus + Peak
- **Strava:** single tier, just called Subscription
- **onX Offroad:** Memberships (Premium + Elite)
- **Trailforks:** Pro (with Outside+ bundle)
- **The Dyrt:** PRO (all-caps)
- **Komoot:** Premium
- **Obsidian:** Catalyst (supporter license)
- **Signal:** Donation (tiered badges, nonprofit)

### Leaning

Given our "100% user-supported" framing, the names that reinforce it best are **Supporter** or **Membership**. **Plus** is the safest commercial choice. **Pro** stays if we want the utility reading to dominate.

See [Pricing References](Pricing-References) for the full breakdown of each.

## Tech

- **RevenueCat** wraps StoreKit + Play Billing.
- Entitlement lives in RevenueCat, not a DB column. Webhook to `subscription_status` cache for server-side checks.
- **Offline cache** already works via React Query persistence (currently caches everything the user has access to). To implement the own-vs-network split, we'd tag cached records by ownership and gate network-pin hydration on entitlement. Tile packs use `@rnmapbox/maps` OfflineManager, new UI for region selection.
- **Scout 10-cap.** Client-side check + Postgres trigger as backstop.

## Open decisions

1. Pricing: A, B, or C?
2. Tile packs in v0 (beta) or slip to v0.1?
3. Map color treatment for Pro pins: yes or no?
4. Retire "Buy us a coffee" button when Pro ships?
5. Scout 10-cap: grandfather existing users or enforce immediately?
6. Founder Lifetime mechanics: 100 buyers, 90 days, or first-to-hit?

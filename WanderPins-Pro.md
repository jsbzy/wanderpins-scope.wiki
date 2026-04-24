# WanderPins Pro

**Status:** Phase 1 UX in progress on `feature/pro-ux`. Iterating in Android emulator with a dev-only Pro toggle. No backend or IAP wiring yet.

## Overview

WanderPins is private travel pins you share with people you trust. It's 100% user-supported. No investors, no advertisers. Subscribing to Pro keeps it that way, and gives you offline access to your network's pins, downloadable map regions, a visible Pro badge, and unlimited Scouting and Trips, with more landing over time.

## Scope v1 (launch)

Pro v1 ships lean. Everything marked (v1) is in the Pro launch scope. Offline features scope separately per feature and ship as later Pro sub-releases.

**In v1:**
- Subscriptions (monthly + annual)
- Pro badge on profile
- Unlimited Scouts
- Unlimited Trips (when Trips itself ships)
- Pro upgrade screen with 4 entry points

**Deferred to later Pro releases:**
- Offline network pins
- Offline unverified (scout) pins
- Downloadable map tile packs

Each deferred feature gets its own PRD and its own `feature/pro-*` branch.

## Free vs Pro

| | Free | Pro |
|---|---|---|
| Pin creation, map, comments, likes, sharing | Yes | Yes |
| Scouting | 10 max | Unlimited (v1) |
| Trips (when Trips ships) | 3 max | Unlimited (v1) |
| Your own pins, offline | Yes | Yes |
| Your network's pins, offline | No | Yes (later) |
| Unverified pins, offline | No | Yes (later) |
| Downloadable map tile packs | No | Yes (later, beta) |
| Pro badge | No | Yes (v1) |
| Data export (GPX / JSON) | Yes | Yes |

**Principle:** users always have offline access to their own content. You never pay to see what you created. Pro extends offline access to everything that isn't yours: network pins, unverified pins, and downloadable map imagery.

## Pro Onboarding

Pro shows up at natural moments throughout the app, never as a block. The free experience stays full; these are just the places users will notice Pro exists.

- **Settings row.** An always-visible "Upgrade to Pro" row in Settings. A low-key entry point for anyone curious.
- **Offline feature.** Tapping "Download this region" to use the map offline opens the Pro screen. The most direct value-to-Pro link.
- **Signup upsell.** A soft, dismissable Pro introduction after signup. Never blocks onboarding.
- **Profile CTA.** A small "Become a supporter" link on your own profile. Subtle, mission-flavored.

All four touchpoints open the same Pro screen: the two pricing options, purchase via native App Store or Google Play Billing (RevenueCat), and a Restore Purchases option for existing subscribers on a new device. Never promoted: creating pins, sharing, following, commenting, liking.

## Pro Features

### Offline experience (deferred beyond v1)

Your own pins always work offline. That's core to "you own your data." You should never need to pay to access what you created.

Pro extends the offline experience in three ways, each scoped as its own future release:

- **Your network's pins cached offline.** See the pins your friends have shared with you even when cell service drops. Free accounts need a connection to load network content.
- **Unverified pins cached offline.** See the external scout-data layer (BLM, USFS, Crown Land, Mexican overlanding corridors) offline when you're exploring somewhere new without signal.
- **Downloadable map tile packs.** Select a region, download the map imagery, use the full map offline anywhere. Ships as beta when it lands.

### Pro badge (v1)

A small mark next to the username, shown wherever the profile appears: profile header, pin detail, comments, follower list, notifications. Not applied to pins on the map (v1). Restrained design. No crowns, no gold, no animations. Exact visual to be explored in the emulator, 3 to 4 variants. Label reads "Pro".

### Unlimited Scouting (v1)

Scouting is how users save pins they want to check out later. Free accounts can save up to 10 Scouts at a time (current placeholder, subject to change). Pro lifts the cap entirely. At Scout #11 for Free users, show a hard-block modal with a Pro upsell.

### Unlimited Trips (v1, when Trips ships)

When Trips ships (as a free feature), every account can build up to 3 Trips. Pro removes that cap. Trips link multiple pins into a sequence: the primary way to plan or document a multi-stop journey. Power users shouldn't have to delete old Trips to start new ones. Same hard-block pattern at Trip #4.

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

**Decision for launch:** one tier, monthly + annual. No founder tier at launch. A/B/C alternates kept here for future reference.

See [Pricing References](Pricing-References) for how comparable apps in our space price their tiers.

## Naming

**Decision (2026-04-24): Pro.** Pro-led hero with the mission demoted to a secondary line. Reasoning: "Supporter" framing read too soft at the top of the screen and obscured what users actually get. Pro reads as a product tier, lets benefits lead, and keeps the mission available in a trust-building supporting sentence. Peer apps in our space (Trailforks, The Dyrt) use Pro; it's the idiom.

Phase 1 UX reflects this:

- Screen title: "Upgrade to Pro"
- H1: "Save every spot. Map every trip."
- Sub: "Scout without limits. Take your network offline."
- Mission body (smaller / gray): "WanderPins has no investors and no ads. Pro is what keeps it that way."
- CTA: "Upgrade"
- Post-upgrade: "You're Pro." / "Thanks for keeping WanderPins independent."
- Badge label: Pro
- Settings / profile entry points: "Upgrade to Pro" / "Manage Pro"

Alternates kept below for future reference only.

### Alternates considered

#### Options on the table

- **Pro.** Industry default. Generic, utility-forward. Used by Trailforks, The Dyrt.
- **Plus.** Soft, accessible, Apple-family vibe. Used by AllTrails.
- **Premium.** Corporate-bland, safe. Used by onX, Komoot.
- **Elite.** Aspirational, hierarchical. Used by onX as its top tier.
- **Membership.** Community-forward, identity over transaction. Used by onX as an umbrella term.
- **Subscription.** Neutral, least branded, most honest. Used by Strava.
- **Supporter.** Direct, mission-aligned. Matches our "user-supported" framing. Unused in the outdoor category.
- **Catalyst.** Mission-aligned supporter-license pattern. Used by Obsidian.

#### What peers do

- **AllTrails:** two tiers, Plus + Peak
- **Strava:** single tier, just called Subscription
- **onX Offroad:** Memberships (Premium + Elite)
- **Trailforks:** Pro (with Outside+ bundle)
- **The Dyrt:** PRO (all-caps)
- **Komoot:** Premium
- **Obsidian:** Catalyst (supporter license)
- **Signal:** Donation (tiered badges, nonprofit)

See [Pricing References](Pricing-References) for the full breakdown of each.

## Lapsed Pro

When a Pro subscription expires, the app must degrade gracefully. The principle: **never delete user-created data.**

| Feature | On lapse |
|---|---|
| Scouts over the Free cap | Read-only. User can delete but cannot add new until back under cap. |
| Trips over the Free cap | Read-only. Same pattern. |
| Tile packs (later) | Purged immediately. Too bulky to keep around speculatively. |
| Offline network pin cache (later) | Purged immediately. |
| Offline unverified pin cache (later) | Purged immediately. |
| Pro badge | Removed immediately. |
| Own pins | Unaffected. Always accessible. |

Pattern matches industry norms (AllTrails, Komoot, Strava): historical saves preserved, new saves blocked, downloaded content that isn't user-created is purged.

## Tech

### Subscription infrastructure

**RevenueCat** for IAP across iOS, Android, and web. Chosen over rolling our own (StoreKit 2 + Play Billing + Stripe direct) because it collapses three platforms' receipt validation, webhooks, entitlement reconciliation, promo codes, family sharing, and lifecycle events (renewal, grace period, lapse) into one SDK. Cost: 1% of transactions over the first $10K/month. Fair trade vs. weeks of engineering and ongoing maintenance.

Revisit only if transaction volume crosses $500K/year.

### Entitlement model

- `profiles.is_pro` (boolean) and `profiles.pro_expires_at` (timestamp) in the database.
- RevenueCat webhook writes to these fields on subscription events.
- **Server-enforced:** cap-lift logic (Scouts, Trips) checks `is_pro` in the save RPC. Prevents client-side bypass.
- **UX-gated:** offline features (network pins, unverified pins, tile packs) are gated in the client. Server doesn't restrict which pin data is sent. Sufficient protection at this scale; server-side gating would require architectural changes for little real-world gain.

### Phase 1 dev toggle

During `feature/pro-ux`, `is_pro` is sourced from an `AsyncStorage` flag togglable via a dev-menu row. Lets the UX get built and iterated without any IAP, webhook, or DB wiring. When Phase 2 (subscriptions) lands, the flag becomes a fallback used only in dev builds.

## Open decisions

| Question | Status | Notes |
|---|---|---|
| Tier name | Decided | Pro. Locked 2026-04-24 after testing Supporter-led copy. See Naming. |
| Final pricing (annual and monthly) | Open | $79.99/yr + $9.99/mo is anchor, not locked |
| Badge visual design | Open | 3 to 4 variants to compare in emulator |
| "Manage Supporter" destination | Open | RevenueCat hosted page vs. in-app management screen |
| Scout cap limit | Open | Placeholder 10. Revisit before subscriptions ship. |
| Brad's input | Pending | Share wiki when Phase 1 UX is presentable |

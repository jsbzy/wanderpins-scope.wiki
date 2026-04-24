# Roadmap

Pitch: _the private travel journal you share with people you trust._

Users today: 20–100. #1 pains: empty map, confusing onboarding. Core unlock: the engagement loop.

## Now

**[Scout Pins](Scout-Pins)** — in progress, shipping this week.
Cold-start data layer. Fixes the empty map. West coast scraped, conversion flow in active branch.

## Next

1. **[WanderPins Pro](WanderPins-Pro)** — supporter tier. Offline pins, Pro badge, unlimited Scouting. Pricing A/B/C open.
2. **[Engagement Loop](Engagement-Loop)** — close Pin → Scout → Visit → Check-in → Notify-back. Minimum: check-in, notify, scout-a-pin.

## Later

Alive on the backlog, not actively sequenced. Mix of "will probably do" and "maybe." See [Kanban](https://github.com/jsbzy/wanderpins-scope/projects) for the live view.

- Pin Upgrades (manual pin, visibility tiers, amalgamated cards)
- DB Refactor (pulled in when Engagement Loop needs it)
- Offline Mode (cached pins + tile packs; tile packs fold into Pro v0)
- Data Export (GPX / JSON — always free, users should always own their data)
- Web Refresh & Deep Links
- Strava / AllTrails
- Grouped Pins
- Trips Beta
- 2.0 Onboarding
- Marketing + onboarding funnel (separate track from feature work)

## Future / experimental

Not scoped yet. Keep thinking.

- Map Augmentation Pins — click the map, AI generates a personal scout pin from satellite/topo/land-use data.
- WanderPins MCP — chat with your data via Claude / ChatGPT.

## Principles

- Assume agent velocity. Don't plan in "hours per week."
- Balance cycles: polish pass, then capability pass, then polish.
- Sequence by what excites us to build.
- Onboarding and marketing are one funnel, not two separate problems.

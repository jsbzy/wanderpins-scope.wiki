# Scout Pins

**Status:** In progress. Shipping this week.

## What it is

The cold-start data layer. External data (BLM, USFS, Crown Land, Mexican overlanding corridors) scraped and enriched, surfaced as "Unverified Pins" on the map. Users convert them to their own pins once they've actually visited.

Fixes the #1 user pain: empty map.

## What's left

- Finish preview-branch QA (iOS + Android)
- Merge `feature/scout-rename-and-refinement`
- Ship

## What's shipped already

West coast scraped (US, Canada, Mexico corridors). Enrichment model built. App-side display complete. Rename migration applied (`scout_pins` → `unverified_pins`, `scoping_pins` → `scout_pins`).

## Open questions

- Scenario B (Scout → verified pin conversion UX): PRD before this ships?
- Post-launch geographic expansion: east coast US, interior Mexico. Data op, not code.

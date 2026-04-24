# Engagement Loop

**Status:** Next after Pro. Biggest user-value investment.

## The loop

Pin → Share → Friend scouts → Friend visits → Check-in → Notify back to pin owner

This is the thing that makes the app come alive. Right now, pins are a solo object with likes and comments. Closing the loop makes every pin a small shared experience.

## Minimum to make it real

- **Check-in** on a pin (log a visit — date, maybe note + photo)
- **Notify back** to the pin owner when someone in their network checks in
- **Scout a pin** (save for later) — already half-built; tie it to the check-in trigger

That's it. Everything else (tagging friends, visit timeline UI, freshness indicators, conditions) can come later.

## What this needs

Some schema work — `pin_visits` or equivalent. Decide extent when we scope. Don't necessarily need a full "DB Refactor" release — maybe just the minimum columns.

## What this doesn't include (yet)

- Tagging friends on a pin (Scenario E)
- Grouped/amalgamated pins (Scenario F)
- Conditions/freshness on visits
- Threaded discussion on visits

Keep scope tight. The validation loop is the atomic unit. Decorations come later.

## Why it matters

User quote (from interview): _"The core engagement loop of Pin → Share → Friends scout → Visit/Check-in → Notifies back to original user. We need to nail this loop."_

Without this, WanderPins is a private Pinterest. With it, it's a trust graph.

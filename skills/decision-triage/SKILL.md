name
:
decision-triage
description
:
Use this skill whenever batch-filtering, scoring, ranking, or quality-triaging multiple items, leads, files, or candidate outputs so that heavy reasoning quota is reserved only for top winners.
Decision Triage (gemini-decision-1)

Use Google's zero-output-token decision model to filter batches cheaply and rapidly before invoking heavy reasoning models or /swarm.

1. Primary Engine
Endpoint: POST https://generativelanguage.googleapis.com/v1beta/decisions?key=$GEMINI_API_KEY
Model: models/gemini-decision-1
Advantage: Calibrated 0.00–1.00 probability scores in <1s with 0 output tokens ($0.00 output cost).
2. Prerequisites & Fallback
gemini-decision-1 uses a Google AI Studio GEMINI_API_KEY (billed separately from Google AI Pro).
If $env:GEMINI_API_KEY is missing:
For large batches (>= 10 items), pause and ask the user to configure GEMINI_API_KEY rather than burning Google AI Pro reasoning quota.
For small batches (< 10 items), fall back to concise weighted rubric scoring with a lightweight model.
3. Weighted Scoring & Routing

Define domain-specific boolean/rubric criteria whose weights sum to 1.0 (example ATLAS hospitality weights: menu_outdated 0.22, site_mobile_weak 0.20, no_direct_booking 0.18, photo_gap 0.16, strong_demand 0.12, reachable_contact 0.12).

Compute the weighted composite score and route strictly into three tiers:

>= 0.85 -> HOT: Advance to full production / parallel workers / /swarm.
0.38 – 0.84 -> WARM: Place in nurture or secondary review queue.
< 0.38 -> SKIP: Archive immediately; do not spend downstream tokens.
4. Output Contract
Record each item's per-criterion probabilities, composite score, tier (HOT / WARM / SKIP), and source evidence.
Never fan out /swarm or asset generation on items below the HOT threshold unless explicitly overridden by the user.

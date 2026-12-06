# SCORECARD-J3 — the design jury, seat three

<!--
One scorecard per juror (J1–J3), launched fresh on the intent brief plus the dossier —
nothing else — with launch prompts identical across jurors. J3 scored the field after the
E7 rework, so the field is O1, O2, O3′. Scores are recorded, never averaged into a verdict;
the verdict informs the human, never decides.
-->

| | |
|---|---|
| **Author** | J3 · `deepseek-anthropic` · deepseek-flash[1m] · 22 Nov 2026 (fictional) |
| **Juror** | seat three of three |
| **Intake** | the intent brief, then the dossier — nothing else |
| **Verdict** | advisory — informs the human at G4 |

**Blind-intake statement:** *"I scored from the intent brief and the dossier only; I have not seen another juror's scores."*

## Rubric scores

The fixed rubric — every option scored on all six dimensions, one to five. Every score
carries an evidence label: what I saw, and where in the dossier. A bare number is not a
score.

| Option | Dimension | Score (1–5) | Evidence — what I saw, where |
|---|---|---|---|
| O1 | constraint fit | 5 | the no-signal row is O1's home ground — local store primary (O1 spine) |
| O1 | requirement coverage | 3 | family rows strained, per its own trade-offs (O1 trade-offs) |
| O1 | build risk | 4 | nothing distributed (O1 stack) |
| O1 | operate/evolve risk | 3 | no hosting; update pace is the user's (O1 deployment shape) |
| O1 | effort/complexity | 4 | UI + local store (O1 effort/complexity) |
| O1 | reference-requirement fit | N/A | the brief declares no references |
| O2 | constraint fit | 3 | hosting cap survivable; no-signal needs real client work (O2 constraint fit) |
| O2 | requirement coverage | 5 | family rows native (O2 trade-offs) |
| O2 | build risk | 3 | the offline wedge (O2 risks) |
| O2 | operate/evolve risk | 3 | one VM (O2 deployment shape) |
| O2 | effort/complexity | 3 | two ends + offline (O2 effort/complexity) |
| O2 | reference-requirement fit | N/A | the brief declares no references |
| O3′ | constraint fit | 4 | capture local, family eventual (O3′ constraint fit) |
| O3′ | requirement coverage | 3 | coverage via relay, freshness bounded (O3′ trade-offs) |
| O3′ | build risk | 3 | queue semantics (O3′ risks) |
| O3′ | operate/evolve risk | 3 | relay to watch (O3′ trade-offs) |
| O3′ | effort/complexity | 4 | relay weight (O3′ effort/complexity) |
| O3′ | reference-requirement fit | N/A | the brief declares no references |

## Concerns

Per option, every concern worth recording — a concern without an option is noise.

| Option | Concern | Disqualifying concern (yes/no) | What it defeats — which requirement or constraint |
|---|---|---|---|
| O1 | family view is an append, not a spine — expect it late and weaker | no | orders CAP-3/CAP-4 last |
| O2 | the offline wedge can silently grow a second source of truth | no | risks CAP-1/CAP-2 consistency |
| O3′ | exactly-once relay semantics are easy to claim and hard to prove | no | risks CAP-2 correctness under flaky signal |

No disqualifying concerns on this field.

## Ranking

Advisory. The human follows it or overwrites it — either way the rationale lands in the
decision record.

1. O1 — the constraint the trail imposes is the one O1 was born for.
2. O2 — the family story is the product's centre; the wedge is engineering, not doctrine.
3. O3′ — the relay answers the disqualifier but the family view stays second-class fresh.

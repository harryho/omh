# SCORECARD-J2 — the design jury, seat two

<!--
One scorecard per juror (J1–J3), launched fresh on the intent brief plus the dossier —
nothing else — with launch prompts identical across jurors. J2 scored the field after the
E7 rework, so the field is O1, O2, O3′. Scores are recorded, never averaged into a verdict;
the verdict informs the human, never decides.
-->

| | |
|---|---|
| **Author** | J2 · `kimi` · kimi-k3.1-pro · 22 Nov 2026 (fictional) |
| **Juror** | seat two of three |
| **Intake** | the intent brief, then the dossier — nothing else |
| **Verdict** | advisory — informs the human at G4 |

**Blind-intake statement:** *"I scored from the intent brief and the dossier only; I have not seen another juror's scores."*

## Rubric scores

The fixed rubric — every option scored on all six dimensions, one to five. Every score
carries an evidence label: what I saw, and where in the dossier. A bare number is not a
score.

| Option | Dimension | Score (1–5) | Evidence — what I saw, where |
|---|---|---|---|
| O1 | constraint fit | 4 | no-signal met; the family rows depend on work O1's own trade-offs call an afterthought (O1 constraint fit) |
| O1 | requirement coverage | 3 | map/timeline native nowhere in the spine (O1 trade-offs) |
| O1 | build risk | 4 | one app, no distributed parts (O1 stack) |
| O1 | operate/evolve risk | 2 | sync complexity 2/5 — file-based sync across devices is the merge problem O1 itself flags as unpriced (O1 risks) |
| O1 | effort/complexity | 3 | UI + store is the easy half; sync later is the hard half (O1 risks) |
| O1 | reference-requirement fit | N/A | the brief declares no references |
| O2 | constraint fit | 4 | small VM inside the token cap; offline mode is deliberate client work, not a spine fight (O2 constraint fit) |
| O2 | requirement coverage | 5 | family map/timeline native to the spine (O2 trade-offs) |
| O2 | build risk | 3 | the offline wedge priced in the dossier (O2 risks) |
| O2 | operate/evolve risk | 3 | one VM to tend (O2 deployment shape) |
| O2 | effort/complexity | 3 | two ends plus offline mode (O2 effort/complexity) |
| O2 | reference-requirement fit | N/A | the brief declares no references |
| O3′ | constraint fit | 3 | no-signal met at the store; family view waits for the relay window (O3′ constraint fit) |
| O3′ | requirement coverage | 3 | full coverage claimed, freshness bounded (O3′ trade-offs) |
| O3′ | build risk | 3 | retry/exactly-once is the build risk (O3′ risks) |
| O3′ | operate/evolve risk | 3 | relay is one more moving part (O3′ trade-offs) |
| O3′ | effort/complexity | 3 | weight concentrated in the relay (O3′ effort/complexity) |
| O3′ | reference-requirement fit | N/A | the brief declares no references |

## Concerns

Per option, every concern worth recording — a concern without an option is noise.

| Option | Concern | Disqualifying concern (yes/no) | What it defeats — which requirement or constraint |
|---|---|---|---|
| O1 | the family rows survive only as later work; nothing in the spine pulls toward them | no | weakens CAP-3/CAP-4 delivery order |
| O2 | always-on VM against a token monthly cap — a busy month of hosting eats the budget row | no | strains the Hosting constraint, mitigable with a small instance |
| O3′ | a relay window means the family may see a trip hours late | no | bounds CAP-3/CAP-4 freshness, does not defeat them |

No disqualifying concerns on this field.

## Ranking

Advisory. The human follows it or overwrites it — either way the rationale lands in the
decision record.

1. O2 — the only option whose spine is the family view, with the offline wedge priced.
2. O1 — strongest on the trail, weakest where the family lives; sync complexity 2/5 caps it.
3. O3′ — honest rework, but eventual-only family view on a product whose point is sharing.

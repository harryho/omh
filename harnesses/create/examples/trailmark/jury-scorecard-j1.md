# SCORECARD-J1 — the design jury, seat one

<!--
One scorecard per juror (J1–J3), launched fresh on the intent brief plus the dossier —
nothing else — with launch prompts identical across jurors. J1 scored the original field
(O1, O2, O3), recorded the disqualifying concern on O3, and re-scored the reworked O3′ after
the E7 return. Scores are recorded, never averaged into a verdict; the verdict informs the
human, never decides.
-->

| | |
|---|---|
| **Author** | J1 · `deepseek-anthropic` · deepseek-v4-pro · 22 Nov 2026 (fictional) |
| **Juror** | seat one of three |
| **Intake** | the intent brief, then the dossier — nothing else |
| **Verdict** | advisory — informs the human at G4 |

**Blind-intake statement:** *"I scored from the intent brief and the dossier only; I have not seen another juror's scores."*

## Rubric scores

The fixed rubric — every option scored on all six dimensions, one to five. Every score
carries an evidence label: what I saw, and where in the dossier. A bare number is not a
score.

| Option | Dimension | Score (1–5) | Evidence — what I saw, where |
|---|---|---|---|
| O1 | constraint fit | 5 | no-signal row met absolutely — on-device store primary (O1 spine) |
| O1 | requirement coverage | 3 | family map/timeline rows strained — a device-local app shows nobody anything (O1 trade-offs) |
| O1 | build risk | 4 | one installed app, no distributed parts (O1 stack) |
| O1 | operate/evolve risk | 3 | no hosting to tend; installer updates at the user's pace (O1 deployment shape) |
| O1 | effort/complexity | 4 | UI + local store only (O1 effort/complexity) |
| O1 | reference-requirement fit | N/A | the brief declares no references |
| O2 | constraint fit | 2 | capture needs the client to own a real offline mode on a request/response spine (O2 constraint fit) |
| O2 | requirement coverage | 5 | family rows native — one URL, everyone sees the trip (O2 trade-offs) |
| O2 | build risk | 3 | the offline wedge — half the app server-believing, half cache-believing (O2 risks) |
| O2 | operate/evolve risk | 3 | one always-on VM inside the token cap (O2 deployment shape) |
| O2 | effort/complexity | 3 | two ends plus the offline mode (O2 effort/complexity) |
| O2 | reference-requirement fit | N/A | the brief declares no references |
| O3 | constraint fit | 1 | hosted managed store unreachable from a trail — capture has nowhere to land (O3 risks) |
| O3 | requirement coverage | 2 | first must row defeated at the data layer (O3 constraint fit) |
| O3 | build risk | 4 | least to stand up (O3 effort/complexity) |
| O3 | operate/evolve risk | 4 | scale-to-zero, nothing always-on (O3 deployment shape) |
| O3 | effort/complexity | 4 | the gap is the constraint, not the build (O3 effort/complexity) |
| O3 | reference-requirement fit | N/A | the brief declares no references |

## Concerns

Per option, every concern worth recording — a concern without an option is noise.

| Option | Concern | Disqualifying concern (yes/no) | What it defeats — which requirement or constraint |
|---|---|---|---|
| O1 | single-user assumption may harden into the data model — O1's main risk as I see it | no | risks CAP-3/CAP-4 quality, not their existence |
| O2 | offline capture bolted onto request/response is the classic wedge | no | strains CAP-1 delivery, survivable with client work |
| O3 | hosted managed store is unreachable with no signal — evidence: the intent brief's Connectivity constraint row | **yes** | defeats CAP-1 (offline capture) and the Connectivity constraint itself |

The O3 yes is E7, not an argument: the option returned to G2 for rework, then re-scoring.

## Ranking

Advisory. The human follows it or overwrites it — either way the rationale lands in the
decision record.

1. O1 — the only option whose spine treats no-signal as the normal case.
2. O2 — the family story done natively, if the offline wedge is priced honestly.
3. O3 — defeated by the connectivity constraint before design begins.

## Re-score after rework (E7) — O3′

The dossier's O3′ block, scored on the same rubric; O1 and O2 scores unchanged.

| Option | Dimension | Score (1–5) | Evidence — what I saw, where |
|---|---|---|---|
| O3′ | constraint fit | 4 | capture local, family eventual (O3′ constraint fit) |
| O3′ | requirement coverage | 4 | full field via the relay, freshness bounded by the relay window (O3′ trade-offs) |
| O3′ | build risk | 3 | queue semantics — retry/exactly-once is the risk (O3′ risks) |
| O3′ | operate/evolve risk | 3 | one relay to watch, nothing else always-on (O3′ deployment shape) |
| O3′ | effort/complexity | 3 | the weight sits in the relay (O3′ effort/complexity) |
| O3′ | reference-requirement fit | N/A | the brief declares no references |

Updated ranking — O3′ lands mid-field:

1. O1 — still the spine that treats no-signal as normal.
2. O3′ — the rework genuinely answers the disqualifier; the relay window is a real cost.
3. O2 — the wedge now has competition: O3′ meets the same constraint with less spine
   tension, though a weaker family story than O2's.

# REVIEW-D-M1 — code review (post-build)

<!--
Written by D after machine verify is green (G7.5), in parallel with E's blind test — the two
are mutually blind until both are done, and both verdicts block close independently. Read
order: spec → plan → code; never B's evidence. Trailmark's M1: repo birth. Range covers
genesis to the skeleton commit.
-->

| | |
|---|---|
| **Author** | D · `minimax-anthropic` · MiniMax-M3.1-Flash · 22 Nov 2026 (fictional) |
| **Milestone** | M1 — repo birth |
| **Spec** | `spec-v1.md` |
| **Plan** | `plan-m1-repo-birth.md` |
| **Builder** | B · `zai-anthropic` · glm-5.3-flash |
| **Reviewed range** | `init..skeleton` — the three M1 commits (fictional run; repo birth to walking skeleton) |
| **Date** | 22 Nov 2026 (fictional) |
| **Verdict** | **PASS-WITH-DEVIATIONS** |

## What I ran

Every verification command, executed personally — not quoted from the plan:

| Command | Observed result |
|---|---|
| `scripts/bootstrap.sh` (fresh clone, per the README's one command) | clean environment from nothing; dev server line printed |
| `scripts/verify.sh` | store round-trip test pass; skeleton walk pass — observed myself in the CI-equivalent run and locally |

## FR / AC coverage

One row per FR and per AC; no collapsing. M1's scope is repo birth — the rows record where
the spine stands at M1, not the whole of v1.

| Requirement | Demands | Evidence (`file:line` / test name) | Status |
|---|---|---|---|
| FR-1 (storage half at M1) | entry stored on-device, survives restart | `store/trip-store` + `skeleton_store_roundtrips_one_trip` | MET (capture UI: M2) |
| FR-2 | queued relay sync | not built at M1 — the plan scopes the relay later | UNTESTABLE at M1 |
| FR-3 | shared map view | not built at M1 | UNTESTABLE at M1 |
| FR-4 | shared timeline view | not built at M1 | UNTESTABLE at M1 |
| FR-5 | photo notes | photo reference carried by the skeleton page; capture: M2 | PARTIAL (by plan, see D1) |
| AC-1 | offline capture survives restart | `skeleton_store_roundtrips_one_trip` proves the store half | MET (store half) |
| AC-2 | flaky sync exactly-once | relay does not exist at M1 | UNTESTABLE at M1 |
| AC-3 / AC-4 | family map / timeline | not built at M1 | UNTESTABLE at M1 |
| AC-5 | photo sync | reference carried; sync pending relay | UNTESTABLE at M1 |

**Decisive AC:** AC-2 is v1's decisive criterion and is honestly unbuildable at M1 — the
plan scopes repo birth first; nothing claims it. The M1-decisive claim is the plan's own:
one page renders one stored trip end to end — proven by `walk_one_stored_trip_end_to_end`.

## Traceability chain

| Story | → FR | → AC | → test/site | Intact? |
|---|---|---|---|---|
| hiker captures offline | FR-1 | AC-1 (store half) | `skeleton_store_roundtrips_one_trip` | yes |
| family sees the trip | FR-3 | AC-3 | `walk_one_stored_trip_end_to_end` — the page exists; map layer is M2+ | yes, spine only |

No orphaned stories; no passing AC that no longer describes its story.

## Findings

| # | Severity | Finding | Evidence | Suggested fix |
|---|---|---|---|---|
| F1 | minor | The skeleton page renders the photo *reference* as text, not a thumbnail. Legitimate: A's binding answer (plan Clarifications 1, spec D1) scopes thumbnails to M2 — the code matches the recorded decision, and the deviation is against v1's final shape, not against M1's authority. | `service/trip-page` renders the reference string | M2: render thumbnails when the relay lands (already owed) |

Include: tests written to pass rather than to prove — none found; the store test proves a
round-trip, not a fixture; implementation decisions the spec never authorized — none; a
design element owed to a reference — none (no references exist).

## Deviations

| ID | Deviation | Severity | Disposition |
|---|---|---|---|
| D1 | skeleton page shows the photo reference, not a thumbnail — final v1 shape owed a thumbnail render | minor | self-accepted + logged — recorded for the deviations gate, accepted there (`auto` per config), closed in the close note |

## Verdict reasoning

**PASS-WITH-DEVIATIONS.** Repo birth is real: version control, layout, README + licence, CI
on main, one-command dev environment, and a walking skeleton whose tests I ran myself — the
spine (on-device store → service → page) is exercised end to end on day one. One minor
deviation, correctly recorded against the final shape with a dated binding answer behind it.
What would flip the verdict: a claim of sync, map, or timeline behaviour in M1's code —
there is none; the plan's scope was honest and the code stayed inside it.

> **Independence statement:** I ran the commands myself; every verdict above cites evidence. No
> verdict rests on B's summary or on green CI I did not observe. I have not seen E's report.

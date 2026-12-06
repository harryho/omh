# REVIEW-C-<SPEC | PLAN> — review (pre-build)

<!--
Written by C at G5.5 (spec) and again at G6.5 (plan). One file per review round; re-reviews
get a new dated file; old reports are never edited. Read order is the whole point: the own
checklist is derived first, only then the artifact under review is opened — never the
reverse. A FAIL returns work one phase: spec FAIL → G5, plan FAIL → G6. C blocks the
plan/build path on FAIL.
-->

| | |
|---|---|
| **Author** | C · <provider> · <model> · <date> — should differ from builder B (same model or vendor only on recorded consent) |
| **Milestone** | M<N> — <name> |
| **Round** | spec review (G5.5) / plan review (G6.5) |
| **Spec** | `notes/specs/<spec>.md` (status at review: <…>) |
| **Plan** | `notes/specs/plans/<plan>.md` (if written) |
| **Builder** | B · <provider> · <model> (for reference) |
| **Date** | <date> |
| **Verdict** | **PASS** / **PASS-WITH-DEVIATIONS** / **FAIL** |

## Annex A — my checklist, derived before reading the artifact

<Written from the spec alone: for each AC, what observable evidence would prove it; for each
story, which FR covers it. Kept verbatim as the review's anchor — this section exists before
the reviewed artifact is opened. For a `live:` AC the evidence I require is the observed
output of the real actor, not a gate name.>

| AC | Evidence it requires (my derivation) |
|---|---|
| AC-1 | |
| AC-2 | |

## Spec findings

| # | Severity | Where | Finding | Fix |
|---|---|---|---|---|
| S1 | blocker / major / minor / spec-defect | § | | |

Checks: every FR has ≥1 AC; the decisive AC is marked; every machine AC names its gate; every
external-actor AC is `live:` and names its actor; no decision left Blocking; every story
tagged `← CAP-<n>` or `NEW`; every definition-of-v1 criterion names an AC that proves it;
out-of-scope items carry reasons.

## Plan findings (if a plan exists)

| # | Severity | Where | Finding | Fix |
|---|---|---|---|---|
| P1 | | | | |

Checks: every AC has a task that proves it; no step contradicts the spec; the test story is
real (unit / functional / coverage / live / manual); a live leg pins its command, its
environment and where it runs; M1 instantiates the repo-birth checklist; no scope the inventory
never authorized.

## Verdict reasoning

<What convinced me; what a FAIL would need fixed. Deviations listed for human acceptance if
PASS-WITH-DEVIATIONS.>

> **Independence statement:** I derived Annex A before opening the reviewed artifact. This
> checklist, not the artifact's claims, is the standard I judged against.

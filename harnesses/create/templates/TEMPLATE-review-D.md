# REVIEW-D-M<N> — code review (post-build)

<!--
Written by D after machine verify is green (G7.5), in parallel with E's blind test — the two
are mutually blind until both are done, and both verdicts block close independently. Read
order: spec → plan → code; never B's evidence. One file per review round; re-reviews get a
new dated file; old reports are never edited.
-->

| | |
|---|---|
| **Author** | D · <provider> · <model> · <date> — **should differ from builder B's model** (same model or vendor only on recorded consent) |
| **Milestone** | M<N> — <name> |
| **Spec** | `notes/specs/<spec>.md` |
| **Plan** | `notes/specs/plans/<plan>.md` |
| **Builder** | B · <provider> · <model> |
| **Reviewed range** | `<from>..<to>` |
| **Date** | <date> |
| **Verdict** | **PASS** / **PASS-WITH-DEVIATIONS** / **FAIL** |

## What I ran

Every verification command, executed personally — not quoted from the plan:

| Command | Observed result |
|---|---|
| | |

## Live-leg wiring

Only when the spec names a `live:` criterion. I check the wiring, not the run: that the leg as
built reaches the real actor and not a fixture, that the actor's output is judged by the
production validator (never a weaker parallel copy), and that the recorded output came from
that actor.

| AC | Leg wired to | Validator reused | Output from the real actor? | Status |
|---|---|---|---|---|
| AC-n | <the real actor and route> | <the production check> | yes / **no — what was used instead** | WIRED / NOT WIRED |

## FR / AC coverage

One row per FR and per AC; no collapsing.

| Requirement | Demands | Evidence (`file:line` / test name) | Status |
|---|---|---|---|
| FR-1 | | | MET / PARTIAL / MISSING |
| AC-1 | | | MET / PARTIAL / MISSING / UNTESTABLE |

**Decisive AC:** <which> — <verdict>.

## Traceability chain

| Story | → FR | → AC | → test/site | Intact? |
|---|---|---|---|---|
| 1 | FR-1 | AC-1 | `<test or file:line>` | yes / **broken — why** |

The dangerous case is not a failing AC (that is loud); it is a passing AC that no longer
describes its story, or an orphaned story.

## Findings

| # | Severity | Finding | Evidence | Suggested fix |
|---|---|---|---|---|
| F1 | blocker / major / minor / spec-defect | | | |

Include: tests written to pass rather than to prove; implementation decisions the spec never
authorized; a design element owed to a reference rather than a requirement (E5).
Unnecessary comments, or comments citing spec/plan identifiers (`FR-n`, `AC-n`, `DR-n`,
task numbers), are findings with the ordinary deviation disposition.

## Deviations

| ID | Deviation | Severity | Disposition |
|---|---|---|---|
| D1 | | minor | self-accepted + logged / **escalated (major/blocker → human, E6)** |

## Verdict reasoning

<What convinced me; what would flip the verdict.>

> **Independence statement:** I ran the commands myself; every verdict above cites evidence. No
> verdict rests on B's summary or on green CI I did not observe. I have not seen E's report.

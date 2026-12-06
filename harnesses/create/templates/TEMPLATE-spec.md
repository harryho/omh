# SPEC — <outcome in plain words, not the mechanism>

<!--
Family spec law, two binding comments kept:
1. This spec holds WHAT and WHY — no file paths, no code. A decision-encoding type or
   state-machine shape is the only exception, trimmed to the decision-rich part.
2. Every AC names its proof: a machine gate it can name, a live leg against the real actor, or
   a manual verifier who can be asked.
Create adds: the decisions register opens pre-seeded from the decision record (DR-1..DR-3),
and this spec carries the two genesis forks — the definition of v1 and the architecture
decision records. Written by A at G5, after the decision gate; a FAIL at G5.5 returns here.
-->

| | |
|---|---|
| **Author** | A · <provider> · <model> · <date> |
| **Decision record** | <path — DR-1..DR-3 bound before this spec exists> |
| **Plan reference** | `notes/specs/plans/<plan>.md` (written after this spec reaches Ready) |
| **Status** | **Draft** / **Ready** / **Blocked — on D<n>** |

## Goal

≤3 sentences: what this project does for its users, carried from the confirmed intent brief.
Not the mechanism — that is the plan's job.

## User stories

Numbered. Actor + capability + benefit; a story without a benefit is a task in disguise.
Tag each with the intent-brief capability row it implements (`← CAP-<n>`) or mark it `NEW`.

1. As a <actor>, I want <capability>, so that <benefit>. `← CAP-<n>`
2. As a …, so that …. `NEW`

## Functional requirements

`FR-n`, bold lead-in, testable, judgeable by a non-developer. Mark the decisive one.

**FR-1 — <lead-in>.** <what must be true>

> **FR-<k> is the point of v1.** <why — stops it being traded away when time runs short>

## Acceptance criteria

Each ties to an FR and names its proof. Given/When/Then. Proof kinds: `machine:` a gate the
runner executes; `live:` a gate run against the real external actor — the actor and its budget
are named here, the command and its environment are pinned in the plan; `manual:` a verifier who
can be asked. When a requirement's actor is external, the criterion that proves the work is
`live:` — a fixture-only proof is a review FAIL. A human who verifies by hand stays `manual:`:
a manual proof is not a live leg.

**AC-1** *(FR-1, machine: `<gate name>`)*
> **Given** <state> **When** <action> **Then** <observable outcome>

**AC-2** *(FR-<k>, machine: `<gate>`)* — *the one that proves the work*
> **Given** … **When** … **Then** …

**AC-3** *(FR-n, live: `<the external actor — model · route, cost/round budget>`)*
> **Given** … **When** … **Then** <observable output from the real actor, recorded in the close note>

**AC-n** *(FR-n, manual: <who verifies>)* — <plain sentence>

## Definition of v1

The testable boundary of "first usable release" — what must be true for the project to
graduate. Every criterion points at the AC that proves it; a criterion no AC proves is a
wish, not a boundary.

| # | Criterion (testable) | Proven by |
|---|---|---|
| V1-1 | <what is true at v1> | AC-<n> |

**Out of v1, explicitly:** <post-v1 capability work — named so it is visibly deferred to
enhance, not forgotten>

## Architecture decision records

One ADR per genesis decision, seeded from the decision record — a decision never lives in
one place only.

**ADR-1 — <title>**
- **Context:** <the forces — which options existed, which constraints pressed>
- **Decision:** <what was chosen, and from which option>
- **Status:** accepted / superseded by ADR-<n>
- **Date:** <date>

## Decisions register

DR rows arrive pre-answered from the decision record; new decisions land here. Answers are
recorded in place (strike through, answer, date) so the reasoning survives. The spec cannot
reach Ready while any decision is Blocking.

| ID | Decision | Owner | Blocking? |
|---|---|---|---|
| DR-1 | ~~<from the decision record>~~ ✅ **<answer> — <date>** | — | — |
| **D1** | <question, with a recommendation> | <owner> | Yes / No |

## Out of scope

- <exclusion> — *with a reason; an unexplained exclusion reads as an oversight.*

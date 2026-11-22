# DECISION — the gate, recorded

<!--
Filled at G4, after every scorecard is recorded. The decision gate is human by law and
cannot be configured to auto — the orchestrator records, the human decides; nothing
downstream (spec, plan, code) exists before this record does. The jury verdict is advisory:
followed or overwritten, either way the rationale line is filled. Decisions are contracts —
a decision that changes is edited in place with a date, never silently replaced.
-->

| | |
|---|---|
| **Author** | Orchestrator (records) · <provider> · <model> · <date> |
| **Decided by** | <the human — by law> |
| **Jury verdict (advisory)** | <ranking summary, one line — juror letters> |
| **Date** | <date the human decided> |

## The decision

**Chosen option or composed mix:** <option id — or the mix>

| Component of the mix | Source option |
|---|---|
| <component> | <option id it is taken from> |

<!-- A whole-option pick deletes the mix table; a mix accounts for every component. -->

**Rationale:** <why this option or mix — what the evidence showed, which constraints decided it>

**Verdict:** `jury-followed` or `jury-overwritten` — keep exactly one, delete the other; an
ambiguous verdict is no verdict.

**Overwrite rationale (only when `jury-overwritten`):** <what the human weighed against the
jury's ranking — mandatory; overwriting without this line is not a recorded decision>

## Register rows seeded

These rows land in the spec's decisions register verbatim — they bind everything downstream:

| ID | Decision | Bound value | Date |
|---|---|---|---|
| DR-1 | Architecture — pattern + spine decisions | <the pattern; the three named spine decisions> | <date> |
| DR-2 | Stack — bound with versions | <the chosen option's stack list> | <date> |
| DR-3 | Definition of v1 pointer | <the spec section that will carry it> | <date> |

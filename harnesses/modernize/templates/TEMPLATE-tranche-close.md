# MOD-<n> — tranche close

<!--
Assembled by the orchestrator at M7 from role-produced artifacts — assembly, not authorship.
The human close gate approves this record; the loop then returns to M0.
-->

| | |
|---|---|
| **Role** | Orchestrator · `<provider>` · `<model>` · <date> (assembly) |
| **Tranche** | MOD-<n> — <name> |
| **Note** | <link + revision> · R pass 1: <verdict + link> · R pass 2: <verdict + link> · V: <verdict + link> |
| **Branch** | <branch> merged to <main> at <commit> |
| **Sitting** | `notes/SITTING-M<tranche>.md` — the human's verification steps (sitting template) |
| **Delta reads** | <one row per post-verdict fix: the fix, its fresh reader, the verdict> |

## Baseline table

Before → after for every recorded metric and ratchet. No blank rows.

| Metric / ratchet | Before MOD-<n> | After MOD-<n> |
|---|---|---|
| <metric> | <value, or n/a — first recording> | <value> |
| <ratchet> | uncounted / <floor held> | <count> — floor set or held |

## Commits

<The tranche's commits — conventional messages, in order — ending with the ledger commit that
carries the four ledgers' updates.>

## Escalations fired

| Id | When | Outcome |
|---|---|---|
| E-<n> | <what fired> | <how it resolved> |

(None fired is a row too — say so explicitly.)

## Human close decision

<Who approved the close, the date, and any decision taken at close: finding triage, metric
promotion to a ratchet, the next tranche's proposed direction.>

## Checks added from the human's findings

Each problem the human found at a verification sitting, and the general machine check it became:

| The problem as the human found it | The check that now sweeps its class | Where it runs |
|---|---|---|
| <what they saw, their words> | <the pin that fails if it returns> | <re-runs at M7> |

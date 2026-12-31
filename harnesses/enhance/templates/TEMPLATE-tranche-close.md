# ENH-<n> — tranche close

<!--
Assembled by the orchestrator at N7 from role-produced artifacts — assembly, not authorship.
The human close gate approves this record; the loop then returns to N0.
-->

| | |
|---|---|
| **Role** | Orchestrator · `<provider>` · `<model>` · <date> (assembly) |
| **Tranche** | ENH-<n> — <name> |
| **Note** | <link + revision> · R pass 1: <verdict + link> · R pass 2: <verdict + link> · V: <verdict + link> |
| **Branch** | <branch> merged to <main> at <commit> |
| **Sitting** | `notes/SITTING-ENH-<n>.md` — the human's verification steps (sitting template) |
| **Delta reads** | <one row per post-verdict fix: the fix, its fresh reader, the verdict> |

## Ledger updates

Before → after for every ledger the tranche touched. No blank rows; the catalogue row and the
pins acceptances are what make the capability done.

| Ledger | Row | Before ENH-<n> | After ENH-<n> |
|---|---|---|---|
| Capability | CAP-<n> | <disposition> | <disposition — e.g. planned → verified> |
| Demo-flow catalogue | <flow file> | absent | row added — <how to run + expected outputs> |
| Environment pins | <name + version> | proposed | accepted — by <who>, on <date> |
| Traps | T-<n> | absent | <trap recorded, or none this tranche> |

## Commits

<The tranche's commits — conventional messages, in order — ending with the ledger commit that
carries the four ledgers' updates.>

## Escalations fired

| Id | When | Outcome |
|---|---|---|
| E-<n> | <what fired> | <how it resolved> |

(None fired is a row too — say so explicitly.)

## Human close decision

<Who approved the close, the date, and any decision taken at close: capability disposition,
pins acceptances granted, the next tranche's proposed direction.>

## Loop return

<The loop returns to N0 with the ledger state as it now stands: capability rows, pins, verify
command — the next state check starts here.>

## Checks added from the human's findings

Each problem the human found at a verification sitting, and the general machine check it became:

| The problem as the human found it | The check that now sweeps its class | Where it runs |
|---|---|---|
| <what they saw, their words> | <the pin that fails if it returns> | <re-runs at N7> |

# Capability ledger — <project>

| | | | |
|---|---|---|---|
| Ledger owner | A · <provider> · <model> | Date | <date> |

**Honesty rule** (HARNESS §contract): *a capability is never silently dropped; `built` without
verified metric rows is not `done`.* One row per capability, from the direction gate onward —
the ledger is the human's menu, and what gets built next is their call.

| Id | Capability | Source | Type | Disposition | Tranche | Acceptance (summary) |
|---|---|---|---|---|---|---|
| CAP-1 | <one line: what the app can do once this lands> | <URL / spec row> | <capability type> | planned | ENH-<n> | <the acceptance criteria, summarised> |
| CAP-2 |  |  |  |  |  |  |

Disposition legend: `planned / built / verified / dropped (+reason) / unverified (+reason)` —
`dropped` and `unverified` always carry their reason in the row. A landed capability also owes
its demo-flow catalogue row: a capability without a runnable flow is not done.

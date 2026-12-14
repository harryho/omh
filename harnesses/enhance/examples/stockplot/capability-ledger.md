# Capability ledger — StockPlot

*Worked example — StockPlot is fictional; its dates, people, requests and metrics are invented.*

| | | | |
|---|---|---|---|
| Ledger owner | A · deepseek · glm-5.3-flash | Date | 2026-11-22 |

**Honesty rule** (HARNESS §contract): *a capability is never silently dropped; `built` without
verified metric rows is not `done`.* One row per capability, from the direction gate onward —
the ledger is the human's menu, and what gets built next is their call.

| Id | Capability | Source | Type | Disposition | Tranche | Acceptance (summary) |
|---|---|---|---|---|---|---|
| CAP-1 | moving-average forecast component | user request 2026-11-10 | estimation | verified | FCP-1 | forecast within ±2% of hand-computed MA(5) on the demo series; flow opens and runs |
| CAP-2 | anomaly highlighting | user request 2026-11-12 | evaluation | planned | FCP-2 | z-score>3 points marked; probe asserts the marked set |
| CAP-3 | CSV export of the fitted series | internal roadmap | data | planned | FCP-3 | round-trip equality with the in-memory series |

Disposition legend: `planned / built / verified / dropped (+reason) / unverified (+reason)` —
`dropped` and `unverified` always carry their reason in the row. CAP-1 moved `planned → verified`
at the FCP-1 close (2026-11-22); CAP-2 and CAP-3 remain `planned`. A landed capability also owes
its demo-flow catalogue row: a capability without a runnable flow is not done.

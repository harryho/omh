# Traps ledger — StockPlot

*Worked example — StockPlot is fictional; its dates, people, requests and metrics are invented.*

<!--
Family discipline, unchanged — mechanism and environment gotchas, written while the scar is
fresh. Run two never rediscovers run one: a trap paid twice is B's defect.
-->

| | |
|---|---|
| **Role** | B · `deepseek` · `glm-5.3-flash` · 2026-11-22 |

| # | Trap (what bites) | Discovered | Workaround | Stack-policy slot |
|---|---|---|---|---|
| T-1 | MAVEN_OPTS memory ceiling on the CI runner slows verify past budget | 2026-11-20 · FCP-1 baseline | raised runner memory (MAVEN_OPTS -Xmx2g on the runner); verify back under the 22 s budget | java §1 build and verify command |

# FCP-1 — tranche close

*Worked example — StockPlot is fictional; its dates, people, requests and metrics are invented.*
<!--
Assembled by the orchestrator at N7 from role-produced artifacts — assembly, not authorship.
The human close gate approves this record; the loop then returns to N0.
-->

| | |
|---|---|
| **Role** | Orchestrator · `deepseek` · `glm-5.3-flash` · 2026-11-22 (assembly) |
| **Tranche** | FCP-1 — moving-average forecast component (C0–C6) |
| **Note** | capability-note-fcp-1-r2.md (rev 2) · R pass 1: FAIL(→N2), then PASS on rev 2 · R pass 2: PASS · V: PASS |
| **Branch** | `tranche/fcp-1` merged to `main` at 9a4c1e7 |

## Ledger updates
Before → after for every ledger the tranche touched; the catalogue row and the pins acceptance are what make the capability done.
| Ledger | Row | Before FCP-1 | After FCP-1 |
|---|---|---|---|
| Capability | CAP-1 | planned | verified |
| Demo-flow catalogue | flows/forecast-demo.splot | absent | row added — open from the tree, press ▶; chart non-blank with MA(5) overlay ending ≈ 142.7 |
| Environment pins | commons-math3 3.6.1 | proposed | accepted — by HH, on 2026-11-21 |
| Traps | — | — | none this tranche (T-1 predates FCP-1, 2026-11-20) |

## Commits
- `3f2b0d8` fcp-1: MAForecastComponent + ComponentPalette registration
- `6e1c9a4` fcp-1: MAForecastIT — MA(5) pinned at seed 42, ±0.05, hand-computed oracle
- `1d7f552` fcp-1: flows/forecast-demo.splot + data/demo-series.csv fixture
- `9a4c1e7` fcp-1: ledgers — capability, pins, catalogue, traps

## Escalations fired
| Id | When | Outcome |
|---|---|---|
| E4 | 2026-11-21 — commons-math3 3.6.1 proposed with the note; build blocked until accepted | HH accepted the pins row 2026-11-21; build unblocked same day |

(The N3 FAIL on rev 1 is the loop working, not an escalation: R pass 1 FAILed with D1–D3; rev 2 passed and unblocked the build.)

## Human close decision
HH approved the close on 2026-11-22: CAP-1 disposition → verified; the commons-math3 acceptance stands; next tranche's proposed direction: CAP-2 anomaly highlighting (FCP-2).

## Loop return
The loop returns to N0 with: capability rows CAP-1 verified, CAP-2/CAP-3 planned; pins junit5 5.10.x and commons-math3 3.6.1 accepted; verify command `mvn -q -B verify` (budget 22 s, last recorded run 21.8 s). The next state check starts here.

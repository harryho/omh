# FCP-1 — capability note (rev 1)

*Worked example — StockPlot is fictional; its dates, people, requests and metrics are invented.*
<!--
Authored by A at N2 from the direction gate's decision. The note is the whole of B's authority;
R pass 1 judges it at N3 — nothing builds before a PASS.
-->

| | |
|---|---|
| **Role** | A · `deepseek` · `glm-5.3-flash` · 2026-11-22 |
| **Tranche** | FCP-1 — moving-average forecast over the plotted series, with a demo flow (first tranche) |
| **Rungs** | C0 + C1 + C2 + C3 + C4 + C5 + C6 |
| **Ledgers as they stand** | capability-ledger.md · environment-pins.md · demo-catalogue.md · traps-ledger.md |

## Direction
Human chose CAP-1 at the N1 direction gate, 2026-11-22 (decider HH), from the 2026-11-10 request. Explicitly left out: anomaly highlighting (CAP-2) and CSV export (CAP-3).

## Scope
| Path | Why it is in scope |
|---|---|
| src/main/java/com/stockplot/forecast/ (new package) | the forecast component and its wiring |
| src/test/ (forecast probes) | the evaluation probes |

**Explicitly untouched:** flows/demo-series.splot, the chart rendering path, data/demo-series.csv.

## Capability
After FCP-1 the app overlays a moving-average forecast on the plotted series: open flows/forecast-demo.splot, press ▶ — the chart draws the demo series with an MA(5) overlay.

## Components planned
| Component | Package | Statement emitted |
|---|---|---|
| MAForecastComponent | com.stockplot.forecast | MA(5) overlay series appended to the chart model |

Registration point: the palette class com.stockplot.ui.ComponentPalette (java §2).

## Evaluation pins
| Metric | Seed | Tolerance | Oracle | Reproducing command |
|---|---|---|---|---|
| MA(5) final value 142.7 | — | — | hand-computed | mvn -q -B verify -Dit.test=MAForecastIT |

## Environment changes
Adds commons-math3 3.6.1 for the MA computation.

## Acceptance criteria
1. `mvn -q -B verify` green within the 22 s budget.
2. MAForecastIT asserts the MA(5) final value against the hand-computed oracle.
3. flows/forecast-demo.splot opens and runs; the chart renders non-blank with the overlay.

## Out of scope
No architectural change — no new chart model, no data store, no UI framework change (E1 otherwise). CAP-2/CAP-3 untouched.

## Clarifications
| # | Question (B) | Answer (A — binding) | Date | Sections affected |
|---|---|---|---|---|
| 1 | — none yet — | | | |

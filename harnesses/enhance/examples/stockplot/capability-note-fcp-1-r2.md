# FCP-1 — capability note (rev 2)

*Worked example — StockPlot is fictional; its dates, people, requests and metrics are invented.*
<!--
Authored by A at N2, revised after the R pass 1 FAIL (D1–D3). The note is the whole of B's
authority; nothing builds before a PASS.
-->

| | |
|---|---|
| **Role** | A · `deepseek` · `glm-5.3-flash` · 2026-11-22 |
| **Tranche** | FCP-1 — moving-average forecast over the plotted series, with a demo flow (first tranche) |
| **Rungs** | C0 + C1 + C2 + C3 + C4 + C5 + C6 |
| **Ledgers as they stand** | capability-ledger.md · environment-pins.md · demo-catalogue.md · traps-ledger.md |

## Direction
Human chose CAP-1 at the N1 direction gate, 2026-11-22 (decider HH), from the 2026-11-10 request. Explicitly left out: anomaly highlighting (CAP-2) and CSV export (CAP-3). Rev 2 changes scope, pin, and environment sections only; the direction is unchanged.

## Scope
| Path | Why it is in scope |
|---|---|
| src/main/java/com/stockplot/forecast/MAForecastComponent.java | the forecast component and its palette wiring |
| src/test/java/com/stockplot/forecast/MAForecastIT.java | the evaluation probe (failsafe-bound per java §3) |
| flows/forecast-demo.splot | the demo flow and its fixture |
| data/demo-series.csv | the series the flow plots and the MA(5) computes over |

**Explicitly untouched:** flows/demo-series.splot, data/demo-series-expected.csv, ChartPanel and the rendering path.

## Capability
After FCP-1 the app overlays a moving-average forecast on the plotted series: open flows/forecast-demo.splot, press ▶ — the chart draws the demo series with an MA(5) overlay ending ≈142.7.

## Components planned
| Component | Package | Statement emitted |
|---|---|---|
| MAForecastComponent | com.stockplot.forecast | MA(5) overlay series appended to the chart model |

Registration point: the palette class com.stockplot.ui.ComponentPalette (java §2).

## Evaluation pins
| Metric | Seed | Tolerance | Oracle | Reproducing command |
|---|---|---|---|---|
| MA(5) final value | 42 | 142.7 ± 0.05 | hand-computed column in data/demo-series-expected.csv | mvn -q -B verify -Dit.test=MAForecastIT |

## Environment changes
| Kind | Name | Version | Install command | Source / licence | Cache hash | Accepted by | Date |
|---|---|---|---|---|---|---|---|
| package | commons-math3 | 3.6.1 | mvn -q dependency:get -Dartifact=org.apache.commons:commons-math3:3.6.1 | Maven Central · Apache-2.0 | sha256:1c8ab7… | accepted — HH | 2026-11-21 |

Pins-ledger row `commons-math3 3.6.1` in environment-pins.md — proposed with rev 1 (E4), accepted by HH 2026-11-21 before this build; E4 satisfied, build unblocked.

## Acceptance criteria
1. `mvn -q -B verify` green within the 22 s budget.
2. MAForecastIT asserts the MA(5) final value 142.7 within ±0.05 at seed 42.
3. flows/forecast-demo.splot opens and runs; the chart renders non-blank with the MA(5) overlay.

## Out of scope
No architectural change — no new chart model, no data store, no UI framework change (E1 otherwise). CAP-2/CAP-3 untouched.

## Clarifications
| # | Question (B) | Answer (A — binding) | Date | Sections affected |
|---|---|---|---|---|
| 1 | May MAForecastIT read the oracle CSV from data/? | Yes — portable relative path per java §4 | 2026-11-22 | Scope · Evaluation pins |

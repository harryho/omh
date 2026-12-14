# FCP-1 — diff review (R pass 2)

*Worked example — StockPlot is fictional; its dates, people, requests and metrics are invented.*
<!--
Authored by R at N6, in parallel with V. Reads the approved note, then the branch diff — never
B's evidence or V's report. One model across both passes by design.
-->

| | |
|---|---|
| **Role** | R · `deepseek` · `glm-5.3-flash` · 2026-11-22 |
| **Note** | capability-note-fcp-1-r2.md (rev 2 — approved) |
| **Diff** | branch `tranche/fcp-1`, range `main..tranche/fcp-1` (4 commits) |

## Scope audit
Only the declared scope touched — anything else is E6, a hard stop:
| Declared file | Touched | Match |
|---|---|---|
| src/main/java/com/stockplot/forecast/MAForecastComponent.java | yes | OK |
| src/test/java/com/stockplot/forecast/MAForecastIT.java | yes | OK |
| flows/forecast-demo.splot | yes | OK |
| data/demo-series.csv | yes | OK |

Extra files found in the diff: none — the four declared files are the whole diff.

## Pin and ledger checks
| Check | Verdict |
|---|---|
| Every planned component present and wired as declared | OK — MAForecastComponent registered in ComponentPalette (java §2) |
| Every planned evaluation pin present, at its recorded seed and tolerance | OK — MAForecastIT, seed 42, 142.7 ± 0.05 |
| Every ledger row traceable to the diff — capability, pins, catalogue | OK — CAP-1 verified, commons-math3 accepted, forecast-demo row added |
| No dependency added without an accepted pins row (E4) | OK — commons-math3 3.6.1 accepted by HH 2026-11-21 |
| No architectural change smuggled in (E1) | OK — ChartPanel and the rendering path untouched |

## Deviations
None — nothing R needs to self-accept.

## Verdict
**PASS** — the diff matches the approved note exactly; close may proceed.

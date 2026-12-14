# Demo-flow catalogue — StockPlot

*Worked example — StockPlot is fictional; its dates, people, requests and metrics are invented.*

| | | | |
|---|---|---|---|
| Ledger owner | A · deepseek · glm-5.3-flash | Date | 2026-11-22 |

**Honesty rule** (HARNESS §contract): *a capability without a runnable flow is not done* — the
flow is the deliverable the human can see and run. One row per shipped flow, completed at close
(C6).

| Flow file | Capability id | Components wired | How to run | Expected outputs |
|---|---|---|---|---|
| flows/demo-series.splot | — (pre-existing baseline) | ChartPanel + DemoSeriesLoader | open from the tree, press ▶ | rendered chart non-blank |
| flows/forecast-demo.splot | CAP-1 | MAForecastComponent + ChartPanel + DemoSeriesLoader (row added at FCP-1 close) | open from the tree, press ▶ | demo series plotted with an MA(5) forecast overlay; final forecast point ≈ 142.7 (±0.05) |

The expected outputs are the raw material of a behaviour pin: a flow whose row says how to run
it and what to expect can be defended by the next tranche — one that cannot, cannot.

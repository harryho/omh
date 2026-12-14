# FCP-1 — independent verification report

*Worked example — StockPlot is fictional; its dates, people, requests and metrics are invented.*
<!--
Authored by V at N6, launched in parallel with R pass 2. Fresh context, blind: V reads the
acceptance criteria and the command block — nothing else.
-->

| | |
|---|---|
| **Role** | V · `deepseek` · `glm-5.3-flash` · 2026-11-22 |
| **Machine** | CI runner (Ubuntu 24.04, xvfb headful) · OpenJDK 17.0.10 · Maven 3.9.6 · repo at ~/src/stockplot |

## Blind-protocol statement
**Inputs read:** the acceptance criteria and the command block — nothing else. **Not read (per instruction):** the builder's evidence, the reviewer's verdicts, the ledgers' prose.
Each command was re-run by V, verbatim — the verify command, the evaluation command at its recorded seed, and the demo flow's run command — every number compared against the recorded tolerance.

## Results
| Criterion | Command re-run | Expected (recorded) | Observed | Within tolerance | Match |
|---|---|---|---|---|---|
| AC-1 verify gate green within budget | mvn -q -B verify | green ≤ 22 s | green, 21.8 s | yes | yes |
| AC-2 MA(5) final value at seed 42 | mvn -q -B verify -Dit.test=MAForecastIT | 142.7 ± 0.05 | 142.71 | yes | yes |
| AC-3 demo flow opens and runs | open flows/forecast-demo.splot, press ▶ (headful, xvfb per java §5) | chart non-blank with MA(5) overlay | chart rendered non-blank, overlay drawn | yes | yes |

## Per-criterion walk
- AC-1: re-ran `mvn -q -B verify` — green, 21.8 s ≤ 22 s budget.
- AC-2: re-ran `mvn -q -B verify -Dit.test=MAForecastIT` at seed 42 — probe asserted 142.71, within ±0.05 of the hand-computed oracle column.
- AC-3: opened flows/forecast-demo.splot from the tree, pressed ▶ — chart non-blank, MA(5) overlay visible, final forecast point ≈ 142.7.

## Mismatches
None — no E5 fired.

## Verify verdict
**PASS** — all three acceptance criteria observed within their recorded tolerances and budget.

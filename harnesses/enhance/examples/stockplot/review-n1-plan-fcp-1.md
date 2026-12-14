# FCP-1 — capability-note review (R pass 1)

*Worked example — StockPlot is fictional; its dates, people, requests and metrics are invented.*
<!--
Authored by R at N3, before any build. Anti-anchoring read order: HARNESS and the ledgers first,
then the note. FAIL blocks build; a re-review is a new dated section — an old verdict is never
edited.
-->

| | |
|---|---|
| **Role** | R · `deepseek` · `glm-5.3-flash` · 2026-11-22 |
| **Note reviewed** | capability-note-fcp-1.md (rev 1) |
| **Ledgers read first** | capability-ledger.md · environment-pins.md · demo-catalogue.md · traps-ledger.md |

## Review method
Read HARNESS.md (ladder + ledgers contract), then the four ledgers, derived the checklist below — only then opened the note (anti-anchoring).

## Checklist (derived before reading the note)
1. Scope is exact files, judgeable by the N5 audit — a directory is not a scope.
2. Every pin carries seed + tolerance + oracle + reproducing command, duplicating no ledger row.
3. Every environment change references a pins-ledger row pending acceptance (E4).
4. Acceptance criteria judgeable by a non-author; out-of-scope explicit.

## Evaluation-pin audit
| Pin | Seed + tolerance present | Oracle named | Reproducing command present | Duplicates a ledger row? | Verdict |
|---|---|---|---|---|---|
| MA(5) final value 142.7 | no — neither seed nor tolerance | yes (hand-computed) | yes | no | DEFECT |

## Checks
| Check | Verdict |
|---|---|
| Declared scope is exact files — judgeable by the N5 audit | DEFECT |
| Components planned cover the capability's demo-flow shape | OK |
| Every environment change carries a pins row pending acceptance (E4) | DEFECT |
| Every acceptance criterion judgeable by a non-author | OK |
| Out-of-scope explicit | OK |

## Findings
### D1: evaluation pin has no tolerance and no seed
Note §Evaluation pins: Seed "—", Tolerance "—". Blocking — a pin without seed + tolerance cannot be re-run blind.
### D2: Scope lists directories, not exact files
Note §Scope: "src/main/java/com/stockplot/forecast/ (new package)", "src/test/ (forecast probes)". Blocking — the N5 audit audits exact files.
### D3: environment change proposed without an E4 row reference
Note §Environment changes names commons-math3 3.6.1 in prose, no pins-row entry or reference. Blocking — build stays blocked (E4) without it.

## Verdict
**FAIL(→N2)** — D1–D3 blocking; the note returns to A at N2; no build starts.

---

## Re-review (2026-11-22) — note rev 2
| | |
|---|---|
| **Role** | R · `deepseek` · `glm-5.3-flash` · 2026-11-22 |
| **Note reviewed** | capability-note-fcp-1-r2.md (rev 2) |

Pin audit: MA(5) final value — seed 42, tolerance 142.7 ± 0.05, oracle named, command present, duplicates no ledger row — OK. Checks: scope lists exactly the four declared files — OK; environment change cites the pins-ledger commons-math3 row, accepted by HH 2026-11-21 — OK; remaining checks unchanged (OK).

## Verdict (rev 2)
**PASS** — D1–D3 resolved in rev 2; the build is unblocked at N4.

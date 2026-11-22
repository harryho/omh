# ENH-<n> — capability-note review (R pass 1)

<!--
Authored by R at N3, before any build. Read order is anti-anchoring: HARNESS (ladder + ledgers
contract) and the ledgers first — derive an own checklist — only then the note. FAIL blocks
build and returns the note to A at N2; an old verdict is never edited, a re-review is a new
dated section. One model across both passes by design.
-->

| | |
|---|---|
| **Role** | R · `<provider>` · `<model>` · <date> |
| **Note reviewed** | <link + revision> |
| **Ledgers read first** | <links> |

## Review method

<What was read, in what order; the checklist derived from HARNESS and the ledgers before the
note was opened.>

## Checklist (derived before reading the note)

1. <item>
2. <…>

## Evaluation-pin audit

The pin audit walks every planned evaluation pin — each carries its seed, tolerance, oracle and
reproducing command, and duplicates no ledger row:

| Pin | Seed + tolerance present | Oracle named | Reproducing command present | Duplicates a ledger row? | Verdict |
|---|---|---|---|---|---|
| <metric> | yes/no | yes/no | yes/no | no | OK / DEFECT |

## Checks

| Check | Verdict |
|---|---|
| Declared scope is exact files — judgeable by the N5 audit | OK / DEFECT |
| Components planned cover the capability's demo-flow shape | OK / DEFECT |
| Every environment change carries a pins row pending acceptance (E4) | OK / DEFECT |
| Every acceptance criterion judgeable by a non-author | OK / DEFECT |
| Out-of-scope explicit | OK / DEFECT |
| No unnecessary comments, none citing spec/plan identifiers | OK / DEFECT |

## Findings

### D1: <defect>

<Evidence: note citations, one line each. Blocking or minor — a blocking defect means FAIL.>

## Verdict

**PASS / FAIL(→N2)** — <one line. FAIL blocks build; the note returns to A with the numbered
defects, and the re-review lands as a new dated section in this file.>

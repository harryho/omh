# MOD-<n> — tranche-note review (R pass 1)

<!--
Authored by R at M3, before any build. Read order is anti-anchoring: HARNESS (ladder + baseline
contract) and the ledgers first — derive an own checklist — only then the note. FAIL blocks
build and returns the note to A; an old verdict is never edited, a re-review is a new dated
section. One model across both passes by design.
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

## Pin audit

The pin audit walks every planned pin — each has a proof A can judge, covers its claimed rung,
and duplicates no ledger row:

| Pin | Proof method present | Rung covered | Duplicates a ledger row? | Verdict |
|---|---|---|---|---|
| PIN-<id> | yes/no | <rung> | no | OK / DEFECT |

## Checks

| Check | Verdict |
|---|---|
| Every metric row carries the command that records it | OK / DEFECT |
| Declared scope is exact files — judgeable by the M5 audit | OK / DEFECT |
| Every acceptance criterion judgeable by a non-author | OK / DEFECT |
| Out-of-scope explicit | OK / DEFECT |
| No unnecessary comments, none citing spec/plan identifiers | OK / DEFECT |

## Findings

### D1: <defect>

<Evidence: note citations, one line each. Blocking or minor — a blocking defect means FAIL.>

## Verdict

**PASS / FAIL** — <one line. FAIL blocks build; the note returns to A for amendment, and the
re-review lands as a new dated section in this file.>

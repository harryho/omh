# ENH-<n> — independent verification report

<!--
Authored by V at N6, launched in parallel with R pass 2. Fresh context, blind: V reads the
acceptance criteria and the command block — nothing else.
-->

| | |
|---|---|
| **Role** | V · `<provider>` · `<model>` · <date> |
| **Machine** | <paths, tool versions> |

## Blind-protocol statement

**Inputs read:** the acceptance criteria and the command block — nothing else.
**Not read (per instruction):** the builder's evidence, the reviewer's verdicts, the ledgers'
prose.

Each command was re-run by V, verbatim — the verify command, the evaluation commands at their
recorded seeds, and the demo flow's run command — and every number compared against the
recorded tolerance.

## Results

Per-command run + number comparison; a number outside its tolerance is a mismatch (E5), not a
rounding story:

| Criterion | Command re-run | Expected (recorded) | Observed | Within tolerance | Match |
|---|---|---|---|---|---|
| AC-<n> <short> | <exact command> | <the recorded value ± tolerance> | <what V saw> | yes/no | yes/no |

## Per-criterion walk

<Each acceptance criterion walked to an observation: the criterion, the command that exercised
it, and what the run showed — judgeable by a non-author, one walk per criterion.>

## Mismatches

<A mismatch is E5: reported as found — the criterion, the command, the observed output.
Cause-chasing is not V's job; the mismatch and its cause land in the traps ledger when the
tranche returns to N4.>

## Verify verdict

**PASS / FAIL** — <one line. FAIL blocks close; the failure names the criterion, the command
and the observed output.>

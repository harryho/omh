# TEST-E-M<N> — blind spec-only test report

<!--
Written by E after machine verify is green (G7.5), in parallel with D's code review — the two
are mutually blind until both are done, and both verdicts block close independently. Sources
read: the spec ONLY. Never the plan, never B's tests, never D's report — independence is the
entire value of this role.
-->

| | |
|---|---|
| **Author** | E · <provider> · <model> · <date> — **should differ from builder B's model** (same model or vendor only on recorded consent) |
| **Milestone** | M<N> — <name> |
| **Spec (only source read)** | `notes/specs/<spec>.md` |
| **Builder** | B · <provider> · <model> |
| **Date** | <date> |
| **Verdict** | **PASS** / **FAIL** (test failures block close) |

> **Blind-protocol statement:** I derived every test below from the spec's acceptance criteria
> alone. I did not open the plan, the builder's tests, or any review document.

## Derived tests

Each test names the AC it proves and why it proves *that* AC and not something adjacent:

| Test | AC | Why it proves it |
|---|---|---|
| `<test name / command>` | AC-1 | |

## Results

| Test | Command | Observed output | Pass/fail |
|---|---|---|---|

## Folded-back suggestions

Tests worth adopting into the main suite at close (with why), for B to fold in after this
report — not before:

| Test | Why worth keeping |
|---|---|

## Verdict

<One paragraph: what passed, what failed, what a failure means for close. A major-or-blocker
defect stops with the evidence (E6).>

> **Statement:** every result above is output I observed myself from commands I ran myself.

# TEST-E-M<N> — independent test report

<!--
Written by the independent tester after machine gates are green, in parallel with the code
review. Sources read: the spec ONLY — plus the live leg's command and environment when the spec
names a `live:` criterion, handed over as a block. Never the plan, never the builder's tests,
never the reviewer's report — independence is the entire value of this role.
-->

| | |
|---|---|
| **Milestone** | M<N> — <name> |
| **Spec (only source read)** | `notes/specs/SPEC-M<N>-*.md` |
| **Tester** | <role> · <provider> · <model> — **should differ from builder B's model** (same model or vendor only on recorded consent) |
| **Builder** | <provider> · <model> |
| **Date** | <date> |
| **Verdict** | **PASS** / **FAIL** (test failures block close) |

> **Sources-read statement:** I derived every test below from the spec's acceptance criteria
> alone. The only thing beyond the spec I received was the live leg's command and environment,
> handed over as a block. I did not open the plan, the builder's tests, or any review document.

## 1. Live leg

Only when the spec names a `live:` criterion. I run the leg myself, from the command and
environment handed over as a block — the command I received, not one I inferred. A leg whose
environment is absent is listed as unverified and asked for; it is never skipped, and a skipped
leg is a FAIL.

| AC | Leg command | Environment (credential, model, budget) | My observed output | Pass/fail |
|---|---|---|---|---|
| AC-n | | | | |

## 2. Derived tests

Each test names the AC it proves and why it proves *that* AC and not something adjacent:

| Test | AC | Why it proves it |
|---|---|---|
| `<test name / command>` | AC-1 | |

## 3. Results

| Test | Command | Observed output | Pass/fail |
|---|---|---|---|

## 4. Folded-back suggestions

Tests worth adopting into the main suite at close (with why), for the builder to fold in after
this report — not before:

| Test | Why worth keeping |
|---|---|

## 5. Verdict

<One paragraph: what passed, what failed, what a failure means for close.>

> **Statement:** every result above is output I observed myself from commands I ran myself.

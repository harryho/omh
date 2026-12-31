# CLOSE-M<N> — <milestone name>

<!--
Written at pipeline P5. The AC walk is the evidence pack: every pass cites where the evidence
lives. Manual ACs are listed with their verifier and date, or marked open — never assumed.
-->

| | |
|---|---|
| **Milestone** | M<N> — <name> |
| **Spec** | `notes/specs/SPEC-M<N>-*.md` → status **Shipped** <date> |
| **Plan** | `notes/specs/plans/M<N>-plan.md` |
| **Reviews** | C: <file> · D r1: <file> · D delta: <file per fix round> · E: <file> |
| **Sitting** | `notes/SITTING-M<N>.md` — the human's verification steps (sitting template) |
| **Probe** | <rules caught / total, lanes, run commit; every miss re-planted alone and its fact named> |
| **Closed** | <date> |

## 1. AC walk

| AC | Criterion (short) | Evidence | Result |
|---|---|---|---|
| AC-1 | | <test name / command output / `file:line` / manual verifier + date> | pass / fail / **open — <who owes it>** |

## 2. Live-leg acceptance

Every acceptance criterion whose actor is external — a model over an API, a third-party
service — one row each. The proof is the observed output from the real actor; a fixture-backed
gate name is not evidence here. A live leg B did not run green blocks the close, and so does a
leg E could not re-run. Manual ACs stay in the AC walk above.

| AC | Real actor | Leg command + environment | B's run (P4) | E's re-run (P4.5) | Result |
|---|---|---|---|---|---|
| AC-n | <model · route> | <command — credential source, env, where it runs> | <the raw output, where it lives> | <E's observed output, cited from E's report> | met / **open — <who owes it>** |

## 3. Deviations — final state

| ID | Deviation | Accepted by | Date |
|---|---|---|---|

## 3b. Checks added from the human's findings

Each problem the human found at a sitting, and the general machine check it became:

| Found by the human | Fixed in | General check added (what it sweeps) |
|---|---|---|

## 4. Inventory update

Rows whose disposition changed during the milestone (recorded, never silent):

| id | was | now | why |
|---|---|---|---|

## 5. Deployed state

| | |
|---|---|
| **Deployed commit/tag** | <commit or tag that is live — only after the human verified the rendered result> |
| **`main` vs deployed** | <identical / main ahead — what is undeployed and why> |

## 6. Digest (for the human)

≤10 lines: what shipped, what proved it, what is unverified, what is next.

## 7. Next milestone

<name + the inventory rows it draws from>

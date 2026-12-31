# CLOSE-M<N> — <milestone name>

<!--
Written at G9. The AC walk is the evidence pack: every pass cites where the evidence lives.
Manual ACs are listed with their verifier and date, or marked open — never assumed. The walk
includes the definition-of-v1 criteria: at v1 every one is walked, and the handoff to enhance
is written before the milestone is marked Shipped.
-->

| | |
|---|---|
| **Author** | A · <provider> · <model> · <date> |
| **Milestone** | M<N> — <name> |
| **Spec** | `notes/specs/<spec>.md` → status **Shipped** <date> |
| **Plan** | `notes/specs/plans/<plan>.md` |
| **Reviews** | C spec: <file> · C plan: <file> · D: <file> · E: <file> |
| **Sitting** | `notes/SITTING-M<N>.md` — the human's verification steps (sitting template) |
| **Delta reads** | <one row per post-verdict fix: the fix, its fresh reader, the verdict> |
| **Closed** | <date> |

## AC walk

Every AC and every definition-of-v1 criterion, one row each; no collapsing:

| AC / v1 criterion | Criterion (short) | Evidence | Result |
|---|---|---|---|
| AC-1 | | <test name / command output / `file:line` / manual verifier + date> | pass / fail / **open — <who owes it>** |
| V1-1 | | | pass / fail / **open — <who owes it>** |

## Target-artifact acceptance

Every target artifact declared in the intent inputs, one row each. A visual target is accepted
by rendered evidence — a screenshot at a stated size, compared element-wise against the target
— not by a test name. A target artifact without actual-vs-target evidence blocks the close.

| Target artifact | Target element | Actual | Gap | Acceptance proof | Result |
|---|---|---|---|---|---|
| <sketch / mock / sample> | <element as it appears in the target> | <what shipped> | <what is missing> | <evidence location — screenshot + size, element-wise comparison> | met / **open — <who owes it>** |

## Live-leg acceptance

Every acceptance criterion whose actor is external — a model over an API, a third-party
service — one row each. The proof is the observed output from the real actor; a fixture-backed
gate name is not evidence here. A live leg the builder did not run green blocks the close, and
so does a leg E could not re-run. Manual ACs stay in the AC walk above — a human who verifies
by hand is not a live leg.

| AC | Real actor | Leg command + environment | B's run (G7.5) | E's re-run (G8) | Result |
|---|---|---|---|---|---|
| AC-n | <model · route> | <command — credential source, env, where it runs> | <the raw output, where it lives> | <E's observed output, cited from E's test report> | met / **open — <who owes it>** |

## Deviations — final state

| ID | Deviation | Accepted by | Date |
|---|---|---|---|

## Inventory update

Rows whose disposition changed during the milestone (recorded, never silent):

| id | was | now | why |
|---|---|---|---|

## Digest (for the human)

## Deployed state

| | |
|---|---|
| **Deployed commit/tag** | <commit or tag that is live — only after the human verified the rendered result> |
| **`main` vs deployed** | <identical / main ahead — what is undeployed and why> |

≤10 lines: what shipped, what proved it, what is unverified, what is next.

## Handoff to enhance

Written at v1 only — create's contract ends and the project graduates. Post-v1 capability
work belongs to enhance, continued under ledger discipline instead of starting over.

| Hands over | Where it lives |
|---|---|
| Capability ledger seed | <the handoff note — one row per shipped capability, each with its demo path> |
| Final inventory | <path> |
| Close note (this file) | <path> |
| Decision record | <path — architecture and stack as bound at G4> |

## Next milestone

<name + the inventory rows it draws from — at v1 this section reads: the project graduates.>

## Checks added from the human's findings

Each problem the human found at a verification sitting, and the general machine check it became:

| The problem as the human found it | The check that now sweeps its class | Where it runs |
|---|---|---|
| <what they saw, their words> | <the pin/test that fails if it returns> | <the G7.5 verify command or a named test> |

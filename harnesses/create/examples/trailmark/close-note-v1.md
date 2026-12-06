# CLOSE-v1 — trailmark genesis to first usable release

<!--
Written at G9. The AC walk is the evidence pack: every pass cites where the evidence lives.
Manual ACs are listed with their verifier and date, or marked open — never assumed. The walk
includes the definition-of-v1 criteria: at v1 every one is walked, and the handoff to enhance
is written before the milestone is marked Shipped. This is the graduation close: all
definition-of-v1 criteria walked, so the project graduates.
-->

| | |
|---|---|
| **Author** | A · `zai-anthropic` · glm-5.3 · 22 Nov 2026 (fictional) |
| **Milestone** | v1 — trailmark genesis complete (M1 repo birth + build milestones to first usable release) |
| **Spec** | `spec-v1.md` → status **Shipped** 22 Nov 2026 (fictional) |
| **Plan** | `plan-m1-repo-birth.md` (+ build-milestone plans to v1) |
| **Reviews** | C spec r1: `review-c-spec.md` (FAIL) · C spec r2: `review-c-spec-2.md` (PASS) · C plan (G6.5): PASS — verdict recorded at the gate; this example set carries only the spec review files · D: `review-d-code.md` (PASS-WITH-DEVIATIONS) · E: `test-report.md` (PASS) |
| **Closed** | 22 Nov 2026 (fictional) |

## AC walk

Every AC and every definition-of-v1 criterion, one row each; no collapsing:

| AC / v1 criterion | Criterion (short) | Evidence | Result |
|---|---|---|---|
| AC-1 | offline capture survives restart, entry + photo together | `e-ac1-capture-offline-survives-restart`, `e-ac1-entry-and-photo-queued-together` | pass |
| AC-2 | flaky sync exactly-once, repeated drops | `e-ac2-relay-exactly-once-under-drops` — written at M1 from the criterion, run against the relay once it existed; observed output recorded in the fold-in suite | pass |
| AC-3 | family finds the trip on the shared map | manual — family member on their own device, 22 Nov 2026 (fictional) | pass |
| AC-4 | timeline reads in capture order across devices | manual — family member, second device, 22 Nov 2026 (fictional) | pass |
| AC-5 | photo attaches and survives sync | `photo-sync` gate — offline-captured photo on the family page post-sync | pass |
| V1-1 | trip captured offline | AC-1 | pass |
| V1-2 | sync survives flaky connections | AC-2 | pass |
| V1-3 | family sees the shared map | AC-3 | pass |
| V1-4 | family sees the shared timeline | AC-4 | pass |
| V1-5 | photo notes attach and survive sync | AC-5 | pass |

No open rows — the walk is complete, which is what makes this the v1 close.

## Target-artifact acceptance

None declared — the intent inputs named no sketch, mock, wireframe or sample output, so no
actual-vs-target row is owed. The section stays so its absence is explained, not assumed.

## Live-leg acceptance

None in v1 — no requirement's actor is external, so no live leg is owed: every criterion above
is proven by a machine gate or by a named human verifier. The section stays so its absence is
explained, not assumed.

## Deviations — final state

| ID | Deviation | Accepted by | Date |
|---|---|---|---|
| D1 | M1 skeleton showed the photo reference, not a thumbnail (review-d-code.md) — closed by the M2 thumbnail render, on the record since spec D1 | the deviations gate — `auto` per the config default; surfaced to the human in this digest, the `close` gate being human | 22 Nov 2026 (fictional) |

## Inventory update

Rows whose disposition changed during the run (recorded, never silent) — the inventory's
seed rows (intent brief §Capabilities), all five carried through:

| id | was | now | why |
|---|---|---|---|
| CAP-1 | planned | built | offline capture shipped; AC-1 |
| CAP-2 | planned | built | queued relay sync shipped; AC-2 |
| CAP-3 | planned | built | shared map view shipped; AC-3 |
| CAP-4 | planned | built | shared timeline shipped; AC-4 |
| CAP-5 | planned | built | photo notes shipped; AC-5 |

No drop, no defer — the field stayed five wide from intent to v1.

## Digest (for the human)

trailmark reached v1 on the composed decision: on-device capture, queued relay sync, one
family page with map and timeline, photo notes attached. Every definition-of-v1 criterion
passed with named evidence; the decisive flaky-sync criterion existed from the first review
round and was proven, not asserted. One minor deviation was accepted and closed on the
record. The project graduates to enhance.

## Handoff to enhance

Written at v1 — create's contract ends and the project graduates. Post-v1 capability
work belongs to enhance, continued under ledger discipline instead of starting over.

| Hands over | Where it lives |
|---|---|
| Capability ledger seed | `handoff-note.md` — one row per shipped capability, each with its demo path |
| Final inventory | intent brief §Capabilities as updated in §Inventory update above — five rows, all built |
| Close note (this file) | `close-note-v1.md` |
| Decision record | `decision-record.md` — architecture and stack as bound at G4 |

## Next milestone

The project graduates — post-v1 capability work (live location sharing, multiple families,
native apps: the spec's out-of-v1 list) belongs to enhance, not to a create milestone.

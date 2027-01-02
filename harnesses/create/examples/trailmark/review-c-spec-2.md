# REVIEW-C-SPEC r2 — spec re-review (pre-build)

<!--
Written by C at G5.5, round 2 — a NEW dated file: the round-1 report (review-c-spec.md, FAIL)
is retained unedited; old reports are never edited. This re-review judges the spec only
after the one fix round: the decisive offline-flaky-sync acceptance criterion added as S1
specified.
-->

| | |
|---|---|
| **Author** | C · `kimi` · kimi-k3.2-flash · 22 Nov 2026 (fictional) |
| **Milestone** | v1 — trailmark genesis (spec round 2) |
| **Round** | spec review (G5.5) — round 2, after one fix + re-review round |
| **Spec** | `spec-v1.md` (status at review: Draft, revised after round-1 FAIL) |
| **Plan** | not written yet — the spec must pass first |
| **Builder** | B · `zai-anthropic` · glm-5.3-flash (for reference) |
| **Date** | 22 Nov 2026 (fictional) |
| **Verdict** | **PASS** |

## Annex A — my checklist, derived before reading the artifact

Carried from round 1; the anchor's sync row restates round 1's demand in the words of S1's
fixed criterion — the standard the spec must now meet. The other four rows are unchanged;
the derivation does not move between rounds.

| AC | Evidence it requires (my derivation) |
|---|---|
| offline capture | an entry captured with connectivity off survives storage and restart — a machine gate on the store |
| sync under flaky connectivity | a connection dropped mid-upload loses nothing and duplicates nothing, across repeated drops — machine gate |
| shared map | a family member, on their own device, opens one page and finds the trip on a map — manual |
| shared timeline | entries read in capture order across devices — manual |
| photo notes | an offline-captured photo lands on the family page attached to its entry — machine gate |

## Spec findings

| # | Severity | Where | Finding | Fix |
|---|---|---|---|---|
| — | none | — | Round-1 S1 resolved: the spec now carries AC-2 (`relay-flaky-sync`), given/when/then exactly as the round-1 fix specified — mid-upload drop, exactly once, repeated drops — marked *the one that proves the work*, and V1-2 now points at it. FR-2's "the point of v1" claim finally has a criterion that can fail on the day the product is for. | resolved |
| — | none | §Definition of v1 | V1-2 now reads "capture syncs when online, surviving flaky connections", proven by AC-2 — the boundary and the criterion agree. | resolved |

Round-1 S2 (tiles decision held open) unchanged and still correctly non-blocking. All
round-1 checks re-run: FRs each carry an AC; the decisive AC is marked and now decisive in
fact; machine ACs name gates; no external-actor criterion exists in v1, so no live leg is owed
and no fixture-only proof hides one; no decision Blocking; stories tagged; every V1 criterion
names a proving AC; out-of-scope carries reasons.

## Plan findings (if a plan exists)

No plan exists at G5.5 — not reviewed in this round.

## Verdict reasoning

**PASS.** The one fix round closed the blocker exactly as specified, and the re-review ran
against the round-1 derivation, whose sync row now speaks in S1's fixed-criterion words —
the standard did not move to meet the artifact. The spec reaches Ready: nothing downstream
exists before the decision record, and
nothing builds before the plan passes its own review. Per the family law, the FAIL returned
work one phase (spec → G5), the fix landed, and the loop is clean — no escalation owed: one
round, resolved.

> **Independence statement:** I derived Annex A before opening the spec, at round 1; round 2
> restates it only in S1's criterion words — the derivation does not move between rounds.
> This checklist, not the spec's claims, is the standard I judged against.

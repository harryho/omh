# REVIEW-C-SPEC r1 — spec review (pre-build)

<!--
Written by C at G5.5 (spec) and again at G6.5 (plan). One file per review round; re-reviews
get a new dated file; old reports are never edited. Read order is the whole point: the own
checklist is derived first, only then the artifact under review is opened — never the
reverse. Round 1 of the trailmark spec review: FAIL — the decisive offline-flaky-sync
acceptance criterion is missing; the spec returns to G5.
-->

| | |
|---|---|
| **Author** | C · `kimi` · kimi-k2.7-code · 22 Nov 2026 (fictional) |
| **Milestone** | v1 — trailmark genesis (spec round 1) |
| **Round** | spec review (G5.5) — round 1 |
| **Spec** | `spec-v1.md` (status at review: Draft) |
| **Plan** | not written yet — the spec must pass first |
| **Builder** | B · `zai-anthropic` · glm-5.3-flash (for reference) |
| **Date** | 22 Nov 2026 (fictional) |
| **Verdict** | **FAIL** |

## Annex A — my checklist, derived before reading the artifact

Derived from the spec alone, before it was opened: for each acceptance criterion, what
observable evidence would prove it; for each story, which FR covers it. Because the intent
brief's connectivity constraint row says "no signal" is the trail's normal state, I required
the sync proof to survive an unfriendly connection, not a polite one. Kept verbatim as the
review's anchor — this section existed before the spec was opened.

| AC | Evidence it requires (my derivation) |
|---|---|
| offline capture | an entry captured with connectivity off survives storage and restart — a machine gate on the store |
| sync when online | entries reach the family view — and since the constraint row says "no signal" is normal, the proof must survive a connection that drops mid-upload, not just a polite one |
| shared map | a family member, on their own device, opens one page and finds the trip on a map — manual |
| shared timeline | entries read in capture order across devices — manual |
| photo notes | an offline-captured photo lands on the family page attached to its entry — machine gate |

Before opening the spec I also wrote the checks I would run: every FR has ≥1 AC; the
decisive AC is marked; every machine AC names its gate; no decision left Blocking; every
story tagged to an inventory row or `NEW`; every definition-of-v1 criterion names an AC; a
sync requirement whose environment is defined as flaky must carry a flaky-sync criterion.

## Spec findings

| # | Severity | Where | Finding | Fix |
|---|---|---|---|---|
| S1 | **blocker — spec-defect** | §Acceptance criteria, the sync criterion | The sync AC proves only the happy path ("when signal returns, entries reach the family view"). The trail's connectivity is defined, by the intent brief's own constraint row, as absent-or-flaky; nothing in the spec proves a connection dropped **mid-upload** loses nothing and duplicates nothing. This is the decisive criterion for the requirement the spec itself calls "the point of v1" (FR-2) — and the definition of v1's V1-2 ("sync when online") inherits the gap: a spec passing this AC could still ship a relay that corrupts or drops exactly the trips the product exists to carry. | Add a machine AC for FR-2 under flaky connectivity: given a connection that drops mid-upload, when the relay runs, then every queued entry lands exactly once — none lost, none duplicated — across repeated drops. Mark it decisive; point V1-2 at it. |
| S2 | minor | §Decisions register, D2 | The map-tiles decision is open (recommended, owner: human) — legitimate, not Blocking; recorded so the plan cannot silently pick one. | None — correctly held open. |

Checks run: every FR has ≥1 AC — yes (FR-1..FR-5 each carry one); the decisive AC is marked
— attempted, but see S1: the marked criterion does not match the requirement's own risk;
every machine AC names its gate — yes; no decision Blocking — yes (D2 is owned, not
blocking); every story tagged `← CAP-<n>` or `NEW` — yes; every definition-of-v1 criterion
names an AC — yes, but V1-2 points at the happy-path AC (S1); out-of-scope items carry
reasons — yes.

## Plan findings (if a plan exists)

No plan exists at G5.5 — not reviewed in this round.

## Verdict reasoning

**FAIL.** The spec's own words convict it: FR-2 is called the point of v1, the connectivity
constraint row says the trail has no signal, and yet the only sync criterion exercises a
connection that behaves. The decisive acceptance criterion for offline-flaky-sync is
missing, and V1-2's proof is a criterion that cannot fail on the exact day trailmark is for.
What a PASS needs: the flaky-sync AC added as specified in S1, marked decisive, with V1-2
re-pointed at it. One fix round; per the family law a FAIL returns work one phase — the
spec returns to G5.

> **Independence statement:** I derived Annex A before opening the spec. This checklist, not
> the spec's claims, is the standard I judged against.

# DECISION — the trailmark gate, recorded

<!--
Filled at G4, after every scorecard is recorded. The decision gate is human by law and
cannot be configured to auto — the orchestrator records, the human decides. The field
ranking was O1 first (two of three jurors); the human overwrote it with a composed mix.
-->

| | |
|---|---|
| **Author** | Orchestrator (records) · `zai-anthropic` · glm-5.3 · 22 Nov 2026 (fictional) |
| **Decided by** | the human — by law |
| **Jury verdict (advisory)** | O1 first (J1, J3); J2 ranked O2 first; O3′ landed mid-field after the E7 rework |
| **Date** | 22 Nov 2026 (fictional) |

## The decision

**Chosen option or composed mix:** a composed mix — none of the three whole options carries
both halves of trailmark.

| Component of the mix | Source option |
|---|---|
| web client + map/timeline service | O2 — client-server web |
| on-device capture store | O1 — local-first monolith |
| sync as a queued relay | O3′ — the idea O3′ contributed (static-first with optional sync relay) |

<!-- A whole-option pick deletes the mix table; a mix accounts for every component. -->

**Rationale:** the family-viewing requirement outweighs single-user simplicity. O1 wins the
trail but only the hiker ever sees the trip; O2 owns the family story but strains offline
capture. The mix takes each half from the option whose spine actually carries it: O2's web
client and map/timeline service for the family, O1's on-device capture store for the trail,
and O3′'s queued relay to join them without an always-on pipeline against the token monthly
hosting cap.

**Verdict:** `jury-overwritten` — keep exactly one, delete the other; an ambiguous verdict is
no verdict.

**Overwrite rationale (only when `jury-overwritten`):** the jury's O1-first ranking optimises
the hiker's constraint; the intent brief's user list puts the family of four first among the
beneficiaries, and CAP-3/CAP-4 are must rows, not later wants. The human weighed J2's O2-first
ranking and J1's warning that O1's single-user assumption hardens into the data model, and
concluded the ranking's winning spine loses the product's point. The jury's evidence was not
rejected — it was reweighted: the overwrite composes the ranked options rather than
introducing an unranked one.

## Register rows seeded

These rows land in the spec's decisions register verbatim — they bind everything downstream:

| ID | Decision | Bound value | Date |
|---|---|---|---|
| DR-1 | Architecture — pattern + spine decisions | composed mix: SPA client + map/timeline service (O2) · on-device capture store primary (O1) · queued relay sync (O3′) | 22 Nov 2026 (fictional) |
| DR-2 | Stack — bound with versions | SPA framework current LTS · service runtime current stable on a hosted VM · relational store current major on the VM · embedded on-device store current stable | 22 Nov 2026 (fictional) |
| DR-3 | Definition of v1 pointer | spec-v1.md, §Definition of v1 | 22 Nov 2026 (fictional) |

# SPEC — trailmark: the family hiking log, online or off

<!--
Family spec law, two binding comments kept:
1. This spec holds WHAT and WHY — no file paths, no code. A decision-encoding type or
   state-machine shape is the only exception, trimmed to the decision-rich part.
2. Every AC names its proof: a machine gate it can name, or a manual verifier who can be asked.
Create adds: the decisions register opens pre-seeded from the decision record (DR-1..DR-3),
and this spec carries the two genesis forks — the definition of v1 and the architecture
decision records. Reached **Ready** on C's round-2 review (review-c-spec-2.md); round 1 was
a FAIL — this file now carries the decisive offline-flaky-sync acceptance criterion (AC-2)
that round 1 lacked.
-->

| | |
|---|---|
| **Author** | A · `zai-anthropic` · glm-5.3 · 22 Nov 2026 (fictional) |
| **Decision record** | `decision-record.md` — DR-1..DR-3 bound before this spec exists |
| **Plan reference** | `plan-m1-repo-birth.md` (written after this spec reaches Ready) |
| **Status** | **Ready** — C round-2 PASS, 22 Nov 2026 (fictional) |

## Goal

trailmark lets a hiker capture a trip on the trail with no signal and gives the whole family
of four a shared map and timeline of that trip, with photo notes attached — for a token
monthly hosting cost, run by one developer.

## User stories

Numbered. Actor + capability + benefit; a story without a benefit is a task in disguise.
Tag each with the intent-brief capability row it implements (`← CAP-<n>`) or mark it `NEW`.

1. As a hiker, I want to capture trip entries with no signal, so that the trail — not
   connectivity — decides what gets recorded. `← CAP-1`
2. As a hiker back within signal, I want capture to sync on its own, so that nothing is lost
   to a flaky connection. `← CAP-2`
3. As a family member, I want to see the trip on a shared map, so that I know where the day
   went without asking. `← CAP-3`
4. As a family member, I want to see the trip as a timeline, so that the story of the day
   reads in order. `← CAP-4`
5. As a hiker, I want photos to attach to entries, so that the trail's evidence travels with
   the words. `← CAP-5`
6. As the developer, I want hosting inside a token monthly figure, so that the side project
   never asks for real money. `NEW`

## Functional requirements

`FR-n`, bold lead-in, testable, judgeable by a non-developer. Mark the decisive one.

**FR-1 — offline capture.** With no connectivity, a trip entry (text and photos) is stored
on the device and held for sync.

**FR-2 — queued relay sync.** When connectivity exists, held entries reach the family's
view through a queued relay that retries failed uploads; a connection dropped mid-upload
loses nothing and duplicates nothing.

> **FR-2 is the point of v1.** The trail is where trailmark lives; sync that only works when
> the connection is polite is a demo, not a capability.

**FR-3 — shared map view.** The family opens one page and sees the trip's locations on a map.

**FR-4 — shared timeline view.** The same page reads the trip as a timeline in entry order.

**FR-5 — photo notes.** An entry carries attached photos, captured offline like the text.

## Acceptance criteria

Each ties to an FR and names its proof. Given/When/Then. Proof kinds: `machine:` a gate the
runner executes; `live:` a gate run against the real external actor — none in v1, every actor
here is the app or a person; `manual:` a verifier who can be asked. Mark the one that proves the
work.

**AC-1** *(FR-1, machine: `offline-capture`)*
> **Given** the device has no connectivity **When** the hiker captures an entry with a photo
> **Then** the entry is stored on-device and queued, and survives an app restart.

**AC-2** *(FR-2, machine: `relay-flaky-sync`)* — *the one that proves the work*
> **Given** queued entries and a connection that drops mid-upload **When** the relay runs
> **Then** every queued entry reaches the family view exactly once — none lost, none
> duplicated — across repeated drops.

**AC-3** *(FR-3, manual: a family member)* — on their own device, a family member opens the
shared page and finds today's trip on the map.

**AC-4** *(FR-4, manual: a family member)* — the timeline reads the day's entries in the
order they were captured, across devices.

**AC-5** *(FR-5, machine: `photo-sync`)* — a photo captured offline appears on the family
page after sync, attached to its entry.

## Definition of v1

The testable boundary of "first usable release" — what must be true for the project to
graduate. Every criterion points at the AC that proves it; a criterion no AC proves is a
wish, not a boundary.

| # | Criterion (testable) | Proven by |
|---|---|---|
| V1-1 | a trip can be captured offline | AC-1 |
| V1-2 | capture syncs when online, surviving flaky connections | AC-2 |
| V1-3 | the family sees the trip on the shared map | AC-3 |
| V1-4 | the family sees the trip on the shared timeline | AC-4 |
| V1-5 | photo notes attach and survive sync | AC-5 |

**Out of v1, explicitly:** live location sharing, multiple families per trip, and web or
native apps beyond the one web client — post-v1 capability work, visibly deferred to
enhance, not forgotten.

## Architecture decision records

One ADR per genesis decision, seeded from the decision record — a decision never lives in
one place only.

**ADR-1 — on-device store primary**
- **Context:** capture must work with no signal (CAP-1); the jury's field showed a hosted
  primary defeats the trail (O3, disqualified) and a server primary strains it (O2).
- **Decision:** the device's own store is the source of truth for capture — from O1.
- **Status:** accepted
- **Date:** 22 Nov 2026 (fictional)

**ADR-2 — queued relay sync**
- **Context:** on-device capture must reach the family view without an always-on pipeline
  against the token monthly hosting cap; O3′ contributed the relay shape.
- **Decision:** sync runs as a queued relay that retries drops, exactly once — from O3′.
- **Status:** accepted
- **Date:** 22 Nov 2026 (fictional)

**ADR-3 — SPA client**
- **Context:** the family of four needs one shared page (map + timeline) on their own
  devices, with no installs (DR-1's O2 component).
- **Decision:** the family view is a single-page client served by the service.
- **Status:** accepted
- **Date:** 22 Nov 2026 (fictional)

**ADR-4 — hosted VM service**
- **Context:** the map/timeline service and relay endpoint need a home inside the token
  monthly cap (constraint row Hosting; DR-1's O2 component).
- **Decision:** one hosted VM runs the service and the relay endpoint.
- **Status:** accepted
- **Date:** 22 Nov 2026 (fictional)

## Decisions register

DR rows arrive pre-answered from the decision record; new decisions land here. Answers are
recorded in place (strike through, answer, date) so the reasoning survives. The spec cannot
reach Ready while any decision is Blocking.

| ID | Decision | Owner | Blocking? |
|---|---|---|---|
| DR-1 | ~~architecture~~ ✅ **composed mix: SPA client + service (O2) · on-device capture store (O1) · queued relay sync (O3′) — 22 Nov 2026 (fictional)** | — | — |
| DR-2 | ~~stack~~ ✅ **bound with versions, per the decision record — 22 Nov 2026 (fictional)** | — | — |
| DR-3 | ~~definition of v1 pointer~~ ✅ **this spec, §Definition of v1 — 22 Nov 2026 (fictional)** | — | — |
| **D1** | ~~does the walking skeleton show photo thumbnails?~~ ✅ **capture and storage only at M1; thumbnails are M2 work — A, binding, 22 Nov 2026 (fictional)** | — | No |
| **D2** | map tiles source within the zero-services budget — recommendation: a freely licensed tile set | human | No |

## Out of scope

- live location sharing — *needs always-on tracking the budget cannot buy; enhance-era.*
- multiple families or public trips — *single family is the pinned scope.*
- native mobile apps — *the web client is the pinned client shape; native is post-v1.*

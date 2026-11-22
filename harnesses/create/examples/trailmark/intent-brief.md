# INTENT — trailmark: a hiking log that works where there is no signal

<!--
Authored by A at G1 from the human's intent. The brief opens the run and seeds every later
intake: the option field is authored on it blind, the jury reads it before the dossier, and
its capability table becomes the intended-capabilities inventory. The `intent` gate (default
human) confirms it — nothing explores before confirmation. Confirmed by the human at the
`intent` gate, 22 Nov 2026 (fictional). Zero references declared — the example walks the
no-references path.
-->

| | |
|---|---|
| **Author** | A · `zai-anthropic` · glm-5.3 · 22 Nov 2026 (fictional) |
| **Project** | trailmark |
| **Status** | **Confirmed at the `intent` gate** 22 Nov 2026 (fictional) |
| **Gate** | `intent` — default human |

## Problem

A hiker captures trip notes on the trail, where there is no signal, and the family at home
never sees the trip until the hiker is back and manual. Today the notes sit in a phone's
default app, photos scatter across a gallery, and there is no shared place where the trip
becomes a map and a timeline the whole family of four can follow.

## Users

Numbered; a user without a need is not a user.

1. The hiker (one of the family) — capture trip entries and photos while walking, with no
   signal, and have everything end up in one place.
2. The rest of the family of four — see where the hiker is and what the day looked like, on
   a shared map and timeline, without being users of a complex tool.

## Capabilities

One row per capability — must or should, nothing finer. These rows seed the
intended-capabilities inventory verbatim; a capability not listed here has no standing later.

| id | capability | must/should |
|---|---|---|
| CAP-1 | capture a trip's entries offline, on the trail, with no signal | must |
| CAP-2 | sync captured entries when signal returns | must |
| CAP-3 | the family sees the trip on a shared map | must |
| CAP-4 | the family sees the trip on a shared timeline | must |
| CAP-5 | photo notes attach to trip entries | must |

## Constraints

The boundaries the option field must live inside. Constraints that contradict each other are
E9: stop at G1 for the human.

| Kind | Constraint |
|---|---|
| Hosting | hosting cost capped at a token monthly figure — a fixed small ceiling, not pay-as-it-grows |
| Connectivity | must work with no signal — capture happens where coverage does not exist |
| Budget | side-project budget: no paid services beyond the hosting cap, no purchased tooling |
| Team skills | one developer; anything the team cannot build and operate alone is out |
| Compliance | none pinned — personal and family data only, nothing regulated |
| Deadlines | none pinned — side project, no external date forces scope |

## References annex

Zero or more references, each declared here before exploration starts. The declaration every
reference accepts, one line:

references may inform requirements only

A reference may shape what the new build must do for its users — never how it is built.
"Do it like they do" is a design argument that names no requirement: it is E5, the reference
tripwire, and returns work one phase.

| Reference | Kind (repo/docs/url) | Path or url | What it may inform | Read-only acknowledged |
|---|---|---|---|---|
| — | — | — | none declared — trailmark starts from intent alone | — |

This annex is the only place a reference appears in genesis — a reference named in any other
genesis document is a violation, and parity with a reference is never a goal. With no
references declared, reference-requirement fit is N/A by rule, not by omission.

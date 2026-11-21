# ENH-<n> — capability note

<!--
Authored by A at N2 from the direction gate's decision. The note is the whole of B's authority:
scope, components, evaluation pins, environment changes, acceptance criteria. Exact files in
scope — a directory is not a scope. R pass 1 judges it at N3; nothing builds before a PASS.
-->

| | |
|---|---|
| **Role** | A · `<provider>` · `<model>` · <date> |
| **Tranche** | ENH-<n> — <one line: the capability this tranche lands, and why now> |
| **Rungs** | <ladder rungs in scope, e.g. C0 + C1 + C2 + C3 + C4 + C6 — include C5 when environment changes are proposed> |
| **Ledgers as they stand** | <links — A read them first; a capability that duplicates a built row is a defect> |

## Direction

<The N1 decision, quoted: which capability the human chose, the date + decider, and what the
direction gate explicitly left out. A never plans past this — planning past the direction
gate's scope is a defect before the build starts.>

## Scope

The exact paths B may touch — files, not directories, wherever possible. Anything else is E6:
hard stop, unwind, re-verify.

| Path | Why it is in scope |
|---|---|
| <exact file path> | <the component, flow or pin that needs it> |

**Explicitly untouched:** <paths or categories that must show zero diff — the N5 audit checks
them.>

## Capability

<What the capability does: the user-visible behaviour after it lands, and the demo-flow shape —
how the human opens and runs it, and what they see. A capability without a runnable flow is not
done, so the flow's shape is planned here, not improvised at build time.>

## Components planned

| Component | Package | Statement emitted |
|---|---|---|
| <component name> | <the app package it lands in> | <what it emits when the capability runs — the visible contribution> |

The app-mechanism slot (C2) is the stack policy's to fill: the note names the wiring slots,
never the mechanism.

## Evaluation pins

| Metric | Seed | Tolerance | Oracle | Reproducing command |
|---|---|---|---|---|
| <metric> | <fixed seed / fixture> | <recorded tolerance> | <independent oracle, or E2 note> | <exact command — a pin without its command is a rumour> |

A pin that duplicates a ledger row is a defect. No independent oracle exists? E2 — pin against
recorded reference values, or the ledger row ships visibly `unverified`. A metric this stack
cannot compute is E3 — an explicit empty slot with a reason and a compensating check. Widening
a tolerance later is E7: a spec amendment by A with recorded rationale, never silent.

## Environment changes

Proposed pins-ledger rows — each pending E4 acceptance: the build stays blocked until the human
accepts the row with a dated entry in the pins ledger itself.

| Kind | Name | Version | Install command | Source / licence | Cache hash | Accepted by | Date |
|---|---|---|---|---|---|---|---|
| <package / backend / dataset> | <name> | <version> | <exact command> | <source + licence> | <hash> | pending | pending |

(None proposed is a row too — say so explicitly.)

## Acceptance criteria

Each criterion judgeable by a non-author from an observation, not an opinion.

1. <criterion — green/red, present/absent, a number against a recorded tolerance>
2. <…>

## Out of scope

<What this tranche explicitly does not do. Anything architectural beyond the tranche is E1:
back to the direction gate, never smuggled into the build.>

## Clarifications

Appendix — one row per question; A's answers are binding for the tranche.

| # | Question (B) | Answer (A — binding) | Date | Sections affected |
|---|---|---|---|---|
| 1 | | | | |

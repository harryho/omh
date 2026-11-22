# INTENT — <the problem in plain words, not the solution>

<!--
Authored by A at G1 from the human's intent. The brief opens the run and seeds every later
intake: the option field is authored on it blind, the jury reads it before the dossier, and
its capability table becomes the intended-capabilities inventory. The `intent` gate (default
human) confirms it — nothing explores before confirmation. Constraints that cannot coexist
stop for the human (E9), never silently resolved. One capability per row in §Capabilities;
one reference per row in the annex, declared before exploration starts.
-->

| | |
|---|---|
| **Author** | A · <provider> · <model> · <date> |
| **Project** | <name> |
| **Status** | **Draft** / **Confirmed at the `intent` gate** <date> |
| **Gate** | `intent` — default human |

## Problem

≤3 sentences: what is wrong for whom today, and what changes when this exists. Outcome, not
mechanism — the how is earned later, at the decision gate.

## Users

Numbered; a user without a need is not a user.

1. <who> — <what they need this to do for them>

## Capabilities

One row per capability — must or should, nothing finer. These rows seed the
intended-capabilities inventory verbatim; a capability not listed here has no standing later.

| id | capability | must/should |
|---|---|---|
| CAP-1 | <one testable sentence> | must |
| CAP-2 | <capability> | should |

## Constraints

The boundaries the option field must live inside. Constraints that contradict each other are
E9: stop at G1 for the human.

| Kind | Constraint |
|---|---|
| Hosting | <where this must run, and who pays for it> |
| Budget | <money, time, or effort ceilings — numbers, not adjectives> |
| Team skills | <what the team can build and operate without hiring> |
| Compliance | <regulatory or policy boundaries, named> |
| Deadlines | <dates, each with what it forces> |

## References annex

Zero or more references, each declared here before exploration starts. The declaration every
reference accepts, one line:

references may inform requirements only

A reference may shape what the new build must do for its users — never how it is built.
"Do it like they do" is a design argument that names no requirement: it is E5, the reference
tripwire, and returns work one phase.

| Reference | Kind (repo/docs/url) | Path or url | What it may inform | Read-only acknowledged |
|---|---|---|---|---|
| <name> | repo | <path> | <which capability rows or constraints it may inform> | yes — <date> |

This annex is the only place a reference appears in genesis — a reference named in any other
genesis document is a violation, and parity with a reference is never a goal.

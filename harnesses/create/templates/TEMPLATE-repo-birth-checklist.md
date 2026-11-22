# M1 — Repo birth checklist

<!--
The M1 plan skeleton: instantiated from the plan and checked by B during G7. Every box is
checked with its evidence inline — a box checked without evidence is a defect, and G7.5
re-proves the machine-checkable ones anyway. M1 does not close until every box is checked
and the table below names the definition-of-v1 criteria the skeleton already exercises.
-->

| | |
|---|---|
| **Author** | A (in the plan) · <provider> · <model> · <date> |
| **Checked by** | B · <provider> · <model> · <date> |
| **Milestone** | M1 — repo birth |
| **Decision record** | <path — architecture and stack as bound at G4> |

## The checklist

- [ ] **Version control initialised** — <the init command and the first commit; history starts at birth>
- [ ] **Layout** — <the directory skeleton the chosen architecture's spine implies, from the plan>
- [ ] **README + licence** — <what the README's first screen promises; licence named>
- [ ] **Agent instructions file** — <path named per the target repo's convention, seeded
  from the project-rules template; the comment law included>
- [ ] **CI on the main branch** — <the pipeline file and its trigger; every push to main runs it>
- [ ] **Development environment reproducible from one documented command** — <the command, verbatim; a second undocumented step is a defect>
- [ ] **Green tests running in CI before M1 closes** — <the suite and its CI run link; green tests are the proof that "it builds", proven on day one, not asserted>

## Walking skeleton

The thinnest end-to-end slice that proves the chosen architecture's spine — its process
model, data flow, and deployment shape each exercised once, for real. Not a stub of the
architecture: the smallest honest walk through it.

- [ ] <the slice: from <entry point> through <the spine> to <observable result>>
- [ ] Its test runs in CI — <test name>

## Definition-of-v1 criteria this skeleton already exercises

| v1 criterion | How the walking skeleton already exercises it |
|---|---|
| <criterion from the spec> | <the slice or the test that touches it — or "not yet: owed by M<n>"> |

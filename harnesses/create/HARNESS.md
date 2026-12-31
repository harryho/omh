# HARNESS — the genesis loop that ends at a born repo at v1

Create is bounded like rewrite: genesis runs once per project, and after the decision gate the
family loop repeats per milestone until v1, where the project graduates. Its centre of gravity
sits before the first line of code — a divergent option field, a scored jury, a human decision —
then the loop the family already knows, run to a first usable release.

## The genesis contract

The sibling members prove their work with an inventory, a parity census, or a recorded baseline;
create proves it with a **recorded decision** — an option field, a scored jury verdict, and a
human decision record that binds architecture and stack for everything downstream. The intent
brief opens the run, and its references annex declares each reference: a reference may inform
requirements only, read-only. The law:

```text
  references inform requirements, never constrain design
  parity with a reference is never a goal
```

For the option field this means a reference may shape what the new build must do for its users,
never how it is built — pattern, spine decision, and stack are earned at the decision gate, not
borrowed. A violation looks like a design element claimed because the reference does it — "do it
like they do" is a design argument that names no requirement. Such a claim returns work one
phase (E5, the reference tripwire): the element is rewritten as a requirement or dropped.

## Phases — entry and exit

| Phase | Entry | What happens | Exit |
|---|---|---|---|
| **G0 — intake check** | an intent to start a new project | the target tree is checked: empty, or every existing item accounted for; unexplained content stops everything (E4) | tree state accounted |
| **G1 — intent brief (A)** | tree accounted | A writes the intent brief — problem, users, must/should capabilities seeding the intended-capabilities inventory, constraints, and the references annex declaring each reference read-only; contradictory constraints stop for the human (E9) | brief confirmed at the `intent` gate (default human) |
| **G2 — option field (A)** | intent confirmed | two to four options, each authored blind in its own fresh launch on intent-only intake; forced divergence on the architecture pattern plus a named spine decision — its process model, data flow, or deployment shape; a framework swap is not divergence; a synthesis pass assembles the dossier and the comparison matrix; no single-winner recommendation, best-fit-if guidance allowed | dossier assembled with two or more viable options (fewer stops: E8) |
| **G3 — jury (J1–J3)** | dossier assembled | jurors score blind and mutually blind on the fixed rubric — one-to-five scores with evidence labels — plus per-option concerns including disqualifying ones; a disqualifying concern returns the option to G2 (E7) | scorecards recorded; verdict ready for the gate |
| **G4 — the decision gate** | jury verdict recorded | the human picks one option or composes a mix; the decision gate is human by law and cannot be configured to auto; the jury verdict is advisory and may be overwritten, with the rationale recorded | decision recorded in the register — nothing downstream exists before it |
| **G5 — spec (A)** | decision recorded | A writes the spec under family law, carrying a definition-of-v1 section and architecture decision records | spec Ready |
| **G5.5 — C review** | spec Ready | C reviews with the anti-anchoring read order; verdict PASS · PASS-WITH-DEVIATIONS · FAIL | verdict recorded; FAIL returns to G5 |
| **G6 — plan (A)** | spec reviewed | A writes the plan from the reviewed spec; verification commands are pinned here, at first planning — not at adoption; a spec-named live leg pins its command and environment here too (credential source, env plumbing, model, cost/round budget, and where it runs — CI or the operator's session); the credential is asked for at planning, never mid-build | plan drafted |
| **G6.5 — C review** | plan drafted | C checks the plan against the spec it already reviewed | verdict recorded; FAIL returns to G6 |
| **G7 — build (B)** | plan approved | B builds test-first, commit per task; **comment law:** comments only where the code cannot explain itself, each a concise note for the next developer, never citing a spec, plan, or milestone identifier; the first milestone is **repo birth** — version control, CI, a development environment, the walking skeleton, green tests | tasks committed green |
| **G7.5 — machine verify** | build reported done | every verification command in the config runs to green; an unexplained silent skip is a defect; a live gate whose environment is absent is E1, not a skip — the credential is asked for, never deferred to the human's own walk | all gates green |
| **G8 — D review ∥ E test** | verify green | D (code review) and E (blind spec-only test) run blind and parallel, mutually blind; both block close; E re-runs the spec's live leg when the spec names one | both verdicts recorded |
| **G8.5 — delta review** | fixes landed after G8's verdicts | every such fix is read by a fresh D on its diff alone, against the spec and the finding it answers; the close note lists each fix with its reader and verdict | every post-review fix has a reader's verdict |
| **G9 — close and graduation** | both verdicts in | deviations accepted per the gate config, the close note written — the live-leg acceptance rows included; without them the close gate stays blocked — the definition-of-v1 walked; at v1 the handoff to enhance is written | milestone Shipped; at v1 the project graduates |

**Repo birth** delivers version control, CI, a development environment, the walking skeleton,
and green tests — "it builds" is proven on day one, not asserted. The start is an empty tree:
unexplained existing content stops everything before a line is written (E4).

A FAIL at any gate returns work one phase — never skipped; the jury's disqualifying concerns
return the option to G2, not to the human.

**Target artifacts.** When the intent inputs declare a target artifact — a sketch, a mock, a
reference image, a wireframe, a sample output — that artifact is part of the contract, not
illustration. Every target artifact produces an **actual-vs-target acceptance row** in the
spec, checked by the reviewer at G5.5, and a **target-artifact acceptance section** in the
close note. A visual target is accepted by rendered evidence (a screenshot at a stated size,
compared element-wise against the target), not by a test name. A target artifact without
actual-vs-target evidence **blocks the close gate**: the human signs off on what they can
see, so a gate fed only test names is not a gate.

**Live-actor acceptance.** When a requirement's actor is external — a model over an API, a
third-party service — the acceptance criterion that proves the work names a **live leg**: the
exact command run against the real actor, with its environment declared (credential source, env
plumbing, the model or account exercised, a cost/round budget) and the place it runs (CI or the
operator's session). Fixture-backed gates prove logic; only the live leg proves behaviour — a
gate fed only fixtures is not a gate. A human who verifies by hand is a **manual** proof, not a
live leg; the two never borrow each other's rows.

The leg is pinned as a verification command at G6, runs at G7.5 with its environment present,
and its observed output is recorded in the close note; the builder runs it green in their own
session before reporting done — handing a live-actor milestone to the human for verification
without having run the leg is handoff before proof. **E re-runs the leg itself** at G8, from the
command and environment handed over as a block (never the plan), and records the output E
observed; **D checks the wiring** — that the leg as built reaches the real actor and that its
validator is the production one, not a weaker parallel copy. A leg whose environment is absent
is E1 — reported and asked for, never skipped.

## Coverage follows the change

- Every test, pin and probe names the source files it anchors to. Per commit, the checks whose
  anchors the commit touched run before it reaches the human's verification copy; before close,
  the whole set runs. A check whose anchor changed after it last ran is **stale** until it runs
  again — staleness is computed, never inferred.
- **A problem the human finds is fixed and generalised:** the fix also adds a machine check that
  sweeps every case of its kind, so the class is not found by hand a second time. The close note
  lists the checks a milestone added this way.
- A walkthrough guide is a spec: it is executed by a check, never trusted.

## Working areas and time

- Three areas, never one: the **build area** (the roles work here), the **verification copy**
  (the human's checkout; it only fast-forwards, is never edited in place, never mutated by a
  probe), and **disposable areas** (clones, lanes, test suites; build output removed at
  hand-off). One directory reached two ways is one area too many.
- A test never depends on wall-clock timing: input arrives with explicit counts and states.
- A milestone is sized so the human has something runnable within a few hours of its start; a
  scope that cannot be is split, and the split is recorded. Every role step has a time cap
  stated in its brief; a step that would pass it is split into tasks.

## Gates

| Gate | Pauses… | Default |
|---|---|---|
| `intent` | after G1, before exploration | human |
| `spec` | after G5.5, before the plan | auto |
| `plan` | after G6.5, before build | auto |
| `delta` | at G8.5, before a post-review fix reaches the verification copy | auto |
| `deviations` | at G9, before deviations are accepted | auto |
| `close` | at G9, before the milestone is marked Shipped | auto |

G4 is not in this table — it is not a configurable gate; it is the law of this harness.

## Escalations (E1–E9)

| Id | Fires when | Effect |
|---|---|---|
| E1 | A blocking question no register row and no safe default can answer — including a credential or environment a required live leg needs and the register does not carry | stop and ask; guessing with authority is never in scope; the blocked work resumes when the answer arrives |
| E2 | A FAIL persists after one fix + re-review round | stop — systemic, not local |
| E3 | Effort drifts past 1.5× the plan | stop — re-scope, don't grind |
| E4 | The target tree is non-empty or unexplained at G0 | stop — nothing is created over a tree nobody can explain |
| E5 | A design element is claimed because the reference does it | return one phase — the reference tripwire |
| E6 | A major-or-blocker deviation at review/test | stop with the evidence |
| E7 | A juror records a disqualifying concern on an option | the option returns to G2 for rework, then re-scoring |
| E8 | Fewer than two viable divergent options survive | stop — one option is never a field; constraints may need renegotiating |
| E9 | Constraints cannot coexist (contradictory intent) | stop at G1 — never silently resolved by the architect |

## Evidence and verdicts

Family wording on the build path: every verdict cites evidence — a test name, command output, or
a `file:line` — and the vocabulary is **PASS · PASS-WITH-DEVIATIONS · FAIL**; a FAIL returns
work one phase, and "looks right" is not a verdict. The design jury differs in method, not in
honesty: it scores the fixed rubric one to five with evidence labels, and the scores are
recorded — never averaged into a verdict.

## Handoff to enhance

At v1 the close record seeds the next member's capability ledger from the final inventory — one
row per shipped capability, each with its demo path — and create's contract ends. The project
graduates: post-v1 capability work belongs to enhance, continued under ledger discipline instead
of starting over.

## Provenance

Designed 22 Nov 2026 in the founding conversation with the human (scope through v1; optional
references; a flexible two-to-four field with a fresh two-or-three-member jury whose verdict is
shown for possible overwrite; author-plus-juror role shape). Founding spec: SPEC-CRT-1.
**No completed real run yet** — the blind-divergence claim is Inferred, not Verified; a run
proves it only when its records are reviewed. **First run in flight since Nov 2026:**
agentic-research-buddy, a create project whose v0.5 milestone (live agent chat) is where the
live-actor acceptance law came from — the genesis claims stay Inferred until that run's records
are reviewed. **Verified 6 Dec 2026:** that run's live leg ran green against the real model.

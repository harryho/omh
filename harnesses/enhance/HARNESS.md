# HARNESS — adding capabilities in bounded tranches

Enhance is the fourth harness in the omh family. The existing three keep the app's *shape*:
`rewrite` moves it to a new target, `upgrade` moves it to a newer runtime, `modernize` raises
its engineering floor. Enhance extends *what the app can do*: new capabilities added in place,
on the current runtime, without disturbing what already works. The loop is standing and
continuous, like modernize's — but each tranche **adds** a capability instead of defending old
behaviour. The unit of work is the **capability tranche**: one bounded spec → plan → build →
review → verify → close loop that lands one capability as a **runnable demo flow** the human
can open and run. Candidates keep arriving; each lands independently.

## The contract — three ledgers and the flow rule

Everything enhance produces is roadmap state the next tranche defends. The ledgers live in the
target repo (default `notes/enhance/`, set at init), are committed with each tranche, and sit
alongside the family traps-ledger discipline:

| Ledger | What it holds | What makes it honest |
|---|---|---|
| **Capability ledger** | One row per capability: id, source (URL/spec row), type, disposition `planned / built / verified / dropped (+reason)`, tranche, acceptance-criteria summary | A capability is never silently dropped; `built` without verified metric rows is not `done` |
| **Environment pins ledger** | Every package, backend and dataset the capabilities depend on: versions, install command, dataset source, licence, fetch command, cache hash | A pin moves only with a dated human acceptance recorded in the ledger — enhance's analogue of the ratchet rise |
| **Demo-flow catalogue** | One row per shipped flow: file, components wired, how to run, expected outputs | A capability without a runnable flow is not done — the flow is the deliverable the human can see |
| **Traps ledger** | Family discipline, unchanged: mechanism and environment gotchas, written while the scar is fresh | Run two never rediscovers run one |

Three honesty rules hold the contract: *a capability is never silently dropped*; *a pin moves
only with a dated human acceptance*; ***a capability without a runnable flow is not done***.
Everything else in this document is machinery for keeping those three true.

The traps ledger is family discipline, unchanged — but it earns its keep early here. A
capability program accumulates exactly the scars the family keeps: backend installs that only
work one way on one OS, API drift between pinned versions, external datasets whose licences
and fetch paths must be recorded before they are relied on. Writing the row while the scar is
fresh is what keeps run two from rediscovering run one.

## The ladder — the menu of tranche rungs

The rungs name *slots*, never mechanisms — the stack policy fills the mechanisms. A capability
tranche typically runs C1→C6.

| Rung | What it pins |
|---|---|
| **C0 — verify command** | The one primary gate command the app already trusts stays green |
| **C1 — capability spec** | What the capability does, why, and acceptance criteria a non-author can judge |
| **C2 — component wiring** | The app-mechanism slot: how the capability becomes components the app can run |
| **C3 — evaluation pins** | Metric rows against fixed seeds/fixtures with recorded tolerances, each with its reproducing command |
| **C4 — demo flow** | The runnable flow + its data fixture, resolved by portable paths |
| **C5 — environment pins** | Package/backend/dataset rows recorded and human-accepted before the build runs |
| **C6 — docs + catalogue** | User-facing docs touched, catalogue row completed |

Infrastructure-only tranches (e.g. standing up a backend) may run `C0+C5+probes`.

## Phases — the N-loop

| Phase | Name | Owner | Entry | Exit |
|---|---|---|---|---|
| N0 | State check | Orchestrator | a tranche is proposed | ledger state known: capability rows, pins, verify command |
| N1 | Direction | Human (by law) | N0 summary on the table | a capability is chosen; scope and explicit out-of-scope recorded |
| N2 | Capability note | A | direction given | note names scope (files), components planned, evaluation pins planned, demo-flow shape, environment changes, acceptance criteria |
| N3 | R pass 1 | R (gate) | note exists | note approved or FAILed back to N2 |
| N4 | Build | B | approved note | code, flow, pins built on the tranche branch; **comment law:** comments only where the code cannot explain itself, each a concise note for the next developer, never citing a spec, plan, or milestone identifier; ledgers drafted; **state committed before reporting done** |
| N5 | Record + audit | machine | B reports done | metric rows recorded; scope audit confirms B touched only declared files |
| N6 | R pass 2 ∥ V verify | R and V (parallel) | N5 clean | R judges the diff; V re-runs verify + metric commands blind and compares every number |
| **N6.5 — fix round** | an N6 finding to fix | the fix lands through the same N4 discipline; then a **delta review**: a fresh R reads only the fix's diff against the capability note and the finding it answers, and V re-runs its own failing commands on the fixed tree. No commit reaches the verification copy without a reader other than its author | delta verdict recorded; V's failing commands re-run |
| N7 | Tranche close | Human (gate) | N6 green on both | branch merges, ledgers commit, catalogue updated; loop returns to N0 |

A FAIL returns one stage — N6→N4, N3→N2 — never to zero. Scope drift found at N5 is a hard
stop, never absorbed.

**Live-actor acceptance.** Enhance's live leg is the demo flow and the evaluation command
block: when a capability reaches a real actor — a model over an API, a third-party service, a
dataset — the command that exercises it runs against that actor and belongs in the block V
re-runs at N6, plus the catalogue row the human opens. A leg whose environment is absent is
reported with the environment named, never skipped; a fixture that passes while the live actor
fails is the defect this exists to catch.

## Coverage follows the change

- Every test, pin and probe names the source files it anchors to. Per commit, the checks whose
  anchors the commit touched run before it reaches the human's verification copy; before close,
  the whole set runs. A check whose anchor changed after it last ran is **stale** until it runs
  again — staleness is computed, never inferred.
- **A problem the human finds is fixed and generalised:** the fix also adds a machine check that
  sweeps every case of its kind. The close note lists the checks a milestone added this way.
- **Every fix that lands after a review's first verdict is read on its diff alone** by a fresh
  reader — never the author's own read; a fix no second reader has seen never reaches the
  verification copy.

## Working areas and time

- Three areas, never one: the **build area**, the **verification copy** (fast-forward only,
  never edited in place, never mutated by a probe), and **disposable areas** (cleaned at
  hand-off). One directory reached two ways is one area too many.
- A test never depends on wall-clock timing; input arrives with explicit counts and states.
- A milestone is sized so the human has something runnable within a few hours of its start;
  every role step has a time cap stated in its brief.

## Gates

The **direction gate is human by law** — no config may set it to auto: which capability the app
gains next is a judgement about what the app should do, not a mechanical step. Human by
default: the capability note (N2) and the tranche close (N7). **Always human: any move of an
environment pin** — a new package, backend, or dataset changes the machine contract, and build
blocks (E4) until the pins row carries a dated human acceptance in the ledger itself.
Everything else runs machine or role gates; the config sets which human gates pause, direction
excepted.

## Escalations (E1–E7)

| Id | Fires when | Effect |
|---|---|---|
| E1 | A capability turns out to need an architectural change beyond the tranche | back to the direction gate (N1); never smuggled into the build |
| E2 | No independent oracle exists for a capability's metric | pin against tutorial-reported values or a fixed-seed reference run recorded in the spec; otherwise the ledger row ships visibly `unverified` |
| E3 | A metric cannot be computed on this stack | explicit empty slot with reason and a compensating check |
| E4 | The tranche needs a new package/backend/dataset | build blocked until the human accepts the pins-ledger row |
| E5 | V's numbers miss the recorded tolerances | FAIL back to N4; mismatch and cause written into the traps ledger |
| E6 | B touched files outside the declared scope | hard stop; unwind to declared scope and re-verify |
| E7 | The capability is stochastic (NN training variance) | seed-fixing or tolerance widening is a spec amendment by A with recorded rationale; never silently absorbed |

## Pins discipline

A dependency is a change to the user's machine, so the pins ledger is the contract between the
capabilities and that machine. Two rules only:

1. **Write the row the day the dependency is first needed.** A pins row is written the day a
   dependency is first needed — install command, source, licence, cache hash — not the day the
   build trips over its absence. An unrecorded pin is a defect even when it works.
2. **Down is free, up is a decision.** Changing a pinned version or adding a row needs the
   dated human acceptance in the ledger itself — who accepted, why, and what compensates.
   Without the entry, the build is blocked (E4); the acceptance is never granted retroactively.

The cache hash is what makes an acceptance mean something: the human accepts rows whose bytes
are recorded, and the build uses exactly those bytes. A pin that drifts from its accepted hash
is not that pin — it is an unaccepted new one.

## Stochastic capabilities

Capabilities that train or sample (NN training variance, randomised search) are pinned, not
trusted. Every evaluation pin records **seed + tolerance**, and its reproducing command fixes
both, so V's blind re-run compares numbers that can only differ by the recorded tolerance.
Widening a tolerance is a spec amendment by A with recorded rationale — never silently
absorbed (E7); a number outside its tolerance is a FAIL (E5), not a rounding story.

## Stack policies — the seam that keeps this harness generic

The harness core is stack-neutral: it names slots, never mechanisms. C0 (the verify command),
C2 (component wiring), C3 (the evaluation-pins mechanism) and C4 (the demo-flow mechanism) are
filled by the stack policy — `stacks/`, one document per technology family — and the project
selects one with `stack.policy:` in `omh.config.yaml`. A project may ship its own policy by
pointing `stack.policy:` at a document that follows the same contract. A mechanism named in
`HARNESS.md`, a role contract, or a template is a defect; it belongs in a policy.

## Handoff to modernize

A capability that lands changes what the app *is* — and its new surfaces are unbaselined:
nothing yet pins their behaviour, so the next change defends nothing. The capability ledger
hands modernize its tranche queue (baseline the new surface, row by row), and the pins ledger
seeds its traps, so the next upgrade starts paid up instead of rediscovering what this stack
bites with. The demo-flow catalogue travels too: every shipped flow already records how to run
it and what outputs to expect, which is the raw material of a behaviour pin.

## Provenance

Extracted from the rml-studio ML-flows design (2026-11-22 — a working document outside this
repository: the law it produced shipped, the document itself did not) and an 8-tutorial survey
(mlr3, nnet, xgboost, ARIMA/NFLX, keras MLP, HAR LSTM, abalone, neuralnet — fetched and
consolidated 2026-11-22). Claims in this document are labelled **Verified** (fetched sources)
per family law.

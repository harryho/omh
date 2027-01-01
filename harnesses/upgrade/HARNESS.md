# HARNESS — the pipeline an upgrade runs through, from spike to shipped

One upgrade per run. A phase starts only when the previous phase's exit criterion is true.
Roles: A planner, B builder, R reviewer (two passes, one model), V verifier (blind). The
orchestrator launches roles and enforces gates; it authors nothing analytical.

```
        ┌────────────── human gates: direction, spec, close ────────────────────────────┐
        │                                                                                │
 P0 ─► P1 ─► P2 ─► P3 ─► P3.5 ─► P4 ─► P5a ─► P5b ─► P6a R pass2 ─┬─► P6.5 ─► P7 ─► P8 ─┼─► (next)
 state  spike  design+  plan+   R pass1  build  footprint smoke  P6b V verify ┘  fix    close  post- │
                                                                     (delta review on each fix)
 check  +dir   census   footpt  review   (B)    audit   probes  (parallel)         (human) ship │
        ◄── FAIL returns one phase; footprint violation is a hard stop, never absorbed ───┘
```

## Phases — entry and exit

| Phase | Entry | What happens | Exit |
|---|---|---|---|
| **P0 — state check** | an upgrade request | target repo at rest: clean tree or explained; **baseline census** recorded (tracked-file counts, source and built-unit counts in the stack policy's terms, base commit) and spike/scratch locations declared; unexplained state stops everything (E4) | census recorded |
| **P1 — spike + direction** | census recorded | throwaway conversion spike in a scratch clone proves the upgrade builds and launches, using the stack policy's commands and launch form; evidence labelled Verified/Inferred; **human decides: upgrade in place / hand off to `rewrite` / stop** | spike evidence + direction recorded (`direction` gate) |
| **P2 — design + parity census (A)** | direction = upgrade | design of record: objective, decision history, spike evidence, work location (clone + branch policy; original untouched), **platform matrix** (target OSes, the shipping platform, and which platform is the machine-evidence backbone — decided here, not discovered mid-run), work breakdown, acceptance criteria with **machine-half / human-half split**, out of scope, role routes — plus the **parity census**: one row per capability of the original, plus its inputs & contracts (see the census template), each contract row naming the stack policy's carrying mechanism | design + census approved (`spec` gate, human by default) |
| **P3 — plan + footprint (A)** | design + census approved | plan: ledger header, goal/architecture/constraints, the **declared diff footprint** incl. a carrying mechanism per input-contract row (from the stack policy), tasks with AC-proof steps, commands, estimates, escalations table, verification section = machine gates + one probe command per census `probe` row + smoke steps + the V protocol | plan drafted |
| **P3.5 — R pass 1** | plan drafted | reviewer reads design + census first, derives an own checklist, only then the plan; runs the **mapping audit**: every `probe` row → a plan command, every contract row → a carrying mechanism (per the stack policy), every `walkthrough` row → a pack step; verdict PASS / PASS-WITH-DEVIATIONS / FAIL; FAIL blocks build; re-reviews in new dated files | verdict recorded, no blocking findings |
| **P4 — build (B)** | approved plan | task-by-task in the clone on the branch; never commit red; **comment law:** comments only where the code cannot explain itself, each a concise note for the next developer, never citing a spec, plan, or milestone identifier; tree-state guards at declared checkpoints; divergence stops for a clarification (binding, logged); estimate drift >1.5× is E3. **Platform preflight:** when the platform matrix names a platform other than the evidence backbone, its toolchain preflight (versions pinned, PATH traps recorded, human-authorised installs listed) is green before the first build on it. **Diagnosis timebox:** an intermittent or environmental failure gets 15 minutes / ≤3 experiments, then report-and-block for a ruling — a diagnosis that outlives its timebox is E2-shaped, not progress. **Worktree discipline:** no `git reset` in the worktree; stage explicit paths only (`git add <paths>`, never `-A`/`.`) | every task committed; guards green |
| **P5a — footprint audit** | build complete | **machine audit**, not a model call: clone diff vs the declared footprint — exact changed-file set, per-file numstat expectations, census equality, built-unit list equality (the stack policy's built-unit set); shipped output checked against the input-contract rows (outputs **and** required inputs present); anything else is E5 | audit MATCH recorded |
| **P5b — smoke + probes** | audit MATCH | B executes launch, log, and every census `probe` command; observed output recorded per row; FAIL returns to B | probe table green |
| **P6 — R pass 2 ∥ V verify** | probes green | parallel, fresh, mutually blind: R reviews the clone diff against design + plan with `file:line` citations; V receives *only* the AC list and the plan's commands (which include the probe set) and re-runs everything itself | both verdicts recorded |
| **P6.5 — fix round** | a P6 finding to fix | the fix lands in the clone on the branch through the P4 discipline; then a **delta review**: a fresh R reads only the fix's diff against the design and the finding it answers, and V re-runs its own failing probes on the fixed tree. No commit reaches the human's verification copy without a reader other than its author | delta verdict recorded; V's failing probes re-run |
| **P7 — close** | both verdicts in | the **parity table**: every census row → verdict → evidence, no blank rows (machine verdicts come from P5b/P6; `walkthrough` rows are executed by the human in one structured session from the **walkthrough pack**); deviations resolved, none silent; close note assembled by the orchestrator from role-produced artifacts | close note committed; **Shipped** |
| **P8 — post-ship** | shipped | gaps found after ship: the **safe-default rule** — a gap with a parity-preserving safe default is fixed autonomously as a small milestone through the same roles and gates (no option questionnaire); only *new-functionality* proposals escalate; each addendum names the census row it escaped from, or E7 fires and the census gains the missing row | addendum resolved or queued; census lesson recorded |

**Live-actor acceptance.** Upgrade's live leg is the census **probe row**: a probe runs the
original's behaviour against the real engine — a database, a statistics runtime, a broker, a
model over an API — not against a fixture. The probe's command and its engine are pinned in the
plan at P3, executed by B at P5b with its observed output recorded per row, re-run by V at P6
from the AC list and the plan's commands, and carried into the parity table at P7. A probe
whose engine is absent is listed as unverified and asked for — never skipped, because a probe
skipped for a missing engine proves nothing about the behaviour it stands for. A human who
verifies by hand is a `walkthrough` row, not a probe: the two never borrow each other's rows.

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

Per-run approval checkpoints, each `auto` (roles gate each other; the human sees the digest) or
`human` (the phase pauses for explicit approval). Six gates; one of them is not settable:

| Gate | Pauses… | Default |
|---|---|---|
| `direction` | after P1 — parity upgrade vs rewrite (`rewrite`) vs stop | **human by law** (not settable in config) |
| `spec` | after P2, before the plan is written | **human** (flippable to auto with a dated register entry) |
| `plan` | after P3.5, before build | auto |
| `footprint` | after P5a — accepts the audit MATCH | auto (the audit itself is machine; violations hard-stop regardless) |
| `smoke` | after P5b | auto (FAIL returns to B) |
| `close` | at P7, before Shipped | **human** (flippable only with a dated register entry) |

## Escalations (E1–E7)

Hard stops. Each one pauses the run for a human decision regardless of gate settings; removing
one from the config requires a dated decisions-register entry.

- **E1 — blocking decision with no safe default.** A needed change outside the footprint; a
  built-unit list mismatch; anything where grinding on would be guessing with authority.
- **E2 — FAIL persisting after one fix round.** A review, probe or smoke FAIL that survived one
  fix + re-check round is systemic, not local. An accepted E2 exception is **bounded**: the
  human names the exact scope ("exactly these findings, no re-planning") and the standing rule
  that **new findings are recorded, not absorbed** — they land in the post-ship ledger with a
  disposition, never silently inside the accepted round. A third FAIL on the same gate stops
  the run outright; continuing needs a new human decision, not a fourth round by momentum.
- **E3 — estimate drift >1.5× plan.** The plan no longer describes reality — re-scope rather
  than grind.
- **E4 — unexplained tree state.** Base-commit drift, baseline-census drift, or a non-empty
  status nobody can explain; no build happens on a tree nobody can explain.
- **E5 — change outside the declared footprint.** Hard stop: **revert first, re-audit, then
  escalate.** Never absorbed, never committed.
- **E6 — major-or-blocker deviation.** R may self-accept only minor deviations; anything major
  or blocking goes to the human with the evidence.
- **E7 — parity gap outside the census.** Behaviour found missing or changed that no census row
  covers: the census was incomplete. Fix via the safe-default rule where one exists, add the
  missing row, record the lesson in the register.

Route churn (a role's model route fails to launch) is family MODELS law, not an upgrade
escalation; the substitute is stamped in the affected document.

## Stack policies — the seam that keeps this harness generic

The core above names the **slots** a technology stack must fill, and never the mechanism that
fills them. The mechanism lives in a **stack policy**: `stacks/dotnet.md`, `stacks/java.md`,
each filling the same eight slots — source and build units · carrying mechanisms · built-unit
list · shipped output form · side-car inputs · build and ship commands · smoke launch · upgrade
hazards. The project picks one with `stack.policy:` in `omh.config.yaml`.

Roles read the policy at P0 (baseline census in the policy's units), P1 (the spike builds and
launches with the policy's commands), P2 and P3 (the carrying mechanism per contract row), P5a
(the built-unit list and shipped-output form), and P5b (the smoke launch). Each slot is a place
where a stack-specific answer used to be baked into the core; moving them out is what lets this
harness upgrade a .NET desktop app, a Java desktop app, or a web bundle without the pipeline
changing.

Adding a stack is one file under `stacks/`. The contract is [`stacks/README.md`](stacks/README.md).

## Provenance — the FXPA run this was extracted from

The FXPA desktop upgrade (.NET Framework → .NET 10, run 14 Nov 2026) proved the machinery and
named the gaps. Every run fact below is **Verified** 14 Nov 2026 against the run's close pack
(close note + verify report, held in the FXPA repo). Mapping: its gates G1/G2/G3/G4 →
`spec`-adjacent reviews, `footprint`, `smoke`, `close`; its escalations X1–X4 → E1–E4; X5 → E5;
its deviation gate → E6.

What the precursor run missed, and what this harness adds:

| Lesson (from the run's close pack) | Class | upgrade answer |
|---|---|---|
| "Can't load candle data" post-ship: byte-identical code, broken shipped feature — the shipped output carried none of the data tree the app reads at startup | features live in **inputs** | inputs & contracts rows (census) + carrying entries (footprint) + shipped-contents check (P5a) |
| "Do indicators work?" post-ship: compute probed fine; the UI path silently no-ops — unknown until asked | features live in **runtime wiring** | capability rows with a proof method each; probes run before anything ships (P5b) |
| Dead menu handlers and an unfinished path in the 2008 source, recorded only after investigation | the original's own **incompleteness** | `dead-in-source` disposition — recorded, preserved, never silently resurrected |
| Smoke expected "closed gracefully"; the original shows a modal exit dialog — an unverified parity assumption inside the plan itself | unverified **parity claims** | `observation` rows pin such behaviour with cited source at census time, before the plan is written |

The expensive human interventions in the precursor run were all the human serving as the
parity-verification instrument after ship. The census converts those into pre-ship machine
evidence plus one structured walkthrough session at close.

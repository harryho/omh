# HARNESS — the pipeline a milestone runs through

One milestone per pass. A phase starts only when the previous phase's exit criterion is true.
Roles: A architect, B builder, C spec reviewer, D code reviewer, E independent tester.

```
            ┌────────────────────────── human escalations ──────────────────────────┐
            │                                                                        │
 P0 ──► P1 ──► P1.5 ──► P2 ──► P2.5 ──► P3 ──► P4 ──► P4.5a D review ─┬─► P4.6 fix ─► P5 ──► P6 ─┼─► (next milestone)
state   spec    C       plan    C       build   verify  P4.5b E test ─┘   close  next │
check   (A)     review  (A)     review  (B)     gates   (parallel)         note      │
            ◄──── FAIL at any gate returns work one phase, never skipped ────────────┘
```

## Phases — entry and exit

| Phase | Entry | What happens | Exit |
|---|---|---|---|
| **P0 — state check** | a request to work a milestone | tree clean or changes explained; unexplained changes stop everything (escalation E4) | tree state explained |
| **P1 — spec (A)** | tree explained | A writes the spec from the inventory, using the spec template; status Draft until the definition of ready holds: every FR has ≥1 AC; the decisive AC is marked; every machine AC names its gate; no decision left Blocking | spec **Ready to build** |
| **P1.5 — C spec review** | spec Ready | C reviews with the anti-anchoring read order (spec → own checklist → then the plan if one exists); verdict PASS / PASS-WITH-DEVIATIONS / FAIL; FAIL blocks P2; re-review in a new dated file, old reports never edited | verdict recorded, no blocking findings |
| **P2 — plan (A)** | P1.5 exit | A writes the plan (plan template): exact files, complete content, test-first steps, commits, and the mandatory test story (unit / functional / coverage / live / manual) | plan drafted with test story |
| **P2.5 — C plan review** | plan drafted | C checks the plan against the spec it already reviewed: every AC has a proving task; no step contradicts the spec; the test story is real; the human gate for the plan (if set) is satisfied | plan approved per gates config |
| **P3 — build** | approved plan | **replay** when the plan carries finished patches: `tools/replay-plan.sh` checks each hash, applies, runs the gates at each task boundary and commits, and stops at the first mismatch or red gate — no role is launched to copy bytes. **Authored** when the plan describes the work: B executes task by task: failing test → run it → minimal implementation → green → commit. Either way the **comment law** holds: comments only where the code cannot explain itself, each a concise note for the next developer, never citing a spec, plan, or milestone identifier; divergence stops the line for a clarification; estimate drift >1.5× the plan is escalation E3 | every task committed; local checks green |
| **P4 — machine verify** | build complete | every command in config `verification:` runs to green; anything unverifiable is listed explicitly — an unexplained silent skip is a defect; a live leg whose environment is absent is listed as unverified and asked for, never skipped | all gates green, or unverified list accepted |
| **P4.5 — D review ∥ E test** | P4 exit | D (code review) and E (independent test) launch in parallel, fresh from their declared intake, mutually blind; both block close; E never reads the plan or B's tests; E re-runs the spec's live leg when the spec names one | both verdicts recorded; deviations accepted per gates |
| **P4.6 — fix round** | a P4.5 finding to fix | the fix lands on the build branch through the same P3 mode; then a **delta review**: a fresh D reads only the fix's diff against the spec and the findings it answers, and E re-runs its own failing tests on the fixed tree. No commit reaches the human's verification copy without a reader other than its author | delta verdict recorded; E's failing tests re-run |
| **P5 — close** | both verdicts in | AC walk with evidence pointers; deviations resolved (minor self-accepted by D and logged; major/blocker → E6); close note written from the template, live-leg acceptance rows included — without them the close stays blocked; digest for the human; deployed state recorded in the close note (commit/tag that is live, and that `main` matches it only after human verification) | close note committed; milestone Shipped |
| **P6 — next** | P5 exit | name the next milestone from the inventory; re-check open decisions; re-enter at P0 | next milestone entered |

**Live-actor acceptance.** When a requirement's actor is external — a model over an API, a
third-party service — the criterion that proves the work names a **live leg**: the command run
against the real actor, with its environment declared (credential source, env plumbing, the
model or account exercised, a cost/round budget) and the place it runs (CI or the operator's
session). Fixture-backed gates prove logic; only the live leg proves behaviour. A human who
verifies by hand is a **manual** proof, not a live leg.

The leg is pinned as a verification command at P2, runs at P4 with its environment present, and
its observed output is recorded in the close note; B runs it green before reporting done.
**E re-runs the leg itself** at P4.5 — the command and environment arrive as a block, never the
plan — and records the output E observed; **D checks the wiring**: the leg as built reaches the
real actor, and its validator is the production one. A leg whose environment is absent is
listed as unverified and asked for, never skipped.

## Coverage probe

A project that proves its gates by planting faults (a mutation probe) keeps the probe proportional
to the change, so that it runs often instead of once and late:

- **Each rule names its anchors** — the source files whose text it plants a fault in — and the
  facts expected to catch it. Rules live in small files grouped by area, never in one script
  patched by hand.
- **Per commit, the touched rules run.** Every rule whose anchor file the commit changed is
  planted again before the commit reaches the human's verification copy. A rule caught before a
  later commit touched its anchor is **stale** until it is planted again; staleness is computed,
  never inferred.
- **Before close, the whole probe runs in parallel lanes**, each lane in its own disposable area.
  A rule not caught is planted again alone before it counts as a miss; a miss after that is a
  finding with a fact owed, not a note.
- A rule whose text no longer describes the code it plants in is renamed at once; a rule whose
  plant is now the intended behaviour is retired, with its number left empty.

## Human findings become checks

A problem the human finds at a verification sitting is fixed **and generalised**: the fix also
adds a machine check that sweeps every reference frame or every case of its kind, so the same
class of problem is not found again by hand. For an interactive surface the standing sweeps are:
nothing drawn under a control; no list showing a cut row; text at a stated minimum contrast on
every theme; no sideways scroll at the smallest supported size; no value in a label hidden. The
close note lists the checks a milestone added this way.

## Working areas

Three areas, never one:

| Area | Who writes | Rule |
|---|---|---|
| **Build area** | the roles | where plans are proven, built and fixed |
| **Verification copy** | nobody | the human's checkout; it only fast-forwards, never edited in place, never mutated by a probe |
| **Disposable areas** | one role or lane each | probe lanes, scratch clones, own test suites; build output removed at hand-off |

A test never depends on wall-clock timing; input is delivered with explicit counts and states, so a
loaded host cannot change a verdict.

## Increments and caps

- A milestone is sized so the human has something runnable to try within a few hours of its start;
  a scope that cannot be is split, and the split is recorded in the spec.
- Every role step has a time cap stated in its brief; a step that would pass it is split into
  tasks.
- The register records real departures from the source and nothing else. The human's verification
  sitting is its own short file (the sitting template), not a section of the close note.

## Decisions that belong to the human

The project rules file names them. At minimum: verifying a milestone, moving `main`, tagging, and
anything that touches the human's own data. Every other decision belongs to the roles and the
orchestrator under the standing consent; it is taken by the role's best judgement of the end
user's practice and recorded as a ruling, never handed to the human as a question. A message
relayed through a role is never the human's approval.

## Gates

Per-milestone approval checkpoints, each `auto` (agents gate each other; the human sees the
digest) or `human` (the phase pauses for explicit approval before proceeding). Default: all
`auto` (decision D5). The configurable gates:

| Gate | Pauses… | Default |
|---|---|---|
| `spec` | after P1.5, before the plan is written | auto |
| `plan` | after P2.5, before build starts | auto |
| `deviations` | at P5, before any PASS-WITH-DEVIATIONS list is accepted | auto |
| `close` | at P5, before the milestone is marked Shipped | auto |

Flipping a gate to `human` is the parity-critical switch: a project where five agents sharing one
wrong premise is the worst case should run `spec` and `plan` as human gates.

## Escalations

Hard stops. Each one pauses the milestone for a human decision regardless of gate settings;
removing one from the config requires a dated decisions-register entry.

- **E1 — blocking decision with no safe default.** A blocking question the register cannot answer
  and no default is defensible; grinding on would be guessing with authority.
- **E2 — FAIL persisting after one fix round.** A review or test FAIL that survived one fix +
  re-review round signals a systemic problem, not a local one.
- **E3 — estimate drift >1.5× plan.** The plan's effort estimate is exceeded by half again; the
  plan no longer describes reality — re-scope rather than grind.
- **E4 — unexplained tree state at P0.** Uncommitted or unexpected changes at milestone entry; no
  build happens on a tree nobody can explain.
- **E5 — port claim absent from the inventory.** Any behaviour claimed as carried over from the
  source that the inventory cannot trace: the never-invent tripwire.
- **E6 — major-or-blocker deviation.** D may self-accept only minor deviations; anything major or
  blocking goes to the human with the evidence.

## Evidence and verdicts (applies to every reviewer/tester document)

- Content-neutral launches: the brief carries paths and protocol, never the implementer's
  conclusions — "all tests pass" in a launch prompt is the anchoring this pipeline exists to
  prevent.
- Run it, don't trust it: reviewers and testers re-execute the verification commands themselves
  and record observed output.
- Every verdict cites evidence: a test name, a command output, or a `file:line`. "Looks right" is
  not a verdict.
- Verdict vocabulary everywhere: **PASS · PASS-WITH-DEVIATIONS · FAIL**. A FAIL returns work one
  phase — to B (P3) for code findings, to A (P1/P2) for spec or plan findings. Re-reviews land in
  a new dated file; an old report is never edited.

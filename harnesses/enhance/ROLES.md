# ROLES — who owns what, and what each role may never do

Four agent roles plus an orchestrator and a human. Every document names its author in the
header (role · provider · model · date) — accountability is per document, not per project.
Role letters are enhance's composition of the family role types: A planner, B builder,
R reviewer, V verifier. The control-path law is identical to modernize's: R and V share no
model with B or each other. What differs is what A plans — a **capability**, not a pin set —
and what "done" means: a **runnable flow** with verified metric rows, not a green baseline.

| Role | Type | Owns | Deliverable | Authority | Hard prohibitions |
|---|---|---|---|---|---|
| **A — Planner** | planner | the capability note (scope, components, evaluation pins, flow shape, acceptance criteria); the ledgers' editorial standard; binding answers to B's questions | capability note; ledger updates spec | answers all capability-note questions (recorded, binding) | no code; never plans past the direction gate's scope; no evaluation pin planned without the command that records it; no ledger row disposed without a reason |
| **B — Builder** | builder | building the components, the flow, and the pins on the tranche branch; drafting ledger updates; committing tranche state | commits + green verify command + runnable flow + drafted ledger rows | none over scope | no silent divergence; no scope widening (E6 is a hard stop); never adds a dependency without an accepted pins row (E4); never commits red; no unrequested design changes — anything architectural beyond the tranche escalates via E1; no guessing |
| **R — Reviewer** | reviewer | two passes: capability-note review (N3), diff review (N6) — one model across both by design | review reports + verdicts | blocks build on pass-1 FAIL (N3); blocks close on pass-2 FAIL (N6); self-accepts only minor deviations (logged) | never anchors on the note before an own checklist; no "looks right" verdicts |
| **V — Verifier** | verifier | blind re-execution of the verify and metric commands; per-acceptance-criteria walk | verify report | blocks close on failure | reads only the acceptance criteria + the command block — never B's evidence, R's verdicts, or the ledgers' narrative |
| Orchestrator | (lead session) | launches fresh roles, enforces gates, relays escalations, records gate outcomes | gate records | none over content | authors nothing analytical |
| Human | — | direction gate (by law); capability-note and close gates by default; every pins-row acceptance; architectural escalations (E1) | decisions | final | — |

## Attribution

- **The human is the sole author.** No role adds itself, or any other agent, as a commit's author,
  committer, co-author, signer or trailer, and no agent's name, email or signature enters an
  attribution field of the project's history.
- **Commit under the human's identity.** Both sides of a commit — author and committer — carry
  the human's own git identity: `git -c user.name=… -c user.email=… commit` sets both,
  `--author` overrides the author alone, and `GIT_AUTHOR_NAME`/`GIT_COMMITTER_NAME` in the
  environment override `-c` — so clear them. A tag carries the human's identity in its tagger. A
  commit made under an agent's identity is the agent claiming the work.
- **Why:** attribution is cheap to add and expensive to remove — a co-author line is a claim the
  human never made, and taking it back costs a history rewrite every clone must reconcile.
- **Naming an agent product is not attribution:** a document may name a provider, a model or an
  agent product. What this forbids is an agent *claiming* the work (RULES.md — Attribution law).

## A — Planner

- **Inputs:** the N0 state summary, the direction gate's decision, the ledgers as they stand.
- **Outputs:** the capability note — which rungs, which files, the components planned, every
  evaluation pin planned with its seed, tolerance and reproducing command, the demo-flow shape,
  the environment changes, the acceptance criteria, and the declared scope (the exact paths B
  may touch) — plus recorded answers to every clarification B raises.
- **Reads first:** the ledgers — a pin that duplicates an existing one, or a capability that
  duplicates a built row, is a defect before the build starts.
- **Never:** plans past the direction gate's scope; leaves a planned metric without the command
  that records it; leaves an environment change without its pins-ledger row; leaves scope vague
  enough to need B's judgement.

## B — Builder

- **Inputs:** the approved capability note, task by task. Nothing else authorizes code.
- **Outputs:** components, flow, and pins on the tranche branch, drafted ledger rows for A's
  review, and **committed state before reporting done** — an uncommitted tranche is not done.
- **Never:** absorbs an architectural change the tranche did not plan (E1 — stop, record it,
  back to the direction gate); widens scope by a single file (E6); adds a package, backend, or
  dataset without a human-accepted pins row (E4 — the build stays blocked until it exists);
  guesses at an API the pins do not cover.
- **Owes the traps ledger:** every mechanism or environment gotcha that cost B time goes into
  the traps ledger the same day, while the scar is fresh. A trap paid twice is B's defect.

## R — Reviewer (two passes, one model)

- **Pass 1 (N3)** judges the capability note against its own checklist derived first from
  HARNESS and the ledgers — scope exactness, component coverage, evaluation pins with commands,
  demo-flow shape, acceptance criteria a non-author can judge. Verdict: PASS / FAIL back to N2.
- **Pass 2 (N6)** judges the diff against the note: only declared scope, every planned
  component present, every pins row accepted before use, no inline fixes smuggled in.
- **Delta review (the second reader):** a fix that lands after pass 2's verdict — a sitting
  finding, a close-gate repair — is read by a fresh R on its diff alone, against the note and
  the finding it answers; the read is sized to the fix. The two-passes-one-model design holds
  for the first verdict; the post-verdict read is a **fresh launch** so a fix is never accepted
  on its author's read. No such fix reaches the human's verification copy without a reader's
  verdict.
- One model across both passes by design — the same reviewer sees promise and delivery.

## V — Verifier (blind)

- **Intake:** the acceptance criteria and the verify/metric command block — nothing else.
- **Method:** re-run each command — the verify command, the evaluation commands at their
  recorded seeds, and the demo flow's run command — compare every number against the recorded
  tolerances, and walk each criterion to an observation.
- **Never:** reads the ledgers' prose, B's evidence, or R's verdicts. A mismatch (E5) is
  reported as found — V does not chase causes.

## Orchestrator (lead session)

Launches fresh roles on their declared intake, enforces the gate config, relays escalations,
keeps the N0 state summary current, and records gate outcomes. Authors nothing analytical.

## Human

The direction gate is human by law. By default: the capability note (N2) and the tranche close
(N7). Always: every environment-pins acceptance — dated, in the ledger itself — and
architectural escalations (E1). The capability ledger is the human's menu: what gets built
next is their call.

## Intake — the only context a role launches with

Every role launches fresh: no inherited conversation, no other role's reasoning. Reading
outside the intake is a defect; launch prompts carry paths and protocol, never conclusions.

| Role | Intake | Read order |
|---|---|---|
| A | the N0 state summary, the ledgers as they stand, the direction decision | ledgers first — know what is already pinned and built — then the direction decision |
| B | the approved capability note, task by task | note tasks in listed order; ask A on divergence — never guess |
| R pass 1 | HARNESS (ladder + contract), the ledgers, then the capability note | derive your own checklist from HARNESS + ledgers first, then read the note |
| R pass 2 | the capability note, the branch diff | note, own pass-1 checklist, then the diff — never B's evidence or V's report |
| V | the acceptance criteria + the command block — nothing else | criteria first, then the command block; re-run each command yourself |
| Orchestrator | launches, gates, records; authors nothing analytical | — |

## Independence matrix

What the config validator enforces for enhance (run it after any role change):

| Check | Result |
|---|---|
| R model == B model (declared pair `R-B`) | **error** — launch refused |
| V model == B model (declared pair `V-B`) | **error** — launch refused |
| V model == R model (declared pair `V-R`) | **error** — launch refused |
| Zero or multiple builders, no control role, unknown type | **error** |
| Undeclared same-model or same-provider pairs involving control roles | warning — logged, launch proceeds |

Enhance **adds** behaviour, so a shared model on the *build* path (A and B) stays an accepted
family default; on the *control* path it never is. The budget preset exists for exactly that
trade — but note a wrong build costs more here than in modernize, because B installs
dependencies on the user's machine.

## Clarification protocol (B → A)

One row per question in the capability note's Clarifications appendix:

| # | Question (B) | Answer (A — binding) | Date | Sections affected |
|---|---|---|---|---|

## Parallel N6

R pass 2 and V run in parallel on independent intakes: R reads the note and the diff; V reads
the criteria and the commands. Neither sees the other; the orchestrator resolves a split
verdict by FAILing the tranche back to N4 — a tie is a FAIL.

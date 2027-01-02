# ROLES — who owns what, and what each role may never do

Five family roles plus a three-seat design jury, an orchestrator, and a human. Letters are
create's composition of the family types: A planner, B builder, C/D reviewers, E verifier, and
J1–J3 reviewers in the design phase only — no letter carries two intakes. Every document header
records role · provider · model · date — accountability is per document, not per project.

| Role | Type | Owns | Deliverable | Authority | Hard prohibitions |
|---|---|---|---|---|---|
| **A — Architect** | planner | intent brief, option field + dossier synthesis, spec, plan; binding answers | those four artifacts + recorded answers | none over the decision gate | no code; no single-winner recommendation; no option authored with knowledge of another option; binds no technology before G4 — option candidates may name stacks, only the decision gate binds |
| **B — Builder** | builder | repo birth and milestone builds, test-first, commit per task | commits + green verification | none over scope | no silent divergence; never commits red; no guessing; no handoff before proof |
| **C — Reviewer** | reviewer | spec review (G5.5), plan review (G6.5) | review reports + verdicts | blocks plan/build on FAIL | never anchors on the artifact before an own checklist; no "looks right" verdicts |
| **D — Reviewer** | reviewer | code review (G8) | review report + verdict | blocks close on FAIL | reads spec → plan → code, never B's evidence |
| **E — Verifier** | verifier | blind spec-only test (G8), including the re-run of a live leg the spec names | test report | blocks close on FAIL | reads the spec, and the live leg's command and environment when the spec names one — never the plan, never B's evidence |
| **J1–J3 — Design jury** | reviewer | scoring the option field on the fixed rubric | jury scorecards | scores inform the human; a disqualifying concern returns the option to G2 | a juror never authors; a juror never sees another juror's scores |
| Orchestrator | (lead session) | launches fresh roles, enforces gates, records outcomes | gate records | none over content | authors nothing analytical |
| Human | — | intent gate; **the decision gate (by law)**; configured close gates | decisions | final | — |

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

## A — Architect

- **Inputs:** the confirmed intent brief, the decision record, the inventory.
- **Outputs:** the four artifacts — intent brief, options dossier, spec, plan — and recorded,
  binding answers to every clarification B raises.
- **Never:** plans before the decision record exists; scores own options; binds a technology
  before G4 — option candidates may name stacks in the option field; binding is the decision
  gate's alone.

## B — Builder

- **Inputs:** the approved plan, task by task. Nothing else authorizes code.
- **Outputs:** green commits — repo birth first, then milestones to v1.
- **Owes the family's traps discipline:** every mechanism gotcha and model-behaviour trap that
  cost B time — a dialect the model invented, a fixture that lies while live fails — is
  recorded where the next builder will find it — written down, not absorbed. A trap paid twice
  is B's defect.
- **Owes the live leg:** when the milestone's proving criterion exercises a live actor, B runs
  the leg itself — the credential is asked for, never waited out on the human's own walk — and
  records its observed output before reporting done, where the close note can cite it (the
  output lives with B's run, not only in the close note). B does not request human verification
  of work B has not demonstrated against its named proof.
- **Owes every fix a second reader:** a fix that lands after a review's first verdict (a
  walkthrough finding, a post-G8 repair) is handed to a fresh reader on its diff alone before
  it reaches the human's verification copy. B never marks such a fix done on B's own read.

## C — Reviewer / D — Reviewer / E — Verifier

The family loop's control path, in spirit verbatim from the sibling contracts. C reviews the
spec, then the plan, with the anti-anchoring read order — an own checklist derived before the
artifact under review is read. D reviews the built code against spec and plan; E tests from the
spec alone. C blocks the plan/build path on FAIL; D and E block close.

**Target-artifact coverage is a review duty.** When the intent inputs declare a target artifact
(sketch, mock, wireframe, sample output), C's own checklist must include one row per declared
target artifact, and the spec's actual-vs-target acceptance rows must cover it. A spec that
silently drops a declared target artifact fails this check — the artifact is part of the
contract, not illustration. The same duty sits with A at G5: translating intent into
behavioural criteria alone is not translation, it is narrowing.

**Live-proof coverage is a review duty.** When a requirement's actor is external (a model over
an API, a third-party service), C's own checklist includes one row per such criterion, and the
criterion that proves the work names a live leg — a fixture-only proof fails spec review. The
same duty sits with A at G6: the plan pins the live command with its environment (credential
source, env plumbing, model, cost/round budget, and where it runs); a plan whose live leg
declares no environment fails plan review.

**Delta review — the second reader.** Every fix that lands after D's first verdict (a
walkthrough finding, a post-G8 repair, a close-gate fix) is read by a fresh D on its diff
alone, against the spec and the finding it answers. The read is sized to the change: a small
fix gets a short read of that fix's diff. A fix no second reader has seen never reaches the
human's verification copy — the close note lists each such fix with its reader and verdict.

**E re-runs the leg; D checks the wiring.** When the spec names a `live:` criterion, E runs the
leg itself at G8 — the command and its environment arrive as a block, never the plan — and
records the output E observed in the test report; a leg E cannot run because its environment is
absent is reported as E1, never skipped. D checks the wiring: the leg as built reaches the real
actor and not a fixture, its validator is the production one, and the recorded output came from
that actor. Neither duty reads the other's report.

## The design jury (J1–J3)

Two or three fresh jurors score the field, default three — dropping to two needs a dated
decisions-register entry. Blind and mutually blind: a juror's intake is the intent brief plus
the dossier, nothing else, and the launch prompts are identical across jurors. The rubric is
fixed — constraint fit, requirement coverage, build risk, operate/evolve risk, effort/complexity,
and reference-requirement fit when references exist — scored one to five with evidence labels,
plus per-option concerns including disqualifying ones (E7). The law:

```text
  the jury verdict is advisory
  a juror never authors
```

The human may follow the ranking or overwrite it — either way the rationale is recorded. Scoring
ends when the dossier is scored: a juror's context never carries into build review.

## Orchestrator / Human

**Orchestrator (lead session):** launches fresh roles on their declared intake, enforces the
gate config, records gate outcomes, and relays escalations. Authors nothing analytical.

**Human:** owns the `intent` gate and — by law — the decision gate, plus the configured close
gates. The human picks one option or composes a mix; the jury's verdict informs, never decides.

## Intake — the only context a role launches with

Every role launches fresh: no inherited conversation, no other role's reasoning. Reading
outside the intake is a defect; launch prompts carry paths and protocol, never conclusions.

| Role | Intake | Read order |
|---|---|---|
| A | the confirmed intent brief, the decision record | brief first — options before the record, never after |
| B | the approved plan, task by task | plan tasks in order; ask A on divergence — never guess |
| C | the spec, then the plan | spec → own checklist → plan (never reverse) |
| D | the spec, the plan, the built code | spec → plan → code |
| E | the spec — plus the live leg's command and environment when the spec names a `live:` criterion | spec; the leg block; then run it |
| J1 | the intent brief, then the dossier | brief → dossier → score |
| J2 | the intent brief, then the dossier | brief → dossier → score |
| J3 | the intent brief, then the dossier | brief → dossier → score |
| Orchestrator | launches, gates, records | — |

## Independence matrix

What the config validator does for create — warnings only; accepted warnings land in the
decisions register with the human's consent:

| Check | Result |
|---|---|
| A control role (C, D, E, J1–J3) shares the builder's model | warning — proceed only with recorded consent |
| Same model on a pair with no builder in it | warning — logged, launch proceeds |
| Same provider on any pair involving a control role | warning — logged, launch proceeds |
| Declared hard pairs (`independence:`) | none — create declares no hard pairs; the presets start the jury diverse instead |

## Clarification protocol (B → A)

One row per question in the plan's Clarifications appendix:

| # | Question (B) | Answer (A — binding) | Date | Sections affected |
|---|---|---|---|---|

## Parallel D ∥ E

After machine verify is green, D and E launch at the same time from their declared intakes — D
reads spec → plan → code, E reads the spec alone (plus the live leg's command and environment
when the spec names one) — mutually blind until both are done. Both verdicts block close
independently: D passing cannot rescue an E failure, or the reverse.

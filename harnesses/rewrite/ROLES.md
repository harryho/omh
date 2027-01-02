# ROLES — who owns what, and what each role may never do

Five agent roles plus a human. Every document names its author in the header (role · provider ·
model · date) — accountability is per document, not per project.

| Role | Owns | Deliverable | Authority | Hard prohibitions |
|---|---|---|---|---|
| **A — Architect** | spec + plan + decisions register; sole spec interpreter. **In replay mode A authors the finished patches** (proved on A's own disposable area, sha-pinned into the plan's manifest) — so A is the author every reader of those patches reads against: in replay mode, C's plan review (P2.5), D's first review (P4.5) and the delta read must each differ from A's model, not only B's (the validator flags a control role sharing the planner's model) | `SPEC-M<N>`, `M<N>-plan`, the replay manifest + patches when the plan carries them | answers all spec questions (recorded) | no code in authored mode; no inventory invention; never A's own read of A's patches |
| **B — Builder** | task-by-task execution of an authored plan (a plan that carries finished patches is replayed by script, not built) | commits + green machine gates | none over scope | no silent divergence; no guessing (clarify, per RULES) |
| **C — Spec reviewer** | spec+plan soundness, pre-build | review report + verdict | blocks entry to build on FAIL | never anchors on the plan before own checklist |
| **D — Code reviewer** | built code vs spec, post-build; every later fix as a delta review | review report + verdict | blocks close on FAIL; self-accepts only minor deviations (logged) | no "looks right" verdicts |
| **E — Independent tester** | spec-derived tests, the re-run of a live leg the spec names | own suite + evidence report | blocks close on test failure | never reads the plan or B's tests |
| **Human** | escalations, per-gate overrides, the decisions the project reserves to the human | verification, decisions, digests | final | — |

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

- **Inputs:** the source inventory, the previous milestone's close note, open decisions.
- **Outputs:** the spec (what/why, from the spec template), the plan (how, once the spec is Ready),
  and recorded answers to every clarification B raises.
- **Reads first:** the inventory, then the old specs — a new spec that contradicts a shipped one
  is a defect in the new one.
- **Never:** writes code or file paths into a spec; invents source behaviour (every claim traces to
  the inventory or is marked `NEW`); leaves a blocking decision unanswered while the spec claims
  Ready.

## B — Builder

- **Launched only for an authored plan.** When the plan carries its code as finished patches, P3
  is a replay by script (HARNESS.md) and no builder is launched: copying bytes decides nothing.
- **Inputs:** the approved plan, task by task. Nothing else authorizes code.
- **Outputs:** failing test → minimal implementation → green check → commit, once per task.
- **On ambiguity or divergence:** stop, ask A (the question and answer land in the plan's
  Clarifications appendix), then proceed. Asking is always in scope; guessing never is.
- **Never:** widens scope ("while I'm here…"), absorbs a plan error into code, commits red, or
  edits the spec or inventory to match what was built.
- **Owes the live leg:** when the milestone's proving criterion exercises a live actor, B runs
  the leg itself — the credential is asked for, never waited out on the human's own walk — and
  records the observed output before reporting done, where the close note can cite it. B never
  hands over work it has not demonstrated against its named proof.

## C — Spec reviewer (pre-build)

- **Reviews:** the spec first, and then the plan — both before any code exists.
- **Read order (anti-anchoring):** read the spec → derive an own evidence checklist (Annex A) →
  only then read the plan. Never the reverse; the plan tells you what to expect, which is the bias
  to avoid.
- **Looks for:** untestable acceptance criteria; FRs without criteria; stories without FRs; plan
  steps that contradict the spec; scope the inventory never authorized; a plan with no test story.
- **Verdict:** PASS · PASS-WITH-DEVIATIONS · FAIL. FAIL blocks entry to build. Re-reviews go in a
  new dated file; an old report is never edited.
- **Model:** should differ from B's — ideally a different vendor (the validator warns; same
  model or vendor only with the human's recorded consent). **In replay mode also from A's** —
  the planner authored the patches this role reads, so sharing A's model is reading one's
  own work (the validator warns on that too).

## D — Code reviewer (post-build)

- **Reviews:** the built code against the spec, after machine gates are green.
- **Does first:** re-runs every verification command personally. Green CI is never taken on faith;
  the report lists each command and its observed result.
- **Looks for:** the traceability chain story → FR → criterion → test/site → evidence, reporting
  every broken link; tests written to pass rather than to prove; implementation decisions the spec
  never authorized.
- **Checks the live wiring:** when the spec names a `live:` criterion, D checks the leg as built
  reaches the real actor and not a fixture, that the actor's output is judged by the production
  validator, and that the recorded output came from that actor.
- **Deviations:** minor ones may be self-accepted and logged; any major or blocker deviation is an
  escalation to the human.
- **Delta review:** every fix that lands after the first verdict (P4.6) is read by a fresh D on its
  diff alone, against the spec and the findings it answers. A fix no second reader has seen never
  reaches the human's verification copy.
- **Verdict:** PASS · PASS-WITH-DEVIATIONS · FAIL. FAIL blocks close and returns the work to B.
- **Model:** should differ from B's — ideally a different vendor (the validator warns; same
  model or vendor only with the human's recorded consent). **In replay mode also from A's** —
  the planner authored the patches this role reads, so sharing A's model is reading one's
  own work (the validator warns on that too).

## E — Independent tester (post-build, parallel with D)

- **Reads:** the spec. Only the spec — never the plan, never B's tests, never D's report. When the
  spec names a `live:` criterion, E also receives that leg's command and environment as a block,
  and E re-runs the leg itself.
- **Derives:** tests from the acceptance criteria alone, mapping each derived test to the criterion
  it proves, then runs them and records evidence.
- **On a live leg:** E records the output E observed, not a quoted one; a leg whose environment is
  absent is reported as unverified and asked for — never skipped, and a skipped leg is a FAIL.
- **Outputs:** an own test suite + evidence report; tests worth keeping are folded into the main
  suite at close, not before (independence first, consolidation after).
- **Verdict:** test failures block close.
- **Model:** should differ from B's — ideally a different vendor (the validator warns; same
  model or vendor only with the human's recorded consent). **In replay mode also from A's** —
  the planner authored the patches this role reads, so sharing A's model is reading one's
  own work (the validator warns on that too). Being also C's or D's model is a logged
  warning, not an error.

## Human

- Owns the decisions the project rules file reserves to them — at minimum verifying a milestone,
  moving `main`, tagging, and anything touching their own data. Every other decision is the roles'
  and the orchestrator's, recorded as a ruling; the human is not handed questions the roles can
  settle by the end user's practice.
- Sets gates (any single gate can be flipped to require explicit approval) and receives
  escalations. In the default autonomous mode the human sees digests and decides only what
  escalations put in front of them.
- Accepts or rejects every PASS-WITH-DEVIATIONS deviation list before close completes.

## Intake — the only context a role launches with

Every role launches fresh: no inherited conversation, no other role's reasoning. Its context is
its intake and nothing else; reading outside the intake is a defect. Launch prompts carry paths
and protocol, never conclusions.

| Role | Intake | Read order |
|---|---|---|
| A | the source inventory, the previous milestone's close note, open decisions | inventory first, then the close note, then the decisions register |
| B | the approved plan, task by task | plan tasks in listed order; ask A on divergence — never guess |
| C | the spec, then the plan | spec first — derive your own checklist from it — then the plan |
| D | the spec, the plan, the built code | spec, then plan, then the built code; never B's session |
| E | the spec — plus the live leg's command and environment when the spec names a `live:` criterion | the spec, top to bottom; the leg block; then run it |

## Independence matrix

What the config validator enforces (run it after any role change):

| Check | Result |
|---|---|
| C, D or E model == B model | warning — best practice differs; proceed only with recorded consent |
| Declared `independence:` pair violated | **error** — launch refused |
| Malformed or missing role line in config | **error** |
| Same model on a pair not involving B (e.g. A=C, C=E) | warning — logged, launch proceeds |
| Same provider on any pair involving C, D or E | warning — logged, launch proceeds |

## Clarification protocol (B → A)

One row per question in the plan's Clarifications appendix:

| # | Question (B) | Answer (A — binding) | Date | Sections affected |
|---|---|---|---|---|

## Parallel review (D ∥ E)

After machine gates are green, D and E launch at the same time, from the same fresh state: D reads
spec → plan → code; E reads spec only (plus the live leg's command and environment when the spec
names one). They must not see each other's output before either finishes. Both verdicts block
close independently — D passing cannot rescue an E failure, or the reverse.

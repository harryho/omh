# RULES — binding rules for every omh project

One page. If a rule here conflicts with a project's own rules file, the project file wins for
that project — after being recorded in the decisions register, never silently.

## Two-layer law

- **Spec** = what and why. **No file paths, no code** — a decision-encoding type or state-machine
  shape is the only exception, trimmed to the decision-rich part. Stable: a refactor must not
  invalidate it.
- **Plan** = how. Exact files, complete content, test-first steps, commits. Allowed to churn.
- Never write implementation detail into a spec; never write business narrative into a plan.
- A spec layer that cannot be judged by a non-developer, or a plan layer a builder must guess
  from, is a defect in that layer.

## Source contract and the never-invent rule

- The **source inventory** is the scope contract: one row per source capability, each with a
  disposition — `port / NEW / drop / defer` — and a reason. A row without a reason is incomplete.
- **Never invent parity.** Any behaviour claimed to exist in the source must trace to the
  inventory or the source itself. If it is not there, it is `NEW` and must say so.
- Changing scope means editing the inventory, not silently drifting. The inventory is updated at
  close with what actually happened.
- A rewrite with no legacy source (greenfield) still has an inventory — of intended capabilities —
  so the same audit trail exists from day one.

## Evidence labelling

- Every non-obvious claim is labelled **Verified** (date + source: inventory row, source repo
  path, external doc, spike result) or **Inferred** (what it is inferred from).
- A spike settles it; a guess does not. "Probably fine" is Inferred at best.
- Reviewers and testers cite evidence for every verdict: a test name, a command output, or a
  `file:line`. "Looks right" is not a verdict.
- Fixtures prove logic; a **live actor** — a model over an API, a third-party service — proves
  behaviour. A milestone whose proving acceptance criterion is exercised only against fixtures
  is not green: a gate fed only fixtures is not evidence that the live actor works. Where a
  harness runs a **live leg**, that leg is a gate like any other: pinned with its environment at
  planning, re-run by the control path, and its observed output recorded at close. A human who
  verifies by hand is a **manual** proof, not a live leg — the two never borrow each other's
  rows.

## Commits and history

- Commit per task. Conventional messages scoped to the milestone (`feat(m1): …`, `docs(m0): …`).
- One branch until a remote exists. Commits are the record of what happened and when.
- Never commit red: a task's checks pass before its commit lands.
- **Once a remote exists, work happens on a branch.** `main` is the verified, deployable state —
  it advances only through the close gate plus the human's verification of the rendered result.
  An unverified migration or rewrite never lands on `main` directly, even when its tests are green.
- **Whole-branch review gates every merge to `main`** (the CRT-1 practice, codified): the merged
  diff is reviewed as a whole — layout, rendering, and behaviour included — before `main` moves.
- **The deployed state is pinned by a `live` tag that only the human's approval moves.** A push to
  `main` is not a deployment. Deployment is a human-gated act: it deploys the tagged state, and the
  tag advances to the newly deployed commit only after the human accepts the result.

## Attribution law

- **No agent ever claims authorship.** A commit's author and committer are the human who owns the
  work, committed under the human's own git identity. The agent that produced the change is never
  added as a co-author, signer or trailer, and no agent's name, email or signature enters an
  attribution field — the author, committer, tagger or signer identity, an attribution trailer, or
  a signature footer.
- **The reason is reversibility.** Attribution is cheap to add and expensive to remove: a
  co-author line is a claim the human never made, and taking it back costs a history rewrite that
  every clone has to reconcile. The human stays the only name in the history — and an attribution
  that has landed is taken out by that rewrite, not explained away.
- **Naming an agent product is not attribution.** A document may name a provider, a model or an
  agent product — the family's own model tables and adapters do — and the process records that
  stamp role · provider · model · date belong beside the product, not in its history. What this
  law forbids is an agent *claiming* the work.
- `tools/check-attribution.sh` enforces the law over the history, and stops rather than reports
  green when it cannot read the history it was asked to read. Its agent list is a known list, not
  a complete one — an agent product absent from it is not detected; a GPG-signed commit is only
  detectable where the key is; commits unreachable from any ref are not walked. The family gate
  runs it; a project running omh can run it on demand, with `--since` the commit at which it
  adopted the law.

## Process records

- Specs, plans, reviews, notes, project tools and the harness config are versioned — in a private
  repository of their own beside the product when the product's history must stay free of them.
  A process record with no history and no rollback is a defect, the same as untracked code.
- The product repository's history carries the product only; the process repository's history
  carries the process only. Neither is rewritten to hide the other.

## Clarifications law

- The executing role asks the authoring role when a plan step is ambiguous or reality diverges
  from the plan. (Each harness names its roles; rewrite's are B asks A.)
- The authoring role answers; the answer is **binding** and is recorded in the plan's
  Clarifications appendix: question, answer, date, sections affected.
- Asking is always in scope. Guessing is never in scope. An executor who guesses where a
  question was owed has taken authority the role does not grant.
- Reality diverging from the plan is normal; the divergence is recorded, not absorbed.

## Second-reader law

- **No commit reaches the human's verification copy without a reader other than its author.**
  A review runs once per change, sized to the change: a small change gets a short read of that
  change's diff alone; a milestone gets the full review its harness names.
- **Every fix that lands after a review's first verdict is read on its diff alone** — by a fresh
  reader, against the spec and the finding it answers. An unreviewed fix is an unshipped fix.
- The reader is a control role under the independence law: a different model from the author's,
  ideally a different vendor; a shared model is a warning needing the human's recorded consent.
- **Small changes:** the human may waive the fresh read for a change they judge small (a fixture,
  a wording fix, a comment); the waiver is recorded with the commit. Risky changes — scripts that
  gate work, law files, anything that reaches a project — always carry a reader.

## Coverage follows the change

- A project's checks name what they cover: a test, rule or probe names the source files it
  anchors to. Per commit, the checks whose anchors the commit touched run before it reaches the
  verification copy; before a close, the whole set runs. A check whose anchor changed after it
  last ran is **stale** until it runs again — staleness is computed, never inferred.
- Rules live in small files grouped by feature area, never in one script patched by hand.
- **A problem the human finds is fixed and generalised:** the fix also adds a machine check that
  sweeps every case of its kind, so the class is not found by hand a second time. The close
  note lists the checks a milestone added this way.

## Working areas and time

- Three areas, never one: the **build area** (the roles work here), the **verification copy**
  (the human's checkout; it only fast-forwards, is never edited in place, never mutated by a
  probe), and **disposable areas** (clones, lanes, test suites; build output removed at
  hand-off). One directory reached two ways is one area too many.
- A test never depends on wall-clock timing: input is delivered with explicit counts and states,
  so a loaded host cannot change a verdict.
- A milestone is sized so the human has something runnable within a few hours of its start; a
  scope that cannot be is split, and the split is recorded. Every role step has a time cap
  stated in its brief; a step that would pass it is split into tasks.

## Independence law

- Every harness declares exactly one **builder** role. **Best practice:** every **control role**
  (the reviewer and verifier types) runs a **different model** from the builder's — ideally a
  different vendor. The validator flags a shared control/builder model as a warning; it is a
  recommendation, not a prohibition. Role letters are harness-owned — the family law binds the
  types, not the letters.
- A harness or project that needs hard pairs declares them in its config `independence:` line;
  declared pairs stay validator errors.
- Same-model or same-provider pairs anywhere on the review/test path are flagged warnings. A
  project proceeds on a warning only with the human's recorded consent — who accepted it, and
  when — in the decisions register.
- Every produced document header records the role, provider and model that wrote it.
- **The binding is checked at launch.** Whatever starts a role reads its `{ provider, model }`
  from the config and records the identity that actually answered. When they differ, the launch
  stops and reports; it never substitutes silently. The same holds when the engine is a tool or a
  person: the config names it, and the record shows who did the work.

## Intake law

- Every role launches with a **fresh context** seeded only by its harness-declared **intake** —
  the per-role list of documents and read order in that harness's role contracts — plus a
  launch prompt that carries paths and protocol, never conclusions.
- No role inherits another role's conversation; the authoring and building roles get fresh
  launches like every other role. A role reading outside its intake is a defect.
- A coordinating session launches roles, enforces gates and assembles records — it authors
  nothing analytical.

## Changing a decision

- The decisions register (spec §5) is the contract. Decisions are answered **in place** — strike
  through the question, record the answer and the date — so the reasoning survives.
- Never pick a different default silently. If a decision's answer no longer holds, open a new row,
  don't overwrite history.

# INIT — adopting upgrade in a target repository

Run this procedure from the target repo's root. Any capable agent with file + shell access can
execute it. Ask one question at a time; record every answer.

**Hard rule:** never proceed past step 6 while the validator reports an error, or while any
role's model is unconfirmed. Warnings may proceed — but each accepted warning is written into
the init log with who accepted it.

## 1. Project name

Ask: "What is this project called?" → `<name>`; used in `omh.config.yaml` and doc headers.

## 2. Target and stacks

Ask: "What is being upgraded, from what to what?" → the app/system name, current stack, target
LTS/runtime; free text, e.g. "Electron 28 desktop app (Node 20)" → "Electron 33 (Node 22)".

Then the **platform matrix** — asking now is cheaper than a scope exception in week two:
"What OSes must the result run on, which one is the shipping platform, and which one carries
the machine evidence (probes, gates)?" Record all three; the design restates them, and
building on a non-backbone platform waits for its toolchain preflight (pinned versions, PATH
traps, human-authorised installs).
Goes to config `stack.from` / `stack.to`.

Then: "Which stack policy applies?" → the technology family the project is built on. Shipped
policies are listed in `stacks/README.md` (`dotnet`, `java`); a project may point at its own
policy document instead. Goes to config `stack.policy`.

The policy is what tells the roles how this stack carries inputs, what its built units are, how
it ships, and what breaks when it is upgraded — so it is settled up front, not improvised
mid-run.

Ask also: "Do the app's tests or probes need a live external engine (database, statistics
runtime, broker, interpreter)?" If yes, note the engine and its library-path mechanism now —
the plan's verification section will need the convention that keeps the plain build
engine-free while CI still runs the full suite.

And: "Does the tree vendor any third-party **source** (not jars)?" If yes, each tree needs a
license answer before the census is approved — vendoring source is redistribution, and the
license file must travel with it.

## 3. Source contract + inventory location

Ask: "Where does the original live?" → the original repo path + base commit. This is the census
source: role A traces every capability and input row to it. The original stays untouched; the
upgrade happens in a clone (step 4).

## 4. Work location

Ask three things, record all: (a) where the clone lives; (b) the upgrade branch name (one
branch, one upgrade); (c) confirmation that the original repo is read-only for this run.

## 5. Roles — preset, then overrides

Show the preset table from MODELS.md plus the alternate pool. Ask: "Which preset —
max-diversity (parity-critical), balanced (solo, fast), budget (batch, cost-bound)?"

Then loop: "Override any role?" — for each yes: role letter + `{provider, model}` pair (bare
model names are not accepted; MODELS.md explains why). upgrade's letters are A planner /
B builder / R reviewer / V verifier, already typed in the config template. After **every**
change run:

```bash
bash omh/tools/validate-config.sh omh.config.yaml
```

An `ERROR:` line blocks: fix the pair or pick a different role before continuing. A `WARNING:`
line proceeds only if the human explicitly accepts it — record who and why in the init log.

## 6. Confirm the model for every role

Print the current roles table — role letter, pair, model — and ask the human to confirm each
row out loud. No config write, no scaffold, no further step until every row is confirmed.
Record each confirmation (role, pair, who confirmed, date) in the init log.

**Same-model or same-vendor consent.** Declared pairs (`R-B, V-B, V-R`) cannot be accepted
away — the validator refuses them. If any warning names a shared model or provider on the
control path, ask it explicitly: "`<pair>` shares `<model/provider>` — the recommendation is a
different model, ideally a different vendor. Accept and record, or change the pair?" Only an
explicit acceptance proceeds; record it in the init log (pair, who accepted, date).

## 7. Gates

`direction` is human by law — not settable. Ask: "Which of the remaining gates pause for you?"
Defaults: `spec: human`, `close: human`, `plan/footprint/smoke: auto`. Flip any settable gate;
record each flip with a dated decisions-register entry.

## 8. Verification commands

Ask: "Which commands must be green before anything ships?" → a list, or "defer to the plan".
Note out loud: the parity census adds one probe command per `probe` capability row at plan
time — those land in the same `verification:` block. If the census is not written yet, defer
to the plan and say so.

## 9. Scaffold

Create in the target repo:

- `notes/` — with `notes/parity-census.md` from `templates/TEMPLATE-parity-census.md`
  (populate = role A's P2 job if deferred — but say which), plus `notes/records/` empty.
- `notes/design.md` and `notes/plan.md` — from their templates, headers filled.
- `omh.config.yaml` — from `templates/omh.config.yaml`, every answer filled in.
- The project rules file — from `templates/TEMPLATE-project-rules.md`, named per the target
  repo's convention (`AGENTS.md`, `GEMINI.md`, …).
- Vendored playbook at `omh/` — **flat, no family nesting**. Copy from this harness directory:
  `HARNESS.md`, `ROLES.md`, `MODELS.md`, `templates/`, `init/`, `adapters/`; plus from the
  family root: `RULES.md`, `tools/validate-config.sh`, `tools/replay-plan.sh`,
  `tools/check-attribution.sh` (with `tools/fixtures/`), `skill/SKILL.md`;
  and write `omh/VERSION` with this harness's version stamp verbatim. The maintainer-side checks
  are not vendored — the validator is the project's gate. The vendored copy is what the project
  runs on — it must not reference files outside the repo.
- The project's own gates run `bash omh/tools/check-attribution.sh` — it is what stops the day an
  agent claims a commit. On a history that already carries one, scope it to the adoption point:
  `bash omh/tools/check-attribution.sh --since <adoption-sha>`.
- **Vendoring mode** — ask: "Should the vendored playbook be committed or ignored?"
  → `vendoring: ignore` (default) or `vendoring: commit` in `omh.config.yaml`. Record the
  harness version in `harness_version:` in the same file — it is the **committed** pin, and it
  must equal the contents of `omh/VERSION`.
  - **`ignore`** → write `/omh/` into the target repo's `.gitignore` (create the file if absent),
    and add a hard rule to the project rules file: *"The omh playbook is not in git — vendor
    `omh/` at the pinned `harness_version` before the first phase of a milestone."* A fresh
    clone cannot run the loop until it is vendored.
  - **`commit`** → vendor as usual and commit `omh/`; a fresh clone then works immediately and
    the project's history records which process version ran.
  Either way the vendored copy records its source — the omh repo, the harness id, and the
  version — so the exact copy can be restored.
## 10. Init log + hand off

Write `notes/omh-init-log.md`: every question, answer, role-model confirmation, validator
result, accepted warning, gate flips — with dates. Then print the config summary (roles table,
gates, verification list) and the next action:

**Run role A on the spike and design of record — `HARNESS.md` P1–P2 (spike → direction →
design + parity census).**

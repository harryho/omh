# INIT — adopting create for a new project

Run this procedure with the human who wants the project born. Any capable agent with file +
shell access can execute it. Ask one question at a time; record every answer — the answers
become the init log (scaffolded at step 7), the provenance of the whole genesis.

**Hard rule:** never proceed past the roles steps (5–6) while the validator reports an error,
or while any role's model is unconfirmed. Warnings may proceed — but each accepted warning is
written into the init log with who accepted it.

## 1. Project name + one-line intent

Ask: "What is the project called?" → `<name>`; used in `omh.config.yaml` and doc headers.
Ask: "What is it for, in one line?" → the seed of the intent brief. Init records the seed;
the brief itself is authored in G1 by role A — init never drafts it.

## 2. Target tree state

Create starts from an empty target directory. Walk the target tree with the human: if it is
empty, record `empty` and move on. If it is not, every existing file and directory must be
accounted for — what it is, why it is there, what happens to it — before genesis starts.
An unexplained tree stops everything (E4): nothing is ever created over a tree nobody can
explain. Record the outcome (`empty`, or the accounting list as given).

## 3. Intent inputs

Collect, one question at a time — the raw material role A seeds the intent brief from:

1. "What problem does this solve, and for whom?" → problem and users.
2. "What must v1 do? What should it do if it can?" → must/should capabilities; the seeds of
   the intended-capabilities inventory.
3. "What constraints bind the project?" → hosting, budget, team skills, compliance,
   deadlines — and anything else the human names.

**Stack-free by law:** this questionnaire asks no technology question — no runtime, language,
framework, or database question of any kind. If the human volunteers a stack, record it
verbatim under constraints: a volunteered stack is a constraint the decision gate must weigh,
never a decision made early. The stack is earned at G4 like every other design choice.

## 4. References

Ask: "Any references — a repo to learn from, documents, URLs?" Zero is a normal answer. For
each one record: its path or URL, its kind (`repo | docs | url`), and that it is READ-ONLY.
The law: references inform requirements, never constrain design — a reference may shape what
the new build must do for its users; it may not hand the project its pattern, its spine
decision, or its stack. Those are earned at the decision gate, and a design claim justified
by "the reference does it" trips E5 and returns work one phase. Goes to config
`genesis.references` as `{ kind: repo|docs|url, path, may_inform: requirements }` rows.

## 5. Jury size, preset, overrides

Ask: "How big is the design jury — two or three?" → three is the default; two needs a dated
decisions-register entry. Goes to config `genesis.jury_size`.

Show the preset table from `MODELS.md` plus the alternate pool. Ask: "Which preset —
max-diversity, balanced, budget?" Genesis leans on the jury, so max-diversity is the
recommendation for a first run; budget's convergent jury is a trade its consents must cover.

Then loop: "Override any role?" — for each yes: role letter + `{provider, model}` pair (bare
model names are refused; MODELS.md explains why). create's letters are A planner / B builder /
C D reviewers / E verifier / J1–J3 jurors, typed in the config template. After **every**
change run, from the omh checkout root:

```bash
bash tools/validate-config.sh <target>/omh.config.yaml
```

An `ERROR:` line blocks: fix the pair or pick a different role before continuing. A
`WARNING:` line proceeds only if the human explicitly accepts it — record who and why in the
init log.

## 6. Confirm the model for every role

Print the current roles table — letter, pair, model — and ask the human to confirm each row
out loud. No config write, no scaffold, no further step until every row is confirmed. Record
each confirmation (role, pair, who confirmed, date) in the init log.

**Shared-model consent.** create declares no hard independence pairs, so every warning is
consentable. If a warning names a shared model or provider on the control path or inside the
jury, ask it explicitly: "`<pair>` shares `<model/provider>` — the recommendation is diversity
on the control path and the jury. Accept and record, or change the pair?" Only an explicit
acceptance proceeds; record it in the init log (pair, who accepted, date).

## 7. Scaffold

Write, from the create templates and law docs:

- `omh.config.yaml` — values exactly as recorded: name, references, jury size, gates, preset,
  roles. The decision gate appears nowhere in it — it is human by law, not configuration.
- the notes tree — `notes/init-log.md` holding every answer, every validator run with its
  result, every recorded acceptance, and the confirmed roles table; beside it an empty
  `notes/decisions-register.md`, the register that gate records and accepted warnings append to.
- the vendored flat playbook copy at `omh/` — the law docs, the templates, and
  `tools/validate-config.sh`, `tools/check-attribution.sh` and `tools/fixtures/consistency/`
  (the parser and attribution fixtures are gates)
  — with `harness_version` pinned to the value in
  `harnesses/create/VERSION`. That pin is the committed version contract: with
  `vendoring: ignore` the harness runs from its checkout; with `commit` the `omh/` copy is
  in git.
- The project's own gates run `bash omh/tools/check-attribution.sh` — it is what stops the day an
  agent claims a commit. On a history that already carries one, scope it to the adoption point:
  `bash omh/tools/check-attribution.sh --since <adoption-sha>`.

Print the next step and stop: genesis begins — G0 is the tree state recorded in step 2, and
G1 is role A drafting the intent brief from the step-3 seeds. The next action after init is
launching A on the intent brief; the adapter document in `adapters/` carries the launch
mechanics.

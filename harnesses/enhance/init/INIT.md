# INIT — adopting enhance in a target repository

Run this procedure from the target repo's root. Any capable agent with file + shell access can
execute it. Ask one question at a time; record every answer.

**Hard rule:** never proceed past step 6 while the validator reports an error, or while any
role's model is unconfirmed. Warnings may proceed — but each accepted warning is written into
the init log with who accepted it.

## 1. Project name

Ask: "What is this project called?" → `<name>`; used in `omh.config.yaml` and doc headers.

## 2. Runtime and stack policy

Ask: "What is the app today — runtime, UI toolkit, build system?" → free text, e.g.
"Java 17 desktop app (Swing, Maven)". Enhance has no `stack.to` — it runs on what is, and the
capabilities land on it in place. Goes to config `stack.runtime`.

Then: "Which stack policy applies?" → the technology family. Shipped policies are listed in
`stacks/README.md`; a project may point at its own policy document instead. Goes to config
`stack.policy`.

The policy is what tells the roles how this stack verifies, how a capability becomes
components the app runs, how metric rows are computed, seeded and asserted, and how a runnable
flow ships — settled up front, not improvised mid-tranche.

## 3. Capability sources

Ask: "Where do capability candidates come from?" — tutorial URLs to work through, feature
requests, roadmap docs, the human's own list. Each candidate becomes a **capability-ledger
row** with its source recorded in the row; the ledger is the human's menu for every direction
gate that follows. Record every candidate named during init, including the deferred ones — a
candidate not in the ledger is a candidate that can be silently dropped later.

## 4. Baseline state (the C0 checklist)

Walk this checklist, record each answer — tranche 1's note is built from it:

1. "Is there a command that builds and runs tests today?" → the candidate verify command; if
   none, C0 is tranche 1.
2. "Which test framework, and where do tests live?"
3. "What could serve as an independent oracle for a capability's metric rows?" → reference
   runs, tutorial-recorded values, fixed-seed fixtures; if none for a candidate capability,
   E2 applies — the row ships visibly `unverified` unless an oracle is created first.
4. "What is deliberately slow or flaky-prone today?" → slow-suite candidates
   (`baseline.slow_suites`), kept outside the primary gate.

## 5. Work location

Ask three things, record all: (a) where the ledgers live (default `notes/enhance/`; tranche
notes, reviews, verify reports and closes land under `notes/tranches/`); (b) the branch
policy — one branch per tranche off the main branch, main always green on the verify command;
(c) that this repo is the working repo — enhance works in place on the app as it stands.

## 6. Confirm the model for every role

Show the preset table from MODELS.md plus the alternate pool. Ask: "Which preset —
max-diversity, balanced, budget?" Then loop: "Override any role?" — for each yes: role letter
+ `{provider, model}` pair (bare model names are not accepted; MODELS.md explains why).
enhance's letters are A planner / B builder / R reviewer / V verifier, already typed in the
config template — regenerate the roles block from the confirmed answers rather than carrying
the template's example rows forward. After **every** change run:

```bash
bash omh/tools/validate-config.sh omh.config.yaml
```

An `ERROR:` line blocks: fix the pair or pick a different role before continuing. A `WARNING:`
line proceeds only if the human explicitly accepts it — record who and why in the init log.

Then print the current roles table — role letter, pair, model — and ask the human to confirm
each row out loud. No config write, no scaffold, no further step until every row is confirmed.
Record each confirmation (role, pair, who confirmed, date) in the init log.

**Same-model or same-vendor consent.** Declared pairs (`R-B, V-B, V-R`) cannot be accepted
away — the validator refuses them. If any warning names a shared model or provider on the
control path, ask it explicitly: "`<pair>` shares `<model/provider>` — the recommendation is a
different model, ideally a different vendor. Accept and record, or change the pair?" Only an
explicit acceptance proceeds; record it in the init log (pair, who accepted, date).

## 7. Gates

`direction` is human by law — not settable. `pins_move` is human always — not settable; a pin
moves only with a dated human acceptance in the ledger itself (E4). Ask: "Which of the
remaining gates pause for you?" → defaults are `capability_note: human` and `close: human`;
every other gate runs machine or role side. Goes to config `gates:`.

## 8. First tranche proposal

From the capability ledger, propose tranche 1 to the human: the one capability to land first
and its rungs (a capability tranche typically runs C1→C6; no verify command yet → C0 first).
The human may reorder, split, or defer — the ledger is a menu, not a sequence. Record the
decision as tranche 1's direction; the N1 gate of tranche 1 is satisfied by this init
conversation.

## 9. Scaffold

Write, from the templates: `omh.config.yaml` (values as recorded); the ledgers —
`TEMPLATE-capability-ledger.md`, `TEMPLATE-environment-pins.md`, `TEMPLATE-demo-catalogue.md`
and `TEMPLATE-traps-ledger.md` written to `notes/enhance/capability-ledger.md`,
`notes/enhance/pins-ledger.md`, `notes/enhance/demo-catalogue.md` and
`notes/enhance/traps-ledger.md`, each with its header block filled and the step-3 and step-4
answers as first rows where they fit; and `notes/enhance/init-log.md`. Tranche notes, reviews,
verify reports and closes land under `notes/tranches/` from tranche 1 onward. Vendor the
playbook per the `vendoring:` setting (default: ignore — the harness runs from its checkout,
and the committed `harness_version` pin in the config is the record; `commit` copies `omh/`
into the repo, pinned to the version in `harnesses/enhance/VERSION`).
- The project's own gates run `bash omh/tools/check-attribution.sh` — it is what stops the day an
  agent claims a commit. On a history that already carries one, scope it to the adoption point:
  `bash omh/tools/check-attribution.sh --since <adoption-sha>`.

## 10. Init log

Append to `notes/enhance/init-log.md`: date, every answer, every validator run with its
result, every warning with its recorded acceptance, the confirmed roles table, the tranche-1
direction. The init log is the provenance of the whole engagement — the capability ledger's
first rows link to it.

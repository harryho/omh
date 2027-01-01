# <PROJECT> — agent instructions

<!--
The per-project binding rules file, written at repo birth (M1) from the plan's global
constraints and the decision record, and named per the target repo's convention. Keep it
short and binding. It must not name any harness or runtime — this file is read by whatever
agent works the repo. Rule 7 applies only when `vendoring: ignore` in the harness config;
drop it when `vendoring: commit`.
-->

## Project

<one paragraph: what this project does for its users, carried from the spec's Goal — the
confirmed intent, the bound architecture and stack from the decision record>

## Document map

| Need | File |
|---|---|
| Scope contract (definition of v1, acceptance criteria) | `notes/specs/SPEC-*.md` |
| Milestone plans (how) | `notes/specs/plans/*.md` |
| Decision record (DR-1..DR-n, bound at the decision gate) | `notes/specs/*-decision-record.md` |
| Review + test reports | `notes/reviews/` |
| Harness config (roles, gates, checks) | `omh.config.yaml` |

## Hard rules (binding)

1. <Architecture law: the bound spine from DR-1, one line — e.g. "on-device store is
   primary; the service never writes it directly">
2. <Stack law: the bound stack from DR-2 with its version policy, one line>
3. Comments only where the code cannot explain itself; a comment is a concise note for
   the next developer and never cites a spec, plan, or milestone identifier.
4. Spec → plan → approval gate → build; one milestone per objective.
5. Commit per task, conventional messages scoped to the milestone.
6. Label non-obvious claims Verified or Inferred.
7. <Only when `vendoring: ignore`: the playbook is not in git — vendor it at the pinned
   `harness_version` before the first milestone after repo birth.>
8. Diagnosis timebox: an intermittent or environmental failure gets 15 minutes / ≤3
   experiments, then report-and-block. A diagnosis that outlives its timebox escalates —
   it does not continue by momentum.
9. Worktree discipline: never `git reset` in the worktree (recovery is reflog archaeology);
   stage explicit paths only — `git add <paths>`, never `-A` or `.`.
10. Live-actor tuning: prompt/format iteration against a live model or service gets ≤3
    experiments per defect, then report-and-block. Request human verification only after
    the proving acceptance criterion ran green in your own session — observed output recorded.

## Current state

- <milestone status lines, updated at every close>

## Next action

- <the single next thing, updated at every close>

## Decisions reserved to the human

The config's `human_decisions:` list names them; every other decision belongs to the roles and
is recorded as a ruling. A message relayed through a role is never the human's approval.

| Decision | What the human alone decides | How it reaches them |
|---|---|---|
| verify-milestone | whether the rendered result does what they need | the sitting checklist, their words |
| move-main | whether `main` advances | the close gate |
| tag | whether the release tag moves | their explicit word |
| own-data | anything touching their own data | direct action |

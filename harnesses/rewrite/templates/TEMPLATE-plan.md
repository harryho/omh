# M<N> — Implementation Plan

> **Approval:** <date + approver — no build before this line is filled>

**Spec:** <spec link> · **Est. effort:** <estimate> · **Touched areas:** <list>
**Verification this plan leaves green:** <commands>
**Build mode:** <replay — the plan carries finished patches, P3 runs `tools/replay-plan.sh` on
the manifest below | authored — the steps describe the work, B builds them>

> **For the builder role:** execute task by task. Steps use checkbox (`- [ ]`) syntax. Never
> guess where a question was owed — see the Clarifications appendix.

## Global constraints

<The project rules + inventory dispositions that bind this build, one line each, copied verbatim
from where they bind. Every task's requirements implicitly include this section.>

## Test story

Mandatory. A plan with no test story is not a plan (the unit / functional / coverage / live /
manual layers, what each proves, and which commands CI or the operator actually runs):

| Layer | What it proves | Where |
|---|---|---|
| **Unit** | <modules + first real test names; smoke-only allowed only if the milestone ships no logic — say so in one sentence> | |
| **Functional** | <the automated gates, commands actually run> | |
| **Coverage** | <tooling, baseline policy, threshold on/off> | |
| **Live** | <the real external actor exercised — model over an API, third-party service; the env-gated command, credential source + env plumbing, default leg model, cost/round budget, and where it runs: CI (then the pipeline carries the credential and the env) or the operator's session (then the close note cites the run). Mandatory when a requirement's actor is external> | |
| **Manual** | <every manual verification, listed as manual — never implied> | |

### Task 1: <name>

**Files:**
- Create: `exact/path`
- Modify: `exact/path`

**Interfaces:**
- Consumes: <exact signatures from earlier tasks>
- Produces: <exact names/types later tasks rely on>

- [ ] **Step 1:** <failing test, complete content>

```<lang>
<complete test code>
```

- [ ] **Step 2:** Run `<exact command>` — expected: FAIL with <reason>.
- [ ] **Step 3:** <minimal implementation, complete content>

```<lang>
<complete implementation code>
```

- [ ] **Step 4:** Run `<exact command>` — expected: PASS.
- [ ] **Step 5:** Commit — `<conventional message scoped to the milestone>`

<Repeat per task. Every step carries its complete content — "add appropriate handling" is a
plan failure, not a step.>

## Replay manifest

Only for a replayed plan. A (the architect) proves the patches on A's own disposable area, then
ships the manifest as **its own file** — `<M<N>-plan>.manifest.tsv`, extracted verbatim from the
block below — and `tools/replay-plan.sh` replays that file and nothing else (the plan's markdown
is never fed to the script; the block is documentation of the file). Tab-separated, three fields
per line; patch paths are relative to the manifest file; a line whose message is `-` folds into
the next line that carries a message, which closes its task (gates, then one commit).

```
<sha256>	M<N>/T1-tests.patch	-
<sha256>	M<N>/T1-product.patch	<conventional message scoped to the milestone>
```

## Probe rules this plan adds or touches

| Rule | Anchor files | Fact expected to catch it | Planted at |
|---|---|---|---|
| | | | <commit — re-planted whenever a later commit touches an anchor> |

## Appendix — Clarifications (B → A)

| # | Question (B) | Answer (A — binding) | Date | Sections affected |
|---|---|---|---|---|
| 1 | | | | |

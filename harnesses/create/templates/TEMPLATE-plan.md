# M<N> — Implementation Plan

| | |
|---|---|
| **Author** | A · <provider> · <model> · <date> |
| **Milestone** | M<N> — <name> |

> **Approval:** <date + approver — no build before this line is filled>

**Spec:** <spec link> · **Est. effort:** <estimate> · **Touched areas:** <list>
**Verification this plan leaves green:** <commands — pinned here, at first planning, never
at adoption>

> **For the builder (B):** execute task by task. Steps use checkbox (`- [ ]`) syntax. Never
> guess where a question was owed — see the Clarifications appendix.
>
> **M1 is repo birth.** Milestone M1 of a create run is repo birth and must instantiate the
> repo-birth checklist — version control, CI, a development environment, the walking
> skeleton, green tests, the agent-instructions file — before any other milestone's work
> builds on it.

## Global constraints

<The decision-record rows that bind this build (DR-1 architecture, DR-2 stack) plus the
inventory dispositions that constrain it, one line each, copied verbatim from where they
bind. Every task's requirements implicitly include this section.>

## Test story

Mandatory. A plan with no test story is not a plan (the unit / functional / coverage / manual
layers, what each proves, and which commands CI or the operator actually runs — the
verification commands are pinned here, at first planning):

| Layer | What it proves | Where |
|---|---|---|
| **Unit** | <modules + first real test names; smoke-only allowed only if the milestone ships no logic — say so in one sentence> | |
| **Functional** | <the automated gates, commands actually run> | |
| **Coverage** | <tooling, baseline policy, threshold on/off> | |
| **Live** | <the real external actor exercised — model over an API, third-party service; the env-gated command, credential source + env plumbing, default leg model, cost/round budget. Mandatory when a requirement's actor is external> | |
| **Manual** | <every manual verification, listed as manual — never implied> | |

When a requirement's actor is a model over an API, the plan tasks include the **model-output
contract** like any other engineering: the grounding the actor receives (schema + one worked
example), the output shape it must answer in, the validator that judges it — reusing the
production checks, never a weaker parallel copy — named-error feedback with a bounded re-ask,
and text salvage only as a backstop. Tuning against the live model is bounded: ≤3 experiments
per defect, then report-and-block — the same law as the diagnosis timebox.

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
plan failure, not a step. C reviews this plan against the spec at G6.5; a FAIL returns to G6.>

## Appendix — Clarifications (B → A)

| # | Question (B) | Answer (A — binding) | Date | Sections affected |
|---|---|---|---|---|
| 1 | | | | |

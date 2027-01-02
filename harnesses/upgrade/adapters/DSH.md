# DSH adapter — launching upgrade roles on this runtime

How the four upgrade roles map onto this runtime's mechanics. Everything else in
`harnesses/upgrade/` is runtime-neutral; this file is the only place runtime vocabulary
appears.

## Roles → mechanics

| Role | DSH mechanic | Fresh context? | Prompt carries |
|---|---|---|---|
| Orchestrator | the lead session itself (you) | — | the run: launch roles, enforce gates, assemble the close note; authors nothing analytical |
| A · Planner | a fresh dedicated teammate for the P1–P3 span — fresh context, never forked from the orchestrator's conversation | yes | HARNESS phases P1–P3, templates, census contract; the original source repo path + base commit |
| B · Builder | a fresh agent per task batch (never a durable context-inheriting builder) | per batch (state = plan + prior commits) | the approved plan tasks only; never the census or design narrative |
| R · Reviewer | fresh subagent with model override, launched twice | both passes fresh | pass 1: design + census + plan; pass 2: design + census + plan + branch diff; never B's evidence or V's report |
| V · Verifier | fresh subagent with model override, launched in parallel with R pass 2 | yes | **the AC list and the plan's command block — nothing else** |
| Human gates | `ask_user_question` / pause + `present` | — | the gate's artifact (design, close note) and the specific decision |

Route overrides use the runtime's model selection (provider + model per agent), reading the
pairs from `omh.config.yaml`.

## Launch-prompt neutrality

A launch prompt tells an agent its role and inputs — never which runtime is launching it. The
prompt must not mention DSH, teammates, or harness machinery; the artifact speaks for itself.

Bad: "You are R, a subagent spawned by the DSH team lead to review this plan."
Good: "You are role R (reviewer) in an upgrade upgrade run. Read the design of record and parity
census first, derive your own checklist, then review the plan at notes/plan.md."

## The V prompt is a protocol, not a summary

V's prompt is the acceptance-criteria list plus the plan's commands verbatim, plus this
instruction: "Re-run each command yourself; record observed output; walk every AC to a verdict.
You have been deliberately given nothing else — do not ask for more context; the blindness is
the method." Never attach B's evidence, R's verdicts, the audit, or the census.

## Parallel R pass 2 ∥ V

After probes are green, launch R (pass 2) and V in the same message as two independent
subagents. Never relay one's output to the other before both finish. Both verdicts block close
independently; the orchestrator records both, then pauses at the `close` gate.

## Route catalog

Available providers/models on this runtime (verify at launch; catalogs change):

| Provider | Models |
|---|---|
| `zai-anthropic` | glm-5.4, glm-5.4, glm-5.3-flash |
| `kimi` | kimi-k3.1-pro, kimi-k3.2-flash |
| `minimax-anthropic` | MiniMax-M4, MiniMax-M4, MiniMax-M3.1-Flash |
| `mimo` | mimo-v2.6-flash, mimo-v2.6-pro |
| `deepseek-anthropic` | deepseek-flash, deepseek-v4-pro |
| `openrouter-anthropic` | nvidia/nemotron-3-ultra-550b-a55b:free — an aggregator route, not a vendor route: usable when a vendor seat is needed, never the first choice for a control role |

## Ledger stamping

Every produced document header records role + provider + model + date:

```markdown
| **Author** | R · `kimi` · kimi-k3.2-flash · 2026-11-14 |
```

The stamp names the model the config route names. A role whose first line reports a different
model id is stopped by the binding check before its work is used — there is no
substitute-and-stamp path: the config is corrected to what the runtime offers, or the role runs
in a session that offers the configured model.

## Route churn

A route that fails to launch twice is dead for the run. Under `binding_check: stop` there is
no silent substitute: the config is updated to a catalog pair the runtime actually offers
(satisfying the validator's independence errors — never B's model, never each other's where
declared), `validate-config.sh` re-runs, and the role relaunches on the corrected route. The
FXPA precedent that informed this rule — a V route failing twice and a different model
firing — is the behaviour the binding check exists to prevent.

## Binding check

Every role's brief asks it to state the model id it runs on in its first line. When that id
differs from the config's, the orchestrator stops the role before its work is used and reports
the mismatch to the human: either the config is corrected to what the runtime offers, or the
role runs in a session that offers the configured model. A substitution is never carried
silently through a milestone;
silently through a milestone; with `binding_check: warn` the role runs and the mismatch is stamped
and recorded as a deviation. (The value `warn` is defined here, where the check is described.)

## The delta read (the second reader)

A fix that lands after a review's first verdict (P6.5) gets its own fresh `subagent` reader,
launched on that fix's diff alone — the diff, the design and the finding it answers; never the
author's narrative, never
the earlier review's report. The verdict returns to the orchestrator and is recorded in the
close note with the reader's model identity.

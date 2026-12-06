# MODELS — role assignment, presets, and the independence validator

Roles are assigned models at init and stamped on every document the role produces. The point of
the table below is not which specific model is "best"; it is fresh intake per role — every role
launches with only what ROLES.md declares for it — plus the best practice that C, D and E run
different models from B's, so no builder ever grades its own homework.

## Presets

Three presets ship with omh (owner-confirmed 7 Nov 2026; rows amended 13 Nov 2026). Every
provider/model pair below was checked against the runtime's routing catalog on 13 Nov 2026.
Override any single role after choosing a preset.

| Preset | A architect | B builder | C spec-review | D code-review | E tester |
|---|---|---|---|---|---|
| **max-diversity** | `zai-anthropic` · glm-5.3 | `zai-anthropic` · glm-5.3-flash | `minimax-anthropic` · MiniMax-M3[1m] | `kimi` · kimi-k2.7-code | `minimax-anthropic` · MiniMax-M3.1-Flash |
| **balanced** | `zai-anthropic` · glm-5.3 | `zai-anthropic` · glm-5.3-flash | `mimo` · mimo-v2.6-pro | `minimax-anthropic` · MiniMax-M3[1m] | `minimax-anthropic` · MiniMax-M3.1-Flash |
| **budget** | `zai-anthropic` · glm-5.3-flash | `zai-anthropic` · glm-5.3-flash | `minimax-anthropic` · MiniMax-M3.1-Flash | `mimo` · mimo-v2.6-flash | `minimax-anthropic` · MiniMax-M3.1-Flash |

Preset logic: **max-diversity** — five distinct models, maximum independence, for parity-critical
rewrites (C and E share the `minimax-anthropic` provider, a logged warning). **balanced** — strong
architect, cheap build, and three different vendors across review, test and code review (D and E
share the `minimax-anthropic` provider, a logged warning). **budget** — cheapest defensible set
that still keeps C, D and E off B's model (A shares B's model; C and E share MiniMax-M3.1-Flash,
a logged warning).

## Pair schema

- Roles are configured as `{ provider, model }` pairs. A bare model name is rejected at
  validation: the same model id can exist on multiple routes with different cost, context or
  modality — the pair is the unambiguous identifier.
- Config lines are exactly `A: { provider: <p>, model: <m>, type: <t> }` — one per role; that
  shape is what the validator parses. `type:` is optional on family default letters (A planner,
  B builder, C/D reviewer, E verifier) and required on any other letter; the vocabulary is
  `planner | builder | reviewer | verifier`. Role letters are harness-composed; an optional
  `independence: <X-Y>[, <X-Y>…]` line declares hard pairs — a harness or project that needs
  stricter than the recommendation uses it.

## Validator contract

`tools/validate-config.sh <config>` — schema v3 (an `omh: v2` header reads as legacy
letter-default roles) — dependency-free; run it after any role change:

| Check | Result |
|---|---|
| `omh: v2`/`omh: v3` header or `harness: <id>` missing/malformed | **error**, exit 1 |
| Missing/malformed role line, missing or empty provider or model | **error**, exit 1 |
| Type missing on a non-default letter, or an unknown type | **error**, exit 1 |
| Zero builders, or more than one builder-typed role | **error**, exit 1 |
| No control role (reviewer/verifier) declared | **error**, exit 1 |
| Reviewer/verifier model == builder model | warning — best practice is a different model, ideally a different vendor; proceed on recorded consent |
| `independence:` pair names unknown letters, or its pair's models equal | **error**, exit 1 |
| Same model on a pair with no builder in it | warning — logged, proceeds |
| Same provider on any pair involving a control role | warning — logged, proceeds |

Warnings exist to be read: a project that accepts a warning records it in the decisions register.

## Alias resolution

Shorthand names used during design, resolved 7 Nov 2026 — recorded here so old notes stay
readable:

| Alias | Resolves to |
|---|---|
| glm-flash | `zai-anthropic` · glm-5.3-flash |
| minimax | `minimax-anthropic` · MiniMax-M3[1m] |
| minimax-flash, minimax-m3.1-flash | `minimax-anthropic` · MiniMax-M3.1-Flash |
| mimo-flash | `mimo` · mimo-v2.6-flash |
| mimo-pro | `mimo` · mimo-v2.6-pro |
| kimi-code | `kimi` · kimi-k2.7-code |
| deepseek-v4.1-flash | `deepseek-anthropic` · deepseek-flash[1m] (official route; `opencode` · deepseek-v4.1-flash is the same model on another route) |

## Modalities

Verified against the runtime's routing catalog, 13 Nov 2026:

| Model | Input |
|---|---|
| `zai-anthropic` · glm-5.3 | text only |
| `zai-anthropic` · glm-5.3-flash | text + image |
| `minimax-anthropic` · MiniMax-M3[1m] | text + image |
| `minimax-anthropic` · MiniMax-M3.1-Flash | text + image |
| `kimi` · kimi-k2.7-code | text + image |
| `kimi` · kimi-k3 | text + image |
| `mimo` · mimo-v2.6-pro | text only |
| `mimo` · mimo-v2.6-flash | text only |
| `deepseek-anthropic` · deepseek-flash[1m] | text only |
| `deepseek-anthropic` · deepseek-v4-pro | text only |

- Consequence: **E** can run bounded vision spot-checks on screenshot evidence in every preset
  (`MiniMax-M3.1-Flash` throughout). **D** can only do so in **max-diversity**
  (`kimi-k2.7-code`) and **balanced** (`MiniMax-M3[1m]`) — in budget it runs `mimo-v2.6-flash`,
  which is text-only.
- Bounded means: resolve the named visual criteria only, never escalate into a full re-review —
  a full re-review by the same agent would defeat the independence the phase exists to create.

## Route churn

Catalogs change; presets are config data, not code. The validator deliberately does **not** check
route availability — that is the launch layer's job, at launch time. If a preset route is
unavailable, the launch layer reports which pair failed, and init offers the alternate pool:
`kimi` · kimi-k3 / kimi-k2.7-code, `zai-anthropic` · glm-5.3 / glm-5.3-flash,
`minimax-anthropic` · MiniMax-M3[1m] / MiniMax-M3.1-Flash, `mimo` · mimo-v2.6-flash /
mimo-v2.6-pro, `deepseek-anthropic` · deepseek-flash[1m] / deepseek-v4-pro, `opencode` routes
(`deepseek-v4-pro`, `deepseek-v4.1-flash`, `glm-5.3`, `glm-5.3-flash`, `kimi-k2.7-code`,
`kimi-k3`, `minimax-m3`, …). Any substitution must still satisfy the validator's errors
(declared `independence:` pairs); a substitution landing C, D or E on B's model is a warning
that needs recorded consent.

## Choosing a preset

- Parity-critical rewrite (an old app that must not lose behaviour) → **max-diversity**.
- Solo, fast-moving → **balanced**.
- Batch runs, low stakes, cost-bound → **budget**.
- Override any role after picking a preset; re-run the validator; record accepted warnings.

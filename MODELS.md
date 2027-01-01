# MODELS — shared model law for the omh harness family

The law every harness's `MODELS.md` repeats verbatim, plus the shared validator contract. Each
harness appends its own preset tables to its self-contained copy (see `harnesses/<id>/MODELS.md`).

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

## Binding check

The config is the binding; the launch proves it. A launcher resolves each role's pair from the
config, starts the role on exactly that pair, and stamps the identity the role reports. A
mismatch — a family name that resolves to another version, a route that answers with a different
model — stops the launch and is reported; recording a substitution after the fact is not a
substitute for the check.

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
| Reviewer/verifier model == planner model (replay mode: the planner authors the patches the control role reads) | warning — logged, proceeds; a different model, ideally a different vendor, is the best practice |

Warnings exist to be read: a project that accepts a warning records it in the decisions register.

## Route churn

Catalogs change; presets are config data, not code. The validator deliberately does **not** check
route availability — that is the launch layer's job, at launch time. If a preset route is
unavailable, the launch layer reports which pair failed, and init offers the alternate pool:
`kimi` · kimi-k3 / kimi-k2.7-code, `zai-anthropic` · glm-5.3 / glm-5.3-flash,
`minimax-anthropic` · MiniMax-M3[1m] / MiniMax-M3.1-Flash, `mimo` · mimo-v2.6-flash /
mimo-v2.6-pro, `deepseek-anthropic` · deepseek-flash[1m] / deepseek-v4-pro. Each model sits on
its own vendor's endpoint — an aggregator route is not a vendor route, and a model id that
exists on one route may not exist on another. A failing route is answered by correcting the
config to a catalog pair the runtime actually offers and relaunching — never by substituting
silently: the binding check above stops a role that answers on a model other than its config
line. Whatever the launch layer stamped is the identity that did the work; the validator's
errors (declared `independence:` pairs) and warnings (a control role landing on the builder's
or planner's model) still apply to the corrected config.

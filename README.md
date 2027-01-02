# omh — oh my harness

omh runs agents through spec-driven loops: settle **what and why** in a spec, review it,
settle **how** in a plan, build it, then review and test it again with roles that never saw the
build. Two laws hold the loop: every role launches fresh on the intake its harness declares for
it, and — as a warned-and-consented best practice — the review and test roles run a model
different from the builder's, so nobody grades their own homework.

One harness is one way of running that loop. The family shares only the laws that must never
differ between loops.

## Start here

1. **Pick a harness** from the table below — `rewrite`, `upgrade`, `modernize`,
   `enhance` and `create` today.
2. **Open its README** — [`harnesses/rewrite/README.md`](harnesses/rewrite/README.md),
   [`harnesses/upgrade/README.md`](harnesses/upgrade/README.md),
   [`harnesses/modernize/README.md`](harnesses/modernize/README.md),
   [`harnesses/enhance/README.md`](harnesses/enhance/README.md) or
   [`harnesses/create/README.md`](harnesses/create/README.md) — for the
   loop and who does what.
3. **Adopt it in a target repo:** an agent runs the harness's `init/INIT.md`
   ([rewrite](harnesses/rewrite/init/INIT.md) ·
   [upgrade](harnesses/upgrade/init/INIT.md) ·
   [modernize](harnesses/modernize/init/INIT.md) ·
   [enhance](harnesses/enhance/init/INIT.md) ·
   [create](harnesses/create/init/INIT.md)), answers a short
   questionnaire, and scaffolds `omh.config.yaml`, the notes tree, and a flat vendored copy at
   `omh/`. The copy is committed or gitignored (`vendoring: commit | ignore`, default
   **ignore**) — either way the version pin stays committed, so the record of which process
   ran survives.
4. **Read the shared law** before the first milestone: [`RULES.md`](RULES.md) and
   [`MODELS.md`](MODELS.md).

## Harnesses

| harness | purpose | maturity | entry |
|---|---|---|---|
| **rewrite** | rewrite an existing app to a new target — desktop→web, desktop→mobile, stack swap | v0.2.0 — shipped | [`harnesses/rewrite/README.md`](harnesses/rewrite/README.md) |
| **upgrade** | upgrade an existing app or system in place to a newer LTS/runtime — behaviour-preserving, diff footprinted, parity censused | v0.1.2 — scaffold | [`harnesses/upgrade/README.md`](harnesses/upgrade/README.md) |
| **modernize** | raise the engineering floor of an existing app between upgrades — behaviour pins, scoped coverage, recorded benchmarks, ratchet gates; continuous until the next upgrade consumes it | v0.1.1 — scaffold | [`harnesses/modernize/README.md`](harnesses/modernize/README.md) |
| **enhance** | extend an existing app with new capabilities in place — capability tranches, environment pins, demo-flow catalogue; continuous | v0.1.0 — scaffold | [`harnesses/enhance/README.md`](harnesses/enhance/README.md) |
| **create** | create a new app or solution from intent — blind option field, design jury, human decision gate, then the family loop to a first usable v1; graduates to enhance | v0.1.0 — scaffold | [`harnesses/create/README.md`](harnesses/create/README.md) |

## Core idea (30 seconds)

- **Spec-driven.** What and why are settled in a spec before anything is built; how is settled in
  a plan; only then does building start. A plan a builder must guess from is a defect.
- **Fresh intake (hard law).** Every role launches with a fresh context holding only what its
  harness declares as that role's intake — no role inherits another role's conversation, and a
  role reading outside its intake is a defect.
- **Model independence (best practice).** The review and test roles each run a different model
  from the builder's — ideally a different vendor. The validator warns on a shared model or
  vendor; proceeding needs the human's recorded consent. A harness can still declare specific
  pairs as hard, and upgrade and modernize do.
- **Evidence.** Every non-obvious claim is labelled **Verified** or **Inferred** with its source;
  every verdict cites a test, a command output, or a `file:line`. "Looks right" is not a verdict.

## Where do I look?

| I want to… | Open |
|---|---|
| Know the binding rules | [`RULES.md`](RULES.md) |
| Configure models / understand independence | [`MODELS.md`](MODELS.md) |
| Understand the rewrite loop | [`harnesses/rewrite/HARNESS.md`](harnesses/rewrite/HARNESS.md) |
| Understand the upgrade loop | [`harnesses/upgrade/HARNESS.md`](harnesses/upgrade/HARNESS.md) |
| Understand the modernize loop | [`harnesses/modernize/HARNESS.md`](harnesses/modernize/HARNESS.md) |
| Understand the enhance loop | [`harnesses/enhance/HARNESS.md`](harnesses/enhance/HARNESS.md) |
| Understand the create loop | [`harnesses/create/HARNESS.md`](harnesses/create/HARNESS.md) |
| Pick the right stack mechanism for an upgrade | [`harnesses/upgrade/stacks/`](harnesses/upgrade/stacks/) |
| Pick the right stack mechanism for modernizing | [`harnesses/modernize/stacks/`](harnesses/modernize/stacks/) |
| Pick the right stack mechanism for enhancing | [`harnesses/enhance/stacks/`](harnesses/enhance/stacks/) |
| Know what each role may and may not do | [`harnesses/rewrite/ROLES.md`](harnesses/rewrite/ROLES.md) · [`harnesses/upgrade/ROLES.md`](harnesses/upgrade/ROLES.md) · [`harnesses/modernize/ROLES.md`](harnesses/modernize/ROLES.md) · [`harnesses/enhance/ROLES.md`](harnesses/enhance/ROLES.md) · [`harnesses/create/ROLES.md`](harnesses/create/ROLES.md) |
| Scaffold a new project | [`harnesses/rewrite/init/INIT.md`](harnesses/rewrite/init/INIT.md) · [`harnesses/upgrade/init/INIT.md`](harnesses/upgrade/init/INIT.md) · [`harnesses/modernize/init/INIT.md`](harnesses/modernize/init/INIT.md) · [`harnesses/enhance/init/INIT.md`](harnesses/enhance/init/INIT.md) · [`harnesses/create/init/INIT.md`](harnesses/create/init/INIT.md) |
| Validate a config | [`tools/validate-config.sh`](tools/validate-config.sh) |
| Run the roles on a specific agent runtime | [`harnesses/rewrite/adapters/`](harnesses/rewrite/adapters/) · [`harnesses/upgrade/adapters/`](harnesses/upgrade/adapters/) · [`harnesses/modernize/adapters/`](harnesses/modernize/adapters/) · [`harnesses/enhance/adapters/`](harnesses/enhance/adapters/) · [`harnesses/create/adapters/`](harnesses/create/adapters/) |
| See a worked example end to end | [`harnesses/rewrite/examples/ledgerlite/`](harnesses/rewrite/examples/ledgerlite/) · [`harnesses/upgrade/examples/stockplot/`](harnesses/upgrade/examples/stockplot/) · [`harnesses/modernize/examples/stockpad/`](harnesses/modernize/examples/stockpad/) · [`harnesses/enhance/examples/stockplot/`](harnesses/enhance/examples/stockplot/) · [`harnesses/create/examples/trailmark/`](harnesses/create/examples/trailmark/) |

## Shared law (every harness repeats it verbatim in its own MODELS.md)

| Law | File |
|---|---|
| Binding rules: two-layer spec/plan, never-invent, evidence labels, commits, clarifications, independence, intake, **second reader, coverage-follows-the-change, working areas and time, attribution** | [`RULES.md`](RULES.md) |
| Model pair schema + validator contract + route-churn policy | [`MODELS.md`](MODELS.md) |
| Config validator (schema v3) + family checks | `tools/` |
| Thin skill router for runtime catalogs | [`skill/SKILL.md`](skill/SKILL.md) |

## Working mode of this repository (owner ruling, 1 Jan 2027)

- This repo commits straight to `main` — a **temporary recorded exception** to the branch law
  while the family is local-first; every commit carries its gates (all six validators green).
- The second reader is owed on risky changes (gate scripts, law files, anything a project runs);
  the owner decides which changes are small enough to waive it.
- Coverage follows the change: `tools/check-coverage.sh --status` reports which rules are stale
  (their anchor files changed since their last green run); `tools/check-coverage.sh` re-runs
  exactly those rules. Staleness warns; it never hard-stops unrelated work.

## For maintainers

**Adding a harness.** Add a directory — nothing else changes: `harnesses/<id>/` holding
`HARNESS.md` (the loop), `ROLES.md` (contracts), `MODELS.md` (shared law verbatim + its preset
tables), `templates/`, `init/INIT.md`, `adapters/`, `examples/`, `check.sh`, `VERSION`,
`README.md`. Register it in the harnesses table; `tools/check-family.sh` enforces completeness and
root purity (root docs define no role contracts or loop phases — they may reference the
role-letter convention the validator enforces).

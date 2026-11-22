# <PROJECT> — agent instructions

<!--
The per-project binding rules file, filled at init and named per the target repo's convention.
Keep it short and binding. It must not name any harness or runtime — this file is read by
whatever agent works the repo.
-->

## Project

<one paragraph: what this project is, its runtime and build, and where the capability ledgers
live>

## Document map

| Need | File |
|---|---|
| Capability ledger | `notes/enhance/capability-ledger.md` |
| Environment pins ledger | `notes/enhance/pins-ledger.md` |
| Demo-flow catalogue | `notes/enhance/demo-catalogue.md` |
| Traps ledger | `notes/enhance/traps-ledger.md` |
| Capability notes, reviews, verify reports, closes | `notes/tranches/` |
| Harness config (roles, gates, checks) | `omh.config.yaml` |

## Hard rules (binding)

1. <Flow law: "a capability without a runnable flow is not done — the demo-flow catalogue row
   is part of done, not documentation">
2. <Pins law: "a pin moves only with a dated human acceptance in the pins ledger — who
   accepted, why, and what compensates; the build stays blocked until the entry exists">
3. <Capability law: "a capability is never silently dropped — dropped and unverified rows
   always carry their reason">
4. <Scope law: "a tranche changes only the files its note declares — one file more is a hard
   stop, not a negotiation">
5. Commit per task, conventional messages scoped to the tranche; never commit red.
6. Label non-obvious claims Verified or Inferred.
7. Comments only where the code cannot explain itself; a comment is a concise note for
   the next developer and never cites a spec, plan, or milestone identifier.

## Current state

- <tranche status lines, updated at every gate>

## Next action

- <the single next thing, updated at every close>

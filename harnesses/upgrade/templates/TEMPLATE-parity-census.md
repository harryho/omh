# PARITY-CENSUS-<RUN> — every capability the original has, and what proves it survives

<!--
Authored by A at the design phase. R pass 1 audits row→proof mapping against the plan.
"Unknown" is not a disposition; a row without disposition + proof method is a census defect.
-->

| | |
|---|---|
| **Role** | A · `<provider>` · `<model>` · <date> |
| **Original** | <repo/app + base commit> |
| **Target** | <stack from → stack to> |
| **Status** | Draft → approved at the `spec` gate <date> |

## Capability rows

One row per user-facing capability of the *original* — menus, commands, operations, dialogs,
background jobs. Not a feature wishlist: a list of what the app **does today**, traced to its
source.

| id | Capability | Evidence (`file:line` / wiring) | Disposition | Proof method |
|---|---|---|---|---|
| C-1 | <what the user/system can do> | <trace to the original source> | carry | probe |
| C-2 |  |  | carry / dead-in-source / drop (+ reason) | walkthrough |
| C-3 |  |  |  | observation |

Row laws:

- `carry` — the capability must work after the upgrade; it needs a proof (probe or walkthrough).
- `dead-in-source` — broken or unfinished in the original; preserved as-is and said so.
  Resurrecting it is NEW work — a separate decision, never part of the upgrade.
- `drop` — a declared loss with a reason; a loss without a reason is silent, and silence is the
  only forbidden outcome.
- `probe` — scriptable without GUI automation (a console check, a file-format round-trip, a
  compute call). Probes become commands in the plan's verification section.
- `walkthrough` — needs hands and eyes; becomes a step in the walkthrough pack, executed in one
  human session at close.
- `observation` — behaviour pinned by byte-identical source plus a citation (e.g. a modal exit
  dialog). No run needed; the citation is the proof.

## Inputs & contracts

Everything the app consumes at runtime — the class of failure where byte-identical code still
produces a broken shipped feature because an input never made it into the shipped
output.

| id | Input the app consumes | Evidence (where it is read) | Must exist at runtime as | Carried by (footprint entry) |
|---|---|---|---|---|
| K-1 | <input — data tree / config file / side-car binary / endpoint> | <read site, `file:line`> | <runtime path/shape> | <carrying mechanism — from the stack policy> |

A contract row with no carrying mechanism blocks the plan (R pass 1, mapping audit). The
mechanism comes from the project's stack policy (`stacks/<policy>.md`). The
the shipped-output audit checks these rows against the output, not just the outputs themselves.
### Format-load-bearing identifiers

Identifiers the *file formats* encode, not just the code: serialized class names, package
names, file extensions, resource keys. Renaming any of them silently orphans every file the
original ever wrote. Each one is a row; each row's disposition is **verbatim** unless the
human decides a migration.

| id | Identifier | Where the format encodes it | Disposition |
|---|---|---|---|
| F-1 | <e.g. a package name stored in serialized documents> | <file format + read/write site> | verbatim |
| F-2 | <e.g. a file extension the open/save dialogs filter on> | <where> | verbatim |

### Vendored source trees

Third-party source vendored into the tree is a redistribution, not a dependency: it carries a
license obligation into this project's license. One row per vendored tree; the census is not
approved while any row lacks its license answer.

| id | Vendored tree | Upstream + version | License | License file + provenance in tree | Modified? |
|---|---|---|---|---|---|
| V-1 | <path> | <upstream, version, date> | <SPDX> | <yes — where / **no — blocks approval**> | <as-received / what changed> |


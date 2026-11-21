# enhance — the capability-extension harness

Fourth member of the **omh** harness family ("oh my harness"). The other three keep the app's
*shape* — rewrite moves it to a new target, upgrade moves it to a newer runtime, modernize
raises its engineering floor. Enhance extends *what the app can do*: new capabilities added in
place, on the current runtime, in bounded tranches that each land as a **runnable demo flow**
the human can open and run. Drawn from an ML-flow program on an existing desktop app (the
rml-studio design, 2026-11-22) and an 8-tutorial survey consolidated the same day.

The contract is the **three ledgers**: the **capability ledger** (one row per capability, with
disposition and acceptance criteria — *a capability is never silently dropped*), the
**environment pins ledger** (every package, backend and dataset, with install command, licence
and cache hash — *a pin moves only with a dated human acceptance*), and the **demo-flow
catalogue** (every shipped flow and how to run it — ***a capability without a runnable flow is
not done***), plus the family traps-ledger discipline. Everything enhance produces is roadmap
state the next tranche defends.

```
        ┌──────────── human gates: direction (N1), tranche close (N7) ──────────┐
        │                                                                        │
 N0 ─► N1 ─► N2 ─► N3 ─► N4 ─► N5 ─► N6a R pass2 ─┬─► N7 ─► (N0 again)          │
 state  dir   cap     R pass1  build  record    N6b V verify ┘  tranche       │
 check  (human  note    review   (B)   +audit   (blind, parallel)  close      │
        by law)  (A)    of note          machine         (human)             │
        ◄── FAIL returns one stage; scope drift is a hard stop, never absorbed ─┘
```

Like modernize, enhance is continuous: no campaign close, just tranche closes over ledgers
that accrue. Each tranche adds one capability; when the program later hands over to modernize,
the new surfaces are unbaselined — modernize's queue starts there.

## Quickstart

1. **Init** — an agent runs `init/INIT.md` in the target repo: a short questionnaire (runtime,
   stack policy, where capability candidates come from, work location, preset, gates)
   scaffolds `omh.config.yaml`, the vendored playbook, and the three ledgers from the
   templates.
2. **Pick the first capability** from the capability ledger — direction is a human gate, by
   law; the ledger is the menu, the human chooses.
3. **Run role A** on the capability note — `HARNESS.md` N1–N2. Watch the gates; approve what
   your gate config asks you to.

## Documents

| Need | File |
|---|---|
| The pipeline: the ladder, N-loop phases, gates, escalations, provenance | `HARNESS.md` |
| Role contracts A/B/R/V + orchestrator + human | `ROLES.md` |
| Binding rules: two-layer law, never-invent, evidence | `RULES.md` (family root; vendored flat) |
| Model presets, pair schema, validator | `MODELS.md` |
| Templates: capability note, capability/pins/catalogue ledgers, reviews, verify report, tranche close, project rules, `omh.config.yaml` | `templates/` |
| Stack policies: the mechanism per technology family | `stacks/` |
| Adoption questionnaire | `init/INIT.md` |
| Launching roles on a specific runtime | `adapters/` |
| Worked example (one fictional tranche end to end) | `examples/` |
| Worked example (fictional Java Swing charting app, tranche FCP-1: C0–C6, with an honest review FAIL) | examples/stockplot/ |

## Stack policies — why the harness is not stack-specific

The core names the *slots* a technology stack must fill and never the mechanism: the **verify
command** (C0), **component wiring** (C2), the **evaluation-pins mechanism** (C3), and the
**demo-flow mechanism** (C4). The mechanism lives in a **stack policy** — one document per
technology family; the project selects one with `stack.policy:` in `omh.config.yaml`, asked at
init, and may ship its own.

`stacks/java.md` ships working (drawn from the rml-studio adoption: a Java Swing desktop app
driving R over Rserve); the contract is in `stacks/README.md`, and a new stack is one file.

## Model presets

Three presets (max-diversity / balanced / budget), each overridable per role; see `MODELS.md`.
The three-vendor law on the control path (R and V off B's model and off each other) is a hard
pair set in every preset. Because enhance installs dependencies on the user's machine, a wrong
build costs more than in modernize — **balanced is the default recommendation**, budget only
with recorded consent.

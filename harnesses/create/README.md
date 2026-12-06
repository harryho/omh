# create — the genesis harness

Fifth member of the **omh** harness family ("oh my harness"). A runtime-neutral greenfield
harness: the process, roles, templates, and checks a new project needs — from a one-line intent
to a born repository at a first usable v1, at which point the project graduates to enhance.
Where the four siblings all start from an app that exists, create starts from nothing, and its
centre of gravity sits before the first line of code.

The contract is the **recorded decision** — create's proof-of-work, where the siblings prove
theirs with an inventory, a parity census, a recorded baseline, or capability tranches. An
intent brief opens the run; two to four architecture + stack options are authored blind, each in
its own fresh launch; a fresh design jury scores them on a fixed rubric; and a human decision
gate binds architecture and stack for everything downstream — the one gate no configuration may
automate. References may inform requirements only, read-only: parity with a reference is never
a goal.

Roles: **A** the architect authors the intent brief, the blind option field, and the spec +
plan; **B** builds — repo birth first, then milestones to v1, committing green or not at all;
**C** reviews the spec and the plan; **D** reviews the built code; **E** tests blind from the
spec alone; **J1–J3** score the option field blind and mutually blind — a juror never authors.
Every role launches fresh on its declared intake; the orchestrator launches, enforces gates,
and records outcomes; the human owns the intent gate and, always, the decision gate.

```
        ┌───────────────────────── G4 · the decision gate — human, always ──────────────────────────┐
        │                 the jury's verdict advises; the human's decision binds —                  │
        │                    no configuration may set the decision gate to auto                     │
        │                                                                                           │
 G0 ──► G1 ──► G2 ──► G3 ──► G4 ──► G5 ──► G5.5 ──► G6 ──► G6.5 ──► G7 ──► G7.5 ──► G8 ──► G9       │
 tree   intent option jury   DECIDE spec   C rev.   plan   C rev.   build  verify   D ∥ E  close    │
 check  (A)    blind  scores human  (A)    review   (A)    review   (B)    gates   blind  graduate  │
               field  (J1–J3)                                                              enhance  │
        ◄── FAIL returns one phase · a disqualifying concern returns the option to G2 (E7) ─────────┘
```

Genesis runs once, G0 through G4. From the recorded decision onward the family loop runs per
milestone to v1 — spec → review → plan → review → build → verify → D ∥ E → close — and at v1
the close record seeds the next member's capability ledger: create's contract ends.

## Quickstart

1. **Init** — an agent runs `init/INIT.md` with the human: confirm the target tree is empty or
   accounted for (an unexplained tree stops everything), answer a stack-free questionnaire — no
   technology question of any kind, the stack is earned at G4 — declare references read-only,
   and pick jury size and preset. Init scaffolds `omh.config.yaml`, the init log, and the
   decisions register; the config contains no decision gate, because that gate is law.
2. **Run role A** on the intent brief — genesis G1–G3: the brief confirmed at the `intent`
   gate, the blind option field, the jury scorecards. Watch the gates; approve what your gate
   config asks you to.
3. **Decide, then loop** — the decision gate always stops you: pick one option or compose a
   mix, overwriting the jury's ranking if you record why. Then the loop runs per milestone to
   v1 — repo birth first — and the project graduates to enhance.

## Documents

| Need | File |
|---|---|
| The genesis ladder: phases, gates, escalations, provenance | `HARNESS.md` |
| Role contracts A/B/C/D/E + the design jury + orchestrator + human | `ROLES.md` |
| Binding rules: two-layer law, never-invent, evidence | `RULES.md` (family root; vendored flat) |
| Model presets, pair schema, validator | `MODELS.md` |
| Templates: intent brief, options dossier, jury scorecard, decision record, spec, plan, reviews, test report, close note, inventory, repo-birth checklist, handoff note, config | `templates/` |
| Adoption questionnaire — stack-free by law | `init/INIT.md` |
| Launching roles on a specific runtime | `adapters/` |
| Skill wrapper + shared validator (family root; vendored flat) | `skill/`, `tools/` |
| Worked example (fictional genesis end to end, with an honest review FAIL) | `examples/trailmark/` |

## Model presets

Three presets (max-diversity / balanced / budget), each overridable per role; see `MODELS.md`.
Genesis leans on the jury, so the presets start it diverse: every juror off the author's model
and off the other jurors' where the route pool allows. create declares no hard independence
pairs — the validator warns on anything less than the recommendation, and recorded consent lets
a project proceed. max-diversity is the recommendation for a first run.

## Out of scope for v0.1

Running the harness on a real project — the worked example is fictional · any pipeline wiring or
launcher (the family validates locally) · post-v1 capability work (that is enhance's contract) ·
a configurable auto decision gate or an aggregated jury "winner" — scores are recorded, never
averaged · reference tooling — crawling, diffing, or monitoring reference products. (Full list
with reasons: the founding spec, §6.)

## Provenance

Designed 22 Nov 2026 in the founding conversation with the human (scope through v1; optional
references; the flexible two-to-four field with a fresh two-or-three-member jury whose verdict
is shown for possible overwrite; the author-plus-juror role shape). Founding spec: SPEC-CRT-1.
**No completed real run yet** — the blind-divergence claim is marked Inferred, not Verified, in
`HARNESS.md`; a run proves it only when its records are reviewed. First run in flight since
Nov 2026: agentic-research-studio — the genesis claims stay Inferred until that run's records
are reviewed; its v0.5 lesson set (live-actor acceptance law) came from that run's own records,
**Verified 6 Dec 2026**.

# Stack policies — how a technology family plugs into the enhance harness

The harness core is **stack-neutral**: it defines the *slots* a stack must fill and never the
mechanism that fills them. A **stack policy** is one document that fills every slot for one
technology family. The project declares which policy applies in `omh.config.yaml`
(`stack.policy:`), and the roles read that policy to answer the stack-specific questions the
core deliberately leaves open: what the one verify command is, how a capability becomes
components the app actually runs, how an evaluation pin's metric row is computed, seeded and
asserted, and how a runnable demo flow ships with portable paths.

This is the seam that keeps the harness generic. A mechanism named in `HARNESS.md`, a role
contract, or a template is a defect; it belongs in a policy.

## The four slots, plus hazards

Every policy must carry these five sections, in this order.

| # | Section | The question it answers |
|---|---|---|
| 1 | Build and verify command | What is the one primary gate command, and how does its budget get recorded? |
| 2 | Component wiring | How does a capability become components the app runs — where do the new classes live, and where do they register? |
| 3 | Evaluation pins | How is a metric row computed, seeded, and asserted within its tolerance — and which command reproduces it? |
| 4 | Demo flow | How does a runnable flow ship with portable paths — what fixtures, resolved how, with no absolute paths? |
| 5 | Hazards | What bites when you build capabilities on this stack — the traps this family keeps rediscovering? |

## Rules

1. **Fill every slot.** No "n/a" without a stated reason and a compensating check — a slot
   that genuinely cannot be filled is E3 and the capability note carries the empty slot
   explicitly.
2. **The core names no mechanism.** If a stack-specific thing appears in `HARNESS.md`,
   `ROLES.md` or a template, it belongs in a policy.
3. **Policies are named by technology family**, not by project: `java`, not the one app that
   motivated it. Project-specific detail (directories, markers, exact registration classes)
   belongs to the project's capability notes, not the policy.
4. **A new stack is one file.** Add it under `stacks/`, list its id in the config template's
   `stack.policy:` comment, and extend `check.sh`'s file list. The core does not change — a
   Python or .NET policy is the same five sections with different answers.
5. **A project may ship its own policy** — a company-internal stack, a legacy framework — by
   pointing `stack.policy:` at a document that follows this contract. The contract is the
   interface; the shipped policies are just instances of it.
6. **A policy is data, not law.** It changes without a decisions-register entry, because it
   describes a technology, not a decision the project made. Changing *which* policy applies
   is a project decision and does need one.

## How the rungs use a policy

The ladder in `HARNESS.md` names slots; the policy fills them.

| Rung | Slots filled | What the policy answers |
|---|---|---|
| C0 — verify command | 1 | the gate command, and how its budget is recorded |
| C1 — capability spec | — | stack-neutral: scope and acceptance criteria, no mechanism |
| C2 — component wiring | 2 | how the capability becomes components the app runs |
| C3 — evaluation pins | 3 | how metric rows are computed, seeded, and asserted |
| C4 — demo flow | 4 | how the runnable flow ships with portable paths |
| C5 — environment pins | 5 | what this family's dependencies bite with — the hazards to record |
| C6 — docs + catalogue | 4 | where the flow's how-to-run and expected outputs are written up |

## Shipped policies

| id | family | state | file |
|---|---|---|---|
| `java` | JVM desktop applications (Swing/AWT/SWT/JavaFX, Maven/Gradle) | working — drawn from the rml-studio adoption, generalized to the family; correct it with a real run | [`java.md`](java.md) |

## Adding one

Copy the shape of an existing policy, fill all five sections for your stack, add the id to the
config template's `stack.policy:` comment, and extend `check.sh`'s file list. Nothing in the
core changes — that is the whole point of the contract.

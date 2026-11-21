# Stack policy — `java`

**Applies to:** JVM desktop applications — Swing/AWT/SWT/JavaFX on a supported JDK, built with
Maven (or a Gradle equivalent of the commands below). Family-generic: the project's own tree,
fixtures and root-marker conventions fill in the project-specific parts; nothing here assumes
a particular project's layout.

Selected with `stack.policy: java` in `omh.config.yaml`. The five section headings below are
the contract from [`../README.md`](../README.md).

## 1. Build and verify command

The Maven test suite is the one gate: `mvn -B verify`, or the project's repo-local equivalent
(wrapper script, profile activation, extra flags) — whatever the project already trusts,
recorded verbatim in the config's `verify_command`. The budget is recorded on the first run
and defended from then on. Integration probes bind to Maven failsafe under `*IT` naming so
`package` stays engine-free — an engine-dependent probe is never in the default build's
critical path.

## 2. Component wiring

A capability lands as new component classes in the app's component package hierarchy, each
emitting the runtime's own command/statement form. The registration point is named by the
project's own palette/factory — the single place new components are declared and the app
discovers them. The capability note's Components planned table records the exact registration
class; "somewhere in the wiring" is not a scope.

## 3. Evaluation pins

JUnit probes assert the recorded metric values within their recorded tolerances at fixed
seeds; each probe row carries its reproducing command — the exact invocation, seed included.
Engine-dependent probes are failsafe-bound (`*IT`), never surefire: a metric that needs a
running engine must not be able to join the fast gate by accident. A number outside its
tolerance fails the probe, and the probe fails the tranche (E5).

## 4. Demo flow

A shipped flow runs from the project's own demo tree: the flow and its document fixtures are
committed there, and every reference uses portable relative paths resolved by the app's own
root marker (the mechanism the app already uses to find its install/documents root) — never an
absolute path. The catalogue row records the run command and the expected outputs; a flow that
only runs on the machine that built it is not done.

## 5. Hazards

- **Out-of-process engine lifecycle in CI.** A probe suite that drives an engine in a separate
  process lives and dies by start / health-check / teardown order — fail loudly on a missed
  health-check, and always tear down in a `finally`, so a red probe cannot leak a process into
  the next one.
- **Headless-UI assumptions.** A JVM in CI has no display; UI-touching probes must set headful
  mode deliberately (and `xvfb` where needed), or they fail obscurely rather than clearly.
- **Vendored dependency repos.** A project that builds against a vendored or repo-local
  dependency set carries its `-Dmaven.repo.local`-style flags in the config's `verify_command`
  verbatim — the gate must run identically on every machine, not rely on a developer's
  `settings.xml`.
- **Stochastic outputs.** Anything that trains or samples is seeded before it is timed or
  scored — seed at the boundary, and let the seed travel in the pin row's reproducing command;
  a bare unseeded source of randomness in a probe is a defect.

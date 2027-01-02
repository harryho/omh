# Bug-class manifest — every class the family gates guard, with its reproduction

Each class here was actually found — in the repo, or in a review of a change to it (the two
attribution classes came from the second reader of the attribution change, 2 Jan 2027, before it
landed). A new class found by a review or a run adds a row here and a check in
`tools/check-consistency.sh`; a class that cannot be a scripted check names the review that guards
it instead.

| Class | The defect as found | Caught by | Reproduction |
|---|---|---|---|
| `false-ok-replay` | `tools/replay-plan.sh` printed OK with zero commits or a skipped patch (missing manifest; stdin-draining gate; subdirectory run) | role D, rounds 1–2 | throwaway repo: replay with no manifest / a `cat >/dev/null` gate / from `sub/` — all must STOP; see `replay-plan.sh`'s header |
| `adapter-disagreement` | rewrite's DSH.md described silent model substitution while the config's binding check said stop | role D round 1 (M3) | c2: every adapter of a harness carries the binding check + delta read |
| `role-bullet-drift` | the A-row required readers to differ from A's model while the per-role Model bullets still said only B | role D round 3 (m-a) | c3: the duty appears in the author row AND the reviewer bullets |
| `undefined-enum` | `binding_check: stop \| warn` — `warn` had no defined behaviour anywhere | role D round 2 (N9) | c4: every multi-value enum value appears in the harness docs |
| `dangling-gate-ref` | a template or adapter naming a gate the HARNESS never defines | checker design (c5) | c5: strip model names and milestone placeholders, then every id resolves |
| `dangling-template-ref` | a close note naming TEMPLATE-sitting.md that does not exist | checker design (c6) | c6: every referenced template file exists |
| `unknown-config-key` | `binding_check`/`areas` were trusted documentation nothing machine-checked | session finding | c7: every config key is validator-read or whitelisted |
| `checker-that-doesnt-fail` | c4's enum regex matched zero lines (the `\|` sits in the comment), and its pipeline subshell dropped `fail=1` — a FAIL that printed but exited green | role D on the checker itself | the bite test: inject `\| zzz` into binding_check → the checker must exit 1 |
| `self-referential-definition` | c4 searched the config itself, so an injected value was "defined" by its own declaration — vacuously green | found while fixing the bite test | c4 excludes omh.config.yaml from its definition search |
| `parser-case-loss` | a parser rewrite dropped the bare-item case from the regression set and shipped a NameError crash | the v0.2.0 run review (§4.1.1) | `parser-fixture.sh` — nine cases, every rewrite of the parser must pass all nine |
| `version-pin-drift` | modernize config v0.1.0 vs VERSION v0.1.1; upgrade config v0.1.1 vs VERSION v0.1.2 — found by this checker's first run | c1 (first run, 2027-01-01) | c1: config pin == VERSION |
| `attribution-clause-drift` | a harness's ROLES.md could carry its own Attribution wording, or drop the section, while every gate stayed green | second reader (attribution review, 2027-01-02) | c9: the clause is identical in every harness's ROLES.md, RULES.md states the law, and every clause points at it |
| `attribution-gate-unbiteable` | the new attribution gate's bite test was wired to nothing, so nothing proved the gate still bit — the `checker-that-doesnt-fail` class, for the new checker | second reader (attribution review, 2027-01-02) | `tools/fixtures/consistency/attribution-fixture.sh` — every case asserts the checker's exact exit status, and the fixture reports its own case and repository counts; the family gate runs it, so a gate that stops biting fails the family gate |

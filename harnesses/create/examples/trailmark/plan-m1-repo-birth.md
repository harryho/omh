# M1 — Implementation Plan

| | |
|---|---|
| **Author** | A · `zai-anthropic` · glm-5.3 · 22 Nov 2026 (fictional) |
| **Milestone** | M1 — repo birth |

> **Approval:** 22 Nov 2026 (fictional) — approved by the human; no build before this line is filled

**Spec:** `spec-v1.md` · **Est. effort:** one focused day · **Touched areas:** the empty tree — everything is new
**Verification this plan leaves green:** `scripts/verify.sh` — pinned here, at first planning, never at adoption

> **For the builder (B):** execute task by task. Steps use checkbox (`- [ ]`) syntax. Never
> guess where a question was owed — see the Clarifications appendix.
>
> **M1 is repo birth.** Milestone M1 of a create run is repo birth and must instantiate the
> repo-birth checklist — version control, CI, a development environment, the walking
> skeleton, green tests, the agent-instructions file — before any other milestone's work builds
> on it.

## Global constraints

- DR-1 (architecture, binding): SPA client + map/timeline service · on-device capture store
  primary · queued relay sync — every M1 file lives inside that spine.
- DR-2 (stack, binding): SPA framework current LTS · service runtime current stable on a
  hosted VM · relational store current major · embedded on-device store current stable.
- Hosting constraint (binding): one small VM inside the token monthly cap — M1 ships no
  paid services.
- Inventory dispositions: all five capability rows are `build` (intent brief §Capabilities).

## Test story

Mandatory. A plan with no test story is not a plan (the unit / functional / coverage / live /
manual layers, what each proves, and which commands CI or the operator actually run — the
verification commands are pinned here, at first planning):

| Layer | What it proves | Where |
|---|---|---|
| **Unit** | the skeleton's store module — first test `skeleton_store_roundtrips_one_trip` proves an entry survives a store round-trip | runs under `scripts/verify.sh` |
| **Functional** | the walking skeleton end to end — `walk_one_stored_trip_end_to_end` proves one page renders one stored trip | CI runs `scripts/verify.sh` on every push to main |
| **Coverage** | threshold off at M1 — the skeleton proves the spine, not breadth; policy recorded here so silence is explained | n/a |
| **Live** | none in M1 — no requirement's actor is external in v1, so no live leg is owed; the layer stays in the table so its absence is explained | n/a |
| **Manual** | a family member opens the served page in a browser and sees the stored trip — listed as manual, verified at the milestone review | manual, G9 |

### Task 1: repo plumbing — version control, layout, README + licence

**Files:**
- Create: `README.md` — first screen: what trailmark is, the one-command dev environment
- Create: `LICENSE` — permissive MIT licence
- Create: `AGENTS.md` — the agent instructions file, seeded from the project-rules template (the comment law included)
- Create: `app/`, `service/`, `store/`, `scripts/`, `ci/` — the directory skeleton the spine implies: `app/` the SPA client, `service/` the map/timeline service and relay endpoint, `store/` the on-device store module, `scripts/` the two commands below, `ci/` the pipeline definition

**Interfaces:**
- Consumes: nothing — the tree is empty
- Produces: the layout every later task files into; `scripts/bootstrap.sh` as the one dev-env command; `AGENTS.md` as the repo's binding agent instructions
- Test story for this task: ships no logic — plumbing only (layout, README, licence, bootstrap, agent instructions), so no failing-test step; one sentence per the plan law

- [ ] **Step 1:** Initialise version control — the VCS binary's standard init, first commit on the main branch (fictional run; the exact command is whatever the bound toolchain pins) — expected: an empty repository, history starting at birth.
- [ ] **Step 2:** Create the layout above with one-line README stubs per directory — content complete (see Files).
- [ ] **Step 3:** Write `scripts/bootstrap.sh` — content: fetches the pinned toolchain, installs the client and service dependencies from their lockfiles, prepares a throwaway local store, and prints the one line that starts the dev environment. One documented command, no second undocumented step.
- [ ] **Step 4:** Write `AGENTS.md` — content: the project rules template filled in — the bound spine and stack from the decision record, the comment law, the spec → plan → build order, commit per task, evidence labels, and the vendoring condition.
- [ ] **Step 5:** Commit — `docs(m1): repo birth — layout, readme, licence, agent instructions, bootstrap`

### Task 2: CI and the verification entry point

**Files:**
- Create: `scripts/verify.sh` — content: run the store unit tests, then the skeleton functional test; exit non-zero on the first failure
- Create: `ci/pipeline.yml` — content: on every push to main, run `scripts/verify.sh`; publish the log; no other trigger

**Interfaces:**
- Consumes: `scripts/bootstrap.sh` (Task 1) for a reproducible CI environment
- Produces: the gate every later commit must pass; the CI URL recorded in the repo README

- [ ] **Step 1:** Write a failing functional test `walk_one_stored_trip_end_to_end` — content:

```text
test "walk_one_stored_trip_end_to_end":
  given a fresh throwaway store seeded with one trip named "first walk"
  when the service renders the trip page
  then the page body contains the trip name, its single entry, and the entry's photo reference
```

- [ ] **Step 2:** Run `scripts/verify.sh` — expected: FAIL — the service has no trip page yet.
- [ ] **Step 3:** Wire the pipeline: `ci/pipeline.yml` runs `scripts/bootstrap.sh` then `scripts/verify.sh` on main — content complete (see Files).
- [ ] **Step 4:** Commit — `ci(m1): pipeline green-empty — verify runs, fails on the missing skeleton`

### Task 3: the walking skeleton — one page, one stored trip, end to end

**Files:**
- Create: `store/trip-store` — content: put/get one trip with entries and photo references; the on-device store module behind the spine
- Create: `service/trip-page` — content: render one trip's name, entries and photo references as the skeleton page
- Create: `app/trip-view` — content: the SPA route that fetches and displays the rendered trip

<!-- Modules are named without extension: source form follows DR-2's bound runtime. -->

**Interfaces:**
- Consumes: DR-2's bound components (embedded store, service runtime, SPA framework — current stable/LTS majors)
- Produces: the skeleton page every later capability (relay sync, map, timeline, photos) extends

- [ ] **Step 1:** Write the failing unit test `skeleton_store_roundtrips_one_trip` — content:

```text
test "skeleton_store_roundtrips_one_trip":
  given a trip with one entry and one photo reference
  when the entry is stored and read back
  then the round-trip is byte-identical
```

- [ ] **Step 2:** Run `scripts/verify.sh` — expected: FAIL — the store module does not exist.
- [ ] **Step 3:** Implement `store/trip-store` minimally — put/get with byte-identical round-trip, nothing more.
- [ ] **Step 4:** Run `scripts/verify.sh` — expected: still FAIL at the functional test (page missing), unit green.
- [ ] **Step 5:** Implement `service/trip-page` and `app/trip-view` minimally — one page, one stored trip, end to end.
- [ ] **Step 6:** Run `scripts/verify.sh` — expected: PASS — both tests green.
- [ ] **Step 7:** Push and observe CI green on main — the run link recorded in this file's close-out row.
- [ ] **Step 8:** Commit — `feat(m1): walking skeleton — one page renders one stored trip, green in ci`

<Repeat per task in later milestones. Every step carries its complete content — "add
appropriate handling" is a plan failure, not a step. C reviews this plan against the spec at
G6.5; a FAIL returns to G6.>

## Appendix — Clarifications (B → A)

| # | Question (B) | Answer (A — binding) | Date | Sections affected |
|---|---|---|---|---|
| 1 | Does the walking skeleton page show photo thumbnails, or only the photo reference? | Reference only — capture and storage are the spine at M1; thumbnails are M2 work (recorded as spec D1) | 22 Nov 2026 (fictional) | Task 3, review scope |

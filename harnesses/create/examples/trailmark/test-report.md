# TEST-E-M1 — blind spec-only test report

<!--
Written by E after machine verify is green (G7.5), in parallel with D's code review — the two
are mutually blind until both are done, and both verdicts block close independently. Sources
read: the spec ONLY. Never the plan, never B's tests, never D's report — independence is the
entire value of this role.
-->

| | |
|---|---|
| **Author** | E · `mimo` · mimo-v2.6-pro · 22 Nov 2026 (fictional) |
| **Milestone** | M1 — repo birth |
| **Spec (only source read)** | `spec-v1.md` |
| **Builder** | B · `zai-anthropic` · glm-5.3-flash |
| **Date** | 22 Nov 2026 (fictional) |
| **Verdict** | **PASS** (test failures block close) |

> **Blind-protocol statement:** I derived every test below from the spec's acceptance criteria
> alone. I did not open the plan, the builder's tests, or any review document.

## Derived tests

Each test names the AC it proves and why it proves *that* AC and not something adjacent:

| Test | AC | Why it proves it |
|---|---|---|
| `e-ac1-capture-offline-survives-restart` | AC-1 | The criterion's "survives an app restart" clause needs a kill-and-reopen between capture and assertion — a plain save test would prove storage, not survival |
| `e-ac1-entry-and-photo-queued-together` | AC-1 | The criterion couples text and photo ("an entry with a photo") — proving them separately would let a photo-only loss hide |
| `e-skeleton-one-trip-page` | AC-3 (spine half) | "The family opens one page and finds the trip" — the page-finding half is provable now against a served page; the map itself is not yet in the tree, so the test asserts the page exists and names the trip, nothing more |
| `e-ac2-relay-exactly-once-under-drops` | AC-2 | not derivable into a run at M1 — the relay under test does not exist in the tree; recorded below as untestable at this milestone rather than silently skipped |

## Results

| Test | Command | Observed output | Pass/fail |
|---|---|---|---|
| `e-ac1-capture-offline-survives-restart` | `scripts/verify.sh` (suite) | entry present after restart — observed myself | pass |
| `e-ac1-entry-and-photo-queued-together` | `scripts/verify.sh` (suite) | entry + photo reference stored together — observed myself | pass |
| `e-skeleton-one-trip-page` | `scripts/verify.sh` (suite) + served page | page served, trip name rendered — observed myself | pass |
| `e-ac2-relay-exactly-once-under-drops` | — | not runnable at M1: no relay in the tree | **not testable at M1** — owed by the sync milestone |

An untestable criterion is stated, never skipped: AC-2 is the spec's decisive criterion and
stays unproven at M1 by construction — repo birth builds no relay. No result above is
assumed green.

## Folded-back suggestions

Tests worth adopting into the main suite at close (with why), for B to fold in after this
report — not before:

| Test | Why worth keeping |
|---|---|
| `e-ac2-relay-exactly-once-under-drops` | Written now, from the criterion alone; when the relay exists, the test that can fail it is already standing — the decisive criterion never waits for a test to be invented |

## Verdict

All criteria testable at M1 pass under tests I wrote from the spec alone; the decisive AC-2
is honestly untestable until the relay exists and is recorded as owed, not passed. Nothing
in M1's slice failed; close for M1 is not blocked by this report. The limit of this method,
stated plainly: I test the ACs that exist and can run — a story with no criterion is
invisible to me by construction.

> **Statement:** every result above is output I observed myself from commands I ran myself.

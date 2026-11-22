# HANDOFF — trailmark: create ends, enhance continues

<!--
Written at v1, at G9, before create's contract ends. One row per shipped capability — the
next member's starting state, seeded from the final inventory. Post-v1 capability work
belongs to enhance, continued under ledger discipline instead of starting over.
-->

| | |
|---|---|
| **Author** | A · `zai-anthropic` · glm-5.3 · 22 Nov 2026 (fictional) |
| **Project** | trailmark — graduated at v1, 22 Nov 2026 (fictional) |
| **Sources** | final inventory (close-note-v1.md, inventory update) · close note · decision record |

## Capability ledger seed

The next member's starting state — one row per shipped capability:

| Capability | Demo path | Acceptance pointer |
|---|---|---|
| offline capture (trip entries with no signal) | capture screen in the client; `e-ac1-capture-offline-survives-restart` in the suite | AC-1 · V1-1 |
| relay sync (queued, exactly-once under drops) | relay run from the service; `e-ac2-relay-exactly-once-under-drops` in the suite | AC-2 · V1-2 |
| shared map view | the family page's map — the page a family member opens | AC-3 · V1-3 |
| shared timeline view | the family page's timeline | AC-4 · V1-4 |
| photo notes on entries | capture a photo offline, sync, see it attached | AC-5 · V1-5 |

A capability without a demo path is not shipped — it does not get a row.

## Where the state lives

| Artifact | Path | What the next member owes it |
|---|---|---|
| Final inventory | `close-note-v1.md`, §Inventory update | the five capability rows above; dispositions are history, not suggestions |
| Close note (v1) | `close-note-v1.md` | the AC walk and the accepted deviation the ledger inherits |
| Decision record | `decision-record.md` | architecture and stack as bound at G4 — changed only in place, with a date |
| Intent brief | `intent-brief.md` | the capability rows' origin; zero references declared — no reference debt inherited |

This note seeds the next member's capability ledger verbatim; the ledger then governs, and
create is done.

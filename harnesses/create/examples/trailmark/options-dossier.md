# DOSSIER — the trailmark option field

<!--
Assembled by A's synthesis pass at G2 from three options authored blind — each in its own
fresh launch on the intent brief alone, never shown another option. Divergence is forced on
the architecture pattern plus a named spine decision. O3 was disqualified by the jury (E7,
hosted store vs the no-signal constraint) and returned to G2; it was reworked the same day as
O3′ and re-scored — the original O3 block and matrix row are retained for the record. No
stack binds here: candidates name stacks, only the decision gate binds.
-->

| | |
|---|---|
| **Author** | A (synthesis) · `zai-anthropic` · glm-5.3 · 22 Nov 2026 (fictional) |
| **Options** | 3 — O1, O2, O3; +O3′ after the E7 rework |
| **Divergence axis** | architecture pattern + spine: on-device single process vs request-response vs event-driven |
| **Intent brief** | `intent-brief.md` — the only intake the options were authored on |

## Option O1 — local-first monolith

A modular monolith installed on the hiker's device, owning its data locally.

**Architecture pattern:** modular monolith — one deployable, internally modular

## Spine decisions

One named decision per axis — the spine the whole build inherits.

| Spine axis | Named decision |
|---|---|
| Process model | on-device single process — capture, storage and views run in one installed app |
| Data flow | local store primary — the device's own store is the source of truth; nothing upstream exists |
| Deployment shape | desktop-first installable app — shipped as an installer, updated at the user's pace |

**Stack (with versions):** every component with its version — candidates, not bindings.

- installable desktop runtime — current stable major
- embedded single-file local store — current stable major
- native UI toolkit of that runtime — the runtime's bundled current version

**Trade-offs:** buys absolute offline independence and zero hosting; costs a family story —
a device-local app does not, by itself, show anyone anything.

**Risks:** the single-user assumption quietly hardens into the data model; file-based sync,
if bolted on later, becomes merge complexity nobody priced.

**constraint fit:** satisfies the no-signal constraint absolutely; strains the family
map/timeline rows, which it treats as an afterthought.

**effort/complexity:** build weight sits in the UI and local store; no server to operate.

**Best-fit-if:** the project is single-user-first and the family view is genuinely a later
want — per-option best-fit-if is the only guidance this dossier gives.

## Option O2 — client-server web

A web app the whole family opens in a browser, served from one hosted machine.

**Architecture pattern:** client-server — SPA front end over a request/response service

## Spine decisions

| Spine axis | Named decision |
|---|---|
| Process model | request-response — every interaction is a request the service answers |
| Data flow | server primary — the hosted relational store is the source of truth |
| Deployment shape | hosted VM — one machine, always on, the family's entry point |

**Stack (with versions):**

- SPA framework — current LTS major
- service runtime — current stable major on the VM
- relational store — current major, hosted on the same VM

**Trade-offs:** buys the family story natively — one URL, everyone sees the trip; costs an
always-on server against the token monthly cap, and offline capture needs deliberate
client-side work.

**Risks:** offline capture bolted onto a request/response spine is the classic wedge — half
the app believes in the server, half in the cache; the VM must stay inside the hosting cap.

**constraint fit:** fits the hosting cap with a small VM and the family rows natively;
strains the no-signal capture row unless the client owns a real offline mode.

**effort/complexity:** two ends to build and one machine to operate; the offline mode is the
hard part.

**Best-fit-if:** the family view is the product's centre and trail connectivity is sporadic
rather than absent.

## Option O3 — static-first with functions

A static app with event-driven functions behind it, state kept in a hosted managed store.

**Architecture pattern:** static-first — static assets plus event-driven functions

## Spine decisions

| Spine axis | Named decision |
|---|---|
| Process model | event-driven — functions fire on events; nothing runs between them |
| Data flow | managed-services primary — the hosted managed store is the source of truth |
| Deployment shape | static hosting + function slots — scale-to-zero behind a global edge |

**Stack (with versions):**

- static app build — current stable major
- functions runtime — provider's current stable major
- hosted managed store — provider's current stable major

**Trade-offs:** buys near-zero hosting cost inside the token cap and no machine to tend;
costs the constraint that matters most — a hosted store is unreachable from a trail.

**Risks:** the hosted store is not an implementation detail, it is the spine: with no
signal there is no store, so capture — the first must row — has nowhere to land.

**constraint fit:** fits the budget rows; defeats the no-signal constraint at the data layer.

**effort/complexity:** least to stand up; the gap is in the constraint it cannot meet.

**Best-fit-if:** every participant is online whenever the app is used — which the intent
brief's connectivity row rules out.

## Option O3′ — static-first with optional sync relay *(rework after E7)*

*(Added 22 Nov 2026 (fictional) after J1's disqualifying concern returned O3 to G2. The
rework keeps the static-first spine and moves the source of truth on-device; the hosted
store becomes an optional relay target, not the primary.)*

A static app that stores on-device and, when signal exists, drains a queue through an
optional relay into the family's hosted view.

**Architecture pattern:** static-first — static app, on-device store, optional relay

## Spine decisions

| Spine axis | Named decision |
|---|---|
| Process model | event-driven capture, queued relay — capture fires locally; sync is a background event |
| Data flow | on-device store primary; hosted store receives via the optional relay |
| Deployment shape | static hosting + a relay endpoint — nothing always-on except the family's view |

**Stack (with versions):**

- static app build — current stable major
- on-device embedded store — current stable major
- relay endpoint + hosted store — current stable majors

**Trade-offs:** keeps the near-zero hosting bill; the relay is one more moving part, and the
family view is only as fresh as the last relay window.

**Risks:** queue semantics — a dropped mid-upload sync must retry without loss or
duplication; that is exactly the acceptance criterion the spec has to carry.

**constraint fit:** no-signal capture satisfied (local store); family rows satisfied
eventually, not instantly.

**effort/complexity:** the relay's retry/exactly-once behaviour is where the weight sits.

**Best-fit-if:** offline capture must be guaranteed but the family view can wait for a relay
window.

## Comparison matrix

Options × the six rubric dimensions, plus the spine column the options diverge on. Cells
record what the jury will score against; they record no scores and name no winner.

| Option | constraint fit | requirement coverage | build risk | operate/evolve risk | effort/complexity | reference-requirement fit | Spine |
|---|---|---|---|---|---|---|---|
| O1 | no-signal: absolute | family rows strained | low — one app | low — nothing hosted | UI + local store | N/A — no references | on-device single process / local store primary |
| O2 | no-signal: strained | family rows native | the offline wedge | one VM to tend | two ends + offline mode | N/A — no references | request-response / server primary |
| O3 | no-signal: defeated at the store | partial | low | scale-to-zero | least to stand up | N/A — no references | event-driven / managed-services primary |
| O3′ *(rework)* | no-signal: met, family eventual | full via relay | queue semantics | relay to watch | retry/exactly-once | N/A — no references | event-driven capture, queued relay / on-device primary |

reference-requirement fit applies when the intent brief declares references; with none, the
column is N/A by rule, not by omission. O3's row is retained for the record after its E7
return; O3′ replaces it in scoring.

**Synthesis note:** no single-winner recommendation appears anywhere in this dossier.
Ranking belongs to the jury (G3); the decision belongs to the human at the decision gate
(G4), and the jury verdict is advisory.

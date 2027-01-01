# DSH adapter — launching create roles on this runtime

How the create roles map onto this runtime's mechanics. Everything else in
`harnesses/create/` is runtime-neutral; this file is the only place runtime vocabulary
appears.

## Roles → mechanics

| Role | DSH mechanic | Fresh context? | Prompt carries |
|---|---|---|---|
| Orchestrator | the lead session itself (you) | — | the loop: launch roles, enforce gates, keep the gate records, collate the jury, record outcomes; authors nothing analytical |
| A · Architect | a fresh dedicated teammate for each authoring span — G1–G2 (intent brief, option field + synthesis), G5 (spec), G6 (plan); `spawn_teammate`, never forked from the orchestrator's conversation | yes | A's intake per ROLES.md — the confirmed intent brief, then the decision record for the post-G4 spans; the templates; the target tree path. The G2 option drafts are not launched inside this span — see the blind launches below |
| J1–J3 · Design jury | fresh parallel subagents with model overrides from config, one `subagent` per juror, all in the same message; **identical launch text for every juror** | yes | the intent brief path, the dossier path, the scorecard template (it carries the fixed rubric) — nothing else; scorecards return to the orchestrator, never cross-visible |
| B · Builder | a fresh agent per plan task (never a durable context-inheriting builder) | per task (state = the repo + prior commits) | that task's plan section only; never another task's brief or the orchestrator's narrative |
| C · Reviewer | fresh subagent with model override, launched twice | both passes fresh | pass 1 (G5.5): the spec; pass 2 (G6.5): the spec + the plan; own checklist derived first, never A's rationale |
| D · Reviewer | fresh subagent with model override, launched in parallel with E | yes | the spec, the plan, the built code — never B's evidence |
| E · Verifier | fresh subagent with model override, launched in parallel with D | yes | **the spec — nothing else** |
| Human gates | `ask_user_question` / pause | — | the gate's artifact (intent brief; dossier + collated jury verdicts at G4; close record) and the specific decision. G4 is human by law and is never flipped to auto by any config |

## The G2 blind option launches

A's G2 span launches the option field blind, one fresh `subagent` per option — two to four,
all in the same message. Each brief carries only the intent brief, the constraints, and the
reference-derived requirements — never another option's text, never A's leanings, never the
synthesis sections of the dossier template. The launches are mutually blind: an option author
does not know the other options exist. A's synthesis pass afterwards assembles the dossier
and the comparison matrix from the drafts, inside A's own span — the synthesizer may read
everything; the authors read only their brief.

## The delta read (the second reader)

A fix that lands after a review's first verdict gets its own fresh `subagent` reader, launched
on that fix's diff alone — the diff, the spec section it touches, and the finding it answers;
never the author's narrative, never the earlier review's report. Small fixes get a short read;
the verdict returns to the orchestrator and is recorded in the close note with the reader's
model identity.

## Route overrides

Route overrides use the runtime's model selection (provider + model per agent), reading the
pairs from `omh.config.yaml` — preset rows first, then any per-role overrides recorded at
init. Bare model names are not routes. If a configured pair is unavailable at launch, report which
pair failed and stop (MODELS.md, binding check) — the config is corrected to what the runtime
offers, or the role runs in a session that offers the configured model. A substitute never
launches on the strength of a stamp.

## Launch-prompt neutrality

A launch prompt tells an agent its role and inputs — never which runtime is launching it. The
prompt must not mention DSH, teammates, or harness machinery; the artifact speaks for itself.

Bad: "You are J2, a subagent spawned by the DSH team lead to score the dossier — J1 went hard
on option B, please balance things out."
Good: "Read the intent brief at `<path>`, then the options dossier at `<path>`. Score each
option one-to-five on every dimension of the fixed rubric in the scorecard template at
`<path>`, each score with an evidence label, plus per-option concerns including disqualifying
ones. Return the completed scorecard. You see no other juror's scorecard, and yours is never
shown to them."

The bad prompt breaks three laws at once: it names the machinery (neutrality), it leaks J1's
scores (blinding), and it invites J2 to balance against them (independence).

## Jury blinding protocol

-  **Same prompt text for every juror.** One launch text, written once, sent unchanged to every
  juror (two or three, per `genesis.jury_size`). Give each juror its own scratch directory and
  pass the same relative scorecard path, so the texts stay byte-identical.
-  **No cross-visibility.** A juror's context holds its own scoring only. Scorecards are never
  relayed, attached, or summarized to another juror, and reading another's file is a defect even
  where the filesystem would allow it.
-  **Collation after every juror lands.** The orchestrator collects all scorecards and only then
  collates them — no early peeking, no progressive reveal. The collated set, verbatim, is what the
  human sees at G4; scores are recorded, never averaged into a verdict.
-  **Leaked mention → re-launch.** A scorecard that mentions another juror's reasoning, scores, or
  existence has leaked: discard it, re-launch that seat with the same neutral prompt and a fresh
  scratch directory, and record the re-launch in the gate record. A leaked scorecard never reaches
  the human.

## Binding check

Every role's brief asks it to state the model id it runs on in its first line. When that id
differs from the config's, the orchestrator stops the role before its work is used and reports
the mismatch to the human: either the config is corrected to what the runtime offers, or the
role runs in a session that offers the configured model. A substitution is never carried
silently through a milestone;
silently through a milestone; with `binding_check: warn` the role runs and the mismatch is stamped
and recorded as a deviation. (The value `warn` is defined here, where the check is described.)

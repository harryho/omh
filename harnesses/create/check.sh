#!/usr/bin/env bash
# check.sh — create harness gates (v0.1.0).
# Run from repo root. Family-level structure is gated by tools/check-family.sh.
set -u
cd "$(dirname "$0")/../.." || exit 1   # repo root
R=harnesses/create
fail=0
say() { printf '%s\n' "$*"; }
bad() { say "FAIL $*"; fail=1; }

# --- AC-1: deliverables exist ---
for p in \
  "$R/HARNESS.md" "$R/ROLES.md" "$R/README.md" "$R/MODELS.md" "$R/VERSION" \
  "$R/templates/TEMPLATE-intent-brief.md" "$R/templates/TEMPLATE-options-dossier.md" \
  "$R/templates/TEMPLATE-jury-scorecard.md" "$R/templates/TEMPLATE-decision-record.md" \
  "$R/templates/TEMPLATE-spec.md" "$R/templates/TEMPLATE-plan.md" \
  "$R/templates/TEMPLATE-review-C.md" "$R/templates/TEMPLATE-review-D.md" \
  "$R/templates/TEMPLATE-test-report.md" "$R/templates/TEMPLATE-close-note.md" \
  "$R/templates/TEMPLATE-inventory.md" "$R/templates/TEMPLATE-repo-birth-checklist.md" \
  "$R/templates/TEMPLATE-handoff-note.md" \
  "$R/templates/omh.config.yaml" \
  "$R/init/INIT.md" "$R/adapters/DSH.md" \
  "$R/examples/trailmark/omh.config.yaml" \
  "$R/examples/trailmark/intent-brief.md" \
  "$R/examples/trailmark/options-dossier.md" \
  "$R/examples/trailmark/jury-scorecard-j1.md" \
  "$R/examples/trailmark/jury-scorecard-j2.md" \
  "$R/examples/trailmark/jury-scorecard-j3.md" \
  "$R/examples/trailmark/decision-record.md" \
  "$R/examples/trailmark/spec-v1.md" \
  "$R/examples/trailmark/plan-m1-repo-birth.md" \
  "$R/examples/trailmark/review-c-spec.md" \
  "$R/examples/trailmark/review-c-spec-2.md" \
  "$R/examples/trailmark/review-d-code.md" \
  "$R/examples/trailmark/test-report.md" \
  "$R/examples/trailmark/close-note-v1.md" \
  "$R/examples/trailmark/handoff-note.md"; do
  [ -f "$p" ] || bad "ac1: missing $p"
done
grep -q "v0.1.0" "$R/VERSION" || bad "ac1: create VERSION is not v0.1.0"

# --- law markers: the contract (SPEC-CRT-1 AC-3/AC-4) ---
grep -q 'decision gate is human by law' "$R/HARNESS.md" || bad "ac3: HARNESS.md missing the always-human decision gate"
grep -q 'cannot be configured to auto' "$R/HARNESS.md" || bad "ac3: HARNESS.md missing the non-configurable gate rule"
grep -q 'references inform requirements, never constrain design' "$R/HARNESS.md" || bad "ac3: HARNESS.md missing the reference law"
grep -q 'parity with a reference is never a goal' "$R/HARNESS.md" || bad "ac3: HARNESS.md missing the no-parity rule"
grep -q 'spine decision' "$R/HARNESS.md" || bad "ac3: HARNESS.md missing the forced-divergence spine rule"
grep -q 'E8' "$R/HARNESS.md" || bad "ac3: HARNESS.md missing E8 (option collapse)"
grep -q 'E9' "$R/HARNESS.md" || bad "ac3: HARNESS.md missing E9 (contradictory intent)"
grep -q '## Handoff to enhance' "$R/HARNESS.md" || bad "ac3: HARNESS.md missing the enhance handoff"
grep -q 'repo birth' "$R/HARNESS.md" || bad "ac3: HARNESS.md missing repo birth"
grep -q 'walking skeleton' "$R/HARNESS.md" || bad "ac3: HARNESS.md missing the walking skeleton"
grep -q '`intent`' "$R/HARNESS.md" || bad "ac3: HARNESS.md missing the intent gate"

# --- law markers: roles and the jury (SPEC-CRT-1 FR-4/FR-5) ---
grep -q '## Intake' "$R/ROLES.md" || bad "ac4: ROLES.md missing the Intake section"
for row in \
  '| A | the confirmed intent brief, the decision record' \
  '| B | the approved plan, task by task |' \
  '| C | the spec, then the plan |' \
  '| D | the spec, the plan, the built code |' \
  '| E | the spec — plus the live leg'"'"'s command and environment when the spec names a `live:` criterion |' \
  '| J1 | the intent brief, then the dossier |' \
  '| J2 | the intent brief, then the dossier |' \
  '| J3 | the intent brief, then the dossier |' \
  '| Orchestrator | launches, gates, records'; do
  grep -qF "$row" "$R/ROLES.md" || bad "ac4: intake row drifted or missing: $row"
done
grep -q 'the jury verdict is advisory' "$R/ROLES.md" || bad "ac4: ROLES.md missing the advisory-jury rule"
grep -q 'a juror never authors' "$R/ROLES.md" || bad "ac4: ROLES.md missing the author/grade separation"

# --- law markers: live-actor acceptance (a green gate is not a gate) ---
grep -q 'Live-actor acceptance' "$R/HARNESS.md" || bad "ac4: HARNESS.md missing the live-actor acceptance law"
grep -q 'E re-runs the leg' "$R/ROLES.md" || bad "ac4: ROLES.md missing E's live-leg re-run duty"
grep -q 'D checks the wiring' "$R/ROLES.md" || bad "ac4: ROLES.md missing D's live-leg wiring duty"
grep -q 'the live leg'"'"'s command and environment' "$R/ROLES.md" || bad "ac4: ROLES.md missing the live-leg intake row"
grep -q '`live:`' "$R/templates/TEMPLATE-spec.md" || bad "ac4: spec template missing the live: proof kind"
grep -q '| \*\*Live\*\* |' "$R/templates/TEMPLATE-plan.md" || bad "ac4: plan template missing the Live test-story layer"
grep -q 'model-output contract' "$R/templates/TEMPLATE-plan.md" || bad "ac4: plan template missing the model-output contract"
grep -q '## Live-leg acceptance' "$R/templates/TEMPLATE-close-note.md" || bad "ac4: close note missing the live-leg acceptance section"
grep -q '## Live leg' "$R/templates/TEMPLATE-test-report.md" || bad "ac4: test report missing the live-leg section"
grep -q '## Live-leg wiring' "$R/templates/TEMPLATE-review-D.md" || bad "ac4: code-review template missing the live-leg wiring section"
grep -q 'external-actor AC is `live:`' "$R/templates/TEMPLATE-review-C.md" || bad "ac4: spec-review template missing the live-proof check"
grep -q 'Diagnosis timebox' "$R/templates/TEMPLATE-project-rules.md" || bad "ac4: project rules missing the diagnosis timebox"
grep -q 'Live-actor tuning' "$R/templates/TEMPLATE-project-rules.md" || bad "ac4: project rules missing the live-actor tuning timebox"

# --- template markers ---
grep -q '## References annex' "$R/templates/TEMPLATE-intent-brief.md" || bad "ac3: intent template missing the references annex"
grep -q 'requirements only' "$R/templates/TEMPLATE-intent-brief.md" || bad "ac3: intent template missing the requirements-only declaration"
grep -q '## Spine decisions' "$R/templates/TEMPLATE-options-dossier.md" || bad "ac3: dossier template missing spine decisions"
grep -q '## Comparison matrix' "$R/templates/TEMPLATE-options-dossier.md" || bad "ac3: dossier template missing the comparison matrix"
grep -q 'best-fit-if' "$R/templates/TEMPLATE-options-dossier.md" || bad "ac3: dossier template missing best-fit-if guidance"
grep -q '## Rubric scores' "$R/templates/TEMPLATE-jury-scorecard.md" || bad "ac3: scorecard template missing rubric scores"
grep -q 'Disqualifying concern' "$R/templates/TEMPLATE-jury-scorecard.md" || bad "ac3: scorecard template missing disqualifying concerns"
grep -q 'Blind-intake statement' "$R/templates/TEMPLATE-jury-scorecard.md" || bad "ac3: scorecard template missing the blind-intake statement"
grep -q 'jury-overwritten\|jury-followed' "$R/templates/TEMPLATE-decision-record.md" || bad "ac3: decision template missing the jury follow/overwrite record"
grep -q '## Definition of v1' "$R/templates/TEMPLATE-spec.md" || bad "ac3: spec template missing definition of v1"
grep -q '## Architecture decision records' "$R/templates/TEMPLATE-spec.md" || bad "ac3: spec template missing ADRs"
grep -q '## Walking skeleton' "$R/templates/TEMPLATE-repo-birth-checklist.md" || bad "ac3: repo-birth checklist missing the walking skeleton"
grep -q 'green tests' "$R/templates/TEMPLATE-repo-birth-checklist.md" || bad "ac3: repo-birth checklist missing green tests"
grep -q 'capability ledger' "$R/templates/TEMPLATE-handoff-note.md" || bad "ac3: handoff template missing the capability ledger"
grep -q 'harness: create' "$R/templates/omh.config.yaml" || bad "ac2: config template does not name harness create"
grep -q 'type: reviewer' "$R/templates/omh.config.yaml" || bad "ac2: config template missing typed juror letters"

# --- law markers: adoption is stack-free (SPEC-CRT-1 AC-4/FR-9) ---
grep -q 'Stack-free by law' "$R/init/INIT.md" || bad "ac5: INIT.md missing the stack-free law"

# --- AC-6: example honesty + purity ---
grep -q 'FAIL' "$R/examples/trailmark/review-c-spec.md" || bad "ac6: example spec review missing its honest FAIL"
hits=$(grep -rniE "fxpa|gbpusd|rml|stockpad|stockplot|ledgerlite|ta-lib|irisskin" "$R/examples/trailmark" 2>/dev/null)
[ -n "$hits" ] && { say "FAIL ac6: real-run strings leaked into the fictional example:"; say "$hits"; fail=1; }
grep -q 'jury-overwritten' "$R/examples/trailmark/decision-record.md" || bad "ac6: example decision must overwrite the jury ranking"
grep -q 'Blind-intake statement' "$R/examples/trailmark/jury-scorecard-j1.md" || bad "ac6: example scorecard missing blind-intake statement"

# --- neutrality: runtime-neutral vocabulary (adapters/ excluded) ---
hits=$(grep -rnE "DSH|teammate|create_goal|workflow" \
  "$R/HARNESS.md" "$R/ROLES.md" "$R/README.md" "$R/MODELS.md" "$R/templates" \
  "$R/init" "$R/examples" 2>/dev/null)
[ -n "$hits" ] && { say "FAIL neutrality: runtime terms outside create adapters:"; say "$hits"; fail=1; }

if [ $fail -eq 0 ]; then say "OK: create check green"; fi
exit $fail

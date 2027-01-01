#!/usr/bin/env bash
# check.sh — rewrite harness gates (v0.2.0).
# Run from repo root. Family-level structure is gated by tools/check-family.sh.
set -u
cd "$(dirname "$0")/../.." || exit 1   # repo root
R=harnesses/rewrite
fail=0
say() { printf '%s\n' "$*"; }
bad() { say "FAIL $*"; fail=1; }

# --- AC-1: rewrite deliverables exist ---
for p in \
  "$R/HARNESS.md" "$R/ROLES.md" "$R/README.md" "$R/MODELS.md" "$R/VERSION" \
  "$R/templates/TEMPLATE-spec.md" "$R/templates/TEMPLATE-plan.md" \
  "$R/templates/TEMPLATE-review-C.md" "$R/templates/TEMPLATE-review-D.md" \
  "$R/templates/TEMPLATE-test-report.md" "$R/templates/TEMPLATE-close.md" \
  "$R/templates/TEMPLATE-source-inventory.md" "$R/templates/TEMPLATE-project-rules.md" \
  "$R/templates/TEMPLATE-sitting.md" "tools/replay-plan.sh" \
  "$R/templates/omh.config.yaml" \
  "$R/init/INIT.md" "$R/adapters/DSH.md" \
  "$R/examples/ledgerlite/source-inventory.md" \
  "$R/examples/ledgerlite/SPEC-LL-1-ledger-and-entries.md" \
  "$R/examples/ledgerlite/plans/LL-1-plan-excerpt.md" \
  "$R/examples/ledgerlite/review-C-SPEC-LL-1.md" \
  "$R/examples/ledgerlite/review-D-LL-1-r1.md" \
  "$R/examples/ledgerlite/review-D-LL-1-r2.md" \
  "$R/examples/ledgerlite/test-report-E-LL-1.md" \
  "$R/examples/ledgerlite/close-LL-1.md"; do
  [ -f "$p" ] || bad "ac1: missing $p"
done
grep -q "v0.2.0" "$R/VERSION" || bad "ac1: rewrite VERSION is not v0.2.0"

# --- AC-3: two-layer law markers in templates ---
grep -q "no file paths" "$R/templates/TEMPLATE-spec.md" || bad "ac3: TEMPLATE-spec.md missing 'no file paths'"
grep -q "no code" "$R/templates/TEMPLATE-spec.md" || bad "ac3: TEMPLATE-spec.md missing 'no code'"
grep -q "Test story" "$R/templates/TEMPLATE-plan.md" || bad "ac3: TEMPLATE-plan.md missing test story"
grep -q "Clarifications" "$R/templates/TEMPLATE-plan.md" || bad "ac3: TEMPLATE-plan.md missing Clarifications"

# --- law: live-actor acceptance (a green gate is not a gate) ---
grep -q 'Live-actor acceptance' "$R/HARNESS.md" || bad "law: HARNESS.md missing the live-actor acceptance law"
grep -q 'E re-runs the leg' "$R/ROLES.md" || bad "law: ROLES.md missing E's live-leg re-run duty"
grep -q 'Checks the live wiring' "$R/ROLES.md" || bad "law: ROLES.md missing D's live-leg wiring duty"
grep -q '`live:`' "$R/templates/TEMPLATE-spec.md" || bad "law: spec template missing the live: proof kind"
grep -q '| \*\*Live\*\* |' "$R/templates/TEMPLATE-plan.md" || bad "law: plan template missing the Live test-story layer"
grep -q '## 2. Live-leg acceptance' "$R/templates/TEMPLATE-close.md" || bad "law: close template missing the live-leg acceptance section"
grep -q '## 1. Live leg' "$R/templates/TEMPLATE-test-report.md" || bad "law: test report missing the live-leg section"
grep -q '## 2. Live-leg wiring' "$R/templates/TEMPLATE-review-D.md" || bad "law: code-review template missing the live-leg wiring section"
grep -q 'external-actor AC is `live:`' "$R/templates/TEMPLATE-review-C.md" || bad "law: spec-review template missing the live-proof check"

# --- law: ROLES.md must include the Intake section, one drifted-checkable row per role ---
grep -q "## Intake" "$R/ROLES.md" || bad "law: ROLES.md missing the Intake section"
for row in \
  '| A | the source inventory' \
  '| B | the approved plan, task by task |' \
  '| C | the spec, then the plan |' \
  '| D | the spec, the plan, the built code |' \
  '| E | the spec — plus the live leg'"'"'s command and environment when the spec names a `live:` criterion |'; do
  grep -qF "$row" "$R/ROLES.md" || bad "law: intake row drifted or missing: $row"
done

# --- AC-4: preset rows byte-equal to rewrite's self-contained MODELS.md ---
grep -qF '| **max-diversity** | `zai-anthropic` · glm-5.3 | `zai-anthropic` · glm-5.3-flash | `minimax-anthropic` · MiniMax-M3[1m] | `kimi` · kimi-k2.7-code | `minimax-anthropic` · MiniMax-M3.1-Flash |' "$R/MODELS.md" \
  || bad "ac4: max-diversity row drifts"
grep -qF '| **balanced** | `zai-anthropic` · glm-5.3 | `zai-anthropic` · glm-5.3-flash | `mimo` · mimo-v2.6-pro | `minimax-anthropic` · MiniMax-M3[1m] | `minimax-anthropic` · MiniMax-M3.1-Flash |' "$R/MODELS.md" \
  || bad "ac4: balanced row drifts"
grep -qF '| **budget** | `zai-anthropic` · glm-5.3-flash | `zai-anthropic` · glm-5.3-flash | `minimax-anthropic` · MiniMax-M3.1-Flash | `mimo` · mimo-v2.6-flash | `minimax-anthropic` · MiniMax-M3.1-Flash |' "$R/MODELS.md" \
  || bad "ac4: budget row drifts"

# --- AC-4b: config template is schema v2 with harness id ---
grep -q "^omh: v2" "$R/templates/omh.config.yaml" || bad "ac4b: config template not omh: v2"
grep -q "^harness: rewrite" "$R/templates/omh.config.yaml" || bad "ac4b: config template missing harness: rewrite"
grep -q "^harness_version:" "$R/templates/omh.config.yaml" || bad "ac4b: config template missing the harness_version pin"
pin=$(sed -n 's/^harness_version:[[:space:]]*//p' "$R/templates/omh.config.yaml" | head -1 | sed 's/[[:space:]]*#.*$//; s/[[:space:]]*$//')
[ "$pin" = "$(sed -n '1p' "$R/VERSION" | sed 's/ — .*//')" ] || bad "ac4c: config harness_version '$pin' != VERSION '$(head -1 "$R/VERSION")'"
grep -q "^vendoring:" "$R/templates/omh.config.yaml" || bad "ac4b: config template missing the vendoring mode"
grep -q "Vendoring mode" "$R/init/INIT.md" || bad "ac4b: INIT.md missing the vendoring-mode question"

# --- law (v0.2.0): replay, delta review, coverage, findings, areas, increments, human decisions ---
grep -q 'tools/replay-plan.sh' "$R/HARNESS.md" || bad "law: HARNESS.md missing the replay build mode"
grep -q 'P4.6 — fix round' "$R/HARNESS.md" || bad "law: HARNESS.md missing the fix round's delta review"
grep -q '## Coverage probe' "$R/HARNESS.md" || bad "law: HARNESS.md missing the coverage probe law"
grep -q '## Human findings become checks' "$R/HARNESS.md" || bad "law: HARNESS.md missing the findings-become-checks law"
grep -q '## Working areas' "$R/HARNESS.md" || bad "law: HARNESS.md missing the working areas law"
grep -q '## Increments and caps' "$R/HARNESS.md" || bad "law: HARNESS.md missing the increments law"
grep -q '## Decisions that belong to the human' "$R/HARNESS.md" || bad "law: HARNESS.md missing the human-decisions law"
grep -q 'Delta review' "$R/ROLES.md" || bad "law: ROLES.md missing D's delta review"
grep -q '## Replay manifest' "$R/templates/TEMPLATE-plan.md" || bad "law: plan template missing the replay manifest"
grep -q '## 3b. Checks added from the human' "$R/templates/TEMPLATE-close.md" || bad "law: close template missing the findings-to-checks table"
grep -q '^binding_check:' "$R/templates/omh.config.yaml" || bad "law: config template missing binding_check"
grep -q '^areas:' "$R/templates/omh.config.yaml" || bad "law: config template missing the working areas"
bash -n tools/replay-plan.sh || bad "law: tools/replay-plan.sh does not parse"
bash tools/fixtures/consistency/parser-fixture.sh || bad "replay parser fixture red"

# --- AC-5: runtime-neutral vocabulary in rewrite docs (its own adapters/ excluded) ---
hits=$(grep -rnE "DSH|teammate|create_goal|workflow" \
  "$R/HARNESS.md" "$R/ROLES.md" "$R/README.md" "$R/MODELS.md" "$R/templates" "$R/init" "$R/examples" 2>/dev/null)
[ -n "$hits" ] && { say "FAIL ac5: runtime terms outside rewrite adapters:"; say "$hits"; fail=1; }

# --- AC-3b: no stale references to the pre-move layout inside rewrite ---
hits=$(grep -rnE "check-omh0|notes/specs/plans/INDEX" "$R" --include="*.md" --include="*.yaml" 2>/dev/null)
[ -n "$hits" ] && { say "FAIL ac3b: stale pre-move references inside rewrite:"; say "$hits"; fail=1; }

if [ $fail -eq 0 ]; then say "OK: rewrite check green"; fi
exit $fail

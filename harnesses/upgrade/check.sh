#!/usr/bin/env bash
# check.sh — upgrade harness gates (v0.1.2).
# Run from repo root. Family-level structure is gated by tools/check-family.sh.
set -u
cd "$(dirname "$0")/../.." || exit 1   # repo root
R=harnesses/upgrade
fail=0
say() { printf '%s\n' "$*"; }
bad() { say "FAIL $*"; fail=1; }

# --- AC-3: deliverables exist ---
for p in \
  "$R/HARNESS.md" "$R/ROLES.md" "$R/README.md" "$R/MODELS.md" "$R/VERSION" \
  "$R/templates/TEMPLATE-design.md" "$R/templates/TEMPLATE-parity-census.md" \
  "$R/templates/TEMPLATE-plan.md" "$R/templates/TEMPLATE-footprint-audit.md" \
  "$R/templates/TEMPLATE-smoke-evidence.md" "$R/templates/TEMPLATE-review-R1.md" \
  "$R/templates/TEMPLATE-review-R2.md" "$R/templates/TEMPLATE-verify-report.md" \
  "$R/templates/TEMPLATE-walkthrough-pack.md" "$R/templates/TEMPLATE-close-note.md" \
  "$R/templates/TEMPLATE-project-rules.md" "$R/templates/omh.config.yaml" \
  "$R/init/INIT.md" "$R/adapters/DSH.md" \
  "$R/stacks/README.md" "$R/stacks/dotnet.md" "$R/stacks/java.md" \
  "$R/examples/stockplot/omh.config.yaml" \
  "$R/examples/stockplot/design-upg-1.md" \
  "$R/examples/stockplot/parity-census-upg-1.md" \
  "$R/examples/stockplot/plan-upg-1-excerpt.md" \
  "$R/examples/stockplot/review-r1-plan-upg-1.md" \
  "$R/examples/stockplot/footprint-audit-upg-1.md" \
  "$R/examples/stockplot/smoke-evidence-upg-1.md" \
  "$R/examples/stockplot/review-r2-diff-upg-1.md" \
  "$R/examples/stockplot/verify-report-upg-1.md" \
  "$R/examples/stockplot/walkthrough-pack-upg-1.md" \
  "$R/examples/stockplot/close-upg-1.md"; do
  [ -f "$p" ] || bad "ac3: missing $p"
done
grep -q "v0.1.2" "$R/VERSION" || bad "ac3: upgrade VERSION is not v0.1.2"

# --- AC-4: law markers ---
grep -qF 'Roles are configured as `{ provider, model }` pairs. A bare model name is rejected at' "$R/MODELS.md" \
  || bad "ac4: D5 law line missing from upgrade MODELS.md"
grep -q 'human by law' "$R/HARNESS.md" || bad "ac4: HARNESS.md missing 'human by law' (direction gate)"
grep -q 'E7' "$R/HARNESS.md" || bad "ac4: HARNESS.md missing E7 (parity gap outside the census)"
grep -q 'safe-default rule' "$R/HARNESS.md" || bad "ac4: HARNESS.md missing the safe-default rule"
grep -q '## Declared diff footprint' "$R/templates/TEMPLATE-plan.md" || bad "ac4: plan template missing footprint section"
grep -q '### Input-carrying entries' "$R/templates/TEMPLATE-plan.md" || bad "ac4: plan template missing input-carrying entries"
grep -q '| Census row | Proof command |' "$R/templates/TEMPLATE-plan.md" || bad "ac4: plan template missing probe mapping table"
grep -q '## Capability rows' "$R/templates/TEMPLATE-parity-census.md" || bad "ac4: census template missing capability rows"
grep -q '## Inputs & contracts' "$R/templates/TEMPLATE-parity-census.md" || bad "ac4: census template missing inputs & contracts"
grep -q 'Proof method' "$R/templates/TEMPLATE-parity-census.md" || bad "ac4: census template missing proof method column"
grep -q 'dead-in-source' "$R/templates/TEMPLATE-parity-census.md" || bad "ac4: census template missing dead-in-source disposition"
grep -q 'Blind-protocol statement' "$R/templates/TEMPLATE-verify-report.md" || bad "ac4: verify template missing blind-protocol statement"
grep -q 'Probe table' "$R/templates/TEMPLATE-smoke-evidence.md" || bad "ac4: smoke template missing probe table"
grep -q 'mapping audit' "$R/templates/TEMPLATE-review-R1.md" || bad "ac4: R1 template missing mapping audit"
grep -q 'expected observation' "$R/templates/TEMPLATE-walkthrough-pack.md" || bad "ac4: walkthrough template missing expected observations"
grep -q '## Parity table' "$R/templates/TEMPLATE-close-note.md" || bad "ac4: close template missing parity table"
grep -q 'machine-half' "$R/templates/TEMPLATE-design.md" && grep -q 'human-half' "$R/templates/TEMPLATE-design.md" \
  || bad "ac4: design template missing machine-half/human-half split"
grep -q '## Decision history' "$R/templates/TEMPLATE-design.md" || bad "ac4: design template missing decision history"
grep -q 'Input-contract check' "$R/templates/TEMPLATE-footprint-audit.md" || bad "ac4: audit template missing input-contract check"
grep -q 'Stack policies' "$R/HARNESS.md" || bad "ac4: HARNESS.md missing the stack-policy seam"
grep -q 'stack.policy' "$R/HARNESS.md" || bad "ac4: HARNESS.md missing the stack.policy selector"
grep -q 'stack.policy' "$R/init/INIT.md" || bad "ac4: INIT.md missing the stack-policy question"

# --- v0.1.2: run-hardened law (rml-studio run review, notes/rml-studio-run-review-2026-11-21.md) ---
grep -q 'Diagnosis timebox' "$R/HARNESS.md" || bad "v012: HARNESS.md missing the diagnosis timebox"
grep -q 'Worktree discipline' "$R/HARNESS.md" || bad "v012: HARNESS.md missing worktree discipline"
grep -q 'platform matrix' "$R/HARNESS.md" || bad "v012: HARNESS.md missing the platform matrix"
grep -q 'recorded, not absorbed' "$R/HARNESS.md" || bad "v012: HARNESS.md missing bounded-E2 mechanics"
grep -q '## 9. Windows build-script and launcher hazards' "$R/stacks/java.md" || bad "v012: java.md missing the Windows hazards section"
grep -q '## 10. Probes that need an external engine' "$R/stacks/java.md" || bad "v012: java.md missing the engine-probe section"
grep -q 'Format-load-bearing identifiers' "$R/templates/TEMPLATE-parity-census.md" || bad "v012: census template missing format-load-bearing identifiers"
grep -q 'Vendored source trees' "$R/templates/TEMPLATE-parity-census.md" || bad "v012: census template missing vendored-source rows"
grep -q 'Modernize handoff' "$R/templates/TEMPLATE-close-note.md" || bad "v012: close template missing the modernize handoff"
grep -q 'Platform matrix' "$R/templates/TEMPLATE-design.md" || bad "v012: design template missing the platform matrix"
grep -q 'Diagnosis timebox' "$R/templates/TEMPLATE-project-rules.md" || bad "v012: project-rules missing the diagnosis timebox"
grep -q 'Worktree discipline' "$R/templates/TEMPLATE-project-rules.md" || bad "v012: project-rules missing worktree discipline"
grep -q 'platform matrix' "$R/init/INIT.md" || bad "v012: INIT.md missing the platform-matrix question"
grep -q 'external engine' "$R/init/INIT.md" || bad "v012: INIT.md missing the engine question"
grep -q 'vendor any third-party' "$R/init/INIT.md" || bad "v012: INIT.md missing the vendored-source question"

# --- law: ROLES.md must include the Intake section, one drifted-checkable row per role ---
grep -q '## Intake' "$R/ROLES.md" || bad "ac4: ROLES.md missing the Intake section"
for row in \
  '| A | the original source + base commit' \
  '| B | the approved plan, task by task |' \
  '| R pass 1 | the design + census, then the plan |' \
  '| R pass 2 | the design + census, the plan, the clone diff |' \
  '| V | the AC list + the plan' \
  '| Orchestrator | launches, gates, records'; do
  grep -qF "$row" "$R/ROLES.md" || bad "ac4: intake row drifted or missing: $row"
done

# --- AC-4b: config template is schema v3 with harness id, gates, independence ---
grep -q '^omh: v3' "$R/templates/omh.config.yaml" || bad "ac4b: config template not omh: v3"
grep -q '^harness: upgrade' "$R/templates/omh.config.yaml" || bad "ac4b: config template missing harness: upgrade"
grep -q '^harness_version:' "$R/templates/omh.config.yaml" || bad "ac4b: config template missing the harness_version pin"
grep -q '^vendoring:' "$R/templates/omh.config.yaml" || bad "ac4b: config template missing the vendoring mode"
grep -q "Vendoring mode" "$R/init/INIT.md" || bad "ac4b: INIT.md missing the vendoring-mode question"
grep -q '^independence: R-B, V-B, V-R' "$R/templates/omh.config.yaml" || bad "ac4b: config template missing declared independence"
grep -q '# direction is human by law — not settable here' "$R/templates/omh.config.yaml" || bad "ac4b: config template missing direction-by-law comment"
grep -q '^  spec: human' "$R/templates/omh.config.yaml" || bad "ac4b: config template spec gate not human"
grep -q '^  close: human' "$R/templates/omh.config.yaml" || bad "ac4b: config template close gate not human"

# --- AC-4c: the config template validates (validator end-to-end) ---
vout=$(bash tools/validate-config.sh "$R/templates/omh.config.yaml" 2>&1)
[ $? -eq 0 ] || { say "FAIL ac4c: config template fails validation:"; say "$vout"; fail=1; }
printf '%s' "$vout" | grep -q '^WARNING:' && { say "FAIL ac4c: config template validates with warnings:"; say "$vout"; fail=1; }

# --- AC-4d: preset rows byte-equal to upgrade MODELS.md ---
grep -qF '| **max-diversity** | `zai-anthropic` · glm-5.3 | `zai-anthropic` · glm-5.3-flash | `kimi` · kimi-k2.7-code | `minimax-anthropic` · MiniMax-M3.1-Flash |' "$R/MODELS.md" \
  || bad "ac4d: max-diversity row drifts"
grep -qF '| **balanced** | `zai-anthropic` · glm-5.3 | `zai-anthropic` · glm-5.3-flash | `mimo` · mimo-v2.6-pro | `kimi` · kimi-k2.7-code |' "$R/MODELS.md" \
  || bad "ac4d: balanced row drifts"
grep -qF '| **budget** | `zai-anthropic` · glm-5.3-flash | `zai-anthropic` · glm-5.3-flash | `mimo` · mimo-v2.6-flash | `minimax-anthropic` · MiniMax-M3.1-Flash |' "$R/MODELS.md" \
  || bad "ac4d: budget row drifts"

# --- AC-4e: stack policies — the contract, and every policy filling every slot ---
grep -q '^## The eight slots' "$R/stacks/README.md" || bad "ac4e: stacks/README.md missing the slot contract"
for pol in "$R"/stacks/*.md; do
  [ "$(basename "$pol")" = "README.md" ] && continue
  id=$(basename "$pol" .md)
  for slot in "## 1. Source and build units" "## 2. Carrying mechanisms" \
              "## 3. Built-unit list" "## 4. Shipped output form" \
              "## 5. Side-car inputs" "## 6. Build and ship commands" \
              "## 7. Smoke launch" "## 8. Upgrade hazards"; do
    grep -qF "$slot" "$pol" || bad "ac4e: policy '$id' missing slot '$slot'"
  done
done
# the config template's policy must exist under stacks/
pol=$(grep -E '^  policy: ' "$R/templates/omh.config.yaml" | head -1 | sed -E 's/.*policy:[[:space:]]*([^#[:space:]]+).*/\1/')
[ -f "$R/stacks/$pol.md" ] || bad "ac4e: config template names policy '$pol' but stacks/$pol.md is missing"
grep -q 'stack.policy' "$R/templates/omh.config.yaml" || bad "ac4e: config template missing stack.policy"

# --- AC-5: example purity — no real-world strings from the source run ---
hits=$(grep -rniE "fxpa|gbpusd|ta-lib|irisskin|2ec9f28" "$R/examples/stockplot" 2>/dev/null)
[ -n "$hits" ] && { say "FAIL ac5: real-world strings leaked into the fictional example:"; say "$hits"; fail=1; }

# --- AC-5b: census markers present in the example ---
grep -q 'dead-in-source' "$R/examples/stockplot/parity-census-upg-1.md" || bad "ac5b: example census missing a dead-in-source row"
grep -q '## Parity table' "$R/examples/stockplot/close-upg-1.md" || bad "ac5b: example close missing parity table"
grep -q 'E7' "$R/examples/stockplot/close-upg-1.md" || bad "ac5b: example close missing the census-lesson (E7) record"

# --- AC-neutrality: runtime-neutral vocabulary (adapters/ excluded) ---
hits=$(grep -rnE "DSH|teammate|create_goal|workflow" \
  "$R/HARNESS.md" "$R/ROLES.md" "$R/README.md" "$R/MODELS.md" "$R/templates" "$R/init" \
  "$R/examples" "$R/stacks" 2>/dev/null)
[ -n "$hits" ] && { say "FAIL neutrality: runtime terms outside upgrade adapters:"; say "$hits"; fail=1; }

if [ $fail -eq 0 ]; then say "OK: upgrade check green"; fi
exit $fail

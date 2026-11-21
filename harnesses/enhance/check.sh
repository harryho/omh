#!/usr/bin/env bash
# check.sh — enhance harness gates (v0.1.0).
# Run from repo root. Family-level structure is gated by tools/check-family.sh.
set -u
cd "$(dirname "$0")/../.." || exit 1
R=harnesses/enhance
fail=0
say() { printf '%s\n' "$*"; }
bad() { say "FAIL $*"; fail=1; }

# --- core deliverables exist ---
for p in "$R/HARNESS.md" "$R/ROLES.md" "$R/README.md" "$R/MODELS.md" "$R/VERSION"; do
  [ -f "$p" ] || bad "core: missing $p"
done
grep -q '^v0.1.0$' "$R/VERSION" || bad "core: VERSION is not v0.1.0"
grep -q 'human by law' "$R/HARNESS.md" || bad "core: HARNESS.md missing 'human by law' (direction gate)"
grep -qF 'Roles are configured as `{ provider, model }` pairs. A bare model name is rejected at' "$R/MODELS.md" \
  || bad "core: D5 law line missing from enhance MODELS.md"
grep -q 'not done' "$R/HARNESS.md" || bad "core: HARNESS.md missing the flow rule ('not done')"

# --- templates exist ---
for p in TEMPLATE-capability-ledger TEMPLATE-environment-pins TEMPLATE-demo-catalogue \
         TEMPLATE-traps-ledger TEMPLATE-capability-note TEMPLATE-review-N1 \
         TEMPLATE-review-N2 TEMPLATE-verify-report TEMPLATE-tranche-close \
         TEMPLATE-project-rules; do
  [ -f "$R/templates/$p.md" ] || bad "ac3: missing $R/templates/$p.md"
done
[ -f "$R/templates/omh.config.yaml" ] || bad "ac3: missing $R/templates/omh.config.yaml"
grep -q 'harness: enhance' "$R/templates/omh.config.yaml" || bad "ac3: config template is not enhance's"
grep -q 'R-B, V-B, V-R' "$R/templates/omh.config.yaml" || bad "ac3: config template missing hard pairs"

# --- init, adapter, stacks ---
[ -f "$R/init/INIT.md" ] || bad "ac3: missing $R/init/INIT.md"
[ -f "$R/adapters/DSH.md" ] || bad "ac3: missing $R/adapters/DSH.md"
[ -f "$R/stacks/README.md" ] || bad "ac3: missing $R/stacks/README.md"
[ -f "$R/stacks/java.md" ] || bad "ac3: missing $R/stacks/java.md"
grep -q 'pins_move' "$R/init/INIT.md" || bad "ac3: INIT.md missing the always-human pins gate"

# --- worked example ---
for p in omh.config.yaml capability-ledger.md environment-pins.md demo-catalogue.md \
         traps-ledger.md capability-note-fcp-1.md capability-note-fcp-1-r2.md \
         review-n1-plan-fcp-1.md review-n2-diff-fcp-1.md verify-report-fcp-1.md \
         tranche-close-fcp-1.md; do
  [ -f "$R/examples/stockplot/$p" ] || bad "ac3: missing $R/examples/stockplot/$p"
done
grep -q 'FAIL' "$R/examples/stockplot/review-n1-plan-fcp-1.md" || bad "ac3: example lost its honest FAIL"
grep -q 'verified' "$R/examples/stockplot/capability-ledger.md" || bad "ac3: example ledger never reaches verified"

if [ $fail -eq 0 ]; then say "OK: enhance check green"; fi
exit $fail

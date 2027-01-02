#!/usr/bin/env bash
# check-family.sh — family-level gates for the omh harness family.
# Run from repo root. Per-harness content is gated by each harness's own check.sh.
set -u
cd "$(dirname "$0")/.." || exit 1
fail=0
say() { printf '%s\n' "$*"; }
bad() { say "FAIL $*"; fail=1; }

# --- family structure ---
[ -f README.md ] || bad "family: README.md (index) missing"
[ -f RULES.md ] || bad "family: shared RULES.md missing"
[ -f MODELS.md ] || bad "family: shared MODELS.md (law) missing"
[ -f VERSION ] || bad "family: root VERSION missing"
[ -f skill/SKILL.md ] || bad "family: skill router missing"
[ -f tools/validate-config.sh ] || bad "family: shared validator missing"

# every harness dir is complete and listed in the index
for d in harnesses/*/; do
  id=$(basename "$d")
  for f in HARNESS.md VERSION check.sh MODELS.md README.md; do
    [ -f "$d$f" ] || bad "family: harnesses/$id missing $f"
  done
  grep -q "$id" README.md || bad "family: index README does not list harness '$id'"
done
[ -d harnesses/rewrite ] || bad "family: harnesses/rewrite missing"

# --- root purity: no role contracts, pipeline phases, or escalations in root law docs ---
hits=$(grep -rnE "Architect|Builder|Independent tester|P1\.5|P4\.5|escalation" \
  README.md RULES.md MODELS.md AGENTS.md 2>/dev/null)
[ -n "$hits" ] && { say "FAIL family: role-contract/pipeline content leaked into root docs:"; say "$hits"; fail=1; }

# --- forbidden runtime terms in root docs (same rule as v0.1 AC-5, family scope) ---
hits=$(grep -rnE "DSH|teammate|create_goal|workflow" README.md RULES.md MODELS.md AGENTS.md 2>/dev/null)
[ -n "$hits" ] && { say "FAIL family: harness-runtime terms in root docs:"; say "$hits"; fail=1; }

# --- D5 law guard: the binding pair-schema line appears verbatim in root and every harness MODELS.md ---
for f in MODELS.md harnesses/*/MODELS.md; do
  grep -qF 'Roles are configured as `{ provider, model }` pairs. A bare model name is rejected at' "$f" \
    || bad "family: D5 law line missing or drifted in $f"
done

# --- validator-contract law: every harness repeats the root's severity matrix verbatim ---
# (the D5 guard above checks only the pair-schema sentence; this one catches the table itself)
root_rows=$(sed -n '/^## Validator contract$/,/^## /p' MODELS.md | grep '^|')
for f in harnesses/*/MODELS.md; do
  harness_rows=$(sed -n '/^## Validator contract$/,/^## /p' "$f" | grep '^|')
  if [ "$harness_rows" != "$root_rows" ]; then
    bad "family: validator contract table drifts from the root's in $f"
    say "$harness_rows" | diff - <(printf '%s\n' "$root_rows") | sed 's/^/    /'
  fi
done

# --- markdown format: narrative docs are hard-wrapped at 100 ---
# (AGENTS.md rule 9). Table rows, fenced code, headings and YAML front matter are never
# wrapped; a record line in a template or an example stays one line and is not gated here.
# A line a gate greps verbatim is never rewrapped — rewrap around it, not through it.
md_files=""
for f in AGENTS.md RULES.md MODELS.md README.md skill/SKILL.md; do
  [ -f "$f" ] && md_files="$md_files $f"
done
for d in harnesses/*/; do
  for f in HARNESS.md ROLES.md MODELS.md README.md; do
    [ -f "$d$f" ] && md_files="$md_files $d$f"
  done
  for sub in init adapters stacks; do
    for f in "$d$sub"/*.md; do
      [ -f "$f" ] && md_files="$md_files $f"
    done
  done
done
md_hits=$(awk '
  FNR == 1 { infence = 0; infront = 0 }
  {
    line = $0
    if (FNR == 1 && line == "---") { infront = 1; next }
    if (infront) { if (line == "---") infront = 0; next }
    if (line ~ /^[[:space:]]*(```|~~~)/) { infence = !infence; next }
    if (infence) next
    if (line ~ /^[[:space:]]*\|/) next
    if (line ~ /^#{1,6}[[:space:]]/) next
    if (line ~ /^[[:space:]]*([-*_][[:space:]]*){3,}$/) next
    if (length(line) > 100) printf "%s:%d: prose line is %d chars (max 100)\n", FILENAME, FNR, length(line)
    if (line ~ /[[:space:]]$/ && !(line ~ /  $/ && line !~ /   $/))
      printf "%s:%d: trailing whitespace\n", FILENAME, FNR
  }
' $md_files)
if [ -n "$md_hits" ]; then
  say "FAIL family: markdown format (AGENTS.md rule 9):"
  say "$md_hits" | sed 's/^/    /'
  fail=1
fi

# --- cross-harness consistency: the loophole class a review caught three times ---
if [ -f tools/check-consistency.sh ]; then
  # a deleted check is a silent green: every consistency check must still be present
  for c in c1 c2 c3 c4 c5 c6 c7 c8 c9; do
    grep -q -- "# --- $c:" tools/check-consistency.sh \
      || bad "family: check-consistency.sh lost its $c check"
    grep -q "bad \"$c" tools/check-consistency.sh \
      || bad "family: check-consistency.sh's $c check no longer reports itself"
  done
  # c9 carries the attribution law's guards; a gutted c9 with one placeholder message
  # would still pass the presence check above
  for m in 'RULES.md has no Attribution law section' \
           'RULES.md lost the attribution law' \
           'AGENTS.md lost its hard rule' \
           'shared-law row no longer lists attribution' \
           'does not point at the law'; do
    grep -qF "$m" tools/check-consistency.sh \
      || bad "family: check-consistency.sh's c9 check lost '$m'"
  done
  bash tools/check-consistency.sh || fail=1
else
  bad "family: tools/check-consistency.sh missing"
fi

# --- attribution: no agent claims authorship in this repository's history ---
if [ -f tools/check-attribution.sh ]; then
  bash tools/check-attribution.sh || fail=1
else
  bad "family: tools/check-attribution.sh missing"
fi

# --- attribution: the gate's own bite test — a gate that stops biting must fail the family ---
if [ -f tools/fixtures/consistency/attribution-fixture.sh ]; then
  bash tools/fixtures/consistency/attribution-fixture.sh || fail=1
else
  bad "family: tools/fixtures/consistency/attribution-fixture.sh missing"
fi

# --- attribution: both must stay in the coverage set, or staleness stops being computed ---
grep -q '^attribution-gate' tools/fixtures/consistency/anchors.tsv \
  || bad "family: the attribution gate has no coverage anchor"
grep -q '^attribution-fixture' tools/fixtures/consistency/anchors.tsv \
  || bad "family: the attribution fixture has no coverage anchor"

if [ $fail -eq 0 ]; then say "OK: check-family green"; fi
exit $fail

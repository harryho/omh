#!/usr/bin/env bash
# check-coverage.sh — coverage follows the change, computed.
#
# Each rule in anchors.tsv names its command and the anchor files it covers. This tool
# computes which rules are STALE — an anchor file changed after the rule's last green run —
# and re-runs exactly those (never all, never none by accident).
#
#   tools/check-coverage.sh            re-run stale rules, record their last-green run
#   tools/check-coverage.sh --all      re-run every rule
#   tools/check-coverage.sh --status   print stale/fresh only, exit 0 unless --strict
#   tools/check-coverage.sh --strict   with --status: exit 1 when any rule is stale
#
# State lives in coverage-state.tsv: rule<TAB>last-green (ISO)<TAB>commit. Staleness is
# computed from that commit, never inferred. A rule with no state row has never run.
set -u
cd "$(dirname "$0")/.." || exit 1
anchors=tools/fixtures/consistency/anchors.tsv
state=tools/fixtures/consistency/coverage-state.tsv
mode="${1:-run}"
fail=0
say() { printf '%s\n' "$*"; }

[ -f "$anchors" ] || { say "STOP: no anchor manifest at $anchors"; exit 2; }
[ -f "$state" ] || { : > "$state"; }
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || { say "STOP: not a git repository"; exit 2; }

stale=""; fresh=0
while IFS=$'\t' read -r rule command pattern; do
  case "$rule" in ''|'#'*) continue ;; esac
  # anchors changed since this rule's last green run? (computed, per rule)
  # the LAST row for a rule wins — the state file appends, so a rule may have many rows
  since=$(awk -F'\t' -v r="$rule" '$1 == r { x = $3 } END { print x }' "$state")
  if [ -n "$since" ] && git rev-parse -q --verify "$since^{commit}" >/dev/null; then
    # the coverage bookkeeping never counts as anchor churn — otherwise updating the state
    # marks the very gate that owns it stale, forever
    changed=$(git diff --name-only "$since" -- $pattern ':!tools/fixtures/consistency/coverage-state.tsv' 2>/dev/null | wc -l)
  else
    changed=1   # never run, or the recorded commit is gone: stale by definition
  fi
  # an uncommitted change to an anchor makes the rule stale right now
  [ "$(git status --porcelain -- $pattern ':!tools/fixtures/consistency/coverage-state.tsv' 2>/dev/null | wc -l)" -gt 0 ] && changed=$((changed + 1))
  if [ "$changed" -eq 0 ] && [ "$mode" != "--all" ]; then
    fresh=$((fresh + 1)); continue
  fi
  if [ "$mode" = "--status" ]; then
    say "STALE: $rule ($changed anchor change(s) since ${since:-never})"
    stale="$stale $rule"; continue
  fi
  say "run: $rule"
  if bash -c "$command"; then
    printf '%s\t%s\t%s\n' "$rule" "$(date +%F)" "$(git rev-parse --short HEAD)" >> "$state"
    say "green: $rule"
  else
    say "FAIL $rule: $command"; fail=1
  fi
done < "$anchors"

case "$mode" in
  --status)
    [ -n "$stale" ] && say "stale rules:${stale} | fresh: $fresh"
    [ -z "$stale" ] && say "coverage: all $fresh rule(s) fresh"
    [ "${2:-}" = "--strict" ] && [ -n "$stale" ] && fail=1 ;;
esac
exit $fail

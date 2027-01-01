#!/usr/bin/env bash
# validate-config.sh — omh config validator (schema v3). POSIX bash, no deps.
# Config shape parsed (one line per role, exactly as harnesses/*/templates/omh.config.yaml):
#   <LETTER>: { provider: <p>, model: <m>[, type: <t>] }
# v3 (reads `omh: v2` headers as legacy letter-default configs):
#   - roles are harness-composed letters; optional type: planner|builder|reviewer|verifier
#   - missing type falls back to family letter defaults (A planner, B builder,
#     C/D reviewer, E verifier); any other letter without a type is an error
# Errors (exit 1): schema/harness/role problems; unknown or missing type; a role line
#   missing its provider or model (the pair is the identifier — a bare model name is
#   not a role); zero or multiple builders; no control role; an `independence:` pair
#   with equal models or unknown letters.
# Warnings (stdout, exit 0): a reviewer/verifier sharing the builder's model — best
#   practice is a different model, ideally a different vendor, and proceeding needs
#   the human's recorded consent; same model on a pair with no builder in it; same
#   provider on any pair involving a control role. Availability is NOT checked here
#   (root MODELS.md route-churn).
set -u
f="${1:?usage: validate-config.sh <config-file>}"
[ -f "$f" ] || { echo "ERROR: no such file: $f"; exit 1; }

grep -Eq "^omh: v[23][[:space:]]*$" "$f" || { echo "ERROR: missing 'omh: v2' or 'omh: v3' header line"; exit 1; }
harness=$(grep -E "^harness: " "$f" | head -1 | sed -E 's/#.*$//' | sed -E 's/^harness:[[:space:]]*//' | tr -d '[:space:]')
if ! printf '%s' "$harness" | grep -Eq "^[a-z][a-z0-9-]*$"; then
  echo "ERROR: missing or malformed 'harness: <kebab-id>' line (got: '${harness}')"; exit 1
fi

declare -A P M T
order=()
default_for() {
  case "$1" in
    A) echo planner ;;  B) echo builder ;;  C|D) echo reviewer ;;  E) echo verifier ;;
    *) echo "" ;;
  esac
}

# Parse role lines: any letter, optional type.
while IFS= read -r line; do
  letter=$(printf '%s' "$line" | sed -E 's/^[[:space:]]*([A-Za-z][A-Za-z0-9]*):[[:space:]]*\{.*/\1/')
  body=$(printf '%s' "$line" | sed -E 's/^[[:space:]]*[A-Za-z][A-Za-z0-9]*:[[:space:]]*\{(.*)\}.*/\1/')
  [ -z "$letter" ] && continue
  # Extract by key, not by trailing sed: an absent key must read as empty, not as
  # the whole body (the pair schema is the identifier — a bare model name is not a role).
  p=$(printf '%s' "$body" | grep -oE 'provider:[[:space:]]*[^,}]*' | head -1 | sed -E 's/^provider:[[:space:]]*//' | tr -d ' ')
  m=$(printf '%s' "$body" | grep -oE 'model:[[:space:]]*[^,}]*' | head -1 | sed -E 's/^model:[[:space:]]*//' | tr -d ' ')
  t=""
  if printf '%s' "$body" | grep -Eq '(^|[,[:space:]])type:'; then
    t=$(printf '%s' "$body" | grep -oE 'type:[[:space:]]*[^,}]*' | head -1 | sed -E 's/^type:[[:space:]]*//' | tr -d ' ')
  fi
  if [ -z "$t" ]; then
    t=$(default_for "$letter")
    [ -z "$t" ] && { echo "ERROR: role $letter: missing type (add 'type: planner|builder|reviewer|verifier', or use a family default letter A-E)"; exit 1; }
  fi
  case "$t" in planner|builder|reviewer|verifier) ;; *) echo "ERROR: role $letter: unknown type '$t'"; exit 1 ;; esac
  [ -z "$p" ] && { echo "ERROR: role $letter: provider missing or empty (a role is a { provider, model } pair — the pair is the identifier)"; exit 1; }
  [ -z "$m" ] && { echo "ERROR: role $letter: model missing or empty (a role is a { provider, model } pair — the pair is the identifier)"; exit 1; }
  P[$letter]=$p; M[$letter]=$m; T[$letter]=$t
  order+=("$letter")
done < <(grep -E "^[[:space:]]*[A-Za-z][A-Za-z0-9]*:[[:space:]]*\{" "$f")

[ ${#order[@]} -eq 0 ] && { echo "ERROR: no role lines found"; exit 1; }

builders=0; controls=0; B=""
for r in "${order[@]}"; do
  [ "${T[$r]}" = builder ] && { builders=$((builders+1)); B=$r; }
  case "${T[$r]}" in reviewer|verifier) controls=$((controls+1)) ;; esac
done
[ $builders -eq 0 ] && { echo "ERROR: no builder-typed role declared (exactly one is required)"; exit 1; }
[ $builders -gt 1 ] && { echo "ERROR: multiple builder-typed roles declared (${builders})"; exit 1; }
[ $controls -eq 0 ] && { echo "ERROR: no control role (reviewer/verifier) declared"; exit 1; }

# --- behaviour keys: declared enums must carry known values (a typo'd value is a silent
#     change of behaviour — the class the binding check exists to stop) ---
enum_fail=0
check_enum() { # key value_or_empty "allowed"
  local key="$1" val="$2" allowed="$3"
  [ -n "$val" ] || return 0
  case " $allowed " in *" $val "*) return 0 ;; esac
  echo "ERROR: config key '$key' has value '$val' — allowed: $allowed"
  enum_fail=1
}
# line-by-line: a for-loop over "$(...)" word-splits, and `step_cap_hours: 2` becomes
# two tokens — the value reads as empty and the enum check errors on a clean config
while IFS= read -r keyline; do
  k=${keyline%%:*}
  v=$(echo "$keyline" | cut -d: -f2- | sed 's/^[[:space:]]*//; s/[[:space:]]*$//')
  case "$k" in
    binding_check)   check_enum "$k" "$v" "stop warn" ;;
    build_mode)      check_enum "$k" "$v" "replay authored" ;;
    step_cap_hours)  echo "$v" | grep -qE '^[0-9]+([.][0-9]+)?$' || { echo "ERROR: step_cap_hours '$v' is not a number"; enum_fail=1; } ;;
  esac
done < <(grep -oE '^(binding_check|build_mode|step_cap_hours):[^#]*' "$f")
[ "$enum_fail" -eq 0 ] || exit 1

rc=0
for r in "${order[@]}"; do
  case "${T[$r]}" in reviewer|verifier)
    if [ "${M[$r]}" = "${M[$B]}" ]; then
      echo "WARNING: independence: $r (${T[$r]}) model == builder $B model (${M[$B]}) — best practice is a different model, ideally a different vendor; proceeding needs the human's recorded consent"
    fi
    # in replay mode the planner authors the patches, so a control role sharing the
    # planner's model reads its own author's work — flagged like a shared builder
    A=""
    for q in "${order[@]}"; do [ "${T[$q]}" = planner ] && A=$q; done
    if [ -n "$A" ] && [ "${M[$r]}" = "${M[$A]}" ] && [ "$A" != "$B" ]; then
      echo "WARNING: independence: $r (${T[$r]}) model == planner $A model (${M[$A]}) — in replay mode the planner is the patch author; a different model is best practice, ideally a different vendor"
    fi
  ;; esac
done

# Declared extra hard pairs: independence: X-Y, Y-Z, ...
indepline=$(grep -E "^independence:" "$f" | head -1 | sed -E 's/#.*$//' | sed -E 's/^independence:[[:space:]]*//' | tr -d ' ')
if [ -n "$indepline" ]; then
  IFS=',' read -ra pairs <<< "$indepline"
  for pair in "${pairs[@]}"; do
    [ -z "$pair" ] && continue
    x=${pair%%-*}; y=${pair#*-}
    [ -z "${M[$x]:-}" ] && { echo "ERROR: independence: pair '$pair' names unknown role '$x'"; rc=1; continue; }
    [ -z "${M[$y]:-}" ] && { echo "ERROR: independence: pair '$pair' names unknown role '$y'"; rc=1; continue; }
    [ "${M[$x]}" = "${M[$y]}" ] && { echo "ERROR: independence: pair '$pair' models equal (${M[$x]})"; rc=1; }
  done
fi

# Warnings over all pairs.
n=${#order[@]}
for ((i=0; i<n; i++)); do
  for ((j=i+1; j<n; j++)); do
    x=${order[$i]}; y=${order[$j]}
    if [ "${M[$x]}" = "${M[$y]}" ] && [ "${T[$x]}" != builder ] && [ "${T[$y]}" != builder ]; then
      echo "WARNING: same model $x/$y: ${M[$x]}"
    fi
    if [ "${P[$x]}" = "${P[$y]}" ]; then
      case "${T[$x]}${T[$y]}" in
        *reviewer*|*verifier*) echo "WARNING: same provider $x/$y: ${P[$x]}" ;;
      esac
    fi
  done
done

[ $rc -eq 0 ] && echo "OK: harness '$harness' — declared independence pairs satisfied; accepted warnings go in the decisions register"
exit $rc

#!/usr/bin/env bash
# check-consistency.sh — self-check for loopholes and contradictions across the family.
#
# Every check below guards one defect class actually found in this repo (each named in the
# check's comment). A new class of inconsistency found by a review or a run adds a check
# here and a fixture under tools/fixtures/consistency/ — a class with no fixture fails.
# Fails closed: a pattern this script cannot decide is a STOP, never a skip.
#
# Run from repo root; check-family.sh calls it.
set -u
cd "$(dirname "$0")/.." || exit 1
fail=0
say() { printf '%s\n' "$*"; }
bad() { say "FAIL consistency: $*"; fail=1; }

# --- c1: version pins agree (found: rewrite config said v0.2.0 while nothing verified it) ---
for d in harnesses/*/; do
  id=$(basename "$d")
  cfg="$d/templates/omh.config.yaml"
  [ -f "$cfg" ] || { bad "c1 [$id]: no config template"; continue; }
  want=$(sed -n '1p' "$d/VERSION" | sed 's/ — .*//')
  got=$(sed -n "s/^harness_version:[[:space:]]*//p" "$cfg" | head -1 | sed 's/[[:space:]]*#.*$//; s/[[:space:]]*$//')
  [ -n "$got" ] || bad "c1 [$id]: config declares no harness_version"
  [ "$got" = "$want" ] || bad "c1 [$id]: config harness_version '$got' != VERSION '$want'"
done

# --- c2: adapters agree with each other (found: one adapter still described silent
#         substitution while the other said stop) — every adapter of a harness carries
#         the same load-bearing behaviours: the binding check and the delta read ---
for d in harnesses/*/; do
  id=$(basename "$d")
  adapters=$(ls "$d"adapters/*.md 2>/dev/null)
  [ -n "$adapters" ] || { bad "c2 [$id]: no adapter files"; continue; }
  for behaviour in "Binding check" "delta read" "Launch-prompt neutrality"; do
    n=$(grep -li "$behaviour" $adapters | wc -l)
    total=$(echo "$adapters" | wc -l)
    [ "$n" -eq "$total" ] || bad "c2 [$id]: only $n of $total adapters mention '$behaviour' — the adapters disagree"
  done
done

# --- c3: role bullets match the role law (found: the author row required readers to
#         differ from A's model while the per-role Model bullets still said only B) ---
grep -rn "planner is the patch author\|differ from A's model\|from A's model" harnesses/*/ROLES.md >/dev/null || \
  bad "c3: no harness encodes the replay-author independence (the A-row law vanished?)"
for d in harnesses/*/; do
  id=$(basename "$d")
  if grep -q "planner is the patch author\|from A's model, not only B's\|from A's model" "$d/ROLES.md" 2>/dev/null; then
    bullets=$(grep -c "from A's model\|planner" "$d/ROLES.md")
    # the duty must appear once in the author row AND once per reviewer Model bullet block
    [ "$bullets" -ge 2 ] || bad "c3 [$id]: the A-model duty is stated once but the reviewer Model bullets never mention it"
  fi
done

# --- c4: every config enum value is defined somewhere (found: binding_check: stop | warn
#         had no defined behaviour for warn anywhere in the family) ---
# enums are written in the COMMENT (`key: value   # a | b`), so scan the comment side; the
# loop reads a temp file, not a pipeline — a subshell's fail flag never reaches this script,
# and a check that prints FAIL but exits green is worse than no check
for cfg in harnesses/*/templates/omh.config.yaml; do
  id=$(echo "$cfg" | cut -d/ -f2)
  d="harnesses/$id"
  enum_file="${TMPDIR:-/tmp}/enums.$$.$id"
  grep -E '^[a-z_]+:[^#]*#[^|]*\|' "$cfg" > "$enum_file" || true
  while read -r line; do
    [ -n "$line" ] || continue
    key=$(echo "$line" | cut -d: -f1)
    # the alternates live before the description: cut the comment at the first em-dash,
    # comma, period or semicolon (NOT the colon — `preset: balanced   # model preset: …`
    # has its label before the colon, and cutting there blinds the preset enum), then
    # split on the pipes
    values=$(echo "$line" | sed 's/^[^#]*#//; s/[—,;.].*$//' | tr -d '|' | tr ' ' '\n' | grep -E '^[a-z][a-z-]*$' | sort -u | tr '\n' ' ')
    for v in $values; do
      # the config itself is excluded: an enum is not defined by its own declaration —
      # that self-reference once made every injected value "defined" and c4 vacuously green
      # family-level law docs count as definitions too — a shared key's semantics live there
      # whole-word: "the validator warns" must not satisfy the enum value `warn`
      hits=$(grep -rlw --exclude=omh.config.yaml --exclude-dir=.git "$v" "$d/HARNESS.md" "$d/ROLES.md" "$d/adapters/" "$d/templates/" "$d/MODELS.md" "$d/init/" "$d/README.md" RULES.md MODELS.md README.md 2>/dev/null | wc -l)
      [ "$hits" -gt 0 ] || bad "c4 [$id]: config key '$key' offers value '$v' but no harness doc defines it"
    done
  done < "$enum_file"
  rm -f "$enum_file"
done

# --- c5: referenced gate/phase ids exist (found: a renamed gate would leave templates
#         pointing at nothing) — ids like G8.5 / P6.5 / N7 used in adapters or templates
#         must appear in that harness's HARNESS.md or ROLES.md ---
for d in harnesses/*/; do
  id=$(basename "$d")
  [ -f "$d/HARNESS.md" ] || continue
  # each harness owns one id family; only that family is checked (create's "M1" is a project
  # milestone, not a gate — checking every family's ids is how false positives were born)
  case "$id" in create) fam=G ;; enhance) fam=N ;; modernize) fam=M ;; *) fam=P ;; esac
  defined=$(cat "$d/HARNESS.md" "$d/ROLES.md" 2>/dev/null | grep -oE "${fam}[0-9]+(\.[0-9])?" | sort -u)
  for f in "$d"adapters/*.md "$d"/templates/*.md; do
    [ -f "$f" ] || continue
    # strip model-name tokens in place (MiniMax-M3) and placeholder table cells; the line stays
    body=$(sed 's/[A-Za-z]\+-M[0-9]\+//g; s/^\([|]\)[[:space:]]*[GPNM][0-9][0-9.]*[[:space:]]*\([|]\)/\1XX\2/' "$f")
    for ref in $(echo "$body" | grep -oE "${fam}[0-9]+(\.[0-9])?" | sort -u); do
      grep -qx "$ref" <<<"$defined" || bad "c5 [$id]: $f references '$ref' but HARNESS.md/ROLES.md never define it"
    done
  done
done

# --- c6: referenced templates exist (found: a close note naming the sitting template
#         would dangle if the file were deleted) ---
for d in harnesses/*/; do
  id=$(basename "$d")
  for ref in $(grep -rhoE 'TEMPLATE-[a-z-]+\.md' "$d/templates/" 2>/dev/null | sort -u); do
    [ -f "$d/templates/$ref" ] || bad "c6 [$id]: templates reference '$ref' but the file does not exist"
  done
  for ref in $(grep -rhoE 'TEMPLATE-sitting\.md' "$d/templates/TEMPLATE-"*close* 2>/dev/null | sort -u); do
    [ -f "$d/templates/TEMPLATE-sitting.md" ] || bad "c6 [$id]: the close note names the sitting template but it is missing"
  done
done

# --- c7: every config top-level key is known to the validator or whitelisted (found:
#         binding_check/areas were trusted documentation nothing machine-checked) ---
known="omh harness harness_version vendoring project genesis gates escalations preset roles verification ledger independence source_contract stack baseline binding_check build_mode areas probe human_decisions step_cap_hours coverage direction"
for cfg in harnesses/*/templates/omh.config.yaml; do
  id=$(echo "$cfg" | cut -d/ -f2)
  for key in $(grep -oE '^[a-z_]+:' "$cfg" | tr -d ':'); do
    case " $known " in *" $key "*) ;; *) bad "c7 [$id]: config key '$key' is not read by tools/validate-config.sh and not whitelisted — dead documentation" ;; esac
  done
done

# --- c9: the attribution clause is the family's, not one harness's (found: a harness's ROLES.md
#         could carry its own wording, or drop the section, while every gate stayed green) ---
grep -q '^## Attribution law$' RULES.md || bad "c9: RULES.md has no Attribution law section"
for clause in '**No agent ever claims authorship.**' '**The reason is reversibility.**' \
               '**Naming an agent product is not attribution.**' 'tools/check-attribution.sh'; do
  grep -qF "$clause" RULES.md || bad "c9: RULES.md lost the attribution law's '$clause'"
done
grep -qF '**No agent attribution.**' AGENTS.md \
  || bad "c9: AGENTS.md lost its hard rule on agent attribution"
grep -qE '^\| Binding rules:.*\battribution\b' README.md \
  || bad "c9: the family index's shared-law row no longer lists attribution"
attrib_ref=""
attrib_file=""
for d in harnesses/*/; do
  id=$(basename "$d")
  f="${d}ROLES.md"
  clause=$(awk '/^## Attribution$/{f=1;next} /^## /{f=0} f' "$f")
  [ -n "$clause" ] || { bad "c9 [$id]: ROLES.md has no Attribution section"; continue; }
  grep -qF 'RULES.md — Attribution law' "$f" \
    || bad "c9 [$id]: the Attribution clause does not point at the law it belongs to"
  if [ -z "$attrib_ref" ]; then
    attrib_ref="$clause"; attrib_file="$f"
  elif [ "$clause" != "$attrib_ref" ]; then
    bad "c9: the Attribution clause in $f differs from $attrib_file"
  fi
done

# --- c8: the bug-class manifest exists and lists every class — a class with no entry and
#         no recorded reason fails (the manifest carries the reproduction for each) ---
man="tools/fixtures/consistency/MANIFEST.md"
[ -f "$man" ] || { bad "c8: no bug-class manifest at $man"; }
for cls in false-ok-replay adapter-disagreement role-bullet-drift undefined-enum dangling-gate-ref dangling-template-ref unknown-config-key version-pin-drift checker-that-doesnt-fail self-referential-definition parser-case-loss attribution-clause-drift attribution-gate-unbiteable; do
  # the row anchor, not a substring: renaming `parser-case-loss` to `parser-case-loss-X`
  # must not keep the old name green
  grep -qF "| \`$cls\` |" "$man" 2>/dev/null || bad "c8: the manifest has no entry for the '$cls' class"
done

if [ $fail -eq 0 ]; then say "OK: check-consistency green"; fi
exit $fail

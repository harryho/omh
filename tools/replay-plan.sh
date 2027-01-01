#!/usr/bin/env bash
# replay-plan.sh — apply a plan's carried patches as a mechanical build.
#
# When a plan carries its code as finished patches, building it decides
# nothing: this script checks each patch's hash, applies it, runs the
# project's verification commands at each task boundary, and commits.
# Any mismatch, failed apply or red gate stops the replay where it is.
#
# Usage:
#   tools/replay-plan.sh <manifest> [<config>]
#
# The manifest is a tab-separated file, one patch per line, in order:
#   <sha256>\t<patch path, relative to the manifest>\t<commit message | ->
# A line whose message is "-" is applied and staged; the next line that
# carries a message closes the task: the gates run, then one commit.
# Blank lines and lines starting with "#" are skipped.
#
# The config defaults to ./omh.config.yaml; its `verification:` list is
# the set of commands run at each task boundary (each "- " item, double-
# or single-quoted or bare, an optional trailing comment allowed). Run
# from the repository root, on a clean tree (the manifest and its patches
# committed first), on the branch the build belongs to — never in the
# verification copy. A plan's markdown is not a manifest: the plan
# carries the manifest as its own file, extracted verbatim; patch paths
# are relative to the manifest file.
#
# A manifest line that stops the replay is named by its file line; a
# setup failure (no manifest, dirty tree, not the repo root, the
# verification copy) names the condition instead. The one OK line counts
# what it applied, and a replay that applies nothing never says OK.
set -u

manifest=${1:?usage: replay-plan.sh <manifest> [<config>]}
config=${2:-omh.config.yaml}

[ -f "$manifest" ] || { echo "STOP: no manifest at $manifest"; exit 2; }
[ -f "$config" ] || { echo "STOP: no config at $config"; exit 2; }
[ -z "$(git status --porcelain)" ] || { echo "STOP: the tree is not clean (commit the manifest and patches first)"; exit 2; }
# git apply run from a subdirectory silently ignores hunks outside it and exits 0 — a replay
# must sit at the repo root or it can skip a patch and report OK
root=$(git rev-parse --show-toplevel 2>/dev/null) || { echo "STOP: not a git repository"; exit 2; }
[ "$(pwd -P)" = "$(cd "$root" && pwd -P)" ] || { echo "STOP: run from the repository root ($root), not $(pwd -P)"; exit 2; }
# the verification copy is never a build area: a replay there would edit the human's checkout
verify=$(awk '/^areas:/{a=1} a && /^[[:space:]]+verification:/{sub(/^[[:space:]]+verification:[[:space:]]*/, ""); sub(/[[:space:]]*(#.*)?$/, ""); print; exit}' "$config")
case "$verify" in ''|'<path>'|'<'*) ;; *)
  here=$(pwd -P)
  if ! there=$(cd "$verify" 2>/dev/null && pwd -P); then
    echo "STOP: areas.verification '$verify' does not resolve — fix the config (an unresolvable path would switch the guard off)"; exit 2
  fi
  [ "$here" != "$there" ] || { echo "STOP: this is the verification copy ($here), not a build area"; exit 2; } ;;
esac
base=$(cd "$(dirname "$manifest")" && pwd)

# The gate list is read with python, not awk: the quoting rules for YAML list items are
# exactly the kind of thing a shell one-liner gets wrong, and a mis-parsed gate here is a
# replay that runs a subset of the declared gates and reports OK. The list lands in a temp
# file so the producer's exit status is real (a process substitution's never is), and an
# unreadable item becomes a sentinel on the channel the consumer reads — so the replay STOPs
# before the first patch is applied, never mid-run.
gates_tmp=$(mktemp) || { echo "STOP: no temp file for the gate list"; exit 2; }
trap 'rm -f "$gates_tmp"' EXIT
python3 - "$config" > "$gates_tmp" <<'PYGATES' || { echo "STOP: the config's verification list could not be read"; exit 2; }
import re, sys
on = False
for raw in open(sys.argv[1], encoding="utf-8"):
    line = raw.rstrip("\r\n")
    if line.startswith("verification:"):
        on = True
        continue
    if on and re.match(r"^[^\s#]", line):
        on = False
    if not on:
        continue
    m = re.match(r"^\s*-\s*(.*?)\s*$", line)
    if not m:
        continue
    item = m.group(1)
    quoted = re.match(r"^(\"|')(.*?)\1(?:\s+#.*)?$", item)
    if quoted:
        body = quoted.group(2)
        if not body.strip() or body.strip()[0] in "<{}&*!|>%@`[":
            print("__UNREADABLE__:" + line)
            continue
        print(body)
        continue
    # an item that opens with a quote and never closes is not a command anyone can read
    if item[:1] in "\"'" and not re.match(r"^(\"|').*\1(?:\s+#.*)?$", item):
        print("__UNREADABLE__:" + line)
        continue
    bare = re.sub(r"\s+#.*$", "", item)
    if bare == "" or bare[0] in "<{}&*!|>%@`[":
        print("__UNREADABLE__:" + line)
        continue
    print(bare)
PYGATES
mapfile -t gates < "$gates_tmp"
for g in "${gates[@]}"; do
  case "$g" in __UNREADABLE__:*) echo "STOP: a verification item could not be read: ${g#__UNREADABLE__:}"; exit 2 ;; esac
done
[ ${#gates[@]} -gt 0 ] || { echo "STOP: the config lists no verification commands"; exit 2; }

n=0; line_no=0; applied=0
while IFS=$'\t' read -r sum patch message || [ -n "$sum" ]; do
  line_no=$((line_no + 1))
  sum=${sum%$'\r'}; patch=${patch%$'\r'}; message=${message%$'\r'}
  case "$sum" in ''|'#'*) continue ;; esac
  n=$((n + 1))
  case "$patch" in ''|-*|/*) echo "STOP at line $line_no: bad patch path '$patch' (relative to the manifest)"; exit 1 ;; esac
  case "/$patch/" in */../*) echo "STOP at line $line_no: patch path '$patch' may not traverse upward"; exit 1 ;; esac
  [ -n "$message" ] || { echo "STOP at line $line_no: a manifest line needs three fields — use '-' to fold"; exit 1; }
  path="$base/$patch"
  [ -f "$path" ] || { echo "STOP at line $line_no: no patch $patch"; exit 1; }
  got=$(sha256sum "$path" | cut -d' ' -f1)
  [ "$got" = "$sum" ] || { echo "STOP at line $line_no: $patch hash $got, manifest $sum"; exit 1; }
  git apply --index "$path" || { echo "STOP at line $line_no: $patch does not apply"; exit 1; }
  applied=$((applied + 1))
  echo "applied $patch"
  [ "$message" = "-" ] && continue

  for g in "${gates[@]}"; do
    echo "gate: $g"
    # stdin is closed to every gate: a gate that reads stdin can never drain the manifest
    bash -c "$g" < /dev/null || { echo "STOP at line $line_no: gate red: $g (changes left staged)"; exit 1; }
  done
  git commit -q -m "$message" || { echo "STOP at line $line_no: commit failed"; exit 1; }
  echo "committed $(git rev-parse --short HEAD) $message"
done < "$manifest" || { echo "STOP at line $line_no: the manifest could not be read to the end"; exit 1; }

[ -z "$(git diff --cached --name-only)" ] || { echo "STOP: the manifest ends with staged, uncommitted patches"; exit 1; }
[ "$applied" -gt 0 ] || { echo "STOP: the manifest applied nothing (empty, comments only, or every line skipped)"; exit 1; }
echo "OK: manifest replayed ($applied patch(es), $n manifest line(s))"

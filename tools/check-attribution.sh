#!/usr/bin/env bash
# check-attribution.sh — no agent claims authorship in a repository's history.
#
# Scans every commit and tag in every ref for agent attribution:
#   - an agent identity in the author, committer, tagger or signer field;
#   - an agent name in a co-author, signed-off, reviewed-by or helped-by trailer;
#   - an agent signature footer in a commit or tag message;
#   - an agent's own address anywhere in a commit or tag message.
# A human co-author passes; a human whose own address belongs to no agent passes too.
#
# Known-list scope (labelled, per the evidence law): the agent list below is a known list, not a
# complete one — an agent product absent from it is not detected. A GPG-signed commit or tag is
# only detectable on the machine holding the key. Commits unreachable from any ref are not walked.
# A shallow clone is STOPped rather than reported green, because the history it holds is partial.
# A .mailmap is not read: the gate checks the raw identities, so an attribution a mailmap hides
# from GitHub is still caught.
#
#   tools/check-attribution.sh [--since <rev>] [repo-path]
#
# Exit codes: 0 green · 1 an agent attribution was found · 2 STOP (the gate could not read what
# it was asked to read, and says so instead of reporting green).
#
# `--since <rev>` scopes the scan to the commits `<rev>` does not already contain — the point at
# which the project adopted the law — and to the tags made on or after that point.
#
# Run from the repo root; tools/check-family.sh calls it. A project running omh can run it on
# demand, before or after any milestone.
set -u
# A replacement object can hide the very commit this gate exists to find, so git serves the
# real objects here, never a replacement.
export GIT_NO_REPLACE_OBJECTS=1

since=""
target=""
while [ $# -gt 0 ]; do
  case "$1" in
    --since)
      [ $# -ge 2 ] || { echo "STOP: --since needs a commit"; exit 2; }
      since="$2"; shift 2 ;;
    --since=*) since="${1#--since=}"; shift ;;
    -*) echo "STOP: unknown option: $1"; exit 2 ;;
    *) target="$1"; shift ;;
  esac
done
if [ -z "$target" ]; then
  target=$(git rev-parse --show-toplevel 2>/dev/null) \
    || { echo "STOP: not a git repository — pass a repo path"; exit 2; }
fi
[ -n "$target" ] || { echo "STOP: git named no repository root"; exit 2; }
cd "$target" || { echo "STOP: no such directory: $target"; exit 2; }
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || { echo "STOP: not a git repository: $target"; exit 2; }
gitdir=$(git rev-parse --git-dir)
[ -f "$gitdir/shallow" ] && { echo "STOP: shallow clone — the history held is partial; fetch it in full"; exit 2; }
fail=0
say() { printf '%s\n' "$*"; }
bad() { say "FAIL attribution: $*"; fail=1; }
stop() { echo "STOP: $*"; exit 2; }

# --- what counts as an agent ---
# One rule, implemented once, in awk: an identity is an agent when its ADDRESS is one of an
# agent's own, or when its NAME begins with a product token and the rest of the name looks like
# a model qualifier rather than a surname. "Claude" and "Claude Opus 5.5" are the agent;
# "Claude Leblanc" and "Claudette Petit" are people.
TOKEN='claude|copilot|codex|chatgpt|gemini|aider|windsurf|codeium|qwen|openai|anthropic|mistral|perplexity|cursor|devin|kiro|cline|augment|amazon q|github copilot|github codex|claude code|gemini cli'
# the words a model qualifier is made of, after the product name
QUALIFIER='opus|sonnet|haiku|fable|pro|flash|think|thinking|code|coder|cli|agent|agents|turbo|mini|nano|max|ultra|reasoning|autofix|chat|preview|beta|exp|experimental|instruct|1m'
# an agent's own address: a no-reply address, a GitHub App identity, or a product-named mailbox
# at an agent's domain. The local part must START with the token, so a human's plus-address
# (team+claude@anthropic.com) is not read as an agent.
VENDOR_DOMAIN='anthropic|openai|claude|mistral|ai[.]google|perplexity|devin|cursor|codeium|windsurf|qwen[.]ai'
ADDR_GH='claude|copilot|codex|chatgpt|gemini|aider|windsurf|codeium|qwen|openai|anthropic|mistral|perplexity'
ADDR_RE="noreply[@]($TOKEN)[.]|[^@]*[+]($ADDR_GH)[@]users[.]noreply[.]github[.]com|[+]($ADDR_GH)[@]github[.]com|(^|[^a-z0-9._%+-])($TOKEN)[@]($VENDOR_DOMAIN)[.]"
# an attribution key, in either spelling, and a credit line
TRAILER='^[ \t]*(co[- ]?author(ed)?([- ]?by)?|signed[- ]?off([- ]?by)?|reviewed[- ]?by|helped[- ]?by|co[- ]?developed[- ]?by|suggested[- ]?by|contributed[- ]?by|author(ed)?([- ]?by)?|authors|written[- ]?by|created[- ]?by|prepared[- ]?by|produced[- ]?by|implemented[- ]?by|generated[- ]?by)[ \t]*:'
CREDIT='^[ \t]*(written|created|prepared|produced|implemented|authored|generated)[- ]?by[ \t]+'
FOOTER='^[ \t]*[^a-z0-9]*generated (by|with)'
# a line that names a vendor's endpoint is a vendor mention, not an agent's signature
FOOTER_EXCLUDED='generated (by|with).*[\t ]api'

tmp=$(mktemp -d "${TMPDIR:-/tmp}/attribution.XXXXXX") || { echo "STOP: no temp dir"; exit 2; }
trap 'rm -rf "$tmp"' EXIT

# The one implementation of the identity rule, and the three scans that use it.
read -r -d '' AWK_PROG <<'AWK' || true
function name_agent(n,   low, rest) {
  low = tolower(n)
  # match(), not !~: only match() is guaranteed to set RLENGTH for the text after
  if (!match(low, "^(" token ")([^a-z0-9]|$)")) return 0
  rest = substr(low, RLENGTH + 1)
  sub(/^[^a-z0-9]+/, "", rest)
  if (rest == "") return 1
  if (rest ~ /[0-9]/) return 1
  if (rest ~ "^(" qualifier ")([^a-z0-9]|$)") return 1
  if (rest ~ "^(" token ")([^a-z0-9]|$)") return 1
  return 0
}
function addr_agent(e) { return (tolower(e) ~ addr) }
function is_agent(n, e) { return (name_agent(n) || addr_agent(e)) }
BEGIN {
  # a literal tab, not whitespace: tab is IFS whitespace in awk's default, which collapses
  # runs of tabs and drops empty fields, shifting every later one
  FS = "\t"
  if (mode == "msgs") RS = "\036"
  else RS = "\n"
}
{
  if (mode == "ids") {
    # sha, author name, author email, committer name, committer email, signer name, signer email
    if (is_agent($2, $3)) print $1 ": author is an agent — '" $2 " <" $3 ">"
    if (is_agent($4, $5)) print $1 ": committer is an agent — '" $4 " <" $5 ">"
    if ($6 != "") {
      # %GS carries "Name <email>"; %GF is the key fingerprint, not an address
      sname = $6; sub(/<.*/, "", sname); sub(/[ \t]+$/, "", sname)
      semail = $6; sub(/^.*</, "", semail); sub(/>.*/, "", semail)
      if (is_agent(sname, semail)) print $1 ": GPG signer is an agent — '" sname " <" semail ">"
    }
    next
  }
  if (mode == "canary") {
    # name<TAB>email<TAB>expectation
    got = (is_agent($1, $2)) ? "agent" : "human"
    if (got != $3) print "CANARY FAIL: '" $1 " <" $2 ">' expected " $3 ", got " got
    next
  }
  # mode == "msgs": a record is "<label><TAB><message>"
  rec = $0
  p = index(rec, "\t")
  if (p == 0) next
  label = substr(rec, 1, p - 1)
  n = split(substr(rec, p + 1), lines, "\n")
  for (i = 1; i <= n; i++) {
    line = lines[i]
    low = tolower(line)
    if (low ~ trailer) {
      body = substr(line, index(line, ":") + 1)
      who = body
      sub(/<.*/, "", who)
      sub(/^[ \t]+/, "", who)
      sub(/[ \t]+$/, "", who)
      addr2 = body
      sub(/^.*</, "", addr2)
      sub(/>.*/, "", addr2)
      if (name_agent(who) || addr_agent(addr2)) print label ": agent trailer — " line
      next
    }
    if (low ~ credit) {
      who = low
      sub(/^[ \t]*(written|created|prepared|produced|implemented|authored|generated)[- ]?by[ \t]*/, "", who)
      sub(/[ \t]+$/, "", who)
      if (name_agent(who)) print label ": agent credit line — " line
      next
    }
    if (low ~ footer && low ~ product && !(low ~ footer_excluded)) { print label ": agent signature footer — " line; next }
    if (addr_agent(line)) print label ": agent address — " line
  }
}
AWK

AWK_ARGS=(-v mode= -v token="($TOKEN)" -v qualifier="($QUALIFIER)" -v addr="$ADDR_RE" \
          -v product="($TOKEN)" -v trailer="$TRAILER" -v credit="$CREDIT" \
          -v footer="$FOOTER" -v footer_excluded="$FOOTER_EXCLUDED")

run_awk() {  # $1 = mode, $2 = file
  awk "${AWK_ARGS[@]}" -v mode="$1" "$AWK_PROG" "$2"
}

# --- the scanner and the detector must bite before either is trusted ---
# A pattern that stops compiling would leave the scan empty, and an empty scan reports green.
# The canary proves the detector finds a known offence and still lets a human through.
printf 'Claude Opus 5.5\tclaude@example.com\tagent\n' > "$tmp/canary"
printf 'Someone Else\tnoreply@anthropic.com\tagent\n' >> "$tmp/canary"
printf 'Jane Doe\tjane.doe@anthropic.com\thuman\n' >> "$tmp/canary"
printf 'Claude Leblanc\tc@example.com\thuman\n' >> "$tmp/canary"
printf 'Devin Smith\tdevin@example.com\thuman\n' >> "$tmp/canary"
canary=$(run_awk canary "$tmp/canary") || stop "the detector failed to run"
[ -z "$canary" ] || stop "the detector does not bite as it must: $canary"
printf '\036%s\t%s' "canary" "Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" > "$tmp/canarymsg"
canary=$(run_awk msgs "$tmp/canarymsg") || stop "the message scanner failed to run"
[ -n "$canary" ] || stop "the message scanner does not bite — the attribution patterns are broken"

# --- the commit range to scan ---
adoptdate=""
if [ -n "$since" ]; then
  git rev-parse --verify "$since^{commit}" >/dev/null 2>&1 \
    || stop "--since: no such commit: $since"
  adoptdate=$(git show -s --format=%ct "$since" 2>/dev/null) || adoptdate=""
  [ -n "$adoptdate" ] || stop "--since: could not read the adoption commit's date"
  log_range=(--all --not "$since")
else
  log_range=(--all)
fi

# --- a1: the author, committer and GPG signer recorded on every commit ---
# The fields are tab-separated and read by awk: tab is IFS whitespace in bash, so a
# tab-separated record collapses runs of tabs and drops empty fields, shifting every later one.
git log "${log_range[@]}" --format='%H%x09%an%x09%ae%x09%cn%x09%ce%x09%GS' \
  > "$tmp/ids" 2>"$tmp/err" || stop "git could not read the history: $(head -1 "$tmp/err")"
violations=$(run_awk ids "$tmp/ids" 2>"$tmp/err") || stop "the identity scan failed: $(head -1 "$tmp/err")"
[ -n "$violations" ] && { say "$violations"; fail=1; }

# --- a2: the tagger, the tag's signer and the tag message on every tag ---
git for-each-ref --format='%(objecttype)%09%(objectname)%09%(taggername)%09%(taggeremail)%09%(taggerdate:unix)%09%(contents:subject)' refs/tags \
  > "$tmp/tags" 2>"$tmp/err" || stop "git could not read the tags: $(head -1 "$tmp/err")"
: > "$tmp/tagmsg"
while IFS=$'\t' read -r otype obj tn te tagdate tsubject; do
  [ -n "$obj" ] || continue
  # with --since, a tag made before the adoption point is out of scope — its own date decides,
  # not where its target sits: a tag made after the adoption is in scope even when it points
  # at an older commit
  if [ -n "$since" ] && [ -n "$tagdate" ] && [ "$tagdate" -lt "$adoptdate" ]; then continue; fi
  te=${te#<}; te=${te%>}
  printf '%s\t%s\t%s\n' "$obj" "$tn" "$te" > "$tmp/tagid"
  tagviol=$(run_awk ids "$tmp/tagid" 2>"$tmp/err") || stop "the tag identity scan failed: $(head -1 "$tmp/err")"
  tagviol=$(printf '%s' "$tagviol" | sed "s/^/tag $obj: /")
  [ -n "$tagviol" ] && { say "$tagviol"; fail=1; }
  if [ "$otype" = "tag" ]; then
    git cat-file tag "$obj" > "$tmp/raw" 2>"$tmp/err" \
      || stop "git could not read the tag $obj: $(head -1 "$tmp/err")"
    # a signed tag's signer, where the key is available: the raw status line carries the uid
    if grep -q 'BEGIN PGP SIGNATURE' "$tmp/raw"; then
      [ "$?" -le 1 ] || stop "grep failed while reading the tag $obj"
      sig=$(git verify-tag "$obj" 2>&1 | grep -E 'signature from' | head -1)
      [ "$?" -le 1 ] || stop "grep failed while reading the tag $obj's signer"
      if [ -n "$sig" ]; then
        sname=$(printf '%s' "$sig" | sed -n 's/.*signature from "\([^"<]*\).*/\1/p')
        semail=$(printf '%s' "$sig" | sed -n 's/.*<\([^>]*\)>.*/\1/p')
        printf '%s\t%s\t%s\n' "$obj" "$sname" "$semail" > "$tmp/sigid"
        sigviol=$(run_awk ids "$tmp/sigid" 2>"$tmp/err") || stop "the tag signer scan failed: $(head -1 "$tmp/err")"
        sigviol=$(printf '%s' "$sigviol" | sed "s/^/tag $obj: /")
        [ -n "$sigviol" ] && { say "$sigviol"; fail=1; }
      fi
    fi
    awk 'BEGIN { body = 0 } /^$/ { body = 1; next } body { print }' "$tmp/raw" > "$tmp/msg"
    printf '\036%s\t%s' "$obj" "$(< "$tmp/msg")" >> "$tmp/tagmsg"
  fi
done < "$tmp/tags"

# --- a3: agent attribution inside commit and tag messages ---
git log "${log_range[@]}" --format='%x1e%H%x09%B' > "$tmp/stream" 2>"$tmp/err" \
  || stop "git could not read the commit messages: $(head -1 "$tmp/err")"
violations=$(run_awk msgs "$tmp/stream" 2>"$tmp/err") || stop "the commit message scan failed: $(head -1 "$tmp/err")"
[ -n "$violations" ] && { say "$violations"; fail=1; }
if [ -s "$tmp/tagmsg" ]; then
  violations=$(run_awk msgs "$tmp/tagmsg" 2>"$tmp/err") || stop "the tag message scan failed: $(head -1 "$tmp/err")"
  [ -n "$violations" ] && { say "$violations"; fail=1; }
fi

if [ $fail -eq 0 ]; then say "OK: attribution green"; fi
exit $fail

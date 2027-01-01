#!/usr/bin/env bash
# parser-fixture.sh — the replay script's gate-list parser, against every case the reviews
# named. A regression here once shipped a script that crashed on a documented input
# (the bare item, NameError on an undefined name — found by the v0.2.0 run review, not by
# the gate). Run from repo root; exits non-zero on the first wrong answer.
set -u
cd "$(dirname "$0")/../../.." || exit 1
awk "/<<'PYGATES'/{f=1;next} /^PYGATES\$/{f=0} f" tools/replay-plan.sh > "${TMPDIR:-/tmp}/pygates.$$" || exit 1
py="${TMPDIR:-/tmp}/pygates.$$"
fail=0
check() { # name yaml expected-line — EXACT: a parser that refuses everything echoes the
  # item inside the sentinel, which would substring-match and pass its own regression green
  printf '%b' "$2" > "${TMPDIR:-/tmp}/c.$$"
  got=$(python3 "$py" "${TMPDIR:-/tmp}/c.$$" 2>&1)
  [ "$got" = "$3" ] || { echo "FAIL $1: got [$got], wanted [$3]"; fail=1; }
}
check 'bare plain'              'verification:\n  - test -f f.txt\n'                    'test -f f.txt'
check 'bare + comment'          'verification:\n  - test -f f.txt # yes\n'              'test -f f.txt'
check 'double quoted'           'verification:\n  - "test -f f.txt"\n'                  'test -f f.txt'
check 'double + comment'        'verification:\n  - "grep -q base file.txt"   # s\n'    'grep -q base file.txt'
check 'single quoted'           "verification:\n  - 'false'\n"                          'false'
check 'placeholder refused'     'verification:\n  - "<command>"\n'                      '__UNREADABLE__:  - "<command>"'
check 'empty quoted refused'    'verification:\n  - ""\n'                               '__UNREADABLE__:  - ""'
check 'unterminated refused'    'verification:\n  - "unterminated\n'                    '__UNREADABLE__:  - "unterminated'
check 'internal hash kept'      'verification:\n  - "grep -q # file"\n'                 'grep -q # file'
# the embedded python must at least compile — a NameError-class defect cannot be caught by
# py_compile, so the functional cases above are the real guard for it
python3 -c "import py_compile, sys; py_compile.compile(sys.argv[1], cfile='${TMPDIR:-/tmp}/p.pyc', doraise=True)" "$py" \
  || { echo "FAIL: the embedded parser does not compile"; fail=1; }
rm -f "$py" "${TMPDIR:-/tmp}/c.$$"
[ $fail -eq 0 ] && echo "OK: parser fixture green"
exit $fail

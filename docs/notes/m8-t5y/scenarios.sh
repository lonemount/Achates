#!/usr/bin/env bash
# M8-T5y, session 2 (plan/M8-tasks.md, "M8-T5y", item 3): each finding's scenario of round 10 as a refusal and a plain control, through the census of the
# tree that holds it (scripts/lake.sh --census), on a scratch copy of the checkout's tree under build/ (git archive of HEAD, git init, the files tracked).
#   docs/notes/m8-t5y/scenarios.sh [<scratch dir>]       (default: build/m8-t5y-scratch; about 10 s of CPU, the copy 230 MB; prints one line per scenario)
# The files the scenarios put are the branch's and main's own, taken from the revisions the task names (git show), or an edit of the scratch's copy. No scenario
# starts Lake or Lean except the last two, which run the reviewer's own programs with a stand-in `lake` first on PATH.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd -P)"
s="${1:-$here/build/m8-t5y-scratch}"
case "$s" in /*) ;; *) s="$PWD/$s" ;; esac
case "$s" in "$here"/build/*) ;; *) echo "scenarios: the scratch dir must be under $here/build/" >&2; exit 2 ;; esac
rm -rf "$s"; mkdir -p "$s"
git -C "$here" archive HEAD | tar -x -C "$s"
g() { git -C "$s" -c user.name=t5y -c user.email=t5y@example.org -c commit.gpgsign=false "$@"; }
g init -q . && g add -A && g commit -q -m base
SHL='bash "$root/scripts/lake.sh" --root "$root" --check || exit 1'
PYE='os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))))'
PYL="subprocess.run([\"bash\", os.path.join($PYE, \"scripts/lake.sh\"), \"--root\", $PYE, \"--check\"]).returncode == 0 or sys.exit(1)"
census() { bash "$s/scripts/lake.sh" --root "$s" --census 2>&1; }
restore() { g reset -q --hard && g clean -fdq; }
put() { mkdir -p "$s/$(dirname -- "$1")"; cat > "$s/$1"; g add -f -- "$1"; }            # put <path> < content
insert_after() { local f="$s/$1" n="$2"; shift 2; { head -n "$n" "$f"; printf '%s\n' "$@"; tail -n +"$((n + 1))" "$f"; } > "$f.new" && mv "$f.new" "$f"; }
say() { printf '%-5s %-86s -> %s\n' "$1" "$2" "$3"; }
run() {                                           # run <id> <what> : the census, its exit and its (first) line
  local o rc; o="$(census)"; rc=$?
  say "$1" "$2" "exit $rc: ${o:0:420}"
}

run S0 "the tree as it is (the census over every tracked file: tests/fixtures and conformance/cases included)"
base="$(census | sed 's/.*; \([0-9]*\) files.*/\1/')"

# F1 (the second opinion) and F25 (the reviewer): tests/fixtures/review/M8-T5t/tools/real-lake.sh
f=tests/fixtures/review/M8-T5t/tools/real-lake.sh
n="$(grep -n -- '--check || exit 1' "$s/$f" | sed -n 1p | cut -d: -f1)"
grep -v -- '--check || exit 1' "$s/$f" > "$s/$f.new" && mv "$s/$f.new" "$s/$f"
run A1 "$f with its check line removed (line $n): it holds no direct start"
insert_after "$f" "$((n - 1))" "$SHL"
printf '%s\n' 'lake build' >> "$s/$f"
run A2 "$f: the check line back at line $n, a direct lake build appended after it"
restore
sed -i "$((n - 1))a lake build" "$s/$f"
run A3 "$f: a direct lake build written before its check line (line $n): both lines named"
restore

# F26 (the reviewer): tests/fixtures/review/M8-T7-r6/run.sh as branch M8-T5 had it before M8-T5x (12da11249), and M8-T7-r2/reproduce.py
f=tests/fixtures/review/M8-T7-r6/run.sh
git -C "$here" show "12da11249:$f" | put "$f"
run B1 "$f as 12da11249 had it (no check line)"
insert_after "$f" 5 "$SHL"
run B2 "$f with $SHL after line 5 (root)"
restore
f=tests/fixtures/review/M8-T7-r2/reproduce.py
git -C "$here" show "12da11249:$f" | put "$f"
run B3 "$f as 12da11249 had it (no check line)"
insert_after "$f" 1 'import os, subprocess, sys' "$PYL"
run B4 "$f with the Python line after the #! line (the docstring after it)"
restore

# F27 (the reviewer): docs/notes/m8-t5h/enumerate.sh as main had it before this task (de44c7e3d), and a copy of it under docs/reviews/x/
f=docs/notes/m8-t5h/enumerate.sh
git -C "$here" show "de44c7e3d:$f" | put "$f"
run C1 "$f as de44c7e3d had it (no check line)"
restore
git -C "$here" show "de44c7e3d:$f" | put "$f"
n="$(grep -n '^here=' "$s/$f" | cut -d: -f1)"
insert_after "$f" "$n" 'bash "$here/scripts/lake.sh" --root "$here" --check || exit 1'
run C3 "$f with the check line after here= (line $n)"
git -C "$here" show "de44c7e3d:$f" | put docs/reviews/x/enumerate.sh
run C4 "a copy of the old file at docs/reviews/x/enumerate.sh (no line): refused like the notes' file"
n="$(grep -n '^here=' "$s/docs/reviews/x/enumerate.sh" | cut -d: -f1)"
insert_after docs/reviews/x/enumerate.sh "$n" 'bash "$here/scripts/lake.sh" --root "$here" --check || exit 1'
run C5 "the copy at docs/reviews/x/enumerate.sh with the line after here= (line $n)"
restore
run S1 "the tree restored"

# the reviewer's round-10 probe: a clean tree with the reviewer's M8-T7-r10 set (b7b8e2f00), then the plant
g reset -q --hard
git -C "$here" show "b7b8e2f00:tests/fixtures/review/M8-T7-r10/run.sh" | put tests/fixtures/review/M8-T7-r10/run.sh
run D0 "the tree with tests/fixtures/review/M8-T7-r10/run.sh (b7b8e2f00) added"
o="$(cd "$s" && bash tests/fixtures/review/M8-T7-r10/run.sh "$s" 2>&1)"; rc=$?
say D1 "bash tests/fixtures/review/M8-T7-r10/run.sh <the scratch tree> (the tool real-lake.sh checks its root first)" "exit $rc: $(printf '%s\n' "$o" | grep -e '^PASS' -e '^FAIL' -e '^ERROR' | tr '\n' '|')"
restore
# the plant: lean/lakefile.lean, and a stand-in lake first on PATH that leaves a marker
mkdir -p "$s/build/plantbin"
printf '%s\n' '#!/usr/bin/env bash' 'echo started > "$(dirname "$0")/marker"' 'exit 19' > "$s/build/plantbin/lake"; chmod +x "$s/build/plantbin/lake"
printf '#check ReviewConfigurationMustNotRun\n' > "$s/lean/lakefile.lean"
o="$(cd "$s" && PATH="$s/build/plantbin:$PATH" bash docs/notes/m8-t5h/enumerate.sh 2>&1)"; rc=$?
um=no; printf '%s' "$o" | grep -q 'Unknown identifier' && um=yes
mk=no; [ -e "$s/build/plantbin/marker" ] && mk=yes
say D2 "the plant (lean/lakefile.lean, stand-in lake on PATH): bash docs/notes/m8-t5h/enumerate.sh" "exit $rc: ${o:0:200}; 'Unknown identifier' in the output: $um; marker: $mk"
rm -f "$s/lean/lakefile.lean" "$s/build/plantbin/marker"
o="$(cd "$s" && PATH="$s/build/plantbin:$PATH" bash docs/notes/m8-t5h/enumerate.sh 2>&1)"; rc=$?
mk=no; [ -e "$s/build/plantbin/marker" ] && mk=yes
say D3 "the control (no plant, no <src>): the check passes, then the stand-in lake runs (lake env lean --print-prefix)" "exit $rc: ${o:0:200}; marker: $mk"

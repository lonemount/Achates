#!/usr/bin/bash
# A helper of run.sh (not a fixture). Check 3: t0's Gradle key (gradle_tree in scripts/gate.sh) holds the bytes of each pinned baseline,
# so the history-free copy of `--prove-t0-key` (scratch_make without gradle_left_out) has them, and a changed baseline moves the key. Usage:
#   tools/keys.sh <repo root> <pins.tsv> fixed|walk [<plant>]
# MEMO_FILES is planted: the pinned resources and their readers with their real SHA-256, planted left-out files that no source names (a
# note, a plan, a script) and the run.sh of two planted review sets, Planted-set and Named-set. `fixed` (the gate portion, R9):
# scripts/gate.sh, what it sources, the init script gradle_tree hashes, STATUS.md and the pinned files are copied to a scratch root and
# sourced there, so gradle_left_out's greps (named_scripts, the review directories the sources name) read a fixed list. `walk` (--deep):
# sourced in the checkout, the greps walk its Java sources and build files as the gate's own key does. A plant (tools/plants.sh) weakens
# the left-out list or the function that lists the sets after sourcing.
# The sets' rule (gradle_left_out: "the directories of the review sets that no Java source or build file names"), both ways:
#   fixed, three planted source texts in the scratch root: (a) no source names the directory: both sets are left out; (b) a source names
#   tests/fixtures/review/Named-set in code and the directory only in comments: Named-set is in the key, Planted-set is left out; (c) a
#   source names the directory as a whole in code (mutation/RunCatalog.java's `tree.resolve("tests/fixtures/review")`, C2-T2b): both are in.
#   walk: this tool reads the checkout's sources itself. A code line that names the directory as a whole (the harness lists it and reads
#   every set's run.sh in a Gradle test, C2-T1h): both planted sets are in the key; none: both are left out, as before C2-T2b.
# In the key means: the path is among the kept lines and a change of it moves gradle_tree; left out means neither.
set -u
root="$(cd "$1" && pwd)"; pins="$(cd "$(dirname "$2")" && pwd)/$(basename "$2")"; mode="$3"; plant="${4:-}"
mapfile -t resources < <(awk -F '\t' '!/^#/ && NF { print $1 }' "$pins")
mapfile -t readers < <(awk -F '\t' '!/^#/ && NF { print $7 }' "$pins")
case "$mode" in
  walk) cd "$root" || exit 1 ;;
  fixed)
    w="$(mktemp -d)"; trap 'rm -rf "$w"' EXIT
    for f in scripts/gate.sh scripts/gate-budget.sh scripts/gradle-env.sh scripts/memo.sh scripts/review-reads.sh scripts/review-loaded.sh \
        scripts/gradle-reads.init.gradle STATUS.md "${resources[@]}" "${readers[@]}"; do
      [ ! -e "$root/$f" ] || ( cd "$root" && cp -a --parents "$f" "$w/" ) || exit 1
    done
    cd "$w" || exit 1 ;;
  *) echo "usage: tools/keys.sh <root> <pins.tsv> fixed|walk [<plant>]" >&2; exit 2 ;;
esac
set --
. scripts/gate.sh
case "$plant" in
  '') ;;
  leftout-resources) GRADLE_LEFT_OUT+=(frontend/jvmrun/src/test/resources/ frontend/cli/src/test/resources/) ;;
  leftout-cli-baselines) GRADLE_LEFT_OUT+=(frontend/cli/src/test/resources/achates/cli/baselines) ;;
  # the sets' rule weakened: the real function's text with one part taken out (a plant that changes nothing is an error, not a catch)
  whole-ignored|sets-kept|comment-names)
    real="$(declare -f _gradle_left_out)"
    case "$plant" in
      whole-ignored) weak="$(sed '/if grep -qE .tests\/fixtures\/review(/,/fi;/d' <<<"$real")" ;;   # a source naming the whole directory keeps no set
      sets-kept) weak="$(sed 's|echo "tests/fixtures/review/\$set/"|:|' <<<"$real")" ;;            # no set is ever left out
      comment-names) weak="$(sed '/^ *code=/s/ | grep -vE .*$/)";/' <<<"$real")" ;;                # a comment names the directory too
    esac
    [ -n "$weak" ] && [ "$weak" != "$real" ] || { echo "plant $plant changed nothing in _gradle_left_out" >&2; exit 2; }
    eval "$weak" || exit 2 ;;
  *) echo "unknown plant $plant" >&2; exit 2 ;;
esac
fails=0
fail() { echo "   FAIL $1"; fails=$((fails + 1)); }
planted=(docs/notes/planted-note.md plan/planted.md scripts/planted.sh)   # no source names these, in any tree
P=tests/fixtures/review/Planted-set/run.sh; N=tests/fixtures/review/Named-set/run.sh
lines=()
for f in "${resources[@]}" "${readers[@]}"; do
  [ -f "$f" ] || { fail "$f: no such file"; continue; }
  lines+=("$(sha256sum "$f" | cut -c1-64)  $f")
done
for f in "${planted[@]}" "$P" "$N"; do lines+=("$(printf '%s' "$f" | sha256sum | cut -c1-64)  $f"); done
MEMO_FILES="$(printf '%s\n' "${lines[@]}" | sort -k2)"
MEMO_VERSIONS="planted versions"
# flip <path>: MEMO_FILES with the first digit of the path's hash changed (its content changed)
flip() { printf '%s\n' "$MEMO_FILES" | awk -v p="$1" 'substr($0, 67) == p { d = substr($0, 1, 1); $0 = (d == "0" ? "1" : "0") substr($0, 2) } { print }'; }

left="$(gradle_left_out)"
kept="$(tree_without "$left")"
k0="$(gradle_tree)"
for f in "${resources[@]}"; do
  [ -f "$f" ] || continue
  grep -qxF "$(sha256sum "$f" | cut -c1-64)  $f" <<<"$kept" || fail "$f: left out of t0's Gradle key (gradle_left_out); the history-free copy would not have it"
  k1="$(MEMO_FILES="$(flip "$f")"; gradle_tree)"
  [ "$k1" != "$k0" ] || fail "$f: a changed baseline leaves gradle_tree as it was"
done
# the control: a left-out file changes no key, so the moves above are the baselines' own
k2="$(MEMO_FILES="$(flip docs/notes/planted-note.md)"; gradle_tree)"
[ "$k2" = "$k0" ] || fail "control: a change of a left-out note moved gradle_tree (the moves above show nothing)"
for f in "${planted[@]}"; do
  grep -q "  $f\$" <<<"$kept" && fail "control: planted left-out $f is in the key"
done

# set_is <path> in|out <the source text's name>: the path is in the key (kept, and a change of it moves gradle_tree) or left out (neither)
# sources_now: the kept lines and the key under the sources as they are now (called again after each planted source text)
sources_now() { s_kept="$(tree_without "$(gradle_left_out)")"; s_k0="$(gradle_tree)"; }
set_is() {
  local f="$1" want="$2" why="$3" kept="$s_kept" k0="$s_k0" k1 got=out
  k1="$(MEMO_FILES="$(flip "$f")"; gradle_tree)"
  grep -q "  $f\$" <<<"$kept" && got=in
  if [ "$want" = out ]; then
    [ "$got" = out ] || fail "control ($why): planted left-out $f is in the key"
    [ "$k1" = "$k0" ] || fail "control ($why): a change of the left-out $f moved gradle_tree"
  else
    [ "$got" = in ] || fail "$f: left out of t0's Gradle key ($why)"
    [ "$k1" != "$k0" ] || fail "$f: a change of it leaves gradle_tree as it was ($why)"
  fi
}
if [ "$mode" = fixed ]; then
  # the scratch root holds the pinned readers only; the planted source is this tool's
  src=mutation/Planted.java; mkdir -p mutation
  sources_now; set_is "$P" out "no source names the directory"; set_is "$N" out "no source names the directory"
  printf '%s\n' '// tests/fixtures/review is the reviewer'"'"'s' '/* the sets of tests/fixtures/review */' ' * tests/fixtures/review' \
    'class Planted { java.nio.file.Path p = java.nio.file.Path.of("tests/fixtures/review/Named-set/run.sh"); }' > "$src"
  sources_now; set_is "$P" out "a source names Named-set, comments the directory"; set_is "$N" in "a source names Named-set"
  printf '%s\n' 'class Whole { java.nio.file.Path dir(java.nio.file.Path tree) { return tree.resolve("tests/fixtures/review"); } }' > "$src"
  sources_now; set_is "$P" in "a source names the directory as a whole"; set_is "$N" in "a source names the directory as a whole"
  rm -f "$src"
  sets="a set no source names is left out, a named one is in the key, and every one when a source names the directory"
else
  # this tool's own reading of the checkout's sources: the first code line (no comment) that names the directory as a whole
  whole="$(grep -rnE 'tests/fixtures/review' --include='*.java' --include='*.kts' frontend generator mutation build-logic build.gradle.kts settings.gradle.kts 2>/dev/null \
    | awk '{ t = $0; sub(/^[^:]*:[0-9]+:/, "", t) } t !~ /^[ \t]*(\/\/|\*|\/\*)/ && t ~ /tests\/fixtures\/review([^\/A-Za-z0-9._-]|$)/ { split($0, a, ":"); print a[1] ":" a[2]; exit }')"
  sources_now
  if [ -n "$whole" ]; then
    set_is "$P" in "$whole names the directory as a whole"; set_is "$N" in "$whole names the directory as a whole"
    sets="a set's run.sh is in the key ($whole names the directory as a whole)"
  else
    set_is "$P" out "no source names the directory"; set_is "$N" out "no source names the directory"
    sets="a set no source names is left out"
  fi
fi
[ "$fails" = 0 ] && echo "   ok ($mode): ${#resources[@]} baselines in gradle_tree, each moves it; a left-out note does not; $sets"
[ "$fails" = 0 ]

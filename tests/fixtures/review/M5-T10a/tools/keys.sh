#!/usr/bin/bash
# A helper of run.sh (not a fixture). Every key and every message of the review-set declarations, computed on one planted tree, so that a
# change of the bookkeeping (M5-T10a) shows byte for byte against the record of main's functions. Usage:
#   tools/keys.sh <repo root> <out dir>                 the checkout's scripts/gate.sh and scripts/review-reads.sh, sourced; writes <out>/keys.txt
#   tools/keys.sh <repo root> <out dir> --main <rev>    the same with <rev>'s two files (git show): how expected/keys.txt was made
#   tools/keys.sh <repo root> <out dir> --notes         the shapes of notes N1 and N2 (README), on the checkout's functions; writes <out>/notes.txt
# The tree is MEMO_FILES as tree_files prints it (one line per file, "<sha256>  <path>", "gone <path>" for a deleted one; a path with a
# backslash as sha256sum escapes it), the versions a fixed string, STATUS.md a planted one; so nothing of the output depends on the checkout
# or the tools, only on the functions. Each declaration is a set K<nn> of its own (tests/fixtures/review/K<nn>/reads), read twice: as the
# gate's tier reads it (review_begin: reads_prepare, then reads_parse in a command substitution, then review_tree) and as `--prove-reads`
# does outside a tier; the two must agree. On the checkout's functions the driver also counts the work: one parse per set, one path
# table, one install key (the task's "each key computed once").
set -u
root="$1"; mode="${3:-}"; rev="${4:-}"
out="$(mkdir -p "$2" && cd "$2" && pwd)" || exit 1
cd "$root" || exit 1
set --
w="$(mktemp -d)"; trap 'rm -rf "$w"' EXIT
if [[ "$mode" == --main ]]; then
  # main's gate.sh, without its cd (relative to this copy) and without its sourcing of the checkout's review-reads.sh: main's is sourced after it
  git show "$rev:scripts/gate.sh" | sed '/^cd /d; /^\. scripts\/review-reads.sh$/d' > "$w/gate.sh" || exit 1
  git show "$rev:scripts/review-reads.sh" > "$w/review-reads.sh" || exit 1
  . "$w/gate.sh"; . "$w/review-reads.sh"
else
  . scripts/gate.sh
fi
unset BG_CPU_CAP_MS BG_TREE BG_ALWAYS BG_NOWAIT BG_HITONLY BG_PROBE_AFTER STEP_TREE     # the queue's prefix assignments reach a set's environment (tools/polls.sh)
root="$PWD"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# ---- the planted checkout ------------------------------------------------------------------------------------------------------
ck="$w/ck"; mkdir -p "$ck"
cat > "$ck/STATUS.md" <<'STATUS'
# STATUS

**Milestone:** M7 (planted)

## Waiting fixtures
- tests/fixtures/java/spec/Later.java (M7-T2) · waits for the later thing
- tests/fixtures/kotlin/spec/Other.kt (M7-T3, M7-T9) · and this one
<!-- - tests/fixtures/java/spec/Hidden.java (M7-T4) · in a comment -->

## Done this milestone
- M7-T2 · done · the later thing
- M7-T5 · done · unrelated
STATUS
hashed() { printf '%s' "$1" | sha256sum | cut -c1-64; }
tree=()
add() { local p; for p in "$@"; do tree+=("$(hashed "$p")  $p"); done; }
gone() { local p; for p in "$@"; do tree+=("gone $p"); done; }
add PLAN.md STATUS.md bin/achates versions.toml gradle/libs.versions.toml settings.gradle.kts
add docs/a.md docs/sub/b.md docs/sub/deep/c.md docs2/x.md doc 'sp ace/f.md' 'docs/q"uote.md' 'docs/x#y.md'
tree+=("\\$(hashed 'docs/back\slash.md')  docs/back\\\\slash.md")   # as sha256sum prints a path with a backslash: the line starts with one
add tests/fixtures/java/spec/Arith.java tests/fixtures/java/spec/Arith.kt tests/fixtures/java/a.b/C.v2.java tests/fixtures/kotlin/spec/Other.kt
add tests/fixtures/expected/ir/javac/java/spec/Arith.ir.json tests/fixtures/expected/ir/javac/java/spec/Arith.other.json
add tests/fixtures/expected/ir/javac/java/spec/Arithmetic.ir.json tests/fixtures/expected/ir/ecj/java/spec/Arith
add tests/fixtures/expected/lean/javac/java/spec/Arith/Main.lean tests/fixtures/expected/lean/javac/java/spec/Arith/Dir/Deep.lean
add tests/fixtures/expected/manifest/javac/java/a.b/C.v2.json tests/fixtures/expected/manifest/javac/java/a.b/C.v2.extra.json
add tests/fixtures/expected/ir/kotlinc/java/spec/Arith.json tests/fixtures/expected/ir/javac/kotlin/spec/Other.ir.json
add scripts/x.sh scripts/jar-complete.sh frontend/cli/src/main/Main.java frontend/cli/src/test/T.java frontend/cli/build.gradle.kts lean/L.lean
gone docs/gone.md tests/fixtures/java/spec/Gone.java tests/fixtures/expected/ir/javac/java/spec/Gone.ir.json gone-dir/old.txt

# ---- the declarations, one set each -------------------------------------------------------------------------------------------
decls=(
  '' '# only a comment' $'\n\n   \n' $'cli\n' $'cli'
  'path docs/a.md' 'path docs' 'path docs/' 'path docs//' 'path docs/sub' 'path docs/sub/' 'path doc' 'path docs2' 'path do' 'path docs/a'
  'path docs/gone.md' 'path gone-dir' 'path gone-dir/old.txt' 'path PLAN.md' 'path STATUS.md' 'path tests/fixtures/review/K07' 'path tests/fixtures/review'
  'path sp ace/f.md' 'path docs/q"uote.md' 'path docs/x#y.md' 'path docs/x' 'path docs\/a.md' 'path docs\057a.md' 'path docs\qa.md' 'path docs\\a.md'
  'path docs\' 'path docs\000a.md' 'path docs\na.md' 'path docs/back\\slash.md' 'path docs/back\slash.md' $'path docs\r' $'path docs/a.md\r'
  'path /docs' 'path ../x' 'path docs/../a' 'path docs/..' 'path .' 'path ..' 'path ./docs' 'path docs/*' 'path *' 'path' 'path a b' 'path nonexistent'
  'path tests/fixtures/expected/ir/javac/java/spec' 'path tests/fixtures/expected/ir/javac/java/spec/Arith.ir.json'
  'fixture tests/fixtures/java/spec/Arith.java' 'fixture tests/fixtures/java/spec/Arith.kt' 'fixture tests/fixtures/java/spec/Gone.java'
  'fixture tests/fixtures/java/spec' 'fixture docs/a.md' 'fixture tests/fixtures/java/spec/Missing.java' 'fixture' 'fixture a b' 'fixture tests/fixtures/'
  'output ir javac tests/fixtures/java/spec/Arith.java' 'output ir ecj tests/fixtures/java/spec/Arith.java' 'output lean javac tests/fixtures/java/spec/Arith.java'
  'output manifest javac tests/fixtures/java/a.b/C.v2.java' 'output ir kotlinc tests/fixtures/java/spec/Arith.java' 'output ir assembler tests/fixtures/java/spec/Arith.java'
  'output ir javac tests/fixtures/java/spec/Gone.java' 'output manifest ecj tests/fixtures/java/spec/Arith.java' 'output ir javac tests/fixtures/kotlin/spec/Other.kt'
  'output ir javac tests/fixtures/java/spec/Arithmetic.java' 'output ir javac tests/fixtures/java/spec/Arith.kt' 'output bad javac tests/fixtures/java/spec/Arith.java'
  'output ir bad tests/fixtures/java/spec/Arith.java' 'output ir javac docs/a.md' 'output ir javac' 'output' 'output ir javac x y' 'output ir javac tests/fixtures/java/spec/Arith.java extra'
  'cli x' 'status milestone' 'status waiting' 'status' 'status bad' 'status milestone x' 'frobnicate' 'Path docs' 'path  docs' $'path\tdocs'
  $'cli\npath docs\nfixture tests/fixtures/java/spec/Arith.java\nstatus waiting\n'
  $'path docs\npath docs/a.md\npath docs\nfixture tests/fixtures/java/spec/Arith.java\nfixture tests/fixtures/java/spec/Arith.java\n'
  $'  path docs # a comment\n\tcli\n\n# another\nstatus milestone\n'
  $'path nope\ncli x\nzzz\nstatus q\noutput ir javac docs/a.md\nfixture docs/a.md\npath docs\n'
  $'output ir javac tests/fixtures/java/spec/Arith.java\noutput ir javac tests/fixtures/java/spec/Arith.java\noutput lean javac tests/fixtures/java/spec/Arith.java'
  $'status milestone\nstatus waiting\n' $'status waiting\nstatus milestone\ncli\ncli\n'
  $'path docs/sub\npath docs\n' $'path docs2\npath docs/sub/deep/c.md\noutput manifest javac tests/fixtures/java/a.b/C.v2.java\n'
)
n=0
for d in "${decls[@]}"; do
  s="$(printf 'K%02d' "$n")"; mkdir -p "$ck/tests/fixtures/review/$s"
  printf '%s' "$d" > "$ck/tests/fixtures/review/$s/reads"; printf '#!/bin/sh\ntrue\n' > "$ck/tests/fixtures/review/$s/run.sh"
  add "tests/fixtures/review/$s/reads" "tests/fixtures/review/$s/run.sh"
  n=$((n + 1))
done
# two sets without a declaration: one names nothing, one names a left-out path and another set (review_left_out keeps them)
mkdir -p "$ck/tests/fixtures/review/U00" "$ck/tests/fixtures/review/U01"
printf '#!/bin/sh\ntrue\n' > "$ck/tests/fixtures/review/U00/run.sh"
printf '#!/bin/sh\n# reads docs/notes and tests/fixtures/review/K07\ntrue\n' > "$ck/tests/fixtures/review/U01/run.sh"
add tests/fixtures/review/U00/run.sh tests/fixtures/review/U01/run.sh docs/notes/n.md docs/runs/r.md plan/M7.md
cd "$ck" || exit 1
MEMO_FILES="$(printf '%s\n' "${tree[@]}")"
MEMO_VERSIONS=$'java version "99" planted\nlake 0.0 planted\nLinux planted'
MEMO_TREE="$(tree_hash "$MEMO_FILES" "$MEMO_VERSIONS")"

# ---- the notes' shapes (N1, N2 of README.md): main's functions and the checkout's differ on a tree no checkout has ---------------
if [[ "$mode" == --notes ]]; then
  MEMO_FILES="$(printf '%s\n' "$(hashed 1000)  1000" "$(hashed 10.0)  10.0" "$(hashed tab)  tab$(printf '\t')" "$(hashed lead)  $(printf '\t')lead" \
                                "$(hashed tests/fixtures/review/N00/run.sh)  tests/fixtures/review/N00/run.sh")"
  mkdir -p tests/fixtures/review/N00; printf '#!/bin/sh\ntrue\n' > tests/fixtures/review/N00/run.sh
  {
    for d in 'path 1e3' 'path 10' 'path 1000' 'path tab' 'path lead'; do
      printf '%s' "$d" > tests/fixtures/review/N00/reads
      if declare -f reads_reset > /dev/null; then READS_CACHE_ACTIVE=0; reads_reset; fi
      o="$(reads_parse tests/fixtures/review/N00/run.sh 2>&1)"; rc=$?
      printf '%s | rc=%s | %s | %s\n' "$d" "$rc" "$(review_tree tests/fixtures/review/N00/run.sh)" "$(tr '\n' ';' <<<"$o")"
    done
  } > "$out/notes.txt"
  exit 0
fi

# ---- the record ---------------------------------------------------------------------------------------------------------------
runs=()
for r in tests/fixtures/review/*/run.sh; do runs+=("$r"); done
record() {   # record <mode>: one block per set, to stdout
  local r entries errors rc key d
  for r in "${runs[@]}"; do
    d="$(dirname "$r")"
    printf '== %s %s mode=%s\n' "$(review_set "$r")" "$([ -f "$d/reads" ] && printf '%q' "$(cat "$d/reads")" || echo '(no reads)')" "$1"
    [[ "$1" != tier ]] || ! declare -f reads_prepare > /dev/null || reads_prepare "$r"
    entries="$(reads_parse "$r" 2> "$w/errors")"; rc=$?; errors="$(cat "$w/errors")"
    key="$(review_tree "$r")"
    printf -- '-- entries (rc %s)\n%s\n-- errors\n%s\n-- key %s\n' "$rc" "$entries" "$errors" "$key"
  done
}
if [[ "$mode" != --main ]]; then
  # count the work: a parse per set, one path table, one install key, in the tier's mode (the checkout's functions; main has none of these)
  eval "$(declare -f _reads_parse | sed '1s/_reads_parse/k_parse/')"; eval "$(declare -f _install_key | sed '1s/_install_key/k_install/')"
  eval "$(declare -f tree_paths | sed '1s/tree_paths/k_paths/')"
  _reads_parse() { echo p >> "$w/parses"; k_parse "$@"; }
  _install_key() { echo i >> "$w/installs"; k_install "$@"; }
  tree_paths() { [[ " ${FUNCNAME[*]} " != *' reads_index '* ]] || echo t >> "$w/tables"; k_paths "$@"; }
  READS_CACHE_ACTIVE=1; reads_reset; INSTALL_KEY=""; install_prepare
  record tier > "$out/keys.tier"
  parses="$(wc -l < "$w/parses")"; installs="$(wc -l < "$w/installs")"; tables="$(wc -l < "$w/tables")"
  printf 'work in the tier mode: parses=%s sets=%s path tables=%s install keys=%s\n' "$parses" "${#runs[@]}" "$tables" "$installs"
  [[ "$parses" == "${#runs[@]}" && "$tables" == 1 && "$installs" == 1 ]] || { echo "FAIL repeated work"; exit 1; }
  READS_CACHE_ACTIVE=0; reads_reset; INSTALL_KEY=""
  record prove > "$out/keys.prove"
else
  record tier > "$out/keys.tier"; record prove > "$out/keys.prove"
fi
sed 's/ mode=prove$//' "$out/keys.prove" > "$out/keys.prove.bare"; sed 's/ mode=tier$//' "$out/keys.tier" > "$out/keys.txt"
diff "$out/keys.txt" "$out/keys.prove.bare" > /dev/null || { echo "FAIL the tier's reading and the proof's reading differ:"; diff "$out/keys.txt" "$out/keys.prove.bare" | head -20; exit 1; }
printf 'keys: %s sets recorded, the tier mode and the proof mode agree\n' "${#runs[@]}"

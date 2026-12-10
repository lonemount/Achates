#!/usr/bin/env bash
# M5-T10a: compare legacy keys, parse output, diagnostics and status with main's
# functions on the same immutable tree. New cli loaded declarations are parsed
# here and checked by review-loaded-test.sh; main predates that opt-in form.
# Scratch declarations are not fixtures.
set -uo pipefail
cd "${BASH_SOURCE[0]%/*}/.."
baseline="$(git rev-parse main)" || exit 1
mkdir -p .achates-cache
work="$(mktemp -d "$PWD/.achates-cache/reads-equality.XXXXXX")" || exit 1
trap 'rm -rf "$work"' EXIT
. scripts/gate.sh
tree_files "$PWD" > "$work/tree"
tree_versions "$PWD" > "$work/versions"
git show "$baseline:scripts/gate.sh" | sed '/^cd /d; /^\. scripts\/gate-budget.sh$/d' > "$work/main-gate.sh"
git show "$baseline:scripts/review-reads.sh" > "$work/main-reads.sh"
MEMO_FILES="$(< "$work/tree")"
: > "$work/runs"; : > "$work/loaded-runs"
mkdir -p "$work/loaded"
while IFS= read -r run; do
  declaration="$(reads_file "$run")" || declaration=''
  if [[ -n "$declaration" ]] && grep -qE '^[[:space:]]*cli[[:space:]]+loaded([[:space:]]*(#.*)?)?$' "$declaration"; then
    reads_parse "$run" > "$work/loaded/$(review_set "$run").entries" || exit 1
    printf '%s\n' "$run" >> "$work/loaded-runs"
  else printf '%s\n' "$run" >> "$work/runs"; fi
done < <(review_runs)
real_count="$(wc -l < "$work/runs")"

# Each accepted form, every diagnostic branch, multi-error order, comments,
# duplicate selections, no final newline, directory/prefix boundaries and gone files.
declarations=(
  '' '# empty' 'path docs/testing.md' 'path docs/' 'path docs//'
  'fixture tests/fixtures/java/spec/Arith.java'
  'output ir javac tests/fixtures/java/spec/Arith.java'
  'output lean javac tests/fixtures/java/spec/Arith.java'
  'output manifest javac tests/fixtures/java/spec/Arith.java'
  'cli' 'status milestone' 'status waiting'
  $'cli\nstatus milestone\nstatus waiting\npath docs/testing.md\npath docs/testing.md # duplicate'
  'path gone-file' 'path gone-directory/' 'path synthetic/sub'
  'path docs\/testing.md' 'path docs\057testing.md' 'path docs\q/testing.md' 'path docs\000/testing.md'
  'output ir javac tests/fixtures/synthetic/Exact.java'
  'output ir javac tests/fixtures/synthetic/Directory.java'
  'output ir javac tests/fixtures/synthetic/Prefix.java'
  'output ir javac tests/fixtures/synthetic/Boundary.java'
  'path' 'path docs extra' 'path /docs' 'path ../docs' 'path docs/../x'
  'path docs/..' 'path ..' 'path .' 'path ./docs' 'path docs/*'
  'path nonexistent' 'path doc' 'fixture' 'fixture tests/fixtures/java/spec/Arith.java extra'
  'fixture docs/testing.md' 'fixture tests/fixtures/missing.java' 'fixture tests/fixtures/java/spec'
  'output' 'output ir javac' 'output ir javac tests/fixtures/java/spec/Arith.java extra'
  'output bad javac tests/fixtures/java/spec/Arith.java'
  'output ir bad tests/fixtures/java/spec/Arith.java'
  'output ir javac docs/testing.md' 'output ir javac tests/fixtures/missing.java'
  'output ir javac tests/fixtures/synthetic/NoGolden.java'
  'cli extra' 'status milestone extra' 'status' 'status unknown' 'unknown x'
  $'path\ncli extra\nunknown\nstatus nope' $'  cli # comment\n\tstatus milestone\n'
)
zero="$(printf '%064d' 0)"
for path in gone-file gone-directory/child; do printf 'gone %s\n' "$path" >> "$work/tree"; done
for path in synthetic/sub/file tests/fixtures/synthetic/{Exact,Directory,Prefix,Boundary,NoGolden}.java \
            tests/fixtures/expected/ir/javac/synthetic/Exact \
            tests/fixtures/expected/ir/javac/synthetic/Directory/file \
            tests/fixtures/expected/ir/javac/synthetic/Prefix.json \
            tests/fixtures/expected/ir/javac/synthetic/BoundaryOther.json; do
  printf '%s  %s\n' "$zero" "$path" >> "$work/tree"
done
for i in "${!declarations[@]}"; do
  dir="$work/planted/case$i"; mkdir -p "$dir"
  printf '%s' "${declarations[i]}" > "$dir/reads"
  printf '%s/run.sh\n' "$dir" >> "$work/runs"
done
mkdir -p "$work/planted/absent"
printf '%s/run.sh\n' "$work/planted/absent" >> "$work/runs"

gather() {
  local mode="$1" run i=0 rc
  local -a key_runs=()
  mapfile -t key_runs < "$work/runs"
  mkdir -p "$work/$mode"
  MEMO_FILES="$(< "$work/tree")"; MEMO_VERSIONS="$(< "$work/versions")"
  if [[ "$mode" == after ]]; then
    eval "$(declare -f _reads_parse | sed '1s/_reads_parse/reads_test_parser/')"
    eval "$(declare -f _install_key | sed '1s/_install_key/reads_test_install/')"
    eval "$(declare -f tree_paths | sed '1s/tree_paths/reads_test_paths/')"
    local parse_count=0
    _reads_parse() { parse_count=$((parse_count + 1)); reads_test_parser "$@"; }
    _install_key() { echo call >> "$work/install-calls"; reads_test_install; }
    tree_paths() {
      [[ " ${FUNCNAME[*]} " != *' reads_index '* ]] || echo call >> "$work/index-calls"
      reads_test_paths
    }
    READS_CACHE_ACTIVE=1; reads_reset; review_keys_reset; reads_index; INSTALL_KEY=""; install_prepare
    for run in "${key_runs[@]}"; do reads_prepare "$run"; done
    review_keys_prepare "${key_runs[@]}"
  fi
  for run in "${key_runs[@]}"; do
    [[ "$mode" != after ]] || reads_prepare "$run"
    rc=0; reads_parse "$run" > "$work/$mode/$i.entries" 2> "$work/$mode/$i.errors" || rc=$?
    printf '%s\n' "$rc" > "$work/$mode/$i.rc"
    review_tree "$run" > "$work/$mode/$i.key" 2> "$work/$mode/$i.key-errors"
    i=$((i + 1))
  done
  if [[ "$mode" == after ]]; then
    [[ "$parse_count" == "$i" && "$(wc -l < "$work/install-calls")" == 1 && "$(wc -l < "$work/index-calls")" == 1 ]] || {
      echo "repeated work: parses=$parse_count expected=$i install=$(wc -l < "$work/install-calls") paths=$(wc -l < "$work/index-calls")" >&2
      return 1
    }
  fi
  [[ -z "${READS_TMP:-}" ]] || { rm -rf "$READS_TMP"; READS_TMP=""; }
}
TIMEFORMAT='wall=%R user=%U sys=%S'
( . "$work/main-gate.sh"; . "$work/main-reads.sh"; time gather before ) 2> "$work/before.time"
rc=$?; [[ "$rc" == 0 ]] || exit "$rc"
( time gather after ) 2> "$work/after.time"
rc=$?; [[ "$rc" == 0 ]] || exit "$rc"
diff -r "$work/before" "$work/after" || exit 1

# P2's acceptance on the complete current inventory. The legacy function is
# the code review_tree used before the parallel preparation; the new list is
# read from the gate_jobs-wide run. Change only the recorded hash in MEMO_FILES so the
# declared-path, undeclared-set and record-path plants cannot affect parsing.
all_key_equality() {
  local label="$1" run dir
  dir="$work/all-$label"
  local -a runs=()
  mapfile -t runs < <(review_runs)
  mkdir -p "$dir"; : > "$dir/old"; : > "$dir/new"
  INSTALL_KEY=""; READS_CACHE_ACTIVE=1; reads_reset; review_keys_reset
  for run in "${runs[@]}"; do printf '%s\t%s\n' "$(review_set "$run")" "$(review_tree_legacy "$run" 2>/dev/null)" >> "$dir/old"; done
  review_keys_prepare "${runs[@]}" || return 1
  for run in "${runs[@]}"; do printf '%s\t%s\n' "$(review_set "$run")" "$(review_tree "$run" 2>/dev/null)" >> "$dir/new"; done
  cmp -s "$dir/old" "$dir/new" || { diff -u "$dir/old" "$dir/new" >&2; return 1; }
  printf 'review keys: %s: %s keys byte-equal\n' "$label" "${#runs[@]}"
}
plant_listing() {
  local path="$1" hash=ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
  awk -v p="$path" -v h="$hash" '{ path = ($1 == "gone") ? substr($0, 6) : substr($0, 67); if (path == p) print h substr($0, 65); else print }' "$work/tree"
}
MEMO_FILES="$(< "$work/tree")"; all_key_equality base || exit 1
MEMO_FILES="$(plant_listing tests/fixtures/review/C1-S5-f1/run.sh)"; all_key_equality declared-path-plant || exit 1
MEMO_FILES="$(plant_listing tests/fixtures/review/M6-S1-f4/run.sh)"; all_key_equality undeclared-set-plant || exit 1
MEMO_FILES="$(plant_listing docs/notes/m12-s3-test-review.md)"; all_key_equality record-path-plant || exit 1

printf 'reads equality: %s real legacy sets, %s planted declarations plus absent reads; keys, entries, errors and status equal %s byte for byte\n' \
  "$real_count" "${#declarations[@]}" "$baseline"
printf 'reads loaded: %s real opt-in declarations parse; worlds checked by review-loaded-test.sh\n' "$(wc -l < "$work/loaded-runs")"
printf 'before: '; cat "$work/before.time"
printf 'after:  '; cat "$work/after.time"
printf 'reads work: each declaration parsed once, one path table, one install key; exact per-set keys started gate_jobs at a time\n'

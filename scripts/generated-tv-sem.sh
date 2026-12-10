#!/usr/bin/env bash
# Validate or semantics-diff the exact generated packages written by scripts/gen-step.sh's differential.
#
# The generator step records seed/count/chunk under build/gen-step and writes one artifact beside every package under
# build/gen/s<seed>-n<count>/lean. The sem-diff row compares each package; the tv row builds/replays the two Lean libraries once, then
# builds, validates and audits each package. Each row memoizes a unit only after all of that row's phases pass. A failed or interrupted
# unit is never memoized; units that passed before an interrupted row remain memoized.
#
#   scripts/generated-tv-sem.sh sem-diff
#   scripts/generated-tv-sem.sh tv
#   scripts/generated-tv-sem.sh --self-test
#
# Test overrides use the TV_* names shared with tv-build.sh. GEN_TV_SEM_STATE, GEN_TV_SEM_CACHE, GEN_TV_SEM_REPORTS and
# GEN_TV_SEM_DEP_ROOTS isolate the self-test.
set -uo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
script="$here/scripts/generated-tv-sem.sh"
root="$here"
mode=run
row=""

usage() {
  echo "usage: scripts/generated-tv-sem.sh sem-diff|tv [--root DIR] | --self-test" >&2
  exit 2
}

while [ $# -gt 0 ]; do
  case "$1" in
    sem-diff|tv) [ -z "$row" ] || usage; row="$1"; shift ;;
    --root) [ $# -ge 2 ] || usage; root="$(cd "$2" 2>/dev/null && pwd)" || usage; shift 2 ;;
    --worker) mode=worker; shift; break ;;
    --timed-worker) mode=timed-worker; shift; break ;;
    --self-test) mode=selftest; shift; [ $# = 0 ] || usage ;;
    *) usage ;;
  esac
done
[ "$mode" != run ] || [ -n "$row" ] || usage

cli="${GEN_TV_SEM_CLI:-$root/bin/achates}"
lake="${TV_LAKE:-$root/scripts/lake.sh}"
statements="${TV_CHECK_STATEMENTS:-$root/scripts/check_statements.lean}"
axioms="${TV_AUDIT_AXIOMS:-$root/scripts/audit-axioms.sh}"
proof_check="${TV_CHECK_PROOF:-$root/scripts/check-proof-statements.sh}"
validation="${TV_VALIDATION:-$root/scripts/tv-check.sh}"
state="${GEN_TV_SEM_STATE:-$root/build/gen-step}"
cache_root="${GEN_TV_SEM_CACHE:-${ACHATES_CACHE:-$root/.achates-cache}/generated-tv-sem}"
report_root="${GEN_TV_SEM_REPORTS:-$root/build/generated-${row:-tv-sem}-reports}"

hash_tree() { # hash_tree <path>...
  local path file
  for path in "$@"; do
    if [ -f "$path" ]; then printf 'f %s\0' "$path"; sha256sum < "$path"
    elif [ -d "$path" ]; then
      while IFS= read -r -d '' file; do printf 'f %s\0' "$file"; sha256sum < "$file"; done \
        < <(find -P "$path" -type f -print0 | LC_ALL=C sort -z)
    else printf 'absent %s\n' "$path"; fi
  done | sha256sum | cut -c1-64
}

library_digest() {
  {
    while IFS= read -r -d '' file; do printf 'f %s\0' "$file"; sha256sum < "$file"; done \
      < <(find -P "$root/lean" -type f -name '*.olean' -print0 | LC_ALL=C sort -z)
    printf 'f %s\0' "$root/lean/AchatesProof/TvCheck/Main.lean"
    sha256sum < "$root/lean/AchatesProof/TvCheck/Main.lean"
  } | sha256sum | cut -c1-64
}

base_key() {
  local -a deps
  if [ -n "${GEN_TV_SEM_DEP_ROOTS:-}" ]; then read -r -a deps <<< "$GEN_TV_SEM_DEP_ROOTS"
  else
    deps=("$root/lean/AchatesExec.lean" "$root/lean/AchatesExec" "$root/lean/AchatesProof.lean" "$root/lean/AchatesProof"
      "$root/lean/lakefile.toml" "$root/lean/lake-manifest.json" "$root/lean/lean-toolchain" "$root/frontend" "$root/generator"
      "$root/build/install/achates" "$root/bin/achates" "$script" "$root/scripts/tv-check.sh" "$root/scripts/check_statements.lean"
      "$root/scripts/audit-axioms.sh" "$root/scripts/check-proof-statements.sh" "$root/scripts/lake.sh" "$root/scripts/proof-suite.sh"
      "$root/docs/promise/proof-templates.md")
  fi
  { hash_tree "${deps[@]}"; "$cli" --version 2>&1 || true; bash "$lake" --root "$root" --version 2>&1 || true; java -version 2>&1 || true; } \
    | sha256sum | cut -c1-64
}

replay_library() {
  local log="$report_root/library-replay.log" rc
  bash "$lake" --root "$root" -C "$root/lean" env lean --run "$root/lean/AchatesProof/TvCheck/Main.lean" \
    --replay-modules AchatesProof > "$log" 2>&1; rc=$?
  if [ "$rc" = 0 ] && [ "$(wc -l < "$log")" = 1 ] \
      && grep -Eq '^replay: ok: [0-9]+ declarations of [0-9]+ modules replayed from the toolchain, [0-9]+ unsafe or partial not added, [0-9]+ duplicate theorems checked and dropped$' "$log"; then
    cat "$log"
    return 0
  fi
  echo "generated tv/sem: FAIL: the library replay" >&2
  sed -n '1,20p' "$log" >&2
  return 1
}

package_hash() { # only package inputs, never .lake outputs
  local package="$1" file
  while IFS= read -r -d '' file; do printf 'f %s\0' "${file#"$package/"}"; sha256sum < "$file"; done \
    < <(find -P "$package" -maxdepth 1 -type f \( -name '*.lean' -o -name 'lakefile.toml' -o -name 'lean-toolchain' \
      -o -name '.achates-generated-unit' -o -name '.achates-ir.json' -o -name '.achates-manifest.json' \) -print0 | LC_ALL=C sort -z) \
    | sha256sum | cut -c1-64
}

uncovered_kinds() {
  awk '
    /^-- tv-kinds: / { kinds = substr($0, 14); next }
    /^-- tv-covered: no$/ {
      n = split(kinds, a, /, */)
      for (i = 1; i <= n; i++) if (a[i] != "") count[a[i]]++
    }
    END { for (k in count) printf "%s\t%d\n", k, count[k] }
  ' "$1" | LC_ALL=C sort
}

worker() { # <sem-diff|tv> <base key> <run dir> <package>
  [ $# = 4 ] || return 2
  local worker_row="$1" base="$2" run="$3" package="$4" metadata
  local compiler unit tag result log listing class_hash source_hash key memo digest_before digest_after accepted theorems rc
  [ "$worker_row" = sem-diff ] || [ "$worker_row" = tv ] || return 2
  metadata="$package/.achates-generated-unit"
  compiler="$(basename "$(dirname "$package")")"
  unit="$(awk -F'\t' '$1=="unit" {print $2}' "$metadata")"
  [ -n "$unit" ] || return 2
  tag="$(printf '%s' "$unit" | sha256sum | cut -c1-20)"
  result="$report_root/$tag.result"; log="$report_root/$tag.log"; listing="$report_root/$tag.listing"
  class_hash="$(cat "$report_root/classes-$compiler.sha256")" || return 2
  source_hash="$(package_hash "$package")" || return 2
  key="$(printf '%s\0%s\0%s\0%s\n' "$base" "$unit" "$class_hash" "$source_hash" | sha256sum | cut -c1-64)"
  memo="$cache_root/$worker_row/${key:0:2}/$key"
  if [ -s "$memo" ]; then cp "$memo" "$result"; printf 'memoized\t%s\n' "$unit" >> "$result"; return 0; fi
  mkdir -p "$(dirname "$memo")" "$report_root"
  : > "$log"
  if [ "$worker_row" = sem-diff ]; then
    "$cli" diff --sem --method all --profile quick --no-fixtures --generated 0 --generated-unit "$package" >> "$log" 2>&1; rc=$?
    if [ "$rc" != 0 ]; then
      printf 'fail\t%s\tsem-diff (exit %s)\n' "$unit" "$rc" > "$result"
      return 0
    fi
    printf 'ok\t%s\n' "$unit" > "$result"
    cp "$result" "$memo.tmp.$$" && mv "$memo.tmp.$$" "$memo"
    return 0
  fi
  digest_before="$(library_digest)" || { printf 'fail\t%s\tlibrary digest before unit\n' "$unit" > "$result"; return 0; }
  if ! bash "$lake" --root "$root" -C "$package" build Types Consts Funs Ir Tv >> "$log" 2>&1; then
    printf 'fail\t%s\tlake build Types Consts Funs Ir Tv\n' "$unit" > "$result"; return 0
  fi
  if ! bash "$validation" --package "$package" --manifest "$package/.achates-manifest.json" --ir "$package/.achates-ir.json" >> "$log" 2>&1; then
    printf 'fail\t%s\tvalidation check\n' "$unit" > "$result"; return 0
  fi
  if ! bash "$lake" --root "$root" -C "$package" env lean --run "$statements" Types Consts Funs Ir Tv \
      --manifest Ir.doc "$package/.achates-manifest.json" "$package/.achates-ir.json" > "$listing" 2>> "$log"; then
    printf 'fail\t%s\tstatement listing\n' "$unit" > "$result"; return 0
  fi
  if ! bash "$axioms" "$listing" >> "$log" 2>&1; then
    printf 'fail\t%s\taxiom audit (standard axioms and bv_decide certificates)\n' "$unit" > "$result"; return 0
  fi
  if ! bash "$proof_check" --decide --root "$root" --listing "$listing" >> "$log" 2>&1; then
    printf 'fail\t%s\tmanifest words or statement audit\n' "$unit" > "$result"; return 0
  fi
  digest_after="$(library_digest)" || digest_after=""
  if [ -z "$digest_after" ] || [ "$digest_before" != "$digest_after" ]; then
    printf 'fail\t%s\tthe library build changed during the unit\n' "$unit" > "$result"; return 0
  fi
  accepted="$(grep -c '^entry' "$listing" || true)"; theorems="$(grep -c '^tv' "$listing" || true)"
  {
    printf 'ok\t%s\t%s\t%s\n' "$unit" "$accepted" "$theorems"
    while IFS=$'\t' read -r kind count; do [ -n "$kind" ] && printf 'uncovered\t%s\t%s\t%s\n' "$unit" "$kind" "$count"; done \
      < <(uncovered_kinds "$package/Tv.lean")
  } > "$result"
  cp "$result" "$memo.tmp.$$" && mv "$memo.tmp.$$" "$memo"
}

process_tree_rss_kib() { # <root pid>: current aggregate RSS of that process tree
  local queue="$1" pid children rss total=0
  while [ -n "$queue" ]; do
    pid="${queue%% *}"
    if [ "$queue" = "$pid" ]; then queue=""; else queue="${queue#* }"; fi
    rss="$(awk '$1=="VmRSS:" {print $2; exit}' "/proc/$pid/status" 2>/dev/null || true)"
    [[ "$rss" =~ ^[0-9]+$ ]] && total=$((total + rss))
    children=""
    [ ! -r "/proc/$pid/task/$pid/children" ] || children="$(<"/proc/$pid/task/$pid/children")"
    [ -z "$children" ] || queue="${queue:+$queue }$children"
  done
  printf '%s\n' "$total"
}

timed_worker() { # <sem-diff|tv> <base key> <run dir> <package>
  [ $# = 4 ] || return 2
  local worker_row="$1" base="$2" run="$3" package="$4" metadata unit tag result metrics rc
  local wall user sys cpu rss peak=0 verdict measure_pid worker_stderr
  metadata="$package/.achates-generated-unit"
  unit="$(awk -F'\t' '$1=="unit" {print $2}' "$metadata")"
  [ -n "$unit" ] || return 2
  tag="$(printf '%s' "$unit" | sha256sum | cut -c1-20)"
  result="$report_root/$tag.result"; metrics="$report_root/$tag.metrics"
  worker_stderr="$report_root/$tag.worker.err"
  ( TIMEFORMAT=$'%R\t%U\t%S'; { time bash "$script" --root "$root" --worker "$worker_row" "$base" "$run" "$package" \
      2> "$worker_stderr"; } 2> "$metrics" ) &
  measure_pid=$!
  while kill -0 "$measure_pid" 2>/dev/null; do
    rss="$(process_tree_rss_kib "$measure_pid")"
    [ "$rss" -le "$peak" ] || peak="$rss"
    sleep .05
  done
  wait "$measure_pid"; rc=$?
  [ ! -s "$worker_stderr" ] || { mkdir -p "$report_root"; cat "$worker_stderr" >> "$report_root/$tag.log"; }
  IFS=$'\t' read -r wall user sys < "$metrics" || { wall=-; user=0; sys=0; }
  cpu="$(awk -v u="$user" -v s="$sys" 'BEGIN {printf "%.2f", u+s}')"
  verdict=error
  if [ -s "$result" ]; then
    verdict="$(awk -F'\t' 'NR==1 {print $1; exit}' "$result")"
    grep -q $'^memoized\t' "$result" && verdict="$verdict-memoized"
  fi
  printf '%s\t%s\t%s\t%s\t%s\n' "$unit" "$verdict" "$wall" "$cpu" "$peak"
  return "$rc"
}

complete_units() { # <run> <count> <chunk>: package directories, one per expected compiler/chunk
  local run="$1" count="$2" chunk="$3" compiler n index package seen expected
  n=$(((count + chunk - 1) / chunk)); expected=$((n * 3)); seen=0
  for compiler in ecj javac kotlinc; do
    for ((index=0; index<n; index++)); do
      printf -v package '%s/lean/%s/c%04d' "$run" "$compiler" "$index"
      if [ ! -s "$package/.achates-generated-unit" ] || [ ! -s "$package/.achates-ir.json" ] || [ ! -s "$package/.achates-manifest.json" ]; then
        echo "generated tv/sem: missing artifact for $compiler chunk $index: $package" >&2
        return 1
      fi
      printf '%s\0' "$package"; seen=$((seen + 1))
    done
  done
  [ "$seen" = "$expected" ]
}

workers_pid=""; workers_grace=""; workers_stopping=0
stop_workers() {
  workers_stopping=1
  [ -n "$workers_pid" ] && kill -TERM -- "-$workers_pid" 2>/dev/null || :
  ( sleep "${GEN_TV_SEM_GRACE:-20}"; [ -n "$workers_pid" ] && kill -KILL -- "-$workers_pid" 2>/dev/null || : ) &
  workers_grace=$!
}

run_workers() { # <sem-diff|tv> <base> <run> <unit-file>
  local worker_row="$1" base="$2" run="$3" units="$4" jobs="${JOBS:-3}" rc
  setsid xargs -0 -n 1 -P "$jobs" bash "$script" --root "$root" --timed-worker "$worker_row" "$base" "$run" < "$units" &
  workers_pid=$!; workers_stopping=0; workers_grace=""
  trap stop_workers INT TERM
  while true; do
    wait "$workers_pid"; rc=$?
    kill -0 "$workers_pid" 2>/dev/null || break
  done
  trap - INT TERM
  if [ -n "$workers_grace" ]; then kill "$workers_grace" 2>/dev/null || :; wait "$workers_grace" 2>/dev/null || :; fi
  if [ "$workers_stopping" = 1 ]; then
    kill -KILL -- "-$workers_pid" 2>/dev/null || :
    echo "generated tv/sem: stopped. Every unit that passed is memoized; rerun the row after resuming the generator step."
    return 143
  fi
  return "$rc"
}

run() {
  local seed count chunk run base units compiler packages accepted theorems failures memoized bad=0 rc
  local unit_count compared_methods document_methods unit tag package phase
  [ "$row" = sem-diff ] || [ "$row" = tv ] || return 2
  seed="$(cat "$state/seed" 2>/dev/null)" && count="$(cat "$state/count" 2>/dev/null)" && chunk="$(cat "$state/chunk" 2>/dev/null)" \
    || { echo "generated tv/sem: generator state is incomplete under $state" >&2; return 2; }
  [[ "$seed" =~ ^[0-9]+$ && "$count" =~ ^[1-9][0-9]*$ && "$chunk" =~ ^[1-9][0-9]*$ ]] \
    || { echo "generated tv/sem: generator state has a malformed seed, count or chunk" >&2; return 2; }
  run="$root/build/gen/s$seed-n$count"
  [ -d "$run" ] || { echo "generated tv/sem: the generator run is absent: $run" >&2; return 2; }
  rm -rf "$report_root"; mkdir -p "$report_root"
  units="$report_root/units"; complete_units "$run" "$count" "$chunk" > "$units" || return 1
  for compiler in ecj javac kotlinc; do hash_tree "$run/classes/$compiler" > "$report_root/classes-$compiler.sha256" || return 1; done
  unit_count=$(( ((count + chunk - 1) / chunk) * 3 ))
  compared_methods="$(awk -F'\t' '$1=="method" {n++} END {print n+0}' "$run"/lean/*/*/.achates-generated-unit)"
  document_methods="$(awk -F'\t' '$1=="methods-in-document" {n+=$2} END {print n+0}' "$run"/lean/*/*/.achates-generated-unit)"
  printf 'generated %s: reads %s unit(s), %s compared method(s), %s method(s) in their documents\n' \
    "$row" "$unit_count" "$compared_methods" "$document_methods"
  printf 'unit\tresult\twall seconds\tCPU seconds\tpeak RSS KiB\n'
  if [ "$row" = tv ]; then
    if ! bash "$lake" --root "$root" -C "$root/lean" build AchatesProof AchatesProof.TvCheck.Main > "$report_root/library-build.log" 2>&1; then
      echo "generated tv: FAIL: cannot build the library replay program" >&2
      sed -n '1,20p' "$report_root/library-build.log" >&2
      return 1
    fi
    replay_library || return 1
  fi
  base="$(base_key)" || { echo "generated tv/sem: cannot compute the memo key" >&2; return 2; }
  export GEN_TV_SEM_CLI="$cli" TV_LAKE="$lake" TV_CHECK_STATEMENTS="$statements" TV_AUDIT_AXIOMS="$axioms"
  export TV_CHECK_PROOF="$proof_check" TV_VALIDATION="$validation" GEN_TV_SEM_STATE="$state" GEN_TV_SEM_CACHE="$cache_root"
  export GEN_TV_SEM_REPORTS="$report_root" GEN_TV_SEM_DEP_ROOTS="${GEN_TV_SEM_DEP_ROOTS:-}"
  run_workers "$row" "$base" "$run" "$units"; rc=$?
  [ "$rc" = 0 ] || return "$rc"
  while IFS= read -r -d '' package; do
    unit="$(awk -F'\t' '$1=="unit" {print $2}' "$package/.achates-generated-unit")"
    tag="$(printf '%s' "$unit" | sha256sum | cut -c1-20)"
    [ -s "$report_root/$tag.result" ] || printf 'fail\t%s\tno verdict (the worker ended without a result)\n' "$unit" > "$report_root/$tag.result"
  done < "$units"
  failures="$(awk -F'\t' '$1=="fail" {n++} END {print n+0}' "$report_root"/*.result)"
  if [ "$row" = sem-diff ]; then
    if [ "$failures" != 0 ]; then
      while IFS=$'\t' read -r _ unit phase; do
        [ -n "$unit" ] || continue
        echo "generated sem-diff: FAIL: $unit: $phase (log $report_root/$(printf '%s' "$unit" | sha256sum | cut -c1-20).log)" >&2
      done < <(grep -h '^fail' "$report_root"/*.result)
      bad=1
    fi
    "$cli" diff --sem --method all --profile quick --no-fixtures --generated 0 --generated-units-root "$run/lean" \
      > "$report_root/sem-diff.out" 2> "$report_root/sem-diff.err"; rc=$?
    cat "$report_root/sem-diff.out"; cat "$report_root/sem-diff.err" >&2
    [ "$rc" = 0 ] || bad=1
    return "$bad"
  fi
  packages="$(awk -F'\t' '$1=="ok" || $1=="fail" {n++} END {print n+0}' "$report_root"/*.result)"
  accepted="$(awk -F'\t' '$1=="ok" {s+=$3} END {print s+0}' "$report_root"/*.result)"
  theorems="$(awk -F'\t' '$1=="ok" {s+=$4} END {print s+0}' "$report_root"/*.result)"
  memoized="$(awk -F'\t' '$1=="memoized" {n++} END {print n+0}' "$report_root"/*.result)"
  printf 'tv-build summary\npackages\taccepted methods\ttheorems built\tfailures\tmemoized\n%s\t%s\t%s\t%s\t%s\n' \
    "$packages" "$accepted" "$theorems" "$failures" "$memoized"
  echo 'uncovered methods by construct kind'
  awk -F'\t' '$1=="uncovered" {n[$3]+=$4} END {for (k in n) printf "%s\t%d\n", k, n[k]}' "$report_root"/*.result | LC_ALL=C sort
  echo 'failures by package and phase'
  awk -F'\t' '$1=="fail" {printf "%s\t%s\n", $2, $3}' "$report_root"/*.result | LC_ALL=C sort
  echo 'generated package capacity'
  awk -F'\t' '$1=="methods-in-document" {if ($2>max) {max=$2; file=FILENAME}} END {print "largest methods in one document\t" max "\t" file}' \
    "$run"/lean/*/*/.achates-generated-unit
  awk -F'\t' '$1=="longest-call-cycle" {if ($2>max) {max=$2; file=FILENAME}} END {print "longest call cycle\t" max+0 "\t" file}' \
    "$run"/lean/*/*/.achates-generated-unit
  if [ "$failures" != 0 ]; then
    while IFS=$'\t' read -r _ unit phase; do
      [ -n "$unit" ] || continue
      echo "generated tv: FAIL: $unit: $phase (log $report_root/$(printf '%s' "$unit" | sha256sum | cut -c1-20).log)" >&2
    done < <(grep -h '^fail' "$report_root"/*.result)
    bad=1
  fi
  return "$bad"
}

self_test_make_run() { # <scratch> <name>
  local scratch="$1" name="$2" compiler package
  mkdir -p "$scratch/$name/state" "$scratch/root/build/gen/s7-n1/classes" "$scratch/root/build/gen/s7-n1/lean"
  printf '7\n' > "$scratch/$name/state/seed"; printf '1\n' > "$scratch/$name/state/count"; printf '1\n' > "$scratch/$name/state/chunk"
  for compiler in ecj javac kotlinc; do
    mkdir -p "$scratch/root/build/gen/s7-n1/classes/$compiler/gen"
    printf 'class %s\n' "$compiler" > "$scratch/root/build/gen/s7-n1/classes/$compiler/gen/G0000.class"
    package="$scratch/root/build/gen/s7-n1/lean/$compiler/c0000"; mkdir -p "$package"
    printf '%s\nunit\tgen/%s/s7/c0000\ncompiler\t%s\nmethods-in-document\t2\nlongest-call-cycle\t1\nmethod\tgen.G0000#f()I\t\n' \
      'achates-generated-unit/1' "$compiler" "$compiler" > "$package/.achates-generated-unit"
    printf '{"ir":"%s"}\n' "$compiler" > "$package/.achates-ir.json"
    printf '{"manifest":"%s"}\n' "$compiler" > "$package/.achates-manifest.json"
    printf '%s\n' '-- tv-kinds: expr.const' '-- tv-covered: no' > "$package/Tv.lean"
    : > "$package/Ir.lean"; : > "$package/Types.lean"; : > "$package/Consts.lean"; : > "$package/Funs.lean"
  done
}

self_test() {
  local scratch out rc bad=0 pid before after ecj_calls javac_calls
  check() { if [ "$2" = 0 ]; then echo "generated tv/sem self-test ok: $1"; else echo "generated tv/sem self-test FAIL: $1"; bad=1; fi; }
  scratch="$(mktemp -d "$here/build/generated-tv-sem-self-test.XXXXXX")" || return 2
  trap 'rm -rf "$scratch"' RETURN
  mkdir -p "$scratch/root/lean/AchatesProof/TvCheck" "$scratch/tools" "$scratch/root/bin"
  printf 'def main : IO Unit := pure ()\n' > "$scratch/root/lean/AchatesProof/TvCheck/Main.lean"
  printf 'compiled library\n' > "$scratch/root/lean/AchatesProof.olean"
  cat > "$scratch/tools/lake" <<'SH'
#!/usr/bin/env bash
case " $* " in
  *' --version '*) echo fake-lake ;;
  *' build AchatesProof AchatesProof.TvCheck.Main '*) : ;;
  *' --replay-modules AchatesProof '*) printf 'replay: ok: 2 declarations of 1 modules replayed from the toolchain, 0 unsafe or partial not added, 0 duplicate theorems checked and dropped\n' ;;
  *' build Types Consts Funs Ir Tv '*)
    package=""
    while [ "$#" -gt 0 ]; do
      if [ "$1" = -C ]; then package="$2"; break; fi
      shift
    done
    compiler="$(basename "$(dirname "$package")")"
    printf '%s\n' "$compiler" >> "$FAKE_TV_LOG"
    case "${FAKE_TV_MODE:-pass}:$compiler" in
      fail:*) echo 'planted tv failure' >&2; exit 1 ;;
      stop:javac) : > "$FAKE_HANG"; sleep 300 ;;
    esac ;;
  *' env lean --run '*' Types Consts Funs Ir Tv '*) printf '%s\n' 'entry\tIr.doc\tgen.G0000#f()I\tw\tw' 'tv\tgen.G0000.f.tv' ;;
  *) echo "unexpected fake lake: $*" >&2; exit 2 ;;
esac
SH
  cat > "$scratch/tools/pass" <<'SH'
#!/usr/bin/env bash
exit 0
SH
  cat > "$scratch/tools/tv-check" <<'SH'
#!/usr/bin/env bash
printf 'tv-check: 1 accepted, 1 validated, 0 uncovered\n'
SH
  cat > "$scratch/root/bin/achates" <<'SH'
#!/usr/bin/env bash
if [ "${1:-}" = --version ]; then echo fake-achates; exit 0; fi
printf '%s\n' "$*" >> "$FAKE_LOG"
case " $* " in
  *' --generated-units-root '*) [ "${FAKE_SEM_MODE:-pass}" != fail ] || exit 1 ;;
  *' --generated-unit '*)
    compiler="$(basename "$(dirname "${!#}")")"
    case "${FAKE_SEM_MODE:-pass}:$compiler" in
      fail:*) echo 'planted sem mismatch' >&2; exit 1 ;;
    esac ;;
  *) echo "unexpected fake achates: $*" >&2; exit 2 ;;
esac
printf '%s\n' 'diff, profile quick' 'result rows mismatch timeouts not run stop fail jvm ms model ms method (unit)' \
  'pass 1 0 0 0 0 1 1 gen.G0000#f()I (gen/fake/s7/c0000)' \
  '1 method(s) in 1 unit(s): 1 pass, 0 fail, 0 not modeled, 0 error(s); 1 row(s), 0 mismatch(es); 1 memoized' \
  '0 JVM timeout(s), 0 model timeout(s), 0 crash(es); 0 model row(s) not run; 0 failure(s) stopped batches'
SH
  chmod +x "$scratch/tools/lake" "$scratch/tools/pass" "$scratch/tools/tv-check" "$scratch/root/bin/achates"
  self_test_make_run "$scratch" pass
  export GEN_TV_SEM_CLI="$scratch/root/bin/achates" TV_LAKE="$scratch/tools/lake" TV_CHECK_STATEMENTS="$scratch/tools/check.lean"
  export TV_AUDIT_AXIOMS="$scratch/tools/pass" TV_CHECK_PROOF="$scratch/tools/pass" TV_VALIDATION="$scratch/tools/tv-check"
  export GEN_TV_SEM_DEP_ROOTS="$scratch/root/lean $script $scratch/tools" FAKE_LOG="$scratch/calls" FAKE_TV_LOG="$scratch/tv-calls"
  export FAKE_HANG="$scratch/hang"
  : > "$TV_CHECK_STATEMENTS"; : > "$FAKE_LOG"; : > "$FAKE_TV_LOG"

  out="$(GEN_TV_SEM_STATE="$scratch/pass/state" GEN_TV_SEM_CACHE="$scratch/pass/cache" GEN_TV_SEM_REPORTS="$scratch/sem/reports" \
    FAKE_SEM_MODE=pass bash "$script" sem-diff --root "$scratch/root" 2>&1)"; rc=$?
  before="$(grep -c -- '--generated-unit ' "$FAKE_LOG" || true)"
  out="$out
$(GEN_TV_SEM_STATE="$scratch/pass/state" GEN_TV_SEM_CACHE="$scratch/pass/cache" GEN_TV_SEM_REPORTS="$scratch/sem/reports" \
    FAKE_SEM_MODE=pass bash "$script" sem-diff --root "$scratch/root" 2>&1)"; rc=$?
  after="$(grep -c -- '--generated-unit ' "$FAKE_LOG" || true)"
  [ "$rc" = 0 ] && [ "$before" = 3 ] && [ "$after" = "$before" ] \
    && grep -q '^generated sem-diff: reads 3 unit(s), 3 compared method(s), 6 method(s) in their documents$' <<< "$out" \
    && [ "$(grep -c $'^gen/.*\tok-memoized\t' <<< "$out")" = 3 ]
  check "the sem-diff row names its scope, reports each finished unit and memoizes each pass" "$?"

  : > "$FAKE_LOG"
  GEN_TV_SEM_STATE="$scratch/pass/state" GEN_TV_SEM_CACHE="$scratch/sem-fail/cache" GEN_TV_SEM_REPORTS="$scratch/sem-fail/reports" \
    FAKE_SEM_MODE=fail bash "$script" sem-diff --root "$scratch/root" > "$scratch/sem-fail-1.out" 2>&1; [ "$?" = 1 ] || bad=1
  GEN_TV_SEM_STATE="$scratch/pass/state" GEN_TV_SEM_CACHE="$scratch/sem-fail/cache" GEN_TV_SEM_REPORTS="$scratch/sem-fail/reports" \
    FAKE_SEM_MODE=fail bash "$script" sem-diff --root "$scratch/root" > "$scratch/sem-fail-2.out" 2>&1; rc=$?
  [ "$rc" = 1 ] && [ "$(grep -c -- '--generated-unit ' "$FAKE_LOG" || true)" = 6 ] \
    && [ ! -d "$scratch/sem-fail/cache/sem-diff" -o -z "$(find "$scratch/sem-fail/cache/sem-diff" -type f -print -quit 2>/dev/null)" ]
  check "a failing sem-diff unit is not memoized" "$?"

  : > "$FAKE_LOG"; : > "$FAKE_TV_LOG"
  out="$(GEN_TV_SEM_STATE="$scratch/pass/state" GEN_TV_SEM_CACHE="$scratch/pass/cache" GEN_TV_SEM_REPORTS="$scratch/tv-pass/reports" \
    FAKE_TV_MODE=pass bash "$script" tv --root "$scratch/root" 2>&1)"; rc=$?
  before="$(wc -l < "$FAKE_TV_LOG")"
  out="$out
$(GEN_TV_SEM_STATE="$scratch/pass/state" GEN_TV_SEM_CACHE="$scratch/pass/cache" GEN_TV_SEM_REPORTS="$scratch/tv-pass/reports" \
    FAKE_TV_MODE=pass bash "$script" tv --root "$scratch/root" 2>&1)"; rc=$?
  after="$(wc -l < "$FAKE_TV_LOG")"
  [ "$rc" = 0 ] && [ "$before" = 3 ] && [ "$after" = "$before" ] \
    && grep -q '^generated tv: reads 3 unit(s), 3 compared method(s), 6 method(s) in their documents$' <<< "$out" \
    && [ "$(grep -c $'^gen/.*\tok-memoized\t' <<< "$out")" = 3 ] \
    && ! grep -q -- '--generated-unit ' "$FAKE_LOG"
  check "the tv row names its scope, reports and memoizes each pass, and never runs sem-diff" "$?"

  GEN_TV_SEM_STATE="$scratch/pass/state" GEN_TV_SEM_CACHE="$scratch/tv-fail/cache" GEN_TV_SEM_REPORTS="$scratch/tv-fail/reports" \
    FAKE_TV_MODE=fail bash "$script" tv --root "$scratch/root" > "$scratch/tv-fail-1.out" 2>&1; rc=$?
  [ "$rc" = 1 ] && [ "$(grep -c $'^gen/.*\tfail\t' "$scratch/tv-fail-1.out")" = 3 ] \
    && [ "$(find "$scratch/sem/reports" -name '*.result' -type f | wc -l)" = 3 ] \
    && [ ! -d "$scratch/tv-fail/cache/tv" -o -z "$(find "$scratch/tv-fail/cache/tv" -type f -print -quit 2>/dev/null)" ]
  check "the sem-diff row keeps every result when every tv unit fails, and failed tv units are not memoized" "$?"

  : > "$FAKE_TV_LOG"; rm -f "$FAKE_HANG"
  GEN_TV_SEM_STATE="$scratch/pass/state" GEN_TV_SEM_CACHE="$scratch/stop/cache" GEN_TV_SEM_REPORTS="$scratch/stop/reports" \
    GEN_TV_SEM_GRACE=1 JOBS=1 FAKE_TV_MODE=stop bash "$script" tv --root "$scratch/root" > "$scratch/stop-1.out" 2>&1 & pid=$!
  for _ in $(seq 1 200); do [ -e "$FAKE_HANG" ] && break; sleep .02; done
  kill -TERM "$pid"; wait "$pid"; rc=$?
  rm -f "$FAKE_HANG"
  GEN_TV_SEM_STATE="$scratch/pass/state" GEN_TV_SEM_CACHE="$scratch/stop/cache" GEN_TV_SEM_REPORTS="$scratch/stop/reports" \
    GEN_TV_SEM_GRACE=1 JOBS=1 FAKE_TV_MODE=stop bash "$script" tv --root "$scratch/root" > "$scratch/stop-2.out" 2>&1 & pid=$!
  for _ in $(seq 1 200); do [ -e "$FAKE_HANG" ] && break; sleep .02; done
  kill -TERM "$pid"; wait "$pid"; [ "$?" = 143 ] || bad=1
  ecj_calls="$(grep -c '^ecj$' "$FAKE_TV_LOG" || true)"; javac_calls="$(grep -c '^javac$' "$FAKE_TV_LOG" || true)"
  [ "$rc" = 143 ] && [ "$ecj_calls" = 1 ] && [ "$javac_calls" = 2 ] \
    && [ "$(find "$scratch/sem/reports" -name '*.result' -type f | wc -l)" = 3 ]
  check "a stopped tv row keeps its passing units and every earlier sem-diff result" "$?"

  [ "$bad" = 0 ] && echo 'generated tv/sem self-test: all ok'
  return "$bad"
}

case "$mode" in
  run) run ;;
  worker) worker "$@" ;;
  timed-worker) timed_worker "$@" ;;
  selftest) self_test ;;
esac

#!/usr/bin/env bash
# The twenty-eighth note's sweep (architect, 2026-10-16): every review set the gate runs (review_runs: each
# tests/fixtures/review/*/run.sh), each alone, in the gate's own form for it. For every set a subshell sources scripts/gate.sh
# (its functions only), takes the gate's JVM options (short_jvm) and ACHATES_NO_REBUILD=1, narrows review_runs to the one set and
# runs the gate's own review_begin/q_run/review_end for its kind (plain, gradle, timed; a declared set under its declared tree, a
# loaded set through review-loaded-run.sh) inside run_tier, with a store of its own that starts empty. The gate's Gradle build is
# a step "gradle build" that the gradle sets wait for; here it is a stand-in that runs `true` (the checkout's Gradle outputs are the
# builder's gate's, on the same product tree). One set's failure cancels nothing of another's. No gate, no write to the preset store.
#   bash docs/notes/m5-mutdeep-f2-n28/sweep.sh <scratch dir> [set ...]  >> <scratch dir>/sweep.out
# from the checkout, with the install current (G1's guard); the scratch is made when absent and a set's own directory in it must not
# exist. With no set named, every set review_runs lists, in its order; a set whose line is already in <scratch>/sweep.out is passed
# over. No set starts once N28_STOP_AFTER seconds (default 300) have passed: the run's last line then names the next set. One line
# per set on stdout; full logs stay in the scratch. N28_WARM=1 runs the named sets again in the stores their first run left (the
# gate's second run on a store of its own), logging to log.warm and tagging the line "warm"; the first run must exist.
set -u
s="$1"; shift
mkdir -p "$s"; s="$(cd "$s" && pwd)"
tool_word="$(printf 'l%s' ake)"
mask() { sed -E "s|$s|<scratch>|g; s|$PWD|<checkout>|g; s/(^|[^A-Za-z])\.?$tool_word([ \`/:.]|$)/\1<tool>\2/g; s/$tool_word/<tool>/g"; }
t() { python3 -c 'import time; print(f"{time.monotonic():.1f}")'; }
if [ "$#" = 0 ]; then
  for r in tests/fixtures/review/*/run.sh; do [ -f "$r" ] && { r="${r%/run.sh}"; set -- "$@" "${r##*/}"; }; done
fi
start=$(t)
for set in "$@"; do
  w="${N28_WARM:-0}"; log=log; tag=""; [ "$w" != 1 ] || { log=log.warm; tag=" warm"; }
  [ "$w" = 1 ] || ! grep -q "^$set	" "$s/sweep.out" 2>/dev/null || continue
  if python3 -c "import sys; sys.exit(0 if $(t) - $start > ${N28_STOP_AFTER:-300} else 1)"; then echo "stopped before $set"; break; fi
  run="tests/fixtures/review/$set/run.sh"
  [ -f "$run" ] || { echo "$set	no run.sh"; continue; }
  d="$s/$set"
  if [ "$w" = 1 ]; then [ -d "$d/store" ] && [ ! -e "$d/$log" ] || { echo "$set	no first run, or a warm run exists"; continue; }
  else [ ! -e "$d" ] || { echo "$set	scratch exists"; continue; }; mkdir -p "$d/store"; fi
  a=$(t)
  (
    set --
    unset ACHATES_CACHE_BELOW
    export ACHATES_CACHE="$d/store"
    . scripts/gate.sh
    short_jvm; export ACHATES_NO_REBUILD=1
    review_runs() { echo "tests/fixtures/review/$set/run.sh"; }
    one_set() {
      memo_prepare; install_prepare
      BG_MAX="$(gate_jobs)"
      bg_begin "gradle build" true
      review_begin plain; review_begin gradle; q_run
      bg_end "gradle build"; review_end plain gradle
      review_begin timed; review_end timed
    }
    echo "kind $(review_kind "$run"); JAVA_OPTS=$JAVA_OPTS; ACHATES_CACHE=$ACHATES_CACHE; cpus $(cat /sys/fs/cgroup/cpuset.cpus.effective 2>/dev/null); load $(cut -d' ' -f1-3 /proc/loadavg)"
    run_tier "n28 $set" 0 one_set
  ) > "$d/$log" 2>&1
  rc=$?; b=$(t)
  row="$(grep -F "review fixtures: $set " "$d/$log" | grep -vF '== review fixtures' | tail -1 | tr -s ' ' | cut -c1-200)"
  kind="$(sed -n '1s/^kind \([a-z]*\);.*/\1/p' "$d/$log")$tag"
  nfail="$(grep -cE '^(FAIL|not ok|OVER CAP)' "$d/$log")"
  files="$(find "$d/store" -type f | wc -l)"
  printf '%s\t%s\texit %s\t%s s\t%s FAIL-like\tstore files %s\trow: %s\n' "$set" "$kind" "$rc" "$(python3 -c "print(round($b-$a,1))")" "$nfail" "$files" "$row" | mask
done

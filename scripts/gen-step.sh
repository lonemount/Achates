#!/usr/bin/env bash
# The deep tier's generator step as a command of its own, at low priority (M4-T11c; plan/M4.md, "Carried from M3-S4", reducer item 3).
# It runs `achates diff --method all --profile quick --no-fixtures --generated <count> --gen-seed <seed> --gen-chunk <chunk>`, the step of
# `make deep` (scripts/gate.sh `tier_deep` calls this script), under `nice -n 19` and, where the host has it and lets the process use it,
# `ionice -c 3` (idle class). Every process of the run (the JVM, `lake`, `lean`, `clang`, the models) inherits both, so the step takes only
# the CPU and the disk that no one else wants. Nothing else changes: the count, the chunk, the profile and the comparisons are those of the tier.
#
# Stop and resume. Every unit's result (a compiler and a chunk of programs) is memoized under a key that holds what it read (docs/testing.md
# section 8) the moment the unit passes; a unit that was running when the step was stopped has no result and runs again. The programs come from
# the seed, so a run goes on from its memoized units when it has the same seed, count and chunk. The seed of a run is written to
# build/gen-step/seed when it starts.
#   scripts/gen-step.sh                  a new run: seed = today's date (UTC), as `make deep` has it
#   scripts/gen-step.sh --resume         the seed of the last run (build/gen-step/seed), so the memoized units are read and the rest run
#   scripts/gen-step.sh --seed S         a given seed (the same S again resumes)
#   scripts/gen-step.sh --count N        programs (default 9999); --chunk K programs to a package (default 5); --jobs J units at a time
#   scripts/gen-step.sh --self-test      with a stand-in CLI, in a scratch directory
# To stop it: SIGINT or SIGTERM to this script (Ctrl-C, `kill <pid>`; the pid is on its first line). It sends SIGTERM to the whole process group
# of the run, waits up to GEN_STEP_GRACE seconds (default 20), then SIGKILL, and exits 143 after saying how to go on. Exit status otherwise: the
# differential's (0 all pass, 1 a mismatch, a timeout or an error, 2 usage).
# ACHATES_CLI names another command (the self-test's). GEN_STEP_STATE is the directory of the seed file (default build/gen-step).
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
script="$here/gen-step.sh"


run_step() {
  local count=9999 chunk=5 seed="" resume=0 jobs=() cli state
  while [ $# -gt 0 ]; do
    case "$1" in
      --count) count="${2:?--count needs a value}"; shift 2 ;;
      --chunk) chunk="${2:?--chunk needs a value}"; shift 2 ;;
      --seed) seed="${2:?--seed needs a value}"; shift 2 ;;
      --jobs) jobs=(--jobs "${2:?--jobs needs a value}"); shift 2 ;;
      --resume) resume=1; shift ;;
      *) printf '%s\n' 'usage: scripts/gen-step.sh [--resume | --seed S] [--count N] [--chunk K] [--jobs J] | --self-test' \
            '  --chunk K defaults to 5 programs per package' >&2; return 2 ;;
    esac
  done
  cd "$here/.." || return 1
  cli="${ACHATES_CLI:-bin/achates}"
  state="${GEN_STEP_STATE:-build/gen-step}"
  if [ "$resume" = 1 ]; then
    [ -z "$seed" ] || { echo "gen-step: --resume and --seed together" >&2; return 2; }
    seed="$(cat "$state/seed" 2> /dev/null)" && [ -n "$seed" ] || { echo "gen-step: --resume: no earlier run ($state/seed is absent)" >&2; return 2; }
  fi
  [ -n "$seed" ] || seed="$(date -u +%Y%m%d)"
  mkdir -p "$state" \
    && printf '%s\n' "$seed" > "$state/seed" \
    && printf '%s\n' "$count" > "$state/count" \
    && printf '%s\n' "$chunk" > "$state/chunk" || return 1

  local prio=(nice -n 19)
  if command -v ionice > /dev/null 2>&1 && ionice -c 3 true > /dev/null 2>&1; then prio=(ionice -c 3 nice -n 19); fi
  echo "gen-step: pid $$, seed $seed, $count programs, chunk $chunk, under: ${prio[*]}"

  # The run is a process group of its own (setsid), so that one signal reaches the JVM and every lake, lean and model below it.
  setsid "${prio[@]}" "$cli" diff --method all --profile quick --no-fixtures --generated "$count" --gen-seed "$seed" --gen-chunk "$chunk" "${jobs[@]}" &
  local pid=$! rc stopping=0
  stop() {
    stopping=1
    kill -TERM -- "-$pid" 2> /dev/null
    ( sleep "${GEN_STEP_GRACE:-20}"; kill -KILL -- "-$pid" 2> /dev/null ) &
    grace=$!
  }
  local grace=""
  trap stop INT TERM
  while true; do
    wait "$pid"; rc=$?
    # `wait` returns early (rc > 128) when a trapped signal arrives; go on waiting until the group leader is gone.
    kill -0 "$pid" 2> /dev/null || break
  done
  trap - INT TERM
  [ -z "$grace" ] || { kill "$grace" 2> /dev/null; wait "$grace" 2> /dev/null; }
  if [ "$stopping" = 1 ]; then
    kill -KILL -- "-$pid" 2> /dev/null   # whatever of the group is left
    echo "gen-step: stopped. The units that passed are memoized; to go on: scripts/gen-step.sh --resume --count $count --chunk $chunk"
    return 143
  fi
  return "$rc"
}

# ---- self-test --------------------------------------------------------------------------------------------------
self_test() {
  local bad=0 dir out rc pidfile
  check() { if [ "$2" = 0 ]; then echo "self-test ok: $1"; else echo "self-test FAIL: $1"; bad=1; fi; }
  dir="$(mktemp -d)"; trap 'rm -rf "$dir"' RETURN
  export GEN_STEP_STATE="$dir/state"
  # a stand-in CLI: records its arguments and its niceness, then does what $FAKE_MODE says
  cat > "$dir/cli" <<'SH'
#!/usr/bin/env bash
echo "args: $*" >> "$FAKE_LOG"
echo "nice: $(nice)" >> "$FAKE_LOG"
case "${FAKE_MODE:-pass}" in
  pass) exit 0 ;;
  fail) exit 1 ;;
  hang) sleep 300 & echo "$!" > "$FAKE_CHILD"; echo "$$" > "$FAKE_PID"; wait ;;
  stubborn) trap '' TERM; sleep 300 & echo "$!" > "$FAKE_CHILD"; echo "$$" > "$FAKE_PID"; while true; do sleep 1; done ;;
esac
SH
  chmod +x "$dir/cli"
  export ACHATES_CLI="$dir/cli" FAKE_LOG="$dir/log" FAKE_CHILD="$dir/child" FAKE_PID="$dir/pid"
  cd "$here/.." || return 1

  out="$(FAKE_MODE=pass bash "$script" --seed 7 --count 50 --jobs 2 2>&1)"; rc=$?
  [ "$rc" = 0 ]; check "a passing run exits 0" "$?"
  grep -qx 'args: diff --method all --profile quick --no-fixtures --generated 50 --gen-seed 7 --gen-chunk 5 --jobs 2' "$dir/log"; check "the differential gets the tier's flags, the seed, count, default chunk of five and jobs" "$?"
  [ "$(awk '/^nice:/ { print $2 }' "$dir/log")" -ge 19 ]; check "the run has niceness 19 or more" "$?"
  grep -q 'under: .*nice -n 19' <<<"$out"; check "the first line says the priority" "$?"
  [ "$(cat "$dir/state/seed")" = 7 ]; check "the seed is recorded" "$?"
  [ "$(cat "$dir/state/count")" = 50 ] && [ "$(cat "$dir/state/chunk")" = 5 ]; check "the count and default chunk are recorded for both generated rows" "$?"
  FAKE_MODE=fail bash "$script" --seed 7 > /dev/null 2>&1; [ "$?" = 1 ]; check "the differential's exit status is the script's (1)" "$?"

  : > "$dir/log"
  FAKE_MODE=pass bash "$script" --resume --count 50 --chunk 3 > /dev/null 2>&1
  grep -q -- '--gen-seed 7 ' "$dir/log"; check "--resume uses the recorded seed" "$?"
  grep -q -- '--gen-chunk 3$' "$dir/log" && [ "$(cat "$dir/state/chunk")" = 3 ]; check "an explicit chunk is passed and recorded" "$?"
  rm -rf "$dir/state"
  bash "$script" --resume > /dev/null 2>&1; [ "$?" = 2 ]; check "--resume with no earlier run is a usage error (2)" "$?"
  bash "$script" --resume --seed 3 > /dev/null 2>&1; [ "$?" = 2 ]; check "--resume with --seed is a usage error (2)" "$?"
  bash "$script" --bogus > /dev/null 2>&1; [ "$?" = 2 ]; check "an unknown option is a usage error (2)" "$?"
  : > "$dir/log"; FAKE_MODE=pass bash "$script" > /dev/null 2>&1
  grep -qE -- "--gen-seed $(date -u +%Y%m%d) " "$dir/log"; check "no seed: today's date, as make deep has it" "$?"

  # stop: SIGTERM to the script reaches the stand-in and its child, the script exits 143 and says how to go on
  rm -f "$dir/child" "$dir/pid"
  FAKE_MODE=hang bash "$script" --seed 9 > "$dir/out" 2>&1 &
  local sp=$! i
  for i in $(seq 1 50); do [ -s "$dir/child" ] && break; sleep 0.1; done
  [ -s "$dir/child" ]; check "the stand-in started a child" "$?"
  kill -TERM "$sp"; wait "$sp"; rc=$?
  [ "$rc" = 143 ]; check "SIGTERM stops the step: exit 143" "$?"
  ! kill -0 "$(cat "$dir/pid")" 2> /dev/null && ! kill -0 "$(cat "$dir/child")" 2> /dev/null; check "the run and its child are gone" "$?"
  grep -q -- '--resume' "$dir/out"; check "the message says how to go on" "$?"

  # a run that ignores SIGTERM is killed after the grace
  rm -f "$dir/child" "$dir/pid"
  GEN_STEP_GRACE=1 FAKE_MODE=stubborn bash "$script" --seed 9 > "$dir/out" 2>&1 &
  sp=$!
  for i in $(seq 1 50); do [ -s "$dir/child" ] && break; sleep 0.1; done
  kill -TERM "$sp"; wait "$sp"; rc=$?
  [ "$rc" = 143 ] && ! kill -0 "$(cat "$dir/pid")" 2> /dev/null && ! kill -0 "$(cat "$dir/child")" 2> /dev/null; check "a run that ignores SIGTERM is killed after the grace" "$?"

  [ "$bad" = 0 ] && echo "gen-step self-test: all ok"
  return "$bad"
}

if [ "${1:-}" = --self-test ]; then self_test; exit $?; fi
run_step "$@"

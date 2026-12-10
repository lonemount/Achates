# TL1–TL4: small tiers using the real supervisor and gate step/queue functions.
table_self_test() {
  local scratch control mode out rc
  scratch="$(mktemp -d)"
  # Load the producers alone. These cases need no Gradle environment, memo key
  # or checkout enumeration; the full self-test exercises those integrations.
  declare -f self_test_wait_file record add_row fmt_row step_identity step_result step now_us cpu_record cpu_col secs step_window_us \
    bg_pause q_add skip span_start cg_dir usage_us share_read cpu_count tier_term > "$scratch/functions"
  cat > "$scratch/tier.sh" <<'TIER'
#!/usr/bin/bash
set -uo pipefail
control="$2"; mode="$(<"$control/mode")"
. "$(<"$control/functions")"
SPAN_ACTIVE=0; CPU_AVAILABLE=0; FAILED=0; OVER=0; ROWS=(); STEP_SEQUENCE=0
BG_DIR=""; POLL_FD=""; Q_N=0
readonly LIMIT_MULTIPLIER=3
SPAN_CLOCK="$EPOCHREALTIME"; SPAN_CGROUP="$(cg_dir)"; CG_DIR="$SPAN_CGROUP"; SPAN_CPU="$(usage_us)"
span_start "$control" --supervisor-test
INIT_FAILURE=""
legacy_abort() {
  trap 'OVER=1; FAILED=1; limit_rows; print_rows' TERM
  limit_rows() {
    ROWS+=("$(fmt_row processes "OVER LIMIT" - -)")
    local file step_name
    for file in "$BG_DIR"/*.name; do
      [[ -f "$file" && ! -f "${file%.name}.done" ]] || continue
      read -r step_name < "$file"
      ROWS+=("$(fmt_row "$step_name" "OVER LIMIT" - -)")
    done
  }
  print_rows() { printf '%s\n' "${ROWS[@]}"; echo legacy-render-complete; }
  fmt_row() { /usr/bin/sleep infinity; }
  ROWS+=("$(fmt_row 'review fixtures: M5-T2a' ok 0.0 none)")
}
work() {
  MEMO_TREE=standin; MEMO_FILES=standin; MEMO_VERSIONS=standin
  # Fixed stand-in reading: no probe competes with the shared host's deep run.
  printf '%s %s 1906 0 1000\n' "$T_START" "$T_START" > "$PROBE_LOG"
  # Stand-in completions use the real record producer. The existing pool tests
  # exercise bg_begin/bg_end; this case isolates the renderer from scheduling.
  add_row 'lake build AchatesExec AchatesProof conformance' ok 0.0 none 0.0
  record HIT 'gradle build'
  add_row 'gradle build' 'ok (memoized)' 0.0 -
  skip 'mutation analysis' M5
  q_add 'evidence --all' 'diff --profile quick, fixtures + generated' true
  q_add 'review fixtures: M1-T4b' - true
  local running="$BG_DIR/running"
  record START 'determinism check (extract, lean twice, cmp)' "$(now_us)" "$running" none '' 0
  ( step_identity "$running"; /usr/bin/sleep infinity ) &
  self_test_wait_file "$running.identity" nonempty || exit 124
  case "$mode" in
    legacy) legacy_abort;;
    substitution)
      blocked() { /usr/bin/sleep infinity; }
      step 'review fixtures: M5-T2a' /usr/bin/sleep "$(blocked)";;
    pipeline) step 'evidence --all (foreground)' /usr/bin/bash -c '/usr/bin/sleep infinity | /usr/bin/cat';;
    wait) step 'evidence --all (foreground)' /usr/bin/bash -c '/usr/bin/sleep infinity & wait';;
    return)
      f() { :; }; trap '/usr/bin/sleep infinity' RETURN; f;;
    unbound) printf '%s\n' "$table_missing_variable";;
    subshell) step 'evidence --all (foreground)' /usr/bin/bash -c '(/usr/bin/sleep infinity)';;
    completed)
      record START 'review fixtures: M3-T2' "$(now_us)" "$BG_DIR/finished" none '' 0
      step_result "$BG_DIR/finished" 0 100000 0 "$(now_us)"
      # Completed wrapper, deliberately not yet collected by bg_end.
      /usr/bin/sleep infinity;;
  esac
}
trap tier_term TERM
work
TIER
  for mode in legacy substitution pipeline wait return unbound subshell completed; do
    control="$(mktemp -d)"
    printf '%s\n' "$mode" > "$control/mode"
    printf '%s\n' "$scratch/functions" > "$control/functions"
    : > "$control/environment"
    out="$(self_test_limit 17 /usr/bin/env -i PATH=/usr/bin:/bin LC_ALL=C /opt/java/openjdk/bin/java --enable-preview --enable-native-access=ALL-UNNAMED \
      -XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC -cp "$TABLE_CLASSES" GateSupervisor "$control" "$scratch/tier.sh" --supervisor-test 2>&1)"; rc=$?
    printf '%s\n' "$out" > "$scratch/$mode.out"
    if [[ "$mode" == legacy ]]; then
      [[ "$out" != *legacy-render-complete* && "$rc" != 0 ]] && grep -q '^total FAILED, wall-clock limit ' <<< "$out"
      check 'M5-T4 legacy TERM renderer loses its table during nested row substitution' "$?"
      continue
    fi
    # Startup before the supervisor's T_0 is outside L. Judge its own wall span,
    # as the production limit does, rather than source-launch scheduling delay.
    local supervisor_wall
    supervisor_wall="$(sed -n 's/^total .* wall=\([0-9.]*\).*/\1/p' <<< "$out")"
    [[ "$rc" != 0 && -n "$supervisor_wall" ]] && awk -v w="$supervisor_wall" 'BEGIN { exit !(w <= 17) }'
    check "table and total arrive by L + G ($mode)" "$?"
    [[ "$out" == *'lake build AchatesExec AchatesProof conformance'*ok* && "$out" == *'gradle build'*'ok (memoized)'* && "$out" == *'mutation analysis'*'skipped (M5)'* ]]
    check "finished, memoized and skipped records survive ($mode)" "$?"
    grep -qE '^determinism check .* (OVER LIMIT|unfinished) +[0-9]+\.[0-9] +none +[0-9]+\.[0-9]$' <<< "$out"
    check "unfinished step has wall and live process CPU ($mode)" "$?"
    [[ "$out" == *'evidence --all'*'not started'* && "$out" == *'review fixtures: M1-T4b'*'not started'* && "$out" == *'probe readings'* && "$out" == *'host-load='* && "$out" != *'C=unavailable'* ]]
    check "queued steps, probe readings, C and host load survive ($mode)" "$?"
    [[ "$out" != *'unexpected EOF'* && "$out" != *'trap: line'* && "$out" == *'total FAILED,'* ]]
    check "fixed TERM handling has no parser error ($mode)" "$?"
    if [[ "$mode" == completed ]]; then
      grep -qE '^review fixtures: M3-T2 +ok +[0-9]+\.[0-9]' <<< "$out"
      check 'a finished pool step is retained before bg_end collects it' "$?"
    fi
  done
  # Exact normal formatting, including long names, optional cap columns, probe
  # rows and the final line. This is the old Bash renderer as a test oracle only.
  (
    CONTROL="$scratch/normal"; mkdir "$CONTROL"; ROWS=(); SPAN_ACTIVE=0
    T_START=1000000; CPU_START=0; CG_DIR=/nonexistent; Q_NUM=2; Q_DEN=1
    TIER_BUDGET_US=60000000; TIER_LIMIT_US=180000000; Q_SOURCES='planted Q sources'
    PROBE_LOG="$CONTROL/readings"
    table_meta formatting
    add_row 'a name longer than the minimum forty-four column width (test)' ok 1.2 180.0 0.1
    add_row 'review fixtures: M5-T2a' ok 2.3 178.0 0.2 1.00 0.2 0/0ms
    add_row 'gradle build' 'ok (memoized)' 0.0 -
    add_row 'review fixtures: café' ok 0.0 none 0.0
    printf '1000000 2000000 1906 0 1000\n' > "$PROBE_LOG"
    record TOTAL ok 70.0 60 180.0 1.0 1.00 1.0 2 1 120.0 ' (wall over the budget)'
    printf '3\0ROW\0torn-\303' >> "$CONTROL/records"
    {
      printf '\n%-44s %-14s %8s %8s %8s %8s %8s %13s\n' 'tier formatting: step' result seconds limit cpu factor judged throttled
      printf '%s\n' "${ROWS[@]}"
      printf 'Q sources: %s\n' "$Q_SOURCES"
      probe_table "$T_START"
      printf 'total ok wall=70.0 budget=60 limit=180.0 C=1.0 f=1.00 judged=1.0 Q=2/1 S=120.0 (wall over the budget)\n'
    } > "$scratch/expected"
    render_records > "$scratch/actual"
    cmp "$scratch/expected" "$scratch/actual"
  ); check 'normal table and total bytes equal the original Bash renderer despite an incomplete UTF-8 tail' "$?"
  (
    CONTROL="$scratch/declared"; mkdir "$CONTROL"
    printf 'ok\n' > "$CONTROL/verdict"
    render_records > "$scratch/declared.out"
    grep -q '^total ok ' "$scratch/declared.out" && ! grep -q '^total FAILED' "$scratch/declared.out"
  ); check 'a legacy stand-in verdict without numeric records is reported consistently' "$?"
  [[ "$bad" == 0 ]] && rm -rf "$scratch" || echo "table self-test outputs: $scratch"
  loaded_table_self_test
}

# F4: build completed, unreported slots with the actual shell producers before
# starting the supervisor's unchanged two-second test clock. This isolates the
# record contract from host-dependent checkout, probe and review startup time.
loaded_table_self_test() {
  local scratch control mode out rc
  scratch="$(mktemp -d)"
  cat > "$scratch/tier.sh" <<'TIER'
#!/usr/bin/bash
set -uo pipefail
control="$2"
case "$(<"$control/mode")" in
  limit) /usr/bin/sleep infinity;;
  noverdict) printf '%s\n' "$loaded_table_missing_variable";;
esac
TIER
  for mode in limit noverdict; do
    control="$(mktemp -d)"
    printf '%s\n' "$mode" > "$control/mode"
    : > "$control/environment"
    (
      CONTROL="$control"; BG_DIR=""; BG_SLOTS=(); BG_MAX=0; BG_ALWAYS=1
      TIER_BUDGET_US=0; FAILED=0; POLL_FD=""; MEMO_TREE=standin
      # Only external memo/probe work is replaced; START, slot state, CPU and
      # END are written by bg_begin and observed with bg_wait, never bg_end.
      memo_prepare() { :; }
      memo_key() { printf standin; }
      memo_path() { printf '%s/no-memo' "$CONTROL"; }
      probe_ensure() { :; }
      probe_failed() { :; }
      throttle_read() { :; }
      BG_CPU_CAP_MS='' bg_begin 'uncapped step' true
      bg_wait 'uncapped step' || exit 1
      BG_CPU_CAP_MS=60000 bg_begin 'numeric cap step' true
      bg_wait 'numeric cap step' || exit 1
      BG_CPU_CAP_MS=runs bg_begin 'review fixtures: cli loaded' true
      bg_wait 'review fixtures: cli loaded' || exit 1
      BG_CPU_CAP_MS='' bg_begin 'after loaded step' true
      bg_wait 'after loaded step' || exit 1
      local name expected slot cap count i
      local -a fields
      while IFS= read -r -d '' count; do
        fields=()
        for ((i=0; i<count; i++)); do
          IFS= read -r -d '' cap || exit 1
          fields+=("$cap")
        done
        [[ "${fields[0]}" == START ]] || continue
        name="${fields[1]}"; expected=''
        [[ "$name" != 'numeric cap step' ]] || expected=60000
        slot="${fields[3]}"
        # The durable START and the pool's cap file have one definition;
        # results exist, but no collected ROW can hide a bad START value.
        [[ "${fields[5]}" == "$expected" && "$(<"$slot.cap")" == "$expected" && -s "$slot.result" && ! -e "$slot.reported" ]] || exit 1
      done < "$CONTROL/records"
    ); rc=$?
    check "stored START and slot caps agree for empty, numeric and runs ($mode)" "$rc"
    out="$(self_test_limit 20 /usr/bin/env -i PATH=/usr/bin:/bin LC_ALL=C /opt/java/openjdk/bin/java --enable-preview --enable-native-access=ALL-UNNAMED \
      -XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC -cp "$TABLE_CLASSES" GateSupervisor "$control" "$scratch/tier.sh" --supervisor-test 2>&1)"; rc=$?
    printf '%s\n' "$out" > "$scratch/$mode.out"
    local reason='no verdict'
    [[ "$mode" != limit ]] || reason='wall-clock limit'
    [[ "$rc" != 0 && "$(grep -c '^total ' <<< "$out")" == 1 && "$out" == *"total FAILED, $reason "* && "$out" != *Exception* ]]
    check "abnormal loaded end prints exactly one total without exceptions ($mode)" "$?"
    grep -qE '^uncapped step +ok +[0-9]+\.[0-9] +none +[0-9]+\.[0-9]$' <<< "$out" &&
      grep -qE '^numeric cap step +ok +[0-9]+\.[0-9] +none +[0-9]+\.[0-9] +none +[0-9]+\.[0-9] +-$' <<< "$out" &&
      grep -qE '^review fixtures: cli loaded +ok +[0-9]+\.[0-9] +none +[0-9]+\.[0-9]$' <<< "$out" &&
      grep -qE '^after loaded step +ok +[0-9]+\.[0-9] +none +[0-9]+\.[0-9]$' <<< "$out" &&
      [[ "$(grep -cE ' +ok +' <<< "$out")" == 4 ]]
    check "all pending rows and CPU survive, with cap columns only for numeric caps ($mode)" "$?"
    [[ ! -e "$control" ]]
    check "supervisor removes the control directory after the loaded end ($mode)" "$?"
  done
  [[ "$bad" == 0 ]] && rm -rf "$scratch" || echo "loaded table self-test outputs: $scratch"
}

# Focused repair acceptance; the full gate --self-test also calls these cases.
if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  [[ "${1:-}" == --loaded ]] || { echo 'usage: scripts/gate-table-test.sh --loaded' >&2; exit 2; }
  . scripts/gate.sh
  bad=0
  check() {
    if [[ "$2" == 0 ]]; then echo "self-test ok: $1"; else echo "self-test FAIL: $1"; bad=1; fi
  }
  TABLE_CLASSES="$(mktemp -d)"
  /usr/bin/env -i /opt/java/openjdk/bin/javac --enable-preview --release 21 -d "$TABLE_CLASSES" scripts/GateSupervisor.java || exit 1
  loaded_table_self_test
  rm -rf "$TABLE_CLASSES"
  exit "$bad"
fi

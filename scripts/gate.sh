#!/usr/bin/env bash
# The verification tiers (PLAN §10.1).   scripts/gate.sh t0|gate|deep      run a tier
#                                         scripts/gate.sh --self-test       show that the budget check bites
#                                         scripts/gate.sh --budgets         print the budgets
#                                         scripts/gate.sh --prove-t0-key    the CLI install and the Gradle tests in copies without what their memo keys leave out (part of deep)
#                                         scripts/gate.sh --check-gradle-reads   the keyed Gradle task graph's declared reads against the left-out list
#                                         scripts/gate.sh --check-test-outcomes   every Test task of the gate's Gradle build executed (build/gate/, from scripts/gradle-gate.init.gradle)
#                                         scripts/gate.sh --check-solo-split pool|only   the child-JVM tests (tag solo): none ran in the pool's build; the step of their own ran every one and no other
#                                         scripts/gate.sh --prove-gradle-lock   two Gradle builds together in a copy store no incomplete output in a build cache (part of deep)
#                                         scripts/gate.sh --prove-deep-verdict  the real deep step rejects planted incomplete/failed worker executions (part of deep)
#                                         scripts/gate.sh --deep-verdict <module...>  run and judge only the named modules' deep tests
#                                         scripts/gate.sh --prove-reads [set...]   each review set that has a declaration (`reads`), alone, in a copy with only what it declares (part of deep)
#                                         scripts/gate.sh --prove-tool-key  the twelve tool steps in a copy without the record paths their shared key leaves out (part of deep)
#                                         scripts/gate.sh --review-deep-sets  the deep tier's review-set families only, with its pool width
#                                         scripts/gate.sh --prove-keys      kept results against fresh runs, for each planted change to the runtime, a fixture or the comparison (part of deep)
#                                         scripts/gate.sh --check-keys-reading   the smallest unplanted keys proof, also in the gate
# A tier runs its steps in order, stops at the first failure, prints a table of step, seconds and budget, and fails
# when its container CPU / minimum probe factor exceeds budget * cgroup cores.
# All tier processes end before the final CPU reading. A supervisor enforces 3 * budget
# wall seconds; CPU exhaustion ends nothing. Missing cgroup readings fall back to wall time.
# Capture T_0 and CPU before sourcing the prelude or even the budget functions.
if [[ "${1:-}" == --supervised ]]; then
  SPAN_CLOCK="$EPOCHREALTIME"; SPAN_CPU=""; SPAN_CGROUP=""
  while IFS=: read -r _span_id _span_controllers _span_path; do
    if [[ "$_span_id" == 0 && -z "$_span_controllers" && "$_span_path" == /* && "$_span_path" != *..* ]]; then
      SPAN_CGROUP="/sys/fs/cgroup${_span_path%/}"; break
    fi
  done < /proc/self/cgroup
  if [[ -r "$SPAN_CGROUP/cpu.stat" ]]; then
    while read -r _span_key _span_value _span_rest; do
      if [[ "$_span_key" == usage_usec && "$_span_value" =~ ^[0-9]+$ ]]; then SPAN_CPU="$_span_value"; break; fi
    done < "$SPAN_CGROUP/cpu.stat"
  fi
fi
set -uo pipefail
tier_term() {
  # The supervisor may stop a tier while its shell is waiting in the pool.
  # Keep every pass that finished before the stop; the supervisor owns the
  # remaining processes and ends them after this handler returns.
  # A capped pool step is not judged here: the stop ends the sampler too, inside a reading that overlaps the step's run for all
  # this handler can tell (bg_settle, TIER_STOPPED).
  if declare -F bg_settle_finished > /dev/null; then TIER_STOPPED=1; bg_settle_finished; fi
  exit 1
}
cd "${BASH_SOURCE[0]%/*}/.."
case "${1:-}" in
  t0|gate|deep) exec /usr/bin/bash --noprofile --norc scripts/gate-supervise.sh "$1" ;;
esac
. scripts/gate-budget.sh
if [[ "${1:-}" == --supervised ]]; then
  span_start "$2" "$3"
  ACTIVE_PHASE=processes
  trap tier_term TERM
  INIT_FAILURE=""
  # record/add_row are defined later; persist a decided failure now with the builtin.
  processes_check || { INIT_FAILURE=processes; printf '%s\0' 5 ROW processes FAILED - - >> "$CONTROL/records"; }
  GATE_COSTS_FILE=scripts/gate-costs.tsv
  if [[ "$3" != deep && -z "$INIT_FAILURE" ]]; then
    ACTIVE_PHASE=probe
    probe_check && probe_reading "$PROBE_LOG" boundary || { INIT_FAILURE=probe; printf '%s\0' 5 ROW probe FAILED - - >> "$CONTROL/records"; }
  fi
  shift 2
  ACTIVE_PHASE=prelude
fi

# A private Gradle home for this checkout in the container (scripts/gradle-env.sh): every step that runs Gradle, directly
# or through bin/achates, inherits it. A tier that passes adds its caches to the seed (GATE_PUBLISH, set for real tiers).
# shellcheck source=scripts/gradle-env.sh
. scripts/gradle-env.sh
achates_gradle_env "$PWD"
GATE_PUBLISH=0
# shellcheck source=scripts/memo.sh
. scripts/memo.sh
# shellcheck source=scripts/review-reads.sh
. scripts/review-reads.sh

# A row of the table: step, result, seconds, budget and, when known, the CPU seconds of the step's own processes (user + sys of
# what the step started and waited for; a Gradle daemon is not one of them, so a step that Gradle does the work of shows little).
fmt_row() {
  printf '%-44s %-14s %8s %8s %8s' "$1" "$2" "$3" "$4" "${5:--}"
  [ $# -lt 7 ] || printf ' %8s %8s' "$6" "$7"     # a review set (M3-T13c): the factor read while it ran and its CPU divided by it
  [ $# -lt 8 ] || printf ' %13s' "$8"     # and the container's throttling over its run: "<nr_throttled>/<throttled ms>", "-" without cpu.stat (M4-T12)
}
# cpu_record <file>: write to the file the CPU milliseconds that the children of this shell have used (bash `times`).
# cpu_col <file>: the file's CPU milliseconds as the column of a row ("-" when it is not there).
cpu_col() { local ms; if [ -f "$1" ] && read -r ms < "$1"; then secs $(( ms * 1000 )); else echo "-"; fi; }
# The container's CPU throttling (M4-T12), printed in a review set's row so that a reading of OVER CAP has it beside the factor. throttle_read prints
# "<nr_throttled> <throttled_usec>" from the cgroup's cpu.stat (GATE_CPU_STAT, default the cgroup v2 file), nothing when the file or a key is missing.
# The numbers are the whole container's, so the sets that overlap each other's run share them: a reading, not a share of the set.
GATE_CPU_STAT="${GATE_CPU_STAT:-/sys/fs/cgroup/cpu.stat}"
throttle_read() {
  [ -r "$GATE_CPU_STAT" ] || return 0
  awk '$1 == "nr_throttled" { n = $2; hn = 1 } $1 == "throttled_usec" { u = $2; hu = 1 } END { if (hn && hu) print n, u }' "$GATE_CPU_STAT" 2> /dev/null
}
# throttle_col <before file> <after file>: the change over the run as "<throttled periods>/<throttled ms>" ("-" when either reading is missing).
throttle_col() {
  local n0 u0 n1 u1
  [ -s "$1" ] && [ -s "$2" ] && read -r n0 u0 < "$1" && read -r n1 u1 < "$2" && [ -n "$u0" ] && [ -n "$u1" ] || { echo "-"; return 0; }
  echo "$(( n1 - n0 ))/$(( (u1 - u0) / 1000 ))ms"
}

# Tier state: parallel arrays, one row per step.
ROWS=()
FAILED=0
OVER=0
ROW_CPU_US=0

# A complete, length-counted NUL record precedes any compatibility array update.
# An incomplete trailing record after a signal is ignored by the supervisor.
record() { local kind="$1"; shift; printf '%s\0' "$(( $# + 1 ))" "$kind" "$@" >> "$CONTROL/records"; }
add_row() {
  [[ -z "$CONTROL" ]] || record ROW "$@"
  # Standalone library helpers expose ROWS (M5-T10a); tiers use durable records.
  if (( !SPAN_ACTIVE )) && [[ "${RECORDS_ONLY:-0}" != 1 ]]; then
    ROWS+=("$(fmt_row "$@")")
  fi
}
table_meta() {
  local quiet=0; quiet="$(probe_quiet_ms)" || quiet=0
  record META "$1" "$T_START" "$CPU_START" "$CG_DIR" "$Q_NUM" "$Q_DEN" "$TIER_BUDGET_US" "$TIER_LIMIT_US" "$quiet" "$Q_SOURCES"
}
step_identity() {
  local value; read -r value < "/proc/$BASHPID/stat"
  value="${value##*) }"; local -a fields; read -ra fields <<< "$value"
  printf '%s %s %s\n' "$BASHPID" "${fields[19]}" "$(( fields[11] + fields[12] + fields[13] + fields[14] ))" > "$1.identity"
}
step_result() {
  local file="$1"; shift
  printf '%s\0' "$(( $# + 1 ))" END "$@" > "$file.result.tmp"
  /usr/bin/mv "$file.result.tmp" "$file.result"
}
render_records() {
  if [[ -n "${TABLE_CLASSES:-}" ]]; then
    /usr/bin/env -i /opt/java/openjdk/bin/java --enable-preview --enable-native-access=ALL-UNNAMED -XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC -cp "$TABLE_CLASSES" GateSupervisor --render "$CONTROL"
  else
    /usr/bin/env -i /opt/java/openjdk/bin/java --enable-preview --enable-native-access=ALL-UNNAMED -XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC --source 21 "$GATE_SOURCE_ROOT/scripts/GateSupervisor.java" --render "$CONTROL"
  fi
}
GATE_SOURCE_ROOT="$PWD"
STEP_SEQUENCE=0

# Display only. Budget/cap/limit verdicts never read these rows or their values.
accounting_rows() {
  local cpu="$1" available="$2" daemon="" shell="-"
  if [[ -n "$CONTROL" && -f "$CONTROL/daemon-cpu-us" ]]; then read -r daemon < "$CONTROL/daemon-cpu-us"; fi
  if [[ "$daemon" =~ ^[0-9]+$ ]]; then
    if (( available )); then shell="$(secs "$((cpu - ROW_CPU_US - daemon))")"; fi
    daemon="$(secs "$daemon")"
  else daemon="-"; fi
  add_row 'gradle daemons' accounting - - "$daemon"
  add_row "the gate's own shell" accounting - - "$shell"
}

# step <name> <command...>: run it unless a step already failed; kill it when the tier budget runs out.
step() {
  local name="$1"; shift
  [ "$FAILED" = 0 ] || return 0
  local t0 rem=0 rc used limit="none" cpuf
  STEP_SEQUENCE=$((STEP_SEQUENCE + 1)); cpuf="$CONTROL/foreground-$STEP_SEQUENCE"
  t0="$(now_us)"
  if [ "$TIER_BUDGET_US" -gt 0 ]; then
    rem=$(( $(step_window_us) - (t0 - T_START) ))
    limit="$(secs "$rem")"
    if [ "$rem" -le 0 ]; then
      if ((CPU_AVAILABLE)); then OVER=1; add_row "$name" "OVER LIMIT" "0.0" "$limit"
      else FALLBACK_OVER=1; add_row "$name" "OVER BUDGET" "0.0" "$limit"; fi
      FAILED=1; return 0
    fi
    record START "$name" "$t0" "$cpuf" "$limit" '' 0
    echo "== $name"
    ( step_identity "$cpuf"; /usr/bin/timeout --kill-after=5 "$(printf '%d.%06d' "$(( rem / 1000000 ))" "$(( rem % 1000000 ))")" "$@"; rc=$?; cpu_record "$cpuf"; step_result "$cpuf" "$rc" "$(( $(now_us)-t0 ))" "$(( $(<"$cpuf") * 1000 ))" "$(now_us)"; exit "$rc" ); rc=$?
  else
    record START "$name" "$t0" "$cpuf" "$limit" '' 0
    echo "== $name"
    ( step_identity "$cpuf"; "$@"; rc=$?; cpu_record "$cpuf"; step_result "$cpuf" "$rc" "$(( $(now_us)-t0 ))" "$(( $(<"$cpuf") * 1000 ))" "$(now_us)"; exit "$rc" ); rc=$?
  fi
  used=$(( $(now_us) - t0 ))
  local cpu ms=0; cpu="$(cpu_col "$cpuf")"; read -r ms < "$cpuf" || :
  ROW_CPU_US=$((ROW_CPU_US + ms * 1000)); rm -f "$cpuf"
  if [ "$rc" != 0 ]; then
    FAILED=1
    if [ "$TIER_BUDGET_US" -gt 0 ] && [ "$rc" = 124 ]; then
      if ((CPU_AVAILABLE)); then OVER=1; add_row "$name" "OVER LIMIT" "$(secs "$used")" "$limit" "$cpu"
      else FALLBACK_OVER=1; add_row "$name" "OVER BUDGET" "$(secs "$used")" "$limit" "$cpu"; fi
    else
      add_row "$name" "FAILED ($rc)" "$(secs "$used")" "$limit" "$cpu"
    fi
  else
    add_row "$name" "ok" "$(secs "$used")" "$limit" "$cpu"
  fi
}

# ---- memoized steps (PLAN §10.3) ---------------------------------------------------------------------------------
# A passing memo step is recorded under the SHA-256 of: the content of every file of the checkout (tracked or not, ignored
# files excepted; a deleted file counts as a change), the tool versions, and the step's name and command. The next run
# with the same key skips the step. Only a pass is recorded, so a failure is never replayed. The store is in scripts/memo.sh.

# tree_files <root>: one line for each file of the checkout, "<sha256>  <path>" (a deleted one: "gone <path>"). Tracked or not,
# ignored files excepted.
tree_files() {
  local root="$1"
  ( cd "$root" && git ls-files -z -co --exclude-standard | sort -zu \
      | while IFS= read -r -d '' f; do
          if [ -f "$f" ]; then printf '%s\0' "$f"; else printf 'gone %s\n' "$f" >&2; fi
        done | xargs -0 -r sha256sum ) 2>&1
}

# tree_versions <root>: the versions of the tools that a result depends on.
tree_versions() {
  { java -version 2>&1; javac -version 2>&1; bash "$1/scripts/lake.sh" --root "$1" --version 2>&1; uname -sm; } 2>&1
}

# tree_hash <files> <versions>: hash of the paths and contents of the checkout's files, and of the tool versions.
tree_hash() { { printf '%s\n' "$1"; printf '%s\n' "$2"; } | sha256sum | cut -c1-64; }

MEMO_TREE=""     # tree_hash of the checkout, computed once per tier by memo_prepare
MEMO_FILES=""    # the lines of tree_files, which the keys of the review fixtures read
MEMO_VERSIONS=""
INSTALL_KEY=""

# memo_prepare: hash the checkout once, as a row of its own. Standalone proofs have no durable tier records.
memo_prepare() {
  [ -z "$MEMO_TREE" ] || return 0
  local t0; t0="$(now_us)"
  if [[ -n "$CONTROL" ]]; then
    step_identity "$CONTROL/checkout-hash"
    record START 'content hash of the checkout' "$t0" "$CONTROL/checkout-hash" - '' 0
  fi
  MEMO_FILES="$(tree_files "$PWD")"; MEMO_VERSIONS="$(tree_versions "$PWD")"
  MEMO_TREE="$(tree_hash "$MEMO_FILES" "$MEMO_VERSIONS")"
  add_row "content hash of the checkout" "ok" "$(secs $(( $(now_us) - t0 )))" "-"
}

# memo_entry <name> <command...>: the path of the step's memo entry (memo_prepare must have run).
memo_entry() { memo_path "$(memo_key "${STEP_TREE:-$MEMO_TREE}" "$@")"; }

# memo_step <name> <command...>: like step, unless the same step already passed on the same tree and tool versions. STEP_TREE, when set,
# stands for the checkout in the key (gradle_tree, for a step that reads a part of it).
memo_step() {
  local name="$1"; shift
  [ "$FAILED" = 0 ] || return 0
  memo_prepare
  local entry; entry="$(memo_entry "$name" "$@")"
  if [ -f "$entry" ]; then
    echo "== $name (memoized: passed before on this tree)"
    add_row "$name" "ok (memoized)" "0.0" "-"
    return 0
  fi
  step "$name" "$@"
  [ "$FAILED" != 0 ] || memo_record "$entry" "$name"
}

# A memo step that runs in the background: bg_begin starts it, bg_end <name> waits for it, prints its output and adds its
# row, so the row's seconds are its own and the tier's total is the longer of the steps that overlap. It gets the tier
# budget that is left when it starts. Used for a step that nothing after it depends on (the Lake build runs while Gradle
# does) and, with BG_MAX set, for a pool: bg_begin waits while BG_MAX background steps run (0: no limit), and
# bg_begin_after <dep> starts a step when the background step <dep> has passed (never when it has failed). Steps that
# overlap must not write what another reads: the caller orders them. A tier stops at the first failure that bg_end
# reports; a step still running then is killed (row "cancelled").
BG_DIR=""
BG_MAX=0

# ---- the probe (M3-T13c, decision "M3-plan" item 5) ----------------------------------------------------------------
# A set's CPU grows with the load of the host (1.9 to 3 times its quiet CPU, decision "M3-plan" item 5), and the cap of 60 CPU seconds is a rule about
# a quiet machine. scripts/gate-probe.sh (a JVM start, a javac compile and run, a Lean elaboration of a fixed file, about 2 CPU seconds) has a quiet
# CPU, measured on this host at load 2 or less and committed with a hash of the probe's files (scripts/gate-costs.tsv, "probe quiet cpu";
# docs/notes/probe.md). The factor of a reading is its CPU over the quiet CPU, never below 1. The sets overlap, so no two readings, one at the
# first start and one at the last end, would fall inside most sets' own run: while a set that has a cap runs, a sampler (probe_ensure) reads the
# probe, then waits PROBE_PERIOD_S, and so on until the tier's steps are over; a set is judged with the lowest factor of the readings that overlap
# its run (a set with none, shorter than a reading, has factor 1: today's judgement). The probe adds about 2 CPU seconds in each PROBE_PERIOD_S+.
# A set that judges wall-clock time runs alone (TIMED_REVIEW_SETS): the sampler stops before it, and when it is over its cap one reading is taken
# right after it (BG_PROBE_AFTER, probe_after), the machine's load then being the one it ran in. The probe is never skipped: a probe that fails,
# or a quiet CPU that does not belong to the probe's files, fails the tier (row "probe").
PROBE_PERIOD_S=20
PROBE_TABLE=""
# probe_check: 0 when the committed quiet CPU is a number that was measured for the probe's files as they are.
# probe_cpu_ms: run the probe once; print the CPU milliseconds of its processes; fail when it failed.
# probe_reading <log>: run the probe once and append "start_us end_us cpu_ms" to the log. Fails when the probe did.
# probe_factor_milli <log> <from_us> <to_us>: the lowest factor, in thousandths, of the readings that overlap the interval; nothing when none does.
# cap_judged_ms <cpu_ms> <factor_milli>: the CPU a set is judged by.
cap_judged_ms() { echo $(( $1 * 1000 / $2 )); }
milli() { printf '%d.%02d' "$(( $1 / 1000 ))" "$(( $1 % 1000 / 10 ))"; }
probe_sampler() {
  local d="$1"
  if ! probe_check; then echo "the quiet CPU of the probe in $GATE_COSTS_FILE is missing, or was measured for other files than scripts/gate-probe.sh and scripts/probe/ (hash $(probe_file_hash)): measure it again (docs/notes/probe.md)" > "$d/probe.fail"; return 0; fi
  while :; do
    : > "$d/probe.open"
    probe_reading "$d/probe.log" 2> "$d/probe.err" || { echo "the probe (scripts/gate-probe.sh) failed: $(tail -n 5 "$d/probe.err" 2>/dev/null)" > "$d/probe.fail"; /usr/bin/env -i /usr/bin/rm -f "$d/probe.open"; return 0; }
    /usr/bin/env -i /usr/bin/rm -f "$d/probe.open"
    sleep "$PROBE_PERIOD_S"
  done
}
# probe_ensure: start the sampler when a set with a cap starts (once per tier); probe_stop: stop it.
probe_ensure() {
  [ -n "$BG_DIR" ] && [ ! -f "$BG_DIR/probe.spid" ] || return 0
  probe_sampler "$BG_DIR" & echo $! > "$BG_DIR/probe.spid"
}
probe_stop() {
  local p; [ -n "$BG_DIR" ] && [ -f "$BG_DIR/probe.spid" ] || return 0
  read -r p < "$BG_DIR/probe.spid"; kill_tree "$p"; wait "$p" 2>/dev/null
  /usr/bin/env -i /usr/bin/rm -f "$BG_DIR/probe.spid" "$BG_DIR/probe.open"; return 0
}
# probe_failed: the tier fails, once, when the probe did.
probe_failed() {
  [ -n "$BG_DIR" ] && [ -f "$BG_DIR/probe.fail" ] && [ ! -f "$BG_DIR/probe.reported" ] || return 0
  : > "$BG_DIR/probe.reported"; echo "PROBE FAILED: $(cat "$BG_DIR/probe.fail")"
  FAILED=1; add_row "probe" "FAILED" "-" "-"
}
# probe_table <t0_us>: the readings of the tier, for the table.
declare -A BG_SLOTS=()
POLL_FD=""
bg_slot_get() {
  if [[ ! -v BG_SLOTS["$1"] ]]; then BG_SLOTS["$1"]="$BG_DIR/$(printf '%s' "$1" | sha256sum | cut -c1-16)"; fi
  BG_SLOT="${BG_SLOTS["$1"]}"
}
# An open read/write FIFO has no writer that supplies data and no EOF. Bash's timed
# read waits in the kernel, without a subshell or a sleep process on each poll.
bg_pause() {
  if [[ -z "$POLL_FD" ]]; then
    mkfifo "$BG_DIR/poll"; exec {POLL_FD}<> "$BG_DIR/poll"
  fi
  local ignored
  read -r -t 0.2 -u "$POLL_FD" ignored || :
  bg_settle_finished
}
bg_running() {   # the number of background steps that were started and have not ended
  local n=0 f
  for f in "$BG_DIR"/*.pid; do [ -e "$f" ] || continue; [ -f "${f%.pid}.done" ] || n=$((n + 1)); done
  BG_RUNNING="$n"
}
bg_begin() {
  local name="$1"; shift
  [ "$FAILED" = 0 ] || return 0
  memo_prepare
  record QUEUE "$name"
  [ -n "$BG_DIR" ] || { BG_DIR="$CONTROL/pool"; mkdir -p "$BG_DIR"; }
  local slot entry rem=0 limit="" cap="${BG_CPU_CAP_MS:-}"; bg_slot_get "$name"; slot="$BG_SLOT"; entry="$(memo_path "$(memo_key "${BG_TREE:-$MEMO_TREE}" "$name" "$@")")"
  if [ "${BG_ALWAYS:-0}" = 1 ]; then entry=""; elif [ -f "$entry" ]; then : > "$slot.hit"; record HIT "$name"; return 0; fi
  [ "${BG_HITONLY:-0}" != 1 ] || return 0     # the queue (q_run) asks only whether the memo has the step
  if [ "$BG_MAX" -gt 0 ] && [ "${BG_NOWAIT:-0}" != 1 ]; then
    bg_running
    while [ "$BG_RUNNING" -ge "$BG_MAX" ]; do bg_report_failed; [ "$FAILED" = 0 ] || return 0; bg_pause; bg_running; done
  fi
  if [ "$TIER_BUDGET_US" -gt 0 ]; then
    rem=$(( $(step_window_us) - ($(now_us) - T_START) ))
    [ "$rem" -gt 0 ] || rem=1
    limit="$(printf '%d.%06d' "$(( rem / 1000000 ))" "$(( rem % 1000000 ))")"
  fi
  printf '%s\n' "$entry" > "$slot.entry"; printf '%s\n' "$(secs "$rem")" > "$slot.limit"; printf '%s\n' "$name" > "$slot.name"
  # A step's stored cap is milliseconds or empty, for both bg_end and the
  # supervisor. Loaded sets judge their run.sh invocations themselves; runs
  # selects that scheduling mode, but supplies no cap for the enclosing step.
  [[ "$cap" != runs ]] || cap=""
  printf '%s\n' "$cap" > "$slot.cap"; printf '%s\n' "${BG_PROBE_AFTER:-0}" > "$slot.after"; now_us > "$slot.start"
  [ -z "${BG_CPU_CAP_MS:-}" ] || throttle_read > "$slot.thr0"     # a set with a cap: the container's throttling before and after it
  record START "$name" "$(<"$slot.start")" "$slot" "$([[ -n "$limit" ]] && secs "$rem" || printf none)" "$cap" "${BG_PROBE_AFTER:-0}"
  (
    local t0 rc ended used; t0="$(now_us)"
    step_identity "$slot"
    : > "$slot.out"
    if [ -n "$limit" ]; then /usr/bin/timeout --kill-after=5 "$limit" "$@" >> "$slot.out" 2>&1; rc=$?
    else "$@" >> "$slot.out" 2>&1; rc=$?; fi
    cpu_record "$slot.cpu"
    [ -z "${BG_CPU_CAP_MS:-}" ] || throttle_read > "$slot.thr1"
    now_us > "$slot.end"
    read -r ended < "$slot.end"; used=$((ended - t0))
    step_result "$slot" "$rc" "$used" "$(( $(<"$slot.cpu") * 1000 ))" "$ended"
    echo "$rc $used" > "$slot.done.tmp" && mv "$slot.done.tmp" "$slot.done"
  ) &
  echo $! > "$slot.pid"
  [ -z "${BG_CPU_CAP_MS:-}" ] || [ "${BG_PROBE_AFTER:-0}" = 1 ] || probe_ensure     # the sampler starts after the set has
}
# bg_begin_always <name> <command...>: a step that runs every time: it memoizes its own results, or is a check to repeat.
bg_begin_always() { BG_ALWAYS=1 bg_begin "$@"; }
# bg_wait <name>: wait until the background step has ended; 0 when it passed (or was memoized), 1 when it failed or never started.
bg_wait() {
  local slot verdict; bg_slot_get "$1"; slot="$BG_SLOT"
  [ -f "$slot.hit" ] && return 0
  [ -f "$slot.pid" ] || return 1
  until [ -f "$slot.done" ]; do bg_report_failed; [ "$FAILED" = 0 ] || return 1; bg_pause; done
  until [ -f "$slot.settled" ]; do bg_settle "$1"; [ -f "$slot.settled" ] || bg_pause; done
  read -r verdict < "$slot.settled"; [ "$verdict" = pass ]
}
bg_begin_after() {
  local dep="$1"; shift
  bg_wait "$dep" || return 0
  bg_begin "$@"
}
kill_tree() {   # the process and all it started
  local c children task
  [[ "$1" =~ ^[1-9][0-9]*$ ]] || return 0
  for task in /proc/"$1"/task/*/children; do
    [[ -r "$task" ]] || continue
    # proc's children file has no trailing newline: read assigns the list but returns 1.
    children=""; read -r children < "$task" || :
    for c in $children; do kill_tree "$c"; done
  done
  kill -TERM "$1" 2>/dev/null
  return 0
}
# bg_report_failed: report (bg_end) the background steps that have ended with a failure, so that the tier stops at the first failure
# that happens, not the first one in the order that bg_end is called.
bg_report_failed() {
  local f verdict
  probe_failed
  bg_settle_finished
  for f in "$BG_DIR"/*.done; do
    [ -e "$f" ] || continue
    [ -f "${f%.done}.settled" ] || continue
    read -r verdict < "${f%.done}.settled"
    if [ "$verdict" != pass ] && [ ! -f "${f%.done}.reported" ]; then
      local ended_name; read -r ended_name < "${f%.done}.name"; bg_end "$ended_name"
    fi
  done
}
# bg_diagnostic <slot>: print the stall dump that the supervisor saved for a background step, unless a route has printed it already (the supervisor marks the
# dump it printed itself; bg_print_output marks what the output of a step that ended by itself holds). A step that bg_end cancels, or bg_cleanup ends, has no output printed.
bg_diagnostic() {
  local slot="$1" name=""
  [ -f "$slot.diagnostic" ] && [ ! -f "$slot.diagnostic-printed" ] || return 0
  [ ! -f "$slot.name" ] || read -r name < "$slot.name"
  echo "== $name (ended before it finished; its stall diagnostic)"; cat "$slot.diagnostic"
  : > "$slot.diagnostic-printed"
}
# bg_diagnostic_unheld <diagnostic> <shown>: print the dumps of the file <diagnostic> (each runs from its begin-marker line to its end-marker line, as
# GateSupervisor writes them) that the text <shown> does not hold, line for line. A file with no dump in it is printed whole. A dump counts as held only
# when all its lines follow one another in <shown>: the begin marker occurs once in a dump, so on a mismatch the match restarts at that line or nowhere.
bg_diagnostic_unheld() {
  awk -v begin='===== ACHATES STEP STALL DIAGNOSTIC =====' -v end='===== END ACHATES STEP STALL DIAGNOSTIC =====' '
    FILENAME == ARGV[1] {
      raw[++m] = $0
      if ($0 == begin) { n++; open = 1 }
      if (open) text[n, ++len[n]] = $0
      if ($0 == end) open = 0
      next
    }
    {
      for (k = 1; k <= n; k++) {
        if (held[k]) continue
        if ($0 == text[k, j[k] + 1]) j[k]++
        else j[k] = ($0 == text[k, 1]) ? 1 : 0
        if (j[k] == len[k]) held[k] = 1
      }
    }
    END {
      if (n == 0) { for (i = 1; i <= m; i++) print raw[i]; exit }
      for (k = 1; k <= n; k++) if (!held[k]) for (i = 1; i <= len[k]; i++) print text[k, i]
    }' "$1" "$2"
}
# bg_print_output <slot> <name>: print the log of a background step that ended by itself. The supervisor appended each stall dump to the log while the step
# ran, but a command that opens its log again by path (`> /dev/stderr` opens it with O_TRUNC) empties the log, and the dump with it. So the dump is marked
# printed (<slot>.diagnostic-printed) only for what the text printed here holds; any other dump is printed after the log.
bg_print_output() {
  local slot="$1" name="$2"
  if [ ! -f "$slot.diagnostic" ] || [ -f "$slot.diagnostic-printed" ]; then cat "$slot.out"; return 0; fi
  cat "$slot.out" > "$slot.shown"; cat "$slot.shown"     # one reading of the log: what the dumps are compared with is what was printed
  bg_diagnostic_unheld "$slot.diagnostic" "$slot.shown" > "$slot.unheld"
  if [ -s "$slot.unheld" ]; then echo "== $name (its stall diagnostic, which the output above does not hold)"; cat "$slot.unheld"; fi
  : > "$slot.diagnostic-printed"
}
# bg_settle <name>: decide one finished step exactly once. This is the pass
# decision formerly made in bg_end: exit status zero, and a capped step at or
# below its CPU cap after the probe factor. A pass is recorded immediately,
# even if another step later fails or the tier's wall-clock limit stops it.
# Reporting remains bg_end's job.
bg_settle() {
  local name="$1" slot rc used cap cpu_ms=0 fm="" judged_ms=0 fcol="" jcol="" after=0 sstart=0 send=0 thr="-" verdict entry
  [ -n "$BG_DIR" ] || return 0
  bg_slot_get "$name"; slot="$BG_SLOT"
  [ -f "$slot.done" ] && [ -f "$slot.pid" ] && [ ! -f "$slot.settled" ] || return 0
  read -r rc used < "$slot.done"; read -r cap < "$slot.cap"
  [ ! -f "$slot.cpu" ] || read -r cpu_ms < "$slot.cpu"
  if [ -n "$cap" ]; then
    read -r after < "$slot.after"; read -r sstart < "$slot.start"; send="$sstart"; [ ! -f "$slot.end" ] || read -r send < "$slot.end"
    [ "$after" = 1 ] || { [ "${TIER_STOPPED:-0}" != 1 ] && ! probe_open; } || return 0
    if [ "$after" = 1 ]; then
      if [ "$rc" = 0 ] && [ "$cpu_ms" -gt "$cap" ]; then
        rm -f "$BG_DIR/probe.after"; probe_reading "$BG_DIR/probe.after" 2> "$BG_DIR/probe.err" || { echo "the probe (scripts/gate-probe.sh) failed: $(tail -n 5 "$BG_DIR/probe.err" 2>/dev/null)" > "$BG_DIR/probe.fail"; probe_failed; }
        fm="$(probe_factor_milli "$BG_DIR/probe.after" 0 99999999999999999)"
        [ ! -f "$BG_DIR/probe.after" ] || cat "$BG_DIR/probe.after" >> "$BG_DIR/probe.log"
      fi
    else fm="$(probe_factor_milli "$BG_DIR/probe.log" "$sstart" "$send")"; fi
    if [ -n "$fm" ]; then fcol="$(milli "$fm")"; else fm=1000; fcol="none"; fi
    judged_ms="$(cap_judged_ms "$cpu_ms" "$fm")"; jcol="$(secs $(( judged_ms * 1000 )))"
    thr="$(throttle_col "$slot.thr0" "$slot.thr1")"
  fi
  if [ "$rc" = 0 ] && [ -n "$cap" ] && [ "$judged_ms" -gt "$cap" ]; then verdict=over-cap
  elif [ "$rc" = 0 ]; then
    verdict=pass
    read -r entry < "$slot.entry"
    [ -z "$entry" ] || memo_record "$entry" "$name"
    cost_record "$name" "$used"
  elif [ "$TIER_BUDGET_US" -gt 0 ] && [ "$rc" = 124 ]; then verdict=limit
  else verdict=fail
  fi
  printf '%s\n' "$fcol" > "$slot.factor"
  printf '%s\n' "$jcol" > "$slot.judged"
  printf '%s\n' "$thr" > "$slot.throttle"
  printf '%s\n' "$verdict" > "$slot.settled.tmp" && mv "$slot.settled.tmp" "$slot.settled"
}
# probe_open: a reading was started (or is about to start) and its line is not in the log yet. The marker stays authoritative if
# an external stop has already ended the sampler: that incomplete reading must not be omitted while the tier is still taking TERM.
# A probe failure and probe_stop remove the marker themselves, after their respective failure or settlement path owns the outcome.
probe_open() { [ -e "$BG_DIR/probe.open" ]; }
bg_settle_finished() {
  local f name
  [ -n "${BG_DIR:-}" ] || return 0
  for f in "$BG_DIR"/*.done; do
    [ -e "$f" ] || continue
    [ -f "${f%.done}.settled" ] && continue
    read -r name < "${f%.done}.name"; bg_settle "$name"
  done
}
bg_end() {
  local name="$1" slot rc used limit pid; bg_slot_get "$name"; slot="$BG_SLOT"
  [ ! -f "$slot.reported" ] || return 0
  if [ -f "$slot.hit" ]; then
    [ "$FAILED" = 0 ] || return 0
    echo "== $name (memoized: passed before on this tree)"
    add_row "$name" "ok (memoized)" "0.0" "-"; return 0
  fi
  [ -f "$slot.pid" ] || return 0     # never started: an earlier step had failed
  : > "$slot.reported"
  read -r pid < "$slot.pid"
  until [ -f "$slot.done" ]; do
    [ "$FAILED" != 0 ] || bg_report_failed
    if [ "$FAILED" != 0 ] && [ ! -f "$slot.done" ]; then   # a step failed: this one is not waited for
      kill_tree "$pid"; wait "$pid" 2>/dev/null
      bg_diagnostic "$slot"
      add_row "$name" "cancelled" "-" "-"; return 0
    fi
    bg_pause
  done
  wait "$pid" 2>/dev/null
  until [ -f "$slot.settled" ]; do bg_settle "$name"; [ -f "$slot.settled" ] || bg_pause; done
  read -r rc used < "$slot.done"; read -r limit < "$slot.limit"
  [ "$TIER_BUDGET_US" -gt 0 ] || limit="none"
  local cpu cap cpu_ms=0 fcol="" jcol="" thr="-" verdict; cpu="$(cpu_col "$slot.cpu")"
  read -r cap < "$slot.cap"; [ ! -f "$slot.cpu" ] || read -r cpu_ms < "$slot.cpu"
  read -r fcol < "$slot.factor"; read -r jcol < "$slot.judged"; read -r thr < "$slot.throttle"; read -r verdict < "$slot.settled"
  ROW_CPU_US=$((ROW_CPU_US + cpu_ms * 1000))
  echo "== $name (ran in the background)"; bg_print_output "$slot" "$name"
  if [ "$verdict" = over-cap ]; then
    echo "OVER CAP: $name used $cpu CPU seconds (user + sys of its own processes), the factor read while it ran was $fcol, so $jcol, the container was throttled $thr (periods/ms) while it ran; the cap is $(secs $(( cap * 1000 )))"
    FAILED=1; add_row "$name" "OVER CAP" "$(secs "$used")" "$limit" "$cpu" "$fcol" "$jcol" "$thr"
  elif [ "$verdict" = pass ]; then
    if [ -n "$cap" ]; then add_row "$name" "ok" "$(secs "$used")" "$limit" "$cpu" "$fcol" "$jcol" "$thr"
    else add_row "$name" "ok" "$(secs "$used")" "$limit" "$cpu"; fi
  elif [ "$verdict" = limit ]; then
    FAILED=1
    if ((CPU_AVAILABLE)); then OVER=1; add_row "$name" "OVER LIMIT" "$(secs "$used")" "$limit" "$cpu"
    else FALLBACK_OVER=1; add_row "$name" "OVER BUDGET" "$(secs "$used")" "$limit" "$cpu"; fi
  else
    FAILED=1; add_row "$name" "FAILED ($rc)" "$(secs "$used")" "$limit" "$cpu"
  fi
}

# bg_cleanup: kill a background step that is still running (the tier ended early) and remove the slots.
bg_cleanup() {
  local f p
  PROBE_TABLE=""
  if [ -n "$BG_DIR" ]; then
    bg_settle_finished
    probe_stop; probe_failed
    for f in "$BG_DIR"/*.pid; do
      [ -e "$f" ] || continue
      [ -f "${f%.pid}.done" ] || { read -r p < "$f"; kill_tree "$p"; wait "$p" 2>/dev/null; }
      bg_diagnostic "${f%.pid}"
    done
    # Slot records survive until the supervisor has rendered the table.
    BG_DIR=""
  fi
  BG_MAX=0; Q_N=0
  [[ -z "$POLL_FD" ]] || exec {POLL_FD}>&-
  POLL_FD=""; BG_SLOTS=()
}

# ---- the queue of the pool (M2-budget4) ---------------------------------------------------------------------------
# q_add declares a pool step, q_run starts them: whenever a slot is free it starts the step that is ready (its dependency has passed, or it
# has none) and has the greatest priority, the step's expected cost plus the longest chain of steps that wait for it. So the longest
# steps start first and, as soon as its input exists, the differential run starts, not after the last review set has been given a slot.
# The expected cost is the larger of the wall seconds of the step's last pass (scripts/memo.sh store, cost/) and its line in the table
# scripts/gate-costs.tsv (what a cold gate measured), else DEFAULT_COST_S. It orders steps and nothing else: no step is dropped or has its budget changed.
Q_N=0
DEFAULT_COST_S=30
GATE_COSTS_FILE="scripts/gate-costs.tsv"

cost_file() { printf '%s/cost/%s' "$(memo_dir)" "$(printf '%s' "$1" | sha256sum | cut -c1-16)"; }
# cost_record <name> <microseconds>: remember what a step that ran took.
cost_record() {
  local f; f="$(cost_file "$1")"
  mkdir -p "$(dirname "$f")" 2>/dev/null && printf '%d\n' "$(( $2 / 1000000 ))" > "$f.$$" && mv -f "$f.$$" "$f" 2>/dev/null
  rm -f "$f.$$" 2>/dev/null
  return 0
}
# step_cost <name>: the expected seconds of a step: the larger of its last time and its line in the table (a step that a memo makes fast, as the
# packages or the differential run on a warm store, would otherwise fall to the end of the queue the day a store is cold); 30 for a step with neither.
step_cost() {
  local f l="" t; f="$(cost_file "$1")"
  if [ -f "$f" ] && read -r l < "$f" && [[ "$l" =~ ^[0-9]+$ ]]; then :; else l=""; fi
  t="$(awk -F'\t' -v n="$1" '$1 == n { print $2; exit }' "$GATE_COSTS_FILE" 2>/dev/null)"
  [[ "$t" =~ ^[0-9]+$ ]] || t=""
  if [ -n "$l" ] && [ -n "$t" ]; then echo $(( l > t ? l : t )); elif [ -n "$l$t" ]; then echo "$l$t"; else echo "$DEFAULT_COST_S"; fi
}

# q_add <name> <dependency name or -> <command...>: BG_TREE, BG_CPU_CAP_MS and BG_ALWAYS apply as for bg_begin.
q_add() {
  local name="$1" dep="$2" q; shift 2
  [ -n "$BG_DIR" ] || { BG_DIR="$CONTROL/pool"; mkdir -p "$BG_DIR"; }
  record QUEUE "$name"
  q="$BG_DIR/q$Q_N"; Q_N=$((Q_N + 1))
  printf '%s\n' "$name" > "$q.name"; printf '%s\n' "$dep" > "$q.dep"
  printf '%s\n' "${BG_TREE:-}" > "$q.tree"; printf '%s\n' "${BG_CPU_CAP_MS:-}" > "$q.cap"; printf '%s\n' "${BG_ALWAYS:-0}" > "$q.always"
  printf '%s\0' "$@" > "$q.args"
}
# q_state <name>: 0 when the background step has passed (or the memo has it), 1 when it is running or not started, 2 when it failed.
q_state() {
  local slot verdict; bg_slot_get "$1"; slot="$BG_SLOT"
  [ -f "$slot.hit" ] && return 0
  [ -f "$slot.done" ] || return 1
  bg_settle "$1"; [ -f "$slot.settled" ] || return 1
  read -r verdict < "$slot.settled"; [ "$verdict" = pass ] && return 0
  return 2
}
# q_run: start the queued steps, longest first, BG_MAX at a time, until all have been started (bg_end waits for them). Returns when a step has failed.
# With Q_FINISH_STARTED=1, stop starting at that failure but let every already
# started step finish before returning. Deep review uses that stricter report;
# the gate's queue keeps its existing immediate stop-and-cancel behavior.
q_run() {
  local i j n="$Q_N" best best_prio k changed f verdict stopping=0 remaining=0
  local -a names deps cost prio todo args
  for ((i = 0; i < n; i++)); do
    names[i]="$(cat "$BG_DIR/q$i.name")"; deps[i]="$(cat "$BG_DIR/q$i.dep")"; todo[i]=1
  done
  for ((i = 0; i < n; i++)); do
    mapfile -d '' args < "$BG_DIR/q$i.args"
    BG_TREE="$(cat "$BG_DIR/q$i.tree")" BG_ALWAYS="$(cat "$BG_DIR/q$i.always")" BG_HITONLY=1 bg_begin "${names[i]}" "${args[@]}"
    bg_slot_get "${names[i]}"
    if [ -f "$BG_SLOT.hit" ]; then todo[i]=0; cost[i]=0; else cost[i]="$(step_cost "${names[i]}")"; remaining=$((remaining + 1)); fi
    prio[i]="${cost[i]}"
  done
  # priority: the step's cost and the longest chain behind it (a chain is two or three steps long: a few passes settle it)
  for k in 1 2 3; do
    for ((i = 0; i < n; i++)); do
      for ((j = 0; j < n; j++)); do
        [ "${deps[j]}" = "${names[i]}" ] && [ "${todo[j]}" = 1 ] && [ $(( cost[i] + prio[j] )) -gt "${prio[i]}" ] && prio[i]=$(( cost[i] + prio[j] ))
      done
    done
  done
  while :; do
    # Once every queued step has started, bg_end owns its settlement. Returning
    # before inspecting a just-finished last step makes the queue wait's work
    # independent of whether that step wins the scheduling race. A tier stop
    # still settles every step that really finished through tier_term.
    [ "$remaining" -gt 0 ] || return 0
    bg_settle_finished
    if [ "${Q_FINISH_STARTED:-0}" = 1 ]; then
      probe_failed; [ "$FAILED" = 0 ] || return 0
      for f in "$BG_DIR"/*.done; do
        [ -e "$f" ] && [ -f "${f%.done}.settled" ] || continue
        read -r verdict < "${f%.done}.settled"
        [ "$verdict" = pass ] || { stopping=1; break; }
      done
      if [ "$stopping" = 1 ]; then
        bg_running
        [ "$BG_RUNNING" -gt 0 ] || return 0
        bg_pause
        continue
      fi
    else
      bg_report_failed; [ "$FAILED" = 0 ] || return 0
    fi
    best=-1; best_prio=-1; changed=0
    for ((i = 0; i < n; i++)); do
      [ "${todo[i]}" = 1 ] || continue
      changed=1
      if [ "${deps[i]}" != "-" ]; then q_state "${deps[i]}" || continue; fi
      if [ "${prio[i]}" -gt "$best_prio" ]; then best="$i"; best_prio="${prio[i]}"; fi
    done
    [ "$changed" = 1 ] || return 0
    bg_running
    # Close the interval between the earlier settlement scan and the slot
    # count: if bg_running observed a completion, settle it before using that
    # newly free slot. Otherwise the settlement could move across this wait
    # according to the scheduler.
    bg_settle_finished
    if [ "${Q_FINISH_STARTED:-0}" = 1 ]; then
      for f in "$BG_DIR"/*.done; do
        [ -e "$f" ] && [ -f "${f%.done}.settled" ] || continue
        read -r verdict < "${f%.done}.settled"
        [ "$verdict" = pass ] || { stopping=1; break; }
      done
      [ "$stopping" = 0 ] || continue
    else
      bg_report_failed; [ "$FAILED" = 0 ] || return 0
    fi
    if [ "$best" -ge 0 ] && { [ "$BG_MAX" = 0 ] || [ "$BG_RUNNING" -lt "$BG_MAX" ]; }; then
      i="$best"; todo[i]=0; remaining=$((remaining - 1))
      mapfile -d '' args < "$BG_DIR/q$i.args"
      BG_TREE="$(cat "$BG_DIR/q$i.tree")" BG_ALWAYS="$(cat "$BG_DIR/q$i.always")" BG_CPU_CAP_MS="$(cat "$BG_DIR/q$i.cap")" BG_NOWAIT=1 bg_begin "${names[i]}" "${args[@]}"
      continue
    fi
    bg_pause
  done
}

# skip <name> <milestone>: a step the plan names that does not exist yet.
skip() { add_row "$1" "skipped ($2)" "-" "-"; }

# run_tier <name> <budget seconds, 0 for none> <function that calls step and skip>
run_tier() {
  local name="$1" budget="$2" fn="$3" total
  local RECORDS_ONLY=1
  local saved_control="$CONTROL" own_control=0
  if (( !SPAN_ACTIVE )); then CONTROL="$(mktemp -d)"; PROBE_LOG="$CONTROL/readings"; own_control=1; fi
  TIER_BUDGET_US=$(( budget * 1000000 )); ROWS=(); FAILED=0; OVER=0; FALLBACK_OVER=0; MEMO_TREE=""; MEMO_FILES=""; MEMO_VERSIONS=""; INSTALL_KEY=""
  ROW_CPU_US=0; READS_CACHE_ACTIVE=1; reads_reset; review_keys_reset
  READS_INSTALL_INDEX=""; READS_REDUCER_KEY=""
  if (( !SPAN_ACTIVE )); then
    T_START="$(now_us)"; CPU_AVAILABLE=0; TIER_LIMIT_US=$((TIER_BUDGET_US*LIMIT_MULTIPLIER))
  elif [[ -n "${INIT_FAILURE:-}" ]]; then
    FAILED=1     # The prelude already recorded its failure when it decided it.
  fi
  table_meta "$name"
  trap tier_term TERM
  [[ -n "${INIT_FAILURE:-}" ]] || "$fn"
  bg_cleanup
  [[ -z "$READS_TMP" ]] || { rm -rf "$READS_TMP"; READS_TMP=""; }
  [ "$GATE_PUBLISH" = 0 ] || [ "$FAILED" != 0 ] || achates_gradle_seed_publish "$PWD"   # a passing tier only; in the measured time
  (( !SPAN_ACTIVE )) || [[ "${INIT_FAILURE:-}" == processes ]] || processes_end
  local end_cpu="" cpu=0 share=0 judged=0
  (( !CPU_AVAILABLE )) || end_cpu="$(usage_us)"
  CPU_END_CLOCK="$(now_us)"; total=$(( CPU_END_CLOCK - T_START ))
  [[ -n "$end_cpu" ]] || CPU_AVAILABLE=0
  probe_sum
  if (( CPU_AVAILABLE )); then
    cpu=$((end_cpu-CPU_START-PROBE_P)); (( cpu >= 0 )) || { CPU_AVAILABLE=0; cpu=0; }
    share=$((TIER_BUDGET_US*Q_NUM/Q_DEN))
    if (( TIER_BUDGET_US > 0 && cpu > share )); then
      probe_reading "$PROBE_LOG" boundary || { FAILED=1; add_row probe FAILED - -; }
      probe_sum
    fi
    judged=$((cpu*1000/TIER_FACTOR))
  fi
  budget_verdict "$total" "$cpu" "$TIER_FACTOR" "$share" "$CPU_AVAILABLE" "$TIER_BUDGET_US" "$TIER_LIMIT_US" "$((FAILED && !OVER && !FALLBACK_OVER))" "$OVER" || FAILED=1
  (( !FALLBACK_OVER )) || { VERDICT='FAILED, over budget'; FAILED=1; }
  accounting_rows "$cpu" "$CPU_AVAILABLE"
  local wall_note=""
  (( TIER_BUDGET_US == 0 || total <= TIER_BUDGET_US )) || wall_note=' (wall over the budget)'
  record TOTAL "$VERDICT" \
    "$(secs "$total")" "$budget" "$(secs "$TIER_LIMIT_US")" \
    "$( ((CPU_AVAILABLE)) && secs "$cpu" || printf unavailable )" "$(milli "$TIER_FACTOR")" "$(secs "$judged")" "$Q_NUM" "$Q_DEN" "$(secs "$share")" "$wall_note"
  (( !SPAN_ACTIVE )) || printf '%s\n' "$VERDICT" > "$CONTROL/verdict"
  [[ -f "$CONTROL/supervisor" ]] || render_records
  if ((own_control)); then rm -rf "$CONTROL"; CONTROL="$saved_control"; PROBE_LOG=""; fi
  trap - TERM
  return "$FAILED"
}

# ---- tier contents ----------------------------------------------------------------------------------------------

lake_exec=(bash scripts/lake.sh build AchatesExec)   # a command, not a function: `timeout` must be able to run it; the script checks the configuration, then runs Lake in lean/ (its toolchain)

# fixture_steps [--affected]: the header lint, the build of the active fixtures, the listing and the golden IR and Lean
# (docs/fixture-format.md; M1-T10b). With --affected (t0) the build and the goldens are for the fixtures that `achates affected` lists
# for the uncommitted change (all of them when the generation, the differential or the runtime changed); the gate builds and checks all of them.
# Each compile is memoized per file (docs/fixture-format.md section 5), so a build of everything is cheap when nothing changed.
# bin/achates builds the CLI when a source is newer than its last build and writes the stamp it checks. (The step used
# to run `./gradlew installDist` itself, which writes no stamp, so the first `bin/achates` call ran Gradle a second time.)

# The installed CLI is a pure function of what `installDist` reads: the main sources and resources of the Gradle modules, their build files, the
# build logic, the wrapper and version catalog, and the tool versions (M2-budget3). A fresh container (no build output, no Gradle daemon) would
# start Gradle for it, 25 s and more with the host loaded, so the install is kept under the SHA-256 of those inputs in the memo store
# ($ACHATES_CACHE/gate/install/<key>) and copied back when a checkout has none: a commit that changes no Java, and a new worktree of a tree
# that was built before, start no Gradle. A checkout that has an install builds as before (bin/achates rebuilds when a source is newer than
# its stamp) and publishes what it built. `make deep` proves the key (install_scratch).
install_left_out() { keep_named "$(_install_left_out)"; }
_install_left_out() {   # the paths that installDist does not read, one per line: the key hashes the rest
  tree_paths | awk '
    BEGIN { split("frontend generator mutation build-logic gradle", r, " "); for (i in r) root[r[i]] = 1
            split("build.gradle.kts settings.gradle.kts gradle.properties versions.toml gradlew gradlew.bat", k, " "); for (i in k) keep[k[i]] = 1 }
    { n = split($0, p, "/")
      if (n == 1) { if (!($0 in keep)) print; next }
      if (!(p[1] in root)) { if (!(p[1] in done)) { print p[1] "/"; done[p[1]] = 1 }; next }
      if ($0 ~ /^(frontend\/[^\/]+|generator|mutation)\/src\/test\//) { d = $0; sub(/\/src\/test\/.*/, "/src/test/", d); if (!(d in done)) { print d; done[d] = 1 } }
    }'
}
_install_key() { memo_key "achates install" "$(tree_without "$(install_left_out)" | sha256sum)" "$MEMO_VERSIONS"; }
install_key() { if [[ -n "$INSTALL_KEY" ]]; then printf '%s\n' "$INSTALL_KEY"; else _install_key; fi; }
install_prepare() { [[ -n "$INSTALL_KEY" ]] || INSTALL_KEY="$(_install_key)"; }
install_dir=frontend/cli/build/install/achates
install_stamp=frontend/cli/build/install/.built
install_cli() {   # install_cli <key>: the step's command (`timeout` runs bash, which has this function from the environment)
  local key="$1" dir tmp; dir="$(memo_dir)/install/$key"
  if { [ ! -x "$install_dir/bin/achates" ] || [ ! -f "$install_stamp" ]; } && [ -d "$dir" ]; then
    mkdir -p "$(dirname "$install_dir")" && tmp="$(mktemp -u "$install_dir.restore.XXXXXX")" && cp -a "$dir" "$tmp" && rm -f "$tmp/.built" \
      && { [ ! -e "$install_dir" ] || mv "$install_dir" "$tmp.old"; } && mv "$tmp" "$install_dir" && rm -rf "$tmp.old" \
      && touch "$install_stamp" && echo "the CLI is the install of the memo store ($key)" || return 1
  fi
  # Old checkouts and memo entries may still hold the former in-install marker.
  rm -f "$install_dir/.built" || return 1
  bin/achates --version || return 1   # builds when there is no install or a source is newer than its stamp
  if [ ! -d "$dir" ]; then
    mkdir -p "$(dirname "$dir")" && tmp="$(mktemp -u "$dir.tmp.XXXXXX")" && cp -a "$install_dir" "$tmp" && { mv -nT "$tmp" "$dir" 2>/dev/null || true; }
    rm -rf "$tmp"
    find "$(dirname "$dir")" -mindepth 1 -maxdepth 1 -mtime +14 -exec rm -rf {} + 2>/dev/null   # 70 MB each: the ones of two weeks ago go
  fi
  return 0
}
export -f install_cli memo_dir
export install_dir install_stamp
# From here on no step rebuilds the CLI: bin/achates uses the install as it is (ACHATES_NO_REBUILD=1), so none of the steps that run side by side starts Gradle
# for it (M3-T13d). The install is current: install_cli has just built or restored it.
install_step() { memo_prepare; install_prepare; step "install the achates command" bash -c 'install_cli "$0"' "$(install_key)" && export ACHATES_NO_REBUILD=1 ACHATES_INSTALL_READY_ROOT="$(pwd -P)"; }
fixture_steps() {
  local golden=(bin/achates fixtures golden) build=(bin/achates fixtures build --out build/fixtures)
  [ "${1:-}" != --affected ] || { golden+=(--affected); build+=(--affected); }
  [ "${NO_INSTALL:-0}" = 1 ] || install_step
  step "achates fixtures lint" bin/achates fixtures lint
  step "achates fixtures build${1:+ ($1)}" "${build[@]}"
  step "achates fixtures list" bash -c '"$0" fixtures list --json > /dev/null' bin/achates
  if [ -n "${1:-}" ]; then step "golden IR and Lean of the fixtures ($1)" "${golden[@]}"   # t0: for what the uncommitted change affects, not a function of the tree
  elif [ "${NO_GOLDEN:-0}" != 1 ]; then memo_step "golden IR and Lean of the fixtures" "${golden[@]}"; fi
}

# t0's Gradle step and the Lake step only read the tree and write build outputs that their own up-to-date checks cover, so they are
# memo steps (same tree, same tools: skipped). The fixture steps are not: they write build/fixtures. One Gradle run does
# the tests and installs the CLI (a second run costs a daemon start or more under load), then writes the stamp that
# bin/achates reads to decide whether the install is stale. When the memo skips the Gradle step, bin/achates builds the
# CLI itself if it is missing or stale. The Lake build runs beside Gradle: they share nothing. The gate's Gradle build, below, is not a memo step.
gradle_and_cli=(bash -c './gradlew -q -Pachates.t0=true "$0" :frontend:cli:installDist && rm -f frontend/cli/build/install/achates/.built && touch frontend/cli/build/install/.built')
# R1 makes the CLI Test tasks depend on installDist. Exclude that task from the gate's build graph: install_step has already
# prepared its output before any reader or this background build starts. With other memo-copy bytes or no Gradle history,
# Sync would rewrite/delete the install beside those readers (M3-T13d, G1). The marker is outside Sync's output directory.
# R1 also declares installDist as a Test input. Gradle's configuration cache cannot reload that task reference from a work
# graph where the task was excluded, so this prepared-checkout build configures the graph afresh and still uses the build cache.
# Keep the build and its model check under the checkout's same Gradle lock, taken as ./gradlew takes it (scripts/gradle-env.sh): the second build of a
# checkout waits at most 120 seconds, then fails and names the holder. A bare `flock` here would wait to the gate's wall-clock limit.
# The gate runs every Gradle Test task each time (PLAN section 10.3, item 1; plan/M7-tasks.md, "M7-rerun"): it never reports a test pass that it did not execute, whether
# from this checkout, another checkout or an earlier run. The paths by which a pass came without a run, and what closes each (every one for Test tasks only; the other
# tasks keep Gradle's up-to-date check and its cache: compiles, jars, verifyTestClasses, installDist):
#   1. the memo of the step: tier_gate starts this step with bg_begin_always, so no entry is read or written (t0's step stays a memo step);
#   2. Gradle's up-to-date check, and 3. its build caches (the checkout's Gradle home, the shared directory cache, the seed): scripts/gradle-gate.init.gradle, which
#      only this command passes (--init-script), switches both off for every Test task by rule (withType(Test)), never a list of names. Nothing it stores comes from the
#      gate, so a later `make t0` reuses only a pass that a t0 stored, as t0's key allows;
#   4. how it shows: the same script empties and then fills the Test tasks of the graph and each one's outcome from Gradle's task results (build/gate/), and `gate.sh
#      --check-test-outcomes` fails the step unless every task is EXECUTED or NO-SOURCE; the step's output lists them with a count.
# What is not a path: the configuration cache (off here, --no-configuration-cache), `-x :frontend:cli:installDist` (it excludes no Test task), deepTest (not in `build`),
# and the review sets that start Gradle in their own copies (a set's pass is not the gate's test pass; its memo stays).
# The model check (--check-gradle-reads) is a dry run that does not pass the script.
gradle_build=(bash -c '. scripts/gradle-env.sh && achates_gradle_locked_run "$PWD" bash -c "$0"' './gradlew -q --no-configuration-cache --init-script scripts/gradle-gate.init.gradle build -Pachates.solo=defer -x :frontend:cli:installDist && bash scripts/gate.sh --check-gradle-reads && bash scripts/gate.sh --check-test-outcomes && bash scripts/gate.sh --check-solo-split pool')

# The tests that start a child JVM and wait a fixed time for it (tag `solo`; C2-T1f, docs/notes/c2-t1f.md): the wait stretches with the load of the host, and the
# pool is the loaded part of the gate (the Lake build, the fixture steps and every module's tests at once). So the pool's build above leaves them out
# (-Pachates.solo=defer: `test` and `gateTest` skip a class tagged `solo`), and the gate runs them in a step of its own, after the pool, alone: `test` and
# `gateTest` of each module that has one, with -Pachates.solo=only (they run nothing else), one module at a time (--no-parallel), under the pool's init script, its
# lock and its outcome check. Every such class still runs once in the gate: `--check-solo-split pool` (the pool's build ran none) and `only` (the step ran every one,
# and no other) read the Gradle test results. The tag is the whole list; this script reads it from the sources, so a class tagged in another module needs no edit here.
# t0 and a plain `./gradlew test` pass no property: they run what they ran.
# solo_classes [<root>]: one row `<Gradle project path> TAB <class>` for each test class of frontend/*/src/test/java or generator/src/test/java with a line `@Tag("solo")`.
solo_classes() {
  local root="${1:-.}" f m rest cls
  while IFS= read -r f; do
    m="${f%%/src/test/java/*}"; rest="${f#*/src/test/java/}"
    cls="${rest%.java}"; cls="${cls//\//.}"
    printf ':%s\t%s\n' "${m//\//:}" "$cls"
  done < <(cd "$root" && grep -rlE '^@Tag\("solo"\)[[:space:]]*$' --include='*.java' frontend/*/src/test/java generator/src/test/java 2>/dev/null | LC_ALL=C sort)
}
# solo_command [<root>]: the command of the step that runs them (fails when no class is tagged).
solo_command() {
  local rows tasks=() m
  rows="$(solo_classes "${1:-.}")"; [ -n "$rows" ] || return 1
  while IFS= read -r m; do tasks+=("$m:test"); done < <(printf '%s\n' "$rows" | cut -f1 | LC_ALL=C sort -u)
  printf './gradlew -q --no-configuration-cache --no-parallel --init-script scripts/gradle-gate.init.gradle -Pachates.solo=only %s -x :frontend:cli:installDist && bash scripts/gate.sh --check-test-outcomes && bash scripts/gate.sh --check-solo-split only' "${tasks[*]}"
}
# check_solo_split <pool|only> [<root>]: what Gradle left in build/test-results/{test,gateTest} of each module that has a class tagged `solo`. `pool`: none of those classes
# has a result (the pool's build left them out). `only`: every one has results with at least one test that did not skip, in one task only, and no result of a class that is
# not tagged (the step ran them and nothing else); a pass prints a row for each class and the count. Also fails when a file has the tag outside the directories
# solo_classes reads (it would be left out of the pool and run by nothing).
check_solo_split() {
  local mode="${1:-}" root="${2:-.}" rows all n=0 total=0 bad=0 module mdir cls d f line t s tm ct cs ctime top list
  [[ "$mode" == pool || "$mode" == only ]] || { echo "solo split: the mode is pool or only" >&2; return 1; }
  rows="$(solo_classes "$root")"
  all="$(cd "$root" && grep -rlE '^@Tag\("solo"\)[[:space:]]*$' --include='*.java' --exclude-dir=build frontend generator build-logic tests/launch 2>/dev/null | wc -l)"
  [ "$all" = "$(printf '%s' "$rows" | grep -c '')" ] || { echo "solo split: $all files have the tag, solo_classes reads $(printf '%s' "$rows" | grep -c '') (a class tagged outside frontend/*/src/test/java runs in no step)" >&2; return 1; }
  [ -n "$rows" ] || { echo "solo split: no class is tagged solo"; return 0; }
  while IFS=$'\t' read -r module cls; do
    mdir="${module#:}"; mdir="${mdir//://}"; ct=0; cs=0; ctime=0; list=""
    for d in test gateTest; do
      for f in "$root/$mdir/build/test-results/$d/TEST-$cls.xml" "$root/$mdir/build/test-results/$d/TEST-$cls"\$*.xml; do
        [ -f "$f" ] || continue
        list+="$d "
        line="$(grep -m1 '<testsuite ' "$f")"
        t="$(sed -n 's/.* tests="\([0-9]*\)".*/\1/p' <<<"$line")"; s="$(sed -n 's/.* skipped="\([0-9]*\)".*/\1/p' <<<"$line")"
        tm="$(sed -n 's/.* time="\([0-9.]*\)".*/\1/p' <<<"$line")"
        if ! [[ "$t" =~ ^[0-9]+$ && "$s" =~ ^[0-9]+$ && "$tm" =~ ^[0-9.]+$ ]]; then echo "solo split: $f has no testsuite line of counts" >&2; bad=1; continue; fi
        ct=$((ct + t)); cs=$((cs + s)); ctime="$(awk -v a="$ctime" -v b="$tm" 'BEGIN { printf "%.3f", a + b }')"
      done
    done
    if [ "$mode" = pool ]; then
      [ -z "$list" ] || { echo "solo split: $cls has results in the pool's build (${list% })" >&2; bad=1; }
      continue
    fi
    if [ -z "$list" ]; then echo "solo split: $cls did not run" >&2; bad=1; continue; fi
    if [ "$(wc -w <<<"$list")" != 1 ]; then echo "solo split: $cls has results in more than one task (${list% })" >&2; bad=1; continue; fi
    if [ "$((ct - cs))" -lt 1 ]; then echo "solo split: $cls ran no test ($ct tests, $cs skipped)" >&2; bad=1; continue; fi
    n=$((n + 1)); total=$((total + ct))
    printf 'solo: %s %s tests=%s skipped=%s time=%ss (%s)\n' "$module" "$cls" "$ct" "$cs" "$ctime" "${list% }"
  done <<<"$rows"
  if [ "$mode" = only ]; then
    while IFS= read -r module; do
      mdir="${module#:}"; mdir="${mdir//://}"
      list=" $(printf '%s\n' "$rows" | awk -F '\t' -v m="$module" '$1 == m { printf "%s ", $2 }')"
      for d in test gateTest; do
        for f in "$root/$mdir/build/test-results/$d"/TEST-*.xml; do
          [ -f "$f" ] || continue
          top="${f##*/TEST-}"; top="${top%.xml}"; top="${top%%\$*}"
          [[ "$list" == *" $top "* ]] || { echo "solo split: $module $d has a result of $top, which is not tagged solo (the step ran more than the tagged classes)" >&2; bad=1; }
        done
      done
    done < <(printf '%s\n' "$rows" | cut -f1 | LC_ALL=C sort -u)
  fi
  [ "$bad" = 0 ] || return 1
  if [ "$mode" = only ]; then printf 'solo split: %d classes, %d tests, each in one task, nothing else\n' "$n" "$total"
  else printf 'solo split: %d classes tagged solo, none ran in the pool\n' "$(printf '%s\n' "$rows" | grep -c '')"; fi
}

tier_t0() {
  # The first two steps of every tier (M8-T5p; decision "M8-T5b", round 8, item 73): the check of the build's configuration (scripts/lake.sh),
  # then the census: no lake or lean command in the listed forms in the code trees outside scripts/lake.sh and its allowed entries, and the lint of the record trees (a start in those forms only after the check line).
  # A failed step runs nothing else (step, memo_step, bg_begin and q_add return without running once FAILED is 1; the prelude runs no Lake), so the first build of lean/, the copies the review sets make and Gradle never start on a configuration the check refuses.
  step "lake preflight (scripts/lake.sh --check)" bash scripts/lake.sh --check
  step "lake callers (scripts/lake.sh --census)" bash scripts/lake.sh --census
  bg_begin "lake build AchatesExec" "${lake_exec[@]}"
  memo_prepare
  STEP_TREE="$(gradle_tree)" memo_step "gradle test (excluding deep, gate)" "${gradle_and_cli[@]}" test
  fixture_steps --affected
  bg_end "lake build AchatesExec"
  # The model against the JVM, smoke inputs, for the methods that the uncommitted change can affect (`achates affected`, PLAN §10.3).
  # Nothing changed, nothing run. Results are memoized per method (D8), so the second run of a commit's t0 reads them.
  step "achates diff --affected --profile smoke" bin/achates diff --method all --affected --profile smoke
}

# The gate's work is a pool of steps that run side by side (BG_MAX at a time; nproc up to 4), after the steps that the others
# read from: the Lake build of lean/ (every step that builds or runs Lean reads its output), the CLI and the built fixtures.
# What runs together writes in different places: the review fixtures and the determinism check in scratch directories, the
# Gradle build in build/ directories of the modules, the generated packages in build/fixtures-lean, the conformance and diff
# results in their memo stores. The differential run reads build/fixtures-lean after the packages are built (bg_begin_after),
# and a review fixture that starts Gradle waits for the Gradle build, so Gradle never has two builds of one tree running.
lake_all=(bash scripts/lake.sh build AchatesExec AchatesProof conformance)

gate_jobs() { local n; n="$(nproc 2>/dev/null || echo 2)"; [ "$n" -le 4 ] || n=4; [ "$n" -ge 2 ] || n=2; echo "$n"; }

# The review fixtures (until `achates evidence` exists, M3): every tests/fixtures/review/*/run.sh as `bash run.sh .`, a memo
# step each. A set that judges wall-clock time fails on a loaded machine (M1-T4b's Stress.lean gives each case a budget in
# milliseconds), so it runs last and alone, when nothing else of the gate is running: a new set with such a limit is added to TIMED_REVIEW_SETS. review_begin <kind>
# starts the sets of a kind: timed, gradle (it runs Gradle itself: it waits for the Gradle build) or plain (the rest), the slower
# newer ones first; review_end reports them all in the order of their names.
TIMED_REVIEW_SETS=(M1-T4b M3-T2 M5-T10b M5-cpubudget M6-S1-f2 M6-flake2-f1)
# The cap on a set (decision "M2-S2" item 6, M2-T13): a set whose own processes use more than 60 CPU seconds in the gate (user + sys, the
# cpu column; two cores' worth of the 30 s of decision "M2-plan" item 9) fails with OVER CAP, and the pass is not memoized. A set that
# needs more keeps the rest behind `run.sh --deep` (`make deep`, not under the cap). The timed sets are under it too. M3-T13c: the cap is read at a
# quiet machine's load: the set's CPU is divided by the factor of the probe (see "the probe" above) before it is compared with the 60.
REVIEW_CPU_CAP_MS=60000
review_runs() { local run; for run in tests/fixtures/review/*/run.sh; do [ -f "$run" ] && echo "$run"; done; }
review_name() { echo "review fixtures: $(basename "$(dirname "$1")")"; }
review_kind() {
  local set; set="$(basename "$(dirname "$1")")"
  if [[ " ${TIMED_REVIEW_SETS[*]} " == *" $set "* ]]; then echo timed
  elif grep -q gradlew "$1"; then echo gradle
  else echo plain; fi
}
# What a set can read (M2-T9). Its memo key is the checkout's files without the paths that no set reads and the directories of the
# other sets, and STATUS.md reduced to its milestone. A left-out path is kept for a set when a file of the set's directory (or of
# a set that one names, and so on) holds its name; the other sets' directories are all kept when a file holds the path of the whole
# directory (M1-S1's Goldens.java judges every fixture of tests/fixtures/review). A mention in a comment keeps a path too: the
# keys err towards rerunning. The deep tier checks the rest: it runs every set in a copy without the left-out paths (review_scratch).
REVIEW_LEFT_OUT=(docs/runs docs/reviews docs/notes docs/decisions.md plan/ PLAN.md RUNBOOK.md agents/)

review_set() { local d="${1%/*}"; echo "${d##*/}"; }

# review_all: the names of all the sets, each between spaces (" M0-T3b M0-T4 ... ").
review_all() {
  local r s out=" "
  for r in tests/fixtures/review/*/run.sh; do [ -f "$r" ] || continue; s="${r%/run.sh}"; out+="${s##*/} "; done
  printf '%s' "$out"
}

# review_closure <run.sh>: the names of the sets whose directories the set can read: itself and the sets its files name, transitively.
# (bash only, and the names a set's files hold are read once per set and tier: the second gate run computes 20 of these keys, M2-budget4.)
declare -A REVIEW_TOKENS=()
review_closure() {
  local all todo=() seen=" " n m key
  all="$(review_all)"
  todo=("$(review_set "$1")")
  while [ "${#todo[@]}" -gt 0 ]; do
    n="${todo[0]}"; todo=("${todo[@]:1}")
    [[ "$seen" == *" $n "* ]] && continue
    seen="$seen$n "
    key="$PWD|$n"
    [[ -v REVIEW_TOKENS["$key"] ]] || REVIEW_TOKENS["$key"]="$(grep -rhoE 'M[0-9]+-[A-Za-z0-9]+' "tests/fixtures/review/$n" 2>/dev/null | sort -u)"
    while IFS= read -r m; do
      [ -n "$m" ] && [[ "$all" == *" $m "* ]] && todo+=("$m")
    done <<<"${REVIEW_TOKENS["$key"]}"
  done
  printf '%s\n' $seen
}

# review_left_out <run.sh>: the paths (a directory ends with /) that the set's key leaves out, one per line.
review_left_out() {
  local run="$1" dir p set keep mentioned r args=()
  dir="$(dirname "$run")"
  for p in "${REVIEW_LEFT_OUT[@]}"; do args+=(-e "$p"); done
  mentioned="$(grep -rhoF "${args[@]}" "$dir" 2>/dev/null | sort -u)"   # none of the paths is a prefix or a suffix of another: no match hides another
  for p in "${REVIEW_LEFT_OUT[@]}"; do
    grep -qxF -- "$p" <<<"$mentioned" || echo "$p"
  done
  if grep -rqE 'tests/fixtures/review([^/A-Za-z0-9]|$)' "$dir" 2>/dev/null; then return 0; fi
  keep=" $(review_closure "$run" | tr '\n' ' ')"
  for r in tests/fixtures/review/*/run.sh; do
    [ -f "$r" ] || continue
    set="$(review_set "$r")"
    [[ "$keep" == *" $set "* ]] || echo "tests/fixtures/review/$set/"
  done
}

# review_milestone: the milestone of STATUS.md for a key. Its readers differ. A set's own sed or regular expression takes the first line that
# starts "**Milestone:** M<n>" (M1-T2's and M3-D2spike's run.sh, M4-T3b's index3b.py, M2-T6a's M2Goldens.java); the tools take the first
# **Milestone:**\s*M<n> anywhere in the file (Milestone.current); and the lines are cut at \n by some readers and at \r too by others
# (Files.readAllLines, Python's text mode, review_status). In a plain file (its first "**Milestone:**" starts a line and is followed by one
# space and M<n>, n without a leading zero; no \r and no NUL byte in the file) every reader takes that token and cuts the same lines: the
# number is printed. For any other file the number and the hash of the whole file are printed, so the key moves with every change to it.
review_milestone() {
  local f="${1:-.}/STATUS.md" n first
  [ -f "$f" ] || return 0
  n="$(LC_ALL=C sed -n 's/^\*\*Milestone:\*\* M\([0-9][0-9]*\).*/\1/p' "$f" | sed -n 1p)"
  first="$(LC_ALL=C grep -a -m 1 -F '**Milestone:**' "$f" | tr -d '\0')"
  if [[ "$first" == '**Milestone:** M'[1-9]* ]] && ! LC_ALL=C grep -aq $'\r' "$f" && LC_ALL=C tr -d '\0' < "$f" | cmp -s - "$f"; then printf '%s\n' "$n"
  else printf '%s (STATUS.md %s)\n' "$n" "$(sha256sum < "$f" | cut -d' ' -f1)"; fi
}

# review_status <key|copy> [dir]: what the tools read of STATUS.md besides the milestone (M2-T12; docs/fixture-format.md section 3.1): the entries of
# "## Waiting fixtures", and which of the tasks they name have a line "- <id> · ..." under "## Done this milestone". The line classes are the ones
# Waiting.java reads (a "- " line outside an HTML comment, in the section). `key` prints one line for each entry (path and ids, not the free text)
# and one for each task named, done or waiting, sorted: a Done line of a task no entry names changes nothing. `copy` prints the reduced STATUS.md
# of review_scratch: the milestone line, the section, and the Done lines of the named tasks.
review_status() {
  local f="${2:-.}/STATUS.md" files norm rc
  [ -f "$f" ] || return 0
  # the lines are the ones the tools read (Waiting.read: Files.readAllLines, where \n, \r\n and \r each end a line)
  norm="$(mktemp)" || return 1
  LC_ALL=C sed 's/\r$//' "$f" | LC_ALL=C tr '\r' '\n' > "$norm"
  files=("$norm"); [ "$1" = copy ] && files+=("$norm")
  awk -v mode="$1" '
    function classify(   inc) {
      kind = ""
      if ($0 ~ /^## /) { sect = $0; sub(/[ \t]+$/, "", sect); comment = 0; return }
      inc = comment
      if (comment) { if (index($0, "-->")) comment = 0 }
      else if ($0 ~ /^[ \t]*<!--/) { inc = 1; if (!index($0, "-->")) comment = 1 }
      if (inc || substr($0, 1, 2) != "- ") return
      if (sect == "## Waiting fixtures") kind = "entry"
      else if (sect == "## Done this milestone") kind = "done"
    }
    FNR == 1 { sect = ""; comment = 0; pass++ }
    pass == 1 {
      classify()
      if (kind == "entry") {
        n = split($0, b, "`"); m = split(b[3], c, " · ")
        if (n < 3 || m < 2) { if (mode == "key") print "entry? " $0 | "LC_ALL=C sort -u"; next }
        if (mode == "key") print "entry " b[2] " " c[2] | "LC_ALL=C sort -u"
        k = split(c[2], ids, ", ")
        for (i = 1; i <= k; i++) named[ids[i]] = 1
      } else if (kind == "done") {
        split($0, a, " ")
        if (a[3] == "·" && index($0, "- " a[2] " · ") == 1) doneid[a[2]] = 1
      }
      next
    }
    pass == 2 {
      classify()
      if ($0 ~ /^\*\*Milestone:\*\*/ && !ms) { ms = 1; print; next }
      if ($0 ~ /^## /) { if (sect == "## Waiting fixtures" || sect == "## Done this milestone") print; next }
      if (sect == "## Waiting fixtures") print
      else if (kind == "done") { split($0, a, " "); if (a[3] == "·" && index($0, "- " a[2] " · ") == 1 && a[2] in named) print }
    }
    END { if (mode == "key") for (id in named) print "task " id (id in doneid ? " done" : " waiting") | "LC_ALL=C sort -u" }
  ' "${files[@]}"; rc=$?
  /usr/bin/env -i /usr/bin/rm -f "$norm"; return "$rc"
}

# tree_paths: the paths of the checkout's files, from MEMO_FILES (a deleted file's too).
tree_paths() { printf '%s\n' "$MEMO_FILES" | awk '{ print ($1 == "gone") ? substr($0, 6) : substr($0, 67) }'; }

# tree_without <left-out>: the lines of MEMO_FILES but STATUS.md's and those of the left-out paths (one per line; a directory ends with /).
tree_without() {
  printf '%s\n' "$MEMO_FILES" | awk -v left="$1" '
    BEGIN { n = split(left, l, "\n") }
    { path = ($1 == "gone") ? substr($0, 6) : substr($0, 67)
      if (path == "STATUS.md") next
      for (i = 1; i <= n; i++) {
        if (l[i] == "") continue
        if (path == l[i] || index(path, l[i]) == 1 && substr(l[i], length(l[i])) == "/" || index(path, l[i] "/") == 1) next
      }
      print }'
}

# status_part: what a key keeps of STATUS.md: its milestone, and the entries of "Waiting fixtures" with the Done lines of the tasks they name.
status_part() { printf 'STATUS.md milestone: %s\nSTATUS.md waiting: %s' "$(review_milestone .)" "$(review_status key .)"; }

# review_tree_legacy <run.sh>: the former one-set-at-a-time key, retained for
# the byte-equality acceptance of the bulk calculation.
review_tree_legacy() {
  if reads_file "$1" > /dev/null; then reads_key "$1" 2> /dev/null || echo "invalid-reads"; return 0; fi
  local files; files="$(tree_without "$(review_left_out "$1")")"
  tree_hash "$files
$(status_part)" "$MEMO_VERSIONS"
}

# review_keys_prepare [run.sh...]: start the exact former per-set calculation
# gate_jobs at a time, then keep its outputs in the calling shell. Optional
# paths are for the equality self-test's planted sets.
declare -A REVIEW_KEYS=()
REVIEW_KEYS_READY=0
review_keys_reset() { REVIEW_KEYS=(); REVIEW_KEYS_READY=0; }
review_keys_prepare() {
  [ "$REVIEW_KEYS_READY" = 0 ] || return 0
  local -a runs=() pids=()
  if [ "$#" -gt 0 ]; then runs=("$@"); else mapfile -t runs < <(review_runs); fi
  [[ -n "$READS_TMP" ]] || READS_TMP="$(mktemp -d)"
  local out="$READS_TMP/review-keys" run p i jobs bad=0
  jobs="$(gate_jobs)"; [[ "$jobs" =~ ^[1-9][0-9]*$ ]] || jobs=1
  mkdir -p "$out"
  reads_prepare_all "${runs[@]}"
  for ((i = 0; i < ${#runs[@]}; i++)); do
    run="${runs[i]}"; ( review_tree_legacy "$run" > "$out/$i" ) & pids+=("$!")
    if [ "${#pids[@]}" -ge "$jobs" ]; then
      for p in "${pids[@]}"; do wait "$p" || bad=1; done
      pids=()
    fi
  done
  for p in "${pids[@]}"; do wait "$p" || bad=1; done
  [ "$bad" = 0 ] || return 1
  for ((i = 0; i < ${#runs[@]}; i++)); do REVIEW_KEYS["${runs[i]}"]="$(< "$out/$i")"; done
  REVIEW_KEYS_READY=1
}

# review_tree <run.sh>: the prepared parallel result in a tier; the exact old
# calculation for standalone callers and proofs.
review_tree() {
  if [ "$REVIEW_KEYS_READY" = 1 ] && [[ -n "${REVIEW_KEYS[$1]+_}" ]]; then printf '%s\n' "${REVIEW_KEYS[$1]}"
  else review_tree_legacy "$1"; fi
}

# The shared tree of the twelve tool steps that used the whole checkout before
# P4. It leaves out exactly REVIEW_LEFT_OUT, except that plan/coverage.toml is
# an input of the coverage step and stays. STATUS.md is represented by the same
# reduced part as an undeclared review set's key.
tool_left_out() {
  local p
  for p in "${REVIEW_LEFT_OUT[@]}"; do
    if [ "$p" = plan/ ]; then tree_paths | awk '$0 ~ /^plan\// && $0 != "plan/coverage.toml"'
    else printf '%s\n' "$p"; fi
  done
}
tool_tree() {
  local files; files="$(tree_without "$(tool_left_out)")"
  tree_hash "$files
$(status_part)" "$MEMO_VERSIONS"
}

# What the Gradle tests (`./gradlew test`, which t0 runs) can read (M2-budget3). Its memo key is the checkout's files without these paths and
# STATUS.md reduced to what review_tree keeps: a commit that touches no Java, no build file, no fixture and no other file a test reads
# (a note, the plan, the decisions, a run log, the agents' prompts, the scripts) has the key of the commit before it, and t0 reuses that
# pass instead of starting Gradle (30 to 60 s in a fresh container, when the tests are not in its build cache). The list names what is
# known not to be read; a file that is in none of these places is in the key, so a new kind of input errs towards running the tests.
# `make deep` proves the list (gradle_scratch): the tests run in a copy of the checkout without these paths, and pass. A change to this
# list that leaves out a path a test reads fails there. The review fixtures that a build file or a test names stay: they are read.
# licenses.md is read by :frontend:license:test; only these five unread promise texts leave the key.
GRADLE_LEFT_OUT=(docs/runs docs/reviews docs/notes docs/decisions.md
                 docs/promise/APPROVED.lock docs/promise/assumptions.md docs/promise/proof-templates.md docs/promise/same-behavior.md docs/promise/soundness.md
                 docs/testing.md docs/generator.md docs/naming.md
                 PLAN.md PLAN.rev1.md RUNBOOK.md CLAUDE.md AGENTS.md Makefile agents/ ops/ scripts/ .claude/ tests/fixtures/CATALOG.md)

# named_scripts: the files under scripts/ that the build reads, one per line: those that a Java source or a build file names, not in a comment
# (build-logic's VerifyClasses runs scripts/jar-complete.sh on every module's classes and jar: the build reads it, so the memo key of every Gradle step
# and of the install holds it, M3-T13d round 2), and, to a fixed point, the files of scripts/ that each of them names in its code (C2-T1h). A script
# reads another by sourcing it (`. "$here/scripts/proof-suite.sh"`: scripts/proof-models.sh, which SemTermTest runs) or by running it, and a test that runs
# the first needs the second in its copy and in its key. A line whose first non-blank character is `#` is a comment and names nothing; any other
# line names a file when it holds its path (`scripts/x.sh`, `$root/scripts/x.sh`) or its name after a `/` or alone (`$here/x.sh`), and names every file under a
# directory that it names as `scripts/<dir>`; a name in a string or a message counts too, because the key errs towards running the tests (the proof
# `--prove-t0-key` runs them in a copy without what the key leaves out, and fails where a file they read is not named). Only files of the checkout count.
named_scripts() {
  local cands seen queue f
  cands="$(tree_paths | grep '^scripts/')"
  [ -n "$cands" ] || return 0
  queue="$(grep -rhE 'scripts/[A-Za-z0-9_-]' --include='*.java' --include='*.kts' frontend generator mutation build-logic build.gradle.kts settings.gradle.kts 2>/dev/null \
    | grep -vE '^[[:space:]]*(//|\*|/\*)' | grep -oE 'scripts/[A-Za-z0-9_-][A-Za-z0-9._/-]*' | LC_ALL=C sort -u | scripts_naming "$cands")"
  seen=""
  while [ -n "$queue" ]; do
    seen="$(printf '%s\n%s\n' "$seen" "$queue" | grep -v '^$' | LC_ALL=C sort -u)"
    queue="$(while IFS= read -r f; do
               [ -f "$f" ] && grep -vE '^[[:space:]]*#' -- "$f" | grep -oE '[A-Za-z0-9_./-]+'
             done <<<"$queue" | LC_ALL=C sort -u | scripts_naming "$cands" | LC_ALL=C comm -23 - <(printf '%s\n' "$seen"))"
  done
  printf '%s\n' "$seen"
}

# scripts_naming <candidates>: the tokens on stdin (paths and names, one per line), and from them the candidates (the paths under scripts/, one per line) that
# they name, one per line, sorted: a token names a candidate when the token, or the part of it after any `/`, is the candidate's path or its path less `scripts/`;
# a token names every candidate under a directory when that part is `scripts/<dir>`. A trailing `.` or `/` of a token is dropped (a sentence's end).
scripts_naming() {
  awk -v cands="$1" '
    BEGIN {
      n = split(cands, c, "\n")
      for (i = 1; i <= n; i++) {
        p = c[i]; if (p == "") continue
        full[p] = p; b = p; sub(/^scripts\//, "", b); full[b] = p
        d = p
        while (sub(/\/[^\/]*$/, "", d) && d != "scripts" && d != "") dirs[d] = dirs[d] "\n" p
      }
    }
    {
      t = $0; sub(/[.\/]+$/, "", t)
      while (t != "") {
        if (t in full) hit[full[t]] = 1
        if (t in dirs) { m = split(dirs[t], k, "\n"); for (j = 1; j <= m; j++) if (k[j] != "") hit[k[j]] = 1 }
        i = index(t, "/"); if (i == 0) break
        t = substr(t, i + 1)
      }
    }
    END { for (p in hit) print p }' | LC_ALL=C sort -u
}

# keep_named <left-out lines>: the same list, but a directory that holds a file the build names is replaced by the paths of the tree under it, less that file.
keep_named() {
  local named line; named="$(named_scripts)"
  while IFS= read -r line; do
    if [ -n "$named" ] && [ "${line%/}" != "$line" ] && grep -q "^$line" <<<"$named"; then
      tree_paths | awk -v d="$line" -v n="$named" 'BEGIN { m = split(n, a, "\n"); for (i = 1; i <= m; i++) skip[a[i]] = 1 } index($0, d) == 1 && !($0 in skip) { print }'
    else
      printf '%s\n' "$line"
    fi
  done <<<"$1"
}

# gradle_left_out: the paths the key leaves out, one per line: GRADLE_LEFT_OUT, the plan's documents (plan/coverage.toml is read), and the
# directories of the review sets that no Java source or build file names (M1-T1a and M2-T1a are read by the lifter's build file).
gradle_left_out() { keep_named "$(_gradle_left_out)"; }
_gradle_left_out() {
  local set mentioned code
  printf '%s\n' "${GRADLE_LEFT_OUT[@]}"
  tree_paths | grep -E '^plan/[^/]*\.md$'
  # the lines of the Java sources and build files that name the directory of the review sets, but not the comments (a comment reads nothing)
  code="$(grep -rhE 'tests/fixtures/review' --include='*.java' --include='*.kts' frontend generator mutation build-logic build.gradle.kts settings.gradle.kts 2>/dev/null | grep -vE '^[[:space:]]*(//|\*|/\*)')"
  if grep -qE 'tests/fixtures/review([^/A-Za-z0-9._-]|$)' <<<"$code"; then return 0; fi
  mentioned="$(grep -oE 'tests/fixtures/review/[A-Za-z0-9._-]+' <<<"$code" | sort -u)"
  tree_paths | sed -n 's|^tests/fixtures/review/\([^/]*\)/.*|\1|p' | sort -u | while IFS= read -r set; do
    grep -qxF "tests/fixtures/review/$set" <<<"$mentioned" || echo "tests/fixtures/review/$set/"
  done
}

# gradle_tree: the hash that stands for the checkout in the memo key of the Gradle steps (memo_prepare must have run).
gradle_tree() {
  local files; files="$(tree_without "$(gradle_left_out)")"
  tree_hash "$files
$(printf '%s\n' "${GRADLE_LEFT_OUT[@]}")
$(sha256sum scripts/gradle-reads.init.gradle)
$(status_part)" "$MEMO_VERSIONS"
}

# gradle_reads_compare <listing> <left-out lines>: equality and containment in either direction, with no exception.
gradle_reads_compare() {
  awk -F '\t' '
    FILENAME == ARGV[1] {
      entry = $0; sub(/\/$/, "", entry)
      if (entry != "") entries[++n] = entry
      next
    }
    {
      for (i = 1; i <= n; i++) {
        entry = entries[i]
        if ($3 == entry || index($3, entry "/") == 1 || index(entry, $3 "/") == 1 || $3 == ".") {
          printf "%s\t%s\t%s\t%s\n", $1, $2, $3, entry > "/dev/stderr"
          bad = 1
        }
      }
    }
    END { exit bad }
  ' <(printf '%s\n' "$2") - <<<"$1"
}

check_gradle_reads() {
  local output listing
  # Observe the full model, including the task whose execution the gate excludes.
  output="$(env -u ACHATES_INSTALL_READY_ROOT ./gradlew -q --dry-run --no-configuration-cache --init-script scripts/gradle-reads.init.gradle build :frontend:cli:installDist)" || return 1
  listing="$(sed -n 's/^ACHATES_GRADLE_READ\t//p' <<<"$output")"
  [ -n "$listing" ] || { echo 'gradle reads: empty listing' >&2; return 1; }
  MEMO_FILES="$(tree_files "$PWD")"
  gradle_reads_compare "$listing" "$(gradle_left_out)" || return 1
  printf '%s\n' "$listing"
}

# check_test_outcomes [<tasks> <outcomes>]: the gate's Gradle build ran every Test task of its graph (M7-rerun; scripts/gradle-gate.init.gradle writes both files, under
# build/gate/): <tasks> lists the Test tasks of the graph (non-empty, one path a line), <outcomes> has one row `<path> TAB <outcome>` for each, exactly once, and every
# outcome is EXECUTED or NO-SOURCE. Anything else fails with the offending rows (a task that restored from a cache or was up to date, a skipped or failed one,
# one with no row, a row or a path twice, a row outside the list). A pass prints the outcome of each task and the count.
check_test_outcomes() {
  local tasks="${1:-build/gate/test-tasks.txt}" outcomes="${2:-build/gate/test-outcomes.tsv}"
  [ -s "$tasks" ] || { echo "test outcomes: $tasks is missing or lists no Test task" >&2; return 1; }
  [ -f "$outcomes" ] || { echo "test outcomes: $outcomes is missing" >&2; return 1; }
  awk -F '\t' '
    FILENAME == ARGV[1] {
      if ($0 == "") next
      if ($0 in listed) { printf "test outcomes: %s is listed twice\n", $0 > "/dev/stderr"; bad = 1; next }
      listed[$0] = 1; n++; next
    }
    {
      if (NF != 2) { printf "test outcomes: not a row of path and outcome: %s\n", $0 > "/dev/stderr"; bad = 1; next }
      if (!($1 in listed)) { printf "test outcomes: %s is not a Test task of the graph (%s)\n", $1, $2 > "/dev/stderr"; bad = 1; next }
      if ($1 in seen) { printf "test outcomes: %s has two rows (%s, %s)\n", $1, seen[$1], $2 > "/dev/stderr"; bad = 1; next }
      seen[$1] = $2
      if ($2 == "EXECUTED") e++
      else if ($2 == "NO-SOURCE") s++
      else { printf "test outcomes: %s is %s, not EXECUTED or NO-SOURCE\n", $1, $2 > "/dev/stderr"; bad = 1 }
    }
    END {
      for (p in listed) if (!(p in seen)) { printf "test outcomes: %s has no outcome\n", p > "/dev/stderr"; bad = 1 }
      if (bad) exit 1
      for (p in seen) printf "%s\t%s\n", p, seen[p] | "LC_ALL=C sort"
      close("LC_ALL=C sort")
      printf "%d Test tasks: %d executed, %d no-source\n", n, e, s
    }
  ' "$tasks" "$outcomes"
}

review_begin() {
  local kind="$1" run
  install_prepare
  review_keys_prepare || { FAILED=1; add_row "review fixture keys" "FAILED" "-" "-"; return 1; }
  [ "$kind" != timed ] || probe_stop     # the timed set runs alone: the sampler does not (see "the probe")
  local cmd msg
  while IFS= read -r run; do
    [ "$(review_kind "$run")" = "$kind" ] || continue
    cmd=(bash "$run" .)
    reads_prepare "$run"
    # a declaration that is wrong fails the set's step with the reason (never memoized: it fails)
    if ! msg="$(reads_parse "$run" 2>&1 > /dev/null)"; then cmd=(bash -c 'printf "%s\n" "$0" >&2; exit 1' "$msg"); fi
    if [[ "$(reads_parse "$run" 2>/dev/null)" == *'cli loaded'* ]]; then
      if ! reads_install_prepare; then
        cmd=(bash -c 'echo "reads: cannot prepare the install inventory" >&2; exit 1')
      else
        mkdir -p "$READS_TMP/sets"
        local selected_tree="$READS_TMP/sets/$(review_set "$run").tree"
        printf '%s\n' "$MEMO_FILES" | tree_pick "$(reads_sels "$run")" > "$selected_tree"
        printf '%s\n' "$MEMO_VERSIONS" > "$READS_TMP/versions"
        cmd=(bash scripts/review-loaded-run.sh "$run" "$READS_INSTALL_INDEX" "$READS_TMP" "$BG_DIR/probe.log" "$([[ "$kind" == timed ]] && echo 1 || echo 0)" "$selected_tree" "$PROBE_LOG" "$CG_DIR" "$INSTALL_KEY")
        case "$kind" in
          timed) BG_ALWAYS=1 BG_PROBE_AFTER=1 BG_CPU_CAP_MS=runs bg_begin "$(review_name "$run")" "${cmd[@]}" ;;
          gradle) BG_ALWAYS=1 BG_CPU_CAP_MS=runs q_add "$(review_name "$run")" "gradle build" "${cmd[@]}" ;;
          *) BG_ALWAYS=1 BG_CPU_CAP_MS=runs q_add "$(review_name "$run")" - "${cmd[@]}" ;;
        esac
        continue
      fi
    fi
    case "$kind" in
      timed) BG_PROBE_AFTER=1 BG_CPU_CAP_MS="$REVIEW_CPU_CAP_MS" BG_TREE="$(review_tree "$run")" bg_begin "$(review_name "$run")" "${cmd[@]}" ;;
      gradle) BG_CPU_CAP_MS="$REVIEW_CPU_CAP_MS" BG_TREE="$(review_tree "$run")" q_add "$(review_name "$run")" "gradle build" "${cmd[@]}" ;;
      *) BG_CPU_CAP_MS="$REVIEW_CPU_CAP_MS" BG_TREE="$(review_tree "$run")" q_add "$(review_name "$run")" - "${cmd[@]}" ;;
    esac
  done < <(review_runs | sort -r)
}
review_end() {   # review_end <kind>...: wait for the sets of these kinds, in the order of their names, and report them
  local run
  while IFS= read -r run; do
    [[ " $* " == *" $(review_kind "$run") "* ]] && bg_end "$(review_name "$run")"
  done < <(review_runs)
  return 0
}

# scratch_make <left-out>: a copy of the checkout without the left-out paths (one per line), for the deep tier's proofs of the keys. Prints the
# directory. The copy has the files git lists, with their times (bin/achates reads them to see whether the CLI is stale), and the build
# outputs by hard link (the build/ of a Gradle module by copy: Gradle rewrites it in place), in a repository of its own (git init, nothing added). STATUS.md is reduced to its milestone line, the entries of
# "Waiting fixtures" and the Done lines of the tasks they name: a check that reads more of it fails there.
scratch_make() {
  local scratch p
  mkdir -p .achates-cache && scratch="$(mktemp -d "$PWD/.achates-cache/review-scratch.XXXXXX")" || return 1   # on the checkout's file system: hard links
  git ls-files -z -co --exclude-standard | while IFS= read -r -d '' f; do [ -f "$f" ] && printf '%s\0' "$f"; done | xargs -0 -r cp -a --parents -t "$scratch"
  git ls-files -z -o -i --exclude-standard --directory | while IFS= read -r -d '' d; do
    case "$d" in
      .gradle-user/|.gradle/|.achates-cache/) ;;
      # a Gradle module's build/ is copied, not linked: Gradle writes its classes and jars in place, and a hard link would carry the write into the checkout (M3-T13d)
      */build/) [ -e "$d" ] && cp -a --parents "$d" "$scratch/" ;;
      *) [ -e "$d" ] && cp -al --parents "$d" "$scratch/" ;;
    esac
  done
  while IFS= read -r p; do [ -z "$p" ] || rm -rf "${scratch:?}/$p"; done <<<"$1"
  git init -q "$scratch"   # a set that asks git for the top of the checkout (M0-T4's check.sh) finds the copy
  review_status copy . > "$scratch/STATUS.md"
  echo "$scratch"
}
# scratch_drop <dir>: remove a copy; a daemon of the copy's own Gradle home writes there when it ends, so it is stopped first.
scratch_drop() {
  [ ! -d "$1/.gradle-user" ] || ( cd "$1" && ./gradlew --stop > /dev/null 2>&1 )
  rm -rf "$1"
}

# review_scratch <run.sh>: the deep tier's proof of the keys of the review sets. Runs the set once in a copy of the checkout from which
# the paths its key leaves out are removed (scratch_make): a set that reads one of them fails there.
review_scratch() {
  local run="$1" scratch rc
  scratch="$(scratch_make "$(review_left_out "$run")")" || return 1
  ( cd "$scratch" && bash "$run" . ); rc=$?
  scratch_drop "$scratch"
  return "$rc"
}

# The twelve commands under tool_tree, in dependency order. The gate schedules
# them separately; the deep proof runs this exact group once in the reduced
# copy so a command that reads a left-out record path fails there.
tool_group_run() {
  bash scripts/sem-sentences.sh &&
  bin/achates mutate --self-test &&
  bash scripts/deep-verdict.sh --self-test &&
  env JOBS=3 bash scripts/build-generated.sh &&
  bin/achates fixtures golden &&
  bin/achates conformance --ops all --profile quick &&
  bash scripts/determinism.sh &&
  bin/achates near-miss --seed 1 --count 11 --out build/near-miss-quick &&
  bin/achates diff --method all --profile quick &&
  bin/achates evidence --all &&
  bin/achates coverage &&
  bin/achates licenses check
}
tool_scratch() {
  local scratch rc
  memo_prepare
  scratch="$(scratch_make "$(tool_left_out)")" || return 1
  ( cd "$scratch" && tool_group_run ); rc=$?
  scratch_drop "$scratch"
  return "$rc"
}

# install_scratch: the deep tier's proof of the key of the CLI install (install_left_out): the CLI is built in a copy that has the key's inputs and no
# build output, without the build cache, and its jars hold the same entries (names and CRCs) as the installed ones.
install_scratch() {
  local scratch rc=0
  scratch="$(scratch_make "$(install_left_out)")" || return 1
  rm -rf "$scratch"/frontend/*/build "$scratch"/generator/build "$scratch"/mutation/build "$scratch"/build-logic/build "$scratch/build" "$scratch/.gradle"
  ( cd "$scratch" && ./gradlew -q --no-build-cache :frontend:cli:installDist ) || rc=1
  if [ "$rc" = 0 ]; then
    entries() { ( cd "$1/$install_dir" && for j in lib/*.jar; do echo "$j"; unzip -v "$j" | awk '$7 ~ /^[0-9a-f]{8}$/ { print $7, $8 }' | sort; done; sha256sum bin/achates bin/achates.bat ); }
    diff <(entries .) <(entries "$scratch") > /dev/null || { echo "the CLI built from the key's inputs alone differs from the installed one:" >&2; diff <(entries .) <(entries "$scratch") | head -20 >&2; rc=1; }
  fi
  scratch_drop "$scratch"
  return "$rc"
}

# gradle_failed_tests <root> <since>: the tests that failed in <root>, read from the reports Gradle wrote there at or after the epoch second <since> (the
# copy's older reports are the checkout's, and say nothing of this run): per failing test its report's module path, class and name, then the first lines
# of its failure (the message, then the stack), cut to a width. A report of a deleted copy is gone with it (C2-T1g), so this prints before the copy is
# dropped. At most 20 failing tests of 12 lines each are shown; the count of the rest is.
gradle_failed_tests() {
  local root="$1" since="$2" f
  local -a reports=()
  while IFS= read -r f; do
    grep -qE '<(failure|error)[ >/]' "$f" && reports+=("$f")
  done < <(find "$root" -path '*/build/test-results/*/TEST-*.xml' -newermt "@$since" 2> /dev/null | sort)
  if [ "${#reports[@]}" = 0 ]; then
    echo "gradle: no report of this run holds a failing test (a build or configuration error, or a test JVM that ended before its report): the log above is all there is"
    return 0
  fi
  awk -v root="$root/" '
    function dec(s) { gsub(/&lt;/, "<", s); gsub(/&gt;/, ">", s); gsub(/&quot;/, "\"", s); gsub(/&apos;/, "\047", s); gsub(/&#10;/, " | ", s); gsub(/&#13;/, "", s); gsub(/&#9;/, " ", s); gsub(/&amp;/, "\\&", s); return s }
    FNR == 1 { sys = 0; infail = 0 }
    /<system-(out|err)>/ { if ($0 !~ /<\/system-(out|err)>/) sys = 1; next }
    sys { if ($0 ~ /<\/system-(out|err)>/) sys = 0; next }
    infail == 0 && /<testcase / {
      name = ""; cls = ""
      if (match($0, / name="[^"]*"/)) name = substr($0, RSTART + 7, RLENGTH - 8)
      if (match($0, / classname="[^"]*"/)) cls = substr($0, RSTART + 12, RLENGTH - 13)
    }
    infail == 0 && /<(failure|error)[ >\/]/ {
      infail = 1; k = 0; total++
      mod = FILENAME; sub("^" root, "", mod); sub("/build/test-results/.*$", "", mod)
      if (total <= 20) printf "gradle: FAILED %s %s > %s\n", mod, dec(cls), dec(name)
    }
    infail == 1 {
      if (total <= 20 && k < 12) print "gradle:   " substr(dec($0), 1, 400)
      k++
      if ($0 ~ /<\/(failure|error)>/ || $0 ~ /<(failure|error)[^>]*\/>/) infail = 0
    }
    END { if (total > 20) printf "gradle: and %d more failing tests (their reports are in the copy, which is dropped)\n", total - 20; printf "gradle: %d failing test(s) in %d report(s)\n", total, nr }
  ' nr="${#reports[@]}" "${reports[@]}"
}

# gradle_scratch: the deep tier's proof of the key of t0's Gradle step (gradle_left_out): the tests run again, without the build cache and
# so for real, in a copy without the paths the key leaves out. When they fail, the failing tests' names and failure lines are printed before the
# copy is dropped (gradle_failed_tests).
gradle_scratch() {
  local scratch rc since
  memo_prepare
  scratch="$(scratch_make "$(gradle_left_out)")" || return 1
  since=$(( $(date +%s) - 1 ))
  ( cd "$scratch" && ./gradlew -q --no-build-cache cleanTest test ); rc=$?
  [ "$rc" = 0 ] || gradle_failed_tests "$scratch" "$since"
  scratch_drop "$scratch"
  return "$rc"
}

# gradle_race_rounds <scratch> <rounds> <lock|nolock>: <rounds> times, two `compileJava --rerun-tasks` of frontend/lift started at the same time in the copy,
# storing into a build cache of its own (<scratch>/race-cache). Prints "<failed builds> <bad entries>": the builds that failed, and the cache entries that hold
# classes of lift or ir with some missing (scripts/jar-complete.sh, against the sources). With "nolock" the second build is told that it holds the lock already.
gradle_race_rounds() {
  local s="$1" n="$2" mode="$3" i failed=0 bad=0 e x src cache="$1/race-cache" lockenv=()
  [ "$mode" = nolock ] && lockenv=(ACHATES_GRADLE_LOCKED=1)
  rm -rf "${cache:?}"; mkdir -p "$cache"
  for i in $(seq 1 "$n"); do
    ( cd "$s" && env "${lockenv[@]}" ACHATES_GRADLE_BUILD_CACHE="$cache" ./gradlew -q :frontend:lift:compileJava --rerun-tasks --no-configuration-cache > "$s/race.a" 2>&1 ) &
    sleep "0.$((RANDOM % 9))$((RANDOM % 9))"
    ( cd "$s" && env "${lockenv[@]}" ACHATES_GRADLE_BUILD_CACHE="$cache" ./gradlew -q :frontend:lift:compileJava --rerun-tasks --no-configuration-cache > "$s/race.b" 2>&1 ) &
    wait
    grep -q 'error:\|FAILURE' "$s/race.a" "$s/race.b" && failed=$((failed + 1))
  done
  for e in "$cache"/[0-9a-f]*; do
    [ -f "$e" ] || continue
    x="$s/race-entry"; rm -rf "$x"; mkdir -p "$x"
    tar -xzf "$e" -C "$x" 2> /dev/null || { bad=$((bad + 1)); continue; }
    src=""
    case "$(find "$x/tree-destinationDirectory" -name '*.class' 2> /dev/null | head -1)" in
      */achates/lift/*) src="$s/frontend/lift/src/main/java" ;;
      */achates/ir/*)   src="$s/frontend/ir/src/main/java" ;;
    esac
    [ -z "$src" ] || bash scripts/jar-complete.sh "$x/tree-destinationDirectory" "$src" > /dev/null 2>&1 || bad=$((bad + 1))
  done
  echo "$failed $bad"
}

# prove_gradle_lock: the deep tier's proof that one Gradle build at a time per checkout keeps incomplete outputs out of the build cache
# (docs/notes/build-cache-incident.md). In a copy of the checkout, 8 rounds of two builds started together, with the lock as ./gradlew takes it: no build fails and
# no entry of the build cache lacks a class. Then the same without the lock, which is only reported: the race is by chance, and a round that is lucky proves nothing.
prove_gradle_lock() {
  local s r1 r0 rc=0
  s="$(scratch_make "")" || return 1
  r1="$(gradle_race_rounds "$s" 8 lock)"
  echo "gradle lock: with the lock, 8 rounds of two builds together: ${r1% *} round(s) with a failed build, ${r1#* } cache entr(ies) with classes missing"
  [ "$r1" = "0 0" ] || { echo "gradle lock: FAILED: a build failed or an incomplete output was stored although the builds took turns"; rc=1; }
  if [ "$rc" = 0 ]; then
    r0="$(gradle_race_rounds "$s" 8 nolock)"
    echo "gradle lock: without it (for comparison, not judged): ${r0% *} round(s) with a failed build, ${r0#* } cache entr(ies) with classes missing"
  fi
  scratch_drop "$s"
  return "$rc"
}

# prove_reads [set...]: the proof of the declarations (scripts/review-reads.sh), per set, alone: the named sets (a name is the directory's, as in tests/fixtures/review/<name>), else every set that has a declaration.
prove_reads() {
  local run set bad=0 n=0 want=" $* "
  READS_CACHE_ACTIVE=1; reads_index
  for run in $(review_runs); do
    set="$(review_set "$run")"
    [ "$#" = 0 ] || [[ "$want" == *" $set "* ]] || continue
    if ! reads_file "$run" > /dev/null; then [ "$#" = 0 ] || { echo "reads: $set has no declaration"; bad=1; }; continue; fi
    reads_prepare "$run"
    n=$((n + 1)); echo "== reads: $set"
    if reads_prove "$run"; then echo "reads: $set: passes with only what it declares"; else echo "reads: $set: FAILED with only what it declares"; bad=1; fi
    if grep -qx 'cli loaded' < <(reads_parse "$run"); then
      reads_install_prepare && reads_loaded_compare "$run" || bad=1
    fi
  done
  [ "$n" -gt 0 ] || [ "$bad" != 0 ] || echo "reads: no set has a declaration"
  return "$bad"
}

# review_deep_sets: the four review-set families. Non-timed sets share the
# deep tier's existing pool, always run and have no cap. A timed set stays a
# foreground step after the pool, alone, exactly as it was before P5.
review_deep_sets() {
  local run
  memo_prepare
  install_prepare
  reads_prepare_all $(review_runs)
  for run in $(reads_declared_sets); do
    if grep -qx 'cli loaded' < <(reads_parse "$run"); then
      reads_install_prepare || { FAILED=1; add_row "review loaded install inventory" "FAILED" "-" "-"; return 1; }
      break
    fi
  done

  # tier_gate used this queue earlier in a whole deep. Reuse its BG_MAX but
  # declare a new queue; its completed slots have distinct names and remain
  # available to the tier's final accounting.
  Q_N=0
  for run in $(review_runs); do
    [ "$(review_kind "$run")" != timed ] || continue
    if reads_file "$run" > /dev/null; then BG_ALWAYS=1 q_add "review fixtures with only the declared reads: $(review_set "$run")" - reads_prove "$run"
    else BG_ALWAYS=1 q_add "review fixtures without left-out paths: $(review_set "$run")" - review_scratch "$run"; fi
  done
  for run in $(reads_declared_sets); do
    [ "$(review_kind "$run")" != timed ] || continue
    if grep -qx 'cli loaded' < <(reads_parse "$run"); then
      BG_ALWAYS=1 q_add "review cut/whole equality: $(review_set "$run")" - reads_loaded_compare "$run"
    fi
  done
  for run in $(review_runs); do
    [ "$(review_kind "$run")" != timed ] || continue
    grep -q -- '--deep' "$run" || continue
    BG_ALWAYS=1 q_add "review fixtures --deep: $(review_set "$run")" - bash "$run" --deep .
  done
  Q_FINISH_STARTED=1 q_run

  # Preserve the old row order while reporting the pool.
  for run in $(review_runs); do
    [ "$(review_kind "$run")" != timed ] || continue
    if reads_file "$run" > /dev/null; then bg_end "review fixtures with only the declared reads: $(review_set "$run")"
    else bg_end "review fixtures without left-out paths: $(review_set "$run")"; fi
  done
  for run in $(reads_declared_sets); do
    [ "$(review_kind "$run")" != timed ] || continue
    grep -qx 'cli loaded' < <(reads_parse "$run") && bg_end "review cut/whole equality: $(review_set "$run")"
  done
  for run in $(review_runs); do
    [ "$(review_kind "$run")" != timed ] || continue
    grep -q -- '--deep' "$run" && bg_end "review fixtures --deep: $(review_set "$run")"
  done

  # The timed sets are still steps, alone, after every pooled process ended.
  for run in $(review_runs); do
    [ "$(review_kind "$run")" = timed ] || continue
    if reads_file "$run" > /dev/null; then step "review fixtures with only the declared reads: $(review_set "$run")" reads_prove "$run"
    else step "review fixtures without left-out paths: $(review_set "$run")" review_scratch "$run"; fi
  done
  for run in $(reads_declared_sets); do
    [ "$(review_kind "$run")" = timed ] || continue
    if grep -qx 'cli loaded' < <(reads_parse "$run"); then step "review cut/whole equality: $(review_set "$run")" reads_loaded_compare "$run"; fi
  done
  for run in $(review_runs); do
    [ "$(review_kind "$run")" = timed ] || continue
    grep -q -- '--deep' "$run" || continue
    step "review fixtures --deep: $(review_set "$run")" bash "$run" --deep .
  done
}

# review_deep: prove each key, then run each review-set family.
review_deep() {
  step "CLI install from its inputs alone" install_scratch
  step "gradle tests without the paths t0's key leaves out" gradle_scratch
  step "gradle lock: two builds together store no incomplete output" prove_gradle_lock
  step "deep verdict: planted worker failures" bash scripts/prove-deep-verdict.sh
  step "keys: kept results against fresh runs, per planted change" prove_keys
  step "tool steps without the record paths their key leaves out" tool_scratch
  review_deep_sets
}

# roles_tree: what `make check-roles` reads. It reads commits (main..HEAD: their trailers, authors and changed paths, and the STATUS.md of each), the table of paths and
# the script, nothing of the working tree, so its key is the two commits and those two files (ROLE_PATHS_FILE, which ops/merge sets, by path and content).
roles_tree() {
  memo_key "make check-roles" "$(git rev-parse -q --verify HEAD)" "$(git rev-parse -q --verify main)" "${ROLE_PATHS_FILE:-agents/paths.toml}" \
    "$(cat "${ROLE_PATHS_FILE:-agents/paths.toml}" 2>/dev/null)" "$(sha256sum < scripts/check-role-paths.sh)" "$(sha256sum < Makefile)"
}

# proofs_tree: what the `proofs` step reads (M8-T4, M8-T5k, M8-T5m, M8-T5o, M8-T5p, M12-T7c, M12-T9: `make proofs`, which runs the eleven checks of scripts/proofs.sh): the key is a function of
# every byte Lake reads for the suite AS THE WALK FINDS IT, git consulted for nothing (decision "M8-T5b", round 8, items 74 and 78; the second opinion's F2). Round 7's key
# read git's listing (`tree_files`: tracked and untracked files that are not ignored) and appended the kind of each entry under the two libraries; an ignored regular
# file under `lean/ProofRegression/` (a `.gitignore` in it names `Hidden.lean`, a file of the pushed branch that no listing shows) is built by Lake and moved no key, and a
# pass stayed stored under the tree it was found on. Three parts, then the install key and the tool versions:
#   1. the listing of `lean/` but `lean/.lake`: `find -P lean -path lean/.lake -prune -o -printf '%y %p %l\n'`, sorted in the C locale (every entry, whatever its kind: the
#      kind, the path and the link target; `-P` never follows a link, and nothing of a target is read);
#   2. the bytes of every regular file of that listing (`sha256sum`, by path order), ignored or not, tracked or not;
#   3. each path outside `lean/` that the step reads (PROOFS_PATHS: the scripts, the doc, the Makefile) by `sha256sum` when it is a regular file, by `absent <path>` when
#      it has no entry and by `kind <y> <path>` otherwise (a link, a directory), and the IR and manifest goldens that the model files name (scripts/proof-models.sh --named).
# `lean/.lake` is out because it is Lake's output, never the checkout's content (scripts/lake.sh refuses a tracked entry under it before Lake starts), and because the
# step's own run writes it: a key that read it would not be the key of the tree the step ran on. `MEMO_FILES` is not read. A tree the definition refuses has a key like any
# other and no pass is stored under it: `make proofs` fails at its `suite=` line (scripts/proofs.sh), and a pass is stored only by a run that passed. Needs the install key,
# which the tier computes before its queue. A path that is gone changes the key (its entry leaves the listing).
PROOFS_PATHS=(scripts/lake.sh scripts/proof-suite.sh scripts/scan_sources.lean scripts/check_statements.lean scripts/audit-axioms.sh scripts/check-proof-statements.sh scripts/proof-models.sh scripts/proofs.sh scripts/tv-check.sh
              docs/promise/proof-templates.md Makefile)
proofs_tree() {
  local named listing bytes outside stale p y
  named="$(bash scripts/proof-models.sh --named 2> /dev/null)"
  listing="$(find -P lean -path lean/.lake -prune -o -printf '%y %p %l\n' | LC_ALL=C sort)" || return 1
  bytes="$(find -P lean -path lean/.lake -prune -o -type f -print0 | LC_ALL=C sort -z | xargs -0 -r sha256sum)" || return 1
  outside="$(for p in "${PROOFS_PATHS[@]}" $named; do
               y="$(find -P "$p" -maxdepth 0 -printf '%y' 2> /dev/null)"
               case "$y" in f) sha256sum -- "$p" ;; "") echo "absent $p" ;; *) echo "kind $y $p" ;; esac
             done)" || return 1
  # Product bytes are Lake's output, but a product whose source is gone is an input hazard that step 0 refuses; its path must invalidate a stored pass.
  stale="$(bash -c '. scripts/proof-suite.sh; stale_products "$PWD"')" || return 1
  tree_hash "$listing
$bytes
$outside
$stale
$(install_key)" "$MEMO_VERSIONS"
}

# E3 reads jrt and the installed Kotlin jar. Hash their bytes, including under unchanged labels.
jdk_closure_tree() {
  local jdk_home="${JAVA_HOME:-}"
  if [ -z "$jdk_home" ]; then jdk_home="$(dirname "$(dirname "$(readlink -f "$(command -v java)")")")"; fi
  local image_hash kotlin_hash
  image_hash="$(sha256sum "$jdk_home/lib/modules")" || return 1
  local kotlin_jars=( "${1:-frontend/cli/build/install/achates/lib}"/kotlin-stdlib-*.jar )
  [ "${#kotlin_jars[@]}" = 1 ] && [ -f "${kotlin_jars[0]}" ] || return 1
  kotlin_hash="$(sha256sum "${kotlin_jars[0]}")" || return 1
  memo_key "$MEMO_TREE" "jdk-closure image+kotlin" "${image_hash%% *}" "${kotlin_hash%% *}"
}

tier_gate() {
  local solo_cmd
  # The first two steps (as tier_t0's; tier_deep runs this tier): the check of the build's configuration and the census, before any build, copy or Gradle start.
  step "lake preflight (scripts/lake.sh --check)" bash scripts/lake.sh --check
  step "lake callers (scripts/lake.sh --census)" bash scripts/lake.sh --census
  # M5-T7d has not landed: refresh this checkout's outputs even on a memo hit.
  bg_begin_always "lake build AchatesExec AchatesProof conformance" "${lake_all[@]}"
  install_step
  local fresh=0; [ "${GATE_FRESH:-0}" != 1 ] || fresh=1
  local tool_key; tool_key="$(tool_tree)"
  # The Gradle build (the tests) is the longest chain of the gate when its cache has no results (a fresh worktree whose tests nobody has
  # run at this version: minutes, and the five sets that run Gradle wait for it), and it needs only the installed CLI: it starts here, beside
  # the fixture steps and the Lake build, not after them. (M2-budget4; before, it started after the timed set, 245 s into a loaded cold gate.)
  # It is not a memo step (M7-rerun): the gate runs every Gradle test each time, so a commit that changes a note or the plan starts Gradle too.
  # (Spelled as bg_begin_always spells it: M6-S1-f4's route stand-in records the environment of a `bg_begin "gradle build"` call.)
  BG_ALWAYS=1 bg_begin "gradle build" "${gradle_build[@]}"
  NO_INSTALL=1 NO_GOLDEN=1 fixture_steps
  # The rule of PLAN §9.3 against plan/coverage.toml (docs/testing.md section 9). It reads only the build that fixture_steps
  # just wrote (build/fixtures), the fixture headers and the table, and writes nothing, so it runs beside the rest (a memo step).
  BG_ALWAYS=$fresh BG_TREE="$tool_key" bg_begin "coverage rule (achates coverage)" bin/achates coverage
  # The licenses of the public fixtures (M4-T8a; docs/licenses.md): every tests/fixtures/public/<set>/<OrigClass>/ holds a license file that the matcher decides
  # and a SOURCE.md that names the same licenses, which are on the allowlist of docs/promise/licenses.md. It reads only that directory (a memo step), and is a pass
  # with a note where there is none yet.
  BG_ALWAYS=$fresh BG_TREE="$tool_key" bg_begin "licenses of the public fixtures (achates licenses check)" bin/achates licenses check
  step "no forbidden keyword in AchatesExec, AchatesProof, ProofRegression" bash scripts/exec-keywords.sh
  # M12-T6a: a text-only reading of the IR-spec tables and the semantics' docstring citations.
  if [ "$fresh" = 1 ]; then step "semantics sentence citations" bash scripts/sem-sentences.sh
  else STEP_TREE="$tool_key" memo_step "semantics sentence citations" bash scripts/sem-sentences.sh; fi
  # The mutant runner's checks that need no build (the catalog schema, the verdict on a rewrite, the report); the rewrites themselves are tested by Gradle.
  BG_ALWAYS=$fresh BG_TREE="$tool_key" bg_begin "mutation runner self-test" bin/achates mutate --self-test
  if [ "$fresh" = 1 ]; then step "deep verdict judge self-test" bash scripts/deep-verdict.sh --self-test
  else STEP_TREE="$tool_key" memo_step "deep verdict judge self-test" bash scripts/deep-verdict.sh --self-test; fi
  step "make check-promise" make --no-print-directory check-promise
  bg_end "lake build AchatesExec AchatesProof conformance"
  bg_end "mutation runner self-test"
  [ -n "$(review_runs)" ] || add_row "review fixtures" "none present" "-" "-"
  BG_MAX="$(gate_jobs)"
  # The rest is a queue (q_add, q_run): the longest steps start first, a step with an input to wait for as soon as it exists. A step that
  # only reads the tree is a memo step, skipped when it passed on the same tree and tools; `make deep` runs the three that check by running
  # again (the determinism check, conformance and the differential run) every time (GATE_FRESH).
  # The packages of the fixtures, checked (imports, forbidden words) and built by lake, each memoized by its own content and lean/'s
  # (scripts/build-generated.sh); no warning allowed. The differential run follows it.
  BG_ALWAYS=$fresh BG_TREE="$tool_key" q_add "build of generated code" - env JOBS=3 bash scripts/build-generated.sh
  BG_TREE="$(memo_key "$(install_key)" "$(keys_proof_text)")" \
    q_add "keys: the proof's reading of the reports" "build of generated code" bash scripts/gate.sh --check-keys-reading
  BG_ALWAYS=$fresh BG_TREE="$tool_key" q_add "golden IR and Lean of the fixtures" - bin/achates fixtures golden
  local closure_key
  closure_key="$(jdk_closure_tree)" || { step "JDK/Kotlin model closure (49 roots)" bash -c 'exit 2'; return; }
  BG_TREE="$closure_key" q_add "JDK/Kotlin model closure (49 roots)" - bin/achates jdk-closure --check
  BG_TREE="$(roles_tree)" q_add "make check-roles" - make --no-print-directory check-roles
  # M8-T4: the proof regression suite after the Lake step above (which built AchatesProof): `make proofs`. M8-T5k (decision "M8-T5b", round 5, item 43): it is the
  # whole of check 6 and the one entry point that builds the suite: the model products are checked, then the source refusal scans every hand-written source before
  # any suite build (generated model Tv is omitted only after that byte check); then ProofRegression, the validation check over each model, the axiom audit and the statement check against
  # docs/promise/proof-templates.md. So the step is `make proofs` and nothing else. A tree whose key (proofs_tree) has a pass pays nothing.
  BG_TREE="$(proofs_tree)" q_add "proofs" - make --no-print-directory proofs
  review_begin plain
  # The harness memoizes its own results too (D8): the JVM's outcomes and each comparison, in $ACHATES_CACHE/conformance. It also
  # round-trips tests/values/achates-value-0.1.ndjson through the Lean bridge (`--ops all` includes the vectors).
  BG_ALWAYS=$fresh BG_TREE="$tool_key" q_add "conformance --profile quick" - bin/achates conformance --ops all --profile quick
  BG_ALWAYS=$fresh BG_TREE="$tool_key" q_add "determinism check (extract, lean twice, cmp)" - bash scripts/determinism.sh
  # M4-T5b: accepted controls and one-rule near misses, all three compilers, exact codes; extract/check only, no Lean.
  BG_ALWAYS=$fresh BG_TREE="$tool_key" q_add "near-miss quick (11 programs, all compilers)" - bin/achates near-miss --seed 1 --count 11 --out build/near-miss-quick
  review_begin gradle
  # The model against the JVM on the same inputs: every judged ACCEPT method of the fixtures, and the generated seed set
  # (seed 1, 50 programs). Memoized per method (D8), so a second run reads results. The JVM side runs under the heap-shape monitor (M3-T5).
  BG_ALWAYS=$fresh BG_TREE="$tool_key" q_add "diff --profile quick, fixtures + generated" "build of generated code" bin/achates diff --method all --profile quick
  # The evidence of every active fixture (docs/fixture-format.md section 6; M3-T6): the verdict and reasons of each judged part against the manifest, the witnesses under the monitor,
  # and the differential's result for each accepted method, which it reads under the diff's own key, so it follows that step and never runs a second differential.
  BG_ALWAYS=$fresh BG_TREE="$tool_key" q_add "evidence --all" "diff --profile quick, fixtures + generated" bin/achates evidence --all
  q_run
  bg_end "gradle build"
  bg_end "golden IR and Lean of the fixtures"
  bg_end "JDK/Kotlin model closure (49 roots)"
  bg_end "make check-roles"
  bg_end "proofs"
  review_end plain gradle
  bg_end "build of generated code"
  bg_end "keys: the proof's reading of the reports"
  bg_end "conformance --profile quick"
  bg_end "determinism check (extract, lean twice, cmp)"
  bg_end "near-miss quick (11 programs, all compilers)"
  bg_end "diff --profile quick, fixtures + generated"
  bg_end "evidence --all"
  bg_end "coverage rule (achates coverage)"
  bg_end "licenses of the public fixtures (achates licenses check)"
  # The tests that start a child JVM and wait a fixed time for it run here, after the pool and alone, as the timed sets below do: the pool has ended, the probe's sampler
  # is stopped, and the step runs one module at a time (C2-T1f; solo_classes, above gradle_build). Not a memo step: the gate runs every Gradle test each time.
  probe_stop
  if solo_cmd="$(solo_command)"; then step "gradle child-JVM tests, alone (solo)" bash -c '. scripts/gradle-env.sh && achates_gradle_locked_run "$PWD" bash -c "$0"' "$solo_cmd"
  elif [ "$FAILED" = 0 ]; then add_row "gradle child-JVM tests, alone (solo)" "none present" "-" "-"; fi
  # A set that judges wall-clock time runs alone, so last, when nothing else of the gate is running (it ran first, before the pool, until M2-budget4:
  # that put its 25 s and the whole prefix before the Gradle build).
  review_begin timed
  review_end timed
}

# AFFECTED=1 make deep (PLAN §10.4): the deep tests of the Gradle modules, the conformance operations and the methods that `achates affected`
# lists for the change since AFFECTED_SINCE (default main). The gate itself is memoized and runs whole. A revision that is not there runs the whole tier.
deep_modules() {
  local mods args=() m
  mods="$(bin/achates affected --since "$1" --list modules)" || return 1
  if [ -z "$mods" ]; then echo "no Gradle module is affected since $1"; return 0; fi
  for m in $mods; do args+=("$m"); done
  bash scripts/deep-verdict.sh "${args[@]}"
}

deep_all_modules() {
  local file mods=()
  # settings.gradle.kts includes precisely these modules, including modules without deep test sources.
  while IFS= read -r file; do
    [ -f "$file" ] || continue
    mods+=(":${file%/build.gradle.kts}")
  done < <(shopt -s nullglob dotglob; printf '%s\n' frontend/*/build.gradle.kts generator/build.gradle.kts mutation/build.gradle.kts | sort)
  local m args=()
  for m in "${mods[@]}"; do args+=("${m//\//:}"); done
  bash scripts/deep-verdict.sh "${args[@]}"
}

deep_generated_affected() { bin/achates affected --since "$1" --list units | grep -q '^gen/'; }

# The TV build is a deep-only memo step. Its exact key is computed by the same selector as the run:
# compiled fixture package trees, goldens/manifests, both Lean libraries and the generator/audit scripts.
deep_tv() {
  local -a args=()
  [ $# = 0 ] || args=(--affected-since "$1")
  local key
  key="$(bash scripts/tv-build.sh --key "${args[@]}")" || { step "translation validation of fixture packages" bash -c 'exit 2'; return; }
  STEP_TREE="$key" memo_step "translation validation of fixture packages" bash scripts/tv-build.sh "${args[@]}"
}

tier_deep() {
  case "${DEEP_GENERATOR:-}" in
    ''|later) ;;
    *) echo "DEEP_GENERATOR: expected unset, empty or later" >&2; return 2 ;;
  esac
  case "${DEEP_GENERATED_TV:-}" in
    ''|later) ;;
    *) echo "DEEP_GENERATED_TV: expected unset, empty or later" >&2; return 2 ;;
  esac
  local since="${AFFECTED_SINCE:-main}" mode=whole
  if [ "${AFFECTED:-}" = 1 ]; then
    if bin/achates affected --since "$since" --list files > /dev/null 2>&1; then mode=affected
    else echo "AFFECTED=1: 'achates affected --since $since' fails (no such revision?), so this runs the whole deep tier."; fi
  fi
  if [ "$mode" = whole ]; then
    case "${DEEP_MUTATION:-}" in
      ''|later) ;;
      *) echo "DEEP_MUTATION: expected unset, empty or later" >&2; return 2 ;;
    esac
  fi
  GATE_FRESH=1 tier_gate
  if [ "$mode" = affected ]; then
    local generated_row=0
    echo "AFFECTED=1: deep checks limited to what changed since $since."
    deep_tv "$since"
    step "gradle deepTest (affected since $since)" deep_modules "$since"
    step "conformance --profile deep --affected" bin/achates conformance --ops all --affected --since "$since" --profile deep
    step "diff --profile deep --affected" bin/achates diff --method all --affected --since "$since" --profile deep
    memo_step "sem-diff --profile deep, fixtures" bin/achates diff --sem --profile deep
    if [ "${DEEP_GENERATOR:-}" = later ]; then
      skip "generator at scale (9999 programs, fresh seed)" LATER
    elif deep_generated_affected "$since"; then
      step "generator at scale (9999 programs, fresh seed)" bash scripts/gen-step.sh
      generated_row=1
    else
      skip "generator at scale (nothing generated affected)" AFFECTED
    fi
    skip "review fixtures, left-out paths and --deep" AFFECTED
    step "near-miss suite (50 programs, fresh seed)" bin/achates near-miss --seed "$(date -u +%s)" --count 50 --out build/near-miss-deep
    if [ "${DEEP_GENERATOR:-}" = later ]; then
      skip "generated programs: sem-diff (the generator step's programs)" LATER
      skip "generated programs: tv (the generator step's programs)" LATER
    elif [ "$generated_row" = 1 ]; then
      step "generated programs: sem-diff (the generator step's programs)" bash scripts/generated-tv-sem.sh sem-diff
      if [ "${DEEP_GENERATED_TV:-}" = later ]; then
        skip "generated programs: tv (the generator step's programs)" LATER
      else
        step "generated programs: tv (the generator step's programs)" bash scripts/generated-tv-sem.sh tv
      fi
    else
      skip "generated programs: sem-diff (the generator step's programs)" AFFECTED
      skip "generated programs: tv (the generator step's programs)" AFFECTED
    fi
    skip "mutation analysis" AFFECTED
    skip "real-world corpora" M7
    skip "proof regression (make proofs)" M8
    return
  fi
  deep_tv
  review_deep
  step "gradle deepTest (tag deep)" deep_all_modules
  step "conformance --profile deep" bin/achates conformance --ops all --profile deep
  # The same differential at the deep profile, then the generator at scale: 9999 programs (the most `achates gen` writes) from a
  # fresh seed each day, with the quick profile and the package size from scripts/gen-step.sh. The step prints the seed for replay.
  # scripts/gen-step.sh runs it under nice and ionice (M4-T11c), and can be stopped and resumed on its own (docs/testing.md section 7).
  step "diff --profile deep, fixtures + generated" bin/achates diff --method all --profile deep
  memo_step "sem-diff --profile deep, fixtures" bin/achates diff --sem --profile deep
  if [ "${DEEP_GENERATOR:-}" = later ]; then
    skip "generator at scale (9999 programs, fresh seed)" LATER
  else
    step "generator at scale (9999 programs, fresh seed)" bash scripts/gen-step.sh
  fi
  step "near-miss suite (50 programs, fresh seed)" bin/achates near-miss --seed "$(date -u +%s)" --count 50 --out build/near-miss-deep
  if [ "${DEEP_GENERATOR:-}" = later ]; then
    skip "generated programs: sem-diff (the generator step's programs)" LATER
    skip "generated programs: tv (the generator step's programs)" LATER
  else
    step "generated programs: sem-diff (the generator step's programs)" bash scripts/generated-tv-sem.sh sem-diff
    if [ "${DEEP_GENERATED_TV:-}" = later ]; then
      skip "generated programs: tv (the generator step's programs)" LATER
    else
      step "generated programs: tv (the generator step's programs)" bash scripts/generated-tv-sem.sh tv
    fi
  fi
  if [ "${DEEP_MUTATION:-}" = later ]; then
    skip "mutation analysis" LATER
  else
    step "mutation analysis" bin/achates mutate --targets all --tier deep --jobs 2 --report build/mutation-deep.md
  fi
  skip "real-world corpora" M7
  skip "proof regression (make proofs)" M8
}

# ---- the proof of the keys of the differential, conformance and the build (M3-T13d; code from M3-T13a) -------------------
# `make deep` and `gate.sh --prove-keys`. Results are kept under keys that hold what they read: the differential's the classes, the unit's whole generated package, the
# whole runtime (frontend/verify RuntimeKey) and the code of the comparison; conformance's the case, the runtime and the whole runner; a package's build the package's files,
# the runtime and the files of the fixpoint check. The keys are right when a result that was kept is the result a fresh run gives. In a scratch copy of the checkout (no
# build output shared with it) the differential, conformance and the build of generated code run on the unchanged tree, with a store each; then, for each planted change,
# in the same copy: (1) the selection: a run that reads the store of the unchanged tree and runs what has no result; (2) a fresh run of the same tree with an empty store.
# It fails when a result the selection kept differs from the fresh one. A plant also has to show: one that alters a result must alter one in the fresh run (else it
# proves nothing), and the selection must have run all, some or none of the results where the change reaches all, some or none. Expected here: a plant in the runtime
# (a definition changed, added, a command, an instance: whatever the text) keeps no result that reads the runtime; a fixture's source keeps every result outside its
# package; the comparison's code reruns every differential result; the conformance runner reruns every conformance result and no differential one. The fixtures are a
# few, in two directories (two packages per compiler), that cover the operations the plants touch.
# Hash this whole proof block, including this extraction function, rather than a hand-maintained callee list.
# A helper added anywhere in the block is included even if its name does not start with keys_.
keys_proof_text() {
  sed -n '/^# ---- the proof of the keys /,/^# ---- self-test /p' "${1:-scripts/gate.sh}"
}
KEYS_FIXTURES=(tests/fixtures/java/spec/Arith.java tests/fixtures/java/spec/CallChain.java tests/fixtures/java/pitfall/PitShiftMaskInt.java
               tests/fixtures/java/pitfall/PitSubOverflowInt.java)
KEYS_PRIM=lean/AchatesExec/Java/Prim.lean
KEYS_N=0

# keys_rows <stdout file> <diff|conf|build>: closed reading of the report, with distinct names.
# Rows are "<name>\t<all result columns except the named wall times>\t<kept|run>".
keys_rows() {
  local diff_columns='result|rows|mismatch|timeouts|not run|stop fail|jvm ms|model ms|method (unit)'
  local conf_columns='operation|result|rows|mismatch|timeouts|not run|stop fail|jvm ms|model ms'
  local wall_columns='jvm ms|model ms'
  awk -v report="$1" -v kind="$2" -v dc="$diff_columns" -v cc="$conf_columns" -v wc="$wall_columns" '
    function refuse(line, why) { printf "keys reading: %s: %s: [%s]\n", report, why, line > "/dev/stderr"; bad=1 }
    function row(name, result, kept) {
      if (name in names) refuse($0, "duplicate name " name)
      names[name]=1; rows++; cached += kept
      printf "%s\t%s\t%s\n", name, result, kept ? "kept" : "run"
    }
    BEGIN {
      if (kind != "diff" && kind != "conf" && kind != "build") { refuse(kind, "unknown report kind"); exit 1 }
      nc=split(kind == "diff" ? dc : cc, col, "|")
      for (i=1; i<=nc; i++) header=header (i>1 ? " " : "") col[i]
      split(wc, wall, "|"); omit[wall[1]]=1; omit[wall[2]]=1
      number="[0-9]+"; nums=number
      for (i=2; i<=7; i++) nums=nums " +" number
      status="(pass|fail|error|not-modeled)"
    }
    {
      line=$0; gsub(/ +/, " ", line); sub(/^ /, "", line); sub(/ $/, "", line)
      if (kind == "build") {
        if ($0 !~ /^(hit|built|failed) [^[:space:]]+$/) { refuse($0, "unexpected build line"); next }
        n=split($2, path, "/")
        if (n<4) { refuse($0, "package path has fewer than four components"); next }
        name=path[n-3] "/" path[n-2] "/" path[n-1] "/" path[n]
        row(name, $1 == "failed" ? "failed" : "pass", $1 == "hit"); next
      }
      # The only non-table stdout forms are the title before the header and the
      # detailed timeout/batch totals after the table totals. Account for all lines.
      if ((kind == "diff" && $0 ~ /^diff, profile [A-Za-z0-9_-]+$/) ||
          (kind == "conf" && $0 ~ /^conformance, profile [A-Za-z0-9_-]+$/)) {
        titles++; if (titles != 1 || headers || totals) refuse($0, "unexpected title line")
        next
      }
      if (line == header) {
        headers++; if (headers != 1 || totals) refuse($0, "header must occur exactly once")
        table=1; next
      }
      if (line ~ /^(result|operation|methods) /) { refuse($0, "unexpected header"); next }
      if ((kind == "diff" && line ~ /^[0-9]+ method\(s\) in [0-9]+ unit\(s\): [0-9]+ pass, [0-9]+ fail, [0-9]+ not modeled, [0-9]+ error\(s\); [0-9]+ row\(s\), [0-9]+ mismatch\(es\); [0-9]+ memoized$/) ||
          (kind == "conf" && line ~ /^[0-9]+ operation\(s\) run, [0-9]+ failed$/)) {
        totals++; if (!table || totals != 1) refuse($0, "unexpected totals line")
        count=$1; memo=$(NF-1); table=0; next
      }
      if (!table) {
        if ((kind == "diff" && $0 ~ /^[0-9]+ JVM timeout\(s\), [0-9]+ model timeout\(s\), [0-9]+ crash\(es\); [0-9]+ model row\(s\) not run; [0-9]+ failure\(s\) stopped batches$/) ||
            (kind == "conf" && $0 ~ /^[0-9]+ JVM timeout\(s\), [0-9]+ model timeout\(s\), [0-9]+ crash\(es\); [0-9]+ JVM row\(s\) not run, [0-9]+ model row\(s\) not run; [0-9]+ JVM failure\(s\), [0-9]+ model failure\(s\) stopped batches$/)) {
          details++; if (totals != 1 || details != 1) refuse($0, "unexpected detailed totals line")
        } else refuse($0, "unexpected line outside table")
        next
      }
      # Normalize the header alone; a name belongs to the row, including its blanks.
      line=$0; sub(/^ +/, "", line); sub(/ +$/, "", line)
      kept=sub(/ \(memoized\)$/, "", line)
      if (kind == "diff") {
        if (line !~ ("^" status " +" nums " +.+ \\([^()]+\\)$")) { refuse($0, "unexpected differential row"); next }
        name=line; for (i=1; i<nc; i++) sub(/^[^ ]+ +/, "", name)
      } else {
        if (line !~ ("^[A-Za-z0-9_-]+ +" status " +" nums "$")) { refuse($0, "unexpected conformance row"); next }
        name=$1
      }
      result=""
      for (i=1; i<=nc; i++) {
        if (col[i] == "method (unit)" || col[i] == "operation" || (col[i] in omit)) continue
        result=result (result != "" ? " " : "") $i
      }
      row(name, result, kept)
    }
    END {
      if (kind != "build") {
        if (headers != 1) refuse("headers=" headers+0, "expected exactly one named header")
        if (totals != 1) refuse("totals=" totals+0, "expected exactly one totals line")
        if (rows != count) refuse("read=" rows+0 ", total=" count+0, "row count differs")
        if (kind == "diff" && cached != memo) refuse("kept=" cached+0 ", memoized=" memo+0, "kept count differs")
      }
      exit bad ? 1 : 0
    }
  ' "$1"
}
# keys_stale <what> <selection rows> <fresh rows>: print the counts; fail when a result the selection kept is not the fresh one.
keys_stale() {
  awk -F'\t' -v what="$1" '
    FILENAME == ARGV[1] { fresh[$1] = $2
      if ($3 == "kept") { print "NAMES: " what ": " $1 ": fresh run kept a result"; missing++ }
      next }
    { total++; selected[$1]=1
      if (!($1 in fresh)) { print "NAMES: " what ": " $1 ": selection only"; missing++ }
      if ($3 != "kept") { run++; next }
      kept++
      if (!($1 in fresh)) { print "STALE: " $1 ": kept, and absent from the fresh run"; bad++ }
      else if (fresh[$1] != $2) { print "STALE: " $1 ": kept [" $2 "], fresh [" fresh[$1] "]"; bad++ } }
    END {
      for (name in fresh) if (!(name in selected)) { print "NAMES: " what ": " name ": fresh only"; missing++ }
      printf "  %s: %d result(s), %d kept from the store, %d run; %d kept result(s) differ from the fresh run\n", what, total, kept, run, bad
      exit (bad || missing) ? 1 : 0
    }
  ' "$3" "$2"
}
# keys_changed <rows a> <rows b>: the number of names whose result differs between the two runs.
keys_changed() {
  awk -F'\t' '
    FILENAME == ARGV[1] { a[$1] = $2; next }
    { b[$1]=1; if (!($1 in a)) { print "NAMES: base/fresh: " $1 ": fresh only" > "/dev/stderr"; bad=1 }
      else if (a[$1] != $2) n++ }
    END { for (name in a) if (!(name in b)) { print "NAMES: base/fresh: " name ": base only" > "/dev/stderr"; bad=1 }
      print n+0; exit bad }
  ' "$1" "$2"
}
# keys_count <rows> <kept|run>: the number of rows of that kind.
keys_count() { awk -F'\t' -v k="$2" '$3 == k { n++ } END { print n + 0 }' "$1"; }

# Every listed method must have a row, and none of its rows may be kept.
keys_affected() {
  awk -F'\t' '
    FILENAME == ARGV[1] { want[$0]=1; next }
    { id=$1; sub(/ \([^()]*\)$/, "", id)
      if (id in want) { matched[id]=1; if ($3 == "kept") { kept++; print "STALE (achates affected lists it and its key did not move): " $1 } } }
    END { for (id in want) { listed++; if (id in matched) count++
            else { print "NAMES: affected: " id ": no row of the selection"; missing++ } }
      printf "  affected: %d method(s) listed for the change; %d named rows of the selection; %d of those rows kept a result\n", listed, count, kept
      exit (missing || kept) ? 1 : 0 }
  ' "$1" "$2"
}

# The unplanted, smallest proof: two independent empty stores and one full memo read.
keys_reading() (
  local k tag what bad=0 store rc
  mkdir -p .achates-cache
  k="$(mktemp -d "$PWD/.achates-cache/keys-reading.XXXXXX")" || return 1
  trap 'rm -rf "${k:?}"' EXIT
  for tag in base sel fresh; do
    store="$k/a"; [ "$tag" != fresh ] || store="$k/b"
    mkdir -p "$store"
    for what in diff conf; do
      if [ "$what" = diff ]; then
        ACHATES_CACHE="$store" bin/achates diff --method all --profile smoke --generated 0 --jobs 2 tests/fixtures/java/spec/Arith.java > "$k/$tag.$what.txt" 2> "$k/$tag.$what.err"; rc=$?
      else
        ACHATES_CACHE="$store" bin/achates conformance --ops iadd --profile smoke > "$k/$tag.$what.txt" 2> "$k/$tag.$what.err"; rc=$?
      fi
      if [ "$rc" != 0 ]; then echo "keys reading: $tag.$what: command failed ($rc)"; tail -n 8 "$k/$tag.$what.err"; return 1; fi
      keys_rows "$k/$tag.$what.txt" "$what" > "$k/$tag.$what" || return 1
      echo "keys reading: $tag.$what: $(wc -l < "$k/$tag.$what") result(s), $(keys_count "$k/$tag.$what" kept) kept"
      if [ "$tag" = sel ]; then keys_expect "$what" none "$k/$tag.$what" || bad=1
      else keys_expect "$what" all "$k/$tag.$what" || bad=1; fi
    done
  done
  for what in diff conf; do keys_stale "$what" "$k/sel.$what" "$k/fresh.$what" || bad=1; done
  [ "$bad" != 0 ] || echo "keys reading: all ok"
  return "$bad"
)

# keys_runs <scratch> <tag> <diff store> <conformance store> <build store>: the three runs, rows into <scratch>/keys/<tag>.{diff,conf,build}.
keys_runs() {
  local s="$1" tag="$2" d="$3" c="$4" b="$5" k="$1/keys"
  ( cd "$s" && ACHATES_CACHE="$d" bin/achates diff --method all --profile smoke --generated 0 --jobs 2 "${KEYS_FIXTURES[@]}" > "$k/$tag.diff.txt" 2> "$k/$tag.diff.err" ) || tail -n 8 "$k/$tag.diff.err" >&2
  ( cd "$s" && ACHATES_CACHE="$c" bin/achates conformance --ops all --profile smoke > "$k/$tag.conf.txt" 2> "$k/$tag.conf.err" ) || tail -n 8 "$k/$tag.conf.err" >&2
  rm -f "${k:?}/$tag.build" "${k:?}/$tag.build.raw"
  # a directory of packages of its own for every run: the manifest that Lake writes into a package is in the package's key, so a directory that was built
  # in once has other keys than a new one (the base run's)
  KEYS_N=$((KEYS_N + 1))
  ( cd "$s" && ACHATES_CACHE="$b" BUILD_REPORT="$k/$tag.build.raw" BUILD_GENERATED_PATHS="${KEYS_FIXTURES[*]}" JOBS=2 bash scripts/build-generated.sh "$k/pk-$KEYS_N" > "$k/$tag.build.txt" 2> "$k/$tag.build.err" ) || tail -n 8 "$k/$tag.build.err" >&2
  [ "${6:-}" = skip ] || keys_rows "$k/$tag.diff.txt" diff > "$k/$tag.diff" || return 1
  [ "${7:-}" = skip ] || keys_rows "$k/$tag.conf.txt" conf > "$k/$tag.conf" || return 1
  [ "${8:-}" = skip ] || keys_rows "$k/$tag.build.raw" build > "$k/$tag.build" || return 1
}

# keys_expect <what> <expectation> <selection rows>: the selection runs all ("all"), some but not all ("some") or none ("none") of the results.
keys_expect() {
  local total n kept
  total="$(wc -l < "$3")"; n="$(keys_count "$3" run)"; kept="$(keys_count "$3" kept)"
  [ "$total" -gt 0 ] || { echo "  $1: no result rows: the proof is empty"; return 1; }
  case "$2" in
    all)  [ "$kept" = 0 ] || { echo "  $1: expected the selection to run every result, $kept of $total were kept"; return 1; } ;;
    some) { [ "$n" -gt 0 ] && [ "$kept" -gt 0 ]; } || { echo "  $1: expected the selection to run some results and keep some ($n run, $kept kept)"; return 1; } ;;
    none) [ "$n" = 0 ] || { echo "  $1: expected the selection to run nothing, $n of $total ran"; return 1; } ;;
  esac
}

# keys_plant <scratch> <label> <diff expects> <conformance expects> <build expects> <alters>: the plant is applied (the caller's); runs 1 and 2 above and the
# comparisons. An expectation is "all", "some", "none" (see keys_expect), "skip" or "-" (not checked); for the build also "broken" (the fresh run must have a
# package that does not build). <alters> lists "diff", "conf" or both when the plant changes a result of that run against the unchanged tree ("no": none).
keys_plant() {
  local s="$1" label="$2" ed="$3" ec="$4" eb="$5" alters="$6" k="$1/keys" bad=0 n what e
  echo "== plant: $label"
  rm -rf "${k:?}/store-sel-diff" "${k:?}/store-sel-conf" "${k:?}/store-sel-build" "${k:?}/store-fresh-diff" "${k:?}/store-fresh-conf" "${k:?}/store-fresh-build"
  cp -a "$k/store-base-diff" "$k/store-sel-diff"; cp -a "$k/store-base-conf" "$k/store-sel-conf"; cp -a "$k/store-base-build" "$k/store-sel-build"
  mkdir -p "$k/store-fresh-diff" "$k/store-fresh-conf" "$k/store-fresh-build"
  keys_runs "$s" sel "$k/store-sel-diff" "$k/store-sel-conf" "$k/store-sel-build" "$ed" "$ec" "$eb" || return 1
  keys_runs "$s" fresh "$k/store-fresh-diff" "$k/store-fresh-conf" "$k/store-fresh-build" "$ed" "$ec" "$eb" || return 1
  for what in diff conf; do
    e="$ed"; [ "$what" = conf ] && e="$ec"
    [ "$e" != skip ] || continue
    [ -s "$k/fresh.$what" ] || { echo "  $what: the fresh run gave no result row:"; tail -n 5 "$k/fresh.$what.txt"; bad=1; continue; }
    keys_stale "$what" "$k/sel.$what" "$k/fresh.$what" || bad=1
    keys_expect "$what" "$e" "$k/sel.$what" || bad=1
    if [[ " $alters " == *" $what "* ]]; then
      n="$(keys_changed "$k/base.$what" "$k/fresh.$what")" || bad=1
      [ "$n" -gt 0 ] || { echo "  $what: the plant altered no result of the fresh run: it proves nothing"; bad=1; }
    fi
  done
  # `achates affected` and the keys cannot disagree in the unsafe direction (decision "M3-T13a split", item 5): the selection lists a method only when a key of its result
  # has moved. The keys here are at least as coarse (the whole runtime, the whole package of a unit), so every listed method must have run in the selection run.
  if [ "$ed" != skip ]; then
    ( cd "$s" && bin/achates affected --since HEAD --list methods --generated 0 "${KEYS_FIXTURES[@]}" 2> "$k/listed.err" | sort -u ) > "$k/listed.txt" || { tail -n 8 "$k/listed.err" >&2; return 1; }
    keys_affected "$k/listed.txt" "$k/sel.diff" || bad=1
  fi
  # the build: a package that the selection run left alone (hit) must not fail in the fresh run
  if [ "$eb" != skip ]; then
    if [ -s "$k/fresh.build" ]; then
      local hits failed stale built
      keys_stale build "$k/sel.build" "$k/fresh.build" || bad=1
      hits="$(awk -F'\t' '$3 == "kept" { print $1 }' "$k/sel.build" | sort -u)"
      built="$(awk -F'\t' '$3 == "run" && $2 == "pass" { print $1 }' "$k/sel.build" | sort -u)"
      failed="$(awk -F'\t' '$2 == "failed" { print $1 }' "$k/fresh.build" | sort -u)"
      stale="$(comm -12 <(printf '%s\n' "$hits") <(printf '%s\n' "$failed") | grep -v '^$' || true)"
      echo "  build: $(grep -c . "$k/fresh.build") package(s); the selection kept $(printf '%s\n' "$hits" | grep -c .) and built $(printf '%s\n' "$built" | grep -c .); $(printf '%s\n' "$failed" | grep -c .) failed in the fresh run; $(printf '%s\n' "$stale" | grep -c .) kept result(s) differ from the fresh run"
      [ -z "$stale" ] || { echo "STALE (build): $stale"; bad=1; }
      case "$eb" in
        broken) [ -n "$failed" ] || { echo "  build: the plant broke no package of the fresh run: it proves nothing"; bad=1; }
                [ -n "$hits" ] || { echo "  build: the selection kept no package: the plant reaches them all, and the proof is empty"; bad=1; } ;;
        all)  [ -z "$hits" ] || { echo "  build: expected every package to be built again"; bad=1; } ;;
        some) { [ -n "$hits" ] && [ -n "$built" ]; } || { echo "  build: expected some packages to be built again and some kept"; bad=1; } ;;
        none) [ -z "$built" ] || { echo "  build: expected no package to be built again"; bad=1; } ;;
      esac
    else echo "  build: the fresh run gave no report:"; tail -n 5 "$k/fresh.build.txt"; bad=1; fi
  fi
  return "$bad"
}

# keys_replace <scratch> <file under it> <from> <to>: replace a text of one line, by a new file (the files of the copy may be hard links of the checkout's).
keys_replace() {
  local f="$1/$2"
  grep -qF -- "$3" "$f" || { echo "the plant: '$3' is not in $2: update scripts/gate.sh" >&2; return 1; }
  sed "s|$(printf '%s' "$3" | sed 's/[][\.*^$|]/\\&/g')|$(printf '%s' "$4" | sed 's/[&|]/\\&/g')|" "$f" > "$f.planted" && mv "$f.planted" "$f"
}

prove_keys() {
  local s k bad=0 prim="$KEYS_PRIM" res="lean/AchatesExec/Java/Result.lean" ev="lean/AchatesExec/Sem/Eval.lean"
  s="$(scratch_make "")" || return 1
  k="$s/keys"; mkdir -p "$k"
  # a commit of the unchanged tree, for `achates affected --since HEAD` (the copy has a repository of its own, with nothing added)
  ( cd "$s" && git add -A > /dev/null 2>&1 && git -c user.name=keys -c user.email=keys@keys.invalid commit -qm base ) || { echo "keys: no commit in the copy"; scratch_drop "$s"; return 1; }
  # nothing the runs write may be a hard link of the checkout's: Lake and the fixture build write into these
  rm -rf "${s:?}/lean/.lake" "${s:?}/build/fixtures" "${s:?}/build/fixtures-lean" "${s:?}/build/gen"
  cp -a lean/.lake "$s/lean/.lake" && cp -a build/fixtures "$s/build/fixtures" || { scratch_drop "$s"; return 1; }
  echo "keys: scratch copy $s"
  mkdir -p "$k/store-base-diff" "$k/store-base-conf" "$k/store-base-build"
  keys_runs "$s" base "$k/store-base-diff" "$k/store-base-conf" "$k/store-base-build" || { scratch_drop "$s"; return 1; }
  if ! { [ -s "$k/base.diff" ] && [ -s "$k/base.conf" ] && [ -s "$k/base.build" ]; }; then
    echo "the runs of the unchanged tree gave no result:"; tail -n 8 "$k/base.diff.txt" "$k/base.conf.txt" "$k/base.build.txt"; scratch_drop "$s"; return 1
  fi
  echo "keys: the unchanged tree: $(wc -l < "$k/base.diff") method(s), $(wc -l < "$k/base.conf") operation(s), $(grep -c . "$k/base.build") package(s)"
  if grep -qE $'\t(fail|error)' "$k/base.diff" "$k/base.conf" || grep -q $'\tfailed\t' "$k/base.build"; then
    echo "the unchanged tree does not pass:"; grep -hE $'\t(fail|error)' "$k/base.diff" "$k/base.conf"; scratch_drop "$s"; return 1
  fi
  # lake_lib [targets]: build the runtime (and the conformance runner) in the copy after a plant; says so when it does not build, and prints Lake's last
  # lines (C2-T1g: its output was discarded, and a plant that no longer built was a line with no cause)
  lake_lib() {
    bash scripts/lake.sh --root "$s" build ${*:-AchatesExec conformance} > "$k/lake.txt" 2>&1 \
      || { echo "the plant does not build in lean/ (lake build ${*:-AchatesExec conformance}); Lake's last lines:"; tail -n 20 "$k/lake.txt" | cut -c1-400; return 1; }
  }
  cp "$s/$prim" "$k/Prim.orig"; cp "$s/lean/AchatesExec.lean" "$k/AchatesExec.orig"; cp "$s/lean/Conformance/Main.lean" "$k/Main.orig"; cp "$s/$res" "$k/Result.orig"; cp "$s/$ev" "$k/Eval.orig"
  restore() { cp "$k/Prim.orig" "$s/$prim"; cp "$k/AchatesExec.orig" "$s/lean/AchatesExec.lean"; cp "$k/Main.orig" "$s/lean/Conformance/Main.lean"; cp "$k/Result.orig" "$s/$res"; cp "$k/Eval.orig" "$s/$ev"; rm -f "$s/lean/AchatesExec/Planted.lean"; }
  # every plant in the runtime keeps no result that reads it, whatever the change is: a definition the methods use, one nothing here uses, one added, a command, an instance
  keys_replace "$s" "$prim" "def iadd (a b : JInt) : JInt := a + b" "def iadd (a b : JInt) : JInt := a - b" && lake_lib \
    && keys_plant "$s" "Java.iadd changed (used by methods; results change)" all all all "diff conf" || { scratch_drop "$s"; return 1; }
  restore
  keys_replace "$s" "$prim" "def lxor (a b : JLong) : JLong := a ^^^ b" "def lxor (a b : JLong) : JLong := a &&& b" && lake_lib \
    && keys_plant "$s" "Java.lxor changed (no method here uses it, and the keys do not ask)" all all all conf || { scratch_drop "$s"; return 1; }
  restore
  printf 'import AchatesExec.Java.Prim\nnamespace Planted\ndef iadd (a b : JInt) : JInt := a + b\nend Planted\n' > "$s/lean/AchatesExec/Planted.lean"
  sed 's/^import AchatesExec.Bridge.Serve$/&\nimport AchatesExec.Planted/' "$s/lean/AchatesExec.lean" > "$s/lean/AchatesExec.lean.planted" && mv "$s/lean/AchatesExec.lean.planted" "$s/lean/AchatesExec.lean"
  lake_lib && keys_plant "$s" "Planted.iadd added (no result changes, and every key moves)" all all all no || { scratch_drop "$s"; return 1; }
  restore
  # a command that is no definition, in a module that the others import (a set_option), and an instance, which Lean applies without a name
  sed 's/^import AchatesExec.Java.Exn$/&\nset_option linter.unusedVariables false/' "$s/$res" > "$s/$res.planted" && mv "$s/$res.planted" "$s/$res"
  lake_lib && keys_plant "$s" "a set_option in Java/Result.lean (every module imports it)" all all all no || { scratch_drop "$s"; return 1; }
  restore
  { cat "$k/Result.orig"; printf '\ninstance plantedInhabited : Inhabited Nat := ⟨7⟩\n'; } > "$s/$res.planted" && mv "$s/$res.planted" "$s/$res"
  lake_lib && keys_plant "$s" "an instance added to Java/Result.lean" all all all no || { scratch_drop "$s"; return 1; }
  restore
  # the conformance runner: the line of one operation (the whole runner is in every conformance key; the methods do not read it, no package either)
  keys_replace "$s" lean/Conformance/Main.lean '⟨"isub", [.int, .int], binI fun a b => okInt (Java.isub a b)⟩' '⟨"isub", [.int, .int], binI fun a b => okInt (Java.iadd a b)⟩' && lake_lib \
    && keys_plant "$s" "the line of isub in the conformance runner" none all none conf || { scratch_drop "$s"; return 1; }
  restore
  # a definition renamed: the packages that use it do not build, and no package keeps a pass (a pack that does not build makes its methods errors in the
  # differential; the build step reports it, so only the packages are compared). The runtime's own use of the name (the `imul` case of Sem/Eval.lean, which
  # the first form of this plant, of 2026-10-03, predates: the runtime then no longer built, C2-T1g) is renamed with it, so that the runtime builds and only
  # what is outside it (the packages, the conformance runner) uses a name that is no longer there: the same change, no other.
  keys_replace "$s" "$prim" "def imul (a b : JInt) : JInt := a * b" "def imulX (a b : JInt) : JInt := a * b" \
    && keys_replace "$s" "$ev" '"imul", .int a, .int b => some (.int (Java.imul a b))' '"imul", .int a, .int b => some (.int (Java.imulX a b))' && lake_lib AchatesExec \
    && keys_plant "$s" "Java.imul renamed (the packages that use it do not build)" skip skip all no || { scratch_drop "$s"; return 1; }
  restore
  # a fixture's source and class file (the methods of its package run again, the others are kept), then the code of the comparison (every method runs again)
  keys_replace "$s" tests/fixtures/java/spec/Arith.java "static int add(int a, int b) { return a + b; }" "static int add(int a, int b) { return a + b + 0; }" \
    && ( cd "$s" && bin/achates fixtures build --out build/fixtures "${KEYS_FIXTURES[@]}" > /dev/null ) && lake_lib \
    && keys_plant "$s" "a fixture's source and class file changed (Arith.add)" some - some no || { scratch_drop "$s"; return 1; }
  keys_replace "$s" frontend/diff/src/main/java/achates/diff/Diff.java "static final int FIRST_BATCH = 8;" "static final int FIRST_BATCH = 9;" \
    && rm -rf "$s"/frontend/*/build "$s/generator/build" "$s/build-logic/build" "$s/build/install" && ( cd "$s" && ./gradlew -q --no-build-cache :frontend:cli:installDist && touch frontend/cli/build/install/.built ) \
    && keys_plant "$s" "the code of the comparison changed (Diff.java)" all - skip no || { scratch_drop "$s"; return 1; }
  scratch_drop "$s"
  [ "$bad" = 0 ] && echo "keys: every result a selection kept is the result of a fresh run, for each planted change"
  return "$bad"
}

# ---- self-test --------------------------------------------------------------------------------------------------

# Independent case limits (Ξ3), never the timer/cancellation being tested.
# Stop parents before walking children so none can fork out of the snapshot.
# This deliberately does not call the gate's kill_tree (it is a plant target).
self_test_end_tree() {
  local pid="$1" children child task
  kill -STOP "$pid" 2>/dev/null || return 0
  # A JVM's process-launching thread can own children of its own.
  for task in /proc/"$pid"/task/*/children; do
    children=""
    { read -r children < "$task"; } 2>/dev/null || :
    for child in $children; do self_test_end_tree "$child"; done
  done
  kill -KILL "$pid" 2>/dev/null || :
}
self_test_limit() (
  local seconds="$1" worker watchdog rc; shift
  # The worker retains the caller's shell state, including local functions.
  ( trap 'self_test_end_children' EXIT; "$@" ) & worker=$!
  ( /usr/bin/sleep "$seconds"; self_test_end_tree "$worker" ) & watchdog=$!
  trap 'self_test_end_tree "$worker"; self_test_end_tree "$watchdog"; self_test_end_lock_daemon; exit 130' INT
  trap 'self_test_end_tree "$worker"; self_test_end_tree "$watchdog"; self_test_end_lock_daemon; exit 143' TERM
  wait "$worker"; rc=$?
  self_test_end_tree "$watchdog"
  wait "$watchdog" 2>/dev/null || :
  self_test_end_lock_daemon
  return "$rc"
)
self_test_end_lock_daemon() {
  # This stand-in deliberately reparents itself outside a supervisor.
  local pid
  if [[ -n "${lk:-}" && -s "$lk/pid" ]]; then
    read -r pid < "$lk/pid"
    self_test_end_tree "$pid"
    rm -f "$lk/pid"
  fi
}
self_test_end_children() {
  local children child
  children=""; { read -r children < "/proc/$BASHPID/task/$BASHPID/children"; } 2>/dev/null || :
  for child in $children; do self_test_end_tree "$child"; done
}
self_test_wait_file() {
  local deadline=$((SECONDS + 20))
  until [[ -e "$1" && ( "${2:-}" != nonempty || -s "$1" ) ]]; do
    ((SECONDS < deadline)) || return 124
    /usr/bin/sleep .02
  done
}

st_within() { step "quick step" true; step "another" true; }
# A required timeout/cancellation must end a wait with no natural completion (Ξ2).
st_over() { step "quick step" true; step "sleeps past the budget" /usr/bin/timeout --signal=KILL 10 /usr/bin/sleep infinity; step "never runs" true; }
st_slow_but_passing_step() { step "slow step" sleep 2.2; }
st_fails() { step "fails" false; step "never runs" true; }

self_test() {
  local out rc bad=0 start
  trap 'self_test_end_children; self_test_end_lock_daemon; exit 130' INT
  trap 'self_test_end_children; self_test_end_lock_daemon; exit 143' TERM
  local TABLE_CLASSES; TABLE_CLASSES="$(mktemp -d)"
  /usr/bin/env -i /opt/java/openjdk/bin/javac --enable-preview --release 21 -d "$TABLE_CLASSES" scripts/GateSupervisor.java || return 1
  check() { # <description> <condition rc>
    if [ "$2" = 0 ]; then echo "self-test ok: $1"; else echo "self-test FAIL: $1"; bad=1; fi
  }
  # ---- the keys proof reads the reports: captured stdout only, no CLI runs ----
  local kr
  kr="$(mktemp -d)"
  cat > "$kr/diff.txt" <<'EOF'
diff, profile smoke
result          rows  mismatch timeouts  not run stop fail    jvm ms  model ms  method (unit)
pass              12         0        0        0         0        11        22  spec.Arith#add(II)I (javac/spec/Arith) (memoized)
pass              14         0        0        0         0        33        44  spec.Arith#sub(II)I (ecj/spec/Arith)
2 method(s) in 2 unit(s): 2 pass, 0 fail, 0 not modeled, 0 error(s); 26 row(s), 0 mismatch(es); 1 memoized
0 JVM timeout(s), 0 model timeout(s), 0 crash(es); 0 model row(s) not run; 0 failure(s) stopped batches
EOF
  printf '%s\t%s\t%s\n' 'spec.Arith#add(II)I (javac/spec/Arith)' 'pass 12 0 0 0 0' kept \
    'spec.Arith#sub(II)I (ecj/spec/Arith)' 'pass 14 0 0 0 0' run > "$kr/expected"
  keys_rows "$kr/diff.txt" diff > "$kr/sel" && cmp -s "$kr/sel" "$kr/expected"
  check 'keys reading: today differential names two rows by method (unit), one kept' "$?"
  keys_refuses() { ! keys_rows "$kr/broken" "$1" > "$kr/rows" 2> "$kr/error" && grep -qF "$kr/broken:" "$kr/error"; }
  sed -e 's/rows  mismatch/rows extra mismatch/' -e '/^pass/s/12 /12 99 /' "$kr/diff.txt" > "$kr/broken"
  keys_refuses diff; check 'keys reading: inserted differential column refused' "$?"
  sed -e 's/  not run stop fail//' -e '/^pass/s/        0         0//' "$kr/diff.txt" > "$kr/broken"
  keys_refuses diff; check 'keys reading: M3 six-column differential refused' "$?"
  sed '/^pass.*sub/d' "$kr/diff.txt" > "$kr/broken"
  keys_refuses diff; check 'keys reading: missing differential row refused against totals' "$?"
  sed 's/spec.Arith#sub(II)I (ecj\/spec\/Arith)/spec.Arith#add(II)I (javac\/spec\/Arith)/' "$kr/diff.txt" > "$kr/broken"
  keys_refuses diff; check 'keys reading: duplicate differential name refused' "$?"
  sed '/^pass.*sub/i\stderr: unexpected detail' "$kr/diff.txt" > "$kr/broken"
  keys_refuses diff; check 'keys reading: stray line inside differential table refused' "$?"
  sed 's/; 1 memoized/; 0 memoized/' "$kr/diff.txt" > "$kr/broken"
  keys_refuses diff; check 'keys reading: kept differential count must equal memoized total' "$?"
  sed '/^result/p' "$kr/diff.txt" > "$kr/broken"
  keys_refuses diff; check 'keys reading: repeated header refused' "$?"
  sed 's/rows  mismatch/mismatch  rows/' "$kr/diff.txt" > "$kr/broken"
  keys_refuses diff; check 'keys reading: moved column refused' "$?"
  sed 's/ (memoized)//; s/; 1 memoized/; 0 memoized/; s/        11        22/        77        88/' "$kr/diff.txt" > "$kr/fresh.txt"
  keys_rows "$kr/fresh.txt" diff > "$kr/fresh" && keys_stale diff "$kr/sel" "$kr/fresh" > "$kr/result"
  check 'keys reading: kept and fresh wall times may differ' "$?"
  sed '/^pass.*add/s/        0         0/        1         0/' "$kr/fresh.txt" > "$kr/changed.txt"
  keys_rows "$kr/changed.txt" diff > "$kr/changed" && ! keys_stale diff "$kr/sel" "$kr/changed" > "$kr/result" && grep -q '1 kept result(s) differ' "$kr/result"
  check 'keys reading: not run differs in one kept result' "$?"
  sed '/^pass.*add/s/        0         0/        0         1/' "$kr/fresh.txt" > "$kr/changed.txt"
  keys_rows "$kr/changed.txt" diff > "$kr/changed" && ! keys_stale diff "$kr/sel" "$kr/changed" > "$kr/result" && grep -q '1 kept result(s) differ' "$kr/result"
  check 'keys reading: stop fail differs in one kept result' "$?"
  printf '%s\t%s\t%s\n' extra 'pass 1 0 0 0 0' run > "$kr/extra"
  cat "$kr/fresh" "$kr/extra" > "$kr/changed"
  ! keys_stale diff "$kr/sel" "$kr/changed" > "$kr/result" && grep -q 'extra: fresh only' "$kr/result"
  check 'keys reading: fresh name absent from selection refused' "$?"
  head -n 1 "$kr/fresh" > "$kr/changed"
  ! keys_stale diff "$kr/sel" "$kr/changed" > "$kr/result" && grep -q 'selection only' "$kr/result"
  check 'keys reading: selection name absent from fresh refused even when run' "$?"
  tail -n 1 "$kr/fresh" > "$kr/changed"
  ! keys_stale diff "$kr/sel" "$kr/changed" > "$kr/result" && grep -q 'kept, and absent' "$kr/result"
  check 'keys reading: kept name absent from fresh refused' "$?"
  ! keys_changed "$kr/sel" "$kr/changed" > "$kr/result" 2> "$kr/error" && grep -q 'base only' "$kr/error"
  check 'keys reading: base and fresh names checked both ways' "$?"
  printf '%s\n' 'spec.Missing#none()I' > "$kr/listed"
  ! keys_affected "$kr/listed" "$kr/sel" > "$kr/result" && grep -q 'no row of the selection' "$kr/result"
  check 'keys reading: listed method without a selection row refused' "$?"
  printf '%s\n' 'spec.Arith#sub(II)I' > "$kr/listed"
  keys_affected "$kr/listed" "$kr/sel" > "$kr/result" && grep -q '1 named rows.*0 of those rows kept' "$kr/result"
  check 'keys reading: affected names its matched rows and kept count' "$?"
  printf '%s\n' 'cached /tmp/pk/fixture/javac/spec/Arith' > "$kr/broken"
  keys_refuses build; check 'keys reading: another build verb refused' "$?"
  printf '%s\n' 'hit /tmp/pk/fixture/javac/spec/Arith' 'built /tmp/pk/fixture/ecj/spec/Arith' > "$kr/build.txt"
  keys_rows "$kr/build.txt" build > "$kr/build.sel"
  sed 's/hit /built /; s@/tmp/pk/@/tmp/fresh/@' "$kr/build.txt" > "$kr/build.txt.fresh"
  keys_rows "$kr/build.txt.fresh" build > "$kr/build.fresh" && keys_stale build "$kr/build.sel" "$kr/build.fresh" > "$kr/result"
  check 'keys reading: build package names compare across run directories' "$?"
  head -n 1 "$kr/build.fresh" > "$kr/changed"
  ! keys_stale build "$kr/build.sel" "$kr/changed" > "$kr/result" && grep -q 'selection only' "$kr/result"
  check 'keys reading: build package name absent from fresh refused' "$?"
  cat > "$kr/conf.txt" <<'EOF'
conformance, profile smoke
operation      result        rows  mismatch timeouts  not run stop fail     jvm ms   model ms
iadd           pass            12         0        0        0         0         11         22 (memoized)
isub           pass            14         0        0        0         0         33         44
2 operation(s) run, 0 failed
0 JVM timeout(s), 0 model timeout(s), 0 crash(es); 0 JVM row(s) not run, 0 model row(s) not run; 0 JVM failure(s), 0 model failure(s) stopped batches
EOF
  printf '%s\t%s\t%s\n' iadd 'pass 12 0 0 0 0' kept isub 'pass 14 0 0 0 0' run > "$kr/expected"
  keys_rows "$kr/conf.txt" conf > "$kr/rows" && cmp -s "$kr/rows" "$kr/expected"
  check 'keys reading: today conformance reads every result column except wall times' "$?"
  sed -e 's/rows  mismatch/rows extra mismatch/' -e '/^iadd/s/12 /12 99 /' "$kr/conf.txt" > "$kr/broken"
  keys_refuses conf; check 'keys reading: inserted conformance column refused' "$?"
  sed '/^isub/d' "$kr/conf.txt" > "$kr/broken"
  keys_refuses conf; check 'keys reading: missing conformance row refused' "$?"
  local kind placement extra
  for kind in diff conf; do
    for placement in before after last; do
      extra='pass 1 0 0 0 0 9 9 spec.Extra#f()I (javac/spec/Extra) (memoized)'
      [ "$kind" != conf ] || extra='ineg pass 1 0 0 0 0 9 9 (memoized)'
      awk -v p="$placement" -v x="$extra" '
        p == "before" && /^(result|operation) / { print x }
        { print }
        p == "after" && /^[0-9]+ (method|operation)\(s\)/ { print x }
        END { if (p == "last") print x }
      ' "$kr/$kind.txt" > "$kr/broken"
      keys_refuses "$kind"; check "keys reading: $kind row $placement table refused" "$?"
    done
    for extra in 'stderr: unexpected detail' '' 'diff, profile smoke trailing text'; do
      { printf '%s\n' "$extra"; cat "$kr/$kind.txt"; } > "$kr/broken"
      keys_refuses "$kind"; check "keys reading: $kind unrecognized preamble [$extra] refused" "$?"
      { cat "$kr/$kind.txt"; printf '%s\n' "$extra"; } > "$kr/broken"
      keys_refuses "$kind"; check "keys reading: $kind unrecognized suffix [$extra] refused" "$?"
    done
    sed -n '$p' "$kr/$kind.txt" > "$kr/detail"
    { cat "$kr/detail" "$kr/$kind.txt"; } > "$kr/broken"
    keys_refuses "$kind"; check "keys reading: $kind detailed totals before header refused" "$?"
    { cat "$kr/$kind.txt" "$kr/detail"; } > "$kr/broken"
    keys_refuses "$kind"; check "keys reading: $kind repeated detailed totals refused" "$?"
  done
  # F2: mutate every function declared in the proof block, then add a new helper
  # with a different naming convention. All must move K6s proof-text input.
  local proof_key f
  proof_key="$(memo_key fixed-install "$(keys_proof_text)")"
  while read -r f; do
    awk -v f="$f" '{ print; if ($0 ~ ("^" f "\\(\\)")) print "  : # self-test key plant" }' scripts/gate.sh > "$kr/key-script"
    [ "$(memo_key fixed-install "$(keys_proof_text "$kr/key-script")")" != "$proof_key" ]
    check "keys reading: K6 key moves with proof function $f" "$?"
  done < <(keys_proof_text | sed -n 's/^\([A-Za-z_][A-Za-z0-9_]*\)().*/\1/p')
  sed '/^KEYS_N=0/a\future_reading_helper() { :; }' scripts/gate.sh > "$kr/key-script"
  [ "$(memo_key fixed-install "$(keys_proof_text "$kr/key-script")")" != "$proof_key" ]
  check 'keys reading: K6 key includes a newly added proof helper automatically' "$?"
  rm -rf "$kr"
  # The residual uses unrounded readings, not the tenths printed in the table.
  ( local control; control="$(mktemp -d)"; CONTROL="$control"; ROWS=(); ROW_CPU_US=125000
    printf '75000\n' > "$control/daemon-cpu-us"
    accounting_rows 500000 1
    [[ "${ROWS[0]}" == *accounting*0.0 && "${ROWS[1]}" == *accounting*0.3 ]]
    rc=$?; rm -rf "$control"; exit "$rc" )
  check 'accounting rows partition C using the unrounded step and daemon CPU' "$?"
  ( local control; control="$(mktemp -d)"; CONTROL="$control"; ROWS=(); ROW_CPU_US=999999; FAILED=0
    accounting_rows 0 0
    [[ "${ROWS[*]}" == *accounting* && "$FAILED" == 0 ]]
    rc=$?; rm -rf "$control"; exit "$rc" )
  check 'unavailable accounting changes no verdict' "$?"
  out="$( run_tier st-within 5 st_within 2>&1 )"; rc=$?
  check "steps within the budget pass" "$rc"
  start="$(now_us)"
  out="$( run_tier st-over 2 st_over 2>&1 )"; rc=$?
  [ "$rc" != 0 ]; check "a step over budget fails the tier" "$?"
  grep -q 'OVER BUDGET' <<<"$out"; check "the table names the fallback step over budget" "$?"
  ! grep -q '^== never runs' <<<"$out"; check "no step runs after the failure" "$?"
  [ $(( $(now_us) - start )) -lt 10000000 ]; check "the running step was killed when the budget ran out" "$?"
  out="$( run_tier st-slow 2 st_slow_but_passing_step 2>&1 )"; rc=$?
  [ "$rc" != 0 ]; check "a tier whose total exceeds the budget fails" "$?"
  out="$( run_tier st-fails 5 st_fails 2>&1 )"; rc=$?
  [ "$rc" != 0 ] && ! grep -q '^== never runs' <<<"$out"; check "a failing step stops the tier" "$?"
  out="$(env BUDGET_T0=9999 BUDGET_GATE=9999 GATE_BUDGET=9999 bash "$0" --budgets)"
  [ "$out" = "t0 $BUDGET_T0 gate $BUDGET_GATE limits t0 180 gate 1800" ] && [ "$BUDGET_T0" = 60 ] && [ "$BUDGET_GATE" = 600 ]
  check "the environment cannot raise a budget (t0 60, gate 600)" "$?"

  # Exercise tier_deep's routes without running a tier, suite or mutant.
  local deep_probe; deep_probe="$(mktemp -d)"
  mkdir -p "$deep_probe/bin"
  cat > "$deep_probe/bin/achates" <<'SH'
#!/usr/bin/env bash
case "$*" in
  'affected --since self-test-revision --list files') echo scripts/gate.sh ;;
  'affected --since self-test-revision --list units')
    if [ "${DEEP_PROBE_GENERATED:-0}" = 1 ]; then echo gen/self-test; fi ;;
  *) echo "unexpected deep-route probe command: $*" >&2; exit 2 ;;
esac
SH
  chmod +x "$deep_probe/bin/achates"
  st_deep_route() { (
    cd "$deep_probe" || exit 1
    tier_gate() { echo 'gate portion'; }
    deep_tv() { if [ "$#" = 0 ]; then echo 'translation validation whole'; else echo "translation validation affected $1"; fi; }
    review_deep() { echo 'review deep'; }
    date() { echo 1234567890; }
    step() { printf '%s step' "$1"; shift; printf ' %s' "$@"; printf '\n'; }
    memo_step() { printf '%s memo step' "$1"; shift; printf ' %s' "$@"; printf '\n'; }
    skip() { printf '%s skipped (%s)\n' "$1" "$2"; }
    unset DEEP_MUTATION DEEP_GENERATOR DEEP_GENERATED_TV
    if [ "$#" -ge 2 ]; then export DEEP_MUTATION="$2"; fi
    if [ "${3-unset}" != unset ]; then export DEEP_GENERATOR="$3"; fi
    export DEEP_PROBE_GENERATED="${4:-0}"
    if [ "${5-unset}" != unset ]; then export DEEP_GENERATED_TV="$5"; fi
    AFFECTED="$1" AFFECTED_SINCE=self-test-revision tier_deep
  ); }
  local affected_out whole_out
  out="$(st_deep_route 1)"; rc=$?
  affected_out="$out"
  [ "$rc" = 0 ] && [ "$(grep '^sem-diff ' <<< "$out")" = 'sem-diff --profile deep, fixtures memo step bin/achates diff --sem --profile deep' ]
  check "affected deep runs the memoized semantics differential over every fixture" "$?"
  [ "$rc" = 0 ] && [ "$(grep '^mutation analysis ' <<< "$out")" = 'mutation analysis skipped (AFFECTED)' ]
  check "affected deep has exactly the mutation analysis skipped (AFFECTED) row" "$?"
  out="$(st_deep_route 0)"; rc=$?
  whole_out="$out"
  [ "$rc" = 0 ] && [ "$(grep '^sem-diff ' <<< "$out")" = 'sem-diff --profile deep, fixtures memo step bin/achates diff --sem --profile deep' ]
  check "whole deep runs the memoized semantics differential over every fixture" "$?"
  [ "$rc" = 0 ] && [ "$(grep '^mutation analysis ' <<< "$out")" = 'mutation analysis step bin/achates mutate --targets all --tier deep --jobs 2 --report build/mutation-deep.md' ]
  check "whole deep keeps exactly the mutation analysis step and its command" "$?"
  out="$(st_deep_route 0 later)"; rc=$?
  [ "$rc" = 0 ] && [ "$out" = "$(sed 's|^mutation analysis step .*|mutation analysis skipped (LATER)|' <<< "$whole_out")" ]
  check "whole deep with DEEP_MUTATION=later changes only the mutation analysis row to skipped (LATER)" "$?"
  out="$(st_deep_route 0 '')"; rc=$?
  [ "$rc" = 0 ] && [ "$out" = "$whole_out" ]
  check "whole deep with empty DEEP_MUTATION keeps today's route" "$?"
  out="$(st_deep_route 0 invalid 2>&1)"; rc=$?
  [ "$rc" = 2 ] && [ "$out" = 'DEEP_MUTATION: expected unset, empty or later' ]
  check "invalid DEEP_MUTATION exits 2 before the gate portion or any deep step" "$?"
  local mutation_setting affected_ok=0
  for mutation_setting in '' later invalid; do
    out="$(st_deep_route 1 "$mutation_setting")"; rc=$?
    [ "$rc" = 0 ] && [ "$out" = "$affected_out" ] || affected_ok=1
  done
  check "affected deep ignores DEEP_MUTATION and keeps every row including skipped (AFFECTED)" "$affected_ok"

  local route route_mode generated baseline tv_later expected_generator expected_generated_sem expected_generated_tv
  local generator_row near_miss_row generated_sem_row generated_tv_row near_line generated_sem_line generated_tv_line
  generator_row='generator at scale (9999 programs, fresh seed)'
  near_miss_row='near-miss suite (50 programs, fresh seed) step bin/achates near-miss --seed 1234567890 --count 50 --out build/near-miss-deep'
  generated_sem_row="generated programs: sem-diff (the generator step's programs)"
  generated_tv_row="generated programs: tv (the generator step's programs)"
  for route in whole affected-without-generated affected-with-generated; do
    route_mode=1; generated=0
    case "$route" in
      whole) route_mode=0 ;;
      affected-with-generated) generated=1 ;;
    esac
    out="$(st_deep_route "$route_mode" '' '' "$generated")"; rc=$?
    baseline="$out"
    expected_generator="$generator_row step bash scripts/gen-step.sh"
    expected_generated_sem="$generated_sem_row step bash scripts/generated-tv-sem.sh sem-diff"
    expected_generated_tv="$generated_tv_row step bash scripts/generated-tv-sem.sh tv"
    if [ "$route" = affected-without-generated ]; then
      expected_generator='generator at scale (nothing generated affected) skipped (AFFECTED)'
      expected_generated_sem="$generated_sem_row skipped (AFFECTED)"
      expected_generated_tv="$generated_tv_row skipped (AFFECTED)"
    fi
    [ "$rc" = 0 ] && [ "$(grep '^generator at scale ' <<< "$out")" = "$expected_generator" ] &&
      [ "$(grep '^near-miss suite ' <<< "$out")" = "$near_miss_row" ] &&
      [ "$(grep '^generated programs: sem-diff ' <<< "$out")" = "$expected_generated_sem" ] &&
      [ "$(grep '^generated programs: tv ' <<< "$out")" = "$expected_generated_tv" ]
    check "$route deep with empty settings keeps the generator, near-miss and separate generated sem-diff/tv rows" "$?"
    near_line="$(grep -n '^near-miss suite ' <<< "$out" | cut -d: -f1)"
    generated_sem_line="$(grep -n '^generated programs: sem-diff ' <<< "$out" | cut -d: -f1)"
    generated_tv_line="$(grep -n '^generated programs: tv ' <<< "$out" | cut -d: -f1)"
    [ -n "$near_line" ] && [ -n "$generated_sem_line" ] && [ -n "$generated_tv_line" ] \
      && [ "$near_line" -lt "$generated_sem_line" ] && [ "$generated_sem_line" -lt "$generated_tv_line" ]
    check "$route deep puts generated sem-diff and then tv after the near-miss suite" "$?"
    out="$(st_deep_route "$route_mode" '' unset "$generated")"; rc=$?
    [ "$rc" = 0 ] && [ "$out" = "$baseline" ]
    check "$route deep with unset DEEP_GENERATOR keeps today's route" "$?"
    out="$(st_deep_route "$route_mode" '' later "$generated")"; rc=$?
    [ "$rc" = 0 ] && [ "$out" = "$(sed -e "s|^generator at scale .*|$generator_row skipped (LATER)|" \
      -e "s|^generated programs: sem-diff .*|$generated_sem_row skipped (LATER)|" \
      -e "s|^generated programs: tv .*|$generated_tv_row skipped (LATER)|" <<< "$baseline")" ]
    check "$route deep with DEEP_GENERATOR=later skips the generator and both generated rows (LATER), keeping near-miss" "$?"
    out="$(st_deep_route "$route_mode" '' invalid "$generated" 2>&1)"; rc=$?
    [ "$rc" = 2 ] && [ "$out" = 'DEEP_GENERATOR: expected unset, empty or later' ]
    check "$route deep with invalid DEEP_GENERATOR exits 2 before any step" "$?"
    out="$(st_deep_route "$route_mode" '' '' "$generated" unset)"; rc=$?
    [ "$rc" = 0 ] && [ "$out" = "$baseline" ]
    check "$route deep with unset DEEP_GENERATED_TV keeps both generated rows" "$?"
    out="$(st_deep_route "$route_mode" '' '' "$generated" '')"; rc=$?
    [ "$rc" = 0 ] && [ "$out" = "$baseline" ]
    check "$route deep with empty DEEP_GENERATED_TV keeps both generated rows" "$?"
    tv_later="$baseline"
    if [ "$route" != affected-without-generated ]; then
      tv_later="$(sed "s|^generated programs: tv .*|$generated_tv_row skipped (LATER)|" <<< "$baseline")"
    fi
    out="$(st_deep_route "$route_mode" '' '' "$generated" later)"; rc=$?
    [ "$rc" = 0 ] && [ "$out" = "$tv_later" ] \
      && [ "$(grep '^generated programs: sem-diff ' <<< "$out")" = "$expected_generated_sem" ]
    check "$route deep with DEEP_GENERATED_TV=later skips only the tv row" "$?"
    out="$(st_deep_route "$route_mode" '' '' "$generated" invalid 2>&1)"; rc=$?
    [ "$rc" = 2 ] && [ "$out" = 'DEEP_GENERATED_TV: expected unset, empty or later' ]
    check "$route deep with invalid DEEP_GENERATED_TV exits 2 before any step" "$?"
  done
  rm -rf "$deep_probe"

  local scratch; scratch="$(mktemp -d)"
  mkdir -p "$scratch/lean/AchatesExec"; : > "$scratch/lean/AchatesExec.lean"
  bash scripts/exec-keywords.sh "$scratch" >/dev/null 2>&1; check "keyword check passes a clean tree" "$?"
  local kw
  for kw in sorry axiom implemented_by unsafe SORRY; do
    echo "-- a $kw in a comment" > "$scratch/lean/AchatesExec/M.lean"
    bash scripts/exec-keywords.sh "$scratch" >/dev/null 2>&1; [ "$?" = 1 ]; check "keyword check catches '$kw'" "$?"
  done
  rm -rf "$scratch"

  # memoization: a scratch checkout with a cache of its own
  local mem cache probes
  mem="$(mktemp -d)"; cache="$(mktemp -d)"; probes="$(mktemp -d)"   # probes outside the checkout: they must not change its hash
  mkdir -p "$mem/lean"; ( cd "$mem" && git init -q . && echo a > f.txt && git add f.txt )
  out="$( (
    cd "$mem" || exit 1
    CONTROL=""; SPAN_ACTIVE=0; MEMO_TREE=""; ROWS=()
    # Any durable bookkeeping here is an error; never attempt a write at the filesystem root.
    step_identity() { echo 'unexpected standalone identity' >&2; }
    record() { echo 'unexpected standalone record' >&2; }
    memo_prepare
    [[ "$MEMO_TREE" == "$(tree_hash "$MEMO_FILES" "$MEMO_VERSIONS")" && -n "$MEMO_FILES" && -n "$MEMO_VERSIONS" && "${#ROWS[@]}" == 1 ]]
  ) 2>&1 )"; rc=$?
  [ "$rc" = 0 ] && [ -z "$out" ]; check "standalone memo preparation hashes all inputs and emits one row without durable tier bookkeeping" "$?"
  st_memo_pass() { memo_step "memo probe" bash -c 'echo x >> "$0"' "$probes/runs"; }
  st_memo_fail() { memo_step "memo failing probe" bash -c 'echo x >> "$0"; exit 1' "$probes/fruns"; }
  memo_run() { ( cd "$mem" && ACHATES_CACHE="$cache" run_tier st-memo 0 "$1" >/dev/null 2>&1 ); }
  memo_run st_memo_pass; memo_run st_memo_pass
  [ "$(wc -l < "$probes/runs")" = 1 ]; check "a passing memo step is skipped when nothing changed" "$?"
  echo b > "$mem/f.txt"; memo_run st_memo_pass
  [ "$(wc -l < "$probes/runs")" = 2 ]; check "a changed file makes the memo step run again" "$?"
  echo c > "$mem/new.txt"; memo_run st_memo_pass
  [ "$(wc -l < "$probes/runs")" = 3 ]; check "a new untracked file makes the memo step run again" "$?"
  rm "$mem/new.txt"; echo b > "$mem/f.txt"; rm "$mem/f.txt"; memo_run st_memo_pass
  [ "$(wc -l < "$probes/runs")" = 4 ]; check "a deleted file makes the memo step run again" "$?"
  memo_run st_memo_fail; memo_run st_memo_fail
  [ "$(wc -l < "$probes/fruns")" = 2 ]; check "a failing memo step is never memoized" "$?"
  rm -rf "$mem" "$cache" "$probes"

  # the keys of the review fixtures (review_tree): what a set cannot read does not change its key
  local rv; rv="$(mktemp -d)"
  mkdir -p "$rv/tests/fixtures/review/M9-A" "$rv/tests/fixtures/review/M9-B" "$rv/tests/fixtures/review/M9-C" "$rv/tests/fixtures/review/M9-D" "$rv/docs/notes" "$rv/docs/runs" "$rv/plan" "$rv/src"
  printf '#!/bin/sh\ncat docs/notes/n.md\n' > "$rv/tests/fixtures/review/M9-A/run.sh"     # reads docs/notes
  printf '#!/bin/sh\ncat src/s.txt\n' > "$rv/tests/fixtures/review/M9-B/run.sh"           # reads nothing left out
  printf '#!/bin/sh\nbash ../M9-A/run.sh\n' > "$rv/tests/fixtures/review/M9-C/run.sh"      # names M9-A
  printf '#!/bin/sh\nls tests/fixtures/review\n' > "$rv/tests/fixtures/review/M9-D/run.sh"   # reads every set's directory
  echo n > "$rv/docs/notes/n.md"; echo r > "$rv/docs/runs/r.md"; echo p > "$rv/plan/p.md"; echo s > "$rv/src/s.txt"
  printf '**Milestone:** M1 (a)\nbody\n' > "$rv/STATUS.md"; echo d > "$rv/PLAN.md"
  ( cd "$rv" && git init -q . )
  rv_key() { ( cd "$rv" && MEMO_FILES="$(tree_files "$PWD")" && MEMO_VERSIONS="v" && review_tree "tests/fixtures/review/$1/run.sh" ); }
  local ka kb kc kd; ka="$(rv_key M9-A)"; kb="$(rv_key M9-B)"; kc="$(rv_key M9-C)"; kd="$(rv_key M9-D)"
  echo more >> "$rv/docs/runs/r.md"; echo more >> "$rv/plan/p.md"; echo more >> "$rv/PLAN.md"; printf '**Milestone:** M1 (b)\nother body\n' > "$rv/STATUS.md"
  [ "$(rv_key M9-B)" = "$kb" ] && [ "$(rv_key M9-A)" = "$ka" ]; check "a change to docs/runs, plan/, PLAN.md or the body of STATUS.md leaves a set's key" "$?"
  echo more >> "$rv/docs/notes/n.md"
  [ "$(rv_key M9-A)" != "$ka" ] && [ "$(rv_key M9-B)" = "$kb" ]; check "a left-out path that the set's files name stays in its key, and only in its" "$?"
  echo more >> "$rv/tests/fixtures/review/M9-A/run.sh"
  [ "$(rv_key M9-C)" != "$kc" ] && [ "$(rv_key M9-B)" = "$kb" ]; check "the directory of a set that another set names is in the other's key, and in no one else's" "$?"
  [ "$(rv_key M9-D)" != "$kd" ]; check "a set that reads the directory of all sets has them all in its key" "$?"
  kb="$(rv_key M9-B)"; echo more >> "$rv/src/s.txt"
  [ "$(rv_key M9-B)" != "$kb" ]; check "a change to any other file changes the key" "$?"
  kb="$(rv_key M9-B)"; printf '**Milestone:** M2 (b)\nother body\n' > "$rv/STATUS.md"
  [ "$(rv_key M9-B)" != "$kb" ]; check "the milestone of STATUS.md is in every key" "$?"
  # the entries of "Waiting fixtures" and which of their tasks are done (review_status)
  printf '**Milestone:** M2 (b)\nbody\n\n## Done this milestone\n- M2-T7 · x\n\n## Waiting fixtures\n<!-- - `tests/fixtures/review/M9-Z/` · M2-T5 -->\n- `tests/fixtures/review/M9-B/` · M2-T1, M2-T2 · who, when\n\n## Blockers\n- M2-T3 · y\n' > "$rv/STATUS.md"
  kb="$(rv_key M9-B)"; ka="$(rv_key M9-A)"
  sed -i 's/^## Done this milestone$/&\n- M2-T1 · branch M2-T1 (builder): done/' "$rv/STATUS.md"
  [ "$(rv_key M9-B)" != "$kb" ] && [ "$(rv_key M9-A)" != "$ka" ]; check "a Done line of a task that an entry names changes the keys" "$?"
  kb="$(rv_key M9-B)"; ka="$(rv_key M9-A)"
  sed -i 's/^## Done this milestone$/&\n- M2-T9 · branch M2-T9 (builder): done\n- M2-T2 review · x\n- M2-T5 · y/' "$rv/STATUS.md"
  sed -i 's/who, when/someone else, later/' "$rv/STATUS.md"
  [ "$(rv_key M9-B)" = "$kb" ] && [ "$(rv_key M9-A)" = "$ka" ]; check "a Done line of a task no entry names, a review line, a commented entry and the entry's free text leave every key as it is" "$?"
  printf -- '- `tests/fixtures/review/M9-A/` · M2-T4\n' >> "$rv/STATUS.md"; sed -i 's/^## Blockers$/- `tests\/fixtures\/review\/M9-A\/` · M2-T4\n&/' "$rv/STATUS.md"
  [ "$(rv_key M9-B)" != "$kb" ]; check "a new entry changes the keys" "$?"
  # the reduced STATUS.md of the deep tier's copy keeps the milestone, the section and the Done lines of the named tasks, and nothing else
  local rc; rc="$( cd "$rv" && review_status copy . )"
  [[ "$rc" == *"**Milestone:** M2"* ]] && [[ "$rc" == *"- M2-T1 · branch M2-T1"* ]] && [[ "$rc" == *"M9-A/"* ]] && [[ "$rc" != *"M2-T9"* ]] && [[ "$rc" != *"M2-T7"* ]] && [[ "$rc" != *"M2-T3 "* ]] && [[ "$rc" != *"M2-T2 review"* ]]
  check "the copy of the deep tier keeps the entries and the Done lines of the tasks they name" "$?"
  local ks; ks="$( cd "$rv" && review_left_out tests/fixtures/review/M9-B/run.sh | tr '\n' ' ' )"
  [[ "$ks" == *"docs/notes"* ]] && [[ "$ks" == *"tests/fixtures/review/M9-A/"* ]] && [[ "$ks" != *"tests/fixtures/review/M9-B/"* ]]; check "the left-out paths of a set are listed for the deep tier's copy" "$?"
  # P4's shared tool key: record paths leave it, coverage stays, and every
  # unclassified source remains in it.
  echo c > "$rv/plan/coverage.toml"
  tool_key_probe() { ( cd "$rv" && MEMO_FILES="$(tree_files "$PWD")" && MEMO_VERSIONS=v && tool_tree ); }
  local tk; tk="$(tool_key_probe)"
  echo record >> "$rv/docs/runs/r.md"; echo record >> "$rv/docs/notes/n.md"; echo record >> "$rv/plan/p.md"
  [ "$(tool_key_probe)" = "$tk" ]; check "record paths leave the shared key of the twelve tool steps" "$?"
  echo coverage >> "$rv/plan/coverage.toml"
  [ "$(tool_key_probe)" != "$tk" ]; check "plan/coverage.toml stays in the shared tool key" "$?"
  tk="$(tool_key_probe)"; echo source >> "$rv/src/s.txt"
  [ "$(tool_key_probe)" != "$tk" ]; check "an unclassified source stays in the shared tool key" "$?"
  local tier_text; tier_text="$(declare -f tier_gate)"
  [[ "$tier_text" == *'BG_TREE="$tool_key" bg_begin "mutation runner self-test"'* ]] && [[ "$tier_text" != *'memo_step "mutation runner self-test"'* ]]
  check "the mutation runner self-test starts in the background under the shared key" "$?"
  local deep_sets_text; deep_sets_text="$(declare -f review_deep_sets)"
  [[ "$deep_sets_text" == *'BG_ALWAYS=1 q_add'* ]] && [[ "$deep_sets_text" == *'Q_FINISH_STARTED=1 q_run'* ]] \
    && [[ "${deep_sets_text#*Q_FINISH_STARTED=1 q_run}" == *'step "review fixtures with only the declared reads:'* ]]
  check "deep review always queues the non-timed families and keeps timed sets as steps after the pool" "$?"
  [ "$(review_kind tests/fixtures/review/M6-S1-f2/run.sh)" = timed ] \
    && [ "$(review_kind tests/fixtures/review/M6-flake2-f1/run.sh)" = timed ]
  check "deep review keeps the overlap and tick-count sets out of the loaded pool" "$?"
  rm -rf "$rv"

  bash scripts/review-loaded-hint-test.sh
  check "loaded hint selection drains a multi-write listing and preserves pass priority" "$?"

  # the keys of the sets that declare what they read (scripts/review-reads.sh; M3-T13b), and the proof of a declaration, on sets made in a copy: nobody but the test writer
  # and the reviewers writes tests/fixtures/review/
  local dr rd=tests/fixtures/review; dr="$(mktemp -d)"
  mkdir -p "$dr/$rd" "$dr/tests/fixtures/java/spec" "$dr/tests/fixtures/expected/ir/javac/java/spec" "$dr/tests/fixtures/expected/ir/ecj/java/spec" \
           "$dr/tests/fixtures/expected/lean/javac/java/spec/Arith" "$dr/src" "$dr/docs" "$dr/bin" "$dr/gradle" "$dr/frontend/cli/src/main"
  local s9
  for s9 in P O S W C N X U; do mkdir -p "$dr/$rd/M9-$s9"; printf '#!/bin/sh\ntrue\n' > "$dr/$rd/M9-$s9/run.sh"; done
  echo a > "$dr/src/a.txt"; echo b > "$dr/src/b.txt"; echo n > "$dr/docs/n.md"; echo v > "$dr/versions.toml"; echo v > "$dr/gradle/libs.versions.toml"; echo c > "$dr/frontend/cli/src/main/Cli.java"
  echo 'class Arith {}' > "$dr/tests/fixtures/java/spec/Arith.java"; echo 'class Other {}' > "$dr/tests/fixtures/java/spec/Other.java"
  echo '{"a":1}' > "$dr/tests/fixtures/expected/ir/javac/java/spec/Arith.ir.json"; echo '{"a":2}' > "$dr/tests/fixtures/expected/ir/ecj/java/spec/Arith.ir.json"
  echo '{"o":1}' > "$dr/tests/fixtures/expected/ir/javac/java/spec/Other.ir.json"; echo 'def x := 1' > "$dr/tests/fixtures/expected/lean/javac/java/spec/Arith/Main.lean"
  printf '#!/bin/sh\necho "real: $*"\n' > "$dr/bin/achates"; chmod +x "$dr/bin/achates"; printf '.achates-cache/\n' > "$dr/.gitignore"
  printf '**Milestone:** M3 (a)\nbody\n\n## Done this milestone\n- M3-T1 · x\n\n## Waiting fixtures\n- `tests/fixtures/java/spec/Other.java` · M3-T1, M3-T2 · who\n\n## Blockers\n- y\n' > "$dr/STATUS.md"
  printf '# reads src/a.txt\npath src/a.txt\n' > "$dr/$rd/M9-P/reads"
  printf 'output ir javac tests/fixtures/java/spec/Arith.java\n' > "$dr/$rd/M9-O/reads"
  printf 'status milestone\n' > "$dr/$rd/M9-S/reads"
  printf 'status waiting\n' > "$dr/$rd/M9-W/reads"
  printf 'cli\n' > "$dr/$rd/M9-C/reads"
  ( cd "$dr" && git init -q . )
  dk() { ( cd "$dr" && MEMO_FILES="$(tree_files "$PWD")" && MEMO_VERSIONS="${DV:-v}" && review_tree "$rd/M9-$1/run.sh" ); }
  dtouch() { echo more >> "$dr/$1"; }
  local dp do_ dsm dw dc dn msg
  dp="$(dk P)"; do_="$(dk O)"; dsm="$(dk S)"; dw="$(dk W)"; dc="$(dk C)"; dn="$(dk N)"
  dtouch src/a.txt
  [ "$(dk P)" != "$dp" ] && [ "$(dk O)" = "$do_" ] && [ "$(dk N)" != "$dn" ]; check "a declared path changes the key of the set that declares it, and not another set's declared key" "$?"
  dp="$(dk P)"; dn="$(dk N)"
  dtouch src/b.txt; dtouch docs/n.md; dtouch tests/fixtures/java/spec/Other.java; dtouch frontend/cli/src/main/Cli.java; dtouch "$rd/M9-X/run.sh"
  [ "$(dk P)" = "$dp" ] && [ "$(dk S)" = "$dsm" ] && [ "$(dk W)" = "$dw" ]; check "an undeclared path (another file, a note, a fixture, the CLI's sources, another set) leaves the key of a set that declares others" "$?"
  dtouch tests/fixtures/expected/ir/javac/java/spec/Arith.ir.json
  [ "$(dk O)" != "$do_" ] && [ "$(dk P)" = "$dp" ]; check "a declared output (the golden IR of a fixture under a compiler) changes the key" "$?"
  do_="$(dk O)"
  dtouch tests/fixtures/expected/ir/ecj/java/spec/Arith.ir.json; dtouch tests/fixtures/expected/ir/javac/java/spec/Other.ir.json; dtouch tests/fixtures/expected/lean/javac/java/spec/Arith/Main.lean
  [ "$(dk O)" = "$do_" ]; check "the golden of another compiler, of another fixture and of another kind leaves the key of a set that declares the one output" "$?"
  dtouch tests/fixtures/java/spec/Arith.java
  [ "$(dk O)" != "$do_" ]; check "a declared output's fixture source is in the key" "$?"
  do_="$(dk O)"; dtouch versions.toml
  [ "$(dk O)" != "$do_" ] && [ "$(dk P)" = "$dp" ]; check "the compilers' versions are in the key of a set that declares a fixture or an output, and of no other" "$?"
  dc="$(dk C)"; dtouch frontend/cli/src/main/Cli.java
  [ "$(dk C)" != "$dc" ]; check "the CLI's build is in the key of a set that declares cli" "$?"
  dp="$(dk P)"; DV=w; [ "$(dk P)" != "$dp" ]; check "the tool versions are in the key" "$?"; DV=v
  printf '**Milestone:** M3 (b)\nother\n\n## Done this milestone\n- M3-T1 · x\n\n## Waiting fixtures\n- `tests/fixtures/java/spec/Other.java` · M3-T1, M3-T2 · who\n\n## Blockers\n- z\n' > "$dr/STATUS.md"
  dsm="$(dk S)"; dw="$(dk W)"; dp="$(dk P)"
  printf '**Milestone:** M3 (b)\nother\n\n## Done this milestone\n- M3-T1 · x\n- M3-T9 · y\n\n## Waiting fixtures\n- `tests/fixtures/java/spec/Other.java` · M3-T1, M3-T2 · who else\n\n## Blockers\n- w\n' > "$dr/STATUS.md"
  [ "$(dk S)" = "$dsm" ] && [ "$(dk W)" = "$dw" ] && [ "$(dk P)" = "$dp" ]; check "the body of STATUS.md, a Done line no entry names and an entry's free text leave every declared key" "$?"
  printf '**Milestone:** M4 (b)\nother\n\n## Done this milestone\n- M3-T1 · x\n\n## Waiting fixtures\n- `tests/fixtures/java/spec/Other.java` · M3-T1, M3-T2 · who\n' > "$dr/STATUS.md"
  [ "$(dk S)" != "$dsm" ] && [ "$(dk W)" != "$dw" ] && [ "$(dk P)" = "$dp" ]; check "the milestone is in the key of a set that declares status milestone or waiting, and of no other" "$?"
  dw="$(dk W)"; dsm="$(dk S)"
  printf '**Milestone:** M4 (b)\n\n## Done this milestone\n- M3-T1 · x\n- M3-T2 · done\n\n## Waiting fixtures\n- `tests/fixtures/java/spec/Other.java` · M3-T1, M3-T2 · who\n' > "$dr/STATUS.md"
  [ "$(dk W)" != "$dw" ] && [ "$(dk S)" = "$dsm" ]; check "a Done line of a task that a waiting entry names changes the key of status waiting, and not of status milestone" "$?"
  dn="$(dk N)"
  [ "$dn" = "$( cd "$dr" && MEMO_FILES="$(tree_files "$PWD")" && MEMO_VERSIONS=v && tree_hash "$(tree_without "$(review_left_out "$rd/M9-N/run.sh")")
$(status_part)" v )" ]; check "a set with no declaration has the key it had before (review_tree's)" "$?"
  # a declaration that is wrong is an error with its line and the reason, and the set's key is the constant that no pass is recorded under
  local bad_decl bd_ok=0
  for bad_decl in 'frobnicate src/a.txt' 'path src/nothing.txt' 'path ../x' 'path /etc/passwd' 'path src/*' 'path' 'path src/a.txt src/b.txt' 'fixture src/a.txt' 'fixture tests/fixtures/java/spec/Nope.java' \
                  'output ir javac' 'output ir gcc tests/fixtures/java/spec/Arith.java' 'output dot javac tests/fixtures/java/spec/Arith.java' 'output lean javac tests/fixtures/java/spec/Other.java' \
                  'output lean ecj tests/fixtures/java/spec/Arith.java' 'cli now' 'status everything' 'status'; do
    printf '%s\n' "$bad_decl" > "$dr/$rd/M9-U/reads"
    msg="$( cd "$dr" && MEMO_FILES="$(tree_files "$PWD")" && reads_parse "$rd/M9-U/run.sh" 2>&1 >/dev/null )" && { bd_ok=1; echo "self-test: accepted: $bad_decl"; }
    [[ "$msg" == "reads: M9-U: line 1: "* ]] || { bd_ok=1; echo "self-test: message for '$bad_decl': $msg"; }
  done
  [ "$bd_ok" = 0 ] && [ "$(dk U)" = "invalid-reads" ]; check "a declaration with an unknown line, a path that names nothing, a path outside the checkout, a missing golden or a wrong word is refused with its line" "$?"
  rm -f "${dr:?}/$rd/M9-U/reads"
  # a long list of files (a pipe from the list into a search that stops early dies of SIGPIPE under pipefail: found by trying a real set)
  mkdir -p "$dr/many"; for msg in $(seq 1 1500); do echo x > "$dr/many/a-file-with-a-long-enough-name-to-fill-the-pipe-before-a-reader-stops-$msg.txt"; done
  printf 'path src/a.txt\npath src/b.txt\nfixture tests/fixtures/java/spec/Arith.java\noutput ir javac tests/fixtures/java/spec/Arith.java\n' > "$dr/$rd/M9-U/reads"
  ( cd "$dr" && MEMO_FILES="$(tree_files "$PWD")" && reads_parse "$rd/M9-U/run.sh" > /dev/null 2>&1 ); check "a declaration is read on a checkout with a long list of files" "$?"
  rm -rf "${dr:?}/many" "${dr:?}/$rd/M9-U/reads"
  # the proof: the set runs in a copy that holds what it declares and nothing else; the CLI there refuses what a golden file does not stand for
  prove9() { ( cd "$dr" && MEMO_FILES="$(tree_files "$PWD")" && MEMO_VERSIONS=v && reads_prove "$rd/M9-$1/run.sh" ) > "$dr/prove.out" 2>&1; }
  printf '#!/bin/sh\ncat src/a.txt\n' > "$dr/$rd/M9-P/run.sh"
  prove9 P; check "the proof passes a set that reads only what it declares" "$?"
  printf '#!/bin/sh\ncat src/a.txt src/b.txt\n' > "$dr/$rd/M9-P/run.sh"
  ! prove9 P; check "the proof fails a set that reads a path it does not declare" "$?"
  printf '#!/bin/sh\ncat src/a.txt docs/n.md\n' > "$dr/$rd/M9-P/run.sh"
  ! prove9 P; check "the proof fails a set that reads a note it does not declare" "$?"
  printf '#!/bin/sh\ncat src/a.txt tests/fixtures/java/spec/Other.java\n' > "$dr/$rd/M9-P/run.sh"
  ! prove9 P; check "the proof fails a set that reads a fixture it does not declare" "$?"
  printf '#!/bin/sh\ncat src/a.txt STATUS.md\n' > "$dr/$rd/M9-P/run.sh"
  ! prove9 P; check "the proof fails a set that reads STATUS.md without declaring a part of it" "$?"
  printf '#!/bin/sh\nsed -n 1p STATUS.md | grep -q Milestone\n' > "$dr/$rd/M9-S/run.sh"
  prove9 S; check "the proof gives a set that declares status milestone its milestone line" "$?"
  printf '#!/bin/sh\ngrep -q "Waiting fixtures" STATUS.md && ! grep -q Blockers STATUS.md\n' > "$dr/$rd/M9-W/run.sh"
  prove9 W; check "the proof gives a set that declares status waiting the waiting section and not the rest" "$?"
  printf '#!/bin/sh\nbin/achates extract tests/fixtures/java/spec/Arith.java | grep -q real\n' > "$dr/$rd/M9-O/run.sh"
  prove9 O; check "the proof lets a set drive the CLI (extract) on the fixture it declares" "$?"
  printf '#!/bin/sh\nbin/achates extract tests/fixtures/java/spec/Other.java | grep -q real\n' > "$dr/$rd/M9-O/run.sh"
  ! prove9 O; grep -q "does not declare" "$dr/prove.out"; check "the proof fails a set that drives the CLI on a fixture it does not declare, and says which" "$?"
  printf '#!/bin/sh\nbin/achates validate-ir tests/fixtures/java/spec/Arith.java | grep -q real\n' > "$dr/$rd/M9-O/run.sh"
  ! prove9 O; check "the proof fails a set that asks the CLI for a command no golden file stands for (validate-ir) without declaring cli" "$?"
  printf '#!/bin/sh\nt=$(mktemp -d); echo x > "$t/X.class"; bin/achates extract "$t/X.class" | grep -q real; rc=$?; rm -rf "$t"; exit $rc\n' > "$dr/$rd/M9-O/run.sh"
  ! prove9 O; check "the proof fails a set that drives the CLI on an input that is no declared fixture (a file it wrote)" "$?"
  printf '#!/bin/sh\nbin/achates --version | grep -q real && bin/achates fixtures build --out "$(mktemp -d)" tests/fixtures/java/spec/Arith.java | grep -q real\n' > "$dr/$rd/M9-O/run.sh"
  prove9 O; check "the proof lets a set ask for the version and for fixtures build --out <dir> of a declared fixture" "$?"
  printf '#!/bin/sh\nt=$(mktemp -d); echo x > "$t/X.class"; bin/achates validate-ir "$t/X.class" | grep -q real; rc=$?; rm -rf "$t"; exit $rc\n' > "$dr/$rd/M9-C/run.sh"
  prove9 C; check "a set that declares cli may drive the CLI on anything" "$?"
  # in the tier: a wrong declaration fails the set's step with its reason and the other sets run; a pass is recorded under the declared key (a change to an undeclared file runs nothing)
  local pr c2 u2; pr="$(mktemp -d)"
  printf '#!/bin/sh\necho x >> "$PROBE"\n' > "$dr/$rd/M9-P/run.sh"; printf '#!/bin/sh\necho x >> "$PROBE.u"\n' > "$dr/$rd/M9-U/run.sh"; printf 'frobnicate\n' > "$dr/$rd/M9-U/reads"
  st_reads_tier() { memo_prepare; BG_MAX=2; review_begin plain; q_run; review_end plain; }
  # (in a subshell, with a probe that is a stand-in: the real one reads scripts/gate-probe.sh, and the stand-ins of the cap checks below come later)
  rt() { ( cd "$dr" && probe_check() { return 0; }; probe_quiet_ms() { echo 4000; }; probe_cpu_ms() { echo 4000; }
           PROBE="$pr/p" ACHATES_CACHE="$pr/cache" run_tier st-reads 0 st_reads_tier </dev/null 2>&1 ); }
  out="$(rt)"; rc=$?
  [ "$rc" != 0 ] && grep -q "reads: M9-U: line 1: 'frobnicate'" <<<"$out" && [ ! -e "$pr/p.u" ]; check "a set with a wrong declaration fails its step with the reason, and its run.sh is not run" "$?"
  rm -f "${dr:?}/$rd/M9-U/reads"; rt > /dev/null; c2="$(wc -l < "$pr/p")"      # P may have passed in the first run, or been cancelled by the failure: it has run at most once
  rt > /dev/null; echo more >> "$dr/src/b.txt"; echo more >> "$dr/docs/n.md"; rt > /dev/null
  [ "$c2" -le 1 ] && [ "$(wc -l < "$pr/p")" = "$c2" ]; check "a pass of a set with a declaration is recorded, and a change to a file it does not declare does not run it again" "$?"
  u2="$(wc -l < "$pr/p.u")"; [ "$u2" = 2 ]; check "a set with no declaration ran again for the change to a file it may read (run 2, then the change to src/b.txt)" "$?"
  echo more >> "$dr/src/a.txt"; rt > /dev/null
  [ "$(wc -l < "$pr/p")" = "$((c2 + 1))" ]; check "a change to a declared file runs the set again" "$?"
  rm -rf "$pr"
  rm -rf "${dr:?}"

  # the keys of t0's Gradle steps (gradle_tree, install_key): what no test and no build reads leaves them, and what one reads changes them
  local gt f; gt="$(mktemp -d)"
  mkdir -p "$gt/frontend/x/src/main" "$gt/frontend/x/src/test" "$gt/docs/notes" "$gt/docs/runs" "$gt/docs/promise" "$gt/plan" "$gt/scripts" "$gt/lean" "$gt/gradle" \
           "$gt/tests/fixtures/review/M9-A" "$gt/tests/fixtures/review/M9-B"
  echo a > "$gt/frontend/x/src/main/A.java"; echo b > "$gt/frontend/x/src/test/ATest.java"; echo k > "$gt/frontend/x/build.gradle.kts"
  echo 'val r = "tests/fixtures/review/M9-A"' >> "$gt/frontend/x/build.gradle.kts"; echo '// tests/fixtures/review is the reviewer' >> "$gt/frontend/x/src/main/A.java"
  echo n > "$gt/docs/notes/n.md"; echo r > "$gt/docs/runs/r.md"; echo s > "$gt/docs/ir-spec.md"; echo p > "$gt/plan/M1.md"; echo c > "$gt/plan/coverage.toml"
  echo x > "$gt/scripts/x.sh"; echo l > "$gt/lean/L.lean"; echo v > "$gt/gradle/libs.versions.toml"; echo v > "$gt/versions.toml"; echo a > "$gt/tests/fixtures/review/M9-A/run.sh"
  echo b > "$gt/tests/fixtures/review/M9-B/run.sh"; echo d > "$gt/PLAN.md"; printf '**Milestone:** M1 (a)\nbody\n' > "$gt/STATUS.md"
  echo init > "$gt/scripts/gradle-reads.init.gradle"
  for f in licenses.md APPROVED.lock assumptions.md proof-templates.md same-behavior.md soundness.md; do echo promise > "$gt/docs/promise/$f"; done
  ( cd "$gt" && git init -q . )
  gk() { ( cd "$gt" && MEMO_FILES="$(tree_files "$PWD")" && MEMO_VERSIONS="v" && gradle_tree ); }
  ik() { ( cd "$gt" && MEMO_FILES="$(tree_files "$PWD")" && MEMO_VERSIONS="v" && install_key ); }
  local g0 i0; g0="$(gk)"; i0="$(ik)"
  echo more >> "$gt/docs/notes/n.md"; echo more >> "$gt/docs/runs/r.md"; echo more >> "$gt/plan/M1.md"; echo more >> "$gt/PLAN.md"; echo more >> "$gt/scripts/x.sh"
  echo more >> "$gt/tests/fixtures/review/M9-B/run.sh"; printf '**Milestone:** M1 (b)\nother body\n' > "$gt/STATUS.md"; echo new > "$gt/plan/M9.md"
  [ "$(gk)" = "$g0" ]; check "a note, a run log, the plan, the scripts, an unnamed review set and the body of STATUS.md leave the key of the Gradle steps" "$?"
  [ "$(ik)" = "$i0" ]; check "and the key of the CLI install" "$?"
  for f in APPROVED.lock assumptions.md proof-templates.md same-behavior.md soundness.md; do
    echo more >> "$gt/docs/promise/$f"; [ "$(gk)" = "$g0" ]; check "the unread promise text $f leaves the Gradle key" "$?"
  done
  echo more >> "$gt/docs/promise/licenses.md"; [ "$(gk)" != "$g0" ]; check "licenses.md changes the Gradle key" "$?"
  g0="$(gk)"; echo new > "$gt/docs/promise/new.md"; [ "$(gk)" != "$g0" ]; check "a new promise file changes the Gradle key" "$?"
  g0="$(gk)"
  [ "$( (GRADLE_LEFT_OUT+=(does-not-exist); gk) )" != "$g0" ]; check "a left-out entry with no file changes the Gradle key" "$?"
  echo more >> "$gt/scripts/gradle-reads.init.gradle"; [ "$(gk)" != "$g0" ]; check "the Gradle model init script changes the Gradle key" "$?"
  g0="$(gk)"
  local listing left_out msg expected
  left_out=$'docs/promise/assumptions.md\ndocs/notes/'
  for listing in $':x:test\tinput\tdocs/promise/assumptions.md' $':x:test\tachates.note\tdocs/notes/a.md' $':x:test\tENV\tdocs'; do
    msg="$(gradle_reads_compare "$listing" "$left_out" 2>&1)"; rc=$?
    case "$listing" in
      *$'\tdocs/promise/assumptions.md') expected="$listing"$'\tdocs/promise/assumptions.md' ;;
      *$'\tdocs/notes/a.md') expected="$listing"$'\tdocs/notes' ;;
      *) expected="$listing"$'\tdocs/promise/assumptions.md\n'"$listing"$'\tdocs/notes' ;;
    esac
    [ "$rc" != 0 ] && [ "$msg" = "$expected" ]; check "the comparison refuses equality or containment and names task, kind, path and entry: $listing" "$?"
  done
  gradle_reads_compare $':x:test\tinput\tdocs/promise/licenses.md' "$left_out"; check "the comparison accepts a path in the key" "$?"
  # named_scripts (C2-T1h): a script that a named script sources or runs is named too, to a fixed point (a cycle ends it); a comment, a name nothing matches and a
  # file nobody names are not. The copy of the proof (scratch_make) holds what the key holds: this was the failure of --prove-t0-key, a script sourced by a script a test runs.
  local nt nks s2 f2 nm nm_ok
  nt="$(mktemp -d)"
  mkdir -p "$nt/frontend/x/src/test" "$nt/scripts/sub" "$nt/scripts/hooks"
  echo '.achates-cache/' > "$nt/.gitignore"
  echo 'class A { String r = "scripts/a.sh", q = "scripts/ghost.sh"; }' > "$nt/frontend/x/src/test/ATest.java"
  cat > "$nt/scripts/a.sh" <<'NAMED'
#!/usr/bin/env bash
# scripts/d.sh is read nowhere: this line is a comment
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
. "$here/scripts/b.sh"
NAMED
  printf '%s\n' 'bash "${BASH_SOURCE[0]%/*}/c.sh" --run' > "$nt/scripts/b.sh"
  printf '%s\n' 'ls scripts/sub; bash scripts/a.sh' > "$nt/scripts/c.sh"
  echo s > "$nt/scripts/sub/s.txt"; echo d > "$nt/scripts/d.sh"; echo e > "$nt/scripts/e.sh"; echo i > "$nt/scripts/gradle-reads.init.gradle"; echo h > "$nt/scripts/hooks/h"
  printf '**Milestone:** M1 (a)\nbody\n' > "$nt/STATUS.md"
  ( cd "$nt" && git init -q . )
  nks() { ( cd "$nt" && MEMO_FILES="$(tree_files "$PWD")" && MEMO_VERSIONS=v && "$@" ); }
  nm="$(nks named_scripts)"
  [ "$nm" = $'scripts/a.sh\nscripts/b.sh\nscripts/c.sh\nscripts/sub/s.txt' ]
  check "the scripts the build reads: the one a Java source names, the ones it sources and runs (a cycle ends), a directory it lists; no comment, no missing file, no other" "$?"
  local g1; g1="$(nks gradle_tree)"; nm_ok=0
  for f2 in a.sh b.sh c.sh sub/s.txt; do
    echo more >> "$nt/scripts/$f2"; [ "$(nks gradle_tree)" != "$g1" ] || { nm_ok=1; echo "self-test: scripts/$f2 does not move the Gradle key"; }
    g1="$(nks gradle_tree)"
  done
  [ "$nm_ok" = 0 ]; check "a change of the named script, of a script it sources, of one that one runs, and of a file of a directory it lists moves the key of the Gradle steps" "$?"
  nm_ok=0
  for f2 in d.sh e.sh hooks/h; do
    echo more >> "$nt/scripts/$f2"; [ "$(nks gradle_tree)" = "$g1" ] || { nm_ok=1; echo "self-test: scripts/$f2 moves the Gradle key"; }
  done
  [ "$nm_ok" = 0 ]; check "a script only a comment names, one nobody names and one in a directory nobody names leave the key" "$?"
  s2="$(nks scratch_make "$(nks gradle_left_out)")"
  [ -f "$s2/scripts/a.sh" ] && [ -f "$s2/scripts/b.sh" ] && [ -f "$s2/scripts/c.sh" ] && [ -f "$s2/scripts/sub/s.txt" ] && [ ! -e "$s2/scripts/d.sh" ] && [ ! -e "$s2/scripts/e.sh" ] && [ ! -e "$s2/scripts/hooks/h" ]
  check "the copy of the proof holds the scripts the key holds, and not the others (the script a named script sources is in it)" "$?"
  [ -z "$s2" ] || rm -rf "${s2:?}"
  rm -rf "${nt:?}"
  # the gate's check that its Gradle build ran every Test task (M7-rerun): fabricated task lists and outcome rows, no Gradle starts
  local to to_o; to="$(mktemp -d)"
  printf ':a:gateTest\n:a:test\n:b:test\n' > "$to/tasks"
  printf ':a:gateTest\tEXECUTED\n:b:test\tNO-SOURCE\n:a:test\tEXECUTED\n' > "$to/ok"
  msg="$(check_test_outcomes "$to/tasks" "$to/ok" 2>&1)"; rc=$?
  [ "$rc" = 0 ] && [ "$msg" = $':a:gateTest\tEXECUTED\n:a:test\tEXECUTED\n:b:test\tNO-SOURCE\n3 Test tasks: 2 executed, 1 no-source' ]
  check "the Test outcome check passes EXECUTED and NO-SOURCE rows (in any order) and prints each task and the count" "$?"
  for to_o in FROM-CACHE UP-TO-DATE SKIPPED FAILED UNKNOWN; do
    printf ':a:gateTest\tEXECUTED\n:a:test\t%s\n:b:test\tNO-SOURCE\n' "$to_o" > "$to/bad"
    msg="$(check_test_outcomes "$to/tasks" "$to/bad" 2>&1)"; rc=$?
    [ "$rc" != 0 ] && [ "$msg" = "test outcomes: :a:test is $to_o, not EXECUTED or NO-SOURCE" ]
    check "the Test outcome check refuses a $to_o row and names the task" "$?"
  done
  printf ':a:gateTest\tEXECUTED\n:b:test\tNO-SOURCE\n' > "$to/bad"
  msg="$(check_test_outcomes "$to/tasks" "$to/bad" 2>&1)"; rc=$?
  [ "$rc" != 0 ] && [ "$msg" = "test outcomes: :a:test has no outcome" ]; check "the Test outcome check refuses a task of the list with no row" "$?"
  printf ':a:gateTest\tEXECUTED\n:a:test\tEXECUTED\n:b:test\tNO-SOURCE\n:c:test\tEXECUTED\n' > "$to/bad"
  msg="$(check_test_outcomes "$to/tasks" "$to/bad" 2>&1)"; rc=$?
  [ "$rc" != 0 ] && [ "$msg" = "test outcomes: :c:test is not a Test task of the graph (EXECUTED)" ]; check "the Test outcome check refuses a row for a path outside the list" "$?"
  printf ':a:gateTest\tEXECUTED\n:a:test\tEXECUTED\n:b:test\tNO-SOURCE\n:a:test\tEXECUTED\n' > "$to/bad"
  msg="$(check_test_outcomes "$to/tasks" "$to/bad" 2>&1)"; rc=$?
  [ "$rc" != 0 ] && [ "$msg" = "test outcomes: :a:test has two rows (EXECUTED, EXECUTED)" ]; check "the Test outcome check refuses a path with two rows" "$?"
  printf ':a:gateTest\tEXECUTED\n:a:test\tEXECUTED\n:b:test\n' > "$to/bad"
  msg="$(check_test_outcomes "$to/tasks" "$to/bad" 2>&1)"; rc=$?
  [ "$rc" != 0 ] && [[ "$msg" == *'test outcomes: not a row of path and outcome: :b:test'* ]]; check "the Test outcome check refuses a row that is not a path and an outcome" "$?"
  printf ':a:gateTest\n:a:test\n:a:test\n:b:test\n' > "$to/dup"
  msg="$(check_test_outcomes "$to/dup" "$to/ok" 2>&1)"; rc=$?
  [ "$rc" != 0 ] && [ "$msg" = "test outcomes: :a:test is listed twice" ]; check "the Test outcome check refuses a path listed twice" "$?"
  : > "$to/none"
  msg="$(check_test_outcomes "$to/none" "$to/ok" 2>&1)"; rc=$?
  [ "$rc" != 0 ] && [ "$msg" = "test outcomes: $to/none is missing or lists no Test task" ]; check "the Test outcome check refuses an empty list of Test tasks" "$?"
  msg="$(check_test_outcomes "$to/tasks" "$to/absent" 2>&1)"; rc=$?
  [ "$rc" != 0 ] && [ "$msg" = "test outcomes: $to/absent is missing" ]; check "the Test outcome check refuses a missing outcomes file" "$?"
  : > "$to/bad"
  msg="$(check_test_outcomes "$to/tasks" "$to/bad" 2>&1)"; rc=$?
  [ "$rc" != 0 ] && [[ "$msg" == *'test outcomes: :a:test has no outcome'* && "$msg" == *':b:test has no outcome'* ]]; check "the Test outcome check refuses an outcomes file with no row" "$?"
  rm -rf "$to"
  # the commands: the gate's Gradle build passes the switch and runs the check after the model check, t0's passes neither, and the gate's step is not a memo step
  [[ "${gradle_build[3]}" == './gradlew '*' --init-script scripts/gradle-gate.init.gradle build '*' && bash scripts/gate.sh --check-gradle-reads && bash scripts/gate.sh --check-test-outcomes && bash scripts/gate.sh --check-solo-split pool' ]]
  check "the gate's Gradle build passes the Test switch and ends with the model check, then the Test outcome check, then the solo split check" "$?"
  # the child-JVM tests (tag solo; C2-T1f): the pool leaves them out, a step of their own runs them after the pool and alone, each runs once. Fabricated trees, no Gradle starts.
  [[ "${gradle_build[3]}" == *' build -Pachates.solo=defer -x :frontend:cli:installDist && '*' && bash scripts/gate.sh --check-test-outcomes && bash scripts/gate.sh --check-solo-split pool' ]]
  check "the gate's pool build leaves out the tests tagged solo and checks that none ran" "$?"
  [[ "${gradle_and_cli[2]}" != *solo* ]]; check "t0's Gradle command passes no solo property" "$?"
  local sp sp_n sp_l1 sp_s sp_t
  sp="$(mktemp -d)"
  mkdir -p "$sp/frontend/a/src/test/java/p" "$sp/frontend/b/src/test/java/q" "$sp/frontend/a/build/test-results/test" "$sp/frontend/a/build/test-results/gateTest" "$sp/frontend/b/build/test-results/test"
  printf 'package p;\n@Tag("fast")\n@Tag("solo")\nclass ATest {}\n' > "$sp/frontend/a/src/test/java/p/ATest.java"
  printf 'package p;\n@Tag("gate")\n@Tag("solo")\nclass BTest {}\n' > "$sp/frontend/a/src/test/java/p/BTest.java"
  printf 'package p;\n@Tag("gate")\nclass CTest {}\n' > "$sp/frontend/a/src/test/java/p/CTest.java"
  printf 'package q;\n@Tag("solo")\nclass DTest {}\n' > "$sp/frontend/b/src/test/java/q/DTest.java"
  sp_x() { printf '<?xml version="1.0" encoding="UTF-8"?>\n<testsuite name="%s" tests="%s" skipped="%s" failures="0" errors="0" timestamp="2026-01-01T00:00:00" hostname="h" time="%s">\n</testsuite>\n' "$2" "$3" "$4" "$5" > "$1/TEST-$2.xml"; }
  [ "$(solo_classes "$sp")" = $':frontend:a\tp.ATest\n:frontend:a\tp.BTest\n:frontend:b\tq.DTest' ]; check "the solo classes are the tagged classes of the sources, a class without the tag is not one" "$?"
  sp_n="$(solo_command "$sp")"; rc=$?
  [ "$rc" = 0 ] && [[ "$sp_n" == './gradlew -q --no-configuration-cache --no-parallel --init-script scripts/gradle-gate.init.gradle -Pachates.solo=only :frontend:a:test :frontend:b:test -x :frontend:cli:installDist && '* ]] \
    && [[ "$sp_n" == *' && bash scripts/gate.sh --check-test-outcomes && bash scripts/gate.sh --check-solo-split only' ]]
  check "the step runs test and gateTest of each module with a solo class, one module at a time, and ends with the outcome check and the split check" "$?"
  mkdir -p "$sp/empty"; solo_command "$sp/empty" > /dev/null; [ "$?" != 0 ]; check "no tagged class: no step command" "$?"
  msg="$(check_solo_split pool "$sp" 2>&1)"; rc=$?
  [ "$rc" = 0 ] && [ "$msg" = "solo split: 3 classes tagged solo, none ran in the pool" ]; check "the pool check passes when no solo class has a result" "$?"
  sp_x "$sp/frontend/a/build/test-results/test" p.ATest 2 0 0.5
  msg="$(check_solo_split pool "$sp" 2>&1)"; rc=$?
  [ "$rc" != 0 ] && [ "$msg" = "solo split: p.ATest has results in the pool's build (test)" ]; check "the pool check refuses a solo class that ran in the pool" "$?"
  rm -f "$sp/frontend/a/build/test-results/test/TEST-p.ATest.xml"
  msg="$(check_solo_split only "$sp" 2>&1)"; rc=$?
  [ "$rc" != 0 ] && [[ "$msg" == *'solo split: p.ATest did not run'* && "$msg" == *'solo split: p.BTest did not run'* && "$msg" == *'solo split: q.DTest did not run'* ]]; check "the step check refuses a solo class that did not run" "$?"
  sp_x "$sp/frontend/a/build/test-results/test" p.ATest 2 0 0.5; sp_x "$sp/frontend/a/build/test-results/gateTest" p.BTest 3 1 1.25; sp_x "$sp/frontend/b/build/test-results/test" q.DTest 1 0 0.1
  msg="$(check_solo_split only "$sp" 2>&1)"; rc=$?
  [ "$rc" = 0 ] && [ "$msg" = $'solo: :frontend:a p.ATest tests=2 skipped=0 time=0.500s (test)\nsolo: :frontend:a p.BTest tests=3 skipped=1 time=1.250s (gateTest)\nsolo: :frontend:b q.DTest tests=1 skipped=0 time=0.100s (test)\nsolo split: 3 classes, 6 tests, each in one task, nothing else' ]; check "the step check lists each solo class once with its tests and passes" "$?"
  sp_x "$sp/frontend/a/build/test-results/test" p.CTest 1 0 0.1
  msg="$(check_solo_split only "$sp" 2>&1)"; rc=$?
  [ "$rc" != 0 ] && [[ "$msg" == *'solo split: :frontend:a test has a result of p.CTest, which is not tagged solo'* ]]; check "the step check refuses a result of a class that is not tagged solo" "$?"
  rm -f "$sp/frontend/a/build/test-results/test/TEST-p.CTest.xml"
  sp_x "$sp/frontend/a/build/test-results/gateTest" p.ATest 2 0 0.5
  msg="$(check_solo_split only "$sp" 2>&1)"; rc=$?
  [ "$rc" != 0 ] && [[ "$msg" == *'solo split: p.ATest has results in more than one task (test gateTest)'* ]]; check "the step check refuses a class with results in both tasks" "$?"
  rm -f "$sp/frontend/a/build/test-results/gateTest/TEST-p.ATest.xml"; sp_x "$sp/frontend/b/build/test-results/test" q.DTest 2 2 0.1
  msg="$(check_solo_split only "$sp" 2>&1)"; rc=$?
  [ "$rc" != 0 ] && [[ "$msg" == *'solo split: q.DTest ran no test (2 tests, 2 skipped)'* ]]; check "the step check refuses a class whose tests all skipped" "$?"
  sp_x "$sp/frontend/b/build/test-results/test" q.DTest 1 0 0.1
  mkdir -p "$sp/tests/launch/java"; printf '@Tag("solo")\nclass EOutside {}\n' > "$sp/tests/launch/java/EOutside.java"
  msg="$(check_solo_split pool "$sp" 2>&1)"; rc=$?
  [ "$rc" != 0 ] && [[ "$msg" == 'solo split: 4 files have the tag, solo_classes reads 3'* ]]; check "a class tagged outside the directories the step reads fails the check (it would run in no step)" "$?"
  rm -rf "$sp"
  sp_l1="$(declare -f tier_gate | grep -n 'bg_end "licenses of the public fixtures' | head -1 | cut -d: -f1)"
  sp_s="$(declare -f tier_gate | grep -n 'gradle child-JVM tests, alone (solo)' | head -1 | cut -d: -f1)"
  sp_t="$(declare -f tier_gate | grep -n 'review_begin timed' | head -1 | cut -d: -f1)"
  [ -n "$sp_l1" ] && [ -n "$sp_s" ] && [ -n "$sp_t" ] && [ "$sp_l1" -lt "$sp_s" ] && [ "$sp_s" -lt "$sp_t" ] && declare -f tier_gate | grep -q 'probe_stop'; check "the gate's solo step runs after the last step of the pool and before the timed sets, with the probe's sampler stopped" "$?"
  declare -f tier_gate | grep -A1 'solo_cmd="\$(solo_command)"' | grep -q 'step "gradle child-JVM tests, alone (solo)" bash -c' && ! declare -f tier_gate | grep -E 'bg_begin.*(solo)|q_add.*(solo)'; check "the gate's solo step is a foreground step, not a pool step and not a memo step" "$?"
  [[ "${gradle_and_cli[2]}" != *gradle-gate* && "${gradle_and_cli[2]}" != *check-test-outcomes* ]]; check "t0's Gradle command passes neither the Test switch nor the Test outcome check" "$?"
  declare -f tier_gate | grep -q 'BG_ALWAYS=1 bg_begin "gradle build"' && ! declare -f tier_gate | grep -q 'BG_TREE=.* bg_begin "gradle build"'; check "the gate's Gradle build step is not a memo step" "$?"
  grep -q 'withType(Test)' scripts/gradle-gate.init.gradle && grep -q 'upToDateWhen { false }' scripts/gradle-gate.init.gradle && grep -q "doNotCacheIf('the gate executes every test') { true }" scripts/gradle-gate.init.gradle
  check "the switch closes the up-to-date check and the build caches of every Test task by rule" "$?"
  for f in frontend/x/src/main/A.java frontend/x/src/test/ATest.java frontend/x/build.gradle.kts docs/ir-spec.md plan/coverage.toml lean/L.lean versions.toml gradle/libs.versions.toml tests/fixtures/review/M9-A/run.sh; do
    echo more >> "$gt/$f"; [ "$(gk)" != "$g0" ]; check "a change to $f changes the key of the Gradle steps" "$?"
    echo "$(sed '$d' "$gt/$f")" > "$gt/$f.tmp"; mv "$gt/$f.tmp" "$gt/$f"; [ "$(gk)" = "$g0" ] || { echo "(restoring $f changed the key: its last line was not the one added)"; g0="$(gk)"; }
  done
  printf '**Milestone:** M2 (b)\nother body\n' > "$gt/STATUS.md"
  [ "$(gk)" != "$g0" ]; check "the milestone of STATUS.md is in the key of the Gradle steps" "$?"
  g0="$(gk)"; echo 'x = "tests/fixtures/review"' >> "$gt/frontend/x/build.gradle.kts"; g0="$(gk)"; echo more >> "$gt/tests/fixtures/review/M9-B/run.sh"
  [ "$(gk)" != "$g0" ]; check "a build file that names the directory of the review sets puts them all in the key" "$?"
  echo more >> "$gt/docs/notes/n.md"; echo more >> "$gt/frontend/x/src/test/ATest.java"; i0="$(ik)"; echo more >> "$gt/frontend/x/src/test/ATest.java"
  [ "$(ik)" = "$i0" ]; check "a test source leaves the key of the CLI install" "$?"
  for f in frontend/x/src/main/A.java frontend/x/build.gradle.kts versions.toml gradle/libs.versions.toml; do
    i0="$(ik)"; echo more >> "$gt/$f"; [ "$(ik)" != "$i0" ]; check "a change to $f changes the key of the CLI install" "$?"
  done
  rm -rf "$gt"

  # background memo steps: they overlap, a pass is recorded, a failure fails the tier and is not recorded
  local bgm bgc bgp
  bgm="$(mktemp -d)"; bgc="$(mktemp -d)"; bgp="$(mktemp -d)"
  mkdir -p "$bgm/lean"; ( cd "$bgm" && git init -q . && echo a > f.txt && git add f.txt )
  st_bg_two() { bg_begin "bg one" bash -c ': > "$0/one.ready"; deadline=$((SECONDS + 3)); until [ -e "$0/two.ready" ]; do ((SECONDS < deadline)) || exit 124; sleep .02; done; sleep 1.5; echo x >> "$0/one"' "$bgp"
                bg_begin "bg two" bash -c ': > "$0/two.ready"; deadline=$((SECONDS + 3)); until [ -e "$0/one.ready" ]; do ((SECONDS < deadline)) || exit 124; sleep .02; done; sleep 1.5; echo x >> "$0/two"' "$bgp"
                bg_end "bg one"; bg_end "bg two"; }
  st_bg_fail() { bg_begin "bg failing" bash -c 'echo x >> "$0"; exit 3' "$bgp/fail"; step "in the foreground" true; bg_end "bg failing"; }
  st_bg_slow() { bg_begin "bg slow" sleep infinity; bg_end "bg slow"; }
  start="$(now_us)"
  ( cd "$bgm" && ACHATES_CACHE="$bgc" self_test_limit 10 run_tier st-bg 0 st_bg_two >/dev/null 2>&1 ); rc=$?
  [ "$rc" = 0 ] && [ $(( $(now_us) - start )) -lt 2800000 ] && [ "$(wc -l < "$bgp/one")" = 1 ] && [ "$(wc -l < "$bgp/two")" = 1 ]
  check "background steps run at the same time" "$?"
  ( cd "$bgm" && ACHATES_CACHE="$bgc" self_test_limit 10 run_tier st-bg 0 st_bg_two >/dev/null 2>&1 )
  [ "$(wc -l < "$bgp/one")" = 1 ]; check "a passing background step is memoized" "$?"
  out="$( cd "$bgm" && ACHATES_CACHE="$bgc" self_test_limit 10 run_tier st-bg-fail 0 st_bg_fail 2>&1 )"; rc=$?
  [ "$rc" != 0 ] && grep -q 'FAILED (3)' <<<"$out"; check "a failing background step fails the tier" "$?"
  ( cd "$bgm" && ACHATES_CACHE="$bgc" self_test_limit 10 run_tier st-bg-fail 0 st_bg_fail >/dev/null 2>&1 )
  [ "$(wc -l < "$bgp/fail")" = 2 ]; check "a failing background step is never memoized" "$?"
  start="$(now_us)"
  out="$( cd "$bgm" && ACHATES_CACHE="$bgc" self_test_limit 10 run_tier st-bg-slow 2 st_bg_slow 2>&1 )"; rc=$?
  [ "$rc" != 0 ] && grep -q 'OVER BUDGET' <<<"$out" && [ $(( $(now_us) - start )) -lt 10000000 ]
  check "a background step over the budget is killed and named" "$?"
  # P1: a pool pass is settled while another step is still running. Stop the
  # tier's shell as the supervisor does at its wall limit, then run the same
  # two keys again: the finished pass is a hit and the unfinished step is not.
  st_bg_settle_queue() {
    q_add "settled before stop" - bash -c 'echo pass >> "$0/pass"; : > "$0/pass.ready"' "$bgp"
    q_add "unfinished at stop" - bash -c 'echo start >> "$0/unfinished"; echo "$BASHPID" > "$0/unfinished.pid"; [ -e "$0/release" ] || exec /usr/bin/sleep infinity' "$bgp"
  }
  st_bg_settle_stop() { BG_MAX=2; st_bg_settle_queue; q_run; self_test_wait_file "$bgp/pass.ready"; self_test_wait_file "$bgp/unfinished.pid"; while :; do bg_pause; done; }
  st_bg_settle_finish() { BG_MAX=2; st_bg_settle_queue; q_run; bg_end "settled before stop"; bg_end "unfinished at stop"; }
  local settle_pid unfinished_pid stop_rc finish_rc
  ( cd "$bgm" && ACHATES_CACHE="$bgc" run_tier st-settle-stop 0 st_bg_settle_stop > "$bgp/settle-stop.log" 2>&1 ) & settle_pid=$!
  self_test_wait_file "$bgp/pass.ready"; self_test_wait_file "$bgp/unfinished.pid"; /usr/bin/sleep .5
  kill -TERM "$settle_pid"; wait "$settle_pid" 2>/dev/null; stop_rc=$?
  read -r unfinished_pid < "$bgp/unfinished.pid"; self_test_end_tree "$unfinished_pid"
  : > "$bgp/release"
  ( cd "$bgm" && ACHATES_CACHE="$bgc" self_test_limit 10 run_tier st-settle-finish 0 st_bg_settle_finish > "$bgp/settle-finish.log" 2>&1 ); finish_rc=$?
  [ "$stop_rc" != 0 ] && [ "$finish_rc" = 0 ] && [ "$(wc -l < "$bgp/pass")" = 1 ] && [ "$(wc -l < "$bgp/unfinished")" = 2 ]
  check "a pass finished before the tier is stopped is recorded, while a step not finished at the stop is not" "$?"
  # a pool (BG_MAX), a step that waits for another, a step cancelled when an earlier one failed
  st_bg_pool() { BG_MAX=2
                 local i; for i in 1 2 3 4; do bg_begin "pool $i" bash -c 'echo + >> "$0/pool"; : > "$0/pool-$1"; deadline=$((SECONDS + 3)); until [ -e "$0/pool-$2" ]; do ((SECONDS < deadline)) || exit 124; sleep .02; done; sleep 1.2; echo - >> "$0/pool"' "$bgp" "$i" "$((i % 2 == 1 ? i + 1 : i - 1))"; done
                 for i in 1 2 3 4; do bg_end "pool $i"; done; }
  start="$(now_us)"
  ( cd "$bgm" && ACHATES_CACHE="$bgc" self_test_limit 10 run_tier st-pool 0 st_bg_pool >/dev/null 2>&1 ); rc=$?
  [ "$rc" = 0 ] && [ "$(awk '/\+/{n++; if (n > m) m = n} /-/{n--} END{print m}' "$bgp/pool")" = 2 ] && [ $(( $(now_us) - start )) -ge 2300000 ]
  check "a pool runs at most BG_MAX steps at a time, and as many" "$?"
  st_bg_after() { BG_MAX=2
                  bg_begin "dep" bash -c 'sleep 1; echo dep >> "$0"' "$bgp/after"
                  bg_begin_after "dep" "dependent" bash -c 'echo dependent >> "$0"' "$bgp/after"
                  bg_end "dep"; bg_end "dependent"; }
  ( cd "$bgm" && ACHATES_CACHE="$bgc" self_test_limit 10 run_tier st-after 0 st_bg_after >/dev/null 2>&1 ); rc=$?
  [ "$rc" = 0 ] && [ "$(tr '\n' ' ' < "$bgp/after")" = "dep dependent " ]
  check "a step that waits for another starts when it has passed" "$?"
  st_bg_after_fail() { bg_begin "dep" bash -c 'exit 4'; bg_begin_after "dep" "dependent" bash -c 'echo ran >> "$0"' "$bgp/never"
                       bg_end "dep"; bg_end "dependent"; }
  out="$( cd "$bgm" && ACHATES_CACHE="$bgc" self_test_limit 10 run_tier st-after-fail 0 st_bg_after_fail 2>&1 )"; rc=$?
  [ "$rc" != 0 ] && [ ! -e "$bgp/never" ] && grep -q 'FAILED (4)' <<<"$out"
  check "a step that waits for a failed step never runs" "$?"
  # the queue (q_add, q_run): the step with the greatest priority (its cost and the chain that waits for it) starts first; a step waits for its dependency
  st_q_order() { BG_MAX=1
                 cost_record "q a" 1000000; cost_record "q b" 5000000; cost_record "q c" 3000000; cost_record "q d" 10000000
                 q_add "q c" - bash -c 'echo c >> "$0"' "$bgp/qorder"
                 q_add "q b" - bash -c 'echo b >> "$0"' "$bgp/qorder"
                 q_add "q d" "q a" bash -c 'echo d >> "$0"' "$bgp/qorder"
                 q_add "q a" - bash -c 'sleep 0.5; echo a >> "$0"' "$bgp/qorder"
                 q_run; local n; for n in a b c d; do bg_end "q $n"; done; }
  ( cd "$bgm" && ACHATES_CACHE="$bgc" self_test_limit 10 run_tier st-q 0 st_q_order >/dev/null 2>&1 ); rc=$?
  [ "$rc" = 0 ] && [ "$(tr '\n' ' ' < "$bgp/qorder")" = "a d b c " ]
  check "the queue starts the step with the longest chain first, and a step after its dependency" "$?"
  ( cd "$bgm" && ACHATES_CACHE="$bgc" self_test_limit 10 run_tier st-q 0 st_q_order >/dev/null 2>&1 )
  [ "$(wc -l < "$bgp/qorder")" = 4 ]; check "a queued step with a recorded pass is not started" "$?"
  st_q_fail() { BG_MAX=2; q_add "q first" - bash -c 'exit 7'; q_add "q waits" "q first" bash -c 'echo x >> "$0"' "$bgp/qnever"; q_add "q long" - bash -c 'exec -a "$0" /usr/bin/sleep infinity' "$bgp/q-long"
                q_run; bg_end "q first"; bg_end "q waits"; bg_end "q long"; }
  start="$(now_us)"
  out="$( cd "$bgm" && ACHATES_CACHE="$bgc" self_test_limit 10 run_tier st-qf 0 st_q_fail 2>&1 )"; rc=$?
  [ "$rc" != 0 ] && [ ! -e "$bgp/qnever" ] && grep -q 'FAILED (7)' <<<"$out" && [ $(( $(now_us) - start )) -lt 10000000 ]
  check "a queue stops at the first failure, and the step that waited for it never runs" "$?"
  for _ in 1 2 3 4 5 6 7 8 9 10; do pgrep -f "$bgp/q-long" > /dev/null || break; sleep 0.2; done
  st_q_finish_started() { BG_MAX=2
                          q_add "q finish failure" - bash -c 'sleep .2; exit 8'
                          q_add "q already started" - bash -c 'echo start >> "$0"; sleep .7; echo finish >> "$0"' "$bgp/q-finish"
                          q_add "q not started" - bash -c 'echo ran >> "$0"' "$bgp/q-not-started"
                          Q_FINISH_STARTED=1 q_run
                          bg_end "q finish failure"; bg_end "q already started"; bg_end "q not started"; }
  out="$( cd "$bgm" && ACHATES_CACHE="$bgc" self_test_limit 10 run_tier st-q-finish 0 st_q_finish_started 2>&1 )"; rc=$?
  [ "$rc" != 0 ] && [ "$(tr '\n' ' ' < "$bgp/q-finish")" = "start finish " ] && [ ! -e "$bgp/q-not-started" ] \
    && grep -q 'q finish failure.*FAILED (8)' <<<"$out" && grep -q 'q already started.*ok' <<<"$out"
  check "the deep-review queue finishes already-started steps after a failure and starts no new one" "$?"
  local costs; costs="$(mktemp)"; printf 'q listed\t77\n' > "$costs"
  ( cd "$bgm" && ACHATES_CACHE="$bgc" GATE_COSTS_FILE="$costs" bash -c '. "$0/scripts/memo.sh"; eval "$1"; DEFAULT_COST_S=30
      step_cost "q listed"; step_cost "q unlisted"; cost_record "q listed" 5000000; step_cost "q listed"; cost_record "q listed" 99000000; step_cost "q listed"' "$OLDPWD" "$(declare -f cost_file step_cost cost_record)" ) > "$bgp/costs"
  [ "$(tr '\n' ' ' < "$bgp/costs")" = "77 30 77 99 " ]; check "a step's expected cost is the larger of its last time and the table's line, else 30 s" "$?"
  rm -f "$costs"
  st_bg_early() { bg_begin "bg slow first" sleep infinity; bg_begin "bg fails early" bash -c 'exit 6'; bg_end "bg slow first"; bg_end "bg fails early"; }
  start="$(now_us)"
  out="$( cd "$bgm" && ACHATES_CACHE="$bgc" self_test_limit 10 run_tier st-early 0 st_bg_early 2>&1 )"; rc=$?
  [ "$rc" != 0 ] && grep -q 'FAILED (6)' <<<"$out" && grep -q 'cancelled' <<<"$out" && [ $(( $(now_us) - start )) -lt 10000000 ]
  check "a failure is reported when it happens, and the steps before it in the order are not waited for" "$?"
  st_bg_cancel() { bg_begin "bg long" bash -c 'exec -a "$0" /usr/bin/sleep infinity' "$bgp/bg-long"; bg_begin "bg fails" bash -c 'exit 5'; bg_end "bg fails"; bg_end "bg long"; }
  start="$(now_us)"
  out="$( cd "$bgm" && ACHATES_CACHE="$bgc" self_test_limit 10 run_tier st-cancel 0 st_bg_cancel 2>&1 )"; rc=$?
  [ "$rc" != 0 ] && grep -q 'cancelled' <<<"$out" && [ $(( $(now_us) - start )) -lt 10000000 ]
  rc=$?; for _ in 1 2 3 4 5 6 7 8 9 10; do pgrep -f "$bgp/bg-long" > /dev/null || break; sleep 0.2; done   # the killed process is on its way out
  [ "$rc" = 0 ] && ! pgrep -f "$bgp/bg-long" > /dev/null
  check "a step still running when an earlier one failed is killed and named" "$?"
  st_bg_always() { bg_begin_always "bg always" bash -c 'echo x >> "$0"' "$bgp/always"; bg_end "bg always"; }
  ( cd "$bgm" && ACHATES_CACHE="$bgc" self_test_limit 10 run_tier st-always 0 st_bg_always >/dev/null 2>&1 )
  ( cd "$bgm" && ACHATES_CACHE="$bgc" self_test_limit 10 run_tier st-always 0 st_bg_always >/dev/null 2>&1 )
  [ "$(wc -l < "$bgp/always")" = 2 ]; check "a background step that always runs is not skipped by a recorded pass" "$?"
  # the probe and the factor (M3-T13c): the real probe runs, and its committed quiet CPU belongs to its files
  probe_check; check "the quiet CPU committed for the probe is a number measured for the probe's files" "$?"
  local pms poison program; poison="$(mktemp -d)"
  printf 'exit 79\n' > "$poison/bash-env"
  for program in bash env java javac lean cat sha256sum cut mktemp rm awk sed; do
    printf '#!/usr/bin/bash\nexit 78\n' > "$poison/$program"; chmod +x "$poison/$program"
  done
  pms="$(PATH="$poison" BASH_ENV="$poison/bash-env" JAVA_TOOL_OPTIONS=-UnknownAchatesOption JDK_JAVA_OPTIONS=-UnknownAchatesOption _JAVA_OPTIONS=-UnknownAchatesOption probe_cpu_ms)" && [[ "$pms" =~ ^[1-9][0-9]*$ ]]
  check "the real probe ignores hostile PATH, BASH_ENV and JVM option variables and reports its CPU" "$?"
  rm -rf "$poison"
  local gcf; gcf="$GATE_COSTS_FILE"; GATE_COSTS_FILE="$(mktemp)"
  printf 'probe quiet cpu\t2000\t0000000000000000\n' > "$GATE_COSTS_FILE"; ! probe_check; check "a quiet CPU recorded for other files than the probe's is refused" "$?"
  printf 'x\t1\n' > "$GATE_COSTS_FILE"; ! probe_check; check "a missing quiet CPU is refused" "$?"
  rm -f "$GATE_COSTS_FILE"; GATE_COSTS_FILE="$gcf"
  # from here the probe is a fake: probe_cpu_ms prints $FAKE_PROBE_MS (after a short wait) and fails when it is "fail"; the quiet CPU is 4000
  probe_check() { return 0; }
  probe_quiet_ms() { echo 4000; }
  probe_cpu_ms() { sleep 0.05; [ "$FAKE_PROBE_MS" != fail ] && echo "$FAKE_PROBE_MS"; }
  [ "$(cap_judged_ms 90000 1000)" -gt 60000 ] && [ "$(cap_judged_ms 90000 2000)" -le 60000 ]
  check "a set of 90 CPU s is over the cap of 60 at factor 1 and under it at factor 2" "$?"
  local plog; plog="$(mktemp)"
  echo "100 200 8000" > "$plog"; [ "$(probe_factor_milli "$plog" 150 160)" = 2000 ]; check "a reading of twice the quiet CPU is factor 2" "$?"
  echo "100 200 2000" > "$plog"; [ "$(probe_factor_milli "$plog" 150 160)" = 1000 ]; check "a reading below the quiet CPU counts as factor 1" "$?"
  printf '100 200 12000\n300 400 6000\n500 600 20000\n' > "$plog"
  [ "$(probe_factor_milli "$plog" 150 350)" = 1500 ] && [ -z "$(probe_factor_milli "$plog" 700 800)" ] && [ -z "$(probe_factor_milli "$plog" 201 299)" ]
  check "a set is judged by the lowest factor of the readings that overlap its run, and by none when none does" "$?"
  rm -f "$plog"
  # integrated: a step that burns CPU, with a cap of half of what it used when calibrated: over at factor 1, under at factor 4 (the margin of 2
  # each way is for the load of the host: the CPU of the same loop varies with it)
  local burn='for ((i = 0; i < 400000; i++)); do :; done' cal capms ctmp; ctmp="$(mktemp)"
  ( bash -c "$burn"; cpu_record "$ctmp" ); read -r cal < "$ctmp"; rm -f "$ctmp"; capms=$(( cal / 2 + 1 ))
  # Keep the set alive until the sampler publishes a reading or failure. A sleep
  # cannot guarantee that a reading overlaps the set on a busy host (Ξ1).
  st_burn() { BG_CPU_CAP_MS="$capms" bg_begin "burn $BURN" bash -c "$burn"'
    deadline=$((SECONDS + 20))
    until [[ -s "$1/probe.log" || -s "$1/probe.fail" ]]; do
      ((SECONDS < deadline)) || exit 124
      /usr/bin/sleep .02
    done' burn "$CONTROL/pool"; bg_end "burn $BURN"; }
  st_burn_after() { BG_PROBE_AFTER=1 BG_CPU_CAP_MS="$capms" bg_begin "burn $BURN" bash -c "$burn; sleep 0.4"; bg_end "burn $BURN"; }
  local pm; pm="$(mktemp -d)"
  FAKE_PROBE_MS=4000; BURN=st-burn1 out="$( cd "$bgm" && ACHATES_CACHE="$pm" run_tier st-burn1 0 st_burn 2>&1 )"; rc=$?
  [ "$rc" != 0 ] && grep -Eq '^burn [a-z0-9-]+ +OVER CAP +[0-9.]+ +none +[0-9.]+ +1\.00 +[0-9.]+ +[-0-9/ms]+$' <<<"$out"
  check "a set over its cap with a probe at its quiet CPU (factor 1) fails with OVER CAP, and the row shows the CPU, the factor and the judged CPU" "$?"
  FAKE_PROBE_MS=16000; BURN=st-burn4 out="$( cd "$bgm" && ACHATES_CACHE="$pm" run_tier st-burn4 0 st_burn 2>&1 )"; rc=$?
  [ "$rc" = 0 ] && grep -Eq '^burn [a-z0-9-]+ +ok +[0-9.]+ +none +[0-9.]+ +4\.00 +[0-9.]+ +[-0-9/ms]+$' <<<"$out" && grep -Eq '^ +at +[0-9.]+ +took +[0-9.]+ +cpu +16\.0 +factor 4\.00$' <<<"$out"
  check "the same set with a probe at four times its quiet CPU (factor 4) passes, and the table prints the probe's readings" "$?"
  FAKE_PROBE_MS=1000; BURN=st-burnlow out="$( cd "$bgm" && ACHATES_CACHE="$pm" run_tier st-burnlow 0 st_burn 2>&1 )"; rc=$?
  [ "$rc" != 0 ] && grep -Eq '^burn [a-z0-9-]+ +OVER CAP .* 1\.00 ' <<<"$out"
  check "a probe that reads below its quiet CPU counts as factor 1: the set fails" "$?"
  FAKE_PROBE_MS=fail; BURN=st-burnfail out="$( cd "$bgm" && ACHATES_CACHE="$pm" run_tier st-burnfail 0 st_burn 2>&1 )"; rc=$?
  [ "$rc" != 0 ] && grep -Eq '^probe +FAILED' <<<"$out"
  check "a probe that fails fails the tier, a set under its cap or not" "$?"
  FAKE_PROBE_MS=16000; BURN=st-burnafter out="$( cd "$bgm" && ACHATES_CACHE="$pm" run_tier st-burnafter 0 st_burn_after 2>&1 )"; rc=$?
  [ "$rc" = 0 ] && grep -Eq '^burn [a-z0-9-]+ +ok .* 4\.00 ' <<<"$out"
  check "a set that ran alone is judged by one reading right after it, taken when it is over its cap" "$?"
  FAKE_PROBE_MS=fail; BURN=st-afterfail out="$( cd "$bgm" && ACHATES_CACHE="$pm" run_tier st-afterfail 0 st_burn_after 2>&1 )"; rc=$?
  [ "$rc" != 0 ] && grep -Eq '^probe +FAILED' <<<"$out"
  check "the probe that fails after a set that ran alone fails the tier" "$?"
  rm -rf "$pm"; FAKE_PROBE_MS=4000
  # the throttling in a set's row (M4-T12): a stand-in cpu.stat that the step itself moves from 5 and 1000 us to 12 and 251000 us; no file: "-"
  local cs; cs="$(mktemp)"; pm="$(mktemp -d)"
  printf 'usage_usec 1\nnr_periods 100\nnr_throttled 5\nthrottled_usec 1000\nnr_bursts 0\n' > "$cs"
  [ "$(GATE_CPU_STAT="$cs" throttle_read)" = "5 1000" ] && [ -z "$(GATE_CPU_STAT=/nonexistent/cpu.stat throttle_read)" ] && [ -z "$(printf 'nr_throttled 3\n' > "$cs.bad"; GATE_CPU_STAT="$cs.bad" throttle_read)" ]
  check "the throttling is read from nr_throttled and throttled_usec of cpu.stat, and from nothing without the file or a key" "$?"
  printf '5 1000\n' > "$cs.0"; printf '12 251000\n' > "$cs.1"; : > "$cs.2"
  [ "$(throttle_col "$cs.0" "$cs.1")" = "7/250ms" ] && [ "$(throttle_col "$cs.0" "$cs.2")" = "-" ] && [ "$(throttle_col "$cs.2" "$cs.1")" = "-" ] && [ "$(throttle_col "$cs.0" "$cs.none")" = "-" ]
  check "the change over a run is told as periods and milliseconds, and as - when a reading is missing" "$?"
  st_thr() { BG_CPU_CAP_MS=100000 bg_begin "thr $BURN" bash -c 'printf "nr_throttled 12\nthrottled_usec 251000\n" > "$0"' "$cs"; bg_end "thr $BURN"; }
  FAKE_PROBE_MS=4000; BURN=st-thr out="$( cd "$bgm" && ACHATES_CACHE="$pm" GATE_CPU_STAT="$cs" run_tier st-thr 0 st_thr 2>&1 )"; rc=$?
  [ "$rc" = 0 ] && grep -Eq '^thr [a-z0-9-]+ +ok .* 7/250ms$' <<<"$out" && grep -Eq '^tier st-thr: step .* judged +throttled$' <<<"$out"
  check "a set's row shows the change of nr_throttled and throttled_usec over its run" "$?"
  BURN=st-nothr out="$( cd "$bgm" && ACHATES_CACHE="$pm" GATE_CPU_STAT=/nonexistent/cpu.stat run_tier st-nothr 0 st_thr 2>&1 )"; rc=$?
  [ "$rc" = 0 ] && grep -Eq '^thr [a-z0-9-]+ +ok .* +-$' <<<"$out"
  check "without cpu.stat a set's row shows - for the throttling" "$?"
  rm -rf "$pm" "$cs" "$cs".*
  # the CPU cap (M2-T13): a step over it fails with OVER CAP and the row shows its CPU; one under it passes; an over-cap pass is not memoized
  st_cap_over() { CAP_POOL="$CONTROL/pool" BG_CPU_CAP_MS=300 bg_begin "cap over" bash -c 'for ((i = 0; i < 3000000; i++)); do :; done; echo x >> "$0"
    deadline=$((SECONDS + 20))
    until [[ -s "$CAP_POOL/probe.log" || -s "$CAP_POOL/probe.fail" ]]; do
      ((SECONDS < deadline)) || exit 124
      /usr/bin/sleep .02
    done' "$bgp/cap"; bg_end "cap over"; }
  st_cap_under() { BG_CPU_CAP_MS=100000 bg_begin "cap under" bash -c 'echo x >> "$0"' "$bgp/cap-under"; bg_end "cap under"; }
  out="$( cd "$bgm" && ACHATES_CACHE="$bgc" run_tier st-cap-over 0 st_cap_over 2>&1 )"; rc=$?
  [ "$rc" != 0 ] && grep -Eq '^cap over +OVER CAP +[0-9.]+ +none +[0-9]+\.[0-9] +1\.00 +[0-9]+\.[0-9] +[-0-9/ms]+$' <<<"$out"
  check "a step over its CPU cap fails with OVER CAP and the row shows its CPU" "$?"
  ( cd "$bgm" && ACHATES_CACHE="$bgc" run_tier st-cap-over 0 st_cap_over >/dev/null 2>&1 )
  [ "$(wc -l < "$bgp/cap")" = 2 ]; check "a step that passed over its CPU cap is not memoized" "$?"
  out="$( cd "$bgm" && ACHATES_CACHE="$bgc" run_tier st-cap-under 0 st_cap_under 2>&1 )"; rc=$?
  [ "$rc" = 0 ] && grep -Eq '^cap under +ok +' <<<"$out" && ! grep -q 'OVER CAP' <<<"$out"
  check "a step under its CPU cap passes" "$?"
  grep -q '^REVIEW_CPU_CAP_MS=60000$' scripts/gate.sh && grep -q 'BG_CPU_CAP_MS="\$REVIEW_CPU_CAP_MS"' scripts/gate.sh
  check "every review set runs under the cap of 60 CPU seconds" "$?"
  rm -rf "$bgm" "$bgc" "$bgp"
  bash scripts/build-generated.sh --self-test > /dev/null; check "build-generated.sh memoizes each package by its files, the runtime and the fixpoint check's files" "$?"
  bash scripts/determinism.sh --self-test > /dev/null; check "determinism.sh checks only the directories with a fixture with no record, each fixture keyed by its sources, class files, listing, the other fixtures of its directory and the CLI's build" "$?"
  bash scripts/gen-step.sh --self-test > /dev/null; check "gen-step.sh runs the generator step under nice (and ionice), records its seed, count and chunk (default five), resumes on the recorded seed and stops its whole process group on SIGTERM" "$?"
  bash scripts/generated-tv-sem.sh --self-test > /dev/null; check "generated-tv-sem.sh runs separate sem-diff and tv rows over every exact package, memoizes each passing unit only, reports progress and keeps sem-diff results and tv passes across tv failures or a stopped tv run" "$?"
  bash scripts/fetch-sv-benchmarks.sh --self-test > /dev/null; check "fetch-sv-benchmarks.sh fetches the pinned commit of versions.toml with java/, LICENSES/, .reuse/ and debian/ (the files that state licenses by path) and the root files and not a directory that is not asked for, reads a checkout that is at the commit without fetching, fetches a new pin and refuses a short one" "$?"
  bash scripts/exec-keywords.sh --self-test > /dev/null; check "exec-keywords.sh reads every word of AchatesExec and the code (not comments or strings) of AchatesProof and ProofRegression, and cannot be hidden from by a character literal, a nested comment or an escape" "$?"
  bash scripts/audit-axioms.sh --self-test > /dev/null; check "audit-axioms.sh refuses sorryAx and any axiom outside propext, Classical.choice and Quot.sound by declaration, and lists the bv_decide certificate axioms (by name and by certificate type, M8-T4c) apart" "$?"
  bash scripts/lake.sh env lean --run ../scripts/check_statements.lean --self-test | bash scripts/audit-axioms.sh > /dev/null
  check "check_statements.lean keeps the module in two private declarations of one user name, and audit-axioms.sh accepts the two distinct records" "$?"
  bash scripts/proof-models.sh --self-test > /dev/null; check "proof-models.sh writes the models from the golden IR and manifest, keeps an import of a module of the library as written, and refuses another import, and --check refuses a hand edit, a stale model, a foreign file, a missing or misnamed golden" "$?"
  bash scripts/lake.sh --self-test > /dev/null; check "lake.sh, the one way Lake runs, refuses a lean/lakefile.lean (a file, a link, a dangling link), a configuration file that is no regular file byte-equal to its copy under BuildConfig/ and a tracked entry under lean/.lake before Lake starts (a stand-in lake is never called), calls lake with the exact arguments in lean/ or in the package -C names, and its census finds no other lake or lean command in command position (M8-T5p)" "$?"
  bash scripts/proof-suite.sh --self-test > /dev/null; check "proof-suite.sh, the one definition of the suite, lists the root and every file under lean/ProofRegression/ (Models/ included) as files and as modules, the SOURCE of a model apart, the same rule for a library, and refuses a file that is no module name" "$?"
  bash scripts/check-proof-statements.sh --self-test > /dev/null; check "check-proof-statements.sh refuses a statement without the attribute, a template the doc lacks, a fingerprint that differs, a theorem without a witness and a witness naming no theorem, does not count the realized names the listing leaves out, holds the schemas and fingerprints of the built library to the doc by value (a changed byte, a missing, repeated or extra schema, a table value that differs: each refused by name), judges a statement by provenance, not by name, and refuses at the source level (before any build), through the library's parser and allow-list, each plant of the note's table and each spelling of the former deny lists (a command, an attribute plain, local, scoped and quoted, an option), an import root outside the four, a cycle and a missing suite import, while it admits the two options and the models of an emitter golden" "$?"
  bash scripts/proofs.sh --self-test > /dev/null; check "proofs.sh runs the validation check for every generated model, stops on its first refusal and refuses the kernel replay plant without a memo" "$?"
  bash scripts/tv-build.sh --self-test > /dev/null; check "tv-build.sh replays the library once before its fixture packages, holds its build digest fixed, validates and audits Ir/Tv, stops on a validation refusal, summarizes uncovered kinds, memoizes every pass under its inputs and names a failed package" "$?"
  bash scripts/sem-sentences.sh --self-test > /dev/null; check "sem-sentences.sh derives node and admitted-row keys from the IR spec tables, names a missing citation and checks every citation's quoted words in its section" "$?"

  # the check of the public fixtures' licenses (M4-T8a), on a stand-in tree: a program whose license file and SOURCE.md agree passes, and each way to disagree fails
  local lc lcrc; lc="$(mktemp -d)"
  lcrun() { ACHATES_NO_REBUILD=1 bin/achates licenses check --root "$lc" > "$lc/out.txt" 2>&1; lcrc=$?; }
  lcraw() { # <name> <license file name or -> <license text file or -> <whole SOURCE.md text or ->
    mkdir -p "$lc/tests/fixtures/public/s/$1"
    if [ "$2" != - ]; then cp "$3" "$lc/tests/fixtures/public/s/$1/$2"; fi
    if [ "$4" != - ]; then printf '%s\n' "$4" > "$lc/tests/fixtures/public/s/$1/SOURCE.md"; fi
  }
  # <name> <license file name or -> <license text file or -> <the licensing lines or -> [the statement lines of the record of what rule 3 read]: a SOURCE.md with the record (M4-T8d)
  lcprog() {
    local name="$1" licfile="$2" licsrc="$3" md=-
    if [ "$4" != - ]; then
      md="# $name"$'\n\n''An SV-COMP task, adapted by `achates adapt` (M4-T8b; `docs/fixture-format.md` section 13).'$'\n\n'
      md="$md- Upstream: https://example.org/sv-benchmarks"$'\n'"- Commit: 0000000000000000000000000000000000000000"$'\n'"- Path: java/s/$name/Main.java"$'\n'"$4"$'\n'
      md="$md- License files: \`$licfile\` (upstream \`java/s/$licfile\`)"$'\n'"- Task: \`$name\`, in the set \`s\`; the class is \`$name\` in the package \`s\`."$'\n\n'
      md="$md"'## What was adapted'$'\n\n''1. A header of the fixture (`source`, `feature`, `compilers`, `milestone`), a note and the line `package s;` were added at the top.'$'\n''2. The import of `org.sosy_lab.sv_benchmarks.Verifier` was removed.'$'\n''3. `main(String[] args)` is `entry()`. The program calls no `Verifier.nondet*`.'$'\n''4. 0 `assert` statement(s) became `{ if (!(c)) throw new AssertionError(m); }`: a failed assertion is an `AssertionError` that leaves `entry`.'$'\n''5. 0 `Verifier.assume(c);` call(s) became `{ if (!(c)) return; }`.'$'\n\n'"## What rule 3 read"$'\n\n''`licenses.md` rule 3: the texts read for the copied files, and each statement or entry in them that names a license no covering license file states, with the case that let it through.'$'\n\n'"- Rule 3 read: \`README.md\`"
      shift 4
      local l; for l in "$@"; do md="$md"$'\n'"$l"; done
    fi
    lcraw "$name" "$licfile" "$licsrc" "$md"
  }
  lcrun; [ "$lcrc" = 0 ]; check "the licenses check passes where there are no public fixtures" "$?"
  lcprog Good LICENSE frontend/license/src/main/resources/spdx/text/MIT.txt "- SPDX: MIT"
  lcrun; [ "$lcrc" = 0 ] && grep -q 'ok   tests/fixtures/public/s/Good (MIT)' "$lc/out.txt"; check "the licenses check passes a program with its license file and a SOURCE.md that names it" "$?"
  lcprog Bad1 - - "- SPDX: MIT"
  lcrun; [ "$lcrc" = 1 ] && grep -q 'FAIL tests/fixtures/public/s/Bad1: no license file' "$lc/out.txt"; check "the licenses check fails a program with no license file" "$?"
  rm -rf "$lc/tests/fixtures/public/s/Bad1"
  lcprog Bad2 LICENSE frontend/license/src/main/resources/spdx/text/MIT.txt -
  lcrun; [ "$lcrc" = 1 ] && grep -q 'FAIL tests/fixtures/public/s/Bad2: no SOURCE.md' "$lc/out.txt"; check "the licenses check fails a program with no SOURCE.md" "$?"
  rm -rf "$lc/tests/fixtures/public/s/Bad2"
  lcprog Bad3 LICENSE frontend/license/src/main/resources/spdx/text/MIT.txt "- SPDX: ISC"
  lcrun; [ "$lcrc" = 1 ] && grep -q 'FAIL tests/fixtures/public/s/Bad3: SOURCE.md names ISC' "$lc/out.txt"; check "the licenses check fails a SOURCE.md that names another license than the file" "$?"
  rm -rf "$lc/tests/fixtures/public/s/Bad3"
  lcprog Bad4 LICENSE frontend/license/src/main/resources/spdx/text/MIT.txt "- SPDX: GPL-2.0-only"
  lcrun; [ "$lcrc" = 1 ] && grep -q 'GPL-2.0-only is not on the allowlist' "$lc/out.txt"; check "the licenses check fails a SOURCE.md that names a license off the allowlist" "$?"
  rm -rf "$lc/tests/fixtures/public/s/Bad4"
  printf 'All rights reserved.\n' > "$lc/notmit.txt"
  lcprog Bad5 LICENSE "$lc/notmit.txt" "- SPDX: MIT"
  lcrun; [ "$lcrc" = 1 ] && grep -q 'FAIL tests/fixtures/public/s/Bad5: LICENSE: the text matches no listed license' "$lc/out.txt"; check "the licenses check fails a license file that the matcher does not decide" "$?"
  rm -rf "$lc/tests/fixtures/public/s/Bad5"
  # the record of what rule 3 read (M4-T8d): it must be there, name only the three cases, and each case must show what it requires
  local mit=frontend/license/src/main/resources/spdx/text/MIT.txt
  local share='- Rule 3 statement: `README.md`, line 51, share of the tree, at its root: "Most of the programs are under an open-source license such as Apache 2.0 or GPL." (read with ["### License"])'
  lcprog Good2 LICENSE "$mit" "- SPDX: MIT" "$share"
  lcrun; [ "$lcrc" = 0 ] && grep -q 'ok   tests/fixtures/public/s/Good2 (MIT)' "$lc/out.txt"; check "the licenses check passes a record with a case-1 statement of a README at the root" "$?"
  rm -rf "$lc/tests/fixtures/public/s/Good2"
  lcraw Bad6 LICENSE "$mit" "- SPDX: MIT"
  lcrun; [ "$lcrc" = 1 ] && grep -q 'FAIL tests/fixtures/public/s/Bad6: SOURCE.md: no record of what rule 3 read' "$lc/out.txt"; check "the licenses check fails a SOURCE.md without the record of what rule 3 read" "$?"
  rm -rf "$lc/tests/fixtures/public/s/Bad6"
  lcprog Bad7 LICENSE "$mit" "- SPDX: MIT" "${share/share of the tree, at its root/covered by the license files}"
  lcrun; [ "$lcrc" = 1 ] && grep -q 'FAIL tests/fixtures/public/s/Bad7: SOURCE.md: a statement line is not of the form' "$lc/out.txt"; check "the licenses check fails a statement whose case is not one of the three" "$?"
  rm -rf "$lc/tests/fixtures/public/s/Bad7"
  lcprog Bad8 LICENSE "$mit" "- SPDX: MIT" "${share/\`README.md\`/\`java/s/README.md\`}"
  lcrun; [ "$lcrc" = 1 ] && grep -q 'Bad8: SOURCE.md: java/s/README.md line 51: a share of the tree, at its root, from a text that is not at the root' "$lc/out.txt"; check "the licenses check fails a case-1 line from a README below the root" "$?"
  rm -rf "$lc/tests/fixtures/public/s/Bad8"
  lcprog Bad9 LICENSE "$mit" "- SPDX: MIT" "${share/Most of the programs/Most of the programs in this repository}"
  lcrun; [ "$lcrc" = 1 ] && grep -q 'Bad9: SOURCE.md: README.md line 51: a share of the tree, at its root, but the statement has the word' "$lc/out.txt"; check "the licenses check fails a case-1 line with a word that points or bounds (this)" "$?"
  rm -rf "$lc/tests/fixtures/public/s/Bad9"
  lcprog Bad10 LICENSE "$mit" "- SPDX: MIT" '- Rule 3 statement: `README.md`, line 3, paths that hold none of the files ["java/s/Bad10"]: "The programs in java/s/Bad10 are under the GPL." (read with [])'
  lcrun; [ "$lcrc" = 1 ] && grep -q "Bad10: SOURCE.md: README.md line 3: the recorded path 'java/s/Bad10' holds the copied file" "$lc/out.txt"; check "the licenses check fails a case-2 path that holds the copied file" "$?"
  rm -rf "$lc/tests/fixtures/public/s/Bad10"
  rm -rf "$lc"

  # the key of `make check-roles` (roles_tree): the two commits and the table and script it reads, not the working tree
  local rr; rr="$(mktemp -d)"; mkdir -p "$rr/agents" "$rr/scripts"; echo a > "$rr/agents/paths.toml"; echo s > "$rr/scripts/check-role-paths.sh"; echo m > "$rr/Makefile"
  ( cd "$rr" && git init -q -b main . && git add -A && git -c user.name=t -c user.email=t@t commit -qm one )
  rk() { ( cd "$rr" && roles_tree ); }
  local r0; r0="$(rk)"; echo untracked > "$rr/notes.txt"
  [ "$(rk)" = "$r0" ]; check "the key of check-roles ignores the working tree" "$?"
  ( cd "$rr" && git add -A && git -c user.name=t -c user.email=t@t commit -qm two ); [ "$(rk)" != "$r0" ]; check "a new commit changes the key of check-roles" "$?"
  r0="$(rk)"; echo b >> "$rr/agents/paths.toml"; [ "$(rk)" != "$r0" ]; check "the table of role paths is in the key of check-roles" "$?"
  rm -rf "$rr"

  # the key of the `proofs` step (proofs_tree; M8-T5p, decision "M8-T5b", round 8, items 74 and 78): a function of every byte of lean/ but lean/.lake as the walk finds it
  # (git consulted for nothing), of the scripts, the doc and the Makefile it reads, the goldens the models name, the install key and the tool versions; nothing else.
  local pt; pt="$(mktemp -d)"; mkdir -p "$pt/scripts" "$pt/lean/ProofRegression/Models/java/spec/Gcd" "$pt/lean/AchatesProof/BuildConfig" "$pt/lean/AchatesExec" "$pt/docs/promise" "$pt/docs/notes" \
    "$pt/frontend/x" "$pt/tests/fixtures/expected/ir/javac/java/spec" "$pt/tests/fixtures/expected/manifest/javac/java/spec"
  cp scripts/proof-models.sh "$pt/scripts/proof-models.sh"; cp scripts/proof-suite.sh "$pt/scripts/proof-suite.sh"
  mkdir -p "$pt/lean/ProofRegression/Sub"
  local pf; for pf in lean/ProofRegression/T.lean lean/ProofRegression/Sub/Deep.lean lean/ProofRegression/Models/java/spec/Gcd/Funs.lean lean/ProofRegression/Models/java/spec/Gcd/Ir.lean lean/ProofRegression/Models/java/spec/Gcd/Tv.lean lean/ProofRegression/Models/Loose.lean lean/ProofRegression.lean lean/AchatesProof/A.lean lean/AchatesProof.lean lean/AchatesExec/E.lean lean/AchatesExec.lean lean/lakefile.toml \
      lean/lake-manifest.json lean/lean-toolchain lean/AchatesProof/BuildConfig/lakefile.toml scripts/lake.sh scripts/scan_sources.lean scripts/check_statements.lean scripts/audit-axioms.sh scripts/check-proof-statements.sh scripts/proofs.sh \
      docs/promise/proof-templates.md Makefile docs/notes/n.md frontend/x/A.java tests/fixtures/expected/ir/javac/java/spec/Other.ir.json; do echo "$pf" > "$pt/$pf"; done
  printf 'ir tests/fixtures/expected/ir/javac/java/spec/Gcd.ir.json\nmanifest tests/fixtures/expected/manifest/javac/java/spec/Gcd.manifest.json\n' > "$pt/lean/ProofRegression/Models/java/spec/Gcd/SOURCE"
  echo ir > "$pt/tests/fixtures/expected/ir/javac/java/spec/Gcd.ir.json"; echo mf > "$pt/tests/fixtures/expected/manifest/javac/java/spec/Gcd.manifest.json"
  # The second opinion's F2: a repository in which an ignore file inside the suite root names a module (`Hidden.lean`) and a regular file of that name is there. Git lists
  # neither it nor anything to say it exists (it is a file of the pushed branch only if forced); Lake builds it. The key must read it.
  printf 'Hidden\nHidden.lean\n' > "$pt/lean/ProofRegression/.gitignore"; echo 'theorem hidden : True := trivial' > "$pt/lean/ProofRegression/Hidden.lean"
  ( cd "$pt" && git init -q -b main . && git add -A && git -c user.name=t -c user.email=t@t commit -qm one )
  [ "$(cd "$pt" && git ls-files -o -i --exclude-standard lean/ProofRegression/Hidden.lean)" = lean/ProofRegression/Hidden.lean ] && [ -z "$(cd "$pt" && git ls-files lean/ProofRegression/Hidden.lean)" ]; check "the plant of the key: lean/ProofRegression/Hidden.lean is a regular file that git ignores and does not track" "$?"
  pk() { ( cd "$pt" && MEMO_VERSIONS="${PK_VERSIONS:-v1}" INSTALL_KEY="${PK_INSTALL:-ik1}" proofs_tree ); }
  local p0 p1; p0="$(pk)"
  [ -n "$p0" ] && [ "$(pk)" = "$p0" ]; check "the key of proofs is the same twice on one tree" "$?"
  for pf in lean/ProofRegression/T.lean lean/ProofRegression/Sub/Deep.lean lean/ProofRegression/Models/java/spec/Gcd/Funs.lean lean/ProofRegression/Models/java/spec/Gcd/Ir.lean lean/ProofRegression/Models/java/spec/Gcd/Tv.lean lean/ProofRegression/Models/Loose.lean lean/ProofRegression.lean lean/AchatesProof/A.lean lean/AchatesProof.lean lean/AchatesExec/E.lean lean/AchatesExec.lean lean/lakefile.toml lean/lake-manifest.json \
      lean/lean-toolchain lean/AchatesProof/BuildConfig/lakefile.toml lean/ProofRegression/.gitignore scripts/lake.sh scripts/scan_sources.lean scripts/check_statements.lean scripts/audit-axioms.sh scripts/check-proof-statements.sh scripts/proofs.sh docs/promise/proof-templates.md Makefile \
      lean/ProofRegression/Models/java/spec/Gcd/SOURCE tests/fixtures/expected/ir/javac/java/spec/Gcd.ir.json tests/fixtures/expected/manifest/javac/java/spec/Gcd.manifest.json; do
    echo changed >> "$pt/$pf"; p1="$(pk)"; [ "$p1" != "$p0" ]; check "$pf is in the key of proofs" "$?"
    ( cd "$pt" && git checkout -q -- "$pf" ); [ "$(pk)" = "$p0" ] || check "the key of proofs returns with $pf restored" 1
  done
  echo changed >> "$pt/scripts/proof-models.sh"; [ "$(pk)" != "$p0" ]; check "scripts/proof-models.sh is in the key of proofs" "$?"; ( cd "$pt" && git checkout -q -- scripts/proof-models.sh )
  echo '# changed' >> "$pt/scripts/proof-suite.sh"; [ "$(pk)" != "$p0" ]; check "scripts/proof-suite.sh (the one definition of the suite) is in the key of proofs" "$?"; ( cd "$pt" && git checkout -q -- scripts/proof-suite.sh )
  echo new > "$pt/lean/ProofRegression/New.lean"; [ "$(pk)" != "$p0" ]; check "a new module of ProofRegression changes the key of proofs" "$?"; rm "$pt/lean/ProofRegression/New.lean"
  # M8-T5o (decision "M8-T5b", round 7, items 63, 65 and 70): the suite root is read as a tree, whatever the kind of an entry and whether the definition lists it.
  echo new > "$pt/lean/ProofRegression/README.md"; [ "$(pk)" != "$p0" ]; check "a file under the suite root that is no Lean file and no SOURCE changes the key of proofs" "$?"; rm "$pt/lean/ProofRegression/README.md"
  echo new > "$pt/lean/lakefile.lean"; [ "$(pk)" != "$p0" ]; check "lean/lakefile.lean, absent on main, changes the key of proofs when it appears (Lake reads it before the toml)" "$?"; rm "$pt/lean/lakefile.lean"
  [ "$(pk)" = "$p0" ]; check "the key of proofs returns when those files go" "$?"
  local pla plb
  ln -s ../AchatesExec "$pt/lean/ProofRegression/Linked"; pla="$(pk)"
  [ -n "$pla" ] && [ "$pla" != "$p0" ]; check "a directory link under the suite root changes the key of proofs" "$?"
  [ "$(pk)" = "$pla" ]; check "the key of proofs with the link is the same twice" "$?"
  ln -sfn ../AchatesProof "$pt/lean/ProofRegression/Linked"; plb="$(pk)"
  [ -n "$plb" ] && [ "$plb" != "$pla" ] && [ "$plb" != "$p0" ]; check "the path a directory link names is in the key of proofs (nothing of the target is read)" "$?"
  rm "$pt/lean/ProofRegression/Linked"
  [ "$(pk)" = "$p0" ]; check "the key of proofs returns when the link goes" "$?"
  ln -s /nonexistent/Gone.lean "$pt/lean/ProofRegression/Dangling.lean"; [ "$(pk)" != "$p0" ]; check "a dangling link under the suite root changes the key of proofs" "$?"; rm "$pt/lean/ProofRegression/Dangling.lean"
  ln -s T.lean "$pt/lean/AchatesProof/Alias.lean"; [ "$(pk)" != "$p0" ]; check "a link under the library's tree changes the key of proofs" "$?"; rm "$pt/lean/AchatesProof/Alias.lean"
  if command -v mkfifo > /dev/null 2>&1; then
    mkfifo "$pt/lean/ProofRegression/Pipe"; [ "$(pk)" != "$p0" ]; check "a named pipe under the suite root changes the key of proofs" "$?"; rm "$pt/lean/ProofRegression/Pipe"
  fi
  # An entry git does not list (ignored) is read by the walk (M8-T5p; the second opinion's F2): the regular file in place, its replacement, an untracked file, a link.
  cp "$pt/lean/ProofRegression/Hidden.lean" "$pt/hidden.orig"
  echo 'theorem hidden : False := sorry' >> "$pt/lean/ProofRegression/Hidden.lean"; [ "$(pk)" != "$p0" ]; check "an edit in place of an ignored regular module changes the key of proofs (F2)" "$?"
  printf '%s\n' 'import AchatesProof' 'achates_theorem exnFree t A.f (x : Int) (h : True) : True' > "$pt/lean/ProofRegression/Hidden.lean"; [ "$(pk)" != "$p0" ]; check "the second opinion's NoWitness.lean in a passing ignored module's place changes the key of proofs (F2)" "$?"
  cp "$pt/hidden.orig" "$pt/lean/ProofRegression/Hidden.lean"; [ "$(pk)" = "$p0" ]; check "the key of proofs returns when the ignored module is restored" "$?"
  echo new > "$pt/lean/AchatesProof/Untracked.lean"; [ "$(pk)" != "$p0" ]; check "an untracked regular file under lean/AchatesProof/ changes the key of proofs" "$?"; rm "$pt/lean/AchatesProof/Untracked.lean"
  echo new > "$pt/lean/ProofRegression/Ignored.dat"; echo '*.dat' > "$pt/.gitignore"; [ "$(pk)" != "$p0" ]; check "an ignored file of any name under lean/ changes the key of proofs" "$?"; rm "$pt/lean/ProofRegression/Ignored.dat"
  [ "$(pk)" = "$p0" ]; check "an ignore file at the root of the checkout (outside lean/) is no part of the key of proofs" "$?"; rm "$pt/.gitignore"
  mv "$pt/lean/ProofRegression/Hidden.lean" "$pt/hidden.moved"; ln -s T.lean "$pt/lean/ProofRegression/Hidden.lean"; [ "$(pk)" != "$p0" ]; check "an ignored .lean link in place of an ignored module changes the key of proofs" "$?"; rm "$pt/lean/ProofRegression/Hidden.lean"; mv "$pt/hidden.moved" "$pt/lean/ProofRegression/Hidden.lean"
  mv "$pt/lean/ProofRegression/Hidden.lean" "$pt/hidden.moved"; ln -s ../AchatesExec "$pt/lean/ProofRegression/Hidden"; [ "$(pk)" != "$p0" ]; check "an ignored directory link under the suite root changes the key of proofs" "$?"; rm "$pt/lean/ProofRegression/Hidden"; mv "$pt/hidden.moved" "$pt/lean/ProofRegression/Hidden.lean"
  [ "$(pk)" = "$p0" ]; check "the key of proofs returns when those entries go" "$?"
  # Ordinary lean/.lake bytes are Lake's output and do not move the key. A module product whose source is gone does: step 0 refuses it, so a stored pass
  # must not skip that refusal.
  mkdir -p "$pt/lean/.lake/build/lib"; echo olean > "$pt/lean/.lake/build/lib/X.olean"; ln -s nowhere "$pt/lean/.lake/dangling"; [ "$(pk)" = "$p0" ]; check "a file and a link under lean/.lake/ do not move the key of proofs" "$?"
  mkdir -p "$pt/lean/.lake/build/lib/lean/ProofRegression"; echo olean > "$pt/lean/.lake/build/lib/lean/ProofRegression/Gone.olean"
  [ "$(pk)" != "$p0" ]; check "a stale module product under lean/.lake moves the key of proofs so its refusal cannot be memoized away" "$?"
  rm "$pt/lean/.lake/build/lib/lean/ProofRegression/Gone.olean"
  [ "$(pk)" = "$p0" ]; check "the key of proofs returns when the stale product goes" "$?"
  rm -r "$pt/lean/.lake"
  rm "$pt/lean/ProofRegression/T.lean"; [ "$(pk)" != "$p0" ]; check "a module of ProofRegression that is gone changes the key of proofs" "$?"; ( cd "$pt" && git checkout -q -- lean/ProofRegression/T.lean )
  rm "$pt/lean/ProofRegression/Hidden.lean"; [ "$(pk)" != "$p0" ]; check "an ignored module that is gone changes the key of proofs" "$?"; cp "$pt/hidden.orig" "$pt/lean/ProofRegression/Hidden.lean"
  rm "$pt/scripts/lake.sh"; [ "$(pk)" != "$p0" ]; check "a path outside lean/ that is gone changes the key of proofs (absent <path>)" "$?"; ( cd "$pt" && git checkout -q -- scripts/lake.sh )
  rm "$pt/scripts/lake.sh"; mkdir "$pt/scripts/lake.sh"; [ "$(pk)" != "$p0" ]; check "a directory in place of a path outside lean/ changes the key of proofs (kind d <path>)" "$?"; rmdir "$pt/scripts/lake.sh"; ( cd "$pt" && git checkout -q -- scripts/lake.sh )
  [ "$(pk)" = "$p0" ]; check "the key of proofs returns when those entries are restored" "$?"
  for pf in docs/notes/n.md frontend/x/A.java tests/fixtures/expected/ir/javac/java/spec/Other.ir.json; do
    echo changed >> "$pt/$pf"; [ "$(pk)" = "$p0" ]; check "$pf (no part of the check reads it) is not in the key of proofs" "$?"
    ( cd "$pt" && git checkout -q -- "$pf" )
  done
  [ "$(PK_INSTALL=ik2 pk)" != "$p0" ]; check "the install key (the emitter that regenerates the models) is in the key of proofs" "$?"
  [ "$(PK_VERSIONS=v2 pk)" != "$p0" ]; check "the tool versions are in the key of proofs" "$?"
  ! declare -f proofs_tree | grep -q 'MEMO_FILES\|git '; check "the key of proofs reads no git listing (MEMO_FILES) and runs no git command" "$?"
  declare -f tier_gate | grep -qF 'BG_TREE="$(proofs_tree)" q_add "proofs" - make --no-print-directory proofs'; check "the gate has a memo step proofs that runs make proofs and nothing else, after the Lake step" "$?"
  ! declare -f tier_gate | grep -qF 'check-proof-statements.sh'; check "the gate runs the statement check only through make proofs, which scans first and checks last (M8-T5k)" "$?"
  # The tiers' first two steps (M8-T5p; decision "M8-T5b", round 8, items 73 and 76; the second opinion's F1): scripts/lake.sh --check and --census, before any build, any
  # copy and any Gradle start. Pinned by text (`declare -f` drops the comments), and by the order the tier functions run: on a plant (a copy of lean/ without .lake, of
  # scripts/ and of the Makefile, in a repository of its own) with the second opinion's lean/lakefile.lean, the first recorded step is the preflight, failed, and no
  # later step is recorded and the lakefile's marker is nowhere in the output; the same plant without the lakefile records the preflight and the census, passed, and then
  # the first build.
  local tl
  # The tiers' first statements, read by structure, not by line number (C2-T1h: tier_gate began to declare a local, which moved each line down): the lines of the function's body
  # after its braces, less the declarations that open it (`local name;`, no command in them). A declaration is no step, so the property is the same: the first command of
  # a tier is the preflight, the second the census, the third its first Lake build.
  tier_first() { declare -f "$1" | awk 'NR > 2 && !seen && $0 ~ /^    local [A-Za-z_][A-Za-z0-9_]*;$/ { next } NR > 2 { seen = 1; print }' | sed -n "$2p"; }
  for tl in tier_t0 tier_gate; do
    [ "$(tier_first "$tl" 1)" = '    step "lake preflight (scripts/lake.sh --check)" bash scripts/lake.sh --check;' ] \
      && [ "$(tier_first "$tl" 2)" = '    step "lake callers (scripts/lake.sh --census)" bash scripts/lake.sh --census;' ]; check "$tl's first two lines are the lake preflight and the census (M8-T5p)" "$?"
  done
  [ "$(tier_first tier_t0 3)" = '    bg_begin "lake build AchatesExec" "${lake_exec[@]}";' ]; check "tier_t0's first build comes after the preflight and the census" "$?"
  [ "$(tier_first tier_gate 3)" = '    bg_begin_always "lake build AchatesExec AchatesProof conformance" "${lake_all[@]}";' ]; check "tier_gate's first build comes after the preflight and the census" "$?"
  declare -f tier_deep | grep -qF 'tier_gate'; check "tier_deep runs tier_gate, whose first steps are the preflight and the census" "$?"
  [ "${lake_exec[*]}" = "bash scripts/lake.sh build AchatesExec" ] && [ "${lake_all[*]}" = "bash scripts/lake.sh build AchatesExec AchatesProof conformance" ]; check "the tiers' Lake builds are calls of scripts/lake.sh" "$?"
  mkdir -p build; local tp tr tn
  tp="$(mktemp -d "$PWD/build/tier-order.XXXXXX")" || tp=""
  if [ -n "$tp" ]; then
    ( tar --exclude=lean/.lake -cf - lean scripts Makefile | tar -C "$tp" -xf - && cd "$tp" && git init -q . && git add -A ) > /dev/null 2>&1
    # tier_run <plant dir> <tier function>: the tier function with its steps replaced by recorders; a step runs its command and sets FAILED as the real one does
    tier_run() {
      ( cd "$1" || exit 99
        : > records; FAILED=0; STEP_SEQUENCE=0
        step() { # records; runs only the two steps of scripts/lake.sh (the plant has no more of the tree), and sets FAILED as the real one does
          [ "$FAILED" = 0 ] || return 0; echo "step: $1" >> records; local n="$1"; shift
          case "$*" in "bash scripts/lake.sh "*) "$@"; local rc=$?; [ "$rc" = 0 ] || { FAILED=1; echo "step failed: $n" >> records; } ;; esac
          return 0; }
        bg_begin() { [ "$FAILED" = 0 ] || return 0; echo "bg_begin: $1" >> records; }
        bg_begin_always() { [ "$FAILED" = 0 ] || return 0; echo "bg_begin_always: $1" >> records; }
        memo_step() { [ "$FAILED" = 0 ] || return 0; echo "memo_step: $1" >> records; }
        q_add() { [ "$FAILED" = 0 ] || return 0; echo "q_add: $1" >> records; }
        gradle_tree() { :; }; memo_prepare() { :; }; fixture_steps() { :; }; install_step() { :; }; bg_end() { :; }; q_run() { :; }; review_begin() { :; }; review_end() { :; }
        review_runs() { echo x; }; add_row() { :; }; gate_jobs() { echo 2; }; install_key() { echo ik; }; keys_proof_text() { :; }; jdk_closure_tree() { echo jk; }; roles_tree() { :; }; proofs_tree() { :; }
        "$2"; echo "FAILED=$FAILED" >> records )
    }
    # The second opinion's lakefile (tests/fixtures/review/M8-T7-r7/lakefile.lean on branch M8-T5): Lean code that runs when Lake reads the package, and a marker.
    for tl in tier_t0 tier_gate; do
      printf '%s\n' 'import Lake' 'open Lake DSL' '' 'package x' '' 'run_cmd Lean.logError "M8_T7_R7_CONFIG_EXECUTED"' > "$tp/lean/lakefile.lean"
      tier_run "$tp" "$tl" > "$tp/out.txt" 2>&1
      [ "$(sed -n 1p "$tp/records")" = "step: lake preflight (scripts/lake.sh --check)" ] && [ "$(sed -n 2p "$tp/records")" = "step failed: lake preflight (scripts/lake.sh --check)" ] \
        && [ "$(wc -l < "$tp/records")" = 3 ] && [ "$(sed -n 3p "$tp/records")" = "FAILED=1" ]; check "$tl on a plant with lean/lakefile.lean: the first record is the preflight, failed, and no later step runs" "$?"
      grep -qF 'lake: REFUSED, lean/lakefile.lean exists' "$tp/out.txt" && ! grep -qF M8_T7_R7_CONFIG_EXECUTED "$tp/out.txt" "$tp/records"; check "$tl on that plant prints the refusal and never the lakefile's marker" "$?"
      rm "$tp/lean/lakefile.lean"
      tier_run "$tp" "$tl" > "$tp/out.txt" 2>&1
      tn="$(sed -n 3p "$tp/records")"
      [ "$(sed -n 1p "$tp/records")" = "step: lake preflight (scripts/lake.sh --check)" ] && [ "$(sed -n 2p "$tp/records")" = "step: lake callers (scripts/lake.sh --census)" ] \
        && [[ "$tn" == "bg_begin: lake build AchatesExec" || "$tn" == "bg_begin_always: lake build AchatesExec AchatesProof conformance" ]] && ! grep -q 'step failed' "$tp/records" && grep -qx 'FAILED=0' "$tp/records" && ! grep -qF M8_T7_R7_CONFIG_EXECUTED "$tp/out.txt"; check "$tl on the same plant without the lakefile: the preflight and the census pass, then the first build is recorded" "$?"
    done
    rm -rf "$tp"
  else check "a plant for the tiers' order" 1; fi
  # The order (M8-T5k, M8-T5m; decision "M8-T5b", round 5, item 43, and round 6, item 55; the second opinion's Order.lean and Interpolation.lean, the plant of
  # `Models/`): `scripts/proofs.sh --root <plant>` on a plant whose lean/ProofRegression/ holds one file that runs code, or has Lean run a tactic, and nothing else
  # refuses it at its second step, before the suite is built: exit 1, stderr names the file, the line and the kind, stdout has no `== 5. lake build` line, and the
  # plant's lean/.lake has no olean of the file; the message the file would print is never printed. The plant is a Lake package that would build the file (a lakefile
  # with the two libraries, `AchatesProof` importing Lean), so that a proofs.sh that built first would elaborate it. The same plant without the file passes `--scan`.
  mkdir -p build; local po; po="$(mktemp -d "$PWD/build/proofs-order.XXXXXX")" || po=""
  if [ -n "$po" ]; then
    # A plant is a Lake package whose configuration is pinned as step 0 of scripts/proofs.sh wants it (M8-T5o): the three files, and their copies under
    # lean/AchatesProof/BuildConfig/. The package is named as the manifest names it.
    proofs_plant() { # proofs_plant <dir>: the plant's package, pinned
      mkdir -p "$1/lean/ProofRegression" "$1/lean/AchatesProof/BuildConfig" "$1/docs/promise" "$1/build"
      printf 'import Lean\n' > "$1/lean/AchatesProof.lean"
      printf 'name = "Achates"\n[[lean_lib]]\nname = "AchatesProof"\n[[lean_lib]]\nname = "ProofRegression"\nglobs = ["ProofRegression.*"]\n' > "$1/lean/lakefile.toml"
      cp lean/lean-toolchain lean/lake-manifest.json "$1/lean/"
      cp "$1/lean/lakefile.toml" "$1/lean/lake-manifest.json" "$1/lean/lean-toolchain" "$1/lean/AchatesProof/BuildConfig/"
    }
    # The words audit (M12-T6a, `84ca4f4b4`) refuses a suite with no generated model before the source refusal (step 3), so a plant that tests that refusal holds the suite's
    # smallest model, with the golden IR and manifest its SOURCE names, copied as they are: steps 0 to 2 pass on it, and the refusal asserted below is reached (C2-T1h).
    proofs_model() { # proofs_model <dir>
      local m=java/tricky/RecursionGcd k f
      mkdir -p "$1/lean/ProofRegression/Models/$m"; cp "lean/ProofRegression/Models/$m"/* "$1/lean/ProofRegression/Models/$m/"
      while read -r k f; do mkdir -p "$1/$(dirname "$f")"; cp "$f" "$1/$f"; done < "lean/ProofRegression/Models/$m/SOURCE"
      # step 2 keeps `import AchatesExec.<module>` as written when the library has the module's file: the plant has an empty file for each (it builds nothing of AchatesExec)
      grep -hoE '^import AchatesExec\.[A-Za-z0-9_.]+' "$1/lean/ProofRegression/Models/$m"/*.lean | sort -u | while read -r k f; do
        f="${f#AchatesExec.}"; mkdir -p "$1/lean/AchatesExec/$(dirname "${f//.//}")"; : > "$1/lean/AchatesExec/${f//.//}.lean"
      done
    }
    proofs_plant "$po"; proofs_model "$po"
    order_plant() { # order_plant <what> <file under lean/ProofRegression/> <the refusal, after the file's name> <the message the file would print> <the lines of the file...>
      local what="$1" rel="$2" want="$3" msg="$4" stem rc; shift 4
      stem="$(basename "$rel" .lean)"
      mkdir -p "$(dirname "$po/lean/ProofRegression/$rel")"; printf '%s\n' "$@" > "$po/lean/ProofRegression/$rel"
      bash scripts/proofs.sh --root "$po" > "$po/out.txt" 2> "$po/err.txt"; rc=$?
      [ "$rc" = 1 ] && grep -qF "lean/ProofRegression/$rel:$want" "$po/err.txt"; check "proofs.sh refuses $what (exit 1, the file, the line and the kind named)" "$?"
      grep -qF '== 0. the build' "$po/out.txt" && grep -qF '== 1. lake build AchatesProof' "$po/out.txt" && ! grep -qF 'lake: REFUSED' "$po/err.txt"; check "proofs.sh passes step 0 on the unchanged configuration of the plant for $what" "$?"
      ! grep -qF '== 5. lake build' "$po/out.txt"; check "proofs.sh prints no lake build line of the suite for $what: the refusal is before the build" "$?"
      [ -z "$(find "$po/lean/.lake" -name "$stem*.olean" 2> /dev/null)" ] && ! grep -qF "$msg" "$po/out.txt" "$po/err.txt"; check "proofs.sh builds nothing of $what: no olean of it, its message never printed" "$?"
      rm -f "$po/lean/ProofRegression/$rel"
    }
    order_plant "a file with run_cmd" Order.lean '4:0: Lean.runCmd outside admittedKinds' 'M8_T5K_ORDER' \
      'import AchatesProof' '' '-- A harmless error distinguishes elaboration from a source refusal.' 'run_cmd Lean.logError "M8_T5K_ORDER: elaborated before the source refusal"'
    # M12-T6a checks generated products before it omits their Tv module from the source vocabulary. A loose Models file is therefore refused as no model,
    # before its command can elaborate; ordinary hand-written suite files above and below still exercise the parser refusal.
    mkdir -p "$po/lean/ProofRegression/Models/Probe"; printf '%s\n' 'import AchatesProof' 'run_cmd Lean.logError "M8_T5M_MODELS"' > "$po/lean/ProofRegression/Models/Probe/Funs.lean"
    bash scripts/proofs.sh --root "$po" > "$po/out.txt" 2> "$po/err.txt"; rc=$?
    [ "$rc" = 1 ] && grep -qF 'Models/Probe has no SOURCE' "$po/err.txt"; check "proofs.sh refuses a loose file of Models/ as no generated model, before the source exception" "$?"
    ! grep -qF '== 5. lake build' "$po/out.txt" && [ -z "$(find "$po/lean/.lake" -name 'Probe*.olean' 2> /dev/null)" ] && ! grep -qF M8_T5M_MODELS "$po/out.txt" "$po/err.txt"; check "proofs.sh does not build the loose Models file" "$?"
    rm -rf "$po/lean/ProofRegression/Models/Probe"
    order_plant "a tactic inside a string interpolation (the second opinion's Interpolation.lean)" Interpolation.lean '3:22: termS!_ outside admittedKinds' 'M8_T7_R5_INTERPOLATION_EXECUTED' \
      'import AchatesProof' 'open Lean Elab Tactic' 'def probe : String := s!"{let s := "x"; (by' '  run_tac Lean.logInfo "M8_T7_R5_INTERPOLATION_EXECUTED"' '  exact s : String)}"'
    # The plant holds a generated model now (proofs_model, C2-T1h): the scan that proofs.sh runs on it, after step 2 has checked the model, is `--scan --products-checked` (the
    # plain scan refuses a generated Tv.lean, as it must); the plain scan passes the same plant without the model, as it did before.
    bash scripts/check-proof-statements.sh --scan --products-checked --root "$po" > /dev/null 2>&1; check "the plant without the file passes --scan --products-checked, as proofs.sh runs it on a checked model" "$?"
    proofs_plant "$po.nomodel"; bash scripts/check-proof-statements.sh --scan --root "$po.nomodel" > /dev/null 2>&1; check "the plant without the file and without a model passes --scan" "$?"
    rm -rf "${po:?}.nomodel"
    # Step 0 (M8-T5o; decision "M8-T5b", round 7, item 65): the build's configuration against its pin, before Lake's first run. A fresh plant for each, never built:
    # refused at step 0 (exit 1, the line on stderr), no `== 1.` line on stdout, and no lean/.lake at all (a Lake run would have made it). The plant holds
    # a file that would run code were the suite built; its message is never printed.
    config_plant() { # config_plant <name> <the line on stderr> <function that changes the plant at $1>
      local d="$po/cfg-$1" rc
      proofs_plant "$d"; printf '%s\n' 'import AchatesProof' 'run_cmd Lean.logError "M8_T5O_CONFIG_ELABORATED"' > "$d/lean/ProofRegression/Probe.lean"
      "$3" "$d"
      bash scripts/proofs.sh --root "$d" > "$d/out.txt" 2> "$d/err.txt"; rc=$?
      [ "$rc" = 1 ] && [ "$(head -1 "$d/err.txt")" = "$2" ]; check "proofs.sh refuses $1 at step 0 (exit 1, the line: $2)" "$?"
      grep -qF '== 0. the build' "$d/out.txt" && ! grep -qF '== 1.' "$d/out.txt" && [ ! -e "$d/lean/.lake" ] && ! grep -qF M8_T5O_CONFIG_ELABORATED "$d/out.txt" "$d/err.txt"; check "proofs.sh runs nothing for $1: no == 1. line, no lean/.lake, the probe never elaborated" "$?"
    }
    cfg_options() { sed -i '1i leanOptions = { debug.skipKernelTC = true }' "$1/lean/lakefile.toml"; }
    cfg_byte() { printf '\n' >> "$1/lean/lakefile.toml"; }
    cfg_manifest() { sed -i 's/"fixedToolchain": false/"fixedToolchain": true/' "$1/lean/lake-manifest.json"; }
    cfg_toolchain() { printf 'leanprover/lean4:v4.34.0\n' > "$1/lean/lean-toolchain"; }
    cfg_lakefile_lean() { : > "$1/lean/lakefile.lean"; }
    cfg_lakefile_lean_link() { ln -s lakefile.toml "$1/lean/lakefile.lean"; }
    cfg_pin_missing() { rm "$1/lean/AchatesProof/BuildConfig/lean-toolchain"; }
    cfg_pin_changed() { printf 'leanOptions = { debug.skipKernelTC = true }\n' | cat - "$1/lean/lakefile.toml" > "$1/pin.tmp"; mv "$1/pin.tmp" "$1/lean/AchatesProof/BuildConfig/lakefile.toml"; }
    cfg_config_gone() { rm "$1/lean/lake-manifest.json"; }
    config_plant "a lakefile.toml whose leanOptions gain debug.skipKernelTC" "lake: REFUSED, lean/lakefile.toml differs from its copy lean/AchatesProof/BuildConfig/lakefile.toml (cmp -s)" cfg_options
    config_plant "a lakefile.toml that differs by one byte" "lake: REFUSED, lean/lakefile.toml differs from its copy lean/AchatesProof/BuildConfig/lakefile.toml (cmp -s)" cfg_byte
    config_plant "a lake-manifest.json that differs" "lake: REFUSED, lean/lake-manifest.json differs from its copy lean/AchatesProof/BuildConfig/lake-manifest.json (cmp -s)" cfg_manifest
    config_plant "a lean-toolchain that differs" "lake: REFUSED, lean/lean-toolchain differs from its copy lean/AchatesProof/BuildConfig/lean-toolchain (cmp -s)" cfg_toolchain
    config_plant "an empty lean/lakefile.lean" "lake: REFUSED, lean/lakefile.lean exists (a file, a directory or a link, a dangling one too): Lake would read it before lean/lakefile.toml" cfg_lakefile_lean
    config_plant "a lean/lakefile.lean that is a link" "lake: REFUSED, lean/lakefile.lean exists (a file, a directory or a link, a dangling one too): Lake would read it before lean/lakefile.toml" cfg_lakefile_lean_link
    config_plant "a missing pin" "lake: REFUSED, lean/AchatesProof/BuildConfig/lean-toolchain, the copy of lean/lean-toolchain, is not a regular file (test -f)" cfg_pin_missing
    config_plant "a changed pin (the configuration no longer main's)" "lake: REFUSED, lean/lakefile.toml differs from its copy lean/AchatesProof/BuildConfig/lakefile.toml (cmp -s)" cfg_pin_changed
    config_plant "a configuration file that is gone" "lake: REFUSED, lean/lake-manifest.json is not a regular file (test -f)" cfg_config_gone
    # The tree (M8-T5o; round 7, item 63): the second opinion's directory link, and the other kinds the definition refuses, through the entry point. The definition's
    # line is first on stderr, `proofs: FAIL` follows, exit 1, and nothing runs: no `== 0.` line, no lean/.lake, the file inside the link never elaborated.
    tree_plant() { # tree_plant <name> <the definition's line> <function that plants the entry at $1>
      local d="$po/tree-$1" rc
      proofs_plant "$d"; mkdir -p "$d/lean/Elsewhere"
      printf '%s\n' 'import AchatesProof' 'run_cmd Lean.logError "M8_T5O_TREE_ELABORATED"' > "$d/lean/Elsewhere/LinkedProbe.lean"
      "$3" "$d"
      bash scripts/proofs.sh --root "$d" > "$d/out.txt" 2> "$d/err.txt"; rc=$?
      [ "$rc" = 1 ] && [ "$(sed -n 1p "$d/err.txt")" = "$2" ] && sed -n 2p "$d/err.txt" | grep -q '^proofs: FAIL: '; check "proofs.sh refuses $1 at its suite= line (exit 1, the definition's line first, then proofs: FAIL)" "$?"
      [ ! -s "$d/out.txt" ] && [ ! -e "$d/lean/.lake" ] && ! grep -qF M8_T5O_TREE_ELABORATED "$d/out.txt" "$d/err.txt"; check "proofs.sh runs nothing for $1: no output at all, no lean/.lake, the file behind it never elaborated" "$?"
    }
    tree_dirlink() { ln -s ../Elsewhere "$1/lean/ProofRegression/Linked"; }
    tree_filelink() { ln -s ../../Elsewhere/LinkedProbe.lean "$1/lean/ProofRegression/Probe.lean"; }
    tree_rootlink() { ln -s Elsewhere/LinkedProbe.lean "$1/lean/ProofRegression.lean"; }
    tree_libdirlink() { rm -r "$1/lean/ProofRegression"; ln -s Elsewhere "$1/lean/ProofRegression"; }
    tree_modelslink() { mkdir -p "$1/lean/ProofRegression/Models"; ln -s ../../Elsewhere "$1/lean/ProofRegression/Models/Linked"; }
    tree_librarylink() { ln -s ../Elsewhere "$1/lean/AchatesProof/Linked"; }
    tree_dangling() { ln -s /nonexistent/Gone.lean "$1/lean/ProofRegression/Gone.lean"; }
    tree_fifo() { mkfifo "$1/lean/ProofRegression/Pipe"; }
    tree_plant "the second opinion's directory link" "proof-suite: lean/ProofRegression/Linked is a symbolic link: the suite admits directories and regular files only" tree_dirlink
    tree_plant "a .lean link to a file outside the suite" "proof-suite: lean/ProofRegression/Probe.lean is a symbolic link: the suite admits directories and regular files only" tree_filelink
    tree_plant "a link as the root file" "proof-suite: lean/ProofRegression.lean is a symbolic link: the suite admits directories and regular files only" tree_rootlink
    tree_plant "a link as the library directory" "proof-suite: lean/ProofRegression is a symbolic link: the suite admits directories and regular files only" tree_libdirlink
    tree_plant "a directory link under Models/" "proof-suite: lean/ProofRegression/Models/Linked is a symbolic link: the suite admits directories and regular files only" tree_modelslink
    tree_plant "a directory link under the library AchatesProof" "proof-suite: lean/AchatesProof/Linked is a symbolic link: the suite admits directories and regular files only" tree_librarylink
    tree_plant "a dangling link named X.lean" "proof-suite: lean/ProofRegression/Gone.lean is a symbolic link: the suite admits directories and regular files only" tree_dangling
    if command -v mkfifo > /dev/null 2>&1; then tree_plant "a named pipe" "proof-suite: lean/ProofRegression/Pipe is a named pipe: the suite admits directories and regular files only" tree_fifo; fi
    # proof-suite.sh's own self-test above pins the root as a module. The former root-statement plant used a hand-written file under Models/; M12-T6a makes
    # every such file a generated product, so the loose-product refusal above replaces that plant.
    rm -rf "$po"
  fi
  rm -rf "$pt"

  # E3's comparison cannot reuse a pass after image bytes change under the same JDK label.
  local jc jckey; jc="$(mktemp -d)"; mkdir -p "$jc/lib"; echo first > "$jc/lib/modules"
  echo kotlin-first > "$jc/lib/kotlin-stdlib-test.jar"
  jckey="$(JAVA_HOME="$jc" MEMO_TREE=unchanged jdk_closure_tree "$jc/lib")"
  echo second > "$jc/lib/modules"
  [ "$(JAVA_HOME="$jc" MEMO_TREE=unchanged jdk_closure_tree "$jc/lib")" != "$jckey" ]
  check "the JDK closure key changes with image bytes under an unchanged version and tree" "$?"
  jckey="$(JAVA_HOME="$jc" MEMO_TREE=unchanged jdk_closure_tree "$jc/lib")"
  echo kotlin-second > "$jc/lib/kotlin-stdlib-test.jar"
  [ "$(JAVA_HOME="$jc" MEMO_TREE=unchanged jdk_closure_tree "$jc/lib")" != "$jckey" ]
  check "the closure key changes with Kotlin jar bytes under an unchanged version and tree" "$?"
  rm "$jc/lib/kotlin-stdlib-test.jar"
  if JAVA_HOME="$jc" MEMO_TREE=unchanged jdk_closure_tree "$jc/lib" > /dev/null 2>&1; then
    check "a missing Kotlin jar fails the closure key" 1
  else
    check "a missing Kotlin jar fails the closure key" 0
  fi
  echo kotlin > "$jc/lib/kotlin-stdlib-test.jar"
  echo extra > "$jc/lib/kotlin-stdlib-extra.jar"
  if JAVA_HOME="$jc" MEMO_TREE=unchanged jdk_closure_tree "$jc/lib" > /dev/null 2>&1; then
    check "ambiguous Kotlin jars fail the closure key" 1
  else
    check "ambiguous Kotlin jars fail the closure key" 0
  fi
  rm "$jc/lib/kotlin-stdlib-extra.jar"
  rm "$jc/lib/modules"
  if JAVA_HOME="$jc" MEMO_TREE=unchanged jdk_closure_tree "$jc/lib" > /dev/null 2>&1; then
    check "a missing JDK image fails the closure key" 1
  else
    check "a missing JDK image fails the closure key" 0
  fi
  rm -rf "$jc"

  # the private Gradle home (scripts/gradle-env.sh), run by sh as ./gradlew does
  local gr gs gc gsh
  gr="$(mktemp -d)"; gs="$(mktemp -d)"; gc="$(mktemp -d)"
  mkdir -p "$gr/gradle/wrapper" "$gs/wrapper/dists/d" "$gs/caches/modules-2" "$gs/caches/8.10/generated-gradle-jars" \
           "$gs/caches/8.10/transforms" "$gs/caches/8.10/kotlin-dsl" "$gs/caches/build-cache-1"
  echo 'distributionUrl=https\://services.gradle.org/distributions/gradle-8.10-bin.zip' > "$gr/gradle/wrapper/gradle-wrapper.properties"
  echo jar > "$gs/caches/8.10/generated-gradle-jars/a.jar"
  echo entry > "$gs/caches/build-cache-1/0123456789abcdef0123456789abcdef"   # an entry of the shared home: from before the generation, never pulled
  echo junk > "$gs/caches/build-cache-1/gc.properties"
  mkdir -p "$gc/gradle-seed/8.10/build-cache-g2" "$gc/gradle-seed/8.10/build-cache-1"
  echo seeded > "$gc/gradle-seed/8.10/build-cache-g2/00112233445566778899aabbccddeeff"
  echo older > "$gc/gradle-seed/8.10/build-cache-1/ffeeddccbbaa99887766554433221100"   # a seed entry of generation 1: never pulled
  gsh() { env -i PATH="$PATH" HOME="$gr" ACHATES_IN_CONTAINER=1 GRADLE_USER_HOME="$gs" ACHATES_CACHE="$gc" "$@" sh -c ". scripts/gradle-env.sh; $GSH_CMD"; }
  GSH_CMD='achates_gradle_env "'"$gr"'"; echo "$GRADLE_USER_HOME $GRADLE_RO_DEP_CACHE"'
  [ "$(gsh)" = "$gr/.gradle-user $gs/caches" ]; check "the private Gradle home is used, the shared caches are read-only dependencies" "$?"
  [ -L "$gr/.gradle-user/wrapper/dists" ] && [ -f "$gr/.gradle-user/caches/8.10/generated-gradle-jars/a.jar" ] \
    && [ -f "$gr/.gradle-user/caches/build-cache-1/00112233445566778899aabbccddeeff" ] && [ ! -e "$gr/.gradle-user/caches/build-cache-1/gc.properties" ] \
    && [ ! -e "$gr/.gradle-user/caches/build-cache-1/0123456789abcdef0123456789abcdef" ] && [ ! -e "$gr/.gradle-user/caches/build-cache-1/ffeeddccbbaa99887766554433221100" ]
  check "a new home gets the distribution link, the generated jars and the build cache entries of this generation of the seed, and nothing else" "$?"
  GSH_CMD='achates_gradle_env "'"$gr"'"; achates_gradle_env "'"$gr"'"; echo "$GRADLE_USER_HOME"'
  [ "$(gsh)" = "$gr/.gradle-user" ]; check "a nested call changes nothing" "$?"
  GSH_CMD='achates_gradle_env "'"$gr"'"; echo "$ACHATES_GRADLE_BUILD_CACHE"'
  [ -z "$(gsh)" ] && [ ! -e "$gc/gradle-build-cache-g2" ]; check "no build cache is shared between checkouts unless ACHATES_SHARED_BUILD_CACHE=1 (M3-T13d: the gate and t0 stay off it)" "$?"
  [ "$(gsh ACHATES_SHARED_BUILD_CACHE=1)" = "$gc/gradle-build-cache-g2" ] && [ -d "$gc/gradle-build-cache-g2" ]; check "with ACHATES_SHARED_BUILD_CACHE=1 the builds share one build cache directory on the cache volume" "$?"
  [ -z "$(env -i PATH="$PATH" HOME="$gr" GRADLE_USER_HOME="$gs" sh -c ". scripts/gradle-env.sh; achates_gradle_env '$gr'; echo \$ACHATES_GRADLE_BUILD_CACHE")" ]; check "outside the container there is no shared build cache" "$?"
  [ "$(GSH_CMD='achates_gradle_env "'"$gr"'"; echo "$GRADLE_USER_HOME"' gsh ACHATES_GRADLE_SHARED=1)" = "$gs" ]; check "ACHATES_GRADLE_SHARED=1 keeps the shared home" "$?"
  [ "$(env -i PATH="$PATH" HOME="$gr" GRADLE_USER_HOME="$gs" sh -c ". scripts/gradle-env.sh; achates_gradle_env '$gr'; echo \$GRADLE_USER_HOME")" = "$gs" ]
  check "outside the container the home is left alone" "$?"
  echo new > "$gr/.gradle-user/caches/build-cache-1/fedcba9876543210fedcba9876543210"
  echo part > "$gr/.gradle-user/caches/build-cache-1/.tmp.partial"
  GSH_CMD='achates_gradle_env "'"$gr"'"; achates_gradle_seed_publish "'"$gr"'"'
  ( gsh ) 
  local seed="$gc/gradle-seed/8.10"
  [ -f "$seed/.stamp" ] && [ -f "$seed/build-cache-g2/fedcba9876543210fedcba9876543210" ] && [ -f "$seed/caches/transforms/../generated-gradle-jars/a.jar" ] \
    && [ ! -e "$seed/build-cache-g2/.tmp.partial" ] && ! ls "$seed/build-cache-g2" | grep -q tmp
  check "publishing adds the new entries and the generated jars to the seed, and no partial file" "$?"
  local gr2; gr2="$(mktemp -d)"; mkdir -p "$gr2/gradle/wrapper"; cp "$gr/gradle/wrapper/gradle-wrapper.properties" "$gr2/gradle/wrapper/"
  GSH_CMD='achates_gradle_env "'"$gr2"'"'
  ( env -i PATH="$PATH" HOME="$gr2" ACHATES_IN_CONTAINER=1 GRADLE_USER_HOME="$gs/none" ACHATES_CACHE="$gc" sh -c ". scripts/gradle-env.sh; $GSH_CMD" )
  [ -f "$gr2/.gradle-user/caches/build-cache-1/fedcba9876543210fedcba9876543210" ] && [ -f "$gr2/.gradle-user/caches/8.10/generated-gradle-jars/a.jar" ]
  check "a new checkout is seeded from the seed, with the shared home absent" "$?"
  # a home of an earlier generation (it has been seeded, and has no marker of the generation) drops its local build cache and starts again from the seed (M3-T13d)
  rm -f "$gr/.gradle-user/.build-cache-g2"; echo wrong > "$gr/.gradle-user/caches/build-cache-1/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
  GSH_CMD='achates_gradle_env "'"$gr"'"'
  ( gsh )
  [ ! -e "$gr/.gradle-user/caches/build-cache-1/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa" ] && [ -f "$gr/.gradle-user/caches/build-cache-1/00112233445566778899aabbccddeeff" ] && [ -f "$gr/.gradle-user/.build-cache-g2" ]
  check "a home of an earlier generation drops its build cache entries and is seeded again" "$?"
  echo kept > "$gr/.gradle-user/caches/build-cache-1/bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"; ( gsh )
  [ -f "$gr/.gradle-user/caches/build-cache-1/bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb" ]; check "a home of this generation keeps its entries" "$?"
  rm -rf "$gr" "$gs" "$gc" "$gr2"

  # Force the lock holder to remain inside the build until the competing call has been made (Ξ1).
  local lk lkp lka lkb; lk="$(mktemp -d)"
  cat > "$lk/gw" <<'STUB'
#!/bin/sh
. "$ROOT/scripts/gradle-env.sh"
: > "$LK/attempt-$1"
achates_gradle_serialize "$LK" "$LK/gw" "$@" || exit 1
echo "start $1" >> "$LK/log"
if [ "$1" = a ]; then
  : > "$LK/started-a"
  timeout 20 sh -c 'until [ -e "$1/release" ]; do sleep .02; done' lock "$LK" || exit 124
fi
echo "end $1" >> "$LK/log"
case "$1" in daemon) ( sleep infinity > /dev/null 2>&1 & echo $! > "$LK/pid" ) ;; esac
STUB
  chmod +x "$lk/gw"; lkp=(env ROOT="$PWD" LK="$lk" sh "$lk/gw")
  st_lock_pair() {
    "${lkp[@]}" a 2> /dev/null & lka=$!
    self_test_wait_file "$lk/started-a" || return 124
    "${lkp[@]}" b 2> "$lk/waiting" & lkb=$!
    timeout 20 sh -c 'until grep -q "waiting at most 120 seconds for it to end" "$1/waiting"; do sleep .02; done' lock "$lk" || return 124
    : > "$lk/release"; wait "$lka" "$lkb"
    [ "$(tr '\n' ' ' < "$lk/log")" = "start a end a start b end b " ]
  }
  self_test_limit 20 st_lock_pair; check "two builds of one checkout take turns (the second waits, and says so)" "$?"
  rm -f "$lk/log" "$lk/release" "$lk/started-a"
  st_lock_nested() {
    "${lkp[@]}" a 2> /dev/null & lka=$!
    self_test_wait_file "$lk/started-a" || return 124
    timeout 5 env ACHATES_GRADLE_LOCKED=1 ROOT="$PWD" LK="$lk" sh "$lk/gw" nested 2> /dev/null
    : > "$lk/release"; wait "$lka"
    awk '/^start nested/ { s = NR } /^end a/ { e = NR } END { exit !(s && e && s < e) }' "$lk/log"
  }
  self_test_limit 20 st_lock_nested; check "a build started by a build that holds the lock does not wait for it" "$?"
  rm -f "$lk/log" "$lk/release" "$lk/started-a"
  st_lock_stop() {
    "${lkp[@]}" a 2> /dev/null & lka=$!
    self_test_wait_file "$lk/started-a" || return 124
    timeout 5 sh -c 'ROOT="$0" LK="$1" sh "$1/gw" --stop' "$PWD" "$lk" 2> /dev/null
    : > "$lk/release"; wait "$lka"
    awk '/^start --stop/ { s = NR } /^end a/ { e = NR } END { exit !(s && e && s < e) }' "$lk/log"
  }
  self_test_limit 20 st_lock_stop; check "--stop does not wait for a build" "$?"
  rm -f "$lk/log"
  st_lock_daemon() {
    "${lkp[@]}" daemon 2> /dev/null
    timeout 10 "${lkp[@]}" after 2> /dev/null; [ "$(tail -1 "$lk/log")" = "end after" ]
  }
  self_test_limit 10 st_lock_daemon
  check "a process that the build leaves running (the Gradle daemon) does not keep the lock" "$?"
  [ ! -f "$lk/pid" ] || kill "$(cat "$lk/pid")" 2> /dev/null
  local holder locked_out locked_rc locked_start locked_elapsed
  # lock_wait <dir>: the wrapper's wait on <dir>'s lock, its 120 seconds shortened to one in this private call; sets locked_out, locked_rc, locked_elapsed
  lock_wait() {
    locked_start="$(now_us)"
    locked_out="$(ROOT="$PWD" LK="$1" sh -c '
      . "$ROOT/scripts/gradle-env.sh"
      flock() {
        if [ "${1:-}" = -w ]; then shift 2; command flock -w 1 "$@"
        else command flock "$@"
        fi
      }
      achates_gradle_serialize "$LK" "$LK/gw" blocked
    ' 2>&1)"; locked_rc=$?; locked_elapsed=$(( $(now_us) - locked_start ))
  }
  flock "$lk" sleep 10 & holder=$!
  for _ in {1..20}; do flock -n "$lk" true > /dev/null 2>&1 || break; sleep .05; done
  lock_wait "$lk"
  kill "$holder" 2> /dev/null; wait "$holder" 2> /dev/null || :
  [[ "$locked_rc" = 75 && "$locked_elapsed" -lt 5000000 && "$locked_out" == *'timed out after 120 seconds'* \
    && "$locked_out" == *"holder pid $holder command "*flock* ]]
  check "a planted Gradle lock holder reaches the fixed wait bound, fails without retry, and is named by pid and command" "$?"
  # the locker has exited and a child keeps the descriptor: /proc/locks lists no live pid for the lock, the child's fdinfo still shows it
  ( exec 8< "$lk" && flock -x 8 && { /usr/bin/sleep 10 & echo $! > "$lk/inherited.pid"; } )
  read -r holder < "$lk/inherited.pid"
  lock_wait "$lk"
  kill "$holder" 2> /dev/null; wait "$holder" 2> /dev/null || :
  [[ "$locked_rc" = 75 && "$locked_elapsed" -lt 5000000 && "$locked_out" == *"holder pid $holder command "*sleep* ]]
  check "a Gradle lock held only through an inherited descriptor (its locker has exited) is named by the holder's pid and command, not 'unavailable'" "$?"
  # the gate's own `gradle build` step and make deep's verdict step take the lock by the same bounded acquisition, not by a bare `flock`
  local gb gb_rc gb_start gb_elapsed gb_out; gb="$(mktemp -d)"; mkdir -p "$gb/scripts" "$gb/shim"
  cp scripts/gradle-env.sh scripts/deep-verdict.sh "$gb/scripts/"
  printf '#!/bin/sh\necho GRADLE-STUB-RAN\n' > "$gb/gradlew"; printf '#!/bin/sh\nif [ "$1" = -w ]; then shift 2; exec /usr/bin/flock -w 1 "$@"; fi\nexec /usr/bin/flock "$@"\n' > "$gb/shim/flock"
  chmod +x "$gb/gradlew" "$gb/shim/flock"
  flock "$gb" sleep 10 & holder=$!
  for _ in {1..20}; do flock -n "$gb" true > /dev/null 2>&1 || break; sleep .05; done
  gb_start="$(now_us)"; gb_out="$( cd "$gb" && env PATH="$gb/shim:$PATH" "${gradle_build[@]}" 2>&1 )"; gb_rc=$?; gb_elapsed=$(( $(now_us) - gb_start ))
  [[ "$gb_rc" = 75 && "$gb_elapsed" -lt 5000000 && "$gb_out" != *GRADLE-STUB-RAN* && "$gb_out" == *"holder pid $holder command "*flock* ]]
  check "the gate's Gradle build step, against a planted holder of the checkout's lock, fails at the fixed bound and names the holder (it has no bare flock)" "$?"
  gb_start="$(now_us)"; gb_out="$( env PATH="$gb/shim:$PATH" bash "$gb/scripts/deep-verdict.sh" --project "$gb" :planted 2>&1 )"; gb_rc=$?; gb_elapsed=$(( $(now_us) - gb_start ))
  kill "$holder" 2> /dev/null; wait "$holder" 2> /dev/null || :
  [[ "$gb_rc" = 75 && "$gb_elapsed" -lt 5000000 && "$gb_out" != *'deep verdict:'* && "$gb_out" == *"holder pid $holder command "*flock* ]]
  check "make deep's verdict step, against a planted holder of the project's lock, fails at the fixed bound and names the holder" "$?"
  # the verdict step's second run never takes its lock branch again, whichever way achates_gradle_locked_run goes: when the variable holds another value
  # (scripts/gradle-env.sh reads any value as "the caller holds the lock"), and when there is no flock to take the lock with
  local gb_tool; mkdir -p "$gb/planted" "$gb/judge" "$gb/noflock"
  printf 'plugins {}\n' > "$gb/planted/build.gradle.kts"; printf '#!/bin/sh\necho "JUDGE-STUB-RAN $*"\n' > "$gb/judge/java"; chmod +x "$gb/judge/java"
  for gb_tool in bash sh env cat mkdir mktemp rm dirname stat tr grep sed sleep; do ln -s "$(PATH=/usr/bin:/bin command -v "$gb_tool")" "$gb/noflock/$gb_tool"; done
  gb_start="$(now_us)"; gb_out="$( /usr/bin/timeout -k 1 5 /usr/bin/env -i PATH="$gb/judge:/usr/bin:/bin" HOME="$gb" LC_ALL=C ACHATES_GRADLE_LOCKED=0 \
    /usr/bin/bash "$gb/scripts/deep-verdict.sh" --project "$gb" :planted 2>&1 )"; gb_rc=$?; gb_elapsed=$(( $(now_us) - gb_start ))
  [[ "$gb_rc" = 0 && "$gb_elapsed" -lt 4500000 && "$gb_out" == *GRADLE-STUB-RAN* && "$gb_out" == *JUDGE-STUB-RAN* ]]
  check "make deep's verdict step, with ACHATES_GRADLE_LOCKED set to another value, runs the verdict once and ends (it does not run itself again)" "$?"
  gb_start="$(now_us)"; gb_out="$( /usr/bin/timeout -k 1 5 /usr/bin/env -i PATH="$gb/judge:$gb/noflock" HOME="$gb" LC_ALL=C \
    /usr/bin/bash "$gb/scripts/deep-verdict.sh" --project "$gb" :planted 2>&1 )"; gb_rc=$?; gb_elapsed=$(( $(now_us) - gb_start ))
  [[ "$gb_rc" = 0 && "$gb_elapsed" -lt 4500000 && "$gb_out" == *GRADLE-STUB-RAN* && "$gb_out" == *JUDGE-STUB-RAN* ]]
  check "make deep's verdict step, with no flock on the PATH, runs the verdict once and ends (it does not run itself again)" "$?"
  rm -rf "$gb"
  rm -rf "$lk"
  bash scripts/gate-install-test.sh; check "the install writer, external marker and launcher checks" "$?"
  bash scripts/jar-complete.sh --self-test > /dev/null; check "jar-complete.sh refuses a jar or a classes directory that lacks a class its sources declare, and the inner classes of one file alone" "$?"
  bash scripts/deep-verdict.sh --self-test; check "deep verdict judge checks R4 and rejects duplicate worker JVM records" "$?"
  # gradle_failed_tests (C2-T1g): a failing test is named, with its failure's lines, from the report of this run; a passing report, a report older than the
  # run and a failure-like text in a report's output are not. Fabricated reports, no Gradle starts.
  local gf gf_m
  gf="$(mktemp -d)"
  mkdir -p "$gf/frontend/emit/build/test-results/gateTest" "$gf/frontend/lift/build/test-results/test" "$gf/frontend/ir/build/test-results/test"
  cat > "$gf/frontend/emit/build/test-results/gateTest/TEST-p.EmitTest.xml" <<'XML'
<?xml version="1.0" encoding="UTF-8"?>
<testsuite name="p.EmitTest" tests="2" skipped="0" failures="1" errors="0" timestamp="2026-01-01T00:00:00" hostname="h" time="0.3">
  <properties/>
  <testcase name="good()" classname="p.EmitTest" time="0.1"/>
  <testcase name="bad(int)" classname="p.EmitTest" time="0.2">
    <failure message="expected: &lt;1&gt; but was: &lt;2&gt;&#10;second line" type="org.opentest4j.AssertionFailedError">org.opentest4j.AssertionFailedError: expected: &lt;1&gt; but was: &lt;2&gt;
	at p.EmitTest.bad(EmitTest.java:12)
</failure>
  </testcase>
  <system-out><![CDATA[
<testcase name="in the output" classname="x"><failure message="not a failure">
]]></system-out>
  <system-err><![CDATA[]]></system-err>
</testsuite>
XML
  printf '<?xml version="1.0" encoding="UTF-8"?>\n<testsuite name="p.IrTest" tests="1" skipped="0" failures="0" errors="0" timestamp="2026-01-01T00:00:00" hostname="h" time="0.1">\n  <testcase name="fine()" classname="p.IrTest" time="0.1"/>\n</testsuite>\n' > "$gf/frontend/ir/build/test-results/test/TEST-p.IrTest.xml"
  printf '<?xml version="1.0" encoding="UTF-8"?>\n<testsuite name="p.LiftTest" tests="1" skipped="0" failures="0" errors="1" timestamp="2001-01-01T00:00:00" hostname="h" time="0.1">\n  <testcase name="old()" classname="p.LiftTest" time="0.1">\n    <error message="boom" type="java.lang.IllegalStateException">java.lang.IllegalStateException: boom\n</error>\n  </testcase>\n</testsuite>\n' > "$gf/frontend/lift/build/test-results/test/TEST-p.LiftTest.xml"
  touch -d '2001-01-01 00:00:00' "$gf/frontend/lift/build/test-results/test/TEST-p.LiftTest.xml"
  gf_m="$(gradle_failed_tests "$gf" "$(( $(date +%s) - 60 ))" 2>&1)"; rc=$?
  [ "$rc" = 0 ] && [[ "$gf_m" == *'gradle: FAILED frontend/emit p.EmitTest > bad(int)'* && "$gf_m" == *'expected: <1> but was: <2> | second line'* \
      && "$gf_m" == *'at p.EmitTest.bad(EmitTest.java:12)'* && "$gf_m" == *'gradle: 1 failing test(s) in 1 report(s)' ]] \
    && [[ "$gf_m" != *'good()'* && "$gf_m" != *'in the output'* && "$gf_m" != *'not a failure'* && "$gf_m" != *'old()'* && "$gf_m" != *'boom'* ]]
  check "a failing test of this run is printed with its module, class, name and failure lines (a passing report, an older report and a failure-like output are not)" "$?"
  gf_m="$(gradle_failed_tests "$gf" "$(( $(date +%s) + 60 ))" 2>&1)"; rc=$?
  [ "$rc" = 0 ] && [[ "$gf_m" == 'gradle: no report of this run holds a failing test'* ]]
  check "no report of the run: the line says so (a build error, no report written)" "$?"
  rm -rf "$gf"
  . scripts/gate-budget-test.sh
  budget_self_test
  . scripts/gate-table-test.sh
  table_self_test
  rm -rf "$TABLE_CLASSES"
  [ "$bad" = 0 ] && echo "self-test: all ok"
  return "$bad"
}

# The commands of t0 and of the gate are mostly short: a JVM that starts, reads a few files and ends. The C1 compiler alone and the serial collector
# spend about a third less CPU on one (`achates fixtures list`: 1.08 s of CPU, 0.67 s), and the gate's container has a quota of two cores, so CPU is
# its wall time (docs/notes/gate-budget.md, "M2-budget3"). The start script of the CLI reads JAVA_OPTS. Deep's long runs keep the defaults;
# loaded review worlds and their proofs use this gate context in every caller.
short_jvm() {
  local prefix='-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData'
  case "${JAVA_OPTS:-}" in
    "$prefix"|"$prefix "*) ;;
    *) JAVA_OPTS="$prefix${JAVA_OPTS:+ $JAVA_OPTS}" ;;
  esac
  export JAVA_OPTS
}

# Sourced (scripts/measure-changes.sh), not run: the functions are all it wants.
if [ "${BASH_SOURCE[0]}" != "$0" ]; then return 0; fi

case "${1:-}" in
  t0)          GATE_PUBLISH=1; short_jvm; run_tier t0 "$BUDGET_T0" tier_t0 ;;
  gate)        GATE_PUBLISH=1; short_jvm; run_tier gate "$BUDGET_GATE" tier_gate ;;
  deep)        GATE_PUBLISH=1; run_tier deep 0 tier_deep ;;
  --self-test) self_test ;;
  --check-gradle-reads) check_gradle_reads ;;
  --check-test-outcomes) check_test_outcomes ;;
  --check-solo-split) check_solo_split "${2:-}" ;;
  --check-keys-reading) keys_reading ;;
  --prove-deep-verdict) bash scripts/prove-deep-verdict.sh ;;
  --deep-verdict) shift; bash scripts/deep-verdict.sh "$@" ;;
  --prove-keys) GATE_PUBLISH=0; MEMO_FILES="$(tree_files "$PWD")"; prove_keys ;;       # the deep tier's proof of the keys of the differential, conformance and the build, alone
  --prove-tool-key) GATE_PUBLISH=0; MEMO_FILES="$(tree_files "$PWD")"; MEMO_VERSIONS="$(tree_versions "$PWD")"; tool_scratch ;;
  --review-deep-sets) GATE_PUBLISH=0; BG_MAX="$(gate_jobs)"; run_tier review-deep-sets 0 review_deep_sets ;;
  --prove-gradle-lock) GATE_PUBLISH=0; MEMO_FILES="$(tree_files "$PWD")"; prove_gradle_lock ;;   # the deep tier's proof that the lock keeps incomplete outputs out of the build cache, alone
  --prove-t0-key) GATE_PUBLISH=0; MEMO_FILES="$(tree_files "$PWD")"; install_scratch && gradle_scratch ;;   # the deep tier's proofs of the keys of t0's Gradle steps, alone
  --prove-reads) shift; GATE_PUBLISH=0; MEMO_FILES="$(tree_files "$PWD")"; prove_reads "$@" ;;   # the deep tier's proof of the declarations of the review sets (named sets, else all), alone
  --budgets)   echo "t0 $BUDGET_T0 gate $BUDGET_GATE limits t0 180 gate 1800" ;;
  *)           echo "usage: scripts/gate.sh t0|gate|deep|--self-test|--budgets|--check-gradle-reads|--check-test-outcomes|--check-solo-split pool|only|--check-keys-reading|--prove-t0-key|--prove-gradle-lock|--prove-deep-verdict|--deep-verdict <module...>|--prove-keys|--prove-reads [set...]|--prove-tool-key|--review-deep-sets" >&2; exit 2 ;;
esac

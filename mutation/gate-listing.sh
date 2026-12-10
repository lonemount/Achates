#!/usr/bin/env bash
# Item 15: source a private copy's gate and replace only its two process runners.
set -u
[ "$#" -eq 2 ] || { printf 'STOP: gate listing takes route and date\n' >&2; exit 2; }
: "${K0CONTROL:?}" "${K0LOG:?}" "${ACHATES_CACHE:?}"
task_route=$1
task_date=$2
case "$task_route" in t0|gate|deep|deep-affected) ;; *) printf 'STOP: unknown route %s\n' "$task_route" >&2; exit 2;; esac
set --
. scripts/gate.sh || exit 2

# The approved rule over the sourced functions, not a source-file line list.
task_runners=()
task_store_functions=()
while read -r _ _ task_function; do
    task_body=$(declare -f "$task_function" | /usr/bin/tail -n +2)
    if [[ "$task_body" == *'/usr/bin/timeout '* ]]; then task_runners+=("$task_function")
    else
        task_count=$(printf '%s\n' "$task_body" | /usr/bin/grep -cE '(^|[;(])[[:space:]]*"\$@"([;[:space:]]|$)'); task_status=$?
        case $task_status in 0) task_runners+=("$task_function");; 1) ;; *) printf 'STOP: runner rule on %s: status %s\n' "$task_function" "$task_status" >&2; exit 2;; esac
    fi
    task_count=$(printf '%s\n' "$task_body" | /usr/bin/grep -cE '\b(memo_dir|memo_path|memo_entry|cost_file)\b'); task_status=$?
    case $task_status in 0) task_store_functions+=("$task_function");; 1) ;; *) printf 'STOP: store rule on %s: status %s\n' "$task_function" "$task_status" >&2; exit 2;; esac
done < <(declare -F)
task_found=$(printf '%s\n' "${task_runners[@]}" | /usr/bin/sort)
[ "$task_found" = $'bg_begin\nstep' ] || { printf 'STOP: process runners differ: %s\n' "$task_found" >&2; exit 2; }
task_found=$(printf '%s\n' "${task_store_functions[@]}" | /usr/bin/sort)
[ "$task_found" = $'bg_begin\ncost_file\ncost_record\ninstall_cli\nmemo_entry\nmemo_path\nmemo_step\nreads_loaded_state\nself_test\nstep_cost' ] || {
    printf 'STOP: store functions differ: %s\n' "$task_found" >&2; exit 2;
}
printf 'runners\tbg_begin\tstep\n'
for task_function in "${task_store_functions[@]}"; do
    printf 'store-function\t%s\t' "$task_function"
    declare -f "$task_function" | /usr/bin/base64 -w0
    printf '\n'
done
date() { printf '%s\n' "$task_date"; }
CONTROL=$K0CONTROL
mkdir -p "$CONTROL"
ROWS=(); FAILED=0; OVER=0; TIER_BUDGET_US=0; T_START=$(now_us)
MEMO_TREE=""; INSTALL_KEY=""; BG_DIR=""
task_line() {
    local task_kind=$1 task_name=$2
    shift 2
    printf 'line\t%s\t%s\t%s\t' "$task_kind" "$task_name" "${JAVA_OPTS-}"
    printf '%s\0' "$@" | /usr/bin/base64 -w0
    printf '\n'
}
step() {
    local name=$1
    shift
    [ "$FAILED" = 0 ] || return 0
    task_line step "$name" "$@"
    add_row "$name" ok 0.0 none 0.0
    return 0
}
bg_begin() {
    local name=$1
    shift
    [ "$FAILED" = 0 ] || return 0
    memo_prepare
    record QUEUE "$name"
    [ -n "$BG_DIR" ] || { BG_DIR="$CONTROL/pool"; mkdir -p "$BG_DIR"; }
    local slot entry cap="${BG_CPU_CAP_MS:-}"
    bg_slot_get "$name"; slot=$BG_SLOT
    entry=$(memo_path "$(memo_key "${BG_TREE:-$MEMO_TREE}" "$name" "$@")")
    if [ "${BG_ALWAYS:-0}" = 1 ]; then entry=""
    elif [ -f "$entry" ]; then : > "$slot.hit"; record HIT "$name"; return 0; fi
    [ "${BG_HITONLY:-0}" != 1 ] || return 0
    task_line bg "$name" "$@"
    [ "$cap" != runs ] || cap=""
    printf '%s\n' "$entry" > "$slot.entry"
    printf 'none\n' > "$slot.limit"
    printf '%s\n' "$cap" > "$slot.cap"
    printf '%s\n' "$name" > "$slot.name"
    printf '%s\n' "${BG_PROBE_AFTER:-0}" > "$slot.after"
    now_us > "$slot.start"
    cp "$slot.start" "$slot.end"
    : > "$slot.out"
    printf '0\n' > "$slot.cpu"
    # bg_end reads the completed slot before it uses the identity. No child is started.
    printf '%s\n' "$BASHPID" > "$slot.pid"
    printf '0 0\n' > "$slot.done"
    return 0
}
unset DEEP_MUTATION AFFECTED AFFECTED_SINCE GATE_FRESH
case "$task_route" in
    t0) short_jvm; tier_t0;;
    gate) short_jvm; tier_gate;;
    deep) tier_deep;;
    deep-affected) AFFECTED=1 AFFECTED_SINCE=probe-revision tier_deep;;
esac
[ "$FAILED" = 0 ] || { printf 'STOP: route failed\n' >&2; exit 2; }
printf 'install-key\t%s\n' "$INSTALL_KEY"
printf 'control\t%s\n' "$CONTROL"
printf 'rows\t%s\n' "${#ROWS[@]}"
for task_row in "${ROWS[@]}"; do printf 'row\t%s\n' "$task_row"; done

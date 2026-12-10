#!/usr/bin/env bash
# open-reading.sh <root>: one capped pool step that ends while a reading of the probe is still open, as <root>'s scripts judge it.
# The tier is a stand-in (the self-test's form: scripts/gate.sh as a library, a fake probe, a calibrated burn), the judgement is the root's.
#   reading 1: four times the quiet CPU, complete at once; it overlaps the step
#   reading 2: the quiet CPU (factor 1.00); it starts before the step ends and is written to the log only after the step has ended:
#              when the queue has returned (the driver closes it), or 3 s after the step's last command, whichever is first, so
#              a root that waits for the open reading inside the queue is not held by this driver
#   the step:  twice its cap of CPU (so under the cap at factor 4.00, over it at factor 1.00); it ends when reading 1 is in the log
#              and reading 2 has started
#   the pool:  two slots, a second step that holds its slot and a third that waits for one, so the queue (q_run) is still
#              starting steps when the capped step ends, as the gate's queue is for all but its last sets
# Prints "row: <the step's row>", then the lines run.sh compares: "verdict: <the row's result>", "factor: <the row's factor>",
# "readings: <the two readings' factors>", "memo: <n>" (the step's memo entries after the tier) and "tier: passed|failed".
# No line depends on a time: the order is forced by files, and every wait has a deadline that only ends a stuck run.
set -uo pipefail
root="$1"
cd "$root" || exit 2
unset BG_ALWAYS BG_CPU_CAP_MS BG_HITONLY BG_NOWAIT BG_PROBE_AFTER BG_TREE Q_FINISH_STARTED STEP_TREE
set -- --library
. scripts/gate.sh
bgm="$(mktemp -d)"; bgc="$(mktemp -d)"; bgp="$(mktemp -d)"
mkdir -p "$bgm/lean"; ( cd "$bgm" && git init -q . && echo a > f.txt && git add f.txt )
probe_check() { return 0; }
probe_quiet_ms() { echo 4000; }
probe_cpu_ms() {
  if [ ! -e "$bgp/r1" ]; then : > "$bgp/r1"; echo 16000; return 0; fi
  : > "$bgp/r2.open"
  local deadline=$((SECONDS + 30)) seen=""
  until [ -e "$bgp/close" ]; do
    if [ -e "$bgp/a.exiting" ]; then [ -n "$seen" ] || seen="$SECONDS"; ((SECONDS - seen < 3)) || break; fi
    ((SECONDS < deadline)) || return 1
    /usr/bin/sleep .02
  done
  echo 4000
}
PROBE_PERIOD_S=0.1
burn='for ((i = 0; i < 400000; i++)); do :; done'
ctmp="$(mktemp)"; ( bash -c "$burn"; cpu_record "$ctmp" ); read -r cal < "$ctmp"; rm -f "$ctmp"; capms=$(( cal / 2 + 1 ))
st_open() {
  BG_MAX=2
  BG_CPU_CAP_MS="$capms" q_add "open reading" - bash -c "$burn"'
    deadline=$((SECONDS + 30))
    until [[ -s "$1/probe.log" && -e "$2/r2.open" ]]; do ((SECONDS < deadline)) || exit 124; /usr/bin/sleep .02; done
    : > "$2/a.exiting"' burn "$CONTROL/pool" "$bgp"
  q_add "holds a slot" - bash -c 'deadline=$((SECONDS + 60)); until [ -e "$0/b.go" ]; do ((SECONDS < deadline)) || exit 124; /usr/bin/sleep .02; done' "$bgp"
  q_add "waits for a slot" - /usr/bin/true
  q_run
  : > "$bgp/close"
  local deadline=$((SECONDS + 30))
  until [ "$(wc -l < "$CONTROL/pool/probe.log")" -ge 2 ]; do ((SECONDS < deadline)) || break; /usr/bin/sleep .02; done
  cp "$CONTROL/pool/probe.log" "$bgp/probe.log"
  : > "$bgp/b.go"
  bg_end "open reading"; bg_end "holds a slot"; bg_end "waits for a slot"
}
out="$( cd "$bgm" && ACHATES_CACHE="$bgc" run_tier open-reading 0 st_open 2>&1 )"; rc=$?
[ -z "${OPEN_READING_LOG:-}" ] || printf '%s\n' "$out" > "$OPEN_READING_LOG"
row="$(grep '^open reading ' <<< "$out" | head -1 | tr -s ' ')"
echo "row: ${row:-none}"
[ -n "$row" ] || { echo "open-reading.sh: the tier printed no row for the step; its output ends:"; tail -n 12 <<< "$out" | sed 's/^/  /'; } >&2
case "$row" in
  "open reading OVER CAP "*) echo "verdict: OVER CAP"; echo "factor: $(cut -d' ' -f8 <<< "$row")";;
  "open reading ok "*) echo "verdict: ok"; echo "factor: $(cut -d' ' -f7 <<< "$row")";;
  *) echo "verdict: ?"; echo "factor: ?";;
esac
echo "readings: $(awk '{ printf "%s%.2f", (NR > 1 ? " " : ""), ($3 / 4000 < 1 ? 1 : $3 / 4000) } END { print "" }' "$bgp/probe.log" 2>/dev/null | cut -d' ' -f1-2)"
echo "memo: $(grep -rlx 'open reading' "$bgc" 2>/dev/null | wc -l)"
echo "tier: $([ "$rc" = 0 ] && echo passed || echo failed)"
rm -rf "$bgm" "$bgc" "$bgp"

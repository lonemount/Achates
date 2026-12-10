#!/usr/bin/env bash
# stop-open.sh <root> [late]: a tier that is stopped (as the supervisor stops it at its wall-clock limit: TERM to the tier's shell and to
# everything it started) while a capped pool step has finished and a reading of the probe that overlaps its run is still open, as
# <root>'s scripts record it. The tier is the stand-in of tools/open-reading.sh (scripts/gate.sh as a library, a fake probe, a
# calibrated burn); the handler, the settlement and the memo are the root's.
#   reading 1: four times the quiet CPU, complete at once; it overlaps the step
#   reading 2: starts before the step ends and never reaches the log: the stop ends the sampler inside it
#   the step:  twice its cap of CPU (under the cap at factor 4.00, over it at any factor below 2.00); it ends when reading 1 is in the
#              log and reading 2 has started
#   the pool:  two slots, a second step that holds its slot and a third that waits for one: the queue is still starting steps
#   the stop:  when the step's command has returned (its .done exists): TERM to the sampler, then to what it had started (the
#              supervisor's order, a process before its children: a probe program that ended first would be a failed reading, which
#              is another case); when the tier's shell has reaped the sampler, TERM to the tier's shell, again every 20 ms until it
#              has ended. The supervisor sends TERM to all of them in one pass and repeats the pass every 20 ms (GateSupervisor.java,
#              signal(processes, 15, -1) in its loop); the shell runs its handler (tier_term) when its current command returns, the
#              sampler dies at once, so the sampler is gone when the handler looks. The order is forced here by files and /proc, not
#              by a time.
#   late:      between the sampler's end and the first TERM to the tier's shell, the shell goes on for three more polls (counted by
#              a wrapper of bg_pause that appends a line after each). That is the tier whose handler did not run at the first TERM:
#              bash 5.2.21 loses a trap that falls into the expansion of a command substitution ("trap: line 2: unexpected EOF
#              while looking for matching `)'", the handler not run), and the shell then goes on as if nothing had been sent until
#              the supervisor's next pass. Without the repeat above, this script waited for ever on such a tier (round 3).
# The step's verdict needed reading 2 (the rule: the lowest factor of the readings that overlap its run), and reading 2 will never
# be: the pass must not be recorded. On main nothing is recorded at a stop.
# Prints the lines run.sh compares: "step: finished before the stop|…", "reading 2: open at the stop|…", "sampler: gone before the
# tier's stop|…", with late "tier: went on for three polls after the sampler had gone|…", "tier: stopped|…", "settled: <the step's
# verdict, or none>", "memo: <n>" (the step's memo entries after the stop).
# Every wait has a deadline that only ends a stuck run.
set -uo pipefail
root="$1"; late="${2:-}"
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
  local deadline=$((SECONDS + 60))
  until [ -e "$bgp/close" ]; do ((SECONDS < deadline)) || return 1; /usr/bin/sleep .02; done
  echo 4000
}
PROBE_PERIOD_S=0.1
# every poll of the tier's shell leaves a line (the root's bg_pause, then the line)
eval "$(declare -f bg_pause | sed '1s/^bg_pause /bg_pause_root /')"
bg_pause() { bg_pause_root; echo >> "$bgp/polls"; }
burn='for ((i = 0; i < 400000; i++)); do :; done'
ctmp="$(mktemp)"; ( bash -c "$burn"; cpu_record "$ctmp" ); read -r cal < "$ctmp"; rm -f "$ctmp"; capms=$(( cal / 2 + 1 ))
st_stop() {
  BG_MAX=2
  BG_CPU_CAP_MS="$capms" q_add "open reading" - bash -c "$burn"'
    deadline=$((SECONDS + 30))
    until [[ -s "$1/probe.log" && -e "$2/r2.open" ]]; do ((SECONDS < deadline)) || exit 124; /usr/bin/sleep .02; done' burn "$CONTROL/pool" "$bgp"
  q_add "holds a slot" - bash -c 'deadline=$((SECONDS + 60)); until [ -e "$0/b.go" ]; do ((SECONDS < deadline)) || exit 124; /usr/bin/sleep .02; done' "$bgp"
  q_add "waits for a slot" - /usr/bin/true
  bg_slot_get "open reading"; printf '%s\n' "$BG_SLOT" > "$bgp/slot.tmp" && mv "$bgp/slot.tmp" "$bgp/slot"
  q_run
  while :; do bg_pause; done
}
wait_for() {   # wait_for <seconds> <test words...>: 0 when the test holds within the deadline
  local deadline=$((SECONDS + $1)); shift
  until "$@"; do ((SECONDS < deadline)) || return 1; /usr/bin/sleep .02; done
}
gone() { [ ! -e "/proc/$1" ]; }
ended() { local s; read -r s < "/proc/$1/stat" || return 0; [[ "${s##*) }" == Z* ]]; } 2> /dev/null   # gone, or waiting to be reaped
polls() { local n; n="$(wc -l < "$bgp/polls" 2> /dev/null)"; echo "${n:-0}"; }
polled() { [ "$(polls)" -ge "$1" ]; }
tree_below() {   # the processes a process started, nearest first
  local c children task
  for task in /proc/"$1"/task/*/children; do
    [[ -r "$task" ]] || continue
    children=""; read -r children < "$task" || :
    for c in $children; do echo "$c"; tree_below "$c"; done
  done
}
( cd "$bgm" && ACHATES_CACHE="$bgc" run_tier stop-open 0 st_stop > "$bgp/tier.log" 2>&1 ) & tier=$!
slot=""; pool=""; sampler=""
if wait_for 30 test -s "$bgp/slot"; then read -r slot < "$bgp/slot"; pool="${slot%/*}"; fi
if [ -n "$slot" ] && wait_for 60 test -f "$slot.done"; then
  read -r rc _ < "$slot.done"; echo "step: $([ "$rc" = 0 ] && echo "finished before the stop" || echo "ended with $rc")"
else echo "step: not finished"; fi
if [ -e "$bgp/r2.open" ] && [ "$(wc -l < "$pool/probe.log" 2>/dev/null)" = 1 ]; then echo "reading 2: open at the stop"
else echo "reading 2: not open ($(wc -l < "$pool/probe.log" 2>/dev/null) line(s) in the log)"; fi
[ ! -f "$pool/probe.spid" ] || read -r sampler < "$pool/probe.spid"
if [ -n "$sampler" ]; then
  below="$(tree_below "$sampler")"
  kill -TERM "$sampler" 2> /dev/null
  if wait_for 20 gone "$sampler"; then echo "sampler: gone before the tier's stop"; else echo "sampler: still there after 20 s"; fi
  for p in $below; do kill -TERM "$p" 2> /dev/null; done
else echo "sampler: none"; fi
if [ "$late" = late ]; then
  if wait_for 20 polled "$(( $(polls) + 3 ))"; then echo "tier: went on for three polls after the sampler had gone"; else echo "tier: no three polls in 20 s"; fi
fi
deadline=$((SECONDS + 20)); killed=0
until ended "$tier"; do
  kill -TERM "$tier" 2> /dev/null
  ((SECONDS < deadline)) || { kill -KILL "$tier" 2> /dev/null; killed=1; break; }
  /usr/bin/sleep .02
done
wait "$tier" 2> /dev/null; trc=$?
if [ "$killed" = 1 ]; then echo "tier: not ended by TERM in 20 s"; else echo "tier: $([ "$trc" != 0 ] && echo stopped || echo "ended with 0")"; fi
if [ -n "$slot" ] && [ -f "$slot.settled" ]; then echo "settled: $(cat "$slot.settled")"; else echo "settled: none"; fi
echo "memo: $(grep -rlx 'open reading' "$bgc" 2>/dev/null | wc -l)"
[ -z "${STOP_OPEN_LOG:-}" ] || cp "$bgp/tier.log" "$STOP_OPEN_LOG"
# what the tier left: the steps' shells end here and are waited for, so that nothing writes to the pool while it is removed
: > "$bgp/close"
if [ -n "$pool" ]; then
  for f in "$pool"/*.pid; do [ -e "$f" ] || continue; read -r p < "$f"; kill_tree "$p"; done
  for f in "$pool"/*.pid; do [ -e "$f" ] || continue; read -r p < "$f"; wait_for 5 gone "$p" || :; done
fi
control="${pool%/pool}"
case "$control" in /tmp/tmp.*) rm -rf "$control" 2> /dev/null;; esac
rm -rf "$bgm" "$bgc" "$bgp" 2> /dev/null

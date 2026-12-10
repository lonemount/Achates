#!/usr/bin/bash
# A helper of tools/reap.sh (not a fixture): the tier's bash for checks 11 to 14 (M5-cpubudget-f3), which the supervisor under test
# starts as it starts scripts/gate.sh (`reap-tier.sh --supervised <control> <tier>`, after sourcing the environment file reap.sh wrote
# into <control>). As tools/tier.sh, it sources the branch's scripts/gate-budget.sh (processes_end), and nothing of gate.sh's prelude.
# The processes it makes are tools/reap.py's. From the environment file: M5CB_ROOT, M5CB_OUT (as tools/tier.sh), M5CB_N (the burst),
# and M5CB_MODE:
#   census     checks 11 and 12. A holder that keeps 5 zombies of its own (parent alive); a daemon whose main thread leaves (leader)
#              and two single-threaded daemons; then, at once, 20 zombies adopted a second after they ended (late), a nested
#              subreaper's zombie and running grandchild (twice) and the burst of M5CB_N orphans. When none of those runs any more, one
#              second, then census 1. Then the leader, the daemons and the holder are released; when all have ended, one second, then
#              census 2. Then processes_end, as run_tier ends a tier; the daemon row the supervisor wrote at its end of cleanup; E.
#   exit37     check 13. Writes `ready`, waits for `go` (tools/stopreaper.py has stopped the JDK thread that waits for this bash),
#              starts a burst of 8 orphans that end around its exit, declares a verdict and exits 37.
#   noverdict  check 14. A burst of M5CB_N orphans, then the bash exits 0 with no verdict.
#   hang       check 14. A burst of M5CB_N orphans, then the bash sleeps past the supervisor's limit.
#   churn      check 16 (--deep). Orphans at 15 a second for 120 s; at 0, 30, 60, 90 and 120 s, the supervisor's zombies and its own
#              CPU (utime + stime, ticks) to M5CB_OUT/churn; then processes_end and E.
# Writes to M5CB_OUT: bash.pid, census (one line per census), leader (its state at census 1 and after its release), daemon (the row
# and the daemons' own CPU), at-e (as tools/tier.sh), log (what went wrong, if anything).
set -u
control="$2"
. "$M5CB_ROOT/scripts/gate-budget.sh"
CONTROL="$control"
here="$M5CB_ROOT/tests/fixtures/review/M5-cpubudget/tools"
out="$M5CB_OUT"; sup="$PPID"; class=org.gradle.launcher.daemon.bootstrap.GradleDaemon
py() { /usr/bin/python3 -I -S "$here/reap.py" "$@"; }
printf '%s\n' "$$" > "$out/bash.pid"

# scan: count, in all of /proc, the zombies whose parent is the supervisor (zs: one task, an ended thread group), the processes in
# state Z whose parent is the supervisor and that list more than one task (zl: a leader whose other threads run, which Z1 keeps), the
# zombies whose parent is the holder (zh), and the processes named m5cbr-burst, -late, -sub or -twice that are not zombies (running)
scan() {
  local f s comm rest state parent t n
  zs=0; zl=0; zh=0; running=0
  for f in /proc/[0-9]*/stat; do
    { read -r s < "$f"; } 2> /dev/null || continue
    comm="${s#*(}"; comm="${comm%)*}"; rest="${s##*) }"; state="${rest%% *}"; rest="${rest#* }"; parent="${rest%% *}"
    if [[ "$state" == Z ]]; then
      if [[ "$parent" == "$sup" ]]; then
        n=0; for t in "${f%/stat}"/task/*; do [[ -e "$t" ]] && n=$((n + 1)); done
        if (( n > 1 )); then zl=$((zl + 1)); else zs=$((zs + 1)); fi
      elif [[ "$parent" == "$hold" ]]; then zh=$((zh + 1)); fi
    else
      case "$comm" in m5cbr-burst|m5cbr-late|m5cbr-sub|m5cbr-twice) running=$((running + 1)) ;; esac
    fi
  done
}
census() {
  scan
  printf '%s supervisor-zombies %d kept-leaders %d holder-zombies %d running %d\n' "$1" "$zs" "$zl" "$zh" "$running" >> "$out/census"
}
# state_of <pid> <start>: gone (no such process, or another with that pid), or the state letter and the number of tasks
state_of() {
  local s f t n=0
  { read -r s < "/proc/$1/stat"; } 2> /dev/null || { echo gone; return; }
  read -r -a f <<< "${s##*) }"
  [[ "${f[19]}" == "$2" ]] || { echo gone; return; }
  for t in /proc/"$1"/task/*; do [[ -e "$t" ]] && n=$((n + 1)); done
  echo "${f[0]} $n"
}
# until_true <seconds> <command>...: run the command every 20 ms until it succeeds; 1 when the seconds run out
until_true() {
  local i n=$(( $1 * 50 )); shift
  for ((i = 0; i < n; i++)); do "$@" && return 0; /usr/bin/sleep 0.02; done
  return 1
}
none_running() { scan; (( running == 0 )); }
ended() { local s; s="$(state_of "$1" "$2")"; [[ "$s" == gone || "$s" == "Z 1" ]]; }
pidof_out() { local p s; [[ -s "$1.pid" ]] && read -r p s < "$1.pid" && printf '%s %s\n' "$p" "$s"; }

hold=-1
case "$M5CB_MODE" in
  census)
    py hold 5 "$out/release-hold"
    until_true 10 eval '[[ -s "$out/release-hold.pid" ]]' && read -r hold < "$out/release-hold.pid" || echo "the holder wrote no pid" >> "$out/log"
    py leader "$out/own-leader" "$out/release" "$class"
    py daemon "$out/own-d1" "$out/release" "$class"
    py daemon "$out/own-d2" "$out/release" "$class"
    py late 20; py twice; py burst "$M5CB_N"
    until_true 60 none_running || echo "the late, twice and burst processes still ran after 60 s" >> "$out/log"
    # how long the supervisor took to have none (a reading for the record, not judged: census 1, a second after, is the check)
    last="${EPOCHREALTIME/./}"; lag=""
    while (( ${EPOCHREALTIME/./} - last < 1000000 )); do scan; (( zs > 0 )) || { lag=$(( (${EPOCHREALTIME/./} - last) / 1000 )); break; }; done
    printf 'lag %s ms (from the end of the last orphan until no zombie of the supervisor; - when not within the second)\n' "${lag:--}" >> "$out/census"
    wait_us=$(( last + 1000000 - ${EPOCHREALTIME/./} ))
    (( wait_us <= 0 )) || /usr/bin/sleep "0.$(printf '%06d' "$wait_us")"
    census 1
    until_true 10 pidof_out "$out/own-leader" > /dev/null || echo "the leader wrote no pid" >> "$out/log"
    read -r lp ls < "$out/own-leader.pid"
    # the leader's main thread left after 0.6 s; its second thread waits for the release
    until_true 10 eval '[[ "$(state_of "$lp" "$ls")" == "Z 2" ]]' || true
    printf 'census-1 %s\n' "$(state_of "$lp" "$ls")" > "$out/leader"
    : > "$out/release"; : > "$out/release-hold"
    for o in own-leader own-d1 own-d2; do
      until_true 10 pidof_out "$out/$o" > /dev/null || { echo "$o wrote no pid" >> "$out/log"; continue; }
      read -r p s < "$out/$o.pid"
      until_true 20 ended "$p" "$s" || echo "$o did not end in 20 s" >> "$out/log"
    done
    until_true 20 eval '(( $(scan; echo "$zh") == 0 ))' || true
    /usr/bin/sleep 1
    census 2
    printf 'census-2 %s\n' "$(state_of "$lp" "$ls")" >> "$out/leader"
    processes_end; rc=$?
    row=-; [ ! -f "$control/daemon-cpu-us" ] || read -r row < "$control/daemon-cpu-us"
    own=0; for o in own-leader own-d1 own-d2; do read -r t < "$out/$o" && own=$((own + t)); done
    printf 'row-us %s own-ticks %s\n' "$row" "$own" > "$out/daemon"
    printf '%s ended\n' "$rc" > "$out/at-e"
    printf 'ok\n' > "$control/verdict"
    exit 0 ;;
  exit37)
    : > "$out/ready"
    until [[ -f "$out/go" ]]; do /usr/bin/sleep 0.01; done
    py burst 8
    printf 'FAILED, stand-in exit 37\n' > "$control/verdict"
    exit 37 ;;
  churn)   # check 16: orphans at 15 a second for 120 s; five readings, 30 s apart, of the supervisor's zombies and its own CPU
    py churn 120 15 & churner=$!
    t0="${EPOCHREALTIME/./}"
    for i in 0 1 2 3 4; do
      now="${EPOCHREALTIME/./}"; wait_us=$(( t0 + i * 30000000 - now ))
      (( wait_us <= 0 )) || /usr/bin/sleep "$((wait_us / 1000000)).$(printf '%06d' $((wait_us % 1000000)))"
      scan; read -r s < "/proc/$sup/stat"; read -r -a f <<< "${s##*) }"
      printf 'at %d zombies %d cpu %d\n' "$((i * 30))" "$zs" "$(( f[11] + f[12] ))" >> "$out/churn"
    done
    wait "$churner"
    processes_end; rc=$?
    printf '%s ended\n' "$rc" > "$out/at-e"
    printf 'ok\n' > "$control/verdict"
    exit 0 ;;
  noverdict) py burst "$M5CB_N"; exit 0 ;;
  hang) py burst "$M5CB_N"; : > "$out/reached"; /usr/bin/sleep 60; exit 0 ;;
esac

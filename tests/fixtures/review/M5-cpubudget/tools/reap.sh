#!/usr/bin/bash
# Checks 11 to 14 of run.sh, and with --deep 15 and 16 (M5-cpubudget-f3, the reviewer step; docs/reviews/M5-cpubudget-f3.md). Not a
# fixture. The property (decision "M5-cpubudget-f2", Z1, Z2, Z4): the supervisor reaps each process it adopts at the first sample
# after the process's thread group has ended, by its pid, never the tier's bash, after the daemon row's last reading of it; so no
# zombie of the supervisor stays a second, whatever way the process came to it, and the supervisor's own CPU does not grow with the
# number of processes that have ended; a zombie leader whose threads run is not reaped; the daemon row keeps a daemon's final CPU; the
# tier's exit code, its limit and its no-verdict end are what they were.
#   bash tools/reap.sh [--deep] [--only <check>] <repo root> <classes of the supervisor under test>
# (--only: one check, for the review's power runs on planted supervisors; run.sh runs them all)
# Each check runs the supervisor (as scripts/gate-supervise.sh starts it: env -i, the same JVM flags) on tools/reap-tier.sh, whose
# processes are tools/reap.py's.
#  11. Z1 and Z4 (a) at n = 1,500: one second after the last of 1,500 orphans, 20 zombies adopted a second late, a zombie and a running
#      process that re-parent twice (through a nested subreaper) have ended, while the tier runs, /proc has no zombie whose parent is
#      the supervisor (exact; a process in state Z that lists more than one task is a leader whose threads run, counted apart), and
#      the holder (a live parent) still has its 5; the zombie leader whose second thread runs is kept (Z, two tasks); a second after the holder and the leader end, still none, and the leader is gone. processes_end then ends the
#      tier, as run_tier does.
#  12. Z2 and Z4 (c): the daemon row that the supervisor writes at the end of cleanup holds at least the CPU that three daemons (one
#      whose main thread left first) read of themselves at their end, in ticks: each ended between two samples while it burned CPU.
#  13. Z1, "never the tier's bash", and Z4 (d): tools/stopreaper.py stops the JDK thread that waits for the tier's bash (ptrace), the
#      bash declares a verdict and exits 37 while 8 adopted orphans end around it; for a second the bash must stay a zombie, and then
#      the supervisor must exit 37. Without the stop, the JDK's thread takes the status at once and the check would show nothing.
#  14. the ends (Z4 (e)): the tier's bash exits with no verdict, or hangs past the limit (the self-test tier, 2 s), just after it
#      leaves 200 orphans: `total FAILED, no verdict` / `FAILED, wall-clock limit`, a non-zero exit, and no orphan runs after.
# --deep (make deep):
#  15. Z4 (b): tools/orphans.sh 0 and 1500 (the gate's prelude, then n orphans, then a stage), with a stand-in stage, a step that
#      sleeps 40 s: the supervisor's own CPU (utime + stime) between the censuses `orphaned` and `after` grows by at most 1 CPU s
#      from n = 0 to n = 1,500, and the census `after` has no zombie of the supervisor.
#  16. a long tier: orphans at 15 a second for 120 s (1,800); at every 30 s the supervisor has at most 100 zombies, and its own CPU
#      from 90 to 120 s is at most 1 CPU s more than from 30 to 60 s (the first 30 s hold the JVM's warm-up): process slots and the
#      walks' cost do not grow with the tier's length. (At 50 a second, main's sampling thread fills one core by 1,500 zombies, and
#      its CPU per 30 s then stops growing: the rate is one at which main's growth shows.)
# Exit 0 when all pass. Cost (gate form): about 10 container CPU s, 25 s of wall.
set -u
deep=0; only=""
while :; do
  case "${1:-}" in --deep) deep=1; shift ;; --only) only="$2"; shift 2 ;; *) break ;; esac
done
want() { [ -z "$only" ] || [ "$only" = "$1" ]; }
root="$1"; classes="$2"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
tmp="$(mktemp -d)"
pids=()
finish() { local p; for p in "${pids[@]}"; do kill -KILL "$p" 2> /dev/null; done; rm -rf "$tmp"; }
trap finish EXIT
fails=0
fail() { echo "   FAIL $1"; fails=$((fails + 1)); }
hz="$(/usr/bin/getconf CLK_TCK)"
java_cmd=(/usr/bin/env -i PATH=/usr/bin:/bin LC_ALL=C /opt/java/openjdk/bin/java --enable-preview --enable-native-access=ALL-UNNAMED
  -XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC -cp "$classes" GateSupervisor)

# marked: the processes named m5cbr-* (tools/reap.py's) that are not zombies, as `pid:name`, one line; they are killed
marked() {
  local f s comm state list=""
  for f in /proc/[0-9]*/stat; do
    { read -r s < "$f"; } 2> /dev/null || continue
    comm="${s#*(}"; comm="${comm%)*}"; state="${s##*) }"; state="${state%% *}"
    [[ "$comm" == m5cbr-* && "$state" != Z ]] || continue
    f="${f#/proc/}"; list+=" ${f%/stat}:$comm"; kill -KILL "${f%/stat}" 2> /dev/null
  done
  printf '%s\n' "${list# }"
}
# run <tier> <mode> <n> [stop]: one supervised run of tools/reap-tier.sh; with `stop`, under tools/stopreaper.py. Sets out (what
# the supervisor printed), rc (its exit code) and dir (what the tier wrote back), and checks what must hold of every run: the
# supervisor did not die of an exception, and no process of tools/reap.py's runs after it.
run() {
  local c left limit=120
  [ "$2" != churn ] || limit=300
  c="$(mktemp -d "$tmp/control.XXXX")"; dir="$(mktemp -d "$tmp/out.XXXX")"
  printf 'export M5CB_ROOT=%q M5CB_OUT=%q M5CB_MODE=%q M5CB_N=%q\n' "$root" "$dir" "$2" "$3" > "$c/environment"
  if [ "${4:-}" = stop ]; then
    out="$(/usr/bin/timeout -s KILL "$limit" /usr/bin/python3 -I -S "$here/stopreaper.py" "$dir" "${java_cmd[@]}" "$c" "$here/reap-tier.sh" "$1" 2>&1)"; rc=$?
  else
    out="$(/usr/bin/timeout -s KILL "$limit" "${java_cmd[@]}" "$c" "$here/reap-tier.sh" "$1" 2>&1)"; rc=$?
  fi
  local p; for p in bash jvm; do [ ! -f "$dir/$p.pid" ] || { read -r p < "$dir/$p.pid"; pids+=("$p"); }; done
  grep -E '^total|Exception|^[[:space:]]+at GateSupervisor' <<< "$out" | head -3 | sed 's/^/   | /'
  ! grep -q '^Exception in thread' <<< "$out" || fail "$2: the supervisor died: $(grep -m1 '^Exception in thread' <<< "$out")"
  left="$(marked)"; [ -z "$left" ] || fail "$2: processes of tools/reap.py's still run after the supervisor: $left"
  [ ! -s "$dir/log" ] || fail "$2: the tier: $(tr '\n' '|' < "$dir/log")"
}
line() { grep -m1 "^$2 " "$dir/$1" 2> /dev/null; }

if want 11 || want 12; then
echo "== 11. Z1, Z4 (a): no zombie of the supervisor a second after 1,500 orphans (and late, twice-reparented ones) have ended"
run deep census 1500
sed 's/^/   | census /' "$dir/census" 2> /dev/null
[ "$(line census 1)" = "1 supervisor-zombies 0 kept-leaders 1 holder-zombies 5 running 0" ] \
  || fail "11: census 1 (a second after the last orphan ended) reads '$(line census 1)' (wanted no zombie of the supervisor, the leader kept, the holder's 5)"
[ "$(line census 2)" = "2 supervisor-zombies 0 kept-leaders 0 holder-zombies 0 running 0" ] \
  || fail "11: census 2 (a second after the holder and the leader ended) reads '$(line census 2)' (wanted none)"
[ "$(line leader census-1)" = "census-1 Z 2" ] \
  || fail "11: the leader whose second thread runs reads '$(line leader census-1)' at census 1 (wanted kept: 'Z 2')"
[ "$(line leader census-2)" = "census-2 gone" ] \
  || fail "11: the leader reads '$(line leader census-2)' a second after its last thread ended (wanted 'gone')"
at_e=""; [ ! -f "$dir/at-e" ] || read -r at_e < "$dir/at-e"
[ "$at_e" = "0 ended" ] || fail "11: processes_end returned '$at_e' (wanted '0 ended')"
[ "$rc" = 0 ] || fail "11: the supervisor exited $rc after the tier's verdict"

echo "== 12. Z2, Z4 (c): the daemon row keeps each daemon's final CPU"
read -r _ row _ own < "$dir/daemon" 2> /dev/null || { row=""; own=""; }
echo "   | row $row us, the daemons' own $own ticks at their end (CLK_TCK $hz)"
if ! [[ "$row" =~ ^[0-9]+$ && "$own" =~ ^[0-9]+$ ]]; then fail "12: no daemon row or no daemon reading: '$(cat "$dir/daemon" 2> /dev/null)'"
elif (( own < 3 * 25 )); then fail "12: the daemons read $own ticks of their own: they did not burn"
elif (( row * hz < own * 1000000 )); then fail "12: the daemon row holds $row us, less than the $own ticks the daemons read of themselves at their end"; fi

fi
if want 13; then
echo "== 13. Z1, Z4 (d): the tier's bash is never reaped by the supervisor; its exit code 37 stays (the JDK's waiting thread stopped)"
run deep exit37 0 stop
sed 's/^/   | reaper: /' "$dir/reaper" 2> /dev/null
grep -qx 'process reaper stopped' "$dir/reaper" 2> /dev/null || fail "13: the JDK's waiting thread was not stopped: the check shows nothing"
grep -qx "the tier's bash stayed a zombie 1 s" "$dir/reaper" 2> /dev/null \
  || fail "13: $(grep -m1 "the tier's bash" "$dir/reaper" 2> /dev/null || echo "the tier's bash never ended")"
grep -q '^total FAILED, stand-in exit 37 ' <<< "$out" || fail "13: no total line 'FAILED, stand-in exit 37'"
[ "$rc" = 37 ] || fail "13: the supervisor exited $rc (wanted the tier's 37)"

fi
if want 14; then
echo "== 14. Z4 (e): the tier's bash ends with no verdict, or at the limit, just after it leaves 200 orphans"
run deep noverdict 200
grep -q '^total FAILED, no verdict ' <<< "$out" || fail "14 (no verdict): no total line 'FAILED, no verdict'"
[ "$rc" != 0 ] || fail "14 (no verdict): the supervisor exited 0"
run --supervisor-test hang 200
grep -q '^total FAILED, wall-clock limit ' <<< "$out" || fail "14 (limit): no total line 'FAILED, wall-clock limit'"
[ "$rc" != 0 ] || fail "14 (limit): the supervisor exited 0"

fi
if (( deep )) && want 15; then
  echo "== 15. Z4 (b): tools/orphans.sh 0 and 1500 with a 40 s stand-in stage: the supervisor's own CPU does not grow with n"
  for n in 0 1500; do
    o="$(cd "$root" && /usr/bin/timeout -s KILL 600 /usr/bin/bash "$here/orphans.sh" "$n" sleep:40 2>&1)"; r=$?
    grep -E '^(stand-in stage|the gate|total)|^(before|orphaned|after) ' <<< "$o" | sed "s/^/   | n=$n: /"
    [ "$r" = 0 ] || fail "15: orphans.sh $n exited $r"
    a="$(/usr/bin/awk '$1 == "orphaned" { o = $NF } $1 == "after" { a = $NF } END { if (o != "" && a != "") print a - o }' <<< "$o")"
    z="$(/usr/bin/awk '$1 == "after" && $6 " " $7 " " $8 == "of the supervisor" { print $9 }' <<< "$o")"
    [ "$z" = 0 ] || fail "15: orphans.sh $n: the census after the stage has '$z' zombies of the supervisor (wanted 0)"
    eval "cpu$n=\${a:-}"
  done
  if [[ -z "$cpu0" || -z "$cpu1500" ]]; then fail "15: no supervisor CPU between the censuses"
  else
    echo "   | the supervisor's own CPU between orphaned and after: n=0 $cpu0 ticks, n=1500 $cpu1500 ticks"
    (( (cpu1500 - cpu0) * 1 <= hz )) || fail "15: n=1500 exceeds n=0 by $((cpu1500 - cpu0)) ticks, more than 1 CPU s"
  fi
fi
if (( deep )) && want 16; then
  echo "== 16. a long tier: 1,800 orphans over 120 s; the supervisor's zombies and its CPU per 30 s stay flat"
  run deep churn 6000
  sed 's/^/   | /' "$dir/churn" 2> /dev/null
  w="$(/usr/bin/awk '{ z = $4 > z ? $4 : z; c[NR] = $6 } END { if (NR == 5) print z, c[3] - c[2], c[5] - c[4] }' "$dir/churn" 2> /dev/null)"
  read -r zmax first last <<< "$w"
  if [ -z "$w" ]; then fail "16: the tier wrote no five readings"
  else
    (( zmax <= 100 )) || fail "16: the supervisor had $zmax zombies at one reading (wanted at most 100)"
    echo "   | the supervisor's own CPU: $first ticks from 30 to 60 s, $last ticks from 90 to 120 s; at most $zmax of its zombies at a reading"
    (( last - first <= hz )) || fail "16: the supervisor's CPU from 90 to 120 s ($last ticks) exceeds that from 30 to 60 s ($first) by more than 1 CPU s"
  fi
  at_e=""; [ ! -f "$dir/at-e" ] || read -r at_e < "$dir/at-e"
  [ "$at_e" = "0 ended" ] && [ "$rc" = 0 ] || fail "16: processes_end returned '$at_e', the supervisor exited $rc"
fi
if [ "$fails" = 0 ]; then echo "   checks 11 to $( ((deep)) && echo 16 || echo 14 )${only:+ (only $only)} pass"; exit 0; fi
exit 1

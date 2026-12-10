#!/usr/bin/env bash
# Reviewer checks for M5-cpubudget, the reviewer step on the builder's diff (steps 1 to 3 on revision 3 of docs/notes/plan-change-3.md;
# docs/reviews/M5-cpubudget.md, "Diff review, round 1"). Step 0's probes (probes.sh, probes2.sh, tools/rule*.py) are not run here: they read
# the container and the host, not the tree. Usage:
#   tests/fixtures/review/M5-cpubudget/run.sh [--fixed] [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The property (B0, B4 and N11): every process that the tier starts ends before E and by T_0 + L + K, whatever it does
# (a new session, a double fork, a daemon's detach); the total line comes whatever ends the tier; nothing of the tier outlives it.
# Each check runs the branch's scripts/GateSupervisor.java, compiled once and started as scripts/gate-supervise.sh starts it (env -i, the
# same JVM flags), on tools/tier.sh: a tier's bash that sources the branch's scripts/gate-budget.sh and whose step leaves one helper in a
# session of its own. The tier is `deep` (no limit, B9) unless the check is about the limit; then it is the supervisor's own
# `--supervisor-test` (limit 2 s), as the builder's self-test runs it.
#   1. the walk (D1). The supervisor reads /proc/<pid>/stat of each descendant and takes only NoSuchFileException as "exited". A stat
#      opened before its process was reaped by its parent reads ESRCH, an IOException: main throws, the supervisor exits with no total
#      line, and the tier's processes run on. Shapes: (a) a helper that ignores TERM and reaps the short-lived children it forks, after
#      the tier's bash exits with no verdict (`FAILED, no verdict`); (b) a helper whose TERM trap runs a cleanup of 400 short commands,
#      ended by processes_end as run_tier ends it, twice; (c) the churning helper of (a) when the tier hangs past the limit
#      (`FAILED, wall-clock limit`).
#   2. a running zombie leader (D2). The walk drops every descendant whose stat reads Z. A process whose main thread has left
#      (pthread_exit) reads Z while its other threads run: processes_end returns 0 with it running, E is read, and it outlives the total
#      line (tools/leader.py exit). Round 2 adds the same process orphaned when the tier's bash exits with no verdict: it is then the
#      supervisor's child, whose zombies the walk reaps, so it must be signalled, not taken for a zombie to reap.
#   3. guard: the same process with its main thread kept (tools/leader.py keep) is ended before E by processes_end, and, orphaned when
#      the tier's bash exits with no verdict, before the supervisor's total line. So checks 1 and 2 fail over their shapes only.
#   4. a process whose name is not UTF-8 (D3, round 2). The walk reads /proc/<pid>/stat with Files.readString, which decodes UTF-8 and
#      throws MalformedInputException, an IOException, on a name (comm) that is not UTF-8; round 2's walk takes every IOException as
#      "exited" and drops the process: it is never signalled and outlives the supervisor. Shapes: (a) an ordinary program run by a
#      name of 14 ASCII bytes and an e-acute, which the kernel cuts to 15 bytes, ended by processes_end; (b) a process that names
#      itself with a Latin-1 byte, when the tier's bash exits with no verdict; (c) the program of (a) when the tier hangs past the limit.
#      The guards of check 3 show the same exits with a UTF-8 name.
#   5. guard (round 3): a name that imitates the stat's fields. Round 3 reads each stat as bytes, one char per byte, and parses the
#      fields after the last `)`. A process that names itself `m5cb) Z 1 ` reads, from the first `)`, as a zombie whose parent is 1:
#      a walk that parsed from there would neither keep nor reap it. Shapes: (a) processes_end ends it; (b) the tier's bash exits with
#      no verdict. Passes on round 3's supervisor; fails on a copy that parses from the first `)` (the review's power check).
# M5-cpubudget-f1, the reviewer step (docs/reviews/M5-cpubudget-f1.md): the table and the total line come from the rows' records, printed
# by the supervisor at every end (TL1 to TL4 of plan/M5-tasks.md, "M5-cpubudget-f1"). The property: at the limit the table shows each
# finished step as it ended, each started and unfinished step OVER LIMIT with its seconds and CPU so far, each queued step that never
# started `not started`, the probe's readings so far and the total line with the host's load, by T_0 + L + G, whatever state bash is
# in, and no row the tier decided is lost; at a normal end the output is byte for byte what it was.
#   6. the limit, on the branch's own gate.sh code (tools/limit.sh: gate.sh sourced, its run_tier, step, memo_step, bg_begin, bg_end,
#      q_add, q_run and skip, with the gate's step names in tier_gate's order and stand-in commands): finished, memoized and skipped
#      rows, a collected and an uncollected pool step, a pool memo hit, a started step that burns CPU, queued steps; and bash, when
#      the limit comes, in each state of TL4 and more: a foreground step's subshell, a pipeline, `wait`, a RETURN trap, a command
#      substitution of the main shell, q_run's poll, stopped in processes_end; and an unbound variable (no verdict). The 2 s limit
#      of the self-test tier is shorter than the stand-in's setup on a loaded host, so this check runs a copy of the supervisor whose
#      self-test literal reads 15 (the copy differs in that one line, or the check fails); a run whose bash did not reach its state
#      before the limit is run again, three times at most. The unbound mode ends before the limit, so it runs the branch's own
#      supervisor as the `t0` tier (L = 180 s): on the copy, a loaded host's cleanup after bash's exit can cross 15 s (round 3).
#   7. the normal end (TL2): tools/limit.sh's `normal` tier (a clock, CPU and probe readings that are constants), its whole output
#      against expected/normal-main.txt, the same tier's output on main (3f825762) with main's gate.sh, gate-budget.sh and supervisor.
#      (b) (C1-host-probe) the same at a quiet CPU of 847 ms, against expected/normal-main-847.txt, main's output at that value.
#   Checks 6 and 7 read the probe at a fixed 2287 ms. They run in a copy of the files gate.sh reads (copy_root) whose committed
#   quiet CPU of the probe is planted (calib_root), with the probe files' hash, so that gate.sh's own probe_check accepts the line:
#   1906 ms for check 6 and 7 (a), the value their text was written for (factor 1.19, quiet CPU 1.9); 847 for 7 (b) (factor 2.70,
#   quiet CPU 0.8). The root's own committed value, a host's calibration (1906 on OLD, 847 on NEW), is never read by them; a quiet
#   CPU fixed in the code in place of the committed line fails 7 (a) or 7 (b), whatever it is.
#   8. F1 (TL1): the branch's real scripts/gate.sh prelude, in a copy of the files it reads whose probe hash is wrong: the prelude
#      decides the row `probe FAILED` (INIT_FAILURE), and the tier ends with no verdict (the self-test tier's name is not one that
#      gate.sh runs). The decided row must be in the table. Fails on 4ea6a698: the row lives in bash's memory until run_tier.
#      Round 2 adds the other row that the prelude decides, `processes FAILED`: tools/wrap.sh is a bash between the supervisor and
#      gate.sh, so the real processes check fails; (b) the tier then ends with no verdict, (c) `gate.sh t0` ends as run_tier ends it.
#      The row must be in the table once.
#   9. F2 (TL2): the real `gate.sh t0`, in a copy whose quiet CPU is not a number (`1,906`, or an empty field): the probe check
#      fails, run_tier ends the tier, and main prints the table with `probe FAILED` and the total line. The branch's renderer parses
#      the quiet CPU at every end and dies (NumberFormatException): no total line.
#  10. F3 (round 2; TL2, TL3): the repair of F2 guards the parse where the probe readings are printed; the renderer parses the same
#      field again, for a capped set that ended and was not collected before an abnormal end (its factor). A committed quiet CPU of
#      2^63 (9223372036854775808) passes gate.sh's own probe_check (`^[1-9][0-9]*$` and the probe files' hash; run.sh checks that
#      first) and bash's arithmetic, and is no Java long. tools/limit.sh caplimit / capunbound, in a copy with that line: a review
#      set with the review cap waits for the sampler's reading, ends, and bash waits for it as bg_wait does (no row); then the limit
#      comes (L = 15 s, check 6's copy), or bash exits on an unbound variable (the `t0` tier, L = 180 s, as check 6's unbound). The
#      set's row, with a factor, and the total line must come by T_0 + L + G. Fails on b74249ba: NumberFormatException at the capped
#      row's factor, no total line.
# M5-cpubudget-f3, the reviewer step (docs/reviews/M5-cpubudget-f3.md): the supervisor reaps each process it adopts at the first sample
# after its thread group ends, by its pid, never the tier's bash, after the daemon row's last reading of it (decision "M5-cpubudget-f2",
# Z1 to Z4). Checks 11 to 14 (15 and 16 with --deep) are tools/reap.sh's, on the supervisor this run compiled; its header says each:
#  11. Z4 (a) at n = 1,500: no zombie of the supervisor a second after 1,500 orphans, zombies adopted late and a zombie and a process
#      that re-parent twice have ended, while the tier runs; a live parent's zombies and a running zombie leader are kept.
#  12. Z2, Z4 (c): the daemon row holds each daemon's final CPU (three daemons, one whose main thread left first).
#  13. Z4 (d): the JDK's thread that waits for the tier's bash is stopped (ptrace) while the bash exits 37: the bash must stay a zombie
#      for a second, and the supervisor must exit 37. A supervisor that reaps the bash exits 0 there.
#  14. Z4 (e): no verdict and the limit, just after the bash leaves 200 orphans.
#  15. (--deep) Z4 (b): tools/orphans.sh 0 and 1500 with a 40 s stand-in stage, on <repo root>'s own supervisor (not --fixed's copy).
#  16. (--deep) a long tier: 1,800 orphans over 120 s; the supervisor's zombies stay few and its CPU per 30 s flat.
# --fixed: the same checks on tools/fixed.py's copy of the supervisor (a stat is read as bytes, one char per byte, so no name fails
# the read; with round 1's supervisor also: an IOException is "exited", a zombie with a live thread runs; with M5-cpubudget-f1's, the
# quiet CPU read as 0 when it is not a number, at both places it is parsed) and, for checks 8 to 10, tools/fixed-prelude.py's gate.sh
# (the prelude records the row it decides; b74249ba's gate.sh is copied unchanged). They pass there, so they ask for nothing that a
# supervisor cannot do.
#
# --deep (make deep, not under the cap): also the long supervised runs that the gate runs one of: check 1 (b)'s second run and (c),
# check 6's modes pipeline, wait, return, substitution, poll and stopped, and check 10's caplimit. Without it (the gate), every check
# runs with one such form each: 1 (a) and one run of (b), check 6's foreground and unbound, check 10's capunbound.
# Why (M5-T10b, F5's repair, the reviewer's round): every supervisor run reads all of /proc (ProcessHandle.descendants and children)
# 5 times a second, and 50 times in its cleanup, for a wall time that is fixed (K, the 15 s limit): its CPU grows with the number of
# processes in the container's PID namespace, not with the cores. The gate's supervisor keeps every process it adopts until the tier
# ends, so a gate's last stage runs beside about 1,500 zombies: there the whole set read 87.1 and 89.7 CPU s, 43 to 47 alone.
# Cost: the gate's form 17 to 21 CPU s alone (about 35 s of supervised wall), 32 to 37 in gate.sh's own timed stage after 1,500
# adopted orphans (tools/orphans.sh); the whole set (--deep) 27 to 47 alone, 107 beside 2,000 zombies. Checks 11 to 14 add about 9
# CPU s and 9 s of wall (M5-cpubudget-f3); 15 and 16 (--deep only) about 45 CPU s and 4 minutes of wall. The churning helpers run until
# K = 5 s, then KILL (up to one core each meanwhile, less on a busy host); less on a supervisor that does not hold the property.
# Needs /opt/java/openjdk (the pinned JDK 21) and /usr/bin/python3. What it reads is in `reads`.
set -u
mode=gate; deep=0
while :; do
  case "${1:-}" in --fixed) mode=fixed; shift ;; --deep) deep=1; shift ;; *) break ;; esac
done
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
pids=()
finish() { local p; for p in "${pids[@]}"; do kill -KILL "$p" 2> /dev/null; done; rm -rf "$tmp"; }
trap finish EXIT
fails=0
fail() { echo "   FAIL $1"; fails=$((fails + 1)); }
jdk=/opt/java/openjdk/bin
for t in "$jdk/java" "$jdk/javac" /usr/bin/python3 /usr/bin/setsid /usr/bin/timeout; do
  [ -x "$t" ] || { echo "M5-cpubudget review: FAIL $t is missing" >&2; exit 1; }
done

src="$root/scripts/GateSupervisor.java"
[ -f "$src" ] || { echo "M5-cpubudget review: FAIL $src is missing" >&2; exit 1; }
if [ "$mode" = fixed ]; then
  mkdir -p "$tmp/fixed"
  /usr/bin/python3 -I -S "$here/tools/fixed.py" "$src" "$tmp/fixed/GateSupervisor.java" || { echo "M5-cpubudget review: FAIL tools/fixed.py" >&2; exit 1; }
  src="$tmp/fixed/GateSupervisor.java"
  echo "   --fixed: tools/fixed.py's copy of the supervisor"
fi
echo "== 0. the supervisor compiles"
/usr/bin/env -i "$jdk/javac" -J-XX:ActiveProcessorCount=1 -J-XX:+UseSerialGC -J-XX:TieredStopAtLevel=1 --release 21 --enable-preview \
  -Xlint:-preview -d "$tmp/sup" "$src" > "$tmp/javac.txt" 2>&1 \
  || { cat "$tmp/javac.txt"; echo "M5-cpubudget review: FAIL the supervisor does not compile" >&2; exit 1; }

# alive <pid> <start time>: as tools/tier.sh reads it (the start time is field 22 of the stat; a zombie with more than its leader in its
# task directory whose CPU still grows runs).
alive() {
  local s f n=0 t c
  { read -r s < "/proc/$1/stat"; } 2> /dev/null || return 1
  read -r -a f <<< "${s##*) }"
  [[ "${f[19]}" == "$2" ]] || return 1
  [[ "${f[0]}" == Z ]] || return 0
  for t in /proc/"$1"/task/*; do [[ -e "$t" ]] && n=$((n + 1)); done
  (( n > 1 )) || return 1
  # a zombie leader with another task listed runs when the group's CPU (fields 14 and 15) still grows: a group that a signal ended
  # lists its last thread for a moment while it exits, and its CPU stops at once
  c=$(( f[11] + f[12] ))
  /usr/bin/sleep 0.3
  { read -r s < "/proc/$1/stat"; } 2> /dev/null || return 1
  read -r -a f <<< "${s##*) }"
  (( f[11] + f[12] > c ))
}
# supervise <tier> <shape> <mode>: one supervised tier (tools/tier.sh says the shapes and modes). Sets out (what the supervisor printed),
# rc (its exit code), dir (what the tier wrote back) and helper/start (the helper's pid and start time).
supervise() {
  local c b=""
  c="$(mktemp -d "$tmp/control.XXXX")"; dir="$(mktemp -d "$tmp/out.XXXX")"
  printf 'export M5CB_ROOT=%q M5CB_OUT=%q M5CB_SHAPE=%q M5CB_MODE=%q\n' "$root" "$dir" "$2" "$3" > "$c/environment"
  out="$(/usr/bin/timeout -s KILL 90 /usr/bin/env -i PATH=/usr/bin:/bin LC_ALL=C "$jdk/java" --enable-preview --enable-native-access=ALL-UNNAMED \
    -XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC -cp "$tmp/sup" GateSupervisor "$c" "$here/tools/tier.sh" "$1" 2>&1)"; rc=$?
  helper=""; start=""
  [ ! -f "$dir/helper" ] || read -r helper start < "$dir/helper"
  [ ! -f "$dir/bash.pid" ] || read -r b < "$dir/bash.pid"
  [ -z "$b" ] || pids+=("$b")
  [ -z "$helper" ] || pids+=("$helper")
  grep -E '^total|Exception|^[[:space:]]+at GateSupervisor' <<< "$out" | head -4 | sed 's/^/   | /'
}
# after <label>: what must hold of every run: the supervisor did not die of an exception, and the helper does not outlive it.
after() {
  ! grep -q '^Exception in thread' <<< "$out" || fail "$1: the supervisor died: $(grep -m1 '^Exception in thread' <<< "$out")"
  if [ -z "$helper" ]; then fail "$1: the tier wrote no helper pid"
  elif alive "$helper" "$start"; then fail "$1: the tier's helper (pid $helper) still runs after the supervisor exited"; kill -KILL "$helper" 2> /dev/null
  fi
  [ ! -f "$dir/bash.pid" ] || { local b; read -r b < "$dir/bash.pid"; kill -KILL "$b" 2> /dev/null; }
}
# verdict <label> <line>: the tier's bash gave no verdict, so the supervisor printed <line> and exited non-zero.
verdict() {
  if ! grep -q "^total FAILED, $2 " <<< "$out"; then fail "$1: no supervisor line 'total FAILED, $2' (exit $rc)"
  elif [ "$rc" = 0 ]; then fail "$1: the supervisor printed 'FAILED, $2' and exited 0"; fi
}
# ended <label>: processes_end returned 0 and the helper no longer ran at E; the tier's verdict came, and the supervisor exited 0.
ended() {
  local e=""
  [ ! -f "$dir/at-e" ] || read -r e < "$dir/at-e"
  if [ -z "$e" ]; then fail "$1: the tier's bash never came back from processes_end to read E"
  elif [ "$e" != "0 ended" ]; then fail "$1: at E, processes_end returned and the helper: '$e' (wanted '0 ended')"; fi
  [ "$rc" = 0 ] || fail "$1: the supervisor exited $rc after the tier's verdict"
}

echo "== 1. the walk (D1): a descendant reaped while the supervisor reads its stat"
echo "   (a) a helper that ignores TERM and reaps the children it forks; the tier's bash exits with no verdict"
supervise deep churn exit; verdict "walk (a)" "no verdict"; after "walk (a)"
for n in 1 2; do
  (( n == 1 || deep )) || { echo "   (b) run 2 of 2 and (c): with --deep"; break; }
  echo "   (b) a helper whose TERM trap runs 400 short commands; processes_end ends it (run $n of 2)"
  supervise deep cleanup end; ended "walk (b) run $n"; after "walk (b) run $n"
done
if (( deep )); then
  echo "   (c) the helper of (a); the tier hangs past the limit"
  supervise --supervisor-test churn hang; verdict "walk (c)" "wall-clock limit"; after "walk (c)"
fi

echo "== 2. a running zombie leader (D2): the process's main thread has left, its second thread burns CPU"
supervise deep leader end; ended "zombie leader"; after "zombie leader"
echo "   orphaned when the tier's bash exits with no verdict (round 2: the walk must signal it, not try to reap it)"
supervise deep leader exit; verdict "zombie leader, no verdict" "no verdict"; after "zombie leader, no verdict"

echo "== 3. guard: the same process with its main thread kept"
supervise deep plain end; ended "guard, processes_end"; after "guard, processes_end"
supervise deep plain exit; verdict "guard, no verdict" "no verdict"; after "guard, no verdict"

echo "== 4. a process whose name is not UTF-8 (D3, round 2): the walk must not drop a process by its name"
echo "   (a) sleep run by a name of 14 ASCII bytes and an e-acute, cut by the kernel to 15 bytes; processes_end ends it"
supervise deep cutname end; ended "name (a)"; after "name (a)"
echo "   (b) a process that names itself with a Latin-1 byte; the tier's bash exits with no verdict"
supervise deep selfname exit; verdict "name (b)" "no verdict"; after "name (b)"
echo "   (c) the process of (a); the tier hangs past the limit"
supervise --supervisor-test cutname hang; verdict "name (c)" "wall-clock limit"; after "name (c)"

echo "== 5. guard (round 3): a name that imitates the stat's fields; the walk must read them after the last ')'"
echo "   (a) a process named 'm5cb) Z 1 '; processes_end ends it"
supervise deep parenname end; ended "paren name (a)"; after "paren name (a)"
echo "   (b) the same process; the tier's bash exits with no verdict"
supervise deep parenname exit; verdict "paren name (b)" "no verdict"; after "paren name (b)"

# ---- M5-cpubudget-f1 ----------------------------------------------------------------------------------------------------------------
L6=15; G=15
# tier_run <classes> <root> <tier> <mode>: one supervised run of tools/limit.sh on <root>'s scripts/gate.sh, its output stamped line by
# line as it comes. Sets out (the output), rc, dir (what the tier wrote back), at (the epoch seconds of the total line) and t0 (the
# tier's T_0, its SPAN_CLOCK).
tier_run() {
  local c line
  c="$(mktemp -d "$tmp/control.XXXX")"; dir="$(mktemp -d "$tmp/out.XXXX")"
  printf 'export M5CB_ROOT=%q M5CB_OUT=%q M5CB_MODE=%q M5CB_PROBE_MS=2287 M5CB_LATE=%q\n' "$2" "$dir" "$4" "$((L6 - 4))" > "$c/environment"
  /usr/bin/timeout -s KILL 120 /usr/bin/env -i PATH=/usr/bin:/bin LC_ALL=C "$jdk/java" --enable-preview --enable-native-access=ALL-UNNAMED \
    -XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC -cp "$1" GateSupervisor "$c" "$here/tools/limit.sh" "$3" 2>&1 \
    | while IFS= read -r line; do printf '%s %s\n' "${EPOCHREALTIME/,/.}" "$line"; done > "$dir/stamped"
  rc="${PIPESTATUS[0]}"
  out="$(/usr/bin/cut -d' ' -f2- "$dir/stamped")"
  at="$(/usr/bin/awk '$2 == "total" { a = $1 } END { print a }' "$dir/stamped")"
  t0=""; [ ! -f "$dir/t0" ] || read -r t0 < "$dir/t0"
}
# sup_of <mode>: the supervisor, its tier and the tier's limit for a run of <mode>. A mode where the limit must come runs check 6's copy
# (L = 15 s). A mode where bash exits with no verdict before the limit (unbound, capunbound) runs the branch's own supervisor as the
# `t0` tier (L = 180 s; tools/limit.sh does not read the tier's name): at a load of 40 the cleanup after the exit crossed the copy's
# 15 s and the supervisor then reports the limit, as main's did (round 3, the builder's first gate). That end is not these modes'.
sup_of() {
  case "$1" in
    unbound|capunbound) sup="$tmp/sup"; tier=t0; lim=180 ;;
    *) sup="$tmp/supl"; tier=--supervisor-test; lim="$L6" ;;
  esac
}
# row_of <name>: the columns after the name of each row of the table that is the step's (a row is the name, then spaces)
row_of() {
  /usr/bin/awk -v n="$1" '/^(Q sources|probe readings|total )/ { f = 0 }
    f && substr($0, 1, length(n)) == n && substr($0, length(n) + 1, 1) == " " { r = substr($0, length(n) + 1); sub(/^ +/, "", r); print r }
    /^tier .*: step +result/ { f = 1 }' <<< "$out"
}
# expect <label> <name> <ERE>: the table has exactly one row of the step, and its columns after the name match
expect() {
  local r n; r="$(row_of "$2")"; n="$(grep -c . <<< "$r")"
  if [ "$n" != 1 ]; then fail "$1: '$2' has $n rows in the table (wanted 1)$( [ -z "$r" ] || printf ': %s' "$(tr '\n' '|' <<< "$r")")"
  elif ! grep -qE "^($3)\$" <<< "$r"; then fail "$1: '$2' reads '$r'"; fi
}
num='[0-9]+\.[0-9]'; cpu1='(0\.[1-9]|[1-9][0-9]*\.[0-9])'
ok_row="ok +$num +$num +$num"; memo_row='ok \(memoized\) +0\.0 +- +-'; queued='not started +- +- +-'
# shell_errors: bash's and Java's diagnostics in the output (a job's `Terminated` notice is not one)
shell_errors() { grep -E 'syntax error|unexpected EOF|unexpected token|trap: |command not found|bad substitution|ambiguous redirect|unbound variable|No such file|Exception|^[[:space:]]+at [A-Za-z]' <<< "$out"; }

# copy_root <dir> [own]: the files that gate.sh's supervised prelude and run_tier read, into <dir>/scripts (tools/fixed-prelude.py's gate.sh
# with --fixed, unless `own`). Checks 6 to 10 then plant one line of <dir>/scripts/gate-costs.tsv.
copy_root() {
  mkdir -p "$1/scripts/probe"
  local f; for f in gate.sh gate-budget.sh gradle-env.sh memo.sh review-reads.sh review-loaded.sh gate-costs.tsv gate-probe.sh probe/Probe.java probe/Probe.lean; do
    /usr/bin/cp "$root/scripts/$f" "$1/scripts/$f" || return 1
  done
  [ "$mode" != fixed ] || [ "${2:-}" = own ] || /usr/bin/python3 -I -S "$here/tools/fixed-prelude.py" "$root/scripts/gate.sh" "$1/scripts/gate.sh"
}
# plant <dir> <field>: the quiet CPU line's second field (the probe's quiet CPU) and third (its files' hash), tab-separated
plant() {
  local f="$1/scripts/gate-costs.tsv"
  [ "$(grep -c $'^probe quiet cpu\t' "$f")" = 1 ] || return 1
  /usr/bin/sed -i "s/^probe quiet cpu\t.*/probe quiet cpu\t$2/" "$f"
}
# calib_root <dir> <ms>: the root's own files (copy_root <dir> own) with the committed quiet CPU of the probe planted at <ms>, and the
# probe files' hash as gate.sh's probe_program prints it in the copy; then gate.sh's own probe_check must accept the line (what it
# printed is in <dir>.check). Checks 6 and 7 run tools/limit.sh there (gate.sh's `cd` makes the copy the tier's directory, so every
# read of scripts/gate-costs.tsv, the META line's and probe_quiet_line's, is the copy's).
calib_root() {
  local h
  copy_root "$1" own || return 1
  h="$(cd "$1" && /usr/bin/env -i PATH=/usr/bin:/bin LC_ALL=C /usr/bin/bash --noprofile --norc scripts/gate-probe.sh --hash)" || return 1
  plant "$1" "$2"$'\t'"$h" || return 1
  (cd "$1" && /usr/bin/env -i PATH=/usr/bin:/bin /usr/bin/bash --noprofile --norc -c \
    'set --; . scripts/gate.sh; GATE_COSTS_FILE=scripts/gate-costs.tsv; probe_check') > "$1.check" 2>&1
}

echo "== 6. the table at the limit (M5-cpubudget-f1): the gate's own step code, bash caught in each state; L = $L6 s (a copy), G = $G s"
echo "   (checks 6 and 7 (a): a copy whose quiet CPU of the probe is planted at 1906 ms; the root commits $(grep $'^probe quiet cpu\t' "$root/scripts/gate-costs.tsv" | cut -f2) ms)"
r6="$tmp/root1906"
calib_root "$r6" 1906 || { fail "6, 7 (a): no copy with the quiet CPU 1906 planted that gate.sh's probe_check accepts: $(tr '\n' '|' < "$r6.check" 2> /dev/null)"; r6=""; }
mkdir -p "$tmp/long"
/usr/bin/sed 's/case "--supervisor-test" -> 2;/case "--supervisor-test" -> '"$L6"';/' "$src" > "$tmp/long/GateSupervisor.java"
if [ "$(/usr/bin/diff "$src" "$tmp/long/GateSupervisor.java" | grep -c '^[<>]')" != 2 ]; then
  fail "6: the supervisor's self-test limit is not the one literal '2' that this check raises: the check cannot run"
elif ! /usr/bin/env -i "$jdk/javac" -J-XX:ActiveProcessorCount=1 -J-XX:+UseSerialGC -J-XX:TieredStopAtLevel=1 --release 21 --enable-preview \
    -Xlint:-preview -d "$tmp/supl" "$tmp/long/GateSupervisor.java" > "$tmp/javac-long.txt" 2>&1; then
  cat "$tmp/javac-long.txt"; fail "6: the copy of the supervisor does not compile"
elif [ -z "$r6" ]; then :     # failed above
else
  modes6=(foreground unbound); (( deep )) && modes6=(foreground pipeline wait return substitution poll stopped unbound)
  (( deep )) || echo "   (modes pipeline, wait, return, substitution, poll and stopped: with --deep)"
  for tmode in "${modes6[@]}"; do
    sup_of "$tmode"; reached=""
    for attempt in 1 2 3; do
      tier_run "$sup" "$r6" "$tier" "$tmode"
      reached=""; [ ! -f "$dir/reached" ] || read -r _ reached < "$dir/reached"
      if [ -n "$reached" ] && [ -n "$t0" ] && /usr/bin/awk -v r="$reached" -v t="$t0" -v l="$lim" 'BEGIN { exit !(r - t < l - 0.5) }'; then break; fi
      echo "   ($tmode: bash did not reach its state before the limit, run $attempt of 3; load $(cut -d' ' -f1 /proc/loadavg))"; reached=""
    done
    lab="6 ($tmode)"
    if [ -z "$reached" ]; then fail "$lab: in three runs, bash did not reach its state before the limit (the host's load: $(cut -d' ' -f1-3 /proc/loadavg))"; continue; fi
    grep -E '^total ' <<< "$out" | sed "s/^/   | $tmode: /"
    [ "$rc" != 0 ] || fail "$lab: the supervisor exited 0"
    if [ "$tmode" = unbound ]; then
      grep -qE "^total FAILED, no verdict wall=$num limit=$lim C=($num|unavailable) f=1\.19 judged=($num|unavailable) Q=([0-9]+/[0-9]+|unavailable) S=($num|unavailable) tier=$tier host-load=[0-9]+\.[0-9]+\$" <<< "$out" \
        || fail "$lab: no total line 'FAILED, no verdict' with the host's load: $(grep '^total' <<< "$out")"
      [ "$(shell_errors | grep -c .)" = 1 ] && shell_errors | grep -q 'm5cb_unset_variable: unbound variable' \
        || fail "$lab: shell errors other than the planted unbound variable: $(shell_errors | tr '\n' '|')"
      started="unfinished"
    else
      grep -qE "^total FAILED, wall-clock limit wall=$num limit=$L6 C=($num|unavailable) f=1\.19 judged=($num|unavailable) Q=([0-9]+/[0-9]+|unavailable) S=($num|unavailable) tier=--supervisor-test host-load=[0-9]+\.[0-9]+\$" <<< "$out" \
        || fail "$lab: no total line 'FAILED, wall-clock limit' with the host's load: $(grep '^total' <<< "$out")"
      [ -z "$(shell_errors)" ] || fail "$lab: shell errors in the output: $(shell_errors | tr '\n' '|')"
      started="OVER LIMIT"
    fi
    /usr/bin/awk -v a="$at" -v t="$t0" -v b="$((lim + G))" 'BEGIN { exit !(a != "" && a - t <= b) }' \
      || fail "$lab: the total line came $(/usr/bin/awk -v a="$at" -v t="$t0" 'BEGIN { print a - t }') s after T_0, later than L + G = $((lim + G)) s"
    for s in "install the achates command" "achates fixtures lint" "achates fixtures build" "achates fixtures list" \
        "no forbidden keyword in AchatesExec" "lake build AchatesExec AchatesProof conformance" "coverage rule (achates coverage)"; do
      expect "$lab" "$s" "$ok_row"
    done
    expect "$lab" "mutation runner self-test" "$memo_row"
    expect "$lab" "licenses of the public fixtures (achates licenses check)" "$memo_row"
    if [ "$tmode" = foreground ]; then expect "$lab" "make check-promise" "$started +$num +$num +$num"
    else expect "$lab" "make check-promise" "$ok_row"; expect "$lab" "mutation analysis" 'skipped \(M5\) +- +- +-'; fi
    expect "$lab" "gradle build" "$started +$num +$num +$cpu1"
    if [ "$tmode" = poll ]; then
      for q in build:"build of generated code" golden:"golden IR and Lean of the fixtures"; do
        if [ -f "$dir/ran-${q%%:*}" ]; then expect "$lab" "${q#*:}" "ok +$num +$num +$num|$started +$num +$num +($num|-)"
        else expect "$lab" "${q#*:}" "$queued|$started +$num +$num +($num|-)"; fi
      done
      expect "$lab" "diff --profile quick, fixtures + generated" "$queued"
    elif [ "$tmode" != foreground ]; then
      expect "$lab" "build of generated code" "$queued"; expect "$lab" "golden IR and Lean of the fixtures" "$queued"
    fi
    grep -qE '^probe readings \(quiet CPU 1\.9\): at s, took s, CPU s, factor$' <<< "$out" \
      && grep -qE "^  at +$num  took +$num  cpu +2\.2  factor 1\.19\$" <<< "$out" || fail "$lab: the probe's reading is not in the table"
    # the rows that bash decided, in the order it decided them
    order="$(/usr/bin/awk '/^tier .*: step +result/ { f = 1; next } /^(Q sources|probe readings|total )/ { f = 0 } f' <<< "$out" \
      | grep -E '^(install the|achates fixtures|no forbidden|mutation runner)' | /usr/bin/awk '{ print $1 }' | tr '\n' ' ')"
    [ "$order" = "install achates achates achates no mutation " ] || fail "$lab: the decided rows are not in the order bash decided them: $order"
  done
fi

echo "== 7. the normal end (TL2): the whole output of a tier with constant readings, against main's at the planted quiet CPU"
# A `Terminated` line is bash's notice that the probe's sampler, which bg_cleanup ends, saw its sleep end by TERM first: a race in
# main's code as in the branch's, not a byte of the table. It is left out of the comparison.
r7b="$tmp/root847"
calib_root "$r7b" 847 || { fail "7 (b): no copy with the quiet CPU 847 planted that gate.sh's probe_check accepts: $(tr '\n' '|' < "$r7b.check" 2> /dev/null)"; r7b=""; }
for part in a b; do
  if [ "$part" = a ]; then r7="$r6" q7=1906 e7=normal-main.txt; else r7="$r7b" q7=847 e7=normal-main-847.txt; fi
  [ -n "$r7" ] || continue     # its copy failed above
  echo "   ($part) quiet CPU $q7 ms, against expected/$e7"
  tier_run "$tmp/sup" "$r7" deep normal
  if [ "$rc" != 0 ]; then fail "7 ($part): the tier did not pass (exit $rc): $(grep '^total' <<< "$out")"
  elif ! /usr/bin/cmp -s <(grep -vx 'Terminated' <<< "$out") "$here/expected/$e7"; then
    fail "7 ($part): the output differs from main's at the quiet CPU $q7 ($e7):"; /usr/bin/diff "$here/expected/$e7" <(grep -vx 'Terminated' <<< "$out") | head -20 | sed 's/^/   /'
  fi
done

# real_run <classes> <dir> <tier>: the supervisor on <dir>/scripts/gate.sh, as scripts/gate-supervise.sh starts it (an empty environment)
real_run() {
  local c; c="$(mktemp -d "$tmp/control.XXXX")"; : > "$c/environment"
  out="$(cd "$2" && /usr/bin/timeout -s KILL 120 /usr/bin/env -i PATH=/usr/bin:/bin LC_ALL=C "$jdk/java" --enable-preview \
    --enable-native-access=ALL-UNNAMED -XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC -cp "$1" GateSupervisor "$c" "$2/scripts/gate.sh" "$3" 2>&1)"; rc=$?
}
echo "== 8. F1 (TL1): a row the prelude decided (probe FAILED), then the tier ends with no verdict"
r8="$tmp/root8"; quiet_line="$(grep $'^probe quiet cpu\t' "$root/scripts/gate-costs.tsv" | cut -f2)"
quiet_hash="$(grep $'^probe quiet cpu\t' "$root/scripts/gate-costs.tsv" | cut -f3)"
if ! copy_root "$r8" || ! plant "$r8" "$quiet_line"$'\t0000000000000000'; then fail "8: cannot copy the prelude's files and plant the probe's hash"
else
  for attempt in 1 2 3; do
    real_run "$tmp/sup" "$r8" --supervisor-test
    grep -q '^total FAILED, wall-clock limit' <<< "$out" || break     # the limit came in the prelude: the run says nothing; again
    echo "   (the limit came before the prelude ended, run $attempt of 3; load $(cut -d' ' -f1 /proc/loadavg))"
  done
  grep -E '^total |^probe|^processes' <<< "$out" | sed 's/^/   | /'
  if ! grep -q '^total FAILED, no verdict ' <<< "$out"; then fail "8: no total line 'FAILED, no verdict' (the prelude did not end in three runs?)"
  elif [ -n "$(row_of processes)" ]; then expect "8" "processes" 'FAILED +- +- +-'     # the processes check failed first, on a busy host
  else expect "8" "probe" 'FAILED +- +- +-'; fi
  [ -z "$(shell_errors)" ] || fail "8: errors in the output: $(shell_errors | tr '\n' '|')"
fi
# wrap_run <classes> <dir> <tier>: as real_run, but the supervisor starts tools/wrap.sh, which runs <dir>/scripts/gate.sh as its child
wrap_run() {
  local c; c="$(mktemp -d "$tmp/control.XXXX")"; printf 'export M5CB_GATE=%q\n' "$2/scripts/gate.sh" > "$c/environment"
  out="$(cd "$2" && /usr/bin/timeout -s KILL 120 /usr/bin/env -i PATH=/usr/bin:/bin LC_ALL=C "$jdk/java" --enable-preview \
    --enable-native-access=ALL-UNNAMED -XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC -cp "$1" GateSupervisor "$c" "$here/tools/wrap.sh" "$3" 2>&1)"; rc=$?
}
r8b="$tmp/root8b"
if ! copy_root "$r8b"; then fail "8 (b, c): cannot copy the prelude's files"
else
  echo "   (b) the processes check fails (a bash between the supervisor and gate.sh); the tier ends with no verdict"
  # The failing check alone waits 1 s, so the self-test's 2 s limit comes first on a loaded host (2 runs of 3 at load 44): (b) runs
  # on check 6's copy (limit 15 s) when there is one. The limit is not what (b) is about.
  sup8="$tmp/sup"; [ ! -d "$tmp/supl" ] || sup8="$tmp/supl"
  for attempt in 1 2 3; do
    wrap_run "$sup8" "$r8b" --supervisor-test
    grep -q '^total FAILED, wall-clock limit' <<< "$out" || break
    echo "   (the limit came before the prelude ended, run $attempt of 3; load $(cut -d' ' -f1 /proc/loadavg))"
  done
  grep -E '^total |^probe|^processes' <<< "$out" | sed 's/^/   | /'
  if ! grep -q '^total FAILED, no verdict ' <<< "$out"; then fail "8 (b): no total line 'FAILED, no verdict' (exit $rc)"
  else expect "8 (b)" "processes" 'FAILED +- +- +-'; fi
  [ -z "$(row_of probe)" ] || fail "8 (b): a probe row after a failed processes check: $(row_of probe)"
  [ -z "$(shell_errors)" ] || fail "8 (b): errors in the output: $(shell_errors | tr '\n' '|')"
  echo "   (c) the same, with gate.sh t0: run_tier ends the tier"
  wrap_run "$tmp/sup" "$r8b" t0
  grep -E '^total |^probe|^processes' <<< "$out" | sed 's/^/   | /'
  grep -qE '^total FAILED wall=[0-9]+\.[0-9] budget=60 limit=180\.0 ' <<< "$out" || fail "8 (c): no total line 'total FAILED' (exit $rc)"
  expect "8 (c)" "processes" 'FAILED +- +- +-'
  [ -z "$(shell_errors)" ] || fail "8 (c): errors in the output: $(shell_errors | tr '\n' '|')"
  [ "$rc" != 0 ] || fail "8 (c): the supervisor exited 0"
fi

echo "== 9. F2 (TL2): the real gate.sh t0, whose committed quiet CPU of the probe is not a number"
# `1,906`; and an empty field, where `read` (IFS a tab, which is white space) takes the hash for the quiet CPU
for planted in "1,906"$'\t'"$quiet_hash" $'\t'"$quiet_hash"; do
  r9="$(mktemp -d "$tmp/root9.XXXX")"
  if ! copy_root "$r9" || ! plant "$r9" "$planted"; then fail "9: cannot copy the files and plant the line"; continue; fi
  label="9 (quiet CPU line '$(printf '%q' "$planted")')"
  real_run "$tmp/sup" "$r9" t0
  grep -E '^total |^probe|Exception' <<< "$out" | head -3 | sed 's/^/   | /'
  grep -qE '^total FAILED wall=[0-9]+\.[0-9] budget=60 limit=180\.0 ' <<< "$out" || fail "$label: no total line 'total FAILED' (exit $rc)"
  expect "$label" "probe" 'FAILED +- +- +-'
  [ -z "$(shell_errors)" ] || fail "$label: errors in the output: $(shell_errors | head -2 | tr '\n' '|')"
  [ "$rc" != 0 ] || fail "$label: the supervisor exited 0"
done

echo "== 10. F3 (round 2): a capped set that ended uncollected, at an abnormal end; the committed quiet CPU 2^63, which probe_check accepts"
r10="$tmp/root10"
if ! copy_root "$r10" || ! plant "$r10" "9223372036854775808"$'\t'"$quiet_hash"; then fail "10: cannot copy the files and plant the line"
elif ! (cd "$r10" && /usr/bin/env -i PATH=/usr/bin:/bin /usr/bin/bash --noprofile --norc -c \
    'set --; . scripts/gate.sh; GATE_COSTS_FILE=scripts/gate-costs.tsv; probe_check' > "$tmp/check10.txt" 2>&1); then
  fail "10: gate.sh's own probe_check rejects the planted line, so the check shows nothing: $(tr '\n' '|' < "$tmp/check10.txt")"
elif [ ! -d "$tmp/supl" ]; then fail "10: check 6's copy of the supervisor (limit 15 s) is missing"
else
  echo "   gate.sh's probe_check accepts 'probe quiet cpu<TAB>9223372036854775808<TAB>$quiet_hash'"
  modes10=(capunbound); (( deep )) && modes10=(caplimit capunbound)
  (( deep )) || echo "   (mode caplimit: with --deep)"
  for tmode in "${modes10[@]}"; do
    sup_of "$tmode"; reached=""
    for attempt in 1 2 3; do
      tier_run "$sup" "$r10" "$tier" "$tmode"
      reached=""; [ ! -f "$dir/reached" ] || read -r _ reached < "$dir/reached"
      if [ -n "$reached" ] && [ -n "$t0" ] && /usr/bin/awk -v r="$reached" -v t="$t0" -v l="$lim" 'BEGIN { exit !(r - t < l - 0.5) }'; then break; fi
      echo "   ($tmode: bash did not reach its state before the limit, run $attempt of 3; load $(cut -d' ' -f1 /proc/loadavg))"; reached=""
    done
    lab="10 ($tmode)"
    if [ -z "$reached" ]; then fail "$lab: in three runs, bash did not reach its state before the limit (the host's load: $(cut -d' ' -f1-3 /proc/loadavg))"; continue; fi
    grep -E '^total |^Exception|^review fixtures' <<< "$out" | sed "s/^/   | $tmode: /"
    [ "$rc" != 0 ] || fail "$lab: the supervisor exited 0"
    if [ "$tmode" = capunbound ]; then end="no verdict"; else end="wall-clock limit"; fi
    grep -qE "^total FAILED, $end wall=$num limit=$lim C=($num|unavailable) f=[0-9]+\.[0-9]{2} judged=($num|unavailable) Q=([0-9]+/[0-9]+|unavailable) S=($num|unavailable) tier=$tier host-load=[0-9]+\.[0-9]+\$" <<< "$out" \
      || fail "$lab: no total line 'FAILED, $end' with the host's load (exit $rc)"
    /usr/bin/awk -v a="$at" -v t="$t0" -v b="$((lim + G))" 'BEGIN { exit !(a != "" && a - t <= b) }' \
      || fail "$lab: no total line by T_0 + L + G = $((lim + G)) s"
    expect "$lab" "review fixtures: M5-T2a" "ok +$num +$num +$num +[0-9]+\.[0-9]{2} +$num +-"
    if [ "$tmode" = capunbound ]; then
      [ "$(shell_errors | grep -c .)" = 1 ] && shell_errors | grep -q 'm5cb_unset_variable: unbound variable' \
        || fail "$lab: errors other than the planted unbound variable: $(shell_errors | head -2 | tr '\n' '|')"
    else [ -z "$(shell_errors)" ] || fail "$lab: errors in the output: $(shell_errors | head -2 | tr '\n' '|')"; fi
  done
fi

# ---- M5-cpubudget-f3 ----------------------------------------------------------------------------------------------------------------
echo "== 11 to $( ((deep)) && echo 16 || echo 14 ) (M5-cpubudget-f3): the supervisor reaps what it adopts at the sample after it ends (tools/reap.sh)"
reap_args=("$root" "$tmp/sup"); (( !deep )) || reap_args=(--deep "${reap_args[@]}")
/usr/bin/bash "$here/tools/reap.sh" "${reap_args[@]}" || fail "11 to 16: tools/reap.sh failed (its lines above)"

if [ "$fails" = 0 ]; then echo "M5-cpubudget review: all checks pass"; else echo "M5-cpubudget review: $fails check(s) FAILED"; exit 1; fi

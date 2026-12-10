#!/usr/bin/bash
# A helper of run.sh (not a fixture): the tier's bash, which the supervisor under test starts as it starts scripts/gate.sh
# (`tier.sh --supervised <control> <tier>`, after sourcing the environment file run.sh wrote into <control>). It sources the
# branch's scripts/gate-budget.sh, so that the end of the tier's processes is gate.sh's own (processes_end), and nothing of
# gate.sh's prelude runs. From the environment file:
#   M5CB_ROOT   the repository root; M5CB_OUT the directory for what run.sh reads back
#   M5CB_SHAPE  what the tier's step leaves running, in a session of its own (setsid), as a step's helper or daemon would:
#                 churn    ignores TERM and forks short-lived children, which it reaps itself
#                 cleanup  on TERM runs a cleanup of 400 short commands, then exits (a helper with a TERM trap)
#                 leader   a process whose main thread has exited while its second thread burns CPU (tools/leader.py exit)
#                 plain    the same process with its main thread kept (tools/leader.py keep): the guard
#                 cutname  an ordinary program (sleep, which TERM ends) run by a name of 14 ASCII bytes and an `é`: the kernel keeps 15
#                          bytes of it as the process's name (comm), so the name in /proc/<pid>/stat ends in half a character
#                 selfname a process that names itself `m5cb-` and a Latin-1 `é` (one byte, 0xE9) through /proc/self/comm, then sleeps
#                 parenname a process that names itself `m5cb) Z 1 ` through /proc/self/comm, then sleeps: its stat read from the
#                          first `)` says a zombie whose parent is 1, read from the last `)` (the kernel's own) it says S (round 3's guard)
#   M5CB_MODE   how the tier ends:
#                 exit     its bash exits 0 with no verdict (B4: the supervisor prints `FAILED, no verdict`)
#                 hang     its bash sleeps past the supervisor's limit (B4: `FAILED, wall-clock limit`)
#                 end      as run_tier does: processes_end (B0, end step 3), then E; it writes to at-e whether processes_end
#                          returned 0 and whether the helper still ran at E, then its verdict
set -u
control="$2"
. "$M5CB_ROOT/scripts/gate-budget.sh"
CONTROL="$control"
here="$M5CB_ROOT/tests/fixtures/review/M5-cpubudget/tools"
# alive <pid> <start time>: the process exists, is the one that was started (field 22 of its stat), and has a thread that has not
# ended: a zombie whose task directory lists more than its leader, and whose CPU still grows, runs (tools/leader.py exit).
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
printf '%s\n' "$$" > "$M5CB_OUT/bash.pid"
case "$M5CB_SHAPE" in
  churn)   /usr/bin/setsid /usr/bin/bash --noprofile --norc -c \
             'trap "" TERM; printf "%s\n" "$$" > "$1"; while :; do /usr/bin/true; done' helper "$M5CB_OUT/helper.pid" ;;
  cleanup) /usr/bin/setsid /usr/bin/bash --noprofile --norc -c \
             'trap "for ((i = 0; i < 400; i++)); do /usr/bin/true; done; exit 0" TERM; printf "%s\n" "$$" > "$1"; while :; do /usr/bin/sleep 1; done' \
             helper "$M5CB_OUT/helper.pid" ;;
  leader)  /usr/bin/setsid /usr/bin/python3 -I -S "$here/leader.py" "$M5CB_OUT/helper.pid" exit ;;
  plain)   /usr/bin/setsid /usr/bin/python3 -I -S "$here/leader.py" "$M5CB_OUT/helper.pid" keep ;;
  cutname) /usr/bin/ln -s /usr/bin/sleep "$M5CB_OUT/m5cb-tier-step"$'\xc3\xa9'
           /usr/bin/setsid /usr/bin/bash --noprofile --norc -c 'printf "%s\n" "$$" > "$1"; exec "$2" 600' \
             helper "$M5CB_OUT/helper.pid" "$M5CB_OUT/m5cb-tier-step"$'\xc3\xa9' ;;
  selfname) /usr/bin/setsid /usr/bin/python3 -I -S -c 'import os, sys, time
open("/proc/self/comm", "wb").write(b"m5cb-\xe9")
open(sys.argv[1], "w").write("%d\n" % os.getpid())
time.sleep(600)' "$M5CB_OUT/helper.pid" ;;
  parenname) /usr/bin/setsid /usr/bin/python3 -I -S -c 'import os, sys, time
open("/proc/self/comm", "wb").write(b"m5cb) Z 1 ")
open(sys.argv[1], "w").write("%d\n" % os.getpid())
time.sleep(600)' "$M5CB_OUT/helper.pid" ;;
esac > /dev/null 2>&1 &
helper=""
for ((i = 0; i < 500; i++)); do
  if [[ -s "$M5CB_OUT/helper.pid" ]] && read -r helper < "$M5CB_OUT/helper.pid" && [[ -n "$helper" ]]; then break; fi
  /usr/bin/sleep 0.01
done
read -r s < "/proc/$helper/stat"; read -r -a f <<< "${s##*) }"; start="${f[19]}"
printf '%s %s\n' "$helper" "$start" > "$M5CB_OUT/helper"
if [[ "$M5CB_SHAPE" == leader ]]; then   # wait until its main thread has left: /proc then shows the process as Z
  for ((i = 0; i < 500; i++)); do read -r s < "/proc/$helper/stat"; [[ "${s##*) }" == Z* ]] && break; /usr/bin/sleep 0.01; done
fi
if [[ "$M5CB_SHAPE" == cutname ]]; then  # wait until the exec has given the process its cut name
  for ((i = 0; i < 500; i++)); do read -r s < "/proc/$helper/stat"; [[ "$s" == *"(m5cb-tier-step"$'\xc3'")"* ]] && break; /usr/bin/sleep 0.01; done
fi
/usr/bin/sleep 0.2
case "$M5CB_MODE" in
  exit) exit 0 ;;
  hang) /usr/bin/sleep 60; exit 0 ;;
  end)
    processes_end; rc=$?
    if alive "$helper" "$start"; then state=running; else state=ended; fi
    printf '%s %s\n' "$rc" "$state" > "$M5CB_OUT/at-e"
    printf 'ok\n' > "$control/verdict"
    exit 0 ;;
esac

#!/usr/bin/env bash
# Reviewer fixtures for M6-flake3-f1 (docs/reviews/M6-flake3-f1.md; docs/runs/M6.md, "M6-flake3", "Owner and fix", items 1-3).
# Usage, from anywhere:
#   tests/fixtures/review/M6-flake3-f1/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs). Needs java and javac (21, preview), mkfifo and
# /bin/sleep, python3 under --deep; no CLI, no fixture, no store. Linux x86-64 only, as the probe is.
#
# The property (the triage's items 1-3, as the person's repair brief amends item 2 after round 1; Ξ3): every wait of the held protocol
# (heldTrace, heldDescriptor) is bounded by the test's unchanged 60 s guard alone, its limit. No diagnostic deadline ends a case: a held
# case that keeps making progress and ends within the guard ends as it does on main, and a wait whose event does not come is ended only
# by the guard, red. The probe names each wait as it begins and ends (driver and tracee), and at the guard the test keeps the output so
# far, the waits begun and not ended, and every live descendant's task states and syscall text, before cleanup. Nothing is rerun and no
# assertion changes.
#   1. (F1) the held case of `psi1hAndPsi2hHeldDescriptorsKeepExactlyTheCallsOwnRow [3] file`, launched as the test launches it, with
#      its tracee started after 60 traced runs of `/bin/sleep 0.5` (30 s of progress that the tracer records: 60 execve rows), then the
#      test's own `psi-held-open`: the probe completes it (exit 0, its completion line, the test's judgement of the FIFO's one row).
#      main's probe completes it in about 31 s; the branch at 51d67ab7 ends it at 20 s with "held probe deadline waiting for
#      trace-ready line (20 s)".
#   --deep adds:
#   2. the same in the gone-nested form (two tracers, the owner's record);
#   3. a held case that does stall, run under the test's own guard (tools/Stall3.java on Guard3.run, tools/extract.py), is ended by
#      the guard and not before it (at 60 s or later, its report's form), the report names exactly the waits begun and not ended, and
#      keeps the tasks of every live process, and every listed process is gone after the guard's cleanup: (a) the driver's readiness
#      wait (the tracee /usr/bin/cat never reports readiness: one pending wait, `trace-ready line`; cat in read(0), state S); (b) the
#      tracee's descriptor discovery (its marker a symlink to the FIFO, so the observer never finds the link it looks for: pending the
#      observer's finding, the opener's FIFO openat and the driver's `psi-held-acted line`; the opener at t in that open, by its
#      printed tid and address, and the held tracer's every task T); (c, round 2) (b) in the gone-nested form, the deepest tree the
#      test makes: the same three pending waits, at least four processes (driver, held owner, inner tracer, tracee), all gone after
#      the cleanup. Round 1's form, ended before 60 s, is what the repair removes;
#   4. the guard's stallReport, taken verbatim from the test (tools/extract.py), against descendants that exit while it lists them
#      (shells forking /bin/true without pause, 10 s, tools/Storm3.java): no exception escapes it, so the guard keeps its report and
#      reaches its cleanup.
# Gate form: about 3 CPU s (one javac of the eight trace units, one held case: three JVMs and 60 sleeps), 31 s wall on a probe that
# completes check 1 (21 s on 51d67ab7). Not timed: the 120 s limit is a hang's stop, four times the case. --deep adds three 60 s guards.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
deep=0; if [ "${1:-}" = --deep ]; then deep=1; shift; fi
root="$(cd "${1:-.}" && pwd)"
jc=(-J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -J-XX:ActiveProcessorCount=1 -nowarn -proc:none -Xlint:-preview)
units=(NativeDomain NativeTrace NativeTraceProbe TraceRecord TraceKinds TestReads CodeCacheReading GradleReading)
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
rc=0
fail() { echo "FAIL $*"; rc=1; }
J="$(readlink -f "$(command -v java)")"
# The test's java(...) words (MutationNativeTraceTest.java): the launcher, preview, native access, no perf data, the class path.
w=("$J" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$tmp/cp")

sources=(); for u in "${units[@]}"; do sources+=("$root/mutation/$u.java"); done
if ! javac "${jc[@]}" --release 21 --enable-preview -d "$tmp/cp" "${sources[@]}" > "$tmp/javac.txt" 2>&1; then
  head -20 "$tmp/javac.txt"; echo "FAIL the trace units do not build"; echo "M6-flake3-f1 review set: FAIL"; exit 1
fi

# held <name> <limit s> <how> <target words...>: NativeTraceProbe held-trace <dir>/record.trace <how> <target...> in <dir>, as the
# test runs it (its scratch is the record's directory). Sets out, prc and secs.
held() {
  local name="$1" limit="$2" how="$3" s; shift 3
  s=$(date +%s%N)
  out="$(cd "$tmp/$name" && /usr/bin/timeout -s KILL "$limit" "${w[@]}" NativeTraceProbe held-trace "$tmp/$name/record.trace" "$how" "$@" 2>&1)"; prc=$?
  secs=$(( ($(date +%s%N)-s)/1000000000 ))
}
# advancing <name> <form> <steps>: check 1's case: the tracee is the test's psi-held-open, started by a shell after <steps> traced
# runs of /bin/sleep 0.5. Judged as the test judges the held form, and the progress is read back from the record.
advancing() {
  local name="$1" form="$2" steps="$3" mode="$2" type=unnamed d t rows row
  [ "$form" = gone-nested ] && mode=gone; [ "$mode" = gone ] && type=unknown
  mkdir -p "$tmp/$name"; mkfifo "$tmp/$name/fifo"
  held "$name" 120 "psi-$form" /bin/sh -c 'i=0; while [ "$i" -lt "$1" ]; do /bin/sleep 0.5; i=$((i+1)); done; shift; exec "$@"' advancing "$steps" \
    "$J" -Xint --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$tmp/cp" NativeTraceProbe psi-held-open "$tmp/$name/fifo" "$mode"
  local what="$form, tracee after $steps traced sleeps"
  if [ "$prc" != 0 ]; then echo "$out" | head -8 | sed 's/^/   /'; fail "$what: the probe ended the case (exit $prc after ${secs} s)"; return; fi
  read -r d t < <(sed -n "s/^psi-held-open $mode descriptor \([0-9]*\) taker \([0-9]*\)$/\1 \2/p" <<<"$out" | head -1)
  grep -q "^held psi-$form: 257 .*; complete exit 0$" <<<"$out" || { echo "$out" | head -8 | sed 's/^/   /'; fail "$what: no completion line"; return; }
  [ -n "${d:-}" ] && [ "$d" != "$t" ] || { fail "$what: no psi-held-open line with a taker apart"; return; }
  rows="$(awk -F'\t' -v p="file://$tmp/$name/fifo" '$6==p' "$tmp/$name/record.trace")"
  [ "$(grep -c . <<<"$rows")" = 1 ] || { fail "$what: not one row of the FIFO: $(grep -c . <<<"$rows")"; return; }
  row="$(awk -F'\t' '{print $3, $4, $5, ($7==$6 ? "real" : "unreal"), $NF}' <<<"$rows")"
  [ "$row" = "openat 65 $d real $type" ] || { fail "$what: the FIFO's row is '$row', not 'openat 65 $d real $type'"; return; }
  tail -1 "$tmp/$name/record.trace" | grep -q $'\t0$' || { fail "$what: the record's last line is not exit 0"; return; }
  if [ "$form" = gone-nested ]; then
    tail -1 "$tmp/$name/record.trace.owner" | grep -q $'\t0$' && grep -qF "$(cut -f2- <<<"$rows")" "$tmp/$name/record.trace.owner" \
      || { fail "$what: the owner's record lacks the row or exit 0"; return; }
  fi
  local sleeps; sleeps="$(awk -F'\t' '$3=="execve" && $6=="file:///bin/sleep"' "$tmp/$name/record.trace" | grep -c .)"
  [ "$sleeps" = "$steps" ] || { fail "$what: the record holds $sleeps sleep runs, not $steps"; return; }
  echo "ok   $what: complete in ${secs} s, descriptor $d taker $t, one FIFO row, $sleeps sleep runs recorded before readiness"
}

# guarded <name> <how> <target words...>: NativeTraceProbe held-trace <dir>/record.trace under the test's own guard (Stall3 on Guard3.run,
# the record's directory its scratch, as the test runs it); a hang's stop at 120 s. Sets out, prc and secs.
guarded() {
  local name="$1" s; shift
  mkdir -p "$tmp/$name"; gd="$tmp/$name"
  s=$(date +%s%N)
  out="$(/usr/bin/timeout -s KILL 120 java -XX:+UseSerialGC -XX:-UsePerfData -cp "$tmp/g/cls" Stall3 "$tmp/$name" \
    "${w[@]}" NativeTraceProbe held-trace "$tmp/$name/record.trace" "$@" 2>&1)"; prc=$?
  secs=$(( ($(date +%s%N)-s)/1000000000 ))
}
# stalled <what> <pending>: the guarded case's common judgement. The guard, not the probe, ended it, at 60 s or later, in its report's
# form; the output kept no STOP and no deadline; exactly <pending> waits begun and not ended; every listed process gone after the
# cleanup. Splits the report into out.txt, pend.txt, tasks.txt and fate.txt in the case's directory; sets r1 (the driver, listed
# first), ms and np.
stalled() {
  local what="$1" want="$2" d="$gd" p
  r1=""; np=0; ms="$(sed -n '1s/^guard after \([0-9]*\) ms$/\1/p' <<<"$out")"
  if [ "$prc" != 0 ] || [ -z "$ms" ]; then
    echo "$out" | sed -n '2,7p' | sed 's/^/   /'
    fail "$what: not ended by the guard ($(sed -n '1s/^completed exit/the probe ended it itself, exit/p' <<<"$out" | grep . || echo "driver $prc") after ${secs} s)"; return 1
  fi
  [ "$ms" -ge 60000 ] || { fail "$what: the guard reported after $ms ms, before its 60 s"; return 1; }
  [ "$(sed -n '2p;3p' <<<"$out" | tr '\n' '|')" = "trace probe stalled at 60 s|output so far:|" ] || { fail "$what: the report's first lines"; return 1; }
  : > "$d/out.txt"; : > "$d/pend.txt"; : > "$d/tasks.txt"; : > "$d/fate.txt"
  awk -v d="$d" 'NR<=3 {next}
    s=="" {s="out"}
    /^pending held waits at guard:$/ && s=="out" {s="pend"; next}
    /^process tasks before cleanup:$/ && (s=="out" || s=="pend") {s="tasks"; next}
    /^(gone|alive) [0-9]+$/ && s=="tasks" {s="fate"}
    {print > (d "/" s ".txt")}' <<<"$out"
  if grep -q "^STOP\|deadline" "$d/out.txt"; then fail "$what: the probe stopped itself: $(grep -m1 "^STOP\|deadline" "$d/out.txt")"; return 1; fi
  [ "$(grep -c . "$d/pend.txt")" = "$want" ] || { fail "$what: $(grep -c . "$d/pend.txt") pending waits, not $want: $(tr '\n' '|' < "$d/pend.txt")"; return 1; }
  r1="$(sed -n '1s/^pid=\([0-9]*\) tid=.*/\1/p' "$d/tasks.txt")"
  [ -n "$r1" ] || { fail "$what: no task listing"; return 1; }
  for p in $(sed -n 's/^pid=\([0-9]*\) tid=.*/\1/p' "$d/tasks.txt" | sort -u); do
    np=$((np+1)); grep -qx "gone $p" "$d/fate.txt" || { fail "$what: process $p not gone after the guard's cleanup"; return 1; }
  done
  [ "$np" -ge 3 ] || { fail "$what: $np processes listed, not the driver, the tracer and the tracee"; return 1; }
  # Every pending wait has its begin record in the output and no end after it.
  while read -r p; do
    [ "$(grep -cxF "held-wait begin $p" "$d/out.txt")" -gt "$(grep -cxF "held-wait end $p" "$d/out.txt")" ] \
      || { fail "$what: pending '$p' without an open begin record"; return 1; }
  done < "$d/pend.txt"
  return 0
}
echo "== 1. a held case that keeps making progress for 30 s ends as on main (F1)"
advancing p1 file 60

if [ "$deep" = 1 ]; then
  echo "== 2. the same, two tracers"
  advancing p2 gone-nested 60
  mkdir -p "$tmp/g"
  if python3 "$here/tools/extract.py" "$root/frontend/cli/src/test/java/achates/cli/MutationNativeTraceTest.java" "$tmp/g" \
     && javac "${jc[@]}" -d "$tmp/g/cls" "$tmp/g/Guard3.java" "$here/tools/Storm3.java" "$here/tools/Stall3.java" > "$tmp/javac.txt" 2>&1; then
    echo "== 3. a held case that stalls is ended by the guard alone, which names its pending waits and keeps every task"
    guarded s3a exit /usr/bin/cat
    if stalled "stalled readiness" 1; then
      if ! grep -qE "^pid=$r1 thread=[0-9]+ trace-ready line$" "$tmp/s3a/pend.txt"; then fail "stalled readiness: the pending wait is not the driver's trace-ready line: $(cat "$tmp/s3a/pend.txt")"
      elif ! grep -qE "^held-wait begin pid=$r1 thread=[0-9]+ trace-ready line$" "$tmp/s3a/out.txt"; then fail "stalled readiness: no begin record of the readiness wait in the output"
      elif ! awk -v r="$r1" '{p=$1; sub(/^pid=/,"",p); n[p]++; if($0 ~ "^pid=" p " tid=" p " state=S syscall=0 0x0 ") c[p]=1} END {for(p in c) if(p!=r && n[p]==1) f=1; exit !f}' "$tmp/s3a/tasks.txt"
      then fail "stalled readiness: no single-task process other than the driver in read(0), state S (the tracee cat)"
      else echo "ok   stalled readiness: guard after ${ms} ms, pending: $(cat "$tmp/s3a/pend.txt"); cat in read(0), S; $np processes, all gone after cleanup"; fi
    fi
    # discovery <name> <form> <mode> <processes>: the tracee's marker is a symlink to the FIFO, so its observer never finds the link
    # it looks for and the case stops inside the hold; at least <processes> listed.
    discovery() {
      local n="$1" form="$2" mode="$3" min="$4" what="stalled discovery ($2)"
      mkdir -p "$tmp/$n"; mkfifo "$tmp/$n/fifo"; ln -s fifo "$tmp/$n/link"
      guarded "$n" "psi-$form" "$J" -Xint --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$tmp/cp" \
        NativeTraceProbe psi-held-open "$tmp/$n/link" "$mode"
      stalled "$what" 3 || return
      read -r tp tt ta < <(sed -n 's/^trace-ready \([0-9]*\) \([0-9]*\) \([0-9]*\)$/\1 \2 \3/p' "$tmp/$n/out.txt" | head -1)
      if [ -z "${ta:-}" ]; then fail "$what: no trace-ready line from the tracee"
      elif ! { grep -E "^pid=$tp thread=[0-9]+ observer finding FIFO descriptor " "$tmp/$n/pend.txt" | grep -qF " descriptor $tmp/$n/link" \
               && grep -qxE "pid=$tp thread=[0-9]+ FIFO openat" "$tmp/$n/pend.txt" && grep -qxE "pid=$r1 thread=[0-9]+ psi-held-acted line" "$tmp/$n/pend.txt"; }
      then fail "$what: the pending waits are not the observer's finding, the opener's FIFO openat and the driver's acted line: $(tr '\n' '|' < "$tmp/$n/pend.txt")"
      elif ! grep -q "^pid=$tp tid=$tt state=t syscall=257 0xffffffffffffff9c $(printf '0x%x' "$ta") 0x41 0x180 " "$tmp/$n/tasks.txt"
      then fail "$what: the opener $tt is not listed at t in its FIFO open: $(grep "^pid=$tp tid=$tt " "$tmp/$n/tasks.txt")"
      elif ! awk -v r="$r1" -v t="$tp" '{p=$1; sub(/^pid=/,"",p); n[p]++; if($0 ~ / state=T /) h[p]++} END {for(p in n) if(p!=r && p!=t && n[p]==h[p]) f=1; exit !f}' "$tmp/$n/tasks.txt"
      then fail "$what: no listed process with every task T (the held tracer)"
      elif [ "$np" -lt "$min" ]; then fail "$what: $np processes listed, not $min"
      else echo "ok   $what: guard after ${ms} ms, pending: $(sed 's/ observer finding FIFO descriptor .*/ observer finding FIFO descriptor <link>/' "$tmp/$n/pend.txt" | paste -sd';'); opener $tt t in its open; tracer held; $np processes, all gone after cleanup"; fi
    }
    discovery s3b file file 3
    discovery s3c gone-nested gone 4
    echo "== 4. the guard's report against descendants that exit while it lists them"
    line="$(java -XX:+UseSerialGC -XX:-UsePerfData -cp "$tmp/g/cls" Storm3 2 10 2>&1)"
    if grep -q "^calls [0-9]* escaped 0 " <<<"$line"; then echo "ok   stallReport: $line"; else fail "stallReport: $line"; fi
  else head -10 "$tmp/javac.txt"; fail "the guard's code cannot be taken from the test, or does not build"; fi
fi

if [ "$rc" = 0 ]; then echo "M6-flake3-f1 review set: all ok"; else echo "M6-flake3-f1 review set: FAIL"; fi
[ "$rc" = 0 ]

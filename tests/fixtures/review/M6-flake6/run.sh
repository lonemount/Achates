#!/usr/bin/env bash
# Reviewer checks for M6-flake6 (docs/reviews/M6-flake6.md, rounds 1 to 3): the harness's bounded Gradle lock and the gate's stall dumps.
# Usage:
#   tests/fixtures/review/M6-flake6/run.sh [--fixed] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The property (docs/testing.md, section 7, "Gradle and the build cache" and "Gate stall diagnostics";
# docs/runs/m6-flake6.md, "Hand-off to the builder", items 1 and 2): a second Gradle build of a checkout whose lock another process
# holds waits at most 120 seconds, then fails without a retry and names the holder's pid and command, so that a stuck holder shows as
# a failure with a name in seconds and not at the gate's limit; and a step's stall dump reaches the run's log, before the step is
# ended, whatever ends it.
# Checks 1 to 4 run in scratch checkouts that hold copies of <repo root>'s gradlew and scripts/gradle-env.sh, a stand-in
# scripts/gate.sh and a stand-in `java` (JAVA_HOME), under `env -i`. A planted holder takes the checkout's lock as the wrapper
# takes it (flock LOCK_EX on the root directory). tools/flock-shim.sh is `flock` on PATH: it shortens any wait bound to 1 second,
# as the branch's self-test shortens its own call, so a bounded wait ends in about a second and an unbounded one waits. Each run
# is ended at 150 seconds (the 120-second bound and a margin, for a repair whose bound does not go through `flock -w`).
#   1. F1 (a): the gate's own `gradle build` step, the command in scripts/gate.sh's array gradle_build (gate.sh sourced as a
#      library), run in the checkout: it must end by itself, non-zero, without running the build, and name the holder's pid and
#      command. On 812b08c44 it is `flock -o . env ACHATES_GRADLE_LOCKED=1 ...`: no bound, and ACHATES_GRADLE_LOCKED makes ./gradlew
#      skip the wrapper's bounded wait, so the step waits for the gate's wall-clock limit (1,800 s) with no name.
#   2. F1 (b): scripts/deep-verdict.sh --project <checkout> (make deep's verdict step, which takes the same lock the same way).
#   3. guard: the checkout's ./gradlew against the same kind of holder: the branch's wrapper fails at its bound and names the holder
#      (the request's first planted attack). So checks 1 and 2 fail on their command only, not on the setup.
#   4. F3: the checkout's ./gradlew against a holder that inherited the lock: the process that took it forked a child, which keeps
#      the descriptor, and exited. The kernel then leaves the lock out of /proc/locks (its pid is not in the namespace), but the
#      holder's /proc/<pid>/fdinfo/<fd> still shows it. The wrapper must name the live holder; on 812b08c44 it prints
#      `holder pid unavailable command unavailable`.
#   8. F4 (round 2, on 5783f689e): scripts/deep-verdict.sh in the two cases in which achates_gradle_locked_run takes no lock and
#      "runs the command as it is": (a) ACHATES_GRADLE_LOCKED is set to a value other than 1 (here 0; gradle-env.sh reads any
#      non-empty value as "the caller holds the lock", deep-verdict.sh only "1"), (b) no flock on PATH. Each must end by itself and
#      say something (main's deep-verdict.sh runs the verdict in (a) and fails at once, exit 127, in (b)). On the branch the command
#      it runs as it is, `bash deep-verdict.sh`, sees no ACHATES_GRADLE_LOCKED=1 and execs `sh -c ... achates_gradle_locked_run`
#      again: the same pid execs for ever, about one CPU second a second, with no output; make deep has no wall-clock limit. Each
#      run is ended at 5 seconds (it takes milliseconds when it ends by itself).
# Checks 5 to 7 run tools/cancel-tier.sh, the branch's own gate.sh code on a stand-in tier, under a copy of <repo root>'s
# scripts/GateSupervisor.java whose self-test tier's limit reads 60 s instead of 2 s (the copy differs in that one literal, or the
# checks fail); the self-test tier's one-second stall window is the branch's. A pool step waits on a file without CPU; when the
# supervisor has written its low-CPU dump, the tier ends the step:
#   5. guard: the file appears, the step ends, and bg_end collects it: the dump is in the run's output (the ordinary route).
#   6. F2 (a): a second pool step fails, and bg_end cancels the waiting one, as the gate cancels the sets beside a failed set. The
#      dump must be in the run's output. On 812b08c44 bg_end's cancel path prints no log, the tier ends with a verdict (so the
#      renderer copies no diagnostic), and the supervisor removes the control directory: the dump is lost.
#   7. F2 (b): a foreground step fails, and run_tier's bg_cleanup ends the waiting step: the same.
#   9. F5 (round 2, on 5783f689e): the dump is in the step's log as well as in its .diagnostic; then the step writes one line with
#      `> /dev/stderr` (a shell idiom: the log is opened again by its path, with O_TRUNC, so the dump that the supervisor appended is
#      gone) and ends by itself; bg_end prints the log and marks the dump printed because a .diagnostic exists. The dump must be in
#      the run's output (docs/testing.md: "Every saved dump reaches the run's log, whatever ends its step: a step that ends by itself
#      prints it with its output").
#  10. guard (round 3, on b8ff45ecb): the step opened its log again by path before the dump (`exec 3> /dev/stderr`, at offset 0,
#      without O_APPEND, while the log was empty); after the dump is in the log, it writes one line on that descriptor, which lands
#      over the dump's first bytes (its begin marker): the log keeps the rest of the dump, not line for line. The whole dump must be
#      in the run's output. A repair that judged the log by a part of the dump (its end marker, its step line) would mark it printed;
#      the branch's line-for-line match prints the saved copy. On 5783f689e's files it fails like check 9.
#  Since round 3, checks 5 to 7, 9 and 10 also ask that the run's output hold exactly one whole copy of the dump (begin marker, step
#  line, ..., end marker): "a saved dump is printed once" (docs/testing.md, "Gate stall diagnostics").
# --fixed: the same checks on a copy of the files they read with tools/plant.py's sketch repairs of the copy's round (read from
# scripts/gradle-env.sh; round 1, on 812b08c44: F1 gradle_build and deep-verdict.sh lock through achates_gradle_serialize, F2 bg_end's cancel
# path and bg_cleanup print the slot's diagnostic, F3 the holder from fdinfo; round 2, on 5783f689e: F4 deep-verdict.sh runs itself
# again with ACHATES_GRADLE_LOCKED=1, F5 bg_end's ordinary route prints the saved dump when the log no longer holds it; round 3, on
# b8ff45ecb, where scripts/gate.sh defines bg_print_output: no finding, so no sketch, only a check that 8b1f57cfe's repaired texts are
# there). They pass there, so they ask for nothing that the harness cannot do.
# Cost: about 5.5 CPU s and 13 s of wall when they pass (javac once, five supervised stand-in tiers); on 812b08c44, checks 1 and 2
# run side by side to their 150-second end; on 5783f689e, check 8's two runs loop side by side to their 5-second end (about 10 CPU
# s). The runs end at fixed bounds far beyond their expected wall, so the set is not timed.
# Needs /opt/java/openjdk (the pinned JDK 21), /usr/bin/python3 and /usr/bin/flock. What it reads is in `reads`.
set -u
mode=gate
if [[ "${1:-}" == --fixed ]]; then mode=fixed; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
holders=()
cleanup() {
  local p
  for p in "${holders[@]}"; do kill "$p" 2> /dev/null; done
  rm -rf "$tmp"
}
trap cleanup EXIT
failures=0
fail() { echo "FAIL: $*"; failures=$((failures + 1)); }
pass() { echo "ok: $*"; }

under="$root"
if [[ "$mode" == fixed ]]; then
  under="$tmp/fixed"; mkdir -p "$under/scripts"
  for f in gate.sh gate-budget.sh gradle-env.sh memo.sh review-reads.sh review-loaded.sh gate-costs.tsv GateSupervisor.java deep-verdict.sh; do
    cp -p "$root/scripts/$f" "$under/scripts/$f"
  done
  cp -p "$root/gradlew" "$under/gradlew"
  /usr/bin/python3 -I "$here/tools/plant.py" "$under" || { echo "FAIL: --fixed: tools/plant.py did not apply"; exit 1; }
  echo "(--fixed: the checks run on $under, the files they read with tools/plant.py's sketch repairs)"
fi

# The world of checks 1 to 4.
mkdir -p "$tmp/shim" "$tmp/java/bin" "$tmp/home"
cp "$here/tools/flock-shim.sh" "$tmp/shim/flock"; chmod +x "$tmp/shim/flock"
printf '#!/bin/sh\necho "M6F6-STUB-GRADLE-RAN"\n' > "$tmp/java/bin/java"; chmod +x "$tmp/java/bin/java"
envi=(/usr/bin/env -i PATH="$tmp/shim:/usr/bin:/bin" HOME="$tmp/home" JAVA_HOME="$tmp/java" LC_ALL=C)
checkout() {   # <dir>: a scratch checkout with the root's wrapper and the stand-ins
  mkdir -p "$1/scripts"
  cp -p "$under/gradlew" "$1/gradlew"; cp -p "$under/scripts/gradle-env.sh" "$1/scripts/gradle-env.sh"
  printf 'echo "M6F6-STUB-CHECK $*"\n' > "$1/scripts/gate.sh"
}
# hold <dir> <ready> live|inherited: a holder of <dir>'s lock (flock LOCK_EX on the directory, as the wrapper takes it); prints its
# pid. `inherited`: the process that takes the lock forks a child in a session of its own, which keeps the descriptor, and exits.
hold() {
  /usr/bin/python3 -I -S -c 'import fcntl, os, sys, time
fd = os.open(sys.argv[1], os.O_RDONLY)
fcntl.flock(fd, fcntl.LOCK_EX)
if sys.argv[3] == "inherited":
    if os.fork() != 0:
        os._exit(0)
    os.setsid()
open(sys.argv[2], "w").write("%d\n" % os.getpid())
time.sleep(300)' "$1" "$2" "$3" m6flake6-holder > /dev/null 2>&1 &
  local launcher=$! pid="" i
  for ((i = 0; i < 200; i++)); do [[ -s "$2" ]] && break; /usr/bin/sleep 0.05; done
  read -r pid < "$2" 2> /dev/null || pid=""
  [[ "$3" == live ]] || wait "$launcher" 2> /dev/null
  printf '%s\n' "$pid"
}
# bounded <out> <cwd> <command...>: run it under env -i in <cwd>, ended at 150 s; writes <out> (stdout and stderr), <out>.rc and
# <out>.ms.
bounded() {
  local out="$1" cwd="$2"; shift 2
  local s=$EPOCHREALTIME rc
  ( cd "$cwd" && /usr/bin/timeout -k 5 150 "${envi[@]}" "$@" ) > "$out" 2>&1 < /dev/null; rc=$?
  local e=$EPOCHREALTIME
  printf '%s\n' "$rc" > "$out.rc"; printf '%s\n' "$(( (${e/./} - ${s/./}) / 1000 ))" > "$out.ms"
}
# judge <n> <label> <out> <holder pid> <forbidden pattern>: ended by itself, non-zero, did not get past the lock, named the holder.
judge() {
  local n="$1" label="$2" out="$3" holder="$4" forbidden="$5" rc ms
  read -r rc < "$out.rc"; read -r ms < "$out.ms"
  local why=()
  (( ms < 149000 )) || why+=("still waiting at 150 s (ended by the check), no bound and no holder named")
  [[ "$rc" != 0 ]] || why+=("exit 0")
  ! grep -qE "$forbidden" "$out" || why+=("it got past the lock: the output has /$forbidden/")
  grep -qE "(^|[^0-9])pid $holder([^0-9]|\$)" "$out" || why+=("the holder's pid $holder is not named")
  grep -qF m6flake6-holder "$out" || why+=("the holder's command (m6flake6-holder) is not named")
  if ((${#why[@]})); then
    fail "$n. $label: exit $rc after $ms ms; $(IFS=';'; echo "${why[*]}")"
    sed -n '1,6p' "$out" | cut -c1-240 | sed 's/^/   | /'
  else
    pass "$n. $label: exit $rc after $ms ms, holder $holder named"
  fi
}

# The gate's gradle_build, read from the root's gate.sh as the gate reads it (sourced, set --).
( set --; . "$under/scripts/gate.sh" > /dev/null 2>&1; [[ "$(declare -p gradle_build 2> /dev/null)" == 'declare -a'* ]] || exit 1
  printf '%s\0' "${gradle_build[@]}" ) > "$tmp/gradle_build" || fail "1. scripts/gate.sh defines no array gradle_build"
mapfile -d '' gradle_build < "$tmp/gradle_build"

echo "== 1, 2. F1: the gate's gradle build step and make deep's verdict step against a holder of the checkout's lock (side by side)"
checkout "$tmp/ck1"; checkout "$tmp/ck2"
h1="$(hold "$tmp/ck1" "$tmp/ready1" live)"; holders+=("$h1")
h2="$(hold "$tmp/ck2" "$tmp/ready2" live)"; holders+=("$h2")
if [[ -z "$h1" || -z "$h2" ]]; then fail "1, 2: a planted holder did not start"
else
  if ((${#gradle_build[@]})); then bounded "$tmp/out1" "$tmp/ck1" "${gradle_build[@]}" & b1=$!; fi
  bounded "$tmp/out2" "$tmp/ck2" /usr/bin/bash "$under/scripts/deep-verdict.sh" --project "$tmp/ck2" :m6flake6 & b2=$!
  [[ -z "${b1:-}" ]] || { wait "$b1"; judge 1 "gate.sh's gradle build step ($(printf %.60s "${gradle_build[*]}") ...)" "$tmp/out1" "$h1" 'M6F6-STUB-(GRADLE-RAN|CHECK)'; }
  wait "$b2"; judge 2 "scripts/deep-verdict.sh --project <checkout>" "$tmp/out2" "$h2" 'M6F6-STUB-GRADLE-RAN|deep verdict: (missing|invalid)'
fi

echo "== 3. guard: the checkout's ./gradlew against a live holder (the wrapper's bound, the branch's own attack)"
checkout "$tmp/ck3"
h3="$(hold "$tmp/ck3" "$tmp/ready3" live)"; holders+=("$h3")
if [[ -z "$h3" ]]; then fail "3: the planted holder did not start"
else bounded "$tmp/out3" "$tmp/ck3" ./gradlew -q build; judge 3 "./gradlew, live holder" "$tmp/out3" "$h3" 'M6F6-STUB-GRADLE-RAN'; fi

echo "== 4. F3: the checkout's ./gradlew against a holder that inherited the lock from a process that has exited"
checkout "$tmp/ck4"
h4="$(hold "$tmp/ck4" "$tmp/ready4" inherited)"; holders+=("$h4")
if [[ -z "$h4" ]]; then fail "4: the planted holder did not start"
elif /usr/bin/flock -n "$tmp/ck4" true; then fail "4: the planted child does not hold the lock"
else
  inode="$(stat -c %i "$tmp/ck4")"
  if grep -qE ":$inode " /proc/locks; then echo "   (note: /proc/locks lists the inherited lock here; the shape is weaker on this kernel)"; fi
  bounded "$tmp/out4" "$tmp/ck4" ./gradlew -q build; judge 4 "./gradlew, inherited holder" "$tmp/out4" "$h4" 'M6F6-STUB-GRADLE-RAN'
fi

echo "== 8. F4: scripts/deep-verdict.sh when achates_gradle_locked_run takes no lock (side by side)"
mkdir -p "$tmp/judge" "$tmp/noflock"
printf '#!/bin/sh\necho "M6F6-STUB-JUDGE-RAN $*"\n' > "$tmp/judge/java"; chmod +x "$tmp/judge/java"
for t in bash sh env cat mkdir mktemp rm dirname stat tr grep sed sleep; do ln -s "$(PATH=/usr/bin:/bin command -v "$t")" "$tmp/noflock/$t"; done
for c in a b; do
  mkdir -p "$tmp/ck8$c/scripts" "$tmp/ck8$c/m8"
  cp -p "$under/scripts/deep-verdict.sh" "$under/scripts/gradle-env.sh" "$tmp/ck8$c/scripts/"
  printf '#!/bin/sh\necho "M6F6-STUB-GRADLE-RAN $*"\n' > "$tmp/ck8$c/gradlew"; chmod +x "$tmp/ck8$c/gradlew"
  printf 'plugins {}\n' > "$tmp/ck8$c/m8/build.gradle.kts"
done
short() {   # short <out> <command...>: ended at 5 s; writes <out>, <out>.rc and <out>.ms
  local out="$1"; shift
  local s=$EPOCHREALTIME rc
  /usr/bin/timeout -k 2 5 "$@" > "$out" 2>&1 < /dev/null; rc=$?
  local e=$EPOCHREALTIME
  printf '%s\n' "$rc" > "$out.rc"; printf '%s\n' "$(( (${e/./} - ${s/./}) / 1000 ))" > "$out.ms"
}
short "$tmp/out8a" /usr/bin/env -i PATH="$tmp/judge:/usr/bin:/bin" HOME="$tmp/home" LC_ALL=C ACHATES_GRADLE_LOCKED=0 \
  /usr/bin/bash "$tmp/ck8a/scripts/deep-verdict.sh" --project "$tmp/ck8a" :m8 & s8a=$!
short "$tmp/out8b" /usr/bin/env -i PATH="$tmp/judge:$tmp/noflock" HOME="$tmp/home" LC_ALL=C \
  /usr/bin/bash "$tmp/ck8b/scripts/deep-verdict.sh" --project "$tmp/ck8b" :m8 & s8b=$!
wait "$s8a"; wait "$s8b"
for c in a b; do
  read -r rc < "$tmp/out8$c.rc"; read -r ms < "$tmp/out8$c.ms"
  case $c in a) label="ACHATES_GRADLE_LOCKED=0" ;; b) label="no flock on PATH" ;; esac
  if [[ "$rc" == 124 || "$rc" == 137 ]] || (( ms >= 4900 )); then
    fail "8$c. deep-verdict.sh, $label: still running at 5 s (ended by the check, exit $rc), $(wc -c < "$tmp/out8$c") bytes of output: it execs itself again and does not end"
    sed -n '1,3p' "$tmp/out8$c" | cut -c1-240 | sed 's/^/   | /'
  elif [[ ! -s "$tmp/out8$c" ]]; then
    fail "8$c. deep-verdict.sh, $label: exit $rc after $ms ms with no output"
  else
    pass "8$c. deep-verdict.sh, $label: ended by itself, exit $rc after $ms ms: $(head -1 "$tmp/out8$c" | cut -c1-100)"
  fi
done

echo "== 5 to 7, 9, 10. a step's low-CPU dump reaches the run's output, once, when the step is collected, cancelled, ended by bg_cleanup, or has reopened its log"
mkdir -p "$tmp/sup/src" "$tmp/sup/classes"
sed 's/case "--supervisor-test" -> 2;/case "--supervisor-test" -> 60;/' "$under/scripts/GateSupervisor.java" > "$tmp/sup/src/GateSupervisor.java"
if cmp -s "$under/scripts/GateSupervisor.java" "$tmp/sup/src/GateSupervisor.java"; then
  fail "5-7: the self-test tier's limit literal (case \"--supervisor-test\" -> 2;) is not in scripts/GateSupervisor.java"
elif ! /usr/bin/env -i /opt/java/openjdk/bin/javac --release 21 --enable-preview -Xlint:-preview -nowarn -d "$tmp/sup/classes" \
    "$tmp/sup/src/GateSupervisor.java" > "$tmp/sup/javac.log" 2>&1; then
  fail "5-7: the supervisor's copy does not compile"; sed 's/^/   | /' "$tmp/sup/javac.log" | head -5
else
  stalled="review fixtures: M6F6 waiting stand-in"
  n=5
  for m in collected cancelled cleanup reopened overwritten; do
    [[ "$m" != reopened ]] || n=9
    o="$tmp/tier-$m"; mkdir -p "$o"
    control="$(/usr/bin/env -i /usr/bin/mktemp -d /tmp/achates-tier.XXXXXXXX)"
    printf 'export M6F6_ROOT=%q M6F6_OUT=%q M6F6_MODE=%q\n' "$under" "$o" "$m" > "$control/environment"
    /usr/bin/timeout -s KILL 120 /usr/bin/env -i PATH=/usr/bin:/bin LC_ALL=C /opt/java/openjdk/bin/java --enable-preview \
      --enable-native-access=ALL-UNNAMED -XX:ActiveProcessorCount=1 -XX:MaxRAM=2g -XX:+UseSerialGC -cp "$tmp/sup/classes" \
      GateSupervisor "$control" "$here/tools/cancel-tier.sh" --supervisor-test > "$o/output" 2>&1 < /dev/null; rc=$?
    [[ ! -d "$control" ]] || rm -rf "$control"
    why=()
    [[ -e "$o/dumped" ]] || why+=("no low-CPU dump was written for the waiting step (the precondition)")
    total="$(grep -E '^total ' "$o/output" | tail -1)"
    [[ -n "$total" ]] || why+=("no total line (exit $rc)")
    [[ "$total" != *'wall-clock limit'* && "$total" != *'no verdict'* ]] || why+=("the tier did not end with a verdict: $total")
    case "$m" in
      collected) [[ "$total" == 'total ok'* ]] || why+=("the tier did not pass: $total") ;;
      reopened)
        [[ -e "$o/in-log" ]] || why+=("the dump was not in the step's log before the step went on (the precondition)")
        grep -qxF M6F6-REOPENED-LINE "$o/output" || why+=("the step's line written with > /dev/stderr is not in the output (the precondition)")
        [[ "$total" == 'total ok'* ]] || why+=("the tier did not pass: $total") ;;
      overwritten)
        [[ -e "$o/in-log" ]] || why+=("the dump was not in the step's log before the step went on (the precondition)")
        grep -qxF M6F6-OVERWRITE-LINE "$o/output" || why+=("the step's line written on its reopened descriptor is not in the output (the precondition)")
        grep -qxF 'STALL DIAGNOSTIC =====' "$o/output" || why+=("the line did not land over the dump's begin marker (the precondition)")
        [[ "$total" == 'total ok'* ]] || why+=("the tier did not pass: $total") ;;
      cancelled) grep -qE "^$stalled +cancelled" "$o/output" || why+=("the waiting step was not cancelled") ;;
      cleanup) grep -qE '^achates fixtures lint +FAILED' "$o/output" || why+=("the foreground step did not fail") ;;
    esac
    if ! grep -qxF '===== ACHATES STEP STALL DIAGNOSTIC =====' "$o/output" || ! grep -qxF "step: $stalled" "$o/output" \
        || ! grep -q '^reason: under 1 CPU second' "$o/output"; then
      why+=("the run's output has no stall dump of the waiting step (written: $([[ -e "$o/dumped" ]] && echo yes || echo no))")
    else
      # (round 3) printed once: one whole dump, from its begin marker to its end marker, line for line (docs/testing.md: a step that
      # ends by itself prints it "with its output when the log it prints holds the dump line for line, and after the log when it does not")
      copies="$(awk -v b='===== ACHATES STEP STALL DIAGNOSTIC =====' -v e='===== END ACHATES STEP STALL DIAGNOSTIC =====' -v s="step: $stalled" '
        $0 == b { at = 1; next }
        at == 1 { at = ($0 == s) ? 2 : 0; next }
        at == 2 && $0 == e { n++; at = 0 }
        END { print n + 0 }' "$o/output")"
      [[ "$copies" == 1 ]] || why+=("the run's output has $copies whole copies of the waiting step's dump, not 1")
    fi
    label="$m"; [[ "$m" != collected ]] || label="guard: collected"; [[ "$m" != reopened ]] || label="reopened: collected after > /dev/stderr"
    [[ "$m" != overwritten ]] || label="guard: overwritten in place (a descriptor opened by path before the dump)"
    if ((${#why[@]})); then fail "$n. $label: $(IFS=';'; echo "${why[*]}")"; grep -E '^(total|review fixtures|achates fixtures)' "$o/output" | sed 's/^/   | /'
    else pass "$n. $label: the dump is in the run's output; $total"; fi
    n=$((n + 1))
  done
fi

if ((failures)); then echo "M6-flake6 review checks: $failures FAILED"; exit 1; fi
echo "M6-flake6 review checks: all ok"

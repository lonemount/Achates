#!/usr/bin/env bash
# M6-S1-f3 step 0 (docs/reviews/M6-S1-f3.md): probes of seconds on copies of main's helper (mutation/NativeDomain.java at 53511791).
# usage: probe.sh [<repo root>]      Scratch under <root>/build/rv-s1f3/<stamp>/; nothing here is a fixture, no run.sh, no gate.
# Each run: the helper with owner <scratch>/own, the decoy store <scratch>/store denied, stdin /dev/null, stdout and stderr to files
# beneath the owner (allowed by the start check), env -i. The planted thread is one of the helper's own, started first in main, outside
# the domain; it acts once at the insertion (two latches, no timer). See tools/variants.py for the variants.
set -euo pipefail
ROOT=$(cd "${1:-.}" && pwd -P); HERE=$(cd "$(dirname "$0")" && pwd -P); JDK=${JAVA_HOME:-/opt/java/openjdk}; BASE=53511791
W=$ROOT/build/rv-s1f3/$(date +%Y%m%d-%H%M%S); mkdir -p "$W/src" "$W/cls" "$W/own" "$W/store" "$W/outside"
git -C "$ROOT" show "$BASE:mutation/NativeDomain.java" > "$W/base.java"
printf 'DENIED BYTES\n' > "$W/store/secret"; printf 'own bytes\n' > "$W/own/own-file"
echo "scratch: $W"; echo "kernel: $(uname -r); java: $("$JDK/bin/java" -version 2>&1 | head -1); load: $(cut -d' ' -f1-3 /proc/loadavg)"
python3 "$HERE/variants.py" "$W/base.java" "$W/src" > "$W/variants.txt"
BAD=0; expect() { if [ "$2" = "$3" ]; then echo "   ok   $1: $3"; else echo "   BAD  $1: wanted <$2> got <$3>"; BAD=$((BAD+1)); fi; }
# the p5 variants are compiled with -XDstringConcat=inline: their planted thread runs after step 1, and an indy bootstrap there would load classes
compile() { local flags=(); case "$1" in form-p5-*|form-keep-p5-*) flags=(-XDstringConcat=inline);; esac
  mkdir -p "$W/cls/$1"; "$JDK/bin/javac" --release 21 --enable-preview "${flags[@]}" -d "$W/cls/$1" "$W/src/$1/NativeDomain.java" 2> "$W/cls/$1.javac" \
  || { cat "$W/cls/$1.javac"; exit 2; }; }
# run <name> <variant> <mode> <file> <command...>
run() { local name=$1 v=$2 mode=$3 file=$4; shift 4; local x
  env -i PATH=/usr/local/bin:/usr/bin:/bin HOME="$W/own" TMPDIR="$W/own" PLANT_START="${PLANT_START:-main}" PLANT_MODE="$mode" PLANT_FILE="$file" ${PLANT_STOP:+PLANT_STOP=1} ${PLANT_LIST:+PLANT_LIST=1} \
    "$JDK/bin/java" ${JAVA_EXTRA:-} -XX:ErrorFile="$W/own/hs_err_$name.log" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$W/cls/$v" \
    NativeDomain --scratch "$W/own" --store "$W/store" --deny-read "$W/store" -- "$@" < /dev/null > "$W/own/$name.out" 2> "$W/own/$name.err" && x=0 || x=$?
  echo "-- $name ($v, PLANT_MODE=$mode): exit $x"; sed 's/^/   out| /' "$W/own/$name.out"; { grep -v '^domain: abi' "$W/own/$name.err" || true; } | sed 's/^/   err| /'
  EXIT=$x; OUT=$(cat "$W/own/$name.out"); ERR=$(cat "$W/own/$name.err"); }
CAT200='/usr/bin/bash -c "cat <&200 && echo READ-200 || echo NO-200"'; cat_n() { echo "cat <&$1 && echo READ-$1 || echo NO-$1"; }
SECRET=$W/store/secret
for v in $(cut -d' ' -f1 "$W/variants.txt"); do compile "$v"; done; echo "compiled: $(ls "$W/cls" | grep -vc javac) variants"
set +e; set +o pipefail   # from here run() records each exit itself and expect() judges; a display grep with no match must not end the script

echo "== (p1) on main's helper: another thread opens the denied file without O_CLOEXEC after the close; the command reads descriptor 200"
run p1-main main-after-close open200 "$SECRET" /usr/bin/bash -c "$(cat_n 200)"
expect "p1-main: the denied bytes reach the command" "DENIED BYTES READ-200" "$(echo $OUT)"
run p1-unshare unshare-after-close open200 "$SECRET" /usr/bin/bash -c "$(cat_n 200)"
expect "p1-unshare: the command has no descriptor 200" "NO-200" "$(echo $OUT)"
expect "p1-unshare: bash names it" "1" "$(grep -c '200: Bad file descriptor' "$W/own/p1-unshare.err")"

echo "== (p2b) on main's helper: another thread dup2s an outside file onto 1 after the close; the command echoes"
: > "$W/outside/p2b-main.txt"; run p2b-main main-after-close dup1 "$W/outside/p2b-main.txt" /usr/bin/bash -c 'echo reached'
expect "p2b-main: 'reached' lands in the outside file" "reached" "$(cat "$W/outside/p2b-main.txt")"
expect "p2b-main: the helper's own stdout is empty" "" "$OUT"
: > "$W/outside/p2b-unshare.txt"; run p2b-unshare unshare-after-close dup1 "$W/outside/p2b-unshare.txt" /usr/bin/bash -c 'echo reached'
expect "p2b-unshare: 'reached' on the helper's own stdout" "reached" "$OUT"
expect "p2b-unshare: the outside file stays empty" "" "$(cat "$W/outside/p2b-unshare.txt")"

echo "== the re-check's table after the unshare (p2b's thread acts after the close, before the re-check)"
: > "$W/outside/self.txt"; run recheck-self unshare-recheck-self dup1 "$W/outside/self.txt" /usr/bin/bash -c 'echo reached'
expect "recheck on /proc/self/fd: a false stop, exit 2 naming descriptor 1 (the leader's table is the old one)" "2 1" "$EXIT $(grep -c 'descriptor 1 is outside' "$W/own/recheck-self.err")"
: > "$W/outside/thread.txt"; run recheck-thread unshare-recheck-thread dup1 "$W/outside/thread.txt" /usr/bin/bash -c 'echo reached'
expect "recheck on /proc/thread-self/fd: exit 0, 'reached' on the helper's stdout" "0 reached" "$EXIT $OUT"
expect "recheck on /proc/thread-self/fd: the outside file stays empty" "" "$(cat "$W/outside/thread.txt")"

echo "== (p2a): the thread dup2s onto 1 after 'restrict self', before the close; main's helper and the form"
: > "$W/outside/p2a-main.txt"; run p2a-main main-after-restrict dup1 "$W/outside/p2a-main.txt" /usr/bin/bash -c 'echo reached'
expect "p2a-main: 'reached' lands in the outside file" "0 reached" "$EXIT $(cat "$W/outside/p2a-main.txt")"
: > "$W/outside/p2a-form.txt"; run p2a-form form-after-restrict dup1 "$W/outside/p2a-form.txt" /usr/bin/bash -c 'echo reached'
expect "p2a-form: the helper stops, exit 2 naming descriptor 1; the file stays empty" "2 1 " "$EXIT $(grep -c 'descriptor 1 is outside' "$W/own/p2a-form.err") $(cat "$W/outside/p2a-form.txt")"

echo "== the whole form (U): (p1), (p2b) after step 1; (p3) the exec'ing thread's own open before and after step 3"
run form-p1 form-after-close open200 "$SECRET" /usr/bin/bash -c "$(cat_n 200)"
expect "form-p1: the command has no descriptor 200" "0 NO-200" "$EXIT $(echo $OUT)"
: > "$W/outside/form-p2b.txt"; run form-p2b form-after-close dup1 "$W/outside/form-p2b.txt" /usr/bin/bash -c 'echo reached'
expect "form-p2b: 'reached' on the helper's stdout, the file empty" "0 reached " "$EXIT $OUT $(cat "$W/outside/form-p2b.txt")"
run form-own-before3 form-own-before3 none none /usr/bin/bash -c "$(cat_n 202)"
expect "form-p3 before step 3: step 3 closed the exec'ing thread's own descriptor" "0 NO-202" "$EXIT $(echo $OUT)"
run form-own-after3 form-own-after3 none none /usr/bin/bash -c "$(cat_n 202)"
expect "form-p3 after step 3: the exec'ing thread's own descriptor reaches the command (the claim's edge, U4)" "0 own bytes READ-202" "$EXIT $(echo $OUT)"

echo "== (p5), the reviewer's: a thread the EXEC'ING THREAD starts after step 1 (PLANT_START=warm: Thread.start warmed at main, no plant there)"
PLANT_START=warm run p5-after3 form-p5-after3 open201 "$W/own/own-file" /usr/bin/bash -c "$(cat_n 201)"
expect "started after step 3: the form's reading (it shares the table, so its descriptor reaches the command)" "0 own bytes READ-201" "$EXIT $(echo $OUT)"
PLANT_START=warm run p5-restrict form-p5-restrict open201 "$W/own/own-file" /usr/bin/bash -c "$(cat_n 201)"
expect "the domain alone (started after 'restrict self', before step 1): the thread runs, step 1 closes its descriptor" "0 1 NO-201" "$EXIT $(grep -c 'plant: opened' "$W/own/p5-restrict.err") $(echo $OUT)"
PLANT_START=warm run p5-nodomain form-p5-nodomain open201 "$W/own/own-file" /usr/bin/bash -c "$(cat_n 201)"
expect "the private table alone (no restrict, started after step 3): exit" "0" "$EXIT"
PLANT_START=warm PLANT_LIST=1 run p5-kept form-keep-p5-step1 open201 "$W/own/own-file" /usr/bin/bash -c "$(cat_n 201)"
expect "lib/modules kept, started after step 1: the thread runs; the exec'ing thread's table then holds its 201; step 3 closes it" "0 1 1 NO-201" \
  "$EXIT $(grep -c 'plant: opened' "$W/own/p5-kept.err") $(grep 'plantAct: /proc/thread-self/fd' "$W/own/p5-kept.err" | grep -c '\b201\b') $(echo $OUT)"
PLANT_START=warm run p5-kept-denied form-keep-p5-step1 open201 "$SECRET" /usr/bin/bash -c "$(cat_n 201)"
expect "lib/modules kept, the denied file: that thread is inside the domain (errno 13), nothing reaches" "0 1 NO-201" "$EXIT $(grep -c 'plant open: errno 13' "$W/own/p5-kept-denied.err") $(echo $OUT)"

echo "== why exit 139: the stop path and a class load after step 1, with class+load logging to stderr and the error file beneath the scratch"
PLANT_STOP=1 run stop-window form-stop-window none none /usr/bin/true
expect "a planted stop after step 1 (the re-check's failure path): exit" "2" "$EXIT"
PLANT_STOP=1 JAVA_EXTRA="-XX:+ErrorFileToStderr -Xlog:class+load,exceptions=info:stderr" run stop-window-log form-stop-window none none /usr/bin/true > /dev/null
echo "   exceptions logged after the stop: $(grep -c 'exceptions' "$W/own/stop-window-log.err"); report lines: $(grep -c '^# ' "$W/own/stop-window-log.err")"
echo "   last class+load lines before the end:"; grep 'class,load' "$W/own/stop-window-log.err" | tail -4 | sed 's/^/   | /'
echo "   error file: $(ls "$W/own"/hs_err_stop-window*.log 2>/dev/null | head -2 | tr '\n' ' ')"
for f in "$W/own"/hs_err_stop-window*.log; do [ -f "$f" ] || continue; grep -m1 '^# *SIGSEGV\|^# *Problematic\|^# *Internal Error\|^#  *[A-Z]' "$f" | head -3 | sed 's/^/   | /'; grep -A12 '^Native frames\|^Stack:' "$f" | head -16 | sed 's/^/   | /'; grep -A6 '^Java frames' "$f" | head -8 | sed 's/^/   | /'; break; done
JAVA_EXTRA="-Xlog:class+load:stderr" run load-control form-load-control none none /usr/bin/true > /dev/null
expect "the control: Exchanger loaded before step 1, exit" "0 1" "$EXIT $(grep -c 'loaded before step 1' "$W/own/load-control.err")"
grep 'Exchanger' "$W/own/load-control.err" | head -1 | sed 's/^/   | /' || true
JAVA_EXTRA="-Xlog:class+load:stderr" run load-window form-load-window none none /usr/bin/true > /dev/null
expect "the same load after step 1: exit (139 = SIGSEGV)" "139" "$EXIT"
grep 'Exchanger\|loaded in the window' "$W/own/load-window.err" | head -2 | sed 's/^/   | /'; grep 'class,load' "$W/own/load-window.err" | tail -2 | sed 's/^/   | /' || true
JAVA_EXTRA="-Xlog:class+load:stderr" run keep-modules form-keep-modules-load none none /usr/bin/true > /dev/null
expect "the same load after step 1 with the lib/modules descriptor kept: exit, loaded" "0 1" "$EXIT $(grep -c 'loaded in the window with lib/modules kept' "$W/own/keep-modules.err")"
grep 'keeping descriptor\|Exchanger' "$W/own/keep-modules.err" | head -2 | sed 's/^/   | /' || true
PLANT_START=warm mkdir -p "$W/store/bin"; printf '#!/usr/bin/bash\necho ran\n' > "$W/store/bin/denied.sh"; chmod +x "$W/store/bin/denied.sh"
run main-execve-fail main-plain none none "$W/store/bin/denied.sh"
expect "main's helper, execve refused by Landlock (the command in the denied store): the STOP line, then the exit" "1 139" "$(grep -c 'STOP: domain helper failed: java.io.IOException: execve: errno 13' "$W/own/main-execve-fail.err") $EXIT"
JAVA_EXTRA="-Xshare:off" run form-p1-noshare form-after-close open200 "$SECRET" /usr/bin/bash -c "$(cat_n 200)" > /dev/null
expect "the form's success path with -Xshare:off (no archived classes): exit" "0 NO-200" "$EXIT $(echo $OUT)"

echo "== the window's census on the form: tasks at step 1 and right before execve, 20 runs of /usr/bin/true"
same=0; differ=0; leader=0
for i in $(seq 1 20); do
  run census-$i form-census none none /usr/bin/true > /dev/null
  a=$(sed -n 's/^census step1: tasks \([0-9]*\),.*/\1/p' "$W/own/census-$i.err"); b=$(sed -n 's/^census exec: tasks \([0-9]*\),.*/\1/p' "$W/own/census-$i.err")
  [ -n "$a" ] && [ "$a" = "$b" ] && same=$((same+1)) || differ=$((differ+1))
  s=$(sed -n 's/^census step1: .*self \([0-9]*\), thread-self \([0-9]*\)\/task\/\([0-9]*\).*/\1 \3/p' "$W/own/census-$i.err"); set -- $s; [ "$1" = "$2" ] && leader=$((leader+1)) || true
done
grep -h '^census' "$W/own/census-1.err" | cut -c1-400 | sed 's/^/   /'
expect "census: runs whose task count at step 1 equals the count before execve" "20 0" "$same $differ"
expect "census: runs where the exec'ing thread is the leader" "0" "$leader"
echo; echo "BAD: $BAD"; [ "$BAD" = 0 ]

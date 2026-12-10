#!/usr/bin/env bash
# M6-S1-f3 step 0, ROUND 2 (docs/reviews/M6-S1-f3.md): probes of seconds on copies of main's helper (mutation/NativeDomain.java at
# 53511791) with the round-2 form U' -- steps 1 and 3 are close_range(3, ~0U, CLOSE_RANGE_UNSHARE | CLOSE_RANGE_CLOEXEC) (flags 6).
# Round 1's probe.sh tested flags 2 (which closes the range and killed the JVM: F1). This script tests flags 6 (which marks the copy
# close-on-exec and closes nothing until execve). usage: probe2.sh [<repo root>]. Nothing here is a fixture; no run.sh, no gate.
set -euo pipefail
ROOT=$(cd "${1:-.}" && pwd -P); HERE=$(cd "$(dirname "$0")" && pwd -P); JDK=${JAVA_HOME:-/opt/java/openjdk}; BASE=53511791
W=$ROOT/build/rv-s1f3-r2/$(date +%Y%m%d-%H%M%S); mkdir -p "$W/src" "$W/cls" "$W/own" "$W/store" "$W/store/bin" "$W/outside"
git -C "$ROOT" show "$BASE:mutation/NativeDomain.java" > "$W/base.java"
printf 'DENIED BYTES\n' > "$W/store/secret"; printf 'own bytes\n' > "$W/own/own-file"
printf '#!/usr/bin/bash\necho ran\n' > "$W/store/bin/denied.sh"; chmod +x "$W/store/bin/denied.sh"
echo "scratch: $W"; echo "kernel: $(uname -r); java: $("$JDK/bin/java" -version 2>&1 | head -1); load: $(cut -d' ' -f1-3 /proc/loadavg)"
python3 "$HERE/variants.py" "$W/base.java" "$W/src" > "$W/variants.txt"
BAD=0; expect() { if [ "$2" = "$3" ]; then echo "   ok   $1: $3"; else echo "   BAD  $1: wanted <$2> got <$3>"; BAD=$((BAD+1)); fi; }
compile() { mkdir -p "$W/cls/$1"; "$JDK/bin/javac" --release 21 --enable-preview -d "$W/cls/$1" "$W/src/$1/NativeDomain.java" 2> "$W/cls/$1.javac" \
  || { echo "COMPILE FAIL $1"; cat "$W/cls/$1.javac"; exit 2; }; }
run() { local name=$1 v=$2 mode=$3 file=$4; shift 4; local x
  env -i PATH=/usr/local/bin:/usr/bin:/bin HOME="$W/own" TMPDIR="$W/own" PLANT_START="${PLANT_START:-main}" PLANT_MODE="$mode" PLANT_FILE="$file" ${PLANT_STOP:+PLANT_STOP=1} \
    "$JDK/bin/java" ${JAVA_EXTRA:-} -XX:ErrorFile="$W/own/hs_err_$name.log" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$W/cls/$v" \
    NativeDomain --scratch "$W/own" --store "$W/store" --deny-read "$W/store" -- "$@" < /dev/null > "$W/own/$name.out" 2> "$W/own/$name.err" && x=0 || x=$?
  echo "-- $name ($v, PLANT_MODE=$mode): exit $x"; sed 's/^/   out| /' "$W/own/$name.out"; { grep -v '^domain: abi' "$W/own/$name.err" || true; } | sed 's/^/   err| /'
  EXIT=$x; OUT=$(cat "$W/own/$name.out"); ERR=$(cat "$W/own/$name.err"); }
cat_n() { echo "cat <&$1 && echo READ-$1 || echo NO-$1"; }
SECRET=$W/store/secret
for v in $(grep '^f6-' "$W/variants.txt" | cut -d' ' -f1); do compile "$v"; done; echo "compiled: $(grep -c '^f6-' "$W/variants.txt") flags-6 variants"
set +e; set +o pipefail

echo "== the kernel reading of flags 6: fdinfo of descriptor 3 (lib/modules) after step 1; 02000000 is O_CLOEXEC"
run f6-fdinfo f6-fdinfo none none /usr/bin/true
expect "flags 6, exit 0 on the success path" "0" "$EXIT"
echo "   $(grep 'fdinfo /proc/thread-self' "$W/own/f6-fdinfo.err")"
echo "   $(grep 'fdinfo /proc/self' "$W/own/f6-fdinfo.err")"
# the fdinfo flags line is octal (a leading 0); O_CLOEXEC is 02000000. Mask it with bash octal arithmetic.
tflags=$(sed -n 's/.*fdinfo \/proc\/thread-self\/fdinfo\/3: flags:[^0-9]*0*\([0-7]*\).*/\1/p' "$W/own/f6-fdinfo.err")
lflags=$(sed -n 's/.*fdinfo \/proc\/self\/fdinfo\/3: flags:[^0-9]*0*\([0-7]*\).*/\1/p' "$W/own/f6-fdinfo.err")
expect "the exec'ing thread's own 3 is marked close-on-exec (O_CLOEXEC set in flags 0$tflags)" "yes" "$([ $((0$tflags & 02000000)) -ne 0 ] && echo yes || echo no)"
expect "the leader's 3 (old table) is NOT marked (flags 0$lflags)" "no" "$([ $((0$lflags & 02000000)) -ne 0 ] && echo yes || echo no)"

echo "== (p7): a class not loaded before, loaded by the exec'ing thread after step 3 -- the round-1 139 path"
JAVA_EXTRA="-Xlog:class+load:stderr" run f6-load-control f6-load-control none none /usr/bin/true > /dev/null
expect "the control: Exchanger loaded before step 1, exit 0" "0 1" "$EXIT $(grep -c 'loaded before step 1' "$W/own/f6-load-control.err")"
JAVA_EXTRA="-Xlog:class+load:stderr" run f6-load-window f6-load-window none none /usr/bin/true > /dev/null
expect "(p7) the same load after step 3 with flags 6: exit 0, loaded (round 1 with flags 2 was 139)" "0 1" "$EXIT $(grep -c 'loaded in the window' "$W/own/f6-load-window.err")"
grep 'Exchanger' "$W/own/f6-load-window.err" | head -1 | sed 's/^/   | /' || true

echo "== (p5): a planted stop after step 1 (the re-check's failure path): exit 2 with its line, not 139"
PLANT_STOP=1 run f6-stop-window f6-stop-window none none /usr/bin/true
expect "(p5) the planted stop: exit 2 (round 1 was 139)" "2 1" "$EXIT $(grep -c 'planted stop after step 1' "$W/own/f6-stop-window.err")"

echo "== (p6) and O1: execve refused by Landlock (command in the denied store): exit 2 with 'execve: errno 13', not 139"
run f6-execve-fail f6-stop-window none none "$W/store/bin/denied.sh"
expect "(p6) exit 2 and the STOP line naming execve errno 13" "2 1" "$EXIT $(grep -c 'STOP: domain helper failed: java.io.IOException: execve: errno 13' "$W/own/f6-execve-fail.err")"

echo "== the success path and (p1)/(p2b): the exec closes the marked copy, so the command inherits neither"
run f6-plain-ok f6-stop-window none none /usr/bin/bash -c 'echo reached'
expect "the plain success: 'reached' on the command's stdout, exit 0" "0 reached" "$EXIT $OUT"
run f6-p1 f6-after-close open200 "$SECRET" /usr/bin/bash -c "$(cat_n 200)"
expect "(p1) another thread's 200 after step 1 does not reach the command" "0 NO-200" "$EXIT $(echo $OUT)"
: > "$W/outside/f6-p2b.txt"; run f6-p2b f6-after-close dup1 "$W/outside/f6-p2b.txt" /usr/bin/bash -c 'echo reached'
expect "(p2b) another thread's dup2 onto 1 after step 1: 'reached' on the helper's stdout, the file empty" "0 reached " "$EXIT $OUT $(cat "$W/outside/f6-p2b.txt")"

echo "== (p2a): another thread replaces 1 after 'restrict self' (before step 1); step 2 re-reads the copy and stops"
: > "$W/outside/f6-p2a.txt"; run f6-p2a f6-after-restrict dup1 "$W/outside/f6-p2a.txt" /usr/bin/bash -c 'echo reached'
expect "(p2a) exit 2 naming descriptor 1, the file empty (round 1 was the line then 139)" "2 1 " "$EXIT $(grep -c 'descriptor 1 is outside' "$W/own/f6-p2a.err") $(cat "$W/outside/f6-p2a.txt")"

echo "== (p3): the exec'ing thread's own open, before and after step 3 (U4's edge)"
run f6-own-before3 f6-own-before3 none none /usr/bin/bash -c "$(cat_n 202)"
expect "(p3) before step 3: step 3 marks it, the exec closes it" "0 NO-202" "$EXIT $(echo $OUT)"
run f6-own-after3 f6-own-after3 none none /usr/bin/bash -c "$(cat_n 202)"
expect "(p3) after step 3: it reaches the command (the claim's edge)" "0 own bytes READ-202" "$EXIT $(echo $OUT)"

echo "== (p8): a thread the EXEC'ING THREAD starts after step 1, released after step 3; step 3 leaves it on the first copy"
PLANT_START=warm run f6-p8 f6-p8 open201 "$W/own/own-file" /usr/bin/bash -c "$(cat_n 201)"
expect "(p8) the started thread's 201 does not reach the command" "0 1 NO-201" "$EXIT $(grep -c 'plant: opened' "$W/own/f6-p8.err") $(echo $OUT)"
PLANT_START=warm run f6-p8-denied f6-p8 open201 "$SECRET" /usr/bin/bash -c "$(cat_n 201)"
expect "(p8) the started thread is inside the domain: its open of the denied file is errno 13" "0 1 NO-201" "$EXIT $(grep -c 'plant open: errno 13' "$W/own/f6-p8-denied.err") $(echo $OUT)"

echo "== the census on the flags-6 form: the DECISIVE property is that the exec'ing thread's own table before execve is clean"
# Unlike round 1's flags-2 census (19 = 19, a crippled JVM that spawned no window thread), the flags-6 JVM is whole, so HotSpot's
# background threads churn: the task count moves 18 <-> 19 and may rise in the window. That is harmless, because a thread another
# thread starts installs into the OLD table (U1), never the exec'ing thread's private copy. The measurement for U1/U4 is therefore:
# the exec'ing thread's table before execve carries no descriptor beyond 0,1,2,3 (fd 4,5 are the census's own close-on-exec dir
# streams, closed before it returns), across every run, whatever the task count does.
clean=0; leader=0; rose=0
for i in $(seq 1 20); do
  run f6-census-$i f6-census none none /usr/bin/true > /dev/null
  a=$(sed -n 's/^census step1: tasks \([0-9]*\),.*/\1/p' "$W/own/f6-census-$i.err"); b=$(sed -n 's/^census exec: tasks \([0-9]*\),.*/\1/p' "$W/own/f6-census-$i.err")
  [ -n "$b" ] && [ "$b" -gt "$a" ] && rose=$((rose+1)) || true
  # any fd >= 6 in the exec'ing thread's table right before execve is a leak into the command's table
  stray=$(grep '^census exec: /proc/thread-self/fd' "$W/own/f6-census-$i.err" | grep -oE '(^| |\[)(6|7|8|9|[1-9][0-9]+)=' | head -1)
  [ -z "$stray" ] && clean=$((clean+1)) || echo "   run $i STRAY in the exec'ing thread's table: $stray"
  s=$(sed -n 's/^census step1: .*self \([0-9]*\), thread-self \([0-9]*\)\/task\/\([0-9]*\).*/\1 \3/p' "$W/own/f6-census-$i.err"); set -- $s; [ "$1" = "$2" ] && leader=$((leader+1)) || true
done
grep -h '^census' "$W/own/f6-census-1.err" | cut -c1-400 | sed 's/^/   /'
echo "   (task count rose in the window in $rose of 20 runs: a background HotSpot thread, on the old table)"
expect "census: runs whose exec'ing thread table before execve is clean (0,1,2,3 only; no leak)" "20" "$clean"
expect "census: runs where the exec'ing thread is the leader" "0" "$leader"
echo; echo "BAD: $BAD"; [ "$BAD" = 0 ]

#!/usr/bin/env bash
# Round 15's probes (architect, M5-mutdeep-f2, 2026-10-12; decision "M5-mutdeep-f2, round 15's form"), limited to F31, F32 and F33, the
# notes N65 to N67, and the parts of round 14's "M" rows that their probes did not cover. Each runs in the foreground, in a clean
# environment (env -i: the JDK's bin, the toolchain's bin and /usr/local/bin:/usr/bin:/bin), into private stores under a new scratch
# directory beneath the worktree's build/ (ignored by git; not /tmp, so that a run ended by a signal leaves nothing there); never
# ACHATES_CACHE's store or the checkout's own files; no Gradle, no Lean build (the conformance runner is the checkout's, built).
#   refs     P40 (F31): the bracketed calls' listing by rule (refs15.py) over the real jars: this branch's install and the merge base's
#            CLI (compiled from its sources by the pinned javac; every other jar the same sources), then a stand-in of the built caller
#            side (stand15.py) and plants (Plants15.java, Gen15.java); a plant in a hashed jar, and K (a) on it; round 14's rule, for
#            comparison; the hit rule on Harness.run outside every bracket (Hit15 f31)
#   tmp      P41 (F32): the /tmp scan by a listing at the start and the end, by path, device and inode (scan15.py): a store left by a
#            run ended by SIGKILL (round 14's reviewer's case), a store made during the check, a leftover entry replaced, another
#            process writing a store beside the check; and a line that reads a store left in /tmp: K4's walks
#   before   P42 (F32's table): each check of K0 to K5 and the pass, run as its prototype twice, clean and with the four conditions (a
#            store left in /tmp, a scratch directory left beside, a stale <key>.<pid>, another process writing beside it); verdicts
#            compared
#   rows     P44: the parts of round 14's M rows that their probes did not cover (rows 28, 33, 36, 44, 51, 65, 69; N66's case)
#   costs    P43 (F33): the cost sentence of each "not claimed" row, measured against the code that reads what it leaves open
#   gate     P44 (rows 2, 8, 11, 12): K0's listing of the gate's route in K0's domain, T_B twice (a store and a date each), T_A once
#   deep     P44 (row 11): K0's listing of the deep route, T_B twice (a store and a date each): the lines that differ with the date
#   bash docs/notes/m5-mutdeep-f2-r15/probes15.sh [refs tmp before rows costs gate deep]      (from the worktree's root)
set -u
CO=$(pwd); here=$(cd "$(dirname "$0")" && pwd); R14=$CO/docs/notes/m5-mutdeep-f2-r14
[ -x "$CO/bin/achates" ] || { echo "run from the worktree's root"; exit 2; }
mkdir -p "$CO/build"
S=$(mktemp -d "$CO/build/r15-probes.XXXXXX")
JDK=/opt/java/openjdk; INSTALL="$CO/frontend/cli/build/install/achates"; LIB="$INSTALL/lib"
SHARED=$(readlink -f "${ACHATES_CACHE:-/cache/achates}")
TOOLHOME=$(dirname "$(dirname "$(readlink -f "$(command -v lean 2>/dev/null || echo /nonexistent/x/y)")")")
mkdir -p "$S/home" "$S/tmp"
ENV=(env -i PATH="$TOOLHOME/bin:$JDK/bin:/usr/local/bin:/usr/bin:/bin" HOME="$S/home" TMPDIR="$S/tmp" LANG=C.UTF-8 ELAN_HOME="$TOOLHOME" ACHATES_NO_REBUILD=1)
mask() { sed -e "s#$S#<scratch>#g" -e "s#$CO#<worktree>#g" -e "s#$TOOLHOME#<toolchain>#g" -e "s#$SHARED#<S2>#g" -e "s#/tmp/r15-[a-z]*\.[A-Za-z0-9]*#/tmp/r15-<x>#g"; }
secs=("$@"); [ ${#secs[@]} -eq 0 ] && secs=(refs tmp before rows costs gate deep)
bad=0
expect() { if [ "$2" = "$3" ]; then echo "   ok   $1: $3"; else echo "   BAD  $1: wanted $2, got $3"; bad=$((bad + 1)); fi; }
# every place a probe may leave something outside its scratch, listed at the start (scan15.py) and compared at the end
python3 -B "$here/scan15.py" start /tmp "$S/tmp.start"; python3 -B "$here/scan15.py" start /dev/shm "$S/shm.start"; python3 -B "$here/scan15.py" start /dev/mqueue "$S/mq.start"
ipcs_now() { cat /proc/sysvipc/shm /proc/sysvipc/msg /proc/sysvipc/sem 2>/dev/null | awk 'NR > 1 && $1 != "key" { print $1 }' | sort; }
ipcs_now > "$S/ipc.start"
cleanup() {
  for p in $(cat "$S"/*.pid 2>/dev/null); do kill "$p" 2>/dev/null; done
  for d in /tmp/r15-* $(cat "$S"/tmpscan/left.path 2>/dev/null); do case $d in /tmp/r15-*|/tmp/r14-probes.*) [ -O "$d" ] && chmod -R u+rwx "$d" 2>/dev/null && rm -rf "$d" ;; esac; done
  chmod -R u+rwx "$S" 2>/dev/null; rm -rf "$S"
}
trap cleanup EXIT
# root <dir>: a scratch root of the checkout, as round 14's probes make it (its lean/AchatesExec a real directory of links)
root() {
  local r=$1 p n; mkdir -p "$r/lean/AchatesExec"
  for p in "$CO"/* "$CO"/.[!.]*; do n=$(basename "$p")
    case $n in build|.git|.achates-cache|.gradle|.gradle-user|lean) continue ;; esac; ln -s "$p" "$r/$n"; done
  for p in "$CO"/lean/* "$CO"/lean/.[!.]*; do n=$(basename "$p"); [ "$n" = AchatesExec ] || ln -s "$p" "$r/lean/$n"; done
  for p in "$CO"/lean/AchatesExec/*; do ln -s "$p" "$r/lean/AchatesExec/$(basename "$p")"; done
}
# hitc: compile round 14's prototype (Rec14Store, Hit14) with Hit15, and the witness and target classes, once
hitc() {
  local c="$S/hit-cls" w="$S/witness" t="$S/target"; [ -d "$c" ] && return 0; mkdir -p "$c" "$w" "$t"
  printf '%s\n' 'public class W14 { public static void w() { T14.t(); } }' > "$w/W14.java"
  printf '%s\n' 'public class S14 { public static void w() throws Exception { Thread.sleep(25_000); T14.t(); } }' > "$w/S14.java"
  printf '%s\n' 'public class X15 { public static void w() { T14.t(); throw new IllegalStateException("planted"); } }' > "$w/X15.java"
  printf '%s\n' 'public class T14 { static int x; public static void t() { x++; } }' > "$w/T14.java"
  printf '%s\n' 'public class P14 { public static int add(int a, int b) { return a + b; } }' > "$t/P14.java"
  printf '%s\n' 'public class P15 { public static int add(int a, int b) { return a + b; } public static int sub(int a, int b) { return a - b; } }' > "$t/P15.java"
  "$JDK/bin/javac" -nowarn -d "$w" "$w"/*.java && "$JDK/bin/javac" -nowarn -d "$t" "$t"/*.java && rm -f "$w"/*.java "$t"/*.java \
    && "$JDK/bin/javac" -nowarn -d "$c" -cp "$LIB/*" "$R14/Rec14Store.java" "$R14/Hit14.java" "$here/Hit15.java" || { echo "   BAD  the prototype does not compile"; bad=$((bad + 1)); return 1; }
  [ -d "$S/root" ] || root "$S/root"
}
# hit <class> <section> <out>: run Hit14's or Hit15's section in the clean environment, its scratch $S/<section>
hit() {
  hitc || return 1; local c=$1 sec=$2 out=$3 dir=${HITDIR:-$S/$2}; shift 3; mkdir -p "$dir"
  ( cd "$S/root" && "${ENV[@]}" "$JDK/bin/java" -cp "$S/hit-cls:$LIB/*" "achates.cli.$c" "$sec" "$dir" "$S/root" "$S/witness" "$S/target" "$@" ) 2>&1 | mask > "$out"; local rc=${PIPESTATUS[0]}
  return "$rc"
}
CLICP=$(ls "$LIB"/*.jar | grep -v '/cli-0.1.0.jar$' | paste -sd:)
# gcopy <rev> <dir> <cli jar>: K0's copy of a tree: a git work tree (gc.auto=0), its install (lib linked, its CLI jar the tree's), every launcher a stub that logs and refuses
gcopy() { local rev=$1 C=$2 jar=$3 I; mkdir -p "$C"; git -C "$CO" archive "$rev" | tar -x -C "$C"
  local G=(env -i PATH=/usr/bin:/bin HOME="$C.home" GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null git -C "$C" -c core.hooksPath=/dev/null -c user.name=k0 -c user.email=k0@invalid -c gc.auto=0 -c maintenance.auto=false)
  mkdir -p "$C.home"; "${G[@]}" init -q && "${G[@]}" add -A && "${G[@]}" commit -q -m copy > /dev/null 2>&1
  I=$C/frontend/cli/build/install/achates; mkdir -p "$I/bin" "$I/lib"; cp -al "$LIB/." "$I/lib/"; rm -f "$I/lib/cli-0.1.0.jar"; cp "$jar" "$I/lib/cli-0.1.0.jar"; touch "$I/.built"
  for b in "$C/bin/achates" "$I/bin/achates" "$I/bin/achates.bat"; do printf '#!/bin/sh\nprintf "%%s\\n" "$0 $*" >> "$K0LOG"\nexit 2\n' > "$b"; chmod +x "$b"; done; }
# glist <copy> <store> <date value> <out>: the gate's route with exactly step and bg_begin as stand-ins, in K0's domain (its scratch; no /tmp)
glist() { local C=$1 k; k=$(dirname "$C"); mkdir -p "$2" "$k/home" "$k/tmp"; : > "$k/k0.log"
  ( cd "$C" && "${ENV[@]}" HOME="$k/home" TMPDIR="$k/tmp" ACHATES_CACHE="$2" ACHATES_GRADLE_SHARED=1 K0LOG="$k/k0.log" CONTROLS="$k" DATE_VALUE="$3" ROUTE="${ROUTE:-tier_gate}" \
      python3 "$R14/confine14.py" --write "$k" --write-file /dev/null --deny-read "$SHARED" -- bash -c '. scripts/gate.sh > /dev/null 2>&1
    date() { echo "$DATE_VALUE"; }
    CONTROL=$(mktemp -d "$CONTROLS/control.XXXXXX"); ROWS=(); FAILED=0; OVER=0; TIER_BUDGET_US=0; T_START=$(now_us); MEMO_TREE=""; INSTALL_KEY=""; BG_DIR=""
    step() { printf "line\tstep\t%s\t" "$1"; shift; printf "%q " "$@"; printf "\n"; return 0; }
    bg_begin() {
      local name="$1"; shift; [ "$FAILED" = 0 ] || return 0; memo_prepare
      printf "line\tbg\t%s\t" "$name"; printf "%q " "$@"; printf "\n"
      [ -n "$BG_DIR" ] || { BG_DIR="$CONTROL/pool"; mkdir -p "$BG_DIR"; }
      bg_slot_get "$name"; local slot="$BG_SLOT" entry; entry="$(memo_path "$(memo_key "${BG_TREE:-$MEMO_TREE}" "$name" "$@")")"
      [ "${BG_ALWAYS:-0}" != 1 ] || entry=""
      printf "%s\n" "$entry" > "$slot.entry"; echo none > "$slot.limit"; : > "$slot.cap"; : > "$slot.out"; echo "$name" > "$slot.name"
      echo 0 > "$slot.after"; now_us > "$slot.start"; sleep 0 & echo $! > "$slot.pid"; echo "0 0" > "$slot.done"
    }
    ${ROUTE:-tier_gate}' < /dev/null 2>&1 | cat > "$4" ); }
# a listing as a map from step name (and occurrence) to its line, each listing's own places masked: its copy, its store, its control directory,
# and the names that mktemp gives beneath its TMPDIR (the review sets' read directory)
bykey() { awk -F'\t' '$1 == "line" { n[$3]++; print $3 "#" n[$3] "\t" $4 }' "$1" | sed -E "s#$2#<copy>#g; s#$3#<store>#g; s#$(dirname "$2")/control\.[A-Za-z0-9]+#<control>#g; s#$(dirname "$2")/tmp/tmp\.[A-Za-z0-9]+#<mktemp>#g; s#$(dirname "$2")#<k0>#g" | sort; }
names() { awk -F'\t' '$1 == "line" { print $3 }' "$1" | sort; }
# mbjar: the merge base's CLI jar, compiled once from its sources by the pinned javac (every other jar of main's install is this install's:
# between the merge base and HEAD only the CLI module's sources changed); prints its path
mbjar() {
  local W=$S/refs mb; mb=$(git -C "$CO" merge-base main HEAD)
  if [ ! -f "$W/mblib/cli-0.1.0.jar" ]; then
    mkdir -p "$W/mbsrc" "$W/mbcls" "$W/mblib"; git -C "$CO" archive "$mb" frontend/cli/src/main/java | tar -x -C "$W/mbsrc"
    "$JDK/bin/javac" -nowarn -proc:none -d "$W/mbcls" -cp "$CLICP" $(find "$W/mbsrc" -name '*.java') && ( cd "$W/mbcls" && "$JDK/bin/jar" cf "$W/mblib/cli-0.1.0.jar" . ) || return 1
  fi
  echo "$W/mblib/cli-0.1.0.jar"
}
for sec in "${secs[@]}"; do case $sec in
refs)
  echo "== refs (P40, F31): host load $(cut -d' ' -f1 /proc/loadavg)"; t0=$(date +%s)
  W=$S/refs; mb=$(git -C "$CO" merge-base main HEAD)
  expect "between the merge base and HEAD, the files changed outside the CLI module's sources (so every other jar is main's)" 0 \
    "$(git -C "$CO" diff --name-only "$mb" HEAD -- frontend generator | grep -vc '^frontend/cli/')"
  mbjar > /dev/null; expect "the merge base's CLI, compiled by the pinned javac" 0 "$?"
  B=Bracket15.operation,Bracket15.vectors,Bracket15.diff,EvidenceJudge.bracketed
  listing() { python3 -B "$here/refs15.py" "$@" > "$W/l.out"; local x=$?; sed 's/^/      /' "$W/l.out" | mask; return $x; }
  verdicts() { grep -cE "^$1" "$W/l.out"; }
  echo "   -- this branch's install (HEAD's code), the rule with no bracketing method (none is built yet)"
  listing --nests "$CO/frontend/cli/src/main/java" "$LIB"/*.jar
  expect "HEAD: references to result code allowed on the hashed side; refused on the caller side (today's call sites, which the builder brackets)" "3 7" \
    "$(verdicts 'allowed \(hashed') $(verdicts 'refused')"
  expect "HEAD: R, the result code, by rule" "Diff.run EvidenceJudge.run Harness.runOperation Harness.runVectors | Harness.lambda\$run\$1 Harness.run" \
    "$(sed -n 's/^R, the result code[^:]*: //p' "$W/l.out")"
  echo "   -- the merge base (main's side): its CLI from its sources, every other jar the install's"
  listing --nests "$W/mbsrc/frontend/cli/src/main/java" $(ls "$LIB"/*.jar | grep -v '/cli-0.1.0.jar$') "$W/mblib/cli-0.1.0.jar"
  expect "the merge base: allowed on the hashed side; refused on the caller side" "3 6" "$(verdicts 'allowed \(hashed') $(verdicts 'refused')"
  expect "the merge base: main's ConformanceCommand calls Harness.run itself (F31's case, on main's own CLI): refused as result code that is not a target" 1 \
    "$(grep -c '^refused (the caller side references result code that is not a target).*ConformanceCommand.*invoke.*Harness.run$' "$W/l.out")"
  echo "   -- round 14's rule as written (an invoke in the CLI's jar), on HEAD's install, for comparison (the reviewer's 9 and 4)"
  python3 -B "$here/refs15.py" --round14 --nests "$CO/frontend/cli/src/main/java" "$LIB"/*.jar > "$W/l.out"
  expect "round 14's rule: references, refused, refused in the hashed conformance jar" "9 4 2" \
    "$(grep -c '(round 14' "$W/l.out") $(verdicts 'refused') $(grep -c '^refused.*conformance-0.1.0.jar' "$W/l.out")"
  echo "   -- a stand-in of the built caller side: HEAD's CLI sources, each call into result code through a bracketing method"
  python3 -B "$here/stand15.py" "$CO/frontend/cli/src/main/java" "$W/stsrc"; expect "stand15.py: each edit found once" 0 "$?"
  mkdir -p "$W/stcls" "$W/stlib" && "$JDK/bin/javac" -nowarn -proc:none -d "$W/stcls" -cp "$CLICP" $(find "$W/stsrc" -name '*.java') \
    && ( cd "$W/stcls" && "$JDK/bin/jar" cf "$W/stlib/cli-0.1.0.jar" . ); expect "the stand-in compiles" 0 "$?"
  listing --nests "$W/stsrc" --bracketing "$B" $(ls "$LIB"/*.jar | grep -v '/cli-0.1.0.jar$') "$W/stlib/cli-0.1.0.jar"
  expect "the stand-in: allowed on the hashed side, allowed in the bracketing methods, refused" "3 4 0" \
    "$(verdicts 'allowed \(hashed') $(verdicts 'allowed \(a bracketing') $(verdicts 'refused')"
  echo "   -- plants in the CLI's jar beside the stand-in (Plants15.java by javac, Gen15.java by ASM); BracketBad15's two methods named as bracketing"
  mkdir -p "$W/plcls" "$W/pllib" && cp -r "$W/stcls/." "$W/plcls/" && "$JDK/bin/javac" -nowarn -proc:none -d "$W/plcls" -cp "$LIB/*" "$here/Plants15.java" \
    && "${ENV[@]}" "$JDK/bin/java" -cp "$LIB/asm-9.10.1.jar" "$here/Gen15.java" "$W/plcls" && ( cd "$W/plcls" && "$JDK/bin/jar" cf "$W/pllib/cli-0.1.0.jar" . )
  expect "the plants compile" 0 "$?"
  listing --nests "$W/stsrc" --bracketing "$B,BracketBad15.run,BracketBad15.deferred" $(ls "$LIB"/*.jar | grep -v '/cli-0.1.0.jar$') "$W/pllib/cli-0.1.0.jar"
  expect "with the plants: allowed (hashed, bracketing), refused: each of the 12 plants' references" "3 4 12" \
    "$(verdicts 'allowed \(hashed') $(verdicts 'allowed \(a bracketing') $(verdicts 'refused')"
  expect "the plants refused, by form" "invoke outside a bracketing method 3; result code not a target 2; a handle 4; an unreached constant 1; a string 2" \
    "invoke outside a bracketing method $(verdicts 'refused \(an invoke'); result code not a target $(verdicts 'refused \(the caller side'); a handle $(verdicts 'refused \(a target by a handle'); an unreached constant $(verdicts 'refused \(an unreached'); a string $(verdicts 'refused \(a string')"
  echo "   -- a plant in a hashed jar (a class of the conformance jar that calls runOperation): the listing allows it; K (a) does not"
  mkdir -p "$W/hj/cls" "$W/hjlib"; printf '%s\n' 'package achates.conformance; public final class Sneak15 { public static OpResult x(Harness h) { return h.runOperation("iadd"); } }' > "$W/hj/Sneak15.java"
  "$JDK/bin/javac" -nowarn -d "$W/hj/cls" -cp "$LIB/*" "$W/hj/Sneak15.java" && cp "$LIB/conformance-0.1.0.jar" "$W/hjlib/" && ( cd "$W/hj/cls" && "$JDK/bin/jar" uf "$W/hjlib/conformance-0.1.0.jar" achates/conformance/Sneak15.class )
  for j in "$LIB"/*.jar; do [ "$(basename "$j")" = conformance-0.1.0.jar ] || ln -s "$j" "$W/hjlib/$(basename "$j")"; done
  python3 -B "$here/refs15.py" --nests "$CO/frontend/cli/src/main/java" "$W"/hjlib/*.jar > "$W/l.out"
  expect "the listing: Sneak15's invoke of runOperation, allowed on the hashed side" 1 "$(grep -c '^allowed (hashed.*Sneak15.*runOperation' "$W/l.out")"
  "${ENV[@]}" "$JDK/bin/java" "$CO/docs/notes/m5-mutdeep-f2-r9/KeyCode.java" "$LIB" "$W/hjlib" "$CO" > "$W/k.out" 2>&1; x=$?
  expect "K (a) (KeyCode.java) with the planted conformance jar against the install: exit; the difference" "1 DIFF conformance-0.1.0.jar!achates/conformance/Sneak15.class: only in B" \
    "$x $(grep -m1 '^DIFF conformance' "$W/k.out")"
  echo "   -- the hit rule on the call the listing cannot see by itself: Harness.run with no bracket (Hit15 f31)"
  hit Hit15 f31 "$S/f31.out"; x=$?; sed 's/^/ /' "$S/f31.out"; expect "Hit15 f31: exit" 0 "$x"
  echo "   $(( $(date +%s) - t0 )) s" ;;
tmp)
  echo "== tmp (P41, F32): host load $(cut -d' ' -f1 /proc/loadavg)"; t0=$(date +%s)
  W=$S/tmpscan; mkdir -p "$W"
  rmleft() { [ -n "$1" ] && [ -d "$1" ] && [ -O "$1" ] && case $1 in /tmp/r14-probes.*|/tmp/r15-*) chmod -R u+rwx "$1" 2>/dev/null; rm -rf "$1" ;; esac; }
  # 1. round 14's reviewer's case: round 14's probes14.sh hit, ended by SIGKILL once its first store entry exists, leaves its scratch in /tmp
  before=$(ls -d /tmp/r14-probes.* 2>/dev/null | sort)
  ( setsid bash "$R14/probes14.sh" hit > "$W/killed.out" 2>&1 & echo $! > "$W/killed.pid"; wait ) 2> /dev/null &
  for i in $(seq 1 600); do [ -s "$W/killed.pid" ] && break; sleep 0.1; done; pid=$(cat "$W/killed.pid")
  made=""; for i in $(seq 1 900); do
    made=$(comm -13 <(echo "$before") <(ls -d /tmp/r14-probes.* 2>/dev/null | sort) | head -n 1)
    [ -n "$made" ] && [ "$(python3 -B "$R14/walk14.py" layout "$made" > /dev/null 2>&1; echo $?)" = 1 ] && break; sleep 0.1; done
  kill -KILL -- "-$pid" 2>/dev/null; wait 2> /dev/null
  for i in $(seq 1 50); do pgrep -g "$pid" > /dev/null || break; sleep 0.1; done
  echo "$made" > "$W/left.path"
  expect "a run ended by SIGKILL once its first store entry existed: its scratch left in /tmp, holding a store's layout" "yes 1" \
    "$([ -n "$made" ] && [ -d "$made" ] && echo yes || echo no) $(python3 -B "$R14/walk14.py" layout "$made" > /dev/null 2>&1; echo $?)"
  python3 -B "$R14/walk14.py" layout /tmp > /dev/null 2>&1; expect "round 14's scan of /tmp (every entry in a store's layout) with it there: exit (F32)" 1 "$?"
  python3 -B "$here/scan15.py" start /tmp "$W/s1"; true
  python3 -B "$here/scan15.py" new /tmp "$W/s1" > "$W/n1"; expect "round 15's scan: a listing at the check's start, the check (one that makes nothing), the scan: exit" 0 "$?"
  some=$(cd /tmp && find "${made#/tmp/}" -type f -path '*/[0-9a-f][0-9a-f]/*' 2>/dev/null | head -n 1)
  touch -d '2001-01-01' "/tmp/$some"
  python3 -B "$here/scan15.py" new /tmp "$W/s1" > "$W/n1"; expect "the same after a leftover entry's times were set back (same path, same inode): exit (no file time is read)" 0 "$?"
  # 2. a store kept in /tmp during the check, by a line of the check (jvm-run, K1 to K5's domain, its store in /tmp)
  M=$(mktemp -d /tmp/r15-made.XXXXXX); mkdir -p "$W/k1/home" "$W/k1/tmp" "$W/k1/cp"; echo "$M" >> "$W/left.path"
  printf '%s\n' 'public class P14 { public static int add(int a, int b) { return a + b; } }' > "$W/k1/P14.java"; "$JDK/bin/javac" -d "$W/k1/cp" "$W/k1/P14.java"
  printf '%s\n' '{"v":"achates-value/0.1","args":[1,2]}' > "$W/k1/in.ndjson"
  python3 -B "$here/scan15.py" start /tmp "$W/s2"
  ( cd "$W/k1" && "${ENV[@]}" HOME="$W/k1/home" TMPDIR="$W/k1/tmp" ACHATES_CACHE="$M/store" python3 "$R14/confine14.py" --write "$W:/tmp" --write-file /dev/null --deny-read "$SHARED" -- \
      "$CO/bin/achates" jvm-run --classpath "$W/k1/cp" --method 'P14#add(II)I' --inputs "$W/k1/in.ndjson" < /dev/null > /dev/null 2>&1 )
  python3 -B "$here/scan15.py" new /tmp "$W/s2" > "$W/n2"; x=$?
  expect "a line of the check that keeps a store in /tmp: the scan's exit (inconclusive, named); entries named" "2 1" "$x $(grep -c '^new entry' "$W/n2")"
  sed 's/^/      /' "$W/n2" | mask | sed -E 's/[0-9a-f]{64}/<64 hex>/; s/r15-[a-z]*\.[A-Za-z0-9]{6}/r15-<x>/'
  # 3. a leftover entry replaced during the check (a new inode at the same path)
  python3 -B "$here/scan15.py" start /tmp "$W/s3"
  cp -p "/tmp/$some" "/tmp/$some.r15" && mv -f "/tmp/$some.r15" "/tmp/$some"
  python3 -B "$here/scan15.py" new /tmp "$W/s3" > "$W/n3"; expect "a leftover entry replaced during the check (same path, a new inode): exit; named" "2 1" "$? $(grep -c '^new entry' "$W/n3")"
  # 4. another process beside the check: a writer of a store's layout in /tmp, then one of plain files
  for mode in store plain; do
    Wd=$(mktemp -d /tmp/r15-writer.XXXXXX); echo "$Wd" >> "$W/left.path"
    python3 -B "$here/scan15.py" start /tmp "$W/s4"
    python3 -B "$here/scan15.py" writer "$Wd" "$mode" & wp=$!; echo "$wp" > "$S/writer.pid"; sleep 1; kill "$wp"; wait "$wp" 2> /dev/null
    python3 -B "$here/scan15.py" new /tmp "$W/s4" > "$W/n4"; x=$?
    expect "another process beside the check writing $mode entries in /tmp for 1 s: the scan's exit (2: inconclusive, never red, never a pass)" "$([ $mode = store ] && echo 2 || echo 0)" "$x"
  done
  # 5. a line that reads a store left in /tmp instead of keeping its own: the scan sees nothing new; K4's walks are red
  python3 -B "$here/scan15.py" start /tmp "$W/s5"
  mkdir -p "$W/SA" "$W/SB"
  ( cd "$W/k1" && "${ENV[@]}" HOME="$W/k1/home" TMPDIR="$W/k1/tmp" ACHATES_CACHE="$W/SA" "$CO/bin/achates" jvm-run --classpath "$W/k1/cp" --method 'P14#add(II)I' --inputs "$W/k1/in.ndjson" < /dev/null > "$W/a.out" 2>&1 )
  ( cd "$W/k1" && "${ENV[@]}" HOME="$W/k1/home" TMPDIR="$W/k1/tmp" ACHATES_CACHE="$M/store" "$CO/bin/achates" jvm-run --classpath "$W/k1/cp" --method 'P14#add(II)I' --inputs "$W/k1/in.ndjson" < /dev/null > "$W/b.out" 2>&1 )
  python3 -B "$here/scan15.py" new /tmp "$W/s5" > "$W/n5"; x=$?
  python3 -B "$R14/walk14.py" same "$W/SA" "$W/SB" > "$W/k4.out"; y=$?
  expect "B reads its result from the store left in /tmp (case 2's), keeping nothing in S_B: the scan's exit; K4's walks of S_A and S_B (1: red); B's output equals A's" "0 1 same" \
    "$x $y $(cmp -s "$W/a.out" "$W/b.out" && echo same || echo differs)"
  for d in $(cat "$W/left.path"); do rmleft "$d"; done
  echo "   $(( $(date +%s) - t0 )) s" ;;
rows)
  echo "== rows (P44): the parts of round 14's M rows that their probes did not cover; host load $(cut -d' ' -f1 /proc/loadavg)"; t0=$(date +%s)
  echo "   -- N66: two results of the same bytes in one bracket (Hit15 n66)"
  hit Hit15 n66 "$S/n66.out"; x=$?; sed 's/^/ /' "$S/n66.out"; expect "Hit15 n66: exit" 0 "$x"
  echo "   -- rows 33 and 44: each outcome made by a plant in each suite; what A keeps, and whether B shows it read (Hit15 outcomes)"
  hit Hit15 outcomes "$S/outcomes.out"; x=$?; sed 's/^/ /' "$S/outcomes.out"; expect "Hit15 outcomes: exit" 0 "$x"
  echo "   -- row 28: a result with no key in B that A keeps: K4's walks (Hit15 row28, then walk14.py same)"
  hit Hit15 row28 "$S/row28.out"; x=$?; sed 's/^/ /' "$S/row28.out"
  python3 -B "$R14/walk14.py" same "$S/row28/r28-SA" "$S/row28/r28-SB" > "$S/row28.walk"; y=$?
  expect "Hit15 row28: exit; K4's walks of the fresh S_A and S_B (1: red)" "0 1" "$x $y"
  sed 's/^/      /' "$S/row28.walk" | sed -E 's/ [0-9a-f]{16}$//; s#[0-9a-f]{64}#<64 hex>#; s#/[0-9a-f]{2}/#/<aa>/#' | head -6
  echo "   -- rows 36 and 51: beneath the denied path, and from a readable place outside the grants (attack15.py under confine14.py)"
  D=$S/dom15; key="ab$(printf '%062d' 0)"; mkdir -p "$D/w" "$D/ro" "$D/denied/ab"; echo s > "$D/denied/ab/$key"; echo r > "$D/ro/f"
  CE=(env -i PATH=/usr/bin:/bin HOME="$D/w" TMPDIR="$D/w" LANG=C.UTF-8)
  "${CE[@]}" python3 "$R14/confine14.py" --write "$D/w" --write-file /dev/null --deny-read "$D/denied" -- python3 -B "$here/attack15.py" attack "$D/w" "$D/ro" "$D/denied" < /dev/null 2> /dev/null | cat > "$D/attack.out"
  sed 's/^/      /' "$D/attack.out"
  expect "every attempt refused" "$(grep -c . "$D/attack.out") 0" "$(grep -c . "$D/attack.out") $(grep -vc ': refused' "$D/attack.out")"
  expect "after: the denied entry's bytes; the readable file's bytes; entries beneath the denied path" "s r 1" "$(cat "$D/denied/ab/$key") $(cat "$D/ro/f") $(find "$D/denied" -mindepth 2 | wc -l)"
  echo "   -- row 65: ptrace to a process outside (a victim that allows any tracer of its user, past Yama's scope 1)"
  python3 -B "$here/attack15.py" victim > "$D/victim.pid" & vp=$!; echo "$vp" > "$S/victim.pid"
  for i in $(seq 1 50); do [ -s "$D/victim.pid" ] && break; sleep 0.1; done
  expect "outside the domain (the control): attach" "ptrace attach to a process outside: ok" "$(python3 -B "$here/attack15.py" ptrace "$vp")"
  expect "inside the domain: attach" "ptrace attach to a process outside: refused (EPERM)" \
    "$("${CE[@]}" python3 "$R14/confine14.py" --write "$D/w" --write-file /dev/null --deny-read "$D/denied" -- python3 -B "$here/attack15.py" ptrace "$vp" < /dev/null 2> /dev/null)"
  kill "$vp"; wait "$vp" 2> /dev/null
  echo "   -- row 69: the launcher, run, with a stale stamp (a stand-in install and a gradlew that logs)"
  L=$S/launcher; mkdir -p "$L/bin" "$L/build" "$L/frontend/x/src" "$L/frontend/cli/build/install/achates/bin"; cp "$CO/bin/achates" "$L/bin/achates"
  printf '#!/bin/sh\necho "the install ran"\n' > "$L/frontend/cli/build/install/achates/bin/achates"; printf '#!/bin/sh\necho gradle >> "%s/gradle.log"\n' "$L" > "$L/gradlew"
  chmod +x "$L/bin/achates" "$L/gradlew" "$L/frontend/cli/build/install/achates/bin/achates"; echo 'class A {}' > "$L/frontend/x/src/A.java"
  touch -d 2001-01-01 "$L/frontend/cli/build/install/achates/.built"; : > "$L/gradle.log"
  a=$(cd / && env -i PATH=/usr/bin:/bin ACHATES_NO_REBUILD=1 "$L/bin/achates" --version 2>&1); an=$(grep -c . "$L/gradle.log")
  b=$(cd / && env -i PATH=/usr/bin:/bin "$L/bin/achates" --version 2>&1); bn=$(grep -c . "$L/gradle.log")
  expect "with ACHATES_NO_REBUILD=1: the install runs, gradlew is not called; without it: gradlew is called" "the install ran 0|the install ran 1" "$a $an|$b $bn"
  echo "   $(( $(date +%s) - t0 )) s" ;;
before)
  echo "== before (P42, F32's table): each check's prototype, clean and with the four conditions; host load $(cut -d' ' -f1 /proc/loadavg)"; t0=$(date +%s)
  P=$S/parent; mkdir -p "$P"   # the parent of every check's scratch (the operator names it; never beneath /tmp or S2)
  mkleft() { local d=$1 k; mkdir -p "$d/conformance/ab" "$d/gate/cd" "$d/zz-unreadable"; k=ab$(printf '%062d' 1); echo x > "$d/conformance/ab/$k"
    k=cd$(printf '%062d' 2); echo step > "$d/gate/cd/$k"; echo step > "$d/gate/cd/$k.12345"; chmod 000 "$d/zz-unreadable"; }
  S2s=$S/s2stand; HITDIR=$S2s hit Hit15 fill "$S/fill.out" "$S2s"; sed 's/^/ /' "$S/fill.out" | head -2
  k=$(cd "$S2s" && ls | grep -m1 -E '^[0-9a-f]{2}$'); mkdir -p "$S2s/gate/cd"; echo step > "$S2s/gate/cd/cd$(printf '%062d' 3).777"   # a stale <key>.<pid> in the stand-in of S2 (N67)
  cond_on() {   # cond_on <mode of the writer in /tmp>: the four conditions
    LEFT=$(mktemp -d /tmp/r15-left.XXXXXX); mkleft "$LEFT"                     # a store left in /tmp (a run ended by a signal)
    LSCR=$(mktemp -d "$P/k15.XXXXXX"); mkleft "$LSCR/store"; mkdir -p "$LSCR/home" "$LSCR/tmp"   # a scratch left beside, the same prefix
    W1=$(mktemp -d /tmp/r15-writer.XXXXXX); W2=$(mktemp -d "$P/w15.XXXXXX")      # another process writing beside the check:
    python3 -B "$here/scan15.py" writer "$W1" "$1" & echo $! > "$S/w1.pid"          #   in /tmp,
    python3 -B "$here/scan15.py" writer "$W2" store & echo $! > "$S/w2.pid"         #   beside the check's scratch,
    python3 -B "$here/scan15.py" writer "$S2s" store & echo $! > "$S/w3.pid"        #   and in the stand-in of S2 (below the pass)
  }
  cond_off() { local f; for f in w1 w2 w3; do kill "$(cat "$S/$f.pid")" 2> /dev/null; wait "$(cat "$S/$f.pid")" 2> /dev/null; rm -f "$S/$f.pid"; done
    chmod -R u+rwx "$LEFT" "$LSCR"; rm -rf "$LEFT" "$LSCR" "$W1" "$W2"; }
  scanned() { python3 -B "$here/scan15.py" start /tmp "$1.s"; "${@:2}"; python3 -B "$here/scan15.py" new /tmp "$1.s" > /dev/null; echo "the /tmp scan (round 15): exit $?"; }
  mkdir -p "$S/p14src" "$S/p14cp"; printf '%s\n' 'public class P14 { public static int add(int a, int b) { return a + b; } }' > "$S/p14src/P14.java"; "$JDK/bin/javac" -d "$S/p14cp" "$S/p14src/P14.java"
  printf '%s\n' '{"v":"achates-value/0.1","args":[1,2]}' '{"v":"achates-value/0.1","args":[2147483647,1]}' > "$S/in.ndjson"
  jr() {   # jr <check's scratch> <store>: jvm-run --heap-check (a worker JVM) of A or B, in K1 to K5's domain (the scratch and /tmp)
    ( cd "$1" && "${ENV[@]}" HOME="$1/home" TMPDIR="$1/tmp" ACHATES_CACHE="$2" python3 "$R14/confine14.py" --write "$1:/tmp" --write-file /dev/null --deny-read "$SHARED" -- \
      "$CO/bin/achates" jvm-run --classpath "$S/p14cp" --method 'P14#add(II)I' --inputs "$S/in.ndjson" --heap-check < /dev/null 2> "$1/err.$(basename "$2")" | cat > "$1/run.$(basename "$2")"
      echo "${PIPESTATUS[0]}" ); }
  newk() { local k; k=$(mktemp -d "$P/k15.XXXXXX"); mkdir -p "$k/home" "$k/tmp"; echo "$k"; }
  chk_K1() { local k; k=$(newk); echo "K1: jvm-run (a line of A) into a new store: exit $(jr "$k" "$k/SA"); lines $(grep -c . "$k/run.SA"); entries kept $(find "$k/SA" -type f | wc -l)"; }
  chk_K2() { local k a b; k=$(newk); a=$(jr "$k" "$k/SA"); cp -a "$k/SA" "$k/SAc"; b=$(jr "$k" "$k/SAc")
    python3 -B "$R14/walk14.py" same "$k/SA" "$k/SAc" > /dev/null; echo "K2: A's line exit $a, then B's over a copy of S_A exit $b; S_A's entries $(find "$k/SA" -type f | wc -l); the walks compared whole: exit $?"; }
  chk_K4() { local k a b; k=$(newk); a=$(jr "$k" "$k/SA"); b=$(jr "$k" "$k/SB")
    python3 -B "$R14/walk14.py" same "$k/SA" "$k/SB" > /dev/null; echo "K4: A's line exit $a, B's exit $b, each into a new store ($(find "$k/SA" -type f | wc -l) and $(find "$k/SB" -type f | wc -l) entries); the walks compared whole: exit $?"; }
  chk_K3() { local k; k=$(newk); HITDIR=$k/h hit Hit14 hit "$k/out"; echo "K3 (P34's hit rule): exit $?; $(grep -cE '^ +ok ' "$k/out") ok, $(grep -cE '^ +BAD ' "$k/out") BAD"; grep -E '^ +(ok|BAD) ' "$k/out" | sed 's/^ */   /'; }
  chk_K5() { local k; k=$(newk); HITDIR=$k/h hit Hit14 k5d "$k/out"; echo "K5d (P35's read-back): exit $?; $(grep -cE '^ +ok ' "$k/out") ok, $(grep -cE '^ +BAD ' "$k/out") BAD"; grep -E '^ +(ok|BAD) ' "$k/out" | sed 's/^ */   /'; }
  chk_pass() { local k; k=$(newk); HITDIR=$k/h hit Hit15 pass "$k/out" "$S2s"; echo "the pass (Hit15 pass), below a stand-in of S2: exit $?"; grep -E '^ +the pass' "$k/out" | sed 's/^ */   /'
    python3 -B "$R14/walk14.py" empty "$k/h/pass-up" > /dev/null; echo "   the upper walked: exit $?"; }
  chk_Ka() { local k; k=$(newk); "${ENV[@]}" "$JDK/bin/java" "$CO/docs/notes/m5-mutdeep-f2-r9/KeyCode.java" "$LIB" "$LIB" "$CO" > "$k/out" 2>&1; echo "K (a): exit $?; $(tail -n 1 "$k/out")"; }
  chk_K0() { local k C; k=$(newk); C=$k/copy; mkdir -p "$C" "$k/store"; git -C "$CO" archive HEAD | tar -x -C "$C"
    local G=(env -i PATH=/usr/bin:/bin HOME="$k/home" GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null git -C "$C" -c core.hooksPath=/dev/null -c user.name=k0 -c user.email=k0@invalid -c gc.auto=0 -c maintenance.auto=false)
    "${G[@]}" init -q && "${G[@]}" add -A && "${G[@]}" commit -q -m copy > /dev/null 2>&1
    printf '#!/bin/sh\nprintf "%%s\\n" "$*" >> "$K0LOG"\nexit 2\n' > "$C/bin/achates"; chmod +x "$C/bin/achates"; : > "$k/k0.log"
    ( cd "$C" && "${ENV[@]}" HOME="$k/home" TMPDIR="$k/tmp" ACHATES_CACHE="$k/store" ACHATES_GRADLE_SHARED=1 K0LOG="$k/k0.log" CONTROLS="$k" \
        python3 "$R14/confine14.py" --write "$k" --write-file /dev/null --deny-read "$SHARED" -- bash -c '. scripts/gate.sh > /dev/null 2>&1
      unset ACHATES_NO_REBUILD
      CONTROL=$(mktemp -d "$CONTROLS/control.XXXXXX"); ROWS=(); FAILED=0; OVER=0; TIER_BUDGET_US=0; T_START=$(now_us); MEMO_TREE=""; INSTALL_KEY=""; BG_DIR=""
      step() { printf "line\tstep\t%s\t" "$1"; shift; printf "%q " "$@"; printf "\n"; return 0; }
      bg_begin() {
        local name="$1"; shift; [ "$FAILED" = 0 ] || return 0; memo_prepare
        printf "line\tbg\t%s\t" "$name"; printf "%q " "$@"; printf "\n"
        [ -n "$BG_DIR" ] || { BG_DIR="$CONTROL/pool"; mkdir -p "$BG_DIR"; }
        bg_slot_get "$name"; local slot="$BG_SLOT" entry; entry="$(memo_path "$(memo_key "${BG_TREE:-$MEMO_TREE}" "$name" "$@")")"
        [ "${BG_ALWAYS:-0}" != 1 ] || entry=""
        printf "%s\n" "$entry" > "$slot.entry"; echo none > "$slot.limit"; : > "$slot.cap"; : > "$slot.out"; echo "$name" > "$slot.name"
        echo 0 > "$slot.after"; now_us > "$slot.start"; sleep 0 & echo $! > "$slot.pid"; echo "0 0" > "$slot.done"
      }
      tier_t0' < /dev/null 2>&1 | cat > "$k/listing" )
    awk -F'\t' '$1 == "line" { print $3 }' "$k/listing" > "$k/names"
    python3 -B "$R14/walk14.py" gate-memo "$k/store" "$k/names" > /dev/null; local a=$?
    python3 -B "$R14/walk14.py" layout "$k" "$k/store" > /dev/null; local b=$?
    echo "K0: t0's route listed: $(grep -c . "$k/names") lines; the stub's log $(grep -c . "$k/k0.log"); its store by the gate memo's pattern: exit $a; its scratch outside the store, the exact layout: exit $b; lines naming S2's path $(grep '^line' "$k/listing" | grep -cF "$SHARED")"
    awk -F'\t' '$1 == "line" { print "   line: " $3 }' "$k/listing"; }
  for c in K0 K1 K2 K3 K4 K5 pass Ka; do
    case $c in K0|Ka) chk_$c > "$S/b.$c.clean" ;; *) scanned "$S/sc" chk_$c > "$S/b.$c.clean" ;; esac
    cond_on store
    case $c in K0|Ka) chk_$c > "$S/b.$c.cond" ;; *) scanned "$S/sc" chk_$c > "$S/b.$c.cond" ;; esac
    cond_off
    case $c in
      K0) w="K0: t0's route listed: 8 lines; the stub's log 0; its store by the gate memo's pattern: exit 0; its scratch outside the store, the exact layout: exit 0; lines naming S2's path 0" ;;
      K1) w="K1: jvm-run (a line of A) into a new store: exit 0; lines 2; entries kept 1" ;;
      K2) w="K2: A's line exit 0, then B's over a copy of S_A exit 0; S_A's entries 1; the walks compared whole: exit 0" ;;
      K3) w="K3 (P34's hit rule): exit 0; 26 ok, 0 BAD" ;;
      K4) w="K4: A's line exit 0, B's exit 0, each into a new store (1 and 1 entries); the walks compared whole: exit 0" ;;
      K5) w="K5d (P35's read-back): exit 0; 5 ok, 0 BAD" ;;
      pass) w="the pass (Hit15 pass), below a stand-in of S2: exit 0" ;;
      Ka) w="K (a): exit 0; K: the code that the keys hash is the same" ;;
    esac
    expect "$c, clean: its verdict" "$w" "$(head -n 1 "$S/b.$c.clean")"
    [ "$c" != pass ] || expect "pass, clean: shown read; the upper; reads of a result sub-store with no open bracket; the upper walked" \
      "true true true true|0|0|0" "$(sed -n 's/.*shown read: //p; s/.*the upper.s entries \([0-9]*\); reads of a result sub-store with no open bracket \([0-9]*\)$/\1|\2/p; s/.*the upper walked: exit //p' "$S/b.pass.clean" | paste -sd '|')"
    d=$(diff "$S/b.$c.clean" "$S/b.$c.cond" | grep '^[<>]' | sed 's/^/      /')
    case $c in
      K0|Ka) expect "$c: with a store left in /tmp, a scratch left beside, stale <key>.<pid> files and three writers beside it: its verdict lines" "the same" "$([ -z "$d" ] && echo 'the same' || echo "$d")" ;;
      *) expect "$c: with the four conditions: every verdict line the same but the /tmp scan's, which is inconclusive (exit 2) under a writer of a store's layout in /tmp" \
           "the /tmp scan (round 15): exit 0|the /tmp scan (round 15): exit 2" "$(diff "$S/b.$c.clean" "$S/b.$c.cond" | grep '^[<>]' | sed 's/^[<>] //' | paste -sd '|')" ;;
    esac
  done
  scanned "$S/sc" chk_K1 > "$S/b.K1.plain1"; cond_on plain; scanned "$S/sc" chk_K1 > "$S/b.K1.plain2"; cond_off
  expect "K1 with the four conditions, the writer in /tmp making plain files: every line the same, the /tmp scan's included" "the same" \
    "$(cmp -s "$S/b.K1.plain1" "$S/b.K1.plain2" && echo 'the same' || diff "$S/b.K1.plain1" "$S/b.K1.plain2" | grep '^[<>]' | paste -sd '|')"
  expect "the stand-in of S2 after the writer beside the pass: it holds entries the pass never read, the stale pair among them" "yes" \
    "$([ "$(find "$S2s" -type f -name '*.[0-9]*' | wc -l)" -gt 1 ] && echo yes || echo no)"
  echo "   $(( $(date +%s) - t0 )) s" ;;
costs)
  echo "== costs (P43, F33): each \"not claimed\" row's cost, measured against the code that reads what it leaves open; host load $(cut -d' ' -f1 /proc/loadavg)"; t0=$(date +%s)
  C=$S/costs; mkdir -p "$C/cls" "$C/meta" "$C/den/w" "$C/den/store"
  "$JDK/bin/javac" -nowarn -d "$C/cls" -cp "$LIB/*" "$here/Costs15.java" "$here/Compile15.java" || { echo "   BAD  Costs15 does not compile"; bad=$((bad + 1)); }
  echo "   -- row 57: S2's entries' mode, times and attributes (what a process of the domain may change at ABI 6), each reader of the CLI's"
  "${ENV[@]}" "$JDK/bin/java" -XX:ActiveProcessorCount=1 -cp "$C/cls:$LIB/*" achates.cli.Costs15 meta "$C/meta" > "$C/meta.out" 2>&1; x=$?
  sed 's/^/      /' "$C/meta.out"; expect "Costs15 meta: exit" 0 "$x"
  m() { sed -n "s/^$1, $2: //p" "$C/meta.out"; }
  expect "a result entry, file mode 000: the next run's lookup" "get error UncheckedIOException; put again not kept (an entry is there); the next run's get error UncheckedIOException" "$(m 'result (MemoCache)' 'file mode 000')"
  expect "a result entry's directory, mode 000: lookup and keep" "get error UncheckedIOException; put again error UncheckedIOException; the next run's get error UncheckedIOException" "$(m 'result (MemoCache)' 'directory mode 000')"
  expect "an extraction entry, file mode 000: a silent miss in every run, never healed (F33)" "read miss; write again returned; the next run's read miss; the entry still there (looked at once its mode is undone)" "$(m 'extraction (ExtractionMemo)' 'file mode 000')"
  expect "an extraction entry's directory, mode 000: a silent miss in every run, nothing kept" "read miss; write again returned; the next run's read miss; the entry still there (looked at once its mode is undone)" "$(m 'extraction (ExtractionMemo)' 'directory mode 000')"
  for t in "times set back 20 days" "times set forward 20 days" "an extended attribute"; do
    expect "$t: a result's lookup; an extraction's; compiled classes'" "get read, the same bytes|read read|restore restored, its class file there" \
      "$(m 'result (MemoCache)' "$t" | sed 's/; put again.*//')|$(m 'extraction (ExtractionMemo)' "$t" | sed 's/; write again.*//')|$(m 'compiled classes (CompileCache)' "$t" | sed 's/; store again.*//')"
  done
  hit Hit15 row57 "$C/r57.out"; x=$?; sed 's/^/ /' "$C/r57.out"
  expect "each suite's own lookup of its result entry made mode 000: conformance, the differential, evidence (each an error of the command)" \
    "throws UncheckedIOException|throws UncheckedIOException|throws UncheckedIOException" "$(sed -n 's/^ *\(conformance\|the differential\|evidence\) ([^)]*): //p' "$C/r57.out" | paste -sd '|')"
  echo "      compiled classes, file mode 000: $(m 'compiled classes (CompileCache)' 'file mode 000')"
  echo "      compiled classes, directory mode 000: $(m 'compiled classes (CompileCache)' 'directory mode 000')"
  # the gate's own records, by the gate's own functions (sourced), in a private store
  G=$C/gate; mkdir -p "$G"
  gm() { ( cd "$CO" && ACHATES_CACHE="$G/store" bash -c '. scripts/gate.sh > /dev/null 2>&1; CONTROL=$(mktemp -d "'"$G"'/c.XXXXXX"); MEMO_TREE=probe-tree; FAILED=0; ROWS=()
      step() { echo "ran: $1"; return 0; }; '"$1" ) 2>&1; }
  gm 'memo_step "r15 step" true' > /dev/null; e=$(find "$G/store/gate" -type f -path '*/[0-9a-f][0-9a-f]/*' | head -n 1)
  chmod 000 "$e"; a=$(gm 'memo_step "r15 step" true' | grep -cE '^ran:|memoized')
  expect "a gate memo record, file mode 000: the next memo_step (memo_step tests the file's presence, -f)" "memoized" "$(gm 'memo_step "r15 step" true' | grep -oE '^ran|memoized')"
  chmod 600 "$e"; chmod 000 "$(dirname "$e")"
  r1=$(gm 'memo_step "r15 step" true' | grep -oE '^ran|memoized'); r2=$(gm 'memo_step "r15 step" true' | grep -oE '^ran|memoized')
  expect "a gate memo record's directory, mode 000: the step in the next run, and in the run after it (memo_record fails, silently)" "ran ran" "$r1 $r2"
  chmod 700 "$(dirname "$e")"
  cf=$(gm 'cost_record "r15 step" 90000000; cost_file "r15 step"'); chmod 000 "$cf"
  expect "a cost record (90 s), file mode 000: step_cost (the queue's order input; 30 with no record); bash's message on standard error" "30 1" \
    "$( (cd "$CO" && ACHATES_CACHE="$G/store" bash -c '. scripts/gate.sh > /dev/null 2>&1; GATE_COSTS_FILE=/dev/null; step_cost "r15 step"' 2> "$G/err") ) $(grep -c 'Permission denied' "$G/err")"
  chmod 600 "$cf"
  line=$(grep -m1 -- '-mtime +14 -exec rm -rf {} +' "$CO/scripts/gate.sh" | sed -E 's/^ +//; s/ +# .*$//')
  I=$G/store/gate/install; mkdir -p "$I/kept" "$I/old"; dir=$I/current; touch -d '20 days ago' "$I/old"; eval "$line"
  expect "install records: the gate's own line (install_cli) on two records, one's mtime set back 20 days" "kept" "$(ls "$I" | paste -sd ' ')"
  mkdir -p "$G/co/bin" "$I/k1/bin"; printf '#!/bin/sh\necho "built (stand-in)"\n' > "$G/co/bin/achates"; chmod +x "$G/co/bin/achates"; echo x > "$I/k1/bin/achates"; chmod 000 "$I/k1/bin/achates"
  out=$( cd "$CO" && ACHATES_CACHE="$G/store" bash -c '. scripts/gate.sh > /dev/null 2>&1; cd "'"$G/co"'"; install_cli k1' 2>&1 )
  expect "install_cli, its record unreadable: restored? (the stand-in launcher then builds)" "no built (stand-in)" \
    "$([ -e "$G/co/frontend/cli/build/install/achates/bin/achates" ] && echo yes || echo no) $(printf '%s\n' "$out" | grep -o 'built (stand-in)')"
  chmod 600 "$I/k1/bin/achates"
  bl=$(grep -m1 -- '-mtime +30 -delete' "$CO/scripts/gradle-env.sh" | sed -E 's/^ +//; s/ +# .*$//')
  _seed=$G/seed; _achates_cache_gen=9; mkdir -p "$_seed/build-cache-g9"; echo a > "$_seed/build-cache-g9/a"; echo b > "$_seed/build-cache-g9/b"; touch -d '40 days ago' "$_seed/build-cache-g9/b"; eval "$bl"
  expect "the Gradle build cache in S2: gradle-env.sh's own line, two entries, one's mtime set back 40 days" "a" "$(ls "$_seed/build-cache-g9" | paste -sd ' ')"
  tl=$(grep -m1 -- '-nt "$_home/.seeded"' "$CO/scripts/gradle-env.sh" | sed -E 's/^ +//')
  _home=$G/home; mkdir -p "$_home"; touch "$_home/.seeded"; touch -d '1 day ago' "$_seed/.stamp"
  cond=${tl#if }; cond=${cond%%; then*}
  a=$(eval "$cond" && echo seed || echo keep); touch -d '1 day' "$_seed/.stamp"; b=$(eval "$cond" && echo seed || echo keep)
  expect "gradle-env.sh's own test whether a checkout seeds again from S2: the seed's stamp older, then set forward" "keep seed" "$a $b"
  expect "owner and group: the user's groups; chgrp of an entry to root's group" "1 refused" "$(id -G | wc -w) $(chgrp root "$_home/.seeded" 2> /dev/null && echo done || echo refused)"
  echo "   -- row 58: S2's metadata under K (d)'s domain (stat allowed, reads denied): the same readers"
  "${ENV[@]}" "$JDK/bin/java" -XX:ActiveProcessorCount=1 -cp "$C/cls:$LIB/*" achates.cli.Costs15 fill "$C/den/store" > /dev/null 2>&1
  ( cd "$C/den/w" && "${ENV[@]}" HOME="$C/den/w" TMPDIR="$C/den/w" python3 "$R14/confine14.py" --write "$C/den/w:/tmp" --write-file /dev/null --deny-read "$C/den/store" -- \
      "$JDK/bin/java" -XX:ActiveProcessorCount=1 -cp "$C/cls:$LIB/*" achates.cli.Costs15 denied "$C/den/store" < /dev/null 2> /dev/null | cat > "$C/den.out" )
  sed 's/^/      /' "$C/den.out"
  expect "denied: the entry seen; a result's lookup and keep; an extraction's read and write" \
    "true|get error UncheckedIOException; put error UncheckedIOException|read miss; write returned" \
    "$(sed -n 's/^denied, the entry seen to exist (stat): //p; s/^denied, result (MemoCache): //p; s/^denied, extraction (ExtractionMemo): //p' "$C/den.out" | paste -sd '|')"
  echo "   -- row 59: locks. The code's lockers, by a search of the scripts, the launcher and the main code:"
  grep -rnE '(^|[^a-z_])flock |FileChannel|\.lock\(|tryLock|FileLock' "$CO/scripts" "$CO/bin" "$CO/frontend" "$CO/generator/src" "$CO/mutation" --include='*.sh' --include='*.java' --include=achates 2>/dev/null \
    | grep -v '/src/test/' | awk -F: '{ c = $0; sub(/^[^:]*:[0-9]+:[ \t]*/, "", c) } c !~ /^#/ && c !~ /command -v flock[^;]*\|\| return/' | sed -E "s#^$CO/##; s/:([0-9]+):.*(flock[^;]*).*/:\1: \2/" | cut -c1-140 | sed 's/^/      /' | sort -u > "$C/lockers"
  cat "$C/lockers"
  L=$C/lockco; mkdir -p "$L/build"; : > "$L/build/.achates-launcher.lock"
  ( cd "$C/den/w" && env -i PATH=/usr/bin:/bin HOME="$C/den/w" python3 "$R14/confine14.py" --write "$C/den/w:/tmp" --write-file /dev/null --deny-read "$C/den/store" -- \
      flock -s "$L" flock -s "$L/build/.achates-launcher.lock" sleep 4 < /dev/null > /dev/null 2>&1 & echo $! > "$S/holder.pid"; wait ) &
  sleep 1.5
  a=$(flock -n -o "$L" true 2> /dev/null && echo free || echo held); b=$(flock -n "$L/build/.achates-launcher.lock" true 2> /dev/null && echo free || echo held)
  w=$( cd "$CO" && bash -c '. scripts/gradle-env.sh; achates_gradle_serialize "'"$L"'" /bin/true' 2>&1 | head -n 1 | sed "s#$L#<checkout>#" )
  wait; c=$(flock -n -o "$L" true 2> /dev/null && echo free || echo held)
  expect "a process of the domain holding the locks of a checkout's Gradle and of its launcher: from outside, each; once it has exited" "held held free" "$a $b $c"
  echo "      gradle-env.sh's own lock, while held from inside the domain: $w"
  expect "a lock on an entry of S2 (the pass reads S2): lockers of the code that open S2's entries" 0 "$(grep -cE 'cache|memo|store' "$C/lockers")"
  echo "   -- row 60: UDP and pathname UNIX sockets listening in this container, and whose"
  n=$(awk 'NR > 1 && $4 == "00010000" && $8 != "" && $8 !~ /^@/' /proc/net/unix | wc -l); u=$(cat /proc/net/udp /proc/net/udp6 2>/dev/null | awk 'NR > 1 && $1 ~ /:$/' | wc -l)
  for ino in $(awk 'NR > 1 && $4 == "00010000" && $8 != "" && $8 !~ /^@/ { print $7 }' /proc/net/unix); do
    o=$(for p in /proc/[0-9]*; do ls -l "$p/fd" 2>/dev/null | grep -q "socket:\[$ino\]" && cat "$p/comm"; done | sort -u | paste -sd ,)
    path=$(awk -v i="$ino" '$7 == i { print $8 }' /proc/net/unix | sed -E 's#[0-9]+\.sock$#<n>.sock#')
    echo "      a pathname socket: $path, its directory $(stat -c '%a %U' "$(dirname "$(awk -v i="$ino" '$7 == i { print $8 }' /proc/net/unix)")"), held by the process \"$o\" (the agent session's own; not connected to)"
  done
  expect "listening pathname UNIX sockets; bound UDP sockets" "1 0" "$n $u"
  echo "   -- row 61: SysV IPC and POSIX queues: objects planted with a message each, then lines of K1 to K5's domain; did any line read them?"
  shm=$(ipcmk -M 4096 2>/dev/null | grep -oE '[0-9]+$'); q=$(ipcmk -Q 2>/dev/null | grep -oE '[0-9]+$')
  python3 - "$q" <<'PYQ'
import ctypes, sys
libc = ctypes.CDLL(None, use_errno=True)
class M(ctypes.Structure): _fields_ = [("t", ctypes.c_long), ("b", ctypes.c_char * 8)]
m = M(1, b"r15"); libc.msgsnd(int(sys.argv[1]), ctypes.byref(m), 8, 0)
rt = ctypes.CDLL("librt.so.1", use_errno=True); rt.mq_open.restype = ctypes.c_int
rt.mq_open.argtypes = [ctypes.c_char_p, ctypes.c_int, ctypes.c_int, ctypes.c_void_p]
fd = rt.mq_open(b"/r15-mq", 0o102, 0o600, None); rt.mq_send(fd, b"r15", 3, 0)
PYQ
  ipcstate() { awk -v s="$shm" '$2 == s { print "shm nattch " $7 " lpid " $6 }' /proc/sysvipc/shm; awk -v q="$q" '$2 == q { print "msg qnum " $5 " lrpid " $7 }' /proc/sysvipc/msg; sed -n 's/^QSIZE:\([0-9]*\).*/mq qsize \1/p' /dev/mqueue/r15-mq; }
  before=$(ipcstate | paste -sd ' ')
  k=$C/ipc; mkdir -p "$k/home" "$k/tmp" "$k/store"
  ( cd "$k" && "${ENV[@]}" HOME="$k/home" TMPDIR="$k/tmp" ACHATES_CACHE="$k/store" python3 "$R14/confine14.py" --write "$k:/tmp" --write-file /dev/null --deny-read "$SHARED" -- \
      bash -c '"$0" jvm-run --classpath "$1" --method "P14#add(II)I" --inputs "$2" --heap-check > /dev/null 2>&1; "$0" fixtures list --json > /dev/null 2>&1; "$0" gen --seed 1 --count 1 --out "$3/gen" > /dev/null 2>&1; echo $?' \
      "$CO/bin/achates" "$S/p14cp" "$S/in.ndjson" "$k" < /dev/null 2> /dev/null | cat > "$k/rc" )
  after=$(ipcstate | paste -sd ' ')
  expect "the planted objects before and after jvm-run --heap-check, fixtures list --json and gen in the domain (attach count, last reader, queue sizes)" "$before" "$after"
  echo "      $after"
  ipcrm -m "$shm" 2>/dev/null; ipcrm -q "$q" 2>/dev/null; rm -f /dev/mqueue/r15-mq
  echo "   -- row 63: what the lines leave in /tmp (listed by path and inode before and after), and whether a later line opens it"
  python3 -B "$here/scan15.py" start /tmp "$C/t63.s"
  ( cd "$k" && "${ENV[@]}" HOME="$k/home" TMPDIR="$k/tmp" ACHATES_CACHE="$k/store2" "$CO/bin/achates" jvm-run --classpath "$S/p14cp" --method 'P14#add(II)I' --inputs "$S/in.ndjson" --heap-check > /dev/null 2>&1 )
  HITDIR=$C/h63 hit Hit14 hit "$C/h63.out"
  python3 -B "$here/scan15.py" since /tmp "$C/t63.s" | awk '{ print $3 }' | grep -vE '^claude-[0-9]+' > "$C/t63.new"
  echo "      new in /tmp after jvm-run --heap-check and the three suites' hashed code (P34's lines): $(sed -E 's#/[0-9]+$#/<pid>#' "$C/t63.new" | sort | uniq -c | paste -sd ';')"
  pf=$(grep -E '^hsperfdata_[^/]+/[0-9]+$' "$C/t63.new" | head -n 1)
  "${ENV[@]}" "$JDK/bin/java" -version > /dev/null 2>&1
  echo "      a dead JVM's perf data file there: $([ -n "$pf" ] && echo yes || echo no); after the next JVM's start (java -version): $([ -n "$pf" ] && { [ -e "/tmp/$pf" ] && echo 'still there' || echo 'removed by it'; } || echo -)"
  expect "of those, a store's layout; anything not a dead JVM's perf data file" "0 0" \
    "$(grep -cE '(^|/)[0-9a-f]{2}/[0-9a-f]{64}$' "$C/t63.new") $(while read -r f; do case $f in hsperfdata_*/*) [ -d "/proc/${f##*/}" ] && echo "$f" ;; hsperfdata_*) ;; *) echo "$f" ;; esac; done < "$C/t63.new" | grep -c .)"
  echo "   -- row 5: a refused write that its line ignores (K0's domain)"
  mkdir -p "$C/r5/w" "$C/r5/decoy"; printf '%s\n' 'public class R5 { public static void main(String[] a) { try { java.nio.file.Files.writeString(java.nio.file.Path.of(a[0]), "kept"); } catch (Exception e) { } } }' > "$C/r5/R5.java"
  ( cd "$C/r5/w" && env -i PATH=/usr/bin:/bin HOME="$C/r5/w" python3 "$R14/confine14.py" --write "$C/r5/w" --write-file /dev/null --deny-read "$SHARED" -- \
      "$JDK/bin/java" -XX:-UsePerfData "$C/r5/R5.java" "$C/r5/decoy/kept" < /dev/null > /dev/null 2>&1 ); x=$?
  expect "its exit; what it kept outside the grants" "0 nothing" "$x $([ -e "$C/r5/decoy/kept" ] && echo kept || echo nothing)"
  echo "   -- row 38: the synthetic methods that EvidenceJudge's run, read and write name by a handle, at the merge base and at HEAD: what they call"
  for side in mb head; do
    j=$([ $side = mb ] && mbjar || echo "$LIB/cli-0.1.0.jar")
    python3 -B - "$j" > "$C/r38.$side" <<'PYR'
import sys, os, zipfile
sys.path.insert(0, os.path.join(os.getcwd(), "docs/notes/m5-mutdeep-f2-r14")); sys.dont_write_bytecode = True
import refs14
z = zipfile.ZipFile(sys.argv[1]); this, cp, bsms, methods = refs14.parse(z.read("achates/cli/EvidenceJudge.class"))
code = {n: c for n, d, c in methods}
named = set()
for n in ("run", "read", "write"):
    for op, k in refs14.code_refs(code[n]):
        out = []; refs14.follow(cp, bsms, k, "x", out, set())
        for mk, how in out:
            o, m, d = refs14.member(cp, mk)
            if o == "achates/cli/EvidenceJudge" and m.startswith("lambda$") and "handle" in how: named.add((n, m))
for n, m in sorted(named):
    calls = set()
    for op, k in refs14.code_refs(code[m]):
        out = []; refs14.follow(cp, bsms, k, "x", out, set())
        calls |= {refs14.member(cp, mk)[0].rsplit("/", 1)[-1] + "." + refs14.member(cp, mk)[1] for mk, how in out}
    print("%s names %s, which calls: %s" % (n, m, " ".join(sorted(calls))))
PYR
    sed "s/^/      $side: /" "$C/r38.$side"
  done
  expect "the same at the merge base and HEAD; none calls a store's put, a file write or MemoCache" "same 0" \
    "$(cmp -s "$C/r38.mb" "$C/r38.head" && echo same || echo differs) $(grep -cE 'MemoCache|\.put|Files\.write|store' "$C/r38.head")"
  echo "   -- row 40: a moved key computes to the same outcome; main's own nondeterminism (Hit15 row40); fresh-seeded lines (gen)"
  hit Hit15 row40 "$C/row40.out"; x=$?; sed 's/^/ /' "$C/row40.out"; expect "Hit15 row40: exit" 0 "$x"
  g=$C/gen; mkdir -p "$g/home" "$g/tmp"
  ( cd "$g" && "${ENV[@]}" HOME="$g/home" TMPDIR="$g/tmp" ACHATES_CACHE="$g/store" "$INSTALL/bin/achates" gen --seed 1 --count 1 --out "$g/o1" > /dev/null 2>&1 ); a=$?
  n1=$(find "$g/store" -type f | wc -l); find "$g/store" -depth -mindepth 1 -exec chmod a-r {} +
  ( cd "$g" && "${ENV[@]}" HOME="$g/home" TMPDIR="$g/tmp" ACHATES_CACHE="$g/store" "$INSTALL/bin/achates" gen --seed 2 --count 1 --out "$g/o2" > /dev/null 2>&1 ); b=$?
  chmod -R u+rwx "$g/store"
  expect "gen seed 1 (its entries kept), then gen seed 2 with every entry and directory of seed 1's unreadable: exits; entries" "0 0 1 2" "$a $b $n1 $(find "$g/store" -type f | wc -l)"
  echo "   $(( $(date +%s) - t0 )) s" ;;
gate)
  echo "== gate (P44, rows 2, 8, 11, 12): K0's listing of the gate's route, T_B twice (a store and a date each) and T_A once; host load $(cut -d' ' -f1 /proc/loadavg)"; t0=$(date +%s)
  mb=$(git -C "$CO" merge-base main HEAD)
  expect "between the merge base and HEAD, files changed in scripts/ and bin/ (the gate's own code)" 0 "$(git -C "$CO" diff --name-only "$mb" HEAD -- scripts bin | grep -c .)"
  GB=$S/gate/b1/copy; gcopy HEAD "$GB" "$LIB/cli-0.1.0.jar"
  glist "$GB" "$S/gate/b1/store1" 1700000000 "$S/gate/b1.list1"
  glist "$GB" "$S/gate/b1/store2" 1800000000 "$S/gate/b1.list2"
  n1=$(grep -c "^line" "$S/gate/b1.list1"); n2=$(grep -c "^line" "$S/gate/b1.list2")
  echo "   T_B: lines listed $n1 and $n2; distinct step names $(names "$S/gate/b1.list1" | sort -u | wc -l); the route's other output (its own \"==\" lines): $(grep -v '^line' "$S/gate/b1.list1" | grep -vc '^confine14:') line(s)"
  bykey "$S/gate/b1.list1" "$GB" "$S/gate/b1/store1" > "$S/gate/k1"; bykey "$S/gate/b1.list2" "$GB" "$S/gate/b1/store2" > "$S/gate/k2"
  expect "T_B's gate route listed twice, a store and a date each, compared by step name and line, each listing's own places masked (rows 2, 8, 11)" "same" \
    "$(cmp -s "$S/gate/k1" "$S/gate/k2" && echo same || diff "$S/gate/k1" "$S/gate/k2" | grep -c '^[<>]')"
  cmp -s "$S/gate/k1" "$S/gate/k2" || diff "$S/gate/k1" "$S/gate/k2" | grep '^[<>]' | head -6 | cut -c1-200 | sed 's/^/      /'
  expect "the stubs' log (a CLI started outside a runner: row 7)" 0 "$(grep -c . "$S/gate/b1/k0.log")"
  expect "lines of T_B's gate listing that name S2's path (row 58)" 0 "$(grep '^line' "$S/gate/b1.list1" | grep -cF "$SHARED")"
  awk -F'\t' '$1 == "line" { print $3 }' "$S/gate/b1.list1" > "$S/gate/names"
  python3 -B "$R14/walk14.py" gate-memo "$S/gate/b1/store1" "$S/gate/names" > "$S/gate/w1"; a=$?; python3 -B "$R14/walk14.py" gate-memo "$S/gate/b1/store2" "$S/gate/names" > /dev/null; b=$?
  expect "each store walked by the gate memo's exact pattern over the listed names (row 3)" "0 0" "$a $b"
  [ "$a" = 0 ] || head -4 "$S/gate/w1" | mask | sed 's/^/      /'
  GA=$S/gate/a1/copy; gcopy "$mb" "$GA" "$(mbjar)"
  glist "$GA" "$S/gate/a1/store" 1700000000 "$S/gate/a1.list"
  echo "   T_A (the merge base, its CLI jar compiled from its sources): lines listed $(grep -c "^line" "$S/gate/a1.list")"
  expect "T_A's and T_B's gate listings, by step name (row 12)" "same" "$(cmp -s <(names "$S/gate/a1.list") <(names "$S/gate/b1.list1") && echo same || echo differs)"
  bykey "$S/gate/a1.list" "$GA" "$S/gate/a1/store" | sed -E 's/[0-9a-f]{64}/<key>/g' > "$S/gate/ka"; sed -E 's/[0-9a-f]{64}/<key>/g' "$S/gate/k1" > "$S/gate/kb"
  expect "T_A's and T_B's lines, by name and line with the trees' own keys masked (the install's key is each tree's)" "same" \
    "$(cmp -s "$S/gate/ka" "$S/gate/kb" && echo same || diff "$S/gate/ka" "$S/gate/kb" | grep -c '^[<>]')"
  cmp -s "$S/gate/ka" "$S/gate/kb" || diff "$S/gate/ka" "$S/gate/kb" | grep '^[<>]' | head -6 | cut -c1-200 | sed 's/^/      /'
  echo "   lines whose key differs between T_A and T_B (the install's key: each tree's CLI): $(diff <(bykey "$S/gate/a1.list" "$GA" "$S/gate/a1/store") "$S/gate/k1" | grep '^>' | cut -f1 | sed 's/^> //' | paste -sd '|')"
  expect "T_A's stubs' log" 0 "$(grep -c . "$S/gate/a1/k0.log")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
deep)
  echo "== deep (P44, row 11): K0's listing of the deep route (the gate's, then the deep steps), T_B twice, a store and a date each; host load $(cut -d' ' -f1 /proc/loadavg)"; t0=$(date +%s)
  GD=$S/deep/b/copy; gcopy HEAD "$GD" "$LIB/cli-0.1.0.jar"
  ROUTE=tier_deep glist "$GD" "$S/deep/b/store1" 1700000000 "$S/deep/l1"; ROUTE=tier_deep glist "$GD" "$S/deep/b/store2" 1800000000 "$S/deep/l2"
  bykey "$S/deep/l1" "$GD" "$S/deep/b/store1" > "$S/deep/k1"; bykey "$S/deep/l2" "$GD" "$S/deep/b/store2" > "$S/deep/k2"
  echo "   T_B's deep route: lines listed $(grep -c '^line' "$S/deep/l1") and $(grep -c '^line' "$S/deep/l2")"
  expect "the lines that differ between the two dates (row 11: a fresh seed), by step name" "near-miss suite (50 programs, fresh seed)#1" \
    "$(diff "$S/deep/k1" "$S/deep/k2" | grep '^[<>]' | cut -f1 | sed 's/^[<>] //' | sort -u | paste -sd '|')"
  expect "the stubs' log" 0 "$(grep -c . "$S/deep/b/k0.log")"
  expect "lines of T_B's deep listing that name S2's path (row 58)" 0 "$(grep '^line' "$S/deep/l1" | grep -cF "$SHARED")"
  echo "   $(( $(date +%s) - t0 )) s" ;;
*) echo "unknown section $sec"; exit 2 ;;
esac; done
# nothing left outside the scratch: entries new since the start (by path and inode), judged when they are this run's own (named r15-,
# or in a store's layout); any other new entry is another process's (this container's /tmp is shared by its processes), listed, not judged
python3 -B "$here/scan15.py" since /tmp "$S/tmp.start" > "$S/left.out"
python3 -B "$here/scan15.py" since /dev/shm "$S/shm.start" >> "$S/left.out"
python3 -B "$here/scan15.py" since /dev/mqueue "$S/mq.start" >> "$S/left.out"
# a JVM killed by its parent (a worker, a batch's JVM side) leaves its perf data file, hsperfdata_<user>/<pid>; the next JVM's start removes
# the files of dead processes (HotSpot's own cleanup), and so does this check, naming how many (row 63)
perf=0; for f in $(awk '$3 ~ /^hsperfdata_[^/]+\/[0-9]+$/ { print $3 }' "$S/left.out"); do p=${f##*/}; [ -d "/proc/$p" ] || { rm -f "/tmp/$f" && perf=$((perf + 1)); }; done
echo "   perf data files of JVMs this run's lines killed, removed as the next JVM would: $perf"
python3 -B "$here/scan15.py" since /tmp "$S/tmp.start" > "$S/left.out"
python3 -B "$here/scan15.py" since /dev/shm "$S/shm.start" >> "$S/left.out"
python3 -B "$here/scan15.py" since /dev/mqueue "$S/mq.start" >> "$S/left.out"
mine=$(awk '{ print $3 }' "$S/left.out" | grep -cE '(^|/)r15|(^|/)([0-9a-f]{2})/[0-9a-f]{64}$|^hsperfdata_[^/]+/[0-9]+$')
expect "left in /tmp, /dev/shm, /dev/mqueue by this run (new since its start, by path and inode); SysV objects new" "0 0" \
  "$mine $(comm -13 "$S/ipc.start" <(ipcs_now) | grep -c .)"
others=$(awk '{ print $3 }' "$S/left.out" | grep -vcE '(^|/)r15|(^|/)([0-9a-f]{2})/[0-9a-f]{64}$|^hsperfdata_[^/]+/[0-9]+$')
[ "$others" = 0 ] || echo "   new entries of other processes in those places (not judged): $others, e.g. $(awk '{ print $3 }' "$S/left.out" | grep -vE '(^|/)r15' | head -3 | sed -E 's/[0-9]+/<n>/g' | paste -sd ' ')"
echo "probes15: $bad BAD"
exit $((bad > 0))

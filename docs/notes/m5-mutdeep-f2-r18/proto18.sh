#!/usr/bin/env bash
# P49's runner of K0 to K5's prototypes in their short forms (architect, M5-mutdeep-f2 round 18): round 15's P42 bodies (probes15.sh,
# section before: chk_K0 to chk_K5 and the pass, with its helpers root, hitc, hit, gcopy, glist, jr), one section per invocation, so that
# probes18.sh can run each under the tracer (opens18.py) as one command. Nothing here is new: the bodies are P42's, with K0's copy and K0's
# listing split into two sections (the copy's making reads B's whole tree to hash it into the copy's git; the listing reads the copy).
#   S=<scratch> CO=<worktree> bash proto18.sh <hitc|k0copy|k0list|k1|k2|k3|k4|k5|pass>
set -u
: "${S:?the scratch directory}" "${CO:?the worktree}"
R14=$CO/docs/notes/m5-mutdeep-f2-r14; R15=$CO/docs/notes/m5-mutdeep-f2-r15; here=$(cd "$(dirname "$0")" && pwd)
JDK=/opt/java/openjdk; LIB=$CO/frontend/cli/build/install/achates/lib
SHARED=$(readlink -f "${ACHATES_CACHE:-/cache/achates}")
TOOLHOME=$(dirname "$(dirname "$(readlink -f "$(command -v lean 2>/dev/null || echo /nonexistent/x/y)")")")
mkdir -p "$S/home" "$S/tmp"
ENV=(env -i PATH="$TOOLHOME/bin:$JDK/bin:/usr/local/bin:/usr/bin:/bin" HOME="$S/home" TMPDIR="$S/tmp" LANG=C.UTF-8 ELAN_HOME="$TOOLHOME" ACHATES_NO_REBUILD=1)
mask() { sed -e "s#$S#<scratch>#g" -e "s#$CO#<worktree>#g" -e "s#$TOOLHOME#<toolchain>#g" -e "s#$SHARED#<S2>#g"; }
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
    && "$JDK/bin/javac" -nowarn -d "$c" -cp "$LIB/*" "$R14/Rec14Store.java" "$R14/Hit14.java" "$R15/Hit15.java" || { echo "BAD: the prototype does not compile"; return 1; }
  [ -d "$S/root" ] || root "$S/root"
  echo "hitc: compiled into $c" | mask
}
# hit <class> <section> <out>: run Hit14's or Hit15's section in the clean environment, its scratch $S/<section>
hit() {
  hitc || return 1; local c=$1 sec=$2 out=$3 dir=${HITDIR:-$S/$2}; shift 3; mkdir -p "$dir"
  ( cd "$S/root" && "${ENV[@]}" "$JDK/bin/java" -cp "$S/hit-cls:$LIB/*" "achates.cli.$c" "$sec" "$dir" "$S/root" "$S/witness" "$S/target" "$@" ) 2>&1 | mask > "$out"; local rc=${PIPESTATUS[0]}
  return "$rc"
}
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
# jr <check's scratch> <store>: jvm-run --heap-check (a worker JVM) of A or B, in K1 to K5's domain (the scratch and /tmp)
jr() {
  ( cd "$1" && "${ENV[@]}" HOME="$1/home" TMPDIR="$1/tmp" ACHATES_CACHE="$2" python3 "$R14/confine14.py" --write "$1:/tmp" --write-file /dev/null --deny-read "$SHARED" -- \
    "$CO/bin/achates" jvm-run --classpath "$S/p14cp" --method 'P14#add(II)I' --inputs "$S/in.ndjson" --heap-check < /dev/null 2> "$1/err.$(basename "$2")" | cat > "$1/run.$(basename "$2")"
    echo "${PIPESTATUS[0]}" ); }
p14() {   # the one unit K1 to K4's line runs (P42's), compiled once
  [ -f "$S/p14cp/P14.class" ] && return 0
  mkdir -p "$S/p14src" "$S/p14cp"; printf '%s\n' 'public class P14 { public static int add(int a, int b) { return a + b; } }' > "$S/p14src/P14.java"; "$JDK/bin/javac" -d "$S/p14cp" "$S/p14src/P14.java"
  printf '%s\n' '{"v":"achates-value/0.1","args":[1,2]}' '{"v":"achates-value/0.1","args":[2147483647,1]}' > "$S/in.ndjson"
}
newk() { local k; k=$(mktemp -d "$S/parent/k18.XXXXXX"); mkdir -p "$k/home" "$k/tmp"; echo "$k"; }
mkdir -p "$S/parent"
case $1 in
  hitc) hitc ;;
  k0copy) gcopy HEAD "$S/k0/copy" "$LIB/cli-0.1.0.jar"; echo "K0's copy: $(git -C "$S/k0/copy" -c gc.auto=0 ls-files | wc -l) files in its tree" ;;
  k0list) k=$S/k0; ROUTE=tier_t0 glist "$k/copy" "$k/store" "$(date)" "$k/listing"
    awk -F'\t' '$1 == "line" { print $3 }' "$k/listing" > "$k/names"
    python3 -B "$here/walk18.py" gate-memo "$k/store" "$k/names" > /dev/null; a=$?
    python3 -B "$here/walk18.py" layout "$k" "$k/store" > /dev/null; b=$?
    echo "K0: t0's route listed: $(grep -c . "$k/names") lines; the stub's log $(grep -c . "$k/k0.log"); its store by the gate memo's pattern: exit $a; its scratch outside the store, the exact layout: exit $b; lines naming S2's path $(grep '^line' "$k/listing" | grep -cF "$SHARED")"
    awk -F'\t' '$1 == "line" { print "   line: " $3 }' "$k/listing" ;;
  k1) p14; k=$(newk); echo "K1: jvm-run (a line of A) into a new store: exit $(jr "$k" "$k/SA"); lines $(grep -c . "$k/run.SA"); entries kept $(find "$k/SA" -type f | wc -l)" ;;
  k2) p14; k=$(newk); a=$(jr "$k" "$k/SA"); cp -a "$k/SA" "$k/SAc"; b=$(jr "$k" "$k/SAc")
    python3 -B "$here/walk18.py" same "$k/SA" "$k/SAc" > /dev/null; echo "K2: A's line exit $a, then B's over a copy of S_A exit $b; S_A's entries $(find "$k/SA" -type f | wc -l); the walks compared whole: exit $?" ;;
  k4) p14; k=$(newk); a=$(jr "$k" "$k/SA"); b=$(jr "$k" "$k/SB")
    python3 -B "$here/walk18.py" same "$k/SA" "$k/SB" > /dev/null; echo "K4: A's line exit $a, B's exit $b, each into a new store ($(find "$k/SA" -type f | wc -l) and $(find "$k/SB" -type f | wc -l) entries); the walks compared whole: exit $?" ;;
  k3) k=$(newk); HITDIR=$k/h hit Hit14 hit "$k/out"; echo "K3 (P34's hit rule): exit $?; $(grep -cE '^ +ok ' "$k/out") ok, $(grep -cE '^ +BAD ' "$k/out") BAD" ;;
  k5) k=$(newk); HITDIR=$k/h hit Hit14 k5d "$k/out"; echo "K5d (P35's read-back): exit $?; $(grep -cE '^ +ok ' "$k/out") ok, $(grep -cE '^ +BAD ' "$k/out") BAD" ;;
  pass) S2s=$S/s2stand; [ -d "$S2s" ] || HITDIR=$S2s hit Hit15 fill "$S/fill.out" "$S2s"
    k=$(newk); HITDIR=$k/h hit Hit15 pass "$k/out" "$S2s"; echo "the pass (Hit15 pass), below a stand-in of S2: exit $?"; grep -E '^ +the pass' "$k/out" | sed 's/^ */   /'
    python3 -B "$here/walk18.py" empty "$k/h/pass-up" > /dev/null; echo "   the upper walked: exit $?" ;;
  *) echo "unknown section $1"; exit 2 ;;
esac

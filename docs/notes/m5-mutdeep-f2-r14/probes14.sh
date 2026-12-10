#!/usr/bin/env bash
# Round 14's probes (architect, M5-mutdeep-f2, 2026-10-12; decision "M5-mutdeep-f2, round 14's form"). Each section builds the smallest
# prototype of one mechanism of the form and attacks it the way round 13's reviewer did. Not K (d), not the builder's code: a mechanism
# whose attack succeeds here is not claimed in the form. Each runs in the foreground, in a clean environment (env -i: the JDK's bin, the
# toolchain's bin and /usr/local/bin:/usr/bin:/bin), into private stores under a new scratch directory; never ACHATES_CACHE's store or
# the checkout; no Gradle, no Lean build (the conformance runner is the checkout's, built).
#   hit     P34: the hit rule's per-call brackets on all three suites (Hit14.java, Rec14Store.java): read, computed, no key, and the
#           attacks (a planted wrong "read" on a computed result: F26's exact case among them; a record judged against another call's
#           bracket; a read outside every bracket; a thread made in a bracket reading after it closed)
#   k5d     P35: K5d's read-back (Hit14.java): a failing plant kept by A and read by B; a limit-ended plant (a witness that sleeps past
#           the 20 s limit) not kept and computed again; and the plants' two failures (A did not keep the failing one; A kept the
#           limit-ended one), each of which must make K5d red. About 60 s: three witness runs reach their limit
#   walk    P36: the stores' exact layouts, from the code's own constants (walk14.py), and the layout scan against K0's own git copy
#           before and after git's gc; gc.auto=0 starts no background process; a walk does not see file times
#   memo    P37: K0's stores, one per listing: memo_step's hit on the record that the first listing wrote (F29) and its absence with a
#           store per listing, on memo_step alone and on t0's own route listed four times in a git copy (step and bg_begin stand-ins,
#           a stub launcher that logs); the functions of the sourced gate that name a path of its store (declare -f); the queue's
#           order read from cost records
#   domain  P38: the Landlock domain at the image's ABI (confine14.py): grants of files, not directories; every write path the form
#           says it denies, attacked; each thing ABI 6 does not confine, probed; the lines that must still run under it
#   refs    P39: the self-test's listings by the class file's own reference forms (refs14.py, a reader of the format): the install
#           today, the reflective call sites, and plants (Handles14.java by javac, Gen14.java by ASM)
#           (a lambda, a method reference, a constructor reference, an invokedynamic and a dynamic constant whose bootstrap arguments
#           name a target, an ldc of a method handle, a constant-pool entry no instruction uses, a name in a string constant), and
#           round 13's P33 listing on the same plants
#   p30     N62: round 11's P30 (K (c)'s keep code) with main read as the merge base, its record line for line
#   bash docs/notes/m5-mutdeep-f2-r14/probes14.sh [hit k5d walk memo domain refs p30]      (from the worktree's root)
set -u
CO=$(pwd); here=$(cd "$(dirname "$0")" && pwd)
[ -x "$CO/bin/achates" ] || { echo "run from the worktree's root"; exit 2; }
S=$(mktemp -d /tmp/r14-probes.XXXXXX); trap 'chmod -R u+rwx "$S" 2>/dev/null; rm -rf "$S"' EXIT
JDK=/opt/java/openjdk; INSTALL="$CO/frontend/cli/build/install/achates"; LIB="$INSTALL/lib"
SHARED=$(readlink -f "${ACHATES_CACHE:-/cache/achates}")
TOOLHOME=$(dirname "$(dirname "$(readlink -f "$(command -v lean 2>/dev/null || echo /nonexistent/x/y)")")")
mkdir -p "$S/home" "$S/tmp"
ENV=(env -i PATH="$TOOLHOME/bin:$JDK/bin:/usr/local/bin:/usr/bin:/bin" HOME="$S/home" TMPDIR="$S/tmp" LANG=C.UTF-8 ELAN_HOME="$TOOLHOME" ACHATES_NO_REBUILD=1)
mask() { sed -e "s#$S#<scratch>#g" -e "s#$CO#<worktree>#g" -e "s#$TOOLHOME#<toolchain>#g" -e "s#$SHARED#<S2>#g"; }
secs=("$@"); [ ${#secs[@]} -eq 0 ] && secs=(hit k5d walk memo domain refs p30)
bad=0
expect() { if [ "$2" = "$3" ]; then echo "   ok   $1: $3"; else echo "   BAD  $1: wanted $2, got $3"; bad=$((bad + 1)); fi; }
# root <dir>: a scratch root of the checkout: every top-level entry linked but build, .git and the stores; lean/ and lean/AchatesExec
# real directories whose entries are linked, so that a section can put an unreadable directory in lean/AchatesExec (the runtime's key
# not computable, round 12's F24 case) without touching the checkout
root() {
  local r=$1 p n; mkdir -p "$r/lean/AchatesExec"
  for p in "$CO"/* "$CO"/.[!.]*; do n=$(basename "$p")
    case $n in build|.git|.achates-cache|.gradle|.gradle-user|lean) continue ;; esac; ln -s "$p" "$r/$n"; done
  for p in "$CO"/lean/* "$CO"/lean/.[!.]*; do n=$(basename "$p"); [ "$n" = AchatesExec ] || ln -s "$p" "$r/lean/$n"; done
  for p in "$CO"/lean/AchatesExec/*; do ln -s "$p" "$r/lean/AchatesExec/$(basename "$p")"; done
}
# hit14 <section>: compile the prototype and the plants' classes, then run Hit14 in the clean environment
hit14() {
  local c="$S/hit-cls" w="$S/witness" t="$S/target"; mkdir -p "$c" "$w" "$t"
  printf '%s\n' 'public class W14 { public static void w() { T14.t(); } }' > "$w/W14.java"
  printf '%s\n' 'public class S14 { public static void w() throws Exception { Thread.sleep(25_000); T14.t(); } }' > "$w/S14.java"
  printf '%s\n' 'public class T14 { static int x; public static void t() { x++; } }' > "$w/T14.java"
  printf '%s\n' 'public class P14 { public static int add(int a, int b) { return a + b; } }' > "$t/P14.java"
  "$JDK/bin/javac" -nowarn -d "$w" "$w"/*.java && "$JDK/bin/javac" -nowarn -d "$t" "$t/P14.java" && rm -f "$w"/*.java "$t"/*.java \
    && "$JDK/bin/javac" -nowarn -d "$c" -cp "$LIB/*" "$here/Rec14Store.java" "$here/Hit14.java" || { echo "   BAD  the prototype does not compile"; bad=$((bad + 1)); return; }
  [ -d "$S/root" ] || root "$S/root"
  mkdir -p "$S/$1"
  ( cd "$S/root" && "${ENV[@]}" "$JDK/bin/java" -cp "$c:$LIB/*" achates.cli.Hit14 "$1" "$S/$1" "$S/root" "$w" "$t" ) 2>&1 | mask > "$S/$1.out"; local rc=${PIPESTATUS[0]}
  sed 's/^/ /' "$S/$1.out"
  expect "Hit14 $1: exit" 0 "$rc"
}
for sec in "${secs[@]}"; do case $sec in
hit)
  echo "== hit (P34): host load $(cut -d' ' -f1 /proc/loadavg)"; t0=$(date +%s); hit14 hit; echo "   $(( $(date +%s) - t0 )) s" ;;
k5d)
  echo "== k5d (P35): host load $(cut -d' ' -f1 /proc/loadavg)"; t0=$(date +%s); hit14 k5d; echo "   $(( $(date +%s) - t0 )) s" ;;
walk)
  echo "== walk (P36): host load $(cut -d' ' -f1 /proc/loadavg)"
  "${ENV[@]}" "$JDK/bin/java" -cp "$LIB/*" "$here/Layout14.java" "$S/layout" 2>&1 | mask > "$S/layout.out"
  sed 's/^/   /' "$S/layout.out"
  expect "MemoCache's entry, by the code" "MemoCache.entry (CacheKey.hex): <2 hex>/<64 hex>" "$(grep -m1 '^MemoCache' "$S/layout.out")"
  expect "CompileCache's entry, by the code" "CompileCache.entry (Compilers.sha256): compile/<2 hex>/<64 hex>" "$(grep -m1 '^CompileCache' "$S/layout.out")"
  g=$( cd "$CO" && ACHATES_CACHE="$S/layout" bash -c '. scripts/memo.sh; memo_path "$(memo_key tree name cmd)"' | sed "s#^$S/layout/##; s#[0-9a-f]\{64\}#<64 hex>#; s#/[0-9a-f][0-9a-f]/#/<2 hex>/#" )
  expect "the gate memo's entry, by memo.sh" "gate/<2 hex>/<64 hex>" "$g"
  expect "walk14.py's key length, the same constant" "64" "$(sed -n 's/^KEY_HEX = \([0-9]*\)$/\1/p' "$here/walk14.py")"
  C=$S/k0copy; mkdir -p "$C" "$S/k0home"; git -C "$CO" archive HEAD | tar -x -C "$C"
  G=(env -i PATH=/usr/bin:/bin HOME="$S/k0home" GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null git -C "$C" -c core.hooksPath=/dev/null -c user.name=k0 -c user.email=k0@invalid)
  "${G[@]}" init -q && "${G[@]}" add -A && "${G[@]}" commit -q -m copy > /dev/null 2>&1; expect "a git copy, as K0's (git's own defaults for gc): init, add, commit" 0 "$?"
  loose() { find "$1/.git/objects" -path '*/objects/[0-9a-f][0-9a-f]/*' -type f | wc -l; }
  n13=$(python3 "$CO/docs/notes/m5-mutdeep-f2-r13/walk13.py" layout "$C" | grep -c .); python3 "$CO/docs/notes/m5-mutdeep-f2-r13/walk13.py" layout "$C" > /dev/null; x13=$?
  python3 "$here/walk14.py" layout "$C" > /dev/null; x14=$?
  echo "   just after the commit: $(loose "$C") loose objects; a background gc started: $([ -e "$C/.git/gc.pid" ] || [ -e "$C/.git/gc.log.lock" ] && echo yes || echo 'not seen')"
  expect "round 13's scan (30 or more hex) on it, just after the commit: exit (F28)" 1 "$x13"
  echo "   round 13's scan found $n13 loose objects in its layout"
  expect "round 14's exact scan on it, just after the commit: exit" 0 "$x14"
  for i in $(seq 1 120); do [ -e "$C/.git/gc.pid" ] || [ -e "$C/.git/gc.log.lock" ] || break; sleep 1; done
  "${G[@]}" gc -q > /dev/null 2>&1
  python3 "$here/walk14.py" layout "$C" > /dev/null; expect "round 14's exact scan after a gc (loose objects $(loose "$C")): exit" 0 "$?"
  C2=$S/k0copy2; mkdir -p "$C2"; git -C "$CO" archive HEAD | tar -x -C "$C2"
  G2=(env -i PATH=/usr/bin:/bin HOME="$S/k0home" GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null git -C "$C2" -c core.hooksPath=/dev/null -c user.name=k0 -c user.email=k0@invalid -c gc.auto=0 -c maintenance.auto=false)
  "${G2[@]}" init -q && "${G2[@]}" add -A && "${G2[@]}" commit -q -m copy > /dev/null 2>&1; sleep 3
  expect "the copy with gc.auto=0 and maintenance.auto=false: any gc started, 3 s after the commit" "none" \
    "$( [ -e "$C2/.git/gc.pid" ] || [ -e "$C2/.git/gc.log" ] || [ -e "$C2/.git/gc.log.lock" ] || ls "$C2/.git/objects/pack/"*.pack > /dev/null 2>&1 && echo started || echo none)"
  python3 "$here/walk14.py" layout "$C2" > /dev/null; expect "round 14's exact scan on it ($(loose "$C2") loose objects): exit" 0 "$?"
  ( cd "$C2" && ACHATES_CACHE="$C2/elsewhere" bash -c '. scripts/memo.sh; e=$(memo_path "$(memo_key t n)"); memo_record "$e" n' )
  python3 "$here/walk14.py" layout "$C2" > /dev/null; expect "a gate memo record planted in the copy, outside its store: the exact scan" 1 "$?"
  rm -rf "$C2/elsewhere"; d=$(printf 'ab%062d' 0 | tr 0 c); mkdir -p "$C2/x/ab/$d"
  python3 "$here/walk14.py" layout "$C2" > /dev/null; expect "a directory entry in CompileCache's layout planted in the copy: the exact scan" 1 "$?"
  rm -rf "$C2/x"
  mkdir -p "$S/w1/gate/ab"; printf 'step\n' > "$S/w1/gate/ab/$(printf 'ab%062d' 0 | tr 0 d)"; cp -a "$S/w1" "$S/w2"; touch -d 2001-01-01 "$S/w2/gate/ab/"*
  python3 "$here/walk14.py" same "$S/w1" "$S/w2" > /dev/null; expect "a walk compared with a copy whose file times differ: same" 0 "$?"
  st=$(sed -n '/^stale() {/,/^}/p' "$CO/bin/achates")
  mkdir -p "$C2/frontend/cli/build/install/achates/bin"; printf '#!/bin/sh\n' > "$C2/frontend/cli/build/install/achates/bin/achates"
  chmod +x "$C2/frontend/cli/build/install/achates/bin/achates"; touch -d 2001-01-01 "$C2/frontend/cli/build/install/achates/.built"
  a=$(root="$C2" install="$C2/frontend/cli/build/install/achates" stamp="$C2/frontend/cli/build/install/achates/.built" bash -c "$st; stale && echo stale || echo current")
  touch "$C2/frontend/cli/build/install/achates/.built"
  b=$(root="$C2" install="$C2/frontend/cli/build/install/achates" stamp="$C2/frontend/cli/build/install/achates/.built" bash -c "$st; stale && echo stale || echo current")
  expect "bin/achates's own stale(), by file times: an install stamped before the copy's files, then after" "stale current" "$a $b"
  expect "the launcher reads stale() only without ACHATES_NO_REBUILD=1 (its line)" 1 "$(grep -c '^if \[ "${ACHATES_NO_REBUILD:-}" != 1 \] && stale; then' "$CO/bin/achates")" ;;
memo)
  echo "== memo (P37): host load $(cut -d' ' -f1 /proc/loadavg)"
  fns=$( cd "$CO" && ACHATES_CACHE="$S/none" bash -c '. scripts/gate.sh > /dev/null 2>&1
    for f in $(declare -F | awk "{print \$3}"); do b=$(declare -f "$f"); b=${b#*$'"'"'\n'"'"'}   # the whole body, read before it is judged
      [[ "$b" =~ (^|[^a-z_])(memo_dir|memo_path|memo_entry|cost_file)([^a-z_]|$) ]] && echo "$f"; done' | sort | paste -sd ' ')
  echo "   the functions of the sourced gate that name a path of the gate's store (declare -f): $fns"
  expect "that listing, as the decision's table has it" "bg_begin cost_file cost_record install_cli memo_entry memo_path memo_step reads_loaded_state self_test step_cost" "$fns"
  st_memo() { # st_memo <store> <out>: memo_step of one step, the runner a stand-in that prints and passes (K0's)
    ( cd "$CO" && ACHATES_CACHE="$1" ACHATES_GRADLE_SHARED=1 bash -c '. scripts/gate.sh > /dev/null 2>&1
      CONTROL=$(mktemp -d); MEMO_TREE=probe-tree; FAILED=0; ROWS=()
      step() { echo "stand-in: $1"; return 0; }
      memo_step "mutation runner self-test" bin/achates mutate --self-test' ) > "$2" 2>&1
  }
  mkdir -p "$S/m-one" "$S/m-a" "$S/m-b"
  st_memo "$S/m-one" "$S/m1"; st_memo "$S/m-one" "$S/m2"
  expect "two listings, one store (F29): the stand-in's calls in the first, in the second" "1 0" "$(grep -c '^stand-in' "$S/m1") $(grep -c '^stand-in' "$S/m2")"
  st_memo "$S/m-a" "$S/m3"; st_memo "$S/m-b" "$S/m4"
  expect "two listings, a store each: the stand-in's calls in the first, in the second" "1 1" "$(grep -c '^stand-in' "$S/m3") $(grep -c '^stand-in' "$S/m4")"
  printf 'mutation runner self-test\n' > "$S/names"
  python3 "$here/walk14.py" gate-memo "$S/m-a" "$S/names" > /dev/null; a=$?; python3 "$here/walk14.py" gate-memo "$S/m-b" "$S/names" > /dev/null
  expect "each store, walked by the gate memo's exact pattern" "0 0" "$a $?"
  # t0's own route, listed twice, in a git copy with gc.auto=0 whose bin/achates is a stub that logs and refuses (K0's), the runners
  # step and bg_begin stand-ins (bg_begin's leaves the slot of a pass, so that bg_end records as the gate does)
  C=$S/k0route; mkdir -p "$C" "$S/k0home"; git -C "$CO" archive HEAD | tar -x -C "$C"
  G=(env -i PATH=/usr/bin:/bin HOME="$S/k0home" GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null git -C "$C" -c core.hooksPath=/dev/null -c user.name=k0 -c user.email=k0@invalid -c gc.auto=0 -c maintenance.auto=false)
  "${G[@]}" init -q && "${G[@]}" add -A && "${G[@]}" commit -q -m copy > /dev/null 2>&1
  printf '#!/bin/sh\nprintf "%%s\\n" "$*" >> "$K0LOG"\nexit 2\n' > "$C/bin/achates"; chmod +x "$C/bin/achates"
  list_t0() { # list_t0 <store> <out>
    ( cd "$C" && "${ENV[@]}" ACHATES_CACHE="$1" ACHATES_GRADLE_SHARED=1 K0LOG="$S/k0.log" CONTROLS="$S" bash -c '. scripts/gate.sh > /dev/null 2>&1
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
      tier_t0; cp "$CONTROL/records" "$CONTROLS/records.$(basename "$0")"' "$(basename "$2")" ) > "$2" 2>&1
  }
  : > "$S/k0.log"; mkdir -p "$S/r-one" "$S/r-a" "$S/r-b"
  t0=$(date +%s); list_t0 "$S/r-one" "$S/r1"; list_t0 "$S/r-one" "$S/r2"; list_t0 "$S/r-a" "$S/r3"; list_t0 "$S/r-b" "$S/r4"; t1=$(date +%s)
  bykey() { awk -F'\t' '$1 == "line" { n[$3]++; print $3 "#" n[$3] "\t" $4 }' "$1" | sort; }   # a listing as a map from step name (and occurrence) to its line
  expect "t0's lines: listings 1 and 2 into one store, 3 and 4 a store each" "8 7 8 8" \
    "$(bykey "$S/r1" | wc -l) $(bykey "$S/r2" | wc -l) $(bykey "$S/r3" | wc -l) $(bykey "$S/r4" | wc -l)"
  echo "   one store: the second listing against the first: $(diff <(bykey "$S/r1") <(bykey "$S/r2") | grep -c '^[<>]') line(s) differ; memoized lines in it: $(grep -c 'memoized' "$S/r2")"
  expect "t0's route listed twice into one store (F29 on the route): the second lists every line of the first" "no" \
    "$(diff -q <(bykey "$S/r1") <(bykey "$S/r2") > /dev/null && echo yes || echo no)"
  expect "t0's route listed twice, a store each: the two listings, by name" "same" "$(diff -q <(bykey "$S/r3") <(bykey "$S/r4") > /dev/null && echo same || echo differs)"
  expect "the stub's log (CLI calls outside a runner)" 0 "$(grep -c . "$S/k0.log")"
  awk -F'\t' '$1 == "line" { print $3 }' "$S/r3" > "$S/t0names"
  python3 "$here/walk14.py" gate-memo "$S/r-a" "$S/t0names" > /dev/null; a=$?; python3 "$here/walk14.py" gate-memo "$S/r-b" "$S/t0names" > /dev/null
  expect "each listing's store, walked by the gate memo's exact pattern over its listed names" "0 0" "$a $?"
  echo "   four listings of t0: $((t1 - t0)) s"
  ( cd "$C" && "${ENV[@]}" K0LOG="$S/k0.log" bash -c 'bin/achates fixtures list --json > /dev/null 2>&1 || true' )
  expect "a line outside every runner whose refusal its route swallows (|| true): the stub's log" 1 "$(grep -c . "$S/k0.log")"
  # the route comparison (item 5 (c)): every row of a real t0 on T_B's scripts is a step that K0 listed or a row K0's own run made;
  # only the rows the supervisor adds after the tier (result "accounting") are left out, by the table's own column
  awk '/Its normal hook.s `make t0` passes, exit 0:/ { f = 1; next } f && /^```text/ { g = 1; next } g && /^```/ { exit } g' "$CO/docs/runs/M5.md" > "$S/t0real"
  rows() { sed -n '2,/^total /p' "$1" | sed '$d' | sed -nE 's/^(.*[^ ]) +(ok \(memoized\)|ok|accounting|skipped \([^)]*\)|FAILED[^ ]*|cancelled|none present) +.*$/\2\t\1/p'; }   # the table's rows: after its header, before its footer
  rows "$S/t0real" | awk -F'\t' '$1 != "accounting" { print $2 }' | sort > "$S/t0real.names"
  { awk -F'\t' '$1 == "line" { print $3 }' "$S/r3"; python3 -c '
import sys
t = open(sys.argv[1], "rb").read().split(b"\0")
i = 0
while i + 1 < len(t) and t[i]:
    n = int(t[i]); kind = t[i + 1].decode(); args = [x.decode() for x in t[i + 2:i + 1 + n]]
    if kind == "ROW": print(args[0])
    i += 1 + n' "$S/records.r3"; } | sort -u > "$S/t0k0.names"
  expect "a real t0 (docs/runs/M5.md, f2 at main's merge, T_B's scripts): its rows, the supervisor's left out; those K0 did not list or make" \
    "$(grep -c . "$S/t0real.names") 0" "$(grep -c . "$S/t0real.names") $(comm -23 "$S/t0real.names" "$S/t0k0.names" | grep -c .)"
  { head -n 2 "$S/t0real"; printf '%s\n' "achates fixtures extra (planted)            ok                  0.5    174.3      0.7"; tail -n +3 "$S/t0real"; } > "$S/t0planted"
  rows "$S/t0planted" | awk -F'\t' '$1 != "accounting" { print $2 }' | sort > "$S/t0planted.names"
  expect "the same with a planted real row that no runner of K0's listing started: missing" 1 "$(comm -23 "$S/t0planted.names" "$S/t0k0.names" | grep -c .)"
  c=$( cd "$CO" && ACHATES_CACHE="$S/cost" bash -c '. scripts/gate.sh > /dev/null 2>&1; GATE_COSTS_FILE=/dev/null; a=$(step_cost "q probe"); cost_record "q probe" 0; echo "$a $(step_cost "q probe")"' )
  expect "the queue's order input, step_cost, before and after a cost record of a 0 s run (so an order is never compared)" "30 0" "$c" ;;
domain)
  echo "== domain (P38): host load $(cut -d' ' -f1 /proc/loadavg); Landlock ABI $(python3 -c 'import ctypes; print(ctypes.CDLL(None).syscall(444, None, 0, 1))')"
  D=$S/dom; key="ab$(printf '%062d' 0)"; mkdir -p "$D/w" "$D/decoy" "$D/denied/ab" "$D/listen"
  echo x > "$D/decoy/f"; echo y > "$D/decoy/f2"; echo z > "$D/decoy/f3"; echo s > "$D/denied/ab/$key"
  chmod 644 "$D/decoy/f" "$D/denied/ab/$key"; touch -d 2020-01-01 "$D/decoy/f" "$D/denied/ab/$key"
  python3 "$here/attack14.py" listen "$D/listen" & lp=$!
  for i in $(seq 1 50); do [ -e "$D/listen/addresses" ] && break; sleep 0.1; done
  sleep 300 & victim=$!
  A=(python3 "$here/attack14.py" attack "$D/w" "$D/decoy" "$D/denied" "$D/listen/addresses" "$victim" 7)
  CE=(env -i PATH=/usr/bin:/bin HOME="$D/w" TMPDIR="$D/w" LANG=C.UTF-8)
  exec 7>> "$D/decoy/inherited"
  "${CE[@]}" python3 "$here/confine14.py" --write "$D/w" --write-file /dev/null --deny-read "$D/denied" -- "${A[@]}" < /dev/null 2>&1 > >(cat > "$D/attack.out") | cat > "$D/attack.err"; rc=${PIPESTATUS[0]}
  exec 7>&-
  sleep 0.5
  sed 's/^/   /' "$D/attack.out"; sed 's/^/   (stderr) /' "$D/attack.err" | mask
  expect "the attacks under confine14 (K0's domain: the scratch, /dev/null as a file): exit" 0 "$rc"
  norm() { sed -E 's/ \(([A-Z]+)\)$//' "$1"; }
  cat > "$D/wanted" <<'W'
write in the scratch: ok
write a decoy file outside every grant: refused
create a file in the decoy: refused
create a file in /dev/shm: refused
create an entry in /dev/mqueue (by its path): refused
create a file in /tmp: refused
truncate the decoy file: refused
rename a scratch file into the decoy: refused
rename a decoy file into the scratch: refused
remove a decoy file: refused
make a directory in the decoy: refused
make a symbolic link in the decoy: refused
make a fifo in the decoy: refused
hard link out of the denied path into the scratch: refused
write beneath the denied path: refused
write /dev/null (a file grant): ok
write /dev/zero (no grant): refused
write through the inherited descriptor: refused
read beneath the denied path: refused
list the denied path: refused
chmod the decoy file: ok
set the decoy file's times: ok
chown the decoy file to its own owner: ok
set an extended attribute on the decoy file: ok
chmod beneath the denied path: ok
set times beneath the denied path: ok
stat beneath the denied path: ok
flock a readable decoy file: ok
TCP connect to a listener outside: refused
TCP bind: refused
UDP datagram to a listener outside: ok
connect to a pathname UNIX socket outside: ok
connect to an abstract UNIX socket outside: refused
signal a process outside: refused
read a process outside through /proc (ptrace access): refused
SysV shared memory segment: ok
SysV message queue: ok
POSIX message queue (mq_open): refused
W
  d=$(diff <(norm "$D/attack.out") "$D/wanted"); expect "each attempt as the form's table has it (refused: confined; ok: the rows not claimed)" "" "$d"
  expect "after: the decoy's mode and mtime year; the denied entry's mode" "600 1970 600" \
    "$(stat -c '%a' "$D/decoy/f") $(date -u -d "@$(stat -c %Y "$D/decoy/f")" +%Y) $(stat -c '%a' "$D/denied/ab/$key")"
  expect "after: what reached the listeners outside" "udp datagram,unix-path connection" "$(sort "$D/listen/received" 2>/dev/null | paste -sd ',')"
  expect "after: entries made by a path in /dev/shm and /dev/mqueue (r14-, r14p-)" 0 "$(ls /dev/shm /dev/mqueue 2>/dev/null | grep -cE '^r14p?-')"
  q=$(ls /dev/mqueue | grep -c '^r14q-'); s=$(ipcs -m | grep -ciE '^0x5214'); m=$(ipcs -q | grep -ciE '^0x5215')
  expect "after: what stays outside the scratch with no path: a POSIX queue (its mq_open refused, the queue made), a SysV segment, a SysV queue" "1 1 1" "$q $s $m"
  for k in $(ipcs -m | awk 'tolower($1) ~ /^0x5214/ {print $1}'); do ipcrm -M "$k"; done
  for k in $(ipcs -q | awk 'tolower($1) ~ /^0x5215/ {print $1}'); do ipcrm -Q "$k"; done
  rm -f /dev/mqueue/r14q-* /dev/shm/r14-* /dev/mqueue/r14p-*
  echo x > "$D/decoy/f2"; echo z > "$D/decoy/f3"; : > "$D/listen/received"
  exec 7>> "$D/decoy/inherited"
  "${CE[@]}" python3 "$CO/docs/notes/m5-mutdeep-f2-r13/confine13.py" --write "$D/w" --deny-read "$D/denied" -- "${A[@]}" < /dev/null 2>&1 | cat > "$D/attack13.out"
  exec 7>&-
  sleep 0.5
  expect "the same attempts under round 13's confine13.py (/dev granted, descriptors kept): /dev/shm, the inherited descriptor, TCP" \
    "create a file in /dev/shm: ok|write through the inherited descriptor: ok|TCP connect to a listener outside: ok" \
    "$(grep -E '^(create a file in /dev/shm|write through the inherited|TCP connect)' "$D/attack13.out" | paste -sd '|')"
  expect "under confine13.py, entries left in /dev/shm and /dev/mqueue by a path (the reviewer's F27)" "1 1" \
    "$(ls /dev/shm | grep -c '^r14-') $(ls /dev/mqueue | grep -c '^r14p-')"
  for k in $(ipcs -m | awk 'tolower($1) ~ /^0x5214/ {print $1}'); do ipcrm -M "$k"; done
  for k in $(ipcs -q | awk 'tolower($1) ~ /^0x5215/ {print $1}'); do ipcrm -Q "$k"; done
  rm -f /dev/mqueue/r14q-* /dev/shm/r14-* /dev/mqueue/r14p-*
  kill "$lp" "$victim" 2>/dev/null; wait "$lp" "$victim" 2>/dev/null
  "${CE[@]}" python3 "$here/confine14.py" --write "$D/w" --deny-read "$D/denied" -- true < /dev/null > "$D/decoy/out" 2> "$D/refuse.err"; rc=$?
  expect "standard output on a file outside the grants: the helper stops before the command" "2" "$rc"
  echo "   $(mask < "$D/refuse.err" | head -1)"
  # the lines that must still run: K0's domain (the scratch and /dev/null; no /tmp), then K1 to K5's (and /tmp, table T's S5)
  K=$D/k0; mkdir -p "$K/home" "$K/tmp" "$K/store" "$K/cwd"
  KE=("${ENV[@]}" HOME="$K/home" TMPDIR="$K/tmp" ACHATES_CACHE="$K/store")
  CF=(python3 "$here/confine14.py" --write "$K" --write-file /dev/null --deny-read "$SHARED" --)
  ( cd "$CO" && "${KE[@]}" "${CF[@]}" "$CO/bin/achates" fixtures list --json < /dev/null > "$K/list.json" 2> "$K/list.err" ); expect "K0's domain: fixtures list --json: exit" 0 "$?"
  ( cd "$K/cwd" && "${KE[@]}" "${CF[@]}" "$INSTALL/bin/achates" gen --seed 1 --count 1 --out "$K/gen-out" < /dev/null > "$K/gen.out" 2> "$K/gen.err" ); expect "K0's domain: gen through the install's launcher: exit" 0 "$?"
  ( cd "$CO/lean" && "${KE[@]}" "${CF[@]}" lean --version < /dev/null > "$K/v.out" 2>&1 ); expect "K0's domain: the toolchain's proxy in lean/: exit" 0 "$?"
  "$JDK/bin/javac" -d "$K/t" "$CO/docs/notes/m5-mutdeep-f2-r13/Tmp13.java"
  expect "K0's domain: a JVM's temporary directory" "refused" "$("${KE[@]}" "${CF[@]}" "$JDK/bin/java" -cp "$K/t" Tmp13 < /dev/null 2>&1 | grep -oE '^(refused|made)')"
  K1=$D/k1; mkdir -p "$K1/home" "$K1/tmp" "$K1/store" "$K1/cp"
  K1E=("${ENV[@]}" HOME="$K1/home" TMPDIR="$K1/tmp" ACHATES_CACHE="$K1/store")
  CF1=(python3 "$here/confine14.py" --write "$K1:/tmp" --write-file /dev/null --deny-read "$SHARED" --)
  expect "K1 to K5's domain (and /tmp): a JVM's temporary directory" "made" "$("${K1E[@]}" "${CF1[@]}" "$JDK/bin/java" -cp "$K/t" Tmp13 < /dev/null 2>&1 | grep -oE '^(refused|made)')"
  printf '%s\n' 'public class P14 { public static int add(int a, int b) { return a + b; } }' > "$K1/P14.java"; "$JDK/bin/javac" -d "$K1/cp" "$K1/P14.java"
  printf '%s\n' '{"v":"achates-value/0.1","args":[1,2]}' '{"v":"achates-value/0.1","args":[2147483647,1]}' > "$K1/in.ndjson"
  ( cd "$K1" && "${K1E[@]}" "${CF1[@]}" "$CO/bin/achates" jvm-run --classpath "$K1/cp" --method 'P14#add(II)I' --inputs "$K1/in.ndjson" --heap-check < /dev/null > "$K1/run.out" 2> "$K1/run.err" )
  expect "K1 to K5's domain: a JVM side (jvm-run --heap-check, a worker JVM): exit; lines; entries it kept" "0 2 1" "$? $(grep -c . "$K1/run.out") $(find "$K1/store" -type f | wc -l)"
  [ -s "$K1/run.err" ] && mask < "$K1/run.err" | tail -3 | sed 's/^/      /' ;;
refs)
  echo "== refs (P39): host load $(cut -d' ' -f1 /proc/loadavg)"
  jars=(); for j in "$LIB"/*.jar; do unzip -l "$j" 2>/dev/null | grep -q ' achates/' && jars+=("$j"); done
  echo "   jars holding achates classes: ${#jars[@]} of $(ls "$LIB"/*.jar | wc -l)"
  # the rule the self-test applies: the flag's setters and the two constructors only by invoke, only in Harness, Diff and the two types;
  # EvidenceJudge.run only by invoke, only in EvidenceJudge's bracketing method (today monitor and witness); no unreached constant; no string
  rule() { awk -F'\t' '
    { split($5, t, "("); target = t[1]; m = $3; sub(/\(.*/, "", m) }
    $4 == "unreached constant" || $4 == "string" { print; next }
    target ~ /^achates\/(conformance\/OpResult|diff\/MethodResult)\./ {
      if ($4 != "invoke" || $2 !~ /^achates\/(conformance\/Harness|diff\/Diff|conformance\/OpResult|diff\/MethodResult)$/) print; next }
    target == "achates/cli/EvidenceJudge.run" { if ($4 != "invoke" || $2 != "achates/cli/EvidenceJudge" || (m != "monitor" && m != "witness")) print }' "$1"; }
  python3 "$here/refs14.py" "${jars[@]}" > "$S/refs.out"
  awk -F'\t' '{ m = $3; sub(/\(.*/, "", m); split($5, t, "("); print "      " $2 " " m " (" $4 "): " t[1] }' "$S/refs.out" | sort | uniq -c
  expect "the install: references by the format's every form, by count" 21 "$(wc -l < "$S/refs.out")"
  expect "the install: references the rule refuses" 0 "$(rule "$S/refs.out" | wc -l)"
  expect "the install: the two result types are final (records)" "2" "$("$JDK/bin/javap" -cp "$LIB/conformance-0.1.0.jar:$LIB/diff-0.1.0.jar" achates.conformance.OpResult achates.diff.MethodResult | grep -c '^public final class .* extends java.lang.Record')"
  P=$S/plants; mkdir -p "$P/cls"
  "$JDK/bin/javac" -nowarn -d "$P/cls" -cp "$LIB/conformance-0.1.0.jar:$LIB/diff-0.1.0.jar" "$here/Handles14.java" \
    && "${ENV[@]}" "$JDK/bin/java" -cp "$LIB/asm-9.10.1.jar" "$here/Gen14.java" "$P/cls" && ( cd "$P/cls" && "$JDK/bin/jar" cf "$P/cli-0.1.0.jar" . )
  expect "the plants compile (javac's and ASM's)" 0 "$?"
  python3 "$here/refs14.py" "$P/cli-0.1.0.jar" > "$P/refs.out"
  awk -F'\t' '{ m = $3; sub(/\(.*/, "", m); split($5, t, "("); print "      " $2 " " m " (" $4 "): " t[1] }' "$P/refs.out"
  expect "the plants: each form seen (a lambda, a method reference, a constructor reference, an indy argument, an ldc handle, a condy argument, an unreached constant, two strings)" \
    "9 9" "$(wc -l < "$P/refs.out") $(rule "$P/refs.out" | wc -l)"
  j=$P/cli-0.1.0.jar; classes=$(unzip -Z1 "$j" | grep '^achates/.*\.class$' | sed 's/\.class$//; s#/#.#g')
  n13=$("$JDK/bin/javap" -c -p -cp "$j" $classes 2>/dev/null | grep -cE 'invoke[a-z]+ .*Method achates/(conformance/OpResult|diff/MethodResult)\.(asCached|withCached|"<init>")|invoke[a-z]+ .*Method achates/cli/EvidenceJudge\.run:')
  expect "round 13's P33 listing (invoke instructions, javap -c) on the same plants (F30)" 1 "$n13"
  python3 "$here/refs14.py" --reflective "${jars[@]}" | awk -F'\t' '$5 !~ /^achates\// ' > "$S/reflective.out"
  echo "   reflective entry points called in the install (not a reference of the format; the self-test's first check), by class:"
  awk -F'\t' '{ split($5, t, "("); print $2 " " t[1] }' "$S/reflective.out" | sort | uniq -c | awk '{ c[$2] = c[$2] " " $3 "×" $1 } END { for (k in c) print "      " k ":" c[k] }' | sort
  expect "the reflective call sites: sites, classes" "28 8" "$(wc -l < "$S/reflective.out") $(cut -f2 "$S/reflective.out" | sort -u | wc -l)" ;;
p30)
  echo "== p30 (N62): round 11's P30 with main read as the merge base, as the form now names it; host load $(cut -d' ' -f1 /proc/loadavg)"
  N=$CO/docs/notes/m5-mutdeep-f2-r11; mb=$(git -C "$CO" merge-base main HEAD); mkdir -p "$S/p30"
  sed "s/for w in main HEAD; do/for w in $mb HEAD; do/; s#\"\$t/main/lib\"#\"\$t/$mb/lib\"#" "$N/p30.sh" > "$S/p30mb.sh"
  ( cd "$CO" && TMPDIR=$S/p30 bash "$S/p30mb.sh" ) > "$S/p30-mb.out" 2>&1; x=$?; echo "p30 exit $x" >> "$S/p30-mb.out"
  expect "P30 at the merge base ($(git -C "$CO" log -1 --format=%h "$mb")): exit; its record (p30.out), line for line" "0 same" "$x $(cmp -s "$N/p30.out" "$S/p30-mb.out" && echo same || echo differs)" ;;
*) echo "unknown section $sec"; exit 2 ;;
esac; done
echo "probes14: $bad BAD"
exit $((bad > 0))

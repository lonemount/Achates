#!/usr/bin/env bash
# Reviewer's probes of M5-mutdeep-f2, step 0, round 9 (decision "M5-mutdeep-f2, the builder's two questions"). Not a fixture and not a gate check.
#   p23     the architect's P23 again, as docs/notes/m5-mutdeep-f2-r9/p23.out gives it (LayeredProbe.java over the install's MemoCache and CompileCache)
#   p24     the architect's P24 again, as p24.out gives it: KeyCode.java with B = A, and B1 to B3 (one byte added to verify's MemoCache.class, to the
#           CLI's DiffCommand.class, to GoldenIr.class), then check K (b) on this branch
#   k       F17, the code half: a CLI class that no key hashes builds a key's fields. B4 = A with EvidenceJudge's key kind changed
#           (evidence-witness/2 -> /3), B5 = A with the differential's startup-ms (10_000 in DiffCommand and in DiffUnits.config) changed; KeyCode
#           A B4 and A B5; then one `achates evidence` of a fixture with no ACCEPT part (no differential, no Lean) four times over one store:
#           A, A, B4, A, counting the store's entries under evidence/ and extract/ after each
#   status  F17, the data half: K (b) leaves STATUS.md open, and the CLI reads the milestone from it (Milestone.current: the first
#           `**Milestone:** M<n>` anywhere). Two scratch roots that differ only in STATUS.md (one line, an old header line kept by a merge, as at
#           M4-S1, item 6), `achates fixtures golden` of one Kotlin fixture with an M3 part and an M5 part over one store; and (b)'s git line on a
#           scratch repository whose branch changed only STATUS.md
#   order   F18: Harness.runOperation on a pool of 4 as item 5 words MC4's conformance progress ("an operation's --mutation-rows line ... as each
#           returns"), over a fresh store and then the same store (every result kept): the order of the lines against the results' order
#   bash tests/fixtures/review/M5-mutdeep-f2/probes9r.sh <scratch: absent or empty> [p23 p24 k status order]
# Every JVM runs in the foreground, one at a time. No Lean build, no Gradle, nothing written to ACHATES_CACHE or the checkout. About 63 CPU s, 35 s.
# Section `order` runs the checkout's built Lean runner (lean/.lake/build/bin/conformance); the others need only the install and build/fixtures.
set -u
here=$(cd "$(dirname "$0")" && pwd); CO=$(cd "$here/../../../.." && pwd)
S=${1:?scratch directory}; shift
if [ -e "$S" ] && [ -n "$(ls -A "$S")" ]; then echo "the scratch directory must be absent or empty"; exit 2; fi
mkdir -p "$S" && S=$(cd "$S" && pwd)
secs=("$@"); [ ${#secs[@]} -eq 0 ] && secs=(p23 p24 k status order)
INST=$CO/frontend/cli/build/install/achates; A=$INST/lib; ASM=$A/asm-9.10.1.jar
CLEAN=(env -u ACHATES_CACHE -u JAVA_OPTS -u ACHATES_OPTS -u JAVA_TOOL_OPTIONS -u JDK_JAVA_OPTIONS -u _JAVA_OPTIONS)
bad=0
expect() { # expect <what> <wanted> <got>
  if [ "$2" = "$3" ]; then echo "   ok   $1: $3"; else echo "   BAD  $1: wanted $2, got $3"; bad=$((bad + 1)); fi
}
# lib <name>: a lib directory of links to A's jars, under $S/<name>
lib() { mkdir -p "$S/$1"; ln -s "$A"/*.jar "$S/$1/"; }
# plant <lib name> <jar> <mode> <entry> [args]: the jar of that lib replaced by a planted copy of A's (or of the lib's own, when already planted)
plant() {
  local d=$S/$1 jar=$2 src=$S/$1/.$2.in; cp "$(readlink -f "$S/$1/$2")" "$src"; rm "$d/$jar"
  java --class-path "$ASM" "$here/tools/Plant9.java" "$3" "$src" "$d/$jar" "$4" "${@:5}" || bad=$((bad + 1))
  rm "$src"
}
keycode() { # keycode <B lib>: KeyCode's verdict line and exit
  local out; out=$(cd "$CO" && java docs/notes/m5-mutdeep-f2-r9/KeyCode.java "$A" "$1" "$CO" 2>&1); local x=$?
  printf '%s\n' "$out" | grep -E '^(DIFF|K:|nest-hashed)'; echo "   KeyCode exit $x"; return $x
}
# install <name> <lib name>: an install (bin/achates copied, lib = the lib)
install() { mkdir -p "$S/$1/bin"; cp "$INST/bin/achates" "$S/$1/bin/"; ln -s "$S/$2" "$S/$1/lib"; }
count() { find "$1" -type f ! -name '.tmp-*' 2>/dev/null | wc -l; }

for sec in "${secs[@]}"; do case $sec in
p23)
  echo "== p23: java --class-path 'frontend/cli/build/install/achates/lib/*' docs/notes/m5-mutdeep-f2-r9/LayeredProbe.java <new empty dir>"
  mkdir "$S/p23"
  out=$(cd "$CO" && java --class-path 'frontend/cli/build/install/achates/lib/*' docs/notes/m5-mutdeep-f2-r9/LayeredProbe.java "$S/p23" 2>&1); x=$?
  printf '%s\n' "$out" | sed 's/^/   /'
  expect "P23 exit" 0 "$x"; expect "P23 checks ok" 26 "$(printf '%s\n' "$out" | grep -c '^ok ')" ;;
p24)
  echo "== p24: java docs/notes/m5-mutdeep-f2-r9/KeyCode.java <A lib> <B lib> <checkout>, A = this checkout's install"
  lib B0; echo "-- B = A (links to A's jars)"; keycode "$S/B0"; expect "B = A" 0 "$?"
  lib B1; plant B1 verify-0.1.0.jar append achates/verify/MemoCache.class
  echo "-- B1: one byte added to verify's MemoCache.class"; keycode "$S/B1"; expect "B1" 1 "$?"
  lib B2; plant B2 cli-0.1.0.jar append achates/cli/DiffCommand.class
  echo "-- B2: one byte added to the CLI's DiffCommand.class"; keycode "$S/B2"; expect "B2" 0 "$?"
  lib B3; plant B3 cli-0.1.0.jar append achates/cli/GoldenIr.class
  echo "-- B3: one byte added to the CLI's GoldenIr.class"; keycode "$S/B3"; expect "B3" 1 "$?"
  echo "-- K (b) on this branch: git diff --name-only main...HEAD -- . ':!mutation' ':!frontend/cli/src' ':!docs' ':!plan' ':!STATUS.md' ':!tests/fixtures/review/M5-mutdeep-f2'"
  kb=$(cd "$CO" && git diff --name-only main...HEAD -- . ':!mutation' ':!frontend/cli/src' ':!docs' ':!plan' ':!STATUS.md' ':!tests/fixtures/review/M5-mutdeep-f2')
  expect "K (b) paths" 0 "$(printf '%s' "$kb" | grep -c .)" ;;
k)
  echo "== k: a key's fields built by CLI classes that no key hashes (F17)"
  lib B4; plant B4 cli-0.1.0.jar ldc achates/cli/EvidenceJudge.class evidence-witness/2 evidence-witness/3
  echo "-- B4: EvidenceJudge's key kind evidence-witness/2 -> evidence-witness/3 (EvidenceJudge.java:312)"; keycode "$S/B4"; expect "KeyCode A B4" 0 "$?"
  lib B5; plant B5 cli-0.1.0.jar long achates/cli/DiffCommand.class 10000 10001; plant B5 cli-0.1.0.jar long achates/cli/DiffUnits.class 10000 10001
  echo "-- B5: the differential's startup-ms 10_000 -> 10_001 (DiffCommand.java:227, DiffUnits.java:105; Diff.java:169 puts it in diff-result/5)"
  keycode "$S/B5"; expect "KeyCode A B5" 0 "$?"
  [ -d "$S/B0" ] || lib B0; install IA B0; install IB4 B4; st=$S/store-k; mkdir -p "$st"
  fx=tests/fixtures/java/ownership/OwnMoveTwice.java
  echo "-- achates evidence --root <checkout> --cache <store> --built <checkout>/build/fixtures $fx (REJECT only: no unit, no Lean)"
  n=0
  for who in IA IA IB4 IA; do
    n=$((n + 1))
    out=$(cd "$S" && "${CLEAN[@]}" "$S/$who/bin/achates" evidence --root "$CO" --cache "$st" --built "$CO/build/fixtures" "$CO/$fx" 2>&1); x=$?
    ev[$n]=$(count "$st/evidence"); ex[$n]=$(count "$st/extract")
    echo "   run $n ($who): exit $x; store: evidence/ ${ev[$n]} entries, extract/ ${ex[$n]}; $(printf '%s\n' "$out" | grep -E 'method|judged|fail' | tail -n 1)"
  done
  expect "run 2 (A again) keeps every witness" "${ev[1]}" "${ev[2]}"
  expect "run 3 (B4) adds one entry per witness run: keys moved" "$((2 * ev[1]))" "${ev[3]}"
  expect "run 3 (B4) moves no extraction key" "${ex[1]}" "${ex[3]}"
  expect "run 4 (A again) adds nothing" "${ev[3]}" "${ev[4]}" ;;
status)
  echo "== status: STATUS.md, which K (b) leaves open, moves an extraction key (F17)"
  [ -d "$S/B0" ] || lib B0; [ -d "$S/IA" ] || install IA B0
  fx=tests/fixtures/kotlin/spec/KtIntrinsicsCheckNotNull.kt
  tok=$(grep -n '^\*\*Milestone:\*\* M' "$CO/STATUS.md" | head -1 | cut -d: -f1)
  for r in R1 R2; do mkdir -p "$S/$r/$(dirname "$fx")"; cp "$CO/$fx" "$S/$r/$fx"; done
  cp "$CO/STATUS.md" "$S/R1/STATUS.md"
  awk -v t="$tok" 'NR == t { print "**Milestone:** M4 (an old header line, brought back by a merge)"; print "" } { print }' "$CO/STATUS.md" > "$S/R2/STATUS.md"
  echo "   R1's STATUS.md is the checkout's; R2's has one line more, above line $tok: $(diff "$S/R1/STATUS.md" "$S/R2/STATUS.md" | grep '^>' | head -1)"
  st=$S/store-status; mkdir -p "$st"; n=0
  for r in R1 R1 R2; do
    n=$((n + 1))
    out=$(cd "$S" && "${CLEAN[@]}" "$S/IA/bin/achates" fixtures golden --root "$S/$r" --cache "$st" --built "$CO/build/fixtures" "$S/$r/$fx" 2>&1); x=$?
    ex[$n]=$(count "$st/extract")
    echo "   run $n ($r): exit $x ($(printf '%s\n' "$out" | grep -m1 '^golden IR:' | sed 's/, milestone/; milestone/')); extract/ ${ex[$n]} entries; first milestone token: $(grep -o '\*\*Milestone:\*\*[[:space:]]*M[0-9]*' "$S/$r/STATUS.md" | head -1)"
  done
  expect "run 2 (R1 again) keeps the extraction" "${ex[1]}" "${ex[2]}"
  [ "${ex[3]}" -gt "${ex[2]}" ] && echo "   ok   run 3 (R2) computes and keeps a new extraction: the key moved (${ex[2]} -> ${ex[3]})" \
    || { echo "   BAD  run 3 (R2): no new extraction entry"; bad=$((bad + 1)); }
  echo "-- K (b) on a branch that changed only STATUS.md (scratch repository)"
  G=$S/gitb; mkdir -p "$G"; g() { git -C "$G" -c core.hooksPath=/dev/null -c user.name=r -c user.email=r@example.invalid -c commit.gpgsign=false "$@"; }
  g init -q -b main; cp "$S/R1/STATUS.md" "$G/STATUS.md"; mkdir -p "$G/frontend/x"; echo x > "$G/frontend/x/A.java"; g add -A; g commit -qm base
  g checkout -q -b f2; cp "$S/R2/STATUS.md" "$G/STATUS.md"; g commit -qam 'status only'
  kb=$(g diff --name-only main...HEAD -- . ':!mutation' ':!frontend/cli/src' ':!docs' ':!plan' ':!STATUS.md' ':!tests/fixtures/review/M5-mutdeep-f2')
  echo "   changed: $(g diff --name-only main...HEAD | tr '\n' ' ')"
  expect "K (b) paths for a STATUS.md-only change" 0 "$(printf '%s' "$kb" | grep -c .)" ;;
order)
  echo "== order: MC4's conformance pool as item 5 words it, \"an operation's --mutation-rows line ... as each returns\" (F18)"
  ops=jdk_arraycopy_i,iadd,iand,imul,ineg,ior,ishl,isub,ixor; st=$S/store-order; mkdir -p "$st"
  echo "   ops (submitted in this order): $ops; jobs 4 (ConformanceCommand's default: min(4, processors) = $(nproc) here); profile smoke"
  out=$(cd "$CO" && "${CLEAN[@]}" java --class-path "$A/*" "$here/tools/Order9.java" "$CO" "$st" "$ops" 4 2>&1); x=$?
  printf '%s\n' "$out" | sed 's/^/   /'; expect "Order9 exit" 0 "$x"
  printf '%s\n' "$out" | grep -q "the lines' order is the results' order: false" \
    && echo "   ok   in at least one run, the lines as each returns are not in the results' order" \
    || echo "   note: this run's lines came in the results' order (the order is the threads'; run again)" ;;
*) echo "unknown section $sec"; exit 2 ;;
esac; done
echo "== $bad unexpected"
exit $((bad > 0))

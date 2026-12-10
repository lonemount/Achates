#!/usr/bin/env bash
# Reviewer fixtures for M4-T1e (lean/AchatesExec/Java/Field.lean: the ten field operations; Java/Exn.lean: how an application exception
# class is a value; docs/reviews/M4-T1e.md). Usage, from anywhere:
#   tests/fixtures/review/M4-T1e/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_fixtures); `achates evidence` judges FieldOps.asm once the
# tasks its waiting entry in STATUS.md names are done. Needs lake (the pinned toolchain), javac and java (the pinned JDK 21), the CLI's
# install (frontend/cli/build/install/achates/lib, for the ASM jar and bin/achates fixtures build) and a built lean/ (`lake build
# AchatesExec`, run here when stale). It reads no golden and no product code.
#
# The property: each of the ten operations of docs/naming.md "Fields (M4)" computes what JVMS 6.5 gives `getfield` and `putfield` on the
# pinned JVM: a null receiver throws NullPointerException and nothing else, after the value has been evaluated; a store into a
# boolean, byte, short or char field keeps the low bit, the low 8 or the low 16 bits of the int, at every class-file version and in
# every execution mode (D10; standing condition 1 of docs/promise/assumptions.md), and a read sign-extends a byte and a short and
# zero-extends a char; an int, a long and a reference are stored and read as they are; a store leaves the other fields alone; a new
# object's fields are zero; and a thrown application exception class is `JExn.sub` of its superclass's value, whose chain is the
# JDK's, and whose name the value format prints ("Exceptions").
#   1. cases.txt through tools/Probe.java (hand-made bytecode on the pinned JVM: the int goes into the field as it is, which javac
#      never lets happen; the class with the fields assembled at class-file versions 49, 50, 52 and 65) and through tools/Runtime.lean
#      (the same probes written as the emitter will write the IR: `check.nonnull` as a step, then the operation with the projection or
#      the update of a structure, a write rebinding the object; and bare, the operation alone): the two outputs must be equal line
#      for line. 840 cases: 28 values through a field of each of the six types at each of the four versions (672), 8 exhaustive sums
#      over -70000..70000 (the four narrow types at versions 49 and 65), the zeros of a new object, the frame, two stores, the null
#      receiver (a read, a write, with and without the IR's check), the value evaluated before the receiver is tested (1 / v into a
#      field of null), an array field written through, an object field, the null field of a new object, four application exception
#      classes thrown (`p.A$MyExn`, `p.A$1` under it, `p.E` under Exception, `p.F` under IllegalStateException), their superclass
#      chains and the twelve predefined ones against Class.getSuperclass(), the value format's line for a throw of eight class names
#      (the bridge's writer against a second reading of docs/value-format.md section 7: `$` and a digit after it pass, a non-ASCII
#      letter, a doubled dot, a leading digit and a slash are `bad-class-name`), and the 15 methods of FieldOps.asm (below).
#   2. FieldOps.asm: the judged fixture (milestone M4, ACCEPT, diff+monitor; it waits for the M4 pipeline by STATUS.md's entry for
#      this directory, and is judged by the harness then). Here: `achates fixtures lint` accepts its header, `achates fixtures build`
#      assembles its three classes, the JVM loads them under -Xverify:all, and its 15 methods answer the `fx` cases of check 1 as the
#      runtime does (the fixture's verdict, read a second time). Its constructor stores `new int[0]` into fA (ownership section 4,
#      definite assignment: M4-T2a's finding A4), so `fx fresh` is 1000 where the probe's class X, with no constructor, gives 1100.
# With --deep (`make deep`): the JVM's answers are the same in the interpreter, with C1 and by default; and four plants in copies of
# lean/ (a byte read zero-extending, the boolean store's mask replaced by != 0, a char store keeping 15 bits, the null test of a read
# throwing ArithmeticException) are each caught by check 1.
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0; oks=0   # every check prints exactly one ok or FAIL line; the summary counts them against the number of checks
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; oks=$((oks + 1)); }

for t in lake javac java; do command -v "$t" > /dev/null || { echo "M4-T1e review: FAIL $t is not on PATH" >&2; exit 1; }; done
achates="$root/bin/achates"
[ -x "$achates" ] || { echo "M4-T1e review: FAIL $achates is missing" >&2; exit 1; }
"$achates" --version > /dev/null || { echo "M4-T1e review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; the runs below must not start Gradle beside the gate
jvm=(-XX:ActiveProcessorCount=1)
if [ "$deep" = 0 ]; then jvm+=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData); fi   # the gate part: the flags the gate gives the CLI
asm=""
for d in "$root/frontend/cli/build/install/achates/lib" "${GRADLE_USER_HOME:-$HOME/.gradle}/caches/modules-2/files-2.1" "${GRADLE_RO_DEP_CACHE:-/nonexistent}/modules-2/files-2.1" \
         "${ACHATES_GRADLE_SHARED_HOME:-/nonexistent}/caches/modules-2/files-2.1" "$root/.gradle-user/caches/modules-2/files-2.1" "$HOME/.gradle/caches/modules-2/files-2.1"; do
  [ -d "$d" ] || continue
  asm="$(find "$d" -name 'asm-9.10.1.jar' 2>/dev/null | head -1)"
  [ -n "$asm" ] && break
done
[ -n "$asm" ] || { echo "M4-T1e review: FAIL no asm-9.10.1.jar (the CLI's install or a Gradle cache)" >&2; exit 1; }
( cd "$root/lean" && lake build AchatesExec ) > "$tmp/lake.txt" 2>&1 || { echo "M4-T1e review: FAIL lake build of lean/ failed" >&2; cat "$tmp/lake.txt" >&2; exit 1; }

echo "== 2. FieldOps.asm: the header, the assembly, the JVM's verifier"
if "$achates" fixtures lint --with-waiting "$here/FieldOps.asm" > "$tmp/lint.txt" 2>&1 && grep -q '1 valid, 0 error' "$tmp/lint.txt"; then ok "FieldOps.asm: the header passes the lint ($(tail -1 "$tmp/lint.txt"))"
else cat "$tmp/lint.txt" | head -10; fail "FieldOps.asm: the lint rejects the header"; fi
if "$achates" fixtures build --with-waiting --out "$tmp/fx" "$here/FieldOps.asm" > "$tmp/build.txt" 2>&1 && grep -q 'FieldOps.asm: 3 class file(s), 15 judged method(s)' "$tmp/build.txt"; then ok "FieldOps.asm: assembled ($(grep 'FieldOps.asm:' "$tmp/build.txt" | head -1))"
else cat "$tmp/build.txt" | head -10; fail "FieldOps.asm: achates fixtures build did not assemble its 3 classes and 15 methods"; fi
fxdir="$(dirname "$(find "$tmp/fx" -name 'FieldOps.class' 2>/dev/null | head -1)")/.."
[ -f "$fxdir/review/FieldOps.class" ] || { fail "FieldOps.asm: no review/FieldOps.class under $tmp/fx"; fxdir=""; }

echo "== 1. cases.txt: the pinned JVM (tools/Probe.java) against lean/AchatesExec (tools/Runtime.lean)"
ncases="$(grep -cvE '^\s*(#|$)' "$here/cases.txt")"
if javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -cp "$asm" -d "$tmp/classes" "$here/tools/Probe.java" > "$tmp/javac.txt" 2>&1; then ok "tools/Probe.java compiles"
else cat "$tmp/javac.txt" | head -10; fail "tools/Probe.java does not compile"; fi
probe() {   # probe <log> [jvm flags...]: the JVM's answers, the assembled fixture loaded with every class verified
  local log="$1"; shift
  java "$@" -Xverify:all -cp "$asm:$tmp/classes" Probe "$here/cases.txt" ${fxdir:+"$fxdir"} > "$log" 2>&1
}
if probe "$tmp/jvm.txt" "${jvm[@]}" && [ "$(grep -c ' => ' "$tmp/jvm.txt")" = "$ncases" ] && ! grep -q 'no such probe' "$tmp/jvm.txt"; then
  ok "the JVM answered the $ncases cases (the fixture's 15 methods verified and called)"
else tail -5 "$tmp/jvm.txt"; fail "the JVM did not answer every case ($(grep -c ' => ' "$tmp/jvm.txt") of $ncases)"; fi
if ( cd "$root/lean" && ACHATES_REVIEW_CASES="$here/cases.txt" lake env lean "$here/tools/Runtime.lean" ) > "$tmp/lean.txt" 2>&1 \
   && ! grep -qE '^[^ ]*: (error|warning)' "$tmp/lean.txt" && [ "$(grep -c ' => ' "$tmp/lean.txt")" = "$ncases" ]; then
  ok "the runtime answered the $ncases cases"
else grep -E 'error|warning' "$tmp/lean.txt" | head -10; fail "tools/Runtime.lean did not answer every case ($(grep -c ' => ' "$tmp/lean.txt") of $ncases)"; fi
if diff "$tmp/jvm.txt" "$tmp/lean.txt" > "$tmp/diff.txt" && [ "$(grep -c ' => ' "$tmp/jvm.txt")" -ge 800 ] && [ "$(grep -c '^sum ' "$tmp/jvm.txt")" -ge 8 ] \
   && [ "$(grep -c '^chain ' "$tmp/jvm.txt")" -ge 16 ] && [ "$(grep -c '^encode ' "$tmp/jvm.txt")" -ge 8 ] && [ "$(grep -c '^fx ' "$tmp/jvm.txt")" -ge 100 ] \
   && ! grep -q 'no such' "$tmp/lean.txt"; then
  ok "the runtime agrees with the JVM on every case ($(grep -c ' => ' "$tmp/jvm.txt"): $(grep -c '^sum ' "$tmp/jvm.txt") exhaustive sums, $(grep -c '^chain ' "$tmp/jvm.txt") chains, $(grep -c '^encode ' "$tmp/jvm.txt") value-format lines, $(grep -c '^fx ' "$tmp/jvm.txt") calls of the fixture)"
else head -20 "$tmp/diff.txt"; fail "the runtime and the JVM differ on $(grep -c '^[<>]' "$tmp/diff.txt") lines (above: < the JVM, > the runtime)"; fi
missing=0
# the lines the review rests on, pinned by their text (a JVM that answered otherwise would fail the diff above; these say what was seen)
for want in 'rtB49 300 => 44' 'rtB 300 => 44' 'rtZ49 2 => 0' 'rtZ 3 => 1' 'rtC50 -1 => 65535' 'rtS52 32768 => -32768' \
            'putOrder 0 => throws java.lang.ArithmeticException' 'putOrder 1 => throws java.lang.NullPointerException' 'fresh => 1100' \
            'throwApp 1 => throws p.A$1' 'encode p.A$1 => {"throw":"p.A$1"}' 'encode p.Ä => {"fail":"bad-class-name"}' \
            'fx boolRt 2 => 0' 'fx byteRt 300 => 44' 'fx throwAnon -3 => throws review.FieldOps$1' 'fx fresh => 1000'; do
  grep -qxF "$want" "$tmp/jvm.txt" || { echo "     the JVM did not answer '$want': $(grep -F "${want%% =>*} " "$tmp/jvm.txt" | head -1)"; missing=$((missing + 1)); }
done
if [ "$missing" = 0 ]; then ok "the pinned lines are in the JVM's answers (the narrowing at versions 49 to 65, the order of the receiver's test, the zeros, the names, the fixture's constructor)"
else fail "$missing pinned line(s) are not in the JVM's answers"; fi

if [ "$deep" = 1 ]; then
  echo "== deep. the three execution modes of the JVM, and four plants in copies of lean/"
  probe "$tmp/jvm-int.txt" -XX:ActiveProcessorCount=1 -Xint
  probe "$tmp/jvm-c1.txt" -XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1
  if cmp -s "$tmp/jvm.txt" "$tmp/jvm-int.txt" && cmp -s "$tmp/jvm.txt" "$tmp/jvm-c1.txt"; then ok "deep: the interpreter, C1 and the default JVM give the same answers"
  else diff "$tmp/jvm.txt" "$tmp/jvm-int.txt" | head -5; diff "$tmp/jvm.txt" "$tmp/jvm-c1.txt" | head -5; fail "deep: the JVM's answers differ between execution modes"; fi
  plant() {   # plant <name> <sed script> <what>: a copy of lean/ (its build too, so that only Field.lean and the root are rebuilt) with the change must disagree with the JVM
    local name="$1" script="$2" what="$3"
    local copy="$tmp/plant-$name"
    mkdir -p "$copy"; ( cd "$root/lean" && tar -cf - . ) | ( cd "$copy" && tar -xf - )
    sed -i "$script" "$copy/AchatesExec/Java/Field.lean"
    if ( cd "$root/lean" && cat AchatesExec/Java/Field.lean ) | cmp -s - "$copy/AchatesExec/Java/Field.lean"; then fail "deep: could not plant $what: the copy equals lean/"; return; fi
    ( cd "$copy" && lake build AchatesExec ) > "$copy/build.txt" 2>&1 || { tail -5 "$copy/build.txt"; fail "deep: the copy with $what does not build"; return; }
    ( cd "$copy" && ACHATES_REVIEW_CASES="$here/cases.txt" lake env lean "$here/tools/Runtime.lean" ) > "$copy/lean.txt" 2>&1 || true
    if diff "$tmp/jvm.txt" "$copy/lean.txt" > "$copy/diff.txt"; then fail "deep: planted $what: check 1 does not see it"
    elif [ "$(grep -c ' => ' "$copy/lean.txt")" != "$(grep -c ' => ' "$tmp/jvm.txt")" ]; then tail -3 "$copy/lean.txt"; fail "deep: planted $what: the copy did not answer every case (an error is not a caught plant)"
    else ok "deep: planted $what: $(grep -c '^[<>]' "$copy/diff.txt") lines differ from the JVM"; fi
  }
  plant bzero '/^sealed def getfieldB/,/pure/ s/pure (x.signExtend 32)/pure (x.setWidth 32)/' "getfieldB zero-extending"
  plant zmask 's/JField.storeField o set ((v \&\&\& 1#32) == 1#32)/JField.storeField o set (v != 0#32)/' "the boolean field's mask (& 1) replaced by != 0"
  plant c15   '/^sealed def putfieldC/,/JField/ s/JField.storeField o set (v.setWidth 16)/JField.storeField o set ((v.setWidth 15).setWidth 16)/' "putfieldC keeping 15 bits"
  plant nullx '/^def loadField/,/some c/ s/| none => .throw JExn.nullPointerException/| none => .throw JExn.arithmeticException/' "a read of null throwing ArithmeticException"
fi

want=7; [ "$deep" = 1 ] && want=12   # 2 of check 2, 5 of check 1; --deep: the modes and four plants
if [ "$((oks + fails))" != "$want" ]; then fail "only $((oks + fails)) of $want checks reported (a check was skipped or the script was cut short)"; fi
echo "M4-T1e review: $fails failed$([ "$deep" = 1 ] && echo ' (--deep: the modes and the plants ran)')"
if [ "$fails" = 0 ]; then echo "M4-T1e review fixtures: all ok"; else echo "M4-T1e review fixtures: FAILED" >&2; exit 1; fi

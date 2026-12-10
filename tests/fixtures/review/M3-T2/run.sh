#!/usr/bin/env bash
# Reviewer fixtures for M3-T2 (lean/AchatesExec/Java/Array.lean and Conv.lean: the 41 array and narrow-type operations; docs/reviews/M3-T2.md).
# Usage, from anywhere:
#   tests/fixtures/review/M3-T2/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist yet; the gate runs this script (scripts/gate.sh, review_fixtures). Needs lake
# (the pinned toolchain), javac and java (the pinned JDK 21), the CLI's install (frontend/cli/build/install/achates/lib, for the ASM jar)
# and a built lean/ (`lake build AchatesExec`, run here when stale). It reads no fixture, no golden and no product code.
#
# The property: each operation of docs/naming.md "Arrays (M3)" and "Conversions" computes what JVMS 6.5 gives its instruction, with the
# JVM's order of exceptions (the reference, then the index; every count of a multianewarray before anything is made) and the JVM's
# narrowing and widening (bastore into a boolean[] keeps the low bit; baload and saload sign-extend, caload zero-extends; ireturn
# narrows a byte, short, char or boolean result; a narrow parameter enters as its value), and the compiled code of a model does no
# work the JVM does not do.
#   1. cases.txt through tools/Probe.java (hand-made bytecode on the pinned JVM: a value javac would never let reach the instruction
#      does) and through tools/Runtime.lean (the same probes written as the emitter will write the IR: the checks as steps, then the
#      operation, a store rebinding its local, a written row stored back): the two outputs must be equal line for line. 258 cases:
#      the round trips of the six element types, the three narrowing conversions, the four `ireturn` narrowings, three narrow
#      parameters, the reference before the index on loads, stores, arraylength and aaload, the index test on lengths 0 to 3 with
#      MIN, -1, length, MAX, a store's frame and a second store, newarray's count and zero, multianewarray's counts (a negative one
#      below a zero), the operation alone without the steps (its own test of every count), its shape to three dimensions, a null
#      row, a row stored and read back, two rows written and read, ifnull;
#      and 14 exhaustive sums over -70000..70000 (every 16-bit and 8-bit pattern, with both signs beyond): the narrow stores and
#      loads, i2b/i2s/i2c, toByte/toShort/toChar/toBool, ofByte/ofShort/ofChar.
#   2. tools/Strict.lean: `new int[0][Integer.MAX_VALUE]` (and a zero count in the middle) is an empty array on the JVM at no cost
#      (JVMS 6.5: "If any of the count values is zero, no subsequent dimensions are allocated"; the JVM's line is in check 1);
#      the model must answer within a few seconds and 1.5 GB (it must not build the dimension below a zero count).
# With --deep (`make deep`): the JVM's answers are the same in the interpreter, with C1 and by default; and three plants in copies of
# lean/ (the boolean[] store's mask dropped, caload sign-extending, a multianewarray count unchecked) are each caught by check 1.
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

for t in lake javac java; do command -v "$t" > /dev/null || { echo "M3-T2 review: FAIL $t is not on PATH" >&2; exit 1; }; done
jvm=()
if [ "$deep" = 0 ]; then jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData); fi   # the gate part: the flags the gate gives the CLI
asm=""
for d in "$root/frontend/cli/build/install/achates/lib" "${GRADLE_USER_HOME:-$HOME/.gradle}/caches/modules-2/files-2.1" "${GRADLE_RO_DEP_CACHE:-/nonexistent}/modules-2/files-2.1" \
         "${ACHATES_GRADLE_SHARED_HOME:-/nonexistent}/caches/modules-2/files-2.1" "$root/.gradle-user/caches/modules-2/files-2.1" "$HOME/.gradle/caches/modules-2/files-2.1"; do
  [ -d "$d" ] || continue
  asm="$(find "$d" -name 'asm-9.10.1.jar' 2>/dev/null | head -1)"
  [ -n "$asm" ] && break
done
[ -n "$asm" ] || { echo "M3-T2 review: FAIL no asm-9.10.1.jar (the CLI's install or a Gradle cache)" >&2; exit 1; }
( cd "$root/lean" && lake build AchatesExec ) > "$tmp/lake.txt" 2>&1 || { echo "M3-T2 review: FAIL lake build of lean/ failed" >&2; cat "$tmp/lake.txt" >&2; exit 1; }

# run_bounded <seconds> <MB> <log> <command...>: the command with a wall-clock limit and a resident-memory limit on it and its
# children (polled every 0.2 s; `lake env lean` runs `lean` as a child); 0 when it exited 0 within both, else 1, the reason in the log.
# (`ulimit -v` is not usable here: lean reserves more address space than it uses and fails to start under a few GB.)
run_bounded() {
  local secs="$1" mb="$2" log="$3"; shift 3
  "$@" > "$log" 2>&1 &
  local pid=$! t=0 rss p c rc v
  while kill -0 "$pid" 2>/dev/null; do
    rss=0
    for p in $pid $(pgrep -P "$pid" 2>/dev/null); do
      for c in $p $(pgrep -P "$p" 2>/dev/null); do
        # a child that has exited and is not reaped yet has a status file with no VmRSS line (awk prints nothing and exits 0),
        # and one that is gone has none: `v` is empty then and counts 0 (round 2: the old line stopped the script with a syntax
        # error on `rss + `, which ended the --deep block early and left the summary saying "all ok"; the summary now counts its checks)
        v="$(awk '/^VmRSS:/ { print $2; exit }' /proc/$c/status 2>/dev/null)"; rss=$(( rss + ${v:-0} ))
      done
    done
    if [ "$rss" -gt $(( mb * 1024 )) ] || [ "$t" -ge $(( secs * 5 )) ]; then
      pkill -KILL -P "$pid" 2>/dev/null; kill -KILL "$pid" 2>/dev/null; wait "$pid" 2>/dev/null
      if [ "$rss" -gt $(( mb * 1024 )) ]; then echo "KILLED: resident memory $(( rss / 1024 )) MB over the limit of $mb MB after $(( t / 5 )) s" >> "$log"
      else echo "KILLED: no answer within $secs s (resident memory $(( rss / 1024 )) MB)" >> "$log"; fi
      return 1
    fi
    sleep 0.2; t=$((t + 1))
  done
  wait "$pid"; rc=$?
  [ "$rc" = 0 ] || echo "EXIT $rc" >> "$log"
  return "$rc"
}

echo "== 1. cases.txt: the pinned JVM (tools/Probe.java) against lean/AchatesExec (tools/Runtime.lean)"
ncases="$(grep -cvE '^\s*(#|$)' "$here/cases.txt")"
if javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -cp "$asm" -d "$tmp/classes" "$here/tools/Probe.java" > "$tmp/javac.txt" 2>&1; then ok "tools/Probe.java compiles"
else cat "$tmp/javac.txt" | head -10; fail "tools/Probe.java does not compile"; fi
if java "${jvm[@]}" -cp "$asm:$tmp/classes" Probe "$here/cases.txt" > "$tmp/jvm.txt" 2>&1 && [ "$(grep -c ' => ' "$tmp/jvm.txt")" = "$ncases" ] && ! grep -q 'no such probe' "$tmp/jvm.txt"; then
  ok "the JVM answered the $ncases cases"
else tail -5 "$tmp/jvm.txt"; fail "the JVM did not answer every case ($(grep -c ' => ' "$tmp/jvm.txt") of $ncases)"; fi
if ( cd "$root/lean" && ACHATES_REVIEW_CASES="$here/cases.txt" lake env lean "$here/tools/Runtime.lean" ) > "$tmp/lean.txt" 2>&1 \
   && ! grep -qE '^[^ ]*: (error|warning)' "$tmp/lean.txt" && [ "$(grep -c ' => ' "$tmp/lean.txt")" = "$ncases" ]; then
  ok "the runtime answered the $ncases cases"
else grep -E 'error|warning' "$tmp/lean.txt" | head -10; fail "tools/Runtime.lean did not answer every case ($(grep -c ' => ' "$tmp/lean.txt") of $ncases)"; fi
# the zeroOuter cases are the JVM's evidence for check 2 (tools/Runtime.lean does not ask the model: today it would not answer)
grep -v '^zeroOuter' "$tmp/jvm.txt" > "$tmp/jvm-cmp.txt"; grep -v '^zeroOuter' "$tmp/lean.txt" > "$tmp/lean-cmp.txt"
if diff "$tmp/jvm-cmp.txt" "$tmp/lean-cmp.txt" > "$tmp/diff.txt" && [ "$(grep -c ' => ' "$tmp/jvm-cmp.txt")" -ge 240 ] && [ "$(grep -c '^sum ' "$tmp/jvm-cmp.txt")" -ge 14 ] \
   && ! grep -q 'no such probe' "$tmp/lean-cmp.txt"; then
  ok "the runtime agrees with the JVM on every case ($(grep -c ' => ' "$tmp/jvm-cmp.txt"), $(grep -c '^sum ' "$tmp/jvm-cmp.txt") exhaustive sums)"
else head -20 "$tmp/diff.txt"; fail "the runtime and the JVM differ on $(grep -c '^[<>]' "$tmp/diff.txt") lines (above: < the JVM, > the runtime)"; fi
for want in 'zeroOuter 0 2147483647 => 0' 'zeroOuter3 3 0 2147483647 => 3' 'zeroOuter3 0 2147483647 2147483647 => 0'; do
  grep -qxF "$want" "$tmp/jvm.txt" && ok "the JVM: $want (no dimension is allocated below a zero count)" || fail "the JVM did not answer '$want': $(grep "^${want%% =>*} " "$tmp/jvm.txt")"
done

echo "== 2. tools/Strict.lean: the model builds nothing below a zero count"
if run_bounded 8 1500 "$tmp/strict.txt" bash -c "cd '$root/lean' && lake env lean '$here/tools/Strict.lean'" \
   && grep -qxF 'new int[0][2147483647].length = 0' "$tmp/strict.txt" && grep -qxF 'new long[3][0][2147483647].length = 3' "$tmp/strict.txt" \
   && grep -qxF 'new long[0][2147483647][2147483647].length = 0' "$tmp/strict.txt" && grep -qxF 'new int[0][-1].length = throws java.lang.NegativeArraySizeException' "$tmp/strict.txt" \
   && grep -qxF 'new int[1][1][0][2147483647].length = 1' "$tmp/strict.txt" && grep -qxF 'new int[2][0][2147483647][2147483647].length = 2' "$tmp/strict.txt" \
   && grep -qxF 'new int[1][0][2147483647][-1].length = throws java.lang.NegativeArraySizeException' "$tmp/strict.txt" \
   && grep -qxF 'M3-T2 Strict: done' "$tmp/strict.txt"; then
  ok "new int[0][MAX], new long[3][0][MAX] and new long[0][MAX][MAX] are answered at once, as on the JVM"
else cat "$tmp/strict.txt" | head -10; fail "the model does not answer a multianewarray with a zero count above a huge one within 8 s and 1.5 GB (the JVM allocates nothing below a zero count)"; fi

if [ "$deep" = 1 ]; then
  echo "== deep. the three execution modes of the JVM, and three plants in copies of lean/"
  java -Xint -cp "$asm:$tmp/classes" Probe "$here/cases.txt" > "$tmp/jvm-int.txt" 2>&1
  java -XX:TieredStopAtLevel=1 -cp "$asm:$tmp/classes" Probe "$here/cases.txt" > "$tmp/jvm-c1.txt" 2>&1
  if cmp -s "$tmp/jvm.txt" "$tmp/jvm-int.txt" && cmp -s "$tmp/jvm.txt" "$tmp/jvm-c1.txt"; then ok "deep: the interpreter, C1 and the default JVM give the same answers"
  else diff "$tmp/jvm.txt" "$tmp/jvm-int.txt" | head -5; diff "$tmp/jvm.txt" "$tmp/jvm-c1.txt" | head -5; fail "deep: the JVM's answers differ between execution modes"; fi
  plant() {   # plant <name> <file under lean/AchatesExec/Java> <sed script> <what>: a copy of lean/ with the change must disagree with the JVM
    local name="$1" file="$2" script="$3" what="$4"
    local copy="$tmp/plant-$name"   # its own statement: under set -u, a local line expands every value before any assignment
    mkdir -p "$copy"; ( cd "$root/lean" && tar --exclude=.lake -cf - . ) | ( cd "$copy" && tar -xf - )
    sed -i "$script" "$copy/AchatesExec/Java/$file"
    if ( cd "$root/lean" && cat "AchatesExec/Java/$file" ) | cmp -s - "$copy/AchatesExec/Java/$file"; then fail "deep: could not plant $what: the copy equals lean/"; return; fi
    ( cd "$copy" && lake build AchatesExec ) > "$copy/build.txt" 2>&1 || { tail -5 "$copy/build.txt"; fail "deep: the copy with $what does not build"; return; }
    # bounded: a plant that drops a count test makes the model build 2^31 cells on a case the JVM answers at once (`new int[0][-1]`
    # throws; while JArray.allocDims evaluates the dimension below a zero count, check 2's finding, every negative lower count does
    # this). The watchdog's kill is then the plant seen (the differential's D13 timeout); a copy that exits with an error is not
    run_bounded 300 3000 "$copy/lean.txt" bash -c "cd '$copy' && ACHATES_REVIEW_CASES='$here/cases.txt' lake env lean '$here/tools/Runtime.lean'" || true
    grep -v '^zeroOuter' "$copy/lean.txt" > "$copy/lean-cmp.txt"
    if diff "$tmp/jvm-cmp.txt" "$copy/lean-cmp.txt" > "$copy/diff.txt"; then fail "deep: planted $what: check 1 does not see it"
    elif grep -q '^KILLED:' "$copy/lean.txt" && ! grep -qE '^[^ ]*: error' "$copy/lean.txt"; then
      ok "deep: planted $what: the copy was killed ($(grep '^KILLED:' "$copy/lean.txt" | head -1 | cut -c9-); the JVM answers at once)"
    elif [ "$(grep -c ' => ' "$copy/lean-cmp.txt")" != "$(grep -c ' => ' "$tmp/jvm-cmp.txt")" ]; then tail -3 "$copy/lean.txt"; fail "deep: planted $what: the copy did not answer every case (an error is not a caught plant)"
    else ok "deep: planted $what: $(grep -c '^[<>]' "$copy/diff.txt") lines differ from the JVM"; fi
  }
  plant zmask  Array.lean 's/JArray.storeElem a i ((v \&\&\& 1#32) == 1#32)/JArray.storeElem a i (v != 0#32)/' "the boolean[] store's mask (& 1) replaced by != 0"
  plant csign  Array.lean '/^sealed def caload/,/pure/ s/pure (x.setWidth 32)/pure (x.signExtend 32)/' "caload sign-extending"
  plant mcount Array.lean 's/if n.slt 0#32 || rest.any (fun m => m.slt 0#32) then .throw JExn.negativeArraySizeException/if n.slt 0#32 then .throw JExn.negativeArraySizeException/' "the counts below the first of a multianewarray unchecked"
  # the finding of round 1 planted back (the zero test of JArray.allocDims dropped: the row is made before `filled` looks at the
  # count): check 1 cannot see it (the value is the same), check 2 must, as the watchdog's kill within its 8 s and 1.5 GB
  copy="$tmp/plant-lazy"; mkdir -p "$copy"; ( cd "$root/lean" && tar --exclude=.lake -cf - . ) | ( cd "$copy" && tar -xf - )
  sed -i 's/^    if n.toNat = 0 then filled 0 none$/    if n.toNat = 0 \&\& false then filled 0 none/' "$copy/AchatesExec/Java/Array.lean"
  if ( cd "$root/lean" && cat AchatesExec/Java/Array.lean ) | cmp -s - "$copy/AchatesExec/Java/Array.lean"; then fail "deep: could not plant the zero test of allocDims dropped: the copy equals lean/"
  elif ! ( cd "$copy" && lake build AchatesExec ) > "$copy/build.txt" 2>&1; then tail -5 "$copy/build.txt"; fail "deep: the copy with the zero test of allocDims dropped does not build"
  elif run_bounded 8 1500 "$copy/strict.txt" bash -c "cd '$copy' && lake env lean '$here/tools/Strict.lean'"; then fail "deep: planted the zero test of allocDims dropped: tools/Strict.lean does not see it (answered within 8 s and 1.5 GB)"
  elif grep -q '^KILLED:' "$copy/strict.txt"; then ok "deep: planted the zero test of allocDims dropped: $(grep '^KILLED:' "$copy/strict.txt" | head -1 | cut -c9-)"
  else tail -3 "$copy/strict.txt"; fail "deep: planted the zero test of allocDims dropped: the copy failed for another reason (an error is not a caught plant)"; fi
fi

want=8; [ "$deep" = 1 ] && want=13   # 7 of check 1, 1 of check 2; --deep: the modes, three plants of check 1, one of check 2
if [ "$((oks + fails))" != "$want" ]; then fail "only $((oks + fails)) of $want checks reported (a check was skipped or the script was cut short)"; fi
echo "M3-T2 review: $fails failed$([ "$deep" = 1 ] && echo ' (--deep: the modes and the plants ran)')"
if [ "$fails" = 0 ]; then echo "M3-T2 review fixtures: all ok"; else echo "M3-T2 review fixtures: FAILED" >&2; exit 1; fi

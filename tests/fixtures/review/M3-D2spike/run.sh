#!/usr/bin/env bash
# Reviewer fixtures for M3-D2spike (the sealed runtime: `sealed def` in lean/AchatesExec/Java/Sealed.lean, the operations of
# `Java` (36 at the spike; 77 since M3-T2, whose review extended this set to the 41 array and narrow-type operations; 87 since M4-T1e,
# whose review extended it to the 10 field operations; 116 since M5-T2b, whose reviewer step extended it to the 29 JDK models in the
# namespaces Jdk.<Class>; 130 since M6-T2b, whose reviewer step extended it to the 14 models of naming.md's M6 rows, seven of them in a sixth
# namespace Jdk.Kotlin), the equations in AchatesProof/SealedEquations.lean, the check in AchatesProof/Sealed.lean). Usage, from anywhere:
#   tests/fixtures/review/M3-D2spike/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist yet; the gate runs this script (scripts/gate.sh, review_fixtures).
# Needs lake (the pinned toolchain), javac (the pinned JDK) and bin/achates (extract, check, lean); it builds lean/ when stale.
#
# The property (docs/reviews/M3-D2spike.md): every operation `Java.f` still means its old definition, now `Java.f.real`, the
# compiled code of a model runs that definition, no assumption is added, and the kernel cannot unfold `Java.f`, so a
# `partial_fixpoint` definition whose bind argument is an operation of a variable and a large or negative constant builds.
#   1. shapes/*.lean: 14 recursive definitions in shapes the spike's generators did not make (a hash-sized constant in a
#      switch chain, long shifts of a negative constant by a variable, a mutual block of four, a callee chain that divides,
#      conversions and booleans as the divisor, a multiplication by a constant, a callee that is itself a loop, a join
#      function that divides). Each must elaborate against lean/ with `-M 3500` (the kernel's own memory cap, as the spike
#      ran: a runaway ends as "(kernel) excessive memory consumption", not as the host's kill), with no error and no warning.
#      With the operations transparent, 8 of the 14 fail (--deep below; docs/reviews/M3-D2spike.md has the table). s15 to s17 (the
#      M3-T2 review) are loops over arrays: the checks of the IR as steps, a load, a store that rebinds, allocations, with the index
#      or the count moved by a large constant. s18 (the M4-T1e review) is a loop over an object: the null check as a step, a field
#      read feeding a divisor check with a hash constant, a `byte` field written from a product with it, the object rebound by each write.
#      s19 (the M5-T2b reviewer step) is a loop whose binds are calls of the JDK models in the form M5-T2c's emitter will write.
#   2. tools/Library.lean: on the environment of AchatesExec, every opaque constant is a holder of the exact form, every
#      theorem is a `csimp` theorem of the exact type or one Lean makes, no axiom; since M5-T2b a holder is in `Java` or exactly in
#      one of the five `Jdk.<Class>` namespaces of docs/naming.md (six since M6-T2b: `Jdk.Kotlin`) and declared by `AchatesExec.Jdk.<Class>`,
#      and every constant under `Jdk` is a sealed model or a part of one; the 29 `Jdk.<Class>.<f>` sealed are exactly the Lean models of
#      naming.md's JDK table (43 since M6-T2b: the 29 of "JDK models (M5)" and the 14 of "Unsigned boundaries and external rows (M6)", a
#      plant drops one K row from a copy of naming.md and must be caught); for all 116 operations (130 since M6-T2b) the compiler's
#      table maps `Java.f` to `Java.f.real` and the kernel does not reduce a ground `Java.f args` while it reduces
#      `Java.f.real args` (AchatesProof/Sealed.lean probes six; until M3-T2 it scanned the definitions directly under `Java` only: an
#      `opaque Java.spare (a : JInt) : JInt` without a value passed it and failed here). The ground arguments come from the binder
#      types: scalars, and since M3-T2 a type binder (`JInt`), a reference (`some` of an eight-element array, so the probe's index
#      is in range), a nested array (rows and `null` rows) and the counts of `multianewarray`; since M4-T1e a lambda for a function
#      binder (the projection and the update of a field). The set of sealed names must hold
#      every `_root_.Java.<name>` and `_root_.Jdk.<Class>.<name>` the emitter writes in the goldens and in the live package of check 4.
#      (M4-T4b reviewer step, check 6) and in what the product writes for documents of M4 (tools/ObjNames.java), where every other
#      global of the model is a type or a value of the runtime, never an operation outside `Java`.
#      Since M5-T1c's reviewer step (check 7) also in what the product writes for documents with extracted constants, Consts.lean
#      read with the model: the names of the constants are the package's own declarations.
#   3. tools/Compiled.lean: a wrapper of each operation compiled with the IR trace on: the IR calls `Java.<f>.real` (29 at the spike,
#      64 since M3-T2, 72 since M4-T1e) or inlines the body down to the core's primitives (`Nat.land` for `iand`; 7) or to the plumbing of
#      `namespace JArray` (`JArray.loadElem` for `iaload`; 6) or of `namespace JField` (`JField.loadField` for `getfield`; 2); since
#      M5-T2b `Jdk.<Class>.<f>.real` for 23 JDK models, the six whole-array fills inlined to `JArray.jdkFill`; since M6-T2b 10 more
#      call `.real` and the four Kotlin constructors inline to their `.real` body, exactly `ctor_0[JResult.ok]` of the argument; none
#      mentions a holder or calls `Java.<f>` or `Jdk.<Class>.<f>`; `#guard`s through the compiled code on the JVMS's fixed points, the arrays' included
#      (the reference before the index, `& 1` into a `boolean[]`, `new int[0][-1]`), the fields' (M4-T1e: `null`, the zeros of a new
#      object, the pinned JVM's `putfield` table, the frame), a `partial_fixpoint` loop over an array and one over an object in the
#      form the emitter will write; since M5-T2b the JDK models' (null before every range, one array both ways, MIN, the counts at
#      zero, negative rotation distances) and a `partial_fixpoint` loop with JDK calls in the form M5-T2c's emitter will write; since
#      M6-T2b the 14 M6 models' (zero divisors, MIN by -1 unsigned, the exact -1/0/1, signed against unsigned order, the high-bit
#      carriers through the identities) and `w_loopUnsigned`, a `partial_fixpoint` loop binding all 14 in the emitter's form.
#      tools/Dump.lean: every statement of AchatesProof (expected/statements.txt, 105 at the review, 281 since M4-T1e, 285 since M5-T2b) and
#      the assumptions of every theorem and every `Java.*` and `Jdk.<Class>.*` constant (expected/axioms.txt) must still be in the dump: a changed or dropped statement,
#      or a proof that comes to rest on a new assumption, fails; new theorems pass.
#   4. D2Shapes.java (an M3 fixture; judged by the fixture harness when the milestone line moves): javac, `achates extract
#      --closure`, `achates check`, `achates lean --manifest` (M3-T3c; the default: partial_fixpoint), then `lake build Gen` of the package against lean/ with
#      `-M 3500`. The package's Funs must hold the shapes (partial_fixpoint functions, the hash constant, the negative long
#      constant) and must build. Against the transparent runtime it fails in the kernel on three methods (189 s, --deep).
#   5. The goldens of D2Shapes.java (round 2; tests/fixtures/expected/{ir,lean}/{javac,ecj}/review/M3-D2spike/D2Shapes*,
#      written by triage), judged as the M3-S1 set judges the goldens of review/M2-T6a/EmitShapes, with the M2-T6a review's
#      judge (../M2-T6a/tools: M2Goldens over Relift2, Linked.second, Spec2 and the second emitter Reemit2; never the product's
#      lifter, structurer or emitter): (a) every review fixture of a milestone at most STATUS.md's, unless STATUS.md's "Waiting
#      fixtures" holds it back (round 2 of the review of M3-T1a: its set waits for M3-T1c and M3-T4b), has its IR document and five
#      Lean modules under each compiler it lists, but a stop fixture (M6-G3: the `stop` field of `achates fixtures list --json
#      tests/fixtures/review`, docs/fixture-format.md 14), which has none, and a golden at a stop fixture's path fails (stale, SF6);
#      a plant on a scratch tree (the walk's seam: goldens_walk's arguments) shows both, and that the walk without the field fails
#      the stop fixture; (b) each IR document is the second reading of its class files byte for byte,
#      canonical and valid under Spec2, with the records of 7.1's run set (14: the 8 judged methods and 6 callees) and the
#      header's verdicts, and section 4 on the golden agrees with the JVM on the class files (60 inputs a method in the gate
#      part, 300 with --deep, the header's bounds); each Lean module is the second emitter's text byte for byte; (c) the judge
#      reads the current milestone from STATUS.md (`-Dmilestone` overrides it): under `-Dmilestone=M2` the M3 header selects no
#      method and both goldens fail, as triage saw with the M2-only judge; (d) six planted errors in copies, aimed at the shapes
#      this fixture exists for (the hash constant, the negative long constant, a `checkDivisor` dropped, a `partial_fixpoint`
#      dropped from the mutual block, `lshl` written `lshr`, ECJ's goldens replaced by a copy of javac's), are each reported
#      (the negative long constant by the second reading and by the JVM);
#      (e) ECJ's goldens are ECJ's own: Types, Consts, Bridge and Main are identical between the compilers, the IR and Funs.lean
#      differ only in nonZero (javac joins the two constants before one `ireturn`; ECJ returns from each arm), pinned in
#      expected/ecj-vs-javac.{ir,funs}.diff as normalized diffs; (f) each compiler's five committed modules build as a Lake
#      package against lean/ under `-M 3500` with no warning, the fixpoint check of M2-T3a counts their 14 `partial_fixpoint`
#      functions and the executable's registry lists the document's 14 methods (ECJ's in the gate part; javac's, whose Funs.lean
#      is the live text of check 4 byte for byte under the gate's golden step, with --deep).
# The gate part and --deep (M3-capfix, after the set read 71 CPU s in a loaded gate against the cap of 60; the same shape as
# M2-R1's sets, docs/reviews/M2-R1-report.md): the gate runs each kind of check on fewer inputs, --deep runs every check at
# its full size. Gate: 9 of the 14 shapes (the 8 that fail with the plain runtime and s01), s15 to s19, 30 inputs a method for the judge
# (at least 700 JVM runs), the neg-long plant's JVM at 10 inputs, ECJ's goldens as a Lake package. --deep: all 19 shapes,
# 300 inputs (at least 1400 runs), the plant at 300, both compilers' goldens as packages, and the power check.
# Checks 2, 3 and 4, the other five plants, the milestone rule and the ECJ-against-javac pins run whole in both.
# With --deep (`make deep`, not under the gate's cap) the power check runs: a copy of lean/ with `sealed def` read as `def`
# (the runtime of `main` before this change, derived from the tree so it stays available after a merge; since M5-T2b the Jdk
# modules too) must fail on at least 12 of the 19 shapes, on the loop of tools/Compiled.lean and on the package of check 4; the IR
# of the wrappers must equal;
# the committed javac goldens of check 5 must fail against the plain copy too (one build serves both when the live Funs.lean of
# check 4 is the golden byte for byte, which the gate's golden step requires; otherwise the golden package is built as well).
# Since M5-T2b --deep also plants six constants under `Jdk` in another copy of lean/ (a plain definition in `Jdk.Math`, one below a
# model, one in a namespace below `Jdk.Math`, a sealed model of `Jdk.Math` declared by the Integer module, one in a class outside
# naming.md's tables, one in `Jdk.System.Deep`): tools/Library.lean must name each; since M6-T2b two more in `Jdk.Kotlin` (a plain
# definition, a sealed model of `Jdk.Kotlin` declared by the Long module).
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; }

for t in lake javac java python3; do command -v "$t" > /dev/null || { echo "M3-D2spike review: FAIL $t is not on PATH" >&2; exit 1; }; done
for s in M2-T6a M2-T1a M2-T1d M2-T1e M1-S1; do
  [ -d "$here/../$s/tools" ] || { echo "M3-D2spike review: FAIL no $here/../$s/tools" >&2; exit 1; }
done
jvm=(); jc=()
if [ "$deep" = 0 ]; then   # the gate part: C1-only JVMs with the serial collector, the flags the gate gives the CLI
  jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
  for o in "${jvm[@]}"; do jc+=("-J$o"); done
  JAVA_OPTS="${jvm[*]}${JAVA_OPTS:+ $JAVA_OPTS}"; export JAVA_OPTS
fi
reserved="$root/frontend/emit/src/main/resources/achates/emit/lean-reserved.txt"
[ -f "$reserved" ] || { echo "M3-D2spike review: FAIL the emitter's token list is missing ($reserved)" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
achates="$root/bin/achates"
[ -x "$achates" ] || { echo "M3-D2spike review: FAIL $achates is missing" >&2; exit 1; }
"$achates" --version > /dev/null || { echo "M3-D2spike review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; the runs below must not start Gradle beside the gate
[ -d "$lib" ] || { echo "M3-D2spike review: FAIL the CLI's install has no lib directory ($lib)" >&2; exit 1; }
# C2-S1-r: check 5 (a) orders milestone tokens by PLAN section 14's road (M0 to M8, M12, M10, M11, M14, M13, M9), never by number
# (docs/fixture-format.md section 3.1). The road is the tool's one list, read through the helper the sets share; the judge of 5 (b)
# calls achates.fixture.Milestone itself.
. "$here/../C2-S1-r/tools/road.sh"
road_load "$root" || { echo "M3-D2spike review: FAIL the road of milestone tokens cannot be read (review/C2-S1-r/tools/road.sh)" >&2; exit 1; }
cp=""
for j in "$lib"/*.jar; do cp="$cp${cp:+:}$j"; done
stdlib="$(ls "$lib"/kotlin-stdlib-*.jar | head -1)"
[ -n "$stdlib" ] || { echo "M3-D2spike review: FAIL no kotlin-stdlib jar in $lib" >&2; exit 1; }
( cd "$root/lean" && lake build AchatesExec AchatesProof ) > "$tmp/lake.txt" 2>&1 || { echo "M3-D2spike review: FAIL lake build of lean/ failed" >&2; cat "$tmp/lake.txt" >&2; exit 1; }
leanrun() {   # leanrun <log> <file> [args]: `lake env lean -M 3500 file` in lean/; ok when exit 0 and the log has no error and no warning
  local log="$1" f="$2"; shift 2
  ( cd "$root/lean" && lake env lean -M 3500 "$@" "$f" ) > "$log" 2>&1
  local rc=$?
  [ "$rc" = 0 ] && ! grep -qE '^[^ ]*: (error|warning)' "$log" && ! grep -qE '^(error|warning):' "$log"
}

echo "== 1. the shapes: partial_fixpoint definitions whose bind argument is an operation of a variable and a large or negative constant"
gateShapes=" s01 s04 s05 s06 s07 s08 s09 s13 s14 s15 s16 s17 s18 s19 "   # the gate part (M3-capfix): the 8 shapes that fail with the plain runtime and one shift shape; the 3 array shapes of the M3-T2 review; the object shape of the M4-T1e review; the JDK shape of the M5-T2b reviewer step; --deep: all 19
n=0; ran=0
for f in "$here"/shapes/*.lean; do
  n=$((n + 1)); b="$(basename "$f" .lean)"
  if [ "$deep" = 0 ] && [[ "$gateShapes" != *" ${b%%-*} "* ]]; then continue; fi
  ran=$((ran + 1))
  if leanrun "$tmp/$b.txt" "$f"; then ok "shape $b builds (sealed runtime)"
  else head -3 "$tmp/$b.txt"; fail "shape $b does not build against lean/"; fi
done
[ "$n" -ge 19 ] || fail "only $n shapes found (19 since the M5-T2b reviewer step)"
if [ "$deep" = 1 ]; then [ "$ran" = "$n" ] || fail "--deep ran $ran of $n shapes"
else [ "$ran" -ge 14 ] && echo "     $ran of $n shapes ran (the gate part; --deep runs all $n)" || fail "only $ran shapes ran in the gate part (14 since the M5-T2b reviewer step)"; fi

echo "== 2. the library: holders, theorems, the compiler's table and the kernel on all 130 operations (87 Java, 43 JDK models)"
if leanrun "$tmp/library.txt" "$here/tools/Library.lean" && grep -q '^M3-D2spike Library: ok, ' "$tmp/library.txt"; then
  ok "$(grep '^M3-D2spike Library: ok' "$tmp/library.txt")"
else cat "$tmp/library.txt" | head -20; fail "tools/Library.lean"; fi
sed -n 's/^sealed Java\.//p' "$tmp/library.txt" | sort -u > "$tmp/sealed.txt"
[ "$(wc -l < "$tmp/sealed.txt")" -ge 87 ] || fail "fewer than 87 sealed operations listed ($(wc -l < "$tmp/sealed.txt"))"
# the JDK models (M5-T2b): the sealed `Jdk.<Class>.<f>` are exactly the Lean models of docs/naming.md's tables: "JDK models (M5)" (29)
# and, since M6-T2b, "Unsigned boundaries and external rows (M6)" (14: Integer's four, Long's three, Kotlin's seven), each read up to
# the next `###` heading, column 3 of every row
sed -n 's/^sealed \(Jdk\.[A-Za-z]*\.[A-Za-z0-9_]*\)$/\1/p' "$tmp/library.txt" | LC_ALL=C sort -u > "$tmp/sealed-jdk.txt"
naming_models() {   # naming_models <naming.md> <heading>: the Lean models of the table under the `### <heading>` section
  awk -v h="### $2" 'index($0, h) == 1 { s = 1; next } /^### / { s = 0 } s && /^\| `/' "$1" | awk -F'|' '{ print $3 }' \
    | grep -oE 'Jdk\.[A-Za-z]+\.[A-Za-z0-9_]+' | LC_ALL=C sort -u
}
jdk_tables() {   # jdk_tables <naming.md> <out>: both tables' models into <out>; exit 0 when they are 29 and 14 and 43 together
  naming_models "$1" "JDK models (M5" > "$2.m5"; naming_models "$1" "Unsigned boundaries and external rows (M6)" > "$2.m6"
  LC_ALL=C sort -u "$2.m5" "$2.m6" > "$2"
  [ "$(wc -l < "$2.m5")" = 29 ] && [ "$(wc -l < "$2.m6")" = 14 ] && [ "$(wc -l < "$2")" = 43 ]
}
if jdk_tables "$root/docs/naming.md" "$tmp/naming-jdk.txt" && cmp -s "$tmp/sealed-jdk.txt" "$tmp/naming-jdk.txt"; then
  ok "the 43 sealed JDK models are exactly the Lean models of docs/naming.md's two tables (\"JDK models (M5)\", 29; \"Unsigned boundaries and external rows (M6)\", 14)"
else diff "$tmp/naming-jdk.txt" "$tmp/sealed-jdk.txt" | head -10; fail "the sealed Jdk.<Class>.<f> ($(wc -l < "$tmp/sealed-jdk.txt")) are not the $(wc -l < "$tmp/naming-jdk.txt") models of naming.md's tables ($(wc -l < "$tmp/naming-jdk.txt.m5") and $(wc -l < "$tmp/naming-jdk.txt.m6"); 29 at M5-T2a, 29 and 14 at M6-T2b)"; fi
# its plant (M6-T2b): a copy of naming.md without the row of `kotlin.UShort.constructor-impl(S)S` must be caught, by the count and by the comparison
grep -v '^| `kotlin\.UShort\.constructor-impl(S)S`' "$root/docs/naming.md" > "$tmp/naming-plant.md"
if [ "$(wc -l < "$tmp/naming-plant.md")" = "$(( $(wc -l < "$root/docs/naming.md") - 1 ))" ] && ! jdk_tables "$tmp/naming-plant.md" "$tmp/naming-plant.txt" \
   && ! cmp -s "$tmp/sealed-jdk.txt" "$tmp/naming-plant.txt"; then ok "planted: naming.md without the UShort constructor's row (13 M6 models) is caught"
else fail "planted: naming.md without the UShort constructor's row is not caught (or the row was not found)"; fi
[ "$(grep -c '^sealed ' "$tmp/library.txt")" -ge 130 ] || fail "fewer than 130 sealed operations listed ($(grep -c '^sealed ' "$tmp/library.txt"); 87 Java and 29 JDK since M5-T2b, 43 JDK since M6-T2b)"
for f in getfield getfieldZ getfieldB getfieldS getfieldC putfield putfieldZ putfieldB putfieldS putfieldC; do grep -qx "$f" "$tmp/sealed.txt" || fail "the field operation Java.$f is not in the sealed set (M4-T1e)"; done
grep -rhoE '_root_\.Java\.[A-Za-z0-9_]+' "$root/tests/fixtures/expected/lean" --include=Funs.lean 2>/dev/null | sed 's/_root_\.Java\.//' | sort -u > "$tmp/golden-names.txt"
[ -s "$tmp/golden-names.txt" ] || fail "no _root_.Java.<name> found in the goldens' Funs modules"
unsealed="$(comm -23 "$tmp/golden-names.txt" "$tmp/sealed.txt")"
if [ -z "$unsealed" ]; then ok "every Java name the goldens' Funs write ($(wc -l < "$tmp/golden-names.txt")) is a sealed operation"
else fail "Java names written by the goldens that are not sealed: $unsealed"; fi
# the JDK calls (none before M5-T2c's activation): every `_root_.Jdk.<Class>.<name>` a golden writes is a sealed model
grep -rhoE '_root_\.Jdk\.[A-Za-z0-9_.]+' "$root/tests/fixtures/expected/lean" --include=Funs.lean 2>/dev/null | sed 's/_root_\.//' | LC_ALL=C sort -u > "$tmp/golden-jdk.txt"
unsealed="$(LC_ALL=C comm -23 "$tmp/golden-jdk.txt" "$tmp/sealed-jdk.txt")"
if [ -z "$unsealed" ]; then ok "every Jdk name the goldens' Funs write ($(wc -l < "$tmp/golden-jdk.txt")) is a sealed JDK model"
else fail "Jdk names written by the goldens that are not sealed models: $unsealed"; fi

echo "== 3. the compiled code, the statements and the assumptions"
if leanrun "$tmp/compiled.txt" "$here/tools/Compiled.lean" && grep -q '^M3-D2spike Compiled: guards ok' "$tmp/compiled.txt"; then
  # every mention of a Java name in the IR is a call of Java.<f>.real; an operation whose body the compiler inlined down to the
  # core's primitives (Nat.land for iand, Nat.decEq for icmpeq, ...) leaves no Java name at all, and that is the real body too
  bare="$(grep -oE '(Java|Jdk\.[A-Za-z]+)\.[A-Za-z0-9_]+(\.holder)?( |;|$)' "$tmp/compiled.txt" | grep -vE '\.real' | sort -u | tr -d '\n')"
  reals=0; inlined=""
  while read -r f; do if grep -q "Java\.$f\.real" "$tmp/compiled.txt"; then reals=$((reals + 1)); else inlined="$inlined $f"; fi; done < "$tmp/sealed.txt"
  # an inlined operation is one of the seven that end in a core primitive, the six that end in JArray's plumbing, or the two that end in
  # JField's (M4-T1e: `getfield` and `putfield` inline to `JField.loadField` and `storeField`; the eight narrow variants call .real)
  allowed=" iand ior ixor land lor lxor icmpeq iaload laload aaload iastore lastore aastore getfield putfield "
  stray=""; for f in $inlined; do [[ "$allowed" == *" $f "* ]] || stray="$stray $f"; done
  grep -q "JField\.loadField" "$tmp/compiled.txt" && grep -q "JField\.storeField" "$tmp/compiled.txt" || stray="$stray (no JField plumbing in the IR)"
  # the JDK models (M5-T2b): 23 call Jdk.<Class>.<f>.real; the six whole-array fills inline to JArray.jdkFill, the plumbing beside JArray.loadElem;
  # since M6-T2b 10 more call .real, and the four Kotlin constructors (`.real` is `.ok a`) inline to that body: each wrapper's IR is exactly
  # the constructor `JResult.ok` of its argument
  jreals=0; jinlined=""
  while read -r f; do if grep -q "$f\.real" "$tmp/compiled.txt"; then jreals=$((jreals + 1)); else jinlined="$jinlined ${f#Jdk.}"; fi; done < "$tmp/sealed-jdk.txt"
  jallowed=" Arrays.fill_i Arrays.fill_j Arrays.fill_b Arrays.fill_s Arrays.fill_c Arrays.fill_z Kotlin.uintConstructor Kotlin.ulongConstructor Kotlin.ubyteConstructor Kotlin.ushortConstructor "
  for f in $jinlined; do [[ "$jallowed" == *" $f "* ]] || stray="$stray Jdk.$f"; done
  [ -z "$jinlined" ] || grep -q "JArray\.jdkFill" "$tmp/compiled.txt" || stray="$stray (no JArray.jdkFill in the IR)"
  for w in uint ulong ubyte ushort; do
    body="$(awk -v d="    def w_jdk_kotlin_$w (" 'index($0, d) == 1 { s = 1; next } /^\[Compiler/ { s = 0 } s' "$tmp/compiled.txt" | tr -s ' ' | tr -d '\n')"
    [ "$body" = " let x_2 : obj := ctor_0[JResult.ok] x_1; ret x_2" ] || stray="$stray (the IR of w_jdk_kotlin_$w is not JResult.ok of its argument: '$body')"
  done
  if [ -z "$bare" ] && [ "$reals" -ge 72 ] && [ "$jreals" -ge 33 ] && [ -z "$stray" ]; then ok "the IR of the $(grep -c '^    def w_[A-Za-z0-9_]* ' "$tmp/compiled.txt") wrappers calls Java.<f>.real for $reals operations and Jdk.<Class>.<f>.real for $jreals JDK models, and inlines the body of [$inlined$jinlined ]; no holder, no bare Java.<f> or Jdk.<Class>.<f>; the guards pass"
  else fail "compiled code: calls that are not .real: [$bare]; .real calls for $reals operations (72 at the M4-T1e review) and $jreals JDK models (23 at the M5-T2b reviewer step, 33 at M6-T2b's), inlined: [$inlined$jinlined ], not in the allowed list: [$stray ]"; fi
else head -20 "$tmp/compiled.txt"; fail "tools/Compiled.lean"; fi
if leanrun "$tmp/dump.txt" "$here/tools/Dump.lean"; then
  sed -n 's/^stmt //p' "$tmp/dump.txt" | sort > "$tmp/stmts.txt"; sed -n 's/^axioms //p' "$tmp/dump.txt" | sort > "$tmp/axioms.txt"
  lost="$(comm -13 "$tmp/stmts.txt" <(sort "$here/expected/statements.txt"))"
  if [ -z "$lost" ]; then ok "every pinned statement of AchatesProof ($(wc -l < "$here/expected/statements.txt")) is in the dump ($(wc -l < "$tmp/stmts.txt"))"
  else printf '%s\n' "$lost" | head -5; fail "statements of AchatesProof changed or dropped: $(printf '%s\n' "$lost" | wc -l)"; fi
  lost="$(comm -13 "$tmp/axioms.txt" <(sort "$here/expected/axioms.txt"))"
  if [ -z "$lost" ]; then ok "every pinned assumption list ($(wc -l < "$here/expected/axioms.txt") theorems and Java constants) is in the dump"
  else printf '%s\n' "$lost" | head -5; fail "assumption lists changed: $(printf '%s\n' "$lost" | wc -l)"; fi
else head -20 "$tmp/dump.txt"; fail "tools/Dump.lean"; fi

echo "== 4. D2Shapes.java through javac, achates extract, achates check, achates lean and lake build against lean/"
entries=('hashSwitchLoop(II)I' 'negLongShiftLoop(JI)J' 'mutualA(IJ)I' 'calleeDividesLoop(II)I' 'convLoop(II)I' 'boolDivisorLoop(II)I' 'mulConstDivisorLoop(II)I' 'callsALoop(II)I')
args=(); for e in "${entries[@]}"; do args+=("--entry=review.D2Shapes#$e"); done
pkg="$tmp/pkg"
build_pkg() {   # build_pkg <lean dir> <package dir> <log>: writes the lakefile with the kernel's memory cap and builds the library Gen
  # (M12-T4: the library of the four modules Funs needs, as before; no Main, so no Ir; Tv would build AchatesProof in the deep's plain copy)
  local lean="$1" dir="$2" log="$3"
  cat > "$dir/lakefile.toml" <<LAKE
name = "gen"
defaultTargets = ["Gen"]
leanOptions = { autoImplicit = false }

[[require]]
name = "Achates"
path = "$lean"

[[lean_lib]]
name = "Gen"
roots = ["Types", "Consts", "Funs", "Bridge"]
moreLeanArgs = ["-M", "3500"]
LAKE
  ( cd "$dir" && lake build Gen ) > "$log" 2>&1 && ! grep -qE '(^|: )(error|warning)' "$log"
}
if javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -g -d "$tmp/classes" "$here/D2Shapes.java" > "$tmp/javac.txt" 2>&1 \
   && "$achates" extract --compiler javac --closure --classpath "$tmp/classes" --out "$tmp/ir.json" "${args[@]}" > "$tmp/extract.txt" 2>&1 \
   && "$achates" check "$tmp/ir.json" --out "$tmp/manifest.json" > "$tmp/check.txt" 2>&1 \
   && "$achates" lean --manifest "$tmp/manifest.json" --out "$pkg" "$tmp/ir.json" > "$tmp/lean.txt" 2>&1; then
  ok "D2Shapes.java: $(head -1 "$tmp/extract.txt"); $(head -1 "$tmp/lean.txt" | sed 's/, library .*//')"
  grep -q ' 0 refused' "$tmp/extract.txt" || fail "a method of D2Shapes was refused: $(cat "$tmp/extract.txt")"
  fx="$(grep -c '^partial_fixpoint$' "$pkg/Funs.lean")"
  [ "$fx" -ge 8 ] || fail "Funs.lean holds $fx partial_fixpoint functions, fewer than 8: the shapes are not in the text"
  grep -q '1000000007#32' "$pkg/Funs.lean" && grep -q -- '-1#64' "$pkg/Funs.lean" && grep -q '1000000000000#64' "$pkg/Funs.lean" \
    || fail "Funs.lean lost the hash constant, the negative long constant or the long constant"
  grep -oE '_root_\.Java\.[A-Za-z0-9_]+' "$pkg/Funs.lean" | sed 's/_root_\.Java\.//' | sort -u > "$tmp/live-names.txt"
  unsealed="$(comm -23 "$tmp/live-names.txt" "$tmp/sealed.txt")"
  [ -z "$unsealed" ] || fail "Java names written for D2Shapes that are not sealed: $unsealed"
  unsealed="$(grep -oE '_root_\.Jdk\.[A-Za-z0-9_.]+' "$pkg/Funs.lean" | sed 's/_root_\.//' | LC_ALL=C sort -u | LC_ALL=C comm -23 - "$tmp/sealed-jdk.txt")"
  [ -z "$unsealed" ] || fail "Jdk names written for D2Shapes that are not sealed models: $unsealed"
  if build_pkg "$root/lean" "$pkg" "$tmp/pkg-build.txt"; then ok "the package of D2Shapes ($fx partial_fixpoint functions) builds against lean/"
  else grep -E 'error|warning' "$tmp/pkg-build.txt" | head -5; fail "the package of D2Shapes does not build against lean/"; fi
else cat "$tmp/javac.txt" "$tmp/extract.txt" "$tmp/check.txt" "$tmp/lean.txt" 2>/dev/null | head -10; fail "D2Shapes.java: javac, extract, check or lean"; fi

echo "== 5. the goldens of D2Shapes.java against the second reading, the second emitter and the JVM (the M2-T6a review's judge)"
fixture="$here/D2Shapes.java"
stem="review/M3-D2spike/D2Shapes"
expected="$root/tests/fixtures/expected"
milestone="$(sed -n 's/^\*\*Milestone:\*\* M\([0-9][0-9]*\).*/\1/p' "$root/STATUS.md" | head -1)"
[ -n "$milestone" ] || { fail "STATUS.md has no '**Milestone:** M<n>' line"; milestone=3; }
# a token off the road is refused, as achates.fixture.Milestone refuses it: it is never read as "later" (C2-S1-r)
road_on "$milestone" || { fail "STATUS.md's milestone M$milestone is not a token on PLAN section 14's road (${ROAD[*]})"; milestone=3; }
# (a) every review fixture of a milestone at most the current one has its goldens under each compiler it lists. A fixture under an
# entry of STATUS.md's "## Waiting fixtures" that names a task without a line under "## Done this milestone" (and not of an earlier
# milestone) is not judged yet ("at most" and "earlier" by the tokens' places on the road) and has no golden by design (docs/fixture-format.md section 3.1; the gate's other judges skip it the
# same way): it is counted as waiting and skipped, not failed (the review of M3-T1a, round 2: its set waits for M3-T1c and M3-T4b).
status_lines="$(awk '
  /^## / { sect = $0; sub(/[ \t]+$/, "", sect); comment = 0; next }
  { inc = comment
    if (comment) { if (index($0, "-->")) comment = 0 } else if ($0 ~ /^[ \t]*<!--/) { inc = 1; if (!index($0, "-->")) comment = 1 }
    if (inc || substr($0, 1, 2) != "- ") next
    if (sect == "## Waiting fixtures") { n = split($0, b, "`"); m = split(b[3], c, " · "); if (n >= 3 && m >= 2) print "entry\t" b[2] "\t" c[2] }
    else if (sect == "## Done this milestone") { split($0, a, " "); if (a[3] == "·" && index($0, "- " a[2] " · ") == 1) print "done\t" a[2] }
  }' "$root/STATUS.md")"
while IFS=$'\t' read -r kind path ids; do   # a waiting entry's task id M<n>-... whose token is off the road is refused (C2-S1-r)
  [ "$kind" = entry ] || continue
  for id in ${ids//, / }; do
    m="$(sed -n 's/^M\([0-9][0-9]*\)-.*/\1/p' <<<"$id")"
    [ -z "$m" ] || road_on "$m" || fail "a waiting entry of STATUS.md names $id, whose milestone M$m is not a token on PLAN section 14's road"
  done
done <<<"$status_lines"
is_waiting() {   # <path under tests/fixtures/>: 0 when a waiting entry covers it and names a task that is neither done nor of an earlier milestone
  local rel="$1" kind path ids id m
  while IFS=$'\t' read -r kind path ids; do
    [ "$kind" = entry ] || continue
    path="${path#tests/fixtures/}"
    [ "$rel" = "$path" ] || { [[ "$path" == */ ]] && [[ "$rel" == "$path"* ]]; } || continue
    for id in ${ids//, / }; do
      m="$(sed -n 's/^M\([0-9][0-9]*\)-.*/\1/p' <<<"$id")"
      [ -n "$m" ] && road_on "$m" && road_before "$m" "$milestone" && continue   # earlier on the road, not by number
      grep -qxF "$(printf 'done\t%s' "$id")" <<<"$status_lines" || return 0
    done
  done <<<"$status_lines"
  return 1
}
# goldens_walk <fixtures dir> <expected dir> <stop list>: the walk of (a) over <fixtures dir>/review, its failures one per line in
# $tmp/walk.txt; sets checked, missing, waiting, stops and stale. <stop list>: the paths under <fixtures dir> of the stop fixtures (M6-G3).
goldens_walk() {
  local fx="$1" ex="$2" stopl="$3" f ms rel st c m
  missing=0; checked=0; waiting=0; stops=0; stale=0; : > "$tmp/walk.txt"
  for f in $(grep -rlE '^// achates-fixture' "$fx/review" --include='*.java' --include='*.kt' --include='*.asm' | sort); do
    ms="$(sed -n 's/^\/\/ milestone: *M//p' "$f" | head -1)"
    [ -n "$ms" ] || continue
    road_on "$ms" || { echo "the header of ${f#"$fx/"} gives the milestone M$ms, which is not a token on PLAN section 14's road" >> "$tmp/walk.txt"; missing=$((missing + 1)); continue; }
    road_at_most "$ms" "$milestone" || continue   # at or before the current one on the road, not by number (C2-S1-r)
    rel="${f#"$fx/"}"; st="${rel%.*}"
    if grep -qxF -- "$rel" "$stopl"; then   # a stop fixture has no golden (SF6): none asked, one there is stale, waiting or not
      stops=$((stops + 1))
      for c in $(sed -n 's/^\/\/ compilers: *//p' "$f" | head -1 | tr ',' ' '); do
        for g in "$ex/ir/$c/$st.ir.json" "$ex/lean/$c/$st"; do
          [ -e "$g" ] && { echo "a golden for the stop fixture $rel under $c: ${g#"$ex/"} (stale: a stop fixture has none)" >> "$tmp/walk.txt"; stale=$((stale + 1)); }
        done
      done
      continue
    fi
    if is_waiting "$rel"; then waiting=$((waiting + 1)); continue; fi
    for c in $(sed -n 's/^\/\/ compilers: *//p' "$f" | head -1 | tr ',' ' '); do
      checked=$((checked + 1))
      [ -f "$ex/ir/$c/$st.ir.json" ] || { echo "no IR golden for $rel under $c (milestone M$ms, current M$milestone)" >> "$tmp/walk.txt"; missing=$((missing + 1)); }
      for m in Types Consts Funs Ir Tv Main Bridge; do
        [ -f "$ex/lean/$c/$st/$m.lean" ] || { echo "no $m.lean golden for $rel under $c (milestone M$ms, current M$milestone)" >> "$tmp/walk.txt"; missing=$((missing + 1)); }
      done
    done
  done
}
# The stop fixtures, by the `stop` field of the harness's own list of the walked root alone (no build read: --built names no directory)
if "$achates" fixtures list --root "$root" --json --built "$tmp/no-build" "$root/tests/fixtures/review" > "$tmp/review-list.json" 2> "$tmp/review-list.err" \
   && python3 -c 'import json, sys; [print(f["key"]) for f in json.load(open(sys.argv[1], encoding="utf-8"))["fixtures"] if any("stop" in p for p in f["parts"])]' "$tmp/review-list.json" > "$tmp/stops.txt"; then
  goldens_walk "$root/tests/fixtures" "$expected" "$tmp/stops.txt"
  while IFS= read -r l; do fail "$l"; done < "$tmp/walk.txt"
  [ "$checked" -ge 75 ] || fail "only $checked (fixture, compiler) pairs of milestone at most M$milestone under tests/fixtures/review (wanted at least 75)"
  [ "$missing" = 0 ] && [ "$stale" = 0 ] && ok "every review fixture of milestone at most M$milestone has its IR document and seven Lean modules under each compiler it lists ($checked pairs; $waiting fixture(s) under a waiting entry of STATUS.md skipped; $stops stop fixture(s), with no golden, as docs/fixture-format.md 14 has it)"
else tail -2 "$tmp/review-list.err"; fail "achates fixtures list --json tests/fixtures/review (the stop fixtures of (a))"; fi
# (a)'s plant (M6-G3): a scratch tree with one stop fixture of the current milestone (a raw class with a field twice) and its list; the
# walk with the stop list passes it, the walk without it (today's reading before M6-G3) fails it, and a golden IR at its path is stale.
P="$tmp/stopplant"
mkdir -p "$P/tests/fixtures/review/probe" "$P/expected/ir/assembler/review/probe"
printf '# STATUS\n\n**Milestone:** M%s\n\n## Waiting fixtures\n\n## Needs a human\n' "$milestone" > "$P/STATUS.md"
{
  printf '// achates-fixture\n// source: promoted:review-M3-D2spike\n// feature: StopTwice\n// compilers: assembler\n// milestone: M%s\n' "$milestone"
  printf '// stop: probe.Bad CF2\n// entry: probe.StopTwice#f()I\n\n; Written by run.sh (check 5 (a)): probe.Bad, which nothing names, declares x:I twice.\n'
  printf '.class probe/StopTwice 52\n.method public static f ()I\n  iconst_1\n  ireturn\n.end\n\n'
  printf '.rawclass probe/Bad\n  version 0 52\n  pool\n    n utf8 "probe/Bad"\n    self class n\n    o utf8 "java/lang/Object"\n    sup class o\n'
  printf '    x utf8 "x"\n    i utf8 "I"\n  access 0x0021\n  this self\n  super sup\n  field 0x0009 x i\n  field 0x0009 x i\n  attributes {\n  }\n.endclass\n'
} > "$P/tests/fixtures/review/probe/StopTwice.asm"
: > "$tmp/no-stops.txt"
if "$achates" fixtures list --root "$P" --json --built "$tmp/no-build" > "$P/list.json" 2> "$tmp/plant-list.err" \
   && python3 -c 'import json, sys; [print(f["key"]) for f in json.load(open(sys.argv[1], encoding="utf-8"))["fixtures"] if any("stop" in p for p in f["parts"])]' "$P/list.json" > "$P/stops.txt" \
   && [ "$(cat "$P/stops.txt")" = review/probe/StopTwice.asm ]; then
  goldens_walk "$P/tests/fixtures" "$P/expected" "$P/stops.txt"; r1="$stops $stale $missing $(wc -l < "$tmp/walk.txt")"
  goldens_walk "$P/tests/fixtures" "$P/expected" "$tmp/no-stops.txt"; r2="$stops $missing $(wc -l < "$tmp/walk.txt")"
  cp "$expected/ir/javac/$stem.ir.json" "$P/expected/ir/assembler/review/probe/StopTwice.ir.json"
  goldens_walk "$P/tests/fixtures" "$P/expected" "$P/stops.txt"; r3="$stops $stale $(grep -c 'stale' "$tmp/walk.txt")"
  if [ "$r1" = "1 0 0 0" ] && [ "$r2" = "0 8 8" ] && [ "$r3" = "1 1 1" ]; then ok "(a)'s plant: a stop fixture with no golden passes by the list's stop field (without it, 8 missing goldens: the IR and seven modules, M12-T4), a golden at its path is stale"
  else fail "(a)'s plant: wanted '1 0 0 0', '0 8 8', '1 1 1' (stop list; without it; a golden at its path), got '$r1', '$r2', '$r3'"; fi
else tail -2 "$tmp/plant-list.err"; fail "(a)'s plant: achates fixtures list of the scratch tree, or its stop field"; fi
for c in javac ecj; do
  [ -f "$expected/ir/$c/$stem.ir.json" ] || fail "the golden $c/$stem.ir.json is missing"
  for m in Types Consts Funs Ir Tv Main Bridge; do [ -f "$expected/lean/$c/$stem/$m.lean" ] || fail "the golden $c/$stem/$m.lean is missing"; done
done
# the class files the judge reads (build/fixtures/<compiler>/<stem>): the gate's build has them, a run alone may not
if ! { [ -d "$root/build/fixtures/javac/$stem" ] && [ -d "$root/build/fixtures/ecj/$stem" ]; }; then
  "$achates" fixtures build --out "$root/build/fixtures" "$fixture" > "$tmp/fbuild.txt" 2>&1 || { cat "$tmp/fbuild.txt"; fail "achates fixtures build of $stem"; }
fi
javac "${jc[@]}" -proc:none -cp "$cp" -d "$tmp/tools" "$here"/../M2-T1a/tools/*.java "$here"/../M2-T1d/tools/*.java "$here"/../M2-T1e/tools/Linked.java \
  "$here"/../M1-S1/tools/Reemit.java "$here"/../M2-T6a/tools/*.java > "$tmp/javac-tools.txt" 2>&1 \
  || { echo "M3-D2spike review: FAIL the M2-T6a tools do not compile:" >&2; cat "$tmp/javac-tools.txt" >&2; exit 1; }
judge() {   # judge <tmp dir> [-D...] [--compilers c] : M2Goldens in both modes on D2Shapes.java
  local dir="$1"; shift
  local props=()
  while [ $# -gt 0 ] && [[ "$1" == -D* ]]; do props+=("$1"); shift; done
  java "${jvm[@]}" -Xss256m -Dkotlin.stdlib="$stdlib" "${props[@]}" -cp "$cp:$tmp/tools" M2Goldens both "$root" "$dir" "$reserved" "$@" "$fixture"
}
# the gate part (M3-capfix): 30 inputs a method for the judge (about 5 CPU s; 60 took 9), the neg-long plant's JVM at 10 (the
# header's edge input [1000, -1] catches it; 60 took 4.5 CPU s); --deep: 300 for both, as the judges of M2-T1a and M2-T2a
inputs=30; plantInputs=10; minRuns=700
[ "$deep" = 1 ] && { inputs=300; plantInputs=300; minRuns=1400; }
# (b) the real goldens, with the JVM
judge "$tmp/real" -Djvm=all -Dinputs=$inputs > "$tmp/real.txt" 2>&1 &
pid5b=$!
# (c) the milestone rule of the judge: the M3 header under M2 selects nothing
judge "$tmp/m2" -Dmilestone=M2 > "$tmp/m2.txt" 2>&1 &
pid5c=$!
# (d) planted errors: plant <name> <compiler> <ir|lean/Module> <sed script> [jvm]: a copy of that compiler's goldens with one change
# in one file, judged under that compiler alone; the judge must report it with the message the plant should draw
plant() {
  local name="$1" c="$2" kind="$3" script="$4" src dst jvmp=()
  local copy="$tmp/plant-$name"
  [ "${5:-}" = jvm ] && jvmp=(-Djvm=all -Dinputs=$plantInputs)
  mkdir -p "$copy/ir/$c/$(dirname "$stem")" "$copy/lean/$c/$stem"
  cp "$expected/ir/$c/$stem.ir.json" "$copy/ir/$c/$stem.ir.json"
  cp "$expected/lean/$c/$stem"/*.lean "$copy/lean/$c/$stem/"
  if [ "$kind" = ir ]; then src="$expected/ir/$c/$stem.ir.json"; dst="$copy/ir/$c/$stem.ir.json"
  else src="$expected/lean/$c/$stem/${kind#lean/}.lean"; dst="$copy/lean/$c/$stem/${kind#lean/}.lean"; fi
  sed "$script" "$src" > "$dst"
  cmp -s "$src" "$dst" && fail "could not plant $name in $c/$(basename "$dst"): the result equals the golden"
  judge "$copy/work" "${jvmp[@]}" -Dexpected.ir="$copy/ir" -Dexpected.lean="$copy/lean" --compilers "$c" > "$tmp/plant-$name.txt" 2>&1 &
  plantPids="$plantPids $!"
}
plantPids=""
plant hash-const  javac lean/Funs '0,/1000000007#32/s/1000000007#32/1000000008#32/'
plant neg-long    javac ir        '0,/{"k":"const","type":"J","value":"-1"}/s/{"k":"const","type":"J","value":"-1"}/{"k":"const","type":"J","value":"-2"}/' jvm
plant check-drop  ecj   lean/Funs '0,/^ *_root_\.Java\.checkDivisor (_root_\.Java\.imul p 1000000007#32)/{/^ *_root_\.Java\.checkDivisor (_root_\.Java\.imul p 1000000007#32)/d}'
plant fix-drop    ecj   lean/Funs '/^def review\.D2Shapes\.mutualA /,/^partial_fixpoint$/{/^partial_fixpoint$/d}'
plant lshl-lshr   javac ir        's/"op":"lshl"/"op":"lshr"/g'   # both: the check and the division keep the same divisor, so the document stays valid
copy="$tmp/plant-javac-copy"; mkdir -p "$copy/ir/ecj/$(dirname "$stem")" "$copy/lean/ecj/$stem"
sed 's/"compiler": "javac"/"compiler": "ecj"/' "$expected/ir/javac/$stem.ir.json" > "$copy/ir/ecj/$stem.ir.json"
for m in Types Consts Ir Tv Main Bridge; do cp "$expected/lean/javac/$stem/$m.lean" "$copy/lean/ecj/$stem/"; done   # M12-T4: the judge wants all seven
sed 's/ (javac)$/ (ecj)/' "$expected/lean/javac/$stem/Funs.lean" > "$copy/lean/ecj/$stem/Funs.lean"
cmp -s "$copy/ir/ecj/$stem.ir.json" "$expected/ir/ecj/$stem.ir.json" && fail "javac's IR with the compiler renamed equals ECJ's golden: the plant is void"
judge "$copy/work" -Dexpected.ir="$copy/ir" -Dexpected.lean="$copy/lean" --compilers ecj > "$tmp/plant-javac-copy.txt" 2>&1 &
plantPids="$plantPids $!"
# (e) ECJ's goldens against javac's (M12-T4: Ir and Tv are written from the IR, which differs as expected/ecj-vs-javac.ir.diff says)
for m in Types Consts Bridge Main; do
  cmp -s "$expected/lean/ecj/$stem/$m.lean" "$expected/lean/javac/$stem/$m.lean" || fail "$m.lean differs between ecj and javac (only Funs.lean may)"
done
norm() { grep -E '^[<>]' | sed 's/^\([<>]\) */\1 /'; }
diff <(sed 's/"compiler": "ecj"/"compiler": "javac"/' "$expected/ir/ecj/$stem.ir.json") "$expected/ir/javac/$stem.ir.json" | norm > "$tmp/ir.diff"
diff <(sed 's/ (ecj)$/ (javac)/' "$expected/lean/ecj/$stem/Funs.lean") "$expected/lean/javac/$stem/Funs.lean" | norm > "$tmp/funs.diff"
if cmp -s "$tmp/ir.diff" "$here/expected/ecj-vs-javac.ir.diff"; then ok "the IR goldens differ only in nonZero: ECJ returns from each arm, javac joins the constants in s0 (expected/ecj-vs-javac.ir.diff)"
else diff "$here/expected/ecj-vs-javac.ir.diff" "$tmp/ir.diff"; fail "the IR goldens of ecj and javac differ otherwise than expected/ecj-vs-javac.ir.diff says"; fi
if cmp -s "$tmp/funs.diff" "$here/expected/ecj-vs-javac.funs.diff"; then ok "Funs.lean differs only by the compiler in the comment lines and in nonZero (expected/ecj-vs-javac.funs.diff)"
else diff "$here/expected/ecj-vs-javac.funs.diff" "$tmp/funs.diff"; fail "Funs.lean of ecj and javac differ otherwise than expected/ecj-vs-javac.funs.diff says"; fi
grep -q '^-- review.D2Shapes#nonZero(I)Z (ecj)$' "$expected/lean/ecj/$stem/Funs.lean" && grep -q '"compiler": "ecj"' "$expected/ir/ecj/$stem.ir.json" \
  && ok "the ecj goldens name their compiler" || fail "the ecj goldens do not name ecj"
# (f) the committed goldens as Lake packages against lean/, one after the other: the first build also compiles the objects of the
# Achates modules into lean/.lake/build/ir when they are missing, and two Lake processes writing them at once race. (The race seen
# at the review was the two packages in one directory, $tmp/lake-ecj: `local c="$1" d="$tmp/lake-$c"` expands $c before
# local assigns it; fixed at M3-S1fix.)
lakepkg() {   # lakepkg <compiler>: the committed modules as a package under -M 3500 (M12-T4: naming.md's roots; main builds six, no executable imports Tv); build, fixpoint check, registry
  local c="$1"
  local d="$tmp/lake-$c" log rc n chk ids want
  mkdir -p "$d"
  cp "$expected/lean/$c/$stem"/*.lean "$d/"
  cp "$root/lean/lean-toolchain" "$d/"
  printf 'name = "gen"\ndefaultTargets = ["main"]\nleanOptions = { autoImplicit = false }\n\n[[require]]\nname = "Achates"\npath = "%s"\n\n[[lean_lib]]\nname = "Gen"\nroots = ["Types", "Consts", "Funs", "Ir", "Tv", "Bridge"]\nmoreLeanArgs = ["-M", "3500"]\n\n[[lean_exe]]\nname = "main"\nroot = "Main"\n' "$root/lean" > "$d/lakefile.toml"
  log="$(cd "$d" && lake build 2>&1)"; rc=$?
  if [ "$rc" != 0 ] || grep -qvE '^(info: .*|✔ \[[0-9]+/[0-9]+\] (Built|Replayed|Compiled|Linked) .*|Build completed successfully.*)$' <<<"$log"; then
    echo "$log" | tail -30; fail "the $c goldens of $stem do not build as a package (lake exit $rc, or a line that is not Lake's progress)"; return
  fi
  n="$(cat "$d"/*.lean | grep -c '^partial_fixpoint$')"
  printf 'import Main\nimport AchatesProof.FixpointCheck\n#assert_all_jresult_fixpoints_in Types Consts Funs Ir Bridge Main\n' > "$d/Check.lean"
  chk="$(cd "$d" && lake env lean Check.lean 2>&1)"; rc=$?
  if [ "$rc" != 0 ] || ! grep -q "partial_fixpoint functions: $n\$" <<<"$chk" || [ "$n" -lt 14 ]; then echo "$chk" | tail -10; fail "the fixpoint check on the $c goldens does not pass with $n partial_fixpoint functions (14 at the review)"; return; fi
  ids="$(cd "$d" && ./.lake/build/bin/main --list 2>&1)" || { fail "the executable of the $c goldens does not answer --list: $ids"; return; }
  want="$(grep -oE '"id": *"[^"]+"' "$expected/ir/$c/$stem.ir.json" | sed 's/"id": *"//; s/"$//' | sort -u | tr '\n' ' ')"
  [ "$(echo "$ids" | sort | tr '\n' ' ')" = "$want" ] \
    || { fail "the registry of the $c goldens lists [$(echo "$ids" | tr '\n' ' ')], the document's methods are [$want]"; return; }
  ok "the $c goldens of $stem build as a Lake package with no warning under -M 3500, the fixpoint check counts their $n partial_fixpoint functions, the registry lists the document's $(echo "$ids" | wc -l) methods"
}
if [ "$deep" = 1 ]; then lakepkg javac   # the gate part (M3-capfix) builds ECJ's package only: javac's Funs.lean is check 4's live text byte for byte
else echo "     the javac goldens as a Lake package: with --deep (check 4 built the same Funs.lean live)"; fi
lakepkg ecj
wait "$pid5b"; rc5b=$?
summary="$(grep ' goldens judged ' "$tmp/real.txt" | tail -1)"
if [ "$rc5b" = 0 ] && ! grep -q '^FAIL' "$tmp/real.txt" && [[ "$summary" =~ ^2\ goldens\ judged\ \(ecj\ 1,\ javac\ 1\),\ 0\ missing,\ ([0-9]+)\ JVM\ runs,\ 0\ failures$ ]] && [ "${BASH_REMATCH[1]}" -ge "$minRuns" ] \
   && [ "$(grep -c 'the golden IR is the second reading.s document byte for byte (14 record(s), 8 judged)' "$tmp/real.txt")" = 2 ] \
   && [ "$(grep -c 'section 4 on the golden agrees with the JVM' "$tmp/real.txt")" = 2 ] \
   && [ "$(grep -c 'five Lean modules' "$tmp/real.txt")" = 2 ] \
   && grep -q "^note the current milestone is M$milestone:" "$tmp/real.txt"; then
  ok "the 12 goldens: IR = the second reading (14 records, 8 judged), canonical, valid, the header's verdicts, section 4 = the JVM at $inputs inputs a method; Lean = the second emitter; the judge read milestone M$milestone from STATUS.md ($summary)"
else grep -v '^ok   ' "$tmp/real.txt" | head -40; fail "the judge of the goldens: '$summary' (exit $rc5b; wanted 2 judged, 0 missing, at least $minRuns JVM runs, 0 failures, milestone M$milestone)"; fi
wait "$pid5c" && fail "the judge under -Dmilestone=M2 exits 0 on the M3 fixture" || true
if [ "$(grep -c "^FAIL $stem.java (\(javac\|ecj\)): the header selects no judged method with code" "$tmp/m2.txt")" = 2 ] && grep -q ', 2 failures$' "$tmp/m2.txt"; then
  ok "under -Dmilestone=M2 the M3 header selects no judged method and both goldens fail (the round-2 report); at M$milestone they are judged"
else grep -v '^ok   ' "$tmp/m2.txt" | head -10; fail "the judge under -Dmilestone=M2 does not report the M3 header as selecting no method"; fi
for p in $plantPids; do wait "$p" || true; done
expect() {   # expect <name> <compiler> <grep pattern of the message the plant must draw> <what>
  local log="$tmp/plant-$1.txt"
  if grep -q '^FAIL' "$log" && grep "^FAIL $stem.java ($2)" "$log" | grep -Eq "$3" && ! grep -q ' 0 failures$' "$log"; then ok "planted $4 ($2): the judge reports it"
  else grep -v '^ok   ' "$log" | head -10; fail "planted $4 ($2): the judge does not report it as '$3'"; fi
}
expect hash-const javac "Funs.lean differs from docs/naming.md's text" "the hash constant 1000000007#32 written 1000000008#32"
expect neg-long   javac "the golden IR differs from the second reading" "the negative long constant -1 written -2 (the second reading)"
expect neg-long   javac "section 4 on the golden against the JVM" "the negative long constant -1 written -2 (the JVM)"
expect check-drop ecj   "Funs.lean differs from docs/naming.md's text" "the checkDivisor of the hash multiplication dropped"
expect fix-drop   ecj   "Funs.lean differs from docs/naming.md's text" "the partial_fixpoint of mutualA dropped"
expect lshl-lshr  javac "the golden IR differs from the second reading" "lshl written lshr in the check and the division"
expect javac-copy ecj   "the golden IR differs from the second reading" "javac's document and modules in place of ECJ's"

if [ "$deep" = 1 ]; then
  echo "== deep. the power check: the same against a copy of lean/ whose sealed definitions are plain definitions"
  plain="$tmp/plain/lean"; mkdir -p "$plain"
  ( cd "$root/lean" && tar --exclude=.lake -cf - . ) | ( cd "$plain" && tar -xf - )
  sed -i 's/^sealed def /def /' "$plain"/AchatesExec/Java/{Prim,Conv,Bool,Cmp,Array,Field}.lean "$plain"/AchatesExec/Jdk/*.lean
  [ "$(grep -l '^sealed def ' "$plain"/AchatesExec/Java/*.lean "$plain"/AchatesExec/Jdk/*.lean | wc -l)" = 0 ] || fail "deep: a sealed def is left in the plain copy"
  ( cd "$plain" && lake build AchatesExec ) > "$tmp/plain-build.txt" 2>&1 || { cat "$tmp/plain-build.txt" | tail -5; fail "deep: the plain copy does not build AchatesExec"; }
  failed=0
  for f in "$here"/shapes/*.lean; do
    b="$(basename "$f" .lean)"
    if ( cd "$plain" && lake env lean -M 3500 "$f" ) > "$tmp/plain-$b.txt" 2>&1; then echo "     shape $b builds with the plain runtime too"
    else failed=$((failed + 1)); echo "     shape $b fails with the plain runtime: $(grep -oE '\(kernel\) [a-z ]+' "$tmp/plain-$b.txt" | head -1)"; fi
  done
  if [ "$failed" -ge 12 ]; then ok "deep: $failed of $n shapes fail with the plain runtime (8 of 14 at the review, 12 of 19 since the M5-T2b reviewer step)"
  else fail "deep: only $failed shapes fail with the plain runtime: the shapes lost their power"; fi
  # Compiled.lean against the plain runtime: its loops (`Java.idiv 7#32 (Java.iadd p (-1#32))`; the array loop's index by a large
  # constant) are failing kernel shapes there, so the file does not elaborate; the IR of the other wrappers is still traced, and must
  # be the sealed IR with .real erased (`blocks` leaves out every `w_loop*`); under the kernel's own cap, as the shapes and the
  # packages (M3-capfix: without -M the runaway grew until the host killed lean, the log stopped at one buffer with no message, and
  # the check read that as "builds")
  ( cd "$plain" && lake env lean -M 3500 "$here/tools/Compiled.lean" ) > "$tmp/plain-compiled.txt" 2>&1; rcpc=$?
  if [ "$rcpc" != 0 ] && grep -q 'excessive memory\|deep recursion' "$tmp/plain-compiled.txt"; then ok "deep: the loops of tools/Compiled.lean fail in the kernel with the plain runtime"
  elif [ "$rcpc" = 0 ]; then fail "deep: the loops of tools/Compiled.lean build with the plain runtime: they lost their power"
  else tail -3 "$tmp/plain-compiled.txt"; fail "deep: lean on tools/Compiled.lean with the plain runtime ended ($rcpc) without the kernel's message: killed, or another error"; fi
  blocks() { awk '/^    def w_loop/ { skip = 1 } /^\[Compiler\.IR\]/ { skip = 0 } /^    def w_/ && !/^    def w_loop/ { skip = 0 } skip == 0 && /^    / { print }' "$1"; }
  if diff <(blocks "$tmp/compiled.txt" | sed 's/\.real//g') <(blocks "$tmp/plain-compiled.txt") > "$tmp/ir-diff.txt" && [ "$(blocks "$tmp/compiled.txt" | grep -c '^    def w_')" -ge 230 ] \
     && [ "$(blocks "$tmp/compiled.txt" | grep '^    def w_jdk_' | awk '{ print $2 }' | sort -u | wc -l)" -ge 49 ]; then
    ok "deep: the IR of the wrappers (without the loop) against lean/ is the plain runtime's IR with .real erased"
  else head -10 "$tmp/ir-diff.txt"; fail "deep: the IR of the wrappers differs from the plain runtime's"; fi
  if [ -d "$pkg" ]; then
    mkdir -p "$tmp/pkg-plain"; cp "$pkg"/*.lean "$pkg/lean-toolchain" "$tmp/pkg-plain/"
    if build_pkg "$plain" "$tmp/pkg-plain" "$tmp/pkg-plain-build.txt"; then fail "deep: the package of D2Shapes builds with the plain runtime: it lost its power"
    else ok "deep: the package of D2Shapes fails with the plain runtime ($(grep -c 'excessive memory\|deep recursion' "$tmp/pkg-plain-build.txt") kernel errors)"; fi
    # the committed javac goldens (check 5): the live Funs.lean is the golden byte for byte (the gate's golden step), so the build
    # above is the goldens' build; when it is not, the golden package is built against the plain copy as well
    if cmp -s "$pkg/Funs.lean" "$expected/lean/javac/$stem/Funs.lean"; then ok "deep: the live Funs.lean of check 4 is the committed javac golden byte for byte: the plain-runtime failure above is the goldens'"
    else
      mkdir -p "$tmp/golden-plain"; cp "$expected/lean/javac/$stem"/*.lean "$root/lean/lean-toolchain" "$tmp/golden-plain/"
      if build_pkg "$plain" "$tmp/golden-plain" "$tmp/golden-plain-build.txt"; then fail "deep: the committed javac goldens of D2Shapes build with the plain runtime: they lost their power"
      else ok "deep: the committed javac goldens of D2Shapes fail with the plain runtime ($(grep -c 'excessive memory\|deep recursion' "$tmp/golden-plain-build.txt") kernel errors)"; fi
    fi
  fi
  # the power of check 2's namespace rules (the M5-T2b reviewer step): six constants under `Jdk` planted in a copy of lean/ with its
  # build (only the Jdk modules, the root and SealedEquations rebuild), each named by tools/Library.lean. AchatesProof.Sealed scans
  # the definitions directly in a `Jdk.<Class>` namespace only: of these it sees `Jdk.Math.plain` (and, until its count is
  # updated, the count), not the other five.
  stray="$tmp/stray/lean"; mkdir -p "$stray"
  ( cd "$root/lean" && tar -cf - . ) | ( cd "$stray" && tar -xf - )
  printf '\nnamespace Jdk.Math\ndef plain (a : JInt) : JInt := a\ndef abs_i.helper (a : JInt) : JInt := a\nend Jdk.Math\nnamespace Jdk.Math.Inner\ndef x (a : JInt) : JInt := a\nend Jdk.Math.Inner\n' >> "$stray/AchatesExec/Jdk/Math.lean"
  printf '\nnamespace Jdk.Math\nsealed def stray (a : JInt) : JResult JInt := .ok a\nend Jdk.Math\n' >> "$stray/AchatesExec/Jdk/Integer.lean"
  printf '\nnamespace Jdk.Short\nsealed def f (a : JInt) : JResult JInt := .ok a\nend Jdk.Short\n' >> "$stray/AchatesExec/Jdk/Long.lean"
  printf '\nnamespace Jdk.System.Deep\nsealed def g (a : JInt) : JResult JInt := .ok a\nend Jdk.System.Deep\n' >> "$stray/AchatesExec/Jdk/System.lean"
  # since M6-T2b, the sixth namespace: a plain definition in `Jdk.Kotlin`, a sealed model of `Jdk.Kotlin` declared by the Long module
  printf '\nnamespace Jdk.Kotlin\ndef plain (a : JInt) : JInt := a\nend Jdk.Kotlin\n' >> "$stray/AchatesExec/Jdk/Kotlin.lean"
  printf '\nnamespace Jdk.Kotlin\nsealed def stray (a : JInt) : JResult JInt := .ok a\nend Jdk.Kotlin\n' >> "$stray/AchatesExec/Jdk/Long.lean"
  if ( cd "$stray" && lake build AchatesExec AchatesProof.SealedEquations ) > "$tmp/stray-build.txt" 2>&1; then
    ( cd "$stray" && lake env lean -M 3500 "$here/tools/Library.lean" ) > "$tmp/stray-library.txt" 2>&1
    missed=""
    for want in 'Jdk.Math.plain: a constant under Jdk that is no sealed model.s part: no holder' \
                'Jdk.Math.abs_i.helper: a constant under Jdk that is no sealed model.s part: below Jdk.Math.abs_i, not one of real, holder, csimp' \
                'Jdk.Math.Inner.x: a constant under Jdk that is no sealed model.s part: below a name that has no holder' \
                'Jdk.Math.stray.holder: declared by \(some AchatesExec.Jdk.Integer\), not AchatesExec.Jdk.Math' \
                'Jdk.Short.f.holder: a holder in Jdk.Short, not one of the six namespaces' \
                'Jdk.System.Deep.g.holder: a holder outside the Java namespace and the six Jdk.<Class> namespaces' \
                'Jdk.Kotlin.plain: a constant under Jdk that is no sealed model.s part: no holder' \
                'Jdk.Kotlin.stray.holder: declared by \(some AchatesExec.Jdk.Long\), not AchatesExec.Jdk.Kotlin'; do
      grep -qE "^$want" "$tmp/stray-library.txt" || missed="$missed [$want]"
    done
    if [ -z "$missed" ] && ! grep -q '^M3-D2spike Library: ok' "$tmp/stray-library.txt"; then ok "deep: eight constants planted under Jdk are each named by tools/Library.lean"
    else head -20 "$tmp/stray-library.txt"; fail "deep: tools/Library.lean did not name every planted constant under Jdk:$missed"; fi
  else tail -5 "$tmp/stray-build.txt"; fail "deep: the copy of lean/ with eight constants planted under Jdk does not build"; fi
fi

echo "== 6. M4-T4b reviewer step: the names the emitter writes for objects against the sealed set (plan/M4.md, \"Carried from M3-D2\")"
# the product emitter (in-process, tools/ObjNames.java) on documents of M4 before the goldens hold any: the spec's six M4 examples, review/M4-T4a's
# 17 documents and the M4-T2b probes (review/M3-T4a/tools/objdocs.py); check 2 reads every golden's Funs, the objects' too from M4-T2a's
# activation. In Funs and Types (the model), every `_root_.Java.<name>` must be sealed, and every other global that the package does not
# declare must be a name of the runtime that is no operation: the Lean types of the IR's types, `Option.some`/`none`, `Bool.false`/`true`,
# and the exception values of lean/AchatesExec/Java/Exn.lean (JExn.sub and its twelve constants, data that M4-T1e left plain): an operation
# in another namespace than `Java` is one that AchatesProof.Sealed would not see.
od="$tmp/objdocs"
if command -v python3 > /dev/null && PYTHONDONTWRITEBYTECODE=1 python3 "$here/../M3-T4a/tools/objdocs.py" "$od" spec probes > "$tmp/objdocs.txt" 2>&1 \
   && javac "${jc[@]}" -proc:none -cp "$cp" -d "$tmp/tools" "$here/tools/ObjNames.java" > "$tmp/javac-on.txt" 2>&1; then
  java "${jvm[@]}" -cp "$cp:$tmp/tools" ObjNames "$od/spec" "$here/../M4-T4a/documents" "$od/probes" > "$tmp/objnames.txt" 2>&1
  [[ "$(tail -1 "$tmp/objnames.txt")" =~ ^objects\ ([0-9]+)\ documents,\ 2\ refused$ ]] && [ "${BASH_REMATCH[1]}" -ge 141 ] \
    || fail "the product on the documents of M4: wanted at least 141 emitted (the probes grow with main's M4-T2b set) and M4-T2b's two refused (j02, n03), got '$(tail -1 "$tmp/objnames.txt")'"
  awk '$1 == "NAME" && $2 ~ /^Java\./ { sub(/^Java\./, "", $2); print $2 }' "$tmp/objnames.txt" | sort -u > "$tmp/obj-java.txt"
  unsealed="$(comm -23 "$tmp/obj-java.txt" "$tmp/sealed.txt")"
  n="$(wc -l < "$tmp/obj-java.txt")"
  if [ -z "$unsealed" ] && [ "$n" -ge 45 ]; then ok "every Java name the product writes for documents of M4 ($n) is a sealed operation"
  else fail "Java names written for documents of M4 that are not sealed: '$unsealed' ($n names, at least 45 wanted)"; fi
  for f in getfield getfieldZ getfieldB getfieldS getfieldC putfield putfieldZ putfieldB putfieldS putfieldC checkNonnull; do
    grep -qx "$f" "$tmp/obj-java.txt" || fail "the documents of M4 reach no Java.$f (the check would not see it unsealed)"
  done
  { printf '%s\n' Bool Bool.false Bool.true JArray JArrayRef JByte JChar JInt JLong JResult JShort Nat Option Option.none Option.some Unit
    sed -n 's/^def \([A-Za-z]*\) .*/JExn.\1/p' "$root/lean/AchatesExec/Java/Exn.lean"; } | sort -u > "$tmp/obj-allowed.txt"
  # since M5-T2b: a `Jdk.<Class>.<name>` written must be a sealed JDK model (none for the documents of M4)
  unsealed="$(awk '$1 == "NAME" && $2 ~ /^Jdk\./ { print $2 }' "$tmp/objnames.txt" | LC_ALL=C sort -u | LC_ALL=C comm -23 - "$tmp/sealed-jdk.txt")"
  [ -z "$unsealed" ] || fail "Jdk names written for documents of M4 that are not sealed models: '$unsealed'"
  awk '$1 == "NAME" && $2 !~ /^Java\./ && $2 !~ /^Jdk\./ { print $2 }' "$tmp/objnames.txt" | sort -u > "$tmp/obj-other.txt"
  other="$(comm -23 "$tmp/obj-other.txt" "$tmp/obj-allowed.txt")"
  if [ -z "$other" ] && grep -qx 'JExn.sub' "$tmp/obj-other.txt"; then ok "no other global of the runtime is written ($(wc -l < "$tmp/obj-other.txt") names: types, Option, Bool, JExn's values)"
  else fail "globals written for documents of M4 that are neither the package's nor sealed nor data of the runtime: '$other'"; fi
  # power: with Java.putfieldZ taken out of the sealed list, the comparison names it
  grep -vx putfieldZ "$tmp/sealed.txt" > "$tmp/sealed-less.txt"
  [ "$(comm -23 "$tmp/obj-java.txt" "$tmp/sealed-less.txt")" = putfieldZ ] && ok "power: a sealed list without putfieldZ is caught" || fail "power: the comparison did not name putfieldZ"
else cat "$tmp/objdocs.txt" "$tmp/javac-on.txt" 2>/dev/null | tail -5; fail "objdocs.py or tools/ObjNames.java"; fi

echo "== 7. M5-T1c reviewer step: the names the emitter writes for extracted constants against the sealed set"
# documents with constants (docs/ir-spec.md 2.7) of review/M5-T1c's generator before any golden holds one (M5-T1d's activation): every leaf
# type and 1 to 3 dimensions, rows of length 0, N = 1024, a nested holder, names of BMP and supplementary letters and a combining mark. The
# model is Types, Consts and Funs (ObjNames reads Consts since this step): every `_root_.Java.<name>` must be sealed (the boundary conversions
# of a narrow read and the loads of every element type among them), and every other global must be the package's own (the declarations
# `def «#constants».f_…` of Consts) or a name of the runtime that is no operation (JArray, Option.some, Bool.true and Bool.false, the types).
c5="$tmp/c5docs"
if [ -f "$tmp/tools/ObjNames.class" ] && PYTHONDONTWRITEBYTECODE=1 python3 "$here/../M5-T1c/tools/gen5c.py" "$c5" 1 1 edges > "$tmp/gen5c.txt" 2>&1; then
  java "${jvm[@]}" -cp "$cp:$tmp/tools" ObjNames "$c5/g1/doc.ir.json" "$c5/edges/doc.ir.json" > "$tmp/c5names.txt" 2>&1
  [ "$(tail -1 "$tmp/c5names.txt")" = "objects 2 documents, 0 refused" ] || fail "the product on review/M5-T1c's documents: wanted 2 emitted, got '$(tail -1 "$tmp/c5names.txt")'"
  awk '$1 == "NAME" && $2 ~ /^Java\./ { sub(/^Java\./, "", $2); print $2 }' "$tmp/c5names.txt" | sort -u > "$tmp/c5-java.txt"
  unsealed="$(comm -23 "$tmp/c5-java.txt" "$tmp/sealed.txt")"
  [ -z "$unsealed" ] && ok "every Java name the product writes for documents with constants ($(wc -l < "$tmp/c5-java.txt")) is a sealed operation" \
    || fail "Java names written for documents with constants that are not sealed: '$unsealed'"
  for f in ofBool ofByte ofShort ofChar zaload baload saload caload iaload laload aaload; do
    grep -qx "$f" "$tmp/c5-java.txt" || fail "the documents with constants reach no Java.$f (the check would not see it unsealed)"
  done
  awk '$1 == "NAME" && $2 !~ /^Java\./ && $2 !~ /^Jdk\./ { print $2 }' "$tmp/c5names.txt" | sort -u > "$tmp/c5-other.txt"
  other="$(comm -23 "$tmp/c5-other.txt" "$tmp/obj-allowed.txt")"
  if [ -z "$other" ] && grep -qx 'JArray' "$tmp/c5-other.txt" && grep -qx 'Bool.true' "$tmp/c5-other.txt"; then ok "no other global is written: the constants are the package's own declarations ($(wc -l < "$tmp/c5-other.txt") runtime names: types, Option, Bool)"
  else fail "globals written for documents with constants that are neither the package's nor sealed nor data of the runtime: '$other'"; fi
  # power: without Consts in the model (the reading of check 6 before this step) the references to the constants are undeclared globals
  java "${jvm[@]}" -Dobjnames.consts=off -cp "$cp:$tmp/tools" ObjNames "$c5/g1/doc.ir.json" "$c5/edges/doc.ir.json" > "$tmp/c5off.txt" 2>&1
  nc="$(grep -c '^NAME «#constants»\.f_' "$tmp/c5off.txt")"
  [ "$nc" -ge 40 ] && ok "power: without Consts in the model the $nc constant names the documents read are undeclared" || fail "power: without Consts, wanted at least 40 undeclared «#constants» names, got $nc"
else cat "$tmp/gen5c.txt" 2>/dev/null | tail -5; fail "review/M5-T1c's tools/gen5c.py or tools/ObjNames.java (check 6)"; fi

echo "M3-D2spike review: $fails failed$([ "$deep" = 1 ] && echo ' (--deep: the power check ran)')"
if [ "$fails" = 0 ]; then echo "M3-D2spike review fixtures: all ok"; else echo "M3-D2spike review fixtures: FAILED" >&2; exit 1; fi

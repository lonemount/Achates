#!/usr/bin/env bash
# Reviewer fixtures for M12-T7l (frontend/jvmrun: the worker classifies objects by class name and no longer loads a shape's classes
# at the shape request; preparation loads and links what a call first uses). Usage, from anywhere:
#   tests/fixtures/review/M12-T7l/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review fixtures). Nothing here has a wall-clock limit of its own:
# the only short limits are the D13 timeouts of calls that never end.
#
# The property (docs/reviews/M12-T7l.md): the JVM side of the differential reaches every generated method's value or exception
# inside the existing allowances (preparation's 60000 ms, the call's timeout), with the JVM's own values and exceptions; a call that
# does not end stays a timeout (D13), never a value and never a preparation error; no method the JVM runs leaves the step.
# Checked here, each on the worker as the differential drives it (tools/Fam7l.java; rows/*.tsv hold the JVM's own outcome lines):
#   1. probes/Gen7l.kt (one program in the generator's kotlinc shape): every row's outcome through the real worker; the same rows
#      with four runners at a time; the object builder's gen(int) hook right after a shape.
#   2. the same rows, each on a new worker under the shape the differential sends (RunShape.STATIC for a scalar method): the shape
#      request defines no class, and the first call defines no class: what it first uses was loaded and linked by preparation.
#   3. probes/Mon7l.kt: the monitor's findings by class kind (owned written, returned as it came, copied; a value shared), and an
#      input object made of a second class that no method body names.
#   4. probes/Opt7l.kt with probes/OptDep7l.kt absent at run time (an optional dependency named only by a companion member's
#      signature): every method the JVM runs has its value.
#   5. probes/Loop7l.kt: a body that never ends and an initializer that never ends are timeouts, the worker is replaced, and the
#      next row has its value.
#   6. probes/Init7l.kt: preparation runs no initializer; the first call that uses a class runs it once; a throwing initializer
#      throws inside the call, ExceptionInInitializerError and then NoClassDefFoundError.
#   7. D13 at the comparison: a JVM timeout line is no pass beside any model line.
#   8. (round 2) probes/Seal7l.kt beside a sealed jar: a class that the file class names and the class loader refuses to define with
#      an unchecked exception (URLClassLoader's sealing violation, a SecurityException). Every method the JVM runs has its value,
#      and the one that uses the class throws that exception inside the call (F4: the preparation let it out, and the method was
#      an error).
#   9. (round 2) probes/Sup7l.kt: a class whose superclass is absent at run time: NoClassDefFoundError inside the call, each time.
#  10. (round 2) tools/Pool7l.java: the preparation's reader of a constant pool names exactly the classes ASM names, for every
#      class file of kotlin-stdlib, the probes, jvmrun and asm.
#  11. (round 3) tools/Odd7l.java: the preparation throws nothing and changes no later answer, for a class of every kind that the
#      class loader or the JVM refuses (a prohibited package, a truncated file, a file of another name, a body the verifier refuses,
#      a class-file version of the future, an absent or final superclass, a superclass cycle, a throwing initializer, an interface,
#      an absent method, an absent class): the call that uses it gives the JVM's own answer, twice; and for a class file that names
#      a class with an unusual name (the companion's lookup by resource name is outside the preparation's try).
# M12T7L_TWIN=<class dir[:class dir]> puts compiled classes of achates.jvmrun before the install (a twin of main, or of a repair).
# Needs java and javac (the pinned JDK 21) and the CLI's install (its kotlinc, kotlin-stdlib and the tool's jars).
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd -P)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
count=0
check() { count=$((count + 1)); if [ "$1" -eq 0 ]; then echo "ok   $2"; else echo "FAIL $2"; fails=$((fails + 1)); fi; }

lib="$root/frontend/cli/build/install/achates/lib"
one() { ls "$lib"/"$1"-[0-9]*.jar 2>/dev/null | head -1; }
STDLIB="$(one kotlin-stdlib)"
KCP="$(one kotlin-compiler-embeddable):$STDLIB:$(one kotlin-script-runtime):$(one kotlin-reflect):$(one kotlinx-coroutines-core-jvm):$(one annotations):$(one kotlin-daemon-embeddable):$(one kotlin-build-tools-api)"
[ -n "$STDLIB" ] && [ -n "$(one kotlin-compiler-embeddable)" ] && [ -n "$(one jvmrun)" ] || { echo "M12-T7l review: FAIL the install's lib lacks kotlinc, kotlin-stdlib or the tool's jars" >&2; exit 1; }
kotlinc() { java -XX:ActiveProcessorCount=1 -cp "$KCP" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture "$@"; }
TOOL="${M12T7L_TWIN:+$M12T7L_TWIN:}$tmp/tools:$lib/*"
achates() { java -XX:ActiveProcessorCount=1 -cp "$lib/*" achates.cli.Main "$@"; }
# One driver run: its own ok/FAIL lines are this script's checks.
drive() {
  java -XX:ActiveProcessorCount=1 -cp "$TOOL" achates.jvmrun.Fam7l "$@" > "$tmp/drive.txt" 2>&1
  local status=$? oks bad
  oks=$(grep -c '^ok   ' "$tmp/drive.txt"); bad=$(grep -c '^FAIL ' "$tmp/drive.txt")
  grep '^ok   \|^FAIL ' "$tmp/drive.txt" | cut -c1-420
  count=$((count + oks + bad)); fails=$((fails + bad))
  if [ "$status" -ne 0 ] && [ "$bad" -eq 0 ]; then check 1 "the driver ends ($*): $(tail -3 "$tmp/drive.txt" | tr '\n' ' ' | cut -c1-300)"; fi
  if [ "$status" -eq 0 ] && [ "$oks" -eq 0 ]; then check 1 "the driver judges something ($*)"; fi
}

# The probes: the optional dependency in its own directory, never on a run's class path.
kotlinc -cp "$STDLIB" -d "$tmp/dep" "$here/probes/OptDep7l.kt" "$here/probes/SupDep7l.kt" > "$tmp/kotlinc-dep.log" 2>&1
check $? "kotlinc compiles OptDep7l.kt and SupDep7l.kt (the optional dependencies) into their own directory"
kotlinc -cp "$STDLIB:$tmp/dep" -d "$tmp/cls" "$here/probes/Gen7l.kt" "$here/probes/Mon7l.kt" "$here/probes/Opt7l.kt" "$here/probes/Loop7l.kt" "$here/probes/Init7l.kt" > "$tmp/kotlinc.log" 2>&1
check $? "kotlinc compiles Gen7l.kt, Mon7l.kt, Opt7l.kt, Loop7l.kt and Init7l.kt"
[ -f "$tmp/cls/gen7l/Gen7lConstants\$Companion.class" ] && [ -f "$tmp/cls/opt7l/CalcBox\$Companion.class" ] && [ ! -e "$tmp/cls/opt7l/dep" ]
check $? "the class directory holds the companions and not the optional dependency"
CP="$tmp/cls:$STDLIB"
# Round 2: a package sealed in a jar with one more class of it in a class directory, and a class with an absent superclass.
kotlinc -cp "$STDLIB" -d "$tmp/sealjar" "$here/probes/SealJar7l.kt" > "$tmp/kotlinc-sealjar.log" 2>&1 \
  && kotlinc -cp "$STDLIB" -d "$tmp/sealdir" "$here/probes/SealDir7l.kt" > "$tmp/kotlinc-sealdir.log" 2>&1 \
  && kotlinc -cp "$STDLIB:$tmp/dep:$tmp/sealjar:$tmp/sealdir" -d "$tmp/cls2" "$here/probes/Seal7l.kt" "$here/probes/Sup7l.kt" > "$tmp/kotlinc2.log" 2>&1
check $? "kotlinc compiles SealJar7l.kt, SealDir7l.kt, Seal7l.kt and Sup7l.kt"
printf 'Manifest-Version: 1.0\nSealed: true\n' > "$tmp/seal.mf"
jar --create --file "$tmp/seal.jar" --manifest "$tmp/seal.mf" -C "$tmp/sealjar" seal7l > "$tmp/jar.log" 2>&1 \
  && unzip -p "$tmp/seal.jar" META-INF/MANIFEST.MF | grep -q '^Sealed: true' && unzip -l "$tmp/seal.jar" | grep -q 'seal7l/pkg/InJar.class' \
  && [ -f "$tmp/sealdir/seal7l/pkg/InDir.class" ] && [ -f "$tmp/cls2/sup7l/Impl.class" ] && [ ! -e "$tmp/cls2/sup7l/dep" ]
check $? "the sealed jar holds seal7l.pkg.InJar, a class directory holds seal7l.pkg.InDir, and the superclass of sup7l.Impl is absent"
CP2="$tmp/cls2:$tmp/sealdir:$tmp/seal.jar:$STDLIB"
entries=()
for id in $(grep -v '^#\|^==' "$here/rows/seal7l.tsv" | cut -f2 | sort -u); do entries+=(--entry "$id"); done
achates extract --closure --compiler kotlinc --classpath "$CP2" "${entries[@]}" --out "$tmp/seal7l.ir.json" > "$tmp/extract-seal7l.log" 2>&1 \
  && grep -q ', 0 refused, compiler kotlinc' "$tmp/extract-seal7l.log"
check $? "achates extract lifts every method of seal7l's rows, none refused"
for world in gen7l mon7l opt7l; do
  entries=()
  for id in $(grep -v '^#\|^==' "$here/rows/$world.tsv" | cut -f2 | sort -u); do entries+=(--entry "$id"); done
  achates extract --closure --compiler kotlinc --classpath "$CP" "${entries[@]}" --out "$tmp/$world.ir.json" > "$tmp/extract-$world.log" 2>&1 \
    && grep -q ', 0 refused, compiler kotlinc' "$tmp/extract-$world.log"
  check $? "achates extract lifts every method of $world's rows, none refused"
done
python3 - "$tmp/gen7l.ir.json" <<'EOF'
import json, sys
names = sorted(c["name"] for c in json.load(open(sys.argv[1]))["classes"])
want = ["gen7l.Gen7l" + s for s in ("Data", "Empty", "Obj", "Pair", "Point", "Shape")]
sys.exit(0 if names == want else 1)
EOF
check $? "the document's classes, and so the shape's layouts, are Data, Empty, Obj, Pair, Point and Shape: the constants class is none"
javac -nowarn -cp "$lib/*" -d "$tmp/tools" "$here/tools/Fam7l.java" "$here/tools/Pool7l.java" "$here/tools/Odd7l.java" > "$tmp/javac.log" 2>&1
check $? "javac compiles tools/Fam7l.java, tools/Pool7l.java and tools/Odd7l.java against the install"

drive rows gen7l "" "$CP" "$tmp/gen7l.ir.json" "$here/rows/gen7l.tsv"
drive many gen7l "" "$CP" "$tmp/gen7l.ir.json" "$here/rows/gen7l.tsv"
drive hook gen7l gen7l.Gen7lData "$CP" "$tmp/gen7l.ir.json" 'gen7l.Gen7l#dataCopy(Lgen7l/Gen7lData;I)Lgen7l/Gen7lData;' 4 '{"x":1,"y":20}'
drive fresh gen7l "" "$CP" "$tmp/gen7l.ir.json" "$here/rows/gen7l.tsv"
drive rows mon7l "" "$CP" "$tmp/mon7l.ir.json" "$here/rows/mon7l.tsv"
drive fresh mon7l "" "$CP" "$tmp/mon7l.ir.json" "$here/rows/mon7l.tsv"
drive rows opt7l "" "$CP" "$tmp/opt7l.ir.json" "$here/rows/opt7l.tsv"
drive fresh opt7l "" "$CP" "$tmp/opt7l.ir.json" "$here/rows/opt7l.tsv"
drive rows loop7l "" "$CP" - "$here/rows/loop7l.tsv"
drive shared init7l "" "$CP" - "$here/rows/init7l.tsv"
drive d13
drive rows seal7l "" "$CP2" "$tmp/seal7l.ir.json" "$here/rows/seal7l.tsv"
drive fresh seal7l "" "$CP2" "$tmp/seal7l.ir.json" "$here/rows/seal7l.tsv"
drive rows sup7l "" "$CP2" - "$here/rows/sup7l.tsv"
drive fresh sup7l "" "$CP2" - "$here/rows/sup7l.tsv"
java -XX:ActiveProcessorCount=1 -cp "$TOOL" achates.jvmrun.Pool7l "$STDLIB" "$tmp/cls" "$tmp/cls2" "$(one jvmrun)" "$(one asm)" > "$tmp/pool.txt" 2>&1
check $? "tools/Pool7l.java: $(tail -1 "$tmp/pool.txt" | cut -c6-260)"
mkdir -p "$tmp/odd"
java -XX:ActiveProcessorCount=1 -cp "$TOOL" achates.jvmrun.Odd7l "$tmp/odd" > "$tmp/odd.txt" 2>&1
status=$?
grep '^FAIL ' "$tmp/odd.txt" | sed '$d' | cut -c1-420 | sed 's/^/     /'
check "$status" "tools/Odd7l.java: $(tail -1 "$tmp/odd.txt" | cut -c6-330)"

if [ "$fails" -eq 0 ]; then echo "M12-T7l review: all $count checks ok"; else echo "M12-T7l review: $fails of $count checks FAILED"; fi
[ "$fails" -eq 0 ]

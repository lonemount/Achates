#!/usr/bin/env bash
# The probes of docs/notes/m6-t2a-r1.md (the architect's redesign of M6-T2a after step 0's round 1). From the repository root:
#   docs/notes/m6-t2a-r1/probe.sh > docs/notes/m6-t2a-r1/probe.txt
# Scratch goes to build/m6-t2a-r1-probe/ (removed first). Needs java and javac (the pinned JDK 21) and the CLI's install
# (frontend/cli/build/install/achates/lib: the pinned kotlinc, kotlin-stdlib and ASM). No store, no tier, no bin/achates.
set -eu
root="$(pwd)"
here="$root/docs/notes/m6-t2a-r1"
lib="$root/frontend/cli/build/install/achates/lib"
out="$root/build/m6-t2a-r1-probe"
std="$lib/kotlin-stdlib-2.4.20.jar"
asm="$lib/asm-9.10.1.jar"
kc="$lib/kotlin-compiler-embeddable-2.4.20.jar:$std:$lib/kotlin-script-runtime-2.4.20.jar:$lib/kotlin-reflect-1.6.10.jar:$lib/kotlinx-coroutines-core-jvm-1.8.0.jar:$lib/annotations-13.0.jar:$lib/kotlin-daemon-embeddable-2.4.20.jar"
flags=(-jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture -cp "$std")   # docs/fixture-format.md section 5
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC)
[ -d "$out" ] && find "$out" -mindepth 1 -delete
mkdir -p "$out"
kotlinc() { java "${jvm[@]}" -cp "$kc" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler "${flags[@]}" "$@"; }

echo "== 0. the pin"
echo "kotlin-stdlib $(sha256sum "$std" | cut -c1-64) ($(basename "$std")); $(unzip -l "$std" | grep -c '\.class$') class entries, of which under META-INF/versions: $(unzip -l "$std" | grep 'META-INF/versions/.*\.class$' | awk '{print $4}' | tr '\n' ' ')"
echo "manifest: $(unzip -p "$std" META-INF/MANIFEST.MF | tr -d '\r' | grep -E '^(Implementation-Version|Multi-Release|Sealed):' | tr '\n' ' ')"

echo "== 1. the construct list: the platform calls of each function, grouped by the set of calls"
echo "-- 1a. the reviewer's set (tests/fixtures/review/M6-T2a/expected/probes.txt, its shapes)"
java "${jvm[@]}" -cp "$asm" "$here/Calls.java" shapes "$root/tests/fixtures/review/M6-T2a/expected/probes.txt"
echo "-- 1b. Loops.kt (ranges and loops the set does not hold), compiled with the pinned kotlinc and the fixture flags"
kotlinc -d "$out/loops" "$here/Loops.kt" 2>&1
java "${jvm[@]}" -cp "$asm" "$here/Calls.java" classes "$out/loops"

echo "== 2. F1's class: a name a model trusts, supplied by the unit before the jar"
echo "-- 2a. L29: a unit class kotlin.KotlinNullPointerException (not a Throwable); Intrinsics.checkNotNullParameter on a non-null array"
javac -nowarn -cp "$std" -d "$out/l29" "$here/src/kotlin/KotlinNullPointerException.java" "$here/src/L29Main.java"
echo "unit before the jar: $(java "${jvm[@]}" -cp "$out/l29:$std" L29Main 2>&1 | head -1)"
echo "jar before the unit: $(java "${jvm[@]}" -cp "$std:$out/l29" L29Main 2>&1 | head -1)"
echo "-- 2b. a K row's own class: a unit class kotlin.UInt\$Companion; add(1u, 2u), whose only platform call is UInt.constructor-impl(I)I"
kotlinc -d "$out/add" "$here/Add.kt" 2>&1
javac -nowarn -cp "$std:$out/add" -d "$out/add" "$here/src/kotlin/UInt\$Companion.java" "$here/src/AddMain.java"
echo "add's calls: $(javap -c -p "$out/add/probe/AddKt.class" | grep -o 'Method [^ ]*' | sort -u | tr '\n' ' ')"
echo "unit before the jar:"; java "${jvm[@]}" -cp "$out/add:$std" AddMain 2>&1 | sed 's/^/  /'
echo "jar before the unit:"; java "${jvm[@]}" -cp "$std:$out/add" AddMain 2>&1 | sed 's/^/  /'

echo "== 3. the pinned jar: its packages, and the classes its class files name outside it"
java "${jvm[@]}" -cp "$asm" "$here/Refs.java" "$std"
echo "-- 3b. the static initializers of the classes the models rely on (the K rows' classes and companions, L29's, KS4's)"
for c in kotlin.UInt 'kotlin.UInt$Companion' kotlin.ULong 'kotlin.ULong$Companion' kotlin.UByte 'kotlin.UByte$Companion' kotlin.UShort \
         'kotlin.UShort$Companion' kotlin.UnsignedKt kotlin.jvm.internal.Intrinsics kotlin.NoWhenBranchMatchedException; do
  body="$(javap -cp "$std" -c -p "$c" | awk '/static \{\};/{f=1} f&&/^$/{f=0} f' | grep -oE '(invoke[a-z]+|ldc[_w2]*|new|getstatic|putstatic) +#[0-9]+ +// [A-Za-z]+ [^ ]+' | sed -E 's/ +#[0-9]+ +\/\/ [A-Za-z]+ / /' | tr '\n' ';')"
  echo "$c <clinit>: ${body:-none}"
done
echo "-- 3c. every method of kotlin/UnsignedKt, by descriptor (one owner each: task 2)"
javap -cp "$std" -p -s kotlin.UnsignedKt | awk '/descriptor:/{sub(/^ +/, "", m); print "  " m "  " $2; next} /\(/{m=$0}'
echo "-- 3d. the jar's packages that two common dependencies also hold (the install's own copies)"
pk() { unzip -Z1 "$1" | grep '\.class$' | grep -v '^META-INF/' | sed 's|/[^/]*$||' | sort -u; }
pk "$std" > "$out/std.pk"
for j in kotlin-reflect-1.6.10.jar kotlinx-coroutines-core-jvm-1.8.0.jar; do
  pk "$lib/$j" > "$out/$j.pk"
  echo "$j: $(wc -l < "$out/$j.pk") packages, shared with the pinned stdlib: $(comm -12 "$out/std.pk" "$out/$j.pk" | tr '\n' ' ')"
done

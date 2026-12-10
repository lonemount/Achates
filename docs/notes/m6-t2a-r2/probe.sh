#!/usr/bin/env bash
# The probes of docs/notes/m6-t2a-r2.md (the architect's second redesign of M6-T2a, after step 0's round 2). From the repository root:
#   docs/notes/m6-t2a-r2/probe.sh > docs/notes/m6-t2a-r2/probe.txt
# Scratch goes to build/m6-t2a-r2-probe/ (emptied first). Needs java and javac (the pinned JDK 21, with keytool and jarsigner), python3,
# and the CLI's install (frontend/cli/build/install/achates/lib: the pinned kotlinc, kotlin-stdlib, ASM and the lifter's jar, whose
# class-path index, achates.lift.ClassPath, is asked as a record of today). The census of real jars reads /cache/gradle (the Gradle
# distribution's lib and the dependency cache) when it is there. No store, no tier, no bin/achates.
set -eu
root="$(pwd)"
here="$root/docs/notes/m6-t2a-r2"
lib="$root/frontend/cli/build/install/achates/lib"
out="$root/build/m6-t2a-r2-probe"
std="$lib/kotlin-stdlib-2.4.20.jar"
asm="$lib/asm-9.10.1.jar"
kc="$lib/kotlin-compiler-embeddable-2.4.20.jar:$std:$lib/kotlin-script-runtime-2.4.20.jar:$lib/kotlin-reflect-1.6.10.jar:$lib/kotlinx-coroutines-core-jvm-1.8.0.jar:$lib/annotations-13.0.jar:$lib/kotlin-daemon-embeddable-2.4.20.jar"
flags=(-jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture -cp "$std")   # docs/fixture-format.md section 5
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC)
[ -d "$out" ] && find "$out" -mindepth 1 -delete
mkdir -p "$out/forms" "$out/cls" "$out/who" "$out/ranges"

echo "== 0. the pin"
echo "java $(java -version 2>&1 | head -1)"
echo "kotlin-stdlib $(sha256sum "$std" | cut -c1-64) ($(basename "$std"))"

echo "== 1. the forms of a class-path element, planted: the pinned JVM's two loaders and today's index (Forms.java, Who.java)"
javac -nowarn -d "$out/who" "$here/Who.java"
javac -nowarn -cp "$lib/*" -d "$out/cls" "$here/Forms.java"
java "${jvm[@]}" -cp "$out/cls:$lib/*" Forms "$out/forms" "$std" "$out/who"

echo "== 2. the forms in real jars (Census.java): the CLI's install, the Gradle distribution's lib, the Gradle dependency cache"
roots=("install=$lib")
[ -d /cache/gradle/wrapper/dists ] && roots+=("gradle-lib=/cache/gradle/wrapper/dists")
[ -d /cache/gradle/caches ] && roots+=("gradle-cache=/cache/gradle/caches")
java "${jvm[@]}" -cp "$asm" "$here/Census.java" "$std" "${roots[@]}"

echo "== 3. KU1's boundary: Ranges.kt (from ranges.py) with the pinned kotlinc and the fixture flags, read by Calls2.java"
if sed 's|^// not Kotlin ([^)]*): ||' "$here/Ranges.kt" | diff -q - <(python3 "$here/ranges.py") > /dev/null; then echo "Ranges.kt is ranges.py's output, with the refused forms commented"; else echo "Ranges.kt differs from ranges.py's output"; fi
echo "Ranges.kt: $(grep -c '^fun ' "$here/Ranges.kt") functions compiled, $(grep -c '^// not Kotlin' "$here/Ranges.kt") forms the pinned kotlinc refuses (kept as comments)"
java "${jvm[@]}" -cp "$kc" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler "${flags[@]}" -d "$out/ranges" "$here/Ranges.kt" 2>&1
java "${jvm[@]}" -cp "$asm" "$here/Calls2.java" "$out/ranges"
echo "-- 3b. the set's kt/Unsigned2a.kt (round 1's 243 shapes): the functions with a reference outside the unit that is no invokestatic"
java "${jvm[@]}" -cp "$kc" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler "${flags[@]}" -d "$out/unsigned2a" "$root/tests/fixtures/review/M6-T2a/kt/Unsigned2a.kt" 2>&1
java "${jvm[@]}" -cp "$asm" "$here/Calls2.java" "$out/unsigned2a" | grep '^fn ' | python3 -c '
import sys
for l in sys.stdin:
    name, refs = l[3:].rstrip("\n").split(": ", 1)
    other = [r for r in refs.split(", ") if refs != "none" and not r.startswith("invokestatic ")]
    if other: print("not invokestatic", name + ":", "; ".join(other))
'

echo "== 4. the readers: achates scan's units against the index (Readers.java; bin/achates scan --all, extract and check)"
mkdir -p "$out/readers/src/p" "$out/readers/base" "$out/readers/cache"
printf 'package p;\npublic class Base { public int x; }\n' > "$out/readers/src/p/Base.java"
printf 'package p;\npublic final class Use { public static int get(Base b) { return b.x; } }\n' > "$out/readers/src/p/Use.java"
javac -d "$out/readers/base" "$out/readers/src/p/Base.java" "$out/readers/src/p/Use.java"
java "${jvm[@]}" -cp "$asm" "$here/Readers.java" "$out/readers/base" "$out/readers" > "$out/readers/plants.txt"
grep '^plant ' "$out/readers/plants.txt"
grep '^element ' "$out/readers/plants.txt" | while read -r _ id element; do
  ACHATES_NO_REBUILD=1 ACHATES_CACHE="$out/readers/cache" "$root/bin/achates" scan --compiler javac --classpath "$element" --all --json "$out/readers/$id.scan.json" > /dev/null 2>&1 || true
  ACHATES_NO_REBUILD=1 ACHATES_CACHE="$out/readers/cache" "$root/bin/achates" extract --compiler javac --classpath "$element" --entry 'p.Use#get(Lp/Base;)I' --out "$out/readers/$id.ir.json" > /dev/null 2>&1 || true
  ACHATES_NO_REBUILD=1 ACHATES_CACHE="$out/readers/cache" "$root/bin/achates" check "$out/readers/$id.ir.json" --out "$out/readers/$id.manifest.json" > /dev/null 2>&1 || true
  python3 - "$out/readers/$id.scan.json" "$out/readers/$id.ir.json" "$out/readers/$id.manifest.json" "$id" <<'PY'
import json, sys
s, x, m, i = sys.argv[1:]
scan = json.load(open(s))
row = [r for r in scan["methods"] if r["id"] == "p.Use#get(Lp/Base;)I"]
leaf = [o["leaf_classes"] for o in scan["closed_world"]["outside"] if o["id"] == "p.Use#get(Lp/Base;)I"]
doc = json.load(open(x))
man = json.load(open(m))["methods"][0]
print("reader %s: scan: p.Use#get %s, closed_world leaf classes %s, %d failures; extract: classes %s; check: %s %s" % (
    i, row[0]["verdict"] if row else "absent", leaf[0] if leaf else [], len(scan["failures"]),
    [c["name"] for c in doc["classes"]], man["status"], [r["code"] + ":" + r.get("detail", "") for r in man.get("reasons", [])]))
PY
done

#!/bin/bash
# Reproduces docs/notes/ir-spec-check-m3.md. Needs `./gradlew :frontend:lift:classes :frontend:ir:classes` first (the scratch
# classes are in package achates.lift and use the package-private Code, Names, Refusal and MethodIds of frontend/lift), the ASM jars
# of the Gradle cache, and JDK 21. Usage:
#   docs/notes/ir-spec-check-m3/run.sh build                      # compile into $OUT (default /tmp/ir-spec-check-m3)
#   docs/notes/ir-spec-check-m3/run.sh run <Class> [args...]
#     SpecCheck3 <spec> [<kotlin lib dir>]        the m3 examples of section 11: same bytes, valid, equal to the JVM (EXTRA_CP=<kotlin-stdlib jar> for m3-kotlin)
#     SpecCheck <spec> m1|m2                      the examples of M1 and M2 through the M3 lifter (regression)
#     PatchCheck <spec> 10.|10a.|10b. [-v]        every patch of a rule section reports the rule it names
#     RunArr <seed0> <programs> <methods> [limit] random array programs: lift, validate, compare with the JVM (COMPILER=ecj, ECJ_JAR=<jar>)
#     DeepArr [lo hi]                             expressions as deep as 3.4 allows, in the places where M3 builds a node
#     WorstArr                                    the deepest valid documents of M3 (3.5)
#     AsmArr                                      the hand-assembled null across a branch (L15)
#     Gen <seed> <programs> <methods>             M2's random programs with control flow (regression)
#     ValidatorCases <spec>, PatchCheck, ValidatorFuzz <spec> <n>      the validator written from the text, its cases and its fuzz
#     InterpCases <spec>, HarnessCases [limit]    the interpreter of section 4 and its harness against the JVM
#     Show <source.java> p.A | Show kotlin <source.kt> <kotlin lib dir>   print the document the kit writes; Dbg <source> <class> <method>: the analysis
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/../../.." && pwd)"
OUT="${OUT:-/tmp/ir-spec-check-m3}"
EX="${EX:-$HERE/examples}"
ASM="$(ls "${GRADLE_CACHE:-/cache/gradle}"/caches/modules-2/files-2.1/org.ow2.asm/*/9.10.1/*/*.jar | grep -v sources | tr '\n' ':')"
ECJ="${ECJ_JAR:-$(ls "${GRADLE_CACHE:-/cache/gradle}"/caches/modules-2/files-2.1/org.eclipse.jdt/ecj/*/*/ecj-*.jar 2>/dev/null | grep -v sources | head -1 || true)}"   # ECJ_JAR=<ecj-3.46.100.jar> for COMPILER=ecj
CP="${ASM}${ECJ:+$ECJ:}$ROOT/frontend/lift/build/classes/java/main:$ROOT/frontend/ir/build/classes/java/main"
case "$1" in
  build) mkdir -p "$OUT" && javac -d "$OUT" -cp "$CP" "$HERE"/src/achates/lift/*.java ;;
  run) shift; exec java -Xss16m -Dach.ex="$EX" -cp "$OUT:$CP${EXTRA_CP:+:$EXTRA_CP}" "achates.lift.$1" "${@:2}" ;;   # EXTRA_CP: kotlin-stdlib for m3-kotlin
  *) echo "usage: run.sh build | run <Class> [args]" >&2; exit 2 ;;
esac

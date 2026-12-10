#!/bin/bash
# Reproduces docs/notes/ir-spec-check-m2.md. Needs `./gradlew :frontend:lift:classes :frontend:ir:classes` first (the scratch
# classes are in package achates.lift and use the package-private Code, TypeAnalysis, Names, Refusal and MethodIds of
# frontend/lift), the ASM jars of the Gradle cache, and JDK 21. Usage:
#   docs/notes/ir-spec-check-m2/run.sh build                      # compile into $OUT (default /tmp/ir-spec-check-m2)
#   docs/notes/ir-spec-check-m2/run.sh run <Class> [args...]      # SpecCheck <spec> m1|m2, PatchCheck <spec> 10.|10a.,
#                                                                 # Gen <seed> <programs> <methods>, AsmCases, DeepCases,
#                                                                 # ExampleGen <name...> (reads $EX/<name>.java), Worst
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/../../.." && pwd)"
OUT="${OUT:-/tmp/ir-spec-check-m2}"
EX="${EX:-$HERE/examples}"
ASM="$(ls "${GRADLE_CACHE:-/cache/gradle}"/caches/modules-2/files-2.1/org.ow2.asm/*/9.10.1/*/*.jar | grep -v sources | tr '\n' ':')"
CP="${ASM}$ROOT/frontend/lift/build/classes/java/main:$ROOT/frontend/ir/build/classes/java/main"
case "$1" in
  build) mkdir -p "$OUT" && javac -d "$OUT" -cp "$CP" "$HERE"/src/achates/lift/*.java ;;
  run) shift; exec java -Xss16m -Dach.ex="$EX" -cp "$OUT:$CP" "achates.lift.$1" "${@:2}" ;;
  *) echo "usage: run.sh build | run <Class> [args]" >&2; exit 2 ;;
esac

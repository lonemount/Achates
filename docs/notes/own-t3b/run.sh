#!/bin/bash
# SCRATCH, M3-T3b: the checker of frontend/own against the prototype of docs/notes/ownership-v1 (CmpProd.java). It extends the kit of
# docs/notes/ir-spec-check-m3 (package achates.lift) and the prototype, so those sources are compiled with it. Needs
#   ./gradlew :frontend:lift:classes :frontend:ir:classes :frontend:own:classes
# first (the kit uses package-private classes of frontend/lift), the ASM jars and ECJ of a Gradle cache, JDK 21. Usage:
#   docs/notes/own-t3b/run.sh build                                          (into $OUT, default <repo>/build/own-t3b)
#   docs/notes/own-t3b/run.sh run files javac <outDir> <File.java>...        compare on the files, write the pin lines of the production checker
#   docs/notes/own-t3b/run.sh run random <seed0> <programs> <methods>        GenOwn programs (COMPILER=ecj), OWN_MUT=noallockill for the text's reading
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/../../.." && pwd)"
OUT="${OUT:-$ROOT/build/own-t3b}"
CACHE="${GRADLE_CACHE:-/cache/gradle}"
ASM="$(ls "$CACHE"/caches/modules-2/files-2.1/org.ow2.asm/*/9.10.1/*/*.jar | grep -v sources | tr '\n' ':')"
ECJ="${ECJ_JAR:-$(ls "$CACHE"/caches/modules-2/files-2.1/org.eclipse.jdt/ecj/*/*/ecj-*.jar 2>/dev/null | grep -v sources | head -1 || true)}"
JACKSON="$(ls "$CACHE"/caches/modules-2/files-2.1/com.fasterxml.jackson.core/jackson-core/*/*/jackson-core-*.jar | grep -v sources | head -1)"
CP="${ASM}${ECJ:+$ECJ:}$JACKSON:$ROOT/frontend/lift/build/classes/java/main:$ROOT/frontend/ir/build/classes/java/main:$ROOT/frontend/own/build/classes/java/main:$ROOT/frontend/own/build/resources/main"
case "$1" in
  build) mkdir -p "$OUT" && javac -nowarn -cp "$CP" -d "$OUT" "$ROOT"/docs/notes/ir-spec-check-m3/src/achates/lift/*.java "$ROOT"/docs/notes/ownership-v1/src/achates/lift/*.java "$HERE"/src/achates/lift/CmpProd.java ;;
  run) shift; exec java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -Xss64m -cp "$OUT:$CP" achates.lift.CmpProd "$@" ;;
  *) echo "usage: run.sh build | run files|random ..." >&2; exit 2 ;;
esac

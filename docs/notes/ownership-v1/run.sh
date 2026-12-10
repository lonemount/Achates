#!/bin/bash
# SCRATCH, M3-T3a: the prototype of docs/ownership.md (checker, value model, generator, driver). It extends the kit of docs/notes/ir-spec-check-m3
# (package achates.lift, uses its lifter, validator and JSON model), so build that first: `OUT=<dir> docs/notes/ir-spec-check-m3/run.sh build`
# (needs ./gradlew :frontend:lift:classes :frontend:ir:classes first). Usage, with KIT=<that dir> and OUT=<a new dir for this one>:
#   docs/notes/ownership-v1/run.sh build
#   docs/notes/ownership-v1/run.sh run RunOwn <seed0> <programs> <methods> [inputs]    random programs, the JVM against the value model (COMPILER=ecj, OWN_MUT=<fault>, GEN_MIN, GEN_RANGE)
#   docs/notes/ownership-v1/run.sh run OwnCases                                        the examples of section 11 of docs/ownership.md and the callee cases
#   docs/notes/ownership-v1/run.sh run OwnManifest                                     the manifest of section 8 for seven methods
# COMPILER=ecj needs ECJ_JAR=<ecj-3.46.100.jar> when the Gradle cache does not hold it (the gate's install has one under $ACHATES_CACHE/gate/install/*/lib)
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/../../.." && pwd)"
KIT="${KIT:?KIT: the output directory of docs/notes/ir-spec-check-m3/run.sh build}"
OUT="${OUT:?OUT: a directory for this build}"
ASM="$(ls "${GRADLE_CACHE:-/cache/gradle}"/caches/modules-2/files-2.1/org.ow2.asm/*/9.10.1/*/*.jar | grep -v sources | tr '\n' ':')"
ECJ="${ECJ_JAR:-$(ls "${GRADLE_CACHE:-/cache/gradle}"/caches/modules-2/files-2.1/org.eclipse.jdt/ecj/*/*/ecj-*.jar 2>/dev/null | grep -v sources | head -1 || true)}"   # COMPILER=ecj
CP="${ASM}${ECJ:+$ECJ:}$ROOT/frontend/lift/build/classes/java/main:$ROOT/frontend/ir/build/classes/java/main:$KIT"
case "$1" in
  build) mkdir -p "$OUT" && javac -d "$OUT" -cp "$CP" "$HERE"/src/achates/lift/*.java ;;
  run) shift; exec java -Xss16m -cp "$OUT:$CP" "achates.lift.$1" "${@:2}" ;;
  *) echo "usage: run.sh build | run <Class> [args]" >&2; exit 2 ;;
esac

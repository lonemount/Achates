#!/bin/bash
# M3-T1b: frontend/ir's IrValidator against the validator that M3-T1a's kit wrote from the text alone (docs/notes/ir-spec-check-m3),
# on the kit's 356 cases (each with the rule set its author expected) and on random mutants of its valid documents.
# Needs `./gradlew :frontend:ir:classes` first and JDK 21. Usage: docs/notes/ir-m3-validator/run.sh [mutants [seed]]   (default 30000 mutants, seed 7)
# The kit's ValidatorCases.check must record each case it sees: two lines are added to a copy in $OUT (the kit itself is not changed).
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/../../.." && pwd)"
KIT="$ROOT/docs/notes/ir-spec-check-m3/src/achates/lift"
OUT="${OUT:-/tmp/ir-m3-validator}"
IRC="$ROOT/frontend/ir/build/classes/java/main"
JACKSON="$(ls "${GRADLE_CACHE:-/cache/gradle}"/caches/modules-2/files-2.1/com.fasterxml.jackson.core/jackson-core/*/*/jackson-core-*.jar | grep -v sources | head -1)"
mkdir -p "$OUT/src/achates/lift" "$OUT/classes"
for f in Json Validator ValidatorCases MoreCases PatchCheck ValidatorFuzz; do cp "$KIT/$f.java" "$OUT/src/achates/lift/"; done
cp "$HERE/Diff.java" "$OUT/src/achates/lift/"
sed -i -e 's|^final class ValidatorCases {|final class ValidatorCases {\n    static final java.util.List<String[]> SEEN = new java.util.ArrayList<>();|' \
    -e 's|^        List<String> errs = Validator.validate(d);|        SEEN.add(new String[] {name, want, json});\n        List<String> errs = Validator.validate(d);|' "$OUT/src/achates/lift/ValidatorCases.java"
javac -d "$OUT/classes" -cp "$IRC:$JACKSON" "$OUT"/src/achates/lift/*.java
java -Xss16m -Dseed="${2:-7}" -Dsamples=${SAMPLES:-0} -Dfilter=${FILTER:-} -cp "$OUT/classes:$IRC:$JACKSON" achates.lift.Diff "$ROOT/docs/ir-spec.md" "${1:-30000}" | grep -v '^nesting below'

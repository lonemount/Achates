#!/usr/bin/env bash
# Decision "M6-T2a-wording": the pinned jar's throwable classes and their constructors of L35's two descriptors, the bytecode of
# the reach's twenty roots, and M6-T2d's listing's reach lines. Run from the repository root after `make bootstrap` (the install).
# Writes nothing outside build/m6-t2a-wording.
set -euo pipefail
J=frontend/cli/build/install/achates/lib/kotlin-stdlib-2.4.20.jar
O=build/m6-t2a-wording; mkdir -p "$O"
sha256sum "$J"
javac -d "$O" docs/notes/m6-t2a-wording/Throwables.java
java -cp "$O" Throwables "$J"
javap -c -p -cp "$J" kotlin.jvm.internal.Intrinsics | awk '/public static void checkNotNull(Parameter|ExpressionValue)?\(java.lang.Object(, java.lang.String)?\);/{p=1} p{print} p&&/^$/{p=0}'
for c in kotlin.NoWhenBranchMatchedException kotlin.KotlinNothingValueException kotlin.UninitializedPropertyAccessException \
         kotlin.KotlinNullPointerException kotlin.io.ReadAfterEOFException; do
  javap -c -p -cp "$J" "$c" | grep -A6 'public .*(\(java.lang.String\)\?);' | grep -v '^--'
done
git show 7069ebb6:docs/jdk-model-closure.txt | grep -E '^reach (root|counts) '

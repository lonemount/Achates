#!/usr/bin/env bash
set -euo pipefail
task_repo=$(pwd -P)
task_record=$task_repo/docs/notes/c1-s5-f1-data/continuation2
task_base=$(git merge-base main HEAD)
task_scratch=$(mktemp -d /var/tmp/c1-s5-f1-k.XXXXXXXX)
printf '%s\n' "$task_scratch" > "$task_record/b-scratch"
printf '%s\n' "$task_base" > "$task_record/b-base"
git rev-parse HEAD > "$task_record/b-head"
mkdir "$task_scratch/classes" "$task_scratch/empty"
cp -a /cache/achates/gate/install/10bb46052c145af7c6eb12ff776accc8cd142fa6601e7de065a09cb8f8a2af60 "$task_scratch/A"
cp -a frontend/cli/build/install/achates "$task_scratch/B"
cp mutation/nests.txt mutation/brackets.tsv "$task_scratch/"
git show "$task_base:frontend/cli/build.gradle.kts" > "$task_scratch/A-build.gradle.kts"
cp frontend/cli/build.gradle.kts "$task_scratch/B-build.gradle.kts"
{ git diff --name-only "$task_base" --; git ls-files --others --exclude-standard; } | LC_ALL=C sort -u > "$task_scratch/changed-paths"
sha256sum "$task_scratch"/{A,B}/lib/*.jar > "$task_record/b-install-digests"
task_capture() {
    task_status=$?
    printf '%s\n' "$task_status" > "$task_record/b-exit"
    for task_file in "$task_scratch/"*.stdout "$task_scratch/"*.stderr "$task_scratch/"*.kinds "$task_scratch/"*.argv "$task_scratch/"*-build.gradle.kts "$task_scratch/changed-paths"; do
        [ ! -f "$task_file" ] || cp "$task_file" "$task_record/b-$(basename "$task_file")"
    done
    for task_file in "$task_scratch/traces/"*.tsv; do
        [ ! -f "$task_file" ] || gzip -nc "$task_file" > "$task_record/b-$(basename "$task_file").gz"
    done
    exit "$task_status"
}
trap task_capture EXIT
"$JAVA_HOME/bin/javac" --release 21 --enable-preview --class-path "$task_scratch/empty" --source-path "$task_scratch/empty" -d "$task_scratch/classes" \
    mutation/{RunCatalog,ClassFiles,References,ControlCheck,KeyCode,ChangedPaths,ShapeCode,KeepCode,StoreWalk,NativeDomain,NativeTrace,TraceRecord,TraceKinds}.java \
    "$task_repo/docs/notes/c1-s5-f1-data/KChecks.java" > "$task_record/b-compile.log" 2>&1
env -i PATH=/usr/local/bin:/usr/bin:/bin LANG=C.UTF-8 "$JAVA_HOME/bin/java" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData \
    --class-path "$task_scratch/classes" KChecks "$task_repo" "$task_scratch"

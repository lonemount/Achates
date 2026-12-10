#!/usr/bin/env bash
# Item 17: an overlay pass immediately followed by its acceptance line, one snapshot digest each.
set -euo pipefail
task_rerun=()
if [ "${1-}" = --rerun ]; then task_rerun=(--rerun); shift; fi
[ "$#" -ge 4 ] && [ "$2" = -- ] || { printf 'STOP: overlay pass takes a new empty scratch directory, --, and an acceptance word list\n' >&2; exit 2; }
task_repo=$(pwd -P)
task_scratch=$(realpath -e "$1")
shift 2
case "$task_scratch" in /var/tmp/*) ;; *) printf 'STOP: overlay pass scratch must be beneath /var/tmp\n' >&2; exit 2;; esac
[ -z "$(find "$task_scratch" -mindepth 1 -maxdepth 1 -print -quit)" ] || { printf 'STOP: overlay pass scratch is not empty\n' >&2; exit 2; }
task_store=$(realpath -e "${ACHATES_CACHE:?overlay pass needs the session store}")
case "$task_scratch/" in "$task_repo/"*|"$task_store/"*) printf 'STOP: overlay pass scratch overlaps checkout or store\n' >&2; exit 2;; esac
task_jdk=${JAVA_HOME:?}
task_pin=$(cat lean/lean-toolchain)
task_toolchain=${ELAN_HOME:-$HOME/.elan}/toolchains/${task_pin//\//--}
task_toolchain=${task_toolchain//:/---}
task_toolchain=$(realpath -e "$task_toolchain")
task_install=$task_repo/frontend/cli/build/install/achates
task_head=$(git rev-parse HEAD)
task_record=$task_repo/build/mutation-records/M5-mutdeep-f2/pass-$(basename "$task_scratch")
mkdir -p "$task_record"
mkdir "$task_scratch/classes" "$task_scratch/empty"
"$task_jdk/bin/javac" --release 21 --enable-preview --class-path "$task_scratch/empty" --source-path "$task_scratch/empty" -d "$task_scratch/classes" \
    "$task_repo"/mutation/{CodeCacheReading,KPass,MutationAcceptance,KSteps,K5,KPlants,KRows,KReads,KStores,K0,K0Cases,KLines,RunCatalog,GateListing,FixtureSelection,CliModel,StoreWalk,NativeDomain,NativeTrace,TraceRecord,TraceKinds}.java
"$task_jdk/bin/javac" --release 21 --class-path "$task_install/lib/*" --source-path "$task_scratch/empty" -d "$task_scratch/classes" "$task_repo/mutation/KeyPrecheck.java"
task_record_exit() {
    task_exit=$?
    printf '%s\n' "$task_exit" > "$task_record/exit"
    for task_name in stdout stderr; do [ ! -f "$task_scratch/pass.$task_name" ] || cp "$task_scratch/pass.$task_name" "$task_record/$task_name"; done
    [ ! -d "$task_scratch/record" ] || cp -a "$task_scratch/record/." "$task_record/"
    for task_owner in "$task_scratch/"pass-* "$task_scratch/"seed-* "$task_scratch/listing" "$task_scratch/precheck"; do
        [ -d "$task_owner" ] || continue
        task_out=$task_record/$(basename "$task_owner")
        mkdir -p "$task_out"
        for task_name in stdout stderr stdout.reading stderr.reading fill; do [ ! -f "$task_owner/$task_name" ] || cp "$task_owner/$task_name" "$task_out/"; done
    done
}
trap task_record_exit EXIT
"$task_jdk/bin/java" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$task_scratch/classes" KPass \
    "$task_repo" "$task_head" "$task_head" "$task_install" "$task_install" "$task_scratch" "$task_scratch/classes" "$task_toolchain" "$task_store" "${task_rerun[@]}" -- "$@" \
    > "$task_scratch/pass.stdout" 2> "$task_scratch/pass.stderr"
cp "$task_scratch/pass.stdout" "$task_record/stdout"
cp "$task_scratch/pass.stderr" "$task_record/stderr"
cat "$task_record/stdout"
cat "$task_record/stderr" >&2

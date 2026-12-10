#!/usr/bin/env bash
# K(d), form (1); every invocation owns its scratch and its retained record.
set -euo pipefail
[ "$#" -eq 2 ] || { [ "$#" -eq 3 ] && [ "$3" = --rerun ]; } || { printf 'STOP: key check takes merge base, a new empty scratch directory and optional --rerun\n' >&2; exit 2; }
task_repo=$(pwd -P)
task_base=$(git rev-parse --verify "$1^{commit}")
task_head=$(git rev-parse HEAD)
[ "$task_base" = "$(git merge-base main HEAD)" ] || { printf 'STOP: key check base is not merge-base main HEAD\n' >&2; exit 2; }
task_scratch=$(realpath -e "$2")
case "$task_scratch" in /var/tmp/*) ;; *) printf 'STOP: key check scratch must be beneath /var/tmp\n' >&2; exit 2;; esac
[ -z "$(find "$task_scratch" -mindepth 1 -maxdepth 1 -print -quit)" ] || { printf 'STOP: key check scratch is not empty\n' >&2; exit 2; }
task_store=$(realpath -m "${ACHATES_CACHE:?key check needs the session store}")
case "$task_scratch/" in "$task_repo/"*|"$task_store/"*) printf 'STOP: scratch inside checkout or session store\n' >&2; exit 2;; esac
case "$task_store/" in "$task_scratch/"*) printf 'STOP: session store inside scratch\n' >&2; exit 2;; esac
[ -z "$(git status --porcelain -- frontend/cli/src)" ] || { printf 'STOP: CLI sources must be clean before making the two installs\n' >&2; exit 2; }
task_jdk=${JAVA_HOME:?}
task_pin=$(cat lean/lean-toolchain)
task_toolchain=${ELAN_HOME:-$HOME/.elan}/toolchains/${task_pin//\//--}
task_toolchain=${task_toolchain//:/---}
task_toolchain=$(realpath -e "$task_toolchain")
mkdir "$task_scratch/classes" "$task_scratch/empty" "$task_scratch/installs"
"$task_jdk/bin/javac" --release 21 --enable-preview --class-path "$task_scratch/empty" --source-path "$task_scratch/empty" -d "$task_scratch/classes" \
    "$task_repo"/mutation/{CodeCacheReading,KRun,KSteps,K5,K5Cases,KPlants,KRows,KReads,KStores,K0,K0Cases,KLines,RunCatalog,GateListing,RouteComparison,FixtureSelection,CliModel,StoreWalk,NativeDomain,NativeTrace,TraceRecord,TraceKinds}.java
task_record=$task_repo/build/mutation-records/M5-mutdeep-f2/K-d-$(basename "$task_scratch")
mkdir -p "$task_record"
task_restore=0
task_restore_sources() {
    task_exit=$?
    if [ "$task_restore" = 1 ]; then git restore --no-overlay --source="$task_head" -- frontend/cli/src; fi
    printf '%s\n' "$task_exit" > "$task_record/exit"
    if [ -d "$task_scratch/record" ]; then
        for task_file in "$task_scratch/record/"*; do
            case "$(basename "$task_file")" in P1-W|P1-S|P2|P3) sha256sum "$task_file" >> "$task_record/plant-digests" ;; *) cp -a "$task_file" "$task_record/" ;; esac
        done
    fi
    for task_setup in cold-A cold-B cold-A-again prepare-A prepare-B prepare-A-again; do
        [ -d "$task_scratch/K/$task_setup" ] || continue
        mkdir -p "$task_record/$task_setup"
        cp "$task_scratch/K/$task_setup/"{stdout,stderr} "$task_record/$task_setup/"
    done
    for task_phase in K1 K1-again K2 K3 K4 K5a K5a-again K5b K5c K5d; do
        [ -d "$task_scratch/K/$task_phase" ] || continue
        for task_line in "$task_scratch/K/$task_phase/line-"*; do
            [ -d "$task_line" ] || continue
            task_destination=$task_record/$task_phase/$(basename "$task_line")
            mkdir -p "$task_destination"
            for task_name in stdout stderr stdout.reading stderr.reading stdout.masked stderr.masked stdout.reading.masked stderr.reading.masked fill rows rewrite-report; do
                [ ! -e "$task_line/$task_name" ] || cp -a "$task_line/$task_name" "$task_destination/"
            done
        done
    done
    for task_trace in "$task_scratch/traces/"*.xz; do
        [ ! -f "$task_trace" ] || cp -a "$task_trace" "$task_record/"
    done
}
trap task_restore_sources EXIT
task_restore=1
git restore --no-overlay --source="$task_base" -- frontend/cli/src
./gradlew :frontend:cli:installDist --console=plain > "$task_scratch/installs/A-build.log" 2>&1
cp -a frontend/cli/build/install/achates "$task_scratch/installs/A"
git restore --no-overlay --source="$task_head" -- frontend/cli/src
task_restore=0
./gradlew :frontend:cli:installDist --console=plain > "$task_scratch/installs/B-build.log" 2>&1
cp -a frontend/cli/build/install/achates "$task_scratch/installs/B"
task_rerun=()
[ "$#" -eq 2 ] || task_rerun=(--rerun)
printf '%s\n' "$task_scratch" > "$task_record/scratch"
printf '%s\n' "$task_base" > "$task_record/base"
printf '%s\n' "$task_head" > "$task_record/head"
"$task_jdk/bin/java" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$task_scratch/classes" KRun \
    "$task_repo" "$task_base" "$task_head" "$task_scratch/installs/A" "$task_scratch/installs/B" "$task_scratch" "$task_scratch/classes" "$task_toolchain" "$task_store" "${task_rerun[@]}" \
    > "$task_record/stdout" 2> "$task_record/stderr"
cat "$task_record/stdout"
cat "$task_record/stderr" >&2

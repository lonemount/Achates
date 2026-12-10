#!/usr/bin/env bash
# I4: one forced Gradle invocation under the same tracer as the check self-test. Output belongs to a new scratch.
set -euo pipefail
[ "$#" -eq 1 ] || { printf 'STOP: T takes an existing scratch parent\n' >&2; exit 2; }
task_path=${PATH-}
while :; do
    task_entry=${task_path%%:*}
    case "$task_entry" in
        /*) ;;
        *) printf 'STOP: T PATH entry is empty or relative: <%s>\n' "$task_entry" >&2; exit 2 ;;
    esac
    [[ "$task_path" == *:* ]] || break
    task_path=${task_path#*:}
done
for task_name in ACHATES_CACHE ACHATES_CACHE_BELOW GRADLE_USER_HOME; do
    if [[ -v "$task_name" ]]; then
        task_value=${!task_name}
        case "$task_value" in
            /*) ;;
            *) printf 'STOP: T %s is empty or relative: <%s>\n' "$task_name" "$task_value" >&2; exit 2 ;;
        esac
    fi
done
task_parent=$(realpath "$1")
case "$task_parent" in
    /var/tmp/*) ;;
    *) printf 'STOP: T scratch parent must lie beneath /var/tmp: %s\n' "$task_parent" >&2; exit 2 ;;
esac
task_repo=$(pwd -P)
task_git=$(git rev-parse --path-format=absolute --git-dir --git-common-dir) || { printf 'STOP: T checkout repository discovery failed\n' >&2; exit 2; }
mapfile -t task_git_paths <<< "$task_git"
[ "${#task_git_paths[@]}" -eq 2 ] && [ -n "${task_git_paths[0]}" ] && [ -n "${task_git_paths[1]}" ] || { printf 'STOP: T checkout git dir and common dir are required\n' >&2; exit 2; }
task_git_dir=$(realpath -e "${task_git_paths[0]}") || exit 2
task_git_common_dir=$(realpath -e "${task_git_paths[1]}") || exit 2
[ -d "$task_git_dir" ] && [ -d "$task_git_common_dir" ] || { printf 'STOP: T checkout repository paths must be directories\n' >&2; exit 2; }
task_store=${ACHATES_CACHE:-$task_repo/.achates-cache}
task_places=("checkout:$task_repo" "T scratch parent:$task_parent" "store:$(realpath -m "$task_store")")
[ -z "${ACHATES_CACHE_BELOW:-}" ] || task_places+=("lower store:$(realpath -m "$ACHATES_CACHE_BELOW")")
for task_place in "${task_places[@]}"; do
    for task_repository in "$task_git_dir" "$task_git_common_dir"; do
        case "${task_place#*:}" in
            "$task_repository"|"$task_repository"/*) printf 'STOP: T %s lies at or beneath checkout repository: %s\n' "${task_place%%:*}" "$task_repository" >&2; exit 2 ;;
        esac
    done
done
task_scratch=$(mktemp -d "$task_parent/T.XXXXXXXX")
task_java=$(command -v java)
task_jdk=$(dirname "$(dirname "$task_java")")
task_toolchain=$(bash "$task_repo/scripts/lake.sh" --root "$task_repo" env lean --print-prefix)
task_gradle=${GRADLE_USER_HOME:-/cache/gradle}
mkdir "$task_scratch/classes" "$task_scratch/empty"
printf 'T scratch: %s\n' "$task_scratch"
"$task_jdk/bin/javac" --enable-preview --release 21 --class-path "$task_scratch/empty" --source-path "$task_scratch/empty" -d "$task_scratch/classes" mutation/NativeDomain.java mutation/NativeTrace.java mutation/TraceRecord.java mutation/TraceKinds.java mutation/TestReads.java mutation/CodeCacheReading.java mutation/GradleReading.java > "$task_scratch/compile.log" 2>&1
set +e
"$task_java" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$task_scratch/classes" NativeTrace --record "$task_scratch/opens.tsv" -- \
    ./gradlew --no-daemon --no-build-cache --no-configuration-cache --init-script "$task_repo/mutation/test-reads.init.gradle" \
    :frontend:cli:installDist :frontend:cli:gateTest --rerun :frontend:cli:test --rerun --console=plain > "$task_scratch/gradle.log" 2>&1
task_exit=$?
set -e
task_args=(--record "$task_scratch/opens.tsv" --model "$task_scratch/gradle.log" --co "$task_repo" --git-dir "$task_git_dir" --git-common-dir "$task_git_common_dir" --jdk "$task_jdk" --toolchain "$task_toolchain" --gradle "$task_gradle" --store "$task_store" --command-exit "$task_exit")
[ -z "${ACHATES_CACHE_BELOW:-}" ] || task_args+=(--store "$ACHATES_CACHE_BELOW")
set +e
"$task_java" --enable-preview --enable-native-access=ALL-UNNAMED --class-path "$task_scratch/classes" TestReads "${task_args[@]}" > "$task_scratch/result.tsv" 2>&1
task_result=$?
set -e
cat "$task_scratch/result.tsv"
printf 'T command exit: %s; T exit: %s\n' "$task_exit" "$task_result"
exit "$task_result"

#!/usr/bin/env bash
set -euo pipefail
task_record=$(dirname "$(realpath "$0")")
[ -z "$(git status --short)" ]
git rev-parse HEAD > "$task_record/head"
mkdir "$task_record/classes" "$task_record/empty"
javac --release 21 --enable-preview --class-path "$task_record/empty" --source-path "$task_record/empty" -d "$task_record/classes" mutation/{RunCatalog,ClassFiles,References,ControlCheck,KeyCode,ChangedPaths,ShapeCode,KeepCode,StoreWalk,NativeDomain,NativeTrace,TraceRecord,TraceKinds}.java "$task_record/PhaseCosts.java" > "$task_record/compile.log" 2>&1
task_toolchains=${ELAN_HOME:-$HOME/.elan}/toolchains
task_vendor=${ACHATES_VENDOR-}
task_locale=(PATH=/usr/local/bin:/usr/bin:/bin)
while IFS= read -r task_name; do task_locale+=("$task_name=${!task_name}"); done < <(compgen -e | sort | awk '$0=="LANG" || /^LC_/')
cat /sys/fs/cgroup/cpu.stat > "$task_record/cpu-start"; date +%s.%N > "$task_record/wall-start"
TIMEFORMAT='wall %3R user %3U sys %3S'
task_exit=0
{ time env -i "${task_locale[@]}" "$JAVA_HOME/bin/java" --enable-preview --enable-native-access=ALL-UNNAMED -XX:-UsePerfData --class-path "$task_record/classes" PhaseCosts "$(pwd -P)" "$task_record" "$task_toolchains" "$task_vendor" > "$task_record/stdout" 2> "$task_record/stderr"; } 2> "$task_record/time" || task_exit=$?
printf '%s\n' "$task_exit" > "$task_record/exit"
date +%s.%N > "$task_record/wall-end"; cat /sys/fs/cgroup/cpu.stat > "$task_record/cpu-end"
cat "$task_record/stdout"
exit "$task_exit"

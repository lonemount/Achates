#!/usr/bin/env bash
# R3/R7: one module list drives deletion, the Gradle tasks, and the verdict, under the checkout's Gradle lock.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
project="$root"
if [[ ${1:-} == --project ]]; then project="$(cd "$2" && pwd)"; shift 2; fi
if [[ ${1:-} == --self-test ]]; then
  exec java "$root/frontend/deepverdict/src/main/java/achates/deep/Judge.java" --self-test
fi
if [[ -z ${ACHATES_GRADLE_LOCKED:-} ]]; then     # read as scripts/gradle-env.sh reads it: any value means the caller holds the lock
  # the bounded acquisition of ./gradlew's lock (scripts/gradle-env.sh): a second build of the project waits at most 120 seconds, then fails and names the holder.
  # The second run is given ACHATES_GRADLE_LOCKED=1 by env, whichever way achates_gradle_locked_run goes (lock taken, or no flock and so no lock to take),
  # so it never takes this branch again.
  exec sh -c '. "$1/scripts/gradle-env.sh" && r=$1 && p=$2 && shift 2 && achates_gradle_locked_run "$p" env ACHATES_GRADLE_LOCKED=1 bash "$r/scripts/deep-verdict.sh" --project "$p" "$@"' sh "$root" "$project" "$@"
fi
modules=() extra=() dirs=() tasks=()
while (($#)); do
  if [[ $1 == -- ]]; then shift; extra=("$@"); break; fi
  [[ $1 =~ ^(:[a-zA-Z0-9_-]+)+$ ]] || { echo "deep verdict: invalid module: $1" >&2; exit 2; }
  modules+=("$1"); shift
done
((${#modules[@]})) || { echo 'deep verdict: RED (h) empty module list'; exit 1; }
mkdir -p "$project/build"
list="$(mktemp "$project/build/deep-modules.XXXXXX")"
trap 'rm -f "$list"' EXIT
printf '%s\n' "${modules[@]}" > "$list"
while IFS= read -r module; do
  dir="$project/${module#:}"; dir="${dir//:/\/}"
  [[ -f $dir/build.gradle.kts || -f $dir/build.gradle ]] || { echo "deep verdict: missing module: $module" >&2; exit 2; }
  rm -rf -- "$dir/build/deep-selection.tsv" "$dir/build/deep-record"
  dirs+=("$dir"); tasks+=("$module:deepTest")
done < "$list"
rc=0
"$root/gradlew" -p "$project" --console=plain "${tasks[@]}" "${extra[@]}" || rc=$?
java "$root/frontend/deepverdict/src/main/java/achates/deep/Judge.java" --exit "$rc" "${dirs[@]}"

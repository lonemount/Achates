#!/usr/bin/env bash
# Read main's install in declared whole worlds; retain raw JVM class-load logs.
# Reduced persisted traces contain project classes only, so cannot select K2JVMCompiler.
set -uo pipefail
. scripts/gate.sh
export ACHATES_CACHE="$PWD/build/c1-codecache-f1/main-trace-store"
MEMO_FILES="$(tree_files "$PWD")"
MEMO_VERSIONS="$(tree_versions "$PWD")"
READS_TMP="$PWD/build/c1-codecache-f1/main-traces"
mkdir -p "$READS_TMP"
# Inventory the saved main install, without replacing the branch install.
READS_INSTALL_INDEX="$READS_TMP/install"
mkdir -p "$READS_INSTALL_INDEX/classes"
javac --release 21 -Xlint:all -Werror -d "$READS_INSTALL_INDEX/classes" scripts/ReviewInstall.java
for jar in build/c1-codecache-f1/main-install/lib/*.jar; do
  for module in frontend/* generator mutation; do
    [[ -f "$module/build.gradle.kts" ]] || continue
    [[ "${jar##*/}" == "${module##*/}"-* ]] && printf '%s\n' "${jar##*/}"
  done
done > "$READS_INSTALL_INDEX/projects"
reads_install index "$PWD/build/c1-codecache-f1/main-install" "$READS_INSTALL_INDEX/projects" "$READS_INSTALL_INDEX"
touch "$READS_TMP/selected-sets.txt" "$READS_TMP/results.tsv"
for run in $(reads_declared_sets); do
  set="$(review_set "$run")"
  grep -qx "$set"$'\t0' "$READS_TMP/results.tsv" && continue
  entries="$(reads_parse "$run")"
  grep -qE '^cli( loaded)?$|^fixture ' <<<"$entries" || continue
  export ACHATES_CACHE="$PWD/build/c1-codecache-f1/main-trace-store/$set"
  out="$READS_TMP/$set"
  mkdir -p "$out/logs"
  scratch="$(reads_scratch_make "$run" whole)" || exit 1
  mkdir -p "$scratch/frontend/cli/build/install/achates"
  cp -a build/c1-codecache-f1/main-install/. "$scratch/frontend/cli/build/install/achates/"
  if [[ -f "$scratch/frontend/fixture/src/main/java/achates/fixture/Compilers.java" ]]; then
    git show main:frontend/fixture/src/main/java/achates/fixture/Compilers.java > "$scratch/frontend/fixture/src/main/java/achates/fixture/Compilers.java"
  fi
  ( cd "$scratch"; unset JAVA_TOOL_OPTIONS JDK_JAVA_OPTIONS _JAVA_OPTIONS ACHATES_OPTS
    export ACHATES_NO_REBUILD=1
    short_jvm
    export JAVA_OPTS="$JAVA_OPTS -Xlog:class+load=info:file=$out/logs/classes-%p.log:uptime,level,tags:filecount=0"
    bash "$run" .
  ) > "$out.log" 2> "$out.err"; rc=$?
  scratch_drop "$scratch"
  printf '%s\t%s\n' "$set" "$rc" >> "$READS_TMP/results.tsv"
  if rg -q '\[class,load\] org.jetbrains.kotlin.cli.jvm.K2JVMCompiler source:' "$out/logs"; then
    printf '%s\n' "$set" >> "$READS_TMP/selected-sets.txt"
  fi
  printf '%s exit=%s\n' "$set" "$rc"
  [[ "$rc" == 0 ]] || exit "$rc"
done

#!/usr/bin/env bash
# The gate's memo keys against what the Gradle build reads (M3-T13a review, round 4, M3-T13d).
#   tools/memo-inputs.sh <repo root>
# scripts/gate.sh memoizes `gradle build` / `gradle test` (gradle_tree) and the CLI's install (install_key) on the tree without the
# paths the build does not read (gradle_left_out, install_left_out). M3-T13d makes the build read scripts/jar-complete.sh (build-logic's
# VerifyClasses runs it on every module's classes and jar): a file under scripts/, which both keys leave out. A change to that script
# alone (one that refuses every jar, or none) is then a tree whose Gradle step and install the memo takes from the last pass: the
# check that the incident fix added runs in no tier until some other file changes. The rule: a path that a build file names is in the
# key of every memoized Gradle step. This sources scripts/gate.sh for its functions and asks the two keys.
set -u
root="$(cd "$1" && pwd)"
cd "$root" || exit 1
# shellcheck source=/dev/null
. scripts/gate.sh
GATE_PUBLISH=0
MEMO_FILES="$(tree_files "$PWD")"
bad=0
say() { if [ "$2" = 0 ]; then echo "ok   $1"; else echo "FAIL $1"; bad=1; fi; }
# the paths under scripts/ that the build files name (not in comments)
mapfile -t named < <(grep -rhE 'scripts/[A-Za-z0-9._-]+\.sh' --include='*.java' --include='*.kts' build-logic frontend generator mutation build.gradle.kts settings.gradle.kts 2>/dev/null \
  | grep -vE '^[[:space:]]*(//|\*|/\*)' | grep -oE 'scripts/[A-Za-z0-9._-]+\.sh' | sort -u)
echo "the build files name: ${named[*]:-nothing under scripts/}"
[ "${#named[@]}" -gt 0 ] || { echo "FAIL no build file names a script: the check reads nothing (build-logic's VerifyClasses names scripts/jar-complete.sh)"; exit 1; }
# Pinned (round 2): the script the incident fix runs is known by name. gate.sh's named_scripts reads the build files with the same pattern as
# the mapfile above; a refactor that names the script another way (a constant joined from parts, a path under scripts/ with a directory) would
# drop it from both lists at once and the loop below would check nothing about it. The pin asks for it by name, whatever the pattern finds.
for p in scripts/jar-complete.sh; do
  printf '%s\n' "${named[@]}" | grep -qx "$p"; say "the build files name $p the way the keys read them (gate.sh named_scripts)" "$?"
  printf '%s\n' "${named[@]}" | grep -qx "$p" || named+=("$p")
done
for p in "${named[@]}"; do
  [ -f "$p" ] || { echo "FAIL $p is named by a build file and does not exist"; bad=1; continue; }
  n="$(tree_without "$(gradle_left_out)" | grep -c "  $p\$")"
  say "gradle_tree (the key of the gate's and t0's Gradle steps) holds $p" "$([ "$n" = 1 ] && echo 0 || echo 1)"
  n="$(tree_without "$(install_left_out)" | grep -c "  $p\$")"
  say "install_key (the key of the CLI's install) holds $p" "$([ "$n" = 1 ] && echo 0 || echo 1)"
done
exit "$bad"

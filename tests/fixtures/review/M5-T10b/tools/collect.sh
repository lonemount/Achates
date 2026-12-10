#!/usr/bin/env bash
# Check 4 (round 3): F3 by class. ReviewInstall.collect (the root's scripts/ReviewInstall.java, compiled with tools/Collect.java) on
# planted class-loading logs: every source form the JDK rejects, lines that spell the install's jars with unusable names or sources,
# and 3000 seeded random token lines, each between valid install records. No exception (any Throwable) leaves collect, no valid record
# is lost, no row of a non-project jar appears; for sources that name no install jar, the trace is exactly the valid records.
#   tools/collect.sh <repo root>     prints one line per group; exit 1 when a group fails
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/classes" "$work/run"
if ! env -u JAVA_TOOL_OPTIONS -u JDK_JAVA_OPTIONS -u _JAVA_OPTIONS javac -nowarn -d "$work/classes" \
    "$root/scripts/ReviewInstall.java" "$here/Collect.java" > "$work/javac.log" 2>&1; then
  cat "$work/javac.log"; echo "   FAIL compiling scripts/ReviewInstall.java with tools/Collect.java"; exit 1
fi
env -u JAVA_TOOL_OPTIONS -u JDK_JAVA_OPTIONS -u _JAVA_OPTIONS java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData \
  -cp "$work/classes" Collect "$work/run" 1 3000

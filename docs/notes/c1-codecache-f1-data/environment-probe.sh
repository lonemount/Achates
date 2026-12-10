#!/usr/bin/env bash
set -euo pipefail
root="$PWD/build/c1-codecache-f1/environment"
mkdir -p "$root"
source=tests/fixtures/kotlin/spec/Arith.kt
line=$(awk -v f="$source" '$0==f {print NR; exit}' docs/notes/c1-codecache-f1-data/sources.txt)
printf -v reference '%04d' "$((line-1))"
for key in JAVA_TOOL_OPTIONS JDK_JAVA_OPTIONS _JAVA_OPTIONS JAVA_OPTS; do
  case "$key" in JAVA_TOOL_OPTIONS|_JAVA_OPTIONS) option=-XX:ReservedCodeCacheSize=4m ;; *) option=-Xint ;; esac
  env "$key=$option" ACHATES_OPTS=-Xint java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData \
    -cp 'build/c1-codecache-f1/probe:frontend/cli/build/install/achates/lib/*' OneKotlin "$source" "$root/$key" > "$root/$key.log" 2> "$root/$key.err" &
  parent=$!
  pid=""
  for n in {1..100}; do
    pid=$(sed -n 's/^server=//p' "$root/$key.log")
    [[ -z "$pid" ]] || break
    sleep .1
  done
  [[ -n "$pid" ]]
  jcmd "$pid" VM.command_line > "$root/$key.command"
  tr '\0' '\n' < "/proc/$pid/environ" | sort > "$root/$key.environment"
  grep -q -- '-XX:TieredStopAtLevel=1 -XX:ReservedCodeCacheSize=128m -XX:+UseSerialGC -XX:-UsePerfData -Xmx1g' "$root/$key.command"
  if grep -qE -- '-Xint|ReservedCodeCacheSize=4m' "$root/$key.command"; then exit 1; fi
  if grep -qE '^(JAVA_TOOL_OPTIONS|JDK_JAVA_OPTIONS|_JAVA_OPTIONS|JAVA_OPTS|ACHATES_OPTS)=' "$root/$key.environment"; then exit 1; fi
  diff -qr "build/c1-codecache-f1/bytes-main/$reference" "$root/$key" > "$root/$key.bytes"
  wait "$parent"
  printf '%s=%s: own server flags, injection variables absent, bytes equal\n' "$key" "$option"
done

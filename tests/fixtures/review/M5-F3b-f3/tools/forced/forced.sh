#!/usr/bin/env bash
# The forced order of M8-T8e (not run by run.sh or the gate: about 37 s wall with the repaired Judge, 7 waits of 3 s).
#   tools/forced/forced.sh <Judge.java> <out dir> [<repo root>]
# Runs part 1 of run.sh (Judge, without --g0) with <Judge.java> and tools/forced/Hooks.java in place of the set's Hooks: a
# structurer worker started under a hold (S2.interrupt) reaches its hook only after the check's own thread has ended, and then
# only when a later check has armed the key again (or after 3 s): the order a loaded host can give. With the set's Judge
# (every thread a check started ends before the next check): "judge: all ok", each late worker "meets its own hold" (err.txt).
# With the Judge before M8-T8e (git show dc15c2130:tests/fixtures/review/M5-F3b-f3/tools/review/Judge.java): S2d, S2e, S2b
# caught by S2.runtime(FAIL) too, as M8-T5f's gate saw S2e under load.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
judge="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"; out="$2"; root="$(cd "${3:-.}" && pwd)"
lib="$root/frontend/cli/build/install/achates/lib"
rm -rf "$out"; mkdir -p "$out/src/review" "$out/judge"; out="$(cd "$out" && pwd)"
cp "$here"/tools/review/*.java "$out/src/review/"; cp "$judge" "$out/src/review/Judge.java"; cp "$here/tools/forced/Hooks.java" "$out/src/review/Hooks.java"
javac -nowarn -Xlint:none -J-XX:ActiveProcessorCount=1 -J-XX:+UseSerialGC -cp "$lib/*" -d "$out/base" "$out"/src/review/*.java > "$out/javac.txt" 2>&1 \
  && javac -nowarn -Xlint:none -J-XX:ActiveProcessorCount=1 -J-XX:+UseSerialGC -cp "$out/base:$lib/*" -d "$out/drivers" \
       "$here"/tools/{lift,structure,own,emit}/ReviewF3.java >> "$out/javac.txt" 2>&1 || { cat "$out/javac.txt"; exit 2; }
java -XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData -cp "$out/base:$lib/*" review.Judge "$root" "$lib" "$here/tools" \
  "$out/judge" "$out/drivers" > "$out/judge.txt" 2> "$out/err.txt"
rc=$?
grep -v '^ok' "$out/judge.txt"
sort "$out/err.txt" | uniq -c
exit "$rc"

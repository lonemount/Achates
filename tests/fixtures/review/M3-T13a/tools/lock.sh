#!/usr/bin/env bash
# One Gradle build at a time per checkout: what the lock survives (M3-T13a review, round 4, M3-T13d; docs/notes/build-cache-incident.md).
#   tools/lock.sh <repo root> <scratch dir>
# scripts/gradle-env.sh, achates_gradle_serialize: ./gradlew takes `flock -o` on the checkout for the whole run; the second build
# waits. Round 1 (M3-T13d) found the lock on <root>/build/.gradle-run.lock, a file `rm -rf build` unlinks: the next build made a new
# file, locked that one and ran beside the first (finding 16). Round 2 moved it to the checkout's root directory, which no clean
# removes. The stand-in for ./gradlew is the self-test's (gate.sh): a script that calls achates_gradle_serialize, logs "start <arg>",
# sleeps a second, logs "end <arg>". The property: two builds of one checkout never overlap. The scenarios:
#   1. build/ is removed and made again while a build holds the lock (`rm -rf build` by a session, scripts/measure-t0.sh's
#      fresh_container, a clean; round 1 removed the lock file alone, round 2 the whole directory, which removes the file too):
#      the next build must still wait. A lock on a file that can be unlinked is a lock on an inode nobody else can find.
#   2. the two builds, started together, take turns (the self-test's own case, here as the control that the stand-in works).
set -u
root="$(cd "$1" && pwd)"; t="$2"
mkdir -p "$t/lk"
lk="$t/lk"
cat > "$lk/gw" <<'STUB'
#!/bin/sh
. "$ROOT/scripts/gradle-env.sh"
achates_gradle_serialize "$LK" "$LK/gw" "$@" || exit 1
echo "start $1" >> "$LK/log"; sleep 1; echo "end $1" >> "$LK/log"
STUB
chmod +x "$lk/gw"
gw() { env ROOT="$root" LK="$lk" sh "$lk/gw" "$@" 2> /dev/null; }
bad=0
say() { if [ "$2" = 0 ]; then echo "ok   $1"; else echo "FAIL $1"; bad=1; fi; }
overlap() {   # overlap <log>: 1 when a "start" comes before the previous build's "end"
  awk '/^start/ { if (open) { print "     overlap: " $0 " while " prev " runs"; o = 1 } open = 1; prev = $2 } /^end/ { open = 0 } END { exit !o }' "$1"
}

echo "-- 2. two builds started together take turns (control)"
rm -f "$lk/log"
gw a & sleep 0.3; gw b; wait
cat "$lk/log" | tr '\n' ' '; echo
say "no overlap, a then b" "$([ "$(tr '\n' ' ' < "$lk/log")" = "start a end a start b end b " ] && echo 0 || echo 1)"

echo "-- 1. build/ (with the lock file of round 1, if any) is removed and made again while a build holds the lock"
rm -f "$lk/log"
mkdir -p "$lk/build"
gw a & sleep 0.3
rm -rf "$lk/build"; mkdir -p "$lk/build"
gw b; wait
cat "$lk/log" | tr '\n' ' '; echo
if overlap "$lk/log"; then
  echo "FAIL build b ran beside build a: after \`rm -rf build\` the waiter locked something the running build does not hold"
  bad=1
else
  say "build b waited for build a although build/ was removed and made again" 0
fi
exit "$bad"

#!/usr/bin/env bash
# Reviewer fixtures for M6-flake-f1 (docs/reviews/M6-flake-f1.md; docs/runs/M6.md, "M6-flake", "Owner and fix", items 1-3).
# Usage, from anywhere:
#   tests/fixtures/review/M6-flake-f1/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs). Needs java and javac (21, preview); no CLI,
# no fixture, no store. Linux x86-64 only, as the helper is.
#
# The property: every syscall downcall of mutation/NativeDomain.java, arities 0-6, captures errno before control returns to
# Java; each Java thread owns its capture segment; errno() reads only that saved state, and require's stop message carries it;
# NativeTrace.unreadable keeps the primary error as an integer across its diagnostic stat.
#   tools/Errno.java (default package, compiled with the trace units as MutationNativeTraceTest compiles them):
#   1 the seven handles' shapes (a capture segment before the number);
#   2 one failing syscall per arity, each with its own errno, then three clobbers of libc's errno before errno() and
#     require: a close(-1) downcall, the JVM's own stat of a missing path, a write into *__errno_location();
#   3 two threads whose calls and reads interleave; a thread that made no call; 8 threads x 200 rounds, every call before
#     every read;
#   4 collections and 300 finished threads between a call and its read;
#   5 the failing site's call: readlinkat of /proc/self/cwd deeper than PATH_MAX (ENAMETOOLONG 36) under each clobber;
#   6 NativeTrace.unreadable(pid, read, 36) of a pid that cannot exist: errno=36 and fd-owner=unreadable(errno 2).
# About 8 CPU s: one javac of the eight units, one JVM.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1 -Xmx512m)
jc=(-J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -J-XX:ActiveProcessorCount=1 -nowarn -proc:none -Xlint:-preview)
units=(NativeDomain NativeTrace NativeTraceProbe TraceRecord TraceKinds TestReads CodeCacheReading GradleReading)
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
rc=0
echo "== the helper's errno is the calling thread's own, captured at the syscall (tools/Errno.java)"
sources=("$here/tools/Errno.java")
for unit in "${units[@]}"; do sources+=("$root/mutation/$unit.java"); done
if javac "${jc[@]}" --release 21 --enable-preview -d "$tmp/cls" "${sources[@]}" > "$tmp/javac.txt" 2>&1; then
  mkdir -p "$tmp/scratch"
  /usr/bin/timeout -s KILL 120 java "${jvm[@]}" --enable-preview --enable-native-access=ALL-UNNAMED -cp "$tmp/cls" Errno "$tmp/scratch" 2>&1 | sed 's/^/   /'
  [ "${PIPESTATUS[0]}" = 0 ] || rc=1
else
  head -20 "$tmp/javac.txt"; echo "FAIL the probe does not build"; rc=1
fi
if [ "$rc" = 0 ]; then echo "M6-flake-f1 review set: all ok"; else echo "M6-flake-f1 review set: FAIL"; fi
[ "$rc" = 0 ]

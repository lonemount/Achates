#!/usr/bin/env bash
# Reviewer fixtures for M6-S1-f3 (docs/reviews/M6-S1-f3.md, the step on the diff; docs/notes/m6-s1-f3-form.md, sections 2, 4 and 8).
# Usage, from anywhere:
#   tests/fixtures/review/M6-S1-f3/run.sh [<repo root>]            the cases on the checkout's helper (the gate runs this)
#   tests/fixtures/review/M6-S1-f3/run.sh --plants [<repo root>]   each wrong form of execute must be red (by hand)
#   tests/fixtures/review/M6-S1-f3/run.sh --record [<repo root>]   (p4) on main's helper (53511791) and the checkout's, and the cases
#                                                                  on main's (by hand: reads git)
# Exit 0 when all pass. Needs java and javac (21, preview), /usr/bin/bash, ls and true; no CLI, no fixture, no store, no Gradle.
# Linux x86-64 with Landlock ABI 6, as the helper is.
#
# The property: no descriptor other than 0, 1 and 2, as the helper checked them, is in the command's table at its start, whatever
# another thread of the helper does, and every stop before the execve's point of no return is exit 2 with its line.
#   tools/Table.java copies mutation/NativeDomain.java, inserts tools/RvPlant.java's calls at its label strings ("restrict self",
#   "close inherited descriptors", "close before execve"), compiles the copy, and runs each case as the helper runs; the command is
#   `bash -c 'ls /proc/$$/fd; echo reached'`, so the command lists its own table. The cases (latches, no timer):
#   restore1      another thread: the outside file onto 1 after the start check, the old 1 back after step 1: step 2 stops
#   closed1       another thread closes 1 after the start check: step 2 stops
#   tmp1          a /tmp file onto 1 after the start check, no --tmp: step 2 stops; tmp1-granted, with --tmp: runs, writes there
#   scratch1      a scratch file onto 1 after the start check: runs, writes there
#   before200     another thread outside the domain: the denied file without O_CLOEXEC onto 200 before step 1: table 0, 1, 2
#   high          the same at the open-files soft limit less one
#   after3-200    the same after step 3 (Psi4's member)
#   own-between   the exec'ing thread's own open onto 202 between the re-check and step 3
#   p8            a thread the exec'ing thread starts after step 1, its open onto 201 after step 3
#   refused       the command in the denied store: Landlock refuses the execve; exit 2 with "execve: errno 13"
#   churn (6 runs) another thread makes descriptors by open, pipe2, socketpair, eventfd2 and dup2 for the whole run and flips 1
#                 between the outside file and the old 1: a stop naming descriptor 1, or the table 0, 1, 2; never the outside file
# About 5 CPU s, 3 s wall: one javac of the driver, one in-process javac of the copy, 17 helper JVMs.
set -u
mode=check
case "${1:-}" in --plants) mode=plants; shift ;; --record) mode=record; shift ;; esac
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1 -Xmx256m)
# The helper refuses a scratch beneath /tmp, so the cases' scratch is beneath /var/tmp.
tmp="$(mktemp -d /var/tmp/rv-s1f3-XXXXXX)"
trap 'rm -rf "$tmp"' EXIT
rc=0
echo "== the command's table is 0, 1 and 2, and every stop is exit 2 (tools/Table.java $mode)"
if javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -J-XX:ActiveProcessorCount=1 --release 21 -nowarn -proc:none \
    -d "$tmp/drv" "$here/tools/Table.java" > "$tmp/javac.txt" 2>&1; then
  case "$mode" in
    check|plants) args=("$mode" "$here/tools" "$root/mutation/NativeDomain.java" "$tmp/work") ;;
    record) git -C "$root" show 53511791:mutation/NativeDomain.java > "$tmp/main-NativeDomain.java" || rc=1
            args=(record "$here/tools" "$tmp/main-NativeDomain.java" "$root/mutation/NativeDomain.java" "$tmp/work") ;;
  esac
  [ "$rc" = 0 ] && { java "${jvm[@]}" -cp "$tmp/drv" Table "${args[@]}" 2>&1 | sed 's/^/   /'; [ "${PIPESTATUS[0]}" = 0 ] || rc=1; }
else
  head -20 "$tmp/javac.txt"; echo "FAIL the driver does not build"; rc=1
fi
if [ "$rc" = 0 ]; then echo "M6-S1-f3 review set ($mode): all ok"; else echo "M6-S1-f3 review set ($mode): FAIL"; fi
[ "$rc" = 0 ]

#!/usr/bin/env bash
# Reviewer fixtures for M12-T7m (docs/reviews/M12-T7m.md): the conformance harness's vector run, with and without the runner's verdict,
# and (round 2) the JVM runner's call, with and without the worker's answer.
# Usage, from anywhere:
#   tests/fixtures/review/M12-T7m/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs). Needs java, javac, the CLI's install and the real
# runner (lean/.lake/build/bin/conformance, which the gate's Lake step builds before the review sets).
#
# The property: a real Lean runner's failure on a bad vector is a stored FAIL with its mismatches, replayed from the store; a run
# that ends without the runner's verdict is an ERROR whose note says so truly, is never a pass, is never stored and never replayed,
# and comes back when the harness's limit has expired; the command reports it as the harness's failure, never as a catch.
#   tools/Vec7m.java (package achates.conformance, against the install's jars): Harness.runVectors on the real runner and on
#       planted runners; 23 checks, one line each.
#   tools/Cli7m.java (package achates.cli): ConformanceCommand.report and the --mutation-rows records for both forms; 2 checks.
# Round 2, Worker.request's timeout arm: a call the worker did not answer within its limit is a timeout (Worker.call empty,
# JvmRunner.run's timeout line), also when the harness's own stop cuts a frame the worker had begun or resets a socket that
# still held the unread request; bytes the worker sent that are no frame are a protocol failure that names them.
#   tools/Wrk7m.java (package achates.jvmrun): Worker.call on planted worker children (the same class, "child <mode>") and
#       JvmRunner.run on the real worker with tools/probe/p7m/Probe7m.java; 13 checks.
# Round 3, the vector run's timeout arm again: a runner that ended by itself with its closing record just past the limit is
# told so ("after the limit"), also when the thread that reads its output is behind (a busy host); "no closing verdict" names the
# stop's exit, 137.
#   tools/Vec7m.java, -Dvec7m.late=1: the one check real-timeout-note-with-a-late-drain, in a JVM of its own that has a twin
#       of achates.verify.ChildOutput before the install. The twin is made here from the product's source
#       (frontend/verify/.../ChildOutput.java) with one line added: drain sleeps m12t7m.drain.late ms before it reads.
# No achates command and no Lake start: in-process calls of the installed classes, each run in a root of its own under a scratch
# directory (lean/ by a link, RealVectorFailureTest's vector). About 25 CPU s.
#
# M12T7M_HARNESS=<class directories, colon-separated>: put before the install on the class path (the reviewer's twins: the
# base's Harness or Worker, a repair of either).
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
jc=(-J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -J-XX:ActiveProcessorCount=1 -nowarn -proc:none)
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || "$root/bin/achates" --version > /dev/null 2>&1
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
cp="$tmp/cls:$lib/*"
[ -z "${M12T7M_HARNESS:-}" ] || cp="$M12T7M_HARNESS:$cp"
rc=0
if javac "${jc[@]}" --release 21 -cp "$lib/*" -d "$tmp/cls" "$here/tools/Vec7m.java" "$here/tools/Cli7m.java" "$here/tools/Wrk7m.java" > "$tmp/javac.txt" 2>&1 \
    && javac "${jc[@]}" --release 21 -d "$tmp/probe" "$here/tools/probe/p7m/Probe7m.java" >> "$tmp/javac.txt" 2>&1; then
  late=0
  mkdir -p "$tmp/late-src/achates/verify"
  sed 's|^\( *\)String output = new String(process.getInputStream().readAllBytes(), StandardCharsets.UTF_8);|\1long late = Long.getLong("m12t7m.drain.late", 0L); if (late > 0) { System.setProperty("m12t7m.drain.seen", "1"); Thread.sleep(late); }\n&|' \
      "$root/frontend/verify/src/main/java/achates/verify/ChildOutput.java" > "$tmp/late-src/achates/verify/ChildOutput.java"
  if [ "$(grep -c 'm12t7m.drain.late' "$tmp/late-src/achates/verify/ChildOutput.java")" = 1 ] \
      && javac "${jc[@]}" --release 21 -cp "$lib/*" -d "$tmp/late" "$tmp/late-src/achates/verify/ChildOutput.java" > "$tmp/javac-late.txt" 2>&1; then
    late=1
  fi
  echo "== the vector run, with and without the runner's verdict (tools/Vec7m.java)"
  java "${jvm[@]}" -cp "$cp" achates.conformance.Vec7m "$root" "$tmp/vec" | sed 's/^/   /'
  [ "${PIPESTATUS[0]}" = 0 ] || rc=1
  echo "== the vector run's timeout note when the drain is late (tools/Vec7m.java, the twin of ChildOutput)"
  if [ "$late" = 1 ]; then
    late_cp="$tmp/late:$tmp/cls:$lib/*"
    [ -z "${M12T7M_HARNESS:-}" ] || late_cp="$M12T7M_HARNESS:$late_cp"
    java "${jvm[@]}" -Dvec7m.late=1 -cp "$late_cp" achates.conformance.Vec7m "$root" "$tmp/late-vec" | sed 's/^/   /'
    [ "${PIPESTATUS[0]}" = 0 ] || rc=1
  else
    head -5 "$tmp/javac-late.txt" 2> /dev/null
    echo "   FAIL real-timeout-note-with-a-late-drain: the twin of ChildOutput cannot be made (drain's read line is not where the sed expects it)"; rc=1
  fi
  echo "== what the command reports for each (tools/Cli7m.java)"
  java "${jvm[@]}" -cp "$cp" achates.cli.Cli7m "$root" "$tmp/cli" | sed 's/^/   /'
  [ "${PIPESTATUS[0]}" = 0 ] || rc=1
  echo "== the JVM runner's call, with and without the worker's answer (tools/Wrk7m.java)"
  java "${jvm[@]}" -cp "$cp" achates.jvmrun.Wrk7m "$tmp/wrk" "$tmp/probe" 2>&1 | sed 's/^/   /'
  [ "${PIPESTATUS[0]}" = 0 ] || rc=1
else
  head -10 "$tmp/javac.txt"; echo "FAIL the tools do not build"; rc=1
fi
if [ "$rc" = 0 ]; then echo "M12-T7m review set: all ok"; else echo "M12-T7m review set: FAIL"; fi
[ "$rc" = 0 ]

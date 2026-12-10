#!/usr/bin/env bash
# Reviewer set for M6-P1-f1 parts 7 and 7b (docs/reviews/M6-P1-f1.md, the parts-7/7b round): a child's line read only
# whole, and a JVM's reply only as the framed reply to its own request, on a channel of its own. Usage, from anywhere:
#   tests/fixtures/review/M6-P1-f1-p7/run.sh [<repo root>]      (default: the current directory)
# Exit 0 when every check passes. Every JvmRunner store and every ACHATES_CACHE is a scratch directory under a temp dir.
#
# The property: what the runner takes from a JVM of the evidence (the worker; a conformance JVM batch) is the whole framed
# reply to the request in progress, on the private socket, or the runner's error; never part of a reply, never another
# request's reply, never a line that another writer (the JVM's log or thread dump, the code under test's output, a library)
# put on the JVM's standard output or error; and nothing is stored from a cut reply. FR3's census test fails on any read of
# a JVM child's answers in the runner's modules other than through the frame reader (the drains allowed by name).
#
# W  the worker, through the branch's JvmRunner (tools/Worker7.java): the round-16 F2 measurement (p.E2), the differential's
#    sequence, round 18's P6(c) in round 19's order (p.L, and C18's accepted shape p.C), P7a, P8a and its control; and the
#    reviewer's own payloads and writers: CR/CRLF in an error, an error over the frame bound, an error holding a frame's
#    text, whole frames of the channel's form on both standard streams, the JVM's SIGQUIT thread dump, a read of stdin.
# B  a conformance JVM batch, through BatchProcess.runJvm and Harness.jvmCommand (tools/Batch7.java): P7b, P8b and the
#    reviewer's frames, thread dump, stdin and System.exit rows, interpreted and compiled.
# X  the round-15 F1 measurement (tools/Cut7.java): the runner held (SIGSTOP) while the heap-checked call's reply is being
#    written, the worker killed (SIGKILL), the runner let go; then the same call on that store.
# R  FR3's census test (the branch's OutputConstructionTest, from its source; tools/Census7.java) against scratch copies
#    with one read of a JVM child's answers added that is not the frame reader (C0-C26, each must be caught; C23-C25 declare
#    EvidenceChannel as a record, tools/r5/; C26 gives it a same-file superclass), and with a reader that FR3 allows by
#    name (L1, M5-T7d's LeanRunClient's two reads; L2, its LeanRunClient.java whole, verbatim at 0cd942df in
#    tools/m5t7d/: each must pass).
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp" 2>/dev/null || true' EXIT
fails=0; oks=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; oks=$((oks + 1)); }
die() { echo "parts-7/7b review: FAIL $1" >&2; exit 1; }

for t in java javac python3 pgrep; do command -v "$t" > /dev/null || die "$t not on PATH"; done
"$root/bin/achates" --version > /dev/null 2>&1 || die "bin/achates does not run"
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || die "no install lib at $lib"
jars="$(ls "$lib"/*.jar | tr '\n' ':')"
export ACHATES_CACHE="$tmp/achates-cache"
opts="-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData"

# The JUnit API for the branch's census test, from the Gradle caches the gate uses (docs: review-fixture layout).
junit_version="$(sed -n 's/^junit *= *"\([^"]*\)".*/\1/p' "$root/gradle/libs.versions.toml")"
find_jar() {
  local d
  for d in "${GRADLE_USER_HOME:-}/caches" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:-}/caches" \
    "$root/.gradle-user/caches" "$HOME/.gradle/caches"; do
    [ -d "$d/modules-2/files-2.1" ] || continue
    find "$d/modules-2/files-2.1" -name "$1" 2>/dev/null | sort -V | tail -1 | grep . && return 0
  done
  return 1
}
junit="$(find_jar "junit-jupiter-api-$junit_version.jar")" || die "no junit-jupiter-api-$junit_version.jar in the Gradle caches"
commons="$(find_jar "junit-platform-commons-1.${junit_version#5.}.jar")" || die "no junit-platform-commons-1.${junit_version#5.}.jar in the Gradle caches"
opentest="$(find_jar 'opentest4j-*.jar')" || die "no opentest4j jar in the Gradle caches"
guardian="$(find_jar 'apiguardian-api-*.jar' || true)"
junit_cp="$junit:$commons:$opentest${guardian:+:$guardian}"

# ---- the tested classes; p/Gone renamed to p/G<LF>ne in L's and C's class files (one byte), Gone removed ---------------
mkdir -p "$tmp/classes" "$tmp/tools"
javac -J-XX:ActiveProcessorCount=1 --release 21 -nowarn -d "$tmp/classes" "$here"/tools/p/*.java 2> "$tmp/javac-p.txt" \
  || { cat "$tmp/javac-p.txt" >&2; die "javac on tools/p"; }
python3 - "$tmp/classes/p" <<'EOF' || die "patching L and C"
import os, sys
d = sys.argv[1]
for name in ("L.class", "C.class"):
    path = os.path.join(d, name)
    data = open(path, "rb").read()
    assert data.count(b"p/Gone") == 1, name
    open(path, "wb").write(data.replace(b"p/Gone", b"p/G\nne"))
os.remove(os.path.join(d, "Gone.class"))
EOF
javac -J-XX:ActiveProcessorCount=1 --release 21 -nowarn -proc:none -d "$tmp/tools" -cp "$jars$junit_cp" \
  "$here"/tools/Worker7.java "$here"/tools/Cut7.java "$here"/tools/Batch7.java "$here"/tools/Census7.java \
  "$root/frontend/jvmrun/src/test/java/achates/jvmrun/OutputConstructionTest.java" 2> "$tmp/javac-tools.txt" \
  || { cat "$tmp/javac-tools.txt" >&2; die "javac on tools"; }

# run_tool <label> <java args...>: prints the tool's lines; counts its ok/FAIL lines; a tool's nonzero exit with no FAIL line fails.
run_tool() {
  local label="$1"; shift
  local out rc n_ok n_fail
  out="$(java $opts "$@" 2>&1)"; rc=$?
  echo "$out"
  n_ok="$(printf '%s\n' "$out" | grep -c '^ok   ')"; n_fail="$(printf '%s\n' "$out" | grep -c '^FAIL ')"
  oks=$((oks + n_ok)); fails=$((fails + n_fail))
  [ "$rc" = 0 ] || [ "$n_fail" -gt 0 ] || fail "$label exited $rc"
}

echo "== W. the worker: each call its own outcome, or the runner's error whole; nothing of another request stored or replayed"
ids_after() { echo "K.id:10 K.id:11 K.id:12 K.id:13,14 K.id:15,16"; }
run_tool W -cp "$jars$tmp/tools" Worker7 "$tmp/classes" "$tmp/stores" \
  r16-F2-E2 'E2.g:1=err:first line\nsecond line\nthird line' $(ids_after) K.id:15,16 '|' K.id:15,16 K.id:12 \
  -- diffseq-E2 'E2.g:1=err:third line' K.n1:- K.n2:- K.n3:- K.n4:- K.n5:- K.n6:- K.n7:- K.n8:- \
     '|' K.n1:- K.n2:- K.n3:- K.n4:- K.n5:- K.n6:- K.n7:- K.n8:- \
  -- P6c-L 'L.f:1=err:p/G\nne' K.id:10 K.id:11 K.id:12,13 K.id:15,16 '|' K.id:10 K.id:11 K.id:12,13 K.id:15,16 \
  -- P6c-C18-C 'C.f:1=err:p/G\nne' K.id:10 K.id:11 K.id:12,13 K.id:15,16 '|' K.id:12,13 K.id:15,16 \
  -- P7a-warning W.warn:1 $(ids_after) '|' W.warn:1 K.id:15,16 \
  -- P8a-fd-out P.print:1 $(ids_after) '|' P.print:1 K.id:15,16 \
  -- P8a-control-System.out P.sysout:1 K.id:10 K.id:15,16 '|' K.id:15,16 \
  -- own-CR-in-error 'E3.g:1=err:a\rb\r\nc\n' $(ids_after) '|' K.id:15,16 \
  -- own-frame-text-in-error 'E5.g:1=err:\n3 44\n' $(ids_after) '|' K.id:15,16 \
  -- own-error-over-the-bound E4.g:1=err K.id:10 K.id:11 K.id:12,13 K.id:15,16 '|' K.id:12,13 K.id:15,16 \
  -- own-frames-on-stdout-and-stderr F.forge:1 K.id:10 K.id:11 K.id:12,13 F.forge:5,6 K.id:15,16 '|' K.id:12,13 F.forge:5,6 K.id:15,16 \
  -- own-SIGQUIT-thread-dump Q.quit:1 K.id:10 K.id:11 K.id:12,13 Q.quit:3,4 K.id:15,16 '|' K.id:12,13 Q.quit:3,4 K.id:15,16 \
  -- own-code-reads-stdin I.in:1 K.id:10 K.id:11 K.id:12,13 K.id:15,16 '|' K.id:12,13 K.id:15,16

echo "== B. a conformance JVM batch: each row its own sum (System.exit: that row's crash); the writer's bytes only in the diagnostics"
run_tool B -cp "$jars$tmp/tools" achates.conformance.Batch7 "$tmp/batch" \
  plain warn warn/compiled sysout frames frames/compiled sigquit sigquit-deep stdin exit

echo "== X. round 15's F1 again: the runner held while the reply is written, the worker killed, the runner let go"
# worker_state <pid>: the kernel wait channels of the worker's threads, one a line.
worker_state() { local f; for f in /proc/"$1"/task/*/wchan; do cat "$f" 2>/dev/null; echo; done; }
wait_for() { local i; for i in $(seq 1 3000); do eval "$1" && return 0; sleep 0.02; done; return 1; }
cut_case() {
  local n="$1" label="$2" store="$tmp/cut-$1" out="$tmp/cut-$1.out" runner worker state first replay files
  java $opts -cp "$jars$tmp/tools" Cut7 "$tmp/classes" "$store" "$n" > "$out" 2>&1 &
  runner=$!
  if ! wait_for "[ -e '$tmp/ready-$n' ]"; then kill -KILL "$runner" 2> /dev/null; fail "X $label: the call never started"; return; fi
  worker="$(pgrep -P "$runner" -f achates.jvmrun.WorkerMain | head -1)"
  kill -STOP "$runner"
  touch "$tmp/go-$n"
  # The reply is written as far as it can be once the worker waits on the socket: blocked sending, or back reading.
  if ! wait_for "worker_state '$worker' | grep -q -E 'sock_alloc_send|unix_stream_data_wait|unix_wait_for_peer'"; then
    kill -CONT "$runner"; wait "$runner"; fail "X $label: the worker never reached the socket"; return
  fi
  state="$(worker_state "$worker" | grep -E -o 'sock_alloc_send[a-z_]*|unix_stream_data_wait|unix_wait_for_peer' | head -1)"
  kill -KILL "$worker"; kill -CONT "$runner"; wait "$runner"
  first="$(cat "$out")"
  files="$(find "$store" -type f 2> /dev/null | wc -l)"
  replay="$(java $opts -cp "$jars$tmp/tools" Cut7 "$tmp/classes" "$store" "$n" 2>&1)"
  echo "   $label (n=$n): the worker killed while ${state}; the call -> $first; result files in the store: $files"
  echo "   $label (n=$n): the same call on that store -> $replay"
  case "$first" in
    RESULT*'rule 4'*) [ "$files" -gt 0 ] && echo "$replay" | grep -q 'rule 4' \
      && ok "X $label: the reply had come whole; the finding kept, stored and replayed with it" \
      || fail "X $label: a whole reply's finding was not stored or replayed" ;;
    ERROR*) [ "$files" = 0 ] && echo "$replay" | grep -q 'RESULT cached=false.*rule 4' \
      && ok "X $label: the cut reply is the runner's error; nothing stored; the next run starts a worker and finds rule 4" \
      || fail "X $label: after the runner's error the store held $files file(s), or the next run did not find rule 4" ;;
    *) fail "X $label: a reply without its finding was taken (round 15's F1)" ;;
  esac
}
cut_case 32746 "round 15's size (65,536 bytes of outcome and tab)"
cut_case 1000000 "a reply larger than the socket's buffer"

echo "== R. FR3's census test against one added read of a JVM child's answers that is not the frame reader, and a reader it allows by name"
run_tool R -cp "$jars$junit_cp:$tmp/tools" achates.jvmrun.Census7 "$root" "$tmp/census" "${jars%:}" "$here"

echo "parts-7/7b review: $oks ok, $fails failed"
[ "$fails" = 0 ]

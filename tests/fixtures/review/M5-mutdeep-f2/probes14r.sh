#!/usr/bin/env bash
# Reviewer's probes of M5-mutdeep-f2, step 0, round 14 (decision "M5-mutdeep-f2, round 14's form"). Not a fixture and not a gate check.
#   r14     the architect's probes14.sh, every section, in the foreground, compared with its record (probes14.out) line for line but the
#           lines that carry a load, a duration, a count of git's loose objects or of the domain's read grants, and the record's own
#           closing note
#   refs    item 6 (b)'s second listing, the bracketed calls (Harness.runOperation, Harness.runVectors, Diff.run, EvidenceJudge.run: "by an
#           invoke instruction only, in the CLI's bracketing methods only"; "every other path to a target ... is red"), made with
#           refs14.py's own reader (its TARGETS widened to the four) over the install's jars that hold achates classes. P39's listing
#           and its rule leave out three of the four targets, so P39 never ran it. The hashed conformance jar holds two references the
#           rule refuses (Harness.run: a lambda's invoke of runOperation, and runVectors as a method handle), beside the CLI's two that
#           the builder's bracket replaces; Harness is in the conformance key's harness code, so f2 cannot remove them (F31)
#   tmp     row 62's scan (walk14.py layout over /tmp after each check) against a store that another process left in /tmp: the
#           architect's own probes14.sh hit, ended by SIGKILL once its first store entry exists (as a run ended at a limit is), leaves
#           its scratch with stores in MemoCache's layout; the scan of /tmp is then red whatever the next check does; removed, clean
#           again (F32). RunCatalog's own scratch (mutate's) is made in /tmp the same way (java.io.tmpdir) and removed only in its
#           finally block
#   notes   N65: the listening pathname UNIX sockets of this container (row 60's "no such listener takes work"): counted from
#           /proc/net/unix, never connected to. N66: item 2 (f)'s "every result's serialization ... carries its own wall times" against
#           the code: two NOT_MODELED results of different methods serialize to the same bytes (millis 0 0, the one note Diff gives),
#           and a witness run's bytes carry no time at all (EvidenceJudge.write)
#   bash tests/fixtures/review/M5-mutdeep-f2/probes14r.sh <scratch: absent or empty> [r14 refs tmp rows notes]
# Every JVM runs in the foreground, one at a time. No Gradle, no Lean build, no mutant run. Every store is private (the scratch, or the
# architect's probe's own temporary directory, which the tmp section removes); nothing is written to ACHATES_CACHE or the checkout.
set -u
here=$(cd "$(dirname "$0")" && pwd); CO=$(cd "$here/../../../.." && pwd)
S=${1:?scratch directory}; shift
if [ -e "$S" ] && [ -n "$(ls -A "$S")" ]; then echo "the scratch directory must be absent or empty"; exit 2; fi
mkdir -p "$S/tmp" && S=$(cd "$S" && pwd)
secs=("$@"); [ ${#secs[@]} -eq 0 ] && secs=(r14 refs tmp rows notes)
R14=$CO/docs/notes/m5-mutdeep-f2-r14
JDK=/opt/java/openjdk; LIB=$CO/frontend/cli/build/install/achates/lib
bad=0
expect() { # expect <what> <wanted> <got>
  if [ "$2" = "$3" ]; then echo "   ok   $1: $3"; else echo "   BAD  $1: wanted $2, got $3"; bad=$((bad + 1)); fi
}
# layout <dir>: walk14.py's exact layout scan, its whole output read before its exit is judged
layout() { python3 "$R14/walk14.py" layout "$1" > "$S/layout.out" 2>&1; local x=$?; echo "$x $(grep -c 'entry' "$S/layout.out")"; }
cd "$CO" || exit 2

for sec in "${secs[@]}"; do case $sec in
r14)
  echo "== r14: probes14.sh, every section, against its record"
  bash "$R14/probes14.sh" > "$S/probes14.out" 2>&1; x=$?
  strip() { grep -vE 'host load|^   [0-9]+ s$|four listings of t0:|^# ' "$1" \
    | sed -E 's/[0-9]+ loose objects/<n> loose objects/; s/abi 6, [0-9]+ read grant/abi 6, <n> read grant/'; }
  expect "probes14.sh: exit; its last line" "0 probes14: 0 BAD" "$x $(tail -n 1 "$S/probes14.out")"
  expect "probes14.sh against probes14.out, line for line but loads, durations and counts" "same" \
    "$(diff <(strip "$R14/probes14.out") <(strip "$S/probes14.out") > "$S/r14.diff" && echo same || echo differs)"
  [ -s "$S/r14.diff" ] && sed 's/^/      /' "$S/r14.diff" ;;
refs)
  echo "== refs (F31): item 6 (b)'s listing of the bracketed calls, by refs14.py's reader"
  jars=(); for j in "$LIB"/*.jar; do unzip -l "$j" 2>/dev/null | grep -q ' achates/' && jars+=("$j"); done
  python3 -B - "$R14" "${jars[@]}" > "$S/brackets.out" <<'PY'
import sys
sys.path.insert(0, sys.argv[1])
import refs14
refs14.TARGETS = {("achates/conformance/Harness", "runOperation"), ("achates/conformance/Harness", "runVectors"),
                  ("achates/diff/Diff", "run"), ("achates/cli/EvidenceJudge", "run")}
for j in sys.argv[2:]:
    for line in refs14.listing(j, False):
        print(line)
PY
  awk -F'\t' '{ m = $3; sub(/\(.*/, "", m); split($5, t, "("); print "      " $1 " " $2 " " m " (" $4 "): " t[1] }' "$S/brackets.out"
  expect "P39's own reader and rule name which of the four targets" "EvidenceJudge.run" \
    "$(python3 -B -c 'import sys; sys.path.insert(0, sys.argv[1]); import refs14; print(" ".join(sorted(o.rsplit("/", 1)[1] + "." + n for o, n in refs14.TARGETS if (o, n) in {("achates/conformance/Harness", "runOperation"), ("achates/conformance/Harness", "runVectors"), ("achates/diff/Diff", "run"), ("achates/cli/EvidenceJudge", "run")})))' "$R14")"
  # item 6 (b): by an invoke instruction only, in the CLI's bracketing methods only (today's: the commands' and EvidenceJudge's own)
  refused() { awk -F'\t' '$4 != "invoke" || $2 !~ /^achates\/cli\// { print }' "$1"; }
  expect "references, in all; those item 6 (b)'s rule refuses" "9 4" "$(wc -l < "$S/brackets.out") $(refused "$S/brackets.out" | wc -l)"
  expect "of those refused, in the CLI's jar (the builder's bracket replaces them); in the hashed conformance jar" "2 2" \
    "$(refused "$S/brackets.out" | grep -c '^cli-') $(refused "$S/brackets.out" | grep -c '^conformance-')"
  expect "the hashed jar's two: Harness.run's lambda (an invoke) and its method reference (an indy argument handle)" \
    "lambda\$run\$1 invoke runOperation|run invokedynamic indy argument handle runVectors" \
    "$(refused "$S/brackets.out" | awk -F'\t' '$1 ~ /^conformance-/ { m = $3; sub(/\(.*/, "", m); split($5, t, "("); n = t[1]; sub(/.*\./, "", n); print m " " $4 " " n }' | sort | paste -sd '|')"
  expect "Harness's own bytes in every conformance key (its harness code), so f2 cannot change them" 1 \
    "$(grep -c 'this.harnessCode = Hashes.code(Harness.class' "$CO/frontend/conformance/src/main/java/achates/conformance/Harness.java")" ;;
tmp)
  echo "== tmp (F32): row 62's scan of /tmp, with a store that another process left there"
  layout /tmp > /dev/null; before=$(ls -d /tmp/r14-probes.* 2>/dev/null | sort)
  expect "the scan of /tmp before (exit, entries)" "0 0" "$(layout /tmp)"
  ( setsid bash "$R14/probes14.sh" hit > "$S/killed.out" 2>&1 & echo $! > "$S/killed.pid"; wait ) 2> /dev/null &
  for i in $(seq 1 600); do [ -s "$S/killed.pid" ] && break; sleep 0.1; done; pid=$(cat "$S/killed.pid")
  made=""; for i in $(seq 1 600); do
    made=$(comm -13 <(echo "$before") <(ls -d /tmp/r14-probes.* 2>/dev/null | sort) | head -n 1)
    [ -n "$made" ] && [ "$(python3 "$R14/walk14.py" layout "$made" > /dev/null 2>&1; echo $?)" = 1 ] && break; sleep 0.1; done
  kill -KILL -- "-$pid" 2>/dev/null; wait
  for i in $(seq 1 50); do pgrep -g "$pid" > /dev/null || break; sleep 0.1; done
  echo "   the probe's process group, killed when its first store entry existed; left: $(pgrep -g "$pid" | wc -l) process(es)"
  expect "its scratch is left in /tmp (no trap runs on SIGKILL)" yes "$([ -n "$made" ] && [ -d "$made" ] && echo yes || echo no)"
  r=$(layout /tmp); expect "the scan of /tmp after it, as row 62 runs it after a check that kept nothing there: exit" 1 "${r%% *}"
  echo "   entries found: ${r#* }, e.g. $(grep -m1 entry "$S/layout.out" | sed -E 's#^ *entry +##; s#^r14-probes\.[^/]+#r14-probes.<x>#; s#[0-9a-f]{62} *$#<62 hex>#')"
  [ -n "$made" ] && case $made in /tmp/r14-probes.*) python3 -c 'import os, shutil, stat, sys
for d, ds, fs in os.walk(sys.argv[1]):
    os.chmod(d, stat.S_IRWXU)
shutil.rmtree(sys.argv[1])' "$made" ;; esac
  expect "the scan of /tmp once that scratch is removed (exit, entries)" "0 0" "$(layout /tmp)"
  expect "RunCatalog makes its scratch (the mutants' stores) in java.io.tmpdir and removes it only in a finally block" "1 1" \
    "$(grep -c 'scratch = Files.createTempDirectory("achates-mutants-");' "$CO/mutation/RunCatalog.java") $(grep -c 'if (ownsScratch && !keep && Files.isDirectory(scratch)) try {' "$CO/mutation/RunCatalog.java")" ;;
rows)
  echo "== rows (F33): row 57's cost, against the readers of a store's modes and times"
  mkdir -p "$S/rows/cls" "$S/rows/store"
  "$JDK/bin/javac" -nowarn -d "$S/rows/cls" -cp "$LIB/*" "$here/tools/Rows14.java" || { echo "   BAD  Rows14 does not compile"; bad=$((bad + 1)); }
  "$JDK/bin/java" -XX:ActiveProcessorCount=1 -cp "$S/rows/cls:$LIB/*" achates.cli.Rows14 "$S/rows/store" > "$S/rows.out" 2>&1; x=$?
  sed 's/^/   /' "$S/rows.out"
  expect "Rows14: exit" 0 "$x"
  expect "an extraction entry whose mode forbids reading: this run, and every next run (no error, never healed)" \
    "this run miss; kept again, the next run miss; the entry still there, mode ---------" \
    "$(sed -n 's/^extract, mode 000: //p' "$S/rows.out")"
  expect "a differential result's entry, the same: an error, as row 57 says" "error UncheckedIOException" \
    "$(sed -n 's/^diff, mode 000: MemoCache.get (Diff.runMethod.s lookup, outside its try): //p' "$S/rows.out")"
  # the gate's own reader of a store's times: install_cli removes install records older than 14 days by their mtime (gate.sh)
  line=$(grep -m1 -- '-mtime +14 -exec rm -rf {} +' "$CO/scripts/gate.sh" | sed -E 's/^ +//; s/ +# .*$//')
  expect "the gate's line that reads the store's times" 'find "$(dirname "$dir")" -mindepth 1 -maxdepth 1 -mtime +14 -exec rm -rf {} + 2>/dev/null' "$line"
  I=$S/rows/store/gate/install; mkdir -p "$I/kept" "$I/touched"; dir=$I/current
  touch -d '20 days ago' "$I/touched"; eval "$line"
  expect "two install records of one age, one's mtime set back (no right for it at ABI 6): after the gate's line, the records left" "kept" \
    "$(ls "$I" | paste -sd ' ')" ;;
notes)
  echo "== notes"
  n=$(awk 'NR > 1 && $4 == "00010000" && $8 != "" && $8 !~ /^@/' /proc/net/unix | wc -l)
  echo "   N65: listening pathname UNIX sockets in this container (/proc/net/unix, flag __SO_ACCEPTCON): $n; their directories: $(awk 'NR > 1 && $4 == "00010000" && $8 != "" && $8 !~ /^@/ { sub(/[^/]*$/, "", $8); print $8 }' /proc/net/unix | sort -u | paste -sd ' ')"
  note=$(sed -n 's/.*return MethodResult.notModeled(name, methodId, "\(.*\)");/\1/p' "$CO/frontend/diff/src/main/java/achates/diff/Diff.java")
  mkdir -p "$S/n66"; cat > "$S/n66/N66.java" <<'J'
import achates.diff.MethodResult;
public class N66 {
  public static void main(String[] a) {
    byte[] x = MethodResult.notModeled("javac/java/spec/A", "A#f(I)I", a[0]).serialize();
    byte[] y = MethodResult.notModeled("ecj/java/tricky/B", "B#g(J)J", a[0]).serialize();
    System.out.println(java.util.Arrays.equals(x, y) + " " + new String(x).lines().filter(l -> l.startsWith("millis")).findFirst().orElse("?"));
  }
}
J
  r=$("$JDK/bin/java" -XX:ActiveProcessorCount=1 -cp "$LIB/*" "$S/n66/N66.java" "$note" 2>&1)
  expect "N66: two NOT_MODELED results of different methods and units, with Diff's one note: the same bytes; their millis line" \
    "true millis	0	0" "$r"
  expect "N66: EvidenceJudge.write's lines (a witness run's bytes): failure, value, seen; no time" "0" \
    "$(sed -n '/private static byte\[\] write(MonitorRun.Result r)/,/^    }/p' "$CO/frontend/cli/src/main/java/achates/cli/EvidenceJudge.java" | grep -ciE 'millis|nano|time')" ;;
*) echo "unknown section $sec"; exit 2 ;;
esac; done
echo "probes14r: $bad BAD"
exit $((bad > 0))

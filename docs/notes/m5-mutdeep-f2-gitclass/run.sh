#!/usr/bin/env bash
# The thirteenth note's probe: re-judge the four retained records of the series on 582a41c3 (base T, T1, Pi, T2)
# by the head's TestReads.kind and by Γ1, then Z4 (CompareTestReads, unchanged) on Γ1's results. Reads only;
# its scratch is build/arch-gitclass-probe. Run from the checkout's root. PROBE_PATH_ENTRY: the builder's run had
# one more PATH entry (a session directory beneath /home/agent); give it to reproduce the recorded counts.
set -euo pipefail
S=docs/notes/m5-mutdeep-f2-domain-data/j10-Pi/series; E=docs/notes/m5-mutdeep-f2-gitclass; D=build/arch-gitclass-probe
[ ! -e "$D" ] || { echo "STOP: $D exists" >&2; exit 2; }
root="$(pwd)"
# The check of this checkout before Lake or Lean starts here (scripts/lake.sh --check; decision "M8-T5b", round 11): the first command of the file.
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
mkdir -p "$D/src" "$D/classes"
cp mutation/TestReads.java mutation/TraceRecord.java mutation/NativeDomain.java mutation/TraceKinds.java mutation/CompareTestReads.java "$E/Probe.java" "$D/src/"
python3 "$E/patch.py" mutation/TestReads.java "$D/src/TestReadsG.java"
java_home=$(dirname "$(dirname "$(readlink -f "$(command -v java)")")")
"$java_home/bin/javac" --enable-preview --release 21 -d "$D/classes" "$D"/src/*.java 2>&1 | grep -v '^Note:' || true
prefix=$(cd lean && lean --print-prefix)
gitdir=$(git rev-parse --path-format=absolute --git-dir); common=$(git rev-parse --path-format=absolute --git-common-dir)
store=$(sed -n '1s#^store-listing/1\tfile://##p' "$S/base/store.start.tsv")
for r in base T1 Pi T2; do
  mkdir -p "$D/runs/$r"; zcat "$S/$r/opens.tsv.gz" > "$D/runs/$r/opens.tsv"; zcat "$S/$r/gradle.log.gz" > "$D/runs/$r/gradle.log"
  echo "== $r"
  PATH=${PROBE_PATH_ENTRY:+$PROBE_PATH_ENTRY:}$PATH "$java_home/bin/java" --enable-preview --enable-native-access=ALL-UNNAMED -cp "$D/classes" Probe \
    "$D/runs/$r" "$(pwd -P)" "$java_home" "$prefix" "${GRADLE_USER_HOME:-/cache/gradle}" "$store" "$(cat "$S/$r/scratch.txt")" "$gitdir" "$common" "$S/$r/result.tsv" \
    | grep -v '^  head\|^  rule'
  rm "$D/runs/$r/opens.tsv"
done
for r in T1 Pi T2; do
  echo "== Z4 $r, Γ1's results"; "$java_home/bin/java" -cp "$D/classes" CompareTestReads "$D/runs/base/result-gamma1.tsv" "$S/base/store.start.tsv" "$S/base/store.end.tsv" \
    "$D/runs/$r/result-gamma1.tsv" "$S/$r/store.start.tsv" "$S/$r/store.end.tsv" "$S/$r/expected.tsv" && echo "exit 0" || echo "exit $?"
  echo "== Z4 $r, the recorded results"; "$java_home/bin/java" -cp "$D/classes" CompareTestReads "$S/base/result.tsv" "$S/base/store.start.tsv" "$S/base/store.end.tsv" \
    "$S/$r/result.tsv" "$S/$r/store.start.tsv" "$S/$r/store.end.tsv" "$S/$r/expected.tsv" && echo "exit 0" || echo "exit $?"
done

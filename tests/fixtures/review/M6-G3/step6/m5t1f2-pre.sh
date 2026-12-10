#!/usr/bin/env bash
# M6-G3, the reviewer's step on the sets (section 8, review/M5-T1-f2): step 0's r3/m5t1f2.sh turned round on the branch, where UD1 is
# the product's reader. "control" is the reader before UD1 (ClassFiles.java of fbc3c8e6, compiled into <pre classes dir>) first on the
# class path, "ud1" the branch's own; every mutant counted "stopped under another rule" is read by r3's tools/cut.py.
# Not that set's run.sh and not a record of it: a scratch copy of its tools in which every mutant counted as "stopped under
# another rule than the second reading's first" is printed (not only the first three) and written to <work>/other/<n>.class, then
# tools/cut.py reads each one: is the second reading's first CF1 entry an entry cut inside a character (ASM 9.10.1's rule)?
#   m5t1f2-pre.sh <repo root> <scratch under build/> <pre classes dir> [--deep]
set -u
root="$(cd "$1" && pwd)"; mkdir -p "$2"; s="$(cd "$2" && pwd -P)"; ud1="$3"; deep="${4:-}"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/../step0/r3" && pwd)"
lib="$root/frontend/cli/build/install/achates/lib"
jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
mkdir -p "$s/src" "$s/cls"
cp "$root"/tests/fixtures/review/M5-T1-f2/tools/*.java "$s/src/"
python3 - "$s/src/Probe1f2.java" <<'PY'
import sys
p = sys.argv[1]; t = open(p).read()
old = """                if (tally[4] <= 3) {
                    System.out.println("note mutation " + what + ": the second reading's first is " + v + ", the product stops: " + p);"""
new = """                if (true) {
                    if (OTHER != null) try { java.nio.file.Path o = OTHER.resolve(tally[4] + ".class"); java.nio.file.Files.createDirectories(OTHER); java.nio.file.Files.write(o, m); } catch (java.io.IOException z) { throw new java.io.UncheckedIOException(z); }
                    System.out.println("note mutation #" + tally[4] + " " + what + ": the second reading's first is " + v + ", the product stops: " + p);"""
assert t.count(old) == 1, "anchor"
t = t.replace(old, new)
anchor = "    private static boolean deep;"
assert t.count(anchor) == 1
t = t.replace(anchor, anchor + "\n    static java.nio.file.Path OTHER = System.getenv(\"G3_OTHER\") == null ? null : java.nio.file.Path.of(System.getenv(\"G3_OTHER\"));")
open(p, "w").write(t)
PY
javac -J-XX:ActiveProcessorCount=1 -nowarn -proc:none -cp "$lib/*" -d "$s/cls" "$s"/src/*.java || exit 1
for v in control ud1; do
  pc=""; [ "$v" = control ] && pc="$ud1:"
  mkdir -p "$s/$v$deep"
  start=$(date +%s)
  G3_OTHER="$s/$v$deep/other" java "${jvm[@]}" -Xmx1g -Xss16m -cp "$pc$s/cls:$lib/*" review.Probe1f2 "$root" "$s/$v$deep/work" $deep > "$s/$v$deep/probe.txt" 2>&1
  x=$?
  echo "$v $deep: exit $x, $(( $(date +%s) - start )) s wall, ok $(grep -c '^ok ' "$s/$v$deep/probe.txt"), FAIL $(grep -c '^FAIL' "$s/$v$deep/probe.txt"), notes $(grep -c '^note mutation #' "$s/$v$deep/probe.txt")"
  grep '^mutations: ' "$s/$v$deep/work/summary.txt"
done
pin="$root/tests/fixtures/review/M5-T1-f2/expected/summary.txt"; [ -n "$deep" ] && pin="$root/tests/fixtures/review/M5-T1-f2/expected/summary-deep.txt"
echo "-- control vs the pin (no line should differ):"; diff "$pin" "$s/control$deep/work/summary.txt" && echo "   same"
echo "-- UD1 vs the pin (the lines UD1 moves):"; diff "$pin" "$s/ud1$deep/work/summary.txt"
echo "-- every 'another rule' mutant, read (tools/cut.py):"
python3 "$here/tools/cut.py" "$s/control$deep" "$s/ud1$deep"

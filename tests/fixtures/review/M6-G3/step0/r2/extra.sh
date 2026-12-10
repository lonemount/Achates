#!/usr/bin/env bash
# M6-G3, reviewer step 0, round 2: the probes behind findings F1 to F3 and observation O1 (docs/reviews/M6-G3.md), beside probe2.sh.
# Not a review set: no run.sh, not in the gate.
#   tests/fixtures/review/M6-G3/step0/r2/extra.sh <repo root> <scratch dir under the repo> <probe2.sh's scratch dir>
# Needs probe2.sh run first (its cases and its UD1 plant), the pinned JDK 21, python3 and the CLI's install. About 30 s.
#  1. F1: a class named module-info that breaks a rule, in a fixture unit's build directory: `fixtures dump` on a scratch root with the
#     install; `achates extract` and `achates scan` over probe2's x-module-* class paths;
#  2. F1: a legal module descriptor in a unit's class set: MonitorRun (tools/extra/Mod.java), as EvidenceJudge passes every class of
#     the build directory; HotSpot on a CONSTANT_Module outside a module descriptor (tools/extra/Tag.java);
#  3. F2: review/M5-T1-f2's tools/Probe1f2.java (that set's own judge, compiled here), on the control and with probe2's UD1 copy first
#     on the class path: its summary against that set's expected/summary.txt;
#  4. O1: HotSpot on a class loader whose loadClass throws a RuntimeException, or a ClassNotFoundException with a cause, at define and
#     at link (tools/extra/Wrap.java): which failures come back inside a LinkageError.
set -u
root="$(cd "${1:?usage: extra.sh <repo root> <scratch> <probe2 scratch>}" && pwd)"
mkdir -p "${2:?usage}"
s="$(cd "$2" && pwd -P)"
p2="$(cd "${3:?usage}" && pwd -P)"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
lib="$root/frontend/cli/build/install/achates/lib"
jvm=(-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -Xss16m)
jc=(javac -J-XX:ActiveProcessorCount=1 -nowarn -proc:none)
export ACHATES_NO_REBUILD=1
[ -d "$p2/cases/x-module-info-cf2" ] && [ -f "$p2/ud1/achates/lift/ClassFiles.class" ] || { echo "extra.sh: run probe2.sh first" >&2; exit 2; }

echo "== 1. F1: a broken module-info"
r="$s/root"; mkdir -p "$r/tests/fixtures/java/spec"; cp "$root/versions.toml" "$r/"; printf '# scratch\n' > "$r/STATUS.md"
{ printf '// achates-%s\n' fixture
  printf '// source: jvm-spec\n// feature: Plain\n// compilers: assembler\n// milestone: M3\n// verdict: ACCEPT\n// evidence: diff+monitor\n\n'
  printf '.class spec/Plain 52\n.method public static f ()I\n  iconst_1\n  ireturn\n.end\n'
} > "$r/tests/fixtures/java/spec/Plain.asm"
java "${jvm[@]}" -cp "$lib/*" achates.cli.Main fixtures build --root "$r" --milestone M6 --out "$r/build/fx" > "$r/build.log" 2>&1 || { echo "FAIL fixtures build"; cat "$r/build.log"; }
unit="$r/build/fx/assembler/java/spec/Plain"
for v in without with; do
  [ "$v" = with ] && cp "$p2/cases/x-module-info-cf2/cp/module-info.class" "$unit/"
  java "${jvm[@]}" -cp "$lib/*" achates.cli.Main fixtures dump --root "$r" --milestone M6 --built "$r/build/fx" --generated 1 --gen-chunk 1 \
    --out "$r/dump-$v" > "$r/dump-$v.log" 2>&1; x=$?
  echo "fixtures dump, $v the broken module-info.class in the unit's directory: exit $x; $(grep -m1 -E 'pipeline aborted|document\(s\)' "$r/dump-$v.log")"
done
grep -m3 '^Caused by' "$r/dump-with.log" | sed 's/^/   /'
for c in x-module-info-cf2 x-p-module-info-cf2 x-module-descriptor-53-cf4; do
  java "${jvm[@]}" -cp "$lib/*" achates.cli.Main extract --classpath "$p2/cases/$c/cp" --compiler assembler --closure --entry 'p.Entry#f()I' \
    --out "$s/x/$c.json" > /dev/null 2> "$s/$c.err"; x=$?
  java "${jvm[@]}" -cp "$lib/*" achates.cli.Main scan --classpath "$p2/cases/$c/cp" --compiler assembler --all --json "$s/$c-scan.json" > /dev/null 2>&1; y=$?
  echo "$c: extract exit $x ($(grep -m1 -o 'pipeline aborted' "$s/$c.err"); innermost: $(grep '^Caused by' "$s/$c.err" | tail -1 | cut -c1-150)); scan exit $y"
done

echo "== 2. F1: a legal module descriptor beside a fixture class, and CONSTANT_Module outside one"
mkdir -p "$s/cls" "$s/mod/p"
"${jc[@]}" -cp "$lib/*" -d "$s/cls" "$here/tools/extra/Mod.java" "$here/tools/extra/Wrap.java" "$here/tools/Raw2.java" "$here/tools/extra/Tag.java" || exit 1
java "${jvm[@]}" -cp "$s/cls:$lib/*" Mod "$s/mod"
java "${jvm[@]}" -cp "$s/cls" review.Tag

echo "== 3. F2: review/M5-T1-f2's Probe1f2, control and UD1"
t="$root/tests/fixtures/review/M5-T1-f2"
mkdir -p "$s/t1f2/cls"
"${jc[@]}" -cp "$lib/*" -d "$s/t1f2/cls" "$t"/tools/*.java || exit 1
for v in control ud1; do
  pc=""; [ "$v" = ud1 ] && pc="$p2/ud1:"
  mkdir -p "$s/t1f2/work-$v"
  java -XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -Xmx1g -Xss16m -cp "$pc$s/t1f2/cls:$lib/*" \
    review.Probe1f2 "$root" "$s/t1f2/work-$v" > "$s/t1f2/probe-$v.txt" 2>&1; x=$?
  echo "$v: exit $x, $(grep -c '^ok ' "$s/t1f2/probe-$v.txt") ok, $(grep -c '^FAIL' "$s/t1f2/probe-$v.txt") FAIL, $(grep -c '^note mutation' "$s/t1f2/probe-$v.txt") note line(s)"
  if diff -u "$t/expected/summary.txt" "$s/t1f2/work-$v/summary.txt" > "$s/t1f2/summary-$v.diff"; then echo "   the summary is expected/summary.txt"
  else echo "   the summary differs from expected/summary.txt:"; grep '^[-+]m' "$s/t1f2/summary-$v.diff" | sed 's/^/   /'; fi
done
grep '^note mutation' "$s/t1f2/probe-control.txt" | cut -c1-230 | sed 's/^/   control: /'

echo "== 4. O1: which loader failures HotSpot wraps in a LinkageError"
java "${jvm[@]}" -cp "$s/cls:$lib/*" Wrap

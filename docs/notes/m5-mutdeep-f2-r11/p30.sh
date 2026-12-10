#!/usr/bin/env bash
# P30 (architect, 2026-10-12; decision "M5-mutdeep-f2, round 11's form", item 2 (b)): KeepCode11.java on four pairs.
#   (1) main's CLI sources against this branch's (git archive of each, compiled alike by javac against the install's other jars): exit 0, M
#       found by rule is EvidenceJudge's run, read and write;
#   (2) the install against itself: exit 0;
#   (3) the install against B8, the reviewer's F20 plant (EvidenceJudge's "did not finish" -> "did not finish!", so a witness that did not
#       finish is kept; tests/fixtures/review/M5-mutdeep-f2/tools/Plant10.java): exit 1, naming EvidenceJudge.run;
#   (4) the install against a plant of a judgement's words outside M ("the differential has no result for it", in check): exit 0.
# Writes only under a new temporary directory; runs no Gradle and no suite. From the worktree's root: bash docs/notes/m5-mutdeep-f2-r11/p30.sh
set -u
co=$PWD; L=$co/frontend/cli/build/install/achates/lib; t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
ACP="$L/asm-9.10.1.jar:$L/asm-tree-9.10.1.jar:$L/asm-util-9.10.1.jar"; K=$co/docs/notes/m5-mutdeep-f2-r11/KeepCode11.java
CP=$(ls "$L"/*.jar | grep -v '/cli-[^/]*\.jar$' | tr '\n' ':')
for w in main HEAD; do
  mkdir -p "$t/src-$w" "$t/cls-$w" "$t/$w/lib"
  git -C "$co" archive "$w" frontend/cli/src/main | tar -x -C "$t/src-$w"
  javac -nowarn -encoding UTF-8 -proc:none -d "$t/cls-$w" -cp "$CP" $(find "$t/src-$w/frontend/cli/src/main/java" -name '*.java') 2>&1 | grep -v '^Note:'
  (cd "$t/cls-$w" && jar cf "$t/$w/lib/cli-0.1.0.jar" .)
done
mkdir -p "$t/B8/lib" "$t/B9/lib"
java --class-path "$L/asm-9.10.1.jar" "$co/tests/fixtures/review/M5-mutdeep-f2/tools/Plant10.java" ldc "$L/cli-0.1.0.jar" "$t/B8/lib/cli-0.1.0.jar" achates/cli/EvidenceJudge.class 'did not finish' 'did not finish!'
java --class-path "$L/asm-9.10.1.jar" "$co/tests/fixtures/review/M5-mutdeep-f2/tools/Plant10.java" ldc "$L/cli-0.1.0.jar" "$t/B9/lib/cli-0.1.0.jar" achates/cli/EvidenceJudge.class 'the differential has no result for it' 'the differential has no result for it!'
bad=0
run() { # run <label> <wanted exit> <A lib> <B lib>
  echo "== $1"
  java --class-path "$ACP" "$K" "$3" "$4" "$co" | sed 's/^/   /'; local x=${PIPESTATUS[0]}
  if [ "$x" = "$2" ]; then echo "   ok   exit $x"; else echo "   BAD  exit $x, wanted $2"; bad=$((bad + 1)); fi
}
run "(1) main's CLI sources against this branch's, compiled alike" 0 "$t/main/lib" "$t/HEAD/lib"
run "(2) the install against itself" 0 "$L" "$L"
run "(3) B8: a witness that did not finish is kept" 1 "$L" "$t/B8/lib"
run "(4) a judgement's words outside M" 0 "$L" "$t/B9/lib"
echo "== $bad unexpected"
exit $((bad > 0))

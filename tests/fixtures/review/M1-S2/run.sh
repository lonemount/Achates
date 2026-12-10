#!/usr/bin/env bash
# Reviewer fixtures for M1-S2 (the goldens of the four M1-S1 review fixtures, commit 9d6931a). Usage, from anywhere:
#   tests/fixtures/review/M1-S2/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist before M3; the gate runs this script (scripts/gate.sh,
# review_fixtures). Needs what tests/fixtures/review/M1-S1/run.sh needs (java, javac, the pinned ASM jars). About 10 s.
#
# Two checks, both with the M1-S1 reviewer's judge (tests/fixtures/review/M1-S1/tools: Relift from docs/ir-spec.md, Canon
# from the M1-T1a review, Reemit from docs/naming.md) restricted to DivKept, LeanNames, DeepBool and Mixed:
#   1. the four goldens exist and pass the judge: "4 fixtures judged, 0 of them without an M1 record (heads only), 0 without goldens, 2 methods of M2 outside this reader,
#      0 failures" (the two methods are Mixed's viaHelper, a call lifted by M2 since M2-T2c, whose callee's record is judged, and Mixed's inst,
#      an instance method of a leaf value class that M4 lifts since M4-T2a: L30, its `this` a class type, outside the M1 reader). The M1-S1 script
#      only lists a fixture whose golden is missing; from M1-S2 on, a missing or wrong golden of these four fails here.
#   2. the judge is not vacuous on them: in a scratch copy, one planted error per fixture (a dropped check.divisor in
#      DivKept's IR, an iadd written as isub in LeanNames' Funs.lean, an ixor written as ior in DeepBool's IR, a wrong
#      constant in the record of Mixed's closure callee Helper#twice, since M2-T2c: the record is read like any M1 method)
#      must make the judge fail that fixture and exit non-zero.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
s1="$here/../M1-S1"
fixtures="DeepBool DivKept LeanNames Mixed"

for t in java javac; do
  command -v "$t" > /dev/null || { echo "M1-S2 review: FAIL $t is not on PATH" >&2; exit 1; }
done
canon="$here/../M1-T1a/tools/Canon.java"
[ -f "$canon" ] || { echo "M1-S2 review: FAIL the M1-T1a reviewer's Canon.java is missing ($canon)" >&2; exit 1; }
[ -f "$s1/tools/Goldens.java" ] || { echo "M1-S2 review: FAIL the M1-S1 reviewer's judge is missing ($s1/tools)" >&2; exit 1; }
reserved="$root/frontend/emit/src/main/resources/achates/emit/lean-reserved.txt"
[ -f "$reserved" ] || { echo "M1-S2 review: FAIL the emitter's token list is missing ($reserved)" >&2; exit 1; }

# The pinned ASM jars, found as the M1-S1 script finds them.
version() { sed -n "s/^$1 = \"\([^\"]*\)\".*/\1/p" "$root/gradle/libs.versions.toml" | head -1; }
asm="$(version asm)"
[ -n "$asm" ] || { echo "M1-S2 review: FAIL no asm version in gradle/libs.versions.toml" >&2; exit 1; }
caches=""
for c in "${GRADLE_USER_HOME:-}/caches" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:-}/caches" "$root/.gradle-user/caches" "$HOME/.gradle/caches"; do
  case "$c" in /caches|"") continue ;; esac
  [ -d "$c/modules-2/files-2.1" ] && caches="$caches $c/modules-2/files-2.1"
done
jar() {
  for c in $caches; do f="$(find "$c/org.ow2.asm/$1" -name "$1-$asm.jar" 2>/dev/null | head -1)"; [ -n "$f" ] && { echo "$f"; return; }; done
  f="$root/frontend/cli/build/install/achates/lib/$1-$asm.jar"; [ -f "$f" ] && echo "$f"
}
cp=""
for m in asm asm-tree asm-util; do
  j="$(jar "$m")"; [ -n "$j" ] || { echo "M1-S2 review: FAIL $m-$asm.jar is in no Gradle cache ($caches) and not in the CLI's install" >&2; exit 1; }
  cp="$cp${cp:+:}$j"
done

javac -cp "$cp" -d "$tmp/tools" "$s1"/tools/*.java "$canon" > "$tmp/javac.txt" 2>&1 \
  || { echo "M1-S2 review: FAIL the M1-S1 tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }

fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

# 1. the four goldens, as committed
args=""
for f in $fixtures; do args="$args $root/tests/fixtures/review/M1-S1/$f.java"; done
java -cp "$cp:$tmp/tools" Goldens "$root" "$tmp/work" "$reserved" $args > "$tmp/real.txt" 2>&1
rc=$?
summary="$(grep ' fixtures judged, ' "$tmp/real.txt")"
if [ "$rc" = 0 ] && [ "$summary" = "4 fixtures judged, 0 of them without an M1 record (heads only), 0 without goldens, 2 methods of M2 outside this reader, 0 failures" ]; then
  echo "ok   the four M1-S1 fixtures have goldens and pass the judge ($(grep -c '^ok   ' "$tmp/real.txt") checks)"
else
  grep -v '^ok   ' "$tmp/real.txt"
  fail "the four M1-S1 fixtures' goldens: exit $rc, '$summary' (wanted '4 fixtures judged, 0 of them without an M1 record (heads only), 0 without goldens, 2 methods of M2 outside this reader, 0 failures': Mixed's viaHelper is the M2 lifter's since M2-T2c, Mixed's inst M4's since M4-T2a)"
fi

# 2. one planted error per golden, in a copy
copy="$tmp/planted"
mkdir -p "$copy/tests/fixtures/review/M1-S1" "$copy/tests/fixtures/expected/ir/javac/review/M1-S1" "$copy/tests/fixtures/expected/lean/javac/review/M1-S1"
for f in $fixtures; do
  cp "$root/tests/fixtures/review/M1-S1/$f.java" "$copy/tests/fixtures/review/M1-S1/"
  cp "$root/tests/fixtures/expected/ir/javac/review/M1-S1/$f.ir.json" "$copy/tests/fixtures/expected/ir/javac/review/M1-S1/"
  cp -r "$root/tests/fixtures/expected/lean/javac/review/M1-S1/$f" "$copy/tests/fixtures/expected/lean/javac/review/M1-S1/"
done
ir="$copy/tests/fixtures/expected/ir/javac/review/M1-S1"
lean="$copy/tests/fixtures/expected/lean/javac/review/M1-S1"
plant() {   # <file> <sed script> <what>: apply, and require that the file changed
  before="$(cksum < "$1")"; sed -i "$2" "$1"
  [ "$before" != "$(cksum < "$1")" ] || fail "could not plant $3 in ${1##*/}: the pattern is gone"
}
plant "$ir/DivKept.ir.json"      '0,/"k":"check.divisor"/{/"k":"check.divisor"/d}' "a dropped check.divisor"
plant "$lean/LeanNames/Funs.lean" '0,/Java\.iadd/s/Java\.iadd/Java.isub/'          "iadd as isub"
plant "$ir/DeepBool.ir.json"     '0,/"ixor"/s/"ixor"/"ior"/'                       "ixor as ior"
plant "$ir/Mixed.ir.json"        '0,/"value":"2"/s/"value":"2"/"value":"3"/'      "a wrong constant in the closure's callee Helper#twice"
args=""
for f in $fixtures; do args="$args $copy/tests/fixtures/review/M1-S1/$f.java"; done
java -cp "$cp:$tmp/tools" Goldens "$copy" "$tmp/work2" "$reserved" $args > "$tmp/planted.txt" 2>&1
rc=$?
[ "$rc" != 0 ] || fail "the judge exits 0 on the four planted goldens"
for f in $fixtures; do
  n="$(grep -c "^FAIL review/M1-S1/$f.java" "$tmp/planted.txt")"
  if [ "$n" -gt 0 ]; then echo "ok   planted error in $f: the judge reports it ($n line(s))"
  else fail "planted error in $f: the judge does not report it"; grep -v '^ok   ' "$tmp/planted.txt"; fi
done

echo "M1-S2 review: $fails failed"
if [ "$fails" = 0 ]; then echo "M1-S2 review fixtures: all ok"; else echo "M1-S2 review fixtures: FAILED" >&2; exit 1; fi

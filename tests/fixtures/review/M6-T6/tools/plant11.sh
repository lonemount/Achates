#!/usr/bin/env bash
# Review M6-T6, the re-pin of R11 after main's a7fe2ce44 (docs/reviews/M6-T6.md, "R11 re-pinned after main's a7fe2ce44"): plants in
# the generator's m1 to m5 recipes, read by step 6 of run.sh. They show that the re-pin did not loosen R11. By hand only; run.sh and
# the gate do not run it. Usage:
#   tests/fixtures/review/M6-T6/tools/plant11.sh <repo root> <scratch dir that does not exist yet> [<plant>...]   (default: all)
# Each plant makes one edit to a copy of the root's generator/src/main/java and compiles it against the install's other jars into a
# generator jar. A stand-in root gets that jar in its install's lib, with links to every other jar; bin/ and docs/ are links to the real
# root's, so `bin/achates` runs the real install. Step 6 (tools/Pin6.java r11, in-process on the lib) reads the planted generator;
# the other steps read the real one. For each plant, run.sh runs once on the stand-in root, and Pin6 r11 runs once on its own, against
# expected/r11.tsv, to count the rows that moved.
#   none         no edit: the branch's sources. run.sh all ok; no row moves.
#   m6-stream    M6Programs' stream "kotlin6:" -> "kotlin6p:" (m6 only): run.sh all ok; no row moves (R11 reads m1 to m5).
#   m1-stream    ProgramGenerator's stream "program:" -> "program1:".
#   m2-stream    M2Programs' stream "program2:" -> "program2p:".
#   m3-stream    M3Programs' stream "program3:" -> "program3p:".
#   m4-stream    M4Programs' stream "objects4:" -> "objects4p:".
#   m4-near-java NearMissPrograms' Java null-elements form `return null;` -> `return (int[]) null;` (rows that were not re-pinned).
#   m4-near-kt   NearMissPrograms' Kotlin null-elements form back to the one before a7fe2ce44, `fun probe(): IntArray? = null`
#                (the re-pinned rows hold a7fe2ce44's forms).
#   m5-copyof    M5Programs' Java jdkCopyNegative `copyOf(a, -1)` -> `copyOf(a, -2)`.
# Every plant from m1-stream to m5-copyof must move a row of its own feature set and make run.sh fail at exactly one line, R11's.
set -u
root="$(cd "$1" && pwd)"
only=("${@:3}")
mkdir "$2" || { echo "plant11: $2 must not exist" >&2; exit 2; }
out="$(cd "$2" && pwd)"
set_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
lib="$root/frontend/cli/build/install/achates/lib"
genjar="$(ls "$lib"/generator-[0-9]*.jar | head -1)"
cp="$(ls "$lib"/*.jar | grep -v '/generator-[^/]*\.jar$' | tr '\n' :)"
R11='FAIL R11: an earlier feature set'"'"'s output moved'
mkdir -p "$out/pin6"
javac --release 21 -nowarn -cp "$lib/*" -d "$out/pin6" "$set_dir/tools/Pin6.java" || exit 2
fails=0
plant() { # <name> <file under achates/gen> <old text, exactly once> <new text> <feature set that must move, or "-">
  local name="$1" file="$2" old="$3" new="$4" want="$5" d="$out/$1" moved sets
  [ ${#only[@]} = 0 ] || [[ " ${only[*]} " == *" $name "* ]] || return 0
  mkdir -p "$d/src" "$d/cls" "$d/root/bin" "$d/root/frontend/cli/build/install/achates/lib"
  cp -R "$root/generator/src/main/java/." "$d/src/"
  if [ -n "$file" ]; then
    python3 - "$d/src/achates/gen/$file" "$old" "$new" <<'PY' || { echo "FAIL $name: the edit does not apply"; fails=$((fails + 1)); return; }
import sys
p, old, new = sys.argv[1:]
s = open(p, encoding="utf-8").read()
if s.count(old) != 1: sys.exit(f"{p}: {s.count(old)} occurrences of {old!r}")
open(p, "w", encoding="utf-8").write(s.replace(old, new))
PY
  fi
  javac --release 21 -nowarn -cp "$cp" -d "$d/cls" $(find "$d/src" -name '*.java') > "$d/javac.log" 2>&1 \
    || { cat "$d/javac.log"; echo "FAIL $name: the planted generator does not compile"; fails=$((fails + 1)); return; }
  (cd "$d/cls" && jar --create --file "$d/root/frontend/cli/build/install/achates/lib/$(basename "$genjar")" .)
  for j in "$lib"/*.jar; do [ "$j" = "$genjar" ] || ln -s "$j" "$d/root/frontend/cli/build/install/achates/lib/"; done
  ln -s "$root/bin/achates" "$d/root/bin/achates"
  ln -s "$root/docs" "$d/root/docs"
  java -XX:ActiveProcessorCount=1 -cp "$out/pin6:$d/root/frontend/cli/build/install/achates/lib/*" review.Pin6 r11 > "$d/r11.tsv" 2> "$d/r11.err"
  moved="$(diff "$set_dir/expected/r11.tsv" "$d/r11.tsv" | grep -c '^>')"
  sets="$(diff "$set_dir/expected/r11.tsv" "$d/r11.tsv" | sed -n 's/^> \(m[0-9]\)\t\([a-z]*\)\t.*/\1/p' | sort | uniq -c | awk '{printf "%s %s; ", $2, $1}')"
  bash "$set_dir/run.sh" "$d/root" < /dev/null > "$d/run.log" 2>&1
  local f; f="$(grep '^FAIL' "$d/run.log")"
  if [ "$want" = - ]; then
    if [ "$moved" = 0 ] && [ -z "$f" ]; then echo "ok   $name: no R11 row moved; run.sh: $(tail -1 "$d/run.log")"
    else echo "FAIL $name: $moved R11 rows moved (${sets:-none}); run.sh FAIL lines: ${f:-none}"; fails=$((fails + 1)); fi
  else
    if [ "$moved" -gt 0 ] && [ "${sets#*"$want "}" != "$sets" ] && [ "$f" = "$R11" ]; then
      echo "ok   $name: $moved of $(wc -l < "$d/r11.tsv") R11 rows moved (${sets%; }); run.sh fails at exactly R11 ($(tail -1 "$d/run.log"))"
    else echo "FAIL $name: $moved R11 rows moved (${sets:-none}), want $want; run.sh FAIL lines: ${f:-none}"; fails=$((fails + 1)); fi
  fi
}
plant none "" "" "" -
plant m6-stream M6Programs.java '"kotlin6:" + index' '"kotlin6p:" + index' -
plant m1-stream ProgramGenerator.java '"program:" + index' '"program1:" + index' m1
plant m2-stream M2Programs.java '"program2:" + index' '"program2p:" + index' m2
plant m3-stream M3Programs.java '"program3:" + index' '"program3p:" + index' m3
plant m4-stream M4Programs.java '"objects4:" + index' '"objects4p:" + index' m4
plant m4-near-java NearMissPrograms.java '"int[] probe() { return null; }"' '"int[] probe() { return (int[]) null; }"' m4
plant m4-near-kt NearMissPrograms.java '"fun <T : IntArray?> probe(): T = null as T"' '"fun probe(): IntArray? = null"' m4
plant m5-copyof M5Programs.java '{ return java.util.Arrays.copyOf(a, -1); }' '{ return java.util.Arrays.copyOf(a, -2); }' m5
echo "plant11: $fails failed"
[ "$fails" = 0 ]

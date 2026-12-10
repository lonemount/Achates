#!/usr/bin/env bash
# Reviewer set for M6-G4 (docs/reviews/M6-G4.md, round 1 on the code): the checker document fixtures (docs/fixture-format.md section
# 15; the M6-G4 note's DF1 to DF8) and DF8, the bound on array paths (docs/ownership.md section 1, "Limits"). Since M6-G4-r's R4
# (docs/reviews/M6-G4-r.md; decision "M6-G4-merge", item 2) TB, M6-T4b-f1's bound on main, stands in DF8's place: on a document with no
# class type its L is DF8's D, and checks 4 and 5 read TB's message and TB's call. Usage, from anywhere:
#   tests/fixtures/review/M6-G4/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when every check passes.
#
# The property. A document fixture's document is read by DF2's reader only in the build and inside the extraction unit; under a planted
# component, every refusal of that reader inside the unit is a decided failure of the unit (manifest-failed, or document-mismatch), never
# an internal error (DF5 item 2: "whatever reader refuses: the build's, or a planted one"; round 2's F2). The lint and the build refuse
# what DF1 and DF2 refuse, each at its file. DF8 (now TB) changes no manifest of the text's checker, and ends a planted checker that makes
# an array path longer than D (TB's L) with no manifest.
#
#   1. (F1) The control CLI builds tests/fixtures/java/document/DocStaticAlias.ir into a scratch directory, and its dump is the two
#      goldens byte for byte. Then three planted CLIs (tools/plants.py; the planted class first on the install's class path) dump the
#      same build and run `evidence --mutation-rows` on it: P1 reads a method's compiler javac as ecj, P2 reads each method id's class one
#      package down, P3 is the catalog's ir-validator-nn1-adjacent-only. Each unit's part must be manifest-failed or document-mismatch,
#      and evidence must close `fail`. P3 is the control that the set reads the runner's outcome as DF5 does.
#   2. probes.py lint: 18 files in a scratch root; the lint's errors (file, line, rule) equal expected/lint.txt.
#   3. probes.py build: 22 documents in a scratch root; the build's errors (file, line, rule, the validator rule or DF2's phrase) equal
#      expected/build.txt, and the three valid ones are built. Since M6-T3b (docs/ir-spec.md 2.3 and 10e, the parameter kind `marker`)
#      three probes carry a parameter kind: B14Kind an unknown kind (V-SYN-2), B20Mark `marker` on a method that is no marker method
#      (V-MARK-1), B21Default a marker declaration that 10e admits (DF2 (b)'s own clause, "no parameter with a kind member").
#   4. (DF8, now TB) probes/selfmove.json, round 1's F1 loop (a row of a [[I table stored into the same table): `achates check` gives
#      expected/selfmove.txt. P4a, the catalog's own-statics-store-into-owned-tree-allowed alone, ends on main (TJ2 keeps the loop's
#      paths within the types' levels) with expected/selfmove-p4a.txt, exit 0. P4, P4a with the move as before TJ2, writes no manifest,
#      exit 2, with TB's message for a path of index steps ("the array path ... has n steps, more than L = 2 (the limit on paths)",
#      section 1's "Limits", "no manifest"; DF8's was "array path ... past the limit of 2 declared array dimensions"), under a limit of
#      20 CPU seconds (`ulimit -t`, not a wall-clock limit).
#   --deep adds 5. P5, P4 with TB's call at the statement dispatcher removed (DF8's before), is still running at 6 CPU seconds on the
#      same document (the limit ends it).
#   --deep adds 6. Check 3's kind probes have their power: on check 3's scratch root, the build with P6 (the validator reads an unknown
#      parameter kind as no kind) loses expected/build.txt's line of B14Kind and no other, with P7 (DF2 (b)'s kind clause dropped) the
#      line of B21Default and no other, and with both those two lines. So a reader that accepts an unknown kind turns check 3 red.
# About 25 CPU s alone (a build, four dumps, three evidence runs, a lint, a build, two checks, three javac); --deep about 10 more.
set -u
export PYTHONDONTWRITEBYTECODE=1
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
root="$(cd "${1:-.}" && pwd -P)"
tmp="$(mktemp -d)"
tmp="$(cd "$tmp" && pwd -P)"
trap 'rm -rf "$tmp"' EXIT
fails=0
ok() { echo "ok   $1"; }
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javac python3 git; do command -v "$t" > /dev/null || { echo "M6-G4 review: FAIL $t is not on PATH" >&2; exit 1; }; done
achates="$root/bin/achates"
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$achates" --version > /dev/null 2>&1 || { echo "M6-G4 review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1
lib="$root/frontend/cli/build/install/achates/lib"
for j in cli fixture ir own; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M6-G4 review: FAIL no $j jar in $lib" >&2; exit 1; }
done
jvm=(-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:TieredStopAtLevel=1)
export JAVA_OPTS="${JAVA_OPTS:-${jvm[*]}}"
fixture="$root/tests/fixtures/java/document/DocStaticAlias.ir"
stem="document/java/document/DocStaticAlias"
[ -f "$fixture" ] || { echo "M6-G4 review: FAIL no $fixture" >&2; exit 1; }

# planted <name>: compiles the plant against the install into $tmp/<name>/classes and echoes that directory; empty on failure.
planted() {
  local src out="$tmp/$1/classes"
  src="$(python3 "$here/tools/plants.py" "$root" "$tmp" "$1")" || return 0
  mkdir -p "$out"
  javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -nowarn -proc:none -cp "$lib/*" -d "$out" "$src" > "$tmp/$1/javac.txt" 2>&1 || return 0
  echo "$out"
}
# cli <classes dir or ""> <words...>: the CLI, with a planted directory first on its class path.
cli() {
  local first="$1"; shift
  java "${jvm[@]}" -cp "${first:+$first:}$lib/*" achates.cli.Main "$@"
}

echo "== 1. (F1) a planted reader's refusal inside the unit is a decided failure"
"$achates" fixtures build --root "$root" --milestone M6 --out "$tmp/fx" "$fixture" > "$tmp/build.txt" 2>&1
if [ -f "$tmp/fx/$stem/document.json" ] && [ -f "$tmp/fx/$stem/methods.tsv" ]; then ok "the control builds the copy and the index"; else fail "the control build: $(tail -3 "$tmp/build.txt")"; fi
cli "" fixtures dump --root "$root" --milestone M6 --built "$tmp/fx" --out "$tmp/d0" --cache "$tmp/c0" --generated 0 "$fixture" > "$tmp/d0.txt" 2>&1
if cmp -s "$tmp/d0/$stem.ir.json" "$root/tests/fixtures/expected/ir/$stem.ir.json" \
   && cmp -s "$tmp/d0/$stem.manifest.json" "$root/tests/fixtures/expected/manifest/$stem.manifest.json"; then
  ok "the control's dump is the two goldens"
else
  fail "the control's dump is not the goldens: $(tail -2 "$tmp/d0.txt")"
fi
for p in p1-compiler p2-id p3-nn1; do
  cls="$(planted "$p")"
  if [ -z "$cls" ]; then fail "$p: the plant does not compile or apply: $(cat "$tmp/$p/javac.txt" 2>/dev/null | head -3)"; continue; fi
  cli "$cls" fixtures dump --root "$root" --milestone M6 --built "$tmp/fx" --out "$tmp/$p/dump" --cache "$tmp/$p/c" --generated 0 "$fixture" > "$tmp/$p/dump.txt" 2>&1
  err="$tmp/$p/dump/$stem.error"
  line="$(head -1 "$err" 2>/dev/null)"
  case "$line" in
    manifest-failed:*|document-mismatch:*) ok "$p: the dump's part is ${line%%:*}" ;;
    "") fail "$p: the dump has no error part for the unit (the plant changed nothing): $(tail -2 "$tmp/$p/dump.txt")" ;;
    *) fail "$p: the dump's part is not a decided failure: $line" ;;
  esac
  cli "$cls" evidence --root "$root" --milestone M6 --built "$tmp/fx" --cache "$tmp/$p/c" --show 1000 --mutation-rows "$fixture" > "$tmp/$p/ev.txt" 2> "$tmp/$p/ev.err"
  close="$(grep -P '^mutation-close\tevidence\t' "$tmp/$p/ev.txt" | cut -f3)"
  if [ "$close" = fail ]; then ok "$p: evidence closes fail"; else fail "$p: evidence closes '$close', not fail: $(grep -m1 -E 'internal-|manifest-failed|document-mismatch' "$tmp/$p/ev.err")"; fi
done

echo "== 2. the lint of document fixtures (DF1)"
python3 "$here/tools/probes.py" lint "$root" "$tmp/pl"
"$achates" fixtures lint --root "$tmp/pl" > "$tmp/pl.txt" 2>&1
python3 "$here/tools/probes.py" normalize "$tmp/pl" < "$tmp/pl.txt" > "$tmp/lint.txt"
if diff "$here/expected/lint.txt" "$tmp/lint.txt" > "$tmp/lint.diff"; then ok "the lint's errors are expected/lint.txt ($(wc -l < "$tmp/lint.txt") lines)"
else fail "the lint's errors differ from expected/lint.txt: $(head -6 "$tmp/lint.diff" | tr '\n' ' ')"; fi
grep -q "18 fixture file(s), 3 valid," "$tmp/pl.txt" && ok "three probes lint" || fail "the lint's count: $(tail -1 "$tmp/pl.txt")"

echo "== 3. the build of document fixtures (DF2)"
python3 "$here/tools/probes.py" build "$root" "$tmp/pb"
"$achates" fixtures build --root "$tmp/pb" --out "$tmp/pb-out" > "$tmp/pb.txt" 2>&1
python3 "$here/tools/probes.py" normalize "$tmp/pb" < "$tmp/pb.txt" > "$tmp/build-errors.txt"
if diff "$here/expected/build.txt" "$tmp/build-errors.txt" > "$tmp/build.diff"; then ok "the build's errors are expected/build.txt ($(wc -l < "$tmp/build-errors.txt") lines)"
else fail "the build's errors differ from expected/build.txt: $(head -6 "$tmp/build.diff" | tr '\n' ' ')"; fi
built=0
for s in B00Ok B15Nested B19Clinit; do [ -f "$tmp/pb-out/document/java/document/$s/methods.tsv" ] && built=$((built + 1)); done
[ "$built" = 3 ] && grep -q "^3 built," "$tmp/pb.txt" && ok "the three valid documents are built, no other" || fail "built $built of 3: $(tail -1 "$tmp/pb.txt")"

echo "== 4. (DF8, now TB) the self-move loop: the text's checker, and a planted checker that the limit ends"
"$achates" check --out "$tmp/sm.json" "$here/probes/selfmove.json" > "$tmp/sm.txt" 2>&1
python3 -c 'import json,sys; [print(m["id"], m["status"], " ".join("%s@%s" % (r["code"], r.get("line")) for r in m.get("reasons", []))) for m in json.load(open(sys.argv[1]))["methods"]]' \
  "$tmp/sm.json" > "$tmp/selfmove.txt" 2> /dev/null
if diff -q "$here/expected/selfmove.txt" "$tmp/selfmove.txt" > /dev/null; then ok "the control: $(cat "$tmp/selfmove.txt")"; else fail "the control's manifest: $(cat "$tmp/selfmove.txt") $(tail -1 "$tmp/sm.txt")"; fi
# 4a (M6-G4-r's R4): the catalog's patch alone ends on main, TJ2 keeping the loop's paths within the types' levels; its manifest is the
# entry's bug (no ALIAS_STORE at the store), so the probe still tells it from the control.
cls="$(planted p4a-selfmove)"
if [ -z "$cls" ]; then fail "p4a-selfmove: the plant does not compile or apply"
else
  ( ulimit -t 20; cli "$cls" check --out "$tmp/sm4a.json" "$here/probes/selfmove.json" ) > "$tmp/sm4a.txt" 2>&1
  rc=$?
  python3 -c 'import json,sys; [print(m["id"], m["status"], " ".join("%s@%s" % (r["code"], r.get("line")) for r in m.get("reasons", []))) for m in json.load(open(sys.argv[1]))["methods"]]' \
    "$tmp/sm4a.json" > "$tmp/selfmove-p4a.txt" 2> /dev/null
  if [ "$rc" = 0 ] && diff -q "$here/expected/selfmove-p4a.txt" "$tmp/selfmove-p4a.txt" > /dev/null; then ok "p4a-selfmove: ends within the types' levels, the entry's bug: $(cat "$tmp/selfmove-p4a.txt")"
  else fail "p4a-selfmove: exit $rc: $(cat "$tmp/selfmove-p4a.txt") $(tail -1 "$tmp/sm4a.txt")"; fi
fi
# 4: the same with the move as before TJ2, so its array paths grow past L: the bound (TB, in DF8's place) ends it with no manifest
cls="$(planted p4-selfmove-no-tj2)"
if [ -z "$cls" ]; then fail "p4-selfmove-no-tj2: the plant does not compile or apply"
else
  ( ulimit -t 20; cli "$cls" check --out "$tmp/sm4.json" "$here/probes/selfmove.json" ) > "$tmp/sm4.txt" 2>&1
  rc=$?
  if [ "$rc" = 2 ] && [ ! -f "$tmp/sm4.json" ] && grep -q 'document.S#loop()V: the array path S(document.T#R:\[\[I)\(\[[a-z0-9]*\]\)\{3,\} has [0-9]* steps, more than L = 2 (the limit on paths) (docs/ownership.md section 1, "Limits"): no manifest' "$tmp/sm4.txt"; then
    ok "p4-selfmove-no-tj2: no manifest, TB's limit on an array path (exit 2)"
  else
    fail "p4-selfmove-no-tj2: exit $rc: $(tail -2 "$tmp/sm4.txt")"
  fi
fi

if [ "$deep" = 1 ]; then
  echo "== 5. (--deep) the same plant without TB's check (DF8's before) does not end"
  cls="$(planted p5-selfmove-no-tj2-no-tb)"
  if [ -z "$cls" ]; then fail "p5-selfmove-no-tj2-no-tb: the plant does not compile or apply"
  else
    ( ulimit -t 6; cli "$cls" check --out "$tmp/sm5.json" "$here/probes/selfmove.json" ) > "$tmp/sm5.txt" 2>&1
    rc=$?
    if [ "$rc" -ge 128 ] && [ ! -f "$tmp/sm5.json" ]; then ok "p5-selfmove-no-tj2-no-tb: still running at 6 CPU s (exit $rc)"; else fail "p5-selfmove-no-tj2-no-tb: exit $rc: $(tail -2 "$tmp/sm5.txt")"; fi
  fi

  echo "== 6. (--deep) a planted reader that takes a parameter kind turns check 3 red at its probe"
  c6="$(planted p6-unknown-kind)"
  c7="$(planted p7-no-kind-clause)"
  for n in p6 p7 p6-p7; do
    case "$n" in
      p6) cp="$c6"; want="B14Kind"; [ -n "$c6" ] || cp="" ;;
      p7) cp="$c7"; want="B21Default"; [ -n "$c7" ] || cp="" ;;
      p6-p7) cp="$c6:$c7"; want="B14Kind B21Default"; { [ -n "$c6" ] && [ -n "$c7" ]; } || cp="" ;;
    esac
    if [ -z "$cp" ]; then fail "$n: a plant does not compile or apply"; continue; fi
    cli "$cp" fixtures build --root "$tmp/pb" --out "$tmp/pb-$n" > "$tmp/pb-$n.txt" 2>&1
    python3 "$here/tools/probes.py" normalize "$tmp/pb" < "$tmp/pb-$n.txt" > "$tmp/build-$n.txt"
    # the lines of expected/build.txt that the planted build does not give, by probe
    lost="$(grep -vxF -f "$tmp/build-$n.txt" "$here/expected/build.txt" | sed -E 's|^tests/fixtures/java/document/([A-Za-z0-9]+)\.ir:.*$|\1|' | tr '\n' ' ')"
    if [ "$lost" = "$want " ]; then ok "$n: check 3 is red at $want alone"; else fail "$n: the planted build loses the lines of '${lost% }', not of '$want': $(tail -1 "$tmp/pb-$n.txt")"; fi
  done
fi

if [ "$fails" = 0 ]; then echo "M6-G4 review: ok"; exit 0; fi
echo "M6-G4 review: $fails check(s) FAIL"
exit 1

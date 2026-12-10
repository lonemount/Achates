#!/usr/bin/env bash
# Reviewer set for M6-G4-r (docs/reviews/M6-G4-r.md, "Round 2 on the code" and "Round 3 on the code"): M6-G4 replayed by role onto
# main (decision "M6-G4-merge"). Round 2 reads F1's repair (4c3a35f1c, carried by R1) against round 1's F1 (docs/reviews/M6-G4.md) and
# R1's resolutions against DF1 to DF7 and M6-G3's stop kind; round 3 reads the repair of round 2's F1 and F2 (ac2f315e3). Usage, from
# anywhere:
#   tests/fixtures/review/M6-G4-r/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when every check passes.
#
# The property. A document fixture's document is read by DF2's reader (DocumentInput.read) only in the build and inside the extraction
# unit. Under a planted component every refusal of that reader inside the unit is a decided failure of the unit: manifest-failed for
# DF2 (a) to (d) and (f), document-mismatch for (e), never an internal error (round 1's F1; the M6-G4 note's DF5, item 2, "whatever
# reader refuses: the build's, or a planted one"; docs/fixture-format.md section 15, "A document refusal or checker limit is
# manifest-failed"). The format's text cites the document kind's own section, which is 15 on main (section 14 is M6-G3's stop fixtures).
#
#   1. (F1, round 2) The control CLI builds tests/fixtures/java/document/DocStaticAlias.ir into a scratch directory, and its dump is the
#      two goldens byte for byte. Then four planted IR readers (tools/plants.py; the planted class first on the install's class path)
#      dump the same build. P6 reads each method id without its class (`document.S#f()V` as `f()V`), P6b reads its `#` as `.`, P6c gives
#      each method a null id, P6d each field key (a constant's holder among them) a null class. The compiler stays javac, so DF2 (c)
#      ("the class of every method id and of every constant record is in package document") is the first check that meets them. Each
#      unit's part must be manifest-failed or document-mismatch; on P6, `evidence --mutation-rows` must also close `fail`.
#   2. (F2, round 2) docs/fixture-format.md: every line before section 14's heading that names the document kind (a document fixture or
#      part, or the checker documents) and cites section 14 or 15 cites 15.
#   3. M6-G3's `stop` and `entry` on a `.ir` file (tools/probes.py, a scratch root): the lint refuses each at its line, as
#      expected/lint.txt, and the control lints. The two kinds share no header field (the M6-G4 note, section 11).
#   4. (F1, round 3) The same class one step earlier: three more planted readers. P9 gives each array constant no key (null), P9s each
#      scalar constant (DocStaticTypes, built here, holds the documents' two), and P10 returns no document (null). DF2 (c) has no holder
#      to find in package document, and no check has a document to read: each unit's part must be manifest-failed or
#      document-mismatch. On P10, evidence must close fail, and a build with the planted reader must report the fixture's document build
#      error, not end on an uncaught exception.
# About 45 CPU s alone (three builds, six dumps, two evidence runs, a lint, the seven plants' compiles in one JVM). No wall-clock limit.
set -u
export PYTHONDONTWRITEBYTECODE=1
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
root="$(cd "${1:-.}" && pwd -P)"
tmp="$(mktemp -d)"
tmp="$(cd "$tmp" && pwd -P)"
trap 'rm -rf "$tmp"' EXIT
fails=0
ok() { echo "ok   $1"; }
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javac python3; do command -v "$t" > /dev/null || { echo "M6-G4-r review: FAIL $t is not on PATH" >&2; exit 1; }; done
achates="$root/bin/achates"
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$achates" --version > /dev/null 2>&1 || { echo "M6-G4-r review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1
lib="$root/frontend/cli/build/install/achates/lib"
for j in cli fixture ir own; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M6-G4-r review: FAIL no $j jar in $lib" >&2; exit 1; }
done
jvm=(-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:TieredStopAtLevel=1)
export JAVA_OPTS="${JAVA_OPTS:-${jvm[*]}}"
fixture="$root/tests/fixtures/java/document/DocStaticAlias.ir"
stem="document/java/document/DocStaticAlias"
[ -f "$fixture" ] || { echo "M6-G4-r review: FAIL no $fixture" >&2; exit 1; }

# planted <name>: compiles the plant against the install into $tmp/<name>/classes and echoes that directory; empty on failure.
planted() {
  local src out="$tmp/$1/classes"
  if [ -e "$out.ok" ]; then echo "$out"; return 0; fi   # M12-S3a: compiled by the one JVM below
  mkdir -p "$tmp/$1"
  src="$(python3 "$here/tools/plants.py" "$root" "$tmp" "$1" 2> "$tmp/$1/plant.txt")" || return 0
  mkdir -p "$out"
  javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -nowarn -proc:none -cp "$lib/*" -d "$out" "$src" > "$tmp/$1/javac.txt" 2>&1 || return 0
  echo "$out"
}
# M12-S3a (P8 of the test review): the seven plants are seven versions of IrReader.java, a javac start each. They are written here by
# plants.py as before and compiled in one JVM by tools/PlantCompile.java (the same compiler and options, a classes directory and a log
# each). `planted` takes a directory that JVM finished (<classes>.ok) and otherwise does what it did, so a plant that does not apply
# or compile fails where it did, with its own line.
: > "$tmp/plants.tsv"
for p in p6-id-no-class p6b-id-hash-dot p6c-id-null p6d-holder-null p9-array-key-null p9s-scalar-key-null p10-document-null; do
  mkdir -p "$tmp/$p"
  if src="$(python3 "$here/tools/plants.py" "$root" "$tmp" "$p" 2> "$tmp/$p/plant.txt")"; then
    printf '%s\t%s\t%s\n' "$src" "$tmp/$p/classes" "$tmp/$p/javac.txt" >> "$tmp/plants.tsv"
  fi
done
java "${jvm[@]}" "$here/tools/PlantCompile.java" "$lib" "$tmp/plants.tsv" > "$tmp/plants.txt" 2>&1 || true
# cli <classes dir or ""> <words...>: the CLI, with a planted directory first on its class path.
cli() {
  local first="$1"; shift
  java "${jvm[@]}" -cp "${first:+$first:}$lib/*" achates.cli.Main "$@"
}

echo "== 1. (F1, round 2) a planted reader's method id with no class: DF2 (c) refuses it inside the unit"
"$achates" fixtures build --root "$root" --milestone M6 --out "$tmp/fx" "$fixture" > "$tmp/build.txt" 2>&1
if [ -f "$tmp/fx/$stem/document.json" ] && [ -f "$tmp/fx/$stem/methods.tsv" ]; then ok "the control builds the copy and the index"; else fail "the control build: $(tail -3 "$tmp/build.txt")"; fi
cli "" fixtures dump --root "$root" --milestone M6 --built "$tmp/fx" --out "$tmp/d0" --cache "$tmp/c0" --generated 0 "$fixture" > "$tmp/d0.txt" 2>&1
if cmp -s "$tmp/d0/$stem.ir.json" "$root/tests/fixtures/expected/ir/$stem.ir.json" \
   && cmp -s "$tmp/d0/$stem.manifest.json" "$root/tests/fixtures/expected/manifest/$stem.manifest.json"; then
  ok "the control's dump is the two goldens"
else
  fail "the control's dump is not the goldens: $(tail -2 "$tmp/d0.txt")"
fi
for p in p6-id-no-class p6b-id-hash-dot p6c-id-null p6d-holder-null; do
  cls="$(planted "$p")"
  if [ -z "$cls" ]; then fail "$p: the plant does not apply or compile: $(cat "$tmp/$p/plant.txt" "$tmp/$p/javac.txt" 2>/dev/null | head -3)"; continue; fi
  cli "$cls" fixtures dump --root "$root" --milestone M6 --built "$tmp/fx" --out "$tmp/$p/dump" --cache "$tmp/$p/c" --generated 0 "$fixture" > "$tmp/$p/dump.txt" 2>&1
  line="$(head -1 "$tmp/$p/dump/$stem.error" 2>/dev/null)"
  case "$line" in
    manifest-failed:*|document-mismatch:*) ok "$p: the dump's part is ${line%%:*}" ;;
    "") fail "$p: the dump has no error part for the unit (the plant changed nothing): $(tail -2 "$tmp/$p/dump.txt")" ;;
    *) fail "$p: the dump's part is not a decided failure: $line" ;;
  esac
  # evidence reads the same unit's outcome (PartFailures.status); it runs once, on P6, to keep the set's CPU low
  [ "$p" = p6-id-no-class ] || continue
  cli "$cls" evidence --root "$root" --milestone M6 --built "$tmp/fx" --cache "$tmp/$p/c2" --show 1000 --mutation-rows "$fixture" > "$tmp/$p/ev.txt" 2> "$tmp/$p/ev.err"
  close="$(grep -P '^mutation-close\tevidence\t' "$tmp/$p/ev.txt" | cut -f3)"
  if [ "$close" = fail ]; then ok "$p: evidence closes fail"; else fail "$p: evidence closes '$close', not fail: $(grep -m1 -E 'internal-|manifest-failed|document-mismatch' "$tmp/$p/ev.err")"; fi
done

echo "== 2. (F2, round 2) the format's citations of the document kind name section 15"
format="$root/docs/fixture-format.md"
if [ ! -f "$format" ]; then fail "no docs/fixture-format.md"
else
  bad="$(python3 - "$format" <<'EOF'
import re, sys
lines = open(sys.argv[1], encoding="utf-8").read().split("\n")
kind = re.compile(r"[Dd]ocument fixtures?\b|[Dd]ocument part\b|checker documents\b")
cite = re.compile(r"\bsections? (1[45])\b")
seen = 0
for n, text in enumerate(lines, 1):
    if text.startswith("## 14."):
        break
    if kind.search(text):
        for m in cite.finditer(text):
            seen += 1
            if m.group(1) != "15":
                print("line %d cites section %s: %s" % (n, m.group(1), text[:120]))
if seen == 0:
    print("no line before section 14 cites the document kind's section (the check reads nothing)")
EOF
)"
  if [ -z "$bad" ]; then ok "every citation of the document kind before section 14 names section 15"
  else while IFS= read -r l; do fail "docs/fixture-format.md $l"; done <<< "$bad"; fi
fi

echo "== 3. M6-G3's stop and entry on a document fixture are refused by the lint"
python3 "$here/tools/probes.py" lint "$root" "$tmp/pl"
"$achates" fixtures lint --root "$tmp/pl" > "$tmp/pl.txt" 2>&1
python3 "$here/tools/probes.py" normalize < "$tmp/pl.txt" > "$tmp/lint.txt"
if diff "$here/expected/lint.txt" "$tmp/lint.txt" > "$tmp/lint.diff"; then ok "the lint's errors are expected/lint.txt ($(wc -l < "$tmp/lint.txt") lines)"
else fail "the lint's errors differ from expected/lint.txt: $(head -6 "$tmp/lint.diff" | tr '\n' ' ')"; fi
grep -q "4 fixture file(s), 1 valid," "$tmp/pl.txt" && ok "the control lints, the three others do not" || fail "the lint's count: $(tail -1 "$tmp/pl.txt")"

echo "== 4. (F1, round 3) a planted reader's constant with no key, or no document: DF2 refuses it in the unit and at the build"
fixture4="$root/tests/fixtures/java/document/DocStaticTypes.ir"
stem4="document/java/document/DocStaticTypes"
[ -f "$fixture4" ] || { echo "M6-G4-r review: FAIL no $fixture4" >&2; exit 1; }
"$achates" fixtures build --root "$root" --milestone M6 --out "$tmp/fx4" "$fixture4" > "$tmp/build4.txt" 2>&1
if [ -f "$tmp/fx4/$stem4/document.json" ]; then ok "the control builds DocStaticTypes (the documents' two scalar constants)"; else fail "the control build of DocStaticTypes: $(tail -3 "$tmp/build4.txt")"; fi
for spec in p9-array-key-null:fx:DocStaticAlias p9s-scalar-key-null:fx4:DocStaticTypes p10-document-null:fx:DocStaticAlias; do
  IFS=: read -r p built name <<< "$spec"
  cls="$(planted "$p")"
  if [ -z "$cls" ]; then fail "$p: the plant does not apply or compile: $(cat "$tmp/$p/plant.txt" "$tmp/$p/javac.txt" 2>/dev/null | head -3)"; continue; fi
  f="$root/tests/fixtures/java/document/$name.ir"
  cli "$cls" fixtures dump --root "$root" --milestone M6 --built "$tmp/$built" --out "$tmp/$p/dump" --cache "$tmp/$p/c" --generated 0 "$f" > "$tmp/$p/dump.txt" 2>&1
  line="$(head -1 "$tmp/$p/dump/document/java/document/$name.error" 2>/dev/null)"
  case "$line" in
    manifest-failed:*|document-mismatch:*) ok "$p: the dump's part is ${line%%:*}" ;;
    "") fail "$p: the dump has no error part for the unit (the plant changed nothing): $(tail -2 "$tmp/$p/dump.txt")" ;;
    *) fail "$p: the dump's part is not a decided failure: $line" ;;
  esac
  # evidence and the build run once, on P10 (the `return null` mutant), to keep the set's CPU low
  [ "$p" = p10-document-null ] || continue
  cli "$cls" evidence --root "$root" --milestone M6 --built "$tmp/$built" --cache "$tmp/$p/c2" --show 1000 --mutation-rows "$f" > "$tmp/$p/ev.txt" 2> "$tmp/$p/ev.err"
  close="$(grep -P '^mutation-close\tevidence\t' "$tmp/$p/ev.txt" | cut -f3)"
  if [ "$close" = fail ]; then ok "$p: evidence closes fail"; else fail "$p: evidence closes '$close', not fail: $(grep -m1 -E 'internal-|manifest-failed|document-mismatch' "$tmp/$p/ev.err")"; fi
  # at the build a DF2 refusal is a build error of the fixture (review/M6-G4's check 3 kind), never an uncaught exception
  cli "$cls" fixtures build --root "$root" --milestone M6 --out "$tmp/$p/fx" "$f" > "$tmp/$p/build.txt" 2>&1
  if grep -q "$name.ir:1: document: " "$tmp/$p/build.txt" && grep -q ", 1 error(s)," "$tmp/$p/build.txt"; then ok "$p: the build reports a document build error"
  else fail "$p: the build does not report a document build error: $(grep -m1 -E 'Exception|Error' "$tmp/$p/build.txt" | cut -c1-200)"; fi
done

if [ "$fails" = 0 ]; then echo "M6-G4-r review: ok"; exit 0; fi
echo "M6-G4-r review: $fails check(s) FAIL"
exit 1

#!/usr/bin/env bash
# Reviewer set for M6-T5, the intrinsics catalog docs/notes/kotlin-intrinsics.md (plan/M6-tasks.md, "Task 5: the design", KI1 to KI3;
# docs/reviews/M6-T5.md). Usage, from anywhere:
#   tests/fixtures/review/M6-T5/run.sh [--deep] [--update] [<repo root>]     (default: the current directory)
# Exit 0 when every check passes; --update rewrites expected/calls5.tsv from the lifter's output (read its diff); --deep adds nothing.
#
# The property (KI1 to KI3; docs/ir-spec.md L29 as M6-T1a's text amends it; 7.1): every method of the pinned Intrinsics class has one
# row, by exact descriptor, whose class column is what the rules give it (L29's three as `check.nonnull`; the two-argument
# checkNotNull as M6-T1a's text decided it, KI3; compare(II)I as task 2's, KI1; every other row an ordinary call refused with
# UNKNOWN_EXTERNAL), the product's lifter agrees with that column on a call of each, and the effect, census, standing-condition and
# oldest-release columns are what the bytecode, the TSVs and the historical jars say.
#
#   1. tools/catalog5.py: the note against the pinned jar's Intrinsics.class read by tools/classfile5.py (a reader written from JVMS
#      chapter 4, independent of the task's check.py and of ASM): the rows, access, class and standing-condition cells against
#      expected/classes.tsv, the effect cells against the bytecode, the seen cells against methods.tsv and sites.tsv, the count
#      sentences, the oldest cells against history.tsv, the hashes, the SinceKotlin annotations, the census numbers, and section 4's
#      behaviour sentences against expected/history5.txt (the reviewer's reading of the historical jars).
#   2. probes/Calls5.asm (a helper program, no fixture marker), one call per declared method, assembled by tools/Asm5.java with the
#      product's assembler and lifted by `achates extract` with the pinned stdlib on the class path; tools/calls5.py pins each
#      record (expected/calls5.tsv) and asks whether the lifter agrees with the catalog's class column.
#   3. the committed disassembly docs/notes/kotlin-intrinsics/Intrinsics.javap.txt is javap's output on the installed jar: every
#      line byte for byte (the SHA-256 checksum line pins the class bytes), the first line from the jar's name on. javap's first
#      line is `Classfile jar:file://<the install's absolute path>/lib/<jar>!/<class>`; the path up to lib/ is where the checkout
#      is, not what the pin is for, and the pin was made in one worktree (wt/M6-T5). Both sides have that prefix replaced by one
#      fixed placeholder before cmp; a first line of another form, or an install's lib/ elsewhere, is not accepted. Two plants:
#      a copy of the pin with one byte changed below the first line, and one with the jar's name changed, both caught.
#   4. plants: copies of the note, the TSVs and the document with one wrong cell each are caught (the checks are not vacuous).
#   5. tools/history5.py, only when <root>/build/m6-t5-review/history holds the jars that history-sources.tsv names (a reviewer's
#      probe: `history5.py . build/m6-t5-review/history --online` downloads them; the gate never does): its output is
#      expected/history5.txt byte for byte.
#   6. expected/l29-m6.txt, the L29 M6 row that section 2 quotes (pinned from branch M6-T1a at aeb6b75a), against the text where
#      it is reachable (branch M6-T1a, or docs/ir-spec.md once merged); skipped elsewhere. catalog5.py check 11 holds the
#      quotation to it, word for word outside citation parentheticals, and section 5 to the text's outcome.
#   M7-T8 (KI2's edit of the note, 890fcf9d4; the reviewer's re-pin of 2026-10-24, never looser than the M6 pin it replaces):
#   catalog5.py check 3 holds compare(II)I's standing-condition cell to expected/ku1-link.txt word for word, and check 5b holds the
#   M7 column of every row, section 2's label sentence and section 10's numbers to the seven census files under
#   docs/notes/kotlin-intrinsics/m7/, each of which must name the jar and SHA-256 of expected/m7-libs.tsv.
#   6b. expected/ku1-link.txt's commit is `Merge M6-T2f` on this checkout's history, where git reaches it.
#   7. expected/m7-libs.tsv is realworld/libs.toml's seven libraries (name, version, jar, SHA-256).
#   8. tools/m7count5.py, only when <root>/realworld/jars holds the seven jars (scripts/fetch-corpus-jars.sh; not committed, and
#      hash-checked before a byte is read): its own recount of each library's Intrinsics sites is the census file's.
# About 6 CPU s: javac of the driver, one JVM for the assembler, one `achates extract`, one javap, python.
set -u
export PYTHONDONTWRITEBYTECODE=1    # the tools import each other; no __pycache__ under the set (M6-T5-f1)
deep=0; update=0
while [ $# -gt 0 ]; do
  case "$1" in
    --deep) deep=1; shift ;;
    --update) update=1; shift ;;
    *) break ;;
  esac
done
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javac javap python3; do command -v "$t" > /dev/null || { echo "M6-T5 review: FAIL $t is not on PATH" >&2; exit 1; }; done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M6-T5 review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1
lib="$root/frontend/cli/build/install/achates/lib"
for j in fixture asm asm-tree kotlin-stdlib; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M6-T5 review: FAIL no $j jar in $lib" >&2; exit 1; }
done
stdlib="$(ls "$lib"/kotlin-stdlib-*.jar | head -1)"
jvm=(-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:TieredStopAtLevel=1)
note="$root/docs/notes/kotlin-intrinsics.md"
ev="$root/docs/notes/kotlin-intrinsics"
[ -f "$note" ] || { echo "M6-T5 review: FAIL no $note" >&2; exit 1; }

echo "== 1. the catalog against the pinned class file, its evidence files and the reviewer's pins (tools/catalog5.py)"
if python3 "$here/tools/catalog5.py" "$root" "$stdlib" "$here/expected" > "$tmp/catalog5.txt"; then
  echo "   $(grep -c '^ok' "$tmp/catalog5.txt") checks ok"
else
  grep -v '^ok' "$tmp/catalog5.txt" | sed 's/^/   /'
  fail "catalog5: $(grep -c '^FAIL' "$tmp/catalog5.txt") check(s) (see above)"
fi

echo "== 2. one call of each declared method through the lifter (probes/Calls5.asm, tools/calls5.py)"
mkdir -p "$tmp/cls" "$tmp/asm"
javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -proc:none -cp "$lib/*" -d "$tmp/cls" "$here/tools/Asm5.java" > "$tmp/javac.txt" 2>&1 \
  || { cat "$tmp/javac.txt"; fail "tools/Asm5.java does not compile"; }
if java "${jvm[@]}" -cp "$tmp/cls:$lib/*" Asm5 "$here/probes/Calls5.asm" "$tmp/asm" > "$tmp/entries.txt" 2> "$tmp/asm.err"; then
  args=(); while read -r e; do args+=("--entry=$e"); done < "$tmp/entries.txt"
  if JAVA_OPTS="${JAVA_OPTS:-${jvm[*]}}" "$root/bin/achates" extract --compiler assembler --classpath "$tmp/asm:$stdlib" --out "$tmp/doc.json" "${args[@]}" > "$tmp/extract.txt" 2>&1; then
    echo "   $(tail -1 "$tmp/extract.txt")"
    upd=(); [ "$update" = 1 ] && upd=(--update)
    if python3 "$here/tools/calls5.py" "$tmp/doc.json" "$here/probes/Calls5.asm" "$note" "$here/expected/calls5.tsv" "${upd[@]}" > "$tmp/calls5.txt"; then
      echo "   $(grep -c '^ok' "$tmp/calls5.txt") checks ok"
    else
      grep -v '^ok' "$tmp/calls5.txt" | sed 's/^/   /'
      fail "calls5: $(grep -c '^FAIL' "$tmp/calls5.txt") check(s) (see above)"
    fi
  else
    xrc=$?     # extract's own exit (the if's condition), read before any other command
    sed 's/^/   /' "$tmp/extract.txt"; fail "achates extract failed on probes/Calls5.asm (exit $xrc)"
  fi
else
  cat "$tmp/asm.err" | sed 's/^/   /'; fail "the assembler refused probes/Calls5.asm"
fi

echo "== 3. the committed disassembly is javap's output on the installed jar (the first line from the jar's name on)"
# placed <file>: the file with its first line's install path, `Classfile jar:file://<abs path>/lib/<jar>!/...`, replaced by the placeholder
# <install>/lib/; every other line as it is. A first line of another form is left as it is (and then differs from the other side).
placed() { sed '1s#^Classfile jar:file:///.*/lib/\([^/]*\.jar!/\)#Classfile jar:file:<install>/lib/\1#' "$1"; }
if ! javap -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -classpath "$stdlib" -c -p -v kotlin.jvm.internal.Intrinsics > "$tmp/javap.txt" 2>/dev/null; then
  fail "javap failed on $stdlib"
elif ! head -1 "$tmp/javap.txt" | grep -q '^Classfile jar:file:///.*/lib/kotlin-stdlib-[^/]*\.jar!/kotlin/jvm/internal/Intrinsics\.class$'; then
  head -1 "$tmp/javap.txt" | sed 's/^/   /'; fail "javap's first line is not of the form Classfile jar:file:///<path>/lib/kotlin-stdlib-*.jar!/kotlin/jvm/internal/Intrinsics.class"
elif ! head -1 "$ev/Intrinsics.javap.txt" | grep -q '^Classfile jar:file:///.*/lib/kotlin-stdlib-[^/]*\.jar!/kotlin/jvm/internal/Intrinsics\.class$'; then
  head -1 "$ev/Intrinsics.javap.txt" | sed 's/^/   /'; fail "Intrinsics.javap.txt's first line is not of the form Classfile jar:file:///<path>/lib/kotlin-stdlib-*.jar!/kotlin/jvm/internal/Intrinsics.class"
elif ! [ "$(head -1 "$tmp/javap.txt" | sed 's#^.*/lib/##')" = "$(head -1 "$ev/Intrinsics.javap.txt" | sed 's#^.*/lib/##')" ]; then
  head -1 "$ev/Intrinsics.javap.txt" | sed 's/^/   pin:   /'; head -1 "$tmp/javap.txt" | sed 's/^/   javap: /'; fail "Intrinsics.javap.txt's first line names another jar or class than javap's"
elif ! cmp -s <(placed "$tmp/javap.txt") <(placed "$ev/Intrinsics.javap.txt"); then
  diff <(placed "$ev/Intrinsics.javap.txt") <(placed "$tmp/javap.txt") | head -5 | sed 's/^/   /'; fail "Intrinsics.javap.txt differs from javap on $stdlib"
elif ! [ "$(tail -n +2 "$tmp/javap.txt" | cksum)" = "$(tail -n +2 "$ev/Intrinsics.javap.txt" | cksum)" ]; then
  fail "Intrinsics.javap.txt differs from javap below the first line (placed() touched a later line)"
elif ! grep -q '^  SHA-256 checksum [0-9a-f]\{64\}$' "$ev/Intrinsics.javap.txt"; then
  fail "Intrinsics.javap.txt has no SHA-256 checksum line"
else
  echo "   ok Intrinsics.javap.txt is javap's output byte for byte below the first line, and its first line from the jar's name on ($(head -1 "$tmp/javap.txt" | sed 's#^.*/lib/##'))"
  # plants on copies of the pin (the comparison is not loosened: one changed byte below the first line, or another jar's name, is caught)
  javap_plant() {   # <what> <sed script>: placed(copy) must differ from placed(javap)
    local what="$1" script="$2"
    sed "$script" "$ev/Intrinsics.javap.txt" > "$tmp/javap-plant.txt"
    if cmp -s "$tmp/javap-plant.txt" "$ev/Intrinsics.javap.txt"; then fail "could not plant $what in a copy of Intrinsics.javap.txt (the pattern is gone)"; return; fi
    if cmp -s <(placed "$tmp/javap.txt") <(placed "$tmp/javap-plant.txt"); then fail "a copy of Intrinsics.javap.txt with $what is not caught"; else echo "   ok a copy of the pin with $what is caught"; fi
  }
  javap_plant "one byte of the SHA-256 checksum line changed" '3s/^\(  SHA-256 checksum [0-9a-f]\{63\}\)\([0-9a-f]\)$/\1x/'
  javap_plant "one byte of a Code line changed (aload_0 for aload_1 at the first occurrence)" '0,/^ *[0-9]*: aload_0$/s//&_/'
  javap_plant "the jar's name changed in the first line" '1s/kotlin-stdlib-/kotlin-stdlib-x-/'
  javap_plant "the first line's install path moved into the class path" '1s#!/kotlin/jvm/internal/Intrinsics.class$#!/x/kotlin/jvm/internal/Intrinsics.class#'
  # and the placeholder does its work: the pin's first line with another checkout's path is accepted
  sed '1s#^Classfile jar:file:///.*/lib/#Classfile jar:file:///elsewhere/wt/other/frontend/cli/build/install/achates/lib/#' "$ev/Intrinsics.javap.txt" > "$tmp/javap-moved.txt"
  if cmp -s "$tmp/javap-moved.txt" "$ev/Intrinsics.javap.txt"; then fail "could not move the pin's first line to another checkout's path"
  elif cmp -s <(placed "$tmp/javap.txt") <(placed "$tmp/javap-moved.txt"); then echo "   ok the pin's first line with another checkout's install path is accepted"
  else fail "the pin's first line with another checkout's install path is not accepted"; fi
fi

echo "== 4. plants: one wrong cell in a copy is caught"
grep '^FAIL' "$tmp/catalog5.txt" 2>/dev/null | sort > "$tmp/base-fails.txt" || true
plant() {   # <what> <file under the scratch root> <sed script>: catalog5 on the copy must FAIL a check the unplanted run does not
  local what="$1" file="$2" script="$3" sr="$tmp/plant-$RANDOM"
  mkdir -p "$sr/docs/notes/kotlin-intrinsics"
  cp "$note" "$sr/docs/notes/kotlin-intrinsics.md"
  cp "$ev"/*.tsv "$ev"/census.txt "$sr/docs/notes/kotlin-intrinsics/"
  cp -r "$ev/m7" "$sr/docs/notes/kotlin-intrinsics/"
  sed -i "$script" "$sr/$file"
  if cmp -s "$sr/$file" "$root/$file"; then fail "could not plant $what: the pattern is gone from $file"; rm -rf "$sr"; return; fi
  python3 "$here/tools/catalog5.py" "$sr" "$stdlib" "$here/expected" > "$sr/out.txt" 2>&1
  if grep '^FAIL' "$sr/out.txt" | sort | comm -13 "$tmp/base-fails.txt" - | grep -q .; then
    echo "   ok $what: $(grep '^FAIL' "$sr/out.txt" | sort | comm -13 "$tmp/base-fails.txt" - | head -1 | cut -c6-90)"
  else
    fail "$what is not caught"
  fi
  rm -rf "$sr"
}
n='docs/notes/kotlin-intrinsics.md'
control="$tmp/plant-control"; mkdir -p "$control/docs/notes/kotlin-intrinsics"
cp "$note" "$control/docs/notes/kotlin-intrinsics.md"; cp "$ev"/*.tsv "$ev"/census.txt "$control/docs/notes/kotlin-intrinsics/"; cp -r "$ev/m7" "$control/docs/notes/kotlin-intrinsics/"
python3 "$here/tools/catalog5.py" "$control" "$stdlib" "$here/expected" > "$control/out.txt" 2>&1
if grep '^FAIL' "$control/out.txt" | sort | comm -13 "$tmp/base-fails.txt" - | grep -q .; then
  fail "an unchanged copy is caught (the plants would be vacuous): $(grep '^FAIL' "$control/out.txt" | sort | comm -13 "$tmp/base-fails.txt" - | head -1 | cut -c6-90)"
else echo "   ok an unchanged copy is not caught (the control of the plants below)"; fi
rm -rf "$control"
plant "a row deleted" "$n" '/^| `throwNpe()V`/d'
plant "a row twice" "$n" '/^| `throwNpe()V`/p'
plant "a modeled row made rejected" "$n" 's/| `checkNotNull(Ljava\/lang\/Object;)V` | public static | K=43, A=2 | C=87, D=102; J5=0 | modeled (`check.nonnull`, L29) | 1 (class); 2 (resolution, behaviour)/| `checkNotNull(Ljava\/lang\/Object;)V` | public static | K=43, A=2 | C=87, D=102; J5=0 | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected)/'
plant "a rejected row made modeled" "$n" 's/| `throwNpe()V` | public static | none on record | 0 (all seven) | rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected)/| `throwNpe()V` | public static | none on record | 0 (all seven) | modeled (`check.nonnull`, L29) | 1 (class); 2 (resolution, behaviour)/'
plant "task 2's row made rejected" "$n" 's/| KU1'"'"'s K row (task 2) | 1 (class); 2 (resolution, behaviour); linked by M6-T2f (`c67119fbb`) |/| rejected (`UNKNOWN_EXTERNAL`, R) | none (rejected) |/'
# M7-T8: KI2's cells, the label sentence, section 10 and the census files (catalog5.py checks 3 and 5b)
plant "task 2's row back to not linked" "$n" 's/| KU1'"'"'s K row (task 2) | 1 (class); 2 (resolution, behaviour); linked by M6-T2f (`c67119fbb`) |/| KU1'"'"'s K row (task 2) | none (task 2; not linked) |/'
plant "task 2's link with another commit" "$n" 's/| 1 (class); 2 (resolution, behaviour); linked by M6-T2f (`c67119fbb`) |/| 1 (class); 2 (resolution, behaviour); linked by M6-T2f (`c67119fbc`) |/'
plant "task 2's link with condition 2 dropped" "$n" 's/| 1 (class); 2 (resolution, behaviour); linked by M6-T2f (`c67119fbb`) |/| 1 (class); linked by M6-T2f (`c67119fbb`) |/'
plant "an M7 cell one site off" "$n" 's/| K=43, A=2 | C=87, D=102; J5=0 |/| K=43, A=2 | C=86, D=102; J5=0 |/'
plant "an M7 cell's C and D swapped" "$n" 's/| K=1233, A=3 | C=1150, D=472; J5=0 |/| K=1233, A=3 | C=472, D=1150; J5=0 |/'
plant "an M7 zero row given the nonzero form" "$n" 's/^| `throwNpe()V` | public static | none on record | 0 (all seven) |/| `throwNpe()V` | public static | none on record | C=0, D=0; J5=0 |/'
plant "an M7 row left pending" "$n" 's/^| `compare(JJ)I` | public static | none on record | C=1, D=0; J5=0 |/| `compare(JJ)I` | public static | none on record | none on record (M7 to fill) |/'
plant "a label sentence naming another version" "$n" 's/`D` is lets-plot-datamodel 4.11.0;/`D` is lets-plot-datamodel 4.10.0;/'
plant "a section 10 total" "$n" 's/There are \*\*2,039 sites\*\*/There are **2,040 sites**/'
plant "a section 10 percentage" "$n" 's/1,880 sites (92.2%)/1,880 sites (92.3%)/'
plant "a section 10 remainder" "$n" 's/3 `compare(II)I`, 1 `compare(JJ)I`/3 `compare(II)I`, 2 `compare(JJ)I`/'
plant "a census file's count" 'docs/notes/kotlin-intrinsics/m7/intrinsics-lets-plot-commons.txt' 's/^compare(II)I\t3$/compare(II)I\t4/'
plant "a census file's total" 'docs/notes/kotlin-intrinsics/m7/intrinsics-lets-plot-datamodel.txt' 's/^total\t616$/total\t617/'
plant "a census file's jar hash" 'docs/notes/kotlin-intrinsics/m7/intrinsics-joda-time.txt' '1s/SHA-256 6bbe/SHA-256 6bbf/'
plant "a Java library's census given a site" 'docs/notes/kotlin-intrinsics/m7/intrinsics-commons-codec.txt' 's/^compare(JJ)I\t0$/compare(JJ)I\t1/; s/^total\t0$/total\t1/'
plant "a census file's count with its total" 'docs/notes/kotlin-intrinsics/m7/intrinsics-lets-plot-commons.txt' 's/^compare(II)I\t3$/compare(II)I\t4/; s/^total\t1423$/total\t1424/'
plant "a census line not declared" 'docs/notes/kotlin-intrinsics/m7/intrinsics-lets-plot-commons.txt' 's/^total\t1423$/checkNotNullParameter(Ljava\/lang\/Object;Ljava\/lang\/String;)Z (not declared)\t0\ntotal\t1423/'
plant "an effect cell of another method" "$n" 's/| `throwNpe()V` \(.*\)| Always throws `kotlin.KotlinNullPointerException`. |/| `throwNpe()V` \1| Always throws `java.lang.NullPointerException`. |/'
plant "a null test claimed where there is none" "$n" 's/| `throwIllegalState()V` \(.*\)| Always throws `java.lang.IllegalStateException`. |/| `throwIllegalState()V` \1| Null throws `IllegalStateException`. |/'
plant "an access cell" "$n" 's/| `<init>()V` | private instance |/| `<init>()V` | public static |/'
plant "a seen cell" "$n" 's/| `checkNotNull(Ljava\/lang\/Object;)V` | public static | K=43, A=2 |/| `checkNotNull(Ljava\/lang\/Object;)V` | public static | K=44, A=2 |/'
plant "an oldest cell" "$n" 's/| 1.1.0 (H1; `@SinceKotlin("1.1")`) | Null-aware primitive floating equality; unboxes wrappers. |$/| 1.0.0 (H0; runtime jar) | Null-aware primitive floating equality; unboxes wrappers. |/'
plant "a count sentence" "$n" 's/1,305 direct invocation sites/1,306 direct invocation sites/'
plant "methods.tsv's count" 'docs/notes/kotlin-intrinsics/methods.tsv' 's/^checkNotNull(Ljava\/lang\/Object;)V\tpublic static\tnone\t43\t/checkNotNull(Ljava\/lang\/Object;)V\tpublic static\tnone\t42\t/'
plant "history.tsv's first jar" 'docs/notes/kotlin-intrinsics/history.tsv' '/^kotlin-stdlib-1.3.60.jar\t.*\tthrowJavaNpe()V\t/d'
plant "the quotation of L29's M6 row" "$n" 's/It is `check.nonnull` of the first argument; its message is popped as the text entry below. No other catalog proposal is adopted."/It is `check.nonnull` of the second argument; its message is popped as the text entry below. No other catalog proposal is adopted."/'
plant "section 5's record of the outcome" "$n" 's/the exact descriptor as `check.nonnull` of the first argument, with its `ldc` message popped as a text entry the way `checkNotNullParameter`'"'"'s is, and recognition of owner, name, descriptor and class-file origin as for the other three; M6-T1c lifts it\./the exact descriptor as `check.nonnull` of the first argument; it stays rejected here./'
plant "the class hash" 'docs/notes/kotlin-intrinsics/census.txt' 's/^class kotlin\/jvm\/internal\/Intrinsics sha256=e058/class kotlin\/jvm\/internal\/Intrinsics sha256=0000/'
if [ -f "$tmp/doc.json" ]; then
  python3 - "$tmp/doc.json" "$tmp/doc-planted.json" <<'PY'
import json, sys
d = json.load(open(sys.argv[1]))
for m in d["methods"]:
    if m["id"].endswith("#checkNotNull1([I)V"):
        m["body"] = [s for s in m["body"] if s["k"] != "check.nonnull"]      # the check dropped: a wrong model of the modeled row
    if m["id"].endswith("#throwNpe0()V"):
        m["refused"] = [r for r in m["refused"] if r["code"] != "UNKNOWN_EXTERNAL"] or [{"code": "UNSUPPORTED_INSN", "detail": "invokestatic", "at": 0}]
    if m["id"].endswith("#compareII(II)I"):    # M6-T2f's reviewer step: task 2's K row refused as before M6-T2f
        m.pop("body", None); m.pop("locals", None)
        m["refused"] = [{"code": "UNKNOWN_EXTERNAL", "detail": "kotlin.jvm.internal.Intrinsics#compare(II)I", "at": 2}]
json.dump(d, open(sys.argv[2], "w"))
PY
  if python3 "$here/tools/calls5.py" "$tmp/doc-planted.json" "$here/probes/Calls5.asm" "$note" "$here/expected/calls5.tsv" > "$tmp/calls5-planted.txt"; then
    fail "a document with the check dropped from checkNotNull1, the UNKNOWN_EXTERNAL dropped from throwNpe0 and compareII refused is not caught"
  else
    c="$(grep -c '^FAIL' "$tmp/calls5-planted.txt")"
    if [ "$c" -ge 6 ] && grep -q '^FAIL compareII: row' "$tmp/calls5-planted.txt"; then
      echo "   ok a planted document: $c checks FAIL (the pin and the catalog, for each of the three)"; else fail "a planted document: only $c check(s) FAIL"; fi
  fi
fi

echo "== 5. the historical jars (tools/history5.py), when a reviewer's probe has downloaded them"
hist="$root/build/m6-t5-review/history"
if [ -d "$hist" ] && [ "$(ls "$hist"/*.jar 2>/dev/null | wc -l)" -ge 15 ]; then
  if python3 "$here/tools/history5.py" "$root" "$hist" > "$tmp/history5.txt" 2>&1 && cmp -s "$tmp/history5.txt" "$here/expected/history5.txt"; then
    echo "   ok history5.py's output is expected/history5.txt byte for byte"
  else
    diff "$here/expected/history5.txt" "$tmp/history5.txt" | head -10 | sed 's/^/   /'; fail "history5.py differs from expected/history5.txt"
  fi
else
  echo "   skip (no jars under build/m6-t5-review/history; expected/history5.txt is the reviewer's pinned reading of them)"
fi

echo "== 6. the pinned L29 M6 row (expected/l29-m6.txt) is the text's, where the text is reachable"
l29=""
if git -C "$root" rev-parse --verify -q M6-T1a > /dev/null 2>&1; then l29="$(git -C "$root" show M6-T1a:docs/ir-spec.md 2>/dev/null | grep -F 'M6 adds one exact row' || true)"; fi
[ -n "$l29" ] || l29="$(grep -F 'M6 adds one exact row' "$root/docs/ir-spec.md" 2>/dev/null || true)"
if [ -n "$l29" ]; then
  if [ "$l29" = "$(cat "$here/expected/l29-m6.txt")" ]; then echo "   ok expected/l29-m6.txt is L29's M6 row of the reachable text"; else echo "   $l29" | cut -c1-200; fail "expected/l29-m6.txt differs from the reachable text's L29 M6 row (re-pin after reading the text's change)"; fi
else
  echo "   skip (neither branch M6-T1a nor docs/ir-spec.md carries L29's M6 row here; expected/l29-m6.txt is its pin from M6-T1a at aeb6b75a)"
fi

echo "== 6b. expected/ku1-link.txt's commit is Merge M6-T2f on this history, where git reaches it"
link="$(sed -n 's/.*(`\([0-9a-f]*\)`)$/\1/p' "$here/expected/ku1-link.txt")"
if git -C "$root" rev-parse --verify -q HEAD > /dev/null 2>&1; then
  if [ -n "$link" ] && [ "$(git -C "$root" log -1 --format=%s "$link" 2>/dev/null)" = "Merge M6-T2f" ] && git -C "$root" merge-base --is-ancestor "$link" HEAD 2>/dev/null; then
    echo "   ok $link is Merge M6-T2f, an ancestor of HEAD"
  else fail "expected/ku1-link.txt's commit \`$link\` is not Merge M6-T2f on HEAD's history"; fi
else
  echo "   skip (no git history at $root)"
fi

echo "== 7. expected/m7-libs.tsv is realworld/libs.toml's seven libraries"
libs_vs_pin() {   # <libs.toml> <pin>: exit 0 when the pin is the file's seven libraries
python3 - "$1" "$2" <<'PY'
import sys, tomllib
libs = {e["name"]: e for e in tomllib.load(open(sys.argv[1], "rb"))["library"]}
pin = [x.split("\t") for x in open(sys.argv[2]).read().splitlines() if x and not x.startswith("#")]
bad = [p[1] for p in pin if p[1] not in libs or (libs[p[1]]["coordinates"].rsplit(":", 1)[1], libs[p[1]]["file"], libs[p[1]]["sha256"]) != (p[2], p[3], p[4])]
if bad or {p[1] for p in pin} != set(libs) or len(pin) != 7:
    print(f"   libs.toml {sorted(libs)}; pin {[p[1] for p in pin]}; differ: {bad}")
    sys.exit(1)
PY
}
if libs_vs_pin "$root/realworld/libs.toml" "$here/expected/m7-libs.tsv"; then echo "   ok the pin's name, version, jar and SHA-256 are libs.toml's, for exactly its seven libraries"
else fail "expected/m7-libs.tsv differs from realworld/libs.toml"; fi
sed '/^J5\tjoda-time\t/s/\t6bbe/\t6bbf/' "$here/expected/m7-libs.tsv" > "$tmp/m7-libs-planted.tsv"
if cmp -s "$tmp/m7-libs-planted.tsv" "$here/expected/m7-libs.tsv"; then fail "could not plant a hash in a copy of expected/m7-libs.tsv"
elif libs_vs_pin "$root/realworld/libs.toml" "$tmp/m7-libs-planted.tsv" > /dev/null; then fail "a copy of the pin with joda-time's SHA-256 changed is not caught"
else echo "   ok a copy of the pin with joda-time's SHA-256 changed is caught"; fi

echo "== 8. the reviewer's recount of the seven libraries' Intrinsics sites (tools/m7count5.py), when the jars are there"
python3 "$here/tools/m7count5.py" "$root" "$root/realworld/jars" "$here/expected" > "$tmp/m7count5.txt" 2>&1; rc=$?
sed 's/^/   /' "$tmp/m7count5.txt" | sed 's/^   FAIL/FAIL/' | cut -c1-200
if [ "$rc" = 3 ]; then :; elif [ "$rc" != 0 ]; then fail "m7count5.py: the recount differs from the census files (above)"
else   # the plant: a census copy changed consistently (one count and its total) is caught by the recount
  sr="$tmp/plant-m7count"; mkdir -p "$sr/docs/notes/kotlin-intrinsics"; cp -r "$ev/m7" "$sr/docs/notes/kotlin-intrinsics/"
  sed -i 's/^compare(II)I\t3$/compare(II)I\t4/; s/^total\t1423$/total\t1424/' "$sr/docs/notes/kotlin-intrinsics/m7/intrinsics-lets-plot-commons.txt"
  python3 "$here/tools/m7count5.py" "$sr" "$root/realworld/jars" "$here/expected" > "$tmp/m7count5-planted.txt" 2>&1; rc=$?
  if [ "$rc" = 1 ] && grep -q '^FAIL lets-plot-commons (C): compare(II)I: census 4, recount 3' "$tmp/m7count5-planted.txt"; then
    echo "   ok a census copy with compare(II)I 4 and its total 1424 in lets-plot-commons is caught by the recount"
  else fail "a census copy with compare(II)I 4 and its total 1424 is not caught by the recount (exit $rc)"; fi
  rm -rf "$sr"
fi

if [ "$fails" = 0 ]; then echo "M6-T5 review: all ok"; else echo "M6-T5 review: $fails FAIL"; fi
[ "$fails" = 0 ]

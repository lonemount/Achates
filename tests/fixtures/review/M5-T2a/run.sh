#!/usr/bin/env bash
# Reviewer probes for M5-T2a, step 0: "Task 2: the design" of plan/M5-tasks.md (E1 the table of 35 JDK methods, E2 the link, E3
# the Error check), before any text or code (docs/reviews/M5-T2a.md, "Step 0"). Round 1 attacked the first form; round 2 attacks the
# redesign of decision "M5-T2a redesign" (E3 a closed grammar G over the closure by invokestatic alone, initializers left to
# clinit_ok; E2 L19's link with the row). Usage, from anywhere:
#   tests/fixtures/review/M5-T2a/run.sh [--deep] [--update] [<repo root>]     (default: the current directory)
# Exit 0 when the outputs equal expected/probes.txt and expected/rows.txt and each pass and note still shows; --update rewrites the
# pins (read their diff).
#
# The property (plan/M5.md, "Reviewer scope", and "Task 2: the design"'s question; docs/promise/assumptions.md, standing condition 2
# and section 5): a call that E2 links reaches only JDK code whose E3 listing shows it, and every outcome of that code is one its
# model can give: the pinned JDK's value, exception class and writes, and never an Error.
# The probes: tools/Probe2a.java reads the redesigned E3 again (G, over the pinned JDK's class files read raw, with JVMS 5.4.3.3 and
# 5.4.4) for the 35 rows and compares it with the note's GClosure.java output row by row; plants one closure per clause or reading
# the round asks about and runs each on the pinned JVM; asks the pinned JVM which of the rows' classes it has initialized before
# main; runs the E2 probes (the .asm listings here and the generated ItfAbs); Rows.java runs every row at its edges in three JVMs
# (interpreted, C1, C2 with HotSpot's intrinsics), which must agree. Today's lifter is asked about FakeMath and ItfAbs (`achates
# extract`). README.md has the table: round 1's F1 and F2 (answered by the redesign), the passes, and round 2's notes.
#
# The text's round 1 (docs/reviews/M5-T2a.md, "The text, round 1"): tools/Text2a.java reads the builder-trusted text's rules for the 29
# admitted rows again (naming.md's behaviour, ir-spec 7.2's order of exceptions and writes, ownership 5.2's summaries and equal-path
# copy) and compares them with the JVM in three JVMs, with nine planted wrong readings that must each disagree; the text's tables are
# audited against G's reading; Template.asm (F1) is extracted on three class paths, which give one document where the text asks for
# a template entry in one case only; --deep runs JavaPkg.asm (N4). The F1 check fails while the text's rule stands.
# The text's round 2 (docs/reviews/M5-T2a.md, "The text, round 2"): tools/Template2a.py reads the new entry rule again (D the record
# ids, U the UNKNOWN_EXTERNAL details of refused records and rejected manifest entries, entries U minus D) on Template.asm's documents
# with and without --closure (R4-P1), Receiver.asm's two worlds (F2: a static and an instance callee give one document, and the text
# prints a signature from the descriptor) and Recorded.asm (F3: a detail spells a control character as U+FFFD, a record id does not).
# The F2 and F3 checks fail while the documents show them and the text says nothing of the receiver or of the replacement.
# The text's round 3 (docs/reviews/M5-T2a.md, "The text, round 3"): tools/Form2a.py reads the repair 088f88be again (R on the ids
# and the details, naming.md's form with its escapes and orders) and renders each document's template; Escapes.asm puts the sort,
# dedup and escape rules where readings differ; six planted wrong readings must each change the output (R5-P0 to R5-P4); --deep has
# the pinned Lean read Escapes.asm's template.
#
# M6-T1b's reviewer step (docs/reviews/M6-T1b.md, 2026-10-19): the checker spells a control character of a generated detail as the
# lifter does (ownership.md section 7), so Recorded.asm's N8 lines of probes.txt moved to the sanitized spelling, and the N8 check
# above became three checks of the closed finding; nothing else of the pins moved.
# None of the files carries the fixture marker: the reason codes are M5-T2a's text's to name, and the set waits for the JDK tasks
# (STATUS.md, "Waiting fixtures"). M5-T2c's reviewer step brings the extract lines to the pipeline that links the rows. No golden;
# the CLI's install gives the test assembler (achates.fixture.Assembler), ASM and `achates extract`. About 10 CPU s. --deep adds G
# over every static method of the image, and the note's GClosure.java over java.base's (when the tree has it), compared.
set -u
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
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
# M5-T10b (R3): the JVMs this set starts write the gate's class-loading log as well, the trace that cuts its install (`cli loaded`):
# a `java` first on PATH that adds JAVA_OPTS' -Xlog:class+load option and no other.
mkdir -p "$tmp/jvm" && printf '#!/bin/sh\nlog=""; for o in ${JAVA_OPTS:-}; do case "$o" in -Xlog:class+load*) log="$log $o" ;; esac; done\nexec "%s" $log "$@"\n' \
  "$(command -v java)" > "$tmp/jvm/java" && chmod +x "$tmp/jvm/java" && PATH="$tmp/jvm:$PATH"
fails=0; oks=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; oks=$((oks + 1)); }

for t in java javac python3; do command -v "$t" > /dev/null || { echo "M5-T2a review: FAIL $t is not on PATH" >&2; exit 1; }; done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M5-T2a review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
for j in fixture asm asm-tree; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M5-T2a review: FAIL no $j jar in $lib" >&2; exit 1; }
done
note="$root/docs/notes/m5-t2a-redesign"
[ -f "$note/g-closure.txt" ] || { echo "M5-T2a review: FAIL no $note/g-closure.txt (the redesign's note)" >&2; exit 1; }
cp="$lib/*"
jvm=(-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData)

javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -cp "$cp" -d "$tmp/cls" \
  "$here/tools/Probe2a.java" "$here/Rows.java" "$here/tools/Text2a.java" "$here/tools/Words2a.java" > "$tmp/javac.txt" 2>&1 \
  || { echo "M5-T2a review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }

# The pinned output: G's reading and the comparison with the note, the plants, the initialization order, the E2 probes, and today's
# lifter on two of them. The JVMs run one at a time (a container's JVMs at once account more CPU than alone).
out="$tmp/probes.txt"
{
  echo "== G (tools/Probe2a.java --g, with the note's g-closure.txt)"
  java "${jvm[@]}" -XX:TieredStopAtLevel=1 -Xmx128m -cp "$tmp/cls:$cp" review.Probe2a --g "$note/g-closure.txt" 2>&1 || echo "EXIT $?"
  echo "== planted closures, and a method of the image (tools/Probe2a.java --plant)"
  java "${jvm[@]}" -XX:TieredStopAtLevel=1 -Xmx128m --add-exports jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED \
    -cp "$tmp/cls:$cp" review.Probe2a --plant 2>&1 || echo "EXIT $?"
  echo "== initialization before main (tools/Probe2a.java --init)"
  java "${jvm[@]}" -XX:TieredStopAtLevel=1 -Xmx64m -cp "$tmp/cls:$cp" review.Probe2a --init "$tmp/cls" 2>&1 || echo "EXIT $?"
  echo "== E2 probes on the pinned JVM (tools/Probe2a.java --e2)"
  java "${jvm[@]}" -XX:TieredStopAtLevel=1 -Xmx64m -cp "$tmp/cls:$cp" review.Probe2a --e2 "$here" "$tmp/e2" 2>&1 || echo "EXIT $?"
  # The M5-T2c reviewer step: the lifter that links E2's rows (step 1 of M5-T2c), on the four E2 probes. FakeMath: the class path's
  # java/lang/Math is the image's (2.6), so the call links the model of the JDK's Math.abs, which the JVM runs; ItfAbs: an
  # InterfaceMethodref (L19 (a)); NarrowFill: constants out of the narrow types' ranges (3.2.3, L19 (d)) and the range fill that E3 blocks;
  # ZBool: a class whose f passes a [Z for a [B does not verify, so no run lifts its g (arraycopy of two [B) either.
  echo "== the lifter under E2 (achates extract; M5-T2c's reviewer step): FakeMath, ItfAbs, NarrowFill, ZBool"
  printdoc() {
    python3 - "$1" <<'EOF2'
import json, sys
doc = json.load(open(sys.argv[1]))
for m in doc["methods"]:
    print(m["id"], "lifted" if "body" in m else "refused " + ", ".join(r["code"] + (":" + r["detail"] if "detail" in r else "") for r in m.get("refused", [])))
EOF2
  }
  e2extract() {   # <label> <extract options...>
    local label="$1"; shift
    if ACHATES_NO_REBUILD=1 "$root/bin/achates" extract --compiler=assembler "$@" --out="$tmp/e2-$label.json" > "$tmp/e2-$label.txt" 2>&1; then printdoc "$tmp/e2-$label.json"
    else echo "$label: extract exits with an error: $(grep -o 'does not verify on this JVM' "$tmp/e2-$label.txt" | head -1)"; fi
  }
  e2extract fake-itf --classpath="$tmp/e2/FakeMath:$tmp/e2/ItfAbs" --entry='review.UseMath#f(I)I' --entry='review.ItfAbs#f(I)I' --closure
  e2extract narrow --classpath="$tmp/e2/NarrowFill" --entry='review.NarrowFill#f_z()I' --entry='review.NarrowFill#f_z4()I' \
    --entry='review.NarrowFill#f_b()I' --entry='review.NarrowFill#f_c()I' --entry='review.NarrowFill#f_s()I'
  e2extract zbool-g --classpath="$tmp/e2/ZBool" --entry='review.ZB49#g([B)I' --entry='review.ZB50#g([B)I'
  e2extract zbool-f --classpath="$tmp/e2/ZBool" --entry='review.ZB49#f()I'
  # The text's round 1, F1 (Template.asm): one caller of kotlin.ranges.RangesKt___RangesKt.coerceAtLeast(II)I extracted (entry f, no
  # --closure) on three class paths: with the pinned kotlin-stdlib jar (the CLI's own: a platform callee), alone (a callee in no
  # class), and with a user's class of that name (an analysed class). The text asks for a template entry in the first case only.
  echo "== the text's round 1, F1: one caller on three class paths (Template.asm; achates extract, no --closure)"
  java "${jvm[@]}" -XX:TieredStopAtLevel=1 -Xmx64m -cp "$tmp/cls:$cp" review.Words2a --write "$here" "$tmp/words" 2>&1 || echo "EXIT $?"
  kstd="$(ls "$lib"/kotlin-stdlib-[0-9]*.jar | head -1)"
  for v in "pinned-stdlib:$tmp/words/kt-caller:$kstd" "no-class:$tmp/words/kt-caller" "user-class:$tmp/words/kt-caller:$tmp/words/kt-user"; do
    name="${v%%:*}"
    if ACHATES_NO_REBUILD=1 "$root/bin/achates" extract --compiler=assembler --classpath="${v#*:}" --entry='review.UseKt#f(I)I' \
        --out="$tmp/kt-$name.json" > "$tmp/kt-$name.txt" 2>&1; then
      echo "$name: document sha256 $(sha256sum < "$tmp/kt-$name.json" | cut -c1-64)"
    else
      echo "$name: extract exits with an error:"; cat "$tmp/kt-$name.txt"
    fi
  done
  echo "the document of all three:"; cat "$tmp/kt-pinned-stdlib.json"
  if ACHATES_NO_REBUILD=1 "$root/bin/achates" extract --compiler=assembler --classpath="$tmp/words/kt-caller:$tmp/words/kt-user" \
      --entry='review.UseKt#f(I)I' --closure --out="$tmp/kt-user-closure.json" > /dev/null 2>&1; then
    python3 - "$tmp/kt-user-closure.json" <<'PY'
import json, sys
for m in json.load(open(sys.argv[1]))["methods"]:
    print("user-class with --closure:", m["id"], "lifted" if "body" in m else "refused")
PY
  else
    echo "user-class with --closure: extract exits with an error"
  fi
  # The text's round 2 (docs/reviews/M5-T2a.md, "The text, round 2"): the new entry rule of ir-spec 7.2 and naming.md read again
  # (tools/Template2a.py) on each document and its manifest (`achates check`): Template.asm's three class paths with and without
  # --closure, Receiver.asm's two worlds (F2), Recorded.asm (F3).
  echo "== the text's round 2: the template's entry rule (tools/Template2a.py) on Template.asm, Receiver.asm (F2) and Recorded.asm (F3)"
  # A document is extracted once (the F1 lines above wrote four of them) and checked once per distinct content: the manifest is a
  # function of the document's bytes, and five of Template.asm's six documents are one.
  pairs=()
  add_pair() {  # <label> <document>: check it (or reuse the manifest of the same bytes), and queue the pair for Template2a
    local sum
    sum="$(sha256sum < "$2" | cut -c1-64)"
    [ -f "$tmp/man-$sum.json" ] || ACHATES_NO_REBUILD=1 "$root/bin/achates" check --out="$tmp/man-$sum.json" "$2" > /dev/null 2>&1 \
      || { echo "$1: check exits with an error"; return; }
    pairs+=("$1=$2,$tmp/man-$sum.json")
  }
  extract_pair() {  # <label> <extract options...>
    local label="$1"; shift
    if ACHATES_NO_REBUILD=1 "$root/bin/achates" extract --compiler=assembler "$@" --out="$tmp/r2-$label.json" > /dev/null 2>&1; then
      add_pair "$label" "$tmp/r2-$label.json"
    else
      echo "$label: extract exits with an error"
    fi
  }
  for name in pinned-stdlib no-class user-class; do add_pair "kt-$name" "$tmp/kt-$name.json"; done
  extract_pair kt-pinned-stdlib-closure --classpath="$tmp/words/kt-caller:$kstd" --entry='review.UseKt#f(I)I' --closure
  extract_pair kt-no-class-closure --classpath="$tmp/words/kt-caller" --entry='review.UseKt#f(I)I' --closure
  add_pair kt-user-class-closure "$tmp/kt-user-closure.json"
  for w in static instance; do
    extract_pair "recv-$w" --classpath="$tmp/words/recv-$w" --entry='review.UseExt#f(Lreview/Ext;I)I'
    echo "recv-$w: document sha256 $(sha256sum < "$tmp/r2-recv-$w.json" | cut -c1-64)"
  done
  java "${jvm[@]}" -XX:TieredStopAtLevel=1 -Xmx64m -cp "$tmp/cls:$cp" review.Words2a --kinds "$tmp/words/recv-static" "$tmp/words/recv-instance" 2>&1 \
    || echo "EXIT $?"
  extract_pair recorded --classpath="$tmp/words/recorded" --entry='review.Nel#f(I)I' --entry='review.Nel#k(I)I' --entry='review.Nel2#f([I)V' \
    --entry='review.Nel3#f(I)I' --closure
  python3 "$here/tools/Template2a.py" "${pairs[@]}" 2>&1 || echo "EXIT $?"
  # The text's round 3 (docs/reviews/M5-T2a.md, "The text, round 3"): the repaired rule (R on both sides) and naming.md's form read
  # again (tools/Form2a.py, the header and model line taken from naming.md's example) on the same pairs and Escapes.asm's document;
  # then six planted wrong readings of the form, each counted by the lines it changes.
  echo "== the text's round 3: the template by the repaired rule and form (tools/Form2a.py) on the documents above and Escapes.asm"
  extract_pair escapes --classpath="$tmp/words/escapes" --entry='review.Esc#r(I)I' --entry='review.Esc#b(I)I' --closure
  python3 "$here/tools/Form2a.py" "$root/docs/naming.md" "${pairs[@]}" > "$tmp/form.txt" 2>&1 || echo "EXIT $?" >> "$tmp/form.txt"
  cat "$tmp/form.txt"
  for p in sort-escaped utf16 dedup-replaced d-unreplaced hex-lower signature; do
    python3 "$here/tools/Form2a.py" "$root/docs/naming.md" --plant "$p" "${pairs[@]}" > "$tmp/form-$p.txt" 2>&1
    echo "plant $p: $(diff "$tmp/form.txt" "$tmp/form-$p.txt" | grep -c '^[<>]') lines differ"
  done
} > "$out"

# Rows.java in three JVMs: the outputs must be equal (P5), and the interpreter's is pinned.
rows="$tmp/rows.txt"
java "${jvm[@]}" -Xint -Xmx128m -cp "$tmp/cls" review.Rows > "$rows" 2>&1 || fail "Rows.java (interpreted) exits with an error"
java "${jvm[@]}" -XX:TieredStopAtLevel=1 -Xbatch -Xmx128m -cp "$tmp/cls" review.Rows --warm 1500 > "$tmp/rows-c1.txt" 2>&1 \
  || fail "Rows.java (C1) exits with an error"
java "${jvm[@]}" -XX:-TieredCompilation -XX:CompileThreshold=1000 -Xbatch -Xmx128m -XX:+UnlockDiagnosticVMOptions -XX:+PrintIntrinsics \
  -cp "$tmp/cls" review.Rows --warm 1500 > "$tmp/rows-c2raw.txt" 2>&1 || fail "Rows.java (C2) exits with an error"
grep -v '^ *@' "$tmp/rows-c2raw.txt" > "$tmp/rows-c2.txt"
# Which rows ran as HotSpot's intrinsics under C2: code that no bytecode listing shows (N1). Printed, not pinned (the CPU's
# instructions decide some); System.arraycopy and Object.clone (copyOf's) are intrinsics on every platform.
intr="$(grep -oE '(java\.lang\.(Integer|Long|Math|System|Object)|java\.util\.Arrays)::[A-Za-z]+ \([0-9]+ bytes\) +\(intrinsic' "$tmp/rows-c2raw.txt" \
  | sed 's/ (.*//' | sort -u | tr '\n' ' ')"
echo "C2 intrinsics among the rows' code: $intr"
case " $intr" in *" java.lang.System::arraycopy "*" java.lang.Object::clone "*|*" java.lang.Object::clone "*" java.lang.System::arraycopy "*)
  ok "N1: under C2 the rows ran as intrinsics (System.arraycopy and Object.clone among them)" ;;
  *) fail "N1: no arraycopy and clone intrinsics in the C2 run" ;; esac
if cmp -s "$rows" "$tmp/rows-c1.txt" && cmp -s "$rows" "$tmp/rows-c2.txt"; then ok "P5: Rows.java gives the same $(wc -l < "$rows") lines interpreted, under C1 and under C2 (warmed past the compile threshold)"
else diff "$rows" "$tmp/rows-c1.txt" | head -10; diff "$rows" "$tmp/rows-c2.txt" | head -10; fail "P5: Rows.java's three JVMs disagree (above)"; fi

# The text's round 1 (tools/Text2a.java): the text's rules for the 29 admitted rows, read again from the text alone, against the JVM in
# three JVMs: interpreted, C1, and C2 compiling only the typed methods that call the rows (so the intrinsics run there). The three
# outputs must be equal; the interpreter's is pinned. Then the nine planted wrong readings, each of which must disagree on its line.
text="$tmp/text.txt"
java "${jvm[@]}" -Xint -Xmx128m -cp "$tmp/cls" review.Text2a > "$text" 2>&1 || fail "Text2a (interpreted) exits with an error"
java "${jvm[@]}" -XX:TieredStopAtLevel=1 -Xbatch -Xmx128m -cp "$tmp/cls" review.Text2a --rounds 2 > "$tmp/text-c1.txt" 2>&1 \
  || fail "Text2a (C1) exits with an error"
java "${jvm[@]}" -XX:-TieredCompilation -XX:CompileThreshold=100 -Xbatch -Xmx128m -XX:CompileCommand=quiet \
  '-XX:CompileCommand=compileonly,review.Text2a::jvm*' -XX:+UnlockDiagnosticVMOptions -XX:+PrintIntrinsics \
  -cp "$tmp/cls" review.Text2a --rounds 2 > "$tmp/text-c2raw.txt" 2>&1 || fail "Text2a (C2) exits with an error"
grep -v '^ *@' "$tmp/text-c2raw.txt" > "$tmp/text-c2.txt"
java "${jvm[@]}" -XX:TieredStopAtLevel=1 -Xmx128m -cp "$tmp/cls" review.Text2a --plants > "$tmp/plants.txt" 2>&1 \
  || fail "Text2a --plants exits with an error"
cat "$tmp/plants.txt"
tintr="$(grep -oE '(java\.lang\.(Integer|Long|Math|System|Object)|java\.util\.Arrays)::[A-Za-z]+ \([0-9]+ bytes\) +\(?intrinsic' "$tmp/text-c2raw.txt" \
  | sed 's/ (.*//' | sort -u | tr '\n' ' ')"
echo "C2 intrinsics in Text2a's calls of the rows: $tintr"

if [ "$update" = 1 ]; then
  mkdir -p "$here/expected"; cp "$out" "$here/expected/probes.txt"; cp "$rows" "$here/expected/rows.txt"; cp "$text" "$here/expected/text.txt"
  echo "wrote $here/expected/probes.txt ($(wc -l < "$out") lines), expected/rows.txt ($(wc -l < "$rows") lines) and expected/text.txt ($(wc -l < "$text") lines)"
fi
for p in probes rows text; do
  if diff "$here/expected/$p.txt" "$tmp/$p.txt" > "$tmp/$p.diff"; then ok "the output equals expected/$p.txt ($(wc -l < "$here/expected/$p.txt") lines)"
  else head -40 "$tmp/$p.diff"; fail "the output differs from expected/$p.txt (above: < pin, > now)"; fi
done

# Each pass and note, as lines of the output that show it (README.md says why each is one).
has() { grep -qxF -- "$2" "$3" && ok "$1" || fail "$1: no line '$2'"; }
starts() { grep -q "^$(printf '%s' "$2" | sed 's/[][\.*^$/]/\\&/g')" "$3" && ok "$1" || fail "$1: no line that starts '$2'"; }
M='java/lang/Math#'; A='java/util/Arrays#'; I='java/lang/Integer#'; L='java/lang/Long#'
C='java/lang/System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V'
has "R2-P1: G admits 29 rows, every row but the six range fills" \
  "  29 rows admitted: [$C, ${M}abs(I)I, ${M}abs(J)J, ${M}min(II)I, ${M}min(JJ)J, ${M}max(II)I, ${M}max(JJ)J, ${I}numberOfLeadingZeros(I)I, ${I}numberOfTrailingZeros(I)I, ${I}bitCount(I)I, ${I}rotateLeft(II)I, ${I}rotateRight(II)I, ${L}numberOfLeadingZeros(J)I, ${L}numberOfTrailingZeros(J)I, ${L}bitCount(J)I, ${L}rotateLeft(JI)J, ${L}rotateRight(JI)J, ${A}fill([II)V, ${A}copyOf([II)[I, ${A}fill([JJ)V, ${A}copyOf([JI)[J, ${A}fill([BB)V, ${A}copyOf([BI)[B, ${A}fill([SS)V, ${A}copyOf([SI)[S, ${A}fill([CC)V, ${A}copyOf([CI)[C, ${A}fill([ZZ)V, ${A}copyOf([ZI)[Z]" "$out"
has "R2-P1: G blocks the six range fills at rangeCheck's new IllegalArgumentException" \
  "  6 rows blocked at ${A}rangeCheck(III)V: outside at instruction 4 (offset 5): new java/lang/IllegalArgumentException: [${A}fill([IIII)V, ${A}fill([JIIJ)V, ${A}fill([BIIB)V, ${A}fill([SIIS)V, ${A}fill([CIIC)V, ${A}fill([ZIIZ)V]" "$out"
has "R2-P1: copyOf's closure is itself, Math.min and System.arraycopy, with the clone on its own type" \
  "  G: ADMITTED: 3 methods; clones [[I]; initializes [java/lang/Math, java/lang/System, java/util/Arrays], after their superclasses [java/lang/Object]" "$out"
has "R2-P1: Long.numberOfLeadingZeros calls Integer's" "  G: ${L}numberOfLeadingZeros(J)I: in G; calls [${I}numberOfLeadingZeros(I)I]" "$out"
n="$(grep -c '^  E1: class public final, super java/lang/[A-Za-z]*, module java.base; method public static' "$out")"
[ "$n" = 35 ] && ok "P1: every row is public static in a public final class of java.base (35)" || fail "P1: $n of 35 rows public static in a public final class"
has "R2-P1: the note's GClosure.java reads every row alike" \
  "== the note's GClosure.java output (docs/notes/m5-t2a-redesign/g-closure.txt): 35 of 35 rows read alike (verdict, methods, first instruction outside G, classes initialized)" "$out"
has "R2-P1: G alone admits Integer.sum, which E1 does not list (the note's section 4)" "  ${I}sum(II)I: ADMITTED, 1 methods" "$out"
# The M5-T2c reviewer step: E2 as the lifter links it (docs/ir-spec.md 7.2 E2, L19 (a) to (d), 2.6, 3.2.3)
has "E2 (M5-T2c): UseMath.f's Math.abs links: the class path's java/lang/Math is the image's (2.6), the class the JVM runs" "review.UseMath#f(I)I lifted" "$out"
has "E2 (M5-T2c): ItfAbs's InterfaceMethodref to Math.abs does not link (L19 (a))" "review.ItfAbs#f(I)I refused UNKNOWN_EXTERNAL:java.lang.Math#abs(I)I" "$out"
has "E2 (M5-T2c): fill([ZZ)V with the constant 2 does not link (3.2.3, L19 (d))" "review.NarrowFill#f_z()I refused UNKNOWN_EXTERNAL:java.util.Arrays#fill([ZZ)V" "$out"
has "E2 (M5-T2c): fill([BB)V with 300 does not link" "review.NarrowFill#f_b()I refused UNKNOWN_EXTERNAL:java.util.Arrays#fill([BB)V" "$out"
has "E2 (M5-T2c): fill([CC)V with -1 does not link" "review.NarrowFill#f_c()I refused UNKNOWN_EXTERNAL:java.util.Arrays#fill([CC)V" "$out"
has "E2 (M5-T2c): fill([SS)V with 70000 does not link" "review.NarrowFill#f_s()I refused UNKNOWN_EXTERNAL:java.util.Arrays#fill([SS)V" "$out"
has "E2 (M5-T2c): the range fill([ZIIZ)V has no model (E3 blocks it)" "review.NarrowFill#f_z4()I refused UNKNOWN_EXTERNAL:java.util.Arrays#fill([ZIIZ)V" "$out"
has "E2 (M5-T2c): ZBool's classes do not verify (f passes a [Z for a [B), so even their g, an arraycopy of two [B, is lifted in no run" "zbool-g: extract exits with an error: does not verify on this JVM" "$out"
has "E2 (M5-T2c): a run with ZB49.f stops the same way" "zbool-f: extract exits with an error: does not verify on this JVM" "$out"
has "R2-N1: a raw reading stops at wide iinc in SingleByte.initC2B, which a reading by ASM does not see" \
  "  sun/nio/cs/SingleByte#initC2B([C[C[C[C)V: BLOCKED, 1 methods; first outside sun/nio/cs/SingleByte#initC2B([C[C[C[C)V: outside at instruction 55 (offset 96): wide iinc; backward jumps 4" "$out"
P='review/plant/'
has "R2-N1: the wide forms of G's local instructions are outside the list as written, inside it as a reading by ASM takes them" \
  "  G: BLOCKED, 1 methods; first outside ${P}Wide#row(I)I: outside at instruction 2 (offset 1): wide istore; read with the wide forms in G: ADMITTED, 1 methods" "$out"
has "R2-N2: an ldc of a dynamic constant of type I is outside G by its tag, inside by the type of its value" \
  "  G: BLOCKED, 1 methods; first outside ${P}Condy#row(I)I: outside at instruction 1 (offset 0): ldc of a dynamically-computed constant k:I (CONSTANT_Dynamic); read by the type of the value pushed (I): ADMITTED, 1 methods (the bootstrap method is not an invokestatic edge)" "$out"
has "R2-N2: that ldc runs a bootstrap method: its value is a static's, and its failure is an Error" \
  "  JVM: f(1) -> row(1) returns 11; in a fresh loader f(2) -> row(1) returns 21; in a fresh loader f(-1) -> row(1) throws java.lang.BootstrapMethodError" "$out"
has "R2-N3: a Methodref to an interface does not resolve (step 1); a reading without step 1 admits it" \
  "  G: BLOCKED (the render stops), 1 methods; first outside ${P}ItfRef#row(I)I: outside at instruction 2 (offset 1): invokestatic ${P}Itf.id(I)I: a Methodref to the interface ${P}Itf: IncompatibleClassChangeError (JVMS 5.4.3.3, step 1); read with NO_STEP1: ADMITTED, 2 methods" "$out"
has "R2-N3: the JVM throws IncompatibleClassChangeError there" "  JVM: row(-5) throws java.lang.IncompatibleClassChangeError" "$out"
has "R2-N3: a class the caller cannot access stops the render; a reading of the member's flags alone admits it" \
  "  G: BLOCKED (the render stops), 1 methods; first outside ${P}HiddenRef#row(I)I: outside at instruction 2 (offset 1): invokestatic ${P}other/Hidden.id(I)I: the class ${P}other/Hidden is not accessible to ${P}HiddenRef: IllegalAccessError (JVMS 5.4.4); read with NO_CLASS_ACCESS: ADMITTED, 2 methods" "$out"
has "R2-N3: the JVM throws IllegalAccessError there" "  JVM: row(-5) throws java.lang.IllegalAccessError" "$out"
has "R2-N4: a private static method of a nestmate is accessible (JVMS 5.4.4); a reading without nestmates blocks it" \
  "  G: ADMITTED, 2 methods; read with NO_NESTMATES: BLOCKED (the render stops), 1 methods; first outside ${P}Nest\$In#row(I)I: outside at instruction 2 (offset 1): invokestatic ${P}Nest.id(I)I: ${P}Nest#id(I)I is not accessible to ${P}Nest\$In: IllegalAccessError (JVMS 5.4.4)" "$out"
has "R2-N5: G admits a loop" "  G: ADMITTED, 1 methods; backward jumps 1" "$out"
has "R2-N5: a planted loop in G does not return on one input" "  JVM: row(0) returns 0; row(1) has not returned after 100 ms" "$out"
has "R2-N5: G admits TreeInfo.firstFlag of the pinned image, and firstFlag(0L) does not return" \
  "  JVM: firstFlag(12L) returns 4; firstFlag(0L) has not returned after 100 ms" "$out"
has "R2-N6: G admits the clone of an int[][]" "  G: ADMITTED, 1 methods; clones [[[I]" "$out"
has "R2-N6: that clone shares its rows with the argument (JLS 10.7)" "  JVM: f() (m = {{1}}; c = row(m); c[0][0] = 9; return m[0][0]) returns 9" "$out"
has "R2-P3: an initializer's Error is outside G's closure: G admits the call, and the JVM's ExceptionInInitializerError is clinit_ok's" \
  "  JVM: row(-5) throws java.lang.ExceptionInInitializerError, then row(-5) throws java.lang.NoClassDefFoundError" "$out"
starts "R2-P3: the pinned JVM has not initialized Long before main" "init with flags (none): System=before Class=before String=before Integer=before Long=not Math=before" "$out"
starts "R2-P3: a program whose first use of Long is Long.bitCount runs Long's initializer inside the call" \
  "init with flags (main calls Long.bitCount): System=before Class=before String=before Integer=before Long=after" "$out"
has "F2 (answered by E2's (d)): a raw 2 passed to Arrays.fill(boolean[], boolean) stores false" "review/NarrowFill.f_z() returns 0" "$out"
has "F2 (answered by E2's (d)): a raw 300 passed to Arrays.fill(byte[], byte) stores 44" "review/NarrowFill.f_b() returns 44" "$out"
has "P2: the JVM runs the JDK's Math, not the class path's" "review/UseMath.f(-5) returns 5" "$out"
has "P2: the lifter reads java/lang/Math as the JDK's (M5-T2c: the call links the JDK's row)" "review.UseMath#f(I)I lifted" "$out"
has "P3: an InterfaceMethodref to Math.abs throws IncompatibleClassChangeError (E2's (a))" "review/ItfAbs.f(-5) throws java.lang.IncompatibleClassChangeError" "$out"
has "P3: the lifter gives the call the callee id of the row and refuses it (L19 (a))" "review.ItfAbs#f(I)I refused UNKNOWN_EXTERNAL:java.lang.Math#abs(I)I" "$out"
has "P4: a boolean[] passed as byte[] does not verify at version 49" "review/ZB49: linking throws java.lang.VerifyError" "$out"
has "P4: nor at version 50" "review/ZB50: linking throws java.lang.VerifyError" "$out"
has "P5: arraycopy out of range is ArrayIndexOutOfBoundsException, and writes nothing" \
  "$C (a, 4, b, 0, 2 ([I)) throws java.lang.ArrayIndexOutOfBoundsException; after: [I[1, 2, 3, 4, 5] [I[10, 11, 12, 13, 14]" "$rows"
has "P5: a null operand throws NullPointerException before the index check" \
  "$C (a, -1, null, 0, 1 ([I)) throws java.lang.NullPointerException; after: [I[1, 2, 3, 4, 5] [I[10, 11, 12, 13, 14]" "$rows"
has "P5: a reference arraycopy that fails leaves a partial write (E2 does not link it)" \
  "$C (Object[]{1,\"x\",3} into Integer[3] (not linked)) throws java.lang.ArrayStoreException; after: Object[1, x, 3] Integer[1, null, null]" "$rows"
has "P5: Arrays.fill checks from > to before from < 0" "${A}fill([IIII)V (len 3, 2147483647, -2147483648) throws java.lang.IllegalArgumentException; after: [I[1, 2, 3]" "$rows"
has "P5: Arrays.copyOf of the same length is a fresh array" "${A}copyOf([II)[I (len 3, 3) -> [I[1, 2, 3] (fresh); after: [I[1, 2, 3]" "$rows"

# The text's round 1 (docs/reviews/M5-T2a.md, "The text, round 1").
has "R3-P1: the text's rules for the 29 admitted rows equal the JVM on every case (40 lines: arraycopy per element type, two arrays and one)" \
  "lines: 40; lines that disagree: 0" "$text"
if cmp -s "$text" "$tmp/text-c1.txt" && cmp -s "$text" "$tmp/text-c2.txt"; then
  ok "R3-P1: Text2a gives the same $(wc -l < "$text") lines interpreted, under C1 and under C2 (the rows' calls compiled, two rounds)"
else diff "$text" "$tmp/text-c1.txt" | head -10; diff "$text" "$tmp/text-c2.txt" | head -10; fail "R3-P1: Text2a's three JVMs disagree (above)"; fi
case " $tintr" in *" java.lang.System::arraycopy "*)
  case " $tintr" in *" java.lang.Object::clone "*) ok "R3-P1: under C2 the calls of Text2a ran as intrinsics (System.arraycopy and copyOf's Object.clone among them)" ;;
    *) fail "R3-P1: no Object.clone intrinsic in Text2a's C2 run" ;; esac ;;
  *) fail "R3-P1: no System.arraycopy intrinsic in Text2a's C2 run" ;; esac
n="$(grep -c '^plant [a-zA-Z0-9-]*: seen on ' "$tmp/plants.txt")"
[ "$n" = 9 ] && ok "R3-P1: each of the 9 planted wrong readings of the text disagrees with the JVM on its line" \
  || fail "R3-P1: $n of 9 plants seen (above)"
audit="$(python3 - "$root/docs/naming.md" "$root/docs/ir-spec.md" "$out" <<'PY'
import re, sys
naming, irspec, out = (open(p, encoding="utf-8").read() for p in sys.argv[1:4])
# G's admitted and blocked rows, as Probe2a --g prints them (descriptors in the form "java/lang/Math#abs(I)I").
adm = re.search(r"^  29 rows admitted: \[(.*)\]$", out, re.M)
blk = re.search(r"^  6 rows blocked at java/util/Arrays#rangeCheck\(III\)V: .*: \[(.*)\]$", out, re.M)
if not adm or not blk:
    print("no G lines in the probe output"); sys.exit(1)
admitted = set(adm.group(1).split(", ")); blocked = set(blk.group(1).split(", "))
sec = naming[naming.index("### JDK models (M5; M5-T2a)"):naming.index("### The external template (M5)")]
rows = [l for l in sec.splitlines() if l.startswith("| `") and "Jdk." in l]
ids, models, ops = [], [], []
for l in rows:
    cells = [c.strip() for c in l.strip().strip("|").split("|")]
    jvm = cells[0].strip("`")
    if jvm.startswith("java.util.Arrays."):
        jvm = "java/util/Arrays#" + jvm[len("java.util.Arrays."):]
    else:
        cls, rest = jvm.split(".", 1)
        jvm = "java/lang/" + cls + "#" + rest
    ids.append(jvm); models.append(cells[1].strip("`")); ops += [o.strip().strip("`") for o in cells[3].split(",")]
problems = []
if set(ids) != admitted or len(ids) != 29: problems.append("JVM rows %d, not the 29 admitted: %s" % (len(ids), sorted(set(ids) ^ admitted)))
if len(set(models)) != 29: problems.append("%d distinct models" % len(set(models)))
if len(set(ops)) != 34 or len(ops) != 34: problems.append("%d operations, %d distinct" % (len(ops), len(set(ops))))
if set(ids) & blocked: problems.append("a blocked row has a model: %s" % sorted(set(ids) & blocked))
flat = " ".join(irspec.split())
m = re.search(r"The six dropped descriptors are (.*?), all `java/util/Arrays\.fill`", flat)
dropped = set("java/util/Arrays#fill" + d.strip(" `,and") for d in re.findall(r"`\(\[[A-Z]III?[A-Z]\)V`", m.group(1))) if m else set()
if dropped != blocked: problems.append("ir-spec 7.2's dropped rows %s are not G's blocked %s" % (sorted(dropped), sorted(blocked)))
print("; ".join(problems) if problems else "ok %d models, %d operations, %d dropped" % (len(models), len(ops), len(dropped)))
PY
)"
echo "text audit: $audit"
case "$audit" in "ok 29 models, 34 operations, 6 dropped")
  ok "R3-P2: naming.md's JDK table has exactly G's 29 admitted rows, 29 models and 34 operations, and ir-spec 7.2 drops G's six blocked fills" ;;
  *) fail "R3-P2: the text's tables and G's reading differ: $audit" ;; esac
kt="$(grep -E '^(pinned-stdlib|no-class|user-class): document sha256 ' "$out" | awk '{print $4}' | sort -u | wc -l)"
nk="$(grep -cE '^(pinned-stdlib|no-class|user-class): document sha256 ' "$out")"
if [ "$nk" = 3 ] && [ "$kt" = 1 ]; then
  ok "F1: a platform callee (the pinned stdlib's), a callee in no class and an analysed class's callee give one document byte for byte"
  # The text's rule as written needs what the documents do not hold: an entry for the first only. The next round reads the new rule.
  still="$(python3 - "$root/docs/ir-spec.md" "$root/docs/naming.md" <<'PY'
import sys
flat = [" ".join(open(p, encoding="utf-8").read().split()) for p in sys.argv[1:3]]
said = []
if "with an entry per distinct platform callee that has no model for a call" in flat[0]: said.append("ir-spec 7.2")
if "Each distinct unknown platform callee has its exact JVM id/descriptor" in flat[1]: said.append("naming.md")
print(", ".join(said))
PY
)"
  if [ -n "$still" ]; then
    fail "F1: the template's entries are for platform callees ($still), which no emitter input decides: the three documents above are one, and the text asks for an entry in one case of three"
  else
    ok "F1 (answered in round 2): the text no longer conditions the template's entries on a platform callee (R4-P1 judges its rule)"
  fi
else
  ok "F1: the three documents differ, so the emitter's input can tell a platform callee (the next round judges the rule)"
fi
has "F1: with --closure the user's class of the stdlib's name is lifted, an analysed class" \
  "user-class with --closure: kotlin.ranges.RangesKt___RangesKt#coerceAtLeast(II)I lifted" "$out"

# The text's round 2 (docs/reviews/M5-T2a.md, "The text, round 2"): the entry rule of ir-spec 7.2 and naming.md, read again by
# tools/Template2a.py, on the documents above.
n="$(grep -cxF "  entry kotlin.ranges.RangesKt___RangesKt#coerceAtLeast(II)I: review.UseKt#f(I)I at 2 line -" "$out")"
nk="$(grep -cE '^kt-(pinned-stdlib|no-class|user-class|pinned-stdlib-closure|no-class-closure): D 1 ids, U 1 ids, 1 entries$' "$out")"
[ "$n" = 5 ] && [ "$nk" = 5 ] \
  && ok "R4-P1: the rule gives Template.asm's one entry (coerceAtLeast, from f at 2) on all three class paths without --closure, and with it on the pinned stdlib and on no class" \
  || fail "R4-P1: $n of 5 coerceAtLeast entries, $nk of 5 one-entry documents (above)"
grep -qxF "kt-user-class-closure: D 2 ids, U 0 ids, 0 entries" "$out" \
  && grep -qxF "  record kotlin.ranges.RangesKt___RangesKt#coerceAtLeast(II)I lifted, manifest ACCEPTED" "$out" \
  && grep -qxF "  record review.UseKt#f(I)I lifted, manifest ACCEPTED" "$out" \
  && ok "R4-P1: with --closure and the user's class the callee is recorded and accepted, and the rule gives no entry (as 7.2 says)" \
  || fail "R4-P1: Template.asm with --closure and the user's class (above)"
# The texts that F2 and F3 read: the template sections of ir-spec 7.2 and naming.md, and section 7's replacement sentence.
words="$(python3 - "$root/docs/naming.md" "$root/docs/ir-spec.md" <<'PY'
import re, sys
naming, irspec = (open(p, encoding="utf-8").read() for p in sys.argv[1:3])
def part(text, start, end):
    i = text.find(start)
    return "" if i < 0 else text[i:text.find(end, i) if text.find(end, i) > 0 else len(text)]
form = part(naming, "### The external template (M5)", "\n### ")
both = form + part(irspec, "**The external template.**", "\n## 8.")
said = []
if "model signature" in form and not re.search(r"\b(receiver|static)\b", both): said.append("signature-without-receiver")
if not re.search(r"(?i)U\+FFFD|replac", both) and "`UNKNOWN_EXTERNAL:<callee id>`) can hold one of the second; the replacement applies to both" \
        in " ".join(irspec.split()):
    said.append("replacement-unsaid")
print(" ".join(said))
PY
)"
# F2 (Receiver.asm): a static and an instance callee of one id give one document and one manifest; the text prints a model signature
# from the descriptor and says nothing of a receiver.
s1="$(grep -E '^recv-static: document sha256 ' "$out" | cut -d' ' -f2-)"; s2="$(grep -E '^recv-instance: document sha256 ' "$out" | cut -d' ' -f2-)"
has "F2: on the JVM review/Ext.g(I)I is static in one world" "world static: review/Ext.g(I)I is static; review/UseExt.f(null, 7) returns 7" "$out"
if [ -n "$s1" ] && [ "$s1" = "$s2" ] && grep -qxF "recv-static: D 1 ids, U 1 ids, 1 entries" "$out" \
    && grep -qxF "world instance: review/Ext.g(I)I is an instance method; review/UseExt.f(new Ext(), 7) returns 7" "$out"; then
  case " $words " in *" signature-without-receiver "*)
    fail "F2: the template's model signature comes from the descriptor alone, but whether the callee has a receiver is in no input of the emitter: a static and an instance review.Ext#g(I)I give one document and one manifest (Receiver.asm)" ;;
    *) ok "F2: the text no longer prints a signature from the descriptor without a word on the receiver (the next round judges it)" ;; esac
else
  ok "F2: the two worlds' documents differ, or the instance world did not run (the next round judges it; above)"
fi
# F3 (Recorded.asm): an UNKNOWN_EXTERNAL detail is the callee id with each control character replaced (IR 7), a record's id is not,
# and the rule compares them as they are.
has "F3: two absent callees whose names differ in a control character get one entry, under neither's id" \
  "  entry review.Gone#m<U+FFFD>(I)I: review.Nel#k(I)I at 1 line -; review.Nel#k(I)I at 5 line -" "$out"
has "F3: an absent callee whose replaced id is a recorded U+FFFD name gets no entry" \
  "  no entry: review.Nel3#h<U+FFFD>(I)I is in D (refused), from review.Nel3#f(I)I at 1; review.Nel3#f(I)I at 5" "$out"
if grep -qxF "    the replaced form of the recorded id review.Nel#g<U+0085>(I)I (refused; manifest REJECTED)" "$out"; then
  case " $words " in *" replacement-unsaid "*)
    fail "F3: the rule gives an entry for review.Nel#g<U+FFFD>(I)I, the lifter's spelling of the recorded, refused review.Nel#g<U+0085>(I)I, where the text says a recorded callee gets none; the template sections do not say how a replaced detail meets D (Recorded.asm)" ;;
    *) ok "F3: the text now says how a detail with a replaced character meets D, or no longer replaces it (the next round judges it)" ;; esac
else
  ok "F3: no entry for the replaced form of a recorded id (the next round judges the rule; above)"
fi

# The text's round 3 (docs/reviews/M5-T2a.md, "The text, round 3"): the repair 088f88be judged by tools/Form2a.py's reading of it.
# blk <label>: the template lines that Form2a printed for a pair.
blk() { awk -v l="$1: template of " 'index($0, l) == 1 {on = 1; next} on && /^  \| / {print; next} on {exit}' "$out"; }
has "R5-P0: naming.md's example, rendered from its own input by the form's rules, is the example block" \
  "form: the example rendered from its own input equals naming.md's example block" "$out"
# F2 answered: no signature line; the two worlds of Receiver.asm get one template, which says nothing of a receiver that the
# document does not show; constructors and an instance call of the platform get the same form.
if [ -n "$(blk recv-static)" ] && [ "$(blk recv-static)" = "$(blk recv-instance)" ] && ! grep -q '^  | -- model signature' "$out" \
    && [ "$(LC_ALL=C grep -c '^  | -- ' "$out")" = "$(LC_ALL=C grep -cE '^  \| -- (Achates external template; |callee detail: |reason: UNKNOWN_EXTERNAL$|site: caller=[!-~]+ at=([0-9]+|-) line=([0-9]+|-)$|model: user supplies receiver, types, reads and writes$)' "$out")" ]; then
  ok "R5-P1 (F2 answered): Receiver.asm's static and instance worlds get one template, with no signature; every line has one of the form's five shapes"
else
  fail "R5-P1 (F2): the two worlds' templates differ, a signature line is printed, or a line is outside the form (above)"
fi
has "R5-P1: a constructor's entry keeps <init> and its V (a class that is not there)" "  | -- callee detail: review.Gone5#<init>(I)V" "$out"
has "R5-P1: a platform constructor's entry" "  | -- callee detail: java.lang.Object#<init>()V" "$out"
has "R5-P1: an instance method of the platform gets the form's entry, the descriptor's ()I and no type" "  | -- callee detail: java.lang.String#length()I" "$out"
# F3 answered: on Recorded.asm the rule after R and the text's sentences give one template.
[ "$(blk recorded)" = "$(printf '%s\n' '  | -- Achates external template; entries are comments for user models.' \
    '  | -- callee detail: review.Gone#m\u{FFFD}(I)I' '  | -- reason: UNKNOWN_EXTERNAL' '  | -- site: caller=review.Nel#k(I)I at=1 line=-' \
    '  | -- site: caller=review.Nel#k(I)I at=5 line=-' '  | -- model: user supplies receiver, types, reads and writes')" ] \
  && ok "R5-P2 (F3 answered): Recorded.asm's one entry is the two absent callees' shared key, printed as naming.md's example of a replaced name, with both sites" \
  || fail "R5-P2 (F3): Recorded.asm's template (above)"
has "R5-P2: the recorded, refused Nel.g<U+0085> gets no entry under its replaced key (\"A recorded callee's key gets no entry\")" \
  "  no entry: review.Nel#g\u{FFFD}(I)I matches the recorded review.Nel#g\u{85}(I)I; from review.Nel#f(I)I" "$out"
has "R5-P2: Nel3's absent h<U+0085> shares the recorded U+FFFD name's key and gets no entry (\"even when an absent callee shares the key\")" \
  "  no entry: review.Nel3#h\u{FFFD}(I)I matches the recorded review.Nel3#h\u{FFFD}(I)I; from review.Nel3#f(I)I" "$out"
# M6-T1b's reviewer step (docs/reviews/M6-T1b.md): ownership.md section 7 gives the checker the lifter's spelling (every control
# character of a generated detail to U+FFFD, U+0085 included; the sanitized bytes compared and ordered), so N8 is closed: Nel2.f's
# UNKNOWN_EXTERNAL names review.Nel2#g<U+FFFD>([I)V, Nel2.g's record keeps its id with U+0085 (2.2), round 2's reading (no R on D)
# shows the detail as the replaced form of a lifted record, round 3's rule (R on both sides) still gives it no entry, and neither tool
# prints a raw-detail line any more. Until that step the check here pinned the raw detail (the N8 line of Form2a).
has "M6-T1b (N8 closed): the checker's UNKNOWN_EXTERNAL of Nel2.f is the lifter's spelling, and Nel2.g's record keeps its id (2.2)" \
  "    the replaced form of the recorded id review.Nel2#g<U+0085>([I)V (lifted; manifest REJECTED)" "$out"
has "M6-T1b (N8 closed): under R on both sides the sanitized detail meets Nel2.g's record and gets no entry" \
  "  no entry: review.Nel2#g\u{FFFD}([I)V matches the recorded review.Nel2#g\u{85}([I)V; from review.Nel2#f([I)V" "$out"
if grep -q "the checker's raw detail \|keeps a control character: " "$out"; then
  fail "M6-T1b: a checker detail of the 10 pairs still holds a raw control character (ownership 7): $(grep "the checker's raw detail \|keeps a control character: " "$out" | head -2)"
else ok "M6-T1b (N8 closed): no checker detail of the 10 pairs holds a control character (ownership 7, the lifter's spelling)"; fi
# The form on Escapes.asm: sites by the original caller id, in UTF-8 order before escaping; scalars, not UTF-16 units.
[ "$(grep -A5 -xF '  | -- callee detail: review.Gone4#q(I)I' "$out")" = "$(printf '%s\n' '  | -- callee detail: review.Gone4#q(I)I' \
    '  | -- reason: UNKNOWN_EXTERNAL' '  | -- site: caller=review.Esc#a(I)I at=1 line=-' '  | -- site: caller=review.Esc#a~(I)I at=1 line=-' \
    '  | -- site: caller=review.Esc#a\u{85}(I)I at=1 line=-' '  | -- site: caller=review.Esc#a\u{FFFD}(I)I at=1 line=-')" ] \
  && ok "R5-P3: four callers of one absent callee: four sites (original ids), sorted by UTF-8 bytes before escaping (a( < a~ < a<U+0085> < a<U+FFFD>)" \
  || fail "R5-P3: the sites of review.Gone4#q(I)I (above)"
[ "$(blk escapes | grep -n 'callee detail: review.Gone4#u' | cut -d: -f3-)" = "$(printf '%s\n' ' review.Gone4#u\u{E000}(I)I' ' review.Gone4#u\u{1F600}(I)I')" ] \
  && ok "R5-P3: keys by UTF-8 bytes (U+E000 before U+1F600, which UTF-16 order reverses), and U+1F600 printed as one scalar" \
  || fail "R5-P3: the order or escape of the U+E000 and U+1F600 keys (above)"
has "R5-P3: a key holding both block-comment delimiters stays on its line comment" "  | -- callee detail: review.Gone4#s(Lp-/-A;)I" "$out"
n="$(grep -c '^  round trip: ' "$out")"; nz="$(grep -c '^  round trip: [0-9]* printed keys and callers, 0 not printable ASCII or not decoded back$' "$out")"
[ "$n" -ge 10 ] && [ "$n" = "$nz" ] && ok "R5-P3: every printed key and caller of the $n pairs is printable ASCII and decodes back to its string" \
  || fail "R5-P3: $nz of $n pairs round-trip (above)"
for p in sort-escaped utf16 dedup-replaced d-unreplaced hex-lower signature; do
  grep -qE "^plant $p: [1-9][0-9]* lines differ$" "$out" || { fail "R5-P4: the planted reading $p changes no line"; continue; }
done
[ "$(grep -cE '^plant [a-z0-9-]+: [1-9][0-9]* lines differ$' "$out")" = 6 ] && ok "R5-P4: each of the six planted wrong readings of the form changes the printed lines"

if [ "$deep" = 1 ]; then
  # The text's round 3: Escapes.asm's rendered template, then a definition, elaborated by the pinned Lean (run in lean/, whose
  # lean-toolchain elan reads): every line is a comment, and the "/-" and "-/" of a key open and close nothing.
  if command -v lean > /dev/null 2>&1; then
    { blk escapes | sed 's/^  | //'; printf 'def reviewAfterTemplate : Nat := 7\n#eval reviewAfterTemplate\n'; } > "$tmp/TemplateThen.lean"
    r="$(cd "$root/lean" && timeout 300 lean "$tmp/TemplateThen.lean" 2>&1)"
    [ "$r" = 7 ] && ok "deep: R5-P3: Lean reads Escapes.asm's template as comments only; the definition after it elaborates" \
      || fail "deep: R5-P3: Lean on Escapes.asm's template and a definition: $r"
  else
    ok "deep: no lean on PATH; the Lean reading of Escapes.asm's template skipped"
  fi
  # The text's round 1, N4 (JavaPkg.asm): classes that the image does not have, in packages of named modules of the boot layer, on the
  # class path: what the JVM does with them under the application loader and under a fresh loader, and what today's lifter does.
  java "${jvm[@]}" -XX:TieredStopAtLevel=1 -Xmx64m -cp "$tmp/words/javapkg:$tmp/cls" review.Words2a --app > "$tmp/n4.txt" 2>&1
  java "${jvm[@]}" -XX:TieredStopAtLevel=1 -Xmx64m -cp "$tmp/cls" review.Words2a --fresh "$tmp/words/javapkg" >> "$tmp/n4.txt" 2>&1
  ACHATES_NO_REBUILD=1 "$root/bin/achates" extract --compiler=assembler --classpath="$tmp/words/javapkg" --entry='review.UseFoo#fj(I)I' \
    --closure --out="$tmp/n4-j.json" > "$tmp/n4-j.txt" 2>&1; echo "extract fj: exit $?: $(head -1 "$tmp/n4-j.txt" | sed 's/ (21[^)]*)//')" >> "$tmp/n4.txt"
  if ACHATES_NO_REBUILD=1 "$root/bin/achates" extract --compiler=assembler --classpath="$tmp/words/javapkg" --entry='review.UseFoo#fk(I)I' \
      --entry='review.UseFoo#fs(I)I' --entry='review.UseFoo#fx(I)I' --closure --out="$tmp/n4-k.json" > /dev/null 2>&1 \
      && ACHATES_NO_REBUILD=1 "$root/bin/achates" check --out="$tmp/n4-k.manifest.json" "$tmp/n4-k.json" > /dev/null 2>&1; then
    python3 - "$tmp/n4-k.manifest.json" >> "$tmp/n4.txt" <<'PY'
import json, sys
for m in json.load(open(sys.argv[1]))["methods"]:
    print("check:", m["id"], m["status"])
PY
  else
    echo "extract or check of fk, fs, fx exits with an error" >> "$tmp/n4.txt"
  fi
  cat "$tmp/n4.txt"
  n="$(grep -c '^application loader: review/UseFoo\.f[jksx](5) throws java.lang.NoClassDefFoundError$' "$tmp/n4.txt")"
  [ "$n" = 4 ] && ok "deep: N4: the application loader never loads the four classes from the class path (NoClassDefFoundError)" \
    || fail "deep: N4: $n of 4 NoClassDefFoundError under the application loader"
  grep -qxF "fresh URLClassLoader: review/UseFoo.fj(5) throws java.lang.SecurityException" "$tmp/n4.txt" \
    && grep -qxF "fresh URLClassLoader: review/UseFoo.fk(5) returns 7" "$tmp/n4.txt" \
    && grep -qxF "fresh URLClassLoader: review/UseFoo.fx(5) returns 9" "$tmp/n4.txt" \
    && ok "deep: N4: a fresh loader refuses java.lang.Foo and runs the other three" || fail "deep: N4: the fresh loader's lines (above)"
  # since M5-T1-f1's G5 (b9097b93; ir-spec L12, "Link(T)": "a class-path name outside `java/` from World's bytes; otherwise not
  # found") the link's loader never defines java.lang.Foo, so the stop is not found, before the JVM's "Prohibited package name"
  grep -qxF 'extract fj: exit 2: achates extract: java.lang.Foo#bar(I)I: the class java.lang.Foo cannot be linked on this JVM: java.lang.ClassNotFoundException: java.lang.Foo' "$tmp/n4.txt" \
    && ok "deep: N4: today's lifter stops on java.lang.Foo (its link check: a class-path name in java/ is not found)" || fail "deep: N4: today's lifter on java.lang.Foo (above)"
  n="$(grep -c '^check: .* ACCEPTED$' "$tmp/n4.txt")"
  [ "$n" = 6 ] && ok "deep: N4: today's lifter lifts the three others and the checker accepts them and their callers (vacuous under standing condition 1)" \
    || fail "deep: N4: $n of 6 accepted (above)"

  # G over every static method of the image, and the note's GClosure.java over java.base's: the two readings of the text compared
  # method by method, with the wide forms outside (as the list is written) and inside (as a reading by ASM takes them).
  java "${jvm[@]}" -XX:TieredStopAtLevel=1 -Xmx1g -cp "$tmp/cls:$cp" review.Probe2a --g-image "$tmp/img" > "$tmp/img.txt" 2>&1 \
    || { cat "$tmp/img.txt"; fail "deep: --g-image exits with an error"; }
  java "${jvm[@]}" -XX:TieredStopAtLevel=1 -Xmx1g -Dwide.in=true -cp "$tmp/cls:$cp" review.Probe2a --g-image "$tmp/imgw" > "$tmp/imgw.txt" 2>&1 \
    || { cat "$tmp/imgw.txt"; fail "deep: --g-image -Dwide.in=true exits with an error"; }
  sed -n '/^G admits/,/wide or goto_w/p' "$tmp/img.txt"
  grep -qxF "com/sun/tools/javac/tree/TreeInfo#firstFlag(J)J" "$tmp/img/loops.txt" \
    && ok "deep: TreeInfo.firstFlag is among the image's static methods that G admits with a loop ($(wc -l < "$tmp/img/loops.txt"))" \
    || fail "deep: TreeInfo.firstFlag is not among the admitted loops"
  grep -qx "  static methods with an ldc of a CONSTANT_Dynamic of type I or J: 0" "$tmp/img.txt" \
    && grep -qx "  static methods with an invokestatic of a Methodref to an interface: 0" "$tmp/img.txt" \
    && grep -qx "  admitted through a private method of a nestmate (JVMS 5.4.4; L19 leaves nestmates out): 0" "$tmp/img.txt" \
    && ok "deep: no static method of the image has an int or long dynamic constant, a Methodref to an interface, or an admitted closure through a nestmate (R2-N2 to R2-N4 change no verdict today)" \
    || fail "deep: the image has a case of R2-N2, R2-N3 or R2-N4 (above)"
  if [ -f "$note/GClosure.java" ]; then
    java "${jvm[@]}" -XX:TieredStopAtLevel=1 -Xmx2g -cp "$(ls "$lib"/asm-[0-9]*.jar):$(ls "$lib"/asm-tree-*.jar):$(ls "$lib"/asm-util-*.jar)" \
      "$note/GClosure.java" --ids "$tmp/img/java.base-ids.txt" > "$tmp/note-ids.txt" 2>&1 || fail "deep: GClosure.java --ids exits with an error"
    cmpout="$(python3 - "$tmp/img/java.base-g.txt" "$tmp/imgw/java.base-g.txt" "$tmp/note-ids.txt" <<'EOF'
import sys
def mine(p):
    return {l.rsplit(' ', 1)[0]: l.rsplit(' ', 1)[1].strip() for l in open(p)}
note = {}
for l in open(sys.argv[3]):
    if l.startswith('ids '):
        i, v = l[4:].split(' : ', 1)
        note[i] = 'admitted' if v.startswith('G admits') else 'outside'
for name, m in (('raw', mine(sys.argv[1])), ('wide-in', mine(sys.argv[2]))):
    d = sorted(i for i in set(m) | set(note) if m.get(i) != note.get(i))
    print(name, len(m), len(note), len(d), ' '.join(i + ':' + str(m.get(i)) + '/' + str(note.get(i)) for i in d))
EOF
)"
    echo "$cmpout"
    raw="$(echo "$cmpout" | grep '^raw ')"; win="$(echo "$cmpout" | grep '^wide-in ')"
    case "$raw" in "raw "*" 1 sun.nio.cs.SingleByte#initC2B([C[C[C[C)V:outside/admitted")
      ok "deep: G read raw and the note's GClosure.java agree on java.base's static methods but SingleByte.initC2B (wide iinc; R2-N1)" ;;
      *) fail "deep: the raw reading and GClosure.java differ otherwise (above)" ;; esac
    case "$win" in "wide-in "*" 0 ") ok "deep: with the wide forms in G the two readings agree on every static method of java.base" ;;
      *) fail "deep: with the wide forms in G the readings still differ (above)" ;; esac
  else
    ok "deep: no docs/notes/m5-t2a-redesign/GClosure.java in this tree; comparison skipped"
  fi
fi

want=71; [ "$deep" = 1 ] && want=80
if [ "$fails" = 0 ] && [ "$oks" -ge "$want" ]; then echo "M5-T2a review: ok ($oks checks)"; exit 0; fi
echo "M5-T2a review: FAILED ($fails FAIL, $oks ok of $want)"; exit 1

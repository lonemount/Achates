#!/usr/bin/env bash
# Reviewer set for M6-T6 (the generator's feature set m6: generator/'s M6Programs, Generator, Histogram), filed at round 1
# (docs/reviews/M6-T6.md, "Round 1"); step 9 filed at round 2 (F6); steps 2, 4b, 5 and 9 read the manifest's per-method `lang` since
# F6's repair (tools/langs6.py, the reviewer's step before round 3 proper); step 10 and step 9a's F8 reading filed at round 3. Usage,
# from anywhere:
#   tests/fixtures/review/M6-T6/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when every check passes.
#
# The property (plan/M6-tasks.md M6-T6; PLAN 9.3 items 2 and 3; docs/generator.md sections 8, 13 and 14): `--features m6` writes, for
# every program, the M6 Kotlin constructs and Java twins built from features the pipeline supports at the activations m6 waits for, so
# that every generated method of every compiler's variant can extract and agree with the JVM; the twins are the same program; the
# histogram counts what the files hold; a generated source can be reduced; and every earlier feature set's output stays byte for byte
# (R11).
#
# 1. The tools (tools/Pin6.java, Must6.java, Twins6.java, Alias6.java) are compiled against the install.
# 2. `bin/achates gen --seed 1 --count 50 --features m6 --strict`, with --lang both and with --lang java (a fresh memo store); and
#    tools/langs6.py on the two manifests (docs/generator.md sections 5 and 14): every entry's `lang` names a source language, and the
#    --lang java run lists the --lang both run's entries without those marked `kotlin`. From here on, a compiler's methods are the
#    entries with no `lang` and those whose `lang` is its language (kotlinc: kotlin; javac and ECJ: java), as section 14's activation
#    selects them; an entry marked for the other language must be absent from that compiler's classes (section 5: a method of both
#    languages has no `lang`).
# 3. G0000 of the run and the hand probes compiled with the fixture flags: kotlinc (G0000.kt, tools/probes/KtP.kt), javac and ECJ
#    (G0000.java, tools/probes/JavaP.java).
# 4. tools/Must6.java, the reviewer's reading of KS3.1 to KS3.3, KS7, KS8 and KU1's rows (plan/M6-tasks.md, "Task 4: the design",
#    "Task 2: the design"; docs/ownership.md 3.1, "The first boundary rule (KS7)"):
#    a. on the probes, equal to expected/must-probes.txt (each line derived by hand; README.md);
#    b. on every m6 method of G0000's manifest, under each compiler that has it (step 2): every method present, and each entry marked
#       for the other language absent; no invokedynamic (KS5);
#       F1, no unproved narrowing and no cast across the tree (KS3.2);
#       F2, no interface tree (KS8); F3, a node at the boundary (KS7, M6-T4e) or a K row (KU1, M6-T2f) only where docs/generator.md
#       section 14 names that activation; and (since M6-T4c's step) each method whose focus is `kotlin:sealed-*` keeps at least 2
#       `instanceof` under each compiler (KS5's instanceof forms; section 14: a test that kotlinc folds leaves none).
#    Since M6-T4c's step (docs/reviews/M6-T4c.md, "review/M6-T6 after the text repair"), Must6 types an operand as ir-spec L36 says:
#    a cast that cannot throw keeps the entry and its class, so kotlinc's folded `checkcast A` on a local of class A is no narrowing.
# 5. tools/Twins6.java on the pinned JVM: kotlinc's G0000 against javac's and ECJ's, every m6 method, the same outcome on every edge
#    input (an entry the manifest marks `kotlin`: kotlinc's alone, and absent from the Java classes); and (F1's run) no
#    ClassCastException under kotlinc (KS3.2: "no ClassCastException enters the model").
# 6. R11: tools/Pin6.java r11 on the branch equals expected/r11.tsv (441 requests: m1 to m5, every language, seven seeds, counts 1 and
#    13, m4's near misses, selected programs), main's generator at the merge base ddae3a8cc (tools/pin-r11.sh;
#    re-pinned at the round-4 wait for main's a7fe2ce44, which moved m4's Kotlin near misses).
# 7. F4: Reduction.original rebuilds each generated source (tools/Pin6.java reduce, m1 to m6), and `achates reduce` takes an m6
#    source's request (an --out that is not empty then stops it, before any differential).
# 8. F5: tools/hist6.py: the Java form's histogram.json of a --lang java run counts no Kotlin construct; histogram-kotlin.json counts
#    the uses in the written Kotlin.
# 9. F6 (round 2): a. the product's verdicts (`achates extract --closure`, `achates check`) on G0000's m6 methods under each compiler
#    that has them (step 2), each reason read by tools/reasons6.py against the activation that removes it: every reason must be one that an
#    activation named in docs/generator.md section 14 removes (ownership 5.0, "Order and reasons": a `nullable` flag removes no
#    ALIAS_RETURN; ir-spec 6a, KN1: no flag for javac or ECJ). b. tools/Alias6.java on the pinned JVM: no m6 method returns an
#    argument's array (ALIAS_RETURN, same-behavior 3.1 item 4(b)), and no javac or ECJ method returns null at its array result; an
#    entry marked for the other language is absent.
#    Round 3 (F8): M6-T3b, which activates KD2 and KD3, is in the branch's base, so tools/reasons6.py reads no reason as M6-T3b's: one
#    that remains today is final. In particular a read of a companion's `val` through its getter stays UNSUPPORTED_TYPE:L<C>; at every
#    activation (docs/ir-spec.md, L38.3, "The companion production (M6, KD2)": "A read of f in lifted code, including a companion getter
#    call through it or an @JvmStatic wrapper, remains UNSUPPORTED_TYPE:LC; under L38.2").
#    Round 4: M6-T1c, which removes kotlinc's NULL_ELEMENTS at a flagged boundary, is in the base too (9463f3b80, merged at 4af1b7c56),
#    so tools/reasons6.py reads a NULL_ELEMENTS that remains under kotlinc as final (LANDED). M6-T2f's reviewer step (docs/reviews/
#    M6-T2f.md): M6-T2c (merged at dae958042) and M6-T2f (its branch links the K rows, KU2 and KU5) are LANDED too, so a J or K row's
#    UNKNOWN_EXTERNAL that remains is final.
#    M6-T4c's step: the set runs on M6-T4c's branch, whose lifter removes the tree's reasons and whose base has M6-T2c (dae958042), so
#    tools/reasons6.py reads a reason of either as final (LANDED). The old shared node local (a call through a narrowed copy of the
#    three-path join, ownership 4) is then AMBIGUOUS_PATH, which no activation removes (tools/plant4c.sh).
# 10. F7 (round 3): tools/inherit6.py: the m5 run of the same seed (`gen --features m5 --count 5 --lang both`) has exactly the m6 run's
#    inherited entries of G0000; each of them, extracted and checked from the m5 program's classes and from the m6 program's classes
#    under the same compiler, has the same status and reasons (section 14: m6 "preserves the complete bounded m5 program"; L38.4 links
#    the declaring class D of a table alone, and "another unit class required by either verifier is unavailable here").
# --deep adds steps 3 to 5, 9 and 10 for G0001 to G0004.
#
# No fixture marker: the files are drivers and probes, judged here. About 50 CPU s on lane S2; --deep about 110 more. Needs python3, java, javac
# (the pinned JDK 21) and the CLI's install (kotlinc, kotlin-stdlib and ECJ in its lib).
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0; oks=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; oks=$((oks + 1)); }
# exited <exit> <output> <what>: a tool whose ok and FAIL lines the set reads. Its FAIL lines are counted where they are read; an exit
# that is not 0 beside no FAIL line (a tool that stopped on an exception after an ok line) is a failure of its own. C2-T1t: the four
# tools' exits were not read, and one ok line was enough to go on.
exited() { [ "$1" = 0 ] || grep -q '^FAIL' "$2" || fail "$3 exits $1 with no FAIL line; its last line: $(tail -n 1 "$2" | cut -c1-160)"; }
export PYTHONDONTWRITEBYTECODE=1
for t in python3 java javac; do command -v "$t" > /dev/null || { echo "M6-T6 review: FAIL $t is not on PATH" >&2; exit 1; }; done
achates="$root/bin/achates"
lib="$root/frontend/cli/build/install/achates/lib"
one() { ls "$lib"/$1-[0-9]*.jar 2> /dev/null | head -1; }
STDLIB="$(one kotlin-stdlib)"
ECJ="$(one ecj)"
KCP="$(one kotlin-compiler-embeddable):$STDLIB:$(one kotlin-script-runtime):$(one kotlin-reflect):$(one kotlinx-coroutines-core-jvm):$(one annotations):$(one kotlin-daemon-embeddable):$(one kotlin-build-tools-api)"
[ -n "$STDLIB" ] && [ -n "$ECJ" ] && [ -n "$(one kotlin-compiler-embeddable)" ] && [ -n "$(one generator)" ] \
  || { echo "M6-T6 review: FAIL the install's lib lacks kotlinc, kotlin-stdlib, ECJ or the generator" >&2; exit 1; }
jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -Xshare:auto)
export JAVA_OPTS="${JAVA_OPTS:--XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData} -XX:ActiveProcessorCount=1"

echo "== 1. the tools, compiled"
mkdir -p "$tmp/cls"
javac "${jvm[@]/#/-J}" --release 21 -nowarn -cp "$lib/*" -d "$tmp/cls" "$here/tools/Pin6.java" "$here/tools/Must6.java" "$here/tools/Twins6.java" "$here/tools/Alias6.java" > "$tmp/javac.log" 2>&1 \
  || { cat "$tmp/javac.log"; echo "M6-T6 review: FAIL the tools do not compile" >&2; exit 1; }
ok "tools/Pin6.java, Must6.java, Twins6.java and Alias6.java compile"

echo "== 2. bin/achates gen --features m6 (seed 1, 50 programs, --strict): --lang both and --lang java"
for lang in both java; do
  if ACHATES_CACHE="$tmp/cache" "$achates" gen --seed 1 --count 50 --features m6 --lang "$lang" --strict --out "$tmp/gen-$lang" > "$tmp/gen-$lang.log" 2>&1; then
    ok "gen --lang $lang: $(head -1 "$tmp/gen-$lang.log")"
  else
    sed 's/^/   /' "$tmp/gen-$lang.log" | head -5; fail "gen --lang $lang exits 0"
  fi
done
[ -f "$tmp/gen-both/gen-manifest.json" ] || { echo "M6-T6 review: FAIL no m6 run to read" >&2; exit 1; }
python3 "$here/tools/langs6.py" runs "$tmp/gen-both/gen-manifest.json" "$tmp/gen-java/gen-manifest.json" > "$tmp/langs.txt" 2>&1
exited $? "$tmp/langs.txt" "manifest: tools/langs6.py"
grep -q '^\(ok\|FAIL\)' "$tmp/langs.txt" || { cat "$tmp/langs.txt"; fail "tools/langs6.py reads the two manifests"; }
while IFS= read -r line; do
  case "$line" in ok*) ok "manifest: ${line#ok   }" ;; FAIL*) fail "manifest: ${line#FAIL }" ;; *) echo "   $line" ;; esac
done < "$tmp/langs.txt"

# The m6 ids of a program that are methods of a compiler (present), or that the manifest marks for the other language (absent).
ids() { python3 "$here/tools/langs6.py" ids "$tmp/gen-both/gen-manifest.json" "$@"; } # <program> <compiler> [present|absent]

# The m6 methods of a program, from the run's manifest: Must6 groups ("<owner> <method>..." per class) for one compiler; the label of
# an absent group is "<compiler>-absent".
groups() { # <program> <compiler> <classes dir> <class path> [present|absent]
  local label="$2"; [ "${5:-present}" = absent ] && label="$2-absent"
  ids "$1" "$2" "${5:-present}" | python3 -c '
import sys
label, classes, cp = sys.argv[1:4]
by = {}
for line in sys.stdin.read().split():
    cls, sig = line.split("#", 1)
    by.setdefault(cls.replace(".", "/"), []).append(sig)
out = []
for cls, sigs in by.items():
    out += ["--", label, classes, cp, cls] + sigs
print("\0".join(out[1:]), end="")' "$label" "$3" "$4"
}

section14() { awk '/^## 14\./{p=1; next} /^## /{p=0} p' "$root/docs/generator.md"; }

compile_program() { # <program> <dir>: kotlinc, javac and ECJ on the program (and the probes with G0000)
  local prog="$1" dir="$2" kt=() jv=()
  [ "$prog" = G0000 ] && kt=("$here/tools/probes/KtP.kt") && jv=("$here/tools/probes/JavaP.java")
  mkdir -p "$dir/kotlinc" "$dir/javac" "$dir/ecj"
  java "${jvm[@]}" -cp "$KCP" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture \
    -cp "$STDLIB" -d "$dir/kotlinc" "$tmp/gen-both/src/gen/$prog.kt" "${kt[@]}" > "$dir/kotlinc.log" 2>&1 || { cat "$dir/kotlinc.log"; fail "kotlinc compiles $prog.kt"; return 1; }
  javac "${jvm[@]/#/-J}" --release 21 -g -proc:none -encoding UTF-8 -nowarn -d "$dir/javac" "$tmp/gen-both/src/gen/$prog.java" "${jv[@]}" > "$dir/javac.log" 2>&1 \
    || { cat "$dir/javac.log"; fail "javac compiles $prog.java"; return 1; }
  java "${jvm[@]}" -jar "$ECJ" --release 21 -g -proc:none -encoding UTF-8 -nowarn -d "$dir/ecj" "$tmp/gen-both/src/gen/$prog.java" "${jv[@]}" > "$dir/ecj.log" 2>&1 \
    || { cat "$dir/ecj.log"; fail "ECJ compiles $prog.java"; return 1; }
  ok "$prog compiles under kotlinc, javac and ECJ${kt:+ (with the probes)}"
}

reading() { # <program> <dir>: step 4b on one program
  local prog="$1" dir="$2" args=()
  for c in kotlinc javac ecj; do
    local cp=""; [ "$c" = kotlinc ] && cp="$STDLIB"
    for which in present absent; do
      mapfile -d '' -t g < <(groups "$prog" "$c" "$dir/$c" "$cp" "$which")
      [ ${#g[@]} -eq 0 ] && continue
      [ ${#args[@]} -gt 0 ] && args+=(--)
      args+=("${g[@]}")
    done
  done
  java "${jvm[@]}" -cp "$tmp/cls:$lib/*" review.Must6 "${args[@]}" > "$dir/facts-all.txt" 2> "$dir/facts.err" || { cat "$dir/facts.err"; fail "Must6 reads $prog"; return; }
  grep -v '^[a-z]*-absent ' "$dir/facts-all.txt" > "$dir/facts.txt"
  grep '^[a-z]*-absent ' "$dir/facts-all.txt" > "$dir/absent.txt"
  echo "   $(wc -l < "$dir/facts.txt") lines; facts other than clean:"
  grep -v ': clean$' "$dir/facts.txt" | sed 's/^/     /'
  local s14; s14="$(section14)"
  if grep -q ': missing$' "$dir/facts.txt"; then fail "$prog: a manifest method is missing under a compiler"; else ok "$prog: every m6 method of the manifest is in each compiler's classes"; fi
  if grep -v ': missing$' "$dir/absent.txt" | grep -q .; then
    grep -v ': missing$' "$dir/absent.txt" | sed 's/^/     /'
    fail "$prog: a method the manifest marks for one language is in the other's classes (section 5: a method of both languages has no lang)"
  else ok "$prog: each entry the manifest marks for the other language is absent from that compiler's classes ($(wc -l < "$dir/absent.txt") under the three)"; fi
  if grep -q 'unproved narrowing\|across the tree' "$dir/facts.txt"; then fail "F1 $prog: a narrowing that no test proves, or a cast across the tree (KS3.2, UNSUPPORTED_INSN:checkcast at every activation)"
  else ok "F1 $prog: every narrowing is proved (KS3.3), and no cast is across the tree"; fi
  local c owner sigs few="" nsealed=0 want=0
  : > "$dir/instanceof.txt"
  for c in kotlinc javac ecj; do
    while read -r owner sigs; do
      [ -n "$owner" ] || continue
      want=$((want + $(wc -w <<< "$sigs")))
      # shellcheck disable=SC2086
      java "${jvm[@]}" -cp "$tmp/cls:$lib/*" review.Must6 --instanceof "$c" "$dir/$c" "$owner" $sigs >> "$dir/instanceof.txt" 2>&1
    done < <(python3 - "$here/tools" "$tmp/gen-both/gen-manifest.json" "$prog" "$c" <<'PY'
import json, sys
sys.path.insert(0, sys.argv[1])
from langs6 import LANGS
by = {}
for m in json.load(open(sys.argv[2], encoding="utf-8"))["methods"]:
    cls, sig = m["id"].split("#", 1)
    if cls == "gen." + sys.argv[3] and m["focus"].startswith("kotlin:sealed-") and m.get("lang", LANGS[sys.argv[4]]) == LANGS[sys.argv[4]]:
        by.setdefault(cls.replace(".", "/"), []).append(sig)
for cls, sigs in by.items():
    print(cls, " ".join(sigs))
PY
)
  done
  nsealed=$(grep -c ': instanceof [0-9]*$' "$dir/instanceof.txt" || true)
  few="$(grep -v ': instanceof \([2-9]\|[1-9][0-9]\+\)$' "$dir/instanceof.txt")"
  if [ -n "$few" ] || [ "$want" = 0 ] || [ "$nsealed" != "$want" ]; then
    [ -n "$few" ] && sed 's/^/     /' <<< "$few"
    fail "KS5 $prog: a sealed method has fewer than 2 instanceof under a compiler, or is missing ($nsealed of $want read; section 14: a folded test inspects the hierarchy by none)"
  else ok "KS5 $prog: each sealed method keeps at least 2 instanceof under each compiler ($nsealed method-compiler pairs)"; fi
  if grep -q 'interface' "$dir/facts.txt"; then fail "F2 $prog: a sealed interface (KS8, UNSUPPORTED_TYPE in M6)"
  else ok "F2 $prog: no interface tree"; fi
  if grep -q 'invokedynamic' "$dir/facts.txt"; then fail "$prog: an invokedynamic (KS5: typeSwitch stays refused)"
  else ok "$prog: no invokedynamic in an m6 method (KS5's instanceof forms)"; fi
  if grep -q 'node (KS7)' "$dir/facts.txt" && ! grep -q 'M6-T4e' <<< "$s14"; then
    fail "F3 $prog: a node at the boundary (KS7: UNSUPPORTED_TYPE until M6-T4e), and generator.md section 14 does not name M6-T4e"
  else ok "F3 $prog: no node at the boundary, or section 14 names M6-T4e"; fi
  if grep -q 'K row' "$dir/facts.txt" && ! grep -q 'M6-T2f' <<< "$s14"; then
    fail "F3 $prog: a K row (KU1: UNKNOWN_EXTERNAL until M6-T2f), and generator.md section 14 does not name M6-T2f"
  else ok "F3 $prog: no K row, or section 14 names M6-T2f"; fi
}

twins() { # <program> <dir>: step 5
  local prog="$1" dir="$2" konly
  konly="$(ids "$prog" javac absent | sed -n "s/^gen\.$prog#\([^(]*\)(.*/\1/p" | paste -sd, -)"
  java "${jvm[@]}" -Dtwins.kotlinOnly="$konly" -cp "$tmp/cls" review.Twins6 "$prog" "$dir/kotlinc" "$STDLIB" "$dir/javac" "$dir/ecj" > "$dir/twins.txt" 2>&1 || { cat "$dir/twins.txt"; fail "Twins6 runs $prog"; return; }
  if grep -q 'DIFFERS' "$dir/twins.txt"; then grep 'DIFFERS' "$dir/twins.txt" | sed 's/^/   /'; fail "$prog: a Java twin differs from kotlinc's on an input"
  else ok "$prog: every m6 method, javac's and ECJ's twin = kotlinc's on every input ($(grep -c ': same' "$dir/twins.txt") methods; $(grep -c ': kotlin only' "$dir/twins.txt") marked kotlin, kotlinc's alone)"; fi
  local casts; casts="$(grep '^ClassCastException under kotlinc:' "$dir/twins.txt")"
  if [ "$casts" = "ClassCastException under kotlinc: none" ]; then ok "F1 $prog: no m6 method throws ClassCastException"
  else echo "   $casts"; fail "F1 $prog: a generated method throws ClassCastException (KS3.2: none enters the model)"; fi
}

verdicts() { # <program> <dir>: step 9a
  local prog="$1" dir="$2" ents=() args=() c cp
  for c in kotlinc javac ecj; do
    mapfile -t ents < <(ids "$prog" "$c" | sed 's/^/--entry=/')
    cp="$dir/$c"; [ "$c" = kotlinc ] && cp="$dir/$c:$STDLIB"
    "$achates" extract --closure --compiler "$c" --classpath "$cp" "${ents[@]}" --out "$dir/$c.ir.json" > "$dir/$c.extract.log" 2>&1 \
      || { sed 's/^/   /' "$dir/$c.extract.log" | head -5; fail "F6 $prog: achates extract under $c"; return; }
    "$achates" check "$dir/$c.ir.json" --out "$dir/$c.manifest.json" > "$dir/$c.check.log" 2>&1 \
      || { sed 's/^/   /' "$dir/$c.check.log" | head -5; fail "F6 $prog: achates check under $c"; return; }
    args+=("$c=$dir/$c.manifest.json")
  done
  section14 > "$dir/section14.txt"
  python3 "$here/tools/reasons6.py" "$dir/section14.txt" "$prog" "$tmp/gen-both/gen-manifest.json" "${args[@]}" > "$dir/reasons.txt" 2>&1
  exited $? "$dir/reasons.txt" "F6/F8 $prog: tools/reasons6.py"
  grep -q '^\(ok\|FAIL\)' "$dir/reasons.txt" || { cat "$dir/reasons.txt"; fail "F6 $prog: tools/reasons6.py reads the manifests"; return; }
  while IFS= read -r line; do
    case "$line" in ok*) ok "F6/F8 $prog ${line#ok   }" ;; FAIL*) fail "F6/F8 $prog ${line#FAIL }" ;; *) echo "   $line" ;; esac
  done < "$dir/reasons.txt"
}

alias6() { # <program> <dir>: step 9b
  local prog="$1" dir="$2" sigs=()
  mapfile -t sigs < <(python3 - "$tmp/gen-both/gen-manifest.json" "$prog" <<'PY'
import json, sys
for m in json.load(open(sys.argv[1]))["methods"]:
    cls, sig = m["id"].split("#", 1)
    if cls == "gen." + sys.argv[2] and m["focus"].startswith("kotlin:") and sig.split(")", 1)[1].startswith("["):
        print(sig + ("@" + m["lang"] if "lang" in m else ""))
PY
)
  java "${jvm[@]}" -cp "$tmp/cls" review.Alias6 "$prog" "$dir/kotlinc" "$STDLIB" "$dir/javac" "$dir/ecj" "${sigs[@]}" > "$dir/alias.txt" 2>&1 \
    || { cat "$dir/alias.txt"; fail "F6 $prog: Alias6 runs"; return; }
  grep -v ': clean$' "$dir/alias.txt" | grep -v '^facts:' | grep -v ': absent, as its lang says$' | sed 's/^/   /'
  if grep -q 'returns its argument' "$dir/alias.txt"; then fail "F6 $prog: an m6 method returns its argument's array (ALIAS_RETURN at every activation)"
  else ok "F6 $prog: no m6 method returns an argument's array (${#sigs[@]} with an array result, three compilers)"; fi
  if grep -q 'null at an unflagged' "$dir/alias.txt"; then fail "F6 $prog: a javac or ECJ method returns null at its unflagged array result (NULL_ELEMENTS, KN1)"
  else ok "F6 $prog: no javac or ECJ method returns null at an array result"; fi
  if grep -q ': missing$' "$dir/alias.txt"; then fail "F6 $prog: a method of the manifest is missing under a compiler"; fi
  if grep -q 'though the manifest marks' "$dir/alias.txt"; then fail "F6 $prog: a method the manifest marks for one language is in the other's classes"; fi
  return 0
}

inherited() { # <program> <dir>: step 10 (F7, round 3)
  local prog="$1" dir="$2" c cp f args=()
  if [ ! -f "$tmp/gen-m5/gen-manifest.json" ]; then
    ACHATES_CACHE="$tmp/cache" "$achates" gen --seed 1 --count 5 --features m5 --lang both --out "$tmp/gen-m5" > "$tmp/gen-m5.log" 2>&1 \
      || { sed 's/^/   /' "$tmp/gen-m5.log" | head -5; fail "F7: gen --features m5 exits 0"; return; }
  fi
  python3 "$here/tools/inherit6.py" ids "$tmp/gen-m5/gen-manifest.json" "$tmp/gen-both/gen-manifest.json" "$prog" > "$dir/inh.ids" 2> "$dir/inh.err" \
    || { cat "$dir/inh.err"; fail "F7 $prog: the m6 run's inherited entries are the m5 run's"; return; }
  mkdir -p "$dir/m5/kotlinc" "$dir/m5/javac" "$dir/m5/ecj"
  java "${jvm[@]}" -cp "$KCP" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture \
    -cp "$STDLIB" -d "$dir/m5/kotlinc" "$tmp/gen-m5/src/gen/$prog.kt" > "$dir/m5/kotlinc.log" 2>&1 || { cat "$dir/m5/kotlinc.log"; fail "F7: kotlinc compiles m5's $prog.kt"; return; }
  javac "${jvm[@]/#/-J}" --release 21 -g -proc:none -encoding UTF-8 -nowarn -d "$dir/m5/javac" "$tmp/gen-m5/src/gen/$prog.java" > "$dir/m5/javac.log" 2>&1 \
    || { cat "$dir/m5/javac.log"; fail "F7: javac compiles m5's $prog.java"; return; }
  java "${jvm[@]}" -jar "$ECJ" --release 21 -g -proc:none -encoding UTF-8 -nowarn -d "$dir/m5/ecj" "$tmp/gen-m5/src/gen/$prog.java" > "$dir/m5/ecj.log" 2>&1 \
    || { cat "$dir/m5/ecj.log"; fail "F7: ECJ compiles m5's $prog.java"; return; }
  mapfile -t ents < <(sed 's/^/--entry=/' "$dir/inh.ids")
  for c in kotlinc javac ecj; do
    for f in m5 m6; do
      cp="$dir/$c"; [ "$f" = m5 ] && cp="$dir/m5/$c"; [ "$c" = kotlinc ] && cp="$cp:$STDLIB"
      "$achates" extract --closure --compiler "$c" --classpath "$cp" "${ents[@]}" --out "$dir/inh-$f-$c.ir.json" > "$dir/inh-$f-$c.extract.log" 2>&1 \
        || { sed 's/^/   /' "$dir/inh-$f-$c.extract.log" | head -5; fail "F7 $prog: achates extract of the $f program under $c"; return; }
      "$achates" check "$dir/inh-$f-$c.ir.json" --out "$dir/inh-$f-$c.manifest.json" > "$dir/inh-$f-$c.check.log" 2>&1 \
        || { sed 's/^/   /' "$dir/inh-$f-$c.check.log" | head -5; fail "F7 $prog: achates check of the $f program under $c"; return; }
    done
    args+=("$c=$dir/inh-m5-$c.manifest.json,$dir/inh-m6-$c.manifest.json")
  done
  python3 "$here/tools/inherit6.py" compare "$dir/inh.ids" "${args[@]}" > "$dir/inherit.txt" 2>&1
  exited $? "$dir/inherit.txt" "F7 $prog: tools/inherit6.py"
  grep -q '^\(ok\|FAIL\)' "$dir/inherit.txt" || { cat "$dir/inherit.txt"; fail "F7 $prog: tools/inherit6.py reads the manifests"; return; }
  while IFS= read -r line; do
    case "$line" in ok*) ok "F7 $prog ${line#ok   }" ;; FAIL*) fail "F7 $prog ${line#FAIL }" ;; *) echo "   $line" ;; esac
  done < "$dir/inherit.txt"
}

echo "== 3. G0000 and the probes, compiled with the fixture flags"
compile_program G0000 "$tmp/p0" || { echo "M6-T6 review: FAIL G0000 does not compile" >&2; exit 1; }

echo "== 4a. tools/Must6.java on the hand probes = expected/must-probes.txt"
pk=(proved'(I)I' unproved'(I)I' viaCopy'(I)I' viaBool'(I)I' loopNoKill'(I)I' killed'(I)I' whenLocal'(I)I' 'param(Lprobe/S;)I' typeSwitch'(I)I'
  folded'(I)I' foldedOther'(I)I')
pj=(proved'(I)I' unproved'(I)I' iface'(I)I' 'param(Lprobe/JS;)I' copyCast'(I)I' upKept'(I)I' upAcross'(I)I')
java "${jvm[@]}" -cp "$tmp/cls:$lib/*" review.Must6 kotlinc "$tmp/p0/kotlinc" "$STDLIB" probe/KtP "${pk[@]}" -- javac "$tmp/p0/javac" "" probe/JavaP "${pj[@]}" \
  -- ecj "$tmp/p0/ecj" "" probe/JavaP "${pj[@]}" > "$tmp/probes.txt" 2>&1
if diff "$here/expected/must-probes.txt" "$tmp/probes.txt" > "$tmp/pdiff.txt"; then ok "the reading on the 25 probe methods = expected/must-probes.txt"
else sed 's/^/   /' "$tmp/pdiff.txt"; fail "the reading on the probes differs from expected/must-probes.txt"; fi

echo "== 4b. the m6 methods of G0000 under kotlinc, javac and ECJ (KS3, KS7, KS8, KU1)"
reading G0000 "$tmp/p0"

echo "== 5. the twins on the JVM"
twins G0000 "$tmp/p0"

if [ "$deep" = 1 ]; then
  echo "== deep: steps 3 to 5, 9 and 10 for G0001 to G0004"
  for prog in G0001 G0002 G0003 G0004; do
    compile_program "$prog" "$tmp/$prog" && { reading "$prog" "$tmp/$prog"; twins "$prog" "$tmp/$prog"; verdicts "$prog" "$tmp/$prog"; alias6 "$prog" "$tmp/$prog"; inherited "$prog" "$tmp/$prog"; }
  done
fi

echo "== 6. R11: m1 to m5 byte for byte (expected/r11.tsv, main's generator at ddae3a8cc)"
java "${jvm[@]}" -cp "$tmp/cls:$lib/*" review.Pin6 r11 > "$tmp/r11.tsv" 2> "$tmp/r11.err" || cat "$tmp/r11.err"
if diff "$here/expected/r11.tsv" "$tmp/r11.tsv" > "$tmp/r11.diff"; then ok "R11: $(wc -l < "$tmp/r11.tsv") requests, each file map = main's"
else head -10 "$tmp/r11.diff" | sed 's/^/   /'; fail "R11: an earlier feature set's output moved"; fi

echo "== 7. F4: reduce takes the m6 sources (docs/generator.md section 13)"
java "${jvm[@]}" -cp "$tmp/cls:$lib/*" review.Pin6 reduce > "$tmp/reduce.txt" 2>&1
for f in m1 m2 m3 m4 m5 m6; do
  n=$(awk -F'\t' -v f="$f" '$1 == f' "$tmp/reduce.txt" | wc -l); d=$(awk -F'\t' -v f="$f" '$1 == f && $4 != "same"' "$tmp/reduce.txt" | wc -l)
  if [ "$n" -gt 0 ] && [ "$d" = 0 ]; then ok "F4 $f: Reduction.original rebuilds each of $n generated sources"
  else fail "F4 $f: Reduction.original rebuilds $((n - d)) of $n generated sources (the rest differ from what gen wrote)"; fi
done
mkdir -p "$tmp/full" && touch "$tmp/full/x"
m0="$(grep -o 'gen\.G0000#m0([^"]*' "$tmp/gen-both/gen-manifest.json" | head -1)"
data="$(grep -o 'gen\.G0000Data#component1()I' "$tmp/gen-both/gen-manifest.json" | head -1)"
for req in "G0000.java javac $m0" "G0000.kt kotlinc $m0" "G0000.kt kotlinc $data"; do
  set -- $req
  "$achates" reduce "$tmp/gen-both/src/gen/$1" --method "$3" --compiler "$2" --out "$tmp/full" > "$tmp/red.out" 2> "$tmp/red.err"
  if grep -q -- '--out must be empty' "$tmp/red.err"; then ok "F4 achates reduce takes $1 for $3 ($2)"
  else fail "F4 achates reduce refuses the generated $1 for $3 ($2): $(head -1 "$tmp/red.err")"; fi
done

echo "== 8. F5: the histogram counts what the files hold"
python3 "$here/tools/hist6.py" "$tmp/gen-java" "$tmp/gen-both" > "$tmp/hist.txt" 2>&1
exited $? "$tmp/hist.txt" "F5: tools/hist6.py"
while IFS= read -r line; do
  case "$line" in ok*) ok "F5 ${line#ok   }" ;; FAIL*) fail "F5 ${line#FAIL }" ;; *) echo "   $line" ;; esac
done < "$tmp/hist.txt"

echo "== 9. F6 and F8: every m6 method can be modeled at the activations section 14 names (rounds 2 and 3)"
verdicts G0000 "$tmp/p0"
alias6 G0000 "$tmp/p0"

echo "== 10. F7: the m6 program's inherited entries keep their m5 verdicts (round 3)"
inherited G0000 "$tmp/p0"

echo "M6-T6 review: $oks ok, $fails failed"
[ "$fails" = 0 ]

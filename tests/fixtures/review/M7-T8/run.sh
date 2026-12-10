#!/usr/bin/env bash
# Reviewer set for M7-T8's O7 (plan/M7-tasks.md, M7-T8; docs/reviews/M6-T2d-f1.md lines 529 to 534 and 706 to 708; docs/reviews/M7-T8.md).
#   tests/fixtures/review/M7-T8/run.sh [<repo root>]      (default: the current directory); exit 0 when every check passes.
#
# The property: no class outside the modules of the program's default boot layer is a JDK class to the lifter (World.jdkClass,
# World.known's origin, KS4's LibraryExceptions.modeled), under any module option the launcher admits (--limit-modules, --add-modules),
# and every JDK class that the models name still is one, read from the image.
#
#   1. tools/Probe8.java `names` (a default JVM): one class of every system module of the image, the reviewer's controls (names that
#      no module has, in and out of the layer's packages), and the owners of achates.ir.JdkModels's rows and World.PREDEFINED; a
#      trivial class-path copy of each. tools/Oracle8.java, in a JVM with no option but -cp <copies>:<tools> (the program's default
#      layer), asks the application loader for each name: `jdk <module>` (a module of the layer has it), `path` (the copy was
#      defined) or `none` (a package of the layer without that class). The JVM is the judge; no reading of JEP 261 is in it.
#   2. Probe8 `subject` in a world whose class path is the copies: World.jdkClass, World.known's origin and the SHA-256 of the bytes
#      it read, in a default JVM (it must be the oracle's verdict: jdk <=> jdk <=> JDK origin, else the copy) and under six module
#      options (each byte for byte the default's). The rule O7 replaced (this JVM's system loader has a jrt resource) is printed
#      beside it and must differ from the oracle under every limit: the check catches the old code.
#   3. Probe8 `modeled`: KS4's predicate on a planted pinned-library jar (copies from java.se, the layer outside java.se, binding
#      only, jdk.jcmd, jdk.incubator.vector, and a layer package without the class, each with a library subclass), under three
#      options: expected/modeled.txt each time.
#   4. The CLI's render (achates.cli.Main jdk-closure, the surface whose launcher admits the module options): the pinned jar under
#      --limit-modules=java.se is docs/jdk-model-closure.txt byte for byte; O7's own plant (Probe8 `shadow ... o7`: the pinned jar
#      plus a trivial jdk/jshell/JShellException and kotlin/review/ZException extending it) renders the same under three options,
#      roots no ZException and has the committed listing's number of roots; the `absent` plant (a jdk/jshell class the image does
#      not have) stops the render (JDK_CLOSURE_UNRESOLVED), so KS4's answer for that chain (modeled, check 3) is never used there.
#   5. `achates extract` on Probe8 `program` (copies of JShellException and Jps, p/E and p/F under them, p/Main.e and .f throwing
#      them): tools/Witness8.java's JVM run (expected/witness.txt: e throws NoSuchMethodError, the real class having no public ()V;
#      f throws p.F) and the document's verdicts (expected/extract.txt: e refused, f lifted with the copy of Jps analysed). Under
#      --limit-modules=java.se the run writes the same document or stops without one (L38.4 keeps module options off extract's list).
#   6. Plants: the oracle with one verdict flipped, a variant's subject with one cell flipped, expected/modeled.txt with one line
#      flipped and a rendered listing with ZException rooted are each caught by the same comparison functions.
# About 40 CPU s: one javac, about twenty JVMs (seven of them CLI renders or extracts).
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "   ok $1"; }

for t in java javac; do command -v "$t" > /dev/null || { echo "M7-T8 review: FAIL $t is not on PATH" >&2; exit 1; }; done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M7-T8 review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
mapfile -t std < <(ls "$lib"/kotlin-stdlib-[0-9]*.jar 2> /dev/null)
[ "${#std[@]}" = 1 ] || { echo "M7-T8 review: FAIL not one kotlin-stdlib jar in $lib: ${std[*]}" >&2; exit 1; }
cp="$(ls "$lib"/*.jar | tr '\n' ':')"; cp="${cp%:}"
nostd="$(ls "$lib"/*.jar | grep -v '/kotlin-stdlib-[0-9]' | tr '\n' ':')"
J=(java -XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:TieredStopAtLevel=1)
mkdir -p "$tmp/tools" "$tmp/copies" "$tmp/prog"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -cp "$cp" -d "$tmp/tools" "$here"/tools/*.java \
  > "$tmp/javac.txt" 2>&1 || { echo "M7-T8 review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
popt=""   # the module option of the probe's JVM, set around a call
# shellcheck disable=SC2086
probe() { "${J[@]}" $popt -cp "$tmp/tools:$cp" achates.lift.Probe8 "$@"; }

# agree <oracle> <subject>: the subject's verdict, origin and bytes are the oracle's, name by name; prints the first differences
agree() {
  paste <(cut -f1,2 "$1") <(tail -n +2 "$2" | cut -f1-3) | awk -F'\t' '
    { jdk = ($2 ~ /^jdk /); good = ($1 == $3) && (jdk ? ($4 == "jdk" && $5 == "JDK") : ($4 == "not" && $5 == "ANALYSED"));
      if (!good) { n++; if (n <= 3) print "      " $1 ": the JVM says `" $2 "`, the lifter `" $4 " " $5 "`" } }
    END { exit n > 0 }'
}
# same <a> <b>: two subject outputs agree on name, verdict, origin and bytes (the first line, this JVM's own layer, aside)
same() { cmp -s <(tail -n +2 "$1" | cut -f1-4) <(tail -n +2 "$2" | cut -f1-4); }
# old <oracle> <subject>: how many names the replaced rule (column 5) gets wrong
old() { paste <(cut -f2 "$1" | cut -d' ' -f1) <(tail -n +2 "$2" | cut -f5) | awk '{ if (($1 == "jdk") != ($2 == "jdk")) n++ } END { print n + 0 }'; }

echo "== 1. the JVM's verdict on one class of every image module, the controls and the models' JDK classes (Oracle8, a default JVM)"
probe names "$tmp/names.txt" "$tmp/copies" > "$tmp/names.log" 2>&1 || { cat "$tmp/names.log"; fail "Probe8 names did not run"; }
java -cp "$tmp/copies:$tmp/tools" Oracle8 "$tmp/names.txt" > "$tmp/oracle.txt" 2> "$tmp/oracle.err" || fail "Oracle8 did not run: $(head -c 300 "$tmp/oracle.err")"
nj="$(grep -c $'\tjdk ' "$tmp/oracle.txt")"; np="$(grep -c $'\tpath$' "$tmp/oracle.txt")"; nn="$(grep -c $'\tnone ' "$tmp/oracle.txt")"
if [ "$nj" -ge 80 ] && [ "$np" -ge 10 ] && [ "$nn" -ge 2 ]; then ok "$(wc -l < "$tmp/names.txt") names: $nj in a module of the default layer, $np defined from the class path, $nn from neither"
else fail "the oracle's verdicts are too few to judge: $nj jdk, $np path, $nn none"; fi
for n in jdk/jshell/JShellException jdk/random/L32X64MixRandom sun/util/resources/cldr/provider/CLDRLocaleDataMetaInfo; do
  grep -q "^$n"$'\tjdk ' "$tmp/oracle.txt" && ok "$n is in the default layer (the JVM)" || fail "$n: the JVM says $(grep "^$n"$'\t' "$tmp/oracle.txt" | cut -f2)"
done
for n in sun/tools/jps/Jps jdk/incubator/vector/IntVector; do
  grep -q "^$n"$'\tpath$' "$tmp/oracle.txt" && ok "$n is the class path's (the JVM)" || fail "$n: the JVM says $(grep "^$n"$'\t' "$tmp/oracle.txt" | cut -f2)"
done
owners="$(grep -c '^java/' "$tmp/names.txt")"; jowners="$(grep -c '^java/[^'$'\t'']*'$'\tjdk ' "$tmp/oracle.txt")"
[ "$owners" -ge 20 ] && [ "$owners" = "$((jowners + 1))" ] && ok "every java/ name but the control java/lang/NotAnImageClass8 is the image's ($jowners)" \
  || fail "java/ names $owners, of them in the image $jowners (want all but the one control)"

echo "== 2. World.jdkClass and World.known in a world of the copies: the JVM's verdict, the same under every module option"
probe subject "$tmp/names.txt" "$tmp/copies" > "$tmp/s0.txt" 2> "$tmp/s0.err" || fail "Probe8 subject (default) did not run: $(head -c 300 "$tmp/s0.err")"
if agree "$tmp/oracle.txt" "$tmp/s0.txt" > "$tmp/agree.txt"; then ok "default JVM ($(head -1 "$tmp/s0.txt" | cut -c3-)): every verdict, origin and copy is the JVM's"
else cat "$tmp/agree.txt"; fail "default JVM: the lifter differs from the JVM"; fi
i=0
for opt in "--limit-modules=java.base" "--limit-modules=java.se" "--limit-modules=jdk.jshell" "--limit-modules=jdk.jcmd" \
           "--add-modules=ALL-SYSTEM" "--add-modules=jdk.incubator.vector,jdk.jcmd,jdk.hotspot.agent,jdk.internal.vm.ci"; do
  i=$((i + 1))
  popt="$opt"; probe subject "$tmp/names.txt" "$tmp/copies" > "$tmp/s$i.txt" 2> "$tmp/s$i.err" || { popt=""; fail "$opt: Probe8 subject did not run: $(head -c 300 "$tmp/s$i.err")"; continue; }; popt=""
  layer="$(head -1 "$tmp/s$i.txt" | cut -c3-)"
  if same "$tmp/s0.txt" "$tmp/s$i.txt"; then ok "$opt ($layer): the default's answers byte for byte"
  else diff <(tail -n +2 "$tmp/s0.txt" | cut -f1-4) <(tail -n +2 "$tmp/s$i.txt" | cut -f1-4) | head -4 | sed 's/^/      /'; fail "$opt: the answers differ from the default's"; fi
  w="$(old "$tmp/oracle.txt" "$tmp/s$i.txt")"
  if [ "$w" -gt 0 ]; then ok "$opt: the rule O7 replaced gets $w name(s) wrong here, so this check catches it"
  else fail "$opt: the replaced rule gets every name right here, so this option shows nothing"; fi
done

echo "== 3. KS4's LibraryExceptions.modeled on a planted pinned-library jar (expected/modeled.txt), under three options"
for opt in "" "--limit-modules=java.se" "--add-modules=ALL-SYSTEM"; do
  popt="$opt"; probe modeled > "$tmp/modeled.txt" 2> "$tmp/modeled.err"; popt=""
  if cmp -s "$tmp/modeled.txt" "$here/expected/modeled.txt"; then ok "${opt:-default}: expected/modeled.txt"
  else diff "$here/expected/modeled.txt" "$tmp/modeled.txt" | head -6 | sed 's/^/      /'; fail "${opt:-default}: LibraryExceptions.modeled differs from expected/modeled.txt"; fi
done

echo "== 4. the CLI's render: the committed listing under a limit; O7's plant the same under three options; the absent plant stops"
render() { local jarcp="$1"; shift; "${J[@]}" "$@" -cp "$jarcp" achates.cli.Main jdk-closure --versions "$root/versions.toml"; }
render "$cp" --limit-modules=java.se > "$tmp/r-limited.txt" 2> "$tmp/r-limited.err"; rc=$?
if [ "$rc" = 0 ] && cmp -s "$tmp/r-limited.txt" "$root/docs/jdk-model-closure.txt"; then ok "--limit-modules=java.se: docs/jdk-model-closure.txt byte for byte"
else fail "--limit-modules=java.se: exit $rc, the listing differs from docs/jdk-model-closure.txt: $(head -c 200 "$tmp/r-limited.err")"; fi
probe shadow "${std[0]}" "$tmp/o7.jar" o7 > /dev/null 2>&1 && probe shadow "${std[0]}" "$tmp/absent.jar" absent > /dev/null 2>&1 || fail "Probe8 shadow did not run"
roots="$(grep -c '^reach root ' "$root/docs/jdk-model-closure.txt")"
# judge_o7 <listing> <exit>: the plant's render roots no ZException and has the committed listing's number of roots
judge_o7() { [ "$2" = 0 ] && ! grep -q 'kotlin/review/ZException' "$1" && [ "$(grep -c '^reach root ' "$1")" = "$roots" ]; }
k=0
for opt in "" "--limit-modules=java.se" "--add-modules=ALL-SYSTEM"; do
  k=$((k + 1))
  # shellcheck disable=SC2086
  render "$nostd$tmp/o7.jar" $opt > "$tmp/o7-$k.txt" 2> "$tmp/o7-$k.err"; rc=$?
  if judge_o7 "$tmp/o7-$k.txt" "$rc"; then ok "O7's plant, ${opt:-default}: exit 0, no ZException root, $roots roots"
  else fail "O7's plant, ${opt:-default}: exit $rc, ZException lines $(grep -c ZException "$tmp/o7-$k.txt"), roots $(grep -c '^reach root ' "$tmp/o7-$k.txt") (want $roots): $(head -c 200 "$tmp/o7-$k.err")"; fi
done
cmp -s "$tmp/o7-1.txt" "$tmp/o7-2.txt" && cmp -s "$tmp/o7-1.txt" "$tmp/o7-3.txt" && ok "O7's plant: the three listings are one, byte for byte" \
  || fail "O7's plant: the listing depends on the renderer's module options"
render "$nostd$tmp/absent.jar" > "$tmp/absent.txt" 2>&1; rc=$?
if [ "$rc" != 0 ] && grep -q 'JDK_CLOSURE_UNRESOLVED.*jdk/jshell/NotAnImageClass8' "$tmp/absent.txt"; then ok "the absent plant stops the render: $(head -1 "$tmp/absent.txt" | cut -c1-120)"
else fail "the absent plant: exit $rc, $(head -c 200 "$tmp/absent.txt")"; fi

echo "== 5. achates extract on the analysed program, against the JVM's run"
probe program "$tmp/prog" > /dev/null 2>&1 || fail "Probe8 program did not run"
java -cp "$tmp/prog:$tmp/tools" Witness8 p.Main#e p.Main#f > "$tmp/witness.txt" 2>&1
cmp -s "$tmp/witness.txt" "$here/expected/witness.txt" && ok "the JVM: $(tr '\n\t' '; ' < "$tmp/witness.txt")" \
  || { cat "$tmp/witness.txt" | sed 's/^/      /'; fail "the JVM's run differs from expected/witness.txt"; }
# extract <out> [<JVM option>...]
extract() { local out="$1"; shift; "${J[@]}" "$@" -cp "$cp" achates.cli.Main extract --compiler assembler --classpath "$tmp/prog" \
  --entry 'p.Main#e(I)I' --entry 'p.Main#f(I)I' --out="$out"; }
extract "$tmp/doc.json" > "$tmp/extract.log" 2>&1; rc=$?
python3 - "$tmp/doc.json" > "$tmp/extract.txt" 2>&1 <<'PY'
import json, sys
d = json.load(open(sys.argv[1]))
for m in d["methods"]:
    print(m["id"], "refused " + ", ".join(r["code"] + " " + r["detail"] for r in m["refused"]) if m.get("refused") else "lifted")
print("classes", " ".join(c["name"] for c in d.get("classes", [])))
PY
if [ "$rc" = 0 ] && cmp -s "$tmp/extract.txt" "$here/expected/extract.txt"; then ok "default: $(tr '\n' ';' < "$tmp/extract.txt" | cut -c1-200)"
else sed 's/^/      /' "$tmp/extract.txt" | head -5; fail "default: exit $rc, the document's verdicts differ from expected/extract.txt"; fi
extract "$tmp/doc-limited.json" --limit-modules=java.se > "$tmp/extract-limited.log" 2>&1; rc=$?
if [ "$rc" = 0 ] && cmp -s "$tmp/doc.json" "$tmp/doc-limited.json"; then ok "--limit-modules=java.se: the default's document byte for byte"
elif [ "$rc" = 2 ] && [ ! -e "$tmp/doc-limited.json" ] && grep -q -- 'input argument: --limit-modules=java.se' "$tmp/extract-limited.log"; then
  ok "--limit-modules=java.se: a stop that names the option, without a document ($(head -1 "$tmp/extract-limited.log" | cut -c1-110))"
else fail "--limit-modules=java.se: exit $rc, neither the default's document nor a stop naming the option: $(head -c 200 "$tmp/extract-limited.log")"; fi

echo "== 6. plants: one wrong cell in a copy is caught by the same comparisons"
sed '0,/\tjdk jdk\.jshell$/s//\tpath/' "$tmp/oracle.txt" > "$tmp/oracle-planted.txt"
if cmp -s "$tmp/oracle.txt" "$tmp/oracle-planted.txt"; then fail "could not plant the oracle"
elif agree "$tmp/oracle-planted.txt" "$tmp/s0.txt" > /dev/null; then fail "an oracle with one jdk.jshell class made the class path's is not caught"
else ok "an oracle with one jdk.jshell class made the class path's is caught"; fi
awk -F'\t' 'BEGIN { OFS = "\t" } NR > 1 && $1 == "jdk/jshell/JShellException" { $2 = "not" } { print }' "$tmp/s2.txt" > "$tmp/s2-planted.txt"
if cmp -s "$tmp/s2.txt" "$tmp/s2-planted.txt"; then fail "could not plant the java.se subject"
elif same "$tmp/s0.txt" "$tmp/s2-planted.txt"; then fail "a java.se answer with JShellException made not the JDK's is not caught"
else ok "a java.se answer with JShellException made not the JDK's (O7's finding) is caught"; fi
sed '1s/\tnot$/\tmodeled/' "$here/expected/modeled.txt" > "$tmp/modeled-planted.txt"
if cmp -s "$here/expected/modeled.txt" "$tmp/modeled-planted.txt"; then fail "could not plant expected/modeled.txt"
elif cmp -s "$tmp/modeled-planted.txt" "$tmp/modeled.txt"; then fail "ZException's chain made modeled is not caught"
else ok "a modeled.txt with the JShellException child modeled (O7's finding) is caught"; fi
{ cat "$tmp/o7-1.txt"; echo "reach root kotlin/review/ZException#<init>()V"; } > "$tmp/o7-planted.txt"
judge_o7 "$tmp/o7-planted.txt" 0 && fail "a listing with ZException rooted is not caught" || ok "a listing with ZException rooted (O7's finding) is caught"

if [ "$fails" = 0 ]; then echo "M7-T8 review: all ok"; else echo "M7-T8 review: $fails FAIL"; fi
[ "$fails" = 0 ]

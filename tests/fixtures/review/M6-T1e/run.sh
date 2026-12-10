#!/usr/bin/env bash
# Reviewer set for M6-T1e (KN4 in frontend/own, KN5 in frontend/ir, E1 to E3 in frontend/emit), filed at round 1 (docs/reviews/M6-T1e.md,
# "Round 1") and extended at round 2 ("Round 2": F1's repair, the accumulated loop head). Usage, from anywhere:
#   tests/fixtures/review/M6-T1e/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when every check passes.
#
# The property (docs/ownership.md sections 1, 4, 5, 5.0 and 5.1 as the branch writes them since F1's repair, e42c2a41): the analysis of
# every valid document settles: section 5's head ascends, h(n+1) = h(n) join h0 join the end of the body and its continues, until
# h(n+1) = h(n), even where a statement's transfer is not monotone (sections 1 and 4); only the pass judged in that head reports. And its
# verdicts are the text's: a maybe-null local is admitted at its two tests and at the flagged boundaries of 5.0 only, refined for its whole
# copy group and the group that holds its path, and every store, call write and new run of an allocation ends what it may change.
#
# 1. The probes are compiled by javac (tools/probes/Spin.java, Heads.java, Kn4a.java), ECJ (Spin.java, Heads.java) and the install's
#    kotlinc (Kn4k.kt, Kn4m.kt), and `bin/achates extract` lifts the methods of tools/entries.txt; tools/docs1e.py cuts the Spin and Heads
#    documents into one document for each method (a method that the checker cannot judge refuses its whole document) and sets the flags
#    of tools/flags.txt on the kotlinc one, as KN1 to KN3 have the lifter write them for each `T?` slot.
# 2. tools/Check1e.java runs the product's checker (OwnChecker, the install's jars) over every document in one JVM.
# 3. F1: each Spin document gets a manifest, and its line is the one the text gives once the head settles (expected/f1.txt). On the
#    branch at round 1 the four loops never settle: no manifest, docs/ownership.md section 1's limit.
# 3b. Round 2: each Heads document (other loop shapes of F1's kind: nested, by a continue, two locals, in a recursive method; and
#    keepsArm, what the accumulated head keeps of a first pass) has the line of expected/heads.txt.
# 4. The other probes' lines equal expected/verdicts.txt (each derived from the text first: README.md, "Tried, no finding").
# --deep adds: 5. every accepted probe of tools/inputs.tsv (in the kn4a, kn4k and whole javac Heads documents) through `achates lean`,
# `lake build` and `achates run` against `achates jvm-run --heap-check` (the writes from the manifest), outcomes equal. The planting line of mutant ir-swap-arms, whose rewrite of
# review/M3-T1a's whileNull is Spin.whileNullSwapped, is the plan's own command (M6-T1e, item 4 (b)), run by the reviewer by hand.
#
# No fixture marker: the files are drivers and probes, judged here. About 25 CPU s once the heads settle (the four F1 documents take
# about 2 s each to reach the limit on the branch at round 1, and four Heads documents as long under round 1's head). --deep about 100
# CPU s more. Needs python3, java, javac (the pinned JDK 21), the CLI's install (ECJ, kotlinc and kotlin-stdlib in its lib) and, for
# --deep, lake and lean/ with its library built.
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0; oks=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; oks=$((oks + 1)); }
export PYTHONDONTWRITEBYTECODE=1
for t in python3 java javac; do command -v "$t" > /dev/null || { echo "M6-T1e review: FAIL $t is not on PATH" >&2; exit 1; }; done
achates="$root/bin/achates"
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$achates" --version > /dev/null 2>&1 || { echo "M6-T1e review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
one() { ls "$lib"/$1-[0-9]*.jar 2> /dev/null | head -1; }
ECJ="$(one ecj)"; STDLIB="$(one kotlin-stdlib)"
KCP="$(one kotlin-compiler-embeddable):$STDLIB:$(one kotlin-script-runtime):$(one kotlin-reflect):$(one kotlinx-coroutines-core-jvm):$(one annotations):$(one kotlin-daemon-embeddable):$(one kotlin-build-tools-api)"
[ -n "$ECJ" ] && [ -n "$STDLIB" ] && [ -n "$(one kotlin-compiler-embeddable)" ] && [ -n "$(one own)" ] || { echo "M6-T1e review: FAIL the install's lib lacks ECJ, kotlinc, kotlin-stdlib or the checker" >&2; exit 1; }
jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -Xshare:auto)

echo "== 1. the probes, compiled and lifted; the documents (tools/docs1e.py)"
mkdir -p "$tmp/javac" "$tmp/ecj" "$tmp/kotlinc" "$tmp/docs" "$tmp/cls"
javac --release 21 -g -nowarn -d "$tmp/javac" "$here/tools/probes/Spin.java" "$here/tools/probes/Heads.java" "$here/tools/probes/Kn4a.java" > "$tmp/javac.log" 2>&1 \
  || { cat "$tmp/javac.log"; fail "javac compiles Spin.java, Heads.java and Kn4a.java"; }
java "${jvm[@]}" -cp "$ECJ" org.eclipse.jdt.internal.compiler.batch.Main -21 -g -nowarn -d "$tmp/ecj" "$here/tools/probes/Spin.java" "$here/tools/probes/Heads.java" > "$tmp/ecj.log" 2>&1 \
  || { cat "$tmp/ecj.log"; fail "ECJ compiles Spin.java and Heads.java"; }
java "${jvm[@]}" -cp "$KCP" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture -cp "$STDLIB" \
  -d "$tmp/kotlinc" "$here/tools/probes/Kn4k.kt" "$here/tools/probes/Kn4m.kt" > "$tmp/kotlinc.log" 2>&1 || { cat "$tmp/kotlinc.log"; fail "kotlinc compiles Kn4k.kt and Kn4m.kt"; }
extract() { # <compiler> <group> <classpath> <out>
  local args=() id
  while read -r c g id; do [ "$c" = "$1" ] && [ "$g" = "$2" ] && args+=("--entry=$id"); done < <(grep -v '^#' "$here/tools/entries.txt")
  "$achates" extract --compiler="$1" --classpath="$3" "${args[@]}" --out="$4" > "$tmp/extract.$1.$2.log" 2>&1 || { cat "$tmp/extract.$1.$2.log"; fail "extract $1 $2"; }
}
extract javac f1 "$tmp/javac" "$tmp/f1.javac.json"
extract ecj f1 "$tmp/ecj" "$tmp/f1.ecj.json"
extract javac heads "$tmp/javac" "$tmp/heads.javac.json"
extract ecj heads "$tmp/ecj" "$tmp/heads.ecj.json"
extract javac kn4a "$tmp/javac" "$tmp/docs/kn4a.javac.ir.json"
extract kotlinc kn4k "$tmp/kotlinc:$STDLIB" "$tmp/kn4k.json"
for c in javac ecj; do python3 "$here/tools/docs1e.py" one "$tmp/f1.$c.json" "$tmp/docs" "f1.$c" || fail "docs1e.py one ($c)"; done
for c in javac ecj; do python3 "$here/tools/docs1e.py" one "$tmp/heads.$c.json" "$tmp/docs" "heads.$c" || fail "docs1e.py one (heads, $c)"; done
python3 "$here/tools/docs1e.py" flags "$tmp/kn4k.json" "$here/tools/flags.txt" "$tmp/docs/kn4k.kotlinc.ir.json" || fail "docs1e.py flags"
"$achates" validate-ir "$tmp/docs/kn4k.kotlinc.ir.json" > "$tmp/valid.txt" 2>&1 && ok "the flagged kotlinc document is valid (V-FLAG-1, KN5)" \
  || { sed 's/^/   /' "$tmp/valid.txt" | head -5; fail "the flagged kotlinc document is valid (V-FLAG-1, KN5)"; }

echo "== 2. the product's checker over every document (tools/Check1e.java)"
javac "${jvm[@]/#/-J}" -nowarn -cp "$lib/*" -d "$tmp/cls" "$here/tools/Check1e.java" > "$tmp/javac2.txt" 2>&1 \
  || { cat "$tmp/javac2.txt"; echo "M6-T1e review: FAIL the driver does not compile" >&2; exit 1; }
( cd "$tmp/docs" && ls ) > "$tmp/docs.txt"
java -XX:ActiveProcessorCount=1 -XX:+UseSerialGC -cp "$tmp/cls:$lib/*" Check1e $(sed "s|^|$tmp/docs/|" "$tmp/docs.txt") > "$tmp/out.txt" 2> "$tmp/out.err" \
  || { cat "$tmp/out.err"; fail "the driver"; }
cat "$tmp/out.txt" | cut -c1-200 | sed 's/^/   /'

echo "== 3. F1: every Spin document gets a manifest, the line the text gives once the head settles (expected/f1.txt)"
grep -A1 '^doc f1\.' "$tmp/out.txt" | grep -v '^--$' > "$tmp/f1.txt"
while IFS= read -r want; do
  case "$want" in doc*) d="$want"; continue ;; esac
  got="$(grep -A1 -x -F "$d" "$tmp/f1.txt" | sed -n 2p)"
  if grep -q -x -F "$d" "$tmp/f1.txt" && [ "$got" = "$want" ]; then ok "${d#doc }: $want"
  else fail "${d#doc }: $(grep -F "${d} NO MANIFEST" "$tmp/f1.txt" | sed 's/^doc [^ ]* //' | cut -c1-160)${got:+got: $got} (want: $want; section 5's head must settle: sections 1 and 4)"; fi
done < "$here/expected/f1.txt"

echo "== 3b. round 2: the Heads documents, the line the accumulated head gives (expected/heads.txt)"
grep -A1 '^doc heads\.' "$tmp/out.txt" | grep -v '^--$' > "$tmp/heads.txt"
while IFS= read -r want; do
  case "$want" in doc*) d="$want"; continue ;; esac
  got="$(grep -A1 -x -F "$d" "$tmp/heads.txt" | sed -n 2p)"
  if grep -q -x -F "$d" "$tmp/heads.txt" && [ "$got" = "$want" ]; then ok "${d#doc }: $want"
  else fail "${d#doc }: $(grep -F "${d} NO MANIFEST" "$tmp/heads.txt" | sed 's/^doc [^ ]* //' | cut -c1-160)${got:+got: $got} (want: $want; section 5's accumulated head)"; fi
done < "$here/expected/heads.txt"

echo "== 4. the other probes: expected/verdicts.txt, each line derived from the text (README.md)"
awk '/^doc (f1|heads)\./ { skip = 1; next } /^doc / { skip = 0 } !skip' "$tmp/out.txt" > "$tmp/verdicts.txt"
if diff "$here/expected/verdicts.txt" "$tmp/verdicts.txt" > "$tmp/vdiff.txt"; then ok "$(grep -c '^method' "$tmp/verdicts.txt") method lines equal expected/verdicts.txt"
else sed 's/^/   /' "$tmp/vdiff.txt"; fail "the probes' verdicts differ from expected/verdicts.txt (the text's readings)"; fi

if [ "$deep" = 1 ]; then
  echo "== 5. --deep: the accepted probes, model against the JVM under the heap-shape monitor (tools/inputs.tsv)"
  command -v lake > /dev/null || { echo "M6-T1e review: FAIL lake is not on PATH" >&2; exit 1; }
  for d in kn4a.javac kn4k.kotlinc heads.javac; do
    w="$tmp/m.$d"; mkdir -p "$w"
    cp="$tmp/javac"; [ "$d" = kn4k.kotlinc ] && cp="$tmp/kotlinc:$STDLIB"
    doc="$tmp/docs/$d.ir.json"; [ "$d" = heads.javac ] && doc="$tmp/heads.javac.json"
    "$achates" check --out="$w/m.json" "$doc" > "$w/check.txt" 2>&1 || { cat "$w/check.txt"; fail "$d: achates check"; continue; }
    "$achates" lean --manifest="$w/m.json" --out="$w/pkg" "$doc" > "$w/lean.txt" 2>&1 || { cat "$w/lean.txt"; fail "$d: achates lean"; continue; }
    (cd "$w/pkg" && lake build < /dev/null > ../lake.txt 2>&1) || { tail -20 "$w/lake.txt"; fail "$d: lake build"; continue; }
    for m in $(cut -f1 "$here/tools/inputs.tsv" | sort -u); do
      python3 - "$w/m.json" "$doc" "$m" > "$w/writes.txt" <<'PY' || continue
import json, sys
man = json.load(open(sys.argv[1])); ir = json.load(open(sys.argv[2]))
e = [e for e in man["methods"] if e["id"] == sys.argv[3]]
if not e: sys.exit(1)
if e[0]["status"] != "ACCEPTED": print("REJECTED"); sys.exit(0)
names = [p["name"] for p in [x for x in ir["methods"] if x["id"] == sys.argv[3]][0]["params"]]
print(",".join(str(names.index(n)) for n in e[0].get("writes", [])))
PY
      wr="$(cat "$w/writes.txt")"
      if [ "$wr" = REJECTED ]; then fail "$m is rejected, and tools/inputs.tsv lists it"; continue; fi
      awk -F'\t' -v m="$m" '$1 == m { print $2 }' "$here/tools/inputs.tsv" > "$w/in.ndjson"
      "$achates" run --ir="$doc" --lean-exe="$w/pkg/.lake/build/bin/main" --method="$m" --inputs="$w/in.ndjson" > "$w/model.out" 2> "$w/model.err" || { head -3 "$w/model.err"; }
      wa=(); [ -n "$wr" ] && wa=(--writes="$wr")
      "$achates" jvm-run --heap-check --no-cache --ir="$doc" --classpath="$cp" --method="$m" "${wa[@]}" --inputs="$w/in.ndjson" > "$w/jvm.out" 2> "$w/jvm.err"; rc=$?
      if [ "$rc" = 0 ] && cmp -s "$w/model.out" "$w/jvm.out"; then ok "$m: model = JVM on $(wc -l < "$w/in.ndjson") input(s), monitor quiet"
      else paste -d'\n' "$w/in.ndjson" "$w/model.out" "$w/jvm.out" | head -12 | sed 's/^/   /'; head -3 "$w/jvm.err" | sed 's/^/   /'; fail "$m: model against JVM (jvm-run exit $rc)"; fi
    done
  done
fi

echo "M6-T1e review: $oks ok, $fails failed"
[ "$fails" = 0 ]

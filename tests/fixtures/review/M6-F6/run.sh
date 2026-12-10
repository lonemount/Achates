#!/usr/bin/env bash
# Reviewer set for M6-F6 (plan/M6-tasks.md, M6-F6: the reviewer checks each java-patch of the M6-F6 entries against its entry; decision
# "M3-mutkinds", items 1, 4 and 5; docs/reviews/M6-F6.md, round 1). Usage, from anywhere:
#   tests/fixtures/review/M6-F6/run.sh [--deep] [--update] [<repo root>]     (default: the current directory)
# Exit 0 when every check passes and the outputs equal the pins (expected/kotlin.txt, expected/own.txt; with --deep also
# expected/own-corpus.txt); --update rewrites the pins (read their diff first: each line is read against the entries, README.md).
#
# The property (decision "M3-mutkinds", item 5): each patch plants its entry's `bug`, in its entry's `component`, and nothing else; and
# what its `caught_by` names sees it. A plant is judged against the text with the entry's one defect, member by member or method by
# method, never against the product's own output alone.
#
#   1. kotlin. The install's kotlinc compiles review/M6-T1a's probes, review/M6-T1b's Kn1b.kt and Names1b.kt (the class files of
#      review/M6-T1b's part 6) and probes/Kn6f.kt; and, apart, probes/Forge6f.kt, whose class files tools/Forge6f.java rewrites so
#      that an unsigned value meets a descriptor position outside KN2's set (guard 3). tools/Plant6f.java plants each of the six
#      kotlin patches (frontend/kotlin's main sources copied, the patch applied strictly, compiled with the pinned kotlin-metadata-jvm)
#      and runs tools/Judge6f.java in the variant's own class loader: for every member of every class file, the planted reader
#      (Reader1b.production) against the text (Reader1b.text: KN1 to KN3, review/M6-T1a's Facts.java) and against the text with the
#      entry's one defect. The control (the unpatched reader) must agree with the text on every member; each patch must move only what
#      its entry says (no OTHER, no MISSED line) and move something; and the class files of part 6 must show it (caught_by).
#   2. kotlin-fact-wrong-overload, read from the text alone (round 1's F3; its patch, since round 2, is judged in 1): the functions
#      that share a name with another recorded signature, read with the values of the first signature of that name, as the text's
#      guards 2 and 3 judge them (the `name-only` lines).
#   3. expected/kotlin.txt pins every line of 1 and 2.
#   4. own. javac compiles probes/Own6f.java, `achates extract` lifts it; review/M6-T1e's Kn4a.java (javac) and Kn4k.kt, Kn4m.kt
#      (kotlinc, with that set's tools/flags.txt, the only documents with nullable flags on this tree) as that set lifts them; with the
#      goldens of OwnMaybeNullEscape, OwnMaybeNullStale and OwnMaybeNullUse (javac, ECJ, kotlinc); and probes/marker6f.kotlinc.ir.json
#      (written by hand, item 8: callees with a trailing marker parameter, L40, which M6-T3b's ordinaryParams() leaves out of a call's
#      arguments, called with null, Null and M arguments). tools/Plant6f.java plants each of the
#      three own patches (the touched files, compiled against the install's jars) and the product's checker judges every document;
#      every manifest entry that differs from the control's is a line, pinned in expected/own.txt (README.md reads each against its
#      entry: the probes beside them that must not move do not appear).
#   5. --deep: the same over every IR golden under tests/fixtures/expected/ir. The corpus's totals are not pinned (C2-T1zw: a pinned
#      total went stale with every task that adds goldens): the documents and their methods are counted here, at run time, from the
#      files themselves, and the control and each variant must have judged exactly that many documents and hold exactly one entry
#      per method. expected/own-corpus.txt pins what decides the check: each patch's differing entries, by document and method, with
#      their verdict moves, and their number.
#
# No fixture marker: the files are drivers and probes, judged here. About 37 CPU s; --deep about 56 more (2,328 goldens). Needs python3, java, javac,
# git, the CLI's install (kotlinc and kotlin-stdlib in its lib) and the pinned kotlin-metadata-jvm (gradle/libs.versions.toml): the
# install's lib, a Gradle cache (its SHA-1 must be its directory's name) or ACHATES_KOTLIN_METADATA_JAR; without it parts 1 to 3 fail.
set -u
deep=0; update=0
while [ $# -gt 0 ]; do
  case "$1" in --deep) deep=1; shift ;; --update) update=1; shift ;; *) break ;; esac
done
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0; oks=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; oks=$((oks + 1)); }
export PYTHONDONTWRITEBYTECODE=1
for t in python3 java javac javap git; do command -v "$t" > /dev/null || { echo "M6-F6 review: FAIL $t is not on PATH" >&2; exit 1; }; done
achates="$root/bin/achates"
"$achates" --version > /dev/null 2>&1 || { echo "M6-F6 review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
one() { ls "$lib"/$1-[0-9]*.jar 2> /dev/null | head -1; }
STDLIB="$(one kotlin-stdlib)"
KCP="$(one kotlin-compiler-embeddable):$STDLIB:$(one kotlin-script-runtime):$(one kotlin-reflect):$(one kotlinx-coroutines-core-jvm):$(one annotations):$(one kotlin-daemon-embeddable):$(one kotlin-build-tools-api)"
[ -n "$STDLIB" ] && [ -n "$(one kotlin-compiler-embeddable)" ] && [ -n "$(one own)" ] || { echo "M6-F6 review: FAIL the install's lib lacks kotlinc, kotlin-stdlib or the checker" >&2; exit 1; }
jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC)
kotlinc() { java "${jvm[@]}" -cp "$KCP" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture -cp "$STDLIB" "$@"; }
pin() { # <name>: the output against expected/<name>
  if [ "$update" = 1 ]; then cp "$tmp/$1" "$here/expected/$1"; ok "expected/$1 written (--update)"
  elif diff "$here/expected/$1" "$tmp/$1" > "$tmp/$1.diff"; then ok "$(grep -vc '^==' "$tmp/$1") lines equal expected/$1"
  else head -30 "$tmp/$1.diff" | sed 's/^/   /'; fail "the lines differ from expected/$1 (above; README.md reads each pinned line)"; fi
}
KOTLIN_IDS=(kotlin-nullable-fact-dropped-return kotlin-nullable-fact-dropped-param kotlin-nullable-fact-dropped-field kotlin-arity-guard-dropped kotlin-unsigned-classifier-as-signed kotlin-fact-wrong-overload)
OWN_IDS=(own-kn4-refine-equal-binding own-kn4-allocation-rule-dropped own-kn4-null-arg-unflagged-param)

echo "== 1. kotlin: the six patches through the planted reader (tools/Plant6f.java kotlin, tools/Judge6f.java)"
mver="$(sed -n 's/^kotlin-metadata = "\(.*\)"$/\1/p' "$root/gradle/libs.versions.toml")"
meta=""
[ -n "$mver" ] && [ -f "$lib/kotlin-metadata-jvm-$mver.jar" ] && meta="$lib/kotlin-metadata-jvm-$mver.jar"
for c in "${GRADLE_USER_HOME:+$GRADLE_USER_HOME/caches}" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:+$ACHATES_GRADLE_SHARED_HOME/caches}" \
    "$root/.gradle-user/caches" "${HOME:+$HOME/.gradle/caches}"; do
  [ -n "$meta" ] || [ -z "$c" ] || [ -z "$mver" ] && continue
  for j in "$c"/modules-2/files-2.1/org.jetbrains.kotlin/kotlin-metadata-jvm/"$mver"/*/kotlin-metadata-jvm-"$mver".jar; do
    [ -f "$j" ] && [ "$(sha1sum "$j" | cut -c1-40)" = "$(basename "$(dirname "$j")")" ] && { meta="$j"; break; }
  done
done
[ -n "$meta" ] || meta="${ACHATES_KOTLIN_METADATA_JAR:-}"
m1a="$root/tests/fixtures/review/M6-T1a/probes"; b1="$root/tests/fixtures/review/M6-T1b"
mkdir -p "$tmp/judge" "$tmp/plant"
javac "${jvm[@]/#/-J}" -nowarn -cp "$lib/*" -d "$tmp/plant" "$here/tools/Plant6f.java" > "$tmp/javac-plant.txt" 2>&1 \
  || { cat "$tmp/javac-plant.txt"; echo "M6-F6 review: FAIL tools/Plant6f.java does not compile" >&2; exit 1; }
if [ -z "$meta" ]; then
  fail "1. no kotlin-metadata-jvm-$mver.jar in the install's lib, a Gradle cache or ACHATES_KOTLIN_METADATA_JAR: the kotlin patches are not judged"
else
  kotlinc -d "$tmp/kout" "$m1a/Probe1.kt" "$m1a/Ctx.kt" "$m1a/Clash.kt" "$m1a/Probe2.kt" "$m1a/Kn12.kt" "$m1a/Mf1.kt" "$m1a/Mf2.kt" "$m1a/Groups.kt" \
    "$m1a/Kn2r3.kt" "$b1/probes/Kn1b.kt" "$b1/probes/Names1b.kt" "$here/probes/Kn6f.kt" > "$tmp/kotlinc.txt" 2>&1 || { cat "$tmp/kotlinc.txt"; fail "1. kotlinc compiles the probes"; }
  kotlinc -d "$tmp/kforge" "$here/probes/Forge6f.kt" > "$tmp/kotlinc2.txt" 2>&1 || { cat "$tmp/kotlinc2.txt"; fail "1. kotlinc compiles probes/Forge6f.kt"; }
  rcp="$(one ir):$(one asm):$(one asm-tree):$meta:$STDLIB"
  if javac "${jvm[@]/#/-J}" -nowarn -cp "$rcp" -d "$tmp/judge" "$root"/frontend/kotlin/src/main/java/achates/kotlin/*.java \
      "$root/tests/fixtures/review/M6-T1a/tools/Facts.java" "$b1/tools/Reader1b.java" "$here/tools/Judge6f.java" "$here/tools/Forge6f.java" > "$tmp/javac-judge.txt" 2>&1; then
    f="$tmp/kforge/review6f/forge"
    { java "${jvm[@]}" -cp "$tmp/judge:$rcp" Forge6f "$f/Forge6fKt.class" "$tmp/forged/review6f/forge/Forge6fKt.class" \
        "fun fu fu (Ljava/lang/String;[I)I" "fun fl fl ([I)Ljava/lang/Object;" "fun fa fa ([Ljava/lang/String;[I)I" \
      && java "${jvm[@]}" -cp "$tmp/judge:$rcp" Forge6f "$f/FF.class" "$tmp/forged/review6f/forge/FF.class" "field pu Ljava/lang/String;"; } > "$tmp/forge.txt" 2>&1 \
      && ok "1. tools/Forge6f.java forges four members: $(grep -c '^forged' "$tmp/forge.txt") signatures, metadata written back in strict form" \
      || { cat "$tmp/forge.txt"; fail "1. tools/Forge6f.java forges the four members"; }
    ( cd "$tmp" && find kout kforge forged -name '*.class' | sort | sed "s|^|$tmp/|" ) > "$tmp/files.txt"
    ( cd "$tmp" && find kout -name '*.class' -not -path '*/review6f/*' | sort | sed "s|^|$tmp/|" ) > "$tmp/part6.txt"
    java "${jvm[@]}" -cp "$tmp/plant:$lib/*" Plant6f kotlin "$root" "$tmp/kw" "$tmp/judge" "$rcp" "$tmp/files.txt" "$tmp/part6.txt" "${KOTLIN_IDS[@]}" > "$tmp/kotlin.raw" 2>&1 \
      || { grep -v '^\(entry\|OTHER\|MISSED\|name-only\|==\)' "$tmp/kotlin.raw" | head -20; fail "1. tools/Plant6f.java plants and judges every variant"; }
    grep '^\(entry\|OTHER\|MISSED\|name-only\|==\)' "$tmp/kotlin.raw" > "$tmp/kotlin.txt"
    line() { grep "^== $1: " "$tmp/kotlin.txt"; }
    count() { line "$1" | sed -n "s/.* $2 \([0-9]*\)[,;].*/\1/p"; }
    six() { line "$1" | sed -n 's/.*part 6 (review\/M6-T1b) DISAGREE \([0-9]*\)$/\1/p'; }
    [ "$(count control entry)" = 0 ] && [ "$(count control OTHER)" = 0 ] && [ "$(count control MISSED)" = 0 ] \
      && ok "1. control: the unpatched reader gives every member of the $(line control | sed 's/^== control: \([0-9]*\) classes, \([0-9]*\) members.*/\1 classes (\2 members)/') the text's facts, the forged ones included" \
      || fail "1. control: the unpatched reader and the text disagree ($(line control))"
    for id in "${KOTLIN_IDS[@]}"; do
      e="$(count "$id" entry)"; o="$(count "$id" OTHER)"; m="$(count "$id" MISSED)"; s="$(six "$id")"
      if [ -n "$e" ] && [ "$o" = 0 ] && [ "$m" = 0 ] && [ "$e" -gt 0 ]; then ok "1. $id plants exactly its entry's bug: $e members moved as its bug says, none other"
      else
        grep "^\(OTHER\|MISSED\) $id " "$tmp/kotlin.txt" | head -6 | cut -c1-330 | sed 's/^/   /'
        fail "1. $id: ${o:-?} members move where its entry does not say (OTHER), ${m:-?} do not move where it does (MISSED), ${e:-?} as it says (above; docs/reviews/M6-F6.md)"
      fi
      [ -n "$s" ] && [ "$s" -gt 0 ] && ok "1. $id is seen by review/M6-T1b's part 6 (its caught_by): $s DISAGREE lines on that part's class files" \
        || fail "1. $id: no member of review/M6-T1b's part 6 class files moves, though its caught_by names that part"
    done
    echo "== 2. kotlin-fact-wrong-overload: a match by name alone, then the text's guards 2 and 3"
    grep '^name-only' "$tmp/kotlin.txt" | cut -c1-260 | sed 's/^/   /'
    grep -q '^name-only review6f/Kn6fKt g(\[J)I read with the values of g(\[I)I: NO FACT (types at 0: ' "$tmp/kotlin.txt" \
      && grep -q '^name-only review6f/Kn6fKt h(\[ILjava/lang/Object;)I read with the values of h(\[ILjava/lang/String;)I: ok flags=\[p0:nullable\] | text flags \[\]$' "$tmp/kotlin.txt" \
      && ok "2. by name alone, g([J)I read with the values of g([I)I gets no fact (guard 3: IntArray? is compared with [I only), not its entry's flag; h([ILjava/lang/Object;)I, read with h([ILjava/lang/String;)I's, gets p0:nullable where the text has none" \
      || fail "2. the name-only readings of review6f.Kn6fKt's g and h are not the ones README.md gives"
    echo "== 3. the pin"
    pin kotlin.txt
  else
    cat "$tmp/javac-judge.txt"; fail "1. frontend/kotlin's main sources and the tools do not compile against the pinned library ($mver)"
  fi
fi

echo "== 4. own: the three patches through the product's checker (tools/Plant6f.java own)"
mkdir -p "$tmp/jc" "$tmp/e1j" "$tmp/docs"
javac --release 21 -g -nowarn -d "$tmp/jc" "$here/probes/Own6f.java" > "$tmp/javac-own.txt" 2>&1 || { cat "$tmp/javac-own.txt"; fail "4. javac compiles probes/Own6f.java"; }
args=(--entry='review6f.Own6f$Box#<init>()V' --entry='review6f.Own6f$Holder#<init>([I)V')
while read -r id; do args+=("--entry=$id"); done < <(javap -p -s -cp "$tmp/jc" review6f.Own6f | python3 -c '
import re, sys
name = None
for l in sys.stdin:
    l = l.strip()
    if l.startswith("descriptor:"):
        if name: print("review6f.Own6f#" + name + l.split()[1])
        name = None
        continue
    m = re.match(r".*\b([A-Za-z_$][A-Za-z0-9_$]*)\(.*\);$", l)
    name = ("<init>" if m.group(1) == "Own6f" else m.group(1)) if m else None
')
"$achates" extract --compiler=javac --classpath="$tmp/jc" "${args[@]}" --out="$tmp/docs/own6f.javac.ir.json" > "$tmp/extract-own.txt" 2>&1 \
  && ok "4. extract lifts probes/Own6f.java: $(sed -n 's/.*: \([0-9]* method(s), [0-9]* refused\).*/\1/p' "$tmp/extract-own.txt")" || { cat "$tmp/extract-own.txt"; fail "4. extract probes/Own6f.java"; }
e1="$root/tests/fixtures/review/M6-T1e/tools"
javac --release 21 -g -nowarn -d "$tmp/e1j" "$e1/probes/Kn4a.java" > "$tmp/javac-e1.txt" 2>&1 || { cat "$tmp/javac-e1.txt"; fail "4. javac compiles review/M6-T1e's Kn4a.java"; }
kotlinc -d "$tmp/e1k" "$e1/probes/Kn4k.kt" "$e1/probes/Kn4m.kt" > "$tmp/kotlinc-e1.txt" 2>&1 || { cat "$tmp/kotlinc-e1.txt"; fail "4. kotlinc compiles review/M6-T1e's Kn4k.kt and Kn4m.kt"; }
for g in kn4a kn4k; do
  a=(); comp=""
  while read -r c gg id; do [ "$gg" = "$g" ] && { a+=("--entry=$id"); comp="$c"; }; done < <(grep -v '^#' "$e1/entries.txt")
  cp="$tmp/e1j"; [ "$g" = kn4k ] && cp="$tmp/e1k:$STDLIB"
  "$achates" extract --compiler="$comp" --classpath="$cp" "${a[@]}" --out="$tmp/$g.json" > "$tmp/extract-$g.txt" 2>&1 || { cat "$tmp/extract-$g.txt"; fail "4. extract review/M6-T1e's $g"; }
done
cp "$tmp/kn4a.json" "$tmp/docs/kn4a.javac.ir.json" 2> /dev/null
python3 "$e1/docs1e.py" flags "$tmp/kn4k.json" "$e1/flags.txt" "$tmp/docs/kn4k.kotlinc.ir.json" && "$achates" validate-ir "$tmp/docs/kn4k.kotlinc.ir.json" > "$tmp/valid.txt" 2>&1 \
  && ok "4. review/M6-T1e's flagged kotlinc document is valid" || { cat "$tmp/valid.txt"; fail "4. review/M6-T1e's flagged kotlinc document"; }
cp "$here/probes/marker6f.kotlinc.ir.json" "$tmp/docs/" && "$achates" validate-ir "$tmp/docs/marker6f.kotlinc.ir.json" > "$tmp/valid-marker.txt" 2>&1 \
  && ok "4. probes/marker6f.kotlinc.ir.json (callees with a trailing marker) is valid" || { cat "$tmp/valid-marker.txt"; fail "4. probes/marker6f.kotlinc.ir.json is not valid"; }
{ ls "$tmp"/docs/*.ir.json
  for c in javac/java ecj/java kotlinc/kotlin; do for s in OwnMaybeNullEscape OwnMaybeNullStale OwnMaybeNullUse; do
    echo "$root/tests/fixtures/expected/ir/$c/ownership/$s.ir.json"; done; done; } > "$tmp/docs.txt"
own_run() { # <documents list> <out>
  java -XX:ActiveProcessorCount=1 -XX:+UseSerialGC -Xss16m -cp "$tmp/plant:$lib/*" Plant6f own "$root" "$tmp/ow.$2" "$lib" "$1" "${OWN_IDS[@]}" > "$tmp/$2.raw" 2>&1 \
    || { grep '^FAIL\|Exception' "$tmp/$2.raw" | head; fail "4. tools/Plant6f.java plants and checks every own variant ($2)"; }
  sed "s|$tmp/docs/|probe:|" "$tmp/$2.raw" | grep -v '^FAIL' > "$tmp/$2"
}
own_run "$tmp/docs.txt" own.txt
sed 's/^/   /' "$tmp/own.txt" | cut -f1-5 | cut -c1-230
for id in "${OWN_IDS[@]}"; do
  n="$(grep -c "^$id	" "$tmp/own.txt")"
  [ "$n" -gt 0 ] && ok "4. $id moves $n entries" || fail "4. $id moves no entry of the probes"
done
grep -v '^==' "$tmp/own.txt" | awk -F'\t' '$4 !~ /^REJECTED/ || $5 != "-> ACCEPTED" { bad++ } END { exit bad > 0 }' \
  && ok "4. every moved entry goes from REJECTED to ACCEPTED: each patch only waives what its rule refuses" || fail "4. an entry moves otherwise than from REJECTED to ACCEPTED (above)"
pin own.txt

if [ "$deep" = 1 ]; then
  echo "== 5. --deep: the own patches over every IR golden"
  find "$root/tests/fixtures/expected/ir" -name '*.ir.json' | sort > "$tmp/corpus.txt"
  own_run "$tmp/corpus.txt" own-corpus.txt
  sed "s|$root/||" "$tmp/own-corpus.txt" > "$tmp/own-corpus.txt.2" && mv "$tmp/own-corpus.txt.2" "$tmp/own-corpus.txt"
  # The totals, counted from the corpus itself and not by the planted checker: the documents of the list and the methods they hold.
  want="$(python3 -c '
import json, sys
docs = [l for l in open(sys.argv[1]).read().split("\n") if l]
print("%d documents, %d entries" % (len(docs), sum(len(json.load(open(d, encoding="utf-8"))["methods"]) for d in docs)))
' "$tmp/corpus.txt" 2> "$tmp/count.err")"
  heads="$(grep -c '^== ' "$tmp/own-corpus.txt")"
  good="$({ grep -x "== control: $want" "$tmp/own-corpus.txt"; for id in "${OWN_IDS[@]}"; do grep -x "== $id: $want, [0-9]* differ from the control" "$tmp/own-corpus.txt"; done; } | wc -l)"
  if [ -n "$want" ] && [ "${want%% *}" -gt 0 ] && [ "$heads" = "$((1 + ${#OWN_IDS[@]}))" ] && [ "$good" = "$heads" ]; then
    ok "5. the control and each of the ${#OWN_IDS[@]} variants judge the whole corpus as counted here from its files: $want (one per method)"
  else
    head -3 "$tmp/count.err"; grep '^== ' "$tmp/own-corpus.txt" | sed 's/^/   /'
    fail "5. a total differs from the corpus counted here from its files (${want:-not counted}): a document not judged, or not one entry per method (above)"
  fi
  # The pin holds no total: each patch's differing entries, their verdict moves and their number.
  sed 's/^\(== [^:]*\): [0-9]* documents, [0-9]* entries$/\1/; s/^\(== [^:]*: \)[0-9]* documents, [0-9]* entries, /\1/' "$tmp/own-corpus.txt" > "$tmp/own-corpus.txt.2" && mv "$tmp/own-corpus.txt.2" "$tmp/own-corpus.txt"
  pin own-corpus.txt
fi

if [ "$fails" = 0 ]; then echo "M6-F6 review: ok ($oks checks)"; else echo "M6-F6 review: FAILED ($fails FAIL, $oks ok)"; exit 1; fi

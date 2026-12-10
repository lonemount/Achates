#!/usr/bin/env bash
# Reviewer set for M6-T1b (plan/M6-tasks.md, M6-T1b; docs/reviews/M6-T1b.md: the reviewer step before round 1, and round 1). Usage:
#   tests/fixtures/review/M6-T1b/run.sh [--deep] [--update] [<repo root>]     (default: the current directory)
# Exit 0 when every check passes and the outputs equal the pins (expected/probes.txt, round1.txt, reader.txt, forged.txt); --update
# rewrites the pins (read their diff; the closed-tree checks of part 3 have no pin); --deep adds nothing.
#
# The properties. (a) docs/ownership.md section 3, the class-name requirement of docs/value-format.md 5 and 7, applied before the type
# fixed point: a class whose binary name is not an ASCII name `[A-Za-z_$][A-Za-z0-9_$]*` in each dot-separated segment is open, so a
# method that names it, directly or through a containing class, is REJECTED with `UNSUPPORTED_TYPE:<descriptor>` and no line, before
# a runner has to encode it; a class whose name the format spells is judged as before. (b) ownership section 7: every control
# character in a detail the checker generates is U+FFFD, by the lifter's spelling (docs/ir-spec.md 7), and the reasons are compared
# and ordered by the replaced bytes; no method id changes. (c) docs/ir-spec.md 6a, KN1 to KN3: frontend/kotlin's reader gives each
# member of a kotlinc class file the facts and flags that the text gives it.
#
#   1. probes/HyphenName.asm (the reviewer step before round 1; a helper program, no fixture marker): M5-F4's repro
#      (tests/fixtures/CATALOG.md, "Findings of the M5-F4 files (repro)", F1: `spec/HyphenName.useHy(Lspec/module-info;)I`), the
#      catalog's second name `Module-info`, a containing class `spec/Holder`, and the control `spec/Plain`. Assembled by tools/Asm1b.java
#      with the product's assembler (the CLI install's fixture jar), lifted by `achates extract --compiler=assembler`, judged by
#      `achates check`; pinned in expected/probes.txt.
#   2. the text's sentences on part 1's manifest: useHy and useCap REJECTED with exactly UNSUPPORTED_TYPE and the descriptor of the
#      class, without `line` or `at`; useHolder with one UNSUPPORTED_TYPE per open class it names, in section 7's order; usePlain ACCEPTED.
#   Round 1 (docs/reviews/M6-T1b.md, "Round 1"):
#   3. probes/Tree1b.json: ir-spec 11's closed-tree example `m6-tree` five times, one package each: as written (tc), with its root node
#      named `S-hape` (th) and `S<U+0085>` (tn), with its intermediate node named `M-id` and a local of that node's type (tm), and with
#      a variant named `A-v` (tv). Judged by `achates check`. The node is a class: one whose name the format cannot spell is open
#      (section 3), so th, tn and tm are REJECTED with its UNSUPPORTED_TYPE (U+FFFD for U+0085), no line; tc is ACCEPTED, and tv is
#      REJECTED with the variant's and the root's (section 3.1: a node is a type only when every variant of its tree is). Finding F1.
#   4. probes/Detail1b.asm, Names1b.asm, Holder1b.asm, assembled into one class path and lifted with their callees as entries: the
#      details the checker generates (two callees whose ids differ only in U+0085/U+0086 called by one method: one reason; their order
#      by the replaced bytes; open classes named with U+0085 and their one reason), the grammar's edges (a digit-first segment, a hyphen in
#      the package, a non-ASCII letter, a leaf class extended by another; `$` and `_` alone and `C$1` inside it), and O2 (a containing
#      class read through a callee names that class alone). Pinned in expected/round1.txt with part 5.
#   5. probes/Names1b.kt through the install's kotlinc: backticked and non-ASCII class names outside the grammar, a class with a field of
#      one, and controls inside it; extracted with --closure and judged.
#   6. the production reader (frontend/kotlin's main sources, compiled here) against the text's reading (tools/Reader1b.java: KN1's
#      class conditions and table, and KN2/KN3 by review/M6-T1a's tools/Facts.java), member by member, on every class file kotlinc writes
#      for review/M6-T1a's probes and probes/Kn1b.kt (expected/reader.txt), and on forged annotations of three of them
#      (expected/forged.txt). Needs the pinned kotlin-metadata-jvm jar (gradle/libs.versions.toml): the install's lib, a Gradle cache
#      (its SHA-1 must be its directory's name) or ACHATES_KOTLIN_METADATA_JAR; without one part 6 is skipped, and run.sh says so.
#   Round 2 (docs/reviews/M6-T1b.md, "Round 2"; the F1 repair attacked by construction):
#   7. probes/Tree2b.json: m6-tree once more per case: nested names inside the grammar (ua, `Outer$S`), a nested root name with a
#      hyphen (ub), C1 controls at both ends of the range 2.2 allows in a name (uc U+0080, ud U+009F: U+FFFD in the detail), U+00A0
#      (ue) and a supplementary character (uf), kept raw in the detail, a non-ASCII letter (uo), an intermediate node with one more
#      dot segment (ug) and a root named `S$1` (uh), inside the grammar, the intermediate node named outside the grammar while the
#      method holds only the root's type (uk: the root stays a type), and the root named outside the grammar with no local of a node
#      type and a test that names it (ui: O6, no verdict of the text). Tree2b-um.json and Tree2b-un.json: a space and U+007F in a
#      root's name, which V-CLS-1 refuses before the guard sees them. No pin: the checks are the text's verdicts.
#   8. probes/Trees2b.kt through the install's kotlinc into its own directory (so parts 5 and 6's pins stay): Kotlin sealed classes
#      with backticked names, a nested one (`Outer$In-ner`, which the metadata spells `Outer.In-ner`) and a control, extracted with
#      --closure and judged (the verdicts the text gives these unmarked records: no lifter marks a record before M6-T4c, so only the
#      lines that hold either way are checked); then the production reader against the text's reading on its nine class files
#      (expected/reader2.txt, with part 6's tools; skipped with part 6).
# Needs java and javac (the pinned JDK), python3, bin/achates and the CLI's install. One JVM at a time, -XX:ActiveProcessorCount=1; the
# JVMs of parts 3 to 8 run with LC_ALL=C.UTF-8 (names outside ASCII, in arguments and class-file names). About 35 CPU s.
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
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0; oks=0; skips=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; oks=$((oks + 1)); }
skip() { echo "skip $1"; skips=$((skips + 1)); }
has() { grep -qxF -- "$2" "$3" && ok "$1" || fail "$1: no line '$2'"; }
pin() { # pin <name>: compare $tmp/<name> with expected/<name>, or rewrite it
  if [ "$update" = 1 ]; then cp "$tmp/$1" "$here/expected/$1"; echo "wrote $here/expected/$1 ($(wc -l < "$tmp/$1") lines)"; return; fi
  if diff "$here/expected/$1" "$tmp/$1" > "$tmp/$1.diff"; then ok "the output equals expected/$1 ($(wc -l < "$here/expected/$1") lines)"
  else head -40 "$tmp/$1.diff"; fail "the output differs from expected/$1 (above: < pin, > now)"; fi
}

for t in java javac python3 sha1sum; do command -v "$t" > /dev/null || { echo "M6-T1b review: FAIL $t is not on PATH" >&2; exit 1; }; done
"$root/bin/achates" --version > /dev/null 2>&1 || { echo "M6-T1b review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; nothing below may start Gradle beside the gate
export ACHATES_CACHE="$tmp/cache"   # no probe touches the shared store
export JAVA_OPTS="-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData${JAVA_OPTS:+ $JAVA_OPTS}"
lib="$root/frontend/cli/build/install/achates/lib"
ls "$lib"/fixture-*.jar > /dev/null 2>&1 || { echo "M6-T1b review: FAIL no fixture jar in $lib" >&2; exit 1; }
cp="$lib/*"
jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
u8() { LC_ALL=C.UTF-8 "$@"; }

javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -cp "$cp" -d "$tmp/tools" "$here/tools/Asm1b.java" > "$tmp/javac.txt" 2>&1 \
  || { echo "M6-T1b review: FAIL the tool does not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }

out="$tmp/probes.txt"
{
  echo "== probes/HyphenName.asm assembled (tools/Asm1b.java), lifted (achates extract) and judged (achates check)"
  # C2-T1t: the assembler's own exit, from the pipe's first place (with no pipefail `| sort || echo "EXIT $?"` read sort's status, so a
  # failed assembly whose lines were the pin's left no EXIT line); an EXIT line is not in the pin, so it fails the comparison below
  java "${jvm[@]}" -Xmx64m -cp "$tmp/tools:$cp" Asm1b "$here/probes/HyphenName.asm" "$tmp/cls" 2>&1 | sort; st=("${PIPESTATUS[@]}")
  [ "${st[0]}" = 0 ] && [ "${st[1]}" = 0 ] || echo "EXIT ${st[0]} (sort ${st[1]})"
  if "$root/bin/achates" extract --compiler=assembler --classpath="$tmp/cls" --entry='spec.HyphenName#useHy(Lspec/module-info;)I' \
      --entry='spec.HyphenName#useCap(LModule-info;)I' --entry='spec.HyphenName#useHolder(Lspec/Holder;)I' \
      --entry='spec.HyphenName#usePlain(Lspec/Plain;)I' --out="$tmp/doc.json" > "$tmp/extract.txt" 2>&1; then
    echo "extract: ok"
  else echo "extract: exits with an error:"; cat "$tmp/extract.txt"; fi
  if "$root/bin/achates" check --out="$tmp/man.json" "$tmp/doc.json" > "$tmp/check.txt" 2>&1; then echo "check: ok"
  else echo "check: exits with an error:"; cat "$tmp/check.txt"; fi
  python3 - "$tmp/doc.json" "$tmp/man.json" <<'PY'
import json, os, sys
if not os.path.exists(sys.argv[1]): sys.exit(0)
doc = json.load(open(sys.argv[1], encoding="utf-8"))
for c in doc.get("classes", []):
    print("class record %s kind %s super %s fields %s" % (c["name"], c["kind"], c["super"], ",".join(f["name"] + ":" + f["type"] for f in c.get("fields", []))))
for m in doc["methods"]:
    print("record %s %s" % (m["id"], "lifted" if "body" in m else "refused " + "; ".join(
        r["code"] + (":" + r["detail"] if "detail" in r else "") + (" at " + str(r["at"]) if "at" in r else "") + (" line " + str(r["line"]) if "line" in r else "") for r in m.get("refused", []))))
if not os.path.exists(sys.argv[2]): sys.exit(0)
man = json.load(open(sys.argv[2], encoding="utf-8"))
for m in man["methods"]:
    if m["status"] == "REJECTED":
        print("manifest %s REJECTED %s" % (m["id"], "; ".join(
            r["code"] + (":" + r["detail"] if "detail" in r else "") + (" at " + str(r["at"]) if "at" in r else "") + (" line " + str(r["line"]) if "line" in r else "") for r in m["reasons"])))
    else:
        print("manifest %s ACCEPTED reads %s writes %s returns %s assumes %s" % (m["id"], ",".join(m["reads"]), ",".join(m["writes"]), json.dumps(m["returns"], separators=(",", ":")), ",".join(m["assumes"])))
PY
} > "$out" 2>&1

if [ "$update" = 1 ]; then
  cp "$out" "$here/expected/probes.txt"; echo "wrote $here/expected/probes.txt ($(wc -l < "$out") lines)"
fi
cat "$out"
echo "== checks"
has "1. the four classes are assembled" "class spec/module-info" "$out"
has "1. extract lifts the four methods (a hyphen fits 2.2; 2.6's module descriptor is one by its flag)" "extract: ok" "$out"
for c in Module-info spec.Holder spec.Plain spec.module-info; do
  grep -q "^class record $c kind class super java.lang.Object " "$out" && ok "1. $c is an analysed class of kind class with Object as super (a leaf class: only its name decides)" \
    || fail "1. no class record of $c with kind class and super java.lang.Object (above)"
done
has "1. check writes the manifest" "check: ok" "$out"
has "2. useHy (M5-F4's repro) is REJECTED with UNSUPPORTED_TYPE and the descriptor of the class, no line" \
  "manifest spec.HyphenName#useHy(Lspec/module-info;)I REJECTED UNSUPPORTED_TYPE:Lspec/module-info;" "$out"
has "2. useCap (the catalog's Module-info) is REJECTED with UNSUPPORTED_TYPE and the descriptor of the class, no line" \
  "manifest spec.HyphenName#useCap(LModule-info;)I REJECTED UNSUPPORTED_TYPE:LModule-info;" "$out"
has "2. useHolder is REJECTED through the containing class: one UNSUPPORTED_TYPE per open class it names, in section 7's order, no line" \
  "manifest spec.HyphenName#useHolder(Lspec/Holder;)I REJECTED UNSUPPORTED_TYPE:Lspec/Holder;; UNSUPPORTED_TYPE:Lspec/module-info;" "$out"
has "2. the control usePlain (a name the format spells, the same shape) is ACCEPTED and reads p0" \
  "manifest spec.HyphenName#usePlain(Lspec/Plain;)I ACCEPTED reads p0 writes  returns {\"kind\":\"value\",\"updated\":[]} assumes nonnull(p0),unshared(p0),clinit_ok,closed_world,no_stack_overflow,no_oom" "$out"
if grep -q "^manifest .* REJECTED .*\( at \| line \)" "$out"; then fail "2. a reason of an open class has an at or a line (ownership 7: none)"; else ok "2. no reason of the rejected entries has an at or a line"; fi
if diff "$here/expected/probes.txt" "$out" > "$tmp/probes.diff"; then ok "the output equals expected/probes.txt ($(wc -l < "$here/expected/probes.txt") lines)"
else head -40 "$tmp/probes.diff"; fail "the output differs from expected/probes.txt (above: < pin, > now)"; fi

# ---- Round 1 -----------------------------------------------------------------------------------------------------------------------
show() { u8 python3 "$here/tools/show1b.py" "$@"; }
NEL=$(printf '\302\205'); NEL6=$(printf '\302\206'); ACUTE=$(printf '\303\251'); UNI=$(printf '\303\234n\303\257')

# 3. Closed-tree nodes (no pin: the checks are the text's verdicts).
trees="$tmp/trees.txt"
{
  echo "== 3. probes/Tree1b.json judged by achates check (one package per tree)"
  if u8 "$root/bin/achates" check --out="$tmp/tree-man.json" "$here/probes/Tree1b.json" > "$tmp/tree-check.txt" 2>&1; then echo "check: ok"
  else echo "check: exits with an error:"; cat "$tmp/tree-check.txt"; fi
  [ -f "$tmp/tree-man.json" ] && show --manifest "$tmp/tree-man.json"
} > "$trees" 2>&1
cat "$trees"
echo "== checks"
has "3. check writes the closed-tree manifest (the document is valid: 10f's V1 to V6 hold of each tree)" "check: ok" "$trees"
grep -q '^manifest tc\.Use#tag(Ltc/A;Ltc/B;)I ACCEPTED ' "$trees" && ok "3. tc, ir-spec 11's m6-tree as written, is ACCEPTED (the control: its node r.S is a type)" \
  || fail "3. tc (ir-spec 11's m6-tree as written) is not ACCEPTED"
has "3. th (F1): a root node named S-hape is an open class (ownership 3: the name rule is for every class; 3.1 adds a condition for a node, not an exemption), so the method that holds it in a local is REJECTED with its UNSUPPORTED_TYPE alone, no line" \
  "manifest th.Use#tag(Lth/A;Lth/B;)I REJECTED UNSUPPORTED_TYPE:Lth/S-hape;" "$trees"
has "3. tn (F1): a root node named S<U+0085> is open by its name, and the descriptor in its reason is written with U+FFFD (ownership 7)" \
  "manifest tn.Use#tag(Ltn/A;Ltn/B;)I REJECTED UNSUPPORTED_TYPE:Ltn/S<U+FFFD>;" "$trees"
grep '^manifest tm\.Use#tag(Ltm/A;Ltm/B;)I REJECTED ' "$trees" | grep -q 'UNSUPPORTED_TYPE:Ltm/M-id;\(;\|$\)' \
  && ok "3. tm (F1): an intermediate node named M-id is open by its name: the method with a local of its type is REJECTED with its UNSUPPORTED_TYPE, no line" \
  || fail "3. tm (F1): the method with a local of the intermediate node tm.M-id is not REJECTED with UNSUPPORTED_TYPE:Ltm/M-id; (ownership 3)"
has "3. tv: a variant named A-v is open by its name (the variant rule is section 3's final-class rules), and so is its tree's node (3.1): two reasons, no line" \
  "manifest tv.Use#tag(Ltv/A-v;Ltv/B;)I REJECTED UNSUPPORTED_TYPE:Ltv/A-v;; UNSUPPORTED_TYPE:Ltv/S;" "$trees"

# 7. Round 2: the node rule's guard attacked by construction (no pin: the checks are the text's verdicts).
t2="$tmp/trees2.txt"
{
  echo "== 7. probes/Tree2b.json judged by achates check (one package per case)"
  if u8 "$root/bin/achates" check --out="$tmp/tree2-man.json" "$here/probes/Tree2b.json" > "$tmp/tree2-check.txt" 2>&1; then echo "check: ok"
  else echo "check: exits with an error:"; cat "$tmp/tree2-check.txt"; fi
  [ -f "$tmp/tree2-man.json" ] && show --manifest "$tmp/tree2-man.json"
  for p in um un; do
    echo "== 7. probes/Tree2b-$p.json judged by achates check"
    if u8 "$root/bin/achates" check --out="$tmp/tree2-$p.json" "$here/probes/Tree2b-$p.json" > "$tmp/tree2-$p.txt" 2>&1; then echo "check $p: ok (exit 0)"
    else echo "check $p: exit $?"; fi
    cat "$tmp/tree2-$p.txt"
  done
} > "$t2" 2>&1
cat "$t2"
echo "== checks"
has "7. check writes the manifest (the document is valid: 10f's V1 to V6 and 2.2's names hold of each tree)" "check: ok" "$t2"
grep -q '^manifest ua\.Use#tag(Lua/Outer$A;Lua/Outer$B;)I ACCEPTED ' "$t2" && ok "7. ua: nested names inside the grammar (a \$ in every name of the tree) are judged as before: ACCEPTED" \
  || fail "7. ua (every name of the tree nested with a \$, inside the grammar) is not ACCEPTED"
has "7. ub: a nested root name with a hyphen after the \$ is outside the grammar (the guard reads the whole binary name): REJECTED with its UNSUPPORTED_TYPE, no line" \
  "manifest ub.Use#tag(Lub/Outer\$A;Lub/Outer\$B;)I REJECTED UNSUPPORTED_TYPE:Lub/Outer\$S-hape;" "$t2"
has "7. uc: a root named with U+0080 (a C1 control 2.2 allows in a name) is open by its name; the detail writes it U+FFFD (V-RSN-1's range starts at U+007F)" \
  "manifest uc.Use#tag(Luc/A;Luc/B;)I REJECTED UNSUPPORTED_TYPE:Luc/S<U+FFFD>;" "$t2"
has "7. ud: a root named with U+009F (the last C1 control) is open by its name; the detail writes it U+FFFD" \
  "manifest ud.Use#tag(Lud/A;Lud/B;)I REJECTED UNSUPPORTED_TYPE:Lud/S<U+FFFD>;" "$t2"
has "7. ue: a root named with U+00A0 (outside the grammar, not a control) is open by its name; the detail keeps the character" \
  "manifest ue.Use#tag(Lue/A;Lue/B;)I REJECTED UNSUPPORTED_TYPE:Lue/S<U+00A0>;" "$t2"
has "7. uf: a root named with a supplementary character (a surrogate pair in the JSON) is open by its name; the detail keeps it (a pair is no unpaired surrogate)" \
  "manifest uf.Use#tag(Luf/A;Luf/B;)I REJECTED UNSUPPORTED_TYPE:Luf/S<U+1F600>;" "$t2"
has "7. uo: a root named with a non-ASCII letter is open by its name (the grammar is ASCII, not Unicode letters)" \
  "manifest uo.Use#tag(Luo/A;Luo/B;)I REJECTED UNSUPPORTED_TYPE:Luo/S<U+00E9>;" "$t2"
grep -q '^manifest ug\.Use#tag(Lug/A;Lug/B;)I ACCEPTED ' "$t2" && ok "7. ug: an intermediate node named with one more dot segment (ug.M.id, inside the grammar), held in a local: ACCEPTED" \
  || fail "7. ug (the intermediate node ug.M.id, inside the grammar, in a local) is not ACCEPTED"
grep -q '^manifest uh\.Use#tag(Luh/A;Luh/B;)I ACCEPTED ' "$t2" && ok "7. uh: a root named like an anonymous class (S\$1, inside the grammar): ACCEPTED" \
  || fail "7. uh (the root uh.S\$1, inside the grammar) is not ACCEPTED"
grep -q '^manifest uk\.Use#tag(Luk/A;Luk/B;)I ACCEPTED ' "$t2" && ok "7. uk: the intermediate node named M-id is open, but the method holds only the root's type, which stays a type (3.1's conditions for a node speak of fields and variants, not of another node's name): ACCEPTED" \
  || fail "7. uk (the root's type held, the intermediate node M-id named outside the grammar) is not ACCEPTED: the repair opens more than the badly named node"
grep -q '^manifest ui\.Use#tag(Lui/A;Lui/B;)I ' "$t2" && ok "7. ui (O6, no verdict of the text: the root S-hape is named by a test alone, at no judged place): $(grep -o '^manifest ui\.Use#tag(Lui/A;Lui/B;)I [A-Z]*' "$t2" | cut -d' ' -f3)" \
  || fail "7. ui has no manifest entry"
has "7. um: a space in a root's name is no class name of 2.2: V-CLS-1 refuses the document before the guard sees it (exit 1)" "check um: exit 1" "$t2"
grep -q 'V-CLS-1 .*"um.S hape" is not a class name' "$t2" && ok "7. um: the violation names V-CLS-1 and the class" || fail "7. um: no V-CLS-1 line naming um.S hape"
has "7. un: U+007F in a root's name is no class name of 2.2: V-CLS-1 refuses the document (exit 1)" "check un: exit 1" "$t2"
grep -q 'V-CLS-1 - /classes/3/name: "un.S.*" is not a class name' "$t2" && ok "7. un: the violation names V-CLS-1 and the root's record" || fail "7. un: no V-CLS-1 line naming the root's record"
has "7. no detail of the round-2 manifest holds a control character or an unpaired surrogate, and no UNSUPPORTED_TYPE has an at or a line" \
  "manifest details with a control character or an unpaired surrogate: 0; UNSUPPORTED_TYPE reasons with an at or a line: 0" "$t2"

# 4 and 5. The details and the names through the CLI.
r1="$tmp/round1.txt"
{
  echo "== 4. probes/Detail1b.asm, Names1b.asm, Holder1b.asm assembled (tools/Asm1b.java), lifted with their callees as entries, judged"
  u8 java "${jvm[@]}" -Xmx64m -cp "$tmp/tools:$cp" Asm1b "$here/probes/Detail1b.asm" "$here/probes/Names1b.asm" "$here/probes/Holder1b.asm" "$tmp/cls1" 2>&1 || echo "EXIT $?"
  if u8 "$root/bin/achates" extract --compiler=assembler --classpath="$tmp/cls1" \
      --entry='spec.D#two([I)V' --entry='spec.D#mixed([I)V' --entry='spec.D#order([I)V' --entry="spec.D#g$NEL([I)V" --entry="spec.D#g$NEL6([I)V" \
      --entry="spec.D#g$ACUTE([I)V" --entry='spec.D#gx([I)V' --entry='spec.D#h([I[I)V' \
      --entry="spec.U#useNel(Lspec/C$NEL;)I" --entry="spec.U#useBoth(Lspec/C$NEL;Lspec/C$NEL6;)I" \
      --entry='spec.N#use8C(Lspec/8C;)I' --entry='spec.N#usePkg(Lmy-pkg/C;)I' --entry="spec.N#useAcute(Lspec/C$ACUTE;)I" \
      --entry='spec.N#useLeafy(Lspec/Leaf-y;)I' --entry='spec.N#useDollar(Lspec/$;)I' --entry='spec.N#useUnder(Lspec/_;)I' \
      --entry='spec.N#useNested(Lspec/C$1;)I' \
      --entry='hold.M#useDirect(Lhold/Holder;)I' --entry='hold.M#useCall(Lhold/Holder;)I' --entry='hold.Holder#get()I' \
      --out="$tmp/doc1.json" > "$tmp/extract1.txt" 2>&1; then echo "extract: ok"
  else echo "extract: exits with an error:"; cat "$tmp/extract1.txt"; fi
  if u8 "$root/bin/achates" check --out="$tmp/man1.json" "$tmp/doc1.json" > "$tmp/check1.txt" 2>&1; then echo "check: ok"
  else echo "check: exits with an error:"; cat "$tmp/check1.txt"; fi
  [ -f "$tmp/doc1.json" ] && show --doc "$tmp/doc1.json"
  [ -f "$tmp/man1.json" ] && show --manifest "$tmp/man1.json"
} > "$r1" 2>&1

# kotlinc once, for parts 5 and 6: review/M6-T1a's probes (as that set compiles them, with the fixture flags) and this set's two files.
m1a="$root/tests/fixtures/review/M6-T1a/probes"
one() { ls "$lib"/$1-[0-9]*.jar 2> /dev/null | head -1; }
STDLIB="$(one kotlin-stdlib)"
KCP="$(one kotlin-compiler-embeddable):$STDLIB:$(one kotlin-script-runtime):$(one kotlin-reflect):$(one kotlinx-coroutines-core-jvm):$(one annotations):$(one kotlin-daemon-embeddable):$(one kotlin-build-tools-api)"
[ -n "$STDLIB" ] && [ -n "$(one kotlin-compiler-embeddable)" ] || { echo "M6-T1b review: FAIL the install's lib lacks kotlinc or kotlin-stdlib" >&2; exit 1; }
u8 java "${jvm[@]}" -cp "$KCP" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture -cp "$STDLIB" \
  -d "$tmp/kout" "$m1a/Probe1.kt" "$m1a/Ctx.kt" "$m1a/Clash.kt" "$m1a/Probe2.kt" "$m1a/Kn12.kt" "$m1a/Mf1.kt" "$m1a/Mf2.kt" "$m1a/Groups.kt" \
  "$m1a/Kn2r3.kt" "$here/probes/Kn1b.kt" "$here/probes/Names1b.kt" > "$tmp/kotlinc.txt" 2>&1
kc=$?
mkdir -p "$tmp/knames" && cp -r "$tmp/kout/review1bn" "$tmp/knames/" 2> /dev/null
{
  echo "== 5. probes/Names1b.kt compiled by the install's kotlinc (with review/M6-T1a's probes and probes/Kn1b.kt), extracted with --closure, judged"
  [ "$kc" = 0 ] && echo "kotlinc: ok" || { echo "kotlinc: exits with an error:"; cat "$tmp/kotlinc.txt"; }
  if u8 "$root/bin/achates" extract --compiler kotlinc --classpath="$tmp/knames" --closure \
      --entry='review1bn.Names1bKt#useHam(Lreview1bn/Ham-let;)I' --entry="review1bn.Names1bKt#useUni(Lreview1bn/$UNI;)I" \
      --entry='review1bn.Names1bKt#useNine(Lreview1bn/9Lives;)I' --entry='review1bn.Names1bKt#usePlain(Lreview1bn/KtPlain;)I' \
      --entry='review1bn.Names1bKt#useUnder(Lreview1bn/Kt_Under;)I' --entry='review1bn.Names1bKt#useBox(Lreview1bn/Box;)I' \
      --out="$tmp/doc2.json" > "$tmp/extract2.txt" 2>&1; then echo "extract: ok"
  else echo "extract: exits with an error:"; cat "$tmp/extract2.txt"; fi
  if u8 "$root/bin/achates" check --out="$tmp/man2.json" "$tmp/doc2.json" > "$tmp/check2.txt" 2>&1; then echo "check: ok"
  else echo "check: exits with an error:"; cat "$tmp/check2.txt"; fi
  [ -f "$tmp/doc2.json" ] && show --doc "$tmp/doc2.json"
  [ -f "$tmp/man2.json" ] && show --manifest "$tmp/man2.json"
} >> "$r1" 2>&1
cat "$r1"
echo "== checks"
[ "$(grep -cxF 'extract: ok' "$r1")" = 2 ] && [ "$(grep -cxF 'check: ok' "$r1")" = 2 ] && grep -qxF 'kotlinc: ok' "$r1" \
  && ok "4, 5. the assembler and kotlinc compile the probes; extract and check write both documents and both manifests" || fail "4, 5. a compile, an extract or a check failed (above)"
has "4. two callees whose ids differ only in U+0085 and U+0086, called by one method without a line: one UNKNOWN_EXTERNAL, its detail written with U+FFFD (ir-spec 7: two details that differ only in the characters replaced are one reason; ownership 7)" \
  "manifest spec.D#two([I)V REJECTED UNKNOWN_EXTERNAL:spec.D#g<U+FFFD>([I)V" "$r1"
has "4. a callee with U+0085 and one without: two reasons, by the UTF-8 bytes of the replaced details (x before U+FFFD)" \
  "manifest spec.D#mixed([I)V REJECTED UNKNOWN_EXTERNAL:spec.D#gx([I)V; UNKNOWN_EXTERNAL:spec.D#g<U+FFFD>([I)V" "$r1"
has "4. the order is the replaced bytes' (ownership 7): g<U+00E9> (C3 A9) before g<U+FFFD> (EF BF BD), where the raw g<U+0085> (C2 85) would come first" \
  "manifest spec.D#order([I)V REJECTED UNKNOWN_EXTERNAL:spec.D#g<U+00E9>([I)V; UNKNOWN_EXTERNAL:spec.D#g<U+FFFD>([I)V" "$r1"
has "4. the callees keep their ids in the manifest: no method id changes (ownership 7)" "manifest spec.D#g<U+0085>([I)V REJECTED ALIAS_ARGS" "$r1"
has "4. ... and the other's" "manifest spec.D#g<U+0086>([I)V REJECTED ALIAS_ARGS" "$r1"
has "4. a class named with U+0085 is open by its name; the descriptor in the reason is written with U+FFFD, no line" \
  "manifest spec.U#useNel(Lspec/C<U+0085>;)I REJECTED UNSUPPORTED_TYPE:Lspec/C<U+FFFD>;" "$r1"
has "4. two open classes whose names differ only in U+0085 and U+0086: one reason (the replaced details are one)" \
  "manifest spec.U#useBoth(Lspec/C<U+0085>;Lspec/C<U+0086>;)I REJECTED UNSUPPORTED_TYPE:Lspec/C<U+FFFD>;" "$r1"
for n in "use8C(Lspec/8C;)I UNSUPPORTED_TYPE:Lspec/8C;" "usePkg(Lmy-pkg/C;)I UNSUPPORTED_TYPE:Lmy-pkg/C;" \
    "useAcute(Lspec/C<U+00E9>;)I UNSUPPORTED_TYPE:Lspec/C<U+00E9>;" "useLeafy(Lspec/Leaf-y;)I UNSUPPORTED_TYPE:Lspec/Leaf-y;"; do
  has "4. a name outside the grammar (value-format 7: a leading digit, a hyphen, a non-ASCII letter; a leaf class extended by another): spec.N#${n%% *} REJECTED with its UNSUPPORTED_TYPE alone, no line" \
    "manifest spec.N#${n%% *} REJECTED ${n#* }" "$r1"
done
for n in 'useDollar(Lspec/$;)I' 'useUnder(Lspec/_;)I' 'useNested(Lspec/C$1;)I'; do
  grep -qF "manifest spec.N#$n ACCEPTED " "$r1" && ok "4. a name inside the grammar (a segment of \$ alone, _ alone, C\$1) is judged as before: spec.N#$n ACCEPTED" \
    || fail "4. spec.N#$n is not ACCEPTED: its class's name is inside value-format 7's grammar"
done
has "4. O2: a method that reads the open class's value only through a callee names the containing class alone (ownership 3)" \
  "manifest hold.M#useCall(Lhold/Holder;)I REJECTED UNSUPPORTED_TYPE:Lhold/Holder;" "$r1"
has "4. O2: the method that reads the field itself names both: one reason each, in section 7's order" \
  "manifest hold.M#useDirect(Lhold/Holder;)I REJECTED UNSUPPORTED_TYPE:Lhold/Holder;; UNSUPPORTED_TYPE:Lhold/module-info;" "$r1"
for n in "useHam(Lreview1bn/Ham-let;)I UNSUPPORTED_TYPE:Lreview1bn/Ham-let;" "useUni(Lreview1bn/<U+00DC>n<U+00EF>;)I UNSUPPORTED_TYPE:Lreview1bn/<U+00DC>n<U+00EF>;" \
    "useNine(Lreview1bn/9Lives;)I UNSUPPORTED_TYPE:Lreview1bn/9Lives;" "useBox(Lreview1bn/Box;)I UNSUPPORTED_TYPE:Lreview1bn/Box;; UNSUPPORTED_TYPE:Lreview1bn/Ham-let;"; do
  has "5. kotlinc: review1bn.Names1bKt#${n%% *} REJECTED with the UNSUPPORTED_TYPE of each open class it names (a backticked or non-ASCII name; a class with a field of one), no line" \
    "manifest review1bn.Names1bKt#${n%% *} REJECTED ${n#* }" "$r1"
done
for n in 'usePlain(Lreview1bn/KtPlain;)I' 'useUnder(Lreview1bn/Kt_Under;)I'; do
  grep -qF "manifest review1bn.Names1bKt#$n ACCEPTED " "$r1" && ok "5. kotlinc: a Kotlin class whose name the format spells is judged as before: $n ACCEPTED" \
    || fail "5. kotlinc: review1bn.Names1bKt#$n is not ACCEPTED"
done
[ "$(grep -c '^manifest details with a control character or an unpaired surrogate: 0; UNSUPPORTED_TYPE reasons with an at or a line: 0$' "$r1")" = 2 ] \
  && ok "4, 5. no detail in either manifest holds a control character or an unpaired surrogate, and no UNSUPPORTED_TYPE has an at or a line" \
  || fail "4, 5. a manifest detail holds a control character or an unpaired surrogate, or an UNSUPPORTED_TYPE has an at or a line (above)"
pin round1.txt

# 8. Round 2: Kotlin sealed classes named outside the grammar, through the install's kotlinc into their own directory.
u8 java "${jvm[@]}" -cp "$KCP" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture -cp "$STDLIB" \
  -d "$tmp/kout2" "$here/probes/Trees2b.kt" > "$tmp/kotlinc2.txt" 2>&1
kc2=$?
r2="$tmp/round2.txt"
{
  echo "== 8. probes/Trees2b.kt compiled by the install's kotlinc, extracted with --closure, judged"
  [ "$kc2" = 0 ] && echo "kotlinc: ok" || { echo "kotlinc: exits with an error:"; cat "$tmp/kotlinc2.txt"; }
  if u8 "$root/bin/achates" extract --compiler kotlinc --classpath="$tmp/kout2" --closure \
      --entry='review2bt.Trees2bKt#useShape(Lreview2bt/Sh-ape;)I' --entry='review2bt.Trees2bKt#useCirc(Lreview2bt/Sh-ape$Circ;)I' \
      --entry='review2bt.Trees2bKt#useInner(Lreview2bt/Outer$In-ner$A;)I' --entry='review2bt.Trees2bKt#useGood(Lreview2bt/Good;)I' \
      --entry='review2bt.Trees2bKt#useG1(Lreview2bt/Good$G1;)I' --out="$tmp/doc3.json" > "$tmp/extract3.txt" 2>&1; then echo "extract: ok"
  else echo "extract: exits with an error:"; cat "$tmp/extract3.txt"; fi
  if u8 "$root/bin/achates" check --out="$tmp/man3.json" "$tmp/doc3.json" > "$tmp/check3.txt" 2>&1; then echo "check: ok"
  else echo "check: exits with an error:"; cat "$tmp/check3.txt"; fi
  [ -f "$tmp/doc3.json" ] && show --doc "$tmp/doc3.json"
  [ -f "$tmp/man3.json" ] && show --manifest "$tmp/man3.json"
} > "$r2" 2>&1
cat "$r2"
echo "== checks"
grep -qxF 'kotlinc: ok' "$r2" && grep -qxF 'extract: ok' "$r2" && grep -qxF 'check: ok' "$r2" \
  && ok "8. kotlinc compiles the sealed classes; extract and check write the document and the manifest" || fail "8. kotlinc, extract or check failed (above)"
has "8. the class file's name of the nested sealed class is the record's (a \$, where the metadata writes a dot): its record is an unmarked abstract class" \
  "class record review2bt.Outer\$In-ner kind abstract super java.lang.Object fields " "$r2"
has "8. useShape: a Kotlin sealed class named outside the grammar at a parameter is REJECTED with its UNSUPPORTED_TYPE, no line (open by its name; and an unmarked abstract record, or a node at a boundary, is open either way)" \
  "manifest review2bt.Trees2bKt#useShape(Lreview2bt/Sh-ape;)I REJECTED UNSUPPORTED_TYPE:Lreview2bt/Sh-ape;" "$r2"
# M6-T4e's reviewer step before round 1: a node at a parameter was KS7's UNSUPPORTED_TYPE after M6-T4c; since M6-T4e's text it is a type
# ("A supported node is a type at every ordinary class boundary", docs/ownership.md 3.1; Good's tree, G1 with one final Int, is a type),
# and the activation names the node: the words of a reference parameter and closed_world (promise assumptions.md section 4)
has "8. useGood: a Kotlin sealed class named inside the grammar at a parameter is ACCEPTED, closed_world listed (a node at a boundary since M6-T4e; KS7's refusal until then)" \
  "manifest review2bt.Trees2bKt#useGood(Lreview2bt/Good;)I ACCEPTED assumes nonnull(g),unshared(g),clinit_ok,closed_world,no_stack_overflow,no_oom" "$r2"
has "8. no detail of the Kotlin manifest holds a control character or an unpaired surrogate, and no UNSUPPORTED_TYPE has an at or a line" \
  "manifest details with a control character or an unpaired surrogate: 0; UNSUPPORTED_TYPE reasons with an at or a line: 0" "$r2"

# 6. The reader.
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
if [ -z "$meta" ] || [ "$kc" != 0 ]; then
  skip "6. the reader: no kotlin-metadata-jvm-$mver.jar in the install's lib, a Gradle cache or ACHATES_KOTLIN_METADATA_JAR (or kotlinc failed): expected/reader.txt and expected/forged.txt are not compared"
else
  rcp="$(one ir):$(one asm):$(one asm-tree):$meta:$STDLIB"
  if javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -cp "$rcp" -d "$tmp/rtools" \
      "$root"/frontend/kotlin/src/main/java/achates/kotlin/*.java "$root/tests/fixtures/review/M6-T1a/tools/Facts.java" "$here/tools/Reader1b.java" > "$tmp/rjavac.txt" 2>&1; then
    ok "6. frontend/kotlin's main sources compile with review/M6-T1a's tools/Facts.java and tools/Reader1b.java against the pinned library ($mver)"
    u8 java "${jvm[@]}" -Xmx256m -cp "$tmp/rtools:$rcp" Reader1b "$tmp/reader.txt" "$tmp/forged.txt" "$tmp/kout" \
      "$tmp/kout/review/Probe1Kt.class" "$tmp/kout/review2/Props.class" "$tmp/kout/review2/MF__Mf1Kt.class" > "$tmp/reader-run.txt" 2>&1
    rc=$?; cat "$tmp/reader-run.txt"
    [ "$rc" = 0 ] && ok "6. Reader1b reads every class file" || fail "6. Reader1b exits with $rc (above)"
    grep DISAGREE "$tmp/reader.txt" "$tmp/forged.txt" | head -20
    grep -q '^== [0-9]* classes, [0-9]* members, [0-9]* with a fact in production; 0 disagree$' "$tmp/reader.txt" \
      && ok "6. KN1 to KN3: the production reader gives every member of every class file the text's facts and flags ($(tail -1 "$tmp/reader.txt" | cut -d' ' -f2-))" \
      || fail "6. the production reader and the text disagree on a member (the DISAGREE lines above; expected/reader.txt)"
    grep -qxF '== forged: 0 disagree' "$tmp/forged.txt" \
      && ok "6. KN1's class conditions: kinds 3 and 4, versions outside 1.1.0 to 2.5.0, strict-read refusals, two or an invisible kotlin.Metadata and a compiler other than kotlinc give no facts, as the text says" \
      || fail "6. a forged annotation gives the production reader other facts than the text (the DISAGREE lines above; expected/forged.txt)"
    block() { awk -v h="### $1" '$0 == h { p = 1; next } /^###/ { p = 0 } p' "$tmp/reader.txt"; }
    block review1b/Late | grep -qxF '  agree flags []  field arr:[I' && block review1b/Sh | grep -qxF '  agree flags [p0:nullable]  method <init>([I)V' \
      && block review1b/Uw | grep -qxF '  agree flags [ret:nullable]  method getBn-7PGSa80()Lkotlin/UByte;' \
      && ok "6. readings to look at: a lateinit field gets no nullable flag (KN3: false leaves the bytecode's rule); the sealed class's constructor named by its signature has its fact; a boxed UByte? is nullable, never unsigned" \
      || fail "6. the Late, Sh or Uw line is not in expected/reader.txt's form"
    pin reader.txt
    pin forged.txt
    # 8. The reader on the round-2 class files (the same tools; no forged class file).
    if [ "$kc2" = 0 ]; then
      u8 java "${jvm[@]}" -Xmx256m -cp "$tmp/rtools:$rcp" Reader1b "$tmp/reader2.txt" "$tmp/forged2.txt" "$tmp/kout2" > "$tmp/reader2-run.txt" 2>&1
      rc2=$?; cat "$tmp/reader2-run.txt"
      [ "$rc2" = 0 ] && ok "8. Reader1b reads every round-2 class file" || fail "8. Reader1b exits with $rc2 on the round-2 class files (above)"
      grep DISAGREE "$tmp/reader2.txt" | head -20
      grep -q '^== [0-9]* classes, [0-9]* members, [0-9]* with a fact in production; 0 disagree$' "$tmp/reader2.txt" \
        && ok "8. KN1 to KN3 on sealed classes named outside the grammar, nested ones the metadata spells with a dot, and their constructors with the hidden marker: the production reader gives every member the text's facts ($(tail -1 "$tmp/reader2.txt" | cut -d' ' -f2-))" \
        || fail "8. the production reader and the text disagree on a member of the round-2 classes (the DISAGREE lines above; expected/reader2.txt)"
      pin reader2.txt
    else
      skip "8. the reader on the round-2 class files: kotlinc failed"
    fi
  else
    fail "6. frontend/kotlin's main sources or the tools do not compile:"; cat "$tmp/rjavac.txt"
  fi
fi

if [ "$fails" = 0 ]; then echo "M6-T1b review: ok ($oks checks, $skips skipped)"; else echo "M6-T1b review: FAILED ($fails FAIL, $oks ok, $skips skipped)"; exit 1; fi

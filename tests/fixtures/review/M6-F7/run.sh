#!/usr/bin/env bash
# Reviewer fixtures for M6-F7 (the test writer's three AllStatic assembler fixtures, docs/ir-spec.md L12, L31 and L32, and the triage
# step's goldens under tests/fixtures/expected/{ir,manifest,lean,evidence}/assembler/java/spec/AllStatic*). Usage, from anywhere:
#   tests/fixtures/review/M6-F7/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs).
#
# The property (docs/reviews/M6-F7.md): a class that declares all eleven names and descriptors of Object's methods as static links
# (Link(T) of L12 resolves no member of T: "no declaration in T's hierarchy decides the outcome"), so the methods that L12, L31 and
# L32 read it for are lifted and accepted, and their goldens are what the texts give: the same as for the class without the eleven,
# and each golden (IR, manifest, Lean, evidence result) agrees with the header and the others (docs/fixture-format.md 3.1, 10, 12.1;
# docs/ownership.md 8; docs/naming.md). A golden is checked against the text and the class file, not against the tool.
# Checked here:
#   1. tools/reading7.py: the goldens against expected/reading.txt (the reviewer's reading, from the texts) and the rules that tie them
#      together (ir_sha256, entries, the header's parts, 12.1, the five Lean modules it writes, Ir and Tv there since M12-T4); 21 plants in memory.
#   2. the twins (tools/listings7.py twins: the three listings without the eleven static methods, AllStaticLink's judged hashCode
#      kept) through `fixtures build` and `fixtures golden` in a scratch root that holds the committed goldens: all equal; and the plant
#      `hash8` (AllStaticLink's hashCode returns 8) differs, so the comparison sees a change.
#   3. tools/Link7.java on the JVM, independent of the tool: the class files (version 61.0, a leaf class, the eleven ACC_PUBLIC|
#      ACC_STATIC), Link(T) in L12's own form says linked for the five classes, a link through any of the eleven names would end with a
#      handle instead (the fixtures tell such a link apart), the methods' values at edge inputs, Object's own instance methods on the
#      objects; and the 39 near-miss classes of check 4 against expected/link-near.tsv (a final method of Object as an instance
#      method: not linked; the five others: linked).
#   4. the near misses (tools/listings7.py near) through the CLI in a scratch root (`fixtures build --root`, `extract --closure`,
#      `check`; one `extract` alone for each of the six stops): tools/near7.py against expected/near.txt, written from L12, L31, L32 and
#      7.1: UNSUPPORTED_INSN:new/getfield/putfield at the instruction and UNKNOWN_EXTERNAL at the constructor's call for a class that
#      does not link, the run stopped for an entry whose own class does not link, the fixtures' records for the others.
#   --deep adds 5. `achates evidence` on the twins, every result equal to the committed one, and 6. `fixtures golden --no-cache` and
#      `evidence` with an empty cache, the deep profile and seed 7 on the three fixtures, every result equal to the committed one.
# Needs java (the pinned JDK 21), python3 and bin/achates, and the class files of `achates fixtures build --out build/fixtures` (the
# gate's build; the script builds the three when they are missing). One JVM at a time, -XX:ActiveProcessorCount=1. No wall-clock limit.
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd -P)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
ok() { echo "ok   $1"; }
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java python3; do
  command -v "$t" > /dev/null || { echo "M6-F7 review: FAIL $t is not on PATH" >&2; exit 1; }
done
achates="$root/bin/achates"
[ -x "$achates" ] || { echo "M6-F7 review: FAIL $achates is missing" >&2; exit 1; }
"$achates" --version > /dev/null || { echo "M6-F7 review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; nothing below may start Gradle beside the gate
export JAVA_OPTS="-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData${JAVA_OPTS:+ $JAVA_OPTS}"
jvm=(java -XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)

stems=(AllStaticLink AllStaticNew AllStaticField)
judged=()
missing=()
for s in "${stems[@]}"; do
  f="tests/fixtures/java/spec/$s.asm"
  [ -f "$root/$f" ] || { fail "$f is gone (update the list of this set)"; continue; }
  judged+=("$f")
  [ -d "$root/build/fixtures/assembler/java/spec/$s" ] || missing+=("$root/$f")
done
if [ "${#missing[@]}" -gt 0 ]; then
  "$achates" fixtures build --out "$root/build/fixtures" "${missing[@]}" > "$tmp/build.txt" 2>&1 || { tail -5 "$tmp/build.txt"; fail "achates fixtures build of ${#missing[@]} fixture(s)"; }
fi

# mkroot <dir>: a scratch root that `fixtures build --root` and `fixtures golden --root` accept
mkroot() {
  mkdir -p "$1/tests/fixtures/java/spec" "$1/tests/fixtures/expected" "$1/lean"
  cp "$root/versions.toml" "$1/" && cp "$root/lean/lean-toolchain" "$1/lean/"
  printf '# STATUS\n\n**Milestone:** M6\n' > "$1/STATUS.md"
}
# goldens <dir>: the committed IR, manifest and Lean goldens of the three, copied into the scratch root
goldens() {
  local k
  for k in ir manifest lean; do
    mkdir -p "$1/tests/fixtures/expected/$k/assembler/java/spec"
    cp -r "$root/tests/fixtures/expected/$k/assembler/java/spec/"AllStatic{Link,New,Field}* "$1/tests/fixtures/expected/$k/assembler/java/spec/"
  done
}

echo "== 1. the goldens against the reading and its rules"
python3 "$here/tools/reading7.py" "$root" "$here/expected/reading.txt" --plant > "$tmp/reading.txt" 2>&1; rc=$?
grep '^FAIL \|Error' "$tmp/reading.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q '^ok   3 fixtures: the IR, manifest, evidence and Lean goldens equal the reading (25 lines and functions) and its rules$' "$tmp/reading.txt" \
   && grep -q '^ok   21 of 21 plants caught$' "$tmp/reading.txt"; then ok "the IR, manifest, evidence and Lean goldens of the three equal the reading and its rules; 21 plants caught"
else fail "the goldens against the reading (exit $rc)"; fi

echo "== 2. the twins without the eleven static methods give the committed goldens"
for v in twin hash8; do
  sr="$tmp/$v"
  mkroot "$sr"; goldens "$sr"
  plant=""; [ "$v" = hash8 ] && plant=hash8
  python3 "$here/tools/listings7.py" twins "$root/tests/fixtures/java/spec" "$sr/tests/fixtures/java/spec" $plant || { fail "listings7.py twins $plant"; continue; }
  if ! "$achates" fixtures build --root "$sr" --out "$sr/out" > "$tmp/$v.build.txt" 2>&1; then tail -3 "$tmp/$v.build.txt"; fail "the $v listings do not build"; continue; fi
  "$achates" fixtures golden --root "$sr" --built "$sr/out" --no-cache > "$tmp/$v.golden.txt" 2>&1; rc=$?
  if [ "$v" = twin ]; then
    if [ "$rc" = 0 ] && grep -q '^golden IR: 3 document(s), 3 equal, 0 missing (listed), 0 failure(s)' "$tmp/$v.golden.txt" \
       && grep -q '^golden manifests: 3 manifest(s), 3 equal, 0 missing (listed), 0 failure(s)' "$tmp/$v.golden.txt" \
       && grep -q '^golden Lean: 21 module(s) in 3 package(s), 21 equal, 0 package(s) missing (listed), 0 failure(s)' "$tmp/$v.golden.txt"; then
      ok "the twins' 3 IR documents, 3 manifests and 21 Lean modules (seven a package since M12-T4) are the committed goldens byte for byte"
    else tail -6 "$tmp/$v.golden.txt" | cut -c1-300; fail "the twins against the committed goldens (exit $rc)"; fi
  else
    if [ "$rc" = 1 ] && grep -q '^golden IR: 3 document(s), 2 equal, 0 missing (listed), 1 failure(s)' "$tmp/$v.golden.txt" \
       && grep -q '^DIFFERS from the golden: assembler/java/spec/AllStaticLink/Funs.lean: line 12: golden   .ok 7#32 / now   .ok 8#32$' "$tmp/$v.golden.txt"; then
      ok "plant hash8 caught: the twin whose hashCode returns 8 differs from the goldens (IR, manifest digest, Funs.lean)"
    else tail -6 "$tmp/$v.golden.txt" | cut -c1-300; fail "plant hash8 not caught (exit $rc)"; fi
  fi
done

echo "== the near misses of checks 3 and 4, built in a scratch root"
nr="$tmp/near"
mkroot "$nr"
python3 "$here/tools/listings7.py" near "$root/tests/fixtures/java/spec" "$nr/tests/fixtures/java/spec" || fail "listings7.py near"
nb="$nr/out/assembler/java/spec"
if ! "$achates" fixtures build --root "$nr" --out "$nr/out" > "$tmp/near.build.txt" 2>&1; then tail -3 "$tmp/near.build.txt"; fail "the near-miss listings do not build"; fi

echo "== 3. the JVM: the class files, Link(T) in L12's form, the methods, and the near misses' links"
"${jvm[@]}" "$here/tools/Link7.java" "$root/build/fixtures/assembler/java/spec" "$nb" "$here/expected/link-near.tsv" > "$tmp/link7.txt" 2>&1; rc=$?
grep '^FAIL \|^Exception in\|^error:' "$tmp/link7.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q '^ok   near misses: 39 read$' "$tmp/link7.txt" && grep -q '^Link7: 64 checks, 0 failed$' "$tmp/link7.txt"; then
  ok "the JVM: 64 checks (the three class files, five links linked, 33 links through an Object name end with a handle, the values, 39 near-miss links as pinned)"
else tail -3 "$tmp/link7.txt"; fail "tools/Link7.java (exit $rc)"; fi

echo "== 4. the near misses through the CLI"
nd="$tmp/neard"; mkdir -p "$nd"
names=(All getClass hashCode equals clone toString notify notifyAll wait0 waitJ waitJI finalize)
e=(); for n in "${names[@]}"; do e+=("--entry=spec.NearNew#make_$n(I)I"); done
runs_ok=1
"$achates" extract --closure --classpath "$nb/NearNew" --compiler assembler --out "$nd/new.ir.json" "${e[@]}" > "$nd/new.x" 2>&1 || runs_ok=0
e=(); for n in "${names[@]}"; do e+=("--entry=spec.NearField#read_$n(Lspec/NearFieldT_$n;)I" "--entry=spec.NearFieldT_$n#<init>(I)V"); done
"$achates" extract --closure --classpath "$nb/NearField" --compiler assembler --out "$nd/field.ir.json" "${e[@]}" > "$nd/field.x" 2>&1 || runs_ok=0
e=("--entry=spec.NearLink#inc(I)I" "--entry=spec.NearLink#hashCode()I"); for n in All hashCode equals clone toString finalize; do e+=("--entry=spec.NearLink_$n#inc(I)I"); done
"$achates" extract --closure --classpath "$nb/NearLink" --compiler assembler --out "$nd/link.ir.json" "${e[@]}" > "$nd/link.x" 2>&1 || runs_ok=0
for r in new field link; do
  [ -f "$nd/$r.ir.json" ] && "$achates" check --out "$nd/$r.man.json" "$nd/$r.ir.json" > "$nd/$r.c" 2>&1 || runs_ok=0
done
i=0
for n in getClass notify notifyAll wait0 waitJ waitJI; do
  i=$((i + 1))
  "$achates" extract --closure --classpath "$nb/NearLink" --compiler assembler --out "$nd/stop-$i.ir.json" "--entry=spec.NearLink_$n#inc(I)I" > "$nd/stop-$i.out" 2>&1
  echo "$?" > "$nd/stop-$i.exit"
done
if [ "$runs_ok" = 0 ]; then tail -3 "$nd"/*.x "$nd"/*.c 2> /dev/null | cut -c1-300; fail "achates extract or check on the near misses"
else
  python3 "$here/tools/near7.py" "$here/expected/near.txt" "$nd" > "$tmp/near7.txt" 2>&1; rc=$?
  grep '^FAIL ' "$tmp/near7.txt" | cut -c1-300
  if [ "$rc" = 0 ] && grep -q '^ok   the near misses as pinned: 56 records (32 accepted, 24 refused at the instruction) and 6 runs stopped$' "$tmp/near7.txt"; then
    ok "$(sed -n 's/^ok   //p' "$tmp/near7.txt")"
  else fail "the near misses against expected/near.txt (exit $rc)"; fi
fi

if [ "$deep" = 1 ]; then
  echo "== 5. (--deep) achates evidence on the twins, the committed results"
  sr="$tmp/twin"
  rm -rf "$sr/lean" && ln -s "$root/lean" "$sr/lean"
  mkdir -p "$sr/tests/fixtures/expected/evidence/assembler/java/spec" "$tmp/cache5"
  cp "$root/tests/fixtures/expected/evidence/assembler/java/spec/"AllStatic{Link,New,Field}.evidence.json "$sr/tests/fixtures/expected/evidence/assembler/java/spec/"
  "$achates" evidence --root "$sr" --built "$sr/out" --cache "$tmp/cache5" "$sr/tests/fixtures/java/spec" > "$tmp/ev5.txt" 2>&1; rc=$?
  tail -2 "$tmp/ev5.txt" | sed 's/^/     /'
  if [ "$rc" = 0 ] && grep -q '^evidence: 5 method(s) judged, 5 pass, 0 pending, 0 fail' "$tmp/ev5.txt" \
     && grep -q '^evidence results: 3 equal to tests/fixtures/expected/evidence, 0 differ' "$tmp/ev5.txt"; then ok "the twins: 5 methods pass, 3 results equal the committed ones"
  else fail "achates evidence on the twins (exit $rc)"; fi
  echo "== 6. (--deep) the goldens of the three with no cache, and evidence with an empty cache, the deep profile and seed 7"
  ( cd "$root" && "$achates" fixtures golden --no-cache "${judged[@]}" ) > "$tmp/golden6.txt" 2>&1; rc=$?
  if [ "$rc" = 0 ] && grep -q '^golden IR: 3 document(s), 3 equal' "$tmp/golden6.txt" && grep -q '^golden manifests: 3 manifest(s), 3 equal' "$tmp/golden6.txt" \
     && grep -q '^golden Lean: 21 module(s) in 3 package(s), 21 equal' "$tmp/golden6.txt" && ! grep -q ' differ' "$tmp/golden6.txt"; then ok "3 IR documents, 3 manifests and 21 Lean modules equal with no cache"
  else tail -3 "$tmp/golden6.txt"; fail "fixtures golden --no-cache (exit $rc)"; fi
  mkdir -p "$tmp/cache6"
  ( cd "$root" && ACHATES_CACHE="$tmp/cache6" "$achates" evidence --cache "$tmp/cache6" --profile deep --seed 7 "${judged[@]}" ) > "$tmp/ev6.txt" 2>&1; rc=$?
  grep -v '^Build completed' "$tmp/ev6.txt" | tail -2 | sed 's/^/     /'
  if [ "$rc" = 0 ] && grep -q '^evidence: 5 method(s) judged, 5 pass, 0 pending, 0 fail' "$tmp/ev6.txt" \
     && grep -q '^evidence results: 3 equal to tests/fixtures/expected/evidence, 0 differ' "$tmp/ev6.txt"; then ok "5 methods pass, 3 results equal, with an empty cache and the deep profile"
  else fail "achates evidence with an empty cache and the deep profile (exit $rc)"; fi
fi

if [ "$fails" = 0 ]; then echo "M6-F7 review fixtures: all ok"; exit 0; fi
echo "M6-F7 review fixtures: $fails FAILED"; exit 1

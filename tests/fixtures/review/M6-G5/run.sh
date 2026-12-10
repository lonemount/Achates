#!/usr/bin/env bash
# Reviewer set for M6-G5 (docs/reviews/M6-G5.md): the listing's optional `itf` on invokestatic and invokespecial (docs/fixture-format.md
# section 7), and the fixture tests/fixtures/java/spec/JdkItfMethodref.asm with its goldens. Usage, from anywhere:
#   tests/fixtures/review/M6-G5/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when every check passes.
#
# The property. (1) `itf` makes the constant a CONSTANT_InterfaceMethodref (JVMS 4.4.2) on those two instructions in a class of major
# 52 or later, is a listing error below 52 and on any other instruction, and changes nothing else. (2) What it makes expressible, a
# class method named through an InterfaceMethodref on a class owner, throws IncompatibleClassChangeError at resolution (JVMS 5.4.3.4),
# so no such call has a model: L19 (a), L33, L34 (a), L35, 7.2 E2 item 2, and L29 by soundness (README, O1). The header of
# JdkItfMethodref says so for four E1 rows, and the lifter agrees for every call form, beside each form's Methodref control.
#
#   1. a scratch root (versions.toml, lean/lean-toolchain, STATUS.md at M6) holds probes/ItfCalls.asm and probes/Majors.asm under
#      headers this script writes, and a copy of JdkItfMethodref.asm; `achates fixtures build --root` builds all three.
#   2. tools/tags6g.py (a class-file reader from JVMS chapter 4, not ASM) holds each class file to its listing: majors, the invoke
#      instructions of each method, tag 11 exactly where the line says `itf` (or the owner is an interface of the listing); three
#      plants of what it reads (a tag, a version, a dropped call) are caught.
#   3. probes/errors.txt: ten listings that section 7 makes errors, built in a second scratch root; the error lines equal
#      expected/errors.txt and no class file is written.
#   4. `achates extract --closure` on ItfCalls (every static method of the primary class, with the closure) and on JdkItfMethodref:
#      every record equals expected/records.txt (hand-derived from the text, README); `achates check` on both: expected/manifest.txt.
#   5. `achates evidence --root` on the ItfCalls copy: its 18 REJECT parts (evidence none) pass.
#   6. tools/Jvm6g.java runs expected/calls.txt on the pinned JVM: each `itf` call throws IncompatibleClassChangeError and each
#      control runs (expected/jvm.txt), JdkItfMethodref's seven methods included.
#   --deep adds 7. tools/Plant6g.java: eight wrong lifters (tools/plants.txt: each drops one of the lifter's InterfaceMethodref tests;
#      the last is the catalog's patch lift-jdk-link-interface-methodref) lift the probes in one JVM; the records each one changes
#      equal expected/plants.txt (every plant changes the records of the `itf` calls it is about, and only those).
# About 8 CPU s alone (two fixtures builds, two extracts, a check, an evidence run, one javac and one JVM, python); --deep about 5 more.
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

for t in java javac python3; do command -v "$t" > /dev/null || { echo "M6-G5 review: FAIL $t is not on PATH" >&2; exit 1; }; done
achates="$root/bin/achates"
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$achates" --version > /dev/null 2>&1 || { echo "M6-G5 review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1
lib="$root/frontend/cli/build/install/achates/lib"
for j in fixture asm kotlin-stdlib jackson-databind; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M6-G5 review: FAIL no $j jar in $lib" >&2; exit 1; }
done
stdlib="$(ls "$lib"/kotlin-stdlib-*.jar | head -1)"
jvm=(-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:TieredStopAtLevel=1)
export JAVA_OPTS="${JAVA_OPTS:-${jvm[*]}}"
fixture="$root/tests/fixtures/java/spec/JdkItfMethodref.asm"
[ -f "$fixture" ] || { echo "M6-G5 review: FAIL no $fixture" >&2; exit 1; }

# The 18 `itf` methods of probes/ItfCalls.asm and their reasons (README, "The records"); the controls are pinned in check 4 alone.
reject_parts() {
  local m r
  while IFS='|' read -r m r; do printf '// method: %s\n// reason: %s\n' "$m" "$r"; done <<'PARTS'
ownItf(I)I|UNKNOWN_EXTERNAL:spec.ItfCalls#id(I)I
absJItf(J)J|UNKNOWN_EXTERNAL:java.lang.Math#abs(J)J
rotItf(JI)J|UNKNOWN_EXTERNAL:java.lang.Long#rotateLeft(JI)J
fillItf([II)V|UNKNOWN_EXTERNAL:java.util.Arrays#fill([II)V
copyOfItf([II)[I|UNKNOWN_EXTERNAL:java.util.Arrays#copyOf([II)[I
nnItf([I)I|UNKNOWN_EXTERNAL:kotlin.jvm.internal.Intrinsics#checkNotNull(Ljava/lang/Object;)V
paramItf([I)I|UNSUPPORTED_INSN:ldc, UNKNOWN_EXTERNAL:kotlin.jvm.internal.Intrinsics#checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
exprItf([I)I|UNSUPPORTED_INSN:ldc, UNKNOWN_EXTERNAL:kotlin.jvm.internal.Intrinsics#checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
nn2Itf([I)I|UNSUPPORTED_INSN:ldc, UNKNOWN_EXTERNAL:kotlin.jvm.internal.Intrinsics#checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
newItf()I|UNKNOWN_EXTERNAL:spec.ItfBox#<init>()V
privItf()I|UNKNOWN_EXTERNAL:spec.ItfBox#callPrivItf()I
thisItf()I|UNKNOWN_EXTERNAL:spec.ItfTwo#<init>(J)V
superItf()I|UNKNOWN_EXTERNAL:spec.ItfSub#viaItf()I
objItf()I|UNKNOWN_EXTERNAL:spec.ItfObj#<init>()V
recItf()I|UNKNOWN_EXTERNAL:spec.ItfRec#<init>()V
throwItf()V|UNKNOWN_EXTERNAL:java.lang.IllegalStateException#<init>()V, UNSUPPORTED_INSN:athrow
throwMsgItf()V|UNKNOWN_EXTERNAL:java.lang.IllegalStateException#<init>(Ljava/lang/String;)V, UNSUPPORTED_INSN:athrow
throwOwnItf()V|UNSUPPORTED_TYPE:Lspec/ItfExn;, UNKNOWN_EXTERNAL:spec.ItfExn#<init>()V
PARTS
}
header() { printf '// achates-fixture\n// source: jvm-spec\n// feature: %s\n// compilers: assembler\n// milestone: M6\n// verdict: REJECT\n// evidence: none\n' "$1"; }

echo "== 1. the probes and a copy of JdkItfMethodref in a scratch root"
sr="$tmp/root"
mkdir -p "$sr/tests/fixtures/java/spec" "$sr/lean"
cp "$root/versions.toml" "$sr/" && cp "$root/lean/lean-toolchain" "$sr/lean/"
printf '# STATUS\n\n**Milestone:** M6\n' > "$sr/STATUS.md"
{ header ItfCalls; reject_parts; printf '\n'; cat "$here/probes/ItfCalls.asm"; } > "$sr/tests/fixtures/java/spec/ItfCalls.asm"
{ header Majors; printf '// reason: UNKNOWN_EXTERNAL\n\n'; cat "$here/probes/Majors.asm"; } > "$sr/tests/fixtures/java/spec/Majors.asm"
cp "$fixture" "$sr/tests/fixtures/java/spec/"
out="$sr/out/assembler/java/spec"
if "$achates" fixtures build --root "$sr" --out "$sr/out" > "$tmp/build.txt" 2>&1 && grep -q '^3 built, .* 0 error(s), milestone M6$' "$tmp/build.txt"; then
  ok "3 listings built: ItfCalls (9 classes), Majors (4), JdkItfMethodref (1)"
else
  sed 's/^/     /' "$tmp/build.txt"; fail "achates fixtures build of the probes"; echo "M6-G5 review: $fails failure(s)"; exit 1
fi

echo "== 2. the class files against their listings (tools/tags6g.py)"
for n in ItfCalls Majors JdkItfMethodref; do
  python3 "$here/tools/tags6g.py" "$sr/tests/fixtures/java/spec/$n.asm" "$out/$n" > "$tmp/tags.txt" 2>&1
  case "$n" in
    ItfCalls) want='ok   ItfCalls.asm: 9 classes, 50 invoke instructions (18 itf)' ;;
    Majors) want='ok   Majors.asm: 4 classes, 11 invoke instructions (6 itf)' ;;
    JdkItfMethodref) want='ok   JdkItfMethodref.asm: 1 classes, 7 invoke instructions (4 itf)' ;;
  esac
  if [ "$(cat "$tmp/tags.txt")" = "$want" ]; then ok "${want#ok   }"; else sed 's/^/     /' "$tmp/tags.txt"; fail "tags6g on $n"; fi
done
for p in tag version drop; do
  if python3 "$here/tools/tags6g.py" --plant "$p" "$sr/tests/fixtures/java/spec/ItfCalls.asm" "$out/ItfCalls" > "$tmp/plant.txt" 2>&1 \
     || ! grep -q '^FAIL ItfCalls.asm: ' "$tmp/plant.txt"; then fail "tags6g's plant $p was not caught"
  else ok "plant $p caught: $(head -1 "$tmp/plant.txt" | cut -c1-110)"; fi
done

echo "== 3. the listings that section 7 makes errors (probes/errors.txt)"
se="$tmp/errors"
mkdir -p "$se/tests/fixtures/java/spec" "$se/lean"
cp "$root/versions.toml" "$se/" && cp "$root/lean/lean-toolchain" "$se/lean/"
printf '# STATUS\n\n**Milestone:** M6\n' > "$se/STATUS.md"
python3 - "$here/probes/errors.txt" "$se/tests/fixtures/java/spec" <<'PY'
import os, sys
blocks, cur = {}, None
for line in open(sys.argv[1], encoding="utf-8"):
    if line.startswith("== "):
        cur = line.split()[1]
        blocks[cur] = []
    elif cur is not None:
        blocks[cur].append(line)
for name, body in blocks.items():
    head = ("// achates-fixture\n// source: jvm-spec\n// feature: %s\n// compilers: assembler\n// milestone: M6\n// verdict: REJECT\n"
            "// reason: UNKNOWN_EXTERNAL\n// evidence: none\n\n") % name
    open(os.path.join(sys.argv[2], name + ".asm"), "w", encoding="utf-8").write(head + "".join(body))
PY
"$achates" fixtures build --root "$se" --out "$se/out" > "$tmp/errors.txt" 2>&1; rc=$?
grep ': compile: ' "$tmp/errors.txt" > "$tmp/errlines.txt"
classes="$(find "$se/out" -name '*.class' 2>/dev/null | wc -l)"
if [ "$rc" = 1 ] && cmp -s "$tmp/errlines.txt" "$here/expected/errors.txt" && [ "$classes" = 0 ] \
   && grep -q '^0 built, .* 10 error(s), milestone M6$' "$tmp/errors.txt"; then
  ok "10 listings refused, each at its line with expected/errors.txt's message, no class file written"
else
  diff "$here/expected/errors.txt" "$tmp/errlines.txt" | sed 's/^/     /'; fail "the error listings (exit $rc, $classes class file(s))"
fi

echo "== 4. the lifter's records and the checker's manifest"
summary() {
  python3 - "$1" "$2" <<'PY'
import json, sys
d = json.load(open(sys.argv[1]))
for m in sorted(d["methods"], key=lambda m: m["id"]):
    if "refused" in m:
        print(m["id"], "REFUSED", " ; ".join("%s%s@%s" % (r["code"], ":" + r["detail"] if r.get("detail") else "", r.get("at", "-"))
                                             for r in m["refused"]))
    else:
        print(m["id"], "LIFTED")
for m in json.load(open(sys.argv[2]))["methods"]:
    print("manifest", m["id"], m["status"], " ; ".join("%s%s" % (r["code"], ":" + r["detail"] if r.get("detail") else "")
                                                     for r in m.get("reasons", [])))
PY
}
entries=()
while read -r m; do entries+=("--entry=spec.ItfCalls#$m"); done < <(awk '/^\.class /{c=$NF==52 && $3=="spec/ItfCalls"} c && /^\.method public static /{print $4 $5}' "$here/probes/ItfCalls.asm")
jentries=()
for m in 'absRef(I)I' 'maxRef(II)I' 'bitCountRef(I)I' 'absItf(I)I' 'maxItf(II)I' 'bitCountItf(I)I' 'copyItf([I[II)V'; do jentries+=("--entry=spec.JdkItfMethodref#$m"); done
: > "$tmp/records.txt"
for run in ItfCalls JdkItfMethodref; do
  if [ "$run" = ItfCalls ]; then e=("${entries[@]}"); cp_="$out/ItfCalls:$stdlib"; else e=("${jentries[@]}"); cp_="$out/JdkItfMethodref"; fi
  if "$achates" extract --closure --compiler assembler --classpath "$cp_" --out "$tmp/$run.ir.json" "${e[@]}" > "$tmp/extract.txt" 2>&1 \
     && "$achates" check --out "$tmp/$run.manifest.json" "$tmp/$run.ir.json" > "$tmp/check.txt" 2>&1; then
    summary "$tmp/$run.ir.json" "$tmp/$run.manifest.json" >> "$tmp/records.txt"
  else
    sed 's/^/     /' "$tmp/extract.txt" "$tmp/check.txt"; fail "achates extract or check on $run"
  fi
done
grep -v '^manifest ' "$tmp/records.txt" > "$tmp/rec.txt"; grep '^manifest ' "$tmp/records.txt" > "$tmp/man.txt"
if [ "${#entries[@]}" = 33 ] && cmp -s "$tmp/rec.txt" "$here/expected/records.txt"; then
  ok "$(wc -l < "$tmp/rec.txt") records equal expected/records.txt ($(grep -c ' REFUSED ' "$tmp/rec.txt") refused; 33 entries of ItfCalls with the closure, 7 of JdkItfMethodref)"
else diff "$here/expected/records.txt" "$tmp/rec.txt" | sed 's/^/     /'; fail "the records against expected/records.txt (${#entries[@]} entries)"; fi
if cmp -s "$tmp/man.txt" "$here/expected/manifest.txt"; then ok "$(wc -l < "$tmp/man.txt") manifest entries equal expected/manifest.txt"
else diff "$here/expected/manifest.txt" "$tmp/man.txt" | sed 's/^/     /'; fail "the manifests against expected/manifest.txt"; fi

echo "== 5. achates evidence on the ItfCalls copy"
"$achates" evidence --root "$sr" --built "$sr/out" --cache "$sr/cache" "$sr/tests/fixtures/java/spec/ItfCalls.asm" > "$tmp/evidence.txt" 2>&1; rc=$?
if [ "$rc" = 0 ] && grep -q '^evidence: 18 method(s) judged, 18 pass, 0 pending, 0 fail, milestone M6' "$tmp/evidence.txt"; then
  ok "18 REJECT parts judged, 18 pass"
else tail -5 "$tmp/evidence.txt" | sed 's/^/     /'; fail "achates evidence on the ItfCalls copy (exit $rc)"; fi

echo "== 6. the JVM's verdict on each call (tools/Jvm6g.java)"
mkdir -p "$tmp/jcls"
if javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -proc:none -d "$tmp/jcls" "$here/tools/Jvm6g.java" > "$tmp/javac.txt" 2>&1 \
   && java "${jvm[@]}" -cp "$tmp/jcls" Jvm6g "$here/expected/calls.txt" "$out/ItfCalls" "$out/JdkItfMethodref" "$stdlib" > "$tmp/jvm.txt" 2>&1 \
   && cmp -s "$tmp/jvm.txt" "$here/expected/jvm.txt"; then
  ok "$(grep -c 'IncompatibleClassChangeError' "$tmp/jvm.txt") itf calls throw IncompatibleClassChangeError; $(grep -vc 'IncompatibleClassChangeError' "$tmp/jvm.txt") control calls as expected/jvm.txt"
else cat "$tmp/javac.txt"; diff "$here/expected/jvm.txt" "$tmp/jvm.txt" | sed 's/^/     /'; fail "the JVM's verdicts against expected/jvm.txt"; fi

if [ "$deep" = 1 ]; then
  echo "== 7. (--deep) eight wrong lifters on the probes (tools/Plant6g.java, tools/plants.txt)"
  mkdir -p "$tmp/pcls" "$tmp/plants"
  for e in "${entries[@]}" "${jentries[@]}"; do echo "${e#--entry=}"; done > "$tmp/pentries.txt"
  if javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -proc:none -cp "$lib/*" -d "$tmp/pcls" "$here/tools/Plant6g.java" > "$tmp/javac.txt" 2>&1 \
     && java "${jvm[@]}" -cp "$tmp/pcls:$lib/*" Plant6g "$root" "$lib" "$tmp/plants" "$here/tools/plants.txt" "$tmp/pentries.txt" \
          "$out/ItfCalls" "$out/JdkItfMethodref" "$stdlib" > "$tmp/plants.txt" 2>&1 \
     && cmp -s "$tmp/plants.txt" "$here/expected/plants.txt"; then
    ok "control and 8 plants equal expected/plants.txt: $(grep -vc '^control ' "$tmp/plants.txt") records lifted that the JVM refuses, none elsewhere"
  else cat "$tmp/javac.txt"; diff "$here/expected/plants.txt" "$tmp/plants.txt" | sed 's/^/     /'; fail "the plants against expected/plants.txt"; fi
fi

if [ "$fails" = 0 ]; then echo "M6-G5 review: all checks ok"; exit 0; fi
echo "M6-G5 review: $fails failure(s)"; exit 1

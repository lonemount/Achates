#!/usr/bin/env bash
# M6-G3, reviewer step 0, round 2 (docs/reviews/M6-G3.md): the note's probes Q9 to Q13 on the redesign (docs/notes/m6-g3.md, round 2:
# SF0 to SF6, UD1, RW1 to RW4). Not a review set: there is no run.sh, and the gate does not run this.
#   tests/fixtures/review/M6-G3/step0/r2/probe2.sh <repo root> <scratch dir under the repo, e.g. build/g3r2-x>
# Needs the pinned JDK 21 (java, javac), python3, git, and the CLI's install (frontend/cli/build/install/achates/lib). About a minute.
# Writes nothing outside the scratch directory; what it prints is records/probe2.log.
#
#  0. the tools compile against the install; SF0 (tools/sf0/PipelineFailures.java) and UD1 (tools/ud1/ClassFiles.java), each written
#     from the note alone, compile as copies that go first on the class path;
#  1. the cases: round 1's G3Gen and G3Callee (../tools), and tools/G3Gen2.java;
#  2. Q9/Q12: tools/G3Judge.java (package achates.cli): SF2's call inside a copy of GoldenIr.unit's one body with the stop unit's
#     reading passed in, beside the real GoldenIr.unit; on the control, with SF0, with UD1, with both;
#  3. Q10/Q12: the sixteen patches of mutation/patches on ClassFiles, World, ClassPath or Lifter, each applied (git apply) to a copy
#     of the original and to a copy holding UD1 (git apply --check first), compiled first on the class path, judged with SF0;
#  4. P1, P4 and P9: synthetic throwables through both readings, on the control and with SF0;
#  5. Q11 (b): processes on a class path whose accepted method's class does not verify (l-verify-49): extract and scan with the
#     install and with SF0; fixtures dump on a scratch root with an assembler listing at 49 that does not verify;
#  6. Q13: SF1's entry rule over the stop cases' class files (tools/entries.py, its own class-file reader).
set -u
root="$(cd "${1:?usage: probe2.sh <repo root> <scratch>}" && pwd)"
mkdir -p "${2:?usage: probe2.sh <repo root> <scratch>}"
s="$(cd "$2" && pwd -P)"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
r1="$here/.."
lib="$root/frontend/cli/build/install/achates/lib"
jvm=(-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -Xss16m)
jc=(javac -J-XX:ActiveProcessorCount=1 -nowarn -proc:none -Xlint:-removal)
export ACHATES_NO_REBUILD=1
case "$s/" in "$(cd "$root" && pwd -P)/"*) ;; *) echo "probe2.sh: the scratch directory must be inside the repo (git apply --directory)" >&2; exit 2 ;; esac
rel="${s#"$(cd "$root" && pwd -P)/"}"

echo "== 0. tools and the two plants"
mkdir -p "$s/cls" "$s/sf0" "$s/ud1"
"${jc[@]}" -cp "$lib/*" -d "$s/cls" "$root/tests/fixtures/review/M5-T1-f2/tools/Raw.java" "$r1/tools/G3Gen.java" "$r1/tools/G3Callee.java" \
  "$here/tools/Raw2.java" "$here/tools/G3Gen2.java" "$here/tools/G3Judge.java" || exit 1
"${jc[@]}" -cp "$lib/*" -d "$s/sf0" "$here/tools/sf0/PipelineFailures.java" || exit 1
"${jc[@]}" -cp "$lib/*" -d "$s/ud1" "$here/tools/ud1/ClassFiles.java" || exit 1
echo "SF0, against the original:"; diff "$root/frontend/cli/src/main/java/achates/cli/PipelineFailures.java" "$here/tools/sf0/PipelineFailures.java" | grep '^[<>]' | sed 's/^/  /'
echo "UD1, against the original:"; diff "$root/frontend/lift/src/main/java/achates/lift/ClassFiles.java" "$here/tools/ud1/ClassFiles.java" | grep '^[<>]' | sed 's/^/  /'

echo "== 1. cases"
java "${jvm[@]}" -cp "$s/cls:$lib/*" review.G3Gen "$s/cases" && java "${jvm[@]}" -cp "$s/cls:$lib/*" review.G3Callee "$s/cases" \
  && java "${jvm[@]}" -cp "$s/cls:$lib/*" review.G3Gen2 "$s/cases" || exit 1

echo "== 2. the judge: control, SF0, UD1, both"
judge() { local name="$1" pc="$2"; java "${jvm[@]}" -cp "$pc$s/cls:$lib/*" achates.cli.G3Judge "$s/cases" > "$s/$name.txt" 2>&1; echo "$name: $(tail -1 "$s/$name.txt")"; }
judge control ""
judge sf0 "$s/sf0:"
judge ud1 "$s/ud1:"
judge both "$s/sf0:$s/ud1:"
python3 "$here/tools/matrix2.py" "$s" control sf0 ud1 both > "$s/matrix-plants.txt"
echo "-- cases whose cell moves between the four runs, and every round-2 case:"
python3 - "$s/matrix-plants.txt" <<'PY'
import sys
rows = [[c.strip() for c in l.rstrip("\n").split(" | ")] for l in open(sys.argv[1])]
print(" | ".join(rows[0]))
for c in rows[1:]:
    if len(set(c[1:])) > 1 or c[0][:2] in ("u-", "i-", "s-", "w-", "l-", "p-") or c[0].startswith(("x-m", "x-p", "x-j", "x-d")):
        print(" | ".join(c))
PY

echo "== 3. the patches, judged with SF0: over the original (P) and over UD1 (P+UD1)"
seven=(lift-cf1-compare-decoded-only lift-cf1-unused-entries-skipped lift-cf2-off lift-cf4-off lift-cf4-nesthost-threshold-56
       lift-cf4-code-attributes-unchecked lift-cf3-checks-used-classes-only)
others=(lift-cf2-name-only lift-const-d4-all-fields-not-fixed lift-const-d2-writer-scan-reachable-only lift-jdk-arraycopy-merge-typed-linked
        lift-jdk-arraycopy-unequal-types-linked lift-jdk-link-unlisted-same-class lift-jdk-narrow-arg-range-unchecked
        lift-jdk-link-interface-methodref lift-jdk-range-fill-linked)
plant() {   # plant <id> <variant: P or PU> : copies of the patch's files (UD1's ClassFiles for PU), git apply, javac
  local id="$1" v="$2" d="$s/plant/$1-$2" f srcs=()
  mkdir -p "$d/cls"
  for f in $(grep '^+++ b/' "$root/mutation/patches/$id.patch" | sed 's#^+++ b/##'); do
    mkdir -p "$d/src/$(dirname "$f")"
    if [ "$v" = PU ] && [ "${f##*/}" = ClassFiles.java ]; then cp "$here/tools/ud1/ClassFiles.java" "$d/src/$f"; else cp "$root/$f" "$d/src/$f"; fi
    srcs+=("$d/src/$f")
  done
  (cd "$root" && git apply --check --unsafe-paths --directory="$rel/plant/$id-$v/src" "mutation/patches/$id.patch" 2> "$d/check.txt") \
    || { echo "FAIL $id-$v: git apply --check: $(head -2 "$d/check.txt" | tr '\n' ' ')"; return 1; }
  (cd "$root" && git apply --unsafe-paths --directory="$rel/plant/$id-$v/src" "mutation/patches/$id.patch") || { echo "FAIL $id-$v does not apply"; return 1; }
  local extra=""; [ "$v" = PU ] && ! grep -q '^+++ b/.*ClassFiles.java' "$root/mutation/patches/$id.patch" && extra="$s/ud1:"
  "${jc[@]}" -cp "$extra$lib/*" -d "$d/cls" "${srcs[@]}" || { echo "FAIL $id-$v does not compile"; return 1; }
  [ -n "$extra" ] && echo "$s/ud1:" > "$d/extra" || : > "$d/extra"
  echo "planted $id-$v (${#srcs[@]} file(s))"
}
runs=()
for id in "${seven[@]}" "${others[@]}"; do
  for v in P PU; do
    plant "$id" "$v" || continue
    d="$s/plant/$id-$v"
    judge "$id-$v" "$d/cls:$(cat "$d/extra")$s/sf0:"
    runs+=("$id-$v")
  done
done
python3 "$here/tools/matrix2.py" "$s" both "${runs[@]}" > "$s/matrix-patches.txt"
echo "-- the seven, with SF0 (P) and with SF0 and UD1 (PU): rows with an END, INT or IERR cell, and the rows of F1's cases"
python3 - "$s/matrix-patches.txt" "${seven[@]}" <<'PY'
import sys
rows = [[c.strip() for c in l.rstrip("\n").split(" | ")] for l in open(sys.argv[1])]
head = rows[0]
seven = [h for h in head if any(h.startswith(x.replace("lift-", "")[:14]) for x in sys.argv[2:])]
f1 = {"q1d-dupfield-entry-class", "cf2-other-method-twice-entry-class", "callee-cf2-dupfield-52", "e1-overlong-unused-entry-52",
      "e1-overlong-attrname-entry-52", "e1-overlong-methodname-entry-52", "callee-cf1-overlong-unused-52", "cf4-Module-52.0-entry",
      "callee-cf4-module-52"}
idx = [0, 1] + [i for i, h in enumerate(head) if i > 1 and any(h.startswith(x.replace("lift-", "")[:12]) for x in sys.argv[2:])]
print(" | ".join(head[i] for i in idx))
for c in rows[1:]:
    if c[0] in f1 or any(c[i] in ("END", "INT", "IERR") for i in idx[1:]):
        print(" | ".join(c[i] for i in idx))
PY
echo "-- every cell where P and PU differ (UD1's effect under a patch)"
python3 - "$s/matrix-patches.txt" <<'PY'
import sys
rows = [[c.strip() for c in l.rstrip("\n").split(" | ")] for l in open(sys.argv[1])]
head = rows[0]
for c in rows[1:]:
    for i, h in enumerate(head):
        if h.endswith("-P") and i + 1 < len(head) and head[i + 1] == h + "U" and c[i] != c[i + 1]:
            print(f"{c[0]}: {h} {c[i]} -> {head[i+1]} {c[i+1]}")
PY
echo "-- the nine other patches (PU, with SF0): cells that differ from 'both'"
python3 - "$s/matrix-patches.txt" <<'PY'
import sys
rows = [[c.strip() for c in l.rstrip("\n").split(" | ")] for l in open(sys.argv[1])]
head = rows[0]
for c in rows[1:]:
    for i, h in enumerate(head):
        if i > 1 and h.endswith("-PU") and not any(h.startswith(x) for x in ("cf1-", "cf2-off", "cf4-", "cf3-")) and c[i] != c[1]:
            print(f"{c[0]}: {h} {c[i]} (both {c[1]})")
PY

echo "== 4. P1, P4, P9: synthetic throwables, control and SF0"
java "${jvm[@]}" -cp "$s/cls:$lib/*" achates.cli.G3Judge --chains > "$s/chains-control.txt" 2>&1
java "${jvm[@]}" -cp "$s/sf0:$s/cls:$lib/*" achates.cli.G3Judge --chains > "$s/chains-sf0.txt" 2>&1
paste -d'|' <(grep -E '^[A-Z0-9]' "$s/chains-control.txt" | cut -d'|' -f1-3) <(grep -E '^[A-Z0-9]' "$s/chains-sf0.txt" | cut -d'|' -f2-4) \
  | sed 's/  */ /g' | awk -F'|' '{print $1 "| control:" $2 "/" $3 "| SF0:" $4 "/" $5 ($6 ? "|" $6 : "")}'
echo "control: $(tail -1 "$s/chains-control.txt"); SF0: $(tail -1 "$s/chains-sf0.txt")"

echo "== 5. Q11 (b): the commands on a class that does not verify (an accepted method's class)"
cp1="$s/cases/l-verify-49-verdict/cp"
for v in install sf0; do
  pc=""; [ "$v" = sf0 ] && pc="$s/sf0:"
  java "${jvm[@]}" -cp "$pc$lib/*" achates.cli.Main extract --classpath "$cp1" --compiler assembler --closure --entry 'p.Bad#f()I' --out "$s/q11/$v/x.json" \
    > "$s/q11-$v-extract.out" 2> "$s/q11-$v-extract.err"; x=$?
  echo "$v: extract exit $x, err $(wc -l < "$s/q11-$v-extract.err") line(s): $(head -c 220 "$s/q11-$v-extract.err" | head -1)"
  java "${jvm[@]}" -cp "$pc$lib/*" achates.cli.Main scan --classpath "$cp1" --compiler assembler --all --json "$s/q11-$v-scan.json" \
    > "$s/q11-$v-scan.out" 2> "$s/q11-$v-scan.err"; x=$?
  echo "$v: scan exit $x, err $(wc -l < "$s/q11-$v-scan.err") line(s): $(head -c 200 "$s/q11-$v-scan.err" | head -1); failures: $(python3 -c "import json,sys; d=json.load(open(sys.argv[1])); print([f.get('message', f)[:120] if isinstance(f, dict) else f for f in d.get('failures', [])][:2])" "$s/q11-$v-scan.json" 2>/dev/null || echo none)"
done
r0="$s/root1"; mkdir -p "$r0/tests/fixtures/java/spec"; cp "$root/versions.toml" "$r0/"; printf '# scratch\n' > "$r0/STATUS.md"
{ printf '// achates-%s\n' fixture
  printf '// source: jvm-spec\n// feature: NoVerify\n// compilers: assembler\n// milestone: M3\n// verdict: ACCEPT\n// evidence: diff+monitor\n\n'
  printf '.class spec/NoVerify 49\n.method public static f ()I\n  iconst_1\n  ireturn\n.end\n.method public static g ()I\n  iconst_1\n  areturn\n.end\n'
} > "$r0/tests/fixtures/java/spec/NoVerify.asm"
for v in install sf0; do
  pc=""; [ "$v" = sf0 ] && pc="$s/sf0:"
  java "${jvm[@]}" -cp "$pc$lib/*" achates.cli.Main fixtures build --root "$r0" --milestone M6 --out "$r0/build/fx-$v" > "$r0/build-$v.log" 2>&1
  java "${jvm[@]}" -cp "$pc$lib/*" achates.cli.Main fixtures dump --root "$r0" --milestone M6 --built "$r0/build/fx-$v" --generated 1 --gen-chunk 1 \
    --out "$r0/dump-$v" > "$r0/dump-$v.log" 2>&1; x=$?
  echo "$v: fixtures dump exit $x; $(grep -m1 -E 'pipeline aborted|document' "$r0/dump-$v.log")"
  for f in $(find "$r0/dump-$v" -name '*.error' 2>/dev/null); do echo "   ${f#"$r0/"}: $(head -c 200 "$f")"; done
done

echo "== 6. Q13: SF1's entry rule over the stop cases"
python3 "$here/tools/entries.py" "$s/cases"

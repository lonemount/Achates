#!/usr/bin/env bash
# C2-T1s review: the IR's Lean-term writer, frontend/ir's IrLeanWriter, after decision "C2-T1r", item 1: no list of the
# document longer than RecordWriter.LIMIT (256).
# The property: the writer writes no list of the document (its methods, classes and constants, the list of part names that
# RecordWriter.records joins, and each list of part names it adds) longer than 256 entries; joining the parts in order gives the
# list written as one literal; a document whose lists are all within the bound is written byte for byte as before; and the
# validation check (lean/AchatesProof/TvCheck, unchanged) compares every constant the fresh writer writes, so a package above
# the bound whose part differs from the fresh writer's, is missing, is in another order or is named twice is refused (ir.term).
#   run.sh [--deep] [<repo root>]
# Sizes (C2-T1zc, decision "C2-T1zb"; the person to the operator, 2026-11-21 about 18:02 -0800: "make sure all the generated
#   test cases are closer to real life code and don't go too extreme which wastes resources"): --deep's documents whose method
#   lists held 65,536 and 65,537 statements, locals or outlines (more than a class file can hold) and the package q300 are
#   gone. The purpose is kept: part 2's cut reaches the writer's second and third level of part names without a document, and
#   the documents of 65,536 and more methods, classes and fields (a document's lists, not sizes of a method) stay.
# Part 1, the documents: tools/Docs.java builds documents from the IR's own records at 0, 1, 255, 256, 257 and 600 entries of
#   each list (methods, constants, classes, fields, statements, locals, outlines) and at 65,536 and 65,537 of a document's
#   lists (methods, classes, fields), with the writer's text for each
#   and, computed from the records alone, what each list holds in order. tools/check.py reads the text by the three forms the
#   decision allows (a literal, a flatten over names, a name) and fails on a list over the bound, an entry out of place, a
#   part named twice or never, used before its definition, or of another type. A document within the bound has the digest
#   that main's writer gave it before the change (expected/within.sha256). The reader fails five wrong forms (its controls).
# Part 2, the cut alone: RecordWriter.records called for each kind with entries of 1 and of 256 nodes (one entry a part), up to
#   65,537 and 131,073 part names (three and more levels); within the bound the text is the one the earlier code wrote.
# Part 3, the kernel: for documents above the bound, `example : doc.<list> = [<the literal>] := rfl` for each list, and the same
#   for a list of 257 and of 513 part names; a literal with two entries exchanged must fail. (The document of 65,537
#   methods, elaborated with its ids compared in order, is `tools/check.py eval`: 190 CPU seconds and 7.9 GB, so the set
#   does not run it; the review's record has its one run.)
# Part 4, the check: a real package (`bin/achates check`, `bin/achates lean`, scripts/lake.sh) whose document is above the
#   bound validates, and the same package with one change of Ir.lean (tools/packages.py) is refused at ir.term (since C2-T1n,
#   where Tv.lean as written stops in its preparation on the changed document, with its record uncovered: the check is
#   asked either way, tools/packages.py's header). The gate's
#   part: 257 methods, and a part with one entry replaced. --deep: the same and a part gone; 600 methods, 286 classes and
#   300 constants (16 plants: a part edited, gone, skipped, twice, in another order, the cut moved, the list as one literal
#   as before the change, a copy under another name). --deep also builds the honest package's program and compares its `--sem print` with the IR file's projection.
# The gate's part writes the documents up to 600 entries and the one of 65,537 methods; --deep writes them all.
# No timed assertion. The gate's part is about 45 CPU seconds; --deep about 30 minutes (its checks reach 4.5 GB).
# (C2-T1n: measured again with the plant's two builds, 2026-11-27, a quiet lane: the figure is in the README's section.)
# Needs java, javac, python3, sha256sum, bin/achates (built) and the checkout's lean/.lake (AchatesProof built).
set -u
deep=0
[ "${1:-}" = "--deep" ] && { deep=1; shift; }
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
here="$(cd "$(dirname "$0")" && pwd)"
for t in java javac python3 sha256sum; do
  command -v "$t" > /dev/null || { echo "C2-T1s review: FAIL $t is not on PATH" >&2; exit 1; }
done
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
export ACHATES_NO_REBUILD=1
"$root/bin/achates" --version > /dev/null || { echo "C2-T1s review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/c2-t1s-review.XXXXXX")"
echo "C2-T1s review evidence: $work"
fails=0
pass() { echo "PASS: $1"; }
fail() { echo "FAIL $1: $2"; fails=$((fails + 1)); }
check="$here/tools/check.py"
lean_at() { ( cd "$root" && bash scripts/lake.sh --root "$root" -C "$root/lean" env lean "$@" ); }
javac -cp "$lib/*" -d "$work/classes" "$here/tools/Docs.java" 2> "$work/javac.err" ||
  { echo "C2-T1s review: FAIL tools/Docs.java does not compile (see $work/javac.err)" >&2; exit 1; }
docs() { java -Xss512m -cp "$work/classes:$lib/*" Docs "$@"; }

# ---- Part 1: the documents.
docs names > "$work/names"
[ "$deep" = 1 ] && tier='gate|deep' || tier='gate'
mapfile -t list < <(awk -F'\t' -v t="^($tier)\$" '$3 ~ t {print $1}' "$work/names")
docs write "$work/docs" "${list[@]}" 2> "$work/write.err" ||
  { echo "C2-T1s review: FAIL the documents were not written (see $work/write.err)" >&2; exit 1; }
said="$(docs empty 2>&1)" && pass "no method: ${said#ok empty: }" || fail empty "$said"
bad=0
while IFS=$'\t' read -r name group level; do
  [[ "$level" =~ ^($tier)$ ]] || continue
  python3 "$check" doc "$work/docs" "$name" "$group" >> "$work/docs.out" || { tail -1 "$work/docs.out"; bad=$((bad + 1)); }
  [ "$group" = pin ] || continue
  want="$(awk -v n="$name" '$2 == n {print $1}' "$here/expected/within.sha256")"
  got="$(sha256sum < "$work/docs/$name.Ir.lean" | cut -d' ' -f1)"
  [ -n "$want" ] && [ "$want" = "$got" ] ||
    { echo "FAIL bytes $name: within the bound, and not the text main's writer wrote (expected/within.sha256)"; bad=$((bad + 1)); }
done < "$work/names"
pins="$(awk -F'\t' -v t="^($tier)\$" '$3 ~ t && $2 == "pin"' "$work/names" | wc -l)"
[ "$bad" = 0 ] && pass "${#list[@]} documents: every list within the bound and in order; $pins within the bound, byte for byte as before" ||
  fail documents "$bad failure(s) above"
[ "$deep" = 1 ] || [ "$(wc -l < "$here/expected/within.sha256")" = "$(awk -F'\t' '$2 == "pin"' "$work/names" | wc -l)" ] ||
  fail pins "expected/within.sha256 and the list of tools/Docs.java differ in length"
said="$(python3 "$check" controls "$work/docs" m600)" && pass "${said#ok }" || fail controls "$said"
# The command the check itself starts gives the same text as the call from tools/Docs.java.
"$root/bin/achates" validate-ir --lean-term "$work/docs/m257.ir.json" 2> "$work/cli.err" | cmp -s - "$work/docs/m257.Ir.lean" &&
  pass "achates validate-ir --lean-term writes the same text for m257" ||
  fail cli "achates validate-ir --lean-term and IrLeanWriter.text differ on m257 (see $work/cli.err)"

# ---- Part 2: the cut alone.
if [ "$deep" = 1 ]; then docs levels "$work/levels"; else docs levels "$work/levels" gate; fi 2> "$work/levels.err" &&
  said="$(python3 "$check" levels "$work/levels")" && pass "$said" || fail levels "${said:-see $work/levels.err}"

# ---- Part 3: the kernel.
# kernel <name> <file> <line the module prints>
kernel() {
  local name="$1" file="$2" line="$3"
  if lean_at "$file" > "$work/$name.lean.log" 2>&1 && grep -qF "$line" "$work/$name.lean.log"; then pass "kernel $name: $line"
  else fail "kernel $name" "$(grep -m1 'error' "$work/$name.lean.log" | cut -c1-200) (see $work/$name.lean.log)"; fi
}
mkdir -p "$work/probes"
[ "$deep" = 1 ] && flats="m257 m600 k257 k600 n300 c257 r129 r257 s257 e600 l257 o257" || flats="m257 k257 n300 e600"
for name in $flats; do
  python3 "$check" flat "$work/docs" "$name" "$work/probes/$name.lean" || { fail "kernel $name" "no module written"; continue; }
  kernel "$name" "$work/probes/$name.lean" "flat ok $name "
done
[ "$deep" = 1 ] && counts="257 513" || counts="257"
for n in $counts; do
  python3 "$check" part-names "$work/levels/methods-256-$n.lean" "$work/probes/names-$n.lean" rfl &&
    kernel "names-$n" "$work/probes/names-$n.lean" "part names ok $n $n"
done
# The control: the same module with two entries of the literal exchanged is no proof.
sed 's/^example : root = \[e0, e1, /example : root = [e1, e0, /' "$work/probes/names-257.lean" > "$work/probes/names-257-wrong.lean"
if cmp -s "$work/probes/names-257.lean" "$work/probes/names-257-wrong.lean"; then fail "kernel control" "the literal's line was not found"
elif lean_at "$work/probes/names-257-wrong.lean" > "$work/names-257-wrong.log" 2>&1; then fail "kernel control" "a literal in another order is proved equal"
else pass "kernel control: the literal with two entries exchanged is refused"; fi

# ---- Part 4: the check.
# package <document> <plant>...: the honest package of the document, then each plant, through the check's command line.
package() {
  local doc="$1" d="$work/$1" plant p rc; shift
  mkdir -p "$d"
  docs write "$d" "$doc" 2> "$d/write.err" &&
    "$root/bin/achates" check --out "$d/$doc.manifest.json" "$d/$doc.ir.json" > "$d/check.log" 2>&1 &&
    "$root/bin/achates" lean --lean-dir "$root/lean" --manifest "$d/$doc.manifest.json" --out "$d/honest/$doc" "$d/$doc.ir.json" > "$d/lean.log" 2>&1 ||
    { fail "$doc" "the tool did not write the honest package (see $d/*.log)"; return; }
  grep -q '(_root_.List.flatten \[«#methodsmethodspart0», ' "$d/honest/$doc/Ir.lean" ||
    { fail "$doc" "the honest package's methods are not above the bound"; return; }
  # uncovered-control is --deep's (the gate's part keeps to its CPU: the cap of 60 CPU seconds a set, scripts/gate.sh)
  local control=""; [ "$deep" = 1 ] && control=uncovered-control
  for plant in honest $control "$@"; do
    p="$d/$plant/$doc"
    case "$plant" in
      honest) ;;
      # the control of the uncovered form below: Ir.lean as written, the record uncovered; the check passes it (exit 0)
      uncovered-control) python3 "$here/tools/packages.py" uncover-control "$d/honest/$doc" "$p" || { fail "$doc $plant" "not made"; continue; } ;;
      *) python3 "$here/tools/packages.py" make "$plant" "$d/honest/$doc" "$p" || { fail "$doc $plant" "not made"; continue; } ;;
    esac
    form="Tv.lean as written"; [ "$plant" != uncovered-control ] || form="Ir.lean as written, the record uncovered"
    if ! bash "$root/scripts/lake.sh" --root "$root" -C "$p" build Types Consts Funs Ir Tv > "$d/$plant.build.log" 2>&1; then
      # Since C2-T1n the preparation lines of Tv.lean read the document through its parts and by its order, and stop on most
      # changed documents. The check must refuse the changed Ir.lean whatever Tv.lean holds, so the plant's record is then
      # uncovered (tools/packages.py, `uncover`: only when the build stopped in Tv.lean alone) and the package built again.
      case "$plant" in honest|uncovered-control) fail "$doc $plant" "the package does not build (see $d/$plant.build.log)"; continue ;; esac
      why="$(python3 "$here/tools/packages.py" uncover "$d/$plant.build.log" "$p")" ||
        { fail "$doc $plant" "the package does not build, so the check was not asked: $why (see $d/$plant.build.log)"; continue; }
      form="Tv.lean as written stops in its preparation ($why); judged with its record uncovered"
      bash "$root/scripts/lake.sh" --root "$root" -C "$p" build Types Consts Funs Ir Tv > "$d/$plant.build2.log" 2>&1 ||
        { fail "$doc $plant" "the package does not build with its record uncovered, so the check was not asked (see $d/$plant.build2.log)"; continue; }
    fi
    ( cd "$root" && bash scripts/lake.sh --root "$root" -C "$root/lean" env lean --run "$root/lean/AchatesProof/TvCheck/Main.lean" \
        --package "$p" --manifest "$d/$doc.manifest.json" --ir "$d/$doc.ir.json" ) > "$d/$plant.out" 2>&1
    rc=$?
    said="$(python3 "$here/tools/packages.py" judge "$plant" "$d/$plant.out" "$rc")" && echo "${said/PASS: /PASS: $doc } [$form]" ||
      { echo "${said/FAIL: /FAIL $doc }"; fails=$((fails + 1)); }
    # The honest package's own program prints the document it holds: the semantics' printer over the joined lists against
    # the tool's projection of the IR file (docs/naming.md, "The IR semantics").
    if [ "$plant" = honest ] && [ "$deep" = 1 ]; then
      bash "$root/scripts/lake.sh" --root "$root" -C "$p" build < /dev/null > "$d/main.build.log" 2>&1 &&
        "$p/.lake/build/bin/main" --sem print > "$d/sem.print" 2> "$d/sem.err" &&
        "$root/bin/achates" validate-ir --projection "$d/$doc.ir.json" > "$d/projection" 2> "$d/projection.err" &&
        cmp -s "$d/sem.print" "$d/projection" &&
        pass "$doc: Main --sem print of the honest package is the document's projection ($(wc -c < "$d/projection") bytes)" ||
        fail "$doc print" "Main --sem print is not the projection of the IR file (see $d)"
    fi
  done
}
if [ "$deep" = 1 ]; then
  mapfile -t plants < <(python3 "$here/tools/packages.py" list p600 | grep -v '^honest$')
  package g257 methods-entry methods-part-missing
  package p600 "${plants[@]}"
else
  package g257 methods-entry
fi

if [ "$fails" = 0 ]; then echo "C2-T1s review: ok"; else echo "C2-T1s review: $fails FAILED"; exit 1; fi

#!/usr/bin/env bash
# M12-T7d round 1 (docs/reviews/M12-T7d.md): the zero values of a package's Types module in the validation check
# (lean/AchatesProof/TvCheck/Source.lean: admittedTypeCommand, classZero, checkClassZero, elaborateSource).
# The property: beside its imports and the two commands achates_class and achates_node, a Types module holds a definition
# only as a class's zero value: named <C>.«#zero», of type <C>.«#T» that an earlier achates_class command of the module
# declares, its value as the kernel holds it equal (Expr.equal, no reduction) to the term the check builds itself from that
# class's structure, every field at its type's zero. Any other command, module documentation included, is refused by a
# rule's name. Every Types module that the emitter writes is admitted.
#   run.sh [--deep] [<repo root>]
#   CASES="<group> ..." run.sh [--deep]     only the named groups: source corpus package (gate part), goldens live plants (deep)
# The gate's part (about 30 CPU seconds, the README has the measure):
#   source   tools/cases.py's 264 hand-written modules, the emitter's Types of inputs/classes.ir.json (25 classes: every
#            field type the checker admits, names made to collide) with one plant of each kind in it, and every 16th
#            golden Types.lean with its plants, through the branch's elaborateSource in stage 1's environment
#            (tools/Probe.lean), each against its expected verdict and rule;
#   corpus   the program's --check-types on a planted and an empty corpus;
#   package  the second opinion's round 2 plant (F10) as a built package through scripts/tv-check.sh.
# --deep adds: the corpus mode on an honest corpus and one with a renamed zero; every golden Types.lean (2,184) with a
# plant of the value in each that has a field and of the name in each that has a class (about 60 CPU seconds); the
# 25-class package built and validated, then with a nonzero field, twice (about 2 minutes); eleven more package plants
# and controls on the two-class package (about 2 minutes).
# No timed assertion. Needs bin/achates (built) and the checkout's lean/.lake (AchatesProof built).
set -u
deep=0
[ "${1:-}" = "--deep" ] && { deep=1; shift; }
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
here="$(cd "$(dirname "$0")" && pwd)"
export ACHATES_NO_REBUILD=1
# A caller's settings of the validation's seams and of the emitter are not this set's (the gate's steps export theirs).
unset TV_CLI TV_LAKE TV_CHECK_STATEMENTS TV_AUDIT_AXIOMS TV_CHECK_PROOF TV_VALIDATION TV_EXPECTED TV_BUILT TV_OUT TV_REPORTS TV_CACHE TV_DEP_ROOTS
unset ACHATES_CLI JOBS T7D_LIST
"$root/bin/achates" --version > /dev/null || { echo "M12-T7d review: FAIL bin/achates does not run" >&2; exit 1; }
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/m12-t7d-review.XXXXXX")"
echo "M12-T7d review evidence: $work"
fails=0
pass() { echo "PASS: $1"; }
fail() { echo "FAIL $1: $2"; fails=$((fails + 1)); }
wanted() { [ -z "${CASES:-}" ] || [[ " $CASES " == *" $1 "* ]]; }
T=$'\t'
goldens="$root/tests/fixtures/expected/lean"

# probe <name> <list> <expected.tsv>: every listed module through the branch's elaborateSource, judged against its line.
probe() {
  T7D_LIST="$2" bash "$root/scripts/lake.sh" --root "$root" -C "$root/lean" env lean "$here/tools/Probe.lean" > "$work/$1.out" 2>&1
  local rc=$?
  if [ $rc -ne 0 ] || ! grep -q '^probe: [1-9][0-9]* files$' "$work/$1.out"; then
    fail "$1" "the driver did not finish (exit $rc; see $work/$1.out)"; return 1
  fi
  if python3 "$here/tools/goldens.py" judge "$3" "$work/$1.out" > "$work/$1.judge" 2>&1; then
    pass "$1: $(tail -1 "$work/$1.judge")"
  else
    grep '^FAIL' "$work/$1.judge" | head -20
    fail "$1" "$(tail -1 "$work/$1.judge") (see $work/$1.judge)"
  fi
}

# emitted <name> <document>: $work/<name>.manifest.json and the emitter's package $work/<name>.
emitted() {
  "$root/bin/achates" check --out "$work/$1.manifest.json" "$2" > "$work/$1.check.log" 2>&1 &&
    "$root/bin/achates" lean --lean-dir "$root/lean" --manifest "$work/$1.manifest.json" --out "$work/$1" "$2" > "$work/$1.emit.log" 2>&1 ||
    { fail "$1" "the emitter wrote no package (see $work/$1.check.log, $work/$1.emit.log)"; return 1; }
}

# package <name> <plant> <base> <document> <want>: the emitter's package of <base> with the plant's edit of Types.lean,
# built as the worker builds it, then validated. <want> is `accepted <n>` (exit 0 and n validated) or a rule's name
# (exit 1 and a refusal by that rule).
package() {
  local name="$1" plant="$2" base="$3" doc="$4" want="$5" rc
  "$root/bin/achates" lean --lean-dir "$root/lean" --manifest "$work/$base.manifest.json" --out "$work/$name" "$doc" > "$work/$name.emit.log" 2>&1 &&
    python3 "$here/tools/cases.py" package "$plant" "$work/$name/Types.lean" >> "$work/$name.emit.log" 2>&1 ||
    { fail "$name" "the package was not written (see $work/$name.emit.log)"; return 1; }
  bash "$root/scripts/lake.sh" --root "$root" -C "$work/$name" build Types Consts Funs Ir Tv > "$work/$name.build.log" 2>&1 ||
    { fail "$name" "the package does not build, so the plant proves nothing (see $work/$name.build.log)"; return 1; }
  bash "$root/scripts/tv-check.sh" --package "$work/$name" --manifest "$work/$base.manifest.json" --ir "$doc" > "$work/$name.check.log" 2>&1
  rc=$?
  case "$want" in
    accepted\ *)
      if [ $rc -eq 0 ] && [ "$(tail -1 "$work/$name.check.log")" = "tv-check: ${want#accepted } accepted, ${want#accepted } validated, 0 uncovered" ]; then
        pass "$name: validated"
      else fail "$name" "an honest package is refused (exit $rc: $(grep -m1 '^refused' "$work/$name.check.log" | cut -c1-200))"; fi ;;
    *)
      if [ $rc -eq 1 ] && grep -q "^refused$T<package>$T$want$T" "$work/$name.check.log" && ! grep -q "^ok$T" "$work/$name.check.log"; then
        pass "$name: refused by $want"
      else fail "$name" "expected a refusal by $want (exit $rc: $(grep -m1 '^refused' "$work/$name.check.log" | cut -c1-200))"; fi ;;
  esac
}

# planned <name> <root> <every>: tools/goldens.py's reading of every Types.lean below <root> and its plants.
planned() {
  python3 "$here/tools/goldens.py" plan "$2" "$work/$1" "$3" > "$work/$1.plan" 2>&1 ||
    { fail "$1" "the set's own reading of the modules failed: $(tail -1 "$work/$1.plan" | cut -c1-300)"; return 1; }
  echo "$1: $(tail -1 "$work/$1.plan")"
}

small="$here/inputs/small.ir.json"; classes="$here/inputs/classes.ir.json"

if wanted source; then
  python3 "$here/tools/cases.py" write "$work/hand" > "$work/hand.plan" 2>&1 || fail hand "tools/cases.py failed (see $work/hand.plan)"
  # the emitter's own Types for 25 classes, read by tools/goldens.py as a golden is: admitted, and its two plants refused
  if emitted live "$classes"; then
    mkdir -p "$work/live-types/pkg" && cp "$work/live/Types.lean" "$work/live-types/pkg/Types.lean"
    want="$(python3 -c 'import json,sys; print(sum(1 for c in json.load(open(sys.argv[1]))["classes"] if not c.get("sealed")))' "$classes")"
    if planned live-plan "$work/live-types" 1 && grep -q ": 1 files read, 1 hold a zero value, $want zero definitions" "$work/live-plan.plan"; then
      :
    else fail live "the emitter's Types does not hold one zero for each of the $want classes of the document"; fi
  fi
  planned sample "$goldens" 16
  cat "$work/hand/list" "$work/live-plan/golden.list" "$work/sample/golden.list" > "$work/source.list" 2> /dev/null
  cat "$work/hand/expected.tsv" "$work/live-plan/expected.tsv" "$work/sample/expected.tsv" > "$work/source.expected" 2> /dev/null
  probe source "$work/source.list" "$work/source.expected"
fi

if wanted corpus; then
  # the program's corpus mode, the command of the request's item 3: an honest corpus, a planted one, an empty one
  python3 "$here/tools/cases.py" write "$work/corpus-cases" > /dev/null 2>&1
  mkdir -p "$work/corpus/honest/a/b" "$work/corpus/planted/a" "$work/corpus/planted/z/y" "$work/corpus/empty/a" "$work/corpus/renamed/a"
  cp "$work/corpus-cases/h-base.lean" "$work/corpus/honest/a/b/Types.lean"; cp "$work/corpus-cases/h-all-kinds.lean" "$work/corpus/honest/a/Types.lean"
  cp "$work/corpus-cases/h-base.lean" "$work/corpus/planted/a/Types.lean"; cp "$work/corpus-cases/p-nonzero-37.lean" "$work/corpus/planted/z/y/Types.lean"
  cp "$work/corpus-cases/p-nonzero-37.lean" "$work/corpus/empty/a/Other.lean"; cp "$work/corpus-cases/p-renamed.lean" "$work/corpus/renamed/a/Types.lean"
  corpus() {
    bash "$root/scripts/lake.sh" --root "$root" -C "$root/lean" env lean --run "$root/lean/AchatesProof/TvCheck/Main.lean" \
      --check-types "$work/corpus/$1" > "$work/corpus-$1.log" 2>&1
    local rc=$?
    if [ "$2" = ok ]; then
      [ $rc -eq 0 ] && grep -q "^tv-check types: $3\$" "$work/corpus-$1.log" && pass "corpus-$1: $3" ||
        fail "corpus-$1" "expected exit 0 and '$3' (exit $rc; see $work/corpus-$1.log)"
    else
      [ $rc -eq 1 ] && grep -q "$3" "$work/corpus-$1.log" && ! grep -q '^tv-check types:' "$work/corpus-$1.log" && pass "corpus-$1: exit 1, $3" ||
        fail "corpus-$1" "expected exit 1 and '$3' (exit $rc; see $work/corpus-$1.log)"
    fi
  }
  corpus planted no "refused$T<package>${T}types.zero$T"
  corpus empty no "no Types.lean files"
  if [ $deep -eq 1 ]; then
    corpus honest ok "2 files, 4 zero values admitted"
    corpus renamed no "refused$T<package>${T}types.command$T"
  fi
fi

if wanted package && emitted small "$small"; then
  package class-value class-value small "$small" types.command
fi

if [ $deep -eq 1 ]; then
  if wanted goldens && planned all "$goldens" 1; then
    grep -q '^goldens: 2184 files read, 566 hold a zero value, 971 zero definitions' "$work/all.plan" ||
      echo "note: the goldens are no longer the 2,184 files, 566 with a zero value, 971 definitions of the task's entry"
    probe goldens "$work/all/golden.list" "$work/all/expected.tsv"
  fi
  if wanted live && emitted live-doc "$classes"; then
    package live honest live-doc "$classes" "accepted 26"
    package live-nonzero live-nonzero live-doc "$classes" types.zero
    package live-nonzero-array live-nonzero-array live-doc "$classes" types.zero
  fi
  if wanted plants && { [ -f "$work/small.manifest.json" ] || emitted small "$small"; }; then
    package honest honest small "$small" "accepted 1"
    package twin twin small "$small" "accepted 1"
    package twin-nonzero twin-nonzero small "$small" types.zero
    package nonzero-wide nonzero-wide small "$small" types.zero
    package modulo-value modulo-value small "$small" types.zero
    package nonzero-next nonzero-next small "$small" types.zero
    package module-doc module-doc small "$small" types.command
    package renamed renamed small "$small" types.command
    package below-twin below-twin small "$small" "accepted 1"
    package below below small "$small" types.zero
    # stale: the package built with a nonzero zero, its Types.lean then put back as the emitter wrote it, nothing rebuilt.
    # The source is the honest one and is admitted; the module that the theorems import is not the one it describes, and
    # the comparison of the reconstruction with the package (compareTypes) is what refuses it.
    if [ -f "$work/nonzero-wide/.lake/build/lib/lean/Types.olean" ] && [ -f "$work/honest/Types.lean" ]; then
      cp "$work/honest/Types.lean" "$work/nonzero-wide/Types.lean"
      bash "$root/scripts/tv-check.sh" --package "$work/nonzero-wide" --manifest "$work/small.manifest.json" --ir "$small" > "$work/stale.check.log" 2>&1
      rc=$?
      if [ $rc -eq 1 ] && grep -q "^refused$T<package>${T}types.term$T" "$work/stale.check.log" && ! grep -q "^ok$T" "$work/stale.check.log"; then
        pass "stale: refused by types.term"
      else fail stale "expected a refusal by types.term (exit $rc: $(grep -m1 '^refused' "$work/stale.check.log" | cut -c1-200))"; fi
    else fail stale "the nonzero package or the honest one is missing"; fi
  fi
fi

if [ $fails -ne 0 ]; then echo "M12-T7d review: $fails FAILED (evidence: $work)"; exit 1; fi
echo "M12-T7d review: ok"

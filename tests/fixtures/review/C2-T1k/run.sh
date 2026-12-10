#!/usr/bin/env bash
# C2-T1k review (docs/reviews/C2-T1k.md): the validation check's reading of a manifest's rows, lean/AchatesProof/TvCheck/Input.lean
# (`readMethods`), after decision "C2-T1i": the id's character test moved behind the skip of a REJECTED row.
# The property: the check reads a manifest as the spec says and accepts a theorem only for a method it reads. A row it reads
# (ACCEPTED, or any status that is neither ACCEPTED nor REJECTED) with a character of U+0000 to U+001F, U+007F to U+009F, U+2028
# or U+2029 in its id still refuses at input.schema; a row whose status is exactly REJECTED is skipped whatever its id and yields
# no method; the duplicate test still reads every row's id; the refusal lines keep their forms.
#   run.sh [--deep] [<repo root>]
# Part 1, the reader: tools/ReadProbe.lean calls the check's own `readJson` and `readMethods` on the manifests that tools/cases.py
# writes (218 cases), and cases.py judges each line against the line the spec gives (expected/reader.tsv is that list). The same
# probe then runs on planted readers (the reader's text with one change, compiled as a module of its own; the checkout's
# build is not touched): each plant must be shown by the cases named for it. The gate's part runs two plants (main's reader before
# the change, and the reader with no character test); --deep runs all of them, and runs the check's own self-test block
# (the last `#eval` of lean/AchatesProof/TvCheck/InputTests.lean) on the plants that decision "C2-T1i" item 2 (b) names.
# Part 2, end to end: a real package (`bin/achates check` and `bin/achates lean` write it from inputs/mixed.ir.json, scripts/lake.sh
# builds it) with one accepted method and one rejected method whose name holds U+0085, checked by the check's command line under
# manifests that tools/packages.py makes. The gate's part: the honest package validates, and the same package whose accepted row
# is marked REJECTED is refused (its theorem is no method's). --deep: every case of packages.py, with the two hand-made edge
# packages (the accepted id with U+009F refuses; with U+00A0, the next character, it validates under its exact bytes), and the
# honest package with U+0080, U+009F, U+2028 or U+2029 in the rejected method's name.
# No timed assertion. The gate's part is about 30 CPU seconds; --deep about 5 minutes.
# Needs bin/achates (built) and the checkout's lean/.lake (AchatesProof built).
set -u
deep=0
[ "${1:-}" = "--deep" ] && { deep=1; shift; }
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
here="$(cd "$(dirname "$0")" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
export ACHATES_NO_REBUILD=1
"$root/bin/achates" --version > /dev/null || { echo "C2-T1k review: FAIL bin/achates does not run" >&2; exit 1; }
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/c2-t1k-review.XXXXXX")"
echo "C2-T1k review evidence: $work"
fails=0
pass() { echo "PASS: $1"; }
fail() { echo "FAIL $1: $2"; fails=$((fails + 1)); }
input="$root/lean/AchatesProof/TvCheck/Input.lean"
tests="$root/lean/AchatesProof/TvCheck/InputTests.lean"
# lean_at <LEAN_PATH addition> <arguments>: the toolchain's `lean` in the checkout's environment.
lean_at() {
  local extra="$1"; shift
  ( cd "$root" && LEAN_PATH="$extra" bash scripts/lake.sh --root "$root" -C "$root/lean" env lean "$@" )
}

# ---- Part 1: the reader.
python3 "$here/tools/cases.py" expected > "$work/reader.expected"
cmp -s "$work/reader.expected" "$here/expected/reader.tsv" && pass "expected/reader.tsv is the list tools/cases.py computes" ||
  fail expected "expected/reader.tsv differs from what tools/cases.py computes"
python3 "$here/tools/cases.py" write "$work/reader" || { echo "C2-T1k review: FAIL the cases were not written" >&2; exit 1; }
if lean_at "" --run "$here/tools/ReadProbe.lean" "$work/reader" > "$work/reader.out" 2> "$work/reader.err"; then
  python3 "$here/tools/cases.py" judge "$work/reader.out" > "$work/reader.judge"; rc=$?
  grep '^FAIL' "$work/reader.judge"
  [ "$rc" = 0 ] && pass "$(tail -1 "$work/reader.judge")" || fail reader "$(tail -1 "$work/reader.judge")"
else
  fail reader "the probe did not run (see $work/reader.err)"
fi

block="$(grep -n '^#eval show IO Unit from do$' "$tests" | tail -1 | cut -d: -f1)"
# planted <name> <cases that must show it>: the reader with one change, as the module Planted.Input, under the probe.
planted() {
  local name="$1" shows="$2" d="$work/plant-$1"
  mkdir -p "$d/src/Planted" "$d/out/Planted"
  python3 "$here/tools/cases.py" plant "$name" "$input" "$d/src/Planted/Input.lean" 2> "$d/plant.err" ||
    { fail "plant $name" "$(cat "$d/plant.err")"; return; }
  lean_at "" -R "$d/src" -o "$d/out/Planted/Input.olean" "$d/src/Planted/Input.lean" > "$d/compile.log" 2>&1 ||
    { fail "plant $name" "the planted reader does not compile (see $d/compile.log)"; return; }
  sed 's/^import AchatesProof\.TvCheck\.Input$/import Planted.Input/' "$here/tools/ReadProbe.lean" > "$d/ReadProbe.lean"
  grep -q '^import Planted\.Input$' "$d/ReadProbe.lean" || { fail "plant $name" "the probe's import line was not found"; return; }
  lean_at "$d/out" --run "$d/ReadProbe.lean" "$work/reader" > "$d/reader.out" 2> "$d/reader.err" ||
    { fail "plant $name" "the probe did not run on the planted reader (see $d/reader.err)"; return; }
  if [ "$name" = honest ]; then
    python3 "$here/tools/cases.py" judge "$d/reader.out" > "$d/judge" && pass "control: the reader's own text as the module Planted.Input gives every expected line" ||
      fail "plant honest" "the unplanted copy differs: $(tail -1 "$d/judge")"
  else
    # shellcheck disable=SC2086
    local said; said="$(python3 "$here/tools/cases.py" killed "$d/reader.out" $shows)" && pass "plant $name: $said" ||
      fail "plant $name" "$said"
  fi
  [ "$deep" = 1 ] || return 0
  # The check's own self-test block on the same module: it must pass on the control and fail on the plants item 2 (b) names.
  [ -n "$block" ] && tail -n +"$block" "$tests" | grep -q readMethods ||
    { fail "self-test $name" "the self-test's reader block was not found in InputTests.lean"; return; }
  { printf 'import Planted.Input\nopen AchatesProof.TvCheck\n'; tail -n +"$block" "$tests"; } > "$d/SelfBlock.lean"
  lean_at "$d/out" "$d/SelfBlock.lean" > "$d/self.log" 2>&1; rc=$?
  case "$name" in
    honest) [ "$rc" = 0 ] && pass "control: the check's self-test block passes on the unplanted copy" ||
              fail "self-test honest" "the block fails on the reader's own text (see $d/self.log)" ;;
    old-order|no-guard|guard-after-status|skip-before-duplicate|rejected-id-not-kept)
            [ "$rc" != 0 ] && grep -q 'error' "$d/self.log" && pass "the check's self-test block fails on plant $name" ||
              fail "self-test $name" "the check's own self-test passes on this plant (decision C2-T1i, item 2 (b))" ;;
    *)      echo "note: the check's self-test block $([ "$rc" = 0 ] && echo passes || echo fails) on plant $name (not one of item 2 (b)'s; part 1's cases show it)" ;;
  esac
}
while IFS=$'\t' read -r name shows; do
  [ "$deep" = 1 ] || case "$name" in honest|old-order|no-guard) ;; *) continue ;; esac
  planted "$name" "$shows"
done < <(python3 "$here/tools/cases.py" plants)

# ---- Part 2: end to end.
build() {
  bash "$root/scripts/lake.sh" --root "$root" -C "$1" build Types Consts Funs Ir Tv > "$1.build.log" 2>&1
}
cp "$here/inputs/mixed.ir.json" "$work/mixed.ir.json"
ready=1
"$root/bin/achates" check --out "$work/mixed.manifest.json" "$work/mixed.ir.json" > "$work/mixed.check.log" 2>&1 ||
  { fail mixed "achates check gives the honest document no manifest (see $work/mixed.check.log)"; ready=0; }
if [ "$ready" = 1 ]; then
  # The honest manifest is the shape the review is about: one ACCEPTED row, one REJECTED row whose id holds U+0085.
  python3 - "$work/mixed.manifest.json" <<'PY' || { fail mixed "the tool's manifest is not one accepted method and one rejected method with U+0085 in its id"; ready=0; }
import json, sys
rows = json.load(open(sys.argv[1], encoding="utf-8"))["methods"]
sys.exit(0 if sorted((r["id"], r["status"]) for r in rows) == [("rv.Nel#h\u0085(I)I", "REJECTED"), ("rv.Plant#value(I)I", "ACCEPTED")] else 1)
PY
fi
if [ "$ready" = 1 ]; then
  "$root/bin/achates" lean --lean-dir "$root/lean" --manifest "$work/mixed.manifest.json" --out "$work/mixed" "$work/mixed.ir.json" > "$work/mixed.lean.log" 2>&1 &&
    build "$work/mixed" || { fail mixed "the honest package was not written and built (see $work/mixed.lean.log, $work/mixed.build.log)"; ready=0; }
fi
if [ "$ready" = 1 ] && [ "$deep" = 1 ]; then
  for tag in 9f a0; do
    python3 "$here/tools/packages.py" edge "$tag" "$work" && build "$work/edge-$tag" ||
      { fail "edge-$tag" "the hand-made package was not written and built (see $work/edge-$tag.build.log)"; ready=0; }
  done
fi
if [ "$ready" = 1 ] && [ "$deep" = 1 ]; then
  # The honest package again, the rejected method's name with another character of the ranges: the tool writes all of it.
  for hex in 0080 009f 2028 2029; do
    python3 "$here/tools/packages.py" document "$hex" "$work" &&
      "$root/bin/achates" check --out "$work/honest-$hex.manifest.json" "$work/honest-$hex.ir.json" > "$work/honest-$hex.check.log" 2>&1 &&
      "$root/bin/achates" lean --lean-dir "$root/lean" --manifest "$work/honest-$hex.manifest.json" --out "$work/honest-$hex" "$work/honest-$hex.ir.json" > "$work/honest-$hex.lean.log" 2>&1 &&
      build "$work/honest-$hex" || { fail "honest-$hex" "the tool did not write and build the package (see $work/honest-$hex.*.log)"; ready=0; }
  done
fi
if [ "$ready" = 1 ]; then
  while IFS= read -r name; do
    IFS=$'\t' read -r package ir < <(python3 "$here/tools/packages.py" make "$name" "$work")
    ( cd "$root" && bash scripts/lake.sh --root "$root" -C "$root/lean" env lean --run "$root/lean/AchatesProof/TvCheck/Main.lean" \
        --package "$package" --manifest "$work/$name.manifest.json" --ir "$ir" ) > "$work/$name.out" 2> "$work/$name.err"
    echo $? > "$work/$name.status"
    python3 "$here/tools/packages.py" judge "$name" "$work" || fails=$((fails + 1))
  done < <(python3 "$here/tools/packages.py" list $([ "$deep" = 1 ] || echo --gate))
fi

if [ "$fails" = 0 ]; then echo "C2-T1k review: ok"; else echo "C2-T1k review: $fails FAILED"; exit 1; fi

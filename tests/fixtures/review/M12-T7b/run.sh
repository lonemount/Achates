#!/usr/bin/env bash
# M12-T7b round 1 (docs/reviews/M12-T7b.md): the validation check's Lean program, lean/AchatesProof/TvCheck/.
# The property: a theorem is validated only when it is the method's (the methods from the manifest's ACCEPTED entries; the
# statement built from the manifest, the IR file and the library and compared as kernel terms; Ir.doc equal to the term of the
# IR file; the interpretation the library's and what Types declares by its two commands; the three standard axioms only; a
# missing, empty, swapped or extra theorem refused), and a package that `achates lean` writes is not refused for what it is.
#   run.sh [--deep] [<repo root>]
#   CASES="<name> ..." run.sh --deep     only the named cases of the deep part (a reviewer's rerun of some; the gate sets nothing)
# Every case is a real package: `bin/achates lean` writes it, tools/plants.py edits it, scripts/lake.sh builds it, and the
# check runs on it by the review request's command line (the checkout's environment). A plant passes when the check exits 1
# with a `refused` line and no `ok` line (and, for a round-1 plant, the rule the request names); an honest form passes when the
# check exits 0 with the summary that its manifest and its Tv records give. The set fails on any FAIL line.
# No timed assertion. One run of the check is about 27 CPU seconds (its second stage), so the gate's part is one case, the
# finding that validates a false theorem (F1); --deep runs every case (about 25 runs).
# Needs bin/achates (built) and the checkout's lean/.lake (AchatesProof built, and Conformance.Main, which the gate builds).
set -u
deep=0
[ "${1:-}" = "--deep" ] && { deep=1; shift; }
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
here="$(cd "$(dirname "$0")" && pwd)"
export ACHATES_NO_REBUILD=1
"$root/bin/achates" --version > /dev/null || { echo "M12-T7b review: FAIL bin/achates does not run" >&2; exit 1; }
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/m12-t7b-review.XXXXXX")"
echo "M12-T7b review evidence: $work"
fails=0
pass() { echo "PASS: $1"; }
fail() { echo "FAIL $1: $2"; fails=$((fails + 1)); }
exp="$root/tests/fixtures/expected"

cp "$here/inputs/plant.ir.json" "$work/plant.ir.json"
"$root/bin/achates" check --out "$work/plant.manifest.json" "$work/plant.ir.json" > "$work/check.log" 2>&1 ||
  { echo "M12-T7b review: FAIL achates check on the plant document (see $work/check.log)" >&2; exit 1; }

# build <dir>: the package's five modules, as the suite's worker builds them.
build() {
  bash "$root/scripts/lake.sh" --root "$root" -C "$1" build Types Consts Funs Ir Tv > "$1.build.log" 2>&1
}
# check <tag> <package> <manifest> <ir>: the review request's line; stdout, stderr and the exit status under $work.
check() {
  ( cd "$root" && bash scripts/lake.sh --root "$root" -C "$root/lean" env lean --run "$root/lean/AchatesProof/TvCheck/Main.lean" \
      --package "$2" --manifest "$3" --ir "$4" ) > "$work/$1.out" 2> "$work/$1.err"
  echo $? > "$work/$1.status"
}
rule_of() { grep -m1 -v $'\tstage[12]\\.run\t' "$work/$1.err" | cut -f3; }

# formed <name>: the plant's package, written and built. A plant that does not build shows nothing.
formed() {
  python3 "$here/tools/plants.py" make "$root" "$work" "$1" > "$work/$1.make.log" 2>&1 || { fail "$1" "the plant was not written (see $work/$1.make.log)"; return 1; }
  build "$work/$1" || { fail "$1" "the plant does not build (see $work/$1.build.log)"; return 1; }
}
# refused <name> <what> [<rule>]: the check on the plant exits 1, prints no ok line, and names a rule (the given one, if any).
refused() {
  local name="$1" what="$2" want="${3:-}" mf="$work/plant.manifest.json" status rule
  [ -f "$work/$name.manifest.json" ] && mf="$work/$name.manifest.json"
  check "$name" "$work/$name" "$mf" "$work/plant.ir.json"
  status="$(cat "$work/$name.status")"; rule="$(rule_of "$name")"
  if [ "$status" != 1 ] || grep -q $'^ok\t' "$work/$name.out" || ! grep -q $'^refused\t' "$work/$name.err"; then
    fail "$name" "$what: the check exits $status and prints: $(tr '\n' '|' < "$work/$name.out")"
  elif [ -n "$want" ] && [ "$rule" != "$want" ]; then
    fail "$name" "$what: refused by $rule, the request names $want"
  else
    pass "$name: $what: refused by $rule"
  fi
}
# accepted <name> <what> <package> <manifest> <ir>: exit 0 and the summary of the manifest and the package's Tv records.
accepted() {
  local name="$1" what="$2" want status
  want="$(python3 "$here/tools/plants.py" expect "$4" "$3/Tv.lean")"
  check "$name" "$3" "$4" "$5"
  status="$(cat "$work/$name.status")"
  if [ "$status" = 0 ] && [ "$(tail -n 1 "$work/$name.out")" = "$want" ]; then
    pass "$name: $what: $want"
  else
    fail "$name" "$what: wanted exit 0 and '$want'; the check exits $status: $(tr '\n' '|' < "$work/$name.err" | cut -c1-400)"
  fi
}
wanted() { [ -z "${CASES:-}" ] || [[ " $CASES " == *" $1 "* ]]; }
plant() { wanted "$1" || return 0; formed "$1" && refused "$@"; }
honest() { wanted "$1" || return 0; formed "$1" && accepted "$1" "$2" "$work/$1" "$work/plant.manifest.json" "$work/plant.ir.json"; }
# golden <name> <what> <rel>: the package that `achates lean` writes for a golden document and manifest, unedited.
golden() {
  local name="$1" what="$2" ir="$exp/ir/$3.ir.json" mf="$exp/manifest/$3.manifest.json"
  wanted "$name" || return 0
  "$root/bin/achates" lean --lean-dir "$root/lean" --manifest "$mf" --out "$work/$name" "$ir" > "$work/$name.make.log" 2>&1 ||
    { fail "$name" "achates lean failed (see $work/$name.make.log)"; return; }
  build "$work/$name" || { fail "$name" "the package does not build (see $work/$name.build.log)"; return; }
  accepted "$name" "$what" "$work/$name" "$mf" "$ir"
}

# F1. The library's build holds Conformance/Main.olean; the package has a module of that name, with an axiom of False under
# the name of a definition there, and the theorem of a function that returns 1 (the IR returns 0) is proved from it.
lib="$root/lean/.lake/build/lib/lean"
if ! wanted shadow; then :
elif [ ! -f "$lib/Conformance/Main.olean" ]; then
  fail shadow "the library's build has no Conformance/Main.olean (the gate's lake step builds it)"
elif formed shadow; then
  if [ -f "$work/shadow/.lake/build/lib/lean/Conformance/Main.olean" ]; then
    refused shadow "F1: a false theorem, proved from an axiom in a module that the check reads from the library's build"
  else
    fail shadow "the plant's own Conformance/Main.olean was not built"
  fi
fi

if [ "$deep" = 1 ]; then
  honest honest "the package as written"
  honest helper "F1's twin: a module of the package's own, imported and used by Tv"

  # F2 and F6: packages as the emitter writes them.
  golden zero "F2: a class, with the zero value that the emitter writes in Types" javac/java/ownership/OwnArgsDisjoint
  golden flags "F2: a class with unsigned fields, the flags as the emitter spells them" kotlinc/kotlin/spec/KtUnsignedTypes
  golden record "F6: an id that holds a forbidden word, its record as the emitter writes it" javac/java/spec/NamesSorryMethod

  plant extra "F3: a second Sem.tv theorem in Tv, about a function of no manifest entry, from an axiom"
  plant misdef "F4: a definition of type Sem.tv in another module"
  plant misaxiom "F4: an axiom of type Sem.tv in another module"
  plant mismdata "F4: a theorem of type Sem.tv under mdata (no_index) in another module"
  plant misforall "F4: a theorem with a parameter and conclusion Sem.tv in another module"
  plant misalias "F4: a theorem whose type is a reducible name of a Sem.tv statement, in another module"
  plant alias "F5: a Sem.Abs instance in Funs under a reducible name of the class"

  # Round 1's plants and the entry's, each by the rule the request names.
  plant swap "P1, binding: the theorem is about another function" statement.term
  plant instance "P2: a Sem.Abs instance in Funs" instance.module
  plant bvdecide "P4: bv_decide in the proof" axioms.standard
  plant native "native: native_decide in the proof" axioms.standard
  plant sorry "a proof by sorry" axioms.standard
  plant missing "missing: no theorem" theorem.missing
  plant empty "empty: no theorem and no entry" theorem.missing
  plant manifest "manifest: the manifest names another function" theorem.missing
  plant words "the manifest's words differ" statement.term
  plant writes "the manifest's writes differ" statement.term
  plant doc "F1 (d): the package's document differs from the IR file's" ir.term
  if wanted typesolean && formed typesolean; then
    python3 "$here/tools/plants.py" trim "$work" typesolean
    refused typesolean "the Types product holds a class that Types.lean does not" types.term
  fi
fi

if [ "$fails" -gt 0 ]; then echo "M12-T7b review: $fails FAIL"; exit 1; fi
echo "M12-T7b review: ok"

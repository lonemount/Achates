#!/usr/bin/env bash
# Reviewer fixtures for M12-T9 (the kernel replay's design, docs/notes/m12-t9.md; step 0). Usage, from anywhere:
#   tests/fixtures/review/M12-T9/run.sh [--deep] [<repo root>]     (default: the current directory)
# The build's cases (the review of the branch's diff) are in build-cases.sh, sourced at the end; --deep adds its
# deep part (by hand, about 20 CPU minutes; the gate runs the script without it).
# Exit 0 when all checks pass. The gate runs this script (scripts/gate.sh, review_fixtures). Needs lake and the
# built AchatesProof library (the script builds it). Not a timed set: no check has a wall-clock limit.
# What the build holds when the set starts decides no check (M12-S7). The gate runs `make proofs` beside this set,
# and Lake removes a stale module's product before it compiles the module again: a gate found the nine models'
# `Funs` and `Tv` files gone while that step was making them. The gate's part needs the library alone, which this
# script builds; of the build's other files it reads the ones that are there (each is whole: the toolchain puts a
# product in place by a rename; one that is gone between the listing and the read is skipped, tools/Round3.lean),
# and it reads the suite's models from their sources. The deep part builds the suite before it reads it
# (build-cases.sh, `B-suite-build`).
#
# The property under review (the request): a declaration that `lake build` accepts and that keeps itself from the
# kernel's real check — here, a *safe* declaration whose cached expression metadata was forged at the package's own
# build time by compiled code (`unsafe` + `@[implemented_by]` + `unsafeCast`) — must be refused on every route the
# validation check runs. The M12-T9 design (note sections 0, 2 and 8.4) relies on the kernel replay to catch every
# such declaration. This set shows the design as written does not:
#
#   F1  tools/ForgeP.lean is a package-shaped module (imports only the admitted root AchatesProof) that stores a
#       safe def `ForgeP.U : Type u` (type-in-type, unsound) whose stored type is a literal Expr with a forged
#       metadata word. `U` rests on no unsafe/partial constant, so the replay's unsafe-skip guard never fires.
#       (a) `lake build` ACCEPTS the module (an .olean is produced).
#       (b) The toolchain's own `Lean.Kernel.Environment.replay` (tools/Replay.lean), with base AchatesProof (the
#           design's L), ACCEPTS `ForgeP.U` — the kernel trusts the forged cached metadata, so the replay, the
#           design's sole defense on the package route, does not catch it.
#       (c) The library source scan (scripts/scan_sources.lean / AchatesProof.Scan) REFUSES the module on its
#           `unsafe`/`@[implemented_by]` kind rule. The scan is the defense the design omits from the package
#           route (make proofs' step-3 --scan does not run there; the deep worker and scripts/tv-check.sh run
#           check_statements + check-proof-statements --decide, not --scan, and import the package's oleans).
#
# Round 2 (the design's section 11: a decoder rebuilds every package constant; base modules are imported). The
# checks F2 to F7 read tools/Round2.lean's lines; README.md says what each shows and docs/reviews/M12-T9.md gives
# the findings and their repairs. F1's three checks stay: they are the facts the `forge` plant rests on.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
deep=0
[ "${1:-}" = --deep ] && { deep=1; shift; }
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; }
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/olean"

# The library is the replay base (AchatesProof) and holds the scan's allow-list (AchatesProof.Scan).
if ! bash "$root/scripts/lake.sh" --root "$root" build AchatesProof > "$tmp/build-lib.txt" 2>&1; then
  echo "M12-T9 review: FAIL lake build AchatesProof" >&2; sed -n '1,40p' "$tmp/build-lib.txt" >&2; exit 1
fi

# (a) lake build accepts the forged module.
if bash "$root/scripts/lake.sh" --root "$root" env lean -R "$here/tools" -o "$tmp/olean/ForgeP.olean" \
     "$here/tools/ForgeP.lean" > "$tmp/forge-build.txt" 2>&1 && [ -s "$tmp/olean/ForgeP.olean" ]; then
  ok "F1(a) lake build accepts the forged package module"
else
  fail "F1(a) the forged module did not build:"; sed -n '1,20p' "$tmp/forge-build.txt" | sed 's/^/       /'
fi

# (b) the toolchain replay accepts the forged safe declaration.
if [ -s "$tmp/olean/ForgeP.olean" ]; then
  LEAN_PATH="$tmp/olean" bash "$root/scripts/lake.sh" --root "$root" env lean --run "$here/tools/Replay.lean" \
    > "$tmp/replay.txt" 2>&1
  if grep -qx "REPLAY-ACCEPTED" "$tmp/replay.txt"; then
    ok "F1(b) the kernel replay accepts ForgeP.U (the design's defense does not catch it)"
  else
    fail "F1(b) expected the replay to accept ForgeP.U, got:"; sed -n '1,8p' "$tmp/replay.txt" | sed 's/^/       /'
  fi
else
  fail "F1(b) skipped: no forged olean"
fi

# (c) the library source scan refuses the forged module source (the defense the package route omits).
printf 'ForgeP\t%s\n' "$here/tools/ForgeP.lean" \
  | bash "$root/scripts/lake.sh" --root "$root" env lean --run "$root/scripts/scan_sources.lean" \
      --root "$root" --script "$root/scripts/scan_sources.lean" > "$tmp/scan.out" 2> "$tmp/scan.err"
scan_rc=$?
if [ "$scan_rc" = 1 ] && grep -q 'Lean.Parser.Command.unsafe outside admittedKinds' "$tmp/scan.err"; then
  ok "F1(c) the source scan refuses the forged module (kind rule: unsafe/@[implemented_by])"
else
  fail "F1(c) expected the scan to refuse (exit 1, unsafe kind), got exit $scan_rc:"
  sed -n '1,8p' "$tmp/scan.err" | sed 's/^/       /'
fi

# Round 2. A package module compiled by the pinned `lean` whose import's root is `Lean` and whose file is the
# package's ForgeP.olean; then the driver.
mkdir -p "$tmp/src"
printf 'import Lean.«%s/olean/ForgeP»\ndef W.{u} : Type u := ForgeP.U.{0}\n' "$tmp" > "$tmp/src/EscTv.lean"
if [ -s "$tmp/olean/ForgeP.olean" ] && bash "$root/scripts/lake.sh" --root "$root" env lean -R "$tmp/src" \
     -o "$tmp/olean/EscTv.olean" "$tmp/src/EscTv.lean" > "$tmp/esc-build.txt" 2>&1 && [ -s "$tmp/olean/EscTv.olean" ]; then
  ok "F2(a) the pinned lean compiles a package module that imports Lean.«<package directory>/ForgeP»"
  bash "$root/scripts/lake.sh" --root "$root" env lean --run "$here/tools/Round2.lean" \
    "$root/lean/.lake/build/lib/lean" "$tmp/olean" > "$tmp/r2.txt" 2>&1
  r2_rc=$?
  has() { grep -qxF -- "$1" "$tmp/r2.txt"; }
  want() { # want <label> <line>...: every line is in the driver's output
    local label="$1" l; shift
    for l in "$@"; do
      if ! has "$l"; then fail "$label: missing line: $l"; sed -n '1,16p' "$tmp/r2.txt" | cut -c1-200 | sed 's/^/       /'; return; fi
    done
    ok "$label"
  }
  [ "$r2_rc" = 0 ] || fail "the round 2 driver exited $r2_rc"
  want "F2(b) by the toolchain's rule the import's root is the toolchain's, and its file is the package's (three name forms)" \
    "F2 form abs: root-entry toolchain; file-under-that-entry false; file-in-package true" \
    "F2 form absroot: root-entry toolchain; file-under-that-entry false; file-in-package true" \
    "F2 form dots: root-entry toolchain; file-under-that-entry false; file-in-package true"
  want "F2(c) imported as a base module it keeps its forged word, and the replay accepts W (refused when ForgeP is decoded)" \
    "F2 forged-word-kept: true" "F2 replay (ForgeP a base module, W decoded): ACCEPTED" \
    "F2 control (ForgeP decoded, W decoded): REFUSED"
  want "F3 the suite mode's view of a file (decoded) accepts it; the word the import keeps is not the decoded one" \
    "F3 suite-mode view (the file decoded, replayed): ACCEPTED" "F3 imported word equals decoded word: false"
  want "F4 the replay returns for a quotInfo of any name and type and for an inductive absent from its own block, and its result lacks each" \
    "F4 quotInfo Fake.q : False: ACCEPTED; in R: false" "F4 inductive absent from its own all: ACCEPTED and not in R: true"
  # Round 3 corrected this check: round 2's driver compared `ConstantInfo.value?`, which is `none` for a theorem,
  # so "equal value" was vacuous. What holds of every copy is the statement; the values differ in some (R3-dup).
  dup_line="$(grep '^F5 copies beyond the first of a name that two checkout modules of L declare: ' "$tmp/r2.txt")"
  dups="$(printf '%s\n' "$dup_line" | sed -n 's/^F5 copies beyond the first[^:]*: \([0-9]*\); theorems with equal level parameters and type: \([0-9]*\); .*: \([0-9]*\)$/\1 \2 \3/p')"
  set -- $dups
  if [ "$#" = 3 ] && [ "$1" -ge 1 ] && [ "$1" = "$2" ]; then
    ok "F5 every name that two modules of the library build declare is one theorem statement more than once ($1 copies beyond the first; $3 with the first copy's value)"
  else
    fail "F5 expected every duplicate name to be a theorem with equal level parameters and type, got: $dup_line"
  fi
  want "F6 a module compiled under a build directory is not on SL (the suite-mode self-tests' plants)" \
    "F6 module of the package directory found under SL: false"
  want "F7 a declaration name with a line break puts an ok line into the replay's message" \
    "F7 a line of the replay's message is an ok line for a method: true"
else
  fail "F2(a) the escaping package module did not build:"; sed -n '1,12p' "$tmp/esc-build.txt" | cut -c1-200 | sed 's/^/       /'
fi

# Round 3 (the design's section 12). tools/Round3.lean prints the facts that its rules rest on; each check below
# passes on the design as written (docs/reviews/M12-T9.md, "Round 3"). The driver's --deep and --deep-all runs
# (12.3, 12.5 and 12.6 on the honest library and on every module of the replay's inputs) are run by hand, not here.
# The driver's roots are the modules that step 5a of scripts/proofs.sh gives the product's replay, read as that
# step reads them (scripts/proof-suite.sh: the suite's modules, then the library's). R3-dup reads the replay's
# inputs, those roots and what they import of the checkout's build, and no other file of the build.
r3_roots="$( . "$root/scripts/proof-suite.sh" && suite_modules "$root" && lean_modules "$root" AchatesProof )" \
  || fail "scripts/proof-suite.sh refused the suite or the library: no roots for the round 3 driver"
mapfile -t r3_roots < <(printf '%s\n' "$r3_roots" | sed '/^$/d')
bash "$root/scripts/lake.sh" --root "$root" env lean --run "$here/tools/Round3.lean" \
  "$root/lean/.lake/build/lib/lean" "$root/lean" "${r3_roots[@]}" > "$tmp/r3.txt" 2>&1
r3_rc=$?
[ "$r3_rc" = 0 ] || { fail "the round 3 driver exited $r3_rc"; sed -n '1,12p' "$tmp/r3.txt" | cut -c1-200 | sed 's/^/       /'; }
has3() { grep -qxF -- "$1" "$tmp/r3.txt"; }
want3() { # want3 <label> <line>...: every line is in the round 3 driver's output
  local label="$1" l; shift
  for l in "$@"; do
    if ! has3 "$l"; then fail "$label: missing line: $l"; grep -a '^R3' "$tmp/r3.txt" | cut -c1-240 | sed 's/^/       /'; return; fi
  done
  ok "$label"
}
num3() { # num3 <line prefix> <text before the number>: the number that follows the text on the line
  grep -a "^$1" "$tmp/r3.txt" | sed -n "s/.*$2\([0-9][0-9]*\).*/\1/p" | head -n 1
}
# 12.6: every copy of a name is one statement by the toolchain's rule for two theorems; some copies' values differ
# (so a rule that compares values, round 2's repair, refuses the honest suite); a name has more than two copies.
# The copies are those of the replay's inputs (R3-inputs: at least one module read, each root's file read when it
# is built). A file of the build outside them is in no replay: `Conformance.Main`, the conformance executable's
# root, declares `main` and `main.match_1` as the replay program `AchatesProof.TvCheck.Main` does (two definitions
# each, never imported together); R3-inputs names such files and names, and the control below is that pair.
i_mods="$(num3 'R3-inputs ' 'what they import of it): ')"; i_files="$(num3 'R3-inputs ' 'what they import of it): [0-9]* of ')"
i_out="$(grep -a '^R3-inputs ' "$tmp/r3.txt" | sed -n 's/.*files outside them: \(.*\)$/\1/p' | cut -c1-400)"
d_names="$(num3 'R3-dup ' "two modules of the replay's inputs: ")"; d_not="$(num3 'R3-dup ' "rule for two theorems: ")"
d_diff="$(num3 'R3-dup ' 'rule for two theorems: [0-9]*; with values that differ: ')"; d_most="$(num3 'R3-dup ' 'at most ')"
if [ "${i_mods:-0}" -ge 1 ] && [ "${d_names:-0}" -ge 1 ] && [ "${d_not:-1}" = 0 ] && [ "${d_diff:-0}" -ge 1 ] && [ "${d_most:-0}" -ge 3 ]; then
  ok "R3-dup 12.6: $d_names names with copies in several modules of the replay's inputs ($i_mods of the build's $i_files files), each one statement by the toolchain's rule; $d_diff with values that differ; up to $d_most copies of a name; files outside the inputs: $i_out"
else
  fail "R3-dup expected names with copies in the replay's inputs, all one statement, some values that differ, some name in three modules, got:"
  grep -a '^R3-inputs\|^R3-dup' "$tmp/r3.txt" | cut -c1-400 | sed 's/^/       /'
fi
# The control: the same rule answers no for two definitions of one name, one in an input and one outside. Where the
# conformance executable is not built (the gate builds it before the sets), no file of that kind is there to try.
if has3 'R3-dup control, `main` of AchatesProof.TvCheck.Main (an input: true) and of Conformance.Main (an input: false), two definitions: one statement by the rule: false'; then
  ok "R3-dup control: the rule refuses two definitions of one name (\`main\` of the replay program, an input, and of the conformance executable's root, outside the inputs)"
elif has3 'R3-dup control: `main` of AchatesProof.TvCheck.Main or of Conformance.Main is not built'; then
  ok "R3-dup control: the replay program or the conformance executable is not built here (no pair of definitions to try)"
else
  fail "R3-dup control expected \`main\` of an input and of a file outside the inputs, not one statement, got:"
  grep -a '^R3-inputs\|^R3-dup control' "$tmp/r3.txt" | cut -c1-400 | sed 's/^/       /'
fi
want3 "R3-fresh 12.6: a copy that is not kept is checked under a fresh name; under its own name the replay would skip it" \
  "R3-fresh an honest copy under a fresh name: ACCEPTED; the result holds it as a theorem: true" \
  "R3-fresh an ill-typed copy under a fresh name: REFUSED" \
  "R3-fresh control, the ill-typed copy under its own name (the replay's duplicate-theorem branch): ACCEPTED"
want3 "R3-kernel 12.9: the kernel refuses a metavariable, a level metavariable, and a safe user of an unsafe or partial constant" \
  "R3-kernel a metavariable in a value: REFUSED" "R3-kernel a level metavariable: REFUSED" \
  "R3-kernel the base's unsafeCast is unsafe: true; a safe theorem of False that uses it: REFUSED" \
  "R3-kernel a safe definition that uses a partial constant of N: REFUSED"
if has3 "R3-kernel a safe definition that uses a partial constant of the base: REFUSED" \
   || has3 "R3-kernel a safe definition that uses a partial constant of the base: no such constant without level parameters in L"; then
  ok "R3-kernel 12.9: a safe definition that uses a partial constant of the base is refused (or L holds none to try)"
else
  fail "R3-kernel a safe user of a partial constant of the base was not refused"
fi
# 12.3 and 12.9: what the pinned toolchain wrote. No file is in the module system, constNames are the constants'
# names, every import name passes N1; each file names Init twice (the second `meta`), and no other import flag is set.
f_line="$(grep -a '^R3-fields ' "$tmp/r3.txt")"
if printf '%s\n' "$f_line" | grep -q 'in the module system: 0; files that name Init twice (`import Init` and `meta import Init`): [1-9][0-9]*; other imports with a flag that is not the default: 0; import names that fail N1: 0; constNames entries that differ from the constant'"'"'s name: 0$'; then
  ok "R3-fields 12.3, 12.9: the build's files are outside the module system, their constNames are the constants' names, their import names pass N1; each names Init twice, once as a meta import"
else
  fail "R3-fields got: $f_line"
fi
# 12.2: a model's imports of the checkout's modules, outside its own directory, are modules of L. The models and
# their imports are read from the suite's sources (the roots that scripts/proof-suite.sh lists, each model
# module's header), so the verdict is the same whether `make proofs` built the suite before this set or not
# (M12-T7h: a gate on a fresh worktree ran the set before any model was built and found none in the build); a
# model that is built is read from its file too, as the check was filed. The number of models is the number of
# `Tv` roots with a `Funs` beside them, counted here from the same list: the driver must find each one.
want_models="$(printf '%s\n' "${r3_roots[@]}" | awk '{ a[$0] = 1 } END { for (m in a) if (m ~ /\.Tv$/) { g = substr(m, 1, length(m) - 3); if ((g ".Funs") in a) n++ } print n + 0 }')"
m_models="$(num3 'R3-models ' 'by their sources: ')"; m_unread="$(num3 'R3-models ' 'sources not read: ')"
m_built="$(num3 'R3-models ' 'of them in the build: ')"; m_beyond="$(num3 'R3-models ' "neither the model's nor L's: ")"
if [ "${m_models:-0}" -ge 1 ] && [ "${m_models:-0}" = "$want_models" ] && [ "${m_unread:-1}" = 0 ] && [ "${m_built:-99999}" -le "$m_models" ] && [ "${m_beyond:-1}" = 0 ]; then
  ok "R3-models 12.2: the $m_models models of the suite import, of the checkout's modules, only their own and modules of L (by their sources; $m_built of them built and read from the build as well)"
else
  fail "R3-models wanted $want_models models, each source read, no import beyond; got:"; grep -a '^R3-models' "$tmp/r3.txt" | cut -c1-300 | sed 's/^/       /'
fi
want3 "R3-models control: the rule counts a model's import of another model's module, and neither its own module nor a module of L" \
  "R3-models control, a header that imports another model's Funs and a library module: beyond by the rule: 1; one that imports the model's own Types and the library module: 0"

# The build (docs/reviews/M12-T9.md, "The build: round 1"): the product's replay on plants of this set's own.
. "$here/build-cases.sh"

[ "$fails" = 0 ] && echo "M12-T9 review: all checks passed" || echo "M12-T9 review: $fails failure(s)"
[ "$fails" = 0 ]

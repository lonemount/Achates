#!/usr/bin/env bash
# M12-T7h review set (docs/reviews/M12-T7h.md). A driver: no file here is an achates-fixture.
#   tests/fixtures/review/M12-T7h/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all checks pass. The gate runs this script (scripts/gate.sh, review_fixtures); --deep adds the
# product's own replayPackage in every state, and the whole check (scripts/tv-check.sh) in a copy of the checkout.
#
# The property (the request): the replay's choice of a module's file, and so its refusals `not the package's
# file` and `not a module of the library` (lean/AchatesProof/TvCheck/Replay.lean, Check.lean's root rule), give
# one verdict for one package whatever the checkout's build holds beside the library's modules and whatever
# order or extra entries the search path has; a module under a root of the library or of the toolchain is never
# taken from the package's build.
#
# What is judged (README.md has the table):
#   0. roots     the product's checkoutRoot against the libraries of lean/lakefile.toml. expected/roots.txt.
#   1. resolve   tools/Own.lean resolve: the product's resolveModule, baseModuleFile and the suite mode's
#                command-line rule on trees of empty files, 59 cases in 13 states of the checkout's build, of the
#                search path and of how an entry is reached; expected/resolve.txt holds each case's result and
#                every state where it is another (each of those is a file that is or is not at its owner's entry).
#   2. replay    hand-made packages (tools/Mk.lean: the toolchain's saveModuleData, no kernel saw a declaration)
#                replayed by the product's own steps under state roots: a root whose `lean/.lake/build/lib/lean`
#                holds the library's own files (hard links) and what the state adds. expected/replay.txt.
#   3. real      the product's layout and replayPackage themselves (the library imported from the state root).
#   4. suite     the suite mode (replayModules) with a replay directory. expected/suite.txt.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
deep=0
[ "${1:-}" = --deep ] && { deep=1; shift; }
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; }
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/m12-t7h-review.XXXXXX")"
trap 'rm -rf "$work"' EXIT
T=$'\t'
blib=.lake/build/lib/lean
lk() { bash "$root/scripts/lake.sh" --root "$root" "$@"; }
own() { lk env lean --run "$here/tools/Own.lean" "$@"; }

# The library is the replay's base, and the driver imports the check's own modules.
if ! lk build AchatesProof > "$work/build-lib.txt" 2>&1; then
  echo "M12-T7h review: FAIL lake build AchatesProof" >&2; sed -n '1,40p' "$work/build-lib.txt" >&2; exit 1
fi

# same <label> <expected file> <got file>: the two files are equal; each line that differs is shown.
same() {
  if diff "$2" "$3" > "$work/diff.txt" 2>&1; then ok "$1 ($(grep -c '' "$3") lines as expected)"
  else fail "$1: differs from $(basename "$2"):"; cut -c1-260 "$work/diff.txt" | sed -n '1,24p' | sed 's/^/       /'; fi
}
# The kernel's own words after its rule's name are the toolchain's, not this set's.
norm() { sed 's/(kernel) declaration type mismatch.*/(kernel) declaration type mismatch/'; }

# ---- 0. the roots that the rule gives the checkout are the libraries of lean/lakefile.toml ----
# The product names the checkout's roots in its text (`checkoutRoot`); the build's configuration names its
# libraries. A library added to one and not to the other shows here: every `[[lean_lib]]` is a root of the
# checkout by the rule, and the conformance executable's root (no library) is not.
libs="$(awk '/^\[\[/ { lib = ($0 == "[[lean_lib]]") } lib && /^name *= *"/ { gsub(/^name *= *"|".*$/, ""); print }' "$root/lean/lakefile.toml")"
exes="$(awk '/^\[\[/ { exe = ($0 == "[[lean_exe]]") } exe && /^root *= *"/ { gsub(/^root *= *"|".*$/, ""); print }' "$root/lean/lakefile.toml")"
# shellcheck disable=SC2086
own roots $libs $exes > "$work/roots.txt" 2>&1 || fail "roots: the driver exited $?: $(head -n 3 "$work/roots.txt" | tr '\n' '|' | cut -c1-300)"
same "roots: each library of lean/lakefile.toml is a root of the checkout by the product's rule, and the conformance executable's root is not" "$here/expected/roots.txt" "$work/roots.txt"

# ---- 1. the choice of the entry, on trees of empty files ----
mkdir -p "$work/trees"
own resolve "$work/trees" > "$work/resolve.txt" 2>&1 || fail "resolve: the driver exited $?: $(head -n 3 "$work/resolve.txt" | tr '\n' '|' | cut -c1-300)"
same "resolve: the entry that each module's file is taken from, in 13 states of the checkout's build and of the search path" "$here/expected/resolve.txt" "$work/resolve.txt"

# ---- the hand-made packages ----
mk=()
# pkg <name> <Tv's imports> <Tv's kind>: the five modules of a package, a source for each (its name is what the
# check reads of a source here), and their files in the package's build.
pkg() {
  local d="$work/pk/$1" b m; b="$d/$blib"; mkdir -p "$b"
  for m in Types Consts Funs Ir Tv; do printf 'import Lean\n' > "$d/$m.lean"; done
  mk+=("$b/Types.olean" Init thm rv.types "$b/Consts.olean" Init,Types thm rv.consts "$b/Funs.olean" Init,Types,Consts thm rv.funs
       "$b/Ir.olean" Init,Types thm rv.ir "$b/Tv.olean" "$2" "$3" rv.tv)
}
# src <package> <module path>: one more source, so one more module of the package
src() { mkdir -p "$(dirname "$work/pk/$1/$2.lean")"; printf 'import Lean\n' > "$work/pk/$1/$2.lean"; }
honest_tv=Init,AchatesExec.Sem,Funs,Ir
pkg honest "$honest_tv" thm
pkg forged "$honest_tv" bad
pkg own "$honest_tv" thm; src own Own; src own Own/Mod
mk+=("$work/pk/own/$blib/Own.olean" Init thm rv.own "$work/pk/own/$blib/Own/Mod.olean" Init,Own thm rv.own.mod)
pkg shadow "$honest_tv" thm; src shadow ProofRegression/Shadow
mk+=("$work/pk/shadow/$blib/ProofRegression/Shadow.olean" Init thm rv.shadow)
pkg suiteroot "$honest_tv" thm; src suiteroot ProofRegression
mk+=("$work/pk/suiteroot/$blib/ProofRegression.olean" Init thm rv.shadow)
pkg shadow-import "$honest_tv,ProofRegression.Shadow" thm
mk+=("$work/pk/shadow-import/$blib/ProofRegression/Shadow.olean" Init thm rv.shadow)
pkg libfile "Init,Lean,AchatesExec.Sem,AchatesProof,Funs,Ir" thm
for f in AchatesExec/Sem AchatesExec AchatesProof Init Init/Core Lean; do mk+=("$work/pk/libfile/$blib/$f.olean" - garbage -); done
pkg libevil "$honest_tv,AchatesProof.Evil" thm
mk+=("$work/pk/libevil/$blib/AchatesProof/Evil.olean" Init bad rv.evil)
pkg execevil "$honest_tv,AchatesExec.Evil" thm
mk+=("$work/pk/execevil/$blib/AchatesExec/Evil.olean" Init bad rv.evil)
pkg toolevil "$honest_tv,Init.Evil" thm
mk+=("$work/pk/toolevil/$blib/Init/Evil.olean" Init bad rv.evil)
pkg toolroot "$honest_tv" thm; src toolroot LeanChecker/Sub
mk+=("$work/pk/toolroot/$blib/LeanChecker/Sub.olean" Init thm rv.sub)
pkg compare-import "$honest_tv,AchatesProof.Compare" thm

# ---- the state roots ----
lib="$root/lean/$blib"
# state <name>: a root whose checkout build holds the library's own files (hard links, so the same bytes at a
# real path under the state's entry; a copy where the file system gives no link) and no other file.
state() {
  local s="$work/st/$1/lean/$blib"; mkdir -p "$s"
  cp -al "$lib/AchatesExec" "$lib/AchatesExec.olean" "$lib/AchatesProof" "$lib/AchatesProof.olean" "$s/" 2> /dev/null ||
    cp -a "$lib/AchatesExec" "$lib/AchatesExec.olean" "$lib/AchatesProof" "$lib/AchatesProof.olean" "$s/"
  rm -f "$s/AchatesProof/Compare".*     # outside the library's closure: built or not, by the state
}
state fresh
state suite-dir;    mkdir "$work/st/suite-dir/lean/$blib/ProofRegression"
state suite-file;   mk+=("$work/st/suite-file/lean/$blib/ProofRegression.olean" Init thm rv.suite)
state shadow-built; mk+=("$work/st/shadow-built/lean/$blib/ProofRegression.olean" Init thm rv.suite
                         "$work/st/shadow-built/lean/$blib/ProofRegression/Shadow.olean" Init thm rv.other
                         "$work/st/shadow-built/lean/$blib/ProofRegression/Plant.olean" Init thm rv.plant)
# The package's own roots in the checkout's build: files that must not be read (garbage), directories, and the
# honest Tv, which a replay that took `Tv` from here would accept for the forged package.
state pkg-roots; p="$work/st/pkg-roots/lean/$blib"; mkdir "$p/Funs" "$p/Own" "$p/Sx"
for f in Types Consts Ir Own Own/Mod Sx; do mk+=("$p/$f.olean" - garbage -); done
mk+=("$p/Tv.olean" "$honest_tv" thm rv.tv)
state stray; mk+=("$work/st/stray/lean/$blib/AchatesProof/Compare.olean" Init thm rv.compare "$work/st/stray/lean/$blib/AchatesProof/Evil.olean" Init thm rv.evil)
mkdir -p "$work/st/link/lean"; ln -s "$work/st/fresh/lean/.lake" "$work/st/link/lean/.lake"   # the entry through a link
mkdir -p "$work/st/nolib/lean/$blib"; cp -al "$lib/AchatesExec" "$lib/AchatesExec.olean" "$work/st/nolib/lean/$blib/" 2> /dev/null ||
  cp -a "$lib/AchatesExec" "$lib/AchatesExec.olean" "$work/st/nolib/lean/$blib/"
# The replay directory of the suite mode's cases.
mk+=("$work/dir/Sx.olean" Init thm rv.sx "$work/dir/Sbad.olean" Init bad rv.sbad "$work/dir/ProofRegression/Plant.olean" Init thm rv.plant)

lk env lean --run "$here/tools/Mk.lean" "${mk[@]}" > "$work/mk.log" 2>&1 ||
  fail "tools/Mk.lean did not write the files: $(tr '\n' '|' < "$work/mk.log" | cut -c1-300)"

# ---- 2. the packages under the states, the library imported once ----
pairs=()
p2() { local pk="$1" s; shift; for s in "$@"; do pairs+=("$work/st/$s" "$work/pk/$pk"); done; }
p2 honest fresh suite-dir suite-file shadow-built pkg-roots stray link
p2 forged fresh pkg-roots
p2 own fresh pkg-roots
p2 shadow fresh suite-dir shadow-built
p2 suiteroot fresh shadow-built
p2 shadow-import fresh suite-dir shadow-built
p2 libfile fresh
p2 libevil fresh stray
p2 execevil fresh
p2 toolevil fresh
p2 toolroot fresh
p2 compare-import fresh stray
own shared "$root" "${pairs[@]}" > "$work/replay.raw" 2>&1 || fail "replay: the driver exited $?: $(tail -n 3 "$work/replay.raw" | tr '\n' '|' | cut -c1-300)"
norm < "$work/replay.raw" > "$work/replay.txt"
same "replay: one verdict for each package in every state of the checkout's build (the honest ones accepted with the same counts, each plant refused by the same words)" "$here/expected/replay.txt" "$work/replay.txt"

# ---- 3. the product's replayPackage itself: the library imported from the state root ----
if [ "$deep" = 1 ]; then
  : > "$work/real.raw"
  for s in fresh suite-dir suite-file shadow-built pkg-roots stray link nolib; do own real "$work/st/$s" "$work/pk/honest" >> "$work/real.raw" 2>&1; done
  for pk in forged own; do own real "$work/st/pkg-roots" "$work/pk/$pk" >> "$work/real.raw" 2>&1; done
  norm < "$work/real.raw" > "$work/real.txt"
  same "real (deep): replayPackage on the honest package in every state, and on the forged and the wider package where the checkout's build holds their roots" "$here/expected/real-deep.txt" "$work/real.txt"
else
  own real "$work/st/pkg-roots" "$work/pk/honest" "$work/st/nolib" "$work/pk/honest" > "$work/real.raw" 2>&1 || fail "real: the driver exited $?"
  norm < "$work/real.raw" > "$work/real.txt"
  same "real: replayPackage accepts the honest package where the checkout's build holds its roots, and refuses it by the library's missing file where the library's root is not built" "$here/expected/real.txt" "$work/real.txt"
fi

# ---- 4. the suite mode with a replay directory ----
own suite "$work/st/fresh" "$work/dir" Sx "$work/st/pkg-roots" "$work/dir" Sx "$work/st/fresh" "$work/dir" Sbad \
  "$work/st/fresh" "$work/dir" ProofRegression.Plant "$work/st/suite-dir" "$work/dir" ProofRegression.Plant \
  "$work/st/suite-file" "$work/dir" ProofRegression.Plant "$work/st/fresh" "$work/dir" AchatesProof.Compare \
  "$work/st/fresh" "$work/dir" Init.Prelude > "$work/suite.raw" 2>&1 || fail "suite: the driver exited $?"
norm < "$work/suite.raw" > "$work/suite.txt"
same "suite: a module of the replay directory is decoded whatever the checkout's build holds at its root; a name under the suite's or the library's root is never taken from the replay directory" "$here/expected/suite.txt" "$work/suite.txt"

# ---- 5. (deep) the whole check, scripts/tv-check.sh, in a copy of the checkout ----
# The replay is one step of the check; its stages start `lean` with the checkout's build on the search path and
# build the reconstruction W beside it. A real package (the CLI's, Lake's build) is checked in the copy as it
# is, then with the package's own roots in the copy's build (files that are no module file, directories), then
# with the suite's root absent, an empty directory, and a file beside no directory, then under a caller's
# LEAN_PATH that names a decoy. Wanted: the honest package's
# output is the same bytes each time; a forged package (Funs's value changed, its theorem under
# debug.skipKernelTC) is refused by `kernel` although the copy's build holds the honest package's Funs and Tv at
# those names; a package with a source `ProofRegression/Shadow.lean` is refused by the same words each time.
if [ "$deep" = 1 ]; then
  export ACHATES_NO_REBUILD=1
  co="$work/co"; mkdir -p "$co/docs/promise" "$co/frontend/cli/build" "$work/full"
  cp -a "$root/lean" "$root/scripts" "$root/bin" "$root/versions.toml" "$co/"; cp "$root/docs/promise/proof-templates.md" "$co/docs/promise/"
  cp -a "$root/frontend/cli/build/install" "$co/frontend/cli/build/"
  clk() { bash "$co/scripts/lake.sh" --root "$co" "$@"; }
  ir="$work/full/plant.ir.json"; mf="$work/full/plant.manifest.json"; cp "$here/inputs/plant.ir.json" "$ir"
  cb="$co/lean/$blib"
  if clk build AchatesProof AchatesProof.TvCheck.Main > "$work/full/build-co.log" 2>&1 &&
     "$co/bin/achates" check --out "$mf" "$ir" > "$work/full/check.log" 2>&1 &&
     "$co/bin/achates" lean --lean-dir "$co/lean" --manifest "$mf" --out "$work/full/honest" "$ir" > "$work/full/make.log" 2>&1 &&
     clk -C "$work/full/honest" build Types Consts Funs Ir Tv > "$work/full/honest.build.log" 2>&1; then
    # the forged package: the kernel variant
    cp -a "$work/full/honest" "$work/full/forged"
    python3 -I - "$work/full/forged" << 'PY' > "$work/full/forged.edit.log" 2>&1
import sys
d = sys.argv[1]
funs = open(d + '/Funs.lean').read(); tv = open(d + '/Tv.lean').read()
bad = 'by\n  run_tac do (← Lean.Elab.Tactic.getMainGoal).assign (Lean.mkConst ``True.intro)'
assert '.ok 0#32' in funs and 'theorem ' in tv and 'by\n  achates_tv' in tv
open(d + '/Funs.lean', 'w').write(funs.replace('.ok 0#32', '.ok 1#32'))
open(d + '/Tv.lean', 'w').write(tv.replace('theorem ', 'set_option debug.skipKernelTC true in\ntheorem ').replace('by\n  achates_tv', bad))
PY
    LEAN_PATH="$work/full/forged/$blib" clk env lean -R "$work/full/forged" -o "$work/full/forged/$blib/Funs.olean" "$work/full/forged/Funs.lean" > "$work/full/forged.build.log" 2>&1 &&
      LEAN_PATH="$work/full/forged/$blib" clk env lean -R "$work/full/forged" -o "$work/full/forged/$blib/Tv.olean" "$work/full/forged/Tv.lean" >> "$work/full/forged.build.log" 2>&1 ||
      fail "full: the forged package did not compile (the plant needs the build to accept it): $(tr '\n' '|' < "$work/full/forged.edit.log" | cut -c1-200) $(tail -n 3 "$work/full/forged.build.log" | tr '\n' '|' | cut -c1-300)"
    # the shadow package: one more source under the suite's root, compiled into the package's build
    cp -a "$work/full/honest" "$work/full/shadow"; mkdir -p "$work/full/shadow/ProofRegression" "$work/full/shadow/$blib/ProofRegression"
    printf 'theorem rvShadow : True := trivial\n' > "$work/full/shadow/ProofRegression/Shadow.lean"
    clk env lean -R "$work/full/shadow" -o "$work/full/shadow/$blib/ProofRegression/Shadow.olean" "$work/full/shadow/ProofRegression/Shadow.lean" > "$work/full/shadow.build.log" 2>&1 ||
      fail "full: the shadow package's module did not compile: $(tail -n 3 "$work/full/shadow.build.log" | tr '\n' '|' | cut -c1-300)"
    # full <state> <package>: the whole check in the copy; the script's stdout (the program's stdout and stderr: the
    # script sends the program's stderr there) with the scratch paths' numbers taken out, and the exit status, in
    # $work/full/<state>.<package>.out. M12-T7g: the script builds the check before each start and that build's
    # output is its stderr, read apart in $work/full/<state>.<package>.err: it must be the build's output and nothing
    # else in every state (the reference is the copy's build run once more by the script's own command line, after
    # the build above made it current: what the build prints when it has nothing to do), so the comparisons below
    # stay on what the program printed, and a line of the program or of the script on stderr is a failure of its own.
    clk -C "$co/lean" build AchatesProof AchatesProof.TvCheck.Main > "$work/full/build.ref" 2>&1 || : > "$work/full/build.ref"
    build_lines() { sed -E 's/\[[0-9]+\/[0-9]+\]/[N]/' "$1" | LC_ALL=C sort; }
    starts=0; notbuild=""
    full() {
      ( cd "$work/full" && bash "$co/scripts/tv-check.sh" --package "$work/full/$2" --manifest "$mf" --ir "$ir" ) > "$work/full/$1.$2.raw" 2> "$work/full/$1.$2.err"
      { echo "exit $?"; sed 's/tv-check-stages-[0-9]*/tv-check-stages-N/g; s/(kernel) declaration type mismatch.*/(kernel) declaration type mismatch/' "$work/full/$1.$2.raw"; } > "$work/full/$1.$2.out"
      starts=$((starts + 1))
      [ -s "$work/full/build.ref" ] && cmp -s <(build_lines "$work/full/$1.$2.err") <(build_lines "$work/full/build.ref") || notbuild="$notbuild $1.$2"
    }
    full built honest; full built forged; full built shadow
    # the package's own roots in the copy's build
    for f in Types Consts Ir; do printf 'M12-T7h: not a module file\n' > "$cb/$f.olean"; done
    mkdir -p "$cb/Types" "$cb/Ir" "$cb/Consts"
    cp "$work/full/honest/$blib/Funs.olean" "$work/full/honest/$blib/Tv.olean" "$cb/"
    full roots honest; full roots forged; full roots shadow
    rm -rf "$cb/Types.olean" "$cb/Consts.olean" "$cb/Ir.olean" "$cb/Funs.olean" "$cb/Tv.olean" "$cb/Types" "$cb/Ir" "$cb/Consts"
    # the suite's root: absent, an empty directory, a file beside no directory
    rm -rf "$cb"/ProofRegression "$cb"/ProofRegression.*
    full nosuite honest; full nosuite shadow
    mkdir "$cb/ProofRegression"; full suitedir honest; full suitedir shadow; rmdir "$cb/ProofRegression"
    cp "$work/full/honest/$blib/Types.olean" "$cb/ProofRegression.olean"; full suitefile honest; full suitefile shadow
    rm -f "$cb/ProofRegression.olean"
    # an ambient search path (the caller's LEAN_PATH): a decoy that holds the package's roots, the suite's root
    # and a directory of the library's root, none of them a module file
    decoy="$work/full/decoy"; mkdir -p "$decoy/Funs" "$decoy/ProofRegression" "$decoy/AchatesProof/TvCheck" "$decoy/AchatesExec"
    for f in Types Tv Ir Consts ProofRegression/Shadow AchatesProof/TvCheck/Check AchatesExec/Sem; do printf 'M12-T7h: not a module file\n' > "$decoy/$f.olean"; done
    export LEAN_PATH="$decoy"; full ambient honest; full ambient forged; full ambient shadow; unset LEAN_PATH
    if [ -z "$notbuild" ]; then ok "full (deep): the script's stderr is the copy's build output and nothing else in each of the $starts starts"
    else fail "full (deep): the script's stderr is not the build's output alone (compare with $work/full/build.ref) in:$notbuild: $(set -- $notbuild; diff <(build_lines "$work/full/build.ref") <(build_lines "$work/full/$1.err") | grep '^[<>]' | head -n 3 | tr '\n\t' '| ' | cut -c1-300)"; fi
    if grep -qx 'exit 0' "$work/full/built.honest.out" && grep -q '^tv-check: 1 accepted, 1 validated, 0 uncovered$' "$work/full/built.honest.out"; then
      ok "full (deep): the whole check accepts the honest package in the copy as built: $(tail -n 1 "$work/full/built.honest.out")"
    else fail "full (deep): the honest package in the copy as built: $(tr '\n\t' '| ' < "$work/full/built.honest.out" | cut -c1-300)"; fi
    for s in roots nosuite suitedir suitefile ambient; do
      if cmp -s "$work/full/built.honest.out" "$work/full/$s.honest.out"; then ok "full (deep): the honest package, state '$s': the same output and exit status as in the copy as built"
      else fail "full (deep): the honest package, state '$s': another output: $(tr '\n\t' '| ' < "$work/full/$s.honest.out" | cut -c1-400)"; fi
    done
    for s in built roots ambient; do
      if grep -qx 'exit 1' "$work/full/$s.forged.out" && grep -Eq "^refused$T<package>${T}kernel$T.*rv\\.Plant\\.value\\.tv: \\(kernel\\) declaration type mismatch" "$work/full/$s.forged.out" && ! grep -q "^ok$T" "$work/full/$s.forged.out"; then
        ok "full (deep): the forged package, state '$s': refused by kernel, no ok line: $(grep "^refused$T" "$work/full/$s.forged.out" | head -n 1 | tr '\t' ' ' | cut -c1-140)"
      else fail "full (deep): the forged package, state '$s': wanted exit 1 and the kernel's refusal of rv.Plant.value.tv, got: $(tr '\n\t' '| ' < "$work/full/$s.forged.out" | cut -c1-400)"; fi
    done
    for s in built roots nosuite suitedir suitefile ambient; do
      if grep -qx 'exit 1' "$work/full/$s.shadow.out" && grep -qx "refused$T<package>${T}kernel${T}ProofRegression.Shadow: not the package's file" "$work/full/$s.shadow.out" && ! grep -q "^ok$T" "$work/full/$s.shadow.out"; then
        ok "full (deep): a package with a source under the suite's root, state '$s': ProofRegression.Shadow: not the package's file"
      else fail "full (deep): a package with a source under the suite's root, state '$s': got: $(tr '\n\t' '| ' < "$work/full/$s.shadow.out" | cut -c1-400)"; fi
    done
  else
    fail "full (deep): the copy's library or the honest package was not built: $(tail -n 3 "$work/full/build-co.log" "$work/full/check.log" "$work/full/make.log" "$work/full/honest.build.log" 2> /dev/null | tr '\n' '|' | cut -c1-400)"
  fi
fi

[ "$fails" = 0 ] && echo "M12-T7h review: all checks passed" || echo "M12-T7h review: $fails failure(s)"
[ "$fails" = 0 ]

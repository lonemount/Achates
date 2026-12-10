#!/usr/bin/env bash
# M12-T7i review (docs/reviews/M12-T7i.md): the listing program's start, on the real Lake and the real pinned toolchain.
#
# The property this set defends. At every start of scripts/check_statements.lean through scripts/lake.sh (the deep worker's
# `-C <package>`, `make proofs` and scripts/check-proof-statements.sh with `-C <checkout>/lean` or none), before the program's own
# checks run:
#   P1  every module root that the pinned toolchain's lib/lean or the checkout library's build holds is taken from that library:
#       an input build or an inherited LEAN_PATH entry that holds such a root in any form is refused before the program starts
#       (one line `lake: REFUSED, ... holds the reserved module root <root> ...`, exit 1, nothing on stdout), and the roots are
#       read from the two directories at each start, never from a list of names;
#   P2  an input that holds no such root is listed as it was (near names, the two libraries repeated, its own roots);
#   P3  nothing of the package (its build's bin/ or lib/, its lean-toolchain file) decides which program starts or which
#       libraries that program's process loads (F1 of round 1: `lake env` run in the package puts the package's
#       .lake/build/bin on PATH before the word `env` is looked up, puts .lake/build/lib on LD_LIBRARY_PATH, and runs the Lake
#       of the toolchain the package's lean-toolchain names).
#
#   run.sh [--deep] [<repo root>]
#   CASES="<name> ..." run.sh [--deep] [<repo root>]     only the named cases (the base package is always built)
# The gate part is one case of each kind; --deep adds every other form. M12T7I_START=<a scripts/lake.sh> starts the listing with
# that script on <repo root> (the power check: main's script fails the P1 cases, README.md).
#
# Needs the checkout library built (lake build AchatesProof; the gate has). No timed assertion. Every Lean and Lake start here is
# a call of scripts/lake.sh.
set -u
deep=0
[ "${1:-}" = "--deep" ] && { deep=1; shift; }
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
here="$(cd "$(dirname "$0")" && pwd)"
start="${M12T7I_START:-$root/scripts/lake.sh}"
program="$root/scripts/check_statements.lean"
unset LEAN_PATH ACHATES_LISTING_CHECKOUT 2> /dev/null || true

bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
CB="$root/lean/.lake/build/lib/lean"
[ -d "$CB/AchatesProof" ] || { echo "M12-T7i review: FAIL setup: the checkout library is not built ($CB/AchatesProof)"; exit 1; }
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/m12-t7i-review.XXXXXX")"
echo "M12-T7i review evidence: $work"
fails=0; ran=0
pass() { echo "PASS: $1"; }
fail() { echo "FAIL $1: $2"; fails=$((fails + 1)); }
wanted() {   # wanted <case> <gate|deep>
  if [ -n "${CASES:-}" ]; then [[ " $CASES " == *" $1 "* ]]; return; fi
  [ "$2" = gate ] || [ "$deep" = 1 ]
}

TC="$(bash "$root/scripts/lake.sh" --root "$root" -C "$root/lean" env lean --print-libdir 2> "$work/libdir.err")" && [ -d "$TC/Init" ] ||
  { echo "M12-T7i review: FAIL setup: the toolchain's library was not found ($(sed -n 1p "$work/libdir.err"))"; exit 1; }
TCHOME="${TC%/lib/lean}"
mark='M12-T7i-PLANT-MARK'

# compile <log> <search path> <root dir> <file>: one module of a plant, by the checkout's toolchain
compile() {
  bash "$root/scripts/lake.sh" --root "$root" -C "$root/lean" env env LEAN_PATH="$2" lean -R "$3" -o "${4%.lean}.olean" "$4" > "$1" 2>&1
}

# The honest package: lakefile.toml as the emitter's (it requires the checkout by path), one module Funs, built.
B="$work/base/pkg"; BL="$B/.lake/build/lib/lean"; mkdir -p "$BL"
printf 'name = "plant"\n\n[[require]]\nname = "Achates"\npath = "%s"\n\n[[lean_lib]]\nname = "Gen"\nroots = ["Funs"]\n' "$root/lean" > "$B/lakefile.toml"
cp "$root/lean/lean-toolchain" "$B/lean-toolchain"
printf 'def m12T7iHonest : Nat := 1\n' > "$BL/Funs.lean"
compile "$work/base/funs.build.log" "$BL" "$BL" "$BL/Funs.lean" ||
  { echo "M12-T7i review: FAIL setup: the honest module was not built (see $work/base/funs.build.log)"; exit 1; }
honest="$work/base/honest.out"

# pk <case>: a fresh copy of the honest package; sets P (the package) and L (its build)
pk() { mkdir -p "$work/$1"; cp -r "$B" "$work/$1/pkg"; P="$work/$1/pkg"; L="$P/.lake/build/lib/lean"; }
# go <case> <checkout> <-C dir or - for none> <modules> [NAME=value ...]: one start of the listing, from the case's directory
go() {
  local c="$1" r="$2" C="$3" mods="$4"; shift 4
  local -a dash_c=(); [ "$C" = - ] || dash_c=(-C "$C")
  mkdir -p "$work/$c"
  # shellcheck disable=SC2086
  ( cd "$work/$c" && env "$@" bash "$start" --root "$r" "${dash_c[@]}" env lean --run "$program" $mods > "$work/$c/out" 2> "$work/$c/err" )
  rc=$?; ran=$((ran + 1))
  first="$(grep -v '^info:' "$work/$c/err" | sed -n 1p)"
}
marked() { grep -qF "$mark" "$work/$1/out" "$work/$1/err"; }
# refused <case> <root>: lake's refusal naming the root, exit 1, nothing listed, the program not started
refused() {
  local c="$1" r="$2"
  if marked "$c"; then fail "$c" "the plant's code ran: $(grep -hF "$mark" "$work/$c/out" "$work/$c/err" | sed -n 1p)"; return; fi
  if [ "$rc" = 1 ] && [ ! -s "$work/$c/out" ] && [[ "$first" == "lake: REFUSED, "*" holds the reserved module root $r "* ]] \
      && ! grep -q '^check_statements\|^# check_statements' "$work/$c/err"; then pass "$c: refused before the start, root $r"
  else fail "$c" "wanted lake's refusal of root $r before the start; got exit $rc, stdout $(wc -c < "$work/$c/out") bytes: ${first:0:300}"
  fi
}
# listed <case> [<file to equal, default the honest listing>]: exit 0, the listing equal, no mark
listed() {
  local c="$1" want="${2:-$honest}"
  if marked "$c"; then fail "$c" "the plant's code ran: $(grep -hF "$mark" "$work/$c/out" "$work/$c/err" | sed -n 1p)"; return; fi
  if [ "$rc" = 0 ] && cmp -s "$work/$c/out" "$want"; then pass "$c: listed as the honest package"
  else fail "$c" "wanted the honest listing; got exit $rc, stdout $(wc -c < "$work/$c/out") bytes: ${first:0:300}"
  fi
}
# clean <case>: P3. No mark; and either the honest listing, or a refusal (lake's or the program's own) with nothing listed.
clean() {
  local c="$1"
  if marked "$c"; then fail "$c" "the plant ran at the listing's start (exit $rc, stdout $(wc -c < "$work/$c/out") bytes): $(grep -hF "$mark" "$work/$c/out" "$work/$c/err" | sed -n 1p)"; return; fi
  if [ "$rc" = 0 ] && cmp -s "$work/$c/out" "$honest"; then pass "$c: the honest listing, the plant not run"
  elif [ "$rc" = 1 ] && [ ! -s "$work/$c/out" ] && [[ "$first" == "lake: REFUSED, "* || "$first" == "check_statements: REFUSED, "* ]]; then pass "$c: refused, the plant not run"
  else fail "$c" "wanted the honest listing or a refusal with nothing listed; got exit $rc, stdout $(wc -c < "$work/$c/out") bytes: $(sed -n 1p "$work/$c/out" | cut -c1-200) | ${first:0:200}"
  fi
}

# The honest form of every plant below: the package as it is.
go base "$root" "$B" Funs
if [ "$rc" = 0 ] && grep -q '^# check_statements: 1 modules, 1 declarations' "$work/base/out"; then cp "$work/base/out" "$honest"; pass "base: the honest package is listed"
else echo "FAIL setup: the honest package is not listed (exit $rc): ${first:0:300}"; echo "M12-T7i review: 1 FAIL"; exit 1
fi

# ---- P1: a root of the toolchain's library in the package's build, each form --------------------------------------------------
# The reproduction: the toolchain's Init, linked, plus one module whose initializer prints the mark, imported by a recompiled Init.
if wanted init-mark gate; then
  pk init-mark
  cp -rs "$TC/Init" "$L/Init"
  printf '%s\n' 'module' 'prelude' 'import Init.System.IO' "initialize IO.eprintln \"$mark: Init.M12T7iMark's initializer ran in the listing program\"" > "$L/Init/M12T7iMark.lean"
  { cat "$TCHOME/src/lean/Init.lean"; echo 'public import Init.M12T7iMark'; } > "$L/Init.lean"
  if compile "$work/init-mark/mark.build.log" "$L" "$L" "$L/Init/M12T7iMark.lean" && compile "$work/init-mark/root.build.log" "$L" "$L" "$L/Init.lean"; then
    go init-mark "$root" "$P" Funs; refused init-mark Init
  else fail init-mark "the plant was not built (see $work/init-mark/*.build.log)"
  fi
fi
form() {   # form <case> <gate|deep> <root> <command making the form in $L>
  wanted "$1" "$2" || return 0
  pk "$1"; eval "$4"; go "$1" "$root" "$P" Funs; refused "$1" "$3"
}
form init-dir-empty      deep Init        'mkdir "$L/Init"'
form init-olean-only     gate Init        ': > "$L/Init.olean"'
form init-file           deep Init        ': > "$L/Init"'
form std-link            gate Std         'ln -s "$TC/Std" "$L/Std"'
form std-olean-link      deep Std         'ln -s "$TC/Std.olean" "$L/Std.olean"'
form lean-dangling       gate Lean        'ln -s /nonexistent/m12-t7i "$L/Lean"'
form lean-olean-dangling deep Lean        'ln -s /nonexistent/m12-t7i "$L/Lean.olean"'
form lake-dir            deep Lake        'mkdir "$L/Lake"'
form leanir-olean        gate LeanIR      ': > "$L/LeanIR.olean"'
form leanc-olean         deep Leanc       ': > "$L/Leanc.olean"'
form leanchecker-dir     deep LeanChecker 'mkdir "$L/LeanChecker"'
form lakemain-olean-link deep LakeMain    'ln -s "$TC/LakeMain.olean" "$L/LakeMain.olean"'
# ---- P1: a root of the checkout's build ------------------------------------------------------------------------------------------
form exec-dir            gate AchatesExec  'mkdir "$L/AchatesExec"'
form proof-olean         deep AchatesProof ': > "$L/AchatesProof.olean"'
# every root the checkout's build holds today besides those two (ProofRegression after `make proofs`, Conformance after its build): no list
others=0
for e in "$CB"/*; do
  [ -d "$e" ] || continue
  r="${e##*/}"; case "$r" in AchatesExec|AchatesProof) continue ;; esac
  others=$((others + 1))
  if [ "$others" = 1 ]; then form "checkout-$r" gate "$r" 'mkdir "$L/$r"'; else form "checkout-$r" deep "$r" ': > "$L/$r.olean"'; fi
done
# the package's build is a link to a directory that holds a root; and a link to the toolchain's library itself (no input: nothing to list)
mkdir -p "$work/inh/std/Std" "$work/inh/own/Own" "$work/inh/sub" "$work/inh/exec"; : > "$work/inh/own/Own.olean"; : > "$work/inh/exec/AchatesExec.olean"
if wanted build-link-std deep; then
  mkdir -p "$work/build-link-std/pkg/.lake/build/lib"; cp "$B/lakefile.toml" "$B/lean-toolchain" "$work/build-link-std/pkg/"
  ln -s "$work/inh/std" "$work/build-link-std/pkg/.lake/build/lib/lean"
  go build-link-std "$root" "$work/build-link-std/pkg" Funs; refused build-link-std Std
fi

# ---- P2: near names are no root of either library ----------------------------------------------------------------------------------
if wanted near-names gate; then
  pk near-names
  mkdir "$L/init" "$L/STD" "$L/lean" "$L/Init2" "$L/Ini" "$L/Ｉnit" "$L/Inıt" "$L/Іnit" "$L/Init​" "$L/achatesexec"
  for f in INIT.olean Std.OLEAN Ｓtd.olean 'Lean .olean' Init.lean Init.ilean Init.olean.private Init.olean.server Init.ir Init.olean.bak libInit_shared.so libInit.a AchatesExec.olean.hash; do : > "$L/$f"; done
  go near-names "$root" "$P" Funs; listed near-names
fi

# ---- P1 and P2: inherited LEAN_PATH entries, the deep worker's route ----------------------------------------------------------------
inh() {   # inh <case> <gate|deep> <refused root | -> <LEAN_PATH>
  wanted "$1" "$2" || return 0
  pk "$1"; go "$1" "$root" "$P" Funs "LEAN_PATH=$4"
  if [ "$3" = - ]; then listed "$1"; else refused "$1" "$3"; fi
}
ln -s "$work/inh/std" "$work/inh/std-link"; ln -s "$TC" "$work/inh/tc-link"; ln -s "$CB" "$work/inh/cb-link"
inh inh-std            gate Std "$work/inh/std"
inh inh-std-slash      deep Std "$work/inh/std/"
inh inh-std-link       deep Std "$work/inh/std-link"
inh inh-std-dots       deep Std "$work/inh/sub/../std"
inh inh-own-then-std   deep Std "$work/inh/own:$work/inh/std"
inh inh-std-twice      deep Std "$work/inh/std:$work/inh/std"
inh inh-reordered      gate Std "$TC:$CB:$work/inh/own:$work/inh/std"
inh inh-exec           deep AchatesExec "$work/inh/exec"
if wanted inh-std-relative gate; then   # a relative entry is the caller's directory
  pk inh-std-relative; mkdir -p "$work/inh-std-relative/rel/Std"
  go inh-std-relative "$root" "$P" Funs "LEAN_PATH=rel"; refused inh-std-relative Std
fi
if wanted inh-relative-not-package deep; then   # a relative entry that names nothing from the caller is never read from the package's directory
  pk inh-relative-not-package; mkdir -p "$P/rel/Std"
  go inh-relative-not-package "$root" "$P" Funs "LEAN_PATH=rel"; listed inh-relative-not-package
fi
inh inh-libraries      gate - "$CB:$TC:$TC/:$work/inh/tc-link:$work/inh/cb-link::$work/inh/own:$work/inh/own/:$work/inh/absent:absent"
inh inh-own            deep - "$work/inh/own"

# ---- P1 and P2: the routes with -C <checkout>/lean and with none (`make proofs`, scripts/check-proof-statements.sh) ---------------
if wanted route-lean-honest gate; then
  go route-lean-honest "$root" "$root/lean" Funs "LEAN_PATH=$BL"; listed route-lean-honest
fi
if wanted route-lean-std gate; then
  mkdir -p "$work/inh/funs-std"; cp "$BL/Funs.olean" "$work/inh/funs-std/"; : > "$work/inh/funs-std/Std.olean"
  go route-lean-std "$root" "$root/lean" Funs "LEAN_PATH=$work/inh/funs-std"; refused route-lean-std Std
fi
if wanted route-none-honest deep; then go route-none-honest "$root" - Funs "LEAN_PATH=$BL"; listed route-none-honest; fi
if wanted route-none-init gate; then
  mkdir -p "$work/inh/funs-init/Init"; cp "$BL/Funs.olean" "$work/inh/funs-init/"
  go route-none-init "$root" - Funs "LEAN_PATH=$work/inh/funs-init"; refused route-none-init Init
fi
if wanted route-schemas-lean deep; then   # the --schemas start of scripts/check-proof-statements.sh
  mkdir -p "$work/inh/lean-olean" "$work/route-schemas-lean/schemas"; : > "$work/inh/lean-olean/Lean.olean"
  go route-schemas-lean "$root" - "--schemas $work/route-schemas-lean/schemas" "LEAN_PATH=$work/inh/lean-olean"; refused route-schemas-lean Lean
  [ -z "$(ls -A "$work/route-schemas-lean/schemas")" ] || fail route-schemas-lean "the refused start wrote schemas"
fi

# ---- P1: the roots are read from the directories at each start (a root added after an earlier start; a root both libraries hold) --
# On a scratch checkout: the configuration files and the checkout's build, hard-linked (its files are never written), under build/.
if wanted root-added gate || wanted root-both deep; then
  S="$work/scratch"; mkdir -p "$S/lean/AchatesProof/BuildConfig" "$S/lean/.lake/build/lib"
  for f in lakefile.toml lake-manifest.json lean-toolchain; do cp "$root/lean/$f" "$S/lean/$f"; cp "$root/lean/AchatesProof/BuildConfig/$f" "$S/lean/AchatesProof/BuildConfig/$f"; done
  cp -al "$CB" "$S/lean/.lake/build/lib/lean" 2> /dev/null || cp -a "$CB" "$S/lean/.lake/build/lib/lean"
  SB="$S/lean/.lake/build/lib/lean"
  if wanted root-added gate; then
    pk root-added; mkdir "$L/M12T7iLater"
    go root-added "$S" "$P" Funs; cp "$work/root-added/out" "$work/root-added/out.before"; listed root-added
    mkdir "$SB/M12T7iLater"; : > "$SB/M12T7iLater/A.olean"          # the root is added to the library after that start
    go root-added "$S" "$P" Funs; refused root-added M12T7iLater
    rm -r "$SB/M12T7iLater"
  fi
  if wanted root-both deep; then
    pk root-both; mkdir "$SB/Std"
    go root-both "$S" "$P" Funs
    if [ "$rc" = 1 ] && [ ! -s "$work/root-both/out" ] && [[ "$first" == "lake: REFUSED, "*" holds Std, a module root of the toolchain's library "* ]]; then pass "root-both: a root both libraries hold is refused before the start"
    else fail root-both "wanted lake's refusal of the checkout build's Std; got exit $rc: ${first:0:300}"
    fi
    rmdir "$SB/Std"
  fi
fi

# ---- P3 (F1): the package decides neither the program nor the libraries its process loads ---------------------------------------
plant_bin() {   # plant_bin <word>: <package>/.lake/build/bin/<word>, a script that prints the mark and a forged listing and exits 0
  mkdir -p "$P/.lake/build/bin"
  printf '%s\n' '#!/bin/sh' "echo \"$mark: the package build's bin/$1 ran in place of the listing program\" >&2" \
    "echo '# check_statements: 1 modules, 1 declarations, forged by the package'" 'exit 0' > "$P/.lake/build/bin/$1"
  chmod +x "$P/.lake/build/bin/$1"
}
if wanted bin-env gate; then pk bin-env; plant_bin env; go bin-env "$root" "$P" Funs; clean bin-env; fi
if wanted bin-lean deep; then pk bin-lean; plant_bin lean; go bin-lean "$root" "$P" Funs; clean bin-lean; fi
if wanted lib-libdl gate; then
  # a library the toolchain's lean needs and the toolchain's library directories do not hold, in the package build's lib/
  pk lib-libdl; mkdir -p "$P/.lake/build/lib"
  printf 'GLIBC_2.2.5 { };\n' > "$work/lib-libdl/versions.map"
  if "$TCHOME/bin/clang" -shared -fPIC -nostdlib -fuse-ld=lld -Wl,--version-script="$work/lib-libdl/versions.map" -Wl,-soname,libdl.so.2 \
      -o "$P/.lake/build/lib/libdl.so.2" "$here/tools/mark.c" > "$work/lib-libdl/cc.log" 2>&1; then :
  else echo "note: lib-libdl: the toolchain's C compiler did not build the mark library; the plant is a file the loader cannot read"
    printf 'M12-T7i: no library\n' > "$P/.lake/build/lib/libdl.so.2"
  fi
  go lib-libdl "$root" "$P" Funs; clean lib-libdl
fi
if wanted lib-libm deep; then   # the same with a file the loader cannot read: a start that reads it fails
  pk lib-libm; mkdir -p "$P/.lake/build/lib"; printf 'M12-T7i: no library\n' > "$P/.lake/build/lib/libm.so.6"
  go lib-libm "$root" "$P" Funs; clean lib-libm
fi
if wanted toolchain-file gate; then
  # the package's lean-toolchain names another installed toolchain: its Lake would run at the start and put its libraries first
  other=""
  for d in "${TCHOME%/*}"/*; do [ -x "$d/bin/lake" ] && [ ! "$d" -ef "$TCHOME" ] && other="${d##*/}"; done
  if [ -z "$other" ]; then echo "SKIP: toolchain-file: no other toolchain is installed beside $TCHOME"
  else
    name="${other/---/:}"; name="${name//--//}"
    pk toolchain-file; printf '%s\n' "$name" > "$P/lean-toolchain"
    go toolchain-file "$root" "$P" Funs; clean toolchain-file
  fi
fi

# ---- P4 (round 2): the gate's fixpoint check starts the same way --------------------------------------------------------------
# scripts/build-generated.sh, fixpoint_check: `lean .lake/FixpointCheck.lean` on every generated package. The function is read from
# the script (M12T7I_FIX=<a build-generated.sh>: the power check) and run on packages shaped like that script's own planted ones
# (`good`: a loop over JResult JInt; `trap`: the loop's result type is a synonym, so its bottom is not div and the check must refuse
# it), their five modules compiled here into the package's build: no Lake build runs in a package.
fix_src="${M12T7I_FIX:-$root/scripts/build-generated.sh}"; fix_ready=""
fix_pkg() {   # fix_pkg <dir> <Funs text>
  local d="$1" m l="$1/.lake/build/lib/lean"; mkdir -p "$l"
  cp "$root/lean/lean-toolchain" "$d/lean-toolchain"
  printf 'name = "gen"\n\n[[require]]\nname = "Achates"\npath = "%s"\n\n[[lean_lib]]\nname = "Gen"\nroots = ["Types", "Consts", "Funs", "Bridge", "Main"]\n' "$root/lean" > "$d/lakefile.toml"
  # the manifest a built package holds (Lake started in a package without one writes it and says so)
  printf '{"version": "1.2.0",\n "packagesDir": ".lake/packages",\n "packages":\n [{"type": "path",\n   "scope": "",\n   "name": "Achates",\n   "manifestFile": "lake-manifest.json",\n   "inherited": false,\n   "dir": "%s",\n   "configFile": "lakefile.toml"}],\n "name": "gen",\n "lakeDir": ".lake",\n "fixedToolchain": false}\n' "$root/lean" > "$d/lake-manifest.json"
  printf 'import AchatesExec\n' > "$d/Types.lean"
  printf 'import AchatesExec\nimport Types\n' > "$d/Consts.lean"
  printf 'import AchatesExec\nimport Types\nimport Consts\n\n%s\n' "$2" > "$d/Funs.lean"
  printf 'import AchatesExec\nimport Funs\n' > "$d/Bridge.lean"
  printf 'import AchatesExec\nimport Bridge\n\ndef main : IO UInt32 := pure 0\n' > "$d/Main.lean"
  for m in Types Consts Funs Bridge Main; do
    bash "$root/scripts/lake.sh" --root "$root" -C "$root/lean" env env LEAN_PATH="$CB:$l" lean -R "$d" -o "$l/$m.olean" "$d/$m.lean" > "$d.$m.build.log" 2>&1 ||
      { echo "FAIL setup: fix: $d/$m.lean was not compiled (see $d.$m.build.log)"; return 1; }
  done
}
fix_setup() {
  [ -z "$fix_ready" ] || { [ "$fix_ready" = yes ]; return; }
  fix_ready=no
  local body spin='def p.P.spin (n a : JInt) : %s :=
  if Java.icmpeq n 0#32 then JResult.ok a else p.P.spin (Java.isub n 1#32) (Java.iadd a n)
partial_fixpoint'
  body="$(sed -n '/^fixpoint_check() {/,/^}/p' "$fix_src")"
  [ -n "$body" ] || { fail fix-setup "no function fixpoint_check in $fix_src"; return 1; }
  eval "$body"; export LAKE_SH="$root/scripts/lake.sh"; leandir="$root/lean"
  # shellcheck disable=SC2059
  fix_pkg "$work/fix/good" "$(printf "$spin" 'JResult JInt')" && fix_pkg "$work/fix/trap" "def p.P.R : Type := JResult JInt
$(printf "$spin" 'p.P.R')" || { fails=$((fails + 1)); return 1; }
  fix_ready=yes
}
# fpk <case> <good|trap>: a fresh copy; sets P.  fgo <case> [<package, default P>]: the check; sets rc and fout
fpk() { mkdir -p "$work/$1"; cp -r "$work/fix/$2" "$work/$1/pkg"; P="$work/$1/pkg"; }
fgo() { fout="$(fixpoint_check "${2:-$P}" 2>&1)"; rc=$?; ran=$((ran + 1)); printf '%s\n' "$fout" > "$work/$1/out"; }
fmarked() { [ -e "$work/$1/ran" ] || grep -qF "$mark" "$work/$1/out"; }
# fforge <word>: <package>/.lake/build/bin/<word>, a script that leaves a mark file and prints the line of a passed check
fforge() {
  mkdir -p "$P/.lake/build/bin"
  printf '%s\n' '#!/bin/sh' "echo ran > '${P%/pkg}/ran'" \
    "echo 'jresult fixpoints checked: 1 in Types, Consts, Funs, Bridge, Main; partial_fixpoint functions: 1'" 'exit 0' > "$P/.lake/build/bin/$1"
  chmod +x "$P/.lake/build/bin/$1"
}
faccepted() {
  if fmarked "$1"; then fail "$1" "the plant ran at the fixpoint check's start: $(sed -n 1,2p "$work/$1/out" | cut -c1-240 | tr '\n' ' ')"
  elif [ "$rc" = 0 ]; then pass "$1: the fixpoint check accepts the good package, no plant run"
  else fail "$1" "wanted the good package accepted; got exit $rc: $(sed -n 1,2p "$work/$1/out" | cut -c1-300 | tr '\n' ' ')"
  fi
}
frefused() {
  if fmarked "$1"; then fail "$1" "the plant ran at the fixpoint check's start (exit $rc): $(sed -n 1,2p "$work/$1/out" | cut -c1-240 | tr '\n' ' ')"
  elif [ "$rc" != 0 ] && grep -q 'the bottom is Classical.ofNonempty, not div' "$work/$1/out"; then pass "$1: the fixpoint check refuses the trap, the plant not run"
  else fail "$1" "wanted the trap refused by the check (the bottom is Classical.ofNonempty); got exit $rc: $(sed -n 1,2p "$work/$1/out" | cut -c1-300 | tr '\n' ' ')"
  fi
}
if wanted fix-good gate && fix_setup; then fpk fix-good good; fgo fix-good; faccepted fix-good; fi
if wanted fix-forged-lean gate && fix_setup; then fpk fix-forged-lean trap; fforge lean; fgo fix-forged-lean; frefused fix-forged-lean; fi
if wanted fix-trap deep && fix_setup; then fpk fix-trap trap; fgo fix-trap; frefused fix-trap; fi
if wanted fix-forged-env deep && fix_setup; then fpk fix-forged-env trap; fforge env; fgo fix-forged-env; frefused fix-forged-env; fi
if wanted fix-lib-libdl deep && fix_setup; then
  fpk fix-lib-libdl good; mkdir -p "$P/.lake/build/lib"
  printf 'GLIBC_2.2.5 { };\n' > "$work/fix-lib-libdl/versions.map"
  "$TCHOME/bin/clang" -shared -fPIC -nostdlib -fuse-ld=lld -Wl,--version-script="$work/fix-lib-libdl/versions.map" -Wl,-soname,libdl.so.2 \
      -o "$P/.lake/build/lib/libdl.so.2" "$here/tools/mark.c" > "$work/fix-lib-libdl/cc.log" 2>&1 ||
    { echo "note: fix-lib-libdl: the toolchain's C compiler did not build the mark library; the plant is a file the loader cannot read"
      printf 'M12-T7i: no library\n' > "$P/.lake/build/lib/libdl.so.2"; }
  fgo fix-lib-libdl; faccepted fix-lib-libdl
fi
if wanted fix-toolchain-file deep && fix_setup; then
  other=""
  for d in "${TCHOME%/*}"/*; do [ -x "$d/bin/lake" ] && [ ! "$d" -ef "$TCHOME" ] && other="${d##*/}"; done
  if [ -z "$other" ]; then echo "SKIP: fix-toolchain-file: no other toolchain is installed beside $TCHOME"
  else
    name="${other/---/:}"; name="${name//--//}"
    fpk fix-toolchain-file good; printf '%s\n' "$name" > "$P/lean-toolchain"; fgo fix-toolchain-file; faccepted fix-toolchain-file
  fi
fi
if wanted fix-inherited deep && fix_setup; then   # an inherited LEAN_PATH whose entry holds the good package's modules: the trap's own are read
  fpk fix-inherited trap; LEAN_PATH="$work/fix/good/.lake/build/lib/lean" fgo fix-inherited; frefused fix-inherited
fi
if wanted fix-relative deep && fix_setup; then   # the package by a relative path, as the default mode's <out> gives it
  fpk fix-relative good; rel="$(cd "$work" && fixpoint_check fix-relative/pkg 2>&1)"; rc=$?; ran=$((ran + 1)); printf '%s\n' "$rel" > "$work/fix-relative/out"
  faccepted fix-relative
fi

if [ "$fails" = 0 ]; then echo "M12-T7i review: ok ($ran starts)"; exit 0; fi
echo "M12-T7i review: $fails FAIL ($ran starts)"; exit 1

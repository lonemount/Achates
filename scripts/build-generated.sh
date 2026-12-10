#!/usr/bin/env bash
# The build of generated code (PLAN §9.1 check 5; M1-T6b): the Lake packages of the active fixtures and built compilers
# (`achates fixtures lean`: up to sixteen fixtures of one compiler and directory to a package, M2-T9) are checked and built against lean/.
#   1. every executable module (Types, Consts, Funs, Ir, Bridge, Main; not Tv, the proof module, which imports AchatesProof and which no executable
#      module imports) imports only modules of the AchatesExec library and its own package (D7; Main alone imports Ir), and holds none of the four words
#      sorry, axiom, implemented_by, unsafe, in any capitalization (the emitter promises none as a substring: docs/naming.md);
#   2. `lake build` of each package prints nothing but Lake's progress lines (no warning, no error, no PANIC: a PANIC line
#      exits 0 and would pass otherwise), and the executable answers `--list`;
#   3. the fixpoint check (M2-T3c, D2's silent fallback bottom; AchatesProof.FixpointCheck, decision "M2-T3a"): a file of its own,
#      `import Main`, `import AchatesProof.FixpointCheck`, `#assert_all_jresult_fixpoints_in Types Consts Funs Bridge Main`, run
#      by `lake env lean` after the package's build: Lake is started in lean/ and the package's directory is given to `lean` by `env -C`, with
#      `LEAN_PATH` lean/'s build then the package's build (the order the package's own Lake gives, measured), so no word of the start is
#      looked up on a `PATH` that holds the package's `.lake/build/bin`, the check's process loads no library from the package's
#      `.lake/build/lib`, and the package's `lean-toolchain` and configuration are not read at the start (M12-T7i, round 1, F1;
#      docs/notes/m12-t7i.md). It must print one line and exit 0, and the number of
#      `partial_fixpoint` functions that line gives must equal the number of lines of the package's files that start with
#      `partial_fixpoint`, so a scan that did not see the loops cannot pass. The executable imports nothing of it (D7).
#      It runs on every package, one with no loop included. Planted and caught (`--planted`, run beside the packages): a package
#      whose loop's result type is a `def` synonym of `JResult _` (no CCPO instance found: D2's trap), and one whose bottom is
#      `ok 0` (a local instance), each of which builds with no warning and which the check must refuse; and a good one that it
#      must accept.
# Run `bin/achates fixtures build --out build/fixtures` and `lake build AchatesExec` (in lean/) first. Lake builds each
# package incrementally in its own .lake/; the packages build side by side (JOBS, default 4).
# Checks 2 and 3 are memoized per package (PLAN §10.3, scripts/memo.sh; M3-T13d): a pass is recorded under the SHA-256 of the package's files
# (but .lake/; its lakefile and manifest with the path of lean/ replaced, so a checkout elsewhere has the same key), of the runtime (the one function,
# `achates affected --runtime-key`: frontend/verify RuntimeKey, whole today), of the files that the fixpoint check imports (all of lean/AchatesProof/,
# hashed whole: no key reads Lean as text), of the versions of Lake and Lean, and of this script. A file of lean/ outside the runtime and AchatesProof
# (the conformance runner, a spike) is in no key; before, every file of lean/ was. A package with a recorded pass is not built again, and only the packages
# whose key has no pass are built; a key that cannot be computed is a miss: every package is built and none is recorded. Check 1 runs for every package
# each time (it is a grep).
#   scripts/build-generated.sh [<out>]     <out> defaults to build/fixtures-lean
#   scripts/build-generated.sh --self-test   with a Lake that is a script, in a scratch directory
#   scripts/build-generated.sh --planted     the planted failures of check 3, with the real Lake (also run by the default mode)
set -uo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
script="$PWD/scripts/build-generated.sh"
# shellcheck source=scripts/memo.sh
. scripts/memo.sh

leandir="$PWD/lean"
export LAKE_SH="$PWD/scripts/lake.sh"   # the one way Lake runs (M8-T5p): its check of the checkout runs before every call below

# runtime_key: the runtime part of every key, from the one function that computes it (frontend/verify RuntimeKey, through the CLI: one JVM start for all packages).
# ACHATES_CLI names another command (the self-test's stand-in).
runtime_key() { "${ACHATES_CLI:-bin/achates}" affected --runtime-key --lean-dir "$leandir"; }

# base_key: the part of a package's key that every package shares: the runtime, the files the fixpoint check imports (all of lean/AchatesProof/, hashed whole),
# the tools and this script. Fails when the runtime's key cannot be computed.
base_key() {
  local tools rt proof
  rt="$(runtime_key)" && [ -n "$rt" ] || return 1
  proof="$( cd "$leandir" && find AchatesProof -type f -print0 2> /dev/null | sort -z | xargs -0 -r sha256sum | sha256sum )"
  tools="$( { bash "$LAKE_SH" -C "$leandir" --version; bash "$LAKE_SH" -C "$leandir" env lean --version; uname -sm; } 2>&1 )"
  memo_key "build-generated.sh package" "$(sha256sum < "$script")" "$tools" "$rt" "$proof"
}

# pkg_key <package dir>: the memo key of the package's pass. BASE_KEY and LEAN_DIR are exported.
pkg_key() {
  local files
  [ -n "$BASE_KEY" ] || return 1   # the base key could not be computed: no key, so a miss
  files="$( cd "$1" && find . -path ./.lake -prune -o -type f -print0 | sort -z | while IFS= read -r -d '' f; do
              printf '%s\0' "$f"
              case "$f" in ./lakefile.toml|./lake-manifest.json) sed "s|$LEAN_DIR|<lean>|g" "$f" ;; *) cat "$f" ;; esac | sha256sum
            done | sha256sum )"
  memo_key "$BASE_KEY" "$files"
}

# lake_build <package dir>: `lake build` in the package; 0 when it exits 0 and prints nothing but Lake's progress lines. Else prints
# the log on stderr under a line that names the package.
lake_build() {
  local p="$1" log rc
  log="$(bash "$LAKE_SH" -C "$p" build 2>&1)"; rc=$?
  if [ "$rc" != 0 ] || grep -qvE '^(info: .*|✔ \[[0-9]+/[0-9]+\] (Built|Replayed|Compiled|Linked) .*|Build completed successfully.*)$' <<<"$log"; then
    echo "build of generated code: $p: lake build exit $rc, output:" >&2
    echo "$log" >&2
    return 1
  fi
}

# fixpoint_check <package dir>: check 3, on a package that has been built (and with AchatesProof.FixpointCheck built in lean/).
# The file is written under the package's .lake/, which no key and no check reads, so the package's own files do not change.
# Lake runs in lean/ (LEAN_DIR in a worker of build_packages, which does not inherit leandir), never in the package: header, item 3.
fixpoint_check() {
  local p="$1" f out rc lines found pa ld="${leandir:-${LEAN_DIR:-}}"
  [[ "$ld" == /* ]] || { echo "build of generated code: $p: the fixpoint check has no absolute lean/ to start Lake in (${ld:-none})" >&2; return 1; }
  mkdir -p "$p/.lake"
  pa="$(CDPATH='' cd -- "$p" && pwd)" || { echo "build of generated code: $p: cannot enter the package" >&2; return 1; }
  [[ "$ld$pa" != *:* ]] || { echo "build of generated code: $p: the fixpoint check's search path would hold ':', the separator ($ld, $pa)" >&2; return 1; }
  f="$p/.lake/FixpointCheck.lean"
  printf 'import Main\nimport AchatesProof.FixpointCheck\n\n#assert_all_jresult_fixpoints_in Types Consts Funs Bridge Main\n' > "$f"
  out="$(bash "$LAKE_SH" -C "$ld" env env -C "$pa" "LEAN_PATH=$ld/.lake/build/lib/lean:$pa/.lake/build/lib/lean" lean .lake/FixpointCheck.lean 2>&1)"; rc=$?
  if [ "$rc" != 0 ]; then
    echo "build of generated code: $p: the fixpoint check fails (exit $rc; a loop whose bottom is not div, or a partial def):" >&2
    echo "$out" >&2
    return 1
  fi
  lines="$(cat "$p"/{Types,Consts,Funs,Bridge,Main}.lean | grep -c '^partial_fixpoint' || true)"
  found="$(sed -nE 's/^jresult fixpoints checked: [0-9]+ in Types, Consts, Funs, Bridge, Main; partial_fixpoint functions: ([0-9]+)$/\1/p' <<<"$out")"
  if [ "$(wc -l <<<"$out")" != 1 ] || [ -z "$found" ] || [ "$found" != "$lines" ]; then
    echo "build of generated code: $p: the fixpoint check found ${found:-no count} partial_fixpoint function(s) and the text has $lines; its output:" >&2
    echo "$out" >&2
    return 1
  fi
}

# one <package dir>: build it, check what it printed, run --list, run the fixpoint check; prints "hit <dir>" when the pass was recorded before.
# report <hit|built|failed> <package dir>: a line in $BUILD_REPORT (set by the deep tier's proof of the keys, which compares a run that reads the records with one that has none).
report() { [ -z "${BUILD_REPORT:-}" ] || echo "$1 $2" >> "$BUILD_REPORT"; }

one() {
  local p="$1" entry="" key
  if key="$(pkg_key "$p")"; then entry="$(memo_path "$key")"; fi   # a key that cannot be computed counts as a miss: the package is built and no pass is recorded
  if [ -n "$entry" ] && [ -f "$entry" ]; then report hit "$p"; echo "hit $p"; return 0; fi
  lake_build "$p" || { report failed "$p"; return 1; }
  if ! "$p/.lake/build/bin/main" --list > /dev/null; then
    echo "build of generated code: $p: the executable fails on --list" >&2
    report failed "$p"; return 1
  fi
  fixpoint_check "$p" || { report failed "$p"; return 1; }
  [ -z "$entry" ] || memo_record "$entry" "build of generated code: $p"
  report built "$p"; echo "built $p"
}
export -f report one lake_build fixpoint_check pkg_key memo_key memo_path memo_dir memo_record

# plant <dir> <Funs.lean body>: a package shaped like a generated one (the five modules, the same lakefile), with the given text
# after the imports of its Funs. Hand-written: the emitter never writes what the planted packages hold.
plant() {
  local d="$1"
  mkdir -p "$d"
  cp "$leandir/lean-toolchain" "$d/lean-toolchain"
  printf 'name = "gen"\ndefaultTargets = ["main"]\nleanOptions = { autoImplicit = false, compiler.reuse = false }\nmoreLeancArgs = ["-fno-inline-functions"]\n\n[[require]]\nname = "Achates"\npath = "%s"\n\n[[lean_lib]]\nname = "Gen"\nroots = ["Types", "Consts", "Funs", "Bridge"]\n\n[[lean_exe]]\nname = "main"\nroot = "Main"\n' "$leandir" > "$d/lakefile.toml"
  printf 'import AchatesExec\n' > "$d/Types.lean"
  printf 'import AchatesExec\nimport Types\n' > "$d/Consts.lean"
  { printf 'import AchatesExec\nimport Types\nimport Consts\n\n'; cat; } > "$d/Funs.lean"
  printf 'import AchatesExec\nimport Funs\n' > "$d/Bridge.lean"
  printf 'import AchatesExec\nimport Bridge\n\ndef main : IO UInt32 := pure 0\n' > "$d/Main.lean"
}

# planted: the failures of check 3, planted in packages that build with no warning, and a good package as the control (D2's trap, M2-T3c).
#   good        a loop over JResult JInt: accepted, one partial_fixpoint function
#   trap-synonym the loop's result type is a `def` synonym of JResult JInt: no CCPO instance is found, Lean takes an arbitrary bottom
#   trap-bottom  a local CCPO instance of JResult JInt whose bottom is `ok 0`: the loop that never ends is `ok 0`
# Memoized on the base key (the runtime, the files of the check, the tools and this script). MAIN_BASE_KEY is set by the default mode so that the two do not compute it twice.
planted() {
  local t entry out rc bad=0
  local bk="${MAIN_BASE_KEY-$(base_key)}"
  if [ -n "$bk" ]; then entry="$(memo_path "$(memo_key "build-generated.sh planted" "$bk")")"; else entry=""; fi
  if [ -n "$entry" ] && [ -f "$entry" ]; then echo "planted failures: recorded pass"; return 0; fi
  t="$(mktemp -d)"; trap 'rm -rf "$t"' RETURN
  plant "$t/good" <<'LEAN'
def p.P.spin (n a : JInt) : JResult JInt :=
  if Java.icmpeq n 0#32 then JResult.ok a else p.P.spin (Java.isub n 1#32) (Java.iadd a n)
partial_fixpoint
LEAN
  plant "$t/trap-synonym" <<'LEAN'
def p.P.R : Type := JResult JInt

def p.P.spin (n a : JInt) : p.P.R :=
  if Java.icmpeq n 0#32 then JResult.ok a else p.P.spin (Java.isub n 1#32) (Java.iadd a n)
partial_fixpoint
LEAN
  plant "$t/trap-bottom" <<'LEAN'
local instance p.P.otherBottom : Lean.Order.CCPO (JResult JInt) :=
  inferInstanceAs (Lean.Order.CCPO (Lean.Order.FlatOrder (JResult.ok 0#32)))

def p.P.spin (n a : JInt) : JResult JInt :=
  if Java.icmpeq n 0#32 then JResult.ok a else p.P.spin (Java.isub n 1#32) (Java.iadd a n)
partial_fixpoint
LEAN
  local p
  for p in good trap-synonym trap-bottom; do
    # each builds with nothing but Lake's progress lines: the trap is silent, which is what the check is for
    if ! lake_build "$t/$p"; then echo "build of generated code: planted package $p does not build clean" >&2; bad=1; fi
  done
  [ "$bad" = 0 ] || return 1
  fixpoint_check "$t/good" || { echo "build of generated code: the check refuses the good planted package" >&2; return 1; }
  out="$(fixpoint_check "$t/trap-synonym" 2>&1)"; rc=$?
  if [ "$rc" = 0 ] || ! grep -q 'Classical.ofNonempty' <<<"$out"; then
    echo "build of generated code: the check did not refuse the planted loop whose result type has no CCPO instance (exit $rc):" >&2; echo "$out" >&2; bad=1
  fi
  out="$(fixpoint_check "$t/trap-bottom" 2>&1)"; rc=$?
  if [ "$rc" = 0 ] || ! grep -q 'not from JResult.instCCPO' <<<"$out"; then
    echo "build of generated code: the check did not refuse the planted package whose bottom is not div (exit $rc):" >&2; echo "$out" >&2; bad=1
  fi
  [ "$bad" = 0 ] || return 1
  [ -z "$entry" ] || memo_record "$entry" "build of generated code: planted failures"
  echo "build of generated code: planted failures caught (a loop with no CCPO instance, a bottom that is not div), the good package accepted"
}

# lean_build_check: build the runtime, its object files (AchatesExec:static.export: the default facet builds none, and packages built side by side that find them missing
# each build them in the same files, which fails now and then: M4-T14, docs/notes/m3-close-lake-race.md) and AchatesProof.FixpointCheck in lean/ (what the check file imports); a no-op when the gate has built them. The
# runtime must build with no warning: Lake replays a library's warnings in the build of every package that imports it, and a package's pass is kept while the
# runtime is the same, so the runtime is checked here, once, instead of by accident in each package that is built.
lean_build_check() {
  local log
  if ! log="$(bash "$LAKE_SH" -C "$leandir" build AchatesExec AchatesExec:static.export AchatesProof.FixpointCheck 2>&1)"; then
    echo "build of generated code: lake build AchatesExec AchatesExec:static.export AchatesProof.FixpointCheck (in lean/) fails:" >&2; echo "$log" >&2; return 1
  fi
  if grep -q "warning:" <<<"$log"; then
    echo "build of generated code: the Lean runtime builds with a warning (a package would show it too):" >&2; grep -B1 -A3 "warning:" <<<"$log" >&2; return 1
  fi
}

# Exact module names from the library's root and source tree; neither a namespace prefix nor proof modules are admitted.
# The package's own modules are Types, Consts, Funs, Bridge and Ir (the term Main runs), and Tv (the proof module); Tv is not
# on the list: no executable module imports it, and Tv itself is not an executable module (it imports AchatesProof). Main
# alone may import Ir (build_packages adds it for Main).
allowed_imports() {
  printf 'import Types\nimport Consts\nimport Funs\nimport Bridge\n'
  [ ! -f "$leandir/AchatesExec.lean" ] || printf 'import AchatesExec\n'
  find "$leandir/AchatesExec" -type f -name '*.lean' -printf '%P\n' | sed 's|/|.|g; s|\.lean$||; s|^|import AchatesExec.|'
}

# build_packages <out>: check and build the packages of <out>; 0 when all pass. Those are the ones that `achates fixtures lean` listed in <out>/.packages
# (M6-flake9): build/fixtures-lean also holds the packages that differential and evidence runs of some of the fixtures write and build in (a single fixture's,
# where the whole plan has a pack), which that run may be building in this moment and which a change of the plan leaves behind. Without the list (a directory
# that `fixtures lean` did not write) they are all the directories under <out> that hold a lakefile.toml.
build_packages() {
  local out="$1" jobs="${JOBS:-4}" pkgs p bad=0 results allowed
  if [ -f "$out/.packages" ]; then
    pkgs=(); while IFS= read -r p; do [ -z "$p" ] || pkgs+=("$out/$p"); done < "$out/.packages"
  else
    mapfile -t pkgs < <(find "$out" -name lakefile.toml -printf '%h\n' | sort)
  fi
  if [ "${#pkgs[@]}" = 0 ]; then echo "build of generated code: no package under $out" >&2; return 1; fi
  allowed="$(allowed_imports)"
  for p in "${pkgs[@]}"; do
    # imports: each import line names an existing library module or a module of the package; the executable's modules are the
    # six below (Tv is the proof module and is no executable module), and only Main imports Ir
    if grep -hE '^import ' "$p"/{Types,Consts,Funs,Ir,Bridge}.lean | grep -vxF -f <(printf '%s\n' "$allowed") \
       || grep -hE '^import ' "$p/Main.lean" | grep -vxF -f <(printf '%s\nimport Ir\n' "$allowed"); then
      echo "build of generated code: $p: an import outside AchatesExec and the package (D7)" >&2; bad=1
    fi
    if grep -inE 'sorry|axiom|implemented_by|unsafe' "$p"/{Types,Consts,Funs,Ir,Bridge,Main}.lean; then
      echo "build of generated code: $p: a forbidden word in generated code" >&2; bad=1
    fi
  done
  [ "$bad" = 0 ] || return 1
  BASE_KEY="${MAIN_BASE_KEY-$(base_key)}"; LEAN_DIR="$leandir"; export BASE_KEY LEAN_DIR
  [ -n "$BASE_KEY" ] || echo "build of generated code: the runtime's key cannot be computed (achates affected --runtime-key): every package is built and none is recorded" >&2
  if results="$(printf '%s\0' "${pkgs[@]}" | xargs -0 -n 1 -P "$jobs" bash -c 'one "$0"')"; then
    echo "build of generated code: ${#pkgs[@]} package(s), $(grep -c '^hit ' <<<"$results") with a recorded pass, $(grep -c '^built ' <<<"$results") built with no warning, each executable lists its registry"
  else
    return 1
  fi
}

self_test() {
  local t bad=0 out n
  t="$(mktemp -d)"; trap 'rm -rf "$t"' RETURN
  export ACHATES_CACHE="$t/cache"
  mkdir -p "$t/bin" "$t/lean/AchatesExec" "$t/out"
  # a Lake that records its builds, and fails on a package whose Funs.lean says WARN
  cat > "$t/bin/lake" <<SH
#!/usr/bin/env bash
case "\${1:-}" in
  --version) echo "Lake version fake"; exit 0 ;;
  build)
    echo "\$PWD: \$*" >> "$t/lakeargs"
    echo "\$PWD" >> "$t/builds"
    if grep -q WARN Funs.lean; then echo "warning: Funs.lean: declaration uses sorry-ish"; exit 0; fi
    mkdir -p .lake/build/bin; printf '#!/bin/sh\necho x\n' > .lake/build/bin/main; chmod +x .lake/build/bin/main
    echo "✔ [1/1] Built Gen"; echo "Build completed successfully."; exit 0 ;;
  env)
    # lake env lean --version: the tools string (scripts/lake.sh is the one way Lake runs); not the fixpoint check
    if [ "\${2:-}" = lean ] && [ "\${3:-}" = --version ]; then echo "Lean (version fake)"; exit 0; fi
    # lake env env -C <package> LEAN_PATH=... lean <file>: the fixpoint check, Lake started in lean/; TRAP in Funs.lean is a loop it refuses,
    # MISCOUNT a scan that counts one function too many
    echo "\$PWD: \$*" >> "$t/fixstarts"
    if [ "\${2:-}" != env ] || [ "\${3:-}" != -C ] || ! cd "\${4:-}"; then echo "stand-in lake: not the fixpoint check's start: \$*"; exit 3; fi
    echo "\$PWD" >> "$t/checks"
    if grep -q TRAP Funs.lean; then echo "FixpointCheck.lean:4:0: error: p.P.spin: the bottom is Classical.ofNonempty, not div"; exit 1; fi
    n=\$(cat Types.lean Consts.lean Funs.lean Bridge.lean Main.lean | grep -c '^partial_fixpoint'); m=\$n; grep -q MISCOUNT Funs.lean && m=\$((n + 1))
    echo "jresult fixpoints checked: \$n in Types, Consts, Funs, Bridge, Main; partial_fixpoint functions: \$m"; exit 0 ;;
esac
SH
  printf '#!/usr/bin/env bash\necho "Lean (version fake)"\n' > "$t/bin/lean"; chmod +x "$t/bin/lake" "$t/bin/lean"
  # a stand-in for `achates affected --runtime-key --lean-dir <dir>`: the hash of the runtime's files (the real function is RuntimeKey of frontend/verify)
  cat > "$t/bin/cli" <<'SH'
#!/usr/bin/env bash
dir=""; while [ $# -gt 0 ]; do case "$1" in --lean-dir) dir="$2"; shift ;; esac; shift; done
{ cat "$dir/AchatesExec.lean" "$dir/lakefile.toml" 2> /dev/null; find "$dir/AchatesExec" -name '*.lean' | sort | xargs -r cat; } | sha256sum
SH
  chmod +x "$t/bin/cli"; export ACHATES_CLI="$t/bin/cli"
  export PATH="$t/bin:$PATH"
  leandir="$t/lean"; echo "def a := 1" > "$t/lean/AchatesExec.lean"; echo "def sem := 1" > "$t/lean/AchatesExec/Sem.lean"
  local i f
  for i in 1 2 3; do
    mkdir -p "$t/out/p$i"
    # the seven-module package: Main imports Ir (the term it runs), Ir imports the runtime's Sem, Tv (imports AchatesProof) is no executable module
    for f in Types Consts Funs Bridge; do echo "import AchatesExec" > "$t/out/p$i/$f.lean"; done
    printf 'import AchatesExec\nimport Bridge\nimport Ir\n' > "$t/out/p$i/Main.lean"
    echo "import AchatesExec.Sem" > "$t/out/p$i/Ir.lean"
    printf 'import AchatesProof\nimport Ir\nimport Funs\n' > "$t/out/p$i/Tv.lean"
    echo "-- package $i" >> "$t/out/p$i/Main.lean"   # distinct: packages with the same files have the same key, and one pass stands for them all (a parallel run would build one or all, by chance)
    printf 'name = "gen"\n[[require]]\nname = "Achates"\npath = "%s"\n' "$leandir" > "$t/out/p$i/lakefile.toml"
  done
  builds() { [ -f "$t/builds" ] && wc -l < "$t/builds" || echo 0; }
  checks() { [ -f "$t/checks" ] && wc -l < "$t/checks" || echo 0; }
  check() { if [ "$2" = 0 ]; then echo "self-test ok: $1"; else echo "self-test FAIL: $1"; bad=1; fi; }

  build_packages "$t/out" > "$t/log" 2>&1; check "a first run builds every package" "$([ "$(builds)" = 3 ] && echo 0 || echo 1)"
  build_packages "$t/out" > "$t/log" 2>&1; check "a second run builds none, and says so" "$([ "$(builds)" = 3 ] && grep -q '3 with a recorded pass, 0 built' "$t/log" && echo 0 || echo 1)"
  echo "-- changed" >> "$t/out/p2/Funs.lean"
  build_packages "$t/out" > "$t/log" 2>&1; check "a changed package file builds that package only" "$([ "$(builds)" = 4 ] && tail -1 "$t/builds" | grep -q p2 && echo 0 || echo 1)"
  echo "def b := 2" >> "$t/lean/AchatesExec.lean"
  build_packages "$t/out" > "$t/log" 2>&1; check "a changed runtime builds every package" "$([ "$(builds)" = 7 ] && echo 0 || echo 1)"
  mkdir -p "$t/lean/Conformance" "$t/lean/Spikes"; echo "def runner := 1" > "$t/lean/Conformance/Main.lean"; echo "def spike := 1" > "$t/lean/Spikes/S.lean"
  build_packages "$t/out" > "$t/log" 2>&1; check "a file of lean/ outside the runtime and AchatesProof (the conformance runner, a spike) is in no key" "$([ "$(builds)" = 7 ] && echo 0 || echo 1)"
  mkdir -p "$t/lean/AchatesProof"; echo "theorem x : True := trivial" > "$t/lean/AchatesProof/FixpointCheck.lean"
  build_packages "$t/out" > "$t/log" 2>&1; check "a file the fixpoint check imports (lean/AchatesProof/) builds every package" "$([ "$(builds)" = 10 ] && echo 0 || echo 1)"
  mkdir -p "$t/lean/.lake"; echo junk > "$t/lean/.lake/y"
  mkdir -p "$t/out/p1/.lake"; echo junk > "$t/out/p1/.lake/z"
  build_packages "$t/out" > "$t/log" 2>&1; check "build outputs under .lake/ are not in a key" "$([ "$(builds)" = 10 ] && echo 0 || echo 1)"
  echo "-- WARN" >> "$t/out/p3/Funs.lean"
  build_packages "$t/out" > "$t/log" 2>&1; rc=$?
  check "a package that builds with a warning fails the step" "$([ "$rc" != 0 ] && [ "$(builds)" = 11 ] && echo 0 || echo 1)"
  build_packages "$t/out" > "$t/log" 2>&1; rc=$?
  check "a failure is never memoized" "$([ "$rc" != 0 ] && [ "$(builds)" = 12 ] && echo 0 || echo 1)"
  sed -i '/WARN/d' "$t/out/p3/Funs.lean"
  # the same packages beside a copy of lean/ elsewhere: the path of lean/ is not in the key
  cp -r "$t/lean" "$t/lean2"; sed -i "s|$t/lean\"|$t/lean2\"|" "$t"/out/p*/lakefile.toml
  leandir="$t/lean2"
  build_packages "$t/out" > "$t/log" 2>&1; check "the path of lean/ is not in a key" "$([ "$(builds)" = 12 ] && echo 0 || echo 1)"
  echo "import Other" > "$t/out/p1/Types.lean"
  build_packages "$t/out" > "$t/log" 2>&1; rc=$?
  check "an import outside AchatesExec fails, and nothing is built" "$([ "$rc" != 0 ] && [ "$(builds)" = 12 ] && echo 0 || echo 1)"
  echo "import AchatesExec" > "$t/out/p1/Types.lean"; echo "theorem t : True := by Sorry" > "$t/out/p1/Funs.lean"
  build_packages "$t/out" > "$t/log" 2>&1; rc=$?
  check "a forbidden word fails, and nothing is built" "$([ "$rc" != 0 ] && [ "$(builds)" = 12 ] && echo 0 || echo 1)"
  # the seven-module package (M12-T4b): Ir is an executable module of the same rules; Main alone imports it; Tv is on no executable import
  echo "import AchatesExec" > "$t/out/p1/Funs.lean"
  build_packages "$t/out" > "$t/log" 2>&1; rc=$?
  check "Main's import of Ir is admitted (Ir imports AchatesExec.Sem; Tv imports AchatesProof and is not scanned as an executable module)" \
    "$([ "$rc" = 0 ] && [ "$(builds)" = 12 ] && grep -qx 'import Ir' "$t/out/p1/Main.lean" && grep -qx 'import AchatesProof' "$t/out/p1/Tv.lean" && ! grep -q 'an import outside' "$t/log" && echo 0 || echo 1)"
  for f in Types Consts Funs Ir Bridge Main; do
    echo "import Tv" >> "$t/out/p1/$f.lean"
    build_packages "$t/out" > "$t/log" 2>&1; rc=$?
    check "$f importing Tv is refused, and nothing is built" "$([ "$rc" != 0 ] && [ "$(builds)" = 12 ] && grep -q 'p1: an import outside AchatesExec and the package' "$t/log" && echo 0 || echo 1)"
    sed -i '$d' "$t/out/p1/$f.lean"
  done
  for f in Types Consts Funs Bridge; do
    echo "import Ir" >> "$t/out/p1/$f.lean"
    build_packages "$t/out" > "$t/log" 2>&1; rc=$?
    check "$f importing Ir is refused (Main alone imports it), and nothing is built" "$([ "$rc" != 0 ] && [ "$(builds)" = 12 ] && grep -q 'p1: an import outside AchatesExec and the package' "$t/log" && echo 0 || echo 1)"
    sed -i '$d' "$t/out/p1/$f.lean"
  done
  echo "import Other" >> "$t/out/p1/Ir.lean"
  build_packages "$t/out" > "$t/log" 2>&1; rc=$?
  check "an import outside AchatesExec in Ir is refused, and nothing is built" "$([ "$rc" != 0 ] && [ "$(builds)" = 12 ] && grep -q 'p1: an import outside AchatesExec and the package' "$t/log" && echo 0 || echo 1)"
  sed -i '$d' "$t/out/p1/Ir.lean"
  for w in sorry axiom implemented_by unsafe; do
    echo "-- $w" >> "$t/out/p1/Ir.lean"
    build_packages "$t/out" > "$t/log" 2>&1; rc=$?
    check "a refused word ($w) in Ir fails, and nothing is built" "$([ "$rc" != 0 ] && [ "$(builds)" = 12 ] && grep -q 'p1: a forbidden word in generated code' "$t/log" && echo 0 || echo 1)"
    sed -i '$d' "$t/out/p1/Ir.lean"
  done
  build_packages "$t/out" > "$t/log" 2>&1; rc=$?
  check "and the packages are as before, so they are admitted again" "$([ "$rc" = 0 ] && [ "$(builds)" = 12 ] && echo 0 || echo 1)"
  # check 3, the fixpoint check (M2-T3c): every built package is checked once; a refusal fails the step and is not memoized;
  # the count it prints must equal the number of partial_fixpoint lines
  local c0; c0="$(checks)"
  printf 'import AchatesExec\n-- reset\n' > "$t/out/p1/Funs.lean"
  build_packages "$t/out" > "$t/log" 2>&1; rc=$?
  check "a package that passes the build is checked, once" "$([ "$rc" = 0 ] && [ "$(checks)" = $((c0 + 1)) ] && echo 0 || echo 1)"
  build_packages "$t/out" > "$t/log" 2>&1; rc=$?
  check "a package with a recorded pass is not checked again" "$([ "$rc" = 0 ] && [ "$(checks)" = $((c0 + 1)) ] && echo 0 || echo 1)"
  printf 'partial_fixpoint\n' >> "$t/out/p2/Funs.lean"
  build_packages "$t/out" > "$t/log" 2>&1; rc=$?
  check "a loop that the check accepts passes" "$([ "$rc" = 0 ] && [ "$(checks)" = $((c0 + 2)) ] && tail -1 "$t/checks" | grep -q p2 && echo 0 || echo 1)"
  check "the fixpoint check starts Lake in lean/, the package given to lean by env -C (M12-T7i, F1)" \
    "$([ "$(tail -1 "$t/fixstarts")" = "$leandir: env env -C $t/out/p2 LEAN_PATH=$leandir/.lake/build/lib/lean:$t/out/p2/.lake/build/lib/lean lean .lake/FixpointCheck.lean" ] && echo 0 || { tail -1 "$t/fixstarts" >&2; echo 1; })"
  echo "TRAP" >> "$t/out/p2/Funs.lean"
  build_packages "$t/out" > "$t/log" 2>&1; rc=$?
  check "a package that the check refuses fails the step, and says why" "$([ "$rc" != 0 ] && grep -q 'p2: the fixpoint check fails' "$t/log" && grep -q Classical.ofNonempty "$t/log" && echo 0 || echo 1)"
  build_packages "$t/out" > "$t/log" 2>&1; rc=$?
  check "a refusal is never memoized" "$([ "$rc" != 0 ] && [ "$(checks)" = $((c0 + 4)) ] && echo 0 || echo 1)"
  sed -i 's/^TRAP$/MISCOUNT/' "$t/out/p2/Funs.lean"
  build_packages "$t/out" > "$t/log" 2>&1; rc=$?
  check "a count that differs from the lines of the text fails" "$([ "$rc" != 0 ] && grep -q 'found 2 partial_fixpoint function(s) and the text has 1' "$t/log" && echo 0 || echo 1)"
  sed -i '/^MISCOUNT$/d' "$t/out/p2/Funs.lean"
  build_packages "$t/out" > "$t/log" 2>&1; rc=$?
  check "the check file is not part of the package, so the keys are the same" "$([ "$rc" = 0 ] && [ ! -e "$t/out/p2/FixpointCheck.lean" ] && echo 0 || echo 1)"
  # a key that cannot be computed counts as a miss (PLAN §10.3, M3-T13d): the packages are built, no pass is recorded
  local b0; b0="$(builds)"
  ACHATES_CLI=false build_packages "$t/out" > "$t/log" 2>&1; rc=$?
  check "keys that cannot be computed (the CLI fails): every package is built" "$([ "$rc" = 0 ] && [ "$(builds)" = $((b0 + 3)) ] && grep -q 'built and none is recorded' "$t/log" && echo 0 || echo 1)"
  ACHATES_CLI=false build_packages "$t/out" > "$t/log" 2>&1; rc=$?
  check "and none is recorded, so the next run builds them all again" "$([ "$rc" = 0 ] && [ "$(builds)" = $((b0 + 6)) ] && echo 0 || echo 1)"
  # the lakefile is in a package's key, and the build settings are in the lakefile (M4-T11d): a changed setting is a miss for that package only
  build_packages "$t/out" > "$t/log" 2>&1; b0="$(builds)"
  sed -i '1i moreLeancArgs = ["-fno-inline-functions"]' "$t/out/p3/lakefile.toml"
  build_packages "$t/out" > "$t/log" 2>&1; rc=$?
  check "a changed build setting in the lakefile builds that package only" "$([ "$rc" = 0 ] && [ "$(builds)" = $((b0 + 1)) ] && tail -1 "$t/builds" | grep -q p3 && echo 0 || echo 1)"
  # the runtime step builds the library's object files too (M4-T14): the target that makes them, in the one `lake build` of lean/
  : > "$t/lakeargs"; lean_build_check > "$t/log" 2>&1; rc=$?
  check "the build of the runtime asks for the object files of the library, once" "$([ "$rc" = 0 ] && [ "$(grep -c "^$leandir: build AchatesExec AchatesExec:static.export " "$t/lakeargs")" = 1 ] && [ "$(wc -l < "$t/lakeargs")" = 1 ] && echo 0 || echo 1)"
  mkdir -p "$leandir/AchatesExec/Jdk"
  for f in Arrays Math System Integer Long; do
    echo '-- library module' > "$leandir/AchatesExec/Jdk/$f.lean"
    echo "import AchatesExec.Jdk.$f" >> "$t/out/p1/Funs.lean"
  done
  build_packages "$t/out" > "$t/log" 2>&1; rc=$?
  check "every existing JDK model module is admitted" "$rc"
  b0="$(builds)"
  for f in AchatesExec.Jdk.Missing AchatesExec.Jdk.Math.Extra AchatesExecPretender AchatesProof.FixpointCheck Conformance.Main; do
    echo "import $f" >> "$t/out/p1/Funs.lean"
    build_packages "$t/out" > "$t/log" 2>&1; rc=$?
    check "an import of $f is refused before any build" "$([ "$rc" != 0 ] && [ "$(builds)" = "$b0" ] && grep -q 'an import outside' "$t/log" && echo 0 || echo 1)"
    sed -i '$d' "$t/out/p1/Funs.lean"
  done
  # the list that `achates fixtures lean` writes (M6-flake9): a package under <out> that it does not name is a differential or evidence run's
  b0="$(builds)"
  cp -r "$t/out/p3" "$t/out/p4"; echo "-- package 4" >> "$t/out/p4/Main.lean"
  printf 'p1\np2\np3\n' > "$t/out/.packages"
  build_packages "$t/out" > "$t/log" 2>&1; rc=$?
  check "a package that the list does not name is not checked, built or counted" "$([ "$rc" = 0 ] && [ "$(builds)" = "$b0" ] && grep -q '^build of generated code: 3 package(s)' "$t/log" && echo 0 || echo 1)"
  printf 'p1\np2\np3\np4\n' > "$t/out/.packages"
  build_packages "$t/out" > "$t/log" 2>&1; rc=$?
  check "and one that it names is built" "$([ "$rc" = 0 ] && [ "$(builds)" = $((b0 + 1)) ] && tail -1 "$t/builds" | grep -q p4 && grep -q '^build of generated code: 4 package(s)' "$t/log" && echo 0 || echo 1)"
  rm "$t/out/.packages"
  [ "$bad" = 0 ] && echo "build-generated self-test: all ok"
  return "$bad"
}

if [ "${1:-}" = --self-test ]; then self_test; exit $?; fi
if [ "${1:-}" = --planted ]; then lean_build_check && planted; exit $?; fi

out="${1:-build/fixtures-lean}"
# shellcheck disable=SC2086
bin/achates fixtures lean --out "$out" ${BUILD_GENERATED_PATHS:-} > /dev/null || exit 1     # BUILD_GENERATED_PATHS: fixture files, for the deep tier's proof of the keys (gate.sh --prove-keys)
# What the check file imports is built once, before the packages (no package's build touches it); the planted failures run beside them.
lean_build_check || exit 1
MAIN_BASE_KEY="$(base_key)"   # once, for the packages and the planted failures; empty when it cannot be computed (a miss everywhere)
plog="$(mktemp)"; trap 'rm -f "$plog"' EXIT
planted > "$plog" 2>&1 &
pp=$!
build_packages "$out"; rc=$?
wait "$pp"; prc=$?
cat "$plog"
[ "$rc" = 0 ] && [ "$prc" = 0 ]

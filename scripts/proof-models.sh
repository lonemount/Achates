#!/usr/bin/env bash
# The model files of the proof regression suite (M8-T4; plan/M8-tasks.md, "M8-T4", item 2). A theorem of lean/ProofRegression/ is about the
# current emitter's output, so the model modules under lean/ProofRegression/Models/ are products, never written by hand: this script
# writes them from the fixture's golden IR by `achates lean` (the call of the fixture build: the IR, its manifest golden, --out), and
# checks that each is what the emitter writes now.
#   scripts/proof-models.sh --update <fixture>...   write the model of each fixture
#   scripts/proof-models.sh --check                 fail when a model file differs from regeneration (make proofs runs this)
#   scripts/proof-models.sh --named                 print the golden files the models name (the gate's key for `proofs` reads them)
#   scripts/proof-models.sh --self-test             a stand-in for `achates`, in a scratch directory under build/
# <fixture> is the golden's path under tests/fixtures/expected/ir/ without `.ir.json`: `javac/java/tricky/Gcd` (the compiler, then the
# fixture's path). Its model is lean/ProofRegression/Models/<path after the compiler>/, here Models/java/tricky/Gcd/, with the modules
# Types, Consts, Funs, Ir and Tv (the model and its translation-validation theorem; the package's Bridge and Main are the executable's), whose imports of one another
# are rewritten to ProofRegression.Models.java.tricky.Gcd.<Module>, and SOURCE, the two goldens the model comes from. An `import
# AchatesExec.<module>` (a model that calls a JDK method imports AchatesExec.Jdk.Math) is the library's: it stays as written when
# lean/AchatesExec/<module>.lean exists; any other import is refused (exit 2). A component of the path must be an identifier (letters,
# digits, underscore; not first a digit). The README rule: a model file is written only by --update.
# Options: --root DIR, a checkout (default: this script's): its lean/ and tests/fixtures/expected/ are read and written, its
# build/ holds the scratch directory. ACHATES_CLI names the command (default: bin/achates of this script's checkout).
# Exit 0 when done or when every model matches (none: it passes), 1 when a model differs, 2 on a usage error, a golden that is missing
# or a command that fails.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

root="$here"
cli="${ACHATES_CLI:-$here/bin/achates}"
MODULES=(Types Consts Funs Ir Tv)
# The suite is defined once (M8-T5m; scripts/proof-suite.sh): the `Models/` directory and its files are the definition's, not a listing of this script's.
# shellcheck source=scripts/proof-suite.sh
. "$here/scripts/proof-suite.sh"

die() { echo "proof-models: $*" >&2; exit 2; }

# regen <ir> <manifest> <modelpath> <outdir>: the emitter's package for the IR, the five modules with their imports rewritten, in <outdir>.
regen() {
  local ir="$1" manifest="$2" mpath="$3" out="$4" pkg f m line lib modelns
  modelns="ProofRegression.Models.${mpath//\//.}"
  pkg="$(mktemp -d "$root/build/proof-models.XXXXXX")" || die "cannot make a scratch directory under $root/build"
  if ! "$cli" lean --manifest="$manifest" --out="$pkg/p" "$ir" > "$pkg.log" 2>&1; then
    echo "proof-models: achates lean failed for $ir:" >&2; sed -n '1,12p' "$pkg.log" >&2
    rm -rf "$pkg" "$pkg.log"; return 2
  fi
  mkdir -p "$out"
  for m in "${MODULES[@]}"; do
    f="$pkg/p/$m.lean"
    [ -f "$f" ] || { echo "proof-models: achates lean wrote no $m.lean for $ir" >&2; rm -rf "$pkg" "$pkg.log"; return 2; }
    while IFS= read -r line; do
      case "$line" in
        "import AchatesExec"|"import AchatesProof") ;;
        "import Types"|"import Consts"|"import Funs"|"import Ir"|"import Tv") ;;
        import\ AchatesExec.*)
          # A module of the library (a model that calls a JDK method imports AchatesExec.Jdk.Math): kept as written, when the library has it.
          if [[ "$line" =~ ^import\ AchatesExec((\.[A-Za-z_][A-Za-z0-9_]*)+)$ ]]; then
            lib="${BASH_REMATCH[1]#.}"
            [ -f "$root/lean/AchatesExec/${lib//./\/}.lean" ] \
              || { echo "proof-models: $ir: $m.lean imports AchatesExec.$lib, which lean/AchatesExec/ does not have: $line" >&2; rm -rf "$pkg" "$pkg.log"; return 2; }
          else
            echo "proof-models: $ir: $m.lean has an import the rewrite does not know: $line" >&2; rm -rf "$pkg" "$pkg.log"; return 2
          fi ;;
        import\ *) echo "proof-models: $ir: $m.lean has an import the rewrite does not know: $line" >&2; rm -rf "$pkg" "$pkg.log"; return 2 ;;
      esac
    done < "$f"
    sed -E \
      -e 's/^import (Types|Consts|Funs|Ir|Tv)$/import '"$modelns"'.\1/' \
      -e 's/^namespace Ir$/namespace '"$modelns"'.Ir/' \
      -e 's/^end Ir$/end '"$modelns"'.Ir/' \
      -e 's/ _root_\.Ir\.doc "/ _root_.'"$modelns"'.Ir.doc "/g' \
      "$f" > "$out/$m.lean"
  done
  rm -rf "$pkg" "$pkg.log"
}

# split <fixture>: sets F_COMPILER, F_PATH (the path after the compiler), checking the components.
split() {
  local fx="$1" comp rest c
  case "$fx" in /*|*..*|*//*|"") die "not a fixture path: '$fx' (the golden's path under tests/fixtures/expected/ir/ without .ir.json)" ;; esac
  comp="${fx%%/*}"; rest="${fx#*/}"
  [ "$comp" != "$fx" ] && [ -n "$rest" ] || die "'$fx' lacks the compiler or the path (javac/java/tricky/Gcd)"
  local IFS=/
  for c in $rest; do
    [[ "$c" =~ ^[A-Za-z_][A-Za-z0-9_]*$ ]] || die "'$fx': the component '$c' is not an identifier, so no module can carry it"
  done
  F_COMPILER="$comp"; F_PATH="$rest"
}

source_lines() { # <compiler> <path>
  printf 'ir tests/fixtures/expected/ir/%s/%s.ir.json\nmanifest tests/fixtures/expected/manifest/%s/%s.manifest.json\n' "$1" "$2" "$1" "$2"
}

update_one() {
  local fx="$1" ir mf dir tmp f
  split "$fx"
  ir="tests/fixtures/expected/ir/$F_COMPILER/$F_PATH.ir.json"; mf="tests/fixtures/expected/manifest/$F_COMPILER/$F_PATH.manifest.json"
  [ -f "$root/$ir" ] || die "no golden IR: $ir"
  [ -f "$root/$mf" ] || die "no golden manifest: $mf"
  dir="$root/lean/ProofRegression/Models/$F_PATH"
  if [ -d "$dir" ]; then
    for f in "$dir"/*; do
      [ -e "$f" ] || continue
      case "$(basename "$f")" in Types.lean|Consts.lean|Funs.lean|Ir.lean|Tv.lean|SOURCE) ;; *) die "$dir has $(basename "$f"), which the model does not write: a model directory holds the products alone" ;; esac
    done
  fi
  tmp="$(mktemp -d "$root/build/proof-models-out.XXXXXX")" || die "cannot make a scratch directory under $root/build"
  ( cd "$root" && regen "$ir" "$mf" "$F_PATH" "$tmp" ) || { local rc=$?; rm -rf "$tmp"; exit "$rc"; }
  mkdir -p "$dir"
  cp "$tmp"/*.lean "$dir/"
  source_lines "$F_COMPILER" "$F_PATH" > "$dir/SOURCE"
  rm -rf "$tmp"
  echo "proof-models: wrote lean/ProofRegression/Models/$F_PATH/ from $ir"
}

# model_dirs: the directories under Models/ that hold a SOURCE or a .lean file, relative to Models/ ("." for a file directly in Models/, which no model
# is). The .lean files are the suite's files under Models/ (suite_files, the one definition); a SOURCE is no Lean file, so it is found beside them.
# The definition's refusal of a tree (a link, a pipe: scripts/proof-suite.sh, M8-T5o) is this function's status 1, its line on stderr first; the two lists are
# read apart so that no pipeline loses it, and the callers stop on it.
model_dirs() {
  local files data
  files="$(suite_files "$root")" || return 1
  data="$(suite_data "$root")" || return 1
  printf '%s\n%s\n' "$files" "$data" \
    | awk -v pre="lean/$SUITE_LIB/Models/" 'index($0, pre) == 1 { f = substr($0, length(pre) + 1); n = match(f, /\/[^\/]*$/); print (n ? substr(f, 1, n - 1) : ".") }' | sort -u
}

# source_value <dir> <key>: the path SOURCE gives for ir or manifest.
source_value() { sed -n "s/^$2 //p" "$1/SOURCE" 2> /dev/null | head -1; }

check() {
  local rel dir bad=0 n=0 ir mf tmp m f dirs
  dirs="$(model_dirs)" || die "the suite of $root is refused by scripts/proof-suite.sh (its line above): no model was checked"
  while IFS= read -r rel; do
    [ -n "$rel" ] || continue
    n=$((n + 1)); dir="$root/lean/ProofRegression/Models/$rel"
    if [ ! -f "$dir/SOURCE" ]; then echo "proof-models: FAIL: Models/$rel has no SOURCE: a model is written by --update from a golden" >&2; bad=1; continue; fi
    ir="$(source_value "$dir" ir)"; mf="$(source_value "$dir" manifest)"
    case "$ir" in tests/fixtures/expected/ir/*/"$rel".ir.json) ;; *) echo "proof-models: FAIL: Models/$rel: SOURCE names the IR '$ir', not a golden of this path" >&2; bad=1; continue ;; esac
    case "$mf" in tests/fixtures/expected/manifest/*/"$rel".manifest.json) ;; *) echo "proof-models: FAIL: Models/$rel: SOURCE names the manifest '$mf', not a golden of this path" >&2; bad=1; continue ;; esac
    if [ ! -f "$root/$ir" ] || [ ! -f "$root/$mf" ]; then echo "proof-models: FAIL: Models/$rel: its golden ($ir, $mf) is missing" >&2; bad=1; continue; fi
    for f in "$dir"/*; do
      case "$(basename "$f")" in Types.lean|Consts.lean|Funs.lean|Ir.lean|Tv.lean|SOURCE) ;; *) echo "proof-models: FAIL: Models/$rel/$(basename "$f") is not a file the model writes" >&2; bad=1 ;; esac
    done
    tmp="$(mktemp -d "$root/build/proof-models-out.XXXXXX")" || die "cannot make a scratch directory under $root/build"
    ( cd "$root" && regen "$ir" "$mf" "$rel" "$tmp" ) || { local rc=$?; rm -rf "$tmp"; exit "$rc"; }
    for m in "${MODULES[@]}"; do
      if [ ! -f "$dir/$m.lean" ]; then echo "proof-models: FAIL: Models/$rel/$m.lean is missing" >&2; bad=1
      elif ! cmp -s "$dir/$m.lean" "$tmp/$m.lean"; then
        echo "proof-models: FAIL: Models/$rel/$m.lean differs from what the emitter writes now (run scripts/proof-models.sh --update ${ir#tests/fixtures/expected/ir/}); first lines of the difference:" >&2
        diff "$dir/$m.lean" "$tmp/$m.lean" | sed -n '1,6p' >&2
        bad=1
      fi
    done
    rm -rf "$tmp"
  done <<< "$dirs"
  [ "$bad" = 0 ] || exit 1
  echo "proof-models: ok ($n model(s) match the emitter)"
}

named() {
  local rel dir dirs
  dirs="$(model_dirs)" || die "the suite of $root is refused by scripts/proof-suite.sh (its line above): no golden is named"
  while IFS= read -r rel; do
    [ -n "$rel" ] || continue
    dir="$root/lean/ProofRegression/Models/$rel"
    source_value "$dir" ir; source_value "$dir" manifest
  done <<< "$dirs" | sed '/^$/d' | sort -u
}

self_test() {
  local fails=0 base work cli_stub rc out
  base="$here/build"; mkdir -p "$base"
  work="$(mktemp -d "$base/proof-models-self-test.XXXXXX")" || die "no scratch directory under $base"
  trap 'rm -rf "$work"' EXIT
  # The stand-in for `achates lean`: a package whose five modules carry the digest of the IR and of the manifest, with the imports of the real one.
  cli_stub="$work/achates"
  cat > "$cli_stub" <<'STUB'
#!/usr/bin/env bash
# usage: achates lean --manifest=M --out=D IR
[ "$1" = lean ] || exit 64
shift; manifest=""; out=""
for a in "$@"; do case "$a" in --manifest=*) manifest="${a#--manifest=}" ;; --out=*) out="${a#--out=}" ;; *) ir="$a" ;; esac; done
[ -f "$ir" ] && [ -f "$manifest" ] || { echo "stub: missing input" >&2; exit 2; }
mkdir -p "$out"
d="$(cat "$ir" "$manifest" | sha256sum | cut -c1-16)"
printf 'import AchatesExec\n\n-- Generated by `achates lean`. Types %s\n' "$d" > "$out/Types.lean"
printf 'import AchatesExec\n\n-- Generated by `achates lean`. Consts %s\n' "$d" > "$out/Consts.lean"
printf 'import AchatesExec\nimport Types\nimport Consts\n\n-- Generated by `achates lean`. Funs %s\ndef f := 1\n' "$d" > "$out/Funs.lean"
printf 'import AchatesExec.Sem\n\nnamespace Ir\ndef doc := "%s"\ndef sha256 := "%s"\ndef id := "_root_.Ir.X#f(I)I"\ndef entries := []\nend Ir\n' "$d" "$d" > "$out/Ir.lean"
printf 'import AchatesProof\nimport Ir\nimport Funs\n\ntheorem Stub.tv : _root_.Sem.tv _root_.Ir.doc "p.A#f()I" f [] [] := by\n' > "$out/Tv.lean"
printf 'import AchatesExec\nimport Funs\n' > "$out/Bridge.lean"
[ -z "${STUB_EXTRA_IMPORT:-}" ] || printf 'import %s\n' "$STUB_EXTRA_IMPORT" >> "$out/Funs.lean"
printf 'name = "gen"\n' > "$out/lakefile.toml"
STUB
  chmod +x "$cli_stub"
  fixture() { # fixture <root> <compiler/path>: fabricated goldens
    mkdir -p "$1/tests/fixtures/expected/ir/$(dirname "$2")" "$1/tests/fixtures/expected/manifest/$(dirname "$2")" "$1/build"
    printf '{"ir":"%s"}\n' "$3" > "$1/tests/fixtures/expected/ir/$2.ir.json"
    printf '{"manifest":"%s"}\n' "$3" > "$1/tests/fixtures/expected/manifest/$2.manifest.json"
  }
  t() { # t <name> <root> <want exit> <stderr-grep or -> <args...>: run this script against the root with the stub
    local name="$1" r="$2" want="$3" eg="$4"; shift 4
    out="$(ACHATES_CLI="$cli_stub" bash "$here/scripts/proof-models.sh" --root "$r" "$@" 2> "$work/err")"; rc=$?
    [ "$rc" = "$want" ] || { echo "proof-models self-test FAIL: $name: exit $rc, wanted $want: $(head -3 "$work/err")" >&2; fails=$((fails + 1)); return 1; }
    [ "$eg" = - ] || grep -qF -- "$eg" "$work/err" || { echo "proof-models self-test FAIL: $name: stderr lacks '$eg': $(head -3 "$work/err")" >&2; fails=$((fails + 1)); return 1; }
    return 0
  }
  local r="$work/r1" M
  fixture "$r" javac/java/tricky/Gcd one
  fixture "$r" javac/java/spec/Arith one
  mkdir -p "$r/lean/AchatesExec"; echo '-- Sem' > "$r/lean/AchatesExec/Sem.lean"
  M="$r/lean/ProofRegression/Models"
  t "an empty tree passes" "$r" 0 - --check
  [ -z "$("$here/scripts/proof-models.sh" --root "$r" --named)" ] || { echo "proof-models self-test FAIL: an empty tree names a golden" >&2; fails=$((fails + 1)); }
  t "update writes a model" "$r" 0 - --update javac/java/tricky/Gcd
  [ -f "$M/java/tricky/Gcd/Funs.lean" ] && [ -f "$M/java/tricky/Gcd/Ir.lean" ] && [ -f "$M/java/tricky/Gcd/Tv.lean" ] && [ -f "$M/java/tricky/Gcd/SOURCE" ] \
    && [ ! -e "$M/java/tricky/Gcd/Bridge.lean" ] && [ ! -e "$M/java/tricky/Gcd/Main.lean" ] \
    || { echo "proof-models self-test FAIL: update did not write Types, Consts, Funs, Ir, Tv and SOURCE alone" >&2; fails=$((fails + 1)); }
  grep -qx 'import ProofRegression.Models.java.tricky.Gcd.Types' "$M/java/tricky/Gcd/Funs.lean" && grep -qx 'import ProofRegression.Models.java.tricky.Gcd.Consts' "$M/java/tricky/Gcd/Funs.lean" \
    && grep -qx 'import AchatesExec' "$M/java/tricky/Gcd/Funs.lean" && ! grep -q '^import \(Types\|Consts\|Funs\)$' "$M/java/tricky/Gcd/Funs.lean" \
    || { echo "proof-models self-test FAIL: the imports are not rewritten" >&2; fails=$((fails + 1)); }
  grep -qx 'namespace ProofRegression.Models.java.tricky.Gcd.Ir' "$M/java/tricky/Gcd/Ir.lean" \
    && grep -qx 'end ProofRegression.Models.java.tricky.Gcd.Ir' "$M/java/tricky/Gcd/Ir.lean" \
    && grep -qx 'import ProofRegression.Models.java.tricky.Gcd.Ir' "$M/java/tricky/Gcd/Tv.lean" \
    && grep -q '_root_\.ProofRegression\.Models\.java\.tricky\.Gcd\.Ir\.doc' "$M/java/tricky/Gcd/Tv.lean" \
    && grep -qF '"_root_.Ir.X#f(I)I"' "$M/java/tricky/Gcd/Ir.lean" \
    && ! grep -q '_root_\.Ir\.' "$M/java/tricky/Gcd/Tv.lean" \
    || { echo "proof-models self-test FAIL: Ir's namespace or Tv's Ir references are not model-local" >&2; fails=$((fails + 1)); }
  [ "$(cat "$M/java/tricky/Gcd/SOURCE")" = "$(printf 'ir tests/fixtures/expected/ir/javac/java/tricky/Gcd.ir.json\nmanifest tests/fixtures/expected/manifest/javac/java/tricky/Gcd.manifest.json')" ] \
    || { echo "proof-models self-test FAIL: SOURCE" >&2; fails=$((fails + 1)); }
  t "a fresh model matches" "$r" 0 - --check
  t "a second model (two matching)" "$r" 0 - --update javac/java/spec/Arith && t "two models match" "$r" 0 - --check
  [ "$("$here/scripts/proof-models.sh" --root "$r" --named | wc -l)" = 4 ] || { echo "proof-models self-test FAIL: --named lists four goldens for two models" >&2; fails=$((fails + 1)); }
  "$here/scripts/proof-models.sh" --root "$r" --named | grep -qx 'tests/fixtures/expected/manifest/javac/java/spec/Arith.manifest.json' \
    || { echo "proof-models self-test FAIL: --named lacks a manifest" >&2; fails=$((fails + 1)); }
  # Each refusal, by name.
  echo '-- hand edit' >> "$M/java/tricky/Gcd/Funs.lean"
  t "a hand-edited model file" "$r" 1 "Models/java/tricky/Gcd/Funs.lean differs" --check
  t "update repairs it" "$r" 0 - --update javac/java/tricky/Gcd && t "repaired" "$r" 0 - --check
  printf '{"ir":"two"}\n' > "$r/tests/fixtures/expected/ir/javac/java/tricky/Gcd.ir.json"
  t "a golden IR changed: the model is stale" "$r" 1 "Models/java/tricky/Gcd/Types.lean differs" --check
  t "update follows the golden" "$r" 0 - --update javac/java/tricky/Gcd && t "followed" "$r" 0 - --check
  printf '{"manifest":"two"}\n' > "$r/tests/fixtures/expected/manifest/javac/java/tricky/Gcd.manifest.json"
  t "a golden manifest changed" "$r" 1 "differs from what the emitter writes now" --check
  t "update follows the manifest" "$r" 0 - --update javac/java/tricky/Gcd
  echo 'theorem x : True := trivial' > "$M/java/tricky/Gcd/Extra.lean"
  t "a file the model does not write" "$r" 1 "Models/java/tricky/Gcd/Extra.lean is not a file the model writes" --check
  t "update refuses a directory with a foreign file" "$r" 2 "holds the products alone" --update javac/java/tricky/Gcd
  mv "$M/java/tricky/Gcd/Extra.lean" "$work/Extra.lean"
  mv "$M/java/tricky/Gcd/Consts.lean" "$work/Consts.lean"
  t "a missing module" "$r" 1 "Models/java/tricky/Gcd/Consts.lean is missing" --check
  mv "$work/Consts.lean" "$M/java/tricky/Gcd/Consts.lean"
  mv "$M/java/tricky/Gcd/SOURCE" "$work/SOURCE"
  t "a model without SOURCE" "$r" 1 "Models/java/tricky/Gcd has no SOURCE" --check
  mv "$work/SOURCE" "$M/java/tricky/Gcd/SOURCE"
  mkdir -p "$M/loose" && echo 'def x := 1' > "$M/loose/X.lean"
  t "a .lean file in no model" "$r" 1 "Models/loose has no SOURCE" --check
  mv "$M/loose/X.lean" "$work/X.lean"
  mv "$r/tests/fixtures/expected/manifest/javac/java/tricky/Gcd.manifest.json" "$work/m.json"
  t "a golden gone" "$r" 1 "its golden" --check
  mv "$work/m.json" "$r/tests/fixtures/expected/manifest/javac/java/tricky/Gcd.manifest.json"
  sed -i 's|expected/ir/javac/java/tricky/Gcd|expected/ir/javac/java/spec/Arith|' "$M/java/tricky/Gcd/SOURCE"
  t "SOURCE names the golden of another path" "$r" 1 "not a golden of this path" --check
  t "update repairs SOURCE" "$r" 0 - --update javac/java/tricky/Gcd
  # Usage and tool failures.
  t "an unknown fixture" "$r" 2 "no golden IR" --update javac/java/tricky/Nope
  t "a path that is no identifier" "$r" 2 "is not an identifier" --update javac/java/tri-cky/Gcd
  t "a path without the compiler" "$r" 2 "lacks the compiler" --update Gcd
  t "an absolute path" "$r" 2 "not a fixture path" --update /javac/java/tricky/Gcd
  t "no fixture to update" "$r" 2 "" --update
  t "an unknown option" "$r" 2 "usage" --frobnicate
  STUB_EXTRA_IMPORT=Other t "an import the rewrite does not know" "$r" 2 "an import the rewrite does not know" --update javac/java/tricky/Gcd
  # An import of the library's own module (a model that calls a JDK method): kept as written; any other import is still refused.
  mkdir -p "$r/lean/AchatesExec/Jdk" && echo '-- Math' > "$r/lean/AchatesExec/Jdk/Math.lean" && echo '-- Jdk' > "$r/lean/AchatesExec/Jdk.lean"
  STUB_EXTRA_IMPORT=AchatesExec.Jdk.Math t "an import of a module of the library" "$r" 0 - --update javac/java/tricky/Gcd
  grep -qx 'import AchatesExec.Jdk.Math' "$M/java/tricky/Gcd/Funs.lean" && grep -qx 'import AchatesExec' "$M/java/tricky/Gcd/Funs.lean" \
    && grep -qx 'import ProofRegression.Models.java.tricky.Gcd.Types' "$M/java/tricky/Gcd/Funs.lean" \
    || { echo "proof-models self-test FAIL: the library import is not kept as written beside the rewritten ones" >&2; fails=$((fails + 1)); }
  STUB_EXTRA_IMPORT=AchatesExec.Jdk.Math t "the other model, written with the library import too" "$r" 0 - --update javac/java/spec/Arith
  STUB_EXTRA_IMPORT=AchatesExec.Jdk.Math t "the models with the library import match" "$r" 0 - --check
  t "the emitter no longer writes the import: the model differs" "$r" 1 "differs from what the emitter writes now" --check
  STUB_EXTRA_IMPORT=AchatesExec.Jdk t "a library module that is a directory's own file" "$r" 0 - --update javac/java/tricky/Gcd
  STUB_EXTRA_IMPORT=AchatesExec.Jdk.Nope t "a module the library does not have" "$r" 2 "which lean/AchatesExec/ does not have" --update javac/java/tricky/Gcd
  for bad in AchatesExec. AchatesExec.. AchatesExec..Jdk AchatesExec.Jdk. AchatesExec.1Jdk AchatesExec.Jdk/Math AchatesExec.Jdk.Math\ Other AchatesExecJdk AchatesExecutor.Jdk.Math AchatesProof.Templates Std.Tactic.BVDecide Lean; do
    STUB_EXTRA_IMPORT="$bad" t "the import '$bad' is not the library's" "$r" 2 "an import the rewrite does not know" --update javac/java/tricky/Gcd
  done
  STUB_EXTRA_IMPORT=AchatesExec.Jdk.Math t "restored" "$r" 0 - --update javac/java/tricky/Gcd
  # The definition's refusal (scripts/proof-suite.sh, M8-T5o): a directory link under the suite is neither checked nor named, the definition's line is the first
  # on stderr, and nothing is on stdout (a partial list of goldens would be a key).
  ln -s ../AchatesExec "$r/lean/ProofRegression/Linked"
  local want1="proof-suite: lean/ProofRegression/Linked is a symbolic link: the suite admits directories and regular files only" mode1
  for mode1 in --check --named; do
    t "a directory link under the suite: $mode1 stops" "$r" 2 - "$mode1"
    [ "$(head -1 "$work/err")" = "$want1" ] && [ -z "$out" ] \
      || { echo "proof-models self-test FAIL: $mode1 on a directory link: first stderr line '$(head -1 "$work/err")', stdout '$out'" >&2; fails=$((fails + 1)); }
  done
  rm "$r/lean/ProofRegression/Linked"
  STUB_EXTRA_IMPORT=AchatesExec.Jdk.Math t "the link gone, the models are checked again" "$r" 0 - --check
  if [ "$fails" = 0 ]; then echo "proof-models self-test: ok"; exit 0; fi
  echo "proof-models self-test: $fails failed" >&2; exit 1
}

mode=""; fixtures=()
while [ $# -gt 0 ]; do
  case "$1" in
    --root) [ $# -ge 2 ] || die "usage: --root needs a directory"; root="$(cd "$2" 2> /dev/null && pwd)" || die "no such directory: $2"; shift 2 ;;
    --update|--check|--named|--self-test) mode="$1"; shift ;;
    -h|--help) sed -n '2,23p' "$0"; exit 0 ;;
    --*) die "usage: scripts/proof-models.sh --update <fixture>... | --check | --named | --self-test [--root DIR] (unknown option $1)" ;;
    *) fixtures+=("$1"); shift ;;
  esac
done
case "$mode" in
  --update) [ "${#fixtures[@]}" -gt 0 ] || die "usage: --update needs a fixture (javac/java/tricky/Gcd)"
            mkdir -p "$root/build"
            for fx in "${fixtures[@]}"; do ( update_one "$fx" ) || exit $?; done ;;
  --check)  [ "${#fixtures[@]}" = 0 ] || die "usage: --check takes no argument"; mkdir -p "$root/build"; check ;;
  --named)  named ;;
  --self-test) self_test ;;
  *) die "usage: scripts/proof-models.sh --update <fixture>... | --check | --named | --self-test [--root DIR]" ;;
esac

#!/usr/bin/env bash
# `make proofs` (M8-T4; plan/M8-tasks.md, "M8-T4", item 2; M8-T5k, item 3; M8-T5m, item 4; M8-T5o, items 2 and 4): the proof regression suite and the library it
# stands on, the checks that a theorem is about what the tool emits now and rests on the standard axioms, and the statement check. It is the whole of check 6
# of docs/promise/evidence-assumptions.md, and the one entry point that builds the suite: the gate's `proofs` step is `make proofs` and nothing else.
# The suite is scripts/proof-suite.sh's definition (the root `lean/ProofRegression.lean` and every file under `lean/ProofRegression/`, `Models/` included),
# read by every step below (decision "M8-T5b", round 6, items 53 and 55). Before step 0 the script reads the definition once, for the suite and for the
# library: a tree the definition refuses (it walks by entry kind and admits a directory and a regular file only: a symbolic link, a pipe, a name with a
# newline) is `proofs: FAIL`, exit 1, the definition's line first on stderr, and nothing is run, so a file the definition leaves out and Lake would build (a
# directory link) is never built (round 7, item 63). The eleven checks, in this order:
#   0. scripts/lake.sh --root DIR --check                     the build's configuration, before Lake starts: `lean/lakefile.toml`, `lean/lake-manifest.json`
#                                                             and `lean/lean-toolchain` are regular files, no links, byte for byte (`cmp`) the pins under
#                                                             `lean/AchatesProof/BuildConfig/` (a trusted path, a reviewed change); `lean/lakefile.lean`
#                                                             has no entry of any kind (Lake reads it first, ahead of the toml); nothing at or under
#                                                             `lean/.lake` is tracked by git; else `lake: REFUSED, …` (the script's one line), exit 1,
#                                                             nothing built. Why first: the lakefile is Lake's to read and the options in it
#                                                             (`leanOptions`, `moreLeanArgs`, `plugins`, `dynlibs`, `precompileModules`: thirteen fields
#                                                             reach `lean`'s command line or the module set) reach every file, the library's own build
#                                                             included, before the scan or the check can run. The same check runs first in every call
#                                                             of scripts/lake.sh, and so before every Lake call below (round 7, item 65; round 8, item 73)
#   1. scripts/lake.sh build AchatesProof                     the library, which the scan, the values and the listing run on (Lake's own rebuild rule:
#                                                             a second run on the same tree builds nothing)
#   2. scripts/proof-models.sh --check                        every model module is what `achates lean` writes now from its golden IR
#   3. scripts/check-proof-statements.sh --scan               the source refusal over every hand-written suite file. Generated model Tv products are
#                                                             omitted with --products-checked only after step 2 fixed their bytes; this remains before
#                                                             any build of the suite, so a refused hand-written file is never built.
#   4. scripts/check-proof-statements.sh --values             the library's schemas and fingerprints against the doc
#   5. scripts/lake.sh build ProofRegression                  Lake builds every module of the suite
#   5a. AchatesProof.TvCheck.Main --replay-modules            the kernel replay over the suite and library; memoized with the listing inputs
#   6. scripts/tv-check.sh                                    the trusted validation program over each generated model, its golden manifest and IR
#   7. scripts/check_statements.lean                          one listing of the suite's and the library's modules: the statements and witnesses, each
#                                                             tagged declaration recomputed from its tag; manifest words against `Sem.expectedWords`;
#                                                             the `Sem.tv` module rule; and the `axiom` and `type` lines of every declaration of both
#   8. scripts/audit-axioms.sh on the listing                 the three standard axioms and `bv_decide`'s certificates (by name and type), every other refused;
#                                                             the native allowance remains for template proofs (step 6 already gives generated theorems the stricter rule)
#   9. scripts/check-proof-statements.sh --decide             the decision on the listing: words, modules, templates, fingerprints; and the library's verdict
#                                                             on the bindings (a witness for each statement, in its module) and its refusals
# A suite with no module (no root file) fails at the listing: the root is a module like any other.
#   scripts/proofs.sh [--root DIR]     DIR: another checkout (a plant under build/); its lean/ is built
#   scripts/proofs.sh --self-test      the model-validation route's honest and refusal propagation
# Exit 0 when all eleven pass, 1 when one fails (the first failure stops), 2 on a usage error.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
root="$here"
mode=run
case "${1:-}" in
  "") ;;
  --root) [ $# = 2 ] && [ -d "$2" ] || { echo "proofs: usage: scripts/proofs.sh [--root DIR]" >&2; exit 2; }; root="$(cd "$2" && pwd)" ;;
  --self-test) [ $# = 1 ] || { echo "proofs: usage: scripts/proofs.sh [--root DIR] | --self-test" >&2; exit 2; }; mode=selftest ;;
  *) echo "proofs: usage: scripts/proofs.sh [--root DIR] | --self-test" >&2; exit 2 ;;
esac
# shellcheck source=scripts/proof-suite.sh
. "$here/scripts/proof-suite.sh"

validate_models() { # validate_models <checkout root>
  local checked_root="$1" checker sources source package ir manifest n=0
  checker="$checked_root/scripts/tv-check.sh"
  [ -f "$checker" ] || { echo "proofs: FAIL: the validation check is missing: $checker" >&2; return 1; }
  sources="$(suite_data "$checked_root")" || { echo "proofs: FAIL: cannot list the validation models" >&2; return 1; }
  while IFS= read -r source; do
    case "$source" in lean/"$SUITE_LIB"/Models/*/SOURCE) ;; *) continue ;; esac
    package="$checked_root/${source%/SOURCE}"
    ir="$(sed -n 's/^ir //p' "$checked_root/$source")"
    manifest="$(sed -n 's/^manifest //p' "$checked_root/$source")"
    [ -n "$ir" ] && [ -n "$manifest" ] && [ -f "$checked_root/$ir" ] && [ -f "$checked_root/$manifest" ] \
      || { echo "proofs: FAIL: $source does not name its golden manifest and IR" >&2; return 1; }
    bash "$checker" --package "$package" --manifest "$checked_root/$manifest" --ir "$checked_root/$ir" \
      || { echo "proofs: FAIL: the validation check refused ${source%/SOURCE}" >&2; return 1; }
    n=$((n + 1))
  done <<< "$sources"
  [ "$n" -gt 0 ] || { echo "proofs: FAIL: the suite has no generated model to validate" >&2; return 1; }
}

replay_suite() { # replay_suite <root> <key-or-empty> <replay-dir-or-empty> <memo> <log> <module>...
  [ "$#" -ge 6 ] || return 2
  local checked_root="$1" key="$2" replay_dir="$3" memo="$4" log="$5" rc suffix
  shift 5
  local -a command=(bash "$here/scripts/lake.sh" --root "$checked_root" -C "$checked_root/lean" env lean --run
    "$checked_root/lean/AchatesProof/TvCheck/Main.lean")
  if [ -z "$replay_dir" ] && [ -n "$key" ] && [ -s "$memo" ] && [ "$(cat "$memo")" = "$key" ]; then
    echo "(the kernel replay of these compiled modules is memoized)"
    return 0
  fi
  if [ -n "$replay_dir" ]; then command+=(--replay-dir "$replay_dir"); else rm -f "$memo"; fi
  command+=(--replay-modules "$@")
  mkdir -p "$(dirname "$log")"
  "${command[@]}" > "$log" 2>&1; rc=$?
  suffix=''
  [ -n "$replay_dir" ] && suffix=', with --replay-dir'
  if [ "$rc" = 0 ] && [ "$(wc -l < "$log")" = 1 ] \
      && grep -Eq "^replay: ok: [0-9]+ declarations of [0-9]+ modules replayed from the toolchain, [0-9]+ unsafe or partial not added, [0-9]+ duplicate theorems checked and dropped${suffix}$" "$log"; then
    cat "$log"
    if [ -z "$replay_dir" ]; then
      mkdir -p "$(dirname "$memo")"
      printf '%s\n' "$key" > "$memo"
    fi
    return 0
  fi
  echo "proofs: FAIL: the replay" >&2
  sed -n '1,20p' "$log" >&2
  return 1
}

self_test() {
  local work fake out rc calls modules memo replay_log fails=0
  mkdir -p "$here/build"
  work="$(mktemp -d "$here/build/proofs-self-test.XXXXXX")" || return 2
  trap 'rm -rf "$work"' RETURN
  for model in A B; do
    mkdir -p "$work/lean/$SUITE_LIB/Models/$model" "$work/tests/fixtures/expected/ir/javac/x" "$work/tests/fixtures/expected/manifest/javac/x"
    printf 'ir tests/fixtures/expected/ir/javac/x/%s.ir.json\nmanifest tests/fixtures/expected/manifest/javac/x/%s.manifest.json\n' "$model" "$model" \
      > "$work/lean/$SUITE_LIB/Models/$model/SOURCE"
    printf '{}\n' > "$work/tests/fixtures/expected/ir/javac/x/$model.ir.json"
    printf '{}\n' > "$work/tests/fixtures/expected/manifest/javac/x/$model.manifest.json"
  done
  mkdir -p "$work/scripts"
  fake="$work/scripts/tv-check.sh"
  cat > "$fake" <<'SH'
#!/usr/bin/env bash
printf '%s\n' "$*" >> "$PROOFS_TEST_CALLS"
case " $* " in
  *"/A "*)
    if [ "${PROOFS_TEST_REFUSE:-0}" = 1 ]; then
      printf 'refused\tplant\tstatement.term\tplanted route refusal\n'
      exit 1
    fi ;;
esac
printf 'tv-check: 1 accepted, 1 validated, 0 uncovered\n'
SH
  chmod +x "$fake"
  calls="$work/calls"
  : > "$calls"
  out="$(PROOFS_TEST_CALLS="$calls" validate_models "$work" 2> "$work/honest.err")"; rc=$?
  [ "$rc" = 0 ] && [ "$(wc -l < "$calls")" = 2 ] && [ "$(grep -c '^tv-check:' <<< "$out")" = 2 ] \
    || { echo "proofs self-test FAIL: the honest validation route (exit $rc): $out $(cat "$work/honest.err")" >&2; fails=1; }
  : > "$calls"
  out="$(PROOFS_TEST_CALLS="$calls" PROOFS_TEST_REFUSE=1 validate_models "$work" 2> "$work/refused.err")"; rc=$?
  [ "$rc" = 1 ] && [ "$(wc -l < "$calls")" = 1 ] && grep -q $'^refused\tplant\tstatement.term\t' <<< "$out" \
    || { echo "proofs self-test FAIL: the refusal did not stop the validation route (exit $rc): $out $(cat "$work/refused.err")" >&2; fails=1; }

  modules="$work/replay-modules"
  memo="$work/replay.key"
  replay_log="$work/replay.log"
  mkdir -p "$modules"
  printf '%s\n' 'import Lean' 'theorem proofReplayHonest : True := trivial' > "$modules/Honest.lean"
  printf '%s\n' 'import Lean' 'set_option debug.skipKernelTC true in' \
    'theorem proofReplayPlant : False := by' \
    '  run_tac do (← Lean.Elab.Tactic.getMainGoal).assign (Lean.mkConst ``True.intro)' > "$modules/Kernel.lean"
  bash "$here/scripts/lake.sh" --root "$here" -C "$here/lean" build AchatesProof.TvCheck.Main > "$work/replay-build.log" 2>&1 \
    || { echo "proofs self-test FAIL: cannot build the replay program" >&2; fails=1; }
  if [ "$fails" = 0 ]; then
    bash "$here/scripts/lake.sh" --root "$here" -C "$here/lean" env lean -R "$modules" -o "$modules/Honest.olean" "$modules/Honest.lean" \
      > "$work/honest-build.log" 2>&1 \
      || { echo "proofs self-test FAIL: cannot build the honest replay module" >&2; fails=1; }
    bash "$here/scripts/lake.sh" --root "$here" -C "$here/lean" env lean -R "$modules" -o "$modules/Kernel.olean" "$modules/Kernel.lean" \
      > "$work/kernel-build.log" 2>&1 \
      || { echo "proofs self-test FAIL: cannot build the replay plant" >&2; fails=1; }
  fi
  if [ "$fails" = 0 ]; then
    out="$(replay_suite "$here" "" "$modules" "$memo" "$replay_log" Honest 2>&1)"; rc=$?
    [ "$rc" = 0 ] && grep -Eq '^replay: ok: .*duplicate theorems checked and dropped, with --replay-dir$' <<< "$out" \
      || { echo "proofs self-test FAIL: the honest replay set (exit $rc): $out" >&2; fails=1; }
    out="$(replay_suite "$here" "" "$modules" "$memo" "$replay_log" Kernel 2>&1)"; rc=$?
    [ "$rc" = 1 ] && grep -q '^proofs: FAIL: the replay$' <<< "$out" \
      && grep -q 'replay: refused kernel: proofReplayPlant' <<< "$out" && [ ! -e "$memo" ] \
      || { echo "proofs self-test FAIL: the kernel plant was not refused without a memo (exit $rc): $out" >&2; fails=1; }
  fi
  [ "$fails" = 0 ] && echo "proofs self-test: ok"
  return "$fails"
}

if [ "$mode" = selftest ]; then
  self_test
  exit $?
fi
cd "$root" || exit 2

# The suite and the library as the definition reads them (scripts/proof-suite.sh), before anything is run, and before the directory below is made: a tree the
# definition refuses (its line is first on stderr) is not touched. Step 6 uses the lists.
suite="$(suite_modules "$root")" || { echo "proofs: FAIL: the suite is refused by scripts/proof-suite.sh (its line above): nothing was run" >&2; exit 1; }
library="$(lean_modules "$root" AchatesProof)" || { echo "proofs: FAIL: the library AchatesProof is refused by scripts/proof-suite.sh (its line above): nothing was run" >&2; exit 1; }

echo "== 0. the build's configuration (scripts/lake.sh --check)"
# Lake does not remove every product of a deleted module. Refuse those products before Lake or Lean can import or link one of them.
stale="$(stale_products "$root")" || { echo "proofs: FAIL: cannot inspect Lean module products" >&2; exit 1; }
if [ -n "$stale" ]; then
  while IFS= read -r product; do
    [ -n "$product" ] && echo "proofs: REFUSED, stale product $product has no source module under lean/" >&2
  done <<< "$stale"
  exit 1
fi
# The one way Lake runs on a checkout is scripts/lake.sh (M8-T5p; decision "M8-T5b", round 8, item 73): its check is this step, and every Lake call below is a call
# of it, which repeats the check before Lake starts. The refusal is the script's one line (`lake: REFUSED, …`), exit 1, nothing built.
bash "$here/scripts/lake.sh" --root "$root" --check || exit 1
echo "(lean/lakefile.toml, lean/lake-manifest.json and lean/lean-toolchain are their pins; no lean/lakefile.lean; nothing of lean/.lake is tracked)"

# Lake names every module of a library by its glob and refuses a library whose directory is missing; git keeps no empty directory.
mkdir -p "lean/$SUITE_LIB" build/proofs

echo "== 1. lake build AchatesProof"
bash "$here/scripts/lake.sh" --root "$root" build AchatesProof || { echo "proofs: FAIL: lake build AchatesProof" >&2; exit 1; }

echo "== 2. the models are what the emitter writes now"
bash "$here/scripts/proof-models.sh" --root "$root" --check || { echo "proofs: FAIL: the models" >&2; exit 1; }

# The words audit reads the same golden manifest/IR pair that step 6 gives the validation check. SOURCE was checked by proof-models above, including
# each path's correspondence to its model directory. The explicit document name binds that pair to the compiled Ir.doc in the suite listing.
declare -a manifest_args=() manifest_paths=()
model_sources="$(suite_data "$root")" || { echo "proofs: FAIL: cannot list the validation models for the words audit" >&2; exit 1; }
while IFS= read -r source; do
  case "$source" in lean/"$SUITE_LIB"/Models/*/SOURCE) ;; *) continue ;; esac
  rel="${source#lean/$SUITE_LIB/Models/}"; rel="${rel%/SOURCE}"
  ir="$(sed -n 's/^ir //p' "$root/$source")"
  manifest="$(sed -n 's/^manifest //p' "$root/$source")"
  doc="ProofRegression.Models.${rel//\//.}.Ir.doc"
  manifest_args+=(--manifest "$doc" "$root/$manifest" "$root/$ir")
  manifest_paths+=("$root/$manifest" "$root/$ir")
done <<< "$model_sources"
[ "${#manifest_args[@]}" -gt 0 ] || { echo "proofs: FAIL: the suite has no generated model for the words audit" >&2; exit 1; }

echo "== 3. the source refusal (check-proof-statements.sh --scan --products-checked)"
bash "$here/scripts/check-proof-statements.sh" --scan --products-checked --root "$root" || { echo "proofs: FAIL: the source refusal: the suite was not built" >&2; exit 1; }

echo "== 4. the library's schemas against the doc (check-proof-statements.sh --values)"
bash "$here/scripts/check-proof-statements.sh" --values --root "$root" || { echo "proofs: FAIL: the schemas" >&2; exit 1; }

echo "== 5. lake build ProofRegression"
bash "$here/scripts/lake.sh" --root "$root" build "$SUITE_LIB" || { echo "proofs: FAIL: lake build $SUITE_LIB" >&2; exit 1; }

# The listing and replay share every compiled-module, module-list and toolchain input.  The replay additionally reads Main.lean directly.
key="$( { find lean/.lake/build/lib/lean -name '*.olean' 2> /dev/null | sort | xargs -r sha256sum; sha256sum < "$here/scripts/check_statements.lean"
          sha256sum -- "${manifest_paths[@]}"; bash "$here/scripts/lake.sh" --root "$root" --version 2>&1
          printf '%s\n' "$suite" "--library" "$library"; printf '%s\0' "${manifest_args[@]}"; } | sha256sum | cut -c1-64 )"
replay_key="$( { printf '%s\n' "$key"; sha256sum < "$root/lean/AchatesProof/TvCheck/Main.lean"; } | sha256sum | cut -c1-64 )"
mapfile -t replay_modules < <(printf '%s\n%s\n' "$suite" "$library" | sed '/^$/d')
echo "== 5a. the kernel replay of the suite and the library"
replay_suite "$root" "$replay_key" "" build/proofs/replay.key build/proofs/replay.log "${replay_modules[@]}" || exit 1

echo "== 6. the validation check over each generated model"
validate_models "$root" || exit 1

echo "== 7. the listing of the suite's statements and the axioms of the suite and of the library"
[ -n "$suite" ] || { echo "proofs: FAIL: the suite has no module: lean/$SUITE_LIB.lean is the root, a module like any other" >&2; exit 1; }
# The listing is a function of the compiled modules (every .olean of the libraries), the script and the toolchain: when none changed, the stored
# listing of the last passing run is audited and decided again (both are cheap; collecting the axioms of some thousand declarations and recomputing
# every tag is about 30 CPU seconds). The key was computed immediately after step 5 for the shared step 5a/listing inputs.
listing=build/proofs/listing.txt
if [ -s "$listing" ] && [ "$(cat build/proofs/listing.key 2> /dev/null)" = "$key" ]; then
  echo "(the listing of these compiled modules, build/proofs/listing.txt, is audited and decided again)"
else
  rm -f build/proofs/listing.key
  # shellcheck disable=SC2086
  bash "$here/scripts/lake.sh" --root "$root" env lean --run "$here/scripts/check_statements.lean" $suite --library $library \
    "${manifest_args[@]}" > "$listing" 2> build/proofs/listing.err \
    || { echo "proofs: FAIL: check_statements.lean:" >&2; sed -n '1,20p' build/proofs/listing.err >&2; exit 1; }
  printf '%s\n' "$key" > build/proofs/listing.key
fi

echo "== 8. the axioms of the suite and of the library (audit-axioms.sh)"
bash "$here/scripts/audit-axioms.sh" "$listing" || { echo "proofs: FAIL: the axiom audit (the listing: $root/$listing)" >&2; exit 1; }

echo "== 9. the statement check (check-proof-statements.sh --decide)"
bash "$here/scripts/check-proof-statements.sh" --decide --root "$root" --listing "$root/$listing" || { echo "proofs: FAIL: the statement check" >&2; exit 1; }
echo "proofs: ok"

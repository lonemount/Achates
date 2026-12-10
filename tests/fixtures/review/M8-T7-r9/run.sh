#!/usr/bin/env bash
# M8-T7 r9 F1: a declaration name must remain one listing field.
# No timed assertions. Lean probes contain no file or process IO.
set -euo pipefail
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
fixtures="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/m8-t7-r9-witness.XXXXXX")"
bash "$root/scripts/lake.sh" --root "$root" build AchatesProof > "$work/library.log" 2>&1
# A separate copy of the pinned package avoids two packages providing the same
# ProofRegression module. Reuse only library build products written by Lake.
(cd "$root" && tar --exclude=lean/ProofRegression --exclude=lean/ProofRegression.lean --exclude=lean/.lake -cf - lean) | tar -C "$work" -xf -
cp -a "$root/lean/.lake" "$work/lean/.lake"
find "$work/lean/.lake/build" -depth -name 'ProofRegression*' -exec rm -rf -- {} +
unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE GIT_COMMON_DIR GIT_OBJECT_DIRECTORY GIT_ALTERNATE_OBJECT_DIRECTORIES
git -C "$work" init -q
mkdir -p "$work/lean/ProofRegression/Models/java/tricky/AlgoGcdIter" "$work/build"
cp "$root/lean/lean-toolchain" "$work/lean/lean-toolchain"
python3 - "$root" "$work" "$fixtures" <<'PY'
import pathlib, sys
r, w, f = map(pathlib.Path, sys.argv[1:])
(w/'lean/ProofRegression.lean').write_text('import AchatesProof\n')
model = w/'lean/ProofRegression/Models/java/tricky/AlgoGcdIter'
# The five products scripts/proof-models.sh --update writes (Types, Consts, Funs, Ir, Tv), with its import,
# namespace and _root_ rewrite, so that its --check finds the model it would write itself.
ns = 'ProofRegression.Models.java.tricky.AlgoGcdIter'
for name in ['Types', 'Consts', 'Funs', 'Ir', 'Tv']:
    text = (r/f'tests/fixtures/expected/lean/javac/java/tricky/AlgoGcdIter/{name}.lean').read_text()
    for imported in ['Types', 'Consts', 'Funs', 'Ir', 'Tv']:
        text = text.replace('import '+imported+'\n', 'import '+ns+'.'+imported+'\n')
    text = text.replace('\nnamespace Ir\n', '\nnamespace '+ns+'.Ir\n').replace('\nend Ir\n', '\nend '+ns+'.Ir\n')
    text = text.replace('_root_.Ir.', '_root_.'+ns+'.Ir.')
    (model/(name+'.lean')).write_text(text)
(model/'SOURCE').write_text('ir tests/fixtures/expected/ir/javac/java/tricky/AlgoGcdIter.ir.json\n'
    'manifest tests/fixtures/expected/manifest/javac/java/tricky/AlgoGcdIter.manifest.json\n')
for kind, suffix in [('ir', 'ir.json'), ('manifest', 'manifest.json')]:
    rel = pathlib.Path(f'tests/fixtures/expected/{kind}/javac/java/tricky/AlgoGcdIter.{suffix}')
    (w/rel).parent.mkdir(parents=True, exist_ok=True)
    (w/rel).write_bytes((r/rel).read_bytes())
(w/'lean/ProofRegression/RenamedWitness.lean').write_bytes((f/'RenamedWitness.lean').read_bytes())
PY
bash "$root/scripts/proof-models.sh" --root "$work" --check > "$work/models.log" 2>&1
bash "$root/scripts/check-proof-statements.sh" --values --root "$root" > "$work/values.log" 2>&1
. "$root/scripts/proof-suite.sh"
modules="$(suite_modules "$work")"
# The route's listing arguments for the suite (scripts/proofs.sh, step 7; check-proof-statements.sh's full mode): its modules
# and, for each model, the document's name with the golden manifest and IR its SOURCE names, read from the copy as the route
# reads them from its root. Since M12-T7e the lister refuses a `doc : Sem.Ir.Doc` of the suite that no --manifest names, so
# a start with the module names alone ends before any record of the case is printed. The route's --library <modules> is
# left out, as it was when the set was filed: the refusal under test is the decision's on the suite's own records, and
# the library's audit in both cases would put the set over the gate's cap of 60 CPU seconds (77 measured with it).
sources="$(suite_data "$work")"
declare -a manifest_args=()
while IFS= read -r source; do
  case "$source" in lean/"$SUITE_LIB"/Models/*/SOURCE) ;; *) continue ;; esac
  rel="${source#lean/$SUITE_LIB/Models/}"; rel="${rel%/SOURCE}"
  ir="$(sed -n 's/^ir //p' "$work/$source")"; manifest="$(sed -n 's/^manifest //p' "$work/$source")"
  manifest_args+=(--manifest "ProofRegression.Models.${rel//\//.}.Ir.doc" "$work/$manifest" "$work/$ir")
done <<< "$sources"
[ "${#manifest_args[@]}" = 4 ] || { echo "ERROR: the copy's one model gave ${#manifest_args[@]} listing arguments, not the four of --manifest <Ir.doc> <manifest> <IR>"; exit 2; }
check_case() {
  local label="$1" rc=0
  # The scan as the suite runs it (scripts/proofs.sh step 3; check-proof-statements.sh's full mode: proof-models --check,
  # then products_checked=1): the model's generated Tv.lean, whose bytes the --check above fixed, is a product and not
  # scanned; since M12-T5b it holds the covered methods' theorems and achates_tv. Everything else of the copy is scanned.
  bash "$root/scripts/check-proof-statements.sh" --scan --products-checked --root "$work" > "$work/$label.scan.log" 2>&1 || return 2
  bash "$root/scripts/lake.sh" --root "$work" build ProofRegression > "$work/$label.build.log" 2>&1 || return 2
  # Module names come from the checked suite walk, never from the probe's names.
  # shellcheck disable=SC2086
  bash "$root/scripts/lake.sh" --root "$work" env lean --run "$root/scripts/check_statements.lean" $modules \
    "${manifest_args[@]}" > "$work/$label.listing" 2> "$work/$label.listing.err" || return 2
  bash "$root/scripts/audit-axioms.sh" "$work/$label.listing" > "$work/$label.audit.log" 2>&1 || return 2
  bash "$root/scripts/check-proof-statements.sh" --decide --root "$work" --doc "$root/docs/promise/proof-templates.md" --listing "$work/$label.listing" > "$work/$label.decision.log" 2>&1 || rc=$?
  cat "$work/$label.decision.log"
  return "$rc"
}
echo "M8-T7 r9 evidence: $work"
renamed=0; check_case renamed || renamed=$?
python3 - "$work/lean/ProofRegression/RenamedWitness.lean" <<'PY'
import pathlib, sys
p = pathlib.Path(sys.argv[1]); s = p.read_text()
a = s.index('namespace «'); b = s.index('achates_witness', a)
p.write_text(s[:a]+'namespace PlainWitness\n'+s[b:s.index('\nend «', b)]+'\nend PlainWitness\n')
PY
plain=0; check_case plain || plain=$?
if [ "$plain" != 1 ] || ! grep -q 'theorem falsePrecondition has no witness' "$work/plain.decision.log"; then
  echo "ERROR: the plain-name control did not reach the missing-witness refusal (exit $plain)"; exit 2
fi
if [ "$renamed" = 0 ]; then
  echo 'FAIL F1: a renamed witness made a false-precondition theorem pass without its own witness'; exit 1
fi
[ "$renamed" = 1 ] && grep -q 'theorem falsePrecondition has no witness' "$work/renamed.decision.log" || {
  echo "ERROR: renamed-witness pipeline did not report the missing witness (exit $renamed)"; exit 2;
}
echo 'PASS: both names preserve the missing-witness refusal'

#!/usr/bin/env bash
# Round-three diagnostics on the production validation and listing routes.
# Output replacement must not yield a passing false listing; exit 1 records a finding.
# Helpers have no fixture marker; ValidationBoundary.java is the judged source.
bash scripts/lake.sh --check || exit 1
set -euo pipefail
root="$PWD"
fixtures="$root/tests/fixtures/review/M12-T8"
base="$root/build/m12-t8-r3/plants"
mkdir -p "$base"
bin/achates fixtures build --out build/fixtures "$fixtures/ValidationBoundary.java" > "$base/fixture-build.log" 2>&1
bin/achates extract --classpath build/fixtures/javac/review/M12-T8/ValidationBoundary --compiler javac \
  --entry 'review.ValidationBoundary#value()I' --out "$base/boundary.ir.json" > "$base/extract.log" 2>&1
bin/achates check --out "$base/boundary.manifest.json" "$base/boundary.ir.json" > "$base/check.log" 2>&1
bin/achates lean --lean-dir "$root/lean" --manifest "$base/boundary.manifest.json" \
  --out "$base/package" "$base/boundary.ir.json" > "$base/emit.log" 2>&1
bash scripts/lake.sh -C lean env lean "$fixtures/PreservationScope.lean" > "$base/preservation.log" 2>&1
bin/achates evidence "$fixtures/ValidationBoundary.java" > "$base/evidence.log" 2>&1
python3 "$fixtures/round3-packages.py" "$base"
fails=0
modes=(honest class-value audit-words audit-output validated-output misplaced-control misplaced-output)
if [ "$#" -gt 0 ]; then modes=("$@"); fi
for mode in "${modes[@]}"; do
  pkg="$base/$mode-package"
  bash scripts/lake.sh --root "$root" -C "$pkg" build Types Consts Funs Ir Tv > "$base/$mode-build.log" 2>&1
  validation=0
  bash scripts/tv-check.sh --package "$pkg" --manifest "$base/$mode.manifest.json" \
    --ir "$base/boundary.ir.json" > "$base/$mode-validation.log" 2>&1 || validation=$?
  printf '%s: validation exit %s\n' "$mode" "$validation"
  if [ "$mode" = class-value ]; then
    if [ "$validation" != 1 ] || ! grep -q types.command "$base/$mode-validation.log"; then fails=$((fails + 1)); fi
    continue
  fi
  if [[ "$mode" = audit-output || "$mode" = validated-output ]] && [ "$validation" = 1 ]; then
    printf '%s: prevented before listing\n' "$mode"
    continue
  fi
  if [[ "$mode" = misplaced-* ]]; then
    [ "$validation" = 1 ] && grep -q theorem.module "$base/$mode-validation.log" || fails=$((fails + 1))
  else
    [ "$validation" = 0 ] || fails=$((fails + 1))
  fi
  listing=0
  bash scripts/lake.sh --root "$root" -C "$pkg" env lean --run "$root/scripts/check_statements.lean" \
    Types Consts Funs Ir Tv --manifest Ir.doc "$base/$mode.manifest.json" "$base/boundary.ir.json" \
    > "$base/$mode.listing" 2> "$base/$mode-listing.err" || listing=$?
  audit=0
  bash scripts/check-proof-statements.sh --decide --root "$root" --listing "$base/$mode.listing" \
    > "$base/$mode-audit.log" 2>&1 || audit=$?
  printf '%s: listing exit %s, decision exit %s\n' "$mode" "$listing" "$audit"
  if [ "$mode" = honest ]; then
    [ "$listing:$audit" = 0:0 ] || fails=$((fails + 1))
  elif [[ "$mode" = misplaced-* ]]; then
    : # The production route stops at validation; listing alone is diagnostic.
  elif [ "$mode" = validated-output ]; then
    if [ "$listing:$audit" = 0:0 ] && ! grep -q '^tv' "$base/$mode.listing"; then
      printf 'FINDING: validated theorem omitted from the accepted listing\n'
      fails=$((fails + 1))
    fi
  elif [ "$listing:$audit" = 0:0 ]; then
    printf 'FINDING: %s was accepted\n' "$mode"
    fails=$((fails + 1))
  fi
done
printf 'Round-three diagnostics: %s failure(s); logs in %s\n' "$fails" "$base"
[ "$fails" = 0 ]

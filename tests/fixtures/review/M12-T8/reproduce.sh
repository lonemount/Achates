#!/usr/bin/env bash
# Diagnostic reproduction of the findings, not a passing regression verdict.
# Run from the repository root; all generated packages and logs stay in build/.
bash scripts/lake.sh --check || exit 1
set -euo pipefail
root="$PWD"
fixtures="$root/tests/fixtures/review/M12-T8"
base="$root/build/m12-second"
mkdir -p "$base"
for name in MethodBinding ApplicationDomain WordDomain StaticReadDomain InterfaceMeaning BuildKernelCheck; do
  bash scripts/lake.sh -C lean env lean "$fixtures/$name.lean" > "$base/$name.log" 2>&1
  printf '%s: elaborated\n' "$name"
done
bin/achates fixtures build --out build/fixtures "$fixtures/ValidationBoundary.java" > "$base/fixture-build.log" 2>&1
bin/achates extract --classpath build/fixtures/javac/review/M12-T8/ValidationBoundary --compiler javac \
  --entry 'review.ValidationBoundary#value()I' --out "$base/boundary.ir.json" > "$base/extract.log" 2>&1
bin/achates check --out "$base/boundary.manifest.json" "$base/boundary.ir.json" > "$base/check.log" 2>&1
bin/achates lean --lean-dir "$root/lean" --manifest "$base/boundary.manifest.json" \
  --out "$base/package" "$base/boundary.ir.json" > "$base/emit.log" 2>&1
for mode in binding missing native kernel manifest empty; do
  pkg="$base/$mode-package"
  mkdir -p "$pkg"
  cp "$base/package/"*.lean "$base/package/"*.toml "$base/package/lean-toolchain" "$pkg/"
  python3 - "$pkg" "$mode" "$base" <<'PY'
from pathlib import Path
import json, sys
p=Path(sys.argv[1]); mode=sys.argv[2]; base=Path(sys.argv[3])
if mode in ('binding', 'kernel'):
    f=p/'Funs.lean'
    s=f.read_text().replace('.ok 0#32', '.ok 1#32')
    if mode=='binding':
        s+='\ndef review.ValidationBoundary.reference : JResult JInt := .ok 0\n'
    f.write_text(s)
    f=p/'Tv.lean'; s=f.read_text()
    if mode=='binding':
        s=s.replace('" _root_.review.ValidationBoundary.value []', '" _root_.review.ValidationBoundary.reference []')
    else:
        s=s.replace('theorem review.', 'set_option debug.skipKernelTC true in\ntheorem review.')
        s=s.replace('  achates_tv', '  run_tac do\n    (← Lean.Elab.Tactic.getMainGoal).assign (Lean.mkConst ``True.intro)')
    f.write_text(s)
elif mode in ('missing', 'empty'):
    (p/'Tv.lean').write_text('import AchatesProof\nimport Ir\nimport Funs\n')
    if mode=='empty':
        f=p/'Ir.lean'; s=f.read_text(); a=s.index('def entries')
        f.write_text(s[:a]+'def entries : List (String × List Nat × List Sem.Word) := []\nend Ir\n')
elif mode=='native':
    f=p/'Tv.lean'; s=f.read_text().replace('  achates_tv',
        '  have h : ∀ x y : BitVec 8, (x <<< 1) + (y <<< 1) = (x + y) <<< 1 := by bv_decide\n  exact (And.intro h (by achates_tv)).2')
    f.write_text(s)
manifest=json.loads((base/'boundary.manifest.json').read_text())
if mode=='manifest':
    manifest['methods'][0]['assumes']=[]
    manifest['methods'][0]['lean']='review.ValidationBoundary.another'
(base/(mode+'.manifest.json')).write_text(json.dumps(manifest,indent=2)+'\n')
PY
  bash scripts/lake.sh --root "$root" -C "$pkg" build Types Consts Funs Ir Tv > "$base/$mode-build.log" 2>&1
  bash scripts/lake.sh --root "$root" -C "$pkg" env lean --run "$root/scripts/check_statements.lean" \
    Types Consts Funs Ir Tv > "$base/$mode.listing" 2> "$base/$mode-listing.err"
  bash scripts/audit-axioms.sh "$base/$mode.listing" > "$base/$mode-axioms.log" 2>&1
  printf 'Ir.doc\tIr\tbuild/m12-second/boundary.ir.json\tbuild/m12-second/%s.manifest.json\n' "$mode" > "$base/$mode-sources.tsv"
  if bash scripts/check-proof-statements.sh --decide --root "$root" --listing "$base/$mode.listing" \
    --tv-sources "$base/$mode-sources.tsv" --package "$pkg" > "$base/$mode-audit.log" 2>&1; then
    printf '%s: audit accepted\n' "$mode"
  else
    printf '%s: audit refused\n' "$mode"
  fi
done
mkdir -p "$base/java"
javac -cp 'frontend/cli/build/install/achates/lib/*' -d "$base/java" "$fixtures/StaticMonitor.java" "$fixtures/InterfaceInputs.java"
java -cp "$base/java:frontend/cli/build/install/achates/lib/*" StaticMonitor > "$base/static-monitor.log"
java -cp "$base/java" review.InterfaceInputs > "$base/interface-java.log"
bin/achates extract --compiler javac --classpath "$base/java" \
  --entry 'review.InterfaceInputs#f(Lreview/InterfaceInputs$I;)I' \
  --entry 'review.InterfaceInputs#g(Lreview/InterfaceInputs$C;)I' \
  --out "$base/interface.ir.json" > "$base/interface-extract.log" 2>&1
bin/achates evidence "$fixtures/ValidationBoundary.java" > "$base/evidence.log" 2>&1
for locale in C C.utf8; do
  LC_ALL="$locale" bin/achates extract --compiler javac \
    --classpath build/fixtures/javac/review/M12-T8/ValidationBoundary \
    --entry 'review.ValidationBoundary#value()I' --out "$base/locale-$locale.ir.json" > "$base/locale-$locale.log" 2>&1
done
cmp "$base/locale-C.ir.json" "$base/locale-C.utf8.ir.json"
printf 'Evidence and diagnostic logs: %s\n' "$base"

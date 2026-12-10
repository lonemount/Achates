#!/usr/bin/env bash
# M8-T7 round 10, adapted at round 11: each actual Lake route checks its tree.
# No timed assertions. The stand-in only prints a message and exits.
set -euo pipefail
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/m8-t7-r10-preflight.XXXXXX")"
mkdir -p "$work/tmp"
python3 - "$root" "$work" <<'PY'
from pathlib import Path
import shutil, sys
r, w = map(Path, sys.argv[1:])
p = w/'root'
for rel in ['scripts/lake.sh', 'lean/lakefile.toml', 'lean/lake-manifest.json',
            'lean/lean-toolchain', 'frontend/emit/src/test/java/achates/emit/LeanScratch.java']:
    dest = p/rel
    dest.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(r/rel, dest)
shutil.copytree(r/'lean/AchatesProof/BuildConfig', p/'lean/AchatesProof/BuildConfig')
(w/'bin').mkdir()
probe = w/'bin/lake'
probe.write_text('#!/usr/bin/env bash\necho REVIEW_LAKE_STARTED_BEFORE_ROOT_CHECK\nexit 19\n')
probe.chmod(0o755)
PY
tool="$root/tests/fixtures/review/M8-T5t/tools/real-lake.sh"
# A clean-root control must exercise the stand-in; its exit is the tool's own
# result about its old configuration probes, not the assertion of this set.
control=0
PATH="$work/bin:$PATH" TMPDIR="$work/tmp" bash "$tool" "$work/root" > "$work/control.log" 2>&1 || control=$?
grep -q REVIEW_LAKE_STARTED_BEFORE_ROOT_CHECK "$work/control.log" || {
  echo "ERROR: clean-root control did not start the Lake stand-in (exit $control); $work/control.log"; exit 2;
}
printf '#check ReviewConfigurationMustNotRun\n' > "$work/root/lean/lakefile.lean"
# Two independently chosen sets must refuse at their first check.
for set in M8-T5e M8-T1b; do
  rc=0
  PATH="$work/bin:$PATH" bash "$root/tests/fixtures/review/$set/run.sh" "$work/root" > "$work/$set.log" 2>&1 || rc=$?
  if [ "$rc" != 1 ] || [ "$(wc -l < "$work/$set.log")" != 1 ] ||
      ! grep -q '^lake: REFUSED, lean/lakefile.lean exists' "$work/$set.log"; then
    echo "ERROR: $set did not refuse at its first check (exit $rc); $work/$set.log"; exit 2
  fi
  echo "PASS: $set refuses before any tool starts"
done
rc=0
PATH="$work/bin:$PATH" TMPDIR="$work/tmp" bash "$tool" "$work/root" > "$work/planted.log" 2>&1 || rc=$?
echo "M8-T7 r10 evidence: $work"
if grep -q REVIEW_LAKE_STARTED_BEFORE_ROOT_CHECK "$work/planted.log"; then
  # Section 1 now permits this route-only tool to run its checked scratch
  # cases before refusing the checkout. The root line is optional for it.
  if grep -Eq 'the checkout.*exit 1.*lake: REFUSED, lean/lakefile.lean exists' "$work/planted.log" &&
      ! grep 'the checkout' "$work/planted.log" | grep -q REVIEW_LAKE_STARTED_BEFORE_ROOT_CHECK; then
    echo 'PASS: checked scratch routes run; the planted checkout route refuses'
    exit 0
  fi
  echo 'FAIL: the planted checkout route did not refuse before Lake starts'
  exit 1
fi
if [ "$rc" != 1 ] || [ "$(wc -l < "$work/planted.log")" != 1 ] ||
    ! grep -q '^lake: REFUSED, lean/lakefile.lean exists' "$work/planted.log"; then
  echo "ERROR: standalone tool did not give the first-check refusal (exit $rc); $work/planted.log"; exit 2
fi
echo 'PASS: standalone tool refuses before starting work'

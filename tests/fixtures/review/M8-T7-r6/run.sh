#!/usr/bin/env bash
# M8-T7 r6 F1: the source refusal must cover the same files Lake builds.
# No timed assertion; the Lean probe emits a message and performs no file/process IO.
set -euo pipefail
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
fixtures="$(cd "$(dirname "$0")" && pwd)"
fails=0
# This definition first exists on main after M8-T5m.
if [ -f "$root/scripts/proof-suite.sh" ]; then
  bash "$fixtures/key.sh" "$root" || fails=$((fails + 1))
fi
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/review-M8-T7-r6.XXXXXX")"
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/lean/ProofRegression" "$work/payload"
cp "$root/lean/lean-toolchain" "$work/lean/"
printf 'import Lean\n' > "$work/lean/AchatesProof.lean"
printf 'import Init\n' > "$work/lean/ProofRegression.lean"
cat > "$work/lean/lakefile.toml" <<'LAKE'
name = "ReviewM8T7R6"
[[lean_lib]]
name = "AchatesProof"
[[lean_lib]]
name = "ProofRegression"
globs = ["ProofRegression.*"]
LAKE
cp "$fixtures/LinkedProbe.lean" "$work/payload/Probe.lean"
ln -s ../../payload "$work/lean/ProofRegression/Linked"
# First establish that the exact Lake glob reaches the file (safe message only).
if ! env -C "$work/lean" lake build ProofRegression > "$work/build.log" 2>&1; then
  tail -20 "$work/build.log" >&2
  echo 'M8-T7-r6: setup failed: the Lake control must build' >&2
  exit 2
fi
grep -q 'M8_T7_R6_LINK_ELABORATED' "$work/build.log" || {
  echo 'M8-T7-r6: setup failed: Lake did not elaborate the linked file' >&2; exit 2;
}
if bash "$root/scripts/check-proof-statements.sh" --scan --root "$work" > "$work/scan.log" 2>&1; then
  cat "$work/scan.log"
  echo 'M8-T7-r6 FAIL F1: scan admits a directory symlink whose Probe.lean Lake executes; the probe has run_cmd and an untemplated theorem' >&2
  exit 1
fi
# A refusal must concern the omitted file or link, not an unrelated build failure.
if ! grep -Ei 'Linked|Probe|symlink|symbolic link' "$work/scan.log" > /dev/null; then
  tail -20 "$work/scan.log" >&2
  echo 'M8-T7-r6: unrelated refusal is not a passing regression' >&2
  exit 2
fi
[ "$fails" = 0 ] || exit 1
echo 'M8-T7-r6: ok (the linked source is refused before the suite build)'

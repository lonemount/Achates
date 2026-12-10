#!/usr/bin/env bash
# Promise final round 7: configuration-before-Lake and complete proof keys.
# These are shell/Lean check fixtures, not bytecode verdict fixtures. No timed assertion.
set -euo pipefail
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
fixtures="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$root/build"
work="$(mktemp -d "$root/build/review-M8-T7-r7.XXXXXX")"
trap 'rm -rf "$work"' EXIT
fails=0

# Load the real gate's functions without its CLI dispatch. Keep the checkout
# prelude out of Gradle's container-cache setup: this probe runs no Gradle.
cp -R "$root/scripts" "$work/scripts"
mkdir -p "$work/lean/AchatesProof/BuildConfig" "$work/lean/ProofRegression"
for f in lakefile.toml lake-manifest.json lean-toolchain; do
  cp "$root/lean/$f" "$work/lean/$f"
  # A pre-pin checkout can run the regression too; the unmodified config is
  # the control. On main these copies equal its reviewed BuildConfig pins.
  cp "$root/lean/$f" "$work/lean/AchatesProof/BuildConfig/$f"
done
cp "$fixtures/lakefile.lean" "$work/lean/lakefile.lean"
cat > "$work/gate-driver.sh" <<'SH'
#!/usr/bin/env bash
set -e
unset ACHATES_IN_CONTAINER
source "$(dirname "$0")/scripts/gate.sh"
# Exercise tier_gate's real command order. Run the first always-build in the
# foreground, then end this probe; no unrelated gate work is needed. An added
# synchronous preflight must succeed before this scheduling call is reached.
bg_begin_always() { shift; "$@"; exit $?; }
step() { shift; "$@"; }
tier_gate
SH
rc=0
bash "$work/gate-driver.sh" > "$work/gate.log" 2>&1 || rc=$?
if grep -q M8_T7_R7_CONFIG_EXECUTED "$work/gate.log"; then
  echo 'M8-T7-r7 FAIL F1: tier_gate runs the refused lakefile before the configuration check'
  grep M8_T7_R7_CONFIG_EXECUTED "$work/gate.log"
  fails=$((fails + 1))
elif [ "$rc" = 0 ] || ! grep -Eq 'REFUSED|configuration|pin' "$work/gate.log"; then
  tail -12 "$work/gate.log" >&2
  echo 'M8-T7-r7: unrelated gate failure is not a passing refusal' >&2
  exit 2
else
  echo 'M8-T7-r7: F1 configuration refused before the first gate build'
fi

# The proof key's exact functions, with its independent versions/install
# inputs held fixed as in gate.sh's pk() self-test. No memo record is changed.
cp "$fixtures/NoWitness.lean" "$work/NoWitness.lean"
cat > "$work/key-driver.sh" <<'SH'
#!/usr/bin/env bash
set -e
unset ACHATES_IN_CONTAINER
source "$(dirname "$0")/scripts/gate.sh"
git init -q
printf 'Hidden.lean\n' > lean/ProofRegression/.gitignore
printf 'import AchatesProof\ndef innocent := 1\n' > lean/ProofRegression/Hidden.lean
pk() { MEMO_FILES="$(tree_files "$PWD")" MEMO_VERSIONS=v1 INSTALL_KEY=ik1 proofs_tree; }
before="$(pk)"
cp NoWitness.lean lean/ProofRegression/Hidden.lean
after="$(pk)"
printf 'before %s\nafter  %s\n' "$before" "$after"
if [ -f scripts/proof-suite.sh ]; then
  source scripts/proof-suite.sh
  suite_modules "$PWD" | grep -qx ProofRegression.Hidden || exit 2
fi
[ -n "$before" ] && [ -n "$after" ] || exit 2
[ "$before" != "$after" ]
SH
key_rc=0
bash "$work/key-driver.sh" > "$work/key.log" 2>&1 || key_rc=$?
if [ "$key_rc" = 0 ]; then
  echo 'M8-T7-r7: F2 ignored module contents change the proof key'
elif [ "$key_rc" != 1 ]; then
  cat "$work/key.log" >&2
  echo 'M8-T7-r7: key probe setup failed' >&2
  exit 2
else
  cat "$work/key.log"
  echo 'M8-T7-r7 FAIL F2: changing an ignored regular suite module leaves the proof key unchanged'
  fails=$((fails + 1))
fi
[ "$fails" = 0 ] || exit 1
echo 'M8-T7-r7: ok'

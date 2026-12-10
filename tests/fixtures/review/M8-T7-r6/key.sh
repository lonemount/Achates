#!/usr/bin/env bash
# F1's cache consequence: a newly reachable suite file must invalidate a pass.
set -euo pipefail
review_root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"
source "$review_root/scripts/gate.sh"
mkdir -p "$review_root/build"
review_work="$(mktemp -d "$review_root/build/review-M8-T7-r6-key.XXXXXX")"
trap 'rm -rf "$review_work"' EXIT
mkdir -p "$review_work/scripts" "$review_work/lean/ProofRegression" "$review_work/payload"
cp "$review_root/scripts/proof-suite.sh" "$review_root/scripts/proof-models.sh" "$review_work/scripts/"
printf 'import Init\n' > "$review_work/lean/ProofRegression.lean"
printf 'import AchatesProof\n' > "$review_work/payload/Probe.lean"
cd "$review_work"
git init -q
review_key() { MEMO_FILES="$(tree_files "$review_work")" MEMO_VERSIONS=v1 INSTALL_KEY=constant proofs_tree; }
review_before="$(review_key)"
ln -s ../../payload lean/ProofRegression/Linked
# Refusing to make a key is also safe; reusing the old passing key is not.
if ! review_after="$(review_key)"; then
  echo 'M8-T7-r6: ok (proof key refuses the linked directory)'; exit 0
fi
if [ "$review_before" = "$review_after" ]; then
  echo 'M8-T7-r6 FAIL F1: adding a directory symlink that Lake traverses leaves the proof key unchanged' >&2
  exit 1
fi
echo 'M8-T7-r6: ok (the linked directory invalidates the proof key)'

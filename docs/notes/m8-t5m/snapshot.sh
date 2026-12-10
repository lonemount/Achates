#!/usr/bin/env bash
# The three-prover snapshot of M8-T5m (plan/M8-tasks.md on branch M8-T5, "M8-T5m", item 5), rebuilt under build/ and nowhere else:
# this checkout's lean/ (its .lake kept, so AchatesProof is not rebuilt), scripts/ and Makefile; the doc of branch M8-T5 (docs/promise/proof-templates.md,
# the final templates); the files of lean/ProofRegression/ of the three prover branches, read with `git show <branch>:<path>` (the root file stays this
# checkout's: a docstring); and the goldens the models name (their SOURCE files), copied from this checkout.
#   docs/notes/m8-t5m/snapshot.sh [<dest>]     (default: build/m8-t5m-snapshot; refuses a dest that exists)
# Then, from the snapshot:  ACHATES_CLI=<checkout>/bin/achates make proofs     (the models check regenerates each model with the CLI)
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
dest="${1:-$here/build/m8-t5m-snapshot}"
[ ! -e "$dest" ] || { echo "snapshot: $dest exists" >&2; exit 2; }
mkdir -p "$dest/docs/promise" "$dest/build"
cp -a "$here/lean" "$here/scripts" "$here/Makefile" "$dest/"
rm -rf "$dest/lean/ProofRegression"
mkdir -p "$dest/lean/ProofRegression"
git -C "$here" show M8-T5:docs/promise/proof-templates.md > "$dest/docs/promise/proof-templates.md"
n=0
for b in M8-T3a M8-T3b M8-T3c; do
  echo "$b $(git -C "$here" rev-parse --short "$b")"
  while IFS= read -r f; do
    [ "$f" = lean/ProofRegression.lean ] && continue
    mkdir -p "$dest/$(dirname "$f")"
    git -C "$here" show "$b:$f" > "$dest/$f"
    n=$((n + 1))
  done < <(git -C "$here" ls-tree -r --name-only "$b" lean/ProofRegression)
done
# the goldens each SOURCE names
while IFS= read -r s; do
  while read -r _ g; do
    mkdir -p "$dest/$(dirname "$g")"; cp "$here/$g" "$dest/$g"
  done < "$dest/$s"
done < <(cd "$dest" && find lean/ProofRegression -name SOURCE | LC_ALL=C sort)
echo "snapshot: $n files of lean/ProofRegression/ from three branches, in $dest"

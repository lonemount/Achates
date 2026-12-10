#!/usr/bin/env bash
# The snapshot of docs/notes/m8-t5m/snapshot.sh for ONE prover branch (M8-T5v: the result of `make proofs` on each of M8-T3a, M8-T3b and M8-T3c alone), rebuilt
# under build/: this checkout's lean/ (its .lake kept), scripts/ and Makefile; the doc of branch M8-T5; the files of lean/ProofRegression/ of the branch named, read
# with `git show <branch>:<path>` (the root file stays this checkout's); and the goldens the models name, copied from this checkout.
#   docs/notes/m8-t5v/branch-snapshot.sh <branch> <dest>     (refuses a dest that exists)
# Then, from the snapshot:  ACHATES_CLI=<checkout>/bin/achates make proofs
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
b="$1"; dest="$2"
[ ! -e "$dest" ] || { echo "branch-snapshot: $dest exists" >&2; exit 2; }
mkdir -p "$dest/docs/promise" "$dest/build"
cp -a "$here/lean" "$here/scripts" "$here/Makefile" "$dest/"
rm -rf "$dest/lean/ProofRegression"
mkdir -p "$dest/lean/ProofRegression"
git -C "$here" show M8-T5:docs/promise/proof-templates.md > "$dest/docs/promise/proof-templates.md"
n=0
echo "$b $(git -C "$here" rev-parse --short "$b")"
while IFS= read -r f; do
  [ "$f" = lean/ProofRegression.lean ] && continue
  mkdir -p "$dest/$(dirname "$f")"
  git -C "$here" show "$b:$f" > "$dest/$f"
  n=$((n + 1))
done < <(git -C "$here" ls-tree -r --name-only "$b" lean/ProofRegression)
while IFS= read -r s; do
  while read -r _ g; do
    mkdir -p "$dest/$(dirname "$g")"; cp "$here/$g" "$dest/$g"
  done < "$dest/$s"
done < <(cd "$dest" && find lean/ProofRegression -name SOURCE | LC_ALL=C sort)
echo "branch-snapshot: $n files of lean/ProofRegression/ from $b, in $dest"

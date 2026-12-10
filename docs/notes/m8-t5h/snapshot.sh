#!/usr/bin/env bash
# The snapshot of M8-T5h (plan/M8-tasks.md, "M8-T5h", item 3), rebuilt: this checkout's lean/, scripts/, docs/promise/ and Makefile, the three
# provers' lean/ProofRegression/ (git show <branch>:<path>), the doc of branch M8-T5, and the goldens each model's SOURCE names, under
# build/m8-t5h-snapshot. It makes no worktree and no branch; lean/.lake is copied as a build cache.
#   docs/notes/m8-t5h/snapshot.sh            builds the directory and prints the three branches' heads
set -euo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
snap="$here/build/m8-t5h-snapshot"
rm -rf "$snap"; mkdir -p "$snap"
tar -C "$here" -c --exclude=lean/.lake --exclude=lean/ProofRegression lean scripts docs/promise Makefile | tar -C "$snap" -x
cp -a "$here/lean/.lake" "$snap/lean/.lake"
for b in M8-T3a M8-T3b M8-T3c; do
  printf '%s %s\n' "$b" "$(git -C "$here" rev-parse "$b")"
  git -C "$here" archive "$b" lean/ProofRegression | tar -C "$snap" -x
done
printf 'M8-T5 %s\n' "$(git -C "$here" rev-parse M8-T5)"
git -C "$here" show M8-T5:docs/promise/proof-templates.md > "$snap/docs/promise/proof-templates.md"
find "$snap/lean/ProofRegression/Models" -name SOURCE | sort | while read -r src; do
  while read -r _ path; do
    mkdir -p "$snap/$(dirname "$path")"; cp "$here/$path" "$snap/$path"
  done < "$src"
done
find "$snap/lean/ProofRegression" -name '*.lean' -not -path '*/Models/*' | sort | sed "s|^$snap/||"

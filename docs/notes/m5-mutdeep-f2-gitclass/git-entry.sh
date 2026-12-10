#!/usr/bin/env bash
# Can a .git entry ever be a byte of a tree? Private repository beneath build/, its own config only.
set -u
d=$(mktemp -d "$PWD/repo.XXXXXX"); cd "$d" || exit 2
export GIT_CONFIG_NOSYSTEM=1 HOME="$d/home"; mkdir -p "$HOME"
git init -q --template= w && cd w || exit 2
git -c gc.auto=0 commit -q --allow-empty -m base -c user.name=p -c user.email=p@x.invalid 2>/dev/null || git -c user.name=p -c user.email=p@x.invalid -c gc.auto=0 commit -q --allow-empty -m base
blob=$(printf 'gitdir: /elsewhere\n' | git hash-object -w --stdin)
for p in .git sub/.git; do
  printf '%s: ' "update-index --add $p"; git update-index --add --cacheinfo "100644,$blob,$p" 2>&1 | head -1; echo " exit ${PIPESTATUS[0]}"
done
mkdir sub; printf 'gitdir: /elsewhere\n' > sub/.git; printf 'x\n' > tracked
git add -A 2>&1 | head -2; printf 'ls-files after add -A: '; git ls-files | tr '\n' ' '; echo
git -c user.name=p -c user.email=p@x.invalid -c gc.auto=0 commit -q -m t
printf 'archive members: '; git archive HEAD | tar -t | tr '\n' ' '; echo
git worktree add -q ../wt2 2>/dev/null; printf 'worktree entry: '; [ -f ../wt2/.git ] && head -c 200 ../wt2/.git; printf 'rev-parse in wt2: '; git -C ../wt2 rev-parse --path-format=absolute --git-dir --git-common-dir | sed "s#$d#<d>#" | tr '\n' ' '; echo

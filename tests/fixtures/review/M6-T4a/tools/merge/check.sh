#!/usr/bin/env bash
# The limited round on M6-T4a's merge of main ("Order", item 4.2; decision "M6-T4a-number", item 5). Not run by run.sh: it needs
# the repository's history (the gate runs a set in a copy of the tree). Usage: tools/merge/check.sh [--update] [<repo root>]
#   1. the merge commit's tree equals Git's automatic merge of its parents outside docs/ir-spec.md and docs/ownership.md;
#   2. in those two, outside the conflict regions the text equals the automatic merge line for line and in order (regions.py);
#      inside each region every nonblank line of both sides is present verbatim, nothing from neither side (regions.py,
#      threeway.py against the base), each side in its own order and the multiset exactly ours + theirs (order.py);
#   3. the renumbering commit changes exactly the nine lines of decision "M6-T4a-number", item 3, each by 10e -> 10f alone, and
#      afterwards the three docs hold 10f 4, 2, 1 times and 10e exactly main's lines.
# The output is pinned in expected/merge.txt; --update rewrites it (read its diff).
set -u
update=0; [ "${1:-}" = --update ] && { update=1; shift; }
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"; root="$(cd "${1:-.}" && pwd)"; cd "$root"
MERGE=602a6cbd4b11226f5d4bdbfbddcc0637bb515e5b; RENUM=8ef69be47b560ad2dafe79cf7efd4405370cc467
OURS=c6904a3a52e224e55e7543a6ddace10868fba07f; THEIRS=76cca7c9050a3d3545583376622c31d9c4438f1c
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
{
  echo "merge $MERGE parents $(git rev-parse "$MERGE^1") $(git rev-parse "$MERGE^2") (ours $OURS theirs $THEIRS)"
  [ "$(git rev-parse "$MERGE^1") $(git rev-parse "$MERGE^2")" = "$OURS $THEIRS" ] && echo "ok   parents as recorded" || echo "BAD  parents differ"
  base="$(git merge-base "$OURS" "$THEIRS")"; echo "base $base"
  auto="$(git merge-tree --write-tree "$OURS" "$THEIRS" | head -1)"; echo "automatic merge tree $auto"
  echo "== 1. files where the merge commit differs from the automatic merge"
  git diff --name-only "$auto" "$MERGE" | sed 's/^/     /'
  [ "$(git diff --name-only "$auto" "$MERGE" | sort | tr '\n' ' ')" = "docs/ir-spec.md docs/ownership.md " ] && echo "ok   the two conflicted texts only" || echo "BAD  other files differ"
  for f in ir-spec ownership; do
    git show "$auto:docs/$f.md" > "$tmp/$f.auto"; git show "$MERGE:docs/$f.md" > "$tmp/$f.res"; git show "$base:docs/$f.md" > "$tmp/$f.base"
    echo "== 2. docs/$f.md: regions.py"; python3 "$here/regions.py" "$tmp/$f.auto" "$tmp/$f.res" | grep -v "present verbatim"
    echo "== 2. docs/$f.md: threeway.py (lines of the resolution from neither side, if any)"
    python3 "$here/threeway.py" "$tmp/$f.auto" "$tmp/$f.res" "$tmp/$f.base" | grep -v "IN BASE verbatim\|edited by this side\|resolved = " 
    echo "== 2. docs/$f.md: order.py"; python3 "$here/order.py" "$tmp/$f.auto" "$tmp/$f.res" "$tmp/$f.base"
  done
  echo "== 3. renumbering $RENUM (parent $(git rev-parse "$RENUM^"))"
  [ "$(git rev-parse "$RENUM^")" = "$MERGE" ] && echo "ok   its parent is the merge commit" || echo "BAD  its parent is not the merge commit"
  git show --format= --numstat "$RENUM" | sed 's/^/     /'
  git show --format= -U0 "$RENUM" | python3 "$here/renumber.py"
  for c in "$RENUM" "$THEIRS"; do for f in docs/ir-spec.md docs/ownership.md docs/naming.md; do
    printf '     %s %-18s 10e=%s 10f=%s\n' "${c:0:8}" "$f" "$(git show "$c:$f" | grep -o 10e | wc -l)" "$(git show "$c:$f" | grep -o 10f | wc -l)"
    [ "$c" = "$RENUM" ] && { diff <(git show "$RENUM:$f" | grep -F 10e | sort) <(git show "$THEIRS:$f" | grep -F 10e | sort) > /dev/null && echo "ok   $f: the 10e lines are main's" || echo "BAD  $f: 10e lines differ from main's"; }
  done; done
  echo "     headings: $(git show "$RENUM:docs/ir-spec.md" | grep -o '^## 10[a-z]*\.\|^## 11\.' | tr '\n' ' ')"
} > "$tmp/out.txt" 2>&1
if [ "$update" = 1 ]; then cp "$tmp/out.txt" "$here/../../expected/merge.txt"; echo "pin rewritten"; exit 0; fi
if grep -q "^BAD\|: BAD\|in order: False\|bad [1-9]" "$tmp/out.txt"; then cat "$tmp/out.txt"; echo "M6-T4a merge check: FAILED" >&2; exit 1; fi
if diff -u "$here/../../expected/merge.txt" "$tmp/out.txt" > "$tmp/d.txt"; then echo "M6-T4a merge check: ok ($(grep -c '^ok' "$tmp/out.txt") ok lines equal the pin)"; else cat "$tmp/d.txt"; echo "M6-T4a merge check: FAILED (differs from expected/merge.txt)" >&2; exit 1; fi

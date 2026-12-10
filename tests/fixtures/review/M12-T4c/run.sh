#!/usr/bin/env bash
# Review set M12-T4c (round 1): Types.lean declares its classes through `achates_class`/`achates_node` (docs/naming.md, "The IR
# semantics": "Structures and their abstraction instances share one declaration"; docs/notes/m12-t1.md section 6).
# Property: each generated Types.lean declares exactly what it declared before (names, field order, types, constructors, payloads),
# each class's binders are the record's fields in record order with the record's own nullable/unsigned flags written exactly where
# one is true, each node's binders are ClassTrees' traversal; nothing else in the package moves.
#   GOLDENS  tools/readback.py on every golden Types.lean with a declaration, against its IR document (and, with main's text at
#            hand, the conversion back to the bare form equals it: how the 566 golden moves were confirmed in round 1).
#   PLANTS   tools/mutants.py: the three patches under patches/ (a flag dropped, the flags of the next field, two binders swapped),
#            each compiled against the installed CLI and run over Round4e and KtUnsignedTypes: Types.lean differs from the golden at
#            the pinned line and the read-back names the binder (expected/plants.tsv); the unpatched CLI writes the goldens.
#   NAMES    tools/Names.java: adversarial field names (quotes, backslashes, forbidden words in any case, non-BMP letters, the
#            macro's own binder names) through the real writer; the text elaborates with Lean and the zero object type-checks,
#            so Sem.leanField's spelling is the writer's for every one.
# Usage: run.sh [<repo root>] ; needs the installed CLI (frontend/cli/build/install/achates); check 3 builds the Lean library when it is not built.
set -u
root="$(cd "${1:-$(dirname "$0")/../../../..}" && pwd)"; here="$(cd "$(dirname "$0")" && pwd)"
tmp="$root/build/review/M12-T4c"; mkdir -p "$tmp"
fails=0; fail() { echo "FAIL $*"; fails=$((fails + 1)); }
echo "== 1. every golden Types.lean reads back as its records"
n=0; bad=0
while IFS= read -r t; do
  rel="${t#"$root/tests/fixtures/expected/lean/"}"; rel="${rel%/Types.lean}"
  ir="$root/tests/fixtures/expected/ir/$rel.ir.json"; [ -f "$ir" ] || { fail "no IR document for $rel"; continue; }
  n=$((n + 1))
  python3 -I "$here/tools/readback.py" "$ir" "$t" > "$tmp/rb.txt" 2>&1 || { bad=$((bad + 1)); head -3 "$tmp/rb.txt"; }
done < <(grep -rlE '^achates_(class|node) ' "$root/tests/fixtures/expected/lean" --include=Types.lean | LC_ALL=C sort)
echo "   $n goldens with a declaration, $bad fail"; [ "$bad" = 0 ] || fail "read-back of $bad golden(s)"
[ "$n" -ge 500 ] || fail "fewer than 500 goldens declare a class ($n): the search is wrong"
echo "== 2. the plants"
python3 -I "$here/tools/mutants.py" "$root" "$here" "$tmp" || fail "tools/mutants.py"
echo "== 3. adversarial names through the writer, elaborated by Lean"
lib="$root/frontend/cli/build/install/achates/lib"; mkdir -p "$tmp/names"
javac --release 21 -nowarn -cp "$lib/*" -d "$tmp/names" "$here/tools/Names.java" || fail "javac Names.java"
java -cp "$tmp/names:$lib/*" achates.emit.Names > "$tmp/names/Types.txt" || fail "Names: $(tail -1 "$tmp/names/Types.txt")"
{ cat "$tmp/names/Types.txt"; cat "$here/tools/names-check.lean"; } > "$tmp/names/Probe.lean"
# M12-S3a: the library the probe imports is built here when it is not (the copy of the declaration's proof has no lean/.lake; in the
# gate's checkout the Lean step built it, and this is Lake finding nothing to do), as review/M12-T4's run.sh does.
bash "$root/scripts/lake.sh" --root "$root" build AchatesExec > "$tmp/names/build.txt" 2>&1 || fail "names: lake build AchatesExec: $(tail -1 "$tmp/names/build.txt")"
if bash "$root/scripts/lake.sh" -C "$root/lean" env lean "$tmp/names/Probe.lean" > "$tmp/names/probe.out" 2>&1 && ! grep -q 'error' "$tmp/names/probe.out"; then
  cmp -s "$tmp/names/probe.out" "$here/expected/names-probe.txt" || fail "names: the zero object's type or the abstraction's field names and flags differ from expected/names-probe.txt"
else fail "names: Lean: $(grep -m1 error "$tmp/names/probe.out")"; fi
echo "M12-T4c: $fails failure(s)"
[ "$fails" = 0 ]

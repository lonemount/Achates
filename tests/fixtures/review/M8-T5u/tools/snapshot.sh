#!/usr/bin/env bash
# M8-T5u review (not run by run.sh): checkBindings over the provers' twelve statements and twelve witnesses.
# Usage: tests/fixtures/review/M8-T5u/tools/snapshot.sh <repo root> <snapshot>
#   <snapshot>: a tree made by `bash docs/notes/m8-t5m/snapshot.sh <snapshot>` and built by `make -C <snapshot> proofs`
#   (its lean/.lake holds the suite's oleans). Exit 0 when every list agrees.
# The tool writes RvSnap/Cross.lean: a second witness of each suite statement, the suite's own `achates_witness` line
# repeated in a module of its own (namespace RvSnap.Cross). tools/snapshot/RvSnap/Check.lean then compares checkBindings
# with the reference reading on 63 lists: the suite, reversed, with the cross witnesses before and after, the cross witnesses
# alone and with the statements; the suite without each entry; each own witness swapped for the cross one; each statement
# dropped beside the cross witnesses; eight strides.
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:?usage: snapshot.sh <repo root> <snapshot>}" && pwd)"
snap="$(cd "${2:?usage: snapshot.sh <repo root> <snapshot>}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
bash "$root/scripts/lake.sh" --root "$snap" --check || exit 1
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/src/RvSnap" "$tmp/olean/RvSnap"
cp "$here/snapshot/RvSnap/Check.lean" "$tmp/src/RvSnap/"
python3 -I - "$snap/lean/ProofRegression" "$tmp/src/RvSnap/Cross.lean" <<'PY' || exit 1
import os, re, sys
d, out = sys.argv[1], sys.argv[2]
mods, lines = [], []
for f in sorted(os.listdir(d)):
    if not f.endswith(".lean"):
        continue
    ns = None
    for line in open(os.path.join(d, f), encoding="utf-8"):
        m = re.match(r"namespace (\S+)$", line.rstrip("\n"))
        if m:
            ns = m.group(1)
        m = re.match(r"achates_witness (\w+) (\w+) (.*)$", line.rstrip("\n"))
        if m:
            kind, thm, args = m.groups()
            mods.append("ProofRegression." + f[:-5])
            lines += [f"open {ns} in", f"achates_witness {kind} {ns}.{thm} {args}"]
if len(lines) != 24:
    sys.exit(f"snapshot.sh: {len(lines) // 2} witness lines in the suite, want 12")
text = [f"import {m}" for m in sorted(set(mods))] + ["", "namespace RvSnap.Cross"] + lines + ["end RvSnap.Cross", ""]
open(out, "w", encoding="utf-8").write("\n".join(text))
PY
lp="$tmp/olean:$(bash "$root/scripts/lake.sh" --root "$snap" env printenv LEAN_PATH)" || exit 1
( cd "$snap/lean" && LEAN_PATH="$lp" lean -R "$tmp/src" -o "$tmp/olean/RvSnap/Cross.olean" "$tmp/src/RvSnap/Cross.lean" ) > "$tmp/cross.txt" 2>&1 && [ ! -s "$tmp/cross.txt" ] \
  || { echo "snapshot: RvSnap/Cross.lean:" >&2; sed -n 1,20p "$tmp/cross.txt" >&2; exit 1; }
( cd "$snap/lean" && LEAN_PATH="$lp" lean -R "$tmp/src" "$tmp/src/RvSnap/Check.lean" ) > "$tmp/check.txt" 2>&1 && [ ! -s "$tmp/check.txt" ] \
  || { echo "snapshot: RvSnap/Check.lean:" >&2; sed -n 1,20p "$tmp/check.txt" >&2; exit 1; }
echo "snapshot: ok (12 statements, 12 witnesses, 12 cross witnesses; 63 lists agree)"

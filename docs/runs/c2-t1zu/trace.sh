#!/usr/bin/env bash
# Show what the walk compares at a class D stop (C2-T1zu): copy a built package, turn on Lean's isDefEq trace for
# one theorem, build Tv through scripts/lake.sh (one Lean process) and print the division lookups and the failing comparison.
# Usage: bash docs/runs/c2-t1zu/trace.sh PKG_DIR THEOREM_NAME OUT_DIR
#   e.g. PKG_DIR build/c2-t1zu/stock/ecj/gen_G9122_h0_I_J/pkg (docs/runs/c2-t1zu/stock-replay.py writes it),
#        THEOREM_NAME gen.G9122.h0.tv
# The full trace (about 0.4 to 0.9 MB) stays in OUT_DIR/trace.log.
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
pkg="$1"; theorem="$2"; out="$3"
mkdir -p "$out"
[ ! -e "$out/pkg" ] || { echo "$out/pkg exists; give a new OUT_DIR" >&2; exit 2; }
cp -a "$pkg" "$out/pkg"
python3 -I - "$out/pkg/Tv.lean" "$theorem" <<'PY'
import sys
p, t = sys.argv[1], sys.argv[2]
s = open(p).read()
assert f"theorem {t} " in s, t
open(p, "w").write(s.replace(f"theorem {t} ", f"set_option trace.Meta.isDefEq true in\ntheorem {t} ", 1))
PY
bash "$root/scripts/lake.sh" --root "$root" -C "$out/pkg" build Tv > "$out/trace.log" 2>&1 || true
log="$out/trace.log"
echo "trace: $log, $(wc -c < "$log") bytes"
echo "-- division lookups (IR division =?= a model quotient's operation; a later quotient first):"
python3 -I - "$log" <<'PY'
import re, sys
lines = open(sys.argv[1]).read().split("\n")
for i, l in enumerate(lines):
    if re.match(r"^\[Meta\.isDefEq\] ✅️ Java\.[il](div|rem) ", l):
        entry = [l]
        for x in lines[i + 1:]:
            if x.lstrip().startswith("[") or not x.startswith(" "):
                break
            entry.append(x.strip())
        print(" ".join(entry))
PY
echo "-- the failing comparison (model's condition =?= the walk's):"
grep -E '^  \[Meta.isDefEq\] ❌️ .* =\?= ' "$log" | head -1 || true
grep -E '^error: Tv\.lean:.*achates_tv' -A2 "$log" || true

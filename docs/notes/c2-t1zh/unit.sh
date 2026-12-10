#!/usr/bin/env bash
# unit.sh <unit package dir> [<variant>]: copy a generated unit's `.achates-ir.json` and `.achates-manifest.json`
# (read only; their SHA-256 printed), write the package with the checkout's `achates lean`, and run listing.sh
# on it; with <variant> (flat, noconst, noclasses, oneconst, onepart), on a copy whose `Ir.lean` variant.py
# rewrote. Data under build/c2t1zh/unit/.
set -u
root="$(cd "$(dirname "$0")/../../.." && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
src="$1"; v="${2:-}"; u="$root/build/c2t1zh/unit"
if [ ! -f "$u/pkg/Ir.lean" ]; then
  mkdir -p "$u"; cp "$src/.achates-ir.json" "$u/doc.ir.json"; cp "$src/.achates-manifest.json" "$u/doc.manifest.json"
  ACHATES_NO_REBUILD=1 "$root/bin/achates" lean --lean-dir "$root/lean" --manifest "$u/doc.manifest.json" --out "$u/pkg" "$u/doc.ir.json" > "$u/emit.log" 2>&1 || exit 1
fi
sha256sum "$u/doc.ir.json" "$u/doc.manifest.json" | sed "s|$root/||"
if [ -z "$v" ]; then bash "$root/docs/notes/c2-t1zh/listing.sh" "$u/pkg" "$u/doc.manifest.json" "$u/doc.ir.json"; exit; fi
w="$root/build/c2t1zh/var-$v"; mkdir -p "$w/pkg"
for f in Types.lean Consts.lean Funs.lean lakefile.toml lean-toolchain lake-manifest.json; do cp "$u/pkg/$f" "$w/pkg/"; done
python3 -I "$root/docs/notes/c2-t1zh/variant.py" "$u/pkg/Ir.lean" "$w/pkg/Ir.lean" "$v" || exit 1
bash "$root/docs/notes/c2-t1zh/listing.sh" "$w/pkg" "$u/doc.manifest.json" "$u/doc.ir.json"

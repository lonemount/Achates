#!/usr/bin/env bash
# probe.sh <methods> [<statements>]: gen.py's four classes of small static methods (<methods> records in all,
# each method <statements> assignments long, 0 for `return x + k`), extracted, checked and written by the
# checkout's tool; the model's four modules built; then the statement listing's words audit run on them
# (C2-T1n's listing command with `Tv` left out: the audit reads `Ir.doc` alone). Data under build/c2t1zh/.
set -u
root="$(cd "$(dirname "$0")/../../.." && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
n="$1"; k="${2:-0}"; d="$root/build/c2t1zh/doc$n-s$k"
python3 -I "$root/docs/notes/c2-t1zh/gen.py" "$d" "$n" "$k" || exit 1
mkdir -p "$d/classes"
/opt/java/openjdk/bin/javac -d "$d/classes" "$d"/src/p/*.java || exit 1
export ACHATES_NO_REBUILD=1
"$root/bin/achates" extract --classpath "$d/classes" --compiler javac --closure "@$d/entries.args" --out "$d/doc.ir.json" || exit 1
"$root/bin/achates" check --out "$d/doc.manifest.json" "$d/doc.ir.json" || exit 1
"$root/bin/achates" lean --lean-dir "$root/lean" --manifest "$d/doc.manifest.json" --out "$d/pkg" "$d/doc.ir.json" || exit 1
bash "$root/docs/notes/c2-t1zh/listing.sh" "$d/pkg" "$d/doc.manifest.json" "$d/doc.ir.json"

#!/usr/bin/env bash
# Review M6-T4c, the step on review/M6-T6 after the m6 recipe repair (docs/reviews/M6-T4c.md, F1 and O1): kotlinc on Fold.kt, a node
# local that holds one allocation, then the class file's code, the product's IR and verdicts (achates extract --closure, achates
# check), and review/M6-T6's tools/Must6.java on the same three methods. Usage: fold.sh [<repo root>] (default: the current
# directory); prints what fold.out records. Not a gate set: no fixture marker, no run.sh.
set -eu
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
lib="$root/frontend/cli/build/install/achates/lib"
one() { ls "$lib"/$1-[0-9]*.jar | head -1; }
STDLIB="$(one kotlin-stdlib)"
KCP="$(one kotlin-compiler-embeddable):$STDLIB:$(one kotlin-script-runtime):$(one kotlin-reflect):$(one kotlinx-coroutines-core-jvm):$(one annotations):$(one kotlin-daemon-embeddable):$(one kotlin-build-tools-api)"
jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
mkdir -p "$tmp/k" "$tmp/cls"
java "${jvm[@]}" -cp "$KCP" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture \
  -cp "$STDLIB" -d "$tmp/k" "$here/Fold.kt"
echo "== kotlinc's code (javap -c)"
javap -c -p "$tmp/k/fold/FoldKt.class" | grep -v '^Compiled from'
echo "== instanceof in FoldKt: $(javap -c -p "$tmp/k/fold/FoldKt.class" | grep -c instanceof || true)"
ms=('fold.FoldKt#armLocal(I)I' 'fold.FoldKt#oneLocal(I)I' 'fold.FoldKt#oneLocalNarrow(I)I')
ACHATES_CACHE="$tmp/cache" "$root/bin/achates" extract --closure --compiler kotlinc --classpath "$tmp/k:$STDLIB" "${ms[@]/#/--entry=}" \
  --out "$tmp/k.ir.json" > "$tmp/extract.log" 2>&1
ACHATES_CACHE="$tmp/cache" "$root/bin/achates" check "$tmp/k.ir.json" --out "$tmp/k.manifest.json" > "$tmp/check.log" 2>&1
echo "== the product: locals' types, narrowings, verdicts"
python3 - "$tmp/k.ir.json" "$tmp/k.manifest.json" "${ms[@]}" <<'PY'
import json, sys
ir = {m["id"]: m for m in json.load(open(sys.argv[1]))["methods"]}
man = {e["id"]: e for e in json.load(open(sys.argv[2]))["methods"]}
for mid in sys.argv[3:]:
    m = ir[mid]
    refs = ", ".join(f'{l["name"]} {l["type"]}' for l in m["locals"] if l["type"].startswith("L"))
    narrows = json.dumps(m["body"]).count('"narrow"')
    e = man[mid]
    reasons = [r["code"] + (":" + r["detail"] if r.get("detail") else "") for r in e.get("reasons", [])]
    print(f"{mid}: locals {refs} | narrow members {narrows} | {e['status']} {reasons}")
PY
echo "== review/M6-T6's tools/Must6.java"
javac "${jvm[@]/#/-J}" --release 21 -nowarn -cp "$lib/*" -d "$tmp/cls" "$root/tests/fixtures/review/M6-T6/tools/Must6.java"
java "${jvm[@]}" -cp "$tmp/cls:$lib/*" review.Must6 kotlinc "$tmp/k" "$STDLIB" fold/FoldKt 'armLocal(I)I' 'oneLocal(I)I' 'oneLocalNarrow(I)I'

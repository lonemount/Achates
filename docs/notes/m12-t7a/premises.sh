#!/usr/bin/env bash
set -euo pipefail
task_root="$(cd "$(dirname "$0")/../../.." && pwd)"
cd "$task_root"
premise_out=build/m12-t7a-premises
mkdir -p "$premise_out/classes" "$premise_out/analysed/probe"
"$JAVA_HOME/bin/javac" -d "$premise_out/classes" docs/notes/m12-t7a/AbstractInputs.java
cp "$premise_out/classes/probe/Abstract.class" "$premise_out/classes/probe/AbstractInputs.class" "$premise_out/analysed/probe/"
"$JAVA_HOME/bin/java" -cp "$premise_out/classes" probe.OutsideDriver > "$premise_out/jvm.txt"
printf '0\n' > "$premise_out/expected.txt"
cmp "$premise_out/expected.txt" "$premise_out/jvm.txt"
bin/achates extract --compiler=javac --classpath="$premise_out/analysed" --entry='probe.AbstractInputs#f(Lprobe/Abstract;)I' --out="$premise_out/ir.json" > "$premise_out/extract.log" 2>&1
python3 - "$premise_out/ir.json" <<'PY'
import json, sys
with open(sys.argv[1]) as source:
    doc = json.load(source)
assert len(doc['methods']) == 1 and 'refused' not in doc['methods'][0]
assert doc['methods'][0]['id'] == 'probe.AbstractInputs#f(Lprobe/Abstract;)I'
assert any(c['name'] == 'probe.Abstract' and c['kind'] == 'abstract' for c in doc['classes'])
assert not any(c['name'] == 'probe.Outside' for c in doc['classes'])
print('premise: abstract input lifts without the concrete subclass; JVM returns 0')
PY
bin/achates check "$premise_out/ir.json" --out="$premise_out/manifest.json" > "$premise_out/check.log" 2>&1
python3 - "$premise_out/manifest.json" <<'PY'
import json, sys
with open(sys.argv[1]) as source:
    manifest = json.load(source)
entry = manifest['methods'][0]
assert entry['status'] == 'REJECTED'
assert any(r['code'] == 'UNSUPPORTED_TYPE' and r.get('detail') == 'Lprobe/Abstract;'
           for r in entry['reasons'])
print('premise: current ownership checker refuses UNSUPPORTED_TYPE (not an accepted-method counterexample)')
PY
bash scripts/lake.sh build AchatesProof.Tv.TotalPremiseTests > "$premise_out/build.log" 2>&1
echo 'premise: signature guard refuses the abstract exact-class carrier; domain_empty retains the rejected-domain regression'
echo 'premise: closed-tree-only candidate retains the abstract witness and refutes the constant-42 model'

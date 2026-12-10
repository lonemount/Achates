#!/usr/bin/env bash
# JVM-entry adequacy evidence for L33's class-wide reference early-store check.
set -euo pipefail
task_root="$(cd "$(dirname "$0")/../../.." && pwd)"
cd "$task_root"
probe_out=build/m12-t7a-constructor-check
mkdir -p "$probe_out/classes"
"$JAVA_HOME/bin/javac" -cp 'frontend/cli/build/install/achates/lib/*' -d "$probe_out" docs/notes/m12-t7a/ConstructorProbe.java
"$JAVA_HOME/bin/java" -cp "$probe_out:frontend/cli/build/install/achates/lib/*" ConstructorProbe docs/notes/m12-t7a/Inputs.kt "$probe_out/classes"
probe_stdlib=(frontend/cli/build/install/achates/lib/kotlin-stdlib-[0-9]*.jar)
[ "${#probe_stdlib[@]}" -eq 1 ]
bin/achates extract --compiler=kotlinc --classpath="$probe_out/classes:${probe_stdlib[0]}" --entry='probe.C#<init>()V' --out="$probe_out/ir.json"
python3 - "$probe_out/ir.json" <<'PY'
import json, sys
with open(sys.argv[1]) as source:
    methods = json.load(source)['methods']
assert len(methods) == 1
assert methods[0]['id'] == 'probe.C#<init>()V'
assert any(r['code'] == 'CTOR_EARLY_STORE' and r.get('detail') == 'probe.C#<init>(I)V'
           for r in methods[0].get('refused', [])), methods[0]
print('constructor entry: delegated reference store is refused for the target too')
PY

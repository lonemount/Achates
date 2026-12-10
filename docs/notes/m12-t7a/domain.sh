#!/usr/bin/env bash
set -euo pipefail
task_root="$(cd "$(dirname "$0")/../../.." && pwd)"
cd "$task_root"
domain_out=build/m12-t7a-domain
mkdir -p "$domain_out/classes"
git show 5b7e6b6b3c5ee25b25c637c614e2e64eb4299fe5:tests/fixtures/review/M12-T8/InterfaceInputs.java > "$domain_out/InterfaceInputs.java"
"$JAVA_HOME/bin/javac" -d "$domain_out/classes" "$domain_out/InterfaceInputs.java" docs/notes/m12-t7a/UnknownParentInputs.java
"$JAVA_HOME/bin/java" -cp "$domain_out/classes" review.InterfaceInputs > "$domain_out/interface.jvm"
"$JAVA_HOME/bin/java" -cp "$domain_out/classes" probe.UnknownParentInputs > "$domain_out/classes.jvm"
cat > "$domain_out/InterfaceRun.lean" <<'LEAN'
import AchatesProof.Tv.DomainTests
def main : IO Unit := Sem.Tv.DomainTests.result
LEAN
cat > "$domain_out/ClassRun.lean" <<'LEAN'
import AchatesProof.Tv.ClassDomainTests
def main : IO Unit := Sem.Tv.ClassDomainTests.results
LEAN
bash scripts/lake.sh build AchatesProof.Tv.DomainTests AchatesProof.Tv.ClassDomainTests > "$domain_out/build.log" 2>&1
bash scripts/lake.sh env lean --run "$task_root/$domain_out/InterfaceRun.lean" > "$domain_out/interface.lean"
bash scripts/lake.sh env lean --run "$task_root/$domain_out/ClassRun.lean" > "$domain_out/classes.lean"
cmp "$domain_out/interface.jvm" "$domain_out/interface.lean"
cmp "$domain_out/classes.jvm" "$domain_out/classes.lean"
echo 'domain: JVM and Sem.run agree (interface 0; ordinary null/prefix 0, 7)'

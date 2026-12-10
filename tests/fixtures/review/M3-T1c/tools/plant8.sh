#!/usr/bin/env bash
# M6-flake8 reviewer: a wrong model of an array dimension, planted in the lifter, for the power of the set after jvmFirst. Usage:
#   tests/fixtures/review/M3-T1c/tools/plant8.sh <repo root> <P0|P1|P2|P3> <scratch dir>
# copies frontend/lift's sources, applies one change to Translator.java, compiles them against the CLI's install into a lift jar,
# and makes <scratch dir>/root: the real install with that jar in place of lift-0.1.0.jar (bin/achates a stub that does not rebuild
# it), the kit and libs.versions.toml linked. Then: tests/fixtures/review/M3-T1c/run.sh <scratch dir>/root (red for P1 to P3).
#   P0  no change (the control: all ok)
#   P1  a check.newsize for the first count only (the later dimensions unchecked)
#   P2  the second and third counts of a three-count multianewarray swapped, in the checks and the allocation (rule 8's shape kept)
#   P3  the middle count's check dropped (three counts)
# Not run by run.sh or the gate. The scratch dir must be new (nothing is removed).
set -eu
root="$(cd "$1" && pwd)"; plant="$2"; P="$3"
lib="$root/frontend/cli/build/install/achates/lib"
[ ! -e "$P" ] || { echo "plant8: $P exists; give a new directory" >&2; exit 1; }
mkdir -p "$P/src" "$P/classes" "$P/root/bin" "$P/root/gradle" "$P/root/docs/notes" "$P/root/frontend/cli/build/install/achates/lib"
cp -r "$root/frontend/lift/src/main/java/." "$P/src/"
python3 - "$P/src/achates/lift/Translator.java" "$plant" <<'EOPLANT'
import sys
path, plant = sys.argv[1], sys.argv[2]
s = open(path).read()
check = "        for (Entry count : counts) {\n            out.add(new Ir.CheckNewSize(count.expr, line()));"
bounded = "        for (int k = 0; k < counts.length; k++) {\n            counts[k] = bounded(counts[k]);\n        }\n"
if plant == "P1":
    assert s.count(check) == 1
    s = s.replace(check, check.replace("out.add(", "if (values.isEmpty()) out.add("))
elif plant == "P2":
    assert s.count(bounded) == 1
    s = s.replace(bounded, bounded + "        if (counts.length == 3) { Entry s1 = counts[1]; counts[1] = counts[2]; counts[2] = s1; }\n")
elif plant == "P3":
    assert s.count(check) == 1
    s = s.replace(check, check.replace("out.add(", "if (!(counts.size() == 3 && values.size() == 1)) out.add("))
elif plant != "P0":
    sys.exit("plant8: no plant " + plant)
open(path, "w").write(s)
EOPLANT
v() { ls "$lib"/$1-*.jar | head -1; }
javac -nowarn -proc:none --release 21 -cp "$(v ir):$(v asm):$(v asm-tree):$(v asm-analysis):$(v asm-util):$(v jackson-core)" -d "$P/classes" $(find "$P/src" -name '*.java')
jar --create --file "$P/root/frontend/cli/build/install/achates/lib/lift-0.1.0.jar" -C "$P/classes" .
for j in "$lib"/*.jar; do [ "$(basename "$j")" = lift-0.1.0.jar ] || ln -s "$j" "$P/root/frontend/cli/build/install/achates/lib/"; done
printf '#!/bin/sh\nexit 0\n' > "$P/root/bin/achates"; chmod +x "$P/root/bin/achates"
ln -s "$root/gradle/libs.versions.toml" "$P/root/gradle/libs.versions.toml"
ln -s "$root/docs/notes/ir-spec-check-m3" "$P/root/docs/notes/ir-spec-check-m3"
echo "plant8: $plant in $P/root"

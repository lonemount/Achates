#!/bin/bash
# Plants one bug at a time in the scratch lifter (BlockLifter.java), builds the kit in $MUT (default /tmp/m3mut) and runs RunArr
# (random array programs against the JVM) and DeepArr (depth 62 to 66): the validator or the harness must notice each mutant.
# Needs the same classpath as run.sh (ASM jars, frontend/lift and frontend/ir classes). Usage: bash docs/notes/ir-spec-check-m3/mutants.sh
set -u
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/../../.." && pwd)"
MUT="${MUT:-/tmp/m3mut}"
ASM="$(ls "${GRADLE_CACHE:-/cache/gradle}"/caches/modules-2/files-2.1/org.ow2.asm/*/9.10.1/*/*.jar | grep -v sources | tr '\n' ':')"
CP="${ASM}$ROOT/frontend/lift/build/classes/java/main:$ROOT/frontend/ir/build/classes/java/main"
mutant() {
  rm -rf "$MUT" && mkdir -p "$MUT/src" "$MUT/out" && cp "$HERE"/src/achates/lift/*.java "$MUT/src/"
  python3 "$HERE/mutate.py" "$2" "$3" "$MUT" || return
  javac -d "$MUT/out" -cp "$CP" "$MUT"/src/*.java 2>&1 | grep -v '^Note' | head -3
  echo "== mutant: $1"
  java -Xss16m -cp "$MUT/out:$CP" achates.lift.RunArr 1 300 6 2>&1 | grep -E 'programs|^runs|seed' | head -4 | cut -c1-260
  java -Xss16m -cp "$MUT/out:$CP" achates.lift.DeepArr 62 66 2>&1 | grep -E 'ALL OK|not ok|INVALID|V-' | head -3 | cut -c1-260
}
mutant "i2b becomes i2s" 'case Opcodes.I2B -> unary(i, "conv", "i2b", "I", "I");' 'case Opcodes.I2B -> unary(i, "conv", "i2s", "I", "I");'
mutant "a byte parameter is copied by ofShort" 'Type.BYTE, "ofByte"' 'Type.BYTE, "ofShort"'
mutant "astore does not store the entries that read the local (L3)" '        } else {
            materializeReading(name);
        }
        out.add(assign(name, value.expr));
    }

    private void increment' '        }
        out.add(assign(name, value.expr));
    }

    private void increment'
mutant "arraylength writes no check.nonnull" 'out.add(o("k", "check.nonnull", "place", o("k", "local", "name", name), "line", line()));
                stack.add(new Entry(o("k", "alen"' 'stack.add(new Entry(o("k", "alen"'
mutant "the index of a heap read is not stored at depth 64 (L13)" 'Entry idx = bounded(pop(i, "I")); // L13: the heap read counts one level above its index' 'Entry idx = pop(i, "I");'
mutant "newarray: the count is not stored at depth 64 (L13)" 'Entry n = bounded(pop(i, "I")); // L13: the node holds the count' 'Entry n = pop(i, "I");'
mutant "a null entry is typed [J whenever it is stored" 'value = typed(value, type);' 'value = typed(value, "[J");'
mutant "an array store checks the index before the array" 'out.add(o("k", "check.nonnull", "place", o("k", "local", "name", name), "line", line()));
        out.add(o("k", "check.index", "array", o("k", "local", "name", name), "index", idx.expr, "line", line()));
        out.add(o("k", "store"' 'out.add(o("k", "check.index", "array", o("k", "local", "name", name), "index", idx.expr, "line", line()));
        out.add(o("k", "check.nonnull", "place", o("k", "local", "name", name), "line", line()));
        out.add(o("k", "store"'
mutant "multianewarray checks only the first count" 'for (Entry c : counts) {
                    out.add(o("k", "check.newsize", "length", c.expr, "line", line()));
                    lengths.add(c.expr);
                }' 'for (Entry c : counts) {
                    if (lengths.isEmpty()) out.add(o("k", "check.newsize", "length", c.expr, "line", line()));
                    lengths.add(c.expr);
                }'
mutant "ireturn of a byte method narrows with toShort" 'Type.BYTE, "toByte"' 'Type.BYTE, "toShort"'

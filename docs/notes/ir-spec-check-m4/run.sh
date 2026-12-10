#!/bin/bash
# M4-T1a's check of the examples of docs/ir-spec.md section 11 (docs/notes/ir-spec-check-m4.md). From the repository root:
#   bash docs/notes/ir-spec-check-m4/run.sh
set -euo pipefail
kit=docs/notes/ir-spec-check-m4
out=build/ir-spec-check-m4
mkdir -p "$out/drive"
for e in objects dispatch throw args refused; do
  mkdir -p "$out/ex/$e"
  javac --release 21 -g -d "$out/ex/$e" "$kit/ex/$e/p/A.java"
done
javac -d "$out/drive" "$kit/Drive.java"
echo "== the serializer of section 9 reproduces every example of the spec, byte for byte"
python3 "$kit/irlib.py"
echo "== the generator's documents, the scratch checker, and the text of the spec"
python3 "$kit/examples.py"
echo "== the IR of each example against the JVM"
for e in objects dispatch throw args; do
  java -cp "$out/drive:$out/ex/$e" Drive "$e" > "$out/$e.jvm.txt"
  python3 "$kit/drive.py" "$e" > "$out/$e.ir.txt"
  if diff -q "$out/$e.jvm.txt" "$out/$e.ir.txt" > /dev/null; then echo "$e: IR = JVM ($(wc -l < "$out/$e.jvm.txt") runs)"; else echo "$e: DIFFERENT"; diff "$out/$e.jvm.txt" "$out/$e.ir.txt" | head; exit 1; fi
done
echo "== the patches of section 10c apply"
python3 "$kit/patches.py" | head -3

#!/usr/bin/env python3
"""Round 4: the set's document plus g groups of eleven classes `rv.Cp<gg>…` that real documents have and tools/padc.py's padding
does not, each named by one trivial method `rv.Z#use<class>(L…;)I` (V-CLS-2). Modes: `struct` (default), per group a closed tree
with a nested node (S: SA, SM: SMX, SMY; SB with a value-class field), two value classes (V; W with a field of type V), a class
with a subclass (P, Q) and a holder with a tree-typed, an array and a self-typed field (H); `value`, eleven final classes of one
final int field (value classes, as a data class of vals is); `one`, eleven final classes of one int field of which only the first
class of the document has it final (one value candidate, `ClassFacts.valueCandidate`). padc.py's classes have no final field, so
its documents have no value candidate and the document-wide value checks take their short path.
Usage: padv.py <repo root> <Rv.ir.json> <out dir> <groups> [struct|value|one]; writes <out dir>/pkg."""
import json, pathlib, subprocess, sys

root, base, out, g = pathlib.Path(sys.argv[1]).resolve(), pathlib.Path(sys.argv[2]), pathlib.Path(sys.argv[3]), int(sys.argv[4])
mode = sys.argv[5] if len(sys.argv) > 5 else "struct"
doc = json.load(open(base))
def F(n, t, final=False, nullable=False): return {"name": n, "type": t, "final": final, "nullable": nullable, "unsigned": False}
def L(c): return "L" + c.replace(".", "/") + ";"
new = []
for i in range(g):
    p = f"rv.Cp{i:02d}"
    if mode == "one":
        for j in range(11):
            new.append({"name": f"{p}V{j:02d}", "kind": "final", "super": "java.lang.Object", "fields": [F("a", "I", i == 0 and j == 0)]})
        continue
    if mode == "value":
        for j in range(11):
            new.append({"name": f"{p}V{j:02d}", "kind": "final", "super": "java.lang.Object", "fields": [F("a", "I", True)]})
        continue
    new += [
        {"name": p + "S", "kind": "abstract", "super": "java.lang.Object", "fields": [], "sealed": True, "permitted": [p + "SA", p + "SM", p + "SB"]},
        {"name": p + "SA", "kind": "final", "super": p + "S", "fields": [F("v", "I", True)]},
        {"name": p + "SB", "kind": "final", "super": p + "S", "fields": [F("w", L(p + "V"), True)]},
        {"name": p + "SM", "kind": "abstract", "super": p + "S", "fields": [], "sealed": True, "permitted": [p + "SMX", p + "SMY"]},
        {"name": p + "SMX", "kind": "final", "super": p + "SM", "fields": [F("x", "J")]},
        {"name": p + "SMY", "kind": "final", "super": p + "SM", "fields": []},
        {"name": p + "V", "kind": "final", "super": "java.lang.Object", "fields": [F("a", "I", True), F("b", "J", True)]},
        {"name": p + "W", "kind": "final", "super": "java.lang.Object", "fields": [F("v", L(p + "V"), True), F("n", "I", True)]},
        {"name": p + "P", "kind": "class", "super": "java.lang.Object", "fields": [F("f", "I")]},
        {"name": p + "Q", "kind": "final", "super": p + "P", "fields": [F("h", L(p + "H"), False, True)]},
        {"name": p + "H", "kind": "final", "super": "java.lang.Object",
         "fields": [F("s", L(p + "S"), False, True), F("arr", "[I"), F("next", L(p + "H"), False, True)]},
    ]
for c in new:
    doc["classes"].append(c)
    s = c["name"][3:]
    doc["methods"].append({"id": f"rv.Z#use{s}({L(c['name'])})I", "compiler": "kotlinc",
                           "params": [{"name": "p", "type": L(c["name"]), "nullable": False, "unsigned": False}],
                           "ret": {"type": "I", "nullable": False, "unsigned": False}, "locals": [],
                           "body": [{"k": "return", "value": {"k": "const", "type": "I", "value": "7"}}]})
doc["classes"].sort(key=lambda c: c["name"].encode())
doc["methods"].sort(key=lambda m: m["id"].encode())
out.mkdir(parents=True, exist_ok=True)
(out / "Rv.ir.json").write_text(json.dumps(doc, indent=1) + "\n")
r = subprocess.run([str(root / "bin/achates"), "check", "--out", "Rv.manifest.json", "Rv.ir.json"], cwd=out, capture_output=True, text=True)
(out / "check.log").write_text(r.stdout + r.stderr)
if r.returncode != 0:
    print(f"FAIL padv: achates check: {(r.stdout + r.stderr).strip().splitlines()[-1][:300]}"); sys.exit(1)
r = subprocess.run([str(root / "bin/achates"), "lean", "--manifest=Rv.manifest.json", "--out=pkg", "Rv.ir.json"], cwd=out, capture_output=True, text=True)
(out / "lean.log").write_text(r.stdout + r.stderr)
if r.returncode != 0:
    print(f"FAIL padv: achates lean: {(r.stdout + r.stderr).strip().splitlines()[-1][:300]}"); sys.exit(1)
print(f"ok padv {mode}: {len(doc['methods'])} methods, {len(doc['classes'])} classes")

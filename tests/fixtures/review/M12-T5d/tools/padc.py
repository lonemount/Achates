#!/usr/bin/env python3
"""Round 3, F5: the set's document plus n classes `rv.Cpad<i>` (kind class, super java.lang.Object, one int field), which sort
before every class a used method names (`rv.Cpad…` < `rv.CtlA`), each named by one trivial method `rv.Z#use<i>(Lrv/Cpad<i>;)I`
(a class record must be reached from a method, V-CLS-2; the method returns a constant, has an empty row in the call and read
indexes and sorts after every used record). No used method names a padded class: a theorem of a method that allocates, reads or
dispatches on rv.CtlBase must not cost more for them. Usage: padc.py <repo root> <Rv.ir.json> <out dir> <n>; writes <out dir>/pkg."""
import json, pathlib, subprocess, sys

root, base, out, n = pathlib.Path(sys.argv[1]).resolve(), pathlib.Path(sys.argv[2]), pathlib.Path(sys.argv[3]), int(sys.argv[4])
doc = json.load(open(base))
for i in range(n):
    doc["classes"].append({"name": f"rv.Cpad{i:03d}", "kind": "class", "super": "java.lang.Object",
                           "fields": [{"name": "f", "type": "I", "final": False, "nullable": False, "unsigned": False}]})
    doc["methods"].append({"id": f"rv.Z#use{i:03d}(Lrv/Cpad{i:03d};)I", "compiler": "kotlinc",
                           "params": [{"name": "p", "type": f"Lrv/Cpad{i:03d};", "nullable": False, "unsigned": False}],
                           "ret": {"type": "I", "nullable": False, "unsigned": False}, "locals": [],
                           "body": [{"k": "return", "value": {"k": "const", "type": "I", "value": str(i)}}]})
doc["classes"].sort(key=lambda c: c["name"])
doc["methods"].sort(key=lambda m: m["id"])
out.mkdir(parents=True, exist_ok=True)
(out / "Rv.ir.json").write_text(json.dumps(doc, indent=1) + "\n")
r = subprocess.run([str(root / "bin/achates"), "check", "--out", "Rv.manifest.json", "Rv.ir.json"], cwd=out, capture_output=True, text=True)
(out / "check.log").write_text(r.stdout + r.stderr)
if r.returncode != 0:
    print(f"FAIL padc: achates check: {(r.stdout + r.stderr).strip().splitlines()[-1][:200]}"); sys.exit(1)
r = subprocess.run([str(root / "bin/achates"), "lean", "--manifest=Rv.manifest.json", "--out=pkg", "Rv.ir.json"], cwd=out, capture_output=True, text=True)
(out / "lean.log").write_text(r.stdout + r.stderr)
if r.returncode != 0:
    print(f"FAIL padc: achates lean: {(r.stdout + r.stderr).strip().splitlines()[-1][:200]}"); sys.exit(1)
print(f"ok padc: {len(doc['methods'])} methods, {len(doc['classes'])} classes")

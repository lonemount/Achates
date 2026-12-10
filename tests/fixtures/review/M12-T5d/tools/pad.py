#!/usr/bin/env python3
"""Round 2, F3: the set's document plus n padding methods `<prefix><i>(I)I` returning x + i (scalar, no call), checked and
emitted (`achates check`, `achates lean`). The prefix decides where the padding sorts in Ir.doc.methods: `rv.Ctl#pad` sorts
before every used record of rv.Ctl and rv.CtlBase (a theorem of a late record, or a caller of a late callee, must not cost more);
`rv.Z#pad` sorts after them (the control). Usage: pad.py <repo root> <Rv.ir.json> <out dir> <n> <prefix>; writes <out dir>/pkg."""
import json, pathlib, subprocess, sys

root, base, out, n, prefix = pathlib.Path(sys.argv[1]).resolve(), pathlib.Path(sys.argv[2]), pathlib.Path(sys.argv[3]), int(sys.argv[4]), sys.argv[5]
doc = json.load(open(base))
for i in range(n):
    doc["methods"].append({"id": f"{prefix}{i:03d}(I)I", "compiler": "kotlinc",
                           "params": [{"name": "x", "type": "I", "nullable": False, "unsigned": False}],
                           "ret": {"type": "I", "nullable": False, "unsigned": False}, "locals": [],
                           "body": [{"k": "return", "value": {"k": "binop", "op": "iadd", "left": {"k": "load", "place": {"k": "local", "name": "x"}},
                                                               "right": {"k": "const", "type": "I", "value": str(i)}}}]})
doc["methods"].sort(key=lambda m: m["id"])
out.mkdir(parents=True, exist_ok=True)
(out / "Rv.ir.json").write_text(json.dumps(doc, indent=1) + "\n")
r = subprocess.run([str(root / "bin/achates"), "check", "--out", "Rv.manifest.json", "Rv.ir.json"], cwd=out, capture_output=True, text=True)
(out / "check.log").write_text(r.stdout + r.stderr)
if r.returncode != 0:
    print(f"FAIL pad: achates check: {(r.stdout + r.stderr).strip().splitlines()[-1][:200]}"); sys.exit(1)
r = subprocess.run([str(root / "bin/achates"), "lean", "--manifest=Rv.manifest.json", "--out=pkg", "Rv.ir.json"], cwd=out, capture_output=True, text=True)
(out / "lean.log").write_text(r.stdout + r.stderr)
if r.returncode != 0:
    print(f"FAIL pad: achates lean: {(r.stdout + r.stderr).strip().splitlines()[-1][:200]}"); sys.exit(1)
print(f"ok pad: {len(doc['methods'])} methods, padding `{prefix}`")

#!/usr/bin/env python3
"""Round 3, F4: pad.py with padding that real code has. The set's document plus n methods `<prefix><i>(I)I` that each call
rv.Ctl#rdK(I)I and read the static rv.CtlK.K (mode `both`), only call (`call`: the read replaced by a constant) or only read
(`read`: the call replaced by a load), so each has a non-empty row in the document's call index, its read index or both
(`Sem.Tv.callIndex`, `readIndex`: pad.py's methods have empty rows in both, which round 2's repair drops once for the document).
The padded methods are called by nothing and are in no used method's activation: a theorem of another method must not cost more
for them. Usage: padr.py <repo root> <Rv.ir.json> <out dir> <n> <prefix> [both|call|read]; writes <out dir>/pkg."""
import json, pathlib, subprocess, sys

root, base, out, n, prefix = pathlib.Path(sys.argv[1]).resolve(), pathlib.Path(sys.argv[2]), pathlib.Path(sys.argv[3]), int(sys.argv[4]), sys.argv[5]
mode = sys.argv[6] if len(sys.argv) > 6 else "both"


def ld(v): return {"k": "load", "place": {"k": "local", "name": v}}


doc = json.load(open(base))
for i in range(n):
    read = {"k": "load", "place": {"k": "static", "class": "rv.CtlK", "name": "K", "type": "I"}} if mode != "call" else {"k": "const", "type": "I", "value": "5"}
    called = {"k": "call", "target": "rv.Ctl#rdK(I)I", "args": [ld("x")]} if mode != "read" else ld("x")
    doc["methods"].append({"id": f"{prefix}{i:03d}(I)I", "compiler": "kotlinc",
                           "params": [{"name": "x", "type": "I", "nullable": False, "unsigned": False}],
                           "ret": {"type": "I", "nullable": False, "unsigned": False},
                           "locals": [{"name": "t", "type": "I"}, {"name": "r", "type": "I"}],
                           "body": [{"k": "assign", "local": "t", "value": read}, {"k": "assign", "local": "r", "value": called},
                                    {"k": "return", "value": {"k": "binop", "op": "iadd", "left": {"k": "binop", "op": "iadd", "left": ld("t"), "right": ld("r")},
                                                              "right": {"k": "const", "type": "I", "value": str(i)}}}]})
doc["methods"].sort(key=lambda m: m["id"])
out.mkdir(parents=True, exist_ok=True)
(out / "Rv.ir.json").write_text(json.dumps(doc, indent=1) + "\n")
r = subprocess.run([str(root / "bin/achates"), "check", "--out", "Rv.manifest.json", "Rv.ir.json"], cwd=out, capture_output=True, text=True)
(out / "check.log").write_text(r.stdout + r.stderr)
if r.returncode != 0:
    print(f"FAIL padr: achates check: {(r.stdout + r.stderr).strip().splitlines()[-1][:200]}"); sys.exit(1)
r = subprocess.run([str(root / "bin/achates"), "lean", "--manifest=Rv.manifest.json", "--out=pkg", "Rv.ir.json"], cwd=out, capture_output=True, text=True)
(out / "lean.log").write_text(r.stdout + r.stderr)
if r.returncode != 0:
    print(f"FAIL padr: achates lean: {(r.stdout + r.stderr).strip().splitlines()[-1][:200]}"); sys.exit(1)
print(f"ok padr: {len(doc['methods'])} methods, padding `{prefix}` ({mode})")

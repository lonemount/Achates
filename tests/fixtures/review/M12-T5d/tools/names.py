#!/usr/bin/env python3
"""Round 4: the set's document plus four final classes of two int fields whose names are a prefix of one another or not ASCII
(rv.Pre, rv.Pre$X, rv.PreX, rv.Preé), each read by `rv.Ctl#rdP<i>(L…;)I` (its field b). The first three are covered; the
checker refuses the fourth's type (UNSUPPORTED_TYPE) and its record stays in the document's class list, so the named id column
(ClassFacts) holds a name outside ASCII. Writes <out dir>/pkg and <out dir>/planted, a copy whose models of rdP1 and rdP2 read
field a. Usage: names.py <repo root> <Rv.ir.json> <out dir>."""
import json, pathlib, shutil, subprocess, sys
root, base, out = pathlib.Path(sys.argv[1]).resolve(), pathlib.Path(sys.argv[2]), pathlib.Path(sys.argv[3])
doc = json.load(open(base))
def F(n): return {"name": n, "type": "I", "final": False, "nullable": False, "unsigned": False}
def L(c): return "L" + c.replace(".", "/") + ";"
for i, c in enumerate(["rv.Pre", "rv.Pre$X", "rv.PreX", "rv.Preé"]):
    doc["classes"].append({"name": c, "kind": "final", "super": "java.lang.Object", "fields": [F("a"), F("b")]})
    doc["methods"].append({"id": f"rv.Ctl#rdP{i}({L(c)})I", "compiler": "kotlinc",
        "params": [{"name": "h", "type": L(c), "nullable": False, "unsigned": False}],
        "ret": {"type": "I", "nullable": False, "unsigned": False}, "locals": [{"name": "t", "type": "I"}],
        "body": [{"k": "check.nonnull", "place": {"k": "local", "name": "h"}},
                 {"k": "assign", "local": "t", "value": {"k": "load", "place": {"k": "field", "base": {"k": "local", "name": "h"}, "class": c, "name": "b"}}},
                 {"k": "return", "value": {"k": "load", "place": {"k": "local", "name": "t"}}}]})
doc["classes"].sort(key=lambda c: c["name"].encode())
doc["methods"].sort(key=lambda m: m["id"].encode())
out.mkdir(parents=True, exist_ok=True)
(out / "Rv.ir.json").write_text(json.dumps(doc, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
for cmd, log in (([str(root / "bin/achates"), "check", "--out", "Rv.manifest.json", "Rv.ir.json"], "check.log"),
                 ([str(root / "bin/achates"), "lean", "--manifest=Rv.manifest.json", "--out=pkg", "Rv.ir.json"], "lean.log")):
    r = subprocess.run(cmd, cwd=out, capture_output=True, text=True)
    (out / log).write_text(r.stdout + r.stderr)
    if r.returncode != 0:
        print(f"FAIL names: {cmd[1]}: {(r.stdout + r.stderr).strip().splitlines()[-1][:300]}"); sys.exit(1)
man = {m["id"]: m for m in json.load(open(out / "Rv.manifest.json"))["methods"]}
if [man[f"rv.Ctl#rdP{i}({L(c)})I"]["status"] for i, c in enumerate(["rv.Pre", "rv.Pre$X", "rv.PreX"])] != ["ACCEPTED"] * 3:
    print("FAIL names: the three ASCII-named readers are not all accepted"); sys.exit(1)
if [r["code"] for r in man["rv.Ctl#rdP3(Lrv/Pre\u00e9;)I"].get("reasons", [])] != ["UNSUPPORTED_TYPE"]:
    print("FAIL names: the reader of the class named outside ASCII is not refused UNSUPPORTED_TYPE"); sys.exit(1)
if (out / "planted").exists(): shutil.rmtree(out / "planted")
shutil.copytree(out / "pkg", out / "planted")
funs = (out / "planted" / "Funs.lean").read_text()
for k in ("rdP1", "rdP2"):
    i = funs.index(f"def rv.Ctl.{k} "); j = funs.index("c.\u00ab#b\u00bb", i)
    if j - i > 400: print(f"FAIL names: {k}'s model does not read field b"); sys.exit(1)
    funs = funs[:j] + "c.\u00ab#a\u00bb" + funs[j + 6:]
(out / "planted" / "Funs.lean").write_text(funs)
print(f"ok names: {len(doc['methods'])} methods, {len(doc['classes'])} classes; planted rdP1 and rdP2")

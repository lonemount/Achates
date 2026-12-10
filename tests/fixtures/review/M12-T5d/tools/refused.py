#!/usr/bin/env python3
"""What must yield no theorem (the entry's refusals, read on the set's document): (a) the last marker declaration omitted (a
`$default` helper whose last parameter is `Ljava/lang/Object;` without `kind: "marker"`) is V-TYP-1's refusal of the document;
(b) a final class below the root S that S's list does not name is no variant (2.6.1): a method taking it is the checker's
UNSUPPORTED_TYPE, and the class in the list without S as its `super` is V-SEAL-3's refusal; (c) a call of a JDK method outside
7.2's rows (`Math.floorMod`) is V-CALL-2's refusal; (d) a `nullable` or `unsigned` flag in a document that is not entirely kotlinc
is V-FLAG-1's refusal. Each probe is the generated document changed by one patch; `achates check` must refuse it (exit 1, the rule
named) or reject the method (then `achates lean` writes it no record and no theorem). Usage: refused.py <repo root> <scratch dir>
(the scratch holds Rv.ir.json)."""
import json, pathlib, subprocess, sys

root, scratch = pathlib.Path(sys.argv[1]).resolve(), pathlib.Path(sys.argv[2]).resolve()
doc = json.loads((scratch / "Rv.ir.json").read_text())
bad = 0


def run(name, d, invalid=None, rejected=None):
    """invalid: the validator's rule the refusal names; rejected: (method id, reason code) the checker gives, with no theorem."""
    global bad
    work = scratch / "refused" / name
    work.mkdir(parents=True, exist_ok=True)
    (work / "Rv.ir.json").write_text(json.dumps(d, indent=1) + "\n")
    r = subprocess.run([str(root / "bin/achates"), "check", "--out", "Rv.manifest.json", "Rv.ir.json"], cwd=work, capture_output=True, text=True)
    if invalid:
        if r.returncode != 1 or invalid not in r.stdout + r.stderr:
            print(f"FAIL {name}: expected the validator's {invalid}, got exit {r.returncode}: {(r.stdout + r.stderr).strip()[-300:]}"); bad += 1
        else:
            print(f"ok {name}: refused by {invalid}")
        return
    if r.returncode != 0:
        print(f"FAIL {name}: achates check exit {r.returncode}: {(r.stdout + r.stderr).strip()[-300:]}"); bad += 1; return
    mid, code = rejected
    entry = next(e for e in json.loads((work / "Rv.manifest.json").read_text())["methods"] if e["id"] == mid)
    if entry["status"] != "REJECTED" or code not in {x["code"] for x in entry["reasons"]}:
        print(f"FAIL {name}: {mid} is {entry['status']} {[x['code'] for x in entry.get('reasons', [])]}, expected REJECTED {code}"); bad += 1; return
    r = subprocess.run([str(root / "bin/achates"), "lean", "--manifest=Rv.manifest.json", "--out=pkg", "Rv.ir.json"], cwd=work, capture_output=True, text=True)
    if r.returncode != 0:
        print(f"FAIL {name}: achates lean exit {r.returncode}: {(r.stdout + r.stderr).strip()[-300:]}"); bad += 1; return
    tv = (work / "pkg/Tv.lean").read_text()
    if json.dumps(mid) in tv:
        print(f"FAIL {name}: the rejected {mid} has a record or theorem in Tv.lean"); bad += 1; return
    print(f"ok {name}: {mid} REJECTED {code}, no record and no theorem")


methods = {m["id"]: m for m in doc["methods"]}
# (a) the marker declaration omitted
d = json.loads(json.dumps(doc))
for m in d["methods"]:
    if m["id"] == "rv.Ctl#len$default([ILjava/lang/Object;)I": del m["params"][-1]["kind"]
run("a-marker-omitted", d, invalid="V-TYP-1")
# (b) a class below the root outside its list: used as a type, the checker's refusal; put in the list without S as super, V-SEAL-3
d = json.loads(json.dumps(doc))
d["classes"].append({"name": "rv.CtlX", "kind": "final", "super": "rv.CtlS", "fields": []})
d["classes"].sort(key=lambda r: r["name"])
d["methods"].append({"id": "rv.Ctl#useX(Lrv/CtlX;)I", "compiler": "kotlinc", "params": [{"name": "x", "type": "Lrv/CtlX;", "nullable": False, "unsigned": False}],
                     "ret": {"type": "I", "nullable": False, "unsigned": False}, "locals": [], "body": [{"k": "return", "value": {"k": "const", "type": "I", "value": "1"}}]})
d["methods"].sort(key=lambda m: m["id"])
run("b-variant-outside-the-list", d, rejected=("rv.Ctl#useX(Lrv/CtlX;)I", "UNSUPPORTED_TYPE"))
d2 = json.loads(json.dumps(d))
for r in d2["classes"]:
    if r["name"] == "rv.CtlS": r["permitted"].append("rv.CtlX")
    if r["name"] == "rv.CtlX": r["super"] = "java.lang.Object"
run("b2-listed-variant-not-below", d2, invalid="V-SEAL-3")
# (c) an external call outside 7.2's rows
d = json.loads(json.dumps(doc))
m = json.loads(json.dumps(methods["rv.Ctl#absI(I)I"]))
m["id"] = "rv.Ctl#floorMod(I)I"
m["body"][0]["value"]["target"] = "java.lang.Math#floorMod(II)I"
m["body"][0]["value"]["args"].append({"k": "const", "type": "I", "value": "3"})
d["methods"].append(m); d["methods"].sort(key=lambda m: m["id"])
run("c-external-row", d, invalid="V-CALL-2")
# (d) a flag outside an entirely kotlinc document
d = json.loads(json.dumps(doc))
methods2 = {m["id"]: m for m in d["methods"]}
methods2["rv.Ctl#absI(I)I"]["compiler"] = "javac"
run("d-flag-outside-kotlinc", d, invalid="V-FLAG-1")
sys.exit(1 if bad else 0)

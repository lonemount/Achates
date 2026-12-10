#!/usr/bin/env python3
"""Find every statement of class D's shape in a covering run's packages and the whole stock units (C2-T1zu).

Usage: python3 -I scan.py RUN_DIR STOCK_LEAN_DIR WHOLE_UNITS OUT.tsv

Reads RUN_DIR/packages/<compiler>/<doc>/.achates-ir.json (the covering documents) and
STOCK_LEAN_DIR/<compiler>/c0000 .. c<WHOLE_UNITS-1>/.achates-ir.json (the units the row builds whole). For every
if, assign and return statement of every method, runs dshape.d_check (docs/runs/c2-t1zu.md, class D) and writes the
statements whose check holds: the package, the method, the path, the kind and the check. Prints the count of such
statements, methods and packages per compiler and kind of package. Reads only.

       python3 -I scan.py --files IR.json [IR.json...]
prints, for each file, every if, assign and return statement with the check's verdict (yes or no) and its details:
the check run on the shrunk cases and controls (docs/runs/c2-t1zu/run-cases.sh writes their ir.json).
"""
import collections, json, os, sys

sys.dont_write_bytecode = True  # no __pycache__ beside the record
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))  # -I leaves the script's directory out
from dshape import d_check  # noqa: E402

def statements(lst, path):
    for i, s in enumerate(lst):
        p = f"{path}/{i}"
        yield p, s
        k = s.get("k")
        for key in ("then", "else", "default", "body"):
            if isinstance(s.get(key), list):
                yield from statements(s[key], f"{p}/{key}")
        if k == "switch":
            for j, case in enumerate(s["cases"]):
                yield from statements(case["body"], f"{p}/cases/{j}/body")


KIND = {"if": "if", "assign": "assign", "return": "return"}
if sys.argv[1] == "--files":
    for f in sys.argv[2:]:
        for m in json.load(open(f))["methods"]:
            for path, s in statements(m.get("body", []), "/body"):
                if KIND.get(s.get("k")):
                    ok, checks = d_check(m, path, s["k"])
                    print(f"{f}\t{m['id']}\t{path}\t{s['k']}\t{'yes' if ok else 'no'}\t{checks}")
    sys.exit(0)
run, stock, whole, out = sys.argv[1], sys.argv[2], int(sys.argv[3]), sys.argv[4]
pkgs = []
for comp in ("ecj", "javac", "kotlinc"):
    base = os.path.join(run, "packages", comp)
    for doc in sorted(os.listdir(base)) if os.path.isdir(base) else []:
        pkgs.append((comp, "cover", doc, os.path.join(base, doc)))
    for n in range(whole):
        pkgs.append((comp, "whole", f"c{n:04d}", os.path.join(stock, comp, f"c{n:04d}")))

hits, scanned = [], collections.Counter()
for comp, kind, doc, d in pkgs:
    f = os.path.join(d, ".achates-ir.json")
    if not os.path.exists(f):
        continue
    scanned[(comp, kind)] += 1
    for m in json.load(open(f))["methods"]:
        if "body" not in m:
            continue
        for path, s in statements(m["body"], "/body"):
            k = KIND.get(s.get("k"))
            if k:
                ok, checks = d_check(m, path, k)
                if ok:
                    hits.append((comp, kind, doc, m["id"], path, k, checks))

with open(out, "w") as f:
    f.write("compiler\tpackage kind\tpackage\tmethod\tpath\tkind\tchecks\n")
    for h in hits:
        f.write("\t".join(h) + "\n")
print("compiler\tpackage kind\tpackages scanned\tstatements\tmethods\tpackages with one")
for comp in ("ecj", "javac", "kotlinc"):
    for kind in ("whole", "cover"):
        hs = [h for h in hits if h[0] == comp and h[1] == kind]
        print(f"{comp}\t{kind}\t{scanned[(comp, kind)]}\t{len(hs)}\t{len({(h[2], h[3]) for h in hs})}\t"
              f"{len({h[2] for h in hs})}")
for h in hits:
    print("\t".join(h[:6]))

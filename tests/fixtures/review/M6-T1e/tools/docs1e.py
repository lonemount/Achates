"""Reviewer tool of review/M6-T1e (no fixture): the documents that run.sh judges, cut from the documents `achates extract` wrote.

  python3 docs1e.py one <ir.json> <out dir> <prefix>            one document per method (the classes kept): a method that the checker
                                                                 cannot judge refuses its whole document, so each F1 probe stands alone
  python3 docs1e.py flags <ir.json> <flags.txt> <out.json>       the flags of tools/flags.txt set to true, as KN1 to KN3 have the lifter
                                                                 write them for a Kotlin `T?` slot (docs/ir-spec.md 6a; V-FLAG-1 admits
                                                                 them: every method is kotlinc's); every other byte as extracted
"""
import json
import sys


def write(doc, path):
    with open(path, "w") as f:
        json.dump(doc, f, indent=2)
        f.write("\n")


def one(src, out, prefix):
    doc = json.load(open(src))
    for m in doc["methods"]:
        d = dict(doc)
        d["methods"] = [m]
        name = m["id"].split("#")[1].split("(")[0]
        write(d, f"{out}/{prefix}.{name}.ir.json")


def flags(src, spec, out):
    doc = json.load(open(src))
    for line in open(spec):
        f = line.split()
        if not f or f[0].startswith("#"):
            continue
        if f[0] == "param":
            m = [m for m in doc["methods"] if m["id"] == f[1]]
            p = [p for p in m[0]["params"] if p["name"] == f[2]] if m else []
            if not p:
                sys.exit(f"docs1e.py: no parameter {f[2]} of {f[1]}")
            p[0]["nullable"] = True
        elif f[0] == "ret":
            m = [m for m in doc["methods"] if m["id"] == f[1]]
            if not m:
                sys.exit(f"docs1e.py: no method {f[1]}")
            m[0]["ret"]["nullable"] = True
        elif f[0] == "field":
            k = [k for k in doc.get("classes", []) if k["name"] == f[1]]
            x = [x for x in k[0]["fields"] if x["name"] == f[2]] if k else []
            if not x:
                sys.exit(f"docs1e.py: no field {f[1]}.{f[2]}")
            x[0]["nullable"] = True
        else:
            sys.exit(f"docs1e.py: a line of {spec} that is no flag: {line.strip()}")
    write(doc, out)


if __name__ == "__main__":
    if sys.argv[1] == "one":
        one(*sys.argv[2:5])
    elif sys.argv[1] == "flags":
        flags(*sys.argv[2:5])
    else:
        sys.exit("usage: docs1e.py one|flags ...")

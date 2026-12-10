"""Reviewer tool of review/M6-T1d (no fixture): sets the flags of tools/flags.txt to true in an extracted kotlinc document, as KN1 to KN3
have the lifter write them for a `T?` slot (nullable) and a UByte/UShort/UInt/ULong slot (unsigned) (docs/ir-spec.md 6a; V-FLAG-1
admits them: every method is kotlinc's); every other byte as extracted.

  python3 flags1d.py <ir.json> <flags.txt> <out.json>

flags.txt lines: `param <id> <name> nullable|unsigned`, `ret <id> nullable|unsigned`, `field <class> <name> nullable|unsigned`.
"""
import json
import sys


def main(src, spec, out):
    doc = json.load(open(src))
    for line in open(spec):
        f = line.split()
        if not f or f[0].startswith("#"):
            continue
        flag = f[-1]
        if flag not in ("nullable", "unsigned"):
            sys.exit(f"flags1d.py: a line of {spec} that is no flag: {line.strip()}")
        if f[0] == "param":
            m = [m for m in doc["methods"] if m["id"] == f[1]]
            p = [p for p in m[0]["params"] if p["name"] == f[2]] if m else []
            if not p:
                sys.exit(f"flags1d.py: no parameter {f[2]} of {f[1]}")
            p[0][flag] = True
        elif f[0] == "ret":
            m = [m for m in doc["methods"] if m["id"] == f[1]]
            if not m:
                sys.exit(f"flags1d.py: no method {f[1]}")
            m[0]["ret"][flag] = True
        elif f[0] == "field":
            k = [k for k in doc.get("classes", []) if k["name"] == f[1]]
            x = [x for x in k[0]["fields"] if x["name"] == f[2]] if k else []
            if not x:
                sys.exit(f"flags1d.py: no field {f[1]}.{f[2]}")
            x[0][flag] = True
        else:
            sys.exit(f"flags1d.py: a line of {spec} that is no flag: {line.strip()}")
    with open(out, "w") as g:
        json.dump(doc, g, indent=2)
        g.write("\n")


if __name__ == "__main__":
    main(*sys.argv[1:4])

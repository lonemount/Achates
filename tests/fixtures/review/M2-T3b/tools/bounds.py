#!/usr/bin/env python3
"""Rewrites the header of a review fixture: a `// bound: * in lo..hi` line (the reviewer's shorthand) becomes one
`// method:` part per static method with a `bound` entry for each int or long parameter (docs/fixture-format.md 9.2)."""
import re, sys
for path in sys.argv[1:]:
    text = open(path).read()
    m = re.search(r"^// bound: \* in (-?\d+)\.\.(-?\d+)\n", text, re.M)
    if not m:
        continue
    lo, hi = m.group(1), m.group(2)
    parts = []
    for mm in re.finditer(r"^\s+static (int|long|boolean) (\w+)\(([^)]*)\)", text, re.M):
        ret = {"int": "I", "long": "J", "boolean": "Z"}[mm.group(1)]
        params = [p.strip().split() for p in mm.group(3).split(",") if p.strip()]
        desc = "".join({"int": "I", "long": "J", "boolean": "Z"}[t] for t, _ in params)
        part = "// method: %s(%s)%s\n" % (mm.group(2), desc, ret)
        bounded = ["%s in %s..%s" % (n, lo, hi) for t, n in params if t != "boolean"]
        if bounded:
            part += "// bound: " + ", ".join(bounded) + "\n"
        parts.append(part)
    text = text[:m.start()] + "".join(parts) + text[m.end():]
    open(path, "w").write(text)
    print(path, len(parts), "method parts")

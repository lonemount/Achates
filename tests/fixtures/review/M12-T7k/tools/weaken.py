#!/usr/bin/env python3
"""Make a dishonest manifest for the M12-T7k review (judges nothing).

  weaken.py weaken  <in manifest> <out> <id-substr> [<word>]
      Drop nonnull(p0)/unshared(p0) from the one ACCEPTED row whose id contains
      the substring: a manifest that understates a buried method's preconditions.
      With <word>, drop that one word instead (the row must carry it).

  weaken.py phantom <in manifest> <out> <id-substr>
      Add an ACCEPTED row for a method absent from the document (the row of the
      matched id, renamed with a `phantom_` member): the audit must refuse it.
"""
import copy
import json
import sys

mode, src, dst, sub = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4]
word = sys.argv[5] if len(sys.argv) > 5 else None
m = json.load(open(src))

if mode == "weaken":
    hit = 0
    for meth in m["methods"]:
        if sub in meth["id"]:
            kept = [w for w in meth["assumes"]
                    if not (w == word if word else w.startswith("nonnull(") or w.startswith("unshared("))]
            if len(kept) == len(meth["assumes"]):
                sys.exit(f"weaken found no word to drop in {meth['id']!r}")
            meth["assumes"] = kept
            hit += 1
    if hit != 1:
        sys.exit(f"weaken matched {hit} rows for {sub!r}, expected 1")
elif mode == "phantom":
    row = next(x for x in m["methods"] if sub in x["id"])
    ph = copy.deepcopy(row)
    ph["id"] = row["id"].replace("#", "#phantom_", 1)
    m["methods"].append(ph)
    m["methods"].sort(key=lambda x: x["id"])
else:
    sys.exit(f"unknown mode {mode!r}")

json.dump(m, open(dst, "w"), indent=1)

#!/usr/bin/env python3
# project.py <manifest> [<prefix>]: one line a method (those whose id starts with <prefix>): the id, the status, and
# each reason as CODE[detail], in the manifest's order. `project.py --entries <manifest> <id>...` prints the named
# entries whole, one JSON object a line, for a comparison of two manifests' entries.
import json, sys
if sys.argv[1] == "--entries":
    m = {e["id"]: e for e in json.load(open(sys.argv[2], encoding="utf-8"))["methods"]}
    for i in sys.argv[3:]:
        print(json.dumps(m[i], sort_keys=True, ensure_ascii=False))
    sys.exit(0)
prefix = sys.argv[2] if len(sys.argv) > 2 else ""
for e in json.load(open(sys.argv[1], encoding="utf-8"))["methods"]:
    if e["id"].startswith(prefix):
        rs = " ".join("%s[%s]" % (r["code"], r.get("detail", "")) for r in e.get("reasons", []))
        print(("%s %s %s" % (e["id"], e["status"], rs)).rstrip())

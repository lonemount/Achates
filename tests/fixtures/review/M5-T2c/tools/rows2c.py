#!/usr/bin/env python3
"""The M5-T2c reviewer's listing of round 4's probes by class (run.sh section 12; docs/reviews/M5-T2c.md, round 4). Not product code.

    python3 rows2c.py <document.ir.json>=<manifest.json> ...

Prints one line per method record, sorted by id (byte order):
    <id> lifted|refused <IR reasons> / <manifest status> <manifest reasons> externals=<list or -> consts=<yes|no|->
Reasons are CODE[:detail], sorted as text (the validator already holds V-RSN-2's order); `consts` says whether an ACCEPTED entry
assumes `extracted_constants` (ownership.md section 6: exactly when the activation can read a static field).
"""
import json
import sys


def text(r):
    return r["code"] + (":" + r["detail"] if "detail" in r else "")


def main(argv):
    lines = []
    for arg in argv[1:]:
        doc, man = arg.split("=")
        entries = {e["id"]: e for e in json.load(open(man, encoding="utf-8"))["methods"]}
        for m in json.load(open(doc, encoding="utf-8"))["methods"]:
            e = entries[m["id"]]
            ir = "lifted" if "body" in m else "refused " + ", ".join(sorted(text(r) for r in m.get("refused", [])))
            consts = ("yes" if "extracted_constants" in e.get("assumes", []) else "no") if e["status"] == "ACCEPTED" else "-"
            lines.append("%s %s / %s %s externals=%s consts=%s" % (m["id"], ir, e["status"], ", ".join(sorted(text(r) for r in e.get("reasons", []))),
                                                                     e.get("externals", "-"), consts))
    for line in sorted(lines, key=lambda s: s.encode("utf-8")):
        print(line)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))

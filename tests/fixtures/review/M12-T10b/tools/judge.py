"""Judge one run: python3 -I judge.py <expected/verdicts.json> <compiler> <ir.json> <manifest.json>. Exit 1 on any difference."""
import json, sys

want = json.load(open(sys.argv[1]))[sys.argv[2]]
ir = json.load(open(sys.argv[3]))
man = {m["id"]: m for m in json.load(open(sys.argv[4]))["methods"]}
bad = []
got = {m["id"]: m for m in ir["methods"]}
if sorted(got) != sorted(want):
    bad.append("methods of the run: extra %s, missing %s" % (ascii(sorted(set(got) - set(want))), ascii(sorted(set(want) - set(got)))))
for i, w in sorted(want.items()):
    m = got.get(i)
    if m is None:
        continue
    refused = m.get("refused")
    early = [r for r in refused or [] if r["code"] == "CTOR_EARLY_STORE"]
    if w[0] == "lifted":
        if refused is not None:
            bad.append("%s: refused %s; the rule's words do not refuse it" % (ascii(i), ascii(refused)))
        continue
    if refused is None:
        bad.append("%s: lifted; expected refused (%s)" % (ascii(i), w[0]))
        continue
    if any("at" in r or "line" in r for r in early):
        bad.append("%s: a CTOR_EARLY_STORE with at or line: %s" % (ascii(i), ascii(early)))
    details = [r.get("detail") for r in early]
    if w[0] == "store" and details != w[1]:
        bad.append("%s: CTOR_EARLY_STORE details %s, expected %s" % (ascii(i), ascii(details), ascii(w[1])))
    if w[0] == "closure":
        if details:
            bad.append("%s: not a constructor, yet CTOR_EARLY_STORE %s" % (ascii(i), ascii(details)))
        if not any(r["code"] == "UNKNOWN_EXTERNAL" and r.get("detail") == w[1] for r in refused):
            bad.append("%s: no UNKNOWN_EXTERNAL:%s (the closure)" % (ascii(i), ascii(w[1])))
    mm = man.get(i)
    mdetails = [r.get("detail") for r in (mm or {}).get("reasons", []) if r["code"] == "CTOR_EARLY_STORE"]
    if mm is None or mm["status"] != "REJECTED" or mdetails != details:
        bad.append("%s: manifest %s with CTOR_EARLY_STORE %s, expected REJECTED with %s" % (
            ascii(i), mm and mm["status"], ascii(mdetails), ascii(details)))
for b in bad:
    print("   " + b)
print("   %s: %d methods, %d as L33 says" % (sys.argv[2], len(want), len(want) - len({b.split(":")[0] for b in bad})))
sys.exit(1 if bad else 0)

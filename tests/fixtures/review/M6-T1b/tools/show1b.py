"""Prints an IR document's class records and records, and a manifest's entries, one line each, for round 1 of M6-T1b's review (a
helper, not a fixture): show1b.py [--doc <ir.json>] [--manifest <manifest.json>]. A character outside ASCII 0x21-0x7E is written
<U+XXXX>, so the pins stay ASCII. Last line for a manifest: the census of control characters (U+0000-U+001F, U+007F-U+009F) and
unpaired surrogates in its reasons' details (docs/ir-spec.md 7; docs/ownership.md 7: none), and of reasons of UNSUPPORTED_TYPE with an
`at` or a `line` (ownership 3 and 7: none)."""
import json
import sys


def esc(s):
    return "".join(c if 0x20 < ord(c) < 0x7F else "<U+%04X>" % ord(c) for c in s)


def reason(r):
    return r["code"] + (":" + esc(r["detail"]) if "detail" in r else "") + (" at %d" % r["at"] if "at" in r else "") + (
        " line %d" % r["line"] if "line" in r else "")


def bad(c):
    o = ord(c)
    return o <= 0x1F or 0x7F <= o <= 0x9F or 0xD800 <= o <= 0xDFFF


args = sys.argv[1:]
while args:
    kind, path = args[0], args[1]
    args = args[2:]
    data = json.load(open(path, encoding="utf-8"))
    if kind == "--doc":
        for c in data.get("classes", []):
            print("class record %s kind %s super %s fields %s" % (esc(c["name"]), c["kind"], esc(c["super"]),
                  ",".join(esc(f["name"]) + ":" + esc(f["type"]) for f in c.get("fields", []))))
        for m in data["methods"]:
            print("record %s %s" % (esc(m["id"]), "lifted" if "body" in m else "refused " + "; ".join(reason(r) for r in m.get("refused", []))))
    else:
        controls = placed = 0
        for m in data["methods"]:
            rs = m.get("reasons", [])
            controls += sum(1 for r in rs if any(bad(c) for c in r.get("detail", "")))
            placed += sum(1 for r in rs if r["code"] == "UNSUPPORTED_TYPE" and ("at" in r or "line" in r))
            if m["status"] == "REJECTED":
                print("manifest %s REJECTED %s" % (esc(m["id"]), "; ".join(reason(r) for r in rs)))
            else:
                print("manifest %s ACCEPTED assumes %s" % (esc(m["id"]), ",".join(m["assumes"])))
        print("manifest details with a control character or an unpaired surrogate: %d; UNSUPPORTED_TYPE reasons with an at or a line: %d" % (controls, placed))

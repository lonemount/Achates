"""A second reading of the external template's entry rule, review M5-T2a, the text's round 2 (docs/reviews/M5-T2a.md, "The text,
round 2"). Not a judged fixture (no marker); run.sh runs it.

IR 7.2, "The external template": "Let D be all ids in methods, lifted or refused, and U the distinct detail callee ids of
UNKNOWN_EXTERNAL reasons in refused IR records or rejected manifest entries. Emit one entry for each id in U that is absent from D, with
every caller and reason site for that id. Duplicate reasons give no duplicate entry or site." naming.md: sites "deduplicated and
sorted by caller id, then at, then line (absent positions sort before present ones; positions sort numerically). Entries and caller
ids sort by ascending UTF-8 bytes."

Usage: python3 Template2a.py <label>=<document>,<manifest> ...
Prints, per pair, the entries with their sites (characters outside printable ASCII as <U+XXXX>), and two facts the rule's sentences
are judged by: an entry whose id is the replaced form (IR 7, V-RSN-1: each control character to U+FFFD) of an id recorded in D, and
a checker's UNKNOWN_EXTERNAL detail that keeps a control character.
"""
import json
import sys


def esc(s):
    return "".join(c if 0x20 < ord(c) < 0x7F else "<U+%04X>" % ord(c) for c in s)


def control(c):
    o = ord(c)
    return o <= 0x1F or 0x7F <= o <= 0x9F


def replaced(s):
    return "".join("�" if control(c) else c for c in s)


def utf8(s):
    return s.encode("utf-8")


def pos(v):
    return (0, 0) if v is None else (1, v)


def judge(label, doc_path, man_path):
    doc = json.load(open(doc_path, encoding="utf-8"))
    man = json.load(open(man_path, encoding="utf-8"))
    records = {m["id"]: ("lifted" if "body" in m else "refused") for m in doc["methods"]}
    status = {m["id"]: m["status"] for m in man["methods"]}
    sites = {}  # callee id of U -> set of (caller, at, line)
    raw_checker = []
    for m in doc["methods"]:
        for r in m.get("refused", []):
            if r["code"] == "UNKNOWN_EXTERNAL":
                sites.setdefault(r["detail"], set()).add((m["id"], r.get("at"), r.get("line")))
    for m in man["methods"]:
        if m["status"] != "REJECTED":
            continue
        for r in m.get("reasons", []):
            if r["code"] == "UNKNOWN_EXTERNAL":
                sites.setdefault(r["detail"], set()).add((m["id"], r.get("at"), r.get("line")))
                if any(control(c) for c in r["detail"]):
                    raw_checker.append((m["id"], r["detail"]))
    entries = sorted((i for i in sites if i not in records), key=utf8)
    print("%s: D %d ids, U %d ids, %d entries" % (label, len(records), len(sites), len(entries)))
    for i in entries:
        ss = sorted(sites[i], key=lambda s: (utf8(s[0]), pos(s[1]), pos(s[2])))
        print("  entry %s: %s" % (esc(i), "; ".join("%s at %s line %s" % (esc(c), "-" if a is None else a, "-" if l is None else l)
                                                    for c, a, l in ss)))
        for d in sorted(records, key=utf8):
            if d != i and replaced(d) == i:
                print("    the replaced form of the recorded id %s (%s; manifest %s)" % (esc(d), records[d], status.get(d)))
    for i in sorted((i for i in sites if i in records), key=utf8):
        ss = sorted(sites[i], key=lambda s: (utf8(s[0]), pos(s[1]), pos(s[2])))
        print("  no entry: %s is in D (%s), from %s" % (esc(i), records[i], "; ".join(
            "%s at %s" % (esc(c), "-" if a is None else a) for c, a, l in ss)))
    for caller, d in sorted(set(raw_checker), key=lambda p: (utf8(p[0]), utf8(p[1]))):
        print("  the checker's UNKNOWN_EXTERNAL of %s keeps a control character: %s (%s)" % (
            esc(caller), esc(d), "in D: no entry" if d in records else "not in D"))
    for i in sorted(records, key=utf8):
        print("  record %s %s, manifest %s" % (esc(i), records[i], status.get(i)))


for arg in sys.argv[1:]:
    label, paths = arg.split("=", 1)
    d, m = paths.split(",", 1)
    judge(label, d, m)

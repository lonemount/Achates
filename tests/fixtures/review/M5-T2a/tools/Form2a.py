"""A second reading of the external template after the repair 088f88be, review M5-T2a, the text's round 3 (docs/reviews/M5-T2a.md,
"The text, round 3"): IR 7.2's entry rule with R on both sides, and docs/naming.md's form, written from the two texts alone. Not a
judged fixture (no marker); run.sh runs it.

IR 7.2: "Define R(s) by replacing each control character (U+0000-U+001F and U+007F-U+009F, V-RSN-1) with U+FFFD ... Let D be the set
of R(id) for every record in methods, lifted or refused, and U the set of R(detail) for UNKNOWN_EXTERNAL reasons in refused IR records
or rejected manifest entries. Emit one entry for each key in U absent from D, with every caller and reason site whose detail has that
key." naming.md: "Within an entry, deduplicate sites by the original caller id, at and line, then sort by caller id, at, line (absent
positions sort before present ones; positions sort numerically). Entries sort by key; keys and original caller ids sort by ascending
UTF-8 bytes before escaping. Print one `-- site: caller=... at=... line=...` line per tuple, with decimal positions and `-` for an
absent position. For metadata, double each backslash and print every scalar outside U+0020-U+007E as \\u{HEX}, with uppercase
hexadecimal digits and no leading zeros." "The four entry lines shown above are the form, with one or more site lines. The header is
the first line shown." "A package with no selected keys needs no template file."

The header and the model line are read from naming.md's example block, so the rendering follows the text. What the text leaves open
is read one way here and said: entries follow one another with no blank line, and each line ends with one LF.

Usage:
  python3 Form2a.py <naming.md> [--plant <name>] <label>=<document>,<manifest> ...
Prints, per pair, the template (or "no template file"), then the text's sentences judged on the pair, and the round trip of every
printed key and caller through the escape. First, the example of naming.md rendered from its own input (p.C#f(II)I calls
java.lang.Integer#sum(II)I at 2) against the example's lines. Plants (wrong readings, for the power check): sort-escaped,
utf16, dedup-replaced, d-unreplaced, hex-lower, signature.
"""
import json
import re
import sys

PLANTS = ("sort-escaped", "utf16", "dedup-replaced", "d-unreplaced", "hex-lower", "signature")


def control(c):
    o = ord(c)
    return o <= 0x1F or 0x7F <= o <= 0x9F


def R(s):
    return "".join("�" if control(c) else c for c in s)


def esc(s, plant):
    out = []
    for c in s:
        if c == "\\":
            out.append("\\\\")
        elif 0x20 <= ord(c) <= 0x7E:
            out.append(c)
        elif plant == "utf16" and ord(c) > 0xFFFF:
            u = c.encode("utf-16-be")
            out.append("\\u{%X}\\u{%X}" % (int.from_bytes(u[:2], "big"), int.from_bytes(u[2:], "big")))
        elif plant == "hex-lower":
            out.append("\\u{%04x}" % ord(c))
        else:
            out.append("\\u{%X}" % ord(c))
    return "".join(out)


def unesc(s):
    out, i = [], 0
    while i < len(s):
        if s.startswith("\\\\", i):
            out.append("\\"); i += 2
        elif s.startswith("\\u{", i):
            j = s.index("}", i)
            out.append(chr(int(s[i + 3:j], 16))); i = j + 1
        else:
            out.append(s[i]); i += 1
    return "".join(out)


def order(s, plant):
    if plant == "sort-escaped":
        return esc(s, None).encode("utf-8")
    if plant == "utf16":
        return s.encode("utf-16-be")
    return s.encode("utf-8")


def pos(v):
    return (0, 0) if v is None else (1, v)


def form(naming):
    i = naming.find("### The external template (M5)")
    block = re.search(r"```lean\n(.*?)```", naming[i:naming.find("\n### ", i + 1)], re.S).group(1).splitlines()
    return block


def entries(doc, man, plant):
    D = {(m["id"] if plant == "d-unreplaced" else R(m["id"])) for m in doc["methods"]}
    sites = {}
    rows = [(m["id"], m.get("refused", [])) for m in doc["methods"]]
    rows += [(m["id"], m.get("reasons", [])) for m in man["methods"] if m["status"] == "REJECTED"]
    for caller, reasons in rows:
        for r in reasons:
            if r["code"] == "UNKNOWN_EXTERNAL":
                site = (R(caller) if plant == "dedup-replaced" else caller, r.get("at"), r.get("line"))
                sites.setdefault(R(r["detail"]), set()).add(site)
    return D, sites, sorted((k for k in sites if k not in D), key=lambda k: order(k, plant))


def render(header, model, keys, sites, plant):
    lines = [header]
    for k in keys:
        lines.append("-- callee detail: " + esc(k, plant))
        lines.append("-- reason: UNKNOWN_EXTERNAL")
        if plant == "signature":
            lines.append("-- model signature: ?")
        for c, a, l in sorted(sites[k], key=lambda s: (order(s[0], plant), pos(s[1]), pos(s[2]))):
            lines.append("-- site: caller=%s at=%s line=%s" % (esc(c, plant), "-" if a is None else a, "-" if l is None else l))
        lines.append(model)
    return lines


def main(argv):
    naming = open(argv[0], encoding="utf-8").read()
    argv = argv[1:]
    plant = None
    if argv and argv[0] == "--plant":
        plant = argv[1]
        assert plant in PLANTS, plant
        argv = argv[2:]
    ex = form(naming)
    header = ex[0]
    model = next((l for l in ex if l.startswith("-- model:")), "-- model: (naming.md's example has no model line)")
    print("form: %d lines in naming.md's example; header %s; model line %s" % (len(ex), header, model))
    # The example rendered from its own input.
    k = "java.lang.Integer#sum(II)I"
    got = render(header, model, [k], {k: {("p.C#f(II)I", 2, None)}}, plant)
    print("form: the example rendered from its own input %s naming.md's example block" % ("equals" if got == ex else "differs from"))
    for arg in argv:
        label, paths = arg.split("=", 1)
        d, m = paths.split(",", 1)
        doc = json.load(open(d, encoding="utf-8"))
        man = json.load(open(m, encoding="utf-8"))
        D, sites, keys = entries(doc, man, plant)
        if not keys:
            print("%s: no selected keys: no template file (D %d keys, U %d keys)" % (label, len(D), len(sites)))
        else:
            print("%s: template of %d entries (D %d keys, U %d keys):" % (label, len(keys), len(D), len(sites)))
            for line in render(header, model, keys, sites, plant):
                print("  | " + line)
        # The sentences of the two texts, on this pair.
        recs = [x["id"] for x in doc["methods"]]
        for k in sorted((k for k in sites if k in D), key=lambda k: order(k, None)):
            same = [r for r in recs if R(r) == k]
            callers = sorted({c for c, _, _ in sites[k]}, key=lambda c: order(c, None))
            print("  no entry: %s matches the recorded %s; from %s" % (esc(k, None), ", ".join(esc(r, None) for r in same),
                                                                     ", ".join(esc(c, None) for c in callers)))
        for k in keys:
            assert all(R(r) != k for r in recs) or plant == "d-unreplaced", k
        raws = sorted({(x["id"], r["detail"]) for x in man["methods"] if x["status"] == "REJECTED"
                       for r in x.get("reasons", []) if r["code"] == "UNKNOWN_EXTERNAL" and r["detail"] != R(r["detail"])})
        for c, det in raws:
            print("  the checker's raw detail %s of %s: key %s, %s" % (esc(det, None), esc(c, None), esc(R(det), None),
                                                                       "in D: no entry" if R(det) in D else "not in D"))
        printed = [(k, esc(k, plant)) for k in keys] + [(c, esc(c, plant)) for k in keys for c, _, _ in sites[k]]
        bad = [p for p in printed if unesc(p[1]) != p[0] or not all(0x20 <= ord(ch) <= 0x7E for ch in p[1])]
        print("  round trip: %d printed keys and callers, %d not printable ASCII or not decoded back" % (len(printed), len(bad)))


main(sys.argv[1:])

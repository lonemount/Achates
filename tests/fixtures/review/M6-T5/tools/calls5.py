#!/usr/bin/env python3
"""Reviewer judge of the lifter against the catalog's class column (M6-T5). `achates extract` lifted probes/Calls5.asm, one
method per declared method of the pinned Intrinsics class with one call of it; this reads the document, pins each record
(expected/calls5.tsv: method, outcome, alternative outcome allowed once M6-T1c lifts the adopted row) and asks of each row of
docs/notes/kotlin-intrinsics.md whether the lifter agrees with its class column: a modeled row is lifted to `check.nonnull`
and nothing else of the call; a rejected row is refused with UNKNOWN_EXTERNAL of the exact callee id (7.1); task 2's row
(`compare(II)I`) is lifted to one call of that K row and nothing refused, since M6-T2f links the K rows after approved promise v4
(docs/ir-spec.md 7.2, KU2 and KU5; M6-T2f's reviewer step, docs/reviews/M6-T2f.md; before it, it was refused as a rejected row);
the row M6-T1a's text adopts is refused that way today, or lifted to `check.nonnull` from M6-T1c.

  calls5.py <doc.json> <Calls5.asm> <kotlin-intrinsics.md> <expected/calls5.tsv> [--update]
"""
import json
import re
import sys
from pathlib import Path

fails = 0


def ok(msg):
    print("ok   " + msg)


def fail(msg):
    global fails
    fails += 1
    print("FAIL " + msg)


def check(cond, msg):
    (ok if cond else fail)(msg)


def listing_callees(asm):
    """{method name in the listing: Intrinsics name+descriptor it calls}"""
    out, cur = {}, None
    for line in asm.read_text().splitlines():
        t = re.sub(r"(^|\s);.*$", "", line).split()   # a `;` that starts a token begins a comment (fixture-format 7)
        if not t:
            continue
        if t[0] == ".method":
            cur = t[-2]
        elif t[0] in ("invokestatic", "invokespecial") and t[1] == "kotlin/jvm/internal/Intrinsics":
            out[cur] = t[2] + t[3]
    return out


def outcome(record):
    if "refused" in record:
        rs = sorted(record["refused"], key=lambda r: r["at"])
        return "refused " + " ".join(f"{r['code']}:{r['detail']}" if r.get("detail") is not None else r["code"] for r in rs)
    return "lifted " + ",".join(s["k"] for s in record["body"])


def calls(node):
    """the call targets of a statement list, in order"""
    out = []
    if isinstance(node, dict):
        if node.get("k") == "call":
            out.append(node["target"])
        for v in node.values():
            out += calls(v)
    elif isinstance(node, list):
        for v in node:
            out += calls(v)
    return out


def kind_of(cls):
    if cls.startswith("modeled"):
        return "modeled"
    if "task 2" in cls:
        return "task2"
    if "M6-T1a" in cls:
        return "text-adopted"
    if cls.startswith("rejected"):
        return "rejected"
    return "other"


def main(doc, asm, note, pin, update=False):
    doc, asm, note, pin = Path(doc), Path(asm), Path(note), Path(pin)
    records = {m["id"].split("#", 1)[1].split("(")[0]: m for m in json.load(doc.open())["methods"]}
    callees = listing_callees(asm)
    classes = {}
    for line in note.read_text().splitlines():
        if line.startswith("| `"):
            cells = [c.strip() for c in line.strip().strip("|").split("|")]
            classes[cells[0].strip("`")] = cells[4]
    got = {name: outcome(records[name]) for name in sorted(callees)}
    check(set(records) == set(callees), f"the document has a record for each of the {len(callees)} methods of the listing")
    if update:
        with pin.open("w") as f:
            f.write("# method\toutcome today\talternative allowed (M6-T1c lifts M6-T1a's adopted row)\n")
            for name in sorted(callees):
                alt = ""
                if callees[name] == "checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V":
                    alt = "lifted check.nonnull,return"
                f.write(f"{name}\t{got[name]}\t{alt}\n")
        print("pin written")
    pins = {}
    for line in pin.read_text().splitlines():
        if line and not line.startswith("#"):
            p = line.split("\t")
            pins[p[0]] = (p[1], p[2] if len(p) > 2 else "")
    check(set(pins) == set(callees), "the pin names the listing's methods")
    print("== the lifter's outcome per call, against the pin")
    for name in sorted(callees):
        want, alt = pins.get(name, ("", ""))
        check(got[name] == want or (alt and got[name] == alt), f"{name}: {got[name]}" + ("" if got[name] == want else f" (pin: {want}; alt: {alt or '-'})"))
    print("== the lifter against the catalog's class column")
    for name in sorted(callees):
        d = callees[name]
        cls = classes.get(d)
        if cls is None:
            fail(f"{name}: calls {d}, which has no row in the catalog")
            continue
        kind = kind_of(cls)
        r = records[name]
        unknown = "refused" in r and any(x["code"] == "UNKNOWN_EXTERNAL" and x["detail"] == f"kotlin.jvm.internal.Intrinsics#{d}" for x in r["refused"])
        nonnull = "body" in r and [s["k"] for s in r["body"]] == ["check.nonnull", "return"]
        linked = "body" in r and "refused" not in r and calls(r["body"]) == [f"kotlin.jvm.internal.Intrinsics#{d}"]
        if kind == "modeled":
            check(nonnull, f"{name}: row `{cls}` -> the call is `check.nonnull` and nothing else ({got[name]})")
        elif kind == "rejected":
            check(unknown, f"{name}: row `{cls}` -> refused with UNKNOWN_EXTERNAL:kotlin.jvm.internal.Intrinsics#{d} ({got[name]})")
        elif kind == "task2":
            check(linked, f"{name}: row `{cls}` -> one call of the K row kotlin.jvm.internal.Intrinsics#{d}, linked after v4 and M6-T2f "
                          f"(KU2, KU5), nothing refused ({got[name]})")
        elif kind == "text-adopted":
            check(unknown or nonnull, f"{name}: row `{cls}` -> UNKNOWN_EXTERNAL today or `check.nonnull` from M6-T1c ({got[name]})")
        else:
            fail(f"{name}: row `{cls}` is of no kind the rules give")
    print(f"calls5: {fails} FAIL")
    return 1 if fails else 0


if __name__ == "__main__":
    a = [x for x in sys.argv[1:] if x != "--update"]
    sys.exit(main(*a[:4], update="--update" in sys.argv))

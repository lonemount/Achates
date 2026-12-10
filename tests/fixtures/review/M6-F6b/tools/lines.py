#!/usr/bin/env python3
"""M6-F6b: the lines of a variant's run, and their comparison with the reading.

  lines.py doc <variant> <doc> <ir.json> <manifest.json>   the document's lines
  lines.py fail <variant> <doc> <extract output>             the one line of an extract that wrote no document
  lines.py compare <reading.txt> <lines.txt>                 exit 0 when every variant's lines are the reading's

A line is `<variant> <doc> <rest>`; <rest> is one of
  IR lifted   <id>  marker=<index of the marker parameter, or ->
  IR refused  <id>  <reasons, code:detail, sorted, joined by "; ">
  <ACCEPTED|REJECTED> <id>  <the manifest's reasons, likewise>
  const <class>.<field> = <the elements of the root array, or the value>
  extract failed: <the validator's rule> (the lifter's own validation) | extract failed: <the last line of the output>

The reading (expected/reading.txt) gives the control's lines in full, and for each patch only the lines that differ from the
control's: a line of a patch replaces the control's line of the same key (the IR line, the manifest line or the constant of one
id or field) and every other line is the control's. When a patch's lines for a document are an `extract failed` line, that line is
the whole document; a document the control does not have (an entry lifted alone) is the patch's lines alone.
"""
import json
import re
import sys


def reasons(rs):
    return "; ".join(sorted(r["code"] + (":" + r["detail"] if r.get("detail") else "") for r in rs))


def doc_lines(variant, doc, ir_path, manifest_path):
    ir = json.load(open(ir_path, encoding="utf-8"))
    man = json.load(open(manifest_path, encoding="utf-8"))
    out = []
    for m in ir["methods"]:
        if "refused" in m:
            out.append(f"IR refused  {m['id']}  {reasons(m['refused'])}")
        else:
            k = [i for i, p in enumerate(m["params"]) if p.get("kind") == "marker"]
            out.append(f"IR lifted   {m['id']}  marker={k[0] if k else '-'}")
    for e in man["methods"]:
        out.append(f"{e['status']} {e['id']}  {reasons(e.get('reasons', []))}".rstrip())
    for c in ir.get("constants", []):
        if "arrays" in c:
            root = {a["id"]: a for a in c["arrays"]}[c["root"]]
            value = ",".join(root["elements"])
        else:
            value = c.get("value")
        out.append(f"const {c['class']}.{c['name']} = {value}")
    return [f"{variant} {doc} {line}" for line in out]


def fail_line(variant, doc, path):
    text = open(path, encoding="utf-8", errors="replace").read()
    m = re.search(r"the lifted document is invalid \(a bug of the lifter\): (V-[A-Z0-9-]+)", text)
    if m:
        return f"{variant} {doc} extract failed: {m.group(1)} (the lifter's own validation)"
    last = [l for l in text.splitlines() if l.strip()]
    return f"{variant} {doc} extract failed: {last[-1] if last else '(no output)'}"


def key(rest):
    t = rest.split()
    if t[0] == "IR":
        return ("IR", t[2])
    if t[0] in ("ACCEPTED", "REJECTED"):
        return ("M", t[1])
    if t[0] == "const":
        return ("const", t[1])
    return ("other", rest)


def parse(path):
    got = {}
    for line in open(path, encoding="utf-8"):
        line = line.rstrip("\n")
        if not line.strip() or line.startswith("#"):
            continue
        variant, doc, rest = line.split(" ", 2)
        got.setdefault(variant, {}).setdefault(doc, []).append(rest)
    return got


def compare(reading_path, lines_path):
    want, got = parse(reading_path), parse(lines_path)
    control = want.get("control", {})
    bad = 0
    for variant in sorted(set(want) | set(got), key=lambda v: (v != "control", v)):
        mine = want.get(variant, {}) if variant != "control" else {}
        docs = sorted(set(control) | set(mine) | set(got.get(variant, {})))
        differ = 0
        lines = 0
        for doc in docs:
            if variant == "control":
                expected = list(control.get(doc, []))
            elif any(r.startswith("extract failed") for r in mine.get(doc, [])) or doc not in control:
                expected = list(mine.get(doc, []))
                differ += len(expected)
            else:
                expected = list(control[doc])
                index = {key(r): i for i, r in enumerate(expected)}
                for r in mine.get(doc, []):
                    k = key(r)
                    if k in index:
                        if expected[index[k]] == r:
                            print(f"FAIL the reading: {variant} {doc} repeats the control's line: {r}")
                            bad += 1
                        expected[index[k]] = r
                    else:
                        expected.append(r)
                    differ += 1
            have = got.get(variant, {}).get(doc)
            if have is None:
                print(f"FAIL {variant} {doc}: no lines (the document was not run)")
                bad += 1
                continue
            lines += len(have)
            if sorted(expected) != sorted(have):
                for r in sorted(set(expected) - set(have)):
                    print(f"FAIL {variant} {doc}: the reading has   {r}")
                for r in sorted(set(have) - set(expected)):
                    print(f"FAIL {variant} {doc}: the product has   {r}")
                bad += 1
        if variant == "control":
            print(f"ok   control: {lines} lines, the text's reading" if not bad else f"     control: {lines} lines")
        else:
            print(f"     {variant}: {lines} lines, {differ} of them the entry's change from the control's")
    return 1 if bad else 0


def main():
    mode = sys.argv[1]
    if mode == "doc":
        print("\n".join(doc_lines(*sys.argv[2:6])))
        return 0
    if mode == "fail":
        print(fail_line(*sys.argv[2:5]))
        return 0
    if mode == "compare":
        return compare(sys.argv[2], sys.argv[3])
    print("usage: lines.py doc|fail|compare ...", file=sys.stderr)
    return 2


if __name__ == "__main__":
    sys.exit(main())

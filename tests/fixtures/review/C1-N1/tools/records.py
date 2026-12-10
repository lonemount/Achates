#!/usr/bin/env python3
"""review/C1-N1's judge. Usage: records.py <out dir> <expected/records.txt> <expected/findings.txt> [<run>...]

<out dir> holds, for each run <d> of `achates extract`, <d>.rc (its exit status), <d>.log (its output) and <d>.ir.json (its
document, when written). Each run gives one line per method record, in the document's order:
    <d> <id> lifted
    <d> <id> refused <code>[:<detail>][@<at>] ...        (the reasons in the record's order)
or, when the run wrote no document, one line
    <d> stop <the first line of its output, without the exception's class>
records.txt holds the lines that docs/ir-spec.md gives (derived by hand, run.sh says how). A run whose lines differ fails, unless
findings.txt names it (`F<n> <d> <text that the product's line holds>`): then the finding stands and is printed, and the set does not
fail. A finding whose run now gives the text's lines is printed STALE (round 1 removes its line); a named run whose lines are neither
the text's nor the pinned disagreement fails. The documents are read whole (json), the output is split on "\\n" alone.

M12-S3a (P8 of the test review): with <run>... only those runs are judged (each run is judged from its own three files and its
own lines of records.txt, so a run's verdict is the same alone as among the others); run.sh's plants, which change one run of the
control's outputs, give the run they changed. Without them every run of records.txt is judged, as before.
"""
import json
import os
import re
import sys


def lines_of(out, d):
    rc = open(os.path.join(out, d + ".rc"), encoding="utf-8").read().strip()
    doc = os.path.join(out, d + ".ir.json")
    if rc == "0" and os.path.exists(doc):
        got = []
        for m in json.load(open(doc, encoding="utf-8"))["methods"]:
            if "refused" in m:
                rs = []
                for r in m["refused"]:
                    s = r["code"] + (":" + r["detail"] if "detail" in r else "") + ("@" + str(r["at"]) if "at" in r else "")
                    rs.append(s)
                got.append(f"{d} {m['id']} refused {' '.join(rs)}")
            else:
                got.append(f"{d} {m['id']} lifted")
        return got
    log = open(os.path.join(out, d + ".log"), encoding="utf-8", errors="replace").read().split("\n")
    first = next((x for x in log if x.strip()), "")
    first = re.sub(r"^[A-Za-z0-9_.$]+(Exception|Error): ", "", first)
    return [f"{d} stop exit {rc}: {first}"]


def main():
    out, exp, fnd = sys.argv[1:4]
    only = sys.argv[4:]
    want = {}
    for raw in open(exp, encoding="utf-8").read().split("\n"):
        if raw.strip() and not raw.startswith("#"):
            want.setdefault(raw.split(" ", 1)[0], []).append(raw)
    findings = {}
    for raw in open(fnd, encoding="utf-8").read().split("\n"):
        if raw.strip() and not raw.startswith("#"):
            f, d, pin = raw.split(" ", 2)
            findings[d] = (f, pin)
    fails = 0
    for d, text in want.items():
        if only and d not in only:
            continue
        got = lines_of(out, d)
        if got == text:
            if d in findings:
                print(f"STALE {findings[d][0]} {d}: the product now gives the text's record (remove the line from expected/findings.txt)")
            else:
                print(f"ok   {d}: {len(text)} record(s) as the text gives them")
        elif d in findings and any(findings[d][1] in g for g in got):
            print(f"FINDING {findings[d][0]} {d} stands: the text gives {text}; the product {got}")
        else:
            fails += 1
            print(f"FAIL {d}: the text gives {text}; the product {got}")
    for d in findings:
        if d not in want:
            fails += 1
            print(f"FAIL {findings[d][0]} names {d}, which expected/records.txt does not")
    sys.exit(1 if fails else 0)


if __name__ == "__main__":
    main()

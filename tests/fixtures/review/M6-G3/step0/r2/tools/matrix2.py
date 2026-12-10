#!/usr/bin/env python3
"""M6-G3 step 0, round 2: one row per case, one column per run of tools/G3Judge.java.

Usage: matrix2.py <dir of <run>.txt files> <run> [<run>...]
A stop case's cell, from the stop unit's outcome: "." SF3 passes; "M:doc" a stop-mismatch over a document; "M:L12" over L12's decided
failure (cannot be linked / does not verify); "M:CF1".."M:CF4" over a stop by another rule or subject; "M:cut" over the cursor's
"cut short"; "M:<x>" otherwise; "INT" internal-failure; "IERR" internal-error; "END" the judging command ends (root, or an Error).
A verdict case's cell, from the ordinary reading: "doc", "x2:L12", "x2:CFn", "x2:cut", "x2", "INT", "IERR", "END".
"""
import re
import sys


def got(line):
    if "a document of" in line:
        return "doc"
    if "cannot be linked" in line or "does not verify" in line:
        return "L12"
    m = re.search(r"the class file cannot be read: (CF\d):", line)
    if m:
        return m.group(1)
    if "cut short" in line:
        return "cut"
    return "other"


def cell(kind, stop, ordinary):
    o = stop if kind == "stop" else ordinary
    if o.startswith("END"):
        return "END"
    if o.startswith("PASS"):
        return "." if kind == "stop" else "none"
    if o.startswith("internal-failure"):
        return "INT"
    if o.startswith("internal-error"):
        return "IERR"
    if kind == "stop":
        return "M:" + got(o) if o.startswith("stop-mismatch") else "?" + o[:20]
    if "a document of" in o:
        return "doc"
    if o.startswith("ir-extract-failed"):
        g = got(o)
        return "x2" if g == "other" else "x2:" + g
    return o.split(":")[0]


def main():
    d, runs = sys.argv[1], sys.argv[2:]
    tab = {}
    for run in runs:
        lines = open(f"{d}/{run}.txt", encoding="utf-8").read().split("\n")
        for i, line in enumerate(lines):
            if not re.match(r"^[a-z]", line) or " | " not in line:
                continue
            f = [x.strip() for x in line.split("|")]
            stop = lines[i + 1].strip()[len("stop:"):].strip()
            ordinary = lines[i + 2].strip()[len("ordinary:"):].strip()
            tab.setdefault(f[0], {})[run] = cell(f[2], stop, ordinary)
    width = max(len(n) for n in tab) + 1
    short = [r.replace("lift-", "") for r in runs]
    print("case".ljust(width) + " | " + " | ".join(short))
    for name in sorted(tab):
        print(name.ljust(width) + " | " + " | ".join(tab[name].get(r, "?").ljust(len(s)) for r, s in zip(runs, short)))


if __name__ == "__main__":
    main()

#!/usr/bin/env python3
"""M6-G3 step 0: one row per case, one column per run of tools/G3Run.java (the control, then each planted patch).

Usage: matrix.py <dir of <run>.txt files> <run> [<run>...]
A cell: "." SF3 passes; "M:doc" a stop-mismatch with a document (exit 0); "M:x1"/"M:x2" a stop-mismatch with exit 1/2;
"STOP" SF4 (1), the judging command stops (a decided LiftFailure whose chain holds HotSpot's ClassFormatError: PipelineFailures.root
rethrows it); "INT" SF4 (2); for a case of kind verdict: "doc" a document, "exit <n>" the run's exit.
"""
import re
import sys


def cell(verdict, obs):
    if verdict.startswith("SF3"):
        return "."
    if "MACHINE" in verdict:
        return "STOP"
    if verdict.startswith("SF4(2)"):
        return "INT"
    if "stop-mismatch" in verdict:
        return "M:" + ("doc" if obs.startswith("exit 0") else obs.split(",")[0].replace("exit ", "x"))
    if "verdict-kind: document" in verdict:
        return "doc"
    return verdict.replace("verdict-kind: ", "")


def main():
    d, runs = sys.argv[1], sys.argv[2:]
    tab = {}
    for run in runs:
        for line in open(f"{d}/{run}.txt", encoding="utf-8"):
            if not re.match(r"^\S", line):
                continue
            f = [x.strip() for x in line.split("|")]
            tab.setdefault(f[0], {})[run] = cell(f[1], f[2])
    width = max(len(n) for n in tab) + 1
    short = [r.replace("lift-", "")[:22] for r in runs]
    print("case".ljust(width) + " | " + " | ".join(s for s in short))
    for name in sorted(tab):
        print(name.ljust(width) + " | " + " | ".join(tab[name].get(r, "?").ljust(len(s)) for r, s in zip(runs, short)))


if __name__ == "__main__":
    main()

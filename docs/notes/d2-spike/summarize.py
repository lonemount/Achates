#!/usr/bin/env python3
"""Tables of docs/notes/d2-spike.md from results/*.tsv (columns: runtime label, case, result, wall s, CPU s, load average at the start).
  summarize.py            group summaries and the per-case tables of the small groups
  summarize.py cases G    the per-case table of group G (min wide run54 small fixtures seed)"""
import os, sys
D = os.path.join(os.path.dirname(os.path.abspath(__file__)), "results")

def rows(g):
    return [l.split("\t") for l in open(os.path.join(D, g + ".tsv"), encoding="utf-8").read().splitlines() if l]

def fmt(r):
    res = {"built": "builds", "kernel-memory": "FAILS: kernel, excessive memory", "kernel-recursion": "FAILS: kernel, deep recursion",
           "timeout": "FAILS: timeout"}.get(r[2], r[2])
    return f"{res} ({float(r[3]):.1f} s wall, {float(r[4]):.1f} s CPU)" if r[2] == "built" else f"{res} after {float(r[3]):.0f} s"

def pair(g, key):
    """{case-key: {label: row}} with the case key made by key(row)"""
    out = {}
    for r in rows(g):
        out.setdefault(key(r), {})[r[0]] = r
    return out

def cases(g):
    if g == "min":
        k = lambda r: r[1].replace(".lean", "")
        order = None
    elif g in ("wide", "small", "run54"):
        k = lambda r: r[1]
    else:
        k = lambda r: r[1]
    p = pair(g, k)
    print("| case | stock runtime | sealed runtime |\n|---|---|---|")
    for c in sorted(p, key=lambda c: (c.split("-")[0], int(c.split("-")[1]) if c.split("-")[1].isdigit() else 0, c)) if g in ("wide", "small", "run54") else sorted(p):
        print(f"| `{c}` | {fmt(p[c]['stock'])} | {fmt(p[c]['sealed'])} |")

def summary():
    print("| group | cases | runtime | built | longest wall | sum wall | sum CPU |\n|---|---|---|---|---|---|---|")
    for g, modes in (("wide", ("fixpoint", "fuel")), ("small", ("fixpoint", "fuel")), ("run54", ("fixpoint", "fuel")), ("fixtures", (None,)), ("seed", (None,))):
        for mode in modes:
            for lab in ("stock", "sealed"):
                rs = [r for r in rows(g) if r[0] == lab and (mode is None or r[1].endswith("-" + mode))]
                b = [r for r in rs if r[2] == "built"]
                print(f"| {g}{' ' + mode if mode else ''} | {len(rs)} | {lab} | {len(b)} of {len(rs)} | {max(float(r[3]) for r in rs):.1f} s | "
                      f"{sum(float(r[3]) for r in rs):.1f} s | {sum(float(r[4]) for r in rs):.1f} s |")

if __name__ == "__main__":
    if len(sys.argv) > 2 and sys.argv[1] == "cases":
        cases(sys.argv[2])
    else:
        summary()

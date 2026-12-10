#!/usr/bin/env python3
"""Greedy line-and-block reducer for a translation-validation failure of one method.

Usage: python3 -I reduce_tv.py SRC.java METHOD_ID WORK_DIR PATTERN [FIRST_LINE LAST_LINE] [COMPILER]

SRC.java is copied to WORK_DIR/best/<its package path>; lines FIRST_LINE..LAST_LINE (1-based, inclusive; default:
the whole file) are the reducible region. A candidate deletes one line, or one block (a line ending in '{' with its
matching closing line and everything between), or unwraps a block (deletes only its two lines). The candidate is kept
when docs/runs/c2-t1zq/repro.sh builds it and the Tv build log matches PATTERN (a Python regex, DOTALL) for
METHOD_ID. Writes WORK_DIR/best.java after each kept step and stops (exit 3) after REDUCE_SECONDS
(default 540) so that a foreground run can resume from it. Sequential: one compile and one Lean process at a time. Prints each kept step; writes WORK_DIR/best.java.
"""
import os, re, shutil, subprocess, sys, time

start = time.time()
limit = float(os.environ.get("REDUCE_SECONDS", "540"))

src, method, work, pattern = sys.argv[1:5]
first = int(sys.argv[5]) if len(sys.argv) > 5 else 1
last = int(sys.argv[6]) if len(sys.argv) > 6 else None
compiler = sys.argv[7] if len(sys.argv) > 7 else "ecj"
here = os.path.dirname(os.path.abspath(__file__))
repro = os.path.join(here, "repro.sh")
lines = open(src).read().split("\n")
last = last or len(lines)
pre, region, post = lines[:first - 1], lines[first - 1:last], lines[last:]
pkg = next((l.split()[1].rstrip(";") for l in lines if l.startswith("package ")), "")
cls = os.path.basename(src)
rx = re.compile(pattern, re.S)
env = dict(os.environ, ACHATES_NO_REBUILD="1")
tries = 0

def test(body):
    global tries
    tries += 1
    d = os.path.join(work, "try")
    shutil.rmtree(d, ignore_errors=True)
    os.makedirs(os.path.join(d, "src", *pkg.split(".")), exist_ok=True)
    path = os.path.join(d, "src", *pkg.split("."), cls)
    open(path, "w").write("\n".join(pre + body + post))
    p = subprocess.run(["bash", repro, path, method, os.path.join(d, "out"), compiler], stdout=subprocess.PIPE,
                       stderr=subprocess.STDOUT, text=True, env=env)
    log = os.path.join(d, "out", "pkg", "tvbuild.log")
    text = open(log).read() if os.path.exists(log) else ""
    return bool(rx.search(text))

def blocks(body):
    """(start, end) of each line or balanced block, innermost last."""
    out = []
    for i, l in enumerate(body):
        if l.rstrip().endswith("{"):
            depth = 0
            for j in range(i, len(body)):
                depth += body[j].count("{") - body[j].count("}")
                if depth <= 0 and j > i:
                    out.append((i, j))
                    break
        else:
            out.append((i, i))
    return out

assert test(region), "the unreduced source does not show the pattern"
changed = True
while changed:
    changed = False
    pos = 0
    while True:
        # Sweep forward: the first line or block at or after pos, largest first among those starting there.
        cands = [se for se in blocks(region) if se[0] >= pos]
        if not cands:
            break
        s0 = min(se[0] for se in cands)
        kept = False
        for s, e in sorted([se for se in cands if se[0] == s0], key=lambda se: -(se[1] - se[0])):
            for kind in ("delete", "unwrap"):
                if kind == "unwrap" and s == e:
                    continue
                body = region[:s] + region[e + 1:] if kind == "delete" else region[:s] + region[s + 1:e] + region[e + 1:]
                if test(body):
                    print(f"kept {kind} {s + first}-{e + first} ({len(region)} -> {len(body)} lines; try {tries})",
                          flush=True)
                    region = body
                    open(os.path.join(work, "best.java"), "w").write("\n".join(pre + region + post))
                    changed = kept = True
                    break
                if time.time() - start > limit:
                    print(f"time limit after {tries} tries: {len(region)} region lines; rerun on best.java", flush=True)
                    sys.exit(3)
            if kept:
                break
        if not kept:
            pos = s0 + 1
open(os.path.join(work, "best.java"), "w").write("\n".join(pre + region + post))
print(f"done after {tries} tries: {len(region)} region lines", flush=True)

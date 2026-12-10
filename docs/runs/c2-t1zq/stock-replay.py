#!/usr/bin/env python3
"""Build each failing method alone from the generator step's stock class files (C2-T1zq, the covering command's part).

Usage: python3 -I stock-replay.py STOCK_CLASSES_DIR COMPILER WORK_DIR DETAIL.tsv

For every J-own and C row of DETAIL.tsv (group.py's output), once per method id: copies gen/<program>*.class of the
method's program from STOCK_CLASSES_DIR/<compiler>/ into WORK_DIR/<program>/classes, then `achates extract --closure
--entry=<id>`, `achates check`, `achates lean` and docs/runs/c2-t1zq/tvbuild.py (one Lean process at a time, cores
18 and 19). Prints whether the method's theorem stops with the same first line and message there.
"""
import glob, os, re, shutil, subprocess, sys

classes, compiler, work, detail = sys.argv[1:5]
here = os.path.dirname(os.path.abspath(__file__))
root = os.path.dirname(os.path.dirname(os.path.dirname(here)))
achates = os.path.join(root, "bin", "achates")
env = dict(os.environ, ACHATES_NO_REBUILD="1")
rows = [l.rstrip("\n").split("\t") for l in open(detail)][1:]
seen = {}
for unit, rid, line, method, cls, path, kind, dirn, local, callee, checks in rows:
    if cls not in ("J-own", "C") or method in seen:
        continue
    program = method.split("#")[0].split(".")[-1]
    d = os.path.join(work, re.sub(r"[^A-Za-z0-9]", "_", method))
    shutil.rmtree(d, ignore_errors=True)
    os.makedirs(os.path.join(d, "classes", "gen"))
    for f in glob.glob(os.path.join(classes, compiler, "gen", program + "*.class")):
        shutil.copy(f, os.path.join(d, "classes", "gen"))
    steps = [[achates, "extract", f"--compiler={compiler}", "--classpath=classes", "--closure", f"--entry={method}",
              "--out=ir.json"],
             [achates, "check", "--out=m.json", "ir.json"],
             [achates, "lean", "--manifest=m.json", "--out=pkg", "ir.json"],
             ["python3", "-I", os.path.join(here, "tvbuild.py"), "pkg"]]
    for s in steps:
        p = subprocess.run(s, cwd=d, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, env=env)
    log = open(os.path.join(d, "pkg", "tvbuild.log")).read() if os.path.exists(os.path.join(d, "pkg", "tvbuild.log")) else ""
    first = f"achates_tv: {method}: stuck at statement {path} ({kind}), {dirn}"
    msg = (f'join local "{local}" differs from the simulated state' if cls.startswith("J")
           else f"callee has no checked model association\nin callee {callee}")
    i = log.find(first)
    same = i >= 0 and log[i:i + len(first) + len(msg) + 2].endswith(msg) or (i >= 0 and msg in log[i:i + 400])
    n = len(re.findall(r"^error: Tv\.lean:\d+:\d+: achates_tv:", log, re.M))
    methods = len(re.findall(r"^-- tv-method:", open(os.path.join(d, "pkg", "Tv.lean")).read(), re.M)) if os.path.exists(os.path.join(d, "pkg", "Tv.lean")) else 0
    seen[method] = same
    print(f"{method}\t{cls}\tfrom {unit}\talone: {methods} theorems, {n} errors\tsame stop: {'yes' if same else 'NO'}", flush=True)

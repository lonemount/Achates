#!/usr/bin/env python3
# Classifies tracked docs/notes files for the M8-plan removal commit (raw output of closed tasks leaves main).
import os, re, subprocess, sys
root = os.getcwd()
files = subprocess.run(["git", "ls-files", "-z", "docs/notes"], capture_output=True, text=True, check=True).stdout.split("\0")
files = [f for f in files if f]
KEEP_EXT = {"md", "sh", "py", "java", "kt", "kts", "lean", "patch", "diff", "toml", "gradle", "asm", "properties", "init", "awk", "mk", "yaml", "yml", "cfg", "ini", "c", "h", "rs", "s", "S", "html", "css", "sql", "bash", "zsh", "txt-src"}
RAW_EXT = {"log", "gz", "tsv", "out", "err", "time", "exit", "cpu-start", "cpu-end", "stderr", "stdout", "table", "load-before", "load-after", "kinds", "argv", "sha256", "json", "xml", "txt", "pyc", "csv", "trace", "dump", "bin", "zip", "tar", "xz", "bz2", "zst", "jfr", "hprof", "class", "jar", "ndjson", "jsonl", "lst", "list", "exit-code", "pid", "load", "times", "rows", "digest", "digests", "sums", "SUMS"}
def ext(p):
    b = os.path.basename(p)
    return b.rsplit(".", 1)[1] if "." in b else ""
cands, keep_by_ext, other = [], [], []
for f in files:
    e = ext(f)
    if e in KEEP_EXT or (e == "" and os.path.basename(f) in ("SHA256SUMS", "README", "Makefile", "LICENSE")):
        keep_by_ext.append(f)
    elif e in RAW_EXT or e == "":
        cands.append(f)
    else:
        other.append(f)
# Scope 1: references from outside docs/notes and the record files.
r1 = subprocess.run(["git", "grep", "-o", "-h", "-E", r"docs/notes/[A-Za-z0-9_./+-]*", "--", ".", ":!docs/notes/**", ":!docs/decisions.md", ":!plan/archive/**", ":!docs/reviews/**", ":!docs/runs/**", ":!STATUS.md", ":!docs/m7_corpus.md"], capture_output=True, text=True).stdout.split("\n")
R1 = set(x.rstrip(".").rstrip("/") for x in r1 if x.startswith("docs/notes/") and x.rstrip("/") != "docs/notes")
def covered(p, refs):
    parts = p.split("/")
    for i in range(3, len(parts) + 1):
        if "/".join(parts[:i]) in refs:
            return "/".join(parts[:i])
    return None
kept_r1 = {}
for c in cands:
    r = covered(c, R1)
    if r:
        kept_r1[c] = r
# Scope 2: scripts inside docs/notes naming a candidate's basename (read or write), printed for judgment.
scripts = [f for f in keep_by_ext if ext(f) in ("sh", "py", "java", "kt", "kts", "lean")]
by_dir = {}
for c in cands:
    by_dir.setdefault(os.path.dirname(c), []).append(c)
hits = []
for s in scripts:
    try:
        text = open(s, encoding="utf-8", errors="replace").read()
    except Exception:
        continue
    d = os.path.dirname(s)
    # candidates in the same dir or below
    for cd, cl in by_dir.items():
        if cd == d or cd.startswith(d + "/"):
            for c in cl:
                b = os.path.basename(c)
                if len(b) >= 4 and b in text:
                    for line in text.splitlines():
                        if b in line:
                            hits.append((s, c, line.strip()[:160]))
                            break
def size(p):
    try:
        return os.path.getsize(p)
    except OSError:
        return 0
# Refinements after the manual read of the references (decision "M8-plan").
# 1. Stray-extension probe outputs (.command, .environment, .samples, c.*, gate.*, .cpu, .utc, .tools, .tgz) are raw output; the one template (.in) stays.
for o in other:
    if not o.endswith('.in'):
        cands.append(o)
# 2. In docs/notes/kotlin-intrinsics/ the review set M6-T5 reads the files its `reads` file names (*.tsv, census.txt, Intrinsics.javap.txt, m7/); the gate and t0 logs beside them are raw output.
KI = 'docs/notes/kotlin-intrinsics/'
for c in list(kept_r1):
    if c.startswith(KI) and not (c.startswith(KI + 'm7/') or c.endswith('.tsv') or os.path.basename(c) in ('census.txt', 'Intrinsics.javap.txt')):
        del kept_r1[c]
# 3. Files a script under docs/notes reads as an input (scope 2, read positions).
for k in ['docs/notes/m5-t10-data/m5-t3-merge-gate.table', 'docs/notes/m5-t10-data/installs.tsv', 'docs/notes/m5-t10-data/r7/runs.tsv', 'docs/notes/c1-codecache-f1-data/sources.txt', 'docs/notes/m4-s2-checkpoint/gate-loads.txt', 'docs/notes/m4-s2-checkpoint/merges.txt']:
    if k in cands: kept_r1[k] = 'script read'
remove = [c for c in cands if c not in kept_r1]
tot = sum(size(c) for c in remove)
out = open("build/m8plan/classify.out", "w")
print("tracked docs/notes files:", len(files), file=out)
print("kept by extension:", len(keep_by_ext), "bytes", sum(size(f) for f in keep_by_ext), file=out)
print("candidates:", len(cands), "bytes", sum(size(c) for c in cands), file=out)
print("other extensions (judge):", len(other), file=out)
for o in other: print("  OTHER", o, size(o), file=out)
print("scope-1 refs (R1):", len(R1), file=out)
for r in sorted(R1): print("  R1", r, file=out)
print("kept by scope-1:", len(kept_r1), "bytes", sum(size(c) for c in kept_r1), file=out)
for c, r in sorted(kept_r1.items()): print("  KEEP1", c, "<-", r, file=out)
print("scope-2 script hits:", len(hits), file=out)
for s, c, l in hits: print("  HIT2", s, "::", c, "::", l, file=out)
print("remove:", len(remove), "bytes", tot, file=out)
exts = {}
for c in remove: exts[ext(c)] = exts.get(ext(c), 0) + 1
print("remove by ext:", sorted(exts.items(), key=lambda x: -x[1]), file=out)
open("build/m8plan/remove-list.txt", "w").write("\n".join(sorted(remove)) + "\n")
big = sorted(remove, key=size, reverse=True)[:12]
for b in big: print("  BIG", b, size(b), file=out)
dirs = set(os.path.dirname(c) for c in remove)
print("directories touched:", len(dirs), file=out)
over1mb = [c for c in remove if size(c) > 1_000_000]
print("files over 1 MB removed:", len(over1mb), file=out)
open("build/m8plan/keep1-list.txt", "w").write("\n".join(sorted(kept_r1)) + "\n")
out.close()
print("done; see build/m8plan/classify.out")

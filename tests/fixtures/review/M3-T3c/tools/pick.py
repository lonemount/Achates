#!/usr/bin/env python3
"""The gate's rule (M5-t0cost-f2): `pick.py <key prefix> <count>` reads names on standard input, one a line, and prints the <count> of them
whose SHA-256 of <key prefix> followed by the name (UTF-8) is the smallest in unsigned byte order, in the order they came in; every name
when there are no more than <count>. With `--digests <ir dir> <manifest dir>` the names are stems and, for each name printed, the manifest
<manifest dir>/<stem>.manifest.json must hold `"ir_sha256": "<sha256 of <ir dir>/<stem>.ir.json>"` (check 1 of run.sh, one process for all):
a line `FAIL manifest <stem>.manifest.json: ...` for each that does not, then `digests <n> checked, <f> failed`."""
import hashlib
import sys

args = sys.argv[1:]
digests = None
if len(args) == 5 and args[2] == "--digests":
    digests = (args[3], args[4])
    args = args[:2]
if len(args) != 2:
    sys.exit("usage: pick.py <key prefix> <count> [--digests <ir dir> <manifest dir>]")
prefix, count = args[0], int(args[1])
names = [line.rstrip("\n") for line in sys.stdin if line.strip()]
if len(names) > count:
    keep = set(sorted(names, key=lambda n: hashlib.sha256((prefix + n).encode("utf-8")).digest())[:count])
    names = [n for n in names if n in keep]
if digests is None:
    for n in names:
        print(n)
    sys.exit(0)
irs, mans = digests
failed = 0
for stem in names:
    try:
        with open(f"{irs}/{stem}.ir.json", "rb") as f:
            d = hashlib.sha256(f.read()).hexdigest()
    except OSError:
        continue   # an IR document that does not exist fails in run.sh's loop over the names
    with open(f"{mans}/{stem}.manifest.json", encoding="utf-8") as f:
        text = f.read()
    if f'"ir_sha256": "{d}"' not in text:
        print(f"FAIL manifest {stem}.manifest.json: ir_sha256 is not the SHA-256 of {stem}.ir.json ({d})")
        failed += 1
print(f"digests {len(names)} checked, {failed} failed")
sys.exit(1 if failed else 0)

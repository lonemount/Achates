#!/usr/bin/env python3
"""CPU the built models need for the same calls (M4-T11a): what a build option costs the differential's model side.

Usage: modelspeed.py EXE [--calls N] [--seed S]...
For every method of EXE's registry (`EXE --list`) whose parameters are I, J, Z, B, S or C, writes N input lines (the same lines for every EXE
given the same seed: edge values and random ones) and runs `EXE <id>` on them; prints the CPU (user + system) of all those runs, the number of
methods, and the number of calls whose outcome was a timeout-free line. Several EXEs are run in turn and compared.
"""
import json
import os
import random
import re
import subprocess
import sys
import tempfile


def params(mid):
    m = re.search(r"\((.*?)\)", mid)
    out, s = [], m.group(1)
    if "[" in s or "L" in s:
        return None
    return list(s)


def value(t, r):
    if t == "I":
        return r.choice([0, 1, -1, 2147483647, -2147483648, r.randint(-1000, 1000), r.randint(-2**31, 2**31 - 1)])
    if t == "J":
        return str(r.choice([0, 1, -1, 2**63 - 1, -2**63, r.randint(-1000, 1000), r.randint(-2**63, 2**63 - 1)]))
    if t == "Z":
        return r.random() < 0.5
    if t == "B":
        return r.randint(-128, 127)
    if t == "S":
        return r.randint(-32768, 32767)
    if t == "C":
        return r.randint(0, 65535)
    raise ValueError(t)


def main():
    args = sys.argv[1:]
    calls, seed = 2000, 7
    exes = []
    i = 0
    while i < len(args):
        if args[i] == "--calls":
            calls = int(args[i + 1]); i += 2
        elif args[i] == "--seed":
            seed = int(args[i + 1]); i += 2
        else:
            exes.append(args[i]); i += 1
    ids = sorted(l for l in subprocess.run([exes[0], "--list"], capture_output=True, text=True, check=True).stdout.split("\n") if l)
    methods = [(m, params(m)) for m in ids]
    methods = [(m, p) for m, p in methods if p is not None]
    work = tempfile.mkdtemp(dir=os.environ.get("TMPDIR", "."))
    files = []
    for k, (m, p) in enumerate(methods):
        r = random.Random("%s/%d" % (m, seed))
        path = os.path.join(work, "in%d.ndjson" % k)
        with open(path, "w") as f:
            for _ in range(calls):
                f.write(json.dumps({"v": "achates-value/0.1", "args": [value(t, r) for t in p]}) + "\n")
        files.append(path)
    for exe in exes:
        cpu, ok, bad = 0.0, 0, 0
        for (m, p), path in zip(methods, files):
            with open(path) as fin, open(os.devnull, "w") as fout:
                proc = subprocess.Popen([exe, m], stdin=fin, stdout=fout, stderr=subprocess.DEVNULL)
                _, status, ru = os.wait4(proc.pid, 0)
            cpu += ru.ru_utime + ru.ru_stime
            if os.waitstatus_to_exitcode(status) == 0:
                ok += 1
            else:
                bad += 1
        print("%s\tmethods %d\texit0 %d\tother %d\tcpu %.2f s" % (exe, len(methods), ok, bad, cpu))


main()

#!/usr/bin/env python3
# The check of this checkout before Lake or Lean starts here (scripts/lake.sh --check; decision "M8-T5b", round 11): the first command of the file.
import os, subprocess, sys
subprocess.run(["bash", os.path.join(os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))), "scripts/lake.sh"), "--root", os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))), "--check"]).returncode == 0 or sys.exit(1)
"""CPU of `clang -c` on one generated C file under several flag sets (M4-T11a; data for the person's decision, not a form).

Usage: clangflags.py --pkg PKGDIR FUNS.c [--reps N] [FLAGSET ...]
PKGDIR is any directory with a lean-toolchain (elan finds the toolchain's clang from it). FLAGSET is a quoted string of flags replacing '-O3'
(default: the table below). Prints  flags  min cpu_seconds  object_bytes.
"""
import os
import subprocess
import sys
import tempfile

DEFAULT = ["-O3", "-O2", "-O1", "-Os", "-O3 -fno-vectorize -fno-slp-vectorize -fno-unroll-loops", "-O3 -fno-inline-functions", "-O0"]


def main():
    args = sys.argv[1:]
    reps = 1
    if "--reps" in args:
        i = args.index("--reps")
        reps = int(args[i + 1])
        del args[i:i + 2]
    i = args.index("--pkg")
    pkg = args[i + 1]
    del args[i:i + 2]
    src, sets = args[0], args[1:] or DEFAULT
    prefix = subprocess.run(["lean", "--print-prefix"], capture_output=True, text=True, check=True, cwd=pkg).stdout.strip()
    base = ["-I", prefix + "/include", "-fstack-clash-protection", "-ffp-contract=off", "-fdata-sections", "-ffunction-sections", "-fPIC",
            "-fvisibility=hidden", "-Wno-unused-command-line-argument", "--sysroot", prefix, "-nostdinc", "-isystem", prefix + "/include/clang",
            "-DNDEBUG", "-DLEAN_EXPORTING"]
    for flags in sets:
        best = None
        for _ in range(reps):
            out = os.path.join(tempfile.gettempdir(), "clangflags-%d.o" % os.getpid())
            p = subprocess.Popen([prefix + "/bin/clang", "-c", "-o", out, src, *base, *flags.split()], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
            _, status, ru = os.wait4(p.pid, 0)
            cpu = ru.ru_utime + ru.ru_stime
            size = os.path.getsize(out) if os.path.exists(out) else -1
            if os.path.exists(out):
                os.unlink(out)
            best = cpu if best is None else min(best, cpu)
        print("%s\t%.1f\t%d" % (flags, best, size))


main()

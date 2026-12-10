#!/usr/bin/env python3
"""Build a Lake package's modules one at a time (one Lean process at a time) on the given cores.

Usage: python3 -I tvbuild.py PKG_DIR [CORES] [MODULES...]
CORES defaults to 18,19; MODULES to Types Consts Funs Ir Tv. Prints each module's exit, wall seconds and
the peak RSS (KiB) of its process tree, then the achates_tv error lines of the last build.
Exit 0 when every module built, 1 otherwise.
"""
import os, resource, subprocess, sys, time

pkg = sys.argv[1]
cores = sys.argv[2] if len(sys.argv) > 2 else "18,19"
mods = sys.argv[3:] or ["Types", "Consts", "Funs", "Ir", "Tv"]
log = os.path.join(pkg, "tvbuild.log")
ok = True
with open(log, "w") as out:
    for m in mods:
        t = time.time()
        p = subprocess.run(["taskset", "-c", cores, "lake", "build", m], cwd=pkg, stdout=subprocess.PIPE,
                           stderr=subprocess.STDOUT, text=True)
        rss = resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss
        out.write(p.stdout)
        print(f"{m}\texit {p.returncode}\t{time.time() - t:.1f} s\tpeak RSS so far {rss} KiB", flush=True)
        if p.returncode != 0:
            ok = False
            lines = p.stdout.splitlines()
            for i, line in enumerate(lines):
                if "error:" in line and "achates_tv" in line or line.startswith("error: ") and "build failed" not in line:
                    print("\n".join(lines[i:i + 3]))
            break
sys.exit(0 if ok else 1)

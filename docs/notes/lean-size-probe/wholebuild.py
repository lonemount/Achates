#!/usr/bin/env python3
# The check of this checkout before Lake or Lean starts here (scripts/lake.sh --check; decision "M8-T5b", round 11): the first command of the file.
import os, subprocess, sys
subprocess.run(["bash", os.path.join(os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))), "scripts/lake.sh"), "--root", os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))), "--check"]).returncode == 0 or sys.exit(1)
"""CPU of a whole `lake build` of a copy of a generated package (M4-T11a): the number the generator step pays for a unit's build.

Usage: wholebuild.py --src PKGDIR --work WORKDIR [--form FORM] [--leanopts k=v,k=v] [--leancargs "flags"]
WORKDIR must not exist. --leanopts go into the lakefile's `leanOptions` (next to autoImplicit), --leancargs into `moreLeancArgs`; neither is a
change of a generated module, so neither changes a golden. Prints: form, leanopts, leancargs, Funs.c bytes, CPU s (user + system of lake and everything
it ran), wall s. Run on a quiet host, or read the CPU column only.
"""
import argparse
import os
import shutil
import subprocess
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import forms  # noqa: E402

ap = argparse.ArgumentParser()
ap.add_argument("--src", required=True)
ap.add_argument("--work", required=True)
ap.add_argument("--form", default="base")
ap.add_argument("--leanopts", default="")
ap.add_argument("--leancargs", default="")
a = ap.parse_args()
work = os.path.abspath(a.work)
if os.path.exists(work):
    raise SystemExit("wholebuild.py: " + work + " exists")
os.makedirs(work)
for f in os.listdir(a.src):
    if f.endswith(".lean") or f in ("lakefile.toml", "lake-manifest.json", "lean-toolchain"):
        shutil.copy(os.path.join(a.src, f), work)
funs = os.path.join(work, "Funs.lean")
text = open(funs).read()
open(funs, "w").write(forms.apply(a.form, text))
lakefile = os.path.join(work, "lakefile.toml")
lf = open(lakefile).read()
if a.leanopts:
    extra = ", ".join(k.strip() + " = " + v.strip() for k, v in (kv.split("=", 1) for kv in a.leanopts.split(",")))
    lf = lf.replace("leanOptions = { autoImplicit = false }", "leanOptions = { autoImplicit = false, " + extra + " }")
if a.leancargs:
    lf = "moreLeancArgs = [" + ", ".join('"' + x + '"' for x in a.leancargs.split()) + "]\n" + lf
open(lakefile, "w").write(lf)
t0 = time.time()
with open(os.path.join(work, "build.log"), "w") as log:
    p = subprocess.Popen(["lake", "build"], cwd=work, stdout=log, stderr=subprocess.STDOUT)
    _, status, ru = os.wait4(p.pid, 0)
rc = os.waitstatus_to_exitcode(status)
if rc != 0:
    raise SystemExit("wholebuild.py: lake build failed, see " + work + "/build.log")
c = os.path.join(work, ".lake/build/ir/Funs.c")
print("\t".join([a.form, a.leanopts or "-", a.leancargs or "-", str(os.path.getsize(c)), "%.1f" % (ru.ru_utime + ru.ru_stime), "%.1f" % (time.time() - t0)]))

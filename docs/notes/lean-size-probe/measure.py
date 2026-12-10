#!/usr/bin/env python3
# The check of this checkout before Lake or Lean starts here (scripts/lake.sh --check; decision "M8-T5b", round 11): the first command of the file.
import os, subprocess, sys
subprocess.run(["bash", os.path.join(os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))), "scripts/lake.sh"), "--root", os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))), "--check"]).returncode == 0 or sys.exit(1)
"""Measure the build of one generated package in a form (M4-T11a, docs/notes/lean-size-probe.md).

Usage: measure.py --lean LEANDIR --src PKGDIR --work WORKDIR --form FORM [--reps N] [--profile] [--rest] [--tag TAG] [--leanargs "-D..."]

PKGDIR is a package written by `achates diff --generated` (Types, Consts, Funs, Bridge, Main). WORKDIR must not exist: the
package is copied there, Funs.lean is rewritten into FORM (forms.py), and each step of `lake build` is run by hand, one at a
time, with the command lake runs (`lake build -v`), so that the CPU of each step is the step's own. Prints one TSV line:

  form  tag  funs_bytes  funs_c_bytes  lean_funs_cpu  clang_funs_cpu  [lean_rest_cpu clang_rest_cpu]  total_cpu

CPU is user + system seconds of the step and its children (wait4), the smallest of --reps runs. --rest adds Types, Consts,
Bridge and Main (the part that no form of Funs changes), --profile prints Lean's cumulative profile of the elaboration of Funs.
"""
import argparse
import json
import os
import shutil
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import forms  # noqa: E402


def run(cmd, env=None, cwd=None, out=None):
    """Runs cmd; returns (cpu seconds, wall seconds, returncode)."""
    t0 = time.time()
    with open(out, "w") if out else open(os.devnull, "w") as o:
        p = subprocess.Popen(cmd, env=env, cwd=cwd, stdout=o, stderr=subprocess.STDOUT)
        _, status, ru = os.wait4(p.pid, 0)
    rc = os.waitstatus_to_exitcode(status)
    return ru.ru_utime + ru.ru_stime, time.time() - t0, rc


def toolchain(cwd):
    """The toolchain of the package (elan reads lean-toolchain in cwd)."""
    return subprocess.run(["lean", "--print-prefix"], capture_output=True, text=True, check=True, cwd=cwd).stdout.strip()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--lean", required=True)
    ap.add_argument("--src", required=True)
    ap.add_argument("--work", required=True)
    ap.add_argument("--form", default="base")
    ap.add_argument("--reps", type=int, default=2)
    ap.add_argument("--profile", action="store_true")
    ap.add_argument("--rest", action="store_true")
    ap.add_argument("--tag", default="")
    ap.add_argument("--leanargs", default="", help="extra arguments of every `lean` step, blank-separated (for example -Ddebug.skipKernelTC=true)")
    a = ap.parse_args()

    leanlib = os.path.join(os.path.abspath(a.lean), ".lake/build/lib/lean")
    work = os.path.abspath(a.work)
    if os.path.exists(work):
        raise SystemExit("measure.py: " + work + " exists")
    os.makedirs(work)
    for f in os.listdir(a.src):
        if f.endswith(".lean") or f in ("lakefile.toml", "lake-manifest.json", "lean-toolchain"):
            shutil.copy(os.path.join(a.src, f), work)
    funs = os.path.join(work, "Funs.lean")
    with open(funs) as f:
        text = f.read()
    with open(funs, "w") as f:
        f.write(forms.apply(a.form, text))
    funs_bytes = os.path.getsize(funs)
    prefix = toolchain(work)
    lib = os.path.join(work, ".lake/build/lib/lean")
    ir = os.path.join(work, ".lake/build/ir")
    os.makedirs(lib)
    os.makedirs(ir)
    env = dict(os.environ, LEAN_PATH=leanlib + ":" + lib)
    clang_flags = ["-I", prefix + "/include", "-fstack-clash-protection", "-ffp-contract=off", "-fdata-sections", "-ffunction-sections",
                   "-fPIC", "-fvisibility=hidden", "-Wno-unused-command-line-argument", "--sysroot", prefix, "-nostdinc",
                   "-isystem", prefix + "/include/clang", "-O3", "-DNDEBUG", "-DLEAN_EXPORTING"]

    exec_arts = {}
    for d, _, fs in os.walk(os.path.join(leanlib, "AchatesExec")):
        for f in fs:
            if f.endswith(".olean"):
                rel = os.path.relpath(os.path.join(d, f), leanlib)
                exec_arts[rel[: -len(".olean")].replace(os.sep, ".")] = [[os.path.join(d, f)]]
    exec_arts["AchatesExec"] = [[os.path.join(leanlib, "AchatesExec.olean")]]

    def setup(mod):
        """The module setup that lake writes (`lake build -v`): the package name makes the C names `lp_gen_...`, so Funs.c has lake's size."""
        arts = dict(exec_arts)
        for m in ("Types", "Consts", "Funs", "Bridge"):
            arts[m] = [[os.path.join(lib, m + ".olean")]]
        path = os.path.join(ir, mod + ".setup.json")
        with open(path, "w") as f:
            json.dump({"plugins": [], "package": "gen", "options": {"autoImplicit": False}, "name": mod, "isModule": False,
                       "importArts": arts, "dynlibs": []}, f)
        return path

    def lean_step(mod, extra=()):
        cmd = ["lean", *extra, *a.leanargs.split(), os.path.join(work, mod + ".lean"), "-o", os.path.join(lib, mod + ".olean"),
               "-i", os.path.join(lib, mod + ".ilean"), "-c", os.path.join(ir, mod + ".c"), "--setup", setup(mod)]
        return run(cmd, env=env, cwd=work, out=os.path.join(work, mod + ".lean.log"))

    def clang_step(mod):
        cmd = [prefix + "/bin/clang", "-c", "-o", os.path.join(ir, mod + ".c.o.export"), os.path.join(ir, mod + ".c"), *clang_flags]
        return run(cmd, env=env, cwd=work, out=os.path.join(work, mod + ".clang.log"))

    def best(step, mod):
        runs = []
        for _ in range(a.reps):
            cpu, wall, rc = step(mod)
            if rc != 0:
                raise SystemExit("measure.py: " + mod + " failed (rc " + str(rc) + "), see " + work + "/" + mod + ".*.log")
            runs.append(cpu)
        return min(runs), runs

    # Types and Consts are tiny and Funs imports them
    for m in ("Types", "Consts"):
        cpu, _, rc = lean_step(m)
        if rc != 0:
            raise SystemExit("measure.py: " + m + " failed")
    lean_cpu, lean_runs = best(lean_step, "Funs")
    funs_c = os.path.getsize(os.path.join(ir, "Funs.c"))
    clang_cpu, clang_runs = best(clang_step, "Funs")
    if a.profile:
        run_cpu, wall, rc = lean_step("Funs", ["-Dprofiler=true", "-Dprofiler.threshold=1000000"])
        with open(os.path.join(work, "Funs.lean.log")) as f:
            sys.stderr.write(f.read())
    row = [a.form, a.tag, str(funs_bytes), str(funs_c), "%.1f" % lean_cpu, "%.1f" % clang_cpu]
    total = lean_cpu + clang_cpu
    if a.rest:
        rest_lean = rest_clang = 0.0
        for m in ("Bridge", "Main"):
            c, runs = best(lean_step, m)
            rest_lean += c
            c, runs = best(clang_step, m)
            rest_clang += c
        row += ["%.1f" % rest_lean, "%.1f" % rest_clang]
        total += rest_lean + rest_clang
    row.append("%.1f" % total)
    row.append("lean:" + ",".join("%.1f" % c for c in lean_runs) + " clang:" + ",".join("%.1f" % c for c in clang_runs))
    print("\t".join(row))


main()

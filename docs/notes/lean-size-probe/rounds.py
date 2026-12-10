#!/usr/bin/env python3
# The check of this checkout before Lake or Lean starts here (scripts/lake.sh --check; decision "M8-T5b", round 11): the first command of the file.
import os, subprocess, sys
subprocess.run(["bash", os.path.join(os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))), "scripts/lake.sh"), "--root", os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))), "--check"]).returncode == 0 or sys.exit(1)
"""Interleaved measurement of several forms of one package (M4-T11a): the numbers that the note's tables quote.

Usage: rounds.py --lean LEANDIR --src PKGDIR --work WORKDIR --rounds N [--leanargs=-D...] FORM [FORM ...]

One reading of CPU time moves by 10 % with the load of the host (other sessions share the two cores of quota), more than most forms differ. So:
every FORM gets its own copy of the package (Funs.lean rewritten, Types and Consts built), and then, N times, each copy in turn has the `lean` step of Funs and
the `clang -O3` step of the C it wrote run once. The smallest reading of each is printed, with the SHA-256 prefix of the C, because forms whose C is the same
file need no clang reading of their own: it is the same file (the clang CPU printed for them is the smallest of all their readings and is only an echo).
WORKDIR must not exist. Output: form, Funs.lean bytes, Funs.c bytes, Funs.c sha, min lean CPU, min clang CPU, all readings.
"""
import argparse
import hashlib
import json
import os
import shutil
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import forms  # noqa: E402


def cpu_run(cmd, env, cwd, log):
    with open(log, "w") as o:
        p = subprocess.Popen(cmd, env=env, cwd=cwd, stdout=o, stderr=subprocess.STDOUT)
        _, status, ru = os.wait4(p.pid, 0)
    rc = os.waitstatus_to_exitcode(status)
    if rc != 0:
        raise SystemExit("rounds.py: " + " ".join(cmd[:3]) + " failed (rc %d), see %s" % (rc, log))
    return ru.ru_utime + ru.ru_stime


class Copy:
    def __init__(self, a, form, prefix, leanlib, exec_arts):
        self.form = form
        self.dir = os.path.join(os.path.abspath(a.work), form.replace("+", "_"))
        os.makedirs(self.dir)
        for f in os.listdir(a.src):
            if f.endswith(".lean") or f in ("lakefile.toml", "lake-manifest.json", "lean-toolchain"):
                shutil.copy(os.path.join(a.src, f), self.dir)
        funs = os.path.join(self.dir, "Funs.lean")
        with open(funs) as f:
            text = f.read()
        with open(funs, "w") as f:
            f.write(forms.apply(form, text))
        self.funs_bytes = os.path.getsize(funs)
        self.lib = os.path.join(self.dir, ".lake/build/lib/lean")
        self.ir = os.path.join(self.dir, ".lake/build/ir")
        os.makedirs(self.lib)
        os.makedirs(self.ir)
        self.env = dict(os.environ, LEAN_PATH=leanlib + ":" + self.lib)
        self.extra = a.leanargs.split()
        self.prefix = prefix
        self.exec_arts = exec_arts
        for m in ("Types", "Consts"):
            self.lean(m)
        self.lean_cpu, self.clang_cpu = [], []
        self.csha = None

    def setup(self, mod):
        arts = dict(self.exec_arts)
        for m in ("Types", "Consts", "Funs", "Bridge"):
            arts[m] = [[os.path.join(self.lib, m + ".olean")]]
        path = os.path.join(self.ir, mod + ".setup.json")
        with open(path, "w") as f:
            json.dump({"plugins": [], "package": "gen", "options": {"autoImplicit": False}, "name": mod, "isModule": False, "importArts": arts,
                       "dynlibs": []}, f)
        return path

    def lean(self, mod):
        cmd = ["lean", *self.extra, os.path.join(self.dir, mod + ".lean"), "-o", os.path.join(self.lib, mod + ".olean"), "-i",
               os.path.join(self.lib, mod + ".ilean"), "-c", os.path.join(self.ir, mod + ".c"), "--setup", self.setup(mod)]
        return cpu_run(cmd, self.env, self.dir, os.path.join(self.dir, mod + ".lean.log"))

    def clang(self, mod, flags):
        p = self.prefix
        cmd = [p + "/bin/clang", "-c", "-o", os.path.join(self.ir, mod + ".c.o.export"), os.path.join(self.ir, mod + ".c"), "-I", p + "/include",
               "-fstack-clash-protection", "-ffp-contract=off", "-fdata-sections", "-ffunction-sections", "-fPIC", "-fvisibility=hidden",
               "-Wno-unused-command-line-argument", "--sysroot", p, "-nostdinc", "-isystem", p + "/include/clang", "-DNDEBUG", "-DLEAN_EXPORTING",
               *flags.split()]
        return cpu_run(cmd, self.env, self.dir, os.path.join(self.dir, mod + ".clang.log"))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--lean", required=True)
    ap.add_argument("--src", required=True)
    ap.add_argument("--work", required=True)
    ap.add_argument("--rounds", type=int, default=3)
    ap.add_argument("--leanargs", default="")
    ap.add_argument("--clangflags", default="-O3")
    ap.add_argument("forms", nargs="+")
    a = ap.parse_args()
    leanlib = os.path.join(os.path.abspath(a.lean), ".lake/build/lib/lean")
    if os.path.exists(a.work):
        raise SystemExit("rounds.py: " + a.work + " exists")
    os.makedirs(a.work)
    exec_arts = {}
    for d, _, fs in os.walk(os.path.join(leanlib, "AchatesExec")):
        for f in fs:
            if f.endswith(".olean"):
                rel = os.path.relpath(os.path.join(d, f), leanlib)
                exec_arts[rel[: -len(".olean")].replace(os.sep, ".")] = [[os.path.join(d, f)]]
    exec_arts["AchatesExec"] = [[os.path.join(leanlib, "AchatesExec.olean")]]
    probe = os.path.abspath(a.src)
    prefix = subprocess.run(["lean", "--print-prefix"], capture_output=True, text=True, check=True, cwd=probe).stdout.strip()
    copies = [Copy(a, f, prefix, leanlib, exec_arts) for f in a.forms]
    for r in range(a.rounds):
        for c in copies:
            c.lean_cpu.append(c.lean("Funs"))
            with open(os.path.join(c.ir, "Funs.c"), "rb") as f:
                sha = hashlib.sha256(f.read()).hexdigest()[:10]
            if c.csha is not None and c.csha != sha:
                raise SystemExit("rounds.py: the C of " + c.form + " changed between rounds")
            c.csha = sha
        done = {}
        for c in copies:
            if c.csha in done:                  # the same file as an earlier copy of this round: one reading is enough, it is echoed
                c.clang_cpu.append(done[c.csha])
                continue
            t = c.clang("Funs", a.clangflags)
            done[c.csha] = t
            c.clang_cpu.append(t)
    print("form\tFuns.lean bytes\tFuns.c bytes\tFuns.c sha\tmin lean CPU s\tmin clang CPU s\treadings")
    for c in copies:
        cbytes = os.path.getsize(os.path.join(c.ir, "Funs.c"))
        print("\t".join([c.form, str(c.funs_bytes), str(cbytes), c.csha, "%.1f" % min(c.lean_cpu), "%.1f" % min(c.clang_cpu),
                         "lean " + ",".join("%.1f" % x for x in c.lean_cpu) + " clang " + ",".join("%.1f" % x for x in c.clang_cpu)]))


main()

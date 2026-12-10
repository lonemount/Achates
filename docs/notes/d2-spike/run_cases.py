#!/usr/bin/env python3
# The check of this checkout before Lake or Lean starts here (scripts/lake.sh --check; decision "M8-T5b", round 11): the first command of the file.
import os, subprocess, sys
subprocess.run(["bash", os.path.join(os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))), "scripts/lake.sh"), "--root", os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))), "--check"]).returncode == 0 or sys.exit(1)
"""The driver of the D2 spike (docs/notes/d2-spike.md): builds generated Lake packages, one after the other, against a chosen
copy of the Lean runtime (`lean/` of a checkout), and says for each one what came of it.

  run_cases.py packages  --pkgs DIR [--only REGEX] --runtime LEANDIR --label L [--timeout S] --out TSV
      DIR holds one package per directory: the Lean files only (Types, Consts, Funs, Bridge, Main). A copy goes to
      build/d2spike/work/L/<name>, with the lakefile of the generated packages (LeanScratch) and the path of LEANDIR.
      The unit of a case is `lake build` as `ScaleFlowTest` timed it: Lean, the C compiler and the link.
  run_cases.py files     --files F.lean... --runtime LEANDIR [--timeout S] --out TSV
      Elaborates single files with `lean` against LEANDIR's build (the minimal examples of docs/notes/emitter-m2.md, item 3).
  run_cases.py speed     --pkgs DIR --runtime LEANDIR --label L --iterations N --out TSV
      Builds `loop-0-fixpoint` and `loop-0-fuel` and times the counting loop of N iterations, best of five, process start included.

Every Lean process runs with `-M 3500` (a cap of 3.5 GB, so that a runaway case ends as the kernel's own
"excessive memory consumption" and not as the host's out-of-memory kill). Wall seconds are of the whole case; CPU seconds are the
user and system time of the case's processes (less sensitive to the load of the host). A case ends at --timeout wall seconds
(default 150, as in ScaleFlowTest), its process group killed.
"""
import argparse, os, re, resource, shutil, signal, subprocess, sys, time

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", ".."))
LAKEFILE = """name = "gen"
defaultTargets = ["main"]
leanOptions = {{ autoImplicit = false }}

[[require]]
name = "Achates"
path = "{lean}"

[[lean_lib]]
name = "Gen"
roots = ["Types", "Consts", "Funs", "Bridge"]
moreLeanArgs = ["-M", "{mem}"]

[[lean_exe]]
name = "main"
root = "Main"
moreLeanArgs = ["-M", "{mem}"]
"""
MEM = os.environ.get("LEANMEM", "3500")


def cpu():
    r = resource.getrusage(resource.RUSAGE_CHILDREN)
    return r.ru_utime + r.ru_stime


def run(cmd, cwd, timeout, env=None, stdin=None):
    """-> (exit code or 'timeout', output, wall seconds, cpu seconds)"""
    t0, c0 = time.time(), cpu()
    p = subprocess.Popen(cmd, cwd=cwd, env=env, stdin=subprocess.PIPE if stdin is not None else None, stdout=subprocess.PIPE,
                         stderr=subprocess.STDOUT, text=True, start_new_session=True)
    try:
        out, _ = p.communicate(stdin, timeout=timeout)
        code = p.returncode
    except subprocess.TimeoutExpired:
        os.killpg(p.pid, signal.SIGKILL)
        out, _ = p.communicate()
        code = "timeout"
    return code, out, time.time() - t0, cpu() - c0


def classify(code, out):
    """built | kernel-memory | kernel-recursion | timeout | killed | error:<first line>"""
    if code == "timeout":
        return "timeout"
    low = out.lower()
    if code == 0 and "warning" not in low and "error" not in low:
        return "built"
    if "excessive memory" in low:
        return "kernel-memory"
    if "deep recursion" in low:
        return "kernel-recursion"
    if code in (-9, 137):
        return "killed"
    first = next((l for l in out.splitlines() if "error" in l.lower() or "warning" in l.lower()), out.strip().splitlines()[-1] if out.strip() else "")
    return "error: " + first[:160]


def load():
    return open("/proc/loadavg").read().split()[0]


def prepare(pkg, work, runtime):
    if os.path.isdir(work):
        shutil.rmtree(work)
    os.makedirs(work)
    for f in os.listdir(pkg):
        if f.endswith(".lean"):
            shutil.copy(os.path.join(pkg, f), work)
    shutil.copy(os.path.join(runtime, "lean-toolchain"), work)
    open(os.path.join(work, "lakefile.toml"), "w").write(LAKEFILE.format(lean=os.path.abspath(runtime), mem=MEM))


def packages(a):
    names = sorted(d for d in os.listdir(a.pkgs) if os.path.isdir(os.path.join(a.pkgs, d)) and (not a.only or re.search(a.only, d)))
    rows = []
    out = open(a.out, "a")
    for n in names:
        work = os.path.join(ROOT, "build/d2spike/work", a.label, n)
        prepare(os.path.join(a.pkgs, n), work, a.runtime)
        l0 = load()
        code, text, wall, cpus = run(["lake", "build"], work, a.timeout)
        res = classify(code, text)
        line = f"{a.label}\t{n}\t{res}\t{wall:.1f}\t{cpus:.1f}\t{l0}"
        print(line, flush=True)
        out.write(line + "\n")
        out.flush()
        if res not in ("built", "timeout", "kernel-memory", "kernel-recursion", "killed"):
            sys.stderr.write(text[-1500:] + "\n")
        shutil.rmtree(os.path.join(work, ".lake"), ignore_errors=True) if a.clean else None


def files(a):
    lp = subprocess.run(["lake", "env", "printenv", "LEAN_PATH"], cwd=a.runtime, capture_output=True, text=True).stdout.strip()
    env = dict(os.environ, LEAN_PATH=lp)
    out = open(a.out, "a")
    for f in a.files:
        code, text, wall, cpus = run(["lean", "-M", MEM, os.path.abspath(f)], a.runtime, a.timeout, env)
        res = classify(code, text)
        line = f"{a.label}\t{os.path.basename(f)}\t{res}\t{wall:.1f}\t{cpus:.1f}\t{load()}"
        print(line, flush=True)
        out.write(line + "\n")
        out.flush()


def speed(a):
    out = open(a.out, "a")
    for n in ("loop-0-fixpoint", "loop-0-fuel"):
        work = os.path.join(ROOT, "build/d2spike/work", a.label, n)
        prepare(os.path.join(a.pkgs, n), work, a.runtime)
        code, text, wall, cpus = run(["lake", "build"], work, a.timeout)
        if code != 0:
            print(n, "does not build:", text[-500:])
            continue
        best = None
        line_in = '{"v":"achates-value/0.1","args":[%d]}\n' % a.iterations
        for _ in range(5):
            c, o, w, _c = run([os.path.join(work, ".lake/build/bin/main"), "p.A#sum(I)I"], work, 120, stdin=line_in)
            if c != 0:
                print(n, "run failed", c, o[-300:])
                break
            best = w if best is None else min(best, w)
        if best is not None:
            ns = best * 1e9 / a.iterations
            line = f"{a.label}\t{n}\t{a.iterations}\t{best:.3f}\t{ns:.0f}"
            print(line, flush=True)
            out.write(line + "\n")


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("mode", choices=["packages", "files", "speed"])
    ap.add_argument("--pkgs")
    ap.add_argument("--only")
    ap.add_argument("--runtime", required=True)
    ap.add_argument("--label", default="x")
    ap.add_argument("--timeout", type=int, default=150)
    ap.add_argument("--out", required=True)
    ap.add_argument("--files", nargs="*")
    ap.add_argument("--iterations", type=int, default=3000000)
    ap.add_argument("--clean", action="store_true", help="delete the package's .lake after the case (disk)")
    a = ap.parse_args()
    {"packages": packages, "files": files, "speed": speed}[a.mode](a)

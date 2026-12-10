#!/usr/bin/env python3
# probe.py: decision "C2-T1ze"'s probes, run from this worktree's root with C2-T1n's install and library at 8172e4970
# copied into build/t1n (a checkout's shape: bin/achates, lean/ with its built tree, frontend/cli/build/install).
#   probe.py make <name> cycle <members> <params> <stmts|chain> <size>   a call cycle and its caller (gen_cycle.py)
#   probe.py make <name> live <L> <K> <mode>                              F3's loop and its caller (review/C2-T1w's gen_live.py)
#   probe.py measure <name>                                               its Types Consts Funs Ir, then each Tv command counted
# make: javac -g, extract (every method an entry), check (every method ACCEPTED), lean, then the reviewer's counter
# (tools/count.py) and the validation's numerator 512 J + 4,096 N + Q + 8 P + 64 A (decision "C2-T1zd"), against 8,388,608.
# measure: C2-T1n's measure_tv wrapper (withHeartbeats, Elab.async off) around every achates_tv_ command and theorem, and
# its check that no block member's eq_def is in the environment; it prints the largest displayed count.
import json, re, runpy, subprocess, sys
from pathlib import Path
root = Path.cwd(); t1n = root / "build/t1n"; base = root / "build/t1ze/probes"; review = root / "tests/fixtures/review/C2-T1w"
ach = str(t1n / "bin/achates")
def run(cmd, log):
    with open(log, "w") as out: subprocess.run([str(c) for c in cmd], stdout=out, stderr=subprocess.STDOUT, check=True)
def make(name, kind, args):
    d = base / name; (d / "classes").mkdir(parents=True, exist_ok=True); cls = name.replace("-", "_")
    src = d / (cls + ".java")
    if kind == "cycle":
        ids = subprocess.check_output(["python3", root / "docs/notes/c2-t1ze/gen_cycle.py", cls, *args, src], text=True).split()
    else:
        L, K, mode = args
        subprocess.run(["python3", review / "tools/gen_live.py", cls, L, K, src, mode], check=True)
        src.write_text(src.read_text().rstrip().removesuffix("}") + "    public static int caller(int n) { return run(n); }\n}\n")
        ids = [cls + "#run(I)I", cls + "#caller(I)I"]
    run(["javac", "-g", "-d", d / "classes", src], d / "javac.log")
    run([ach, "extract", "--compiler", "javac", "--classpath", d / "classes", *[x for i in ids for x in ("--entry", i)],
               "--out", d / "program.ir.json"], d / "extract.log")
    run([ach, "check", "--out", d / "manifest.json", d / "program.ir.json"], d / "check.log")
    acc = {m["id"] for m in json.loads((d / "manifest.json").read_text())["methods"] if m["status"] == "ACCEPTED"}
    assert acc >= set(ids), ("not accepted", set(ids) - acc)
    run([ach, "lean", "--lean-dir=" + str(t1n / "lean"), "--manifest=" + str(d / "manifest.json"), "--out=" + str(d / "pkg"), d / "program.ir.json"], d / "emit.log")
    counts = subprocess.check_output(["python3", review / "tools/count.py", d / "pkg/Funs.lean"], text=True)
    (d / "counts.log").write_text(counts)
    tv = (d / "pkg/Tv.lean").read_text()
    for line in counts.strip().splitlines():
        v = dict(re.findall(r"(\w+)=([\d.]+)", line))
        num = 512 * int(v["J"]) + 4096 * int(v["N"]) + int(v["Q"]) + 8 * int(v["P"]) + 64 * int(v["A"])
        print(name, line.split()[0], "J=%s N=%s Q=%s P=%s A=%s" % (v["J"], v["N"], v["Q"], v["P"], v["A"]),
              "validation=%d (%.4f)" % (num, num / 8388608), "theorems=%d" % len(re.findall(r"^theorem ", tv, re.M)),
              "call.component=%d" % tv.count("call.component"), flush=True)
def measure(name):
    d = base / name; pkg = d / "pkg"
    run(["bash", "scripts/lake.sh", "--root", t1n, "-C", pkg, "build", "Types", "Consts", "Funs", "Ir"], d / "build.log")
    sys.argv = ["measure-production.py", str(d)]
    runpy.run_path(str(root / "docs/notes/c2-t1ze/measure-production.py"), run_name="__main__")
    log = d / "measure.log"
    r = subprocess.run(["bash", "scripts/lake.sh", "--root", t1n, "-C", pkg, "env", "lean", "MeasuredTv.lean"],
                       stdout=open(log, "w"), stderr=subprocess.STDOUT)
    text = log.read_text(); hb = [(int(h), l) for l, h in re.findall(r"BOUND (\S+) raw_hb=(\d+)", text)]
    errs = [l for l in text.splitlines() if "error" in l][:3]
    top = max(hb) if hb else (0, "-")
    print(name, "rc=%d" % r.returncode, "commands=%d" % len(hb), "largest=%d (%s)" % (top[0] // 1000, top[1]),
          "theorems:", " ".join("%s=%d" % (l.split(".")[-2] if l.endswith(".tv") else l, h // 1000) for h, l in sorted(hb) if l.endswith(".tv")),
          ("errors: " + " | ".join(e[:200] for e in errs)) if errs else "", flush=True)
if sys.argv[1] == "make": make(sys.argv[2], sys.argv[3], sys.argv[4:])
else: measure(sys.argv[2])

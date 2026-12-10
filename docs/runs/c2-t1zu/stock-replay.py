#!/usr/bin/env python3
"""Build a method alone from the generator step's own class files with the stock commands, and compare its IR and
model with the stock unit's and the covering document's packages (C2-T1zu, the covering command's part of (b)).

Usage: python3 -I stock-replay.py GEN_DIR RUN_DIR WORK_DIR COMPILERS METHOD_ID [METHOD_ID...]

GEN_DIR is the generator step's output (classes/<compiler>/gen/*.class, lean/<compiler>/<unit>/ the whole units'
packages); RUN_DIR the covering run (packages/<compiler>/<doc>/); COMPILERS a comma list. For each compiler and
method: copies gen/<program>*.class into WORK_DIR/<compiler>/<method>/classes, runs `achates extract --closure
--entry=<id>`, `achates check`, `achates lean` and docs/runs/c2-t1zq/tvbuild.py (one Lean process at a time), and
prints every achates_tv error of the build. Then, for the method and each method of its closure, it says whether its
IR (the method's object in .achates-ir.json) and its model (the blocks of Funs.lean whose comment names it, without the file's
last newline) are the same, byte for byte, in the single-method package, in the stock unit that holds the program and in the covering
document that holds the method. Reads GEN_DIR and RUN_DIR only.
"""
import glob, json, os, re, shutil, subprocess, sys

gen, run, work, comps = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4].split(",")
methods = sys.argv[5:]
here = os.path.dirname(os.path.abspath(__file__))
root = os.path.dirname(os.path.dirname(os.path.dirname(here)))
achates = os.path.join(root, "bin", "achates")
tvbuild = os.path.join(os.path.dirname(here), "c2-t1zq", "tvbuild.py")
env = dict(os.environ, ACHATES_NO_REBUILD="1")
ERR = re.compile(r"^error: Tv\.lean:\d+:\d+: achates_tv: (.*)$")


def holder(dirs, method):
    """The first package directory whose .achates-generated-unit lists the method."""
    line = f"method\t{method}\t"
    for d in dirs:
        f = os.path.join(d, ".achates-generated-unit")
        if os.path.exists(f) and line in open(f).read():
            return d
    return None


def ir_of(path):
    return {m["id"]: json.dumps(m, sort_keys=True) for m in json.load(open(path))["methods"]}


def model_of(funs, method):
    blocks = open(funs).read().split("\n\n")
    return "\n\n".join(b.strip("\n") for b in blocks if re.search(r"^-- " + re.escape(method) + r"( |$)", b, re.M))


for comp in comps:
    stock_units = sorted(glob.glob(os.path.join(gen, "lean", comp, "c*")))
    cover_docs = sorted(glob.glob(os.path.join(run, "packages", comp, "d*")))
    for method in methods:
        program = method.split("#")[0].split(".")[-1]
        d = os.path.join(work, comp, re.sub(r"[^A-Za-z0-9]", "_", method))
        shutil.rmtree(d, ignore_errors=True)
        os.makedirs(os.path.join(d, "classes", "gen"))
        for f in glob.glob(os.path.join(gen, "classes", comp, "gen", program + "*.class")):
            shutil.copy(f, os.path.join(d, "classes", "gen"))
        steps = [[achates, "extract", f"--compiler={comp}", "--classpath=classes", "--closure", f"--entry={method}",
                  "--out=ir.json"],
                 [achates, "check", "--out=m.json", "ir.json"],
                 [achates, "lean", "--manifest=m.json", "--out=pkg", "ir.json"],
                 ["python3", "-I", tvbuild, "pkg"]]
        timing = ""
        for s in steps:
            p = subprocess.run(s, cwd=d, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, env=env)
            if s[0] == "python3":
                timing = " ".join(l.split("\t")[0] + ":" + l.split("\t")[1].split()[1] + "," + l.split("\t")[2]
                                  for l in p.stdout.split("\n") if l.startswith(("Types\t", "Consts\t", "Funs\t",
                                                                                  "Ir\t", "Tv\t")))
        log = os.path.join(d, "pkg", "tvbuild.log")
        text = open(log).read().split("\n") if os.path.exists(log) else []
        errs = []
        for i, l in enumerate(text):
            m = ERR.match(l)
            if m:
                rest = []
                for x in text[i + 1:]:
                    if x.startswith(("error:", "Some required targets")):
                        break
                    rest.append(x)
                errs.append(" / ".join([m.group(1)] + rest))
        alone_ir = ir_of(os.path.join(d, "ir.json")) if os.path.exists(os.path.join(d, "ir.json")) else {}
        print(f"== {comp} {method}: alone, {len(alone_ir)} methods in the closure; build {timing or 'none'}")
        for e in errs:
            print(f"   error: {e}")
        if not errs:
            print("   no achates_tv error")
        unit = holder(stock_units, method)
        doc = holder(cover_docs, method)
        others = {"stock unit " + os.path.basename(unit or "-"): unit, "covering document " + os.path.basename(doc or "-"): doc}
        funs_alone = os.path.join(d, "pkg", "Funs.lean")
        for mid in sorted(alone_ir):
            for name, pd in others.items():
                if not pd:
                    print(f"   {mid}: {name}: not found")
                    continue
                ir_same = ir_of(os.path.join(pd, ".achates-ir.json")).get(mid) == alone_ir[mid]
                model_same = model_of(os.path.join(pd, "Funs.lean"), mid) == model_of(funs_alone, mid) != ""
                print(f"   {mid}: {name}: IR {'same' if ir_same else 'DIFFERS'}, model {'same' if model_same else 'DIFFERS'}")
        sys.stdout.flush()

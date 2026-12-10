#!/usr/bin/env python3
"""Round 3: marker helpers in a recursive component with their own method (a Kotlin function with a default argument that calls
itself through its `$default` helper), which no golden and no unit has. The document rv.R: `down(II)I` and
`down$default(IIILjava/lang/Object;)I` (scalar), `wr([III)V` and `wr$default([IIIILjava/lang/Object;)V` (the method writes its
array parameter), and a caller of each helper outside its component (`useDown`, `useWr`). Checked: both helpers have their line
`achates_tv_helper` and no record or theorem; the package as `achates lean` writes it (default options) raises no error and its
four theorems close with the standard axioms; with each helper's default value planted in Funs.lean (`let p1 := 1#32` written 2,
`let p2 := 9#32` written 8) the four theorems fail at their own lines and the relational helper's command fails at its line (a
scalar helper's command adds nothing; since C2-T1n a failing method's directional lines, `achates_tv_reference_direction`, may
fail with it, and the helper lines are counted by the command's whole name: `achates_tv_helper_scope` and
`achates_tv_helper_order_*` are preparation lines). Usage: rec.py <repo root> <out dir>; exit 0 when all hold."""
import json, pathlib, re, shutil, subprocess, sys

root, out = pathlib.Path(sys.argv[1]).resolve(), pathlib.Path(sys.argv[2])
out.mkdir(parents=True, exist_ok=True)


def ld(n): return {"k": "load", "place": {"k": "local", "name": n}}
def c(t, v): return {"k": "const", "type": t, "value": str(v)}
def bi(op, a, b): return {"k": "binop", "op": op, "left": a, "right": b}
def asg(x, e): return {"k": "assign", "local": x, "value": e}
def ret(e): return {"k": "return", "value": e}
def retv(): return {"k": "return"}
def elem(a, i): return {"k": "elem", "array": {"k": "local", "name": a}, "index": i}
def ldp(p): return {"k": "load", "place": p}
def store(p, v): return {"k": "store", "place": p, "value": v}
def nn(a): return {"k": "check.nonnull", "place": {"k": "local", "name": a}}
def ci(a, i): return {"k": "check.index", "array": {"k": "local", "name": a}, "index": i}
def call(target, *args): return {"k": "call", "target": target, "args": list(args)}
def cmp(op, a, b): return {"k": "cmp", "op": op, "left": a, "right": b}
def ite(cond, t, e): return {"k": "if", "cond": cond, "then": t, "else": e}
def bit(p, k): return cmp("icmpne", bi("iand", ld(p), c("I", k)), c("I", 0))
def P(n, t): return {"name": n, "type": t, "nullable": False, "unsigned": False}
def MARK(): return {"name": "marker", "type": "Ljava/lang/Object;", "nullable": False, "unsigned": False, "kind": "marker"}
def R(t): return {"type": t, "nullable": False, "unsigned": False}


def m(name, params, rt, body, locs):
    return {"id": f"rv.R#{name}", "compiler": "kotlinc", "params": params, "ret": R(rt),
            "locals": [{"name": n, "type": t} for n, t in locs], "body": body}


DD, WD = "rv.R#down$default(IIILjava/lang/Object;)I", "rv.R#wr$default([IIIILjava/lang/Object;)V"
n1 = bi("isub", ld("n"), c("I", 1))
ms = [
    m("down(II)I", [P("n", "I"), P("acc", "I")], "I",
      [ite(cmp("icmple", ld("n"), c("I", 0)), [ret(ld("acc"))], []), asg("r", call(DD, n1, c("I", 0), c("I", 2))), ret(ld("r"))], [("r", "I")]),
    m("down$default(IIILjava/lang/Object;)I", [P("p0", "I"), P("p1", "I"), P("p2", "I"), MARK()], "I",
      [ite(bit("p2", 2), [asg("p1", c("I", 1))], []), asg("t1", call("rv.R#down(II)I", ld("p0"), ld("p1"))), ret(ld("t1"))], [("t1", "I")]),
    m("useDown(I)I", [P("x", "I")], "I", [asg("r", call(DD, ld("x"), c("I", 0), c("I", 2))), ret(ld("r"))], [("r", "I")]),
    m("wr([III)V", [P("a", "[I"), P("n", "I"), P("v", "I")], "V",
      [ite(cmp("icmple", ld("n"), c("I", 0)), [retv()], []), nn("a"), ci("a", n1), store(elem("a", n1), ld("v")),
       call(WD, ld("a"), n1, c("I", 0), c("I", 4)), retv()], []),
    m("wr$default([IIIILjava/lang/Object;)V", [P("p0", "[I"), P("p1", "I"), P("p2", "I"), P("p3", "I"), MARK()], "V",
      [ite(bit("p3", 4), [asg("p2", c("I", 9))], []), call("rv.R#wr([III)V", ld("p0"), ld("p1"), ld("p2")), retv()], []),
    m("useWr([I)I", [P("a", "[I")], "I",
      [call(WD, ld("a"), c("I", 3), c("I", 0), c("I", 4)), nn("a"), ci("a", c("I", 0)), asg("x", ldp(elem("a", c("I", 0)))), ret(ld("x"))], [("x", "I")]),
]
ms.sort(key=lambda x: x["id"])
(out / "Rv.ir.json").write_text(json.dumps({"schema": "achates-ir/0.1", "methods": ms}, indent=1) + "\n")
r = subprocess.run([str(root / "bin/achates"), "check", "--out", "Rv.manifest.json", "Rv.ir.json"], cwd=out, capture_output=True, text=True)
(out / "check.log").write_text(r.stdout + r.stderr)
if r.returncode != 0:
    print(f"FAIL rec: achates check: {(r.stdout + r.stderr).strip().splitlines()[-1][:200]}"); sys.exit(1)
r = subprocess.run([str(root / "bin/achates"), "lean", "--manifest=Rv.manifest.json", "--out=pkg", "Rv.ir.json"], cwd=out, capture_output=True, text=True)
(out / "lean.log").write_text(r.stdout + r.stderr)
if r.returncode != 0:
    print(f"FAIL rec: achates lean: {(r.stdout + r.stderr).strip().splitlines()[-1][:200]}"); sys.exit(1)
pkg = out / "pkg"
text = (pkg / "Tv.lean").read_text()
theorems = re.findall(r"^theorem (\S+)\.tv ", text, re.M)
want = ["rv.R.down", "rv.R.useDown", "rv.R.useWr", "rv.R.wr"]
declared = "".join(re.findall(r"^(?:-- tv-method: |theorem ).*$", text, re.M))
if sorted(theorems) != want or "$default" in declared or "-- tv-covered: no" in text:
    print(f"FAIL rec: theorems {sorted(theorems)} (expected {want}, every record covered, no helper record or theorem)"); sys.exit(1)
hlines = re.findall(r'^achates_tv_helper _root_\.Ir\.doc "([^"]+)" _root_\.(\S+)$', text, re.M)
if sorted(hlines) != [(DD, "rv.R.«down$default»"), (WD, "rv.R.«wr$default»")] or len(re.findall(r"^achates_tv_helper ", text, re.M)) != 2:
    print(f"FAIL rec: helper lines {sorted(hlines)}; expected one per helper naming its Funs function"); sys.exit(1)
for h, callers in ((DD, ["rv.R.useDown"]), (WD, ["rv.R.useWr"])):
    for caller in callers:
        if text.index(f"theorem {caller}.tv ") < text.index(f'achates_tv_helper _root_.Ir.doc "{h}"'):
            print(f"FAIL rec: the line of {h} follows the theorem of its caller {caller}"); sys.exit(1)
text += "\n" + "".join(f"#print axioms {t}.tv\n" for t in theorems)
(pkg / "Tv.lean").write_text(text)
lakefile = (pkg / "lakefile.toml").read_text()
lakefile = re.sub(r"^roots = .*$", 'roots = ["Types", "Consts", "Funs", "Ir", "Tv"]', lakefile, flags=re.M)
lakefile = re.sub(r"^defaultTargets = .*\n", "", lakefile, flags=re.M)
(pkg / "lakefile.toml").write_text(lakefile)
starts = {text[:mm.start()].count("\n") + 1: mm[1] for mm in re.finditer(r"^theorem (\S+)\.tv ", text, re.M)}
starts.update({text[:mm.start()].count("\n") + 1: mm[1] for mm in re.finditer(r'^achates_tv_helper _root_\.Ir\.doc "([^"]+)"', text, re.M)})
# since C2-T1n a method's two simulations are checked by directional lines above its theorem: an error there is its method's
# (the clean package must raise none; in the planted one all four theorems fail, and a directional line may stop with its own)
starts.update({text[:mm.start()].count("\n") + 1: mm[1] for mm in re.finditer(
    r'^achates_tv_reference_direction \(achates_tv_ir% _root_\.Ir\.doc "doc"\) "[^"]+" _root_\.(\S+) _root_\.Sem\.Tv\.Direction\.(?:forward|backward)$', text, re.M)})


def build(directory):
    r = subprocess.run([str(root / "scripts/lake.sh"), "-C", str(directory), "build", "Tv"], capture_output=True, text=True)
    log = r.stdout + r.stderr
    (directory.parent / (directory.name + ".log")).write_text(log)
    failed = set()
    for mm in re.finditer(r"error: \S*Tv\.lean:(\d+):\d+: ", log):
        line = int(mm[1])
        failed.add(starts.get(line) or starts.get(line - 1) or f"line {line}")  # a theorem's error is at its tactic, the next line
    return r.returncode, failed, log.count("depends on axioms: [propext, Classical.choice, Quot.sound]")


bad = 0
rc, failed, standard = build(pkg)
if rc != 0 or failed or standard != 4:
    print(f"FAIL rec: the package as written: rc={rc}, failed {sorted(failed)}, {standard} of 4 theorems close with the standard axioms"); bad += 1
else:
    print("ok rec: the two helper commands raise no error and the four theorems close with the standard axioms")
planted = out / "planted"
if planted.exists():
    shutil.rmtree(planted)
shutil.copytree(pkg, planted, ignore=shutil.ignore_patterns(".lake"))
funs = (planted / "Funs.lean").read_text()
for old, new in (("    let p1 := 1#32\n", "    let p1 := 2#32\n"), ("    let p2 := 9#32\n", "    let p2 := 8#32\n")):
    if funs.count(old) != 1:
        print(f"FAIL rec: the plant's line is not unique in Funs.lean: {old.strip()}"); sys.exit(1)
    funs = funs.replace(old, new)
(planted / "Funs.lean").write_text(funs)
rc, failed, standard = build(planted)
expect = set(want) | {WD}
if rc == 0 or failed != expect or standard != 0:
    print(f"FAIL rec: the planted package: rc={rc}, failed {sorted(failed)} (expected {sorted(expect)}), {standard} theorems close"); bad += 1
else:
    print("ok rec: with the helpers' default values planted the four theorems and the relational helper's command fail at their lines")
sys.exit(1 if bad else 0)

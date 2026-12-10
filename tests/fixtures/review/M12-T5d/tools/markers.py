#!/usr/bin/env python3
"""Round 2, F2: a caller of ten distinct marker helpers (kotlinc default-argument helpers, `kind: "marker"`) closes at Lean's
default heartbeats. The document rv.M: ten scalar helpers hs<i>$default(ILjava/lang/Object;)I (x + i + 1) and ten array-writing
helpers hf<i>$default([ILjava/lang/Object;)V (a[0] := i + 1); callers of one helper (useOne, fillOne), of one helper ten times
(useSame, fillSame) and of the ten distinct helpers (useTen, fillTen). No helper has a record or theorem; since round 2's
repair (decision "M12-T5d, marker helpers" items 10 to 19) each of the twenty eligible helpers has its line
`achates_tv_helper _root_.Ir.doc "<id>" _root_.rv.M.«h…$default»` before its callers' theorems, which builds a relational
helper's certificate once under its own budget (a scalar helper's command adds nothing); the package is built as `achates lean`
writes it (theorems one at a time, standard axioms printed). Every command must raise no error and every theorem must close
with the standard axioms (F2's acceptance). Usage: markers.py <repo root> <out dir>; exit 0 when all hold."""
import json, pathlib, re, subprocess, sys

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
def P(n, t): return {"name": n, "type": t, "nullable": False, "unsigned": False}
def MARK(): return {"name": "marker", "type": "Ljava/lang/Object;", "nullable": False, "unsigned": False, "kind": "marker"}
def R(t): return {"type": t, "nullable": False, "unsigned": False}


def m(name, params, rt, body, locs):
    return {"id": f"rv.M#{name}", "compiler": "kotlinc", "params": params, "ret": R(rt),
            "locals": [{"name": n, "type": t} for n, t in locs], "body": body}


def total(names):
    e = ld(names[0])
    for n in names[1:]:
        e = bi("iadd", e, ld(n))
    return e


N = 10
hs = [f"rv.M#hs{i}$default(ILjava/lang/Object;)I" for i in range(N)]
hf = [f"rv.M#hf{i}$default([ILjava/lang/Object;)V" for i in range(N)]
rs = [f"r{i}" for i in range(N)]
ms = []
for i in range(N):
    ms.append(m(f"hs{i}$default(ILjava/lang/Object;)I", [P("x", "I"), MARK()], "I", [ret(bi("iadd", ld("x"), c("I", i + 1)))], []))
    ms.append(m(f"hf{i}$default([ILjava/lang/Object;)V", [P("a", "[I"), MARK()], "V",
                [nn("a"), ci("a", c("I", 0)), store(elem("a", c("I", 0)), c("I", i + 1)), retv()], []))
ms.append(m("useOne(I)I", [P("x", "I")], "I", [asg("r0", call(hs[0], ld("x"))), ret(ld("r0"))], [("r0", "I")]))
ms.append(m("useTen(I)I", [P("x", "I")], "I", [asg(rs[i], call(hs[i], ld("x"))) for i in range(N)] + [ret(total(rs))], [(r, "I") for r in rs]))
ms.append(m("useSame(I)I", [P("x", "I")], "I", [asg(rs[i], call(hs[0], ld("x"))) for i in range(N)] + [ret(total(rs))], [(r, "I") for r in rs]))
read = [nn("a"), ci("a", c("I", 0)), asg("x", ldp(elem("a", c("I", 0)))), ret(ld("x"))]
ms.append(m("fillOne([I)I", [P("a", "[I")], "I", [call(hf[0], ld("a"))] + read, [("x", "I")]))
ms.append(m("fillTen([I)I", [P("a", "[I")], "I", [call(hf[i], ld("a")) for i in range(N)] + read, [("x", "I")]))
ms.append(m("fillSame([I)I", [P("a", "[I")], "I", [call(hf[0], ld("a")) for i in range(N)] + read, [("x", "I")]))
ms.sort(key=lambda x: x["id"])
(out / "Rv.ir.json").write_text(json.dumps({"schema": "achates-ir/0.1", "methods": ms}, indent=1) + "\n")
r = subprocess.run([str(root / "bin/achates"), "check", "--out", "Rv.manifest.json", "Rv.ir.json"], cwd=out, capture_output=True, text=True)
(out / "check.log").write_text(r.stdout + r.stderr)
if r.returncode != 0:
    print(f"FAIL markers: achates check: {(r.stdout + r.stderr).strip().splitlines()[-1][:200]}"); sys.exit(1)
r = subprocess.run([str(root / "bin/achates"), "lean", "--manifest=Rv.manifest.json", "--out=pkg", "Rv.ir.json"], cwd=out, capture_output=True, text=True)
(out / "lean.log").write_text(r.stdout + r.stderr)
if r.returncode != 0:
    print(f"FAIL markers: achates lean: {(r.stdout + r.stderr).strip().splitlines()[-1][:200]}"); sys.exit(1)
pkg = out / "pkg"
text = (pkg / "Tv.lean").read_text()
theorems = re.findall(r"^theorem (\S+)\.tv ", text, re.M)
declared = "".join(re.findall(r"^(?:-- tv-method: |theorem ).*$", text, re.M))
if len(theorems) != 6 or "$default" in declared:
    print(f"FAIL markers: {len(theorems)} theorems (expected the six callers), helper records or theorems: {'$default' in declared}"); sys.exit(1)
hlines = re.findall(r'^achates_tv_helper _root_\.Ir\.doc "([^"]+)" _root_\.(\S+)$', text, re.M)
want = {h: "rv.M.«" + h.split("#")[1].split("(")[0] + "»" for h in hs + hf}
if sorted(h for h, _ in hlines) != sorted(want) or any(want[h] != f for h, f in hlines):
    print(f"FAIL markers: helper lines {sorted(hlines)}; expected one per helper naming its Funs function"); sys.exit(1)
if len(re.findall(r"^achates_tv_helper", text, re.M)) != len(hlines):
    print("FAIL markers: a helper line of another form"); sys.exit(1)
pos = {h: text.index(f'achates_tv_helper _root_.Ir.doc "{h}"') for h in want}
tpos = {th: text.index(f"theorem {th}.tv ") for th in theorems}
callers = {h: ["rv.M.useTen"] for h in hs}; callers.update({h: ["rv.M.fillTen"] for h in hf})
callers[hs[0]] += ["rv.M.useOne", "rv.M.useSame"]; callers[hf[0]] += ["rv.M.fillOne", "rv.M.fillSame"]
for h, cs in callers.items():
    for c in cs:
        if tpos[c] < pos[h]:
            print(f"FAIL markers: the line of {h} follows the theorem of its caller {c}"); sys.exit(1)
# the theorems elaborate one at a time (the set is judged by CPU seconds); the heartbeat count of each is deterministic either way
text = text.replace("\nset_option maxRecDepth 16384\n", "\nset_option maxRecDepth 16384\nset_option Elab.async false\n", 1)
text += "\n" + "".join(f"#print axioms {t}.tv\n" for t in theorems)
(pkg / "Tv.lean").write_text(text)
lakefile = (pkg / "lakefile.toml").read_text()
lakefile = re.sub(r"^roots = .*$", 'roots = ["Types", "Consts", "Funs", "Ir", "Tv"]', lakefile, flags=re.M)
lakefile = re.sub(r"^defaultTargets = .*\n", "", lakefile, flags=re.M)
(pkg / "lakefile.toml").write_text(lakefile)
r = subprocess.run([str(root / "scripts/lake.sh"), "-C", str(pkg), "build", "Tv"], capture_output=True, text=True)
log = r.stdout + r.stderr
(out / "build.log").write_text(log)
starts = {text[:mm.start()].count("\n") + 1: mm[1] for mm in re.finditer(r"^theorem (\S+)\.tv ", text, re.M)}
starts.update({text[:mm.start()].count("\n") + 1: mm[1] for mm in re.finditer(r'^achates_tv_helper _root_\.Ir\.doc "([^"]+)"', text, re.M)})
bad = 0
for mm in re.finditer(r"error: \S*Tv\.lean:(\d+):\d+: (.*)$", log, re.M):
    print(f"FAIL markers: {starts.get(int(mm[1]), 'line ' + mm[1])}: {mm[2][:160]}"); bad += 1
standard = log.count("depends on axioms: [propext, Classical.choice, Quot.sound]")
if r.returncode != 0 or standard != len(theorems):
    print(f"FAIL markers: build rc={r.returncode}, {standard} of {len(theorems)} theorems close with the standard axioms"); bad += 1
else:
    print(f"ok markers: the twenty helper commands raise no error and the six callers close with the standard axioms (useTen and fillTen call ten distinct helpers)")
sys.exit(1 if bad else 0)

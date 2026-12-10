#!/usr/bin/env python3
"""Group every achates_tv error of every failing unit of one or more generated-tv-cover runs (C2-T1zu).

Usage: python3 -I group.py STOCK_LEAN_DIR WORK_DIR DETAIL.tsv RUN_DIR [RUN_DIR...]

Each RUN_DIR is a covering run's directory (reports/<id>.result names the unit, reports/<id>.log holds the Lean
errors, packages/<compiler>/<doc>/ the covering documents); STOCK_LEAN_DIR is the generator step's lean/ directory
(the whole units' packages, lean/<compiler>/<unit>/). Reads only; writes WORK_DIR/<run>.tsv and DETAIL.tsv.

Classes J and C are C2-T1zq's (docs/runs/c2-t1zq.md); this script runs docs/runs/c2-t1zq/group.py on each run for
them, unchanged, and takes its J-own, J-callee and C rows as they are. Its "other" rows are classified here:

  D  (docs/runs/c2-t1zu.md) 'stuck at statement <path> (<kind>), <dir>' then one of the walk's comparison messages
     for that kind, 'model condition differs' (if), 'assignment expression differs from the model binding' (assign)
     or 'completion differs from the model result' (return). D-own when the theorem's own method stops, D-callee
     when a caller's proof stops inside a callee's walk ('in callee <id>'; the path is the callee's).
     Mechanical check, on the package's IR of the stopping method: the statement at <path> has two divisions of the
     same operator (idiv, irem, ldiv, lrem) whose IR operands differ (so the model binds two quotients) but are the
     same once each local is replaced by the local it was copied from by an earlier 'x = y' in the enclosing
     statement lists, with neither local assigned in between (copy-equal). The walk's lookup
     (lean/AchatesProof/Tv/Walk.lean 486-497) then gives both IR divisions the later quotient.
  other  every remaining achates_tv error, every other 'error:' line of a failing unit's log, a failing unit whose
     log has no achates_tv error, a report whose result is neither ok nor fail, and a log with no result that holds
     an 'error:' line.
"""
import collections, glob, json, os, re, subprocess, sys

sys.dont_write_bytecode = True  # no __pycache__ beside the record
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))  # -I leaves the script's directory out
from dshape import d_check  # noqa: E402

stock, work, detail = sys.argv[1:4]
runs = sys.argv[4:]
here = os.path.dirname(os.path.abspath(__file__))
zq = os.path.join(os.path.dirname(here), "c2-t1zq", "group.py")
os.makedirs(work, exist_ok=True)

D_MSG = {"if": "model condition differs",
         "assign": "assignment expression differs from the model binding",
         "return": "completion differs from the model result"}
ERR = re.compile(r"^error: Tv\.lean:(\d+):(\d+): achates_tv: (\S+): (.*)$")

def package_dir(run, unit):
    kind, comp, _, doc = unit.split("/")
    return os.path.join(run, "packages", comp, doc) if kind == "cover" else os.path.join(stock, comp, doc)


def message(run, report, line):
    log = open(os.path.join(run, "reports", report + ".log")).read().split("\n")
    for i, l in enumerate(log):
        m = ERR.match(l)
        if m and int(m.group(1)) == line:
            rest = []
            for x in log[i + 1:]:
                if x.startswith(("error:", "Some required targets")):
                    break
                rest.append(x)
            return m.group(4), rest
    return "", []


out, extra, units = [], [], collections.defaultdict(set)
for run in runs:
    name = os.path.basename(run.rstrip("/"))
    tsv = os.path.join(work, name + ".tsv")
    p = subprocess.run(["python3", "-I", zq, run, stock, tsv], stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                       text=True)
    if p.returncode != 0:
        sys.exit(f"{zq} failed on {run}:\n{p.stdout}")
    open(os.path.join(work, name + ".zq.txt"), "w").write(p.stdout)
    for l in p.stdout.split("\n"):
        parts = l.split("\t", 2)
        if parts[0] == "other" and len(parts) == 3 and "/" in parts[1]:  # not its table's "other" row
            extra.append((name, parts[1], parts[2]))
    for res in glob.glob(os.path.join(run, "reports", "*.result")):
        f = open(res).read().split("\t")
        if f[0] == "fail":
            units[name].add(f[1])
        elif f[0] != "ok":
            extra.append((name, f[1] if len(f) > 1 else res, f"result {f[0]!r}"))
    for log in glob.glob(os.path.join(run, "reports", "*.log")):
        if not os.path.exists(log[:-4] + ".result"):
            errs = [l for l in open(log, errors="replace") if l.startswith("error:")]
            if errs:
                extra.append((name, os.path.basename(log), "no result: " + errs[0].strip()))
    irs = {}
    for row in [l.rstrip("\n").split("\t") for l in open(tsv)][1:]:
        unit, rid, line, method, cls, path, kind, dirn, local, callee, checks = row
        first, rest = message(run, rid, int(line))
        msg = rest[0].strip() if rest else ""
        if cls == "other":
            if path and D_MSG.get(kind) == msg:
                if unit not in irs:
                    irs[unit] = {m["id"]: m for m in
                                 json.load(open(os.path.join(package_dir(run, unit), ".achates-ir.json")))["methods"]}
                ok, checks = d_check(irs[unit][callee or method], path, kind)
                cls = ("D-callee" if callee else "D-own") if ok else "other"
        out.append({"run": name, "unit": unit, "report": rid, "line": line, "method": method, "class": cls,
                    "path": path, "kind": kind, "dir": dirn, "message": msg, "callee": callee, "checks": checks})

comp = lambda u: u.split("/")[1]
classes = ["J-own", "J-callee", "C", "D-own", "D-callee", "other"]
comps = ["ecj", "javac", "kotlinc"]
names = [os.path.basename(r.rstrip("/")) for r in runs]
for run in names + ["all"]:
    rows = [r for r in out if run in ("all", r["run"])]
    us = {(n, u) for n in names for u in units[n]} if run == "all" else {(run, u) for u in units[run]}
    nu = collections.Counter(comp(u) for _, u in us)
    print(f"== {run}: failing units {len(us)} ({', '.join(f'{c} {nu[c]}' for c in comps)}); "
          f"achates_tv errors {len(rows)}")
    print("class\t" + "\t".join(comps) + "\ttotal")
    for c in classes:
        n = [sum(1 for r in rows if r["class"] == c and comp(r["unit"]) == k) for k in comps]
        print(f"{c}\t" + "\t".join(map(str, n)) + f"\t{sum(n)}")
print("checks (D and other rows):")
for k, n in sorted(collections.Counter((r["run"], r["class"], r["kind"], r["message"], r["checks"])
                                       for r in out if r["class"] in ("D-own", "D-callee", "other")).items()):
    print(f"  {k[0]}\t{k[1]}\t{k[2]}\t{k[3]}\t{k[4]}\t{n}")
print(f"other error lines (not achates_tv, a result neither ok nor fail, a log with an error and no result): {len(extra)}")
for x in extra:
    print("other\t" + "\t".join(x))
with open(detail, "w") as f:
    keys = ("run", "unit", "report", "line", "method", "class", "path", "kind", "dir", "message", "callee", "checks")
    f.write("\t".join(keys) + "\n")
    for r in out:
        f.write("\t".join(str(r[k]) for k in keys) + "\n")

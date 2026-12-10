#!/usr/bin/env python3
"""Group every achates_tv error of every failing unit of a generated-tv-cover run (C2-T1zq).

Usage: python3 -I group.py RUN_DIR STOCK_LEAN_DIR [DETAIL.tsv]

RUN_DIR is the covering run's directory (reports/<id>.result names the unit, reports/<id>.log holds the Lean errors,
packages/<compiler>/<doc>/ the covering documents); STOCK_LEAN_DIR the generator step's lean/ directory (the whole
units' packages, lean/<compiler>/<unit>/). Reads only.

Classes (docs/runs/c2-t1zq.md):
  J  'join local "<x>" differs from the simulated state' (after 'stuck at statement <path> (assign), <dir>');
     J-own when the theorem's own method stops, J-callee when a caller's proof stops inside a callee's walk
     ('in callee <id>'; the path is the callee's).
  C  'callee has no checked model association' then 'in callee <id>' (after '... (call), forward').
  other  every other error line of a failing unit's log, and a failing unit whose log has no achates_tv error.

Checks per J error (the mechanism of docs/runs/c2-t1zq.md, class J), on the package's IR and model:
  tv-live   <x> is in the join's incoming names as lean/AchatesProof/Tv/Walk.lean's joinInputNames computes them
            (a loop statement, among others, keeps every lexical name live);
  dead      <x> is not live at <path> by exact liveness over the IR (loops to their fixpoint);
  loopblock the method's model has a `mutual` block holding one of its loops with another function (a loop's join),
            whose step walks the rest of the method with every bound name required (Walk.lean 1333, 1429).
  recblock  the method's own model is in a `mutual` block (a recursive method or a call cycle), and assigned says
            whether the IR assigns <x> anywhere; shape J1 = tv-live, dead and loopblock; J2 = dead, recblock and <x>
            never assigned (Walk.lean 613 keeps the root's binding in a helper join's state); J? = neither.
Checks per C error: the named callee's manifest status, its theorem in Tv.lean, an error of its own in the log, and a
direct callee of the caller (manifest) with a backward J-own error in the same log.
"""
import collections, glob, json, os, re, sys

run, stock = sys.argv[1], sys.argv[2]
detail = sys.argv[3] if len(sys.argv) > 3 else None

# ---------- IR helpers ----------

def node_reads(n, acc):
    if isinstance(n, dict):
        if n.get("k") == "local" and "name" in n:
            acc.add(n["name"])
        for v in n.values():
            node_reads(v, acc)
    elif isinstance(n, list):
        for v in n:
            node_reads(v, acc)
    return acc

def reads(e):
    return node_reads(e, set()) if e is not None else set()

def live_list(stmts, out, brk, cnt, path, rec):
    cur = set(out)
    for i in reversed(range(len(stmts))):
        cur = live_stmt(stmts[i], cur, brk, cnt, f"{path}/{i}", rec)
        rec[f"{path}/{i}"] = set(cur)
    return cur

def live_stmt(s, out, brk, cnt, p, rec):
    k = s["k"]
    if k == "assign":
        return (out - {s["local"]}) | reads(s["value"])
    if k == "if":
        return reads(s["cond"]) | live_list(s["then"], out, brk, cnt, p + "/then", rec) | \
            live_list(s["else"], out, brk, cnt, p + "/else", rec)
    if k == "switch":
        acc = reads(s["selector"]) | live_list(s.get("default", []), out, brk, cnt, p + "/default", rec)
        for j, case in enumerate(s["cases"]):
            acc |= live_list(case["body"], out, brk, cnt, f"{p}/cases/{j}/body", rec)
        return acc
    if k == "block":
        return live_list(s["body"], out, {**brk, s["id"]: out}, cnt, p + "/body", rec)
    if k == "loop":
        x = set()
        while True:
            y = live_list(s["body"], x, {**brk, s["id"]: out}, {**cnt, s["id"]: x}, p + "/body", rec)
            if y == x:
                return x
            x = y
    if k == "break":
        return set(brk[s["target"]])
    if k == "continue":
        return set(cnt[s["target"]])
    if k in ("return", "throw"):
        return reads(s.get("value"))
    return out | reads(s)

def scalar_reads(e, names):
    if e is None:
        return set(names)
    k = e.get("k")
    if k == "const":
        return set(names)
    if k == "load":
        if e["place"].get("k") != "local":
            return None
        return set(names) | {e["place"]["name"]}
    if k in ("unop", "conv"):
        return scalar_reads(e["arg"], names)
    if k == "binop":
        a = scalar_reads(e["left"], names)
        return None if a is None else scalar_reads(e["right"], a)
    return None

def scalar_args(args):
    acc = set()
    for a in args:
        acc = scalar_reads(a, acc)
        if acc is None:
            return None
    return acc

def jin(body, flow, lex):
    """lean/AchatesProof/Tv/Walk.lean, joinInputNames, transcribed."""
    normal, breaks = flow
    if not body:
        return set(normal)
    s, rest = body[0], body[1:]
    nxt = lambda: jin(rest, flow, lex)
    k = s["k"]
    if k == "return":
        if s.get("value") is None:
            return set()
        r = scalar_reads(s["value"], set())
        return set(lex) if r is None else r
    if k == "throw":
        return set()
    if k == "break":
        return set(breaks.get(s["target"], lex))
    if k == "assign":
        v = s["value"]
        r = scalar_args(v["args"]) if v.get("k") == "call" else scalar_reads(v, set())
        if r is None:
            return set(lex)
        return (nxt() - {s["local"]}) | r
    if k == "call":
        r = scalar_args(s["args"])
        return set(lex) if r is None else nxt() | r
    if k == "check.divisor":
        r = scalar_reads(s["divisor"], set())
        return set(lex) if r is None else nxt() | r
    if k == "if":
        c = s["cond"]
        if c.get("k") != "cmp":
            return set(lex)
        r = scalar_reads(c["left"], set())
        r = None if r is None else scalar_reads(c["right"], r)
        if r is None:
            return set(lex)
        arm = (nxt(), breaks)
        return jin(s["then"], arm, lex) | jin(s["else"], arm, lex) | r
    if k == "switch":
        r = scalar_reads(s["selector"], set())
        if r is None:
            return set(lex)
        arm = (nxt(), breaks)
        acc = r | jin(s.get("default", []), arm, lex)
        for case in s["cases"]:
            acc |= jin(case["body"], arm, lex)
        return acc
    if k == "block":
        n = nxt()
        return jin(s["body"], (n, {**breaks, s["id"]: n}), lex)
    return set(lex)

def join_continuation(kont, lex):
    """Walk.lean, joinContinuation: kont is a list of frames, innermost first."""
    if not kont:
        return (set(lex), {})
    frame, outer = kont[0], kont[1:]
    normal, breaks = join_continuation(outer, lex)
    if frame[0] == "seq":
        return (jin(frame[1], (normal, breaks), lex), breaks)
    if frame[0] == "block":
        return (normal, {**breaks, frame[1]: normal})
    if frame[0] == "loop":
        return (set(lex), {**breaks, frame[1]: normal})
    raise ValueError(frame)

def locate(method, path):
    """The statement list holding the statement at path, its index and its Kont frames (innermost first)."""
    parts = path.strip("/").split("/")
    assert parts[0] == "body"
    lst, kont, i = method["body"], [], 1
    while True:
        idx = int(parts[i]); i += 1
        if i == len(parts):
            return lst, idx, kont
        s = lst[idx]
        seq = ("seq", lst[idx + 1:])
        key = parts[i]; i += 1
        if key in ("then", "else", "default"):
            kont, lst = [seq] + kont, s[key]
        elif key == "cases":
            j = int(parts[i]); i += 2  # cases/<j>/body
            kont, lst = [seq] + kont, s["cases"][j]["body"]
        elif key == "body":
            frame = ("block" if s["k"] == "block" else "loop", s["id"])
            kont, lst = [frame, seq] + kont, s["body"]
        else:
            raise ValueError(path)

def node_assigns(n, acc):
    if isinstance(n, dict):
        if n.get("k") == "assign":
            acc.add(n["local"])
        for v in n.values():
            node_assigns(v, acc)
    elif isinstance(n, list):
        for v in n:
            node_assigns(v, acc)

# ---------- model helpers ----------

def loop_blocks(funs_text):
    """Names of the functions in each `mutual` block of Funs.lean."""
    blocks, cur = [], None
    for line in funs_text.split("\n"):
        if line.strip() == "mutual":
            cur = []
        elif line.strip() == "end" and cur is not None:
            blocks.append(cur); cur = None
        elif cur is not None:
            m = re.match(r"def (\S+)", line)
            if m:
                cur.append(m.group(1))
    return blocks

# ---------- the run ----------

ERR = re.compile(r"^error: Tv\.lean:(\d+):(\d+): achates_tv: (\S+): (.*)$")
packages = {}

def package(unit):
    if unit in packages:
        return packages[unit]
    kind, comp, _, doc = unit.split("/")
    d = os.path.join(run, "packages", comp, doc) if kind == "cover" else os.path.join(stock, comp, doc)
    ir = {m["id"]: m for m in json.load(open(os.path.join(d, ".achates-ir.json")))["methods"]}
    man = {m["id"]: m for m in json.load(open(os.path.join(d, ".achates-manifest.json")))["methods"]}
    tv = open(os.path.join(d, "Tv.lean")).read()
    funs = open(os.path.join(d, "Funs.lean")).read()
    packages[unit] = (d, ir, man, tv, loop_blocks(funs))
    return packages[unit]

rows, other = [], []
units = []
for res in sorted(glob.glob(os.path.join(run, "reports", "*.result"))):
    f = open(res).read().split("\t")
    if f[0] != "fail":
        continue
    unit = f[1]
    units.append(unit)
    log = open(res[:-len(".result")] + ".log").read().split("\n")
    found = 0
    i = 0
    while i < len(log):
        line = log[i]
        m = ERR.match(line)
        if m:
            found += 1
            block = [m.group(4)]
            j = i + 1
            while j < len(log) and not log[j].startswith(("error:", "Some required targets", "trace:", "✖", "✔", "ℹ",
                                                          "info:", "warning:")):
                block.append(log[j]); j += 1
            rows.append((unit, m.group(3), int(m.group(1)), block, os.path.basename(res)[:-len(".result")]))
            i = j
            continue
        if line.startswith("error:") and line not in ("error: build failed",):
            other.append((unit, line))
        i += 1
    if not found:
        other.append((unit, "no achates_tv error in the log"))

STUCK = re.compile(r"stuck at statement (\S+) \((\S+)\), (forward|backward)")
JOIN = re.compile(r'join local "([^"]+)" differs from the simulated state')
out = []
by_unit = collections.defaultdict(list)
for unit, method, line, block, rid in rows:
    text = "\n".join(block)
    st = STUCK.search(block[0])
    callee = next((b[len("in callee "):].strip() for b in block if b.startswith("in callee ")), None)
    jm = JOIN.search(text)
    if jm and st:
        cls = "J-callee" if callee else "J-own"
    elif st and "callee has no checked model association" in text and callee:
        cls = "C"
    else:
        cls = "other"
    rec = {"unit": unit, "report": rid, "line": line, "method": method, "class": cls,
           "path": st.group(1) if st else "", "kind": st.group(2) if st else "", "dir": st.group(3) if st else "",
           "local": jm.group(1) if jm else "", "callee": callee or "", "checks": ""}
    out.append(rec)
    by_unit[unit].append(rec)

for unit, recs in by_unit.items():
    d, ir, man, tv, blocks = package(unit)
    for r in recs:
        if r["class"].startswith("J"):
            mid = r["callee"] or r["method"]
            meth = ir[mid]
            lex = {p["name"] for p in meth["params"]} | {l["name"] for l in meth["locals"]}
            lst, idx, kont = locate(meth, r["path"])
            incoming = jin(lst[idx:], join_continuation(kont, lex), lex)
            live = {}
            live_list(meth["body"], set(), {}, {}, "/body", live)
            lean = man[mid]["lean"]
            lb = any(any(n.startswith(lean + ".loop") for n in b) and len(b) > 1 for b in blocks)
            rb = any(lean in b for b in blocks)
            assigned = set()
            node_assigns(meth["body"], assigned)
            dead = r["local"] not in live[r["path"]]
            tvl = r["local"] in incoming
            shape = ("J1" if tvl and dead and lb else
                     "J2" if dead and rb and r["local"] not in assigned else "J?")
            r["checks"] = (f"{shape}: tv-live={'yes' if tvl else 'no'} dead={'yes' if dead else 'no'} "
                           f"loopblock={'yes' if lb else 'no'} recblock={'yes' if rb else 'no'} "
                           f"assigned={'yes' if r['local'] in assigned else 'no'}")
        elif r["class"] == "C":
            p, caller = r["callee"], ir[r["method"]]
            status = man.get(p, {}).get("status", "absent")
            theorem = f'-- tv-method: "{p}"' in tv
            own = any(x["method"] == p for x in recs)
            backward_j = {x["method"] for x in recs if x["class"] == "J-own" and x["dir"] == "backward"}
            failing = [c for c in man[r["method"]]["callees"] if c in backward_j]
            r["checks"] = (f"callee={status} theorem={'yes' if theorem else 'no'} own-error={'yes' if own else 'no'} "
                           f"callee-with-backward-J={failing[0] if failing else 'none'}")

comp = lambda u: u.split("/")[1]
print(f"failing units: {len(units)} ({', '.join(f'{c} {n}' for c, n in sorted(collections.Counter(map(comp, units)).items()))})")
print(f"achates_tv errors: {len(out)}; other error lines: {len(other)}")
classes = ["J-own", "J-callee", "C", "other"]
comps = sorted({comp(u) for u in units} | {"ecj", "javac", "kotlinc"})
print("class\t" + "\t".join(comps) + "\ttotal")
for c in classes:
    n = [sum(1 for r in out if r["class"] == c and comp(r["unit"]) == k) for k in comps]
    print(f"{c}\t" + "\t".join(map(str, n)) + f"\t{sum(n)}")
print("checks:")
for c, n in sorted(collections.Counter((r["class"], r["checks"]) for r in out).items()):
    print(f"  {c[0]}: {c[1]}: {n}")
for u, line in other:
    print(f"other\t{u}\t{line}")
if detail:
    with open(detail, "w") as f:
        f.write("unit\treport\tTv line\tmethod\tclass\tpath\tkind\tdir\tlocal\tcallee\tchecks\n")
        for r in out:
            f.write("\t".join(str(r[k]) for k in ("unit", "report", "line", "method", "class", "path", "kind", "dir",
                                                    "local", "callee", "checks")) + "\n")

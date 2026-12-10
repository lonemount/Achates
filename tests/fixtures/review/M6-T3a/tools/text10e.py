#!/usr/bin/env python3
"""Checks of M6-T3a's text that a reader of docs/ir-spec.md 10e and docs/naming.md would make (reviewer, the text's round 1).

Usage: text10e.py <repo root> <manifest.json of the set's run>

1. The `m6-default` example of docs/ir-spec.md 10e parses as JSON, its two methods are the ones the prose names, and the marker
   declaration is the last parameter of the first.
2. Every `m6-default: set|insert|delete <pointer> [<json>]` patch of 10e's table parses (its JSON value is one JSON text) and
   applies to the example (its pointer resolves: `set` on a member of an object or an index of an array, `insert` at an index
   up to the array's length, `delete` of an existing member or element), as section 10 says of every violation row.
2b. (round 2) Each patch still violates the rule of its row, read as the row states it: V-MARK-1 (one marker, last, flags false,
   id's descriptor and name), V-MARK-2 (no `local` place or `assign` target named like a marked parameter), V-CALL-1 (a call of a
   marked callee has exactly its ordinary parameters as `args`), V-TYP-1 (no class type in an ordinary parameter, local or result;
   the example has none). A patch that parses and applies but leaves its row satisfied is a failure.
3. docs/naming.md, "Default-argument markers (M6)", names the Lean functions of the example. The name of `d$default` is checked
   against the one the product gives the same method name on p/B in this run's manifest (`lean` of `p.B#d$default(I)I`, with
   `p.B.` read as `p.A.`): "Names", rule 2 writes a component with a `$` between guillemets, and the product is the judge here.
Exit 1 with one line per failure; exit 0 and a summary line when all hold.
"""
import json, re, sys
from copy import deepcopy

root, manifest = sys.argv[1], sys.argv[2]
spec = open(f"{root}/docs/ir-spec.md", encoding="utf-8").read()
naming = open(f"{root}/docs/naming.md", encoding="utf-8").read()
fails = []

sec = spec[spec.index("## 10e."):spec.index("## 11. Examples")]
m = re.search(r"<!-- example-m6-default: valid/m6-default -->\n```json\n(.*?)```", sec, re.S)
if not m:
    print("FAIL 10e: no example fence `example-m6-default`"); sys.exit(1)
try:
    doc = json.loads(m.group(1))
except Exception as e:
    print(f"FAIL 10e: the example is not JSON: {e}"); sys.exit(1)
ids = [x["id"] for x in doc["methods"]]
if ids != ["p.A#d$default(ILjava/lang/Object;)I", "p.A#use(I)I"]:
    fails.append(f"10e example: methods {ids}")
ps = doc["methods"][0]["params"]
if not (ps[-1].get("kind") == "marker" and sum(1 for p in ps if "kind" in p) == 1):
    fails.append("10e example: the marker is not the one marked last parameter")

def resolve(d, pointer):
    parts = pointer.split("/")[1:]
    cur = d
    for part in parts[:-1]:
        cur = cur[int(part)] if isinstance(cur, list) else cur[part]
    return cur, parts[-1]

def walk(x):
    yield x
    if isinstance(x, dict):
        for v in x.values(): yield from walk(v)
    elif isinstance(x, list):
        for v in x: yield from walk(v)

def marked(meth):
    return [q["name"] for q in meth["params"] if q.get("kind") == "marker"]

def ok_mark1(d):
    for meth in d["methods"]:
        ps = meth["params"]; ks = [i for i, q in enumerate(ps) if "kind" in q]
        if not ks: continue
        if len(ks) != 1 or ks[0] != len(ps) - 1 or ps[ks[0]].get("kind") != "marker": return False
        q = ps[ks[0]]
        if q["nullable"] or q["unsigned"]: return False
        name = meth["id"].split("#", 1)[1].split("(", 1)[0]
        desc = meth["id"].split("(", 1)[1].rsplit(")", 1)[0]
        if name == "<init>":
            if q["type"] != "Lkotlin/jvm/internal/DefaultConstructorMarker;": return False
        elif not name.endswith("$default") or q["type"] != "Ljava/lang/Object;": return False
        if not desc.endswith(q["type"]): return False
    return True

def ok_mark2(d):
    for meth in d["methods"]:
        ms = set(marked(meth))
        for x in walk(meth["body"]):
            if isinstance(x, dict):
                if x.get("k") == "local" and x.get("name") in ms: return False
                if x.get("k") == "assign" and x.get("local") in ms: return False
    return True

def ok_call1(d):
    arity = {m["id"]: len(m["params"]) - len(marked(m)) for m in d["methods"] if marked(m)}
    for meth in d["methods"]:
        for x in walk(meth["body"]):
            if isinstance(x, dict) and x.get("k") == "call" and x.get("target") in arity:
                if len(x.get("args", [])) != arity[x["target"]]: return False
    return True

def ok_typ1(d):
    for meth in d["methods"]:
        occ = [q["type"] for q in meth["params"] if q.get("kind") != "marker"] + [l["type"] for l in meth.get("locals", [])] + [meth["ret"]["type"]]
        if any(t.lstrip("[").startswith("L") for t in occ): return False
    return True

rules = {"V-MARK-1": ok_mark1, "V-MARK-2": ok_mark2, "V-CALL-1": ok_call1, "V-TYP-1": ok_typ1}
rows = re.findall(r"^\| `(V-[A-Z]+-\d)` \|.*\| (.*?) \|\s*$", sec, re.M)
patches = [(rule, p) for rule, cell in rows for p in re.findall(r"`(m6-default: (?:set|insert|delete) [^`]*)`", cell)]
for rule, _ in patches:
    if rule not in rules: fails.append(f"10e row `{rule}` has no reading in this tool")
n = 0
for rule, p in patches:
    mm = re.match(r"m6-default: (set|insert|delete) (\S+)\s*(.*)$", p)
    op, pointer, val = mm.groups()
    try:
        if val:
            v = json.loads(val)
        elif op != "delete":
            raise ValueError("no JSON value")
        patched = deepcopy(doc)
        parent, last = resolve(patched, pointer)
        if op == "set":
            if isinstance(parent, list): parent[int(last)] = v
            else: parent[last] = v
        elif op == "insert":
            if not isinstance(parent, list): raise ValueError("insert into a non-array")
            if int(last) > len(parent): raise ValueError("insert past the end")
            parent.insert(int(last), v)
        else:
            if isinstance(parent, list): del parent[int(last)]
            else: del parent[last]
        n += 1
        if rule in rules:
            if not rules[rule](doc): fails.append(f"10e: the unpatched example already violates `{rule}` by this tool's reading")
            if rules[rule](patched): fails.append(f"10e patch leaves `{rule}` satisfied: `{p}`")
    except Exception as e:
        fails.append(f"10e patch does not parse or apply: `{p}`: {e}")

got = None
mm = re.search(r"functions are `p\.A\.(\S+?) \(x : JInt\) : JResult JInt` and `p\.A\.use \(x : JInt\) : JResult JInt`", naming)
if not mm:
    fails.append("naming.md: no sentence `the functions are p.A.<d$default's name> (x : JInt) : JResult JInt and p.A.use ...`")
else:
    got = mm.group(1)
    man = json.load(open(manifest, encoding="utf-8"))
    lean = {e["id"]: e.get("lean") for e in man["methods"]}
    pb = lean.get("p.B#d$default(I)I")
    if not pb:
        fails.append("the run's manifest has no accepted `p.B#d$default(I)I` (tools/Probe3a.java writes p/B)")
    else:
        want = pb.replace("p.B.", "p.A.", 1)
        if got != want.split("p.A.", 1)[1]:
            fails.append(f"naming.md names the example's helper `p.A.{got}`; the product names the same method on p/B `{pb}`, so the text's name is `{want}` (\"Names\", rule 2: a component with a `$` is written between guillemets)")

for f in fails: print("FAIL " + f)
if fails: sys.exit(1)
print(f"ok   10e: the example parses, {n} patches parse, apply and each violates its row; naming.md's `p.A.{got}` agrees with the product's name")

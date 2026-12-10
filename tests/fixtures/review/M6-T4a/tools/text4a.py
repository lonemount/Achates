#!/usr/bin/env python3
"""Reviewer's round on M6-T4a's text (plan/M6-tasks.md, "Every text task", item 3; docs/reviews/M6-T4a.md, "Text, round 1").

Usage: tools/text4a.py <repo root>          (run.sh runs it last; about 0.1 CPU s, no JVM, no build)
Exit 0 when every check holds. Each line is "ok   ..." or "FAIL ...".

Part A judges docs/ir-spec.md 10e on its own examples, by the reviewer's reading of the words of 2.6.1, 3.2.4, 3.3, 6.1 and
10e, written here without the builder's checker (docs/notes/m6-t4a-text-check.py only applies the patches): each `example-m6`
document breaks no M6 rule, and each patch of 10e is reported by the rule that its row names. V1 to V6 are read as 10e states
them; the must-analysis on structure is 6.1's equations (two-value edge reading, meet over edges, top for a jump, greatest
fixpoint for a loop); V-CLS-2 is 10c's first clause and reach with 2.6.1's additions.

Parts B to D are the round's findings, each a check that fails while the text says what it says now:
  B (F1) the step that the text gives an `instanceof` whose class is in no closed tree, against the goldens and pins that hold
    an `instanceof` refusal beside a reason of step 1 (section 7's scan: a method that step 1 refuses gets no analysis, so no
    row of step 3 is asked of it, L12);
  C (F2) the stage and place that 7.3 gives the refusal of a call that selects a method declared on a node, against 7.1
    (unchanged) and ownership's `callee-models`;
  D (F3) docs/naming.md's sentences for a node operand's test and a variant destination's projection, against 3.2.4 and the
    section's own snippets: "below" in the section is strict ("P or below P" in the sentence beside it).

Text round 2 (on the repair 8628740c) adds: the section of the validator rules is found by its title, since M6-T3a's approved
text also adds a "## 10e." and the architect assigns the numbers at the merge; B also checks the other half of F1's repair (an
`instanceof` of an accessible class in a closed tree is step 3 alone, so section 7's step-1 row names only the class in no
closed tree: a merge that keeps the older row fails it); A also checks N4 (the dropped test seed changes no verdict where
V-TEST-1 holds). V-CLS-2 is read without the test seed, as the repaired text has it.
"""
import json
import re
import sys
from copy import deepcopy
from pathlib import Path

root = Path(sys.argv[1] if len(sys.argv) > 1 else ".")
spec = (root / "docs/ir-spec.md").read_text()
naming = (root / "docs/naming.md").read_text()
fails = 0
oks = 0


def ok(msg):
    global oks
    oks += 1
    print("ok   " + msg)


def fail(msg):
    global fails
    fails += 1
    print("FAIL " + msg)


def between(text, start, end):
    i = text.find(start)
    if i < 0:
        return None
    j = text.find(end, i + len(start))
    return text[i:j if j >= 0 else len(text)]


# ---------------------------------------------------------------------------------------------------------------------------
# Part A: 10e on its examples.
OBJ = "java.lang.Object"
PREDEFINED = {"java.lang." + n for n in ("Throwable", "Exception", "RuntimeException", "NullPointerException",
              "ArithmeticException", "IndexOutOfBoundsException", "ArrayIndexOutOfBoundsException",
              "NegativeArraySizeException", "ArrayStoreException", "IllegalArgumentException", "IllegalStateException",
              "UnsupportedOperationException")}
TOP = None  # the top of the must-analysis lattice


def binary(desc):
    m = re.fullmatch(r"L([^;\[]+);", desc or "")
    return m.group(1).replace("/", ".") if m else None


def records(doc):
    return {c["name"]: c for c in doc.get("classes", [])}


def is_marked(c):
    return c.get("sealed") is True and isinstance(c.get("permitted"), list)


def closed_trees(doc):
    """2.6.1's table, right column: the trees of candidate records whose super is java.lang.Object, kept when closed."""
    R = records(doc)
    cand = {n for n, c in R.items() if is_marked(c) and c["kind"] == "abstract" and len(c["permitted"]) >= 1}
    trees = []
    for r in sorted(cand):
        if R[r]["super"] != OBJ:
            continue
        tree, todo = {r}, [r]
        while todo:
            n = todo.pop()
            if n in cand:
                for p in R[n]["permitted"]:
                    if p not in tree:
                        tree.add(p)
                        todo.append(p)
        good = True
        for n in tree:
            if n in cand:
                lst = R[n]["permitted"]
                if len(set(lst)) != len(lst):
                    good = False  # (e)
                for p in lst:
                    if p not in R or R[p]["super"] != n:
                        good = False  # (c)
            if not (n == r or (n in R and R[n]["kind"] == "final") or n in cand):
                good = False  # (d)
        if good:
            trees.append(tree)
    return trees


def tree_of(doc, name):
    for t in closed_trees(doc):
        if name in t:
            return t
    return None


def strictly_below(doc, p, c):
    R = records(doc)
    seen, cur = set(), p
    while cur in R and cur not in seen:
        seen.add(cur)
        cur = R[cur]["super"]
        if cur == c:
            return True
    return False


def rule_syn(doc):
    out = set()
    for c in doc.get("classes", []):
        has_s, has_p = "sealed" in c, "permitted" in c
        if has_s != has_p or (has_s and c["sealed"] is not True) or \
                (has_p and not (isinstance(c["permitted"], list) and all(isinstance(x, str) for x in c["permitted"]))):
            out.add("V-SEAL-SYN-1")
    return out


def rule_v(doc):
    """V1 to V6 as 10e words them, on each marked record."""
    R, out = records(doc), set()
    for n, c in R.items():
        if not is_marked(c):
            continue
        lst = c["permitted"]
        if c["kind"] != "abstract":
            out.add("V-SEAL-1")
        if not lst or len(set(lst)) != len(lst) or any(x not in R for x in lst):
            out.add("V-SEAL-2")
        for x in lst:
            if x in R:
                if R[x]["super"] != n:
                    out.add("V-SEAL-3")
                if not (is_marked(R[x]) or R[x]["kind"] == "final"):
                    out.add("V-SEAL-4")
        s = c["super"]
        if not (s == OBJ or (s in R and is_marked(R[s]) and n in R[s]["permitted"])):
            out.add("V-SEAL-5")
        seen, cur, reached = set(), n, False
        while cur in R and cur not in seen:
            seen.add(cur)
            if R[cur]["super"] == OBJ:
                reached = True
                break
            nxt = R[cur]["super"]
            if nxt not in R or not is_marked(R[nxt]):
                break
            cur = nxt
        if not reached:
            out.add("V-SEAL-6")
    return out


def walk_exprs(node, out):
    if isinstance(node, dict):
        out.append(node)
        for v in node.values():
            walk_exprs(v, out)
    elif isinstance(node, list):
        for v in node:
            walk_exprs(v, out)


def types_of(m):
    t = {p["name"]: p["type"] for p in m.get("params", [])}
    t.update({l["name"]: l["type"] for l in m.get("locals", [])})
    return t


def rule_cls2(doc, test_seed=False):
    """10c's V-CLS-2 (first clause and reach) with 2.6.1's addition, the reach through the lists. Text round 1 read each
    test's class as a seed too (the round-1 sentence); the repair drops it (N4), so test_seed=True is that older reading."""
    R, seeds, out = records(doc), set(), set()
    for m in doc.get("methods", []):
        for d in [p["type"] for p in m.get("params", [])] + [m.get("ret", {}).get("type")] + \
                 [l["type"] for l in m.get("locals", [])]:
            if binary(d):
                seeds.add(binary(d))
        nodes = []
        walk_exprs(m.get("body", []), nodes)
        for x in nodes:
            k = x.get("k")
            if k == "const" and binary(x.get("type")):
                seeds.add(binary(x["type"]))
            if (k == "new" or (k == "test" and test_seed)) and isinstance(x.get("class"), str):
                seeds.add(x["class"])
            if k == "field" and isinstance(x.get("class"), str):
                seeds.add(x["class"])
            if k == "throw" and x.get("class") not in PREDEFINED:
                seeds.add(x["class"])
    if any(s not in R for s in seeds):
        out.add("V-CLS-2")
    reached, todo = set(), [s for s in seeds if s in R]
    while todo:
        n = todo.pop()
        if n in reached:
            continue
        reached.add(n)
        c = R[n]
        nxt = [c["super"]] + [binary(f["type"]) for f in c.get("fields", [])]
        if is_marked(c):
            nxt += c["permitted"]
        nxt += [o for o, oc in R.items() if oc["super"] == n and c["kind"] == "class"]
        todo += [x for x in nxt if x in R and x not in reached]
    if set(R) - reached:
        out.add("V-CLS-2")
    return out


def prove(state, cond, holds, types):
    """6.1's edges: a cmp with test(load x, P) on one side and an int const on the other proves P on the edge where the
    condition holds for the test's value 1 alone. Other conditions prove nothing."""
    if state is TOP or not isinstance(cond, dict) or cond.get("k") != "cmp":
        return state
    l, r = cond.get("left", {}), cond.get("right", {})
    ops = {"icmpeq": lambda a, b: a == b, "icmpne": lambda a, b: a != b, "icmplt": lambda a, b: a < b,
           "icmpge": lambda a, b: a >= b, "icmpgt": lambda a, b: a > b, "icmple": lambda a, b: a <= b}
    if cond.get("op") not in ops:
        return state
    f = ops[cond["op"]]
    if l.get("k") == "test" and r.get("k") == "const" and r.get("type") == "I":
        t, k, ev = l, int(r["value"]), (lambda v: f(v, int(r["value"])))
    elif r.get("k") == "test" and l.get("k") == "const" and l.get("type") == "I":
        t, k, ev = r, int(l["value"]), (lambda v: f(int(l["value"]), v))
    else:
        return state
    arg = t.get("arg", {})
    if arg.get("k") != "load" or arg.get("place", {}).get("k") != "local":
        return state
    x = arg["place"]["name"]
    want = (lambda v: ev(v)) if holds else (lambda v: not ev(v))
    if not (want(1) and not want(0)):
        return state
    cls = state[x][0]
    return {y: (c, facts | {t.get("class")}) if c == cls else (c, facts) for y, (c, facts) in state.items()}


def meet(a, b):
    if a is TOP:
        return b
    if b is TOP:
        return a
    return {y: ((a[y][0], b[y][0]), a[y][1] & b[y][1]) for y in a}


class Analysis:
    def __init__(self, doc, m):
        self.doc, self.m, self.types = doc, m, types_of(m)
        self.unproved = []
        self.fresh = 0
        self.breaks, self.conts = {}, {}
        self.outlines = {o.get("id"): o.get("body", []) for o in m.get("outlines", [])}

    def entry(self):
        return {y: (("entry", y), frozenset()) for y in self.types}

    def assign(self, s, st):
        if s is TOP:
            return TOP
        y, v = st.get("local"), st.get("value", {})
        out = dict(s)
        if v.get("k") == "load" and v.get("place", {}).get("k") == "local" and v["place"]["name"] in s:
            x = v["place"]["name"]
            if st.get("narrow") is True:
                p = self.types.get(y)
                pb = binary(p)
                facts = s[x][1]
                if not any(q == pb or strictly_below(self.doc, q, pb) for q in facts):
                    self.unproved.append(st)
            out[y] = s[x]
        else:
            if "narrow" in st:
                self.unproved.append(st)
            self.fresh += 1
            out[y] = (("fresh", self.fresh), frozenset())
        return out

    def run(self, stmts, s):
        for st in stmts:
            s = self.stmt(st, s)
        return s

    def stmt(self, st, s):
        k = st.get("k")
        if k == "assign":
            return self.assign(s, st)
        if k in ("return", "throw"):
            return TOP
        if k == "break":
            self.breaks.setdefault(st["target"], []).append(s)
            return TOP
        if k == "continue":
            self.conts.setdefault(st["target"], []).append(s)
            return TOP
        if k == "if":
            a = self.run(st.get("then", []), prove(s, st.get("cond"), True, self.types))
            b = self.run(st.get("else", []), prove(s, st.get("cond"), False, self.types))
            return meet(a, b)
        if k == "switch":
            r = self.run(st.get("default", []), s)
            for c in st.get("cases", []):
                r = meet(r, self.run(c.get("body", []), s))
            return r
        if k == "block":
            self.breaks[st["id"]] = []
            r = self.run(st.get("body", []), s)
            for b in self.breaks.pop(st["id"]):
                r = meet(r, b)
            return r
        if k == "loop":
            start = TOP
            for _ in range(64):
                self.conts[st["id"]], self.breaks[st["id"]] = [], []
                saved = list(self.unproved)
                end = self.run(st.get("body", []), start)
                new = meet(s, end)
                for c in self.conts[st["id"]]:
                    new = meet(new, c)
                if new == start:
                    break
                self.unproved = saved
                start = new
            r = TOP
            for b in self.breaks.pop(st["id"]):
                r = meet(r, b)
            self.conts.pop(st["id"])
            return r
        if k == "outlined":
            return self.run(self.outlines.get(st.get("outline"), []), s)
        return s


def rule_test_narrow(doc):
    out = set()
    for m in doc.get("methods", []):
        types = types_of(m)
        nodes = []
        walk_exprs(m.get("body", []), nodes)
        for x in nodes:
            if x.get("k") == "test":
                arg = x.get("arg", {})
                c = binary(types.get(arg.get("place", {}).get("name"))) if arg.get("k") == "load" else None
                t = tree_of(doc, c) if c else None
                if list(x) != ["k", "class", "arg"] or c is None or t is None or x.get("class") not in t:
                    out.add("V-TEST-1")
            if x.get("k") == "assign" and "narrow" in x:
                v = x.get("value", {})
                good = x.get("narrow") is True and v.get("k") == "load" and v.get("place", {}).get("k") == "local"
                if good:
                    c, p = binary(types.get(v["place"]["name"])), binary(types.get(x.get("local")))
                    t = tree_of(doc, c) if c else None
                    good = bool(t) and p in t and strictly_below(doc, p, c)
                if not good:
                    out.add("V-NARROW-1")
        a = Analysis(doc, m)
        a.run(m.get("body", []), a.entry())
        if a.unproved:
            out.add("V-NARROW-1")
    return out


def judge(doc):
    return rule_syn(doc) | rule_v(doc) | rule_cls2(doc) | rule_test_narrow(doc)


def apply_patch(doc, op, pointer, payload):
    doc = deepcopy(doc)
    toks = [t.replace("~1", "/").replace("~0", "~") for t in pointer.split("/")[1:]]
    parent = doc
    for t in toks[:-1]:
        parent = parent[int(t)] if isinstance(parent, list) else parent[t]
    last = toks[-1]
    if op == "set":
        parent[int(last) if isinstance(parent, list) else last] = json.loads(payload)
    elif op == "delete":
        del parent[int(last) if isinstance(parent, list) else last]
    else:
        parent.insert(int(last), json.loads(payload))
    return doc


print("== A: docs/ir-spec.md 10e on its example-m6 documents (the reviewer's reading of the rules' words)")
examples = {n: json.loads(d) for n, d in re.findall(
    r"<!-- example-m6: valid/([a-z0-9-]+) -->\n```json\n(.*?)\n```", spec, re.S)}
# The section is found by its title, not by its number: M6-T3a's approved text also adds a "## 10e." (text round 2), and the
# architect assigns the numbers at the merge, so a merged tree may hold this one under another letter after the other.
m10 = re.search(r"^## 10[a-z]?\. Validator rules for closed class trees\b", spec, re.M)
sec10e = None
if m10:
    k = spec.find("\n## ", m10.end())
    sec10e = spec[m10.start():k if k >= 0 else len(spec)]
if not examples or sec10e is None:
    fail("no example-m6 document or no section 'Validator rules for closed class trees': re-read the text")
else:
    for name in sorted(examples):
        v = judge(examples[name])
        (ok if not v else fail)(f"{name} breaks no M6 rule" + (f" (reported: {sorted(v)})" if v else ""))
    for line in sec10e.splitlines():
        m = re.match(r"\| `(V-[A-Z0-9-]+)`(?: \(V\d\))? \| .*? \| (.*) \|$", line)
        if not m:
            continue
        rule = m.group(1)
        for ex, op, ptr, payload in re.findall(r"`(m6-[a-z-]+): (set|delete|insert) (/[^ `]*)(?: ([^`]*))?`", m.group(2)):
            got = judge(apply_patch(examples[ex], op, ptr, payload))
            (ok if rule in got else fail)(
                f"{rule}: {ex}: {op} {ptr} is reported by {rule} (all: {', '.join(sorted(got)) or 'none'})")

    # Text round 2, N4: the repair drops "the class names of test also seed that reach". A test's class is in the tree of
    # the operand's class (V-TEST-1), which a seed already reaches, so the older reading adds a V-CLS-2 report only where
    # V-TEST-1 is reported too: checked on the examples and every patch, each also with every test's class replaced.
    docs = [examples[n] for n in sorted(examples)] + [apply_patch(examples[ex], op, ptr, payload)
            for line in sec10e.splitlines() if re.match(r"\| `V-", line)
            for ex, op, ptr, payload in re.findall(r"`(m6-[a-z-]+): (set|delete|insert) (/[^ `]*)(?: ([^`]*))?`", line)]
    def retest(d):  # the document with every test's class replaced by each record name and by one name with no record
        tests = []
        for m in d.get("methods", []):
            walk_exprs(m.get("body", []), tests)
        names = sorted(records(d)) + ["r.NoRecord"]
        if not any(x.get("k") == "test" for x in tests):
            return [d]
        out = []
        for n in names:
            e = deepcopy(d)
            found = []
            for m in e.get("methods", []):
                walk_exprs(m.get("body", []), found)
            for x in found:
                if x.get("k") == "test":
                    x["class"] = n
            out.append(e)
        return out
    docs = [e for d in docs for e in retest(d)]
    extra = [d for d in docs if "V-CLS-2" in rule_cls2(d, True) - rule_cls2(d) and "V-TEST-1" not in judge(d)]
    differ = sum(1 for d in docs if rule_cls2(d, True) != rule_cls2(d))
    (ok if not extra and differ else fail)(
        f"N4: on {len(docs)} documents (every test's class set to each record and to a name with none) the dropped test "
        f"seed adds a V-CLS-2 report on {differ}, each one where V-TEST-1 is reported too"
        + (f"; {len(extra)} where it is not" if extra else ""))

# ---------------------------------------------------------------------------------------------------------------------------
# Part B (F1): the step of an `instanceof` whose class is in no closed tree.
print("== B (F1): the step that the text gives an instanceof outside every closed tree, against the pinned reasons")
NONTREE = re.compile(r"\bno (closed )?tree\b|\bin no\b|outside (every|any) (closed )?tree|not (a class )?(of|in) a (closed )?tree"
                     r"|\bno closed\b")
TREE = re.compile(r"tree|node|variant|closed")
steps = {}
sec7 = between(spec, "| Trigger | `code:detail` | `at` |", "\n\n")
for row in (sec7 or "").splitlines()[2:]:
    cells = [c.strip() for c in row.strip().strip("|").split("|")]
    if cells and "instanceof" in cells[0]:
        m = re.match(r"\(step (\d)", cells[0])
        steps.setdefault(int(m.group(1)) if m else 1, []).append("section 7: " + cells[0][:90])
sec73 = between(spec, "| Construct or check | Result and location |", "\n\n")
for row in (sec73 or "").splitlines()[2:]:
    cells = [c.strip() for c in row.strip().strip("|").split("|")]
    if len(cells) < 2 or "instanceof" not in cells[0]:
        continue
    for clause in re.split(r",? or ", cells[0]):
        if "instanceof" not in clause:
            continue
        if not NONTREE.search(clause) and TREE.search(clause):
            continue  # restricted to a class of a closed tree
        m = re.search(r"step (\d)", cells[1])
        if m:
            steps.setdefault(int(m.group(1)), []).append("7.3: " + clause)
for s in sorted(steps):
    for where in steps[s]:
        print(f"     step {s} <- {where}")
MEMBERS = [
    # (file, method id, the other reason, its step by section 7's table, read by hand)
    ("tests/fixtures/expected/ir/javac/public/jpf-regression/ExDarkoFalse/ExDarkoFalse.ir.json",
     "jpf_regression.MyInteger#equals(Ljava/lang/Object;)Z"),
    ("tests/fixtures/expected/ir/ecj/public/jpf-regression/ExDarkoFalse/ExDarkoFalse.ir.json",
     "jpf_regression.MyInteger#equals(Ljava/lang/Object;)Z"),
    ("tests/fixtures/expected/ir/javac/public/jpf-regression/ExDarkoTrue/ExDarkoTrue.ir.json",
     "jpf_regression.MyInteger#equals(Ljava/lang/Object;)Z"),
    ("tests/fixtures/expected/ir/ecj/public/jpf-regression/ExDarkoTrue/ExDarkoTrue.ir.json",
     "jpf_regression.MyInteger#equals(Ljava/lang/Object;)Z"),
    ("tests/fixtures/review/M4/expected/KRejects.kotlinc.txt", "review.KRPair#equals(Ljava/lang/Object;)Z"),
    ("tests/fixtures/review/M4/expected/KAccepts.kotlinc.txt", "review.KAPt#equals(Ljava/lang/Object;)Z"),
]
OTHER = "UNSUPPORTED_TYPE:Ljava/lang/Object;"  # section 7, step 1: the type of a parameter is a class that is not an object class


def pinned_reasons(path, mid):
    text = (root / path).read_text()
    if path.endswith(".json"):
        for m in json.loads(text)["methods"]:
            if m["id"] == mid:
                return {r["code"] + (":" + r["detail"] if r.get("detail") else "") for r in m.get("refused") or []}
        return None
    for line in text.splitlines():
        parts = line.split(None, 2)
        if len(parts) == 3 and parts[1] == mid:
            return {r.strip().split("@")[0] for r in parts[2].split(",")}
    return None


nontree_steps = set(steps)
for path, mid in MEMBERS:
    got = pinned_reasons(path, mid)
    if got != {OTHER, "UNSUPPORTED_INSN:instanceof"}:
        fail(f"{path}: {mid} no longer pins {OTHER} beside UNSUPPORTED_INSN:instanceof (got {got}): re-read the member")
        continue
    named = mid in spec
    if nontree_steps == {1}:
        ok(f"{mid} in {path}: an instanceof outside every tree is step 1 only, as the pin has it")
    elif named:
        ok(f"{mid} in {path}: the text names the member's changed reasons")
    elif 1 in nontree_steps and len(nontree_steps) > 1:
        fail(f"{mid} in {path}: the text gives one instanceof outside every tree steps {sorted(nontree_steps)}: "
             f"by step 1 the pin keeps both reasons, by step 3 the method keeps {OTHER} alone (step 1 refuses it, so it "
             f"gets no analysis and no type row is asked, L12); the text names neither reading")
    else:
        fail(f"{mid} in {path}: the text gives an instanceof outside every tree step(s) {sorted(nontree_steps)}: step 1 "
             f"already refuses the method ({OTHER}), so no row of step 3 is asked and the pinned UNSUPPORTED_INSN:instanceof "
             f"goes; the text names no changed reason")

# Text round 2: the other half of F1's repair, so that it stays caught (a merge with M6-T3a, whose text edits the step-4 row
# just below section 7's instanceof row, can keep the older row): an `instanceof` of an accessible class in a closed tree is
# step 3 alone. Section 7's step-1 row may name `instanceof` only for the class in no closed tree (or not accessible), and
# 7.3 gives the tree case step 3.
tree_steps = {}
for row in (sec7 or "").splitlines()[2:]:
    cells = [c.strip() for c in row.strip().strip("|").split("|")]
    if not cells or "instanceof" not in cells[0]:
        continue
    for m in re.finditer(r"instanceof`?([^,()]*)", cells[0]):
        if not NONTREE.search(m.group(1)):
            s7 = re.match(r"\(step (\d)", cells[0])
            tree_steps.setdefault(int(s7.group(1)) if s7 else 1, []).append("section 7: " + cells[0][:90])
for row in (sec73 or "").splitlines()[2:]:
    cells = [c.strip() for c in row.strip().strip("|").split("|")]
    if len(cells) < 2 or "instanceof" not in cells[0]:
        continue
    for clause in re.split(r",? or ", cells[0]):
        if "instanceof" in clause and not NONTREE.search(clause):
            m = re.search(r"step (\d)", cells[1])
            if m:
                tree_steps.setdefault(int(m.group(1)), []).append("7.3: " + clause[:90])
for s in sorted(tree_steps):
    for where in tree_steps[s]:
        print(f"     tree, accessible: step {s} <- {where}")
if set(tree_steps) == {3}:
    ok("an instanceof of an accessible class in a closed tree is step 3 alone (section 7's step-1 row names only the "
       "class in no closed tree)")
else:
    fail(f"an instanceof of an accessible class in a closed tree gets steps {sorted(tree_steps)}: section 7's step-1 row "
         f"and 7.3 must agree that only step 3 decides it (3.2.4's test or the type row); a step-1 row that names every "
         f"instanceof refuses the test that 3.2.4 lifts")

# ---------------------------------------------------------------------------------------------------------------------------
# Part C (F2): who refuses a call that selects a method declared on a node, before v4.
print("== C (F2): the stage of the refusal of a call that selects a method declared on a node (callInherited)")
row = next((r for r in (sec73 or "").splitlines() if "declared on a node" in r.split("|")[1]), None) if sec73 else None
if row is None:
    fail("7.3 has no row for a call selecting a method declared on a node: re-read the text")
else:
    cell = [c.strip() for c in row.strip().strip("|").split("|")][1]
    print("     7.3: " + cell)
    print("     7.1: S0 is the methods of R for which steps 1 to 3 gave no reason; no row of section 7 refuses a method whose")
    print("          `this` is an object class of kind abstract (OwnTypeLeafExtended's Ctr#next()I: IR lifted, manifest")
    print("          UNSUPPORTED_TYPE), so review.W#g()I is in S0 and, with --closure (goldens, scan), in M*: the lifter lifts")
    print("          callInherited()I; the checker rejects W#g()I (ownership 3.1, `this`) and so callInherited()I by")
    print("          callee-models: UNKNOWN_EXTERNAL:review.W#g()I at the call's line, with no `at`")
    if "step 4" in cell and not re.search(r"checker|callee-models|manifest", cell):
        fail("7.3 gives the lifter's step 4 at the instruction for a call of a method declared on a node; by 7.1 and "
             "callee-models it is the checker's UNKNOWN_EXTERNAL at the line (kt/Seal4.kt callInherited, W.g)")
    else:
        ok("7.3's stage for a call of a method declared on a node agrees with 7.1 and callee-models")

# ---------------------------------------------------------------------------------------------------------------------------
# Part D (F3): naming's test and projection sentences, read with the section's own "below".
print("== D (F3): docs/naming.md, closed class trees: the test of a node operand and the projection to a variant")
sec = between(naming, "### Closed class trees (M6, KS2 and KS3)", "\n### ")
REFLEXIVE = re.compile(r"\bP or (below|under)\b|\bat or below\b|\bP itself\b|\bthat are P\b|\bis P\b|\bequal to P\b")
if sec is None:
    fail("naming.md has no section 'Closed class trees (M6, KS2 and KS3)': re-read the text")
else:
    side = re.search(r"For a variant operand, ([^.]*)\.", sec)
    if side:
        print("     beside it: For a variant operand, " + side.group(1) + ".")
    m = re.search(r"For a node operand, match the inductive constructor, giving `1#32` exactly for ([^.]*?) and `0#32`", sec)
    if not m:
        fail("the sentence for a node operand's test was not found: the reviewer re-reads it")
    elif REFLEXIVE.search(m.group(1)):
        ok("a node operand's test gives 1#32 for P's own case: '" + m.group(1) + "'")
    else:
        fail("a node operand's test gives `1#32` exactly for '" + m.group(1) + "': read with the section's strict 'below' "
             "('P or below P' beside it), S tested as r.A gives 0#32 on «#v0», where JVMS 6.5 instanceof, 3.2.4 and the "
             "section's own snippet give 1#32")
    m = re.search(r"Match the source Option: none gives none; a case ([^;]*?) the destination gives its payload", sec)
    if not m:
        fail("the projection sentence was not found: the reviewer re-reads it")
    elif re.search(r"or below|at or below|is the destination|destination's own|destination itself|or is the", m.group(1)):
        ok("the projection gives a variant destination its own case's payload: 'a case " + m.group(1) + " the destination'")
    else:
        fail("the projection gives its payload for 'a case " + m.group(1) + " the destination': for a variant destination "
             "(r.A) no case is strictly below it, so every case gives none and m6-tree's narrowing x := s yields none where "
             "the JVM's checkcast keeps the object and the section's own snippet gives `some payload`")

print(f"M6-T4a text round: {oks} ok, {fails} failed")
sys.exit(1 if fails else 0)

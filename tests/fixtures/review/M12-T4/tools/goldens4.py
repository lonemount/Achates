#!/usr/bin/env python3
"""M12-T4 review: an independent reading of the goldens' Ir.lean, Tv.lean and Main.lean.

usage: goldens4.py <repo root> [<base rev>]

For every package under tests/fixtures/expected/lean with an Ir.lean:
  - Ir.sha256 is the SHA-256 of the golden IR file's bytes and the manifest's ir_sha256;
  - Ir.entries lists the manifest's ACCEPTED entries, in manifest order, each with the
    positions of its `writes` and its `assumes` read as Sem.Word over the IR's ordinary
    (non-marker) parameters;
  - Ir.helpers (since M12-T5d, decision "M12-T5d, marker helpers"; plan M12-T5d R3) is present
    exactly when S* holds a marker method, an IR method with a `kind: "marker"` declaration whose
    function Funs.lean defines (naming.md "Default-argument markers (M6)"); its rows are exactly
    those methods, each once, in document order, no id of Ir.entries; positions strictly
    increasing over the method's reference parameters (a constructor's receiver excluded) and
    agreeing with the Funs function's result tuple (naming.md "Signature"); words the list
    assumptions.md section 4 gives over the ordinary parameters and the activation, in
    ownership.md section 8's order, computed here from the IR; a row's extracted_constants and
    closed_world are among every accepted direct caller's manifest words. Nothing else stands
    between `def entries` and `end Ir`;
  - Tv.lean is the three imports of naming.md's table (AchatesProof, Ir, Funs; any other
    import is a failure), the two header lines (the table's highest stage, 4, when a method is covered, else 0)
    and one record per accepted method (callee-first since M12-T5d, see callee_first) with the construct kinds that this script
    computes from the design's list (m12-t1 section 9) on the IR and manifest (call.overlap
    excepted: it needs the checker's resolution; it is reported, not compared); `tv-covered:
    yes` exactly when every kind is in the covered set (the emitter's data file, read here as
    data) and every lifted callee is eligible, and then the method's theorem in section 7's
    form (`<lean>.tv : Sem.tv Ir.doc "<id>" <lean> [writes] [words] := by achates_tv`, the
    manifest's lean name, a definition of Funs.lean, the entry's positions and words). The
    eligible methods (design section 9 as amended at M12-T5d; plan M12-T5d R2) are the largest
    set of S* (accepted and marker methods) in which each uses only covered kinds and every
    lifted callee is eligible: a marker method is eligible with no record or theorem, and its
    callers' coverage follows. Since round 2 of M12-T5d (decision "M12-T5d, marker helpers" items
    10 to 19; plan M12-T5d R1'), Tv.lean also holds, when a method of the package is covered, one
    line `achates_tv_helper _root_.Ir.doc "<id>" _root_.<f>` per eligible marker method of S*,
    `<f>` the function Funs.lean defines for it (its `-- <id> (<compiler>)` comment), at the
    method's proof-order place: after every line and theorem of its callees outside its recursive
    component and before every theorem of its callers outside it (callee_first, markers as nodes
    with lines). A line for an accepted method, for a marker method that is not eligible, for an
    id with no Ir.helpers row, a second line for one method, a line naming another function, a
    line missing while its method is eligible, a line at stage 0, a marker method with a record,
    or any other text beside the header, the records, their theorems and these lines (a
    `def _root_.Ir.tvMetadata_…`, a helper theorem), fails (R1, R1'). Since C2-T1n (decision
    "C2-T1m", item 1 (a) and (b): the facts over a whole document or call cycle are computed
    before the theorems by "library commands that the emitter writes there, as it writes
    `achates_tv_helper` today", with no new option and no declaration of another kind), Tv.lean
    also holds, when a method of the package is covered, preparation lines: each one command
    `achates_tv_<name>` of the library on one line (never `achates_tv_helper`, which keeps its
    own rule) whose arguments are closed terms of these tokens only: a string, a number,
    `true`, `false`, `?`, `!`, a constant `_root_.<name>`, a constructor `.<name>`, a library term
    head `achates_tv_<name>%`, and balanced `( )`, `[ ]` and `,`. So a line with `:=`, `by`, an
    option, a comment or a declaration (`def`, `theorem`, `set_option … in`) still fails, and so
    does a preparation line at stage 0. What each command prepares is the library's and the
    review of C2-T1n's; this script pins the form. Since C2-T1x (C2-T1n's validation bound: docs/naming.md, "A method
    one of whose functions is in a block above the validation's bound has the construct kind `call.component`, which the
    covered set does not hold"; decision "C2-T1ze", item 2) the kinds this script computes hold `call.component` exactly
    for a method with a function in a `mutual` command of Funs.lean above that bound, by the count of tools/bound4.py
    (the five measures at J_TV, N_TV, Q_TV, P_TV, A_TV and the three limits WIDTH_TV 48, CALL_WIDTH_TV 16 and
    CALL_PARAMS_TV 128, the decision's numbers, counted on the model's text): such a method is uncovered with no
    theorem, and its callers lose coverage by the rule above; a record with the kind for a method of no such block, or
    without it for a method of one, fails as any other difference of kinds.
With a base revision: the golden paths changed since it are exactly the new Ir.lean and
Tv.lean and the modified Main.lean of every package, and each Main.lean is its base text
with the eleven lines of the request.
No product code is read or run.
"""
import hashlib, importlib.util, json, os, re, subprocess, sys
sys.dont_write_bytecode = True          # tools/bound4.py is loaded by its path (python3 -I has no script directory)
_spec = importlib.util.spec_from_file_location("bound4", os.path.join(os.path.dirname(os.path.abspath(__file__)), "bound4.py"))
bound4 = importlib.util.module_from_spec(_spec); _spec.loader.exec_module(bound4)
from pathlib import Path

root = Path(sys.argv[1]).resolve()
base = sys.argv[2] if len(sys.argv) > 2 else None
exp = root / "tests/fixtures/expected"
fails = []

def fail(msg):
    fails.append(msg)

WORDS = {"clinit_ok": ".clinitOk", "extracted_constants": ".extractedConstants",
         "closed_world": ".closedWorld", "no_stack_overflow": ".noStackOverflow", "no_oom": ".noOom"}

# A preparation line's tokens (C2-T1n; the docstring's rule): closed arguments only, no `:=`, `by`, option or comment.
PREP_TOKEN = re.compile(r'"(?:[^"\\\n]|\\.)*"|\d+|true|false|[?!]|_root_(?:\.(?:«[^»\n]*»|[^\s()\[\],.«»]+))+|\.[A-Za-z]+'
                        r'|achates_tv_[a-z_]+%|[()\[\],]')

def prep_ok(line):
    """One library command on one line: `achates_tv_<name>` and arguments of PREP_TOKEN, single spaces, brackets balanced."""
    m = re.match(r'achates_tv_(?!helper(?: |$))[a-z_]+', line)
    if not m: return False
    rest, pos, open_ = line[m.end():], 0, []
    while pos < len(rest):
        if rest[pos] == ' ':
            pos += 1
        elif pos == 0:
            return False
        t = PREP_TOKEN.match(rest, pos)
        if not t: return False
        s = t.group(0)
        if s in '([': open_.append(s)
        elif s in ')]':
            if not open_ or open_.pop() != {')': '(', ']': '['}[s]: return False
        pos = t.end()
    return not open_

def lean_str(s):
    # The value of a Lean string literal as the product writes it: \" \\ \xHH \uHHHH.
    out, i = [], 0
    while i < len(s):
        c = s[i]
        if c == "\\":
            n = s[i + 1]
            if n in '"\\':
                out.append(n); i += 2
            elif n == "x":
                out.append(chr(int(s[i + 2:i + 4], 16))); i += 4
            elif n == "u":
                out.append(chr(int(s[i + 2:i + 6], 16))); i += 6
            else:
                raise ValueError("escape " + n)
        else:
            out.append(c); i += 1
    return "".join(out)

def word(params, w):
    if w in WORDS:
        return WORDS[w]
    m = re.fullmatch(r"(nonnull|unshared|in_range|disjoint)\((.*)\)", w)
    if not m:
        raise ValueError("word " + w)
    args = m.group(2).split(", ")
    ctor = {"in_range": "inRange"}.get(m.group(1), m.group(1))
    return "(." + ctor + "".join(" " + str(params.index(a)) for a in args) + ")"

def tyletters(t, kinds, classes, doc_classes):
    if t.startswith("["):
        kinds.add("type.arr"); tyletters(t[1:], kinds, classes, doc_classes)
    elif t.startswith("L"):
        kinds.add("type.cls"); cls_closure(t[1:-1].replace("/", "."), kinds, classes, doc_classes)
    elif t in "ZBSCIJV" and len(t) == 1:
        kinds.add("type." + t)
    # other descriptors (F, D, ...) hold no kind

def cls_closure(name, kinds, classes, doc_classes):
    if name in classes:
        return
    classes.add(name)
    rec = doc_classes.get(name)
    if rec is None:
        return
    if rec.get("sealed"):
        kinds.add("sealed")
        for p in rec.get("permitted", []):
            kinds.add("type.cls"); cls_closure(p, kinds, classes, doc_classes)
    for f in rec.get("fields", []):
        if f.get("nullable"): kinds.add("flag.nullable")
        if f.get("unsigned"): kinds.add("flag.unsigned")
        if len(f["type"]) >= 1 and (f["type"][0] in "[L" or f["type"] in ("Z", "B", "S", "C", "I", "J")):
            tyletters(f["type"], kinds, classes, doc_classes)

def kinds_of(m, doc, writes):
    """The construct kinds of the lifted method `m` (design section 9's list); `writes` is true when the method writes a
    parameter (the manifest's `writes` for an accepted method, the Ir.helpers row's positions for a marker method)."""
    lifted = {x["id"]: x for x in doc["methods"] if "body" in x}
    doc_classes = {c["name"]: c for c in doc.get("classes", [])}
    kinds, classes, targets = set(), set(), []
    def ty(t): tyletters(t, kinds, classes, doc_classes)
    for p in m["params"]:
        if p.get("kind") == "marker":
            kinds.add("call.marker"); continue
        ty(p["type"])
        if p["nullable"]: kinds.add("flag.nullable")
        if p["unsigned"]: kinds.add("flag.unsigned")
    for l in m["locals"]: ty(l["type"])
    ty(m["ret"]["type"])
    if m["ret"]["nullable"]: kinds.add("flag.nullable")
    if m["ret"]["unsigned"]: kinds.add("flag.unsigned")
    if "#<init>(" in m["id"]: kinds.add("constructor")
    if writes: kinds.add("written-parameter")
    def place(p):
        kinds.add("place." + p["k"])
        if p["k"] == "elem": place(p["array"]); expr(p["index"])
        elif p["k"] == "field": place(p["base"]); ty("L" + p["class"] + ";")
        elif p["k"] == "static": ty(p["type"])
    def expr(e):
        k = e["k"]; kinds.add("expr." + k)
        if "op" in e: kinds.add("op." + e["op"])
        if k == "const": ty(e["type"])
        elif k == "load": place(e["place"])
        elif k in ("unop", "conv"): expr(e["arg"])
        elif k == "binop": expr(e["left"]); expr(e["right"])
        elif k == "alen": place(e["array"])
        elif k in ("new",): ty("L" + e["class"] + ";")
        elif k == "test": ty("L" + e["class"] + ";"); expr(e["arg"])
        elif k == "newarray": ty(e["type"]); expr(e["length"])
        elif k == "multianewarray": ty(e["type"]); [expr(x) for x in e["lengths"]]
        else: raise ValueError("expr " + k)
    def cond(c):
        kinds.add("cond." + c["k"]); kinds.add("op." + c["op"])
        if c["k"] == "cmp": expr(c["left"]); expr(c["right"])
        else: expr(c["arg"])
    def call(c):
        for a in c["args"]: expr(a)
        targets.append(c["target"])
        callee = lifted.get(c["target"])
        if callee is None:
            kinds.add("call.jdk")
        else:
            kinds.add("call." + c.get("dispatch", "static"))
            if any(p.get("kind") == "marker" for p in callee["params"]): kinds.add("call.marker")
    def body(b):
        for s in b:
            k = s["k"]; kinds.add("stmt." + k)
            if k == "assign":
                if s.get("narrow"): kinds.add("narrow")
                if s["value"]["k"] == "call": call(s["value"])
                else: expr(s["value"])
            elif k == "call": kinds.discard("stmt.call") if False else None; call(s)
            elif k == "store": place(s["place"]); expr(s["value"])
            elif k == "check.divisor": expr(s["divisor"])
            elif k == "check.nonnull": place(s["place"])
            elif k == "check.index": place(s["array"]); expr(s["index"])
            elif k == "check.newsize": expr(s["length"])
            elif k == "return":
                if "value" in s: expr(s["value"])
            elif k == "if": cond(s["cond"]); body(s["then"]); body(s["else"])
            elif k == "switch":
                expr(s["selector"])
                for c in s["cases"]: body(c["body"])
                body(s["default"])
            elif k in ("loop", "block"): body(s["body"])
            elif k in ("throw", "break", "continue", "outlined"): pass
            else: raise ValueError("stmt " + k)
    body(m["body"])
    for o in m.get("outlines", []): body(o["body"])
    # recursion: a callee from which the method is reachable over lifted calls
    def calls_of(x):
        out = []
        def w(v):
            if isinstance(v, dict):
                if v.get("k") == "call": out.append(v["target"])
                for y in v.values(): w(y)
            elif isinstance(v, list):
                for y in v: w(y)
        w(x.get("body", [])); w(x.get("outlines", []))
        return out
    for t in set(targets):
        seen, todo = set(), [t]
        while todo:
            x = todo.pop()
            if x == m["id"]:
                kinds.add("call.recursive"); break
            if x in seen or x not in lifted: continue
            seen.add(x); todo.extend(calls_of(lifted[x]))
    return kinds

def callee_first(ids, star_order, recorded, lifted):
    """None when `ids` (the emitted items of Tv.lean in order: the records' method ids and, since M12-T5d round 2, the
    helper lines' ids) is a callee-first order over S* (`star_order`: the accepted and marker methods in IR order;
    `recorded`: the emitted ones, the accepted methods with records and the eligible marker methods with lines) and the
    lifted call edges between them; else the first violation. The emitter's rule (plan M12-T4 item 2; TvEmitter.proofOrder): strongly
    connected components of S*'s call graph, callees before callers, a component's recorded members contiguous in document
    order, the roots taken in document order (each root's reachable, unemitted components come out before the root's own; a
    marker root emits what it reaches, then its own line when it is eligible). Since M12-T5d a marker method is a node of
    the graph: a caller's record follows every accepted method it reaches through a marker callee, and (round 2) every
    eligible marker method's line."""
    star = set(star_order)
    edges = {i: sorted({t for t in calls_in(lifted[i]) if t in star}) for i in star_order}
    reach = {}
    for i in star_order:
        seen, st = set(), [i]
        while st:
            for t in edges[st.pop()]:
                if t not in seen:
                    seen.add(t); st.append(t)
        reach[i] = seen
    comp = {i: frozenset([i] + [j for j in star_order if j in reach[i] and i in reach[j]]) for i in star_order}
    pos = {x: k for k, x in enumerate(ids)}
    irpos = {x: k for k, x in enumerate(star_order)}
    for c in set(comp.values()):
        mem = [m for m in sorted(c, key=irpos.get) if m in recorded]
        ps = [pos[m] for m in mem]
        if ps and ps != list(range(ps[0], ps[0] + len(ps))):
            return f"component {mem} is not consecutive in IR order (records {ps})"
    for u in ids:
        for v in reach[u]:
            if v in recorded and comp[v] != comp[u] and pos[v] > pos[u]:
                return f"{u} (record {pos[u]}) precedes {v} (record {pos[v]}), which it reaches"
    k, emitted = 0, set()
    while k < len(ids):
        r = next(x for x in star_order if x not in emitted)
        block = ({r} | reach[r]) - emitted
        rec = {x for x in block if x in recorded}
        got = ids[k:k + len(rec)]
        own = {x for x in comp[r] if x in recorded}
        if set(got) != rec or (own and set(got[-len(own):]) != own):
            return f"root {r}: records {k}..{k + len(rec) - 1} are not its reachable block ending with its component"
        emitted |= block; k += len(rec)
    return None

def calls_in(m):
    """The targets of the lifted method's calls (body and outlines)."""
    out = []
    def w(v):
        if isinstance(v, dict):
            if v.get("k") == "call": out.append(v["target"])
            for y in v.values(): w(y)
        elif isinstance(v, list):
            for y in v: w(y)
    w(m.get("body", [])); w(m.get("outlines", []))
    return out

SCALAR = {"I": "_root_.JInt", "J": "_root_.JLong", "Z": "_root_.Bool", "B": "_root_.JByte", "S": "_root_.JShort",
          "C": "_root_.JChar"}

def type_re(t):
    """A regex for the Lean type of the descriptor `t` (naming.md "Signature"; from M4 a class type is `Option` of the
    class's structure, whose Lean name this reading does not rebuild: any `_root_.<name>.«#T»`)."""
    if t in SCALAR:
        return re.escape(SCALAR[t])
    if t.startswith("["):
        inner = type_re(t[1:])
        return re.escape("_root_.JArrayRef ") + (r"\(" + inner + r"\)" if " " in t[1:] or t[1:].startswith("[") or t[1:].startswith("L") else inner)
    if t.startswith("L") and t.endswith(";"):
        return re.escape("_root_.Option _root_.") + r"\S+?\.«#T»"
    raise ValueError("type " + t)

def helper_words(m, doc, lifted):
    """The words assumptions.md section 4 gives a method of `m`'s ordinary parameters and activation, as Sem.Word in
    ownership.md section 8's order (items 1 to 9), computed from the IR alone (plan M12-T5d R3, "by the reviewer's own
    reading"): nonnull, unshared and the disjoint pairs over the reference parameters (a constructor's receiver is none:
    ownership 8, "reads and writes"), in_range over Z B S C, clinit_ok, extracted_constants exactly when a `static` place
    occurs in the method or its transitive lifted callees, closed_world when that closure has a `cha` call or names a leaf
    class or a node (the set N of ownership 8 item 7), no_stack_overflow, no_oom."""
    ordinary = [p for p in m["params"] if p.get("kind") != "marker"]
    ctor = "#<init>(" in m["id"]
    refs = [i for i, p in enumerate(ordinary) if p["type"][0] in "[L" and not (ctor and p["name"] == "this")]
    out = [f"(.nonnull {i})" for i in refs] + [f"(.unshared {i})" for i in refs]
    out += [f"(.disjoint {i} {j})" for a, i in enumerate(refs) for j in refs[a + 1:]]
    out += [f"(.inRange {i})" for i, p in enumerate(ordinary) if p["type"] in ("Z", "B", "S", "C")]
    out.append(".clinitOk")
    closure, todo = [], [m["id"]]
    while todo:
        x = todo.pop()
        if x in closure or x not in lifted: continue
        closure.append(x); todo.extend(calls_in(lifted[x]))
    kinds = set()
    for x in closure: kinds |= kinds_of(lifted[x], doc, False)
    if "place.static" in kinds: out.append(".extractedConstants")
    if "call.cha" in kinds or names_leaf_or_node(closure, doc, lifted): out.append(".closedWorld")
    return out + [".noStackOverflow", ".noOom"]

def names_leaf_or_node(closure, doc, lifted):
    """Ownership 8 item 7's second trigger over the activation: N holds the class of each parameter (the receiver
    included), result and local of class type, of each `new`, of the method itself when it has a receiver, the classes of
    the class-typed fields of each class in N and each node's permitted classes; true when N holds a leaf class (kind
    `class`, super java.lang.Object, named as no record's super: ownership section 3) or a node (`sealed`)."""
    recs = {c["name"]: c for c in doc.get("classes", [])}
    supers = {c["super"] for c in recs.values() if "super" in c}
    N, todo = set(), []
    def cls(t):
        if t.startswith("L") and t.endswith(";"): todo.append(t[1:-1].replace("/", "."))
    for x in closure:
        meth = lifted[x]
        for p in meth["params"]:
            if p.get("kind") != "marker": cls(p["type"])
        for l in meth["locals"]: cls(l["type"])
        cls(meth["ret"]["type"])
        if any(p["name"] == "this" for p in meth["params"]): todo.append(x.split("#")[0])
        for e in re.finditer(r'"k": "new", "class": "([^"]+)"', json.dumps(meth)): todo.append(e.group(1))
        for e in re.finditer(r'"class": "([^"]+)", "k": "new"', json.dumps(meth)): todo.append(e.group(1))
    while todo:
        c = todo.pop()
        if c in N: continue
        N.add(c)
        rec = recs.get(c)
        if rec is None: continue
        for f in rec.get("fields", []): cls(f["type"])
        todo.extend(rec.get("permitted", []))
    for c in N:
        rec = recs.get(c)
        if rec is None: continue
        if rec.get("sealed"): return True
        if rec.get("kind") == "class" and rec.get("super") == "java.lang.Object" and c not in supers: return True
    return False

def funs_def(funs, mid):
    """The Funs.lean definition of the method `mid`: (name, [binder types], result type) from the `-- <id> (<compiler>)`
    comment the emitter writes over each function and the `def` line after it; None when Funs.lean does not define it."""
    m = re.search(r"^-- " + re.escape(mid) + r" \((?:javac|ecj|kotlinc|assembler)\)\ndef (\S+)(.*) : _root_\.JResult (.*) := do$",
                  funs, re.M)
    if not m: return None
    binders, depth, cur = [], 0, ""
    for ch in m.group(2):
        if ch == "(":
            depth += 1
            if depth == 1: cur = ""; continue
        if ch == ")":
            depth -= 1
            if depth == 0: binders.append(cur.split(" : ", 1)[1]); continue
        if depth >= 1: cur += ch
    return m.group(1), binders, m.group(3)

def check_helper_signature(rel, m, positions, funs):
    """Plan M12-T5d R3: the row's positions are well formed for the method and agree with its Funs function's result
    (naming.md "Signature": the result, then the final value of each written parameter in parameter order, right-nested)."""
    ordinary = [p for p in m["params"] if p.get("kind") != "marker"]
    ctor = "#<init>(" in m["id"]
    refs = [i for i, p in enumerate(ordinary) if p["type"][0] in "[L" and not (ctor and p["name"] == "this")]
    if positions != sorted(set(positions)) or any(i not in refs for i in positions):
        fail(f"{rel}: Ir.helpers {m['id']} positions {positions} are not increasing reference-parameter positions {refs}"); return
    d = funs_def(funs, m["id"])
    if d is None:
        fail(f"{rel}: Ir.helpers {m['id']} has no function in Funs.lean"); return
    name, binders, result = d
    if len(binders) != len(ordinary):
        fail(f"{rel}: Ir.helpers {m['id']}: Funs.lean's {name} has {len(binders)} parameters for {len(ordinary)} ordinary parameters"); return
    for i, (b, p) in enumerate(zip(binders, ordinary)):
        if not re.fullmatch(type_re(p["type"]), b):
            fail(f"{rel}: Ir.helpers {m['id']}: parameter {i} of type {p['type']} is `{b}` in Funs.lean")
    # the components: the result (a constructor's is the object it builds, its receiver's type), then each written
    # parameter's final value; `JResult X` has X in parentheses when X holds a space (a tuple, an array or an Option)
    if ctor: comps, spaced = [re.escape(binders[0])], [" " in binders[0]]
    elif m["ret"]["type"] != "V": comps, spaced = [type_re(m["ret"]["type"])], [m["ret"]["type"] not in SCALAR]
    else: comps, spaced = [], []
    comps += [re.escape(binders[i]) for i in positions]; spaced += [" " in binders[i] for i in positions]
    if not comps:
        fail(f"{rel}: Ir.helpers {m['id']}: a void method with no written parameter has no result tuple"); return
    want = " × ".join(comps)
    if len(comps) > 1 or spaced[0]: want = r"\(" + want + r"\)"
    if not re.fullmatch(want, result):
        fail(f"{rel}: Ir.helpers {m['id']} positions {positions}: Funs.lean's result is `{result}`, the positions give `{want}`")

def rows_of(rel, text, what):
    """The `(id, positions, words)` rows of a `def entries`/`def helpers` tail (ENTRY_RE lines); every other line of the
    tail must be the table's skeleton (`_root_.List.flatten [ []`, `]`, blank)."""
    got = []
    for line in text.split("\n")[1:]:
        mm = ENTRY_RE.match(line)
        if mm:
            ws = [int(x) for x in mm.group(2).split(", ")] if mm.group(2) else []
            words = re.findall(r"\(\.[a-zA-Z]+(?: \d+)+\)|\.[a-zA-Z]+", mm.group(3))
            if ", ".join(words) != mm.group(3):
                fail(f"{rel}: unread words {mm.group(3)}")
            got.append((lean_str(mm.group(1)[1:-1]), ws, words))
        elif line not in ("  _root_.List.flatten [ []", "  ]", ""):
            fail(f"{rel}: unread line in Ir.{what}: {line[:120]}")
    return got

TABLE_TYPE = "_root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word)"

# The stages activated so far and the kinds each adds (design m12-t1 section 9, the stages (a) to (c); plan/M12-tasks.md
# "## M12-T5b", "## M12-T5c"). Stage 1 (M12-T5a) is the loop-free scalar kinds; stage 2 (M12-T5b) is exactly `loop`,
# `continue`, `outlined`, the `call` statement, `static`/`exact` calls and `recursive`; stage 3 (M12-T5c) is exactly the
# design's list (c) less `throw` (a stage-1 row since M12-T5a): the `arr` and `cls` types, the places `elem` and `field`,
# `alen`, `newarray`, `multianewarray`, `new`, `store`, the three checks, `nullcmp` with its two ops of 3.2.2, `constructor`
# and `written-parameter`; stage 4 (M12-T5d) is exactly the design's list (d): `static` places, `jdk`, `cha` and `marker`
# calls, the two flags, `test`, `narrow`, `sealed` (the kind `overlap` stays in no stage: a method using it is reported, not
# compared; the emitter's `call.external` is in no stage either). A row of a later stage, or a stage-2, stage-3 or stage-4 row
# outside its list, is a failure of this reading: the set pins the stages filed, not any stage.
STAGES = {"1", "2", "3", "4"}
STAGE2 = {"stmt.loop", "stmt.continue", "stmt.outlined", "stmt.call", "call.static", "call.exact", "call.recursive"}
STAGE3 = {"type.arr", "type.cls", "place.elem", "place.field", "expr.alen", "expr.newarray", "expr.multianewarray",
          "expr.new", "stmt.store", "stmt.check.nonnull", "stmt.check.index", "stmt.check.newsize", "cond.nullcmp",
          "op.isnull", "op.notnull", "constructor", "written-parameter"}
STAGE4 = {"place.static", "call.jdk", "call.cha", "call.marker", "flag.nullable", "flag.unsigned", "expr.test", "narrow",
          "sealed"}

def covered_set(root):
    """The covered set, one `<stage> <kind>` per line of the emitter's data file (section 9; docs/naming.md "The package");
    a line of another shape or of a stage outside STAGES is a failure of this reading. Returns the kinds and the table's
    highest stage."""
    out, by_stage, top = set(), {"2": set(), "3": set(), "4": set()}, 0
    for line in (root / "frontend/emit/src/main/resources/achates/emit/tv-covered.txt").read_text(encoding="utf-8").splitlines():
        if not line.strip() or line.lstrip().startswith("#"): continue
        parts = line.split()
        if len(parts) != 2 or parts[0] not in STAGES or parts[1] in out:
            fail(f"tv-covered.txt: unread line {line!r}"); continue
        out.add(parts[1]); top = max(top, int(parts[0]))
        if parts[0] in by_stage: by_stage[parts[0]].add(parts[1])
    if by_stage["2"] != STAGE2:
        fail(f"tv-covered.txt: stage-2 rows {sorted(by_stage['2'])}; design section 9 (b) lists {sorted(STAGE2)}")
    if by_stage["3"] != STAGE3:
        fail(f"tv-covered.txt: stage-3 rows {sorted(by_stage['3'])}; design section 9 (c) lists {sorted(STAGE3)}")
    if by_stage["4"] != STAGE4:
        fail(f"tv-covered.txt: stage-4 rows {sorted(by_stage['4'])}; design section 9 (d) lists {sorted(STAGE4)}")
    if top != 4:
        fail(f"tv-covered.txt: highest stage {top}; the set is filed at stage 4 (M12-T5d)")
    return out, top

COVERED, STAGE = covered_set(root)

ENTRY_RE = re.compile(r'^  , \[\((".*")\, \[([0-9, ]*)\], \[(.*)\]\)\]$')

def check_package(pkg):
    rel = pkg.relative_to(exp / "lean")
    irf = exp / "ir" / rel.parent / (rel.name + ".ir.json")
    mf = exp / "manifest" / rel.parent / (rel.name + ".manifest.json")
    if not irf.exists() or not mf.exists():
        fail(f"{rel}: no IR or manifest golden"); return None
    irb = irf.read_bytes()
    doc = json.loads(irb); man = json.loads(mf.read_bytes())
    digest = hashlib.sha256(irb).hexdigest()
    irl = (pkg / "Ir.lean").read_text(encoding="utf-8")
    m = re.search(r'\ndef sha256 : _root_\.String := "([0-9a-f]{64})"\n', irl)
    if not m or m.group(1) != digest or man["ir_sha256"] != digest:
        fail(f"{rel}: Ir.sha256 {m and m.group(1)} / IR file {digest} / manifest {man['ir_sha256']}")
    if irl.count("\ndef entries ") != 1 or irl.count("\ndef doc ") != 1 or not irl.endswith("\nend Ir\n") \
            or irl.count("\ndef helpers ") > 1:
        fail(f"{rel}: Ir.lean does not hold doc, sha256 and entries once (and helpers at most once)")
    lifted = {x["id"]: x for x in doc["methods"] if "body" in x}
    accepted = [e for e in man["methods"] if e["status"] == "ACCEPTED"]
    funs = (pkg / "Funs.lean").read_text(encoding="utf-8")
    want = []
    for e in accepted:
        params = [p["name"] for p in lifted[e["id"]]["params"] if p.get("kind") != "marker"]
        want.append((e["id"], [params.index(w) for w in e["writes"]], [word(params, w) for w in e["assumes"]]))
    # the tables after `def entries`: the entries' rows, then (since M12-T5d) `def helpers` with its rows when S* holds a
    # marker method, then `end Ir`; both of Ir.entries' type (decision "M12-T5d, marker helpers", item 2)
    tail = irl[irl.index("\ndef entries ") + 1:-len("\nend Ir\n")]
    parts = tail.split("\ndef helpers ")
    ent_text, help_text = parts[0], (("def helpers " + parts[1]) if len(parts) > 1 else None)
    if ent_text.split("\n", 1)[0] != f"def entries : {TABLE_TYPE} :=":
        fail(f"{rel}: Ir.entries is not of the type {TABLE_TYPE}")
    got = rows_of(rel, ent_text, "entries")
    if got != want:
        fail(f"{rel}: entries differ\n  got  {got[:3]}\n  want {want[:3]}")
    # the marker methods of S* (plan M12-T5d R2, R3): a lifted method with a `kind: "marker"` declaration whose function
    # Funs.lean defines (naming.md "Default-argument markers (M6)": emitted exactly when the callee is in S*); its manifest
    # entry is REJECTED (ownership.md 8, "Marker entries")
    man_by_id = {e["id"]: e for e in man["methods"]}
    markers = [x["id"] for x in doc["methods"] if "body" in x and any(p.get("kind") == "marker" for p in x["params"])
               and funs_def(funs, x["id"]) is not None]
    for mid in markers:
        if man_by_id.get(mid, {}).get("status") != "REJECTED":
            fail(f"{rel}: marker method {mid} of S* has a manifest entry that is not REJECTED")
    hrows = []
    if (help_text is not None) != bool(markers):
        fail(f"{rel}: Ir.helpers {'present' if help_text is not None else 'absent'}; S* holds {len(markers)} marker method(s)")
    if help_text is not None:
        if help_text.split("\n", 1)[0] != f"def helpers : {TABLE_TYPE} :=":
            fail(f"{rel}: Ir.helpers is not of the type {TABLE_TYPE}")
        hrows = rows_of(rel, help_text, "helpers")
        helper_tables.append(len(hrows))
        hids = [r[0] for r in hrows]
        if hids != markers:
            fail(f"{rel}: Ir.helpers rows {hids} differ from the marker methods of S* in document order {markers}")
        both = sorted(set(hids) & {g[0] for g in got})
        if both:
            fail(f"{rel}: {both[:3]} in both Ir.entries and Ir.helpers")
        wantby_acc = {w[0]: w for w in want}
        for mid, positions, words in hrows:
            if mid not in lifted: continue
            check_helper_signature(rel, lifted[mid], positions, funs)
            mine_words = helper_words(lifted[mid], doc, lifted)
            if words != mine_words:
                fail(f"{rel}: Ir.helpers {mid} words {words}; assumptions section 4 gives {mine_words}")
            for a in wantby_acc:
                if mid in calls_in(lifted[a]):
                    for w in (".extractedConstants", ".closedWorld"):
                        if w in words and w not in wantby_acc[a][2]:
                            fail(f"{rel}: Ir.helpers {mid} lists {w}, which its caller {a} does not list")
    # the accepted methods in IR order (the Tv records' order is callee-first over S*: callee_first below)
    acc_ids = {e["id"] for e in accepted}
    ir_order = [x["id"] for x in doc["methods"] if x["id"] in acc_ids]
    star_order = [x["id"] for x in doc["methods"] if x["id"] in acc_ids or x["id"] in set(markers)]
    tv = (pkg / "Tv.lean").read_text(encoding="utf-8")
    byid = {e["id"]: e for e in accepted}
    # the covered set (section 9 as amended at M12-T5d: data read by the emitter, docs/naming.md "The package"): the
    # eligible methods are the largest set of S* in which each method uses only kinds in the set and every lifted callee is
    # eligible (the fixpoint below propagates one ineligible callee to its callers); a marker method is eligible without a
    # record; an accepted method is covered exactly when it is eligible
    hpos = {r[0]: r[1] for r in hrows}
    mine = {i: kinds_of(lifted[i], doc, bool(byid[i]["writes"]) if i in byid else bool(hpos.get(i))) for i in star_order}
    # since C2-T1x (C2-T1n's validation bound; naming.md "The IR semantics", decision "C2-T1ze", item 2): a method one of
    # whose functions is in a `mutual` command above the bound has the kind `call.component`, which the covered set does
    # not hold; the blocks, their five measures and the three limits are counted on Funs.lean's text by tools/bound4.py
    above, nblocks = bound4.component_methods(funs)
    blocks_read.append(nblocks)
    for i in sorted(above):
        if i not in mine:
            fail(f"{rel}: a `mutual` command of Funs.lean holds a function of {i}, which is no method of S*"); continue
        mine[i].add("call.component"); component.append(f"{rel}: {i}")
    bound_note = f"; above the validation's bound: {above[sorted(above)[0]]}" if above else ""
    cov = {i: mine[i] <= COVERED for i in star_order}
    changed = True
    while changed:
        changed = False
        for i in star_order:
            if cov[i] and any(t in lifted and (t not in cov or not cov[t]) for t in calls_in(lifted[i])):
                cov[i] = False; changed = True
    any_cov = any(cov[i] for i in ir_order)
    # the imports: docs/naming.md "The package", the row Tv: AchatesProof, Ir, Funs (D7: "The separate Tv product may import
    # AchatesProof"); design section 7 closes each theorem `by achates_tv`, so AchatesProof must provide the tactic
    imports = "import AchatesProof\nimport Ir\nimport Funs\n\n"
    body = tv
    if tv.startswith(imports):
        body = tv[len(imports):]
        extra = re.match(r"((?:import \S+\n)+)\n", body)
        if extra:
            fail(f"{rel}: Tv.lean imports {extra.group(1).split()[1::2]} beside naming.md's AchatesProof, Ir, Funs (M12-T5a F1)")
            body = body[extra.end():]
    else:
        fail(f"{rel}: Tv.lean does not start with the three imports of naming.md's table"); return doc
    # M12-T5a F8 (round 4): after the imports, the one option Funs.lean carries for long inline statement lists and deep
    # expressions (naming.md "The package": `set_option maxRecDepth 16384`); achates_tv's simp steps traverse the record.
    option = "set_option maxRecDepth 16384\n"
    if body.startswith(option):
        body = body[len(option):]
    else:
        fail(f"{rel}: Tv.lean lacks `set_option maxRecDepth 16384` after its imports (M12-T5a F8)"); return doc
    # the header's stage: the table's highest stage (STAGE, pinned to 4) when a method of the package is covered, else 0
    head = (f"-- Translation validation, stage {STAGE if any_cov else 0} (design m12-t1 sections 7 and 9).\n"
            "-- Each record has a Lean string method id, sorted construct kinds, and coverage.\n")
    if not body.startswith(head):
        fail(f"{rel}: Tv.lean header (stage {STAGE if any_cov else 0} expected: {any_cov and 'a' or 'no'} covered method{bound_note})"); return doc
    body = body[len(head):]
    REC = re.compile(r'\n-- tv-method: (".*")\n-- tv-kinds: (.*)\n-- tv-covered: (yes|no)\n'
                     r'(theorem (\S+)\.tv : _root_\.Sem\.tv _root_\.Ir\.doc (".*") _root_\.(\S+) \[([^\]]*)\] \[([^\]]*)\] := by\n  achates_tv\n)?')
    # since M12-T5d round 2 (decision items 10 to 19; plan R1'): between the records, one helper line per eligible marker
    # method, `achates_tv_helper _root_.Ir.doc "<id>" _root_.<f>`; nothing else
    # since C2-T1n (decision "C2-T1m", item 1 (a) and (b)): also preparation lines, one library command each (prep_ok)
    ITEM = re.compile(REC.pattern + r'|\nachates_tv_helper _root_\.Ir\.doc (".*") _root_\.(\S+)\n'
                      r'|\n?(achates_tv_(?!helper )[a-z_]+(?: [^\n]*)?)\n')
    items = [m for m in ITEM.finditer(body)]
    preps = [m.group(12) for m in items if m.group(12) is not None]
    if preps: prep_lines.append(len(preps))
    if "".join(m.group(0) for m in items) != body or not all(prep_ok(p) for p in preps):
        fail(f"{rel}: Tv.lean holds more than the header, the records, their theorems and the helper lines (section 7's form)")
    if preps and not any_cov:
        fail(f"{rel}: {len(preps)} preparation line(s) at stage 0 (no covered method)")
    items = [m for m in items if m.group(12) is None]
    recs = [m for m in items if m.group(1) is not None]
    hlines = [m for m in items if m.group(10) is not None]
    ids = [lean_str(m.group(1)[1:-1]) for m in recs]
    marker_set = set(markers)
    eligible_markers = [i for i in star_order if i in marker_set and cov[i]]
    line_ids = [lean_str(m.group(10)[1:-1]) for m in hlines]
    helper_lines.append(len(hlines)) if help_text is not None else None
    lines_ok = True
    if hlines and not any_cov:
        fail(f"{rel}: {len(hlines)} helper line(s) at stage 0 (no covered method)"); lines_ok = False
    for m, i in zip(hlines, line_ids):
        if i in byid:
            fail(f"{rel}: helper line for {i}, an accepted method"); lines_ok = False
        elif i not in hpos:
            fail(f"{rel}: helper line for {i}, which has no Ir.helpers row"); lines_ok = False
        elif i not in eligible_markers:
            fail(f"{rel}: helper line for {i}, a marker method that is not eligible (kinds outside the set: {sorted(mine[i] - COVERED)})"); lines_ok = False
        fd = funs_def(funs, i)
        if fd is None or fd[0] != m.group(11):
            fail(f"{rel}: helper line for {i} names _root_.{m.group(11)}; Funs.lean defines {fd[0] if fd else 'no function for it'}"); lines_ok = False
    for i in sorted(set(line_ids)):
        if line_ids.count(i) > 1:
            fail(f"{rel}: helper line for {i} written {line_ids.count(i)} times"); lines_ok = False
    if any_cov:
        for i in eligible_markers:
            if i not in line_ids:
                fail(f"{rel}: no helper line for {i}, an eligible marker method"); lines_ok = False
    # the records' order: plan/M12-tasks.md "## M12-T4" item 2, one theorem per accepted method "callee-first"; the
    # emitter's reading (TvEmitter.proofOrder; docs/notes/m12-t5d.md checkpoint 72): the lifted call edges' strongly
    # connected components, callees before callers, a component whole and in document order. Until M12-T5d the records
    # stood in IR order (the two coincide with no theorem). Pinned: the accepted set, each once; a component's members
    # consecutive in IR order; every accepted callee outside the caller's component before it; the first unemitted method in
    # IR order closes the block of what it reaches. No rule orders two independent components: not pinned.
    if sorted(ids) != sorted(ir_order):
        fail(f"{rel}: Tv records {sorted(set(ids) ^ set(ir_order))[:4]} differ from the accepted methods")
    elif lines_ok:
        seq = [lean_str((m.group(1) if m.group(1) is not None else m.group(10))[1:-1]) for m in items]
        bad = callee_first(seq, star_order, set(ir_order) | set(line_ids), lifted)
        if bad:
            fail(f"{rel}: Tv records and helper lines are not callee-first: {bad}")
    wantby = {w[0]: w for w in want}
    for m in recs:
        i = lean_str(m.group(1)[1:-1])
        if i not in byid: continue
        ks = m.group(2).split(",") if m.group(2) else []
        if ks != sorted(ks):
            fail(f"{rel}: {i} kinds not sorted")
        theirs = set(ks)
        if "call.overlap" in theirs:
            overlaps.append(f"{rel}: {i}")
        if theirs - {"call.overlap"} != mine[i]:
            fail(f"{rel}: {i} kinds: product-only {sorted(theirs - mine[i] - {'call.overlap'})}, reading-only {sorted(mine[i] - theirs)}"
                 + (bound_note if "call.component" in theirs ^ mine[i] else ""))
        covered = cov[i] and "call.overlap" not in theirs
        if (m.group(3) == "yes") != covered:
            fail(f"{rel}: {i} tv-covered {m.group(3)}; the covered set and its kinds say {'yes' if covered else 'no'}"
                 f" (kinds outside the set: {sorted(mine[i] - COVERED)})")
        if (m.group(4) is not None) != (m.group(3) == "yes"):
            fail(f"{rel}: {i} tv-covered {m.group(3)} but {'a' if m.group(4) else 'no'} theorem follows"); continue
        if m.group(4) is None: continue
        # the theorem (section 7): the function's name with the component tv, the method's id, the function, the manifest's
        # writes as positions and its assumes as Sem.Word, as Ir.entries holds them; the function is a definition of Funs
        name = byid[i]["lean"]
        _, ws, words = wantby[i]
        if m.group(5) != name or m.group(7) != name:
            fail(f"{rel}: {i} theorem names {m.group(5)}.tv : ... {m.group(7)}; the manifest's lean name is {name}")
        if lean_str(m.group(6)[1:-1]) != i:
            fail(f"{rel}: {i} theorem states the id {m.group(6)}")
        if m.group(8) != ", ".join(str(x) for x in ws) or m.group(9) != ", ".join(words):
            fail(f"{rel}: {i} theorem lists [{m.group(8)}] [{m.group(9)}]; the manifest gives {ws} {words}")
        if not re.search(r"^def " + re.escape(name) + r"(?: |$)", funs, re.M):
            fail(f"{rel}: {i} theorem is about {name}, which Funs.lean does not define")
    return doc

overlaps, helper_tables, helper_lines, prep_lines, blocks_read, component = [], [], [], [], [], []
pkgs = sorted(p.parent for p in (exp / "lean").rglob("Ir.lean"))
n = 0
for pkg in pkgs:
    try:
        check_package(pkg); n += 1
    except Exception as e:  # a golden this reading cannot read is a failure
        fail(f"{pkg.relative_to(exp / 'lean')}: {type(e).__name__}: {e}")

if base:
    st = subprocess.run(["git", "-C", str(root), "diff", "--name-status", "--no-renames", base + "...HEAD", "--",
                         "tests/fixtures/expected"], capture_output=True, text=True, check=True).stdout.splitlines()
    want = set()
    for pkg in pkgs:
        r = pkg.relative_to(root)
        want |= {("A", f"{r}/Ir.lean"), ("A", f"{r}/Tv.lean"), ("M", f"{r}/Main.lean")}
    have = {tuple(l.split("\t", 1)) for l in st}
    if have != want:
        fail(f"golden paths: {len(have - want)} unexpected, e.g. {sorted(have - want)[:5]}; {len(want - have)} missing, e.g. {sorted(want - have)[:5]}")
    old_line = "  _root_.Bridge.serve _root_.registry args\n"
    new_lines = ("  match args with\n"
                 "  | [\"--sem\", \"print\"] => do\n"
                 "    let out ← _root_.IO.getStdout\n"
                 "    out.putStr (_root_.Sem.Ir.canonical _root_.Ir.doc)\n"
                 "    return 0\n"
                 "  | \"--sem\" :: \"run\" :: rest =>\n"
                 "    _root_.Bridge.serve (_root_.Ir.entries.map fun e =>\n"
                 "      (e.1, _root_.Sem.entry _root_.Ir.doc e.1 e.2.1)) rest\n"
                 "  | _ => _root_.Bridge.serve _root_.registry args\n")
    paths = [str((pkg / "Main.lean").relative_to(root)) for pkg in pkgs]
    proc = subprocess.run(["git", "-C", str(root), "cat-file", "--batch"], input="".join(f"{base}:{p}\n" for p in paths).encode(),
                          capture_output=True, check=True).stdout
    off = 0
    for p in paths:
        hdr_end = proc.index(b"\n", off); hdr = proc[off:hdr_end].split()
        size = int(hdr[2]); old = proc[hdr_end + 1:hdr_end + 1 + size].decode("utf-8"); off = hdr_end + 2 + size
        new = (root / p).read_text(encoding="utf-8")
        if old.count("import Bridge\n") != 1 or old.count(old_line) != 1 or not old.endswith(old_line):
            fail(f"{p}: base Main.lean not of the expected form"); continue
        exp_new = old.replace("import Bridge\n", "import Bridge\nimport Ir\n").replace(old_line, new_lines)
        if new != exp_new:
            fail(f"{p}: Main.lean is not the base text with the request's eleven lines")

print(f"goldens4: {n} packages read; {len(overlaps)} methods with call.overlap (not compared); "
      f"{len(helper_tables)} packages with Ir.helpers ({sum(helper_tables)} rows, {sum(helper_lines)} helper lines); "
      f"{len(prep_lines)} packages with preparation lines ({sum(prep_lines)} lines); "
      f"{sum(blocks_read)} `mutual` commands counted, {len(component)} methods of {len({c.split(': ')[0] for c in component})} "
      f"packages above the validation's bound (call.component)")
for o in overlaps[:20]:
    print("  overlap:", o)
for f in fails[:40]:
    print("FAIL", f)
if len(fails) > 40:   # the kinds of all of them, so a list cut at 40 hides none (M12-T5a: 621 of one kind)
    kinds = {}
    for f in fails:
        k = re.sub(r"^[^:]*: ", "", f)[:60]
        kinds[k] = kinds.get(k, 0) + 1
    for k, n in sorted(kinds.items(), key=lambda kv: -kv[1]):
        print(f"goldens4: {n} failure(s) of the kind: {k}")
print(f"goldens4: {len(fails)} failure(s)")
sys.exit(1 if fails else 0)

#!/usr/bin/env python3
"""Honest IR documents at the emitter's boundaries, for the M12-T7k review.

  gen_ir.py <kind> [<n> [<m>]]   > <document.ir.json>

Every document is plain achates-ir/0.1 that `achates check` accepts and
`achates lean` writes as `Ir.lean`; this helper judges nothing. Kinds:

  flat N L     one method of N assignments over L int locals (N up to 800, L
               up to 140: the sizes real code reaches), 64 of them divisions
  nest K P     K nested `if`s, each after P assignments of its level, the
               innermost returning: the statement path K*P deep in one term
               once the writer's `part` definitions are substituted
  methods N    N methods; every seventh reads its array parameter (so its
               words are nonnull/unshared), the others take none (ids m0000..). The writer
               does not chunk `Doc.methods`: the list is one literal N long
  dims D       a parameter of D array dimensions (the IR's bound is 255)
  depth D      one expression D binary operations deep (the IR's bound is 64)
  nesting K    K nested `if`s of one statement each (the IR's bound is 32)
  mixed        about 800 statements: loops, ifs, a switch, 140 locals, 64
               checked divisions, array reads: a large real method's shape
  unit P       a generated unit of P programs (C2-T1zi; decision "C2-T1zh",
               item 1), in the shape of the generator's five-program unit
               `ecj/c0000` (306 methods, 30 classes with 35 fields, 10
               constants; 265 `Nat` numerals in its records, 50 in its
               constants). Each program has 60 small methods (loops over an
               array, loops with a labelled block, readers of a constant, of a
               field and of an element, and arithmetic; their expressions and
               constants drawn from a fixed sequence, as a generator's are),
               six classes with seven fields, and two extracted constants; its
               loops, blocks and breaks carry 58 `Nat` numerals and its
               constants 10. P = 5: 300 methods (two parts of the methods
               list), 30 classes, 35 fields, 10 constants, 290 and 50 numerals;
               94,095 nodes in the document's closed term (the real unit:
               99,418)
"""
import json
import sys

I = "I"


def const(v):
    return {"k": "const", "type": I, "value": str(v)}


def load(name):
    return {"k": "load", "place": {"k": "local", "name": name}}


def binop(op, a, b):
    return {"k": "binop", "op": op, "left": a, "right": b}


def assign(name, value, line=1):
    return {"k": "assign", "local": name, "value": value, "line": line}


def ret(value, line=1):
    return {"k": "return", "value": value, "line": line}


def cmp_(op, a, b):
    return {"k": "cmp", "op": op, "left": a, "right": b}


def if_(cond, then, els, line=1):
    return {"k": "if", "cond": cond, "then": then, "else": els, "line": line}


def method(mid, params, locals_, body, ret_type=I):
    return {
        "id": mid, "compiler": "javac",
        "params": [{"name": n, "type": t, "nullable": False, "unsigned": False} for n, t in params],
        "ret": {"type": ret_type, "nullable": False, "unsigned": False},
        "locals": [{"name": n, "type": t} for n, t in locals_],
        "body": body,
    }


def first(i=None):
    """Reads its array parameter: words nonnull(0), unshared(0)."""
    name = "first" if i is None else "m%04d" % i
    return method(f"review.T7k#{name}([I)I", [("p0", "[I")], [("t1", I)], [
        {"k": "check.nonnull", "place": {"k": "local", "name": "p0"}, "line": 11},
        {"k": "check.index", "array": {"k": "local", "name": "p0"}, "index": const(0), "line": 11},
        assign("t1", {"k": "load", "place": {"k": "elem", "array": {"k": "local", "name": "p0"}, "index": const(0)}}, 11),
        ret(load("t1"), 11)])


def straight(n, locals_n, start=0, divisions=0):
    out = []
    for i in range(start, start + n):
        dst, src = f"v{i % locals_n}", f"v{(i - 1) % locals_n}" if i else "x"
        if divisions and i % max(1, n // divisions) == 0 and i // max(1, n // divisions) < divisions:
            out.append({"k": "check.divisor", "divisor": const(i + 3), "line": i + 2})
            out.append(assign(dst, binop("idiv", load(src), const(i + 3)), i + 2))
        else:
            out.append(assign(dst, binop("iadd", load(src), const(i)), i + 2))
    return out


def flat(n, locals_n):
    body = [assign("v%d" % i, const(0)) for i in range(locals_n)]
    body += straight(n - locals_n - 1, locals_n, divisions=64)
    body.append(ret(load("v0")))
    return [method("review.T7k#flat(I)I", [("x", I)], [(f"v{i}", I) for i in range(locals_n)], body), first()]


def nest(k, p):
    inner = [ret(load("v0"))]
    for level in reversed(range(k)):
        inner = straight(p, 4, start=1) + [if_(cmp_("icmpge", load("v0"), const(level)), inner, [])]
    body = [assign("v%d" % i, load("x")) for i in range(4)] + inner + [ret(const(0))]
    return [method("review.T7k#nest(I)I", [("x", I)], [(f"v{i}", I) for i in range(4)], body), first()]


def methods(n):
    out = []
    for i in range(n):
        if i % 7 == 6 or i == n - 1:
            out.append(first(i))
        else:
            out.append(method("review.T7k#m%04d()I" % i, [], [], [ret(const(i))]))
    return out


def dims(d):
    return [method("review.T7k#dims(%sI)I" % ("[" * d), [("p0", "[" * d + I)], [], [ret(const(0))]), first()]


def depth(d):
    e = load("x")
    for i in range(d - 1):
        e = binop("iadd", e, const(i)) if i % 2 else binop("ixor", const(i), e)
    return [method("review.T7k#depth(I)I", [("x", I)], [("v0", I)], [assign("v0", e), ret(load("v0"))]), first()]


def nesting(k):
    inner = [ret(load("x"))]
    for level in range(k - 1):
        inner = [if_(cmp_("icmpge", load("x"), const(level)), inner, [])]
    return [method("review.T7k#nesting(I)I", [("x", I)], [], inner + [ret(const(0))]), first()]


def mixed():
    locals_n = 140
    body = [assign("v%d" % i, load("x")) for i in range(locals_n)]
    body.append(assign("i", const(0)))
    arm = lambda s: straight(20, locals_n, start=s)
    loop_body = [if_(cmp_("icmpge", load("i"), load("x")), [{"k": "break", "target": 0}], [])]
    loop_body += straight(150, locals_n, start=1, divisions=40)
    loop_body.append({"k": "switch", "selector": load("v1"),
                      "cases": [{"keys": [str(c)], "body": arm(c * 20)} for c in range(8)],
                      "default": arm(7), "line": 5})
    loop_body.append(if_(cmp_("icmplt", load("v2"), const(0)),
                         straight(120, locals_n, start=3, divisions=12) +
                         [if_(cmp_("icmpeq", load("v3"), const(1)), straight(60, locals_n, start=5, divisions=6), arm(9))],
                         straight(40, locals_n, start=11, divisions=6)))
    loop_body.append({"k": "check.nonnull", "place": {"k": "local", "name": "p1"}, "line": 6})
    loop_body.append({"k": "check.index", "array": {"k": "local", "name": "p1"}, "index": const(0), "line": 6})
    loop_body.append(assign("v4", {"k": "load", "place": {"k": "elem", "array": {"k": "local", "name": "p1"}, "index": const(0)}}, 6))
    loop_body.append(assign("i", binop("iadd", load("i"), const(1))))
    body.append({"k": "loop", "id": 0, "body": loop_body})
    body += straight(60, locals_n, start=13)
    body.append(ret(load("v0")))
    return [method("review.T7k#mixed(I[I)I", [("x", I), ("p1", "[I")],
                   [(f"v{i}", I) for i in range(locals_n)] + [("i", I)], body), first()]


def local(name):
    return {"k": "local", "name": name}


def brk_if(cond, target):
    return if_(cond, [{"k": "break", "target": target}], [])


class Draw:
    """A fixed sequence of small numbers (a linear congruence): the same document on every run."""

    def __init__(self, seed):
        self.s = (seed * 2654435761 + 12345) % (1 << 32)

    def below(self, n):
        self.s = (self.s * 1103515245 + 12345) % (1 << 31)
        return (self.s >> 8) % n

    def pick(self, items):
        return items[self.below(len(items))]


OPS = ("iadd", "isub", "imul", "ixor", "iand", "ior")
CMPS = ("icmplt", "icmpge", "icmpeq", "icmpne", "icmpgt", "icmple")


def expr(d, names, depth):
    """An int expression over the int locals `names`, as the generator's programs have them:
    binary operations at most `depth` deep over loads and constants of -999..999."""
    if depth == 0 or d.below(4) == 0:
        return load(d.pick(names)) if d.below(3) else const(d.below(1999) - 999)
    return binop(d.pick(OPS), expr(d, names, depth - 1), expr(d, names, depth - 1))


def unit_program(p):
    """One generated program: the class `review.U<p>` and its six data classes."""
    c = "review.U%d" % p
    slash = c.replace(".", "/")
    d = Draw(p + 1)
    out = []
    # 12 loops over an array parameter: `.loop 0`, `.brk 0`.
    for j in range(12):
        names = ("s", "t1", "x", "k")
        out.append(method(f"{c}#a{j:02d}([BI)I", [("a", "[B"), ("x", I)], [("s", I), ("k", I), ("t1", I)], [
            assign("s", const(d.below(1999) - 999), 3), assign("k", const(0), 4),
            {"k": "loop", "id": 0, "body": [
                {"k": "check.nonnull", "place": local("a"), "line": 5},
                brk_if(cmp_("icmpge", load("k"), {"k": "alen", "array": local("a")}), 0),
                {"k": "check.nonnull", "place": local("a"), "line": 6},
                {"k": "check.index", "array": local("a"), "index": load("k"), "line": 6},
                assign("t1", {"k": "load", "place": {"k": "elem", "array": local("a"), "index": load("k")}}, 6),
                assign("s", binop(d.pick(OPS), load("s"), expr(d, names, 3)), 6),
                if_(cmp_(d.pick(CMPS), expr(d, names, 2), const(d.below(1999) - 999)),
                    [assign("s", expr(d, names, 2), 7)], [], 7),
                assign("k", binop("iadd", load("k"), const(1)), 5)]},
            ret(expr(d, ("s", "x"), 2), 8)]))
    # 8 loops with a labelled block inside: `.loop 0`, `.brk 0`, `.block 1`, `.brk 1`.
    for j in range(8):
        names = ("a", "b", "k0")
        out.append(method(f"{c}#h{j}(II)I", [("a", I), ("b", I)], [("k0", I)], [
            assign("k0", const(0), 3),
            {"k": "loop", "id": 0, "body": [
                assign("k0", binop("iadd", load("k0"), const(1)), 4),
                brk_if(cmp_("icmpgt", load("k0"), const(10 + d.below(30))), 0),
                {"k": "block", "id": 1, "body": [
                    brk_if(cmp_(d.pick(CMPS), binop("iand", expr(d, names, 2), const(7)), const(d.below(8))), 1),
                    assign("b", expr(d, names, 3), 6),
                    assign("a", expr(d, names, 3), 6)]},
                assign("b", binop(d.pick(OPS), load("b"), expr(d, names, 2)), 7)]},
            ret(expr(d, names, 2), 9)]))
    # 1 reader of the extracted constant TABLE (its word: extracted_constants): `.loop 0`, `.brk 0`.
    table = {"k": "load", "place": {"k": "static", "class": c, "name": "TABLE", "type": "[J"}}
    out.append(method(f"{c}#tableSum()J", [], [("s", "J"), ("i", I), ("t3", "[J"), ("t1", "[J"), ("t2", "J")], [
        assign("s", {"k": "const", "type": "J", "value": "0"}, 3), assign("i", const(0), 3),
        {"k": "loop", "id": 0, "body": [
            assign("t3", table, 4),
            {"k": "check.nonnull", "place": local("t3"), "line": 4},
            brk_if(cmp_("icmpge", load("i"), {"k": "alen", "array": local("t3")}), 0),
            assign("t1", table, 5),
            {"k": "check.nonnull", "place": local("t1"), "line": 5},
            {"k": "check.index", "array": local("t1"), "index": load("i"), "line": 5},
            assign("t2", {"k": "load", "place": {"k": "elem", "array": local("t1"), "index": load("i")}}, 5),
            assign("s", binop("ladd", load("s"), load("t2")), 5),
            assign("i", binop("iadd", load("i"), const(1)), 4)]},
        ret(load("s"), 7)], ret_type="J"))
    # 1 reader of the extracted constant GRID: its length.
    out.append(method(f"{c}#gridRows()I", [], [("t1", "[[C"), ("t2", I)], [
        assign("t1", {"k": "load", "place": {"k": "static", "class": c, "name": "GRID", "type": "[[C"}}, 3),
        {"k": "check.nonnull", "place": local("t1"), "line": 3},
        assign("t2", {"k": "alen", "array": local("t1")}, 3),
        ret(load("t2"), 3)]))
    # 7 readers of a field, one for each field of the program's classes.
    for cls, fields in (("Data", (("x", I), ("y", I))), ("Obj", (("n", I), ("w", "J"))),
                        ("Pair", (("left", I), ("right", I))), ("Point", (("value", I),))):
        for name, ty in fields:
            out.append(method(f"{c}{cls}#{name}(){ty}", [("this", f"L{slash}{cls};")], [("t1", ty)], [
                {"k": "check.nonnull", "place": local("this"), "line": 2},
                assign("t1", {"k": "load", "place": {"k": "field", "base": local("this"), "class": c + cls, "name": name}}, 2),
                ret(load("t1"), 2)], ret_type=ty))
    # 5 readers of an array's first element, and 26 of plain arithmetic: three or four statements each.
    for j in range(5):
        out.append(method(f"{c}#first{j}([I)I", [("p0", "[I")], [("t1", I)], [
            {"k": "check.nonnull", "place": local("p0"), "line": 11},
            {"k": "check.index", "array": local("p0"), "index": const(0), "line": 11},
            assign("t1", {"k": "load", "place": {"k": "elem", "array": local("p0"), "index": const(0)}}, 11),
            ret(binop(d.pick(OPS), load("t1"), const(d.below(1999) - 999)), 11)]))
    for j in range(26):
        names = ("x", "y", "u", "v")
        body = [assign("u", expr(d, ("x", "y"), 2), 2), assign("v", expr(d, ("x", "y", "u"), 3), 3)]
        for line in range(d.below(2)):
            body.append(if_(cmp_(d.pick(CMPS), expr(d, names, 2), expr(d, names, 1)),
                            [assign(d.pick(("u", "v")), expr(d, names, 3), 4 + line)],
                            [assign(d.pick(("u", "v")), expr(d, names, 2), 4 + line)], 4 + line))
        body.append(ret(expr(d, names, 2), 8))
        out.append(method(f"{c}#m{j:02d}(II)I", [("x", I), ("y", I)], [("u", I), ("v", I)], body))
    field = lambda n, t, final: {"name": n, "type": t, "final": final, "nullable": False, "unsigned": False}
    classes = [
        {"name": c + "Data", "kind": "final", "super": "java.lang.Record",
         "fields": [field("x", I, True), field("y", I, True)]},
        {"name": c + "Empty", "kind": "final", "super": c + "Shape", "fields": []},
        {"name": c + "Obj", "kind": "class", "super": "java.lang.Object",
         "fields": [field("n", I, False), field("w", "J", False)]},
        {"name": c + "Pair", "kind": "final", "super": c + "Shape",
         "fields": [field("left", I, True), field("right", I, True)]},
        {"name": c + "Point", "kind": "final", "super": c + "Shape", "fields": [field("value", I, True)]},
        {"name": c + "Shape", "kind": "abstract", "super": "java.lang.Object", "fields": [],
         "sealed": True, "permitted": [c + "Point", c + "Pair", c + "Empty"]},
    ]
    constants = [
        {"class": c, "name": "GRID", "type": "[[C", "root": 3, "arrays": [
            {"id": 0, "type": "[C", "elements": ["1"]}, {"id": 1, "type": "[C", "elements": []},
            {"id": 2, "type": "[C", "elements": ["95", "0"]}, {"id": 3, "type": "[[C", "elements": [0, 1, 2]}]},
        {"class": c, "name": "TABLE", "type": "[J", "root": 0, "arrays": [
            {"id": 0, "type": "[J", "elements": [str(p + 1), "0", "-7"]}]},
    ]
    return out, classes, constants


def unit(programs):
    ms, cs, ks = [], [], []
    for p in range(programs):
        m, c, k = unit_program(p)
        ms += m
        cs += c
        ks += k
    return {"methods": ms, "classes": cs, "constants": ks}


kinds = {"flat": flat, "nest": nest, "methods": methods, "dims": dims, "depth": depth,
         "nesting": nesting, "mixed": mixed, "unit": unit}
if len(sys.argv) < 2 or sys.argv[1] not in kinds:
    sys.exit(__doc__)
args = [int(a) for a in sys.argv[2:]]
made = kinds[sys.argv[1]](*args)
if isinstance(made, list):
    made = {"methods": made}
made["methods"] = sorted(made["methods"], key=lambda m: m["id"])
json.dump({"schema": "achates-ir/0.1", **made}, sys.stdout, indent=1)
sys.stdout.write("\n")

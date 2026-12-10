#!/usr/bin/env python3
"""Writes Rv.ir.json: one IR document (achates-ir/0.1, assembler) of stage 3's constructs (arrays, objects, fields, stores,
checks, allocation, constructors, written parameters, calls over references), each shape twice, as `rv.Ctl...` (the control,
whose theorem must close) and `rv.Plant...` (the twin whose model the pinned plants of expected/plants.tsv change; its callees
and classes are its own: `rv.Plant#...`, `rv.PlantBox`, ...), plus the `rv.Gap` methods (closing tests at the sizes real code
reaches). Usage: gen.py [--gate|--mutants] <out.ir.json>: --gate writes the gate part's subset (GATE), one package the set
builds within its CPU share; --mutants the document of the deep part's mutant step (every twin, no gap method); otherwise
everything."""
import json
import sys


def ld(n): return {"k": "load", "place": {"k": "local", "name": n}}
def c(t, v): return {"k": "const", "type": t, "value": str(v)}
def null(t): return {"k": "const", "type": t, "value": "null"}
def bi(op, a, b): return {"k": "binop", "op": op, "left": a, "right": b}
def cv(op, e): return {"k": "conv", "op": op, "arg": e}
def asg(x, e): return {"k": "assign", "local": x, "value": e}
def ret(e): return {"k": "return", "value": e}
def retv(): return {"k": "return"}
def loop(i, b): return {"k": "loop", "id": i, "body": b}
def brk(i): return {"k": "break", "target": i}
def cmp(op, a, b): return {"k": "cmp", "op": op, "left": a, "right": b}
def ite(op, a, b, t, e): return {"k": "if", "cond": cmp(op, a, b), "then": t, "else": e}
def ifnull(op, e, t, el): return {"k": "if", "cond": {"k": "nullcmp", "op": op, "arg": e}, "then": t, "else": el}
def throw(cls="java.lang.IllegalArgumentException"): return {"k": "throw", "class": cls}
def elem(a, i): return {"k": "elem", "array": {"k": "local", "name": a}, "index": i}
def field(b, cls, n): return {"k": "field", "base": {"k": "local", "name": b}, "class": cls, "name": n}
def ldp(p): return {"k": "load", "place": p}
def store(p, v): return {"k": "store", "place": p, "value": v}
def alen(a): return {"k": "alen", "array": {"k": "local", "name": a}}
def newarr(t, n): return {"k": "newarray", "type": t, "length": n}
def multi(t, *ns): return {"k": "multianewarray", "type": t, "lengths": list(ns)}
def new(cls): return {"k": "new", "class": cls}
def nn(a): return {"k": "check.nonnull", "place": {"k": "local", "name": a}}
def ci(a, i): return {"k": "check.index", "array": {"k": "local", "name": a}, "index": i}
def cns(n): return {"k": "check.newsize", "length": n}
def cdiv(e): return {"k": "check.divisor", "divisor": e}
def callx(target, *args): return {"k": "call", "target": target, "args": list(args)}  # a static callee of the twin: `#name(sig)`
def callst(target, *args): return callx(target, *args)
def ctor(cls, this, *args): return {"k": "call", "target": f"rv.{cls}#<init>(" + "".join(SIGS[cls]) + ")V", "args": [ld(this)] + list(args), "dispatch": "exact"}
def asgc(x, target, *args): return asg(x, callx(target, *args))
def P(n, t): return {"name": n, "type": t, "nullable": False, "unsigned": False}
def R(t): return {"type": t, "nullable": False, "unsigned": False}
def inc(x): return asg(x, bi("iadd", ld(x), c("I", 1)))
def add(x, e): return asg(x, bi("iadd", ld(x), e))
def guard(i, bound, label): return ite("icmpge", ld(i), bound, [brk(label)], [])


# the classes, by their twin-free names; the generator prefixes the twin (rv.CtlBox, rv.PlantBox): a constructor is a method
# of its class, so a class planted through its constructor's model or its binders must belong to one twin
SIGS = {"Box": ["I", "I"], "Holder": ["I"], "Val": ["I"], "Ord": ["I", "J"], "Cell": ["J"]}
CLASSES = [
    ("Box", "final", [("x", "I", False), ("y", "I", False)]),      # an owned class with two scalar fields
    ("Box2", "final", [("x", "I", False), ("y", "I", False)]),     # the same field names in another class
    ("Holder", "final", [("arr", "[I", False)]),                  # an owned class with an array field
    ("Val", "final", [("v", "I", True)]),                          # a value class (final, every field final and scalar)
    ("Ord", "final", [("a", "I", False), ("b", "J", False)]),      # two fields of different types (the binder-order plant)
    ("Cell", "final", [("w", "J", False)]),                        # one long field (the stale-receiver plant)
]
BOX, BOX2, HOLDER, VAL, ORD, CELL = "Lrv/Box;", "Lrv/Box2;", "Lrv/Holder;", "Lrv/Val;", "Lrv/Ord;", "Lrv/Cell;"


def method(cls, name, sig, params, ret_ty, body, types, ctor_of=None):
    """`types` gives each local's type; the locals are listed in the order of their first assignment (V-LOC-1)."""
    def fix(v):
        if isinstance(v, dict):
            out = {}
            for k, x in v.items():
                if k == "target" and isinstance(x, str) and x.startswith("#"):
                    x = f"rv.{cls}{x}".replace("Lrv/", f"Lrv/{cls}")
                elif k == "target" and isinstance(x, str) and x.startswith("rv."):
                    x = x.replace("rv.", f"rv.{cls}", 1).replace("Lrv/", f"Lrv/{cls}")
                elif k in ("class", "type") and isinstance(x, str):
                    x = x.replace("rv.", f"rv.{cls}").replace("Lrv/", f"Lrv/{cls}")
                else:
                    x = fix(x)
                out[k] = x
            return out
        if isinstance(v, list):
            return [fix(x) for x in v]
        return v
    order = []

    def walk(stmts):
        for s in stmts:
            if s["k"] == "assign" and s["local"] not in order and s["local"] not in {p["name"] for p in params}:
                order.append(s["local"])
            for key in ("then", "else", "body", "default"):
                if key in s and isinstance(s[key], list):
                    walk(s[key])
            if s["k"] == "switch":
                for case in s["cases"]:
                    walk(case["body"])
    walk(body)
    owner = f"rv.{cls}{ctor_of}" if ctor_of else f"rv.{cls}"
    sig = sig.replace("Lrv/", f"Lrv/{cls}")
    mid = f"{owner}#{name}{sig}" if not ctor_of else f"{owner}#<init>{sig}"
    m = {"id": mid, "compiler": "assembler", "params": fix(params), "ret": fix(R(ret_ty)),
         "locals": [{"name": n, "type": fix({"type": types[n]})["type"]} for n in order], "body": fix(body)}
    return m


A1 = [P("a", "[I")]
A2 = [P("a", "[I"), P("b", "[I")]
# (name, signature, params, return type, body, local types[, constructor's class]); every local assigned before it is read
# (V-USE-2); a check before each heap access, division and allocation (V-NN-1, V-DIV-1, V-NEW-1); labels in pre-order.
SHAPES = [
    # ---- arrays ----
    # a read loop over the length (alen, check.nonnull, check.index, an element read)
    ("sumArr", "([I)I", A1, "I",
     [asg("s", c("I", 0)), asg("i", c("I", 0)),
      loop(0, [nn("a"), guard("i", alen("a"), 0), ci("a", ld("i")), asg("t", ldp(elem("a", ld("i")))), add("s", ld("t")), inc("i")]),
      ret(ld("s"))], {"s": "I", "i": "I", "t": "I"}),
    # a written parameter: one element store, nothing returned
    ("storeArr", "([II)V", [P("a", "[I"), P("v", "I")], "V",
     [nn("a"), ci("a", c("I", 0)), store(elem("a", c("I", 0)), ld("v")), retv()], {}),
    # two written parameters of one type (the write-back plants: dropped, swapped)
    ("storeTwo", "([I[I)V", A2, "V",
     [nn("a"), ci("a", c("I", 0)), store(elem("a", c("I", 0)), c("I", 1)), nn("b"), ci("b", c("I", 0)), store(elem("b", c("I", 0)), c("I", 2)), retv()], {}),
    ("callTwo", "([I[I)I", A2, "I",
     [callst("#storeTwo([I[I)V", ld("a"), ld("b")), nn("a"), ci("a", c("I", 0)), asg("x", ldp(elem("a", c("I", 0)))),
      nn("b"), ci("b", c("I", 0)), asg("y", ldp(elem("b", c("I", 0)))), ret(bi("iadd", bi("imul", ld("x"), c("I", 10)), ld("y")))], {"x": "I", "y": "I"}),
    # two written parameters of different types (a swap of their write-backs cannot type)
    ("storeMixed", "([I[J)V", [P("a", "[I"), P("b", "[J")], "V",
     [nn("a"), ci("a", c("I", 0)), store(elem("a", c("I", 0)), c("I", 1)), nn("b"), ci("b", c("I", 0)), store(elem("b", c("I", 0)), c("J", 2)), retv()], {}),
    ("callMixed", "([I[J)J", [P("a", "[I"), P("b", "[J")], "J",
     [callst("#storeMixed([I[J)V", ld("a"), ld("b")), nn("a"), ci("a", c("I", 0)), asg("x", ldp(elem("a", c("I", 0)))),
      nn("b"), ci("b", c("I", 0)), asg("y", ldp(elem("b", c("I", 0)))), ret(bi("ladd", cv("i2l", ld("x")), ld("y")))], {"x": "I", "y": "J"}),
    # a fresh array filled in a loop and returned (the size plant)
    ("fresh", "(I)[I", [P("n", "I")], "[I",
     [cns(ld("n")), asg("t", newarr("[I", ld("n"))), asg("i", c("I", 0)),
      loop(0, [guard("i", ld("n"), 0), nn("t"), ci("t", ld("i")), store(elem("t", ld("i")), bi("imul", ld("i"), c("I", 3))), inc("i")]),
      ret(ld("t"))], {"t": "[I", "i": "I"}),
    # a written parameter beside a returned fresh array (the binder-order plant: result and write-back of one type)
    ("mkArr", "([I)[I", A1, "[I",
     [nn("a"), ci("a", c("I", 0)), store(elem("a", c("I", 0)), c("I", 1)), cns(c("I", 2)), asg("t", newarr("[I", c("I", 2))),
      nn("t"), ci("t", c("I", 0)), store(elem("t", c("I", 0)), c("I", 7)), ret(ld("t"))], {"t": "[I"}),
    ("callMk", "([I)I", A1, "I",
     [asgc("t", "#mkArr([I)[I", ld("a")), nn("t"), ci("t", c("I", 0)), asg("r", ldp(elem("t", c("I", 0)))),
      nn("a"), ci("a", c("I", 0)), asg("q", ldp(elem("a", c("I", 0)))), ret(bi("iadd", bi("imul", ld("r"), c("I", 10)), ld("q")))], {"t": "[I", "r": "I", "q": "I"}),
    # a two-dimensional allocation, a row read, a store through the row (the counts plant)
    ("multi", "(II)I", [P("n", "I"), P("m", "I")], "I",
     [cns(ld("n")), cns(ld("m")), asg("t", multi("[[I", ld("n"), ld("m"))), nn("t"), ci("t", c("I", 0)), asg("r", ldp(elem("t", c("I", 0)))),
      nn("r"), ci("r", c("I", 0)), store(elem("r", c("I", 0)), c("I", 5)), nn("r"), ci("r", c("I", 0)), asg("x", ldp(elem("r", c("I", 0)))),
      nn("t"), nn("r"), ret(bi("iadd", bi("imul", alen("t"), c("I", 100)), bi("iadd", bi("imul", alen("r"), c("I", 10)), ld("x"))))],
     {"t": "[[I", "r": "[I", "x": "I"}),
    # an array and its element array: a written parameter through a row
    ("rowFill", "([[II)V", [P("a", "[[I"), P("v", "I")], "V",
     [nn("a"), ci("a", c("I", 0)), asg("r", ldp(elem("a", c("I", 0)))), nn("r"), ci("r", c("I", 0)), store(elem("r", c("I", 0)), ld("v")), retv()], {"r": "[I"}),
    ("callRow", "([[II)I", [P("a", "[[I"), P("v", "I")], "I",
     [callst("#rowFill([[II)V", ld("a"), ld("v")), nn("a"), ci("a", c("I", 0)), asg("r", ldp(elem("a", c("I", 0)))), nn("r"), ci("r", c("I", 0)),
      asg("x", ldp(elem("r", c("I", 0)))), ret(ld("x"))], {"r": "[I", "x": "I"}),
    # a store through one row, a read through another (a shared row would make them meet: `unshared` excludes it)
    ("rowStoreRead", "([[II)I", [P("a", "[[I"), P("v", "I")], "I",
     [nn("a"), ci("a", c("I", 0)), asg("r0", ldp(elem("a", c("I", 0)))), nn("r0"), ci("r0", c("I", 0)), store(elem("r0", c("I", 0)), ld("v")),
      nn("a"), ci("a", c("I", 1)), asg("r1", ldp(elem("a", c("I", 1)))), nn("r1"), ci("r1", c("I", 0)), asg("x", ldp(elem("r1", c("I", 0)))), ret(ld("x"))],
     {"r0": "[I", "r1": "[I", "x": "I"}),
    # a store into one parameter, a read of the other (`disjoint` on both sides)
    ("aliasStore", "([I[II)I", [P("a", "[I"), P("b", "[I"), P("v", "I")], "I",
     [nn("a"), ci("a", c("I", 0)), store(elem("a", c("I", 0)), ld("v")), nn("b"), ci("b", c("I", 0)), asg("x", ldp(elem("b", c("I", 0)))), ret(ld("x"))], {"x": "I"}),
    # a read of both parameters, no store (`disjoint` need not be assumed)
    ("lenArg", "([I[I)I", A2, "I", [nn("a"), nn("b"), ret(bi("iadd", alen("a"), alen("b")))], {}),
    # three checks in order: the exception of the first failing one wins (the check plants: dropped, hoisted)
    ("checks", "([III)I", [P("a", "[I"), P("i", "I"), P("v", "I")], "I",
     [nn("a"), cdiv(ld("v")), ci("a", ld("i")), asg("t", ldp(elem("a", ld("i")))), ret(bi("idiv", ld("t"), ld("v")))], {"t": "I"}),
    # the same, for the second check plant (each planted twin carries one plant)
    ("checksOrder", "([III)I", [P("a", "[I"), P("i", "I"), P("v", "I")], "I",
     [nn("a"), cdiv(ld("v")), ci("a", ld("i")), asg("t", ldp(elem("a", ld("i")))), ret(bi("idiv", ld("t"), ld("v")))], {"t": "I"}),
    # a store on a path a throw leaves, a second store after the throw
    ("storeThrow", "([II)I", [P("a", "[I"), P("v", "I")], "I",
     [nn("a"), ci("a", c("I", 0)), store(elem("a", c("I", 0)), c("I", 1)), ite("icmplt", ld("v"), c("I", 0), [throw()], []),
      nn("a"), ci("a", c("I", 1)), store(elem("a", c("I", 1)), c("I", 2)), ret(c("I", 0))], {}),
    # null comparisons: a null constant in a local, a parameter tested
    ("nullLocal", "([I)I", A1, "I",
     [asg("t", null("[I")), ifnull("isnull", ld("t"), [ret(c("I", 1))], []), nn("a"), ret(alen("a"))], {"t": "[I"}),
    ("notNull", "([I)I", A1, "I", [ifnull("notnull", ld("a"), [ret(c("I", 1))], []), ret(c("I", 0))], {}),
    # a written parameter in a loop, and through a recursion
    ("storeLoop", "([II)V", [P("a", "[I"), P("v", "I")], "V",
     [asg("i", c("I", 0)), loop(0, [nn("a"), guard("i", alen("a"), 0), ci("a", ld("i")), store(elem("a", ld("i")), bi("iadd", ld("v"), ld("i"))), inc("i")]), retv()], {"i": "I"}),
    ("recFill", "([II)V", [P("a", "[I"), P("i", "I")], "V",
     [nn("a"), ite("icmpge", ld("i"), alen("a"), [retv()], []), nn("a"), ci("a", ld("i")), store(elem("a", ld("i")), ld("i")),
      callst("#recFill([II)V", ld("a"), bi("iadd", ld("i"), c("I", 1))), retv()], {}),
    ("callRec", "([I)I", A1, "I",
     [callst("#recFill([II)V", ld("a"), c("I", 0)), nn("a"), ci("a", c("I", 1)), asg("x", ldp(elem("a", c("I", 1)))), ret(ld("x"))], {"x": "I"}),
    # ---- objects ----
    ("getX", f"({BOX})I", [P("p", BOX)], "I", [nn("p"), asg("t", ldp(field("p", "rv.Box", "x"))), ret(ld("t"))], {"t": "I"}),
    # a written object parameter, two fields (the field-name plant)
    ("setXY", f"({BOX}II)V", [P("p", BOX), P("a", "I"), P("b", "I")], "V",
     [nn("p"), store(field("p", "rv.Box", "x"), ld("a")), nn("p"), store(field("p", "rv.Box", "y"), ld("b")), retv()], {}),
    # a field of the same name in another class (the field-read plant)
    ("sameName", f"({BOX}{BOX2})I", [P("p", BOX), P("q", BOX2)], "I",
     [nn("p"), asg("t", ldp(field("p", "rv.Box", "x"))), nn("q"), asg("u", ldp(field("q", "rv.Box2", "x"))), ret(bi("isub", bi("imul", ld("t"), c("I", 10)), ld("u")))], {"t": "I", "u": "I"}),
    # the constructors: two stores; a store, a read of it, a dependent store
    ("init", "(II)V", [P("this", BOX), P("a", "I"), P("b", "I")], "V",
     [nn("this"), store(field("this", "rv.Box", "x"), ld("a")), nn("this"), store(field("this", "rv.Box", "y"), ld("b")), retv()], {}, "Box"),
    ("init", "(I)V", [P("this", BOX), P("a", "I")], "V",
     [nn("this"), store(field("this", "rv.Box", "x"), ld("a")), nn("this"), asg("t", ldp(field("this", "rv.Box", "x"))),
      nn("this"), store(field("this", "rv.Box", "y"), bi("imul", ld("t"), c("I", 2))), retv()], {"t": "I"}, "Box"),
    ("mkBox", f"(II){BOX}", [P("a", "I"), P("b", "I")], BOX, [asg("t", new("rv.Box")), ctor("Box", "t", ld("a"), ld("b")), ret(ld("t"))], {"t": BOX}),
    # a constructor's early store (L33, M12-T10b) before its this(...) delegation, which overwrites it; its caller
    ("init", "()V", [P("this", BOX)], "V",
     [nn("this"), store(field("this", "rv.Box", "y"), c("I", 9)), ctor("Box", "this", c("I", 1), c("I", 2)), retv()], {}, "Box"),
    ("mkBox0", "()I", [], "I",
     [asg("t", new("rv.Box")), {"k": "call", "target": "rv.Box#<init>()V", "args": [ld("t")], "dispatch": "exact"},
      nn("t"), asg("r", ldp(field("t", "rv.Box", "x"))), nn("t"), asg("q", ldp(field("t", "rv.Box", "y"))), ret(bi("iadd", bi("imul", ld("r"), c("I", 10)), ld("q")))], {"t": BOX, "r": "I", "q": "I"}),
    ("callMkBox", "(II)I", [P("a", "I"), P("b", "I")], "I",
     [asgc("t", f"#mkBox(II){BOX}", ld("a"), ld("b")), nn("t"), asg("r", ldp(field("t", "rv.Box", "x"))), nn("t"), asg("q", ldp(field("t", "rv.Box", "y"))),
      ret(bi("iadd", bi("imul", ld("r"), c("I", 10)), ld("q")))], {"t": BOX, "r": "I", "q": "I"}),
    ("mkBox1", "(I)I", [P("a", "I")], "I",
     [asg("t", new("rv.Box")), {"k": "call", "target": "rv.Box#<init>(I)V", "args": [ld("t"), ld("a")], "dispatch": "exact"},
      nn("t"), asg("q", ldp(field("t", "rv.Box", "y"))), ret(ld("q"))], {"t": BOX, "q": "I"}),
    # a written object parameter through a call, read after it
    ("callSet", f"({BOX}I)I", [P("p", BOX), P("v", "I")], "I",
     [callst(f"#setXY({BOX}II)V", ld("p"), ld("v"), bi("iadd", ld("v"), c("I", 1))), asgc("r", f"#getX({BOX})I", ld("p")),
      nn("p"), asg("q", ldp(field("p", "rv.Box", "y"))), ret(bi("iadd", bi("imul", ld("r"), c("I", 10)), ld("q")))], {"r": "I", "q": "I"}),
    # an object with an array field: the constructor moves a fresh array in; a store through the field path
    ("init", "(I)V", [P("this", HOLDER), P("n", "I")], "V",
     [cns(ld("n")), asg("t", newarr("[I", ld("n"))), nn("this"), store(field("this", "rv.Holder", "arr"), ld("t")), retv()], {"t": "[I"}, "Holder"),
    ("holderSet", f"({HOLDER}I)V", [P("h", HOLDER), P("v", "I")], "V",
     [nn("h"), asg("r", ldp(field("h", "rv.Holder", "arr"))), nn("r"), ci("r", c("I", 0)), store(elem("r", c("I", 0)), ld("v")), retv()], {"r": "[I"}),
    ("mkHolder", "(II)I", [P("n", "I"), P("v", "I")], "I",
     [asg("t", new("rv.Holder")), ctor("Holder", "t", ld("n")), callst(f"#holderSet({HOLDER}I)V", ld("t"), ld("v")),
      nn("t"), asg("r", ldp(field("t", "rv.Holder", "arr"))), nn("r"), ci("r", c("I", 0)), asg("x", ldp(elem("r", c("I", 0)))), ret(bi("iadd", bi("imul", alen("r"), c("I", 10)), ld("x")))],
     {"t": HOLDER, "r": "[I", "x": "I"}),
    # value class: a read, the Val shape k(a, b) calling g(b) with a.v == b.v allowed, and a value beside a written owned object
    ("valRead", f"({VAL})I", [P("p", VAL)], "I", [nn("p"), asg("t", ldp(field("p", "rv.Val", "v"))), ret(ld("t"))], {"t": "I"}),
    ("valPair", f"({VAL}{VAL})I", [P("a", VAL), P("b", VAL)], "I",
     [asgc("r", f"#valRead({VAL})I", ld("b")), nn("a"), asg("t", ldp(field("a", "rv.Val", "v"))), ret(bi("iadd", bi("imul", ld("r"), c("I", 10)), ld("t")))], {"r": "I", "t": "I"}),
    ("valBeside", f"({VAL}{BOX}I)I", [P("a", VAL), P("b", BOX), P("v", "I")], "I",
     [callst(f"#setXY({BOX}II)V", ld("b"), ld("v"), ld("v")), asgc("r", f"#valRead({VAL})I", ld("a")), nn("b"), asg("t", ldp(field("b", "rv.Box", "x"))),
      ret(bi("iadd", bi("imul", ld("r"), c("I", 10)), ld("t")))], {"r": "I", "t": "I"}),
    ("init", "(I)V", [P("this", VAL), P("v", "I")], "V", [nn("this"), store(field("this", "rv.Val", "v"), ld("v")), retv()], {}, "Val"),
    ("mkVal", "(I)I", [P("v", "I")], "I",
     [asg("t", new("rv.Val")), ctor("Val", "t", ld("v")), asgc("r", f"#valRead({VAL})I", ld("t")), ret(ld("r"))], {"t": VAL, "r": "I"}),
    # a class with two fields of different types (the binder-order plant, per twin)
    ("init", "(IJ)V", [P("this", ORD), P("a", "I"), P("b", "J")], "V",
     [nn("this"), store(field("this", "rv.Ord", "a"), ld("a")), nn("this"), store(field("this", "rv.Ord", "b"), ld("b")), retv()], {}, "Ord"),
    ("mkOrd", "(IJ)J", [P("a", "I"), P("b", "J")], "J",
     [asg("t", new("rv.Ord")), ctor("Ord", "t", ld("a"), ld("b")), nn("t"), asg("r", ldp(field("t", "rv.Ord", "b"))), nn("t"), asg("q", ldp(field("t", "rv.Ord", "a"))),
      ret(bi("ladd", ld("r"), cv("i2l", ld("q"))))], {"t": ORD, "r": "J", "q": "I"}),
    # a constructor storing one long field, and its caller reading it (the stale-receiver plant)
    ("init", "(J)V", [P("this", CELL), P("w", "J")], "V", [nn("this"), store(field("this", "rv.Cell", "w"), ld("w")), retv()], {}, "Cell"),
    ("mkCell", "(J)J", [P("w", "J")], "J",
     [asg("t", new("rv.Cell")), ctor("Cell", "t", ld("w")), nn("t"), asg("r", ldp(field("t", "rv.Cell", "w"))), ret(ld("r"))], {"t": CELL, "r": "J"}),
    # ---- what must stay uncovered: a call whose two reference arguments resolve to one root (two rows of one array:
    # call.overlap, design section 9), and its caller (the callee closure); one argument passed twice is the checker's refusal
    ("twoRows", "([[I)I", [P("a", "[[I")], "I",
     [nn("a"), ci("a", c("I", 0)), asg("r0", ldp(elem("a", c("I", 0)))), nn("a"), ci("a", c("I", 1)), asg("r1", ldp(elem("a", c("I", 1)))),
      callst("#storeTwo([I[I)V", ld("r0"), ld("r1")), nn("r0"), ci("r0", c("I", 0)), asg("x", ldp(elem("r0", c("I", 0)))), ret(ld("x"))], {"r0": "[I", "r1": "[I", "x": "I"}),
    ("callOverlap", "([[I)I", [P("a", "[[I")], "I", [asgc("x", "#twoRows([[I)I", ld("a")), ret(ld("x"))], {"x": "I"}),
    ("overlap", "([I)I", A1, "I",
     [callst("#storeTwo([I[I)V", ld("a"), ld("a")), nn("a"), ci("a", c("I", 0)), asg("x", ldp(elem("a", c("I", 0)))), ret(ld("x"))], {"x": "I"}),
]
UNCOVERED = ["twoRows([[I)I", "callOverlap([[I)I"]   # accepted, no theorem
REFUSED = ["overlap([I)I"]                            # the checker's ALIAS_ARGS


def gap():
    """Closing tests at real sizes (the operator's rule: up to about 800 statements, 140 locals; ten repeats test correctness)."""
    # a loop with 12 stores per pass, 12 fields written and read back, a chain of eight calls with write-backs
    stores12 = method("Gap", "stores12", "([II)I", [P("a", "[I"), P("n", "I")], "I",
                      [asg("i", c("I", 0)), asg("s", c("I", 0)),
                       loop(0, [nn("a"), guard("i", bi("isub", alen("a"), c("I", 12)), 0)]
                            + sum(([nn("a"), ci("a", bi("iadd", ld("i"), c("I", k))), store(elem("a", bi("iadd", ld("i"), c("I", k))), bi("iadd", ld("n"), c("I", k)))] for k in range(12)), [])
                            + [nn("a"), ci("a", ld("i")), asg("t", ldp(elem("a", ld("i")))), add("s", ld("t")), inc("i")]),
                       ret(ld("s"))], {"i": "I", "s": "I", "t": "I"})
    fields = [(f"f{k}", "I", False) for k in range(12)]
    wide_init = method("Gap", "init", "(I)V", [P("this", "Lrv/Wide;"), P("v", "I")], "V",
                       sum(([nn("this"), store(field("this", "rv.Wide", f"f{k}"), bi("iadd", ld("v"), c("I", k)))] for k in range(12)), []) + [retv()], {}, "Wide")
    wide_sum = method("Gap", "wideSum", "(I)I", [P("v", "I")], "I",
                      [asg("t", new("rv.Wide")), ctor("Wide", "t", ld("v")), asg("s", c("I", 0))]
                      + sum(([nn("t"), asg(f"x{k}", ldp(field("t", "rv.Wide", f"f{k}"))), add("s", ld(f"x{k}"))] for k in range(12)), []) + [ret(ld("s"))],
                      dict([("t", "Lrv/Wide;"), ("s", "I")] + [(f"x{k}", "I") for k in range(12)]))
    chain = [method("Gap", f"w{k}", "([II)V", [P("a", "[I"), P("v", "I")], "V",
                    [nn("a"), ci("a", c("I", k)), store(elem("a", c("I", k)), ld("v"))] + ([callst(f"#w{k + 1}([II)V", ld("a"), bi("iadd", ld("v"), c("I", 1)))] if k < 7 else []) + [retv()], {})
             for k in range(8)]
    chain_call = method("Gap", "chain", "([II)I", [P("a", "[I"), P("v", "I")], "I",
                        [callst("#w0([II)V", ld("a"), ld("v")), nn("a"), ci("a", c("I", 7)), asg("x", ldp(elem("a", c("I", 7)))), ret(ld("x"))], {"x": "I"})
    return [stores12, wide_init, wide_sum, chain_call] + chain, [("Wide", "final", fields)]


SIGS["Wide"] = ["I"]
GATE = {"Ctl": ["sumArr", "storeTwo", "callTwo", "fresh", "mkArr", "checks", "getX", "setXY", "rowFill"],
        "Plant": ["storeTwo", "callTwo", "fresh", "mkArr", "callMk", "multi", "checks", "getX", "setXY", "storeArr", "rowFill", "callRow"]}


def classes(cls, extra=()):
    out = []
    for name, kind, fields in list(CLASSES) + list(extra):
        out.append({"name": f"rv.{cls}{name}", "kind": kind, "super": "java.lang.Object",
                    "fields": [{"name": n, "type": t, "final": fin, "nullable": False, "unsigned": False} for n, t, fin in fields]})
    return out


def main():
    gate = sys.argv[1] == "--gate"
    mutants = sys.argv[1] == "--mutants"
    methods = []
    recs = []
    for cls in ("Ctl", "Plant"):
        for shape in SHAPES:
            if gate and shape[0] not in GATE[cls]:
                continue
            methods.append(method(cls, *shape))
        recs += classes(cls)
    if not gate and not mutants:
        ms, extra = gap()
        methods += ms
        recs += classes("Gap", extra)
    methods.sort(key=lambda m: m["id"])
    text = json.dumps(methods)
    recs = sorted((r for r in recs if f'"{r["name"]}"' in text or f'"L{r["name"].replace(".", "/")};"' in text), key=lambda r: r["name"])
    doc = {"schema": "achates-ir/0.1", "methods": methods}
    if recs:
        doc["classes"] = recs
    with open(sys.argv[-1], "w") as out:
        json.dump(doc, out, indent=1)
        out.write("\n")


main()

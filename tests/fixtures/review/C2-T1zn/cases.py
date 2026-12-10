"""Small IR documents in the form saved by the generator's differential."""
import json
import sys
from pathlib import Path

out = Path(sys.argv[1])
out.mkdir()


def constant(n):
    return dict(k="const", type="I", value=str(n))


def load(name):
    return dict(k="load", place=dict(k="local", name=name))


def method(program, signature, body, params=(), locals=()):
    return dict(id=f"gen.{program}#{signature}", compiler="javac", params=list(params),
                ret=dict(type="I", nullable=False, unsigned=False), locals=list(locals), body=body)


def param(name, typ):
    return dict(name=name, type=typ, nullable=False, unsigned=False)


def ret(expr):
    return dict(k="return", value=expr, line=7)


def save(name, methods, **other):
    doc = dict(schema="achates-ir/0.1", methods=sorted(methods, key=lambda m: m["id"]), **other)
    (out / (name + ".json")).write_text(json.dumps(doc))


def readers(name, values):
    methods, constants = [], []
    for i, n in enumerate(values):
        program = f"G{i:04d}"
        key = dict(name="BIAS", type="I", **{"class": "gen." + program})
        methods.append(method(program, "value()I", [dict(k="assign", local="t1",
                              value=dict(k="load", place=dict(k="static", **key))), ret(load("t1"))],
                              locals=[dict(name="t1", type="I")]))
        constants.append(dict(**key, value=str(n)))
    save(name, methods, constants=constants)


readers("alone", [7])
readers("beside", [7, 8])
readers("changed", [8, 7])

for n in (1, 2):
    v = "x" if n == 1 else "y"
    save(f"local{n}", [method("G0000", "value()I", [dict(k="assign", local=v, value=constant(4)), ret(load(v))],
                              locals=[dict(name=v, type="I")])])
    save(f"call{n}", [method("G0000", "callee()I", [ret(constant(n))]),
                      method("G0000", "value()I", [dict(k="assign", local="x",
                             value=dict(k="call", target="gen.G0000#callee()I", args=[])), ret(load("x"))],
                             locals=[dict(name="x", type="I")])])

for index in range(3):
    p = f"G{index:04d}"
    save(f"unit{index}", [method(p, "value()I", [ret(constant(7))])])

for name, field in (("descriptor", "x"), ("field", "y")):
    data = dict(name="gen.G0000Data", kind="final", super="java.lang.Object",
                fields=[dict(name=field, type="I", final=True, nullable=False, unsigned=False)])
    save(name, [method("G0000", "value(Lgen/G0000Data;)I", [ret(constant(0))],
                       params=[param("a", "Lgen/G0000Data;")])], classes=[data])

for name, subclass in (("leaf", False), ("subclass", True)):
    classes = [dict(name="gen.G0000", kind="class", super="java.lang.Object", fields=[])]
    if subclass:
        classes.append(dict(name="gen.G0000Point", kind="final", super="gen.G0000", fields=[]))
    # The second entry makes the owner's class record part of the IR document.
    save(name, [method("G0000", "value()I", [ret(constant(0))]),
                method("G0000", "other(Lgen/G0000;)I", [ret(constant(0))],
                       params=[param("a", "Lgen/G0000;")])], classes=classes)

# Kotlin's inline-lambda local after debug-name sanitization.
for i in range(2):
    p = f"G{i:04d}"
    v = f"_i_a__let_{p}_nullableLet_1"
    save(f"inline{i}", [method(p, "nullableLet([I)I", [dict(k="assign", local=v, value=constant(1)),
                            ret(load(v))], params=[param("a", "[I")], locals=[dict(name=v, type="I")])])

# A JVM method name can contain a percent. The replacement's escape sequence
# can itself be an ordinary method-name suffix.
for i, name in enumerate(["value%G", "value%G", "valueG0002"]):
    save(f"percent{i}", [method(f"G{i:04d}", name + "()I", [ret(constant(7))])])

save("wholepair", [method(p, "value()I", [ret(constant(7))]) for p in ("G0000", "G0001")])

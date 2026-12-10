#!/usr/bin/env python3
"""M12-T4 review, F3: two valid IR documents with long bodies (straight and nested), for `achates check` and `lean`.

usage: long4.py <out dir> <statements>
       long4.py <out dir> cases|fields <n>                          (round 2, F4)
Writes <out>/straight.ir.json (one method: <statements> assignments in one list) and <out>/nested.ir.json (one method:
<statements>/100 `if`s, each with 100 assignments in its `then`), in canonical bytes (ir-spec section 9).
Round 2 (F4): `cases <n>` writes <out>/cases<n>.ir.json, one method whose switch has <n> cases of one assignment each;
`fields <n>` writes <out>/fields<n>.ir.json, one class record of <n> int fields and one method taking it. Both are valid
documents in json.dumps bytes (not canonical: since F2's option B, `achates lean` takes any valid file).
"""
import json
import sys
from pathlib import Path

out = Path(sys.argv[1])
out.mkdir(parents=True, exist_ok=True)
if sys.argv[2] in ("cases", "fields"):
    shape, n = sys.argv[2], int(sys.argv[3])
    load = lambda x: {"k": "load", "place": {"k": "local", "name": x}}
    const = lambda v: {"k": "const", "type": "I", "value": str(v)}
    ret = {"k": "return", "value": load("t")}
    m = {"id": "p.Lists#f(I)I", "compiler": "javac", "params": [{"name": "a", "type": "I", "nullable": False, "unsigned": False}],
         "ret": {"type": "I", "nullable": False, "unsigned": False}, "locals": [{"name": "t", "type": "I"}]}
    d = {"schema": "achates-ir/0.1", "methods": [m]}
    if shape == "cases":
        assign = lambda i: {"k": "assign", "local": "t", "value": {"k": "binop", "op": "iadd", "left": load("t"), "right": const(i % 7)}}
        m["body"] = [{"k": "assign", "local": "t", "value": load("a")},
                     {"k": "switch", "selector": load("a"), "cases": [{"keys": [str(i)], "body": [assign(i)]} for i in range(n)],
                      "default": [assign(0)]}, ret]
    else:
        m["id"] = "p.Big#f(Lp/Big;)I"
        m["params"] = [{"name": "b", "type": "Lp/Big;", "nullable": False, "unsigned": False}]
        m["body"] = [{"k": "assign", "local": "t", "value": const(0)}, ret]
        d["classes"] = [{"name": "p.Big", "kind": "final", "super": "java.lang.Object",
                         "fields": [{"name": "f%d" % i, "type": "I", "final": False, "nullable": False, "unsigned": False} for i in range(n)]}]
    (out / ("%s%d.ir.json" % (shape, n))).write_text(json.dumps(d, indent=1) + "\n")
    sys.exit(0)
n = int(sys.argv[2])

def assign(i, ind):
    return (ind + '{"k":"assign","local":"t","value":{"k":"binop","op":"iadd","left":{"k":"load","place":{"k":"local",'
            '"name":"t"}},"right":{"k":"const","type":"I","value":"%d"}}}' % (i % 7))

def doc(body):
    return ('{\n  "schema": "achates-ir/0.1",\n  "methods": [\n    {\n      "id": "p.Long#f(I)I",\n      "compiler": "javac",\n'
            '      "params": [\n        {"name":"a","type":"I","nullable":false,"unsigned":false}\n      ],\n'
            '      "ret": {"type":"I","nullable":false,"unsigned":false},\n      "locals": [\n        {"name":"t","type":"I"}\n      ],\n'
            '      "body": [\n' + ",\n".join(body) + '\n      ]\n    }\n  ]\n}\n')

head = '        {"k":"assign","local":"t","value":{"k":"load","place":{"k":"local","name":"a"}}}'
ret = '        {"k":"return","value":{"k":"load","place":{"k":"local","name":"t"}}}'
(out / "straight.ir.json").write_text(doc([head] + [assign(i, "        ") for i in range(n)] + [ret]))
ifs = []
for j in range(n // 100):
    then = ",\n".join(assign(i, "            ") for i in range(100))
    ifs.append('        {\n          "k": "if",\n          "cond": {"k":"cmp","op":"icmplt","left":{"k":"load","place":{"k":"local",'
               '"name":"a"}},"right":{"k":"const","type":"I","value":"%d"}},\n          "then": [\n%s\n          ],\n'
               '          "else": []\n        }' % (j, then))
(out / "nested.ir.json").write_text(doc([head] + ifs + [ret]))

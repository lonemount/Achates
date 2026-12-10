#!/usr/bin/env python3
"""C1-S4-f1, reviewer's step 4: OwnArraycopyRowsMayOverlap's construct (the step 0's O1 and O2, the design note's section 11),
read from its goldens under javac, ecj and kotlinc. Not a fixture: a driver.

    python3 construct4.py <repo root>

For each reject (rowsVar, rowsLocal), in the IR golden: the method holds one call and no other, `System.arraycopy`, so it holds no
copy of 5.2's equal-path row and calls no method that could hold one; its source and destination are two different locals whose
values are the rows `m[i]` and `m[j]` of the parameter `m` under two different index parameters (paths that may overlap without
being equal). In the evidence golden: `monitor pass`, one activation, `checks [5]`, so the only finding source credited to the
activation is that call. Exit 1 on any difference.
"""
import json, sys

root = sys.argv[1] if len(sys.argv) > 1 else "."
ARRAYCOPY = "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"
PARTS = [("javac", "java/ownership/OwnArraycopyRowsMayOverlap"), ("ecj", "java/ownership/OwnArraycopyRowsMayOverlap"),
         ("kotlinc", "kotlin/ownership/OwnArraycopyRowsMayOverlap")]
REJECTS = ["rowsVar([[IIII)V", "rowsLocal([[IIII)V"]
bad = 0


def fail(msg):
    global bad
    bad += 1
    print("FAIL " + msg)


def calls(node):
    """Every call node anywhere under node (statements, expressions, nested bodies)."""
    out = []
    if isinstance(node, dict):
        if node.get("k") == "call":
            out.append(node)
        for v in node.values():
            out += calls(v)
    elif isinstance(node, list):
        for v in node:
            out += calls(v)
    return out


def row_of(body, local, depth=0):
    """The (array local, index local) whose element the local was assigned from, through local copies; None otherwise."""
    if depth > 4:
        return None
    sources = [s["value"] for s in body if s.get("k") == "assign" and s.get("local") == local]
    if len(sources) != 1:
        return None
    v = sources[0]
    if v.get("k") != "load":
        return None
    p = v["place"]
    if p.get("k") == "local":
        return row_of(body, p["name"], depth + 1)
    if p.get("k") == "elem" and p["array"].get("k") == "local" and p["index"].get("k") == "load" \
            and p["index"]["place"].get("k") == "local":
        return (p["array"]["name"], p["index"]["place"]["name"])
    return None


for compiler, stem in PARTS:
    ir = json.load(open(f"{root}/tests/fixtures/expected/ir/{compiler}/{stem}.ir.json"))
    ev = json.load(open(f"{root}/tests/fixtures/expected/evidence/{compiler}/{stem}.evidence.json"))
    methods = {m["id"].split("#", 1)[1]: m for m in ir["methods"]}
    results = {m["id"].split("#", 1)[1]: m for m in ev["methods"]}
    for part in REJECTS:
        m = methods.get(part)
        if m is None:
            fail(f"{compiler} {part}: not in the IR golden")
            continue
        cs = calls(m["body"])
        if [c["target"] for c in cs] != [ARRAYCOPY]:
            fail(f"{compiler} {part}: calls {[c['target'] for c in cs]}, want the one arraycopy and nothing else")
            continue
        args = cs[0]["args"]
        src, dst = args[0], args[2]
        if not (src.get("k") == "load" and dst.get("k") == "load" and src["place"].get("k") == "local" and dst["place"].get("k") == "local"):
            fail(f"{compiler} {part}: source or destination is not a local")
            continue
        a, b = src["place"]["name"], dst["place"]["name"]
        ra, rb = row_of(m["body"], a), row_of(m["body"], b)
        if a == b or ra is None or rb is None or ra[0] != rb[0] or ra[0] != "m" or ra[1] == rb[1] or {ra[1], rb[1]} != {"i", "j"}:
            fail(f"{compiler} {part}: source {a} = {ra}, destination {b} = {rb}: want m[i] and m[j], two paths")
            continue
        r = results.get(part)
        ok = r is not None and r["verdict"] == "REJECT" and r["reasons"] == ["ALIAS_ARGS"] and len(r["evidence"]) == 1 \
            and r["evidence"][0]["kind"] == "monitor" and r["evidence"][0]["status"] == "pass" \
            and r["evidence"][0]["detail"].endswith(": 1 activation(s), checks [5]")
        if not ok:
            fail(f"{compiler} {part}: evidence golden {r}")
            continue
        print(f"ok   {compiler} {part}: one call, System.arraycopy({a} = m[{ra[1]}], 0, {b} = m[{rb[1]}], 1, n); monitor pass, 1 activation, checks [5]")

print("construct4: ok" if bad == 0 else f"construct4: FAIL {bad}")
sys.exit(1 if bad else 0)

"""The IR shape of class D (docs/runs/c2-t1zu.md), shared by group.py and scan.py (C2-T1zu).

d_check(method, path, kind): the statement at path (an if's condition, an assignment's or a return's value) has two
divisions of the same operator whose IR operands differ but are the same once each local is replaced by the local it
was copied from by an earlier 'x = y' in the enclosing statement lists, neither assigned in between (copy-equal), and
whose operands hold a constant (with-constant). A constant's IR value (BitVec.ofInt 32 (...)) is not the model's
literal (3#32) syntactically, so lean/AchatesProof/Tv/Walk.lean 490 finds no exact match and 492-497 takes the first
definitionally equal quotient of the reversed list, the later one. With local operands only (or a conversion of one)
the exact match succeeds and the walk passes (docs/runs/c2-t1zu.md, controls c1 and c2).
"""
import json

DIVS = ("idiv", "irem", "ldiv", "lrem")


def resolve(method, path):
    """[(list, index)] from the method body down to the statement at path."""
    parts = path.strip("/").split("/")
    assert parts[0] == "body", path
    lst, levels, i = method["body"], [], 1
    while True:
        idx = int(parts[i]); i += 1
        levels.append((lst, idx))
        if i == len(parts):
            return levels
        s, key = lst[idx], parts[i]; i += 1
        if key in ("then", "else", "default", "body"):
            lst = s[key]
        elif key == "cases":
            lst = s["cases"][int(parts[i])]["body"]; i += 2
        else:
            raise ValueError(path)


def assigned(n, acc):
    if isinstance(n, dict):
        if n.get("k") == "assign":
            acc.add(n["local"])
        for v in n.values():
            assigned(v, acc)
    elif isinstance(n, list):
        for v in n:
            assigned(v, acc)
    return acc


def copies_before(levels):
    """Local -> the local it holds a copy of, at the statement (outermost list first, each list's prefix in order)."""
    copy = {}
    for lst, idx in levels:
        for s in lst[:idx]:
            if s.get("k") == "assign":
                x, v = s["local"], s["value"]
                copy = {a: b for a, b in copy.items() if a != x and b != x}
                if v.get("k") == "load" and v["place"].get("k") == "local" and v["place"]["name"] != x:
                    y = v["place"]["name"]
                    copy[x] = copy.get(y, y)
            else:
                gone = assigned(s, set())
                copy = {a: b for a, b in copy.items() if a not in gone and b not in gone}
    return copy


def divisions(e, acc):
    if isinstance(e, dict):
        if e.get("k") == "binop" and e.get("op") in DIVS:
            acc.append(e)
        for v in e.values():
            divisions(v, acc)
    elif isinstance(e, list):
        for v in e:
            divisions(v, acc)
    return acc


def canon(e, copy):
    if isinstance(e, dict):
        if e.get("k") == "load" and e["place"].get("k") == "local":
            return {"k": "load", "place": {"k": "local", "name": copy.get(e["place"]["name"], e["place"]["name"])}}
        return {k: canon(v, copy) for k, v in e.items() if k != "line"}
    if isinstance(e, list):
        return [canon(v, copy) for v in e]
    return e


def has_const(e):
    if isinstance(e, dict):
        return e.get("k") == "const" or any(has_const(v) for v in e.values())
    if isinstance(e, list):
        return any(has_const(v) for v in e)
    return False


def d_check(method, path, kind):
    levels = resolve(method, path)
    lst, idx = levels[-1]
    s = lst[idx]
    expr = {"if": s.get("cond"), "assign": s.get("value"), "return": s.get("value")}.get(kind)
    copy = copies_before(levels)
    ds = divisions(expr, [])
    differ = equal = const = 0
    for i in range(len(ds)):
        for j in range(i + 1, len(ds)):
            if ds[i]["op"] != ds[j]["op"]:
                continue
            raw = json.dumps(ds[i], sort_keys=True) != json.dumps(ds[j], sort_keys=True)
            same = json.dumps(canon(ds[i], copy), sort_keys=True) == json.dumps(canon(ds[j], copy), sort_keys=True)
            if raw:
                differ += 1
                equal += same
                const += same and has_const(ds[i]) and has_const(ds[j])
    ops = ",".join(sorted({d["op"] for d in ds}))
    return (const > 0, f"divisions={len(ds)} ops={ops or '-'} differing-same-op-pairs={differ} "
                       f"copy-equal={'yes' if equal else 'no'} with-constant={'yes' if const else 'no'} copies={','.join(f'{a}={b}' for a, b in sorted(copy.items())) or '-'}")

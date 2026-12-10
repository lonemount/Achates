"""Check 11 of index3b.py: each cited ACCEPT method shows, in its committed IR golden, the construct that docs/ownership.md
section 6's "Accepts" column gives its rule. A token in `covers` is the test writer's word; this reads what the method does.

The predicates are deliberately weak (one occurrence of the construct, no judgement of the rule): a part that fails one cites
a method that does not exercise the rule at all. The IR is tests/fixtures/expected/ir/<compiler>/<path>.ir.json
(docs/ir-spec.md sections 2 and 3), the manifest tests/fixtures/expected/manifest/<compiler>/<path>.manifest.json.
"""
import json
import os

_DOCS = {}


def _doc(root, kind, comp, path):
    key = (kind, comp, path)
    if key not in _DOCS:
        f = os.path.join(root, "tests/fixtures/expected", kind, comp, os.path.splitext(path)[0] + "." + kind + ".json")
        _DOCS[key] = json.load(open(f, encoding="utf-8")) if os.path.isfile(f) else None
    return _DOCS[key]


def _nodes(x):
    if isinstance(x, dict):
        yield x
        for v in x.values():
            yield from _nodes(v)
    elif isinstance(x, list):
        for v in x:
            yield from _nodes(v)


def _stmts(body, depth=0):
    """Each statement with its nesting depth (inside an if arm or a loop body: depth >= 1)."""
    for s in body or []:
        yield s, depth
        for k in ("then", "else", "body"):
            if isinstance(s.get(k), list):
                yield from _stmts(s[k], depth + 1)


def _root(place):
    while place and place.get("k") in ("elem", "field"):
        b = place.get("base") or place.get("array")
        if isinstance(b, dict) and b.get("k") == "load":
            b = b.get("place")
        place = b
    return place.get("name") if place and place.get("k") == "local" else None


def _isref(t):
    return isinstance(t, str) and (t.startswith("[") or t.startswith("L"))


def _types(m):
    t = {p["name"]: p["type"] for p in m.get("params", [])}
    t.update({l["name"]: l["type"] for l in m.get("locals", [])})
    return t


def _loaded_local(e):
    if isinstance(e, dict) and e.get("k") == "load" and isinstance(e.get("place"), dict) and e["place"].get("k") == "local":
        return e["place"]["name"]
    return None


def _calls(m):
    return [n for n in _nodes(m.get("body")) if n.get("k") == "call"]


def _reach(doc, mid):
    byid = {m["id"]: m for m in doc.get("methods", [])}
    seen, todo = set(), [c.get("target") for c in _calls(byid.get(mid, {}))]
    while todo:
        t = todo.pop()
        if t in seen or t not in byid:
            continue
        seen.add(t)
        todo += [c.get("target") for c in _calls(byid[t])]
    return seen


def _derived(m, seeds):
    """Locals bound to a path rooted at one of seeds (a copy, or a read of an element or field)."""
    out = set(seeds)
    changed = True
    while changed:
        changed = False
        for s, _ in _stmts(m.get("body")):
            if s.get("k") != "assign" or s.get("local") in out:
                continue
            v = s.get("value") or {}
            if v.get("k") == "load":
                r = _root(v.get("place"))
                if r in out:
                    out.add(s["local"])
                    changed = True
    return out


def _allocs(m):
    out = set()
    for s, _ in _stmts(m.get("body")):
        v = s.get("value") or {}
        if s.get("k") == "assign" and (v.get("k") in ("new", "newarray", "multianewarray")
                                         or (v.get("k") == "call" and _isref(_types(m).get(s["local"])))):
            out.add(s["local"])
    return out


def _stores(m):
    return [s for s, _ in _stmts(m.get("body")) if s.get("k") == "store"]


def p_params_borrowed(m, doc, man):
    refp = {p["name"] for p in m["params"] if _isref(p["type"])}
    der = _derived(m, refp)
    return any(_root(s.get("place")) in der for s in _stores(m)) or any(
        c.get("target", "").split("#")[1].startswith("<init>") is False and any(_loaded_local(a) in der for a in c.get("args", []))
        and _writes(man, c.get("target")) for c in _calls(m))


def _writes(man, mid):
    for e in (man or {}).get("methods", []):
        if e["id"] == mid:
            return bool(e.get("writes"))
    return False


def p_fresh(m, doc, man):
    fresh = _derived(m, _allocs(m))
    for s, _ in _stmts(m.get("body")):
        if s.get("k") == "store" and _loaded_local(s.get("value")) in fresh:
            return True
        if s.get("k") == "return" and _loaded_local(s.get("value")) in fresh:
            return True
    return False


def p_access_paths(m, doc, man):
    t = _types(m)
    reb = set()
    for s, _ in _stmts(m.get("body")):
        v = s.get("value") or {}
        if s.get("k") == "assign" and _isref(t.get(s.get("local"))) and v.get("k") == "load" and \
                (v.get("place") or {}).get("k") in ("elem", "field", "local"):
            if (v.get("place") or {}).get("k") == "local" and v["place"]["name"] == s["local"]:
                continue
            reb.add(s["local"])
    used = {_root(n.get("place")) for n in _nodes(m.get("body")) if n.get("k") in ("load", "store") and (n.get("place") or {}).get("k") in ("elem", "field")}
    used |= {n.get("array") and _root({"k": "elem", "array": n.get("array")}) for n in _nodes(m.get("body")) if n.get("k") == "alen"}
    return bool(reb & used)


def p_merge_paths(m, doc, man):
    t = _types(m)
    return any(s.get("k") == "assign" and d >= 1 and _isref(t.get(s.get("local"))) for s, d in _stmts(m.get("body")))


def p_null_elements(m, doc, man):
    for n in _nodes(m.get("body")):
        if n.get("k") == "newarray":
            return True
        if n.get("k") == "multianewarray":
            dims = len(n.get("lengths") or [])
            ty = n.get("type") or ""
            if dims and dims >= ty.count("["):
                return True
    return False


def p_nonnull_params(m, doc, man):
    refp = {p["name"] for p in m["params"] if _isref(p["type"])}
    for n in _nodes(m.get("body")):
        if n.get("k") in ("check.nonnull", "nullcmp"):
            if _root(n.get("place") or (n.get("value") or {}).get("place") or {}) in refp or _loaded_local(n.get("value")) in refp:
                return True
            if any(_loaded_local(x) in refp for x in _nodes(n) if isinstance(x, dict)):
                return True
    return False


def p_callee_models(m, doc, man):
    return bool(_calls(m))


def p_type_classes(m, doc, man):
    t = list(_types(m).values()) + [m.get("ret", {}).get("type")]
    return any(isinstance(x, str) and x.startswith("L") for x in t)


def p_field_nonnull(m, doc, man):
    cls = {c["name"]: {f["name"]: f["type"] for f in c.get("fields", [])} for c in doc.get("classes", [])}
    for s in _stores(m):
        pl = s.get("place") or {}
        if pl.get("k") == "field" and _isref(cls.get(pl.get("class"), {}).get(pl.get("name"))):
            return True
    # a constructor of a class with a field of array or class type, called here or judged itself
    def refclass(c):
        return any(_isref(ft) for ft in cls.get(c, {}).values())
    if "#<init>" in m["id"] and refclass(m["id"].split("#")[0]):
        return True
    return any("#<init>" in (c.get("target") or "") and refclass(c["target"].split("#")[0]) for c in _calls(m))


def p_call_sites(m, doc, man):
    t = _types(m)
    for c in _calls(m):
        refs = [a for a in c.get("args", []) if _isref(t.get(_loaded_local(a)))]
        if len(refs) >= 2:
            return True
    return False


def p_summaries(m, doc, man):
    if m["id"] in _reach(doc, m["id"]):
        return True
    return any(t in _reach(doc, t) for t in _reach(doc, m["id"]))


def p_dispatch(m, doc, man):
    if any(c.get("dispatch") in ("exact", "cha") for c in _calls(m)):
        return True
    for e in (man or {}).get("methods", []):
        if e["id"] == m["id"] and "closed_world" in e.get("assumes", []):
            return True
    return False


def p_identity(m, doc, man):
    return any(n.get("k") == "nullcmp" for n in _nodes(m.get("body")))


def p_exceptions(m, doc, man):
    return any(n.get("k") == "throw" for n in _nodes(m.get("body")))


def p_records(m, doc, man):
    recs = {"L" + c["name"].replace(".", "/") + ";" for c in doc.get("classes", []) if c.get("super") == "java.lang.Record"}
    t = list(_types(m).values()) + [m.get("ret", {}).get("type")]
    return any(x in recs for x in t)


PRED = {
    "params-borrowed": p_params_borrowed, "fresh-allocations": p_fresh, "access-paths": p_access_paths,
    "merge-paths": p_merge_paths, "null-elements": p_null_elements, "nonnull-params": p_nonnull_params,
    "callee-models": p_callee_models, "type-classes": p_type_classes, "field-nonnull": p_field_nonnull,
    "call-sites": p_call_sites, "summaries": p_summaries, "dispatch": p_dispatch, "identity": p_identity,
    "exceptions": p_exceptions, "records": p_records,
}


def check(root, accepts):
    """Per reference (row, file, compiler): at least one cited method shows the construct. A file's helper methods (a callee,
    a getter) are parts that carry the file's tokens without being the rule's example; the methods that show nothing are
    returned as notes, not failures."""
    bad, notes, groups = [], [], {}
    for rule, path, comp, mid in accepts:
        doc = _doc(root, "ir", comp, path)
        man = _doc(root, "manifest", comp, path)
        if doc is None:
            bad.append("%s ACCEPT %s [%s] %s: no IR golden" % (rule, path, comp, mid))
            continue
        ms = [m for m in doc.get("methods", []) if m["id"] == mid]
        if len(ms) != 1 or "body" not in ms[0]:
            bad.append("%s ACCEPT %s [%s] %s: %d lifted records in the IR golden" % (rule, path, comp, mid, len(ms)))
            continue
        hit = PRED[rule](ms[0], doc, man)
        groups.setdefault((rule, path, comp), []).append((mid, hit))
        # A cha call is listed as closed_world (section 6, dispatch; section 8).
        if any(c.get("dispatch") == "cha" for c in _calls(ms[0])):
            if not any(e["id"] == mid and "closed_world" in e.get("assumes", []) for e in (man or {}).get("methods", [])):
                bad.append("%s ACCEPT %s [%s] %s: a cha call and no closed_world" % (rule, path, comp, mid))
    for (rule, path, comp), ms in sorted(groups.items()):
        if not any(h for _, h in ms):
            bad.append("%s ACCEPT %s [%s]: none of %s shows a %s construct in its IR" % (rule, path, comp, [m for m, _ in ms], rule))
        notes += ["%s ACCEPT %s [%s] %s" % (rule, path, comp, m) for m, h in ms if not h]
    return bad, notes, len(groups)

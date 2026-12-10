"""The deep part of the M5-F3a review over the fixture corpus (not product code): the dumps that `RunCatalog --check-patches --with-waiting
--keep --only <the 21>` leaves for the control of each component and each mutant (<jp>/control-<component>/dump, <jp>/<id>/dump:
<compiler>/<path>/<Fixture>.ir.json, .manifest.json and the Lean package <Fixture>/, or <Fixture>.error), judged against each entry's bug:

  own mutants  every method whose verdict, codes, `writes` or `reads` change is one the bug reaches, in the bug's direction:
    the two ALIAS_RETURN entries: a method loses ALIAS_RETURN (a caller that was UNKNOWN_EXTERNAL on it may lose that), and no method
        loses it under both; M12-S4: a part may be the naming refusal of a method that the rule alone rejected (own_error_problem);
    the three NULL_ELEMENTS entries: a method loses NULL_ELEMENTS; -return and -store gain nothing; -maybe-null-use may gain what the
        now usable binding meets (ALIAS_RETURN, ALIAS_STORE, ALIAS_ARGS);
    the three AMBIGUOUS_PATH entries: a method loses AMBIGUOUS_PATH and may gain only ALIAS_RETURN, ALIAS_STORE or ALIAS_ARGS; no
        accepted method moves; and, since M6-G4's reviewer step on the review sets (2026-10-20), STATIC_ARRAY_WRITE at a line that
        stores into an element of an array local that may be rooted at S(F) (static_locals): the base the bug makes usable meets section
        4's write rule ("Every `store` whose base is usable calls `write(q)` ... `STATIC_ARRAY_WRITE`") and section 6's `statics`. No lifted
        document has such a store (L38 refuses it before the checker); M6-G4's document fixture DocStaticJoin does (a table joined with
        another table, a parameter, a fresh array, or two rows); the same for -maybe-null-use, whose now usable binding meets the same rules;
    -store-readonly and -move-readonly: an accepted method's `writes` shrink (-store-readonly: its `reads` may grow), a rejected one only
        loses ALIAS_ARGS (and, for -move-readonly, AMBIGUOUS_PATH: the covering it no longer ends), never a gain; or it loses
        STATIC_ARRAY_WRITE at a line (and may then be accepted) where a call's callee, accepted in both, loses from `writes` the parameter
        that an argument rooted at S(F) fills: docs/ownership.md section 6, "At a call, any summary write to an actual argument rooted at
        S(F) is the same code at the call", and section 5.1 rule 4 (C1-S2-f3, third session); never at a line that stores into a place
        rooted at S(F) itself, nor in a method the IR refuses (the frozen clause, and the lifter's L38, keep those), and it gains
        STATIC_ARRAY_WRITE at no line;
    -last-param-readonly: an accepted method with two or more `writes` loses the last, and nothing else moves; `returns.updated` is
        `writes` in every manifest;
  ir and lift mutants  every part that changes holds, in the control's document, the construct the bug reads: a J `const` outside the
    range of I; a switch with a key in -2147483647..-1 whose keys, the sign dropped, keep V-SWITCH-1's order (M12-S4, round 2's step, since
    f81188b29: has_sign_kept_switch; a part changes exactly when it holds one, and no part is an error); a field whose `final` is not its `nullable` (M12-S4, has_final_unlike_nullable); a switch whose keys are not in the order of their text; an
    array access (V-NN-1) or a division (V-DIV-1), the mutant's part then an error of that rule; a temporary `t<n>` assigned the load of
    a local (L3); an `iadd(x, k)` assigned to `x` with k in -128..-1 (L6); a `cmp` lt, ge, gt or le (L16); an iushr or lushr.
Then each entry's `caught_by`: every fixture it names (`<Fixture> (<method>, ...)` and a bare `<Fixture>`) and every method named in its
parentheses must change in some compiler's part; one that does not is a note (expected/caught-by.txt pins the notes).

usage: dumps5.py <jp dir> <set dir> [--update]          exit 0 when every check passes and the notes are the pinned ones"""
import json
import os
import re
import sys

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "M4-F4", "tools"))
import dumps4  # noqa: E402  (its `named`: the `<Fixture> (<items>)` groups of a caught_by)

OWN = ["own-off-alias-return-params-borrowed", "own-off-alias-return-fresh-moved", "own-off-null-elements-return", "own-off-null-elements-store",
       "own-off-null-elements-maybe-null-use", "own-off-ambiguous-path-merge", "own-off-ambiguous-path-slot-write-stale",
       "own-off-ambiguous-path-index-assign-stale", "own-summary-writes-store-readonly", "own-summary-writes-last-param-readonly",
       "own-summary-writes-move-readonly"]
IRL = ["ir-reader-long-const-wraps-32", "ir-reader-switch-key-sign-dropped", "ir-reader-field-final-from-nullable", "ir-writer-switch-keys-text-order",
       "ir-validator-nn1-adjacent-only", "ir-validator-div1-kill-by-read", "lift-no-freshness-store", "lift-iinc-immediate-unsigned",
       "lift-icmp-operands-swapped", "lift-iushr-as-ishr"]
ALIAS = {"ALIAS_RETURN", "ALIAS_STORE", "ALIAS_ARGS"}
SAW = "STATIC_ARRAY_WRITE"
fails = 0


def fail(msg):
    global fails
    fails += 1
    print("FAIL " + msg)


def parts(dump):
    """{<compiler>/<path>/<Fixture>: base path} of every part of a dump (a manifest, or an error)."""
    out = {}
    for d, _, files in os.walk(dump):
        for f in files:
            for ext in (".manifest.json", ".error"):
                if f.endswith(ext):
                    base = os.path.join(d, f[: -len(ext)])
                    out[os.path.relpath(base, dump)] = base
    return out


def read(path):
    return open(path, "rb").read() if os.path.isfile(path) else None


def methods(base):
    m = read(base + ".manifest.json")
    return {x["id"]: x for x in json.loads(m)["methods"]} if m else {}


def codes(x):
    return frozenset(r["code"] for r in x.get("reasons", []))


def show(x):
    return ("A w=" + ",".join(x.get("writes", []))) if x["status"] == "ACCEPTED" else "R " + ",".join(sorted(codes(x)))


def nodes(v):
    stack = [v]
    while stack:
        n = stack.pop()
        if isinstance(n, dict):
            yield n
            stack.extend(n.values())
        elif isinstance(n, list):
            stack.extend(n)


def ir_methods(base):
    t = read(base + ".ir.json")
    return {m["id"]: m for m in json.loads(t)["methods"]} if t else {}


# ---- STATIC_ARRAY_WRITE at a call (the two entries that take a write of a summary for a read)

def static_locals(m):
    """The reference locals of a method's document that may hold a reference rooted at S(F): docs/ownership.md section 6, "statics
    (M5)" (a `load static` of an array is Ref(S(F)); row loads, local copies and joins keep the root) and section 5.1 rule 6 (a call's
    result is a fresh allocation). Every such local assigned, anywhere, a value that is no call node and names a `static` place or
    such a local."""
    types = {d["name"]: d["type"] for d in m.get("params", []) + m.get("locals", [])}
    assigns = [(n["local"], n["value"]) for n in nodes(m.get("body", [])) if n.get("k") == "assign" and n["value"].get("k") != "call"
               and types.get(n["local"], "")[:1] in ("[", "L")]
    out, grew = set(), True
    while grew:
        grew = False
        for name, v in assigns:
            if name not in out and any(n.get("k") == "static" or (n.get("k") == "local" and n.get("name") in out) for n in nodes(v)):
                out.add(name)
                grew = True
    return out


def saw_lines(x):
    return {r.get("line") for r in x.get("reasons", []) if r["code"] == SAW}


def saw_gain_problems(doc, mid, x, y):
    """Why the STATIC_ARRAY_WRITE lines that y gains over x are not each at a store into an element of an array local that may be rooted
    at S(F) (the base a usable binding's rule meets: the module docstring, the AMBIGUOUS_PATH entries), or []."""
    gained = sorted(saw_lines(y) - saw_lines(x), key=str)
    if not gained:
        return []
    m = doc.get(mid)
    if m is None or "body" not in m:
        return [f"gains {SAW}, and its document refuses or does not have the method"]
    stat = static_locals(m)
    out = []
    for line in gained:
        if not any(n.get("k") == "store" and n.get("line") == line and n["place"].get("k") == "elem" and n["place"]["array"].get("name") in stat
                   for n in nodes([m.get("body", []), m.get("outlines", [])])):
            out.append(f"gains {SAW} at line {line}, which stores into no element of an array local rooted at S(F)")
    return out


def saw_problems(doc, mid, x, y, ctl, mut):
    """Why the change of a method's STATIC_ARRAY_WRITE reasons (by line) from the control's x to the mutant's y is not the bug's, or [].
    doc: the control's IR methods of the part; ctl, mut: its control and mutant manifest methods."""
    out = [f"gains {SAW} at line {line}" for line in sorted(saw_lines(y) - saw_lines(x), key=str)]
    lost = sorted(saw_lines(x) - saw_lines(y), key=str)
    m = doc.get(mid)
    if lost and (m is None or "body" not in m):
        return out + [f"loses {SAW}, which its document refuses or does not have (no checker's write)"]
    stat = static_locals(m) if lost else set()
    for line in lost:
        stmts = [n for n in nodes(m["body"]) if n.get("line") == line and n.get("k") in ("call", "assign", "store")]
        own = [n for n in stmts if n["k"] == "store" and n["place"].get("array", n["place"].get("base", {})).get("name") in stat]
        calls = [n if n["k"] == "call" else n["value"] for n in stmts if n["k"] == "call" or n["k"] == "assign" and n["value"].get("k") == "call"]
        hit = []
        for c in calls:
            f, g, callee = ctl.get(c["target"]), mut.get(c["target"]), doc.get(c["target"])
            if not (f and g and callee and f["status"] == g["status"] == "ACCEPTED"):
                continue
            gone = set(f.get("writes", [])) - set(g.get("writes", []))
            names = [d["name"] for d in callee["params"]]
            hit += [c["target"] for k, a in enumerate(c["args"]) if k < len(names) and names[k] in gone and a.get("k") == "load"
                    and a["place"].get("k") == "local" and a["place"].get("name") in stat]
        if own:
            out.append(f"loses {SAW} at line {line}, which stores into a place rooted at S(F) itself (kept by the frozen clause)")
        elif not hit:
            out.append(f"loses {SAW} at line {line}, where no call's callee loses from `writes` a parameter that an argument rooted at S(F) fills")
    return out


# ---- the construct each ir or lift bug reads, in the control's document of a part

def has_long_const(doc):
    return any(n.get("k") == "const" and n.get("type") == "J" and not -2**31 <= int(n["value"]) < 2**31 for n in nodes(doc))


def has_negative_key(doc):
    return any(n.get("k") == "switch" and any(-2**31 < int(k) < 0 for c in n["cases"] for k in c["keys"]) for n in nodes(doc))


def has_final_unlike_nullable(doc):
    """M12-S4. The reader's fault takes a field's `final` from its `nullable`, so the record it reads differs exactly for a field whose
    two flags differ. The predicate was "a field that is `final`": right while no field was `nullable` (M5), and it called the seven
    Kotlin parts with a nullable field that is not final (M6: OwnKtNullableField and others), which the fault reads as `final`,
    parts with no construct. A field that is both stays as it is under the fault, and is no construct any more."""
    return any(bool(f.get("final")) != bool(f.get("nullable")) for c in doc.get("classes", []) for f in c.get("fields", []))


def sign_dropped(key):
    """A key as the planted reader and validator read it: the '-' dropped, the rest converted unsigned (-2147483648 keeps its bits)."""
    k = int(key)
    return k if k >= 0 or k == -2**31 else -k


def switch_disordered(n):
    """Whether the keys of the switch n, read with the sign dropped, break V-SWITCH-1's order (docs/ir-spec.md section 10a: "No key
    is in two places of a `switch`. The keys of a case ascend, and the cases ascend by their first key")."""
    cases = [[sign_dropped(k) for k in c["keys"]] for c in n["cases"]]
    flat = [k for c in cases for k in c]
    firsts = [c[0] for c in cases if c]
    return (len(set(flat)) != len(flat) or any(a >= b for c in cases for a, b in zip(c, c[1:]))
            or any(a >= b for a, b in zip(firsts, firsts[1:])))


def sign_kept_switches(doc):
    """M12-S4, round 2's step. Since f81188b29 (round 1's F1) ir-reader-switch-key-sign-dropped is the reader alone, and its entry
    says: "a switch whose keys, so read, would break V-SWITCH-1 (a key in two places, a case or the cases no longer ascending) is
    read as written". So the construct the bug reads is a switch with a key in -2147483647..-1 whose keys, the sign dropped, keep
    that order: the ids of the methods with one. (Under a299d3e00's patch, which round 1 rejected, a part whose keys the dropped
    sign left out of order was the planted validator's V-SWITCH-1 and was judged as the bug's error, sign_error_problem; that
    judge is gone with the patch: an error part of this entry is a failure again, as before a299d3e00.)"""
    out = set()
    for m in doc.get("methods", []):
        for n in nodes(m):
            if (n.get("k") == "switch" and any(-2**31 < int(k) < 0 for c in n["cases"] for k in c["keys"])
                    and not switch_disordered(n)):
                out.add(m["id"])
    return out


def has_sign_kept_switch(doc):
    return bool(sign_kept_switches(doc))


def own_error_problem(v, control, err):
    """M12-S4. An own mutant's part that is an error where the control's is not (own-off-alias-return-params-borrowed on UnsupNelDetail,
    M6-T1c's fixture: 6 lines here, "the IR document changed" and "in one manifest only"). The callee `g<U+0085>` is rejected by the
    control for ALIAS_RETURN alone; the mutant accepts it, an accepted entry needs its `lean` name, and docs/naming.md ("Names", item
    3: "ASCII 0x21-0x7E, and other letters and digits of Unicode ... Any other character in a name ... is an EmitException that names
    the id") has none for it: the part is `manifest-failed`. It is the bug's when the error is that naming refusal, the method it names
    is, in the control's manifest, rejected with the one code the entry's rule gives and no other, and its name holds a character
    outside item 3. -> None, or what is wrong."""
    rule = {"own-off-alias-return": "ALIAS_RETURN", "own-off-null-elements": "NULL_ELEMENTS", "own-off-ambiguous-path": "AMBIGUOUS_PATH"}
    code = next((c for prefix, c in rule.items() if v.startswith(prefix)), None)
    text = err.decode("utf-8", "replace")
    m = re.match(r"manifest-failed: [a-z]+: (.+?): the name \".*\" has a character that the emitter does not write into a Lean name", text)
    if code is None or not m:
        return "the mutant's part is an error: " + repr(text[:160])
    x = control.get(m.group(1))
    if x is None:
        return f"the error names {m.group(1)!r}, no method of the control's manifest"
    if x["status"] == "ACCEPTED" or codes(x) != {code}:
        return f"the error names a method the control does not reject for {code} alone ({show(x)})"
    name = m.group(1).split("#", 1)[1].split("(", 1)[0]
    if all(0x21 <= ord(ch) <= 0x7e or ch.isalpha() or ch.isdigit() for ch in name):
        return f"the error names {m.group(1)!r}, whose name the emitter writes"
    return None


def has_text_disorder(doc):
    """A switch whose keys (signed order, section 9 rule 6) are not in the order of their text, in a case or across the cases."""
    for n in nodes(doc):
        if n.get("k") == "switch":
            keys = [c["keys"] for c in n["cases"]]
            firsts = [min(k) for k in keys]          # the first key of a case in the writer's text order
            if any(k != sorted(k) for k in keys) or firsts != sorted(firsts):
                return True
    return False


def has_array_access(doc):
    return any(n.get("k") in ("elem", "alen") for n in nodes(doc))


def has_division(doc):
    return any(n.get("k") == "binop" and n.get("op") in ("idiv", "irem", "ldiv", "lrem") for n in nodes(doc))


def has_fresh_temp(doc):
    """A temporary `t<n>` assigned an expression that loads a local (what L3 stores before the local is assigned)."""
    return any(n.get("k") == "assign" and re.fullmatch(r"t\d+", n.get("local", "")) and any(
        m.get("k") == "load" and m["place"].get("k") == "local" for m in nodes(n.get("value"))) for n in nodes(doc))


def has_small_decrement(doc):
    for n in nodes(doc):
        v = n.get("value") if n.get("k") == "assign" else None
        if isinstance(v, dict) and v.get("k") == "binop" and v.get("op") == "iadd":
            l, r = v["left"], v["right"]
            if l.get("k") == "load" and l["place"].get("k") == "local" and l["place"]["name"] == n["local"] \
                    and r.get("k") == "const" and r.get("type") == "I" and -128 <= int(r["value"]) <= -1:
                return True
    return False


def has_ordered_cmp(doc):
    return any(n.get("k") == "cmp" and n.get("op") in ("icmplt", "icmpge", "icmpgt", "icmple") for n in nodes(doc))


def has_ushr(doc):
    return any(n.get("k") == "binop" and n.get("op") in ("iushr", "lushr") for n in nodes(doc))


CONSTRUCT = {
    "ir-reader-long-const-wraps-32": (has_long_const, None),
    "ir-reader-switch-key-sign-dropped": (has_sign_kept_switch, None),
    "ir-reader-field-final-from-nullable": (has_final_unlike_nullable, None),
    "ir-writer-switch-keys-text-order": (has_text_disorder, "V-SWITCH-1"),
    "ir-validator-nn1-adjacent-only": (has_array_access, "V-NN-1"),
    "ir-validator-div1-kill-by-read": (has_division, "V-DIV-1"),
    "lift-no-freshness-store": (has_fresh_temp, None),
    "lift-iinc-immediate-unsigned": (has_small_decrement, None),
    "lift-icmp-operands-swapped": (has_ordered_cmp, None),
    "lift-iushr-as-ishr": (has_ushr, None),
}


def component(v):
    return v.split("-", 1)[0]


def own_judge(jp):
    ctl = parts(os.path.join(jp, "control-own", "dump"))
    changes = {v: own_entry(jp, v, ctl) for v in OWN}
    both = {k for k, (x, y) in changes[OWN[0]].items() if "ALIAS_RETURN" in codes(x)} \
        & {k for k, (x, y) in changes[OWN[1]].items() if "ALIAS_RETURN" in codes(x)}
    for p, mid in sorted(both):
        fail(f"{p} {mid}: loses ALIAS_RETURN under both ALIAS_RETURN entries (the two clauses are not disjoint)")
    return changes, ctl


def own_entry(jp, v, ctl):
    """The changed methods {(part, id): (control, mutant)} of the own entry v against the control parts ctl, each judged."""
    mut = parts(os.path.join(jp, v, "dump"))
    got, mans, docs, errors = {}, {}, {}, {}
    for p, base in ctl.items():
        if p not in mut:
            fail(f"{v}: no part {p}")
            continue
        merr = read(mut[p] + ".error")
        if merr is not None and read(base + ".error") is None:   # M12-S4: the mutant's part is an error and the control's is not
            a = methods(base)
            why = own_error_problem(v, a, merr)
            if why:
                fail(f"{v}: {p}: {why}")
            else:
                named = re.match(r"manifest-failed: [a-z]+: (.+?): the name ", merr.decode("utf-8", "replace")).group(1)
                errors[(p, named)] = (a[named], a[named])
            continue
        a, b = methods(base), methods(mut[p])
        mans[p] = (a, b)
        if read(base + ".ir.json") != read(mut[p] + ".ir.json"):
            fail(f"{v}: {p}: the IR document changed: a checker patch changes no document")
        for mid in set(a) | set(b):
            x, y = a.get(mid), b.get(mid)
            if x is None or y is None:
                fail(f"{v}: {p} {mid}: in one manifest only")
                continue
            if y["status"] == "ACCEPTED" and y.get("returns", {}).get("updated") != y.get("writes"):
                fail(f"{v}: {p} {mid}: returns.updated is not writes")
            if (x["status"], codes(x), x.get("writes"), x.get("reads")) != (y["status"], codes(y), y.get("writes"), y.get("reads")):
                got[(p, mid)] = (x, y)
    for (p, mid), (x, y) in sorted(got.items()):
        cx, cy = codes(x), codes(y)
        lost, gained = cx - cy, cy - cx
        what = f"{v}: {p} {mid}: {show(x)} -> {show(y)}"
        both = x["status"] == "ACCEPTED" and y["status"] == "ACCEPTED"
        # a method that loses its own codes may show a rejected callee's UNKNOWN_EXTERNAL; a binding that becomes usable may meet an ALIAS_* rule
        ext = {"UNKNOWN_EXTERNAL"}
        if v.startswith("own-off-alias-return"):
            ok = not both and gained <= ext and ("ALIAS_RETURN" in lost or lost == ext)
        elif v in ("own-off-null-elements-return", "own-off-null-elements-store"):
            ok = not both and gained <= ext and ("NULL_ELEMENTS" in lost or lost == ext)
        elif v == "own-off-null-elements-maybe-null-use":
            ok = not both and gained <= ALIAS | {SAW} | ext and ("NULL_ELEMENTS" in lost or lost == ext)
        elif v.startswith("own-off-ambiguous-path"):
            ok = not both and gained <= ALIAS | {SAW} | ext and ("AMBIGUOUS_PATH" in lost or lost == ext)
        elif v == "own-summary-writes-last-param-readonly":
            ok = both and len(x["writes"]) >= 2 and y["writes"] == x["writes"][:-1] and x.get("reads") == y.get("reads")
        elif v == "own-summary-writes-store-readonly":
            # a scalar store's shape moves from W to R: `writes` shrink or stay (a move kept the parameter), `reads` grow or stay
            if both:
                ok = set(y["writes"]) <= set(x["writes"]) and set(y["reads"]) >= set(x["reads"])
            else:
                ok = x["status"] != "ACCEPTED" and lost and lost <= {"ALIAS_ARGS", SAW} | ext and gained <= ext
        else:  # -move-readonly: no write(q) and no covered path ended
            if both:
                ok = set(y["writes"]) < set(x["writes"]) and x.get("reads") == y.get("reads")
            else:
                ok = x["status"] != "ACCEPTED" and lost and lost <= {"AMBIGUOUS_PATH", "ALIAS_ARGS", SAW} | ext and (
                    gained <= ext or "AMBIGUOUS_PATH" in lost and gained <= ALIAS | ext)
        why = []
        if ok and not both and v in ("own-summary-writes-store-readonly", "own-summary-writes-move-readonly"):
            if p not in docs:
                docs[p] = ir_methods(ctl[p])
            why = saw_problems(docs[p], mid, x, y, *mans[p])
        elif ok and SAW in gained:   # M6-G4: a gained STATIC_ARRAY_WRITE only where the now usable base may be rooted at S(F)
            if p not in docs:
                docs[p] = ir_methods(ctl[p])
            why = saw_gain_problems(docs[p], mid, x, y)
        if not ok:
            fail(what + ": not the bug's direction")
        elif why:
            fail(what + ": not the bug's direction (" + "; ".join(why) + ")")
    print(f"ok   {v:44s} {len(got):3d} method(s) change, each in the bug's direction"
          + (f"; {len(errors)} part(s) the mutant cannot name: {', '.join(sorted(p for p, _ in errors))}" if errors else ""))
    got.update(errors)   # the method the naming refusal names changes (it is accepted): a part and a method for the caught_by notes
    return got


def irl_judge(jp, only=None):
    """The ir and lift entries (or the one entry `only`: tools/signplants5.py) judged on the dumps under jp; {entry: its changed parts}."""
    changed = {}
    for v in IRL if only is None else [only]:
        ctl = parts(os.path.join(jp, "control-" + component(v), "dump"))
        mut = parts(os.path.join(jp, v, "dump"))
        got = set()
        nneg = 0
        for p in sorted(set(ctl) | set(mut)):
            a, b = ctl.get(p), mut.get(p)
            if a is None or b is None:
                fail(f"{v}: {p}: a part of one dump only")
                continue
            files = [".ir.json", ".manifest.json", ".error"]
            same = all(read(a + e) == read(b + e) for e in files)
            la = {f: read(os.path.join(a, f)) for f in (os.listdir(a) if os.path.isdir(a) else [])}
            lb = {f: read(os.path.join(b, f)) for f in (os.listdir(b) if os.path.isdir(b) else [])}
            doc = json.loads(read(a + ".ir.json")) if read(a + ".ir.json") else None
            if v == "ir-reader-switch-key-sign-dropped" and doc is not None and has_negative_key(doc):
                nneg += 1
            if same and la == lb:
                # M12-S4, round 2's step: the converse for this entry. The emitter reads the document's bytes with the planted reader
                # and writes every method's document into Ir.lean, so a part with a switch the bug reads cannot stay as it is
                if v == "ir-reader-switch-key-sign-dropped" and doc is not None and has_sign_kept_switch(doc):
                    fail(f"{v}: {p}: unchanged, and the control's document holds a switch the bug reads in {sorted(sign_kept_switches(doc))}")
                continue
            got.add(p)
            pred, rule = CONSTRUCT[v]
            if doc is None:
                fail(f"{v}: {p}: changed, and the control has no document for it")
            elif not pred(doc):
                fail(f"{v}: {p}: changed, and the control's document holds no construct the bug reads ({pred.__name__})")
            err = read(b + ".error")
            if rule is not None and (err is None or rule.encode() not in err):
                fail(f"{v}: {p}: changed, and the mutant's part is not an error of {rule}")
            if rule is None and err is not None and v != "lift-no-freshness-store":
                fail(f"{v}: {p}: the mutant's part is an error: {err[:160]!r}")
        changed[v] = got
        print(f"ok   {v:44s} {len(got):3d} part(s) change, each with the construct the bug reads"
              + (f"; of {nneg} part(s) with a negative key, exactly the part(s) with a switch that keeps V-SWITCH-1's order with the "
                 f"sign dropped, and none an error" if v == "ir-reader-switch-key-sign-dropped" else ""))
    return changed


def catalog(root):
    out, cur = {}, None
    for line in open(os.path.join(root, "mutation", "catalog.toml"), encoding="utf-8"):
        s = line.strip()
        if s == "[[mutant]]":
            cur = {}
        elif cur is not None and "=" in s and not s.startswith("#"):
            k, _, val = s.partition("=")
            cur[k.strip()] = val.strip().strip('"')
            if k.strip() == "caught_by":
                out[cur.get("id")] = cur["caught_by"]
    return out


def split_controls(cb):
    """Since M6-T1e part 4 (own-off-null-elements-maybe-null-use, item 5's entry): a caught_by may end with the parts that stay as they
    are (`... stay accepted, and ... stay rejected`). Its top-level `;` segments (outside parentheses) that say `stay accepted` or
    `stay rejected` are the controls; the rest are the catches. An item's leading `Java ` or `Kotlin ` (`(Java passMaybe, ...; Kotlin
    storeMaybe)`) is dropped, and `, with ` and ` and ` in parentheses split items, so that each method is read."""
    segs, depth, buf = [], 0, ""
    for c in cb:
        depth += {"(": 1, ")": -1}.get(c, 0)
        if c == ";" and depth == 0:
            segs.append(buf)
            buf = ""
        else:
            buf += c
    segs.append(buf)
    norm = [re.sub(r"(?<=[(,;]) ?(?:Java|Kotlin) (?=[a-z])", lambda m: " " if m.group(0).startswith(" ") else "", s) for s in segs]
    # `(mk, with useMk and useMkTwice)`: three items
    norm = [re.sub(r"\(([^()]*)\)", lambda m: "(" + re.sub(r",? with | and ", ", ", m.group(1)) + ")", s) for s in norm]
    controls = [s for s in norm if re.search(r"\bstay (accepted|rejected)\b", s)]
    return ";".join(s for s in norm if s not in controls), ";".join(controls)


def main():
    jp, setdir = sys.argv[1], sys.argv[2]
    update = "--update" in sys.argv
    root = os.environ.get("ACHATES_ROOT", os.path.abspath(os.path.join(setdir, "..", "..", "..", "..")))
    own, ctl_own = own_judge(jp)
    irl = irl_judge(jp)
    notes = []
    cbs = catalog(root)
    for v in OWN + IRL:
        cb = cbs.get(v, "")
        ctl = parts(os.path.join(jp, "control-" + component(v), "dump"))
        if v in OWN:
            changed_parts = {p for p, _ in own[v]}
            changed_methods = {(p, m) for p, m in own[v]}
        else:
            changed_parts = irl[v]
            changed_methods = None
        cb, controls = split_controls(cb)
        if controls and v in OWN:
            # a control that the entry says stays as it is: a change of it (a named method, or any method of a bare fixture) is a FAIL
            cgroups = {fx: names for fx, names, _ in dumps4.named(controls)}
            for fx in re.findall(r"\b([A-Z][a-z]+[A-Z][A-Za-z0-9]*)\b", controls):
                cgroups.setdefault(fx, [])
            for fx, names in sorted(cgroups.items()):
                fparts = [p for p in ctl if p.endswith("/" + fx)]
                if not fparts:
                    fail(f"{v}: the control {fx} is no part of the dumps")
                    continue
                for p, m in sorted(changed_methods):
                    if p in fparts and (not names or any(m.split("#", 1)[1].startswith(n + "(") for n in names)):
                        fail(f"{v}: {p} {m}: changes, and the entry's caught_by says it stays as it is")
                print(f"ok   {v}: the control {fx}{' (' + ', '.join(names) + ')' if names else ''} checked in {len(fparts)} part(s)")
        groups = {fx: names for fx, names, _ in dumps4.named(cb)}
        for fx in re.findall(r"\b([A-Z][a-z]+[A-Z][A-Za-z0-9]*)\b", cb):
            groups.setdefault(fx, [])
        for fx, names in sorted(groups.items()):
            fparts = [p for p in ctl if p.endswith("/" + fx)]
            if not fparts:
                notes.append(f"{v}: {fx} is no part of the dumps")
                continue
            if not any(p in changed_parts for p in fparts):
                notes.append(f"{v}: {fx} does not change under the mutant")
                continue
            for name in names:
                exists = any(m.split("#", 1)[1].startswith(name + "(") for p in fparts for m in methods(ctl[p]))
                if not exists:
                    notes.append(f"{v}: {fx}.{name} is no method of its parts")
                    continue
                if changed_methods is not None:
                    hit = any(p in fparts and m.split("#", 1)[1].startswith(name + "(") for p, m in changed_methods)
                else:
                    mut = parts(os.path.join(jp, v, "dump"))
                    hit = False
                    for p in fparts:
                        if p not in irl[v]:
                            continue
                        if read(mut[p] + ".error") is not None:
                            hit = True
                            break
                        a, b = ir_methods(ctl[p]), ir_methods(mut[p])
                        for mid in a:
                            if mid.split("#", 1)[1].startswith(name + "(") and a[mid] != b.get(mid):
                                hit = True
                        # a reader's change shows in the Lean the emitter writes from the document it reads, not in the written document
                        la, lb = os.path.join(ctl[p], "Funs.lean"), os.path.join(mut[p], "Funs.lean")
                        if v.startswith("ir-reader") and read(la) != read(lb):
                            ta, tb = dumps4.defs(ctl[p]), dumps4.defs(mut[p])
                            if any(fn.split(".")[-1].startswith(name) and ta.get(fn) != tb.get(fn) for fn in set(ta) | set(tb)):
                                hit = True
                if not hit:
                    notes.append(f"{v}: {fx}.{name} does not change under the mutant")
    pin = os.path.join(setdir, "expected", "caught-by.txt")
    text = "".join(n + "\n" for n in sorted(set(notes)))
    if update:
        open(pin, "w").write(text)
    elif not os.path.isfile(pin) or open(pin).read() != text:
        fail("the caught_by notes are not expected/caught-by.txt:\n" + text)
    print(f"notes: {len(set(notes))} caught_by name(s) that a mutant leaves as they were (expected/caught-by.txt)")
    print(f"dumps5: {fails} failure(s)")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())

#!/usr/bin/env python3
"""The read-back of a Types.lean against its IR records, independent of the writer and of ClassDeclarationsTest: every
achates_class binder is its field record (IR name, Lean type, both flags exactly where one is true, record order) and every
achates_node binder is its variant (ClassTrees order: the depth-first traversal of `permitted`); the declared classes are
exactly the text's. Prints one line per mismatch with the Types.lean line number; exit 1 on any. Also `--old <main
Types.lean>`: the text converted back to the bare `structure`/`inductive` form must equal main's text (the golden move).
Usage: readback.py <X.ir.json> <Types.lean> [--old <Types.lean of main>]"""
import json, re, sys, pathlib

FORB = ("sorry", "axiom", "implemented_by", "unsafe")
LIT = r'"((?:[^"\\]|\\.)*)"'
PRIM = {"Z": "_root_.Bool", "B": "_root_.JByte", "S": "_root_.JShort", "C": "_root_.JChar", "I": "_root_.JInt", "J": "_root_.JLong"}

def unesc(s):
    out = []; i = 0
    while i < len(s):
        if s[i] == "\\":
            if s[i + 1] == "x": out.append(chr(int(s[i + 2:i + 4], 16))); i += 4
            else: out.append(s[i + 1]); i += 2
        else: out.append(s[i]); i += 1
    return "".join(out)

def lean_field(name):
    """Sem.leanField: `#` then the name, `_` after the second character of each forbidden word (ASCII case-insensitive)."""
    out = []; cs = list(name)
    while cs:
        low = "".join(c.lower() if "A" <= c <= "Z" else c for c in cs)
        if any(low.startswith(w) for w in FORB) and len(cs) >= 2:
            out.append(cs[0] + cs[1] + "_"); cs = cs[2:]
        else:
            out.append(cs[0]); cs = cs[1:]
    return "#" + "".join(out)

def comp(c):
    return c if re.match(r"^[A-Za-z_][A-Za-z0-9_]*$", c) else "«%s»" % c

def lean_class(binary):
    return ".".join(comp(c) for c in binary.split("."))

def lean_type(t):
    if t in PRIM: return PRIM[t]
    if t.startswith("["): return "_root_.JArrayRef %s" % paren(lean_type(t[1:]))
    assert t.startswith("L") and t.endswith(";"), t
    return "_root_.Option _root_.%s.«#T»" % lean_class(t[1:-1].replace("/", "."))

def paren(s):
    return "(%s)" % s if " " in s else s

def variants(classes, cls):
    out = []
    for p in classes[cls].get("permitted", []):
        if classes[p].get("sealed"): out += variants(classes, p)
        else: out.append(p)
    return out

def read(ir, types):
    doc = json.loads(pathlib.Path(ir).read_text())
    classes = {c["name"]: c for c in doc["classes"]}
    lines = pathlib.Path(types).read_text().split("\n")
    bad = []; declared = set(); i = 0
    while i < len(lines):
        l = lines[i]; i += 1
        m = re.match(r"^achates_class %s (\S+)$" % LIT, l)
        n = re.match(r"^achates_node %s (\S+)$" % LIT, l)
        if not m and not n:
            if l.startswith("achates_") or l.startswith("structure") or l.startswith("inductive") or l.startswith("instance"):
                bad.append("%s:%d: a declaration the read-back does not parse: %s" % (types, i, l))
            continue
        head = i; cls = unesc((m or n).group(1)); ident = (m or n).group(2)
        c = classes.get(cls)
        if c is None: bad.append("%s:%d: %s has no record" % (types, head, cls)); continue
        declared.add(cls)
        if ident != lean_class(cls) + ".«#T»": bad.append("%s:%d: %s declares %s" % (types, head, cls, ident))
        binders = []
        while i < len(lines) and lines[i].startswith("  ("):
            binders.append((i + 1, lines[i])); i += 1
        if m:
            if c.get("sealed"): bad.append("%s:%d: %s is a marked record, declared as a class" % (types, head, cls)); continue
            fields = c["fields"]
            if len(binders) != len(fields):
                bad.append("%s:%d: %s: %d binders, the record has %d fields" % (types, head, cls, len(binders), len(fields))); continue
            for (ln, b), f in zip(binders, fields):
                bm = re.match(r"^  \(%s : (.*?)(?:, _root_\.Bool\.(true|false), _root_\.Bool\.(true|false))?\)$" % LIT, b)
                if not bm: bad.append("%s:%d: not a binder: %s" % (types, ln, b)); continue
                name = unesc(bm.group(1))
                if name != f["name"]: bad.append("%s:%d: %s: binder is %r, the record's %r" % (types, ln, cls, name, f["name"])); continue
                want = lean_type(f["type"])
                if bm.group(2) != want: bad.append("%s:%d: %s.%s: type %s, the record's %s" % (types, ln, cls, name, bm.group(2), want))
                nullable, unsigned = bool(f.get("nullable")), bool(f.get("unsigned"))
                if bm.group(3) is None:
                    if nullable or unsigned: bad.append("%s:%d: %s.%s: flags false,false (short binder), the record %s,%s" % (types, ln, cls, name, nullable, unsigned))
                else:
                    wn, wu = bm.group(3) == "true", bm.group(4) == "true"
                    if not wn and not wu: bad.append("%s:%d: %s.%s: both flags written false: the short binder is the form" % (types, ln, cls, name))
                    elif (wn, wu) != (nullable, unsigned): bad.append("%s:%d: %s.%s: flags %s,%s, the record %s,%s" % (types, ln, cls, name, wn, wu, nullable, unsigned))
        else:
            if not c.get("sealed"): bad.append("%s:%d: %s is an unmarked record, declared as a node" % (types, head, cls)); continue
            want = variants(classes, cls); got = []
            for ln, b in binders:
                vm = re.match(r"^  \(%s (\S+)\)$" % LIT, b)
                if not vm: bad.append("%s:%d: not a variant: %s" % (types, ln, b)); continue
                v = unesc(vm.group(1)); got.append(v)
                if vm.group(2) != "_root_." + lean_class(v) + ".«#T»": bad.append("%s:%d: %s: variant %s has the type %s" % (types, ln, cls, v, vm.group(2)))
            if got != want: bad.append("%s:%d: %s: variants %s, the traversal %s" % (types, head, cls, got, want))
    return bad, declared, lines

def to_old(lines):
    """The bare form the goldens had before M12-T4c (the converter that confirmed the 566 golden moves)."""
    out = []; mode = None; vi = 0
    for l in lines:
        m = re.match(r"^achates_class %s (\S+)$" % LIT, l); n = re.match(r"^achates_node %s (\S+)$" % LIT, l)
        if m: out.append("structure %s where" % m.group(2)); mode = "c"; continue
        if n: out.append("inductive %s where" % n.group(2)); mode = "n"; vi = 0; continue
        if mode == "c" and l.startswith("  ("):
            b = re.match(r"^  \(%s : (.*?)(?:, _root_\.Bool\.(true|false), _root_\.Bool\.(true|false))?\)$" % LIT, l)
            out.append("  «%s» : %s" % (lean_field(unesc(b.group(1))), b.group(2))); continue
        if mode == "n" and l.startswith("  ("):
            v = re.match(r"^  \(%s (\S+)\)$" % LIT, l); out.append("  | «#v%d» (value : %s)" % (vi, v.group(2))); vi += 1; continue
        mode = None; out.append(l)
    return "\n".join(out)

if __name__ == "__main__":
    bad, declared, lines = read(sys.argv[1], sys.argv[2])
    if len(sys.argv) > 4 and sys.argv[3] == "--old":
        old = pathlib.Path(sys.argv[4]).read_text()
        if to_old(lines) != old: bad.append("%s: converted to the bare form, differs from %s" % (sys.argv[2], sys.argv[4]))
    for b in bad: print("FAIL " + b)
    print("readback: %d declared class(es), %d mismatch(es)" % (len(declared), len(bad)))
    sys.exit(1 if bad else 0)

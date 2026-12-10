#!/usr/bin/env python3
"""Second reading of docs/value-format.md for objects (M4-T15a), written from the text, not from frontend/value.

  codec2.py gen <seed> <tables> <cases-per-table> <dir>   writes <dir>/tables.tsv, <dir>/cases.tsv and <dir>/expected.txt
  codec2.py vectors <file>                                  the reading of each vector of an achates-value file (a self-check)

What it reads (the reviewer's reading, by section):
- 2 and 5, the signature: Z B S C I J; '[' x k + one of them, 1 <= k <= 30; 'L' + internal name + ';' (the class-file spelling: parts joined
  by '/', JVMS 4.2.1) of a codable class of the table, never under '['. Anything else, V as a parameter included, is unsupported-type.
- 5, codable: the greatest set of the table's classes in which each class is of kind final or class, has an ASCII binary name (section 7)
  and ASCII identifiers for field names, and each field is a primitive, an array of 1 to 30 dimensions of a primitive, or an object of a
  class of the set.
- 9, JSON: whitespace is space, tab and CR; a value nested more than 32 levels below the line's object is syntax, whatever it is (section 9:
  "every value counts, a scalar or a null too"; the two examples there, a 30-dimension array in args and a chain of 30 objects in args whose
  last field is null, fit, and one level more does not); a member name twice (after JSON's escapes) is duplicate-member.
- 9, the order: syntax and duplicate-member; version; the line's unknown and missing members; the outcome kind; then the values, left to
  right, depth first; an object: null is null, another JSON kind is type-mismatch, then its first member (in the line's order) that is no
  field is unknown-member, then its first field (in the class's order) that it lacks is missing-member, then the fields' values in the
  class's order.
- 9, the writer: no whitespace, the members of an object in the class's order.
"""
import json
import random
import re
import sys

VERSION = "achates-value/0.1"
MAX_DEPTH = 32
MAX_DIMS = 30
PRIMS = "ZBSCIJ"
RANGES = {"B": (-128, 127), "S": (-32768, 32767), "C": (0, 65535), "I": (-(2 ** 31), 2 ** 31 - 1), "J": (-(2 ** 63), 2 ** 63 - 1)}
IDENT = re.compile(r"[A-Za-z_$][A-Za-z0-9_$]*\Z")
NUMBER = re.compile(r"-?(0|[1-9][0-9]*)(\.[0-9]+)?([eE][+-]?[0-9]+)?")
LONG = re.compile(r"-?(0|[1-9][0-9]*)\Z")
FAIL_CODES = {"stack-overflow", "out-of-memory", "crash", "bad-class-name"}


class VErr(Exception):
    def __init__(self, ident):
        super().__init__(ident)
        self.ident = ident


def class_name_ok(name):
    return name != "" and all(IDENT.match(part) for part in name.split("."))


# ---- class tables -------------------------------------------------------------------------------------------------------

def field_type(desc):
    """The type of a field descriptor in the class-file spelling: ('prim', c), ('arr', k, c), ('obj', name), or None (not codable)."""
    k = 0
    while k < len(desc) and desc[k] == "[":
        k += 1
    base = desc[k:]
    if len(base) == 1 and base in PRIMS:
        if k == 0:
            return ("prim", base)
        return ("arr", k, base) if k <= MAX_DIMS else None
    if k == 0 and len(base) >= 3 and base[0] == "L" and base[-1] == ";":
        internal = base[1:-1]
        if "." in internal or ";" in internal or "[" in internal:
            return None
        name = internal.replace("/", ".")
        return ("obj", name) if class_name_ok(name) else None
    return None


def codable(table):
    """The codable classes of the table: the greatest set (section 5)."""
    own = {}
    for c in table:
        ok = c["kind"] in ("final", "class") and class_name_ok(c["name"])
        refs = []
        for f in c["fields"]:
            if not IDENT.match(f["name"]):
                ok = False
                continue
            t = field_type(f["type"])
            if t is None:
                ok = False
            elif t[0] == "obj":
                refs.append(t[1])
        own[c["name"]] = (ok, refs)
    s = {n for n, (ok, _) in own.items() if ok}
    changed = True
    while changed:
        changed = False
        for n in sorted(s):
            if any(r not in s for r in own[n][1]):
                s.discard(n)
                changed = True
    return s


class Table:
    def __init__(self, classes):
        self.classes = classes
        self.by_name = {c["name"]: c for c in classes}
        self.ok = codable(classes)

    def fields(self, name):
        return [(f["name"], to_type(field_type(f["type"]))) for f in self.by_name[name]["fields"]]


def to_type(ft):
    if ft[0] == "prim":
        return ft[1]
    if ft[0] == "arr":
        t = ft[2]
        for _ in range(ft[1]):
            t = ("arr", t)
        return t
    return ("obj", ft[1])


def parse_types(desc, table):
    out = []
    i = 0
    while i < len(desc):
        k = 0
        while i < len(desc) and desc[i] == "[":
            k += 1
            i += 1
        if i >= len(desc):
            raise VErr("unsupported-type")
        c = desc[i]
        i += 1
        if c in PRIMS:
            t = c
        elif c == "L":
            j = desc.find(";", i)
            if j < 0:
                raise VErr("unsupported-type")
            internal = desc[i:j]
            i = j + 1
            name = internal.replace("/", ".")
            if k > 0 or "." in internal or not class_name_ok(name) or name not in table.ok:
                raise VErr("unsupported-type")
            t = ("obj", name)
        else:
            raise VErr("unsupported-type")
        if k > MAX_DIMS:
            raise VErr("unsupported-type")
        for _ in range(k):
            t = ("arr", t)
        out.append(t)
    return out


# ---- JSON ---------------------------------------------------------------------------------------------------------------

class Parser:
    def __init__(self, s):
        self.s = s
        self.i = 0

    def ws(self):
        while self.i < len(self.s) and self.s[self.i] in " \t\r":
            self.i += 1

    def value(self, depth):
        if self.i >= len(self.s) or depth > MAX_DEPTH:
            raise VErr("syntax")
        c = self.s[self.i]
        if c == "{":
            return self.obj(depth)
        if c == "[":
            return self.arr(depth)
        if c == '"':
            return ("str", self.string())
        for word, node in (("true", ("bool", True)), ("false", ("bool", False)), ("null", ("null",))):
            if self.s.startswith(word, self.i):
                self.i += len(word)
                return node
        m = NUMBER.match(self.s, self.i)
        if c in "-0123456789" and m:
            self.i = m.end()
            return ("num", m.group(0))
        raise VErr("syntax")

    def obj(self, depth):
        self.i += 1
        members = []
        seen = set()
        self.ws()
        if self.s.startswith("}", self.i):
            self.i += 1
            return ("obj", members)
        while True:
            self.ws()
            if not self.s.startswith('"', self.i):
                raise VErr("syntax")
            k = self.string()
            self.ws()
            if not self.s.startswith(":", self.i):
                raise VErr("syntax")
            self.i += 1
            self.ws()
            v = self.value(depth + 1)
            if k in seen:
                raise VErr("duplicate-member")
            seen.add(k)
            members.append((k, v))
            self.ws()
            if self.s.startswith(",", self.i):
                self.i += 1
            elif self.s.startswith("}", self.i):
                self.i += 1
                return ("obj", members)
            else:
                raise VErr("syntax")

    def arr(self, depth):
        self.i += 1
        items = []
        self.ws()
        if self.s.startswith("]", self.i):
            self.i += 1
            return ("arr", items)
        while True:
            self.ws()
            items.append(self.value(depth + 1))
            self.ws()
            if self.s.startswith(",", self.i):
                self.i += 1
            elif self.s.startswith("]", self.i):
                self.i += 1
                return ("arr", items)
            else:
                raise VErr("syntax")

    def string(self):
        # the generator writes ASCII strings with \" \\ and \\uXXXX escapes only; anything else is outside this reading
        self.i += 1
        out = []
        while True:
            if self.i >= len(self.s):
                raise VErr("syntax")
            c = self.s[self.i]
            if c == '"':
                self.i += 1
                return "".join(out)
            if c == "\\":
                e = self.s[self.i + 1:self.i + 2]
                if e == "u":
                    hexd = self.s[self.i + 2:self.i + 6]
                    if not re.fullmatch(r"[0-9a-fA-F]{4}", hexd):
                        raise VErr("syntax")
                    out.append(chr(int(hexd, 16)))
                    self.i += 6
                    continue
                esc = {'"': '"', "\\": "\\", "/": "/", "b": "\b", "f": "\f", "n": "\n", "r": "\r", "t": "\t"}
                if e not in esc:
                    raise VErr("syntax")
                out.append(esc[e])
                self.i += 2
                continue
            if ord(c) < 0x20:
                raise VErr("syntax")
            out.append(c)
            self.i += 1


def parse(line):
    p = Parser(line)
    p.ws()
    n = p.value(0)
    p.ws()
    if p.i != len(line):
        raise VErr("syntax")
    if n[0] != "obj":
        raise VErr("syntax")
    return n[1]


# ---- values -------------------------------------------------------------------------------------------------------------

def read_value(node, t, table):
    if isinstance(t, tuple) and t[0] == "obj":
        if node[0] == "null":
            return None
        if node[0] != "obj":
            raise VErr("type-mismatch")
        fields = table.fields(t[1])
        names = [f for f, _ in fields]
        for k, _ in node[1]:
            if k not in names:
                raise VErr("unknown-member")
        have = dict(node[1])
        for f in names:
            if f not in have:
                raise VErr("missing-member")
        return ("obj", [(f, read_value(have[f], ft, table)) for f, ft in fields])
    if isinstance(t, tuple) and t[0] == "arr":
        if node[0] == "null":
            return None
        if node[0] != "arr":
            raise VErr("type-mismatch")
        return ("arr", [read_value(x, t[1], table) for x in node[1]])
    if t == "Z":
        if node[0] != "bool":
            raise VErr("type-mismatch")
        return ("z", node[1])
    if t == "J":
        if node[0] != "str":
            raise VErr("type-mismatch")
        s = node[1]
        if not LONG.match(s) or s == "-0":
            raise VErr("number-format")
        n = int(s)
        lo, hi = RANGES["J"]
        if not lo <= n <= hi:
            raise VErr("range")
        return ("j", n)
    if node[0] != "num":
        raise VErr("type-mismatch")
    text = node[1]
    if "." in text or "e" in text or "E" in text or text == "-0":
        raise VErr("number-format")
    n = int(text)
    lo, hi = RANGES[t]
    if not lo <= n <= hi:
        raise VErr("range")
    return ("i", n)


def read_values(node, types, table):
    if len(node[1]) != len(types):
        raise VErr("arity")
    return [read_value(x, t, table) for x, t in zip(node[1], types)]


def version(members):
    v = dict(members).get("v")
    if v is None or v[0] != "str" or v[1] != VERSION:
        raise VErr("version")


def read_input(line, params, table):
    members = parse(line)
    version(members)
    for k, _ in members:
        if k not in ("v", "args"):
            raise VErr("unknown-member")
    m = dict(members)
    if "args" not in m:
        raise VErr("missing-member")
    if m["args"][0] != "arr":
        raise VErr("type-mismatch")
    return read_values(m["args"], params, table)


def read_output(line, ret, post, table):
    members = parse(line)
    version(members)
    for k, _ in members:
        if k not in ("v", "ok", "post", "throw", "timeout", "div", "fail"):
            raise VErr("unknown-member")
    m = dict(members)
    kinds = [k for k, _ in members if k in ("ok", "throw", "timeout", "div", "fail")]
    if len(kinds) != 1:
        raise VErr("bad-outcome")
    kind = kinds[0]
    if "post" in m and kind != "ok":
        raise VErr("bad-outcome")
    node = m[kind]
    if kind == "ok":
        if "post" not in m:
            raise VErr("missing-member")
        if m["post"][0] != "arr":
            raise VErr("type-mismatch")
        if ret is None:
            if node[0] != "null":
                raise VErr("type-mismatch")
            value = "void"
        else:
            value = read_value(node, ret, table)
        return ("ok", value, read_values(m["post"], post, table))
    if kind == "throw":
        if node[0] != "str":
            raise VErr("type-mismatch")
        if not class_name_ok(node[1]):
            raise VErr("bad-class-name")
        return ("throw", node[1])
    if kind in ("timeout", "div"):
        if node != ("bool", True):
            raise VErr("type-mismatch")
        return (kind,)
    if node[0] != "str":
        raise VErr("type-mismatch")
    if node[1] not in FAIL_CODES:
        raise VErr("bad-fail-code")
    return ("fail", node[1])


def write(v):
    if v is None:
        return "null"
    tag = v[0]
    if tag == "z":
        return "true" if v[1] else "false"
    if tag == "i":
        return str(v[1])
    if tag == "j":
        return '"%d"' % v[1]
    if tag == "arr":
        return "[" + ",".join(write(x) for x in v[1]) + "]"
    return "{" + ",".join('"%s":%s' % (k, write(x)) for k, x in v[1]) + "}"


def write_input(vals):
    return '{"v":"%s","args":[%s]}' % (VERSION, ",".join(write(x) for x in vals))


def write_output(o):
    if o[0] == "ok":
        return '{"v":"%s","ok":%s,"post":[%s]}' % (VERSION, "null" if o[1] == "void" else write(o[1]), ",".join(write(x) for x in o[2]))
    if o[0] == "throw":
        return '{"v":"%s","throw":"%s"}' % (VERSION, o[1])
    if o[0] in ("timeout", "div"):
        return '{"v":"%s","%s":true}' % (VERSION, o[0])
    return '{"v":"%s","fail":"%s"}' % (VERSION, o[1])


def judge(table, direction, params, ret, post, line):
    """The verdict of this reading: 'OK <canonical>' or 'ERR <id>'."""
    try:
        ps = parse_types(params, table)
        if direction == "in":
            return "OK " + write_input(read_input(line, ps, table))
        r = None
        if ret != "V":
            rs = parse_types(ret, table)
            if len(rs) != 1:
                raise VErr("unsupported-type")
            r = rs[0]
        return "OK " + write_output(read_output(line, r, parse_types(post, table), table))
    except VErr as e:
        return "ERR " + e.ident


# ---- the generator ------------------------------------------------------------------------------------------------------

NAMES = ["p.A", "p.B", "p.C", "q.D", "p.Outer$In", "E", "p.Node", "r.s.T", "p.A$1", "_.x"]
BAD_NAMES = ["p..A", "p.1A", "p.A-b", ".p", "p.", ""]
FIELDS = ["x", "y", "z", "v", "next", "a", "b", "_u", "$w", "len", "class", "a1", "Z9"]
BAD_FIELDS = ["1x", "a-b", "é", "", "a b"]


def internal(name):
    return name.replace(".", "/")


def misspelled(r, name):
    """Round 2: the name in a descriptor with dots left in it, all of them, the first or all but the first (JVMS 4.2.1: no class-file
    spelling, unless the name has one part or one dot that became a slash)."""
    k = r.randint(0, 2)
    if k == 0:
        return name
    if k == 1:
        return name.replace(".", "/", 1)
    return internal(name).replace("/", ".", 1)


def gen_table(r):
    n = r.randint(1, 7)
    names = r.sample(NAMES, n)
    if r.random() < 0.08:
        names.append(r.choice(BAD_NAMES))
    classes = []
    for name in names:
        kind = r.choices(["final", "class", "abstract", "interface"], [50, 30, 10, 10])[0]
        fields = []
        for fname in r.sample(FIELDS, r.randint(0, 5)):
            if r.random() < 0.02:
                fname = r.choice(BAD_FIELDS)
                if fname in [f["name"] for f in fields]:
                    continue
            fields.append({"name": fname, "type": gen_field_type(r, names)})
        classes.append({"name": name, "kind": kind, "fields": fields})
    return classes


def gen_field_type(r, names):
    x = r.random()
    if x < 0.40:
        return r.choice(PRIMS)
    if x < 0.55:
        return "[" * r.randint(1, 3) + r.choice(PRIMS)
    if x < 0.85:
        return "L" + internal(r.choice(names)) + ";"
    if x < 0.90:
        return "L" + misspelled(r, r.choice(names)) + ";"
    return r.choice(["Lp/Missing;", "Ljava/lang/String;", "F", "D", "[F", "[Lp/A;", "[[Lp/B;",
                     "[" * 29 + "I", "[" * 30 + "J", "[" * 31 + "I", "L", "Lp/A", "[", "II", "V", "[V", "L;", "Lp//A;"])


def gen_sig_type(r, table, allow_bad):
    ok = sorted(table.ok)
    x = r.random()
    if ok and x < 0.55:
        return "L" + internal(r.choice(ok)) + ";"
    if x < 0.75:
        return r.choice(PRIMS)
    if x < 0.85 or not allow_bad:
        return "[" * r.randint(1, 2) + r.choice(PRIMS)
    others = [c["name"] for c in table.classes if c["name"] not in table.ok]
    if ok and x < 0.92:
        return "L" + misspelled(r, r.choice(ok)) + ";"
    return r.choice(["F", "Ljava/lang/String;", "Lp/Nope;", "[Lp/A;", "V"] + ["L" + internal(n) + ";" for n in others])


def gen_value(r, t, table, depth, target, budget=None):
    """A JSON node of a value of type t; target, when set, is the depth to push one chain of objects to (one field of each object
    carries it); budget bounds the nodes of the whole value."""
    if budget is None:
        budget = [400]
    budget[0] -= 1
    if isinstance(t, tuple) and t[0] == "obj":
        if budget[0] <= 0 or target is None and (depth > 6 or r.random() < 0.12):
            return ("null",)
        fields = table.fields(t[1])
        carriers = [i for i, (_, ft) in enumerate(fields) if isinstance(ft, tuple) and ft[0] == "obj"]
        carry = r.choice(carriers) if target is not None and depth < target and carriers else -1
        members = []
        for i, (f, ft) in enumerate(fields):
            members.append((f, gen_value(r, ft, table, depth + 1, target if i == carry else None, budget)))
        if r.random() < 0.25:
            r.shuffle(members)
        return ("obj", members)
    if isinstance(t, tuple) and t[0] == "arr":
        if r.random() < 0.12:
            return ("null",)
        n = 0 if budget[0] <= 0 else r.randint(0, 2 if depth > 3 else 3)
        return ("arr", [gen_value(r, t[1], table, depth + 1, None, budget) for _ in range(n)])
    if t == "Z":
        return ("bool", r.random() < 0.5)
    lo, hi = RANGES[t]
    n = r.choice([lo, hi, 0, 1, -1, r.randint(lo, hi)])
    n = max(lo, min(hi, n))
    if t == "J":
        return ("str", str(n))
    return ("num", str(n))


def nodes_of(node, out):
    out.append(node)
    if node[0] == "obj":
        for _, v in node[1]:
            nodes_of(v, out)
    elif node[0] == "arr":
        for v in node[1]:
            nodes_of(v, out)
    return out


def mutate(r, root):
    """One change to the JSON tree (in place where it can), of the kinds that reach the object rules."""
    top = dict(root[1])
    skip = [top.get("v"), top.get("args"), top.get("post")]
    nodes = [n for n in nodes_of(root, []) if n is not root and all(n is not x for x in skip)]
    objs = [n for n in nodes if n[0] == "obj"]
    kind = r.choices(["drop", "unknown", "dup", "escape", "kind", "num", "long", "nullprim"], [20, 15, 10, 5, 15, 10, 10, 15])[0]
    if kind == "drop" and objs:
        o = r.choice(objs)
        if o[1]:
            del o[1][r.randrange(len(o[1]))]
            return
    if kind == "unknown" and objs:
        o = r.choice(objs)
        o[1].insert(r.randint(0, len(o[1])), (r.choice(["zz", "class", "X", "next", "x"]), ("num", "1")))
        return
    if kind == "dup" and objs:
        o = r.choice(objs)
        if o[1]:
            k, _ = r.choice(o[1])
            o[1].insert(r.randint(0, len(o[1])), (k, ("num", "0")))
            return
    if kind == "escape" and objs:
        o = r.choice(objs)
        if o[1]:
            i = r.randrange(len(o[1]))
            k, v = o[1][i]
            o[1][i] = ("\\u%04x" % ord(k[0]) + k[1:], v) if k else (k, v)
            return
    # replace a node by another JSON value
    targets = nodes
    if not targets:
        return
    victim = r.choice(targets)
    choices = {
        "kind": [("str", "1"), ("num", "1"), ("bool", True), ("arr", []), ("obj", []), ("null",), ("arr", [("num", "1")])],
        "num": [("num", "2147483648"), ("num", "-2147483649"), ("num", "1.0"), ("num", "-0"), ("num", "1e2"), ("num", "65536"),
                ("num", "-1"), ("num", "128"), ("num", "-129"), ("num", "32768")],
        "long": [("str", "+5"), ("str", "05"), ("str", "-0"), ("str", ""), ("str", "9223372036854775808"), ("str", "-9223372036854775809"),
                 ("num", "5")],
        "nullprim": [("null",)],
    }.get(kind, [("null",)])
    replace_node(root, victim, r.choice(choices))


def replace_node(root, victim, new):
    stack = [root]
    while stack:
        n = stack.pop()
        if n[0] == "obj":
            for i, (k, v) in enumerate(n[1]):
                if v is victim:
                    n[1][i] = (k, new)
                    return
                stack.append(v)
        elif n[0] == "arr":
            for i, v in enumerate(n[1]):
                if v is victim:
                    n[1][i] = new
                    return
                stack.append(v)


def text(node, r, spaces):
    def sp():
        return r.choice([" ", "\t", "  "]) if spaces and r.random() < 0.3 else ""
    t = node[0]
    if t == "obj":
        return "{" + sp() + ",".join(sp() + '"%s"' % k + sp() + ":" + sp() + text(v, r, spaces) + sp() for k, v in node[1]) + "}"
    if t == "arr":
        return "[" + sp() + ",".join(sp() + text(v, r, spaces) + sp() for v in node[1]) + "]"
    if t == "str":
        return json.dumps(node[1])
    if t == "num":
        return node[1]
    if t == "bool":
        return "true" if node[1] else "false"
    return "null"


def gen_case(r, table):
    nparams = r.randint(0, 3)
    allow_bad = r.random() < 0.08
    params = [gen_sig_type(r, table, allow_bad) for _ in range(nparams)]
    direction = r.choice(["in", "in", "out"])
    ret = "V"
    post = []
    if direction == "out":
        ret = r.choice(["V", gen_sig_type(r, table, allow_bad)])
        post = [p for p in params if r.random() < 0.5 and not (len(p) == 1 and p in PRIMS)]
    pdesc = "".join(params)
    postdesc = "".join(post)
    try:
        ptypes = parse_types(pdesc, table)
        rtypes = [] if ret == "V" else parse_types(ret, table)
        posttypes = parse_types(postdesc, table)
    except VErr:
        return direction, pdesc, ret, postdesc, '{"v":"%s","args":[null]}' % VERSION
    deep = r.random() < 0.10
    target = r.randint(27, 34) if deep else None

    def val(t):
        return gen_value(r, t, table, 2 if direction == "in" else 1, target)

    if direction == "in":
        root = ("obj", [("v", ("str", VERSION)), ("args", ("arr", [val(t) for t in ptypes]))])
    else:
        ok = ("null",) if ret == "V" else val(rtypes[0])
        root = ("obj", [("v", ("str", VERSION)), ("ok", ok), ("post", ("arr", [gen_value(r, t, table, 2, target) for t in posttypes]))])
    for _ in range(r.choice([0, 0, 1, 1, 1, 2])):
        mutate(r, root)
    if r.random() < 0.05:
        lists = [v for k, v in root[1] if k in ("args", "post") and v[0] == "arr"]
        if lists:
            args = lists[0]
            if args[1] and r.random() < 0.5:
                args[1].pop()
            else:
                args[1].append(("null",))
    return direction, pdesc, ret, postdesc, text(root, r, r.random() < 0.1)


def gen(seed, ntables, per_table, out):
    r = random.Random(seed)
    tables = []
    cases = []
    expected = []
    for ti in range(ntables):
        classes = gen_table(r)
        table = Table(classes)
        tid = "t%d" % ti
        tables.append("%s\t%s" % (tid, json.dumps(classes, separators=(",", ":"))))
        for c in classes:
            expected.append("table %s %s %s" % (tid, c["name"] or "<empty>", "codable" if c["name"] in table.ok else "refused"))
        for ci in range(per_table):
            direction, params, ret, post, line = gen_case(r, table)
            cid = "%s.%d" % (tid, ci)
            cases.append("\t".join([cid, tid, direction, params, ret, post, json.dumps(line)]))
            expected.append("case %s %s" % (cid, judge(table, direction, params, ret, post, line)))
    with open(out + "/tables.tsv", "w") as f:
        f.write("\n".join(tables) + "\n")
    with open(out + "/cases.tsv", "w") as f:
        f.write("\n".join(cases) + "\n")
    with open(out + "/expected.txt", "w") as f:
        f.write("\n".join(expected) + "\n")


def vectors(path):
    """This reading on an achates-value vector file: each vector's verdict and whether it is the file's."""
    table = Table([])
    bad = 0
    n = 0
    for raw in open(path):
        v = json.loads(raw)
        if v.get("dir") == "classes":
            table = Table(v["classes"])
            continue
        sig = v["sig"]
        params, ret = sig[1:].split(")")
        want = "ERR " + v["error"] if "error" in v else "OK " + v.get("canonical", v["line"])
        got = judge(table, v["dir"], params, ret, v.get("post", ""), v["line"])
        n += 1
        if got != want:
            bad += 1
            print("VECTOR %s: this reading %s, the file %s" % (v["name"], got[:120], want[:120]))
    print("vectors %s: %d, %d differ" % (path.split("/")[-1], n, bad))
    return bad


def probes(path, out):
    """The hand-written probes (probes.jsonl): the judge's input, and want.txt from the verdicts written in the file (the text's, not this
    reading's). Prints where this reading differs from the file, as a check of the reading; exit 1 then."""
    tables, cases, want = [], [], []
    bad = 0
    table = None
    tid = None
    for raw in open(path):
        p = json.loads(raw)
        if "table" in p:
            tid = p["table"]
            table = Table(p["classes"])
            tables.append("%s\t%s" % (tid, json.dumps(p["classes"], separators=(",", ":"))))
            for c in p["classes"]:
                verdict = "codable" if c["name"] in p["codable"] else "refused"
                assert c["name"] in p["codable"] or c["name"] in p["refused"], c["name"]
                want.append("table %s %s %s" % (tid, c["name"], verdict))
                if (c["name"] in table.ok) != (verdict == "codable"):
                    bad += 1
                    print("PROBE-READING table %s %s: this reading %s" % (tid, c["name"], "codable" if c["name"] in table.ok else "refused"))
            continue
        cid = "%s.%s" % (tid, p["name"])
        cases.append("\t".join([cid, tid, p["dir"], p["params"], p["ret"], p["post"], json.dumps(p["line"])]))
        want.append("case %s %s" % (cid, p["want"]))
        got = judge(table, p["dir"], p["params"], p["ret"], p["post"], p["line"])
        if got != p["want"]:
            bad += 1
            print("PROBE-READING case %s: this reading %s" % (cid, got))
    for name, lines in (("tables.tsv", tables), ("cases.tsv", cases), ("want.txt", want)):
        with open(out + "/" + name, "w") as f:
            f.write("\n".join(lines) + "\n")
    return bad


if __name__ == "__main__":
    if sys.argv[1] == "gen":
        gen(int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), sys.argv[5])
    elif sys.argv[1] == "probes":
        sys.exit(1 if probes(sys.argv[2], sys.argv[3]) else 0)
    elif sys.argv[1] == "vectors":
        sys.exit(1 if vectors(sys.argv[2]) else 0)

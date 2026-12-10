#!/usr/bin/env python3
"""C2-T1k review: the manifests of the reader probe, the line the spec gives each, and the judge.

  cases.py write <dir>            the cases: <dir>/cases.txt, <dir>/<name>.manifest.json, <dir>/<name>.ir.json
  cases.py expected               the expected lines on standard output (expected/reader.tsv is this output)
  cases.py judge <probe output>   each case's line against the expected one; exit 1 on any difference
  cases.py killed <probe output> <case> [<case> ...]
                                  a planted reader's output: exit 0 when every named case differs from its expected line
  cases.py plant <name> <Input.lean> <out>
                                  the reader with one planted change (the text must be found exactly once)
  cases.py plants                 the plants' names, each with the cases that must show it

A driver, not a judged file. The expected line of a case is computed here from the spec, never read from the check:
decision "C2-T1i" items 1 and 2 (docs/decisions.md) and docs/naming.md, "Kernel replay in the validation check
(M12-T9)". For each row, in order: the id is a string; an id an earlier row holds, whatever either status, refuses at
manifest.duplicate (the method field shows each control character as `?`, uncut); the status is a string; a row whose
status is exactly REJECTED is skipped and yields no method; an id with a character of U+0000 to U+001F, U+007F to
U+009F, U+2028 or U+2029 refuses at input.schema under `<package>` (the detail is the id as `shown` gives it); any
status but ACCEPTED refuses at manifest.status; then the tests of an accepted row, unchanged. A `*` field is a text of
Lean's own (a missing key, a wrong JSON type, a parse error) that the spec does not fix.
"""
import os
import sys


def control(c):
    o = ord(c)
    return o < 0x20 or 0x7F <= o <= 0x9F or o in (0x2028, 0x2029)


def marked(s):
    return "".join("?" if control(c) else c for c in s)


def shown(s):
    return marked(s[:300])


def spell(s):
    return "".join("\\u{%x}" % ord(c) if ord(c) < 0x21 or ord(c) > 0x7E or c == "\\" else c for c in s)


class Raw:
    """A JSON text written as it stands (a value that is no string, or a spelling under test)."""

    def __init__(self, text, value=None):
        self.text = text
        self.value = value  # the string it decodes to, when it is a JSON string


def esc(s):
    """The string s, every character spelled as a JSON \\uXXXX escape (BMP only)."""
    return Raw('"' + "".join("\\u%04x" % ord(c) for c in s) + '"', s)


def js(v):
    if isinstance(v, Raw):
        return v.text
    if isinstance(v, str):
        out = []
        for c in v:
            if c == '"' or c == "\\":
                out.append("\\" + c)
            elif ord(c) < 0x20:
                out.append("\\u%04x" % ord(c))
            else:
                out.append(c)  # raw UTF-8, as the manifest writer spells U+0085
        return '"' + "".join(out) + '"'
    if isinstance(v, list) and all(isinstance(p, tuple) for p in v) and v:
        return "{" + ",".join(js(k) + ":" + js(x) for k, x in v) + "}"
    if isinstance(v, list):
        return "[" + ",".join(js(x) for x in v) + "]"
    raise ValueError(v)


def text_of(v):
    """The string a value is, or None when it is no JSON string."""
    if isinstance(v, str):
        return v
    if isinstance(v, Raw):
        return v.value
    return None


COUNT = [0]


def lean_name():
    COUNT[0] += 1
    return "rv.C.m%d" % COUNT[0]


def acc(i, lean=None):
    return [("id", i), ("status", "ACCEPTED"), ("lean", lean or lean_name()), ("reads", []), ("writes", []), ("assumes", [])]


def rej(i):
    return [("id", i), ("status", "REJECTED"), ("reasons", Raw('[{"code":"FLOAT","detail":"i2f","at":1}]'))]


def st(i, status):
    """Every field of an accepted row, so that the status alone decides."""
    return [("id", i), ("status", status), ("lean", lean_name()), ("reads", []), ("writes", []), ("assumes", [])]


def nost(i):
    return [("id", i), ("lean", lean_name()), ("reads", []), ("writes", []), ("assumes", [])]


CASES = []  # (name, manifest value, ir ids or None, expected fields)


def refusal(method, rule, detail):
    return ["refused", spell(method), rule, "*" if detail == "*" else spell(detail)]


def expect(rows, ir_ids):
    """The spec's reading of a manifest's rows."""
    ids, names, methods = [], [], []
    for row in rows:
        if not (isinstance(row, list) and row and all(isinstance(p, tuple) for p in row)):
            return refusal("<package>", "input.schema", "*")
        keys = [k for k, _ in row]
        if len(set(keys)) != len(keys):
            return refusal("<package>", "input.json", "*")
    for row in rows:
        d = dict(row)
        i = text_of(d.get("id"))
        if i is None:
            return refusal("<package>", "input.schema", "*")
        if i in ids:
            return refusal(marked(i), "manifest.duplicate", "duplicate method id")
        ids.append(i)
        status = text_of(d.get("status"))
        if status is None:
            return refusal("<package>", "input.schema", "*")
        if status == "REJECTED":
            continue
        if any(control(c) for c in i):
            return refusal("<package>", "input.schema", shown(i))
        if status != "ACCEPTED":
            return refusal(i, "manifest.status", shown(status))
        if ir_ids.count(i) != 1:
            return refusal(i, "manifest.method", "IR must contain exactly one matching method")
        name = text_of(d.get("lean"))
        if name is None:
            return refusal("<package>", "input.schema", "*")
        if name == "" or name in names:
            return refusal(i, "manifest.lean", "missing or duplicate Lean name")
        names.append(name)
        methods.append("%s|%s|[]|0" % (spell(i), spell(name)))
    return ["read", str(len(methods))] + methods


def case(name, rows, ir=None, want=None):
    if ir is None:
        ir = []
        for row in rows:
            if isinstance(row, list) and row and all(isinstance(p, tuple) for p in row):
                d = dict(row)
                i = text_of(d.get("id"))
                if i is not None and text_of(d.get("status")) != "REJECTED" and i not in ir:
                    ir.append(i)
    manifest = [("schema", "achates-manifest/0.1"), ("ir_sha256", "0" * 64), ("methods", rows)]
    assert all(n != name for n, *_ in CASES), name
    CASES.append((name, manifest, ir, want if want is not None else expect(rows, ir)))


def build():
    good = "rv.C#good(I)I"
    # 1. The edges of lineControl's three ranges and the characters just outside them, in a row of each kind.
    edges = [0x00, 0x09, 0x0A, 0x0D, 0x1F, 0x20, 0x7E, 0x7F, 0x80, 0x85, 0x9F, 0xA0,
             0x2027, 0x2028, 0x2029, 0x202A, 0xFFFD, 0x1D465]
    for o in edges:
        i = "rv.C#m%s(I)I" % chr(o)
        case("edge-%04x-accepted" % o, [acc(i)])
        case("edge-%04x-rejected" % o, [rej(i)])
        case("edge-%04x-unknown" % o, [st(i, "UNKNOWN")])
        case("edge-%04x-nostatus" % o, [nost(i)])
        case("edge-%04x-mixed" % o, [rej(i), acc(good)])
    # 2. The character first, last, and beyond `shown`'s cut; an accepted id keeps its length.
    for o in (0x0A, 0x85, 0x2029):
        case("first-%04x-accepted" % o, [acc(chr(o) + good)])
        case("first-%04x-rejected" % o, [rej(chr(o) + good), acc(good)])
        case("last-%04x-accepted" % o, [acc(good + chr(o))])
        case("last-%04x-rejected" % o, [rej(good + chr(o)), acc(good)])
    long = "rv.C#" + "m" * 400
    case("long-accepted", [acc(long + "(I)I")])
    case("long-late-accepted", [acc(long + "\u0085(I)I")])
    case("long-late-rejected", [rej(long + "\u0085(I)I"), acc(good)])
    case("long-late-duplicate", [rej(long + "\u0085(I)I"), rej(long + "\u0085(I)I")])
    case("long-late-unknown", [st(long + "\u0085(I)I", "UNKNOWN")])
    # 3. A REJECTED row and another row that share an id, or differ only by such a character.
    a, b, c85, c86, q = "rv.C#ab(I)I", "rv.C#a?b(I)I", "rv.C#a\u0085b(I)I", "rv.C#a\u0086b(I)I", "rv.C#a\u2028b(I)I"
    case("twin-rejected-then-clean", [rej(c85), acc(a)])
    case("twin-clean-then-rejected", [acc(a), rej(c85)])
    case("twin-rejected-then-mark", [rej(c85), acc(b)])
    case("twin-mark-then-rejected", [acc(b), rej(c85)])
    case("twin-two-rejected", [rej(c85), rej(c86), rej(q), acc(a)])
    case("twin-rejected-rejected-mark", [rej(c85), rej(b)])
    case("same-rejected-rejected", [rej(c85), rej(c85)])
    case("same-rejected-rejected-far", [rej(c85), acc(a), rej(c86), acc(b), rej(c85)])
    case("same-rejected-accepted", [rej(c85), acc(c85)])
    case("same-accepted-rejected", [acc(c85), rej(c85)])
    case("same-rejected-unknown", [rej(c85), st(c85, "UNKNOWN")])
    case("same-unknown-rejected", [st(c85, "UNKNOWN"), rej(c85)])
    case("same-unknown-unknown", [st(c85, "UNKNOWN"), st(c85, "UNKNOWN")])
    case("same-accepted-accepted", [acc(c85), acc(c85)])
    case("clean-rejected-accepted", [rej(a), acc(a)])
    case("clean-accepted-rejected", [acc(a), rej(a)])
    case("clean-rejected-rejected", [rej(a), rej(a)])
    case("clean-accepted-accepted", [acc(a), acc(a)])
    case("clean-rejected-unknown", [rej(a), st(a, "UNKNOWN")])
    case("clean-unknown-rejected", [st(a, "UNKNOWN"), rej(a)])
    # Which row a refusal names: the first row the reader refuses, never a skipped one.
    case("names-accepted-after-rejected", [rej(c85), acc(a), acc(c86)])
    case("names-unknown-after-rejected", [rej(c85), acc(a), st(q, "UNKNOWN")])
    case("names-clean-unknown-after-rejected", [rej(c85), st(a, "UNKNOWN")])
    case("names-duplicate-of-mark", [rej(c85), acc(b), rej(c85)])
    # A skipped row gives nothing to the tests of an accepted row.
    shared = lean_name()
    case("rejected-lean-not-counted", [rej(c85) + [("lean", shared)], acc(a, shared)])
    case("rejected-only", [rej(c85), rej(a), rej(q)])
    case("rejected-no-ir-record", [rej(a), acc(good)], ir=[good])
    case("accepted-no-ir-record", [acc(a)], ir=[good])
    case("accepted-two-ir-records", [acc(a)], ir=[a, a])
    case("empty", [])
    # 4. A status spelled near REJECTED or ACCEPTED, with a clean id and with a control character in the id.
    near = [("lower", "rejected"), ("title", "Rejected"), ("space-after", "REJECTED "), ("space-before", " REJECTED"),
            ("newline", "REJECTED\n"), ("nul", "REJECTED\u0000"), ("nel", "REJECTED\u0085"), ("zwsp", "REJECTED\u200b"),
            ("bom", "\ufeffREJECTED"), ("cyrillic", "REJECT\u0415D"), ("fullwidth", "\uff32EJECTED"),
            ("prefix", "REJECTE"), ("longer", "REJECTEDX"), ("empty", ""), ("accepted-space", "ACCEPTED "),
            ("accepted-lower", "accepted"), ("accepted-nul", "ACCEPTED\u0000"), ("both", "REJECTED,ACCEPTED")]
    for tag, status in near:
        case("status-%s-clean" % tag, [st(a, status)])
        case("status-%s-control" % tag, [st(c85, status)])
        case("status-%s-after-accepted" % tag, [acc(good), st(c85, status)])
    case("status-escaped-rejected", [[("id", c85), ("status", esc("REJECTED"))], acc(good)])
    case("status-escaped-accepted", [[("id", c85), ("status", esc("ACCEPTED"))]])
    for tag, value in [("null", "null"), ("true", "true"), ("number", "1"), ("array", '["REJECTED"]'),
                       ("object", '{"REJECTED":true}')]:
        case("status-%s-clean" % tag, [[("id", a), ("status", Raw(value))]])
        case("status-%s-control" % tag, [[("id", c85), ("status", Raw(value))]])
    case("status-twice-rejected-first", [[("id", c85), ("status", "REJECTED"), ("status", "ACCEPTED")]])
    case("status-twice-accepted-first", [[("id", c85), ("status", "ACCEPTED"), ("status", "REJECTED")]])
    case("status-twice-escaped-key", [[("id", c85), ("status", "REJECTED"), (esc("status"), "ACCEPTED")]],
         want=refusal("<package>", "input.json", "*"))
    case("id-twice", [[("id", a), ("id", c85), ("status", "REJECTED")]])
    # 5. A REJECTED row is skipped whatever its id, when the id is a string; no id, no row.
    case("rejected-empty-id", [rej(""), acc(good)])
    case("rejected-empty-id-twice", [rej(""), rej("")])
    case("rejected-no-id", [[("status", "REJECTED")]])
    for tag, value in [("null", "null"), ("number", "7"), ("array", '["rv.C#m(I)I"]')]:
        case("rejected-id-%s" % tag, [[("id", Raw(value)), ("status", "REJECTED")]])
    case("row-string", [Raw('"REJECTED"')], ir=[], want=refusal("<package>", "input.schema", "*"))
    case("row-array", [Raw('["id","status","REJECTED"]')], ir=[], want=refusal("<package>", "input.schema", "*"))
    # 6. One id, two JSON spellings: the reader compares the strings, not the bytes.
    case("spelling-rejected-twice", [rej(c85), [("id", esc(c85)), ("status", "REJECTED")]])
    case("spelling-escaped-accepted", [[("id", esc(c85)), ("status", "ACCEPTED")]])
    case("spelling-escaped-rejected", [[("id", esc(c85)), ("status", "REJECTED")], acc(good)])


build()


def main(argv):
    if len(argv) == 3 and argv[1] == "write":
        out = argv[2]
        os.makedirs(out, exist_ok=True)
        with open(os.path.join(out, "cases.txt"), "w", encoding="utf-8") as f:
            for name, manifest, ir, _ in CASES:
                f.write(name + "\n")
                with open(os.path.join(out, name + ".manifest.json"), "w", encoding="utf-8", newline="") as m:
                    m.write(js(manifest) + "\n")
                records = [[("id", i), ("params", [])] for i in ir]
                with open(os.path.join(out, name + ".ir.json"), "w", encoding="utf-8", newline="") as m:
                    m.write(js([("schema", "achates-ir/0.1"), ("methods", records)]) + "\n")
        return 0
    if len(argv) == 2 and argv[1] == "expected":
        for name, _, _, want in CASES:
            sys.stdout.write("\t".join([name] + want) + "\n")
        return 0
    if len(argv) >= 3 and argv[1] in ("judge", "killed"):
        got = {}
        with open(argv[2], encoding="utf-8", newline="") as f:
            for line in f.read().split("\n"):
                if line:
                    fields = line.split("\t")
                    if fields[0] in got:
                        print("FAIL %s: two lines" % fields[0])
                        return 1
                    got[fields[0]] = fields[1:]
        differs = []
        for name, _, _, want in CASES:
            have = got.get(name)
            same = have is not None and len(have) == len(want) and all(w == "*" or w == h for w, h in zip(want, have))
            if not same:
                differs.append(name)
                if argv[1] == "judge":
                    print("FAIL %s: wanted %s, the reader gives %s" % (name, "|".join(want), "none" if have is None else "|".join(have)))
        extra = sorted(set(got) - {n for n, *_ in CASES})
        if argv[1] == "judge":
            for name in extra:
                print("FAIL %s: a line of no case" % name)
            reads = sum(1 for _, _, _, w in CASES if w[0] == "read")
            print("reader: %d cases (%d read, %d refused), %d differ" % (len(CASES), reads, len(CASES) - reads, len(differs) + len(extra)))
            return 1 if differs or extra else 0
        missing = [n for n in argv[3:] if n not in differs]
        unknown = [n for n in argv[3:] if all(n != c for c, *_ in CASES)]
        if missing or unknown or not argv[3:]:
            print("not shown by: %s (differs in %d cases)" % (" ".join(missing + unknown) or "no case named", len(differs)))
            return 1
        print("shown by %d named cases, %d cases in all" % (len(argv) - 3, len(differs)))
        return 0
    if len(argv) == 2 and argv[1] == "plants":
        for name, _, _, shows in PLANTS:
            print(name + "\t" + " ".join(shows))
        return 0
    if len(argv) == 5 and argv[1] == "plant":
        with open(argv[3], encoding="utf-8") as f:
            source = f.read()
        for name, old, new, _ in PLANTS:
            if name == argv[2]:
                if source.count(old) != 1:
                    print("plant %s: its text is in the reader %d times, not once" % (name, source.count(old)), file=sys.stderr)
                    return 1
                with open(argv[4], "w", encoding="utf-8") as f:
                    f.write(source.replace(old, new))
                return 0
        print("plant %s: no such plant" % argv[2], file=sys.stderr)
        return 1
    print(__doc__, file=sys.stderr)
    return 2


DUP = '    if ids.contains id then refuse id "manifest.duplicate" "duplicate method id"\n    ids := id :: ids\n'
STATUS = '    let status ← stringField row "status"\n'
SKIP = '    if status == "REJECTED" then continue\n'
GUARD = '    if id.toList.any lineControl then refuse "<package>" "input.schema" id\n'
UNLESS = '    unless status == "ACCEPTED" do refuse id "manifest.status" status\n'

# (name, the reader's text, the planted text, cases that must show the plant). `honest` plants nothing: the control.
PLANTS = [
    ("honest", GUARD, GUARD, []),
    # main's reader before the change: the id test before the duplicate test and the status.
    ("old-order", DUP + STATUS + SKIP + GUARD, GUARD + DUP + STATUS + SKIP,
     ["edge-0085-rejected", "edge-0085-mixed", "edge-2028-rejected", "edge-000a-rejected", "twin-rejected-then-clean",
      "same-rejected-rejected", "same-rejected-accepted", "rejected-only", "spelling-escaped-rejected"]),
    ("no-guard", GUARD, "",
     ["edge-0000-accepted", "edge-001f-accepted", "edge-007f-accepted", "edge-0085-accepted", "edge-009f-accepted",
      "edge-2028-accepted", "edge-2029-accepted", "edge-0085-unknown", "last-0085-accepted", "long-late-accepted",
      "same-accepted-rejected", "names-accepted-after-rejected", "spelling-escaped-accepted"]),
    ("guard-after-status", GUARD + UNLESS, UNLESS + GUARD,
     ["edge-0085-unknown", "edge-2029-unknown", "long-late-unknown", "status-lower-control", "status-space-after-control",
      "names-unknown-after-rejected"]),
    ("skip-before-duplicate", DUP + STATUS + SKIP, STATUS + SKIP + DUP,
     ["same-rejected-rejected", "same-rejected-rejected-far", "same-rejected-accepted", "clean-rejected-accepted",
      "clean-accepted-rejected", "clean-rejected-rejected", "long-late-duplicate", "spelling-rejected-twice"]),
    ("rejected-id-not-kept", DUP + STATUS + SKIP,
     '    if ids.contains id then refuse id "manifest.duplicate" "duplicate method id"\n' + STATUS + SKIP + "    ids := id :: ids\n",
     ["same-rejected-rejected", "clean-rejected-accepted", "clean-rejected-rejected", "same-rejected-accepted"]),
    ("duplicate-by-shown-id", "    if ids.contains id then refuse",
     "    if (ids.map fun x => x.map fun c => if lineControl c then '?' else c).contains (id.map fun c => if lineControl c then '?' else c) then refuse",
     ["twin-rejected-then-mark", "twin-two-rejected", "twin-rejected-rejected-mark"]),
    ("skip-by-prefix", SKIP, '    if status.startsWith "REJECTED" then continue\n',
     ["status-space-after-clean", "status-newline-clean", "status-nul-control", "status-nel-clean", "status-zwsp-clean",
      "status-longer-clean", "status-both-clean", "status-space-after-after-accepted"]),
    ("skip-any-case", SKIP, '    if status.toUpper == "REJECTED" then continue\n',
     ["status-lower-clean", "status-lower-control", "status-title-clean", "status-title-after-accepted"]),
    ("skip-trimmed", SKIP, '    if status.trimAscii.toString == "REJECTED" then continue\n',
     ["status-space-after-clean", "status-space-before-control", "status-newline-clean"]),
    ("skip-not-accepted", SKIP, '    if status != "ACCEPTED" then continue\n',
     ["edge-0085-unknown", "status-lower-clean", "status-prefix-clean", "status-empty-clean", "status-accepted-space-clean",
      "status-both-clean", "names-clean-unknown-after-rejected"]),
    ("guard-first-300", GUARD, '    if (id.toList.take 300).any lineControl then refuse "<package>" "input.schema" id\n',
     ["long-late-accepted", "long-late-unknown"]),
    ("guard-first-character", GUARD, '    if id.toList.head?.any lineControl then refuse "<package>" "input.schema" id\n',
     ["edge-0085-accepted", "last-0085-accepted", "last-2029-accepted"]),
    ("range-below-1f", "c.toNat < 0x20", "c.toNat < 0x1f", ["edge-001f-accepted", "edge-001f-unknown"]),
    ("range-from-80", "(0x7f ≤ c.toNat", "(0x80 ≤ c.toNat", ["edge-007f-accepted", "edge-007f-unknown"]),
    ("range-to-9e", "c.toNat ≤ 0x9f)", "c.toNat ≤ 0x9e)", ["edge-009f-accepted", "edge-009f-unknown"]),
    ("range-to-a0", "c.toNat ≤ 0x9f)", "c.toNat ≤ 0xa0)", ["edge-00a0-accepted", "edge-00a0-unknown"]),
    ("range-from-7e", "(0x7f ≤ c.toNat", "(0x7e ≤ c.toNat", ["edge-007e-accepted", "edge-007e-unknown"]),
    ("range-below-21", "c.toNat < 0x20", "c.toNat < 0x21", ["edge-0020-accepted", "edge-0020-unknown"]),
    ("range-no-2028", " || c == '\\u2028'", "", ["edge-2028-accepted", "edge-2028-unknown"]),
    ("range-no-2029", " || c == '\\u2029'", "", ["edge-2029-accepted", "edge-2029-unknown"]),
]

if __name__ == "__main__":
    sys.exit(main(sys.argv))

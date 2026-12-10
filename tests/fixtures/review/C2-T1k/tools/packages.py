#!/usr/bin/env python3
"""C2-T1k review: the end-to-end cases, each a manifest for a real package, and their judge.

  packages.py list [--gate]          the cases' names, one per line (--gate: the gate's part)
  packages.py edge <tag> <work>      the hand-made package <work>/edge-<tag> with its IR document: the honest package
                                     <work>/mixed with the accepted method's id spelled with one more character (9f or a0)
  packages.py document <hex> <work>  <work>/honest-<hex>.ir.json: the honest document with the rejected method's U+0085
                                     replaced by the character U+<hex> (another character of the three ranges that a
                                     method's name may hold); the tool then writes its manifest and package
  packages.py make <case> <work>     writes <work>/<case>.manifest.json; prints `<package dir>\\t<ir file>`
  packages.py judge <case> <work>    reads <work>/<case>.{status,out,err}; prints PASS or FAIL lines, exit 1 on a FAIL

A driver, not a judged file. The honest package is what `achates check` and `achates lean` write for
inputs/mixed.ir.json: one accepted method, `rv.Plant#value(I)I`, and one rejected method whose name holds U+0085,
`rv.Nel#h<U+0085>(I)I` (the shape of the four fixtures of decision "C2-T1i", with an accepted method beside it).
`achates check` gives no manifest to a document whose accepted method's name holds U+009F or U+00A0 (the emitter writes
no Lean name for it), so the two edge packages are made by hand: the id's spelling and the document's digest replaced in
the honest package's sources, the document and the manifest. Their theorem is a real one: `achates_tv` proves it.
"""
import hashlib
import json
import os
import sys

A = "rv.Plant#value(I)I"
N = "rv.Nel#h\u0085(I)I"
INJECT = "x\nok\trv.Evil#m()I\ntv-check: 2 accepted, 2 validated, 0 uncovered"
EDGE = {"9f": "\u009f", "a0": "\u00a0"}
SUMMARY = "tv-check: 1 accepted, 1 validated, 0 uncovered\n"
DUPLICATE = "\tmanifest.duplicate\tduplicate method id\n"


def edge_id(tag):
    return "rv.Plant#value" + EDGE[tag] + "(I)I"


def read(path):
    with open(path, encoding="utf-8", newline="") as f:
        return f.read()


def write(path, text):
    with open(path, "w", encoding="utf-8", newline="") as f:
        f.write(text)


def digest(path):
    with open(path, "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()


def rejected(i):
    return {"id": i, "status": "REJECTED", "reasons": [{"code": "FLOAT", "detail": "i2f", "at": 1}]}


def rows(m):
    return m["methods"]


def row(m, i):
    found = [r for r in rows(m) if r["id"] == i]
    assert len(found) == 1, i
    return found[0]


def set_status(i, status):
    def edit(m):
        if status is None:
            del row(m, i)["status"]
        else:
            row(m, i)["status"] = status
    return edit


def insert(at, *ids):
    def edit(m):
        for k, i in enumerate(ids):
            rows(m).insert(at + k if at >= 0 else len(rows(m)), rejected(i))
    return edit


def forms(m):
    before = ["rv.X#a\nb()V", "rv.X#t\tb()V", "rv.X#n\u0000()V", "rv.X#d\u007f()V", INJECT]
    after = ["rv.X#e\u009f()V", "rv.X#l\u2028()V", "rv.X#p\u2029()V", "\u0085", "rv.Plant#value(I)I\n"]
    insert(0, *before)(m)
    insert(-1, *after)(m)


def honest(tag=None):
    i = A if tag is None else edge_id(tag)
    return ("ok", "ok\t%s\n%s" % (i, SUMMARY))


def line(method, rest):
    return ("line", "refused\t" + method + rest)


# (name, in the gate's part, package, IR document, the manifest it starts from, the edit, what the spec wants)
CASES = [
    ("honest", True, "mixed", "mixed", "mixed", None, honest()),
    ("accepted-as-rejected", True, "mixed", "mixed", "mixed", set_status(A, "REJECTED"), ("rule", "theorem.extra")),
    ("rejected-forms", False, "mixed", "mixed", "mixed", forms, honest()),
    ("twin-of-accepted", False, "mixed", "mixed", "mixed", insert(0, "rv.Plant#value\u0085(I)I"), honest()),
    ("shared-rejected-first", False, "mixed", "mixed", "mixed", insert(0, A), line(A, DUPLICATE)),
    ("shared-accepted-first", False, "mixed", "mixed", "mixed", insert(-1, A), line(A, DUPLICATE)),
    ("rejected-twice", False, "mixed", "mixed", "mixed", insert(-1, N), line("rv.Nel#h?(I)I", DUPLICATE)),
    ("injection-twice", False, "mixed", "mixed", "mixed", insert(0, INJECT, INJECT),
     line("x?ok?rv.Evil#m()I?tv-check: 2 accepted, 2 validated, 0 uncovered", DUPLICATE)),
    ("near-rejected", False, "mixed", "mixed", "mixed", set_status(N, "REJECTED "),
     line("<package>", "\tinput.schema\trv.Nel#h?(I)I\n")),
    ("control-unknown", False, "mixed", "mixed", "mixed", set_status(N, "UNKNOWN"),
     line("<package>", "\tinput.schema\trv.Nel#h?(I)I\n")),
    ("control-accepted", False, "mixed", "mixed", "mixed", set_status(N, "ACCEPTED"),
     line("<package>", "\tinput.schema\trv.Nel#h?(I)I\n")),
    ("control-no-status", False, "mixed", "mixed", "mixed", set_status(N, None), ("rule", "input.schema")),
    ("accepted-title-case", False, "mixed", "mixed", "mixed", set_status(A, "Rejected"),
     line(A, "\tmanifest.status\tRejected\n")),
    ("edge-a0", False, "edge-a0", "edge-a0", "edge-a0", None, honest("a0")),
    ("edge-a0-rejected-forms", False, "edge-a0", "edge-a0", "edge-a0", forms, honest("a0")),
    ("edge-9f", False, "edge-9f", "edge-9f", "edge-9f", None, line("<package>", "\tinput.schema\trv.Plant#value?(I)I\n")),
    ("edge-9f-as-rejected", False, "edge-9f", "edge-9f", "edge-9f", set_status(edge_id("9f"), "REJECTED"),
     ("rule", "theorem.extra")),
    ("edge-9f-under-the-clean-id", False, "edge-9f", "mixed", "mixed", None, ("rule", "statement.term")),
    ("edge-9f-clean-id-and-rejected-twin", False, "edge-9f", "mixed", "mixed", insert(0, edge_id("9f")),
     ("rule", "statement.term")),
]


OTHERS = ["0080", "009f", "2028", "2029"]
CASES += [("honest-" + h, False, "honest-" + h, "honest-" + h, "honest-" + h, None, honest()) for h in OTHERS]


def find(name):
    for c in CASES:
        if c[0] == name:
            return c
    sys.exit("packages.py: no case %s" % name)


def main(argv):
    if argv[1:2] == ["list"]:
        gate = argv[2:] == ["--gate"]
        for c in CASES:
            if c[1] or not gate:
                print(c[0])
        return 0
    if len(argv) == 4 and argv[1] == "edge":
        tag, work = argv[2], argv[3]
        ir = read(os.path.join(work, "mixed.ir.json"))
        assert ir.count(A) == 1
        out_ir = os.path.join(work, "edge-%s.ir.json" % tag)
        write(out_ir, ir.replace(A, edge_id(tag)))
        old, new = digest(os.path.join(work, "mixed.ir.json")), digest(out_ir)
        manifest = read(os.path.join(work, "mixed.manifest.json"))
        assert manifest.count(A) == 1 and manifest.count(old) == 1
        write(os.path.join(work, "edge-%s.manifest.json" % tag), manifest.replace(A, edge_id(tag)).replace(old, new))
        src, dst = os.path.join(work, "mixed"), os.path.join(work, "edge-%s" % tag)
        os.makedirs(dst)
        ids = digests = 0
        for name in sorted(os.listdir(src)):
            path = os.path.join(src, name)
            if os.path.isfile(path):
                text = read(path)
                ids += text.count(A)
                digests += text.count(old)
                write(os.path.join(dst, name), text.replace(A, edge_id(tag)).replace(old, new))
        if ids < 2 or digests < 1:
            sys.exit("packages.py: the honest package spells the id %d times and the digest %d times" % (ids, digests))
        return 0
    if len(argv) == 4 and argv[1] == "document":
        if argv[2] not in OTHERS:
            sys.exit("packages.py: no document for %s" % argv[2])
        ir = read(os.path.join(argv[3], "mixed.ir.json"))
        assert ir.count("\u0085") == 1
        write(os.path.join(argv[3], "honest-%s.ir.json" % argv[2]), ir.replace("\u0085", chr(int(argv[2], 16))))
        return 0
    if len(argv) == 4 and argv[1] == "make":
        name, _, package, ir, base, edit, _ = find(argv[2])
        work = argv[3]
        source = os.path.join(work, base + ".manifest.json")
        target = os.path.join(work, name + ".manifest.json")
        if edit is None:
            if name != base:
                write(target, read(source))
        else:
            m = json.loads(read(source))
            edit(m)
            write(target, json.dumps(m, ensure_ascii=False, indent=1) + "\n")
        print("%s\t%s" % (os.path.join(work, package), os.path.join(work, ir + ".ir.json")))
        return 0
    if len(argv) == 4 and argv[1] == "judge":
        name, work = argv[2], argv[3]
        kind, want = find(name)[6]
        status = read(os.path.join(work, name + ".status")).strip()
        with open(os.path.join(work, name + ".out"), "rb") as f:
            out = f.read()
        with open(os.path.join(work, name + ".err"), "rb") as f:
            err = f.read()
        show = lambda b: b.decode("utf-8", "replace").encode("unicode_escape").decode()[:400]
        bad = []
        if kind == "ok":
            if status != "0" or out != want.encode():
                bad.append("wanted exit 0 and %r; exit %s, prints %s, refuses with %s" % (want, status, show(out), show(err)))
        else:
            if status != "1":
                bad.append("wanted a refusal (exit 1); exit %s" % status)
            if out != b"":
                bad.append("a refused package printed on standard output: %s" % show(out))
            lines = [l for l in err.decode("utf-8", "replace").split("\n") if l]
            if kind == "line":
                if err != want.encode():
                    bad.append("wanted the one line %r; standard error is %s" % (want, show(err)))
            else:
                own = [l for l in lines if l.startswith("refused\t") and not (l.split("\t") + [""] * 3)[2].endswith(".run")]
                if not own or own[0].split("\t")[2] != want or any(l.split("\t")[2] != want for l in own):
                    bad.append("wanted a refusal at %s; standard error is %s" % (want, show(err)))
                if not all(len(l.split("\t")) == 4 and l.startswith("refused\t") for l in lines):
                    bad.append("a line of standard error is no refusal line of four fields: %s" % show(err))
        for b in bad:
            print("FAIL %s: %s" % (name, b))
        if not bad:
            print("PASS: %s (%s)" % (name, "validated" if kind == "ok" else "refused, " + (want.split("\t")[2] if kind == "line" else want)))
        return 1 if bad else 0
    print(__doc__, file=sys.stderr)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv))

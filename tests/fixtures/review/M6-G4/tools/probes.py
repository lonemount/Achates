#!/usr/bin/env python3
"""Scratch roots of document-fixture probes for review/M6-G4 (README, checks 2 and 3), from docs/fixture-format.md sections 1, 3, 5
and 15, the M6-G4 note's DF1 and DF2, and docs/ir-spec.md 2.3 and 10e (the parameter kind `marker`, M6-T3b).

    probes.py lint <repo root> <scratch root>     files that the lint must refuse at their line, and three it must take
    probes.py build <repo root> <scratch root>    headers that lint, over documents that DF2 makes build errors, and three that build
    probes.py normalize <root> < output           the error lines, sorted, `<file>:<line>: <rule>` plus the validator rule or DF2's
                                                  phrase for a `document` error (message words of Jackson and of naming.md dropped)
"""
import json
import os
import re
import shutil
import sys


def scratch(repo, root):
    os.makedirs(os.path.join(root, "lean"), exist_ok=True)
    shutil.copy(os.path.join(repo, "versions.toml"), os.path.join(root, "versions.toml"))
    shutil.copy(os.path.join(repo, "lean", "lean-toolchain"), os.path.join(root, "lean", "lean-toolchain"))
    with open(os.path.join(root, "STATUS.md"), "w") as f:
        f.write("# STATUS\n\n**Milestone:** M6\n")


def header(feature, parts, extra=""):
    return ("// achates-fixture\n// source: ir-document\n// feature: %s\n// compilers: document\n// milestone: M6\n%s" % (feature, extra)) + "".join(parts)


def part(selector, verdict, reason=None):
    return "// method: %s\n// verdict: %s\n" % (selector, verdict) + ("// reason: %s\n" % reason if reason else "")


def method(cls, name="f", desc="()I", params=None, compiler="javac", ret="I", locals_=None, body=None):
    return {"id": "%s#%s%s" % (cls, name, desc), "compiler": compiler, "params": params or [],
            "ret": {"type": ret, "nullable": False, "unsigned": False},
            "locals": locals_ if locals_ is not None else [{"name": "t", "type": "I"}],
            "body": body or [{"k": "assign", "local": "t", "value": {"k": "const", "type": "I", "value": "1"}, "line": 1},
                             {"k": "return", "line": 2, "value": {"k": "load", "place": {"k": "local", "name": "t"}}}]}


def document(cls="document.D", methods=None, extra=None):
    d = {"schema": "achates-ir/0.1", "methods": methods or [method(cls)]}
    d.update(extra or {})
    return json.dumps(d, indent=1) + "\n"


def write(root, path, text):
    p = os.path.join(root, "tests", "fixtures", path)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p, "w", encoding="utf-8", newline="") as f:
        f.write(text)


INT_PARAM = [{"name": "x", "type": "I", "nullable": False, "unsigned": False}]
MARKER = {"name": "m", "type": "Ljava/lang/Object;", "nullable": False, "unsigned": False, "kind": "marker"}


def lint(repo, root):
    scratch(repo, root)
    ok = lambda f: header(f, [part("f", "ACCEPT")])
    write(root, "java/document/Ok.ir", ok("Ok") + document("document.Ok"))
    write(root, "java/spec/Spec.ir", ok("Spec") + document("document.Spec"))
    write(root, "kotlin/document/Kt.ir", ok("Kt") + document("document.Kt"))
    write(root, "review/X/Rev.ir", ok("Rev") + document("document.Rev"))
    write(root, "review/X/NoMarker.ir", "{}\n")
    write(root, "java/document/sub/Deep.ir", ok("Deep") + document("document.Deep"))
    write(root, "java/document/Twin.ir", ok("Twin") + document("document.Twin"))
    write(root, "java/document/Twin.java", "// achates-fixture\n// source: ir-document\n// feature: Twin\n// compilers: javac\n// milestone: M6\n"
          "// verdict: ACCEPT\n// evidence: diff+monitor\npackage document;\npublic class Twin { public static int f() { return 1; } }\n")
    write(root, "java/document/Ev.ir", header("Ev", [part("f", "ACCEPT")], "// evidence: none\n") + document("document.Ev"))
    write(root, "java/document/Cov.ir", header("Cov", [part("f", "ACCEPT") + "// covers: rule:statics\n"]) + document("document.Cov"))
    write(root, "java/document/Wit.ir", header("Wit", [part("f", "REJECT", "STATIC_ARRAY_WRITE") + "// witness: g\n"]) + document("document.Wit"))
    write(root, "java/document/NoParts.ir", header("NoParts", [], "// verdict: ACCEPT\n") + document("document.NoParts"))
    write(root, "java/document/Jc.ir", ok("Jc").replace("compilers: document", "compilers: javac") + document("document.Jc"))
    write(root, "java/document/Src.ir", ok("Src").replace("source: ir-document", "source: ownership-rule") + document("document.Src"))
    write(root, "java/document/Clinit.ir", header("Clinit", [part("<clinit>()V", "ACCEPT")]) + document("document.Clinit"))
    write(root, "java/document/HeadCr.ir", ok("HeadCr").replace("// milestone: M6\n", "// milestone: M6\r\n") + document("document.HeadCr"))
    # the document's own CR LF is JSON white space (V-SYN-1), not the header's
    write(root, "java/document/DocCr.ir", ok("DocCr") + document("document.DocCr").replace("\n", "\r\n"))
    write(root, "java/ownership/Own.java", "// achates-fixture\n// source: ir-document\n// feature: Own\n// compilers: javac\n// milestone: M6\n"
          "// verdict: ACCEPT\n// evidence: diff+monitor\npackage ownership;\npublic class Own { public static int f() { return 1; } }\n")
    # a header ends at its first line that is not a comment: the `// method: g` after the blank line is document text (a build error)
    write(root, "java/document/Blank.ir", ok("Blank") + "\n// method: g\n" + document("document.Blank"))


def build(repo, root):
    scratch(repo, root)
    ok = lambda f: header(f, [part("f", "ACCEPT")])
    write(root, "java/document/B00Ok.ir", ok("B00Ok") + document("document.B00Ok"))
    write(root, "java/document/B01Classes.ir", ok("B01Classes") + document("document.B01Classes", extra={
        "classes": [{"name": "document.K", "kind": "final", "super": "java.lang.Object", "fields": []}]}))
    write(root, "java/document/B02Ecj.ir", ok("B02Ecj") + document(methods=[method("document.B02Ecj", compiler="ecj")]))
    write(root, "java/document/B03Sub.ir", ok("B03Sub") + document("document.sub.B03Sub"))
    write(root, "java/document/B04Other.ir", header("B04Other", [part("document.B04Other#f", "ACCEPT")]) + document("other.B04Other"))
    write(root, "java/document/B05Const.ir", ok("B05Const") + document("document.B05Const", extra={
        "constants": [{"class": "other.T", "name": "v", "type": "I", "value": "3"}]}))
    write(root, "java/document/B06None.ir", header("B06None", [part("g", "ACCEPT")]) + document("document.B06None"))
    write(root, "java/document/B07Two.ir", header("B07Two", [part("f", "ACCEPT")]) + document(methods=[
        method("document.B07Two"), method("document.B07Two", desc="(I)I", params=INT_PARAM)]))
    write(root, "java/document/B08Under.ir", header("B08Under", [part("_f", "ACCEPT")]) + document(methods=[method("document.B08Under", name="_f")]))
    write(root, "java/document/B09Order.ir", ok("B09Order") + document(methods=[method("document.B09Order", name="g"), method("document.B09Order")]))
    # the primary class is the first method's (2.1's order): `f` names no method of document.A
    write(root, "java/document/B10First.ir", ok("B10First") + document(methods=[method("document.A", name="x"), method("document.B10First")]))
    write(root, "java/document/B11Empty.ir", ok("B11Empty") + '{"schema":"achates-ir/0.1","methods":[]}\n')
    write(root, "java/document/B12Trail.ir", ok("B12Trail") + document("document.B12Trail") + "\n// trailing\n")
    write(root, "java/document/B13Bom.ir", ok("B13Bom") + "﻿" + document("document.B13Bom"))
    # a parameter kind that the grammar does not have: 10e's V-SYN-2 admits `kind` only with the value "marker" (README, "Since M6-T3b")
    write(root, "java/document/B14Kind.ir", ok("B14Kind") + document(methods=[method("document.B14Kind", desc="(I)I", params=[dict(INT_PARAM[0], kind="other")])]))
    write(root, "java/document/B15Nested.ir", header("B15Nested", [part("B15Nested$In#f", "ACCEPT")]) + document("document.B15Nested$In"))
    write(root, "java/document/B16Call.ir", ok("B16Call") + document(methods=[method("document.B16Call", body=[
        {"k": "assign", "local": "t", "value": {"k": "call", "target": "document.B16Call#g()I", "args": []}, "line": 1},
        {"k": "return", "line": 2, "value": {"k": "load", "place": {"k": "local", "name": "t"}}}]), method("document.B16Call", name="g")]))
    write(root, "java/document/B17Throw.ir", header("B17Throw", [part("f", "REJECT", "STATIC_ARRAY_WRITE")]) + document(methods=[method(
        "document.B17Throw", desc="()V", ret="V", locals_=[], body=[{"k": "throw", "class": "java.lang.IllegalStateException", "line": 1}])]))
    write(root, "java/document/B18Overload.ir", header("B18Overload", [part("f(I)I", "ACCEPT")]) + document(methods=[
        method("document.B18Overload", desc="(I)I", params=INT_PARAM), method("document.B18Overload", desc="(J)J", ret="J",
        params=[{"name": "x", "type": "J", "nullable": False, "unsigned": False}], locals_=[], body=[
            {"k": "return", "line": 1, "value": {"k": "load", "place": {"k": "local", "name": "x"}}}]),
        method("document.B18Overload", name="f_I_I")]))
    write(root, "java/document/B19Clinit.ir", ok("B19Clinit") + document(methods=[method("document.B19Clinit", name="<clinit>", desc="()V", ret="V",
        locals_=[], body=[{"k": "return"}]), method("document.B19Clinit")]))
    # B14Kind's document before M6-T3b: the kind `marker` on a method that is no marker method (10e's V-MARK-1)
    write(root, "java/document/B20Mark.ir", ok("B20Mark") + document(methods=[method("document.B20Mark", desc="(I)I", params=[dict(INT_PARAM[0], kind="marker")])]))
    # a marker declaration that every rule of 10e admits (V-MARK-1, V-MARK-2, V-TYP-1's exception): DF2 (b)'s own clause refuses it
    write(root, "java/document/B21Default.ir", ok("B21Default") + document(methods=[method("document.B21Default", name="f$default",
        desc="(ILjava/lang/Object;)I", params=[INT_PARAM[0], MARKER], locals_=[], body=[
            {"k": "return", "line": 1, "value": {"k": "load", "place": {"k": "local", "name": "x"}}}]), method("document.B21Default")]))


LINE = re.compile(r"^(tests/fixtures/\S+?):(\d+): ([a-z][a-z-]*): (.*)$")


def normalize(root):
    out = []
    for line in sys.stdin.read().splitlines():
        m = LINE.match(line.replace(root.rstrip("/") + "/", ""))
        if not m:
            continue
        f, n, rule, msg = m.groups()
        if rule == "document":
            v = re.match(r"(V-[A-Z]+-\d+)", msg)
            msg = v.group(1) if v else ("document fixture: " + msg.split("document fixture: ", 1)[1] if "document fixture: " in msg
                                        else "naming: " + ("`_`" if "starts with `_`" in msg else "two names" if "would both be" in msg else msg))
            out.append("%s:%s: %s: %s" % (f, n, rule, msg))
        else:
            out.append("%s:%s: %s" % (f, n, rule))
    print("\n".join(sorted(out)))


if __name__ == "__main__":
    if sys.argv[1] == "normalize":
        normalize(sys.argv[2])
    else:
        {"lint": lint, "build": build}[sys.argv[1]](sys.argv[2], sys.argv[3])

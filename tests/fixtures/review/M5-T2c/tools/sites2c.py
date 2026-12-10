#!/usr/bin/env python3
"""The M5-T2c reviewer's check of round 4's closed form at each arraycopy site (docs/reviews/M5-T2c.md, "Reviewer step before
round 4"). Not product code. The JDK's javap is the oracle for where each call is; the lifter's document is judged against it.

    python3 sites2c.py <javap.txt> [--linked <regex>] <label>=<document.ir.json>=<class file>[,<class file>...] ...

<javap.txt> is the output of `javap -sysinfo -c -p -s` on every class file named (each section starts "Classfile <path>"). For each
method record of each document whose class is one of its class files, the record must have UNKNOWN_EXTERNAL with the detail
java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V exactly at the offsets of that method's `invokestatic
java/lang/System.arraycopy` in the class file, once each, and at no other offset (L12, 7.2 E2 3 of round 4: a caller that step 1 or
step 2 refuses is not analysed, so the call does not link, and 7.1 gives the caller UNKNOWN_EXTERNAL at it). A record with no such
call has no such reason. With --linked (round 4, run.sh section 12), a record whose id matches <regex> (re.search) is one whose arraycopy
calls are of two int[] in a method that steps 1 and 2 let through: it has step 3's analysis, each such call links (E2 3), and it has
no such reason at all, lifted or not.
Prints "ok   ..." or "FAIL ..." per record, and "rec <label> <id> <reasons>" lines for the caller's own comparisons (a reason is
CODE[:detail][@at]).
"""
import json
import os
import re
import sys

COPY = "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"
CALL = re.compile(r"^\s+(\d+): invokestatic\s+#\d+\s+// Method java/lang/System\.arraycopy:\(Ljava/lang/Object;ILjava/lang/Object;II\)V$")
CLASS = re.compile(r"^(?:[a-z]+ )*(?:class|interface|enum) ([\w.$]+)")
HEAD = re.compile(r"^  (?:.* )?([\w.$<>]+)\(.*\);$")


def sites(javap):
    """{class file path: {method id: [offsets of the arraycopy calls]}}"""
    out, path, cls, name, mid = {}, None, None, None, None
    for line in open(javap, encoding="utf-8"):
        line = line.rstrip("\n")
        if line.startswith("Classfile "):
            path, cls, name, mid = os.path.realpath(line[len("Classfile "):]), None, None, None
            out[path] = {}
            continue
        m = CLASS.match(line)
        if m and path is not None and cls is None:
            cls = m.group(1)
            continue
        m = HEAD.match(line)
        if m:
            name = m.group(1)
            name = "<init>" if name == cls else name
            continue
        if line == "  static {};":
            name = "<clinit>"
            continue
        if line.startswith("    descriptor: ") and name is not None:
            mid = cls + "#" + name + line[len("    descriptor: "):]
            out[path][mid] = []
            name = None
            continue
        m = CALL.match(line)
        if m and mid is not None:
            out[path][mid].append(int(m.group(1)))
    return out


def text(r):
    return r["code"] + (":" + r["detail"] if "detail" in r else "") + ("@%d" % r["at"] if "at" in r else "")


def main(argv):
    calls = sites(argv[1])
    bad = 0
    args = argv[2:]
    linked = None
    if args[:1] == ["--linked"]:
        linked, args = re.compile(args[1]), args[2:]
    for arg in args:
        label, doc, files = arg.split("=")
        known = {}
        for f in map(os.path.realpath, files.split(",")):
            if f not in calls:
                print("FAIL %s: javap has no section for %s" % (label, f))
                bad += 1
                continue
            known.update(calls[f])
        methods = json.load(open(doc, encoding="utf-8"))["methods"]
        if not methods:
            print("FAIL %s: the document has no method record" % label)
            bad += 1
        for m in methods:
            reasons = m.get("refused", [])
            print("rec %s %s %s" % (label, m["id"], ", ".join(text(r) for r in reasons) or "LIFTED"))
            if m["id"] not in known:
                print("FAIL %s %s: no method of the class files" % (label, m["id"]))
                bad += 1
                continue
            want = sorted(known[m["id"]])
            got = sorted(r.get("at", -1) for r in reasons if r["code"] == "UNKNOWN_EXTERNAL" and r.get("detail") == COPY)
            if linked is not None and linked.search(m["id"]):
                if got:
                    print("FAIL %s %s: UNKNOWN_EXTERNAL:%s at %s, but steps 1 and 2 let the method through: it has step 3's analysis "
                          "and E2 3 links the arraycopy of two int[] (round 4)" % (label, m["id"], COPY, got))
                    bad += 1
                elif want:
                    print("ok   %s %s: steps 1 and 2 let it through, and each arraycopy (%s) links: no UNKNOWN_EXTERNAL of it"
                          % (label, m["id"], ", ".join(map(str, want))))
                else:
                    print("ok   %s %s: no arraycopy call, no UNKNOWN_EXTERNAL of it" % (label, m["id"]))
                continue
            if "body" in m or got != want:
                print("FAIL %s %s: UNKNOWN_EXTERNAL:%s at %s, the calls are at %s (round 4: a caller that step 1 or 2 refuses is not "
                      "analysed, so each arraycopy in it is unlinked, once, at its instruction)" % (label, m["id"], COPY, got or "none", want or "none"))
                bad += 1
            elif want:
                print("ok   %s %s: UNKNOWN_EXTERNAL:java.lang.System#arraycopy(...) at each arraycopy call (%s) and nowhere else"
                      % (label, m["id"], ", ".join(map(str, want))))
            else:
                print("ok   %s %s: no arraycopy call, no UNKNOWN_EXTERNAL of it" % (label, m["id"]))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))

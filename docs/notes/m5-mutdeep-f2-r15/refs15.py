#!/usr/bin/env python3
"""P40's listing (architect, M5-mutdeep-f2 round 15): the self-test's check of the bracketed calls (round 14's item 6 (b)), for all four
targets, by rule (F31). It reads class files with refs14.py's reader of the format (JVMS 21 sections 4.4 and 4.7.23: invoke instructions,
ldc of a method handle, the bootstrap method and arguments of an invokedynamic or a dynamic constant, unreached Methodref constants).

  python3 refs15.py --nests SRC --bracketing C.m[,C.m...] [--round14] JAR...

The rule:
  - the hashed side: what a result key hashes as code, by K (a)'s own rule (KeyCode.java): every jar but the CLI's, and in the CLI's jar
    the nests that ExtractionMemo.OWN_CLASSES and each nestHash(X.class) of the CLI's sources (SRC) name. K (a) holds it to main's bytes;
    the caller side: every other class (the CLI's unhashed classes, EvidenceJudge among them);
  - the targets T: Harness.runOperation, Harness.runVectors, Diff.run, EvidenceJudge.run;
  - the result code R: T, and every method of the hashed side whose code references a member of R in any form of the format, to a
    fixpoint (so a hashed method that holds a call into result code is result code too: today Harness.run and its lambda);
  - every reference to a member of R is judged where it is: on the hashed side, allowed (main's code, held by K (a); it runs inside
    whatever bracket its caller opened); on the caller side, allowed only as an invoke instruction of a target in a bracketing method
    (--bracketing, by class and name); anything else on the caller side is refused: an invoke of a target elsewhere (a lambda's body is a
    synthetic method of its own, not the bracketing method), any reference to a member of R that is not a target, a method handle, an
    ldc, a bootstrap argument, an unreached constant, a string equal to a distinctive name of R (all but "run").
  - with --round14: round 14's item 6 (b) as written, as the reviewer applied it (an invoke instruction in the CLI's jar; anything else
    refused), for comparison.
Output: the hashed nests; R; then one line per reference: <verdict> <jar> <class> <method> <how> <target> (tab-separated); then counts.
Dispatch through an interface or superclass method that a hashed object implements, and reflection, reach R with no reference to R in
the format: the listing cannot see them (the hit rule's red on a read with no open bracket is what holds; P40 shows it on Harness.run).
"""
import os, re, struct, sys, zipfile

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "m5-mutdeep-f2-r14"))
sys.dont_write_bytecode = True
import refs14   # noqa: E402

TARGETS = {("achates/conformance/Harness", "runOperation"), ("achates/conformance/Harness", "runVectors"),
           ("achates/diff/Diff", "run"), ("achates/cli/EvidenceJudge", "run")}


def nests(src):
    """K (a)'s rule (KeyCode.nests): the simple names in OWN_CLASSES = List.of(...) and in each nestHash(X.class), over SRC's sources."""
    out = set()
    own = re.compile(r"OWN_CLASSES\s*=\s*List\.of\(([^)]*)\)")
    cls = re.compile(r"(\w+)\.class")
    nh = re.compile(r"nestHash\(\s*(\w+)\.class\s*\)")
    for d, _, fs in os.walk(src):
        for f in fs:
            if f.endswith(".java"):
                text = open(os.path.join(d, f), encoding="utf-8").read()
                for m in own.finditer(text):
                    out.update(cls.findall(m.group(1)))
                out.update(nh.findall(text))
    if not out:
        raise SystemExit("no nest-hashed class found under " + src)
    return out


def classes(jar):
    """Every class of a jar: (jar name, this, cp, bsms, methods)."""
    out = []
    with zipfile.ZipFile(jar) as z:
        for e in sorted(z.namelist()):
            if e.endswith(".class"):
                this, cp, bsms, methods = refs14.parse(z.read(e))
                out.append((os.path.basename(jar), this, cp, bsms, methods))
    return out


def references(cp, bsms, methods):
    """(method name+descriptor, how, (owner, name, descriptor)) for every Methodref each method's code reaches; and the unreached ones."""
    refs, reached = [], set()
    for name, desc, code in methods:
        for op, k in refs14.code_refs(code):
            out = []
            how = "invoke" if op in refs14.INVOKE else "invokedynamic" if op == 186 else "ldc" if op in (18, 19, 20) else "op%d" % op
            refs14.follow(cp, bsms, k, how, out, set())
            for mk, path in out:
                reached.add(mk)
                refs.append((name + desc, path, refs14.member(cp, mk)))
    unreached = [refs14.member(cp, k) for k, c in enumerate(cp) if c and c[0] in (10, 11) and k not in reached]
    strings = [cp[c[1]][1] for c in cp if c and c[0] == 8]
    return refs, unreached, strings


def main(argv):
    src = argv[argv.index("--nests") + 1]
    bracketing = set(argv[argv.index("--bracketing") + 1].split(",")) - {""} if "--bracketing" in argv else set()
    round14 = "--round14" in argv
    skip = {"--nests", "--bracketing"}
    jars = [a for i, a in enumerate(argv) if not a.startswith("--") and (i == 0 or argv[i - 1] not in skip)]
    hashed_nests = nests(src)
    loaded = []
    for j in jars:
        has = False
        with zipfile.ZipFile(j) as z:
            has = any(n.startswith("achates/") for n in z.namelist())
        if has:
            loaded.extend(classes(j))

    def hashed(jar, this):
        if not jar.startswith("cli-"):
            return True
        simple = this.rsplit("/", 1)[-1].split("$", 1)[0]
        return this.startswith("achates/cli/") and simple in hashed_nests

    table = []   # (side, jar, class, method, how, (owner, name, desc))
    extra = []   # (side, jar, class, kind, text)
    for jar, this, cp, bsms, methods in loaded:
        side = "hashed" if hashed(jar, this) else "caller"
        refs, unreached, strings = references(cp, bsms, methods)
        for m, how, t in refs:
            table.append((side, jar, this, m, how, t))
        for t in unreached:
            extra.append((side, jar, this, "unreached constant", t))
        for s in strings:
            extra.append((side, jar, this, "string", s))
    # R by fixpoint over the hashed side's references
    R = set()
    while True:
        new = {(c, m) for side, jar, c, m, how, (o, n, d) in table
               if side == "hashed" and ((o, n) in TARGETS or (o, n + d) in R) and (c, m) not in R}
        if not new:
            break
        R |= new

    def in_r(o, n, d):
        return (o, n) in TARGETS or (o, n + d) in R

    names = {n for o, n in TARGETS} | {m.split("(", 1)[0] for c, m in R}
    names.discard("run")
    print("hashed nests of the CLI's jar (K (a)'s rule): " + " ".join(sorted(hashed_nests)))
    print("R, the result code (the targets, and the hashed methods that reference R, to a fixpoint): "
          + " ".join(sorted("%s.%s" % (o.rsplit("/", 1)[-1], n) for o, n in TARGETS))
          + " | " + " ".join(sorted("%s.%s" % (c.rsplit("/", 1)[-1], m.split("(", 1)[0]) for c, m in R)))
    counts = {}
    for side, jar, c, m, how, (o, n, d) in table:
        if not in_r(o, n, d) or round14 and (o, n) not in TARGETS:
            continue
        mname = m.split("(", 1)[0]
        if round14:
            ok = how == "invoke" and c.startswith("achates/cli/")
            verdict = "allowed (round 14: an invoke in the CLI's jar)" if ok else "refused (round 14)"
        elif side == "hashed":
            verdict = "allowed (hashed: main's code, held by K (a))"
        elif how == "invoke" and (o, n) in TARGETS and "%s.%s" % (c.rsplit("/", 1)[-1], mname) in bracketing:
            verdict = "allowed (a bracketing method's invoke of a target)"
        elif (o, n) not in TARGETS:
            verdict = "refused (the caller side references result code that is not a target)"
        elif how != "invoke":
            verdict = "refused (a target by a handle, " + how + ", not an invoke)"
        else:
            verdict = "refused (an invoke of a target outside every bracketing method)"
        counts[verdict.split(" (")[0] + " " + side] = counts.get(verdict.split(" (")[0] + " " + side, 0) + 1
        print("%s\t%s\t%s\t%s\t%s\t%s.%s" % (verdict, jar, c, mname, how, o.rsplit("/", 1)[-1], n))
    for side, jar, c, kind, t in ([] if round14 else extra):
        hit = (kind == "unreached constant" and in_r(*t)) or (kind == "string" and t in names)
        if not hit:
            continue
        what = "%s.%s" % (t[0].rsplit("/", 1)[-1], t[1]) if kind == "unreached constant" else '"%s"' % t
        if round14:
            verdict = "refused (round 14)"
        else:
            verdict = "allowed (hashed: main's code, held by K (a))" if side == "hashed" else "refused (an " + kind + ")" \
                if kind == "unreached constant" else "refused (a string equal to a name of R)"
        counts[verdict.split(" (")[0] + " " + side] = counts.get(verdict.split(" (")[0] + " " + side, 0) + 1
        print("%s\t%s\t%s\t-\t%s\t%s" % (verdict, jar, c, kind, what))
    print("counts: " + ", ".join("%s %d" % (k, v) for k, v in sorted(counts.items())))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))

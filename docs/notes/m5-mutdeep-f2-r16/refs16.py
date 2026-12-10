#!/usr/bin/env python3
"""P45's listing (architect, M5-mutdeep-f2 round 16): round 15's rule for the bracketed calls (refs15.py), with every name an exact identity
(F34). A class is its binary name in the jar that holds it; a method is its owner's binary name, its name and its descriptor. Nothing is
named by a simple name, a package-less name, a name without a descriptor or a source name.

  python3 refs16.py --nests SRC [--bracketing OWNER.NAME(DESC)[,OWNER.NAME(DESC)...]] JAR...

The identities (decision "M5-mutdeep-f2, round 16's form", item 2):
  - the hashed side is K (a)'s own set (KeyCode.java): every class of every jar of the install but the CLI's (cli-*.jar), and in the CLI's
    jar exactly the classes whose binary name is achates/cli/<X> or achates/cli/<X>$<rest> for an X of the nest rule (the simple names in
    OWN_CLASSES and in each nestHash(X.class) of the CLI's sources, SRC); each X must resolve to achates/cli/<X>.class in the CLI's jar, else
    the listing stops (exit 2). A class of another package or of another name is the caller side, whatever its simple name (refs15.py
    counted achates/cli/sub/<X> as hashed: an F34 member found by this round's plants);
  - the targets: owner binary name and name are typed (TARGETS); the descriptor is read from the owner's class file (on the hashed side for
    Harness's and Diff's, in the CLI's jar for EvidenceJudge's, which K (c) holds), which must hold exactly one method of that name, else
    the listing stops (exit 2: main added an overload; a decision names the target);
  - R, the result code, is a set of (owner, name, descriptor): the targets, and every hashed method (its own class's binary name, name and
    descriptor) whose code references a member of R, to a fixpoint. A lambda's body (lambda$m$n), a bridge method and any synthetic method
    are methods of their own;
  - a bracketing method is named once by owner binary name, name and descriptor (--bracketing); it must exist exactly once in the CLI's
    jar, neither synthetic nor bridge, else the listing stops (exit 2). A nest member, an overload, a bridge method and a class of the same
    simple name in another package are other methods;
  - a binary name held by two jars of the install, or twice in one jar, stops the listing (exit 2): a reference names its owner by binary
    name alone, and the JVM would take the class path's first; K (a) refuses the second copy too;
  - a reference to an owner and name of R with a descriptor that is not R's is refused (fails closed: no such method of main's, or a new
    overload).
The verdicts are round 15's: on the hashed side allowed (main's code, held by K (a)); on the caller side allowed only as an invoke
instruction of a target inside a bracketing method; anything else refused (an invoke elsewhere, result code that is not a target, a
handle, an ldc, a bootstrap argument, an unreached constant naming R, a string equal to a distinctive name of R).
Output: the nests; R; one line per reference, tab-separated: <verdict> <jar> <class> <method(desc)> <how> <owner.name(desc)>; counts.
Exit 0; 2 on a stop (each stop printed as "STOP: ...").
"""
import os, re, struct, sys, zipfile

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "m5-mutdeep-f2-r14"))
import refs14   # noqa: E402  (code_refs, follow, member, INVOKE: the reader of the format, JVMS 4.4 and 4.7.23)

TARGETS = [("achates/conformance/Harness", "runOperation"), ("achates/conformance/Harness", "runVectors"),
           ("achates/diff/Diff", "run"), ("achates/cli/EvidenceJudge", "run")]
ACC_BRIDGE, ACC_SYNTHETIC = 0x0040, 0x1000
CLI_JAR = re.compile(r"^cli-[^/]*\.jar$")


def parse(data):
    """refs14.parse with each method's access flags and the class's NestHost and NestMembers attributes."""
    i = 10
    count = struct.unpack_from(">H", data, 8)[0]
    cp = [None] * count
    k = 1
    while k < count:
        tag = data[i]
        if tag == 1:
            n = struct.unpack_from(">H", data, i + 1)[0]; cp[k] = (1, data[i + 3:i + 3 + n].decode("utf-8", "replace")); i += 3 + n
        elif tag in (3, 4):
            cp[k] = (tag,); i += 5
        elif tag in (5, 6):
            cp[k] = (tag,); i += 9; k += 1
        elif tag in (7, 8, 16, 19, 20):
            cp[k] = (tag, struct.unpack_from(">H", data, i + 1)[0]); i += 3
        elif tag in (9, 10, 11, 12, 17, 18):
            cp[k] = (tag,) + struct.unpack_from(">HH", data, i + 1); i += 5
        elif tag == 15:
            cp[k] = (15, data[i + 1], struct.unpack_from(">H", data, i + 2)[0]); i += 4
        else:
            raise ValueError("constant pool tag %d" % tag)
        k += 1
    access = struct.unpack_from(">H", data, i)[0]
    this = cp[cp[struct.unpack_from(">H", data, i + 2)[0]][1]][1]
    i += 6
    n = struct.unpack_from(">H", data, i)[0]; i += 2 + 2 * n

    def attrs(i):
        out = []
        n = struct.unpack_from(">H", data, i)[0]; i += 2
        for _ in range(n):
            name, length = struct.unpack_from(">HI", data, i)
            out.append((cp[name][1], data[i + 6:i + 6 + length])); i += 6 + length
        return out, i

    n = struct.unpack_from(">H", data, i)[0]; i += 2
    for _ in range(n):
        _, i = attrs(i + 6)
    methods = []
    n = struct.unpack_from(">H", data, i)[0]; i += 2
    for _ in range(n):
        flags, name, desc = struct.unpack_from(">HHH", data, i)
        a, i = attrs(i + 6)
        code = next((b for an, b in a if an == "Code"), None)
        methods.append((cp[name][1], cp[desc][1], flags, code[8:8 + struct.unpack_from(">I", code, 4)[0]] if code else b""))
    cattrs, _ = attrs(i)
    bsms, nest_members, nest_host = [], [], None
    for an, b in cattrs:
        if an == "BootstrapMethods":
            j = 2
            for _ in range(struct.unpack_from(">H", b, 0)[0]):
                ref, m = struct.unpack_from(">HH", b, j)
                bsms.append((ref, list(struct.unpack_from(">%dH" % m, b, j + 4)))); j += 4 + 2 * m
        elif an == "NestMembers":
            n = struct.unpack_from(">H", b, 0)[0]
            nest_members = [cp[cp[x][1]][1] for x in struct.unpack_from(">%dH" % n, b, 2)]
        elif an == "NestHost":
            nest_host = cp[cp[struct.unpack_from(">H", b, 0)[0]][1]][1]
    return {"this": this, "access": access, "cp": cp, "bsms": bsms, "methods": methods, "nest_members": nest_members, "nest_host": nest_host}


def nests(src):
    """The nest rule, as KeyCode.java reads it: the simple names in OWN_CLASSES = List.of(...) and in each nestHash(X.class) of SRC's sources."""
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
    return out


def load(jars, stops):
    """Every class of every jar that holds achates classes: (jar name, parsed). Duplicate binary names, in one jar or across jars, are stops."""
    out, where = [], {}
    for j in jars:
        with zipfile.ZipFile(j) as z:
            names = z.namelist()
            if not any(n.startswith("achates/") for n in names):
                continue
            seen = {}
            for e in names:
                if e.endswith(".class"):
                    seen[e] = seen.get(e, 0) + 1
            for e, c in sorted(seen.items()):
                if c > 1:
                    stops.append("the entry %s is in %s %d times" % (e, os.path.basename(j), c))
            for e in sorted(seen):
                p = parse(z.read(e))
                out.append((os.path.basename(j), p))
                where.setdefault(p["this"], []).append(os.path.basename(j))
    for this, js in sorted(where.items()):
        if len(js) > 1:
            stops.append("the binary name %s is held by %s" % (this, " and ".join(js)))
    return out


def references(p):
    """(method name, descriptor, flags, how, (owner, name, descriptor)) for every Methodref each method's code reaches; the unreached; the strings."""
    cp, bsms = p["cp"], p["bsms"]
    refs, reached = [], set()
    for name, desc, flags, code in p["methods"]:
        for op, k in refs14.code_refs(code):
            out = []
            how = "invoke" if op in refs14.INVOKE else "invokedynamic" if op == 186 else "ldc" if op in (18, 19, 20) else "op%d" % op
            refs14.follow(cp, bsms, k, how, out, set())
            for mk, path in out:
                reached.add(mk)
                refs.append((name, desc, flags, path, refs14.member(cp, mk)))
    unreached = [refs14.member(cp, k) for k, c in enumerate(cp) if c and c[0] in (10, 11) and k not in reached]
    strings = [cp[c[1]][1] for c in cp if c and c[0] == 8]
    return refs, unreached, strings


def bracketing_spec(spec):
    m = re.match(r"^(.+)\.([^.(]+)(\(.*)$", spec)
    if not m:
        raise SystemExit("a bracketing method is named OWNER.NAME(DESC): " + spec)
    return m.group(1), m.group(2), m.group(3)


def main(argv):
    src = argv[argv.index("--nests") + 1]
    bracketing = set()
    if "--bracketing" in argv:
        bracketing = {bracketing_spec(s) for s in argv[argv.index("--bracketing") + 1].split(",") if s}
    skip = {"--nests", "--bracketing"}
    jars = [a for i, a in enumerate(argv) if not a.startswith("--") and (i == 0 or argv[i - 1] not in skip)]
    stops = []
    nest_names = nests(src)
    if not nest_names:
        stops.append("no nest-hashed class found under " + src)
    loaded = load(jars, stops)
    hashed_pattern = re.compile(r"^achates/cli/(%s)(\$[^/]*)?$" % "|".join(sorted(map(re.escape, nest_names))))
    cli_classes = {p["this"] for jar, p in loaded if CLI_JAR.match(jar)}
    for x in sorted(nest_names):
        if "achates/cli/" + x not in cli_classes:
            stops.append("the nest rule names %s, and the CLI's jar holds no achates/cli/%s.class" % (x, x))

    def hashed(jar, this):
        return not CLI_JAR.match(jar) or hashed_pattern.match(this) is not None

    # the targets' descriptors, from the owner's class file: exactly one method of the name
    targets = set()
    for owner, name in TARGETS:
        found = sorted((desc, jar) for jar, p in loaded if p["this"] == owner for n, desc, flags, code in p["methods"] if n == name)
        if len(found) != 1:
            stops.append("the target %s.%s has %d methods of that name in its owner (%s)" % (owner, name, len(found), ", ".join(d for d, j in found) or "none"))
        else:
            targets.add((owner, name, found[0][0]))
    # the bracketing methods: each exists exactly once in the CLI's jar, neither synthetic nor bridge
    for owner, name, desc in sorted(bracketing):
        found = [flags for jar, p in loaded if CLI_JAR.match(jar) and p["this"] == owner for n, d, flags, code in p["methods"] if n == name and d == desc]
        if len(found) != 1:
            stops.append("the bracketing method %s.%s%s is in the CLI's jar %d times" % (owner, name, desc, len(found)))
        elif found[0] & (ACC_BRIDGE | ACC_SYNTHETIC):
            stops.append("the bracketing method %s.%s%s is %s" % (owner, name, desc, "a bridge method" if found[0] & ACC_BRIDGE else "synthetic"))
    if stops:
        for s in stops:
            print("STOP: " + s)
        return 2

    table, extra = [], []
    for jar, p in loaded:
        side = "hashed" if hashed(jar, p["this"]) else "caller"
        refs, unreached, strings = references(p)
        for name, desc, flags, how, t in refs:
            table.append((side, jar, p["this"], name, desc, flags, how, t))
        for t in unreached:
            extra.append((side, jar, p["this"], "unreached constant", t))
        for s in strings:
            extra.append((side, jar, p["this"], "string", s))
    R = set(targets)
    while True:
        new = {(c, n, d) for side, jar, c, n, d, flags, how, t in table if side == "hashed" and t in R and (c, n, d) not in R}
        if not new:
            break
        R |= new
    r_names = {(o, n) for o, n, d in R}
    distinctive = {n for o, n, d in R} - {"run"}

    def show(t):
        return "%s.%s%s" % (t[0], t[1], t[2])

    print("hashed nests of the CLI's jar (K (a)'s rule, by binary name): " + " ".join(sorted("achates/cli/" + x for x in nest_names)))
    print("the targets, their descriptors read from their owners' class files: " + " ".join(sorted(show(t) for t in targets)))
    print("R, the result code (the targets, and the hashed methods that reference R, to a fixpoint): " + " ".join(sorted(show(t) for t in R - targets)))
    counts = {}

    def count(verdict, side):
        k = verdict.split(" (")[0] + " " + side
        counts[k] = counts.get(k, 0) + 1

    for side, jar, c, n, d, flags, how, t in table:
        if t not in R and t[:2] not in r_names:
            continue
        if side == "hashed":
            verdict = "allowed (hashed: main's code, held by K (a))"
        elif t not in R:
            verdict = "refused (an owner and name of R with a descriptor that is not R's)"
        elif how == "invoke" and t in targets and (c, n, d) in bracketing:
            verdict = "allowed (a bracketing method's invoke of a target)"
        elif t not in targets:
            verdict = "refused (the caller side references result code that is not a target)"
        elif how != "invoke":
            verdict = "refused (a target by a handle, " + how + ", not an invoke)"
        else:
            verdict = "refused (an invoke of a target outside every bracketing method)"
        count(verdict, side)
        print("%s\t%s\t%s\t%s%s%s\t%s\t%s" % (verdict, jar, c, n, d, " [bridge]" if flags & ACC_BRIDGE else " [synthetic]" if flags & ACC_SYNTHETIC else "", how, show(t)))
    for side, jar, c, kind, t in extra:
        hit = (kind == "unreached constant" and (t in R or t[:2] in r_names)) or (kind == "string" and t in distinctive)
        if not hit:
            continue
        what = show(t) if kind == "unreached constant" else '"%s"' % t
        if side == "hashed":
            verdict = "allowed (hashed: main's code, held by K (a))"
        elif kind == "unreached constant":
            verdict = "refused (an unreached constant naming R)"
        else:
            verdict = "refused (a string equal to a name of R)"
        count(verdict, side)
        print("%s\t%s\t%s\t-\t%s\t%s" % (verdict, jar, c, kind, what))
    print("counts: " + ", ".join("%s %d" % (k, v) for k, v in sorted(counts.items())))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))

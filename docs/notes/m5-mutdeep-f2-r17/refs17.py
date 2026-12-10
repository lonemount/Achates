#!/usr/bin/env python3
"""P48's listing (architect, M5-mutdeep-f2 round 17): round 16's rule for the bracketed calls (refs16.py: the identity rule, round 15's
verdicts) with every assumption the listing makes about what it reads stated and enforced (F36 to F38). A shape that breaks an assumption
stops the listing (exit 2, each stop printed as "STOP: ..."); nothing is read from source text.

  python3 refs17.py --nests-jar A_CLI_JAR --nests-declared X,Y,... [--bracketing OWNER.NAME(DESC)=TOWNER.TNAME[,...]] JAR...

What it reads, and the assumption enforced on each (decision "M5-mutdeep-f2, round 17's form", item 2):
  jars      every JAR given; a jar is loaded when it holds an entry beneath achates/ (today the install's 20 own jars; the 18 others hold
            none, are hashed whole by K (a) and are not read here). In a loaded jar: the manifest's only attribute is Manifest-Version, in
            every section (so no Multi-Release, Class-Path, Sealed, Automatic-Module-Name, digests); META-INF/ holds nothing but MANIFEST.MF
            (so no versioned entry, signature file, INDEX.LIST, services); no entry name occurs twice; every .class entry is a class file of
            major version 65 and minor 0 whose this_class names its entry (achates/cli/X.class holds achates/cli/X); in the CLI's jar
            (cli-<v>.jar) every .class entry is beneath achates/cli/; a binary name is held by one loaded jar.
  classes   every Utf8 constant is well-formed modified UTF-8 (JVMS 4.4.7); every class name, member name and descriptor is printable ASCII (0x21 to 0x7e); no method
            is native. The owner of each target is ACC_FINAL, not an interface, its superclass java/lang/Object with no superinterface, and
            holds exactly one method of the target's name (so a Methodref resolves to a target only when it names the owner: JVMS 5.4.3.3
            searches the named class, then its superclasses, then its superinterfaces, and a final class has no subclass to search from;
            no method of the owner overrides one of Object's, so nothing a Methodref resolves to elsewhere selects a target at run time).
            A bracketing method exists exactly once in the CLI's jar, neither synthetic nor bridge, and is bound to one target (N71): inside
            it the one allowed reference to R is its first invoke instruction of that target; an invoke of another target, or a second
            invoke of its own, is refused.
  the nests the hashed side's set (K (a)'s) is read from main's compiled code (A_CLI_JAR, main's install's CLI jar): the class constants
            that ExtractionMemo.<clinit> passes to List.of for OWN_CLASSES, and the class constant that precedes each invokestatic of
            ExtractionMemo.nestHash in any class of that jar; a nestHash call whose argument is not a constant is allowed only in
            ExtractionMemo.identity, the loop over OWN_CLASSES; any other reference to nestHash (a handle, an unreached constant) stops.
            The set must equal the declared list (--nests-declared, the self-test's), else a stop. Each X of the set must resolve to
            achates/cli/X.class in the CLI's jar given.
The verdicts are round 16's: on the hashed side allowed; on the caller side allowed only as an invoke instruction of a target inside a
bracketing method; anything else refused.
Output: the nests; the targets; R; one line per reference: <verdict> <jar> <class> <method(desc)> <how> <owner.name(desc)>; counts.
Exit 0; 2 on a stop.
"""
import os, re, struct, sys, zipfile

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "m5-mutdeep-f2-r14"))
import refs14   # noqa: E402  (code_refs, follow, member, INVOKE, LEN, CPREF: the reader of the format, JVMS 4.4 and 4.7.23)

TARGETS = [("achates/conformance/Harness", "runOperation"), ("achates/conformance/Harness", "runVectors"),
           ("achates/diff/Diff", "run"), ("achates/cli/EvidenceJudge", "run")]
ACC_FINAL, ACC_INTERFACE, ACC_ABSTRACT, ACC_NATIVE, ACC_BRIDGE, ACC_SYNTHETIC = 0x0010, 0x0200, 0x0400, 0x0100, 0x0040, 0x1000
MAJOR, MINOR = 65, 0
CLI_JAR = re.compile(r"^cli-[^/]*\.jar$")
MEMO, NEST_HASH, NEST_HASH_DESC = "achates/cli/ExtractionMemo", "nestHash", "(Ljava/lang/Class;)Ljava/lang/String;"
IDENTITY = ("identity", "(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;")


class Stop(Exception):
    pass


def mutf8(b):
    """The string of a well-formed modified UTF-8 byte sequence (JVMS 4.4.7); Stop on anything else (a zero byte, a byte 0xf0 to 0xff, a
    lone or wrong continuation byte, a two- or three-byte form of a character the shorter form encodes, but C0 80 for U+0000)."""
    out, i, n = [], 0, len(b)
    while i < n:
        x = b[i]
        if x == 0 or x >= 0xF0 or 0x80 <= x <= 0xBF:
            raise Stop("byte 0x%02x at offset %d" % (x, i))
        if x < 0x80:
            out.append(chr(x)); i += 1
        elif x <= 0xDF:
            if i + 1 >= n or not 0x80 <= b[i + 1] <= 0xBF:
                raise Stop("a two-byte form cut short at offset %d" % i)
            c = ((x & 0x1F) << 6) | (b[i + 1] & 0x3F)
            if c < 0x80 and not (x == 0xC0 and b[i + 1] == 0x80):
                raise Stop("an overlong two-byte form at offset %d" % i)
            out.append(chr(c)); i += 2
        else:
            if i + 2 >= n or not 0x80 <= b[i + 1] <= 0xBF or not 0x80 <= b[i + 2] <= 0xBF:
                raise Stop("a three-byte form cut short at offset %d" % i)
            c = ((x & 0x0F) << 12) | ((b[i + 1] & 0x3F) << 6) | (b[i + 2] & 0x3F)
            if c < 0x800:
                raise Stop("an overlong three-byte form at offset %d" % i)
            out.append(chr(c)); i += 3
    return "".join(out)


def parse(data):
    """A class file: version, access, this_class, super_class, interfaces, the constant pool, the methods (name, descriptor, flags, code), the
    bootstrap methods, NestHost and NestMembers. Stop on a form the assumptions exclude."""
    if len(data) < 10 or data[:4] != b"\xca\xfe\xba\xbe":
        raise Stop("not a class file")
    minor, major = struct.unpack_from(">HH", data, 4)
    if (major, minor) != (MAJOR, MINOR):
        raise Stop("class file version %d.%d (the install's classes are %d.%d)" % (major, minor, MAJOR, MINOR))
    i = 10
    count = struct.unpack_from(">H", data, 8)[0]
    cp = [None] * count
    k = 1
    while k < count:
        tag = data[i]
        if tag == 1:
            n = struct.unpack_from(">H", data, i + 1)[0]
            try:
                cp[k] = (1, mutf8(data[i + 3:i + 3 + n]))
            except Stop as e:
                raise Stop("constant %d is not well-formed modified UTF-8 (%s)" % (k, e))
            i += 3 + n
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
            raise Stop("constant pool tag %d" % tag)
        k += 1
    access, this_i, super_i = struct.unpack_from(">HHH", data, i)
    this = cp[cp[this_i][1]][1]
    sup = cp[cp[super_i][1]][1] if super_i else None
    i += 6
    n = struct.unpack_from(">H", data, i)[0]; i += 2
    interfaces = [cp[cp[struct.unpack_from(">H", data, i + 2 * j)[0]][1]][1] for j in range(n)]
    i += 2 * n

    def attrs(i):
        out = []
        n = struct.unpack_from(">H", data, i)[0]; i += 2
        for _ in range(n):
            name, length = struct.unpack_from(">HI", data, i)
            out.append((cp[name][1], data[i + 6:i + 6 + length])); i += 6 + length
        return out, i

    names = [this, sup] + interfaces
    n = struct.unpack_from(">H", data, i)[0]; i += 2
    for _ in range(n):
        _, name, desc = struct.unpack_from(">HHH", data, i)
        names += [cp[name][1], cp[desc][1]]
        _, i = attrs(i + 6)
    methods = []
    n = struct.unpack_from(">H", data, i)[0]; i += 2
    for _ in range(n):
        flags, name, desc = struct.unpack_from(">HHH", data, i)
        a, i = attrs(i + 6)
        code = next((b for an, b in a if an == "Code"), None)
        methods.append((cp[name][1], cp[desc][1], flags, code[8:8 + struct.unpack_from(">I", code, 4)[0]] if code else b""))
        names += [cp[name][1], cp[desc][1]]
        if flags & ACC_NATIVE:
            raise Stop("%s.%s%s is native" % (this, cp[name][1], cp[desc][1]))
    for c in cp:
        if c and c[0] == 7:
            names.append(cp[c[1]][1])
        elif c and c[0] == 12:
            names += [cp[c[1]][1], cp[c[2]][1]]
    for s in names:
        if s is not None and not all(0x21 <= ord(ch) <= 0x7E for ch in s):
            raise Stop("the name %s is not printable ASCII" % ascii(s))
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
    return {"this": this, "super": sup, "interfaces": interfaces, "access": access, "cp": cp, "bsms": bsms, "methods": methods,
            "nest_members": nest_members, "nest_host": nest_host}


def manifest(text):
    """Every (name, value) of every section of a manifest (CRLF or LF; continuation lines begin with a space)."""
    out, lines = [], text.replace("\r\n", "\n").replace("\r", "\n").split("\n")
    joined = []
    for ln in lines:
        if ln.startswith(" ") and joined:
            joined[-1] += ln[1:]
        else:
            joined.append(ln)
    for ln in joined:
        if ln.strip() == "":
            continue
        if ":" not in ln:
            out.append((ln, None))
        else:
            n, v = ln.split(":", 1)
            out.append((n.strip(), v.strip()))
    return out


def load(jars, stops):
    """Every class of every loaded jar: (jar name, parsed); the assumptions on jars and entries enforced."""
    out, where, cli_seen = [], {}, 0
    for j in jars:
        jar = os.path.basename(j)
        with zipfile.ZipFile(j) as z:
            infos = z.infolist()
            names = [e.filename for e in infos]
            if not any(n.startswith("achates/") for n in names):
                continue
            cli = CLI_JAR.match(jar) is not None
            cli_seen += 1 if cli else 0
            seen = {}
            for n in names:
                seen[n] = seen.get(n, 0) + 1
            for n, c in sorted(seen.items()):
                if c > 1:
                    stops.append("the entry %s is in %s %d times" % (n, jar, c))
            if "META-INF/MANIFEST.MF" in seen:
                for name, value in manifest(z.read("META-INF/MANIFEST.MF").decode("utf-8", "replace")):
                    if name != "Manifest-Version":
                        stops.append("%s's manifest has the attribute %s (the install's manifests have Manifest-Version alone)" % (jar, name))
            for n in sorted(seen):
                if n.startswith("META-INF/") and n != "META-INF/MANIFEST.MF" and not n.endswith("/"):
                    stops.append("%s holds %s (the install's jars hold nothing beneath META-INF/ but MANIFEST.MF)" % (jar, n))
            for n in sorted(seen):
                if not n.endswith(".class") or n.startswith("META-INF/"):
                    continue
                if cli and not n.startswith("achates/cli/"):
                    stops.append("%s holds %s outside achates/cli/" % (jar, n))
                try:
                    p = parse(z.read(n))
                except (Stop, struct.error, IndexError, TypeError, ValueError) as e:
                    stops.append("%s!%s: %s" % (jar, n, e))
                    continue
                if p["this"] + ".class" != n:
                    stops.append("%s!%s holds the class %s (an entry's name is its this_class)" % (jar, n, p["this"]))
                out.append((jar, p))
                where.setdefault(p["this"], []).append(jar)
    if cli_seen != 1:
        stops.append("%d jars named cli-<v>.jar among the loaded jars" % cli_seen)
    for this, js in sorted(where.items()):
        if len(js) > 1:
            stops.append("the binary name %s is held by %s" % (this, " and ".join(js)))
    return out


def insns(code):
    """(opcode, constant pool index or None) of every instruction of a method's code, in order."""
    out, pc = [], 0
    while pc < len(code):
        op = code[pc]
        if op == 170:
            p = pc + 1 + (-(pc + 1) % 4); lo, hi = struct.unpack_from(">ii", code, p + 4); out.append((op, None)); pc = p + 12 + 4 * (hi - lo + 1); continue
        if op == 171:
            p = pc + 1 + (-(pc + 1) % 4); n = struct.unpack_from(">i", code, p + 4)[0]; out.append((op, None)); pc = p + 8 + 8 * n; continue
        if op == 196:
            out.append((op, None)); pc += 6 if code[pc + 1] == 132 else 4; continue
        k = None
        if op in refs14.CPREF:
            k = code[pc + 1] if refs14.CPREF[op] == 1 else struct.unpack_from(">H", code, pc + 1)[0]
        out.append((op, k))
        pc += 1 + refs14.LEN[op]
    return out


def nests_from_code(jar_path, stops):
    """The hashed side's set, read from main's compiled code: the class constants OWN_CLASSES is built from, and the class constant before each
    nestHash call; a nestHash call on anything else is allowed only in ExtractionMemo.identity (the loop over OWN_CLASSES)."""
    out = set()
    classes = {}
    with zipfile.ZipFile(jar_path) as z:
        for n in z.namelist():
            if n.endswith(".class") and n.startswith("achates/cli/"):
                try:
                    p = parse(z.read(n))
                except (Stop, struct.error, IndexError, TypeError, ValueError) as e:
                    stops.append("the nests' jar %s!%s: %s" % (os.path.basename(jar_path), n, e)); continue
                classes[p["this"]] = p
    memo = classes.get(MEMO)
    if memo is None:
        stops.append("the nests' jar holds no " + MEMO); return out

    def is_class_ldc(cp, op, k):
        return op in (18, 19) and k is not None and cp[k] is not None and cp[k][0] == 7

    def cls(cp, k):
        return cp[cp[k][1]][1]

    # OWN_CLASSES: ldc X; ...; invokeinterface List.of(n objects); putstatic OWN_CLASSES, in <clinit>
    cp = memo["cp"]
    clinit = next((code for name, desc, flags, code in memo["methods"] if name == "<clinit>"), b"")
    seq = insns(clinit)
    found = False
    for i, (op, k) in enumerate(seq):
        if op == 179 and k is not None and cp[k][0] == 9 and cp[cp[cp[k][2]][1]][1] == "OWN_CLASSES":
            found = True
            if i < 1 or seq[i - 1][0] not in (184, 185) or refs14.member(cp, seq[i - 1][1])[:2] != ("java/util/List", "of"):
                stops.append("OWN_CLASSES is not built by List.of"); break
            desc = refs14.member(cp, seq[i - 1][1])[2]
            arity = desc.count("Ljava/lang/Object;")
            if desc.startswith("([") or arity == 0 or i - 1 - arity < 0:
                stops.append("OWN_CLASSES is built by List.of%s, not from class constants" % desc); break
            for op2, k2 in seq[i - 1 - arity:i - 1]:
                if not is_class_ldc(cp, op2, k2):
                    stops.append("an element of OWN_CLASSES is not a class constant"); break
                out.add(cls(cp, k2))
            break
    if not found:
        stops.append("no putstatic OWN_CLASSES in ExtractionMemo.<clinit>")
    # every reference to nestHash in every class of the jar
    for this, p in sorted(classes.items()):
        cp, bsms = p["cp"], p["bsms"]
        for name, desc, flags, code in p["methods"]:
            seq = insns(code)
            for i, (op, k) in enumerate(seq):
                if k is None or cp[k] is None:
                    continue
                paths = []
                refs14.follow(cp, bsms, k, "invoke" if op in refs14.INVOKE else "op%d" % op, paths, set())
                for mk, path in paths:
                    if refs14.member(cp, mk) != (MEMO, NEST_HASH, NEST_HASH_DESC):
                        continue
                    if op != 184 or path != "invoke":
                        stops.append("%s.%s%s references nestHash by %s, not by an invokestatic of a class constant" % (this, name, desc, path)); continue
                    if i >= 1 and is_class_ldc(cp, *seq[i - 1]):
                        out.add(cls(cp, seq[i - 1][1]))
                    elif this == MEMO and (name, desc) == IDENTITY and any(o == 178 and cp[kk][0] == 9 and cp[cp[cp[kk][2]][1]][1] == "OWN_CLASSES" for o, kk in seq if kk is not None) \
                            and not any(is_class_ldc(cp, o, kk) for o, kk in seq):
                        pass   # the loop over OWN_CLASSES, whose constants are read above
                    else:
                        stops.append("%s.%s%s calls nestHash on something that is not a class constant" % (this, name, desc))
        for k, c in enumerate(cp):   # an unreached constant naming nestHash (a handle no instruction uses, a stray Methodref)
            if c and c[0] in (10, 11) and refs14.member(cp, k) == (MEMO, NEST_HASH, NEST_HASH_DESC):
                reached = any(kk == k for _, kk in (x for name, desc, flags, code in p["methods"] for x in insns(code)))
                if not reached:
                    stops.append("%s holds an unreached constant naming nestHash" % this)
    return {x[len("achates/cli/"):] if x.startswith("achates/cli/") else x for x in out}


def references(p):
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
    m = re.match(r"^(.+)\.([^.(]+)(\(.*\)[^=]*)=([^.]+(?:/[^.]+)*)\.([^.]+)$", spec)
    if not m:
        raise SystemExit("a bracketing method is named OWNER.NAME(DESC)=TARGETOWNER.TARGETNAME: " + spec)
    return (m.group(1), m.group(2), m.group(3)), (m.group(4), m.group(5))


def opt(argv, name):
    return argv[argv.index(name) + 1] if name in argv else None


def main(argv):
    nests_jar, declared = opt(argv, "--nests-jar"), opt(argv, "--nests-declared")
    if nests_jar is None or declared is None:
        raise SystemExit("--nests-jar A_CLI_JAR and --nests-declared X,Y,... are required (nothing is read from source text)")
    bracketing = dict(bracketing_spec(s) for s in (opt(argv, "--bracketing") or "").split(",") if s)
    skip = {"--nests-jar", "--nests-declared", "--bracketing"}
    jars = [a for i, a in enumerate(argv) if not a.startswith("--") and (i == 0 or argv[i - 1] not in skip)]
    stops = []
    declared_set = {x for x in declared.split(",") if x}
    code_set = nests_from_code(nests_jar, stops)
    if code_set != declared_set:
        stops.append("the nest set in main's compiled code is {%s}; the declared list is {%s}" % (" ".join(sorted(code_set)), " ".join(sorted(declared_set))))
    nest_names = declared_set
    loaded = load(jars, stops)
    hashed_pattern = re.compile(r"^achates/cli/(%s)(\$[^/]*)?$" % "|".join(sorted(map(re.escape, nest_names))) if nest_names else r"(?!)")
    cli_classes = {p["this"] for jar, p in loaded if CLI_JAR.match(jar)}
    for x in sorted(nest_names):
        if "achates/cli/" + x not in cli_classes:
            stops.append("the nest set names %s, and the CLI's jar holds no achates/cli/%s.class" % (x, x))

    def hashed(jar, this):
        return not CLI_JAR.match(jar) or hashed_pattern.match(this) is not None

    targets = set()
    for owner, name in TARGETS:
        owners = [(jar, p) for jar, p in loaded if p["this"] == owner]
        if len(owners) != 1:
            stops.append("the target %s.%s's owner is held by %d loaded jars" % (owner, name, len(owners))); continue
        jar, p = owners[0]
        if not p["access"] & ACC_FINAL or p["access"] & (ACC_INTERFACE | ACC_ABSTRACT):
            stops.append("the target %s.%s's owner is not a final class (access 0x%04x)" % (owner, name, p["access"]))
        if p["super"] != "java/lang/Object" or p["interfaces"]:
            stops.append("the target %s.%s's owner extends %s and implements [%s] (java/lang/Object and nothing expected)" % (owner, name, p["super"], ", ".join(p["interfaces"])))
        found = sorted(desc for n, desc, flags, code in p["methods"] if n == name)
        if len(found) != 1:
            stops.append("the target %s.%s has %d methods of that name in its owner (%s)" % (owner, name, len(found), ", ".join(found) or "none"))
        else:
            targets.add((owner, name, found[0]))
    for (owner, name, desc), bound in sorted(bracketing.items()):
        found = [flags for jar, p in loaded if CLI_JAR.match(jar) and p["this"] == owner for n, d, flags, code in p["methods"] if n == name and d == desc]
        if len(found) != 1:
            stops.append("the bracketing method %s.%s%s is in the CLI's jar %d times" % (owner, name, desc, len(found)))
        elif found[0] & (ACC_BRIDGE | ACC_SYNTHETIC):
            stops.append("the bracketing method %s.%s%s is %s" % (owner, name, desc, "a bridge method" if found[0] & ACC_BRIDGE else "synthetic"))
        if bound not in [t[:2] for t in targets]:
            stops.append("the bracketing method %s.%s%s is bound to %s.%s, which is not a target" % (owner, name, desc, bound[0], bound[1]))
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

    print("hashed nests of the CLI's jar (from main's compiled code, equal to the declared list): " + " ".join(sorted("achates/cli/" + x for x in nest_names)))
    print("the targets, their descriptors read from their owners' class files (each owner final, superclass java/lang/Object, no superinterface): " + " ".join(sorted(show(t) for t in targets)))
    print("R, the result code (the targets, and the hashed methods that reference R, to a fixpoint): " + " ".join(sorted(show(t) for t in R - targets)))
    counts = {}

    def count(verdict, side):
        k = verdict.split(" (")[0] + " " + side
        counts[k] = counts.get(k, 0) + 1

    own_invokes = {}
    for side, jar, c, n, d, flags, how, t in table:
        if t not in R and t[:2] not in r_names:
            continue
        if side == "hashed":
            verdict = "allowed (hashed: main's code, held by K (a))"
        elif t not in R:
            verdict = "refused (an owner and name of R with a descriptor that is not R's)"
        elif how == "invoke" and t in targets and (c, n, d) in bracketing and t[:2] != bracketing[(c, n, d)]:
            verdict = "refused (an invoke of a target that is not the bracketing method's own)"
        elif how == "invoke" and t in targets and (c, n, d) in bracketing:
            own_invokes[(c, n, d)] = own_invokes.get((c, n, d), 0) + 1
            verdict = "allowed (a bracketing method's invoke of a target)" if own_invokes[(c, n, d)] == 1 else "refused (a bracketing method's second invoke of its target)"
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

#!/usr/bin/env python3
"""The class-file and jar reader of the self-test's listing (architect, M5-mutdeep-f2 round 18): round 17's refs17.py lines 49 to 256 as one
module, so that the listing (refs18.py) and the one nest reader (nests18.py) read the format through the same code. Two changes of round
18: N75, a method's or a class's Synthetic attribute (JVMS 4.7.8) is folded into ACC_SYNTHETIC, as the JVM and ASM read it, so the listing's
"neither bridge nor synthetic" holds for both forms; N76, a loaded jar with no manifest at all is a stop (a shape the install does not have).
"""
import os, re, struct, sys, zipfile

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "m5-mutdeep-f2-r14"))
import refs14   # noqa: E402  (code_refs, follow, member, INVOKE, LEN, CPREF: the reader of the format, JVMS 4.4 and 4.7.23)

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
        if any(an == "Synthetic" for an, b in a):
            flags |= ACC_SYNTHETIC   # N75: the attribute form of synthetic (JVMS 4.7.8), read as the JVM and ASM read it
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
        if an == "Synthetic":
            access |= ACC_SYNTHETIC   # N75, for the class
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
            else:
                stops.append("%s has no manifest (the install's jars each have one, Manifest-Version alone)" % jar)   # N76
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



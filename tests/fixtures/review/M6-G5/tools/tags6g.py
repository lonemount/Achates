"""Reviewer tool for M6-G5 (not product code; no fixture marker). Reads assembled class files with a reader written from JVMS SE 21
chapter 4 (the constant pool, 4.4; the method table, 4.6; the Code attribute, 4.7.3) and the instruction lengths of 6.5, independent
of ASM, and holds each class file to the listing it came from (docs/fixture-format.md 7):

  - each `.class` line's major version is the class file's;
  - each method of the listing has, in order, the invoke instructions its lines name (mnemonic, owner, name, descriptor), and no other;
  - an invoke line with the operand `itf` names a CONSTANT_InterfaceMethodref (tag 11, JVMS 4.4.2); one without it names a
    CONSTANT_Methodref (tag 10), unless the owner is an interface of the listing or the instruction is invokeinterface (tag 11).

Usage: python3 tags6g.py [--plant <kind>] <listing.asm> <class dir>...   (each class dir holds <internal name>.class)
Prints `ok <listing>: <n> classes, <m> invoke instructions (<k> itf)` or one `FAIL ...` line per difference; exit 1 on any.
A plant changes what is read before the comparison, to show that the comparison sees it: `tag` turns the first tag 11 into 10,
`version` raises the first class's major by one, `drop` removes the last invoke of the first method that has one.
"""
import os
import struct
import sys

INVOKES = {0xb6: "invokevirtual", 0xb7: "invokespecial", 0xb8: "invokestatic", 0xb9: "invokeinterface"}
# Operand bytes of the fixed-length opcodes that take operands (JVMS 6.5); every other opcode below 0xca but the switches and wide has none.
OPERANDS = {}
for op in (0x10, 0x12, 0x15, 0x16, 0x17, 0x18, 0x19, 0x36, 0x37, 0x38, 0x39, 0x3a, 0xa9, 0xbc):
    OPERANDS[op] = 1
for op in list(range(0x99, 0xa9)) + [0x11, 0x13, 0x14, 0x84, 0xb2, 0xb3, 0xb4, 0xb5, 0xb6, 0xb7, 0xb8, 0xbb, 0xbd, 0xc0, 0xc1, 0xc6, 0xc7]:
    OPERANDS[op] = 2
for op in (0xb9, 0xba, 0xc8, 0xc9):
    OPERANDS[op] = 4
OPERANDS[0xc5] = 3


def u1(b, p):
    return b[p]


def u2(b, p):
    return struct.unpack_from(">H", b, p)[0]


def u4(b, p):
    return struct.unpack_from(">I", b, p)[0]


def read_class(data):
    """(major, {(name, desc): [(mnemonic, tag, owner, name, desc)]}) of one class file."""
    if u4(data, 0) != 0xCAFEBABE:
        raise ValueError("no magic")
    major = u2(data, 6)
    n = u2(data, 8)
    cp = [None] * n
    p = 10
    i = 1
    while i < n:
        tag = data[p]
        if tag == 1:
            ln = u2(data, p + 1)
            cp[i] = (1, data[p + 3:p + 3 + ln].decode("utf-8", "surrogatepass"))
            p += 3 + ln
        elif tag in (3, 4):
            cp[i] = (tag,)
            p += 5
        elif tag in (5, 6):
            cp[i] = (tag,)
            p += 9
            i += 1
        elif tag in (7, 8, 16, 19, 20):
            cp[i] = (tag, u2(data, p + 1))
            p += 3
        elif tag in (9, 10, 11, 12, 17, 18):
            cp[i] = (tag, u2(data, p + 1), u2(data, p + 3))
            p += 5
        elif tag == 15:
            cp[i] = (tag,)
            p += 4
        else:
            raise ValueError("constant pool tag %d at entry %d" % (tag, i))
        i += 1

    def utf8(k):
        assert cp[k][0] == 1
        return cp[k][1]

    def ref(k):
        tag, ci, nt = cp[k]
        return tag, utf8(cp[ci][1]), utf8(cp[nt][1]), utf8(cp[nt][2])

    p += 6                                           # access_flags, this_class, super_class
    p += 2 + 2 * u2(data, p)                         # interfaces
    nf = u2(data, p)
    p += 2
    for _ in range(nf):
        p += 6
        na = u2(data, p)
        p += 2
        for _ in range(na):
            p += 6 + u4(data, p + 2)
    nm = u2(data, p)
    p += 2
    methods = {}
    for _ in range(nm):
        name, desc = utf8(u2(data, p + 2)), utf8(u2(data, p + 4))
        p += 6
        na = u2(data, p)
        p += 2
        calls = []
        for _ in range(na):
            an, ln = utf8(u2(data, p)), u4(data, p + 2)
            if an == "Code":
                code_len = u4(data, p + 10)
                code = data[p + 14:p + 14 + code_len]
                calls = invokes(code, ref)
            p += 6 + ln
        methods[(name, desc)] = calls
    return major, methods


def invokes(code, ref):
    out = []
    pc = 0
    while pc < len(code):
        op = code[pc]
        if op in INVOKES:
            tag, owner, name, desc = ref(u2(code, pc + 1))
            out.append((INVOKES[op], tag, owner, name, desc))
        if op == 0xaa:                               # tableswitch
            q = pc + 1 + (3 - pc % 4)
            low, high = struct.unpack_from(">ii", code, q + 4)
            pc = q + 12 + 4 * (high - low + 1)
        elif op == 0xab:                             # lookupswitch
            q = pc + 1 + (3 - pc % 4)
            pairs = struct.unpack_from(">i", code, q + 4)[0]
            pc = q + 8 + 8 * pairs
        elif op == 0xc4:                             # wide
            pc += 6 if code[pc + 1] == 0x84 else 4
        else:
            pc += 1 + OPERANDS.get(op, 0)
    return out


def tokens(line):
    out = []
    for t in line.split():
        if t.startswith(";"):
            break
        out.append(t)
    return out


def read_listing(path):
    """[(internal name, major, is_interface, {(name, desc): [(mnemonic, owner, name, desc, itf)]})] in listing order."""
    classes = []
    method = None
    for line in open(path, encoding="utf-8"):
        t = tokens(line)
        if not t or line.startswith("//"):
            continue
        if t[0] == ".class":
            classes.append((t[-2], int(t[-1]), "interface" in t[1:-2], {}))
        elif t[0] == ".method":
            method = (t[-2], t[-1])
            classes[-1][3][method] = []
        elif t[0] == ".end":
            method = None
        elif t[0] in INVOKES.values():
            classes[-1][3][method].append((t[0], t[1], t[2], t[3], len(t) == 5 and t[4] == "itf"))
    return classes


def find(dirs, internal):
    for d in dirs:
        f = os.path.join(d, internal + ".class")
        if os.path.isfile(f):
            return f
    return None


def main(argv):
    plant = None
    if argv[:1] == ["--plant"]:
        plant, argv = argv[1], argv[2:]
    listing, dirs = argv[0], argv[1:]
    classes = read_listing(listing)
    interfaces = {c[0] for c in classes if c[2]}
    fails = []
    n_calls = n_itf = 0
    planted = False
    for name, major, _, methods in classes:
        f = find(dirs, name)
        if f is None:
            fails.append("%s: no class file" % name)
            continue
        got_major, got = read_class(open(f, "rb").read())
        if plant == "version" and not planted:
            got_major, planted = got_major + 1, True
        if got_major != major:
            fails.append("%s: major %d, the listing says %d" % (name, got_major, major))
        for key, want in methods.items():
            calls = list(got.get(key, []))
            if plant == "tag" and not planted:
                for k, c in enumerate(calls):
                    if c[1] == 11:
                        calls[k] = (c[0], 10) + c[2:]
                        planted = True
                        break
            if plant == "drop" and not planted and calls:
                calls, planted = calls[:-1], True
            if key not in got:
                fails.append("%s#%s%s: not in the class file" % (name, key[0], key[1]))
                continue
            if [(c[0], c[2], c[3], c[4]) for c in calls] != [w[:4] for w in want]:
                fails.append("%s#%s%s: invokes %s, the listing %s" % (name, key[0], key[1], [c[0] + " " + c[2] + "." + c[3] + c[4] for c in calls],
                                                                    [w[0] + " " + w[1] + "." + w[2] + w[3] for w in want]))
                continue
            for c, w in zip(calls, want):
                expect = 11 if (w[4] or w[0] == "invokeinterface" or w[1] in interfaces) else 10
                n_calls += 1
                n_itf += 1 if w[4] else 0
                if c[1] != expect:
                    fails.append("%s#%s%s: %s %s.%s%s%s names tag %d, not %d" % (name, key[0], key[1], w[0], w[1], w[2], w[3],
                                                                             " itf" if w[4] else "", c[1], expect))
    if plant and not planted:
        fails.append("the plant %s found nothing to change" % plant)
    for f in fails:
        print("FAIL %s: %s" % (os.path.basename(listing), f))
    if not fails:
        print("ok   %s: %d classes, %d invoke instructions (%d itf)" % (os.path.basename(listing), len(classes), n_calls, n_itf))
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))

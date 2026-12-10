#!/usr/bin/env python3
"""P39's listing (architect, M5-mutdeep-f2 round 14): every reference that a class file makes to a set of methods, by the class-file
format's own structure (JVMS 21 section 4.4 and 4.7.23), not by the forms a compiler happens to emit (F30).

  python3 refs14.py JAR...      one line per reference: <jar> <class> <method that holds it or "-"> <how> <target>

By the format, a method is named in a class file only by a CONSTANT_Methodref or CONSTANT_InterfaceMethodref entry, and such an entry is
reached only from (a) an invoke instruction (invokevirtual, invokespecial, invokestatic, invokeinterface) or (b) a CONSTANT_MethodHandle of
kind 5 to 9. A CONSTANT_MethodHandle is reached only from ldc or ldc_w, or from the BootstrapMethods attribute (a bootstrap method or one
of its arguments), whose entries are reached only from a CONSTANT_InvokeDynamic (invokedynamic) or a CONSTANT_Dynamic (ldc, ldc_w,
ldc2_w, or a bootstrap argument). The listing follows every one of these from each method's code, and lists:
  - each target reached, with the method whose code reaches it and the path (invoke; ldc handle; indy bootstrap; condy ...);
  - each Methodref naming a target that no method reaches ("unreached constant": the check is red on it, wherever it came from);
  - each CONSTANT_String equal to a target's simple name ("string", a name reflection could use; not a reference of the format).
Targets: OpResult.asCached, OpResult.withCached, OpResult.<init>, MethodResult.asCached, MethodResult.withCached, MethodResult.<init>,
EvidenceJudge.run. Also with --reflective: each call of a reflective entry point (REFLECTIVE below), by class and method.
"""
import struct, sys, zipfile

TARGETS = {("achates/conformance/OpResult", n) for n in ("asCached", "withCached", "<init>")} \
    | {("achates/diff/MethodResult", n) for n in ("asCached", "withCached", "<init>")} | {("achates/cli/EvidenceJudge", "run")}
NAMES = {"asCached", "withCached"}   # "run" and "<init>" are not names a string search can tell apart: see the decision
REFLECTIVE = {("java/lang/Class", n) for n in ("getMethod", "getDeclaredMethod", "getMethods", "getDeclaredMethods", "getConstructor",
              "getDeclaredConstructor", "getConstructors", "getDeclaredConstructors", "getRecordComponents")} \
    | {("java/lang/invoke/MethodHandles$Lookup", n) for n in ("findVirtual", "findStatic", "findSpecial", "findConstructor",
       "unreflect", "unreflectConstructor", "unreflectSpecial", "findVirtual")} \
    | {("java/lang/reflect/Method", "invoke"), ("java/lang/reflect/Constructor", "newInstance"), ("java/lang/reflect/Proxy", "newProxyInstance"),
       ("sun/misc/Unsafe", "allocateInstance"), ("java/io/ObjectInputStream", "readObject"), ("java/lang/reflect/RecordComponent", "getAccessor")}

# operand bytes after the opcode, for every opcode but tableswitch (170), lookupswitch (171) and wide (196); JVMS chapter 6
LEN = [0] * 256
for op in (16, 18, 21, 22, 23, 24, 25, 54, 55, 56, 57, 58, 169, 188): LEN[op] = 1
for op in list(range(153, 169)) + [17, 19, 20, 132, 178, 179, 180, 181, 182, 183, 184, 187, 189, 192, 193, 198, 199]: LEN[op] = 2
LEN[197] = 3; LEN[185] = 4; LEN[186] = 4; LEN[200] = 4; LEN[201] = 4
CPREF = {18: 1, 19: 2, 20: 2, 178: 2, 179: 2, 180: 2, 181: 2, 182: 2, 183: 2, 184: 2, 185: 2, 186: 2, 187: 2, 189: 2, 192: 2, 193: 2, 197: 2}
INVOKE = {182, 183, 184, 185}


def parse(data):
    """The constant pool, the BootstrapMethods attribute, and each method's (name, descriptor, code)."""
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
        name, desc = struct.unpack_from(">HH", data, i + 2)
        a, i = attrs(i + 6)
        code = next((b for an, b in a if an == "Code"), None)
        methods.append((cp[name][1], cp[desc][1], code[8:8 + struct.unpack_from(">I", code, 4)[0]] if code else b""))
    cattrs, _ = attrs(i)
    bsms = []
    for an, b in cattrs:
        if an == "BootstrapMethods":
            j = 2
            for _ in range(struct.unpack_from(">H", b, 0)[0]):
                ref, m = struct.unpack_from(">HH", b, j)
                bsms.append((ref, list(struct.unpack_from(">%dH" % m, b, j + 4)))); j += 4 + 2 * m
    return this, cp, bsms, methods


def member(cp, k):
    """(owner, name, descriptor) of a Methodref or InterfaceMethodref entry."""
    _, c, nt = cp[k]
    return cp[cp[c][1]][1], cp[cp[nt][1]][1], cp[cp[nt][2]][1]


def follow(cp, bsms, k, path, out, seen):
    """Every Methodref reached from entry k, with the path that reached it."""
    if k in seen or cp[k] is None:
        return
    seen = seen | {k}
    tag = cp[k][0]
    if tag in (10, 11):
        out.append((k, path))
    elif tag == 15 and 5 <= cp[k][1] <= 9:
        follow(cp, bsms, cp[k][2], path + " handle", out, seen)
    elif tag in (17, 18):
        ref, args = bsms[cp[k][1]]
        follow(cp, bsms, ref, path + (" condy" if tag == 17 else " indy") + " bootstrap", out, seen)
        for a in args:
            follow(cp, bsms, a, path + (" condy" if tag == 17 else " indy") + " argument", out, seen)


def code_refs(code):
    """(opcode, constant pool index) of every instruction of a method's code that names a constant."""
    out, pc = [], 0
    while pc < len(code):
        op = code[pc]
        if op == 170:
            p = pc + 1 + (-(pc + 1) % 4); lo, hi = struct.unpack_from(">ii", code, p + 4); pc = p + 12 + 4 * (hi - lo + 1); continue
        if op == 171:
            p = pc + 1 + (-(pc + 1) % 4); n = struct.unpack_from(">i", code, p + 4)[0]; pc = p + 8 + 8 * n; continue
        if op == 196:
            pc += 6 if code[pc + 1] == 132 else 4; continue
        if op in CPREF:
            out.append((op, code[pc + 1] if CPREF[op] == 1 else struct.unpack_from(">H", code, pc + 1)[0]))
        pc += 1 + LEN[op]
    return out


def listing(path, reflective):
    lines = []
    with zipfile.ZipFile(path) as z:
        for e in sorted(z.namelist()):
            if not e.endswith(".class"):
                continue
            this, cp, bsms, methods = parse(z.read(e))
            reached = set()
            for name, desc, code in methods:
                for op, k in code_refs(code):
                    out = []
                    follow(cp, bsms, k, "invoke" if op in INVOKE else "invokedynamic" if op == 186 else "ldc" if op in (18, 19, 20) else "op%d" % op, out, set())
                    for mk, how in out:
                        reached.add(mk)
                        owner, mname, mdesc = member(cp, mk)
                        if (owner, mname) in TARGETS or reflective and (owner, mname) in REFLECTIVE:
                            lines.append("%s\t%s\t%s\t%s\t%s.%s%s" % (path.rsplit("/", 1)[-1], this, name + desc, how, owner, mname, mdesc))
            for k, c in enumerate(cp):
                if c and c[0] in (10, 11) and k not in reached and member(cp, k)[:2] in TARGETS:
                    owner, mname, mdesc = member(cp, k)
                    lines.append("%s\t%s\t-\tunreached constant\t%s.%s%s" % (path.rsplit("/", 1)[-1], this, owner, mname, mdesc))
                if c and c[0] == 8 and cp[c[1]][1] in NAMES:
                    lines.append("%s\t%s\t-\tstring\t%s" % (path.rsplit("/", 1)[-1], this, cp[c[1]][1]))
    return lines


if __name__ == "__main__":
    args = sys.argv[1:]
    reflective = "--reflective" in args
    for j in [a for a in args if a != "--reflective"]:
        for line in listing(j, reflective):
            print(line)

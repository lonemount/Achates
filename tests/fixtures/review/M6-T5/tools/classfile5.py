"""Reviewer's class-file reader for M6-T5 (JVMS SE 21 chapter 4), written from the specification and not from the task's
check.py or ASM: the constant pool (4.4), the method table (4.6), the Code attribute's instructions (4.7.3, 6.5), the Exceptions
attribute (4.7.5) and the Runtime(In)VisibleAnnotations attributes (4.7.16, 4.7.17), enough to say for each declared method what
it allocates, what it calls, whether it can return, whether it tests for null and which exceptions it declares."""
import hashlib
import struct
from zipfile import ZipFile

INTRINSICS = "kotlin/jvm/internal/Intrinsics"
ACC_PUBLIC, ACC_PRIVATE, ACC_PROTECTED, ACC_STATIC = 0x0001, 0x0002, 0x0004, 0x0008

# Operand bytes of each opcode but the variable ones (tableswitch 0xaa, lookupswitch 0xab, wide 0xc4): JVMS 6.5.
_OPERANDS = {}
for _op in (0x10, 0x12, 0x15, 0x16, 0x17, 0x18, 0x19, 0x36, 0x37, 0x38, 0x39, 0x3a, 0xa9, 0xbc):
    _OPERANDS[_op] = 1
for _op in list(range(0x99, 0xa9)) + [0x11, 0x13, 0x14, 0x84, 0xb2, 0xb3, 0xb4, 0xb5, 0xb6, 0xb7, 0xb8, 0xbb, 0xbd, 0xc0, 0xc1, 0xc6, 0xc7]:
    _OPERANDS[_op] = 2
for _op in (0xb9, 0xba, 0xc8, 0xc9):
    _OPERANDS[_op] = 4
_OPERANDS[0xc5] = 3

RETURNS = set(range(0xac, 0xb2))      # ireturn lreturn freturn dreturn areturn return
ATHROW = 0xbf
IFNULL, IFNONNULL = 0xc6, 0xc7
NEW = 0xbb
INVOKES = {0xb6: "invokevirtual", 0xb7: "invokespecial", 0xb8: "invokestatic", 0xb9: "invokeinterface"}


class Reader:
    def __init__(self, data):
        self.data = data
        self.pos = 0

    def u1(self):
        v = self.data[self.pos]
        self.pos += 1
        return v

    def u2(self):
        v = struct.unpack_from(">H", self.data, self.pos)[0]
        self.pos += 2
        return v

    def u4(self):
        v = struct.unpack_from(">I", self.data, self.pos)[0]
        self.pos += 4
        return v

    def take(self, n):
        v = self.data[self.pos:self.pos + n]
        if len(v) != n:
            raise ValueError("truncated class file")
        self.pos += n
        return v


class ClassFile:
    def __init__(self, data):
        self.sha256 = hashlib.sha256(data).hexdigest()
        r = Reader(data)
        if r.take(4) != b"\xca\xfe\xba\xbe":
            raise ValueError("not a class file")
        self.minor, self.major = r.u2(), r.u2()
        n = r.u2()
        self.pool = [None] * n
        i = 1
        while i < n:
            tag = r.u1()
            if tag == 1:
                # modified UTF-8 (4.4.7): NUL is the two bytes c0 80 (0xc0 is never a continuation byte); supplementary
                # characters are two three-byte surrogates, which surrogatepass keeps
                self.pool[i] = ("utf8", r.take(r.u2()).replace(b"\xc0\x80", b"\x00").decode("utf-8", "surrogatepass"))
            elif tag in (3, 4):
                self.pool[i] = (tag, r.take(4))
            elif tag in (5, 6):
                self.pool[i] = (tag, r.take(8))
                i += 1
            elif tag in (7, 8, 16, 19, 20):
                self.pool[i] = (tag, r.u2())
            elif tag in (9, 10, 11, 12, 17, 18):
                self.pool[i] = (tag, r.u2(), r.u2())
            elif tag == 15:
                self.pool[i] = (tag, r.u1(), r.u2())
            else:
                raise ValueError(f"constant pool tag {tag}")
            i += 1
        self.access = r.u2()
        self.name = self.class_name(r.u2())
        sup = r.u2()
        self.super_name = self.class_name(sup) if sup else None
        self.interfaces = [self.class_name(r.u2()) for _ in range(r.u2())]
        self.fields = []
        for _ in range(r.u2()):
            acc, name, desc = r.u2(), self.utf8(r.u2()), self.utf8(r.u2())
            self.fields.append((acc, name, desc, self.attributes(r)))
        self.methods = []
        for _ in range(r.u2()):
            acc, name, desc = r.u2(), self.utf8(r.u2()), self.utf8(r.u2())
            self.methods.append(Method(self, acc, name, desc, self.attributes(r)))
        self.attrs = self.attributes(r)
        if r.pos != len(data):
            raise ValueError("bytes after the class file")

    def utf8(self, i):
        e = self.pool[i]
        assert e and e[0] == "utf8", f"pool {i} is not utf8"
        return e[1]

    def class_name(self, i):
        e = self.pool[i]
        assert e and e[0] == 7, f"pool {i} is not a Class"
        return self.utf8(e[1])

    def member(self, i):
        """(owner, name, descriptor) of a Fieldref, Methodref or InterfaceMethodref."""
        e = self.pool[i]
        assert e and e[0] in (9, 10, 11), f"pool {i} is not a member reference"
        nat = self.pool[e[2]]
        assert nat and nat[0] == 12
        return self.class_name(e[1]), self.utf8(nat[1]), self.utf8(nat[2])

    def attributes(self, r):
        out = {}
        for _ in range(r.u2()):
            name = self.utf8(r.u2())
            out.setdefault(name, []).append(r.take(r.u4()))
        return out

    def annotations(self, attrs):
        """{annotation type descriptor: {element: value}} of the visible and invisible annotations; only string, int and enum
        element values are decoded (the rest are skipped), which is all `kotlin.SinceKotlin` and `kotlin.Metadata` need."""
        out = {}
        for key in ("RuntimeVisibleAnnotations", "RuntimeInvisibleAnnotations"):
            for raw in attrs.get(key, []):
                r = Reader(raw)
                for _ in range(r.u2()):
                    t, values = self.annotation(r)
                    out[t] = values
        return out

    def annotation(self, r):
        t = self.utf8(r.u2())
        values = {}
        for _ in range(r.u2()):
            name = self.utf8(r.u2())
            values[name] = self.element_value(r)
        return t, values

    def element_value(self, r):
        tag = chr(r.u1())
        if tag in "BCDFIJSZs":
            e = self.pool[r.u2()]
            return e[1] if e[0] == "utf8" else e
        if tag == "e":
            return (self.utf8(r.u2()), self.utf8(r.u2()))
        if tag == "c":
            return self.utf8(r.u2())
        if tag == "@":
            return self.annotation(r)
        if tag == "[":
            return [self.element_value(r) for _ in range(r.u2())]
        raise ValueError(f"element_value tag {tag}")


class Method:
    def __init__(self, cf, access, name, desc, attrs):
        self.cf, self.access, self.name, self.desc, self.attrs = cf, access, name, desc, attrs
        self.key = name + desc
        self.opcodes = []       # (offset, opcode)
        self.news = set()       # internal names of `new`
        self.invokes = set()    # "owner.name" + desc
        self.exceptions = set()
        self.code = None
        if "Code" in attrs:
            self.read_code(attrs["Code"][0])
        for raw in attrs.get("Exceptions", []):
            r = Reader(raw)
            for _ in range(r.u2()):
                self.exceptions.add(cf.class_name(r.u2()))
        self.annotations = cf.annotations(attrs)

    @property
    def access_words(self):
        if self.access & ACC_PUBLIC:
            w = "public"
        elif self.access & ACC_PRIVATE:
            w = "private"
        elif self.access & ACC_PROTECTED:
            w = "protected"
        else:
            w = "package"
        return w + (" static" if self.access & ACC_STATIC else " instance")

    def read_code(self, raw):
        r = Reader(raw)
        r.u2(); r.u2()
        n = r.u4()
        code = r.take(n)
        self.code = code
        pc = 0
        while pc < n:
            op = code[pc]
            self.opcodes.append((pc, op))
            if op == NEW:
                self.news.add(self.cf.class_name(struct.unpack_from(">H", code, pc + 1)[0]))
            elif op in INVOKES:
                owner, name, desc = self.cf.member(struct.unpack_from(">H", code, pc + 1)[0])
                self.invokes.add(f"{owner}.{name}{desc}")
            if op == 0xaa:    # tableswitch
                p = (pc + 4) & ~3
                low, high = struct.unpack_from(">ii", code, p + 4)
                pc = p + 12 + 4 * (high - low + 1)
            elif op == 0xab:  # lookupswitch
                p = (pc + 4) & ~3
                npairs = struct.unpack_from(">i", code, p + 4)[0]
                pc = p + 8 + 8 * npairs
            elif op == 0xc4:  # wide
                pc += 6 if code[pc + 1] == 0x84 else 4
            else:
                pc += 1 + _OPERANDS.get(op, 0)
        if pc != n:
            raise ValueError(f"{self.key}: code walk ends at {pc}, not {n}")

    @property
    def ops(self):
        return {op for _, op in self.opcodes}

    @property
    def returns(self):
        return bool(self.ops & RETURNS)

    @property
    def null_test(self):
        return bool(self.ops & {IFNULL, IFNONNULL})

    def since_kotlin(self):
        a = self.annotations.get("Lkotlin/SinceKotlin;")
        return a.get("version") if a else None

    def calls(self, owner, name):
        return any(i.startswith(f"{owner}.{name}(") for i in self.invokes)


def read_class(jar_path, entry=INTRINSICS + ".class"):
    with ZipFile(jar_path) as z:
        names = set(z.namelist())
        if entry not in names:
            return None, hashlib.sha256(open(jar_path, "rb").read()).hexdigest()
        return ClassFile(z.read(entry)), hashlib.sha256(open(jar_path, "rb").read()).hexdigest()


def closure(cf, m):
    """The method's own allocations and calls, and those of the methods of the same class it calls, transitively."""
    by_key = {x.key: x for x in cf.methods}
    seen, todo = set(), [m]
    news, invokes = set(), set()
    while todo:
        x = todo.pop()
        if x.key in seen:
            continue
        seen.add(x.key)
        news |= x.news
        invokes |= x.invokes
        for i in x.invokes:
            if i.startswith(cf.name + "."):
                k = i[len(cf.name) + 1:]
                if k in by_key:
                    todo.append(by_key[k])
    return news, invokes

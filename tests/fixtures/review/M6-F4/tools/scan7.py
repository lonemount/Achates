#!/usr/bin/env python3
"""scan7.py <root> --built <dir> --stdlib <jar> --checker <checker.tsv> --records <records.tsv> [--plant] <fixture>...
   scan7.py <root> --probe <manifest.json> <classdir> --stdlib <jar> <probes.txt>

The reviewer's own derivation of every method record of M6-F4's eleven documents, from `javap -c -p -s -l` of the class files
and the texts, never from the tool: docs/ir-spec.md section 7 (steps 1, 2 and 4, the step-3 rows only where they could fire),
7.1 (the run set with --closure, M*), 7.2 (E1's 35 rows, E2's link), L19, L29, L31 to L35, L38.1 to L38.3, 2.6; and
docs/ownership.md section 8's closure S* over the checker's own reasons, which this tool does not derive: they are pinned by hand in
--checker (one line per method that the checker refuses on its own: id, reasons as JSON). Every other lifted method has no own
reason by the reviewer's reading (docs/reviews/M6-F4.md). For each document it derives the ids (the entries and 7.1's callees),
each record's status and its reasons (code, detail, at, line, in V-RSN-2's order; the checker's in section 7's order with no `at`),
and compares them with the manifest golden and the IR golden byte for byte as JSON values. The accepted records' reads, writes,
returns, callees, externals and assumes are compared with the hand pins of --records.
A shape this derivation does not cover (an `arraycopy`, a narrow `fill`, a step-3 shape outside L35's throw, a getstatic whose
initializer is not plain constants, a default method, a receiver whose type the backward walk cannot read) is reported as
FAIL `not derived`, never guessed.
Section 8's reasons, as decision "M6-T3b-F2" gives its sentence: a pinned method has exactly its pinned reasons, a method of S
outside S* exactly the closure's UNKNOWN_EXTERNAL; a lifted method of L40's marker form is FAIL `not derived` (its case is not read).
--plant mutates a manifest or an IR golden in memory, one plant at a time, and reports whether the comparison caught it.
--probe compares one manifest of the CLI (a scratch root) with probes.txt: `<id>\t<status>\t<reasons JSON or ->`, and
`<id>\tderive` lines whose record must equal the derivation.
"""
import copy
import json
import os
import re
import struct
import subprocess
import sys
import zipfile

# one JVM at a time, cheaply (the set runs beside the gate's pool)
JFLAGS = ['-J-XX:ActiveProcessorCount=1', '-J-XX:TieredStopAtLevel=1', '-J-XX:+UseSerialGC', '-J-XX:-UsePerfData']

fails = []


def fail(msg):
    fails.append(msg)
    print('FAIL ' + msg)


# 2.6: the twelve predefined exception classes (PLAN D11)
PREDEFINED = {'java/lang/Throwable', 'java/lang/Exception', 'java/lang/RuntimeException', 'java/lang/NullPointerException',
              'java/lang/ArithmeticException', 'java/lang/IndexOutOfBoundsException', 'java/lang/ArrayIndexOutOfBoundsException',
              'java/lang/NegativeArraySizeException', 'java/lang/ArrayStoreException', 'java/lang/IllegalArgumentException',
              'java/lang/IllegalStateException', 'java/lang/UnsupportedOperationException'}
# L29: the four Kotlin tests for null that become check.nonnull; the three that take a text entry
L29 = {('kotlin/jvm/internal/Intrinsics', 'checkNotNullParameter', '(Ljava/lang/Object;Ljava/lang/String;)V'),
       ('kotlin/jvm/internal/Intrinsics', 'checkNotNull', '(Ljava/lang/Object;)V'),
       ('kotlin/jvm/internal/Intrinsics', 'checkNotNullExpressionValue', '(Ljava/lang/Object;Ljava/lang/String;)V'),
       ('kotlin/jvm/internal/Intrinsics', 'checkNotNull', '(Ljava/lang/Object;Ljava/lang/String;)V')}
L29_TEXT = {k for k in L29 if k[2].endswith('Ljava/lang/String;)V')}
SCALARS = 'IJBSCZ'


def e1_rows():
    """7.2, E1: the 35 admitted rows as (owner, name, desc)."""
    rows = {('java/lang/System', 'arraycopy', '(Ljava/lang/Object;ILjava/lang/Object;II)V'),
            ('java/lang/Math', 'abs', '(I)I'), ('java/lang/Math', 'abs', '(J)J')}
    for n in ('min', 'max'):
        rows |= {('java/lang/Math', n, '(II)I'), ('java/lang/Math', n, '(JJ)J')}
    for n in ('numberOfLeadingZeros', 'numberOfTrailingZeros', 'bitCount'):
        rows |= {('java/lang/Integer', n, '(I)I'), ('java/lang/Long', n, '(J)I')}
    for n in ('rotateLeft', 'rotateRight'):
        rows |= {('java/lang/Integer', n, '(II)I'), ('java/lang/Long', n, '(JI)J')}
    for t in SCALARS:
        rows |= {('java/util/Arrays', 'fill', '([%s%s)V' % (t, t)), ('java/util/Arrays', 'fill', '([%sII%s)V' % (t, t)),
                 ('java/util/Arrays', 'copyOf', '([%sI)[%s' % (t, t))}
    assert len(rows) == 35, len(rows)
    return rows


E1 = e1_rows()
# ownership.md 5.2: the E3 closure that a root row adds to `externals`
E3_ADDS = {'copyOf': ['java.lang.Math#min(II)I', 'java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V']}
FLOAT_INSNS = set('fconst_0 fconst_1 fconst_2 dconst_0 dconst_1 fload dload fstore dstore faload daload fastore dastore fadd dadd fsub dsub '
                  'fmul dmul fdiv ddiv frem drem fneg dneg i2f i2d l2f l2d f2i f2l f2d d2i d2l d2f fcmpl fcmpg dcmpl dcmpg freturn dreturn'.split())
TRANSLATED = set('nop aconst_null iconst lconst bipush sipush iload lload aload iaload laload baload caload saload aaload istore lstore '
                 'astore iastore lastore bastore castore sastore aastore pop pop2 dup dup_x1 dup_x2 dup2 dup2_x1 dup2_x2 swap iadd ladd isub '
                 'lsub imul lmul idiv ldiv irem lrem ineg lneg ishl lshl ishr lshr iushr lushr iand land ior lor ixor lxor iinc i2l l2i i2b i2c '
                 'i2s lcmp ifeq ifne iflt ifge ifgt ifle if_icmpeq if_icmpne if_icmplt if_icmpge if_icmpgt if_icmple goto tableswitch '
                 'lookupswitch ireturn lreturn areturn return arraylength ifnull ifnonnull newarray'.split())
STEP3_SHAPES = {'athrow', 'checkcast', 'if_acmpeq', 'if_acmpne', 'aaload', 'aastore'}
JDK_THROWABLE_RE = re.compile(r'^java/.*(Throwable|Exception|Error)$')
# L38.3: the plain-constant part of the initializer grammar this tool derives (no allocation, no companion production)
CLINIT_PLAIN = set('iconst lconst bipush sipush iload lload istore lstore iinc pop pop2 dup dup_x1 dup_x2 dup2 dup2_x1 dup2_x2 swap '
                   'iadd ladd isub lsub imul lmul idiv ldiv irem lrem ineg lneg ishl lshl ishr lshr iushr lushr iand land ior lor '
                   'ixor lxor lcmp i2l l2i i2b i2c i2s return'.split())


class Insn:
    def __init__(self, at, mnem, operand):
        self.at, self.mnem, self.operand = at, mnem, operand
        self.targets = []


class Meth:
    def __init__(self, cls, name, desc, mods):
        self.cls, self.name, self.desc, self.mods = cls, name, desc, mods
        self.code = []
        self.lines = []
        self.handlers = []

    @property
    def id(self):
        return '%s#%s%s' % (self.cls.name.replace('/', '.'), self.name, self.desc)

    def line_of(self, at):
        best = None
        for start, line in self.lines:  # L10: the greatest start_pc not above, the later of two at one offset
            if start <= at and (best is None or start >= best[0]):
                best = (start, line)
        return None if best is None or best[1] == 0 else best[1]


class Cls:
    def __init__(self, name):
        self.name = name  # slashes
        self.mods = set()
        self.kind = 'class'
        self.super = 'java/lang/Object'
        self.interfaces = []
        self.methods = []
        self.fields = {}  # name -> (desc, mods); CF2: one per name in these builds
        self.major = None
        self.platform = False


def normalize(mnem):
    m = re.sub(r'^([ilfda](load|store))_[0-3]$', r'\1', mnem)
    if m in ('ldc_w', 'ldc2_w'):
        return 'ldc'
    if m == 'goto_w':
        return 'goto'
    if m == 'iinc_w':
        return 'iinc'
    m = re.sub(r'^([ilfd]const)_(m1|[0-5])$', r'\1', m)
    return m


def javap(cp, binary, code=True):
    args = ['javap'] + JFLAGS + ['-p', '-s'] + (['-c', '-l'] if code else []) + (['-cp', cp] if cp else []) + [binary]
    out = subprocess.run(args, capture_output=True, text=True)
    if out.returncode != 0:
        raise RuntimeError('javap %s: %s' % (binary, out.stderr.strip()[:200]))
    return out.stdout


def parse_class(text, binary):
    cls = Cls(binary.replace('.', '/'))
    lines = text.split('\n')
    meth = None
    section = None
    i = 0
    while i < len(lines):
        ln = lines[i]
        i += 1
        hm = re.match(r'^(.*?)\b(class|interface|enum)\s+([\w.$]+)(?:<[^{]*?>)?(?:\s+extends\s+([^{]*?))?(?:\s+implements\s+([^{]*?))?(?:\s+permits\s+[^{]*?)?\s*\{$', ln)
        if hm and meth is None and not ln.startswith(' '):
            cls.mods = set(hm.group(1).split())
            cls.kind = hm.group(2)
            ext = [re.sub(r'<.*$', '', s.strip()).replace('.', '/') for s in re.split(r',(?![^<]*>)', hm.group(4))] if hm.group(4) else []
            imp = [re.sub(r'<.*$', '', s.strip()).replace('.', '/') for s in re.split(r',(?![^<]*>)', hm.group(5))] if hm.group(5) else []
            if cls.kind == 'interface':
                cls.interfaces = ext
            else:
                if ext:
                    cls.super = ext[0]
                cls.interfaces = imp
            continue
        if ln.startswith('  ') and not ln.startswith('    ') and ln.rstrip().endswith(';') and i < len(lines) and lines[i].strip().startswith('descriptor: '):
            desc = lines[i].strip()[len('descriptor: '):]
            i += 1
            head = re.sub(r' throws .*$', '', ln.strip().rstrip(';'))
            if desc.startswith('('):
                if head.startswith('static {}'):
                    name, mods = '<clinit>', {'static'}
                else:
                    before = head[:head.index('(')]
                    toks = before.split()
                    name = re.sub(r'<.*>$', '', toks[-1])
                    simple = binary.rsplit('.', 1)[-1]
                    if name == binary or name == simple or name.endswith('.' + simple):
                        name = '<init>'
                    mods = set(toks[:-1])
                meth = Meth(cls, name, desc, mods)
                cls.methods.append(meth)
                section = None
            else:
                toks = head.split()
                cls.fields[toks[-1]] = (desc, set(toks[:-2]))
                meth = None
            continue
        if meth is None:
            continue
        s = ln.strip()
        if s == 'Code:':
            section = 'code'
            continue
        if s == 'LineNumberTable:':
            section = 'lines'
            continue
        if s.startswith(('LocalVariableTable', 'LocalVariableTypeTable', 'StackMapTable', 'RuntimeVisible', 'RuntimeInvisible', 'Signature:', 'MethodParameters')):
            section = 'other'
            continue
        if s == 'Exception table:':
            section = 'exc'
            continue
        if section == 'code':
            cm = re.match(r'^(\d+): (\w+)\s*(.*)$', s)
            if cm:
                insn = Insn(int(cm.group(1)), cm.group(2), cm.group(3).strip())
                meth.code.append(insn)
                if insn.mnem in ('tableswitch', 'lookupswitch'):
                    while i < len(lines):
                        t = lines[i].strip()
                        i += 1
                        if t == '}':
                            break
                        tm = re.match(r'^(-?\d+|default): (\d+)$', t)
                        if tm:
                            insn.targets.append(int(tm.group(2)))
                elif insn.mnem.startswith('if') or insn.mnem.startswith('goto') or insn.mnem == 'jsr':
                    insn.targets.append(int(insn.operand.split()[0]))
        elif section == 'lines':
            lm = re.match(r'^line (\d+): (\d+)$', s)
            if lm:
                meth.lines.append((int(lm.group(2)), int(lm.group(1))))
        elif section == 'exc':
            em = re.match(r'^(\d+)\s+(\d+)\s+(\d+)\s+', s)
            if em:
                meth.handlers.append(int(em.group(3)))
    return cls


def load_classes(classdir):
    classes = {}
    for dp, _, fs in os.walk(classdir):
        for f in fs:
            if f.endswith('.class'):
                path = os.path.join(dp, f)
                rel = os.path.relpath(path, classdir)[:-6]
                binary = rel.replace(os.sep, '.')
                c = parse_class(javap(classdir, binary), binary)
                with open(path, 'rb') as fh:
                    head = fh.read(8)
                c.major = struct.unpack('>H', head[6:8])[0]
                classes[rel.replace(os.sep, '/')] = c
    return classes


def split_params(desc):
    i = 1
    ps = []
    while desc[i] != ')':
        j = i
        while desc[j] == '[':
            j += 1
        if desc[j] == 'L':
            j = desc.index(';', j)
        ps.append(desc[i:j + 1])
        i = j + 1
    return ps, desc[i + 1:]


class World:
    def __init__(self, classes, stdlib):
        self.classes = classes  # slash name -> Cls (the analysed classes of the build)
        self.stdlib = stdlib
        self._platform = {}

    def platform(self, name):
        """a platform class (the JDK's or the pinned standard library's), read with javap; None when neither has it."""
        if name not in self._platform:
            try:
                c = parse_class(javap(self.stdlib, name.replace('/', '.'), code=False), name.replace('/', '.'))
                c.platform = True
            except RuntimeError:
                c = None
            self._platform[name] = c
        return self._platform[name]

    def cls(self, name):
        return self.classes.get(name) or self.platform(name)

    def is_throwable(self, name):
        seen = set()
        while name and name not in seen:
            seen.add(name)
            if name == 'java/lang/Throwable':
                return True
            c = self.classes.get(name)
            if c is None:
                return bool(JDK_THROWABLE_RE.match(name))
            name = c.super
        return False

    def is_object_class(self, name):
        return name in self.classes and not self.is_throwable(name)

    def type_reason(self, desc, ret=False):
        leaf = desc.lstrip('[')
        if leaf in ('F', 'D'):
            return ('FLOAT', desc)
        if leaf in SCALARS:
            return None
        if desc == 'V' and ret:
            return None
        if leaf.startswith('L') and desc == leaf and self.is_object_class(leaf[1:-1]):
            return None
        return ('UNSUPPORTED_TYPE', desc)

    def declared(self, owner, name, desc):
        c = self.cls(owner)
        if c is None:
            return None
        for m in c.methods:
            if m.name == name and m.desc == desc:
                return m
        return None

    def supertypes(self, name):
        """name, its superclasses and every superinterface, directly or not (JVMS 5.4.3.3's search space)."""
        out, todo = [], [name]
        while todo:
            n = todo.pop(0)
            if n in out:
                continue
            c = self.cls(n)
            if c is None:
                continue
            out.append(n)
            if c.kind != 'interface' and c.super and n != 'java/lang/Object':
                todo.append(c.super)
            todo.extend(c.interfaces)
        if 'java/lang/Object' not in out:
            out.append('java/lang/Object')
        return out

    def resolve(self, owner, name, desc):
        """JVMS 5.4.3.3/5.4.3.4, the class chain first, then the superinterfaces; returns the declaring Meth or None."""
        c = self.cls(owner)
        if c is None:
            return None
        chain = []
        n = owner
        while n:
            k = self.cls(n)
            if k is None:
                break
            chain.append(n)
            if k.kind == 'interface' or n == 'java/lang/Object':
                break
            n = k.super
        for n in chain:
            m = self.declared(n, name, desc)
            if m is not None:
                return m
        for n in self.supertypes(owner):
            m = self.declared(n, name, desc)
            if m is not None:
                return m
        return None

    def subtype(self, c, owner):
        return owner in self.supertypes(c)

    def select(self, cname, name, desc):
        """JVMS 5.4.6 for a receiver of class cname: the first non-abstract declaration up the superclass chain."""
        n = cname
        while n:
            m = self.declared(n, name, desc)
            if m is not None and 'abstract' not in m.mods and 'static' not in m.mods:
                return m
            k = self.cls(n)
            if k is None or n == 'java/lang/Object':
                break
            n = k.super
        return 'default'  # a default method or none: not derived here

    # M6-T4c reviewer step before round 1: docs/ir-spec.md 2.6.1, "Kotlin library exceptions (KS4)", read by its sentence on the pinned
    # jar (never by the five names the text lists): a throwable class of the jar is modeled when its binary name meets 2.6's name rule,
    # its superclass chain reaches a predefined class through classes of the jar, each of those classes' constructors of L35's two
    # descriptors has L35's trivial code (with (b)'s link to the superclass's constructor), and the chain is clean (no class of it declares
    # fillInStackTrace()Ljava/lang/Throwable;). Every other descriptor is ignored here and stays UNKNOWN_EXTERNAL at a call (L35, 6.1).
    def in_stdlib(self, name):
        if getattr(self, '_stdlib_names', None) is None:
            with zipfile.ZipFile(self.stdlib) as z:
                self._stdlib_names = {n[:-6] for n in z.namelist() if n.endswith('.class') and not n.startswith('META-INF/')}
        return name in self._stdlib_names

    def library_exception(self, name):
        memo = self.__dict__.setdefault('_libexn', {})
        if name not in memo:
            memo[name] = self._library_exception(name)
        return memo[name]

    def _library_exception(self, name):
        if not name or not self.in_stdlib(name) or name in self.classes:
            return False
        if not all(re.fullmatch(r'[A-Za-z_$][A-Za-z0-9_$]*', seg) for seg in name.split('/')):
            return False
        chain, c = [], name
        while c not in PREDEFINED:
            if not self.in_stdlib(c) or c in [k.name for k in chain]:
                return False   # a class outside the jar (java.lang.Error, java.io.IOException) or a cycle: no predefined end
            try:
                k = parse_class(javap(self.stdlib, c.replace('/', '.')), c.replace('/', '.'))
            except RuntimeError:
                return False
            if k.kind != 'class':
                return False
            chain.append(k)
            c = k.super
        for k in chain:
            if any(m.name == 'fillInStackTrace' and m.desc == '()Ljava/lang/Throwable;' for m in k.methods):
                return False   # not clean (L35 (a))
            for m in k.methods:
                if m.name == '<init>' and m.desc in ('()V', '(Ljava/lang/String;)V') and not self._trivial_ctor(k, m):
                    return False
        return True

    def _trivial_ctor(self, k, m):
        """L35's trivial code: aload_0; aload_1 (the String) or an ldc of a String or nothing; invokespecial of the direct superclass's
        <init> by what was pushed; return; and (b): the superclass declares it, not private, is accessible to k, is neither final nor
        an interface, and the instruction names a Methodref."""
        code = [(normalize(x.mnem), x) for x in m.code]
        first_this = code and code[0][0] == 'aload' and (code[0][1].mnem == 'aload_0' or code[0][1].operand == '0')
        if len(code) < 3 or not first_this or code[-1][0] != 'return':
            return False
        mid = code[1:-1]
        pushed = '()V'
        if len(mid) == 2:
            op, x = mid[0]
            if op == 'aload' and (x.mnem == 'aload_1' or x.operand == '1') and m.desc == '(Ljava/lang/String;)V':
                pushed = '(Ljava/lang/String;)V'
            elif op == 'ldc' and '// String ' in x.operand:
                pushed = '(Ljava/lang/String;)V'
            else:
                return False
            mid = mid[1:]
        if len(mid) != 1 or mid[0][0] != 'invokespecial' or '// Method ' not in mid[0][1].operand:
            return False
        owner, nm, desc = parse_member(mid[0][1].operand, k.name)
        if owner != k.super or nm != '<init>' or desc != pushed:
            return False
        if owner in PREDEFINED:
            return True
        sc = self.platform(owner)
        if sc is None or sc.kind != 'class' or 'final' in sc.mods:
            return False
        if 'public' not in sc.mods and owner.rsplit('/', 1)[0] != k.name.rsplit('/', 1)[0]:
            return False
        d = next((x for x in sc.methods if x.name == '<init>' and x.desc == desc), None)
        if d is None or 'private' in d.mods:
            return False
        if 'public' not in d.mods and 'protected' not in d.mods and owner.rsplit('/', 1)[0] != k.name.rsplit('/', 1)[0]:
            return False
        return True

    def lib_access(self, mods, owner, caller):
        """L35/L31 access of a library class or constructor from the caller: public, or protected/package-private in its package."""
        if 'public' in mods:
            return True
        return 'private' not in mods and owner.rsplit('/', 1)[0] == caller.name.rsplit('/', 1)[0]

    def accessible(self, decl, caller):
        if 'public' in decl.mods:
            return True
        if 'private' in decl.mods:
            return decl.cls.name == caller.name
        return decl.cls.name.rsplit('/', 1)[0] == caller.name.rsplit('/', 1)[0]

    def field_ok(self, owner, name, desc, caller, put, in_ctor):
        """L32: linked, non-static, accessible, final written only in a constructor of its class; a reason or None."""
        mn = 'putfield' if put else 'getfield'
        t = self.type_reason(desc)
        if t:
            return t
        if not self.is_object_class(owner):
            return ('UNSUPPORTED_INSN', mn)
        c = self.classes[owner]
        while c is not None:
            if name in c.fields:
                fdesc, mods = c.fields[name]
                if fdesc != desc or 'static' in mods:
                    return ('UNSUPPORTED_INSN', mn)
                if 'private' in mods and c.name != caller.name:
                    return ('UNSUPPORTED_INSN', mn)
                if not mods & {'private', 'public', 'protected'} and c.name.rsplit('/', 1)[0] != caller.name.rsplit('/', 1)[0]:
                    return ('UNSUPPORTED_INSN', mn)
                if put and 'final' in mods and not (in_ctor and caller.name == c.name):
                    return ('UNSUPPORTED_INSN', mn)
                return None
            c = self.classes.get(c.super)
        return ('UNSUPPORTED_INSN', mn)


def parse_member(operand, default_owner):
    m = re.search(r'// (?:Interface)?Method ([\w/$]+)\."?([\w$<>]+)"?:(\(.*)$', operand)
    if m:
        return m.group(1), m.group(2), m.group(3)
    m = re.search(r'// (?:Interface)?Method "?([\w$<>]+)"?:(\(.*)$', operand)
    if m:
        return default_owner, m.group(1), m.group(2)
    return None


def parse_field(operand, default_owner):
    m = re.search(r'// Field ([\w/$]+)\.([\w$]+):(.+)$', operand)
    if m:
        return m.group(1), m.group(2), m.group(3)
    m = re.search(r'// Field ([\w$]+):(.+)$', operand)
    if m:
        return default_owner, m.group(1), m.group(2)
    return None


def parse_classref(operand):
    m = re.search(r'// class ([\w/$\[;]+)$', operand)
    return m.group(1) if m else None


def reachable(meth):
    offs = [x.at for x in meth.code]
    idx = {x.at: k for k, x in enumerate(meth.code)}
    seen = set()
    todo = [0] if meth.code else []
    while todo:
        at = todo.pop()
        if at in seen or at not in idx:
            continue
        seen.add(at)
        x = meth.code[idx[at]]
        nxt = offs[idx[at] + 1] if idx[at] + 1 < len(offs) else None
        m = normalize(x.mnem)
        if m in ('goto', 'tableswitch', 'lookupswitch'):
            todo.extend(x.targets)
        elif m in ('ireturn', 'lreturn', 'freturn', 'dreturn', 'areturn', 'return', 'athrow', 'ret'):
            pass
        else:
            if nxt is not None:
                todo.append(nxt)
            todo.extend(x.targets)
    return seen


def static_read(world, meth, x, fld):
    """L38.1 to L38.3 for one getstatic: (reason or None, extracted: bool, undecided or None)."""
    owner, name, desc = fld
    D = world.classes.get(owner)
    if D is None:
        return ('UNSUPPORTED_INSN', 'getstatic'), False, None  # L38.1: an owner that is not analysed
    F = D.fields.get(name)
    if F is None or F[0] != desc or 'static' not in F[1]:
        return ('UNSUPPORTED_INSN', 'getstatic'), False, None
    mods = F[1]
    if 'private' in mods and owner != meth.cls.name:
        return ('UNSUPPORTED_INSN', 'getstatic'), False, None
    if not mods & {'private', 'public', 'protected'} and owner.rsplit('/', 1)[0] != meth.cls.name.rsplit('/', 1)[0]:
        return ('UNSUPPORTED_INSN', 'getstatic'), False, None
    # L38.2, in its order: static/final, descriptor, class clauses, writer scan
    if 'final' not in mods:
        return ('MUTABLE_STATIC', None), False, None
    leaf = desc.lstrip('[')
    if leaf in ('F', 'D'):
        return ('FLOAT', desc), False, None
    if leaf not in SCALARS:
        return ('UNSUPPORTED_TYPE', desc), False, None
    if D.kind != 'class' or D.super != 'java/lang/Object' or D.interfaces:
        return ('CLINIT_SIDE_EFFECT', None), False, None
    for m in D.methods:
        if m.name != '<clinit>':
            for y in m.code:
                if normalize(y.mnem) == 'putstatic':
                    f2 = parse_field(y.operand, D.name)
                    if f2 and f2[1] == name and f2[2] == desc:
                        return ('MUTABLE_STATIC', None), False, None
    # L38.3, the plain-constant part only; L38.4's version refusal
    for m in D.methods:
        if m.name != '<clinit>':
            continue
        if m.handlers:
            return ('CLINIT_SIDE_EFFECT', None), False, None
        for y in m.code:
            mn = normalize(y.mnem)
            if mn in CLINIT_PLAIN:
                continue
            if mn == 'ldc' and re.search(r'// (int|long) ', y.operand):
                continue
            if mn in ('putstatic', 'getstatic'):
                f2 = parse_field(y.operand, D.name)
                g = D.fields.get(f2[1]) if f2 else None
                if f2 and f2[0] == D.name and g and g[0] == f2[2] and {'static', 'final'} <= g[1] and g[0].lstrip('[') in SCALARS and not g[0].startswith('['):
                    continue
                return ('CLINIT_SIDE_EFFECT', None), False, None
            if mn in ('newarray', 'anewarray', 'multianewarray', 'new') or mn.startswith('if') or mn in ('goto', 'tableswitch', 'lookupswitch'):
                return None, False, 'an initializer with %s at %d (not derived here)' % (mn, y.at)
            return ('CLINIT_SIDE_EFFECT', None), False, None
    if D.major == 50:
        return ('VERIFIER_CHOICE', None), False, None
    return None, True, None


def receiver_type(world, meth, k, nargs):
    """the descriptor of the receiver of the call at code[k], by a backward walk over one-entry producers (L30's analysis on
    straight-line code): None when the walk cannot read it."""
    code = meth.code
    params, _ = split_params(meth.desc)
    slots = ([] if 'static' in meth.mods else ['L%s;' % meth.cls.name])
    for p in params:
        slots.append(p)
        if p in ('J', 'D'):
            slots.append(None)
    j = k - 1
    for _ in range(nargs):
        if j < 0:
            return None
        if normalize(code[j].mnem) not in ('iload', 'lload', 'aload', 'iconst', 'lconst', 'bipush', 'sipush', 'ldc', 'aconst_null'):
            return None
        j -= 1
    if j < 0:
        return None
    x = code[j]
    mn = normalize(x.mnem)
    if mn == 'getfield':
        f = parse_field(x.operand, meth.cls.name)
        if f and j >= 1 and normalize(code[j - 1].mnem) == 'aload':
            return f[2]
        return None
    if mn == 'aload':
        n = int(x.mnem.split('_')[1]) if '_' in x.mnem else int(x.operand.split()[0])
        if n < len(slots) and slots[n] and not any(normalize(y.mnem) == 'astore' and (y.mnem.endswith('_%d' % n) or y.operand.split()[:1] == [str(n)]) for y in code):
            return slots[n]
    return None


def derive(world, meth):
    """steps 1, 2 and 4's raw material for one method: (reasons [(code, detail, at)], calls [dict], extracted, externals, undecided)."""
    step1 = []
    calls = []
    externals = set()
    extracted = False
    undecided = None
    c = meth.cls
    params, ret = split_params(meth.desc)
    if 'static' not in meth.mods and not world.is_object_class(c.name):
        step1.append(('UNSUPPORTED_TYPE', 'L%s;' % c.name, None))
    for p in params:
        t = world.type_reason(p)
        if t:
            step1.append((t[0], t[1], None))
    t = world.type_reason(ret, ret=True)
    if t:
        step1.append((t[0], t[1], None))
    if 'synchronized' in meth.mods:
        step1.append(('MONITOR', None, None))
    if meth.handlers:
        step1.append(('EXCEPTION_HANDLER', None, meth.handlers[0]))
    code = meth.code
    throws_ok = set()  # athrows of L35's shape: new E; dup; [ldc String]; invokespecial E.<init>(()V|(String)V); athrow
    for k, x in enumerate(code):
        m = normalize(x.mnem)
        nxt = code[k + 1] if k + 1 < len(code) else None
        if m == 'invokedynamic':
            step1.append(('INVOKEDYNAMIC', None, x.at))
        elif m in ('monitorenter', 'monitorexit'):
            step1.append(('MONITOR', None, x.at))
        elif m in FLOAT_INSNS:
            step1.append(('FLOAT', m, x.at))
        elif m == 'newarray' and x.operand in ('float', 'double'):
            step1.append(('FLOAT', 'newarray', x.at))
        elif m == 'anewarray':
            step1.append(('NULL_ELEMENTS', None, x.at))
        elif m == 'multianewarray':
            undecided = 'multianewarray at %d' % x.at
        elif m == 'invokestatic':
            owner, name, desc = parse_member(x.operand, c.name)
            if (owner, name, desc) in L29:
                continue
            if name in ('<init>', '<clinit>'):
                step1.append(('UNSUPPORTED_INSN', 'invokestatic', x.at))
                continue
            if (owner, name, desc) == ('java/lang/System', 'identityHashCode', '(Ljava/lang/Object;)I'):
                step1.append(('IDENTITY', None, x.at))
                continue
            if (owner, name, desc) in E1:
                if name == 'arraycopy' or (name == 'fill' and desc[2] in 'ZBSC'):
                    undecided = 'E2 item 2 or 3 for %s.%s at %d (not derived here)' % (owner, name, x.at)
                    continue
                externals.add('%s#%s%s' % (owner.replace('/', '.'), name, desc))  # E2: a linked admitted row, no record
                externals.update(E3_ADDS.get(name, []))
                continue
            d = world.declared(owner, name, desc) if owner in world.classes else None
            ok = d is not None and 'static' in d.mods and d.code and world.accessible(d, c)
            calls.append({'id': '%s#%s%s' % (owner.replace('/', '.'), name, desc), 'at': x.at, 'analysed': d is not None and owner in world.classes,
                          'linked': bool(ok), 'unresolved': False})
        elif m == 'invokespecial':
            owner, name, desc = parse_member(x.operand, c.name)
            if name != '<init>':
                undecided = 'invokespecial of %s at %d (not derived here)' % (name, x.at)
                continue
            if owner in PREDEFINED:
                if desc in ('()V', '(Ljava/lang/String;)V'):
                    if nxt is not None and normalize(nxt.mnem) == 'athrow':
                        throws_ok.add(nxt.at)
                    continue  # L35: a modeled constructor of a predefined class, the receiver an exception entry
                calls.append({'id': '%s#<init>%s' % (owner.replace('/', '.'), desc), 'at': x.at, 'analysed': False, 'linked': False, 'unresolved': False})
                continue
            if owner not in world.classes and world.library_exception(owner):   # L35's library constructors (KS4, 6.1)
                lc, d = world.platform(owner), world.declared(owner, '<init>', desc)
                if (desc in ('()V', '(Ljava/lang/String;)V') and d is not None and '// Method ' in x.operand
                        and world.lib_access(lc.mods, owner, c) and world.lib_access(d.mods, owner, c)):
                    if nxt is not None and normalize(nxt.mnem) == 'athrow':
                        throws_ok.add(nxt.at)
                    continue  # a modeled constructor of a modeled library exception, the receiver an exception entry
                calls.append({'id': '%s#<init>%s' % (owner.replace('/', '.'), desc), 'at': x.at, 'analysed': False, 'linked': False, 'unresolved': False})
                continue
            if owner in ('java/lang/Object', 'java/lang/Record') and desc == '()V' and meth.name == '<init>' and world.is_object_class(c.name):
                continue  # L33: the super constructor of an object class, on `this`
            if owner in world.classes:
                if world.is_throwable(owner):
                    undecided = 'a constructor of an analysed throwable at %d' % x.at
                    continue
                d = world.declared(owner, '<init>', desc)
                calls.append({'id': '%s#<init>%s' % (owner.replace('/', '.'), desc), 'at': x.at, 'analysed': d is not None,
                              'linked': d is not None and world.accessible(d, c), 'unresolved': False})
            else:
                calls.append({'id': '%s#<init>%s' % (owner.replace('/', '.'), desc), 'at': x.at, 'analysed': False, 'linked': False, 'unresolved': False})
        elif m in ('invokevirtual', 'invokeinterface'):
            owner, name, desc = parse_member(x.operand, c.name)
            rm = world.resolve(owner, name, desc)
            if rm is None:
                undecided = 'resolution of %s.%s%s at %d' % (owner, name, desc, x.at)
                continue
            oc = world.cls(owner)
            if (rm.cls.name, name, desc) == ('java/lang/Object', 'hashCode', '()I'):
                step1.append(('IDENTITY', None, x.at))
                continue
            if 'private' in rm.mods or 'final' in rm.mods or (oc.kind != 'interface' and 'final' in oc.mods):
                targets = {rm.id: rm}
            else:  # L34 step 2: the selections over the concrete analysed classes that are owner or below it
                targets = {}
                for cn, cc in world.classes.items():
                    if cc.kind == 'interface' or 'abstract' in cc.mods or not world.subtype(cn, owner):
                        continue
                    s = world.select(cn, name, desc)
                    if s == 'default':
                        undecided = 'a default method or no selection for %s at %d' % (cn, x.at)
                        break
                    targets[s.id] = s
            if undecided:
                continue
            if len(targets) != 1:
                calls.append({'id': None, 'at': x.at, 'analysed': False, 'linked': False, 'unresolved': True})
                continue
            tid, tm = next(iter(targets.items()))
            if tm.cls.platform or tm.cls.name not in world.classes:
                calls.append({'id': tid, 'at': x.at, 'analysed': False, 'linked': False, 'unresolved': False})
                continue
            linked = (m == 'invokeinterface') == (oc.kind == 'interface') and world.accessible(rm, c) and bool(tm.code)
            if m == 'invokeinterface':  # (e): the receiver's type is an object class that implements owner
                rt = receiver_type(world, meth, k, len(split_params(desc)[0]))
                if rt is None:
                    undecided = 'the receiver type of the invokeinterface at %d' % x.at
                    continue
                rc = rt[1:-1] if rt.startswith('L') else None
                linked = linked and rc is not None and rc in world.classes and world.classes[rc].kind != 'interface' and world.subtype(rc, owner)
            calls.append({'id': tid, 'at': x.at, 'analysed': True, 'linked': linked, 'unresolved': False,
                          'cha': not ('private' in rm.mods or 'final' in rm.mods or (oc.kind != 'interface' and 'final' in oc.mods))})
        elif m == 'new':
            cl = parse_classref(x.operand)
            if cl in world.classes:
                cc = world.classes[cl]
                if cc.kind == 'interface' or 'abstract' in cc.mods:
                    step1.append(('UNSUPPORTED_INSN', 'new', x.at))
                elif world.is_throwable(cl):
                    undecided = 'new of an analysed throwable at %d' % x.at
                elif 'public' not in cc.mods and cl.rsplit('/', 1)[0] != c.name.rsplit('/', 1)[0]:
                    step1.append(('UNSUPPORTED_INSN', 'new', x.at))
            elif cl in PREDEFINED:
                pass  # L35: an exception entry; its athrow is checked below
            elif world.library_exception(cl):   # KS4: a modeled library exception, not abstract and accessible (L31, L35)
                lc = world.platform(cl)
                if 'abstract' in lc.mods or not world.lib_access(lc.mods, cl, c):
                    step1.append(('UNSUPPORTED_INSN', 'new', x.at))
            else:
                step1.append(('UNSUPPORTED_INSN', 'new', x.at))
        elif m in ('getfield', 'putfield'):
            fld = parse_field(x.operand, c.name)
            r = world.field_ok(fld[0], fld[1], fld[2], c, m == 'putfield', meth.name == '<init>')
            if r:
                step1.append((r[0], r[1], x.at))
        elif m == 'getstatic':
            r, ext, und = static_read(world, meth, x, parse_field(x.operand, c.name))
            if und:
                undecided = und
            if r:
                step1.append((r[0], r[1], x.at))
            extracted = extracted or ext
        elif m == 'putstatic':
            step1.append(('MUTABLE_STATIC', None, x.at) if meth.name != '<clinit>' else ('UNSUPPORTED_INSN', 'putstatic', x.at))
        elif m == 'ldc':
            if re.search(r'// (int|long) ', x.operand):
                pass
            elif re.search(r'// (float|double) ', x.operand):
                step1.append(('FLOAT', 'ldc', x.at))
            elif '// String ' in x.operand and nxt is not None and (
                    (normalize(nxt.mnem) == 'invokestatic' and parse_member(nxt.operand, c.name) in L29_TEXT) or
                    (normalize(nxt.mnem) == 'invokespecial' and (parse_member(nxt.operand, c.name) or ('', '', ''))[1:] == ('<init>', '(Ljava/lang/String;)V')
                     and (parse_member(nxt.operand, c.name)[0] in PREDEFINED or world.library_exception(parse_member(nxt.operand, c.name)[0])))):
                pass  # L29's text entry, and L35's second place
            else:
                step1.append(('UNSUPPORTED_INSN', 'ldc', x.at))
        elif m in ('instanceof', 'jsr', 'ret'):
            step1.append(('UNSUPPORTED_INSN', m, x.at))
        elif m in STEP3_SHAPES or m in TRANSLATED:
            pass
        else:
            undecided = 'instruction %s at %d is outside this derivation' % (m, x.at)
    reasons = list(step1)
    if not step1 and code:
        seen = reachable(meth)
        dead = [x for x in code if x.at not in seen]
        if dead:
            reasons.append(('UNSUPPORTED_INSN', normalize(dead[0].mnem), dead[0].at))
        elif any(normalize(x.mnem) in STEP3_SHAPES and not (normalize(x.mnem) == 'athrow' and x.at in throws_ok) for x in code):
            undecided = (undecided or '') + ' a step-3 shape in a method with no earlier reason'
    return reasons, calls, extracted, externals, undecided


def order_lifter(reasons):
    def key(r):
        return (0 if r.get('at') is None else 1, r.get('at') or 0, r['code'], (r.get('detail') or '').encode('utf-8'))
    out, seen = [], set()
    for r in sorted(reasons, key=key):
        k = (r['code'], r.get('detail'), r.get('at'))
        if k not in seen:
            seen.add(k)
            out.append(r)
    return out


def order_checker(reasons):
    def key(r):
        return (0 if r.get('line') is None else 1, r.get('line') or 0, r['code'], (r.get('detail') or '').encode('utf-8'))
    out, seen = [], set()
    for r in sorted(reasons, key=key):
        k = (r['code'], r.get('detail'), r.get('line'))
        if k not in seen:
            seen.add(k)
            out.append(r)
    return out


def reason(code, detail, at, meth):
    r = {'code': code}
    if detail:
        r['detail'] = detail
    if at is not None:
        r['at'] = at
        ln = meth.line_of(at)
        if ln is not None:
            r['line'] = ln
    return r


def document(world, entries, checker_pins):
    """7.1 with --closure, M*, then the checker's S*; returns ({id: record}, problems) with record = {'status', 'reasons',
    'callees', 'externals', 'extracted', 'cha', 'undecided', 'meth'}."""
    byid = {m.id: m for cl in world.classes.values() for m in cl.methods}
    run, todo, probs = {}, list(entries), []
    while todo:
        i = todo.pop()
        if i in run:
            continue
        m = byid.get(i)
        if m is None:
            probs.append('entry or callee %s is in no class of the build' % i)
            continue
        if not m.code:
            probs.append('%s has no code (an entry or callee without Code is not a record)' % i)
            continue
        reasons, calls, extracted, externals, und = derive(world, m)
        run[i] = {'meth': m, 'step': reasons, 'calls': calls, 'extracted': extracted, 'externals': externals, 'undecided': und}
        for cl in calls:
            if cl['analysed'] and cl['id'] in byid and not cl['id'].endswith('#<clinit>()V'):
                todo.append(cl['id'])
    # M*: the largest subset of S0 whose calls link to a callee in it (or to an admitted row, which made no call entry)
    mstar = {i for i, r in run.items() if not r['step'] and not r['undecided']}
    changed = True
    while changed:
        changed = False
        for i in sorted(mstar):
            for cl in run[i]['calls']:
                if cl['unresolved'] or not cl['analysed'] or not cl['linked'] or cl['id'] not in mstar:
                    mstar.discard(i)
                    changed = True
                    break
    out = {}
    for i, r in run.items():
        m = r['meth']
        rec = {'meth': m, 'undecided': r['undecided'], 'extracted': r['extracted'], 'externals': set(r['externals']),
               'callees': sorted({cl['id'] for cl in r['calls'] if cl['analysed'] and cl['id'] in run}, key=lambda s: s.encode('utf-8')),
               'cha': any(cl.get('cha') for cl in r['calls'])}
        if i in mstar:
            rec['status'] = 'LIFTED'
            rec['reasons'] = []
        else:
            rs = [reason(cd, d, a, m) for cd, d, a in r['step']]
            for cl in r['calls']:
                if cl['unresolved']:
                    rs.append(reason('UNRESOLVED_DISPATCH', None, cl['at'], m))
                elif not cl['analysed'] or not cl['linked'] or cl['id'] not in mstar:
                    rs.append(reason('UNKNOWN_EXTERNAL', cl['id'], cl['at'], m))
            rec['status'] = 'REFUSED'
            rec['reasons'] = order_lifter(rs)
        out[i] = rec
    # the checker (ownership.md section 8, "Callees"): S = lifted with no own reason; S* its largest closed subset
    lifted = {i for i, r in out.items() if r['status'] == 'LIFTED'}
    for i in checker_pins:
        if i in out and i not in lifted:
            probs.append('checker pin %s is not a lifted method of the derived document' % i)
    s = {i for i in lifted if i not in checker_pins}
    changed = True
    while changed:
        changed = False
        for i in sorted(s):
            if any(cl['analysed'] and cl['id'] not in s for cl in run[i]['calls']):
                s.discard(i)
                changed = True
    # its reasons (section 8 as decision "M6-T3b-F2" gives it): an ordinary method outside S has exactly its own reasons (the pins),
    # one of S outside S* exactly UNKNOWN_EXTERNAL at each call whose lifted callee is outside S*; a marker method (L40) has its own
    # case, which this tool does not derive: a lifted method of L40's descriptor form (javap -p shows no ACC_SYNTHETIC) is reported
    for i in lifted:
        rec = out[i]
        m = rec['meth']
        ps = split_params(m.desc)[0]
        if ps and ((m.name.endswith('$default') and 'static' in m.mods and ps[-1] == 'Ljava/lang/Object;')
                   or (m.name == '<init>' and ps[-1] == 'Lkotlin/jvm/internal/DefaultConstructorMarker;')):
            rec['undecided'] = rec['undecided'] or "a lifted method of L40's marker form (section 8's marker case)"
        if i in s:
            rec['status'] = 'ACCEPTED'
            continue
        if i in checker_pins:
            rs = [dict(x) for x in checker_pins[i]]
        else:
            rs = []
            for cl in run[i]['calls']:
                if cl['analysed'] and cl['id'] not in s:
                    r = {'code': 'UNKNOWN_EXTERNAL', 'detail': cl['id']}
                    ln = m.line_of(cl['at'])
                    if ln is not None:
                        r['line'] = ln
                    rs.append(r)
        rec['status'] = 'REJECTED_CHECKER'
        rec['reasons'] = order_checker(rs)
    # the accepted records' transitive words (section 8: extracted_constants, closed_world, externals over the callee closure)
    for i in s:
        seen, todo2 = set(), [i]
        while todo2:
            j = todo2.pop()
            if j in seen:
                continue
            seen.add(j)
            todo2.extend(out[j]['callees'])
        out[i]['t_externals'] = sorted(set().union(*[out[j]['externals'] for j in seen]), key=lambda x: x.encode('utf-8'))
        out[i]['t_extracted'] = any(out[j]['extracted'] for j in seen)
        out[i]['t_cha'] = any(out[j]['cha'] for j in seen)
    return out, probs


def compare(world, entries, manifest, ir, checker_pins, records, where):
    probs = []
    doc, p0 = document(world, entries, checker_pins)
    probs += ['%s: %s' % (where, p) for p in p0]
    man = {m['id']: m for m in manifest['methods']}
    irm = {m['id']: m for m in ir['methods']}
    if sorted(doc) != sorted(man) or sorted(doc) != sorted(irm):
        probs.append('%s: derived ids %s, manifest ids %s, IR ids %s' % (where, sorted(doc), sorted(man), sorted(irm)))
    for i in sorted(doc):
        d = doc[i]
        if d['undecided']:
            probs.append('%s %s: not derived: %s' % (where, i, d['undecided']))
            continue
        e, r = man.get(i), irm.get(i)
        if e is None or r is None:
            continue
        if d['status'] == 'REFUSED':
            if 'refused' not in r or r['refused'] != d['reasons']:
                probs.append('%s %s: derived refused %s, IR %s' % (where, i, json.dumps(d['reasons'], separators=(',', ':')), json.dumps(r.get('refused'), separators=(',', ':'))))
            if e.get('status') != 'REJECTED' or e.get('reasons') != d['reasons']:
                probs.append('%s %s: derived REJECTED %s, manifest %s %s' % (where, i, json.dumps(d['reasons'], separators=(',', ':')), e.get('status'), json.dumps(e.get('reasons'), separators=(',', ':'))))
            continue
        if 'refused' in r or 'body' not in r:
            probs.append('%s %s: derived lifted, the IR record is refused or has no body' % (where, i))
        if d['status'] == 'REJECTED_CHECKER':
            if e.get('status') != 'REJECTED' or e.get('reasons') != d['reasons']:
                probs.append('%s %s: derived REJECTED %s by the checker, manifest %s %s' % (where, i, json.dumps(d['reasons'], separators=(',', ':')), e.get('status'), json.dumps(e.get('reasons'), separators=(',', ':'))))
            continue
        if e.get('status') != 'ACCEPTED':
            probs.append('%s %s: derived ACCEPTED, manifest %s %s' % (where, i, e.get('status'), json.dumps(e.get('reasons'), separators=(',', ':'))))
            continue
        if e.get('callees') != d['callees']:
            probs.append('%s %s: derived callees %s, manifest %s' % (where, i, d['callees'], e.get('callees')))
        if e.get('externals') != d['t_externals']:
            probs.append('%s %s: derived externals %s, manifest %s' % (where, i, d['t_externals'], e.get('externals')))
        words = e.get('assumes', [])
        if ('extracted_constants' in words) != d['t_extracted']:
            probs.append('%s %s: extracted_constants derived %s, manifest %s' % (where, i, d['t_extracted'], words))
        if ('closed_world' in words) and not d['t_cha']:
            probs.append('%s %s: closed_world without a cha call in the closure (no leaf class in these builds): %s' % (where, i, words))
        pin = records.get(i)
        if pin is None:
            probs.append('%s %s: an accepted record that expected/records.tsv does not pin' % (where, i))
            continue
        got = {'reads': e.get('reads'), 'writes': e.get('writes'), 'returns': e.get('returns', {}).get('kind'),
               'updated': e.get('returns', {}).get('updated'), 'callees': e.get('callees'), 'externals': e.get('externals'),
               'assumes': e.get('assumes'), 'hazards': e.get('hazards')}
        for k, v in pin.items():
            if got.get(k) != v:
                probs.append('%s %s: %s is %s, pinned %s' % (where, i, k, got.get(k), v))
    for i in records:
        if i in irm and (i not in doc or doc[i]['status'] != 'ACCEPTED'):
            probs.append('%s %s: pinned as accepted, derived %s' % (where, i, doc.get(i, {}).get('status')))
    return probs, doc


def load_records(path):
    pins = {}
    for ln in open(path, encoding='utf-8'):
        ln = ln.rstrip('\n')
        if not ln or ln.startswith('#'):
            continue
        i, reads, writes, returns, updated, callees, externals, assumes, hazards = ln.split('\t')
        lst = lambda s, sep=',': [] if s == '-' else s.split(sep)
        pins[i] = {'reads': lst(reads), 'writes': lst(writes), 'returns': returns, 'updated': lst(updated), 'callees': lst(callees, '|'),
                   'externals': lst(externals, '|'), 'assumes': lst(assumes, '|'), 'hazards': lst(hazards)}
    return pins


def load_checker(path):
    pins = {}
    for ln in open(path, encoding='utf-8'):
        ln = ln.rstrip('\n')
        if not ln or ln.startswith('#'):
            continue
        i, rs = ln.split('\t')
        pins[i] = json.loads(rs)
    return pins


def entries_of(root, rel, compiler):
    """the judged ids, from the evidence golden (headers7.py checks them against the header's selectors)."""
    ev = json.load(open(os.path.join(root, 'tests', 'fixtures', 'expected', 'evidence', compiler, rel.rsplit('.', 1)[0] + '.evidence.json')))
    return [m['id'] for m in ev['methods']]


PLANTS = [
    ('an `at` moved by one in the manifest', 'manifest', lambda m: [r.__setitem__('at', r['at'] + 1) for e in m['methods'] for r in e.get('reasons', []) if 'at' in r][:1]),
    ('a line dropped from a lifter reason in the manifest', 'manifest', lambda m: [r.pop('line') for e in m['methods'] for r in e.get('reasons', []) if 'at' in r and 'line' in r][:1]),
    ('a line moved on a checker reason', 'manifest', lambda m: [r.__setitem__('line', r['line'] + 1) for e in m['methods'] for r in e.get('reasons', []) if 'at' not in r and 'line' in r][:1]),
    ('a reason dropped in the manifest', 'manifest', lambda m: [e['reasons'].pop() for e in m['methods'] if e.get('reasons')][:1]),
    ('the two reasons of a record swapped', 'manifest', lambda m: [e.__setitem__('reasons', e['reasons'][::-1]) for e in m['methods'] if len(e.get('reasons', [])) > 1][:1]),
    ('a detail respelled with slashes', 'manifest', lambda m: [r.__setitem__('detail', r['detail'].replace('.', '/', 1)) for e in m['methods'] for r in e.get('reasons', []) if r.get('code') == 'UNKNOWN_EXTERNAL'][:1]),
    ('a refused entry marked ACCEPTED', 'manifest', lambda m: [e.__setitem__('status', 'ACCEPTED') for e in m['methods'] if e['status'] == 'REJECTED'][:1]),
    ('an entry removed from the manifest', 'manifest', lambda m: m['methods'].pop()),
    ('an IR refused record\'s reasons emptied', 'ir', lambda d: [r.__setitem__('refused', []) for r in d['methods'] if 'refused' in r][:1]),
    ('an assumes word dropped from an accepted record', 'manifest', lambda m: [e['assumes'].pop(0) for e in m['methods'] if e['status'] == 'ACCEPTED' and len(e.get('assumes', [])) > 3][:1]),
    ('a callee dropped from an accepted record', 'manifest', lambda m: [e.__setitem__('callees', []) for e in m['methods'] if e.get('callees')][:1]),
]


def main():
    args = sys.argv[1:]
    root = os.path.abspath(args.pop(0))
    stdlib = None
    if '--stdlib' in args:
        k = args.index('--stdlib')
        stdlib = args[k + 1]
        del args[k:k + 2]
    if args and args[0] == '--probe':
        man_path, classdir, probes = args[1], args[2], args[3]
        manifest = json.load(open(man_path))
        world = World(load_classes(classdir), stdlib)
        man = {m['id']: m for m in manifest['methods']}
        n = 0
        derive_ids = []
        for ln in open(probes, encoding='utf-8'):
            ln = ln.rstrip('\n')
            if not ln or ln.startswith('#'):
                continue
            parts = ln.split('\t')
            i = parts[0]
            n += 1
            if i not in man:
                fail('probe %s is not in the manifest' % i)
                continue
            e = man[i]
            if parts[1] == 'derive':
                derive_ids.append(i)
                continue
            want_status, want = parts[1], parts[2]
            got = json.dumps(e.get('reasons'), separators=(',', ':')) if e.get('reasons') else '-'
            if e['status'] != want_status or got != want:
                fail('probe %s: manifest %s %s, pinned %s %s' % (i, e['status'], got, want_status, want))
            print('     %s: %s %s' % (i, e['status'], got))
        if derive_ids:
            doc, p0 = document(world, derive_ids, {})
            for p in p0:
                fail('probe: ' + p)
            for i in derive_ids:
                d = doc.get(i)
                e = man[i]
                if d is None or d['undecided']:
                    fail('probe %s: not derived: %s' % (i, d and d['undecided']))
                    continue
                want = 'ACCEPTED' if d['status'] in ('LIFTED', 'ACCEPTED') else 'REJECTED'
                if e['status'] != want or (want == 'REJECTED' and e.get('reasons') != d['reasons']):
                    fail('probe %s: derived %s %s, manifest %s %s' % (i, want, json.dumps(d['reasons'], separators=(',', ':')), e['status'], json.dumps(e.get('reasons'), separators=(',', ':'))))
                print('     %s: %s %s (derived)' % (i, e['status'], json.dumps(e.get('reasons'), separators=(',', ':')) if e.get('reasons') else '-'))
        if not fails:
            print('ok   %d probe methods as pinned' % n)
        return 1 if fails else 0
    built = checker = records = None
    plant = False
    fixtures = []
    while args:
        a = args.pop(0)
        if a == '--built':
            built = os.path.abspath(args.pop(0))
        elif a == '--plant':
            plant = True
        elif a == '--checker':
            checker = load_checker(args.pop(0))
        elif a == '--records':
            records = load_records(args.pop(0))
        else:
            fixtures.append(a)
    exp = os.path.join(root, 'tests', 'fixtures', 'expected')
    builds = methods = pinned = caught = 0
    seen_ids = set()
    for f in fixtures:
        rel = os.path.relpath(os.path.join(root, f), os.path.join(root, 'tests', 'fixtures'))
        stem = rel.rsplit('.', 1)[0]
        c = 'kotlinc'
        where = '%s %s' % (c, rel)
        manifest = json.load(open(os.path.join(exp, 'manifest', c, stem + '.manifest.json')))
        ir = json.load(open(os.path.join(exp, 'ir', c, stem + '.ir.json')))
        world = World(load_classes(os.path.join(built, c, stem)), stdlib)
        entries = entries_of(root, rel, c)
        probs, doc = compare(world, entries, manifest, ir, checker, records, where)
        builds += 1
        methods += len(manifest['methods'])
        pinned += sum(1 for i in records if i in doc)
        seen_ids |= set(doc)
        for p in probs:
            fail(p)
        if plant:
            for name, what, mut in PLANTS:
                m2, ir2 = copy.deepcopy(manifest), copy.deepcopy(ir)
                tgt = m2 if what == 'manifest' else ir2
                before = json.dumps(tgt, sort_keys=True)
                mut(tgt)
                if json.dumps(tgt, sort_keys=True) == before:
                    continue
                p2, _ = compare(world, entries, m2, ir2, checker, records, where)
                if p2:
                    caught += 1
                else:
                    fail('plant NOT caught (%s): %s' % (where, name))
    for i in list(records) + list(checker):
        if i not in seen_ids:
            fail('pin %s is in no derived document' % i)
    if not fails:
        print('ok   %d builds: %d method records derived from the class files and the texts equal the manifests\' and the IR\'s (%d accepted records pinned, %d checker pins)'
              % (builds, methods, pinned, len(checker)))
    if plant:
        print('ok   %d plants caught' % caught)
    return 1 if fails else 0


if __name__ == '__main__':
    sys.exit(main())

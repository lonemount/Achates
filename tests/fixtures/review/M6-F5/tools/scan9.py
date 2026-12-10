#!/usr/bin/env python3
"""scan9.py <root> --built <dir> --stdlib <jar> --checker <checker.tsv> --records <records.tsv> [--plant] <fixture>...
   scan9.py <root> --probe <manifest.json> <classdir> --stdlib <jar> <probes.txt>

The reviewer's own derivation of every method record of M6-F5's 24 group-none builds and, since M6-T1c's activation, UnsupNelDetail's
two (from review/M6-F2's scan8.py, itself from review/M6-F4's scan7.py), from `javap -c -p -s -l` of the class files and the texts,
never from the tool: docs/ir-spec.md section 7 (steps 1 and 2; step 3's type rows that these builds can reach, read from an analysis
of the verifier's types written here: the stack-entry row, the `aload` row, the `aaload`/`aastore` null rows, `if_acmp<cond>`'s
IDENTITY row, and L38's STATIC_ARRAY_WRITE flow; step 4), 7.1 (the run set with --closure, M*), 7.2 (E1's 35 rows; E2 items 1 to 3,
with item 3's analysis types and its second paragraph: a caller that step 1 or 2 refuses has no analysis, so its `arraycopy` never
links), L19, L29, L31 to L35, 2.6, and L38.1 to L38.5 (the whole initializer grammar of L38.3 with its count bound; the extraction of
L38.4 and the walk of 2.7 are tools/Batch9.java's, run on the JVM once for all the builds); and docs/ownership.md section 8's closure
S* over the checker's own reasons, which this tool does not derive: they are pinned by hand in --checker (one line per build and
method that the checker refuses on its own: compiler, fixture, id, reasons as JSON). Every other lifted method has no own reason by
the reviewer's reading (docs/reviews/M6-F5.md). For each document it derives the ids (the entries and 7.1's callees), each record's
status and its reasons (code, detail with V-RSN-1's replacement, at, line, in V-RSN-2's order; the checker's in section 7's order with
no `at`), and compares them with the manifest golden and the IR golden byte for byte as JSON values. The accepted records' reads,
writes, returns, callees, externals, assumes and hazards are compared with the hand pins of --records; callees, externals (5.2's
closure rows included) and the extracted_constants word are derived as well.
A shape this derivation does not cover is reported as FAIL `not derived`, never guessed.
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

# one JVM at a time, cheaply (the set runs beside the gate's pool)
JFLAGS = ['-J-XX:ActiveProcessorCount=1', '-J-XX:TieredStopAtLevel=1', '-J-XX:+UseSerialGC', '-J-XX:-UsePerfData', '-J-Dstdout.encoding=UTF-8']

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


def split_params_simple(desc):
    out, i = [], 1
    while desc[i] != ')':
        j = i
        while desc[j] == '[':
            j += 1
        if desc[j] == 'L':
            j = desc.index(';', j)
        out.append(desc[i:j + 1])
        i = j + 1
    return out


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
# 7.2, "The committed verdicts": 29 admitted; the six range fills are blocked (their callers stay UNKNOWN_EXTERNAL)
E1_ADMITTED = {r for r in E1 if not (r[1] == 'fill' and len(split_params_simple(r[2])) == 4)}
assert len(E1_ADMITTED) == 29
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
    out = subprocess.run(args, capture_output=True, text=True, encoding='utf-8')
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
        hm = re.match(r'^(.*?)\b(class|interface|enum)\s+([^\s<{]+)(?:<[^{]*?>)?(?:\s+extends\s+([^{]*?))?(?:\s+implements\s+([^{]*?))?(?:\s+permits\s+[^{]*?)?\s*\{$', ln)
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
            head = re.sub(r' throws .*$', '', ln.strip(' ').rstrip(';'))
            if desc.startswith('('):
                if head.startswith('static {}'):
                    name, mods = '<clinit>', {'static'}
                else:
                    before = head[:head.index('(')]
                    toks = [t for t in before.split(' ') if t]
                    name = re.sub(r'<.*>$', '', toks[-1])
                    simple = binary.rsplit('.', 1)[-1]
                    if name == binary or name == simple or name.endswith('.' + simple):
                        name = '<init>'
                    mods = set(toks[:-1])
                meth = Meth(cls, name, desc, mods)
                cls.methods.append(meth)
                section = None
            else:
                toks = [t for t in head.split(' ') if t]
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
    def __init__(self, classes, stdlib, batch=None):
        self.classes = classes  # slash name -> Cls (the analysed classes of the build)
        self.stdlib = stdlib
        self._platform = {}
        self.batch = batch  # tools/Batch9.java's reading of this build (L38.4, 2.7)
        self.records = {}  # (class, name, desc) -> 2.7's record of each extracted constant that a read here passed
        self.ext_keys = {}  # method id -> the keys of its getstatics that passed L38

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
    m = re.search(r'// (?:Interface)?Method "?([^\s".:]+)"?\."?([^:"]+)"?:(\(.*)$', operand)
    if m:
        return m.group(1), m.group(2), m.group(3)
    m = re.search(r'// (?:Interface)?Method "?([^:".]+)"?:(\(.*)$', operand)
    if m:
        return default_owner, m.group(1), m.group(2)
    return None


def parse_field(operand, default_owner):
    m = re.search(r'// Field "?([^\s".:]+)"?\.([^:.]+):(.+)$', operand)
    if m:
        return m.group(1), m.group(2), m.group(3)
    m = re.search(r'// Field ([^:./]+):(.+)$', operand)
    if m:
        return default_owner, m.group(1), m.group(2)
    return None


def parse_classref(operand):
    m = re.search(r'// class "?([^\s"]+)"?$', operand)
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


ALLOWED_RE = re.compile(r'^\[{0,255}[ZBSCIJ]$')  # 2.7's types
CLINIT_OPS = set('iconst lconst bipush sipush iload lload aload istore lstore astore iinc pop pop2 dup dup_x1 dup_x2 dup2 dup2_x1 '
                 'dup2_x2 swap iadd ladd isub lsub imul lmul idiv ldiv irem lrem ineg lneg ishl lshl ishr lshr iushr lushr iand land '
                 'ior lor ixor lxor lcmp i2l l2i i2b i2c i2s iaload laload baload caload saload iastore lastore bastore castore sastore '
                 'aaload aastore arraylength return'.split())
CONST_PUSH = re.compile(r'^(iconst_(m1|[0-5])|bipush|sipush|ldc|ldc_w)$')
N_BOUND = 1024


def const_value(x):
    """the int that an integer constant push of L38.3 pushes, or None."""
    m = x.mnem
    if m.startswith('iconst_'):
        return -1 if m.endswith('m1') else int(m[-1])
    if m in ('bipush', 'sipush'):
        return int(x.operand.split()[0])
    if m in ('ldc', 'ldc_w'):
        mm = re.search(r'// int (-?\d+)$', x.operand)
        return int(mm.group(1)) if mm else None
    return None


def clinit_grammar(D):
    """L38.3 over every method of D named <clinit> (no companion production occurs in these builds; one is FAIL `not derived`):
    None when the grammar and the count bound hold, else the clause that fails (a reason CLINIT_SIDE_EFFECT)."""
    total = 0
    for m in D.methods:
        if m.name != '<clinit>':
            continue
        if not m.code:
            return 'an initializer without code'
        if m.handlers:
            return 'an exception handler'
        targets = {t for y in m.code for t in y.targets}
        for k, y in enumerate(m.code):
            mn = normalize(y.mnem)
            if y.mnem == 'wide' or y.operand.startswith('wide'):
                return 'wide at %d' % y.at
            if y.targets:
                if any(t <= y.at for t in y.targets):
                    return 'a branch that is not forward at %d' % y.at
                if not (mn.startswith('if') or mn in ('goto', 'tableswitch', 'lookupswitch')):
                    return '%s at %d' % (mn, y.at)
                continue
            if mn in CLINIT_OPS:
                continue
            if mn == 'ldc':
                if re.search(r'// (int|long) ', y.operand):
                    continue
                return 'ldc of another constant at %d' % y.at
            if mn in ('getstatic', 'putstatic'):
                f = parse_field(y.operand, D.name)
                g = D.fields.get(f[1]) if f else None
                if f and f[0] == D.name and g and g[0] == f[2] and {'static', 'final'} <= g[1] and ALLOWED_RE.match(g[0]):
                    continue
                return '%s of %s at %d' % (mn, f, y.at)
            if mn in ('newarray', 'anewarray', 'multianewarray'):
                if mn == 'newarray':
                    if y.operand.split()[0] not in ('boolean', 'byte', 'short', 'char', 'int', 'long'):
                        return 'newarray %s at %d' % (y.operand, y.at)
                    kdim = 1
                else:
                    cl = parse_classref(y.operand)
                    arr = '[' + cl if mn == 'anewarray' and cl.startswith('[') else cl if mn == 'multianewarray' else None
                    if arr is None or not ALLOWED_RE.match(arr):
                        return '%s of %s at %d' % (mn, cl, y.at)
                    kdim = 1 if mn == 'anewarray' else int(y.operand.split()[-1]) if y.operand.split()[-1].isdigit() else None
                    if kdim is None:
                        mm = re.search(r'#\d+,\s*(\d+)', y.operand)
                        kdim = int(mm.group(1)) if mm else None
                    if kdim is None:
                        return 'the dimensions of multianewarray at %d' % y.at
                if y.at in targets:
                    return 'an allocation that is a branch target at %d' % y.at
                counts = []
                for j in range(kdim):
                    q = k - kdim + j
                    if q < 0 or const_value(m.code[q]) is None or (j > 0 and m.code[q].at in targets):
                        return 'the counts of the allocation at %d' % y.at
                    counts.append(const_value(m.code[q]))
                if any(c < 0 for c in counts):
                    return 'a negative count at %d' % y.at
                prod, cnt = 1, 0
                for c in counts:
                    prod *= c
                    cnt += prod
                total += cnt
                continue
            if mn in ('new', 'invokespecial', 'aconst_null', 'putstatic'):
                raise NotDerivedHere('a companion production or another object in <clinit> of %s at %d' % (D.name, y.at))
            return '%s at %d' % (mn, y.at)
    if total > N_BOUND:
        return 'the count bound (%d)' % total
    return None


class NotDerivedHere(Exception):
    pass


def static_read(world, meth, x, fld):
    """L38.1 to L38.5 for one getstatic: (reasons [(code, detail)], extracted: bool, undecided or None)."""
    owner, name, desc = fld
    D = world.classes.get(owner)
    if D is None:
        return [('UNSUPPORTED_INSN', 'getstatic')], False, None  # L38.1: an owner that is not analysed
    F = D.fields.get(name)
    if F is None or F[0] != desc:
        return [('UNSUPPORTED_INSN', 'getstatic')], False, None  # declared in owner itself, name and descriptor
    mods = F[1]
    # L19's strict access, (b) and (c), with F for the method: the class, then the member; no nestmate
    same_pkg = owner.rsplit('/', 1)[0] == meth.cls.name.rsplit('/', 1)[0] if '/' in owner or '/' in meth.cls.name else True
    if 'public' not in D.mods and not same_pkg:
        return [('UNSUPPORTED_INSN', 'getstatic')], False, None
    if 'private' in mods and owner != meth.cls.name:
        return [('UNSUPPORTED_INSN', 'getstatic')], False, None
    if not mods & {'private', 'public', 'protected'} and not same_pkg:
        return [('UNSUPPORTED_INSN', 'getstatic')], False, None
    if 'protected' in mods and not same_pkg:
        return [('UNSUPPORTED_INSN', 'getstatic')], False, None
    # L38.2: static and final, the type, the class clauses, the writer scan
    if not {'static', 'final'} <= mods:
        return [('MUTABLE_STATIC', None)], False, None
    leaf = desc.lstrip('[')
    if leaf in ('F', 'D'):
        return [('FLOAT', desc)], False, None
    if not ALLOWED_RE.match(desc):
        return [('UNSUPPORTED_TYPE', desc)], False, None
    if D.kind != 'class' or D.super != 'java/lang/Object' or D.interfaces:
        return [('CLINIT_SIDE_EFFECT', None)], False, None
    for m in D.methods:
        if m.name != '<clinit>':
            for y in m.code:
                if normalize(y.mnem) == 'putstatic':
                    f2 = parse_field(y.operand, D.name)
                    if f2 and f2[1] == name and f2[2] == desc:
                        return [('MUTABLE_STATIC', None)], False, None
    try:
        bad = clinit_grammar(D)
    except NotDerivedHere as e:
        return [], False, str(e)
    if bad:
        return [('CLINIT_SIDE_EFFECT', None)], False, None
    # L38.4: the version refusal before anything is defined, then the JVM (tools/Batch9.java)
    if D.major == 50:
        return [('VERIFIER_CHOICE', None)], False, None
    b = world.batch
    if b is None:
        return [], False, 'no Batch9 reading for this build'
    if ('class', owner) in b:
        return [('CLINIT_SIDE_EFFECT', None)], False, None
    got = b.get(('field', owner, name, desc))
    if got is None:
        return [], False, 'Batch9 did not read %s.%s:%s' % (owner, name, desc)
    reasons, record = got
    if reasons:
        return [(r, None) for r in reasons], False, None
    world.records[(owner.replace('/', '.'), name, desc)] = record
    return [], True, None


def analyze(world, meth):
    """L12's analysis of the verifier's types, the part these methods need: a forward pass to a fixpoint over the method's
    instructions. A value is (type, static) with type one of 'I', 'J', 'T' (top), 'N' (null), an array or class descriptor, or
    'O' (another reference: the merge of two different references, which the verifier holds as java/lang/Object), and static
    true when it derives from a getstatic (L38's flow). Returns ({at: (locals, stack)} before each instruction, leaders, problem)."""
    code = meth.code
    if not code:
        return {}, set(), None
    idx = {x.at: k for k, x in enumerate(code)}
    params, _ = split_params(meth.desc)
    loc = [] if 'static' in meth.mods else [('L%s;' % meth.cls.name, False)]
    for p in params:
        t = 'I' if p in 'ZBSCI' else p
        loc.append((t, False))
        if p in ('J', 'D'):
            loc.append(('T', False))
    leaders = {0} | {t for x in code for t in x.targets}
    for k, x in enumerate(code):
        mn = normalize(x.mnem)
        if (x.targets or mn in ('goto', 'ireturn', 'lreturn', 'areturn', 'return', 'athrow')) and k + 1 < len(code):
            leaders.add(code[k + 1].at)
    leaders |= set(meth.handlers)

    def merge_v(a, b):
        if a == b:
            return a
        (ta, sa), (tb, sb) = a, b
        st = sa or sb
        if ta == tb:
            return (ta, st)
        refs = ta not in ('I', 'J', 'T') and tb not in ('I', 'J', 'T')
        if not refs:
            return ('T', False)
        if ta == 'N':
            return (tb, st)
        if tb == 'N':
            return (ta, st)
        if ta.startswith('[[') and tb.startswith('[[') or ta.startswith('[L') or tb.startswith('[L'):
            raise NotDerivedHere('a merge of %s and %s' % (ta, tb))
        return ('O', st)

    def merge(f, g):
        (la, sa), (lb, sb) = f, g
        if len(sa) != len(sb):
            raise NotDerivedHere('stack heights differ at a join')
        n = max(len(la), len(lb))
        la = la + [('T', False)] * (n - len(la))
        lb = lb + [('T', False)] * (n - len(lb))
        return ([merge_v(a, b) for a, b in zip(la, lb)], [merge_v(a, b) for a, b in zip(sa, sb)])

    def ty(desc):
        return 'I' if desc in ('Z', 'B', 'S', 'C', 'I') else desc

    frames = {0: (loc, [])}
    todo = [0]
    while todo:
        at = todo.pop(0)
        k = idx[at]
        x = code[k]
        lo, st = list(frames[at][0]), list(frames[at][1])
        mn = normalize(x.mnem)
        op = x.operand

        def slot():
            return int(x.mnem.split('_')[1]) if '_' in x.mnem and x.mnem.split('_')[1].isdigit() else int(op.split()[0])

        def setl(n, v):
            while len(lo) <= n:
                lo.append(('T', False))
            lo[n] = v

        succ = [code[k + 1].at] if k + 1 < len(code) else []
        if mn == 'nop':
            pass
        elif mn == 'aconst_null':
            st.append(('N', False))
        elif mn in ('iconst', 'bipush', 'sipush'):
            st.append(('I', False))
        elif mn == 'lconst':
            st.append(('J', False))
        elif mn == 'ldc':
            if '// int ' in op:
                st.append(('I', False))
            elif '// long ' in op:
                st.append(('J', False))
            elif '// String ' in op:
                st.append(('Ljava/lang/String;', False))
            else:
                raise NotDerivedHere('ldc %s' % op)
        elif mn in ('iload', 'lload', 'aload'):
            st.append(lo[slot()])
        elif mn in ('istore', 'lstore', 'astore'):
            n = slot()
            setl(n, st.pop())
            if mn == 'lstore':
                setl(n + 1, ('T', False))
        elif mn in ('iaload', 'baload', 'caload', 'saload', 'laload', 'aaload'):
            st.pop()
            arr = st.pop()
            if mn == 'aaload':
                st.append((arr[0][1:] if arr[0].startswith('[') else 'N' if arr[0] == 'N' else 'T', arr[1]))
            else:
                st.append(('J' if mn == 'laload' else 'I', False))
        elif mn in ('iastore', 'lastore', 'bastore', 'castore', 'sastore', 'aastore'):
            st.pop(); st.pop(); st.pop()
        elif mn == 'arraylength':
            st.pop()
            st.append(('I', False))
        elif mn in ('iadd', 'isub', 'imul', 'idiv', 'irem', 'iand', 'ior', 'ixor', 'ishl', 'ishr', 'iushr', 'lcmp'):
            st.pop(); st.pop()
            st.append(('I', False))
        elif mn in ('ladd', 'lsub', 'lmul', 'ldiv', 'lrem', 'land', 'lor', 'lxor', 'lshl', 'lshr', 'lushr'):
            st.pop(); st.pop()
            st.append(('J', False))
        elif mn in ('ineg', 'i2b', 'i2c', 'i2s'):
            st.pop()
            st.append(('I', False))
        elif mn == 'lneg':
            pass
        elif mn == 'i2l':
            st.pop()
            st.append(('J', False))
        elif mn == 'l2i':
            st.pop()
            st.append(('I', False))
        elif mn == 'iinc':
            pass
        elif mn in ('ifeq', 'ifne', 'iflt', 'ifge', 'ifgt', 'ifle', 'ifnull', 'ifnonnull'):
            st.pop()
            succ += x.targets
        elif mn.startswith('if_'):
            st.pop(); st.pop()
            succ += x.targets
        elif mn == 'goto':
            succ = list(x.targets)
        elif mn in ('ireturn', 'lreturn', 'areturn', 'return', 'athrow'):
            succ = []
        elif mn in ('invokestatic', 'invokevirtual', 'invokespecial', 'invokeinterface'):
            owner, name, desc = parse_member(op, meth.cls.name)
            ps, r = split_params(desc)
            for _ in ps:
                st.pop()
            if mn != 'invokestatic':
                st.pop()
            if r != 'V':
                st.append((ty(r), False))
        elif mn == 'getstatic':
            f = parse_field(op, meth.cls.name)
            st.append((ty(f[2]), not f[2].lstrip('[') == f[2]))
        elif mn == 'putstatic':
            st.pop()
        elif mn == 'newarray':
            st.pop()
            st.append(('[' + {'boolean': 'Z', 'byte': 'B', 'char': 'C', 'short': 'S', 'int': 'I', 'long': 'J'}[op.split()[0]], False))
        elif mn == 'dup':
            st.append(st[-1])
        elif mn == 'pop':
            st.pop()
        else:
            raise NotDerivedHere('instruction %s at %d in the analysis' % (mn, x.at))
        for t in succ:
            new = (lo, st)
            if t not in frames:
                frames[t] = new
                todo.append(t)
            else:
                m2 = merge(frames[t], new)
                if m2 != frames[t]:
                    frames[t] = m2
                    todo.append(t)
    return frames, leaders, None


def step3(world, meth):
    """section 7, step 3: the type rows that these builds can reach, and L38's STATIC_ARRAY_WRITE, from analyze(); with the
    analysis types at each `arraycopy` for E2 item 3: (reasons [(code, detail, at)], {at of invokestatic: (src type, dst type)})."""
    frames, leaders, _ = analyze(world, meth)
    out = []
    copies = {}
    for x in meth.code:
        if x.at not in frames:
            continue  # unreachable: step 2 has refused the method already
        lo, st = frames[x.at]
        mn = normalize(x.mnem)
        if x.at in leaders and any(t not in ('I', 'J', 'N') and not t.startswith('[') and not (t.startswith('L') and world.is_object_class(t[1:-1])) for t, _ in st):
            out.append(('UNSUPPORTED_INSN', mn, x.at))  # the stack-entry row (L15)
        if mn == 'aload':
            n = int(x.mnem.split('_')[1]) if '_' in x.mnem else int(x.operand.split()[0])
            t = lo[n][0]
            if t == 'O' or (t.startswith('L') and not world.is_object_class(t[1:-1])):
                out.append(('UNSUPPORTED_INSN', 'aload', x.at))  # the aload row (L22)
        if mn in ('aaload', 'aastore'):
            arr = st[-2] if mn == 'aaload' else st[-3]
            if arr[0] == 'N':
                out.append(('UNSUPPORTED_INSN', mn, x.at))
        if mn in ('if_acmpeq', 'if_acmpne') and st[-1][0] != 'N' and st[-2][0] != 'N':
            out.append(('IDENTITY', None, x.at))
        if mn in ('iastore', 'lastore', 'bastore', 'castore', 'sastore', 'aastore') and st[-3][1]:
            out.append(('STATIC_ARRAY_WRITE', None, x.at))
        if mn in ('checkcast', 'athrow', 'putfield', 'getfield', 'new'):
            raise NotDerivedHere('%s at %d (a step-3 shape outside this derivation)' % (mn, x.at))
        if mn == 'invokestatic' and parse_member(x.operand, meth.cls.name) == ('java/lang/System', 'arraycopy', '(Ljava/lang/Object;ILjava/lang/Object;II)V'):
            copies[x.at] = (st[-5][0], st[-3][0])
    return out, copies


PRIM_ARRAYS = ('[I', '[J', '[B', '[S', '[C', '[Z')


def e2_copy_links(src, dst):
    """E2 item 3: both operands one analysis type of the six, a known null taking the other's; else no link."""
    if src == 'N' and dst == 'N':
        return False
    if src == 'N':
        src = dst
    if dst == 'N':
        dst = src
    return src == dst and src in PRIM_ARRAYS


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
    copies = []  # the arraycopy calls, linked or not by E2 item 3 after step 3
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
                jid = '%s#%s%s' % (owner.replace('/', '.'), name, desc)
                if (owner, name, desc) not in E1_ADMITTED:  # 7.2's committed verdicts: the six range fills are blocked
                    calls.append({'id': jid, 'at': x.at, 'analysed': False, 'linked': False, 'unresolved': False})
                    continue
                if name == 'fill' and desc[2] in 'ZBSC':
                    undecided = 'E2 item 2 for a narrow fill at %d (not derived here)' % x.at
                    continue
                if name == 'arraycopy':  # E2 item 3: decided after step 3, from its analysis (none for a step-1 or step-2 refusal)
                    copies.append({'id': jid, 'at': x.at, 'analysed': False, 'linked': False, 'unresolved': False})
                    continue
                externals.add(jid)  # E2: a linked admitted row, no record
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
            else:
                step1.append(('UNSUPPORTED_INSN', 'new', x.at))
        elif m in ('getfield', 'putfield'):
            fld = parse_field(x.operand, c.name)
            r = world.field_ok(fld[0], fld[1], fld[2], c, m == 'putfield', meth.name == '<init>')
            if r:
                step1.append((r[0], r[1], x.at))
        elif m == 'getstatic':
            rs, ext, und = static_read(world, meth, x, parse_field(x.operand, c.name))
            if und:
                undecided = und
            for r in rs:
                step1.append((r[0], r[1], x.at))
            extracted = extracted or ext
            if ext:
                f3 = parse_field(x.operand, c.name)
                world.ext_keys.setdefault(meth.id, set()).add((f3[0].replace('/', '.'), f3[1], f3[2]))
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
                     and parse_member(nxt.operand, c.name)[0] in PREDEFINED)):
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
    types = None
    if not step1 and code:
        seen = reachable(meth)
        dead = [x for x in code if x.at not in seen]
        if dead:
            reasons.append(('UNSUPPORTED_INSN', normalize(dead[0].mnem), dead[0].at))
        elif not undecided:
            try:
                rows, types = step3(world, meth)
                reasons += rows
            except NotDerivedHere as e:
                undecided = str(e)
    for cp in copies:
        # E2 item 3: only a caller that steps 1 and 2 let through has the analysis; with it, the operands' types decide
        if types is not None and cp['at'] in types and e2_copy_links(*types[cp['at']]):
            externals.add(cp['id'])
        else:
            calls.append(cp)
    if extracted and code:
        pass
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


def sanitize(d):
    """V-RSN-1 (docs/ir-spec.md section 7): each control character, U+0000 to U+001F and U+007F to U+009F, is U+FFFD."""
    return ''.join('\ufffd' if ord(ch) <= 0x1f or 0x7f <= ord(ch) <= 0x9f else ch for ch in d)


def reason(code, detail, at, meth):
    r = {'code': code}
    if detail:
        r['detail'] = sanitize(detail)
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
    for i in lifted:
        rec = out[i]
        if i in s:
            rec['status'] = 'ACCEPTED'
            continue
        rs = [dict(x) for x in checker_pins.get(i, [])]
        for cl in run[i]['calls']:
            if cl['analysed'] and cl['id'] not in s:
                r = {'code': 'UNKNOWN_EXTERNAL', 'detail': sanitize(cl['id'])}  # ownership.md 7: the lifter's spelling
                ln = rec['meth'].line_of(cl['at'])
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
    # 2.7: `constants` is exactly the records of the keys that a lifted method reads, sorted by the UTF-8 bytes of the three
    # components, each the record the JVM's walk gives (tools/Batch9.java); refused methods contribute none
    keys = set()
    for i, d in doc.items():
        if d['status'] in ('LIFTED', 'ACCEPTED', 'REJECTED_CHECKER'):
            keys |= world.ext_keys.get(i, set())
    want_c = [world.records[k] for k in sorted(keys, key=lambda k: tuple(x.encode('utf-8') for x in k))]
    if ir.get('constants', []) != want_c or (not want_c and 'constants' in ir):
        probs.append('%s: IR constants %s, derived %s' % (where, json.dumps(ir.get('constants'), separators=(',', ':'))[:300], json.dumps(want_c, separators=(',', ':'))[:300]))
    for i in records:
        if i in irm and (i not in doc or doc[i]['status'] != 'ACCEPTED'):
            probs.append('%s %s: pinned as accepted, derived %s' % (where, i, doc.get(i, {}).get('status')))
    return probs, doc


def run_batch(here, dirs):
    """tools/Batch9.java once over the builds: {dir: {('field', owner, name, desc): (reasons, record), ('class', owner): why}}."""
    out = subprocess.run(['java', '-XX:ActiveProcessorCount=1', '-XX:TieredStopAtLevel=1', '-XX:+UseSerialGC', '-XX:-UsePerfData',
                          '-Dstdout.encoding=UTF-8', os.path.join(here, 'Batch9.java')] + dirs, capture_output=True, text=True, encoding='utf-8')
    if out.returncode != 0:
        raise SystemExit('Batch9.java failed: %s' % out.stderr.strip()[:400])
    res, cur = {}, None
    for ln in out.stdout.split('\n'):
        if ln.startswith('build '):
            cur = res.setdefault(ln[len('build '):], {})
        elif ln.startswith('field '):
            m = re.match(r'^field (\S+) (\S+) (\S+) reasons=(\S+) record=(.*)$', ln)
            owner, name, desc = m.group(1).replace('.', '/'), m.group(2), m.group(3)
            cur[('field', owner, name, desc)] = ([] if m.group(4) == '-' else m.group(4).split(','), None if m.group(5) == '-' else json.loads(m.group(5)))
        elif ln.startswith('class '):
            parts = ln.split(' ')
            cur[('class', parts[1].replace('.', '/'))] = ' '.join(parts[2:])
    return res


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
    """{(compiler, fixture path relative to tests/fixtures): {id: reasons}}"""
    pins = {}
    for ln in open(path, encoding='utf-8'):
        ln = ln.rstrip('\n')
        if not ln or ln.startswith('#'):
            continue
        c, rel, i, rs = ln.split('\t')
        pins.setdefault((c, rel), {})[i] = json.loads(rs)
    return pins


def compilers_of(path):
    for ln in open(path, encoding='utf-8'):
        if not ln.startswith('//'):
            break
        if ln.startswith('// compilers: '):
            return [c.strip() for c in ln[len('// compilers: '):].split(',')]
    raise SystemExit('no compilers line in %s' % path)


def entries_of(root, rel, compiler):
    """the judged ids, from the evidence golden (headers7.py checks them against the header's selectors)."""
    ev = json.load(open(os.path.join(root, 'tests', 'fixtures', 'expected', 'evidence', compiler, rel.rsplit('.', 1)[0] + '.evidence.json'), encoding='utf-8'))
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
    # M6-F5's own: constants, E2's link, the closure rows, V-RSN-1, the words
    ('a constant element changed in the IR', 'ir', lambda d: [a.__setitem__('elements', ['9'] + a['elements'][1:]) for k in d.get('constants', []) for a in k.get('arrays', []) if a['elements'] and isinstance(a['elements'][0], str)][:1]),
    ('the IR constants dropped', 'ir', lambda d: d.pop('constants', None)),
    ('a constant record for a refused read added', 'ir', lambda d: d.setdefault('constants', []).append({'class': 'spec.StaticBatchMix', 'name': 'PUB', 'type': '[I', 'root': 0, 'arrays': [{'id': 0, 'type': '[I', 'elements': ['4', '5', '6']}]}) if any('refused' in r and 'readPub' in r['id'] for r in d['methods']) else None),
    ('the two constant records swapped', 'ir', lambda d: d.__setitem__('constants', d['constants'][::-1]) if len(d.get('constants', [])) > 1 else None),
    ("copyOf's closure rows dropped from externals", 'manifest', lambda m: [e.__setitem__('externals', [x for x in e['externals'] if 'copyOf' in x or ('min' not in x and 'arraycopy' not in x)]) for e in m['methods'] if any('copyOf' in x for x in e.get('externals', []))][:1]),
    ('extracted_constants dropped from an accepted record', 'manifest', lambda m: [e['assumes'].remove('extracted_constants') for e in m['methods'] if 'extracted_constants' in e.get('assumes', [])][:1]),
    ('extracted_constants added to a record that reads no static', 'manifest', lambda m: [e['assumes'].insert(e['assumes'].index('clinit_ok') + 1, 'extracted_constants') for e in m['methods'] if e['status'] == 'ACCEPTED' and 'extracted_constants' not in e['assumes']][:1]),
    ('the U+FFFD of a detail written as the raw U+0085', 'manifest', lambda m: [r.__setitem__('detail', r['detail'].replace('\ufffd', '\x85')) for e in m['methods'] for r in e.get('reasons', []) if '\ufffd' in r.get('detail', '')][:1]),
    ("an arraycopy's UNKNOWN_EXTERNAL dropped from a step-1 caller", 'manifest', lambda m: [e.__setitem__('reasons', [r for r in e['reasons'] if r['code'] != 'UNKNOWN_EXTERNAL']) for e in m['methods'] if any(r['code'] == 'MONITOR' for r in e.get('reasons', []))][:1]),
    ("an UNKNOWN_EXTERNAL added to the linked copy of mergeLinked", 'manifest', lambda m: [e['reasons'].insert(1, {'code': 'UNKNOWN_EXTERNAL', 'detail': 'java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V', 'at': e['reasons'][0]['at'] + 8}) for e in m['methods'] if 'mergeLinked' in e['id']][:1]),
    ('NULL_ELEMENTS dropped from readMix', 'manifest', lambda m: [e.__setitem__('reasons', e['reasons'][:1]) for e in m['methods'] if 'readMix' in e['id']][:1]),
    ('a hazard added', 'manifest', lambda m: [e.__setitem__('hazards', ['shift']) for e in m['methods'] if e['status'] == 'ACCEPTED' and not e['hazards']][:1]),
    ('the shift hazard of mix dropped', 'manifest', lambda m: [e.__setitem__('hazards', []) for e in m['methods'] if e.get('hazards') == ['shift']][:1]),
    ('a write dropped from a written parameter', 'manifest', lambda m: [(e.__setitem__('writes', []), e['returns'].__setitem__('updated', [])) for e in m['methods'] if e.get('writes')][:1]),
    ('a checker STATIC_ARRAY_WRITE given an at', 'manifest', lambda m: [r.__setitem__('at', 0) for e in m['methods'] for r in e.get('reasons', []) if r['code'] == 'STATIC_ARRAY_WRITE'][:1]),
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
        manifest = json.load(open(man_path, encoding='utf-8'))
        world = World(load_classes(classdir), stdlib, run_batch(os.path.dirname(os.path.abspath(__file__)), [classdir])[classdir])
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
            got = json.dumps(e.get('reasons'), separators=(',', ':'), ensure_ascii=False) if e.get('reasons') else '-'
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
    used_pins = set()
    here = os.path.dirname(os.path.abspath(__file__))
    dirs = []
    for f in fixtures:
        rel = os.path.relpath(os.path.join(root, f), os.path.join(root, 'tests', 'fixtures'))
        for c in compilers_of(os.path.join(root, f)):
            dirs.append(os.path.join(built, c, rel.rsplit('.', 1)[0]))
    batches = run_batch(here, dirs)
    for f in fixtures:
        rel = os.path.relpath(os.path.join(root, f), os.path.join(root, 'tests', 'fixtures'))
        stem = rel.rsplit('.', 1)[0]
        for c in compilers_of(os.path.join(root, f)):
            where = '%s %s' % (c, rel)
            manifest = json.load(open(os.path.join(exp, 'manifest', c, stem + '.manifest.json'), encoding='utf-8'))
            ir = json.load(open(os.path.join(exp, 'ir', c, stem + '.ir.json'), encoding='utf-8'))
            world = World(load_classes(os.path.join(built, c, stem)), stdlib, batches[os.path.join(built, c, stem)])
            entries = entries_of(root, rel, c)
            pins = checker.get((c, rel), {})
            used_pins.add((c, rel))
            probs, doc = compare(world, entries, manifest, ir, pins, records, where)
            builds += 1
            methods += len(manifest['methods'])
            pinned += sum(1 for i in records if i in doc)
            for i in pins:
                if i not in doc:
                    fail('checker pin %s %s %s is in no derived document' % (c, rel, i))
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
                    p2, _ = compare(world, entries, m2, ir2, pins, records, where)
                    if p2:
                        caught += 1
                    else:
                        fail('plant NOT caught (%s): %s' % (where, name))
    for k in checker:
        if k not in used_pins:
            fail('checker pins of %s %s, a build this run did not judge' % k)
    for i in list(records):
        if i not in seen_ids:
            fail('pin %s is in no derived document' % i)
    if not fails:
        print('ok   %d builds: %d method records derived from the class files and the texts equal the manifests\' and the IR\'s (%d accepted records pinned, %d checker pins)'
              % (builds, methods, pinned, sum(len(v) for v in checker.values())))
    if plant:
        print('ok   %d plants caught' % caught)
    return 1 if fails else 0


if __name__ == '__main__':
    sys.exit(main())

#!/usr/bin/env python3
"""scan6.py <root> --built <dir> [--plant] [--records <records.tsv>] [--calls <calls.txt>] <fixture>...
   scan6.py <root> --probe <manifest.json> <classdir> <probes.txt>

The reviewer's own derivation of what docs/ir-spec.md section 7 (steps 1, 2 and 4, with 7.1's closure), L19, L29, L31 to
L33 and 2.6 give for the class files of M6-F1's builds, read with `javap -c -p -s -l` and nothing of the tool. For each
document it derives the set of method ids (the entries and 7.1's callees, in 2.1's order), and for each method the refused
record's reasons (code, detail, at, line, in section 7's order) or that steps 1, 2 and 4 give none; then compares them with
the manifest golden. A shape this derivation does not cover (a step-3 type row that could fire, an admitted JDK row, a
virtual call into an analysed hierarchy, a multianewarray, a getstatic) is reported as FAIL `not derived`, never guessed.
The accepted records (reads, writes, returns, callees, assumes) are compared with the hand pins of --records, and the
call order of the named-argument methods in the IR and Lean goldens with the pins of --calls.
--plant mutates a manifest in memory and reports whether the comparison caught it.
--probe compares one manifest of the CLI (a scratch root) with the expectations of probes.txt.
"""
import json
import os
import re
import subprocess
import sys

fails = []


def fail(msg):
    fails.append(msg)
    print('FAIL ' + msg)


PREDEFINED = {'java/lang/Throwable', 'java/lang/Exception', 'java/lang/RuntimeException', 'java/lang/NullPointerException',
              'java/lang/ArithmeticException', 'java/lang/IndexOutOfBoundsException', 'java/lang/ArrayIndexOutOfBoundsException',
              'java/lang/NegativeArraySizeException', 'java/lang/ArrayStoreException', 'java/lang/IllegalArgumentException',
              'java/lang/IllegalStateException', 'java/lang/UnsupportedOperationException'}
# L29: the Kotlin tests for null that become check.nonnull (no callee, no reason)
L29 = {('kotlin/jvm/internal/Intrinsics', 'checkNotNullParameter', '(Ljava/lang/Object;Ljava/lang/String;)V'),
       ('kotlin/jvm/internal/Intrinsics', 'checkNotNull', '(Ljava/lang/Object;)V'),
       ('kotlin/jvm/internal/Intrinsics', 'checkNotNullExpressionValue', '(Ljava/lang/Object;Ljava/lang/String;)V'),
       ('kotlin/jvm/internal/Intrinsics', 'checkNotNull', '(Ljava/lang/Object;Ljava/lang/String;)V')}
# 7.2: the admitted JDK rows; a call of one is not derived here (none of M6-F1's files has one)
E2_OWNERS = {('java/lang/System', 'arraycopy'), ('java/lang/Math', 'abs'), ('java/lang/Math', 'min'), ('java/lang/Math', 'max'),
             ('java/lang/Integer', 'numberOfLeadingZeros'), ('java/lang/Integer', 'numberOfTrailingZeros'), ('java/lang/Integer', 'bitCount'),
             ('java/lang/Integer', 'rotateLeft'), ('java/lang/Integer', 'rotateRight'),
             ('java/lang/Long', 'numberOfLeadingZeros'), ('java/lang/Long', 'numberOfTrailingZeros'), ('java/lang/Long', 'bitCount'),
             ('java/lang/Long', 'rotateLeft'), ('java/lang/Long', 'rotateRight'), ('java/util/Arrays', 'fill'), ('java/util/Arrays', 'copyOf')}
# docs/naming.md, "JDK models (M5; M5-T2a)" (29 rows) and "Unsigned boundaries and external rows (M6)" (14 rows): exact rows
ADMITTED = {('java/lang/System', 'arraycopy', '(Ljava/lang/Object;ILjava/lang/Object;II)V')}
for _t in 'IJ':
    ADMITTED |= {('java/lang/Math', 'abs', '(%s)%s' % (_t, _t)), ('java/lang/Math', 'min', '(%s%s)%s' % (_t, _t, _t)),
                 ('java/lang/Math', 'max', '(%s%s)%s' % (_t, _t, _t))}
for _o, _t in (('java/lang/Integer', 'I'), ('java/lang/Long', 'J')):
    ADMITTED |= {(_o, 'numberOfLeadingZeros', '(%s)I' % _t), (_o, 'numberOfTrailingZeros', '(%s)I' % _t), (_o, 'bitCount', '(%s)I' % _t),
                 (_o, 'rotateLeft', '(%sI)%s' % (_t, _t)), (_o, 'rotateRight', '(%sI)%s' % (_t, _t)),
                 (_o, 'divideUnsigned', '(%s%s)%s' % (_t, _t, _t)), (_o, 'remainderUnsigned', '(%s%s)%s' % (_t, _t, _t)),
                 (_o, 'compareUnsigned', '(%s%s)I' % (_t, _t))}
for _t in 'IJBSCZ':
    ADMITTED |= {('java/util/Arrays', 'fill', '([%s%s)V' % (_t, _t)), ('java/util/Arrays', 'copyOf', '([%sI)[%s' % (_t, _t))}
ADMITTED |= {('java/lang/Integer', 'toUnsignedLong', '(I)J'), ('kotlin/UInt', 'constructor-impl', '(I)I'),
             ('kotlin/ULong', 'constructor-impl', '(J)J'), ('kotlin/UByte', 'constructor-impl', '(B)B'),
             ('kotlin/UShort', 'constructor-impl', '(S)S'), ('kotlin/jvm/internal/Intrinsics', 'compare', '(II)I'),
             ('kotlin/UnsignedKt', 'uintCompare', '(II)I'), ('kotlin/UnsignedKt', 'ulongCompare', '(JJ)I')}
assert len(ADMITTED) == 29 + 14, len(ADMITTED)
FLOAT_INSNS = set('fconst_0 fconst_1 fconst_2 dconst_0 dconst_1 fload dload fstore dstore faload daload fastore dastore fadd dadd fsub dsub '
                  'fmul dmul fdiv ddiv frem drem fneg dneg i2f i2d l2f l2d f2i f2l f2d d2i d2l d2f fcmpl fcmpg dcmpl dcmpg freturn dreturn'.split())
TRANSLATED = set('nop aconst_null iconst lconst bipush sipush ldc iload lload aload iaload laload baload caload saload aaload istore lstore '
                 'astore iastore lastore bastore castore sastore aastore pop pop2 dup dup_x1 dup_x2 dup2 dup2_x1 dup2_x2 swap iadd ladd isub '
                 'lsub imul lmul idiv ldiv irem lrem ineg lneg ishl lshl ishr lshr iushr lushr iand land ior lor ixor lxor iinc i2l l2i i2b i2c '
                 'i2s lcmp ifeq ifne iflt ifge ifgt ifle if_icmpeq if_icmpne if_icmplt if_icmpge if_icmpgt if_icmple goto tableswitch '
                 'lookupswitch ireturn lreturn areturn return arraylength ifnull ifnonnull newarray'.split())
STEP3_SHAPES = {'athrow', 'checkcast', 'if_acmpeq', 'if_acmpne', 'aaload', 'aastore'}
JDK_THROWABLE_RE = re.compile(r'^java/.*(Throwable|Exception|Error)$')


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
        for start, line in self.lines:
            if start <= at and (best is None or start >= best[0]):
                best = (start, line)
        return None if best is None else best[1]


class Cls:
    def __init__(self, name):
        self.name = name  # slashes
        self.mods = set()
        self.kind = 'class'
        self.super = 'java/lang/Object'
        self.methods = []
        self.fields = {}  # name -> (desc, mods)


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


def javap(cp, binary):
    out = subprocess.run(['javap', '-c', '-p', '-s', '-l', '-cp', cp, binary], capture_output=True, text=True)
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
        hm = re.match(r'^(.*?)\b(class|interface|enum)\s+([\w.$]+)(?:<[^{]*?>)?(?:\s+extends\s+([\w.$]+)(?:<[^{]*?>)?)?(?:\s+implements\s+[^{]*?)?(?:\s+permits\s+[^{]*?)?\s*\{$', ln)
        if hm and meth is None and not ln.startswith(' '):
            cls.mods = set(hm.group(1).split())
            cls.kind = hm.group(2)
            if hm.group(4):
                cls.super = hm.group(4).replace('.', '/')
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
        if s.startswith('LocalVariableTable') or s.startswith('LocalVariableTypeTable') or s.startswith('StackMapTable') or s.startswith('RuntimeVisible') or s.startswith('Signature:') or s.startswith('MethodParameters'):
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


JAVAP = ['javap', '-J-XX:TieredStopAtLevel=1', '-J-XX:+UseSerialGC', '-J-XX:ActiveProcessorCount=1']


def split_by(text, marker):
    """the output of one javap over several classes, cut where a line starts with `marker`."""
    parts, cur = [], None
    for ln in text.split('\n'):
        if ln.startswith(marker):
            cur = [ln]
            parts.append(cur)
        elif cur is not None:
            cur.append(ln)
    return ['\n'.join(p) for p in parts]


def permitted_of(verbose):
    """JVMS 4.7.31, read from one class's `javap -v`: the PermittedSubclasses list (slashes), or None."""
    out = verbose.split('\n')
    for k, ln in enumerate(out):
        if ln == 'PermittedSubclasses:':
            names = []
            for t in out[k + 1:]:
                if not t.startswith('  ') or t.startswith('   '):
                    break
                names.append(t.strip())
            return names
    return None


def load_classes(classdir):
    """every class file under classdir, read with one `javap -c -p -s -l` and one `javap -v` over all of them."""
    binaries = []
    for dp, _, fs in os.walk(classdir):
        for f in sorted(fs):
            if f.endswith('.class'):
                binaries.append(os.path.relpath(os.path.join(dp, f), classdir)[:-6].replace(os.sep, '.'))
    binaries.sort()
    if not binaries:
        return {}
    plain = subprocess.run(JAVAP + ['-c', '-p', '-s', '-l', '-cp', classdir] + binaries, capture_output=True, text=True)
    verbose = subprocess.run(JAVAP + ['-v', '-cp', classdir] + binaries, capture_output=True, text=True)
    if plain.returncode != 0 or verbose.returncode != 0:
        raise RuntimeError('javap in %s: %s' % (classdir, (plain.stderr + verbose.stderr).strip()[:200]))
    texts = split_by(plain.stdout, 'Compiled from ')
    vtexts = split_by(verbose.stdout, 'Classfile ')
    if len(texts) != len(binaries) or len(vtexts) != len(binaries):
        raise RuntimeError('javap in %s: %d classes, %d and %d outputs' % (classdir, len(binaries), len(texts), len(vtexts)))
    classes = {}
    for binary, text, vtext in zip(binaries, texts, vtexts):
        if not re.search(r'^[^ ].*\b(class|interface|enum) %s\b' % re.escape(binary), text, re.M) or ('Classfile ' not in vtext) \
                or not vtext.split('\n', 1)[0].endswith('/' + binary.replace('.', '/') + '.class'):
            raise RuntimeError('javap output out of order at %s' % binary)
        c = parse_class(text, binary)
        c.permitted = permitted_of(vtext)
        classes[binary.replace('.', '/')] = c
    return classes


# ---------------------------------------------------------------- 2.6 and section 1: types
def split_params(desc):
    assert desc[0] == '('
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
    def __init__(self, classes):
        self.classes = classes  # slash name -> Cls
        self.notes = []

    def is_throwable(self, name):
        seen = set()
        while name and name not in seen:
            seen.add(name)
            if name == 'java/lang/Throwable':
                return True
            c = self.classes.get(name)
            if c is None:
                if JDK_THROWABLE_RE.match(name):
                    return True
                return False
            name = c.super
        return False

    def is_node(self, name):
        """2.6.1: an analysed abstract class (not an interface) whose PermittedSubclasses each extend it and are final or nodes."""
        c = self.classes.get(name)
        if c is None or c.kind != 'class' or 'abstract' not in c.mods or not getattr(c, 'permitted', None):
            return False
        for v in c.permitted:
            d = self.classes.get(v)
            if d is None or d.super != name or not ('final' in d.mods or self.is_node(v)):
                return False
        return True

    def tree_class(self, name):
        """a node, or a class that a node's list names (a variant or an inner node)."""
        if name is None or name not in self.classes:
            return False
        if self.is_node(name):
            return True
        c = self.classes[name]
        return c.super is not None and self.is_node(c.super) and name in (self.classes[c.super].permitted or [])

    def is_object_class(self, name):
        c = self.classes.get(name)
        return c is not None and not self.is_throwable(name)

    def type_reason(self, desc, ret=False):
        """the first two rows of section 7's table for one parameter or return type; None when it is an IR type."""
        leaf = desc.lstrip('[')
        if leaf in ('F', 'D'):
            return ('FLOAT', 'F' if desc == 'F' else 'D' if desc == 'D' else desc)
        if leaf in ('Z', 'B', 'S', 'C', 'I', 'J'):
            return None
        if desc == 'V' and ret:
            return None
        if leaf.startswith('L') and desc == leaf and self.is_object_class(leaf[1:-1]):
            return None
        return ('UNSUPPORTED_TYPE', desc)

    def find_method(self, owner, name, desc):
        c = self.classes.get(owner)
        if c is None:
            return None
        for m in c.methods:
            if m.name == name and m.desc == desc:
                return m
        return None

    def field_ok(self, owner, name, desc, caller, put, in_ctor):
        """L32: linked, non-static, accessible, final written only in a constructor of its class; returns a reason or None."""
        if not self.is_object_class(owner):
            return ('UNSUPPORTED_INSN', 'putfield' if put else 'getfield')
        t = self.type_reason(desc)
        if t:
            return t
        c = self.classes[owner]
        while c is not None:
            if name in c.fields:
                fdesc, mods = c.fields[name]
                if fdesc != desc:
                    return ('UNSUPPORTED_INSN', 'putfield' if put else 'getfield')
                if 'static' in mods:
                    return ('UNSUPPORTED_INSN', 'putfield' if put else 'getfield')
                if 'private' in mods and c.name != caller.name:
                    return ('UNSUPPORTED_INSN', 'putfield' if put else 'getfield')
                if 'private' not in mods and 'public' not in mods and 'protected' not in mods and c.name.rsplit('/', 1)[0] != caller.name.rsplit('/', 1)[0]:
                    return ('UNSUPPORTED_INSN', 'putfield' if put else 'getfield')
                if put and 'final' in mods and not (in_ctor and caller.name == c.name):
                    return ('UNSUPPORTED_INSN', 'putfield')
                return None
            c = self.classes.get(c.super)
        return ('UNSUPPORTED_INSN', 'putfield' if put else 'getfield')


def parse_member(operand, default_owner):
    m = re.search(r'// (?:Interface)?Method ([\w/$]+)\."?([\w$<>-]+)"?:(\(.*)$', operand)
    if m:
        return m.group(1), m.group(2), m.group(3)
    m = re.search(r'// (?:Interface)?Method "?([\w$<>-]+)"?:(\(.*)$', operand)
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


def derive(world, meth):
    """returns (reasons: list of dict in section 7's order, calls: list of (owner, name, desc, at), undecided: str or None)."""
    step1 = []  # (code, detail, at)
    calls = []  # (owner, name, desc, at, kind)
    undecided = None
    c = meth.cls
    params, ret = split_params(meth.desc)
    if 'static' not in meth.mods and meth.name != '<init>' and not world.is_object_class(c.name):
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
        elif m in ('invokestatic', 'invokevirtual', 'invokeinterface', 'invokespecial'):
            mem = parse_member(x.operand, c.name)
            if mem is None:
                undecided = 'call operand at %d: %s' % (x.at, x.operand)
                continue
            owner, name, desc = mem
            if (owner, name, desc) in L29:
                continue
            if m == 'invokestatic' and name in ('<init>', '<clinit>'):
                step1.append(('UNSUPPORTED_INSN', 'invokestatic', x.at))
                continue
            if owner == 'java/lang/System' and name == 'identityHashCode':
                step1.append(('IDENTITY', None, x.at))
                continue
            if m == 'invokestatic' and (owner, name, desc) in ADMITTED:
                continue  # 7.2: an admitted row links; no callee, no reason
            if (owner, name) in E2_OWNERS and m == 'invokestatic':
                undecided = 'JDK call at %d: %s.%s%s with another descriptor' % (x.at, owner, name, desc)
                continue
            calls.append((owner, name, desc, x.at, m))
        elif m == 'new':
            cl = parse_classref(x.operand)
            if cl in world.classes:
                cc = world.classes[cl]
                if cc.kind == 'interface' or 'abstract' in cc.mods or cl.startswith('['):
                    step1.append(('UNSUPPORTED_INSN', 'new', x.at))
                elif world.is_throwable(cl):
                    undecided = 'new of an analysed throwable at %d' % x.at
            elif cl in PREDEFINED:
                undecided = 'new of a predefined exception at %d (L35 is a step-3 matter)' % x.at
            else:
                step1.append(('UNSUPPORTED_INSN', 'new', x.at))
        elif m in ('getfield', 'putfield'):
            fld = parse_field(x.operand, c.name)
            if fld is None:
                undecided = 'field operand at %d' % x.at
                continue
            r = world.field_ok(fld[0], fld[1], fld[2], c, m == 'putfield', meth.name == '<init>')
            if r:
                step1.append((r[0], r[1], x.at))
        elif m == 'getstatic':
            undecided = 'getstatic at %d (L38 is not derived here)' % x.at
        elif m == 'putstatic':
            step1.append(('MUTABLE_STATIC', None, x.at))
        elif m == 'ldc':
            if re.search(r'// (int|long) ', x.operand):
                pass
            elif re.search(r'// (float|double) ', x.operand):
                step1.append(('FLOAT', 'ldc', x.at))
            elif '// String ' in x.operand and nxt is not None and normalize(nxt.mnem) == 'invokestatic' and (parse_member(nxt.operand, c.name) or ('', '', ''))[:3] in L29:
                pass
            else:
                step1.append(('UNSUPPORTED_INSN', 'ldc', x.at))
        elif m == 'instanceof' and world.tree_class(parse_classref(x.operand)):
            pass  # 3.2.4 (KS3): a test against a class of a closed tree is `test` (the operand's tree is not read here)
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
        elif any(normalize(x.mnem) in STEP3_SHAPES for x in code):
            undecided = (undecided or '') + ' step-3 shape in a method with no earlier reason'
    return reasons, calls, undecided


def order(reasons):
    def key(r):
        return (0 if r.get('at') is None else 1, r.get('at') or 0, r['code'], (r.get('detail') or '').encode('utf-8'))
    out = []
    seen = set()
    for r in sorted(reasons, key=key):
        k = (r['code'], r.get('detail'), r.get('at'))
        if k in seen:
            continue
        seen.add(k)
        out.append(r)
    return out


# L34 step 2 and 7.1: the callee of an invokevirtual or invokeinterface of a platform class is the method that resolution
# (JVMS 5.4.3.3) finds from `owner`: the class itself, then its superclasses. Read with javap from the JDK and the pinned
# Kotlin standard library of the CLI's install (`STDLIB`, set by main). Superinterfaces are not searched here: a call that
# needs them is reported, not guessed.
STDLIB = None
_PLATFORM = {}


def _platform_class(owner):
    if owner not in _PLATFORM:
        cmd = JAVAP + ['-p', '-s'] + (['-cp', STDLIB] if STDLIB else []) + [owner.replace('/', '.')]
        out = subprocess.run(cmd, capture_output=True, text=True)
        sup, meths = None, set()
        if out.returncode == 0:
            lines = out.stdout.split('\n')
            for k, ln in enumerate(lines):
                hm = re.match(r'^.*\b(?:class|interface)\s+[\w.$]+(?:<[^{]*?>)?\s+extends\s+([\w.$]+)', ln)
                if hm and not ln.startswith(' ') and ' interface ' not in ' ' + ln:
                    sup = hm.group(1).replace('.', '/')
                if k + 1 < len(lines) and lines[k + 1].strip().startswith('descriptor: ('):
                    head = re.sub(r' throws .*$', '', ln.strip().rstrip(';'))
                    if '(' in head:
                        meths.add((head[:head.index('(')].split()[-1], lines[k + 1].strip()[len('descriptor: '):]))
        _PLATFORM[owner] = (out.returncode == 0, sup, meths)
    return _PLATFORM[owner]


def platform_resolve(owner, name, desc):
    c = owner
    while c:
        okc, sup, meths = _platform_class(c)
        if not okc:
            return None
        if (name, desc) in meths:
            return c
        c = sup
    return None


def document(world, entries):
    """7.1: the run set with --closure; returns {id: (meth, reasons, undecided)} after the fixpoint of M*."""
    byid = {}
    for cl in world.classes.values():
        for m in cl.methods:
            byid[m.id] = m
    run = {}
    todo = list(entries)
    while todo:
        i = todo.pop()
        if i in run:
            continue
        m = byid.get(i)
        if m is None:
            fail('entry or callee %s is in no class of the build' % i)
            continue
        reasons, calls, und = derive(world, m)
        resolved = []
        for owner, name, desc, at, kind in calls:
            if owner not in world.classes and kind in ('invokevirtual', 'invokeinterface'):
                d = platform_resolve(owner, name, desc)
                if d is None:
                    und = 'platform call at %d: %s.%s%s not resolved through superclasses' % (at, owner, name, desc)
                else:
                    owner = d
            resolved.append((owner, name, desc, at, kind))
        calls = resolved
        run[i] = {'meth': m, 'step': reasons, 'calls': calls, 'undecided': und}
        for owner, name, desc, at, kind in calls:
            if owner in world.classes:
                callee = world.find_method(owner, name, desc)
                if kind in ('invokevirtual', 'invokeinterface') and not (callee is not None and ('final' in world.classes[owner].mods or 'final' in callee.mods or 'private' in callee.mods)):
                    run[i]['undecided'] = 'virtual call into an analysed class at %d (L34 not derived here)' % at
                    continue
                if callee is not None and name != '<clinit>':
                    todo.append(callee.id)
    # M*: the fixpoint
    refused = {i for i, r in run.items() if r['step']}
    changed = True
    while changed:
        changed = False
        for i, r in run.items():
            if i in refused:
                continue
            for owner, name, desc, at, kind in r['calls']:
                if owner in world.classes:
                    callee = world.find_method(owner, name, desc)
                    if callee is None or callee.id in refused or name == '<clinit>':
                        refused.add(i)
                        changed = True
                        break
                else:
                    if kind == 'invokespecial' and name == '<init>' and owner in ('java/lang/Object', 'java/lang/Record') and r['meth'].name == '<init>' and world.is_object_class(r['meth'].cls.name):
                        continue  # L33: the super constructor of an object class
                    refused.add(i)
                    changed = True
                    break
    out = {}
    for i, r in run.items():
        rs = [{'code': c, **({'detail': d} if d else {}), **({'at': a} if a is not None else {})} for c, d, a in r['step']]
        if i in refused:
            for owner, name, desc, at, kind in r['calls']:
                if owner in world.classes:
                    callee = world.find_method(owner, name, desc)
                    if callee is None or callee.id in refused:
                        rs.append({'code': 'UNKNOWN_EXTERNAL', 'detail': '%s#%s%s' % (owner.replace('/', '.'), name, desc), 'at': at})
                else:
                    if kind == 'invokespecial' and name == '<init>' and owner in ('java/lang/Object', 'java/lang/Record') and r['meth'].name == '<init>' and world.is_object_class(r['meth'].cls.name):
                        continue
                    rs.append({'code': 'UNKNOWN_EXTERNAL', 'detail': '%s#%s%s' % (owner.replace('/', '.'), name, desc), 'at': at})
        for x in rs:
            if 'at' in x:
                ln = r['meth'].line_of(x['at'])
                if ln is not None:
                    x['line'] = ln
        out[i] = (r['meth'], order(rs), r['undecided'])
    return out


def compare_doc(world, entries, manifest, where, subset_ids=(), only=None):
    """derived vs the manifest: ids, then each method's reasons (or none). Returns a list of problems."""
    probs = []
    doc = document(world, entries)
    man = {m['id']: m for m in manifest['methods']}
    if only is None:
        if sorted(doc) != sorted(man):
            probs.append('%s: derived ids %s, manifest ids %s' % (where, sorted(doc), sorted(man)))
        if [m['id'] for m in manifest['methods']] != sorted(man, key=lambda s: s.encode('utf-8')):
            probs.append('%s: manifest entries are not in 2.1\'s order' % where)
    for i in (only or sorted(doc)):
        if i not in doc or i not in man:
            if only is not None:
                probs.append('%s: %s is not in both' % (where, i))
            continue
        meth, reasons, und = doc[i]
        e = man[i]
        got = [{k: r[k] for k in ('code', 'detail', 'at', 'line') if k in r} for r in e.get('reasons', [])]
        if i in subset_ids:
            noat = [r for r in reasons if 'at' not in r]
            if e.get('status') != 'REJECTED' or any(r not in got for r in noat):
                probs.append('%s %s: type reasons %s are not all in the manifest\'s %s' % (where, i, noat, got))
            continue
        if und:
            probs.append('%s %s: not derived: %s' % (where, i, und))
            continue
        lifter_codes = [r for r in got if r['code'] not in ('ALIAS_STORE', 'ALIAS_RETURN', 'ALIAS_ARGS', 'NULL_ELEMENTS', 'AMBIGUOUS_PATH', 'NULLABLE_FIELD', 'CLINIT_SIDE_EFFECT', 'IDENTITY', 'UNRESOLVED_DISPATCH') or r['code'] in ('IDENTITY',) and any(x['code'] == 'IDENTITY' for x in reasons)]
        if reasons:
            if e.get('status') != 'REJECTED':
                probs.append('%s %s: derived %s, manifest %s' % (where, i, reasons, e.get('status')))
            elif lifter_codes != reasons:
                probs.append('%s %s: derived %s, manifest %s' % (where, i, json.dumps(reasons, separators=(',', ':')), json.dumps(got, separators=(',', ':'))))
        else:
            if lifter_codes:
                probs.append('%s %s: derived no lifter reason, manifest %s' % (where, i, json.dumps(got, separators=(',', ':'))))
    return probs


# ---------------------------------------------------------------- pins of the accepted records and of the call order
def check_records(manifest, pins, where):
    probs = []
    man = {m['id']: m for m in manifest['methods']}
    for i, pin in pins.items():
        if i not in man:
            continue
        e = man[i]
        got = {'reads': e.get('reads'), 'writes': e.get('writes'), 'returns': e.get('returns', {}).get('kind'),
               'updated': e.get('returns', {}).get('updated'), 'callees': e.get('callees'), 'assumes': e.get('assumes'),
               'externals': e.get('externals'), 'hazards': e.get('hazards')}
        if e.get('status') != 'ACCEPTED':
            probs.append('%s %s: pinned as accepted, manifest %s' % (where, i, e.get('status')))
            continue
        for k, v in pin.items():
            if got.get(k) != v:
                probs.append('%s %s: %s is %s, pinned %s' % (where, i, k, got.get(k), v))
    return probs


def load_records(path):
    pins = {}
    for ln in open(path, encoding='utf-8'):
        ln = ln.rstrip('\n')
        if not ln or ln.startswith('#'):
            continue
        i, reads, writes, returns, updated, callees, assumes = ln.split('\t')
        lst = lambda s: [] if s == '-' else s.split(',')
        pins[i] = {'reads': lst(reads), 'writes': lst(writes), 'returns': returns, 'updated': lst(updated), 'callees': lst(callees),
                   'assumes': lst(assumes), 'externals': [], 'hazards': []}
    return pins


def call_sequence(ir_method):
    """the calls of a straight-line body, each argument a parameter name, a constant or #k for the result of the k-th call."""
    origin = {}
    seq = []
    for st in ir_method['body']:
        if st['k'] == 'assign':
            v = st['value']
            if v['k'] == 'call':
                seq.append((v['target'].split('#')[1].split('(')[0], [arg_text(a, origin) for a in v['args']]))
                origin[st['local']] = '#%d' % len(seq)
            elif v['k'] == 'load' and v['place']['k'] == 'local':
                origin[st['local']] = origin.get(v['place']['name'], v['place']['name'])
    return ' '.join('%s(%s)' % (n, ','.join(a)) for n, a in seq)


def arg_text(a, origin):
    if a['k'] == 'load' and a['place']['k'] == 'local':
        return origin.get(a['place']['name'], a['place']['name'])
    if a['k'] == 'const':
        return a['value']
    return '?'


def lean_sequence(funs, lean_name):
    body = funs.split('def %s ' % lean_name, 1)[1].split('\ndef ', 1)[0]
    calls = re.findall(r'\(res(\d+), wb\d+\) ← _root_\.tricky\.KtNamedArgsKt\.(\w+) «#P0» (\d+)#32|let t\d+ ← _root_\.tricky\.KtNamedArgsKt\.(\w+) (\S+) (\S+) (\S+)', body)
    out = []
    res_of = {}
    for c in calls:
        if c[1]:
            out.append('%s(t,%s)' % (c[1], c[2]))
            res_of['res' + c[0]] = '#%d' % len(out)
        else:
            out.append('%s(%s)' % (c[3], ','.join(res_of.get(x, x) for x in c[4:7])))
    return ' '.join(out)


def check_calls(ir, funs, manifest, pins, where):
    probs = []
    irm = {m['id']: m for m in ir['methods']}
    man = {m['id']: m for m in manifest['methods']}
    for i, want in pins.items():
        if i not in irm:
            continue
        got = call_sequence(irm[i])
        if got != want:
            probs.append('%s %s: IR call order %s, pinned %s' % (where, i, got, want))
        # the Lean golden: the same calls in the same order, the results of the tick calls bound to the weigh call's arguments
        lean = man[i]['lean']
        body = funs.split('def %s ' % lean, 1)[1].split('\ndef ', 1)[0]
        ticks = re.findall(r'\(res(\d+), wb\d+\) ← _root_\.tricky\.KtNamedArgsKt\.tick «#P0» (\d+)#32', body)
        weigh = re.search(r'_root_\.tricky\.KtNamedArgsKt\.weigh (\S+) (\S+) (\S+)', body)
        # resolve each weigh argument through `let x := y` lines to a resN
        binds = dict(re.findall(r'let (\S+) := (\S+)', body))
        def resolve(x):
            seen = set()
            while x in binds and x not in seen:
                seen.add(x)
                x = binds[x]
            return x
        res_of = {}
        seq = []
        for k, (res, n) in enumerate(ticks):
            seq.append('tick(t,%s)' % n)
            res_of['res' + res] = '#%d' % (k + 1)
        if weigh:
            seq.append('weigh(%s)' % ','.join(res_of.get(resolve(a), resolve(a)) for a in weigh.groups()))
        lean_got = ' '.join(seq)
        if lean_got != want:
            probs.append('%s %s: Lean call order %s, pinned %s' % (where, i, lean_got, want))
    return probs


def load_calls(path):
    pins = {}
    for ln in open(path, encoding='utf-8'):
        ln = ln.rstrip('\n')
        if not ln or ln.startswith('#'):
            continue
        i, seq = ln.split('\t')
        pins[i] = seq
    return pins


# ---------------------------------------------------------------- main
def entries_of(root, fx, compiler, built):
    """the judged ids: the evidence golden's are the tool's; here the header's selectors are resolved by headers6's rule
    through the manifest's ids, which the headers check compares to the selectors (so the two tools agree on the set)."""
    rel = os.path.relpath(fx, os.path.join(root, 'tests', 'fixtures'))
    stem = rel.rsplit('.', 1)[0]
    ev = json.load(open(os.path.join(root, 'tests', 'fixtures', 'expected', 'evidence', compiler, stem + '.evidence.json')))
    return [m['id'] for m in ev['methods']]


def main():
    args = sys.argv[1:]
    root = os.path.abspath(args.pop(0))
    global STDLIB
    lib = os.path.join(root, 'frontend', 'cli', 'build', 'install', 'achates', 'lib')
    jars = [f for f in os.listdir(lib) if re.match(r'^kotlin-stdlib-[0-9.]+\.jar$', f)] if os.path.isdir(lib) else []
    STDLIB = os.path.join(lib, jars[0]) if len(jars) == 1 else None
    if args and args[0] == '--probe':
        man_path, classdir, probes = args[1], args[2], args[3]
        manifest = json.load(open(man_path))
        world = World(load_classes(classdir))
        man = {m['id']: m for m in manifest['methods']}
        n = 0
        for ln in open(probes, encoding='utf-8'):
            ln = ln.rstrip('\n')
            if not ln or ln.startswith('#'):
                continue
            i, mode, expect = ln.split('\t')
            if i not in man:
                fail('probe %s is not in the manifest' % i)
                continue
            e = man[i]
            if mode == 'derive':
                for p in compare_doc(world, [i], manifest, 'probe', only=[i]):
                    fail(p)
            elif mode == 'subset':
                for p in compare_doc(world, [i], manifest, 'probe', subset_ids={i}, only=[i]):
                    fail(p)
                print('     %s: %s' % (i, json.dumps(e.get('reasons'), separators=(',', ':'))))
            elif mode == 'checker':
                for p in compare_doc(world, [i], manifest, 'probe', only=[i]):
                    fail(p)
                want = json.loads(expect)
                if e.get('status') != 'REJECTED' or e.get('reasons') != want:
                    fail('probe %s: manifest %s %s, pinned REJECTED %s' % (i, e.get('status'), json.dumps(e.get('reasons')), expect))
            elif mode == 'accepted':
                for p in compare_doc(world, [i], manifest, 'probe', only=[i]):
                    fail(p)
                want = json.loads(expect)
                if e.get('status') != 'ACCEPTED' or any(e.get(k) != v for k, v in want.items()):
                    fail('probe %s: manifest %s %s, pinned ACCEPTED %s' % (i, e.get('status'), json.dumps({k: e.get(k) for k in want}), expect))
            else:
                fail('probe line mode %s' % mode)
            n += 1
        if not fails:
            print('ok   %d probe methods as pinned' % n)
        return 1 if fails else 0
    built = None
    plant = False
    records = None
    calls = None
    fixtures = []
    while args:
        a = args.pop(0)
        if a == '--built':
            built = os.path.abspath(args.pop(0))
        elif a == '--plant':
            plant = True
        elif a == '--records':
            records = load_records(args.pop(0))
        elif a == '--calls':
            calls = load_calls(args.pop(0))
        else:
            fixtures.append(a)
    exp = os.path.join(root, 'tests', 'fixtures', 'expected')
    builds = 0
    methods = 0
    pinned = 0
    for f in fixtures:
        fx = os.path.join(root, f)
        rel = os.path.relpath(fx, os.path.join(root, 'tests', 'fixtures'))
        stem = rel.rsplit('.', 1)[0]
        text = open(fx, encoding='utf-8').read()
        comps = [c.strip() for c in re.search(r'^// compilers: (.*)$', text, re.M).group(1).split(',')]
        for c in comps:
            where = '%s %s' % (c, rel)
            classdir = os.path.join(built, c, stem)
            manifest = json.load(open(os.path.join(exp, 'manifest', c, stem + '.manifest.json')))
            ir = json.load(open(os.path.join(exp, 'ir', c, stem + '.ir.json')))
            funs = open(os.path.join(exp, 'lean', c, stem, 'Funs.lean'), encoding='utf-8').read()
            world = World(load_classes(classdir))
            entries = entries_of(root, fx, c, built)
            probs = compare_doc(world, entries, manifest, where)
            if records:
                probs += check_records(manifest, records, where)
                pinned += sum(1 for i in records if i in {m['id'] for m in manifest['methods']})
            if calls:
                probs += check_calls(ir, funs, manifest, calls, where)
            builds += 1
            methods += len(manifest['methods'])
            for p in probs:
                fail(p)
            if plant:
                import copy
                for name, mut in [
                    ('an `at` moved by one', lambda m: [r.__setitem__('at', r['at'] + 1) for e in m['methods'] for r in e.get('reasons', []) if 'at' in r][:1]),
                    # the plants touch lifter reasons only (they have `at`; a checker reason never has, ownership.md section 7)
                    ('a line dropped', lambda m: [r.pop('line') for e in m['methods'] for r in e.get('reasons', []) if 'line' in r and 'at' in r][:1]),
                    ('a reason dropped', lambda m: [e['reasons'].remove([r for r in e['reasons'] if 'at' in r][-1]) for e in m['methods'] if any('at' in r for r in e.get('reasons', []))][:1]),
                    ('a detail\'s owner respelled with slashes', lambda m: [r.__setitem__('detail', r['detail'].replace('.', '/', 1)) for e in m['methods'] for r in e.get('reasons', []) if r.get('code') == 'UNKNOWN_EXTERNAL'][:1]),
                    ('an entry removed from the manifest', lambda m: m['methods'].pop()),
                    ('a refused entry marked ACCEPTED', lambda m: [e.__setitem__('status', 'ACCEPTED') for e in m['methods'] if e['status'] == 'REJECTED' and any('at' in r for r in e.get('reasons', []))][:1]),
                ]:
                    m2 = copy.deepcopy(manifest)
                    before = json.dumps(m2, sort_keys=True)
                    mut(m2)
                    if json.dumps(m2, sort_keys=True) == before:
                        continue
                    p2 = compare_doc(world, entries, m2, where)
                    if records:
                        p2 += check_records(m2, records, where)
                    if p2:
                        print('ok   plant caught (%s): %s' % (where, name))
                    else:
                        fail('plant NOT caught (%s): %s' % (where, name))
    if not fails:
        print('ok   %d builds: %d method records derived from the class files and the text equal the manifests\' (%d accepted records pinned)' % (builds, methods, pinned))
    return 1 if fails else 0


if __name__ == '__main__':
    sys.exit(main())

"""REVIEW C1-S4 (reviewer; not product code). The class files of the 19 builds read with javap (the pinned JDK's, not the lifter) against the
facts that make each header's verdict the text's. For each build, `javap -v -p` over its classes is parsed into classes (version, super,
interface count, fields with flags and descriptors, methods with their code, exception table, StackMapTable frames and LineNumberTable), and
the pinned facts are checked:
  - docs/ir-spec.md L38.2: each table holder D extends java/lang/Object directly and declares no interface; F = T:[I is static final; the
    writers (WuHolder.stash, WswHolder.poke) are methods of D other than <clinit> holding a putstatic with F's name and descriptor (poke names
    the subclass WswSub, which extends WswHolder and declares no field); no method of either listing calls the writer; StaticJdkSuper's
    super_class is java/util/ArrayList;
  - L38.3: ChHolder's <clinit> is in the closed list but has an exception-table entry (ChClean's has none); CsHolder has two methods named
    <clinit>, the first ()V in the form, the second (I)V holding a nop (CsClean has one); every other holder's <clinit> is in the closed list,
    its putstatic naming its own class;
  - L38.4: LrA and LrB are major 49 (type inference, no StackMapTable) and each j joins a value of the other's class with a String (the aload of
    the parameter typed as the other class, an ldc String, a goto to one pop);
  - 2.7: the <clinit> of StaticTableUnreadAlias (javac, ecj, kotlinc) writes B from A (getstatic A then putstatic B) and A, B, C are static
    final [I; aAt reads A and cAt reads C at offset 0;
  - 7.2 E2 item 3 and L15: in fromMerge and intoMerge the arraycopy's invokestatic is at the pinned offset, the block after the join starts
    with iconst_0 at the pinned offset, the join is the target of a goto, its two arms are aloads of parameters typed [I and [J, the frame
    at the join holds `class java/lang/Object` on the stack, and the LineNumberTable gives the pinned lines;
  - docs/ownership.md 5.2 `statics`: wrapTwice and installTwice store a row read from M (getstatic M ... aaload) with aastore, twice, at the
    pinned lines; copyRow stores scalars only (iastore, no aastore); passClean, passSame and passOther call mix, mixT and mixM with T as the
    first argument at the pinned lines; mix reads no static, mixT reads T, mixM reads M.
usage: python3 facts4.py <root> [--built <dir>]
Lines `ok ...` and `FAIL ...`; exit 1 on a failure.
"""
import os, re, subprocess, sys
sys.dont_write_bytecode = True

CLOSED = set('''iconst_m1 iconst_0 iconst_1 iconst_2 iconst_3 iconst_4 iconst_5 lconst_0 lconst_1 bipush sipush ldc ldc_w ldc2_w
iload lload aload istore lstore astore iload_0 iload_1 iload_2 iload_3 lload_0 lload_1 lload_2 lload_3 aload_0 aload_1 aload_2 aload_3
istore_0 istore_1 istore_2 istore_3 lstore_0 lstore_1 lstore_2 lstore_3 astore_0 astore_1 astore_2 astore_3 iinc
pop pop2 dup dup_x1 dup_x2 dup2 dup2_x1 dup2_x2 swap
iadd isub imul idiv irem ineg ishl ishr iushr iand ior ixor ladd lsub lmul ldiv lrem lneg lshl lshr lushr land lor lxor lcmp i2l l2i i2b i2c i2s
ifeq ifne iflt ifge ifgt ifle if_icmpeq if_icmpne if_icmplt if_icmpge if_icmpgt if_icmple if_acmpeq if_acmpne ifnull ifnonnull goto goto_w
tableswitch lookupswitch iaload laload baload caload saload iastore lastore bastore castore sastore aaload aastore arraylength newarray
anewarray multianewarray getstatic putstatic return'''.split())
JVM = ['-XX:ActiveProcessorCount=1', '-XX:TieredStopAtLevel=1', '-XX:+UseSerialGC', '-XX:-UsePerfData']


def javap(cp, classes):
    out = subprocess.run(['javap'] + ['-J' + o for o in JVM] + ['-v', '-p', '-cp', cp] + classes, capture_output=True, text=True)
    if out.returncode != 0:
        raise RuntimeError('javap: ' + out.stderr[:400])
    return out.stdout


def parse(text):
    """{class name: {'version', 'super', 'interfaces', 'flags', 'fields': {name: (desc, flags)}, 'methods': [{'name','desc','flags','code':[(off, mnem, rest)], 'handlers':[...], 'frames': {off: stack text}, 'lines': [(line, off)]}]}}"""
    classes, cur, mem, section = {}, None, None, None
    for l in text.split('\n'):
        m = re.match(r'^(?:public |final |abstract |interface |class |enum )*(?:class|interface|enum) ([\w.$]+)', l)
        if m and not l.startswith(' '):
            cur = classes[m.group(1)] = {'name': m.group(1), 'version': None, 'super': None, 'interfaces': None, 'flags': None, 'fields': {}, 'methods': []}
            mem = None
            continue
        if cur is None:
            continue
        if l.startswith('  major version: '):
            cur['version'] = int(l.split(': ')[1])
        elif l.startswith('  super_class: '):
            cur['super'] = l.split('// ')[1].strip() if '// ' in l else None
        elif l.startswith('  interfaces: '):
            cur['interfaces'] = int(re.match(r'  interfaces: (\d+)', l).group(1))
        elif l.startswith('  flags: ') and cur['flags'] is None and mem is None:
            cur['flags'] = set(re.findall(r'ACC_\w+', l))
        elif re.match(r'^  \S.*;$', l) and not l.startswith('   '):
            # a member declaration: `  static final int[] T;`, `  static void stash();`, `  static {};`, `  public spec.X();`
            mem = {'decl': l.strip(), 'name': None, 'desc': None, 'flags': set(), 'code': [], 'handlers': [], 'frames': {}, 'lines': [], 'kind': None}
            d = l.strip()[:-1]
            if d == 'static {}':
                mem['name'] = '<clinit>'
                mem['kind'] = 'method'
            elif '(' in d:
                mem['kind'] = 'method'
                n = d.split('(')[0].split()[-1]
                mem['name'] = '<init>' if n == cur['name'] else n
            else:
                mem['kind'] = 'field'
                mem['name'] = d.split()[-1]
            section = None
        elif mem is not None and l.startswith('    descriptor: '):
            mem['desc'] = l.split(': ', 1)[1].strip()
            if mem['kind'] == 'field':
                cur['fields'][mem['name']] = mem
            else:
                cur['methods'].append(mem)
        elif mem is not None and l.startswith('    flags: '):
            mem['flags'] = set(re.findall(r'ACC_\w+', l))
        elif mem is not None and l.strip() == 'Code:':
            section = 'code'
        elif mem is not None and l.strip() == 'Exception table:':
            section = 'handlers'
        elif mem is not None and l.strip().startswith('StackMapTable:'):
            section = 'frames'
        elif mem is not None and l.strip() == 'LineNumberTable:':
            section = 'lines'
        elif mem is not None and re.match(r'^      [A-Z]', l):
            section = None
        elif mem is not None and section == 'code':
            m = re.match(r'^\s+(\d+): (\S+)\s*(.*)$', l)
            if m:
                mem['code'].append((int(m.group(1)), m.group(2), m.group(3).strip()))
        elif mem is not None and section == 'handlers':
            m = re.match(r'^\s+(\d+)\s+(\d+)\s+(\d+)\s+(\S+)$', l)
            if m:
                mem['handlers'].append(tuple(m.groups()))
        elif mem is not None and section == 'frames':
            m = re.match(r'^\s+frame_type = (\d+)', l)
            if m:
                mem['_frame'] = None
            m = re.match(r'^\s+offset_delta = (\d+)', l)
            if m:
                mem['_delta'] = int(m.group(1))
            m = re.match(r'^\s+stack = \[(.*)\]', l)
            if m:
                mem['_stack'] = m.group(1).strip()
                mem['frames'][len(mem['frames'])] = (mem.get('_delta'), mem['_stack'])
        elif mem is not None and section == 'lines':
            m = re.match(r'^\s+line (\d+): (\d+)$', l)
            if m:
                mem['lines'].append((int(m.group(1)), int(m.group(2))))
    return classes


def frame_stacks(meth):
    """The stacks of the method's frames by offset: javap prints frame_type and offset_delta; the first frame's offset is its delta, the next
    ones delta + 1 after the previous (JVMS 4.7.4). same_locals_1_stack_item frames (64 to 127) carry the delta in the type."""
    return meth.get('_stacks', {})


def method(cls, name, desc=None):
    got = [m for m in cls['methods'] if m['name'] == name and (desc is None or m['desc'] == desc)]
    return got[0] if len(got) == 1 else None


def insn(meth, off):
    for o, mn, rest in meth['code']:
        if o == off:
            return mn, rest
    return None, None


def line_of(meth, off):
    best = None
    for line, o in meth['lines']:
        if o <= off and (best is None or o >= best[1]):
            best = (line, o)
    return best and best[0]


def closed_form(cls, meth):
    """L38.3 on one <clinit>: every instruction in the closed list, getstatic/putstatic naming D (javap omits the owner of D's own fields),
    ldc of int or long only, every branch forward."""
    probs = []
    for off, mn, rest in meth['code']:
        if mn not in CLOSED:
            probs.append('%s at %d outside the closed list' % (mn, off))
        if mn in ('getstatic', 'putstatic') and '// Field ' in rest and '.' in rest.split('// Field ')[1].split(':')[0]:
            probs.append('%s at %d names another class: %s' % (mn, off, rest))
        if mn.startswith('ldc') and not re.search(r'// (int|long) ', rest):
            probs.append('%s at %d of a constant that is not int or long: %s' % (mn, off, rest))
        if (mn.startswith('if') or mn.startswith('goto')) and int(rest.split()[0]) <= off:
            probs.append('%s at %d branches backward' % (mn, off))
    return probs


class Facts:
    def __init__(self):
        self.fails = 0
        self.oks = 0

    def check(self, cond, what):
        if cond:
            self.oks += 1
        else:
            self.fails += 1
            print('FAIL ' + what)

    def holder(self, c, name, version, final=True):
        self.check(c is not None, '%s: class missing' % name)
        if c is None:
            return
        self.check(c['version'] == version, '%s: major %s, wanted %d' % (name, c['version'], version))
        self.check(c['super'] == 'java/lang/Object' and c['interfaces'] == 0, '%s: super %s, %s interfaces (L38.2: Object, none)' % (name, c['super'], c['interfaces']))
        self.check(not final or 'ACC_FINAL' in c['flags'], '%s: not final' % name)
        t = c['fields'].get('T')
        self.check(t is not None and t['desc'] == '[I' and {'ACC_STATIC', 'ACC_FINAL'} <= t['flags'], '%s: field T %s' % (name, t and (t['desc'], sorted(t['flags']))))

    def clinit(self, c, name, handlers=0):
        cl = [m for m in c['methods'] if m['name'] == '<clinit>']
        self.check(len(cl) >= 1, '%s: no <clinit>' % name)
        m = [x for x in cl if x['desc'] == '()V']
        self.check(len(m) == 1, '%s: %d <clinit>()V' % (name, len(m)))
        if not m:
            return None
        probs = closed_form(c, m[0])
        self.check(not probs, '%s.<clinit>()V against L38.3: %s' % (name, probs))
        self.check(len(m[0]['handlers']) == handlers, '%s.<clinit>()V has %d exception-table entries, wanted %d' % (name, len(m[0]['handlers']), handlers))
        return m[0]

    def reader(self, c, mname, owner, field='T'):
        m = method(c, mname)
        self.check(m is not None, '%s: no method %s' % (c['name'], mname))
        if m:
            mn, rest = insn(m, 0)
            self.check(mn == 'getstatic' and rest.endswith('// Field %s%s:[I' % (owner + '.' if owner else '', field)),
                       '%s.%s at 0: %s %s, wanted getstatic of %s%s:[I' % (c['name'], mname, mn, rest, owner + '.' if owner else '', field))
        return m


def main():
    args = sys.argv[1:]
    root = args[0]
    built = os.path.join(root, 'build', 'fixtures')
    if '--built' in args:
        built = args[args.index('--built') + 1]
    f = Facts()

    def load(comp, stem, classes):
        cp = os.path.join(built, comp, stem)
        return parse(javap(cp, classes))

    # L38.3: a handler
    cs = load('assembler', 'java/spec/StaticClinitHandler', ['spec.StaticClinitHandler', 'spec.ChHolder', 'spec.ChClean'])
    h, cl = cs.get('spec.ChHolder'), cs.get('spec.ChClean')
    f.holder(h, 'ChHolder', 52); f.holder(cl, 'ChClean', 52)
    m = f.clinit(h, 'ChHolder', handlers=1)
    if m:
        f.check(m['handlers'] == [('0', '20', '21', 'any')], 'ChHolder.<clinit> exception table %s, wanted one entry 0 20 21 any' % m['handlers'])
        f.check([x[1] for x in m['code'] if x[0] >= 21] == ['pop', 'return'], 'ChHolder.<clinit> handler code %s, wanted pop, return' % [x[1] for x in m['code'] if x[0] >= 21])
    f.clinit(cl, 'ChClean', handlers=0)
    f.reader(cs['spec.StaticClinitHandler'], 'at', 'spec/ChHolder'); f.reader(cs['spec.StaticClinitHandler'], 'cleanAt', 'spec/ChClean')
    # L38.3: a second <clinit>
    cs = load('assembler', 'java/spec/StaticClinitSecond', ['spec.StaticClinitSecond', 'spec.CsHolder', 'spec.CsClean'])
    h, cl = cs.get('spec.CsHolder'), cs.get('spec.CsClean')
    f.holder(h, 'CsHolder', 49); f.holder(cl, 'CsClean', 49)
    f.clinit(h, 'CsHolder'); f.clinit(cl, 'CsClean')
    two = [m for m in h['methods'] if m['name'] == '<clinit>']
    f.check([m['desc'] for m in two] == ['()V', '(I)V'], 'CsHolder: methods named <clinit> %s, wanted ()V then (I)V' % [m['desc'] for m in two])
    f.check(len(two) == 2 and [x[1] for x in two[1]['code']] == ['nop', 'return'], 'CsHolder.<clinit>(I)V code %s, wanted nop, return' % (len(two) == 2 and [x[1] for x in two[1]['code']]))
    f.check(len([m for m in cl['methods'] if m['name'] == '<clinit>']) == 1, 'CsClean: more than one <clinit>')
    f.reader(cs['spec.StaticClinitSecond'], 'at', 'spec/CsHolder'); f.reader(cs['spec.StaticClinitSecond'], 'cleanAt', 'spec/CsClean')
    # L38.4: the loader
    cs = load('assembler', 'java/spec/StaticLoaderReuse', ['spec.StaticLoaderReuse', 'spec.LrA', 'spec.LrB'])
    for name, other in (('LrA', 'LrB'), ('LrB', 'LrA')):
        c = cs.get('spec.' + name)
        f.holder(c, name, 49); f.clinit(c, name)
        j = method(c, 'j')
        f.check(j is not None and j['desc'] == '(Lspec/%s;I)V' % other, '%s.j descriptor %s' % (name, j and j['desc']))
        if j:
            mn = [x[1] for x in j['code']]
            f.check(mn == ['iload_1', 'ifeq', 'aload_0', 'goto', 'ldc', 'pop', 'return'] and '// String s' in insn(j, 8)[1], '%s.j code %s: wanted the join of aload_0 (an %s) and ldc String at one pop' % (name, mn, other))
            f.check(not j['frames'], '%s.j has StackMapTable frames at major 49' % name)
    f.reader(cs['spec.StaticLoaderReuse'], 'atA', 'spec/LrA'); f.reader(cs['spec.StaticLoaderReuse'], 'atB', 'spec/LrB')
    # L38.2: writers
    cs = load('assembler', 'java/spec/StaticWriterUncalled', ['spec.StaticWriterUncalled', 'spec.WuHolder', 'spec.WuClean'])
    h, cl = cs.get('spec.WuHolder'), cs.get('spec.WuClean')
    f.holder(h, 'WuHolder', 52); f.holder(cl, 'WuClean', 52); f.clinit(h, 'WuHolder'); f.clinit(cl, 'WuClean')
    st = method(h, 'stash')
    f.check(st is not None and st['desc'] == '()V' and insn(st, 3) == ('putstatic', insn(st, 3)[1]) and insn(st, 3)[1].endswith('// Field T:[I'), 'WuHolder.stash: %s' % (st and st['code']))
    f.check(not any('stash' in rest for c in cs.values() for m in c['methods'] for _, mn, rest in m['code'] if mn.startswith('invoke')), 'something in the listing calls stash')
    f.check([m['name'] for m in cl['methods']] == ['<clinit>'], 'WuClean methods %s' % [m['name'] for m in cl['methods']])
    f.reader(cs['spec.StaticWriterUncalled'], 'at', 'spec/WuHolder'); f.reader(cs['spec.StaticWriterUncalled'], 'cleanAt', 'spec/WuClean')
    cs = load('assembler', 'java/spec/StaticWriterViaSubclass', ['spec.StaticWriterViaSubclass', 'spec.WswHolder', 'spec.WswSub', 'spec.WswClean'])
    h, sub, cl = cs.get('spec.WswHolder'), cs.get('spec.WswSub'), cs.get('spec.WswClean')
    f.holder(h, 'WswHolder', 52, final=False); f.holder(cl, 'WswClean', 52); f.clinit(h, 'WswHolder'); f.clinit(cl, 'WswClean')
    pk = method(h, 'poke')
    f.check(pk is not None and pk['desc'] == '()V' and insn(pk, 3)[0] == 'putstatic' and insn(pk, 3)[1].endswith('// Field spec/WswSub.T:[I'), 'WswHolder.poke: %s' % (pk and pk['code']))
    f.check(sub is not None and sub['super'] == 'spec/WswHolder' and not sub['fields'] and not sub['methods'], 'WswSub: super %s, fields %s' % (sub and sub['super'], sub and list(sub['fields'])))
    f.check(not any('poke' in rest for c in cs.values() for m in c['methods'] for _, mn, rest in m['code'] if mn.startswith('invoke')), 'something in the listing calls poke')
    f.check([m['name'] for m in cl['methods']] == ['<clinit>'], 'WswClean methods %s' % [m['name'] for m in cl['methods']])
    f.reader(cs['spec.StaticWriterViaSubclass'], 'at', 'spec/WswHolder'); f.reader(cs['spec.StaticWriterViaSubclass'], 'cleanAt', 'spec/WswClean')
    # L38.2: a JDK superclass
    for comp in ('javac', 'ecj'):
        cs = load(comp, 'java/spec/StaticJdkSuper', ['spec.StaticJdkSuper'])
        c = cs['spec.StaticJdkSuper']
        f.check(c['super'] == 'java/util/ArrayList' and c['interfaces'] == 0, '%s StaticJdkSuper: super %s' % (comp, c['super']))
        t = c['fields'].get('TABLE')
        f.check(t is not None and t['desc'] == '[I' and {'ACC_STATIC', 'ACC_FINAL'} <= t['flags'], '%s StaticJdkSuper.TABLE %s' % (comp, t and t['desc']))
        m = method(c, '<clinit>', '()V')
        f.check(m is not None and not closed_form(c, m), '%s StaticJdkSuper.<clinit>: %s' % (comp, m and closed_form(c, m)))
        a = f.reader(c, 'tableAt', None, 'TABLE'); b = f.reader(c, 'tableLen', None, 'TABLE')
        f.check(a and line_of(a, 0) == 25 and b and line_of(b, 0) == 29, '%s StaticJdkSuper lines %s %s, wanted 25 and 29' % (comp, a and line_of(a, 0), b and line_of(b, 0)))
    # 2.7: B = A
    for comp, stem, cname, al in (('javac', 'java/spec/StaticTableUnreadAlias', 'spec.StaticTableUnreadAlias', 34), ('ecj', 'java/spec/StaticTableUnreadAlias', 'spec.StaticTableUnreadAlias', 34),
                                  ('kotlinc', 'kotlin/spec/StaticTableUnreadAlias', 'spec.StaticTableUnreadAliasKt', 24)):
        c = load(comp, stem, [cname])[cname]
        for fld in 'ABC':
            x = c['fields'].get(fld)
            f.check(x is not None and x['desc'] == '[I' and {'ACC_STATIC', 'ACC_FINAL'} <= x['flags'], '%s %s.%s %s' % (comp, cname, fld, x and (x['desc'], sorted(x['flags']))))
        m = method(c, '<clinit>', '()V')
        code = m['code'] if m else []
        pairs = [(code[i][1], code[i][2], code[i + 1][1], code[i + 1][2]) for i in range(len(code) - 1)]
        f.check(any(p[0] == 'getstatic' and p[1].endswith('// Field A:[I') and p[2] == 'putstatic' and p[3].endswith('// Field B:[I') for p in pairs), '%s %s.<clinit>: no getstatic A then putstatic B' % (comp, cname))
        a = f.reader(c, 'aAt', None, 'A'); f.reader(c, 'cAt', None, 'C')
        f.check(a and line_of(a, 0) == al, '%s aAt line %s, wanted %d' % (comp, a and line_of(a, 0), al))
    # E2 item 3 and L15: the merge
    for comp, stem, cname, pins in (('javac', 'java/spec/JdkArraycopyObjectOperand', 'spec.JdkArraycopyObjectOperand', {'fromMerge': (9, 14, 25), 'intoMerge': (11, 14, 29)}),
                                    ('ecj', 'java/spec/JdkArraycopyObjectOperand', 'spec.JdkArraycopyObjectOperand', {'fromMerge': (9, 14, 25), 'intoMerge': (11, 14, 29)}),
                                    ('kotlinc', 'kotlin/spec/JdkArraycopyObjectOperand', 'spec.JdkArraycopyObjectOperandKt', {'fromMerge': (27, 32, 18), 'intoMerge': (29, 32, 22)})):
        c = load(comp, stem, [cname])[cname]
        for mname, (join, call, line) in pins.items():
            m = method(c, mname)
            f.check(m is not None, '%s %s.%s missing' % (comp, cname, mname))
            if not m:
                continue
            f.check(insn(m, join)[0] == 'iconst_0', '%s %s: at %d %s, wanted iconst_0' % (comp, mname, join, insn(m, join)))
            f.check(insn(m, call) == ('invokestatic', insn(m, call)[1]) and insn(m, call)[1].endswith('// Method java/lang/System.arraycopy:(Ljava/lang/Object;ILjava/lang/Object;II)V'), '%s %s: at %d %s' % (comp, mname, call, insn(m, call)))
            gotos = [(o, int(rest.split()[0])) for o, mn, rest in m['code'] if mn == 'goto']
            f.check(any(t == join for _, t in gotos), '%s %s: no goto to %d' % (comp, mname, join))
            # the two arms: the instruction before the goto and the instruction before the join (the fall-through arm)
            g = [o for o, t in gotos if t == join][0] if any(t == join for _, t in gotos) else None
            before = {o: (mn, rest) for o, mn, rest in m['code']}
            offs = sorted(before)
            def prev(o):
                i = offs.index(o)
                return before[offs[i - 1]] if i > 0 else (None, None)
            arm1, arm2 = prev(g) if g is not None else (None, None), prev(join)
            params = re.findall(r'\[?[ZBSCIJ]|L[^;]*;', m['desc'][1:m['desc'].index(')')])
            slots, i = {}, 0
            for p in params:
                slots[i] = p
                i += 2 if p in ('J', 'D') else 1
            def slot(a):
                if a[0] is None or not a[0].startswith('aload'):
                    return None
                return int(a[0].split('_')[1]) if '_' in a[0] else int(a[1].split()[0])
            types = {slots.get(slot(arm1)), slots.get(slot(arm2))}
            f.check(types == {'[I', '[J'}, '%s %s: the arms %s %s load %s, wanted [I and [J' % (comp, mname, arm1, arm2, types))
            # JVMS 4.10.1.2: the supertypes of two array types of different primitive components are Object, Cloneable and Serializable; javac's frame
            # says Object, ECJ's Serializable (observed; neither is a primitive array or an object class of the fixture, L15 "another reference")
            f.check(any(re.search(r'class java/(lang/Object|lang/Cloneable|io/Serializable)$', st) for _, st in m['frames'].values()),
                    '%s %s: no frame with Object, Cloneable or Serializable on top of the stack (%s)' % (comp, mname, m['frames']))
            f.check(line_of(m, join) == line and line_of(m, call) == line, '%s %s: lines %s %s, wanted %d' % (comp, mname, line_of(m, join), line_of(m, call), line))
    # ownership.md 5.2 statics: the stores and the calls
    for comp, stem, cname, kt in (('javac', 'java/ownership/OwnStaticRowStored', 'ownership.OwnStaticRowStored', False), ('ecj', 'java/ownership/OwnStaticRowStored', 'ownership.OwnStaticRowStored', False),
                                  ('kotlinc', 'kotlin/ownership/OwnStaticRowStored', 'ownership.OwnStaticRowStoredKt', True)):
        c = load(comp, stem, [cname])[cname]
        cr = method(c, 'copyRow')
        f.check(cr and not [x for x in cr['code'] if x[1] == 'aastore'] and len([x for x in cr['code'] if x[1] == 'iastore']) == (2 if kt else 4) and any(x[1] == 'getstatic' and x[2].endswith('// Field M:[[I') for x in cr['code']),
                '%s copyRow: stores %s' % (comp, cr and [x[1] for x in cr['code'] if x[1].endswith('store')]))
        for mname, lines in ((('installTwice', (33, 34)),) if kt else (('wrapTwice', (42, 43)), ('installTwice', (48, 49)))):
            m = method(c, mname)
            st = [o for o, mn, _ in m['code'] if mn == 'aastore'] if m else []
            f.check(m and len(st) == 2 and tuple(line_of(m, o) for o in st) == lines, '%s %s: aastore at %s lines %s, wanted two at lines %s' % (comp, mname, st, m and [line_of(m, o) for o in st], lines))
            rows = [i for i, (o, mn, rest) in enumerate(m['code']) if mn == 'aaload' and i >= 2 and m['code'][i - 2][1] == 'getstatic' and m['code'][i - 2][2].endswith('// Field M:[[I')] if m else []
            f.check(len(rows) == 2, '%s %s: %d row reads of M (getstatic M, iload, aaload), wanted 2' % (comp, mname, len(rows)))
    for comp, stem, cname, lines in (('javac', 'java/ownership/OwnStaticTablePassedToReader', 'ownership.OwnStaticTablePassedToReader', (50, 52, 54)),
                                     ('ecj', 'java/ownership/OwnStaticTablePassedToReader', 'ownership.OwnStaticTablePassedToReader', (50, 52, 54)),
                                     ('kotlinc', 'kotlin/ownership/OwnStaticTablePassedToReader', 'ownership.OwnStaticTablePassedToReaderKt', (46, 48, 50))):
        c = load(comp, stem, [cname])[cname]
        for mname, callee, line in zip(('passClean', 'passSame', 'passOther'), ('mix', 'mixT', 'mixM'), lines):
            m = method(c, mname)
            # kotlinc's Intrinsics.checkNotNullParameter calls are not the fixture's; javap prints a call of the same class without its owner
            calls = [(i, o, rest) for i, (o, mn, rest) in enumerate(m['code']) if mn == 'invokestatic' and 'kotlin/jvm/internal/Intrinsics' not in rest] if m else []
            args = [(m['code'][i - 2][1:], m['code'][i - 1][1:]) for i, _, _ in calls] if m else []
            f.check(m and len(calls) == 1 and re.search(r'// Method (\S+\.)?%s:\(\[I\[I\)I$' % callee, calls[0][2]) and line_of(m, calls[0][1]) == line
                    and args[0][0][0] == 'getstatic' and args[0][0][1].endswith('// Field T:[I') and args[0][1][0] == 'aload_0',
                    '%s %s: calls %s at line %s, arguments %s; wanted one call of %s(T, w) at line %d' % (comp, mname, calls, m and [line_of(m, o) for _, o, _ in calls], args, callee, line))
        for mname, fld in (('mix', None), ('mixT', 'T:[I'), ('mixM', 'M:[[I')):
            m = method(c, mname)
            gs = [rest for _, mn, rest in m['code'] if mn == 'getstatic'] if m else None
            f.check(m is not None and ((not gs) if fld is None else (len(gs) == 1 and gs[0].endswith('// Field ' + fld))), '%s %s reads %s, wanted %s' % (comp, mname, gs, fld))
    if f.fails == 0:
        print('ok   the class files of the 19 builds hold the facts of the text: %d checks' % f.oks)
    sys.exit(1 if f.fails else 0)


main()

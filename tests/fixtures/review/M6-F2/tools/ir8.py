#!/usr/bin/env python3
"""ir8.py <root> --built <dir> [--plant] <fixture>...

The reviewer's own derivation of the IR goldens of M6-F2's group-none builds, from `javap -v -c -p -s -l` of the class files and
docs/ir-spec.md, never from the tool. For each fixture and each compiler of its header, every lifted record of the IR golden (one
with a `body`) is lifted again here, and the document's `classes` are derived by 2.6's class set; the result must equal the golden
as a JSON value, record for record. The refused records are scan8.py's (section 7); this tool takes their place in the document
from the golden and checks only that they are refused.

The lifter here knows exactly the instructions of these accessors and constructors, by the rules that name them:
  aload (L30: slot 0 of an instance method is `this`; a parameter is its local), getfield and putfield (L32: `check.nonnull` of
  the receiver, then `assign(t, load field)` with a fresh temporary of the field's type, or `store field := v`), areturn and return
  (L8, L20), `invokespecial java/lang/Object.<init>()V` on `this` in a constructor (L33: no statement), and the `ldc` text entry
  with Kotlin's `Intrinsics.checkNotNullParameter` (L29: `check.nonnull` of the first argument, nothing else).
Any other instruction is reported FAIL `not derived`, never guessed. Names: 2.5 (rule 1 from the LocalVariableTable at offset 0,
rule 2's sanitizing, rule 3); temporaries `t<k>` (L3, L11); lines: L10 (the greatest start_pc not above, the later of two at one
offset, line 0 none). Flags: `nullable` and `unsigned` are false: Java writes false (section 1), and every reference type of the
Kotlin files is a non-null type (`IntArray`, read from the source; section 6a sets `nullable` only for a type marked nullable),
which this tool confirms by kotlinc's `@NotNull` on each such parameter, return and field.
Besides, for each stem, the javac and ecj goldens are equal but for `compiler`, and the kotlinc golden equals them but for
`compiler`, the lines, the parameters' names and the L29 tests of the parameters that kotlinc writes first (the pairs say the same).
--plant mutates an IR golden in memory, one plant at a time, and reports whether the comparison caught it.
"""
import copy
import json
import os
import re
import subprocess
import sys

JFLAGS = ['-J-XX:ActiveProcessorCount=1', '-J-XX:TieredStopAtLevel=1', '-J-XX:+UseSerialGC', '-J-XX:-UsePerfData']
L29_TEXT = {('kotlin/jvm/internal/Intrinsics', 'checkNotNullParameter', '(Ljava/lang/Object;Ljava/lang/String;)V'),
            ('kotlin/jvm/internal/Intrinsics', 'checkNotNullExpressionValue', '(Ljava/lang/Object;Ljava/lang/String;)V'),
            ('kotlin/jvm/internal/Intrinsics', 'checkNotNull', '(Ljava/lang/Object;Ljava/lang/String;)V')}

fails = []


def fail(msg):
    fails.append(msg)
    print('FAIL ' + msg)


class NotDerived(Exception):
    pass


def compilers_of(path):
    for ln in open(path, encoding='utf-8'):
        if not ln.startswith('//'):
            break
        if ln.startswith('// compilers: '):
            return [c.strip() for c in ln[len('// compilers: '):].split(',')]
    raise SystemExit('no compilers line in %s' % path)


# ---------------------------------------------------------------- javap -v of one class
_JAVAP = {}


def javap(cp, binary):
    if (cp, binary) in _JAVAP:
        return _JAVAP[(cp, binary)]
    out = subprocess.run(['javap'] + JFLAGS + ['-v', '-c', '-p', '-s', '-l', '-cp', cp, binary], capture_output=True, text=True)
    if out.returncode != 0:
        raise NotDerived('javap %s: %s' % (binary, out.stderr.strip()[:200]))
    _JAVAP[(cp, binary)] = out.stdout
    return out.stdout


def parse_class(text):
    """{'name', 'flags', 'super', 'fields': [(name, desc, flags, notnull)], 'methods': {(name, desc): meth}}"""
    cls = {'fields': [], 'methods': {}}
    lines = text.split('\n')
    m = re.search(r'^  this_class: #\d+\s+// (\S+)$', text, re.M)
    cls['name'] = m.group(1)
    m = re.search(r'^  super_class: #\d+\s+// (\S+)$', text, re.M)
    cls['super'] = m.group(1)
    m = re.search(r'^  flags: \(0x[0-9a-f]+\) (.*)$', text, re.M)
    cls['flags'] = set(x.strip() for x in m.group(1).split(','))
    body = text[text.index('\n{\n') + 3:]
    # members are separated by blank lines at two-space indentation
    for block in re.split(r'\n\n(?=  \S)', body):
        bl = block.split('\n')
        head = bl[0].strip()
        dm = re.search(r'^    descriptor: (\S+)$', block, re.M)
        fm = re.search(r'^    flags: \(0x[0-9a-f]+\)(.*)$', block, re.M)
        if not dm:
            continue
        desc = dm.group(1)
        flags = set(x.strip() for x in fm.group(1).split(',') if x.strip()) if fm else set()
        if not desc.startswith('('):
            name = head.rstrip(';').split()[-1]
            notnull = 'org.jetbrains.annotations.NotNull' in block
            cls['fields'].append((name, desc, flags, notnull))
            continue
        if head.startswith('static {}'):
            name = '<clinit>'
        else:
            before = head[:head.index('(')].split()[-1]
            name = '<init>' if before.replace('.', '/') == cls['name'] else before
        meth = {'name': name, 'desc': desc, 'flags': flags, 'code': [], 'lnt': [], 'lvt': [], 'block': block}
        sect = None
        for ln in bl[1:]:
            s = ln.strip()
            if s == 'Code:':
                sect = 'code'
                continue
            if s == 'LineNumberTable:':
                sect = 'lnt'
                continue
            if s == 'LocalVariableTable:':
                sect = 'lvt'
                continue
            if s.endswith(':') and not re.match(r'^\d+:', s) and not s.startswith('line '):
                sect = None
                continue
            if sect == 'code':
                im = re.match(r'^(\d+): (\w+)\s*(.*)$', s)
                if im:
                    meth['code'].append((int(im.group(1)), im.group(2), im.group(3)))
            elif sect == 'lnt':
                lm = re.match(r'^line (\d+): (\d+)$', s)
                if lm:
                    meth['lnt'].append((int(lm.group(2)), int(lm.group(1))))
            elif sect == 'lvt':
                vm = re.match(r'^(\d+)\s+(\d+)\s+(\d+)\s+(\S+)\s+(\S+)$', s)
                if vm:
                    meth['lvt'].append((int(vm.group(1)), int(vm.group(2)), int(vm.group(3)), vm.group(4), vm.group(5)))
        cls['methods'][(name, desc)] = meth
    return cls


def line_of(meth, at):
    best = None
    for start, line in meth['lnt']:  # L10: the greatest start_pc not above; of two at one offset, the later
        if start <= at and (best is None or start >= best[0]):
            best = (start, line)
    return None if best is None or best[1] == 0 else best[1]


def split_desc(desc):
    params, i = [], 1
    while desc[i] != ')':
        j = i
        while desc[j] == '[':
            j += 1
        if desc[j] == 'L':
            j = desc.index(';', j)
        params.append(desc[i:j + 1])
        i = j + 1
    return params, desc[i + 1:]


def sanitize(name, taken):
    """2.5, rules 2 and 3."""
    s = ''.join(ch if re.match(r'[A-Za-z0-9_]', ch) else '_' for ch in name)
    if not s or s[0].isdigit():
        s = '_' + s
    if s in taken:
        n = 1
        while '%s_%d' % (s, n) in taken:
            n += 1
        s = '%s_%d' % (s, n)
    taken.add(s)
    return s


def flags(t):
    return {'nullable': False, 'unsigned': False}


# ---------------------------------------------------------------- the lift of one method (only the rules named above)
def lift(cls, meth, kotlin):
    problems = []
    static = 'ACC_STATIC' in meth['flags']
    ptypes, rtype = split_desc(meth['desc'])
    taken = set()
    params = []
    slot_name = {}
    slot = 0
    if not static:
        params.append(dict([('name', 'this'), ('type', 'L%s;' % cls['name'])] + list(flags(None).items())))
        taken.add('this')
        slot_name[0] = 'this'
        slot = 1
    for k, t in enumerate(ptypes):
        lv = [v for v in meth['lvt'] if v[2] == slot and v[0] == 0]
        nm = sanitize(lv[0][3] if lv else 'p%d' % k, taken)
        params.append(dict([('name', nm), ('type', t)] + list(flags(t).items())))
        slot_name[slot] = nm
        slot += 2 if t in ('J', 'D') else 1
    if kotlin:
        # 6a: false flags; kotlinc marks a non-null reference parameter and result @NotNull (javap prints them in order)
        refs = [t for t in ptypes if t[0] in 'L[']
        n_param_notnull = len(re.findall(r'^\s+parameter \d+:\n\s+\d+: #\d+\(\)\n\s+org\.jetbrains\.annotations\.NotNull', meth['block'], re.M))
        if n_param_notnull != len(refs):
            problems.append('%s: %d reference parameters, %d marked @NotNull (a nullable one would need a flag)' % (meth['name'], len(refs), n_param_notnull))
        if rtype[0] in 'L[' and 'org.jetbrains.annotations.NotNull' not in meth['block'].split('RuntimeInvisibleParameterAnnotations')[0]:
            problems.append('%s: a reference result not marked @NotNull' % meth['name'])
    stack, body, locals_, temps = [], [], [], [0]
    code = meth['code']

    def place_of(e):
        if e.get('k') != 'load':
            raise NotDerived('a receiver that is not a load of a local')
        return e['place']

    def temp(t):
        temps[0] += 1
        nm = 't%d' % temps[0]
        locals_.append({'name': nm, 'type': t})
        return nm

    def stmt(d, at):
        ln = line_of(meth, at)
        if ln is not None:
            d['line'] = ln
        body.append(d)

    for idx, (at, op, arg) in enumerate(code):
        mm = re.match(r'^aload(?:_(\d)| (\d+))$', op + ((' ' + arg.split()[0]) if op == 'aload' and arg else ''))
        if mm:
            s = int(mm.group(1) or mm.group(2))
            if s not in slot_name:
                raise NotDerived('aload of slot %d, which no parameter holds' % s)
            stack.append({'k': 'load', 'place': {'k': 'local', 'name': slot_name[s]}})
        elif op in ('ldc', 'ldc_w'):
            nxt = code[idx + 1] if idx + 1 < len(code) else None
            im = re.search(r'// Method (\S+)\.(\w+):(\S+)$', nxt[2]) if nxt and nxt[1] == 'invokestatic' else None
            if not ('// String ' in arg and im and (im.group(1), im.group(2), im.group(3)) in L29_TEXT and kotlin):
                raise NotDerived('an ldc that is not an L29 text entry at %d' % at)
            stack.append('TEXT')
        elif op == 'invokestatic':
            im = re.search(r'// Method (\S+)\.(\w+):(\S+)$', arg)
            key = (im.group(1), im.group(2), im.group(3))
            if key not in L29_TEXT or not kotlin:
                raise NotDerived('invokestatic %s.%s%s' % key)
            if stack.pop() != 'TEXT':
                raise NotDerived('an L29 call without its text entry')
            a = stack.pop()
            stmt({'k': 'check.nonnull', 'place': place_of(a)}, at)
        elif op == 'invokespecial':
            im = re.search(r'// Method (\S+)\."?([<>\w]+)"?:(\S+)$', arg)
            r = stack.pop()
            if not (im and im.group(1) == 'java/lang/Object' and im.group(2) == '<init>' and im.group(3) == '()V' and meth['name'] == '<init>'
                    and r == {'k': 'load', 'place': {'k': 'local', 'name': 'this'}}):
                raise NotDerived('invokespecial %s' % arg)
        elif op == 'getfield':
            fm = re.search(r'// Field (?:(\S+)\.)?(\w+):(\S+)$', arg)
            owner = fm.group(1) or cls['name']
            if owner != cls['name'] or fm.group(2) not in [f[0] for f in cls['fields']]:
                raise NotDerived('a field of another class (the resolution of L32 is not derived here)')
            a = stack.pop()
            p = place_of(a)
            stmt({'k': 'check.nonnull', 'place': p}, at)
            t = temp(fm.group(3))
            stmt({'k': 'assign', 'local': t, 'value': {'k': 'load', 'place': {'k': 'field', 'base': p, 'class': owner.replace('/', '.'), 'name': fm.group(2)}}}, at)
            stack.append({'k': 'load', 'place': {'k': 'local', 'name': t}})
        elif op == 'putfield':
            fm = re.search(r'// Field (?:(\S+)\.)?(\w+):(\S+)$', arg)
            owner = fm.group(1) or cls['name']
            if owner != cls['name'] or fm.group(2) not in [f[0] for f in cls['fields']]:
                raise NotDerived('a field of another class')
            v = stack.pop()
            a = stack.pop()
            p = place_of(a)
            stmt({'k': 'check.nonnull', 'place': p}, at)
            stmt({'k': 'store', 'place': {'k': 'field', 'base': p, 'class': owner.replace('/', '.'), 'name': fm.group(2)}, 'value': v}, at)
        elif op == 'areturn':
            stmt({'k': 'return', 'value': stack.pop()}, at)
        elif op == 'return':
            stmt({'k': 'return'}, at)
        else:
            raise NotDerived('instruction %s at %d' % (op, at))
    rec = {'id': '%s#%s%s' % (cls['name'].replace('/', '.'), meth['name'], meth['desc']), 'params': params,
           'ret': dict([('type', rtype)] + list(flags(rtype).items())), 'locals': locals_, 'body': body}
    return rec, problems


def class_record(cls, kotlin, problems):
    if 'ACC_INTERFACE' in cls['flags']:
        kind = 'interface'
    elif 'ACC_ABSTRACT' in cls['flags']:
        kind = 'abstract'
    elif 'ACC_FINAL' in cls['flags']:
        kind = 'final'
    else:
        kind = 'class'
    fields = []
    for name, desc, fl, notnull in cls['fields']:
        if 'ACC_STATIC' in fl:
            continue
        if kotlin and desc[0] in 'L[' and not notnull:
            problems.append('%s.%s: a reference field not marked @NotNull' % (cls['name'], name))
        fields.append({'name': name, 'type': desc, 'final': 'ACC_FINAL' in fl, 'nullable': False, 'unsigned': False})
    return {'name': cls['name'].replace('/', '.'), 'kind': kind, 'super': cls['super'].replace('/', '.'), 'fields': fields}


def derive(built, compiler, stem, golden):
    """the derived document (a JSON value) and the problems; refused records copied from the golden."""
    cp = os.path.join(built, compiler, stem)
    analysed = {}
    for dp, _, fs in os.walk(cp):
        for f in fs:
            if f.endswith('.class'):
                rel = os.path.relpath(os.path.join(dp, f), cp)[:-6]
                if not rel.startswith('META-INF'):
                    analysed[rel] = None
    problems = []
    kotlin = compiler == 'kotlinc'

    def get(name):
        if analysed.get(name) is None:
            analysed[name] = parse_class(javap(cp, name.replace('/', '.')))
        return analysed[name]

    methods = []
    for r in golden['methods']:
        if 'refused' in r:
            # section 7 is scan8.py's: the reasons are taken as they are, the rest of the record is 2.4's
            methods.append({'id': r['id'], 'compiler': compiler, 'refused': r['refused']})
            continue
        cname, rest = r['id'].split('#', 1)
        name, desc = rest[:rest.index('(')], rest[rest.index('('):]
        cls = get(cname.replace('.', '/'))
        meth = cls['methods'].get((name, desc))
        if meth is None:
            problems.append('%s: no such method in the build' % r['id'])
            continue
        try:
            rec, p = lift(cls, meth, kotlin)
        except NotDerived as e:
            problems.append('%s: not derived: %s' % (r['id'], e))
            continue
        problems += ['%s %s' % (r['id'], x) for x in p]
        out = {'id': rec['id'], 'compiler': compiler, 'params': rec['params'], 'ret': rec['ret'], 'locals': rec['locals'], 'body': rec['body']}
        methods.append(out)
    # 2.6's class set: rule 1 (class types of params, ret, locals; the class of every field place), 2 (analysed superclasses),
    # 3 (object classes of fields), 4 (analysed subclasses of a member of kind `class`)
    members = set()
    for r in methods:
        if 'body' not in r:
            continue
        for t in [p['type'] for p in r['params']] + [r['ret']['type']] + [l['type'] for l in r['locals']]:
            if t.startswith('L') and t[1:-1] in analysed:
                members.add(t[1:-1])
        for c in re.findall(r'"k": "field", "base": .*?"class": "([^"]+)"', json.dumps(r['body'])):
            members.add(c.replace('.', '/'))
    changed = True
    while changed:
        changed = False
        for c in sorted(members):
            k = get(c)
            if k['super'] in analysed and k['super'] not in members:
                members.add(k['super'])
                changed = True
            for _, d, fl, _ in k['fields']:
                if d.startswith('L') and d[1:-1] in analysed and d[1:-1] not in members and 'ACC_STATIC' not in fl:
                    members.add(d[1:-1])
                    changed = True
        for a in sorted(analysed):
            k = get(a)
            if k['super'] in members and a not in members and class_record(get(k['super']), kotlin, []).get('kind') == 'class':
                members.add(a)
                changed = True
    doc = {'schema': 'achates-ir/0.1', 'methods': sorted(methods, key=lambda r: r['id'].encode('utf-8'))}
    if members:
        doc['classes'] = [class_record(get(c), kotlin, problems) for c in sorted(members, key=lambda c: c.replace('/', '.').encode('utf-8'))]
    return doc, problems


def compare(built, compiler, stem, golden, where):
    doc, problems = derive(built, compiler, stem, golden)
    problems = ['%s %s' % (where, p) for p in problems]
    if doc.get('schema') != golden.get('schema'):
        problems.append('%s: schema' % where)
    gm = {r['id']: r for r in golden.get('methods', [])}
    dm = {r['id']: r for r in doc['methods']}
    if [r['id'] for r in golden.get('methods', [])] != [r['id'] for r in doc['methods']]:
        problems.append('%s: method ids or their order differ: golden %s, derived %s' % (where, list(gm), list(dm)))
    for i in dm:
        if i in gm and gm[i] != dm[i]:
            for k in ('compiler', 'params', 'ret', 'locals', 'body', 'outlines'):
                if gm[i].get(k) != dm[i].get(k):
                    problems.append('%s %s: %s derived %s, golden %s' % (where, i, k, json.dumps(dm[i].get(k), separators=(',', ':'))[:400],
                                                                      json.dumps(gm[i].get(k), separators=(',', ':'))[:400]))
            if set(gm[i]) != set(dm[i]):
                problems.append('%s %s: members %s, derived %s' % (where, i, sorted(gm[i]), sorted(dm[i])))
    if golden.get('classes') != doc.get('classes'):
        problems.append('%s: classes derived %s, golden %s' % (where, json.dumps(doc.get('classes'), separators=(',', ':')), json.dumps(golden.get('classes'), separators=(',', ':'))))
    if set(golden) != set(doc):
        problems.append('%s: document members %s, derived %s' % (where, sorted(golden), sorted(doc)))
    return problems


# ---------------------------------------------------------------- the pairs: the twins' IR says the same
def normal(doc, kotlin):
    d = copy.deepcopy(doc)
    for r in d['methods']:
        r.pop('compiler', None)
        if 'body' not in r:
            continue
        names = {}
        for k, p in enumerate(r['params']):
            if p['name'] != 'this':
                names[p['name']] = 'P%d' % k
                p['name'] = 'P%d' % k
        if kotlin:
            # L29: kotlinc tests each non-null reference parameter first, before any line
            while r['body'] and r['body'][0]['k'] == 'check.nonnull' and r['body'][0]['place'].get('name') in names and 'line' not in r['body'][0]:
                r['body'].pop(0)
        def rename(x):
            if isinstance(x, dict):
                if x.get('k') == 'local' and x.get('name') in names:
                    x['name'] = names[x['name']]
                for v in x.values():
                    rename(v)
            elif isinstance(x, list):
                for v in x:
                    rename(v)
        rename(r['body'])
        for s in r['body']:
            s.pop('line', None)
    return d


def pairs(root, fixtures, goldens):
    probs = []
    stems = {}
    for f in fixtures:
        rel = os.path.relpath(os.path.join(root, f), os.path.join(root, 'tests', 'fixtures'))
        stems.setdefault(os.path.basename(rel).rsplit('.', 1)[0], []).append(rel)
    n = 0
    for stem, rels in sorted(stems.items()):
        docs = {}
        for rel in rels:
            for c in compilers_of(os.path.join(root, 'tests', 'fixtures', rel)):
                docs[c] = goldens[(c, rel)]
        if 'javac' in docs and 'ecj' in docs:
            a, b = copy.deepcopy(docs['javac']), copy.deepcopy(docs['ecj'])
            for r in a['methods'] + b['methods']:
                r.pop('compiler', None)
            if a != b:
                probs.append('%s: the javac and ecj IR goldens differ beyond `compiler`' % stem)
            n += 1
        if 'kotlinc' in docs and 'javac' in docs:
            if normal(docs['kotlinc'], True) != normal(docs['javac'], False):
                probs.append('%s: the kotlinc IR golden and the Java twin\'s differ beyond compiler, lines, parameter names and L29\'s tests' % stem)
            n += 1
    return probs, n


PLANTS = [
    ('a getfield temporary renumbered t2', lambda d: [r.__setitem__('locals', [{'name': 't2', 'type': l['type']} for l in r['locals']]) for r in d['methods'] if r.get('locals')][:1]),
    ('the check.nonnull of a getfield receiver dropped', lambda d: [r['body'].pop(0) for r in d['methods'] if r.get('body') and r['body'][0]['k'] == 'check.nonnull' and r['body'][0].get('line')][:1]),
    ('a line moved on a return', lambda d: [s.__setitem__('line', s['line'] + 1) for r in d['methods'] for s in r.get('body', []) if s['k'] == 'return' and 'line' in s][:1]),
    ('a line given to Kotlin\'s parameter test', lambda d: [s.__setitem__('line', 1) for r in d['methods'] for s in r.get('body', []) if s['k'] == 'check.nonnull' and 'line' not in s][:1]),
    ('a parameter renamed', lambda d: [p.__setitem__('name', p['name'] + 'x') for r in d['methods'] for p in r.get('params', []) if p['name'] != 'this'][:1]),
    ('a field flagged nullable', lambda d: [f.__setitem__('nullable', True) for c in d.get('classes', []) for f in c['fields']][:1]),
    ('a final field written as not final', lambda d: [f.__setitem__('final', not f['final']) for c in d.get('classes', []) for f in c['fields']][:1]),
    ('the class kind `class` for a final class', lambda d: [c.__setitem__('kind', 'class') for c in d.get('classes', [])][:1]),
    ('the class record dropped', lambda d: d.pop('classes', None)),
    ('a class record for the driver added', lambda d: d.setdefault('classes', []).append({'name': 'ownership.Zz', 'kind': 'final', 'super': 'java.lang.Object', 'fields': []})),
    ('the stored value replaced by a field load', lambda d: [s.__setitem__('value', {'k': 'load', 'place': {'k': 'field', 'base': {'k': 'local', 'name': 'this'}, 'class': s['place']['class'], 'name': s['place']['name']}}) for r in d['methods'] for s in r.get('body', []) if s['k'] == 'store'][:1]),
    ('a return without its value', lambda d: [s.pop('value') for r in d['methods'] for s in r.get('body', []) if s['k'] == 'return' and 'value' in s][:1]),
    ('the compiler of a record changed', lambda d: [r.__setitem__('compiler', 'javac' if r['compiler'] != 'javac' else 'ecj') for r in d['methods']][:1]),
    ('a refused record given a body', lambda d: [r.__setitem__('body', []) for r in d['methods'] if 'refused' in r][:1]),
    ('the field place\'s class respelled with slashes', lambda d: [s['place'].__setitem__('class', s['place']['class'].replace('.', '/')) for r in d['methods'] for s in r.get('body', []) if s['k'] == 'store'][:1]),
]


def main():
    args = sys.argv[1:]
    root = os.path.abspath(args.pop(0))
    built = os.path.join(root, 'build', 'fixtures')
    plant = False
    fixtures = []
    while args:
        a = args.pop(0)
        if a == '--built':
            built = os.path.abspath(args.pop(0))
        elif a == '--plant':
            plant = True
        else:
            fixtures.append(a)
    exp = os.path.join(root, 'tests', 'fixtures', 'expected', 'ir')
    goldens = {}
    builds = lifted = caught = 0
    for f in fixtures:
        rel = os.path.relpath(os.path.join(root, f), os.path.join(root, 'tests', 'fixtures'))
        stem = rel.rsplit('.', 1)[0]
        for c in compilers_of(os.path.join(root, f)):
            where = '%s %s' % (c, rel)
            golden = json.load(open(os.path.join(exp, c, stem + '.ir.json')))
            goldens[(c, rel)] = golden
            builds += 1
            lifted += sum(1 for r in golden['methods'] if 'body' in r)
            for p in compare(built, c, stem, golden, where):
                fail(p)
            if plant:
                for name, mut in PLANTS:
                    g2 = copy.deepcopy(golden)
                    before = json.dumps(g2, sort_keys=True)
                    mut(g2)
                    if json.dumps(g2, sort_keys=True) == before:
                        continue
                    if compare(built, c, stem, g2, where):
                        caught += 1
                    else:
                        fail('plant NOT caught (%s): %s' % (where, name))
    probs, npairs = pairs(root, fixtures, goldens)
    for p in probs:
        fail(p)
    if plant:
        # the pairs check must see a twin that says something else
        g = copy.deepcopy(goldens)
        k = [x for x in g if x[0] == 'kotlinc' and any('body' in r for r in g[x]['methods'])][0]
        [s.__setitem__('k', 'check.nonnull') for r in g[k]['methods'] for s in r.get('body', []) if s['k'] == 'assign'][:1]
        g[k]['methods'][0]['body'].append({'k': 'return'})
        if pairs(root, fixtures, g)[0]:
            caught += 1
        else:
            fail('plant NOT caught: a kotlinc body that says more than its Java twin\'s')
    if not fails:
        print('ok   %d builds: the IR goldens equal the documents derived from the class files (%d lifted records, their classes); %d twin comparisons agree' % (builds, lifted, npairs))
    if plant:
        print('ok   %d plants caught' % caught)
    return 1 if fails else 0


if __name__ == '__main__':
    sys.exit(main())

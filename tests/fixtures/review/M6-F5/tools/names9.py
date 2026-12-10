#!/usr/bin/env python3
"""names9.py <root> --built DIR [--plant] FILE...
   names9.py <root> --probe MANIFEST DOCUMENT CLASSDIR PINS [--plant]

The class-name guard of docs/ownership.md section 3, derived again from the class files for UnsupClassNameGrammar (the listing and
its Kotlin twin) and for the reviewer's probe probes/Probes9Names.asm. Nothing is read from the tool but the goldens it judges.
  1. The class records. javap of the build gives every analysed class: its name, kind (ir-spec 2.6: `final` with ACC_FINAL, `class`,
     `abstract`, `interface`), super and fields (name, descriptor, final). The class set is 2.6's rules 1 to 4 over the methods of the
     document: the classes that a parameter, result, local or `const` names, the class of every field place and `new`, superclasses,
     field classes and the direct subclasses of a member of kind `class`. The IR's `classes` must be exactly those records.
  2. The type classes (section 3). A plain class is a final class (kind final, super Object or Record) or a leaf class (kind class,
     super Object, no record names it as super), and its binary name is ASCII identifier segments `[A-Za-z_$][A-Za-z0-9_$]*`: the
     guard is applied before the fixed point, so a field of a refused class makes its containing class open too. Value and owned
     classes are the least fixed point of rules 1 and 2; every other class is open.
  3. Each method's own reasons: `UNSUPPORTED_TYPE:<descriptor>` for each distinct descriptor of an open class among its parameters
     (`this` included), result, locals and constants, no line (section 3, "Everything else"; section 7: one reason for each, none with
     a line). The locals and constants come from a small abstract run of the bytecode: the result of `new`, of a field read and of a
     call; an `aconst_null` takes the type of the parameter it is passed for; L29's text entry (`ldc` then `checkNotNullParameter`) is
     no value. A parameter of an array of classes is the lifter's UNSUPPORTED_TYPE (section 1's types), copied by the checker.
     S is the methods with no own reason; S* the largest subset whose lifted callees are in S*; a method of S outside S* has exactly
     UNKNOWN_EXTERNAL:<callee id> at each such call's line; a method outside S has exactly its own reasons (section 8, "Callees").
  4. Every manifest entry's status and reasons equal the derived ones; an accepted entry's callees are its lifted callees, and it lists
     `closed_world` exactly when its activation names a leaf class (section 8). For the two fixture files the accepted entries are
     also equal to the hand pins below (ACCEPTED), every member.
  5. --probe: the same derivation for the probe's document and manifest, and each line of PINS (id, status, reasons as JSON, written
     from the texts before the run) equal to the manifest and to the derivation.
Exit 0 when all hold. --plant runs the judge again with one fault planted in memory at a time (the guard off, the guard after the
fixed point, a Unicode or case-folding guard, a reason moved to the field's class, closed_world added, a record changed or dropped,
a closure reason added to a method outside S); a plant that is not caught is a FAIL.
"""
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import scan9  # noqa: E402  (its javap reader: parse_class, load_classes)

SCALARS = {'Z', 'B', 'S', 'C', 'I', 'J'}
ASCII_SEGMENT = re.compile(r'[A-Za-z_$][A-Za-z0-9_$]*')
# the two fixture files' accepted entries, written from docs/ownership.md section 8 and docs/naming.md ("Names") before the run
ACCEPTED = {
    'spec.Module_info#<init>(I)V': {'lean': 'spec.Module_info.new', 'status': 'ACCEPTED', 'reads': [], 'writes': [],
                                    'returns': {'kind': 'fresh', 'updated': []}, 'assumes': ['clinit_ok', 'no_stack_overflow', 'no_oom'],
                                    'externals': [], 'callees': [], 'hazards': []},
    '#useUnderscore(I)I': {'status': 'ACCEPTED', 'reads': [], 'writes': [], 'returns': {'kind': 'value', 'updated': []},
                           'assumes': ['clinit_ok', 'no_stack_overflow', 'no_oom'], 'externals': [],
                           'callees': ['spec.Module_info#<init>(I)V'], 'hazards': []},
}

# the guard; the plants replace it
GUARD = {'mode': 'before'}


def spellable(name):
    mode = GUARD['mode']
    if mode == 'unicode':  # a wrong reading: Unicode identifier segments
        return all(re.fullmatch(r'[^\W\d][\w$]*|\$[\w$]*', seg) for seg in name.split('.'))
    if mode == 'casefold':  # a wrong reading: the ASCII class matched case-insensitively (U+212A, U+017F match then)
        return all(re.fullmatch(r'[a-z_$][a-z0-9_$]*', seg, re.IGNORECASE) for seg in name.split('.'))
    return all(ASCII_SEGMENT.fullmatch(seg) for seg in name.split('.'))


class NotDerived(Exception):
    pass


def kind_of(c):
    if c.kind == 'interface':
        return 'interface'
    if 'abstract' in c.mods:
        return 'abstract'
    if 'final' in c.mods:
        return 'final'
    return 'class'


def dotted(slash):
    return slash.replace('/', '.')


def cls_of(desc):
    return desc[1:-1] if desc.startswith('L') and desc.endswith(';') else None


# ---------------------------------------------------------------- the bytecode's value types
def value_types(meth):
    """[(descriptor, kind)] of the values a method's parameters, result, locals and constants have, and its calls
    [(owner, name, desc, line)]; kind is 'param', 'ret', 'local' or 'const'."""
    ps, ret = scan9.split_params(meth.desc)
    out = []
    static = 'static' in meth.mods
    if not static:
        out.append(('L%s;' % meth.cls.name, 'param'))
    out += [(p, 'param') for p in ps]
    if ret != 'V':
        out.append((ret, 'ret'))
    calls = []
    stack = []
    code = meth.code
    for k, x in enumerate(code):
        m = scan9.normalize(x.mnem)
        if m in ('aload', 'iload'):
            stack.append(('ref' if m == 'aload' else 'I', None))
        elif m in ('iconst', 'bipush', 'sipush'):
            stack.append(('I', None))
        elif m == 'aconst_null':
            stack.append(('null', None))
        elif m == 'ldc':
            nxt = code[k + 1] if k + 1 < len(code) else None
            if '// String ' in x.operand and nxt is not None and nxt.mnem == 'invokestatic' and 'kotlin/jvm/internal/Intrinsics.checkNotNull' in nxt.operand:
                stack.append(('text', None))  # L29: a text entry, no expression and no type
            else:
                raise NotDerived('an ldc at %d' % x.at)
        elif m == 'new':
            c = scan9.parse_classref(x.operand)
            out.append(('L%s;' % c, 'local'))
            stack.append(('L%s;' % c, None))
        elif m == 'dup':
            stack.append(stack[-1])
        elif m in ('getfield', 'getstatic'):
            f = scan9.parse_field(x.operand, meth.cls.name)
            if m == 'getfield':
                stack.pop()
            if f[2] not in SCALARS:
                out.append((f[2], 'local'))
            stack.append((f[2], None))
        elif m == 'putfield':
            stack.pop()
            stack.pop()
        elif m in ('invokestatic', 'invokespecial', 'invokevirtual'):
            o, n, d = scan9.parse_member(x.operand, meth.cls.name)
            aps, ar = scan9.split_params(d)
            args = [stack.pop() for _ in aps][::-1]
            if m != 'invokestatic':
                stack.pop()
            if o == 'kotlin/jvm/internal/Intrinsics' and n == 'checkNotNullParameter':
                pass  # L29: check.nonnull of the parameter, no call
            elif o == 'java/lang/Object' and n == '<init>':
                pass  # L33: no call
            else:
                for (t, _), p in zip(args, aps):
                    if t == 'null' and p not in SCALARS:
                        out.append((p, 'const'))  # a null constant takes the type of its place
                calls.append((o, n, d, meth.line_of(x.at)))
                if ar != 'V':
                    if ar not in SCALARS:
                        out.append((ar, 'local'))
                    stack.append((ar, None))
        elif m == 'arraylength':
            stack.pop()
            stack.append(('I', None))
        elif m in ('imul', 'iadd', 'isub'):
            stack.pop()
            stack.pop()
            stack.append(('I', None))
        elif m in ('ireturn', 'areturn', 'return', 'pop'):
            if m != 'return':
                stack.pop()
        else:
            raise NotDerived('an instruction %s at %d' % (x.mnem, x.at))
    return out, calls


# ---------------------------------------------------------------- the class set and the type classes
def class_set(classes, methods):
    """ir-spec 2.6, the class set: rules 1 to 4 over the analysed classes `classes` (slash name -> scan9.Cls)."""
    s = set()
    todo = []
    for meth in methods:
        types, _ = value_types(meth)
        for t, _ in types:
            c = cls_of(t)
            if c in classes:
                todo.append(c)
        for x in meth.code:
            if x.mnem in ('getfield', 'putfield', 'getstatic', 'putstatic'):
                o = scan9.parse_field(x.operand, meth.cls.name)[0]
                if o in classes:
                    todo.append(o)
    while todo:
        c = todo.pop()
        if c in s:
            continue
        s.add(c)
        k = classes[c]
        if k.super in classes:
            todo.append(k.super)  # rule 2
        for d, mods in k.fields.values():
            if 'static' not in mods and cls_of(d) in classes:
                todo.append(cls_of(d))  # rule 3
        if kind_of(k) == 'class':
            todo += [n for n, o in classes.items() if o.super == c]  # rule 4
    return s


def records_of(classes, names):
    out = []
    for c in sorted(names, key=lambda n: dotted(n).encode('utf-8')):
        k = classes[c]
        fields = [{'name': n, 'type': d, 'final': 'final' in mods, 'nullable': False, 'unsigned': False}
                  for n, (d, mods) in k.fields.items() if 'static' not in mods]
        out.append({'name': dotted(c), 'kind': kind_of(k), 'super': dotted(k.super), 'fields': fields})
    return out


def type_classes(records):
    """docs/ownership.md section 3: (value classes, owned classes), dotted names; every other record is open."""
    recs = {r['name']: r for r in records}
    supers = {r['super'] for r in records}
    early = GUARD['mode'] != 'late' and GUARD['mode'] != 'off'

    def plain(r):
        if early and not spellable(r['name']):
            return False
        if r['kind'] == 'final' and r['super'] in ('java.lang.Object', 'java.lang.Record'):
            return True
        return r['kind'] == 'class' and r['super'] == 'java.lang.Object' and r['name'] not in supers

    def fc(t):
        c = cls_of(t)
        return dotted(c) if c else None

    def prim_array(t):
        return t.startswith('[') and t.lstrip('[') in SCALARS and len(t) - len(t.lstrip('[')) <= 255

    value, owned = set(), set()
    changed = True
    while changed:
        changed = False
        for n, r in recs.items():
            if n in value or n in owned or not plain(r):
                continue
            fs = r['fields']
            if all(f['final'] and (f['type'] in SCALARS or fc(f['type']) in value) for f in fs):
                value.add(n)
                changed = True
            elif all(f['type'] in SCALARS or prim_array(f['type']) or fc(f['type']) in value | owned for f in fs):
                owned.add(n)
                changed = True
    if GUARD['mode'] == 'late':  # the plant: the guard after the fixed point
        value = {n for n in value if spellable(n)}
        owned = {n for n in owned if spellable(n)}
    return value, owned


def leaf(records, name):
    supers = {r['super'] for r in records}
    r = next((r for r in records if r['name'] == name), None)
    return r is not None and r['kind'] == 'class' and r['super'] == 'java.lang.Object' and name not in supers


def derive(classes, methods, records):
    """{method id: (status, reasons, callees, closed_world)} by sections 3, 7 and 8."""
    value, owned = type_classes(records)
    known = value | owned
    own, calls_of = {}, {}
    for meth in methods:
        types, calls = value_types(meth)
        calls_of[meth.id] = calls
        rs = set()
        for t, _ in types:
            if t.startswith('[') and t.lstrip('[').startswith('L'):
                rs.add(t)  # an array of classes is no IR type (section 1): the lifter's UNSUPPORTED_TYPE
            elif cls_of(t) is not None and dotted(cls_of(t)) not in known:
                rs.add(t)
        own[meth.id] = sorted(rs, key=lambda d: d.encode('utf-8'))
    ids = {meth.id for meth in methods}
    S = {i for i in ids if not own[i]}
    star = set(S)
    changed = True
    while changed:
        changed = False
        for i in sorted(star):
            for o, n, d, _ in calls_of[i]:
                cid = '%s#%s%s' % (dotted(o), n, d)
                if cid not in star:
                    star.discard(i)
                    changed = True
                    break
    out = {}
    for meth in methods:
        i = meth.id
        callees = sorted({'%s#%s%s' % (dotted(o), n, d) for o, n, d, _ in calls_of[i]})
        if own[i]:
            out[i] = ('REJECTED', [{'code': 'UNSUPPORTED_TYPE', 'detail': d} for d in own[i]], callees, False)
        elif i not in star:
            rs = []
            for o, n, d, line in calls_of[i]:
                cid = '%s#%s%s' % (dotted(o), n, d)
                if cid not in star:
                    r = {'code': 'UNKNOWN_EXTERNAL', 'detail': cid}
                    if line is not None:
                        r['line'] = line
                    rs.append(r)
            rs.sort(key=lambda r: (r.get('line', -1), r['code'], r.get('detail', '').encode('utf-8')))
            out[i] = ('REJECTED', rs, callees, False)
        else:
            # closed_world: the activation (the method and its callees, transitively) names a leaf class
            seen, todo, cw = set(), [i], False
            while todo:
                j = todo.pop()
                if j in seen:
                    continue
                seen.add(j)
                m = next(x for x in methods if x.id == j)
                for t, _ in value_types(m)[0]:
                    if cls_of(t) is not None and leaf(records, dotted(cls_of(t))):
                        cw = True
                todo += ['%s#%s%s' % (dotted(o), n, d) for o, n, d, _ in calls_of[j]]
            out[i] = ('ACCEPTED', [], callees, cw)
    return out


# ---------------------------------------------------------------- the judge
def judge_doc(classes, ir, man, where, pins=None):
    probs = []
    by_id = {}
    for c in classes.values():
        for m in c.methods:
            by_id[m.id] = m
    ir_ids = [m['id'] for m in ir['methods']]
    missing = [i for i in ir_ids if i not in by_id]
    if missing:
        return ['%s: IR methods %s are in no class file' % (where, missing)]
    methods = [by_id[i] for i in ir_ids]
    try:
        names = class_set(classes, methods)
        recs = records_of(classes, names)
        if recs != ir.get('classes', []):
            a = {r['name']: r for r in recs}
            b = {r['name']: r for r in ir.get('classes', [])}
            probs.append('%s: the class records differ from the class files: %s' % (where, sorted(
                n for n in set(a) | set(b) if a.get(n) != b.get(n))))
        got = derive(classes, methods, recs)
    except NotDerived as e:
        return ['%s: not derived: %s' % (where, e)]
    manm = {e['id']: e for e in man['methods']}
    if sorted(manm) != sorted(ir_ids):
        probs.append('%s: the manifest has %s, the IR %s' % (where, sorted(manm), sorted(ir_ids)))
    for i in ir_ids:
        e = manm.get(i)
        if e is None:
            continue
        status, reasons, callees, cw = got[i]
        if e['status'] != status or (status == 'REJECTED' and e.get('reasons') != reasons):
            probs.append('%s %s: the manifest says %s %s, the text gives %s %s' % (
                where, i, e['status'], json.dumps(e.get('reasons', []), ensure_ascii=False), status, json.dumps(reasons, ensure_ascii=False)))
            continue
        if status == 'ACCEPTED':
            if e.get('callees') != callees:
                probs.append('%s %s: callees %s, derived %s' % (where, i, e.get('callees'), callees))
            if ('closed_world' in e.get('assumes', [])) != cw:
                probs.append('%s %s: closed_world %s, the activation %s a leaf class' % (
                    where, i, 'listed' if not cw else 'missing', 'names no' if not cw else 'names'))
            if pins is not None:
                key = i if i in pins else '#' + i.split('#', 1)[1]
                want = dict(pins.get(key, {}))
                if not want:
                    probs.append('%s %s: accepted, and no hand pin' % (where, i))
                else:
                    want.setdefault('lean', '%s.%s' % (i.split('#')[0], i.split('#')[1].split('(')[0]))
                    want = {'id': i, **want}
                    if e != want:
                        probs.append('%s %s: the entry %s, pinned %s' % (where, i, json.dumps(e, ensure_ascii=False)[:300],
                                                                          json.dumps(want, ensure_ascii=False)[:300]))
    return probs


def fixture_runs(root, built, files):
    runs = []
    for f in files:
        rel = os.path.relpath(os.path.join(root, f), os.path.join(root, 'tests', 'fixtures'))
        stem = rel.rsplit('.', 1)[0]
        comp = 'assembler' if f.endswith('.asm') else 'kotlinc' if f.endswith('.kt') else None
        if comp is None:
            raise SystemExit('names9.py: %s is no listing or Kotlin file' % f)
        exp = os.path.join(root, 'tests', 'fixtures', 'expected')
        ir = json.load(open(os.path.join(exp, 'ir', comp, stem + '.ir.json'), encoding='utf-8'))
        man = json.load(open(os.path.join(exp, 'manifest', comp, stem + '.manifest.json'), encoding='utf-8'))
        runs.append(('%s %s' % (comp, rel), scan9.load_classes(os.path.join(built, comp, stem)), ir, man))
    return runs


def load_pins(path):
    pins = []
    for ln in open(path, encoding='utf-8'):
        ln = ln.rstrip('\n')
        if not ln or ln.startswith('#'):
            continue
        i, status, rs = ln.split('\t')
        pins.append((i, status, json.loads(rs)))
    return pins


def judge_probe(classes, ir, man, pins, where):
    probs = judge_doc(classes, ir, man, where)
    manm = {e['id']: e for e in man['methods']}
    if sorted(i for i, _, _ in pins) != sorted(manm):
        probs.append('%s: pins for %s, the manifest has %s' % (where, sorted(i for i, _, _ in pins), sorted(manm)))
    for i, status, rs in pins:
        e = manm.get(i)
        if e is None:
            continue
        if e['status'] != status or (status == 'REJECTED' and e.get('reasons') != rs) or (status == 'ACCEPTED' and e.get('callees') != rs):
            probs.append('%s %s: the manifest says %s %s, pinned %s %s' % (
                where, i, e['status'], json.dumps(e.get('reasons', e.get('callees')), ensure_ascii=False), status, json.dumps(rs, ensure_ascii=False)))
    return probs


def plants(kind):
    """(name, setup, mutate) triples; setup changes the guard, mutate (ir, man) changes the goldens in memory."""
    def guard(mode):
        return lambda: GUARD.update(mode=mode)

    def nothing():
        pass

    def sub_reason(i_suffix, new):
        def m(ir, man):
            for e in man['methods']:
                if e['id'].endswith(i_suffix):
                    e['reasons'] = new
        return m

    def add_cw(i_suffix):
        def m(ir, man):
            for e in man['methods']:
                if e['id'].endswith(i_suffix):
                    e['assumes'] = ['closed_world'] + e['assumes']
        return m

    def rec(name, f):
        def m(ir, man):
            for r in list(ir.get('classes', [])):
                if r['name'] == name:
                    f(ir, r)
        return m

    ident = lambda ir, man: None  # noqa: E731
    out = [
        ('the guard off (M5-F4: a hyphen accepted)', guard('off'), ident),
        ('the guard after the fixed point (the holder of an open field plain)', guard('late'), ident),
        ('a Unicode guard (letters of any script)', guard('unicode'), ident),
    ]
    if kind == 'fixture':
        out += [
            ("useHolder's reason the field's class (Lspec/Hy-phen;)", nothing,
             sub_reason('#useHolder(Lspec/Holder;)I', [{'code': 'UNSUPPORTED_TYPE', 'detail': 'Lspec/Hy-phen;'}])),
            ("useAccent's reason with a line", nothing,
             sub_reason('#useAccent(Lspec/Café;)I', [{'code': 'UNSUPPORTED_TYPE', 'detail': 'Lspec/Café;', 'line': 1}])),
            ('a closure reason added to useHyphen (outside S)', nothing,
             sub_reason('#useHyphen(Lspec/Hy-phen;)I', [{'code': 'UNKNOWN_EXTERNAL', 'detail': 'spec.Hy-phen#<init>()V'},
                                                         {'code': 'UNSUPPORTED_TYPE', 'detail': 'Lspec/Hy-phen;'}])),
            ('closed_world on useUnderscore', nothing, add_cw('#useUnderscore(I)I')),
            ("Holder's record of kind class", nothing, rec('spec.Holder', lambda ir, r: r.update(kind='class'))),
            ("Hy-phen's record dropped", nothing, rec('spec.Hy-phen', lambda ir, r: ir['classes'].remove(r))),
            ("Module_info's field not final", nothing, rec('spec.Module_info', lambda ir, r: r['fields'][0].update(final=False))),
        ]
    else:
        out += [('a case-folding guard (U+212A, U+017F)', guard('casefold'), ident)]
    return out


def main():
    args = sys.argv[1:]
    root = os.path.abspath(args.pop(0))
    plant = '--plant' in args
    args = [a for a in args if a != '--plant']
    if args and args[0] == '--probe':
        man = json.load(open(args[1], encoding='utf-8'))
        ir = json.load(open(args[2], encoding='utf-8'))
        classes = scan9.load_classes(args[3])
        pins = load_pins(args[4])
        runs = [('probe', classes, ir, man)]
        judge = lambda w, c, i, m: judge_probe(c, i, m, pins, w)  # noqa: E731
        kind = 'probe'
    else:
        k = args.index('--built')
        built = args[k + 1]
        del args[k:k + 2]
        runs = fixture_runs(root, built, args)
        judge = lambda w, c, i, m: judge_doc(c, i, m, w, ACCEPTED)  # noqa: E731
        kind = 'fixture'
    probs = []
    n = 0
    for where, classes, ir, man in runs:
        probs += judge(where, classes, ir, man)
        n += len(man['methods'])
    for p in probs:
        print('FAIL ' + p)
    if not probs:
        if kind == 'probe':
            print('ok   %d probe records: the class-name guard derived from the class files' % n)
        else:
            print('ok   %d builds: %d records derived by the class-name guard of ownership.md section 3 equal the manifests and the IR'
                  % (len(runs), n))
    caught = 0
    if plant:
        base = {where: judge(where, c, i, m) for where, c, i, m in runs}
        for name, setup, mutate in plants(kind):
            GUARD['mode'] = 'before'
            setup()
            new = False
            for where, classes, ir, man in runs:
                i2, m2 = json.loads(json.dumps(ir)), json.loads(json.dumps(man))
                mutate(i2, m2)
                if set(judge(where, classes, i2, m2)) - set(base[where]):
                    new = True
            GUARD['mode'] = 'before'
            if new:
                caught += 1
                print('ok   plant caught: %s' % name)
            else:
                probs.append(name)
                print('FAIL plant not caught: %s' % name)
        print('%d plants caught' % caught)
    return 1 if probs else 0


if __name__ == '__main__':
    sys.exit(main())

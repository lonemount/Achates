#!/usr/bin/env python3
"""assumes1b.py <root> [--plant] <fixture>...

The reviewer's derivation of the `assumes` and `hazards` of every ACCEPTED manifest entry of M6-F1b's builds, written from
docs/promise/assumptions.md sections 1 and 4 and docs/ownership.md section 8 (`assumes` items 1 to 9, `hazards`), and not
from the tool. Both are facts of the method's IR document, so the IR golden is the input and the manifest golden is judged:
  * items 1 to 4 from the IR `params` (the receiver of an instance method is a reference parameter, that of a constructor is
    not; a `kind: "marker"` parameter has no word);
  * item 6 when a `static` place occurs in the method or in the closure of its callees (every `call` target that is a method
    of the document, whether the call can run or not);
  * item 7 when that closure has a `dispatch: "cha"` call, or the set N of the classes it names holds a leaf class (kind
    `class`, super `java.lang.Object`, no record names it as super) or a node (`sealed: true`); N: the class of each
    parameter (the receiver included, the marker left out), of the result and of each local of a class type, of each `new`,
    the method's own class for an instance method or a constructor; then the class of each class-typed field of a class in
    N, and every class that a node's `permitted` names, to a fixpoint;
  * `hazards` from the method's own statements, reachable or not, in the order shift, division, narrowing, narrow-array,
    narrow-field.
The lists are compared exactly, order included. --plant mutates a loaded manifest in memory, one plant at a time, and
reports whether the comparison caught it (a plant that is not caught is a FAIL).
Exit 0 when every check passed. Prints `ok   ...` and `FAIL ...` lines.
"""
import copy
import json
import os
import sys

fails = []


def fail(msg):
    fails.append(msg)
    print('FAIL ' + msg)


def walk(x):
    if isinstance(x, dict):
        yield x
        for v in x.values():
            yield from walk(v)
    elif isinstance(x, list):
        for v in x:
            yield from walk(v)


def class_of(desc):
    return desc[1:-1].replace('/', '.') if desc and desc.startswith('L') and desc.endswith(';') else None


def body_nodes(m):
    return walk({k: v for k, v in m.items() if k not in ('params', 'ret', 'locals')})


def derive(doc):
    classes = {c['name']: c for c in doc.get('classes', [])}
    supers = {c.get('super') for c in classes.values()}
    methods = {m['id']: m for m in doc['methods'] if 'body' in m or 'refused' not in m}

    def leaf(n):
        c = classes.get(n)
        return c is not None and c.get('kind') == 'class' and c.get('super') == 'java.lang.Object' and n not in supers

    def node(n):
        return classes.get(n, {}).get('sealed') is True

    def own_class(mid):
        return mid.split('#', 1)[0]

    def instance(m):
        return bool(m['params']) and m['params'][0]['name'] == 'this'

    def closure(mid):
        seen, todo = [], [mid]
        while todo:
            i = todo.pop()
            if i in seen or i not in methods:
                continue
            seen.append(i)
            for x in body_nodes(methods[i]):
                if x.get('k') == 'call' and x.get('target') in methods:
                    todo.append(x['target'])
        return seen

    out = {}
    for mid, m in methods.items():
        params = [p for p in m['params'] if p.get('kind') != 'marker']
        ctor = '#<init>(' in mid
        refs = [p['name'] for p in params if p['type'][0] in 'L[' and not (ctor and p['name'] == 'this')]
        words = ['nonnull(%s)' % p for p in refs] + ['unshared(%s)' % p for p in refs]
        words += ['disjoint(%s, %s)' % (refs[a], refs[b]) for a in range(len(refs)) for b in range(a + 1, len(refs))]
        words += ['in_range(%s)' % p['name'] for p in params if p['type'] in ('Z', 'B', 'S', 'C')]
        words.append('clinit_ok')
        act = closure(mid)
        if any(x.get('k') == 'static' for i in act for x in body_nodes(methods[i])):
            words.append('extracted_constants')
        cha = any(x.get('k') == 'call' and x.get('dispatch') == 'cha' for i in act for x in body_nodes(methods[i]))
        named = set()
        for i in act:
            mm = methods[i]
            for p in mm['params']:
                if p.get('kind') != 'marker' and class_of(p['type']):
                    named.add(class_of(p['type']))
            if class_of((mm.get('ret') or {}).get('type')):
                named.add(class_of(mm['ret']['type']))
            for l in mm.get('locals', []):
                if class_of(l.get('type')):
                    named.add(class_of(l['type']))
            for x in body_nodes(mm):
                if x.get('k') == 'new':
                    named.add(x['class'])
            if instance(mm) or '#<init>(' in i:
                named.add(own_class(i))
        grow = True
        while grow:
            grow = False
            for n in list(named):
                c = classes.get(n, {})
                more = {class_of(f['type']) for f in c.get('fields', []) if class_of(f['type'])}
                if node(n):
                    more |= set(c.get('permitted', []))
                if not more <= named:
                    named |= more
                    grow = True
        if cha or any(leaf(n) or node(n) for n in named):
            words.append('closed_world')
        words += ['no_stack_overflow', 'no_oom']
        # hazards: the method's own statements
        types = {p['name']: p['type'] for p in m['params']}
        types.update({l['name']: l['type'] for l in m.get('locals', [])})
        flags = set()
        for x in body_nodes(m):
            k, op = x.get('k'), x.get('op')
            if k == 'binop' and op in ('ishl', 'ishr', 'iushr', 'lshl', 'lshr', 'lushr'):
                flags.add('shift')
            if (k == 'binop' and op in ('idiv', 'irem', 'ldiv', 'lrem')) or k == 'check.divisor':
                flags.add('division')
            if k == 'conv' and op in ('l2i', 'i2b', 'i2s', 'i2c', 'toByte', 'toShort', 'toChar'):
                flags.add('narrowing')
            if k == 'elem' and types.get(x['array'].get('name')) in ('[Z', '[B', '[S', '[C'):
                flags.add('narrow-array')
            if k == 'field':
                fs = [f for f in classes.get(x['class'], {}).get('fields', []) if f['name'] == x['name']]
                if fs and fs[0]['type'] in ('Z', 'B', 'S', 'C'):
                    flags.add('narrow-field')
        hazards = [h for h in ('shift', 'division', 'narrowing', 'narrow-array', 'narrow-field') if h in flags]
        out[mid] = (words, hazards)
    return out


def judge(derived, manifest, where):
    probs, n = [], 0
    for e in manifest['methods']:
        if e.get('status') != 'ACCEPTED':
            continue
        n += 1
        d = derived.get(e['id'])
        if d is None:
            probs.append('%s %s: accepted with no lifted IR record' % (where, e['id']))
            continue
        if e.get('assumes') != d[0]:
            probs.append('%s %s: assumes %s, derived %s' % (where, e['id'], e.get('assumes'), d[0]))
        if e.get('hazards') != d[1]:
            probs.append('%s %s: hazards %s, derived %s' % (where, e['id'], e.get('hazards'), d[1]))
    return probs, n


PLANTS = [
    ('closed_world dropped', lambda m: [e['assumes'].remove('closed_world') for e in m['methods'] if 'closed_world' in e.get('assumes', [])][:1]),
    ('closed_world added', lambda m: [e['assumes'].insert(-2, 'closed_world') for e in m['methods'] if e.get('status') == 'ACCEPTED' and 'closed_world' not in e['assumes']][:1]),
    ('extracted_constants dropped', lambda m: [e['assumes'].remove('extracted_constants') for e in m['methods'] if 'extracted_constants' in e.get('assumes', [])][:1]),
    ('extracted_constants added', lambda m: [e['assumes'].insert(e['assumes'].index('clinit_ok') + 1, 'extracted_constants') for e in m['methods'] if e.get('status') == 'ACCEPTED' and 'extracted_constants' not in e['assumes']][:1]),
    ('in_range dropped', lambda m: [e['assumes'].remove(w) for e in m['methods'] for w in list(e.get('assumes', [])) if w.startswith('in_range(')][:1]),
    ('nonnull(this) dropped', lambda m: [e['assumes'].remove('nonnull(this)') for e in m['methods'] if 'nonnull(this)' in e.get('assumes', [])][:1]),
    ('disjoint pair reversed', lambda m: [e['assumes'].__setitem__(e['assumes'].index(w), 'disjoint(%s, %s)' % tuple(reversed(w[9:-1].split(', ')))) for e in m['methods'] for w in list(e.get('assumes', [])) if w.startswith('disjoint(')][:1]),
    ('two words swapped', lambda m: [e['assumes'].insert(0, e['assumes'].pop(1)) for e in m['methods'] if len(e.get('assumes', [])) > 3 and e['assumes'][0] != e['assumes'][1]][:1]),
    ('hazard dropped', lambda m: [e['hazards'].pop() for e in m['methods'] if e.get('hazards')][:1]),
    ('narrowing added', lambda m: [e['hazards'].append('narrowing') for e in m['methods'] if e.get('status') == 'ACCEPTED' and 'narrowing' not in e['hazards'] and not e['hazards']][:1]),
]


def main():
    args = sys.argv[1:]
    root = os.path.abspath(args.pop(0))
    plant = False
    if args and args[0] == '--plant':
        plant = True
        args.pop(0)
    exp = os.path.join(root, 'tests', 'fixtures', 'expected')
    loaded = []
    total, builds = 0, 0
    for fx in args:
        rel = os.path.relpath(os.path.abspath(fx), os.path.join(root, 'tests', 'fixtures'))
        stem = rel.rsplit('.', 1)[0]
        src = open(os.path.join(root, 'tests', 'fixtures', rel), encoding='utf-8').read()
        comps = [c.strip() for ln in src.split('\n') if ln.startswith('// compilers: ') for c in ln[len('// compilers: '):].split(',')]
        for c in comps:
            ir = json.load(open(os.path.join(exp, 'ir', c, stem + '.ir.json')))
            man = json.load(open(os.path.join(exp, 'manifest', c, stem + '.manifest.json')))
            d = derive(ir)
            probs, n = judge(d, man, '%s %s' % (c, rel))
            for p in probs:
                fail(p)
            total += n
            builds += 1
            loaded.append((d, man, '%s %s' % (c, rel)))
    if not fails:
        print('ok   %d builds: assumes and hazards of %d accepted entries derived from the IR goldens equal the manifests\'' % (builds, total))
    if plant:
        for name, f in PLANTS:
            caught = False
            for d, man, where in loaded:
                m2 = copy.deepcopy(man)
                if f(m2) and judge(d, m2, where)[0]:
                    caught = True
                    break
            if caught:
                print('ok   plant caught: %s' % name)
            else:
                fail('plant not caught: %s' % name)
    sys.exit(1 if fails else 0)


if __name__ == '__main__':
    main()

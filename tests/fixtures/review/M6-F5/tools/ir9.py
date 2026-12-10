#!/usr/bin/env python3
"""ir9.py <root> [--plant] <fixture>...

The reviewer's reading of the lifted bodies of M6-F5's IR goldens against the forms that docs/ir-spec.md fixes for what these files
are about, never against the tool (the records' statuses, reasons and `constants` are tools/scan9.py's):
  * 7.2, "The IR call": every `call` of a JDK target (a statement, or the whole value of an `assign`) names the JVM id, has no
    `dispatch`, one argument per descriptor parameter; each array argument (arraycopy's positions 0 and 2, fill's and copyOf's
    position 0) is a load of a local of a one-dimensional primitive array type, arraycopy's two of one type; the statements just
    before the call are exactly one `check.nonnull` of each array argument's local, in parameter order, with the call's line; no
    `check.newsize` anywhere in a body whose only allocations are copyOf's (none of these has a `newarray`), and no `check.index`
    whose index is an argument of the call between the call's argument loads and the call;
  * 2.7 and the `static` place: a `load` of a `static` place is the whole value of an `assign`, of a local of the field's access type,
    and names a record of `constants`; no `store` or check names one;
  * the javac and ECJ goldens of a Java file are one document but for `compiler` (the two compilers write the same bytecode for
    these sources; tools/scan9.py derives each from its own class files).
--plant mutates an IR golden in memory, one plant at a time, and reports whether the reading caught it.
"""
import copy
import json
import os
import sys

fails = []


def fail(msg):
    fails.append(msg)
    print('FAIL ' + msg)


def compilers_of(path):
    for ln in open(path, encoding='utf-8'):
        if not ln.startswith('//'):
            break
        if ln.startswith('// compilers: '):
            return [c.strip() for c in ln[len('// compilers: '):].split(',')]
    raise SystemExit('no compilers line in %s' % path)


def params_of(desc):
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


JDK = ('java.lang.System#', 'java.lang.Math#', 'java.lang.Integer#', 'java.lang.Long#', 'java.util.Arrays#')
PRIM1 = ('[I', '[J', '[B', '[S', '[C', '[Z')


def array_positions(target):
    if target.startswith('java.lang.System#arraycopy'):
        return [0, 2]
    if target.startswith('java.util.Arrays#'):
        return [0]
    return []


def walk_blocks(stmts, visit):
    """visit(list of statements) for the body and every nested block (if arms, loop bodies, switch arms, outlines)."""
    visit(stmts)
    for s in stmts:
        for k, v in s.items():
            if isinstance(v, list) and v and isinstance(v[0], dict) and 'k' in v[0]:
                walk_blocks(v, visit)
            elif isinstance(v, list):
                for x in v:
                    if isinstance(x, dict):
                        for vv in x.values():
                            if isinstance(vv, list) and vv and isinstance(vv[0], dict) and 'k' in vv[0]:
                                walk_blocks(vv, visit)


def is_block(v):
    return isinstance(v, list) and v and isinstance(v[0], dict) and 'k' in v[0] and v[0]['k'] in STMT


STMT = {'assign', 'store', 'call', 'return', 'if', 'loop', 'break', 'continue', 'switch', 'throw', 'outline', 'check.nonnull',
        'check.index', 'check.divisor', 'check.newsize', 'check.cast', 'nop', 'block', 'match'}


def statics_in(node, out, path='value'):
    """the static places in one statement, not in the statements nested in it (walk_blocks visits those)."""
    if isinstance(node, dict):
        if node.get('k') == 'static':
            out.append(path)
        for k, v in node.items():
            if not is_block(v):
                statics_in(v, out, path + '.' + k)
    elif isinstance(node, list):
        for i, v in enumerate(node):
            if isinstance(v, dict) and any(is_block(vv) for vv in v.values()) and 'k' not in v:
                for kk, vv in v.items():
                    if not is_block(vv):
                        statics_in(vv, out, path + '[%d].%s' % (i, kk))
            else:
                statics_in(v, out, path + '[%d]' % i)
    return out


def judge(ir, where):
    probs = []
    consts = {(k['class'], k['name'], k['type']) for k in ir.get('constants', [])}
    for m in ir['methods']:
        if 'body' not in m:
            continue
        locs = {p['name']: p['type'] for p in m['params']}
        locs.update({l['name']: l['type'] for l in m['locals']})
        mid = '%s %s' % (where, m['id'])
        news = []

        def visit(block):
            for k, s in enumerate(block):
                call = s if s.get('k') == 'call' else s.get('value') if s.get('k') == 'assign' and isinstance(s.get('value'), dict) and s['value'].get('k') == 'call' else None
                if s.get('k') == 'check.newsize':
                    news.append(s)
                if s.get('k') == 'assign' and isinstance(s.get('value'), dict) and s['value'].get('k') == 'load' and s['value']['place'].get('k') == 'static':
                    pl = s['value']['place']
                    acc = 'I' if pl['type'] in 'ZBSCI' else pl['type']
                    if (pl['class'], pl['name'], pl['type']) not in consts:
                        probs.append('%s: a load static of %s.%s that names no record of constants' % (mid, pl['class'], pl['name']))
                    if locs.get(s['local']) != acc:
                        probs.append('%s: the local %s of a static read has type %s, not %s' % (mid, s['local'], locs.get(s['local']), acc))
                    rest = statics_in({kk: vv for kk, vv in s.items() if kk != 'value'}, [])
                    if rest:
                        probs.append('%s: a static place outside the load value %s' % (mid, rest))
                else:
                    sp = statics_in(s, [])
                    if sp:
                        probs.append('%s: a static place that is not the whole value of an assign: %s' % (mid, s.get('k')))
                if call is None or not call['target'].startswith(JDK):
                    continue
                t = call['target']
                ps = params_of(t[t.index('('):])
                if 'dispatch' in call:
                    probs.append('%s: a JDK call with dispatch' % mid)
                if len(call['args']) != len(ps):
                    probs.append('%s: %d arguments for %s' % (mid, len(call['args']), t))
                    continue
                arrays = []
                for p in array_positions(t):
                    a = call['args'][p]
                    if a.get('k') != 'load' or a['place'].get('k') != 'local' or locs.get(a['place']['name']) not in PRIM1:
                        probs.append('%s: argument %d of %s is not a load of a local of a one-dimensional primitive array: %s' % (mid, p, t, json.dumps(a)[:120]))
                        continue
                    arrays.append(a['place']['name'])
                if t.startswith('java.lang.System#arraycopy') and len(arrays) == 2 and locs[arrays[0]] != locs[arrays[1]]:
                    probs.append('%s: arraycopy of %s into %s' % (mid, locs[arrays[0]], locs[arrays[1]]))
                n = len(arrays)
                before = block[k - n:k] if k >= n else None
                want = [{'k': 'check.nonnull', 'place': {'k': 'local', 'name': a}, 'line': s.get('line')} for a in arrays]
                if 'line' not in s:
                    want = [{'k': 'check.nonnull', 'place': {'k': 'local', 'name': a}} for a in arrays]
                if before != want:
                    probs.append('%s: before the call of %s %s, not the null checks %s' % (mid, t, json.dumps(before)[:200], json.dumps(want)[:200]))
                if k - n - 1 >= 0 and block[k - n - 1].get('k') == 'check.index':
                    idx = block[k - n - 1]['index']
                    if idx in call['args']:
                        probs.append('%s: a check.index on an argument of %s before its null checks' % (mid, t))

        walk_blocks(m['body'], visit)
        if news:
            probs.append('%s: check.newsize in a body with no newarray' % mid)
    return probs


def jdk_call_at(body):
    return [k for k, s in enumerate(body) if (s.get('k') == 'call' and s['target'].startswith(JDK)) or
            (s.get('k') == 'assign' and isinstance(s.get('value'), dict) and s['value'].get('k') == 'call' and s['value']['target'].startswith(JDK))]


def drop_check(body):
    for k in jdk_call_at(body):
        if k >= 1 and body[k - 1]['k'] == 'check.nonnull':
            del body[k - 1]
            return


def reline_check(body):
    for k in jdk_call_at(body):
        if k >= 1 and body[k - 1]['k'] == 'check.nonnull' and 'line' in body[k - 1]:
            body[k - 1]['line'] += 1
            return


def swap_checks(body):
    b = list(body)
    for k in jdk_call_at(b):
        if k >= 2 and b[k - 1]['k'] == 'check.nonnull' and b[k - 2]['k'] == 'check.nonnull':
            b[k - 1], b[k - 2] = b[k - 2], b[k - 1]
            break
    return b


PLANTS = [
    ("the null check just before a JDK call dropped", lambda d: [drop_check(m['body']) for m in d['methods'] if 'body' in m and jdk_call_at(m['body'])][:1]),
    ('the null checks of an arraycopy in the other order', lambda d: [m.__setitem__('body', swap_checks(m['body'])) for m in d['methods'] if 'body' in m][:1]),
    ("a JDK call's null check with another line", lambda d: [reline_check(m['body']) for m in d['methods'] if 'body' in m and jdk_call_at(m['body'])][:1]),
    ('a JDK call with dispatch', lambda d: [s.__setitem__('dispatch', 'static') for m in d['methods'] if 'body' in m for s in m['body'] if s['k'] == 'call' and s['target'].startswith(JDK)][:1]),
    ('a constant argument for an array position', lambda d: [s['args'].__setitem__(0, {'k': 'const', 'type': 'I', 'value': '0'}) for m in d['methods'] if 'body' in m for s in m['body'] if s['k'] == 'call' and 'arraycopy' in s['target']][:1]),
    ('a check.newsize before copyOf', lambda d: [m['body'].insert(0, {'k': 'check.newsize', 'size': {'k': 'load', 'place': {'k': 'local', 'name': m['params'][0]['name']}}}) for m in d['methods'] if 'body' in m and 'copyOf' in json.dumps(m) and m['params']][:1]),
    ('a load static nested in an expression', lambda d: [s.__setitem__('value', {'k': 'alen', 'array': s['value']}) for m in d['methods'] if 'body' in m for s in m['body'] if s['k'] == 'assign' and s['value'].get('k') == 'load' and s['value']['place'].get('k') == 'static'][:1]),
    ('a load static of a key with no constant record', lambda d: [s['value']['place'].__setitem__('name', 'GONE') for m in d['methods'] if 'body' in m for s in m['body'] if s['k'] == 'assign' and s['value'].get('k') == 'load' and s['value']['place'].get('k') == 'static'][:1]),
]


def main():
    args = sys.argv[1:]
    root = os.path.abspath(args.pop(0))
    plant = '--plant' in args
    fixtures = [a for a in args if a != '--plant']
    exp = os.path.join(root, 'tests', 'fixtures', 'expected')
    docs = calls = twins = caught = 0
    for f in fixtures:
        rel = os.path.relpath(os.path.join(root, f), os.path.join(root, 'tests', 'fixtures'))
        stem = rel.rsplit('.', 1)[0]
        cs = compilers_of(os.path.join(root, f))
        irs = {}
        for c in cs:
            where = '%s %s' % (c, rel)
            ir = json.load(open(os.path.join(exp, 'ir', c, stem + '.ir.json'), encoding='utf-8'))
            irs[c] = ir
            docs += 1
            calls += sum(json.dumps(m).count('"target": "java.') for m in ir['methods'])
            for p in judge(ir, where):
                fail(p)
            if plant:
                for name, mut in PLANTS:
                    ir2 = copy.deepcopy(ir)
                    mut(ir2)
                    if json.dumps(ir2, sort_keys=True) == json.dumps(ir, sort_keys=True):
                        continue
                    if judge(ir2, where):
                        caught += 1
                    else:
                        fail('plant NOT caught (%s): %s' % (where, name))
        if 'javac' in irs and 'ecj' in irs:
            twins += 1
            a = json.loads(json.dumps(irs['javac']).replace('"compiler": "javac"', '"compiler": "-"'))
            b = json.loads(json.dumps(irs['ecj']).replace('"compiler": "ecj"', '"compiler": "-"'))
            if a != b:
                fail('%s: the javac and ECJ goldens are not one document but for `compiler`' % rel)
    if not fails:
        print('ok   %d IR documents: %d JDK calls in the form of 7.2 and every static read in the form of 2.7; %d javac/ECJ twins equal' % (docs, calls, twins))
    if plant:
        print('ok   %d plants caught' % caught)
    return 1 if fails else 0


if __name__ == '__main__':
    sys.exit(main())

#!/usr/bin/env python3
"""M4-T4b review, round 1: inputs, and expected outcome lines, for every method the product checker accepts in an IR document of M4.

    tools/objlines.py cases <doc.ir.json> <manifest.json> <inputs per method> <seed>   -> <id>\\t<input line>\\t<written IR indices>
    tools/objlines.py heap  <doc.ir.json> <manifest.json> <inputs per method> <seed>   -> <id>\\t<input line>\\t<outcome line>

The inputs follow docs/value-format.md (an object of the declared class itself, by field name; a constructor's declared parameters only;
the edges of each primitive type), with a null in about one place of twelve and no object deeper than three. `heap` computes the outcome
with the IR's heap semantics: the M4-T3a prototype's HeapVM (docs/notes/ownership-m4/heap.py) with review/M4-T2b's docs2b additions (conv,
idiv, the long operations), `post` holding the written parameters of the manifest in parameter order (a constructor's receiver never). An
input whose run times out, or allocates more than 100,000 elements, is no row. Not product code; nothing here reads frontend/.
"""
import json, os, random, sys

sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.environ.get('ACHATES_ROOT') or os.path.abspath(os.path.join(HERE, '..', '..', '..', '..', '..'))
os.environ['ACHATES_ROOT'] = ROOT
sys.path.insert(0, os.path.join(ROOT, 'tests', 'fixtures', 'review', 'M4-T2b', 'tools'))
V = 'achates-value/0.1'
EDGE = {'B': [-128, 127], 'S': [-32768, 32767], 'I': [-2**31, 2**31 - 1], 'J': [-2**63, 2**63 - 1]}


def main(argv):
    mode, docf, manf, n_in, seed = argv[0], argv[1], argv[2], int(argv[3]), argv[4]
    doc = json.load(open(docf))
    man = json.load(open(manf))
    cls = {c['name']: c for c in doc.get('classes', [])}
    methods = {m['id']: m for m in doc['methods']}
    rng = random.Random(seed + os.path.basename(docf))
    import docs2b  # noqa: F401  (the prototype on the path; conv, idiv, the long operations in its HeapVM)
    if mode == 'heap':
        from heap import HeapVM, Throw, Timeout
        expr0 = HeapVM.expr
        def capped(s, e, l):
            if e.get('k') == 'newarray' and abs(s.expr(e['length'], l)) > 100000: raise Timeout()
            if e.get('k') == 'multianewarray' and any(abs(s.expr(d, l)) > 1000 for d in e['lengths']): raise Timeout()
            return expr0(s, e, l)
        HeapVM.expr = capped
    from heap import Obj, Arr

    def cname(t): return t[1:-1].replace('/', '.')
    def gen(t, depth):
        if t == 'Z': return rng.choice([0, 1])
        if t == 'C': return rng.choice([0, 1, 2, 3, 7, 97, 65535])
        if t in EDGE: return rng.choice([-2, -1, 0, 1, 2, 3, 7] + EDGE[t])
        if t.startswith('['):
            if rng.random() < 0.08: return None
            return Arr(t, [gen(t[1:], depth + 1) for _ in range(rng.choice([0, 1, 2, 3]))])
        if rng.random() < (0.08 if depth < 3 else 1.0): return None
        c = cname(t)
        return Obj(c, {f['name']: gen(f['type'], depth + 1) for f in cls[c]['fields']})
    def val(v, t):
        if t == 'Z': return 'true' if v else 'false'
        if t == 'J': return '"%d"' % v
        if t in EDGE or t == 'C': return str(v)
        if v is None: return 'null'
        if t.startswith('['): return '[' + ','.join(val(x, t[1:]) for x in v.xs) + ']'
        return '{' + ','.join('"%s":%s' % (f['name'], val(v.f[f['name']], f['type'])) for f in cls[cname(t)]['fields']) + '}'

    out = []
    for e in man['methods']:
        if e.get('status') != 'ACCEPTED':
            continue
        mid = e['id']; m = methods[mid]; ps = m['params']; rt = m['ret']['type']
        ctor = '#<init>(' in mid
        written = [k for k, p in enumerate(ps) if p['name'] in e.get('writes', []) and not (ctor and k == 0)]
        lacks = False   # the inputs are drawn whatever the interpreter does, so that both modes see the same ones
        for _ in range(n_in):
            args = []
            for k, p in enumerate(ps):
                if ctor and k == 0:
                    c = cname(p['type'])
                    args.append(Obj(c, {f['name']: (0 if f['type'] in ('Z', 'B', 'S', 'C', 'I', 'J') else None) for f in cls[c]['fields']}))
                else:
                    args.append(gen(p['type'], 0))
            inp = '{"v":"%s","args":[%s]}' % (V, ','.join(val(a, p['type']) for k, (a, p) in enumerate(zip(args, ps)) if not (ctor and k == 0)))
            if mode == 'cases':
                out.append('%s\t%s\t%s' % (mid, inp, ','.join(map(str, written))))
                continue
            if lacks:
                continue
            hv = HeapVM(doc); hv.fuel = 20000
            try:
                r = hv.call(mid, args)
                ok = val(args[0], ps[0]['type']) if ctor else ('null' if rt == 'V' else val(r, rt))
                line = '{"v":"%s","ok":%s,"post":[%s]}' % (V, ok, ','.join(val(args[k], ps[k]['type']) for k in written))
            except Throw as t:
                line = '{"v":"%s","throw":"%s"}' % (V, t.c)
            except (Timeout, RecursionError):
                continue
            except Exception as x:   # a statement the prototype's interpreter lacks (outlined, switch): the method is not asked
                print('heap: %s %s: %r' % (os.path.basename(docf), mid, x), file=sys.stderr)
                lacks = True
                continue
            out.append('%s\t%s\t%s' % (mid, inp, line))
    sys.stdout.write(''.join(l + '\n' for l in out))


if __name__ == '__main__':
    main(sys.argv[1:])

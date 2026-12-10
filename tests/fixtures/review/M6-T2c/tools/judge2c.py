"""Reviewer judge for M6-T2c, round 1 (docs/reviews/M6-T2c.md). Usage:
  judge2c.py table <table.txt> <docs/jdk-model-closure.txt> <docs/naming.md>
      The product's admitted table (Probe2c table) read against the texts: its rows are exactly the listing's admitted roots, the
      seven K roots included (KU2, KU5: K links after approved v4 and M6-T2f; M6-T2f's reviewer step, docs/reviews/M6-T2f.md), each
      closure is the root and the listing's in-G members of that root that are rows of the table (docs/ownership.md 5.2: "the
      admitted E1 methods in each such root row's fixed E3 body closure"; so ulongCompare's compare(JJ)I, no row, is no member), and
      each of the fourteen J and K rows has the model, parameter and result types of docs/naming.md's M6 table, with no write. Exit 1
      on a difference.
  judge2c.py verdicts <tag> <ir.json> <manifest.json>
      One line per method: tag, status, id, the unsigned flags (parameters/return), externals, callees and reasons.
  judge2c.py externals <table.txt> <ir.json> <manifest.json>
      Ownership 5.2 read independently: for each accepted entry, externals = the closures of the table rows called by it or by its
      transitive lifted callees (reachable or not), sorted by UTF-8 bytes, once each; callees = the document's targets of its calls.
      Exit 1 on a difference.
  judge2c.py leancalls <table.txt> <ir.json> <manifest.json> <Funs.lean> <pkg dir>
      Every call of a J row in an accepted method is one call of the row's model, written `_root_.<model>`, and the package imports
      the model's module (naming.md's M6 table). Exit 1 on a difference.
  judge2c.py inputs <ir.json> <manifest.json> <out.tsv>
      Edge inputs for every accepted method but the no-argument constructors (--deep).
"""
import itertools, json, re, sys
from collections import Counter


def utf8(ids):
    return sorted(set(ids), key=lambda s: s.encode('utf-8'))


def load_table(path):
    rows = {}
    for line in open(path, encoding='utf-8'):
        i, params, ret, model, writes, closure = line.rstrip('\n').split('\t')
        rows[i] = dict(params=params.split(',') if params else [], ret=ret, model=model, writes=writes, closure=closure.split(','))
    return rows


def dots(i):
    owner, rest = i.split('#', 1)
    return owner.replace('/', '.') + '#' + rest


ARRAYCOPY = 'java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V'


def table(tpath, lpath, npath):
    rows = load_table(tpath)
    roots, members, verdict = {}, {}, {}
    for line in open(lpath, encoding='utf-8'):
        f = line.split()
        if not f:
            continue
        if f[0] == 'root':
            roots[f[1]] = dots(f[2])
        elif f[0] == 'method':
            members.setdefault(f[1], []).append((dots(f[2]), f[3]))
        elif f[0] == 'verdict':
            verdict[f[1]] = f[2]
    admitted = {n: roots[n] for n in roots if verdict.get(n) == 'admitted'}
    k = {n: i for n, i in admitted.items() if i.startswith('kotlin.')}
    want = set(admitted.values())
    bad = []
    if set(rows) != want:
        bad.append('rows: product less listing %s; listing less product %s' % (sorted(set(rows) - want), sorted(want - set(rows))))
    for n, i in admitted.items():
        if i not in rows:
            continue
        # G admits the exact native arraycopy, which the listing marks `System.arraycopy`, not `in-G` (E3's grammar)
        ms = [m for m, g in members.get(n, []) if g == 'in-G' or (g == 'System.arraycopy' and m == ARRAYCOPY)]
        if len(ms) != len(members.get(n, [])):
            bad.append('%s: a closure member outside G in an admitted row' % i)
        exp = [i] + sorted({m for m in ms if m in rows and m != i})
        got = [rows[i]['closure'][0]] + sorted(rows[i]['closure'][1:])
        if got != exp:
            bad.append('%s: closure %s, the listing gives %s' % (i, rows[i]['closure'], exp))
    # naming.md's M6 table: | `java.lang.Integer.divideUnsigned(II)I` | `Jdk.Integer.divideUnsigned` | `JInt → JInt → JResult JInt` | ...
    text = open(npath, encoding='utf-8').read()
    sec = text[text.index('### Unsigned boundaries and external rows (M6)'):]
    sec = sec[:sec.index('\n## ', 1) if '\n## ' in sec[1:] else len(sec)]
    lean = {'JInt': 'I', 'JLong': 'J', 'JByte': 'B', 'JShort': 'S'}
    named = {}
    for m in re.finditer(r'^\| `([\w.$]+)\.([\w$-]+)(\([^)]*\)\S+)` \| `([\w.]+)` \| `([^`]+)` \|', sec, re.M):
        owner, name, desc, model, ty = m.groups()
        parts = [p.strip() for p in ty.split('→')]
        res = parts[-1]
        assert res.startswith('JResult '), ty
        named[owner + '#' + name + desc] = dict(model=model, params=[lean[p] for p in parts[:-1]], ret=lean[res[len('JResult '):]])
    j = {i: v for i, v in named.items() if i.startswith('java.')}
    kn = {i for i in named if i.startswith('kotlin.')}
    if len(j) != 7 or len(kn) != 7:
        bad.append("naming.md's M6 table: %d J and %d K rows, not 7 and 7" % (len(j), len(kn)))
    if kn != set(k.values()):
        bad.append("naming.md's K rows %s, the listing's admitted K roots %s" % (sorted(kn), sorted(k.values())))
    for i, v in named.items():
        r = rows.get(i)
        if r is None:
            bad.append('%s: named in naming.md, not in the table' % i)
        elif (r['model'], r['params'], r['ret'], r['writes']) != (v['model'], v['params'], v['ret'], '[]'):
            bad.append('%s: product %s, naming.md %s' % (i, (r['model'], r['params'], r['ret'], r['writes']), v))
    for b in bad:
        print('DIFF ' + b)
    print('table: %d rows = the listing\'s %d admitted roots, its %d K roots included (KU2, KU5 after v4 and M6-T2f); closures = the root '
          'and its in-G members that are rows; the 7 J and 7 K rows = naming.md\'s model and types, no write: %d difference(s)'
          % (len(rows), len(admitted), len(k), len(bad)))
    return 1 if bad else 0


def calls(node, out):
    if isinstance(node, dict):
        if node.get('k') == 'call':
            out.append(node['target'])
        for v in node.values():
            calls(v, out)
    elif isinstance(node, list):
        for v in node:
            calls(v, out)
    return out


def verdicts(tag, ipath, mpath):
    d = json.load(open(ipath, encoding='utf-8'))
    man = {e['id']: e for e in json.load(open(mpath, encoding='utf-8'))['methods']}
    for x in d['methods']:
        e = man[x['id']]
        fl = ''.join('1' if p['unsigned'] else '0' for p in x.get('params', [])) + '/' + \
            ('1' if x.get('ret', {}).get('unsigned') else '0') if 'params' in x else '-'
        # the manifest's reasons (a refused method's are the lifter's, passed through); the at offsets and lines are left out
        rs = ','.join(r['code'] + (':' + r['detail'] if r.get('detail') else '') for r in e.get('reasons', []))
        print('%s %s %s u=%s ext=[%s] callees=[%s] rs=[%s]' % (tag, e['status'], x['id'], fl, ' '.join(e.get('externals', [])),
                                                             ' '.join(e.get('callees', [])), rs))
    return 0


def externals(tpath, ipath, mpath):
    rows = load_table(tpath)
    d = json.load(open(ipath, encoding='utf-8'))
    man = {e['id']: e for e in json.load(open(mpath, encoding='utf-8'))['methods']}
    meth = {x['id']: x for x in d['methods']}
    direct = {i: calls(x.get('body', []), []) + calls(x.get('outlines', []), []) for i, x in meth.items()}
    bad, n = [], 0
    for i, e in man.items():
        if e['status'] != 'ACCEPTED':
            continue
        n += 1
        seen, todo, ext = set(), [i], set()
        while todo:
            c = todo.pop()
            if c in seen:
                continue
            seen.add(c)
            for t in direct[c]:
                if t in meth:
                    todo.append(t)
                elif t in rows:
                    ext.update(rows[t]['closure'])
                else:
                    bad.append('%s: %s is neither a method of the document nor a row' % (c, t))
        want_ext = utf8(ext)
        want_callees = utf8(t for t in direct[i] if t in meth)
        if e.get('externals') != want_ext:
            bad.append('%s: externals %s, 5.2 gives %s' % (i, e.get('externals'), want_ext))
        if e.get('callees') != want_callees:
            bad.append('%s: callees %s, 5.2 gives %s' % (i, e.get('callees'), want_callees))
    for b in bad:
        print('DIFF ' + b)
    print('externals and callees of %d accepted entries by 5.2 (the table\'s closures, transitive, sorted): %d difference(s)' % (n, len(bad)))
    return 1 if bad else 0


def leancalls(tpath, ipath, mpath, fpath, pkg):
    import glob, os
    rows = load_table(tpath)
    jrows = {i: r for i, r in rows.items() if r['model'].split('.')[-1] in
             ('divideUnsigned', 'remainderUnsigned', 'compareUnsigned', 'toUnsignedLong')}
    d = json.load(open(ipath, encoding='utf-8'))
    man = {e['id']: e for e in json.load(open(mpath, encoding='utf-8'))['methods']}
    want = Counter()
    for x in d['methods']:
        if man[x['id']]['status'] == 'ACCEPTED':
            for t in calls(x.get('body', []), []) + calls(x.get('outlines', []), []):
                if t in jrows:
                    want[jrows[t]['model']] += 1
    funs = open(fpath, encoding='utf-8').read()
    got = Counter({m: len(re.findall(r'_root_\.' + re.escape(m) + r'(?![\w.])', funs)) for m in {r['model'] for r in jrows.values()}})
    got = +got
    imports = set()
    for f in glob.glob(os.path.join(pkg, '*.lean')):
        imports.update(re.findall(r'^import (\S+)', open(f, encoding='utf-8').read(), re.M))
    mods = {'AchatesExec.' + m.rsplit('.', 1)[0] for m in want}
    bad = []
    if got != want:
        bad.append('model calls in Funs.lean %s, the IR\'s J calls %s' % (dict(got), dict(want)))
    if not mods <= imports:
        bad.append('imports %s lack %s' % (sorted(imports), sorted(mods - imports)))
    for b in bad:
        print('DIFF ' + b)
    print('lean: %d J calls in accepted methods, each one call of its model (%s), modules imported (%s): %d difference(s)'
          % (sum(want.values()), ', '.join('%s %d' % kv for kv in sorted(want.items())), ', '.join(sorted(mods)), len(bad)))
    return 1 if bad else 0


I = [0, 1, -1, 2, 3, 7, -7, 2147483647, -2147483648, -2147483647, 65536, -65536]
JV = ['0', '1', '-1', '2', '3', '7', '-7', '4294967295', '4294967296', '9223372036854775807', '-9223372036854775808',
      '-9223372036854775807', '-4294967296']
SC = {'I': I, 'J': JV, 'B': [0, 1, -1, 127, -128], 'S': [0, 1, -1, 32767, -32768], 'C': [0, 1, 65535, 32768], 'Z': [False, True],
      '[I': [None, [], [0], [5, 0], [-1, 2, 3], [7, -2147483648, 0, 1]],
      '[J': [None, [], ['0'], ['-1', '3'], ['9223372036854775807', '-1', '0']]}
SPECIAL = {'rec': {1: [0, 1, 2, 5, 31]}, 'sw': {0: [0, 1, 2, 3]}}


def inputs(ipath, mpath, opath):
    d = json.load(open(ipath, encoding='utf-8'))
    man = {e['id']: e for e in json.load(open(mpath, encoding='utf-8'))['methods']}
    classes = {c['name']: c for c in d.get('classes', [])}

    def obj(cname):
        fs = classes[cname]['fields']
        return [{f['name']: v for f, v in zip(fs, combo)}
                for combo in itertools.islice(itertools.product(*[vals(f['type'])[:5] for f in fs]), 0, 12)]

    def vals(t):
        if t.startswith('L'):
            return [None] + obj(t[1:-1].replace('/', '.'))
        return SC[t]
    out = open(opath, 'w', encoding='utf-8')
    for m in d['methods']:
        e = man.get(m['id'])
        if not e or e['status'] != 'ACCEPTED' or m['id'].endswith('#<init>()V'):
            continue
        name = m['id'].split('#')[1].split('(')[0]
        recv = 1 if m['params'] and m['params'][0]['name'] == 'this' else 0
        lists = []
        for k, p in enumerate(m['params']):
            if k == 0 and recv:
                if '#<init>' not in m['id']:
                    lists.append(obj(m['id'].split('#')[0]))
                continue
            v = SPECIAL.get(name, {}).get(k - recv)
            lists.append(v if v is not None else vals(p['type']))
        combos = list(itertools.product(*lists)) if len(lists) <= 2 else \
            list(itertools.islice(itertools.product(*[l[:6] for l in lists]), 0, 400))
        for c in combos:
            out.write(m['id'] + '\t' + json.dumps({'v': 'achates-value/0.1', 'args': list(c)}, separators=(',', ':')) + '\n')
    return 0


if __name__ == '__main__':
    cmd, args = sys.argv[1], sys.argv[2:]
    sys.exit({'table': table, 'verdicts': verdicts, 'externals': externals, 'leancalls': leancalls, 'inputs': inputs}[cmd](*args))

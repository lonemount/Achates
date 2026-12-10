#!/usr/bin/env python3
"""C2-T1zp (docs/notes/c2-t1zp.md, decision "C2-T1zp"): column R of docs/notes/c2-t1zo/shapes.py, unchanged, beside
R1, the same shape with the program token replaced injectively and literal payloads kept byte for byte, and P, the
method's emitted proof inputs under R1's replacement.
Usage: shapes1.py <lean-root> <out.tsv> <compiler> [first-unit last-unit]
The tables, the reference closure and R are docs/notes/c2-t1zo/shapes.py's own code, loaded from that file (one
statement of the rule). One row per method record of each unit:
 0 compiler, 1 unit, 2 id, 3 name, 4 tv-covered, 5 R, 6 R1, 7 body bytes, 8 P, 9 reached method ids,
 10 literal payloads of the closure holding a program token, 11 parameter and local names holding the method's own
 token, 12 1 when R's replacement maps two different parameter or local names of the method to one, 13 the names of 11.
R1's replacement, in every string of every record and key except a literal payload (a `const` node's `value`, a
constant record's `value`, a constant array's `elements`): each `%` becomes `%25`, then each occurrence of the method's
own program token (`G` and its four digits) becomes `%G`. It is invertible, so two methods have one R1 exactly when
their records are each other's with the two tokens exchanged. P hashes, under the same replacement, the method's
`Ir.lean` record line, its `Funs.lean` chunks (each header `-- <id> ...` to the next header, `mutual` or `end`, with
the `-- line N` comments and blank lines dropped) and its own `Tv.lean` lines (C2-T1zm's O), then the `Ir.lean` line
and `Funs.lean` chunks of every method it reaches, by R1's replacement of their ids. A constant's Lean name
`«#constants».f_<hex>_<hex>_<hex>` (docs/naming.md, the one hex-encoded name form) is decoded first, so its class's
token is replaced as in the record.
"""
import sys, os, re, json, hashlib

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, '..', 'c2-t1zo', 'shapes.py')
src = open(SRC).read().rstrip()
assert src.endswith('\nmain()'), 'docs/notes/c2-t1zo/shapes.py changed its last line'
ns = {'__name__': 'c2t1zo_shapes'}
exec(compile(src[:-len('main()')], SRC, 'exec'), ns)
TOK, sha, Unread, strip = ns['TOK'], ns['sha'], ns['Unread'], ns['strip']
method_refs, class_refs, const_refs = ns['method_refs'], ns['class_refs'], ns['const_refs']

def canon(s, prog): return s.replace('%', '%25').replace(prog, '%G')

def norm(o, prog, const_record=False, carray=False):
    """R1's replacement over a record, `line` members dropped, literal payloads byte for byte."""
    if isinstance(o, dict):
        out = {}
        for k, v in o.items():
            if k == 'line': continue
            lit = ((o.get('k') == 'const' and k == 'value') or (const_record and k == 'value')
                   or (carray and k == 'elements'))
            if lit: out[k] = v
            elif const_record and k == 'arrays': out[k] = [norm(a, prog, carray=True) for a in v]
            else: out[canon(k, prog)] = norm(v, prog)
        return out
    if isinstance(o, list): return [norm(x, prog) for x in o]
    if isinstance(o, str): return canon(o, prog)
    return o

def literals(o, acc, const_record=False, carray=False):
    if isinstance(o, dict):
        for k, v in o.items():
            if (o.get('k') == 'const' and k == 'value') or (const_record and k == 'value') or (carray and k == 'elements'):
                acc.append(json.dumps(v))
            elif const_record and k == 'arrays':
                for a in v: literals(a, acc, carray=True)
            else: literals(v, acc)
    elif isinstance(o, list):
        for x in o: literals(x, acc)

LINE = re.compile(r'\s*-- line \d+$')
HEXN = re.compile(r'«#constants»\.f_((?:[0-9a-f]{2})+)_((?:[0-9a-f]{2})+)_((?:[0-9a-f]{2})+)')
def unhex(t): return HEXN.sub(lambda mt: '«#constants».f⟨' + '|'.join(bytes.fromhex(g).decode() for g in mt.groups()) + '⟩', t)
def lcanon(t, prog): return canon(unhex(t), prog)
HEAD = re.compile(r'^-- (\S+)')
IRID = re.compile(r'\{ id := "([^"]+)"')

def unit(path, compiler, name, out):
    doc = json.load(open(os.path.join(path, '.achates-ir.json')))
    manl = json.load(open(os.path.join(path, '.achates-manifest.json')))['methods']
    man = {m['id']: m for m in manl}
    mans = {m['id']: json.dumps(m, sort_keys=True) for m in manl}
    methods = {}; classes = {}; consts = {}
    for m in doc['methods']:
        if m['id'] in methods: raise Unread(f'{name}: method id twice {m["id"]}')
        methods[m['id']] = m
    for c in doc.get('classes', []):
        if c['name'] in classes: raise Unread(f'{name}: class twice {c["name"]}')
        classes[c['name']] = c
    for k in doc.get('constants', []):
        key = (k['class'], k['name'], k['type'])
        if key in consts: raise Unread(f'{name}: constant twice {key}')
        consts[key] = k
    subs = {}
    for c in classes.values(): subs.setdefault(c['super'], []).append(c['name'])
    direct = {}
    def refs(node):
        if node in direct: return direct[node]
        kind, key = node; out_ = set()
        if kind == 'm' and key in methods: method_refs(methods[key], man.get(key), out_)
        elif kind == 'c' and key in classes: class_refs(classes[key], subs, out_)
        elif kind == 'k' and key in consts: const_refs(consts[key], out_)
        out_.discard(node); direct[node] = out_; return out_
    def record(node):
        kind, key = node
        if kind == 'm': return methods.get(key), man.get(key), False
        if kind == 'c': return classes.get(key), None, False
        return consts.get(key), None, True
    def text(node):  # column R's node text, as docs/notes/c2-t1zo/shapes.py writes it
        kind, key = node
        r, _, _ = record(node); extra = mans.get(key, '') if kind == 'm' else ''
        k = json.dumps([kind, key])
        return k + ' absent' if r is None else k + ' ' + json.dumps(strip(r), sort_keys=True) + extra
    def text1(node, prog):
        kind, key = node
        r, mr, isconst = record(node)
        k = canon(json.dumps([kind, key]), prog)
        if r is None: return k + ' absent'
        t = k + ' ' + json.dumps(norm(r, prog, const_record=isconst), sort_keys=True)
        if mr is not None: t += json.dumps(norm(mr, prog), sort_keys=True)
        return t
    # emitted texts
    own = {}; cur = None
    idre = re.compile(r'"((?:active:)?)(gen\.G\d{4}[^"#]*#[^"]*?)(:\d+)?"')
    cov = {}
    with open(os.path.join(path, 'Tv.lean')) as f:
        for line in f:
            if line.startswith('-- tv-method: '): cur = json.loads(line[len('-- tv-method: '):])
            elif line.startswith('-- tv-covered: ') and cur: cov[cur] = line[15:].strip()
            if not line.strip(): continue
            subject = None; first = None
            for mt in idre.finditer(line):
                mid = mt.group(2)
                if first is None: first = mid
                if mt.group(1) and subject is None: subject = mid
            if subject is None: subject = first
            if subject is not None: own.setdefault(subject, []).append(line)
    irl = {}
    with open(os.path.join(path, 'Ir.lean')) as f:
        for line in f:
            mt = IRID.search(line)
            if mt and mt.group(1) in methods: irl.setdefault(mt.group(1), []).append(line)
    funs = {}; cur = None
    with open(os.path.join(path, 'Funs.lean')) as f:
        for line in f:
            s = line.rstrip('\n')
            h = HEAD.match(s)
            if h and h.group(1) in methods: cur = h.group(1)
            elif s in ('mutual', 'end'): cur = None
            if cur is not None and s.strip(): funs.setdefault(cur, []).append(LINE.sub('', s))
    for m in doc['methods']:
        mid = m['id']; prog = TOK.search(mid).group(0)
        def tok(s): return s.replace(prog, 'G')
        root = ('m', mid); seen = {root}; todo = [root]
        while todo:
            for r in refs(todo.pop()):
                if r not in seen: seen.add(r); todo.append(r)
        reach = sorted((x for x in seen if x != root), key=lambda x: json.dumps(list(x)))
        R = sha(compiler + '\n' + tok(json.dumps(strip(m), sort_keys=True) + mans.get(mid, '')) + '\n'
                + '\n'.join(tok(text(x)) for x in reach))
        own1 = json.dumps(norm(m, prog), sort_keys=True) + (json.dumps(norm(man[mid], prog), sort_keys=True) if mid in man else '')
        R1 = sha(compiler + '\n' + own1 + '\n' + '\n'.join(sorted(text1(x, prog) for x in reach)))
        ptext = [lcanon(''.join(irl.get(mid, [])), prog), lcanon('\n'.join(funs.get(mid, [])), prog),
                 lcanon(''.join(own.get(mid, [])), prog)]
        for c in sorted((key for (kind, key) in reach if kind == 'm' and key in methods), key=lambda c: canon(c, prog)):
            ptext += [canon(c, prog), lcanon(''.join(irl.get(c, [])), prog), lcanon('\n'.join(funs.get(c, [])), prog)]
        P = sha('\x00'.join(ptext))
        lits = []
        literals(m, lits)
        for x in reach:
            r, _, isconst = record(x)
            if r is not None and x[0] in ('m', 'k'): literals(r, lits, const_record=isconst)
        littok = sum(1 for v in lits if TOK.search(v))
        names = [p['name'] for p in m.get('params', [])] + [l['name'] for l in m.get('locals', [])]
        ownnames = [n for n in names if prog in n]
        collide = 1 if len(set(names)) != len({tok(n) for n in names}) else 0
        rm = ' '.join(sorted(key for (kind, key) in reach if kind == 'm' and key in methods))
        nm = mid.split('#')[1].split('(')[0]
        out.write('\t'.join([compiler, name, mid, nm, cov.get(mid, 'none'), R, R1, str(len(json.dumps(m.get('body')))),
                             P, rm, str(littok), str(len(ownnames)), str(collide), ' '.join(ownnames)]) + '\n')

def main():
    root, outp, comp = sys.argv[1], sys.argv[2], sys.argv[3]
    names = sorted(os.listdir(os.path.join(root, comp)))
    if len(sys.argv) > 5: names = [n for n in names if sys.argv[4] <= n <= sys.argv[5]]
    with open(outp, 'w') as out:
        for name in names:
            p = os.path.join(root, comp, name)
            if not os.path.exists(os.path.join(p, 'Tv.lean')): continue
            try: unit(p, comp, name, out)
            except Unread as e:
                print(f'unread: {comp} {name}: {e}', file=sys.stderr); sys.exit(2)
main()

#!/usr/bin/env python3
"""C2-T1zm (docs/notes/c2-t1zm.md): per-method shape rows of emitted units. Usage: shapes.py <lean-root> <out.tsv> [compiler ...]
One row per method record of each unit: compiler, unit, id, name, covered, E, T, S, A, K, body bytes, lines of T, O, lines of O.
 E: sha of (compiler, the method's IR record and manifest record and those of every record it reaches, program token replaced), exact otherwise
 T: sha of the Tv.lean lines that name the method id (program token replaced)
 O: sha of the Tv.lean lines whose subject is the method: the id of the line's "active:<id>:<n>" name if it has one, else its first quoted id
 S: as E with every constant's value replaced by its type
 A: as S with locals/params renamed by first occurrence (own record only; reached records as in S)
 K: the emitter's tv-kinds line, the theorem's assumption lists, the compiler
"""
import sys, os, re, json, hashlib
TOK = re.compile(r'G\d{4}')
def sha(s): return hashlib.sha256(s.encode()).hexdigest()[:16]
def strip(o, consts=False):
    if isinstance(o, dict):
        d = {}
        for k, v in o.items():
            if k == 'line': continue
            if consts and o.get('k') == 'const' and k == 'value': d[k] = '#'; continue
            d[k] = strip(v, consts)
        return d
    if isinstance(o, list): return [strip(x, consts) for x in o]
    return o
def strings(o, acc):
    if isinstance(o, dict):
        for v in o.values(): strings(v, acc)
    elif isinstance(o, list):
        for v in o: strings(v, acc)
    elif isinstance(o, str): acc.add(o)
def nstmt(o):
    n = 0
    if isinstance(o, dict):
        if str(o.get('k', '')) in STMT: n += 1
        for v in o.values(): n += nstmt(v)
    elif isinstance(o, list):
        for v in o: n += nstmt(v)
    return n
STMT = set()
def alpha(rec):
    names = {}
    def nm(x):
        if x not in names: names[x] = 'v%d' % len(names)
        return names[x]
    for p in rec.get('params', []): nm(p['name'])
    def walk(o):
        if isinstance(o, dict):
            d = {}
            for k, v in o.items():
                if k in ('local', 'name') and isinstance(v, str) and (k == 'local' or o.get('k') == 'local' or 'type' in o): d[k] = nm(v)
                else: d[k] = walk(v)
            return d
        if isinstance(o, list): return [walk(x) for x in o]
        return o
    r = dict(rec); r['body'] = walk(rec.get('body')); r['params'] = walk(rec.get('params'))
    r['locals'] = sorted(json.dumps(walk(x), sort_keys=True) for x in rec.get('locals', []))
    return r
def unit(path, compiler, name, out):
    doc = json.load(open(os.path.join(path, '.achates-ir.json')))
    recs = {}
    for m in doc['methods']: recs[m['id']] = ('m', m)
    for c in doc['classes']: recs.setdefault(c.get('name') or c.get('id'), ('c', c))
    for c in doc['constants']: recs.setdefault(c.get('name') or c.get('id'), ('k', c))
    refs = {}
    for key, (_, r) in recs.items():
        acc = set(); strings(r, acc); refs[key] = sorted(x for x in acc if x in recs and x != key)
    man = {m['id']: json.dumps(m, sort_keys=True) for m in json.load(open(os.path.join(path, '.achates-manifest.json')))['methods']}
    norm = {key: json.dumps(strip(r), sort_keys=True) + man.get(key, '') for key, (_, r) in recs.items()}
    normc = {key: json.dumps(strip(r, True), sort_keys=True) + man.get(key, '') for key, (_, r) in recs.items()}
    # Tv.lean: lines by method id, kinds, covered, theorem assumptions
    tvl = {}; own = {}; kinds = {}; cov = {}; assum = {}
    cur = None
    idre = re.compile(r'"((?:active:)?)(gen\.G\d{4}[^"#]*#[^"]*?)(:\d+)?"')
    with open(os.path.join(path, 'Tv.lean')) as f:
        for line in f:
            if line.startswith('-- tv-method: '): cur = json.loads(line[len('-- tv-method: '):]); 
            elif line.startswith('-- tv-kinds: ') and cur: kinds[cur] = line[13:].strip()
            elif line.startswith('-- tv-covered: ') and cur: cov[cur] = line[15:].strip()
            elif line.startswith('theorem ') and cur:
                assum[cur] = line[line.index('"', line.index('Sem.tv')):].split('"', 2)[2].strip().split(' ', 1)[1]
            if not line.strip(): continue
            seen = set(); subject = None; first = None
            for mt in idre.finditer(line):
                mid = mt.group(2)
                if first is None: first = mid
                if mt.group(1) and subject is None: subject = mid
                if mid in seen: continue
                seen.add(mid); tvl.setdefault(mid, []).append(line)
            if subject is None: subject = first
            if subject is not None: own.setdefault(subject, []).append(line)
    for m in doc['methods']:
        mid = m['id']
        prog = TOK.search(mid).group(0)
        reach = []; todo = [mid]; seen = {mid}
        while todo:
            k = todo.pop()
            for r in refs[k]:
                if r not in seen: seen.add(r); todo.append(r); reach.append(r)
        reach.sort()
        def tok(s): return s.replace(prog, 'G')
        E = sha(compiler + '\n' + tok(norm[mid]) + '\n' + '\n'.join(tok(norm[r]) for r in reach))
        Sg = sha(compiler + '\n' + tok(normc[mid]) + '\n' + '\n'.join(tok(normc[r]) for r in reach))
        A = sha(compiler + '\n' + tok(json.dumps(strip(alpha(m), True), sort_keys=True) + man.get(mid, '')) + '\n' + '\n'.join(tok(normc[r]) for r in reach))
        T = sha(tok(''.join(tvl.get(mid, []))))
        K = sha(compiler + '\n' + kinds.get(mid, '-') + '\n' + assum.get(mid, '-'))
        nm = mid.split('#')[1].split('(')[0]
        out.write('\t'.join([compiler, name, mid, nm, cov.get(mid, 'none'), E, T, Sg, A, K, str(len(json.dumps(m.get('body')))), str(len(tvl.get(mid, []))), sha(tok(''.join(own.get(mid, [])))), str(len(own.get(mid, [])))]) + '\n')
def main():
    root, outp = sys.argv[1], sys.argv[2]
    comps = sys.argv[3:] or ['ecj', 'javac', 'kotlinc']
    with open(outp, 'w') as out:
        for c in comps:
            for name in sorted(os.listdir(os.path.join(root, c))):
                p = os.path.join(root, c, name)
                if os.path.exists(os.path.join(p, 'Tv.lean')): unit(p, c, name, out)
main()

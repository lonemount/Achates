#!/usr/bin/env python3
"""C2-T1zo (docs/notes/c2-t1zo.md, decision "C2-T1zo"): the method shape of decision "C2-T1zm", corrected: every reference
a record makes is resolved as the IR, the emitter and the Lean semantics resolve it, never by a bare string.
Usage: shapes.py <lean-root> <out.tsv> <compiler> [first-unit last-unit]
One row per method record of each unit:
 0 compiler, 1 unit, 2 id, 3 name, 4 tv-covered, 5 R (the corrected shape), 6 E (C2-T1zm's column E, for comparison),
 7 body bytes, 8 O (own commands), 9 lines of O, 10 reached method ids (space-separated), 11 reached records of another
 program, 12 absent references, 13 reached classes, 14 reached constants.
A node kind or member that READS does not name stops the program (exit 2): no reference kind is skipped unread.
"""
import sys, os, re, json, hashlib

TOK = re.compile(r'G\d{4}')
def sha(s): return hashlib.sha256(s.encode()).hexdigest()[:16]

class Unread(Exception): pass

# Each member of each node kind, with its role. 'n' a node, 'ns' a list of nodes, 'cases' switch cases, 'cls' a class
# name (resolved by name), 'ty' a type descriptor (its class names resolved by name), 'm' a method id (resolved by id),
# 'in' internal to the record (local names, label and outline ids, operators, values, flags, source lines).
EXPR = {
    'const': {'type': 'ty', 'value': 'in'},
    'local': {'name': 'in'},
    'elem': {'array': 'n', 'index': 'n'},
    'field': {'base': 'n', 'class': 'cls', 'name': 'in'},      # the field is resolved inside the class record
    'static': {'class': 'key', 'name': 'key', 'type': 'key'},  # a FieldKey: (class, name, type) as one key
    'new': {'class': 'cls'},
    'load': {'place': 'n'},
    'alen': {'array': 'n'},
    'newarray': {'type': 'ty', 'length': 'n'},
    'multianewarray': {'type': 'ty', 'lengths': 'ns'},
    'nullcmp': {'op': 'in', 'arg': 'n'},
    'unop': {'op': 'in', 'arg': 'n'},
    'conv': {'op': 'in', 'arg': 'n'},
    'binop': {'op': 'in', 'left': 'n', 'right': 'n'},
    'cmp': {'op': 'in', 'left': 'n', 'right': 'n'},
    'test': {'class': 'cls', 'arg': 'n'},
    'call': {'target': 'm', 'args': 'ns', 'dispatch': 'in', 'line': 'in'},
}
STMT = {
    'assign': {'local': 'in', 'value': 'n', 'narrow': 'in', 'line': 'in'},
    'check.divisor': {'divisor': 'n', 'line': 'in'},
    'return': {'value': 'n', 'line': 'in'},
    'store': {'place': 'n', 'value': 'n', 'line': 'in'},
    'check.nonnull': {'place': 'n', 'line': 'in'},
    'check.index': {'array': 'n', 'index': 'n', 'line': 'in'},
    'check.newsize': {'length': 'n', 'line': 'in'},
    'throw': {'class': 'cls', 'line': 'in'},
    'if': {'cond': 'n', 'then': 'ns', 'else': 'ns', 'line': 'in'},
    'switch': {'selector': 'n', 'cases': 'cases', 'default': 'ns', 'line': 'in'},
    'loop': {'id': 'in', 'body': 'ns'},
    'block': {'id': 'in', 'body': 'ns'},
    'break': {'target': 'in'},
    'continue': {'target': 'in'},
    'outlined': {'outline': 'in'},
}
NODE = dict(EXPR); NODE.update({k: v for k, v in STMT.items()})
NODE['call'] = EXPR['call']
METHOD = {'id': 'self', 'compiler': 'in', 'params': 'params', 'ret': 'ret', 'locals': 'locals', 'body': 'ns',
          'outlines': 'outlines', 'refused': 'in'}
PARAM = {'name': 'in', 'type': 'ty', 'nullable': 'in', 'unsigned': 'in', 'kind': 'in'}
RET = {'type': 'ty', 'nullable': 'in', 'unsigned': 'in'}
LOCAL = {'name': 'in', 'type': 'ty'}
CLASS = {'name': 'self', 'kind': 'in', 'super': 'cls', 'fields': 'fields', 'sealed': 'in', 'permitted': 'clss'}
FIELD = {'name': 'in', 'type': 'ty', 'final': 'in', 'nullable': 'in', 'unsigned': 'in'}
CONST = {'class': 'self', 'name': 'self', 'type': 'ty', 'value': 'in', 'root': 'in', 'arrays': 'carrays'}
CARRAY = {'id': 'in', 'type': 'ty', 'elements': 'in'}
MANIFEST = {'id': 'self', 'lean': 'in', 'status': 'in', 'reads': 'in', 'writes': 'in', 'returns': 'in', 'assumes': 'in',
            'externals': 'ms', 'callees': 'ms', 'hazards': 'in', 'reasons': 'in'}

def check(obj, table, where):
    for k in obj:
        if k not in table: raise Unread(f'{where}: member {k!r} not in the table')

def desc_classes(d, out):
    """The class names a descriptor holds, dotted as a class record spells them (Ir.ClassType)."""
    i = 0
    while i < len(d):
        c = d[i]
        if c == 'L':
            j = d.index(';', i)
            out.add(d[i + 1:j].replace('/', '.')); i = j + 1
        elif c in '[IJZBCSFDV': i += 1
        else: raise Unread(f'descriptor {d!r}')

def node_refs(o, out, where):
    if isinstance(o, list):
        for x in o: node_refs(x, out, where)
        return
    k = o.get('k')
    if k not in NODE: raise Unread(f'{where}: node kind {k!r}')
    table = NODE[k]; check(o, dict(table, k='in'), where + '/' + k)
    if k == 'static':
        out.add(('k', (o['class'], o['name'], o['type']))); s = set(); desc_classes(o['type'], s)
        out.update(('c', x) for x in s); return
    for mem, role in table.items():
        if mem not in o: continue
        v = o[mem]
        if role == 'n': node_refs(v, out, where + '/' + k)
        elif role == 'ns': node_refs(v, out, where + '/' + k)
        elif role == 'cases':
            for c in v:
                check(c, {'keys': 'in', 'body': 'ns'}, where + '/case'); node_refs(c['body'], out, where + '/case')
        elif role == 'cls': out.add(('c', v))
        elif role == 'ty': s = set(); desc_classes(v, s); out.update(('c', x) for x in s)
        elif role == 'm': out.add(('m', v))

def method_refs(m, man, out):
    where = m.get('id', '?')
    check(m, METHOD, where)
    out.add(('c', m['id'].split('#', 1)[0]))  # the method's own class (Sem methodClass: the receiver, allocObject)
    s = set()
    for p in m.get('params', []): check(p, PARAM, where + '/param'); desc_classes(p['type'], s)
    if 'ret' in m: check(m['ret'], RET, where + '/ret'); desc_classes(m['ret']['type'], s)
    for l in m.get('locals', []): check(l, LOCAL, where + '/local'); desc_classes(l['type'], s)
    out.update(('c', x) for x in s)
    if 'body' in m: node_refs(m['body'], out, where)
    for ol in m.get('outlines', []): check(ol, {'id': 'in', 'body': 'ns'}, where + '/outline'); node_refs(ol['body'], out, where)
    if man is not None:
        check(man, MANIFEST, where + '/manifest')
        for x in man.get('callees', []) + man.get('externals', []): out.add(('m', x))

def class_refs(c, subs, out):
    check(c, CLASS, c.get('name', '?'))
    out.add(('c', c['super']))
    for p in c.get('permitted', []): out.add(('c', p))
    s = set()
    for f in c['fields']: check(f, FIELD, c['name'] + '/field'); desc_classes(f['type'], s)
    out.update(('c', x) for x in s)
    for sub in subs.get(c['name'], []): out.add(('c', sub))  # the classes whose super names it: the heap may hold them

def const_refs(k, out):
    check(k, CONST, k.get('name', '?'))
    s = set(); desc_classes(k['type'], s)
    for a in k.get('arrays', []): check(a, CARRAY, k['name'] + '/array'); desc_classes(a['type'], s)
    out.update(('c', x) for x in s)

def strip(o):
    if isinstance(o, dict): return {k: strip(v) for k, v in o.items() if k != 'line'}
    if isinstance(o, list): return [strip(x) for x in o]
    return o

# ---- C2-T1zm's column E, unchanged (docs/notes/c2-t1zm/shapes.py), for comparison only
def old_strings(o, acc):
    if isinstance(o, dict):
        for v in o.values(): old_strings(v, acc)
    elif isinstance(o, list):
        for v in o: old_strings(v, acc)
    elif isinstance(o, str): acc.add(o)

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
    def text(node):
        kind, key = node
        if kind == 'm': r = methods.get(key); extra = mans.get(key, '')
        elif kind == 'c': r = classes.get(key); extra = ''
        else: r = consts.get(key); extra = ''
        k = json.dumps([kind, key])
        return k + ' absent' if r is None else k + ' ' + json.dumps(strip(r), sort_keys=True) + extra
    # C2-T1zm's E
    orecs = {}
    for m in doc['methods']: orecs[m['id']] = m
    for c in doc.get('classes', []): orecs.setdefault(c.get('name') or c.get('id'), c)
    for c in doc.get('constants', []): orecs.setdefault(c.get('name') or c.get('id'), c)
    orefs = {}
    for key, r in orecs.items():
        acc = set(); old_strings(r, acc); orefs[key] = sorted(x for x in acc if x in orecs and x != key)
    onorm = {key: json.dumps(strip(r), sort_keys=True) + mans.get(key, '') for key, r in orecs.items()}
    # Tv.lean: own commands (C2-T1zm's O)
    own = {}; cov = {}; cur = None
    idre = re.compile(r'"((?:active:)?)(gen\.G\d{4}[^"#]*#[^"]*?)(:\d+)?"')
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
    for m in doc['methods']:
        mid = m['id']; prog = TOK.search(mid).group(0)
        def tok(s): return s.replace(prog, 'G')
        root = ('m', mid); seen = {root}; todo = [root]
        while todo:
            for r in refs(todo.pop()):
                if r not in seen: seen.add(r); todo.append(r)
        reach = sorted((x for x in seen if x != root), key=lambda x: json.dumps(list(x)))
        cross = sum(1 for (kind, key) in reach if any(t != prog for t in TOK.findall(json.dumps(key))))
        absent = sum(1 for x in reach if text(x).endswith(' absent'))
        R = sha(compiler + '\n' + tok(json.dumps(strip(m), sort_keys=True) + mans.get(mid, '')) + '\n'
                + '\n'.join(tok(text(x)) for x in reach))
        oreach = []; oseen = {mid}; otodo = [mid]
        while otodo:
            for r in orefs[otodo.pop()]:
                if r not in oseen: oseen.add(r); otodo.append(r); oreach.append(r)
        oreach.sort()
        E = sha(compiler + '\n' + tok(onorm[mid]) + '\n' + '\n'.join(tok(onorm[r]) for r in oreach))
        rm = ' '.join(sorted(key for (kind, key) in reach if kind == 'm' and key in methods))
        nm = mid.split('#')[1].split('(')[0]
        out.write('\t'.join([compiler, name, mid, nm, cov.get(mid, 'none'), R, E, str(len(json.dumps(m.get('body')))),
                             sha(tok(''.join(own.get(mid, [])))), str(len(own.get(mid, []))), rm, str(cross), str(absent),
                             str(sum(1 for x in reach if x[0] == 'c')), str(sum(1 for x in reach if x[0] == 'k'))]) + '\n')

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

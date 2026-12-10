#!/usr/bin/env python3
"""C2-T1zp (docs/notes/c2-t1zp.md): the lines in which two methods' emitted texts differ under R1's replacement
(the three parts of shapes1.py's P: the Ir.lean record line, the Funs.lean chunks, the own Tv.lean lines).
Usage: pdiff.py <lean-root> <compiler> <unit-a> <id-a> <unit-b> <id-b>"""
import sys, os, re, json, difflib
root, comp, ua, ia, ub, ib = sys.argv[1:7]
TOK = re.compile(r'G\d{4}')
LINE = re.compile(r'\s*-- line \d+$'); HEAD = re.compile(r'^-- (\S+)'); IRID = re.compile(r'\{ id := "([^"]+)"')
idre = re.compile(r'"((?:active:)?)(gen\.G\d{4}[^"#]*#[^"]*?)(:\d+)?"')
def canon(s, prog): return s.replace('%', '%25').replace(prog, '%G')
def parts(unit, mid):
    p = os.path.join(root, comp, unit); prog = TOK.search(mid).group(0)
    ids = {m['id'] for m in json.load(open(os.path.join(p, '.achates-ir.json')))['methods']}
    irl = [l for l in open(os.path.join(p, 'Ir.lean')) if (lambda mt: mt and mt.group(1) == mid)(IRID.search(l))]
    funs = []; cur = None
    for l in open(os.path.join(p, 'Funs.lean')):
        s = l.rstrip('\n'); h = HEAD.match(s)
        if h and h.group(1) in ids: cur = h.group(1)
        elif s in ('mutual', 'end'): cur = None
        if cur == mid: funs.append(LINE.sub('', s))
    own = []
    for l in open(os.path.join(p, 'Tv.lean')):
        if not l.strip(): continue
        subject = None; first = None
        for mt in idre.finditer(l):
            if first is None: first = mt.group(2)
            if mt.group(1) and subject is None: subject = mt.group(2)
        if (subject or first) == mid: own.append(l.rstrip('\n'))
    return {'Ir.lean': [canon(x.rstrip('\n'), prog) for x in irl], 'Funs.lean': [canon(x, prog) for x in funs],
            'Tv.lean': [canon(x, prog) for x in own]}
a, b = parts(ua, ia), parts(ub, ib)
for k in a:
    d = [l for l in difflib.unified_diff(a[k], b[k], lineterm='', n=0) if not l.startswith(('---', '+++'))]
    print(f'{k}: {len(a[k])} and {len(b[k])} lines, {sum(1 for l in d if l[:1] in "+-")} differ')
    for l in d[:12]: print('   ', l[:300])

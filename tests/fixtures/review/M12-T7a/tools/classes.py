#!/usr/bin/env python3
"""M12-T7a review, round 2: the checker's types against Sem.shapeOk on the lifter's own document (a tool, not a fixture).

  classes.py write <work>/q   writes <work>/q/Classes.lean: the document's term (the package's Ir.lean) and one evaluation
                              per class record, `CLASS <name> object=<b> node=<b>`: Sem.shapeOk of the exact-class structure
                              with the record's own fields, and of the node with the record's own traversal
  classes.py judge <work>/q   reads <work>/q/Classes.out and manifest.json; prints one line per difference, exits 1 on any

src/q has one method of q.M per class, whose only parameter has the class as its type. What is judged, per class:
  the checker accepts the method  <=>  the class is in EXPECTED as `object` or `node`  (ownership sections 3 and 3.1)
  Sem.shapeOk admits the exact-class structure  <=>  EXPECTED says `object`             (same-behavior section 2, T7a's F1)
  Sem.shapeOk admits the node  <=>  EXPECTED says `node`
"""
import json
import os
import re
import sys

mode, d = sys.argv[1], sys.argv[2]
# class -> (method of q.M, what the texts make of the class as a parameter type)
EXPECTED = {
    'q.Fin': ('fin', 'object'), 'q.Rec': ('rec', 'object'), 'q.Leaf': ('leaf', 'object'), 'q.T1': ('t1', 'object'),
    'q.T': ('t', 'node'),
    'q.S': ('s', None), 'q.S1': ('s1', None), 'q.R': ('r', None), 'q.A': ('a', None), 'q.B': ('b', None),
    'q.Base': ('base', None), 'q.FinalD': ('finalD', None), 'q.Abs0': ('abs0', None), 'q.I': ('i', None),
}

if mode == 'write':
    src = open(os.path.join(d, 'pkg/Ir.lean'), encoding='utf-8').read()
    body = '\n'.join(l for l in src.split('\n') if not l.startswith('import ') and not l.startswith('set_option '))
    check = '''
open Sem in
#eval IO.println (String.intercalate "\\n" (Ir.doc.classes.map fun c =>
  let fields : List FieldDescr := ((fieldsOf Ir.doc c.name).getD []).map fun (_, f) => ⟨f.name, f.ty, f.nullable, f.unsigned⟩
  let obj := shapeOk Ir.doc (.object c.name fields)
  let node := shapeOk Ir.doc (.node c.name ((variants Ir.doc c.name).getD []))
  s!"CLASS {c.name} object={obj} node={node}"))
'''
    open(os.path.join(d, 'Classes.lean'), 'w', encoding='utf-8').write(
        'import AchatesExec.Sem\nset_option maxRecDepth 16384\n' + body + check)
elif mode == 'judge':
    out = open(os.path.join(d, 'Classes.out'), encoding='utf-8').read()
    lean = {m.group(1): (m.group(2) == 'true', m.group(3) == 'true')
            for m in re.finditer(r'^CLASS (\S+) object=(\w+) node=(\w+)$', out, re.M)}
    manifest = json.load(open(os.path.join(d, 'manifest.json'), encoding='utf-8'))
    accepted = {e['id']: not e.get('reasons') for e in manifest['methods']}
    bad = []
    for cls, (method, kind) in EXPECTED.items():
        mid = f'q.M#{method}(L{cls.replace(".", "/")};)I'
        if mid not in accepted:
            bad.append(f'{cls}: the manifest has no entry {mid}')
        elif accepted[mid] != (kind is not None):
            bad.append(f'{cls}: the checker {"accepts" if accepted[mid] else "refuses"} {mid}, the texts say {kind or "no type"}')
        if cls not in lean:
            bad.append(f'{cls}: no CLASS line (the document has no record of it, or the evaluation failed)')
        elif lean[cls] != (kind == 'object', kind == 'node'):
            bad.append(f'{cls}: Sem.shapeOk object={lean[cls][0]} node={lean[cls][1]}, the texts say {kind or "no type"}')
    extra = sorted(set(lean) - set(EXPECTED) - {'q.T2'})
    if extra:
        bad.append(f'records beyond the sources: {extra}')
    for b in bad:
        print('  ' + b)
    sys.exit(1 if bad else 0)
else:
    raise SystemExit('classes.py: write or judge')

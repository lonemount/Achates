#!/usr/bin/env python3
# irfields.py <ir.json>: a document's class records as the expected-word search reads them (docs/ir-spec.md 2.6; the search:
# `Sem.wordsNamesLeaf.go` and `Sem.wordsNamesNode.go`, lean/AchatesExec/Sem/Words.lean). It prints the class records, the
# object field occurrences of all records (an object field type joins the search's queue once for each field, so a search
# that expands every record enqueues at most these from fields), the most in one record, the most of one type in one record
# (the multiplicity of one name in a record's expansion) and the permitted names of all records.
import json, sys, collections
d = json.load(open(sys.argv[1]))
cls = d.get('classes', [])
occ = 0; most = 0; most_one = 0; at = ''; perm = 0
for c in cls:
    o = [f['type'] for f in c.get('fields', []) if f.get('type', '').startswith('L')]
    occ += len(o); most = max(most, len(o))
    if o:
        k = collections.Counter(o).most_common(1)[0][1]
        if k > most_one: most_one, at = k, c['name']
    perm += len(c.get('permitted', []) or [])
print('classes', len(cls), 'object field occurrences', occ, 'most in a class', most, 'most of one type', most_one, at,
      'permitted names', perm)

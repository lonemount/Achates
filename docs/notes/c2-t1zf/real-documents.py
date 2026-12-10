#!/usr/bin/env python3
# real-documents.py <name> <scan.json> <ir.json>: C2-T1zf's reading of real documents (docs/notes/c2-t1zf.md, section 2).
# <scan.json> is `achates scan --all --json` of a library's class path; <ir.json> is `achates extract --closure` of the
# same class path with every ACCEPTED method of the scan as an entry (docs/ir-spec.md 7.1). It prints:
#   whole library  the document of a run naming every method with code: its methods (the scan's count) and its ACCEPTED
#                  methods, which bound the methods of any document of this class path that can get a theorem;
#   one entry      for each ACCEPTED method, its document by `extract --closure`: itself and, transitively, the `call`
#                  targets of the lifted bodies (an ACCEPTED method's calls all have lifted callees, so this is its run
#                  set R exactly), as a histogram and the five largest;
#   a class, a package  the most ACCEPTED methods in one class and in one package (a run naming a class's or a package's
#                  methods).
import json, sys, collections
name, scan_path, ir_path = sys.argv[1:4]
scan = json.load(open(scan_path)); ir = json.load(open(ir_path))
acc = {m['id'] for m in scan['methods'] if m['entry'] and m['verdict'] == 'ACCEPTED'}
calls = collections.defaultdict(set)
def walk(x, out):
    if isinstance(x, dict):
        if x.get('k') == 'call' and isinstance(x.get('target'), str): out.add(x['target'])
        for v in x.values(): walk(v, out)
    elif isinstance(x, list):
        for v in x: walk(v, out)
for m in ir['methods']:
    if 'body' in m: walk(m['body'], calls[m['id']])
sizes = []
for e in sorted(acc):
    seen = {e}; todo = [e]
    while todo:
        for c in calls.get(todo.pop(), ()):
            if c not in seen: seen.add(c); todo.append(c)
    sizes.append((len(seen), e))
sizes.sort()
bins = collections.Counter()
for s, _ in sizes:
    bins['1' if s == 1 else '2-4' if s <= 4 else '5-9' if s <= 9 else '10-19' if s <= 19 else '20+'] += 1
cls = collections.Counter(i.split('#')[0] for i in acc)
pkg = collections.Counter(i.split('#')[0].rsplit('.', 1)[0] for i in acc)
s = scan['summary']
print(f'{name}: whole library {s["methods"]} methods, {s["accepted"]} ACCEPTED ({s["failures"]} failures); '
      f'IR records of the ACCEPTED entries\' run {len(ir["methods"])}')
print(f'{name}: one entry, document size in methods: {dict(sorted(bins.items()))}; largest {sizes[-1][0]} ({sizes[-1][1]})')
print(f'{name}: most ACCEPTED in a class {cls.most_common(1)[0][1]} ({cls.most_common(1)[0][0]}), '
      f'in a package {pkg.most_common(1)[0][1]} ({pkg.most_common(1)[0][0]})')

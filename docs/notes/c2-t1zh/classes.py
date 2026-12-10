# classes.py <ir.json>: a document's lists, and the class names its class side reads: the class records, the
# superclass names and the object field types that have no record (IR spec 2.6), with the largest field count.
import json, sys
d = json.load(open(sys.argv[1]))
cls = d['classes']; names = {c['name'] for c in cls}
supers = {c['super'] for c in cls if c.get('super')} - names
ftypes = {f['type'][1:-1].replace('/', '.') for c in cls for f in c.get('fields', []) if f.get('type', '').startswith('L')}
kinds = {}
for c in cls: kinds[c['kind']] = kinds.get(c['kind'], 0) + 1
print('methods', len(d['methods']), 'classes', len(cls), 'constants', len(d.get('constants', [])), 'kinds', dict(sorted(kinds.items())))
print('fields', sum(len(c.get('fields', [])) for c in cls), 'most fields of a class', max(len(c.get('fields', [])) for c in cls),
      'object field types', len(ftypes))
print('superclass names without a record', len(supers), 'object field types without a record', len(ftypes - names),
      'records and both', len(names | supers | ftypes))

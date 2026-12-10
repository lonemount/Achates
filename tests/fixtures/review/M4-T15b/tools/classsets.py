"""Random class sets for the trusted API (OwnChecker.classify, M4-T15b), each with the type classes of the M4-T16c set's second reading of
docs/ownership.md section 3 (tests/fixtures/review/M4-T16c/tools/leaf16.py, Reading().type_classes), one JSON line per set:
{"classes": [records as docs/ir-spec.md 2.6 writes them], "kinds": {name: "value" | "owned" | "open"}}. The names asked are the records'
and some that have no record (open). Usage: classsets.py <seed> <count> <out.jsonl> <dir of leaf16.py>"""
import json, random, sys

seed, count, out, leafdir = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3], sys.argv[4]
sys.path.insert(0, leafdir)
from leaf16 import Reading

POOL = ['p.A', 'p.B', 'p.C', 'p.D', 'p.E', 'p.O$I', 'q.F', 'q.G', 'q.H']
ABSENT = ['p.Z', 'q.Y$X']
SCALARS = ['Z', 'B', 'S', 'C', 'I', 'J']
OTHER = ['F', 'D', '[F', '[[D', 'Ljava/lang/String;', 'Ljava/lang/Integer;', '[Lp/A;', '[[Lq/F;']

def desc(name): return 'L' + name.replace('.', '/') + ';'

def ftype(r):
    x = r.random()
    if x < 0.35: return r.choice(SCALARS)
    if x < 0.5: return '[' * r.randint(1, 3) + r.choice(SCALARS)
    if x < 0.92: return desc(r.choice(POOL + ABSENT[:1]))
    return r.choice(OTHER)

def one(r):
    names = r.sample(POOL, r.randint(1, len(POOL)))
    classes = []
    for n in names:
        kind = r.choices(['final', 'class', 'abstract', 'interface'], [50, 35, 8, 7])[0]
        x = r.random()
        sup = 'java.lang.Object' if x < 0.72 else 'java.lang.Record' if x < 0.82 else r.choice(POOL + ['java.lang.Number', 'java.lang.Exception'])
        fields = [{'name': 'f%d' % k, 'type': ftype(r), 'final': r.random() < 0.55, 'nullable': False, 'unsigned': False}
                  for k in range(r.choice([0, 0, 1, 1, 1, 2, 2, 3, 4]))]
        classes.append({'name': n, 'kind': kind, 'super': sup, 'fields': fields})
    kinds = Reading().type_classes({c['name']: c for c in classes})
    for n in ABSENT + [p for p in POOL if p not in kinds]:
        kinds[n] = 'open'
    return {'classes': classes, 'kinds': kinds}

r = random.Random(seed)
with open(out, 'w') as f:
    for _ in range(count):
        f.write(json.dumps(one(r), separators=(',', ':')) + '\n')

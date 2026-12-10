"""judge1c.py <label> <reader tsv> <ir.json>... [--none]: every lifted method's and every class record's flags in the documents
against main's reader (tools/Dump1c.java's lines: `<file>\t<member>\t<flags>`, `p<i>` a descriptor position). Each true flag of the
reader is expected at IR parameter i + 1 when the method's IR starts with the receiver `this` (6a, "Placement": skip an instance
method's leading IR `this`), at i otherwise; on `ret`; on the class record's field of that name and descriptor. A lifted method or
field the reader gives no true flag must carry none (KN3: only true is placed; no other source of a flag). The receiver never
carries one (KN5). With --none (a document whose compiler is not kotlinc, KN1) every flag must be false. Prints one line per
difference and a summary `<label>: <lifted> lifted, <fields> fields, <flags> true flags, <n> difference(s)`; exit 1 on a difference."""
import json, sys

args = [a for a in sys.argv[1:] if a != '--none']
none = '--none' in sys.argv[1:]
label, tsv, docs = args[0], args[1], args[2:]
want = {}
for line in open(tsv):
    line = line.rstrip('\n')
    if not line:
        continue
    _, member, flags = line.split('\t')
    want[member] = set(flags.split(','))


def internal(binary):
    return binary.replace('.', '/')


def arity(method_id):
    """The number of parameters of the id's descriptor (JVMS 4.3.3), counted by its grammar."""
    desc = method_id[method_id.index('('):]
    i, n = 1, 0
    while desc[i] != ')':
        while desc[i] == '[':
            i += 1
        i = desc.index(';', i) + 1 if desc[i] == 'L' else i + 1
        n += 1
    return n


diffs = lifted = fields = flags = 0
for path in docs:
    d = json.load(open(path))
    for m in d['methods']:
        if 'params' not in m:
            continue
        lifted += 1
        cls, rest = m['id'].split('#', 1)
        key = internal(cls) + '#' + rest
        params = m['params']
        recv = len(params) - arity(m['id'])
        if recv not in (0, 1) or (recv == 1 and params[0]['name'] != 'this'):
            diffs += 1
            print(f"DIFF {label} {m['id']}: {len(params)} IR parameters for {arity(m['id'])} in the descriptor")
            continue
        got = set()
        for i, p in enumerate(params):
            for f in ('nullable', 'unsigned'):
                if p.get(f):
                    got.add('receiver:' + f if recv and i == 0 else f'p{i - recv}:{f}')
        for f in ('nullable', 'unsigned'):
            if m['ret'].get(f):
                got.add('ret:' + f)
        flags += len(got)
        exp = set() if none else want.get(key, set())
        if got != exp:
            diffs += 1
            print(f"DIFF {label} {m['id']}: lifter {sorted(got)} reader {sorted(exp)}")
    for c in d.get('classes', []):
        for x in c.get('fields', []):
            fields += 1
            key = internal(c['name']) + '.' + x['name'] + ':' + x['type']
            got = {'field:' + f for f in ('nullable', 'unsigned') if x.get(f)}
            flags += len(got)
            exp = set() if none else want.get(key, set())
            if got != exp:
                diffs += 1
                print(f"DIFF {label} {c['name']}.{x['name']}:{x['type']}: lifter {sorted(got)} reader {sorted(exp)}")
print(f"{label}: {lifted} lifted, {fields} fields, {flags} true flags, {diffs} difference(s)")
sys.exit(1 if diffs else 0)

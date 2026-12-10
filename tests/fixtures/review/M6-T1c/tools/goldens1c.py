"""goldens1c.py <repo root> <flags-fx.tsv>: the lifter's flags in every IR golden against main's reader on the fixtures' class files
(expected/flags-fx.tsv: tools/Dump1c.java over `achates fixtures build --with-waiting` of tests/fixtures/kotlin and the marked review
.kt files; README). A kotlinc golden `expected/ir/kotlinc/<f>.ir.json` is held to the lines whose class file is under `<f>/`, as
tools/judge1c.py holds a document (placement after the IR's `this`; only the reader's true flags; none on the receiver). A golden of
javac, ECJ or the assembler carries no true flag (KN1: only a document whose every method is kotlinc's). The gate compares every
golden with the lifter's output, so this is the lifter on the 480 kotlinc fixtures. Prints the differences and one summary line."""
import json, os, sys

root, tsv = sys.argv[1], sys.argv[2]
by_fixture = {}
for line in open(tsv):
    line = line.rstrip('\n')
    if line:
        path, member, flags = line.split('\t')
        by_fixture.setdefault(path, {})[member] = set(flags.split(','))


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


def slots(d):
    """(key, flags) for every lifted method and class record field of a document."""
    for m in d['methods']:
        if 'params' not in m:
            continue
        cls, rest = m['id'].split('#', 1)
        params = m['params']
        recv = len(params) - arity(m['id'])
        if recv not in (0, 1) or (recv == 1 and params[0]['name'] != 'this'):
            yield 'm', internal(cls) + '#' + rest, {'arity:' + str(len(params))}
            continue
        got = set()
        for i, p in enumerate(params):
            for f in ('nullable', 'unsigned'):
                if p.get(f):
                    got.add('receiver:' + f if recv and i == 0 else f'p{i - recv}:{f}')
        for f in ('nullable', 'unsigned'):
            if m['ret'].get(f):
                got.add('ret:' + f)
        yield 'm', internal(cls) + '#' + rest, got
    for c in d.get('classes', []):
        for x in c.get('fields', []):
            yield 'f', internal(c['name']) + '.' + x['name'] + ':' + x['type'], {'field:' + f for f in ('nullable', 'unsigned') if x.get(f)}


base = os.path.join(root, 'tests/fixtures/expected/ir')
diffs = goldens = kotlinc = methods = fields = flags = 0
used = set()
for comp in sorted(os.listdir(base)):
    for dirpath, _, files in os.walk(os.path.join(base, comp)):
        for name in sorted(files):
            if not name.endswith('.ir.json'):
                continue
            goldens += 1
            path = os.path.join(dirpath, name)
            rel = os.path.relpath(path, os.path.join(base, comp))[:-len('.ir.json')]
            d = json.load(open(path))
            want = {}
            if comp == 'kotlinc':
                kotlinc += 1
                for p, members in by_fixture.items():
                    if p.startswith(rel + '/'):
                        want.update(members)
                        used.add(p)
            for kind, key, got in slots(d):
                methods += kind == 'm'
                fields += kind == 'f'
                flags += len(got)
                exp = want.get(key, set())
                if got != exp:
                    diffs += 1
                    print(f"DIFF {comp}/{rel} {key}: golden {sorted(got)} reader {sorted(exp)}")
unread = sorted({p.rsplit('/', 1)[0] for p in by_fixture} - {p.rsplit('/', 1)[0] for p in used})
print(f"goldens: {goldens} IR goldens ({kotlinc} kotlinc), {methods} lifted methods, {fields} fields, {flags} true flags, "
      f"{diffs} difference(s); reader files without a golden: {len(unread)}")
for p in unread:
    print(f"  no golden: {p}")
sys.exit(1 if diffs else 0)

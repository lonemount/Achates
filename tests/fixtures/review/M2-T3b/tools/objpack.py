#!/usr/bin/env python3
"""M4-T4b reviewer step: one document of M4 for tools/Emit.java's `objects` command, from review/M4-T4a's hand-written documents that have a
Java source (each in a package of its own, so their records do not meet), with the check module and the JVM's lines.

    tools/objpack.py <review/M4-T4a> <out dir> <stem>...

writes <out>/doc.ir.json (the documents' methods and class records together, in the order of docs/ir-spec.md section 9: ascending id and
name), <out>/Check.lean (`import Funs`, then each stem's lean/<stem>.lean without its import: `#eval`s that call the generated functions and
print what java/<stem>/*/Check.java prints) and <out>/java.list (the Java sources and the driver class of each stem, for run.sh's javac and
java). Nothing here reads frontend/.
"""
import json, os, sys


def main(argv):
    t4a, out, stems = argv[0], argv[1], argv[2:]
    os.makedirs(out, exist_ok=True)
    methods, classes, checks, java = [], [], [], []
    for stem in stems:
        d = json.load(open(os.path.join(t4a, 'documents', stem + '.ir.json'), encoding='utf-8'))
        methods += d['methods']
        classes += d.get('classes', [])
        checks += [l for l in open(os.path.join(t4a, 'lean', stem + '.lean'), encoding='utf-8').read().split('\n') if l != 'import Funs']
        pkg = os.listdir(os.path.join(t4a, 'java', stem))[0]
        java.append('%s %s.Check' % (os.path.join(t4a, 'java', stem, pkg), pkg))
    key = lambda s: s.encode('utf-8')
    doc = {'schema': 'achates-ir/0.1', 'methods': sorted(methods, key=lambda m: key(m['id']))}
    if classes:
        doc['classes'] = sorted(classes, key=lambda c: key(c['name']))
    json.dump(doc, open(os.path.join(out, 'doc.ir.json'), 'w', encoding='utf-8'), indent=1, ensure_ascii=False)
    open(os.path.join(out, 'Check.lean'), 'w', encoding='utf-8').write('import Funs\n' + '\n'.join(checks) + '\n')
    open(os.path.join(out, 'java.list'), 'w').write('\n'.join(java) + '\n')


if __name__ == '__main__':
    main(sys.argv[1:])

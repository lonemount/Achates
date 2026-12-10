#!/usr/bin/env python3
"""M4-T4b reviewer step: the documents of M4 that the second readings are run on before the goldens hold any (the sets run on the
real goldens at M4-T2a's activation). Not product code; nothing here reads frontend/.

    tools/objdocs.py <out dir> [spec] [probes] [t3a] [random <count>]

writes, under <out dir>, one directory per kind, each document `<name>.ir.json`:
  spec/    the M4 examples of docs/ir-spec.md section 11 (`<!-- example-m4: valid/<name> -->`), as the text has them;
  probes/  the M4-T2b review's probe documents (review/M4-T2b/tools/probes2b.py: calls, write-backs, constructors, summaries);
  t3a/     the M4-T3a review's fixture documents (review/M4-T3a/tools/review_cases.py through review/M4-T2b's docs2b.fix);
  random/  documents of the M4-T3a author's generator (docs/notes/ownership-m4/gen.py, through docs2b.fix), seeds 20261006 + i, every
           second one in its `alias` profile, as the M4-T2b set makes them; the generator writes a few invalid ones (V-ASG-1), which
           the drivers count and leave out.
The hand-written documents of review/M4-T4a (documents/*.ir.json) are read where they are; the builder's documents of this branch
(frontend/emit's ObjectPathsRunTest, NodesOfM4Test) come from BuilderDocs.java.
"""
import json, os, re, subprocess, sys

sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.environ.get('ACHATES_ROOT') or os.path.abspath(os.path.join(HERE, '..', '..', '..', '..', '..'))
T2B = os.path.join(ROOT, 'tests', 'fixtures', 'review', 'M4-T2b', 'tools')
T3A = os.path.join(ROOT, 'tests', 'fixtures', 'review', 'M4-T3a', 'tools')


def main(argv):
    out, kinds = argv[0], argv[1:]
    if 'spec' in kinds:
        d = os.path.join(out, 'spec'); os.makedirs(d, exist_ok=True)
        text = open(os.path.join(ROOT, 'docs', 'ir-spec.md'), encoding='utf-8').read()
        found = re.findall(r'<!-- example-m4: valid/(\S+) -->\n```json\n(.*?)```', text, re.S)
        if len(found) < 6:
            raise SystemExit('objdocs: fewer than six M4 examples in docs/ir-spec.md: %s' % [n for n, _ in found])
        for name, body in found:
            open(os.path.join(d, name + '.ir.json'), 'w', encoding='utf-8').write(body)
    if 'probes' in kinds:
        d = os.path.join(out, 'probes'); os.makedirs(d, exist_ok=True)
        subprocess.run([sys.executable, os.path.join(T2B, 'probes2b.py'), d], check=True, stdout=subprocess.DEVNULL)
        if os.path.exists(os.path.join(d, 'expect.txt')):
            os.remove(os.path.join(d, 'expect.txt'))   # the M4-T2b set's expectations, not a document
    if 't3a' in kinds or 'random' in kinds:
        sys.path.insert(0, T2B)
        import docs2b
    if 't3a' in kinds:
        d = os.path.join(out, 't3a'); os.makedirs(d, exist_ok=True)
        sys.path.insert(0, T3A)
        import review_cases
        docs2b.reset_lines()
        for stem, build in sorted(review_cases.FIXTURES.items()):
            json.dump(docs2b.fix(build()), open(os.path.join(d, stem + '.ir.json'), 'w'))
    if 'random' in kinds:
        count = int(kinds[kinds.index('random') + 1])
        d = os.path.join(out, 'random'); os.makedirs(d, exist_ok=True)
        import gen
        for i in range(count):
            os.environ['GEN_PROFILE'] = 'alias' if i % 2 else ''
            gen.ALIAS = (i % 2 == 1)
            docs2b.reset_lines()
            json.dump(docs2b.fix(gen.gen_doc(20261006 + i)), open(os.path.join(d, 'g%05d.ir.json' % i), 'w'))


if __name__ == '__main__':
    main(sys.argv[1:])
